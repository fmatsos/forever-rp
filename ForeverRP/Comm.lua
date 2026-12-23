local _, FRP = ...
local L = FRP.L

-- Probe-level transport: raw C_ChatInfo calls, no throttling library, so the probe measures the client itself.
-- Messages are "KIND id payload": PING (answer me), PONG (answer), RATE (rate test, counted on receipt).
FRP.PREFIX = "FOREVERRP1"

-- Name of a send result ("Success", "AddonMessageThrottle"...), or the raw value.
function FRP.resultName(result)
    for name, value in pairs(Enum.SendAddonMessageResult or {}) do
        if value == result then return name end
    end
    return tostring(result)
end

-- Sends one addon message; returns the result name ("Lockdown" when the client is in chat lockdown).
-- logged: the client's channel for what players write, which it keeps for reports.
function FRP.send(text, chatType, target, logged)
    if C_ChatInfo.InChatMessagingLockdown() then return "Lockdown" end
    local ok, result = pcall(logged and C_ChatInfo.SendAddonMessageLogged or C_ChatInfo.SendAddonMessage, FRP.PREFIX, text, chatType, target)
    if not ok then
        FRP.logError("send " .. chatType, result)
        return "Error"
    end
    return FRP.resultName(result)
end

FRP.pending = {} -- ping id -> { sent, answers }
local nextID, rateReceived = 0, 0
function FRP.ping(chatType, target)
    nextID = nextID + 1
    local id = ("%d%03d"):format(time() % 100000, nextID)
    FRP.pending[id] = { sent = GetTimePreciseSec() }
    local result = FRP.send("PING " .. id .. " " .. FRP.version, chatType, target)
    FRP.log("ping %s %s %s: %s", id, chatType, tostring(target), result)
    return id, result
end

-- Answers to pings, whoever asks: a few at a time.
local ANSWERS_MAX, ANSWERS_TIME = 10, 10
local answers, answersSince = 0, 0
local function mayAnswer()
    local now = GetTimePreciseSec()
    if now - answersSince > ANSWERS_TIME then answers, answersSince = 0, now end
    answers = answers + 1
    return answers <= ANSWERS_MAX
end

local function received(event, prefix, text, channel, sender, target)
    if prefix ~= FRP.PREFIX then return end
    if FRP.isSecret(text) or FRP.isSecret(sender) then
        FRP.log("addon message with secret fields on %s", tostring(channel))
        return
    end
    local kind, id, payload = text:gsub("|", ""):match("^(%u+) (%S+) ?(.*)$")
    if not kind then return end
    if FRP.onShare[kind] then -- pages of the journal, from person to person (Share.lua)
        if channel == "WHISPER" and (kind ~= "PAGE" or event == "CHAT_MSG_ADDON_LOGGED") then FRP.onShare[kind](sender, id, payload) end
        return
    end
    FRP.keep("received", { kind = kind, channel = channel, sender = sender, target = FRP.plain(target), at = date("%H:%M:%S") }, 50)
    if kind == "PING" then
        if not mayAnswer() then return end
        -- Always answer in a whisper: it also tells whether a whisper reaches the sender string as given.
        FRP.send(("PONG %s %s %s"):format(id, FRP.version, UnitFactionGroup("player") or "?"), "WHISPER", sender)
    elseif kind == "PONG" then
        local ping = FRP.pending[id]
        if not ping then return end -- never asked
        local ms = math.floor((GetTimePreciseSec() - ping.sent) * 1000)
        ping.answers = ping.answers or {}
        ping.answers[#ping.answers + 1] = { sender = sender, channel = channel, ms = ms, payload = payload }
        FRP.log("pong %s from %s on %s, %d ms, %s", id, sender, channel, ms, payload)
        FRP.print(L.PONG, sender, channel, ms, payload)
    elseif kind == "SIM" and FRP.simulating then
        FRP.simReceived[id] = (FRP.simReceived[id] or 0) + 1
    elseif kind == "RATE" then
        rateReceived = rateReceived + 1
    end
end
FRP.on("CHAT_MSG_ADDON", received)
FRP.on("CHAT_MSG_ADDON_LOGGED", received)

FRP.onLoaded = function()
    local result = C_ChatInfo.RegisterAddonMessagePrefix(FRP.PREFIX)
    FRP.prefixResult = result
    FRP.log("prefix %s: %s", FRP.PREFIX, tostring(result))
end

---------------------------------------------------------------- Commands

-- /frp ping [whisper <name>|yell|party|guild]; no argument: whisper the target player.
FRP.commands.ping = function(rest)
    local channel, name = rest:match("^(%S*)%s*(.-)$")
    channel = channel:upper()
    if channel == "" or channel == "WHISPER" then
        channel = "WHISPER"
        if name == "" then name = UnitIsPlayer("target") and FRP.fullName("target") or nil end
        if not name then return FRP.print("%s", L.NO_TARGET) end
    else
        name = nil
    end
    local id, result = FRP.ping(channel, name)
    if result == "Lockdown" then return FRP.print("%s", L.LOCKDOWN) end
    FRP.print(L.PING_SENT, id, channel, result)
end

-- Rate test: up to 30 short whispers to oneself in one go, stopping at the first throttle answer.
local RATE_MAX, RATE_WAIT = 30, 10
FRP.commands.rate = function()
    local me = FRP.fullName("player")
    rateReceived = 0
    local test = { at = FRP.now(), results = {}, accepted = 0 }
    for i = 1, RATE_MAX do
        local result = FRP.send("RATE " .. i, "WHISPER", me)
        test.results[i] = result
        if result == "Success" then
            test.accepted = test.accepted + 1
        else
            test.firstRefusal = test.firstRefusal or (i .. " " .. result)
            if result == "AddonMessageThrottle" or result == "ChannelThrottle" or result == "Lockdown" then break end
        end
    end
    ForeverRPDB.rate = test
    C_Timer.After(RATE_WAIT, function()
        test.received = rateReceived
        FRP.log("rate: %d sent, %d accepted, %d received, %s", #test.results, test.accepted, test.received, tostring(test.firstRefusal))
        FRP.print(L.RATE_DONE, #test.results, test.accepted, test.received, test.firstRefusal or "-")
    end)
end

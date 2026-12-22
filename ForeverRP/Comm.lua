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
function FRP.send(text, chatType, target)
    if C_ChatInfo.InChatMessagingLockdown() then return "Lockdown" end
    local ok, result = pcall(C_ChatInfo.SendAddonMessage, FRP.PREFIX, text, chatType, target)
    if not ok then
        FRP.logError("send " .. chatType, result)
        return "Error"
    end
    return FRP.resultName(result)
end

FRP.pending = {} -- ping id -> { sent, channel, target }
FRP.rateReceived = 0
local nextID = 0
function FRP.ping(chatType, target)
    nextID = nextID + 1
    local id = ("%d%03d"):format(time() % 100000, nextID)
    FRP.pending[id] = { sent = GetTimePreciseSec(), channel = chatType, target = target }
    local result = FRP.send("PING " .. id .. " " .. FRP.version, chatType, target)
    FRP.log("ping %s %s %s: %s", id, chatType, tostring(target), result)
    return id, result
end

FRP.on("CHAT_MSG_ADDON", function(_, prefix, text, channel, sender, target)
    if prefix ~= FRP.PREFIX then return end
    if FRP.isSecret(text) or FRP.isSecret(sender) then
        FRP.log("addon message with secret fields on %s", tostring(channel))
        return
    end
    local kind, id, payload = text:match("^(%u+) (%S+) ?(.*)$")
    if not kind then return end
    FRP.keep("received", { kind = kind, channel = channel, sender = sender, target = FRP.plain(target), at = date("%H:%M:%S") }, 50)
    if kind == "PING" then
        -- Always answer in a whisper: it also tells whether a whisper reaches the sender string as given.
        FRP.send(("PONG %s %s %s"):format(id, FRP.version, UnitFactionGroup("player") or "?"), "WHISPER", sender)
    elseif kind == "PONG" then
        local ping = FRP.pending[id]
        local ms = ping and math.floor((GetTimePreciseSec() - ping.sent) * 1000) or -1
        if ping then
            ping.answers = ping.answers or {}
            ping.answers[#ping.answers + 1] = { sender = sender, channel = channel, ms = ms, payload = payload }
        end
        FRP.log("pong %s from %s on %s, %d ms, %s", id, sender, channel, ms, payload)
        FRP.print(L.PONG, sender, channel, ms, payload)
    elseif kind == "SIM" then
        FRP.simReceived[id] = (FRP.simReceived[id] or 0) + 1
    elseif kind == "RATE" then
        FRP.rateReceived = FRP.rateReceived + 1
    end
end)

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
    FRP.rateReceived = 0
    local test = { at = date("%Y-%m-%d %H:%M:%S"), results = {}, accepted = 0 }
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
        test.received = FRP.rateReceived
        FRP.log("rate: %d sent, %d accepted, %d received, %s", #test.results, test.accepted, test.received, tostring(test.firstRefusal))
        FRP.print(L.RATE_DONE, #test.results, test.accepted, test.received, test.firstRefusal or "-")
    end)
end

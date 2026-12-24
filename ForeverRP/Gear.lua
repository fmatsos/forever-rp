local _, FRP = ...

-- Gear that is worth a word: some 300 famous pieces with words of their own, and any other rare or epic one by its type.
-- What one wears oneself goes to the legend (as long as it is worn) and to the journal (the first time); what another player
-- wears, to what one says to them. The texts are in the language packs (GearTexts.lua): FRP.GEAR[lang][item id] = { note =
-- { rough, polite }, say = { rough, polite } } and FRP.FINE[lang][type] = the same, with lists. The witness's sentence is
-- the text of the fact "worn_<id>". The name of the piece is the client's: {objet}.

-- Item ids by renown; ids of a same piece are joined by "/". The first one names it.
local FAMOUS = { [4] = [[
    13262 17182/289295 19019/289294 22589/22630/22631/22632 266153]], [3] = [[
    17193 18608/289296 18609/289297 18713/289303 18715 18348 21134 21126 19323 19324 18876 18877 11684 13937 13505 12640
    19169 14152 14154 14153 873 1728 2244 647 2163 14555 2243 1204 1168 812 1263 2291 2801 868 2825 2100 810 2915 9372 10847
    871 19884 21616 21597 18202 18203 21520 21522 21615 12592 13314 17074 17780 19315 21622 21650 21839 22013 22065 19321
    21610]], [2] = [[
    15138 19106 11816 13396 12602 12940 12939 12784 12790 12796 12798 12794 9425 7230 5197 5191 5193 5201 5202 5196 10399 872
    1937 1482 6220 1292 6320 6324 6318 6953 6975 6977 6976 7717 7718 7723 7720 7726 6687 9452 9446 9423 17766 9380/11086 9470
    19022 19970 19972 2000 13246 13243 13249 11902 18680 12791 12797 5187 5423 6323 6633 7687 7710 9378 9416 9419 9459 9477
    10772 11702 11817 13393 18044 18082 18484 18671 22335 22404 5198 9400 9404 9412 9458 11628 11629 13245 13380 17718 18485
    18673 9389 12952 13390 19507 22241 20646 1493 2816 4454 5444 6904 7688 9415 9449 9467 9639 10770 10803 10837 10838 10844
    11928 11930 12583 12608 13167 13204 13218 13394 13401 14541 14576 17738 18503 13529 6685 7684 7712 9517 9686 10833 12587
    13404 17715 17732 18526 7513 7514 6314 6340 7711 9469 10328 10775 10806 11678 11935 13340 13386 2280 5192 5426 7515
    11784 12709 13372 15107 15108 17719 17752 18048 18758 22314 10767 18323 18756 18761 22408 4134 5404 7719 9375 9651 10823
    11839 11842 14503 15806 16677 16679 16686 17740 18718 22267 22379 22380 22688 4507 17753 18535 1155 1602 2169 2941 2942
    3191 4446 5194 5200 6327 6331 6448 6472 6631 6641 6679 6681 6689 6691 6692 6905 6909 7682 7683 7689 7721 8223 9379 9401
    9408]] }

local famous = {} -- item id -> { id = the first one, notoriety }
for notoriety, list in pairs(FAMOUS) do
    for entry in list:gmatch("%S+") do
        local first, ids = tonumber(entry:match("^%d+")), {}
        for id in entry:gmatch("%d+") do
            famous[tonumber(id)] = { id = first, notoriety = notoriety }
            ids[#ids + 1] = tonumber(id)
        end
        FRP.CATALOG[#FRP.CATALOG + 1] = { id = "worn_" .. first, cond = { worn = ids }, notoriety = notoriety, edition = 5 }
    end
end
FRP.FAMOUS = famous -- for the tests

---------------------------------------------------------------- What is worn

local SEEN = { 16, 17, 18, 1, 3, 5, 15 } -- the slots one sees: weapons first
local EPIC, RARE = 4, 3
local HELD = { [0] = "axe", "axe", "bow", "gun", "mace", "mace", "polearm", "sword", "sword", nil, "staff", nil, nil, "fist", nil, "dagger", nil, nil, "crossbow", "wand" }
local BODY = { INVTYPE_HEAD = "head", INVTYPE_SHOULDER = "shoulders", INVTYPE_CHEST = "chest", INVTYPE_ROBE = "chest", INVTYPE_CLOAK = "cloak", INVTYPE_SHIELD = "shield" }
local function typeOf(id)
    local _, _, _, place, _, class, kind = C_Item.GetItemInfoInstant(id)
    if class == 2 then return HELD[kind] end
    return class == 4 and BODY[place] or nil
end

-- The piece in a slot: { id, name, quality }; nil when there is none, or as long as the client does not know it.
local function piece(unit, slot)
    local id = GetInventoryItemID(unit, slot)
    if not id or FRP.isSecret(id) then return nil end
    local name, _, quality = C_Item.GetItemInfo(id)
    if not name or FRP.isSecret(name) then return nil end
    return { id = id, name = name, quality = quality }
end

-- Item ids worn by the character, for the legend.
function FRP.wornItems()
    local worn = {}
    for _, slot in ipairs(SEEN) do
        local id = GetInventoryItemID("player", slot)
        if id and not FRP.isSecret(id) then worn[id] = true end
    end
    return worn
end

-- { rough, polite } or lists by tone, whatever the pack gives for this piece. what: "note" or "say". A famous one has its own
-- words; to its wearer, one also says at times what suits any fine piece of that type.
local OWN_SHARE = 0.6
local function textsFor(item, what)
    local known, own = famous[item.id], FRP.GEAR[FRP.lang]
    local fine = FRP.FINE[FRP.lang] and FRP.FINE[FRP.lang][typeOf(item.id) or ""]
    if known and own and own[known.id] and (what == "note" or not fine or math.random() < OWN_SHARE) then return own[known.id][what] end
    if fine and (known or (item.quality or 0) >= (what == "say" and EPIC or RARE)) then return fine[what] end
end
-- The list of texts that suits the tone.
local ORDER = { rustre = 1, noble = 2, mysterious = 3, jovial = 4 }
function FRP.gearTexts(item, what)
    local texts = textsFor(item, what)
    if not texts then return nil end
    local mine = texts[ORDER[FRP.tone()]] or texts[2] or texts[1]
    return type(mine) == "table" and { unpack(mine) } or { mine }
end

---------------------------------------------------------------- One's own: a page of the journal, the first time

-- ForeverRPCharDB.worn[item id] = true: no news any more. What one wears at the start of a session never is; nor, the first time the
-- addon looks, what lies in the bags or the bank: an old outfit put on again is not a discovery.
local BAGS = 4
local function key(id) return famous[id] and famous[id].id or id end
local ready = false
local function settle(tries)
    local first, worn = ForeverRPCharDB.worn == nil, FRP.wornItems()
    if not next(worn) and tries < 3 then return C_Timer.After(5, function() settle(tries + 1) end) end -- not told by the client yet
    local known = FRP.charTable("worn")
    for id in pairs(worn) do known[key(id)] = true end
    if first then
        for bag = 0, BAGS do
            for slot = 1, C_Container.GetContainerNumSlots(bag) do
                local id = C_Container.GetContainerItemID(bag, slot)
                if id and not FRP.isSecret(id) then known[key(id)] = true end
            end
        end
        for id in pairs(famous) do if (FRP.plain(C_Item.GetItemCount(id, true)) or 0) ~= 0 then known[key(id)] = true end end
    end
    ready = true
end
-- One page at a time, for the greatest: the rest of an outfit goes with it. What could not be told stays to be told.
local function look()
    local known, new, greatest, renown = FRP.charTable("worn"), {}, nil, 0
    for _, slot in ipairs(SEEN) do
        local item = piece("player", slot)
        if item and not known[key(item.id)] then
            new[#new + 1] = key(item.id)
            local notoriety = famous[item.id] and famous[item.id].notoriety or (item.quality or 0) - RARE + 1
            if notoriety > renown and FRP.gearTexts(item, "note") then greatest, renown = item, notoriety end
        end
    end
    if greatest and not FRP.onGear(FRP.gearTexts(greatest, "note"), greatest.name, renown) then return end
    for _, id in ipairs(new) do known[id] = true end
end
local settling = false
FRP.on("PLAYER_ENTERING_WORLD", function()
    if settling then return end -- once a session
    settling = true
    C_Timer.After(5, function() settle(1) end)
end)
FRP.on("PLAYER_EQUIPMENT_CHANGED", function()
    if not ready then return end
    C_Timer.After(1, look) -- several pieces at once: a single look
    FRP.scheduleRefresh()
end)

---------------------------------------------------------------- Another player's

-- The client only tells it once one has inspected them: asked for the target, near, out of combat, once per person and session,
-- and never while the player inspects somebody, or waits to: the window would open on the wrong one.
local seenOn = {} -- guid -> { id, name, quality }, or false when nothing is worth a word
local asked       -- guid being inspected
local WAIT = 2    -- seconds between two demands, whoever makes them
local lastAsk = -WAIT
function FRP.gearOf(guid) return guid and seenOn[guid] or nil end

local function target()
    local guid = UnitGUID("target")
    return not FRP.isSecret(guid) and guid or nil
end

-- The piece to speak of, false when there is none; nil when the client has not told everything yet.
local function best(unit)
    local fine, waiting
    for _, slot in ipairs(SEEN) do
        local item = piece(unit, slot)
        if item and FRP.gearTexts(item, "say") then
            if famous[item.id] then return item end
            fine = fine or item
        elseif not item and GetInventoryItemID(unit, slot) ~= nil then
            waiting = true
        end
    end
    if waiting then return nil end
    return fine or false
end

local function ask(guid, again)
    if target() ~= guid or seenOn[guid] ~= nil or InCombatLockdown() or not FRP.inCharacter() then return end
    if InspectFrame and (InspectFrame:IsShown() or InspectFrame.unit) or not CanInspect("target") then return end
    if GetTime() - lastAsk < WAIT then
        if again then C_Timer.After(WAIT, function() ask(guid) end) end
        return
    end
    asked = guid
    NotifyInspect("target")
end
hooksecurefunc("NotifyInspect", function() lastAsk = GetTime() end) -- other addons ask too
FRP.on("PLAYER_TARGET_CHANGED", function()
    if FRP.plain(UnitIsPlayer("target")) ~= true then return end
    local guid = target()
    if guid and guid ~= UnitGUID("player") then ask(guid, true) end
end)
FRP.on("INSPECT_READY", function(_, guid)
    if FRP.isSecret(guid) or guid ~= asked then return end
    asked = nil
    local function read(tries) -- the names come after the ids
        if target() ~= guid then return end
        local item = best("target")
        if item == nil and tries > 0 then return C_Timer.After(2, function() read(tries - 1) end) end
        seenOn[guid] = item
        if item then FRP.updateGestures() end
    end
    C_Timer.After(1, function() read(2) end)
end)

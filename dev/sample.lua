-- Situations for sample.mjs. The character, Borin, takes each race in turn, or the one asked for.
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
math.randomseed(SEED)
local function any(list) return list[math.random(#list)] end
-- By faction: one only talks to one's own.
local PEOPLE = { Alliance = { { "Cheimy", 3, "NightElf" }, { "Faelar", 2, "NightElf" }, { "Aldric", 2, "Human" }, { "Élise", 3, "Human" }, { "Pim", 2, "Gnome" },
        { "Tilda", 3, "Gnome" }, { "Orik", 2, "Dwarf" }, { "Brenna", 3, "Dwarf" }, { "Vaelis", 2, "Skyborne" } },
    Horde = { { "Grosh", 2, "Orc" }, { "Marga", 3, "Orc" }, { "Zanji", 2, "Troll" }, { "Tasha", 3, "Troll" }, { "Hamuul", 2, "Tauren" }, { "Nahimi", 3, "Tauren" },
        { "Mortis", 2, "Scourge" }, { "Lydia", 3, "Scourge" }, { "Aeris", 3, "Skyborne" } } }
local CLASSES = { NightElf = { "DRUID", "HUNTER", "PRIEST", "ROGUE", "WARRIOR" }, Human = { "MAGE", "WARLOCK", "PALADIN", "ROGUE", "PRIEST", "WARRIOR", "HUNTER" },
    Gnome = { "MAGE", "WARLOCK", "ROGUE", "WARRIOR", "PRIEST" }, Dwarf = { "PALADIN", "HUNTER", "PRIEST", "WARRIOR", "ROGUE", "SHAMAN" }, Orc = { "WARRIOR", "SHAMAN", "WARLOCK", "HUNTER", "ROGUE", "MAGE" },
    Troll = { "SHAMAN", "PRIEST", "MAGE", "HUNTER", "ROGUE", "WARLOCK" }, Tauren = { "DRUID", "SHAMAN", "WARRIOR", "HUNTER" }, Scourge = { "WARLOCK", "PRIEST", "MAGE", "ROGUE", "PALADIN" }, Skyborne = { "DRUID", "HUNTER", "ROGUE", "WARRIOR" } }
local SPEAKERS = { "Dwarf", "Gnome", "NightElf", "Human", "Orc", "Troll", "Tauren", "Scourge", "Skyborne" }
local myClass
function UnitClass(unit) return "x", unit == "player" and myClass or targetClass, 2 end
local NPCS = { { "Yanni", 2, "innkeeper" }, { "Thalos", 2, "guard" }, { "Bengus", 2, "smith" }, { "Marla", 3, "merchant" }, { "Grumnus", 2, "trainer" },
    { "Ulfa", 3, "stables" }, { "Rold", 2, "fisher" }, { "Soley", 3, "banker" }, { "Edda", 3, "none" } }
local PLACES = { Alliance = { "Loch Modan", "Dun Morogh", "Forgefer", "inn", "Bois de la Pénombre", "Tanaris" },
    Horde = { "Mulgore", "Durotar", "Orgrimmar", "inn", "Clairières de Tirisfal", "Tanaris" } }
-- Names as the players of that language write them, in the order of the lists above.
local NAMES = {
    ruRU = "Чейми Фаэлар Алдрик Элиза Пим Тильда Орик Бренна Ваэлис Грош Марга Занджи Таша Хамуул Нахими Мортис Лидия Аэрис Янни Талос Бенгус Марла Грумнус Ульфа Рольд Солей Эдда",
    koKR = "체이미 파엘라르 알드릭 엘리즈 핌 틸다 오릭 브렌나 바엘리스 그로쉬 마르가 잔지 타샤 하물 나히미 모르티스 리디아 아에리스 야니 탈로스 벤구스 말라 그룸누스 울파 롤드 솔레이 에다",
    zhCN = "切米 法埃拉 奥德里克 伊莉丝 皮姆 蒂尔达 奥里克 布伦娜 瓦利斯 格罗什 玛尔加 赞吉 塔莎 哈缪尔 娜希米 莫提斯 莉迪亚 艾瑞斯 亚尼 萨洛斯 本格斯 玛拉 格鲁努斯 乌尔法 罗德 索蕾 艾达",
    zhTW = "切米 法埃拉 奧德里克 伊莉絲 皮姆 蒂爾達 奧里克 布倫娜 瓦利斯 格羅什 瑪爾加 贊吉 塔莎 哈繆爾 娜希米 莫提斯 莉迪亞 艾瑞斯 亞尼 薩洛斯 本格斯 瑪拉 格魯努斯 烏爾法 羅德 索蕾 艾達",
}
if NAMES[LOCALE] then
    local next = NAMES[LOCALE]:gmatch("%S+")
    for _, list in ipairs({ PEOPLE.Alliance, PEOPLE.Horde, NPCS }) do for _, person in ipairs(list) do person[1] = next() end end
    FRP.identity().name = ({ ruRU = "Борин", koKR = "보린", zhCN = "博林", zhTW = "博林" })[LOCALE]
end
ForeverRPCharDB.encounters.known = { first = time() - 90000, last = time(), days = 2 }
ForeverRPCharDB.encounters.companion = { first = time() - 900000, last = time(), days = 5 }
local FACTION = { Dwarf = "Alliance", Gnome = "Alliance", NightElf = "Alliance", Human = "Alliance", Orc = "Horde", Troll = "Horde", Tauren = "Horde", Scourge = "Horde" }
local GESTURES = {}
for gesture in ONLY:gmatch("%a+") do GESTURES[#GESTURES + 1] = gesture end
local lines = {}
for i = 1, COUNT do
    FRP.identity().tone = FRP.TONES[(i - 1) % 4 + 1]
    playerSex = i % 5 == 0 and 3 or 2
    FRP.lastSnapshot = { skills = any({ { [164] = 60, [186] = 86 }, {}, { [182] = 80, [356] = 70 } }) }
    -- One step further at each round of tones and gestures: every race meets them all.
    playerRace = RACE ~= "" and RACE or SPEAKERS[(i + math.floor((i - 1) / 36)) % #SPEAKERS + 1]
    myClass = any(CLASSES[playerRace])
    local faction = FACTION[playerRace] or any({ "Alliance", "Horde" })
    local place = any(PLACES[faction])
    if place == "inn" then resting, indoors, zoneName = true, true, "Loch Modan" else resting, indoors, zoneName = place == "Forgefer" or place == "Orgrimmar", false, place end
    mounted = not resting and math.random() < 0.12
    local gearName = any({ "nu", "tissu", "plaques", "mailles", "cuir" })
    gear = ({ nu = {}, tissu = { 401, [5] = 401, [8] = 401, [15] = 401, [16] = 210 }, plaques = { 404, [5] = 404, [6] = 404, [15] = 401, [16] = 207, [17] = 406 },
        mailles = { [5] = 403, [10] = 403, [15] = 401, [16] = 205 }, cuir = { 402, [5] = 402, [8] = 402, [16] = 215 } })[gearName]
    local sky = place == "Dun Morogh" and any({ 0, 2 }) or place == "Tanaris" and any({ 0, 3 }) or any({ 0, 0, 1 })
    weather = { type = sky, intensity = 1 }
    dead, now = true, now + 10000
    fire("PLAYER_DEAD")
    dead = false
    local back, fought = math.random() < 0.15, math.random() < 0.15
    if back then fire("PLAYER_UNGHOST") else fire("PLAYER_ALIVE") now = now + 1000 end
    if fought then fire("PLAYER_REGEN_ENABLED") end
    gameHour = any({ 7, 13, 20, 23 })
    -- Each tone, then each gesture in turn: no pair is left out by chance.
    local gesture, target, who = GESTURES[math.floor((i - 1) / 4) % #GESTURES + 1], nil, nil
    if gesture == "npc" or (gesture == "thanks" or gesture == "farewell") and math.random() < 0.5 then
        local n = any(NPCS)
        target = { name = n[1], sex = n[2], npc = true, role = n[3], welcome = math.random() < 0.4 }
        who = "PNJ " .. n[3] .. (target.welcome and "+" or "")
    else
        local p = any(PEOPLE[faction])
        local known = gesture == "present" and "stranger" or gesture == "friend" and "companion" or any({ "stranger", "known", "companion" })
        target = { name = p[1], sex = p[2], race = p[3], class = any(CLASSES[p[3]]), guid = known, level = any({ 8, 20, 20, 40 }) }
        who = ("%s %s %s %s"):format(p[3], target.class, known, target.level ~= 20 and "niv" .. target.level or "")
    end
    local line, pieces = FRP.chooseLine(gesture, target)
    FRP.markPieces(pieces)
    lines[i] = ("%d %s %s/%s%s [%s; %s %dh%s] %s"):format(i, playerRace, FRP.identity().tone:sub(1, 3), gesture:sub(1, 5), playerSex == 3 and "/F" or "", who, place, gameHour,
        " " .. gearName .. ({ [0] = "", " rain", " snow", " sand" })[resting and 0 or sky] .. (back and " returned" or "") .. (fought and " after a fight" or "") .. (mounted and " mounted" or ""), line)
end
OUTPUT = table.concat(lines, "\n")

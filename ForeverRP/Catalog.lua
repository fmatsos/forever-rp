local _, FRP = ...

-- Catalogue of facts (docs/design.md 3.2, 5.2): what makes each one true and what it is worth. Its texts are in the
-- language packs (Languages/*/Legend.lua), by id.
-- A fact: id, cond (what the snapshot must show), notoriety (0 = too common to tell), axes (good, law). From the packs: a text
-- by language (a string, or a list of variants: the one told stays the same for a given character), optional epithet, optional
-- past (events only: quests, deeds; told instead of the text once the deed is old), matter. Verified on Forever 1.60.1 by the
-- probe: factions 469, 69, 54, 47, 72 and skills 164, 186, 129, 185, 356. The other ids are Vanilla's, logged at load when the
-- client does not know them.

local facts = {}
local function add(fact) facts[#facts + 1] = fact end

---------------------------------------------------------------- Capitals

-- Home city of each race: honoured there is ordinary, so the fact is told one step lower.
FRP.HOME_FACTION = { Human = 72, Dwarf = 47, Gnome = 54, NightElf = 69, Orc = 76, Tauren = 81, Scourge = 68, Troll = 530 }

for _, city in ipairs({ 72, 47, 69, 54, 76, 81, 68, 530 }) do
    add({ id = "city" .. city .. "_honored", cond = { faction = city, min = 6 }, notoriety = 1, homeNotoriety = 0, axes = { law = 1 } })
    add({ id = "city" .. city .. "_revered", cond = { faction = city, min = 7 }, notoriety = 2, homeNotoriety = 1, axes = { law = 1 } })
    add({ id = "city" .. city .. "_exalted", cond = { faction = city, min = 8 }, notoriety = 3, homeNotoriety = 2, axes = { law = 2 } })
end

---------------------------------------------------------------- Other factions (reaction: 1 hated ... 8 exalted)

add({ id = "argent_honored", cond = { faction = 529, min = 6 }, notoriety = 2, axes = { good = 1, law = 1 } })
add({ id = "argent_exalted", cond = { faction = 529, min = 8 }, notoriety = 4, axes = { good = 3, law = 2 } })
add({ id = "cenarion_honored", cond = { faction = 609, min = 6 }, notoriety = 2, axes = { good = 1 } })
add({ id = "cenarion_exalted", cond = { faction = 609, min = 8 }, notoriety = 3, axes = { good = 2 } })
add({ id = "timbermaw_friendly", cond = { faction = 576, min = 5 }, notoriety = 1, axes = { good = 1 } })
add({ id = "timbermaw_exalted", cond = { faction = 576, min = 8 }, notoriety = 3, axes = { good = 2 } })
add({ id = "timbermaw_hated", cond = { faction = 576, max = 1 }, notoriety = 2, axes = { good = -1, law = -1 } })
add({ id = "bloodsail_friendly", cond = { faction = 87, min = 5 }, notoriety = 3, axes = { good = -2, law = -2 } })
add({ id = "bloodsail_honored", cond = { faction = 87, min = 6 }, notoriety = 4, axes = { good = -3, law = -3 } })
add({ id = "bootybay_hated", cond = { faction = 21, max = 1 }, notoriety = 2, axes = { good = -1, law = -2 } })
add({ id = "bootybay_exalted", cond = { faction = 21, min = 8 }, notoriety = 2, axes = { law = -1 } })
add({ id = "ravenholdt_honored", cond = { faction = 349, min = 6 }, notoriety = 2, axes = { good = -1, law = -2 } })
add({ id = "ravenholdt_exalted", cond = { faction = 349, min = 8 }, notoriety = 3, axes = { good = -1, law = -3 } })
add({ id = "thorium_honored", cond = { faction = 59, min = 6 }, notoriety = 2, axes = { law = 1 } })
add({ id = "thorium_exalted", cond = { faction = 59, min = 8 }, notoriety = 3, axes = { law = 1 } })
add({ id = "hydraxian_revered", cond = { faction = 749, min = 7 }, notoriety = 3 })
add({ id = "zandalar_honored", cond = { faction = 270, min = 6 }, notoriety = 3, axes = { good = 1 } })
add({ id = "darkmoon_exalted", cond = { faction = 909, min = 8 }, notoriety = 2, axes = { law = -1 } })
add({ id = "nozdormu_honored", cond = { faction = 910, min = 6 }, notoriety = 4 })

-- Battlefields: both sides' factions tell the same story.
for _, field in ipairs({ { "alterac", 730, 729 }, { "warsong", 890, 889 }, { "arathi", 509, 510 } }) do
    for i = 2, 3 do add({ id = field[1] .. "_" .. field[i], cond = { faction = field[i], min = 8 }, notoriety = 3, axes = { law = 1 } }) end
end

---------------------------------------------------------------- Crafts (skill line id, first and master rank)

FRP.CRAFT_FIRST, FRP.CRAFT_MASTER = 50, 225
FRP.CRAFTS = { -- also for their summit (Deeds.lua)
    { 164, "smith" },
    { 186, "mining" },
    { 182, "herbs" },
    { 393, "skinning" },
    { 171, "alchemy" },
    { 333, "enchanting" },
    { 202, "engineering" },
    { 165, "leather" },
    { 197, "tailoring" },
    { 185, "cooking" },
    { 129, "firstaid", { good = 1 } },
    { 356, "fishing" },
}
for _, craft in ipairs(FRP.CRAFTS) do
    local skill, key, masterAxes = unpack(craft)
    add({ id = key .. "_1", cond = { skill = skill, min = FRP.CRAFT_FIRST }, notoriety = 1 })
    add({ id = key .. "_2", cond = { skill = skill, min = FRP.CRAFT_MASTER }, notoriety = 3, axes = masterAxes })
end

---------------------------------------------------------------- War and deeds

add({ id = "hk_1", cond = { honorKills = 50 }, notoriety = 1, axes = { law = 1 } })
add({ id = "hk_2", cond = { honorKills = 1000 }, notoriety = 2, axes = { law = 1 } })
add({ id = "hk_3", cond = { honorKills = 10000 }, notoriety = 3, axes = { law = 1 } })
add({ id = "dk_1", cond = { dishonorable = 1 }, notoriety = 2, axes = { good = -2 } })
add({ id = "dk_2", cond = { dishonorable = 10 }, notoriety = 3, axes = { good = -3 } })

-- Quests: ids of Vanilla, to check in the "Why?" view (it shows the game's own title).
add({ id = "q_deeprun_rats", cond = { quest = 6661 }, notoriety = 1 })
add({ id = "q_vancleef", cond = { any = { { quest = 166 }, { stat = 63570 } } }, notoriety = 3, axes = { good = 2, law = 1 } })

FRP.CATALOG = facts

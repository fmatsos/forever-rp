local _, FRP = ...

-- English (enUS): the legend, told by people of the world.

local catalog = {}
local function tell(id, text, epithet, past) catalog[id] = { text = text, epithet = epithet, past = past } end

-- Capitals
tell("city72_honored", "The people of Stormwind greet {him|her} warmly.")
tell("city72_revered", "The people of Stormwind have come to trust {him|her}.")
tell("city72_exalted", "The people of Stormwind count {him|her} as one of their own.", "Friend of Stormwind")
tell("city47_honored", "The dwarves of Ironforge greet {him|her} warmly.")
tell("city47_revered", "The dwarves of Ironforge have come to trust {him|her}.")
tell("city47_exalted", "The dwarves of Ironforge count {him|her} as one of their own.", "Friend of Ironforge")
tell("city69_honored", "The night elves of Darnassus greet {him|her} warmly.")
tell("city69_revered", "The night elves of Darnassus have come to trust {him|her}.")
tell("city69_exalted", "The night elves of Darnassus count {him|her} as one of their own.", "Friend of Darnassus")
tell("city54_honored", "The gnomes of Gnomeregan greet {him|her} warmly.")
tell("city54_revered", "The gnomes of Gnomeregan have come to trust {him|her}.")
tell("city54_exalted", "The gnomes of Gnomeregan count {him|her} as one of their own.", "Friend of Gnomeregan")
tell("city76_honored", "The orcs of Orgrimmar greet {him|her} warmly.")
tell("city76_revered", "The orcs of Orgrimmar have come to trust {him|her}.")
tell("city76_exalted", "The orcs of Orgrimmar count {him|her} as one of their own.", "Friend of Orgrimmar")
tell("city81_honored", "The tauren of Thunder Bluff greet {him|her} warmly.")
tell("city81_revered", "The tauren of Thunder Bluff have come to trust {him|her}.")
tell("city81_exalted", "The tauren of Thunder Bluff count {him|her} as one of their own.", "Friend of Thunder Bluff")
tell("city68_honored", "The Forsaken of the Undercity greet {him|her} warmly.")
tell("city68_revered", "The Forsaken of the Undercity have come to trust {him|her}.")
tell("city68_exalted", "The Forsaken of the Undercity count {him|her} as one of their own.", "Friend of the Undercity")
tell("city530_honored", "The Darkspear trolls greet {him|her} warmly.")
tell("city530_revered", "The Darkspear trolls have come to trust {him|her}.")
tell("city530_exalted", "The Darkspear trolls count {him|her} as one of their own.", "Friend of the Darkspear")

-- Other factions
tell("argent_honored", "The Argent Dawn knows it can count on {him|her}.")
tell("argent_exalted", "{He|She} is counted among the champions of the Argent Dawn.", "Champion of the Dawn")
tell("cenarion_honored", "The druids of the Cenarion Circle speak of {him|her} with respect.")
tell("cenarion_exalted", "The Cenarion Circle holds {him|her} as a guardian of the wild.", "Warden of the Wilds")
tell("timbermaw_friendly", "The Timbermaw let {him|her} cross their lands.")
tell("timbermaw_exalted", "The Timbermaw welcome {him|her} as one of their own.", "Friend of the Furbolgs")
tell("timbermaw_hated", "The Timbermaw remember {him|her} in blood.")
tell("bloodsail_friendly", "The Bloodsail Buccaneers count {him|her} among their friends.")
tell("bloodsail_honored", "They say {he|she} swore allegiance to the Bloodsail.", "Bloodsail {Brother|Sister}")
tell("bootybay_hated", "In Booty Bay, no one speaks {his|her} name without spitting.")
tell("bootybay_exalted", "In Booty Bay, {his|her} credit is good.")
tell("ravenholdt_honored", "Rumor has it {he|she} is welcome at Ravenholdt.")
tell("ravenholdt_exalted", "They say Ravenholdt keeps no secrets from {him|her}.", "Shadow of Ravenholdt")
tell("thorium_honored", "The Thorium Brotherhood values {his|her} work.")
tell("thorium_exalted", "The Thorium Brotherhood has taken {him|her} into its ranks.", "Thorium {Brother|Sister}")
tell("hydraxian_revered", "They say the Hydraxian Waterlords trust {him|her} with their secrets.")
tell("zandalar_honored", "The Zandalar recognize {his|her} worth.")
tell("darkmoon_exalted", "{He|She} is a regular at the Darkmoon Faire.")
tell("nozdormu_honored", "They say the bronze dragonflight keeps an eye on {him|her}.")

-- Battlefields
tell("alterac_730", "{He|She} has proven {himself|herself} in the battles of Alterac Valley.")
tell("alterac_729", "{He|She} has proven {himself|herself} in the battles of Alterac Valley.")
tell("warsong_890", "{He|She} has proven {himself|herself} in the battles of Warsong Gulch.")
tell("warsong_889", "{He|She} has proven {himself|herself} in the battles of Warsong Gulch.")
tell("arathi_509", "{He|She} has proven {himself|herself} in the battles of Arathi Basin.")
tell("arathi_510", "{He|She} has proven {himself|herself} in the battles of Arathi Basin.")

-- Crafts
tell("smith_1", { "{He|She} is often heard at the anvil.", "{His|Her} hands know the weight of the hammer and the heat of the forge." })
tell("smith_2", "{His|Her} blades are known at a glance.", "Master Smith")
tell("mining_1", { "{His|Her} hands bear the dust of the mines.", "{He|She} is often seen coming back from the tunnels, pick on {his|her} shoulder." })
tell("mining_2", "They say {he|she} could find a vein with {his|her} eyes closed.")
tell("herbs_1", "{He|She} knows the herbs along the paths.")
tell("herbs_2", "No plant keeps a secret from {him|her}.")
tell("skinning_1", "{He|She} can skin a beast without spoiling the hide.")
tell("skinning_2", "Trappers speak of {his|her} knife with respect.")
tell("alchemy_1", "{His|Her} clothes smell of sulfur and strange brews.")
tell("alchemy_2", "{His|Her} elixirs fetch their weight in gold.", "the Alchemist")
tell("enchanting_1", "{His|Her} fingers still glow with runes.")
tell("enchanting_2", "They say {he|she} can bind magic to steel.")
tell("engineering_1", "{He|She} always has a tool in hand and an idea in mind.")
tell("engineering_2", "{His|Her} inventions are talked about as far as Gadgetzan.")
tell("leather_1", "{His|Her} hands smell of tanned leather.")
tell("leather_2", "{His|Her} leathers rival the work of the finest workshops.")
tell("tailoring_1", "{He|She} knows how to handle a needle.")
tell("tailoring_2", "{His|Her} cloth is sought after even at court.")
tell("cooking_1", "{His|Her} cooking is welcome by the campfire.")
tell("cooking_2", "They say no inn can match {his|her} table.")
tell("firstaid_1", { "{He|She} knows how to dress a wound.", "{He|She} always carries something to bind a wound." })
tell("firstaid_2", "More than one owes {him|her} their life.")
tell("fishing_1", "{He|She} is often seen by the water, line in hand.")
tell("fishing_2", "Taverns tell tales of {his|her} catches.")

-- War and deeds
tell("hk_1", "{He|She} has already crossed swords with {enemy}.")
tell("hk_2", "A veteran of the skirmishes against {enemy}.")
tell("hk_3", "{His|Her} name makes the ranks of {enemy} tremble.", "Terror of {enemy}")
tell("dk_1", "Some accuse {him|her} of raising a hand against innocents.", nil, "Some accuse {him|her} of having once raised a hand against innocents.")
tell("dk_2", "They say {he|she} has innocent blood on {his|her} hands.", nil, "They say {he|she} once shed innocent blood.")
tell("q_deeprun_rats", "They say {he|she} chased the rats out of the Deeprun Tram.", nil, "They say that long ago {he|she} chased the rats out of the Deeprun Tram.")
tell("q_vancleef", "They say {he|she} was there when VanCleef fell.", nil, "They say that long ago {he|she} was there when VanCleef fell.")
-- The deed as the character names it, in the journal.
catalog.q_deeprun_rats.matter = "the rats of the Deeprun Tram"
catalog.q_vancleef.matter = "the fall of VanCleef"

FRP.addLanguage("en", {
    catalog = catalog,
    character = {
        [1] = { [1] = "upright and loyal", [0] = "kind and generous", [-1] = "generous, but unruly" },
        [0] = { [1] = "devoted to order", [-1] = "unpredictable" },
        [-1] = { [1] = "cold and relentless", [0] = "without scruples", [-1] = "dangerous and lawless" },
    },
    characterFrame = { "They say {he|she} is %s.", "No one doubts that {he|she} is %s." },
    enemy = { Alliance = "the Horde", Horde = "the Alliance" },
    unknownFace = "A face not yet known around here.",
})

local _, FRP = ...

-- Catalogue of facts (docs/conception.md 3.2, 5.2). Written by hand: every line follows the RP rendering rules of
-- section 4 (a witness's point of view, no game terms). Texts use "{masculine|feminine}" for gender agreement.
-- A fact: id, cond (what the snapshot must show), notoriety (0 = too common to tell), axes (good, law),
-- fr/en text (a string, or a list of variants: the one told stays the same for a given character), optional
-- epithet, optional past (events only: quests, deeds; told instead of the text once the deed is old). Verified on Forever 1.60.1 by the probe: factions 469, 69, 54, 47, 72 and
-- skills 164, 186, 129, 185, 356. The other ids are Vanilla's, logged at load when the client does not know them.

local facts = {}
local function add(fact) facts[#facts + 1] = fact end

---------------------------------------------------------------- Capitals

-- Home city of each race: honoured there is ordinary, so the fact is told one step lower.
FRP.HOME_FACTION = { Human = 72, Dwarf = 47, Gnome = 54, NightElf = 69, Orc = 76, Tauren = 81, Scourge = 68, Troll = 530 }

local CITIES = {
    { id = 72, fr = { "les gens de Hurlevent", "de Hurlevent" }, en = { "the people of Stormwind", "of Stormwind" } },
    { id = 47, fr = { "les nains de Forgefer", "de Forgefer" }, en = { "the dwarves of Ironforge", "of Ironforge" } },
    { id = 69, fr = { "les elfes de Darnassus", "de Darnassus" }, en = { "the night elves of Darnassus", "of Darnassus" } },
    { id = 54, fr = { "les gnomes de Gnomeregan", "de Gnomeregan" }, en = { "the gnomes of Gnomeregan", "of Gnomeregan" } },
    { id = 76, fr = { "les orcs d'Orgrimmar", "d'Orgrimmar" }, en = { "the orcs of Orgrimmar", "of Orgrimmar" } },
    { id = 81, fr = { "les taurens des Pitons-du-Tonnerre", "des Pitons-du-Tonnerre" }, en = { "the tauren of Thunder Bluff", "of Thunder Bluff" } },
    { id = 68, fr = { "les Réprouvés de Fossoyeuse", "de Fossoyeuse" }, en = { "the Forsaken of the Undercity", "of the Undercity" } },
    { id = 530, fr = { "les trolls Sombrelance", "des Sombrelance" }, en = { "the Darkspear trolls", "of the Darkspear" } },
}

local CITY_TIERS = {
    { key = "honored", min = 6, notoriety = 1, axes = { law = 1 },
      fr = "{People} {le|la} saluent volontiers.", en = "{People} greet {him|her} warmly." },
    { key = "revered", min = 7, notoriety = 2, axes = { law = 1 },
      fr = "{People} lui accordent leur confiance.", en = "{People} have come to trust {him|her}." },
    { key = "exalted", min = 8, notoriety = 3, axes = { law = 2 },
      fr = "{People} {le|la} comptent parmi les leurs.", en = "{People} count {him|her} as one of their own.",
      epithet = { fr = "{l'Ami|l'Amie} {of}", en = "Friend {of}" } },
}

local function fill(text, people, of)
    return (text:gsub("{People}", (people:gsub("^%l", string.upper))):gsub("{of}", of))
end

for _, city in ipairs(CITIES) do
    for _, tier in ipairs(CITY_TIERS) do
        add({
            id = "city" .. city.id .. "_" .. tier.key, cond = { faction = city.id, min = tier.min },
            notoriety = tier.notoriety, homeNotoriety = tier.notoriety - 1, axes = tier.axes,
            fr = fill(tier.fr, city.fr[1], city.fr[2]), en = fill(tier.en, city.en[1], city.en[2]),
            epithet = tier.epithet and { fr = fill(tier.epithet.fr, "", city.fr[2]), en = fill(tier.epithet.en, "", city.en[2]) },
        })
    end
end

---------------------------------------------------------------- Other factions (reaction: 1 hated ... 8 exalted)

add({ id = "argent_honored", cond = { faction = 529, min = 6 }, notoriety = 2, axes = { good = 1, law = 1 },
    fr = "L'Aube d'argent sait pouvoir compter sur {lui|elle}.", en = "The Argent Dawn knows it can count on {him|her}." })
add({ id = "argent_exalted", cond = { faction = 529, min = 8 }, notoriety = 4, axes = { good = 3, law = 2 },
    fr = "On {le|la} compte parmi les {champions|championnes} de l'Aube d'argent.",
    en = "{He|She} is counted among the champions of the Argent Dawn.",
    epithet = { fr = "{le Champion|la Championne} de l'Aube", en = "Champion of the Dawn" } })
add({ id = "cenarion_honored", cond = { faction = 609, min = 6 }, notoriety = 2, axes = { good = 1 },
    fr = "Les druides du Cercle cénarien parlent {de lui|d'elle} avec respect.",
    en = "The druids of the Cenarion Circle speak of {him|her} with respect." })
add({ id = "cenarion_exalted", cond = { faction = 609, min = 8 }, notoriety = 3, axes = { good = 2 },
    fr = "Le Cercle cénarien {le|la} tient pour {un gardien|une gardienne} des terres sauvages.",
    en = "The Cenarion Circle holds {him|her} as a guardian of the wild.",
    epithet = { fr = "{le Gardien|la Gardienne} des bois", en = "Warden of the Wilds" } })
add({ id = "timbermaw_friendly", cond = { faction = 576, min = 5 }, notoriety = 1, axes = { good = 1 },
    fr = "Les Grumegueules {le|la} laissent traverser leurs terres.", en = "The Timbermaw let {him|her} cross their lands." })
add({ id = "timbermaw_exalted", cond = { faction = 576, min = 8 }, notoriety = 3, axes = { good = 2 },
    fr = "Les Grumegueules {le|la} reçoivent comme {l'un|l'une} des leurs.",
    en = "The Timbermaw welcome {him|her} as one of their own.",
    epithet = { fr = "{l'Ami|l'Amie} des furbolgs", en = "Friend of the Furbolgs" } })
add({ id = "timbermaw_hated", cond = { faction = 576, max = 1 }, notoriety = 2, axes = { good = -1, law = -1 },
    fr = "Les Grumegueules gardent {de lui|d'elle} un souvenir de sang.", en = "The Timbermaw remember {him|her} in blood." })
add({ id = "bloodsail_friendly", cond = { faction = 87, min = 5 }, notoriety = 3, axes = { good = -2, law = -2 },
    fr = "La Voile sanglante {le|la} compte parmi ses amis.",
    en = "The Bloodsail Buccaneers count {him|her} among their friends." })
add({ id = "bloodsail_honored", cond = { faction = 87, min = 6 }, notoriety = 4, axes = { good = -3, law = -3 },
    fr = "On dit qu'{il|elle} a juré fidélité à la Voile sanglante.", en = "They say {he|she} swore allegiance to the Bloodsail.",
    epithet = { fr = "{le Frère|la Sœur} de la Voile", en = "Bloodsail {Brother|Sister}" } })
add({ id = "bootybay_hated", cond = { faction = 21, max = 1 }, notoriety = 2, axes = { good = -1, law = -2 },
    fr = "À Baie-du-Butin, on ne prononce pas son nom sans cracher.",
    en = "In Booty Bay, no one speaks {his|her} name without spitting." })
add({ id = "bootybay_exalted", cond = { faction = 21, min = 8 }, notoriety = 2, axes = { law = -1 },
    fr = "À Baie-du-Butin, on lui fait crédit.", en = "In Booty Bay, {his|her} credit is good." })
add({ id = "ravenholdt_honored", cond = { faction = 349, min = 6 }, notoriety = 2, axes = { good = -1, law = -2 },
    fr = "On murmure qu'{il|elle} a ses entrées à Ravenholdt.", en = "Rumor has it {he|she} is welcome at Ravenholdt." })
add({ id = "ravenholdt_exalted", cond = { faction = 349, min = 8 }, notoriety = 3, axes = { good = -1, law = -3 },
    fr = "On dit que Ravenholdt n'a plus de secrets pour {lui|elle}.", en = "They say Ravenholdt keeps no secrets from {him|her}.",
    epithet = { fr = "l'Ombre de Ravenholdt", en = "Shadow of Ravenholdt" } })
add({ id = "thorium_honored", cond = { faction = 59, min = 6 }, notoriety = 2, axes = { law = 1 },
    fr = "La Confrérie du thorium apprécie son ouvrage.", en = "The Thorium Brotherhood values {his|her} work." })
add({ id = "thorium_exalted", cond = { faction = 59, min = 8 }, notoriety = 3, axes = { law = 1 },
    fr = "La Confrérie du thorium {l'a reçu|l'a reçue} parmi ses membres.",
    en = "The Thorium Brotherhood has taken {him|her} into its ranks.",
    epithet = { fr = "{le Frère|la Sœur} du thorium", en = "Thorium {Brother|Sister}" } })
add({ id = "hydraxian_revered", cond = { faction = 749, min = 7 }, notoriety = 3,
    fr = "On dit que les Hydraxiens lui confient leurs secrets.",
    en = "They say the Hydraxian Waterlords trust {him|her} with their secrets." })
add({ id = "zandalar_honored", cond = { faction = 270, min = 6 }, notoriety = 3, axes = { good = 1 },
    fr = "Les Zandalari reconnaissent sa valeur.", en = "The Zandalar recognize {his|her} worth." })
add({ id = "darkmoon_exalted", cond = { faction = 909, min = 8 }, notoriety = 2, axes = { law = -1 },
    fr = "{Il|Elle} a ses habitudes à la foire de Sombrelune.", en = "{He|She} is a regular at the Darkmoon Faire." })
add({ id = "nozdormu_honored", cond = { faction = 910, min = 6 }, notoriety = 4,
    fr = "On dit que le vol de bronze garde un œil sur {lui|elle}.",
    en = "They say the bronze dragonflight keeps an eye on {him|her}." })

-- Battlefields: both sides' factions tell the same story.
local FIELDS = {
    { ids = { 730, 729 }, key = "alterac", fr = "de la vallée d'Alterac", en = "Alterac Valley" },
    { ids = { 890, 889 }, key = "warsong", fr = "du goulet des Chanteguerres", en = "Warsong Gulch" },
    { ids = { 509, 510 }, key = "arathi", fr = "du bassin d'Arathi", en = "Arathi Basin" },
}
for _, field in ipairs(FIELDS) do
    for _, id in ipairs(field.ids) do
        add({ id = field.key .. "_" .. id, cond = { faction = id, min = 8 }, notoriety = 3, axes = { law = 1 },
            fr = "{Il|Elle} a fait ses preuves dans les combats " .. field.fr .. ".",
            en = "{He|She} has proven {himself|herself} in the battles of " .. field.en .. "." })
    end
end

---------------------------------------------------------------- Crafts (skill line id, first and master rank)

local CRAFTS = {
    { skill = 164, key = "smith",
      fr = { { "On l'entend souvent frapper l'enclume.", "Ses mains connaissent le poids du marteau et la chaleur de la forge." },
             "Ses lames se reconnaissent au premier coup d'œil." },
      en = { { "{He|She} is often heard at the anvil.", "{His|Her} hands know the weight of the hammer and the heat of the forge." },
             "{His|Her} blades are known at a glance." },
      epithet = { fr = "{le Maître forgeron|la Maîtresse forgeronne}", en = "Master Smith" } },
    { skill = 186, key = "mining",
      fr = { { "Ses mains portent la poussière des mines.", "On {le|la} voit souvent revenir des galeries, la pioche sur l'épaule." },
             "On {le|la} dit capable de trouver un filon les yeux fermés." },
      en = { { "{His|Her} hands bear the dust of the mines.", "{He|She} is often seen coming back from the tunnels, pick on {his|her} shoulder." },
             "They say {he|she} could find a vein with {his|her} eyes closed." } },
    { skill = 182, key = "herbs",
      fr = { "{Il|Elle} connaît les herbes des sentiers.", "Nulle plante n'a de secret pour {lui|elle}." },
      en = { "{He|She} knows the herbs along the paths.", "No plant keeps a secret from {him|her}." } },
    { skill = 393, key = "skinning",
      fr = { "{Il|Elle} sait dépouiller une bête sans gâcher le cuir.", "Les trappeurs parlent de son couteau avec respect." },
      en = { "{He|She} can skin a beast without spoiling the hide.", "Trappers speak of {his|her} knife with respect." } },
    { skill = 171, key = "alchemy",
      fr = { "Ses vêtements sentent le soufre et les fioles.", "Ses élixirs se paient à prix d'or." },
      en = { "{His|Her} clothes smell of sulfur and vials.", "{His|Her} elixirs fetch their weight in gold." },
      epithet = { fr = "l'Alchimiste", en = "the Alchemist" } },
    { skill = 333, key = "enchanting",
      fr = { "Ses doigts gardent l'éclat des runes.", "On {le|la} dit capable de lier la magie à l'acier." },
      en = { "{His|Her} fingers still glow with runes.", "They say {he|she} can bind magic to steel." } },
    { skill = 202, key = "engineering",
      fr = { "{Il|Elle} a toujours un outil à la main et une idée en tête.", "On parle de ses inventions jusqu'à Gadgetzan." },
      en = { "{He|She} always has a tool in hand and an idea in mind.", "{His|Her} inventions are talked about as far as Gadgetzan." } },
    { skill = 165, key = "leather",
      fr = { "Ses mains sentent le cuir tanné.", "Ses cuirs valent ceux des meilleurs ateliers." },
      en = { "{His|Her} hands smell of tanned leather.", "{His|Her} leathers rival the finest workshops." } },
    { skill = 197, key = "tailoring",
      fr = { "{Il|Elle} sait manier l'aiguille.", "Ses étoffes sont recherchées jusque dans les cours." },
      en = { "{He|She} knows how to handle a needle.", "{His|Her} cloth is sought after even at court." } },
    { skill = 185, key = "cooking",
      fr = { "On apprécie sa cuisine au coin du feu.", "On dit qu'aucune auberge ne vaut sa table." },
      en = { "{His|Her} cooking is welcome by the campfire.", "They say no inn can match {his|her} table." } },
    { skill = 129, key = "firstaid", masterAxes = { good = 1 },
      fr = { { "{Il|Elle} sait panser une blessure.", "{Il|Elle} porte toujours de quoi bander une plaie." },
             "Plus d'un lui doit la vie." },
      en = { { "{He|She} knows how to dress a wound.", "{He|She} always carries something to bind a wound." },
             "More than one owes {him|her} their life." } },
    { skill = 356, key = "fishing",
      fr = { "On {le|la} croise souvent au bord de l'eau, la ligne à la main.", "On raconte ses prises dans les tavernes." },
      en = { "{He|She} is often seen by the water, line in hand.", "Taverns tell tales of {his|her} catches." } },
}
FRP.CRAFT_FIRST, FRP.CRAFT_MASTER = 50, 225
for _, craft in ipairs(CRAFTS) do
    add({ id = craft.key .. "_1", cond = { skill = craft.skill, min = FRP.CRAFT_FIRST }, notoriety = 1,
        fr = craft.fr[1], en = craft.en[1] })
    add({ id = craft.key .. "_2", cond = { skill = craft.skill, min = FRP.CRAFT_MASTER }, notoriety = 3, axes = craft.masterAxes,
        fr = craft.fr[2], en = craft.en[2], epithet = craft.epithet })
end

---------------------------------------------------------------- War and deeds

-- {enemy}: the other faction, filled at render time.
add({ id = "hk_1", cond = { honorKills = 50 }, notoriety = 1, axes = { law = 1 },
    fr = "{Il|Elle} a déjà croisé le fer avec {enemy}.", en = "{He|She} has already crossed swords with {enemy}." })
add({ id = "hk_2", cond = { honorKills = 1000 }, notoriety = 2, axes = { law = 1 },
    fr = "{Un vétéran|Une vétérane} des escarmouches contre {enemy}.", en = "A veteran of the skirmishes against {enemy}." })
add({ id = "hk_3", cond = { honorKills = 10000 }, notoriety = 3, axes = { law = 1 },
    fr = "Son nom fait frémir dans les rangs de {enemy}.", en = "{His|Her} name makes the ranks of {enemy} tremble.",
    epithet = { fr = "la Terreur de {enemy}", en = "Terror of {enemy}" } })
add({ id = "dk_1", cond = { dishonorable = 1 }, notoriety = 2, axes = { good = -2 },
    fr = "Certains l'accusent d'avoir levé la main sur des innocents.",
    en = "Some accuse {him|her} of raising a hand against innocents.",
    past = { fr = "Certains l'accusent d'avoir jadis levé la main sur des innocents.",
             en = "Some accuse {him|her} of having once raised a hand against innocents." } })
add({ id = "dk_2", cond = { dishonorable = 10 }, notoriety = 3, axes = { good = -3 },
    fr = "On dit qu'{il|elle} a du sang innocent sur les mains.",
    en = "They say {he|she} has innocent blood on {his|her} hands.",
    past = { fr = "On dit qu'{il|elle} a jadis versé le sang d'innocents.", en = "They say {he|she} once shed innocent blood." } })

-- Quests: ids of Vanilla, to check in the "Why?" view (it shows the game's own title).
add({ id = "q_deeprun_rats", cond = { quest = 6661 }, notoriety = 1,
    fr = "On raconte qu'{il|elle} a chassé les rats du tram des profondeurs.",
    en = "They say {he|she} chased the rats out of the Deeprun Tram.",
    past = { fr = "On raconte qu'autrefois, {il|elle} a chassé les rats du tram des profondeurs.",
             en = "They say that long ago {he|she} chased the rats out of the Deeprun Tram." } })
add({ id = "q_vancleef", cond = { any = { { quest = 166 }, { stat = 63570 } } }, notoriety = 3, axes = { good = 2, law = 1 },
    fr = "On raconte qu'{il|elle} était là quand Van Cleef est tombé.", en = "They say {he|she} was there when VanCleef fell.",
    past = { fr = "On raconte qu'autrefois, {il|elle} était là quand Van Cleef est tombé.",
             en = "They say that long ago {he|she} was there when VanCleef fell." } })

FRP.CATALOG = facts

---------------------------------------------------------------- Character (the two axes, docs/conception.md 5.3)

-- Cell [good][law], each -1, 0 or 1; nil = nothing told. "{m|f}" agreement as in the facts.
FRP.CHARACTER = {
    [1] = { [1] = { fr = "{droit et loyal|droite et loyale}", en = "upright and loyal" },
            [0] = { fr = "{bon et généreux|bonne et généreuse}", en = "kind and generous" },
            [-1] = { fr = "{généreux, mais insoumis|généreuse, mais insoumise}", en = "generous, but unruly" } },
    [0] = { [1] = { fr = "{attaché|attachée} à l'ordre", en = "devoted to order" },
            [-1] = { fr = "imprévisible", en = "unpredictable" } },
    [-1] = { [1] = { fr = "{froid et implacable|froide et implacable}", en = "cold and relentless" },
             [0] = { fr = "sans scrupules", en = "without scruples" },
             [-1] = { fr = "{dangereux et sans foi ni loi|dangereuse et sans foi ni loi}", en = "dangerous and lawless" } },
}
FRP.CHARACTER_FRAME = {
    fr = { "On {le|la} dit %s.", "Nul ne doute qu'{il|elle} soit %s." },
    en = { "They say {he|she} is %s.", "No one doubts that {he|she} is %s." },
}
FRP.ENEMY = {
    fr = { Alliance = "la Horde", Horde = "l'Alliance" },
    en = { Alliance = "the Horde", Horde = "the Alliance" },
}
FRP.UNKNOWN_FACE = { fr = "Un visage encore inconnu par ici.", en = "A face not yet known around here." }

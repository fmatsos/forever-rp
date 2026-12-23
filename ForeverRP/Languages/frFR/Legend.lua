local _, FRP = ...

-- French (frFR): the legend, told by people of the world.

local catalog = {}
local function tell(id, text, epithet, past) catalog[id] = { text = text, epithet = epithet, past = past } end

-- Capitals
tell("city72_honored", "Les gens de Hurlevent {le|la} saluent volontiers.")
tell("city72_revered", "Les gens de Hurlevent lui accordent leur confiance.")
tell("city72_exalted", "Les gens de Hurlevent {le|la} comptent parmi les leurs.", "{l'Ami|l'Amie} de Hurlevent")
tell("city47_honored", "Les nains de Forgefer {le|la} saluent volontiers.")
tell("city47_revered", "Les nains de Forgefer lui accordent leur confiance.")
tell("city47_exalted", "Les nains de Forgefer {le|la} comptent parmi les leurs.", "{l'Ami|l'Amie} de Forgefer")
tell("city69_honored", "Les elfes de Darnassus {le|la} saluent volontiers.")
tell("city69_revered", "Les elfes de Darnassus lui accordent leur confiance.")
tell("city69_exalted", "Les elfes de Darnassus {le|la} comptent parmi les leurs.", "{l'Ami|l'Amie} de Darnassus")
tell("city54_honored", "Les gnomes de Gnomeregan {le|la} saluent volontiers.")
tell("city54_revered", "Les gnomes de Gnomeregan lui accordent leur confiance.")
tell("city54_exalted", "Les gnomes de Gnomeregan {le|la} comptent parmi les leurs.", "{l'Ami|l'Amie} de Gnomeregan")
tell("city76_honored", "Les orcs d'Orgrimmar {le|la} saluent volontiers.")
tell("city76_revered", "Les orcs d'Orgrimmar lui accordent leur confiance.")
tell("city76_exalted", "Les orcs d'Orgrimmar {le|la} comptent parmi les leurs.", "{l'Ami|l'Amie} d'Orgrimmar")
tell("city81_honored", "Les taurens des Pitons-du-Tonnerre {le|la} saluent volontiers.")
tell("city81_revered", "Les taurens des Pitons-du-Tonnerre lui accordent leur confiance.")
tell("city81_exalted", "Les taurens des Pitons-du-Tonnerre {le|la} comptent parmi les leurs.", "{l'Ami|l'Amie} des Pitons-du-Tonnerre")
tell("city68_honored", "Les Réprouvés de Fossoyeuse {le|la} saluent volontiers.")
tell("city68_revered", "Les Réprouvés de Fossoyeuse lui accordent leur confiance.")
tell("city68_exalted", "Les Réprouvés de Fossoyeuse {le|la} comptent parmi les leurs.", "{l'Ami|l'Amie} de Fossoyeuse")
tell("city530_honored", "Les trolls Sombrelance {le|la} saluent volontiers.")
tell("city530_revered", "Les trolls Sombrelance lui accordent leur confiance.")
tell("city530_exalted", "Les trolls Sombrelance {le|la} comptent parmi les leurs.", "{l'Ami|l'Amie} des Sombrelance")

-- Other factions
tell("argent_honored", "L'Aube d'argent sait pouvoir compter sur {lui|elle}.")
tell("argent_exalted", "On {le|la} compte parmi les {champions|championnes} de l'Aube d'argent.", "{le Champion|la Championne} de l'Aube")
tell("cenarion_honored", "Les druides du Cercle cénarien parlent {de lui|d'elle} avec respect.")
tell("cenarion_exalted", "Le Cercle cénarien {le|la} tient pour {un gardien|une gardienne} des terres sauvages.", "{le Gardien|la Gardienne} des bois")
tell("timbermaw_friendly", "Les Grumegueules {le|la} laissent traverser leurs terres.")
tell("timbermaw_exalted", "Les Grumegueules {le|la} reçoivent comme {l'un|l'une} des leurs.", "{l'Ami|l'Amie} des furbolgs")
tell("timbermaw_hated", "Les Grumegueules gardent {de lui|d'elle} un souvenir de sang.")
tell("bloodsail_friendly", "La Voile sanglante {le|la} compte parmi ses amis.")
tell("bloodsail_honored", "On dit qu'{il|elle} a juré fidélité à la Voile sanglante.", "{le Frère|la Sœur} de la Voile")
tell("bootybay_hated", "À Baie-du-Butin, on ne prononce pas son nom sans cracher.")
tell("bootybay_exalted", "À Baie-du-Butin, on lui fait crédit.")
tell("ravenholdt_honored", "On murmure qu'{il|elle} a ses entrées à Ravenholdt.")
tell("ravenholdt_exalted", "On dit que Ravenholdt n'a plus de secrets pour {lui|elle}.", "l'Ombre de Ravenholdt")
tell("thorium_honored", "La Confrérie du thorium apprécie son ouvrage.")
tell("thorium_exalted", "La Confrérie du thorium {l'a reçu|l'a reçue} parmi ses membres.", "{le Frère|la Sœur} du thorium")
tell("hydraxian_revered", "On dit que les Hydraxiens lui confient leurs secrets.")
tell("zandalar_honored", "Les Zandalari reconnaissent sa valeur.")
tell("darkmoon_exalted", "{Il|Elle} a ses habitudes à la foire de Sombrelune.")
tell("nozdormu_honored", "On dit que le vol de bronze garde un œil sur {lui|elle}.")

-- Battlefields
tell("alterac_730", "{Il|Elle} a fait ses preuves dans les combats de la vallée d'Alterac.")
tell("alterac_729", "{Il|Elle} a fait ses preuves dans les combats de la vallée d'Alterac.")
tell("warsong_890", "{Il|Elle} a fait ses preuves dans les combats du goulet des Chanteguerres.")
tell("warsong_889", "{Il|Elle} a fait ses preuves dans les combats du goulet des Chanteguerres.")
tell("arathi_509", "{Il|Elle} a fait ses preuves dans les combats du bassin d'Arathi.")
tell("arathi_510", "{Il|Elle} a fait ses preuves dans les combats du bassin d'Arathi.")

-- Crafts
tell("smith_1", { "On l'entend souvent frapper l'enclume.", "Ses mains connaissent le poids du marteau et la chaleur de la forge." })
tell("smith_2", "Ses lames se reconnaissent au premier coup d'œil.", "{le Maître forgeron|la Maîtresse forgeronne}")
tell("mining_1", { "Ses mains portent la poussière des mines.", "On {le|la} voit souvent revenir des galeries, la pioche sur l'épaule." })
tell("mining_2", "On {le|la} dit capable de trouver un filon les yeux fermés.")
tell("herbs_1", "{Il|Elle} connaît les herbes des sentiers.")
tell("herbs_2", "Nulle plante n'a de secret pour {lui|elle}.")
tell("skinning_1", "{Il|Elle} sait dépouiller une bête sans gâcher le cuir.")
tell("skinning_2", "Les trappeurs parlent de son couteau avec respect.")
tell("alchemy_1", "Ses vêtements sentent le soufre et les fioles.")
tell("alchemy_2", "Ses élixirs se paient à prix d'or.", "l'Alchimiste")
tell("enchanting_1", "Ses doigts gardent l'éclat des runes.")
tell("enchanting_2", "On {le|la} dit capable de lier la magie à l'acier.")
tell("engineering_1", "{Il|Elle} a toujours un outil à la main et une idée en tête.")
tell("engineering_2", "On parle de ses inventions jusqu'à Gadgetzan.")
tell("leather_1", "Ses mains sentent le cuir tanné.")
tell("leather_2", "Ses cuirs valent ceux des meilleurs ateliers.")
tell("tailoring_1", "{Il|Elle} sait manier l'aiguille.")
tell("tailoring_2", "Ses étoffes sont recherchées jusque dans les cours.")
tell("cooking_1", "On apprécie sa cuisine au coin du feu.")
tell("cooking_2", "On dit qu'aucune auberge ne vaut sa table.")
tell("firstaid_1", { "{Il|Elle} sait panser une blessure.", "{Il|Elle} porte toujours de quoi bander une plaie." })
tell("firstaid_2", "Plus d'un lui doit la vie.")
tell("fishing_1", "On {le|la} croise souvent au bord de l'eau, la ligne à la main.")
tell("fishing_2", "On raconte ses prises dans les tavernes.")

-- War and deeds
tell("hk_1", "{Il|Elle} a déjà croisé le fer avec {enemy}.")
tell("hk_2", "{Un vétéran|Une vétérane} des escarmouches contre {enemy}.")
tell("hk_3", "Son nom fait frémir dans les rangs de {enemy}.", "la Terreur de {enemy}")
tell("dk_1", "Certains l'accusent d'avoir levé la main sur des innocents.", nil, "Certains l'accusent d'avoir jadis levé la main sur des innocents.")
tell("dk_2", "On dit qu'{il|elle} a du sang innocent sur les mains.", nil, "On dit qu'{il|elle} a jadis versé le sang d'innocents.")
tell("q_deeprun_rats", "On raconte qu'{il|elle} a chassé les rats du tram des profondeurs.", nil, "On raconte qu'autrefois, {il|elle} a chassé les rats du tram des profondeurs.")
tell("q_vancleef", "On raconte qu'{il|elle} était là quand VanCleef est tombé.", nil, "On raconte qu'autrefois, {il|elle} était là quand VanCleef est tombé.")
catalog.q_deeprun_rats.matter = "les rats du tram des profondeurs"
catalog.q_vancleef.matter = "la fin de VanCleef"

FRP.addLanguage("fr", {
    catalog = catalog,
    character = {
        [1] = { [1] = "{droit et loyal|droite et loyale}", [0] = "{bon et généreux|bonne et généreuse}", [-1] = "{généreux, mais insoumis|généreuse, mais insoumise}" },
        [0] = { [1] = "{attaché|attachée} à l'ordre", [-1] = "imprévisible" },
        [-1] = { [1] = "{froid et implacable|froide et implacable}", [0] = "sans scrupules", [-1] = "{dangereux et sans foi ni loi|dangereuse et sans foi ni loi}" },
    },
    characterFrame = { "On {le|la} dit %s.", "Nul ne doute qu'{il|elle} soit %s." },
    enemy = { Alliance = "la Horde", Horde = "l'Alliance" },
    unknownFace = "Un visage encore inconnu par ici.",
})

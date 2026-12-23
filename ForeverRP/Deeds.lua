local _, FRP = ...

-- Second edition of the catalogue of facts (docs/conception.md 13), French: deeds, dungeons, classes, crafts, factions,
-- travels, habits. Same rules as Catalog.lua. Every id was checked in the tables of the Forever client: quests in QuestV2,
-- statistics and zones as the probe read them. A client in another language does not load this file: it keeps the first
-- edition until it has its own texts.
--
-- matter: the deed as the character names it, in the journal and in their speeches ("le croc de Vagash"): a noun phrase
-- that stands alone, no verb.

local function add(fact, text)
    fact.fr, fact.edition = text, 2
    FRP.CATALOG[#FRP.CATALOG + 1] = fact
end

-- One of several quests (the same deed for each side, class or people), or a statistic, proves it.
local function proof(quests, stat, min)
    local any = {}
    for quest in tostring(quests or ""):gmatch("%d+") do any[#any + 1] = { quest = tonumber(quest) } end
    if stat then any[#any + 1] = { stat = stat, min = min or 1 } end
    return #any == 1 and any[1] or { any = any }
end
local function deed(id, quests, notoriety, text, matter, more)
    local fact = more or {}
    fact.id, fact.cond, fact.notoriety, fact.matter, fact.kind = id, proof(quests, fact.stat), notoriety, matter, fact.kind or "deed"
    if fact.epithet then fact.epithet = { fr = fact.epithet } end
    add(fact, text)
end

local FIRST_EDITION = { q_deeprun_rats = "les rats du tram des profondeurs", q_vancleef = "la fin de Van Cleef" }
for _, fact in ipairs(FRP.CATALOG) do fact.matter = FIRST_EDITION[fact.id] end

---------------------------------------------------------------- First steps

-- Dwarves and gnomes
deed("vagash", 314, 1, "{Il|Elle} a rapporté le croc de Vagash, et les troupeaux de Dun Morogh dorment mieux.", "le croc de Vagash")
deed("frostmane", 287, 1, "{Il|Elle} est {entré|entrée} dans le repaire des Crins-de-Givre, et en est {ressorti|ressortie}.", "le repaire des Crins-de-Givre")
deed("macgrann", 312, 1, "On raconte qu'{il|elle} a retrouvé la viande volée de Tundra MacGrann.", "la réserve de Tundra MacGrann")
deed("barrel", 310, 1, "On {le|la} soupçonne d'avoir échangé un tonneau chez Tonnebière.", "le tonneau de Tonnebière", { axes = { law = -1 } })
deed("miners", 433, 1, "Des mineurs de Dun Morogh lui doivent d'avoir revu le jour.", "le sauvetage des mineurs de Dun Morogh", { axes = { good = 1 } })
deed("pilot", 417, 1, "{Il|Elle} a vengé un pilote perdu dans les neiges de Dun Morogh.", "la griffe de Griffe galeuse")
deed("towers", 237, 1, "On {l'a vu|l'a vue} défendre les tours du Loch Modan contre les troggs.", "la défense des tours du Loch Modan", { axes = { law = 1 } })
deed("grawmug", 217, 2, "Au Loch Modan, c'est {lui|elle} qu'on remercie pour la mort du chef des troggs.", "la mort du chef des troggs", { axes = { law = 1 } })
deed("daryl", 258, 1, "Même Daryl le Jeune reconnaît qu'{il|elle} sait chasser.", "le défi de Daryl le Jeune")
deed("idols", 297, 1, "Les fouilleurs de Baguefer lui doivent quelques idoles de pierre.", "les idoles des fouilles de Baguefer")
deed("bingles", 2038, 1, "{Il|Elle} a retrouvé les outils de Bingles Explonheimer, et Bingles n'en revient pas.", "les outils de Bingles")
deed("caravan", 309, 1, "{Il|Elle} a défendu la caravane de Baguefer.", "la caravane de Baguefer")
deed("dam", 283, 2, "Si le barrage du Loch Modan tient encore, on dit qu'{il|elle} y est pour quelque chose.", "le barrage du Loch Modan", { axes = { law = 1 } })
deed("sooty", 531, 2, "Les pérégrins racontent encore comment {il|elle} a eu le vieux Noiraud.", "la chasse au vieux Noiraud")
deed("choksul", 256, 2, "Au coin du feu, on raconte qu'{il|elle} a fait tomber Chok'sul, l'ogre du Loch Modan.", "la chute de l'ogre Chok'sul")
-- Humans
deed("princess_pig", 88, 1, "Du côté d'Elwynn, on parle encore de {lui|d'elle} et d'une truie nommée Princesse.", "l'affaire de la truie Princesse")
deed("lovers", 114, 1, "Deux amoureux d'Elwynn lui doivent leur fuite.", "la fuite des amoureux d'Elwynn", { axes = { good = 1, law = -1 } })
deed("lost_guards", 37, 1, "{Il|Elle} a retrouvé la trace des gardes perdus d'Elwynn.", "la recherche des gardes perdus d'Elwynn")
deed("lighthouse", 103, 1, "Si le phare de l'Ouest brille encore, c'est un peu grâce à {lui|elle}.", "la flamme du phare de l'Ouest")
deed("murkeye", 104, 2, "On raconte qu'{il|elle} a débarrassé la côte du Vieux Troubloeil.", "la fin du Vieux Troubloeil")
deed("militia", 14, 2, "Dans la marche de l'Ouest, la milice du peuple {le|la} compte parmi les siens.", "la milice du peuple", { axes = { law = 1 } })
-- Night elves
deed("teldrassil", "935", 1, "On {l'a vu|l'a vue} porter l'eau des puits de lune à travers Teldrassil.", "l'eau des puits de lune")
deed("ferocitas", 2459, 1, "{Il|Elle} a affronté Ferocitas, le Mangeur de rêves.", "le combat contre le Mangeur de rêves")
deed("oakenscowl", 2499, 1, "Froncechêne est tombé sous ses coups, et le vieux bois craque moins la nuit.", "la chute de Froncechêne")
deed("mist", 938, 1, "Au coin du feu, on raconte qu'{il|elle} a ramené une bête égarée à sa maîtresse, dans les bois de Teldrassil.", "la bête nommée Brume", { axes = { good = 1 } })
deed("claw_druid", 2561, 1, "{Il|Elle} a rendu la paix à un druide de la Griffe.", "le druide de la Griffe", { axes = { good = 1 } })
-- Orcs and trolls
deed("zalazane", 826, 1, "Au village de Sen'jin, on se souvient qu'{il|elle} a rapporté la tête de Zalazane.", "la tête de Zalazane")
deed("minshina", 808, 1, "On raconte qu'{il|elle} a repris le crâne de Minshina aux îles de l'Écho.", "le crâne de Minshina", { axes = { good = 1 } })
deed("hidden_enemies", 5730, 2, "On dit qu'{il|elle} a mis au jour des ennemis cachés jusque dans Orgrimmar.", "les ennemis cachés d'Orgrimmar", { axes = { law = 1 } })
-- Tauren
deed("wells", 760, 1, "Les puits de Mulgore sont plus clairs depuis son passage.", "les puits de Mulgore", { axes = { good = 1 } })
deed("vision", 772, 1, "{Il|Elle} a bu l'eau des Prophètes et suivi sa vision.", "le rite de vision")
deed("earthmother", 776, 2, "{Il|Elle} a accompli les rites de la Terre-mère, et Cairne le sait.", "les rites de la Terre-mère", { axes = { law = 1 } })
-- Forsaken
deed("marla", 6395, 1, "Au Glas, on dit qu'{il|elle} a exaucé le dernier vœu d'une morte.", "la dernière volonté de Marla", { axes = { good = 1 } })
deed("scarlet_tirisfal", 372, 1, "Les Écarlates de Tirisfal ont appris à craindre son pas.", "la guerre contre les Écarlates de Tirisfal")
deed("lich", 411, 1, "On murmure qu'{il|elle} a aidé une liche à rentrer chez les siens.", "le retour de la liche", { axes = { good = -1 } })
deed("new_plague", 492, 1, "On murmure qu'{il|elle} a prêté la main aux apothicaires de Fossoyeuse.", "l'essai des apothicaires", { axes = { good = -1 } })
deed("crypt", 408, 1, "Au coin du feu, on raconte qu'{il|elle} est {descendu|descendue} dans la crypte des Agamand, et en est {remonté|remontée}.", "la crypte des Agamand")

---------------------------------------------------------------- Young lands

deed("stranded", "4733 4731 4732 4728 4730", 1, "À Auberdine, on se souvient {de lui|d'elle} et des bêtes échouées sur la grève.", "les bêtes échouées de Sombrivage")
deed("anaya", 963, 1, "{Il|Elle} a libéré une âme qui attendait son amour depuis trop longtemps.", "l'âme d'Anaya", { axes = { good = 1 } })
deed("murkdeep", 4740, 2, "Les murlocs de Sombrivage n'ont plus de Fondeboue, et l'on sait à qui ils le doivent.", "la mort de Fondeboue")
deed("sleeper", 5321, 2, "{Il|Elle} a mené un druide endormi à bon port, en le réveillant tout du long.", "le druide qui s'endormait")
deed("althalaxx", "981 1143", 2, "On dit que la tour d'Althalaxx s'est tue depuis son passage.", "la tour d'Althalaxx", { axes = { good = 1 } })
deed("elune_scythe", 1044, 2, "À Darnassus, on sait qu'{il|elle} a suivi la piste de la faux d'Élune.", "la faux d'Élune")
deed("great_hunt", 247, 2, "{Il|Elle} a mené à son terme la grande chasse d'Orneval.", "la grande chasse d'Orneval")
deed("ruul", 6482, 2, "Un tauren nommé Ruul Sabot-de-neige lui doit sa liberté.", "la liberté de Ruul", { axes = { good = 1 } })
deed("foulweald", 6621, 2, "On raconte qu'{il|elle} a planté une bannière chez les Vile-sylve, et l'a tenue.", "la bannière chez les Vile-sylve")
deed("arugal_folly", 99, 1, "On {l'a vu|l'a vue} chasser les worgens autour de Bois-du-Bûcher.", "la chasse aux worgens de Bois-du-Bûcher")
deed("ivar", 425, 1, "{Il|Elle} a rapporté la tête d'Ivar l'Infect.", "la tête d'Ivar l'Infect")
deed("thule", 442, 2, "Au Sépulcre, on n'a pas oublié qu'{il|elle} a mené l'attaque sur l'île de Fenris.", "l'attaque de l'île de Fenris")
deed("weaver", 480, 2, "On dit qu'un archimage de Dalaran {l'a croisé|l'a croisée} dans la forêt des Pins argentés, et n'a pu le raconter.", "l'archimage de la forêt des Pins argentés", { axes = { good = -1 } })
deed("counterattack", 4021, 2, "À la Croisée, on raconte qu'{il|elle} a tenu tête à Krom'zar et à ses centaures.", "la bataille contre Krom'zar", { axes = { law = 1 } })
deed("ishaawak", 873, 2, "Au coin du feu, on raconte qu'{il|elle} a tué Isha Awak dans les eaux des Tarides.", "la mort d'Isha Awak")
deed("echeyakee", 881, 1, "On dit qu'{il|elle} a fait venir Echeyakee au son du cor, et que la bête n'en est pas repartie.", "la chasse d'Echeyakee")
deed("within", 906, 2, "{Il|Elle} a rapporté le crâne de Lok à la Croisée, et l'on y a parlé de trahison.", "le crâne de Lok")
deed("gerenzo", 1096, 2, "{Il|Elle} a pris son bras à Gerenzo Siffleclef, sans lui demander son avis.", "le bras de Gerenzo Siffleclef")
deed("gathilzogg", 169, 2, "Comté-du-Lac dort mieux depuis qu'{il|elle} a rapporté la tête de Gath'Ilzogg.", "la tête de Gath'Ilzogg", { axes = { law = 1 } })
deed("tharilzun", 19, 2, "On raconte que Tharil'zun s'est trouvé sur son chemin. Mauvaise idée.", "la tête de Tharil'zun")
deed("morganth", 249, 2, "On dit que Morganth n'est jamais redescendu de sa tour, depuis qu'{il|elle} y est {monté|montée}.", "la fin de Morganth")
deed("sanders", 140, 2, "On dit qu'{il|elle} a trouvé le trésor du capitaine Sanders. {Il|Elle} n'en parle pas.", "le trésor du capitaine Sanders")
deed("stalvan", 98, 2, "À Sombre-Comté, on dit que c'est {lui|elle} qui a mis fin à la légende de Stalvan.", "la légende de Stalvan", { axes = { good = 1 } })
deed("ladimore", 231, 2, "On {l'a vu|l'a vue} déposer une bague sur une tombe de Colline-aux-Corbeaux.", "la bague des Ladimore", { axes = { good = 1 } })
deed("morbent", 55, 2, "On raconte que Morbent Lagangrène a trouvé son maître à Colline-aux-Corbeaux.", "la fin de Morbent Lagangrène", { axes = { good = 1 } })
deed("audience", 396, 2, "On dit qu'{il|elle} a parlé au roi, à Hurlevent, et que le roi a écouté.", "l'audience du roi", { axes = { law = 1 } })
deed("diplomat", 1267, 3, "On murmure qu'{il|elle} a suivi la trace d'un diplomate disparu, jusqu'aux marais d'Âprefange.", "le diplomate disparu")
deed("nekrosh", 474, 2, "Dans les Paluns, on sait qui a rapporté la tête de Nek'rosh.", "la tête de Nek'rosh", { axes = { law = 1 } })
deed("cursed_crew", 293, 2, "On raconte qu'{il|elle} a levé la malédiction d'un équipage noyé.", "l'équipage maudit des Paluns", { axes = { good = 1 } })
deed("hillsbrad", 550, 2, "Les fermiers de Hautebrande baissent la voix quand on parle {de lui|d'elle}.", "la bataille de Hautebrande", { axes = { good = -1 } })
deed("agony", 524, 2, "On dit qu'{il|elle} a livré un baril à des prisonniers de Hautebrande, et qu'aucun n'a revu sa ferme.", "le baril des prisonniers", { axes = { good = -2 } })
deed("taretha", 508, 2, "{Il|Elle} a rapporté le pendentif de Taretha à ceux qui ne l'ont pas oubliée.", "le pendentif de Taretha", { axes = { good = 1 } })
deed("helcular", 553, 2, "On murmure qu'{il|elle} a réveillé Helcular, et l'a laissé se venger.", "la vengeance d'Helcular", { axes = { good = -1 } })
deed("dark_council", 537, 2, "Austrivage lui doit la fin d'un conseil de sorciers, dans les montagnes d'Alterac.", "le conseil noir d'Alterac", { axes = { law = 1 } })
deed("arikara", 5088, 2, "Aux Mille pointes, on raconte qu'{il|elle} a abattu Arikara, l'esprit de vengeance.", "la mort d'Arikara")
deed("last_voyage", 1394, 2, "{Il|Elle} a accompagné quelqu'un jusqu'au bout de son dernier voyage.", "un dernier voyage", { axes = { good = 1 } })

---------------------------------------------------------------- Far lands

deed("obrien", 667, 2, "{Il|Elle} a défendu Shakes O'Breen contre ce qui sortait des vagues.", "la défense de Shakes O'Breen")
deed("myzrael", 656, 3, "On dit qu'{il|elle} a appelé la princesse Myzrael hors de la terre, et l'y a renvoyée.", "le combat contre la princesse Myzrael")
deed("trolkalar", 646, 3, "Au Trépas-d'Orgrim, on sait qu'{il|elle} a rapporté l'épée Trol'kalar.", "l'épée Trol'kalar")
deed("bangalash", 208, 3, "Dans la jungle de Strangleronce, on raconte qu'{il|elle} a abattu le Roi Bangalash, le grand tigre blanc.", "la chasse au Roi Bangalash",
    { epithet = "{le Chasseur|la Chasseresse} du tigre blanc" })
deed("bloodsail_captains", 608, 3, "Baie-du-Butin lui doit la mort de trois chefs de la Voile sanglante.", "les chefs de la Voile sanglante", { axes = { law = 1 } })
deed("tides", 611, 2, "Au coin du feu, on raconte qu'{il|elle} a brisé l'autel des Marées.", "l'autel des Marées")
deed("negolash", "618 8554", 2, "{Il|Elle} a attiré Negolash sur une plage avec un festin, et que seul le géant n'en est pas revenu.", "le festin de Negolash")
deed("maizoth", 206, 3, "On dit que Mai'Zoth, l'ogre-mage, est tombé sous ses coups.", "la chute de Mai'Zoth")
deed("famretor", 778, 2, "Dans les Terres ingrates, on raconte qu'{il|elle} a vaincu le gardien Fam'retor.", "le combat contre Fam'retor")
deed("corrupter", 1488, 2, "En Désolace, on raconte qu'{il|elle} a eu raison du seigneur Azrethoc.", "la mort du seigneur Azrethoc", { axes = { good = 1 } })
deed("hratha", "1380 1381", 2, "On raconte que le khan Hratha des centaures a croisé sa route.", "la mort du khan Hratha")
deed("mokmorokk", 1173, 2, "On raconte qu'{il|elle} a chassé le seigneur Mok'Morokk du village de Mur-de-Fougères.", "le combat contre Mok'Morokk")
deed("obsidion", 3566, 3, "{Il|Elle} a fait tomber Obsidion dans la gorge des Vents brûlants.", "la chute d'Obsidion")
deed("watchtowers", 3463, 2, "Les tours des Sombrefers brûlaient encore quand {il|elle} a quitté la gorge des Vents brûlants.", "les tours des Sombrefers")
deed("hatchling", 4298, 2, "{Il|Elle} a pris sous son aile un petit hippogriffe qui n'avait personne.", "le petit hippogriffe", { axes = { good = 1 } })
deed("chickens", "648 836 2767", 2, "À Baie-du-Butin, on rit encore {de lui|d'elle} et de son poulet mécanique.", "le poulet mécanique")
deed("sharpbeak", 2994, 3, "Les Marteaux-hardis savent qu'{il|elle} a délivré Bec-tranchant au sommet de Jintha'Alor.", "la délivrance de Bec-tranchant", { axes = { good = 2 } })
deed("hexx", 7861, 3, "Au village des Vengebroches, on sait qui a fait taire la vile prêtresse Maléficia.", "la mort de Maléficia")
deed("noggenfogger", 2662, 2, "On dit qu'{il|elle} a goûté l'élixir de Brouillecaboche, et que cela s'est vu.", "l'élixir de Brouillecaboche")
deed("linken", "3914 3962", 3, "Au cratère d'Un'Goro, on raconte qu'{il|elle} a rendu son épée à un aventurier égaré.", "l'épée de Linken", { axes = { good = 1 } })
deed("jaedenar", 5203, 3, "Au coin du feu, on raconte qu'{il|elle} a tiré une sentinelle des geôles de Jaedenar.", "les geôles de Jaedenar", { axes = { good = 1 } })
deed("feldan", 5242, 3, "En Gangrebois, on dit que le seigneur Gangr'dan ne se relèvera plus.", "la mort du seigneur Gangr'dan", { axes = { good = 1 } })
deed("arei", 4261, 2, "{Il|Elle} a conduit un vieil esprit hors des bois corrompus de Gangrebois.", "le vieil esprit Arei", { axes = { good = 1 } })
deed("yeti", 5163, 2, "{Il|Elle} a fait hurler trois honnêtes gens avec un yéti mécanique.", "le yéti mécanique")
deed("winterfall", 5121, 3, "Au Berceau-de-l'Hiver, on sait qu'{il|elle} a vaincu le grand chef des Tombe-hiver.", "la chute du grand chef des Tombe-hiver")
deed("zinmalor", 5253, 3, "On raconte qu'{il|elle} a rapporté à Darnassus le cristal de Zin-Malor.", "le cristal de Zin-Malor")
deed("hydraxis", 7486, 3, "On raconte que le duc Hydraxis lui a ouvert son coffre.", "le coffre d'Hydraxis")
deed("razelikh", 3628, 3, "Dans les Terres foudroyées, on raconte qu'{il|elle} a brisé la corne du démon Razelikh.", "la fin du démon Razelikh", { axes = { good = 2 } })
deed("darrowshire", "5721 5942", 3, "{Il|Elle} a livré bataille parmi les fantômes de Comté-de-Darrow, pour une enfant.", "la bataille de Comté-de-Darrow", { axes = { good = 2 } })
deed("taelan", 5944, 3, "On dit qu'{il|elle} marchait auprès de Taelan Fordring, le dernier jour.", "le dernier jour de Taelan Fordring", { axes = { good = 1, law = 1 } })
deed("andorhal", "105 211", 3, "Andorhal n'a plus de maître depuis qu'{il|elle} a traversé la ville.", "la fin d'Araj", { axes = { good = 1 } })
deed("cauldrons", "5237 5238", 3, "On dit qu'{il|elle} a éteint un à un les chaudrons de la peste.", "les chaudrons de la peste", { axes = { good = 2 } })
deed("barov", "5342 5344", 3, "La querelle des frères Barov est close, et l'on sait par quelle main.", "la querelle des Barov", { axes = { good = -1 } })
deed("demetria", 6148, 3, "La Croisade écarlate pleure encore l'oracle Demetria, et maudit {celui|celle} qui l'a tuée.", "la mort de l'oracle Demetria")
deed("nathanos", 6187, 4, "{Il|Elle} était de l'assaut contre Nathanos le Flétrisseur, et en parle peu.", "l'assaut contre Nathanos")
deed("restless", 5282, 3, "{Il|Elle} a rendu le repos aux âmes de Stratholme.", "les âmes de Stratholme", { axes = { good = 2 } })
deed("natalia", 8306, 3, "En Silithus, on n'ose pas {le|la} questionner sur la bien-aimée du commandant Mar'alith.", "le sort de dame Natalia")

---------------------------------------------------------------- Great deeds

deed("windsor", 6403, 4, "On {l'a vu|l'a vue} marcher derrière Reginald Windsor, le jour où il a traversé Hurlevent.", "la marche de Reginald Windsor", { axes = { law = 2 } })
deed("core", "7848 7487", 3, "On dit qu'{il|elle} a approché le Cœur du Magma, et que la chaleur ne l'a jamais {quitté|quittée}.", "les portes du Cœur du Magma")
deed("nefarian", "7781 7783", 4, "Au coin du feu, on raconte qu'{il|elle} était là quand la tête de Nefarian a été montrée au peuple.", "la tête de Nefarian", { axes = { good = 2, law = 1 } })
deed("hakkar", 8183, 4, "Sur l'île de Yojamba, on raconte qu'{il|elle} a rapporté le cœur d'Hakkar.", "le cœur d'Hakkar", { axes = { good = 2 } })
deed("ossirian", 8791, 4, "En Silithus, on raconte qu'{il|elle} a vu tomber Ossirian l'Intouché.", "la chute d'Ossirian")
deed("gong", 8743, 4, "On dit que c'est {lui|elle} qui a fait résonner le gong d'Ahn'Qiraj.", "le gong d'Ahn'Qiraj", { epithet = "{le Sonneur|la Sonneuse} du gong" })
deed("cthun", "8801 8802", 4, "On dit qu'{il|elle} a regardé C'Thun en face, et qu'{il|elle} dort mal depuis.", "l'œil de C'Thun", { axes = { good = 2 } })
deed("kelthuzad", 9120, 4, "{Il|Elle} était à Naxxramas, le jour où Kel'Thuzad est tombé.", "la chute de Kel'Thuzad", { axes = { good = 3 } })
deed("thunderfury", 7787, 4, "On dit que la foudre habite son épée, et que cette épée a un nom : Lame-tonnerre.", "l'éveil de Lame-tonnerre", { epithet = "{le Porteur|la Porteuse} de Lame-tonnerre" })
deed("quelserrar", 7509, 4, "On raconte que son épée a été trempée dans le souffle d'une dragonne.", "la forge de Quel'Serrar")
deed("atiesh", "9257 9269 9270 9271", 4, "On dit qu'{il|elle} a porté Atiesh, le bâton du Gardien.", "le bâton Atiesh", { epithet = "{le Porteur|la Porteuse} d'Atiesh" })

---------------------------------------------------------------- Dungeons: the game counts the deaths of their masters

deed("ragefire", nil, 1, "On raconte qu'{il|elle} est {descendu|descendue} sous Orgrimmar, et que Bazzalan n'en est pas remonté.", "la fin de Bazzalan", { stat = 15027 })
deed("wailing", 914, 2, "{Il|Elle} est {descendu|descendue} dans les cavernes des Lamentations, et l'on dit qu'on y dort mieux depuis.", "les cavernes des Lamentations", { stat = 15028, axes = { good = 1 } })
deed("shadowfang", 1014, 2, "On raconte qu'Arugal {l'a entendu|l'a entendue} monter l'escalier d'Ombrecroc.", "la fin de l'archimage Arugal", { stat = 1092, axes = { good = 1 } })
deed("stockade", "391 392", 2, "On dit qu'{il|elle} a remis de l'ordre dans la Prison de Hurlevent.", "la Prison de Hurlevent", { stat = 15029, axes = { law = 1 } })
deed("blackfathom", "1200 6561", 2, "{Il|Elle} est {allé|allée} au fond de Brassenoire voir quel dieu priait le Marteau du crépuscule.", "les profondeurs de Brassenoire", { stat = 6137, axes = { good = 1 } })
deed("kraul", "1101 1102", 2, "On dit que la mégère du Kraal, Charlga Trancheflanc, a cessé de rire en {le|la} voyant.", "la fin de Charlga Trancheflanc", { stat = 6139 })
deed("gnomeregan", 2929, 2, "{Il|Elle} a tenu tête au mekgénieur Thermojoncteur au cœur de Gnomeregan.", "la chute de Thermojoncteur", { stat = 6140, axes = { law = 1 } })
deed("downs", "3341 3636", 3, "Au coin du feu, on raconte qu'{il|elle} a brisé Amnennar le Porte-froid dans son tombeau d'épines.", "la fin d'Amnennar le Porte-froid", { stat = 6141, axes = { good = 1 } })
deed("monastery", "1053 1048", 3, "Au Monastère écarlate, on a gravé son nom parmi ceux qu'il faut brûler.", "le Monastère écarlate", { stat = 1093 })
deed("scarlet_halls", nil, 3, "{Il|Elle} est {ressorti|ressortie} des salles Écarlates avec l'odeur du feu sur les manches.", "la fin de Koegler", { stat = 6786 })
deed("uldaman", nil, 3, "On dit qu'{il|elle} a réveillé Archaedas sous les pierres d'Uldaman.", "le réveil d'Archaedas", { stat = 6142 })
deed("zulfarrak", nil, 3, "À Gadgetzan, on raconte qu'{il|elle} a tenu tête aux trolls de Zul'Farrak.", "les trolls de Zul'Farrak", { stat = 1094 })
deed("maraudon", "7064 7065", 3, "{Il|Elle} a délivré Maraudon de l'emprise de la princesse Theradras.", "la chute de la princesse Theradras", { stat = 6143, axes = { good = 1 } })
deed("sunken", nil, 3, "On dit qu'{il|elle} a troublé le rêve d'Eranikus, au fond du temple englouti.", "le combat contre l'ombre d'Eranikus", { stat = 6144 })
deed("depths", "4363 4004", 3, "On raconte qu'{il|elle} est {allé|allée} jusqu'au trône des Sombrefers, et que l'empereur n'y est plus.", "la chute de l'empereur Thaurissan", { stat = 1095 })
deed("direMaul", nil, 3, "On dit que les ogres Gordok se choisissent un roi, depuis son passage.", "la chute du roi des Gordok", { stat = 6146 })
deed("lower_spire", nil, 3, "Le seigneur Wyrmthalak ne donne plus d'ordres à personne, depuis qu'{il|elle} est {monté|montée} le voir.", "la mort du seigneur Wyrmthalak", { stat = 6145 })
deed("upper_spire", "5102 6502 6602", 4, "On raconte que le général Drakkisath est tombé sous ses yeux, en haut du pic Rochenoire.", "la chute du général Drakkisath", { stat = 1096, axes = { good = 1 } })
deed("scholomance", nil, 3, "{Il|Elle} a quitté la Scholomance sans saluer le maître Gandling.", "la dernière leçon de Gandling", { stat = 15030, axes = { good = 1 } })
deed("stratholme", 5263, 3, "Au coin du feu, on raconte qu'{il|elle} a traversé Stratholme en flammes jusqu'au baron Vaillefendre.", "la fin du baron Vaillefendre", { stat = 15031, axes = { good = 1 } })
deed("onyxia", "7490 7495", 4, "{Il|Elle} est {entré|entrée} dans l'antre d'Onyxia, et que la dragonne n'en est pas sortie.", "la chute d'Onyxia", { stat = 1098, axes = { good = 1, law = 1 } })
-- New in Forever: only their names and places are known.
deed("thanes", nil, 3, "On raconte qu'{il|elle} a affronté Durgen Mornemartel dans la salle des Thanes.", "la chute de Durgen Mornemartel", { stat = 63573 })
deed("lordaeron", nil, 3, "{Il|Elle} a fait taire Rath'mael dans les ruines de Lordaeron.", "la fin de Rath'mael", { stat = 63571 })
deed("dalaran", nil, 3, "On dit qu'{il|elle} a croisé l'ombre d'un archimage, dans la cité de Dalaran.", "le combat contre l'ombre de l'archimage", { stat = 63572 })
deed("dalaran_lyn", nil, 3, "À Dalaran, on dit que {lui seul|elle seule} se souvient de Lyn l'Ignoré.", "la fin de Lyn l'Ignoré", { stat = 63589 })
deed("shaper", nil, 3, "On raconte que Nanaya régnait sur la terrasse du Façonneur, jusqu'à sa venue.", "la fin de Nanaya", { stat = 63574 })
deed("alcaz", nil, 3, "Au coin du feu, on raconte qu'{il|elle} est {allé|allée} chercher Rugiflamme jusque dans la prison d'Alcaz.", "la fin de Rugiflamme", { stat = 63575 })
deed("hyjal", nil, 4, "{Il|Elle} a gravi le sommet d'Hyjal, où régnait un roi sauvage.", "la chute du roi sauvage", { stat = 63580 })
deed("seasons", nil, 3, "Sonya Sanctombre ne quittera plus les profondeurs des Saisons, depuis qu'{il|elle} y est {descendu|descendue}.", "la fin de Sonya Sanctombre", { stat = 63581 })

---------------------------------------------------------------- Classes

local function calling(id, quests, notoriety, text, matter, more)
    more = more or {}
    more.kind = "calling"
    deed(id, quests, notoriety, text, matter, more)
end
calling("paladin_life", "1783 1786", 2, "On raconte qu'{il|elle} a ramené un mort à la vie, un symbole à la main.", "un mort ramené à la vie", { axes = { good = 1 } })
calling("paladin_test", 1806, 2, "Jordan Morpuits a forgé une arme pour {lui|elle}, et pour {lui seul|elle seule}.", "l'arme de Jordan Morpuits", { axes = { law = 1 } })
calling("paladin_charger", 7647, 4, "On dit que son destrier fut un esprit, avant de lui obéir.", "l'âme rachetée du destrier", { axes = { good = 1, law = 1 } })
calling("warlock_void", "1689 1504 1471", 1, "On {l'a entendu|l'a entendue} parler à une ombre qui répondait.", "le pacte avec une ombre", { axes = { good = -1 } })
calling("warlock_hunter", 1795, 2, "Les chiens se taisent quand {il|elle} passe. Le sien n'aboie pas.", "le chasseur corrompu", { axes = { good = -1 } })
calling("warlock_steed", 7631, 4, "On dit que son cheval vient d'un lieu où rien ne pousse.", "le destrier de Xoroth", { axes = { good = -1 } })
calling("druid_bear", "6001 6002", 1, "On raconte qu'un ours lui a parlé, sous la lune.", "la leçon de l'ours")
calling("druid_seal", "31 5061", 2, "Des pêcheurs jurent {l'avoir vu|l'avoir vue} plonger et ne remonter qu'à l'autre rive.", "le pendentif du lion de mer")
calling("hunter_beast", "6081 6086 6089 6103", 1, "On dit que les bêtes sauvages lui mangent dans la main.", "la première bête apprivoisée")
calling("hunter_stave", 7636, 4, "On raconte que quatre démons ont cherché à {le|la} perdre, et que ses flèches les ont trouvés.", "le bâton des Anciens", { axes = { good = 1 } })
calling("shaman_call", 96, 2, "La terre, le feu et l'eau ont répondu à son appel.", "l'appel des éléments")
calling("warrior_affray", 1719, 2, "Sur l'île de la Dispute, on se souvient de ses coups.", "le combat de l'île de la Dispute")
calling("warrior_whirlwind", 1792, 3, "{Il|Elle} a arraché son arme au cœur d'un ouragan.", "l'arme de l'ouragan")
calling("mage_wand", "1952 1958", 3, "Au marécage d'Âprefange, Tabetha parle {de lui|d'elle} comme {d'un égal|d'une égale}.", "le rituel de Tabetha")
calling("rogue_ravenholdt", 8236, 3, "On dit que Jorach Ravenholdt lui a tendu la main, sans rien y cacher.", "la clé d'azur", { axes = { law = -1 } })
calling("rogue_zanzil", 2609, 2, "On dit qu'{il|elle} connaît les poisons pour en avoir goûté.", "le toucher de Zanzil", { axes = { law = -1 } })
calling("priest_balance", 7622, 4, "On raconte que des paysans sont passés entre les morts, guidés par sa seule prière.", "l'équilibre de la Lumière et de l'Ombre", { axes = { good = 2 } })
calling("morphaz", "8253 8232 8257", 3, "{Il|Elle} a rapporté un trophée arraché au drake Morphaz.", "la chasse au drake Morphaz")

---------------------------------------------------------------- Crafts

local function trade(id, quests, notoriety, text, epithet)
    deed(id, quests, notoriety, text, nil, { kind = "craft", epithet = epithet })
end
trade("armorsmith", "5283 5301", 3, "On vient de loin lui commander une armure.", "{l'Armurier|l'Armurière}")
trade("weaponsmith", "5284 5302", 3, "Les armes qui sortent de ses mains portent sa marque, et cela suffit.")
trade("mithril_order", 2765, 3, "Galvan l'Ancien lui a confié ses secrets de forge.")
trade("goblin_engineer", 3639, 2, "Les gobelins de Gadgetzan {le|la} tiennent pour {l'un|l'une} des leurs. Ses voisins gardent leurs distances.")
trade("gnome_engineer", "3641 3643", 2, "Les gnomes parlent de ses machines avec envie, et avec un seau d'eau à portée.")
trade("dragon_leather", "5141 5145", 3, "On dit qu'{il|elle} travaille le cuir de dragon comme d'autres le lin.")
trade("elemental_leather", "5144 5146", 3, "On dit que le feu et le vent tiennent dans ses coutures.")
trade("tribal_leather", "5143 5148", 3, "Les tribus reconnaissent sa main dans le moindre cuir qu'{il|elle} coud.")
trade("clams", 6610, 3, "À Gadgetzan, on parle encore de sa surprise de palourdes.")
trade("pagle", 6607, 3, "Nat Pagle prononce son nom sans rire, et c'est rare.", "{le Pêcheur|la Pêcheuse} de l'extrême")
trade("triage", "6622 6624", 3, "On {l'a vu|l'a vue} passer de lit en lit, sans perdre la tête ni les blessés.")
add({ id = "catches", kind = "craft", cond = { stat = 1518, min = 200 }, notoriety = 1 }, "On dit que les poissons {le|la} reconnaissent, et que cela ne les sauve pas.")

---------------------------------------------------------------- Factions

local function standing(id, faction, min, notoriety, text, more)
    local fact = more or {}
    fact.id, fact.cond, fact.notoriety = id, { faction = faction, min = min }, notoriety
    if fact.epithet then fact.epithet = { fr = fact.epithet } end
    add(fact, text)
end
standing("argent_revered", 529, 7, 3, "À la chapelle de l'Espoir de Lumière, on lui garde une place près du feu.", { axes = { good = 2, law = 1 } })
standing("bloodsail_exalted", 87, 8, 4, "On dit que la Voile sanglante lui obéit.", { axes = { good = -3, law = -3 }, epithet = "{l'Amiral|l'Amirale} de la Voile" })
standing("gadgetzan_honored", 369, 6, 1, "À Gadgetzan, on lui sert à boire sans compter les gouttes.")
standing("gadgetzan_exalted", 369, 8, 2, "À Gadgetzan, on dit qu'{il|elle} pourrait vendre du sable.", { axes = { law = -1 } })
standing("ratchet_honored", 470, 6, 1, "Sur les quais de Cabestan, on lui garde les bonnes nouvelles.")
standing("everlook_honored", 577, 6, 2, "À Long-Guet, on lui garde une chaise près du poêle.")
standing("everlook_exalted", 577, 8, 3, "À Long-Guet, on déneige devant sa porte.")
standing("wildhammer_honored", 471, 6, 2, "Les Marteaux-hardis lui prêteraient un griffon, et ils n'en prêtent pas.")
standing("syndicate_friendly", 70, 5, 3, "On murmure que le Syndicat {le|la} laisse passer.", { axes = { good = -2, law = -2 } })
standing("gelkis_friendly", 92, 5, 2, "Les centaures Gelkis lèvent leurs lances quand {il|elle} passe, et c'est un salut.")
standing("magram_friendly", 93, 5, 2, "Les centaures Magram ne {le|la} chargent plus. Certains {le|la} saluent.")
standing("frostsabers_honored", 589, 6, 3, "On {l'a vu|l'a vue} suivre les sabres-d'hiver dans la neige, et revenir.")
standing("frostsabers_exalted", 589, 8, 4, "Un sabre-d'hiver {le|la} porte, et ne porterait personne d'autre.", { epithet = "{le Cavalier|la Cavalière} des neiges" })
standing("shendralar_honored", 809, 6, 3, "Les Shen'dralar lui ont ouvert des livres que nul ne lit plus.")
standing("darkmoon_honored", 909, 6, 1, "À la foire de Sombrelune, on lui garde un tour gratuit.")
standing("nozdormu_exalted", 910, 8, 4, "On dit que le temps passe autrement autour {de lui|d'elle}.", { epithet = "{l'Élu|l'Élue} des Sables" })
standing("hydraxian_exalted", 749, 8, 4, "On raconte que les vagues se retirent pour {le|la} laisser passer.")
-- New in Forever
standing("kirintor_honored", 2740, 6, 3, "Les mages du Kirin Tor répondent à ses lettres.")
standing("hyjal_honored", 2765, 6, 3, "Au pied d'Hyjal, les gardiens connaissent son pas.", { axes = { good = 1 } })
standing("theramore_honored", 2799, 6, 2, "Les hommes de Theramore ont combattu à ses côtés, et recommenceraient.", { axes = { law = 1 } })
standing("emerald_honored", 2641, 6, 3, "On dit que les gardiens d'émeraude veillent sur son sommeil.", { axes = { good = 1 } })
standing("barkskin_honored", 2747, 6, 2, "Les Peau-d'écorce {le|la} laissent entrer dans leur terrier, et en ressortir.", { axes = { good = 1 } })
standing("horses_honored", 2826, 6, 2, "La Confrérie du cheval lui confierait ses meilleures bêtes.")

---------------------------------------------------------------- Travels

local function seen(id, map, notoriety, text)
    add({ id = "seen_" .. id, cond = { map = map }, notoriety = notoriety }, text)
end
seen("silithus", 1451, 2, "{Il|Elle} a vu les sables de Silithus, et les a encore dans les plis de ses habits.")
seen("winterspring", 1452, 2, "{Il|Elle} est {revenu|revenue} du Berceau-de-l'Hiver avec tous ses doigts.")
seen("ungoro", 1449, 2, "{Il|Elle} parle d'un cratère où marchent des bêtes hautes comme des maisons. On {le|la} croit à moitié.")
seen("azshara", 1447, 2, "On {l'a vu|l'a vue} marcher seul{|e} sur les falaises rousses d'Azshara.")
seen("feralas", 1444, 1, "{Il|Elle} connaît les pluies de Féralas.")
seen("tanaris", 1446, 1, "{Il|Elle} a traversé le désert de Tanaris, et en parle avec une gourde à la main.")
seen("blasted", 1419, 2, "On {l'a vu|l'a vue} dans les Terres foudroyées, là où la terre est rouge jusqu'au ciel.")
seen("west_plague", 1422, 2, "{Il|Elle} a marché dans les Maleterres, et n'en parle pas à table.")
seen("east_plague", 1423, 3, "{Il|Elle} est {allé|allée} jusqu'au bout des Maleterres, où les cloches sonnent sans personne.")
seen("steppes", 1428, 2, "La cendre des steppes Ardentes lui colle encore aux semelles.")
seen("searing", 1427, 1, "{Il|Elle} connaît la gorge des Vents brûlants, et ne souhaite pas y retourner.")
seen("jungle", 1434, 1, "{Il|Elle} est {sorti|sortie} de la jungle de Strangleronce avec plus de piqûres que d'or.")
seen("deadwind", 1430, 2, "On {l'a vu|l'a vue} traverser le défilé de Deuillevent, de nuit, sans presser le pas.")
seen("hinterlands", 1425, 1, "Des Hinterlands, {il|elle} a rapporté le goût des hauteurs.")
seen("desolace", 1443, 1, "{Il|Elle} a traversé Désolace, et dit que le nom est bien trouvé.")
seen("felwood", 1448, 2, "{Il|Elle} est {passé|passée} par Gangrebois, et n'a pas bu l'eau.")
seen("moonglade", 1450, 2, "On dit qu'{il|elle} a dormi à Reflet-de-Lune, et qu'{il|elle} n'a pas rêvé.")
seen("hyjal", 2482, 3, "{Il|Elle} a vu le mont Hyjal de ses yeux.")
seen("shendralas", 2652, 3, "{Il|Elle} prononce le nom de Shen'dralas comme on parle d'un secret.")
seen("sorrows", 1435, 1, "Au marais des Chagrins, {il|elle} a appris à regarder où {il|elle} met les pieds.")
seen("dustwallow", 1445, 1, "{Il|Elle} connaît les brumes d'Âprefange, et ce qui y nage.")
seen("badlands", 1418, 1, "La poussière des Terres ingrates a fini par lui aller.")
seen("alterac", 1416, 1, "{Il|Elle} a passé les cols d'Alterac.")
local function far(id, zones, notoriety, text, epithet)
    add({ id = id, subject = "roads", cond = { zones = zones }, notoriety = notoriety, epithet = epithet and { fr = epithet } }, text)
end
far("roads_1", 8, 1, "Ses bottes ont vu plus de routes que bien des charrettes.")
far("roads_2", 20, 2, "{Il|Elle} a mis le pied dans la moitié du monde connu.")
far("roads_3", 38, 4, "On cherche encore une terre où {il|elle} ne soit pas {allé|allée}.", "{le Grand Voyageur|la Grande Voyageuse}")
local function gates(id, map, text) add({ id = "gates_" .. id, cond = { city = map }, notoriety = 3 }, text) end
gates("stormwind", 1453, "On raconte qu'{il|elle} a passé les portes de Hurlevent, et qu'on ne l'y attendait pas.")
gates("ironforge", 1455, "On raconte qu'{il|elle} est {entré|entrée} dans Forgefer sans y être {invité|invitée}.")
gates("darnassus", 1457, "On raconte qu'{il|elle} a marché sous les arbres de Darnassus, au nez des sentinelles.")
gates("orgrimmar", 1454, "On raconte qu'{il|elle} a franchi les portes d'Orgrimmar, et qu'{il|elle} en est {reparti|repartie} avec sa tête sur les épaules.")
gates("thunderbluff", 1456, "On raconte qu'{il|elle} est {monté|montée} jusqu'aux Pitons-du-Tonnerre, et redescendu{|e} plus vite.")
gates("undercity", 1458, "On raconte qu'{il|elle} est {descendu|descendue} dans Fossoyeuse, et que l'odeur {l'a suivi|l'a suivie}.")

---------------------------------------------------------------- Habits, from the game's own statistics

local function habit(id, subject, stat, min, notoriety, text, axes)
    add({ id = id, subject = subject, kind = "habit", cond = { stat = stat, min = min }, notoriety = notoriety, axes = axes }, text)
end
habit("flights_1", "flights", 349, 30, 1, "Les maîtres des vols {le|la} saluent par son nom.")
habit("flights_2", "flights", 349, 300, 2, "On dit qu'{il|elle} a plus dormi en l'air que sur terre.")
habit("deaths_1", "deaths", 60, 20, 1, "La mort a essayé plus d'une fois, et l'on dit qu'elle ne veut toujours pas {de lui|d'elle}.")
habit("deaths_2", "deaths", 60, 150, 2, "Les esprits qui gardent les cimetières {le|la} connaissent par son prénom.")
habit("errands_1", "errands", 98, 200, 1, "On vient {le|la} trouver quand personne d'autre ne veut y aller.")
habit("errands_2", "errands", 98, 1000, 2, "Il n'est guère de village qui ne lui doive un service.", { good = 1 })
habit("duels_1", "duels", 319, 10, 1, "{Il|Elle} ne refuse pas un duel, et en gagne assez pour qu'on hésite.")
habit("duels_2", "duels", 319, 100, 2, "On ne croise plus le fer avec {lui|elle} pour le plaisir.")
habit("falls", "falls", 114, 5, 1, "On {le|la} dit brave, sauf au bord des falaises, où l'on dit autre chose.")
habit("drowned", "drowned", 112, 5, 1, "{Il|Elle} nage comme d'autres volent : pas longtemps.")
habit("fields_1", "fields", 840, 25, 2, "{Il|Elle} a vu plus d'une bannière changer de main, et souvent dans le bon sens.", { law = 1 })
habit("fields_2", "fields", 840, 250, 3, "Sur les champs de bataille, on se range derrière {lui|elle}.", { law = 1 })
habit("hugs", "hugs", 1042, 20, 1, "On dit qu'{il|elle} serre volontiers les gens dans ses bras.", { good = 1 })
habit("waves", "waves", 1065, 50, 1, "{Il|Elle} salue tout le monde, même ceux qui ne répondent pas.")
habit("bandages", "bandages", 344, 200, 1, "Ses poches sont pleines de bandages, et ils servent aux autres.", { good = 1 })

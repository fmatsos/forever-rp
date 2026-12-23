local _, FRP = ...

-- Pieces of the calendar's feasts, French. Same format as PiecesSituation.lua; every piece needs the feast's flag.

local P = FRP.PIECES.fr
local MEET = "greet friend"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- Rustre
add("rustre", MEET, "acts", {
    { "salue {cible} d'un grand signe et d'un gros rire bourru", "voiledhiver", nil, "main voix", w = 4 },
    { "salue {cible} en chassant de la main la fumée des brasiers", "solstice", nil, "main", w = 4 },
    { "salue {cible} d'un cri à faire sursauter", "sanssaint", nil, "main voix", w = 4 },
    { "salue {cible} en chassant des pétales de son épaule", "amour", nil, "main", w = 4 },
    { "salue {cible} en vérifiant qu'aucun gamin ne traîne dans ses jambes", "enfants", nil, "main yeux", w = 4 },
    { "salue {cible} d'un pouce levé à la gloire des artificiers", "artifices", nil, "main", w = 4 },
    { "salue {cible} en faisant sauter un œuf peint dans sa paume", "jardin", nil, "main", w = 4 },
    { "salue {cible} comme on salue un ancien", "lunaire", nil, "tete", w = 4 },
    { "salue {cible} d'un poing posé sur la poitrine", "moissons", nil, "main", w = 4 },
    { "salue {cible} en agitant un billet de la foire", "sombrelune", nil, "main", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Joyeux Voile d'hiver, et souris un peu.", "voiledhiver", nil, nil, w = 4 }, { "Le Grand-père Hiver a encore mangé tous les biscuits, je parie.", "voiledhiver", nil, nil, w = 4 }, { "Le Voile d'hiver, ça me met de bonne humeur. Profites-en.", "voiledhiver", nil, nil, w = 4 }, { "Si on t'offre des friandises Fumebois, fonce.", "voiledhiver", "moimort", nil, w = 4 },
    { "Bonne fête du Feu. Gare à tes sourcils.", "solstice", nil, nil, w = 4 }, { "La fête du Feu, moi, ça me va. Ça flambe et ça trinque.", "solstice", nil, nil, w = 4 }, { "Paraît qu'il y en a qui sautent par-dessus les brasiers. Des malins.", "solstice", nil, nil, w = 4 }, { "Ça sent le bois brûlé partout. C'est la fête du Feu.", "solstice", "moimort", nil, w = 4 },
    { "Bonne Sanssaint. Bonbon ou blague, choisis vite.", "sanssaint", nil, nil, w = 4 }, { "À la Sanssaint, je me méfie même des citrouilles.", "sanssaint", nil, nil, w = 4 }, { "L'Homme d'osier va flamber. Ça, c'est une fête.", "sanssaint", nil, nil, w = 4 }, { "Paraît que le Cavalier sans tête rôde. Tiens bien la tienne.", "sanssaint", nil, nil, w = 4 },
    { "Y a de l'amour dans l'air. Fais gaffe à ce que tu respires.", "amour", "moimort", nil, w = 4 }, { "Même les gardes s'offrent des cadeaux. J'aurai tout vu.", "amour", nil, nil, w = 4 }, { "De l'amour dans l'air, qu'ils disent. Moi, je sens surtout le parfum.", "amour", "moimort", nil, w = 4 }, { "Tout le monde roucoule, par ici. Moi, non. Enfin, pas tout haut.", "amour", nil, nil, w = 4 },
    { "C'est la Semaine des enfants. Planque tes affaires.", "enfants", nil, nil, w = 4 }, { "Les orphelins sont de sortie. Surveille ton langage.", "enfants", nil, nil, w = 4 }, { "Un môme en balade, ça pose cent questions à l'heure. Courage.", "enfants", nil, nil, w = 4 }, { "Semaine des enfants. Même moi, je fais un effort.", "enfants", nil, nil, w = 4 },
    { "Fêtes des artifices. Ça pète toutes les heures, accroche-toi.", "artifices", nil, nil, w = 4 }, { "J'aime quand ça tonne et que ça cogne personne.", "artifices", nil, nil, w = 4 }, { "Des fusées partout. Quelqu'un va y laisser ses sourcils.", "artifices", nil, nil, w = 4 }, { "Attends la prochaine salve, ça vaut le coup.", "artifices", nil, nil, w = 4 },
    { "Des œufs cachés partout. Regarde où tu marches.", "jardin", nil, nil, w = 4 }, { "Le Jardin des nobles. Moi, noble, t'imagines ?", "jardin", nil, nil, w = 4 }, { "Tout le monde à quatre pattes pour un œuf. Belle allure.", "jardin", nil, nil, w = 4 }, { "T'as pas un œuf en trop ? Juste un, ça restera entre nous.", "jardin", nil, nil, w = 4 },
    { "Fête lunaire. Va saluer les anciens, ça réchauffe leurs vieux os.", "lunaire", nil, nil, w = 4 }, { "Les anciens donnent des pièces et des conseils. Prends les pièces.", "lunaire", nil, nil, w = 4 }, { "Reflet-de-lune fête sa vieille victoire. Ça s'arrose.", "lunaire", nil, nil, w = 4 }, { "Des fusées et un festin pour la Fête lunaire. Je dis oui.", "lunaire", nil, nil, w = 4 },
    { "La Fête des moissons. On mange, et on pense aux copains.", "moissons", nil, nil, w = 4 }, { "Y a une place à table pour ceux qui reviendront pas.", "moissons", nil, nil, w = 4 }, { "Moissons. J'ai une pensée pour les gars tombés.", "moissons", nil, nil, w = 4 }, { "Le festin des héros est servi à Forgefer et à Orgrimmar. Ça se respecte.", "moissons", nil, nil, w = 4 },
    { "La foire de Sombrelune est là. Planque ta bourse.", "sombrelune", nil, nil, w = 4 }, { "Sayge dit la bonne aventure. La mienne, je la connais : des ennuis.", "sombrelune", nil, nil, w = 4 }, { "Les jeux de la foire sont truqués. J'y retourne quand même.", "sombrelune", nil, nil, w = 4 }, { "Silas Sombrelune sait y faire pour vider les poches.", "sombrelune", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "Au Voile d'hiver, et à la barbe du Grand-père !", "voiledhiver", nil, nil, w = 4 }, { "Au Grand-père Hiver. Qu'il me garde une part.", "voiledhiver", nil, nil, w = 4 },
    { "Au solstice, et que ça flambe !", "solstice", nil, nil, w = 4 }, { "À la fête du Feu, tant qu'il reste du bois.", "solstice", nil, nil, w = 4 },
    { "À la Sanssaint, et aux têtes bien accrochées.", "sanssaint", nil, nil, w = 4 }, { "À l'Homme d'osier, qu'il crame bien.", "sanssaint", nil, nil, w = 4 },
    { "À ceux qu'on aime et qui nous supportent.", "amour", nil, nil, w = 4 }, { "À l'amour. Puisqu'il paraît qu'il y en a dans l'air.", "amour", nil, nil, w = 4 },
    { "Aux mioches. Qu'ils tournent mieux que nous.", "enfants", nil, nil, w = 4 }, { "À la Semaine des enfants, avec du jus pour les petits.", "enfants", nil, nil, w = 4 },
    { "Aux fusées, et que ça pète fort !", "artifices", nil, nil, w = 4 }, { "Aux artificiers qui ont encore tous leurs doigts.", "artifices", nil, nil, w = 4 },
    { "Aux œufs, et à ceux qui les trouvent sans les écraser.", "jardin", nil, nil, w = 4 }, { "Au Jardin des nobles, et tant pis pour les titres.", "jardin", nil, nil, w = 4 },
    { "Aux anciens. Qu'ils radotent encore longtemps.", "lunaire", nil, nil, w = 4 }, { "À la Fête lunaire, et aux vieux os.", "lunaire", nil, nil, w = 4 },
    { "À ceux qui sont restés là-bas.", "moissons", nil, nil, w = 4 }, { "Aux copains tombés. Cul sec.", "moissons", nil, nil, w = 4 },
    { "À la foire, et à nos pauvres sous.", "sombrelune", nil, nil, w = 4 }, { "À Sombrelune. Et aux jeux à peu près honnêtes.", "sombrelune", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Joyeux Voile d'hiver. Traîne pas trop.", "voiledhiver", nil, nil, w = 4 }, { "Bon Voile d'hiver, et gare aux boules de neige.", "voiledhiver", nil, nil, w = 4 },
    { "Bonne fête du Feu. Gare aux flammes, elles sont traîtres.", "solstice", nil, nil, w = 4 }, { "Allez, profite du solstice.", "solstice", nil, nil, w = 4 },
    { "Bonne Sanssaint. Garde ta tête sur tes épaules.", "sanssaint", nil, nil, w = 4 }, { "Va réclamer tes bonbons, et laisse-m'en.", "sanssaint", nil, nil, w = 4 },
    { "Allez, bonne chance avec tes admirateurs.", "amour", "femme", nil, w = 4 }, { "Va, et gare aux rubans.", "amour", nil, nil, w = 4 },
    { "Bonne semaine. Te fais pas mener par le bout du nez.", "enfants", nil, nil, w = 4 }, { "Allez. Et si un gamin demande, t'as pas de sucreries.", "enfants", nil, nil, w = 4 },
    { "Profite des artifices. Et allume par le bon bout.", "artifices", nil, nil, w = 4 }, { "Bonne fête. Bouche-toi les oreilles.", "artifices", nil, nil, w = 4 },
    { "Bonne chasse aux œufs. Laisse-m'en deux.", "jardin", nil, nil, w = 4 }, { "Allez, et regarde où tu t'assois avec ta récolte.", "jardin", nil, nil, w = 4 },
    { "Bonne Fête lunaire. Écoute les vieux, pour une fois.", "lunaire", nil, nil, w = 4 }, { "Allez. Le bonjour à tes anciens.", "lunaire", nil, nil, w = 4 },
    { "Bonne Fête des moissons. Pense aux absents.", "moissons", nil, nil, w = 4 }, { "Va manger un morceau. Ils auraient voulu ça.", "moissons", nil, nil, w = 4 },
    { "Amuse-toi à la foire. Garde au moins ta chemise.", "sombrelune", nil, nil, w = 4 }, { "Va voir Sayge, et garde tes larmes pour après.", "sombrelune", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Merci. C'est l'esprit du Voile d'hiver, ou quoi ?", "voiledhiver", nil, nil, w = 4 },
    { "Merci. T'es un chic type, ou alors c'est le solstice.", "solstice", "femme", nil, w = 4 },
    { "Merci. C'est pas une blague de Sanssaint, au moins ?", "sanssaint", nil, nil, w = 4 },
    { "Merci. Va pas croire que ça m'attendrit.", "amour", nil, nil, w = 4 },
    { "Merci. Les gosses devraient voir ça, des gens corrects.", "enfants", nil, nil, w = 4 },
    { "Merci. Ça, ça vaut une belle fusée.", "artifices", nil, nil, w = 4 },
    { "Merci. Ça vaut mieux qu'un œuf vide.", "jardin", nil, nil, w = 4 },
    { "Merci. Mon vieux aurait approuvé.", "lunaire", nil, nil, w = 4 },
    { "Merci. Les copains tombés auraient fait pareil.", "moissons", nil, nil, w = 4 },
    { "Merci. Mieux qu'un lot de foire.", "sombrelune", nil, nil, w = 4 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "s'incline devant {cible} en l'honneur du Voile d'hiver", "voiledhiver", "monte", "corps", w = 4 },
    { "salue {cible} d'une main levée comme on porte un flambeau", "solstice", nil, "main", w = 4 },
    { "s'incline devant {cible} pour célébrer la Sanssaint", "sanssaint", "monte", "corps", w = 4 },
    { "salue {cible} une main posée sur le cœur", "amour", "moimort", "main", w = 4 },
    { "salue {cible} avec la politesse qu'on enseigne aux orphelins", "enfants", "monte", "corps", w = 4 },
    { "salue {cible} d'un geste ample comme une gerbe d'artifice", "artifices", nil, "main", w = 4 },
    { "salue {cible} avec une grâce toute printanière", "jardin", nil, "corps", w = 4 },
    { "s'incline devant {cible} ainsi qu'on honore les anciens", "lunaire", "monte", "corps", w = 4 },
    { "salue {cible} avec la gravité due à la Fête des moissons", "moissons", nil, "tete", w = 4 },
    { "salue {cible} avec l'emphase d'un bonimenteur de foire", "sombrelune", nil, "main corps", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que le Voile d'hiver vous soit doux.", "voiledhiver", nil, nil, w = 4 }, { "Je vous souhaite un Voile d'hiver entouré des vôtres.", "voiledhiver", nil, nil, w = 4 }, { "Puisse le Grand-père Hiver ne point vous oublier.", "voiledhiver", nil, nil, w = 4 }, { "Le Voile d'hiver rend les villes plus aimables, ne trouvez-vous pas ?", "voiledhiver", nil, nil, w = 4 },
    { "Que les feux du solstice vous éclairent.", "solstice", nil, nil, w = 4 }, { "Je vous souhaite une heureuse fête du Feu.", "solstice", nil, nil, w = 4 }, { "Puisse la flamme du solstice veiller sur les vôtres.", "solstice", nil, nil, w = 4 }, { "Les brasiers du solstice rassemblent bien des gens de cœur.", "solstice", nil, nil, w = 4 },
    { "Je vous souhaite une Sanssaint sans mauvais tour.", "sanssaint", nil, nil, w = 4 }, { "La Sanssaint célèbre une liberté chèrement conquise.", "sanssaint", nil, nil, w = 4 }, { "Que la Sanssaint vous épargne toute frayeur.", "sanssaint", nil, nil, w = 4 }, { "Puisse l'Homme d'osier emporter vos tourments dans ses flammes.", "sanssaint", nil, nil, w = 4 },
    { "Il y a de l'amour dans l'air. Puisse-t-il vous être clément.", "amour", nil, nil, w = 4 }, { "Que ces jours vous rapprochent de ceux qui vous sont chers.", "amour", nil, nil, w = 4 }, { "L'amitié aussi mérite ses présents, par ces jours de tendresse.", "amour", nil, nil, w = 4 }, { "Ces jours-ci, les cœurs s'ouvrent volontiers.", "amour", nil, nil, w = 4 },
    { "La Semaine des enfants nous rappelle nos devoirs.", "enfants", nil, nil, w = 4 }, { "Puisse chaque orphelin trouver une main à tenir.", "enfants", nil, nil, w = 4 }, { "En cette Semaine des enfants, je vous souhaite un cœur patient.", "enfants", nil, nil, w = 4 }, { "Le rire d'un enfant honore toute une ville.", "enfants", nil, nil, w = 4 },
    { "Que les Fêtes des artifices réjouissent votre cœur.", "artifices", nil, nil, w = 4 }, { "Azeroth est en fête ; je vous souhaite d'en prendre votre part.", "artifices", nil, nil, w = 4 }, { "Puisse chaque fusée porter un de vos vœux.", "artifices", nil, nil, w = 4 }, { "Les artifices rassemblent les regards et apaisent les rancunes.", "artifices", nil, nil, w = 4 },
    { "Je vous souhaite un radieux Jardin des nobles.", "jardin", nil, nil, w = 4 }, { "Puisse votre quête des œufs être heureuse.", "jardin", nil, nil, w = 4 }, { "Le Jardin des nobles rend à chacun un peu d'innocence.", "jardin", nil, nil, w = 4 }, { "Que l'herbe vous livre ses plus jolis trésors.", "jardin", nil, nil, w = 4 },
    { "Que la Fête lunaire vous apporte la sagesse des anciens.", "lunaire", nil, nil, w = 4 }, { "Honorons nos aînés en cette Fête lunaire.", "lunaire", nil, nil, w = 4 }, { "Puissent les ancêtres veiller sur votre maison.", "lunaire", nil, nil, w = 4 }, { "Je vous souhaite une année éclairée par le conseil des anciens.", "lunaire", nil, nil, w = 4 },
    { "Que la Fête des moissons honore vos disparus.", "moissons", nil, nil, w = 4 }, { "En ces moissons, je me souviens de ceux qui ont tout donné.", "moissons", nil, nil, w = 4 }, { "Puisse le festin du souvenir vous réconforter.", "moissons", nil, nil, w = 4 }, { "Nous devons nos récoltes paisibles à de grands sacrifices.", "moissons", nil, nil, w = 4 },
    { "La foire de Sombrelune est de retour. Puisse-t-elle vous divertir.", "sombrelune", nil, nil, w = 4 }, { "Que la fortune de la foire vous sourie.", "sombrelune", nil, nil, w = 4 }, { "Silas Sombrelune offre à tous un peu d'émerveillement.", "sombrelune", nil, nil, w = 4 }, { "Puisse Sayge vous annoncer un heureux présage.", "sombrelune", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Au Voile d'hiver, et à ceux qui nous manquent.", "voiledhiver", nil, nil, w = 4 }, { "Que le Voile d'hiver apaise toutes les querelles.", "voiledhiver", nil, nil, w = 4 },
    { "À la flamme du solstice, qu'elle ne faiblisse pas.", "solstice", nil, nil, w = 4 }, { "Au plus long des jours, et à ceux qui le partagent.", "solstice", nil, nil, w = 4 },
    { "À la Sanssaint, et à toutes les libertés reconquises.", "sanssaint", nil, nil, w = 4 }, { "Que brûlent avec l'Homme d'osier toutes nos chaînes.", "sanssaint", nil, nil, w = 4 },
    { "Aux affections fidèles.", "amour", nil, nil, w = 4 }, { "À ceux que nous aimons, présents ou lointains.", "amour", nil, nil, w = 4 },
    { "Aux orphelins, et à qui leur ouvre le monde.", "enfants", nil, nil, w = 4 }, { "À la jeunesse, qui nous survivra.", "enfants", "moimort", nil, w = 4 },
    { "À la lumière des artifices, et à la paix qui la permet.", "artifices", nil, nil, w = 4 }, { "Que notre joie monte aussi haut que les fusées.", "artifices", nil, nil, w = 4 },
    { "Au Jardin des nobles, et au renouveau.", "jardin", nil, nil, w = 4 }, { "Que nos espoirs éclosent en cette fête.", "jardin", nil, nil, w = 4 },
    { "Aux anciens, à qui nous devons tant.", "lunaire", nil, nil, w = 4 }, { "À la victoire de Reflet-de-lune, et à sa mémoire.", "lunaire", nil, nil, w = 4 },
    { "À nos héros tombés. Que leur nom demeure.", "moissons", nil, nil, w = 4 }, { "À ceux qui ont donné leur vie pour leurs amis.", "moissons", nil, nil, w = 4 },
    { "À la foire de Sombrelune, et aux plaisirs simples.", "sombrelune", nil, nil, w = 4 }, { "Que le sort nous soit aussi aimable que cette compagnie.", "sombrelune", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Je vous laisse aux joies du Voile d'hiver.", "voiledhiver", nil, nil, w = 4 }, { "Que votre Voile d'hiver soit paisible.", "voiledhiver", nil, nil, w = 4 },
    { "Que la flamme du solstice vous accompagne.", "solstice", nil, nil, w = 4 }, { "Je vous laisse à la joie de la fête du Feu.", "solstice", nil, nil, w = 4 },
    { "Que la Sanssaint vous soit légère.", "sanssaint", nil, nil, w = 4 }, { "Je vous laisse. Puisse le Cavalier sans tête épargner votre route.", "sanssaint", nil, nil, w = 4 },
    { "Que l'on vous chérisse comme il se doit.", "amour", nil, nil, w = 4 }, { "Je vous laisse à la douceur de ces jours.", "amour", nil, nil, w = 4 },
    { "Que la Semaine des enfants vous soit joyeuse.", "enfants", nil, nil, w = 4 }, { "Je vous quitte. Veillons sur les plus petits.", "enfants", nil, nil, w = 4 },
    { "Que les artifices embellissent vos heures.", "artifices", nil, nil, w = 4 }, { "Je vous laisse à la fête. Qu'elle soit brillante.", "artifices", nil, nil, w = 4 },
    { "Que le Jardin des nobles vous soit fleuri.", "jardin", nil, nil, w = 4 }, { "Je vous laisse à vos recherches. Puissent-elles aboutir.", "jardin", nil, nil, w = 4 },
    { "Que les anciens guident vos pas.", "lunaire", nil, nil, w = 4 }, { "Je vous laisse sous les bons auspices de la Fête lunaire.", "lunaire", nil, nil, w = 4 },
    { "Que le souvenir des braves vous accompagne.", "moissons", nil, nil, w = 4 }, { "Je vous laisse. Gardons leur mémoire.", "moissons", nil, nil, w = 4 },
    { "Que la foire vous soit joyeuse.", "sombrelune", nil, nil, w = 4 }, { "Je vous laisse aux merveilles de Sombrelune.", "sombrelune", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Merci. Voilà un geste digne du Voile d'hiver.", "voiledhiver", nil, nil, w = 4 },
    { "Merci. Votre bonté brille autant que les feux du solstice.", "solstice", nil, nil, w = 4 },
    { "Merci. Voilà qui n'a rien d'une farce.", "sanssaint", nil, nil, w = 4 },
    { "Merci. Une telle attention a tout son prix, quand l'amour est dans l'air.", "amour", nil, nil, w = 4 },
    { "Merci. Puissent les enfants retenir de tels gestes.", "enfants", nil, nil, w = 4 },
    { "Merci. Cela mériterait toute une salve.", "artifices", nil, nil, w = 4 },
    { "Merci. Voilà qui vaut le plus beau des œufs cachés.", "jardin", nil, nil, w = 4 },
    { "Merci. Les anciens diraient que la bonté se transmet.", "lunaire", nil, nil, w = 4 },
    { "Merci. La Fête des moissons rappelle le prix d'une main tendue.", "moissons", nil, nil, w = 4 },
    { "Merci. Aucun lot de la foire ne vaudrait cette attention.", "sombrelune", nil, nil, w = 4 },
})

---------------------------------------------------------------- Mystérieux
add("mysterious", MEET, "acts", {
    { "salue {cible} en dissimulant un petit paquet dans son dos", "voiledhiver", nil, "main", w = 4 },
    { "salue {cible} en faisant rouler une cendre entre ses doigts", "solstice", nil, "main", w = 4 },
    { "salue {cible} en passant une main devant son visage comme un masque", "sanssaint", nil, "main", w = 4 },
    { "salue {cible} avec un pétale tenu entre deux doigts", "amour", nil, "main", w = 4 },
    { "salue {cible} d'un signe secret appris des orphelins", "enfants", nil, "main", w = 4 },
    { "salue {cible} en traçant du doigt la course d'une fusée", "artifices", nil, "main", w = 4 },
    { "salue {cible} en glissant un œuf peint dans sa manche", "jardin", nil, "main", w = 4 },
    { "salue {cible} en faisant tourner une vieille pièce entre ses doigts", "lunaire", nil, "main", w = 4 },
    { "salue {cible} en effleurant un épi de blé", "moissons", nil, "main", w = 4 },
    { "salue {cible} en retournant une carte de la foire", "sombrelune", nil, "main", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Le Grand-père Hiver sait ce que vous avez fait cette année.", "voiledhiver", nil, nil, w = 4 }, { "Un Voile d'hiver cache toujours quelque paquet sans nom.", "voiledhiver", nil, nil, w = 4 }, { "Méfiez-vous des bonshommes de neige. Ils écoutent.", "voiledhiver", nil, nil, w = 4 }, { "Au Voile d'hiver, même les secrets sont emballés.", "voiledhiver", nil, nil, w = 4 },
    { "Regardez bien les brasiers du solstice. Ils répondent.", "solstice", nil, nil, w = 4 }, { "La fête du Feu brûle aussi ce qu'on voulait oublier.", "solstice", nil, nil, w = 4 }, { "Les flammes du solstice ont prononcé un nom. Pas forcément le vôtre.", "solstice", nil, nil, w = 4 }, { "Au solstice, les ombres dansent plus que les gens.", "solstice", nil, nil, w = 4 },
    { "À la Sanssaint, bien des portes ferment mal.", "sanssaint", nil, nil, w = 4 }, { "Une citrouille vous regarde. Ne lui répondez pas.", "sanssaint", nil, nil, w = 4 }, { "Le Cavalier sans tête cherche toujours. Surveillez la vôtre.", "sanssaint", nil, nil, w = 4 }, { "À la Sanssaint, on entend parfois rire là où il n'y a personne.", "sanssaint", nil, nil, w = 4 },
    { "Il y a quelque chose dans l'air. Est-ce vraiment de l'amour ?", "amour", nil, nil, w = 4 }, { "Un présent sans nom en dit plus qu'une déclaration.", "amour", nil, nil, w = 4 }, { "Tant de parfums par ici. L'un d'eux ment.", "amour", "moimort", nil, w = 4 }, { "Ces jours-ci, les gardes eux-mêmes ont des secrets.", "amour", nil, nil, w = 4 },
    { "Les enfants voient ce que nous cachons. Surtout cette semaine.", "enfants", nil, nil, w = 4 }, { "Un orphelin sait écouter aux portes. Parlez bas.", "enfants", nil, nil, w = 4 }, { "La Semaine des enfants délie de petites langues.", "enfants", nil, nil, w = 4 }, { "Chaque enfant qu'on promène emporte un secret.", "enfants", nil, nil, w = 4 },
    { "Profitez du fracas des artifices. On peut y glisser un secret.", "artifices", nil, nil, w = 4 }, { "Tous guettent la prochaine fusée. Pas moi.", "artifices", nil, nil, w = 4 }, { "Une fusée sert parfois de signal. Pour qui ?", "artifices", nil, nil, w = 4 }, { "La prochaine salve couvrira bien des choses.", "artifices", nil, nil, w = 4 },
    { "Certains œufs cachent autre chose que des friandises.", "jardin", nil, nil, w = 4 }, { "Au Jardin des nobles, chacun cache quelque chose.", "jardin", nil, nil, w = 4 }, { "J'en sais plus sur les cachettes que je ne le dirai.", "jardin", nil, nil, w = 4 }, { "Cherchez là où l'herbe est trop bien peignée.", "jardin", nil, nil, w = 4 },
    { "Les anciens se taisent beaucoup, à la Fête lunaire. Écoutez.", "lunaire", nil, nil, w = 4 }, { "Une pièce ancestrale garde la chaleur d'une autre main.", "lunaire", "moimort", nil, w = 4 }, { "Reflet-de-lune se souvient d'un mal. L'a-t-on bien enterré ?", "lunaire", nil, nil, w = 4 }, { "La Fête lunaire rouvre de très vieilles conversations.", "lunaire", nil, nil, w = 4 },
    { "Aux moissons, certaines chaises vides ne le sont pas.", "moissons", nil, nil, w = 4 }, { "La terre rend le grain. Elle garde le reste.", "moissons", nil, nil, w = 4 }, { "Un nom me revient, à chaque Fête des moissons.", "moissons", nil, nil, w = 4 }, { "Tout se récolte un jour, même les souvenirs.", "moissons", nil, nil, w = 4 },
    { "Sayge a parlé. J'ignore encore s'il parlait de vous.", "sombrelune", nil, nil, w = 4 }, { "La foire de Sombrelune montre des visions venues de très loin.", "sombrelune", nil, nil, w = 4 }, { "On entre à la foire avec une question. On en sort avec deux.", "sombrelune", nil, nil, w = 4 }, { "Silas Sombrelune ne sourit jamais sans raison.", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Aux paquets que nul n'ose ouvrir.", "voiledhiver", nil, nil, w = 4 }, { "Au Grand-père Hiver, qui entre sans frapper.", "voiledhiver", nil, nil, w = 4 },
    { "À ce qui reste sous la cendre.", "solstice", nil, nil, w = 4 }, { "Au feu du solstice, qui ne répète rien.", "solstice", nil, nil, w = 4 },
    { "À l'Homme d'osier, et à ce qu'il murmure en brûlant.", "sanssaint", nil, nil, w = 4 }, { "À ceux qui marchent quand ils devraient dormir.", "sanssaint", nil, nil, w = 4 },
    { "Aux noms qu'on ne dit pas.", "amour", nil, nil, w = 4 }, { "À l'amour, ce poison que chacun réclame.", "amour", nil, nil, w = 4 },
    { "Aux enfants, qui se souviendront de tout.", "enfants", nil, nil, w = 4 }, { "À l'enfant que chacun fut, et n'avoue plus.", "enfants", nil, nil, w = 4 },
    { "À ce qui brille et ne laisse que fumée.", "artifices", nil, nil, w = 4 }, { "Aux artifices, qui occupent si bien les curieux.", "artifices", nil, nil, w = 4 },
    { "Aux coquilles, et à ce qu'elles taisent.", "jardin", nil, nil, w = 4 }, { "Au Jardin des nobles, où tout se cherche.", "jardin", nil, nil, w = 4 },
    { "Aux noms gravés que plus personne ne lit.", "lunaire", nil, nil, w = 4 }, { "À ceux d'avant, qui nous écoutent.", "lunaire", nil, nil, w = 4 },
    { "À la chaise vide.", "moissons", nil, nil, w = 4 }, { "Aux héros dont nul ne sait le nom.", "moissons", nil, nil, w = 4 },
    { "Aux cartes encore retournées.", "sombrelune", nil, nil, w = 4 }, { "À la lune sombre, et à ses forains.", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Bon Voile d'hiver. Secouez le paquet avant de l'ouvrir.", "voiledhiver", nil, nil, w = 4 }, { "Je repars. Le Grand-père Hiver n'aime pas qu'on le guette.", "voiledhiver", nil, nil, w = 4 },
    { "Ne fixez pas les flammes du solstice trop longtemps.", "solstice", nil, nil, w = 4 }, { "Allez. La fête du Feu a ses rondes, et moi les miennes.", "solstice", nil, nil, w = 4 },
    { "Bonne Sanssaint. Ne vous retournez pas.", "sanssaint", nil, nil, w = 4 }, { "Je m'efface. La Sanssaint a ses rendez-vous.", "sanssaint", nil, nil, w = 4 },
    { "Gardez votre cœur. On en ramasse beaucoup, ces jours-ci.", "amour", nil, nil, w = 4 }, { "Si un billet vous trouve, lisez-le seul{|e}.", "amour", nil, nil, w = 4 },
    { "Si un enfant vous suit, demandez-lui ce qu'il a vu.", "enfants", nil, nil, w = 4 }, { "Bonne Semaine des enfants. Gare aux pourquoi.", "enfants", nil, nil, w = 4 },
    { "Regardez en l'air, comme tout le monde. C'est plus sûr.", "artifices", nil, nil, w = 4 }, { "Je pars à la prochaine détonation.", "artifices", nil, nil, w = 4 },
    { "N'ouvrez pas le dernier œuf trop vite.", "jardin", nil, nil, w = 4 }, { "Bonne quête. Certains trésors préfèrent rester enfouis.", "jardin", nil, nil, w = 4 },
    { "Puisse un ancien vous glisser un mot à l'oreille.", "lunaire", nil, nil, w = 4 }, { "Je vous quitte. Les ancêtres n'aiment pas attendre.", "lunaire", nil, nil, w = 4 },
    { "Laissez une part à qui ne la réclamera pas.", "moissons", nil, nil, w = 4 }, { "Je m'en vais. Les absents ont aussi leur heure.", "moissons", nil, nil, w = 4 },
    { "Ne croyez qu'à moitié ce que dira Sayge.", "sombrelune", nil, nil, w = 4 }, { "La foire finit toujours par replier ses tentes. Ne tardez pas.", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Merci. Le Voile d'hiver a de ces surprises.", "voiledhiver", nil, nil, w = 4 },
    { "Merci. Une étincelle du solstice, sans doute.", "solstice", nil, nil, w = 4 },
    { "Merci. À la Sanssaint, je retiens les gentillesses autant que les tours.", "sanssaint", nil, nil, w = 4 },
    { "Merci. De l'amour dans l'air, ou un calcul ?", "amour", nil, nil, w = 4 },
    { "Merci. Un enfant dirait que vous cachez bien votre jeu.", "enfants", nil, nil, w = 4 },
    { "Merci. Voilà qui fait moins de bruit qu'une fusée, et se retient mieux.", "artifices", nil, nil, w = 4 },
    { "Merci. Une surprise, sans même briser de coquille.", "jardin", nil, nil, w = 4 },
    { "Merci. Les ancêtres prennent note.", "lunaire", nil, nil, w = 4 },
    { "Merci. Les morts n'oublient pas ces choses-là, moi non plus.", "moissons", "moimort", nil, w = 4 },
    { "Merci. Les cartes n'avaient pas prévu cela.", "sombrelune", nil, nil, w = 4 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "salue {cible} en mimant la grosse bedaine du Grand-père Hiver", "voiledhiver", nil, "main corps", w = 4 },
    { "salue {cible} en esquissant une ronde de la fête du Feu", "solstice", "monte moitauren", "main corps", w = 4 },
    { "salue {cible} en faisant mine de perdre sa tête", "sanssaint", nil, "main tete", w = 4 },
    { "salue {cible} en envoyant un baiser à la cantonade", "amour", nil, "main", w = 4 },
    { "salue {cible} avec une grimace à faire pouffer un orphelin", "enfants", nil, "mine main", w = 4 },
    { "salue {cible} en mimant une fusée qui éclate", "artifices", nil, "main", w = 4 },
    { "salue {cible} en sortant un œuf peint de derrière sa propre oreille", "jardin", nil, "main", w = 4 },
    { "salue {cible} en imitant un ancien au dos voûté", "lunaire", "monte", "main corps", w = 4 },
    { "salue {cible} en levant une miche de pain en l'honneur des braves", "moissons", nil, "main", w = 4 },
    { "salue {cible} en jonglant avec des balles de la foire", "sombrelune", nil, "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Joyeux Voile d'hiver ! J'ai déjà chanté faux trois fois.", "voiledhiver", nil, nil, w = 4 }, { "Vous n'auriez pas vu un Grand-père Hiver ? Grande barbe, gros sac.", "voiledhiver", nil, nil, w = 4 }, { "Joyeux Voile d'hiver ! Mon paquet à moi, c'est ma bonne mine.", "voiledhiver", "moimort", nil, w = 4 }, { "Le Voile d'hiver, c'est la saison où l'on engraisse avec le sourire.", "voiledhiver", "moimort", nil, w = 4 },
    { "Bonne fête du Feu ! Il me reste presque mes deux sourcils.", "solstice", nil, nil, w = 4 }, { "La fête du Feu ! Enfin une occasion de roussir en bonne compagnie.", "solstice", nil, nil, w = 4 }, { "Si ça sent le brûlé, ce n'est pas moi. Pas cette fois.", "solstice", nil, nil, w = 4 }, { "Le solstice, c'est simple : on danse autour du feu, pas dedans.", "solstice", nil, nil, w = 4 },
    { "Des bonbons ou une blague ? J'ai les deux, hélas.", "sanssaint", nil, nil, w = 4 }, { "Joyeuse Sanssaint ! Ma tête est bien vissée, merci de vérifier.", "sanssaint", nil, nil, w = 4 }, { "La Sanssaint ! La seule fête où ma mine du matin passe pour un costume.", "sanssaint", nil, nil, w = 4 }, { "Attention, certains bonbons de la Sanssaint ont le sens de l'humour.", "sanssaint", nil, nil, w = 4 },
    { "De l'amour dans l'air ! J'ai éternué deux fois.", "amour", "moimort", nil, w = 4 }, { "Je cherche un admirateur. Même timide, même myope.", "amour", nil, nil, w = 4 }, { "Attention, on vous offre des cadeaux à tous les coins de rue !", "amour", nil, nil, w = 4 }, { "Quelle semaine ! Même mon reflet me fait les yeux doux.", "amour", nil, nil, w = 4 },
    { "Semaine des enfants ! Je cours moins vite qu'eux, c'est prouvé.", "enfants", nil, nil, w = 4 }, { "Si un gamin vous demande « pourquoi », fuyez.", "enfants", nil, nil, w = 4 }, { "La Semaine des enfants ! Enfin des gens qui rient à mes blagues.", "enfants", nil, nil, w = 4 }, { "Vous n'auriez pas vu un tout petit, très rapide, très collant ?", "enfants", nil, nil, w = 4 },
    { "Bonnes Fêtes des artifices ! BOUM. Voilà, c'est dit.", "artifices", nil, nil, w = 4 }, { "Vous avez vu la dernière ? Non ? Moi non plus, j'éternuais.", "artifices", "moimort", nil, w = 4 }, { "Des fusées toutes les heures ! J'ai enfin une raison de crier.", "artifices", nil, nil, w = 4 }, { "Je fais « oh » à la rouge et « ah » à la verte. C'est la règle.", "artifices", nil, nil, w = 4 },
    { "Avez-vous vu un œuf ? Petit, rond, très doué pour se cacher.", "jardin", nil, nil, w = 4 }, { "Joyeux Jardin des nobles ! Me voilà très noble et très à genoux.", "jardin", nil, nil, w = 4 }, { "J'ai l'œil pour les œufs. Surtout pour ceux des autres.", "jardin", nil, nil, w = 4 }, { "Si vous entendez « crac », faites comme si de rien n'était.", "jardin", nil, nil, w = 4 },
    { "Bonne Fête lunaire ! J'ai salué un vieux monsieur, il dormait.", "lunaire", nil, nil, w = 4 }, { "Les anciens ont des conseils pour tout, même pour ma coiffure.", "lunaire", nil, nil, w = 4 }, { "La Fête lunaire ! Festin, fusées, et des grands-pères partout.", "lunaire", nil, nil, w = 4 }, { "Une pièce ancestrale ? Non, je ne fais pas la monnaie.", "lunaire", nil, nil, w = 4 },
    { "Bonne Fête des moissons ! Les héros aimaient qu'on mange bien.", "moissons", nil, nil, w = 4 }, { "Un festin en l'honneur des braves : je ferai mon devoir.", "moissons", nil, nil, w = 4 }, { "Aux moissons, on rit un peu fort, pour que les absents entendent.", "moissons", nil, nil, w = 4 }, { "La Fête des moissons ! Je viens pour la mémoire, et pour le pain.", "moissons", "moimort", nil, w = 4 },
    { "La foire de Sombrelune ! Je compte bien y perdre avec panache.", "sombrelune", nil, nil, w = 4 }, { "Sayge m'a prédit une belle rencontre. Ce doit être vous, ou le suivant.", "sombrelune", nil, nil, w = 4 }, { "Venez à la foire ! On y perd ses sous avec beaucoup de joie.", "sombrelune", nil, nil, w = 4 }, { "Aux jeux de la foire, je vise très bien. À côté.", "sombrelune", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Au Voile d'hiver, et aux biscuits qui n'ont pas survécu !", "voiledhiver", nil, nil, w = 4 }, { "Au Grand-père Hiver, et à son pauvre dos !", "voiledhiver", nil, nil, w = 4 },
    { "Au solstice, et aux pans de cape roussis !", "solstice", nil, nil, w = 4 }, { "Au feu de joie, et qu'il reste bien sagement dans son brasier !", "solstice", nil, nil, w = 4 },
    { "À la Sanssaint, et aux citrouilles souriantes !", "sanssaint", nil, nil, w = 4 }, { "Au Cavalier sans tête, qu'il ne trinque pas avec nous !", "sanssaint", nil, nil, w = 4 },
    { "À l'amour, et aux râteaux bien encaissés !", "amour", nil, nil, w = 4 }, { "À tous les billets doux qui ne me sont pas arrivés !", "amour", nil, nil, w = 4 },
    { "Aux petits monstres, qu'on adore !", "enfants", nil, nil, w = 4 }, { "À la Semaine des enfants, et à la sieste des grands !", "enfants", nil, nil, w = 4 },
    { "Aux artifices, et aux oreilles qui sifflent !", "artifices", nil, nil, w = 4 }, { "Boum pour vous, boum pour moi !", "artifices", nil, nil, w = 4 },
    { "Aux œufs, et à l'omelette des maladroits !", "jardin", nil, nil, w = 4 }, { "Au Jardin des nobles, et à nos genoux verts !", "jardin", nil, nil, w = 4 },
    { "Aux anciens, et à leurs histoires sans fin !", "lunaire", nil, nil, w = 4 }, { "À la Fête lunaire, et à la deuxième part du festin !", "lunaire", nil, nil, w = 4 },
    { "Aux braves, qui avaient toujours soif !", "moissons", nil, nil, w = 4 }, { "À nos héros, et à leurs pires chansons !", "moissons", nil, nil, w = 4 },
    { "À Silas Sombrelune, et à ma bourse défunte !", "sombrelune", nil, nil, w = 4 }, { "À la foire, et aux lots qu'on ne gagne jamais !", "sombrelune", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Joyeux Voile d'hiver, et ne mangez pas tout le même jour !", "voiledhiver", nil, nil, w = 4 }, { "Filez, et que vos paquets ne contiennent pas de chaussettes !", "voiledhiver", nil, nil, w = 4 },
    { "Bonne fête du Feu, et gardez vos sourcils !", "solstice", nil, nil, w = 4 }, { "Filez danser, les brasiers n'attendent pas !", "solstice", nil, nil, w = 4 },
    { "Joyeuse Sanssaint, et gare aux blagues d'aubergiste !", "sanssaint", nil, nil, w = 4 }, { "Allez, bonne récolte de bonbons !", "sanssaint", nil, nil, w = 4 },
    { "Bonne pêche aux compliments !", "amour", nil, nil, w = 4 }, { "Filez, quelqu'un vous attend sûrement avec des fleurs !", "amour", nil, nil, w = 4 },
    { "Bonne Semaine des enfants, et gardez du souffle !", "enfants", nil, nil, w = 4 }, { "Allez, et ne promettez pas de poney !", "enfants", nil, nil, w = 4 },
    { "Bonne fête, et ne gardez pas de fusée dans la poche !", "artifices", nil, nil, w = 4 }, { "Filez trouver une bonne place avant la prochaine salve !", "artifices", nil, nil, w = 4 },
    { "Bonne chasse, et ne rangez pas les œufs au fond du sac !", "jardin", nil, nil, w = 4 }, { "Filez avant qu'on vous souffle tous les œufs !", "jardin", nil, nil, w = 4 },
    { "Bonne fête, et ne coupez pas la parole aux anciens !", "lunaire", nil, nil, w = 4 }, { "Allez, qu'un ancien vous couvre de pièces !", "lunaire", nil, nil, w = 4 },
    { "Bonne fête, et gardez une part pour les copains !", "moissons", nil, nil, w = 4 }, { "Allez festoyer, ils n'aimaient pas les mines tristes.", "moissons", nil, nil, w = 4 },
    { "Bonne foire, et visez mieux que moi !", "sombrelune", nil, nil, w = 4 }, { "Filez aux jeux, il reste des sous à perdre !", "sombrelune", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "Merci ! Le Grand-père Hiver n'aurait pas fait mieux.", "voiledhiver", nil, nil, w = 4 },
    { "Merci ! Me voilà tout feu, tout flamme.", "solstice", nil, nil, w = 4 },
    { "Merci ! Ni bonbon ni blague : encore mieux.", "sanssaint", nil, nil, w = 4 },
    { "Merci ! Si ce n'est pas de l'amour, c'est joliment imité.", "amour", nil, nil, w = 4 },
    { "Merci ! Un gros merci, comme on m'a appris à le dire petit[|e].", "enfants", nil, nil, w = 4 },
    { "Merci ! Vous méritez au moins le bouquet final !", "artifices", nil, nil, w = 4 },
    { "Merci ! Je vous devrai un œuf, un entier.", "jardin", nil, nil, w = 4 },
    { "Merci ! Sage comme un ancien, et bien plus alerte.", "lunaire", nil, nil, w = 4 },
    { "Merci ! Les braves auraient levé leur verre à ça.", "moissons", nil, nil, w = 4 },
    { "Merci ! Je n'ai pas gagné mieux à la foire.", "sombrelune", nil, nil, w = 4 },
})

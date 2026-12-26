local _, FRP = ...

-- Pieces of the calendar's feasts, French. Same format as PiecesSituation.lua; every piece needs the feast's flag.

local MEET = "greet friend"

local add = FRP.addPieces("fr")

---------------------------------------------------------------- Rough
add("rough", MEET, "acts", {
    { "salue {target} d'un grand signe et d'un gros rire bourru", "winterveil", nil, "hand voice", w = 4 },
    { "salue {target} en chassant de la main la fumée des brasiers", "midsummer", nil, "hand", w = 4 },
    { "salue {target} d'un cri à faire sursauter", "hallowsend", nil, "hand voice", w = 4 },
    { "salue {target} en chassant des pétales de son épaule", "love", nil, "hand", w = 4 },
    { "salue {target} en vérifiant qu'aucun gamin ne traîne dans ses jambes", "children", nil, "hand eyes", w = 4 },
    { "salue {target} d'un pouce levé à la gloire des artificiers", "fireworks", nil, "hand", w = 4 },
    { "salue {target} en faisant sauter un œuf peint dans sa paume", "noblegarden", nil, "hand", w = 4 },
    { "salue {target} comme on salue un ancien", "lunar", nil, "head", w = 4 },
    { "salue {target} d'un poing posé sur la poitrine", "harvest", nil, "hand", w = 4 },
    { "salue {target} en agitant un billet de la foire", "darkmoon", nil, "hand", w = 4 },
})
add("rough", MEET, "speech", {
    { "Joyeux Voile d'hiver, et souris un peu.", "winterveil", nil, nil, w = 4 }, { "Le Grand-père Hiver a encore mangé tous les biscuits, je parie.", "winterveil", nil, nil, w = 4 }, { "Le Voile d'hiver, ça me met de bonne humeur. Profites-en.", "winterveil", nil, nil, w = 4 }, { "Si on t'offre des friandises Fumebois, fonce.", "winterveil", "selfundead", nil, w = 4 },
    { "Bonne fête du Feu. Gare à tes sourcils.", "midsummer", nil, nil, w = 4 }, { "La fête du Feu, moi, ça me va. Ça flambe et ça trinque.", "midsummer", nil, nil, w = 4 }, { "Paraît qu'il y en a qui sautent par-dessus les brasiers. Des malins.", "midsummer", nil, nil, w = 4 }, { "Ça sent le bois brûlé partout. C'est la fête du Feu.", "midsummer", "selfundead", nil, w = 4 },
    { "Bonne Sanssaint. Bonbon ou blague, choisis vite.", "hallowsend", nil, nil, w = 4 }, { "À la Sanssaint, je me méfie même des citrouilles.", "hallowsend", nil, nil, w = 4 }, { "L'Homme d'osier va flamber. Ça, c'est une fête.", "hallowsend", nil, nil, w = 4 }, { "Paraît que le Cavalier sans tête rôde. Tiens bien la tienne.", "hallowsend", nil, nil, w = 4 },
    { "Y a de l'amour dans l'air. Fais gaffe à ce que tu respires.", "love", "selfundead", nil, w = 4 }, { "Même les gardes s'offrent des cadeaux. J'aurai tout vu.", "love", nil, nil, w = 4 }, { "De l'amour dans l'air, qu'ils disent. Moi, je sens surtout le parfum.", "love", "selfundead", nil, w = 4 }, { "Tout le monde roucoule, par ici. Moi, non. Enfin, pas tout haut.", "love", nil, nil, w = 4 },
    { "C'est la Semaine des enfants. Planque ce qui casse.", "children", nil, nil, w = 4 }, { "Les orphelins sont de sortie. Surveille ton langage.", "children", nil, nil, w = 4 }, { "Un môme en balade, ça pose cent questions à l'heure. Courage.", "children", nil, nil, w = 4 }, { "Semaine des enfants. Même moi, je fais un effort.", "children", nil, nil, w = 4 },
    { "Fêtes des artifices. Ça pète toutes les heures, accroche-toi.", "fireworks", nil, nil, w = 4 }, { "J'aime quand ça tonne et que ça cogne personne.", "fireworks", nil, nil, w = 4 }, { "Des fusées partout. Quelqu'un va y laisser ses sourcils.", "fireworks", nil, nil, w = 4 }, { "Attends la prochaine salve, ça vaut le coup.", "fireworks", nil, nil, w = 4 },
    { "Des œufs cachés partout. Regarde où tu marches.", "noblegarden", nil, nil, w = 4 }, { "Le Jardin des nobles. Moi, noble, t'imagines ?", "noblegarden", nil, nil, w = 4 }, { "Tout le monde à quatre pattes pour un œuf. Belle allure.", "noblegarden", nil, nil, w = 4 }, { "T'as pas un œuf en trop ? Juste un, ça restera entre nous.", "noblegarden", nil, nil, w = 4 },
    { "Fête lunaire. Va saluer les anciens, ça réchauffe leurs vieux os.", "lunar", nil, nil, w = 4 }, { "Les anciens donnent des pièces et des conseils. Prends les pièces.", "lunar", nil, nil, w = 4 }, { "Reflet-de-Lune fête sa vieille victoire. Ça s'arrose.", "lunar", nil, nil, w = 4 }, { "Des fusées et un festin pour la Fête lunaire. Je dis oui.", "lunar", nil, nil, w = 4 },
    { "La Fête des moissons. On mange, et on pense aux copains.", "harvest", nil, nil, w = 4 }, { "Y a une place à table pour ceux qui reviendront pas.", "harvest", nil, nil, w = 4 }, { "Moissons. J'ai une pensée pour les gars tombés.", "harvest", nil, nil, w = 4 }, { "Le festin des héros est servi à Forgefer et à Orgrimmar. Ça se respecte.", "harvest", nil, nil, w = 4 },
    { "La foire de Sombrelune est là. Ta bourse va maigrir.", "darkmoon", nil, nil, w = 4 }, { "Sayge dit la bonne aventure. La mienne, je la connais : des ennuis.", "darkmoon", nil, nil, w = 4 }, { "Les jeux de la foire sont truqués. J'y retourne quand même.", "darkmoon", nil, nil, w = 4 }, { "Silas Sombrelune sait y faire pour vider les poches.", "darkmoon", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "Au Voile d'hiver, et à la barbe du Grand-père !", "winterveil", nil, nil, w = 4 }, { "Au Grand-père Hiver. Qu'il me garde une part.", "winterveil", nil, nil, w = 4 },
    { "Au solstice, et que ça flambe !", "midsummer", nil, nil, w = 4 }, { "À la fête du Feu, tant qu'il reste du bois.", "midsummer", nil, nil, w = 4 },
    { "À la Sanssaint, et aux têtes bien accrochées.", "hallowsend", nil, nil, w = 4 }, { "À l'Homme d'osier, qu'il crame bien.", "hallowsend", nil, nil, w = 4 },
    { "À ceux qu'on aime et qui nous supportent.", "love", nil, nil, w = 4 }, { "À l'amour. Puisqu'il paraît qu'il y en a dans l'air.", "love", nil, nil, w = 4 },
    { "Aux mioches. Qu'ils tournent mieux que nous.", "children", nil, nil, w = 4 }, { "À la Semaine des enfants, avec du jus pour les petits.", "children", nil, nil, w = 4 },
    { "Aux fusées, et que ça pète fort !", "fireworks", nil, nil, w = 4 }, { "Aux artificiers qui ont encore tous leurs doigts.", "fireworks", nil, nil, w = 4 },
    { "Aux œufs, et à ceux qui les trouvent sans les écraser.", "noblegarden", nil, nil, w = 4 }, { "Au Jardin des nobles, et tant pis pour les titres.", "noblegarden", nil, nil, w = 4 },
    { "Aux anciens. Qu'ils radotent encore longtemps.", "lunar", nil, nil, w = 4 }, { "À la Fête lunaire, et aux vieux os.", "lunar", nil, nil, w = 4 },
    { "À ceux qui sont restés là-bas.", "harvest", nil, nil, w = 4 }, { "Aux copains tombés. Cul sec.", "harvest", nil, nil, w = 4 },
    { "À la foire, et à nos pauvres sous.", "darkmoon", nil, nil, w = 4 }, { "À Sombrelune. Et aux jeux à peu près honnêtes.", "darkmoon", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Joyeux Voile d'hiver. Traîne pas trop.", "winterveil", nil, nil, w = 4 }, { "Bon Voile d'hiver, et gare aux boules de neige.", "winterveil", nil, nil, w = 4 },
    { "Bonne fête du Feu. Gare aux flammes, elles sont traîtres.", "midsummer", nil, nil, w = 4 }, { "Allez, profite du solstice.", "midsummer", nil, nil, w = 4 },
    { "Bonne Sanssaint. Garde ta tête sur tes épaules.", "hallowsend", nil, nil, w = 4 }, { "Va réclamer tes bonbons, et laisse-m'en.", "hallowsend", nil, nil, w = 4 },
    { "Allez, bonne chance avec tes admirateurs.", "love", "woman", nil, w = 4 }, { "Va, et gare aux rubans.", "love", nil, nil, w = 4 },
    { "Bonne semaine. Te fais pas mener par le bout du nez.", "children", nil, nil, w = 4 }, { "Allez. Et si un gamin demande, t'as pas de sucreries.", "children", nil, nil, w = 4 },
    { "Profite des artifices. Et allume par le bon bout.", "fireworks", nil, nil, w = 4 }, { "Bonne fête. Bouche-toi les oreilles.", "fireworks", nil, nil, w = 4 },
    { "Bonne chasse aux œufs. Laisse-m'en deux.", "noblegarden", nil, nil, w = 4 }, { "Allez, et regarde où tu t'assois avec ta récolte.", "noblegarden", nil, nil, w = 4 },
    { "Bonne Fête lunaire. Écoute les vieux, pour une fois.", "lunar", nil, nil, w = 4 }, { "Allez. Le bonjour à tes anciens.", "lunar", nil, nil, w = 4 },
    { "Bonne Fête des moissons. Pense aux absents.", "harvest", nil, nil, w = 4 }, { "Va manger un morceau. Ils auraient voulu ça.", "harvest", nil, nil, w = 4 },
    { "Amuse-toi à la foire. Garde au moins ta chemise.", "darkmoon", nil, nil, w = 4 }, { "Va voir Sayge, et garde tes larmes pour après.", "darkmoon", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Merci. C'est l'esprit du Voile d'hiver, ou quoi ?", "winterveil", nil, nil, w = 4 },
    { "Merci. T'es un chic type, ou alors c'est le solstice.", "midsummer", "woman", nil, w = 4 },
    { "Merci. C'est pas une blague de Sanssaint, au moins ?", "hallowsend", nil, nil, w = 4 },
    { "Merci. Va pas croire que ça m'attendrit.", "love", nil, nil, w = 4 },
    { "Merci. Les petits devraient voir ça, des gens corrects.", "children", nil, nil, w = 4 },
    { "Merci. Ça, ça vaut une belle fusée.", "fireworks", nil, nil, w = 4 },
    { "Merci. Ça vaut mieux qu'un œuf vide.", "noblegarden", nil, nil, w = 4 },
    { "Merci. Mon vieux aurait approuvé.", "lunar", nil, nil, w = 4 },
    { "Merci. Les copains tombés auraient fait pareil.", "harvest", nil, nil, w = 4 },
    { "Merci. Mieux qu'un lot de foire.", "darkmoon", nil, nil, w = 4 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "s'incline devant {target} en l'honneur du Voile d'hiver", "winterveil", "mounted", "body", w = 4 },
    { "salue {target} d'une main levée comme on porte un flambeau", "midsummer", nil, "hand", w = 4 },
    { "s'incline devant {target} pour célébrer la Sanssaint", "hallowsend", "mounted", "body", w = 4 },
    { "salue {target} une main posée sur le cœur", "love", "selfundead", "hand", w = 4 },
    { "salue {target} avec la politesse qu'on enseigne aux orphelins", "children", "mounted", "body", w = 4 },
    { "salue {target} d'un geste ample comme une gerbe d'artifice", "fireworks", nil, "hand", w = 4 },
    { "salue {target} avec une grâce toute printanière", "noblegarden", nil, "body", w = 4 },
    { "s'incline devant {target} ainsi qu'on honore les anciens", "lunar", "mounted", "body", w = 4 },
    { "salue {target} avec la gravité due à la Fête des moissons", "harvest", nil, "head", w = 4 },
    { "salue {target} avec l'emphase d'un bonimenteur de foire", "darkmoon", nil, "hand body", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que le Voile d'hiver vous soit doux.", "winterveil", nil, nil, w = 4 }, { "Je vous souhaite un Voile d'hiver entouré des vôtres.", "winterveil", nil, nil, w = 4 }, { "Puisse le Grand-père Hiver ne point vous oublier.", "winterveil", nil, nil, w = 4 }, { "Le Voile d'hiver rend les villes plus aimables, ne trouvez-vous pas ?", "winterveil", nil, nil, w = 4 },
    { "Que les feux du solstice vous éclairent.", "midsummer", nil, nil, w = 4 }, { "Je vous souhaite une heureuse fête du Feu.", "midsummer", nil, nil, w = 4 }, { "Puisse la flamme du solstice veiller sur les vôtres.", "midsummer", nil, nil, w = 4 }, { "Les brasiers du solstice rassemblent bien des gens de cœur.", "midsummer", nil, nil, w = 4 },
    { "Je vous souhaite une Sanssaint sans mauvais tour.", "hallowsend", nil, nil, w = 4 }, { "La Sanssaint célèbre une liberté chèrement conquise.", "hallowsend", nil, nil, w = 4 }, { "Que la Sanssaint vous épargne toute frayeur.", "hallowsend", nil, nil, w = 4 }, { "Puisse l'Homme d'osier emporter vos tourments dans ses flammes.", "hallowsend", nil, nil, w = 4 },
    { "Il y a de l'amour dans l'air. Puisse-t-il vous être clément.", "love", nil, nil, w = 4 }, { "Que ces jours vous rapprochent de ceux qui vous sont chers.", "love", nil, nil, w = 4 }, { "L'amitié aussi mérite ses présents, par ces jours de tendresse.", "love", nil, nil, w = 4 }, { "Ces jours-ci, les cœurs s'ouvrent volontiers.", "love", nil, nil, w = 4 },
    { "La Semaine des enfants nous rappelle nos devoirs.", "children", nil, nil, w = 4 }, { "Puisse chaque orphelin trouver une main à tenir.", "children", nil, nil, w = 4 }, { "En cette Semaine des enfants, je vous souhaite un cœur patient.", "children", nil, nil, w = 4 }, { "Le rire d'un enfant honore toute une ville.", "children", nil, nil, w = 4 },
    { "Que les Fêtes des artifices réjouissent votre cœur.", "fireworks", nil, nil, w = 4 }, { "Azeroth est en fête ; je vous souhaite d'en prendre votre part.", "fireworks", nil, nil, w = 4 }, { "Puisse chaque fusée porter un de vos vœux.", "fireworks", nil, nil, w = 4 }, { "Les artifices rassemblent les regards et apaisent les rancunes.", "fireworks", nil, nil, w = 4 },
    { "Je vous souhaite un radieux Jardin des nobles.", "noblegarden", nil, nil, w = 4 }, { "Puisse votre recherche des œufs être heureuse.", "noblegarden", nil, nil, w = 4 }, { "Le Jardin des nobles rend à chacun un peu d'innocence.", "noblegarden", nil, nil, w = 4 }, { "Que l'herbe vous livre ses plus jolis trésors.", "noblegarden", nil, nil, w = 4 },
    { "Que la Fête lunaire vous apporte la sagesse des anciens.", "lunar", nil, nil, w = 4 }, { "Honorons nos aînés en cette Fête lunaire.", "lunar", nil, nil, w = 4 }, { "Puissent les ancêtres veiller sur votre maison.", "lunar", nil, nil, w = 4 }, { "Je vous souhaite une année éclairée par le conseil des anciens.", "lunar", nil, nil, w = 4 },
    { "Que la Fête des moissons honore vos disparus.", "harvest", nil, nil, w = 4 }, { "En ces moissons, je me souviens de ceux qui ont tout donné.", "harvest", nil, nil, w = 4 }, { "Puisse le festin du souvenir vous réconforter.", "harvest", nil, nil, w = 4 }, { "Nous devons nos récoltes paisibles à de grands sacrifices.", "harvest", nil, nil, w = 4 },
    { "La foire de Sombrelune est de retour. Puisse-t-elle vous divertir.", "darkmoon", nil, nil, w = 4 }, { "Que la fortune de la foire vous sourie.", "darkmoon", nil, nil, w = 4 }, { "Silas Sombrelune offre à tous un peu d'émerveillement.", "darkmoon", nil, nil, w = 4 }, { "Puisse Sayge vous annoncer un heureux présage.", "darkmoon", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Au Voile d'hiver, et à ceux qui nous manquent.", "winterveil", nil, nil, w = 4 }, { "Que le Voile d'hiver apaise toutes les querelles.", "winterveil", nil, nil, w = 4 },
    { "À la flamme du solstice, qu'elle ne faiblisse pas.", "midsummer", nil, nil, w = 4 }, { "Au plus long des jours, et à ceux qui le partagent.", "midsummer", nil, nil, w = 4 },
    { "À la Sanssaint, et à toutes les libertés reconquises.", "hallowsend", nil, nil, w = 4 }, { "Que brûlent avec l'Homme d'osier toutes nos chaînes.", "hallowsend", nil, nil, w = 4 },
    { "Aux affections fidèles.", "love", nil, nil, w = 4 }, { "À ceux que nous aimons, présents ou lointains.", "love", nil, nil, w = 4 },
    { "Aux orphelins, et à qui leur ouvre le monde.", "children", nil, nil, w = 4 }, { "À la jeunesse, qui nous survivra.", "children", "selfundead", nil, w = 4 },
    { "À la lumière des artifices, et à la paix qui la permet.", "fireworks", nil, nil, w = 4 }, { "Que notre joie monte aussi haut que les fusées.", "fireworks", nil, nil, w = 4 },
    { "Au Jardin des nobles, et au renouveau.", "noblegarden", nil, nil, w = 4 }, { "Que nos espoirs éclosent en cette fête.", "noblegarden", nil, nil, w = 4 },
    { "Aux anciens, à qui nous devons tant.", "lunar", nil, nil, w = 4 }, { "À la victoire de Reflet-de-Lune, et à sa mémoire.", "lunar", nil, nil, w = 4 },
    { "À nos héros tombés. Que leur nom demeure.", "harvest", nil, nil, w = 4 }, { "À ceux qui ont donné leur vie pour leurs amis.", "harvest", nil, nil, w = 4 },
    { "À la foire de Sombrelune, et aux plaisirs simples.", "darkmoon", nil, nil, w = 4 }, { "Que le sort nous soit aussi aimable que cette compagnie.", "darkmoon", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Je vous laisse aux joies du Voile d'hiver.", "winterveil", nil, nil, w = 4 }, { "Que votre Voile d'hiver soit paisible.", "winterveil", nil, nil, w = 4 },
    { "Que la flamme du solstice vous accompagne.", "midsummer", nil, nil, w = 4 }, { "Je vous laisse à la joie de la fête du Feu.", "midsummer", nil, nil, w = 4 },
    { "Que la Sanssaint vous soit légère.", "hallowsend", nil, nil, w = 4 }, { "Je vous laisse. Puisse le Cavalier sans tête épargner votre route.", "hallowsend", nil, nil, w = 4 },
    { "Que l'on vous chérisse comme il se doit.", "love", nil, nil, w = 4 }, { "Je vous laisse à la douceur de ces jours.", "love", nil, nil, w = 4 },
    { "Que la Semaine des enfants vous soit joyeuse.", "children", nil, nil, w = 4 }, { "Je vous quitte. Veillons sur les plus petits.", "children", nil, nil, w = 4 },
    { "Que les artifices embellissent vos heures.", "fireworks", nil, nil, w = 4 }, { "Je vous laisse à la fête. Qu'elle soit brillante.", "fireworks", nil, nil, w = 4 },
    { "Que le Jardin des nobles vous soit fleuri.", "noblegarden", nil, nil, w = 4 }, { "Je vous laisse à vos recherches. Puissent-elles aboutir.", "noblegarden", nil, nil, w = 4 },
    { "Que les anciens guident vos pas.", "lunar", nil, nil, w = 4 }, { "Je vous laisse sous les bons auspices de la Fête lunaire.", "lunar", nil, nil, w = 4 },
    { "Que le souvenir des braves vous accompagne.", "harvest", nil, nil, w = 4 }, { "Je vous laisse. Gardons leur mémoire.", "harvest", nil, nil, w = 4 },
    { "Que la foire vous soit joyeuse.", "darkmoon", nil, nil, w = 4 }, { "Je vous laisse aux merveilles de Sombrelune.", "darkmoon", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Merci. Voilà un geste digne du Voile d'hiver.", "winterveil", nil, nil, w = 4 },
    { "Merci. Votre bonté brille autant que les feux du solstice.", "midsummer", nil, nil, w = 4 },
    { "Merci. Voilà qui n'a rien d'une farce.", "hallowsend", nil, nil, w = 4 },
    { "Merci. Une telle attention a tout son prix, quand l'amour est dans l'air.", "love", nil, nil, w = 4 },
    { "Merci. Puissent les enfants retenir de tels gestes.", "children", nil, nil, w = 4 },
    { "Merci. Cela mériterait toute une salve.", "fireworks", nil, nil, w = 4 },
    { "Merci. Voilà qui vaut le plus beau des œufs cachés.", "noblegarden", nil, nil, w = 4 },
    { "Merci. Les anciens diraient que la bonté se transmet.", "lunar", nil, nil, w = 4 },
    { "Merci. La Fête des moissons rappelle le prix d'une main tendue.", "harvest", nil, nil, w = 4 },
    { "Merci. Aucun lot de la foire ne vaudrait cette attention.", "darkmoon", nil, nil, w = 4 },
})

---------------------------------------------------------------- Mystérieux
add("mysterious", MEET, "acts", {
    { "salue {target} en dissimulant un petit paquet dans son dos", "winterveil", nil, "hand", w = 4 },
    { "salue {target} en faisant rouler une cendre entre ses doigts", "midsummer", nil, "hand", w = 4 },
    { "salue {target} en passant une main devant son visage comme un masque", "hallowsend", nil, "hand", w = 4 },
    { "salue {target} avec un pétale tenu entre deux doigts", "love", nil, "hand", w = 4 },
    { "salue {target} d'un signe secret appris des orphelins", "children", nil, "hand", w = 4 },
    { "salue {target} en traçant du doigt la course d'une fusée", "fireworks", nil, "hand", w = 4 },
    { "salue {target} en glissant un œuf peint dans sa manche", "noblegarden", nil, "hand", w = 4 },
    { "salue {target} en faisant tourner une vieille pièce entre ses doigts", "lunar", nil, "hand", w = 4 },
    { "salue {target} en effleurant un épi de blé", "harvest", nil, "hand", w = 4 },
    { "salue {target} en retournant une carte de la foire", "darkmoon", nil, "hand", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Le Grand-père Hiver sait ce que vous avez fait cette année.", "winterveil", nil, nil, w = 4 }, { "Un Voile d'hiver cache toujours quelque paquet sans nom.", "winterveil", nil, nil, w = 4 }, { "Méfiez-vous des bonshommes de neige. Ils écoutent.", "winterveil", nil, nil, w = 4 }, { "Au Voile d'hiver, même les secrets sont emballés.", "winterveil", nil, nil, w = 4 },
    { "Regardez bien les brasiers du solstice. Ils répondent.", "midsummer", nil, nil, w = 4 }, { "La fête du Feu brûle aussi ce qu'on voulait oublier.", "midsummer", nil, nil, w = 4 }, { "Les flammes du solstice ont prononcé un nom. Pas forcément le vôtre.", "midsummer", nil, nil, w = 4 }, { "Au solstice, les ombres dansent plus que les gens.", "midsummer", nil, nil, w = 4 },
    { "À la Sanssaint, bien des portes ferment mal.", "hallowsend", nil, nil, w = 4 }, { "Une citrouille vous regarde. Ne lui répondez pas.", "hallowsend", nil, nil, w = 4 }, { "Le Cavalier sans tête cherche toujours. Surveillez la vôtre.", "hallowsend", nil, nil, w = 4 }, { "À la Sanssaint, on entend parfois rire là où il n'y a personne.", "hallowsend", nil, nil, w = 4 },
    { "Il y a quelque chose dans l'air. Est-ce vraiment de l'amour ?", "love", nil, nil, w = 4 }, { "Un présent sans nom en dit plus qu'une déclaration.", "love", nil, nil, w = 4 }, { "Tant de parfums par ici. L'un d'eux ment.", "love", "selfundead", nil, w = 4 }, { "Ces jours-ci, les gardes eux-mêmes ont des secrets.", "love", nil, nil, w = 4 },
    { "Les enfants voient ce que nous cachons. Surtout cette semaine.", "children", nil, nil, w = 4 }, { "Un orphelin sait écouter aux portes. Parlez bas.", "children", nil, nil, w = 4 }, { "La Semaine des enfants délie de petites langues.", "children", nil, nil, w = 4 }, { "Chaque enfant qu'on promène emporte un secret.", "children", nil, nil, w = 4 },
    { "Profitez du fracas des artifices. On peut y glisser un secret.", "fireworks", nil, nil, w = 4 }, { "Tous guettent la prochaine fusée. Pas moi.", "fireworks", nil, nil, w = 4 }, { "Une fusée sert parfois de signal. Pour qui ?", "fireworks", nil, nil, w = 4 }, { "La prochaine salve couvrira bien des choses.", "fireworks", nil, nil, w = 4 },
    { "Certains œufs cachent autre chose que des friandises.", "noblegarden", nil, nil, w = 4 }, { "Au Jardin des nobles, chacun cache quelque chose.", "noblegarden", nil, nil, w = 4 }, { "J'en sais plus sur les cachettes que je ne le dirai.", "noblegarden", nil, nil, w = 4 }, { "Cherchez là où l'herbe est trop bien peignée.", "noblegarden", nil, nil, w = 4 },
    { "Les anciens se taisent beaucoup, à la Fête lunaire. Écoutez.", "lunar", nil, nil, w = 4 }, { "Une pièce ancestrale garde la chaleur d'une autre main.", "lunar", "selfundead", nil, w = 4 }, { "Reflet-de-Lune se souvient d'un mal. L'a-t-on bien enterré ?", "lunar", nil, nil, w = 4 }, { "La Fête lunaire rouvre de très vieilles conversations.", "lunar", nil, nil, w = 4 },
    { "Aux moissons, certaines chaises vides ne le sont pas.", "harvest", nil, nil, w = 4 }, { "La terre rend le grain. Elle garde le reste.", "harvest", nil, nil, w = 4 }, { "Un nom me revient, à chaque Fête des moissons.", "harvest", nil, nil, w = 4 }, { "Tout se récolte un jour, même les souvenirs.", "harvest", nil, nil, w = 4 },
    { "Sayge a parlé. J'ignore encore s'il parlait de vous.", "darkmoon", nil, nil, w = 4 }, { "La foire de Sombrelune montre des visions venues de très loin.", "darkmoon", nil, nil, w = 4 }, { "On entre à la foire avec une question. On en sort avec deux.", "darkmoon", nil, nil, w = 4 }, { "Silas Sombrelune ne sourit jamais sans raison.", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Aux paquets que nul n'ose ouvrir.", "winterveil", nil, nil, w = 4 }, { "Au Grand-père Hiver, qui entre sans frapper.", "winterveil", nil, nil, w = 4 },
    { "À ce qui reste sous la cendre.", "midsummer", nil, nil, w = 4 }, { "Au feu du solstice, qui ne répète rien.", "midsummer", nil, nil, w = 4 },
    { "À l'Homme d'osier, et à ce qu'il murmure en brûlant.", "hallowsend", nil, nil, w = 4 }, { "À ceux qui marchent quand ils devraient dormir.", "hallowsend", nil, nil, w = 4 },
    { "Aux noms qu'on ne dit pas.", "love", nil, nil, w = 4 }, { "À l'amour, ce poison que chacun réclame.", "love", nil, nil, w = 4 },
    { "Aux enfants, qui se souviendront de tout.", "children", nil, nil, w = 4 }, { "À l'enfant que chacun fut, et n'avoue plus.", "children", nil, nil, w = 4 },
    { "À ce qui brille et ne laisse que fumée.", "fireworks", nil, nil, w = 4 }, { "Aux artifices, qui occupent si bien les curieux.", "fireworks", nil, nil, w = 4 },
    { "Aux coquilles, et à ce qu'elles taisent.", "noblegarden", nil, nil, w = 4 }, { "Au Jardin des nobles, où tout se cherche.", "noblegarden", nil, nil, w = 4 },
    { "Aux noms gravés que plus personne ne lit.", "lunar", nil, nil, w = 4 }, { "À ceux d'avant, qui nous écoutent.", "lunar", nil, nil, w = 4 },
    { "À la chaise vide.", "harvest", nil, nil, w = 4 }, { "Aux héros dont nul ne sait le nom.", "harvest", nil, nil, w = 4 },
    { "Aux cartes encore retournées.", "darkmoon", nil, nil, w = 4 }, { "À la lune sombre, et à ses forains.", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Bon Voile d'hiver. Secouez le paquet avant de l'ouvrir.", "winterveil", nil, nil, w = 4 }, { "Je repars. Le Grand-père Hiver n'aime pas qu'on le guette.", "winterveil", nil, nil, w = 4 },
    { "Ne fixez pas les flammes du solstice trop longtemps.", "midsummer", nil, nil, w = 4 }, { "Allez. La fête du Feu a ses rondes, et moi les miennes.", "midsummer", nil, nil, w = 4 },
    { "Bonne Sanssaint. Ne vous retournez pas.", "hallowsend", nil, nil, w = 4 }, { "Je m'efface. La Sanssaint a ses rendez-vous.", "hallowsend", nil, nil, w = 4 },
    { "Gardez votre cœur. On en ramasse beaucoup, ces jours-ci.", "love", nil, nil, w = 4 }, { "Si un billet vous trouve, lisez-le seul{|e}.", "love", nil, nil, w = 4 },
    { "Si un enfant vous suit, demandez-lui ce qu'il a vu.", "children", nil, nil, w = 4 }, { "Bonne Semaine des enfants. Gare aux pourquoi.", "children", nil, nil, w = 4 },
    { "Regardez en l'air, comme tout le monde. C'est plus sûr.", "fireworks", nil, nil, w = 4 }, { "Je pars à la prochaine détonation.", "fireworks", nil, nil, w = 4 },
    { "N'ouvrez pas le dernier œuf trop vite.", "noblegarden", nil, nil, w = 4 }, { "Bonne cueillette. Certains trésors préfèrent rester enfouis.", "noblegarden", nil, nil, w = 4 },
    { "Puisse un ancien vous glisser un mot à l'oreille.", "lunar", nil, nil, w = 4 }, { "Je vous quitte. Les ancêtres n'aiment pas attendre.", "lunar", nil, nil, w = 4 },
    { "Laissez une part à qui ne la réclamera pas.", "harvest", nil, nil, w = 4 }, { "Je m'en vais. Les absents ont aussi leur heure.", "harvest", nil, nil, w = 4 },
    { "Ne croyez qu'à moitié ce que dira Sayge.", "darkmoon", nil, nil, w = 4 }, { "La foire finit toujours par replier ses tentes. Ne tardez pas.", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Merci. Le Voile d'hiver a de ces surprises.", "winterveil", nil, nil, w = 4 },
    { "Merci. Une étincelle du solstice, sans doute.", "midsummer", nil, nil, w = 4 },
    { "Merci. À la Sanssaint, je retiens les gentillesses autant que les tours.", "hallowsend", nil, nil, w = 4 },
    { "Merci. De l'amour dans l'air, ou un calcul ?", "love", nil, nil, w = 4 },
    { "Merci. Un enfant dirait que vous cachez bien votre jeu.", "children", nil, nil, w = 4 },
    { "Merci. Voilà qui fait moins de bruit qu'une fusée, et se retient mieux.", "fireworks", nil, nil, w = 4 },
    { "Merci. Une surprise, sans même briser de coquille.", "noblegarden", nil, nil, w = 4 },
    { "Merci. Les ancêtres prennent note.", "lunar", nil, nil, w = 4 },
    { "Merci. Les morts n'oublient pas ces choses-là, moi non plus.", "harvest", "selfundead", nil, w = 4 },
    { "Merci. Les cartes n'avaient pas prévu cela.", "darkmoon", nil, nil, w = 4 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "salue {target} en mimant le gros rire du Grand-père Hiver", "winterveil", nil, "hand body", w = 4 },
    { "salue {target} en esquissant une ronde de la fête du Feu", "midsummer", "mounted selftauren", "hand body", w = 4 },
    { "salue {target} en faisant mine de perdre sa tête", "hallowsend", nil, "hand head", w = 4 },
    { "salue {target} en envoyant un baiser à la cantonade", "love", nil, "hand", w = 4 },
    { "salue {target} avec une grimace à faire pouffer un orphelin", "children", nil, "face hand", w = 4 },
    { "salue {target} en mimant une fusée qui éclate", "fireworks", nil, "hand", w = 4 },
    { "salue {target} en sortant un œuf peint de derrière sa propre oreille", "noblegarden", nil, "hand", w = 4 },
    { "salue {target} d'une profonde révérence à la mode des anciens", "lunar", "mounted", "hand body", w = 4 },
    { "salue {target} en levant une miche de pain en l'honneur des braves", "harvest", nil, "hand", w = 4 },
    { "salue {target} en jonglant avec des balles de la foire", "darkmoon", nil, "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Joyeux Voile d'hiver ! J'ai déjà chanté faux trois fois.", "winterveil", nil, nil, w = 4 }, { "Vous n'auriez pas vu un Grand-père Hiver ? Grande barbe, gros sac.", "winterveil", nil, nil, w = 4 }, { "Joyeux Voile d'hiver ! Mon paquet à moi, c'est ma bonne mine.", "winterveil", "selfundead", nil, w = 4 }, { "Le Voile d'hiver, c'est la saison où l'on engraisse avec le sourire.", "winterveil", "selfundead", nil, w = 4 },
    { "Bonne fête du Feu ! Il me reste presque mes deux sourcils.", "midsummer", nil, nil, w = 4 }, { "La fête du Feu ! Enfin une occasion de roussir en bonne compagnie.", "midsummer", nil, nil, w = 4 }, { "Si ça sent le brûlé, ce n'est pas moi. Pas cette fois.", "midsummer", nil, nil, w = 4 }, { "Le solstice, c'est simple : on danse autour du feu, pas dedans.", "midsummer", nil, nil, w = 4 },
    { "Des bonbons ou une blague ? J'ai les deux, hélas.", "hallowsend", nil, nil, w = 4 }, { "Joyeuse Sanssaint ! Ma tête est bien vissée, merci de vérifier.", "hallowsend", nil, nil, w = 4 }, { "La Sanssaint ! La seule fête où ma mine du matin passe pour un costume.", "hallowsend", nil, nil, w = 4 }, { "Attention, certains bonbons de la Sanssaint ont le sens de l'humour.", "hallowsend", nil, nil, w = 4 },
    { "De l'amour dans l'air ! J'ai éternué deux fois.", "love", "selfundead", nil, w = 4 }, { "Je cherche un admirateur. Même timide, même myope.", "love", nil, nil, w = 4 }, { "Attention, on vous offre des cadeaux à tous les coins de rue !", "love", nil, nil, w = 4 }, { "Quelle semaine ! Même mon reflet me fait les yeux doux.", "love", nil, nil, w = 4 },
    { "Semaine des enfants ! Je cours moins vite qu'eux, c'est prouvé.", "children", nil, nil, w = 4 }, { "Si un gamin vous demande « pourquoi », fuyez.", "children", nil, nil, w = 4 }, { "La Semaine des enfants ! Enfin des gens qui rient à mes blagues.", "children", nil, nil, w = 4 }, { "Vous n'auriez pas vu un tout petit, très rapide, très collant ?", "children", nil, nil, w = 4 },
    { "Bonnes Fêtes des artifices ! BOUM. Voilà, c'est dit.", "fireworks", nil, nil, w = 4 }, { "Vous avez vu la dernière ? Non ? Moi non plus, j'éternuais.", "fireworks", "selfundead", nil, w = 4 }, { "Des fusées toutes les heures ! J'ai enfin une raison de crier.", "fireworks", nil, nil, w = 4 }, { "Je fais « oh » à la rouge et « ah » à la verte. C'est la règle.", "fireworks", nil, nil, w = 4 },
    { "Avez-vous vu un œuf ? Petit, rond, très doué pour se cacher.", "noblegarden", nil, nil, w = 4 }, { "Joyeux Jardin des nobles ! Me voilà très noble et très à genoux.", "noblegarden", "mounted", nil, w = 4 }, { "J'ai l'œil pour les œufs. Surtout pour ceux des autres.", "noblegarden", nil, nil, w = 4 }, { "Si vous entendez « crac », faites comme si de rien n'était.", "noblegarden", nil, nil, w = 4 },
    { "Bonne Fête lunaire ! J'ai salué un vieux monsieur, il dormait.", "lunar", nil, nil, w = 4 }, { "Les anciens ont des conseils pour tout, même pour ma coiffure.", "lunar", nil, nil, w = 4 }, { "La Fête lunaire ! Festin, fusées, et des grands-pères partout.", "lunar", nil, nil, w = 4 }, { "Une pièce ancestrale ? Non, je ne fais pas la monnaie.", "lunar", nil, nil, w = 4 },
    { "Bonne Fête des moissons ! Les héros aimaient qu'on mange bien.", "harvest", nil, nil, w = 4 }, { "Un festin en l'honneur des braves : je ferai mon devoir.", "harvest", nil, nil, w = 4 }, { "Aux moissons, on rit un peu fort, pour que les absents entendent.", "harvest", nil, nil, w = 4 }, { "La Fête des moissons ! Je viens pour la mémoire, et pour le pain.", "harvest", "selfundead", nil, w = 4 },
    { "La foire de Sombrelune ! Je compte bien y perdre avec panache.", "darkmoon", nil, nil, w = 4 }, { "Sayge m'a prédit une belle rencontre. Ce doit être vous, ou la suivante.", "darkmoon", nil, nil, w = 4 }, { "Venez à la foire ! On y perd ses sous avec beaucoup de joie.", "darkmoon", nil, nil, w = 4 }, { "Aux jeux de la foire, je vise très bien. À côté.", "darkmoon", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Au Voile d'hiver, et aux biscuits qui n'ont pas survécu !", "winterveil", nil, nil, w = 4 }, { "Au Grand-père Hiver, et à son pauvre dos !", "winterveil", nil, nil, w = 4 },
    { "Au solstice, et aux pans de cape roussis !", "midsummer", nil, nil, w = 4 }, { "Au feu de joie, et qu'il reste bien sagement dans son brasier !", "midsummer", nil, nil, w = 4 },
    { "À la Sanssaint, et aux citrouilles souriantes !", "hallowsend", nil, nil, w = 4 }, { "Au Cavalier sans tête, qu'il ne trinque pas avec nous !", "hallowsend", nil, nil, w = 4 },
    { "À l'amour, et aux râteaux bien encaissés !", "love", nil, nil, w = 4 }, { "À tous les billets doux qui ne me sont pas arrivés !", "love", nil, nil, w = 4 },
    { "Aux petits monstres, qu'on adore !", "children", nil, nil, w = 4 }, { "À la Semaine des enfants, et à la sieste des grands !", "children", nil, nil, w = 4 },
    { "Aux artifices, et aux oreilles qui sifflent !", "fireworks", nil, nil, w = 4 }, { "Boum pour vous, boum pour moi !", "fireworks", nil, nil, w = 4 },
    { "Aux œufs, et à l'omelette des maladroits !", "noblegarden", nil, nil, w = 4 }, { "Au Jardin des nobles, et à nos genoux verts !", "noblegarden", nil, nil, w = 4 },
    { "Aux anciens, et à leurs histoires sans fin !", "lunar", nil, nil, w = 4 }, { "À la Fête lunaire, et à la deuxième part du festin !", "lunar", nil, nil, w = 4 },
    { "Aux braves, qui avaient toujours soif !", "harvest", nil, nil, w = 4 }, { "À nos héros, et à leurs pires chansons !", "harvest", nil, nil, w = 4 },
    { "À Silas Sombrelune, et à ma bourse défunte !", "darkmoon", nil, nil, w = 4 }, { "À la foire, et aux lots qu'on ne gagne jamais !", "darkmoon", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Joyeux Voile d'hiver, et ne mangez pas tout le même jour !", "winterveil", nil, nil, w = 4 }, { "Filez, et que vos paquets ne contiennent pas de chaussettes !", "winterveil", nil, nil, w = 4 },
    { "Bonne fête du Feu, et gardez vos sourcils !", "midsummer", nil, nil, w = 4 }, { "Filez danser, les brasiers n'attendent pas !", "midsummer", nil, nil, w = 4 },
    { "Joyeuse Sanssaint, et gare aux blagues d'aubergiste !", "hallowsend", nil, nil, w = 4 }, { "Allez, bonne récolte de bonbons !", "hallowsend", nil, nil, w = 4 },
    { "Bonne pêche aux compliments !", "love", nil, nil, w = 4 }, { "Filez, quelqu'un vous attend sûrement avec des fleurs !", "love", nil, nil, w = 4 },
    { "Bonne Semaine des enfants, et gardez du souffle !", "children", nil, nil, w = 4 }, { "Allez, et ne promettez pas de poney !", "children", nil, nil, w = 4 },
    { "Bonne fête, et ne gardez pas de fusée dans la poche !", "fireworks", nil, nil, w = 4 }, { "Filez trouver une bonne place avant la prochaine salve !", "fireworks", nil, nil, w = 4 },
    { "Bonne chasse, et ne rangez pas les œufs au fond du sac !", "noblegarden", nil, nil, w = 4 }, { "Filez avant qu'on vous souffle tous les œufs !", "noblegarden", nil, nil, w = 4 },
    { "Bonne fête, et ne coupez pas la parole aux anciens !", "lunar", nil, nil, w = 4 }, { "Allez, qu'un ancien vous couvre de pièces !", "lunar", nil, nil, w = 4 },
    { "Bonne fête, et gardez une part pour les copains !", "harvest", nil, nil, w = 4 }, { "Allez festoyer, les braves n'aimaient pas les mines tristes.", "harvest", nil, nil, w = 4 },
    { "Bonne foire, et visez mieux que moi !", "darkmoon", nil, nil, w = 4 }, { "Filez aux jeux, il reste des sous à perdre !", "darkmoon", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "Merci ! Le Grand-père Hiver n'aurait pas fait mieux.", "winterveil", nil, nil, w = 4 },
    { "Merci ! Me voilà tout feu, tout flamme.", "midsummer", nil, nil, w = 4 },
    { "Merci ! Ni bonbon ni blague : encore mieux.", "hallowsend", nil, nil, w = 4 },
    { "Merci ! Si ce n'est pas de l'amour, c'est joliment imité.", "love", nil, nil, w = 4 },
    { "Merci ! Un gros merci, comme on m'a appris à le dire petit[|e].", "children", nil, nil, w = 4 },
    { "Merci ! Vous méritez au moins le bouquet final !", "fireworks", nil, nil, w = 4 },
    { "Merci ! Je vous devrai un œuf, un entier.", "noblegarden", nil, nil, w = 4 },
    { "Merci ! Sage comme un ancien, et {généreux|généreuse} avec ça.", "lunar", nil, nil, w = 4 },
    { "Merci ! Les braves auraient levé leur verre à ça.", "harvest", nil, nil, w = 4 },
    { "Merci ! Je n'ai pas gagné mieux à la foire.", "darkmoon", nil, nil, w = 4 },
})

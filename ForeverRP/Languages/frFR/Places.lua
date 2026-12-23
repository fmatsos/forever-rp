local _, FRP = ...

-- French: drafts of the journal that belong to a place (Drafts.lua): by map id for the regions, then the capitals of one's own
-- side, of one's own people and of the other side. They may tell the land, never what one does there. {lieu}: see Journal.lua.
local places = {
[1411] = { -- Durotar
    rustre = { "{lieu}. De la roche rouge et de la poussière. Je vais en avoir plein les dents.", "Des scorpides et des sangliers. Faudra regarder où je pose le derrière." },
    noble = { "{lieu}. Cette terre aride nourrit Orgrimmar. Il faut de l'obstination pour y vivre.", "La mer borde l'orient de ce pays sec. Tant d'eau, et si peu à boire." },
    mysterious = { "La pierre nue fait mine de ne rien cacher. C'est ce qui me rend méfiant[|e].", "{lieu}. Sous la poussière rouge, je devine des pas plus anciens que les miens." },
    jovial = { "{lieu}. Tout est rouge et tout se ressemble. Mon sens de l'orientation va adorer.", "On m'a parlé des sangliers du coin. Je leur cède volontiers la priorité." } },
[1412] = { -- Mulgore
    rustre = { "{lieu}. De l'herbe, de la place. On respire, je vais pas me plaindre.", "Les kodos, c'est large comme des granges. Je leur laisse le passage." },
    noble = { "{lieu}. De hauts plateaux, tant d'herbe sous le ciel : j'y marcherai avec respect.", "D'où que l'on regarde, Thunder Bluff se dresse. Quelle noble vigie." },
    mysterious = { "Les mesas se tiennent droites comme des anciens en conseil. De quoi parlent-elles ?", "{lieu}. L'herbe haute se referme derrière qui passe. Commode, pour qui ne veut pas laisser de traces." },
    jovial = { "Les trotteurs des plaines courent sans but apparent : je me sens en famille.", "{lieu}. Tant d'herbe, et pas un banc. Je ferai la sieste debout." } },
[1413] = { -- The Barrens
    rustre = { "{lieu}. Une route, de l'herbe jaune, et ça n'en finit pas.", "Y a des lions par ici. Je dors que d'un œil." },
    noble = { "Une seule longue route traverse cette savane. Il faut de la patience pour la suivre jusqu'au bout.", "{lieu}. Les oasis y sont rares et précieuses ; on ne devrait jamais les souiller." },
    mysterious = { "La Croisée porte bien son nom. Chacun y passe, et nul ne dit d'où il vient.", "{lieu}. Les hurans vivent hérissés de défenses. On ne se hérisse pas ainsi sans raison." },
    jovial = { "{lieu}. Avec le cou d'une girafe, je verrais enfin où mène cette route.", "Des girafes, des raptors, des lions : la savane a invité tout le monde, sauf l'ombre." } },
[1416] = { -- Alterac Mountains
    rustre = { "{lieu}. De la neige et des à-pics. Un faux pas et c'est réglé.", "Des ogres et les gars du Syndicat. Belle brochette, je serre ma bourse." },
    noble = { "Un royaume fut ici, et il n'en reste que des ruines. Je songe à ce qui le perdit.", "{lieu}. La neige et l'à-pic ne pardonnent rien, ni aux rois ni aux autres." },
    mysterious = { "Le dôme violet de Dalaran luit tout près. Il protège quelque chose, ou le retient.", "{lieu}. Les rois passent, les falaises demeurent et ne racontent rien." },
    jovial = { "{lieu}. De la neige à perte de vue : j'ai très envie d'admirer tout ça depuis une cheminée.", "J'ai toujours su que je finirais dans un palais. J'aurais dû préciser : avec un toit." } },
[1417] = { -- Arathi Highlands
    rustre = { "{lieu}. Des collines vertes et du vent. Ça vous siffle dans les oreilles.", "Stromgarde, y reste que des murs cassés. Personne pour me demander l'octroi, au moins." },
    noble = { "Des cercles de pierres dressées se tiennent sur ces collines. J'ignore qui les leva.", "{lieu}. Le viaduc de Thandol est rompu ; on mesure ce que coûte un lien brisé." },
    mysterious = { "{lieu}. Les pierres sont rangées en rond. On ne range que ce qui doit servir.", "Des trolls hantent ces hauteurs. Nul ne sait depuis quand ils guettent." },
    jovial = { "{lieu}. Des raptors dans les prés : voilà des poules qui ont mal tourné.", "Un pont coupé en deux ! Quelqu'un a oublié de finir, ou de commencer à réparer." } },
[1418] = { -- Badlands
    rustre = { "{lieu}. Des cailloux rouges, des os, pas une cheminée. Charmant.", "Des coyotes dans tous les coins. Ma gamelle reste fermée." },
    noble = { "Uldaman garde en ces canyons la mémoire d'un âge oublié.", "{lieu}. Presque aucun toit : qui s'y égare ne doit compter que sur soi." },
    mysterious = { "Les ossements jonchent la poussière. La terre rend tout, à la longue, sauf les raisons.", "{lieu}. De jeunes dragons rôdent. Mais où sont donc leurs mères ?" },
    jovial = { "{lieu}. Une auberge ? Je vois surtout un canyon. Il est spacieux.", "Les dragonnets sont adorables, surtout quand ils sont loin de mes fesses." } },
[1419] = { -- Blasted Lands
    rustre = { "{lieu}. Que du rouge et des trous. La terre a pris une sacrée raclée.", "Des démons dans le coin. J'aime autant pas vérifier." },
    noble = { "La Porte des ténèbres se dresse en ce désert. Tant de malheurs ont franchi ce seuil.", "{lieu}. Rempart-du-Néant monte la garde ; que sa vigilance ne faiblisse jamais." },
    mysterious = { "{lieu}. Les cratères sont des réponses. Reste à savoir à quelle question.", "Certaines portes restent ouvertes, même quand on leur tourne le dos." },
    jovial = { "{lieu}. Sol crevé, poussière rouge : le guide des promenades s'est moqué de moi.", "Une porte au milieu de nulle part ! Je ne frapperai pas, on pourrait répondre." } },
[1420] = { -- Tirisfal Glades
    rustre = { "{lieu}. Du bois lugubre, une lumière verte. Rien qui donne envie de traîner.", "Des fermes à moitié tombées partout. Les toits ont lâché depuis un bail." },
    noble = { "Des toits tiennent encore dans ces clairières. Jusque dans la mort, on cherche un foyer.", "{lieu}. La Croisade écarlate y brandit sa foi ; le zèle sans pitié m'inquiète." },
    mysterious = { "{lieu}. Une clarté verte et malade. Elle n'éclaire que ce qu'elle choisit.", "Les chauves-souris vont et viennent, sûres de leur route. J'envie leur assurance." },
    jovial = { "{lieu}. Sous cette lumière, tout le monde a le teint verdâtre. Me voilà dans le ton.", "Des ruines, des chauves-souris, des grincements. Il ne manque que la tarte de bienvenue." } },
[1421] = { -- Silverpine Forest
    rustre = { "{lieu}. Des sapins noirs et de la brume. On voit pas plus loin que son nez.", "Des worgens dans les bois. Si ça hurle, je discute pas." },
    noble = { "Le mur de Gilnéas demeure clos. Quel peuple peut se vouloir à ce point seul ?", "{lieu}. Le lac Lordamere dort sous la brume, et porte le deuil d'un royaume." },
    mysterious = { "Ombrecroc se tient sur sa colline. Les maisons qui dominent observent toujours.", "{lieu}. La brume s'avance entre les pins comme quelqu'un qui connaît mon nom." },
    jovial = { "{lieu}. Dans la brume, je saluerai aussi les sapins : on ne sait jamais qui est qui.", "J'aurais bien frappé à Gilnéas, mais on ne voit pas la fin de ce mur." } },
[1422] = { -- Western Plaguelands
    rustre = { "{lieu}. Des champs morts sous une lueur orange. Rien à récolter là-dedans.", "Des chaudrons en pleine campagne. Cette soupe-là, j'en veux pas." },
    noble = { "Andorhal n'est plus que ruines. Une ville se pleure comme une personne.", "{lieu}. Des morts y errent sans but ; puisse-t-on un jour leur rendre le repos." },
    mysterious = { "{lieu}. La brume orange ne monte pas du sol par hasard. Quelqu'un l'entretient.", "Ces sillons furent semés autrefois. Je me demande ce qui lève à présent." },
    jovial = { "{lieu}. Air orange, champs gris : celui qui vante ce coin a bien du mérite.", "Si une goule me demande son chemin, je réponds poliment et je prends l'autre." } },
[1423] = { -- Eastern Plaguelands
    rustre = { "{lieu}. L'air est brun. Je respire le moins possible.", "Des champignons plus hauts que moi. Ceux-là iront pas dans ma poêle." },
    noble = { "La Chapelle de l'Espoir de Lumière tient bon. Son nom suffit à relever le front.", "{lieu}. Stratholme brûle toujours ; un tel feu devrait troubler chaque conscience." },
    mysterious = { "On coud ici des abominations. Je préfère ignorer d'où viennent les morceaux.", "{lieu}. Tout ce qui pousse ici se souvient d'avoir été autre chose." },
    jovial = { "{lieu}. Je croyais pouvoir imaginer pire. J'avais tort, et mon imagination présente ses excuses.", "M'abriter sous un champignon géant ? Mon nez vote contre." } },
[1424] = { -- Hillsbrad Foothills
    rustre = { "{lieu}. Des vergers, des fermes. Ça, c'est de la bonne terre.", "Austrivage et Moulin-de-Tarren peuvent pas se sentir. Je me mêle de rien." },
    noble = { "{lieu}. De douces collines, et des voisins qui se haïssent. Quelle paix gâchée !", "Les yétis ont leur repaire dans ces collines. La prudence n'est pas lâcheté." },
    mysterious = { "Entre deux bourgs ennemis, l'herbe pousse pareil. Elle sait quelque chose.", "{lieu}. Les fermes ont l'air paisibles. Les volets, eux, ont des oreilles." },
    jovial = { "{lieu}. Des vergers bien gardés : ma conscience et ma gourmandise ouvrent les négociations.", "Des yétis ! J'ai trouvé plus mal coiffé que moi." } },
[1425] = { -- The Hinterlands
    rustre = { "{lieu}. De la montagne, des arbres, et ça grimpe. Mes mollets râlent.", "Des bêtes moitié hiboux, moitié je sais pas quoi. Qu'elles restent chez elles." },
    noble = { "Au Nid-de-l'Aigle, les Wildhammer dressent des griffons. Belle alliance que celle-là.", "{lieu}. Les hautes falaises dominent la mer ; on s'y sent humble à juste titre." },
    mysterious = { "{lieu}. Les trolls des forêts voient sans être vus. J'avance en hôte qu'on attendait.", "L'eau des cascades couvre tous les bruits. C'est là qu'il faudrait dire un secret." },
    jovial = { "{lieu}. Des cascades partout : je vais être obligé[|e] de crier mes meilleures remarques.", "J'emprunterais bien un griffon, mais mon courage préfère les escaliers." } },
[1426] = { -- Dun Morogh
    rustre = { "{lieu}. Neige et cailloux. Va falloir se couvrir les oreilles.", "Des troggs et des wendigos. Du voisinage qui frappe pas avant d'entrer." },
    noble = { "Les portes de Forgefer s'ouvrent dans la montagne. Quel labeur elles supposent.", "{lieu}. Nains et gnomes partagent ces neiges ; voilà un voisinage qui honore les deux." },
    mysterious = { "{lieu}. La neige garde les empreintes. Je préfère marcher dans celles des autres.", "Sous la montagne, on creuse depuis toujours. On n'y déterre pas que des choses endormies." },
    jovial = { "{lieu}. On brasse de la bière chez les nains : voilà de la géographie comme je l'aime.", "Des montagnes blanches ! Mes yeux sont ravis, tout le reste réclame un poêle." } },
[1427] = { -- Searing Gorge
    rustre = { "{lieu}. De la roche noire et du mâchefer. Ça cuit par en dessous.", "Les Sombrefer creusent là-dedans. Sûrement pas pour des patates." },
    noble = { "Les nains sombrefer fouillent ce sol brûlant. À quelle fin mettent-ils tant d'ardeur ?", "{lieu}. La chaleur y est telle qu'on salue quiconque y garde sa dignité." },
    mysterious = { "{lieu}. Des élémentaires de feu rôdent. La flamme aussi a ses humeurs.", "Des araignées dans la scorie : même ici, quelqu'un tisse et patiente." },
    jovial = { "{lieu}. Cette fournaise va me faire fondre la cervelle. Il n'y en avait déjà pas lourd.", "Des araignées, de la braise : je ne touche à rien, pour deux excellentes raisons." } },
[1428] = { -- Burning Steppes
    rustre = { "{lieu}. De la cendre jusqu'aux chevilles. Ma lessive est foutue.", "Des orcs et des dragons noirs. Pas un coin tranquille." },
    noble = { "Le mont Rochenoire domine tout. On ne saurait oublier ce qui s'y trame.", "{lieu}. La lave y coule à ciel ouvert ; que le courage ne me fasse pas défaut." },
    mysterious = { "{lieu}. La cendre retombe sur tout et sur tous. Elle ne choisit pas de camp.", "Des ailes noires tournent là-haut. On ne surveille ainsi que ce qu'on convoite." },
    jovial = { "{lieu}. De la lave, de la cendre : le ménage n'a visiblement pas été fait.", "Une montagne noire qui fume ! Il serait temps qu'elle lâche la pipe." } },
[1429] = { -- Elwynn Forest
    rustre = { "{lieu}. Des bois tranquilles, une bonne route. Trop beau, je me méfie.", "Des kobolds qui tiennent à leurs bougies. Qu'ils les gardent." },
    noble = { "Vignes et fermes bordent le chemin de Hurlevent. Puisse cette quiétude durer.", "{lieu}. Une auberge attend à Comté-de-l'Or, sur la route ; image de paix s'il en est." },
    mysterious = { "{lieu}. Les murlocs parlent au bord de l'eau. Nul ne jurerait qu'ils n'ont rien à dire.", "Une forêt si douce sait aussi cacher. On y regarde moins derrière les troncs." },
    jovial = { "{lieu}. Je vais étudier ces vignobles avec le plus grand sérieux.", "Il paraît qu'un murloc fait un bruit impayable. Je m'entraîne pour lui répondre." } },
[1430] = { -- Deadwind Pass
    rustre = { "{lieu}. Du gris, des arbres nus, des vautours. Ils me reluquent, les sales bêtes.", "Pas un bruit dans ce défilé. J'aime pas quand je m'entends marcher." },
    noble = { "La tour de Karazhan demeure close. Certains seuils méritent qu'on les respecte.", "{lieu}. Rien n'y verdit ; une telle désolation commande le recueillement." },
    mysterious = { "Une tour fermée n'est pas une tour vide. Je garderai cela pour moi.", "{lieu}. Le silence est si complet qu'on croirait que quelqu'un écoute." },
    jovial = { "{lieu}. J'ai chantonné pour me rassurer. L'écho m'a prié[|e] d'arrêter.", "Les vautours me suivent des yeux. Désolé[|e], les amis, je compte rester coriace." } },
[1431] = { -- Duskwood
    rustre = { "{lieu}. Il fait toujours nuit là-dedans. Je dormirai quand, moi ?", "Des araignées, des tombes, des arbres tordus. On a connu plus gai." },
    noble = { "Sombre-Comté garde ses lanternes allumées. J'admire ceux qui refusent de céder à la nuit.", "{lieu}. On y enterre beaucoup ; que les défunts y trouvent enfin la paix." },
    mysterious = { "Là où le jour ne vient jamais, les worgens n'ont pas à attendre pour sortir.", "{lieu}. Les branches se penchent comme pour lire par-dessus mon épaule." },
    jovial = { "{lieu}. Nuit perpétuelle : idéal, personne ne me verra trébucher.", "Des cimetières à chaque détour. J'ai choisi de siffler moins fort." } },
[1432] = { -- Loch Modan
    rustre = { "{lieu}. Un grand lac, des pins. Y a sûrement à pêcher.", "Ça creuse partout, et les troggs rappliquent. Fallait pas creuser." },
    noble = { "Le barrage retient les eaux du lac. Les nains bâtissent pour les siècles.", "{lieu}. Thelsamar tient bon entre lac et troggs ; les nains ont la constance chevillée au corps." },
    mysterious = { "{lieu}. L'eau retenue est patiente. Elle n'oublie pas la pente.", "Les fouilles exhument de vieilles choses. On ne demande guère leur avis." },
    jovial = { "{lieu}. Un barrage ! Pourvu que personne ne me demande de boucher une fuite.", "Des nains avec des pelles partout. Je ne reste pas en place, on finirait par m'enterrer." } },
[1433] = { -- Redridge Mountains
    rustre = { "{lieu}. Des collines rouges autour d'un lac. Et un sacré long pont.", "Des gnolls et des orcs dans les hauteurs. Je garde la main sur mes affaires." },
    noble = { "Comté-du-Lac se tient au bord de l'eau, entouré de périls. Voilà du courage.", "{lieu}. Un long pont unit les rives ; bâtir un passage est toujours un bienfait." },
    mysterious = { "{lieu}. Le lac reflète les collines, et peut-être ce qui s'y cache.", "Des orcs, des gnolls. Ces collines attisent bien des envies." },
    jovial = { "{lieu}. Ce pont est si long que j'aurai oublié pourquoi je le traverse.", "Des gnolls qui ricanent : enfin un public pour mes plaisanteries." } },
[1434] = { -- Stranglethorn Vale
    rustre = { "{lieu}. De la jungle, de la moiteur. Tout colle, ici.", "Des tigres, des panthères. Je fais pas la sieste par terre." },
    noble = { "Des ruines anciennes dorment sous les feuillages. Les trolls furent de grands bâtisseurs.", "{lieu}. Baie-du-Butin est loin au sud ; on y dit la loi fort accommodante." },
    mysterious = { "{lieu}. La jungle a des rayures qui bougent, et des ombres qui ronronnent.", "Les pirates enterrent, les lianes recouvrent. Entre les deux, tout se perd." },
    jovial = { "{lieu}. Des pirates au bout du chemin ! J'ai préparé mon plus beau « yo-ho ».", "Il fait si humide que je crois bien avoir des champignons sous les bras." } },
[1435] = { -- Swamp of Sorrows
    rustre = { "{lieu}. De l'eau grise partout. Pas moyen de rester au sec.", "Des crocilisques. Tout ce qui ressemble à une bûche, je marche pas dessus." },
    noble = { "Des draeneï exilés vivent en ce marais. Qu'il doit être dur de n'avoir plus de foyer.", "{lieu}. Un temple englouti y repose ; certaines dévotions finissent mal." },
    mysterious = { "Des dragons verts vivent près des eaux. Rêvent-ils de ceux qui passent ?", "{lieu}. Ce qui sombre ici ne disparaît pas. Cela attend sous la surface." },
    jovial = { "{lieu}. Un nom pareil, ça promet. J'ai apporté ma bonne humeur ; il en faudra.", "Un temple sous l'eau ! Les fidèles devaient être d'excellents nageurs." } },
[1436] = { -- Westfall
    rustre = { "{lieu}. Du blé jaune, des fermes vides. Y a personne pour moissonner.", "La Confrérie défias traîne par là. Je regarde derrière les meules." },
    noble = { "Tant de fermes abandonnées : il a fallu bien des malheurs pour qu'on quitte ces champs.", "{lieu}. Un phare veille sur la mer ; il est beau de garder un feu pour des inconnus." },
    mysterious = { "{lieu}. Les moissonneuses avancent seules. Personne ne leur a dit d'arrêter.", "Des voleurs dans un pays de granges vides. Que reste-t-il donc à prendre ?" },
    jovial = { "{lieu}. Des engins à moissonner devenus fous : voilà pourquoi je n'aide jamais aux champs.", "Un phare au bord des champs de blé : au moins, les épis ne feront pas naufrage." } },
[1437] = { -- Wetlands
    rustre = { "{lieu}. De la vase jusqu'au mollet. Chaque pas, faut le négocier.", "Des raptors, des murlocs. Ça grouille, ce coin." },
    noble = { "Des épaves gisent sur ces rivages. Paix à leurs équipages.", "{lieu}. Le Port de Menethil tient tête à la mer comme au marais. Belle endurance." },
    mysterious = { "{lieu}. Les Sombrefer ont à faire dans ces marais. Rien de bon, d'ordinaire.", "Sous la mousse, un crocilisque est très patient. Je tâche de l'être davantage." },
    jovial = { "{lieu}. Mes pieds font « floc ». J'ai désormais ma propre musique.", "Tant d'épaves ! Je prendrai le prochain bateau avec une confiance toute relative." } },
[1438] = { -- Teldrassil
    rustre = { "{lieu}. Un arbre grand comme un pays. Faut pas se pencher au bord.", "Des chouettes et des araignées. Y en a trop des deux à mon goût." },
    noble = { "Des lampes brillent parmi les bois violets. Quelle grâce.", "{lieu}. Darnassus s'élève sur cet arbre immense ; quelle noble demeure." },
    mysterious = { "{lieu}. On marche sur une branche en croyant fouler le sol. Sur quoi d'autre se trompe-t-on ?", "Les chouettes tournent la tête fort loin. Elles auront tout vu." },
    jovial = { "{lieu}. Un arbre pareil ! Le premier écureuil venu doit se prendre pour un roi.", "Des feuillages violets : quelqu'un s'est amusé avec la teinture, et j'approuve." } },
[1439] = { -- Darkshore
    rustre = { "{lieu}. Une grève grise, longue comme un jour sans pain.", "Des bestioles de mer échouées, grosses comme des maisons. Ça doit puer." },
    noble = { "Des épaves et des ruines bordent ce rivage. Tout y parle de ce qui fut.", "{lieu}. Auberdine s'accroche à ce long rivage ; j'admire qui demeure parmi tant de brume." },
    mysterious = { "{lieu}. La mer rend des monstres. On se demande ce qu'elle garde.", "Dans la brume, les grands arbres ont l'air de sentinelles sans relève." },
    jovial = { "{lieu}. La plage ! J'avais imaginé plus de soleil et moins de carcasses.", "Des arbres immenses, et moi [tout petit|toute petite] dessous à chercher des coquillages." } },
[1440] = { -- Ashenvale
    rustre = { "{lieu}. Des haches d'un côté, des elfes de l'autre. Moi, au milieu, je baisse la tête.", "Des furbolgs dans les bois. Des ours qui causent, manquait plus que ça." },
    noble = { "Cette forêt violette est fort ancienne. La hache devrait trembler d'y toucher.", "{lieu}. Des lacs paisibles au cœur d'une querelle ; la beauté n'arrête pas les armes." },
    mysterious = { "{lieu}. Des satyres rôdent sous ces arbres. Je n'écouterai que d'une oreille.", "Les vieux arbres se souviennent de chaque entaille. Je passe les mains vides." },
    jovial = { "{lieu}. Des lacs ravissants, des haches et des furbolgs : je pique-niquerai plus tard.", "Si un satyre me propose un marché, je répondrai que je ne lis rien sans mes lunettes." } },
[1441] = { -- Thousand Needles
    rustre = { "{lieu}. Des piliers de pierre et des ascenseurs. J'aime pas quand ça grince.", "Des centaures et des harpies. En haut comme en bas, on a de la visite." },
    noble = { "Ces aiguilles de pierre rappellent à chacun sa petite taille.", "{lieu}. Sur les salines, gnomes et gobelins rivalisent de vitesse : étrange passion." },
    mysterious = { "{lieu}. Le vent passe entre les colonnes et siffle des choses presque nettes.", "Au sommet d'un pilier, personne ne vient sans raison. J'en cherche une." },
    jovial = { "{lieu}. Un ascenseur en bois et en corde : je récite toutes mes prières d'avance.", "Aux courses des salines, je parie sur le bolide qui explose en dernier." } },
[1442] = { -- Stonetalon Mountains
    rustre = { "{lieu}. Les gobelins rasent tout. Des souches et du boucan, voilà le travail.", "Des wyvernes là-haut. Je lève le nez avant de m'arrêter." },
    noble = { "On a livré la forêt aux machines. Le profit a la vue bien courte.", "{lieu}. Une vallée y porte la trace du feu ; puisse-t-elle reverdir." },
    mysterious = { "{lieu}. Les harpies crient sur les hauteurs. Quelque chose, parfois, leur répond.", "Entre les pins qui restent et les souches, la montagne tient ses comptes." },
    jovial = { "{lieu}. Falaises et précipices : je vais admirer la vue d'assez loin du bord.", "Si une machine gobeline tousse, je serai loin avant la fin de la quinte." } },
[1443] = { -- Desolace
    rustre = { "{lieu}. Gris, mort, rien à gratter. Le nom ment pas.", "Les centaures se tapent dessus entre clans. Qu'ils m'oublient." },
    noble = { "Les kodos viennent mourir en ce lieu. Il convient d'y marcher en silence.", "{lieu}. Une mince côte y borde les terres mortes, comme un reste d'espoir." },
    mysterious = { "{lieu}. Un cimetière de géants. Les os dessinent peut-être une phrase.", "Les démons aiment les terres que personne ne réclame. Je me demande qui les appela." },
    jovial = { "{lieu}. Du gris jusqu'à l'horizon : mon moral a demandé à attendre dehors.", "Des clans en guerre, des démons, de la poussière : je reprendrai volontiers la route." } },
[1444] = { -- Feralas
    rustre = { "{lieu}. Des arbres énormes et de la flotte qui tombe des rochers.", "Des ogres à Hache-tripes. Le nom me suffit." },
    noble = { "Des ruines elfiques se cachent sous les géants de la forêt. Quelle grandeur perdue.", "{lieu}. La forêt y est si haute que l'orgueil n'y trouve pas sa place." },
    mysterious = { "Des fées sauvages dans les bois. Je surveillerai mes petites affaires.", "{lieu}. Derrière chaque rideau d'eau, quelque chose a pu choisir de demeurer." },
    jovial = { "{lieu}. Des cascades ! La toilette attendra que je sois sûr[|e] d'être seul[|e].", "Pour les ogres du voisinage, j'ai mis au point une imitation du rocher." } },
[1445] = { -- Dustwallow Marsh
    rustre = { "{lieu}. Un marais noir. Ça colle, ça pique, ça pue.", "Des dragons noirs vers le sud. Moi, je vais pas vers le sud." },
    noble = { "Les tours de Theramore se dressent face à la mer. On devine leur veille obstinée.", "{lieu}. Les eaux sombres n'invitent guère ; chaque pas s'y médite." },
    mysterious = { "{lieu}. Des toiles entre les troncs. Elles ne retiennent pas que les mouches.", "Ce qui flotte sans bouger dans ce marais réfléchit à quelque chose." },
    jovial = { "{lieu}. Des araignées, des crocilisques : le comité d'accueil a des dents.", "Je cherche un coin sec pour m'asseoir. Je sens que la recherche sera longue." } },
[1446] = { -- Tanaris
    rustre = { "{lieu}. Du sable et de la chaleur. Ma gourde suffira pas.", "Des pirates sur la côte. Je me tiens loin des rafiots." },
    noble = { "À Gadgetzan, les gobelins tiennent commerce en plein désert. L'audace ne leur manque pas.", "{lieu}. Les dunes recouvrent des ruines ; le sable a raison de toute gloire." },
    mysterious = { "{lieu}. Des trolls rôdent près de vieilles pierres. Gardiens, ou simples voisins ?", "Les dunes changent de place. Les secrets, dessous, restent où ils sont." },
    jovial = { "{lieu}. Tant de sable ! J'en retrouverai dans mes poches jusqu'à la fin de mes jours.", "Des scorpides ? Je secouerai mes affaires avant d'y fourrer la main." } },
[1447] = { -- Azshara
    rustre = { "{lieu}. Des couleurs d'automne et des à-pics. Joli, et pas un chat.", "Des nagas sur la grève. Je me baigne pas." },
    noble = { "Les ruines des elfes couronnent ces falaises. La splendeur survit mal à l'orgueil.", "{lieu}. Ces terres sont presque désertes ; la solitude y rend grave." },
    mysterious = { "Un dragon bleu, murmure-t-on. Ceux-là gardent ce que d'autres ont égaré.", "{lieu}. Les feuilles rousses tombent sans témoin. Presque sans témoin." },
    jovial = { "{lieu}. Personne ! Je peux faire un discours aux falaises, elles ne partiront pas.", "Des feuillages dorés, la mer au pied : je me sens poète, pardonnez d'avance." } },
[1448] = { -- Felwood
    rustre = { "{lieu}. De l'eau verte. Je remplis pas ma gourde ici.", "Des bêtes malades qui rôdent. Je laisse rien traîner, moi compris[|e]." },
    noble = { "Une forêt corrompue est un deuil. Puissent des mains savantes la guérir.", "{lieu}. Les satyres s'y plaisent ; que ma volonté ne plie jamais devant eux." },
    mysterious = { "{lieu}. Les limons avancent lentement. Ce qui les nourrit avance aussi.", "Même les furbolgs n'y ont plus le regard clair. Quelque chose parle sous les racines." },
    jovial = { "{lieu}. De l'eau verte qui fait des bulles. Je n'ai soudain plus soif.", "De la gelée qui se promène ! Je ne tremperai pas mon pain dedans." } },
[1449] = { -- Un'Goro Crater
    rustre = { "{lieu}. Des lézards gros comme des charrettes. Je marche pas devant.", "Des fosses de goudron. Si je m'y enfonce, j'y reste." },
    noble = { "Un volcan fume au cœur de ce cratère. La création semble ici inachevée.", "{lieu}. Des cristaux y poussent ; les savants auraient de quoi s'émerveiller." },
    mysterious = { "{lieu}. Ici, le temps a oublié de passer. Ou quelqu'un l'en a empêché.", "Des insectes plus grands que des chiens. Qui a fixé les mesures, au juste ?" },
    jovial = { "{lieu}. Au pays des dinosaures, je suis officiellement de la taille d'un casse-croûte.", "Un cratère, un volcan : j'ai choisi la promenade la plus reposante du monde." } },
[1450] = { -- Moonglade
    rustre = { "{lieu}. On a pas le droit de se battre. Bon. Je me tiens.", "Des druides autour d'un lac. Causent doucement, ces gens-là." },
    noble = { "En cette clairière, les armes se taisent. Que n'en est-il ainsi partout !", "{lieu}. Havrenuit abrite la sagesse des druides ; j'y parlerai à voix basse." },
    mysterious = { "{lieu}. Une paix si parfaite suppose un gardien fort attentif.", "Le lac ne se ride pas pour si peu. Les dormeurs en savent plus que les éveillés." },
    jovial = { "{lieu}. Interdit de se battre : ma spécialité, la fuite, ne servira donc à rien.", "Tant de calme ! J'ai peur d'éternuer et de provoquer un incident." } },
[1451] = { -- Silithus
    rustre = { "{lieu}. Du sable et des bestioles à pattes. Beaucoup trop de pattes.", "Des ruches grosses comme des collines. Là, je tape pas dedans." },
    noble = { "Le mur d'Ahn'Qiraj barre ce désert. On ne bâtit pas si haut sans grande crainte.", "{lieu}. Le Marteau du crépuscule y a ses fidèles ; triste usage de la foi." },
    mysterious = { "{lieu}. Sous le sable, ça bourdonne. Ou bien ça parle.", "Ceux qui attendent la fin du monde choisissent bien leur désert." },
    jovial = { "{lieu}. Avec des insectes pareils, pas question d'ouvrir mon pot de confiture.", "Du vent, du sable, des cultistes : je ne conseillerai le séjour à personne." } },
[1452] = { -- Winterspring
    rustre = { "{lieu}. De la neige à n'en plus finir. Je vais plus sentir mes doigts.", "Des sabres-de-givre. Gros chats, grosses dents." },
    noble = { "Des sources chaudes fument parmi les glaces. La nature a ses miséricordes.", "{lieu}. Tant de blancheur impose le silence ; le monde y paraît neuf." },
    mysterious = { "{lieu}. Des dragons bleus, dit la rumeur. La neige efface fort bien les grandes traces.", "Les chouettards regardent fixement. Ils comptent, je crois." },
    jovial = { "{lieu}. Une source chaude ! Il ne reste qu'à trouver le courage de me dévêtir.", "Mes dents claquent si bien que je pourrais accompagner un orchestre." } },
[2482] = {
    rustre = { "{lieu}. Tout en haut, l'Arbre-Monde. Rien que d'y penser, j'ai mal au cou.", "Les restes d'Archimonde sont sur cette montagne. Un gros morceau, et bien mort, j'espère.", "{lieu}. Des camps en ruine, restes de la grande guerre. Y en a qui sont pas repartis.", "Y a des furbolgs, et pas tous aimables. Les Mort-bois, je leur laisse leur bois.", "{lieu}. Des harpies nichent par ici. Je surveille ce qui me passe au-dessus du crâne." },
    noble = { "{lieu}. Le Sanctuaire d’Aviana veille sur ces pentes ; je m'y tiendrai avec retenue.", "Les elfes de la nuit tiennent cette montagne pour sacrée. J'y marche en hôte.", "{lieu}. Les Contreforts Souillés rappellent que la paix se paie longtemps après la guerre.", "On dit que certains furbolgs sont amis des druides. Voilà une alliance que j'honore.", "{lieu}. De grands cerfs et des hippogryphes vivent sur ces pentes. La majesté n'a pas besoin de couronne." },
    mysterious = { "{lieu}. Sous les racines de l'Arbre-Monde dort une eau très ancienne. On ne la réveille pas.", "À Dae’gun, des feux brûlent encore parmi les démons. Qui donc les nourrit ?", "{lieu}. Les feux follets vont leur chemin. Ils se souviennent sans doute pour deux.", "Les chouettes de la montagne ont tout vu. Elles gardent leur avis pour la nuit.", "Un ermite vit sur ces hauteurs. On ne se retire pas si loin sans avoir de quoi se taire." },
    jovial = { "{lieu}. Un arbre au sommet du monde : je plains la personne qui ramasse les feuilles.", "Des chimères ! Deux têtes chacune, et pas une pour me dire bonjour poliment.", "{lieu}. Sylvancienne : voilà un nom qui promet un banc et un bol de quelque chose.", "Des harpies ! On m'avait promis une montagne sacrée, pas une volière mal élevée.", "Des démons et de grands bûchers à Dae’gun. Ce n'est pas là que je ferai griller mon dîner." },
},
[2652] = {
    rustre = { "{lieu}. Du vieux bâti d'elfes. Ça tient encore, mais je m'appuie pas.", "Des fleurs qui attaquent, aux Jardins Lugubres. On aura tout vu. Je cueille rien.", "{lieu}. Magram contre Gelkis : des centaures qui se tapent dessus. Pas mes oignons.", "Une vallée pleine d'os où les morts se relèvent. Couché, c'était très bien.", "Des hurans à la Retraite des Dos-hirsute, et ça se chamaille. Je les laisse à leurs groins." },
    noble = { "{lieu}. Un temple des anciens elfes, entre deux grands pylônes de cristal. Je m'incline.", "Des gardiens façonnés jadis veillent toujours. Quelle fidélité, quand les maîtres ont passé.", "{lieu}. Les clans Magram et Gelkis s'y déchirent ; triste chose qu'un peuple divisé.", "{lieu}. On dit que des esprits demeurent en ce pays. Puissent-ils un jour trouver le repos.", "Les failles de mana y sont instables. Le savoir des anciens réclamait plus de mesure." },
    mysterious = { "{lieu}. Les gardiens montent toujours la garde. Personne ne leur a dit d'arrêter, ou de quoi.", "Des failles de mana, qui ne tiennent pas en place. Quelque chose fuit, ou cherche à entrer.", "{lieu}. Dans la Vallée des Ossements, les morts se relèvent. Une affaire à finir, peut-être.", "{lieu}. Deux pylônes de cristal encadrent le temple. On n'enferme pas une telle force pour rien.", "Les Jardins Lugubres portent bien leur nom. Les fleurs, là-bas, ont de l'appétit." },
    jovial = { "{lieu}. Des fleurs qui mordent : pour le bouquet galant, j'irai voir ailleurs.", "Des squelettes qui se relèvent ! Moi qui ai tant de mal à sortir du lit, je suis vexé[|e].", "{lieu}. Deux cristaux géants devant un temple : les anciens elfes n'aimaient pas lire à la bougie.", "Des centaures fâchés entre eux. Deux fois plus de sabots à éviter, quelle aubaine.", "Les hurans se querellent à la Retraite des Dos-hirsute. Drôle de façon de prendre sa retraite." },
},
[2521] = {
    rustre = { "{lieu}. Des vignes, là-haut. Au moins, on sait boire dans le coin.", "Des bateaux qui volent, aux quais de Valanaar. Moi, je préfère quand ça flotte.", "{lieu}. Les pierres dressées chantent avec le vent. Tant qu'elles braillent pas.", "Des hippogryphes dans les hautes terres. Ça a un bec et des serres, je garde mes distances.", "{lieu}. Il y a des bandits, même à cette hauteur. Ma bourse reste où elle est." },
    noble = { "{lieu}. Les Flèches Rohashi se tiennent en plein ciel. Je les contemple avec déférence.", "Valanaar, la cité des Éolides, et ses quais d'où partent des navires volants. Quel prodige.", "{lieu}. L'Ordre suprême et les Sculpte-vents ne s'entendent guère. Je pèserai mes mots.", "Les vergers des Plaines Aérelles disent le soin des mains qui les tiennent.", "{lieu}. On dit que les Al’Aketh vénèrent la tempête dans les ruines de Falaath. La ferveur peut égarer." },
    mysterious = { "{lieu}. Les pierres du vent chantent. Reste à savoir pour qui.", "La Forêt de Trombenoire a ses criailleuses. Et, dit-on, des creux où s'engouffre le vent.", "{lieu}. Sous les ruines de Falaath, des fidèles espèrent l'orage. Curieux vœu.", "Des flèches suspendues en l'air. Ce qui les retient n'a pas l'air pressé de lâcher.", "Deux camps d'Éolides se regardent de travers. Le même vent, et pas le même avis." },
    jovial = { "{lieu}. Des vignobles ! Voilà une altitude qui me convient parfaitement.", "Des pommiers à perte de verger. Si l'on me cherche, je serai sous les branches.", "{lieu}. Des cailloux qui chantent : enfin un public qui ne pourra pas se sauver.", "Des navires qui volent ! Et moi qui avais déjà le mal de mer sur l'eau.", "Au Bosquet de Thendal, on me promet des mouches. Je vais surveiller mon goûter de près." },
},
[2548] = {
    rustre = { "{lieu}. Du plat et des rivières. Je vais finir avec les pieds trempés.", "Fort-Lointain d'un côté, Rog’mar de l'autre. Ces deux-là se lâchent pas des yeux.", "{lieu}. Des ogres à Bolder’ok, avec une arène. Qu'ils cognent entre eux.", "Des crocilisques et des murlocs. Avant de tremper quoi que ce soit, je regarde.", "{lieu}. Des gnolls dans les Collines Hirsutes. Ça ricane, ça chaparde, je connais le genre." },
    noble = { "{lieu}. Deux places fortes s'y font face. Puisse la prudence l'emporter sur l'orgueil.", "Les fermes de Ruissepré nourrissent ces plaines. Ce labeur mérite qu'on le protège.", "{lieu}. On murmure que le Marteau du crépuscule se terre sous Clairsoleil. Je resterai sur mes gardes.", "Des pirates tiennent leur place parmi les dangers du Rivage d’Estevent. La mer n'absout personne.", "Des lions vont par ces grandes étendues. Leur port impose le respect, et la distance." },
    mysterious = { "{lieu}. Les rivières vont toutes à la mer. Ce qu'elles emportent, c'est une autre affaire.", "Clairsoleil : un nom bien lumineux, pour un lieu dont les grottes abritent un culte.", "{lieu}. À Poudremèche, tout s'achète. Même le silence, j'imagine, au bon tarif.", "Les bûcherons de Turner abattent des arbres. Un jour, on verra ce que le bois cachait.", "{lieu}. Les coyotes rôdent sur la plaine. Ils savent où finissent les imprudents." },
    jovial = { "{lieu}. Une arène chez les ogres ! J'applaudirai de très, très loin.", "Des hauts-trotteurs : tout en pattes et en croupion. Je me garde de juger, par solidarité.", "{lieu}. Un port plein de poudre et de marchands. Je retiens : ni pipe, ni bonne affaire.", "Des murlocs et des pirates sur la même côte ! Le bain de pieds attendra.", "Du terrain plat à n'en plus finir : mes genoux envoient leurs remerciements." },
},
capital = {
    [1453] = { -- Stormwind
        rustre = { "{lieu}. De la pierre blanche partout. J'ose pas m'y adosser." }, noble = { "La cité fut relevée pierre après pierre. Sa cathédrale dit assez qu'on espère encore." },
        mysterious = { "{lieu}. Les canaux reflètent la ville, en un peu moins sage." }, jovial = { "Le quartier commerçant m'a repéré[|e]. Adieu, mes économies !" } },
    [1455] = { -- Ironforge
        rustre = { "Les marteaux cognent jour et nuit. Au moins, ça bosse." }, noble = { "{lieu}. Tailler une cité au cœur d'une montagne : quelle patience admirable." },
        mysterious = { "{lieu}. La lave éclaire les salles. Elle n'éclaire pas tous les recoins." }, jovial = { "Des salles en rond ! Je vais tourner longtemps en croyant avancer." } },
    [1457] = { -- Darnassus
        rustre = { "{lieu}. C'est calme à en chuchoter. J'ose plus renifler." }, noble = { "Le temple se mire dans l'eau tranquille. Mon âme s'y apaise." },
        mysterious = { "{lieu}. Les ponts mènent d'un silence à un autre." }, jovial = { "Tant de sérénité, et moi qui fais grincer les ponts !" } },
    [1454] = { -- Orgrimmar
        rustre = { "{lieu}. Du cuir, de la fumée, des tambours. Ça, ça me cause." }, noble = { "La ville épouse le canyon rouge. On y respecte la force ; j'espère aussi l'honneur." },
        mysterious = { "{lieu}. Les tambours couvrent les conversations. Fort utile." }, jovial = { "Des pointes partout ! Je ne m'appuierai sur rien, merci." } },
    [1456] = { -- Thunder Bluff
        rustre = { "{lieu}. Des ponts de corde, et tout ça perché. Je regarde pas en bas." }, noble = { "Les totems dominent les hauts plateaux. Ce peuple bâtit près du ciel avec sagesse." },
        mysterious = { "{lieu}. Le vent porte tout ce qu'on dit. Je dis donc peu." }, jovial = { "Un ascenseur, puis un pont qui balance : mes genoux hésitent." } },
    [1458] = { -- Undercity
        rustre = { "De la vase verte dans les canaux. Je trempe pas les doigts." }, noble = { "{lieu}. Sous les ruines de Lordaeron, les Réprouvés ont rebâti une cité : quelle ténacité." },
        mysterious = { "{lieu}. Les apothicaires mélangent, et ne disent pas tout." }, jovial = { "Les gardes sont recousus. Beau travail d'aiguille, dirai-je très bas." } } },
home = {
    [1453] = {
        rustre = { "La cathédrale sonne, la bière est pas loin. Chez nous, on sait vivre." }, noble = { "{lieu}. Les miens ont rebâti ces murs ; je leur dois de ne pas faillir." },
        mysterious = { "{lieu}. Je connais les miens : ils bavardent au bord des canaux, je passe." }, jovial = { "Le parc, les canaux, les miens ! Je fais ma plus belle tête d'enfant sage." } },
    [1455] = {
        rustre = { "Des nains, des gnomes, la grande forge. Là, on me comprend." }, noble = { "{lieu}. La grande forge bat comme le cœur des nôtres." },
        mysterious = { "{lieu}. La montagne garde bien les secrets de famille." }, jovial = { "Des plafonds hauts et des gens à ma taille : que demander de mieux !" } },
    [1457] = {
        rustre = { "Les arbres, l'eau qui bouge pas. Chez nous, on fiche la paix aux gens." }, noble = { "{lieu}. Parmi les miens, sous les arbres, chaque chose reprend sa juste mesure." },
        mysterious = { "{lieu}. Les miens se taisent fort bien. Nous avons de longues conversations." }, jovial = { "Parmi les miens ! Je promets de rester solennel[|le] au moins jusqu'au premier pont." } },
    [1454] = {
        rustre = { "Les tambours, la fumée, les miens. Rien à redire." }, noble = { "{lieu}. Les miens ont élevé ces palissades à force de bras ; j'en porte la fierté." },
        mysterious = { "{lieu}. Chez nous, les tambours disent ce que les bouches taisent." }, jovial = { "L'arène, le cuir, les copains : chez les miens, même les câlins font mal !" } },
    [1456] = {
        rustre = { "Les totems, le grand vent. Ici, mes sabots savent où aller." }, noble = { "{lieu}. Sur ces mesas, mon peuple se tient droit et ne plie devant aucun vent." },
        mysterious = { "{lieu}. Les totems des miens ont bonne mémoire. Je les salue." }, jovial = { "Chez les miens ! Personne ne s'étonne quand je prends toute la largeur du pont." } },
    [1458] = {
        rustre = { "La vase verte, les caves. C'est moche, mais c'est chez nous." }, noble = { "{lieu}. Nous n'avons que ce refuge ; il mérite d'être défendu." },
        mysterious = { "{lieu}. Entre morts, on n'a nul besoin de faire bonne figure." }, jovial = { "Chez les miens ! Ici, avoir mauvaise mine est un signe de bon goût." } } },
enemy = {
    [1453] = {
        rustre = { "Leur cathédrale se voit de partout. Moi, je rase les murs." }, noble = { "{lieu}. Ils ont rebâti leur ville ; je ne puis mépriser un tel courage." },
        mysterious = { "{lieu}. Leurs canaux passent sous bien des fenêtres. J'écoute." }, jovial = { "{lieu}. De la pierre blanche, et moi au milieu : pour la discrétion, c'est réussi." } },
    [1455] = {
        rustre = { "{lieu}. Chez les nains, sous leur montagne. Si ça tourne mal, la sortie est loin." }, noble = { "Leur grande forge inspire le respect, quoi qu'il m'en coûte de l'avouer." },
        mysterious = { "{lieu}. Le fracas des marteaux couvre mon pas. Aimable à eux." }, jovial = { "Me voilà chez les nains ! Je bombe le torse et je prends l'air d'un tonneau." } },
    [1457] = {
        rustre = { "{lieu}. Leur ville est si calme que mes pas font scandale." }, noble = { "Leur temple est beau. Il faudra m'en souvenir quand viendra la colère." },
        mysterious = { "{lieu}. Ils se croient à l'abri au bord de leurs eaux immobiles." }, jovial = { "Des elfes partout, et moi qui tente de marcher avec grâce. Quel spectacle." } },
    [1454] = {
        rustre = { "{lieu}. Chez eux. Des pointes et des tambours, je file doux." }, noble = { "Cette cité rouge n'est point le repaire qu'on m'avait peint ; des familles y vivent." },
        mysterious = { "{lieu}. Leur arène amuse la foule. Une foule distraite, c'est précieux." }, jovial = { "{lieu}. Moi chez les orcs, l'air naturel : personne n'y croira." } },
    [1456] = {
        rustre = { "{lieu}. Me voilà perché[|e] chez eux, sur des cordes. Si on me pousse, c'est long." }, noble = { "Leurs hauts plateaux respirent la paix. L'ennemi a donc aussi ce visage." },
        mysterious = { "{lieu}. Du haut de leurs mesas, ils voient loin. Pas forcément de près." }, jovial = { "Moi chez les taurens ! Je lève tant la tête que j'en oublie d'avoir peur." } },
    [1458] = {
        rustre = { "{lieu}. Leur trou à eux. Ça dégouline, je touche à rien." }, noble = { "Sous Lordaeron vivent des morts qui ont gardé leur volonté. J'en demeure troublé[|e]." },
        mysterious = { "{lieu}. Leurs ascenseurs descendent bien bas. Leurs intentions aussi, peut-être." }, jovial = { "{lieu}. Je retiens mon souffle pour avoir l'air d'ici. Ça ne tiendra pas." } } },
}

FRP.addLanguage("fr", { places = places })

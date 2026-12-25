local _, FRP = ...

-- French: drafts of the journal that belong to a place (Drafts.lua): by map id for the regions, then the capitals of one's own
-- side, of one's own people and of the other side. They may tell the land, never what one does there. {place}: see Journal.lua.
local places = {
[1411] = { -- Durotar
    rough = { "{place}. De la roche rouge et de la poussière. Je vais en avoir plein les dents.", "Des scorpides et des sangliers. Faudra regarder où je pose le derrière." },
    noble = { "{place}. Cette terre aride nourrit Orgrimmar. Il faut de l'obstination pour y vivre.", "La mer borde l'orient de ce pays sec. Tant d'eau, et si peu à boire." },
    mysterious = { "La pierre nue fait mine de ne rien cacher. C'est ce qui me rend méfiant[|e].", "{place}. Sous la poussière rouge, je devine des pas plus anciens que les miens." },
    jovial = { "{place}. Tout est rouge et tout se ressemble. Mon sens de l'orientation va adorer.", "On m'a parlé des sangliers du coin. Je leur cède volontiers la priorité." } },
[1412] = { -- Mulgore
    rough = { "{place}. De l'herbe, de la place. On respire, je vais pas me plaindre.", "Les kodos, c'est large comme des granges. Je leur laisse le passage." },
    noble = { "{place}. De hauts plateaux, tant d'herbe sous le ciel : j'y marcherai avec respect.", "D'où que l'on regarde, Thunder Bluff se dresse. Quelle noble vigie." },
    mysterious = { "Les mesas se tiennent droites comme des anciens en conseil. De quoi parlent-elles ?", "{place}. L'herbe haute se referme derrière qui passe. Commode, pour qui ne veut pas laisser de traces." },
    jovial = { "Les trotteurs des plaines courent sans but apparent : je me sens en famille.", "{place}. Tant d'herbe, et pas un banc. Je ferai la sieste debout." } },
[1413] = { -- The Barrens
    rough = { "{place}. Une route, de l'herbe jaune, et ça n'en finit pas.", "Y a des lions par ici. Je dors que d'un œil." },
    noble = { "Une seule longue route traverse cette savane. Il faut de la patience pour la suivre jusqu'au bout.", "{place}. Les oasis y sont rares et précieuses ; on ne devrait jamais les souiller." },
    mysterious = { "La Croisée porte bien son nom. Chacun y passe, et nul ne dit d'où il vient.", "{place}. Les hurans vivent hérissés de défenses. On ne se hérisse pas ainsi sans raison." },
    jovial = { "{place}. Avec le cou d'une girafe, je verrais enfin où mène cette route.", "Des girafes, des raptors, des lions : la savane a invité tout le monde, sauf l'ombre." } },
[1416] = { -- Alterac Mountains
    rough = { "{place}. De la neige et des à-pics. Un faux pas et c'est réglé.", "Des ogres et les gars du Syndicat. Belle brochette, je serre ma bourse." },
    noble = { "Un royaume fut ici, et il n'en reste que des ruines. Je songe à ce qui le perdit.", "{place}. La neige et l'à-pic ne pardonnent rien, ni aux rois ni aux autres." },
    mysterious = { "Le dôme violet de Dalaran luit tout près. Il protège quelque chose, ou le retient.", "{place}. Les rois passent, les falaises demeurent et ne racontent rien." },
    jovial = { "{place}. De la neige à perte de vue : j'ai très envie d'admirer tout ça depuis une cheminée.", "J'ai toujours su que je finirais dans un palais. J'aurais dû préciser : avec un toit." } },
[1417] = { -- Arathi Highlands
    rough = { "{place}. Des collines vertes et du vent. Ça vous siffle dans les oreilles.", "Stromgarde, y reste que des murs cassés. Personne pour me demander l'octroi, au moins." },
    noble = { "Des cercles de pierres dressées se tiennent sur ces collines. J'ignore qui les leva.", "{place}. L'un des deux ponts de Thandol est rompu ; l'autre porte seul la charge des deux." },
    mysterious = { "{place}. Les pierres sont rangées en rond. On ne range que ce qui doit servir.", "Des trolls hantent ces hauteurs. Nul ne sait depuis quand ils guettent." },
    jovial = { "{place}. Des raptors dans les prés : voilà des poules qui ont mal tourné.", "Deux ponts côte à côte, et l'un s'arrête au milieu ! Quelqu'un a oublié de finir, ou de commencer à réparer." } },
[1418] = { -- Badlands
    rough = { "{place}. Des cailloux rouges, des os, pas une cheminée. Charmant.", "Des coyotes dans tous les coins. Ma gamelle reste fermée." },
    noble = { "Uldaman garde en ces canyons la mémoire d'un âge oublié.", "{place}. Presque aucun toit : qui s'y égare ne doit compter que sur soi." },
    mysterious = { "Les ossements jonchent la poussière. La terre rend tout, à la longue, sauf les raisons.", "{place}. De jeunes dragons rôdent. Mais où sont donc leurs mères ?" },
    jovial = { "{place}. Une auberge ? Je vois surtout un canyon. Il est spacieux.", "Les dragonnets sont adorables, surtout quand ils sont loin de mes fesses." } },
[1419] = { -- Blasted Lands
    rough = { "{place}. Que du rouge et des trous. La terre a pris une sacrée raclée.", "Des démons dans le coin. J'aime autant pas vérifier." },
    noble = { "La Porte des ténèbres se dresse en ce désert. Tant de malheurs ont franchi ce seuil.", "{place}. Rempart-du-Néant monte la garde ; que sa vigilance ne faiblisse jamais." },
    mysterious = { "{place}. Les cratères sont des réponses. Reste à savoir à quelle question.", "Certaines portes restent ouvertes, même quand on leur tourne le dos." },
    jovial = { "{place}. Sol crevé, poussière rouge : le guide des promenades s'est moqué de moi.", "Une porte au milieu de nulle part ! Je ne frapperai pas, on pourrait répondre." } },
[1420] = { -- Tirisfal Glades
    rough = { "{place}. Du bois lugubre, une lumière verte. Rien qui donne envie de traîner.", "Des fermes à moitié tombées partout. Les toits ont lâché depuis un bail." },
    noble = { "Des toits tiennent encore dans ces clairières. Jusque dans la mort, on cherche un foyer.", "{place}. La Croisade écarlate y brandit sa foi ; le zèle sans pitié m'inquiète." },
    mysterious = { "{place}. Une clarté verte et malade. Elle n'éclaire que ce qu'elle choisit.", "Les chauves-souris vont et viennent, sûres de leur route. J'envie leur assurance." },
    jovial = { "{place}. Sous cette lumière, tout le monde a le teint verdâtre. Me voilà dans le ton.", "Des ruines, des chauves-souris, des grincements. Il ne manque que la tarte de bienvenue." } },
[1421] = { -- Silverpine Forest
    rough = { "{place}. Des sapins noirs et de la brume. On voit pas plus loin que son nez.", "Des worgens dans les bois. Si ça hurle, je discute pas." },
    noble = { "Le mur de Gilnéas demeure clos. Quel peuple peut se vouloir à ce point seul ?", "{place}. Le lac Lordamere dort sous la brume, et porte le deuil d'un royaume." },
    mysterious = { "Ombrecroc se tient sur sa colline. Les maisons qui dominent observent toujours.", "{place}. La brume s'avance entre les pins comme quelqu'un qui connaît mon nom." },
    jovial = { "{place}. Dans la brume, je saluerai aussi les sapins : on ne sait jamais qui est qui.", "J'aurais bien frappé à Gilnéas, mais on ne voit pas la fin de ce mur." } },
[1422] = { -- Western Plaguelands
    rough = { "{place}. Des champs morts sous une lueur orange. Rien à récolter là-dedans.", "Des chaudrons en pleine campagne. Cette soupe-là, j'en veux pas." },
    noble = { "Andorhal n'est plus que ruines. Une ville se pleure comme une personne.", "{place}. Des morts y errent sans but ; puisse-t-on un jour leur rendre le repos." },
    mysterious = { "{place}. La brume orange ne monte pas du sol par hasard. Quelqu'un l'entretient.", "Ces sillons furent semés autrefois. Je me demande ce qui lève à présent." },
    jovial = { "{place}. Air orange, champs gris : celui qui vante ce coin a bien du mérite.", "Si une goule me demande son chemin, je réponds poliment et je prends l'autre." } },
[1423] = { -- Eastern Plaguelands
    rough = { "{place}. L'air est brun. Je respire le moins possible.", "Des champignons plus hauts que moi. Ceux-là iront pas dans ma poêle." },
    noble = { "La Chapelle de l'Espoir de Lumière tient bon. Son nom suffit à relever le front.", "{place}. Stratholme brûle toujours ; un tel feu devrait troubler chaque conscience." },
    mysterious = { "On coud ici des abominations. Je préfère ignorer d'où viennent les morceaux.", "{place}. Tout ce qui pousse ici se souvient d'avoir été autre chose." },
    jovial = { "{place}. Je croyais pouvoir imaginer pire. J'avais tort, et mon imagination présente ses excuses.", "M'abriter sous un champignon géant ? Mon nez vote contre." } },
[1424] = { -- Hillsbrad Foothills
    rough = { "{place}. Des vergers, des fermes. Ça, c'est de la bonne terre.", "Austrivage et Moulin-de-Tarren peuvent pas se sentir. Je me mêle de rien." },
    noble = { "{place}. De douces collines, et des voisins qui se haïssent. Quelle paix gâchée !", "Les yétis ont leur repaire dans ces collines. La prudence n'est pas lâcheté." },
    mysterious = { "Entre deux bourgs ennemis, l'herbe pousse pareil. Elle sait quelque chose.", "{place}. Les fermes ont l'air paisibles. Les volets, eux, ont des oreilles." },
    jovial = { "{place}. Des vergers bien gardés : ma conscience et ma gourmandise ouvrent les négociations.", "Des yétis ! J'ai trouvé plus mal coiffé que moi." } },
[1425] = { -- The Hinterlands
    rough = { "{place}. De la montagne, des arbres, et ça grimpe. Mes mollets râlent.", "Des bêtes moitié hiboux, moitié je sais pas quoi. Qu'elles restent chez elles." },
    noble = { "Au Nid-de-l'Aigle, les Wildhammer dressent des griffons. Belle alliance que celle-là.", "{place}. Les hautes falaises dominent la mer ; on s'y sent humble à juste titre." },
    mysterious = { "{place}. Les trolls des forêts voient sans être vus. J'avance en hôte qu'on attendait.", "L'eau des cascades couvre tous les bruits. C'est là qu'il faudrait dire un secret." },
    jovial = { "{place}. Des cascades partout : je vais être obligé[|e] de crier mes meilleures remarques.", "J'emprunterais bien un griffon, mais mon courage préfère les escaliers." } },
[1426] = { -- Dun Morogh
    rough = { "{place}. Neige et cailloux. Va falloir se couvrir les oreilles.", "Des troggs et des wendigos. Du voisinage qui frappe pas avant d'entrer." },
    noble = { "Les portes de Forgefer s'ouvrent dans la montagne. Quel labeur elles supposent.", "{place}. Nains et gnomes partagent ces neiges ; voilà un voisinage qui honore les deux." },
    mysterious = { "{place}. La neige garde les empreintes. Je préfère marcher dans celles des autres.", "Sous la montagne, on creuse depuis toujours. On n'y déterre pas que des choses endormies." },
    jovial = { "{place}. On brasse de la bière chez les nains : voilà de la géographie comme je l'aime.", "Des montagnes blanches ! Mes yeux sont ravis, tout le reste réclame un poêle." } },
[1427] = { -- Searing Gorge
    rough = { "{place}. De la roche noire et du mâchefer. Ça cuit par en dessous.", "Les Sombrefer creusent là-dedans. Sûrement pas pour des patates." },
    noble = { "Les nains sombrefer fouillent ce sol brûlant. À quelle fin mettent-ils tant d'ardeur ?", "{place}. La chaleur y est telle qu'on salue quiconque y garde sa dignité." },
    mysterious = { "{place}. Des élémentaires de feu rôdent. La flamme aussi a ses humeurs.", "Des araignées dans la scorie : même ici, quelqu'un tisse et patiente." },
    jovial = { "{place}. Cette fournaise va me faire fondre la cervelle. Il n'y en avait déjà pas lourd.", "Des araignées, de la braise : je ne touche à rien, pour deux excellentes raisons." } },
[1428] = { -- Burning Steppes
    rough = { "{place}. De la cendre jusqu'aux chevilles. Ma lessive est foutue.", "Des orcs et des dragons noirs. Pas un coin tranquille." },
    noble = { "Le mont Rochenoire domine tout. On ne saurait oublier ce qui s'y trame.", "{place}. La lave y coule à ciel ouvert ; que le courage ne me fasse pas défaut." },
    mysterious = { "{place}. La cendre retombe sur tout et sur tous. Elle ne choisit pas de camp.", "Des ailes noires tournent là-haut. On ne surveille ainsi que ce qu'on convoite." },
    jovial = { "{place}. De la lave, de la cendre : le ménage n'a visiblement pas été fait.", "Une montagne noire qui fume ! Il serait temps qu'elle lâche la pipe." } },
[1429] = { -- Elwynn Forest
    rough = { "{place}. Des bois tranquilles, une bonne route. Trop beau, je me méfie.", "Des kobolds qui tiennent à leurs bougies. Qu'ils les gardent." },
    noble = { "Vignes et fermes bordent le chemin de Hurlevent. Puisse cette quiétude durer.", "{place}. Une auberge attend à Comté-de-l'Or, sur la route ; image de paix s'il en est." },
    mysterious = { "{place}. Les murlocs parlent au bord de l'eau. Nul ne jurerait qu'ils n'ont rien à dire.", "Une forêt si douce sait aussi cacher. On y regarde moins derrière les troncs." },
    jovial = { "{place}. Je vais étudier ces vignobles avec le plus grand sérieux.", "Il paraît qu'un murloc fait un bruit impayable. Je m'entraîne pour lui répondre." } },
[1430] = { -- Deadwind Pass
    rough = { "{place}. Du gris, des arbres nus, des vautours. Ils me reluquent, les sales bêtes.", "Pas un bruit dans ce défilé. J'aime pas quand je m'entends marcher." },
    noble = { "La tour de Karazhan demeure close. Certains seuils méritent qu'on les respecte.", "{place}. Rien n'y verdit ; une telle désolation commande le recueillement." },
    mysterious = { "Une tour fermée n'est pas une tour vide. Je garderai cela pour moi.", "{place}. Le silence est si complet qu'on croirait que quelqu'un écoute." },
    jovial = { "{place}. J'ai chantonné pour me rassurer. L'écho m'a prié[|e] d'arrêter.", "Les vautours me suivent des yeux. Désolé[|e], les amis, je compte rester coriace." } },
[1431] = { -- Duskwood
    rough = { "{place}. Il fait toujours nuit là-dedans. Je dormirai quand, moi ?", "Des araignées, des tombes, des arbres tordus. On a connu plus gai." },
    noble = { "Sombre-Comté garde ses lanternes allumées. J'admire ceux qui refusent de céder à la nuit.", "{place}. On y enterre beaucoup ; que les défunts y trouvent enfin la paix." },
    mysterious = { "Là où le jour ne vient jamais, les worgens n'ont pas à attendre pour sortir.", "{place}. Les branches se penchent comme pour lire par-dessus mon épaule." },
    jovial = { "{place}. Nuit perpétuelle : idéal, personne ne me verra trébucher.", "Des cimetières à chaque détour. J'ai choisi de siffler moins fort." } },
[1432] = { -- Loch Modan
    rough = { "{place}. Un grand lac, des pins. Y a sûrement à pêcher.", "Ça creuse partout, et les troggs rappliquent. Fallait pas creuser." },
    noble = { "Le barrage retient les eaux du lac. Les nains bâtissent pour les siècles.", "{place}. Thelsamar tient bon entre lac et troggs ; les nains ont la constance chevillée au corps." },
    mysterious = { "{place}. L'eau retenue est patiente. Elle n'oublie pas la pente.", "Les fouilles exhument de vieilles choses. On ne demande guère leur avis." },
    jovial = { "{place}. Un barrage ! Pourvu que personne ne me demande de boucher une fuite.", "Des nains avec des pelles partout. Je ne reste pas en place, on finirait par m'enterrer." } },
[1433] = { -- Redridge Mountains
    rough = { "{place}. Des collines rouges autour d'un lac. Et un sacré long pont.", "Des gnolls et des orcs dans les hauteurs. Je garde la main sur mes affaires." },
    noble = { "Comté-du-Lac se tient au bord de l'eau, entouré de périls. Voilà du courage.", "{place}. Un long pont unit les rives ; bâtir un passage est toujours un bienfait." },
    mysterious = { "{place}. Le lac reflète les collines, et peut-être ce qui s'y cache.", "Des orcs, des gnolls. Ces collines attisent bien des envies." },
    jovial = { "{place}. Ce pont est si long que j'aurai oublié pourquoi je le traverse.", "Des gnolls qui ricanent : enfin un public pour mes plaisanteries." } },
[1434] = { -- Stranglethorn Vale
    rough = { "{place}. De la jungle, de la moiteur. Tout colle, ici.", "Des tigres, des panthères. Je fais pas la sieste par terre." },
    noble = { "Des ruines anciennes dorment sous les feuillages. Les trolls furent de grands bâtisseurs.", "{place}. Baie-du-Butin est loin au sud ; on y dit la loi fort accommodante." },
    mysterious = { "{place}. La jungle a des rayures qui bougent, et des ombres qui ronronnent.", "Les pirates enterrent, les lianes recouvrent. Entre les deux, tout se perd." },
    jovial = { "{place}. Des pirates au bout du chemin ! J'ai préparé mon plus beau « yo-ho ».", "Il fait si humide que je crois bien avoir des champignons sous les bras." } },
[1435] = { -- Swamp of Sorrows
    rough = { "{place}. De l'eau grise partout. Pas moyen de rester au sec.", "Des crocilisques. Tout ce qui ressemble à une bûche, je marche pas dessus." },
    noble = { "Des draeneï exilés vivent en ce marais. Qu'il doit être dur de n'avoir plus de foyer.", "{place}. Un temple englouti y repose ; certaines dévotions finissent mal." },
    mysterious = { "Des dragons verts vivent près des eaux. Rêvent-ils de ceux qui passent ?", "{place}. Ce qui sombre ici ne disparaît pas. Cela attend sous la surface." },
    jovial = { "{place}. Un nom pareil, ça promet. J'ai apporté ma bonne humeur ; il en faudra.", "Un temple sous l'eau ! Les fidèles devaient être d'excellents nageurs." } },
[1436] = { -- Westfall
    rough = { "{place}. Du blé jaune, des fermes vides. Y a personne pour moissonner.", "La Confrérie défias traîne par là. Je regarde derrière les meules." },
    noble = { "Tant de fermes abandonnées : il a fallu bien des malheurs pour qu'on quitte ces champs.", "{place}. Un phare veille sur la mer ; il est beau de garder un feu pour des inconnus." },
    mysterious = { "{place}. Les moissonneuses avancent seules. Personne ne leur a dit d'arrêter.", "Des voleurs dans un pays de granges vides. Que reste-t-il donc à prendre ?" },
    jovial = { "{place}. Des engins à moissonner devenus fous : voilà pourquoi je n'aide jamais aux champs.", "Un phare au bord des champs de blé : au moins, les épis ne feront pas naufrage." } },
[1437] = { -- Wetlands
    rough = { "{place}. De la vase jusqu'au mollet. Chaque pas, faut le négocier.", "Des raptors, des murlocs. Ça grouille, ce coin." },
    noble = { "Des épaves gisent sur ces rivages. Paix à leurs équipages.", "{place}. Le Port de Menethil tient tête à la mer comme au marais. Belle endurance." },
    mysterious = { "{place}. Les Sombrefer ont à faire dans ces marais. Rien de bon, d'ordinaire.", "Sous la mousse, un crocilisque est très patient. Je tâche de l'être davantage." },
    jovial = { "{place}. Mes pieds font « floc ». J'ai désormais ma propre musique.", "Tant d'épaves ! Je prendrai le prochain bateau avec une confiance toute relative." } },
[1438] = { -- Teldrassil
    rough = { "{place}. Un arbre grand comme un pays. Faut pas se pencher au bord.", "Des chouettes et des araignées. Y en a trop des deux à mon goût." },
    noble = { "Des lampes brillent parmi les bois violets. Quelle grâce.", "{place}. Darnassus s'élève sur cet arbre immense ; quelle noble demeure." },
    mysterious = { "{place}. On marche sur une branche en croyant fouler le sol. Sur quoi d'autre se trompe-t-on ?", "Les chouettes tournent la tête fort loin. Elles auront tout vu." },
    jovial = { "{place}. Un arbre pareil ! Le premier écureuil venu doit se prendre pour un roi.", "Des feuillages violets : quelqu'un s'est amusé avec la teinture, et j'approuve." } },
[1439] = { -- Darkshore
    rough = { "{place}. Une grève grise, longue comme un jour sans pain.", "Des bestioles de mer échouées, grosses comme des maisons. Ça doit puer." },
    noble = { "Des épaves et des ruines bordent ce rivage. Tout y parle de ce qui fut.", "{place}. Auberdine s'accroche à ce long rivage ; j'admire qui demeure parmi tant de brume." },
    mysterious = { "{place}. La mer rend des monstres. On se demande ce qu'elle garde.", "Dans la brume, les grands arbres ont l'air de sentinelles sans relève." },
    jovial = { "{place}. La plage ! J'avais imaginé plus de soleil et moins de carcasses.", "Des arbres immenses, et moi [tout petit|toute petite] dessous à chercher des coquillages." } },
[1440] = { -- Ashenvale
    rough = { "{place}. Des haches d'un côté, des elfes de l'autre. Moi, au milieu, je baisse la tête.", "Des furbolgs dans les bois. Je tousse avant d'entrer, par politesse." },
    noble = { "Cette forêt violette est fort ancienne. La hache devrait trembler d'y toucher.", "{place}. Des lacs paisibles au cœur d'une querelle ; la beauté n'arrête pas les armes." },
    mysterious = { "{place}. Des satyres rôdent sous ces arbres. Je n'écouterai que d'une oreille.", "Les vieux arbres se souviennent de chaque entaille. Je passe les mains vides." },
    jovial = { "{place}. Des lacs ravissants, des haches et des furbolgs : je pique-niquerai plus tard.", "Si un satyre me propose un marché, je répondrai que je ne lis rien sans mes lunettes." } },
[1441] = { -- Thousand Needles
    rough = { "{place}. Des piliers de pierre et des ascenseurs. J'aime pas quand ça grince.", "Des centaures et des harpies. En haut comme en bas, on a de la visite." },
    noble = { "Ces aiguilles de pierre rappellent à chacun sa petite taille.", "{place}. Sur les salines, gnomes et gobelins rivalisent de vitesse : étrange passion." },
    mysterious = { "{place}. Le vent passe entre les colonnes et siffle des choses presque nettes.", "Au sommet d'un pilier, personne ne vient sans raison. J'en cherche une." },
    jovial = { "{place}. Un ascenseur en bois et en corde : je récite toutes mes prières d'avance.", "Aux courses des salines, je parie sur le bolide qui explose en dernier." } },
[1442] = { -- Stonetalon Mountains
    rough = { "{place}. Les gobelins rasent tout. Des souches et du boucan, voilà le travail.", "Des wyvernes là-haut. Je lève le nez avant de m'arrêter." },
    noble = { "On a livré la forêt aux machines. Le profit a la vue bien courte.", "{place}. Une vallée y porte la trace du feu ; puisse-t-elle reverdir." },
    mysterious = { "{place}. Les harpies crient sur les hauteurs. Quelque chose, parfois, leur répond.", "Entre les pins qui restent et les souches, la montagne tient ses comptes." },
    jovial = { "{place}. Falaises et précipices : je vais admirer la vue d'assez loin du bord.", "Si une machine gobeline tousse, je serai loin avant la fin de la quinte." } },
[1443] = { -- Desolace
    rough = { "{place}. Gris, mort, rien à gratter. Le nom ment pas.", "Les centaures se tapent dessus entre clans. Qu'ils m'oublient." },
    noble = { "Les kodos viennent mourir en ce lieu. Il convient d'y marcher en silence.", "{place}. Une mince côte y borde les terres mortes, comme un reste d'espoir." },
    mysterious = { "{place}. Un cimetière de géants. Les os dessinent peut-être une phrase.", "Les démons aiment les terres que personne ne réclame. Je me demande qui les appela." },
    jovial = { "{place}. Du gris jusqu'à l'horizon : mon moral a demandé à attendre dehors.", "Des clans en guerre, des démons, de la poussière : je reprendrai volontiers la route." } },
[1444] = { -- Feralas
    rough = { "{place}. Des arbres énormes et de la flotte qui tombe des rochers.", "Des ogres à Hache-tripes. Le nom me suffit." },
    noble = { "Des ruines elfiques se cachent sous les géants de la forêt. Quelle grandeur perdue.", "{place}. La forêt y est si haute que l'orgueil n'y trouve pas sa place." },
    mysterious = { "Des fées sauvages dans les bois. Je surveillerai mes petites affaires.", "{place}. Derrière chaque rideau d'eau, quelque chose a pu choisir de demeurer." },
    jovial = { "{place}. Des cascades ! La toilette attendra que je sois sûr[|e] d'être seul[|e].", "Pour les ogres du voisinage, j'ai mis au point une imitation du rocher." } },
[1445] = { -- Dustwallow Marsh
    rough = { "{place}. Un marais noir. Ça colle, ça pique, ça pue.", "Des dragons noirs vers le sud. Moi, je vais pas vers le sud." },
    noble = { "Les tours de Theramore se dressent face à la mer. On devine leur veille obstinée.", "{place}. Les eaux sombres n'invitent guère ; chaque pas s'y médite." },
    mysterious = { "{place}. Des toiles entre les troncs. Elles ne retiennent pas que les mouches.", "Ce qui flotte sans bouger dans ce marais réfléchit à quelque chose." },
    jovial = { "{place}. Des araignées, des crocilisques : le comité d'accueil a des dents.", "Je cherche un coin sec pour m'asseoir. Je sens que la recherche sera longue." } },
[1446] = { -- Tanaris
    rough = { "{place}. Du sable et de la chaleur. Ma gourde suffira pas.", "Des pirates sur la côte. Je me tiens loin des rafiots." },
    noble = { "À Gadgetzan, les gobelins tiennent commerce en plein désert. L'audace ne leur manque pas.", "{place}. Les dunes recouvrent des ruines ; le sable a raison de toute gloire." },
    mysterious = { "{place}. Des trolls rôdent près de vieilles pierres. Gardiens, ou simples voisins ?", "Les dunes changent de place. Les secrets, dessous, restent où ils sont." },
    jovial = { "{place}. Tant de sable ! J'en retrouverai dans mes poches jusqu'à la fin de mes jours.", "Des scorpides ? Je secouerai mes affaires avant d'y fourrer la main." } },
[1447] = { -- Azshara
    rough = { "{place}. Des couleurs d'automne et des à-pics. Joli, et pas un chat.", "Des nagas sur la grève. Je me baigne pas." },
    noble = { "Les ruines des elfes couronnent ces falaises. La splendeur survit mal à l'orgueil.", "{place}. Ces terres sont presque désertes ; la solitude y rend grave." },
    mysterious = { "Un dragon bleu, murmure-t-on. Ceux-là gardent ce que d'autres ont égaré.", "{place}. Les feuilles rousses tombent sans témoin. Presque sans témoin." },
    jovial = { "{place}. Personne ! Je peux faire un discours aux falaises, elles ne partiront pas.", "Des feuillages dorés, la mer au pied : je me sens poète, pardonnez d'avance." } },
[1448] = { -- Felwood
    rough = { "{place}. De l'eau verte. Je remplis pas ma gourde ici.", "Des bêtes malades qui rôdent. Je laisse rien traîner, moi compris[|e]." },
    noble = { "Une forêt corrompue est un deuil. Puissent des mains savantes la guérir.", "{place}. Les satyres s'y plaisent ; que ma volonté ne plie jamais devant eux." },
    mysterious = { "{place}. Les limons avancent lentement. Ce qui les nourrit avance aussi.", "Même les furbolgs n'y ont plus le regard clair. Quelque chose parle sous les racines." },
    jovial = { "{place}. De l'eau verte qui fait des bulles. Je n'ai soudain plus soif.", "De la gelée qui se promène ! Je ne tremperai pas mon pain dedans." } },
[1449] = { -- Un'Goro Crater
    rough = { "{place}. Des lézards gros comme des charrettes. Je marche pas devant.", "Des fosses de goudron. Si je m'y enfonce, j'y reste." },
    noble = { "Un volcan fume au cœur de ce cratère. La création semble ici inachevée.", "{place}. Des cristaux y poussent ; les savants auraient de quoi s'émerveiller." },
    mysterious = { "{place}. Ici, le temps a oublié de passer. Ou quelqu'un l'en a empêché.", "Des insectes plus grands que des chiens. Qui a fixé les mesures, au juste ?" },
    jovial = { "{place}. Au pays des dinosaures, je suis officiellement de la taille d'un casse-croûte.", "Un cratère, un volcan : j'ai choisi la promenade la plus reposante du monde." } },
[1450] = { -- Moonglade
    rough = { "{place}. On a pas le droit de se battre. Bon. Je me tiens.", "Des druides autour d'un lac. Causent doucement, ces gens-là." },
    noble = { "En cette clairière, les armes se taisent. Que n'en est-il ainsi partout !", "{place}. Havrenuit abrite la sagesse des druides ; j'y parlerai à voix basse." },
    mysterious = { "{place}. Une paix si parfaite suppose un gardien fort attentif.", "Le lac ne se ride pas pour si peu. Les dormeurs en savent plus que les éveillés." },
    jovial = { "{place}. Interdit de se battre : ma spécialité, la fuite, ne servira donc à rien.", "Tant de calme ! J'ai peur d'éternuer et de provoquer un incident." } },
[1451] = { -- Silithus
    rough = { "{place}. Du sable et des bestioles à pattes. Beaucoup trop de pattes.", "Des ruches grosses comme des collines. Là, je tape pas dedans." },
    noble = { "Le mur d'Ahn'Qiraj barre ce désert. On ne bâtit pas si haut sans grande crainte.", "{place}. Le Marteau du crépuscule y a ses fidèles ; triste usage de la foi." },
    mysterious = { "{place}. Sous le sable, ça bourdonne. Ou bien ça parle.", "Ceux qui attendent la fin du monde choisissent bien leur désert." },
    jovial = { "{place}. Avec des insectes pareils, pas question d'ouvrir mon pot de confiture.", "Du vent, du sable, des cultistes : je ne conseillerai le séjour à personne." } },
[1452] = { -- Winterspring
    rough = { "{place}. De la neige à n'en plus finir. Je vais plus sentir mes doigts.", "Des sabres-de-givre. Gros chats, grosses dents." },
    noble = { "Des sources chaudes fument parmi les glaces. La nature a ses miséricordes.", "{place}. Tant de blancheur impose le silence ; le monde y paraît neuf." },
    mysterious = { "{place}. Des dragons bleus, dit la rumeur. La neige efface fort bien les grandes traces.", "Les chouettards regardent fixement. Ils comptent, je crois." },
    jovial = { "{place}. Une source chaude ! Il ne reste qu'à trouver le courage de me dévêtir.", "Mes dents claquent si bien que je pourrais accompagner un orchestre." } },
[2482] = {
    rough = { "{place}. Tout en haut, l'Arbre-monde. Rien que d'y penser, j'ai mal au cou.", "Les restes d'Archimonde sont sur cette montagne. Un gros morceau, et bien mort, j'espère.", "{place}. Des camps en ruine, restes de la grande guerre. Y en a qui sont pas repartis.", "Y a des furbolgs, et pas tous aimables. Les Mort-bois, je leur laisse leur bois.", "{place}. Des harpies nichent par ici. Je surveille ce qui me passe au-dessus du crâne." },
    noble = { "{place}. Le Sanctuaire d'Aviana veille sur ces pentes ; je m'y tiendrai avec retenue.", "Les elfes de la nuit tiennent cette montagne pour sacrée. J'y marche en hôte.", "{place}. Les Contreforts Souillés rappellent que la paix se paie longtemps après la guerre.", "On dit que certains furbolgs sont amis des druides. Voilà une alliance que j'honore.", "{place}. De grands cerfs et des hippogriffes vivent sur ces pentes. La majesté n'a pas besoin de couronne." },
    mysterious = { "{place}. Sous les racines de l'Arbre-monde dort une eau très ancienne. On ne la réveille pas.", "À Dae'gun, des feux brûlent encore parmi les démons. Qui donc les nourrit ?", "{place}. Les feux follets vont leur chemin. Ils se souviennent sans doute pour deux.", "Les chouettes de la montagne ont tout vu. Elles gardent leur avis pour la nuit.", "Un ermite vit sur ces hauteurs. On ne se retire pas si loin sans avoir de quoi se taire." },
    jovial = { "{place}. Un arbre au sommet du monde : je plains la personne qui ramasse les feuilles.", "Des chimères ! Deux têtes chacune, et pas une pour me dire bonjour poliment.", "{place}. Sylvancienne : voilà un nom qui promet un banc et un bol de quelque chose.", "Des harpies ! On m'avait promis une montagne sacrée, pas une volière mal élevée.", "Des démons et de grands bûchers à Dae'gun. Ce n'est pas là que je ferai griller mon dîner." },
},
[2652] = {
    rough = { "{place}. Du vieux bâti d'elfes. Ça tient encore, mais je m'appuie pas.", "Des fleurs qui attaquent, aux Jardins Lugubres. On aura tout vu. Je cueille rien.", "{place}. Magram contre Gelkis : des centaures qui se tapent dessus. Pas mes oignons.", "Une vallée pleine d'os où les morts se relèvent. Couché, c'était très bien.", "Des hurans à la Retraite des Dos-hirsute, et ça se chamaille. Je les laisse à leurs querelles." },
    noble = { "{place}. Un temple des anciens elfes, entre deux grands pylônes de cristal. Je m'incline.", "Des gardiens façonnés jadis veillent toujours. Quelle fidélité, quand les maîtres ont passé.", "{place}. Les clans Magram et Gelkis s'y déchirent ; triste chose qu'un peuple divisé.", "{place}. On dit que des esprits demeurent en ce pays. Puissent-ils un jour trouver le repos.", "Les failles de mana y sont instables. Le savoir des anciens réclamait plus de mesure." },
    mysterious = { "{place}. Les gardiens montent toujours la garde. Personne ne leur a dit d'arrêter, ou de quoi.", "Des failles de mana, qui ne tiennent pas en place. Quelque chose fuit, ou cherche à entrer.", "{place}. Dans la Vallée des Ossements, les morts se relèvent. Une affaire à finir, peut-être.", "{place}. Deux pylônes de cristal encadrent le temple. On n'enferme pas une telle force pour rien.", "Les Jardins Lugubres portent bien leur nom. Les fleurs, là-bas, ont de l'appétit." },
    jovial = { "{place}. Des fleurs qui mordent : pour le bouquet galant, j'irai voir ailleurs.", "Des squelettes qui se relèvent ! Moi qui ai tant de mal à sortir du lit, je suis vexé[|e].", "{place}. Deux cristaux géants devant un temple : les anciens elfes n'aimaient pas lire à la bougie.", "Des centaures fâchés entre eux. Deux fois plus de sabots à éviter, quelle aubaine.", "Les hurans se querellent à la Retraite des Dos-hirsute. Drôle de façon de prendre sa retraite." },
},
[2521] = {
    rough = { "{place}. Des vignes, là-haut. Au moins, on sait boire dans le coin.", "Des bateaux qui volent, aux quais de Valanaar. Moi, je préfère quand ça flotte.", "{place}. Les pierres dressées chantent avec le vent. Tant qu'elles braillent pas.", "Des hippogriffes dans les hautes terres. Ça a un bec et des serres, je garde mes distances.", "{place}. Il y a des bandits, même à cette hauteur. Ma bourse reste où elle est." },
    noble = { "{place}. Les Flèches Rohashi se tiennent en plein ciel. Je les contemple avec déférence.", "Valanaar, la cité des Éolides, et ses quais d'où partent des navires volants. Quel prodige.", "{place}. L'Ordre suprême et les Sculpte-vents ne s'entendent guère. Je pèserai mes mots.", "Les vergers des Plaines Aérelles disent le soin des mains qui les tiennent.", "{place}. On dit que les Al'Aketh vénèrent la tempête dans les ruines de Falaath. La ferveur peut égarer." },
    mysterious = { "{place}. Les pierres du vent chantent. Reste à savoir pour qui.", "La Forêt de Trombenoire a ses criailleuses. Et, dit-on, des creux où s'engouffre le vent.", "{place}. Sous les ruines de Falaath, des fidèles espèrent l'orage. Curieux vœu.", "Des flèches suspendues en l'air. Ce qui les retient n'a pas l'air pressé de lâcher.", "Deux camps d'Éolides se regardent de travers. Le même vent, et pas le même avis." },
    jovial = { "{place}. Des vignobles ! Voilà une altitude qui me convient parfaitement.", "Des pommiers à perte de verger. Si l'on me cherche, je serai sous les branches.", "{place}. Des cailloux qui chantent : enfin un public qui ne pourra pas se sauver.", "Des navires qui volent ! Et moi qui avais déjà le mal de mer sur l'eau.", "Au Bosquet de Thendal, on me promet des mouches. Je vais surveiller mon goûter de près." },
},
[2548] = {
    rough = { "{place}. Du plat et des rivières. Je vais finir avec les pieds trempés.", "Fort-Lointain d'un côté, Rog'mar de l'autre. Ces deux-là se lâchent pas des yeux.", "{place}. Des ogres à Bolder'ok, avec une arène. Qu'ils s'amusent entre eux.", "Des crocilisques et des murlocs. Avant de tremper quoi que ce soit, je regarde.", "{place}. Des gnolls dans les Collines Hirsutes. Je les entends ricaner d'ici, je reste sur mes gardes." },
    noble = { "{place}. Deux places fortes s'y font face. Puisse la prudence l'emporter sur l'orgueil.", "Les fermes de Ruissepré nourrissent ces plaines. Ce labeur mérite qu'on le protège.", "{place}. On murmure que le Marteau du crépuscule se terre sous Clairsoleil. Je resterai sur mes gardes.", "Des pirates tiennent leur place parmi les dangers du Rivage d'Estevent. La mer n'absout personne.", "Des lions vont par ces grandes étendues. Leur port impose le respect, et la distance." },
    mysterious = { "{place}. Les rivières vont toutes à la mer. Ce qu'elles emportent, c'est une autre affaire.", "Clairsoleil : un nom bien lumineux, pour un lieu dont les grottes abritent un culte.", "{place}. À Poudremèche, tout s'achète. Même le silence, j'imagine, au bon tarif.", "Les bûcherons de Turner abattent des arbres. Un jour, on verra ce que le bois cachait.", "{place}. Les coyotes rôdent sur la plaine. Ils savent où finissent les imprudents." },
    jovial = { "{place}. Une arène chez les ogres ! J'applaudirai de très, très loin.", "Des hauts-trotteurs : tout en pattes et en croupion. Je me garde de juger, par solidarité.", "{place}. Un port plein de poudre et de marchands. Je retiens : ni pipe, ni bonne affaire.", "Des murlocs et des pirates sur la même côte ! Le bain de pieds attendra.", "Du terrain plat à n'en plus finir : mes genoux envoient leurs remerciements." },
},
capital = {
    [1453] = { -- Stormwind
        rough = { "{place}. De la pierre blanche partout. J'ose pas m'y adosser." }, noble = { "La cité fut relevée pierre après pierre. Sa cathédrale dit assez qu'on espère encore." },
        mysterious = { "{place}. Les canaux reflètent la ville, en un peu moins sage." }, jovial = { "Le quartier commerçant m'a repéré[|e]. Adieu, mes économies !" } },
    [1455] = { -- Ironforge
        rough = { "Les marteaux cognent jour et nuit. Au moins, ça bosse." }, noble = { "{place}. Tailler une cité au cœur d'une montagne : quelle patience admirable." },
        mysterious = { "{place}. La lave éclaire les salles. Elle n'éclaire pas tous les recoins." }, jovial = { "Des salles en rond ! Je vais tourner longtemps en croyant avancer." } },
    [1457] = { -- Darnassus
        rough = { "{place}. C'est calme à en chuchoter. J'ose plus renifler." }, noble = { "Le temple se mire dans l'eau tranquille. Mon âme s'y apaise." },
        mysterious = { "{place}. Les ponts mènent d'un silence à un autre." }, jovial = { "Tant de sérénité, et moi qui fais grincer les ponts !" } },
    [1454] = { -- Orgrimmar
        rough = { "{place}. Du cuir, de la fumée, des tambours. Ça, ça me cause." }, noble = { "La ville épouse le canyon rouge. On y respecte la force ; j'espère aussi l'honneur." },
        mysterious = { "{place}. Les tambours couvrent les conversations. Fort utile." }, jovial = { "Des pointes partout ! Je ne m'appuierai sur rien, merci." } },
    [1456] = { -- Thunder Bluff
        rough = { "{place}. Des ponts de corde, et tout ça perché. Je regarde pas en bas." }, noble = { "Les totems dominent les hauts plateaux. Ce peuple bâtit près du ciel avec sagesse." },
        mysterious = { "{place}. Le vent porte tout ce qu'on dit. Je dis donc peu." }, jovial = { "Un ascenseur, puis un pont qui balance : mes genoux hésitent." } },
    [1458] = { -- Undercity
        rough = { "De la vase verte dans les canaux. Je trempe pas les doigts." }, noble = { "{place}. Sous les ruines de Lordaeron, les Réprouvés ont rebâti une cité : quelle ténacité." },
        mysterious = { "{place}. Les apothicaires mélangent, et ne disent pas tout." }, jovial = { "Les gardes sont recousus. Beau travail d'aiguille, dirai-je très bas." } } },
home = {
    [1453] = {
        rough = { "La cathédrale sonne, la bière est pas loin. Chez nous, on sait vivre." }, noble = { "{place}. Les miens ont rebâti ces murs ; je leur dois de ne pas faillir." },
        mysterious = { "{place}. Je connais les miens : ils bavardent au bord des canaux, je passe." }, jovial = { "Le parc, les canaux, les miens ! Je fais ma plus belle tête d'enfant sage." } },
    [1455] = {
        rough = { "Des nains, des gnomes, la grande forge. Là, on me comprend." }, noble = { "{place}. La grande forge bat comme le cœur des nôtres." },
        mysterious = { "{place}. La montagne garde bien les secrets de famille." }, jovial = { "Des plafonds hauts et des gens à ma taille : que demander de mieux !" } },
    [1457] = {
        rough = { "Les arbres, l'eau qui bouge pas. Chez nous, on fiche la paix aux gens." }, noble = { "{place}. Parmi les miens, sous les arbres, chaque chose reprend sa juste mesure." },
        mysterious = { "{place}. Les miens se taisent fort bien. Nous avons de longues conversations." }, jovial = { "Parmi les miens ! Je promets de rester solennel[|le] au moins jusqu'au premier pont." } },
    [1454] = {
        rough = { "Les tambours, la fumée, les miens. Rien à redire." }, noble = { "{place}. Les miens vivent derrière ces palissades ; j'en porte la fierté." },
        mysterious = { "{place}. Chez nous, les tambours disent ce que les bouches taisent." }, jovial = { "L'arène, le cuir, les copains : chez les miens, même les câlins font mal !" } },
    [1456] = {
        rough = { "Les totems, le grand vent. Ici, mes sabots savent où aller." }, noble = { "{place}. Sur ces mesas, mon peuple se tient droit et ne plie devant aucun vent." },
        mysterious = { "{place}. Les totems des miens ont bonne mémoire. Je les salue." }, jovial = { "Chez les miens ! Personne ne s'étonne quand je prends toute la largeur du pont." } },
    [1458] = {
        rough = { "La vase verte, les caves. C'est moche, mais c'est chez nous." }, noble = { "{place}. Nous n'avons que ce refuge ; il mérite d'être défendu." },
        mysterious = { "{place}. Entre morts, on n'a nul besoin de faire bonne figure." }, jovial = { "Chez les miens ! Ici, avoir mauvaise mine est un signe de bon goût." } } },
enemy = {
    [1453] = {
        rough = { "Leur cathédrale se voit de partout. Moi, je rase les murs." }, noble = { "{place}. Ils ont rebâti leur ville ; je ne puis mépriser un tel courage." },
        mysterious = { "{place}. Leurs canaux passent sous bien des fenêtres. J'écoute." }, jovial = { "{place}. De la pierre blanche, et moi au milieu : pour la discrétion, c'est réussi." } },
    [1455] = {
        rough = { "{place}. Chez les nains, sous leur montagne. Si ça tourne mal, la sortie est loin." }, noble = { "Leur grande forge inspire le respect, quoi qu'il m'en coûte de l'avouer." },
        mysterious = { "{place}. Le fracas des marteaux couvre mon pas. Aimable à eux." }, jovial = { "Me voilà chez les nains ! Je bombe le torse et je prends l'air [d'un brasseur|d'une brasseuse]." } },
    [1457] = {
        rough = { "{place}. Leur ville est si calme que mes pas font scandale." }, noble = { "Leur temple est beau. Il faudra m'en souvenir quand viendra la colère." },
        mysterious = { "{place}. Ils se croient à l'abri au bord de leurs eaux immobiles." }, jovial = { "Des elfes partout, et moi qui tente de marcher avec grâce. Quel spectacle." } },
    [1454] = {
        rough = { "{place}. Chez eux. Des pointes et des tambours, je file doux." }, noble = { "Cette cité rouge n'est point le repaire qu'on m'avait peint ; des familles y vivent." },
        mysterious = { "{place}. Leur arène amuse la foule. Une foule distraite, c'est précieux." }, jovial = { "{place}. Moi chez les orcs, l'air naturel : personne n'y croira." } },
    [1456] = {
        rough = { "{place}. Me voilà perché[|e] chez eux, sur des cordes. Si on me pousse, c'est long." }, noble = { "Leurs hauts plateaux respirent la paix. L'ennemi a donc aussi ce visage." },
        mysterious = { "{place}. Du haut de leurs mesas, ils voient loin. Pas forcément de près." }, jovial = { "Moi chez les taurens ! Je lève tant la tête que j'en oublie d'avoir peur." } },
    [1458] = {
        rough = { "{place}. Leur ville du dessous. Ça dégouline de partout." }, noble = { "Sous Lordaeron vivent des morts qui ont gardé leur volonté. J'en demeure troublé[|e]." },
        mysterious = { "{place}. Leurs ascenseurs descendent bien bas. Leurs intentions aussi, peut-être." }, jovial = { "{place}. Je retiens mon souffle pour avoir l'air d'ici. Ça ne tiendra pas." } } },
}

FRP.addLanguage("fr", { places = places })

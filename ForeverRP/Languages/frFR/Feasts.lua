local _, FRP = ...

-- Drafts of the journal during the calendar's feasts, French: written in a city or an inn.

FRP.addLanguage("fr", {
    feasts = {
        winterveil = {
            rough = {
                "Voile d'hiver. Des guirlandes, des paquets, des gens qui sourient. Je tiens bon, mais c'est dur.",
                "Le Grand-père Hiver a ses quartiers à Forgefer et à Orgrimmar. Voilà un vieux qui sait choisir ses comptoirs.",
                "Ça chante de travers et ça déballe des paquets. Je suis mieux ici que je veux bien l'avouer.",
            },
            noble = {
                "Le Voile d'hiver pare les rues et les âtres. Je songe aux miens, et je leur souhaite pareille lumière.",
                "Autour de moi, on s'offre des présents. La bonne humeur, en cette saison, semble n'oublier personne.",
                "Voile d'hiver. Je regarde ces visages réjouis et me sens, moi aussi, un peu plus [léger|légère].",
            },
            mysterious = {
                "Tant de paquets sous les guirlandes. Je me demande lesquels ne portent aucun nom, et pourquoi.",
                "Voile d'hiver. Le bonhomme de neige, là, a un sourire que je n'aime pas. Je le garde à l'œil.",
                "On parle bas du Grand-père Hiver, ici. Celui qui sait tout sur chacun mérite qu'on l'étudie.",
            },
            jovial = {
                "Voile d'hiver ! Des rubans partout, au point que je n'ose plus rester immobile trop longtemps.",
                "Ça sent la fête, les Gourmandises Fumebois et le papier froissé. Je suis bien, très bien, trop bien.",
                "Je regarde les paquets des autres avec un détachement admirable. Presque crédible. Presque.",
            },
        },
        midsummer = {
            rough = {
                "Fête du Feu. Les brasiers ronflent, ça sent le bois brûlé, et personne me demande rien. Parfait.",
                "Ça rit fort autour des feux. J'ai connu des soirées plus mornes, et de loin.",
                "Le solstice. Des flammes, des danseurs, et des sourcils qui vivent dangereusement.",
            },
            noble = {
                "La fête du Feu rassemble la ville autour de ses brasiers. J'y puise une joie simple et sincère.",
                "Les flammes du solstice montent droit. Je forme le vœu qu'elles gardent ceux qui me sont chers.",
                "Au solstice, les visages s'illuminent tous du même éclat. Il m'est doux d'être parmi eux.",
            },
            mysterious = {
                "Fête du Feu. Je fixe les flammes du solstice. Elles ont des formes que les danseurs ne voient pas.",
                "Autour des brasiers, on parle plus qu'on ne croit. J'écoute, et les braises aussi.",
                "Le solstice brûle haut. Sous la cendre, quelque chose patiente, et je ne suis pas pressé[|e] non plus.",
            },
            jovial = {
                "Fête du Feu ! Je surveille mes vêtements de près : ces étincelles ont l'air d'avoir des projets.",
                "Les rondes tournent autour des feux, et ma tête tourne rien qu'à les regarder.",
                "Le solstice me plaît : tout le monde y est décoiffé, je passe enfin inaperçu[|e].",
            },
        },
        hallowsend = {
            rough = {
                "La Sanssaint. Des citrouilles qui ricanent et des gamins masqués. Ici, au moins, on s'ennuie pas.",
                "Ça parle du Cavalier sans tête à toutes les tables. Moi, je garde la mienne bien en place.",
                "L'Homme d'osier attend les flammes. Grand, moche et condamné : de quoi se réjouir.",
            },
            noble = {
                "La Sanssaint célèbre une liberté arrachée au Fléau. Sous les rires, je sens la gravité de ce jour.",
                "Citrouilles et lanternes veillent sur la ville. Je souhaite à chacun une Sanssaint sans frayeur.",
                "On se prépare à brûler l'Homme d'osier. Puissent nos vieilles peurs partir avec sa fumée.",
            },
            mysterious = {
                "La Sanssaint. Les masques sont partout, et certains me semblent plus sincères que des visages.",
                "Une lanterne de citrouille me regarde depuis un moment. Nous verrons qui cillera.",
                "Le conte du Cavalier sans tête circule à voix basse. On en sait toujours moins qu'on ne prétend.",
            },
            jovial = {
                "Sanssaint ! Des bonbons d'un côté, des blagues de l'autre, et moi qui ne sais jamais choisir.",
                "Les citrouilles sourient toutes de travers. Je me sens en famille.",
                "Entre les masques et les grimaces, je suis peut-être la personne la moins effrayante. Vexant.",
            },
        },
        love = {
            rough = {
                "De l'amour dans l'air, qu'ils disent. Des cœurs, des rubans, et des gardes qui rougissent. On aura tout vu.",
                "Ça s'offre des cadeaux à tour de bras. Je fais [celui|celle] qui regarde ailleurs, et ça marche à moitié.",
                "Trop de parfum, trop de soupirs. Mais les gens ont l'air content, alors je dis rien.",
            },
            noble = {
                "Il y a de l'amour dans l'air. Je pense à ceux qui me sont chers, et la distance me pèse un peu.",
                "Les habitants échangent des présents avec une grâce touchante. La ville en paraît adoucie.",
                "Devant tant d'attentions, je me sens porté[|e] à la bienveillance envers le premier venu.",
            },
            mysterious = {
                "De l'amour dans l'air. Des billets passent de main en main, et tous ne disent pas la vérité.",
                "Les gardes reçoivent des présents. Je note qui les offre, et avec quel empressement.",
                "Tant de cœurs affichés. Ce sont ceux qu'on cache qui m'intéressent.",
            },
            jovial = {
                "Des cœurs partout ! Je guette un admirateur avec toute la dignité dont je suis capable.",
                "Ça roucoule à gauche, ça soupire à droite, et au milieu, moi, qui ai surtout envie de rire.",
                "De l'amour dans l'air : je me tiens sur mes gardes, on ne sait jamais, ça pourrait prendre.",
            },
        },
        children = {
            rough = {
                "Semaine des enfants. Ça court entre les jambes et ça pose des questions. Je surveille où je marche.",
                "Les orphelins sont de sortie, les yeux ronds devant tout. Ça remue un peu, je l'avoue pas.",
                "Des mioches partout, et des grands qui font semblant de pas être épuisés. Du beau spectacle.",
            },
            noble = {
                "La Semaine des enfants emplit la ville de rires. Ces orphelins méritent le meilleur de nous.",
                "Je vois ces petits découvrir le monde, la main dans une autre. Peu de tableaux sont plus nobles.",
                "En cette semaine, je mesure mes paroles : de jeunes oreilles retiennent tout ce qu'elles entendent.",
            },
            mysterious = {
                "Semaine des enfants. Ils regardent tout, se taisent parfois. Ceux-là en savent déjà long.",
                "Un orphelin m'observe sans détour. Je soupçonne qu'il a deviné quelque chose.",
                "Les petits chuchotent entre eux. Les meilleurs secrets de la ville doivent passer par là.",
            },
            jovial = {
                "Semaine des enfants ! Partout des petites voix qui crient « encore ». Je compatis avec les jambes des grands.",
                "Les orphelins rient pour un rien. Voilà un public comme je les aime.",
                "Ça galope, ça chahute, ça réclame. Je me sens très adulte, et cela m'inquiète.",
            },
        },
        fireworks = {
            rough = {
                "Fêtes des artifices. Ça tonne toutes les heures, et les vitres tremblent. Moi, j'aime ça.",
                "Une fusée, un « oh », une autre fusée. Les gens sont simples, et moi avec.",
                "Ça pétarade d'un bout à l'autre de la ville. Dormir, ce sera pour plus tard.",
            },
            noble = {
                "Les artifices font vibrer toute la ville. Azeroth est en fête, et je le suis avec elle.",
                "Entre deux salves, je vois les visages levés, amis comme inconnus. La concorde a du bon.",
                "Qu'il est doux d'entendre tonner sans craindre la guerre. Je savoure ces Fêtes des artifices.",
            },
            mysterious = {
                "Les artifices éclatent. Tous lèvent les yeux, et c'est le moment d'observer ceux qui ne le font pas.",
                "Entre deux détonations, un silence. On y entend des choses qui n'étaient pas destinées à l'être.",
                "Fusées rouges, fusées vertes. Je ne jurerais pas que l'ordre soit dû au hasard.",
            },
            jovial = {
                "Fêtes des artifices ! Je sursaute à chaque salve avec une constance qui force le respect.",
                "Ça fait boum, ça fait des étoiles, et je souris bêtement. Aucun regret.",
                "Une salve par heure ! Enfin un horaire que je retiens.",
            },
        },
        noblegarden = {
            rough = {
                "Jardin des nobles. De grands gaillards à genoux pour des œufs, paraît-il. Je ris, et ça me tente.",
                "Ça cause cachettes et buissons à fouiller. Drôle de façon d'être noble.",
                "Ça parle que d'œufs, ici. Qui en a, qui en a pas, qui s'est assis dessus.",
            },
            noble = {
                "Le Jardin des nobles égaie toutes les conversations. Il y a du charme à voir chacun redevenir enfant.",
                "On parle d'œufs cachés avec un sérieux touchant. Cette fête a un parfum de renouveau.",
                "Je songe aux coquilles peintes. La patience qu'elles demandent mérite qu'on lui rende hommage.",
            },
            mysterious = {
                "Jardin des nobles. Tous cherchent des œufs. Personne ne demande qui les a cachés.",
                "Ces œufs sous les touffes d'herbe m'intriguent. Certaines trouvailles veulent être faites.",
                "Des trésors dans des œufs. La cachette la plus fragile est souvent la mieux respectée.",
            },
            jovial = {
                "Jardin des nobles ! Je crois voir des œufs partout, y compris là où il n'y a que des cailloux.",
                "On me parle de chercheurs courbés, le nez dans l'herbe. Voilà une noblesse bien souple.",
                "Je pense aux paniers des voisins avec un intérêt parfaitement désintéressé. Parfaitement.",
            },
        },
        lunar = {
            rough = {
                "Fête lunaire. Les anciens ont des choses à dire, et pour une fois j'ai envie d'écouter.",
                "Festin, fusées, et des histoires de Reflet-de-Lune. Les vieux ont bien fait de gagner leur guerre.",
                "Je pense à mes anciens. Ils m'engueuleraient, et ça me manque.",
            },
            noble = {
                "La Fête lunaire nous rappelle ce que nous devons à nos aînés. Je m'incline devant leur mémoire.",
                "Reflet-de-Lune célèbre une victoire sur un mal ancien. Que la vigilance des anciens nous soit un exemple.",
                "Au milieu du festin, je songe aux conseils des anciens, et me promets d'en être digne.",
            },
            mysterious = {
                "Fête lunaire. Les anciens parlent peu. Ce qu'ils taisent pèse plus lourd que leurs pièces.",
                "Une pièce ancestrale porte une date que nul ne sait lire. Ou que nul ne veut dire.",
                "Les druides fêtent un mal vaincu. Un mal ancien a souvent la mémoire longue.",
            },
            jovial = {
                "Fête lunaire ! Des anciens pleins de sagesse, un festin plein de plats : le choix est vite fait.",
                "Les fusées claquent, les aïeux n'en finissent plus de raconter, et personne n'ose les interrompre. C'est beau.",
                "Devant tant de barbes et de cheveux blancs, je me sens d'une fraîcheur insolente.",
            },
        },
        harvest = {
            rough = {
                "Fête des moissons. Du pain, à boire, et des noms qu'on dit pas trop fort.",
                "On dresse des tables pour les héros tombés. Ça coupe l'envie de brailler, pour une fois.",
                "Je pense aux places vides des festins. Il y en a une ou deux où j'aimerais revoir quelqu'un.",
            },
            noble = {
                "La Fête des moissons honore ceux qui ont donné leur vie. Je me recueille et leur rends grâce.",
                "En songeant à ce festin du souvenir, je mesure ce que notre paix doit à leur sacrifice.",
                "Les moissons sont belles, et les absents nombreux. Que leur mémoire nous oblige.",
            },
            mysterious = {
                "Fête des moissons. Parmi les convives des festins, je compte aussi ceux qu'on ne voit pas.",
                "On dit qu'une coupe attend au bout de la table des héros. Et que nul n'y touche : c'est fort sage.",
                "Les héros ont leur festin. Certains avaient des secrets, que la terre garde avec le grain.",
            },
            jovial = {
                "Fête des moissons. Le festin se veut généreux, comme l'étaient ceux qu'on honore. Je souris, un peu ému[|e].",
                "On raconte les exploits des braves, et ils grandissent à chaque service. Ils seraient ravis.",
                "Du pain, des rires et des souvenirs : les héros avaient bon goût en matière d'hommage.",
            },
        },
        darkmoon = {
            rough = {
                "La foire de Sombrelune bat son plein, à ce qu'on dit. Mes sous tremblent d'avance.",
                "Tout le monde cause jeux, lots et diseur de bonne aventure. Ça me démange.",
                "Silas Sombrelune et sa troupe sont de retour. De sacrés bateleurs, et je les aime bien.",
            },
            noble = {
                "La foire de Sombrelune apporte avec elle un peu d'émerveillement. J'en goûte l'écho avec plaisir.",
                "Les forains de Silas Sombrelune font briller les yeux. Il est bon de s'accorder une joie simple.",
                "On évoque les présages de Sayge. Puisse le mien parler de paix et de fidélité.",
            },
            mysterious = {
                "La foire de Sombrelune est là. Ses visions viennent de loin, et pas toutes d'endroits connus.",
                "Sayge lit l'avenir sous sa tente. La question à lui poser m'occupe plus que la réponse.",
                "Silas Sombrelune promet des merveilles. Je cherche ce qu'il ne promet pas.",
            },
            jovial = {
                "Foire de Sombrelune ! Je me sens en veine, ce qui chez moi annonce généralement un désastre.",
                "Des jeux, des lots, des visions exotiques : ma bourse me supplie de rester raisonnable.",
                "Partout on parle de la foire. J'ai déjà en tête un lot énorme et parfaitement inutile.",
            },
        },
    },
})

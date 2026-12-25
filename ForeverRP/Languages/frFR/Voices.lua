local _, FRP = ...

-- How each people speaks (docs/design.md 3.6), French only. The voice is that of the player's own character: it
-- changes what the generator puts between quotes, never the act, the names or the player's own lines.
--   speech   whole speeches of that people, by gesture (same format as Pieces.lua); an NPC gets the "greet" ones.
--            All tones share them: "vous" is kept from the rough tone and "tu" for it, with the tones as flags.
--   manners  the ways of speaking one hears: "et dit en roulant les r"
--   accent   what the people does to any speech: worn (dwarves), isles (trolls), unworn (elves), calm (no exclamation)
-- Written after reading some 9,700 French texts of the game's NPCs, sorted by race (dev/npc_voices.py): only dwarves and
-- trolls cut their words short, trolls drop the "vous" ("Z'avez"), gnomes exclaim most, night elves and tauren least.
-- The set phrases ("Ishnu-alah", "Aka'magosh", "Zog zog", "Que la Terre-mère...") are in those texts; those of the
-- skyborne, who have none in French yet, follow their English ones ("May the winds guide you"). The rest is ours.
-- No phonetic spelling beyond a few elisions: it must stay easy to read in the chat.

local V = {}
FRP.VOICES.fr = V

V.Dwarf = { accent = "worn",
manners = {
    { "et dit en roulant les r", nil, nil, "voice", voiced = true }, { "et lance d'une voix rocailleuse", nil, "mysterious", "voice", voiced = true }, { "et marmonne dans sa barbe", "beard", "jovial", "voice", voiced = true },
    { "et bougonne", nil, "jovial noble", "voice", voiced = true }, { "et dit avec l'accent de Forgefer", nil, "city", "voice", voiced = true },
},
speech = {
    greet = {
        { "Par ma barbe, de la visite !", "beard", "npc mysterious" }, { "Un salut de la montagne." }, { "Que la pierre soit solide sous tes pas.", "rough" }, { "Que la pierre soit solide sous vos pas.", nil, "rough" },
        { "Par la barbe de mon père, quelle journée !", "day", "mysterious" }, { "Solide comme la pierre, à ce que je vois.", nil, "npc" }, { "Il fait soif, par ici, non ?", nil, "noble" },
        { "Voilà quelqu'un qui a les pieds sur terre.", nil, "npc mysterious" }, { "Du roc, du feu et de la bonne compagnie, que demander de plus ?", nil, "mysterious" }, { "Les tunnels me manquent, pas les courants d'air.", "outdoors" },
        { "Ho ho, bien le bonjour !", "day", "mysterious" }, { "Bah, encore des têtes connues !", "known", "mysterious noble npc" }, { "Par la barbe de Muradin, quelle rencontre !", nil, "mysterious npc" },
        { "Une bière naine, ou à défaut, une bière.", "innkeeper" }, { "Ce fer-là a été bien battu.", "smith" }, { "Par mes ancêtres, il fait bon poser son sac.", nil, "rain snow sand mounted" },
    },
    present = {
        { "{me}, de Khaz Modan. Et fier[|e] de l'être." }, { "{me}, du peuple de la montagne." }, { "{me}. Tête dure et parole solide." }, { "{me}. Un nom taillé dans la roche." },
        { "{me}. Mes ancêtres ont creusé la moitié de Forgefer." }, { "{me}. Chez nous, un nom, ça se porte comme une armure." }, { "{me}. Si la montagne parlait, elle dirait du bien de moi.", nil, "noble mysterious" },
        { "{me}, de Forgefer. Le reste se raconte autour d'une chope.", nil, "mysterious" },
    },
    friend = {
        { "Par ma barbe, enfin !", "beard" }, { "La montagne était bien vide, ces temps-ci." }, { "J'ai gardé un tonneau rien que pour ce jour." }, { "Dans mes bras, et gare aux côtes !", nil, "noble mysterious mounted" }, { "L'amitié, c'est comme le bon fer. Ça tient." },
        { "Par le marteau de mes pères, quelle joie !", nil, "mysterious" }, { "Le feu est encore chaud, et la place aussi." }, { "Ah, ça fait du bien, une bonne bouille !", nil, "noble mysterious" },
        { "Bah ! J'étais même pas [inquiet|inquiète].", "rough" }, { "Un vrai compagnon, c'est plus rare que le mithril." },
    },
    toast = {
        { "À Khaz Modan !" }, { "À la barbe de nos pères !" }, { "Que le tonneau soit sans fond !" }, { "Une chope vide, c'est une injure aux ancêtres." }, { "Au feu, au fer et à la bière !" },
        { "Que nos barbes trempent dans la mousse !", "beard", "noble mysterious" }, { "À la pierre, qui nous a tout donné." }, { "Hic ! À quoi on trinque, déjà ?", "rough" },
        { "Première gorgée pour la montagne, le reste pour nous." }, { "Un tonneau plein, un cœur content !", nil, "mysterious" }, { "Au marteau, à l'enclume, et à la soif !", nil, "mysterious" },
    },
    battle = {
        { "Pour Khaz Modan !" }, { "La pierre ne recule pas. Moi non plus." }, { "Par le marteau de mes pères, en avant !" }, { "On va leur raboter le museau !", nil, "noble mysterious" }, { "Un nain ne plie pas, il frappe.", "selfman" },
        { "Le premier coup de marteau est toujours le meilleur." }, { "Ils vont se casser les dents sur la roche." }, { "Serrons les rangs. La montagne ne s'écroule pas." },
        { "Forgefer, avec moi !", nil, "mysterious" }, { "Tant qu'il reste un nain debout, ça tient." },
    },
    victory = {
        { "Khaz Modan tient toujours debout !" }, { "Du bon travail de [nain|naine]." }, { "Par ma barbe, ça secoue !", "beard", "noble mysterious" }, { "Ça vaut bien un tonneau." }, { "J'ai la tête plus dure qu'eux." },
        { "Forgefer peut être fière." }, { "Le roc est encore là. Eux, non." }, { "Ça mérite qu'on perce un fût !", nil, "noble mysterious" },
        { "Mes ancêtres ont dû entendre ça d'ici." }, { "Du solide, tout ça. Du solide." }, { "Bah ! Même pas mal.", nil, "noble mysterious" },
        { "Par la barbe de Magni, quelle mêlée !", nil, "mysterious" },
    },
    thanks = {
        { "Parole de [nain|naine], ce sera rendu." }, { "Chez les nains, on n'oublie jamais une dette." }, { "Merci. C'est gravé dans la pierre." }, { "Par ma barbe, merci !", "beard", "mysterious" }, { "Merci. Ça vaut bien une chope pleine.", nil, "innkeeper" },
        { "Merci. La montagne a bonne mémoire, et moi aussi." }, { "Merci. Ce geste vaut son pesant de mithril." }, { "Par mes ancêtres, merci." },
        { "Merci. Chez nous, ça s'appelle avoir bon cœur." },
    },
    farewell = {
        { "Que la route soit solide comme la pierre.", nil, "npc" }, { "Il y a toujours un feu et une chope, à Forgefer.", nil, "city" }, { "Que le fer soit chaud et la bière fraîche !" }, { "La montagne m'appelle." }, { "Barbe au vent, et droit devant !", "beard", "noble mysterious" },
        { "Que les ancêtres gardent la route." }, { "Les tunnels sont longs, mais ils mènent tous à une taverne.", nil, "mysterious" }, { "Pierre qui tient bon ne craint pas la route." },
        { "Au prochain tonneau !", nil, "noble mysterious" }, { "Le devoir m'attend, et la soupe aussi.", nil, "mysterious" },
    },
} }

V.Gnome = {
manners = {
    { "et débite à toute vitesse", nil, "noble mysterious", "voice", voiced = true }, { "et dit d'une petite voix claire", nil, nil, "voice", voiced = true }, { "et déclare d'un ton savant", nil, nil, "voice", voiced = true },
    { "et explique d'un ton pressé", nil, "mysterious", "voice", voiced = true }, { "et dit en comptant sur ses doigts", nil, "noble mysterious", "voice hand", voiced = true },
},
speech = {
    greet = {
        { "Par tous les boulons, quelle rencontre !", nil, "npc mysterious" }, { "{salutation}, si mon horloge dit vrai." }, { "Rien n'a explosé, aujourd'hui. C'est suspect.", nil, "morning" }, { "Fascinant. Vraiment fascinant." }, { "Rencontre prévue, à une minute près.", nil, "npc" },
        { "Stupéfiant ! Vraiment stupéfiant !", nil, "mysterious noble rough" }, { "Hé ! Oui, là, plus bas !", "tall", "noble mysterious" }, { "Euh… {salutation}. Voilà, c'est dit.", nil, "noble" },
        { "Une chance sur douze de se croiser ici. Remarquable.", nil, "npc" }, { "Ne pas toucher au bouton rouge. C'est une règle générale.", nil, "noble" }, { "Hauteur du plafond correcte. Bon début.", "inn" },
        { "Il me faudrait trois ressorts et une idée.", "merchant" }, { "Cette forge gagnerait à avoir un piston de plus.", "smith" }, { "Tiens, une variable que je n'avais pas prévue.", nil, "npc" },
    },
    present = {
        { "{me}, de Gnomeregan. C'est une longue histoire." }, { "{me}. Petite taille, grandes idées." }, { "{me}. Mon nom complet prendrait trop de temps." }, { "{me}. Et je n'ai encore rien fait exploser, aujourd'hui." },
        { "{me}. J'ai un plan, et un plan de secours." }, { "{me}, de Gnomeregan. Provisoirement ailleurs." }, { "{me}. La taille ne fait pas l'esprit, c'est mesuré." },
        { "{me}. Mes inventions marchent. Certaines courent." },
    },
    friend = {
        { "Mes calculs étaient justes !" }, { "J'ai amélioré trois choses depuis. Deux ont brûlé." }, { "Retrouvailles réussies du premier coup !" }, { "C'était noté dans mon carnet, à la page des bonnes nouvelles." },
        { "Oh ! Oh ! J'ai tellement de choses à raconter !", nil, "mysterious noble" }, { "Il faut absolument voir ma dernière invention !", nil, "mysterious" }, { "Il manquait une pièce au mécanisme. La voilà." },
        { "J'avais prévu ce retour, à deux jours près." }, { "J'ai une nouvelle invention. Elle ne mord presque plus." },
    },
    toast = {
        { "J'y ai ajouté un ingrédient. Un tout petit." }, { "À Gnomeregan, que nous reprendrons !" }, { "Au progrès, et aux seaux d'eau !" }, { "La dose exacte, au quart de goutte près." },
        { "Aux boulons bien serrés !", nil, "mysterious" }, { "À la science, et à ceux qui y survivent !" }, { "Un verre ne ment pas : il se vide." },
        { "Si ça fait des bulles, c'est normal. Je crois.", nil, "noble" }, { "À ce qui marche du premier coup, si ça existe." },
    },
    battle = {
        { "D'après mes calculs, nous avons une chance. Petite." }, { "Pour Gnomeregan !" }, { "Tout est sous contrôle. Presque tout." }, { "Attention, ça peut faire des étincelles." },
        { "Ça va être génial !", nil, "mysterious noble" }, { "Euh… quelqu'un a un plan ?", nil, "noble mysterious" }, { "Phase un : frapper. Phase deux : improviser." },
        { "Mon plan est parfait. Il reste à le suivre." }, { "Petite cible, grand avantage." }, { "Que personne ne marche sur mes outils." },
    },
    victory = {
        { "Résultat conforme aux prévisions !" }, { "À noter : frapper plus fort, la prochaine fois." }, { "Exactement comme sur mes plans. Ou presque." }, { "Rien de cassé ? Rien d'important, au moins ?" },
        { "Youhou ! Ça a marché !", nil, "mysterious noble" }, { "Mince. Je voulais essayer autre chose." }, { "Une réussite sur une tentative. Belle moyenne !", nil, "mysterious" },
        { "Je note tout, avant que ça refroidisse." }, { "Le plan a marché. Il faudra que je comprenne pourquoi." }, { "Moins de bruit que prévu. Je suis presque [déçu|déçue]." },
    },
    thanks = {
        { "Merci. C'est noté dans mon carnet." }, { "Merci mille fois. Mille deux fois, pour être [précis|précise]." }, { "Cela mérite une invention. Merci !" }, { "Merci. Je n'avais pas prévu tant de gentillesse." },
        { "Merci. Voilà qui améliore toutes mes moyennes." }, { "Oh, merci ! C'est… c'est vraiment gentil !", nil, "mysterious noble" }, { "Merci. Il me faut un carnet plus grand." },
        { "Merci. C'est l'engrenage qui manquait à ma journée." },
    },
    farewell = {
        { "Je file, j'ai laissé quelque chose sur le feu !" }, { "Mon horloge dit qu'il est l'heure." }, { "À la prochaine, sauf explosion." }, { "Il me reste trois inventions à finir avant ce soir.", "morning" },
        { "Euh… voilà. Au revoir, alors !", nil, "noble mysterious" }, { "Fin de l'échange. Très satisfaisant." }, { "Je pars à l'heure, avec trois secondes de retard." },
        { "Si quelque chose fait tic-tac, mieux vaut courir." }, { "Une idée m'attend, et les idées n'aiment pas attendre." },
    },
} }

V.NightElf = { accent = "unworn",
manners = {
    { "et dit avec l'accent de Teldrassil", nil, nil, "voice", voiced = true }, { "et dit d'une voix mélodieuse", nil, "rough", "voice", voiced = true },
    { "et dit lentement, comme on récite un poème", nil, "rough jovial", "voice", voiced = true }, { "et souffle un mot de darnassien, puis dit", nil, "rough jovial", "voice", voiced = true },
},
speech = {
    greet = {
        { "Ishnu-alah." }, { "Elune-adore." }, { "Ishnu-dal-dieb." }, { "Elune-adore. Les étoiles sont claires.", "night outdoors", "grim rain snow sand", nil, w = 2 }, { "La forêt salue ceux qui marchent sans bruit.", "woods" }, { "Ishnu-alah. Le siècle a été long." },
        { "Qu'Elune soit avec vous.", nil, "rough" }, { "Qu'Elune soit avec toi.", "rough" }, { "Par les étoiles, une âme amie.", "known" },
        { "Que la paix règne ici." }, { "J'ai vu tomber des chênes plus jeunes que moi.", nil, "noble npc" }, { "Ishnu-alah. Les feuilles parlent de vous.", nil, "rough npc" },
        { "Ishnu-alah. Rien ne presse sous les arbres.", "woods" }, { "Du jus de baie lunaire, si la maison en a.", "innkeeper" }, { "Elune-adore. Le vent vient de la forêt.", "woods outdoors" },
    },
    present = {
        { "Ishnu-alah. Je suis {me}." }, { "{me}, [fils|fille] des étoiles." }, { "{me}. Ce nom est plus vieux que bien des royaumes." }, { "{me}. Les miens marchent sous la lune." },
        { "Elune-adore. On me nomme {me}." }, { "{me}. J'ai gardé des bois qui n'existent plus." }, { "{me}. Dans ma langue, ce nom a trois sens.", nil, "rough" },
        { "{me}, de Teldrassil." },
    },
    friend = {
        { "Elune-adore, {target}." }, { "Entre nous, les années ne comptent pas." }, { "La lune m'avait annoncé ce retour." }, { "Ishnu-alah. La forêt était bien silencieuse." },
        { "Elune soit louée." }, { "Par les étoiles ! Quelle joie !", nil, "mysterious rough" }, { "Une saison sans amis dure mille ans." },
        { "Les vieilles racines tiennent toujours." }, { "Ishnu-alah. Même les hiboux s'inquiétaient." },
    },
    toast = {
        { "À Elune, et à sa lumière.", nil, "jovial" }, { "À la forêt, qui nous survivra." }, { "À ceux qui dorment sous les racines." }, { "Les vignes de Teldrassil font mieux. Mais buvons." },
        { "À la lune, et à ceux qui veillent sous elle." }, { "Aux dix mille ans passés, et au prochain verre." }, { "À Teldrassil, et à ses hautes branches." },
        { "Que ce verre soit aussi clair qu'un puits de lune." },
    },
    battle = {
        { "Qu'Elune guide nos coups." }, { "Pour Elune !" }, { "Andu-falah-dor !" }, { "Même la forêt sait se défendre." },
        { "La nuit combat avec les miens.", "night" }, { "Que nos pas soient silencieux, et nos coups sûrs." }, { "Elune, prête-nous ta lumière." },
        { "J'ai livré des guerres plus longues que leurs vies." }, { "Ils ont réveillé la forêt. Tant pis pour eux.", "woods" },
    },
    victory = {
        { "L'équilibre est rétabli." }, { "Qu'Elune leur accorde le repos." }, { "La lune a tout vu.", "night" }, { "J'ai connu des siècles plus calmes." },
        { "Que la forêt recouvre leurs traces.", "woods" }, { "Elune a veillé sur nous." }, { "Dix mille ans, et je n'aime toujours pas cela.", nil, "jovial" },
        { "Le silence revient. La forêt l'attendait.", "woods" }, { "Une feuille de plus est tombée. L'arbre tient." },
    },
    thanks = {
        { "Qu'Elune vous le rende.", nil, "rough" }, { "La lune se souviendra de ce geste. Merci." }, { "Elune sourit aux cœurs généreux. Merci." }, { "Merci. Un tel geste ne vieillit pas." },
        { "Merci. Dans mille ans, je m'en souviendrai encore." }, { "Merci. Ce geste a la douceur d'un clair de lune.", nil, "rough" }, { "Elune soit témoin de ma gratitude." },
        { "Merci. Les anciens arbres l'ont entendu." },
    },
    farewell = {
        { "Ande'thoras-ethil." }, { "Elune-adore." }, { "Que les étoiles éclairent la route.", nil, "npc" }, { "Ande'thoras-ethil. La lune nous réunira." },
        { "Adieu, et qu'Elune marche à vos côtés.", nil, "rough" }, { "Ishnu-dal-dieb." }, { "La lune connaît le chemin." },
        { "Un siècle ou deux, et nous en reparlerons." }, { "Elune-adore. Les bois m'attendent." }, { "Que l'ombre des arbres soit accueillante." },
    },
} }

V.Human = {
manners = {
    { "et dit avec l'accent de Hurlevent", nil, "city", "voice", voiced = true },
    { "et dit comme on parle à la ferme", "rough", nil, "voice", voiced = true }, { "et dit avec l'accent d'Elwynn", nil, "noble", "voice", voiced = true },
},
speech = {
    greet = {
        { "Que la Lumière vous garde.", nil, "rough" }, { "Par la Lumière, un visage aimable !", nil, "mysterious" }, { "Les temps sont durs, mais les gens restent bons.", nil, "mysterious" }, { "Encore une journée de gagnée.", "evening" }, { "Un salut de Hurlevent.", nil, "city" },
        { "Par la Lumière, il y a du monde sur les routes.", "outdoors" }, { "Bon sang, quelle journée.", "evening", "noble mysterious" }, { "Oyez ! De la compagnie !", nil, "noble mysterious npc" },
        { "Mon grand-père disait qu'un bonjour ne coûte rien." }, { "Une soupe chaude, et le roi n'est pas mon cousin.", "innkeeper", "noble" }, { "La garde veille, le royaume dort bien.", "guard" },
        { "Il fait meilleur ici que sur la route.", nil, "mysterious outdoors" },
    },
    present = {
        { "{me}, de Hurlevent." }, { "{me}. Un nom simple, pour une vie qui l'est moins." }, { "{me}, au service de l'Alliance.", nil, "mysterious" },
        { "{me}, d'une famille de la forêt d'Elwynn." }, { "{me}. Mon père portait déjà ce nom." }, { "{me}. Ni seigneur ni héros, mais toujours debout." },
        { "{me}, de Hurlevent. J'ai vu ses murs rebâtis." },
    },
    friend = {
        { "Par la Lumière, quelle joie !", nil, "mysterious" }, { "On vieillit, mais on tient bon." }, { "La Lumière fait bien les choses." },
        { "Le pain est meilleur quand on le partage." }, { "Par la Lumière, il était temps." }, { "Les bons amis valent mieux qu'un bon château." },
        { "Ma porte grince, mais elle est toujours ouverte." },
    },
    toast = {
        { "À Hurlevent !" }, { "Au roi, et à ceux qui paient la bière !", nil, "noble mysterious" }, { "Aux moissons, et aux jours de paix." },
        { "À ceux de la Marche de l'Ouest !" }, { "Aux nôtres, partis trop tôt." }, { "À la Lumière, et aux caves bien remplies !", nil, "mysterious" },
        { "À l'Alliance !" }, { "À la paye, quand elle arrive !", nil, "noble mysterious" },
    },
    battle = {
        { "Pour l'Alliance !" }, { "Pour Hurlevent !" }, { "Que la Lumière soit avec nous." },
        { "Boucliers hauts, et têtes froides." }, { "Pour le roi !", nil, "mysterious" }, { "J'ai une famille à revoir. Finissons vite." },
        { "Les humains tombent souvent, mais ils se relèvent." }, { "La Lumière nous regarde. Tenons bon." },
    },
    victory = {
        { "L'Alliance peut dormir tranquille." }, { "La Lumière était avec nous." }, { "On racontera cela au coin du feu." },
        { "Hurlevent tient toujours." }, { "Encore un jour de gagné sur la guerre." }, { "Par la Lumière, c'est fini." },
        { "Bon sang, on a réussi !", nil, "noble mysterious" }, { "On se compte, et on rentre au chaud." }, { "Ma mère n'en saura rien, c'est mieux ainsi.", nil, "noble" },
    },
    thanks = {
        { "Que la Lumière vous le rende.", nil, "rough selfpaladin" }, { "Merci. Ma mère disait de ne jamais oublier un bienfait." }, { "Par la Lumière, merci !" },
        { "Merci. Une main tendue vaut dix épées." }, { "Merci. Il en faudrait plus, des gens comme ça." }, { "Merci. La Lumière voit ces choses-là." },
        { "Merci. Cela me rappelle les gens de chez moi." },
    },
    farewell = {
        { "Que la Lumière éclaire la route.", nil, "npc" }, { "Hurlevent n'est jamais bien loin.", nil, "city" }, { "Prudence sur les chemins.", nil, "npc" }, { "Que la Lumière veille sur nous tous." },
        { "La route est longue, et la nuit tombe vite.", "evening" }, { "Que le blé soit haut et l'hiver court." }, { "Que la Lumière tienne la lanterne." },
        { "Les miens m'attendent." }, { "Adieu, et que la Lumière veille." }, { "Bonne route, et gare aux brigands.", nil, "npc mysterious" },
    },
} }

V.Orc = {
manners = {
    { "et gronde", nil, nil, "voice", voiced = true }, { "et lâche d'une voix rauque", nil, nil, "voice", voiced = true },
    { "et dit en montrant les crocs", nil, "noble", "voice", voiced = true }, { "et tranche", nil, "greet npc", "voice", voiced = true },
},
speech = {
    greet = {
        { "Throm-Ka." }, { "Lok'tar." }, { "Throm-Ka. Parlons franc.", nil, "mysterious" }, { "La force d'abord. Les politesses ensuite.", nil, "noble" }, { "Throm-Ka. Les ancêtres nous regardent." },
        { "Peu de mots, mais des vrais." }, { "Zog zog !", nil, "noble mysterious" }, { "Parle. Et vite.", "rough", "known" },
        { "Que les esprits nous accompagnent." }, { "Une poignée de main solide vaut un discours.", nil, "mysterious" }, { "Throm-Ka. Le sang est fort, ici.", nil, "npc" },
        { "De la viande, et pas trop cuite.", "innkeeper", "noble" }, { "Une bonne lame n'a pas besoin de dorures.", "smith" }, { "La poussière de Durotar me colle encore aux bottes." },
    },
    present = {
        { "Throm-Ka. Je suis {me}." }, { "{me}. Mes actes parleront pour moi." }, { "{me}. Mon clan, c'est la Horde." },
        { "{me}. Les miens ont connu les chaînes. Plus jamais." }, { "{me}, de Durotar." }, { "Lok'tar. {me}." },
        { "{me}. Je ne plie pas, je ne fuis pas." },
    },
    friend = {
        { "Throm-Ka, {target} !" }, { "Le clan est plus fort, à présent." }, { "Frères d'armes un jour, frères d'armes toujours.", "man selfman" }, { "Les ancêtres ont veillé sur nos routes." },
        { "Lok'tar ! Le feu de camp nous attend." }, { "Un ami de guerre vaut dix cousins." }, { "Bien. Il me manquait un bras solide." },
        { "La Horde rassemble toujours les siens." },
    },
    toast = {
        { "Lok'tar !" }, { "À la Horde !" }, { "Aux ancêtres, qui nous regardent boire." }, { "Au sang versé, et à l'honneur gardé." },
        { "À Orgrimmar !" }, { "À nos cicatrices." }, { "Au prochain combat, et au suivant !", nil, "mysterious" },
        { "À Durotar, sa poussière et son sang." }, { "On boit comme on se bat : jusqu'au bout." },
    },
    battle = {
        { "Lok'tar ogar !" }, { "Pour la Horde !" }, { "La victoire ou la mort." }, { "Qu'ils viennent. Je m'ennuyais." },
        { "Que le sang chante !", nil, "mysterious" }, { "Aujourd'hui est un bon jour pour se battre." }, { "Pas de quartier. Pas de recul." },
        { "Les ancêtres veulent du spectacle." }, { "Pour Orgrimmar !" },
    },
    victory = {
        { "Lok'tar !" }, { "L'honneur est sauf." }, { "Une belle bataille. Les ancêtres ont souri." }, { "La Horde est plus forte, ce soir.", "evening" }, { "Ils se sont bien battus. Nous, mieux." },
        { "Force et honneur." }, { "La Horde l'emporte !", nil, "mysterious" }, { "Un ennemi de moins, une histoire de plus." },
        { "Bon travail." }, { "Que leur mort soit chantée. Ils l'ont méritée." }, { "Mes bras en redemandent." },
    },
    thanks = {
        { "Merci. Sur mon honneur, je m'en souviendrai." }, { "Le clan n'oublie pas. Merci." }, { "Merci. C'est une dette d'honneur." },
        { "Merci. Chez les orcs, ça ne se dit pas deux fois." }, { "Merci. C'était un geste d'honneur." }, { "Merci. Au prochain combat, on sera deux.", nil, "npc" },
        { "Merci. Les ancêtres ont vu." },
    },
    farewell = {
        { "Aka'magosh." }, { "Que les ancêtres veillent." }, { "Force et honneur." },
        { "Que l'ennemi soit lent et la lame rapide." }, { "Le chemin est à nous." }, { "Que nos ancêtres soient toujours avec nous." },
        { "Lok'tar. Assez parlé.", nil, "noble" }, { "Que le tonnerre ouvre la route." }, { "La Horde m'appelle." },
    },
} }

V.Troll = { accent = "isles",
manners = {
    { "et lance d'une voix traînante", nil, nil, "voice", voiced = true }, { "et dit avec l'accent des îles", nil, nil, "voice", voiced = true },
    { "et ricane doucement avant de dire", nil, "noble", "voice", voiced = true }, { "et dit en traînant sur chaque mot", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Ça va bien, mec ?", "man", "noble npc" }, { "Taz'dingo !", nil, "mysterious" }, { "Les loas ont l'œil sur nous." }, { "Les esprits sont de bonne humeur, aujourd'hui.", nil, "night" }, { "Tout doux. On a le temps.", nil, "noble" },
        { "Le gris-gris a chauffé, ça veut dire bonne rencontre.", nil, "noble" }, { "Hé, salut, mec.", "man", "noble" }, { "Hé, l'ami, ça roule ?", "man", "noble npc" },
        { "Alors, quoi de neuf par ici ?" }, { "Il fait un temps à parler aux esprits." }, { "Rien ne presse, mec. Rien ne presse jamais.", "man", "noble" },
        { "Quelque chose qui pique, et beaucoup.", "innkeeper", "noble" }, { "Une belle tête à porter bonheur, ça.", nil, "noble npc" }, { "Les tambours disent du bien de cet endroit.", nil, "grim" },
    },
    present = {
        { "{me}. Les Darkspear, c'est ma famille." }, { "Moi, c'est {me}. Les loas me connaissent bien." }, { "Moi, c'est {me}, mec.", "man", "noble" },
        { "{me}, des Darkspear. Le vaudou, c'est de famille." }, { "{me}. Ma grand-mère l'a lu dans les os." }, { "{me}. Les esprits m'appellent autrement.", nil, "jovial" },
        { "Taz'dingo ! C'est {me} !", nil, "noble mysterious" },
    },
    friend = {
        { "Taz'dingo ! Quelle surprise !", nil, "mysterious" }, { "Les loas me l'avaient dit." }, { "Ça fait plaisir, mec !", "man", "noble" }, { "Les esprits t'aiment bien, on dirait.", "rough" }, { "Les esprits vous aiment bien, on dirait.", nil, "rough" },
        { "Les os l'avaient dit. Les os ont toujours raison." }, { "Les tambours vont jouer, ce soir.", "evening" }, { "Ah ouais ! Ça, c'est un bon présage.", nil, "noble mysterious" },
        { "Ça fait plaisir de voir un visage ami." }, { "On est de la même tribu, maintenant." },
    },
    toast = {
        { "Aux loas !" }, { "Une goutte pour les esprits, le reste pour nous." }, { "Ça, c'est du bon vaudou." }, { "Bois un coup, mec !", "man rough" },
        { "Aux Darkspear !" }, { "Un peu de feu dans le gosier, ça chasse les mauvais esprits." }, { "Aux ancêtres, qui ont soif aussi." },
        { "Ça sent le bon mélange, ça." }, { "Celui-là, même un mort le finirait !", nil, "noble mysterious" },
    },
    battle = {
        { "Taz'dingo !", nil, "mysterious" }, { "On va leur montrer du vaudou, du vrai." }, { "Les loas ont faim." }, { "Doucement, doucement… Et là, on frappe." },
        { "Les esprits sont de sortie." }, { "J'ai vu leurs os. Ils sont déjà cassés." }, { "Pour les Darkspear !", nil, "mysterious" },
        { "Le vaudou d'abord, les coups après." }, { "Le mauvais œil est sur eux." },
    },
    victory = {
        { "Taz'dingo ! Bien combattu !", nil, "mysterious" }, { "Le vaudou est avec nous." }, { "Les loas sont contents." }, { "Bien combattu, mec.", "man", "noble" },
        { "Les esprits ont bien mangé." }, { "Joli travail, mec.", "man", "noble" }, { "Le mauvais œil a fait son travail." },
        { "Les Darkspear savent encore se battre." }, { "C'était écrit dans les os." }, { "Tranquille. Tout ça, c'était tranquille.", nil, "noble" },
    },
    thanks = {
        { "Merci, mec.", "man", "noble" }, { "Que les loas rendent ça au centuple. Merci." }, { "Les esprits ont tout vu. Merci." }, { "Merci. Ça, c'est du bon vaudou." },
        { "Merci. Les bons gestes font les bons esprits." }, { "Merci. Ma tribu saura." }, { "Merci. Ça mérite un bon gris-gris." },
        { "Taz'dingo ! Merci !", nil, "mysterious" },
    },
    farewell = {
        { "Que les loas gardent l'œil ouvert." }, { "Les esprits veillent. Moi, je vais dormir.", "night" }, { "Méfiance avec le vaudou des autres." }, { "On se revoit, mec.", "man", "noble" }, { "Tranquille, hein. Toujours tranquille." },
        { "Que le mauvais œil regarde ailleurs." }, { "Les tambours m'appellent." }, { "Les esprits connaissent le chemin." },
        { "Doucement sur la route. Doucement.", nil, "npc" }, { "Que les esprits protègent ceux qui marchent." }, { "Que les loas soient de bonne humeur." },
    },
} }

V.Tauren = { accent = "calm",
manners = {
    { "et dit lentement", nil, nil, "voice", voiced = true }, { "et dit d'une voix profonde", nil, nil, "voice", voiced = true },
    { "et marque un long silence avant de dire", nil, nil, "voice", voiced = true }, { "et dit d'une voix grave et douce", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Que la Terre-mère vous garde.", nil, "rough" }, { "Que la Terre-mère te garde.", "rough" }, { "La Terre-mère sourit à cette rencontre." }, { "Le vent sent bon, aujourd'hui.", "outdoors", "grim night" }, { "Prenons le temps. L'herbe ne pousse pas plus vite." },
        { "An'she brille pour tous.", "day outdoors" }, { "Mu'sha veille sur nous.", "night outdoors" },
        { "Marchons en paix." }, { "Que vos ancêtres vous gardent.", nil, "rough" }, { "Que la paix et la patience soient avec nous." },
        { "Par les grands totems. Quelle rencontre.", nil, "npc" }, { "Les anciens disent qu'une rencontre est un cadeau." }, { "L'air est bon, et la terre est calme.", "outdoors", "grim" },
        { "Une tisane, et un siège solide.", "innkeeper" }, { "Ces bêtes se sentent en confiance.", "stables" }, { "La Terre-mère nous a menés au même endroit." },
    },
    present = {
        { "{me}. Mon peuple vit sous le ciel de Mulgore." }, { "{me}. Les anciens ont choisi ce nom." }, { "On m'a nommé[|e] {me}, un jour de grand vent." },
        { "{me}, des plaines de Mulgore." }, { "Que la terre entende mon nom : {me}." }, { "{me}. Je parle peu, mais j'écoute." },
        { "{me}. Mon totem marche avec moi." },
    },
    friend = {
        { "La Terre-mère fait bien les choses." }, { "Le cercle est de nouveau complet." }, { "Les anciens demandaient des nouvelles." }, { "Les sentiers se recroisent toujours." },
        { "Le feu est plus chaud à plusieurs." }, { "Que la Terre-mère soit louée." }, { "L'herbe a repoussé, depuis." },
        { "La Terre-mère a entendu mes prières." }, { "Asseyons-nous, et laissons venir les mots.", nil, "mounted" },
    },
    toast = {
        { "À la Terre-mère, qui nous nourrit." }, { "Aux plaines, et à ceux qui les parcourent." }, { "Buvons lentement. C'est meilleur." }, { "Aux ancêtres, et à leur patience." },
        { "À la pluie, et à ceux qui l'attendent." }, { "À l'herbe haute et au ciel ouvert." }, { "À Thunder Bluff." },
        { "Une gorgée pour la terre, une gorgée pour nous." },
    },
    battle = {
        { "Que la Terre-mère nous pardonne." }, { "Ma colère est lente à venir. La voici." }, { "Le sol va trembler." }, { "Droit devant, comme le kodo." },
        { "Que nos sabots ne tremblent pas.", "tauren" }, { "J'aurais préféré la paix." }, { "La montagne ne court pas. Elle écrase." },
        { "Que les ancêtres guident mon bras." }, { "Le troupeau charge." },
    },
    victory = {
        { "Que la terre reprenne ce qui est à elle." }, { "Honorons ce combat, puis oublions-le." }, { "Le calme est revenu. Écoutons-le." }, { "La Terre-mère nous a gardés debout." },
        { "Rendons grâce à la Terre-mère." }, { "Que leurs esprits trouvent la paix." }, { "Le vent emporte déjà la poussière.", "outdoors", "rain snow sand" },
        { "La force ne sert qu'à protéger." }, { "Respirons. C'est fini." },
    },
    thanks = {
        { "La Terre-mère n'oublie pas la bonté. Merci." }, { "Merci. Les anciens entendront parler de ce geste." }, { "La bonté revient toujours, comme les saisons. Merci." },
        { "Merci. Ce geste a planté une graine." }, { "Merci. La terre porte mieux ceux qui s'entraident." }, { "Que la Terre-mère rende cette bonté." },
        { "Merci. Mon cœur est grand, il a de la place pour ce souvenir." },
    },
    farewell = {
        { "Que la plaine soit douce sous nos sabots.", "tauren" }, { "Que la Terre-mère veille sur cette route.", nil, "npc" }, { "Les sentiers se recroisent toujours." }, { "Que l'herbe soit douce sous nos pas." },
        { "Que les pas soient légers, et le cœur aussi." }, { "La plaine est grande, mais on s'y retrouve." }, { "Que la Terre-mère nous réunisse." },
        { "Il est temps de reprendre le sentier." }, { "An'she montrera la route.", nil, "evening night" },
    },
} }

V.Scourge = { accent = "calm",
manners = {
    { "et dit d'une voix caverneuse", nil, nil, "voice", voiced = true }, { "et articule dans un craquement de mâchoire", nil, "noble", "voice", voiced = true },
    { "et dit sans remuer les lèvres", nil, "jovial", "voice", voiced = true }, { "et grince", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "La Dame noire observe." }, { "J'ai connu des tombes plus animées.", nil, "noble counter" }, { "Ne faites pas attention à l'odeur.", nil, "rough" }, { "Tiens, un vivant. Ça se fait rare.", "man", "undead npc known" }, { "Belle journée pour ne pas être mort. Pour certains.", "day", "noble rain snow sand" },
        { "Encore debout. Moi aussi, contre toute attente." }, { "Ah. Quelqu'un.", nil, "known companion" }, { "Merveilleux. De la compagnie." },
        { "Qu'est-ce que c'est, encore ?", "rough", "known companion" }, { "Il paraît que l'air est frais. Ou chaud. Je ne sais plus.", "outdoors" }, { "J'ai mis ma plus belle mâchoire pour sortir.", nil, "noble" },
        { "Une chambre sans soleil, et sans prêtre.", "innkeeper", "noble" }, { "On dort mieux à Fossoyeuse. Beaucoup mieux.", nil, "city" }, { "Rien de tel qu'une promenade, quand on a encore ses jambes.", "outdoors" },
    },
    present = {
        { "{me}. C'est ce que disait la pierre tombale." }, { "{me}, des Réprouvés." }, { "{me}. [Mort|Morte], mais bien [élevé|élevée]." },
        { "{me}. De mon vivant, c'était déjà mon nom." }, { "{me}. J'ai perdu beaucoup de choses, mais pas ce nom." }, { "{me}, de Fossoyeuse. On y dort très longtemps." },
        { "{me}. Ne cherchez pas mon pouls.", nil, "rough" },
    },
    friend = {
        { "Mon cœur battrait plus vite, s'il battait." }, { "Cela me réchauffe les os." }, { "Les vivants partent. Les vrais amis reviennent." },
        { "Rien ne pourrit moins vite qu'une vieille amitié." }, { "J'ai cru sentir un battement. C'était un ver.", nil, "noble" }, { "Même la mort ne nous a pas séparés. J'ai vérifié." },
        { "Enfin une raison de sortir de ma tombe." },
    },
    toast = {
        { "Tout passe à travers, mais c'est l'intention qui compte." }, { "À la Dame noire." }, { "À ma santé, ce qu'il en reste." }, { "Aux vivants. Cela leur passera." },
        { "À l'éternité. Elle est plus longue que prévu." }, { "À nos chers disparus. J'en suis." }, { "[Mort|Morte] ou [vif|vive], un verre reste un verre." },
        { "Je ne sens plus le goût, mais j'aime le geste." }, { "Aux Réprouvés." },
    },
    battle = {
        { "Mourir, je l'ai déjà fait. On s'en remet." }, { "Pour Sylvanas." }, { "Bientôt, ils seront des nôtres." }, { "Rien à perdre. Pas même la vie." },
        { "Je n'ai plus de sang à verser. Eux, si." }, { "La mort me connaît. Elle me laissera passer." }, { "Qu'ils visent bien, il me manque déjà des morceaux.", nil, "noble" },
        { "Pour les Réprouvés." }, { "Ils ont l'air pressés de me rejoindre." },
    },
    victory = {
        { "Les voilà bien calmes." }, { "Quelqu'un a vu mon doigt ? Il était là tout à l'heure.", nil, "noble" }, { "La Dame noire sera satisfaite." }, { "Quel gâchis. J'avais mis des gants propres." },
        { "Un peu de compagnie pour le cimetière." }, { "Décevant. J'espérais mieux." }, { "Rien senti. L'avantage d'être [mort|morte]." },
        { "Ils se relèveront peut-être. Cela arrive." }, { "La tombe a bon appétit." }, { "Il me reste toutes mes dents. Les trois." },
    },
    thanks = {
        { "Merci. Je l'emporterai dans ma prochaine tombe." }, { "Merci. Du fond de ce qui me sert de cœur." }, { "Merci. Même les morts ont de la mémoire." },
        { "Ah. Merci. C'est… inhabituel." }, { "Merci. Peu de vivants en feraient autant.", nil, "undead" }, { "Merci. J'en aurais la larme à l'œil, si j'en avais encore." },
        { "Merci. Ce sera gravé sur ma prochaine pierre." }, { "Merci. Il fait moins froid, tout à coup." },
    },
    farewell = {
        { "À bientôt. D'un côté ou de l'autre." }, { "Que la Dame noire veille sur nous." }, { "La tombe attendra." }, { "Je retourne à l'ombre. Le soleil m'abîme le teint.", "day outdoors", "grim rain snow sand" },
        { "Je m'en vais. En un seul morceau, si possible." }, { "On finit toujours par se retrouver. Six pieds plus bas." }, { "Que les vers patientent.", nil, "noble" },
        { "J'ai l'éternité devant moi, mais pas ce soir.", "evening" }, { "Fossoyeuse m'attend. Elle attend tout le monde." },
    },
} }

V.Skyborne = { accent = "unworn",
manners = {
    { "et dit d'une voix aérienne", nil, "rough", "voice", voiced = true }, { "et dit avec l'accent des hauteurs", nil, nil, "voice", voiced = true },
    { "et dit en cherchant un nuage du regard", nil, "mysterious rain snow sand", "voice", voiced = true }, { "et dit comme on parle au vent", nil, "rough", "voice", voiced = true },
},
speech = {
    greet = {
        { "Bon vent et ciel clair.", nil, "rain snow sand" }, { "L'air est bien lourd, ici-bas." }, { "Le vent m'avait parlé de cette rencontre.", "outdoors", "npc" }, { "Enfin quelqu'un qui garde les pieds sur terre.", nil, "mysterious" }, { "Je m'habitue doucement aux escaliers.", nil, "mysterious" }, { "On m'avait dit que les gens d'en bas étaient aimables.", nil, "mysterious" },
        { "Le ciel est d'humeur changeante.", "outdoors" }, { "Les coutumes d'ici sont pleines de surprises.", nil, "mysterious mounted" }, { "Les vents vous saluent.", nil, "rough" },
        { "Le sol est dur, mais les gens sont doux.", nil, "npc mysterious" }, { "Une fenêtre ouverte, et tout ira bien.", "inn" },
        { "Un lit près des toits, s'il en reste.", "innkeeper" }, { "Le vent souffle dans le bon sens." },
    },
    present = {
        { "{me}, de l'île de Zéphras." }, { "{me}. Je viens de plus haut que les nuages." }, { "{me}, du peuple du ciel." },
        { "{me}. Le vent a porté ce nom jusqu'ici." }, { "{me}. J'apprends encore les usages d'ici." }, { "{me}, de Zéphras. Mon île est loin d'ici, très loin." },
        { "{me}. Mes ancêtres ont signé un pacte avec le vent." },
    },
    friend = {
        { "Le vent a tourné du bon côté." }, { "Les vents ramènent toujours ceux qu'on attend." }, { "Même au-dessus des nuages, on parlait de ce retour." },
        { "Le ciel s'est éclairci d'un coup.", nil, "rain snow sand" }, { "J'ai demandé au vent des nouvelles. Il en a donné de bonnes." }, { "Une brise de chez moi ne ferait pas plus de bien." },
        { "Même les nuages se séparent, puis se retrouvent." },
    },
    toast = {
        { "Aux vents qui nous portent." }, { "À Zéphras, là-haut." }, { "À l'orage qui passe, et à ceux qui restent." },
        { "À l'altitude, et à ceux qui la supportent !", nil, "mysterious" }, { "Au premier vent du matin." }, { "Que nos soucis s'envolent." },
        { "À la pluie, vue d'en haut." }, { "Aux îles, et à ceux qui en tombent." },
    },
    battle = {
        { "Le vent se lève." }, { "Que la tempête parle pour nous." }, { "Frappons vite, comme l'éclair." }, { "Ils n'ont jamais vu le ciel se fâcher." },
        { "L'orage ne prévient pas deux fois." }, { "Que le vent soit avec nous." }, { "Pour Zéphras !", nil, "mysterious" },
        { "Un souffle, et ils tomberont." }, { "Le tonnerre suit toujours l'éclair." },
    },
    victory = {
        { "La tempête est passée." }, { "Le vent emportera leurs noms." }, { "Même le tonnerre s'est tu." },
        { "Le vent est retombé." }, { "Ils ont été balayés." }, { "L'éclair ne frappe qu'une fois. Cela suffit." },
        { "L'air est plus respirable, tout à coup." }, { "Zéphras entendra souffler cette histoire." },
    },
    thanks = {
        { "Les vents porteront ce geste loin. Merci." }, { "Merci. Mon cœur est plus léger." }, { "Merci. Le ciel a de la mémoire." },
        { "Merci. Voilà qui vaut un vent favorable." }, { "Merci. Que les vents s'en souviennent." }, { "Merci. Ce geste élève celui qui le fait.", nil, "rough" },
        { "Merci. Un tel cœur mériterait des ailes." },
    },
    farewell = {
        { "Que les vents soient favorables." }, { "Le vent m'appelle ailleurs." }, { "Un souffle nous réunira." }, { "Je retourne là où l'air est plus léger." },
        { "Que nul orage ne barre la route." }, { "Que les vents vous guident.", nil, "rough" }, { "Que les vents te guident.", "rough" }, { "Les vents de chez moi veillent sur les voyageurs." },
        { "Le vent tourne, et moi avec." }, { "Il suffit de lever les yeux pour penser à moi.", nil, "mysterious" }, { "Vent arrière, et nuages hauts." },
        { "Zéphras me manque. Je vais prendre un peu de hauteur." },
    },
} }

---------------------------------------------------------------- Accents

-- { pattern, replacement }, in order, on the speech with its markup and variables still in place. A space is put before
-- the speech, so that a leading space is the start of a word: "Puis-je" and "n'est-ce pas" are left alone.
local ISLES = { -- the "ne" goes; only the first "je" wears down, all of them would be tiring to read
    { " ([Jj])e ne ", " %1e " }, { " ([Jj])e n'", " %1'" }, { " ([Vv]ous) ne ", " %1 " }, { " ([Vv]ous) n'", " %1 " }, { " ([Oo]n) n'", " %1 " }, { " ([Ii]ls) ne ", " %1 " }, { " ([Ii]ls) n'", " %1 " },
    { " Vous avez ", " Z'avez " }, { " Vous êtes ", " Z'êtes " }, { " ne changez ", " changez " }, { " n'oubliez ", " oubliez " }, { " que ça ne s'est ", " que ça s'est " },
    { " ([Jj])e ([bcdfglmpqrstv][^'])", " %1'%2", 1 }, { " Cela ", " Ça " }, { " cela%f[%A]", " ça" }, { " Il y a ", " Y a " }, { " Il faut ", " Faut " }, { " Rien ne ", " Rien " },
}
local WORN = { { " petit", " p'tit" }, { " peut%-être", " p't-être" }, { " Voilà ", " V'là " }, { " voilà ", " v'là " } } -- the dwarves go further
for i, rule in ipairs(ISLES) do if not rule[2]:find("Z'") then table.insert(WORN, #WORN - 3, rule) end end
local LIGHT = { { " ([Jj])e ([bcdfglmpqrstv][^'])", " %1'%2", 1 } } -- a jovial dwarf: in the game most of them speak plainly
local UNWORN = { -- the rough tone, in the mouth of a people that never cuts its words short
    { ", hein ?%?", ", n'est-ce pas ?" }, { ", hein%.", "." },
    { " Je t'avais pas ", " Je ne t'avais pas " }, { " T'endors pas", " Ne t'endors pas" }, { " t'ont pas ", " ne t'ont pas " }, { " Tu m'as pas ", " Tu ne m'as pas " },
    { " T'([aeé]%S*) pas ", " Tu n'%1 pas " }, { ", t'([aeé]%S*) pas ", ", tu n'%1 pas " }, { " T'([ae]s) ", " Tu %1 " }, { " t'([ae]s) ", " tu %1 " },
    { " Y a que ", " Il n'y a que " }, { ", y a que ", ", il n'y a que " }, { " mort a pas ", " mort n'a pas " }, { " on y voit rien", " on n'y voit rien" }, { " T'arrives ", " Tu arrives " },
    { " Y a rien ", " Il n'y a rien " }, { " Y a ", " Il y a " }, { " Y en a ", " Il y en a " }, { " faut ", " il faut " }, { "([Ii]l) il faut ", "%1 faut " }, { " Faut pas ", " Il ne faut pas " }, { " Va falloir ", " Il va falloir " },
    { " Fait pas ", " Il ne fait pas " }, { " ([Jj])e (%S+) pas", " %1e ne %2 pas" }, { " J'suis pas ", " Je ne suis pas " }, { " J'(%S+) pas ", " Je n'%1 pas " }, { " J'ai même pas ", " Je n'ai même pas " }, { " j'ai qu'", " je n'ai qu'" },
    { " ([Cc])'est pas ", " %1e n'est pas " }, { " on va pas ", " on ne va pas " }, { " sont plus là", " ne sont plus là" }, { " se refuse pas", " ne se refuse pas" },
    { " qu'il me morde pas", " qu'il ne me morde pas" }, { " de pas ", " de ne pas " }, { " ([MT])e fais pas ", function(who) return " Ne " .. who:lower() .. "e fais pas " end },
    { " Mais va pas ", " Mais ne va pas " }, { " Et joue pas ", " Et ne joue pas " }, { " Dis rien ", " Ne dis rien " }, { " Touche à rien ", " Ne touche à rien " },
    { " Reste pas ", " Ne reste pas " }, { " Touche pas ", " Ne touche pas " }, { " Laisse pas ", " Ne laisse pas " }, { " Traîne pas ", " Ne traîne pas " }, { " Va pas ", " Ne va pas " },
    { " T'aurais ", " Tu aurais " }, { " T'en as ", " Tu en as " }, { " t'étais ", " tu étais " }, { " T'inquiète,", " Ne t'inquiète pas," },
    { ", y a ", ", il y a " }, { " soit jamais ", " ne soit jamais " },
}
local CALM = { { " !", "." } }
-- An accent only bears on these tones: a noble dwarf minds their language, and only the rough tone has words to mend.
FRP.ACCENTS.fr = {
    rules = { isles = ISLES, worn = WORN, light = LIGHT, unworn = UNWORN, calm = CALM },
    tones = { isles = { rough = true, jovial = true }, worn = { rough = true, jovial = "light" }, unworn = { rough = true },
        calm = { noble = true, rough = true, mysterious = true, jovial = true } },
}

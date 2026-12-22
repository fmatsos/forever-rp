local _, FRP = ...

-- How each people speaks (docs/conception.md 3.6), French only. The voice is that of the player's own character: it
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
    { "et dit en roulant les r", nil, nil, "voix", voiced = true }, { "et lance d'une voix rocailleuse", nil, "mysterious", "voix", voiced = true }, { "et marmonne dans sa barbe", "barbe", "jovial", "voix", voiced = true },
    { "et bougonne", nil, "jovial noble", "voix", voiced = true }, { "et dit avec l'accent de Forgefer", nil, "ville", "voix", voiced = true },
},
speech = {
    greet = {
        { "Par ma barbe, de la visite !", "barbe", "pnj mysterious" }, { "Un salut de la montagne." }, { "Que la pierre soit solide sous tes pas.", "rustre" }, { "Que la pierre soit solide sous vos pas.", nil, "rustre" },
        { "Par la barbe de mon père, quelle journée !", "jour", "mysterious" }, { "Solide comme la pierre, à ce que je vois.", nil, "pnj" }, { "Il fait soif, par ici, non ?", nil, "noble" },
        { "Voilà quelqu'un qui a les pieds sur terre.", nil, "pnj mysterious" }, { "Du roc, du feu et de la bonne compagnie, que demander de plus ?", nil, "mysterious" }, { "Les tunnels me manquent, pas les courants d'air.", "dehors" },
        { "Ho ho, bien le bonjour !", "jour", "mysterious" }, { "Bah, encore des têtes connues !", "connu", "mysterious noble pnj" }, { "Par la barbe de Muradin, quelle rencontre !", nil, "mysterious pnj" },
        { "Une bière naine, ou à défaut, une bière.", "aubergiste" }, { "Ce fer-là a été bien battu.", "forgeron" }, { "Par mes ancêtres, il fait bon poser son sac.", nil, "pluie neige sable monte" },
    },
    present = {
        { "{moi}, de Khaz Modan. Et fier[|e] de l'être." }, { "{moi}, du peuple de la montagne." }, { "{moi}. Tête dure et parole solide." }, { "{moi}. Un nom taillé dans la roche." },
        { "{moi}. Mes ancêtres ont creusé la moitié de Forgefer." }, { "{moi}. Chez nous, un nom, ça se porte comme une armure." }, { "{moi}. Si la montagne parlait, elle dirait du bien de moi.", nil, "noble mysterious" },
        { "{moi}, de Forgefer. Le reste se raconte autour d'une chope.", nil, "mysterious" },
    },
    friend = {
        { "Par ma barbe, enfin !", "barbe" }, { "La montagne était bien vide, ces temps-ci." }, { "J'ai gardé un tonneau rien que pour ce jour." }, { "Dans mes bras, et gare aux côtes !", nil, "noble mysterious monte" }, { "L'amitié, c'est comme le bon fer. Ça tient." },
        { "Par le marteau de mes pères, quelle joie !", nil, "mysterious" }, { "Le feu est encore chaud, et la place aussi." }, { "Ah, ça fait du bien, une bonne bouille !", nil, "noble mysterious" },
        { "Bah ! J'étais même pas [inquiet|inquiète].", "rustre" }, { "Un vrai compagnon, c'est plus rare que le mithril." },
    },
    toast = {
        { "À Khaz Modan !" }, { "À la barbe de nos pères !" }, { "Que le tonneau soit sans fond !" }, { "Une chope vide, c'est une injure aux ancêtres." }, { "Au feu, au fer et à la bière !" },
        { "Que nos barbes trempent dans la mousse !", "barbe", "noble mysterious" }, { "À la pierre, qui nous a tout donné." }, { "Hic ! À quoi on trinque, déjà ?", "rustre" },
        { "Première gorgée pour la montagne, le reste pour nous." }, { "Un tonneau plein, un cœur content !", nil, "mysterious" }, { "Au marteau, à l'enclume, et à la soif !", nil, "mysterious" },
    },
    battle = {
        { "Pour Khaz Modan !" }, { "La pierre ne recule pas. Moi non plus." }, { "Par le marteau de mes pères, en avant !" }, { "On va leur raboter le museau !", nil, "noble mysterious" }, { "Un nain ne plie pas, il frappe.", "moihomme" },
        { "Le premier coup de marteau est toujours le meilleur." }, { "Ils vont se casser les dents sur la roche." }, { "Serrons les rangs. La montagne ne s'écroule pas." },
        { "Forgefer, avec moi !", nil, "mysterious" }, { "Tant qu'il reste un nain debout, ça tient." },
    },
    victory = {
        { "Khaz Modan tient toujours debout !" }, { "Du bon travail de [nain|naine]." }, { "Par ma barbe, ça secoue !", "barbe", "noble mysterious" }, { "Ça vaut bien un tonneau." }, { "J'ai la tête plus dure qu'eux." },
        { "Forgefer peut être fière." }, { "Le roc est encore là. Eux, non." }, { "Ça mérite qu'on perce un fût !", nil, "noble mysterious" },
        { "Mes ancêtres ont dû entendre ça d'ici." }, { "Du solide, tout ça. Du solide." }, { "Bah ! Même pas mal.", nil, "noble mysterious" },
        { "Par la barbe de Magni, quelle mêlée !", nil, "mysterious" },
    },
    thanks = {
        { "Parole de [nain|naine], ce sera rendu." }, { "Chez les nains, on n'oublie jamais une dette." }, { "Merci. C'est gravé dans la pierre." }, { "Par ma barbe, merci !", "barbe", "mysterious" }, { "Merci. Ça vaut bien une chope pleine.", nil, "aubergiste" },
        { "Merci. La montagne a bonne mémoire, et moi aussi." }, { "Merci. Ce geste vaut son pesant de mithril." }, { "Par mes ancêtres, merci." },
        { "Merci. Chez nous, ça s'appelle avoir bon cœur." },
    },
    farewell = {
        { "Que la route soit solide comme la pierre.", nil, "pnj" }, { "Il y a toujours un feu et une chope, à Forgefer.", nil, "ville" }, { "Que le fer soit chaud et la bière fraîche !" }, { "La montagne m'appelle." }, { "Barbe au vent, et droit devant !", "barbe", "noble mysterious" },
        { "Que les ancêtres gardent la route." }, { "Les tunnels sont longs, mais ils mènent tous à une taverne.", nil, "mysterious" }, { "Pierre qui tient bon ne craint pas la route." },
        { "Au prochain tonneau !", nil, "noble mysterious" }, { "Le devoir m'attend, et la soupe aussi.", nil, "mysterious" },
    },
} }

V.Gnome = {
manners = {
    { "et débite à toute vitesse", nil, "noble mysterious", "voix", voiced = true }, { "et dit d'une petite voix claire", nil, nil, "voix", voiced = true }, { "et déclare d'un ton savant", nil, nil, "voix", voiced = true },
    { "et explique d'un ton pressé", nil, "mysterious", "voix", voiced = true }, { "et dit en comptant sur ses doigts", nil, "noble mysterious", "voix main", voiced = true },
},
speech = {
    greet = {
        { "Par tous les boulons, quelle rencontre !", nil, "pnj mysterious" }, { "{salutation}, si mon horloge dit vrai." }, { "Rien n'a explosé, aujourd'hui. C'est suspect.", nil, "matin" }, { "Fascinant. Vraiment fascinant." }, { "Rencontre prévue, à une minute près.", nil, "pnj" },
        { "Stupéfiant ! Vraiment stupéfiant !", nil, "mysterious noble rustre" }, { "Hé ! Oui, là, plus bas !", "grand", "noble mysterious" }, { "Euh… {salutation}. Voilà, c'est dit.", nil, "noble" },
        { "Une chance sur douze de se croiser ici. Remarquable.", nil, "pnj" }, { "Ne pas toucher au bouton rouge. C'est une règle générale.", nil, "noble" }, { "Hauteur du plafond correcte. Bon début.", "auberge" },
        { "Il me faudrait trois ressorts et une idée.", "marchand" }, { "Cette forge gagnerait à avoir un piston de plus.", "forgeron" }, { "Tiens, une variable que je n'avais pas prévue.", nil, "pnj" },
    },
    present = {
        { "{moi}, de Gnomeregan. C'est une longue histoire." }, { "{moi}. Petite taille, grandes idées." }, { "{moi}. Mon nom complet prendrait trop de temps." }, { "{moi}. Et je n'ai encore rien fait exploser, aujourd'hui." },
        { "{moi}. J'ai un plan, et un plan de secours." }, { "{moi}, de Gnomeregan. Provisoirement ailleurs." }, { "{moi}. La taille ne fait pas l'esprit, c'est mesuré." },
        { "{moi}. Mes inventions marchent. Certaines courent." },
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
        { "Je file, j'ai laissé quelque chose sur le feu !" }, { "Mon horloge dit qu'il est l'heure." }, { "À la prochaine, sauf explosion." }, { "Il me reste trois inventions à finir avant ce soir.", "matin" },
        { "Euh… voilà. Au revoir, alors !", nil, "noble mysterious" }, { "Fin de l'échange. Très satisfaisant." }, { "Je pars à l'heure, avec trois secondes de retard." },
        { "Si quelque chose fait tic-tac, mieux vaut courir." }, { "Une idée m'attend, et les idées n'aiment pas attendre." },
    },
} }

V.NightElf = { accent = "unworn",
manners = {
    { "et dit avec l'accent de Teldrassil", nil, nil, "voix", voiced = true }, { "et dit d'une voix mélodieuse", nil, "rustre", "voix", voiced = true },
    { "et dit lentement, comme on récite un poème", nil, "rustre jovial", "voix", voiced = true }, { "et souffle un mot de darnassien, puis dit", nil, "rustre jovial", "voix", voiced = true },
},
speech = {
    greet = {
        { "Ishnu-alah." }, { "Élune-adore." }, { "Ishnu-dal-dieb." }, { "Élune-adore. Les étoiles sont claires.", "nuit dehors", "sombre pluie neige sable", nil, w = 2 }, { "La forêt salue ceux qui marchent sans bruit.", "foret" }, { "Ishnu-alah. Le siècle a été long." },
        { "Qu'Élune soit avec vous.", nil, "rustre" }, { "Qu'Élune soit avec toi.", "rustre" }, { "Par les étoiles, une âme amie.", "connu" },
        { "Que la paix règne ici." }, { "J'ai vu tomber des chênes plus jeunes que moi.", nil, "noble pnj" }, { "Ishnu-alah. Les feuilles parlent de vous.", nil, "rustre pnj" },
        { "Ishnu-alah. Rien ne presse sous les arbres.", "foret" }, { "De l'eau de lune, si la maison en a.", "aubergiste" }, { "Élune-adore. Le vent vient de la forêt.", "foret dehors" },
    },
    present = {
        { "Ishnu-alah. Je suis {moi}." }, { "{moi}, [fils|fille] des étoiles." }, { "{moi}. Ce nom est plus vieux que bien des royaumes." }, { "{moi}. Les miens marchent sous la lune." },
        { "Élune-adore. On me nomme {moi}." }, { "{moi}. J'ai gardé des bois qui n'existent plus." }, { "{moi}. Dans ma langue, ce nom a trois sens.", nil, "rustre" },
        { "{moi}, de Teldrassil." },
    },
    friend = {
        { "Élune-adore, {cible}." }, { "Entre nous, les années ne comptent pas." }, { "La lune m'avait annoncé ce retour." }, { "Ishnu-alah. La forêt était bien silencieuse." },
        { "Élune soit louée." }, { "Par les étoiles ! Quelle joie !", nil, "mysterious rustre" }, { "Une saison sans amis dure mille ans." },
        { "Les vieilles racines tiennent toujours." }, { "Ishnu-alah. Même les hiboux s'inquiétaient." },
    },
    toast = {
        { "À Élune, et à sa lumière.", nil, "jovial" }, { "À la forêt, qui nous survivra." }, { "À ceux qui dorment sous les racines." }, { "Les vignes de Teldrassil font mieux. Mais buvons." },
        { "À la lune, et à ceux qui veillent sous elle." }, { "Aux dix mille ans passés, et au prochain verre." }, { "À Teldrassil, et à ses hautes branches." },
        { "Que ce verre soit aussi clair qu'un puits de lune." },
    },
    battle = {
        { "Qu'Élune guide nos coups." }, { "Pour Élune !" }, { "Andu-falah-dor !" }, { "Même la forêt sait se défendre." },
        { "La nuit combat avec les miens.", "nuit" }, { "Que nos pas soient silencieux, et nos coups sûrs." }, { "Élune, prête-nous ta lumière." },
        { "J'ai livré des guerres plus longues que leurs vies." }, { "Ils ont réveillé la forêt. Tant pis pour eux.", "foret" },
    },
    victory = {
        { "L'équilibre est rétabli." }, { "Qu'Élune leur accorde le repos." }, { "La lune a tout vu.", "nuit" }, { "J'ai connu des siècles plus calmes." },
        { "Que la forêt recouvre leurs traces.", "foret" }, { "Élune a veillé sur nous." }, { "Dix mille ans, et je n'aime toujours pas cela." },
        { "Le silence revient. La forêt l'attendait.", "foret" }, { "Une feuille de plus est tombée. L'arbre tient." },
    },
    thanks = {
        { "Qu'Élune vous le rende.", nil, "rustre" }, { "La lune se souviendra de ce geste. Merci." }, { "Élune sourit aux cœurs généreux. Merci." }, { "Merci. Un tel geste ne vieillit pas." },
        { "Merci. Dans mille ans, je m'en souviendrai encore." }, { "Merci. Ce geste a la douceur d'un clair de lune.", nil, "rustre" }, { "Élune soit témoin de ma gratitude." },
        { "Merci. Les anciens arbres l'ont entendu." },
    },
    farewell = {
        { "Ande'thoras-ethil." }, { "Élune-adore." }, { "Que les étoiles éclairent la route.", nil, "pnj" }, { "Ande'thoras-ethil. La lune nous réunira." },
        { "Adieu, et qu'Élune marche à vos côtés.", nil, "rustre" }, { "Ishnu-dal-dieb." }, { "La lune connaît le chemin." },
        { "Un siècle ou deux, et nous en reparlerons." }, { "Élune-adore. Les bois m'attendent." }, { "Que l'ombre des arbres soit accueillante." },
    },
} }

V.Human = {
manners = {
    { "et dit avec l'accent de Hurlevent", nil, "ville", "voix", voiced = true },
    { "et dit comme on parle à la ferme", "rustre", nil, "voix", voiced = true }, { "et dit avec l'accent d'Elwynn", nil, "noble", "voix", voiced = true },
},
speech = {
    greet = {
        { "Que la Lumière vous garde.", nil, "rustre" }, { "Par la Lumière, un visage aimable !", nil, "mysterious" }, { "Les temps sont durs, mais les gens restent bons.", nil, "mysterious" }, { "Encore une journée de gagnée.", "soir" }, { "Un salut de Hurlevent.", nil, "ville" },
        { "Par la Lumière, il y a du monde sur les routes.", "dehors" }, { "Bon sang, quelle journée.", "soir", "noble mysterious" }, { "Oyez ! De la compagnie !", nil, "noble mysterious pnj" },
        { "Mon grand-père disait qu'un bonjour ne coûte rien." }, { "Une soupe chaude, et le roi n'est pas mon cousin.", "aubergiste", "noble" }, { "La garde veille, le royaume dort bien.", "garde" },
        { "Il fait meilleur ici que sur la route.", nil, "mysterious dehors" },
    },
    present = {
        { "{moi}, de Hurlevent." }, { "{moi}. Un nom simple, pour une vie qui l'est moins." }, { "{moi}, au service de l'Alliance.", nil, "mysterious" },
        { "{moi}, d'une famille de la forêt d'Elwynn." }, { "{moi}. Mon père portait déjà ce nom." }, { "{moi}. Ni seigneur ni héros, mais toujours debout." },
        { "{moi}, de Hurlevent. J'ai vu ses murs rebâtis." },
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
        { "Que la Lumière vous le rende.", nil, "rustre moipaladin" }, { "Merci. Ma mère disait qu'un bienfait n'est jamais perdu." }, { "Par la Lumière, merci !" },
        { "Merci. Une main tendue vaut dix épées." }, { "Merci. Il en faudrait plus, des gens comme ça." }, { "Merci. La Lumière voit ces choses-là." },
        { "Merci. Cela me rappelle les gens de chez moi." },
    },
    farewell = {
        { "Que la Lumière éclaire la route.", nil, "pnj" }, { "Hurlevent n'est jamais bien loin.", nil, "ville" }, { "Prudence sur les chemins.", nil, "pnj" }, { "Que la Lumière veille sur nous tous." },
        { "La route est longue, et la nuit tombe vite.", "soir" }, { "Que le blé soit haut et l'hiver court." }, { "Que la Lumière tienne la lanterne." },
        { "Les miens m'attendent." }, { "Adieu, et que la Lumière veille." }, { "Bonne route, et gare aux brigands.", nil, "pnj mysterious" },
    },
} }

V.Orc = {
manners = {
    { "et gronde", nil, nil, "voix", voiced = true }, { "et lâche d'une voix rauque", nil, nil, "voix", voiced = true },
    { "et dit en montrant les crocs", nil, "noble", "voix", voiced = true }, { "et tranche", nil, "greet pnj", "voix", voiced = true },
},
speech = {
    greet = {
        { "Throm-Ka." }, { "Lok'tar." }, { "Throm-Ka. Parlons franc.", nil, "mysterious" }, { "La force d'abord. Les politesses ensuite.", nil, "noble" }, { "Throm-Ka. Les ancêtres nous regardent." },
        { "Peu de mots, mais des vrais." }, { "Zog zog !", nil, "noble mysterious" }, { "Parle. Et vite.", "rustre", "connu" },
        { "Que les esprits nous accompagnent." }, { "Une poignée de main solide vaut un discours.", nil, "mysterious" }, { "Throm-Ka. Le sang est fort, ici.", nil, "pnj" },
        { "De la viande, et pas trop cuite.", "aubergiste", "noble" }, { "Une bonne lame n'a pas besoin de dorures.", "forgeron" }, { "La poussière de Durotar me colle encore aux bottes." },
    },
    present = {
        { "Throm-Ka. Je suis {moi}." }, { "{moi}. Mes actes parleront pour moi." }, { "{moi}. Mon clan, c'est la Horde." },
        { "{moi}. Mes pères ont connu les chaînes. Pas moi." }, { "{moi}, de Durotar." }, { "Lok'tar. {moi}." },
        { "{moi}. Je ne plie pas, je ne fuis pas." },
    },
    friend = {
        { "Throm-Ka, {cible} !" }, { "Le clan est plus fort, à présent." }, { "Frères d'armes un jour, frères d'armes toujours.", "homme moihomme" }, { "Les ancêtres ont veillé sur nos routes." },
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
        { "Lok'tar !" }, { "L'honneur est sauf." }, { "Une belle bataille. Les ancêtres ont souri." }, { "La Horde est plus forte, ce soir.", "soir" }, { "Ils se sont bien battus. Nous, mieux." },
        { "Force et honneur." }, { "La Horde l'emporte !", nil, "mysterious" }, { "Un ennemi de moins, une histoire de plus." },
        { "Bon travail." }, { "Que leur mort soit chantée. Ils l'ont méritée." }, { "Mes bras en redemandent." },
    },
    thanks = {
        { "Merci. Sur mon honneur, je m'en souviendrai." }, { "Le clan n'oublie pas. Merci." }, { "Merci. C'est une dette d'honneur." },
        { "Merci. Un orc ne le dit pas deux fois." }, { "Merci. C'était un geste d'honneur." }, { "Merci. Au prochain combat, on sera deux.", nil, "pnj" },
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
    { "et lance d'une voix traînante", nil, nil, "voix", voiced = true }, { "et dit avec l'accent des îles", nil, nil, "voix", voiced = true },
    { "et ricane doucement avant de dire", nil, "noble", "voix", voiced = true }, { "et dit en traînant sur chaque mot", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Ça va bien, mec ?", "homme", "noble pnj" }, { "Taz'dingo !", nil, "mysterious" }, { "Les loas ont l'œil sur nous." }, { "Les esprits sont de bonne humeur, aujourd'hui.", nil, "nuit" }, { "Tout doux. On a le temps.", nil, "noble" },
        { "Le gris-gris a chauffé, ça veut dire bonne rencontre.", nil, "noble" }, { "Hé, salut, mec.", "homme", "noble" }, { "Hé, l'ami, ça roule ?", "homme", "noble pnj" },
        { "Alors, quoi de neuf par ici ?" }, { "Il fait un temps à parler aux esprits." }, { "Rien ne presse, mec. Rien ne presse jamais.", "homme", "noble" },
        { "Quelque chose qui pique, et beaucoup.", "aubergiste", "noble" }, { "Une belle tête à porter bonheur, ça.", nil, "noble pnj" }, { "Les tambours disent du bien de cet endroit.", nil, "sombre" },
    },
    present = {
        { "{moi}. Les Sombrelances, c'est ma famille." }, { "Moi, c'est {moi}. Les loas me connaissent bien." }, { "Moi, c'est {moi}, mec.", "homme", "noble" },
        { "{moi}, des Sombrelances. Le vaudou, c'est de famille." }, { "{moi}. Ma grand-mère l'a lu dans les os." }, { "{moi}. Les esprits m'appellent autrement.", nil, "jovial" },
        { "Taz'dingo ! C'est {moi} !", nil, "noble mysterious" },
    },
    friend = {
        { "Taz'dingo ! Quelle surprise !", nil, "mysterious" }, { "Les loas me l'avaient dit." }, { "Ça fait plaisir, mec !", "homme", "noble" }, { "Les esprits t'aiment bien, on dirait.", "rustre" }, { "Les esprits vous aiment bien, on dirait.", nil, "rustre" },
        { "Les os l'avaient dit. Les os ont toujours raison." }, { "Les tambours vont jouer, ce soir.", "soir" }, { "Ah ouais ! Ça, c'est un bon présage.", nil, "noble mysterious" },
        { "Ça fait plaisir de voir un visage ami." }, { "On est de la même tribu, maintenant." },
    },
    toast = {
        { "Aux loas !" }, { "Une goutte pour les esprits, le reste pour nous." }, { "Ça, c'est du bon vaudou." }, { "Bois un coup, mec !", "homme rustre" },
        { "Aux Sombrelances !" }, { "Un peu de feu dans le gosier, ça chasse les mauvais esprits." }, { "Aux ancêtres, qui ont soif aussi." },
        { "Ça sent le bon mélange, ça." }, { "Celui-là, même un mort le finirait !", nil, "noble mysterious" },
    },
    battle = {
        { "Taz'dingo !", nil, "mysterious" }, { "On va leur montrer du vaudou, du vrai." }, { "Les loas ont faim." }, { "Doucement, doucement… Et là, on frappe." },
        { "Les esprits sont de sortie." }, { "J'ai vu leurs os. Ils sont déjà cassés." }, { "Pour les Sombrelances !", nil, "mysterious" },
        { "Le vaudou d'abord, les coups après." }, { "Le mauvais œil est sur eux." },
    },
    victory = {
        { "Taz'dingo ! Bien combattu !", nil, "mysterious" }, { "Le vaudou est avec nous." }, { "Les loas sont contents." }, { "Bien combattu, mec.", "homme", "noble" },
        { "Les esprits ont bien mangé." }, { "Joli travail, mec.", "homme", "noble" }, { "Le mauvais œil a fait son travail." },
        { "Les Sombrelances savent encore se battre." }, { "C'était écrit dans les os." }, { "Tranquille. Tout ça, c'était tranquille.", nil, "noble" },
    },
    thanks = {
        { "Merci, mec.", "homme", "noble" }, { "Que les loas rendent ça au centuple. Merci." }, { "Les esprits ont tout vu. Merci." }, { "Merci. Ça, c'est du bon vaudou." },
        { "Merci. Les bons gestes font les bons esprits." }, { "Merci. Ma tribu saura." }, { "Merci. Ça mérite un bon gris-gris." },
        { "Taz'dingo ! Merci !", nil, "mysterious" },
    },
    farewell = {
        { "Que les loas gardent l'œil ouvert." }, { "Les esprits veillent. Moi, je vais dormir.", "nuit" }, { "Méfiance avec le vaudou des autres." }, { "On se revoit, mec.", "homme", "noble" }, { "Tranquille, hein. Toujours tranquille." },
        { "Que le mauvais œil regarde ailleurs." }, { "Les tambours m'appellent." }, { "Les esprits connaissent le chemin." },
        { "Doucement sur la route. Doucement.", nil, "pnj" }, { "Que les esprits protègent ceux qui marchent." }, { "Que les loas soient de bonne humeur." },
    },
} }

V.Tauren = { accent = "calm",
manners = {
    { "et dit lentement", nil, nil, "voix", voiced = true }, { "et dit d'une voix profonde", nil, nil, "voix", voiced = true },
    { "et marque un long silence avant de dire", nil, nil, "voix", voiced = true }, { "et dit d'une voix grave et douce", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Que la Terre-mère vous garde.", nil, "rustre" }, { "Que la Terre-mère te garde.", "rustre" }, { "La Terre-mère sourit à cette rencontre." }, { "Le vent sent bon, aujourd'hui.", "dehors", "sombre nuit" }, { "Prenons le temps. L'herbe ne pousse pas plus vite." },
        { "An'she brille pour tous.", "jour dehors" }, { "Mu'sha veille sur nous.", "nuit dehors" },
        { "Marchons en paix." }, { "Que vos ancêtres vous gardent.", nil, "rustre" }, { "Que la paix et la patience soient avec nous." },
        { "Par les grands totems. Quelle rencontre.", nil, "pnj" }, { "Les anciens disent qu'une rencontre est un cadeau." }, { "L'air est bon, et la terre est calme.", "dehors", "sombre" },
        { "Une tisane, et un siège solide.", "aubergiste" }, { "Ces bêtes se sentent en confiance.", "ecurie" }, { "La Terre-mère nous a menés au même endroit." },
    },
    present = {
        { "{moi}. J'ai grandi sous le ciel de Mulgore." }, { "{moi}. Les anciens ont choisi ce nom." }, { "On m'a nommé[|e] {moi}, un jour de grand vent." },
        { "{moi}, des plaines de Mulgore." }, { "Que la terre entende mon nom : {moi}." }, { "{moi}. Je parle peu, mais j'écoute." },
        { "{moi}. Mon totem marche avec moi." },
    },
    friend = {
        { "La Terre-mère fait bien les choses." }, { "Le cercle est de nouveau complet." }, { "Les anciens demandaient des nouvelles." }, { "Les sentiers se recroisent toujours." },
        { "Le feu est plus chaud à plusieurs." }, { "Que la Terre-mère soit louée." }, { "L'herbe a repoussé, depuis." },
        { "La Terre-mère a entendu mes prières." }, { "Asseyons-nous, et laissons venir les mots.", nil, "monte" },
    },
    toast = {
        { "À la Terre-mère, qui nous nourrit." }, { "Aux plaines, et à ceux qui les parcourent." }, { "Buvons lentement. C'est meilleur." }, { "Aux ancêtres, et à leur patience." },
        { "À la pluie, et à ceux qui l'attendent." }, { "À l'herbe haute et au ciel ouvert." }, { "Aux Pitons-du-Tonnerre." },
        { "Une gorgée pour la terre, une gorgée pour nous." },
    },
    battle = {
        { "Que la Terre-mère nous pardonne." }, { "Ma colère est lente à venir. La voici." }, { "Le sol va trembler." }, { "Droit devant, comme le kodo." },
        { "Que nos sabots ne tremblent pas.", "tauren" }, { "J'aurais préféré la paix." }, { "La montagne ne court pas. Elle écrase." },
        { "Que les ancêtres guident mon bras." }, { "Le troupeau charge." },
    },
    victory = {
        { "Que la terre reprenne ce qui est à elle." }, { "Honorons ce combat, puis oublions-le." }, { "Le calme est revenu. Écoutons-le." }, { "La Terre-mère nous a gardés debout." },
        { "Rendons grâce à la Terre-mère." }, { "Que leurs esprits trouvent la paix." }, { "Le vent emporte déjà la poussière.", "dehors", "pluie neige sable" },
        { "La force ne sert qu'à protéger." }, { "Respirons. C'est fini." },
    },
    thanks = {
        { "La Terre-mère n'oublie pas la bonté. Merci." }, { "Merci. Les anciens entendront parler de ce geste." }, { "La bonté revient toujours, comme les saisons. Merci." },
        { "Merci. Ce geste a planté une graine." }, { "Merci. La terre porte mieux ceux qui s'entraident." }, { "Que la Terre-mère rende cette bonté." },
        { "Merci. Mon cœur est grand, il a de la place pour ce souvenir." },
    },
    farewell = {
        { "Que la plaine soit douce sous nos sabots.", "tauren" }, { "Que la Terre-mère veille sur cette route.", nil, "pnj" }, { "Les sentiers se recroisent toujours." }, { "Que l'herbe soit douce sous nos pas." },
        { "Que les pas soient légers, et le cœur aussi." }, { "La plaine est grande, mais on s'y retrouve." }, { "Que la Terre-mère nous réunisse." },
        { "Il est temps de reprendre le sentier." }, { "An'she montrera la route.", nil, "soir nuit" },
    },
} }

V.Scourge = { accent = "calm",
manners = {
    { "et dit d'une voix caverneuse", nil, nil, "voix", voiced = true }, { "et articule dans un craquement de mâchoire", nil, "noble", "voix", voiced = true },
    { "et dit sans remuer les lèvres", nil, "jovial", "voix", voiced = true }, { "et grince", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "La Dame noire observe." }, { "J'ai connu des tombes plus animées.", nil, "noble comptoir" }, { "Ne faites pas attention à l'odeur.", nil, "rustre" }, { "Tiens, un vivant. Ça se fait rare.", "homme", "mort pnj connu" }, { "Belle journée pour ne pas être mort. Pour certains.", "jour", "noble pluie neige sable" },
        { "Encore debout. Moi aussi, contre toute attente." }, { "Ah. Quelqu'un.", nil, "connu ami" }, { "Merveilleux. De la compagnie." },
        { "Qu'est-ce que c'est, encore ?", "rustre", "connu ami" }, { "Il paraît que l'air est frais. Ou chaud. Je ne sais plus.", "dehors" }, { "J'ai mis ma plus belle mâchoire pour sortir.", nil, "noble" },
        { "Une chambre sans soleil, et sans prêtre.", "aubergiste", "noble" }, { "On dort mieux à Fossoyeuse. Beaucoup mieux.", nil, "ville" }, { "Rien de tel qu'une promenade, quand on a encore ses jambes.", "dehors" },
    },
    present = {
        { "{moi}. C'est ce que disait la pierre tombale." }, { "{moi}, des Réprouvés." }, { "{moi}. [Mort|Morte], mais bien [élevé|élevée]." },
        { "{moi}. De mon vivant, c'était déjà mon nom." }, { "{moi}. J'ai perdu beaucoup de choses, mais pas ce nom." }, { "{moi}, de Fossoyeuse. On y dort très longtemps." },
        { "{moi}. Ne cherchez pas mon pouls.", nil, "rustre" },
    },
    friend = {
        { "Mon cœur battrait plus vite, s'il battait." }, { "Cela me réchauffe les os." }, { "Les vivants partent. Les vrais amis reviennent." },
        { "Rien ne pourrit moins vite qu'une vieille amitié." }, { "J'ai cru sentir un battement. C'était un ver.", nil, "noble" }, { "Même la mort ne nous a pas séparés. J'ai vérifié." },
        { "Enfin une raison de sortir de ma tombe." },
    },
    toast = {
        { "Tout passe à travers, mais c'est l'intention qui compte." }, { "À la Dame noire." }, { "À ma santé, ce qu'il en reste." }, { "Aux vivants. Cela leur passera." },
        { "À l'éternité. Elle est plus longue que prévu." }, { "À nos chers disparus. J'en suis." }, { "Mort ou vif, un verre reste un verre." },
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
        { "Ah. Merci. C'est… inhabituel." }, { "Merci. Peu de vivants en feraient autant.", nil, "mort" }, { "Merci. J'en aurais la larme à l'œil, si j'en avais encore." },
        { "Merci. Ce sera gravé sur ma prochaine pierre." }, { "Merci. Il fait moins froid, tout à coup." },
    },
    farewell = {
        { "À bientôt. D'un côté ou de l'autre." }, { "Que la Dame noire veille sur nous." }, { "La tombe attendra." }, { "Je retourne à l'ombre. Le soleil m'abîme le teint.", "jour dehors", "sombre pluie neige sable" },
        { "Je m'en vais. En un seul morceau, si possible." }, { "On finit toujours par se retrouver. Six pieds plus bas." }, { "Que les vers patientent.", nil, "noble" },
        { "J'ai l'éternité devant moi, mais pas ce soir.", "soir" }, { "Fossoyeuse m'attend. Elle attend tout le monde." },
    },
} }

V.Skyborne = { accent = "unworn",
manners = {
    { "et dit d'une voix aérienne", nil, "rustre", "voix", voiced = true }, { "et dit avec l'accent des hauteurs", nil, nil, "voix", voiced = true },
    { "et dit en cherchant un nuage du regard", nil, "mysterious pluie neige sable", "voix", voiced = true }, { "et dit comme on parle au vent", nil, "rustre", "voix", voiced = true },
},
speech = {
    greet = {
        { "Bon vent et ciel clair.", nil, "pluie neige sable" }, { "L'air est bien lourd, ici-bas." }, { "Le vent m'avait parlé de cette rencontre.", "dehors", "pnj" }, { "Enfin quelqu'un qui garde les pieds sur terre.", nil, "mysterious" }, { "Je m'habitue doucement aux escaliers.", nil, "mysterious" }, { "On m'avait dit que les gens d'en bas étaient aimables.", nil, "mysterious" },
        { "Le ciel est d'humeur changeante.", "dehors" }, { "La marche, quelle drôle d'invention.", nil, "mysterious monte" }, { "Les vents vous saluent.", nil, "rustre" },
        { "Le sol est dur, mais les gens sont doux.", nil, "pnj mysterious" }, { "Une fenêtre ouverte, et tout ira bien.", "auberge" },
        { "Un lit près des toits, s'il en reste.", "aubergiste" }, { "Les esprits du vent soufflent dans le bon sens." },
    },
    present = {
        { "{moi}, de l'île de Zéphras." }, { "{moi}. Je viens de plus haut que les nuages." }, { "{moi}, du peuple du ciel." },
        { "{moi}. Le vent a porté ce nom jusqu'ici." }, { "{moi}. J'apprends encore à marcher sur la terre ferme." }, { "{moi}, de Zéphras. Il faut lever la tête pour voir mon île." },
        { "{moi}. Mes ancêtres ont signé un pacte avec le vent." },
    },
    friend = {
        { "Le vent a tourné du bon côté." }, { "Les vents ramènent toujours ceux qu'on attend." }, { "Même au-dessus des nuages, on parlait de ce retour." },
        { "Le ciel s'est éclairci d'un coup.", nil, "pluie neige sable" }, { "J'ai demandé au vent des nouvelles. Il en a donné de bonnes." }, { "Une brise de chez moi ne ferait pas plus de bien." },
        { "Même les nuages se séparent, puis se retrouvent." },
    },
    toast = {
        { "Aux vents qui nous portent." }, { "À Zéphras, là-haut." }, { "À l'orage qui passe, et à ceux qui restent." },
        { "À l'altitude, et à ceux qui la supportent !", nil, "mysterious" }, { "Au premier vent du matin." }, { "Que nos soucis s'envolent." },
        { "À la pluie, vue d'en haut." }, { "Aux îles, et à ceux qui en tombent." },
    },
    battle = {
        { "Le vent se lève." }, { "Que la tempête parle pour nous." }, { "Frappons vite, comme l'éclair." }, { "Ils n'ont jamais vu le ciel se fâcher." },
        { "L'orage ne prévient pas deux fois." }, { "Les esprits du vent sont avec nous." }, { "Pour Zéphras !", nil, "mysterious" },
        { "Un souffle, et ils tomberont." }, { "Le tonnerre suit toujours l'éclair." },
    },
    victory = {
        { "La tempête est passée." }, { "Le vent emportera leurs noms." }, { "Même le tonnerre s'est tu." },
        { "Le vent est retombé." }, { "Ils ont été balayés." }, { "L'éclair ne frappe qu'une fois. Cela suffit." },
        { "L'air est plus respirable, tout à coup." }, { "Zéphras entendra souffler cette histoire." },
    },
    thanks = {
        { "Les vents porteront ce geste loin. Merci." }, { "Merci. Mon cœur est plus léger." }, { "Merci. Le ciel a de la mémoire." },
        { "Merci. Voilà qui vaut un vent favorable." }, { "Merci. Que les esprits du vent s'en souviennent." }, { "Merci. Ce geste élève celui qui le fait.", nil, "rustre" },
        { "Merci. Un tel cœur mériterait des ailes." },
    },
    farewell = {
        { "Que les vents soient favorables." }, { "Le vent m'appelle ailleurs." }, { "Un souffle nous réunira." }, { "Je retourne là où l'air est plus léger." },
        { "Que nul orage ne barre la route." }, { "Que les vents vous guident.", nil, "rustre" }, { "Que les vents te guident.", "rustre" }, { "Les vents de chez moi veillent sur les voyageurs." },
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
    tones = { isles = { rustre = true, jovial = true }, worn = { rustre = true, jovial = "light" }, unworn = { rustre = true },
        calm = { noble = true, rustre = true, mysterious = true, jovial = true } },
}

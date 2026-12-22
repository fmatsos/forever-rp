local _, FRP = ...

-- How each people speaks (docs/conception.md 3.6), French only. The voice is that of the player's own character: it
-- changes what the generator puts between quotes, never the act, the names or the player's own lines.
--   speech   whole speeches of that people, by gesture (same format as Pieces.lua); an NPC gets the "greet" ones.
--            All tones share them: "vous" is kept from the rough tone and "tu" for it, with the tones as flags.
--   manners  the ways of speaking one hears: "et dit en roulant les r"
--   accent   what the people does to any speech: worn (dwarves), isles (trolls), unworn (elves), calm (no exclamation)
-- Sources: the client's French texts for the trolls ("mec", "J'viens vous aider"), the orcs ("Throm-Ka", "Lok'tar ogar")
-- and "Terre-Mère". The other phrases ("Ishnu-alah", "Aka'magosh", "An'she", "Dame noire"...) come from what is known of
-- Warcraft, not checked against the French client; those of the skyborne are ours.
-- No phonetic spelling beyond a few elisions: it must stay easy to read in the chat.

local V = {}
FRP.VOICES = { fr = V }

V.Dwarf = { accent = "worn",
manners = {
    { "et dit en roulant les r", nil, nil, "voix", voiced = true }, { "et lance d'une voix rocailleuse", nil, "mysterious", "voix", voiced = true }, { "et marmonne dans sa barbe", "barbe", "jovial", "voix", voiced = true },
},
speech = {
    greet = {
        { "Par ma barbe, de la visite !", "barbe", "pnj mysterious" }, { "Un salut de la montagne." }, { "Que la pierre soit solide sous tes pas.", "rustre" }, { "Que la pierre soit solide sous vos pas.", nil, "rustre" },
        { "Par la barbe de mon père, quelle journée !", "jour", "mysterious" }, { "Solide comme la pierre, à ce que je vois.", nil, "pnj" }, { "Il fait soif, par ici, non ?", nil, "noble" },
    },
    present = {
        { "{moi}, de Khaz Modan. Et fier[|e] de l'être." }, { "{moi}, du peuple de la montagne." }, { "{moi}. Tête dure et parole solide." }, { "{moi}. Un nom taillé dans la roche." },
    },
    friend = {
        { "Par ma barbe, enfin !", "barbe" }, { "La montagne était bien vide, ces temps-ci." }, { "J'ai gardé un tonneau rien que pour ce jour." }, { "Dans mes bras, et gare aux côtes !", nil, "noble mysterious monte" }, { "L'amitié, c'est comme le bon fer. Ça tient." },
    },
    toast = {
        { "À Khaz Modan !" }, { "À la barbe de nos pères !" }, { "Que le tonneau soit sans fond !" }, { "Une chope vide, c'est une injure aux ancêtres." }, { "Au feu, au fer et à la bière !" },
    },
    battle = {
        { "Pour Khaz Modan !" }, { "La pierre ne recule pas. Moi non plus." }, { "Par le marteau de mes pères, en avant !" }, { "On va leur raboter le museau !", nil, "noble mysterious" }, { "Un nain ne plie pas, il frappe.", "moihomme" },
    },
    victory = {
        { "Khaz Modan tient toujours debout !" }, { "Du bon travail de [nain|naine]." }, { "Par ma barbe, ça secoue !", "barbe", "noble mysterious" }, { "Ça vaut bien un tonneau." }, { "J'ai la tête plus dure qu'eux." },
    },
    thanks = {
        { "Parole de [nain|naine], ce sera rendu." }, { "Chez les nains, on n'oublie jamais une dette." }, { "Merci. C'est gravé dans la pierre." }, { "Par ma barbe, merci !", "barbe" }, { "Merci. Ça vaut bien une chope pleine.", nil, "aubergiste" },
    },
    farewell = {
        { "Que la route soit solide comme la pierre.", nil, "pnj" }, { "Il y a toujours un feu et une chope, à Forgefer.", nil, "ville" }, { "Que le fer soit chaud et la bière fraîche !" }, { "La montagne m'appelle." }, { "Barbe au vent, et droit devant !", "barbe", "noble mysterious" },
    },
} }

V.Gnome = {
manners = {
    { "et débite à toute vitesse", nil, "noble mysterious", "voix", voiced = true }, { "et dit d'une petite voix claire", nil, nil, "voix", voiced = true }, { "et précise d'un ton savant", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Par tous les boulons, quelle rencontre !", nil, "pnj mysterious" }, { "{salutation}. Si mon horloge est juste." }, { "Rien n'a explosé, aujourd'hui. C'est suspect.", nil, "matin" }, { "Fascinant. Vraiment fascinant." }, { "Rencontre prévue, à une minute près.", nil, "pnj" },
    },
    present = {
        { "{moi}, de Gnomeregan. C'est une longue histoire." }, { "{moi}. Petite taille, grandes idées." }, { "{moi}. Mon nom complet prendrait trop de temps." }, { "{moi}. Et je n'ai encore rien fait exploser, aujourd'hui." },
    },
    friend = {
        { "Mes calculs étaient justes !" }, { "J'ai amélioré trois choses depuis. Deux ont brûlé." }, { "Retrouvailles réussies du premier coup !" }, { "C'était noté dans mon carnet, à la page des bonnes nouvelles." },
    },
    toast = {
        { "J'y ai ajouté un ingrédient. Un tout petit." }, { "À Gnomeregan, que nous reprendrons !" }, { "Au progrès, et aux seaux d'eau !" }, { "La dose exacte, au quart de goutte près." },
    },
    battle = {
        { "D'après mes calculs, nous avons une chance. Petite." }, { "Pour Gnomeregan !" }, { "Tout est sous contrôle. Presque tout." }, { "Attention, ça peut faire des étincelles." },
    },
    victory = {
        { "Résultat conforme aux prévisions !" }, { "À noter : frapper plus fort, la prochaine fois." }, { "Exactement comme sur mes plans. Ou presque." }, { "Rien de cassé ? Rien d'important, au moins ?" },
    },
    thanks = {
        { "Merci. C'est noté dans mon carnet." }, { "Merci mille fois. Mille deux fois, pour être [précis|précise]." }, { "Cela mérite une invention. Merci !" }, { "Merci. Je n'avais pas prévu tant de gentillesse." },
    },
    farewell = {
        { "Je file, j'ai laissé quelque chose sur le feu !" }, { "Mon horloge dit qu'il est l'heure." }, { "À la prochaine, sauf explosion." }, { "Il me reste trois inventions à finir avant ce soir.", "matin" },
    },
} }

V.NightElf = { accent = "unworn",
manners = {
    { "et dit avec l'accent de Teldrassil", nil, nil, "voix", voiced = true }, { "et dit d'une voix mélodieuse", nil, "rustre", "voix", voiced = true },
},
speech = {
    greet = {
        { "Ishnu-alah." }, { "Élune-adore." }, { "Ishnu-dal-dieb." }, { "Élune-adore. Les étoiles sont claires.", "nuit dehors", "sombre", nil, w = 2 }, { "La forêt salue ceux qui marchent sans bruit.", "foret" }, { "Ishnu-alah. Le siècle a été long." },
    },
    present = {
        { "Ishnu-alah. Je suis {moi}." }, { "{moi}, [fils|fille] des étoiles." }, { "{moi}. Ce nom est plus vieux que bien des royaumes." }, { "{moi}. Les miens marchent sous la lune." },
    },
    friend = {
        { "Élune-adore, {cible}." }, { "Entre nous, les années ne comptent pas." }, { "La lune m'avait annoncé ce retour." }, { "Ishnu-alah. La forêt était bien silencieuse." },
    },
    toast = {
        { "À Élune, et à sa lumière.", nil, "jovial" }, { "À la forêt, qui nous survivra." }, { "À ceux qui dorment sous les racines." }, { "Les vignes de Teldrassil font mieux. Mais buvons." },
    },
    battle = {
        { "Qu'Élune guide nos coups." }, { "Pour Élune !" }, { "Andu-falah-dor !" }, { "Même la forêt sait se défendre." },
    },
    victory = {
        { "L'équilibre est rétabli." }, { "Qu'Élune leur accorde le repos." }, { "La lune a tout vu.", "nuit" }, { "J'ai connu des siècles plus calmes." },
    },
    thanks = {
        { "Qu'Élune vous le rende.", nil, "rustre" }, { "La lune se souviendra de ce geste. Merci." }, { "Élune sourit aux cœurs généreux. Merci." }, { "Merci. Un tel geste ne vieillit pas." },
    },
    farewell = {
        { "Ande'thoras-ethil." }, { "Élune-adore." }, { "Que les étoiles éclairent la route.", nil, "pnj" }, { "Ande'thoras-ethil. La lune nous réunira." },
    },
} }

V.Human = {
manners = {
    { "et dit avec l'accent de Hurlevent", nil, "ville", "voix", voiced = true },
},
speech = {
    greet = {
        { "Que la Lumière vous garde.", nil, "rustre" }, { "Par la Lumière, un visage aimable !", nil, "mysterious" }, { "Les temps sont durs, mais les gens restent bons.", nil, "mysterious" }, { "Encore une journée de gagnée.", "soir" }, { "Un salut de Hurlevent.", nil, "ville" },
    },
    present = {
        { "{moi}, de Hurlevent." }, { "{moi}. Un nom simple, pour une vie qui l'est moins." }, { "{moi}, au service de l'Alliance.", nil, "mysterious" },
    },
    friend = {
        { "Par la Lumière, quelle joie !", nil, "mysterious" }, { "On vieillit, mais on tient bon." }, { "La Lumière fait bien les choses." },
    },
    toast = {
        { "À Hurlevent !" }, { "Au roi, et à ceux qui paient la bière !", nil, "noble mysterious" }, { "Aux moissons, et aux jours de paix." },
    },
    battle = {
        { "Pour l'Alliance !" }, { "Pour Hurlevent !" }, { "Que la Lumière soit avec nous." },
    },
    victory = {
        { "L'Alliance peut dormir tranquille." }, { "La Lumière était avec nous." }, { "On racontera cela au coin du feu." },
    },
    thanks = {
        { "Que la Lumière vous le rende.", nil, "rustre moipaladin" }, { "Merci. Ma mère disait qu'un bienfait n'est jamais perdu." }, { "Par la Lumière, merci !" },
    },
    farewell = {
        { "Que la Lumière éclaire la route.", nil, "pnj" }, { "Hurlevent n'est jamais bien loin.", nil, "ville" }, { "Prudence sur les chemins.", nil, "pnj" }, { "Que la Lumière veille sur nous tous." },
    },
} }

V.Orc = {
manners = {
    { "et gronde", nil, nil, "voix", voiced = true }, { "et lâche d'une voix rauque", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Throm-Ka." }, { "Lok'tar." }, { "Throm-Ka. Parlons franc.", nil, "mysterious" }, { "La force d'abord. Les politesses ensuite.", nil, "noble" }, { "Throm-Ka. Les ancêtres nous regardent." },
    },
    present = {
        { "Throm-Ka. Je suis {moi}." }, { "{moi}. Mes actes parleront pour moi." }, { "{moi}. Mon clan, c'est la Horde." },
    },
    friend = {
        { "Throm-Ka, {cible} !" }, { "Le clan est plus fort, à présent." }, { "Frères d'armes un jour, frères d'armes toujours.", "homme moihomme" }, { "Les ancêtres ont veillé sur nos routes." },
    },
    toast = {
        { "Lok'tar !" }, { "À la Horde !" }, { "Aux ancêtres, qui nous regardent boire." }, { "Au sang versé, et à l'honneur gardé." },
    },
    battle = {
        { "Lok'tar ogar !" }, { "Pour la Horde !" }, { "La victoire ou la mort." }, { "Qu'ils viennent. Je m'ennuyais." },
    },
    victory = {
        { "Lok'tar !" }, { "L'honneur est sauf." }, { "Une belle bataille. Les ancêtres ont souri." }, { "La Horde est plus forte, ce soir.", "soir" }, { "Ils se sont bien battus. Nous, mieux." },
    },
    thanks = {
        { "Merci. Sur mon honneur, je m'en souviendrai." }, { "Le clan n'oublie pas. Merci." }, { "Merci. C'est une dette d'honneur." },
    },
    farewell = {
        { "Aka'magosh." }, { "Lok'tar ogar." }, { "Que les ancêtres veillent." }, { "Force et honneur." },
    },
} }

V.Troll = { accent = "isles",
manners = {
    { "et lance d'une voix traînante", nil, nil, "voix", voiced = true }, { "et dit avec l'accent des îles", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Ça va bien, mec ?", "homme", "noble pnj" }, { "Taz'dingo !", nil, "mysterious" }, { "Les loas ont l'œil sur nous." }, { "Les esprits sont de bonne humeur, aujourd'hui.", nil, "nuit" }, { "Tout doux. On a le temps." },
    },
    present = {
        { "{moi}. Les Sombrelances, c'est ma famille." }, { "Moi, c'est {moi}. Les loas me connaissent bien." }, { "Moi, c'est {moi}, mec.", "homme", "noble" },
    },
    friend = {
        { "Taz'dingo ! Quelle surprise !", nil, "mysterious" }, { "Les loas me l'avaient dit." }, { "Ça fait plaisir, mec !", "homme", "noble" }, { "Les esprits t'aiment bien, on dirait.", "rustre" }, { "Les esprits vous aiment bien, on dirait.", nil, "rustre" },
    },
    toast = {
        { "Aux loas !" }, { "Une goutte pour les esprits, le reste pour nous." }, { "Ça, c'est du bon vaudou." }, { "Bois un coup, mec !", "homme rustre" },
    },
    battle = {
        { "Taz'dingo !", nil, "mysterious" }, { "On va leur montrer du vaudou, du vrai." }, { "Les loas ont faim." }, { "Doucement, doucement… Et là, on frappe." },
    },
    victory = {
        { "Taz'dingo ! Bien combattu !", nil, "mysterious" }, { "Le vaudou est avec nous." }, { "Les loas sont contents." }, { "Bien combattu, mec.", "homme", "noble" },
    },
    thanks = {
        { "Merci, mec.", "homme", "noble" }, { "Que les loas rendent ça au centuple. Merci." }, { "Les esprits ont tout vu. Merci." }, { "Merci. Ça, c'est du bon vaudou." },
    },
    farewell = {
        { "Que les loas gardent l'œil ouvert." }, { "Les esprits veillent. Moi, je vais dormir.", "nuit" }, { "Méfiance avec le vaudou des autres." }, { "On se revoit, mec.", "homme", "noble" }, { "Tranquille, hein. Toujours tranquille." },
    },
} }

V.Tauren = { accent = "calm",
manners = {
    { "et dit lentement", nil, nil, "voix", voiced = true }, { "et dit d'une voix profonde", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Que la Terre-Mère vous garde.", nil, "rustre" }, { "Que la Terre-Mère te garde.", "rustre" }, { "La Terre-Mère sourit à cette rencontre." }, { "Le vent sent bon, aujourd'hui.", "dehors", "sombre nuit" }, { "Prenons le temps. L'herbe ne pousse pas plus vite." },
        { "An'she brille pour tous.", "jour dehors" }, { "Mu'sha veille sur nous.", "nuit dehors" },
    },
    present = {
        { "{moi}. J'ai grandi sous le ciel de Mulgore." }, { "{moi}. Les anciens ont choisi ce nom." }, { "On m'a nommé[|e] {moi}, un jour de grand vent." },
    },
    friend = {
        { "La Terre-Mère fait bien les choses." }, { "Le cercle est de nouveau complet." }, { "Les anciens demandaient des nouvelles." }, { "Les sentiers se recroisent toujours." },
    },
    toast = {
        { "À la Terre-Mère, qui nous nourrit." }, { "Aux plaines, et à ceux qui les parcourent." }, { "Buvons lentement. C'est meilleur." }, { "Aux ancêtres, et à leur patience." },
    },
    battle = {
        { "Que la Terre-Mère nous pardonne." }, { "Ma colère est lente à venir. La voici." }, { "Le sol va trembler." }, { "Droit devant, comme le kodo." },
    },
    victory = {
        { "Que la terre reprenne ce qui est à elle." }, { "Honorons ceux qui sont tombés." }, { "Le calme est revenu. Écoutons-le." }, { "La Terre-Mère nous a gardés debout." },
    },
    thanks = {
        { "La Terre-Mère n'oublie pas la bonté. Merci." }, { "Merci. Les anciens sauront ce geste." }, { "La bonté revient toujours, comme les saisons. Merci." },
    },
    farewell = {
        { "Que le vent soit favorable." }, { "Que la Terre-Mère veille sur cette route.", nil, "pnj" }, { "Les sentiers se recroisent toujours." }, { "Que l'herbe soit douce sous nos pas." },
    },
} }

V.Scourge = { accent = "calm",
manners = {
    { "et dit d'une voix caverneuse", nil, nil, "voix", voiced = true }, { "et articule dans un craquement de mâchoire", nil, "noble", "voix", voiced = true },
},
speech = {
    greet = {
        { "La Dame noire observe." }, { "J'ai connu des tombes plus animées.", nil, "noble comptoir" }, { "Ne faites pas attention à l'odeur.", nil, "rustre" }, { "Tiens, un vivant. Ça se fait rare.", "homme", "mort pnj connu" }, { "Belle journée pour ne pas être mort. Pour certains.", "jour", "noble" },
    },
    present = {
        { "{moi}. C'est ce que disait la pierre tombale." }, { "{moi}, des Réprouvés." }, { "{moi}. [Mort|Morte], mais bien [élevé|élevée]." },
    },
    friend = {
        { "Mon cœur battrait plus vite, s'il battait." }, { "Cela me réchauffe les os." }, { "Les vivants partent. Les vrais amis reviennent." },
    },
    toast = {
        { "Tout passe à travers, mais c'est l'intention qui compte." }, { "À la Dame noire." }, { "À ma santé, ce qu'il en reste." }, { "Aux vivants. Cela leur passera." },
    },
    battle = {
        { "Mourir, je l'ai déjà fait. On s'en remet." }, { "Pour Sylvanas." }, { "Bientôt, ils seront des nôtres." }, { "Rien à perdre. Pas même la vie." },
    },
    victory = {
        { "Les voilà bien calmes." }, { "Quelqu'un a vu mon doigt ? Il était là tout à l'heure.", nil, "noble" }, { "La Dame noire sera satisfaite." }, { "Quel gâchis. Ils étaient encore frais." },
    },
    thanks = {
        { "Merci. Je l'emporterai dans ma prochaine tombe." }, { "Merci. Du fond de ce qui me sert de cœur." }, { "Merci. Même les morts ont de la mémoire." },
    },
    farewell = {
        { "À bientôt. D'un côté ou de l'autre." }, { "Que la Dame noire veille sur nous." }, { "La tombe attendra." }, { "Je retourne à l'ombre. Le soleil m'abîme le teint.", "jour dehors", "sombre" },
    },
} }

V.Skyborne = { accent = "unworn",
manners = {
    { "et dit d'une voix aérienne", nil, "rustre", "voix", voiced = true }, { "et dit avec l'accent des hauteurs", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Bon vent et ciel clair." }, { "Que les vents vous portent.", nil, "rustre" }, { "Que les vents te portent.", "rustre" }, { "L'air est bien lourd, ici-bas." }, { "Le vent m'avait parlé de cette rencontre.", "dehors", "pnj" },
    },
    present = {
        { "{moi}, de l'île de Zéphras." }, { "{moi}. Je viens de plus haut que les nuages." }, { "{moi}, du peuple du ciel." },
    },
    friend = {
        { "Le vent a tourné du bon côté." }, { "Les vents ramènent toujours ceux qu'on attend." }, { "Même au-dessus des nuages, on parlait de ce retour." },
    },
    toast = {
        { "Aux vents qui nous portent." }, { "À Zéphras, là-haut." }, { "À l'orage qui passe, et à ceux qui restent." },
    },
    battle = {
        { "Le vent se lève." }, { "Que la tempête parle pour nous." }, { "Frappons vite, comme l'éclair." }, { "Ils n'ont jamais vu le ciel se fâcher." },
    },
    victory = {
        { "La tempête est passée." }, { "Le vent emportera leurs noms." }, { "Même le tonnerre s'est tu." },
    },
    thanks = {
        { "Les vents porteront ce geste loin. Merci." }, { "Merci. Mon cœur est plus léger." }, { "Merci. Le ciel a de la mémoire." },
    },
    farewell = {
        { "Que les vents soient favorables." }, { "Le vent m'appelle ailleurs." }, { "Un souffle nous réunira." }, { "Je retourne là où l'air est plus léger." },
    },
} }

---------------------------------------------------------------- Accents

-- { pattern, replacement }, in order, on the speech with its markup and variables still in place. A space is put before
-- the speech, so that a leading space is the start of a word: "Puis-je" and "n'est-ce pas" are left alone.
local ISLES = { -- the "ne" goes; only the first "je" wears down, all of them would be tiring to read
    { " ([Jj])e ne ", " %1e " }, { " ([Jj])e n'", " %1'" }, { " ([Vv]ous) ne ", " %1 " }, { " ([Vv]ous) n'", " %1 " }, { " ([Oo]n) n'", " %1 " }, { " ([Ii]ls) ne ", " %1 " }, { " ([Ii]ls) n'", " %1 " },
    { " ne changez ", " changez " }, { " n'oubliez ", " oubliez " }, { " que ça ne s'est ", " que ça s'est " },
    { " ([Jj])e ([bcdfglmpqrstv][^'])", " %1'%2", 1 }, { " Cela ", " Ça " }, { " cela%f[%A]", " ça" }, { " Il y a ", " Y a " }, { " Il faut ", " Faut " },
}
local WORN = { { " petit", " p'tit" }, { " peut%-être", " p't-être" }, { " Voilà ", " V'là " }, { " voilà ", " v'là " } } -- the dwarves go further
for i, rule in ipairs(ISLES) do table.insert(WORN, i, rule) end
local UNWORN = { -- the rough tone, in the mouth of a people that never cuts its words short
    { ", hein ?%?", ", n'est-ce pas ?" }, { ", hein%.", "." },
    { " Je t'avais pas ", " Je ne t'avais pas " }, { " T'endors pas", " Ne t'endors pas" }, { " t'ont pas ", " ne t'ont pas " }, { " Tu m'as pas ", " Tu ne m'as pas " },
    { " T'([aeé]%S*) pas ", " Tu n'%1 pas " }, { ", t'([aeé]%S*) pas ", ", tu n'%1 pas " }, { " T'([ae]s) ", " Tu %1 " }, { " t'([ae]s) ", " tu %1 " },
    { " Y a rien ", " Il n'y a rien " }, { " Y a ", " Il y a " }, { " Y en a ", " Il y en a " }, { " faut ", " il faut " }, { " Faut pas ", " Il ne faut pas " }, { " Va falloir ", " Il va falloir " },
    { " Fait pas ", " Il ne fait pas " }, { " ([Jj])e (%S+) pas", " %1e ne %2 pas" }, { " J'suis pas ", " Je ne suis pas " }, { " J'(%S+) pas ", " Je n'%1 pas " }, { " J'ai même pas ", " Je n'ai même pas " }, { " j'ai qu'", " je n'ai qu'" },
    { " ([Cc])'est pas ", " %1e n'est pas " }, { " on va pas ", " on ne va pas " }, { " sont plus là", " ne sont plus là" }, { " se refuse pas", " ne se refuse pas" },
    { " qu'il me morde pas", " qu'il ne me morde pas" }, { " de pas ", " de ne pas " }, { " ([MT])e fais pas ", function(who) return " Ne " .. who:lower() .. "e fais pas " end },
    { " Mais va pas ", " Mais ne va pas " }, { " Et joue pas ", " Et ne joue pas " }, { " Dis rien ", " Ne dis rien " }, { " Touche à rien ", " Ne touche à rien " },
    { " Reste pas ", " Ne reste pas " }, { " Touche pas ", " Ne touche pas " }, { " Laisse pas ", " Ne laisse pas " }, { " Traîne pas ", " Ne traîne pas " }, { " Va pas ", " Ne va pas " },
}
local CALM = { { " !", "." } }
local ACCENTS = { isles = ISLES, worn = WORN, unworn = UNWORN, calm = CALM }
-- An accent only bears on these tones: a noble dwarf minds their language, and only the rough tone has words to mend.
local TONES = { isles = { rustre = true, jovial = true }, worn = { rustre = true, jovial = true }, unworn = { rustre = true }, calm = { noble = true, rustre = true, mysterious = true, jovial = true } }

function FRP.accent(race, tone, speech)
    local kind = V[race] and V[race].accent
    if not kind or not TONES[kind][tone] then return speech end
    speech = " " .. speech
    for _, rule in ipairs(ACCENTS[kind]) do speech = speech:gsub(rule[1], rule[2], rule[3]) end
    return speech:sub(2)
end

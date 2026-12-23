local _, FRP = ...

-- Pieces of the other gestures: reunion, toast, before and after the fight, thanks, farewell. Same format as Pieces.lua.
-- Each gesture has its own lists; the generator adds the tone's manners of speaking ("et grommelle").
-- An act without "weak" makes the gesture by itself (a nod is no thanks). An act that leaves is mute: one does not
-- speak once gone. Nothing here states what the addon cannot know: no loot, no wound, no reason for the thanks.

local P = FRP.PIECES.fr

---------------------------------------------------------------- Rustre
P.rustre.gestures = {
friend = {
acts = {
    { "donne une franche accolade à {cible}", nil, "monte", "main contact" }, { "bouscule {cible} de l'épaule", nil, "monte trophaut petit", "corps contact", weak = true },
    { "assène une claque dans le dos de {cible}", nil, "monte trophaut", "main contact" }, { "grogne de contentement en voyant {cible}", nil, nil, "voix yeux", mute = true },
    { "s'avance vers {cible} les bras écartés", nil, "monte", "corps main" }, { "hoche la tête en reconnaissant {cible}", nil, nil, "tete yeux", weak = true },
    { "fait signe à {cible} d'approcher", nil, nil, "main", weak = true }, { "serre la main de {cible} à lui broyer les doigts", nil, "monte", "main contact" },
    { "tire un tabouret pour {cible}", "auberge", "monte", "main", w = 2 }, { "arrête sa monture en reconnaissant {cible}", "monte", nil, "corps yeux", weak = true, w = 2 },
},
manners = {
    { "en cachant mal sa joie", nil, nil, "mine" }, { "avec un sourire en coin", nil, nil, "mine" }, { "sans y aller de main morte", nil, nil, "corps", after = "contact" },
    { "en reniflant un bon coup", nil, nil, "voix", mute = true },
},
speech = {
    { "Te revoilà !" }, { "Toujours en vie, toi ?", nil, "mort" }, { "T'en as mis, du temps." }, { "J'ai failli m'inquiéter." }, { "[Content|Contente] de revoir ta trogne." },
    { "C'est pas trop tôt." }, { "J'avais parié que tu reviendrais." }, { "Sans toi, on s'ennuie ferme." }, { "On en était où, déjà ?" }, { "T'as pas changé. Dommage." },
    { "Alors, raconte. T'as cogné qui ?" }, { "Assieds-toi, t'as l'air {crevé|crevée}.", "auberge", "monte", nil, w = 2 },
    { "Toujours aussi {petit|petite}, à ce que je vois.", "petit", "moipetit", nil, w = 2 }, { "T'as encore grandi, ou quoi ?", "grand moipetit", nil, nil, w = 2 },
    { "Tes démons t'ont pas encore {bouffé|bouffée} ?", "demoniste", nil, nil, w = 2 }, { "Et ta bestiole, elle va ?", "chasseur", nil, nil, w = 2 },
    { "Rends-moi ma bourse, et on s'embrasse.", "voleur", nil, nil, w = 2 }, { "Le clan demandait après toi.", "nain moinain", nil, nil, w = 2 },
    { "Approche, que je te raconte la dernière." }, { "J'ai gardé tes histoires en tête, tu sais." }, { "Alors, t'as fini de vadrouiller ?" }, { "Toi, au moins, t'as gardé la même tête." },
    { "Y en a eu, du chemin, depuis." }, { "Ça manquait de quelqu'un pour râler avec moi." }, { "On rattrape le temps perdu ?" }, { "Je savais que t'étais trop {têtu|têtue} pour disparaître." },
    { "Ta place est toujours là." },
} },
toast = {
acts = {
    { "cogne sa chope contre celle de {cible}", nil, "monte", "main chope" }, { "lève sa chope vers {cible}", nil, nil, "main chope" },
    { "fait glisser une chope vers {cible}", "auberge", "monte", "main chope", w = 2 }, { "trinque avec {cible}", nil, nil, "main chope" },
    { "vide sa chope à la santé de {cible}", nil, nil, "main chope voix bu", mute = true }, { "remplit la chope de {cible} et trinque", nil, "monte", "main chope" },
    { "tend sa gourde à {cible}", nil, "auberge", "main chope" }, { "frappe la table de sa chope en l'honneur de {cible}", "auberge", "monte", "main chope" },
},
manners = {
    { "sans en perdre une goutte", nil, nil, "corps", after = "bu" }, { "avec un rot satisfait", nil, nil, "mine", mute = true, after = "bu" },
    { "avec un sourire en coin", nil, nil, "mine" }, { "en éclaboussant tout le monde", "auberge", nil, "corps" }, { "sans faire de manières", nil, nil, "mine" },
},
speech = {
    { "À la tienne !" }, { "Bois, ça réchauffe.", nil, "chaud" }, { "Cul sec !" }, { "À ceux qui sont plus là." }, { "À nos vieux os, tant qu'ils tiennent." },
    { "Si ça pique, c'est que c'est bon." }, { "On boit d'abord, on cause après." }, { "La prochaine est pour toi." }, { "À la bagarre, et à ceux qui en reviennent." },
    { "T'as soif, ça se voit." }, { "Doucement, t'as pas l'habitude.", "jeune" }, { "Enfin quelqu'un qui sait boire.", "nain", nil, nil, w = 2 },
    { "Voyons si les elfes tiennent la bière.", "elfe", "moielfe", nil, w = 2 }, { "Elle est plus grosse que toi, cette chope.", "gnome", "moipetit", nil, w = 2 },
    { "Pas de tour de magie dans mon verre, hein.", "mage", nil, nil, w = 2 }, { "Y a rien de mieux contre le froid.", "froid", nil, "froid", w = 2 },
    { "Par cette chaleur, ça se refuse pas.", "chaud", nil, "chaud", w = 2 }, { "C'est la dernière. Enfin, l'avant-dernière.", "nuit" }, { "À nos couleurs !", "guilde", nil, nil, w = 2 },
    { "À ta santé, et à la mienne après." }, { "Vide-moi ça, qu'on recommence." }, { "À nos pieds, et au chemin qu'ils ont fait." }, { "À ceux qui paient leurs dettes." },
    { "Au toit, au feu et au fût.", "auberge" }, { "À la tienne, et tant pis pour demain." }, { "Que ton gosier reste au frais." }, { "À ceux qui nous ont donné du fil à retordre." },
    { "Une pour la soif, une pour le plaisir." }, { "Trinque plus fort, je deviens sourd[|e]." }, { "Au premier qui roule sous la table.", "auberge" }, { "À nos mères, qui regardent ailleurs." },
    { "Bois, avant que je le fasse pour toi." }, { "À la vie, tant qu'elle dure." }, { "T'as le coude souple, c'est bon signe." },
} },
battle = {
acts = {
    { "fait craquer ses jointures en regardant {cible}", nil, nil, "main yeux" }, { "donne un coup de coude à {cible}", nil, "monte trophaut", "corps contact", weak = true },
    { "crache dans ses mains et fait signe à {cible}", nil, nil, "main voix" }, { "empoigne son arme et se place devant {cible}", "arme", "monte", "main corps" },
    { "fait signe à {cible} de rester derrière", nil, "aguerri", "main" }, { "désigne l'ennemi à {cible} d'un coup de menton", nil, nil, "tete" },
    { "serre les dents et jette un œil à {cible}", nil, nil, "mine yeux voix" }, { "cogne son poing contre celui de {cible}", nil, "monte", "main contact" },
},
manners = {
    { "en resserrant sa ceinture", "ceinture", nil, "main" }, { "en roulant des épaules", nil, nil, "corps" }, { "avec un sourire mauvais", nil, nil, "mine" },
    { "sans quitter l'ennemi des yeux", nil, nil, "yeux" },
},
speech = {
    { "On va leur montrer !" }, { "Reste derrière si t'as peur.", nil, "aguerri guerrier" }, { "On tape d'abord, on cause après." }, { "Je prends le plus gros." },
    { "Traîne pas dans mes pattes." }, { "Si je tombe, tu me ramasses." }, { "T'es {prêt|prête} ? Moi, oui." }, { "Allez, qu'on en finisse." }, { "Ça va cogner." },
    { "J'en ai vu de plus moches." }, { "Lance tes sorts, je fais le reste.", "mage", nil, nil, w = 2 }, { "Tu me remets debout si ça tourne mal, hein ?", "soigneur", nil, nil, w = 2 },
    { "Toi et moi, devant.", "guerrier", nil, nil, w = 2 }, { "Ta bête et moi, on passe en premier.", "chasseur", nil, nil, w = 2 }, { "Je les occupe, tu les plantes.", "voleur", nil, nil, w = 2 },
    { "Tiens ton démon, qu'il me morde pas.", "demoniste", nil, nil, w = 2 }, { "Fais l'ours, ça les calmera.", "druide", nil, nil, w = 2 }, { "Regarde faire, et apprends.", "jeune", nil, nil, w = 2 },
    { "Après toi. C'est toi qui sais faire.", "aguerri", nil, nil, w = 2 }, { "Vise les genoux, c'est à ta hauteur.", "gnome", "moipetit", nil, w = 2 }, { "Moi, je m'occupe des genoux.", "moipetit" },
    { "Garde ton souffle, on criera après." }, { "Reste sur le côté, je tape large." }, { "On entre, on cogne, on sort." }, { "J'ai les poings qui me démangent." },
    { "Au signal, on fonce. C'est moi, le signal." }, { "Reste dans mon ombre, elle est large.", nil, "petit" }, { "Qu'on me laisse de la place." }, { "T'inquiète, j'ai un plan. Taper." },
    { "Ça sent la castagne." },
} },
victory = {
acts = {
    { "donne une bourrade à {cible}", nil, "monte", "corps contact" }, { "s'essuie le front et regarde {cible}", nil, nil, "main yeux", weak = true },
    { "reprend son souffle à côté de {cible}", nil, "moimort", "corps", weak = true }, { "brandit un poing victorieux vers {cible}", nil, nil, "main" },
    { "fait craquer ses épaules devant {cible}", nil, nil, "corps", weak = true }, { "range son arme et hoche la tête vers {cible}", "arme", nil, "main tete" },
    { "tape dans la main de {cible}", nil, "monte", "main contact" }, { "adresse un sourire fatigué à {cible}", nil, nil, "mine" },
},
manners = {
    { "en se massant l'épaule", nil, nil, "main" }, { "sans cacher sa satisfaction", nil, nil, "mine" }, { "en soufflant comme un bœuf", nil, "moimort", "voix", mute = true },
},
speech = {
    { "Pas mal, hein ?" }, { "J'ai connu pire." }, { "Et voilà le travail." }, { "T'es encore en un morceau, c'est déjà ça." }, { "Y en a d'autres ?" }, { "Ça m'a donné soif." },
    { "T'as bien cogné." }, { "On remet ça quand tu veux." }, { "J'ai mal partout. C'est bon signe." }, { "Dis rien à personne, mais j'ai failli glisser." },
    { "Ça sent le roussi. Beau travail.", "mage", nil, nil, w = 2 }, { "Sans toi, j'y restais.", "soigneur", nil, nil, w = 2 }, { "Tu cognes dur, toi.", "guerrier", nil, nil, w = 2 },
    { "Elle a mérité un os, ta bête.", "chasseur", nil, nil, w = 2 }, { "J'ai même pas vu ton coup partir.", "voleur", nil, nil, w = 2 }, { "Ton démon a bien bossé.", "demoniste", nil, nil, w = 2 },
    { "Tu t'en es bien {tiré|tirée}, toi.", "jeune", nil, nil, w = 2 }, { "T'as fait le plus gros, faut le reconnaître.", "aguerri", nil, nil, w = 2 }, { "Va falloir redresser tout ça au marteau.", "forge", nil, "metier" },
    { "Qui a encore ses dents ?" }, { "Voilà, ça, c'est fait." }, { "On a l'air de quoi, maintenant ?" }, { "J'ai connu des siestes plus reposantes." },
    { "T'as gardé ton sang-froid. Bien." }, { "Bon. On mange ?" }, { "Ça leur apprendra." }, { "J'en ai plein les bottes, mais je recommencerais." },
    { "Faudra la raconter, celle-là." },
} },
thanks = {
acts = {
    { "tape sur l'épaule de {cible}", nil, "monte trophaut pnj", "main contact", weak = true }, { "se gratte la nuque devant {cible}", nil, nil, "main", weak = true },
    { "marmonne un merci à {cible}", nil, nil, "voix", mute = true }, { "hoche la tête pour remercier {cible}", nil, nil, "tete" }, { "remercie {cible} d'un grognement", nil, nil, "voix", mute = true },
    { "serre la main de {cible} un peu trop fort", nil, "monte", "main contact", weak = true }, { "remercie {cible} d'une bourrade", nil, "pnj monte", "corps contact" },
    { "remercie {cible} d'un geste de la main", nil, nil, "main" }, { "regarde ses bottes devant {cible}", "bottes", "monte", "yeux", weak = true },
},
manners = {
    { "en évitant son regard", nil, nil, "yeux" }, { "d'un air gêné", nil, nil, "mine" }, { "sans trouver ses mots", nil, nil, "voix", mute = true }, { "en se raclant la gorge", nil, nil, "voix" },
},
speech = {
    { "Merci, hein." }, { "Bon… je t'en dois une." }, { "J'oublie pas ce genre de choses. Merci." }, { "T'étais pas {obligé|obligée}. Merci." }, { "Merci. La prochaine tournée est pour moi.", nil, "aubergiste" },
    { "T'as bon fond, toi. Merci." }, { "Je sais pas dire ces choses-là. Merci." }, { "Merci. Si t'as besoin de bras, tu sais où me trouver.", nil, "pnj" }, { "Ça, je m'en souviendrai." }, { "Merci bien. Mais va pas le répéter." },
    { "Merci. Si t'as un truc à réparer, c'est pour moi.", "forge", "forgeron", "metier" }, { "T'es {petit|petite}, mais t'as un grand cœur. Merci.", "petit", "moipetit", nil, w = 2 },
    { "Merci. On est bien, chez toi.", "aubergiste", nil, nil, w = 4 }, { "Merci. C'est du bon travail.", "forgeron", nil, nil, w = 4 }, { "Merci. Tu m'as pas trop [volé|volée], cette fois.", "marchand", nil, nil, w = 4 },
    { "Merci de veiller. On dort mieux.", "garde", nil, nil, w = 4 }, { "Merci de t'occuper des bêtes.", "ecurie", nil, nil, w = 4 }, { "Merci pour la leçon.", "maitre", nil, nil, w = 4 },
    { "Merci. Garde-moi bien tout ça.", "banquier", nil, nil, w = 4 }, { "Merci. Et garde-moi un beau poisson.", "pecheur", nil, nil, w = 4 },
    { "Ça, c'est un beau geste. Merci." }, { "Merci. T'es quelqu'un de bien, garde ça pour toi.", nil, "pnj" }, { "Je te revaudrai ça, parole." }, { "Eh ben… merci, quoi." },
    { "Merci. J'ai la mémoire longue pour ces choses-là." }, { "T'as fait ça bien. Merci." }, { "Merci. Un jour, ce sera mon tour." }, { "Merci. Tu m'enlèves une épine du pied." },
} },
farewell = {
acts = {
    { "tourne les talons après un signe à {cible}", nil, "monte", "corps main depart", mute = true }, { "remet son sac sur l'épaule et salue {cible}", nil, nil, "main" },
    { "lève la main vers {cible} avant de s'en aller", nil, nil, "main" }, { "prend congé de {cible} d'un hochement de tête", nil, nil, "tete" },
    { "donne une dernière tape sur l'épaule de {cible}", nil, "pnj monte trophaut", "main contact" }, { "grogne un au revoir à {cible}", nil, nil, "voix", mute = true },
    { "s'écarte du comptoir de {cible}", "comptoir", "monte", "corps", weak = true, w = 2 }, { "repousse son tabouret et salue {cible}", "auberge", "pnj monte", "corps", w = 2 },
    { "fait faire demi-tour à sa monture et salue {cible}", "monte", nil, "corps main", w = 3 },
},
manners = {
    { "en rajustant sa ceinture", "ceinture", nil, "main" }, { "sans faire de manières", nil, nil, "mine" }, { "en bâillant", "soir", nil, "voix", mute = true }, { "sans se retourner", nil, nil, "yeux", mute = true, after = "depart" },
},
speech = {
    { "Allez, à la revoyure !" }, { "Bon, c'est pas tout ça, mais j'ai à faire." }, { "Fais gaffe à toi." }, { "Tâche de rester en vie.", nil, "pnj" }, { "On se recroisera bien." }, { "Va pas mourir bêtement.", nil, "pnj" },
    { "Allez, je file." }, { "À la prochaine. Et c'est toi qui paies.", nil, "pnj" }, { "Bon vent !" }, { "Va dormir, t'as une sale mine.", "nuit", "pnj" }, { "Il se fait tard, je rentre.", "soir" },
    { "Couvre-toi, ça pince.", "froid", nil, "froid", w = 2 }, { "Reste pas ici {tout seul|toute seule}.", "sombre", "pnj", nil, w = 3 }, { "Regarde où tu mets les pieds.", "dehors", "pnj" },
    { "Te fais pas marcher dessus.", "petit", "moipetit", nil, w = 2 }, { "Et joue pas trop avec le feu.", "mage", nil, nil, w = 2 }, { "Et garde tes mains dans tes poches.", "voleur", nil, nil, w = 2 },
    { "Nourris bien ta bête.", "chasseur", nil, nil, w = 2 }, { "Que ta chope soit jamais vide.", "nain moinain", nil, nil, w = 2 }, { "Porte bien nos couleurs.", "guilde", nil, nil, w = 2 },
    { "Garde-moi un tonneau au frais.", "aubergiste", nil, nil, w = 4 }, { "Bonne garde. T'endors pas.", "garde", nil, nil, w = 4 }, { "Laisse pas refroidir la forge.", "forgeron", nil, nil, w = 4 },
    { "Je reviendrai quand j'aurai des sous.", "marchand", nil, nil, w = 4 }, { "Donne-leur à manger de ma part.", "ecurie", nil, nil, w = 3 }, { "Je m'en vais répéter tout ça.", "maitre", nil, nil, w = 4 },
    { "Touche pas à mes sous.", "banquier", nil, nil, w = 4 }, { "Allez, bonne pêche.", "pecheur", nil, nil, w = 4 },
    { "Bon, la route m'attend.", nil, "pnj" }, { "Allez, prends soin de ta carcasse." }, { "Je m'en vais, avant de m'enraciner." }, { "À un de ces jours." },
    { "Si on te cherche des noises, dis que tu me connais." }, { "Salue les tiens de ma part." }, { "Bon. J'y vais, et sans me retourner." }, { "Mange un peu, tu vas t'envoler.", nil, "pnj tauren orc nain" },
    { "On remet ça quand tu veux.", nil, "pnj" }, { "Garde l'œil ouvert et le ventre plein." }, { "Allez, je file, j'ai de la route.", "dehors", "pnj" }, { "J'ai connu pire compagnie." },
    { "Je te laisse, mes bottes s'impatientent.", "bottes" }, { "Tiens-toi {droit|droite}, et cogne juste.", nil, "pnj" }, { "À la prochaine, si les routes le veulent." },
} },
}

---------------------------------------------------------------- Noble
P.noble.gestures = {
friend = {
acts = {
    { "accueille {cible} avec chaleur", nil, nil, "mine" }, { "pose une main sur l'épaule de {cible}", nil, "monte trophaut", "main contact", weak = true },
    { "s'avance vers {cible} les mains tendues", nil, "monte", "corps main" }, { "serre longuement la main de {cible}", nil, "monte", "main contact" },
    { "s'incline devant {cible} avec une joie sincère", nil, "monte", "corps mine" }, { "se lève pour accueillir {cible}", "auberge", "monte", "corps", w = 2 },
    { "donne l'accolade à {cible}", nil, "monte", "main contact" }, { "salue {cible} comme on salue les siens", nil, nil, "mine" },
    { "met pied à terre pour accueillir {cible}", "monte", nil, "corps", w = 2 },
},
manners = {
    { "sans cacher son plaisir", nil, nil, "mine" }, { "avec une émotion contenue", nil, nil, "mine" }, { "en inclinant la tête", nil, nil, "tete" },
    { "sans se soucier de l'étiquette", nil, nil, "mine", after = "contact" },
},
speech = {
    { "Votre présence me réjouit." }, { "Les jours étaient longs, sans vous." }, { "Voilà un visage que j'espérais revoir." }, { "Vous m'avez manqué, je l'avoue." },
    { "J'espère que la route vous a {épargné|épargnée}." }, { "Je vous dois encore une longue conversation." }, { "Comment se portent les vôtres ?" }, { "J'ai pensé à vous plus d'une fois." },
    { "Rien ne pouvait me faire plus plaisir." }, { "Prenez place, je vous en prie.", "auberge", "monte", nil, w = 2 }, { "Vos prières ont dû veiller sur moi.", "pretre", nil, nil, w = 2 },
    { "La Lumière nous réunit de nouveau.", "paladin moipaladin", nil, nil, w = 3 }, { "Votre fidèle compagnon se porte bien, j'espère ?", "chasseur", nil, nil, w = 2 },
    { "Votre bras a-t-il pris un peu de repos ?", "guerrier", nil, nil, w = 2 }, { "Les miens demandent souvent de vos nouvelles.", "nain moinain", nil, nil, w = 2 }, { "Cette soirée finira mieux qu'elle n'a commencé.", "soir" },
    { "Je n'espérais plus ce bonheur." }, { "Mes pensées vous ont suivi{|e} sur la route." }, { "Il me tardait de vous revoir." }, { "Vous êtes ici chez vous.", "auberge", nil },
    { "Le temps n'a rien effacé." }, { "Racontez-moi tout, je vous prie." }, { "Votre place à mes côtés est restée vide." }, { "Que de choses à nous dire." },
    { "L'amitié est le plus sûr des remparts." },
} },
toast = {
acts = {
    { "lève son verre en l'honneur de {cible}", nil, nil, "main chope" }, { "incline sa coupe vers {cible}", nil, nil, "main chope" }, { "sert à boire à {cible} et lève son verre", nil, "monte", "main chope" },
    { "trinque avec {cible}", nil, nil, "main chope" }, { "porte un toast à {cible}", nil, nil, "main chope" }, { "se lève et tend son verre vers {cible}", "auberge", "monte", "main chope corps", w = 2 },
    { "partage sa gourde avec {cible}", nil, "auberge", "main chope" },
},
manners = {
    { "avec solennité", nil, nil, "mine" }, { "en soutenant son regard", nil, nil, "yeux" }, { "en inclinant la tête", nil, nil, "tete" }, { "avec un sourire discret", nil, nil, "mine" },
},
speech = {
    { "À votre santé, et à celle des vôtres." }, { "À ceux qui ne sont plus des nôtres." }, { "À la paix, quand elle viendra." }, { "Que votre maison ne manque jamais de rien." },
    { "À l'honneur, et à ceux qui le gardent." }, { "Buvons à cette rencontre." }, { "Que demain nous trouve debout." }, { "À la route qui nous a réunis." }, { "À votre courage." },
    { "Rien ne vaut une bière naine, dit-on.", "nain", "moinain", nil, w = 2 }, { "À nos montagnes.", "nain moinain", nil, nil, w = 3 }, { "À notre bannière.", "guilde", nil, nil, w = 2 },
    { "À la Lumière, qui nous garde.", "paladin moipaladin", nil, nil, w = 2 }, { "Voici de quoi oublier le froid.", "froid", nil, "froid", w = 2 }, { "Que cette soirée vous soit légère.", "soir" },
    { "À vos premiers pas sur la route.", "jeune", nil, nil, w = 2 }, { "À vos hauts faits, dont on parle jusqu'ici.", "aguerri", nil, nil, w = 2 },
    { "À vos projets, et à leur réussite." }, { "À la mémoire des justes." }, { "À l'amitié, qui se passe de serments." }, { "Que ce verre scelle notre bonne entente." },
    { "À la parole donnée." }, { "Aux foyers que nous avons laissés derrière nous." }, { "À l'espoir, même mince." }, { "Puissions-nous trinquer encore dans dix ans." },
    { "À votre bonne étoile." }, { "Aux heures paisibles, si rares." }, { "À ceux qui veillent pendant que nous buvons." }, { "Je bois à votre bonheur." },
    { "À la sagesse, que ce verre ne nous ôtera pas." }, { "À tous ceux qui n'ont personne pour trinquer." }, { "Que votre nom soit toujours prononcé avec respect." },
} },
battle = {
acts = {
    { "se place aux côtés de {cible}", nil, "monte", "corps" }, { "lève son arme et adresse un signe à {cible}", "arme", nil, "main" }, { "regarde {cible} droit dans les yeux", nil, nil, "yeux", weak = true },
    { "salue {cible} de son arme", "arme", nil, "main" }, { "incline la tête vers {cible} avant l'assaut", nil, nil, "tete" }, { "se recueille un instant aux côtés de {cible}", nil, nil, "corps mine", mute = true },
    { "serre l'avant-bras de {cible}", nil, "monte", "main contact", weak = true },
},
manners = {
    { "en rajustant ses gants", "gants", nil, "main" }, { "avec un calme absolu", nil, nil, "mine" }, { "sans trembler", nil, nil, "mine" }, { "en priant à voix basse", "moipaladin", nil, "voix", mute = true },
},
speech = {
    { "Restons ensemble." }, { "Quoi qu'il advienne, tenez bon." }, { "C'est un honneur de combattre à vos côtés." }, { "Ne cédons pas un pouce de terrain." }, { "Que notre cause nous donne de la force." },
    { "Si je tombe, ne vous arrêtez pas pour moi." }, { "Frappons juste, et frappons ensemble." }, { "Nul ne sera laissé en arrière." }, { "Gardez votre souffle, ce sera long." }, { "Je veille sur vous. Avançons." },
    { "Restez derrière moi, vos sorts feront le reste.", "mage", nil, nil, w = 2 }, { "Nos vies sont entre vos mains.", "soigneur", nil, nil, w = 2 }, { "Tenons la ligne, vous et moi.", "guerrier", nil, nil, w = 2 },
    { "Que vos tirs soient sûrs.", "chasseur", nil, nil, w = 2 }, { "Frappez où ils ne regardent pas.", "voleur", nil, nil, w = 2 }, { "La Lumière est avec nous.", "paladin moipaladin", nil, nil, w = 2 },
    { "Que la nature combatte avec nous.", "druide", nil, nil, w = 2 }, { "Faites ce qu'il faut. J'en répondrai.", "demoniste", nil, nil, w = 2 }, { "Restez près de moi, et tout ira bien.", "jeune", nil, nil, w = 2 },
    { "Je suivrai votre exemple.", "aguerri", nil, nil, w = 2 }, { "Pour notre bannière !", "guilde", nil, nil, w = 2 },
    { "Gardons notre honneur, quoi qu'il en coûte." }, { "Je n'aurais voulu personne d'autre à mes côtés." }, { "Que chacun fasse son devoir." }, { "Point de haine. Seulement de la fermeté." },
    { "Haut les cœurs, le moment est venu." }, { "Ma vie répond de la vôtre." }, { "Avançons d'un même pas." }, { "Que nos peurs restent derrière nous." },
    { "Pour ceux qui ne peuvent se défendre." },
} },
victory = {
acts = {
    { "salue {cible} de son arme", "arme", nil, "main" }, { "s'incline devant {cible}", nil, "monte", "corps", weak = true }, { "s'assure que {cible} n'est pas {blessé|blessée}", nil, nil, "yeux" },
    { "abaisse son arme et se tourne vers {cible}", "arme", nil, "main corps", weak = true }, { "félicite {cible} d'un signe de tête", nil, nil, "tete" }, { "rend hommage au courage de {cible}", nil, nil, "voix" },
    { "tend la main à {cible}", nil, "monte", "main contact", weak = true },
},
manners = {
    { "en reprenant son souffle", nil, "moimort", "voix" }, { "avec respect", nil, nil, "mine" }, { "sans triompher", nil, nil, "mine" }, { "en s'essuyant le front", nil, nil, "main" },
},
speech = {
    { "Bien combattu." }, { "Ce fut un honneur de lutter à vos côtés." }, { "Nous pouvons être fiers." }, { "Votre courage a fait la différence." }, { "Reposez-vous, vous l'avez mérité." },
    { "La victoire est à nous, mais restons sur nos gardes." }, { "Je n'oublierai pas ce combat." }, { "J'ai vu peu de gens se battre ainsi." }, { "Remercions le ciel d'être encore debout." },
    { "Sans vous, je ne serais plus debout.", "soigneur", nil, nil, w = 2 }, { "Votre maîtrise est admirable.", "mage", nil, nil, w = 2 }, { "Votre bras n'a pas faibli.", "guerrier", nil, nil, w = 2 },
    { "Je ne vous ai pas {vu|vue} frapper. Eux non plus.", "voleur", nil, nil, w = 2 }, { "Votre compagnon s'est montré vaillant.", "chasseur", nil, nil, w = 2 }, { "La Lumière a guidé nos coups.", "paladin moipaladin", nil, nil, w = 2 },
    { "Vous avez fait vos preuves.", "jeune", nil, nil, w = 2 }, { "J'ai beaucoup appris en vous regardant.", "aguerri", nil, nil, w = 2 }, { "Notre bannière peut être fière.", "guilde", nil, nil, w = 2 },
    { "L'épreuve est passée. Respirons." }, { "Vous avez tenu bon, et je vous admire." }, { "Que cette victoire serve la paix." }, { "Soyons dignes de cette victoire." },
    { "J'ai craint pour vous un instant." }, { "Voilà une journée dont on parlera.", nil, "nuit" }, { "Sans votre sang-froid, tout était perdu." }, { "Pas de gloire, mais le devoir accompli." },
    { "Rentrons, si vous le voulez bien." },
} },
thanks = {
acts = {
    { "remercie {cible} d'une inclinaison de tête", nil, nil, "tete" }, { "pose la main sur son cœur devant {cible}", nil, nil, "main", weak = true }, { "serre la main de {cible} avec gravité", nil, "monte", "main contact mine voix", weak = true },
    { "s'incline profondément devant {cible}", nil, "monte", "corps", weak = true }, { "s'incline devant {cible} en signe de gratitude", nil, "monte", "corps" }, { "remercie {cible} avec chaleur", nil, nil, "mine" },
    { "remercie courtoisement {cible}", nil, nil, "mine" },
},
manners = {
    { "sans détourner les yeux", nil, nil, "yeux" }, { "avec une sincérité visible", nil, nil, "mine" }, { "en pesant ses mots", nil, nil, "mine" },
},
speech = {
    { "Je vous suis redevable." }, { "Je ne l'oublierai pas." }, { "Vous avez toute ma gratitude." }, { "C'est plus que je n'en attendais. Merci." }, { "Votre bonté vous honore." }, { "Soyez mille fois {remercié|remerciée}." },
    { "Si je puis un jour vous le rendre, dites-le-moi." }, { "Merci. Peu de gens en auraient fait autant.", nil, "pnj" }, { "Vous avez ma parole et mon amitié.", nil, "pnj" }, { "Merci du fond du cœur." },
    { "Que la Lumière vous le rende.", "moipaladin" }, { "Merci. C'est un honneur, venant de vous.", "aguerri", nil, nil, w = 2 },
    { "Merci. On se sent chez soi, ici.", "aubergiste", nil, nil, w = 4 }, { "Merci. Votre ouvrage vous fait honneur.", "forgeron", nil, nil, w = 4 }, { "Merci. Vous êtes honnête en affaires.", "marchand", nil, nil, w = 4 },
    { "Merci de votre vigilance.", "garde", nil, nil, w = 4 }, { "Merci de prendre soin de ces bêtes.", "ecurie", nil, nil, w = 4 }, { "Merci de votre enseignement.", "maitre", nil, nil, w = 4 },
    { "Merci. Votre rigueur me rassure.", "banquier", nil, nil, w = 4 }, { "Merci de m'avoir accordé un peu de votre temps.", "pecheur", nil, nil, w = 3 },
    { "Je mesure ce que je vous dois." }, { "Votre geste me touche profondément." }, { "Merci. Vous me redonnez foi en ce monde." }, { "Je saurai m'en montrer digne." },
    { "Merci. Puisse la vie vous être aussi généreuse." }, { "Vous avez droit à toute mon estime." }, { "Merci. Les mots me manquent, une fois n'est pas coutume." }, { "Merci. Je parlerai de vous en bien." },
} },
farewell = {
acts = {
    { "prend congé de {cible} avec courtoisie", nil, nil, "mine" }, { "salue {cible} une dernière fois", nil, nil, "tete" }, { "s'incline devant {cible} avant de partir", nil, "monte", "corps" },
    { "porte la main à son cœur en quittant {cible}", nil, nil, "main" }, { "se retire après un signe de tête à {cible}", nil, nil, "tete corps depart", mute = true }, { "fait ses adieux à {cible}", nil, nil, "voix" },
    { "raccompagne {cible} jusqu'à la porte", "auberge", "monte pnj", "corps", w = 2 }, { "salue {cible} du haut de sa selle avant de repartir", "monte", nil, "corps", w = 3 },
},
manners = {
    { "avec un léger regret", nil, nil, "mine" }, { "en rajustant sa cape", "cape", nil, "main" }, { "sans hâte", nil, nil, "mine", after = "depart" }, { "avec un sourire discret", nil, nil, "mine" },
},
speech = {
    { "Que la route vous soit douce.", nil, "pnj" }, { "Nos routes se séparent ici. Portez-vous bien.", nil, "pnj" }, { "Au plaisir de vous revoir." }, { "Prenez soin de vous." }, { "Ma porte vous reste ouverte.", nil, "pnj" },
    { "Je ne vous retiens pas davantage." }, { "Puissions-nous nous revoir en des jours plus calmes." }, { "Le devoir m'appelle ailleurs." }, { "Que la chance vous accompagne." },
    { "Que votre nuit soit paisible.", "nuit" }, { "Je vous souhaite une bonne soirée.", "soir" }, { "Que cette journée vous soit favorable.", "matin" }, { "Ne vous attardez pas sur ces terres.", "sombre", "pnj", nil, w = 3 },
    { "Couvrez-vous, la route est froide.", "froid", "pnj", "froid", w = 2 }, { "Que la Lumière vous garde.", "moipaladin" }, { "Que les étoiles guident vos pas.", "elfe", nil, nil, w = 2 }, { "Que nos ancêtres veillent sur vous.", "nain moinain", nil, nil, w = 2 },
    { "Portez haut nos couleurs.", "guilde", nil, nil, w = 2 }, { "Merci de votre accueil. Je reviendrai.", "aubergiste", nil, nil, w = 4 }, { "Je vous laisse à votre garde.", "garde", nil, nil, w = 4 },
    { "Que votre forge ne s'éteigne jamais.", "forgeron", nil, nil, w = 4 }, { "Que vos affaires prospèrent.", "marchand", nil, nil, w = 4 }, { "Je mettrai vos leçons à profit.", "maitre", nil, nil, w = 4 },
    { "Vos bêtes ont de la chance de vous avoir.", "ecurie", nil, nil, w = 4 }, { "Je vous confie mes biens sans crainte.", "banquier", nil, nil, w = 4 }, { "Que la pêche vous soit bonne.", "pecheur", nil, nil, w = 4 },
    { "Je garderai un bon souvenir de cette rencontre." }, { "Puisse votre chemin être sans embûches.", nil, "pnj" }, { "Je vous rends à vos occupations." }, { "Que vos proches se portent bien." },
    { "Je pars le cœur plus léger." }, { "Il me faut hélas vous quitter." }, { "Que la paix demeure sur vous." }, { "À bientôt, si le sort le permet." },
    { "Que rien ne trouble votre repos.", "nuit" }, { "Gardez courage en toutes choses." }, { "Je reprends la route avec regret.", "dehors" }, { "Permettez que je me retire." },
    { "Vous serez toujours en bonne place dans mes pensées.", nil, "pnj" }, { "Restez {tel|telle} que vous êtes." }, { "Mes vœux vous accompagnent." },
} },
}

---------------------------------------------------------------- Mystérieux
P.mysterious.gestures = {
friend = {
acts = {
    { "esquisse un rare sourire en reconnaissant {cible}", nil, nil, "mine yeux" }, { "s'approche de {cible} sans bruit", nil, "monte", "corps", weak = true }, { "adresse à {cible} un regard entendu", nil, nil, "yeux" },
    { "sort de l'ombre pour rejoindre {cible}", nil, "monte jour", "corps", weak = true }, { "incline la tête vers {cible} avec une douceur inhabituelle", nil, nil, "tete mine" },
    { "effleure le bras de {cible}", nil, "monte", "main contact", weak = true }, { "ôte sa capuche en voyant {cible}", "capuche", nil, "main yeux" }, { "désigne à {cible} la place restée libre", "auberge", "monte", "main", w = 2 },
},
manners = {
    { "avec une chaleur inattendue", nil, nil, "mine" }, { "en oubliant presque sa réserve", nil, nil, "mine" }, { "et baisse la voix", nil, nil, "voix", voiced = true, quiet = true },
},
speech = {
    { "Je savais que nos chemins se recroiseraient." }, { "Vous êtes en retard. Ou moi en avance." }, { "J'ai suivi vos traces quelque temps." }, { "On vous disait {perdu|perdue}. On se trompait." }, { "J'ai gardé ce que vous savez." },
    { "Vous ne posez pas de questions. J'aime cela." }, { "Personne ne vous a {suivi|suivie} ?" }, { "Avec vous, même le silence est agréable." }, { "J'avais rêvé de cette rencontre." }, { "Il s'est passé des choses, en votre absence." },
    { "Je ne vous ai pas {entendu|entendue} venir. Bravo.", "voleur", nil, nil, w = 2 }, { "Votre magie vous annonce de loin.", "mage", nil, nil, w = 2 }, { "Cette fois, vous avez gardé votre vrai visage.", "druide", nil, nil, w = 2 },
    { "Votre bête se souvient de moi.", "chasseur", nil, nil, w = 2 }, { "La nuit vous va bien.", "nuit" }, { "J'ai demandé la table du fond.", "auberge", nil, nil, w = 2 },
    { "J'ai compté les jours. Sans le vouloir." }, { "Vous n'avez pas été suivi{|e}. J'ai regardé." }, { "Les cartes ne mentaient pas." }, { "Il reste peu de gens à qui je tourne le dos." },
    { "J'ai gardé un souvenir de vous. Un seul." }, { "Vous revenez toujours quand la lune change.", "nuit" }, { "Ne dites pas où vous étiez. Je le sais." }, { "Ma porte n'a pas de serrure, pour vous." },
    { "Entre nous, les noms sont inutiles." },
} },
toast = {
acts = {
    { "lève son verre vers {cible}", nil, nil, "main chope" }, { "fait tourner son verre en observant {cible}", nil, nil, "main chope yeux", weak = true }, { "effleure de son verre celui de {cible}", nil, nil, "main chope" },
    { "boit une gorgée sans quitter {cible} des yeux", nil, nil, "main chope yeux", weak = true }, { "verse un fond de liqueur à {cible} et lève son verre", nil, "monte", "main chope" }, { "goûte le verre de {cible} avant de le lui rendre", "auberge", "monte", "main chope" },
    { "porte un toast silencieux à {cible}", nil, nil, "main chope voix", mute = true },
},
manners = {
    { "avec un sourire énigmatique", nil, nil, "mine" }, { "sans rien laisser paraître", nil, nil, "mine" }, { "en restant dans l'ombre", "auberge", nil, "corps" }, { "avec une lenteur calculée", nil, nil, "mine" },
},
speech = {
    { "Aux absents." }, { "À ce que nous ne dirons pas." }, { "Buvez. J'ai vérifié." }, { "Aux secrets bien gardés." }, { "À demain, s'il vient." }, { "Le vin délie les langues. Pas la mienne." }, { "À ceux qui nous cherchent." },
    { "Aux portes qu'on a bien fait de fermer." }, { "Que personne ne se souvienne de ce verre." }, { "À la nuit, qui ne juge pas.", "nuit", nil, nil, w = 2 }, { "Aux étoiles, qui en ont vu d'autres.", "elfe", nil, nil, w = 2 },
    { "À nos mains discrètes.", "voleur", nil, nil, w = 2 }, { "Votre démon boit-il, lui aussi ?", "demoniste", nil, nil, w = 2 }, { "À notre bannière, et à ce qu'elle cache.", "guilde", nil, nil, w = 2 },
    { "À ce qui dort sous la montagne.", "nain", nil, nil, w = 2 }, { "Le feu de ce verre vaut bien un manteau.", "froid", nil, "froid", w = 2 },
    { "À la dernière gorgée, la plus honnête." }, { "À celui qui paiera sans le savoir." }, { "Buvez lentement. On croit que nous n'écoutons pas." }, { "À ce qui s'est passé ici, et qu'on taira." },
    { "Au silence, ce vieil ami." }, { "Aux ombres, qui boivent avec nous." }, { "À la vérité. Une autre fois." }, { "Aux promesses qu'on tient dans le noir." },
    { "À la clef, et à celui qui l'a perdue." }, { "Que ce verre reste entre nous." }, { "Aux visages qu'on ne reverra pas." }, { "À la chance, cette menteuse." },
    { "Ce goût d'amande est normal. Je plaisante." }, { "À vos secrets. Je garde les miens." },
} },
battle = {
acts = {
    { "se fond dans l'ombre près de {cible}", nil, "monte", "corps", mute = true }, { "fait signe à {cible} de se taire", nil, nil, "main" }, { "tend l'oreille et retient {cible} d'un geste", nil, nil, "main" },
    { "lève lentement les yeux vers {cible}", nil, nil, "yeux", weak = true }, { "échange un regard avec {cible} avant l'assaut", nil, nil, "yeux" }, { "trace un signe dans l'air devant {cible}", nil, nil, "main" },
    { "glisse un dernier conseil à l'oreille de {cible}", nil, "monte trophaut", "voix corps contact", mute = true }, { "montre à {cible} par où passer", nil, nil, "main" },
},
manners = {
    { "sans un bruit", nil, nil, "voix", mute = true }, { "en suspendant son souffle", nil, "moimort", "voix", mute = true }, { "avec un calme inquiétant", nil, nil, "mine" }, { "en effleurant son arme", "arme", nil, "main" },
},
speech = {
    { "Ils sont proches." }, { "Attendez mon signal." }, { "Ils ne savent pas encore que nous sommes là." }, { "J'ai vu comment cela finit. Avancez." }, { "Laissez-les venir." }, { "La peur est déjà dans leur camp." },
    { "Ne regardez pas derrière vous." }, { "Ce qui va se passer était écrit." }, { "Pas un mot. Pas un pas de trop." }, { "Passez à gauche. Moi, ils ne me verront pas.", "voleur", nil, nil, w = 2 }, { "Gardez votre meilleur sort pour la fin.", "mage", nil, nil, w = 2 },
    { "Ne me perdez pas de vue. Si vous pouvez.", "soigneur", nil, nil, w = 2 }, { "Lâchez votre démon. Juste un peu.", "demoniste", nil, nil, w = 2 }, { "Votre bête les a sentis avant nous.", "chasseur", nil, nil, w = 2 },
    { "Faites du bruit. Je ferai le reste.", "guerrier", nil, nil, w = 2 }, { "Choisissez bien votre visage.", "druide", nil, nil, w = 2 }, { "La nuit est de notre côté.", "nuit", nil, nil, w = 2 },
    { "Observez. Ceci ne s'apprend pas dans les livres.", "jeune", nil, nil, w = 2 }, { "Vous connaissez déjà la fin, n'est-ce pas ?", "aguerri", nil, nil, w = 2 },
    { "Souvenez-vous : nous n'étions pas là." }, { "Ils cherchent la lame. Regardez ma main." }, { "Un seul bruit, et tout commence." }, { "Je connais leur point faible. Eux aussi, bientôt." },
    { "Marchez dans mes pas. Exactement." }, { "Comptez jusqu'à trois. Je serai dans leur dos." }, { "L'instant approche. Il a un goût de fer." }, { "Je prends ceux que vous ne voyez pas." },
    { "S'ils vous parlent, ne répondez pas." },
} },
victory = {
acts = {
    { "range son arme et adresse un long regard à {cible}", "arme", nil, "main yeux mine" }, { "contemple la scène aux côtés de {cible}", nil, nil, "yeux corps mine" }, { "réapparaît derrière {cible}", nil, "monte", "corps", weak = true },
    { "fait disparaître toute trace du combat devant {cible}", nil, "auberge monte", "main" }, { "adresse un fin sourire à {cible}", nil, nil, "mine" }, { "incline la tête vers {cible}", nil, nil, "tete", weak = true },
    { "époussette sa manche sous le regard de {cible}", nil, nil, "main", mute = true },
},
manners = {
    { "sans un mot", nil, nil, "voix", mute = true }, { "sans paraître [essoufflé|essoufflée]", nil, nil, "voix" }, { "en rajustant sa capuche", "capuche", nil, "main" }, { "comme si de rien n'était", nil, nil, "mine" },
},
speech = {
    { "Ne traînons pas. D'autres viendront." }, { "C'était trop facile." }, { "Personne ne doit savoir." }, { "Un nom de moins sur ma liste." }, { "Vous voyez. C'était écrit." }, { "Le silence est revenu. J'aime mieux." },
    { "Vous avez hésité. Cela passera.", nil, "aguerri" }, { "Quelqu'un les a envoyés." }, { "Retenez ce lieu. Nous y reviendrons." }, { "Je n'ai vu que votre ombre. Eux aussi.", "voleur", nil, nil, w = 2 },
    { "Vous n'avez pas tout montré, je crois.", "mage", nil, nil, w = 2 }, { "J'ai senti que vous veilliez sur moi.", "soigneur", nil, nil, w = 2 }, { "Votre démon a l'air rassasié.", "demoniste", nil, nil, w = 2 },
    { "Votre bête n'a pas tout dit.", "chasseur", nil, nil, w = 2 }, { "Vous frappez sans haine. C'est plus inquiétant.", "guerrier", nil, nil, w = 2 }, { "Vous dormirez mal, ce soir. C'est normal.", "jeune", nil, nil, w = 2 },
    { "Vous avez retenu vos coups. Pourquoi ?", "aguerri", nil, nil, w = 2 }, { "La nuit effacera le reste.", "nuit", nil, nil, w = 2 },
    { "Il manque quelqu'un à l'appel. Dans leur camp." }, { "Ne touchez à rien. Pas encore." }, { "Ils nous attendaient. Demandez-vous pourquoi." }, { "Voilà un témoin qui ne parlera plus." },
    { "Tout s'est passé comme prévu. C'est inquiétant." }, { "Gardez cela pour vous." }, { "J'avais vu cette fin en rêve." }, { "Partons. Ce lieu a trop d'yeux." },
    { "Le plus dur reste à cacher." },
} },
thanks = {
acts = {
    { "murmure un remerciement à {cible}", nil, nil, "voix", mute = true }, { "croise le regard de {cible}", nil, nil, "yeux", weak = true }, { "incline la tête devant {cible}", nil, nil, "tete", weak = true },
    { "remercie {cible} d'un signe discret", nil, nil, "main" }, { "glisse une pièce dans la main de {cible}", nil, "monte", "main contact", weak = true }, { "pose la main sur sa poitrine en regardant {cible}", nil, nil, "main yeux", weak = true },
    { "remercie {cible} d'un simple regard", nil, nil, "yeux", mute = true },
},
manners = {
    { "sans un mot", nil, nil, "voix", mute = true }, { "comme on scelle un pacte", nil, nil, "mine" }, { "sans s'expliquer", nil, nil, "voix", mute = true }, { "avec un sourire énigmatique", nil, nil, "mine" },
},
speech = {
    { "Un jour, je vous rendrai cela." }, { "Je paie toujours mes dettes." }, { "Je n'oublie ni les torts, ni les services." }, { "Merci. N'en parlez à personne." }, { "Vous avez désormais [un allié|une alliée] dans l'ombre." },
    { "Un service en appelle un autre." }, { "Ce geste pèsera, le moment venu." }, { "Merci. Vous comprendrez plus tard pourquoi." }, { "Merci. C'était plus important que vous ne croyez." },
    { "Merci. À cette table, on entend bien des choses.", "aubergiste", nil, nil, w = 4 }, { "Merci. Ce métal gardera le silence.", "forgeron", nil, nil, w = 4 }, { "Merci. Et vous ne m'avez rien vendu.", "marchand", nil, nil, w = 4 },
    { "Merci d'avoir regardé ailleurs.", "garde", nil, nil, w = 4 }, { "Merci. Je garderai cela pour moi.", "maitre", nil, nil, w = 4 }, { "Merci. Personne d'autre n'a la clef ?", "banquier", nil, nil, w = 4 },
    { "Merci. Les bêtes savent à qui se fier.", "ecurie", nil, nil, w = 4 }, { "Merci. L'eau n'en dira rien.", "pecheur", nil, nil, w = 4 },
    { "Merci. Une ombre veillera sur vous." }, { "Merci. Oubliez-le, je m'en souviendrai pour deux." }, { "Merci. Vous aurez une réponse, le jour où vous poserez la question." }, { "Merci. Rares sont ceux qui ne demandent rien.", nil, "pnj" },
    { "Merci. Votre nom vient de changer de liste. C'est la bonne." }, { "Merci. Si l'on vous interroge, vous n'avez rien fait." }, { "Merci. Cela valait plus que de l'or." }, { "Je note. Et je n'écris jamais rien." },
} },
farewell = {
acts = {
    { "s'éloigne de {cible} sans bruit", nil, "monte", "corps depart voix", mute = true }, { "rabat sa capuche et salue {cible}", "capuche", nil, "main" }, { "recule d'un pas en saluant {cible}", nil, "monte", "corps" },
    { "disparaît avant que {cible} ait pu dire un mot", nil, "monte", "corps depart mine", mute = true }, { "adresse un dernier regard à {cible}", nil, nil, "yeux" }, { "s'attarde un instant près de {cible} avant de partir", nil, nil, "corps", weak = true },
    { "laisse une pièce sur le comptoir de {cible}", "comptoir", "monte banquier", "main", weak = true, w = 2 }, { "tourne bride après un signe à {cible}", "monte", nil, "corps main depart", mute = true, w = 2 },
    { "prend congé de {cible} d'un signe à peine visible", nil, nil, "main" },
},
manners = {
    { "sans se retourner", nil, nil, "yeux", mute = true, after = "depart" }, { "sans dire où [il|elle] va", nil, nil, "voix", mute = true }, { "comme si de rien n'était", nil, nil, "mine" }, { "avec un sourire énigmatique", nil, nil, "mine" },
},
speech = {
    { "Nous nous reverrons." }, { "Vous ne m'avez pas [vu|vue]." }, { "On m'attend. Ou on me cherche." }, { "Oubliez cette conversation." }, { "Ne me suivez pas.", nil, "pnj" }, { "Le moment venu, vous saurez." },
    { "Je suis déjà [resté|restée] trop longtemps." }, { "Gardez un œil ouvert. L'autre aussi." }, { "Comptez jusqu'à cent avant de sortir.", "auberge", "pnj", nil, w = 2 }, { "La nuit m'appelle.", "nuit", nil, nil, w = 2 },
    { "Le jour se lève. Je préfère l'ombre.", "matin" }, { "Marchez vite. Et ne répondez pas aux voix.", "sombre", "pnj", nil, w = 3 }, { "Les étoiles vous parleront de moi.", "elfe", nil, nil, w = 2 },
    { "Gardez ma bourse. Elle était vide.", "voleur", nil, nil, w = 2 }, { "Surveillez ce qui marche derrière vous.", "demoniste", nil, nil, w = 2 }, { "Si on me demande, je n'ai pas dormi ici.", "aubergiste", nil, nil, w = 4 },
    { "Je suis [passé|passée] par une autre porte, bien sûr.", "garde", nil, nil, w = 4 }, { "Gardez-moi ce que vous savez.", "marchand", nil, nil, w = 4 }, { "Oubliez la lame, et le client.", "forgeron", nil, nil, w = 4 },
    { "J'en sais assez, désormais.", "maitre", nil, nil, w = 4 }, { "N'ouvrez ce coffre à personne.", "banquier", nil, nil, w = 4 }, { "Tenez-les prêtes. On ne sait jamais.", "ecurie", nil, nil, w = 4 }, { "Si l'eau se trouble, partez.", "pecheur", nil, nil, w = 4 },
    { "Si je ne reviens pas, brûlez tout." }, { "Fermez les yeux. Voilà, je suis parti[|e]." }, { "Le reste vous parviendra autrement." }, { "Nous n'avons jamais parlé." },
    { "Ne m'attendez pas. J'arrive toujours." }, { "On vous donnera de mes nouvelles. Ne les croyez pas." }, { "Prenez l'autre chemin, ce soir.", "soir", "pnj" }, { "Je laisse une question derrière moi." },
    { "Quand vous entendrez trois coups, ce sera moi." }, { "Votre secret voyage bien avec moi." }, { "Changez vos habitudes. C'est un conseil.", nil, "pnj" }, { "Cherchez-moi où l'on ne cherche pas." },
    { "Le vent tourne. Je le suis." }, { "Gardez ma place. Et surveillez vos arrières.", nil, "pnj" },
} },
}

---------------------------------------------------------------- Jovial
P.jovial.gestures = {
friend = {
acts = {
    { "ouvre grand les bras en voyant {cible}", nil, nil, "main yeux" }, { "éclate de rire en apercevant {cible}", nil, nil, "voix mine yeux", weak = true }, { "accourt vers {cible}", nil, "monte", "corps", weak = true },
    { "serre {cible} dans ses bras", nil, "monte trophaut", "main contact" }, { "entraîne {cible} dans un pas de danse", nil, "monte", "corps contact" }, { "applaudit en voyant arriver {cible}", nil, nil, "main" },
    { "garde une place à {cible} sur le banc", "auberge", "monte", "corps", w = 2 }, { "rayonne en voyant {cible}", nil, nil, "mine yeux" },
},
manners = {
    { "en riant aux éclats", nil, nil, "voix mine" }, { "sans pouvoir cacher sa joie", nil, nil, "mine" }, { "en trépignant", nil, "monte moitauren", "corps" }, { "avec un large sourire", nil, nil, "mine" },
},
speech = {
    { "Vous voilà ! La journée est sauvée !", nil, "nuit soir" }, { "Alors, quelles nouvelles de la route ?" }, { "J'ai mille choses à vous dire !" }, { "Vous n'avez pas changé d'un poil !" }, { "Enfin ! J'allais lancer des recherches !" },
    { "Vous m'avez rapporté quelque chose ?" }, { "Ça se fête !" }, { "Dites-moi tout, et n'oubliez aucun détail !" }, { "Sans vous, mes plaisanteries tombent à plat !" }, { "Quelle joie de vous revoir !" },
    { "Je vous ai gardé la meilleure place !", "auberge", nil, nil, w = 2 }, { "Et comment va la bête ?", "chasseur", nil, nil, w = 2 }, { "Je surveille ma bourse, et je vous embrasse !", "voleur", nil, nil, w = 2 },
    { "J'ai failli ne pas vous voir, là en bas !", "petit", "moipetit", nil, w = 2 }, { "Baissez-vous, que je vous embrasse !", "grand moipetit", nil, nil, w = 2 }, { "{Mon nain préféré|Ma naine préférée} !", "nain", nil, nil, w = 2 },
    { "Vous voyez, on ne m'a pas encore changé[|e] en grenouille !", "mage", nil, nil, w = 2 },
    { "Je le savais, mon petit doigt me l'avait dit !" }, { "Vite, une chaise et des nouvelles fraîches !", "auberge", "monte" }, { "Vous êtes le meilleur moment de ma journée !" }, { "J'ai gardé toutes mes blagues pour vous !" },
    { "On reprend là où on en était ?" }, { "Ah, voilà enfin quelqu'un qui rit à mes histoires !" }, { "Mon cœur a fait un bond, et moi aussi !" }, { "C'est vous, c'est bien vous !" },
    { "La fine équipe est de retour !" },
} },
toast = {
acts = {
    { "trinque joyeusement avec {cible}", nil, nil, "main chope mine" }, { "lève bien haut son verre à la santé de {cible}", nil, nil, "main chope" }, { "offre une tournée à {cible}", "auberge", nil, "main chope", w = 2 },
    { "lève son verre et entonne une chanson pour {cible}", nil, nil, "voix main chope", mute = true }, { "remplit le verre de {cible} et trinque", nil, "monte", "main chope" }, { "grimpe sur un tabouret pour porter un toast à {cible}", "auberge", "monte", "corps chope", w = 2 },
    { "tend sa gourde à {cible}", nil, "auberge", "main chope" }, { "fait tinter son verre contre celui de {cible}", nil, "monte", "main chope" },
},
manners = {
    { "en renversant la moitié", nil, nil, "corps", after = "main" }, { "en riant", nil, nil, "voix mine" }, { "avec un clin d'œil", nil, nil, "yeux" }, { "avec un large sourire", nil, nil, "mine" }, { "en chantant faux", nil, nil, "voix", mute = true },
},
speech = {
    { "À la vôtre, et à la prochaine tournée !" }, { "C'est moi qui régale !" }, { "À nos amours et à nos dettes !" }, { "Buvons, le reste attendra !" }, { "À vous, à moi, et à celui qui paie !" }, { "Le dernier à finir chante !" },
    { "Cette chope n'allait pas se vider toute seule !" }, { "Aux amis, même ceux qu'on ne connaît pas encore !" }, { "Santé ! Et surtout, bonne humeur !" }, { "J'essaie de suivre un nain, souhaitez-moi bonne chance !", "nain", "moinain", nil, w = 2 },
    { "Montrons-leur comment on boit, chez nous !", "nain moinain", nil, nil, w = 3 }, { "Ça vous changera de la rosée !", "elfe", "moielfe", nil, w = 2 }, { "Un grand verre pour un petit gabarit !", "petit", "moipetit", nil, w = 2 },
    { "Vous pourriez la rafraîchir d'un geste, non ?", "mage", nil, nil, w = 2 }, { "Vous la bénissez, ou on boit tout de suite ?", "pretre", nil, nil, w = 2 }, { "Et pour l'ours, une deuxième chope ?", "druide", nil, nil, w = 2 },
    { "Trop tôt ? C'est toujours l'heure quelque part !", "matin" }, { "Rien de tel pour se réchauffer le nez !", "froid", nil, "froid", w = 2 }, { "Enfin quelque chose de frais !", "chaud", nil, "chaud", w = 2 }, { "À nous, et à nos belles couleurs !", "guilde", nil, nil, w = 2 },
    { "À vos beaux yeux, et à la patience du tavernier !", "auberge" }, { "À tout ce qui se mange et se boit !" }, { "À la bonne compagnie, donc à nous !" }, { "Je bois à tout, commencez la liste !" },
    { "À demain matin, qu'on regrettera !" }, { "À ma tante, qui m'a tout appris !" }, { "Au rire, le seul trésor qu'on garde !" }, { "À vos amours, et aux miennes perdues !" },
    { "Trinquons, avant que je me mette à chanter !" }, { "Aux verres pleins et aux soucis vides !" }, { "À celui qui trouvera le chemin du lit !", "auberge" }, { "Aux jours de fête, et aux autres aussi !" },
    { "Encore une, pour l'équilibre !" }, { "À la vôtre, et tant pis pour ma chemise !" },
} },
battle = {
acts = {
    { "adresse un clin d'œil à {cible} avant l'assaut", nil, nil, "yeux" }, { "fait tournoyer son arme à côté de {cible}", "arme", nil, "main" }, { "sifflote en regardant {cible}", nil, nil, "voix mine", mute = true },
    { "sautille sur place à côté de {cible}", nil, "monte moitauren", "corps", weak = true }, { "tape dans la main de {cible}", nil, "monte", "main contact" }, { "s'échauffe les bras à côté de {cible}", nil, nil, "corps main" },
    { "salue l'ennemi de loin et se tourne vers {cible}", nil, nil, "corps main" },
},
manners = {
    { "en sifflotant", nil, nil, "voix", mute = true }, { "avec un sourire confiant", nil, nil, "mine" }, { "sans la moindre inquiétude", nil, nil, "mine" }, { "en étouffant un rire", nil, nil, "voix mine" },
},
speech = {
    { "Le premier qui tombe paie la tournée !" }, { "Allons, ça va nous dégourdir les jambes !" }, { "Si on gagne, j'en fais une chanson !" }, { "On compte les coups ? Je commence !" }, { "Tout sauf le visage ! J'y tiens !" },
    { "À trois ! Un, deux… bon, j'y vais !" }, { "Ils ne savent pas à qui ils ont affaire. Moi non plus !" }, { "Restez près de moi, je porte chance !" }, { "On y va, et on rentre à temps pour manger !" }, { "Visez-les, eux. Pas moi !", "mage", nil, nil, w = 2 },
    { "Vous avez de quoi me recoudre, j'espère !", "soigneur", nil, nil, w = 2 }, { "Après vous, j'insiste !", "guerrier", nil, nil, w = 2 }, { "Votre bête d'abord, elle a l'air plus courageuse que moi !", "chasseur", nil, nil, w = 2 },
    { "Laissez-m'en un peu !", "voleur", nil, nil, w = 2 }, { "Votre démon sait que je suis de son côté, hein ?", "demoniste", nil, nil, w = 2 }, { "Faites l'ours, j'adore l'ours !", "druide", nil, nil, w = 2 },
    { "Faites comme moi ! Enfin, en mieux !", "jeune", nil, nil, w = 2 }, { "Je me mets derrière vous, pour mieux admirer !", "aguerri", nil, nil, w = 2 }, { "Passez-leur entre les jambes !", "petit", "moipetit", nil, w = 2 },
    { "Souriez, ça les perturbe !" }, { "J'ai pris mon caillou porte-bonheur !" }, { "On leur demande gentiment d'abord ?" }, { "Celui qui rate son entrée fait la vaisselle !" },
    { "Je tremble, mais c'est d'impatience !" }, { "Je passe devant ! Enfin, juste derrière !" }, { "Que le spectacle commence !" }, { "Et n'oubliez pas de vous amuser !" },
    { "Un pour tous, et tous à table ensuite !" },
} },
victory = {
acts = {
    { "lève le poing en riant vers {cible}", nil, nil, "main voix mine" }, { "applaudit {cible} à tout rompre", nil, nil, "main" }, { "saute de joie devant {cible}", nil, "monte moitauren", "corps" }, { "improvise une petite danse autour de {cible}", nil, "monte", "corps" },
    { "tape dans les mains de {cible}", nil, "monte", "main contact" }, { "salue l'exploit de {cible} d'une grande révérence", nil, "monte", "corps" }, { "félicite {cible} avec entrain", nil, nil, "mine" },
},
manners = {
    { "en s'époussetant", nil, nil, "main" }, { "en riant", nil, nil, "voix mine" }, { "avec un grand sourire", nil, nil, "mine" }, { "en cherchant son souffle", nil, "moimort", "voix" },
},
speech = {
    { "Encore une victoire !" }, { "Et pas une égratignure ! Ou presque." }, { "Voilà qui mérite une chanson !" }, { "Quelle bagarre ! J'en tremble encore !" }, { "On fait une belle équipe !" }, { "J'ai fermé les yeux à la fin. On a gagné ?" },
    { "Je le raconterai mieux que ça ne s'est passé !" }, { "Quelqu'un a vu ma dignité ? Elle est tombée par là !" }, { "On recommence ? Non ? Tant mieux !" }, { "Quel feu d'artifice !", "mage", nil, nil, w = 2 },
    { "Toujours en un morceau, et c'est grâce à vous !", "soigneur", nil, nil, w = 2 }, { "Rappelez-moi de ne jamais vous fâcher !", "guerrier", nil, nil, w = 2 }, { "Une caresse pour la bête, elle l'a bien méritée !", "chasseur", nil, nil, w = 2 },
    { "Vous étiez là ? Je ne vous avais pas {vu|vue} !", "voleur", nil, nil, w = 2 }, { "Même votre démon a souri, je crois !", "demoniste", nil, nil, w = 2 }, { "Les griffes, c'est quand même pratique !", "druide", nil, nil, w = 2 },
    { "Vous apprenez plus vite que moi !", "jeune", nil, nil, w = 2 }, { "Vous ne m'avez rien laissé !", "aguerri", nil, nil, w = 2 }, { "Nos couleurs sont encore plus belles, d'un coup !", "guilde", nil, nil, w = 2 },
    { "Ah, on a fière allure, après ça !" }, { "J'ai mal aux côtes à force de rire !" }, { "Mes genoux applaudissent encore !" }, { "C'était moins une ! J'adore quand c'est moins une !" },
    { "On devrait faire payer l'entrée !" }, { "Bravo nous ! Surtout vous !" }, { "Mon caillou porte-bonheur a encore frappé !" }, { "Je propose un gâteau ! Un gros !" },
    { "Vite, un barde, avant que j'oublie les détails !" },
} },
thanks = {
acts = {
    { "remercie chaleureusement {cible}", nil, nil, "mine" }, { "secoue la main de {cible} avec enthousiasme", nil, "monte", "main contact mine", weak = true }, { "fait une révérence à {cible}", nil, "monte", "corps", weak = true },
    { "adresse à {cible} un sourire jusqu'aux oreilles", nil, nil, "mine", weak = true }, { "remercie {cible} dix fois de suite", nil, nil, "voix", mute = true }, { "serre {cible} contre son cœur", "ami", "pnj monte trophaut", "main contact", weak = true },
    { "remercie {cible} d'un grand geste", nil, nil, "main" },
},
manners = {
    { "en rougissant un peu", nil, "moimort", "mine" }, { "en sautillant", nil, "monte auberge moitauren", "corps" }, { "avec un large sourire", nil, nil, "mine" }, { "en cherchant quoi offrir en retour", nil, "pnj", "yeux" },
},
speech = {
    { "Mille mercis !" }, { "Vous êtes une perle !" }, { "Je vous revaudrai ça, en mieux !" }, { "Vous venez d'illuminer ma journée !", nil, "nuit" }, { "Merci, merci, et encore merci !" }, { "Si j'écris mes mémoires, vous y serez !" },
    { "Vous êtes trop aimable ! Surtout, ne changez rien !" }, { "Je ne sais plus quoi dire. Et c'est rare !" }, { "Merci ! Je vous chanterai quelque chose, un jour !" }, { "Merci ! Je ne repars plus d'ici !", "aubergiste", nil, nil, w = 4 },
    { "Merci ! Ça brille presque autant que moi !", "forgeron", nil, nil, w = 4 }, { "Merci ! Ma bourse est vide, mais mon cœur est plein !", "marchand", nil, nil, w = 4 }, { "Merci ! Je dormirai sur mes deux oreilles !", "garde", nil, nil, w = 4 },
    { "Merci ! Et une caresse à toutes vos bêtes !", "ecurie", nil, nil, w = 4 }, { "Merci ! J'ai presque tout compris !", "maitre", nil, nil, w = 4 }, { "Merci ! Dites bonjour à mes pièces !", "banquier", nil, nil, w = 4 },
    { "Merci ! Le prochain poisson portera votre nom !", "pecheur", nil, nil, w = 4 }, { "Merci ! Quel accueil, comme toujours !", "pnj bienvu", nil, nil, w = 2 },
    { "Vous méritez une statue ! Une petite, pour commencer !" }, { "Merci ! Je vous embrasserais, si j'étais mieux coiffé[|e] !" }, { "Merci ! Vous avez un cœur en or !" }, { "Oh, il ne fallait pas ! Mais merci quand même !" },
    { "Merci ! C'est ma fête, ou quoi ?" }, { "Merci ! Je vais le raconter à tout le monde !" }, { "Merci ! Vous êtes un rayon de soleil !", nil, "nuit" }, { "Merci ! Je vous dois une chanson et un bon repas !" },
} },
farewell = {
acts = {
    { "agite la main pour dire au revoir à {cible}", nil, nil, "main" }, { "envoie un baiser à {cible} en partant", nil, "pnj", "main" }, { "serre {cible} dans ses bras avant de partir", nil, "monte pnj trophaut", "main contact" },
    { "s'en va à reculons en saluant {cible}", nil, "monte", "corps" }, { "prend congé de {cible} d'une pirouette", nil, "monte moitauren", "corps" }, { "fait ses adieux à {cible} avec de grands gestes", nil, nil, "main" },
    { "s'éloigne de {cible} en chantonnant", nil, nil, "corps voix depart", mute = true }, { "fait cabrer sa monture pour saluer {cible}", "monte", nil, "corps", w = 3 },
},
manners = {
    { "en manquant de trébucher", nil, "monte", "corps" }, { "sans cesser de sourire", nil, nil, "mine" }, { "en riant", nil, nil, "voix mine" }, { "sans regarder où [il|elle] va", nil, nil, "yeux", after = "depart", mute = true },
},
speech = {
    { "Bonne route, et que la chance vous sourie !", nil, "pnj" }, { "Tâchez de rester en un seul morceau !", nil, "pnj" }, { "On se revoit vite, j'y compte !" }, { "Je file, on m'attend à table !" }, { "À bientôt ! Vous me manquez déjà !" },
    { "Mangez bien, dormez bien, et riez beaucoup !" }, { "Pensez à moi, mais pas trop fort !" }, { "Je me sauve avant de pleurer !" }, { "Si on vous demande, c'était une belle rencontre !", nil, "connu pnj" }, { "Faites de beaux rêves !", "nuit", "garde" },
    { "Bonne soirée, et gardez-moi une part de dessert !", "soir" }, { "Passez une merveilleuse journée !", "matin" }, { "Rentrez vite au chaud !", "froid", "pnj", "froid", w = 2 }, { "Je file, cet endroit me donne la chair de poule !", "sombre", nil, nil, w = 3 },
    { "Et ne mettez le feu à rien !", "mage", nil, nil, w = 2 }, { "Tiens, j'ai encore ma bourse ! Vous baissez !", "voleur", nil, nil, w = 2 }, { "Une caresse à votre bête !", "chasseur", nil, nil, w = 2 }, { "Ne videz pas tous les tonneaux sans moi !", "aubergiste", nil, nil, w = 4 },
    { "Bon courage ! L'uniforme vous va à ravir !", "garde", nil, nil, w = 4 }, { "Ne tapez pas trop fort sans moi !", "forgeron", nil, nil, w = 4 }, { "Je reviendrai avec de l'or, promis !", "marchand", nil, nil, w = 4 }, { "Je pars m'entraîner ! Demain, peut-être !", "maitre", nil, nil, w = 4 },
    { "Tenez compagnie à mes pièces !", "banquier", nil, nil, w = 4 }, { "Donnez-leur une friandise de ma part !", "ecurie", nil, nil, w = 4 }, { "Laissez quelques poissons pour les autres !", "pecheur", nil, nil, w = 4 },
    { "Gardez-moi une place dans vos bons souvenirs !" }, { "Je m'en vais, retenez vos larmes !" }, { "À la prochaine, et pas de bêtises sans moi !" }, { "C'était un plaisir, pour vous surtout !" },
    { "Je pars devant, suivez si vous pouvez !" }, { "Que vos poches soient pleines et vos soucis légers !" }, { "Riez souvent, ça tient chaud !" }, { "Gardez ce sourire, il vous va bien !", nil, "pnj" },
    { "Allez, j'y vais ! J'y vais vraiment ! Au revoir !" }, { "On remet ça très vite, c'est un ordre !" }, { "Embrassez tout le monde de ma part !" }, { "Bon vent, bonne mer et bonne soupe !" },
    { "Si vous vous ennuyez, pensez à ma tête !" }, { "Je reviendrai, c'est une menace !" },
} },
}

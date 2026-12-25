local _, FRP = ...

-- Pieces of the other gestures: reunion, toast, before and after the fight, thanks, farewell. Same format as Pieces.lua.
-- Each gesture has its own lists; the generator adds the tone's manners of speaking ("et grommelle").
-- An act without "weak" makes the gesture by itself (a nod is no thanks). An act that leaves is mute: one does not
-- speak once gone. Nothing here states what the addon cannot know: no loot, no wound, no reason for the thanks.

local P = FRP.PIECES.fr

---------------------------------------------------------------- Rough
P.rough.gestures = {
friend = {
acts = {
    { "donne une franche accolade à {target}", nil, "mounted", "hand contact" }, { "bouscule {target} de l'épaule", nil, "mounted outofreach short", "body contact", weak = true },
    { "assène une claque dans le dos de {target}", nil, "mounted outofreach", "hand contact" }, { "grogne de contentement en voyant {target}", nil, nil, "voice eyes", mute = true },
    { "s'avance vers {target} les bras écartés", nil, "mounted", "body hand" }, { "hoche la tête en reconnaissant {target}", nil, nil, "head eyes", weak = true },
    { "fait signe à {target} d'approcher", nil, nil, "hand", weak = true }, { "serre la main de {target} à lui broyer les doigts", nil, "mounted", "hand contact" },
    { "tire un tabouret pour {target}", "inn", "mounted", "hand", w = 2 }, { "arrête sa monture en reconnaissant {target}", "mounted", nil, "body eyes", weak = true, w = 2 },
},
manners = {
    { "en cachant mal sa joie", nil, nil, "face" }, { "avec un sourire en coin", nil, nil, "face" }, { "sans y aller de main morte", nil, nil, "body", after = "contact" },
    { "en reniflant un bon coup", nil, nil, "voice", mute = true },
},
speech = {
    { "Te revoilà !" }, { "Toujours en vie, toi ?", nil, "undead" }, { "T'en as mis, du temps." }, { "J'ai failli m'inquiéter." }, { "[Content|Contente] de revoir ta trogne." },
    { "C'est pas trop tôt." }, { "J'avais parié que tu reviendrais." }, { "Sans toi, on s'ennuie ferme." }, { "On en était où, déjà ?" }, { "T'as pas changé. Dommage." },
    { "Alors, raconte. T'as cogné qui ?" }, { "Assieds-toi, t'as l'air {crevé|crevée}.", "inn", "mounted", nil, w = 2 },
    { "Toujours le pied léger, à ce que je vois.", "short", "selfshort", nil, w = 2 }, { "T'as encore grandi, ou quoi ?", "tall selfshort", nil, nil, w = 2 },
    { "Tes démons t'ont pas encore {bouffé|bouffée} ?", "warlock", nil, nil, w = 2 }, { "Et ta bestiole, elle va ?", "hunter", nil, nil, w = 2 },
    { "Rends-moi ma bourse, et on s'embrasse.", "rogue", nil, nil, w = 2 }, { "Le clan demandait après toi.", "dwarf selfdwarf", nil, nil, w = 2 },
    { "Approche, que je te raconte la dernière." }, { "J'ai gardé tes histoires en tête, tu sais." }, { "Alors, t'as fini de vadrouiller ?" }, { "Toi, au moins, t'as gardé la même tête." },
    { "Y en a eu, du chemin, depuis." }, { "Ça manquait de quelqu'un pour râler avec moi." }, { "On rattrape le temps perdu ?" }, { "Je savais que t'étais trop {têtu|têtue} pour disparaître." },
    { "Ta place est toujours là." },
} },
toast = {
acts = {
    { "cogne sa chope contre celle de {target}", nil, "mounted", "hand mug" }, { "lève sa chope vers {target}", nil, nil, "hand mug" },
    { "fait glisser une chope vers {target}", "inn", "mounted", "hand mug", w = 2 }, { "trinque avec {target}", nil, nil, "hand mug" },
    { "vide sa chope à la santé de {target}", nil, nil, "hand mug voice drunk", mute = true }, { "remplit la chope de {target} et trinque", nil, "mounted", "hand mug" },
    { "tend sa gourde à {target}", nil, "inn", "hand mug" }, { "frappe la table de sa chope en l'honneur de {target}", "inn", "mounted", "hand mug" },
},
manners = {
    { "sans en perdre une goutte", nil, nil, "body", after = "drunk" }, { "avec un rot satisfait", nil, nil, "face", mute = true, after = "drunk" },
    { "avec un sourire en coin", nil, nil, "face" }, { "en éclaboussant tout le monde", "inn", nil, "body" }, { "sans faire de manières", nil, nil, "face" },
},
speech = {
    { "À la tienne !" }, { "Bois, ça réchauffe.", nil, "hot" }, { "Cul sec !" }, { "À ceux qui sont plus là." }, { "À nos vieux os, tant qu'ils tiennent." },
    { "Si ça pique, c'est que c'est bon." }, { "On boit d'abord, on cause après." }, { "La prochaine est pour toi." }, { "À la bagarre, et à ceux qui en reviennent." },
    { "T'as soif, ça se voit." }, { "Doucement, t'as pas l'habitude.", "younger" }, { "Enfin quelqu'un qui sait boire.", "dwarf", nil, nil, w = 2 },
    { "Voyons si les elfes tiennent la bière.", "elf", "selfelf", nil, w = 2 }, { "À la santé des gnomes ! Prends la grande.", "gnome", "selfshort", nil, w = 2 },
    { "Pas de tour de magie dans mon verre, hein.", "mage", nil, nil, w = 2 }, { "Y a rien de mieux contre le froid.", "cold", nil, "cold", w = 2 },
    { "Par cette chaleur, ça se refuse pas.", "hot", nil, "hot", w = 2 }, { "C'est la dernière. Enfin, l'avant-dernière.", "night" }, { "À nos couleurs !", "guild", nil, nil, w = 2 },
    { "À ta santé, et à la mienne après.", nil, "undead selfundead" }, { "Vide-moi ça, qu'on recommence." }, { "À nos pieds, et au chemin qu'ils ont fait." }, { "À ceux qui paient leurs dettes." },
    { "Au toit, au feu et au fût.", "inn" }, { "À la tienne, et tant pis pour demain." }, { "Que ton gosier reste au frais." }, { "À ceux qui nous ont donné du fil à retordre." },
    { "Une pour la soif, une pour le plaisir." }, { "Trinque plus fort, je deviens sourd[|e]." }, { "Au premier qui roule sous la table.", "inn" }, { "À nos mères, qui regardent ailleurs." },
    { "Bois, avant que je le fasse pour toi." }, { "À la vie, tant qu'elle dure." }, { "T'as le coude souple, c'est bon signe." },
} },
battle = {
acts = {
    { "fait craquer ses jointures en regardant {target}", nil, nil, "hand eyes" }, { "donne un coup de coude à {target}", nil, "mounted outofreach", "body contact", weak = true },
    { "crache dans ses mains et fait signe à {target}", nil, nil, "hand voice" }, { "empoigne son arme et se place devant {target}", "weapon", "mounted", "hand body" },
    { "fait signe à {target} de rester derrière", nil, "seasoned", "hand" }, { "désigne l'ennemi à {target} d'un coup de menton", nil, nil, "head" },
    { "serre les dents et jette un œil à {target}", nil, nil, "face eyes voice" }, { "cogne son poing contre celui de {target}", nil, "mounted", "hand contact" },
},
manners = {
    { "en resserrant sa ceinture", "belt", nil, "hand" }, { "en roulant des épaules", nil, nil, "body" }, { "avec un sourire mauvais", nil, nil, "face" },
    { "sans quitter l'ennemi des yeux", nil, nil, "eyes" },
},
speech = {
    { "On va leur montrer !" }, { "Reste derrière si t'as peur.", nil, "seasoned warrior" }, { "On tape d'abord, on cause après." }, { "Je prends le plus gros." },
    { "Traîne pas dans mes pattes." }, { "Si je tombe, tu me ramasses." }, { "T'es {prêt|prête} ? Moi, oui." }, { "Allez, qu'on en finisse." }, { "Ça va cogner." },
    { "J'en ai vu de plus moches." }, { "Lance tes sorts, je fais le reste.", "mage", nil, nil, w = 2 }, { "Tu me remets debout si ça tourne mal, hein ?", "healer", nil, nil, w = 2 },
    { "Toi et moi, devant.", "warrior", nil, nil, w = 2 }, { "Ta bête et moi, on passe en premier.", "hunter", nil, nil, w = 2 }, { "Je les occupe, tu les plantes.", "rogue", nil, nil, w = 2 },
    { "Tiens ton démon, qu'il me morde pas.", "warlock", nil, nil, w = 2 }, { "Fais l'ours, ça les calmera.", "druid", nil, nil, w = 2 }, { "Regarde faire, et apprends.", "younger", nil, nil, w = 2 },
    { "Après toi. C'est toi qui sais faire.", "seasoned", nil, nil, w = 2 }, { "Un gnome sous leur garde, effet de surprise assuré.", "gnome", "selfshort", nil, w = 2 }, { "Moi, je m'occupe des genoux.", "selfshort" },
    { "Garde ton souffle, on criera après." }, { "Reste sur le côté, je tape large." }, { "On entre, on cogne, on sort." }, { "J'ai les poings qui me démangent." },
    { "Au signal, on fonce. C'est moi, le signal." }, { "Reste dans mon ombre, elle est large.", nil, "short" }, { "Qu'on me laisse de la place." }, { "T'inquiète, j'ai un plan. Taper." },
    { "Ça sent la castagne." },
} },
victory = {
acts = {
    { "donne une bourrade à {target}", nil, "mounted", "body contact" }, { "s'essuie le front et regarde {target}", nil, "selfundead", "hand eyes", weak = true },
    { "reprend son souffle à côté de {target}", nil, "selfundead", "body", weak = true }, { "brandit un poing victorieux vers {target}", nil, nil, "hand" },
    { "fait craquer ses épaules devant {target}", nil, nil, "body", weak = true }, { "range son arme et hoche la tête vers {target}", "weapon", nil, "hand head" },
    { "tape dans la main de {target}", nil, "mounted", "hand contact" }, { "adresse un sourire fatigué à {target}", nil, nil, "face" },
},
manners = {
    { "en se massant l'épaule", nil, nil, "hand" }, { "sans cacher sa satisfaction", nil, nil, "face" }, { "en soufflant comme un bœuf", nil, "selfundead", "voice", mute = true },
},
speech = {
    { "Pas mal, hein ?" }, { "J'ai connu pire." }, { "Et voilà le travail." }, { "T'es encore en un morceau, c'est déjà ça." }, { "Y en a d'autres ?" }, { "Ça m'a donné soif." },
    { "T'as bien cogné." }, { "On remet ça quand tu veux." }, { "J'ai mal partout. C'est bon signe." }, { "Dis rien à personne, mais j'ai failli glisser." },
    { "Ça sent le roussi. Beau travail.", "mage", nil, nil, w = 2 }, { "Sans toi, j'y restais.", "healer", nil, nil, w = 2 }, { "Tu cognes dur, toi.", "warrior", nil, nil, w = 2 },
    { "Elle a mérité un os, ta bête.", "hunter", nil, nil, w = 2 }, { "J'ai même pas vu ton coup partir.", "rogue", nil, nil, w = 2 }, { "Ton démon a bien bossé.", "warlock", nil, nil, w = 2 },
    { "Tu t'en es bien {tiré|tirée}, toi.", "younger", nil, nil, w = 2 }, { "T'as fait le plus gros, faut le reconnaître.", "seasoned", nil, nil, w = 2 }, { "Va falloir redresser tout ça au marteau.", "smithing", nil, "craft" },
    { "Qui a encore ses dents ?" }, { "Voilà, ça, c'est fait." }, { "On a l'air de quoi, maintenant ?" }, { "J'ai connu des siestes plus reposantes." },
    { "T'as gardé ton sang-froid. Bien." }, { "Bon. On mange ?" }, { "Ça leur apprendra." }, { "J'en ai plein les pattes, mais je recommencerais." },
    { "Faudra la raconter, celle-là." },
} },
thanks = {
acts = {
    { "tape sur l'épaule de {target}", nil, "mounted outofreach npc", "hand contact", weak = true }, { "se gratte la nuque devant {target}", nil, nil, "hand", weak = true },
    { "marmonne un merci à {target}", nil, nil, "voice", mute = true }, { "hoche la tête pour remercier {target}", nil, nil, "head" }, { "remercie {target} d'un grognement", nil, nil, "voice", mute = true },
    { "serre la main de {target} un peu trop fort", nil, "mounted", "hand contact", weak = true }, { "remercie {target} d'une bourrade", nil, "npc mounted", "body contact" },
    { "remercie {target} d'un geste de la main", nil, nil, "hand" }, { "regarde ses bottes devant {target}", "boots", "mounted selftauren", "eyes", weak = true },
},
manners = {
    { "en évitant son regard", nil, nil, "eyes" }, { "d'un air gêné", nil, nil, "face" }, { "sans trouver ses mots", nil, nil, "voice", mute = true }, { "en se raclant la gorge", nil, nil, "voice" },
},
speech = {
    { "Merci, hein." }, { "Bon… je t'en dois une." }, { "J'oublie pas ce genre de choses. Merci." }, { "T'étais pas {obligé|obligée}. Merci." }, { "Merci. La prochaine tournée est pour moi.", nil, "innkeeper" },
    { "T'as bon fond, toi. Merci." }, { "Je sais pas dire ces choses-là. Merci." }, { "Merci. Si t'as besoin de bras, tu sais où me trouver.", nil, "npc" }, { "Ça, je m'en souviendrai." }, { "Merci bien. Mais va pas le répéter." },
    { "Merci. Si t'as un truc à réparer, c'est pour moi.", "smithing", "smith", "craft" }, { "T'as un cœur grand comme ça. Merci.", "short", "selfshort", nil, w = 2 },
    { "Merci. On est bien, chez toi.", "innkeeper", nil, nil, w = 4 }, { "Merci. C'est du bon travail.", "smith", nil, nil, w = 4 }, { "Merci. Tu m'as pas trop [volé|volée], cette fois.", "merchant", nil, nil, w = 4 },
    { "Merci de veiller. On dort mieux.", "guard", nil, nil, w = 4 }, { "Merci de t'occuper des bêtes.", "stables", nil, nil, w = 4 }, { "Merci pour la leçon.", "trainer", nil, nil, w = 4 },
    { "Merci. Garde-moi bien tout ça.", "banker", nil, nil, w = 4 }, { "Merci. Et garde-moi un beau poisson.", "fisher", nil, nil, w = 4 },
    { "Ça, c'est un beau geste. Merci." }, { "Merci. T'es quelqu'un de bien, garde ça pour toi.", nil, "npc" }, { "Je te revaudrai ça, parole." }, { "Eh ben… merci, quoi." },
    { "Merci. J'ai la mémoire longue pour ces choses-là." }, { "T'as fait ça bien. Merci." }, { "Merci. Un jour, ce sera mon tour." }, { "Merci. Tu m'enlèves une épine du pied." },
} },
farewell = {
acts = {
    { "tourne les talons après un signe à {target}", nil, "mounted", "body hand gone", mute = true }, { "remet son sac sur l'épaule et salue {target}", nil, nil, "hand" },
    { "lève la main vers {target} avant de s'en aller", nil, nil, "hand" }, { "prend congé de {target} d'un hochement de tête", nil, nil, "head" },
    { "donne une dernière tape sur l'épaule de {target}", nil, "npc mounted outofreach", "hand contact" }, { "grogne un au revoir à {target}", nil, nil, "voice", mute = true },
    { "s'écarte du comptoir de {target}", "counter", "mounted", "body", weak = true, w = 2 }, { "repousse son tabouret et salue {target}", "inn", "npc mounted", "body", w = 2 },
    { "fait faire demi-tour à sa monture et salue {target}", "mounted", nil, "body hand", w = 3 },
},
manners = {
    { "en rajustant sa ceinture", "belt", nil, "hand" }, { "sans faire de manières", nil, nil, "face" }, { "en bâillant", "evening", "selfundead", "voice", mute = true }, { "sans se retourner", nil, nil, "eyes", mute = true, after = "gone" },
},
speech = {
    { "Allez, à la revoyure !" }, { "Bon, c'est pas tout ça, mais j'ai à faire." }, { "Fais gaffe à toi." }, { "Tâche de rester en vie.", nil, "npc undead" }, { "On se recroisera bien." }, { "Va pas mourir bêtement.", nil, "npc undead" },
    { "Allez, je file." }, { "À la prochaine. Et c'est toi qui paies.", nil, "npc" }, { "Bon vent !" }, { "Va dormir, t'as une sale mine.", "night", "npc" }, { "Il se fait tard, je rentre.", "evening" },
    { "Couvre-toi, ça pince.", "cold", nil, "cold", w = 2 }, { "Reste pas ici {tout seul|toute seule}.", "grim", "npc", nil, w = 3 }, { "Regarde où tu mets les pieds.", "outdoors", "npc" },
    { "Fais gaffe à toi, et à la revoyure.", "short", "selfshort", nil, w = 2 }, { "Et joue pas trop avec le feu.", "mage", nil, nil, w = 2 }, { "Et garde tes mains dans tes poches.", "rogue", nil, nil, w = 2 },
    { "Nourris bien ta bête.", "hunter", nil, nil, w = 2 }, { "Que ta chope soit jamais vide.", "dwarf selfdwarf", nil, nil, w = 2 }, { "Porte bien nos couleurs.", "guild", nil, nil, w = 2 },
    { "Garde-moi un tonneau au frais.", "innkeeper", nil, nil, w = 4 }, { "Bonne garde. T'endors pas.", "guard", nil, nil, w = 4 }, { "Laisse pas refroidir la forge.", "smith", nil, nil, w = 4 },
    { "Je reviendrai quand j'aurai des sous.", "merchant", nil, nil, w = 4 }, { "Donne-leur à manger de ma part.", "stables", nil, nil, w = 3 }, { "Je m'en vais répéter tout ça.", "trainer", nil, nil, w = 4 },
    { "Touche pas à mes sous.", "banker", nil, nil, w = 4 }, { "Allez, bonne pêche.", "fisher", nil, nil, w = 4 },
    { "Bon, la route m'attend.", nil, "npc" }, { "Allez, prends soin de ta carcasse." }, { "Je m'en vais, avant de m'enraciner." }, { "À un de ces jours." },
    { "Si on te cherche des noises, dis que tu me connais." }, { "Salue les tiens de ma part." }, { "Bon. J'y vais, et sans me retourner." }, { "Mange un morceau en route, ça requinque.", nil, "npc tauren orc dwarf" },
    { "On remet ça quand tu veux.", nil, "npc" }, { "Garde l'œil ouvert et le ventre plein." }, { "Allez, je file, j'ai de la route.", "outdoors", "npc" }, { "J'ai connu pire compagnie." },
    { "Je te laisse, mes bottes s'impatientent.", "boots", "selftauren" }, { "Tiens-toi {droit|droite}, et cogne juste.", nil, "npc" }, { "À la prochaine, si les routes le veulent." },
} },
}

---------------------------------------------------------------- Noble
P.noble.gestures = {
friend = {
acts = {
    { "accueille {target} avec chaleur", nil, nil, "face" }, { "pose une main sur l'épaule de {target}", nil, "mounted outofreach", "hand contact", weak = true },
    { "s'avance vers {target} les mains tendues", nil, "mounted", "body hand" }, { "serre longuement la main de {target}", nil, "mounted", "hand contact" },
    { "s'incline devant {target} avec une joie sincère", nil, "mounted", "body face" }, { "se lève pour accueillir {target}", "inn", "mounted", "body", w = 2 },
    { "donne l'accolade à {target}", nil, "mounted", "hand contact" }, { "salue {target} comme on salue les siens", nil, nil, "face" },
    { "met pied à terre pour accueillir {target}", "mounted", nil, "body", w = 2 },
},
manners = {
    { "sans cacher son plaisir", nil, nil, "face" }, { "avec une émotion contenue", nil, nil, "face" }, { "en inclinant la tête", nil, nil, "head" },
    { "sans se soucier de l'étiquette", nil, nil, "face", after = "contact" },
},
speech = {
    { "Votre présence me réjouit." }, { "Les jours étaient longs, sans vous." }, { "Voilà un visage que j'espérais revoir." }, { "Vous m'avez manqué, je l'avoue." },
    { "J'espère que la route vous a {épargné|épargnée}." }, { "Je vous dois encore une longue conversation." }, { "Comment se portent les vôtres ?" }, { "J'ai pensé à vous plus d'une fois." },
    { "Rien ne pouvait me faire plus plaisir." }, { "Prenez place, je vous en prie.", "inn", "mounted", nil, w = 2 }, { "Vos prières ont dû veiller sur moi.", "priest", nil, nil, w = 2 },
    { "La Lumière nous réunit de nouveau.", "paladin selfpaladin", nil, nil, w = 3 }, { "Votre fidèle compagnon se porte bien, j'espère ?", "hunter", nil, nil, w = 2 },
    { "Votre bras a-t-il pris un peu de repos ?", "warrior", nil, nil, w = 2 }, { "Les miens demandent souvent de vos nouvelles.", "dwarf selfdwarf", nil, nil, w = 2 }, { "Cette soirée finira mieux qu'elle n'a commencé.", "evening" },
    { "Je n'espérais plus ce bonheur." }, { "Mes pensées vous ont suivi{|e} sur la route." }, { "Il me tardait de vous revoir." }, { "Vous êtes ici chez vous.", "inn", nil },
    { "Le temps n'a rien effacé." }, { "Racontez-moi tout, je vous prie." }, { "Votre place à mes côtés est restée vide." }, { "Que de choses à nous dire." },
    { "L'amitié est le plus sûr des remparts." },
} },
toast = {
acts = {
    { "lève son verre en l'honneur de {target}", nil, nil, "hand mug" }, { "incline sa coupe vers {target}", nil, nil, "hand mug" }, { "sert à boire à {target} et lève son verre", nil, "mounted", "hand mug" },
    { "trinque avec {target}", nil, nil, "hand mug" }, { "porte un toast à {target}", nil, nil, "hand mug" }, { "se lève et tend son verre vers {target}", "inn", "mounted", "hand mug body", w = 2 },
    { "partage sa gourde avec {target}", nil, "inn", "hand mug" },
},
manners = {
    { "avec solennité", nil, nil, "face" }, { "en soutenant son regard", nil, nil, "eyes" }, { "en inclinant la tête", nil, nil, "head" }, { "avec un sourire discret", nil, nil, "face" },
},
speech = {
    { "À votre santé, et à celle des vôtres.", nil, "undead" }, { "À ceux qui ne sont plus des nôtres." }, { "À la paix, quand elle viendra." }, { "Que votre maison ne manque jamais de rien." },
    { "À l'honneur, et à ceux qui le gardent." }, { "Buvons à cette rencontre." }, { "Que demain nous trouve debout." }, { "À la route qui nous a réunis." }, { "À votre courage." },
    { "Rien ne vaut une bière naine, dit-on.", "dwarf", "selfdwarf", nil, w = 2 }, { "À nos montagnes.", "dwarf selfdwarf", nil, nil, w = 3 }, { "À notre bannière.", "guild", nil, nil, w = 2 },
    { "À la Lumière, qui nous garde.", "paladin selfpaladin", nil, nil, w = 2 }, { "Voici de quoi oublier le froid.", "cold", nil, "cold", w = 2 }, { "Que cette soirée vous soit légère.", "evening" },
    { "À vos premiers pas sur la route.", "younger", nil, nil, w = 2 }, { "À vos hauts faits, dont on parle jusqu'ici.", "seasoned", nil, nil, w = 2 },
    { "À vos projets, et à leur réussite." }, { "À la mémoire des justes." }, { "À l'amitié, qui se passe de serments." }, { "Que ce verre scelle notre bonne entente." },
    { "À la parole donnée." }, { "Aux foyers que nous avons laissés derrière nous." }, { "À l'espoir, même mince." }, { "Puissions-nous trinquer encore dans dix ans." },
    { "À votre bonne étoile." }, { "Aux heures paisibles, si rares." }, { "À ceux qui veillent pendant que nous buvons." }, { "Je bois à votre bonheur." },
    { "À la sagesse, que ce verre ne nous ôtera pas." }, { "À tous ceux qui n'ont personne pour trinquer." }, { "Que votre nom soit toujours prononcé avec respect." },
} },
battle = {
acts = {
    { "se place aux côtés de {target}", nil, "mounted", "body" }, { "lève son arme et adresse un signe à {target}", "weapon", nil, "hand" }, { "regarde {target} droit dans les yeux", nil, nil, "eyes", weak = true },
    { "salue {target} de son arme", "weapon", nil, "hand" }, { "incline la tête vers {target} avant l'assaut", nil, nil, "head" }, { "se recueille un instant aux côtés de {target}", nil, nil, "body face", mute = true },
    { "serre l'avant-bras de {target}", nil, "mounted", "hand contact", weak = true },
},
manners = {
    { "en rajustant ses gants", "gloves", nil, "hand" }, { "avec un calme absolu", nil, nil, "face" }, { "sans trembler", nil, nil, "face" }, { "en priant à voix basse", "selfpaladin", nil, "voice", mute = true },
},
speech = {
    { "Restons ensemble." }, { "Quoi qu'il advienne, tenez bon." }, { "C'est un honneur de combattre à vos côtés." }, { "Ne cédons pas un pouce de terrain." }, { "Que notre cause nous donne de la force." },
    { "Si je tombe, ne vous arrêtez pas pour moi." }, { "Frappons juste, et frappons ensemble." }, { "Nul ne sera laissé en arrière." }, { "Gardez votre souffle, ce sera long." }, { "Je veille sur vous. Avançons." },
    { "Restez derrière moi, vos sorts feront le reste.", "mage", nil, nil, w = 2 }, { "Nos vies sont entre vos mains.", "healer", nil, nil, w = 2 }, { "Tenons la ligne, vous et moi.", "warrior", nil, nil, w = 2 },
    { "Que vos tirs soient sûrs.", "hunter", nil, nil, w = 2 }, { "Frappez où ils ne regardent pas.", "rogue", nil, nil, w = 2 }, { "La Lumière est avec nous.", "paladin selfpaladin", nil, nil, w = 2 },
    { "Que la nature combatte avec nous.", "druid", nil, nil, w = 2 }, { "Faites ce qu'il faut. J'en répondrai.", "warlock", nil, nil, w = 2 }, { "Restez près de moi, et tout ira bien.", "younger", nil, nil, w = 2 },
    { "Je suivrai votre exemple.", "seasoned", nil, nil, w = 2 }, { "Pour notre bannière !", "guild", nil, nil, w = 2 },
    { "Gardons notre honneur, quoi qu'il en coûte." }, { "Je n'aurais voulu personne d'autre à mes côtés." }, { "Que chacun fasse son devoir." }, { "Point de haine. Seulement de la fermeté." },
    { "Haut les cœurs, le moment est venu." }, { "Ma vie répond de la vôtre." }, { "Avançons d'un même pas." }, { "Que nos peurs restent derrière nous." },
    { "Pour ceux qui ne peuvent se défendre." },
} },
victory = {
acts = {
    { "salue {target} de son arme", "weapon", nil, "hand" }, { "s'incline devant {target}", nil, "mounted", "body", weak = true }, { "s'assure que {target} n'est pas {blessé|blessée}", nil, nil, "eyes" },
    { "abaisse son arme et se tourne vers {target}", "weapon", nil, "hand body", weak = true }, { "félicite {target} d'un signe de tête", nil, nil, "head" }, { "rend hommage au courage de {target}", nil, nil, "voice" },
    { "tend la main à {target}", nil, "mounted", "hand contact", weak = true },
},
manners = {
    { "en reprenant son souffle", nil, "selfundead", "voice" }, { "avec respect", nil, nil, "face" }, { "sans triompher", nil, nil, "face" }, { "en s'essuyant le front", nil, "selfundead", "hand" },
},
speech = {
    { "Bien combattu." }, { "Ce fut un honneur de lutter à vos côtés." }, { "Nous pouvons être fiers." }, { "Votre courage a fait la différence." }, { "Reposez-vous, vous l'avez mérité." },
    { "La victoire est à nous, mais restons sur nos gardes." }, { "Je n'oublierai pas ce combat." }, { "J'ai vu peu de gens se battre ainsi." }, { "Remercions le ciel d'être encore debout." },
    { "Sans vous, je ne serais plus debout.", "healer", nil, nil, w = 2 }, { "Votre maîtrise est admirable.", "mage", nil, nil, w = 2 }, { "Votre bras n'a pas faibli.", "warrior", nil, nil, w = 2 },
    { "Je ne vous ai pas {vu|vue} frapper. Eux non plus.", "rogue", nil, nil, w = 2 }, { "Votre compagnon s'est montré vaillant.", "hunter", nil, nil, w = 2 }, { "La Lumière a guidé nos coups.", "paladin selfpaladin", nil, nil, w = 2 },
    { "Vous avez fait vos preuves.", "younger", nil, nil, w = 2 }, { "J'ai beaucoup appris en vous regardant.", "seasoned", nil, nil, w = 2 }, { "Notre bannière peut être fière.", "guild", nil, nil, w = 2 },
    { "L'épreuve est passée. Respirons.", nil, "selfundead" }, { "Vous avez tenu bon, et je vous admire." }, { "Que cette victoire serve la paix." }, { "Soyons dignes de cette victoire." },
    { "J'ai craint pour vous un instant." }, { "Voilà une journée dont on parlera.", nil, "night" }, { "Sans votre sang-froid, tout était perdu." }, { "Pas de gloire, mais le devoir accompli." },
    { "Rentrons, si vous le voulez bien." },
} },
thanks = {
acts = {
    { "remercie {target} d'une inclinaison de tête", nil, nil, "head" }, { "pose la main sur son cœur devant {target}", nil, nil, "hand", weak = true }, { "serre la main de {target} avec gravité", nil, "mounted", "hand contact face voice", weak = true },
    { "s'incline profondément devant {target}", nil, "mounted", "body", weak = true }, { "s'incline devant {target} en signe de gratitude", nil, "mounted", "body" }, { "remercie {target} avec chaleur", nil, nil, "face" },
    { "remercie courtoisement {target}", nil, nil, "face" },
},
manners = {
    { "sans détourner les yeux", nil, nil, "eyes" }, { "avec une sincérité visible", nil, nil, "face" }, { "en pesant ses mots", nil, nil, "face" },
},
speech = {
    { "Je vous suis redevable." }, { "Je ne l'oublierai pas." }, { "Vous avez toute ma gratitude." }, { "C'est plus que je n'en attendais. Merci." }, { "Votre bonté vous honore." }, { "Soyez mille fois {remercié|remerciée}." },
    { "Si je puis un jour vous le rendre, dites-le-moi." }, { "Merci. Peu de gens en auraient fait autant.", nil, "npc" }, { "Vous avez ma parole et mon amitié.", nil, "npc" }, { "Merci du fond du cœur." },
    { "Que la Lumière vous le rende.", "selfpaladin" }, { "Merci. C'est un honneur, venant de vous.", "seasoned", nil, nil, w = 2 },
    { "Merci. On se sent chez soi, ici.", "innkeeper", nil, nil, w = 4 }, { "Merci. Votre ouvrage vous fait honneur.", "smith", nil, nil, w = 4 }, { "Merci. Vous êtes honnête en affaires.", "merchant", nil, nil, w = 4 },
    { "Merci de votre vigilance.", "guard", nil, nil, w = 4 }, { "Merci de prendre soin de ces bêtes.", "stables", nil, nil, w = 4 }, { "Merci de votre enseignement.", "trainer", nil, nil, w = 4 },
    { "Merci. Votre rigueur me rassure.", "banker", nil, nil, w = 4 }, { "Merci de m'avoir accordé un peu de votre temps.", "fisher", nil, nil, w = 3 },
    { "Je mesure ce que je vous dois." }, { "Votre geste me touche profondément." }, { "Merci. Vous me redonnez foi en ce monde." }, { "Je saurai m'en montrer digne." },
    { "Merci. Puisse la vie vous être aussi généreuse." }, { "Vous avez droit à toute mon estime." }, { "Merci. Les mots me manquent, une fois n'est pas coutume." }, { "Merci. Je parlerai de vous en bien." },
} },
farewell = {
acts = {
    { "prend congé de {target} avec courtoisie", nil, nil, "face" }, { "salue {target} une dernière fois", nil, nil, "head" }, { "s'incline devant {target} avant de partir", nil, "mounted", "body" },
    { "porte la main à son cœur en quittant {target}", nil, nil, "hand" }, { "se retire après un signe de tête à {target}", nil, nil, "head body gone", mute = true }, { "fait ses adieux à {target}", nil, nil, "voice" },
    { "raccompagne {target} jusqu'à la porte", "inn", "mounted npc", "body", w = 2 }, { "salue {target} du haut de sa selle avant de repartir", "mounted", nil, "body", w = 3 },
},
manners = {
    { "avec un léger regret", nil, nil, "face" }, { "en rajustant sa cape", "cloak", nil, "hand" }, { "sans hâte", nil, nil, "face", after = "gone" }, { "avec un sourire discret", nil, nil, "face" },
},
speech = {
    { "Que la route vous soit douce.", nil, "npc" }, { "Nos routes se séparent ici. Portez-vous bien.", nil, "npc" }, { "Au plaisir de vous revoir." }, { "Prenez soin de vous." }, { "Ma porte vous reste ouverte.", nil, "npc" },
    { "Je ne vous retiens pas davantage." }, { "Puissions-nous nous revoir en des jours plus calmes." }, { "Le devoir m'appelle ailleurs." }, { "Que la chance vous accompagne." },
    { "Que votre nuit soit paisible.", "night" }, { "Je vous souhaite une bonne soirée.", "evening" }, { "Que cette journée vous soit favorable.", "morning" }, { "Ne vous attardez pas sur ces terres.", "grim", "npc", nil, w = 3 },
    { "Couvrez-vous, la route est froide.", "cold", "npc", "cold", w = 2 }, { "Que la Lumière vous garde.", "selfpaladin" }, { "Que les étoiles guident vos pas.", "elf", nil, nil, w = 2 }, { "Que nos ancêtres veillent sur vous.", "dwarf selfdwarf", nil, nil, w = 2 },
    { "Portez haut nos couleurs.", "guild", nil, nil, w = 2 }, { "Merci de votre accueil. Je reviendrai.", "innkeeper", nil, nil, w = 4 }, { "Je vous laisse à votre garde.", "guard", nil, nil, w = 4 },
    { "Que votre forge ne s'éteigne jamais.", "smith", nil, nil, w = 4 }, { "Que vos affaires prospèrent.", "merchant", nil, nil, w = 4 }, { "Je mettrai vos leçons à profit.", "trainer", nil, nil, w = 4 },
    { "Vos bêtes ont de la chance de vous avoir.", "stables", nil, nil, w = 4 }, { "Je vous confie mes biens sans crainte.", "banker", nil, nil, w = 4 }, { "Que la pêche vous soit bonne.", "fisher", nil, nil, w = 4 },
    { "Je garderai un bon souvenir de cette rencontre." }, { "Puisse votre chemin être sans embûches.", nil, "npc" }, { "Je vous rends à vos occupations." }, { "Que vos proches se portent bien." },
    { "Je pars le cœur plus léger." }, { "Il me faut hélas vous quitter." }, { "Que la paix demeure sur vous." }, { "À bientôt, si le sort le permet." },
    { "Que rien ne trouble votre repos.", "night" }, { "Gardez courage en toutes choses." }, { "Je reprends la route avec regret.", "outdoors" }, { "Permettez que je me retire." },
    { "Vous serez toujours en bonne place dans mes pensées.", nil, "npc" }, { "Restez {tel|telle} que vous êtes." }, { "Mes vœux vous accompagnent." },
} },
}

---------------------------------------------------------------- Mystérieux
P.mysterious.gestures = {
friend = {
acts = {
    { "esquisse un rare sourire en reconnaissant {target}", nil, nil, "face eyes" }, { "s'approche de {target} sans bruit", nil, "mounted", "body", weak = true }, { "adresse à {target} un regard entendu", nil, nil, "eyes" },
    { "sort de l'ombre pour rejoindre {target}", nil, "mounted day", "body", weak = true }, { "incline la tête vers {target} avec une douceur inhabituelle", nil, nil, "head face" },
    { "effleure le bras de {target}", nil, "mounted", "hand contact", weak = true }, { "ôte sa capuche en voyant {target}", "hood", nil, "hand eyes" }, { "désigne à {target} la place restée libre", "inn", "mounted", "hand", w = 2 },
},
manners = {
    { "avec une chaleur inattendue", nil, nil, "face" }, { "en oubliant presque sa réserve", nil, nil, "face" }, { "et baisse la voix", nil, nil, "voice", voiced = true, quiet = true },
},
speech = {
    { "Je savais que nos chemins se recroiseraient." }, { "Vous êtes en retard. Ou moi en avance." }, { "J'ai suivi vos traces quelque temps." }, { "On vous disait {perdu|perdue}. On se trompait." }, { "J'ai gardé ce que vous savez." },
    { "Vous ne posez pas de questions. J'aime cela." }, { "Personne ne vous a {suivi|suivie} ?" }, { "Avec vous, même le silence est agréable." }, { "J'avais rêvé de cette rencontre." }, { "Il s'est passé des choses, en votre absence." },
    { "Je ne vous ai pas {entendu|entendue} venir. Bravo.", "rogue", nil, nil, w = 2 }, { "Votre magie vous annonce de loin.", "mage", nil, nil, w = 2 }, { "Cette fois, vous avez gardé votre vrai visage.", "druid", nil, nil, w = 2 },
    { "Votre bête se souvient de moi.", "hunter", nil, nil, w = 2 }, { "La nuit vous va bien.", "night" }, { "J'ai demandé la table du fond.", "inn", nil, nil, w = 2 },
    { "J'ai compté les jours. Sans le vouloir." }, { "Vous n'avez pas été suivi{|e}. J'ai regardé." }, { "Les cartes ne mentaient pas." }, { "Il reste peu de gens à qui je tourne le dos." },
    { "J'ai gardé un souvenir de vous. Un seul." }, { "Vous revenez toujours quand la lune change.", "night" }, { "Ne dites pas où vous étiez. Je le sais." }, { "Ma porte n'a pas de serrure, pour vous." },
    { "Entre nous, les noms sont inutiles." },
} },
toast = {
acts = {
    { "lève son verre vers {target}", nil, nil, "hand mug" }, { "fait tourner son verre en observant {target}", nil, nil, "hand mug eyes", weak = true }, { "effleure de son verre celui de {target}", nil, nil, "hand mug" },
    { "boit une gorgée sans quitter {target} des yeux", nil, nil, "hand mug eyes", weak = true }, { "verse un fond de liqueur à {target} et lève son verre", nil, "mounted", "hand mug" }, { "goûte le verre de {target} avant de le lui rendre", "inn", "mounted", "hand mug" },
    { "porte un toast silencieux à {target}", nil, nil, "hand mug voice", mute = true },
},
manners = {
    { "avec un sourire énigmatique", nil, nil, "face" }, { "sans rien laisser paraître", nil, nil, "face" }, { "en restant dans l'ombre", "inn", nil, "body" }, { "avec une lenteur calculée", nil, nil, "face" },
},
speech = {
    { "Aux absents." }, { "À ce que nous ne dirons pas." }, { "Buvez. J'ai vérifié." }, { "Aux secrets bien gardés." }, { "À demain, s'il vient." }, { "Le vin délie les langues. Pas la mienne." }, { "À ceux qui nous cherchent." },
    { "Aux portes qu'on a bien fait de fermer." }, { "Que personne ne se souvienne de ce verre." }, { "À la nuit, qui ne juge pas.", "night", nil, nil, w = 2 }, { "Aux étoiles, qui en ont vu d'autres.", "elf", nil, nil, w = 2 },
    { "À nos mains discrètes.", "rogue", nil, nil, w = 2 }, { "Votre démon boit-il, lui aussi ?", "warlock", nil, nil, w = 2 }, { "À notre bannière, et à ce qu'elle cache.", "guild", nil, nil, w = 2 },
    { "À ce qui dort sous la montagne.", "dwarf", nil, nil, w = 2 }, { "Le feu de ce verre vaut bien un manteau.", "cold", nil, "cold", w = 2 },
    { "À la dernière gorgée, la plus honnête." }, { "À celui qui paiera sans le savoir." }, { "Buvez lentement. On croit que nous n'écoutons pas." }, { "À ce qui s'est passé ici, et qu'on taira." },
    { "Au silence, ce vieil ami." }, { "Aux ombres, qui boivent avec nous." }, { "À la vérité. Une autre fois." }, { "Aux promesses qu'on tient dans le noir." },
    { "À la clef, et à celui qui l'a perdue." }, { "Que ce verre reste entre nous." }, { "Aux visages qu'on ne reverra pas." }, { "À la chance, cette menteuse." },
    { "Ce goût d'amande est normal. Je plaisante." }, { "À vos secrets. Je garde les miens." },
} },
battle = {
acts = {
    { "se fond dans l'ombre près de {target}", nil, "mounted", "body", mute = true }, { "fait signe à {target} de se taire", nil, nil, "hand" }, { "tend l'oreille et retient {target} d'un geste", nil, nil, "hand" },
    { "lève lentement les yeux vers {target}", nil, nil, "eyes", weak = true }, { "échange un regard avec {target} avant l'assaut", nil, nil, "eyes" }, { "trace un signe dans l'air devant {target}", nil, nil, "hand" },
    { "glisse un dernier conseil à l'oreille de {target}", nil, "mounted outofreach", "voice body contact", mute = true }, { "montre à {target} par où passer", nil, nil, "hand" },
},
manners = {
    { "sans un bruit", nil, nil, "voice", mute = true }, { "en suspendant son souffle", nil, "selfundead", "voice", mute = true }, { "avec un calme inquiétant", nil, nil, "face" }, { "en effleurant son arme", "weapon", nil, "hand" },
},
speech = {
    { "Ils sont proches." }, { "Attendez mon signal." }, { "Ils ne savent pas encore que nous sommes là." }, { "J'ai vu comment cela finit. Avancez." }, { "Laissez-les venir." }, { "La peur est déjà dans leur camp." },
    { "Ne regardez pas derrière vous." }, { "Ce qui va se passer était écrit." }, { "Pas un mot. Pas un pas de trop." }, { "Passez à gauche. Moi, ils ne me verront pas.", "rogue", nil, nil, w = 2 }, { "Gardez votre meilleur sort pour la fin.", "mage", nil, nil, w = 2 },
    { "Ne me perdez pas de vue. Si vous pouvez.", "healer", nil, nil, w = 2 }, { "Lâchez votre démon. Juste un peu.", "warlock", nil, nil, w = 2 }, { "Votre bête les a sentis avant nous.", "hunter", nil, nil, w = 2 },
    { "Faites du bruit. Je ferai le reste.", "warrior", nil, nil, w = 2 }, { "Choisissez bien votre visage.", "druid", nil, nil, w = 2 }, { "La nuit est de notre côté.", "night", nil, nil, w = 2 },
    { "Observez. Ceci ne s'apprend pas dans les livres.", "younger", nil, nil, w = 2 }, { "Vous connaissez déjà la fin, n'est-ce pas ?", "seasoned", nil, nil, w = 2 },
    { "Souvenez-vous : nous n'étions pas là." }, { "Ils cherchent la lame. Regardez ma main." }, { "Un seul bruit, et tout commence." }, { "Je connais leur point faible. Eux aussi, bientôt." },
    { "Marchez dans mes pas. Exactement." }, { "Comptez jusqu'à trois. Je serai dans leur dos." }, { "L'instant approche. Il a un goût de fer." }, { "Je prends ceux que vous ne voyez pas." },
    { "S'ils vous parlent, ne répondez pas." },
} },
victory = {
acts = {
    { "range son arme et adresse un long regard à {target}", "weapon", nil, "hand eyes face" }, { "contemple la scène aux côtés de {target}", nil, nil, "eyes body face" }, { "réapparaît derrière {target}", nil, "mounted", "body", weak = true },
    { "fait disparaître toute trace du combat devant {target}", nil, "inn mounted", "hand" }, { "adresse un fin sourire à {target}", nil, nil, "face" }, { "incline la tête vers {target}", nil, nil, "head", weak = true },
    { "époussette sa manche sous le regard de {target}", nil, nil, "hand", mute = true },
},
manners = {
    { "sans un mot", nil, nil, "voice", mute = true }, { "sans paraître [essoufflé|essoufflée]", nil, "selfundead", "voice" }, { "en rajustant sa capuche", "hood", nil, "hand" }, { "comme si de rien n'était", nil, nil, "face" },
},
speech = {
    { "Ne traînons pas. D'autres viendront." }, { "C'était trop facile." }, { "Personne ne doit savoir." }, { "Un nom de moins sur ma liste." }, { "Vous voyez. C'était écrit." }, { "Le silence est revenu. J'aime mieux." },
    { "Vous avez hésité. Cela passera.", nil, "seasoned" }, { "Quelqu'un les a envoyés." }, { "Retenez ce lieu. Nous y reviendrons." }, { "Je n'ai vu que votre ombre. Eux aussi.", "rogue", nil, nil, w = 2 },
    { "Vous n'avez pas tout montré, je crois.", "mage", nil, nil, w = 2 }, { "J'ai senti que vous veilliez sur moi.", "healer", nil, nil, w = 2 }, { "Votre démon a l'air rassasié.", "warlock", nil, nil, w = 2 },
    { "Votre bête n'a pas tout dit.", "hunter", nil, nil, w = 2 }, { "Vous frappez sans haine. C'est plus inquiétant.", "warrior", nil, nil, w = 2 }, { "Vous dormirez mal, cette nuit. C'est normal.", "younger", nil, nil, w = 2 },
    { "Vous avez retenu vos coups. Pourquoi ?", "seasoned", nil, nil, w = 2 }, { "La nuit effacera le reste.", "night", nil, nil, w = 2 },
    { "Il manque quelqu'un à l'appel. Dans leur camp." }, { "Ne touchez à rien. Pas encore." }, { "Ils nous attendaient. Demandez-vous pourquoi." }, { "Voilà un témoin qui ne parlera plus." },
    { "Tout s'est passé comme prévu. C'est inquiétant." }, { "Gardez cela pour vous." }, { "J'avais vu cette fin en rêve." }, { "Partons. Ce lieu a trop d'yeux." },
    { "Le plus dur reste à cacher." },
} },
thanks = {
acts = {
    { "murmure un remerciement à {target}", nil, nil, "voice", mute = true }, { "croise le regard de {target}", nil, nil, "eyes", weak = true }, { "incline la tête devant {target}", nil, nil, "head", weak = true },
    { "remercie {target} d'un signe discret", nil, nil, "hand" }, { "glisse une pièce dans la main de {target}", nil, "mounted", "hand contact", weak = true }, { "pose la main sur sa poitrine en regardant {target}", nil, nil, "hand eyes", weak = true },
    { "remercie {target} d'un simple regard", nil, nil, "eyes", mute = true },
},
manners = {
    { "sans un mot", nil, nil, "voice", mute = true }, { "comme on scelle un pacte", nil, nil, "face" }, { "sans s'expliquer", nil, nil, "voice", mute = true }, { "avec un sourire énigmatique", nil, nil, "face" },
},
speech = {
    { "Un jour, je vous rendrai cela." }, { "Je paie toujours mes dettes." }, { "Je n'oublie ni les torts, ni les services." }, { "Merci. N'en parlez à personne." }, { "Vous avez désormais [un allié|une alliée] dans l'ombre." },
    { "Un service en appelle un autre." }, { "Ce geste pèsera, le moment venu." }, { "Merci. Vous comprendrez plus tard pourquoi." }, { "Merci. C'était plus important que vous ne croyez." },
    { "Merci. À cette table, on entend bien des choses.", "innkeeper", nil, nil, w = 4 }, { "Merci. Ce métal gardera le silence.", "smith", nil, nil, w = 4 }, { "Merci. Et vous ne m'avez rien vendu.", "merchant", nil, nil, w = 4 },
    { "Merci d'avoir regardé ailleurs.", "guard", nil, nil, w = 4 }, { "Merci. Je garderai cela pour moi.", "trainer", nil, nil, w = 4 }, { "Merci. Personne d'autre n'a la clef ?", "banker", nil, nil, w = 4 },
    { "Merci. Les bêtes savent à qui se fier.", "stables", nil, nil, w = 4 }, { "Merci. L'eau n'en dira rien.", "fisher", nil, nil, w = 4 },
    { "Merci. Une ombre veillera sur vous." }, { "Merci. Oubliez-le, je m'en souviendrai pour deux." }, { "Merci. Vous aurez une réponse, le jour où vous poserez la question." }, { "Merci. Rares sont ceux qui ne demandent rien.", nil, "npc" },
    { "Merci. Votre nom vient de changer de liste. C'est la bonne." }, { "Merci. Si l'on vous interroge, vous n'avez rien fait." }, { "Merci. Cela valait plus que de l'or." }, { "Je note. Et je n'écris jamais rien." },
} },
farewell = {
acts = {
    { "s'éloigne de {target} sans bruit", nil, "mounted", "body gone voice", mute = true }, { "rabat sa capuche et salue {target}", "hood", nil, "hand" }, { "recule d'un pas en saluant {target}", nil, "mounted", "body" },
    { "disparaît avant que {target} ait pu dire un mot", nil, "mounted", "body gone face", mute = true }, { "adresse un dernier regard à {target}", nil, nil, "eyes" }, { "s'attarde un instant près de {target} avant de partir", nil, nil, "body", weak = true },
    { "laisse une pièce sur le comptoir de {target}", "counter", "mounted banker", "hand", weak = true, w = 2 }, { "tourne bride après un signe à {target}", "mounted", nil, "body hand gone", mute = true, w = 2 },
    { "prend congé de {target} d'un signe à peine visible", nil, nil, "hand" },
},
manners = {
    { "sans se retourner", nil, nil, "eyes", mute = true, after = "gone" }, { "sans dire où [il|elle] va", nil, nil, "voice", mute = true }, { "comme si de rien n'était", nil, nil, "face" }, { "avec un sourire énigmatique", nil, nil, "face" },
},
speech = {
    { "Nous nous reverrons." }, { "Vous ne m'avez pas [vu|vue]." }, { "On m'attend. Ou on me cherche." }, { "Oubliez cette conversation." }, { "Ne me suivez pas.", nil, "npc" }, { "Le moment venu, vous saurez." },
    { "Je suis déjà [resté|restée] trop longtemps." }, { "Gardez un œil ouvert. L'autre aussi." }, { "Comptez jusqu'à cent avant de sortir.", "inn", "npc", nil, w = 2 }, { "La nuit m'appelle.", "night", nil, nil, w = 2 },
    { "Le jour se lève. Je préfère l'ombre.", "morning" }, { "Marchez vite. Et ne répondez pas aux voix.", "grim", "npc", nil, w = 3 }, { "Les étoiles vous parleront de moi.", "elf", nil, nil, w = 2 },
    { "Gardez ma bourse. Elle était vide.", "rogue", nil, nil, w = 2 }, { "Surveillez ce qui marche derrière vous.", "warlock", nil, nil, w = 2 }, { "Si on me demande, je n'ai pas dormi ici.", "innkeeper", nil, nil, w = 4 },
    { "Je suis [passé|passée] par une autre porte, bien sûr.", "guard", nil, nil, w = 4 }, { "Gardez-moi ce que vous savez.", "merchant", nil, nil, w = 4 }, { "Oubliez la lame, et le client.", "smith", nil, nil, w = 4 },
    { "J'en sais assez, désormais.", "trainer", nil, nil, w = 4 }, { "N'ouvrez ce coffre à personne.", "banker", nil, nil, w = 4 }, { "Tenez-les prêtes. On ne sait jamais.", "stables", nil, nil, w = 4 }, { "Si l'eau se trouble, partez.", "fisher", nil, nil, w = 4 },
    { "Si je ne reviens pas, brûlez tout." }, { "Fermez les yeux. Voilà, je suis parti[|e]." }, { "Le reste vous parviendra autrement." }, { "Nous n'avons jamais parlé." },
    { "Ne m'attendez pas. J'arrive toujours." }, { "On vous donnera de mes nouvelles. Ne les croyez pas." }, { "Prenez l'autre chemin, ce soir.", "evening", "npc" }, { "Je laisse une question derrière moi." },
    { "Quand vous entendrez trois coups, ce sera moi." }, { "Votre secret voyage bien avec moi." }, { "Changez vos habitudes. C'est un conseil.", nil, "npc" }, { "Cherchez-moi où l'on ne cherche pas." },
    { "Le vent tourne. Je le suis." }, { "Gardez ma place. Et surveillez vos arrières.", nil, "npc" },
} },
}

---------------------------------------------------------------- Jovial
P.jovial.gestures = {
friend = {
acts = {
    { "ouvre grand les bras en voyant {target}", nil, nil, "hand eyes" }, { "éclate de rire en apercevant {target}", nil, nil, "voice face eyes", weak = true }, { "accourt vers {target}", nil, "mounted", "body", weak = true },
    { "serre {target} dans ses bras", nil, "mounted outofreach", "hand contact" }, { "entraîne {target} dans un pas de danse", nil, "mounted", "body contact" }, { "applaudit en voyant arriver {target}", nil, nil, "hand" },
    { "garde une place à {target} sur le banc", "inn", "mounted", "body", w = 2 }, { "rayonne en voyant {target}", nil, nil, "face eyes" },
},
manners = {
    { "en riant aux éclats", nil, nil, "voice face" }, { "sans pouvoir cacher sa joie", nil, nil, "face" }, { "en trépignant", nil, "mounted selftauren", "body" }, { "avec un large sourire", nil, nil, "face" },
},
speech = {
    { "Vous voilà ! La journée est sauvée !", nil, "night evening" }, { "Alors, quelles nouvelles de la route ?" }, { "J'ai mille choses à vous dire !" }, { "Vous n'avez pas changé d'un poil !" }, { "Enfin ! J'allais lancer des recherches !" },
    { "Vous m'avez rapporté quelque chose ?" }, { "Ça se fête !" }, { "Dites-moi tout, et n'oubliez aucun détail !" }, { "Sans vous, mes plaisanteries tombent à plat !" }, { "Quelle joie de vous revoir !" },
    { "Je vous ai gardé la meilleure place !", "inn", nil, nil, w = 2 }, { "Et comment va la bête ?", "hunter", nil, nil, w = 2 }, { "Je surveille ma bourse, et je vous embrasse !", "rogue", nil, nil, w = 2 },
    { "Attendez, je plie les genoux, qu'on s'embrasse !", "short", "selfshort", nil, w = 2 }, { "Baissez-vous, que je vous embrasse !", "tall selfshort", nil, nil, w = 2 }, { "{Mon nain préféré|Ma naine préférée} !", "dwarf", nil, nil, w = 2 },
    { "Vous voyez, on ne m'a pas encore changé[|e] en grenouille !", "mage", nil, nil, w = 2 },
    { "Je le savais, mon petit doigt me l'avait dit !" }, { "Vite, une chaise et des nouvelles fraîches !", "inn", "mounted" }, { "Vous êtes le meilleur moment de ma journée !" }, { "J'ai gardé toutes mes blagues pour vous !" },
    { "On reprend là où on en était ?" }, { "Ah, voilà enfin quelqu'un qui rit à mes histoires !" }, { "Mon cœur a fait un bond, et moi aussi !", nil, "selfundead selftauren" }, { "C'est vous, c'est bien vous !" },
    { "La fine équipe est de retour !" },
} },
toast = {
acts = {
    { "trinque joyeusement avec {target}", nil, nil, "hand mug face" }, { "lève bien haut son verre à la santé de {target}", nil, nil, "hand mug" }, { "offre une tournée à {target}", "inn", nil, "hand mug", w = 2 },
    { "lève son verre et entonne une chanson pour {target}", nil, nil, "voice hand mug", mute = true }, { "remplit le verre de {target} et trinque", nil, "mounted", "hand mug" }, { "grimpe sur un tabouret pour porter un toast à {target}", "inn", "mounted selftauren", "body mug", w = 2 },
    { "tend sa gourde à {target}", nil, "inn", "hand mug" }, { "fait tinter son verre contre celui de {target}", nil, "mounted", "hand mug" },
},
manners = {
    { "en renversant la moitié", nil, nil, "body", after = "hand" }, { "en riant", nil, nil, "voice face" }, { "avec un clin d'œil", nil, nil, "eyes" }, { "avec un large sourire", nil, nil, "face" }, { "en chantant faux", nil, nil, "voice", mute = true },
},
speech = {
    { "À la vôtre, et à la prochaine tournée !" }, { "C'est moi qui régale !" }, { "À nos amours et à nos dettes !" }, { "Buvons, le reste attendra !" }, { "À vous, à moi, et à celui qui paie !" }, { "Le dernier à finir chante !" },
    { "Cette chope n'allait pas se vider toute seule !" }, { "Aux amis, même ceux qu'on ne connaît pas encore !" }, { "Santé ! Et surtout, bonne humeur !", nil, "undead selfundead" }, { "J'essaie de suivre un nain, souhaitez-moi bonne chance !", "dwarf", "selfdwarf", nil, w = 2 },
    { "Montrons-leur comment on boit, chez nous !", "dwarf selfdwarf", nil, nil, w = 3 }, { "Ça vous changera de la rosée !", "elf", "selfelf", nil, w = 2 }, { "Un grand verre pour un grand cœur !", "short", "selfshort", nil, w = 2 },
    { "Vous pourriez la rafraîchir d'un geste, non ?", "mage", nil, nil, w = 2 }, { "Vous la bénissez, ou on boit tout de suite ?", "priest", nil, nil, w = 2 }, { "Et pour l'ours, une deuxième chope ?", "druid", nil, nil, w = 2 },
    { "Trop tôt ? La soif, elle, est déjà levée !", "morning" }, { "Rien de tel pour se réchauffer le nez !", "cold", nil, "cold", w = 2 }, { "Enfin quelque chose de frais !", "hot", nil, "hot", w = 2 }, { "À nous, et à nos belles couleurs !", "guild", nil, nil, w = 2 },
    { "À vos beaux yeux, et à la patience du tavernier !", "inn" }, { "À tout ce qui se mange et se boit !" }, { "À la bonne compagnie, donc à nous !" }, { "Je bois à tout, commencez la liste !" },
    { "À demain matin, qu'on regrettera !" }, { "À ma tante, qui m'a tout appris !" }, { "Au rire, le seul trésor qu'on garde !" }, { "À vos amours, et aux miennes perdues !" },
    { "Trinquons, avant que je me mette à chanter !" }, { "Aux verres pleins et aux soucis vides !" }, { "À celui qui trouvera le chemin du lit !", "inn" }, { "Aux jours de fête, et aux autres aussi !" },
    { "Encore une, pour l'équilibre !" }, { "À la vôtre, et tant pis pour ma chemise !" },
} },
battle = {
acts = {
    { "adresse un clin d'œil à {target} avant l'assaut", nil, nil, "eyes" }, { "fait tournoyer son arme à côté de {target}", "weapon", nil, "hand" }, { "sifflote en regardant {target}", nil, nil, "voice face", mute = true },
    { "sautille sur place à côté de {target}", nil, "mounted selftauren", "body", weak = true }, { "tape dans la main de {target}", nil, "mounted", "hand contact" }, { "s'échauffe les bras à côté de {target}", nil, nil, "body hand" },
    { "salue l'ennemi de loin et se tourne vers {target}", nil, nil, "body hand" },
},
manners = {
    { "en sifflotant", nil, nil, "voice", mute = true }, { "avec un sourire confiant", nil, nil, "face" }, { "sans la moindre inquiétude", nil, nil, "face" }, { "en étouffant un rire", nil, nil, "voice face" },
},
speech = {
    { "Le premier qui tombe paie la tournée !" }, { "Allons, ça va nous dégourdir les jambes !" }, { "Si on gagne, j'en fais une chanson !" }, { "On compte les coups ? Je commence !" }, { "Tout sauf le visage ! J'y tiens !" },
    { "À trois ! Un, deux… bon, j'y vais !" }, { "Ils ne savent pas à qui ils ont affaire. Moi non plus !" }, { "Restez près de moi, je porte chance !" }, { "On y va, et on rentre à temps pour manger !" }, { "Visez-les, eux. Pas moi !", "mage", nil, nil, w = 2 },
    { "Vous avez de quoi me recoudre, j'espère !", "healer", nil, nil, w = 2 }, { "Après vous, j'insiste !", "warrior", nil, nil, w = 2 }, { "Votre bête d'abord, elle a l'air plus courageuse que moi !", "hunter", nil, nil, w = 2 },
    { "Laissez-m'en un peu !", "rogue", nil, nil, w = 2 }, { "Votre démon sait que je suis de son côté, hein ?", "warlock", nil, nil, w = 2 }, { "Faites l'ours, j'adore l'ours !", "druid", nil, nil, w = 2 },
    { "Faites comme moi ! Enfin, en mieux !", "younger", nil, nil, w = 2 }, { "Je me mets derrière vous, pour mieux admirer !", "seasoned", nil, nil, w = 2 }, { "Faufilez-vous, ils ne verront rien !", "short", "selfshort", nil, w = 2 },
    { "Chantez, ça les perturbe !" }, { "J'ai pris mon caillou porte-bonheur !" }, { "On leur demande gentiment d'abord ?" }, { "Celui qui rate son entrée fait la vaisselle !" },
    { "Je tremble, mais c'est d'impatience !" }, { "Je passe devant ! Enfin, juste derrière !" }, { "Que le spectacle commence !" }, { "Et n'oubliez pas de vous amuser !" },
    { "On tape ensemble, on mange ensemble !" },
} },
victory = {
acts = {
    { "lève le poing en riant vers {target}", nil, nil, "hand voice face" }, { "applaudit {target} à tout rompre", nil, nil, "hand" }, { "saute de joie devant {target}", nil, "mounted selftauren", "body" }, { "improvise une petite danse autour de {target}", nil, "mounted", "body" },
    { "tape dans les mains de {target}", nil, "mounted", "hand contact" }, { "salue l'exploit de {target} d'une grande révérence", nil, "mounted", "body" }, { "félicite {target} avec entrain", nil, nil, "face" },
},
manners = {
    { "en s'époussetant", nil, nil, "hand" }, { "en riant", nil, nil, "voice face" }, { "avec un grand sourire", nil, nil, "face" }, { "en cherchant son souffle", nil, "selfundead", "voice" },
},
speech = {
    { "Encore une victoire !" }, { "Et pas une égratignure ! Ou presque." }, { "Voilà qui mérite une chanson !" }, { "Quelle bagarre ! J'en tremble encore !" }, { "On fait une belle équipe !" }, { "J'ai fermé les yeux à la fin. On a gagné ?" },
    { "Je le raconterai mieux que ça ne s'est passé !" }, { "Quelqu'un a vu ma dignité ? Elle est tombée par là !" }, { "On recommence ? Non ? Tant mieux !" }, { "Quel feu d'artifice !", "mage", nil, nil, w = 2 },
    { "Toujours en un morceau, et c'est grâce à vous !", "healer", nil, nil, w = 2 }, { "Rappelez-moi de ne jamais vous fâcher !", "warrior", nil, nil, w = 2 }, { "Une caresse pour la bête, elle l'a bien méritée !", "hunter", nil, nil, w = 2 },
    { "Vous étiez là ? Je ne vous avais pas {vu|vue} !", "rogue", nil, nil, w = 2 }, { "Même votre démon a souri, je crois !", "warlock", nil, nil, w = 2 }, { "Les griffes, c'est quand même pratique !", "druid", nil, nil, w = 2 },
    { "Vous apprenez plus vite que moi !", "younger", nil, nil, w = 2 }, { "Vous ne m'avez rien laissé !", "seasoned", nil, nil, w = 2 }, { "Nos couleurs sont encore plus belles, d'un coup !", "guild", nil, nil, w = 2 },
    { "Ah, on a fière allure, après ça !" }, { "J'ai mal aux côtes à force de rire !" }, { "Mes genoux applaudissent encore !" }, { "C'était moins une ! J'adore quand c'est moins une !" },
    { "On devrait faire payer l'entrée !" }, { "Bravo nous ! Surtout vous !" }, { "Mon caillou porte-bonheur a encore frappé !" }, { "Je propose un gâteau ! Un gros !" },
    { "Vite, un barde, avant que j'oublie les détails !" },
} },
thanks = {
acts = {
    { "remercie chaleureusement {target}", nil, nil, "face" }, { "secoue la main de {target} avec enthousiasme", nil, "mounted", "hand contact face", weak = true }, { "fait une révérence à {target}", nil, "mounted", "body", weak = true },
    { "adresse à {target} un sourire jusqu'aux oreilles", nil, nil, "face", weak = true }, { "remercie {target} dix fois de suite", nil, nil, "voice", mute = true }, { "serre {target} contre son cœur", "companion", "npc mounted outofreach", "hand contact", weak = true },
    { "remercie {target} d'un grand geste", nil, nil, "hand" },
},
manners = {
    { "en rougissant un peu", nil, "selfundead", "face" }, { "en sautillant", nil, "mounted inn selftauren", "body" }, { "avec un large sourire", nil, nil, "face" }, { "en cherchant quoi offrir en retour", nil, "npc", "eyes" },
},
speech = {
    { "Mille mercis !" }, { "Vous êtes une perle !" }, { "Je vous revaudrai ça, en mieux !" }, { "Vous venez d'illuminer ma journée !", nil, "night" }, { "Merci, merci, et encore merci !" }, { "Si j'écris mes mémoires, vous y serez !" },
    { "Vous êtes trop aimable ! Surtout, ne changez rien !" }, { "Je ne sais plus quoi dire. Et c'est rare !" }, { "Merci ! Je vous chanterai quelque chose, un jour !" }, { "Merci ! Je ne repars plus d'ici !", "innkeeper", nil, nil, w = 4 },
    { "Merci ! Ça brille presque autant que moi !", "smith", nil, nil, w = 4 }, { "Merci ! Ma bourse est vide, mais mon cœur est plein !", "merchant", nil, nil, w = 4 }, { "Merci ! Je dormirai sur mes deux oreilles !", "guard", nil, nil, w = 4 },
    { "Merci ! Et une caresse à toutes vos bêtes !", "stables", nil, nil, w = 4 }, { "Merci ! J'ai presque tout compris !", "trainer", nil, nil, w = 4 }, { "Merci ! Dites bonjour à mes pièces !", "banker", nil, nil, w = 4 },
    { "Merci ! Le prochain poisson portera votre nom !", "fisher", nil, nil, w = 4 }, { "Merci ! Quel accueil, comme toujours !", "npc liked", nil, nil, w = 2 },
    { "Vous méritez une statue ! Une petite, pour commencer !" }, { "Merci ! Je vous embrasserais, si j'étais mieux coiffé[|e] !" }, { "Merci ! Vous avez un cœur en or !" }, { "Oh, il ne fallait pas ! Mais merci quand même !" },
    { "Merci ! C'est ma fête, ou quoi ?" }, { "Merci ! Je vais le raconter à tout le monde !" }, { "Merci ! Vous êtes un rayon de soleil !", nil, "night" }, { "Merci ! Je vous dois une chanson et un bon repas !" },
} },
farewell = {
acts = {
    { "agite la main pour dire au revoir à {target}", nil, nil, "hand" }, { "envoie un baiser à {target} en partant", nil, "npc", "hand" }, { "serre {target} dans ses bras avant de partir", nil, "mounted npc outofreach", "hand contact" },
    { "s'en va à reculons en saluant {target}", nil, "mounted", "body" }, { "prend congé de {target} d'une pirouette", nil, "mounted selftauren", "body" }, { "fait ses adieux à {target} avec de grands gestes", nil, nil, "hand" },
    { "s'éloigne de {target} en chantonnant", nil, nil, "body voice gone", mute = true }, { "fait cabrer sa monture pour saluer {target}", "mounted", nil, "body", w = 3 },
},
manners = {
    { "en manquant de trébucher", nil, "mounted", "body" }, { "sans cesser de sourire", nil, nil, "face" }, { "en riant", nil, nil, "voice face" }, { "sans regarder où [il|elle] va", nil, nil, "eyes", after = "gone", mute = true },
},
speech = {
    { "Bonne route, et que la chance vous sourie !", nil, "npc" }, { "Tâchez de rester en un seul morceau !", nil, "npc" }, { "On se revoit vite, j'y compte !" }, { "Je file, on m'attend à table !" }, { "À bientôt ! Vous me manquez déjà !" },
    { "Mangez bien, dormez bien, et riez beaucoup !" }, { "Pensez à moi, mais pas trop fort !" }, { "Je me sauve avant de pleurer !" }, { "Si on vous demande, c'était une belle rencontre !", nil, "known npc" }, { "Faites de beaux rêves !", "night", "guard" },
    { "Bonne soirée, et gardez-moi une part de dessert !", "evening" }, { "Passez une merveilleuse journée !", "morning" }, { "Rentrez vite au chaud !", "cold", "npc", "cold", w = 2 }, { "Je file, cet endroit me donne la chair de poule !", "grim", nil, nil, w = 3 },
    { "Et ne mettez le feu à rien !", "mage", nil, nil, w = 2 }, { "Tiens, j'ai encore ma bourse ! Vous baissez !", "rogue", nil, nil, w = 2 }, { "Une caresse à votre bête !", "hunter", nil, nil, w = 2 }, { "Ne videz pas tous les tonneaux sans moi !", "innkeeper", nil, nil, w = 4 },
    { "Bon courage ! L'uniforme vous va à ravir !", "guard", nil, nil, w = 4 }, { "Ne tapez pas trop fort sans moi !", "smith", nil, nil, w = 4 }, { "Je reviendrai avec de l'or, promis !", "merchant", nil, nil, w = 4 }, { "Je pars m'entraîner ! Demain, peut-être !", "trainer", nil, nil, w = 4 },
    { "Tenez compagnie à mes pièces !", "banker", nil, nil, w = 4 }, { "Donnez-leur une friandise de ma part !", "stables", nil, nil, w = 4 }, { "Laissez quelques poissons pour les autres !", "fisher", nil, nil, w = 4 },
    { "Gardez-moi une place dans vos bons souvenirs !" }, { "Je m'en vais, retenez vos larmes !" }, { "À la prochaine, et pas de bêtises sans moi !" }, { "C'était un plaisir, pour vous surtout !" },
    { "Je pars devant, suivez si vous pouvez !" }, { "Que vos poches soient pleines et vos soucis légers !" }, { "Riez souvent, ça tient chaud !" }, { "Gardez la forme, et à très bientôt !", nil, "npc" },
    { "Allez, j'y vais ! J'y vais vraiment ! Au revoir !" }, { "On remet ça très vite, c'est un ordre !" }, { "Embrassez tout le monde de ma part !" }, { "Bon vent, bonne mer et bonne soupe !" },
    { "Si vous vous ennuyez, pensez à ma tête !" }, { "Je reviendrai, c'est une menace !" },
} },
}

local _, FRP = ...

-- Pieces that suit the moment, French: the weather, the gear worn, a fight just over, a return from the dead. Same
-- format as Pieces.lua; each is added to the lists of the gestures it goes with. "greet" also stands for the
-- introduction and for the NPCs, whose pieces are the same.
-- An act or a manner that names a piece of gear needs its flag: the addon knows what is worn, not what is shown.

local P = FRP.PIECES.fr
local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- Rustre
add("rustre", MEET, "acts", {
    { "s'ébroue comme un chien mouillé devant {cible}", "pluie", "monte", "corps", weak = true, w = 3 },
    { "salue {cible} sous la pluie", "pluie", nil, "main", w = 3 },
    { "balaie la neige de ses épaules et salue {cible}", "neige", nil, "main", w = 3 },
    { "tape des pieds dans la neige devant {cible}", "neige", "monte", "corps", weak = true, w = 3 },
    { "crache un peu de sable avant de saluer {cible}", "sable", nil, "voix", w = 3 },
    { "salue {cible} les yeux plissés contre le sable", "sable", nil, "yeux main", w = 3 },
    { "essuie sa lame sur sa cuisse et se tourne vers {cible}", "epee aprescombat", "monte", "main corps", weak = true, w = 3 },
    { "pose sa masse au sol et salue {cible}", "masse", "monte", "main" }, { "cale sa hache sur l'épaule et regarde {cible}", "hache", nil, "main yeux", weak = true },
    { "s'appuie sur son bâton et regarde {cible}", "baton", "monte", "main yeux", weak = true }, { "cogne du poing sur son bouclier en voyant {cible}", "bouclier", nil, "main yeux" },
    { "salue {cible} d'un doigt sur le casque", "casque", nil, "main" },
})
add("rustre", LEAVE, "acts", {
    { "essore sa barbe devant {cible}", "pluie barbe", nil, "main", weak = true, w = 3 },
    { "souffle un bon coup et se tourne vers {cible}", "aprescombat", "moimort monte", "corps voix", weak = true, w = 2 },
})
add("rustre", "battle", "acts", {
    { "soupèse sa masse et regarde {cible}", "masse", nil, "main yeux", weak = true }, { "crache sur le fil de sa hache et fait signe à {cible}", "hache", nil, "main voix" },
    { "tire sa lame et se place devant {cible}", "epee", "monte", "main corps" }, { "cogne sur son bouclier et fait signe à {cible}", "bouclier", nil, "main" },
})
add("rustre", ALL, "manners", {
    { "en dégoulinant de partout", "pluie", nil, "corps", w = 3 }, { "sans se soucier de la pluie", "pluie", nil, "mine", w = 3 },
    { "en soufflant dans ses mains", "neige", "moimort", "main voix", w = 3 }, { "en chassant la neige de sa barbe", "neige barbe", nil, "main", w = 3 },
    { "en se frottant les yeux", "sable", nil, "main yeux", w = 3 }, { "en recrachant du sable", "sable", nil, "voix", w = 3 },
    { "en essuyant la sueur de son front", "aprescombat", "moimort pluie casque", "main", w = 2 }, { "en se tâtant les côtes", "revenant", nil, "main", w = 2 },
})
add("rustre", MEET, "speech", {
    { "Sale temps, hein ?", "pluie", nil, nil, w = 3 }, { "Je suis trempé[|e] jusqu'aux os.", "pluie", nil, nil, w = 3 }, { "Y a que les canards de contents.", "pluie", nil, nil, w = 3 },
    { "Ma barbe a doublé de poids.", "pluie barbe", nil, nil, w = 3 }, { "Tout ça va rouiller, tu vas voir.", "pluie metal", nil, nil, w = 3 },
    { "J'ai les orteils gelés.", "neige", "moimort moitauren", nil, w = 3 }, { "Un temps à rester au comptoir.", "neige", nil, nil, w = 3 }, { "Ça me rappelle la maison.", "neige moinain", nil, nil, w = 3 },
    { "J'en ai jusque dans les dents, de ce sable.", "sable", nil, nil, w = 3 }, { "Ce sable, ça rentre partout.", "sable", nil, nil, w = 3 },
    { "Excuse l'odeur, je sors d'une bagarre.", "aprescombat", nil, nil, w = 2 }, { "Ça vient de cogner sec, par ici.", "aprescombat", nil, nil, w = 2 },
    { "La mort a pas voulu de moi.", "revenant", "moimort", nil, w = 2 }, { "Je reviens de loin. De très loin.", "revenant", nil, nil, w = 2 },
    { "J'ai vu l'autre côté. C'est mal éclairé.", "revenant", "moimort", nil, w = 2 }, { "Encore une mort. On s'y fait.", "revenant moimort", nil, nil, w = 3 },
})
add("rustre", "toast", "speech", {
    { "Au moins, cette pluie-là se boit.", "pluie", nil, nil, w = 3 }, { "Ça va nous dégeler le gosier.", "neige", nil, nil, w = 3 }, { "Contre le sable, y a que ça.", "sable", nil, nil, w = 3 },
    { "Après la castagne, ça descend tout seul.", "aprescombat", nil, nil, w = 2 }, { "À ma santé. J'en ai eu besoin.", "revenant", "moimort", nil, w = 2 },
})
add("rustre", "battle", "speech", {
    { "Fais gaffe, ça glisse.", "pluie", nil, nil, w = 3 }, { "Au moins, ça va nous réchauffer.", "neige", nil, nil, w = 3 }, { "Cogne au bruit, on y voit rien.", "sable", nil, nil, w = 3 },
    { "Ma masse s'ennuie.", "masse" }, { "Ma hache a soif.", "hache" }, { "Ma lame est prête. Moi aussi.", "epee" }, { "Mets-toi derrière mon bouclier.", "bouclier", "guerrier" },
    { "Cette fois, j'évite de mourir.", "revenant", nil, nil, w = 2 },
})
add("rustre", "victory", "speech", {
    { "La pluie fera le ménage.", "pluie", nil, nil, w = 3 }, { "Bon. J'ai presque chaud, maintenant.", "neige", "moimort", nil, w = 3 }, { "J'ai mangé plus de sable que de coups.", "sable", nil, nil, w = 3 },
    { "Ma masse a bien travaillé.", "masse" }, { "Ma hache a bien mordu.", "hache" }, { "Mon bouclier a connu pire.", "bouclier" },
})
add("rustre", "thanks", "speech", {
    { "Merci. Et par ce temps, en plus.", "pluie", nil, nil, w = 3 }, { "Merci. J'avais déjà un pied dans la tombe.", "revenant", "moimort pnj", nil, w = 2 },
})
add("rustre", "farewell", "speech", {
    { "Mets-toi à l'abri, ça tombe.", "pluie", nil, nil, w = 3 }, { "Rentre, avant de rouiller sur place.", "pluie maille", "pnj", nil, w = 3 }, { "Couvre-toi, ça tombe dru.", "neige", nil, nil, w = 3 },
    { "Garde les yeux plissés, avec ce sable.", "sable", "aubergiste", nil, w = 3 }, { "J'ai assez cogné pour aujourd'hui.", "aprescombat", nil, nil, w = 2 },
    { "Tâche de pas mourir. C'est long, le retour.", "revenant", "pnj mort", nil, w = 2 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "secoue la pluie de sa cape et salue {cible}", "pluie cape", nil, "main", w = 3 }, { "salue {cible} malgré la pluie", "pluie", nil, "tete", w = 3 },
    { "époussette la neige de sa cape et salue {cible}", "neige cape", nil, "main", w = 3 }, { "s'incline devant {cible} dans la neige", "neige", "monte", "corps", w = 3 },
    { "abaisse la main qui protégeait ses yeux et salue {cible}", "sable", nil, "main mine", w = 3 },
    { "remet sa lame au fourreau et salue {cible}", "epee aprescombat", nil, "main", w = 3 }, { "abaisse sa masse et salue {cible}", "masse aprescombat", nil, "main", w = 3 },
    { "ôte son casque pour saluer {cible}", "casque", nil, "main", w = 2 }, { "porte son bouclier à sa poitrine et salue {cible}", "bouclier", nil, "main" },
})
add("noble", MEET, "acts", {
    { "abrite {cible} de la pluie sous un pan de sa cape", "pluie cape", "monte pnj moipetit present", "main contact", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "couvre {cible} de son bouclier", "bouclier", "monte trophaut", "main corps", w = 2 }, { "tire sa lame et salue {cible}", "epee", nil, "main" }, { "lève sa masse et adresse un signe à {cible}", "masse", nil, "main" },
})
add("noble", ALL, "manners", {
    { "en rabattant sa cape contre la pluie", "pluie cape", nil, "main", w = 3 }, { "sans se plaindre de la pluie", "pluie", nil, "mine", w = 3 },
    { "en resserrant sa cape", "neige cape", nil, "main", w = 3 }, { "en se protégeant les yeux du sable", "sable", nil, "main yeux", w = 3 },
    { "en redressant son casque", "casque", nil, "main" }, { "avec la gravité de ceux qui reviennent de loin", "revenant", nil, "mine", w = 2 },
})
add("noble", LEAVE, "manners", {
    { "en reprenant contenance", "aprescombat", nil, "mine", w = 2 }, { "en reposant son bouclier", "bouclier aprescombat", "monte", "main", w = 2 },
})
add("noble", MEET, "speech", {
    { "Quel triste temps pour une rencontre.", "pluie", nil, nil, w = 3 }, { "Vous devriez vous abriter.", "pluie", nil, nil, w = 3 }, { "Cette pluie n'entame pas mon plaisir de vous voir.", "pluie", nil, nil, w = 3 },
    { "La neige rend toute chose paisible.", "neige", nil, nil, w = 3 }, { "Voilà un froid à partager un bon feu.", "neige", nil, nil, w = 3 }, { "Ce sable ne respecte personne.", "sable", nil, nil, w = 3 },
    { "Pardonnez ma tenue, je sors d'un combat.", "aprescombat", nil, nil, w = 2 }, { "La mort m'a rendu[|e] aux vivants. J'en mesure le prix.", "revenant", "moimort", nil, w = 2 },
    { "Je reviens de loin, et votre visage me fait du bien.", "revenant", nil, nil, w = 2 }, { "La Lumière n'en avait pas fini avec moi.", "revenant moipaladin", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "Que ce verre nous fasse oublier la pluie.", "pluie", nil, nil, w = 3 }, { "Que ce verre nous tienne lieu de feu.", "neige", nil, nil, w = 3 },
    { "À ceux qui se sont battus aujourd'hui.", "aprescombat", nil, nil, w = 2 }, { "À la vie, que l'on m'a rendue.", "revenant", "moimort", nil, w = 2 },
})
add("noble", "battle", "speech", {
    { "La pluie ne nous arrêtera pas.", "pluie", nil, nil, w = 3 }, { "Que ce froid nous garde la tête claire.", "neige", nil, nil, w = 3 }, { "Restons proches, le sable nous séparerait.", "sable", nil, nil, w = 3 },
    { "Mon bouclier vous couvrira.", "bouclier", nil, nil, w = 2 }, { "Ma lame est à votre service.", "epee" }, { "Que ma masse frappe juste.", "masse" }, { "J'ai vu la mort de près. Je ne la crains plus.", "revenant", "moimort", nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "Que la pluie lave ce qui doit l'être.", "pluie", nil, nil, w = 3 }, { "La neige recouvrira bientôt tout cela.", "neige", nil, nil, w = 3 }, { "Le sable aura vite effacé nos traces.", "sable", nil, nil, w = 3 },
    { "Mon bouclier a tenu, et nous aussi.", "bouclier" },
})
add("noble", "thanks", "speech", {
    { "Merci. Et par un temps pareil.", "pluie", nil, nil, w = 3 }, { "Merci. On voit les choses autrement, quand on revient de loin.", "revenant", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "Puisse la pluie cesser bientôt.", "pluie", nil, nil, w = 3 }, { "Que la neige vous épargne.", "neige", nil, nil, w = 3 }, { "Couvrez votre visage, ce sable est sans pitié.", "sable", nil, nil, w = 3 },
    { "Chérissez chaque jour. Je sais ce qu'il vaut.", "revenant", "mort", nil, w = 2 },
})

---------------------------------------------------------------- Mystérieux
add("mysterious", MEET, "acts", {
    { "surgit de la pluie devant {cible}", "pluie", nil, "corps", weak = true, w = 3 }, { "laisse la pluie couler sur son visage en observant {cible}", "pluie", "coiffe", "mine yeux", weak = true, w = 3 },
    { "s'arrête dans la neige à quelques pas de {cible}", "neige", nil, "corps", weak = true, w = 3 }, { "laisse un flocon fondre dans sa paume et regarde {cible}", "neige", "moimort gants", "main yeux", weak = true, w = 3 },
    { "sort du nuage de sable devant {cible}", "sable", nil, "corps", weak = true, w = 3 }, { "essuie lentement sa lame sous le regard de {cible}", "epee aprescombat", nil, "main", weak = true, w = 3 },
    { "fait tourner sa dague entre ses doigts en observant {cible}", "dague", nil, "main yeux", weak = true, w = 2 }, { "incline son bâton vers {cible}", "baton", nil, "main", w = 2 },
    { "salue {cible} sans ôter sa capuche", "capuche", nil, "tete" },
})
add("mysterious", "battle", "acts", {
    { "tire sa lame sans un bruit et regarde {cible}", "epee", nil, "main yeux", weak = true }, { "montre sa dague à {cible} et sourit", "dague", nil, "main mine", w = 2 },
    { "trace un cercle de la pointe de son bâton devant {cible}", "baton", "monte", "main", weak = true, w = 2 },
})
add("mysterious", ALL, "manners", {
    { "comme si la pluie n'existait pas", "pluie", nil, "mine", w = 3 }, { "sans frissonner", "neige", nil, "corps", w = 3 }, { "en laissant la neige blanchir ses épaules", "neige", nil, "corps", w = 3 },
    { "sans craindre le sable", "sable", nil, "mine", w = 3 }, { "en jouant avec sa dague", "dague", nil, "main" }, { "en passant un doigt sur sa lame", "epee", nil, "main" },
    { "d'un air encore lointain", "revenant", nil, "mine", w = 2 },
})
add("mysterious", "farewell", "manners", { { "sans un regard en arrière", "aprescombat", nil, "yeux", w = 2 } })
add("mysterious", MEET, "speech", {
    { "La pluie efface les traces. C'est commode.", "pluie", nil, nil, w = 3 }, { "Écoutez la pluie. Elle en sait long.", "pluie", nil, nil, w = 3 },
    { "La neige garde les empreintes. Prenez garde.", "neige", nil, nil, w = 3 }, { "Tout se tait, sous la neige.", "neige", nil, nil, w = 3 }, { "Ce sable cherche quelqu'un.", "sable", nil, nil, w = 3 },
    { "Il ne s'est rien passé ici. Retenez-le bien.", "aprescombat", nil, nil, w = 2 }, { "De l'autre côté, on m'a parlé de vous.", "revenant", nil, nil, w = 2 },
    { "Je reviens d'un endroit où l'on ne parle pas.", "revenant", nil, nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "À la pluie, qui brouille les pistes.", "pluie", nil, nil, w = 3 }, { "À ce que la neige recouvre.", "neige", nil, nil, w = 3 }, { "Aux morts. Ils vous saluent.", "revenant", nil, nil, w = 2 },
})
add("mysterious", "battle", "speech", {
    { "Sous cette pluie, ils ne nous entendront pas.", "pluie", nil, nil, w = 3 }, { "Le rouge se voit de loin, sur la neige.", "neige", nil, nil, w = 3 }, { "Le sable les aveugle. Pas nous.", "sable", nil, nil, w = 3 },
    { "Ma dague connaît déjà le chemin.", "dague", nil, nil, w = 2 }, { "Ma lame a horreur d'attendre.", "epee" }, { "Je reviens de là-bas. Je peux leur montrer la route.", "revenant", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "La pluie emportera leurs noms.", "pluie", nil, nil, w = 3 }, { "La neige gardera leur secret.", "neige", nil, nil, w = 3 }, { "Le sable n'en dira rien.", "sable", nil, nil, w = 3 },
    { "Cette fois, ce sont eux qui restent là-bas.", "revenant", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", { { "Merci. Les morts n'ont pas eu cette délicatesse.", "revenant", "moimort", nil, w = 2 } })
add("mysterious", "farewell", "speech", {
    { "La pluie couvrira mon départ.", "pluie", nil, nil, w = 3 }, { "Ne suivez pas mes traces dans la neige.", "neige", nil, nil, w = 3 }, { "Demain, le sable aura tout oublié.", "sable", nil, nil, w = 3 },
    { "Si je disparais encore, ne me pleurez pas.", "revenant", "pnj", nil, w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "tire la langue pour goûter la pluie et salue {cible}", "pluie", nil, "main voix", w = 2 }, { "saute à pieds joints dans une flaque devant {cible}", "pluie", "monte", "corps main", weak = true, w = 2 },
    { "lance une boule de neige aux pieds de {cible}", "neige", "monte pnj", "main", weak = true, w = 3 }, { "dessine un sourire dans la neige devant {cible}", "neige", "monte", "main", weak = true, w = 3 },
    { "vide ses bottes pleines de sable devant {cible}", "sable bottes", "monte", "main", weak = true, w = 3 }, { "lève les bras devant {cible} comme après un beau spectacle", "aprescombat", nil, "main", weak = true },
    { "soulève son casque pour saluer {cible}", "casque", nil, "main", w = 2 }, { "tambourine sur son bouclier en voyant {cible}", "bouclier", nil, "main yeux" },
    { "jongle avec sa dague devant {cible}", "dague", "monte", "main", weak = true }, { "fait voler sa cape et salue {cible}", "cape", nil, "main" }, { "fait des moulinets avec son bâton devant {cible}", "baton", nil, "main", weak = true },
})
add("jovial", "battle", "acts", {
    { "tambourine sur son bouclier et fait signe à {cible}", "bouclier", nil, "main" }, { "fait des moulinets avec sa lame devant {cible}", "epee", nil, "main", weak = true },
    { "présente sa masse à {cible} comme une vieille amie", "masse", nil, "main", weak = true }, { "embrasse le manche de sa hache et sourit à {cible}", "hache", nil, "main mine" },
})
add("jovial", ALL, "manners", {
    { "en riant sous la pluie", "pluie", nil, "voix mine", w = 3 }, { "en attrapant un flocon au vol", "neige", nil, "main", w = 3 }, { "en éternuant du sable", "sable", "moimort", "voix", w = 3 },
    { "en faisant claquer sa cape", "cape", nil, "main" }, { "en remettant son casque d'aplomb", "casque", nil, "main" },
    { "avec l'entrain de ceux qu'on n'attendait plus", "revenant", nil, "mine", w = 2 },
})
add("jovial", MEET, "speech", {
    { "Beau temps pour les grenouilles !", "pluie", nil, nil, w = 3 }, { "Trempé[|e], mais de bonne humeur !", "pluie", nil, nil, w = 3 }, { "Le ciel nous offre un bain !", "pluie", nil, nil, w = 3 },
    { "Qui a secoué le ciel ?", "neige", nil, nil, w = 3 }, { "On fait un bonhomme de neige ?", "neige", "pnj", nil, w = 3 }, { "J'ai dans les poches de quoi bâtir un château !", "sable", nil, nil, w = 3 },
    { "Quel spectacle, à l'instant !", "aprescombat", nil, nil, w = 2 }, { "Devinez qui revient d'entre les morts ?", "revenant", "moimort", nil, w = 2 },
    { "La mort m'a trouvé[|e] trop bavard[|e], elle m'a renvoyé[|e] !", "revenant", nil, nil, w = 2 },
})
add("jovial", "toast", "speech", {
    { "Assez de pluie dehors, un peu de bière dedans !", "pluie", nil, nil, w = 3 }, { "Voilà qui dégèle les idées !", "neige", nil, nil, w = 3 }, { "À mon retour parmi vous !", "revenant", nil, nil, w = 2 },
})
add("jovial", "battle", "speech", {
    { "Le premier qui glisse paie à boire !", "pluie", nil, nil, w = 3 }, { "J'aurais préféré une bataille de boules de neige !", "neige", nil, nil, w = 3 }, { "Fermez la bouche, ouvrez l'œil !", "sable", nil, nil, w = 3 },
    { "Mon bouclier a une bosse, il en veut une autre !", "bouclier" }, { "Ma masse adore faire connaissance !", "masse" }, { "Cette fois, j'essaie de ne pas mourir !", "revenant", nil, nil, w = 2 },
})
add("jovial", "victory", "speech", {
    { "Et la pluie se charge du ménage !", "pluie", nil, nil, w = 3 }, { "Qui veut faire un bonhomme de neige, maintenant ?", "neige", nil, nil, w = 3 }, { "Regardez, je suis encore debout, cette fois !", "revenant", nil, nil, w = 2 },
})
add("jovial", "thanks", "speech", {
    { "Merci ! Et sous la pluie, ça compte double !", "pluie", nil, nil, w = 3 }, { "Merci ! Je ne suis pas revenu[|e] pour rien !", "revenant", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "Restez au sec, si vous trouvez comment !", "pluie", nil, nil, w = 3 }, { "Gardez votre nez au chaud !", "neige", "mort", nil, w = 3 }, { "Secouez vos bottes en rentrant !", "sable", nil, nil, w = 3 },
    { "Cette fois, je regarde où je mets les pieds !", "revenant", nil, nil, w = 2 },
})

---------------------------------------------------------------- After a fight and back from the dead: more, for variety
add("rustre", ALL, "manners", {
    { "sans desserrer les poings depuis la bagarre", "aprescombat", nil, "main", w = 2 }, { "en remettant sa tenue d'aplomb", "aprescombat", nil, "main", w = 2 },
    { "avec la tête de quelqu'un qu'on a réveillé trop tôt", "revenant", nil, "mine", w = 2 }, { "en vérifiant qu'il ne lui manque rien", "revenant", nil, "main yeux", w = 2 },
})
add("noble", ALL, "manners", {
    { "avec encore un peu du combat dans les yeux", "aprescombat", nil, "yeux", w = 2 }, { "en remettant de l'ordre dans sa tenue", "aprescombat", nil, "main", w = 2 },
    { "comme on savoure un jour de plus", "revenant", "moimort", "mine", w = 2 }, { "avec une douceur nouvelle", "revenant", nil, "mine", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "comme si le combat n'avait été qu'un détail", "aprescombat", nil, "mine", w = 2 }, { "en tendant encore l'oreille", "aprescombat", nil, "yeux", w = 2 },
    { "comme si quelque chose l'avait suivi[|e]", "revenant", nil, "yeux", w = 2 }, { "avec un regard qui porte un peu trop loin", "revenant", nil, "yeux", w = 2 },
})
add("mysterious", MEET, "speech", {
    { "Vous arrivez juste après la fin.", "aprescombat", nil, nil, w = 2 }, { "Le silence d'après en dit plus que le bruit.", "aprescombat", nil, nil, w = 2 },
    { "On m'a rendu mon ombre. Je crois que c'est la mienne.", "revenant", nil, nil, w = 2 },
})
add("jovial", ALL, "manners", {
    { "avec l'excitation d'une bagarre toute fraîche", "aprescombat", nil, "mine", w = 2 }, { "en mimant le dernier coup", "aprescombat", nil, "main corps", w = 2 },
    { "comme au sortir d'une bonne sieste", "revenant", nil, "mine", w = 2 }, { "en se pinçant pour y croire", "revenant", "moimort", "main", w = 2 },
})
add("jovial", MEET, "speech", {
    { "Vous avez manqué le meilleur, je rejoue la scène ?", "aprescombat", "pnj", nil, w = 2 }, { "J'ai fait un aller-retour, l'aller était raide !", "revenant", nil, nil, w = 2 },
})

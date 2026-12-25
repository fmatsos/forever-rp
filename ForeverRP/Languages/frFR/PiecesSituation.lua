local _, FRP = ...

-- Pieces that suit the moment, French: the weather, the gear worn, a fight just over, a return from the dead. Same
-- format as Pieces.lua; each is added to the lists of the gestures it goes with. "greet" also stands for the
-- introduction and for the NPCs, whose pieces are the same.
-- An act or a manner that names a piece of gear needs its flag: the addon knows what is worn, not what is shown.

local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local add = FRP.addPieces("fr")

---------------------------------------------------------------- Rough
add("rough", MEET, "acts", {
    { "s'ébroue comme un chien mouillé devant {target}", "rain", "mounted", "body", weak = true, w = 3 },
    { "salue {target} sous la pluie", "rain", nil, "hand", w = 3 },
    { "balaie la neige de ses épaules et salue {target}", "snow", nil, "hand", w = 3 },
    { "tape des pieds dans la neige devant {target}", "snow", "mounted", "body", weak = true, w = 3 },
    { "crache un peu de sable avant de saluer {target}", "sand", nil, "voice", w = 3 },
    { "salue {target} les yeux plissés contre le sable", "sand", nil, "eyes hand", w = 3 },
    { "essuie sa lame sur sa cuisse et se tourne vers {target}", "sword afterfight", "mounted", "hand body", weak = true, w = 3 },
    { "pose sa masse au sol et salue {target}", "mace", "mounted", "hand" }, { "cale sa hache sur l'épaule et regarde {target}", "axe", nil, "hand eyes", weak = true },
    { "s'appuie sur son bâton et regarde {target}", "staff", "mounted", "hand eyes", weak = true }, { "cogne du poing sur son bouclier en voyant {target}", "shield", nil, "hand eyes" },
    { "salue {target} d'un doigt sur le casque", "helmet", nil, "hand" },
})
add("rough", LEAVE, "acts", {
    { "essore sa barbe devant {target}", "rain beard", nil, "hand", weak = true, w = 3 },
    { "souffle un bon coup et se tourne vers {target}", "afterfight", "selfundead mounted", "body voice", weak = true, w = 2 },
})
add("rough", "battle", "acts", {
    { "soupèse sa masse et regarde {target}", "mace", nil, "hand eyes", weak = true }, { "crache sur le fil de sa hache et fait signe à {target}", "axe", nil, "hand voice" },
    { "tire sa lame et se place devant {target}", "sword", "mounted", "hand body" }, { "cogne sur son bouclier et fait signe à {target}", "shield", nil, "hand" },
})
add("rough", ALL, "manners", {
    { "en dégoulinant de partout", "rain", nil, "body", w = 3 }, { "sans se soucier de la pluie", "rain", nil, "face", w = 3 },
    { "en soufflant dans ses mains", "snow", "selfundead", "hand voice", w = 3 }, { "en chassant la neige de sa barbe", "snow beard", nil, "hand", w = 3 },
    { "en se frottant les yeux", "sand", nil, "hand eyes", w = 3 }, { "en recrachant du sable", "sand", nil, "voice", w = 3 },
    { "en essuyant la sueur de son front", "afterfight", "selfundead rain helmet", "hand", w = 2 }, { "en se tâtant les côtes", "returned", nil, "hand", w = 2 },
})
add("rough", MEET, "speech", {
    { "Sale temps, hein ?", "rain", nil, nil, w = 3 }, { "Je suis trempé[|e] jusqu'aux os.", "rain", nil, nil, w = 3 }, { "Y a que les canards de contents.", "rain", nil, nil, w = 3 },
    { "Ma barbe a doublé de poids.", "rain beard", nil, nil, w = 3 }, { "Tout ça va rouiller, tu vas voir.", "rain metal", nil, nil, w = 3 },
    { "J'ai les orteils gelés.", "snow", "selfundead selftauren", nil, w = 3 }, { "Un temps à rester au comptoir.", "snow", nil, nil, w = 3 }, { "Ça me rappelle la maison.", "snow selfdwarf", nil, nil, w = 3 },
    { "J'en ai jusque dans les dents, de ce sable.", "sand", nil, nil, w = 3 }, { "Ce sable, ça rentre partout.", "sand", nil, nil, w = 3 },
    { "Excuse l'odeur, je sors d'une bagarre.", "afterfight", nil, nil, w = 2 }, { "Ça vient de cogner sec, par ici.", "afterfight", nil, nil, w = 2 },
    { "La mort m'a recraché[|e].", "returned", "selfundead", nil, w = 2 }, { "Je reviens de loin. De très loin.", "returned", nil, nil, w = 2 },
    { "J'ai vu l'autre côté. C'est mal éclairé.", "returned", "selfundead", nil, w = 2 }, { "Encore de retour. On s'y fait.", "returned selfundead", nil, nil, w = 3 },
})
add("rough", "toast", "speech", {
    { "Au moins, cette pluie-là se boit.", "rain", nil, nil, w = 3 }, { "Ça va nous dégeler le gosier.", "snow", nil, nil, w = 3 }, { "Contre le sable, y a que ça.", "sand", nil, nil, w = 3 },
    { "Après la castagne, ça descend tout seul.", "afterfight", nil, nil, w = 2 }, { "À ma santé. J'en ai eu besoin.", "returned", "selfundead", nil, w = 2 },
})
add("rough", "battle", "speech", {
    { "Fais gaffe, ça glisse.", "rain", nil, nil, w = 3 }, { "Au moins, ça va nous réchauffer.", "snow", nil, nil, w = 3 }, { "Cogne au bruit, on y voit rien.", "sand", nil, nil, w = 3 },
    { "Ma masse s'ennuie.", "mace" }, { "Ma hache a soif.", "axe" }, { "Ma lame est prête. Moi aussi.", "sword" }, { "Mets-toi derrière mon bouclier.", "shield", "warrior" },
    { "Cette fois, j'évite de mourir.", "returned", nil, nil, w = 2 },
})
add("rough", "victory", "speech", {
    { "La pluie fera le ménage.", "rain", nil, nil, w = 3 }, { "Bon. J'ai presque chaud, maintenant.", "snow", "selfundead", nil, w = 3 }, { "J'ai mangé plus de sable que de coups.", "sand", nil, nil, w = 3 },
    { "Ma masse a bien travaillé.", "mace" }, { "Ma hache a bien mordu.", "axe" }, { "Mon bouclier a connu pire.", "shield" },
})
add("rough", "thanks", "speech", {
    { "Merci. Et par ce temps, en plus.", "rain", nil, nil, w = 3 }, { "Merci. J'avais déjà un pied dans la tombe.", "returned", "selfundead npc", nil, w = 2 },
})
add("rough", "farewell", "speech", {
    { "Mets-toi à l'abri, ça tombe.", "rain", nil, nil, w = 3 }, { "Rentre, avant de rouiller sur place.", "rain armored", "npc", nil, w = 3 }, { "Couvre-toi, ça tombe dru.", "snow", nil, nil, w = 3 },
    { "Garde les yeux plissés, avec ce sable.", "sand", "innkeeper", nil, w = 3 }, { "J'ai assez cogné pour aujourd'hui.", "afterfight", nil, nil, w = 2 },
    { "Tâche de pas mourir. C'est long, le retour.", "returned", "npc undead", nil, w = 2 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "secoue la pluie de sa cape et salue {target}", "rain cloak", nil, "hand", w = 3 }, { "salue {target} malgré la pluie", "rain", nil, "head", w = 3 },
    { "époussette la neige de sa cape et salue {target}", "snow cloak", nil, "hand", w = 3 }, { "s'incline devant {target} dans la neige", "snow", "mounted", "body", w = 3 },
    { "abaisse la main qui protégeait ses yeux et salue {target}", "sand", nil, "hand face", w = 3 },
    { "remet sa lame au fourreau et salue {target}", "sword afterfight", nil, "hand", w = 3 }, { "abaisse sa masse et salue {target}", "mace afterfight", nil, "hand", w = 3 },
    { "ôte son casque pour saluer {target}", "helmet", nil, "hand", w = 2 }, { "porte son bouclier à sa poitrine et salue {target}", "shield", nil, "hand" },
})
add("noble", MEET, "acts", {
    { "abrite {target} de la pluie sous un pan de sa cape", "rain cloak", "mounted npc selfshort present", "hand contact", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "couvre {target} de son bouclier", "shield", "mounted outofreach", "hand body", w = 2 }, { "tire sa lame et salue {target}", "sword", nil, "hand" }, { "lève sa masse et adresse un signe à {target}", "mace", nil, "hand" },
})
add("noble", ALL, "manners", {
    { "en rabattant sa cape contre la pluie", "rain cloak", nil, "hand", w = 3 }, { "sans se plaindre de la pluie", "rain", nil, "face", w = 3 },
    { "en resserrant sa cape", "snow cloak", nil, "hand", w = 3 }, { "en se protégeant les yeux du sable", "sand", nil, "hand eyes", w = 3 },
    { "en redressant son casque", "helmet", nil, "hand" }, { "avec la gravité de ceux qui reviennent de loin", "returned", nil, "face", w = 2 },
})
add("noble", LEAVE, "manners", {
    { "en reprenant contenance", "afterfight", nil, "face", w = 2 }, { "en reposant son bouclier", "shield afterfight", "mounted", "hand", w = 2 },
})
add("noble", MEET, "speech", {
    { "Quel triste temps pour une rencontre.", "rain", nil, nil, w = 3 }, { "Vous devriez vous abriter.", "rain", nil, nil, w = 3 }, { "Cette pluie n'entame pas mon plaisir de vous voir.", "rain", nil, nil, w = 3 },
    { "La neige rend toute chose paisible.", "snow", nil, nil, w = 3 }, { "Voilà un froid à partager un bon feu.", "snow", nil, nil, w = 3 }, { "Ce sable ne respecte personne.", "sand", nil, nil, w = 3 },
    { "Pardonnez ma tenue, je sors d'un combat.", "afterfight", nil, nil, w = 2 }, { "La mort m'a rendu[|e] aux vivants. J'en mesure le prix.", "returned", "selfundead", nil, w = 2 },
    { "Je reviens de loin, et votre visage me fait du bien.", "returned", nil, nil, w = 2 }, { "La Lumière n'en avait pas fini avec moi.", "returned selfpaladin", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "Que ce verre nous fasse oublier la pluie.", "rain", nil, nil, w = 3 }, { "Que ce verre nous tienne lieu de feu.", "snow", nil, nil, w = 3 },
    { "À ceux qui se sont battus aujourd'hui.", "afterfight", nil, nil, w = 2 }, { "À la vie, que l'on m'a rendue.", "returned", "selfundead", nil, w = 2 },
})
add("noble", "battle", "speech", {
    { "La pluie ne nous arrêtera pas.", "rain", nil, nil, w = 3 }, { "Que ce froid nous garde la tête claire.", "snow", nil, nil, w = 3 }, { "Restons proches, le sable nous séparerait.", "sand", nil, nil, w = 3 },
    { "Mon bouclier vous couvrira.", "shield", nil, nil, w = 2 }, { "Ma lame est à votre service.", "sword" }, { "Que ma masse frappe juste.", "mace" }, { "J'ai vu la mort de près. Je ne la crains plus.", "returned", "selfundead", nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "Que la pluie lave ce qui doit l'être.", "rain", nil, nil, w = 3 }, { "La neige recouvrira bientôt tout cela.", "snow", nil, nil, w = 3 }, { "Le sable aura vite effacé nos traces.", "sand", nil, nil, w = 3 },
    { "Mon bouclier a tenu, et nous aussi.", "shield" },
})
add("noble", "thanks", "speech", {
    { "Merci. Et par un temps pareil.", "rain", nil, nil, w = 3 }, { "Merci. On voit les choses autrement, quand on revient de loin.", "returned", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "Puisse la pluie cesser bientôt.", "rain", nil, nil, w = 3 }, { "Que la neige vous épargne.", "snow", nil, nil, w = 3 }, { "Couvrez votre visage, ce sable est sans pitié.", "sand", nil, nil, w = 3 },
    { "Chérissez chaque jour. Je sais ce qu'il vaut.", "returned", "undead", nil, w = 2 },
})

---------------------------------------------------------------- Mystérieux
add("mysterious", MEET, "acts", {
    { "surgit de la pluie devant {target}", "rain", nil, "body", weak = true, w = 3 }, { "laisse la pluie couler sur son visage en observant {target}", "rain", "headgear", "face eyes", weak = true, w = 3 },
    { "s'arrête dans la neige à quelques pas de {target}", "snow", nil, "body", weak = true, w = 3 }, { "laisse un flocon fondre dans sa paume et regarde {target}", "snow", "selfundead gloves", "hand eyes", weak = true, w = 3 },
    { "sort du nuage de sable devant {target}", "sand", nil, "body", weak = true, w = 3 }, { "essuie lentement sa lame sous le regard de {target}", "sword afterfight", nil, "hand", weak = true, w = 3 },
    { "fait tourner sa dague entre ses doigts en observant {target}", "dagger", nil, "hand eyes", weak = true, w = 2 }, { "incline son bâton vers {target}", "staff", nil, "hand", w = 2 },
    { "salue {target} sans ôter sa capuche", "hood", nil, "head" },
})
add("mysterious", "battle", "acts", {
    { "tire sa lame sans un bruit et regarde {target}", "sword", nil, "hand eyes", weak = true }, { "montre sa dague à {target} et sourit", "dagger", nil, "hand face", w = 2 },
    { "trace un cercle de la pointe de son bâton devant {target}", "staff", "mounted", "hand", weak = true, w = 2 },
})
add("mysterious", ALL, "manners", {
    { "comme si la pluie n'existait pas", "rain", nil, "face", w = 3 }, { "sans frissonner", "snow", nil, "body", w = 3 }, { "en laissant la neige blanchir ses épaules", "snow", nil, "body", w = 3 },
    { "sans craindre le sable", "sand", nil, "face", w = 3 }, { "en jouant avec sa dague", "dagger", nil, "hand" }, { "en passant un doigt sur sa lame", "sword", nil, "hand" },
    { "d'un air encore lointain", "returned", nil, "face", w = 2 },
})
add("mysterious", "farewell", "manners", { { "sans un regard en arrière", "afterfight", nil, "eyes", w = 2 } })
add("mysterious", MEET, "speech", {
    { "La pluie efface les traces. Tant mieux pour certains.", "rain", nil, nil, w = 3 }, { "Écoutez la pluie. Elle en sait long.", "rain", nil, nil, w = 3 },
    { "La neige garde les empreintes. Prenez garde.", "snow", nil, nil, w = 3 }, { "Tout se tait, sous la neige.", "snow", nil, nil, w = 3 }, { "Ce sable cherche quelqu'un.", "sand", nil, nil, w = 3 },
    { "Il ne s'est rien passé ici. Retenez-le bien.", "afterfight", nil, nil, w = 2 }, { "De l'autre côté, on m'a parlé de vous.", "returned", nil, nil, w = 2 },
    { "Je reviens d'un endroit où l'on ne parle pas.", "returned", nil, nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "À la pluie, qui brouille les pistes.", "rain", nil, nil, w = 3 }, { "À ce que la neige recouvre.", "snow", nil, nil, w = 3 }, { "Aux morts. Ils vous saluent.", "returned", nil, nil, w = 2 },
})
add("mysterious", "battle", "speech", {
    { "Sous cette pluie, ils ne nous entendront pas.", "rain", nil, nil, w = 3 }, { "Le rouge se voit de loin, sur la neige.", "snow", nil, nil, w = 3 }, { "Le sable les aveugle. Pas nous.", "sand", nil, nil, w = 3 },
    { "Ma dague connaît déjà le chemin.", "dagger", nil, nil, w = 2 }, { "Ma lame a horreur d'attendre.", "sword" }, { "Je reviens de là-bas. Je peux leur montrer la route.", "returned", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "La pluie emportera leurs noms.", "rain", nil, nil, w = 3 }, { "La neige gardera leur secret.", "snow", nil, nil, w = 3 }, { "Le sable n'en dira rien.", "sand", nil, nil, w = 3 },
    { "Cette fois, ce sont eux qui restent là-bas.", "returned", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", { { "Merci. Les morts n'ont pas eu cette délicatesse.", "returned", "selfundead", nil, w = 2 } })
add("mysterious", "farewell", "speech", {
    { "La pluie couvrira mon départ.", "rain", nil, nil, w = 3 }, { "Ne suivez pas mes traces dans la neige.", "snow", nil, nil, w = 3 }, { "Demain, le sable aura tout oublié.", "sand", nil, nil, w = 3 },
    { "Si je disparais encore, attendez-moi.", "returned", "npc", nil, w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "tire la langue pour goûter la pluie et salue {target}", "rain", nil, "hand voice", w = 2 }, { "saute à pieds joints dans une flaque devant {target}", "rain", "mounted selftauren", "body hand", weak = true, w = 2 },
    { "lance une boule de neige aux pieds de {target}", "snow", "mounted npc", "hand", weak = true, w = 3 }, { "dessine un sourire dans la neige devant {target}", "snow", "mounted", "hand", weak = true, w = 3 },
    { "vide ses bottes pleines de sable devant {target}", "sand boots", "mounted selftauren", "hand", weak = true, w = 3 }, { "lève les bras devant {target} comme après un beau spectacle", "afterfight", nil, "hand", weak = true },
    { "soulève son casque pour saluer {target}", "helmet", nil, "hand", w = 2 }, { "tambourine sur son bouclier en voyant {target}", "shield", nil, "hand eyes" },
    { "jongle avec sa dague devant {target}", "dagger", "mounted", "hand", weak = true }, { "fait voler sa cape et salue {target}", "cloak", nil, "hand" }, { "fait des moulinets avec son bâton devant {target}", "staff", nil, "hand", weak = true },
})
add("jovial", "battle", "acts", {
    { "tambourine sur son bouclier et fait signe à {target}", "shield", nil, "hand" }, { "fait des moulinets avec sa lame devant {target}", "sword", nil, "hand", weak = true },
    { "présente sa masse à {target} comme une vieille amie", "mace", nil, "hand", weak = true }, { "embrasse le manche de sa hache et sourit à {target}", "axe", nil, "hand face" },
})
add("jovial", ALL, "manners", {
    { "en riant sous la pluie", "rain", nil, "voice face", w = 3 }, { "en attrapant un flocon au vol", "snow", nil, "hand", w = 3 }, { "en éternuant du sable", "sand", "selfundead", "voice", w = 3 },
    { "en faisant claquer sa cape", "cloak", nil, "hand" }, { "en remettant son casque d'aplomb", "helmet", nil, "hand" },
    { "avec l'entrain de ceux qu'on n'attendait plus", "returned", nil, "face", w = 2 },
})
add("jovial", MEET, "speech", {
    { "Beau temps pour les grenouilles !", "rain", nil, nil, w = 3 }, { "Trempé[|e], mais de bonne humeur !", "rain", nil, nil, w = 3 }, { "Le ciel nous offre un bain !", "rain", nil, nil, w = 3 },
    { "Qui a secoué le ciel ?", "snow", nil, nil, w = 3 }, { "On fait un bonhomme de neige ?", "snow", "npc", nil, w = 3 }, { "J'ai dans les poches de quoi bâtir un château !", "sand", nil, nil, w = 3 },
    { "Quel spectacle, à l'instant !", "afterfight", nil, nil, w = 2 }, { "Devinez qui revient d'entre les morts ?", "returned", "selfundead", nil, w = 2 },
    { "La mort m'a trouvé[|e] trop bavard[|e], elle m'a renvoyé[|e] !", "returned", nil, nil, w = 2 },
})
add("jovial", "toast", "speech", {
    { "Assez de pluie dehors, un peu de bière dedans !", "rain", nil, nil, w = 3 }, { "Voilà qui dégèle les idées !", "snow", nil, nil, w = 3 }, { "À mon retour parmi vous !", "returned", nil, nil, w = 2 },
})
add("jovial", "battle", "speech", {
    { "Le premier qui glisse paie à boire !", "rain", nil, nil, w = 3 }, { "J'aurais préféré une bataille de boules de neige !", "snow", nil, nil, w = 3 }, { "Fermez la bouche, ouvrez l'œil !", "sand", nil, nil, w = 3 },
    { "Mon bouclier a une bosse, il en veut une autre !", "shield" }, { "Ma masse adore faire connaissance !", "mace" }, { "Cette fois, j'essaie de ne pas mourir !", "returned", nil, nil, w = 2 },
})
add("jovial", "victory", "speech", {
    { "Et la pluie se charge du ménage !", "rain", nil, nil, w = 3 }, { "Qui veut faire un bonhomme de neige, maintenant ?", "snow", nil, nil, w = 3 }, { "Regardez, je suis encore debout, cette fois !", "returned", nil, nil, w = 2 },
})
add("jovial", "thanks", "speech", {
    { "Merci ! Et sous la pluie, ça compte double !", "rain", nil, nil, w = 3 }, { "Merci ! Je ne suis pas revenu[|e] pour rien !", "returned", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "Restez au sec, si vous trouvez comment !", "rain", nil, nil, w = 3 }, { "Gardez votre nez au chaud !", "snow", "undead", nil, w = 3 }, { "Secouez vos habits en rentrant !", "sand", nil, nil, w = 3 },
    { "Cette fois, je regarde où je mets les pieds !", "returned", nil, nil, w = 2 },
})

---------------------------------------------------------------- After a fight and back from the dead: more, for variety
add("rough", ALL, "manners", {
    { "sans desserrer les poings depuis la bagarre", "afterfight", nil, "hand", w = 2 }, { "en remettant sa tenue d'aplomb", "afterfight", nil, "hand", w = 2 },
    { "avec la tête de quelqu'un qu'on a réveillé trop tôt", "returned", nil, "face", w = 2 }, { "en vérifiant qu'il ne lui manque rien", "returned", nil, "hand eyes", w = 2 },
})
add("noble", ALL, "manners", {
    { "avec encore un peu du combat dans les yeux", "afterfight", nil, "eyes", w = 2 }, { "en remettant de l'ordre dans sa tenue", "afterfight", nil, "hand", w = 2 },
    { "comme on savoure un jour de plus", "returned", "selfundead", "face", w = 2 }, { "avec une douceur nouvelle", "returned", nil, "face", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "comme si le combat n'avait été qu'un détail", "afterfight", nil, "face", w = 2 }, { "en tendant encore l'oreille", "afterfight", nil, "eyes", w = 2 },
    { "comme si quelque chose l'avait suivi[|e]", "returned", nil, "eyes", w = 2 }, { "avec un regard qui porte un peu trop loin", "returned", nil, "eyes", w = 2 },
})
add("mysterious", MEET, "speech", {
    { "Vous arrivez juste après la fin.", "afterfight", nil, nil, w = 2 }, { "Le silence d'après en dit plus que le bruit.", "afterfight", nil, nil, w = 2 },
    { "On m'a rendu mon ombre. Je crois que c'est la mienne.", "returned", nil, nil, w = 2 },
})
add("jovial", ALL, "manners", {
    { "avec l'excitation d'une bagarre toute fraîche", "afterfight", nil, "face", w = 2 }, { "en mimant le dernier coup", "afterfight", nil, "hand body", w = 2 },
    { "comme au sortir d'une bonne sieste", "returned", nil, "face", w = 2 }, { "en se pinçant pour y croire", "returned", "selfundead", "hand", w = 2 },
})
add("jovial", MEET, "speech", {
    { "Vous avez manqué le meilleur, je rejoue la scène ?", "afterfight", "npc", nil, w = 2 }, { "J'ai fait un aller-retour, l'aller était raide !", "returned", nil, nil, w = 2 },
})

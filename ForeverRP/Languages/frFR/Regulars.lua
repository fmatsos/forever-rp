local _, FRP = ...

-- French: the NPCs one goes back to: seen on three days at least (regular), or a regular not seen for a month (longgone).
-- Only one's own side is told: never what the other remembers, served or said.
local add = FRP.addPieces("fr")

---------------------------------------------------------------- Noble
add("noble", "greet", "acts", {
    { "salue {target} en habitué[|e]", "npc regular", "longgone present", "voice", w = 3 },
    { "adresse à {target} le signe de tête qu'on réserve aux visages familiers", "npc regular", "longgone", "head", w = 3 },
    { "revient auprès de {target} avec un plaisir visible", "npc regular", "longgone present", "body face", w = 3 },
    { "s'incline devant {target} comme au retour d'un long voyage", "npc regular longgone", "mounted", "body", w = 3 },
})
add("noble", "greet", "speech", {
    { "Me voici de nouveau, avec mes respects.", "npc regular", "longgone", nil, w = 3 },
    { "Mes pas me ramènent décidément vers vous.", "npc regular", "longgone", nil, w = 3 },
    { "Je ne saurais passer par ici sans vous saluer.", "npc regular", "longgone", nil, w = 3 },
    { "C'est encore moi. J'espère ne pas abuser.", "npc regular", "longgone", nil, w = 3 },
    { "Il m'est agréable de retrouver un visage connu.", "npc regular", "longgone", nil, w = 3 },
    { "J'ai mes fidélités, et vous en êtes.", "npc regular", "longgone", nil, w = 3 },
    { "Votre auberge m'est devenue un havre.", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "Je reviens à votre enclume, comme il se doit.", "npc regular smith", "longgone", nil, w = 3 },
    { "À nouveau, je viens m'instruire auprès de vous.", "npc regular trainer", "longgone", nil, w = 3 },
    { "Bien du temps a passé depuis ma dernière visite.", "npc regular longgone", nil, nil, w = 3 },
    { "Après une longue absence, me voilà de retour.", "npc regular longgone", nil, nil, w = 3 },
    { "Je suis [heureux|heureuse] de vous retrouver après tout ce temps.", "npc regular longgone", nil, nil, w = 3 },
    { "Pardonnez mon long silence. La route m'a retenu[|e] au loin.", "npc regular longgone", nil, nil, w = 3 },
})

---------------------------------------------------------------- Rough
add("rough", "greet", "acts", {
    { "fait à {target} le salut des vieilles connaissances", "npc regular", "longgone present", "hand", w = 3 },
    { "adresse à {target} un clin d'œil d'habitué[|e]", "npc regular", "longgone present", "eyes", w = 3 },
    { "se pointe devant {target} comme chez [lui|elle]", "npc regular", "longgone mounted present", "body", weak = true, w = 3 },
    { "dévisage {target} et se fend d'un large sourire de retrouvailles", "npc regular longgone", nil, "face eyes", w = 3 },
})
add("rough", "greet", "speech", {
    { "Et revoilà ma pomme.", "npc regular", "longgone", nil, w = 3 },
    { "Encore moi. Faudra t'y faire.", "npc regular", "longgone", nil, w = 3 },
    { "J'ai pris le pli de passer te voir.", "npc regular", "longgone", nil, w = 3 },
    { "Tu vas finir par me voir en rêve.", "npc regular", "longgone", nil, w = 3 },
    { "Je peux pas m'empêcher de revenir, faut croire.", "npc regular", "longgone", nil, w = 3 },
    { "Me revoilà dans tes pattes.", "npc regular", "longgone", nil, w = 3 },
    { "Mon gosier connaît le chemin de chez toi.", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "Je reviens traîner près de ta forge.", "npc regular smith", "longgone", nil, w = 3 },
    { "Ma bourse et moi, on revient fouiner chez toi.", "npc regular merchant", "longgone", nil, w = 3 },
    { "Ça fait un sacré bail.", "npc regular longgone", nil, nil, w = 3 },
    { "J'suis pas mort[|e], finalement. Me revoilà.", "npc regular longgone", "selfundead", nil, w = 3 },
    { "Je me suis fait[|e] rare, hein.", "npc regular longgone", nil, nil, w = 3 },
    { "Ça faisait une paie que j'avais pas traîné par ici.", "npc regular longgone", nil, nil, w = 3 },
    { "J'ai pas oublié l'adresse, tu vois.", "npc regular longgone", nil, nil, w = 3 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", "greet", "acts", {
    { "salue {target} d'un signe qui suppose une longue habitude", "npc regular", "longgone present", "hand", w = 3 },
    { "s'approche de {target} avec la tranquillité des visiteurs assidus", "npc regular", "longgone mounted present", "body", weak = true, w = 3 },
    { "gratifie {target} d'un demi-sourire complice", "npc regular", "longgone present", "face", w = 3 },
    { "reparaît devant {target} sans prévenir", "npc regular longgone", "present", "body", w = 3 },
})
add("mysterious", "greet", "speech", {
    { "Toujours moi.", "npc regular", "longgone", nil, w = 3 },
    { "Mes pas reviennent d'eux-mêmes en ce lieu.", "npc regular", "longgone", nil, w = 3 },
    { "Les habitudes sont imprudentes. Me voici pourtant.", "npc regular", "longgone", nil, w = 3 },
    { "Je reviens. Ne cherchez pas pourquoi.", "npc regular", "longgone", nil, w = 3 },
    { "Il est des seuils qu'on refranchit sans cesse.", "npc regular", "longgone", nil, w = 3 },
    { "Me revoici, comme une ombre fidèle.", "npc regular", "longgone", nil, w = 3 },
    { "Mon or dort chez vous, et je viens le veiller.", "npc regular banker", "longgone", nil, w = 3 },
    { "Les bêtes ne parlent pas. Je viens les voir pour cela.", "npc regular stables", "longgone", nil, w = 3 },
    { "J'ai encore à apprendre, et je reviens pour cela.", "npc regular trainer", "longgone", nil, w = 3 },
    { "J'ai été loin. Plus loin que prévu.", "npc regular longgone", nil, nil, w = 3 },
    { "Les absents finissent parfois par revenir.", "npc regular longgone", nil, nil, w = 3 },
    { "Bien des jours ont coulé depuis que je me tenais ici.", "npc regular longgone", nil, nil, w = 3 },
    { "Ne demandez pas où j'étais.", "npc regular longgone", nil, nil, w = 3 },
})

---------------------------------------------------------------- Jovial
add("jovial", "greet", "acts", {
    { "salue {target} avec l'aplomb d'un pilier de la maison", "npc regular innkeeper", "longgone present", "body", w = 3 },
    { "fait à {target} un grand signe d'habitué[|e]", "npc regular", "longgone present", "hand", w = 3 },
    { "réapparaît en souriant devant {target}", "npc regular", "longgone present", "face body", w = 3 },
    { "gratifie {target} de son sourire des grands jours", "npc regular", "longgone", "face", w = 3 },
    { "ouvre grand les bras devant {target} en signe de retour", "npc regular longgone", "mounted present", "hand body", w = 3 },
})
add("jovial", "greet", "speech", {
    { "Coucou, c'est encore moi !", "npc regular", "longgone", nil, w = 3 },
    { "Devinez qui revient ? Oui, toujours la même tête.", "npc regular", "longgone", nil, w = 3 },
    { "Je commence à faire partie des meubles.", "npc regular", "longgone", nil, w = 3 },
    { "On ne se débarrasse pas de moi comme ça.", "npc regular", "longgone", nil, w = 3 },
    { "Me revoilà ! Faites semblant d'être ravi{|e}.", "npc regular", "longgone", nil, w = 3 },
    { "Votre plancher reconnaît déjà mon pas.", "npc regular inn", "longgone selftauren mounted", nil, w = 3 },
    { "Ma chaise préférée m'appelait.", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "Ma bourse tremble, et pourtant je reviens.", "npc regular merchant", "longgone", nil, w = 3 },
    { "Votre [meilleur|meilleure] élève est de retour. Enfin, [le plus assidu|la plus assidue].", "npc regular trainer", "longgone", nil, w = 3 },
    { "Surprise ! Je ne me suis pas perdu[|e] pour toujours.", "npc regular longgone", nil, nil, w = 3 },
    { "Vous avez vu ? [Un revenant|Une revenante] avec toutes ses dents.", "npc regular longgone", "selfundead", nil, w = 3 },
    { "J'ai pris un petit détour. Un très long petit détour.", "npc regular longgone", nil, nil, w = 3 },
    { "Ça fait une éternité ! J'ai voulu compter les jours, puis j'ai abandonné.", "npc regular longgone", nil, nil, w = 3 },
    { "Je reviens de si loin que j'ai perdu mes excuses en chemin.", "npc regular longgone", nil, nil, w = 3 },
})

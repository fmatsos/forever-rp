local _, FRP = ...

-- French: more acts and speeches for a toast, a victory, thanks and a farewell. Same format as Pieces.lua.

local add = FRP.addPieces("fr")

---------------------------------------------------------------- Noble
add("noble", "toast", "acts", {
    { "élève sa coupe à deux mains devant {target}", nil, nil, "hand mug" },
    { "pose la main sur son cœur puis boit en l'honneur de {target}", nil, nil, "hand mug", mute = true },
    { "dédie sa première gorgée à {target}", nil, nil, "mug voice" },
    { "tient son verre levé un long moment devant {target} avant d'y goûter", nil, nil, "mug eyes" },
    { "avance d'un pas et présente sa coupe à {target}", "guild", "mounted", "body mug", w = 2 },
    { "essuie le goulot de sa gourde avant de l'offrir à {target} pour boire à sa santé", "outdoors", "mounted", "hand mug", w = 2 },
    { "soulève son verre sans quitter son siège et salue {target} avant de boire", "inn", "mounted", "hand mug head", w = 2 },
    { "lève sa gourde du haut de sa selle à la santé de {target}", "mounted", nil, "hand mug", w = 2 },
})
add("noble", "toast", "speech", {
    { "Que vos entreprises soient droites et leur issue heureuse." },
    { "Honneur à qui tient sa parole quand personne ne regarde." },
    { "Permettez-moi de boire à ceux qui vous ont {élevé|élevée}." },
    { "Que nul d'entre nous ne boive seul cette année." },
    { "Au serment qui nous lie les uns aux autres.", "guild", w = 2 },
    { "Que l'aube nous rende ce que la nuit nous cache.", "night", w = 2 },
    { "Aux mains qui ont forgé nos armes.", "smithing", w = 2 },
    { "À l'ombre des grands arbres, et à leur patience.", "woods", w = 2 },
})
add("noble", "victory", "acts", {
    { "met un poing sur son cœur et salue la vaillance de {target}", nil, nil, "hand" },
    { "se redresse de toute sa taille pour rendre les honneurs à {target}", nil, "mounted", "body", mute = true },
    { "cède à {target} tout le mérite de la victoire d'un geste de la main", nil, nil, "hand" },
    { "ouvre grand les bras vers {target} pour saluer leur triomphe commun", nil, nil, "hand body" },
    { "plante son épée en terre et salue la victoire de {target}", "sword outdoors", "mounted", "hand body", w = 3 },
    { "incline son bouclier devant le triomphe de {target}", "shield", nil, "hand", w = 2 },
    { "ôte son heaume pour saluer la victoire de {target}", "helmet", nil, "hand head", w = 2 },
    { "dresse son bâton vers le ciel puis le penche vers {target} en hommage", "staff outdoors", nil, "hand", w = 2 },
})
add("noble", "victory", "speech", {
    { "L'issue nous donne raison. Restons modestes." },
    { "Je témoignerai de votre conduite à qui voudra l'entendre." },
    { "Nul n'a reculé. Voilà ce que je retiendrai." },
    { "Acceptez mon salut. Je ne l'accorde pas à tout le monde." },
    { "Vos anciens seraient fiers de vous.", "younger", w = 2 },
    { "Votre foi a tenu les ténèbres à distance.", "priest", w = 2 },
    { "L'aube salue des vainqueurs.", "morning", w = 2 },
    { "Ces bois retrouveront leur calme, grâce à nous.", "woods", w = 2 },
})
add("noble", "thanks", "acts", {
    { "prend la main de {target} entre les deux siennes pour lui rendre grâce", nil, "mounted", "hand contact" },
    { "exprime à {target} sa reconnaissance en termes choisis", nil, nil, "voice" },
    { "porte deux doigts à son front puis les tend vers {target} en remerciement", nil, nil, "hand head" },
    { "baisse les yeux avec gratitude devant {target}", nil, nil, "eyes" },
    { "met un genou en terre pour remercier {target}", "outdoors", "mounted outofreach", "body", w = 2 },
    { "retire son gant avant de serrer la main de {target} en remerciement", "gloves", "mounted", "hand contact", w = 2 },
    { "écarte un pan de sa cape et s'incline pour remercier {target}", "cloak", "mounted", "body hand", w = 2 },
    { "se découvre pour remercier {target}", "helmet", nil, "hand head", w = 2 },
})
add("noble", "thanks", "speech", {
    { "Voilà une dette que je porterai volontiers." },
    { "Sachez que ce bienfait ne tombera pas dans l'oubli." },
    { "Grâces vous soient rendues." },
    { "Il me faudra longtemps pour égaler votre générosité." },
    { "Merci. Notre bannière compte en vous un noble cœur.", "guild", w = 2 },
    { "Merci. Il est doux de trouver pareil accueil.", "innkeeper", w = 2 },
    { "Merci. Vous avez bon cœur, et cela se voit déjà.", "younger", w = 2 },
    { "Merci. Une main qui sait soigner est un bien précieux.", "healer", w = 2 },
})
add("noble", "farewell", "acts", {
    { "recule de trois pas avant de tourner le dos à {target} en prenant congé", nil, "mounted", "body gone", mute = true },
    { "trace dans l'air un signe de bénédiction sur {target} avant de s'en aller", nil, nil, "hand" },
    { "presse l'avant-bras de {target} avant la séparation", nil, "mounted", "hand contact" },
    { "adresse à {target} un salut solennel en guise d'adieu", nil, nil, "head body" },
    { "ramène sa cape sur ses épaules et salue {target} avant de partir", "cloak", nil, "body hand", w = 2 },
    { "touche le bord de son heaume en guise d'adieu à {target}", "helmet", nil, "hand head", w = 2 },
    { "frappe le sol de son bâton en guise d'adieu à {target}", "staff", "mounted", "hand", w = 2 },
    { "s'éloigne dans la nuit après s'être [incliné|inclinée] devant {target}", "night outdoors", "mounted", "body gone", mute = true, w = 2 },
})
add("noble", "farewell", "speech", {
    { "Qu'aucune ombre ne s'attache à vos pas." },
    { "Demeurez fidèle à vous-même. Adieu." },
    { "Ce fut un privilège. Je ne l'oublierai pas." },
    { "Souffrez que je vous dise au revoir, et non adieu." },
    { "Que les arbres anciens veillent sur vous.", "woods", w = 2 },
    { "Que vos comptes tombent toujours justes. Au revoir.", "banker", w = 2 },
    { "Que vos élèves soient dignes de vous. Au revoir.", "trainer", w = 2 },
    { "Puisse le matin vous être clément.", "morning", w = 2 },
})

---------------------------------------------------------------- Rough
add("rough", "toast", "acts", {
    { "souffle la mousse de sa chope et la lève à la santé de {target}", nil, nil, "mug face" },
    { "pointe sa chope sur {target} avant de s'en envoyer une lampée", nil, nil, "mug hand", mute = true },
    { "débouche sa gnôle avec les dents et la brandit à la santé de {target}", nil, "inn", "mug face" },
    { "cogne deux fois son gobelet sur son poing avant de boire à {target}", nil, nil, "mug hand" },
    { "pousse du pied un tabouret vers {target} et lève sa chope", "inn", "mounted", "mug body", w = 2 },
    { "réchauffe sa gourde sous son bras avant de la tendre à {target} pour trinquer", "cold", "selfundead", "mug body cold", w = 2 },
    { "accroche le bras de {target} au sien pour boire cul sec ensemble", "companion", "mounted outofreach", "mug contact", w = 3 },
    { "secoue la poussière de son gobelet avant de le lever vers {target}", "outdoors", "mounted rain snow", "mug hand", w = 2 },
})
add("rough", "toast", "speech", {
    { "Celle-là, je la gardais pour une bonne occasion." },
    { "Au fond du verre, et qu'on le voie vite !" },
    { "Santé. Et garde tes histoires pour demain." },
    { "Que nos ennemis boivent de l'eau tiède." },
    { "Aux marteaux qui tapent juste.", "smithing", w = 2 },
    { "Aux pioches qui trouvent autre chose que du caillou.", "mining", w = 2 },
    { "À ce qui mord au bout de la ligne.", "fishing", w = 2 },
    { "Goûte ça, gamin. Et avale sans tousser.", "younger man", w = 2 },
})
add("rough", "victory", "acts", {
    { "cogne son poing contre celui de {target} en signe de victoire", nil, "mounted outofreach", "hand contact" },
    { "renverse la tête et pousse un cri de victoire aux côtés de {target}", nil, nil, "voice head", mute = true },
    { "crache par terre et lève le pouce vers {target}", nil, "mounted selfelf", "hand face" },
    { "martèle le sol à grands coups pour fêter la victoire avec {target}", nil, "mounted", "body", mute = true },
    { "soulève {target} de terre en beuglant victoire", "companion", "mounted outofreach selfshort tauren", "body contact", w = 2, mute = true },
    { "essuie sa lame sur sa manche et la lève vers {target} en triomphe", "sword", nil, "hand", w = 2 },
    { "cale sa hache sur l'épaule et adresse à {target} un rictus de triomphe", "axe", nil, "hand face", w = 2 },
    { "se laisse tomber sur le derrière et savoure la victoire avec {target}", "afterfight", "mounted", "body hand", w = 2 },
})
add("rough", "victory", "speech", {
    { "Ils ont eu leur compte." },
    { "Qu'est-ce qu'on leur a mis !" },
    { "Toi et moi, on cogne bien ensemble." },
    { "Ils ont fini de rigoler." },
    { "Bien visé. Tu m'apprendras ?", "hunter", w = 2 },
    { "Une armure pareille, ça encaisse, hein ?", "armored", w = 2 },
    { "Et tout ça en pleine nuit. Pas mal.", "night", w = 2 },
    { "Mes gants sont bons à jeter.", "gloves", w = 2 },
})
add("rough", "thanks", "acts", {
    { "remercie {target} en se cognant le torse du poing", nil, nil, "hand body" },
    { "remercie {target} en jurant de rendre la pareille", nil, nil, "hand voice" },
    { "s'éclaircit la gorge et lâche un merci à {target}", nil, nil, "voice" },
    { "remercie {target} d'un clin d'œil appuyé", nil, nil, "eyes face" },
    { "tripote son couvre-chef d'un air gauche pour remercier {target}", "headgear", "mounted", "hand", w = 2 },
    { "propose sa gourde à {target} en guise de merci", "outdoors", "npc", "hand mug", w = 2 },
    { "remercie {target} en lui écrasant les côtes d'une accolade", "companion", "mounted outofreach npc", "body contact", w = 3 },
    { "pose ses deux mains sur le comptoir et remercie {target} d'un signe de menton", "counter", "mounted", "hand head", w = 2 },
})
add("rough", "thanks", "speech", {
    { "Chapeau, et merci." },
    { "Pas de chichis : merci." },
    { "Ça, c'était chic de ta part." },
    { "Je te dois plus qu'un coup à boire." },
    { "Merci. T'as l'œil pour les bêtes, toi.", "stables", w = 2 },
    { "Merci. Avec toi, au moins, ça file droit.", "trainer", w = 2 },
    { "Merci. Un coup de main d'elfe, ça se retient.", "elf", "selfelf", w = 2 },
    { "Merci. Chez nous, on se serre les coudes.", "guild", w = 2 },
})
add("rough", "farewell", "acts", {
    { "tape deux fois du poing sur sa paume et salue {target} avant de filer", nil, nil, "hand", mute = true },
    { "s'en va en levant le bras sans se retourner vers {target}", nil, "mounted", "hand gone", mute = true },
    { "lance un dernier coup de menton à {target} et décampe", nil, "mounted", "head gone", mute = true },
    { "serre la pince à {target} avant de partir", nil, "mounted", "hand contact" },
    { "rajuste sa ceinture et promet à {target} qu'on se reverra", "belt", nil, "hand voice", w = 2 },
    { "tape ses bottes l'une contre l'autre et salue {target} avant de s'en aller", "boots outdoors", "mounted selftauren selftroll", "body", w = 2 },
    { "remonte son col contre la neige et fait un signe d'adieu à {target}", "snow cloak", nil, "hand cold", w = 2 },
    { "talonne sa monture avec un dernier geste pour {target}", "mounted", nil, "hand gone", mute = true, w = 2 },
})
add("rough", "farewell", "speech", {
    { "Allez, salut bien.", nil, "npc" },
    { "Garde-moi dans un coin de ta caboche." },
    { "J'ai des fourmis dans les jambes. Salut.", nil, "npc" },
    { "Reste solide comme un chêne." },
    { "La roche m'attend. Salut.", "mining", "npc", w = 2 },
    { "Traîne pas, il fait noir.", "night", "npc", w = 2 },
    { "Fais faire des petits à mes sous. Salut.", "banker", w = 2 },
    { "Gare à tes cornes dans les portes.", "tauren", "selftauren npc", w = 2 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", "toast", "acts", {
    { "trempe à peine les lèvres dans son verre à la santé de {target}", nil, nil, "mug face" },
    { "lève son verre à hauteur des yeux et observe {target} à travers avant de boire", nil, nil, "mug eyes", mute = true },
    { "verse quelques gouttes à terre puis boit à {target}", nil, "mounted", "mug hand" },
    { "tapote deux fois sa coupe de l'ongle en désignant {target} et boit", nil, nil, "mug hand" },
    { "échange son verre contre celui de {target} avant de le lever", "inn", "mounted", "mug hand", w = 2 },
    { "boit à {target} à l'abri de sa capuche", "hood", nil, "mug head", w = 2 },
    { "trace un cercle au bord de sa coupe avec une pincée d'herbes et l'élève vers {target}", "herbs", nil, "mug hand craft", w = 3 },
    { "lève sa gourde vers {target} sans sortir de l'ombre", "night outdoors", nil, "mug body", w = 2 },
})
add("mysterious", "toast", "speech", {
    { "Au hasard, qui a bien travaillé." },
    { "Buvons avant qu'on nous en empêche." },
    { "À qui vous étiez, avant." },
    { "Trois gorgées. Retenez le nombre." },
    { "Aux plantes qui guérissent, et aux autres.", "herbs", w = 2 },
    { "À ce que la roche garde encore pour elle.", "mining", w = 2 },
    { "Aux serrures patientes.", "rogue", w = 2 },
    { "À la nuit glacée, qui fait taire les bavards.", "cold night", w = 2 },
})
add("mysterious", "victory", "acts", {
    { "pose un doigt sur ses lèvres et adresse à {target} un sourire de triomphe", nil, nil, "hand face", mute = true },
    { "trace du pouce un trait dans l'air pour signifier à {target} que c'est gagné", nil, nil, "hand" },
    { "ferme lentement le poing sous les yeux de {target} en signe de triomphe", nil, nil, "hand eyes" },
    { "souffle à l'oreille de {target} que la victoire est acquise", nil, "mounted outofreach", "voice contact" },
    { "essuie sa dague et la rengaine en saluant le triomphe de {target}", "dagger", nil, "hand", w = 2 },
    { "secoue sa cape comme pour effacer le combat puis salue la victoire de {target}", "cloak", nil, "body", w = 2 },
    { "taille sur son bâton une encoche de victoire et la montre à {target}", "staff", nil, "hand eyes", w = 2 },
    { "lève les yeux vers les étoiles puis salue la victoire de {target}", "night outdoors", "rain snow sand", "eyes head", w = 2 },
})
add("mysterious", "victory", "speech", {
    { "Voilà une page qu'on pourra déchirer." },
    { "Le sort a choisi. Nous l'avons un peu aidé." },
    { "Comptez vos doigts, puis vos certitudes." },
    { "Bien. Voilà qui nous évitera de mentir." },
    { "Votre fureur parle plus que vous. Je l'ai écoutée.", "orc", "selforc", w = 2 },
    { "Les arbres ont tout vu. Ils sont discrets.", "woods", w = 2 },
    { "Une ville oublie vite. Aidons-la.", "city", w = 2 },
    { "Vos prières ont été entendues. Par qui ?", "priest", w = 2 },
})
add("mysterious", "thanks", "acts", {
    { "touche son cœur puis ses lèvres en remerciant {target}", nil, nil, "hand face" },
    { "trace du doigt un signe de gratitude dans sa paume et le montre à {target}", nil, nil, "hand" },
    { "ferme les yeux un instant en signe de reconnaissance envers {target}", nil, nil, "eyes" },
    { "se penche pour glisser un merci à l'oreille de {target}", nil, "mounted outofreach", "voice contact" },
    { "relève le bord de son heaume pour laisser {target} lire la gratitude dans ses yeux", "helmet", nil, "hand eyes", w = 2 },
    { "tire de sa poche une herbe séchée et l'offre à {target} en remerciement", "herbs", "mounted", "hand", w = 2 },
    { "pose sa main gantée sur l'épaule de {target} en guise de merci", "gloves", "mounted outofreach npc", "hand contact", w = 2 },
    { "laisse sur le comptoir un caillou poli pour remercier {target}", "counter mining", "mounted banker", "hand craft", w = 3 },
})
add("mysterious", "thanks", "speech", {
    { "Vous venez de faire pencher la balance." },
    { "Merci. Je ne demanderai pas pourquoi." },
    { "Disons que nous sommes liés, désormais." },
    { "Il y a des mercis qui attendent leur heure. Pas celui-ci." },
    { "Merci. La nuit retient ce genre de choses.", "night", w = 2 },
    { "Merci. Vos murs n'ont pas d'oreilles, j'espère.", "innkeeper", w = 2 },
    { "Merci. On voit que vous en savez long.", "seasoned", w = 2 },
    { "Merci. Les âmes comme la vôtre sont rares ici.", "grim", w = 2 },
})
add("mysterious", "farewell", "acts", {
    { "effleure du bout des doigts le bras de {target} avant de s'éclipser", nil, "mounted outofreach stranger", "hand contact gone", mute = true },
    { "incline à peine le menton vers {target} et se détourne", nil, "mounted", "head gone", mute = true },
    { "pose une main à plat sur son cœur puis la referme en quittant {target}", nil, nil, "hand" },
    { "dessine un adieu du bout du doigt à l'adresse de {target}", nil, nil, "hand" },
    { "ramène sa cape devant son visage après un adieu muet à {target}", "cloak", nil, "body face", mute = true, w = 2 },
    { "s'appuie sur son bâton et adresse à {target} un adieu à mi-voix", "staff", "mounted", "body voice", w = 2 },
    { "se fond dans les arbres après un signe à {target}", "woods outdoors", "mounted", "body gone", mute = true, w = 3 },
    { "disparaît sous la pluie avec un dernier salut pour {target}", "rain", "mounted", "body gone", mute = true, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "Si nos chemins se recroisent, feignez la surprise.", nil, "npc" },
    { "Emportez ce silence, il vous servira." },
    { "La suite ne nous appartient pas encore." },
    { "Adieu. Ou presque." },
    { "Les pierres de la ville vous diront si je repasse.", "city", w = 2 },
    { "Vos bêtes m'ont [regardé|regardée]. Elles savent.", "stables", w = 2 },
    { "Si ma ligne revient vide, vous n'avez rien vu.", "fisher fishing", w = 2 },
    { "Ne dites à personne quelles herbes je cueille.", "herbs", "npc", w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", "toast", "acts", {
    { "fait une courbette à son propre verre avant de le lever pour {target}", nil, nil, "mug body" },
    { "imite une sonnerie de trompette et boit à la gloire de {target}", nil, nil, "mug voice", mute = true },
    { "tient sa chope en équilibre sur sa paume en l'honneur de {target}", nil, nil, "mug hand" },
    { "compte jusqu'à trois et boit en même temps que {target}", nil, nil, "mug voice", mute = true },
    { "coiffe {target} d'une couronne imaginaire avant de boire à sa santé", "companion", "mounted outofreach", "mug hand", w = 2 },
    { "s'agite sur son tabouret et manque de renverser sa chope en la levant pour {target}", "inn", "mounted selftauren", "mug body", w = 2 },
    { "frissonne exagérément et lève sa gourde à la santé de {target}", "cold", "selfundead", "mug body cold", w = 2 },
    { "essuie la mousse de sa moustache et relève sa chope pour {target}", "beard inn", nil, "mug face", w = 2 },
})
add("jovial", "toast", "speech", {
    { "Je lève ce verre avant qu'il ne s'évapore !" },
    { "Qu'on ne dise pas que je bois sans raison : la raison, c'est vous !" },
    { "Vive nous, les gens formidables !" },
    { "Je propose un toast ! Quelqu'un a un sujet ?" },
    { "Aux herbes qui font passer le mal de tête !", "herbs", w = 2 },
    { "Au poisson qui s'est décroché, il devait être énorme !", "fishing", w = 2 },
    { "Aux sabots qui ne tiennent pas sur les tabourets !", "tauren", "selftauren", w = 2 },
    { "La nuit, les verres ne comptent pas !", "night", w = 2 },
})
add("jovial", "victory", "acts", {
    { "mime à {target} son plus beau coup du combat", nil, nil, "hand body" },
    { "lève les deux bras au ciel en riant pour fêter la victoire avec {target}", nil, nil, "hand voice", mute = true },
    { "décerne à {target} une médaille invisible de vainqueur", nil, "outofreach", "hand" },
    { "lève bien haut le bras de {target} pour proclamer sa victoire", nil, "mounted outofreach", "hand contact", mute = true },
    { "tambourine sur son bouclier en acclamant {target}", "shield", nil, "hand", w = 2 },
    { "fait tournoyer son bâton et proclame le triomphe de {target}", "staff", "mounted", "hand voice", w = 2 },
    { "lance son casque en l'air pour acclamer {target}", "helmet", "mounted", "hand head", w = 2 },
    { "parade sur sa monture en levant le poing vers {target}", "mounted", nil, "hand body", w = 2 },
})
add("jovial", "victory", "speech", {
    { "Quelqu'un a compté ? Sinon, je vais exagérer !" },
    { "Ouf ! Maintenant, on peut se vanter !" },
    { "Je retire tout ce que j'ai crié pendant la bagarre !" },
    { "Si on m'avait dit qu'on était aussi doués !" },
    { "Vos sortilèges m'ont à peine roussi les sourcils !", "warlock", w = 2 },
    { "Gagner sous la pluie, ça manque de panache, mais pas d'eau !", "rain", w = 2 },
    { "Ma botte gauche réclame une part de la gloire !", "boots", "selftauren", w = 2 },
    { "Quel raffut vous faites ! J'adore !", "short", "selfshort", w = 2 },
})
add("jovial", "thanks", "acts", {
    { "mime à {target} un cœur qui déborde de gratitude", nil, nil, "hand face" },
    { "fait mine de s'évanouir de reconnaissance devant {target}", nil, "mounted", "body" },
    { "envoie à {target} une salve de mercis en comptant sur ses doigts", nil, nil, "hand voice" },
    { "joint les mains et couvre {target} de remerciements", nil, nil, "hand voice" },
    { "balaie le sol avec un pan de sa cape pour remercier {target}", "cloak", "mounted", "body hand", w = 2 },
    { "soulève son casque comme un chapeau à plumes pour remercier {target}", "helmet", nil, "hand head", w = 2 },
    { "esquisse deux pas de gigue pour remercier {target}", "inn", "mounted selftauren selfundead", "body", w = 2 },
    { "agite un bouquet de simples comme un trophée pour remercier {target}", "herbs", "mounted", "hand", w = 2 },
})
add("jovial", "thanks", "speech", {
    { "Merci ! Je vous inscris sur ma liste des gens épatants !" },
    { "Alors ça, c'est gentil ! J'en reste comme deux ronds de flan !" },
    { "Mes remerciements les plus bruyants !" },
    { "Je vous adore ! Enfin, raisonnablement !" },
    { "Merci ! Sous notre bannière, on se gâte !", "guild", w = 2 },
    { "Merci ! Me voilà réveillé[|e] pour de bon !", "morning", w = 2 },
    { "Merci ! Même mon marteau vous applaudirait !", "smithing", w = 2 },
    { "Merci ! Mes économies n'ont jamais été si bien bordées !", "banker", w = 2 },
})
add("jovial", "farewell", "acts", {
    { "fait semblant de ne pas pouvoir partir puis s'arrache à {target}", nil, "mounted", "body gone", mute = true },
    { "salue {target} par-dessus son épaule puis encore une fois pour faire bonne mesure", nil, nil, "hand head" },
    { "essuie une larme imaginaire en disant adieu à {target}", nil, nil, "hand face" },
    { "fait une révérence d'acteur à {target} avant de sortir de scène", nil, "mounted", "body gone", mute = true },
    { "fait tournoyer sa cape et lance un adieu théâtral à {target}", "cloak", nil, "body voice", w = 2 },
    { "s'éloigne de {target} en sautant dans les flaques et en lui faisant signe", "rain outdoors", "mounted selftauren selfundead", "body gone", mute = true, w = 2 },
    { "agite ses gants couverts de neige pour dire adieu à {target}", "snow gloves", nil, "hand cold", w = 2 },
    { "tapote le comptoir en cadence et dit au revoir à {target}", "counter", "mounted", "hand voice", w = 2 },
})
add("jovial", "farewell", "speech", {
    { "Je pars, mais ma bonne humeur reste !", nil, "selfundead" },
    { "Bon, je n'ai rien oublié ? Tant pis, j'y vais !" },
    { "Adieu ! Enfin, à la prochaine, n'exagérons rien !" },
    { "Gardez-moi la fin de l'histoire pour la prochaine fois !" },
    { "Je file taquiner le poisson, souhaitez-moi bonne chance !", "fishing", "npc", w = 2 },
    { "Je file avant la fermeture des portes !", "city evening", w = 2 },
    { "Ferrez-en un gros en pensant à moi !", "fisher", w = 2 },
    { "Soyez sage, ou racontez-moi tout !", "companion", "npc", w = 2 },
})

local _, FRP = ...

-- French: the way one follows within one's class, by way (Ways.lua): what a witness tells, one's journal, what one says
-- aloud, what one does alone; and the pages of the day one takes a way or another, by tone.
FRP.addLanguage("fr", { ways = {
    taken = {
        noble = { "Aujourd'hui, j'ai compris que ma voie était désormais tracée, et je la suivrai.", "Il m'est apparu ce jour que je m'étais trouvé une voie, et qu'elle me convient.", "Ma route m'est enfin apparue clairement. Je compte m'y tenir.", "J'ai reconnu aujourd'hui la place qui est la mienne dans mon art." },
        rough = { "Ça y est, je tiens ma façon de faire. Pas trop tôt.", "Faut croire que j'ai enfin trouvé mon truc, aujourd'hui.", "Aujourd'hui j'ai pigé : mon chemin, il est là.", "Ça m'a sauté dessus d'un coup : ma voie, c'est celle-là." },
        mysterious = { "Un déclic, aujourd'hui. Ma voie s'est montrée à moi, sans bruit.", "Quelque chose s'est mis en place en moi. Inutile de le crier.", "Je cherchais sans le savoir. Ce jour, j'ai cessé de chercher.", "Il est des jours où une porte se reconnaît. J'ai poussé la mienne." },
        jovial = { "Aujourd'hui, c'est officiel : j'ai trouvé ma voie, et elle me plaît bien !", "Tiens donc, je crois que je sais enfin ce que je fabrique !", "J'ai trouvé ma voie ! Elle devait bien se cacher quelque part.", "Eh bien, voilà qui est tranché : ma voie, je la tiens, et je ne la lâche plus !" },
    },
    changed = {
        noble = { "Je constate aujourd'hui que ma voie n'est plus la même, et je l'accepte.", "Une autre manière de servir mon art s'est imposée à moi. Je la suis désormais.", "Ma route a pris un autre cap, et je le consigne sans regret.", "Il m'aura fallu ce jour pour voir que mes pas suivaient déjà un autre chemin." },
        rough = { "J'ai changé de façon de faire. Va falloir que je m'y habitue.", "Bon, l'ancienne manière, c'est plus pour moi. On tourne la page.", "Aujourd'hui je l'ai bien vu : je suis parti[|e] sur autre chose.", "Nouveau chemin. Je vais pas en faire toute une histoire." },
        mysterious = { "Une autre voie s'ouvre, et elle ne ressemble pas à l'ancienne.", "Il y a eu un virage, sans bruit. Derrière moi, la route s'efface déjà.", "Ce que j'étais hier n'est plus tout à fait ce que je suis.", "Quelque chose a basculé, lentement, et je ne le comprends qu'aujourd'hui." },
        jovial = { "J'ai pris un autre chemin ! Que l'ancien ne le prenne pas mal.", "Ma vieille voie me fait signe de loin. Je lui réponds poliment, et je continue !", "Me voilà parti[|e] dans une autre direction, et d'un bon pas, encore !", "Surprise : je ne suis plus sur la même voie. Personne n'est plus étonné que moi !" },
    },
    arms = {
        legend = { "{Il|Elle} manie les armes avec une rigueur peu commune, sans un geste de trop.", "Qui {le|la} regarde s'exercer voit que rien, dans sa tenue, n'est laissé au hasard." },
        note = { "Une arme négligée finit par trahir. Je ne laisse ce soin à personne.", "Je reprends le même geste jusqu'à ne plus avoir à y penser.", "La colère gâte le geste. Je garde la mienne pour après.", "La distance, l'angle, l'instant : tout se mesure, même quand personne ne le voit." },
        say = { { "Une arme, ça s'entretient. Sinon, elle te lâche au pire moment.", "Une arme s'entretient, faute de quoi elle vous trahit au pire moment." }, { "La force sans la technique, ça fait surtout du bruit.", "La force sans la technique fait surtout du bruit." }, { "Le même geste, mille fois. Y a pas d'autre secret.", "Répéter le même geste, mille fois : il n'y a pas d'autre secret." } },
        alone = {
            think = { { "repasse en pensée chaque temps d'une passe d'armes", nil, nil, "head" }, { "trace du bout du pied un arc précis sur le sol", nil, nil, "body" } },
            tend = { { "affûte le fil de son épée à la pierre", "sword", nil, "hand" } },
        },
        toward = {
            greet = { { "se met bien droit et salue {target} d'une brève inclinaison du buste", nil, nil, "body" }, { "porte le poing à son épaule pour saluer {target}", nil, nil, "hand body" } },
            battle = { { "rectifie sa propre garde puis fait signe à {target} d'en faire autant", nil, nil, "hand body" } },
        },
    },
    fury = {
        legend = { "{Il|Elle} n'a jamais su faire les choses à moitié, et cela se lit dans son regard.", "On raconte que, lorsque la rage {le|la} prend, rien ne peut plus {le|la} retenir." },
        note = { "La rage est là, tout au fond. Je n'ai pas honte d'elle.", "Je n'aime pas les demi-mesures. Quand je me décide, je vais jusqu'au bout.", "Retenir un coup me coûte plus que de le donner.", "Le calme me pèse. J'ai besoin de sentir que quelque chose cède sous mes efforts." },
        say = { { "Moi, quand ça commence, je cogne. Je réfléchirai après.", "Quand cela commence, je frappe. La réflexion vient après." }, { "Je sais pas faire les choses à moitié, c'est comme ça.", "Je ne sais pas faire les choses à moitié, c'est ainsi." }, { "Le calme ? Connais pas bien. Le fracas, ça me réveille.", "Le calme, je le connais mal. Le fracas me réveille." } },
        alone = {
            think = { { "grince des dents en ruminant une vieille injure", nil, nil, "face" }, { "marche de long en large sans parvenir à tenir en place", nil, nil, "body" } },
            tend = { { "se frictionne la nuque pour chasser la raideur", nil, nil, "hand head" } },
        },
        toward = {
            greet = { { "salue {target} d'un grand geste plein de fougue", nil, nil, "hand" }, { "lance à {target} un salut sonore et plein d'entrain", nil, nil, "voice" } },
            battle = { { "frappe du poing dans sa paume et sourit à {target} pour l'entraîner", nil, nil, "hand face" } },
        },
    },
    bulwark = {
        legend = { "{Il|Elle} se place toujours là où les coups risquent de tomber, pour que d'autres n'aient pas à le faire.", "Quand {il|elle} plante ses pieds quelque part, bien malin qui {le|la} fera reculer." },
        note = { "S'il faut que quelqu'un prenne le coup, autant que ce soit moi.", "Un mur ne fait pas de bruit quand il tient. On ne le remarque que s'il tombe.", "Reculer d'un pas, c'est offrir ce pas à ce qui menace les autres.", "Personne ne remercie un rempart. Cela ne me gêne pas." },
        say = { { "Vaut mieux que ça tape sur moi que sur un autre.", "Mieux vaut que les coups soient pour moi que pour un autre." }, { "Des épaules larges, ça sert à abriter du monde.", "De larges épaules servent à abriter les autres." }, { "Moi, reculer, je sais pas bien comment ça se fait.", "Reculer est un art que je n'ai jamais bien appris." } },
        alone = {
            think = { { "vérifie d'un coup de talon que le sol tiendra ferme", nil, "mounted selftauren", "body" }, { "se campe bien d'aplomb les bras croisés et médite", nil, "mounted", "body" } },
            tend = { { "défait une sangle d'épaulière et se masse l'épaule", "metal", nil, "hand body" } },
        },
        toward = {
            greet = { { "lève une main large et tranquille pour saluer {target}", nil, nil, "hand" }, { "s'incline tout d'un bloc devant {target} en guise de salut", nil, "mounted", "body" } },
            battle = { { "se place devant {target} et lui fait signe qu'on peut compter sur [lui|elle]", nil, "mounted", "body hand" } },
        },
    },
    light = {
        legend = { "{Il|Elle} se penche sur les blessés sans jamais demander s'ils méritent ses soins.", "On dit que sa présence apaise les veillées les plus inquiètes." },
        note = { "Quand la Lumière passe par mes mains, ce n'est pas moi qu'il faut remercier.", "La Lumière ne choisit pas qui elle réchauffe. Je tâche de faire comme elle.", "Je ne demande jamais d'où vient la douleur avant de la soulager.", "Il y a des maux que je ne sais pas guérir. Alors je reste, et je veille." },
        say = { { "La Lumière, ça répare bien des choses. Pas toutes, mais un paquet.", "La Lumière répare bien des choses. Pas toutes, mais beaucoup." }, { "Quand on a mal, faut le dire. Y a pas de honte.", "Il n'y a aucune honte à dire où l'on a mal." }, { "Même après une sale nuit, le jour finit par revenir.", "Même après la pire des nuits, le jour finit par revenir." } },
        alone = {
            think = { { "joint les mains et se recueille en silence", nil, nil, "hand" }, { "ferme les yeux et appelle en silence la Lumière", nil, nil, "eyes" } },
            tend = { { "frotte son armure jusqu'à la faire briller", "metal", nil, "hand" } },
        },
        toward = {
            greet = { { "pose un instant la main sur son cœur et salue {target}", nil, "selfundead", "hand body" }, { "salue {target} d'un sourire plein de bienveillance", nil, nil, "face" } },
            battle = { { "lève la paume vers {target} pour lui redonner courage", nil, nil, "hand" } },
        },
    },
    aegis = {
        legend = { "{Il|Elle} se tient volontiers entre le danger et les plus fragiles, sans rien demander en retour.", "On sait qu'auprès {de lui|d'elle}, les plus craintifs osent enfin dormir." },
        note = { "Quand j'entre quelque part, je cherche la porte, puis ceux qu'il faudrait mettre à l'abri.", "Je préfère veiller pour rien que dormir une fois de trop.", "Protéger ne demande pas d'attaquer. Il suffit souvent de ne pas bouger.", "On ne sauve pas tout le monde. Je ne m'y fais pas." },
        say = { { "On peut dormir tranquille, moi j'ai l'œil.", "Que chacun dorme tranquille : je garde l'œil ouvert." }, { "Je suis pas [le plus fort|la plus forte], mais [le plus têtu|la plus têtue], ça oui.", "Je ne suis pas [le plus fort|la plus forte], mais certes [le plus obstiné|la plus obstinée]." }, { "Quand il se passe rien, c'est que ça va. J'aime bien.", "Quand il ne se passe rien, c'est que tout va bien. J'aime cela." } },
        alone = {
            think = { { "parcourt des yeux les alentours à la recherche d'un danger", nil, nil, "eyes" }, { "pèse en silence les risques du chemin à venir", nil, nil, "head" } },
            tend = { { "resserre les boucles de son plastron une à une", "metal", nil, "hand" } },
        },
        toward = {
            greet = { { "balaie les alentours du regard avant de saluer {target}", nil, nil, "eyes head" }, { "salue {target} de la main sans cesser de veiller aux alentours", nil, nil, "hand eyes" } },
            battle = { { "se range épaule contre épaule avec {target}", nil, "mounted outofreach", "body contact" } },
        },
    },
    retribution = {
        legend = { "{Il|Elle} ne laisse pas une injustice sans réponse, et les coupables feraient bien de le savoir.", "On raconte qu'{il|elle} parle peu, mais qu'{il|elle} n'oublie aucun tort." },
        note = { "Celui qui fait le mal compte sur l'oubli. Je n'oublie pas.", "Je repense souvent à ce qui n'a pas été puni. Cela me tient éveillé[|e].", "Le zèle aveugle punit n'importe qui. Je tâche de regarder avant de juger.", "Pardonner ne m'est pas facile. Fermer les yeux m'est impossible." },
        say = { { "Les crapules, ça finit toujours par payer. J'y veille.", "Les scélérats finissent toujours par payer. J'y veille." }, { "La vengeance, je m'en fiche. Ce que je veux, c'est la justice.", "Ce n'est pas la vengeance que je cherche, mais la justice." }, { "Voir un faible qu'on maltraite, ça, je peux pas.", "Voir maltraiter un plus faible m'est insupportable." } },
        alone = {
            think = { { "serre les mâchoires en songeant à un tort resté impuni", nil, nil, "face" }, { "pèse le pour et le contre d'une vieille querelle avant de trancher", nil, nil, "head" } },
            tend = { { "ajuste ses gantelets avec une lenteur sévère", "gloves", nil, "hand" } },
        },
        toward = {
            greet = { { "adresse à {target} un salut grave en {le|la} regardant bien en face", nil, nil, "eyes head" }, { "incline le front devant {target} avec une gravité solennelle", nil, nil, "head" } },
            battle = { { "appelle {target} à ses côtés d'un geste ferme", nil, nil, "hand" } },
        },
    },
    beasts = {
        legend = { "{Il|Elle} comprend les bêtes mieux que bien des gens ne comprennent leurs voisins.", "On dit que les animaux les plus farouches se laissent approcher par {lui|elle}." },
        note = { "Une bête ne fait pas de manières. Avec elle, je sais toujours à quoi m'en tenir.", "La confiance d'un animal ne se prend pas de force. Elle vient quand elle veut.", "Une oreille couchée, une queue basse : il y a là plus à lire que dans un discours.", "Avant de manger, je pense à la faim de qui ne sait pas la dire." },
        say = { { "Les bêtes me comprennent mieux que les gens. Tant mieux.", "Les bêtes me comprennent mieux que les gens, et je m'en réjouis." }, { "Une bête qui te montre les crocs, souvent, elle a juste peur.", "Une bête qui montre les crocs a souvent peur, voilà tout." }, { "Un compagnon à quatre pattes, ça vaut bien des beaux parleurs.", "Un compagnon à quatre pattes vaut bien des beaux parleurs." } },
        alone = {
            think = { { "imite à mi-voix le cri d'un oiseau", nil, nil, "voice" }, { "se remémore le regard d'une bête croisée en chemin", nil, nil, "head" } },
            tend = { { "ôte des poils de bête accrochés à sa manche", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} d'un clignement lent des paupières", nil, nil, "eyes face" }, { "présente sa paume ouverte à {target} en guise de salut paisible", nil, nil, "hand" } },
            battle = { { "lance à {target} un petit sifflement d'encouragement", nil, "selftauren selfundead", "voice" } },
        },
    },
    marksman = {
        legend = { "{Il|Elle} peut attendre fort longtemps le bon instant, sans un tremblement.", "On raconte que rien de ce qui bouge au loin n'échappe à son œil." },
        note = { "Il me faut un seul coup, mais le bon. Le reste n'est que bruit.", "Quand je vise, le monde se réduit à un point, et mes soucis restent dehors.", "Un coup parti trop tôt ne revient pas. Une parole non plus.", "Même sans rien à viser, je me surprends à juger les distances." },
        say = { { "J'ai l'œil. Ce qui bouge là-bas, je le vois avant les autres.", "J'ai bon œil : ce qui bouge au loin, je le vois avant les autres." }, { "Attendre, moi, ça me gêne pas. C'est rater qui me gêne.", "Attendre ne me gêne pas. C'est manquer mon but qui me gêne." }, { "Mieux vaut un seul tir juste que dix tirs gâchés.", "Mieux vaut un tir juste que dix tirs gâchés." } },
        alone = {
            think = { { "plisse les yeux pour jauger un point au loin", nil, nil, "eyes" }, { "mesure en pensée la distance et la force du vent", "outdoors", nil, "head" } },
            tend = { { "se repose les yeux sous la paume avec grand soin", nil, nil, "hand eyes" } },
        },
        toward = {
            greet = { { "accroche le regard de {target} et hoche la tête", nil, nil, "eyes head" }, { "met sa main en visière puis l'agite vers {target}", nil, nil, "hand eyes" } },
            battle = { { "assure {target} d'un regard qu'[il|elle] veillera sur ses arrières", nil, nil, "eyes" } },
        },
    },
    survival = {
        legend = { "{Il|Elle} lit les traces sur la terre mieux que d'autres ne lisent une lettre.", "On dit qu'{il|elle} se contente de très peu, et trouve à manger là où d'autres ne voient que des ronces." },
        note = { "Du bois sec, de l'eau, un coin abrité : voilà d'abord ce que mes yeux cherchent.", "Une branche cassée raconte qui est passé. Je ne peux pas m'empêcher de l'écouter.", "Un bon piège attend à ma place. Encore faut-il deviner où l'autre posera la patte.", "La faim et le froid m'ont appris à ne rien jeter." },
        say = { { "Un bout de ficelle, ça sert toujours. Jette jamais rien.", "Un bout de ficelle sert toujours. Je ne jette jamais rien." }, { "La nature donne de quoi vivre, faut juste savoir regarder.", "La nature donne de quoi vivre à qui sait regarder." }, { "Moi, un toit, je m'en passe. Du feu, ça, non.", "D'un toit, je me passe volontiers. D'un feu, beaucoup moins." } },
        alone = {
            think = { { "examine le sol pour y relever une empreinte", nil, nil, "eyes" }, { "lève le nez pour deviner le temps qu'il fera", "outdoors", nil, "face" } },
            tend = { { "resserre le nœud d'une lanière usée", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} d'un geste simple de la main", nil, nil, "hand" }, { "touche son front du pouce pour saluer {target}", nil, nil, "head hand" } },
            battle = { { "fait à {target} un petit geste pour dire qu'[il|elle] est [prêt|prête]", nil, nil, "hand" } },
        },
    },
    assassin = {
        legend = { "{Il|Elle} a la patience de ceux qui ne frappent qu'une fois.", "Qui connaît un peu ses fioles hésite à partager sa table." },
        note = { "Une goutte de trop et tout se gâte. Je dose sans me presser.", "Je préfère attendre une heure plutôt que de gâcher une bonne occasion.", "La précipitation laisse des traces. Je n'aime pas en laisser.", "Je ne touche jamais à ce qu'on me sert sans l'avoir d'abord senti." },
        say = { { "J'ai le temps. Le bon moment, il finit toujours par arriver.", "J'ai tout mon temps : le bon moment finit toujours par venir." }, { "Une chose à la fois, et proprement.", "Une seule chose à la fois, et proprement." }, { "Tout est poison, faut juste savoir à quelle dose.", "Tout peut être poison : ce n'est qu'une question de dose." } },
        alone = {
            think = { { "compte en silence les gouttes d'un flacon", nil, nil, "hand eyes" }, { "repère par habitude les issues les plus discrètes", nil, nil, "eyes" } },
            tend = { { "essuie avec soin le col d'une fiole", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} d'un sourire poli et d'une main à peine levée", nil, nil, "face hand" }, { "s'incline légèrement devant {target} en joignant les mains", nil, "mounted", "body hand" } },
            battle = { { "glisse à {target} un coup d'œil entendu", nil, nil, "eyes" } },
        },
    },
    combat = {
        legend = { "{Il|Elle} ne recule pas devant une bagarre, et garde le sourire quand elle tourne mal.", "On raconte qu'{il|elle} a la main aussi leste que la langue." },
        note = { "Tout se joue dans les appuis. Qui reste planté a déjà perdu.", "J'aime les adversaires que je vois en face. Les détours me fatiguent.", "Il me faut du mouvement. L'immobilité me donne des idées noires.", "Le toupet ouvre des portes que la force laisse fermées." },
        say = { { "Vite fait, bien fait : c'est ma façon à moi.", "Vite fait, bien fait : telle est ma façon de faire." }, { "Je cherche pas la bagarre, mais elle sait où me trouver.", "Je ne cherche pas la bagarre, mais elle sait où me trouver." }, { "Une lame rapide, c'est bien. Du culot, c'est mieux.", "Une lame rapide est utile. De l'audace l'est davantage." } },
        alone = {
            think = { { "fait tourner une petite dague entre ses doigts", "dagger", nil, "hand" }, { "esquisse un pas de côté comme pour esquiver un coup imaginaire", nil, nil, "body" } },
            tend = { { "assouplit ses poignets l'un après l'autre", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "adresse à {target} un salut désinvolte du bout des doigts", nil, nil, "hand" }, { "mime un coup de chapeau en souriant à {target}", nil, nil, "hand face" } },
            battle = { { "adresse à {target} un sourire bravache pour lui donner du cœur", nil, nil, "face" } },
        },
    },
    subtlety = {
        legend = { "{Il|Elle} traverse une salle sans que personne se souvienne de son passage.", "On murmure qu'{il|elle} entend bien des choses qui ne lui étaient pas destinées." },
        note = { "En entrant quelque part, je repère d'abord le coin le plus sombre.", "Le silence me va mieux que n'importe quel habit.", "Les gens montrent leur vrai visage quand ils se croient seuls.", "On m'oublie vite. J'ai cessé de m'en plaindre, c'est trop utile." },
        say = { { "Moins on me voit, mieux je me porte.", "Moins on me remarque, mieux je me porte." }, { "Les planchers qui grincent, je les connais tous par cœur.", "Un plancher qui grince me chagrine plus qu'une insulte." }, { "Dans le noir, on voit des drôles de choses, quand on se tait.", "Dans le noir, qui sait se taire voit de curieuses choses." } },
        alone = {
            think = { { "se glisse dans un coin d'ombre et ne bouge plus", nil, nil, "body" }, { "guette les bruits alentour sans remuer un cil", nil, nil, "head eyes" } },
            tend = { { "étouffe le tintement d'une boucle avec un bout de tissu", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} d'un signe de tête presque imperceptible", nil, nil, "head" }, { "lève la main à hauteur de hanche pour saluer {target}", nil, nil, "hand" } },
            battle = { { "se range discrètement auprès de {target} et baisse le menton d'un air résolu", nil, "mounted", "body head" } },
        },
    },
    discipline = {
        legend = { "{Il|Elle} garde la tête froide quand tout s'effondre autour {de lui|d'elle}.", "On dit qu'{il|elle} ne s'emporte jamais, et que chacune de ses paroles est pesée." },
        note = { "Je range mes pensées chaque matin, comme on range une chambre.", "Ce qui me trouble, je le mets à part, pour le reprendre à tête reposée.", "Un bouclier posé à temps épargne bien des soins. J'essaie de voir venir.", "Ma première colère, je la laisse passer sans lui répondre." },
        say = { { "La tête, ça se tient comme le reste. Sinon elle part partout.", "L'esprit se discipline comme le reste, sans quoi il s'égare." }, { "Avant de l'ouvrir, je tourne sept fois ma langue. Ça évite des ennuis.", "Je pèse mes mots avant de parler. Cela épargne des regrets." }, { "Paniquer, ça n'a jamais recousu personne.", "La panique n'a jamais refermé une plaie." } },
        alone = {
            think = { { "ferme les yeux un instant pour remettre ses idées en ordre", nil, nil, "eyes head" }, { "joint le bout des doigts et demeure ainsi un long moment", nil, nil, "hand" } },
            tend = { { "remet sa tenue en ordre pli après pli", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} en baissant le front les mains croisées devant [lui|elle]", nil, nil, "head hand" }, { "s'incline avec mesure devant {target} pour {le|la} saluer", nil, "mounted", "head body" } },
            battle = { { "invite {target} d'un geste à respirer posément avec [lui|elle]", nil, "selftauren selfundead", "hand" } },
        },
    },
    holy = {
        legend = { "{Il|Elle} console les affligés sans leur promettre de miracle.", "Il suffit parfois de s'asseoir près {de lui|d'elle} pour que les soucis pèsent moins lourd." },
        note = { "Je ne guéris pas tout, mais je ne refuse jamais de tenir une main.", "Ma foi tient mieux dans mes gestes que dans mes discours.", "Le soir, je prie sans demander grand-chose : un toit et la paix pour chacun.", "Quand je doute, je soigne quand même. La foi me rattrape en chemin." },
        say = { { "Si ça va pas, je suis là. Même juste pour écouter.", "Si le cœur est lourd, je suis là, ne serait-ce que pour écouter." }, { "Un bon sommeil et un bol chaud, ça soigne déjà pas mal.", "Une bonne nuit et un bol chaud guérissent déjà bien des maux." }, { "Faut garder espoir. Moi, j'en ai pour deux, les bons jours.", "Gardons espoir. Les bons jours, j'en ai assez pour deux." } },
        alone = {
            think = { { "murmure une prière brève les mains ouvertes", nil, nil, "voice hand" }, { "baisse la tête en pensant à ceux qui souffrent", nil, nil, "head" } },
            tend = { { "masse ses tempes à gestes lents", nil, nil, "hand head" } },
        },
        toward = {
            greet = { { "salue {target} en courbant doucement la tête les yeux clos", nil, nil, "head eyes" }, { "ouvre à demi les bras pour souhaiter la bienvenue à {target}", nil, "mounted", "hand body" } },
            battle = { { "regarde {target} avec une confiance tranquille", nil, nil, "eyes face" } },
        },
    },
    shadow = {
        legend = { "{Il|Elle} parle d'une voix si basse qu'il faut se pencher pour l'entendre.", "On murmure qu'{il|elle} rêve de choses que d'autres préfèrent oublier." },
        note = { "Parfois, une voix murmure au fond de moi. Je l'écoute un moment, puis je la fais taire.", "La foi a un revers. Je l'ai regardé, et je ne peux plus faire comme si de rien n'était.", "La peur des autres, je la devine trop bien. Je ne sais pas toujours quoi en faire.", "Il y a en moi une part qui se méfie de tout, même de moi." },
        say = { { "Ça chuchote, des fois, là-haut. T'inquiète, je réponds pas.", "Il arrive qu'on me chuchote des choses. Je ne réponds pas toujours." }, { "Les rêves disent vrai, des fois. C'est bien ça le pire.", "Les rêves disent parfois la vérité. C'est bien là le pire." }, { "Tout le monde a un coin sombre. Moi, je visite le mien.", "Chacun a sa part d'ombre. Moi, je rends visite à la mienne." } },
        alone = {
            think = { { "incline la tête comme pour écouter une voix dans son dos", nil, nil, "head" }, { "fixe sans ciller sa propre ombre", nil, nil, "eyes" } },
            tend = { { "noue et dénoue un cordon noir autour de ses doigts", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} d'un hochement de tête très lent", nil, nil, "head" }, { "salue {target} d'un sourire sans desserrer les lèvres", nil, nil, "face" } },
            battle = { { "touche son front puis désigne {target} comme pour lui prêter sa volonté", nil, nil, "head hand" } },
        },
    },
    elements = {
        legend = { "{Il|Elle} parle au vent et au feu comme à de vieilles connaissances.", "On dit qu'il vaut mieux ne pas {le|la} fâcher quand le ciel est lourd." },
        note = { "L'orage ne m'obéit pas. Je demande, et parfois il consent.", "La terre, le feu, l'air : chacun a son humeur, et je tâche de la sentir avant d'appeler.", "Sous mes pieds, quelque chose de patient écoute.", "Quand le tonnerre roule, je lève la tête comme si l'on m'appelait." },
        say = { { "Les éléments, ça se commande pas. Ça se demande.", "On ne commande pas aux éléments : on leur demande." }, { "La terre, elle se presse jamais. Et elle tient.", "La terre ne se presse jamais, et pourtant elle tient." }, { "Le feu, faut lui parler poliment. Il est susceptible.", "Au feu, il faut parler poliment : il est susceptible." } },
        alone = {
            think = { { "pose une main à plat sur le sol comme pour l'écouter", nil, nil, "hand" }, { "tourne le visage pour sentir d'où vient le vent", "outdoors", nil, "face" } },
            tend = { { "frotte deux cailloux jusqu'à en tirer une étincelle", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} en abaissant la paume vers la terre avant de la relever", nil, nil, "hand" }, { "lève la main les doigts écartés pour saluer {target}", nil, nil, "hand" } },
            battle = { { "serre le poing puis l'ouvre vers {target} pour lui donner de l'élan", nil, nil, "hand" } },
        },
    },
    enhancement = {
        legend = { "{Il|Elle} va au contact sans hésiter, avec la fougue d'un orage.", "On raconte que ses coups ont le poids de la pierre et la vivacité de la foudre." },
        note = { "La foudre ne frappe pas de loin, elle tombe. C'est ainsi que je veux aller.", "Quand la force des éléments court dans mes bras, j'ai du mal à rester tranquille.", "J'ai besoin d'être au plus près. De loin, rien ne me paraît tout à fait réel.", "La pierre me prête son poids, le vent sa vitesse. À moi de ne rien gâcher." },
        say = { { "Moi, je règle ça de près. La foudre dans le bras, ça aide.", "Je préfère agir de près, avec la force de l'orage dans le bras." }, { "Le tonnerre, c'est bien. Au bout du poing, c'est mieux.", "Le tonnerre est une belle chose, surtout au bout du bras." }, { "Rester planté à regarder, c'est pas mon genre.", "Demeurer à l'écart à regarder n'est pas dans ma nature." } },
        alone = {
            think = { { "roule des épaules comme avant de se jeter en avant", nil, nil, "body" }, { "serre le poing en songeant à la foudre", nil, nil, "hand" } },
            tend = { { "étire longuement ses bras l'un après l'autre", nil, nil, "body" } },
        },
        toward = {
            greet = { { "frappe brièvement sa poitrine du poing en saluant {target}", nil, nil, "hand body" }, { "brandit un poing amical en guise de salut à {target}", nil, nil, "hand" } },
            battle = { { "fait jouer ses épaules et encourage {target} d'un hochement de tête", nil, nil, "body head" } },
        },
    },
    waters = {
        legend = { "{Il|Elle} apaise les plus agités comme l'eau fraîche calme une brûlure.", "On dit qu'auprès {de lui|d'elle}, les colères retombent comme la marée." },
        note = { "L'eau contourne ce qu'elle ne peut briser. J'ai encore à apprendre d'elle.", "Je pense mieux au bord d'une rivière, quand le courant couvre le reste.", "Les marées reprennent ce qu'elles apportent. Les peines aussi, je l'espère.", "Soigner, c'est rendre à chacun son courant, là où il s'était arrêté." },
        say = { { "Un coup d'eau fraîche, et ça repart. Je connais rien de mieux.", "Un peu d'eau fraîche, et tout repart. Je ne connais rien de mieux." }, { "Les rivières prennent leur temps et elles arrivent quand même.", "Les rivières prennent leur temps, et arrivent pourtant." }, { "Moi, je laisse couler. La colère finit par passer.", "Je laisse couler : la colère finit toujours par passer." } },
        alone = {
            think = { { "songe au bruit régulier des vagues", nil, nil, "head" }, { "fait rouler une goutte d'eau du bout du doigt", nil, nil, "hand" } },
            tend = { { "rince un linge à l'eau claire et le tord avec soin", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "dessine de la main une vague paisible pour saluer {target}", nil, nil, "hand" }, { "salue {target} en inclinant le buste avec souplesse", nil, nil, "body" } },
            battle = { { "fait un geste apaisant de la main à {target}", nil, nil, "hand" } },
        },
    },
    arcane = {
        legend = { "{Il|Elle} ne croit rien sans l'avoir vérifié, pas même les vieux maîtres.", "On raconte qu'{il|elle} peut oublier de manger pour finir une page." },
        note = { "Chaque signe doit tenir sa place. Un trait de travers, et tout le raisonnement boite.", "Ce qui m'échappe encore me pique au vif.", "La magie a ses règles. Je trouve à les démêler un plaisir que j'explique mal.", "J'ai relu trois fois la même ligne, et elle ne disait pas la même chose." },
        say = { { "Y a toujours une règle derrière ce qui a l'air magique.", "Il existe toujours une règle derrière ce qui paraît magique." }, { "Vérifie d'abord, lance après. Les sourcils te remercieront.", "Mieux vaut vérifier avant de lancer : les sourcils en dépendent." }, { "Une bonne question, ça m'empêche de dormir trois nuits.", "Une bonne question me prive volontiers de sommeil." } },
        alone = {
            think = { { "trace du doigt dans l'air le contour d'une rune", nil, nil, "hand" }, { "marmonne les termes d'une théorie inachevée", nil, nil, "voice" } },
            tend = { { "range ses plumes et ses encres une à une", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "lève un index savant pour saluer {target}", nil, nil, "hand" }, { "sort de ses pensées et salue poliment {target}", nil, nil, "head" } },
            battle = { { "compte jusqu'à trois sur ses doigts à l'intention de {target}", nil, nil, "hand" } },
        },
    },
    fire = {
        legend = { "{Il|Elle} ne tient guère en place, et ses idées prennent comme de l'amadou.", "On dit qu'{il|elle} s'enflamme vite, et qu'il vaut mieux ne pas {le|la} faire attendre." },
        note = { "Attendre m'est un supplice. Je préfère essayer et voir ce qui brûle.", "Une flamme qui grandit vite s'épuise vite. Je le sais, et je continue quand même.", "Le feu ne demande qu'à partir. Le plus dur est de le rappeler.", "Une idée me vient, et me voilà déjà debout." },
        say = { { "Pas le temps de traîner, moi : faut que ça avance.", "Je n'ai pas le temps de traîner, il faut que cela avance." }, { "Le froid, très peu pour moi. Vive une bonne flambée !", "Le froid n'est pas mon ami. Rien ne vaut une belle flambée." }, { "La patience ? J'ai essayé. C'était trop long.", "La patience ? J'ai essayé, mais c'était bien trop long." } },
        alone = {
            think = { { "pianote avec impatience sur sa propre manche", nil, nil, "hand" }, { "suit d'un regard brillant une flamme imaginaire", nil, nil, "eyes" } },
            tend = { { "secoue des traces de roussi sur sa manche", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "lance à {target} un salut vif et pressé", nil, nil, "voice" }, { "agite une main impatiente et joyeuse pour saluer {target}", nil, nil, "hand" } },
            battle = { { "trépigne d'impatience et encourage {target} du regard", nil, "mounted selftauren selfundead", "body eyes" } },
        },
    },
    frost = {
        legend = { "{Il|Elle} garde son calme quand les autres s'énervent, et cela finit par les gagner.", "On dit qu'{il|elle} parle peu, et jamais avant d'avoir réfléchi." },
        note = { "Le givre avance sans hâte et ne manque rien. Je voudrais agir comme lui.", "Sous la glace d'un lac, l'eau bouge encore. On me croit plus tranquille que je ne suis.", "Quand tout s'agite, je ralentis. C'est souvent là que je vois clair.", "J'aime la netteté des cristaux. Mes idées devraient toujours avoir ces arêtes." },
        say = { { "Moi, je m'affole pas. Ça n'a jamais rien fait avancer.", "Je garde mon calme. S'affoler n'a jamais rien fait avancer." }, { "La tête froide, c'est encore ce qui marche le mieux.", "La tête froide reste encore ce qui réussit le mieux." }, { "La colère, je la mets au frais. Elle se garde très bien.", "La colère, je la mets au frais. Elle s'y conserve fort bien." } },
        alone = {
            think = { { "songe à la netteté d'un cristal de givre", nil, nil, "head" }, { "demeure parfaitement immobile le regard clair", nil, nil, "eyes body" } },
            tend = { { "lisse sans hâte les plis de ses manches", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} d'un signe de tête mesuré", nil, nil, "head" }, { "lève posément la main pour saluer {target}", nil, nil, "hand" } },
            battle = { { "pose sur {target} un regard calme pour l'aider à garder la tête froide", nil, nil, "eyes" } },
        },
    },
    affliction = {
        legend = { "{Il|Elle} laisse le temps faire son œuvre, et ne presse jamais une vengeance.", "Ceux qui lui ont manqué de respect dorment mal, à ce qu'on murmure." },
        note = { "Un mal lent est le plus sûr. Je le regarde mûrir sans y toucher.", "Je n'ai pas besoin de hausser la voix. Une rancune bien gardée travaille seule.", "Ce qui ronge sans bruit ne se remarque que trop tard. J'aime cette discrétion.", "Tout finit par se flétrir. Je ne m'en attriste pas toujours." },
        say = { { "Le temps bosse pour moi. Je le laisse faire.", "Le temps travaille pour moi. Je le laisse faire." }, { "Rien ne presse. Ce qui doit pourrir pourrira.", "Rien ne presse : ce qui doit se gâter se gâtera." }, { "Une rancune, moi, ça se garde au sec et ça se soigne.", "Une rancune se garde avec soin, comme une bonne bouteille." } },
        alone = {
            think = { { "compte à voix basse des jours connus de nul autre", nil, nil, "voice" }, { "observe avec intérêt une tache de rouille", nil, nil, "eyes" } },
            tend = { { "range des bouts de chandelle noire dans un chiffon", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} d'un sourire patient et d'un signe de la main", nil, nil, "face hand" }, { "adresse à {target} une révérence lente et cérémonieuse", nil, "mounted", "head body" } },
            battle = { { "rejoint {target} avec le calme de qui ne se presse jamais", nil, "mounted", "body" } },
        },
    },
    demons = {
        legend = { "{Il|Elle} connaît le prix des marchés que d'autres n'osent pas même évoquer.", "On dit que sa volonté est de fer, et que rien ne {le|la} fait plier." },
        note = { "Un démon obéit tant que ma volonté ne fléchit pas. Je n'ai pas droit à la fatigue.", "Chaque marché cache une clause. Je la cherche avant de dire oui.", "Ce qui sert à contrecœur attend son heure. Je ne l'oublie pas.", "Je n'ai pas peur de ce qui murmure dans l'ombre. J'ai appris à lui répondre." },
        say = { { "Un marché, ça se lit deux fois. Trois, si l'autre sourit.", "Un marché se lit deux fois, et trois si l'autre partie sourit." }, { "C'est moi qui commande. Faut juste le rappeler souvent.", "C'est moi qui commande. Encore faut-il le rappeler souvent." }, { "Tout s'achète, mais regarde bien ce que tu donnes.", "Tout s'acquiert, pourvu qu'on sache ce que l'on cède." } },
        alone = {
            think = { { "pèse en silence les clauses d'un marché", nil, nil, "head" }, { "redresse le menton comme pour imposer sa volonté", nil, nil, "face" } },
            tend = { { "vérifie que ses sceaux de cire sont intacts", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} d'un hochement de tête sans baisser les yeux", nil, nil, "head eyes" }, { "ouvre la main vers {target} en signe d'accueil", nil, nil, "hand" } },
            battle = { { "redresse les épaules et jette un regard assuré à {target}", nil, nil, "body eyes" } },
        },
    },
    destruction = {
        legend = { "{Il|Elle} ne fait pas dans la demi-mesure : ce qui lui barre la route finit en cendres.", "On raconte qu'une lueur inquiétante passe dans ses yeux quand {il|elle} s'emporte." },
        note = { "Ce qui est trop fragile pour tenir doit tomber. Je n'y vois aucune cruauté.", "La puissance me démange. La retenir me demande plus d'effort que la lâcher.", "Devant un beau mur, je cherche malgré moi par où il céderait.", "La ruine va vite, bâtir est long. Je sais de quel côté je suis." },
        say = { { "Ce qui me gêne, je le réduis en cendres. Simple.", "Ce qui me gêne finit en cendres. C'est fort simple." }, { "Rien tient pour toujours, pas même les murailles.", "Rien ne tient éternellement, pas même les murailles." }, { "Ombre et feu, ça fait pas dans la dentelle.", "L'ombre et le feu ne font guère dans la délicatesse." } },
        alone = {
            think = { { "jauge du regard les alentours comme pour y trouver une faille", nil, nil, "eyes" }, { "fait craquer ses doigts avec un air sombre", nil, nil, "hand" } },
            tend = { { "essuie la suie au bout de ses doigts", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} d'un signe de tête franc et un peu brusque", nil, nil, "head" }, { "lève brusquement la main vers {target} pour {le|la} saluer", nil, nil, "hand" } },
            battle = { { "bombe le torse et lance à {target} un rire d'encouragement", nil, "selftauren selfundead", "body voice" } },
        },
    },
    balance = {
        legend = { "{Il|Elle} vit au rythme du ciel, et ne prend jamais plus qu'il ne faut.", "On raconte qu'{il|elle} sait dire la phase de la lune sans lever les yeux." },
        note = { "La lune et le soleil se cèdent la place sans querelle. Je les envie un peu.", "Ce que je prends à la terre, je tâche de le lui rendre.", "Trop de pluie ou trop peu, et tout dépérit. J'essaie de garder cette mesure en moi.", "Les étoiles ne se pressent pas. Quand j'y songe, mes soucis rapetissent." },
        say = { { "La nuit, le jour, chacun son tour. Ça me va.", "La nuit et le jour ont chacun leur tour. Cela me convient." }, { "Quand ça penche trop d'un côté, faut pas s'étonner que ça tombe.", "Ce qui penche trop d'un côté finit toujours par tomber." }, { "La lune, elle me fait plus d'effet que le meilleur tonneau.", "La lune me tourne la tête bien plus que le meilleur vin." } },
        alone = {
            think = { { "lève les yeux vers la lune", "outdoors night", nil, "face" }, { "songe à la ronde des saisons", nil, nil, "head" } },
            tend = { { "polit une pierre ronde ramassée au bord de l'eau", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} en levant un instant les yeux vers le ciel", "outdoors", nil, "eyes head" }, { "trace de la main un cercle paisible pour saluer {target}", nil, nil, "hand" } },
            battle = { { "signifie à {target} d'un air serein que tout ira comme il se doit", nil, nil, "face" } },
        },
    },
    feral = {
        legend = { "{Il|Elle} marche d'un pas souple et silencieux, à la manière des grands fauves.", "On dit qu'il passe parfois dans son regard quelque chose qui n'a rien de civilisé." },
        note = { "Le corps sait avant la tête. Je le laisse faire.", "Sous ma peau, quelque chose s'étire et voudrait courir.", "Entre quatre murs, je tourne en rond. Il me faut de la terre sous les pattes.", "La bête en moi ne ment pas sur ses envies. Je dois seulement choisir lesquelles suivre." },
        say = { { "Y a une bête en moi. Elle mord pas. Pas souvent.", "Il y a en moi une bête. Elle ne mord pas, ou rarement." }, { "Je le sens au nez avant de le voir, moi.", "Mon flair me renseigne souvent avant mes yeux." }, { "Une bonne course, ça remet les idées en place.", "Rien ne remet les idées en place comme une bonne course." } },
        alone = {
            think = { { "se redresse d'un coup comme un animal aux aguets", nil, nil, "head body" }, { "renifle l'air lentement sans un bruit", nil, nil, "face" } },
            tend = { { "se gratte derrière l'oreille avec un contentement de fauve", nil, nil, "hand head" } },
        },
        toward = {
            greet = { { "salue {target} en penchant la tête de côté d'un air curieux", nil, nil, "head face" }, { "hume l'air puis adresse un signe amical à {target}", nil, "selftauren selfundead", "face hand" } },
            battle = { { "pousse un grondement joyeux pour entraîner {target}", nil, nil, "voice" } },
        },
    },
    restoration = {
        legend = { "{Il|Elle} fait reverdir ce que d'autres ont abîmé, sans en tirer la moindre gloire.", "On dit que les jeunes plants prennent mieux quand {il|elle} s'en occupe." },
        note = { "On ne tire pas sur une pousse pour la faire grandir. Cela vaut pour les blessures.", "Une herbe entre deux pierres suffit à me redonner courage.", "Ce que je soigne ne me doit rien. Le voir reprendre me paie assez.", "Même sur une souche morte, quelque chose finit par verdir. Je tâche de m'en souvenir." },
        say = { { "Avec du temps, ça repousse. Presque toujours.", "Avec le temps, bien des choses repoussent." }, { "Même une plante qu'a l'air fichue, faut pas la jeter trop vite.", "Une plante qui semble perdue mérite encore un peu d'attention." }, { "J'aime mieux planter que couper. Question de goût.", "Je préfère planter que couper. C'est affaire de goût." } },
        alone = {
            think = { { "songe aux premiers bourgeons du printemps", nil, nil, "head" }, { "effrite un peu de terre entre ses doigts", "outdoors", nil, "hand" } },
            tend = { { "nettoie la terre restée sous ses ongles", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "salue {target} de la paume avec la douceur qu'on réserve aux jeunes pousses", nil, nil, "hand" }, { "offre à {target} un sourire paisible et un salut de la tête", nil, nil, "head face" } },
            battle = { { "encourage {target} d'un signe de tête et d'un regard attentif", nil, nil, "head eyes" } },
        },
    },
} })

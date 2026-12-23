local _, FRP = ...

-- What the character says of their own story, French: the drafts of the journal (Drafts.lua) and the allusions slipped
-- into the gestures (Generator.lua). First person. {lieu} is a place as the game writes it, article or not ("Les
-- Tarides", "Tanaris"): it stands alone, between two full stops. {Affaire} / {affaire} is a deed (matter in
-- Legend.lua), a noun phrase of any gender: nothing agrees with it, and nothing says
-- whether it was won, lost, happy or sad. A draft only says what the addon knows: no cause of death, no fight, no way back,
-- no first time, nobody's reaction.

---------------------------------------------------------------- Drafts, by event and tone

local drafts = {
death = {
    rustre = { "{lieu}. J'y suis mort[|e]. Ça fait mal, et après ça fait plus rien.", "Mort[|e]. {lieu}. On m'a renvoyé[|e], faut croire que j'étais de trop là-haut aussi.", "{lieu}. Ça s'est mal fini pour moi. Je m'en souviendrai.",
        "Bon. Je suis mort[|e], et me revoilà. {lieu}. On va pas en faire un fromage.", "{lieu}. La mort m'a eu[|e] cette fois. Elle m'a pas gardé[|e].", "{lieu}. Mort[|e], pas longtemps. Juste assez pour que ça m'agace." },
    noble = { "{lieu}. La mort m'y a pris[|e], puis rendu[|e]. Je n'en tire ni honte ni fierté.", "J'ai vu de près ce que chacun verra. {lieu}. Il m'est accordé un peu de temps encore.", "{lieu}. J'y suis tombé[|e]. Me relever fut plus difficile que de tomber.",
        "Je suis mort[|e] aujourd'hui. {lieu}. Que ceux qui prient pour moi continuent.", "{lieu}. Un instant, tout s'est tu. Je reprends la plume avec plus d'égards.", "On m'a rendu la vie. {lieu}. Je tâcherai d'en faire bon usage." },
    mysterious = { "{lieu}. J'y ai laissé la vie un moment. On me l'a rendue, à peine usée.", "De l'autre côté, il n'y a pas de bruit. {lieu}. Je connais mieux le chemin, à présent.", "{lieu}. Je suis mort[|e]. Qu'on ne me demande pas ce que j'ai vu.",
        "Quelqu'un, là-bas, a prononcé mon nom. {lieu}. Je n'ai pas répondu.", "{lieu}. J'ai cessé d'être, puis j'ai recommencé. La seconde fois est toujours étrange.", "J'ai traversé, et je suis revenu[|e]. {lieu}. Il manque un moment à cette journée." },
    jovial = { "{lieu}. J'y suis mort[|e] ! Rien de grave, me revoilà.", "Aujourd'hui, j'ai vu l'autre côté. {lieu}. L'accueil est un peu froid.", "{lieu}. Une mort, un retour, et mes genoux s'en plaignent encore.",
        "Note pour plus tard : éviter de mourir. {lieu}. C'est très surfait.", "{lieu}. Par terre tantôt, debout à présent. On ne s'ennuie jamais avec moi.", "J'ai failli ne pas finir cette page. {lieu}. Mais il en faut plus !" },
},
deaths = { -- several times the same day; {lieu}: the last one
    rustre = { "{lieu}. Mort[|e], encore. Ça commence à bien faire.", "Je suis mort[|e] plus d'une fois aujourd'hui. La dernière : {lieu}. Demain, je fais attention.", "{lieu}. Encore raté. Mes vieux os demandent grâce.", "Mauvaise journée pour rester en vie. {lieu}. J'insiste quand même." },
    noble = { "La mort m'a rappelé[|e] plusieurs fois aujourd'hui. {lieu}. Il y a là une leçon, que je n'ai pas encore comprise.", "{lieu}. Tombé[|e] de nouveau. La prudence m'a manqué, plus d'une fois.", "Plus d'une chute, aujourd'hui. {lieu}. J'écris ceci d'une main moins sûre.", "{lieu}. On me rend la vie plus souvent que je ne le mérite." },
    mysterious = { "{lieu}. Encore un aller-retour. De l'autre côté, on commence à me reconnaître.", "Trop de retours pour une seule journée. {lieu}. Quelque chose, là-bas, tient à moi.", "{lieu}. Je ne sais plus très bien combien de fois j'ai ouvert les yeux.", "La porte ne se referme plus tout à fait. {lieu}. Je l'entends grincer." },
    jovial = { "{lieu}. Encore mort[|e] ! À ce train, je vais demander un prix d'ami.", "Je suis tombé[|e], relevé[|e], retombé[|e]. {lieu}. Le milieu était très bien.", "{lieu}. J'ai mes habitudes dans l'au-delà, maintenant !", "On ne pourra pas dire que je n'ai pas essayé. {lieu}. Plusieurs fois, même." },
},
travel = { -- a region one hardly knows
    rustre = { "{lieu}. Je connais mal ce coin. Ça me change d'air.", "{lieu}. Du pays, encore du pays. Mes bottes tiennent.", "{lieu}. On verra bien ce qu'il y a derrière la colline.", "J'ai pris la route, et la route m'a mis[|e] là. {lieu}.", "{lieu}. Ça sent pas comme chez nous.",
        "{lieu}. Faut bien que quelqu'un aille voir.", "Des cailloux, un chemin, et moi dessus. {lieu}.", "{lieu}. Si c'est aussi mal fréquenté qu'on le dit, je vais me plaire." },
    noble = { "{lieu}. Me voici dans ces terres, et je tâche de les fouler avec égards.", "{lieu}. Un horizon de plus. J'aurais aimé le montrer aux miens.", "J'ai franchi une frontière aujourd'hui. {lieu}. J'ai hâte de voir si l'on m'a dit vrai.", "{lieu}. Que ces lieux me soient hospitaliers, et moi digne d'eux.",
        "La route m'a conduit[|e] ici. {lieu}. J'y entre l'esprit ouvert.", "{lieu}. Le monde est plus vaste que mes certitudes.", "J'inscris un nom sur ma carte. {lieu}. Puissé-je en rapporter autre chose que de la poussière.", "{lieu}. Je marche moins vite, pour mieux voir." },
    mysterious = { "{lieu}. Je connais mal ces lieux. Pourtant, quelque chose m'y attendait.", "{lieu}. Un nom de plus sur ma carte. Je ne dirai pas ce que j'ai noté à côté.", "{lieu}. Les chemins parlent, quand on prend le temps.", "Le vent a tourné quand j'ai passé la borne. {lieu}.",
        "{lieu}. J'ai rêvé de cet endroit, ou bien lui de moi.", "On m'avait prévenu[|e]. {lieu}. J'y suis donc allé[|e].", "{lieu}. Toute terre a un secret. Je suis patient[|e].", "Un oiseau m'a regardé[|e] entrer. {lieu}. Il n'a pas chanté." },
    jovial = { "{lieu} ! Si je ne me perds pas d'ici demain, ce sera un exploit.", "{lieu}. Tout y est à découvrir, sauf mes ampoules, que je connais déjà.", "Nouvelle contrée ! {lieu}. Je cherche d'abord l'auberge.", "{lieu}. J'ai pris le chemin le plus joli. On verra s'il mène quelque part !",
        "Me voilà loin ! {lieu}. Enfin, loin de quelque part.", "{lieu}. Je sens que je vais m'y faire des souvenirs.", "Un pas, puis un autre, et hop ! {lieu}.", "{lieu}. La carte disait tout droit. La carte ment." },
},
capital = { -- one's own side's
    rustre = { "{lieu}. Trop de monde, trop de bruit. Mais on y boit bien.", "{lieu}. J'ai marché droit devant. Je sens que je vais me perdre.", "{lieu}. Des détours, encore des détours, et toujours pas la sortie." },
    noble = { "{lieu}. Ces lieux ont vu passer plus grand que moi. J'ai baissé la voix.", "{lieu}. Tant de gens, et si peu qui se saluent.", "{lieu}. On y mesure ce que les nôtres savent bâtir, et ce qu'ils savent défendre." },
    mysterious = { "{lieu}. Dans une foule, personne ne regarde personne. C'est reposant.", "{lieu}. J'ai compté les portes. On ne sait jamais.", "{lieu}. Mille voix, et pas une qui dise la même chose." },
    jovial = { "{lieu} ! Des lumières, des marchands, et ma bourse qui tremble déjà.", "{lieu}. Je vais demander mon chemin à tout le monde. C'est ainsi qu'on se fait des amis !", "La grande ville ! {lieu}. J'ai mis ma chemise propre." },
},
home = { -- that of one's own people; it may not be the first time, nor where one was born
    rustre = { "{lieu}. Chez les miens. J'ai les épaules qui se desserrent.", "{lieu}. Ça sent comme chez moi. Je dirai pas quoi.", "{lieu}. Des têtes comme la mienne, y en a ici. Pauvres d'elles." },
    noble = { "{lieu}. Je marche parmi les miens, et je me tiens plus droit[|e].", "{lieu}. Tout ce que je défends au loin a ici un visage.", "{lieu}. Me voici chez les miens. J'ai ralenti le pas, sans savoir pourquoi." },
    mysterious = { "{lieu}. Les miens croient me connaître. Je les laisse croire.", "{lieu}. Chez les miens, on sait se taire. J'ai de qui tenir.", "{lieu}. Être parmi les siens, c'est encore une façon de passer [inaperçu|inaperçue]." },
    jovial = { "{lieu} ! Les miens, le bruit, les odeurs : tout y est.", "{lieu}. J'ai salué tout le monde, au cas où ce serait un cousin.", "{lieu} ! Ici, au moins, je devrais pouvoir commander sans montrer du doigt." },
},
enemy = { -- a capital of the other side
    rustre = { "{lieu}. Je suis entré[|e] chez eux. J'ai pas l'air d'ici.", "{lieu}. J'ai vu leur ville de près. Je vais pas traîner." },
    noble = { "{lieu}. J'ai marché chez l'ennemi. Il y a là des gens qui vivent, qui achètent, qui se parlent.", "{lieu}. J'ai vu leur cité de mes yeux. Je les combattrai sans plus les croire si différents." },
    mysterious = { "{lieu}. J'y suis entré[|e]. Que ceci reste entre cette page et moi.", "{lieu}. Leurs gardes regardent les portes. Ils devraient regarder les ombres." },
    jovial = { "{lieu} ! Je n'étais pas invité[|e], et je suis venu[|e] quand même.", "{lieu}. Très belle ville. Je doute qu'on m'y garde une chambre." },
},
met = { -- one player with whom gestures went both ways
    rustre = { "Croisé {noms}. Quelqu'un de correct. Ça change.", "{noms}. On s'est fait signe, on s'est compris. J'en demande pas plus.", "Un nom à retenir : {noms}. J'en retiens pas beaucoup.", "{noms}. Je dirais pas non à une chope, la prochaine fois." },
    noble = { "J'ai échangé quelques politesses avec {noms}. Le monde en est un peu moins rude.", "{noms} : un nom que je tâcherai de ne pas oublier.", "Un geste, un regard, et la route paraît moins longue. Merci à {noms}.", "J'ai croisé {noms}. La courtoisie n'est pas morte." },
    mysterious = { "{noms}. Nos chemins se sont touchés. Ce n'est jamais pour rien.", "J'ai croisé {noms}. Un geste en dit plus long qu'une lettre.", "{noms}. Je note ce nom à l'encre, et le reste de mémoire.", "Quelqu'un m'a vu[|e], aujourd'hui. {noms}. C'est assez rare pour l'écrire." },
    jovial = { "Rencontré {noms} ! Voilà comment une journée devient une bonne journée.", "{noms} : à inviter dès que j'aurai une table. Et des chaises.", "J'ai croisé {noms}, et tous mes gestes ont été compris. Presque tous.", "{noms} ! Encore un nom pour ma liste des gens à saluer de loin." },
},
met_many = {
    rustre = { "Vu du monde, aujourd'hui : {noms}. Je vais finir par devenir aimable.", "{noms}. Plus d'une rencontre dans la journée. Faudrait pas que ça devienne une habitude.", "Des têtes : {noms}. Pas une à jeter." },
    noble = { "Belles rencontres aujourd'hui : {noms}. Que la route leur soit douce.", "{noms}. Autant de visages, autant de raisons de tenir bon.", "J'ai croisé des gens de bien : {noms}. Je m'endormirai plus [léger|légère]." },
    mysterious = { "{noms}. J'écris ces noms pour m'en souvenir. Ou pour qu'on les retrouve.", "Des visages, aujourd'hui : {noms}. L'un d'eux comptera. Je ne sais pas encore lequel.", "{noms}. Les fils se croisent. Le motif viendra plus tard." },
    jovial = { "Quelle compagnie, aujourd'hui ! {noms}. Et je n'avais même pas brossé mes bottes.", "{noms} : et dire que je sortais seulement prendre l'air !", "Une journée à saluer tout le monde : {noms} ! J'adore ces journées-là." },
},
companion = { -- someone one keeps meeting
    rustre = { "{noms}, encore. À force, ça ressemble à de l'amitié. Je dirai rien.", "Toujours content[|e] de retrouver {noms}. Mais ça, je l'écris, je le dis pas.", "Revu {noms}. Y a des têtes auxquelles on s'habitue." },
    noble = { "{noms} : je puis désormais parler d'amitié, je crois.", "Nos routes se rejoignent toujours. J'ai appris à guetter {noms} au bord du chemin.", "J'ai retrouvé {noms}. Il est des présences qui valent un toit." },
    mysterious = { "{noms}, de nouveau. Le hasard n'insiste pas à ce point.", "J'ai su que {noms} viendrait avant de lever les yeux. C'est un signe.", "{noms}. Je commence à croire que nous suivons la même étoile." },
    jovial = { "{noms}, toujours {noms} ! Si ce n'est pas de l'amitié, c'est très bien imité.", "J'ai retrouvé {noms}. On va finir par nous croire de la même famille.", "Encore {noms} ! Le monde est petit, et c'est tant mieux." },
},
deed = {
    rustre = { "{Affaire}. Une sacrée histoire. Je vais m'asseoir un moment.", "Une histoire de plus derrière moi : {affaire}. Je boirai à ça.", "{Affaire}. On en parlera au comptoir, et j'en rajouterai un peu.", "J'écris ça tant que je m'en souviens : {affaire}.", "{Affaire}. Voilà. Ça s'écrit vite. Le reste, je le garde.",
        "Pas besoin d'en faire des pages. {Affaire}. Ceux qui savent, savent.", "Ma mère m'aurait demandé ce que j'avais fait de beau. {Affaire}.", "{Affaire}. Je relirai ça quand je serai [vieux|vieille]. Ou calme." },
    noble = { "{Affaire}. J'ai pris ma part dans cette histoire. D'autres jugeront.", "Ce jour gardera pour moi un nom : {affaire}.", "{Affaire}. Si l'on s'en souvient, que ce soit sans m'embellir.", "Je consigne ici ce que je n'ai pas envie d'oublier : {affaire}.", "{Affaire}. Il me faudra du temps pour savoir ce que j'en pense.",
        "Une page se tourne, et elle porte ce titre : {affaire}.", "{Affaire}. J'ai fait de mon mieux, ce qui n'est pas toujours assez, mais c'est tout ce que j'ai.", "Que mes enfants, si j'en ai, lisent un jour ceci : {affaire}." },
    mysterious = { "{Affaire}. On racontera la fin. Je garde le début.", "Cela, je ne l'écrirai qu'une fois : {affaire}.", "{Affaire}. Une porte s'est fermée. J'en ai entendu une autre s'ouvrir.", "Il y aura plusieurs versions de cette histoire. {Affaire}. La mienne n'est pas la plus rassurante.", "{Affaire}. La page d'avant, je la tais.",
        "On me demandera où j'étais. {Affaire}. Je répondrai : ailleurs.", "Quelques mots suffisent à qui sait lire. {Affaire}.", "{Affaire}. Ce n'était pas dans mes rêves. Ou presque pas." },
    jovial = { "{Affaire} ! Et j'ai encore tous mes doigts.", "À raconter dès demain, avec les gestes : {affaire} !", "{Affaire}. J'ai déjà trouvé la première phrase, celle qui fait taire toute la tablée.", "Cher carnet, assieds-toi. {Affaire} !", "{Affaire} ! Je l'écris en grand, pour le retrouver plus vite.",
        "Il faudra que quelqu'un en fasse une chanson : {affaire} !", "Encore une journée qui ne ressemble pas à la veille. {Affaire} !", "{Affaire}. Et dire que ce matin, je cherchais mes chaussettes !" },
},
craft = {
    rustre = { "Mes mains savent enfin faire ce que je leur demande. À peu près.", "J'ai la main plus sûre qu'avant. Il était temps.", "Je me débrouille mieux qu'avant. Je le dis ici, pas ailleurs." },
    noble = { "Mes mains savent un peu mieux leur métier. J'y mets le temps qu'il faut.", "J'ai fait un pas de plus dans mon métier. Je remercie ceux qui me l'ont appris.", "La patience finit par se voir dans l'ouvrage." },
    mysterious = { "Mes mains travaillent seules, à présent. Je les regarde faire.", "J'ai trouvé un tour de main que personne ne m'a montré. Je ne le montrerai pas non plus.", "Le métier a ses secrets. J'en ai un de plus." },
    jovial = { "Je progresse : mes mains ne me trahissent presque plus.", "J'ai fait du beau travail ! J'ai vérifié deux fois que c'était bien moi.", "Encore un peu, et l'on dira que je sais ce que je fais !" },
},
faction = {
    rustre = { "Y a des gens qui me font confiance, maintenant. Va falloir que je me tienne.", "On retient mon nom, là-bas. Ça se fête.", "On me regarde moins de travers, là-bas. Ça me change." },
    noble = { "On m'accorde une confiance que je n'avais pas demandée. Je tâcherai de la mériter.", "Des portes s'ouvrent devant moi. J'essaie d'en rester digne.", "On me compte parmi les amis. C'est un mot que je ne prends pas à la légère." },
    mysterious = { "On me connaît, désormais. Il faudra marcher plus doucement.", "Certains me comptent parmi les leurs. Moi aussi, je sais qui sont les miens.", "Mon nom circule. Je préférais le silence, mais il a son prix." },
    jovial = { "On m'appelle par mon prénom ! Il ne me manque plus qu'une statue.", "On me reconnaît de loin ! C'est la démarche, je crois.", "J'ai des amis en plus, et des tournées à payer en proportion !" },
},
war = {
    rustre = { "J'ai croisé ceux d'en face plus d'une fois. Ils se souviendront de ma tête.", "Encore de la bagarre avec ceux d'en face. Ils tiennent bien, faut le reconnaître." },
    noble = { "J'ai combattu l'ennemi. J'aurais préféré lui parler.", "La guerre m'a encore appelé[|e]. J'ai répondu, sans joie." },
    mysterious = { "L'ennemi connaît mon nom, à présent. C'est une arme à double tranchant.", "J'ai vu la peur dans le camp d'en face. Je l'avais déjà vue dans le nôtre." },
    jovial = { "Rencontre animée avec ceux d'en face ! On ne s'est pas quittés bons amis.", "Ceux d'en face ont du souffle. Moi aussi, heureusement !" },
},
-- The first page, before anything is written: opening, people, craft (when there is one), deeds (when there are some), end.
opening = {
    rustre = { "Bon. Un carnet. Je m'appelle {moi}, et j'écris comme je parle : fort, et un peu de travers.", "On m'a dit d'écrire, alors j'écris. {moi}. Voilà déjà un mot de fait." },
    noble = { "Moi, {moi}, j'ouvre ce carnet pour ne rien devoir à l'oubli.", "Que ces pages me soient un miroir fidèle. Je me nomme {moi}." },
    mysterious = { "Si vous lisez ceci, c'est que je l'ai voulu, ou que je ne suis plus là. On m'appelle {moi}.", "Première page. On devrait toujours commencer par la deuxième. Mon nom est {moi}, du moins ici." },
    jovial = { "Cher carnet, enchanté[|e] ! Moi, c'est {moi}. Nous allons beaucoup nous amuser.", "Bonjour, carnet ! Je m'appelle {moi}, et je promets de n'exagérer qu'un peu." },
},
closing = {
    rustre = { "Voilà. Le reste, on verra bien.", "Bon, assez écrit. J'ai une crampe." },
    noble = { "Que les pages qui suivent me trouvent digne, ou du moins sincère.", "Le reste appartient à la route." },
    mysterious = { "Le reste n'est pas encore arrivé.", "J'en ai déjà trop dit." },
    jovial = { "La suite au prochain feu de camp !", "Et ce n'est que le début, carnet !" },
},
done = { -- what is behind; {affaires}: one to three deeds
    rustre = { "J'ai déjà de la route derrière moi : {affaires}." },
    noble = { "J'ai déjà vécu ce qui mérite d'être noté : {affaires}." },
    mysterious = { "On raconte déjà des choses sur moi : {affaires}. Tout n'est pas faux." },
    jovial = { "J'ai déjà de quoi tenir une soirée : {affaires} !" },
},
people = { -- by race, the same in every tone
    Dwarf = { "Je suis de Khaz Modan, où l'on naît la chope dans une main et le marteau dans l'autre." },
    Gnome = { "Je suis de Gnomeregan, ou de ce qu'il en reste." },
    NightElf = { "J'ai grandi sous les arbres de Kalimdor, et j'ai longtemps cru qu'il n'y avait rien d'autre." },
    Human = { "Je suis du royaume de Hurlevent, celui qu'on a rebâti pierre par pierre." },
    Orc = { "Je suis de Durotar, où la terre est dure et la parole courte." },
    Troll = { "Je suis Sombrelance, des îles, et la mer me manque." },
    Tauren = { "Je suis de Mulgore, où l'herbe est haute, et les anciens, patients." },
    Scourge = { "J'ai eu une autre vie. Celle-ci a commencé dans la terre, du côté de Tirisfal." },
    Skyborne = { "Je viens de Zéphras, et je trouve encore le sol bien bas." },
},
trade = { -- by skill line
    [164] = { "La forge me tient chaud et me vide la tête." }, [186] = { "Je connais le bruit que fait un bon filon." }, [182] = { "Je ramasse des herbes, et je sais presque toujours lesquelles." },
    [393] = { "Mon couteau sait lever une peau proprement." }, [171] = { "Mes fioles sentent fort, mais elles tiennent leurs promesses." }, [333] = { "Il m'arrive de lier un peu de lumière à un morceau d'acier." },
    [202] = { "Je bricole, et parfois cela marche du premier coup." }, [165] = { "Mes mains sentent le cuir, et je m'y suis fait[|e]." }, [197] = { "Je couds mieux que je ne parle." },
    [185] = { "Je sais faire un repas de presque rien." }, [129] = { "J'ai appris à panser les plaies, à force d'en voir." }, [356] = { "Quand tout va mal, je vais pêcher." },
},
}

---------------------------------------------------------------- Allusions: a deed slipped into what one says

-- By tone, for the greetings and reunions, then for the toasts.
local allusions = {
greet = {
    rustre = { "{Affaire}, tu connais ? Moi, un peu trop bien.", "Faudra que je te raconte un truc : {affaire}.", "J'ai pas oublié, moi : {affaire}.", "Tu tombes bien, je pensais à un truc. {Affaire}.", "{Affaire} ? Me demande pas. Ou alors, paie à boire.", "Y a des histoires qui collent aux bottes. {Affaire}, par exemple." },
    noble = { "Vous ai-je déjà parlé de cela ? {Affaire}.", "Je pense souvent à cela : {affaire}.", "Pardonnez-moi, un souvenir me revient : {affaire}.", "Certains jours pèsent plus que d'autres. Le mien tient en peu de mots : {affaire}.", "On me demande souvent de raconter cela : {affaire}.", "Un jour, si vous avez le temps, je vous conterai une histoire : {affaire}." },
    mysterious = { "{Affaire}. On vous a menti sur la fin.", "On m'interroge encore là-dessus : {affaire}. Je réponds autre chose.", "Avez-vous entendu une histoire, ces temps-ci ? {Affaire}, par exemple ?", "Vous alliez me poser la question. {Affaire}. Ne le faites pas.", "{Affaire}. Ne cherchez pas mon nom dans cette histoire. Il y est.", "Certains souvenirs me suivent de près. {Affaire}, surtout." },
    jovial = { "Il faut que je vous raconte ! {Affaire} ! Quelle histoire !", "Vous voulez une histoire ? J'en ai une : {affaire} !", "{Affaire}, ça vous parle ? J'en fais encore des rêves !", "Devinez à quoi je pensais ! {Affaire} !", "J'ai une histoire toute prête, et je ne la raconte pas à tout le monde : {affaire} !", "{Affaire} ! Voilà, c'est dit, maintenant vous voulez la suite !" },
},
toast = {
    rustre = { "Je bois à un souvenir : {affaire}.", "{Affaire}. Rien que d'y penser, j'ai soif.", "Celle-là, c'est pour une vieille histoire. {Affaire}.", "Bois un coup, que je te raconte : {affaire}." },
    noble = { "Ce verre est pour un souvenir : {affaire}.", "{Affaire}. Buvons à ceux qui s'en souviennent.", "Permettez-moi de lever ce verre à une page tournée : {affaire}.", "Il est des jours qu'on ne fête pas, mais auxquels on boit. {Affaire}." },
    mysterious = { "{Affaire}. Buvons, et n'en parlons plus.", "Je bois à ce qu'on ne raconte pas. {Affaire}, entre autres.", "Une gorgée pour l'oubli. {Affaire}. Non, rien d'oublié. Une autre.", "Ce verre a une histoire. {Affaire}. Vous n'aurez que le verre." },
    jovial = { "À mes vieilles histoires ! {Affaire}, tiens, pour commencer !", "Je lève mon verre à un sacré souvenir : {affaire} !", "Remplissez, c'est une longue histoire : {affaire} !", "{Affaire} ! Si cela ne mérite pas un verre, je ne m'y connais pas !" },
},
}

FRP.addLanguage("fr", { drafts = drafts, allusions = allusions })

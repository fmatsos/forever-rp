local _, FRP = ...

-- What the character says of their own story, French: the drafts of the journal (Drafts.lua) and the allusions slipped
-- into the gestures (Generator.lua). First person. {lieu} is a place as the game writes it, article or not ("Les
-- Tarides", "Tanaris"): it stands alone, between two full stops. {Affaire} / {affaire} is a deed (fact.matter in
-- Deeds.lua), a noun phrase of any gender: nothing agrees with it.

---------------------------------------------------------------- Drafts, by event and tone

FRP.DRAFTS = { fr = {
death = {
    rustre = { "{lieu}. J'y suis mort[|e]. Ça fait mal, et après ça fait plus rien.", "Mort[|e]. {lieu}. On m'a renvoyé[|e], faut croire que j'étais de trop là-haut aussi.", "{lieu}. J'ai cogné moins fort que l'autre. Je m'en souviendrai." },
    noble = { "{lieu}. La mort m'y a pris[|e], puis rendu[|e]. Je n'en tire ni honte ni fierté.", "J'ai vu de près ce que chacun verra. {lieu}. Il m'est accordé un peu de temps encore.", "{lieu}. J'y suis tombé[|e]. Me relever fut plus difficile que de tomber." },
    mysterious = { "{lieu}. J'y ai laissé mon corps un moment. Il m'attendait au retour.", "De l'autre côté, il n'y a pas de bruit. {lieu}. Je connais mieux le chemin, à présent.", "{lieu}. Je suis mort[|e]. Qu'on ne me demande pas ce que j'ai vu." },
    jovial = { "{lieu}. J'y suis mort[|e] ! Rien de grave, me revoilà.", "Aujourd'hui, j'ai visité le cimetière. {lieu}. Le service est rapide, l'accueil un peu froid.", "{lieu}. Une petite mort, un long retour à pied, et mes bottes s'en plaignent encore." },
},
deaths = { -- several times the same evening; {lieu}: the last one
    rustre = { "{lieu}. Mort[|e], encore. J'ai arrêté de compter.", "Je suis mort[|e] plus d'une fois aujourd'hui. La dernière : {lieu}. Demain, je cogne en premier." },
    noble = { "La mort m'a rappelé[|e] plusieurs fois aujourd'hui. {lieu}. Il y a là une leçon, que je n'ai pas encore comprise.", "{lieu}. Tombé[|e] de nouveau. La persévérance a ses limites, et je les ai rencontrées." },
    mysterious = { "{lieu}. Encore un aller-retour. De l'autre côté, on commence à me reconnaître.", "Trop de retours pour une seule journée. {lieu}. Quelque chose, là-bas, tient à moi." },
    jovial = { "{lieu}. Encore mort[|e] ! À ce train, je vais demander une chambre au cimetière.", "Je suis tombé[|e], relevé[|e], retombé[|e]. {lieu}. Le milieu était très bien." },
},
travel = { -- a region walked through for the first time
    rustre = { "{lieu}. Jamais mis les pieds là avant. Ça sent pas comme chez nous.", "{lieu}. Du pays, encore du pays. Mes bottes tiennent.", "{lieu}. J'ai regardé, j'ai grogné, j'ai continué." },
    noble = { "{lieu}. Je découvre ces terres, et je tâche de les fouler avec égards.", "{lieu}. Un horizon de plus. J'aurais aimé le montrer aux miens.", "J'ai franchi une frontière aujourd'hui. {lieu}. Rien n'y ressemble à ce qu'on m'en avait dit." },
    mysterious = { "{lieu}. Je n'y étais jamais venu[|e]. Pourtant, quelque chose m'y attendait.", "{lieu}. Un nom de plus sur ma carte. Je ne dirai pas ce que j'ai noté à côté.", "{lieu}. Les chemins parlent, quand on les prend pour la première fois." },
    jovial = { "{lieu} ! Première visite, et je n'ai perdu qu'une demi-heure et mon chemin.", "{lieu}. Tout y est nouveau, sauf mes ampoules.", "Nouvelle contrée, nouvelles auberges ! {lieu}. Je commence par les auberges." },
},
capital = { -- one's own side's: nothing says it is the first time
    rustre = { "{lieu}. Trop de monde, trop de bruit. Mais on y boit bien.", "{lieu}. J'ai marché droit devant, et je me suis perdu[|e] quand même." },
    noble = { "{lieu}. Ces murs ont vu passer plus grand que moi. J'ai baissé la voix.", "{lieu}. Tant de gens, et si peu qui se saluent." },
    mysterious = { "{lieu}. Dans une foule, personne ne regarde personne. C'est reposant.", "{lieu}. J'ai compté les portes, puis les fenêtres. On ne sait jamais." },
    jovial = { "{lieu} ! Des lumières, des marchands, et ma bourse qui maigrit à vue d'œil.", "{lieu}. J'ai demandé mon chemin à dix personnes, et je me suis fait dix amis." },
},
enemy = { -- a capital of the other side
    rustre = { "{lieu}. Je suis entré[|e] chez eux. Ils ont pas aimé.", "{lieu}. J'ai vu leurs murs de près. J'ai couru aussi." },
    noble = { "{lieu}. J'ai marché chez l'ennemi. Il y a là des enfants, des boutiques, du linge aux fenêtres.", "{lieu}. J'ai vu leur cité de mes yeux. Je les combattrai sans plus les croire si différents." },
    mysterious = { "{lieu}. J'y suis entré[|e]. Que ceci reste entre cette page et moi.", "{lieu}. Leurs gardes regardent les portes. Ils devraient regarder les ombres." },
    jovial = { "{lieu} ! Je n'étais pas invité[|e], et on me l'a fait savoir de toutes les façons.", "{lieu}. Très belle ville. Accueil épouvantable." },
},
met = { -- one player with whom gestures went both ways
    rustre = { "Croisé {noms}. Du monde correct. Ça change.", "{noms}. On s'est salués, on s'est compris. J'en demande pas plus." },
    noble = { "J'ai échangé quelques politesses avec {noms}. Le monde en est un peu moins rude.", "{noms} : un nom que je tâcherai de ne pas oublier." },
    mysterious = { "{noms}. Nos chemins se sont touchés. Ce n'est jamais pour rien.", "J'ai croisé {noms}. Un regard en dit plus long qu'une lettre." },
    jovial = { "Rencontré {noms} ! Voilà comment une journée devient une bonne journée.", "{noms} : à inviter dès que j'aurai une table. Et des chaises." },
},
met_many = {
    rustre = { "Vu du monde, aujourd'hui : {noms}. J'ai la mâchoire fatiguée, à force d'être aimable.", "{noms}. Ça fait beaucoup de saluts pour une seule journée." },
    noble = { "Belles rencontres aujourd'hui : {noms}. Que la route leur soit douce.", "{noms}. Autant de visages, autant de raisons de tenir bon." },
    mysterious = { "{noms}. J'écris ces noms pour m'en souvenir. Ou pour qu'on les retrouve.", "Des visages, aujourd'hui : {noms}. L'un d'eux comptera. Je ne sais pas encore lequel." },
    jovial = { "Quelle compagnie, aujourd'hui ! {noms}. J'ai agité la main jusqu'à la crampe.", "{noms} : et dire que je sortais seulement prendre l'air !" },
},
companion = { -- someone one keeps meeting
    rustre = { "{noms}, encore. À force, ça ressemble à de l'amitié. Je dirai rien.", "Toujours content[|e] de retrouver {noms}. Mais ça, je l'écris, je le dis pas." },
    noble = { "{noms} : je puis désormais parler d'amitié, je crois.", "Nos routes se rejoignent toujours. J'ai appris à compter sur {noms}." },
    mysterious = { "{noms}, de nouveau. Le hasard n'insiste pas à ce point.", "Je reconnais le pas de {noms} avant de lever les yeux. C'est un signe." },
    jovial = { "{noms}, toujours {noms} ! Si ce n'est pas de l'amitié, c'est très bien imité.", "J'ai retrouvé {noms}. On va finir par nous croire de la même famille." },
},
deed = {
    rustre = { "{Affaire} : c'est fait. J'ai mal partout, mais c'est fait.", "Une bonne chose de réglée : {affaire}. Je boirai à ça.", "{Affaire}. On en parlera au comptoir, et j'en rajouterai un peu." },
    noble = { "{Affaire}. J'ai fait ce qui devait l'être, et je dors en paix.", "Ce jour gardera pour moi un nom : {affaire}.", "{Affaire}. Qu'on s'en souvienne, moins pour moi que pour ceux qui attendaient." },
    mysterious = { "{Affaire}. On racontera la fin. Je garde le début.", "C'est terminé : {affaire}. J'ai brûlé mes notes, sauf celle-ci.", "{Affaire}. Une porte s'est fermée. J'en ai entendu une autre s'ouvrir." },
    jovial = { "{Affaire} ! J'y étais, j'en suis sorti[|e], et j'ai encore tous mes doigts.", "À raconter dès demain, avec les gestes : {affaire} !", "{Affaire}. Les gens vont me payer à boire pendant une semaine." },
},
craft = {
    rustre = { "Mes mains savent enfin faire ce que je leur demande. À peu près.", "On m'a dit que mon travail tenait debout. J'ai répondu qu'il valait mieux." },
    noble = { "Mon ouvrage commence à me ressembler. J'y mets le temps qu'il faut.", "On a loué mon travail, aujourd'hui. J'ai remercié ceux qui me l'ont appris." },
    mysterious = { "Mes mains travaillent seules, à présent. Je les regarde faire.", "J'ai trouvé un tour de main que personne ne m'a montré. Je ne le montrerai pas non plus." },
    jovial = { "Mon travail plaît ! J'ai vérifié deux fois qu'on parlait bien du mien.", "Je progresse : cette fois, rien n'a brûlé." },
},
faction = {
    rustre = { "Y a des gens qui me font confiance, maintenant. Va falloir que je me tienne.", "On m'a appelé[|e] par mon nom, et sans soupirer. Ça se fête." },
    noble = { "On m'accorde une confiance que je n'avais pas demandée. Je tâcherai de la mériter.", "Des portes s'ouvrent devant moi. J'essaie d'en rester digne." },
    mysterious = { "On me laisse passer, désormais. On ne m'a pas demandé pourquoi je venais.", "Certains me comptent parmi les leurs. Je compte aussi, de mon côté." },
    jovial = { "On me garde une chaise ! Il ne me manque plus que la table.", "On m'a reconnu[|e], salué[|e], et presque applaudi[|e]. Presque." },
},
war = {
    rustre = { "J'ai croisé ceux d'en face. Ils se souviendront de ma tête.", "Encore de la bagarre avec ceux d'en face. Ils tiennent bien, faut le reconnaître." },
    noble = { "J'ai combattu l'ennemi aujourd'hui. J'aurais préféré lui parler.", "La guerre m'a encore appelé[|e]. J'ai répondu, sans joie." },
    mysterious = { "L'ennemi connaît mon nom, à présent. C'est une arme à double tranchant.", "J'ai vu la peur dans le camp d'en face. Je l'avais déjà vue dans le nôtre." },
    jovial = { "Rencontre animée avec ceux d'en face ! On ne s'est pas quittés bons amis.", "Ceux d'en face courent vite. Moi aussi, heureusement." },
},
-- The first page, before anything is written: opening, people, craft (when there is one), deeds (when there are some), end.
opening = {
    rustre = { "Bon. Un carnet. Je m'appelle {moi}, et j'écris comme je cogne : fort, et un peu de travers." },
    noble = { "Moi, {moi}, j'ouvre ce carnet pour ne rien devoir à l'oubli." },
    mysterious = { "Si vous lisez ceci, c'est que je l'ai voulu, ou que je ne suis plus là. On m'appelle {moi}." },
    jovial = { "Cher carnet, enchanté[|e] ! Moi, c'est {moi}. Nous allons beaucoup nous amuser." },
},
closing = {
    rustre = { "Voilà. Le reste, on verra bien." },
    noble = { "Que les pages qui suivent me trouvent droit[|e], ou du moins sincère." },
    mysterious = { "Le reste n'est pas encore arrivé." },
    jovial = { "La suite au prochain feu de camp !" },
},
done = { -- what is behind; {affaires}: two or three deeds
    rustre = { "J'ai déjà quelques histoires derrière moi : {affaires}." },
    noble = { "J'ai déjà vécu ce qui mérite d'être noté : {affaires}." },
    mysterious = { "On raconte déjà des choses sur moi : {affaires}. Tout n'est pas faux." },
    jovial = { "J'ai déjà de quoi tenir une soirée : {affaires} !" },
},
people = { -- by race, the same in every tone
    Dwarf = { "Je suis de Khaz Modan, où l'on naît la chope dans une main et le marteau dans l'autre." },
    Gnome = { "Je suis de Gnomeregan, ou de ce qu'il en reste." },
    NightElf = { "J'ai grandi sous les arbres de Kalimdor, et j'ai longtemps cru qu'il n'y avait rien d'autre." },
    Human = { "Je suis du royaume de Hurlevent, celui qu'on a rebâti pierre par pierre." },
    Orc = { "Je suis de la Horde de Durotar, où la terre est dure et la parole courte." },
    Troll = { "Je suis Sombrelance, des îles, et la mer me manque." },
    Tauren = { "Je suis de Mulgore, où l'herbe est haute et les anciens patients." },
    Scourge = { "J'ai eu une autre vie. Celle-ci a commencé dans la terre, du côté de Tirisfal." },
    Skyborne = { "Je viens de Zéphras, et je trouve encore le sol bien bas." },
},
trade = { -- by skill line
    [164] = { "La forge me tient chaud et me vide la tête." }, [186] = { "Je connais le bruit que fait un bon filon." }, [182] = { "Je ramasse des herbes, et je sais presque toujours lesquelles." },
    [393] = { "Mon couteau sait lever une peau proprement." }, [171] = { "Mes fioles sentent fort, mais elles tiennent leurs promesses." }, [333] = { "Il m'arrive de lier un peu de lumière à un morceau d'acier." },
    [202] = { "Je bricole, et parfois cela marche du premier coup." }, [165] = { "Mes mains sentent le cuir, et je m'y suis fait[|e]." }, [197] = { "Je couds mieux que je ne parle." },
    [185] = { "Je sais faire un repas de presque rien." }, [129] = { "J'ai appris à panser les plaies, à force d'en voir." }, [356] = { "Quand tout va mal, je vais pêcher." },
},
} }

---------------------------------------------------------------- Allusions: a deed slipped into what one says

-- By tone, for the greetings and reunions, then for the toasts.
FRP.ALLUSIONS = { fr = {
greet = {
    rustre = { "{Affaire}, tu connais ? J'y étais.", "Faudra que je te raconte un truc : {affaire}.", "J'ai connu pire : {affaire}." },
    noble = { "On vous a peut-être parlé de moi. {Affaire}, cela vous dit quelque chose ?", "Je pense souvent à cela : {affaire}.", "Vous me trouvez l'air las ? {Affaire}, voilà ce qui m'est resté." },
    mysterious = { "{Affaire}. On vous a menti sur la fin.", "On m'interroge encore là-dessus : {affaire}. Je réponds autre chose.", "Avez-vous entendu une histoire, ces temps-ci ? {Affaire}, par exemple ?" },
    jovial = { "Je vous ai raconté ? {Affaire} ! Quelle histoire !", "Demandez-moi donc mon meilleur souvenir : {affaire} !", "{Affaire}, ça vous parle ? J'en fais encore des rêves !" },
},
toast = {
    rustre = { "Je bois à un souvenir : {affaire}.", "{Affaire}. Rien que d'y penser, j'ai soif." },
    noble = { "Ce verre est pour un souvenir : {affaire}.", "{Affaire}. Buvons à ceux qui y étaient." },
    mysterious = { "{Affaire}. Buvons, et n'en parlons plus.", "Je bois à ce qu'on ne raconte pas. {Affaire}, entre autres." },
    jovial = { "À mes vieilles histoires ! {Affaire}, tiens, pour commencer !", "Je lève mon verre à une folie : {affaire} !" },
},
} }

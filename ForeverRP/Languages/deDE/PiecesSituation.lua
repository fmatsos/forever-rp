local _, FRP = ...

-- German (deDE): pieces that suit the moment (weather, gear worn, a fight just over, a return from the dead), written in
-- the language. Same format as Pieces.lua; "greet" also stands for the introduction and for the NPCs.
-- The pseudo use "wetter" keeps two weather pieces out of the same line.

local P = FRP.PIECES.de
local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- Rustre (du)
add("rustre", MEET, "acts", {
    { "schüttelt sich vor {cible} wie ein nasser Hund", "pluie", "monte", "corps wetter", weak = true, w = 3 },
    { "grüßt {cible} mitten im Regen mit erhobener Hand", "pluie", nil, "main wetter", w = 3 },
    { "klopft sich den Schnee von den Schultern und nickt {cible} zu", "neige", nil, "main tete wetter", w = 3 },
    { "stampft vor {cible} den Schnee von den Füßen", "neige", "monte moitauren", "corps wetter", weak = true, w = 3 },
    { "spuckt ein wenig Sand aus und nickt {cible} zu", "sable", nil, "voix tete wetter", w = 3 },
    { "hebt mit zugekniffenen Augen die Hand in Richtung {cible}", "sable", nil, "yeux main wetter", w = 3 },
    { "wischt die Klinge am Hosenbein ab und dreht sich zu {cible}", "epee aprescombat", "monte", "main corps", weak = true, w = 3 },
    { "stellt den Streitkolben ab und nickt {cible} zu", "masse", "monte", "main tete" },
    { "schultert die Axt und schaut {cible} an", "hache", nil, "main yeux", weak = true },
    { "stützt sich auf den Stab und mustert {cible}", "baton", "monte", "main yeux", weak = true },
    { "klopft beim Anblick von {cible} mit der Faust auf den Schild", "bouclier", nil, "main yeux" },
    { "tippt sich zum Gruß vor {cible} an den Helm", "casque", nil, "main" },
    { "hakt die Daumen hinter den Gürtel und nickt {cible} zu", "ceinture", "monte", "main tete" },
    { "zupft die Handschuhe fest und winkt {cible} zu", "gants", nil, "main" },
    { "tritt sich vor {cible} den Dreck von den Stiefeln", "bottes dehors", "monte moitauren", "corps", weak = true },
    { "lässt den Dolch verschwinden und nickt {cible} zu", "dague", nil, "main tete" },
})
add("rustre", LEAVE, "acts", {
    { "wringt vor {cible} den tropfenden Bart aus", "pluie barbe", nil, "main wetter", weak = true, w = 3 },
    { "schnauft kräftig durch und dreht sich zu {cible}", "aprescombat", "moimort monte", "corps voix", weak = true, w = 2 },
    { "reckt und streckt sich vor {cible} mit knackenden Knochen", "revenant", "monte", "corps", weak = true, w = 2 },
})
add("rustre", "battle", "acts", {
    { "wiegt den Streitkolben in der Hand und nickt {cible} zu", "masse", nil, "main tete", weak = true },
    { "spuckt auf die Schneide der Axt und nickt {cible} zu", "hache", nil, "main voix tete" },
    { "zieht das Schwert und stellt sich neben {cible}", "epee", "monte", "main corps" },
    { "schlägt auf den Schild und winkt {cible} heran", "bouclier", nil, "main" },
    { "zieht den Dolch und zwinkert {cible} zu", "dague", nil, "main yeux" },
})
add("rustre", ALL, "manners", {
    { "von oben bis unten triefend", "pluie", nil, "corps wetter", w = 3 },
    { "ohne sich um den Regen zu scheren", "pluie", nil, "mine wetter", w = 3 },
    { "den Kragen gegen das Wetter hochgeschlagen", "pluie", nil, "main wetter", w = 3 },
    { "in die hohlen Hände pustend", "neige", "moimort", "main voix wetter", w = 3, mute = true },
    { "sich den Schnee aus dem Bart wischend", "neige barbe", nil, "main wetter", w = 3 },
    { "sich die Augen reibend", "sable", nil, "main yeux wetter", w = 3 },
    { "mit Sandkörnern zwischen den Zähnen", "sable", nil, "mine wetter", w = 3 },
    { "mit dem Ärmel den Schweiß abwischend", "aprescombat", "moimort pluie neige casque", "main", w = 2 },
    { "die Rippen nachzählend", "revenant", nil, "main", w = 2 },
    { "noch etwas blass um die Nase", "revenant", "moimort moiorc moitauren moitroll", "mine", w = 2 },
    { "mit dreckverkrusteten Stiefeln", "bottes aprescombat", "moitauren", "corps", w = 2 },
})
add("rustre", MEET, "speech", {
    { "Mistwetter, was?", "pluie", nil, nil, w = 3 },
    { "Ich bin nass bis auf die Knochen.", "pluie", nil, nil, w = 3 },
    { "Nur die Frösche freuen sich.", "pluie", nil, nil, w = 3 },
    { "Mein Bart wiegt jetzt das Doppelte.", "pluie barbe", nil, nil, w = 3 },
    { "Das rostet mir alles weg, wirst sehen.", "pluie metal", nil, nil, w = 3 },
    { "Meine Zehen sind Eiszapfen.", "neige", "moimort moitauren", nil, w = 3 },
    { "Bei dem Wetter gehört man ans Feuer.", "neige", "moimort", nil, w = 3 },
    { "Sieht aus wie daheim.", "neige moinain", nil, nil, w = 3 },
    { "Ich hab Sand zwischen den Zähnen.", "sable", nil, nil, w = 3 },
    { "Dieser Sand kriecht überall rein.", "sable", nil, nil, w = 3 },
    { "Entschuldige den Geruch, ich komm aus einer Keilerei.", "aprescombat", nil, nil, w = 2 },
    { "Gerade eben ging's hier ordentlich zur Sache.", "aprescombat", nil, nil, w = 2 },
    { "Der Tod wollte mich nicht behalten.", "revenant", "moimort", nil, w = 2 },
    { "Ich komm von weit her. Von sehr weit.", "revenant", nil, nil, w = 2 },
    { "Ich hab die andere Seite gesehen. Schlecht beleuchtet.", "revenant", "moimort", nil, w = 2 },
    { "Schon wieder gestorben. Man gewöhnt sich dran.", "revenant moimort", nil, nil, w = 3 },
    { "Der Helm drückt, frag nicht.", "casque", nil, nil, w = 2 },
    { "In den Stiefeln steht das Wasser.", "pluie bottes", "moitauren", nil, w = 3 },
    { "Mein Umhang stinkt wie ein nasses Schaf.", "pluie cape", nil, nil, w = 3 },
    { "Unter der Kapuze hör ich nur die Hälfte.", "capuche", nil, nil, w = 2 },
    { "Mit Handschuhen pack ich alles an.", "gants", nil, nil, w = 2 },
})
add("rustre", "toast", "speech", {
    { "Wenigstens diesen Regen kann man trinken.", "pluie", "auberge", nil, w = 3 },
    { "Das taut uns die Gurgel auf.", "neige", "moimort", nil, w = 3 },
    { "Gegen den Sand hilft nur eins.", "sable", nil, nil, w = 3 },
    { "Nach der Keilerei läuft's von allein runter.", "aprescombat", nil, nil, w = 2 },
    { "Auf mich. Das hab ich gebraucht.", "revenant", "moimort", nil, w = 2 },
    { "Schnell, bevor der Regen das Bier verdünnt.", "pluie", "auberge", nil, w = 3 },
    { "Erst den Helm ab, dann wird gesoffen.", "casque", nil, nil, w = 2 },
})
add("rustre", "battle", "speech", {
    { "Pass auf, es ist glitschig.", "pluie", nil, nil, w = 3 },
    { "Wenigstens wird uns gleich warm.", "neige", "moimort", nil, w = 3 },
    { "Hau nach Gehör, man sieht ja nichts.", "sable", nil, nil, w = 3 },
    { "Mein Streitkolben langweilt sich.", "masse" },
    { "Meine Axt hat Durst.", "hache" },
    { "Mein Schwert ist bereit. Ich auch.", "epee" },
    { "Stell dich hinter meinen Schild.", "bouclier", "guerrier" },
    { "Diesmal lass ich das Sterben bleiben.", "revenant", nil, nil, w = 2 },
    { "Mir juckt schon die Dolchhand.", "dague" },
    { "Mein Stab macht auch Beulen.", "baton" },
    { "Warm sind wir ja schon.", "aprescombat", "moimort", nil, w = 2 },
})
add("rustre", "victory", "speech", {
    { "Den Rest wäscht der Regen weg.", "pluie", nil, nil, w = 3 },
    { "So. Jetzt ist mir fast warm.", "neige", "moimort", nil, w = 3 },
    { "Ich hab mehr Sand geschluckt als Hiebe kassiert.", "sable", nil, nil, w = 3 },
    { "Mein Streitkolben hat gut gearbeitet.", "masse" },
    { "Meine Axt hat ordentlich zugebissen.", "hache" },
    { "Mein Schild hat schon Schlimmeres erlebt.", "bouclier" },
    { "Mein Schwert hat sich sein Öl verdient.", "epee" },
    { "Noch am Leben, und das zum zweiten Mal.", "revenant", "moimort", nil, w = 2 },
})
add("rustre", "thanks", "speech", {
    { "Danke. Und das bei dem Sauwetter.", "pluie", nil, nil, w = 3 },
    { "Danke. Ich stand schon mit einem Fuß im Grab.", "revenant", "moimort pnj", nil, w = 2 },
    { "Danke. Gleich nach der Keilerei tut das gut.", "aprescombat", nil, nil, w = 2 },
})
add("rustre", "farewell", "speech", {
    { "Stell dich unter, es schüttet.", "pluie", nil, nil, w = 3 },
    { "Geh rein, bevor du festrostest.", "pluie maille", "pnj", nil, w = 3 },
    { "Pack dich ein, es schneit ordentlich.", "neige", nil, nil, w = 3 },
    { "Pass bei dem Sand auf deine Augen auf.", "sable", "aubergiste", nil, w = 3 },
    { "Ich hab für heute genug draufgehauen.", "aprescombat", nil, nil, w = 2 },
    { "Stirb bloß nicht. Der Rückweg zieht sich.", "revenant", "pnj mort", nil, w = 2 },
    { "Ich geh meine Stiefel auskippen.", "pluie bottes", "moitauren", nil, w = 3 },
    { "Ich geh, der Helm will runter.", "casque", nil, nil, w = 2 },
})

---------------------------------------------------------------- Noble (Ihr)
add("noble", MEET, "acts", {
    { "schüttelt den Regen vom Umhang und verneigt sich vor {cible}", "pluie cape", "monte", "main corps tete wetter", w = 3 },
    { "grüßt {cible} trotz des Regens in aller Form", "pluie", nil, "tete wetter", w = 3 },
    { "streift den Schnee vom Umhang und nickt {cible} zu", "neige cape", nil, "main tete wetter", w = 3 },
    { "verneigt sich im Schnee vor {cible}", "neige", "monte", "corps wetter", w = 3 },
    { "senkt die schützende Hand von den Augen und grüßt {cible}", "sable", nil, "main mine wetter", w = 3 },
    { "schiebt das Schwert in die Scheide und grüßt {cible}", "epee aprescombat", nil, "main", w = 3 },
    { "lässt den Streitkolben sinken und grüßt {cible}", "masse aprescombat", nil, "main", w = 3 },
    { "nimmt vor {cible} den Helm ab", "casque", nil, "main", w = 2 },
    { "hält den Schild vor die Brust und neigt das Haupt vor {cible}", "bouclier", nil, "main tete" },
    { "streift den Handschuh ab und hebt die Hand zum Gruß vor {cible}", "gants", nil, "main" },
    { "schlägt die Kapuze zurück und nickt {cible} zu", "capuche", nil, "main tete" },
    { "stellt den Stab auf und neigt das Haupt vor {cible}", "baton", "monte", "main tete" },
})
add("noble", MEET, "acts", {
    { "hält schützend den Umhang über {cible} gegen den Regen", "pluie cape", "monte pnj moipetit present trophaut", "main contact wetter", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "deckt {cible} mit dem Schild", "bouclier", "monte trophaut", "main corps", w = 2 },
    { "zieht das Schwert und salutiert vor {cible}", "epee", nil, "main" },
    { "hebt den Streitkolben und gibt {cible} ein Zeichen", "masse", nil, "main" },
    { "grüßt {cible} mit erhobener Axt", "hache", nil, "main" },
})
add("noble", ALL, "manners", {
    { "den Umhang gegen den Regen gerafft", "pluie cape", nil, "main wetter", w = 3 },
    { "ohne über den Regen zu klagen", "pluie", nil, "mine wetter", w = 3 },
    { "mit Regentropfen an den Wimpern", "pluie", nil, "yeux wetter", w = 3 },
    { "den Umhang enger ziehend", "neige cape", "moimort", "main wetter", w = 3 },
    { "die Augen vor dem Sand abschirmend", "sable", nil, "main yeux wetter", w = 3 },
    { "den Helm zurechtrückend", "casque", nil, "main" },
    { "die Hand am Gürtel", "ceinture", nil, "main" },
    { "mit dem Ernst [eines|einer] Heimgekehrten", "revenant", nil, "mine", w = 2 },
    { "mit dem Ernst derer, die von weit zurückkehren", "revenant", nil, "mine", w = 2 },
})
add("noble", ALL, "manners", {
    { "die Glieder noch ein wenig steif", "revenant", nil, "corps", w = 2 },
    { "tief die Luft der Lebenden atmend", "revenant", "moimort", "corps voix", w = 2, mute = true },
    { "den Kopf unbeirrt im wehenden Sand erhoben", "sable", nil, "tete wetter corps", w = 3 },
    { "Sandkörner aus den Falten schüttelnd", "sable", nil, "main wetter", w = 3 },
})
add("mysterious", ALL, "manners", {
    { "als wäre nie etwas gewesen", "revenant", nil, "mine", w = 2 },
    { "kühler als zuvor", "revenant", nil, "mine", w = 2 },
})
add("jovial", ALL, "manners", {
    { "sich prüfend selbst abklopfend", "revenant", nil, "main", w = 2 },
    { "putzmunter auf den Fersen wippend", "revenant", "monte moitauren moimort", "corps", w = 2 },
    { "Sand aus den Ärmeln schüttelnd", "sable", nil, "main wetter", w = 3 },
    { "blind durch den Sand blinzelnd", "sable", nil, "yeux wetter", w = 3 },
})
add("noble", LEAVE, "manners", {
    { "allmählich die Fassung wiederfindend", "aprescombat", nil, "mine", w = 2 },
    { "den Schild absetzend", "bouclier aprescombat", "monte", "main", w = 2 },
    { "die Schwerthand lockernd", "epee aprescombat", nil, "main", w = 2 },
})
add("noble", MEET, "speech", {
    { "Welch trübes Wetter für eine Begegnung.", "pluie", nil, nil, w = 3 },
    { "Ihr solltet Euch unterstellen.", "pluie", nil, nil, w = 3 },
    { "Kein Regen trübt mir die Freude, Euch zu sehen.", "pluie", nil, nil, w = 3 },
    { "Der Schnee macht alles friedlich.", "neige", nil, nil, w = 3 },
    { "Bei solchem Frost sollte man ein Feuer teilen.", "neige", "moimort", nil, w = 3 },
    { "Dieser Sand achtet niemanden.", "sable", nil, nil, w = 3 },
    { "Verzeiht meinen Aufzug, ich komme aus einem Kampf.", "aprescombat", nil, nil, w = 2 },
    { "Der Tod gab mich den Lebenden zurück. Ich weiß es zu schätzen.", "revenant", "moimort", nil, w = 2 },
    { "Ich kehre von weit her zurück, und Euer Anblick tut mir wohl.", "revenant", nil, nil, w = 2 },
    { "Das Licht war noch nicht fertig mit mir.", "revenant moipaladin", nil, nil, w = 3 },
    { "Verzeiht den tropfenden Umhang.", "pluie cape", nil, nil, w = 3 },
    { "Der Helm ist schwer, doch mein Herz ist leicht.", "casque", nil, nil, w = 2 },
    { "Diese Kapuze hat schon viele Wege gesehen.", "capuche", nil, nil, w = 2 },
})
add("noble", "toast", "speech", {
    { "Möge dieser Trunk uns den Regen vergessen lassen.", "pluie", nil, nil, w = 3 },
    { "Möge dieser Trunk uns das Feuer ersetzen.", "neige", "moimort", nil, w = 3 },
    { "Auf alle, die heute gekämpft haben.", "aprescombat", nil, nil, w = 2 },
    { "Auf das Leben, das mir zurückgegeben wurde.", "revenant", "moimort", nil, w = 2 },
    { "Spülen wir den Sand hinunter, mit Eurer Erlaubnis.", "sable", nil, nil, w = 3 },
    { "Auf trockene Dächer und offene Türen.", "pluie", nil, nil, w = 3 },
})
add("noble", "battle", "speech", {
    { "Der Regen wird uns nicht aufhalten.", "pluie", nil, nil, w = 3 },
    { "Möge die Kälte unsere Köpfe klar halten.", "neige", "moimort", nil, w = 3 },
    { "Bleiben wir beisammen, sonst trennt uns der Sand.", "sable", nil, nil, w = 3 },
    { "Mein Schild wird Euch decken.", "bouclier", nil, nil, w = 2 },
    { "Mein Schwert steht Euch zu Diensten.", "epee" },
    { "Möge mein Streitkolben sicher treffen.", "masse" },
    { "Ich habe dem Tod ins Auge gesehen. Er schreckt mich nicht mehr.", "revenant", "moimort", nil, w = 2 },
    { "Meine Axt folgt Eurem Ruf.", "hache" },
    { "Mein Stab und ich sind bereit.", "baton" },
})
add("noble", "victory", "speech", {
    { "Möge der Regen fortwaschen, was fort muss.", "pluie", nil, nil, w = 3 },
    { "Bald wird der Schnee all das zudecken.", "neige", nil, nil, w = 3 },
    { "Der Sand wird unsere Spuren rasch verwischen.", "sable", nil, nil, w = 3 },
    { "Mein Schild hat gehalten, und wir mit ihm.", "bouclier" },
    { "Mein Schwert darf nun ruhen.", "epee" },
    { "Kaum zurückgekehrt, und schon wieder siegreich.", "revenant", nil, nil, w = 2 },
})
add("noble", "thanks", "speech", {
    { "Habt Dank. Und das bei solchem Wetter.", "pluie", nil, nil, w = 3 },
    { "Habt Dank. Wer von weit zurückkehrt, sieht vieles anders.", "revenant", nil, nil, w = 2 },
    { "Habt Dank, noch ehe ich zu Atem gekommen bin.", "aprescombat", "moimort", nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "Möge der Regen bald nachlassen.", "pluie", nil, nil, w = 3 },
    { "Möge der Schnee Euch verschonen.", "neige", nil, nil, w = 3 },
    { "Schützt Euer Gesicht, dieser Sand kennt kein Erbarmen.", "sable", nil, nil, w = 3 },
    { "Haltet jeden Tag in Ehren. Ich weiß, was er wert ist.", "revenant", "mort", nil, w = 2 },
    { "Nun muss ich meine Waffen pflegen. Lebt wohl.", "aprescombat arme", nil, nil, w = 2 },
    { "Ich ziehe die Kapuze hoch und gehe. Lebt wohl.", "pluie capuche", nil, nil, w = 3 },
})

---------------------------------------------------------------- Mysterious (Ihr)
add("mysterious", MEET, "acts", {
    { "löst sich vor {cible} aus dem Regen", "pluie", nil, "corps wetter", weak = true, w = 3 },
    { "lässt den Regen übers Gesicht rinnen und beobachtet {cible}", "pluie", "coiffe", "mine yeux wetter", weak = true, w = 3 },
    { "verharrt im Schnee wenige Schritte vor {cible}", "neige", nil, "corps wetter", weak = true, w = 3 },
    { "lässt eine Flocke in der Hand schmelzen und sieht {cible} an", "neige", "moimort gants", "main yeux wetter", weak = true, w = 3 },
    { "tritt vor {cible} aus der Sandwolke", "sable", "monte", "corps wetter", weak = true, w = 3 },
    { "säubert unter den Augen von {cible} langsam die Klinge", "epee aprescombat", nil, "main", weak = true, w = 3 },
    { "lässt den Dolch zwischen den Fingern kreisen und mustert {cible}", "dague", nil, "main yeux", weak = true, w = 2 },
    { "neigt den Stab in Richtung {cible}", "baton", nil, "main", w = 2 },
    { "nickt {cible} unter der Kapuze hervor zu", "capuche", nil, "tete kapuze" },
    { "legt zum Gruß vor {cible} zwei behandschuhte Finger an die Stirn", "gants", "casque", "main" },
    { "schiebt den Helm ein Stück zurück und sieht {cible} lange an", "casque", nil, "main yeux" },
    { "hüllt sich enger in den Umhang und nickt {cible} zu", "cape", nil, "main tete umhang" },
})
add("mysterious", "battle", "acts", {
    { "zieht lautlos das Schwert und nickt {cible} zu", "epee", nil, "main tete", weak = true },
    { "zieht den Dolch und nickt {cible} zu", "dague", nil, "main tete", w = 2 },
    { "zieht mit dem Stab einen Kreis vor {cible}", "baton", "monte", "main", weak = true, w = 2 },
    { "streicht über die Schneide der Axt und nickt {cible} zu", "hache", nil, "main tete", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "als gäbe es den Regen nicht", "pluie", nil, "mine wetter", w = 3 },
    { "ohne zu frösteln", "neige", nil, "corps wetter", w = 3 },
    { "ohne den Schnee abzuschütteln", "neige", nil, "corps wetter", w = 3 },
    { "ohne im treibenden Sand zu blinzeln", "sable", nil, "mine wetter", w = 3 },
    { "mit dem Dolch spielend", "dague", nil, "main" },
    { "mit dem Finger über die Klinge streichend", "epee", nil, "main" },
    { "mit noch fernem Blick", "revenant", nil, "mine yeux", w = 2 },
    { "das Gesicht tief in der Kapuze", "capuche", nil, "mine corps kapuze", w = 2 },
    { "in den Umhang gehüllt", "cape", nil, "corps umhang" },
})
add("mysterious", "farewell", "manners", {
    { "ohne einen Blick zurück", "aprescombat", nil, "yeux", w = 2, after = "depart", mute = true },
    { "leise wie jemand, der schon einmal fort war", "revenant", nil, "voix", mute = true, w = 2 },
})
add("mysterious", MEET, "speech", {
    { "Der Regen verwischt die Spuren. Sehr praktisch.", "pluie", nil, nil, w = 3 },
    { "Hört auf den Regen. Er weiß vieles.", "pluie", nil, nil, w = 3 },
    { "Der Schnee merkt sich jeden Tritt. Gebt acht.", "neige", nil, nil, w = 3 },
    { "Alles schweigt unter dem Schnee.", "neige", nil, nil, w = 3 },
    { "Dieser Sand sucht jemanden.", "sable", nil, nil, w = 3 },
    { "Hier ist nichts geschehen. Merkt Euch das gut.", "aprescombat", nil, nil, w = 2 },
    { "Drüben hat man mir von Euch erzählt.", "revenant", nil, nil, w = 2 },
    { "Ich komme von einem Ort, an dem niemand spricht.", "revenant", nil, nil, w = 2 },
    { "Eine Kapuze hört vieles.", "capuche", nil, nil, w = 2 },
    { "Fragt nicht, was unter dem Umhang ist.", "cape", nil, nil, w = 2 },
    { "Ein Helm hütet Geheimnisse gut.", "casque", nil, nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "Auf den Regen, der die Fährten verdirbt.", "pluie", nil, nil, w = 3 },
    { "Auf das, was unter dem Schnee liegt.", "neige", nil, nil, w = 3 },
    { "Auf die Toten. Sie lassen grüßen.", "revenant", nil, nil, w = 2 },
    { "Auf den Sand, der alles zudeckt.", "sable", nil, nil, w = 3 },
})
add("mysterious", "battle", "speech", {
    { "Bei diesem Regen werden sie uns nicht hören.", "pluie", nil, nil, w = 3 },
    { "Auf Schnee sieht man Rot sehr weit.", "neige", nil, nil, w = 3 },
    { "Der Sand blendet sie. Uns nicht.", "sable", nil, nil, w = 3 },
    { "Mein Dolch kennt den Weg bereits.", "dague", nil, nil, w = 2 },
    { "Mein Schwert wartet äußerst ungern.", "epee" },
    { "Ich komme von drüben. Ich kann ihnen den Weg zeigen.", "revenant", nil, nil, w = 2 },
    { "Mein Stab hat schon andere zum Schweigen gebracht.", "baton", nil, nil, w = 2 },
    { "Meine Axt fragt nicht nach Namen.", "hache", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "Der Regen wird ihre Namen davontragen.", "pluie", nil, nil, w = 3 },
    { "Der Schnee wird ihr Geheimnis hüten.", "neige", nil, nil, w = 3 },
    { "Der Sand wird nichts verraten.", "sable", nil, nil, w = 3 },
    { "Diesmal bleiben die anderen drüben.", "revenant", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Danke. Die Toten hatten nicht so viel Feingefühl.", "revenant", "moimort", nil, w = 2 },
    { "Danke. Behaltet für Euch, was der Kampf gezeigt hat.", "aprescombat", nil, nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "Der Regen wird mein Fortgehen decken.", "pluie", nil, nil, w = 3 },
    { "Folgt meinen Spuren im Schnee lieber nicht.", "neige", nil, nil, w = 3 },
    { "Morgen hat der Sand alles vergessen.", "sable", nil, nil, w = 3 },
    { "Sollte ich wieder verschwinden, weint nicht um mich.", "revenant", "pnj", nil, w = 2 },
})

---------------------------------------------------------------- Jovial (Ihr)
add("jovial", MEET, "acts", {
    { "streckt die Zunge in den Regen und winkt {cible} zu", "pluie", nil, "main voix wetter", w = 2 },
    { "hüpft vor {cible} mit beiden Füßen in eine Pfütze", "pluie", "monte moitauren moiorc moimort", "corps wetter", weak = true, w = 2 },
    { "wirft {cible} einen Schneeball vor die Füße", "neige", "monte pnj", "main wetter", weak = true, w = 3 },
    { "malt vor {cible} ein lachendes Gesicht in den Schnee", "neige", "monte", "main wetter", weak = true, w = 3 },
    { "schüttet vor {cible} den Sand aus den Stiefeln", "sable bottes", "monte moitauren", "main wetter", weak = true, w = 3 },
    { "verbeugt sich vor {cible} wie nach einem gelungenen Schauspiel", "aprescombat", "monte", "corps", weak = true },
    { "lupft zum Gruß vor {cible} den Helm", "casque", nil, "main", w = 2 },
    { "trommelt beim Anblick von {cible} auf den Schild", "bouclier", nil, "main yeux" },
    { "jongliert vor {cible} mit dem Dolch", "dague", "monte", "main", weak = true },
    { "lässt den Umhang flattern und winkt {cible} zu", "cape", nil, "main umhang" },
    { "wirbelt vor {cible} den Stab herum", "baton", nil, "main", weak = true },
    { "zupft an der Kapuze und zwinkert {cible} zu", "capuche", nil, "main yeux" },
    { "klatscht vor {cible} in die behandschuhten Hände", "gants", nil, "main" },
    { "klopft sich auf den Gürtel und strahlt {cible} an", "ceinture", nil, "main mine" },
})
add("jovial", "battle", "acts", {
    { "trommelt auf den Schild und winkt {cible} heran", "bouclier", nil, "main" },
    { "lässt neben {cible} das Schwert durch die Luft sausen", "epee", nil, "main", weak = true },
    { "stellt {cible} den Streitkolben wie einen alten Freund vor", "masse", nil, "main", weak = true },
    { "küsst den Stiel der Axt und grinst {cible} an", "hache", nil, "main mine" },
    { "dreht den Dolch in der Hand und zwinkert {cible} zu", "dague", nil, "main yeux" },
})
add("jovial", ALL, "manners", {
    { "fröhlich im Regen platschend", "pluie", "monte", "corps wetter", w = 3 },
    { "das Gesicht vergnügt in den Regen gereckt", "pluie", nil, "mine wetter", w = 3 },
    { "eine Flocke aus der Luft fangend", "neige", nil, "main wetter", w = 3 },
    { "lauthals Sand niesend", "sable", "moimort", "voix wetter", mute = true, w = 3 },
    { "mit flatterndem Umhang", "cape", nil, "corps umhang" },
    { "den schiefen Helm geraderückend", "casque", nil, "main" },
    { "die Handschuhe ausschüttelnd", "gants", nil, "main" },
    { "mit dem Schwung [eines|einer] unerwartet Zurückgekehrten", "revenant", nil, "mine", w = 2 },
    { "mit der Laune derer, die niemand zurückerwartet hat", "revenant", nil, "mine", w = 2 },
})
add("jovial", MEET, "speech", {
    { "Herrliches Wetter für Frösche!", "pluie", nil, nil, w = 3 },
    { "Klatschnass, aber guter Dinge!", "pluie", nil, nil, w = 3 },
    { "Der Himmel spendiert uns ein Bad!", "pluie", nil, nil, w = 3 },
    { "Wer hat da am Himmel gerüttelt?", "neige", nil, nil, w = 3 },
    { "Bauen wir einen Schneemann?", "neige", "pnj", nil, w = 3 },
    { "In meinen Taschen steckt Sand für eine ganze Burg!", "sable", nil, nil, w = 3 },
    { "Das war ein Schauspiel gerade eben!", "aprescombat", nil, nil, w = 2 },
    { "Ratet, wer von den Toten zurück ist!", "revenant", "moimort", nil, w = 2 },
    { "Ich war dem Tod zu geschwätzig, er hat mich heimgeschickt!", "revenant", nil, nil, w = 2 },
    { "Unter der Kapuze bin ich es wirklich!", "capuche", nil, nil, w = 2 },
    { "Unter dem Blech steckt ein fröhliches Gesicht!", "casque metal", nil, nil, w = 2 },
    { "Meine Stiefel singen bei jedem Schritt!", "pluie bottes", "moitauren monte", nil, w = 3 },
})
add("jovial", "toast", "speech", {
    { "Von oben genug Wasser, jetzt bitte etwas Besseres!", "pluie", "auberge", nil, w = 3 },
    { "Das taut sogar die Gedanken auf!", "neige", "moimort", nil, w = 3 },
    { "Auf meine Rückkehr unter Euch!", "revenant", nil, nil, w = 2 },
    { "Gegen Sand im Hals hilft nur Nachschenken!", "sable", nil, nil, w = 3 },
    { "Schnell, bevor es hineinregnet!", "pluie", "auberge", nil, w = 3 },
})
add("jovial", "battle", "speech", {
    { "Wer zuerst ausrutscht, zahlt die Runde!", "pluie", nil, nil, w = 3 },
    { "Eine Schneeballschlacht wäre mir lieber gewesen!", "neige", nil, nil, w = 3 },
    { "Mund zu, Augen auf!", "sable", nil, nil, w = 3 },
    { "Mein Schild hat eine Delle und will noch eine!", "bouclier" },
    { "Mein Streitkolben lernt so gern Leute kennen!", "masse" },
    { "Diesmal versuche ich, nicht zu sterben!", "revenant", nil, nil, w = 2 },
    { "Meine Axt kann es kaum erwarten!", "hache" },
    { "Mein Schwert will auch mitspielen!", "epee" },
})
add("jovial", "victory", "speech", {
    { "Und das Putzen übernimmt der Regen!", "pluie", nil, nil, w = 3 },
    { "Wer baut jetzt mit mir einen Schneemann?", "neige", nil, nil, w = 3 },
    { "Seht nur, diesmal hat es mich nicht erwischt!", "revenant", nil, nil, w = 2 },
    { "Ich habe wohl eine halbe Düne verschluckt!", "sable", nil, nil, w = 3 },
})
add("jovial", "thanks", "speech", {
    { "Danke! Im Regen zählt das doppelt!", "pluie", nil, nil, w = 3 },
    { "Danke! Dann hat sich das Zurückkommen gelohnt!", "revenant", nil, nil, w = 2 },
    { "Danke! Das beste Ende für eine Rauferei!", "aprescombat", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "Bleibt trocken, falls Ihr herausfindet, wie!", "pluie", nil, nil, w = 3 },
    { "Haltet Euch die Nase warm!", "neige", "mort", nil, w = 3 },
    { "Klopft Euch daheim die Stiefel aus!", "sable", "tauren pnj", nil, w = 3 },
    { "Diesmal schaue ich, wohin ich trete!", "revenant", nil, nil, w = 2 },
    { "Ich gehe, mein Umhang will an die Leine!", "pluie cape", nil, nil, w = 3 },
})

---------------------------------------------------------------- More of the moment, all tones
add("rustre", MEET, "speech", {
    { "Bei dem Regen wächst mir noch Moos an.", "pluie", nil, nil, w = 3 },
    { "Überall Schnee. Sogar im Kragen.", "neige", nil, nil, w = 3 },
    { "Red lauter, ich hab Sand in den Ohren.", "sable", nil, nil, w = 3 },
    { "Mir klingeln noch die Ohren.", "aprescombat", nil, nil, w = 2 },
    { "Glotz nicht so. Ich bin's wirklich.", "revenant", nil, nil, w = 2 },
    { "Der Gürtel sitzt, der Rest wird schon.", "ceinture", nil, nil, w = 2 },
})
add("rustre", "farewell", "speech", {
    { "Ich geh mich trocknen.", "pluie", nil, nil, w = 3 },
    { "Lass dich nicht einschneien.", "neige", nil, nil, w = 3 },
    { "Friss nicht zu viel Sand.", "sable", nil, nil, w = 3 },
    { "Einmal sterben reicht mir für heute. Ich pass auf.", "revenant", "moimort", nil, w = 2 },
})
add("noble", MEET, "speech", {
    { "Selbst im Regen ist es schön, Euch zu begegnen.", "pluie", nil, nil, w = 3 },
    { "Gebt acht, unter dem Schnee ist der Boden tückisch.", "neige", "auberge", nil, w = 3 },
    { "Sprechen wir rasch, ehe der Sand uns den Mund füllt.", "sable", nil, nil, w = 3 },
    { "Der Kampf ist vorüber, nun bleibt Zeit für Höflichkeit.", "aprescombat", nil, nil, w = 2 },
    { "Manches sieht man erst, wenn man zurückkehrt.", "revenant", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "Findet bald ein trockenes Dach.", "pluie", "aubergiste", nil, w = 3 },
    { "Mögt Ihr bald an einem warmen Feuer sitzen.", "neige", "mort", nil, w = 3 },
    { "Nach diesem Kampf brauche ich Ruhe. Lebt wohl.", "aprescombat", "pnj", nil, w = 2 },
})
add("mysterious", MEET, "speech", {
    { "Bei Regen stellt niemand lange Fragen.", "pluie", nil, nil, w = 3 },
    { "Weiß verrät alles. Seht, wohin Ihr tretet.", "neige", nil, nil, w = 3 },
    { "Sprecht nicht. Der Sand hört mit.", "sable", nil, nil, w = 3 },
    { "Ihr habt von keinem Kampf gehört. Verstanden?", "aprescombat", nil, nil, w = 2 },
    { "Fragt nicht, wie ich zurückgefunden habe.", "revenant", nil, nil, w = 2 },
    { "Meine Handschuhe hinterlassen keine Spuren.", "gants", nil, nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "Der Kampf ist aus. Ich war nie dabei.", "aprescombat", nil, nil, w = 2 },
    { "Meine Kapuze und ich waren nie hier.", "capuche", nil, nil, w = 2 },
})
add("jovial", MEET, "speech", {
    { "Ich bin so nass, ich könnte Fische züchten!", "pluie", nil, nil, w = 3 },
    { "Seht, mein Atem macht Wölkchen!", "neige", "moimort", nil, w = 3 },
    { "Heute auf dem Speiseplan: Sand mit Sand!", "sable", nil, nil, w = 3 },
    { "Keine Sorge, das war bloß eine kleine Rauferei!", "aprescombat", nil, nil, w = 2 },
    { "Überraschung! Mich gibt es noch!", "revenant", nil, nil, w = 2 },
    { "Diese Handschuhe machen selbst das Winken vornehm!", "gants", nil, nil, w = 2 },
    { "Mein Gürtel hat heute viel zu halten!", "ceinture", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "Ich geh mich auswringen!", "pluie", nil, nil, w = 3 },
    { "Werdet mir bloß nicht zum Schneemann!", "neige", nil, nil, w = 3 },
    { "Genug gerauft, jetzt ruft das Abendbrot!", "aprescombat soir", nil, nil, w = 2 },
})

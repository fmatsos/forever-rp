local _, FRP = ...

-- German (deDE): pieces that suit the moment (weather, gear worn, a fight just over, a return from the dead), written in
-- the language. Same format as Pieces.lua; "greet" also stands for the introduction and for the NPCs.
-- The pseudo use "weather" keeps two weather pieces out of the same line.

local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local add = FRP.addPieces("de")

---------------------------------------------------------------- Rough (du)
add("rough", MEET, "acts", {
    { "schüttelt sich vor {target} wie ein nasser Hund", "rain", "mounted", "body weather", weak = true, w = 3 },
    { "grüßt {target} mitten im Regen mit erhobener Hand", "rain", nil, "hand weather", w = 3 },
    { "klopft sich den Schnee von den Schultern und nickt {target} zu", "snow", nil, "hand head weather", w = 3 },
    { "stampft vor {target} den Schnee von den Füßen", "snow", "mounted selftauren", "body weather", weak = true, w = 3 },
    { "spuckt ein wenig Sand aus und nickt {target} zu", "sand", nil, "voice head weather", w = 3 },
    { "hebt mit zugekniffenen Augen die Hand in Richtung {target}", "sand", nil, "eyes hand weather", w = 3 },
    { "wischt die Klinge am Hosenbein ab und dreht sich zu {target}", "sword afterfight", "mounted", "hand body", weak = true, w = 3 },
    { "stellt den Streitkolben ab und nickt {target} zu", "mace", "mounted", "hand head" },
    { "schultert die Axt und schaut {target} an", "axe", nil, "hand eyes", weak = true },
    { "stützt sich auf den Stab und mustert {target}", "staff", "mounted", "hand eyes", weak = true },
    { "klopft beim Anblick von {target} mit der Faust auf den Schild", "shield", nil, "hand eyes" },
    { "tippt sich zum Gruß vor {target} an den Helm", "helmet", nil, "hand" },
    { "hakt die Daumen hinter den Gürtel und nickt {target} zu", "belt", "mounted", "hand head" },
    { "zupft die Handschuhe fest und winkt {target} zu", "gloves", nil, "hand" },
    { "tritt sich vor {target} den Dreck von den Stiefeln", "boots outdoors", "mounted selftauren", "body", weak = true },
    { "lässt den Dolch verschwinden und nickt {target} zu", "dagger", nil, "hand head" },
})
add("rough", LEAVE, "acts", {
    { "wringt vor {target} den tropfenden Bart aus", "rain beard", nil, "hand weather", weak = true, w = 3 },
    { "schnauft kräftig durch und dreht sich zu {target}", "afterfight", "selfundead mounted", "body voice", weak = true, w = 2 },
    { "reckt und streckt sich vor {target} mit knackenden Knochen", "returned", "mounted", "body", weak = true, w = 2 },
})
add("rough", "battle", "acts", {
    { "wiegt den Streitkolben in der Hand und nickt {target} zu", "mace", nil, "hand head", weak = true },
    { "spuckt auf die Schneide der Axt und nickt {target} zu", "axe", nil, "hand voice head" },
    { "zieht das Schwert und stellt sich neben {target}", "sword", "mounted", "hand body" },
    { "schlägt auf den Schild und winkt {target} heran", "shield", nil, "hand" },
    { "zieht den Dolch und zwinkert {target} zu", "dagger", nil, "hand eyes" },
})
add("rough", ALL, "manners", {
    { "von oben bis unten triefend", "rain", nil, "body weather", w = 3 },
    { "ohne sich um den Regen zu scheren", "rain", nil, "face weather", w = 3 },
    { "den Kragen gegen das Wetter hochgeschlagen", "rain", nil, "hand weather", w = 3 },
    { "in die hohlen Hände pustend", "snow", "selfundead", "hand voice weather", w = 3, mute = true },
    { "sich den Schnee aus dem Bart wischend", "snow beard", nil, "hand weather", w = 3 },
    { "sich die Augen reibend", "sand", nil, "hand eyes weather", w = 3 },
    { "mit Sandkörnern zwischen den Zähnen", "sand", nil, "face weather", w = 3 },
    { "mit dem Ärmel den Schweiß abwischend", "afterfight", "selfundead rain snow helmet", "hand", w = 2 },
    { "die Rippen nachzählend", "returned", nil, "hand", w = 2 },
    { "noch etwas blass um die Nase", "returned", "selfundead selforc selftauren selftroll", "face", w = 2 },
    { "mit dreckverkrusteten Stiefeln", "boots afterfight", "selftauren", "body", w = 2 },
})
add("rough", MEET, "speech", {
    { "Mistwetter, was?", "rain", nil, nil, w = 3 },
    { "Ich bin nass bis auf die Knochen.", "rain", nil, nil, w = 3 },
    { "Nur die Frösche freuen sich.", "rain", nil, nil, w = 3 },
    { "Mein Bart wiegt jetzt das Doppelte.", "rain beard", nil, nil, w = 3 },
    { "Das rostet mir alles weg, wirst sehen.", "rain metal", nil, nil, w = 3 },
    { "Meine Zehen sind Eiszapfen.", "snow", "selfundead selftauren", nil, w = 3 },
    { "Bei dem Wetter gehört man ans Feuer.", "snow", "selfundead", nil, w = 3 },
    { "Sieht aus wie daheim.", "snow selfdwarf", nil, nil, w = 3 },
    { "Ich hab Sand zwischen den Zähnen.", "sand", nil, nil, w = 3 },
    { "Dieser Sand kriecht überall rein.", "sand", nil, nil, w = 3 },
    { "Entschuldige den Geruch, ich komm aus einer Keilerei.", "afterfight", nil, nil, w = 2 },
    { "Gerade eben ging's hier ordentlich zur Sache.", "afterfight", nil, nil, w = 2 },
    { "Der Tod wollte mich nicht behalten.", "returned", "selfundead", nil, w = 2 },
    { "Ich komm von weit her. Von sehr weit.", "returned", nil, nil, w = 2 },
    { "Ich hab die andere Seite gesehen. Schlecht beleuchtet.", "returned", "selfundead", nil, w = 2 },
    { "Schon wieder gestorben. Man gewöhnt sich dran.", "returned selfundead", nil, nil, w = 3 },
    { "Der Helm drückt, frag nicht.", "helmet", nil, nil, w = 2 },
    { "In den Stiefeln steht das Wasser.", "rain boots", "selftauren", nil, w = 3 },
    { "Mein Umhang stinkt wie ein nasses Schaf.", "rain cloak", nil, nil, w = 3 },
    { "Unter der Kapuze hör ich nur die Hälfte.", "hood", nil, nil, w = 2 },
    { "Mit Handschuhen pack ich alles an.", "gloves", nil, nil, w = 2 },
})
add("rough", "toast", "speech", {
    { "Wenigstens diesen Regen kann man trinken.", "rain", "inn", nil, w = 3 },
    { "Das taut uns die Gurgel auf.", "snow", "selfundead", nil, w = 3 },
    { "Gegen den Sand hilft nur eins.", "sand", nil, nil, w = 3 },
    { "Nach der Keilerei läuft's von allein runter.", "afterfight", nil, nil, w = 2 },
    { "Auf mich. Das hab ich gebraucht.", "returned", "selfundead", nil, w = 2 },
    { "Schnell, bevor der Regen das Bier verdünnt.", "rain", "inn", nil, w = 3 },
    { "Erst den Helm ab, dann wird gesoffen.", "helmet", nil, nil, w = 2 },
})
add("rough", "battle", "speech", {
    { "Pass auf, es ist glitschig.", "rain", nil, nil, w = 3 },
    { "Wenigstens wird uns gleich warm.", "snow", "selfundead", nil, w = 3 },
    { "Hau nach Gehör, man sieht ja nichts.", "sand", nil, nil, w = 3 },
    { "Mein Streitkolben langweilt sich.", "mace" },
    { "Meine Axt hat Durst.", "axe" },
    { "Mein Schwert ist bereit. Ich auch.", "sword" },
    { "Stell dich hinter meinen Schild.", "shield", "warrior" },
    { "Diesmal lass ich das Sterben bleiben.", "returned", nil, nil, w = 2 },
    { "Mir juckt schon die Dolchhand.", "dagger" },
    { "Mein Stab macht auch Beulen.", "staff" },
    { "Warm sind wir ja schon.", "afterfight", "selfundead", nil, w = 2 },
})
add("rough", "victory", "speech", {
    { "Den Rest wäscht der Regen weg.", "rain", nil, nil, w = 3 },
    { "So. Jetzt ist mir fast warm.", "snow", "selfundead", nil, w = 3 },
    { "Ich hab mehr Sand geschluckt als Hiebe kassiert.", "sand", nil, nil, w = 3 },
    { "Mein Streitkolben hat gut gearbeitet.", "mace" },
    { "Meine Axt hat ordentlich zugebissen.", "axe" },
    { "Mein Schild hat schon Schlimmeres erlebt.", "shield" },
    { "Mein Schwert hat sich sein Öl verdient.", "sword" },
    { "Noch am Leben, und das zum zweiten Mal.", "returned", "selfundead", nil, w = 2 },
})
add("rough", "thanks", "speech", {
    { "Danke. Und das bei dem Sauwetter.", "rain", nil, nil, w = 3 },
    { "Danke. Ich stand schon mit einem Fuß im Grab.", "returned", "selfundead npc", nil, w = 2 },
    { "Danke. Gleich nach der Keilerei tut das gut.", "afterfight", nil, nil, w = 2 },
})
add("rough", "farewell", "speech", {
    { "Stell dich unter, es schüttet.", "rain", nil, nil, w = 3 },
    { "Geh rein, bevor du festrostest.", "rain armored", "npc", nil, w = 3 },
    { "Pack dich ein, es schneit ordentlich.", "snow", nil, nil, w = 3 },
    { "Pass bei dem Sand auf deine Augen auf.", "sand", "innkeeper", nil, w = 3 },
    { "Ich hab für heute genug draufgehauen.", "afterfight", nil, nil, w = 2 },
    { "Stirb bloß nicht. Der Rückweg zieht sich.", "returned", "npc undead", nil, w = 2 },
    { "Ich geh meine Stiefel auskippen.", "rain boots", "selftauren", nil, w = 3 },
    { "Ich geh, der Helm will runter.", "helmet", nil, nil, w = 2 },
})

---------------------------------------------------------------- Noble (Ihr)
add("noble", MEET, "acts", {
    { "schüttelt den Regen vom Umhang und verneigt sich vor {target}", "rain cloak", "mounted", "hand body head weather", w = 3 },
    { "grüßt {target} trotz des Regens in aller Form", "rain", nil, "head weather", w = 3 },
    { "streift den Schnee vom Umhang und nickt {target} zu", "snow cloak", nil, "hand head weather", w = 3 },
    { "verneigt sich im Schnee vor {target}", "snow", "mounted", "body weather", w = 3 },
    { "senkt die schützende Hand von den Augen und grüßt {target}", "sand", nil, "hand face weather", w = 3 },
    { "schiebt das Schwert in die Scheide und grüßt {target}", "sword afterfight", nil, "hand", w = 3 },
    { "lässt den Streitkolben sinken und grüßt {target}", "mace afterfight", nil, "hand", w = 3 },
    { "nimmt vor {target} den Helm ab", "helmet", nil, "hand", w = 2 },
    { "hält den Schild vor die Brust und neigt das Haupt vor {target}", "shield", nil, "hand head" },
    { "streift den Handschuh ab und hebt die Hand zum Gruß vor {target}", "gloves", nil, "hand" },
    { "schlägt die Kapuze zurück und nickt {target} zu", "hood", nil, "hand head" },
    { "stellt den Stab auf und neigt das Haupt vor {target}", "staff", "mounted", "hand head" },
})
add("noble", MEET, "acts", {
    { "hält schützend den Umhang über {target} gegen den Regen", "rain cloak", "mounted npc selfshort present outofreach", "hand contact weather", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "deckt {target} mit dem Schild", "shield", "mounted outofreach", "hand body", w = 2 },
    { "zieht das Schwert und salutiert vor {target}", "sword", nil, "hand" },
    { "hebt den Streitkolben und gibt {target} ein Zeichen", "mace", nil, "hand" },
    { "grüßt {target} mit erhobener Axt", "axe", nil, "hand" },
})
add("noble", ALL, "manners", {
    { "den Umhang gegen den Regen gerafft", "rain cloak", nil, "hand weather", w = 3 },
    { "ohne über den Regen zu klagen", "rain", nil, "face weather", w = 3 },
    { "mit Regentropfen an den Wimpern", "rain", nil, "eyes weather", w = 3 },
    { "den Umhang enger ziehend", "snow cloak", "selfundead", "hand weather", w = 3 },
    { "die Augen vor dem Sand abschirmend", "sand", nil, "hand eyes weather", w = 3 },
    { "den Helm zurechtrückend", "helmet", nil, "hand" },
    { "die Hand am Gürtel", "belt", nil, "hand" },
    { "mit dem Ernst [eines|einer] Heimgekehrten", "returned", nil, "face", w = 2 },
    { "mit dem Ernst derer, die von weit zurückkehren", "returned", nil, "face", w = 2 },
})
add("noble", ALL, "manners", {
    { "die Glieder noch ein wenig steif", "returned", nil, "body", w = 2 },
    { "tief die Luft der Lebenden atmend", "returned", "selfundead", "body voice", w = 2, mute = true },
    { "den Kopf unbeirrt im wehenden Sand erhoben", "sand", nil, "head weather body", w = 3 },
    { "Sandkörner aus den Falten schüttelnd", "sand", nil, "hand weather", w = 3 },
})
add("mysterious", ALL, "manners", {
    { "als wäre nie etwas gewesen", "returned", nil, "face", w = 2 },
    { "kühler als zuvor", "returned", nil, "face", w = 2 },
})
add("jovial", ALL, "manners", {
    { "sich prüfend selbst abklopfend", "returned", nil, "hand", w = 2 },
    { "putzmunter auf den Fersen wippend", "returned", "mounted selftauren selfundead", "body", w = 2 },
    { "Sand aus den Ärmeln schüttelnd", "sand", nil, "hand weather", w = 3 },
    { "blind durch den Sand blinzelnd", "sand", nil, "eyes weather", w = 3 },
})
add("noble", LEAVE, "manners", {
    { "allmählich die Fassung wiederfindend", "afterfight", nil, "face", w = 2 },
    { "den Schild absetzend", "shield afterfight", "mounted", "hand", w = 2 },
    { "die Schwerthand lockernd", "sword afterfight", nil, "hand", w = 2 },
})
add("noble", MEET, "speech", {
    { "Welch trübes Wetter für eine Begegnung.", "rain", nil, nil, w = 3 },
    { "Ihr solltet Euch unterstellen.", "rain", nil, nil, w = 3 },
    { "Kein Regen trübt mir die Freude, Euch zu sehen.", "rain", nil, nil, w = 3 },
    { "Der Schnee macht alles friedlich.", "snow", nil, nil, w = 3 },
    { "Bei solchem Frost sollte man ein Feuer teilen.", "snow", "selfundead", nil, w = 3 },
    { "Dieser Sand achtet niemanden.", "sand", nil, nil, w = 3 },
    { "Verzeiht meinen Aufzug, ich komme aus einem Kampf.", "afterfight", nil, nil, w = 2 },
    { "Der Tod gab mich den Lebenden zurück. Ich weiß es zu schätzen.", "returned", "selfundead", nil, w = 2 },
    { "Ich kehre von weit her zurück, und Euer Anblick tut mir wohl.", "returned", nil, nil, w = 2 },
    { "Das Licht war noch nicht fertig mit mir.", "returned selfpaladin", nil, nil, w = 3 },
    { "Verzeiht den tropfenden Umhang.", "rain cloak", nil, nil, w = 3 },
    { "Der Helm ist schwer, doch mein Herz ist leicht.", "helmet", nil, nil, w = 2 },
    { "Diese Kapuze hat schon viele Wege gesehen.", "hood", nil, nil, w = 2 },
})
add("noble", "toast", "speech", {
    { "Möge dieser Trunk uns den Regen vergessen lassen.", "rain", nil, nil, w = 3 },
    { "Möge dieser Trunk uns das Feuer ersetzen.", "snow", "selfundead", nil, w = 3 },
    { "Auf alle, die heute gekämpft haben.", "afterfight", nil, nil, w = 2 },
    { "Auf das Leben, das mir zurückgegeben wurde.", "returned", "selfundead", nil, w = 2 },
    { "Spülen wir den Sand hinunter, mit Eurer Erlaubnis.", "sand", nil, nil, w = 3 },
    { "Auf trockene Dächer und offene Türen.", "rain", nil, nil, w = 3 },
})
add("noble", "battle", "speech", {
    { "Der Regen wird uns nicht aufhalten.", "rain", nil, nil, w = 3 },
    { "Möge die Kälte unsere Köpfe klar halten.", "snow", "selfundead", nil, w = 3 },
    { "Bleiben wir beisammen, sonst trennt uns der Sand.", "sand", nil, nil, w = 3 },
    { "Mein Schild wird Euch decken.", "shield", nil, nil, w = 2 },
    { "Mein Schwert steht Euch zu Diensten.", "sword" },
    { "Möge mein Streitkolben sicher treffen.", "mace" },
    { "Ich habe dem Tod ins Auge gesehen. Er schreckt mich nicht mehr.", "returned", "selfundead", nil, w = 2 },
    { "Meine Axt folgt Eurem Ruf.", "axe" },
    { "Mein Stab und ich sind bereit.", "staff" },
})
add("noble", "victory", "speech", {
    { "Möge der Regen fortwaschen, was fort muss.", "rain", nil, nil, w = 3 },
    { "Bald wird der Schnee all das zudecken.", "snow", nil, nil, w = 3 },
    { "Der Sand wird unsere Spuren rasch verwischen.", "sand", nil, nil, w = 3 },
    { "Mein Schild hat gehalten, und wir mit ihm.", "shield" },
    { "Mein Schwert darf nun ruhen.", "sword" },
    { "Kaum zurückgekehrt, und schon wieder siegreich.", "returned", nil, nil, w = 2 },
})
add("noble", "thanks", "speech", {
    { "Habt Dank. Und das bei solchem Wetter.", "rain", nil, nil, w = 3 },
    { "Habt Dank. Wer von weit zurückkehrt, sieht vieles anders.", "returned", nil, nil, w = 2 },
    { "Habt Dank, noch ehe ich zu Atem gekommen bin.", "afterfight", "selfundead", nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "Möge der Regen bald nachlassen.", "rain", nil, nil, w = 3 },
    { "Möge der Schnee Euch verschonen.", "snow", nil, nil, w = 3 },
    { "Schützt Euer Gesicht, dieser Sand kennt kein Erbarmen.", "sand", nil, nil, w = 3 },
    { "Haltet jeden Tag in Ehren. Ich weiß, was er wert ist.", "returned", "undead", nil, w = 2 },
    { "Nun muss ich meine Waffen pflegen. Lebt wohl.", "afterfight weapon", nil, nil, w = 2 },
    { "Ich ziehe die Kapuze hoch und gehe. Lebt wohl.", "rain hood", nil, nil, w = 3 },
})

---------------------------------------------------------------- Mysterious (Ihr)
add("mysterious", MEET, "acts", {
    { "löst sich vor {target} aus dem Regen", "rain", nil, "body weather", weak = true, w = 3 },
    { "lässt den Regen übers Gesicht rinnen und beobachtet {target}", "rain", "headgear", "face eyes weather", weak = true, w = 3 },
    { "verharrt im Schnee wenige Schritte vor {target}", "snow", nil, "body weather", weak = true, w = 3 },
    { "lässt eine Flocke in der Hand schmelzen und sieht {target} an", "snow", "selfundead gloves", "hand eyes weather", weak = true, w = 3 },
    { "tritt vor {target} aus der Sandwolke", "sand", "mounted", "body weather", weak = true, w = 3 },
    { "säubert unter den Augen von {target} langsam die Klinge", "sword afterfight", nil, "hand", weak = true, w = 3 },
    { "lässt den Dolch zwischen den Fingern kreisen und mustert {target}", "dagger", nil, "hand eyes", weak = true, w = 2 },
    { "neigt den Stab in Richtung {target}", "staff", nil, "hand", w = 2 },
    { "nickt {target} unter der Kapuze hervor zu", "hood", nil, "head hood" },
    { "legt zum Gruß vor {target} zwei behandschuhte Finger an die Stirn", "gloves", "helmet", "hand" },
    { "schiebt den Helm ein Stück zurück und sieht {target} lange an", "helmet", nil, "hand eyes" },
    { "hüllt sich enger in den Umhang und nickt {target} zu", "cloak", nil, "hand head cloak" },
})
add("mysterious", "battle", "acts", {
    { "zieht lautlos das Schwert und nickt {target} zu", "sword", nil, "hand head", weak = true },
    { "zieht den Dolch und nickt {target} zu", "dagger", nil, "hand head", w = 2 },
    { "zieht mit dem Stab einen Kreis vor {target}", "staff", "mounted", "hand", weak = true, w = 2 },
    { "streicht über die Schneide der Axt und nickt {target} zu", "axe", nil, "hand head", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "als gäbe es den Regen nicht", "rain", nil, "face weather", w = 3 },
    { "ohne zu frösteln", "snow", nil, "body weather", w = 3 },
    { "ohne den Schnee abzuschütteln", "snow", nil, "body weather", w = 3 },
    { "ohne im treibenden Sand zu blinzeln", "sand", nil, "face weather", w = 3 },
    { "mit dem Dolch spielend", "dagger", nil, "hand" },
    { "mit dem Finger über die Klinge streichend", "sword", nil, "hand" },
    { "mit noch fernem Blick", "returned", nil, "face eyes", w = 2 },
    { "das Gesicht tief in der Kapuze", "hood", nil, "face body hood", w = 2 },
    { "in den Umhang gehüllt", "cloak", nil, "body cloak" },
})
add("mysterious", "farewell", "manners", {
    { "ohne einen Blick zurück", "afterfight", nil, "eyes", w = 2, after = "gone", mute = true },
    { "leise wie jemand, der schon einmal fort war", "returned", nil, "voice", mute = true, w = 2 },
})
add("mysterious", MEET, "speech", {
    { "Der Regen verwischt die Spuren. Sehr praktisch.", "rain", nil, nil, w = 3 },
    { "Hört auf den Regen. Er weiß vieles.", "rain", nil, nil, w = 3 },
    { "Der Schnee merkt sich jeden Tritt. Gebt acht.", "snow", nil, nil, w = 3 },
    { "Alles schweigt unter dem Schnee.", "snow", nil, nil, w = 3 },
    { "Dieser Sand sucht jemanden.", "sand", nil, nil, w = 3 },
    { "Hier ist nichts geschehen. Merkt Euch das gut.", "afterfight", nil, nil, w = 2 },
    { "Drüben hat man mir von Euch erzählt.", "returned", nil, nil, w = 2 },
    { "Ich komme von einem Ort, an dem niemand spricht.", "returned", nil, nil, w = 2 },
    { "Eine Kapuze hört vieles.", "hood", nil, nil, w = 2 },
    { "Fragt nicht, was unter dem Umhang ist.", "cloak", nil, nil, w = 2 },
    { "Ein Helm hütet Geheimnisse gut.", "helmet", nil, nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "Auf den Regen, der die Fährten verdirbt.", "rain", nil, nil, w = 3 },
    { "Auf das, was unter dem Schnee liegt.", "snow", nil, nil, w = 3 },
    { "Auf die Toten. Sie lassen grüßen.", "returned", nil, nil, w = 2 },
    { "Auf den Sand, der alles zudeckt.", "sand", nil, nil, w = 3 },
})
add("mysterious", "battle", "speech", {
    { "Bei diesem Regen werden sie uns nicht hören.", "rain", nil, nil, w = 3 },
    { "Auf Schnee sieht man Rot sehr weit.", "snow", nil, nil, w = 3 },
    { "Der Sand blendet sie. Uns nicht.", "sand", nil, nil, w = 3 },
    { "Mein Dolch kennt den Weg bereits.", "dagger", nil, nil, w = 2 },
    { "Mein Schwert wartet äußerst ungern.", "sword" },
    { "Ich komme von drüben. Ich kann ihnen den Weg zeigen.", "returned", nil, nil, w = 2 },
    { "Mein Stab hat schon andere zum Schweigen gebracht.", "staff", nil, nil, w = 2 },
    { "Meine Axt fragt nicht nach Namen.", "axe", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "Der Regen wird ihre Namen davontragen.", "rain", nil, nil, w = 3 },
    { "Der Schnee wird ihr Geheimnis hüten.", "snow", nil, nil, w = 3 },
    { "Der Sand wird nichts verraten.", "sand", nil, nil, w = 3 },
    { "Diesmal bleiben die anderen drüben.", "returned", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Danke. Die Toten hatten nicht so viel Feingefühl.", "returned", "selfundead", nil, w = 2 },
    { "Danke. Behaltet für Euch, was der Kampf gezeigt hat.", "afterfight", nil, nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "Der Regen wird mein Fortgehen decken.", "rain", nil, nil, w = 3 },
    { "Folgt meinen Spuren im Schnee lieber nicht.", "snow", nil, nil, w = 3 },
    { "Morgen hat der Sand alles vergessen.", "sand", nil, nil, w = 3 },
    { "Sollte ich wieder verschwinden, weint nicht um mich.", "returned", "npc", nil, w = 2 },
})

---------------------------------------------------------------- Jovial (Ihr)
add("jovial", MEET, "acts", {
    { "streckt die Zunge in den Regen und winkt {target} zu", "rain", nil, "hand voice weather", w = 2 },
    { "hüpft vor {target} mit beiden Füßen in eine Pfütze", "rain", "mounted selftauren selforc selfundead", "body weather", weak = true, w = 2 },
    { "wirft {target} einen Schneeball vor die Füße", "snow", "mounted npc", "hand weather", weak = true, w = 3 },
    { "malt vor {target} ein lachendes Gesicht in den Schnee", "snow", "mounted", "hand weather", weak = true, w = 3 },
    { "schüttet vor {target} den Sand aus den Stiefeln", "sand boots", "mounted selftauren", "hand weather", weak = true, w = 3 },
    { "verbeugt sich vor {target} wie nach einem gelungenen Schauspiel", "afterfight", "mounted", "body", weak = true },
    { "lupft zum Gruß vor {target} den Helm", "helmet", nil, "hand", w = 2 },
    { "trommelt beim Anblick von {target} auf den Schild", "shield", nil, "hand eyes" },
    { "jongliert vor {target} mit dem Dolch", "dagger", "mounted", "hand", weak = true },
    { "lässt den Umhang flattern und winkt {target} zu", "cloak", nil, "hand cloak" },
    { "wirbelt vor {target} den Stab herum", "staff", nil, "hand", weak = true },
    { "zupft an der Kapuze und zwinkert {target} zu", "hood", nil, "hand eyes" },
    { "klatscht vor {target} in die behandschuhten Hände", "gloves", nil, "hand" },
    { "klopft sich auf den Gürtel und strahlt {target} an", "belt", nil, "hand face" },
})
add("jovial", "battle", "acts", {
    { "trommelt auf den Schild und winkt {target} heran", "shield", nil, "hand" },
    { "lässt neben {target} das Schwert durch die Luft sausen", "sword", nil, "hand", weak = true },
    { "stellt {target} den Streitkolben wie einen alten Freund vor", "mace", nil, "hand", weak = true },
    { "küsst den Stiel der Axt und grinst {target} an", "axe", nil, "hand face" },
    { "dreht den Dolch in der Hand und zwinkert {target} zu", "dagger", nil, "hand eyes" },
})
add("jovial", ALL, "manners", {
    { "fröhlich im Regen platschend", "rain", "mounted", "body weather", w = 3 },
    { "das Gesicht vergnügt in den Regen gereckt", "rain", nil, "face weather", w = 3 },
    { "eine Flocke aus der Luft fangend", "snow", nil, "hand weather", w = 3 },
    { "lauthals Sand niesend", "sand", "selfundead", "voice weather", mute = true, w = 3 },
    { "mit flatterndem Umhang", "cloak", nil, "body cloak" },
    { "den schiefen Helm geraderückend", "helmet", nil, "hand" },
    { "die Handschuhe ausschüttelnd", "gloves", nil, "hand" },
    { "mit dem Schwung [eines|einer] unerwartet Zurückgekehrten", "returned", nil, "face", w = 2 },
    { "mit der Laune derer, die niemand zurückerwartet hat", "returned", nil, "face", w = 2 },
})
add("jovial", MEET, "speech", {
    { "Herrliches Wetter für Frösche!", "rain", nil, nil, w = 3 },
    { "Klatschnass, aber guter Dinge!", "rain", nil, nil, w = 3 },
    { "Der Himmel spendiert uns ein Bad!", "rain", nil, nil, w = 3 },
    { "Wer hat da am Himmel gerüttelt?", "snow", nil, nil, w = 3 },
    { "Bauen wir einen Schneemann?", "snow", "npc", nil, w = 3 },
    { "In meinen Taschen steckt Sand für eine ganze Burg!", "sand", nil, nil, w = 3 },
    { "Das war ein Schauspiel gerade eben!", "afterfight", nil, nil, w = 2 },
    { "Ratet, wer von den Toten zurück ist!", "returned", "selfundead", nil, w = 2 },
    { "Ich war dem Tod zu geschwätzig, er hat mich heimgeschickt!", "returned", nil, nil, w = 2 },
    { "Unter der Kapuze bin ich es wirklich!", "hood", nil, nil, w = 2 },
    { "Unter dem Blech steckt ein fröhliches Gesicht!", "helmet metal", nil, nil, w = 2 },
    { "Meine Stiefel singen bei jedem Schritt!", "rain boots", "selftauren mounted", nil, w = 3 },
})
add("jovial", "toast", "speech", {
    { "Von oben genug Wasser, jetzt bitte etwas Besseres!", "rain", "inn", nil, w = 3 },
    { "Das taut sogar die Gedanken auf!", "snow", "selfundead", nil, w = 3 },
    { "Auf meine Rückkehr unter Euch!", "returned", nil, nil, w = 2 },
    { "Gegen Sand im Hals hilft nur Nachschenken!", "sand", nil, nil, w = 3 },
    { "Schnell, bevor es hineinregnet!", "rain", "inn", nil, w = 3 },
})
add("jovial", "battle", "speech", {
    { "Wer zuerst ausrutscht, zahlt die Runde!", "rain", nil, nil, w = 3 },
    { "Eine Schneeballschlacht wäre mir lieber gewesen!", "snow", nil, nil, w = 3 },
    { "Mund zu, Augen auf!", "sand", nil, nil, w = 3 },
    { "Mein Schild hat eine Delle und will noch eine!", "shield" },
    { "Mein Streitkolben lernt so gern Leute kennen!", "mace" },
    { "Diesmal versuche ich, nicht zu sterben!", "returned", nil, nil, w = 2 },
    { "Meine Axt kann es kaum erwarten!", "axe" },
    { "Mein Schwert will auch mitspielen!", "sword" },
})
add("jovial", "victory", "speech", {
    { "Und das Putzen übernimmt der Regen!", "rain", nil, nil, w = 3 },
    { "Wer baut jetzt mit mir einen Schneemann?", "snow", nil, nil, w = 3 },
    { "Seht nur, diesmal hat es mich nicht erwischt!", "returned", nil, nil, w = 2 },
    { "Ich habe wohl eine halbe Düne verschluckt!", "sand", nil, nil, w = 3 },
})
add("jovial", "thanks", "speech", {
    { "Danke! Im Regen zählt das doppelt!", "rain", nil, nil, w = 3 },
    { "Danke! Dann hat sich das Zurückkommen gelohnt!", "returned", nil, nil, w = 2 },
    { "Danke! Das beste Ende für eine Rauferei!", "afterfight", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "Bleibt trocken, falls Ihr herausfindet, wie!", "rain", nil, nil, w = 3 },
    { "Haltet Euch die Nase warm!", "snow", "undead", nil, w = 3 },
    { "Klopft Euch daheim die Stiefel aus!", "sand", "tauren npc", nil, w = 3 },
    { "Diesmal schaue ich, wohin ich trete!", "returned", nil, nil, w = 2 },
    { "Ich gehe, mein Umhang will an die Leine!", "rain cloak", nil, nil, w = 3 },
})

---------------------------------------------------------------- More of the moment, all tones
add("rough", MEET, "speech", {
    { "Bei dem Regen wächst mir noch Moos an.", "rain", nil, nil, w = 3 },
    { "Überall Schnee. Sogar im Kragen.", "snow", nil, nil, w = 3 },
    { "Red lauter, ich hab Sand in den Ohren.", "sand", nil, nil, w = 3 },
    { "Mir klingeln noch die Ohren.", "afterfight", nil, nil, w = 2 },
    { "Glotz nicht so. Ich bin's wirklich.", "returned", nil, nil, w = 2 },
    { "Der Gürtel sitzt, der Rest wird schon.", "belt", nil, nil, w = 2 },
})
add("rough", "farewell", "speech", {
    { "Ich geh mich trocknen.", "rain", nil, nil, w = 3 },
    { "Lass dich nicht einschneien.", "snow", nil, nil, w = 3 },
    { "Friss nicht zu viel Sand.", "sand", nil, nil, w = 3 },
    { "Einmal sterben reicht mir für heute. Ich pass auf.", "returned", "selfundead", nil, w = 2 },
})
add("noble", MEET, "speech", {
    { "Selbst im Regen ist es schön, Euch zu begegnen.", "rain", nil, nil, w = 3 },
    { "Gebt acht, unter dem Schnee ist der Boden tückisch.", "snow", "inn", nil, w = 3 },
    { "Sprechen wir rasch, ehe der Sand uns den Mund füllt.", "sand", nil, nil, w = 3 },
    { "Der Kampf ist vorüber, nun bleibt Zeit für Höflichkeit.", "afterfight", nil, nil, w = 2 },
    { "Manches sieht man erst, wenn man zurückkehrt.", "returned", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "Findet bald ein trockenes Dach.", "rain", "innkeeper", nil, w = 3 },
    { "Mögt Ihr bald an einem warmen Feuer sitzen.", "snow", "undead", nil, w = 3 },
    { "Nach diesem Kampf brauche ich Ruhe. Lebt wohl.", "afterfight", "npc", nil, w = 2 },
})
add("mysterious", MEET, "speech", {
    { "Bei Regen stellt niemand lange Fragen.", "rain", nil, nil, w = 3 },
    { "Weiß verrät alles. Seht, wohin Ihr tretet.", "snow", nil, nil, w = 3 },
    { "Sprecht nicht. Der Sand hört mit.", "sand", nil, nil, w = 3 },
    { "Ihr habt von keinem Kampf gehört. Verstanden?", "afterfight", nil, nil, w = 2 },
    { "Fragt nicht, wie ich zurückgefunden habe.", "returned", nil, nil, w = 2 },
    { "Meine Handschuhe hinterlassen keine Spuren.", "gloves", nil, nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "Der Kampf ist aus. Ich war nie dabei.", "afterfight", nil, nil, w = 2 },
    { "Meine Kapuze und ich waren nie hier.", "hood", nil, nil, w = 2 },
})
add("jovial", MEET, "speech", {
    { "Ich bin so nass, ich könnte Fische züchten!", "rain", nil, nil, w = 3 },
    { "Seht, mein Atem macht Wölkchen!", "snow", "selfundead", nil, w = 3 },
    { "Heute auf dem Speiseplan: Sand mit Sand!", "sand", nil, nil, w = 3 },
    { "Keine Sorge, das war bloß eine kleine Rauferei!", "afterfight", nil, nil, w = 2 },
    { "Überraschung! Mich gibt es noch!", "returned", nil, nil, w = 2 },
    { "Diese Handschuhe machen selbst das Winken vornehm!", "gloves", nil, nil, w = 2 },
    { "Mein Gürtel hat heute viel zu halten!", "belt", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "Ich geh mich auswringen!", "rain", nil, nil, w = 3 },
    { "Werdet mir bloß nicht zum Schneemann!", "snow", nil, nil, w = 3 },
    { "Genug gerauft, jetzt ruft das Abendbrot!", "afterfight evening", nil, nil, w = 2 },
})

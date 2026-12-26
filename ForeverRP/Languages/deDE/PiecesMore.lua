local _, FRP = ...

-- German: more acts and speeches for a toast, a victory, thanks and a farewell. Same format as Pieces.lua.

local add = FRP.addPieces("de")

---------------------------------------------------------------- noble

add("noble", "toast", "acts", {
    { "hält den Kelch ins Licht und trinkt dann auf {target}", nil, "night", "hand mug eyes" },
    { "legt die freie Hand auf die Brust und trinkt auf {target}", nil, nil, "hand mug heart" },
    { "lässt {target} beim Trinkspruch den ersten Schluck", nil, nil, "mug voice" },
    { "wischt den Rand der Flasche sauber und bietet sie {target} zum Ehrentrunk an", nil, "inn", "hand mug" },
    { "rückt für {target} den Ehrenplatz zurecht und hebt den Becher", "inn", "mounted npc", "hand mug body", w = 2 },
    { "streift den Handschuh ab und erhebt den Becher auf {target}", "gloves", nil, "hand mug", w = 2 },
    { "beugt sich aus dem Sattel und trinkt {target} feierlich zu", "mounted", nil, "body mug", w = 3 },
    { "hebt den Becher erst der Morgensonne und dann {target} entgegen", "morning outdoors", "rain snow grim sand", "hand mug eyes", w = 2 },
})
add("noble", "toast", "speech", {
    { "Mögen Eure Becher nie leer und Eure Türen nie verschlossen sein." },
    { "Ein Trunk zu Ehren unserer Lehrmeister." },
    { "Wer Euch Übles will, möge lange dürsten." },
    { "Lasst uns auf das trinken, was noch vor uns liegt." },
    { "Auf diese Stadt und jene, die sie erbauten.", "city", nil, nil, w = 2 },
    { "Der Wald ist alt. Trinken wir leise und mit Achtung.", "woods", nil, nil, w = 2 },
    { "Euer Banner ist meines. Darauf trinke ich.", "guild", "npc", nil, w = 3 },
    { "Der Jugend, die uns noch manches lehren wird.", "younger", "npc", nil, w = 2 },
})
add("noble", "victory", "acts", {
    { "reckt an der Seite von {target} die Faust in die Höhe", nil, nil, "hand body" },
    { "überlässt {target} mit einer Geste die Ehre des Sieges", nil, nil, "hand" },
    { "reicht {target} ein sauberes Tuch für die Stirn", nil, "selfundead undead", "hand", weak = true },
    { "stellt sich Schulter an Schulter neben {target} und blickt stolz umher", nil, "mounted outofreach", "body eyes" },
    { "senkt die Schwertspitze grüßend vor {target}", "sword", nil, "hand", w = 2 },
    { "schlägt mit dem Schwertknauf gegen den Schild und grüßt {target}", "shield sword", nil, "hand loud", w = 2 },
    { "reckt den Stab hoch über das Haupt und blickt siegesstolz zu {target}", "staff", "mounted", "hand head eyes", w = 2 },
    { "verneigt sich aus dem Sattel siegesfroh vor {target}", "mounted", nil, "body head", w = 3 },
})
add("noble", "victory", "speech", {
    { "Heute hat keiner von uns allein gestanden." },
    { "Vergesst diesen Augenblick nicht. Wir haben ihn uns verdient." },
    { "Kein Lied wird Eurem Mut ganz gerecht." },
    { "Lasst uns den Sieg mit Demut tragen." },
    { "Die Wälder dürfen wieder schweigen.", "woods", nil, nil, w = 2 },
    { "Die Stadt wird ruhig schlafen und nie erfahren, warum.", "city night", nil, nil, w = 2 },
    { "Ein Sieg schon am Morgen. Der Tag meint es gut mit uns.", "morning", nil, nil, w = 2 },
    { "Eure Gebete haben uns durch diesen Kampf getragen.", "priest", nil, nil, w = 3 },
})
add("noble", "thanks", "acts", {
    { "beugt vor {target} zum Dank das Knie", nil, "mounted", "body" },
    { "umschließt die Hand von {target} dankbar mit beiden Händen", nil, "mounted", "hand contact" },
    { "tritt einen Schritt zurück und verbeugt sich dankend vor {target}", nil, "mounted", "body head" },
    { "führt dankend die Hand von der Stirn zur Brust und sieht {target} an", nil, nil, "hand head eyes" },
    { "schlägt den Umhang zurück und dankt {target} mit tiefer Verbeugung", "cloak", "mounted", "hand body", w = 2 },
    { "nimmt den Helm ab und hält ihn dankend vor {target} an die Brust", "helmet", nil, "hand head", w = 2 },
    { "legt die Hand an den Schwertgriff und gelobt {target} Dankbarkeit", "sword", nil, "hand voice", w = 2, mute = true },
    { "senkt im Sattel dankbar den Blick vor {target}", "mounted", nil, "eyes", w = 3 },
})
add("noble", "thanks", "speech", {
    { "Wie kann ich Euch das je vergelten?" },
    { "Mein Dank kommt leise, doch er bleibt." },
    { "Lasst mich Euch in aller Form danken." },
    { "Nehmt mein Wort zum Pfand: Ich bleibe Euch verbunden." },
    { "Nach all den gemeinsamen Tagen danke ich Euch noch immer gern.", "companion", "npc", nil, w = 3 },
    { "Noch kennen wir uns kaum, doch mein Dank ist schon aufrichtig.", "stranger", "npc", nil, w = 2 },
    { "Eure Waren und Eure Redlichkeit verdienen meinen Dank.", "merchant", nil, nil, w = 2 },
    { "Dass Ihr hier wacht, lässt viele ruhig schlafen. Habt Dank.", "guard", nil, nil, w = 3 },
})
add("noble", "farewell", "acts", {
    { "überlässt {target} das letzte Wort und scheidet mit einer Verbeugung", nil, "mounted", "body gone", mute = true },
    { "zeichnet zum Abschied einen Segensgruß vor {target} in die Luft", nil, nil, "hand" },
    { "tritt ehrerbietig zur Seite und erweist {target} den Abschiedsgruß", nil, "mounted", "body voice", mute = true },
    { "kreuzt zum Abschied die Arme vor der Brust und verneigt sich vor {target}", nil, "mounted", "hand body head" },
    { "rafft den Umhang und sagt {target} im Gehen würdevoll Lebewohl", "cloak", "mounted npc", "hand body voice gone", w = 2, mute = true },
    { "hebt den Stab zum Abschiedsgruß an {target}", "staff", nil, "hand", w = 2 },
    { "richtet sich im Sattel auf und entbietet {target} ein Lebewohl", "mounted", nil, "body", w = 3 },
    { "tippt zum Abschied mit zwei Fingern an den Schildrand und nickt {target} zu", "shield", nil, "hand head", w = 2 },
})
add("noble", "farewell", "speech", {
    { "Es war eine Ehre, Eure Bekanntschaft zu machen.", "stranger", nil, nil, w = 2 },
    { "Möge Euch nichts Böses begegnen, bis wir uns wiedersehen." },
    { "Bewahrt Euch Euren Mut." },
    { "Gestattet, dass ich mich zurückziehe." },
    { "Behaltet mich in guter Erinnerung, so wie ich Euch." },
    { "Die Stunden mit Euch sind mir stets zu kurz.", "companion", "npc", nil, w = 3 },
    { "Der Wald geleite Euch freundlich.", "woods", "npc", nil, w = 2 },
    { "Lebt wohl. Mögen Eure Kunden so redlich sein wie Ihr.", "merchant", nil, nil, w = 2 },
})

---------------------------------------------------------------- rough

add("rough", "toast", "acts", {
    { "trinkt auf {target} und stülpt dann den leeren Krug um", nil, nil, "hand mug" },
    { "hebt {target} wortlos das Trinkhorn entgegen", nil, nil, "hand mug voice", mute = true },
    { "beißt den Korken aus der Flasche und trinkt {target} zu", nil, nil, "mug face" },
    { "hakt sich bei {target} unter und hebt den Krug", nil, "mounted outofreach npc", "hand mug contact" },
    { "setzt den Stiefel auf die Bank und grölt ein Hoch auf {target}", "inn boots", "mounted selftauren", "body voice mug loud", w = 2 },
    { "klemmt den Helm unter den Arm und säuft auf {target}", "helmet", nil, "hand mug", w = 2 },
    { "wirft {target} den Trinkschlauch zu und ruft Prost", "outdoors", "inn", "hand mug voice", w = 2, mute = true },
    { "lockert den Gürtel und kippt einen auf das Wohl von {target}", "belt", nil, "hand mug", w = 2 },
})
add("rough", "toast", "speech", {
    { "Weg mit dem Zeug, eh es warm wird!", nil, "cold snow" },
    { "Du siehst aus, als könntest du einen brauchen." },
    { "Nicht nippen. Trinken!" },
    { "Keine langen Reden. Du, ich, der Krug." },
    { "Kaltes Bier bei der Hitze, mehr verlang ich nicht.", "hot", nil, nil, w = 2 },
    { "In der Stadt panschen sie. Riech erst, dann trink.", "city", nil, nil, w = 2 },
    { "Fremde Gesichter kriegen von mir genau einen Becher. Den da.", "stranger", "npc", nil, w = 2 },
    { "Wir zwei schon wieder. Das schreit nach einem Schluck!", "companion", "npc", nil, w = 3 },
})
add("rough", "victory", "acts", {
    { "brüllt neben {target} den Sieg heraus", nil, nil, "voice loud", mute = true },
    { "rempelt {target} zum Siegesgruß kräftig mit der Schulter an", nil, "mounted outofreach", "body contact" },
    { "stemmt die Hände in die Hüften und grinst {target} siegreich an", nil, nil, "hand face" },
    { "spuckt aus und reibt sich vor {target} zufrieden die Hände", nil, nil, "hand" },
    { "wirbelt die Axt herum und salutiert frech vor {target}", "axe", nil, "hand", w = 2 },
    { "stützt sich auf den Streitkolben und feixt {target} an", "mace", "mounted", "hand face body", w = 2 },
    { "wirft den Dolch hoch und zwinkert {target} beim Auffangen zu", "dagger", nil, "hand eyes", w = 2 },
    { "trommelt auf den Sattel und johlt {target} zu", "mounted", nil, "hand voice loud", w = 3 },
})
add("rough", "victory", "speech", {
    { "Die haben sich mit den Falschen angelegt!" },
    { "Ha! Hast du die Gesichter gesehen?" },
    { "Dreckig war's. So hab ich's gern." },
    { "Steh nicht rum, freu dich!" },
    { "Unsere Farben halten zusammen. So gehört sich das.", "guild", "npc", nil, w = 3 },
    { "Dafür, dass wir uns nicht kennen, packst du verdammt gut zu.", "stranger", "npc", nil, w = 2 },
    { "Man merkt, du machst das nicht erst seit gestern.", "seasoned", "npc", nil, w = 2 },
    { "Dein Totemkram hat geholfen. Frag mich nicht, wie.", "shaman", nil, nil, w = 3 },
})
add("rough", "thanks", "acts", {
    { "macht vor {target} zum Dank eine ungelenke Verbeugung", nil, "mounted", "body" },
    { "zwinkert {target} dankend zu und reckt anerkennend das Kinn", nil, nil, "eyes head face" },
    { "packt dankbar die Schultern von {target} und rüttelt kräftig daran", nil, "mounted npc outofreach", "hand contact" },
    { "hält {target} dankbar die offene Pranke zum Einschlagen hin", nil, "mounted", "hand contact" },
    { "zieht eigens den Handschuh aus und drückt {target} dankbar die Hand", "gloves", "mounted", "hand contact", w = 2 },
    { "rückt den Helm aus der Stirn und knurrt {target} ein Danke zu", "helmet", nil, "hand voice", w = 2, mute = true },
    { "hakt die Daumen in den Gürtel und nickt {target} dankend zu", "belt", nil, "hand head", w = 2 },
    { "hebt dankend vom Sattel aus zwei Finger in Richtung {target}", "mounted", nil, "hand", w = 3 },
})
add("rough", "thanks", "speech", {
    { "Bist 'ne ehrliche Haut. Dank dir." },
    { "Danke. Jetzt werd bloß nicht rührselig." },
    { "Alle Achtung! Danke, ehrlich." },
    { "Sag jetzt bloß nicht, das war nichts. Danke." },
    { "Auf dich ist eben Verlass. Danke, altes Haus.", "companion", "npc", nil, w = 3 },
    { "Wie auch immer du heißt: Danke.", "stranger", "npc", nil, w = 2 },
    { "Hast ein Händchen für sture Biester. Dank dir.", "stables", nil, nil, w = 3 },
    { "Du zapfst ehrlich. Das dankt dir meine Kehle.", "innkeeper", nil, nil, w = 2 },
})
add("rough", "farewell", "acts", {
    { "klopft sich die Kleider ab und verabschiedet sich grunzend von {target}", nil, nil, "hand voice", mute = true },
    { "stapft davon und winkt {target} über die Schulter zu", nil, "mounted", "hand body gone", mute = true },
    { "packt zum Abschied den Unterarm von {target}", nil, "mounted outofreach", "hand contact" },
    { "haut sich zum Abschied vor {target} auf die Brust", nil, nil, "hand" },
    { "zurrt den Gürtel fest und nickt {target} zum Abschied zu", "belt", nil, "hand head", w = 2 },
    { "klopft sich zweimal an den Helm und zeigt zum Abschied auf {target}", "helmet", nil, "hand head", w = 2 },
    { "schwingt die Axt auf die Schulter und grüßt {target} zum Abschied", "axe", nil, "hand shoulder", w = 2 },
    { "gibt dem Reittier die Sporen und brüllt {target} ein Tschüss zu", "mounted", nil, "body voice gone loud", w = 3, mute = true },
})
add("rough", "farewell", "speech", {
    { "Halt die Ohren steif!" },
    { "Mach keinen Unsinn, solang ich weg bin.", nil, "npc" },
    { "Reicht für diesmal. Lass dich nicht unterkriegen!" },
    { "War nett. Sag ich nicht oft." },
    { "Ist kalt. Beweg dich, sonst frierst du an.", "cold", "npc", nil, w = 2 },
    { "In der Stadt halt die Hand auf dem Beutel. Tschüss.", "city", nil, nil, w = 2 },
    { "Im Wald verläufst du dich sowieso. Viel Spaß.", "woods", "npc elf", nil, w = 2 },
    { "Du weißt, wo du mich findest, Kumpel.", "companion", "npc", nil, w = 3 },
})

---------------------------------------------------------------- mysterious

add("mysterious", "toast", "acts", {
    { "tippt zweimal an den Becher und trinkt {target} zu", nil, nil, "hand mug" },
    { "gießt den ersten Schluck auf den Boden und erhebt den Becher auf {target}", nil, "mounted", "hand mug" },
    { "trinkt {target} über den Becherrand hinweg mit festem Blick zu", nil, nil, "mug eyes" },
    { "tauscht mit einem Zwinkern den eigenen Becher gegen den von {target} und stößt an", nil, "mounted", "hand mug eyes" },
    { "stellt {target} am dunkelsten Tisch einen Becher bereit und hebt den eigenen", "inn", "mounted npc", "hand mug body", w = 2 },
    { "lässt den Mond im Kelch schimmern und trinkt auf {target}", "night outdoors", "rain snow sand", "hand mug eyes", w = 2 },
    { "zieht unter dem Umhang eine Flasche hervor und trinkt auf {target}", "cloak", nil, "hand mug", w = 2 },
    { "lüftet die Kapuze gerade weit genug für einen Schluck auf {target}", "hood", nil, "hand mug hood", w = 2 },
})
add("mysterious", "toast", "speech", {
    { "Worauf wir trinken? Das erfahrt Ihr noch früh genug." },
    { "Jemand schuldet uns diesen Abend. Kostet ihn aus.", "evening", nil, nil, w = 2 },
    { "Merkt Euch den Geschmack. Er wird Euch an etwas erinnern." },
    { "Drei Schlucke: einen für gestern, zwei für das Unaussprechliche." },
    { "Meinen Trinkspruch gibt es in keiner Sprache, die Ihr kennt." },
    { "Die Mauern dieser Stadt haben durstige Ohren.", "city", nil, nil, w = 2 },
    { "Unter Fremden sagt man die Wahrheit. Also: zum Wohl.", "stranger", "npc", nil, w = 3 },
    { "Ihr kennt meinen Spruch. Sprecht ihn nicht aus.", "companion", "npc", nil, w = 3 },
})
add("mysterious", "victory", "acts", {
    { "bedenkt {target} mit einem langen stummen Siegerlächeln", nil, nil, "hand face voice", mute = true },
    { "hält {target} drei Finger als geheimes Siegeszeichen hin", nil, nil, "hand" },
    { "umrundet {target} langsam und nickt anerkennend", nil, "mounted woman", "body head" },
    { "wirft den Kopf zurück und lacht lautlos zu {target} hinüber", nil, nil, "head face voice", mute = true },
    { "lässt den Dolch verschwinden und nickt {target} vielsagend zu", "dagger", nil, "hand eyes", w = 2 },
    { "stößt mit dem Stab triumphierend auf den Boden und grüßt {target}", "staff", "mounted", "hand", w = 2 },
    { "zieht den Handschuh straff und hebt vor {target} triumphierend die Faust", "gloves", nil, "hand", w = 2 },
    { "hebt unter der Kapuze wissend das Kinn in Richtung {target}", "hood", nil, "head hood", w = 2, weak = true },
})
add("mysterious", "victory", "speech", {
    { "Von manchen Siegen spricht man nur flüsternd." },
    { "Ihr habt nicht gezögert. Das werde ich mir merken." },
    { "Irgendwo ändert jemand gerade seine Pläne." },
    { "Alles verlief nach Plan. Fragt nicht, nach wessen." },
    { "Ihr seid schon öfter davongekommen, nicht wahr?", "seasoned", "npc", nil, w = 2 },
    { "Wir brauchen längst keine Zeichen mehr, Ihr und ich.", "companion", "npc", nil, w = 3 },
    { "Die Kälte bewahrt, was geschehen ist. Seid vorsichtig.", "cold", nil, nil, w = 2 },
    { "Eure Dämonen gehorchen gut. Noch.", "warlock", nil, nil, w = 3 },
})
add("mysterious", "thanks", "acts", {
    { "legt {target} zum Dank wortlos eine alte Münze hin", nil, "mounted", "hand voice", mute = true },
    { "malt sich zum Dank ein kleines Zeichen in die Handfläche und zeigt es {target}", nil, nil, "hand" },
    { "schließt vor {target} kurz die Augen und neigt sich zum Dank", nil, nil, "eyes head" },
    { "verbeugt sich vor {target} nur so weit wie nötig und murmelt Dank", nil, "mounted", "body voice", mute = true },
    { "legt die behandschuhte Hand auf die Brust und sieht {target} dankend an", "gloves", nil, "hand eyes", w = 2 },
    { "schlägt die Kapuze zurück und zeigt {target} zum Dank das Gesicht", "hood", nil, "hand face hood", w = 2 },
    { "berührt mit der Dolchspitze die eigene Stirn als Dank an {target}", "dagger", nil, "hand head", w = 2 },
    { "neigt den Stab dankend in Richtung {target}", "staff", nil, "hand", w = 3 },
})
add("mysterious", "thanks", "speech", {
    { "Ihr wisst nicht, wie selten ich das sage: Danke." },
    { "Jetzt weiß ich etwas über Euch. Danke." },
    { "Meine Art, mich erkenntlich zu zeigen, wird Euch überraschen." },
    { "Das war kein Zufall, nicht wahr? Habt Dank." },
    { "Zwischen uns braucht es keine Worte. Ich sage sie trotzdem: Danke.", "companion", "npc", nil, w = 3 },
    { "Ich kenne Euren Namen kaum, doch Eure Tat behalte ich.", "stranger", "npc", nil, w = 2 },
    { "Ihr hört viel und sagt wenig. Dafür danke ich Euch.", "innkeeper", nil, nil, w = 3 },
    { "Manches, was Ihr hütet, ist mehr wert als Gold. Habt Dank.", "banker", nil, nil, w = 2 },
})
add("mysterious", "farewell", "acts", {
    { "wendet sich ab und hebt ohne umzublicken die Hand zum Gruß an {target}", nil, nil, "hand body face eyes gone last", mute = true },
    { "weicht Schritt um Schritt zurück und entbietet {target} ein stummes Lebewohl", nil, "mounted inn", "body voice gone", mute = true },
    { "drückt {target} zum Abschied ein schwarzes Steinchen in die Hand", nil, "mounted", "hand contact" },
    { "murmelt {target} ein Lebewohl in fremder Zunge zu", nil, nil, "voice", mute = true },
    { "hüllt sich in den Umhang und nickt {target} zum Abschied zu", "cloak", nil, "hand head", w = 2 },
    { "zeigt {target} zum Abschied unter der Kapuze nur noch ein Lächeln", "hood", nil, "face hood", w = 2 },
    { "tritt mit einem Abschiedsgruß an {target} zwischen die Bäume", "woods outdoors", "mounted", "body gone", w = 2, mute = true },
    { "beugt sich aus dem Sattel und flüstert {target} ein Lebewohl zu", "mounted", nil, "body voice", w = 3, mute = true },
})
add("mysterious", "farewell", "speech", {
    { "Zählt bis zehn. Dann bin ich fort.", nil, "npc" },
    { "Diese Begegnung bleibt unter uns." },
    { "Nehmt dies nicht als Abschied. Nur als Pause." },
    { "Achtet auf Euren Schatten. Er achtet auf Euch." },
    { "Das Licht des Tages verrät zu viel. Ich ziehe mich zurück.", "day", nil, nil, w = 2 },
    { "In dieser Stadt verliert man sich leicht. Absichtlich.", "city", "npc", nil, w = 2 },
    { "Ihr kennt das Zeichen, falls Ihr mich braucht.", "companion", "npc", nil, w = 3 },
    { "Ihr wisst wenig über mich. Vorerst bleibt es so. Lebt wohl.", "stranger", nil, nil, w = 2 },
})

---------------------------------------------------------------- jovial

add("jovial", "toast", "acts", {
    { "balanciert den vollen Becher auf der flachen Hand und prostet {target} zu", nil, "mounted", "hand mug" },
    { "zupft am Krug wie an einer Laute und trinkt dann auf {target}", nil, nil, "hand mug" },
    { "verschüttet beim schwungvollen Anstoßen mit {target} die Hälfte", nil, "mounted", "hand mug clink body" },
    { "räuspert sich wichtig und bringt ein Hoch auf {target} aus", nil, nil, "voice mug" },
    { "hebt den Helm wie einen Humpen und prostet {target} damit zu", "helmet", "selftauren", "hand mug head", w = 2 },
    { "klopft mit dem Löffel an den Krug und trinkt dann feierlich auf {target}", "inn", nil, "hand mug loud", w = 2 },
    { "wirft den Umhang wie eine Schärpe über die Schulter und prostet {target} zu", "cloak", nil, "hand mug body", w = 2 },
    { "prostet {target} im Sattel zu und verfehlt beinahe den Mund", "mounted", nil, "mug face", w = 3 },
})
add("jovial", "toast", "speech", {
    { "Wer jetzt nicht trinkt, muss singen!" },
    { "Ich hatte eine große Rede vorbereitet. Prost!" },
    { "Kinn hoch, Becher höher!" },
    { "Möge Euer Krug tiefer sein als meine Gedanken!" },
    { "So früh schon? Na, ich will ja nicht unhöflich sein!", "morning", nil, nil, w = 2 },
    { "In der großen Stadt trinkt man mit abgespreiztem Finger!", "city", nil, nil, w = 2 },
    { "Ein neues Gesicht! Das muss begossen werden!", "stranger", "npc", nil, w = 3 },
    { "Auf die Unsrigen, die lautesten weit und breit!", "guild", "npc", nil, w = 3 },
})
add("jovial", "victory", "acts", {
    { "vollführt eine Siegerverbeugung und klatscht {target} Beifall", nil, "mounted", "hand body" },
    { "kürt {target} mit großer Geste {zum Helden|zur Heldin} der Stunde", nil, nil, "hand" },
    { "trommelt sich einen Siegeswirbel auf den Bauch und grinst {target} an", nil, nil, "hand face loud" },
    { "hüpft vor Freude um {target} herum", nil, "mounted selftauren selfundead", "body loud" },
    { "hält den Schild wie ein Tablett und serviert {target} darauf den Sieg", "shield", nil, "hand", w = 2 },
    { "pustet lässig über die Schwertklinge und zwinkert {target} zu", "sword", "selfundead", "hand face eyes", w = 2 },
    { "wirbelt den Stab wie [ein Gaukler|eine Gauklerin] und verbeugt sich vor {target}", "staff", "mounted", "hand body", w = 2 },
    { "stellt sich im Sattel auf und jauchzt {target} zu", "mounted", nil, "body voice loud", w = 3 },
})
add("jovial", "victory", "speech", {
    { "Ich beantrage einen Orden. Für jeden von uns zwei!" },
    { "Na, wer sagt's denn!" },
    { "Meine Knie zittern. Vor Heldentum, versteht sich!" },
    { "Ihr rechts, ich links, und alle anderen am Boden!" },
    { "Ein Gespann wie uns müsste man verbieten!", "companion", "npc", nil, w = 3 },
    { "Zurück unter den Lebenden und gleich wieder obenauf!", "returned", "selfundead", nil, w = 2 },
    { "Die alten Bäume haben alles gesehen. Die werden tratschen!", "woods", nil, nil, w = 2 },
    { "Ihr verwandelt Euch, ich staune, der Gegner verliert!", "druid", nil, nil, w = 3 },
})
add("jovial", "thanks", "acts", {
    { "überreicht {target} einen unsichtbaren Orden als Dank", nil, "mounted", "hand" },
    { "drückt {target} dankbar an sich", nil, "mounted outofreach npc stranger", "hand contact body" },
    { "wirft beide Arme hoch und ruft {target} ein Danke zu", nil, nil, "hand voice", mute = true },
    { "macht vor {target} einen übertriebenen Hofknicks zum Dank", nil, "mounted selftauren", "body" },
    { "zieht gerührt den Umhang vors Gesicht und winkt {target} ein Danke zu", "cloak", "mounted", "hand face", w = 2 },
    { "zupft die Handschuhe zurecht und applaudiert {target} dankbar", "gloves", nil, "hand", w = 2 },
    { "salutiert vor {target} und lässt vor lauter Dankbarkeit beinahe den Stab fallen", "staff", nil, "hand", w = 2 },
    { "verbeugt sich zum Dank vor {target} und fällt dabei fast aus dem Sattel", "mounted", nil, "body head", w = 3 },
})
add("jovial", "thanks", "speech", {
    { "Ihr seid ja gemeingefährlich nett!" },
    { "Womit habe ich Euch verdient? Sagt nichts!" },
    { "Ich würde Euch adoptieren, wenn man mich ließe. Danke!" },
    { "Mein Dank ist riesig, mein Beutel leider nicht!" },
    { "Schon wieder ein Danke an Euch! Ich sollte sie bündeln.", "companion", "npc", nil, w = 3 },
    { "Ein Unbekannter mit Herz! Ich dachte, die wären ausgestorben.", "stranger man", "npc", nil, w = 2 },
    { "Danke! Ich komme wieder und koste Euch Nerven.", "trainer", nil, nil, w = 2 },
    { "Meine Münzen wissen, dass sie bei Euch gut schlafen. Danke!", "banker", nil, nil, w = 3 },
})
add("jovial", "farewell", "acts", {
    { "winkt {target} mit beiden Armen wie beim Auslaufen eines Schiffes", nil, nil, "hand body" },
    { "pfeift {target} zum Abschied eine schiefe Fanfare", nil, nil, "voice", mute = true },
    { "wischt sich beim Abschied von {target} eine gespielte Träne ab", nil, "undead selfundead", "eyes face hand" },
    { "schüttelt {target} zum Abschied endlos die Hand", nil, "mounted", "hand contact" },
    { "wedelt {target} mit dem Handschuh ein Lebewohl zu", "gloves", nil, "hand", w = 2 },
    { "wirbelt zum Abschied den Umhang und verneigt sich vor {target}", "cloak", "mounted", "hand body", w = 2 },
    { "klopft zum Abschied einen Takt auf den Schild und grüßt {target}", "shield", nil, "hand loud", w = 2 },
    { "lässt das Reittier vor {target} zum Abschied tänzeln", "mounted", nil, "body", w = 3 },
})
add("jovial", "farewell", "speech", {
    { "Nicht weinen! Ich bin ja nicht aus der Welt." },
    { "So, ich mache mich rar. Das steigert den Wert!" },
    { "Haltet die Laune oben und die Füße trocken!", nil, "tauren" },
    { "Winkt mir ruhig lange nach, ich genieße das!", nil, "npc" },
    { "Ich suche mir Schatten, bevor ich zerfließe!", "hot day", "selfundead", nil, w = 2 },
    { "Wenn ich mich in der Stadt verlaufe, sehen wir uns gleich wieder!", "city", "npc", nil, w = 2 },
    { "Versprecht mir, ohne mich nur halb so viel Spaß zu haben!", "companion", "npc", nil, w = 3 },
    { "Nun kennt Ihr mich. Zurückgeben gilt nicht!", "stranger", "npc", nil, w = 2 },
})

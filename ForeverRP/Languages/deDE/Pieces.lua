local _, FRP = ...

-- German (deDE), written in the language: dev/LANGUAGES.md.
-- Address: the rough tone says "du", the three others "Ihr/Euch" as the client does. Names are never declined.
-- Acts and manners are narration after the name. A manner follows a comma ("mit ...", "ohne ...", absolute
-- accusative); a voiced one is always "und + verb" and follows without comma.
-- Voices are shared by the four tones: neutral sentences, or the rough flag in needs / no.

local P, V = {}, {}

---------------------------------------------------------------- Rough (du)

P.rough = {
acts = {
    { "hebt zwei Finger in Richtung {target}", nil, "present", "hand" },
    { "nickt {target} knapp zu", nil, nil, "head" },
    { "grüßt {target} mit einem Ruck des Kinns", nil, nil, "head" },
    { "brummt {target} einen Gruß entgegen", nil, nil, "voice", mute = true },
    { "grüßt {target} mit einem Schnauben", nil, nil, "voice", mute = true },
    { "bleibt vor {target} stehen", nil, "mounted", "body", weak = true },
    { "baut sich vor {target} auf", nil, "mounted npc", "body", weak = true },
    { "verlangsamt neben {target} den Schritt", nil, "inn mounted npc", "body", weak = true },
    { "klopft {target} auf die Schulter", "known", "mounted outofreach", "hand contact shoulder" },
    { "legt beim Anblick von {target} zwei Finger zum Gruß an die Schläfe", nil, nil, "hand eyes" },
    { "winkt {target} kurz zu", nil, nil, "hand" },
    { "mustert {target} von oben bis unten", "stranger", "npc woman", "eyes", weak = true },
    { "schlägt sich zum Gruß vor {target} mit der Faust an die Brust", nil, nil, "hand" },
    { "spricht {target} ohne Umschweife an", nil, "npc", "voice", weak = true },
    { "rückt für {target} ein Stück zur Seite", nil, "mounted npc present", "body", weak = true },
    { "hebt den Krug in Richtung {target}", "inn", "npc", "hand mug", w = 2 },
    { "schiebt {target} mit dem Fuß einen Hocker hin", "inn", "npc mounted selftauren", "body mug", w = 2 },
    { "lehnt sich neben {target} an die Theke", "inn", "npc", "body", weak = true, w = 2 },
    { "stößt {target} freundschaftlich mit dem Ellbogen an", "companion", "mounted", "body contact", w = 2 },
    { "zügelt das Reittier neben {target}", "mounted", nil, "body hand", weak = true, w = 3 },
    { "streckt {target} eine schwielige Hand hin", "present", "mounted", "hand contact" },
    { "wischt sich die Hand an der Hose ab und reicht sie {target}", "present", "mounted", "hand contact" },
    { "stützt vor {target} die Ellbogen auf den Tresen", "counter", "mounted", "body hand", weak = true, w = 3 },
    { "klopft auf den Tresen vor {target}", "counter", nil, "hand", weak = true, w = 2 },
    { "strafft im Vorbeigehen vor {target} die Schultern", "guard", "mounted", "body shoulder", weak = true, w = 2 },
},
manners = {
    { "und brummt", nil, nil, "voice", voiced = true }, { "und knurrt", nil, "companion", "voice", voiced = true },
    { "und fragt ohne Umschweife", nil, "present", "voice", voiced = true, asks = true }, { "und meint trocken", nil, nil, "voice", voiced = true },
    { "ohne eine Miene zu verziehen", nil, "companion", "face" }, { "mit schiefem Grinsen", nil, nil, "face" },
    { "ohne viel Aufhebens", nil, nil, "face" }, { "die Daumen im Gürtel", "belt", "mounted", "hand" },
    { "die Arme verschränkt", nil, "mounted", "hand" }, { "sich den Nacken kratzend", nil, nil, "hand" },
    { "mit unterdrücktem Gähnen", nil, "day selfundead", "voice face" }, { "die Augen misstrauisch verengt", "stranger", nil, "eyes face" },
    { "mit verstecktem Grinsen", "known", nil, "face" }, { "noch ganz verschlafen", "morning", "selfundead", "eyes face" },
    { "ohne anzuhalten", "greet", "inn mounted npc", "body", mute = true },
    { "die Hände noch rußschwarz", "smithing", nil, "hand craft", w = 2 },
    { "Gesteinsstaub aus dem Bart schüttelnd", "mining beard", nil, "craft", w = 2 },
    { "die Spitzhacke noch auf der Schulter", "mining outdoors", nil, "craft hand shoulder", w = 2 },
    { "die Angel über die Schulter gelegt", "fishing outdoors", nil, "craft hand shoulder", w = 2 },
    { "mit hochgezogenen Schultern gegen die Kälte", "cold", nil, "cold head body shoulder", w = 2 },
    { "sich den Schweiß von der Stirn wischend", "hot", "selfundead", "hot hand", w = 2 },
    { "den Krug noch in der Hand", "inn", nil, "hand mug", w = 2 },
    { "noch mit vollem Mund", "inn", nil, "voice", mute = true, w = 2 },
    { "mit weit zurückgelegtem Kopf", "selfshort tall", "mounted", "eyes head", w = 2 },
    { "ohne aus dem Sattel zu steigen", "mounted", nil, "body", w = 2 },
},
speech = {
    { "{salutation}." }, { "{salutation}, {mein Freund|meine Freundin}.", nil, "known npc" }, { "Kennen wir uns?", "stranger" },
    { "Auch auf Durchreise, was?", "stranger outdoors", "samepeople" }, { "Steh hier nicht so rum.", "stranger outdoors" },
    { "Na, du schon wieder.", "known", "companion" }, { "Und, stehst noch auf den Beinen?", "known" }, { "Was gibt's Neues?", "known" },
    { "Dacht ich's mir doch, dass du das bist.", "known", "companion" }, { "Läuft's bei dir?", "known" },
    { "Da bist du ja wieder! War der Weg gut?", "companion" }, { "Du hast mir fast gefehlt. Aber nur fast.", "companion" },
    { "Hast dich kein bisschen verändert.", "companion", "undead" },
    { "Schon auf den Beinen?", "morning", "npc" }, { "Noch nicht im Bett?", "night", "npc" }, { "Harter Tag, was?", "evening" },
    { "Ganz schön frisch hier.", "cold", nil, "cold", w = 2 }, { "Verdammte Hitze.", "hot", "selfundead", "hot", w = 2 },
    { "Pass auf, wo du hintrittst.", "outdoors", "npc" }, { "Ich mag diesen Ort nicht. Stinkt nach Tod.", "grim", "selfundead", w = 3 },
    { "Viel zu voll hier.", "city", "counter" }, { "Setz dich, das Bier ist gut.", "inn", "npc", "mug", w = 2 },
    { "Wenn du Hunger hast: Der Eintopf geht.", "inn", "npc" },
    { "Wenn deine Rüstung quietscht, weißt du, wo du mich findest.", "smithing known armored", nil, "craft", w = 2 },
    { "Hast du hier irgendwo eine Erzader gesehen?", "mining outdoors", "npc", "craft" },
    { "Dich hätt ich da unten fast übersehen.", "short", "selfshort npc", nil, w = 3 },
    { "Bück dich mal, damit ich dein Gesicht sehe.", "tall selfshort", "npc", nil, w = 2 },
    { "Tut gut, mal einen richtigen Bart zu sehen.", "dwarf man selfdwarf", nil, nil, w = 3 },
    { "Eine Tochter der Berge grüßt man anständig.", "dwarf woman selfdwarf", nil, nil, w = 2 },
    { "Fass nichts an, was knallt, klar?", "gnome", "npc", nil, w = 2 },
    { "Na, fehlt dir hier das Waldesrauschen?", "elf outdoors", "npc woods", nil, w = 2 },
    { "Du siehst aus, als könntest du zupacken.", "human", "npc selfhuman" },
    { "Du siehst aus, als würdest du erst zuschlagen. Passt mir.", "orc", "selforc npc", nil, w = 2 },
    { "Wie schläfst du eigentlich mit solchen Hauern?", "troll", "selftroll npc", nil, w = 2 },
    { "Pass auf, wo du deine Hufe hinsetzt.", "tauren", "selftauren npc", nil, w = 2 },
    { "Dir fehlt da ein Stück. War nur ein Scherz.", "undead", "selfundead npc", nil, w = 2 },
    { "Na, wie läuft es sich auf festem Boden?", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "Hübschen Haufen Blech schleppst du da rum.", "armored", "npc" }, { "Du siehst aus, als könntest du hinlangen.", "warrior", nil, nil, w = 2 },
    { "Finger weg von meinem Beutel, ja?", "rogue", "companion", nil, w = 3 },
    { "Verwandel mich bloß nicht in ein Schaf.", "mage", nil, nil, w = 3 }, { "Deine Dämonen hältst du hoffentlich an der Leine.", "warlock", nil, nil, w = 3 },
    { "Krieg ich eins drüber, zähl ich auf dich.", "healer", "younger", nil, w = 2 }, { "Beißt dein Vieh?", "hunter", nil, nil, w = 2 },
    { "Ein Waffenbruder, den grüß ich gern.", "paladin man selfpaladin", nil, nil, w = 3 }, { "Eine Waffenschwester, die grüß ich gern.", "paladin woman selfpaladin", nil, nil, w = 3 },
    { "In welcher Gestalt kommst du heute?", "druid known", nil, nil, w = 2 },
    { "Noch ganz schön grün, um sich hier rumzutreiben.", "younger outdoors", "npc orc" }, { "Man sagt, mit dir legt man sich besser nicht an.", "seasoned stranger" },
    { "Gleiche Farben, da hält man zusammen.", "guild", nil, nil, w = 2 },
    { "Gib mir was Starkes.", "innkeeper", nil, "mug", w = 4 }, { "Ist für heute Nacht noch ein Bett frei?", "innkeeper", "morning", nil, w = 3 },
    { "Schöner Amboss, den du da hast.", "smith smithing", nil, "craft", w = 4 }, { "Na, glüht die Esse?", "smith", nil, nil, w = 3 },
    { "Zeig mal her, was du auf Lager hast.", "merchant", nil, nil, w = 4 }, { "Komm mir nicht mit Preisen für Fremde.", "merchant", "liked", nil, w = 3 },
    { "Irgendwas Verdächtiges?", "guard", nil, nil, w = 4 }, { "Frieren dir da nicht die Füße ab?", "guard cold", "tauren", "cold", w = 3 },
    { "Haben deine Viecher schon gefressen?", "stables", nil, nil, w = 4 }, { "Ich hab noch ein paar Dinge zu lernen.", "trainer", nil, nil, w = 3 },
    { "Und, beißen sie?", "fisher", nil, nil, w = 4 }, { "Ist mein Geld noch da?", "banker", nil, nil, w = 4 },
    { "Na, was gibt's Schönes?", "npc" }, { "Hast du kurz Zeit?", "npc" }, { "Schön, dich zu sehen.", "npc liked" },
    { "Ich bin {me}.", "present" }, { "{me}. Und wie heißt du?", "present" }, { "Man nennt mich {me}. Merk's dir, ich sag's nur einmal.", "present" },
    { "{me}. Ich red nicht viel, aber mein Wort gilt.", "present" }, { "Wenn dich wer fragt: Du hast {me} getroffen.", "present" },
    { "{me}, [Schmied|Schmiedin]. Was kaputtgeht, mach ich heil.", "present smithing", nil, "craft", w = 2 }, { "{me}. Ich grab, ich hau zu, ich trinke.", "present mining", nil, "craft", w = 2 },
    { "{me}. Setz dich, im Stehen redet's sich schlecht.", "present inn", nil, "mug", w = 2 },
    { "{me}. Ein Magier, hm? Werden wir ja sehen.", "present mage man", nil, nil, w = 2 }, { "{me}. Du weißt, wie man eine Waffe hält. Immerhin.", "present warrior", nil, nil, w = 2 },
    { "Hock dich kurz hin.", nil, "npc" }, { "Fühl dich wie daheim.", "inn", "npc" }, { "Wir rücken zusammen, hier ist Platz.", "inn", "npc mounted" }, { "Was treibt dich her?", nil, "npc" },
    { "Sieh an, Gesellschaft.", nil, "npc" }, { "Ich such grad jemanden zum Schwatzen.", nil, "npc" }, { "Du hast ein ehrliches Gesicht. Mal was anderes.", "stranger" }, { "Was treibst du so?", nil, "npc" },
    { "Immer noch auf Wanderschaft?", "known outdoors" }, { "Immer dieselben, die sich hier rumtreiben, was?", "known" }, { "Ich hab zwei Fragen und wenig Geduld.", "npc" }, { "Ist hier wenigstens noch offen?", "counter" },
    { "Kannst du mir zur Hand gehen?", "npc" }, { "Zu dir kommt man also, was?", "npc", "liked" }, { "Sieht ruhig aus bei dir.", "npc" }, { "{me}. Vergiss das nicht gleich wieder.", "present" },
    { "Ich? {me}. Alles Weitere gibt's beim Bier.", "present" }, { "{me}. Ich sag, was ich denke, ob's passt oder nicht.", "present" }, { "Nenn mich {me}. Brüllen geht auch.", "present" }, { "{me}. Und ich bin laut, nur zur Warnung.", "present" },
},
gestures = {
friend = {
acts = {
    { "drückt {target} herzhaft an sich", nil, "mounted outofreach", "hand contact" }, { "rempelt {target} mit der Schulter an", nil, "mounted outofreach short", "body contact", weak = true },
    { "haut {target} kräftig auf den Rücken", nil, "mounted outofreach", "hand contact" }, { "grunzt beim Anblick von {target} zufrieden", nil, nil, "voice eyes", mute = true },
    { "geht mit ausgebreiteten Armen auf {target} zu", nil, "mounted", "body hand" }, { "nickt {target} wie {einem alten Bekannten|einer alten Bekannten} zu", nil, nil, "head" },
    { "winkt {target} zu sich heran", nil, nil, "hand", weak = true }, { "quetscht {target} zum Gruß beinahe die Finger", nil, "mounted", "hand contact strength" },
    { "zieht für {target} einen Hocker heran", "inn", "mounted", "hand", w = 2 }, { "zügelt beim Anblick von {target} sofort das Reittier", "mounted", nil, "body eyes", weak = true, w = 2 },
    { "strahlt {target} unverhohlen an", nil, nil, "face" },
},
manners = {
    { "mit schlecht versteckter Freude", nil, nil, "face" }, { "mit einem breiten Grinsen", nil, nil, "face" }, { "mit ganzer Kraft", nil, nil, "body strength", after = "contact" },
    { "nach einem kräftigen Schniefen", nil, "selfundead", "voice" },
},
speech = {
    { "Da bist du ja!" }, { "Du lebst also noch?", nil, "undead" }, { "Hat ja lange genug gedauert." }, { "Fast hätt ich mir Sorgen gemacht." }, { "Schön, deine Visage wiederzusehen." },
    { "Wird aber auch Zeit." }, { "Ich hab gewettet, dass du wiederkommst." }, { "Ohne dich ist es stinklangweilig." }, { "Wo waren wir stehen geblieben?" }, { "Hast dich nicht verändert. Schade." },
    { "Los, erzähl. Wen hast du verprügelt?" }, { "Setz dich, du siehst fertig aus.", "inn", "mounted", nil, w = 2 },
    { "Immer noch so flink, wie ich sehe.", "short", "selfshort", nil, w = 2 }, { "Bist du etwa noch gewachsen?", "tall selfshort", nil, nil, w = 2 },
    { "Haben dich deine Dämonen noch nicht gefressen?", "warlock", nil, nil, w = 2 }, { "Und dein Vieh, wie geht's dem?", "hunter", nil, nil, w = 2 },
    { "Erst meinen Beutel her, dann wird umarmt.", "rogue", nil, nil, w = 2 }, { "Der Klan hat nach dir gefragt.", "dwarf selfdwarf", nil, nil, w = 2 },
    { "Komm her, ich muss dir was erzählen." }, { "Deine alten Geschichten hab ich noch im Ohr." }, { "Na, fertig mit Herumstreunen?" }, { "Wenigstens du hast noch dasselbe Gesicht." },
    { "Ist viel Zeit vergangen seither." }, { "Mir hat wer zum Meckern gefehlt." }, { "Holen wir die verlorene Zeit nach?" }, { "Wusst ich's doch, du bist zu stur, um zu verschwinden." },
    { "Dein Platz ist noch frei." },
} },
toast = {
acts = {
    { "knallt den Krug gegen den von {target}", nil, "mounted", "hand mug loud clink" }, { "hebt den Krug zu Ehren von {target}", nil, nil, "hand mug" },
    { "schiebt {target} einen Krug hinüber", "inn", "mounted", "hand mug", w = 2 }, { "stößt mit {target} an", nil, nil, "hand mug clink" },
    { "leert den Krug auf das Wohl von {target}", nil, nil, "hand mug voice drunk", mute = true }, { "schenkt {target} nach und stößt an", nil, "mounted", "hand mug" },
    { "hält {target} die Feldflasche hin", nil, "inn", "hand mug" }, { "donnert zu Ehren von {target} den Krug auf den Tisch", "inn", "mounted", "hand mug loud" },
},
manners = {
    { "ohne einen Tropfen zu verschütten", nil, nil, "body", after = "drunk" }, { "mit einem satten Rülpser", nil, nil, "face", mute = true, after = "drunk" },
    { "mit schiefem Grinsen", nil, nil, "face" }, { "dass es nach allen Seiten spritzt", "inn", nil, "body", after = "clink" }, { "ohne große Umstände", nil, nil, "face" },
},
speech = {
    { "Auf dich!" }, { "Trink, das wärmt.", nil, "hot" }, { "Runter damit!" }, { "Auf die, die nicht mehr da sind.", nil, nil, "loud" }, { "Auf unsere alten Knochen, solange sie halten." },
    { "Wenn's brennt, ist es gut." }, { "Erst trinken, dann reden." }, { "Die nächste geht auf dich." }, { "Auf die Keilerei und alle, die heil rauskommen." },
    { "Du hast Durst, das sieht man." }, { "Langsam, du bist das nicht gewohnt.", "younger" }, { "Endlich jemand, der trinken kann.", "dwarf", nil, nil, w = 2 },
    { "Mal sehen, ob Elfen Bier vertragen.", "elf", "selfelf", nil, w = 2 }, { "Der Schluck ist ja größer als du.", "gnome", "selfshort", w = 2 },
    { "Keine Zaubertricks an meinem Trunk, ja?", "mage", w = 2 }, { "Nichts hilft besser gegen die Kälte.", "cold", nil, "cold", w = 2 },
    { "Bei der Hitze sagt man nicht nein.", "hot", nil, "hot", w = 2 }, { "Das ist der letzte. Na gut, der vorletzte.", "night" }, { "Auf unsere Farben!", "guild", nil, nil, w = 2 },
    { "Auf dein Wohl, und gleich danach auf meins." }, { "Sauf aus, damit wir nachschenken können." }, { "Auf unsere Füße und jeden Weg, den sie geschafft haben.", nil, "selftauren" }, { "Auf alle, die ihre Schulden zahlen." },
    { "Auf Dach, Feuer und Fass.", "inn" }, { "Zum Wohl, und auf morgen pfeifen wir." }, { "Möge deine Kehle nie trocken werden." }, { "Auf alle, die uns das Leben schwer gemacht haben." },
    { "Einen gegen den Durst, einen zum Vergnügen." }, { "Stoß fester an, ich werd langsam taub." }, { "Auf den Ersten, der unterm Tisch liegt.", "inn" }, { "Auf unsere Mütter, die gerade wegschauen." },
    { "Trink, bevor ich's für dich tu." }, { "Auf das Leben, solange es währt." }, { "Du trinkst nicht zum ersten Mal, das seh ich." },
} },
battle = {
acts = {
    { "lässt neben {target} die Knöchel knacken", nil, nil, "hand eyes" }, { "knufft {target} mit dem Ellbogen", nil, "mounted outofreach", "body contact", weak = true },
    { "spuckt in die Hände und nickt {target} zu", nil, nil, "hand head" }, { "stellt sich mit der Waffe schützend vor {target}", "weapon", "mounted", "hand body" },
    { "winkt {target} hinter sich", nil, "seasoned", "hand" }, { "zeigt {target} mit dem Kinn den Feind", nil, nil, "head" },
    { "beißt die Zähne zusammen und schielt zu {target}", nil, nil, "face eyes" }, { "stößt mit der Faust gegen die von {target}", nil, "mounted", "hand contact" },
},
manners = {
    { "den Gürtel enger schnallend", "belt", nil, "hand" }, { "mit rollenden Schultern", nil, nil, "body" }, { "mit grimmiger Vorfreude", nil, nil, "face" },
    { "ohne den Feind aus den Augen zu lassen", nil, nil, "eyes" },
},
speech = {
    { "Denen zeigen wir's!" }, { "Bleib hinten, wenn du Schiss hast.", nil, "seasoned warrior" }, { "Erst hauen, dann reden." }, { "Den Dicksten nehm ich." },
    { "Steh mir nicht im Weg rum." }, { "Wenn ich umfalle, sammelst du mich auf." }, { "Fertig? Ich schon." }, { "Los, bringen wir's hinter uns." }, { "Gleich kracht's." },
    { "Ich hab schon Hässlichere gesehen." }, { "Du zauberst, ich erledige den Rest.", "mage", nil, nil, w = 2 }, { "Du flickst mich wieder zusammen, wenn's schiefgeht, ja?", "healer", nil, nil, w = 2 },
    { "Du und ich, ganz vorn.", "warrior", nil, nil, w = 2 }, { "Dein Vieh und ich gehen zuerst.", "hunter", nil, nil, w = 2 }, { "Ich lenk sie ab, du stichst zu.", "rogue", nil, nil, w = 2 },
    { "Halt deinen Dämon fest, nicht dass er mich beißt.", "warlock", nil, nil, w = 2 }, { "Mach den Bären, das bringt die zur Ruhe.", "druid", nil, nil, w = 2 }, { "Guck zu und lern was.", "younger", nil, nil, w = 2 },
    { "Nach dir. Du weißt, wie's geht.", "seasoned", nil, nil, w = 2 }, { "Ziel auf die Knie, da kommst du gut ran.", "gnome", "selfshort", nil, w = 2 }, { "Um die Knie kümmer ich mich.", "selfshort" },
    { "Spar dir die Luft, gebrüllt wird später." }, { "Bleib an der Seite, ich hol weit aus." }, { "Rein, draufhauen, raus." }, { "Mir jucken schon die Fäuste." },
    { "Aufs Zeichen geht's los. Das Zeichen bin ich." }, { "Bleib in meinem Schatten, der ist breit.", nil, "short" }, { "Mach mir ja Platz." }, { "Keine Sorge, ich hab einen Plan. Zuschlagen." },
    { "Riecht nach Prügelei." },
} },
victory = {
acts = {
    { "versetzt {target} einen freundschaftlichen Knuff", nil, "mounted", "body contact" }, { "wischt sich die Stirn und schaut zu {target}", nil, nil, "hand eyes", weak = true },
    { "verschnauft neben {target}", nil, "selfundead", "body breath", weak = true }, { "reckt {target} die Siegerfaust entgegen", nil, nil, "hand" },
    { "zählt vor {target} die blauen Flecken", nil, nil, "face bumps", weak = true }, { "steckt die Waffe weg und nickt {target} zu", "weapon", nil, "hand head" },
    { "klatscht mit {target} ab", nil, "mounted", "hand contact" }, { "grinst {target} erschöpft an", nil, nil, "face" },
},
manners = {
    { "sich die Schulter knetend", nil, nil, "hand" }, { "sichtlich zufrieden", nil, nil, "face" }, { "schnaufend wie ein Ochse", nil, "selfundead", "voice breath", mute = true },
    { "noch außer Atem", nil, "selfundead", "voice body" },
},
speech = {
    { "Nicht schlecht, was?" }, { "Hab schon Schlimmeres erlebt." }, { "So macht man das." }, { "Du bist noch in einem Stück, immerhin." }, { "Gibt's noch mehr davon?" }, { "Das macht Durst." },
    { "Hast gut hingelangt." }, { "Jederzeit wieder." }, { "Mir tut alles weh. Gutes Zeichen.", nil, "selfundead" }, { "Verrat's keinem, aber ich wär fast ausgerutscht." },
    { "Riecht angebrannt. Gute Arbeit.", "mage", nil, nil, w = 2 }, { "Ohne dich läg ich jetzt da.", "healer", nil, nil, w = 2 }, { "Du haust ordentlich zu.", "warrior", nil, nil, w = 2 },
    { "Dein Vieh hat sich einen Knochen verdient.", "hunter", nil, nil, w = 2 }, { "Deinen Stich hab ich nicht mal kommen sehen.", "rogue", nil, nil, w = 2 }, { "Dein Dämon hat ganz schön geschuftet.", "warlock", nil, nil, w = 2 },
    { "Hast dich gut geschlagen.", "younger", nil, nil, w = 2 }, { "Das meiste hast du gemacht, muss man sagen.", "seasoned", nil, nil, w = 2 }, { "Das muss alles wieder geradegeklopft werden.", "smithing", nil, "craft bumps" },
    { "Wer hat noch alle Zähne?" }, { "So, das wär erledigt." }, { "Wie sehen wir eigentlich aus?" }, { "Ich hab schon ruhigere Nickerchen gehabt." },
    { "Hast die Nerven behalten. Gut." }, { "So. Gibt's was zu essen?", nil, "selfundead" }, { "Das wird denen eine Lehre sein." }, { "Ich hab die Schnauze voll, aber ich würd's wieder tun." },
    { "Die Geschichte muss erzählt werden." },
} },
thanks = {
acts = {
    { "klopft {target} auf die Schulter", nil, "mounted outofreach npc", "hand contact shoulder", weak = true }, { "kratzt sich vor {target} am Nacken", nil, nil, "hand", weak = true },
    { "brummelt {target} einen Dank zu", nil, nil, "voice", mute = true }, { "dankt {target} mit einem Nicken", nil, nil, "head" }, { "dankt {target} mit einem Grunzen", nil, nil, "voice", mute = true },
    { "drückt {target} etwas zu fest die Hand", nil, "mounted", "hand contact", weak = true }, { "dankt {target} mit einem Knuff", nil, "npc mounted", "body contact voice" },
    { "hebt zum Dank die Hand in Richtung {target}", nil, nil, "hand" }, { "starrt vor {target} auf die eigenen Stiefel", "boots", "mounted selftauren", "eyes", weak = true },
},
manners = {
    { "ohne recht hinzusehen", nil, nil, "eyes" }, { "sichtlich verlegen", nil, nil, "face" }, { "um Worte verlegen", nil, nil, "voice", mute = true }, { "nach einem Räuspern", nil, nil, "voice" },
},
speech = {
    { "Danke, hm." }, { "Mensch, danke. Ich schulde dir was." }, { "So was vergess ich nicht. Danke." }, { "Hättest du nicht tun müssen. Danke." }, { "Danke. Die nächste Runde geht auf mich.", nil, "innkeeper" },
    { "Du hast ein gutes Herz. Danke." }, { "Ich kann so was schlecht sagen. Danke." }, { "Danke. Wenn du kräftige Arme brauchst, weißt du Bescheid.", nil, "npc" }, { "Das merk ich mir." }, { "Dank dir. Aber erzähl's nicht weiter." },
    { "Danke. Wenn du was zu flicken hast, das mach ich.", "smithing", "smith", "craft" }, { "Du hast ein großes Herz. Danke.", "short man", "selfshort", nil, w = 2 },
    { "Danke. Bei dir lässt sich's aushalten.", "innkeeper", nil, nil, w = 4 }, { "Danke. Saubere Arbeit.", "smith", nil, nil, w = 4 }, { "Danke. Diesmal hast du mich kaum ausgenommen.", "merchant", nil, nil, w = 4 },
    { "Danke fürs Wachehalten. Da schläft sich's besser.", "guard", nil, nil, w = 4 }, { "Danke, dass du dich um die Tiere kümmerst.", "stables", nil, nil, w = 4 }, { "Danke für die Lektion.", "trainer", nil, nil, w = 4 },
    { "Danke. Pass mir gut auf das Zeug auf.", "banker", nil, nil, w = 4 }, { "Danke. Und heb mir einen schönen Fisch auf.", "fisher", nil, nil, w = 4 },
    { "Das war anständig. Danke." }, { "Danke. Du bist in Ordnung, aber bild dir nichts ein.", nil, "npc" }, { "Das kriegst du zurück, versprochen." }, { "Na dann... danke eben." },
    { "Danke. Für so was hab ich ein langes Gedächtnis." }, { "Das hast du gut gemacht. Danke." }, { "Danke. Irgendwann bin ich dran." }, { "Danke. Da fällt mir ein Stein vom Herzen." },
} },
farewell = {
acts = {
    { "winkt {target} noch einmal und macht kehrt", nil, "mounted", "body hand gone", mute = true }, { "schultert den Sack und verabschiedet sich von {target}", nil, nil, "hand" },
    { "hebt vor dem Aufbruch die Hand in Richtung {target}", nil, nil, "hand" }, { "verabschiedet sich von {target} mit einem Kopfnicken", nil, nil, "head" },
    { "gibt {target} noch einen letzten Klaps auf die Schulter", nil, "npc mounted outofreach", "hand contact" }, { "brummt {target} einen Abschiedsgruß zu", nil, nil, "voice", mute = true },
    { "stößt sich vor {target} vom Tresen ab", "counter", "mounted", "body", weak = true, w = 2 }, { "schiebt den Hocker zurück und verabschiedet sich von {target}", "inn", "npc mounted", "body", w = 2 },
    { "wendet das Reittier und verabschiedet sich von {target}", "mounted", nil, "body hand", w = 3 },
},
manners = {
    { "den Gürtel zurechtrückend", "belt", nil, "hand" }, { "ohne viel Getue", nil, nil, "face" }, { "herzhaft gähnend", "evening", "selfundead", "voice", mute = true }, { "ohne sich noch einmal umzudrehen", nil, nil, "eyes", mute = true, after = "gone" },
},
speech = {
    { "Na dann, bis die Tage!" }, { "So, genug geschwatzt, ich hab zu tun." }, { "Pass auf dich auf." }, { "Sieh zu, dass du am Leben bleibst.", nil, "npc" }, { "Man läuft sich schon wieder über den Weg." }, { "Stirb mir nicht auf dumme Art.", nil, "npc" },
    { "So, ich bin weg." }, { "Bis zum nächsten Mal. Dann zahlst du.", nil, "npc" }, { "Mach's gut!" }, { "Geh schlafen, du siehst elend aus.", "night", "npc" }, { "Ist spät, ich geh heim.", "evening" },
    { "Zieh dich warm an, es beißt.", "cold", nil, "cold", w = 2 }, { "Bleib hier nicht allein.", "grim", "npc", nil, w = 3 }, { "Guck, wo du hintrittst.", "outdoors", "npc" },
    { "Lass dich nicht tottrampeln.", "short", "selfshort", nil, w = 2 }, { "Und spiel nicht so viel mit dem Feuer.", "mage", nil, nil, w = 2 }, { "Und lass deine Finger in deinen eigenen Taschen.", "rogue", nil, nil, w = 2 },
    { "Füttere dein Vieh anständig.", "hunter", nil, nil, w = 2 }, { "Möge dein Krug nie leer werden.", "dwarf selfdwarf", nil, nil, w = 2 }, { "Halt unsere Farben hoch.", "guild", nil, nil, w = 2 },
    { "Stell mir ein Fass kalt.", "innkeeper", nil, nil, w = 4 }, { "Gute Wache. Schlaf nicht ein.", "guard", nil, nil, w = 4 }, { "Lass die Esse nicht ausgehen.", "smith", nil, nil, w = 4 },
    { "Ich komm wieder, wenn ich Geld hab.", "merchant", nil, nil, w = 4 }, { "Gib den Viechern was von mir.", "stables", nil, nil, w = 3 }, { "Ich geh das alles mal üben.", "trainer", nil, nil, w = 4 },
    { "Finger weg von meinem Geld.", "banker", nil, nil, w = 4 }, { "Na dann, guten Fang.", "fisher", nil, nil, w = 4 },
    { "So, der Weg ruft.", nil, "npc" }, { "Gib acht auf deinen Pelz." }, { "Ich mach mich los, bevor ich Wurzeln schlage." }, { "Bis irgendwann." },
    { "Wenn dir wer dumm kommt, sag, du kennst mich." }, { "Grüß deine Leute von mir." }, { "So. Ich geh, und zwar ohne Umdrehen." }, { "Iss unterwegs was, hörst du?", nil, "npc tauren orc dwarf undead" },
    { "Das machen wir mal wieder.", nil, "npc" }, { "Halt die Augen offen und den Bauch voll." }, { "Ich muss los, hab noch ein Stück vor mir.", "outdoors", "npc" }, { "Ich hatte schon schlechtere Gesellschaft." },
    { "Ich lass dich, meine Stiefel werden unruhig.", nil, "selftauren" }, { "Halt dich gerade und hau nicht daneben.", nil, "npc" }, { "Bis bald, wenn die Wege es wollen." },
} },
} }

---------------------------------------------------------------- Noble (Ihr)

P.noble = {
acts = {
    { "nickt {target} achtungsvoll zu", nil, nil, "head" },
    { "verneigt sich vor {target}", nil, "mounted", "body head" },
    { "legt zum Gruß vor {target} die Hand aufs Herz", nil, nil, "hand" },
    { "entbietet {target} einen höflichen Gruß", nil, nil, "voice" },
    { "deutet vor {target} eine Verbeugung an", nil, "mounted", "body" },
    { "bleibt in höflichem Abstand vor {target} stehen", nil, "mounted companion", "body", weak = true },
    { "schenkt {target} einen wohlmeinenden Blick", nil, "seasoned", "eyes face" },
    { "hebt vor {target} die Hand zum Zeichen des Friedens", "stranger", nil, "hand" },
    { "wendet sich {target} zu", nil, nil, "body", weak = true },
    { "tritt an {target} heran", nil, "mounted counter", "body", weak = true },
    { "grüßt {target} voller Respekt", nil, nil, "face" },
    { "lässt {target} den Vortritt", nil, "mounted present npc inn companion", "body" },
    { "senkt vor {target} die Spitze der Waffe", "weapon", "present npc inn city", "hand" },
    { "ergreift den Unterarm von {target}", "known", "mounted", "hand contact" },
    { "legt {target} eine Hand auf die Schulter", "companion", "mounted outofreach", "hand contact", w = 2 },
    { "erhebt sich beim Nahen von {target} vom Tisch", "inn", "npc mounted", "body mug", w = 2 },
    { "bietet {target} mit einer Geste einen Platz an", "inn", "npc mounted", "hand mug", w = 2 },
    { "grüßt {target} vom Sattel herab", "mounted", nil, "body", w = 3 },
    { "zieht den Handschuh aus und reicht {target} die Hand", "present gloves", "mounted", "hand contact" },
    { "tritt höflich vor {target} hin", "present", "mounted", "body", weak = true },
    { "grüßt {target} in aller Form", "guard", nil, "hand", w = 3 },
    { "wartet geduldig am Tresen auf {target}", "counter", "mounted", "eyes", weak = true, w = 2 },
},
manners = {
    { "ohne Eile", nil, nil, "face", after = "body" }, { "mit ernster Miene", nil, "companion", "face" }, { "ein wenig förmlich", "stranger", nil, "face" },
    { "ohne den Blick abzuwenden", nil, "npc", "eyes" }, { "in aufrechter Haltung", nil, "mounted", "body" },
    { "mit feinem Lächeln", "known", nil, "face" }, { "sichtlich erfreut", "companion", nil, "face", w = 2 },
    { "den Umhang gegen die Kälte gerafft", "cold cloak", "selfundead", "hand cold", w = 2 }, { "sich die Stirn betupfend", "hot", "selfundead", "hot hand", w = 2 },
    { "ohne sich die Müdigkeit anmerken zu lassen", "evening", nil, "face" }, { "und sagt leise, um niemanden zu wecken", "night inn", nil, "voice", w = 2, voiced = true, quiet = true },
    { "den Becher beiseitestellend", "inn", nil, "hand mug", w = 2 }, { "noch Ruß vom Ärmel wischend", "smithing", nil, "hand craft", w = 2 },
    { "und spricht mit ruhiger Stimme", nil, nil, "voice", voiced = true }, { "und fragt höflich", nil, nil, "voice", voiced = true, asks = true }, { "und sagt bedächtig", nil, nil, "voice", voiced = true },
    { "dem Reittier den Hals klopfend", "mounted", nil, "hand", w = 2 },
    { "mit freundlichem Nicken", "short", "selfshort npc", "head", w = 2 },
},
speech = {
    { "{salutation}.", nil, "present" }, { "{salutation}. Ich störe doch nicht?" }, { "Möge Euer Weg unter einem guten Stern stehen.", "outdoors", "npc" },
    { "Kann ich Euch behilflich sein?", "stranger" }, { "Ihr scheint Euren Weg zu suchen.", "stranger outdoors" }, { "Es tut wohl, in ein ehrliches Gesicht zu blicken.", "stranger" },
    { "So kreuzen sich unsere Wege erneut.", "known" }, { "Da seid Ihr ja. Wie ergeht es Euch?", "known" }, { "Ich habe Euch in guter Erinnerung behalten.", "known" },
    { "Ihr habt uns sehr gefehlt.", "companion", nil, nil, w = 2 }, { "Es ist mir eine Freude, Euch wohlauf zu sehen.", "companion", "undead", nil, w = 2 },
    { "Ein langer Tag steht bevor.", "morning" }, { "Es ist spät. Gönnt Euch etwas Ruhe.", "night", "npc" }, { "Der Abend ist rasch hereingebrochen.", "evening" },
    { "Nehmt Euch vor der Kälte in Acht, sie verzeiht nichts.", "cold", "npc", "cold", w = 2 }, { "Teilt Euer Wasser gut ein bei dieser Sonne.", "hot day", "npc", "hot", w = 2 },
    { "Dieses Land ist verflucht. Seid auf der Hut.", "grim", nil, nil, w = 3 }, { "Wollt Ihr an meinem Tisch Platz nehmen?", "inn", "npc", "mug", w = 2 },
    { "Diese Stadt schläft wohl nie.", "city night" }, { "Eure Rüstung verlangt nach dem Hammer. Kommt zu mir.", "smithing armored", "npc", "craft", w = 2 },
    { "Die Werke Eures Volkes habe ich stets bewundert.", "dwarf", "selfdwarf npc", nil, w = 2 }, { "Mögen unsere Ahnen über Euch wachen.", "dwarf selfdwarf", nil, nil, w = 3 },
    { "Euer Volk hat wahre Wunder erbaut.", "gnome", "selfgnome npc", nil, w = 2 }, { "Möge der Mond Eure Schritte erhellen.", "elf", nil, nil, w = 2 },
    { "Die Menschen haben den Mut derer, die kurz leben.", "human", "selfhuman npc" }, { "Die Ehre der Orcs steht außer Frage.", "orc", "selforc npc", nil, w = 2 },
    { "Mögen die Loa Euch gewogen sein.", "troll", "selftroll", nil, w = 2 },
    { "Eure Ruhe sei uns ein Vorbild.", "tauren", "selftauren npc", nil, w = 2 }, { "Der Tod hat Euch die guten Sitten nicht genommen.", "undead", "selfundead npc", nil, w = 2 },
    { "Ihr habt die Welt wohl von höher oben gesehen als wir.", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "Euer Arm wird von Wert sein, sollte es Ärger geben.", "warrior", nil, nil, w = 2 },
    { "Das Licht behüte Euch, mein Bruder.", "paladin man selfpaladin", nil, nil, w = 3 }, { "Das Licht behüte Euch, meine Schwester.", "paladin woman selfpaladin", nil, nil, w = 3 },
    { "Eure Gebete wiegen so manche Klinge auf.", "priest", nil, nil, w = 3 }, { "Nutzt Euer Wissen mit Weisheit.", "mage", nil, nil, w = 2 },
    { "Ich richte nicht über Eure Kunst, doch ich behalte sie im Auge.", "warlock", nil, nil, w = 3 }, { "Euer Gefährte macht eine stolze Figur.", "hunter", nil, nil, w = 2 },
    { "Verschwiegenheit ist eine Tugend, so heißt es.", "rogue", nil, nil, w = 2 }, { "Die Natur hat in Euch {einen Hüter|eine Hüterin}.", "druid", nil, nil, w = 2 },
    { "Jeder beginnt einmal. Haltet durch.", "younger", "npc", nil, w = 2 }, { "Euer Ruf eilt Euch voraus.", "seasoned stranger", nil, nil, w = 2 },
    { "Wir dienen demselben Banner.", "guild", nil, nil, w = 2 },
    { "Ein einladendes Haus habt Ihr.", "innkeeper", nil, nil, w = 4 }, { "Hättet Ihr ein Zimmer für die Nacht?", "innkeeper", "morning", nil, w = 3 },
    { "Das ist bemerkenswerte Arbeit.", "smith", nil, nil, w = 3 }, { "Eure Waren genießen einen guten Ruf.", "merchant", nil, nil, w = 4 },
    { "Habt Dank, dass Ihr über uns wacht.", "guard", nil, nil, w = 4 }, { "Eure Tiere sind gut versorgt.", "stables", nil, nil, w = 4 },
    { "Ich komme, um zu lernen, wenn Ihr erlaubt.", "trainer", nil, nil, w = 4 }, { "Ich bewundere Eure Geduld. Ich habe nicht halb so viel.", "fisher", nil, nil, w = 3 },
    { "Mein Erspartes ist bei Euch in guten Händen.", "banker", nil, nil, w = 4 }, { "Bei Euch wird man stets freundlich empfangen.", "npc liked", nil, nil, w = 2 },
    { "Ich bin {me}. Mit wem habe ich die Ehre?", "present" }, { "Gestattet, dass ich mich vorstelle: {me}.", "present" }, { "{me}, zu Euren Diensten.", "present" },
    { "Man nennt mich {me}. Ihr habt von mir nichts zu befürchten.", "present", "seasoned" }, { "Mein Name ist {me}. Braucht Ihr Hilfe, so wendet Euch an mich.", "present" },
    { "{me}. Mein Hammer steht Euch zu Diensten.", "present smithing", nil, "craft", w = 2 }, { "{me}. Erweist Ihr mir die Ehre, Euch zu setzen?", "present inn", nil, "mug", w = 2 },
    { "{me}, Diener des Lichts.", "present selfpaladin selfman", nil, nil, w = 2 }, { "{me}, Dienerin des Lichts.", "present selfpaladin selfwoman", nil, nil, w = 2 },
    { "Welch glückliche Begegnung.", nil, "npc" }, { "Darf ich Euch ein Stück begleiten?", "outdoors", "npc mounted" }, { "Seid mir gegrüßt." }, { "Eure Gesellschaft ist mir eine Ehre.", nil, "npc" },
    { "Möge dieser Tag Euch gnädig sein.", "day" }, { "Man hat mir Gutes von diesem Haus erzählt. Nun weiß ich, weshalb.", "inn", "known" }, { "Lasst uns ein wenig reden, wenn es Euch beliebt." }, { "Zuweilen fügt es der Zufall aufs Beste.", nil, "npc" },
    { "Wie steht es um die Wege in dieser Gegend?", "outdoors" }, { "Ich bräuchte Euren Rat.", "npc" }, { "Verzeiht, dass ich Euch behellige.", "npc" }, { "Schenkt mir einen Augenblick, ich bitte Euch.", "npc" },
    { "Man hat mir empfohlen, mich an Euch zu wenden.", "npc", "liked" }, { "Ich will Eure Zeit nicht über Gebühr beanspruchen.", "npc" }, { "{me}. Es freut mich, Eure Bekanntschaft zu machen.", "present" }, { "Ich heiße {me} und bin ganz Ohr.", "present" },
    { "{me}. Sehr erfreut, Euch zu begegnen.", "present" }, { "{me}. Ich hoffe, wir werden gute Freunde.", "present" }, { "Man ruft mich {me}. Darf ich Euren Namen erfahren?", "present" },
},
gestures = {
friend = {
acts = {
    { "heißt {target} herzlich willkommen", nil, nil, "face" }, { "legt {target} die Hand auf die Schulter", nil, "mounted outofreach", "hand contact", weak = true },
    { "geht {target} mit offenen Händen entgegen", nil, "mounted", "body hand" }, { "drückt {target} lange die Hand", nil, "mounted", "hand contact" },
    { "verneigt sich in aufrichtiger Freude vor {target}", nil, "mounted", "body face head" }, { "erhebt sich zur Begrüßung von {target}", "inn", "mounted", "body", w = 2 },
    { "schließt {target} in die Arme", nil, "mounted outofreach", "hand contact" }, { "grüßt {target} wie ein Mitglied der eigenen Familie", nil, nil, "face", weak = true },
    { "lächelt {target} voller Wärme entgegen", nil, "selfundead", "face" }, { "steigt zur Begrüßung von {target} vom Reittier", "mounted", nil, "body", w = 2 },
},
manners = {
    { "sichtlich beglückt", nil, nil, "face" }, { "mit verhaltener Rührung", nil, nil, "face" }, { "mit warmem Blick", nil, "selfundead", "eyes" },
    { "ohne auf die Etikette zu achten", nil, nil, "face", after = "contact" },
},
speech = {
    { "Eure Gegenwart erfreut mein Herz.", nil, "selfundead" }, { "Die Tage waren lang ohne Euch." }, { "Ein Gesicht, das ich wiederzusehen hoffte." }, { "Ihr habt mir gefehlt, ich gestehe es." },
    { "Ich hoffe, der Weg hat Euch verschont." }, { "Ich schulde Euch noch ein langes Gespräch." }, { "Wie ergeht es den Euren?" }, { "Mehr als einmal habe ich an Euch gedacht." },
    { "Nichts hätte mir größere Freude bereiten können." }, { "Nehmt Platz, ich bitte Euch.", "inn", "mounted", nil, w = 2 }, { "Eure Gebete müssen über mich gewacht haben.", "priest", nil, nil, w = 2 },
    { "Das Licht führt uns wieder zusammen.", "paladin selfpaladin", nil, nil, w = 3 }, { "Eurem treuen Gefährten geht es gut, wie ich sehe.", "hunter", nil, nil, w = 2 },
    { "Hat Euer Schwertarm etwas Ruhe gefunden?", "warrior", nil, nil, w = 2 }, { "Die Meinen fragen oft nach Euch.", "dwarf selfdwarf", nil, nil, w = 2 }, { "Dieser Abend endet schöner, als er begann.", "evening" },
    { "Auf dieses Glück hatte ich kaum noch gehofft." }, { "Meine Gedanken haben Euch auf dem Weg begleitet." }, { "Ich habe dem Wiedersehen entgegengefiebert." }, { "Hier seid Ihr stets zu Hause.", "inn" },
    { "Die Zeit hat nichts ausgelöscht." }, { "Erzählt mir alles, ich bitte Euch." }, { "Der Platz an meiner Seite blieb leer." }, { "Wie viel wir einander zu sagen haben." },
    { "Freundschaft ist der sicherste aller Wälle." },
} },
toast = {
acts = {
    { "erhebt das Glas zu Ehren von {target}", nil, nil, "hand mug" }, { "neigt den Becher in Richtung {target}", nil, nil, "hand mug head" }, { "schenkt {target} ein und erhebt das Glas", nil, "mounted", "hand mug" },
    { "stößt mit {target} an", nil, nil, "hand mug clink" }, { "bringt einen Trinkspruch auf {target} aus", nil, nil, "hand mug" }, { "steht auf und hält {target} das Glas entgegen", "inn", "mounted", "hand mug body", w = 2 },
    { "teilt die Feldflasche mit {target}", nil, "inn", "hand mug" },
},
manners = {
    { "mit feierlichem Ernst", nil, nil, "face" }, { "den Blick fest und offen", nil, nil, "eyes" }, { "mit warmem Blick", nil, "selfundead", "eyes" }, { "mit feinem Lächeln", nil, nil, "face" },
},
speech = {
    { "Auf Euer Wohl und das der Euren." }, { "Auf jene, die nicht mehr unter uns sind." }, { "Auf den Frieden, wann immer er kommen mag." }, { "Möge es Eurem Haus nie an etwas fehlen." },
    { "Auf die Ehre und jene, die sie wahren." }, { "Trinken wir auf diese Begegnung." }, { "Möge uns der Morgen aufrecht finden." }, { "Auf die Straße, die uns zusammenführte." }, { "Auf Euren Mut." },
    { "Nichts geht über ein Zwergenbier, so heißt es.", "dwarf", "selfdwarf", nil, w = 2 }, { "Auf unsere Berge.", "dwarf selfdwarf", nil, nil, w = 3 }, { "Auf unser Banner.", "guild", nil, nil, w = 2 },
    { "Auf das Licht, das uns behütet.", "paladin selfpaladin", nil, nil, w = 2 }, { "Dies wird uns die Kälte vergessen lassen.", "cold", nil, "cold", w = 2 }, { "Möge Euch dieser Abend leicht sein.", "evening" },
    { "Auf Eure ersten Schritte in die Welt.", "younger", nil, nil, w = 2 }, { "Auf Eure Taten, von denen man bis hierher spricht.", "seasoned", nil, nil, w = 2 },
    { "Auf Eure Vorhaben und ihr Gelingen." }, { "Auf das Andenken der Gerechten." }, { "Auf die Freundschaft, die keiner Schwüre bedarf." }, { "Möge dieser Trunk unser gutes Einvernehmen besiegeln." },
    { "Auf das gegebene Wort." }, { "Auf die Herdfeuer, die wir zurückließen." }, { "Auf die Hoffnung, so klein sie auch sei." }, { "Mögen wir noch in zehn Jahren anstoßen." },
    { "Auf Euren guten Stern." }, { "Auf die seltenen Stunden der Ruhe." }, { "Auf jene, die wachen, während wir trinken." }, { "Ich trinke auf Euer Glück." },
    { "Auf die Weisheit, die uns dieser Trunk nicht rauben möge." }, { "Auf alle, die niemanden zum Anstoßen haben." }, { "Möge man Euren Namen stets mit Achtung nennen." },
} },
battle = {
acts = {
    { "stellt sich an die Seite von {target}", nil, "mounted", "body" }, { "hebt die Waffe und gibt {target} ein Zeichen", "weapon", nil, "hand" }, { "sieht {target} fest in die Augen", nil, nil, "eyes", weak = true },
    { "grüßt {target} mit erhobener Waffe", "weapon", nil, "hand" }, { "neigt vor dem Angriff das Haupt in Richtung {target}", nil, nil, "head" }, { "legt an der Seite von {target} die Hand an die Waffe", "weapon", nil, "body face", mute = true },
    { "ergreift den Unterarm von {target}", nil, "mounted", "hand contact", weak = true },
    { "gibt {target} mit erhobener Hand das Zeichen zum Vorrücken", nil, nil, "hand" }, { "nickt {target} entschlossen zu", nil, nil, "head" },
},
manners = {
    { "die Handschuhe straff ziehend", "gloves", nil, "hand" }, { "in vollkommener Ruhe", nil, nil, "face" }, { "ohne zu zittern", nil, nil, "face head" }, { "mit einem leisen Gebet auf den Lippen", "selfpaladin", nil, "voice", mute = true },
},
speech = {
    { "Lasst uns zusammenbleiben." }, { "Was immer geschieht, haltet stand." }, { "Es ist mir eine Ehre, an Eurer Seite zu kämpfen." }, { "Keinen Fußbreit dürfen wir weichen." }, { "Möge unsere Sache uns Kraft verleihen." },
    { "Sollte ich fallen, haltet nicht meinetwegen an." }, { "Treffen wir sicher, und treffen wir gemeinsam." }, { "Niemand wird zurückgelassen." }, { "Schont Euren Atem, es wird dauern." }, { "Ich gebe auf Euch acht. Vorwärts." },
    { "Bleibt hinter mir, Eure Zauber tun den Rest.", "mage", nil, nil, w = 2 }, { "Unser Leben liegt in Euren Händen.", "healer", nil, nil, w = 2 }, { "Halten wir die Reihe, Ihr und ich.", "warrior", nil, nil, w = 2 },
    { "Mögen Eure Schüsse sicher sein.", "hunter", nil, nil, w = 2 }, { "Schlagt zu, wo sie nicht hinsehen.", "rogue", nil, nil, w = 2 }, { "Das Licht ist mit uns.", "paladin selfpaladin", nil, nil, w = 2 },
    { "Möge die Natur mit uns streiten.", "druid", nil, nil, w = 2 }, { "Tut, was nötig ist. Ich stehe dafür ein.", "warlock", nil, nil, w = 2 }, { "Bleibt nah bei mir, so wird alles gut.", "younger", nil, nil, w = 2 },
    { "Ich folge Eurem Beispiel.", "seasoned", nil, nil, w = 2 }, { "Für unser Banner!", "guild", nil, nil, w = 2 },
    { "Wahren wir unsere Ehre, koste es, was es wolle." }, { "Niemanden hätte ich lieber an meiner Seite." }, { "Möge jeder seine Pflicht tun." }, { "Kein Hass. Nur Entschlossenheit." },
    { "Fasst Mut, die Stunde ist gekommen." }, { "Ich bürge mit meinem Leben für das Eure." }, { "Schreiten wir im Gleichschritt voran." }, { "Lassen wir die Furcht hinter uns." },
    { "Für jene, die sich nicht wehren können." },
} },
victory = {
acts = {
    { "salutiert mit der Waffe vor {target}", "weapon", nil, "hand" }, { "nickt {target} anerkennend zu", nil, nil, "head" }, { "atmet an der Seite von {target} auf", nil, "selfundead", "body", weak = true },
    { "verneigt sich tief vor {target}", nil, "mounted", "body head" }, { "reicht {target} die Hand", nil, "mounted", "hand contact" }, { "schaut prüfend nach {target}", nil, nil, "eyes" },
    { "steckt die Waffe weg und wendet sich {target} zu", "weapon", nil, "hand body", weak = true },
},
manners = {
    { "mit müdem Lächeln", nil, nil, "face" }, { "noch außer Atem", nil, "selfundead", "voice body" }, { "mit stiller Erleichterung", nil, nil, "face" }, { "sich den Staub von den Schultern klopfend", nil, nil, "hand body" },
},
speech = {
    { "Gut gekämpft." }, { "Ihr habt Euch tapfer geschlagen." }, { "Seid Ihr wohlauf?" }, { "Der Sieg gebührt uns beiden." }, { "Gedenken wir derer, die gefallen sind." }, { "Möge nun Ruhe einkehren." },
    { "Ohne Euch stünde ich nicht mehr hier." }, { "Unser Mut hat sich gelohnt." }, { "Das war hart. Und wir stehen noch." }, { "Es war mir eine Ehre." },
    { "Eure Zauberkunst war meisterhaft.", "mage", nil, nil, w = 2 }, { "Euch verdanke ich mein Leben.", "healer", nil, nil, w = 2 }, { "Euer Arm hat keinen Augenblick gewankt.", "warrior", nil, nil, w = 2 },
    { "Eurem Gefährten gebührt ein Festmahl.", "hunter", nil, nil, w = 2 }, { "Ihr habt das Zeug zu großen Taten.", "younger", nil, nil, w = 2 }, { "Von Euch kann man viel lernen.", "seasoned", nil, nil, w = 2 }, { "Ehre unserem Banner.", "guild", nil, nil, w = 2 },
    { "Wir dürfen erhobenen Hauptes gehen." }, { "Diesmal hat das Recht obsiegt." }, { "Kommt wieder zu Atem, Ihr habt es Euch verdient.", nil, "undead" }, { "Die Gefahr ist gebannt, fürs Erste." },
    { "Keine Prahlerei. Wir taten, was nötig war." }, { "Lasst uns Eure Rüstung richten.", "smithing armored", nil, "craft" }, { "Davon wird man noch erzählen." },
    { "Mögen die Besiegten Frieden finden." }, { "Stolz erfüllt mich, an Eurer Seite gestanden zu haben." }, { "Nun mögen wir die Waffen ruhen lassen." },
} },
thanks = {
acts = {
    { "verneigt sich dankbar vor {target}", nil, "mounted", "body head" }, { "legt zum Dank vor {target} die Hand aufs Herz", nil, nil, "hand heart" }, { "neigt das Haupt vor {target}", nil, nil, "head", weak = true },
    { "drückt {target} dankbar die Hand", nil, "mounted", "hand contact" }, { "dankt {target} mit warmen Worten", nil, nil, "voice", weak = true },
    { "schenkt {target} ein dankbares Lächeln", nil, nil, "face" }, 
},
manners = {
    { "aus tiefstem Herzen", nil, "selfundead", "face heart" }, { "sichtlich bewegt", nil, nil, "face" }, { "ohne den Blick zu senken", nil, nil, "eyes" }, { "in aller Bescheidenheit", nil, nil, "face" },
},
speech = {
    { "Habt Dank." }, { "Ich stehe in Eurer Schuld." }, { "Eure Güte werde ich nicht vergessen." }, { "Ihr erweist mir einen großen Dienst." }, { "Von Herzen: danke.", nil, "selfundead" },
    { "Nehmt meinen aufrichtigen Dank." }, { "Solche Großmut ist selten." }, { "Ich weiß das sehr zu schätzen." }, { "Ihr hättet es nicht tun müssen. Umso mehr danke ich Euch." }, { "Möge Euch diese Güte vergolten werden." },
    { "Das Licht lohne es Euch.", "selfpaladin" }, { "Habt Dank für Eure Gastfreundschaft.", "innkeeper", nil, nil, w = 4 }, { "Habt Dank für die vortreffliche Arbeit.", "smith", nil, nil, w = 4 },
    { "Habt Dank, Ihr wart sehr zuvorkommend.", "merchant", nil, nil, w = 4 }, { "Habt Dank für Eure Wachsamkeit.", "guard", nil, nil, w = 4 }, { "Habt Dank, dass Ihr so gut für die Tiere sorgt.", "stables", nil, nil, w = 4 },
    { "Habt Dank für die Unterweisung.", "trainer", nil, nil, w = 4 }, { "Habt Dank für Eure Sorgfalt.", "banker", nil, nil, w = 4 }, { "Habt Dank und stets reichen Fang.", "fisher", nil, nil, w = 4 },
    { "Wann immer Ihr mich braucht, ruft nach mir.", nil, "npc" }, { "Eine noble Tat." }, { "Die Meinen sollen davon erfahren." }, { "Mein Dank ist Euch gewiss." },
    { "Auf mein Wort, ich werde es Euch vergelten." }, { "Ich danke Euch, mehr als Worte sagen können." }, { "Es gibt noch edle Seelen auf dieser Welt." }, { "Ihr ehrt mich." },
    { "Ich werde mich dessen würdig erweisen." },
} },
farewell = {
acts = {
    { "verneigt sich zum Abschied vor {target}", nil, "mounted", "body head" }, { "hebt zum Lebewohl die Hand vor {target}", nil, nil, "hand" }, { "nimmt mit einem Nicken Abschied von {target}", nil, nil, "head" },
    { "grüßt {target} ein letztes Mal und geht", nil, "mounted", "body gone last", mute = true }, { "drückt {target} zum Abschied die Hand", nil, "mounted npc", "hand contact" },
    { "wünscht {target} mit leiser Stimme alles Gute", nil, nil, "voice", mute = true }, { "erhebt sich und verabschiedet sich von {target}", "inn", "mounted", "body", w = 2 },
    { "verabschiedet sich von {target} und wendet das Reittier", "mounted", nil, "body gone", mute = true, w = 2 }, { "legt zum Abschied vor {target} die Hand aufs Herz", nil, nil, "hand" },
},
manners = {
    { "nicht ohne Bedauern", nil, nil, "face" }, { "den Umhang zurechtrückend", "cloak", nil, "hand" }, { "in aller Form", nil, nil, "face" },
    { "mit einem letzten Blick zurück", nil, nil, "eyes last", after = "gone", mute = true },
},
speech = {
    { "Lebt wohl." }, { "Möge Euer Weg sicher sein.", nil, "npc" }, { "Auf ein baldiges Wiedersehen." }, { "Gebt auf Euch acht." }, { "Ich muss nun fort. Es war mir eine Freude." },
    { "Mögen sich unsere Wege abermals kreuzen." }, { "Möge das Glück Euch hold bleiben." }, { "Ich empfehle mich." }, { "Grüßt die Euren von mir.", nil, "npc" },
    { "Möge das Licht Euch leuchten.", "selfpaladin" }, { "Geruhsame Nacht.", "night" }, { "Einen ruhigen Abend noch.", "evening" }, { "Hüllt Euch gut ein gegen die Kälte.", "cold", "npc", "cold", w = 2 },
    { "Weilt nicht zu lange an diesem finsteren Ort.", "grim", "npc", nil, w = 3 }, { "Seid wachsam auf den Wegen.", "outdoors", "npc" }, { "Möge Euer Gefährte Euch gut beschützen.", "hunter", nil, nil, w = 2 },
    { "Unser Banner begleite Euch.", "guild", nil, nil, w = 2 }, { "Haltet Euer Haus so warm, wie ich es fand.", "innkeeper", nil, nil, w = 4 }, { "Eine ruhige Wache wünsche ich.", "guard", nil, nil, w = 4 },
    { "Ich werde wiederkommen.", "merchant", nil, nil, w = 3 }, { "Ich will Eure Lehren beherzigen.", "trainer", nil, nil, w = 4 }, { "Möge Euer Amboss nie verstummen.", "smith", nil, nil, w = 4 },
    { "Die Pflicht ruft mich." }, { "Bis uns das Schicksal wieder zusammenführt." }, { "Möge Friede mit Euch gehen." }, { "Ich wünsche Euch alles Gute." },
    { "Haltet Euch wacker." }, { "Es schmerzt, so bald zu scheiden.", nil, "npc" }, { "Ich werde an Euch denken." }, { "Vergesst nicht, dass Ihr auf mich zählen könnt.", nil, "npc" },
    { "Mögen gute Tage vor Euch liegen." },
} },
} }

---------------------------------------------------------------- Mystérieux (Ihr)

P.mysterious = {
acts = {
    { "gibt {target} ein verstohlenes Zeichen", nil, nil, "hand" }, { "grüßt {target} allein mit den Augen", nil, nil, "eyes face voice", mute = true },
    { "neigt kaum merklich den Kopf vor {target}", nil, nil, "head" }, { "beobachtet {target} eine lange Weile", nil, "npc", "eyes", weak = true },
    { "hält wenige Schritte vor {target} inne", nil, "mounted", "body", weak = true }, { "taucht lautlos neben {target} auf", nil, "mounted inn npc", "body voice", weak = true },
    { "deutet in Richtung {target} einen Gruß an", nil, nil, "hand" }, { "berührt beim Anblick von {target} den Rand der Kapuze", "hood", nil, "hand hood" },
    { "richtet langsam den Blick auf {target}", nil, nil, "eyes" }, { "raunt {target} einen Gruß zu", nil, nil, "voice", mute = true },
    { "umrundet {target} mit wachsamem Blick", "stranger", "mounted inn woman", "body eyes" }, { "grüßt {target} aus der Ferne", nil, "npc present", "body" },
    { "beugt sich zu {target} hinüber", nil, "mounted", "body", weak = true },
    { "schiebt sich unauffällig neben {target}", "known", "mounted", "body", weak = true }, { "drückt {target} für einen Augenblick die Hand", "companion", "mounted", "hand contact eyes", w = 2 },
    { "deutet für {target} auf einen leeren Stuhl", "inn", "npc mounted", "hand mug", w = 2 }, { "schiebt {target} ein Glas hin", "inn", "npc mounted", "hand mug", w = 2 },
    { "lenkt das Reittier quer vor {target}", "mounted", "npc", "body", weak = true, w = 2 }, { "lässt {target} zuerst sprechen", "counter", nil, "voice", mute = true, w = 2 },
    { "gibt {target} ein kaum sichtbares Zeichen", "guard", nil, "hand", w = 2 }, { "schlägt vor {target} die Kapuze zurück", "present hood", nil, "hand face hood" },
    { "fasst sich ein Herz und spricht {target} an", "present", nil, "voice hand", weak = true },
},
manners = {
    { "ohne ein Wort", nil, nil, "voice", mute = true }, { "mit undurchdringlicher Miene", nil, nil, "face" }, { "mit rätselhaftem Lächeln", nil, nil, "face" },
    { "ohne aus dem Schatten zu treten", nil, "day mounted", "body" }, { "mit einem Blick über die Schulter", nil, nil, "eyes" },
    { "und haucht", nil, nil, "voice", voiced = true, quiet = true }, { "und raunt", nil, nil, "voice", voiced = true, quiet = true }, { "und flüstert", nil, nil, "voice", voiced = true, quiet = true },
    { "im Stillen die Ausgänge zählend", "inn", nil, "eyes voice", w = 2 }, { "eine Münze zwischen den Fingern drehend", nil, nil, "hand" },
    { "scheinbar unberührt von der Kälte", "cold", nil, "cold face", w = 2 }, { "trotz der Hitze ohne einen Tropfen Schweiß", "hot", nil, "hot face", w = 2 },
    { "fast schon eins mit der Menge", "city", "mounted counter present", "body", mute = true }, { "den Blick zu den Sternen gehoben", "night outdoors", nil, "eyes", w = 2 },
    { "ein Kraut zwischen den Fingern zerreibend", "herbs", nil, "hand craft", w = 2 },
    { "als ginge es um ein Geheimnis", "companion", nil, "face eyes", w = 2 },
},
speech = {
    { "{salutation}. Sprechen wir leise." }, { "Ich habe Euch erwartet.", nil, "present npc" }, { "Ihr seid nicht zufällig hier.", "stranger" }, { "Man beobachtet uns. Tut unbefangen.", nil, "counter" },
    { "Ich habe von Euch gehört.", "stranger" }, { "Eure Schritte sind lauter, als Ihr glaubt.", "stranger outdoors" }, { "Schon wieder Ihr. Das Schicksal ist beharrlich.", "known" },
    { "Ich wusste, dass wir uns wiedersehen.", "known" }, { "Ihr habt Euch verändert seit dem letzten Mal.", "known" },
    { "Vor Euch lasse ich die Deckung sinken. Ein wenig.", "companion", nil, nil, w = 2 }, { "Ich habe nicht vergessen, was wir wissen.", "companion", nil, nil, w = 2 },
    { "Das Morgenlicht verbirgt schlecht, was die Nacht getan hat.", "morning" }, { "Die Nacht hat Ohren.", "night", nil, nil, w = 2 }, { "Die Schatten werden länger.", "evening", "inn city" },
    { "Die Kälte verwischt Spuren. Wie gelegen.", "cold", nil, "cold", w = 2 }, { "Die heiße Erde behält ihre Toten gut.", "hot outdoors", nil, "hot", w = 2 }, { "Hier sprechen die Toten. Hört hin.", "grim", nil, nil, w = 3 },
    { "Dreht Euch nicht um.", "outdoors", "present npc" }, { "In Gasthäusern lernt man vieles.", "inn", nil, nil, w = 2 }, { "Die Menge ist das beste Versteck.", "city", "counter" },
    { "Der Stein vergisst nichts, das wisst Ihr besser als ich.", "dwarf", "selfdwarf", nil, w = 2 }, { "Unsere Väter haben Tore versiegelt, die verschlossen bleiben sollten.", "dwarf selfdwarf", nil, nil, w = 2 },
    { "Eure Zahnräder werden Euch eines Tages verraten.", "gnome", nil, nil, w = 2 }, { "Ihr saht Wälder wachsen. Ich Geheimnisse.", "elf", "selfelf", nil, w = 2 }, { "Die Menschen vergessen rasch. Ich nicht.", "human", "selfhuman" },
    { "Euer Blut erinnert sich. Misstraut ihm.", "orc", nil, nil, w = 2 }, { "Eure Geister sprechen auch zu mir.", "troll", "selftroll", nil, w = 2 }, { "Die Erde hatte mir Eure Schritte angekündigt.", "tauren", "selftauren", nil, w = 2 },
    { "Ihr habt gesehen, was dahinter liegt. Sagt nichts.", "undead", "selfundead", nil, w = 2 }, { "Der Wind hat mir Eure Geheimnisse zugetragen.", "skyborne", nil, nil, w = 2 },
    { "Wir wandeln in denselben Schatten.", "rogue", nil, nil, w = 3 }, { "Magie hat einen Geruch. Ihr tragt ihn.", "mage", nil, nil, w = 3 }, { "Was Euch folgt, ist mehr als nur ein Schatten.", "warlock", nil, nil, w = 3 },
    { "Euer Licht sieht man von weitem. Zu weit.", "healer", "druid shaman", nil, w = 2 }, { "Euer Tier hat mich vor Euch gewittert.", "hunter", nil, nil, w = 3 }, { "Wie viele Gesichter tragt Ihr?", "druid", nil, nil, w = 3 },
    { "Eisen schützt nicht vor allem.", "armored", nil, nil, w = 2 }, { "Ihr ahnt noch nicht, was Euch erwartet.", "younger", "npc", nil, w = 2 }, { "Eure Narben erzählen eine lange Geschichte.", "seasoned", "npc", nil, w = 2 },
    { "Unser Banner verbirgt mehr, als es zeigt.", "guild", nil, nil, w = 2 },
    { "Ein Platz ganz hinten, mit dem Rücken zur Wand.", "innkeeper", w = 4 }, { "Wer hat letzte Nacht hier geschlafen?", "innkeeper", nil, nil, w = 3 }, { "Diese Klinge, für wen habt Ihr sie geschmiedet?", "smith", nil, nil, w = 3 },
    { "Zeigt mir, was Ihr nicht verkauft.", "merchant", nil, nil, w = 4 }, { "Ihr habt nichts gesehen, nicht wahr?", "guard", nil, nil, w = 4 }, { "Eure Tiere sind unruhig heute Abend.", "stables evening", nil, nil, w = 3 },
    { "Eine Lektion fehlt mir noch.", "trainer", nil, nil, w = 4 }, { "Das Wasser gibt stets zurück, was man ihm anvertraut.", "fisher", nil, nil, w = 4 }, { "Hat jemand nach meinem Fach gefragt?", "banker", nil, nil, w = 4 },
    { "Ich hätte eine Frage. Nur eine.", "npc" }, { "Ihr könnt ein Geheimnis wahren. Das gefällt mir.", "npc liked", nil, nil, w = 2 },
    { "Man nennt mich {me}. Manchmal.", "present" }, { "{me}. Vergesst diesen Namen.", "present" }, { "Mein Name? {me}, für heute.", "present" }, { "{me}. Der Rest kommt zu seiner Zeit.", "present" },
    { "Ein Name? Sagen wir {me}.", "present" }, { "{me}. Euren Namen kenne ich bereits.", "present" }, { "{me}. Trinkt und stellt keine Fragen.", "present inn", nil, "mug", w = 2 },
    { "{me}. Ich habe Dinge geschmiedet, die man besser vergisst.", "present smithing", nil, "craft", w = 2 },
    { "Sieh an. Ihr.", "known", "npc" }, { "Ich hätte wetten können, dass Ihr es seid.", "known", "npc" }, { "Ihr habt mich bemerkt. Das gelingt wenigen.", nil, "npc" }, { "Bleibt ruhig. Gehen wir ein Stück.", nil, "npc inn mounted" },
    { "Euer Gesicht sagt mir etwas. Meines sagt Euch nichts.", "stranger" }, { "Manche Begegnungen sind uns bestimmt.", nil, "npc" }, { "Ein weiteres Zeichen. Ich zähle mit." }, { "Sprecht nicht zu laut von mir." },
    { "Hat man Euch hier postiert, oder ist das Zufall?", "stranger" }, { "Die Wände lauschen. Grüßen wir auch sie.", "inn" }, { "Man hat mir von Euch erzählt. Im Flüsterton.", "npc" }, { "War jemand vor mir hier?", "npc" },
    { "Ich bin nicht aus dem Grund hier, den Ihr vermutet.", "npc" }, { "Antwortet, als wäre nichts.", "npc" }, { "Ihr wisst mehr, als Ihr sagt.", "npc" }, { "{me}. Ein Name unter vielen.", "present" },
    { "Sagt ruhig {me}. Andere flüstern es.", "present" }, { "{me}. Schreibt das nirgends auf.", "present" }, { "Ich höre auf den Namen {me}, wenn ich denn höre.", "present" }, { "{me}. Schon ein Geheimnis weniger.", "present" },
},
gestures = {
friend = {
acts = {
    { "nickt {target} wissend zu", nil, nil, "head" }, { "legt {target} flüchtig die Hand auf den Arm", nil, "mounted outofreach", "hand contact" },
    { "tritt aus dem Schatten auf {target} zu", nil, "mounted", "body", weak = true }, { "hebt bei der Ankunft von {target} nur eine Braue", nil, nil, "face", weak = true },
    { "gibt {target} das alte Zeichen", nil, nil, "hand" }, { "fasst {target} kurz am Unterarm", nil, "mounted", "hand contact" },
    { "lächelt {target} beinahe unmerklich an", nil, nil, "face" }, { "rückt für {target} einen Stuhl in den Schatten", "inn", "mounted", "hand", w = 2 },
    { "lenkt das Reittier dicht an {target} heran", "mounted", nil, "body", weak = true, w = 2 },
},
manners = {
    { "ohne jede Überraschung", nil, nil, "face" }, { "mit einem Anflug von Wärme", nil, "selfundead", "face" }, { "nach einem Blick in die Runde", nil, nil, "eyes" }, { "als wäre kein Tag vergangen", nil, nil, "body" },
},
speech = {
    { "Ihr kommt genau zur rechten Stunde." }, { "Ich habe Eure Rückkehr gespürt." }, { "Da seid Ihr. Unversehrt, wie es scheint." }, { "Wir haben einander viel zu erzählen. Später." }, { "Die Karten hatten Euch angekündigt." },
    { "Euer Gesicht ist mir von allen das liebste." }, { "Ihr habt mir gefehlt. Behaltet es für Euch." }, { "Noch immer am Leben. Wie ungewöhnlich für unsereins.", nil, "undead" }, { "Ich habe Euren Platz freigehalten." }, { "Die alten Geheimnisse sind noch sicher." },
    { "Niemand ist Euch gefolgt? Gut." }, { "Was Ihr inzwischen gesehen habt, steht in Euren Augen." }, { "Manche Fäden reißen nie." }, { "Ich hatte Euren Namen erst gestern im Ohr." },
    { "Setzt Euch. Hier hört uns keiner.", "inn", "mounted", nil, w = 2 }, { "Euer Begleiter erkennt mich noch.", "hunter", nil, nil, w = 2 }, { "Eure Finger sind hoffentlich so flink wie einst.", "rogue", nil, nil, w = 2 },
    { "Ihr riecht noch immer nach Zauberei.", "mage", nil, nil, w = 2 }, { "Die Nacht gibt zurück, was sie genommen hat.", "night" }, { "Wo wart Ihr? Nein, sagt es nicht." },
    { "Unsere Wege sind wohl verschlungen." }, { "Ich wusste, das Schweigen würde enden." }, { "Endlich jemand, dem ich nichts erklären muss." },
} },
toast = {
acts = {
    { "hebt den Becher kaum eine Handbreit in Richtung {target}", nil, nil, "hand mug" }, { "schiebt {target} einen vollen Becher zu", nil, "mounted", "hand mug" },
    { "stößt lautlos mit {target} an", nil, nil, "hand mug voice" }, { "trinkt auf {target}", nil, nil, "hand mug" },
    { "neigt das Glas in Richtung {target}", nil, nil, "hand mug head" }, { "schenkt {target} aus einer unbeschrifteten Flasche ein", nil, "mounted", "hand mug" },
    { "reicht {target} eine kleine Flasche", nil, "inn", "hand mug" },
},
manners = {
    { "ohne den Blick abzuwenden", nil, nil, "eyes" }, { "mit rätselhaftem Lächeln", nil, nil, "face" }, { "nach einem Blick zur Tür", "inn", nil, "eyes" }, { "in aller Stille", nil, nil, "voice", mute = true },
    { "ohne eine Miene zu verziehen", nil, nil, "face" },
},
speech = {
    { "Auf das, was ungesagt bleibt." }, { "Auf die Abwesenden. Und auf ihre Geheimnisse." }, { "Trinkt. Fragt später." }, { "Auf den nächsten Morgen, wenn er denn kommt." }, { "Auf alte Schulden." },
    { "Auf jene, die aus dem Schatten wachen." }, { "Auf den letzten Tropfen. Er weiß am meisten." }, { "Auf das Schicksal, das Ohren hat." }, { "Auf verschlossene Türen." }, { "Auf das Vergessen, wenn es uns dient." },
    { "Ein Schluck löst die Zunge. Nehmt Euch in Acht." }, { "Auf den Zufall, falls es ihn gibt." }, { "Auf gute Masken." }, { "Auf die Nacht und ihre Kinder.", "night" }, { "Auf das Feuer, das die Kälte fernhält.", "cold", nil, "cold", w = 2 },
    { "Auf den Schatten, so rar unter dieser Sonne.", "hot day", nil, "hot", w = 2 }, { "Auf die Tiefen und was sie bergen.", "dwarf", nil, nil, w = 2 }, { "Auf Eure Zauber, mögen sie Euch gehorchen.", "mage", nil, nil, w = 2 },
    { "Auf unser Banner und auf das, was dahinter liegt.", "guild", nil, nil, w = 2 }, { "Auf die Toten. Sie hören mit." }, { "Auf das Ende, das noch auf sich warten lässt." }, { "Auf Wege ohne Spuren." },
    { "Jeder Schluck hat einen Grund. Meiner bleibt geheim." }, { "Auf Euch. Mehr sage ich nicht." }, { "Auf das, was wir beide gesehen haben." }, { "Auf die Geduld. Sie wird sich lohnen." }, { "Auf den, der uns gerade belauscht.", "inn" },
} },
battle = {
acts = {
    { "wirft {target} einen wissenden Blick zu", nil, nil, "eyes" }, { "zieht die Kapuze tief ins Gesicht und nickt {target} zu", "hood", nil, "hand head hood" },
    { "tritt lautlos an die Seite von {target}", nil, "mounted", "body voice", weak = true }, { "prüft die Klinge und sieht dann zu {target}", "sword", nil, "hand eyes", weak = true },
    { "gibt {target} ein stummes Zeichen", nil, nil, "hand", mute = true }, { "legt mit Blick auf {target} mahnend einen Finger an die Lippen", nil, nil, "hand eyes" },
    { "zeigt {target} die Flanke des Feindes", nil, nil, "hand" }, { "neigt kurz den Kopf in Richtung {target}", nil, nil, "head" },
},
manners = {
    { "in eisiger Ruhe", nil, nil, "face" }, { "ohne ein Geräusch", nil, nil, "body voice eyes", mute = true }, { "mit schmalen Augen", nil, nil, "eyes" }, { "mit dünnem Lächeln", nil, nil, "face" },
},
speech = {
    { "Still jetzt. Gleich beginnt es." }, { "Ich habe ihr Ende bereits gesehen." }, { "Bleibt bei mir, was auch erscheint." }, { "Schlagt zu, bevor sie begreifen." }, { "Gleich fällt jemand. Sorgen wir dafür, dass es keiner von uns ist." },
    { "Zweifelt später." }, { "Die Zeichen stehen gut. Gut genug." }, { "Lasst sie glauben, wir zögerten." }, { "Achtet auf Euren Rücken. Ich achte mit." }, { "Keine Namen auf dem Feld." },
    { "Was auch geschieht, Ihr habt mich nie gesehen." }, { "Einer von denen weiß schon, dass es vorbei ist." }, { "Ganz ruhig. Sie riechen Furcht." }, { "Zaubert, ich halte sie auf.", "mage", nil, nil, w = 2 },
    { "Haltet Euch am Leben, und damit auch mich.", "healer", nil, nil, w = 2 }, { "Ihr vorn. Ich komme von dort, wo niemand hinsieht.", "warrior", nil, nil, w = 2 }, { "Lasst Euer Tier sie wittern.", "hunter", nil, nil, w = 2 },
    { "Zwei Schatten sind besser als einer.", "rogue", nil, nil, w = 2 }, { "Ruft, wen Ihr rufen müsst. Ich frage nicht.", "warlock", nil, nil, w = 2 }, { "Bleibt hinter mir, und keinen Laut.", "younger", w = 2 },
    { "Die Nacht kämpft auf unserer Seite.", "night" }, { "Es steht geschrieben. Sorgen wir dafür, dass es stimmt." }, { "Folgt mir, oder folgt Eurem Gespür." }, { "Kein Zurück mehr." }, { "Das Schicksal hält den Atem an." },
} },
victory = {
acts = {
    { "wischt schweigend die Klinge ab und nickt {target} zu", "sword", nil, "hand head voice", mute = true }, { "betrachtet {target} mit neuer Aufmerksamkeit", nil, nil, "eyes" },
    { "lässt den Blick über das Feld schweifen und dann zu {target}", nil, nil, "eyes", weak = true }, { "deutet vor {target} eine knappe Verbeugung an", nil, "mounted", "body" },
    { "zieht die Kapuze zurück und atmet neben {target} durch", "hood", "selfundead", "hand body hood", weak = true }, { "tippt {target} leicht gegen die Schulter", nil, "mounted outofreach", "hand contact" },
    { "schenkt {target} ein seltenes Lächeln", nil, nil, "face" },
},
manners = {
    { "scheinbar ungerührt", nil, nil, "face" }, { "noch immer lauschend", nil, nil, "head" }, { "mit einem Blick in die Schatten", nil, nil, "eyes" }, { "mit kaum hörbarem Seufzen", nil, nil, "voice", mute = true },
},
speech = {
    { "So war es vorgesehen." }, { "Wir leben. Fragt nicht, warum." }, { "Sie werden nichts mehr verraten." }, { "Gehen wir, bevor jemand zählt." }, { "Ihr kämpft, als hättet Ihr es schon einmal erlebt." },
    { "Das war nur der erste Faden." }, { "Die Stille steht uns gut." }, { "Ihr habt mehr gezeigt, als Ihr wolltet." }, { "Merkt Euch ihre Gesichter. Oder besser nicht." }, { "Diesmal hat uns das Schicksal übersehen." },
    { "Kein Wort darüber, wie knapp es war." }, { "Eure Magie hat eine Handschrift. Ich habe sie gelesen.", "mage", nil, nil, w = 2 }, { "Ich schulde Eurer Heilkunst mehr, als mir lieb ist.", "healer", nil, nil, w = 2 },
    { "Ihr führt das Eisen wie jemand mit Vergangenheit.", "warrior", nil, nil, w = 2 }, { "Ich sah Euch nicht zustechen. Ein Lob.", "rogue", nil, nil, w = 2 }, { "Für Euren ersten Tanz war das ordentlich.", "younger", nil, nil, w = 2 },
    { "Wer Euch unterschätzt, tut es nur einmal.", "seasoned", nil, nil, w = 2 }, { "Die Unsrigen sollen nur die Hälfte erfahren.", "guild", nil, nil, w = 2 }, { "Der Staub legt sich. Die Fragen bleiben." },
    { "Etwas sah uns zu. Jetzt ist es fort." }, { "Verwischen wir unsere Spuren." }, { "Es ist vorbei. Für heute." }, { "Ich wusste, wer von uns stehen bleibt." },
} },
thanks = {
acts = {
    { "neigt vor {target} schweigend das Haupt", nil, nil, "head voice", mute = true }, { "legt vor {target} zwei Finger an die Lippen und verneigt sich", nil, "mounted", "hand body head" },
    { "dankt {target} mit einem einzigen Blick", nil, nil, "eyes", mute = true }, { "berührt zum Dank vor {target} den Rand der Kapuze", "hood", nil, "hand hood" },
    { "raunt {target} einen Dank zu", nil, nil, "voice", mute = true }, { "drückt {target} verstohlen die Hand", nil, "mounted", "hand contact", weak = true },
    { "prägt sich das Gesicht von {target} gut ein", nil, nil, "face", weak = true },
},
manners = {
    { "mit rätselhaftem Lächeln", nil, nil, "face" }, { "nach langem Schweigen", nil, nil, "voice" }, { "ohne viele Worte", nil, nil, "face voice" }, { "halb im Schatten", nil, "mounted", "body" },
},
speech = {
    { "Das bleibt unvergessen." }, { "Ich schulde Euch einen Gefallen. Wählt ihn weise." }, { "Danke. Niemand muss davon wissen." }, { "Eines Tages werdet Ihr wissen, was das wert war." }, { "Auch Schatten kennen Dankbarkeit." },
    { "Ich führe Buch über solche Dinge." }, { "Danke. Ihr habt mehr getan, als Ihr ahnt." }, { "Das Schicksal hat es gesehen." }, { "Ein Name mehr auf der kurzen Liste." }, { "Ihr überrascht mich. Das geschieht selten." },
    { "Ihr habt etwas gut bei mir. Aber kein Wort darüber." }, { "Danke. Fragt nicht, weshalb es mir so viel bedeutet." }, { "Mein Dank, unter uns." }, { "Ich werde da sein, wenn Ihr nicht damit rechnet.", nil, "npc" },
    { "Danke. Und schweigt darüber, wie ich schweigen werde.", "innkeeper", nil, nil, w = 4 }, { "Gute Arbeit, und keine Fragen. Danke.", "smith", nil, nil, w = 4 }, { "Danke. Ich war niemals hier.", "merchant", nil, nil, w = 4 },
    { "Danke, dass Ihr in die richtige Richtung schaut.", "guard", nil, nil, w = 4 }, { "Danke. Die Tiere wissen, wem sie trauen.", "stables", nil, nil, w = 4 }, { "Danke. Ein Schleier weniger.", "trainer", nil, nil, w = 4 },
    { "Danke für Eure Verschwiegenheit.", "banker", nil, nil, w = 4 }, { "Danke. Am Wasser lernt man schweigen.", "fisher", w = 4 },
    { "Selbstlos? Wie verdächtig. Danke." }, { "Die Waage neigt sich zu Euren Gunsten." }, { "Danke. Behaltet Euer Geheimnis, ich behalte meines." }, { "Nun sind wir durch einen Faden verbunden." },
    { "Ich verbeuge mich selten. Seht gut hin." },
} },
farewell = {
acts = {
    { "gibt {target} ein letztes Zeichen und verschwindet", nil, "mounted counter", "body hand gone last", mute = true }, { "zieht die Kapuze hoch und nickt {target} zu", "hood", nil, "hand head hood" },
    { "nimmt von {target} mit einem Blick Abschied", nil, nil, "eyes last" }, { "hebt zwei Finger in Richtung {target}", nil, nil, "hand" },
    { "zieht sich mit einem letzten Blick auf {target} in den Schatten zurück", nil, "mounted", "body gone eyes last", mute = true }, { "raunt {target} etwas zum Abschied zu", nil, nil, "voice last", mute = true },
    { "deutet vor {target} eine Verbeugung an", nil, "mounted", "body" }, { "wendet ohne Hast das Reittier und nickt {target} zum Abschied zu", "mounted", nil, "body gone", mute = true, w = 3 },
},
manners = {
    { "ohne ein Geräusch", nil, nil, "body voice eyes", mute = true }, { "mit einem letzten rätselhaften Lächeln", nil, nil, "face last" }, { "ohne sich umzuwenden", nil, nil, "eyes", mute = true, after = "gone" }, { "beinahe beiläufig", nil, nil, "face" },
},
speech = {
    { "Wir sehen uns, ehe Ihr es erwartet." }, { "Hütet Eure Zunge und Euren Rücken." }, { "Ich war nie hier." }, { "Wege trennen sich. Manche nur zum Schein." }, { "Traut nicht jedem freundlichen Gesicht." },
    { "Bis die Zeichen uns rufen." }, { "Geht zuerst. Ich warte." }, { "Schaut Euch nicht um.", nil, "npc" }, { "Mögen die Schatten Euch decken." }, { "Man wartet auf mich. Man weiß es nur noch nicht." },
    { "Vergesst, was ich sagte. Oder auch nicht." }, { "Die Sterne werden Euch führen.", "night" }, { "Der Abend verschluckt mich nun.", "evening" }, { "Verweilt nicht. Die Toten sind neugierig.", "grim", nil, nil, w = 3 },
    { "Meidet die offene Straße.", "outdoors", "npc" }, { "Gebt acht, wer nach mir zur Tür hereinkommt.", "innkeeper", nil, nil, w = 4 }, { "Haltet die Augen offen. Oder drückt eines zu.", "guard", nil, nil, w = 4 },
    { "Legt mir beiseite, was nicht für jeden ist.", "merchant", nil, nil, w = 4 }, { "Was Ihr mich gelehrt habt, bleibt unter Verschluss.", "trainer", nil, nil, w = 4 }, { "Lasst die Glut nicht sterben. Sie erzählt viel.", "smith", nil, nil, w = 4 },
    { "Unser Banner findet Euch überall.", "guild", nil, nil, w = 2 }, { "Euer Tier hält besser Wache als jeder Zauber.", "hunter", nil, nil, w = 2 },
    { "Lebt wohl. Vorerst." }, { "Das Schicksal weiß, wo es uns findet." }, { "Ein Rat noch: schweigt." }, { "Alles Weitere beim nächsten Mal." },
    { "Sucht mich nicht. Ich finde Euch." },
} },
} }

---------------------------------------------------------------- Jovial (Ihr)

P.jovial = {
acts = {
    { "winkt {target} mit beiden Armen zu", nil, "counter", "hand" }, { "grüßt {target} voller Schwung", nil, nil, "face swing" }, { "strahlt beim Anblick von {target} übers ganze Gesicht", "known", nil, "face eyes" },
    { "lüftet vor {target} schwungvoll die Kopfbedeckung", "headgear", "selforc selftauren", "hand" }, { "macht vor {target} einen übertriebenen Kratzfuß", nil, "mounted selforc selftauren", "body" }, { "hüpft zu {target} hinüber", nil, "mounted inn counter selftauren selforc selfundead", "body" },
    { "schlendert auf {target} zu", nil, "mounted", "body", weak = true }, { "ruft {target} fröhlich herbei", nil, nil, "voice mood", weak = true }, { "klatscht beim Anblick von {target} in die Hände", nil, nil, "hand eyes" },
    { "empfängt {target} mit weit offenen Armen", "known", "mounted", "hand" }, { "drückt {target} fest an sich", "companion", "mounted outofreach", "hand contact", w = 2 }, 
    { "zwinkert {target} zu", nil, nil, "eyes" }, { "schenkt {target} ein strahlendes Lächeln", nil, nil, "face" }, { "gesellt sich leichten Schrittes zu {target}", nil, "mounted counter", "body", weak = true },
    { "reckt zu Ehren von {target} den Krug in die Höhe", "inn", "npc", "hand mug", w = 2 }, { "rutscht für {target} auf der Bank beiseite", "inn", "npc mounted", "body mug", w = 2 },
    { "lässt das Reittier um {target} herumtänzeln", "mounted outdoors", "npc", "body", w = 3 }, { "schnappt sich die Hand von {target} und schüttelt sie", "present", "mounted", "hand contact" }, { "hält {target} begeistert die Hand hin", "present", "mounted", "hand face" },
    { "trommelt vor {target} auf den Tresen", "counter", "mounted", "hand", w = 2 }, { "nimmt vor {target} scherzhaft Haltung an", "guard", "mounted", "body", w = 3 },
},
manners = {
    { "mit breitem Lachen", nil, nil, "face voice" }, { "gut gelaunt", nil, nil, "face mood" }, { "ein Liedchen summend", nil, "selforc selfundead", "voice", mute = true }, { "keinen Augenblick stillstehend", nil, "mounted inn selftauren selfundead", "body face eyes" },
    { "beinahe stolpernd", nil, "mounted inn", "body" }, { "und trällert", nil, "selftauren selfundead selforc", "voice", voiced = true }, { "und ruft", nil, "selftauren selfundead", "voice", voiced = true, loud = true }, { "und verkündet vergnügt", nil, "selfundead", "voice", voiced = true },
    { "sich wie eine Katze streckend", "morning", "mounted selfundead selfdwarf selftauren", "hand body swing", w = 2 }, { "und flüstert viel zu laut", "night inn", nil, "voice", w = 2, voiced = true },
    { "in die klammen Finger hauchend", "cold", "selfundead", "hand cold voice", w = 2, mute = true }, { "sich mit der Hand Luft zufächelnd", "hot", "selfundead", "hand hot", w = 2 }, { "ein wenig Bier verschüttend", "inn", nil, "mug hand", w = 2 },
    { "sich mit beiden Ellbogen Platz schaffend", "city", "mounted counter", "body hand" }, { "die Hände voller Ruß", "smithing", nil, "hand craft", w = 2 }, { "die Spitzhacke noch im Arm", "mining outdoors", nil, "craft hand" },
    { "mit der Angelrute fuchtelnd", "fishing outdoors", nil, "craft hand", w = 2 }, { "hoch vom Sattel herab", "mounted", nil, "body", w = 2 },
},
speech = {
    { "{salutation}!", nil, "present" }, { "{salutation}! Was führt Euch her?", nil, "npc" }, { "Was für eine nette Begegnung!", "stranger" }, { "Ihr seht mir aber sympathisch aus!", "stranger" }, { "Endlich ein neues Gesicht!", "stranger" },
    { "Ja, wen haben wir denn da!", "known" }, { "Ihr kommt wie gerufen, mir war langweilig!", "known" }, { "Na, was gibt es Neues?", "known" }, { "Ach, Ihr habt mir gefehlt!", "companion", nil, nil, w = 2 }, { "Da seid Ihr ja endlich! Erzählt mir alles!", "companion", nil, nil, w = 2 },
    { "Schon wach? Und ich dachte, ich wäre als [Einziger|Einzige] auf den Beinen!", "morning", "npc" }, { "Die besten Geschichten beginnen nachts!", "night" }, { "Gibt es nicht bald Abendbrot?", "evening", "inn" },
    { "Ein Wetter zum Liegenbleiben!", "cold", nil, "cold", w = 2 }, { "Auf den Steinen könnte man Eier braten!", "hot day", nil, "hot", w = 2 }, { "Reizendes Fleckchen. Ein bisschen tot vielleicht?", "grim", nil, nil, w = 3 },
    { "Die erste Runde geht auf mich!", "inn", "npc", "mug", w = 2 }, { "Herrlicher Tag für einen Spaziergang!", "outdoors day", "npc grim" }, { "In dieser Stadt kann man sich ja verlaufen!", "city" },
    { "Zwergenbesuch! Der Abend ist gerettet!", "dwarf evening", "selfdwarf npc", nil, w = 3 }, { "Unter Bärtigen versteht man sich!", "dwarf man beard", nil, nil, w = 3 }, { "Sagt mir, dass gleich nichts explodiert!", "gnome", nil, nil, w = 3 },
    { "Ihr werdet auch nie älter, was?", "elf", "selfelf npc", nil, w = 2 }, { "Ach, die Menschen! Immer in Eile!", "human", "selfhuman npc", nil, w = 2 }, { "Na los, ein Witz! Nur ein ganz kleiner!", "orc", "npc", nil, w = 2 },
    { "Ich liebe Eure Haarpracht!", "troll", "npc", nil, w = 2 }, { "Eure Ruhe hätte ich gern, nur für einen Tag!", "tauren", "selftauren npc", nil, w = 2 }, { "Ihr seht blendend aus! Doch, doch, ganz ehrlich!", "undead", "npc", nil, w = 2 }, { "Na, wie ist das Wetter da oben?", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "Was für Schultern! Erinnert mich daran, hinter Euch zu bleiben!", "warrior", "short", nil, w = 2 },
    { "Ein kleines Zauberkunststück für unterwegs?", "mage", nil, nil, w = 3 }, { "Ihr habt nicht zufällig meinen Beutel gesehen?", "rogue", nil, nil, w = 3 }, { "Darf ich Euer Tier mal streicheln?", "hunter", nil, nil, w = 3 },
    { "Schmollt Euer Dämon, oder guckt der immer so?", "warlock", nil, nil, w = 3 }, { "Bär, Katze... man weiß nie, mit wem man redet!", "druid", nil, nil, w = 3 }, { "Mit Euch in der Nähe bin ich ganz beruhigt!", "healer", "druid", nil, w = 2 },
    { "Was für eine Rüstung! Man sieht Euch meilenweit!", "armored", "npc" }, { "Erste große Reise? Ihr werdet sie lieben!", "younger", "npc", nil, w = 2 }, { "Ihr habt sicher Geschichten zu erzählen!", "seasoned", "npc", nil, w = 2 },
    { "Es leben unsere Farben!", "guild", nil, nil, w = 2 }, { "Kommt vorbei, ich mache Euch einen guten Preis aufs Eisen!", "smithing armored", "npc", "craft" },
    { "Das duftet ja bis auf die Straße!", "innkeeper", nil, nil, w = 4 }, { "Euer bestes Bier, und das schlechteste gleich dazu!", "innkeeper", nil, "mug", w = 3 }, { "Das süße Lied des Hammers!", "smith", nil, nil, w = 4 },
    { "Führt mich in Versuchung, ich bin gut gelaunt!", "merchant", nil, nil, w = 4 }, { "Rührt Euch, Soldat!", "guard man", nil, nil, w = 4 }, { "Alles ruhig? Umso besser!", "guard", nil, nil, w = 3 }, { "Prachtkerle sind das, Eure Tiere!", "stables", nil, nil, w = 4 },
    { "Euer schlimmster Lehrling ist zurück!", "trainer", nil, nil, w = 4 }, { "Na, beißen sie gut?", "fisher", nil, nil, w = 4 }, { "Ich will sehen, ob meine Münzen Junge bekommen haben!", "banker", nil, nil, w = 4 },
    { "Ein schöner Tag zum Plaudern, nicht wahr?", "npc day" }, { "Dank Euch fängt mein Tag gleich besser an!", "npc liked morning", nil, nil, w = 2 }, { "Immer treu auf dem Posten!", "npc" },
    { "Ich bin {me}! Und Ihr?", "present" }, { "{me}! Freut mich riesig!", "present" }, { "{me}! Habt Ihr Hunger? Ich immer!", "present inn", "selfundead", w = 2 }, { "Nennt mich {me}, das tun alle!", "present" },
    { "{me}! Merkt Euch den Namen, man wird Lieder darüber singen!", "present" }, { "{me}. Keine Sorge, ich beiße nicht!", "present" }, { "{me}! Ihr trinkt doch etwas mit?", "present inn", nil, "mug", w = 2 },
    { "{me}, [Schmied|Schmiedin] und Frohnatur!", "present smithing", nil, "craft", w = 2 },
    { "Ah, Ihr kommt genau richtig!", nil, "npc" }, { "Wie schön, Leute zu sehen!", nil, "npc" }, { "Ist dieses Lächeln etwa ansteckend?", nil, "npc" }, { "Ratet mal, wer gute Laune hat!", nil, "npc" },
    { "Nur näher, ich beiße bloß in Brot!", nil, "npc" }, { "Kennt Ihr schon das Neueste? Ich auch nicht!", nil, "npc" }, { "Ihr wolltet gerade grüßen, wetten?", nil, "npc" }, { "Sieh an, mein Glücksstern höchstpersönlich!", nil, "npc" },
    { "Na, was macht das große Abenteuer?", "known" }, { "Euch hätte ich unter Tausenden erkannt!", "known" }, { "Ich brauche Euer Können und ein bisschen Nachsicht!", "npc" }, { "Habt Ihr fünf Minuten? Sagen wir zehn!", "npc" },
    { "Hier findet man also die netten Leute?", "npc" }, { "Da bin ich wieder, es gibt kein Entrinnen!", "npc liked" }, { "Nicht bewegen, so seid Ihr perfekt!", "npc" }, { "{me}! Ab jetzt kennen wir uns!", "present" },
    { "{me}! Leicht zu merken, schwer zu vergessen!", "present" }, { "Man nennt mich {me}, vor allem zur Essenszeit!", "present" }, { "{me}, zu Euren Diensten und zu Eurer Unterhaltung!", "present" }, { "Sehr erfreut! Ich bin {me}!", "present" },
},
gestures = {
friend = {
acts = {
    { "fällt {target} um den Hals", nil, "mounted outofreach", "hand contact" }, { "läuft {target} mit offenen Armen entgegen", nil, "mounted", "body hand" },
    { "winkt {target} schon von weitem wild zu", nil, nil, "hand" }, { "macht beim Anblick von {target} einen Freudensprung", nil, "mounted selftauren selforc selfundead", "body eyes" },
    { "schüttelt {target} ausgiebig die Hand", nil, "mounted", "hand contact" }, { "jubelt beim Anblick von {target}", nil, nil, "voice eyes" },
    { "strahlt {target} an", nil, nil, "face" }, { "klopft für {target} neben sich auf die Bank", "inn", "mounted", "hand", w = 2 },
    { "lässt beim Anblick von {target} das Reittier tänzeln", "mounted", nil, "body", weak = true, w = 2 },
},
manners = {
    { "mit breitem Lachen", nil, nil, "face voice" }, { "vor Freude ganz aus dem Häuschen", nil, "selfundead", "face" }, { "mit viel Schwung", nil, nil, "body", after = "contact" }, { "mit leuchtenden Augen", nil, nil, "eyes" },
},
speech = {
    { "Das gibt's doch nicht, Ihr!" }, { "Endlich! Jetzt wird's wieder lustig!" }, { "Ich dachte schon, ein Murloc hätte Euch verschleppt!" }, { "Ihr seht gut aus! Fast so gut wie ich!" }, { "Kommt her, lasst Euch ansehen!" },
    { "Ich hab Euch eine Geschichte aufgehoben!" }, { "Ohne Euch lacht keiner über meine Witze!" }, { "Wo habt Ihr gesteckt, Ihr Herumtreiber?", "man" }, { "Wo habt Ihr gesteckt, Ihr Weltenbummlerin?", "woman" },
    { "Heute ist mein Glückstag!", nil, "night" }, { "Ihr schuldet mir noch ein Getränk. Oder ich Euch?" }, { "Alles noch dran? Wunderbar!", nil, "undead" }, { "Mir ist, als wärt Ihr erst gestern gegangen!" },
    { "Setzt Euch und lasst nichts aus!", "inn", "mounted", nil, w = 2 }, { "Flink wie eh und je!", "short", "selfshort", nil, w = 2 }, { "Noch immer alle Augenbrauen? Respekt!", "mage", nil, nil, w = 2 },
    { "Und Euer Vierbeiner ist auch dabei!", "hunter", nil, nil, w = 2 }, { "Diesmal halte ich meinen Beutel fest!", "rogue", nil, nil, w = 2 },
    { "Was für ein schöner Anblick!" }, { "Ich hab Euch vermisst, aber sagt's nicht weiter!" }, { "Jetzt wird gefeiert!" }, { "Die alte Truppe ist wieder beisammen!" },
    { "Ihr habt nichts verpasst, außer mir!" }, { "Na, wie viele Abenteuer ohne mich?" }, { "Da lacht das Herz!", nil, "selfundead" },
} },
toast = {
acts = {
    { "stößt schwungvoll mit {target} an", nil, nil, "hand mug loud clink" }, { "hält {target} den randvollen Krug hin", nil, nil, "hand mug" },
    { "schiebt {target} einen randvollen Krug hin", "inn", "mounted", "hand mug" }, { "steigt auf die Bank und prostet {target} zu", "inn", "mounted selftauren selfundead", "hand mug body loud", w = 2 },
    { "lässt {target} hochleben", nil, nil, "hand mug voice loud" }, { "reicht {target} die Feldflasche mit einer Verbeugung", nil, "inn mounted", "hand mug body" },
    { "prostet {target} zu", nil, nil, "hand mug" }, { "schenkt {target} großzügig nach", nil, "mounted", "hand mug" },
},
manners = {
    { "dass der Schaum nur so fliegt", nil, nil, "body", after = "clink" }, { "mit breitem Lachen", nil, nil, "face voice" }, { "mit großer Geste", nil, nil, "face" }, { "mit einem Zwinkern", nil, nil, "eyes" },
},
speech = {
    { "Prost!" }, { "Auf uns, sonst tut's ja keiner!" }, { "Hoch damit!" }, { "Auf alle, die noch stehen können!" }, { "Wer zuletzt trinkt, zahlt!" },
    { "Auf meine Gesundheit! Und auf Eure, na gut!", nil, "undead selfundead" }, { "Ein Schluck für den Durst, der Rest aus Höflichkeit!" }, { "Auf das Leben und alles, was schäumt!" }, { "Trinkt, solange es kalt ist!", nil, "cold" },
    { "Auf den Wirt, lang soll er einschenken!", "inn" }, { "Das wärmt bis in die Zehen!", "cold", "selfundead selftauren", "cold", w = 2 }, { "Endlich etwas Nasses bei der Hitze!", "hot", nil, "hot", w = 2 },
    { "Nur noch einen. Das sage ich seit Stunden!", "night inn" }, { "Auf die zwergische Braukunst!", "dwarf", "selfdwarf", nil, w = 2 }, { "Ein Fingerhut für Euch, ein Fass für mich!", "gnome", "selfshort", nil, w = 2 },
    { "Nicht wieder in Wasser verwandeln!", "mage", nil, nil, w = 2 }, { "Auf unsere Farben, mögen sie nie abfärben!", "guild", nil, nil, w = 2 }, { "Auf die Freundschaft und auf volle Fässer!" },
    { "Auf alle Abwesenden, mehr bleibt für uns!" }, { "Runter damit, bevor es verdunstet!" }, { "Auf einen Morgen ohne Kopfweh. Man darf ja träumen!" }, { "Auf Euer Wohl und auf meine leere Börse!" },
    { "Ein Hoch auf den, der das erfunden hat!" }, { "Ohne Schaum ist alles nichts!" }, { "Auf die Liebe! Oder auf den Eintopf!" }, { "Heute wird nicht gegeizt!", nil, "night" }, { "Auf morgen, wenn wir alles doppelt sehen!" },
} },
battle = {
acts = {
    { "zwinkert {target} unternehmungslustig zu", nil, nil, "eyes" }, { "klopft {target} aufmunternd auf die Schulter", nil, "mounted outofreach", "hand contact" },
    { "wiegt die Waffe in der Hand und grinst {target} an", "weapon", nil, "hand face" }, { "hopst neben {target} auf der Stelle", nil, "mounted selftauren selforc selfundead", "body", weak = true },
    { "zeigt {target} den erhobenen Daumen", nil, nil, "hand" }, { "stupst {target} an", nil, "mounted outofreach", "body contact", weak = true },
    { "salutiert schneidig vor {target}", nil, nil, "hand" }, { "grinst {target} frech an", nil, nil, "face" },
},
manners = {
    { "mit breitem Grinsen", nil, nil, "face" }, { "mit übertrieben tapferer Miene", nil, "selforc", "face" }, { "ein Schlachtlied summend", nil, nil, "voice face", mute = true }, { "während die Knie ein wenig schlottern", nil, "mounted selforc", "body" },
},
speech = {
    { "Auf ins Getümmel!" }, { "Wer zuerst umfällt, zahlt die Runde!" }, { "Keine Sorge, ich habe schon mal gewonnen!" }, { "Nach Euch! Ich bestehe darauf!" }, { "Lächelt, das verwirrt sie!" },
    { "Die wissen noch gar nicht, was für ein Glück sie haben!" }, { "Ich zähle mit, und ich schummle!" }, { "Bleibt hübsch heil, ich brauche Gesellschaft!" }, { "Auf drei! Oder gleich, wie Ihr wollt!" }, { "Hat jemand einen Plan? Nein? Herrlich!" },
    { "Nachher wird gegessen, also trödelt nicht!" }, { "Das gibt eine prima Geschichte!" }, { "Zaubert etwas Hübsches!", "mage", nil, nil, w = 2 }, { "Flickt mich bitte vor den anderen!", "healer", nil, nil, w = 2 },
    { "Ihr haut drauf, ich feuere an!", "warrior", nil, nil, w = 2 }, { "Euer Tier darf vorgehen, es hat bessere Zähne!", "hunter", nil, nil, w = 2 }, { "Und im Getümmel bleiben die Finger von meinem Beutel!", "rogue", nil, nil, w = 2 },
    { "Sagt Eurem Dämon, ich gehöre zu Euch!", "warlock", nil, nil, w = 2 }, { "Schaut gut zu, so ungefähr geht das!", "younger", nil, nil, w = 2 }, { "Ich verstecke mich hinter Eurem Ruhm!", "seasoned", nil, nil, w = 2 },
    { "Für Ruhm, Ehre und warmes Essen!" }, { "Nicht drängeln, es sind genug für alle!" }, { "Meine Beine wollen heim, ich überstimme sie!" }, { "Jetzt oder nach dem Frühstück!", "morning" }, { "Zeigen wir ihnen, wie man Spaß hat!" },
} },
victory = {
acts = {
    { "reißt vor {target} jubelnd die Arme hoch", nil, nil, "hand loud" }, { "vollführt vor {target} ein Siegestänzchen", nil, "mounted selftauren", "body loud" },
    { "hält {target} die Hand zum Abklatschen hin", nil, "mounted", "hand contact" }, { "lässt sich prustend neben {target} auf den Boden fallen", "outdoors", "mounted city", "body standing", weak = true },
    { "lacht {target} erleichtert zu", nil, nil, "face voice" }, { "reißt sich vor {target} übermütig die Kopfbedeckung herunter", "headgear", "selforc selftauren", "hand" },
    { "klopft sich selbst auf die Schulter und zwinkert {target} zu", nil, nil, "hand eyes loud" }, { "grinst {target} über beide Ohren an", nil, nil, "face" },
},
manners = {
    { "völlig außer Puste", nil, "selfundead", "voice body" }, { "stolz wie ein Gockel", nil, nil, "face" }, { "sich den Staub aus den Kleidern klopfend", nil, nil, "hand" }, { "mit zitternden Knien", nil, "mounted", "body" },
},
speech = {
    { "Gewonnen! Ich hab's ja immer gesagt!" }, { "Habt Ihr das gesehen? Sagt, dass Ihr es gesehen habt!" }, { "Wir sind großartig, ganz unter uns gesagt!" }, { "Alle Finger noch da? Zählt nach!" }, { "Das war ja leicht. Na ja. Fast." },
    { "Darauf müssen wir anstoßen!" }, { "Wir stehen noch, die anderen nicht. So mag ich das!", nil, nil, "standing" }, { "Ich hatte überhaupt keine Angst. Kaum." }, { "In meiner Fassung wird es ein Drache gewesen sein!" }, { "Noch einmal? Nein? Gut!" },
    { "Schöner Zauber! Meine Brauen leben noch!", "mage", nil, nil, w = 2 }, { "Ihr habt mich geflickt wie neu!", "healer", nil, nil, w = 2 }, { "Ihr haut zu wie ein Gewitter!", "warrior", nil, nil, w = 2 },
    { "Ein Leckerchen für das brave Tier!", "hunter", nil, nil, w = 2 }, { "Ihr wart weg, dann war der Gegner weg. Prima!", "rogue", nil, nil, w = 2 }, { "Für den Anfang gar nicht übel!", "younger", nil, nil, w = 2 },
    { "Ich habe tatkräftig beim Zusehen geholfen!", "seasoned", nil, nil, w = 2 }, { "Unsere Farben stehen uns gut!", "guild", nil, nil, w = 2 }, { "Jetzt habe ich Hunger wie ein Wolf!", nil, "selfundead" },
    { "Seht uns an, zwei Helden mit Muskelkater!" }, { "Davon erzähle ich noch meinen Enkeln!" }, { "Ich brauche ein Bad und ein Lied!" }, { "Gut gemacht, wir beide, vor allem ich!" },
    { "Lebendig und gut gelaunt, was will man mehr?", nil, "selfundead" }, { "Schreibt das auf, sonst glaubt's keiner!" },
} },
thanks = {
acts = {
    { "verbeugt sich schwungvoll vor {target}", nil, "mounted", "body" }, { "wirft {target} eine Kusshand zu", "companion", "selforc selftauren", "hand", w = 2 },
    { "dankt {target} mit beiden erhobenen Daumen", nil, nil, "hand" }, { "schüttelt {target} begeistert die Hand", nil, "mounted", "hand contact" },
    { "entblößt vor {target} dankbar das Haupt", "headgear", nil, "hand" }, { "strahlt {target} dankbar an", nil, nil, "face" }, { "legt beide Hände aufs Herz und sieht {target} an", nil, nil, "hand eyes" },
    { "nickt {target} zum Dank vergnügt zu", nil, nil, "head" },
},
manners = {
    { "mit einem Zwinkern", nil, nil, "eyes" }, { "übers ganze Gesicht strahlend", nil, nil, "face" }, { "mit gespielter Rührung", nil, nil, "face" }, 
},
speech = {
    { "Tausend Dank!" }, { "Ihr seid ein Schatz!" }, { "Danke! Dafür dürft Ihr über meinen nächsten Witz lachen!" }, { "Das hat meinen Tag gerettet!" }, { "Ich wusste doch, es gibt noch nette Leute!" },
    { "Danke, danke, und nochmals danke!" }, { "Wie lieb von Euch!" }, { "Ich werde Euren Namen in Liedern preisen. Falsch, aber laut!" }, { "Jetzt schulde ich Euch was. Bitte nichts Teures!" }, { "Ihr macht das einfach so? Großartig!" },
    { "Danke! Die nächste Runde geht auf mich!", nil, "innkeeper" }, { "Danke! Bei Euch schmeckt sogar das Warten!", "innkeeper", nil, nil, w = 4 }, { "Danke! Das hält bestimmt länger als ich!", "smith", nil, nil, w = 4 },
    { "Danke! Mein Beutel weint, ich nicht!", "merchant", nil, nil, w = 4 }, { "Danke! Mit Euch auf Posten schläft es sich prima!", "guard", nil, nil, w = 4 }, { "Danke! Und ein Extrakraulen für die Tiere!", "stables", nil, nil, w = 4 },
    { "Danke! Ich bin gleich ein bisschen klüger!", "trainer", nil, nil, w = 4 }, { "Danke! Gebt gut auf meine Schätze acht!", "banker", nil, nil, w = 4 }, { "Danke! Mögen sie alle anbeißen!", "fisher", nil, nil, w = 4 },
    { "Ich könnte Euch drücken. Ich tu's aber nicht!" }, { "Das merke ich mir, ich führe ein Büchlein!" }, { "Ihr habt ein Herz aus Gold!" }, { "Ohne Euch stünde ich schön dumm da!" },
    { "Ach, das wäre doch nicht nötig gewesen! Aber schön!" }, { "Wunderbar, einfach wunderbar!" }, { "Meine Mutter hätte Euch sofort zum Essen eingeladen!" }, { "Dankeschön, mit Schleife drum!" },
} },
farewell = {
acts = {
    { "winkt {target} zu und hüpft davon", nil, "mounted selftauren counter selforc selfundead", "body hand gone", mute = true }, { "tippt sich zum Abschied vor {target} fröhlich an die Kopfbedeckung", "headgear", "selforc selftauren", "hand" },
    { "verabschiedet sich von {target} mit einer großen Verbeugung", nil, "mounted", "body" }, { "zwinkert {target} zum Abschied zu", nil, nil, "eyes" },
    { "läuft rückwärts davon und winkt {target} dabei", nil, "mounted inn counter", "body hand gone", mute = true }, { "klopft {target} zum Abschied auf die Schulter", nil, "mounted outofreach npc", "hand contact" },
    { "winkt {target} ausgiebig", nil, nil, "hand" }, { "winkt {target} vom davontrabenden Reittier aus", "mounted", nil, "body hand gone", mute = true, w = 3 },
},
manners = {
    { "ein Liedchen pfeifend", nil, "selforc selfundead", "voice", mute = true }, { "mit breitem Lachen", nil, nil, "face" }, { "mit einem Liedchen auf den Lippen", nil, "selforc selfundead", "voice", mute = true }, { "mit gespielten Tränen", nil, "selfundead", "eyes" },
},
speech = {
    { "Bis bald!" }, { "Macht's gut, und macht's lustig!" }, { "Vermisst mich nicht zu sehr!" }, { "Ich geh ja schon, ich geh ja schon!" }, { "Passt auf Euch auf, Ihr seid ein Einzelstück!" },
    { "Beim nächsten Mal habe ich bessere Witze!" }, { "Bleibt fröhlich!" }, { "Tschüss, und keine Dummheiten ohne mich!", nil, "npc selforc selftauren" }, { "Wenn's brennt, ruft jemand anderen!" },
    { "Träumt was Schönes!", "night" }, { "Ab ins Bett, es war ein langer Tag!", "evening" }, { "Haltet Euch warm!", "cold", nil, "cold", w = 2 }, { "Trinkt genug, ich meine Wasser!", "hot", nil, "hot", w = 2 },
    { "Lasst Euch nicht von Gespenstern anquatschen!", "grim", nil, nil, w = 3 }, { "Stolpert nicht, da liegen Steine!", "outdoors", "npc" }, { "Lasst das Bier nicht schal werden!", "innkeeper", nil, nil, w = 4 },
    { "Ich komme wieder, mein Geld leider nicht!", "merchant", nil, nil, w = 4 }, { "Schlaft nicht auf dem Posten ein!", "guard", nil, nil, w = 4 }, { "Ich übe fleißig. Versprochen. Ungefähr!", "trainer", nil, nil, w = 4 },
    { "Volle Netze und dicke Fische!", "fisher", nil, nil, w = 4 }, { "Haut kräftig drauf, aufs Eisen natürlich!", "smith", nil, nil, w = 4 }, { "Gruß auch an Euren Vierbeiner!", "hunter", nil, nil, w = 2 },
    { "Auf Wiedersehen, Ihr wunderbarer Mensch!", "human" }, { "Die Straße ruft, und sie ruft ziemlich laut!" }, { "Ich muss los, mein Magen hat Pläne!", nil, "selfundead" }, { "War mir ein Fest!" },
    { "Ihr werdet mich vermissen, gebt es zu!", nil, "npc" }, { "Grüßt alle, sogar die Langweiler!" }, { "Und weg bin ich!" },
} },
} }

---------------------------------------------------------------- Voices (all tones: neutral, or the rough flag)

V.Dwarf = { accent = "worn",
manners = {
    { "und grollt mit rollendem R", nil, nil, "voice", voiced = true }, { "und brummt in den Bart", "beard", "jovial", "voice", voiced = true }, { "und poltert", nil, "noble mysterious", "voice", voiced = true },
},
speech = {
    greet = { { "Bei meinem Barte, Gesellschaft!", "beard", "npc mysterious" }, { "Ein Gruß aus den Bergen." }, { "Möge der Stein dir fest unter den Füßen sein.", "rough" }, { "Möge der Stein Euch fest unter den Füßen sein.", nil, "rough" },
        { "Macht schon Durst, so ein Tag.", "day", "noble" }, { "Endlich ein ehrliches Gesicht.", nil, "npc" }, { "Ho ho, was für eine Freude!", nil, "mysterious" }, { "Ein gutes Zwergenbier, oder wenigstens ein Bier.", "innkeeper" }, { "Hier wird gutes Eisen geschlagen.", "smith" } },
    present = { { "{me}, aus Khaz Modan, und stolz darauf." }, { "{me}, vom Volk der Berge." }, { "{me}. Harter Schädel, festes Wort." }, { "{me}. Den Namen merkt man sich besser." }, { "{me}. Meine Ahnen haben halb Ironforge ausgehoben." } },
    friend = { { "Bei meinem Barte, endlich!", "beard" }, { "Der Berg war recht leer in letzter Zeit." }, { "Ich hab ein Fass für diesen Tag aufgehoben." }, { "Freundschaft ist wie gutes Eisen. Sie hält." }, { "Das Feuer ist noch warm, und der Platz auch.", nil, "mounted" }, { "Echte Gefährten sind seltener als Mithril." } },
    toast = { { "Auf Khaz Modan!" }, { "Auf die Bärte unserer Väter!" }, { "Möge das Fass keinen Boden haben!" }, { "Austrinken, sonst grollen die Ahnen." }, { "Auf Feuer, Eisen und Bier!" }, { "Den ersten Schluck für den Berg, den Rest für uns." } },
    battle = { { "Für Khaz Modan!" }, { "Stein weicht nicht. Ich auch nicht." }, { "Beim Hammer meiner Väter, vorwärts!" }, { "An diesem Fels beißen die sich die Zähne aus." }, { "Solange ein Zwerg steht, hält die Reihe." }, { "Ironforge, mir nach!", nil, "mysterious" } },
    victory = { { "Khaz Modan steht noch!" }, { "Gute Zwergenarbeit." }, { "Das ist ein ganzes Fass wert." }, { "Mein Schädel war härter als ihrer." }, { "Wir stehen noch. Die nicht.", nil, nil, "standing" }, { "Das haben die Ahnen bis in ihre Hallen gehört." } },
    thanks = { { "Zwergenwort: Das wird vergolten." }, { "Zwerge vergessen keine Schuld." }, { "Danke. Das ist in Stein gemeißelt." }, { "Bei meinen Ahnen, danke." }, { "Danke. Der Berg hat ein gutes Gedächtnis." }, { "Danke. Das wiegt schwer wie Thorium." } },
    farewell = { { "Gut marschieren und heil ankommen!", nil, "npc" }, { "Heißes Eisen und kühles Bier!" }, { "Der Berg ruft." }, { "Die Ahnen mögen die Straße hüten." }, { "Bis zum nächsten Fass!" }, { "In Ironforge gibt's immer ein Feuer und einen Krug.", nil, "city" } },
} }

V.Gnome = {
manners = {
    { "und sprudelt hervor", nil, "noble mysterious", "voice", voiced = true }, { "und erklärt in belehrendem Ton", nil, nil, "voice", voiced = true }, { "und zählt dabei an den Fingern ab", nil, "noble mysterious", "voice hand", voiced = true }, { "und sagt mit heller Stimme", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "Bei allen Schrauben, was für ein Zufall!", nil, "npc mysterious" }, { "Faszinierend, wen man hier so trifft." }, { "Begegnung planmäßig, auf die Minute.", nil, "npc" }, { "Hallo! Ja, hier unten!", "tall", "noble mysterious" },
        { "Heute ist noch nichts explodiert. Verdächtig.", nil, "morning night" }, { "Eine Variable, die ich nicht vorgesehen hatte.", nil, "npc" }, { "Ich bräuchte drei Sprungfedern und eine Idee.", "merchant" }, { "Diese Esse könnte einen Kolben mehr vertragen.", "smith" } },
    present = { { "{me}, aus Gnomeregan. Lange Geschichte." }, { "{me}. Kleiner Wuchs, große Ideen." }, { "{me}. Für den vollen Namen reicht die Zeit nicht." }, { "{me}. Heute noch nichts in die Luft gejagt." }, { "{me}. Ich habe einen Plan und einen Ersatzplan." } },
    friend = { { "Meine Berechnungen haben gestimmt!" }, { "Drei Dinge habe ich seither verbessert. Zwei sind verbrannt." }, { "Wiedersehen beim ersten Versuch geglückt!" }, { "Das kommt in mein Notizbuch, Seite für gute Nachrichten." }, { "Die neue Erfindung muss vorgeführt werden!" }, { "Da fehlte ein Teil im Getriebe. Jetzt ist es da." } },
    toast = { { "Auf Gnomeregan, das wir zurückholen!" }, { "Auf den Fortschritt und auf Löscheimer!" }, { "Genau abgemessen, auf den Vierteltropfen." }, { "Auf fest angezogene Schrauben!" }, { "Auf die Wissenschaft und alle, die sie überleben!" }, { "Wenn es blubbert, ist das normal. Glaube ich." } },
    battle = { { "Nach meinen Berechnungen haben wir eine Chance. Eine kleine." }, { "Für Gnomeregan!" }, { "Alles unter Kontrolle. Fast alles." }, { "Vorsicht, gleich fliegen Funken." }, { "Phase eins: draufhauen. Phase zwei: improvisieren." }, { "Kleines Ziel, großer Vorteil." } },
    victory = { { "Ergebnis wie vorhergesagt!" }, { "Notiz: nächstes Mal fester zuschlagen." }, { "Genau wie auf meinen Plänen. Beinahe." }, { "Nichts kaputt? Nichts Wichtiges?" }, { "Der Plan hat funktioniert. Muss noch herausfinden, warum." }, { "Weniger Knall als erwartet. Schade." } },
    thanks = { { "Danke. Das ist notiert." }, { "Tausend Dank. Tausendzwei, um genau zu sein." }, { "Das verdient eine Erfindung. Danke!" }, { "Danke. So viel Güte war nicht eingerechnet." }, { "Danke. Das hebt alle meine Durchschnittswerte." }, { "Danke. Das Zahnrad, das meinem Tag noch fehlte." } },
    farewell = { { "Ich muss los, da steht noch was auf dem Feuer!" }, { "Meine Uhr sagt, es ist Zeit." }, { "Bis zum nächsten Mal, sofern nichts explodiert." }, { "Bis heute Abend warten noch drei Erfindungen auf mich.", "morning" }, { "Bis dann! Und wenn was tickt: rennen!" }, { "Eine Idee wartet, und Ideen warten nicht gern." } },
} }

V.NightElf = { accent = "unworn",
manners = {
    { "und spricht mit melodischer Stimme", nil, "rough", "voice", voiced = true }, { "und sagt gemessen wie in einem alten Lied", nil, "rough jovial", "voice", voiced = true }, { "und sagt ruhig", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "Ishnu-alah." }, { "Elune-Adore." }, { "Elune-Adore. Die Sterne sind klar.", "night outdoors", "grim", nil, w = 2 }, { "Der Wald grüßt jeden, der leise geht.", "woods" }, { "Möge Elune mit dir sein.", "rough" }, { "Möge Elune mit Euch sein.", nil, "rough" },
        { "Friede sei an diesem Ort." }, { "Nichts eilt unter den Bäumen.", "woods" }, { "Mondbeerensaft, falls das Haus welchen hat.", "innkeeper" } },
    present = { { "Ishnu-alah. Ich bin {me}." }, { "{me}, ein Kind der Sterne." }, { "{me}. Dieser Name ist älter als manches Königreich." }, { "Elune-Adore. Man nennt mich {me}." }, { "{me}, aus Teldrassil." } },
    friend = { { "Unter Freunden zählen die Jahre nicht." }, { "Der Mond hatte diese Rückkehr angekündigt." }, { "Ishnu-alah. Der Wald war sehr still." }, { "Elune sei gepriesen." }, { "Die alten Wurzeln halten noch." }, { "Eine Jahreszeit ohne Freunde währt tausend Jahre." } },
    toast = { { "Auf Elune und ihr Licht." }, { "Auf den Wald, der uns überdauern wird." }, { "Auf jene, die unter den Wurzeln schlafen.", nil, "jovial", "loud" }, { "Auf den Mond und alle, die unter ihm wachen." }, { "Auf zehntausend Jahre und den nächsten Schluck." }, { "Auf Teldrassil und seine hohen Zweige." } },
    battle = { { "Elune lenke unsere Hiebe." }, { "Für Elune!" }, { "Auch der Wald weiß sich zu wehren." }, { "Die Nacht kämpft auf unserer Seite.", "night" }, { "Leise Schritte und sichere Hiebe." }, { "Sie haben den Wald geweckt. Ihr Pech.", "woods" }, { "Ich habe Kriege erlebt, die länger währten als ihr Leben." } },
    victory = { { "Das Gleichgewicht ist wiederhergestellt." }, { "Möge Elune ihnen Ruhe schenken.", nil, "jovial", "loud" }, { "Elune hat über uns gewacht." }, { "Ich habe ruhigere Jahrhunderte erlebt." }, { "Zehntausend Jahre, und ich mag es noch immer nicht." }, { "Ein Blatt ist gefallen. Der Baum steht." } },
    thanks = { { "Möge Elune es dir vergelten.", "rough" }, { "Möge Elune es Euch vergelten.", nil, "rough" }, { "Der Mond wird sich daran erinnern. Danke." }, { "Danke. Eine solche Tat altert nicht." }, { "Danke. In tausend Jahren weiß ich es noch." }, { "Elune sei Zeuge meiner Dankbarkeit." }, { "Danke. Die alten Bäume haben es gehört." } },
    farewell = { { "Ande'thoras-ethil." }, { "Elune-Adore." }, { "Mögen die Sterne den Weg erhellen.", nil, "npc" }, { "Ande'thoras-ethil. Der Mond führt uns wieder zusammen." }, { "Der Mond kennt den Weg." }, { "Ein, zwei Jahrhunderte, dann sprechen wir weiter." }, { "Elune-Adore. Die Wälder warten." } },
} }

V.Human = {
manners = {
    { "und sagt geradeheraus", nil, "mysterious", "voice", voiced = true }, { "und sagt freundlich", nil, "mysterious rough", "voice", voiced = true }, { "und meint nüchtern", nil, "noble", "voice", voiced = true },
},
speech = {
    greet = { { "Möge das Licht dich behüten.", "rough" }, { "Möge das Licht Euch behüten.", nil, "rough" }, { "Beim Licht, ein freundliches Gesicht!", nil, "mysterious" }, { "Harte Zeiten, aber gute Leute.", nil, "mysterious" }, { "Wieder ein Tag geschafft.", "evening" },
        { "Ein Gruß aus Stormwind.", nil, "city" }, { "Ein Gruß kostet nichts, hieß es bei uns daheim." }, { "Die Wache steht, das Reich kann schlafen.", "guard" }, { "Beim Licht, die Straßen sind sehr belebt.", "outdoors", "noble" } },
    present = { { "{me}, aus Stormwind." }, { "{me}. Ein schlichter Name für ein weniger schlichtes Leben." }, { "{me}, aus dem Wald von Elwynn." }, { "{me}. Schon mein Vater trug diesen Namen." }, { "{me}. Weder adlig noch ein Held, aber noch auf den Beinen." } },
    friend = { { "Beim Licht, welche Freude!", nil, "mysterious" }, { "Man wird älter, aber man hält durch." }, { "Das Licht fügt es gut." }, { "Geteiltes Brot schmeckt besser." }, { "Gute Freunde sind mehr wert als eine Burg." }, { "Meine Tür knarrt, aber sie steht offen." } },
    toast = { { "Auf Stormwind!" }, { "Auf den König und auf alle, die das Bier bezahlen!", nil, "noble mysterious" }, { "Auf die Ernte und auf friedliche Tage." }, { "Auf die, die in Westfall ausharren!" }, { "Auf die Unsrigen, die zu früh gingen.", nil, "jovial", "loud" }, { "Auf die Allianz!" }, { "Auf den Sold, wann immer er kommt!", nil, "noble mysterious" } },
    battle = { { "Für die Allianz!" }, { "Für Stormwind!" }, { "Das Licht sei mit uns." }, { "Schilde hoch und kühlen Kopf." }, { "Daheim wartet man. Machen wir schnell." }, { "Menschen fallen oft, aber sie stehen wieder auf." } },
    victory = { { "Die Allianz kann ruhig schlafen." }, { "Das Licht war mit uns." }, { "Das erzählt man sich noch am Feuer." }, { "Stormwind steht." }, { "Beim Licht, es ist vorbei." }, { "Durchzählen, und dann ab ins Warme." } },
    thanks = { { "Das Licht vergelte es." }, { "Danke. Gutes geht nie verloren, sagte meine Mutter." }, { "Beim Licht, danke!" }, { "Danke. Eine helfende Hand ist zehn Schwerter wert." }, { "Danke. Von solchen Leuten bräuchte es mehr." }, { "Danke. Das erinnert mich an daheim." } },
    farewell = { { "Das Licht leuchte auf allen Wegen." }, { "Stormwind ist nie weit.", nil, "city" }, { "Vorsicht auf den Straßen.", nil, "npc" }, { "Das Licht wache über uns alle." }, { "Der Weg ist weit, und es wird früh dunkel.", "evening" }, { "Hohes Korn und kurze Winter!" }, { "Daheim wartet man auf mich." } },
} }

V.Orc = {
manners = {
    { "und grollt tief", nil, nil, "voice", voiced = true }, { "und knurrt kehlig", nil, "noble", "voice", voiced = true }, { "und sagt ohne Umschweife", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "Throm-ka." }, { "Lok'tar." }, { "Die Ahnen sehen uns zu." }, { "Wenige Worte, aber wahre." }, { "Erst die Stärke, dann die Höflichkeit.", nil, "noble" }, { "Mögen die Geister mit uns sein." },
        { "Fleisch, und nicht zu durch.", "innkeeper", "noble" }, { "Eine gute Klinge braucht kein Gold.", "smith" }, { "Sprich. Und fass dich kurz.", "rough", "known" } },
    present = { { "Throm-ka. Ich bin {me}." }, { "{me}. Meine Taten sprechen für mich." }, { "{me}. Mein Klan ist die Horde." }, { "Lok'tar. {me}." }, { "{me}, aus Durotar." }, { "{me}. Ich beuge mich nicht und ich weiche nicht." } },
    friend = { { "Throm-ka! Gut, dieses Gesicht zu sehen." }, { "Nun ist der Klan wieder stärker." }, { "Die Ahnen haben über unsere Wege gewacht." }, { "Lok'tar! Das Lagerfeuer wartet.", nil, "mounted" }, { "Ein Freund aus dem Krieg wiegt zehn Vettern auf." }, { "Gut. Mir fehlte ein starker Arm." } },
    toast = { { "Lok'tar!" }, { "Auf die Horde!" }, { "Auf die Ahnen, die uns trinken sehen." }, { "Auf die Gefallenen und ihr Andenken." }, { "Auf Orgrimmar!" }, { "Auf unsere Narben." }, { "Man trinkt, wie man kämpft: bis zum Letzten." } },
    battle = { { "Lok'tar ogar!" }, { "Für die Horde!" }, { "Sieg oder Tod." }, { "Sollen sie kommen." }, { "Heute ist ein guter Tag zum Kämpfen.", nil, "night" }, { "Keine Gnade. Kein Zurück." }, { "Für Orgrimmar!" } },
    victory = { { "Lok'tar!" }, { "Die Ehre ist gewahrt." }, { "Eine gute Schlacht. Die Ahnen sind zufrieden." }, { "Kraft und Ehre." }, { "Sie haben gut gekämpft. Wir besser." }, { "Ein Feind weniger, eine Geschichte mehr." } },
    thanks = { { "Danke. Bei meiner Ehre, das bleibt unvergessen." }, { "Der Klan vergisst nicht. Danke." }, { "Danke. Eine Ehrenschuld." }, { "Danke. Ein Orc sagt das nicht zweimal." }, { "Die Ahnen haben es gesehen. Danke." }, { "Danke. Im nächsten Kampf stehen wir Seite an Seite.", nil, "npc" } },
    farewell = { { "Aka'Magosh." }, { "Mögen die Ahnen wachen." }, { "Kraft und Ehre." }, { "Einen trägen Feind und eine schnelle Klinge!" }, { "Der Weg gehört uns." }, { "Die Horde ruft." }, { "Genug geredet. Lok'tar." } },
} }

V.Troll = { accent = "isles",
manners = {
    { "und sagt gedehnt", nil, nil, "voice", voiced = true }, { "und kichert leise vor sich hin", nil, "noble", "voice", voiced = true, quiet = true }, { "und raunt in singendem Tonfall", nil, "rough", "voice", voiced = true, quiet = true },
},
speech = {
    greet = { { "Taz'dingo!", nil, "mysterious" }, { "Die Loa haben ein Auge auf uns." }, { "Die Geister sind heute gut drauf.", nil, "night mysterious noble" }, { "Immer mit der Ruhe, Mann.", "man", "noble" }, { "He, Mann, alles klar?", "man", "noble npc" },
        { "Ein Wetter, um mit den Geistern zu plaudern.", "outdoors" }, { "Was Scharfes, und viel davon.", "innkeeper", "noble" }, { "Die Trommeln sagen Gutes über diesen Ort.", nil, "grim" }, { "Was gibt es Neues bei den Geistern?" } },
    present = { { "{me}. Die Darkspear, das ist meine Familie." }, { "Ich bin {me}. Die Loa kennen mich gut." }, { "{me}, vom Stamm der Darkspear." }, { "{me}. Meine Großmutter hat den Namen aus den Knochen gelesen." }, { "Ich bin {me}, Mann.", "man", "noble" }, { "{me}. Die Geister nennen mich anders.", nil, "jovial" } },
    friend = { { "Die Loa haben es mir gesagt." }, { "Die Knochen haben es gesagt. Die Knochen haben immer recht." }, { "Tut gut, dich zu sehen.", "rough" }, { "Tut gut, Euch zu sehen.", nil, "rough" }, { "Heute Abend singen die Trommeln.", "evening" }, { "Das ist ein gutes Omen." }, { "Jetzt sind wir vom selben Stamm." } },
    toast = { { "Auf die Loa!" }, { "Ein Tropfen für die Geister, der Rest für uns." }, { "Das ist gutes Voodoo." }, { "Auf die Darkspear!" }, { "Ein bisschen Feuer im Hals verjagt böse Geister." }, { "Auf die Ahnen, die haben auch Durst." } },
    battle = { { "Taz'dingo!", nil, "mysterious" }, { "Wir zeigen ihnen echtes Voodoo." }, { "Die Loa haben Hunger." }, { "Ganz sachte... und jetzt drauf." }, { "Die Geister sind unterwegs." }, { "Der böse Blick liegt auf ihnen." }, { "Für die Darkspear!" } },
    victory = { { "Das Voodoo ist mit uns." }, { "Die Loa sind zufrieden." }, { "Die Geister sind satt geworden." }, { "Die Darkspear können noch kämpfen." }, { "Das stand in den Knochen." }, { "Locker. Das war ganz locker.", nil, "noble" }, { "Gut gekämpft, Mann.", "man", "noble" } },
    thanks = { { "Die Loa sollen es hundertfach vergelten. Danke." }, { "Die Geister haben alles gesehen. Danke." }, { "Danke. Das ist gutes Voodoo." }, { "Danke. Gute Taten machen gute Geister." }, { "Danke. Mein Stamm wird es erfahren." }, { "Danke. Das verdient einen guten Talisman." }, { "Danke, Mann.", "man", "noble" } },
    farewell = { { "Mögen die Loa ein Auge offen halten." }, { "Die Geister wachen. Ich geh schlafen.", "night" }, { "Vorsicht vor dem Voodoo von Fremden." }, { "Immer schön locker bleiben." }, { "Der böse Blick soll woanders hinschauen." }, { "Die Trommeln rufen mich." }, { "Die Geister kennen den Weg." } },
} }

V.Tauren = { accent = "calm",
manners = {
    { "und sagt bedächtig", nil, nil, "voice", voiced = true }, { "und spricht mit tiefer Stimme", nil, nil, "voice", voiced = true }, { "und sagt nach langem Schweigen", nil, "jovial", "voice", voiced = true },
},
speech = {
    greet = { { "Die Erdenmutter behüte dich.", "rough" }, { "Die Erdenmutter behüte Euch.", nil, "rough" }, { "Die Erdenmutter lächelt über diese Begegnung." }, { "Der Wind riecht gut heute.", "outdoors", "grim night" }, { "Nehmen wir uns Zeit. Das Gras wächst nicht schneller." },
        { "An'she scheint für alle.", "day outdoors" }, { "Mu'sha wacht über uns.", "night outdoors" }, { "Friede sei mit uns." }, { "Die Alten sagen, jede Begegnung sei ein Geschenk." }, { "Ein Kräutersud und ein stabiler Stuhl.", "innkeeper" } },
    present = { { "{me}. Mein Volk lebt nun unter dem Himmel von Mulgore." }, { "{me}. Die Ältesten haben diesen Namen gewählt." }, { "{me}, aus den Ebenen von Mulgore." }, { "Die Erde höre meinen Namen: {me}." }, { "{me}. Ich rede wenig, aber ich höre zu." } },
    friend = { { "Die Erdenmutter fügt es gut." }, { "Der Kreis ist wieder geschlossen." }, { "Die Pfade kreuzen sich immer wieder." }, { "Am Feuer ist es wärmer zu mehreren.", nil, "mounted" }, { "Viel Gras ist gewachsen, seit wir uns sahen." }, { "Die Erdenmutter hat mich erhört." } },
    toast = { { "Auf die Erdenmutter, die uns nährt." }, { "Auf die Ebenen und alle, die sie durchstreifen." }, { "Trinken wir langsam. So ist es besser." }, { "Auf die Ahnen und ihre Geduld." }, { "Auf den Regen und alle, die auf ihn warten." }, { "Auf Thunder Bluff." }, { "Einen Schluck für die Erde, einen für uns." } },
    battle = { { "Die Erdenmutter möge uns vergeben." }, { "Mein Zorn kommt langsam. Nun ist er da." }, { "Der Boden wird beben." }, { "Geradeaus, wie ein Kodo." }, { "Lieber wäre mir der Friede gewesen." }, { "Die Ahnen mögen meinen Arm lenken." }, { "Die Herde stürmt." } },
    victory = { { "Möge die Erde zurücknehmen, was ihr gehört.", nil, "jovial", "loud" }, { "Ehren wir den Kampf, dann vergessen wir ihn.", nil, "jovial", "loud" }, { "Die Ruhe ist zurück. Lauschen wir ihr." }, { "Dank sei der Erdenmutter." }, { "Mögen ihre Geister Frieden finden.", nil, "jovial", "loud" }, { "Stärke ist nur zum Beschützen da." }, { "Atmen wir. Es ist vorbei." } },
    thanks = { { "Die Erdenmutter vergisst keine Güte. Danke." }, { "Danke. Die Ältesten sollen davon hören." }, { "Güte kehrt wieder wie die Jahreszeiten. Danke." }, { "Danke. Diese Tat hat einen Samen gepflanzt." }, { "Möge die Erdenmutter diese Güte vergelten." }, { "Danke. Das merke ich mir gut." } },
    farewell = { { "Möge die Ebene sanft unter den Hufen sein.", "tauren" }, { "Die Erdenmutter wache über diesen Weg." }, { "Die Pfade kreuzen sich immer wieder." }, { "Leichte Schritte und ein leichtes Herz." }, { "Die Ebene ist weit, doch man findet sich." }, { "Es ist Zeit, dem Pfad zu folgen." }, { "Die Erdenmutter führe uns wieder zusammen." } },
} }

V.Scourge = { accent = "calm",
manners = {
    { "und sagt mit hohler Stimme", nil, nil, "voice", voiced = true }, { "und sagt mit knirschendem Kiefer", nil, "noble", "voice", voiced = true }, { "und krächzt", nil, "noble", "voice", voiced = true }, { "und sagt tonlos", nil, "jovial", "voice", voiced = true },
},
speech = {
    greet = { { "Die Dunkle Fürstin sieht alles." }, { "Ich kenne Gräber, in denen mehr los war.", nil, "noble counter" }, { "Sieh an, jemand Lebendiges. Wird selten.", "rough", "undead npc" }, { "Noch auf den Beinen. Ich auch, wider Erwarten." }, { "Ah. Sehr schön." }, { "Wunderbar. Gesellschaft." },
        { "Ein schöner Tag, um nicht tot zu sein. Für manche.", "day", "noble" }, { "Ein Zimmer ohne Sonne und ohne Priester.", "innkeeper", "noble" }, { "In Undercity schläft es sich besser. Viel besser.", nil, "city" }, { "Nichts geht über einen Spaziergang, solange die Beine halten.", "outdoors" } },
    present = { { "{me}. So stand es auf dem Grabstein." }, { "{me}, von den Verlassenen." }, { "{me}. Tot, aber gut erzogen." }, { "{me}. So hieß ich schon zu Lebzeiten." }, { "{me}. Vieles ging verloren, der Name nicht." } },
    friend = { { "Mein Herz schlüge schneller, wenn es schlüge." }, { "Das wärmt mir die Knochen." }, { "Nichts verrottet langsamer als alte Freundschaft." }, { "Nicht einmal der Tod hat uns getrennt. Ich habe nachgesehen." }, { "Endlich ein Grund, aus der Gruft zu kriechen." }, { "Die Lebenden gehen. Wahre Freunde kommen wieder." } },
    toast = { { "Alles läuft durch, aber der Wille zählt." }, { "Auf die Dunkle Fürstin." }, { "Auf meine Gesundheit, was davon übrig ist." }, { "Auf die Lebenden. Das gibt sich." }, { "Auf die Ewigkeit. Länger als gedacht." }, { "Auf die teuren Verblichenen. Mich eingeschlossen." }, { "Auf die Verlassenen." } },
    battle = { { "Gestorben bin ich schon. Man erholt sich." }, { "Für Sylvanas." }, { "Bald gehören sie zu uns." }, { "Nichts zu verlieren. Nicht einmal das Leben." }, { "Der Tod kennt mich. Er lässt mich durch." }, { "Für die Verlassenen." }, { "Die haben es aber eilig, mir nachzufolgen." } },
    victory = { { "Jetzt sind sie schön still." }, { "Die Dunkle Fürstin wird zufrieden sein." }, { "Etwas Gesellschaft für den Friedhof." }, { "Enttäuschend. Ich hatte mehr erwartet." }, { "Nichts gespürt. Der Vorteil am Totsein." }, { "Das Grab hat guten Appetit." }, { "Alle Zähne noch da. Alle drei." } },
    thanks = { { "Danke. Das nehme ich mit ins nächste Grab." }, { "Danke. Aus dem, was mir als Herz dient." }, { "Danke. Auch Tote haben ein Gedächtnis." }, { "Ah. Danke. Das ist... ungewohnt." }, { "Danke. Ich würde weinen, wenn ich noch könnte." }, { "Danke. Plötzlich ist es weniger kalt." } },
    farewell = { { "Bis bald. Auf dieser Seite oder der anderen." }, { "Die Dunkle Fürstin wache über uns." }, { "Das Grab kann warten." }, { "Zurück in den Schatten. Die Sonne ruiniert den Teint.", "day outdoors", "grim" }, { "Ich gehe. Möglichst am Stück." }, { "Man trifft sich immer wieder. Sechs Fuß tiefer." }, { "Die Würmer sollen sich gedulden.", nil, "noble" } },
} }

V.Skyborne = { accent = "unworn",
manners = {
    { "und sagt mit hauchzarter Stimme", nil, "rough", "voice", voiced = true }, { "und spricht leise wie der Wind", nil, "rough", "voice", voiced = true, quiet = true }, { "und sagt leichthin", nil, "mysterious noble", "voice", voiced = true },
},
speech = {
    greet = { { "Guten Wind und klaren Himmel." }, { "Seid gegrüßt an diesem Ort.", nil, "rough" }, { "Der Wind hatte diese Begegnung angekündigt.", "outdoors", "npc" }, { "Endlich jemand, der mit beiden Füßen am Boden steht.", nil, "mysterious" }, { "An Treppen gewöhne ich mich noch.", nil, "mysterious" },
        { "So viele neue Gesichter hier unten.", "outdoors", "night" }, { "Die Bräuche hier unten geben mir Rätsel auf.", nil, "mysterious mounted" }, { "Ein offenes Fenster, und alles ist gut.", "inn" }, { "Ein Bett unterm Dach, falls noch eines frei ist.", "innkeeper" } },
    present = { { "{me}, von der Insel Zephras." }, { "{me}. Ich komme von oberhalb der Wolken." }, { "{me}. Ein neuer Name in dieser Gegend." }, { "{me}. Fremd hier, aber guten Willens." }, { "{me}. Ich lerne noch, wie man hier unten lebt." } },
    friend = { { "Der Wind hat sich zum Guten gedreht." }, { "Ein vertrautes Gesicht tut gut in der Fremde." }, { "Selbst über den Wolken sprach man von dieser Rückkehr." }, { "Es ist, als wäre ich ein Stück daheim." }, { "Das tut so wohl wie eine Brise von daheim." }, { "Die Freude ist ganz auf meiner Seite." } },
    toast = { { "Auf die Winde, die uns tragen." }, { "Auf Zephras, dort oben." }, { "Auf neue Freunde in einem neuen Land." }, { "Auf den ersten Wind des Morgens.", "morning" }, { "Auf alle, die daheim geblieben sind." }, { "Auf das, was es hier unten zu entdecken gibt." } },
    battle = { { "Der Wind erhebt sich." }, { "Bleiben wir dicht beisammen." }, { "Schnell und ohne Zögern!" }, { "Sie haben den Himmel noch nie zornig gesehen." }, { "Möge der Wind mit uns sein." }, { "Für Zephras!", nil, "mysterious" }, { "Ich weiche nicht von der Stelle." } },
    victory = { { "Der Sturm ist vorüber." }, { "Der Wind wird ihre Namen forttragen." }, { "Alle noch beisammen. Gut." }, { "Das wäre überstanden." }, { "Hinweggefegt." }, { "So etwas lernt man daheim nicht." } },
    thanks = { { "Danke. Das ist mehr, als ich erwartet hatte." }, { "Danke. Mein Herz ist leichter." }, { "Danke. Das behalte ich in Erinnerung." }, { "Danke. Hier unten gibt es gute Leute." }, { "Danke. Mögen die Winde sich daran erinnern." }, { "Danke. Ein solches Herz verdiente Flügel." } },
    farewell = { { "Mögen die Winde günstig stehen." }, { "Es wird Zeit für mich." }, { "Bis zum nächsten Mal." }, { "Ich kehre dorthin zurück, wo die Luft leichter ist." }, { "Alles Gute, bis wir uns wiedersehen." }, { "Mögen die Winde dich leiten.", "rough" }, { "Mögen die Winde Euch leiten.", nil, "rough" }, { "Rückenwind und hohe Wolken." } },
} }

---------------------------------------------------------------- Accents

-- Only what the game's own texts do: dwarves a trace of "is'" and "nich'", trolls "nich'", "'n", "hab'", "Mann".
-- A space is put before the speech; the class after a word keeps "nichts" and "Schenk ein!" whole.
local ISLES = {
    { " nicht([ %.,!%?])", " nich'%1" }, { " ([Ii])ch habe ", " %1ch hab' " }, { " habe ich ", " hab' ich " }, { " ein (%u)", " 'n %1" },
}
local WORN = { { " ist([ %.,!%?])", " is'%1" }, { " nicht([ %.,!%?])", " nich'%1" } }
local LIGHT = { { " ist([ %.,!%?])", " is'%1", 1 } }
local UNWORN = { -- the rough tone in the mouth of a people that never cuts its words short
    { " Dacht ich", " Dachte ich" }, { " Wusst ich", " Wusste ich" }, { " hätt ich", " hätte ich" }, { " ich würd ", " ich würde " }, { " ich würd's ", " ich würde es " },
    { " Ich sag([ ,])", " Ich sage%1" }, { " ich wär", " ich wäre" }, { " Ich komm ", " Ich komme " }, { " ich geh ", " ich gehe " }, { " läg ich", " läge ich" }, { " tu%.", " tue." },
    { "([%a\128-\255]+) sich's ", "%1 es sich " }, { "(%a)'s([ %.,!%?])", "%1 es%2" },
    { " hab([ %.,!%?])", " habe%1" }, { " Hab([ %.,!%?])", " Habe%1" }, { " red nicht", " rede nicht" }, { " ich sag([ %.,!%?])", " ich sage%1" },
    { " Mach es gut", " Mach's gut" }, -- the set phrase
}
local CALM = { { "!", "." } }
local accents = {
    rules = { isles = ISLES, worn = WORN, light = LIGHT, unworn = UNWORN, calm = CALM },
    tones = { isles = { rough = true, jovial = true }, worn = { rough = true, jovial = "light" }, unworn = { rough = true },
        calm = { noble = true, rough = true, mysterious = true, jovial = true } },
}

FRP.addLanguage("de", {
    pieces = P,
    voices = V,
    accents = accents,
})

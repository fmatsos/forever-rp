local _, FRP = ...

-- German (deDE), written in the language: dev/LANGUAGES.md.
-- Address: the rough tone says "du", the three others "Ihr/Euch" as the client does. Names are never declined.
-- Acts and manners are narration after the name. A manner follows a comma ("mit ...", "ohne ...", absolute
-- accusative); a voiced one is always "und + verb" and follows without comma.
-- Voices are shared by the four tones: neutral sentences, or the rustre flag in needs / no.

---------------------------------------------------------------- Grammar

local grammar = {
    open = ": „", close = "“", date = "%d.%m.%Y", stop = ".", comma = ", ", voiced = " ", echo = 4,
    inn = { "gasthaus", "gasthof", "taverne", "schenke", "herberge", "wirtshaus" },
    forbidden = { "stufe ", "quest", "dungeon", "instanz", "schlachtzug", "erfahrungspunkt", "ehrfürchtig", "punkte", "spieler", " nsc", "ehrenhafte siege", "ehrenhafte tötung", "ansehen:" },
    common = FRP.wordSet("eine einen einem einer eines ohne nicht noch auch euch eure eurem euren eurer deine deinen deinem deiner seine seinen seinem seiner ihre ihren ihrem ihrer dich mich sich sein habt habe seid sind wird dass denn doch dann aber etwa alle allem allen immer wenn weil heute hier dort mein meine meinen meiner unser unsere unseren unserer unter über nach beim kurz leicht cible salutation"),
}

-- Client titles of the trades: compounds, so anywhere in the word; the first match wins. Guards before smiths: a
-- "Gebirgsjäger von Eisenschmiede" smiths nothing.
local roles = {
    anywhere = true,
    { "aubergiste", "gastwirt", "kellner", "barkeeper", "bardame", "schankmaid" },
    { "banquier", "bankier" },
    { "ecurie", "stallmeister", "greifenmeister", "windreitermeister", "hippogryphenmeister", "fledermausführer" },
    { "pecheur", " angell", "angelbedarf", " angler" },
    { "garde", "wache", "wachmann", "wachkommandant", "wachfrau", "wächter", " garde", "gardist", "gebirgsjäger", "grunzer", "späher", "behüter", "patrouill" },
    { "forgeron", " schmied", "waffenschmied", "rüstungsschmied", "schmiedekunst", "büchsenmacher" },
    { "marchand", "händler", "verkäufer", "bedarf", "waren", "rüstmeister", "handwerker", "reagenzien", " gifte" },
    { "maitre", "lehrer", "großmeister", "waffenmeister", "ausbilder", "verzauberkunstmeister" },
}

---------------------------------------------------------------- Interface

local ui = {
    HELP = "/frp: Charakterbogen | /frp journal: Euer Tagebuch | /frp options: Optionen | /frp help: diese Hilfe | probe: diesen Client prüfen | rate: Ratentest für Addon-Nachrichten (30 Nachrichten an sich selbst) | ping [whisper <Name>|yell|party|guild]: andere Forever-RP-Clients um Antwort bitten | click: Testfenster für den Chat (sendet ein sichtbares Emote) | simulate: Beschränkungen in Instanzen und bei Bossen, simuliert | log: letzte Protokollzeilen",
    PROBE_DONE = "Prüfung gespeichert (%d/%d APIs). Ladet die Oberfläche neu (/reload) oder meldet Euch ab und lest sie dann auf dem Server.",
    PROBE_WAIT = "Nachrichten an Euch selbst gesendet, Antworten werden %d Sekunden lang aufgezeichnet.",
    RATE_DONE = "Ratentest: %d gesendet, %d angenommen, %d empfangen, erste Ablehnung: %s.",
    PING_SENT = "Ping %s gesendet über %s (Ergebnis %s).",
    PONG = "%s hat über %s in %d ms geantwortet (Forever RP %s).",
    NO_TARGET = "Kein Spieler als Ziel und kein Name angegeben.",
    LOCKDOWN = "Nachrichten sind gerade gesperrt (Bosskampf, PvP-Partie oder eingeschränktes Gebiet).",
    CLICK_TITLE = "Forever RP: Chattest",
    CLICK_PLAIN = "Einfacher Knopf",
    CLICK_SECURE = "Sicheres Makro",
    CLICK_HINT = "Jeder Knopf nickt und sagt eine Emote-Zeile, sichtbar für Spieler in der Nähe.",
    CLICK_TEXT = "nickt langsam.",
    CLICK_RESULT = "Klick %s: Emote %s, Chatzeile %s, Echos %d, blockiert %d.",
    SIMULATE_START = "Die Beschränkungen werden simuliert (etwa 15 Sekunden). Wählt für den Identitätstest zuerst einen Spieler als Ziel.",
    SIMULATE_DONE = "Simulation gespeichert, Einstellungen wiederhergestellt.",
    SIMULATE_COMBAT = "Im Kampf nicht möglich: versucht es erneut, wenn er vorbei ist.",
    SHEET_TITLE = "Forever RP",
    WHY = "Warum?",
    BACK = "Zurück",
    IDENTITY = "Identität",
    GESTURES = "Gesten",
    STATUS_RP = "Im Rollenspiel",
    STATUS_OPEN = "Offen für Gespräche",
    STATUS_HRP = "Außerhalb der Rolle",
    ID_NAME = "Rufname (leer: der Name des Charakters)",
    ID_TITLE = "Titel",
    ID_LOOK = "Auf den ersten Blick (vorerst nur für Euch sichtbar)",
    TONE_AUTO = "nach dem Charakter",
    SAVE = "Speichern",
    GESTURE_HINT = "Eure eigenen Sätze, einer pro Zeile, mit einem Verb beginnend, Gesprochenes in Anführungszeichen. Leer: die Sätze im Tonfall %s:\n%s",
    IGNORE = "Ignorieren",
    REPLIES = "Antworten",
    TOKEN_ALL = "Die ganze Kategorie",
    RESET = "Zurücksetzen",
    REPLY_CURRENT = "Vorgeschlagen: %s %s",
    REPLY_FROM_DEFAULT = "(Standard)",
    REPLY_FROM_KIND = "(aus der Kategorie)",
    REPLY_FROM_EMOTE = "(für dieses Emote festgelegt)",
    REPLY_EMOTES = "Vorgeschlagene Spiel-Emotes (höchstens %d):",
    REPLY_GESTURES = "Vorgeschlagene Gesten:",
    REPLY_FULL = "Höchstens %d Emotes.",
    NEW_GESTURE = "Neu",
    NEW_GESTURE_NAME = "Meine Geste %d",
    DELETE = "Löschen",
    CUSTOM_HINT = "Eure eigene Geste: benennt sie oben und schreibt unten ihre Sätze, einen pro Zeile, mit einem Verb beginnend, Gesprochenes in Anführungszeichen.",
    REPLY_TO = "Auch als Antwort vorschlagen auf:",
    TODAY = "heute",
    YESTERDAY = "gestern",
    DAYS_AGO = "vor %d Tagen",
    MET_M = "Ihr seid ihm begegnet (%s, %s).",
    MET_F = "Ihr seid ihr begegnet (%s, %s).",
    COMPANION_M = "Ein Reisegefährte.",
    COMPANION_F = "Eine Reisegefährtin.",
    WHY_HINT = "Entfernt den Haken bei einer Tatsache, damit sie nicht mehr erzählt wird. Verborgene Tatsachen prägen den Charakter weiterhin.",
    WHY_AXES = "Gut / Böse %+.2f · Rechtschaffen / Chaotisch %+.2f · Hinweise %d",
    FACT_AXES = "gut %+d, Gesetz %+d",
    BEFORE_INSTALL = "vor dem Addon",
    SINCE = "seit %s",
    TOO_COMMON = "zu gewöhnlich, um erzählt zu werden",
    TOO_EARLY = "noch zu früh, um erzählt zu werden",
    NOTORIETY = "Bekanntheit %d",
    SOURCE_HK = "%d ehrenhafte Siege",
    SOURCE_DK = "%d ruchlose Morde",
    OPT_CHARACTER = "Euer Charakter",
    OPT_STATUS = "Status",
    OPT_STATUS_TIP = "Außerhalb der Rolle: weder Gesten noch Antworten. Die beiden anderen Status wirken derzeit gleich.",
    OPT_TONE = "Tonfall",
    OPT_TONE_TIP = "Wie Eure Gesten formuliert sind.",
    OPT_SHEET = "Charakterbogen",
    OPT_OPEN = "Öffnen",
    OPT_TOOLTIPS = "Tooltips",
    OPT_LEGEND = "Eure Legende im eigenen Tooltip",
    OPT_MET = "Wo Ihr Spielern begegnet seid",
    JOURNAL = "Tagebuch",
    JOURNAL_DAY = "Tag %d",
    JOURNAL_MORNING = "am Morgen",
    JOURNAL_DAYTIME = "am Tage",
    JOURNAL_EVENING = "am Abend",
    JOURNAL_NIGHT = "in der Nacht",
    JOURNAL_WRITE = "Schreiben",
    JOURNAL_COPY = "Kopieren",
    JOURNAL_COPY_HINT = "Strg+C kopiert das ganze Tagebuch.",
    JOURNAL_READ = "Vorlesen",
    JOURNAL_SAY = "Sagen (%d/%d)",
    JOURNAL_OPENS = "schlägt ein Notizbuch auf und liest laut vor.",
    JOURNAL_BLANK = "Die Seiten sind noch leer.",
    JOURNAL_TITLE = "Titel des Tages (freiwillig)",
    JOURNAL_CLICK = "Zum Öffnen klicken",
    JOURNAL_SURE = "Wirklich?",
    JOURNAL_UNSAVED = "Vom Spiel noch nicht gespeichert",
    JOURNAL_RELOAD = "Speichern (/reload)",
    JOURNAL_ASK = "Euer Tagebuch enthält Seiten, die das Spiel noch nicht gespeichert hat. Jetzt speichern? Die Benutzeroberfläche wird neu geladen.",
    JOURNAL_LATER = "Später",
    OPT_JOURNAL_ASK = "Beim Schließen Speichern anbieten",
    OPT_JOURNAL_ASK_TIP = "Das Spiel speichert Addon-Daten nur beim Neuladen der Benutzeroberfläche oder beim Ausloggen.",
    JOURNAL_DRAFT = "Ein Entwurf des Addons: Klickt, um ihn zu behalten, zu ändern oder zu verwerfen.",
    JOURNAL_KEEP = "Behalten",
    JOURNAL_DISCARD = "Verwerfen",
    MOVE_SHOWN = "Bewegung: %s",
    OPT_MOVES = "Bewegungen",
    OPT_TELLING = "Eine Geste ergibt",
    OPT_TELLING_TIP = "Der Charakter bewegt sich nur mit einem Emote des Spiels, das immer seine eigene Zeile in den Chat schreibt. Auf der Seite Bewegungen lässt sich jede Geste einzeln einstellen.",
    TELL_FULL = "Bewegung und ganzer Satz",
    TELL_FULL_TIP = "Die Zeile des Spiels, dann Eure mit /e.",
    TELL_WORDS = "Bewegung und nur die Worte",
    TELL_WORDS_TIP = "Die Zeile des Spiels, dann nur Eure Worte, mit /say. Ein Satz ohne Worte ergibt nur die Bewegung.",
    TELL_TEXT = "Ganzer Satz, ohne Bewegung",
    TELL_TEXT_TIP = "Nur Euer Satz, mit /e. Der Charakter bewegt sich nicht.",
    TELL_DEFAULT = "Wie unter Gesten: %s",
    MOVES_PICK = "Emotes des Spiels, die den Charakter bewegen. Kreuzt die gewünschten an; bei mehreren wird jedes Mal eines ausgelost.",
    MOVES_AUTO = "Bewegung: die zum Satz passende, sonst %s.",
    MOVES_AUTO_OWN = "Bewegung: die zum Satz passende, falls es eine gibt.",
    MOVES_CHOSEN = "Eure Wahl: %s.",
    MOVES_NONE = "Keine Bewegung: nur der Satz, mit /e.",
    OPTIONS = "Optionen",
    OPT_LINES = "Sätze",
    LEGEND = "Legende",
    HIDDEN_FACT = "verborgen",
    NO_GESTURE = "Hier ist keine Geste möglich: Nehmt einen Spieler oder einen freundlichen NSC ins Ziel und bleibt in der Rolle.",
    KEY_WHEEL = "Gestenrad",
    KEY_GESTURE = "Geste oder Antwort %d",
    OPT_WINDOWS = "Fenster",
    OPT_JOURNAL_PLACE = "Position des Tagebuchs",
    OPT_PLACE_HEADER = "Platzierung",
    OPT_PLACE = "Gesten anzeigen",
    PLACE_BAR = "Über den Aktionsleisten",
    PLACE_BAR_TIP = "Eine Leiste, immer an derselben Stelle. Sie folgt Euren Aktionsleisten, wenn Ihr sie verschiebt.",
    PLACE_CHAT = "Am Chatfenster",
    PLACE_CHAT_TIP = "Dieselbe Leiste, dort, wo man die Emotes liest.",
    PLACE_TARGET = "Eine Schaltfläche am Ziel",
    PLACE_TARGET_TIP = "Eine einzige Schaltfläche am Porträt öffnet die Liste der Gesten.",
    PLACE_WHEEL = "Ein Rad auf einer Taste",
    PLACE_WHEEL_TIP = "Die Gesten erscheinen erst beim Tastendruck; Antworten stehen weiter in einer Leiste. Belegt die Taste unten: Bis dahin bleiben auch die Gesten dort.",
    OPT_KEYS = "Tastaturbelegung",
    OPT_KEYS_TIP = "Das Rad, die ersten sechs Gesten oder Antworten, der Charakterbogen und das Tagebuch können je eine Taste haben. Anfangs ist keine belegt.",
    OPT_SIDE = "Position",
    SIDE_LEFT = "Links",
    SIDE_CENTER = "Mitte",
    SIDE_RIGHT = "Rechts",
    SIDE_TOP = "Darüber",
    SIDE_BOTTOM = "Darunter",
    SIDE_PORTRAIT = "Rechts vom Porträt",
    SIDE_NAME = "Über dem Namen",
    OPT_LOOK = "Aussehen",
    LOOK_NAMES = "Symbole und Namen",
    LOOK_ICONS = "Nur Symbole",
    OPT_SIZE = "Größe",
    OPT_GAP = "Abstand zu den Leisten",
    OPT_REST = "Deckkraft ohne Mauszeiger",
    OPT_BACK = "Dunkler Hintergrund",
    OPT_WHEEL_OPEN = "Funktion der Taste",
    WHEEL_HOLD = "Halten, zielen, loslassen",
    WHEEL_PRESS = "Drücken, dann klicken",
    WHEEL_MOUSE = "Um den Mauszeiger",
    WHEEL_CENTER = "In der Bildschirmmitte",
    OPT_REPLIES_AT = "Antworten anzeigen",
    OPT_REPLIES_AT_TIP = "Wer ein Emote an Euch richtet, ist nicht immer Euer Ziel: Antworten haben daher ihren eigenen Platz. Dort erscheinen auch die Gesten für einen NSC, der mit Euch spricht, ohne Euer Ziel zu sein.",
    OPT_WHEN = "Wann",
    OPT_PLAYERS = "Spieler als Ziel",
    OPT_NPCS = "Freundlicher NSC als Ziel",
    OPT_PANEL = "Wenn ein NSC mit Euch spricht",
    OPT_BUBBLE = "Antworten auf Spieler-Emotes",
    OPT_BUBBLE_TIME = "Dauer der Antworten (Sekunden)",
    OPT_GESTURE_TITLE = "Name über den Gesten",
    OPT_WHICH = "Angebotene Gesten",
    OPT_WORDS = "Was Ihr sagt",
    OPT_SPEECH = "Worte zu einer Geste",
    OPT_SPEECH_TIP = "Eine Vorstellung nennt immer einen Namen.",
    OPT_ALLUSIONS = "Anspielungen auf Eure Legende",
    OPT_ALLUSIONS_TIP = "Bei Begrüßungen und Trinksprüchen. Eine verborgene Tatsache wird nie erwähnt.",
    OFTEN_NEVER = "Nie",
    OFTEN_FEW = "Selten",
    OFTEN_SOME = "Manchmal",
    OFTEN_MANY = "Oft",
    OPT_ON_BAR = "Auch bei den Gesten für das Ziel anbieten",
    OPT_FACTS = "Tatsachen im Tooltip",
    OPT_DRAFTS_ON = "Entwürfe schreiben",
    OPT_PROLOGUE = "Vorgeschichte",
    OPT_DEATHS = "Eure Tode",
    OPT_REGIONS = "Entdeckte Gebiete und Städte",
    OPT_PEOPLE = "Begegnungen",
    OPT_DEEDS = "Taten, Berufe und Fraktionen",
    OPT_READ = "Kanal zum Vorlesen",
    SIDE_NAME_LEFT = "Links vom Namen",
    OPT_WHICH_TIP = "Jede erscheint nur im passenden Moment: Vorstellung bei Fremden, Wiedersehen mit alten Bekannten, ein Trinkspruch im Gasthaus oder in der Stadt, der Kampf in der Gruppe.",
    OPT_NEXT = "Klicken, um weiterzublättern.",
    SAVED_ALONE = "Wird automatisch gespeichert.",
    NPC = "NSC",
    OPT_DRAFTS = "Entwürfe im Tagebuch",
    OPT_DRAFTS_TIP = "Was Eurem Charakter widerfährt, wird in blasser Tinte notiert. Außerhalb der Rolle wird nichts notiert.",
    SOURCE_ZONES = "%d durchwanderte Regionen",
}

---------------------------------------------------------------- Legend

local catalog = {}
local function tell(id, text, epithet, past) catalog[id] = { text = text, epithet = epithet, past = past } end

local cities = {
    [72] = { "Die Menschen von Sturmwind", "von Sturmwind" }, [47] = { "Die Zwerge von Ironforge", "von Ironforge" },
    [69] = { "Die Nachtelfen von Darnassus", "von Darnassus" }, [54] = { "Die Gnome von Gnomeregan", "von Gnomeregan" },
    [76] = { "Die Orcs von Orgrimmar", "von Orgrimmar" }, [81] = { "Die Tauren von Thunder Bluff", "von Thunder Bluff" },
    [68] = { "Die Verlassenen von Undercity", "von Undercity" }, [530] = { "Die Trolle der Darkspear", "der Darkspear" },
}
for id, city in pairs(cities) do
    local people, of = city[1], city[2]
    tell("city" .. id .. "_honored", people .. " grüßen {ihn|sie} mit Freuden.")
    tell("city" .. id .. "_revered", people .. " vertrauen {ihm|ihr}.")
    tell("city" .. id .. "_exalted", people .. " zählen {ihn|sie} zu den Ihren.", "{Freund|Freundin} " .. of)
end

tell("argent_honored", "Die Argentumdämmerung weiß, dass auf {ihn|sie} Verlass ist.")
tell("argent_exalted", "Man zählt {ihn|sie} zu den Recken der Argentumdämmerung.", "{Recke|Reckin} der Argentumdämmerung")
tell("cenarion_honored", "Die Druiden vom Zirkel des Cenarius sprechen mit Achtung von {ihm|ihr}.")
tell("cenarion_exalted", "Dem Zirkel des Cenarius gilt {er|sie} als {ein Hüter|eine Hüterin} der Wildnis.", "{Hüter|Hüterin} der Wildnis")
tell("timbermaw_friendly", "Die Furbolgs der Holzschlundfeste lassen {ihn|sie} durch ihr Land ziehen.")
tell("timbermaw_exalted", "Die Furbolgs der Holzschlundfeste empfangen {ihn|sie} wie {einen|eine} der Ihren.", "{Freund|Freundin} der Furbolgs")
tell("timbermaw_hated", "In der Holzschlundfeste denkt man nur mit blutigem Groll an {ihn|sie}.")
tell("bloodsail_friendly", "Die Blutsegelbukaniere zählen {ihn|sie} zu ihren Freunden.")
tell("bloodsail_honored", "Man sagt, {er|sie} habe den Blutsegelbukanieren die Treue geschworen.", "{Bruder|Schwester} des Blutsegels")
tell("bootybay_hated", "In Booty Bay spuckt man aus, wenn man {seinen|ihren} Namen nennt.")
tell("bootybay_exalted", "In Booty Bay gibt man {ihm|ihr} Kredit.")
tell("ravenholdt_honored", "Man raunt, {er|sie} gehe in Ravenholdt ein und aus.")
tell("ravenholdt_exalted", "Man sagt, Ravenholdt habe keine Geheimnisse mehr vor {ihm|ihr}.", "Schatten von Ravenholdt")
tell("thorium_honored", "Die Thoriumbruderschaft schätzt {seine|ihre} Arbeit.")
tell("thorium_exalted", "Die Thoriumbruderschaft hat {ihn|sie} in ihre Reihen aufgenommen.", "{Bruder|Schwester} der Thoriumbruderschaft")
tell("hydraxian_revered", "Man sagt, die Hydraxianer würden {ihm|ihr} ihre Geheimnisse anvertrauen.")
tell("zandalar_honored", "Der Stamm der Zandalar weiß {seinen|ihren} Wert zu schätzen.")
tell("darkmoon_exalted", "Auf dem Dunkelmond-Jahrmarkt ist {er|sie} {ein alter Bekannter|eine alte Bekannte}.")
tell("nozdormu_honored", "Man sagt, die Brut Nozdormus habe ein Auge auf {ihn|sie}.")

local fields = { alterac = { "im Alteractal", 730, 729 }, warsong = { "in der Warsongschlucht", 890, 889 }, arathi = { "im Arathibecken", 509, 510 } }
for key, field in pairs(fields) do
    for i = 2, 3 do tell(key .. "_" .. field[i], "{Er|Sie} hat sich in den Kämpfen " .. field[1] .. " bewährt.") end
end

tell("smith_1", { "Man hört {ihn|sie} oft am Amboss.", "{Seine|Ihre} Hände kennen das Gewicht des Hammers und die Glut der Esse." })
tell("smith_2", "{Seine|Ihre} Klingen erkennt man auf den ersten Blick.", "{Meisterschmied|Meisterschmiedin}")
tell("mining_1", { "An {seinen|ihren} Händen haftet der Staub der Minen.", "Oft sieht man {ihn|sie} mit der Spitzhacke auf der Schulter aus den Stollen kommen." })
tell("mining_2", "Man sagt, {er|sie} finde eine Erzader mit geschlossenen Augen.")
tell("herbs_1", "{Er|Sie} kennt die Kräuter am Wegesrand.")
tell("herbs_2", "Keine Pflanze hat ein Geheimnis vor {ihm|ihr}.")
tell("skinning_1", "{Er|Sie} weiß ein Tier zu häuten, ohne das Fell zu verderben.")
tell("skinning_2", "Fallensteller sprechen mit Achtung von {seinem|ihrem} Messer.")
tell("alchemy_1", "{Seine|Ihre} Kleider riechen nach Schwefel und Phiolen.")
tell("alchemy_2", "{Seine|Ihre} Elixiere werden mit Gold aufgewogen.", "{der Alchimist|die Alchimistin}")
tell("enchanting_1", "An {seinen|ihren} Fingern schimmert noch der Glanz der Runen.")
tell("enchanting_2", "Man sagt, {er|sie} könne Magie an Stahl binden.")
tell("engineering_1", "{Er|Sie} hat stets ein Werkzeug in der Hand und einen Einfall im Kopf.")
tell("engineering_2", "Von {seinen|ihren} Erfindungen spricht man bis nach Gadgetzan.")
tell("leather_1", "{Seine|Ihre} Hände riechen nach gegerbtem Leder.")
tell("leather_2", "{Sein|Ihr} Leder kann sich mit dem der besten Werkstätten messen.")
tell("tailoring_1", "{Er|Sie} versteht mit der Nadel umzugehen.")
tell("tailoring_2", "{Seine|Ihre} Stoffe sind selbst bei Hofe begehrt.")
tell("cooking_1", "Am Lagerfeuer weiß man {seine|ihre} Küche zu schätzen.")
tell("cooking_2", "Man sagt, kein Gasthaus komme an {seine|ihre} Tafel heran.")
tell("firstaid_1", { "{Er|Sie} weiß eine Wunde zu versorgen.", "{Er|Sie} hat stets etwas bei sich, um eine Wunde zu verbinden." })
tell("firstaid_2", "Mehr als einer verdankt {ihm|ihr} das Leben.")
tell("fishing_1", "Oft sieht man {ihn|sie} mit der Angel am Wasser.")
tell("fishing_2", "In den Tavernen erzählt man von {seinen|ihren} Fängen.")

-- {enemy} is the bare name of the faction, feminine in both cases: the article is in the sentence.
tell("hk_1", "{Er|Sie} hat schon die Klingen mit der {enemy} gekreuzt.")
tell("hk_2", "{Ein Veteran|Eine Veteranin} vieler Scharmützel gegen die {enemy}.")
tell("hk_3", "{Sein|Ihr} Name lässt die Reihen der {enemy} erzittern.", "Schrecken der {enemy}")
tell("dk_1", "Manche werfen {ihm|ihr} vor, die Hand gegen Unschuldige erhoben zu haben.", nil,
    "Manche werfen {ihm|ihr} vor, einst die Hand gegen Unschuldige erhoben zu haben.")
tell("dk_2", "Man sagt, an {seinen|ihren} Händen klebe unschuldiges Blut.", nil,
    "Man sagt, {er|sie} habe einst unschuldiges Blut vergossen.")
tell("q_deeprun_rats", "Man erzählt, {er|sie} habe die Ratten aus der Tiefenbahn vertrieben.", nil,
    "Man erzählt, {er|sie} habe einst die Ratten aus der Tiefenbahn vertrieben.")
tell("q_vancleef", "Man erzählt, {er|sie} sei dabei gewesen, als VanCleef fiel.", nil,
    "Man erzählt, {er|sie} sei einst dabei gewesen, als VanCleef fiel.")

local character = {
    [1] = { [1] = "aufrecht und treu", [0] = "gütig und großherzig", [-1] = "großherzig, aber aufsässig" },
    [0] = { [1] = "der Ordnung ergeben", [-1] = "unberechenbar" },
    [-1] = { [1] = "kalt und unerbittlich", [0] = "ohne jeden Skrupel", [-1] = "gefährlich und gesetzlos" },
}

local P, V = {}, {}

---------------------------------------------------------------- Rustre (du)

P.rustre = {
acts = {
    { "hebt zwei Finger in Richtung {cible}", nil, "present", "main" },
    { "nickt {cible} knapp zu", nil, nil, "tete" },
    { "grüßt {cible} mit einem Ruck des Kinns", nil, nil, "tete" },
    { "brummt {cible} einen Gruß entgegen", nil, nil, "voix", mute = true },
    { "grüßt {cible} mit einem Schnauben", nil, nil, "voix", mute = true },
    { "bleibt vor {cible} stehen", nil, "monte", "corps", weak = true },
    { "baut sich vor {cible} auf", nil, "monte pnj", "corps", weak = true },
    { "verlangsamt neben {cible} den Schritt", nil, "auberge monte pnj", "corps", weak = true },
    { "klopft {cible} auf die Schulter", "connu", "monte trophaut", "main contact schulter" },
    { "legt beim Anblick von {cible} zwei Finger zum Gruß an die Schläfe", nil, nil, "main yeux" },
    { "winkt {cible} kurz zu", nil, nil, "main" },
    { "mustert {cible} von oben bis unten", "inconnu", "pnj", "yeux", weak = true },
    { "schlägt sich zum Gruß vor {cible} mit der Faust an die Brust", nil, nil, "main" },
    { "spricht {cible} ohne Umschweife an", nil, "pnj", "voix", weak = true },
    { "rückt für {cible} ein Stück zur Seite", nil, "monte pnj present", "corps", weak = true },
    { "hebt den Krug in Richtung {cible}", "auberge", "pnj", "main chope", w = 2 },
    { "schiebt {cible} mit dem Fuß einen Hocker hin", "auberge", "pnj monte moitauren", "corps chope", w = 2 },
    { "lehnt sich neben {cible} an die Theke", "auberge", "pnj", "corps", weak = true, w = 2 },
    { "stößt {cible} freundschaftlich mit dem Ellbogen an", "ami", "monte", "corps contact", w = 2 },
    { "zügelt das Reittier neben {cible}", "monte", nil, "corps main", weak = true, w = 3 },
    { "streckt {cible} eine schwielige Hand hin", "present", "monte", "main contact" },
    { "wischt sich die Hand an der Hose ab und reicht sie {cible}", "present", "monte", "main contact" },
    { "stützt vor {cible} die Ellbogen auf den Tresen", "comptoir", "monte", "corps main", weak = true, w = 3 },
    { "klopft auf den Tresen vor {cible}", "comptoir", nil, "main", weak = true, w = 2 },
    { "strafft im Vorbeigehen vor {cible} die Schultern", "garde", "monte", "corps schulter", weak = true, w = 2 },
},
manners = {
    { "und brummt", nil, nil, "voix", voiced = true }, { "und knurrt", nil, "ami", "voix", voiced = true },
    { "und fragt ohne Umschweife", nil, "present", "voix", voiced = true, asks = true }, { "und meint trocken", nil, nil, "voix", voiced = true },
    { "ohne eine Miene zu verziehen", nil, "ami", "mine" }, { "mit schiefem Grinsen", nil, nil, "mine" },
    { "ohne viel Aufhebens", nil, nil, "mine" }, { "die Daumen im Gürtel", nil, "monte", "main" },
    { "die Arme verschränkt", nil, "monte", "main" }, { "sich den Nacken kratzend", nil, nil, "main" },
    { "mit unterdrücktem Gähnen", nil, "jour moimort", "voix mine" }, { "die Augen misstrauisch verengt", "inconnu", nil, "yeux mine" },
    { "mit verstecktem Grinsen", "connu", nil, "mine" }, { "noch ganz verschlafen", "matin", "moimort", "yeux mine" },
    { "ohne anzuhalten", "greet", "auberge monte pnj", "corps", mute = true },
    { "die Hände noch rußschwarz", "forge", nil, "main metier", w = 2 },
    { "Gesteinsstaub aus dem Bart schüttelnd", "mine barbe", nil, "metier", w = 2 },
    { "die Spitzhacke noch auf der Schulter", "mine dehors", nil, "metier main schulter", w = 2 },
    { "die Angel über die Schulter gelegt", "peche dehors", nil, "metier main schulter", w = 2 },
    { "mit hochgezogenen Schultern gegen die Kälte", "froid", nil, "froid tete corps schulter", w = 2 },
    { "sich den Schweiß von der Stirn wischend", "chaud", "moimort", "chaud main", w = 2 },
    { "den Krug noch in der Hand", "auberge", nil, "main chope", w = 2 },
    { "noch mit vollem Mund", "auberge", nil, "voix", mute = true, w = 2 },
    { "mit weit zurückgelegtem Kopf", "moipetit grand", "monte", "yeux tete", w = 2 },
    { "ohne aus dem Sattel zu steigen", "monte", nil, "corps", w = 2 },
},
speech = {
    { "{salutation}." }, { "{salutation}, {mein Freund|meine Freundin}.", nil, "connu pnj" }, { "Kennen wir uns?", "inconnu" },
    { "Bist nicht von hier, was?", "inconnu dehors", "memepeuple" }, { "Steh hier nicht so rum.", "inconnu dehors" },
    { "Na, du schon wieder.", "connu", "ami" }, { "Und, stehst noch auf den Beinen?", "connu" }, { "Was gibt's Neues?", "connu" },
    { "Dacht ich's mir doch, dass du das bist.", "connu", "ami" }, { "Läuft's bei dir?", "connu" },
    { "Da bist du ja wieder! War der Weg gut?", "ami" }, { "Du hast mir fast gefehlt. Aber nur fast.", "ami" },
    { "Schlank bist du nicht geworden.", "ami", "mort" },
    { "Schon auf den Beinen?", "matin", "pnj" }, { "Noch nicht im Bett?", "nuit", "pnj" }, { "Harter Tag, was?", "soir" },
    { "Ganz schön frisch hier.", "froid", nil, "froid", w = 2 }, { "Verdammte Hitze.", "chaud", "moimort", "chaud", w = 2 },
    { "Pass auf, wo du hintrittst.", "dehors", "pnj" }, { "Ich mag diesen Ort nicht. Stinkt nach Tod.", "sombre", "moimort", w = 3 },
    { "Viel zu voll hier.", "ville", "comptoir" }, { "Setz dich, das Bier ist gut.", "auberge", "pnj", "chope", w = 2 },
    { "Wenn du Hunger hast: der Eintopf geht.", "auberge", "pnj" },
    { "Wenn deine Rüstung quietscht, weißt du, wo du mich findest.", "forge connu maille", nil, "metier", w = 2 },
    { "Hast du hier irgendwo eine Erzader gesehen?", "mine dehors", "pnj", "metier" },
    { "Dich hätt ich da unten fast übersehen.", "petit", "moipetit pnj", nil, w = 3 },
    { "Bück dich mal, damit ich dein Gesicht sehe.", "grand moipetit", "pnj", nil, w = 2 },
    { "Tut gut, mal einen richtigen Bart zu sehen.", "nain homme moinain", nil, nil, w = 3 },
    { "Eine Tochter der Berge grüßt man anständig.", "nain femme moinain", nil, nil, w = 2 },
    { "Fass nichts an, was knallt, klar?", "gnome", "pnj", nil, w = 2 },
    { "Ganz schön weit weg von deinen Bäumen.", "elfe dehors", "pnj foret", nil, w = 2 },
    { "Für {einen Menschen|eine Menschenfrau} siehst du zäh aus.", "humain", "pnj moihumain" },
    { "Du siehst aus, als würdest du erst zuschlagen. Passt mir.", "orc", "moiorc pnj", nil, w = 2 },
    { "Wie schläfst du eigentlich mit solchen Hauern?", "troll", "moitroll pnj", nil, w = 2 },
    { "Pass auf, wo du deine Hufe hinsetzt.", "tauren", "moitauren pnj", nil, w = 2 },
    { "Dir fehlt da ein Stück. War nur ein Scherz.", "mort", "moimort pnj", nil, w = 2 },
    { "Na, wie läuft es sich auf festem Boden?", "eolide", "moieolide pnj", nil, w = 2 },
    { "Hübschen Haufen Blech schleppst du da rum.", "maille", "pnj" }, { "Du siehst aus, als könntest du hinlangen.", "guerrier", nil, nil, w = 2 },
    { "Finger weg von meinem Beutel, ja?", "voleur", "ami", nil, w = 3 },
    { "Verwandel mich bloß nicht in ein Schaf.", "mage", nil, nil, w = 3 }, { "Deine Dämonen hältst du hoffentlich an der Leine.", "demoniste", nil, nil, w = 3 },
    { "Krieg ich eins drüber, zähl ich auf dich.", "soigneur", "jeune", nil, w = 2 }, { "Beißt dein Vieh?", "chasseur", nil, nil, w = 2 },
    { "Ein Waffenbruder, den grüß ich gern.", "paladin homme moipaladin", nil, nil, w = 3 }, { "Eine Waffenschwester, die grüß ich gern.", "paladin femme moipaladin", nil, nil, w = 3 },
    { "In welcher Gestalt kommst du heute?", "druide connu", nil, nil, w = 2 },
    { "Ganz schön dünn, um sich hier rumzutreiben.", "jeune dehors", "pnj" }, { "Man sagt, mit dir legt man sich besser nicht an.", "aguerri inconnu" },
    { "Gleiche Farben, da hält man zusammen.", "guilde", nil, nil, w = 2 },
    { "Gib mir was Starkes.", "aubergiste", nil, "chope", w = 4 }, { "Ist für heute Nacht noch ein Bett frei?", "aubergiste", "matin", nil, w = 3 },
    { "Schöner Amboss, den du da hast.", "forgeron forge", nil, "metier", w = 4 }, { "Na, glüht die Esse?", "forgeron", nil, nil, w = 3 },
    { "Zeig mal her, was du auf Lager hast.", "marchand", nil, nil, w = 4 }, { "Komm mir nicht mit Preisen für Fremde.", "marchand", "bienvu", nil, w = 3 },
    { "Irgendwas Verdächtiges?", "garde", nil, nil, w = 4 }, { "Frieren dir da nicht die Füße ab?", "garde froid", nil, "froid", w = 3 },
    { "Haben deine Viecher schon gefressen?", "ecurie", nil, nil, w = 4 }, { "Ich hab noch ein paar Dinge zu lernen.", "maitre", nil, nil, w = 3 },
    { "Und, beißen sie?", "pecheur", nil, nil, w = 4 }, { "Ist mein Geld noch da?", "banquier", nil, nil, w = 4 },
    { "Na, was gibt's Schönes?", "pnj" }, { "Hast du kurz Zeit?", "pnj" }, { "Schön, dich zu sehen.", "pnj bienvu" },
    { "Ich bin {moi}.", "present" }, { "{moi}. Und wie heißt du?", "present" }, { "Man nennt mich {moi}. Merk's dir, ich sag's nur einmal.", "present" },
    { "{moi}. Ich red nicht viel, aber mein Wort gilt.", "present" }, { "Wenn dich wer fragt: du hast {moi} getroffen.", "present" },
    { "{moi}, [Schmied|Schmiedin]. Was kaputtgeht, mach ich heil.", "present forge", nil, "metier", w = 2 }, { "{moi}. Ich grab, ich hau zu, ich trinke.", "present mine", nil, "metier", w = 2 },
    { "{moi}. Setz dich, im Stehen redet's sich schlecht.", "present auberge", nil, "chope", w = 2 },
    { "{moi}. Ein Magier, hm? Werden wir ja sehen.", "present mage homme", nil, nil, w = 2 }, { "{moi}. Du weißt, wie man eine Waffe hält. Immerhin.", "present guerrier", nil, nil, w = 2 },
    { "Hock dich kurz hin.", nil, "pnj" }, { "Fühl dich wie daheim.", "auberge", "pnj" }, { "Wir rücken zusammen, hier ist Platz.", "auberge", "pnj monte" }, { "Was treibt dich her?", nil, "pnj" },
    { "Sieh an, Gesellschaft.", nil, "pnj" }, { "Ich such grad jemanden zum Schwatzen.", nil, "pnj" }, { "Du hast ein ehrliches Gesicht. Mal was anderes.", "inconnu" }, { "Was treibst du so?", nil, "pnj" },
    { "Immer noch auf Wanderschaft?", "connu dehors" }, { "Immer dieselben, die sich hier rumtreiben, was?", "connu" }, { "Ich hab zwei Fragen und wenig Geduld.", "pnj" }, { "Ist hier wenigstens noch offen?", "comptoir" },
    { "Kannst du mir zur Hand gehen?", "pnj" }, { "Zu dir kommt man also, was?", "pnj", "bienvu" }, { "Sieht ruhig aus bei dir.", "pnj" }, { "{moi}. Vergiss das nicht gleich wieder.", "present" },
    { "Ich? {moi}. Alles Weitere gibt's beim Bier.", "present" }, { "{moi}. Ich sag, was ich denke, ob's passt oder nicht.", "present" }, { "Nenn mich {moi}. Brüllen geht auch.", "present" }, { "{moi}. Und ich bin laut, nur zur Warnung.", "present" },
},
gestures = {
friend = {
acts = {
    { "drückt {cible} herzhaft an sich", nil, "monte trophaut", "main contact" }, { "rempelt {cible} mit der Schulter an", nil, "monte trophaut petit", "corps contact", weak = true },
    { "haut {cible} kräftig auf den Rücken", nil, "monte trophaut", "main contact" }, { "grunzt beim Anblick von {cible} zufrieden", nil, nil, "voix yeux", mute = true },
    { "geht mit ausgebreiteten Armen auf {cible} zu", nil, "monte", "corps main" }, { "nickt {cible} wie {einem alten Bekannten|einer alten Bekannten} zu", nil, nil, "tete" },
    { "winkt {cible} zu sich heran", nil, nil, "main", weak = true }, { "quetscht {cible} zum Gruß beinahe die Finger", nil, "monte", "main contact kraft" },
    { "zieht für {cible} einen Hocker heran", "auberge", "monte", "main", w = 2 }, { "zügelt beim Anblick von {cible} sofort das Reittier", "monte", nil, "corps yeux", weak = true, w = 2 },
    { "strahlt {cible} unverhohlen an", nil, nil, "mine" },
},
manners = {
    { "mit schlecht versteckter Freude", nil, nil, "mine" }, { "mit einem breiten Grinsen", nil, nil, "mine" }, { "mit ganzer Kraft", nil, nil, "corps kraft", after = "contact" },
    { "nach einem kräftigen Schniefen", nil, "moimort", "voix" },
},
speech = {
    { "Da bist du ja!" }, { "Du lebst also noch?", nil, "mort" }, { "Hat ja lange genug gedauert." }, { "Fast hätt ich mir Sorgen gemacht." }, { "Schön, deine Visage wiederzusehen." },
    { "Wird aber auch Zeit." }, { "Ich hab gewettet, dass du wiederkommst." }, { "Ohne dich ist es stinklangweilig." }, { "Wo waren wir stehen geblieben?" }, { "Hast dich nicht verändert. Schade." },
    { "Los, erzähl. Wen hast du verprügelt?" }, { "Setz dich, du siehst fertig aus.", "auberge", "monte", nil, w = 2 },
    { "Immer noch so klein, wie ich sehe.", "petit", "moipetit", nil, w = 2 }, { "Bist du etwa noch gewachsen?", "grand moipetit", nil, nil, w = 2 },
    { "Haben dich deine Dämonen noch nicht gefressen?", "demoniste", nil, nil, w = 2 }, { "Und dein Vieh, wie geht's dem?", "chasseur", nil, nil, w = 2 },
    { "Erst meinen Beutel her, dann wird umarmt.", "voleur", nil, nil, w = 2 }, { "Der Klan hat nach dir gefragt.", "nain moinain", nil, nil, w = 2 },
    { "Komm her, ich muss dir was erzählen." }, { "Deine alten Geschichten hab ich noch im Ohr." }, { "Na, fertig mit Herumstreunen?" }, { "Wenigstens du hast noch dasselbe Gesicht." },
    { "Ist viel Zeit vergangen seither." }, { "Mir hat wer zum Meckern gefehlt." }, { "Holen wir die verlorene Zeit nach?" }, { "Wusst ich's doch, du bist zu stur, um zu verschwinden." },
    { "Dein Platz ist noch frei." },
} },
toast = {
acts = {
    { "knallt den Krug gegen den von {cible}", nil, "monte", "main chope laut clink" }, { "hebt den Krug zu Ehren von {cible}", nil, nil, "main chope" },
    { "schiebt {cible} einen Krug hinüber", "auberge", "monte", "main chope", w = 2 }, { "stößt mit {cible} an", nil, nil, "main chope clink" },
    { "leert den Krug auf das Wohl von {cible}", nil, nil, "main chope voix bu", mute = true }, { "schenkt {cible} nach und stößt an", nil, "monte", "main chope" },
    { "hält {cible} die Feldflasche hin", nil, "auberge", "main chope" }, { "donnert zu Ehren von {cible} den Krug auf den Tisch", "auberge", "monte", "main chope laut" },
},
manners = {
    { "ohne einen Tropfen zu verschütten", nil, nil, "corps", after = "bu" }, { "mit einem satten Rülpser", nil, nil, "mine", mute = true, after = "bu" },
    { "mit schiefem Grinsen", nil, nil, "mine" }, { "dass es nach allen Seiten spritzt", "auberge", nil, "corps", after = "clink" }, { "ohne große Umstände", nil, nil, "mine" },
},
speech = {
    { "Auf dich!" }, { "Trink, das wärmt.", nil, "chaud" }, { "Runter damit!" }, { "Auf die, die nicht mehr da sind.", nil, nil, "laut" }, { "Auf unsere alten Knochen, solange sie halten." },
    { "Wenn's brennt, ist es gut." }, { "Erst trinken, dann reden." }, { "Die nächste geht auf dich." }, { "Auf die Keilerei und alle, die heil rauskommen." },
    { "Du hast Durst, das sieht man." }, { "Langsam, du bist das nicht gewohnt.", "jeune" }, { "Endlich jemand, der trinken kann.", "nain", nil, nil, w = 2 },
    { "Mal sehen, ob Elfen Bier vertragen.", "elfe", "moielfe", nil, w = 2 }, { "Der Schluck ist ja größer als du.", "gnome", "moipetit", w = 2 },
    { "Keine Zaubertricks an meinem Trunk, ja?", "mage", w = 2 }, { "Nichts hilft besser gegen die Kälte.", "froid", nil, "froid", w = 2 },
    { "Bei der Hitze sagt man nicht nein.", "chaud", nil, "chaud", w = 2 }, { "Das ist der letzte. Na gut, der vorletzte.", "nuit" }, { "Auf unsere Farben!", "guilde", nil, nil, w = 2 },
    { "Auf dein Wohl, und gleich danach auf meins." }, { "Sauf aus, damit wir nachschenken können." }, { "Auf unsere Füße und jeden Weg, den sie geschafft haben.", nil, "moitauren" }, { "Auf alle, die ihre Schulden zahlen." },
    { "Auf Dach, Feuer und Fass.", "auberge" }, { "Zum Wohl, und auf morgen pfeifen wir." }, { "Möge deine Kehle nie trocken werden." }, { "Auf alle, die uns das Leben schwer gemacht haben." },
    { "Einen gegen den Durst, einen zum Vergnügen." }, { "Stoß fester an, ich werd langsam taub." }, { "Auf den Ersten, der unterm Tisch liegt.", "auberge" }, { "Auf unsere Mütter, die gerade wegschauen." },
    { "Trink, bevor ich's für dich tu." }, { "Auf das Leben, solange es währt." }, { "Du trinkst nicht zum ersten Mal, das seh ich." },
} },
battle = {
acts = {
    { "lässt neben {cible} die Knöchel knacken", nil, nil, "main yeux" }, { "knufft {cible} mit dem Ellbogen", nil, "monte trophaut", "corps contact", weak = true },
    { "spuckt in die Hände und nickt {cible} zu", nil, nil, "main tete" }, { "stellt sich mit der Waffe schützend vor {cible}", nil, "monte", "main corps" },
    { "winkt {cible} hinter sich", nil, "aguerri", "main" }, { "zeigt {cible} mit dem Kinn den Feind", nil, nil, "tete" },
    { "beißt die Zähne zusammen und schielt zu {cible}", nil, nil, "mine yeux" }, { "stößt mit der Faust gegen die von {cible}", nil, "monte", "main contact" },
},
manners = {
    { "den Gürtel enger schnallend", nil, nil, "main" }, { "mit rollenden Schultern", nil, nil, "corps" }, { "mit grimmiger Vorfreude", nil, nil, "mine" },
    { "ohne den Feind aus den Augen zu lassen", nil, nil, "yeux" },
},
speech = {
    { "Denen zeigen wir's!" }, { "Bleib hinten, wenn du Schiss hast.", nil, "aguerri guerrier" }, { "Erst hauen, dann reden." }, { "Den Dicksten nehm ich." },
    { "Steh mir nicht im Weg rum." }, { "Wenn ich umfalle, sammelst du mich auf." }, { "Fertig? Ich schon." }, { "Los, bringen wir's hinter uns." }, { "Gleich kracht's." },
    { "Ich hab schon Hässlichere gesehen." }, { "Du zauberst, ich erledige den Rest.", "mage", nil, nil, w = 2 }, { "Du flickst mich wieder zusammen, wenn's schiefgeht, ja?", "soigneur", nil, nil, w = 2 },
    { "Du und ich, ganz vorn.", "guerrier", nil, nil, w = 2 }, { "Dein Vieh und ich gehen zuerst.", "chasseur", nil, nil, w = 2 }, { "Ich lenk sie ab, du stichst zu.", "voleur", nil, nil, w = 2 },
    { "Halt deinen Dämon fest, nicht dass er mich beißt.", "demoniste", nil, nil, w = 2 }, { "Mach den Bären, das bringt die zur Ruhe.", "druide", nil, nil, w = 2 }, { "Guck zu und lern was.", "jeune", nil, nil, w = 2 },
    { "Nach dir. Du weißt, wie's geht.", "aguerri", nil, nil, w = 2 }, { "Ziel auf die Knie, da kommst du gut ran.", "gnome", "moipetit", nil, w = 2 }, { "Um die Knie kümmer ich mich.", "moipetit" },
    { "Spar dir die Luft, gebrüllt wird später." }, { "Bleib an der Seite, ich hol weit aus." }, { "Rein, draufhauen, raus." }, { "Mir jucken schon die Fäuste." },
    { "Aufs Zeichen geht's los. Das Zeichen bin ich." }, { "Bleib in meinem Schatten, der ist breit.", nil, "petit" }, { "Macht mir ja Platz." }, { "Keine Sorge, ich hab einen Plan. Zuschlagen." },
    { "Riecht nach Prügelei." },
} },
victory = {
acts = {
    { "versetzt {cible} einen freundschaftlichen Knuff", nil, "monte", "corps contact" }, { "wischt sich die Stirn und schaut zu {cible}", nil, nil, "main yeux", weak = true },
    { "verschnauft neben {cible}", nil, "moimort", "corps atem", weak = true }, { "reckt {cible} die Siegerfaust entgegen", nil, nil, "main" },
    { "zählt vor {cible} die blauen Flecken", nil, nil, "mine beulen", weak = true }, { "steckt die Waffe weg und nickt {cible} zu", nil, nil, "main tete" },
    { "klatscht mit {cible} ab", nil, "monte", "main contact" }, { "grinst {cible} erschöpft an", nil, nil, "mine" },
},
manners = {
    { "sich die Schulter knetend", nil, nil, "main" }, { "sichtlich zufrieden", nil, nil, "mine" }, { "schnaufend wie ein Ochse", nil, "moimort", "voix atem", mute = true },
    { "noch außer Atem", nil, "moimort", "voix corps" },
},
speech = {
    { "Nicht schlecht, was?" }, { "Hab schon Schlimmeres erlebt." }, { "So macht man das." }, { "Du bist noch in einem Stück, immerhin." }, { "Gibt's noch mehr davon?" }, { "Das macht Durst." },
    { "Hast gut hingelangt." }, { "Jederzeit wieder." }, { "Mir tut alles weh. Gutes Zeichen.", nil, "moimort" }, { "Verrat's keinem, aber ich wär fast ausgerutscht." },
    { "Riecht angebrannt. Gute Arbeit.", "mage", nil, nil, w = 2 }, { "Ohne dich läg ich jetzt da.", "soigneur", nil, nil, w = 2 }, { "Du haust ordentlich zu.", "guerrier", nil, nil, w = 2 },
    { "Dein Vieh hat sich einen Knochen verdient.", "chasseur", nil, nil, w = 2 }, { "Deinen Stich hab ich nicht mal kommen sehen.", "voleur", nil, nil, w = 2 }, { "Dein Dämon hat ganz schön geschuftet.", "demoniste", nil, nil, w = 2 },
    { "Hast dich gut geschlagen.", "jeune", nil, nil, w = 2 }, { "Das meiste hast du gemacht, muss man sagen.", "aguerri", nil, nil, w = 2 }, { "Das muss alles wieder geradegeklopft werden.", "forge", nil, "metier beulen" },
    { "Wer hat noch alle Zähne?" }, { "So, das wär erledigt." }, { "Wie sehen wir eigentlich aus?" }, { "Ich hab schon ruhigere Nickerchen gehabt." },
    { "Hast die Nerven behalten. Gut." }, { "So. Gibt's was zu essen?", nil, "moimort" }, { "Das wird denen eine Lehre sein." }, { "Ich hab die Schnauze voll, aber ich würd's wieder tun." },
    { "Die Geschichte muss erzählt werden." },
} },
thanks = {
acts = {
    { "klopft {cible} auf die Schulter", nil, "monte trophaut pnj", "main contact schulter", weak = true }, { "kratzt sich vor {cible} am Nacken", nil, nil, "main", weak = true },
    { "brummelt {cible} einen Dank zu", nil, nil, "voix", mute = true }, { "dankt {cible} mit einem Nicken", nil, nil, "tete" }, { "dankt {cible} mit einem Grunzen", nil, nil, "voix", mute = true },
    { "drückt {cible} etwas zu fest die Hand", nil, "monte", "main contact", weak = true }, { "dankt {cible} mit einem Knuff", nil, "pnj monte", "corps contact voix" },
    { "hebt zum Dank die Hand in Richtung {cible}", nil, nil, "main" }, { "starrt vor {cible} auf die eigenen Stiefel", nil, "monte moitauren", "yeux", weak = true },
},
manners = {
    { "ohne recht hinzusehen", nil, nil, "yeux" }, { "sichtlich verlegen", nil, nil, "mine" }, { "um Worte verlegen", nil, nil, "voix", mute = true }, { "nach einem Räuspern", nil, nil, "voix" },
},
speech = {
    { "Danke, hm." }, { "Mensch, danke. Ich schulde dir was." }, { "So was vergess ich nicht. Danke." }, { "Hättest du nicht tun müssen. Danke." }, { "Danke. Die nächste Runde geht auf mich.", nil, "aubergiste" },
    { "Du hast ein gutes Herz. Danke." }, { "Ich kann so was schlecht sagen. Danke." }, { "Danke. Wenn du kräftige Arme brauchst, weißt du Bescheid.", nil, "pnj" }, { "Das merk ich mir." }, { "Dank dir. Aber erzähl's nicht weiter." },
    { "Danke. Wenn du was zu flicken hast, das mach ich.", "forge", "forgeron", "metier" }, { "Kleiner Kerl, großes Herz. Danke.", "petit homme", "moipetit", nil, w = 2 },
    { "Danke. Bei dir lässt sich's aushalten.", "aubergiste", nil, nil, w = 4 }, { "Danke. Saubere Arbeit.", "forgeron", nil, nil, w = 4 }, { "Danke. Diesmal hast du mich kaum ausgenommen.", "marchand", nil, nil, w = 4 },
    { "Danke fürs Wachehalten. Da schläft sich's besser.", "garde", nil, nil, w = 4 }, { "Danke, dass du dich um die Tiere kümmerst.", "ecurie", nil, nil, w = 4 }, { "Danke für die Lektion.", "maitre", nil, nil, w = 4 },
    { "Danke. Pass mir gut auf das Zeug auf.", "banquier", nil, nil, w = 4 }, { "Danke. Und heb mir einen schönen Fisch auf.", "pecheur", nil, nil, w = 4 },
    { "Das war anständig. Danke." }, { "Danke. Du bist in Ordnung, aber bild dir nichts ein.", nil, "pnj" }, { "Das kriegst du zurück, versprochen." }, { "Na dann... danke eben." },
    { "Danke. Für so was hab ich ein langes Gedächtnis." }, { "Das hast du gut gemacht. Danke." }, { "Danke. Irgendwann bin ich dran." }, { "Danke. Da fällt mir ein Stein vom Herzen." },
} },
farewell = {
acts = {
    { "winkt {cible} noch einmal und macht kehrt", nil, "monte", "corps main depart", mute = true }, { "schultert den Sack und verabschiedet sich von {cible}", nil, nil, "main" },
    { "hebt vor dem Aufbruch die Hand in Richtung {cible}", nil, nil, "main" }, { "verabschiedet sich von {cible} mit einem Kopfnicken", nil, nil, "tete" },
    { "gibt {cible} noch einen letzten Klaps auf die Schulter", nil, "pnj monte trophaut", "main contact" }, { "brummt {cible} einen Abschiedsgruß zu", nil, nil, "voix", mute = true },
    { "stößt sich vor {cible} vom Tresen ab", "comptoir", "monte", "corps", weak = true, w = 2 }, { "schiebt den Hocker zurück und verabschiedet sich von {cible}", "auberge", "pnj monte", "corps", w = 2 },
    { "wendet das Reittier und verabschiedet sich von {cible}", "monte", nil, "corps main", w = 3 },
},
manners = {
    { "den Gürtel zurechtrückend", nil, nil, "main" }, { "ohne viel Getue", nil, nil, "mine" }, { "herzhaft gähnend", "soir", "moimort", "voix", mute = true }, { "ohne sich noch einmal umzudrehen", nil, nil, "yeux", mute = true, after = "depart" },
},
speech = {
    { "Na dann, bis die Tage!" }, { "So, genug geschwatzt, ich hab zu tun." }, { "Pass auf dich auf." }, { "Sieh zu, dass du am Leben bleibst.", nil, "pnj" }, { "Man läuft sich schon wieder über den Weg." }, { "Stirb mir nicht auf dumme Art.", nil, "pnj" },
    { "So, ich bin weg." }, { "Bis zum nächsten Mal. Dann zahlst du.", nil, "pnj" }, { "Mach's gut!" }, { "Geh schlafen, du siehst elend aus.", "nuit", "pnj" }, { "Ist spät, ich geh heim.", "soir" },
    { "Zieh dich warm an, es beißt.", "froid", nil, "froid", w = 2 }, { "Bleib hier nicht allein.", "sombre", "pnj", nil, w = 3 }, { "Guck, wo du hintrittst.", "dehors", "pnj" },
    { "Lass dich nicht tottrampeln.", "petit", "moipetit", nil, w = 2 }, { "Und spiel nicht so viel mit dem Feuer.", "mage", nil, nil, w = 2 }, { "Und lass deine Finger in deinen eigenen Taschen.", "voleur", nil, nil, w = 2 },
    { "Füttere dein Vieh anständig.", "chasseur", nil, nil, w = 2 }, { "Möge dein Krug nie leer werden.", "nain moinain", nil, nil, w = 2 }, { "Halt unsere Farben hoch.", "guilde", nil, nil, w = 2 },
    { "Stell mir ein Fass kalt.", "aubergiste", nil, nil, w = 4 }, { "Gute Wache. Schlaf nicht ein.", "garde", nil, nil, w = 4 }, { "Lass die Esse nicht ausgehen.", "forgeron", nil, nil, w = 4 },
    { "Ich komm wieder, wenn ich Geld hab.", "marchand", nil, nil, w = 4 }, { "Gib den Viechern was von mir.", "ecurie", nil, nil, w = 3 }, { "Ich geh das alles mal üben.", "maitre", nil, nil, w = 4 },
    { "Finger weg von meinem Geld.", "banquier", nil, nil, w = 4 }, { "Na dann, Petri Heil.", "pecheur", nil, nil, w = 4 },
    { "So, der Weg ruft.", nil, "pnj" }, { "Gib acht auf deinen Pelz." }, { "Ich mach mich los, bevor ich Wurzeln schlage." }, { "Bis irgendwann." },
    { "Wenn dir wer dumm kommt, sag, du kennst mich." }, { "Grüß deine Leute von mir." }, { "So. Ich geh, und zwar ohne Umdrehen." }, { "Iss was, sonst weht's dich weg.", nil, "pnj tauren orc nain mort" },
    { "Das machen wir mal wieder.", nil, "pnj" }, { "Halt die Augen offen und den Bauch voll." }, { "Ich muss los, hab noch ein Stück vor mir.", "dehors", "pnj" }, { "Ich hatte schon schlechtere Gesellschaft." },
    { "Ich lass dich, meine Stiefel werden unruhig.", nil, "moitauren" }, { "Halt dich gerade und hau nicht daneben.", nil, "pnj" }, { "Bis bald, wenn die Wege es wollen." },
} },
} }

---------------------------------------------------------------- Noble (Ihr)

P.noble = {
acts = {
    { "nickt {cible} achtungsvoll zu", nil, nil, "tete" },
    { "verneigt sich vor {cible}", nil, "monte", "corps tete" },
    { "legt zum Gruß vor {cible} die Hand aufs Herz", nil, nil, "main" },
    { "entbietet {cible} einen höflichen Gruß", nil, nil, "voix" },
    { "deutet vor {cible} eine Verbeugung an", nil, "monte", "corps" },
    { "bleibt in höflichem Abstand vor {cible} stehen", nil, "monte ami", "corps", weak = true },
    { "schenkt {cible} einen wohlmeinenden Blick", nil, "aguerri", "yeux mine" },
    { "hebt vor {cible} die Hand zum Zeichen des Friedens", "inconnu", nil, "main" },
    { "wendet sich {cible} zu", nil, nil, "corps", weak = true },
    { "tritt an {cible} heran", nil, "monte comptoir", "corps", weak = true },
    { "grüßt {cible} voller Respekt", nil, nil, "mine" },
    { "lässt {cible} den Vortritt", nil, "monte present pnj auberge ami", "corps" },
    { "senkt vor {cible} die Spitze der Waffe", nil, "present pnj auberge ville", "main" },
    { "ergreift den Unterarm von {cible}", "connu", "monte", "main contact" },
    { "legt {cible} eine Hand auf die Schulter", "ami", "monte trophaut", "main contact", w = 2 },
    { "erhebt sich beim Nahen von {cible} vom Tisch", "auberge", "pnj monte", "corps chope", w = 2 },
    { "bietet {cible} mit einer Geste einen Platz an", "auberge", "pnj monte", "main chope", w = 2 },
    { "grüßt {cible} vom Sattel herab", "monte", nil, "corps", w = 3 },
    { "zieht den Handschuh aus und reicht {cible} die Hand", "present", "monte", "main contact" },
    { "tritt höflich vor {cible} hin", "present", "monte", "corps", weak = true },
    { "grüßt {cible} in aller Form", "garde", nil, "main", w = 3 },
    { "wartet geduldig am Tresen auf {cible}", "comptoir", "monte", "yeux", weak = true, w = 2 },
},
manners = {
    { "ohne Eile", nil, nil, "mine", after = "corps" }, { "mit ernster Miene", nil, "ami", "mine" }, { "ein wenig förmlich", "inconnu", nil, "mine" },
    { "ohne den Blick abzuwenden", nil, "pnj", "yeux" }, { "in aufrechter Haltung", nil, "monte", "corps" },
    { "mit feinem Lächeln", "connu", nil, "mine" }, { "sichtlich erfreut", "ami", nil, "mine", w = 2 },
    { "den Umhang gegen die Kälte gerafft", "froid", nil, "main froid", w = 2 }, { "sich die Stirn betupfend", "chaud", "moimort", "chaud main", w = 2 },
    { "ohne sich die Müdigkeit anmerken zu lassen", "soir", nil, "mine" }, { "und sagt leise, um niemanden zu wecken", "nuit auberge", nil, "voix", w = 2, voiced = true, quiet = true },
    { "den Becher beiseitestellend", "auberge", nil, "main chope", w = 2 }, { "noch Ruß vom Ärmel wischend", "forge", nil, "main metier", w = 2 },
    { "und spricht mit ruhiger Stimme", nil, nil, "voix", voiced = true }, { "und fragt höflich", nil, nil, "voix", voiced = true, asks = true }, { "und sagt bedächtig", nil, nil, "voix", voiced = true },
    { "dem Reittier den Hals klopfend", "monte", nil, "main", w = 2 },
    { "mit geneigtem Haupt", "petit", "moipetit pnj", "tete", w = 2 },
},
speech = {
    { "{salutation}.", nil, "present" }, { "{salutation}. Ich störe doch nicht?" }, { "Möge Euer Weg unter einem guten Stern stehen.", "dehors", "pnj" },
    { "Kann ich Euch behilflich sein?", "inconnu" }, { "Ihr scheint Euren Weg zu suchen.", "inconnu dehors" }, { "Es tut wohl, in ein ehrliches Gesicht zu blicken.", "inconnu" },
    { "So kreuzen sich unsere Wege erneut.", "connu" }, { "Da seid Ihr ja. Wie ergeht es Euch?", "connu" }, { "Ich habe Euch in guter Erinnerung behalten.", "connu" },
    { "Ihr habt uns sehr gefehlt.", "ami", nil, nil, w = 2 }, { "Es ist mir eine Freude, Euch wohlauf zu sehen.", "ami", "mort", nil, w = 2 },
    { "Ein langer Tag steht bevor.", "matin" }, { "Es ist spät. Gönnt Euch etwas Ruhe.", "nuit", "pnj" }, { "Der Abend ist rasch hereingebrochen.", "soir" },
    { "Nehmt Euch vor der Kälte in Acht, sie verzeiht nichts.", "froid", "pnj", "froid", w = 2 }, { "Teilt Euer Wasser gut ein bei dieser Sonne.", "chaud jour", "pnj", "chaud", w = 2 },
    { "Dieses Land ist verflucht. Seid auf der Hut.", "sombre", nil, nil, w = 3 }, { "Wollt Ihr an meinem Tisch Platz nehmen?", "auberge", "pnj", "chope", w = 2 },
    { "Diese Stadt schläft wohl nie.", "ville nuit" }, { "Eure Rüstung verlangt nach dem Hammer. Kommt zu mir.", "forge maille", "pnj", "metier", w = 2 },
    { "Die Werke Eures Volkes habe ich stets bewundert.", "nain", "moinain pnj", nil, w = 2 }, { "Mögen unsere Ahnen über Euch wachen.", "nain moinain", nil, nil, w = 3 },
    { "Euer Volk hat wahre Wunder erbaut.", "gnome", "moignome pnj", nil, w = 2 }, { "Möge der Mond Eure Schritte erhellen.", "elfe", nil, nil, w = 2 },
    { "Die Menschen haben den Mut derer, die kurz leben.", "humain", "moihumain pnj" }, { "Die Ehre der Orcs steht außer Frage.", "orc", "moiorc pnj", nil, w = 2 },
    { "Mögen die Loa Euch gewogen sein.", "troll", "moitroll", nil, w = 2 },
    { "Eure Ruhe sei uns ein Vorbild.", "tauren", "moitauren pnj", nil, w = 2 }, { "Der Tod hat Euch die guten Sitten nicht genommen.", "mort", "moimort pnj", nil, w = 2 },
    { "Ihr habt die Welt wohl von höher oben gesehen als wir.", "eolide", "moieolide pnj", nil, w = 2 },
    { "Euer Arm wird von Wert sein, sollte es Ärger geben.", "guerrier", nil, nil, w = 2 },
    { "Das Licht behüte Euch, mein Bruder.", "paladin homme moipaladin", nil, nil, w = 3 }, { "Das Licht behüte Euch, meine Schwester.", "paladin femme moipaladin", nil, nil, w = 3 },
    { "Eure Gebete wiegen so manche Klinge auf.", "pretre", nil, nil, w = 3 }, { "Nutzt Euer Wissen mit Weisheit.", "mage", nil, nil, w = 2 },
    { "Ich richte nicht über Eure Kunst, doch ich behalte sie im Auge.", "demoniste", nil, nil, w = 3 }, { "Euer Gefährte macht eine stolze Figur.", "chasseur", nil, nil, w = 2 },
    { "Verschwiegenheit ist eine Tugend, so heißt es.", "voleur", nil, nil, w = 2 }, { "Die Natur hat in Euch {einen Hüter|eine Hüterin}.", "druide", nil, nil, w = 2 },
    { "Jeder beginnt einmal. Haltet durch.", "jeune", "pnj", nil, w = 2 }, { "Euer Ruf eilt Euch voraus.", "aguerri inconnu", nil, nil, w = 2 },
    { "Wir dienen demselben Banner.", "guilde", nil, nil, w = 2 },
    { "Ein einladendes Haus habt Ihr.", "aubergiste", nil, nil, w = 4 }, { "Hättet Ihr ein Zimmer für die Nacht?", "aubergiste", "matin", nil, w = 3 },
    { "Das ist bemerkenswerte Arbeit.", "forgeron", nil, nil, w = 3 }, { "Eure Waren genießen einen guten Ruf.", "marchand", nil, nil, w = 4 },
    { "Habt Dank, dass Ihr über uns wacht.", "garde", nil, nil, w = 4 }, { "Eure Tiere sind gut versorgt.", "ecurie", nil, nil, w = 4 },
    { "Ich komme, um zu lernen, wenn Ihr erlaubt.", "maitre", nil, nil, w = 4 }, { "Ich bewundere Eure Geduld. Ich habe nicht halb so viel.", "pecheur", nil, nil, w = 3 },
    { "Mein Erspartes ist bei Euch in guten Händen.", "banquier", nil, nil, w = 4 }, { "Bei Euch wird man stets freundlich empfangen.", "pnj bienvu", nil, nil, w = 2 },
    { "Ich bin {moi}. Mit wem habe ich die Ehre?", "present" }, { "Gestattet, dass ich mich vorstelle: {moi}.", "present" }, { "{moi}, zu Euren Diensten.", "present" },
    { "Man nennt mich {moi}. Ihr habt von mir nichts zu befürchten.", "present", "aguerri" }, { "Mein Name ist {moi}. Braucht Ihr Hilfe, so wendet Euch an mich.", "present" },
    { "{moi}. Mein Hammer steht Euch zu Diensten.", "present forge", nil, "metier", w = 2 }, { "{moi}. Erweist Ihr mir die Ehre, Euch zu setzen?", "present auberge", nil, "chope", w = 2 },
    { "{moi}, Diener des Lichts.", "present moipaladin moihomme", nil, nil, w = 2 }, { "{moi}, Dienerin des Lichts.", "present moipaladin moifemme", nil, nil, w = 2 },
    { "Welch glückliche Begegnung.", nil, "pnj" }, { "Darf ich Euch ein Stück begleiten?", "dehors", "pnj monte" }, { "Seid mir gegrüßt." }, { "Eure Gesellschaft ist mir eine Ehre.", nil, "pnj" },
    { "Möge dieser Tag Euch gnädig sein.", "jour" }, { "Man hat mir Gutes von diesem Haus erzählt. Nun weiß ich, weshalb.", "auberge", "connu" }, { "Lasst uns ein wenig reden, wenn es Euch beliebt." }, { "Zuweilen fügt es der Zufall aufs Beste.", nil, "pnj" },
    { "Wie steht es um die Wege in dieser Gegend?", "dehors" }, { "Ich bräuchte Euren Rat.", "pnj" }, { "Verzeiht, dass ich Euch behellige.", "pnj" }, { "Schenkt mir einen Augenblick, ich bitte Euch.", "pnj" },
    { "Man hat mir empfohlen, mich an Euch zu wenden.", "pnj", "bienvu" }, { "Ich will Eure Zeit nicht über Gebühr beanspruchen.", "pnj" }, { "{moi}. Es freut mich, Eure Bekanntschaft zu machen.", "present" }, { "Ich heiße {moi} und bin ganz Ohr.", "present" },
    { "{moi}. Sehr erfreut, Euch zu begegnen.", "present" }, { "{moi}. Ich hoffe, wir werden gute Freunde.", "present" }, { "Man ruft mich {moi}. Darf ich Euren Namen erfahren?", "present" },
},
gestures = {
friend = {
acts = {
    { "heißt {cible} herzlich willkommen", nil, nil, "mine" }, { "legt {cible} die Hand auf die Schulter", nil, "monte trophaut", "main contact", weak = true },
    { "geht {cible} mit offenen Händen entgegen", nil, "monte", "corps main" }, { "drückt {cible} lange die Hand", nil, "monte", "main contact" },
    { "verneigt sich in aufrichtiger Freude vor {cible}", nil, "monte", "corps mine tete" }, { "erhebt sich zur Begrüßung von {cible}", "auberge", "monte", "corps", w = 2 },
    { "schließt {cible} in die Arme", nil, "monte trophaut", "main contact" }, { "grüßt {cible} wie ein Mitglied der eigenen Familie", nil, nil, "mine", weak = true },
    { "lächelt {cible} voller Wärme entgegen", nil, "moimort", "mine" }, { "steigt zur Begrüßung von {cible} vom Reittier", "monte", nil, "corps", w = 2 },
},
manners = {
    { "sichtlich beglückt", nil, nil, "mine" }, { "mit verhaltener Rührung", nil, nil, "mine" }, { "mit warmem Blick", nil, "moimort", "yeux" },
    { "ohne auf die Etikette zu achten", nil, nil, "mine", after = "contact" },
},
speech = {
    { "Eure Gegenwart erfreut mein Herz.", nil, "moimort" }, { "Die Tage waren lang ohne Euch." }, { "Ein Gesicht, das ich wiederzusehen hoffte." }, { "Ihr habt mir gefehlt, ich gestehe es." },
    { "Ich hoffe, der Weg hat Euch verschont." }, { "Ich schulde Euch noch ein langes Gespräch." }, { "Wie ergeht es den Euren?" }, { "Mehr als einmal habe ich an Euch gedacht." },
    { "Nichts hätte mir größere Freude bereiten können." }, { "Nehmt Platz, ich bitte Euch.", "auberge", "monte", nil, w = 2 }, { "Eure Gebete müssen über mich gewacht haben.", "pretre", nil, nil, w = 2 },
    { "Das Licht führt uns wieder zusammen.", "paladin moipaladin", nil, nil, w = 3 }, { "Eurem treuen Gefährten geht es gut, wie ich sehe.", "chasseur", nil, nil, w = 2 },
    { "Hat Euer Schwertarm etwas Ruhe gefunden?", "guerrier", nil, nil, w = 2 }, { "Die Meinen fragen oft nach Euch.", "nain moinain", nil, nil, w = 2 }, { "Dieser Abend endet schöner, als er begann.", "soir" },
    { "Auf dieses Glück hatte ich kaum noch gehofft." }, { "Meine Gedanken haben Euch auf dem Weg begleitet." }, { "Ich habe dem Wiedersehen entgegengefiebert." }, { "Hier seid Ihr stets zu Hause.", "auberge" },
    { "Die Zeit hat nichts ausgelöscht." }, { "Erzählt mir alles, ich bitte Euch." }, { "Der Platz an meiner Seite blieb leer." }, { "Wie viel wir einander zu sagen haben." },
    { "Freundschaft ist der sicherste aller Wälle." },
} },
toast = {
acts = {
    { "erhebt das Glas zu Ehren von {cible}", nil, nil, "main chope" }, { "neigt den Becher in Richtung {cible}", nil, nil, "main chope tete" }, { "schenkt {cible} ein und erhebt das Glas", nil, "monte", "main chope" },
    { "stößt mit {cible} an", nil, nil, "main chope clink" }, { "bringt einen Trinkspruch auf {cible} aus", nil, nil, "main chope" }, { "steht auf und hält {cible} das Glas entgegen", "auberge", "monte", "main chope corps", w = 2 },
    { "teilt die Feldflasche mit {cible}", nil, "auberge", "main chope" },
},
manners = {
    { "mit feierlichem Ernst", nil, nil, "mine" }, { "den Blick fest und offen", nil, nil, "yeux" }, { "mit warmem Blick", nil, "moimort", "yeux" }, { "mit feinem Lächeln", nil, nil, "mine" },
},
speech = {
    { "Auf Euer Wohl und das der Euren." }, { "Auf jene, die nicht mehr unter uns sind." }, { "Auf den Frieden, wann immer er kommen mag." }, { "Möge es Eurem Haus nie an etwas fehlen." },
    { "Auf die Ehre und jene, die sie wahren." }, { "Trinken wir auf diese Begegnung." }, { "Möge uns der Morgen aufrecht finden." }, { "Auf die Straße, die uns zusammenführte." }, { "Auf Euren Mut." },
    { "Nichts geht über ein Zwergenbier, so heißt es.", "nain", "moinain", nil, w = 2 }, { "Auf unsere Berge.", "nain moinain", nil, nil, w = 3 }, { "Auf unser Banner.", "guilde", nil, nil, w = 2 },
    { "Auf das Licht, das uns behütet.", "paladin moipaladin", nil, nil, w = 2 }, { "Dies wird uns die Kälte vergessen lassen.", "froid", nil, "froid", w = 2 }, { "Möge Euch dieser Abend leicht sein.", "soir" },
    { "Auf Eure ersten Schritte in die Welt.", "jeune", nil, nil, w = 2 }, { "Auf Eure Taten, von denen man bis hierher spricht.", "aguerri", nil, nil, w = 2 },
    { "Auf Eure Vorhaben und ihr Gelingen." }, { "Auf das Andenken der Gerechten." }, { "Auf die Freundschaft, die keiner Schwüre bedarf." }, { "Möge dieser Trunk unser gutes Einvernehmen besiegeln." },
    { "Auf das gegebene Wort." }, { "Auf die Herdfeuer, die wir zurückließen." }, { "Auf die Hoffnung, so klein sie auch sei." }, { "Mögen wir noch in zehn Jahren anstoßen." },
    { "Auf Euren guten Stern." }, { "Auf die seltenen Stunden der Ruhe." }, { "Auf jene, die wachen, während wir trinken." }, { "Ich trinke auf Euer Glück." },
    { "Auf die Weisheit, die uns dieser Trunk nicht rauben möge." }, { "Auf alle, die niemanden zum Anstoßen haben." }, { "Möge man Euren Namen stets mit Achtung nennen." },
} },
battle = {
acts = {
    { "stellt sich an die Seite von {cible}", nil, "monte", "corps" }, { "hebt die Waffe und gibt {cible} ein Zeichen", nil, nil, "main" }, { "sieht {cible} fest in die Augen", nil, nil, "yeux", weak = true },
    { "grüßt {cible} mit erhobener Waffe", nil, nil, "main" }, { "neigt vor dem Angriff das Haupt in Richtung {cible}", nil, nil, "tete" }, { "legt an der Seite von {cible} die Hand an die Waffe", nil, nil, "corps mine", mute = true },
    { "ergreift den Unterarm von {cible}", nil, "monte", "main contact", weak = true },
},
manners = {
    { "die Handschuhe straff ziehend", nil, nil, "main" }, { "in vollkommener Ruhe", nil, nil, "mine" }, { "ohne zu zittern", nil, nil, "mine tete" }, { "mit einem leisen Gebet auf den Lippen", "moipaladin", nil, "voix", mute = true },
},
speech = {
    { "Lasst uns zusammenbleiben." }, { "Was immer geschieht, haltet stand." }, { "Es ist mir eine Ehre, an Eurer Seite zu kämpfen." }, { "Keinen Fußbreit dürfen wir weichen." }, { "Möge unsere Sache uns Kraft verleihen." },
    { "Sollte ich fallen, haltet nicht meinetwegen an." }, { "Treffen wir sicher, und treffen wir gemeinsam." }, { "Niemand wird zurückgelassen." }, { "Schont Euren Atem, es wird dauern." }, { "Ich gebe auf Euch acht. Vorwärts." },
    { "Bleibt hinter mir, Eure Zauber tun den Rest.", "mage", nil, nil, w = 2 }, { "Unser Leben liegt in Euren Händen.", "soigneur", nil, nil, w = 2 }, { "Halten wir die Reihe, Ihr und ich.", "guerrier", nil, nil, w = 2 },
    { "Mögen Eure Schüsse sicher sein.", "chasseur", nil, nil, w = 2 }, { "Schlagt zu, wo sie nicht hinsehen.", "voleur", nil, nil, w = 2 }, { "Das Licht ist mit uns.", "paladin moipaladin", nil, nil, w = 2 },
    { "Möge die Natur mit uns streiten.", "druide", nil, nil, w = 2 }, { "Tut, was nötig ist. Ich stehe dafür ein.", "demoniste", nil, nil, w = 2 }, { "Bleibt nah bei mir, so wird alles gut.", "jeune", nil, nil, w = 2 },
    { "Ich folge Eurem Beispiel.", "aguerri", nil, nil, w = 2 }, { "Für unser Banner!", "guilde", nil, nil, w = 2 },
    { "Wahren wir unsere Ehre, koste es, was es wolle." }, { "Niemanden hätte ich lieber an meiner Seite." }, { "Möge jeder seine Pflicht tun." }, { "Kein Hass. Nur Entschlossenheit." },
    { "Fasst Mut, die Stunde ist gekommen." }, { "Ich bürge mit meinem Leben für das Eure." }, { "Schreiten wir im Gleichschritt voran." }, { "Lassen wir die Furcht hinter uns." },
    { "Für jene, die sich nicht wehren können." },
} },
victory = {
acts = {
    { "salutiert {cible} mit der Waffe", nil, nil, "main" }, { "nickt {cible} anerkennend zu", nil, nil, "tete" }, { "atmet an der Seite von {cible} auf", nil, "moimort", "corps", weak = true },
    { "verneigt sich tief vor {cible}", nil, "monte", "corps tete" }, { "reicht {cible} die Hand", nil, "monte", "main contact" }, { "schaut prüfend nach {cible}", nil, nil, "yeux" },
    { "steckt die Waffe weg und wendet sich {cible} zu", nil, nil, "main corps", weak = true },
},
manners = {
    { "mit müdem Lächeln", nil, nil, "mine" }, { "noch außer Atem", nil, "moimort", "voix corps" }, { "mit stiller Erleichterung", nil, nil, "mine" }, { "sich den Staub von den Schultern klopfend", nil, nil, "main corps" },
},
speech = {
    { "Gut gekämpft." }, { "Ihr habt Euch tapfer geschlagen." }, { "Seid Ihr wohlauf?" }, { "Der Sieg gebührt uns beiden." }, { "Gedenken wir derer, die gefallen sind." }, { "Möge nun Ruhe einkehren." },
    { "Ohne Euch stünde ich nicht mehr hier." }, { "Unser Mut hat sich gelohnt." }, { "Das war hart. Und wir stehen noch." }, { "Es war mir eine Ehre." },
    { "Eure Zauberkunst war meisterhaft.", "mage", nil, nil, w = 2 }, { "Euch verdanke ich mein Leben.", "soigneur", nil, nil, w = 2 }, { "Euer Arm hat keinen Augenblick gewankt.", "guerrier", nil, nil, w = 2 },
    { "Eurem Gefährten gebührt ein Festmahl.", "chasseur", nil, nil, w = 2 }, { "Ihr habt das Zeug zu großen Taten.", "jeune", nil, nil, w = 2 }, { "Von Euch kann man viel lernen.", "aguerri", nil, nil, w = 2 }, { "Ehre unserem Banner.", "guilde", nil, nil, w = 2 },
    { "Wir dürfen erhobenen Hauptes gehen." }, { "Diesmal hat das Recht obsiegt." }, { "Kommt wieder zu Atem, Ihr habt es Euch verdient." }, { "Die Gefahr ist gebannt, fürs Erste." },
    { "Keine Prahlerei. Wir taten, was nötig war." }, { "Lasst uns Eure Rüstung richten.", "forge maille", nil, "metier" }, { "Davon wird man noch erzählen." },
    { "Mögen die Besiegten Frieden finden." }, { "Stolz erfüllt mich, an Eurer Seite gestanden zu haben." }, { "Nun mögen wir die Waffen ruhen lassen." },
} },
thanks = {
acts = {
    { "verneigt sich dankbar vor {cible}", nil, "monte", "corps tete" }, { "legt zum Dank vor {cible} die Hand aufs Herz", nil, nil, "main herz" }, { "neigt das Haupt vor {cible}", nil, nil, "tete", weak = true },
    { "drückt {cible} dankbar die Hand", nil, "monte", "main contact" }, { "dankt {cible} mit warmen Worten", nil, nil, "voix", weak = true },
    { "schenkt {cible} ein dankbares Lächeln", nil, nil, "mine" }, 
},
manners = {
    { "aus tiefstem Herzen", nil, "moimort", "mine herz" }, { "sichtlich bewegt", nil, nil, "mine" }, { "ohne den Blick zu senken", nil, nil, "yeux" }, { "in aller Bescheidenheit", nil, nil, "mine" },
},
speech = {
    { "Habt Dank." }, { "Ich stehe in Eurer Schuld." }, { "Eure Güte werde ich nicht vergessen." }, { "Ihr erweist mir einen großen Dienst." }, { "Von Herzen: danke.", nil, "moimort" },
    { "Nehmt meinen aufrichtigen Dank." }, { "Solche Großmut ist selten." }, { "Ich weiß das sehr zu schätzen." }, { "Ihr hättet es nicht tun müssen. Umso mehr danke ich Euch." }, { "Möge Euch diese Güte vergolten werden." },
    { "Das Licht lohne es Euch.", "moipaladin" }, { "Habt Dank für Eure Gastfreundschaft.", "aubergiste", nil, nil, w = 4 }, { "Habt Dank für die vortreffliche Arbeit.", "forgeron", nil, nil, w = 4 },
    { "Habt Dank, Ihr wart sehr zuvorkommend.", "marchand", nil, nil, w = 4 }, { "Habt Dank für Eure Wachsamkeit.", "garde", nil, nil, w = 4 }, { "Habt Dank, dass Ihr so gut für die Tiere sorgt.", "ecurie", nil, nil, w = 4 },
    { "Habt Dank für die Unterweisung.", "maitre", nil, nil, w = 4 }, { "Habt Dank für Eure Sorgfalt.", "banquier", nil, nil, w = 4 }, { "Habt Dank und stets reichen Fang.", "pecheur", nil, nil, w = 4 },
    { "Wann immer Ihr mich braucht, ruft nach mir.", nil, "pnj" }, { "Eine noble Tat." }, { "Die Meinen sollen davon erfahren." }, { "Mein Dank ist Euch gewiss." },
    { "Auf mein Wort, ich werde es Euch vergelten." }, { "Ich danke Euch, mehr als Worte sagen können." }, { "Es gibt noch edle Seelen auf dieser Welt." }, { "Ihr ehrt mich." },
    { "Ich werde mich dessen würdig erweisen." },
} },
farewell = {
acts = {
    { "verneigt sich zum Abschied vor {cible}", nil, "monte", "corps tete" }, { "hebt zum Lebewohl die Hand vor {cible}", nil, nil, "main" }, { "nimmt mit einem Nicken Abschied von {cible}", nil, nil, "tete" },
    { "grüßt {cible} ein letztes Mal und geht", nil, "monte", "corps depart letzt", mute = true }, { "drückt {cible} zum Abschied die Hand", nil, "monte pnj", "main contact" },
    { "wünscht {cible} mit leiser Stimme alles Gute", nil, nil, "voix", mute = true }, { "erhebt sich und verabschiedet sich von {cible}", "auberge", "monte", "corps", w = 2 },
    { "verabschiedet sich von {cible} und wendet das Reittier", "monte", nil, "corps depart", mute = true, w = 2 }, { "legt zum Abschied vor {cible} die Hand aufs Herz", nil, nil, "main" },
},
manners = {
    { "nicht ohne Bedauern", nil, nil, "mine" }, { "den Umhang zurechtrückend", nil, nil, "main" }, { "in aller Form", nil, nil, "mine" },
    { "mit einem letzten Blick zurück", nil, nil, "yeux letzt", after = "depart", mute = true },
},
speech = {
    { "Lebt wohl." }, { "Möge Euer Weg sicher sein.", nil, "pnj" }, { "Auf ein baldiges Wiedersehen." }, { "Gebt auf Euch acht." }, { "Ich muss nun fort. Es war mir eine Freude." },
    { "Mögen sich unsere Wege abermals kreuzen." }, { "Möge das Glück Euch hold bleiben." }, { "Ich empfehle mich." }, { "Grüßt die Euren von mir.", nil, "pnj" },
    { "Möge das Licht Euch leuchten.", "moipaladin" }, { "Geruhsame Nacht.", "nuit" }, { "Einen ruhigen Abend noch.", "soir" }, { "Hüllt Euch gut ein gegen die Kälte.", "froid", "pnj", "froid", w = 2 },
    { "Weilt nicht zu lange an diesem finsteren Ort.", "sombre", "pnj", nil, w = 3 }, { "Seid wachsam auf den Wegen.", "dehors", "pnj" }, { "Möge Euer Gefährte Euch gut beschützen.", "chasseur", nil, nil, w = 2 },
    { "Unser Banner begleite Euch.", "guilde", nil, nil, w = 2 }, { "Haltet Euer Haus so warm, wie ich es fand.", "aubergiste", nil, nil, w = 4 }, { "Eine ruhige Wache wünsche ich.", "garde", nil, nil, w = 4 },
    { "Ich werde wiederkommen.", "marchand", nil, nil, w = 3 }, { "Ich will Eure Lehren beherzigen.", "maitre", nil, nil, w = 4 }, { "Möge Euer Amboss nie verstummen.", "forgeron", nil, nil, w = 4 },
    { "Die Pflicht ruft mich." }, { "Bis uns das Schicksal wieder zusammenführt." }, { "Möge Friede mit Euch gehen." }, { "Ich wünsche Euch alles Gute." },
    { "Haltet Euch wacker." }, { "Es schmerzt, so bald zu scheiden.", nil, "pnj" }, { "Ich werde an Euch denken." }, { "Vergesst nicht, dass Ihr auf mich zählen könnt.", nil, "pnj" },
    { "Mögen gute Tage vor Euch liegen." },
} },
} }

---------------------------------------------------------------- Mystérieux (Ihr)

P.mysterious = {
acts = {
    { "gibt {cible} ein verstohlenes Zeichen", nil, nil, "main" }, { "grüßt {cible} allein mit den Augen", nil, nil, "yeux mine voix", mute = true },
    { "neigt kaum merklich den Kopf vor {cible}", nil, nil, "tete" }, { "beobachtet {cible} eine lange Weile", nil, "pnj", "yeux", weak = true },
    { "hält wenige Schritte vor {cible} inne", nil, "monte", "corps", weak = true }, { "taucht lautlos neben {cible} auf", nil, "monte auberge pnj", "corps voix", weak = true },
    { "deutet in Richtung {cible} einen Gruß an", nil, nil, "main" }, { "berührt beim Anblick von {cible} den Rand der Kapuze", nil, nil, "main" },
    { "richtet langsam den Blick auf {cible}", nil, nil, "yeux" }, { "raunt {cible} einen Gruß zu", nil, nil, "voix", mute = true },
    { "umrundet {cible} mit wachsamem Blick", "inconnu", "monte auberge", "corps yeux" }, { "grüßt {cible} aus der Ferne", nil, "pnj present", "corps" },
    { "beugt sich zu {cible} hinüber", nil, "monte", "corps", weak = true },
    { "schiebt sich unauffällig neben {cible}", "connu", "monte", "corps", weak = true }, { "drückt {cible} für einen Augenblick die Hand", "ami", "monte", "main contact yeux", w = 2 },
    { "deutet für {cible} auf einen leeren Stuhl", "auberge", "pnj monte", "main chope", w = 2 }, { "schiebt {cible} ein Glas hin", "auberge", "pnj monte", "main chope", w = 2 },
    { "lenkt das Reittier quer vor {cible}", "monte", "pnj", "corps", weak = true, w = 2 }, { "lässt {cible} zuerst sprechen", "comptoir", nil, "voix", mute = true, w = 2 },
    { "gibt {cible} ein kaum sichtbares Zeichen", "garde", nil, "main", w = 2 }, { "schlägt vor {cible} die Kapuze zurück", "present", nil, "main mine" },
    { "fasst sich ein Herz und spricht {cible} an", "present", nil, "voix main", weak = true },
},
manners = {
    { "ohne ein Wort", nil, nil, "voix", mute = true }, { "mit undurchdringlicher Miene", nil, nil, "mine" }, { "mit rätselhaftem Lächeln", nil, nil, "mine" },
    { "ohne aus dem Schatten zu treten", nil, "jour monte", "corps" }, { "mit einem Blick über die Schulter", nil, nil, "yeux" },
    { "und haucht", nil, nil, "voix", voiced = true }, { "und raunt", nil, nil, "voix", voiced = true, quiet = true }, { "und flüstert", nil, nil, "voix", voiced = true, quiet = true },
    { "im Stillen die Ausgänge zählend", "auberge", nil, "yeux voix", w = 2 }, { "eine Münze zwischen den Fingern drehend", nil, nil, "main" },
    { "scheinbar unberührt von der Kälte", "froid", nil, "froid mine", w = 2 }, { "trotz der Hitze ohne einen Tropfen Schweiß", "chaud", nil, "chaud mine", w = 2 },
    { "fast schon eins mit der Menge", "ville", "monte comptoir present", "corps", mute = true }, { "den Blick zu den Sternen gehoben", "nuit dehors", nil, "yeux", w = 2 },
    { "ein Kraut zwischen den Fingern zerreibend", "herbes", nil, "main metier", w = 2 },
    { "als ginge es um ein Geheimnis", "ami", nil, "mine yeux", w = 2 },
},
speech = {
    { "{salutation}. Sprechen wir leise." }, { "Ich habe Euch erwartet.", nil, "present pnj" }, { "Ihr seid nicht zufällig hier.", "inconnu" }, { "Man beobachtet uns. Lächelt.", nil, "comptoir" },
    { "Ich habe von Euch gehört.", "inconnu" }, { "Eure Schritte sind lauter, als Ihr glaubt.", "inconnu dehors" }, { "Schon wieder Ihr. Das Schicksal ist beharrlich.", "connu" },
    { "Ich wusste, dass wir uns wiedersehen.", "connu" }, { "Ihr habt Euch verändert seit dem letzten Mal.", "connu" },
    { "Vor Euch lasse ich die Deckung sinken. Ein wenig.", "ami", nil, nil, w = 2 }, { "Ich habe nicht vergessen, was wir wissen.", "ami", nil, nil, w = 2 },
    { "Das Morgenlicht verbirgt schlecht, was die Nacht getan hat.", "matin" }, { "Die Nacht hat Ohren.", "nuit", nil, nil, w = 2 }, { "Die Schatten werden länger.", "soir", "auberge ville" },
    { "Die Kälte verwischt Spuren. Wie gelegen.", "froid", nil, "froid", w = 2 }, { "Die heiße Erde behält ihre Toten gut.", "chaud dehors", nil, "chaud", w = 2 }, { "Hier sprechen die Toten. Hört hin.", "sombre", nil, nil, w = 3 },
    { "Dreht Euch nicht um.", "dehors", "present pnj" }, { "In Gasthäusern lernt man vieles.", "auberge", nil, nil, w = 2 }, { "Die Menge ist das beste Versteck.", "ville", "comptoir" },
    { "Der Stein vergisst nichts, das wisst Ihr besser als ich.", "nain", "moinain", nil, w = 2 }, { "Unsere Väter haben Tore versiegelt, die verschlossen bleiben sollten.", "nain moinain", nil, nil, w = 2 },
    { "Eure Zahnräder werden Euch eines Tages verraten.", "gnome", nil, nil, w = 2 }, { "Ihr saht Wälder wachsen. Ich Geheimnisse.", "elfe", "moielfe", nil, w = 2 }, { "Die Menschen vergessen rasch. Ich nicht.", "humain", "moihumain" },
    { "Euer Blut erinnert sich. Misstraut ihm.", "orc", nil, nil, w = 2 }, { "Eure Geister sprechen auch zu mir.", "troll", "moitroll", nil, w = 2 }, { "Die Erde hatte mir Eure Schritte angekündigt.", "tauren", "moitauren", nil, w = 2 },
    { "Ihr habt gesehen, was dahinter liegt. Sagt nichts.", "mort", "moimort", nil, w = 2 }, { "Der Wind hat mir Eure Geheimnisse zugetragen.", "eolide", nil, nil, w = 2 },
    { "Wir wandeln in denselben Schatten.", "voleur", nil, nil, w = 3 }, { "Magie hat einen Geruch. Ihr tragt ihn.", "mage", nil, nil, w = 3 }, { "Was Euch folgt, ist mehr als nur ein Schatten.", "demoniste", nil, nil, w = 3 },
    { "Euer Licht sieht man von weitem. Zu weit.", "soigneur", "druide", nil, w = 2 }, { "Euer Tier hat mich vor Euch gewittert.", "chasseur", nil, nil, w = 3 }, { "Wie viele Gesichter tragt Ihr?", "druide", nil, nil, w = 3 },
    { "Eisen schützt nicht vor allem.", "maille", nil, nil, w = 2 }, { "Ihr ahnt noch nicht, was Euch erwartet.", "jeune", "pnj", nil, w = 2 }, { "Eure Narben erzählen eine lange Geschichte.", "aguerri", "pnj", nil, w = 2 },
    { "Unser Banner verbirgt mehr, als es zeigt.", "guilde", nil, nil, w = 2 },
    { "Ein Platz ganz hinten, mit dem Rücken zur Wand.", "aubergiste", w = 4 }, { "Wer hat letzte Nacht hier geschlafen?", "aubergiste", nil, nil, w = 3 }, { "Diese Klinge, für wen habt Ihr sie geschmiedet?", "forgeron", nil, nil, w = 3 },
    { "Zeigt mir, was Ihr nicht verkauft.", "marchand", nil, nil, w = 4 }, { "Ihr habt nichts gesehen, nicht wahr?", "garde", nil, nil, w = 4 }, { "Eure Tiere sind unruhig heute Abend.", "ecurie soir", nil, nil, w = 3 },
    { "Eine Lektion fehlt mir noch.", "maitre", nil, nil, w = 4 }, { "Das Wasser gibt stets zurück, was man ihm anvertraut.", "pecheur", nil, nil, w = 4 }, { "Hat jemand nach meinem Fach gefragt?", "banquier", nil, nil, w = 4 },
    { "Ich hätte eine Frage. Nur eine.", "pnj" }, { "Ihr könnt ein Geheimnis wahren. Das gefällt mir.", "pnj bienvu", nil, nil, w = 2 },
    { "Man nennt mich {moi}. Manchmal.", "present" }, { "{moi}. Vergesst diesen Namen.", "present" }, { "Mein Name? {moi}, für heute.", "present" }, { "{moi}. Der Rest kommt zu seiner Zeit.", "present" },
    { "Ein Name? Sagen wir {moi}.", "present" }, { "{moi}. Euren Namen kenne ich bereits.", "present" }, { "{moi}. Trinkt und stellt keine Fragen.", "present auberge", nil, "chope", w = 2 },
    { "{moi}. Ich habe Dinge geschmiedet, die man besser vergisst.", "present forge", nil, "metier", w = 2 },
    { "Sieh an. Ihr.", "connu", "pnj" }, { "Ich hätte wetten können, dass Ihr es seid.", "connu", "pnj" }, { "Ihr habt mich bemerkt. Das gelingt wenigen.", nil, "pnj" }, { "Bleibt ruhig. Gehen wir ein Stück.", nil, "pnj auberge monte" },
    { "Euer Gesicht sagt mir etwas. Meines sagt Euch nichts.", "inconnu" }, { "Manche Begegnungen sind uns bestimmt.", nil, "pnj" }, { "Ein weiteres Zeichen. Ich zähle mit." }, { "Sprecht nicht zu laut von mir." },
    { "Hat man Euch hier postiert, oder ist das Zufall?", "inconnu" }, { "Die Wände lauschen. Grüßen wir auch sie.", "auberge" }, { "Man hat mir von Euch erzählt. Im Flüsterton.", "pnj" }, { "War jemand vor mir hier?", "pnj" },
    { "Ich bin nicht aus dem Grund hier, den Ihr vermutet.", "pnj" }, { "Antwortet, als wäre nichts.", "pnj" }, { "Ihr wisst mehr, als Ihr sagt.", "pnj" }, { "{moi}. Ein Name unter vielen.", "present" },
    { "Sagt ruhig {moi}. Andere flüstern es.", "present" }, { "{moi}. Schreibt das nirgends auf.", "present" }, { "Ich höre auf den Namen {moi}, wenn ich denn höre.", "present" }, { "{moi}. Schon ein Geheimnis weniger.", "present" },
},
gestures = {
friend = {
acts = {
    { "nickt {cible} wissend zu", nil, nil, "tete" }, { "legt {cible} flüchtig die Hand auf den Arm", nil, "monte trophaut", "main contact" },
    { "tritt aus dem Schatten auf {cible} zu", nil, "monte", "corps", weak = true }, { "hebt bei der Ankunft von {cible} nur eine Braue", nil, nil, "mine", weak = true },
    { "gibt {cible} das alte Zeichen", nil, nil, "main" }, { "fasst {cible} kurz am Unterarm", nil, "monte", "main contact" },
    { "lächelt {cible} beinahe unmerklich an", nil, nil, "mine" }, { "rückt für {cible} einen Stuhl in den Schatten", "auberge", "monte", "main", w = 2 },
    { "lenkt das Reittier dicht an {cible} heran", "monte", nil, "corps", weak = true, w = 2 },
},
manners = {
    { "ohne jede Überraschung", nil, nil, "mine" }, { "mit einem Anflug von Wärme", nil, "moimort", "mine" }, { "nach einem Blick in die Runde", nil, nil, "yeux" }, { "als wäre kein Tag vergangen", nil, nil, "corps" },
},
speech = {
    { "Ihr kommt genau zur rechten Stunde." }, { "Ich habe Eure Rückkehr gespürt." }, { "Da seid Ihr. Unversehrt, wie es scheint." }, { "Wir haben einander viel zu erzählen. Später." }, { "Die Karten hatten Euch angekündigt." },
    { "Euer Gesicht ist mir von allen das liebste." }, { "Ihr habt mir gefehlt. Behaltet es für Euch." }, { "Noch immer am Leben. Wie ungewöhnlich für unsereins." }, { "Ich habe Euren Platz freigehalten." }, { "Die alten Geheimnisse sind noch sicher." },
    { "Niemand ist Euch gefolgt? Gut." }, { "Was Ihr inzwischen gesehen habt, steht in Euren Augen." }, { "Manche Fäden reißen nie." }, { "Ich hatte Euren Namen erst gestern im Ohr." },
    { "Setzt Euch. Hier hört uns keiner.", "auberge", "monte", nil, w = 2 }, { "Euer Begleiter erkennt mich noch.", "chasseur", nil, nil, w = 2 }, { "Eure Finger sind hoffentlich so flink wie einst.", "voleur", nil, nil, w = 2 },
    { "Ihr riecht noch immer nach Zauberei.", "mage", nil, nil, w = 2 }, { "Die Nacht gibt zurück, was sie genommen hat.", "nuit" }, { "Wo wart Ihr? Nein, sagt es nicht." },
    { "Unsere Wege sind wohl verschlungen." }, { "Ich wusste, das Schweigen würde enden." }, { "Endlich jemand, dem ich nichts erklären muss." },
} },
toast = {
acts = {
    { "hebt den Becher kaum eine Handbreit in Richtung {cible}", nil, nil, "main chope" }, { "schiebt {cible} einen vollen Becher zu", nil, "monte", "main chope" },
    { "stößt lautlos mit {cible} an", nil, nil, "main chope voix" }, { "trinkt auf {cible}", nil, nil, "main chope" },
    { "neigt das Glas in Richtung {cible}", nil, nil, "main chope tete" }, { "schenkt {cible} aus einer unbeschrifteten Flasche ein", nil, "monte", "main chope" },
    { "reicht {cible} eine kleine Flasche", nil, "auberge", "main chope" },
},
manners = {
    { "ohne den Blick abzuwenden", nil, nil, "yeux" }, { "mit rätselhaftem Lächeln", nil, nil, "mine" }, { "nach einem Blick zur Tür", "auberge", nil, "yeux" }, { "in aller Stille", nil, nil, "voix", mute = true },
    { "ohne eine Miene zu verziehen", nil, nil, "mine" },
},
speech = {
    { "Auf das, was ungesagt bleibt." }, { "Auf die Abwesenden. Und auf ihre Geheimnisse." }, { "Trinkt. Fragt später." }, { "Auf den nächsten Morgen, wenn er denn kommt." }, { "Auf alte Schulden." },
    { "Auf jene, die aus dem Schatten wachen." }, { "Keine Sorge, diesmal ist nichts darin." }, { "Auf das Schicksal, das Ohren hat." }, { "Auf verschlossene Türen." }, { "Auf das Vergessen, wenn es uns dient." },
    { "Ein Schluck löst die Zunge. Nehmt Euch in Acht." }, { "Auf den Zufall, falls es ihn gibt." }, { "Auf gute Masken." }, { "Auf die Nacht und ihre Kinder.", "nuit" }, { "Auf das Feuer, das die Kälte fernhält.", "froid", nil, "froid", w = 2 },
    { "Auf den Schatten, so rar unter dieser Sonne.", "chaud jour", nil, "chaud", w = 2 }, { "Auf die Tiefen und was sie bergen.", "nain", nil, nil, w = 2 }, { "Auf Eure Zauber, mögen sie Euch gehorchen.", "mage", nil, nil, w = 2 },
    { "Auf unser Banner und auf das, was dahinter liegt.", "guilde", nil, nil, w = 2 }, { "Auf die Toten. Sie hören mit." }, { "Auf das Ende, das noch auf sich warten lässt." }, { "Auf Wege ohne Spuren." },
    { "Jeder Schluck hat einen Grund. Meiner bleibt geheim." }, { "Auf Euch. Mehr sage ich nicht." }, { "Auf das, was wir beide gesehen haben." }, { "Auf die Geduld. Sie wird sich lohnen." }, { "Auf den, der uns gerade belauscht.", "auberge" },
} },
battle = {
acts = {
    { "wirft {cible} einen wissenden Blick zu", nil, nil, "yeux" }, { "zieht die Kapuze tief ins Gesicht und nickt {cible} zu", nil, nil, "main tete" },
    { "tritt lautlos an die Seite von {cible}", nil, "monte", "corps voix", weak = true }, { "prüft die Klinge und sieht dann zu {cible}", nil, nil, "main yeux", weak = true },
    { "gibt {cible} ein stummes Zeichen", nil, nil, "main", mute = true }, { "legt mit Blick auf {cible} mahnend einen Finger an die Lippen", nil, nil, "main yeux" },
    { "zeigt {cible} die Flanke des Feindes", nil, nil, "main" }, { "neigt kurz den Kopf in Richtung {cible}", nil, nil, "tete" },
},
manners = {
    { "in eisiger Ruhe", nil, nil, "mine" }, { "ohne ein Geräusch", nil, nil, "corps voix yeux", mute = true }, { "mit schmalen Augen", nil, nil, "yeux" }, { "mit dünnem Lächeln", nil, nil, "mine" },
},
speech = {
    { "Still jetzt. Gleich beginnt es." }, { "Ich habe ihr Ende bereits gesehen." }, { "Bleibt bei mir, was auch erscheint." }, { "Schlagt zu, bevor sie begreifen." }, { "Gleich fällt jemand. Sorgen wir dafür, dass es keiner von uns ist." },
    { "Zweifelt später." }, { "Die Zeichen stehen gut. Gut genug." }, { "Lasst sie glauben, wir zögerten." }, { "Achtet auf Euren Rücken. Ich achte mit." }, { "Keine Namen auf dem Feld." },
    { "Was auch geschieht, Ihr habt mich nie gesehen." }, { "Einer von denen weiß schon, dass es vorbei ist." }, { "Ganz ruhig. Sie riechen Furcht." }, { "Zaubert, ich halte sie auf.", "mage", nil, nil, w = 2 },
    { "Haltet Euch am Leben, und damit auch mich.", "soigneur", nil, nil, w = 2 }, { "Ihr vorn. Ich komme von dort, wo niemand hinsieht.", "guerrier", nil, nil, w = 2 }, { "Lasst Euer Tier sie wittern.", "chasseur", nil, nil, w = 2 },
    { "Zwei Schatten sind besser als einer.", "voleur", nil, nil, w = 2 }, { "Ruft, wen Ihr rufen müsst. Ich frage nicht.", "demoniste", nil, nil, w = 2 }, { "Bleibt hinter mir, und keinen Laut.", "jeune", w = 2 },
    { "Die Nacht kämpft auf unserer Seite.", "nuit" }, { "Es steht geschrieben. Sorgen wir dafür, dass es stimmt." }, { "Folgt mir, oder folgt Eurem Gespür." }, { "Kein Zurück mehr." }, { "Das Schicksal hält den Atem an." },
} },
victory = {
acts = {
    { "wischt schweigend die Klinge ab und nickt {cible} zu", nil, nil, "main tete voix", mute = true }, { "betrachtet {cible} mit neuer Aufmerksamkeit", nil, nil, "yeux" },
    { "lässt den Blick über das Feld schweifen und dann zu {cible}", nil, nil, "yeux", weak = true }, { "deutet vor {cible} eine knappe Verbeugung an", nil, "monte", "corps" },
    { "zieht die Kapuze zurück und atmet neben {cible} durch", nil, "moimort", "main corps", weak = true }, { "tippt {cible} leicht gegen die Schulter", nil, "monte trophaut", "main contact" },
    { "schenkt {cible} ein seltenes Lächeln", nil, nil, "mine" },
},
manners = {
    { "scheinbar ungerührt", nil, nil, "mine" }, { "noch immer lauschend", nil, nil, "tete" }, { "mit einem Blick in die Schatten", nil, nil, "yeux" }, { "mit kaum hörbarem Seufzen", nil, nil, "voix", mute = true },
},
speech = {
    { "So war es vorgesehen." }, { "Wir leben. Fragt nicht, warum." }, { "Sie werden nichts mehr verraten." }, { "Gehen wir, bevor jemand zählt." }, { "Ihr kämpft, als hättet Ihr es schon einmal erlebt." },
    { "Das war nur der erste Faden." }, { "Die Stille steht uns gut." }, { "Ihr habt mehr gezeigt, als Ihr wolltet." }, { "Merkt Euch ihre Gesichter. Oder besser nicht." }, { "Diesmal hat uns das Schicksal übersehen." },
    { "Kein Wort darüber, wie knapp es war." }, { "Eure Magie hat eine Handschrift. Ich habe sie gelesen.", "mage", nil, nil, w = 2 }, { "Ich schulde Eurer Heilkunst mehr, als mir lieb ist.", "soigneur", nil, nil, w = 2 },
    { "Ihr führt das Eisen wie jemand mit Vergangenheit.", "guerrier", nil, nil, w = 2 }, { "Ich sah Euch nicht zustechen. Ein Lob.", "voleur", nil, nil, w = 2 }, { "Für Euren ersten Tanz war das ordentlich.", "jeune", nil, nil, w = 2 },
    { "Wer Euch unterschätzt, tut es nur einmal.", "aguerri", nil, nil, w = 2 }, { "Die Unsrigen sollen nur die Hälfte erfahren.", "guilde", nil, nil, w = 2 }, { "Der Staub legt sich. Die Fragen bleiben." },
    { "Etwas sah uns zu. Jetzt ist es fort." }, { "Verwischen wir unsere Spuren." }, { "Es ist vorbei. Für heute." }, { "Ich wusste, wer von uns stehen bleibt." },
} },
thanks = {
acts = {
    { "neigt vor {cible} schweigend das Haupt", nil, nil, "tete voix", mute = true }, { "legt vor {cible} zwei Finger an die Lippen und verneigt sich", nil, "monte", "main corps tete" },
    { "dankt {cible} mit einem einzigen Blick", nil, nil, "yeux", mute = true }, { "berührt zum Dank vor {cible} den Rand der Kapuze", nil, nil, "main" },
    { "raunt {cible} einen Dank zu", nil, nil, "voix", mute = true }, { "drückt {cible} verstohlen die Hand", nil, "monte", "main contact", weak = true },
    { "prägt sich das Gesicht von {cible} gut ein", nil, nil, "mine", weak = true },
},
manners = {
    { "mit rätselhaftem Lächeln", nil, nil, "mine" }, { "nach langem Schweigen", nil, nil, "voix" }, { "ohne viele Worte", nil, nil, "mine voix" }, { "halb im Schatten", nil, "monte", "corps" },
},
speech = {
    { "Das bleibt unvergessen." }, { "Ich schulde Euch einen Gefallen. Wählt ihn weise." }, { "Danke. Niemand muss davon wissen." }, { "Eines Tages werdet Ihr wissen, was das wert war." }, { "Auch Schatten kennen Dankbarkeit." },
    { "Ich führe Buch über solche Dinge." }, { "Danke. Ihr habt mehr getan, als Ihr ahnt." }, { "Das Schicksal hat es gesehen." }, { "Ein Name mehr auf der kurzen Liste." }, { "Ihr überrascht mich. Das geschieht selten." },
    { "Ihr habt etwas gut bei mir. Aber kein Wort darüber." }, { "Danke. Fragt nicht, weshalb es mir so viel bedeutet." }, { "Mein Dank, unter uns." }, { "Ich werde da sein, wenn Ihr nicht damit rechnet.", nil, "pnj" },
    { "Danke. Und schweigt darüber, wie ich schweigen werde.", "aubergiste", nil, nil, w = 4 }, { "Gute Arbeit, und keine Fragen. Danke.", "forgeron", nil, nil, w = 4 }, { "Danke. Ich war niemals hier.", "marchand", nil, nil, w = 4 },
    { "Danke, dass Ihr in die richtige Richtung schaut.", "garde", nil, nil, w = 4 }, { "Danke. Die Tiere wissen, wem sie trauen.", "ecurie", nil, nil, w = 4 }, { "Danke. Ein Schleier weniger.", "maitre", nil, nil, w = 4 },
    { "Danke für Eure Verschwiegenheit.", "banquier", nil, nil, w = 4 }, { "Danke. Am Wasser lernt man schweigen.", "pecheur", w = 4 },
    { "Selbstlos? Wie verdächtig. Danke." }, { "Die Waage neigt sich zu Euren Gunsten." }, { "Danke. Behaltet Euer Geheimnis, ich behalte meines." }, { "Nun sind wir durch einen Faden verbunden." },
    { "Ich verbeuge mich selten. Seht gut hin." },
} },
farewell = {
acts = {
    { "gibt {cible} ein letztes Zeichen und verschwindet", nil, "monte comptoir", "corps main depart letzt", mute = true }, { "zieht die Kapuze hoch und nickt {cible} zu", nil, nil, "main tete" },
    { "nimmt von {cible} mit einem Blick Abschied", nil, nil, "yeux letzt" }, { "hebt zwei Finger in Richtung {cible}", nil, nil, "main" },
    { "zieht sich mit einem letzten Blick auf {cible} in den Schatten zurück", nil, "monte", "corps depart yeux letzt", mute = true }, { "raunt {cible} etwas zum Abschied zu", nil, nil, "voix letzt", mute = true },
    { "deutet vor {cible} eine Verbeugung an", nil, "monte", "corps" }, { "wendet ohne Hast das Reittier und nickt {cible} zum Abschied zu", "monte", nil, "corps depart", mute = true, w = 3 },
},
manners = {
    { "ohne ein Geräusch", nil, nil, "corps voix yeux", mute = true }, { "mit einem letzten rätselhaften Lächeln", nil, nil, "mine letzt" }, { "ohne sich umzuwenden", nil, nil, "yeux", mute = true, after = "depart" }, { "beinahe beiläufig", nil, nil, "mine" },
},
speech = {
    { "Wir sehen uns, ehe Ihr es erwartet." }, { "Hütet Eure Zunge und Euren Rücken." }, { "Ich war nie hier." }, { "Wege trennen sich. Manche nur zum Schein." }, { "Traut nicht jedem freundlichen Gesicht." },
    { "Bis die Zeichen uns rufen." }, { "Geht zuerst. Ich warte." }, { "Schaut Euch nicht um.", nil, "pnj" }, { "Mögen die Schatten Euch decken." }, { "Man wartet auf mich. Man weiß es nur noch nicht." },
    { "Vergesst, was ich sagte. Oder auch nicht." }, { "Die Sterne werden Euch führen.", "nuit" }, { "Der Abend verschluckt mich nun.", "soir" }, { "Verweilt nicht. Die Toten sind neugierig.", "sombre", nil, nil, w = 3 },
    { "Meidet die offene Straße.", "dehors", "pnj" }, { "Gebt acht, wer nach mir zur Tür hereinkommt.", "aubergiste", nil, nil, w = 4 }, { "Haltet die Augen offen. Oder drückt eines zu.", "garde", nil, nil, w = 4 },
    { "Legt mir beiseite, was nicht für jeden ist.", "marchand", nil, nil, w = 4 }, { "Was Ihr mich gelehrt habt, bleibt unter Verschluss.", "maitre", nil, nil, w = 4 }, { "Lasst die Glut nicht sterben. Sie erzählt viel.", "forgeron", nil, nil, w = 4 },
    { "Unser Banner findet Euch überall.", "guilde", nil, nil, w = 2 }, { "Euer Tier hält besser Wache als jeder Zauber.", "chasseur", nil, nil, w = 2 },
    { "Lebt wohl. Vorerst." }, { "Das Schicksal weiß, wo es uns findet." }, { "Ein Rat noch: schweigt." }, { "Alles Weitere beim nächsten Mal." },
    { "Sucht mich nicht. Ich finde Euch." },
} },
} }

---------------------------------------------------------------- Jovial (Ihr)

P.jovial = {
acts = {
    { "winkt {cible} mit beiden Armen zu", nil, "comptoir", "main" }, { "grüßt {cible} voller Schwung", nil, nil, "mine schwung" }, { "strahlt beim Anblick von {cible} übers ganze Gesicht", "connu", nil, "mine yeux" },
    { "schwenkt den Hut in Richtung {cible}", nil, "moiorc moitauren", "main" }, { "macht vor {cible} einen übertriebenen Kratzfuß", nil, "monte moiorc moitauren", "corps" }, { "hüpft zu {cible} hinüber", nil, "monte auberge comptoir moitauren moiorc moimort", "corps" },
    { "schlendert auf {cible} zu", nil, "monte", "corps", weak = true }, { "ruft {cible} fröhlich herbei", nil, nil, "voix laune", weak = true }, { "klatscht beim Anblick von {cible} in die Hände", nil, nil, "main yeux" },
    { "empfängt {cible} mit weit offenen Armen", "connu", "monte", "main" }, { "drückt {cible} fest an sich", "ami", "monte trophaut", "main contact", w = 2 }, 
    { "zwinkert {cible} zu", nil, nil, "yeux" }, { "schenkt {cible} ein strahlendes Lächeln", nil, nil, "mine" }, { "gesellt sich leichten Schrittes zu {cible}", nil, "monte comptoir", "corps", weak = true },
    { "reckt zu Ehren von {cible} den Krug in die Höhe", "auberge", "pnj", "main chope", w = 2 }, { "rutscht für {cible} auf der Bank beiseite", "auberge", "pnj monte", "corps chope", w = 2 },
    { "lässt das Reittier um {cible} herumtänzeln", "monte dehors", "pnj", "corps", w = 3 }, { "schnappt sich die Hand von {cible} und schüttelt sie", "present", "monte", "main contact" }, { "hält {cible} begeistert die Hand hin", "present", "monte", "main mine" },
    { "trommelt vor {cible} auf den Tresen", "comptoir", "monte", "main", w = 2 }, { "nimmt vor {cible} scherzhaft Haltung an", "garde", "monte", "corps", w = 3 },
},
manners = {
    { "mit breitem Lachen", nil, nil, "mine voix" }, { "gut gelaunt", nil, nil, "mine laune" }, { "ein Liedchen summend", nil, "moiorc moimort", "voix", mute = true }, { "keinen Augenblick stillstehend", nil, "monte auberge moitauren moimort", "corps mine yeux" },
    { "beinahe stolpernd", nil, "monte auberge", "corps" }, { "und trällert", nil, "moitauren moimort moiorc", "voix", voiced = true }, { "und ruft", nil, "moitauren moimort", "voix", voiced = true, loud = true }, { "und verkündet vergnügt", nil, "moimort", "voix", voiced = true },
    { "sich wie eine Katze streckend", "matin", "monte moimort moinain moitauren", "main corps schwung", w = 2 }, { "und flüstert viel zu laut", "nuit auberge", nil, "voix", w = 2, voiced = true },
    { "in die klammen Finger hauchend", "froid", "moimort", "main froid voix", w = 2, mute = true }, { "sich mit der Hand Luft zufächelnd", "chaud", "moimort", "main chaud", w = 2 }, { "ein wenig Bier verschüttend", "auberge", nil, "chope main", w = 2 },
    { "sich mit beiden Ellbogen Platz schaffend", "ville", "monte comptoir", "corps main" }, { "die Hände voller Ruß", "forge", nil, "main metier", w = 2 }, { "die Spitzhacke noch im Arm", "mine dehors", nil, "metier main" },
    { "mit der Angelrute fuchtelnd", "peche dehors", nil, "metier main", w = 2 }, { "hoch vom Sattel herab", "monte", nil, "corps", w = 2 },
},
speech = {
    { "{salutation}!", nil, "present" }, { "{salutation}! Was führt Euch her?", nil, "pnj" }, { "Was für eine nette Begegnung!", "inconnu" }, { "Ihr seht mir aber sympathisch aus!", "inconnu" }, { "Endlich ein neues Gesicht!", "inconnu" },
    { "Ja, wen haben wir denn da!", "connu" }, { "Ihr kommt wie gerufen, mir war langweilig!", "connu" }, { "Na, was gibt es Neues?", "connu" }, { "Ach, Ihr habt mir gefehlt!", "ami", nil, nil, w = 2 }, { "Da seid Ihr ja endlich! Erzählt mir alles!", "ami", nil, nil, w = 2 },
    { "Schon wach? Und ich dachte, ich wäre als [Einziger|Einzige] auf den Beinen!", "matin", "pnj" }, { "Die besten Geschichten beginnen nachts!", "nuit" }, { "Gibt es nicht bald Abendbrot?", "soir", "auberge" },
    { "Ein Wetter zum Liegenbleiben!", "froid", nil, "froid", w = 2 }, { "Auf den Steinen könnte man Eier braten!", "chaud jour", nil, "chaud", w = 2 }, { "Reizendes Fleckchen. Ein bisschen tot vielleicht?", "sombre", nil, nil, w = 3 },
    { "Die erste Runde geht auf mich!", "auberge", "pnj", "chope", w = 2 }, { "Herrlicher Tag für einen Spaziergang!", "dehors jour", "pnj sombre" }, { "In dieser Stadt kann man sich ja verlaufen!", "ville" },
    { "Zwergenbesuch! Der Abend ist gerettet!", "nain soir", "moinain pnj", nil, w = 3 }, { "Unter Bärtigen versteht man sich!", "nain homme barbe", nil, nil, w = 3 }, { "Sagt mir, dass gleich nichts explodiert!", "gnome", nil, nil, w = 3 },
    { "Ihr werdet auch nie älter, was?", "elfe", "moielfe pnj", nil, w = 2 }, { "Ach, die Menschen! Immer in Eile!", "humain", "moihumain pnj", nil, w = 2 }, { "Na los, ein Lächeln! Nur ein kleines!", "orc", "pnj", nil, w = 2 },
    { "Ich liebe Eure Haarpracht!", "troll", "pnj", nil, w = 2 }, { "Neben Euch steht man immer im Schatten!", "tauren", "moitauren pnj", nil, w = 2 }, { "Ihr seht blendend aus! Doch, doch, ganz ehrlich!", "mort", "pnj", nil, w = 2 }, { "Na, wie ist das Wetter da oben?", "eolide", "moieolide pnj", nil, w = 2 },
    { "Was für Schultern! Erinnert mich, hinter Euch zu bleiben!", "guerrier", "petit", nil, w = 2 },
    { "Ein kleines Zauberkunststück für unterwegs?", "mage", nil, nil, w = 3 }, { "Ihr habt nicht zufällig meinen Beutel gesehen?", "voleur", nil, nil, w = 3 }, { "Darf ich Euer Tier mal streicheln?", "chasseur", nil, nil, w = 3 },
    { "Schmollt Euer Dämon, oder guckt der immer so?", "demoniste", nil, nil, w = 3 }, { "Bär, Katze... man weiß nie, mit wem man redet!", "druide", nil, nil, w = 3 }, { "Mit Euch in der Nähe bin ich ganz beruhigt!", "soigneur", "druide", nil, w = 2 },
    { "Was für eine Rüstung! Man sieht Euch meilenweit!", "maille", "pnj" }, { "Erste große Reise? Ihr werdet sie lieben!", "jeune", "pnj", nil, w = 2 }, { "Ihr habt sicher Geschichten zu erzählen!", "aguerri", "pnj", nil, w = 2 },
    { "Es leben unsere Farben!", "guilde", nil, nil, w = 2 }, { "Kommt vorbei, ich mache Euch einen guten Preis aufs Eisen!", "forge maille", "pnj", "metier" },
    { "Das duftet ja bis auf die Straße!", "aubergiste", nil, nil, w = 4 }, { "Euer bestes Bier, und das schlechteste gleich dazu!", "aubergiste", nil, "chope", w = 3 }, { "Das süße Lied des Hammers!", "forgeron", nil, nil, w = 4 },
    { "Führt mich in Versuchung, ich bin gut gelaunt!", "marchand", nil, nil, w = 4 }, { "Rührt Euch, Soldat!", "garde homme", nil, nil, w = 4 }, { "Alles ruhig? Umso besser!", "garde", nil, nil, w = 3 }, { "Prachtkerle sind das, Eure Tiere!", "ecurie", nil, nil, w = 4 },
    { "Euer schlimmster Lehrling ist zurück!", "maitre", nil, nil, w = 4 }, { "Na, beißen sie gut?", "pecheur", nil, nil, w = 4 }, { "Ich will sehen, ob meine Münzen Junge bekommen haben!", "banquier", nil, nil, w = 4 },
    { "Ein schöner Tag zum Plaudern, nicht wahr?", "pnj jour" }, { "Dank Euch fängt mein Tag gleich besser an!", "pnj bienvu matin", nil, nil, w = 2 }, { "Immer treu auf dem Posten!", "pnj" },
    { "Ich bin {moi}! Und Ihr?", "present" }, { "{moi}! Freut mich riesig!", "present" }, { "{moi}! Habt Ihr Hunger? Ich immer!", "present auberge", "moimort", w = 2 }, { "Nennt mich {moi}, das tun alle!", "present" },
    { "{moi}! Merkt Euch den Namen, man wird Lieder darüber singen!", "present" }, { "{moi}. Keine Sorge, ich beiße nicht!", "present" }, { "{moi}! Ihr trinkt doch etwas mit?", "present auberge", nil, "chope", w = 2 },
    { "{moi}, [Schmied|Schmiedin] und Frohnatur!", "present forge", nil, "metier", w = 2 },
    { "Ah, Ihr kommt genau richtig!", nil, "pnj" }, { "Wie schön, Leute zu sehen!", nil, "pnj" }, { "Ist dieses Lächeln etwa ansteckend?", nil, "pnj" }, { "Ratet mal, wer gute Laune hat!", nil, "pnj" },
    { "Nur näher, ich beiße bloß in Brot!", nil, "pnj" }, { "Kennt Ihr schon das Neueste? Ich auch nicht!", nil, "pnj" }, { "Ihr wolltet gerade grüßen, wetten?", nil, "pnj" }, { "Sieh an, mein Glücksstern höchstpersönlich!", nil, "pnj" },
    { "Na, was macht das große Abenteuer?", "connu" }, { "Euch hätte ich unter Tausenden erkannt!", "connu" }, { "Ich brauche Euer Können und ein bisschen Nachsicht!", "pnj" }, { "Habt Ihr fünf Minuten? Sagen wir zehn!", "pnj" },
    { "Hier findet man also die netten Leute?", "pnj" }, { "Da bin ich wieder, es gibt kein Entrinnen!", "pnj bienvu" }, { "Nicht bewegen, so seid Ihr perfekt!", "pnj" }, { "{moi}! Ab jetzt kennen wir uns!", "present" },
    { "{moi}! Leicht zu merken, schwer zu vergessen!", "present" }, { "Man nennt mich {moi}, vor allem zur Essenszeit!", "present" }, { "{moi}, zu Euren Diensten und zu Eurer Unterhaltung!", "present" }, { "Sehr erfreut! Ich bin {moi}!", "present" },
},
gestures = {
friend = {
acts = {
    { "fällt {cible} um den Hals", nil, "monte trophaut", "main contact" }, { "läuft {cible} mit offenen Armen entgegen", nil, "monte", "corps main" },
    { "winkt {cible} schon von weitem wild zu", nil, nil, "main" }, { "macht beim Anblick von {cible} einen Freudensprung", nil, "monte moitauren moiorc moimort", "corps yeux" },
    { "schüttelt {cible} ausgiebig die Hand", nil, "monte", "main contact" }, { "jubelt beim Anblick von {cible}", nil, nil, "voix yeux" },
    { "strahlt {cible} an", nil, nil, "mine" }, { "klopft für {cible} neben sich auf die Bank", "auberge", "monte", "main", w = 2 },
    { "lässt beim Anblick von {cible} das Reittier tänzeln", "monte", nil, "corps", weak = true, w = 2 },
},
manners = {
    { "mit breitem Lachen", nil, nil, "mine voix" }, { "vor Freude ganz aus dem Häuschen", nil, "moimort", "mine" }, { "mit viel Schwung", nil, nil, "corps", after = "contact" }, { "mit leuchtenden Augen", nil, nil, "yeux" },
},
speech = {
    { "Das gibt's doch nicht, Ihr!" }, { "Endlich! Jetzt wird's wieder lustig!" }, { "Ich dachte schon, ein Murloc hätte Euch verschleppt!" }, { "Ihr seht gut aus! Fast so gut wie ich!" }, { "Kommt her, lasst Euch ansehen!" },
    { "Ich hab Euch eine Geschichte aufgehoben!" }, { "Ohne Euch lacht keiner über meine Witze!" }, { "Wo habt Ihr gesteckt, Ihr Herumtreiber?", "homme" }, { "Wo habt Ihr gesteckt, Ihr Herumtreiberin?", "femme" },
    { "Heute ist mein Glückstag!", nil, "nuit" }, { "Ihr schuldet mir noch ein Getränk. Oder ich Euch?" }, { "Alles noch dran? Wunderbar!", nil, "mort" }, { "Mir ist, als wärt Ihr erst gestern gegangen!" },
    { "Setzt Euch und lasst nichts aus!", "auberge", "monte", nil, w = 2 }, { "Gewachsen seid Ihr aber nicht!", "petit", "moipetit", nil, w = 2 }, { "Noch immer alle Augenbrauen? Respekt!", "mage", nil, nil, w = 2 },
    { "Und Euer Vierbeiner ist auch dabei!", "chasseur", nil, nil, w = 2 }, { "Diesmal halte ich meinen Beutel fest!", "voleur", nil, nil, w = 2 },
    { "Was für ein schöner Anblick!" }, { "Ich hab Euch vermisst, aber sagt's nicht weiter!" }, { "Jetzt wird gefeiert!" }, { "Die alte Truppe ist wieder beisammen!" },
    { "Ihr habt nichts verpasst, außer mir!" }, { "Na, wie viele Abenteuer ohne mich?" }, { "Da lacht das Herz!", nil, "moimort" },
} },
toast = {
acts = {
    { "stößt schwungvoll mit {cible} an", nil, nil, "main chope laut clink" }, { "hält {cible} den randvollen Krug hin", nil, nil, "main chope" },
    { "schiebt {cible} einen randvollen Krug hin", "auberge", "monte", "main chope" }, { "steigt auf die Bank und prostet {cible} zu", "auberge", "monte moitauren moimort", "main chope corps laut", w = 2 },
    { "lässt {cible} hochleben", nil, nil, "main chope voix laut" }, { "reicht {cible} die Feldflasche mit einer Verbeugung", nil, "auberge monte", "main chope corps" },
    { "prostet {cible} zu", nil, nil, "main chope" }, { "schenkt {cible} großzügig nach", nil, "monte", "main chope" },
},
manners = {
    { "dass der Schaum nur so fliegt", nil, nil, "corps", after = "clink" }, { "mit breitem Lachen", nil, nil, "mine voix" }, { "mit großer Geste", nil, nil, "mine" }, { "mit einem Zwinkern", nil, nil, "yeux" },
},
speech = {
    { "Prost!" }, { "Auf uns, sonst tut's ja keiner!" }, { "Hoch damit!" }, { "Auf alle, die noch stehen können!" }, { "Wer zuletzt trinkt, zahlt!" },
    { "Auf meine Gesundheit! Und auf Eure, na gut!" }, { "Ein Schluck für den Durst, der Rest aus Höflichkeit!" }, { "Auf das Leben und alles, was schäumt!" }, { "Trinkt, solange es kalt ist!", nil, "froid" },
    { "Auf den Wirt, lang soll er einschenken!", "auberge" }, { "Das wärmt bis in die Zehen!", "froid", "moimort moitauren", "froid", w = 2 }, { "Endlich etwas Nasses bei der Hitze!", "chaud", nil, "chaud", w = 2 },
    { "Nur noch einen. Das sage ich seit Stunden!", "nuit auberge" }, { "Auf die zwergische Braukunst!", "nain", "moinain", nil, w = 2 }, { "Ein Fingerhut für Euch, ein Fass für mich!", "gnome", "moipetit", nil, w = 2 },
    { "Nicht wieder in Wasser verwandeln!", "mage", nil, nil, w = 2 }, { "Auf unsere Farben, mögen sie nie abfärben!", "guilde", nil, nil, w = 2 }, { "Auf die Freundschaft und auf volle Fässer!" },
    { "Auf alle Abwesenden, mehr bleibt für uns!" }, { "Runter damit, bevor es verdunstet!" }, { "Auf einen Morgen ohne Kopfweh. Man darf ja träumen!" }, { "Auf Euer Wohl und auf meine leere Börse!" },
    { "Ein Hoch auf den, der das erfunden hat!" }, { "Ohne Schaum ist alles nichts!" }, { "Auf die Liebe! Oder auf den Eintopf!" }, { "Heute wird nicht gegeizt!", nil, "nuit" }, { "Auf morgen, wenn wir alles doppelt sehen!" },
} },
battle = {
acts = {
    { "zwinkert {cible} unternehmungslustig zu", nil, nil, "yeux" }, { "klopft {cible} aufmunternd auf die Schulter", nil, "monte trophaut", "main contact" },
    { "wiegt die Waffe in der Hand und grinst {cible} an", nil, nil, "main mine" }, { "hopst neben {cible} auf der Stelle", nil, "monte moitauren moiorc moimort", "corps", weak = true },
    { "zeigt {cible} den erhobenen Daumen", nil, nil, "main" }, { "stupst {cible} an", nil, "monte trophaut", "corps contact", weak = true },
    { "salutiert {cible} schneidig", nil, nil, "main" }, { "grinst {cible} frech an", nil, nil, "mine" },
},
manners = {
    { "mit breitem Grinsen", nil, nil, "mine" }, { "mit übertrieben tapferer Miene", nil, "moiorc", "mine" }, { "ein Schlachtlied summend", nil, nil, "voix mine", mute = true }, { "während die Knie ein wenig schlottern", nil, "monte moiorc", "corps" },
},
speech = {
    { "Auf ins Getümmel!" }, { "Wer zuerst umfällt, zahlt die Runde!" }, { "Keine Sorge, ich habe schon mal gewonnen!" }, { "Nach Euch! Ich bestehe darauf!" }, { "Lächelt, das verwirrt sie!" },
    { "Die wissen noch gar nicht, was für ein Glück sie haben!" }, { "Ich zähle mit, und ich schummle!" }, { "Bleibt hübsch heil, ich brauche Gesellschaft!" }, { "Auf drei! Oder gleich, wie Ihr wollt!" }, { "Hat jemand einen Plan? Nein? Herrlich!" },
    { "Nachher wird gegessen, also trödelt nicht!" }, { "Das gibt eine prima Geschichte!" }, { "Zaubert etwas Hübsches!", "mage", nil, nil, w = 2 }, { "Flickt mich bitte vor den anderen!", "soigneur", nil, nil, w = 2 },
    { "Ihr haut drauf, ich feuere an!", "guerrier", nil, nil, w = 2 }, { "Euer Tier darf vorgehen, es hat bessere Zähne!", "chasseur", nil, nil, w = 2 }, { "Und im Getümmel bleiben die Finger von meinem Beutel!", "voleur", nil, nil, w = 2 },
    { "Sagt Eurem Dämon, ich gehöre zu Euch!", "demoniste", nil, nil, w = 2 }, { "Schaut gut zu, so ungefähr geht das!", "jeune", nil, nil, w = 2 }, { "Ich verstecke mich hinter Eurem Ruhm!", "aguerri", nil, nil, w = 2 },
    { "Für Ruhm, Ehre und warmes Essen!" }, { "Nicht drängeln, es sind genug für alle!" }, { "Meine Beine wollen heim, ich überstimme sie!" }, { "Jetzt oder nach dem Frühstück!", "matin" }, { "Zeigen wir ihnen, wie man Spaß hat!" },
} },
victory = {
acts = {
    { "reißt vor {cible} jubelnd die Arme hoch", nil, nil, "main laut" }, { "vollführt vor {cible} ein Siegestänzchen", nil, "monte moitauren", "corps laut" },
    { "hält {cible} die Hand zum Abklatschen hin", nil, "monte", "main contact" }, { "lässt sich prustend neben {cible} auf den Boden fallen", "dehors", "monte ville", "corps", weak = true },
    { "lacht {cible} erleichtert zu", nil, nil, "mine voix" }, { "schwenkt den Hut vor {cible}", nil, "moiorc moitauren", "main" },
    { "klopft sich selbst auf die Schulter und zwinkert {cible} zu", nil, nil, "main yeux laut" }, { "grinst {cible} über beide Ohren an", nil, nil, "mine" },
},
manners = {
    { "völlig außer Puste", nil, "moimort", "voix corps" }, { "stolz wie ein Gockel", nil, nil, "mine" }, { "sich den Staub aus den Kleidern klopfend", nil, nil, "main" }, { "mit zitternden Knien", nil, "monte", "corps" },
},
speech = {
    { "Gewonnen! Ich hab's ja immer gesagt!" }, { "Habt Ihr das gesehen? Sagt, dass Ihr es gesehen habt!" }, { "Wir sind großartig, ganz unter uns gesagt!" }, { "Alle Finger noch da? Zählt nach!" }, { "Das war ja leicht. Na ja. Fast." },
    { "Darauf müssen wir anstoßen!" }, { "Wir stehen noch, die anderen nicht. So mag ich das!" }, { "Ich hatte überhaupt keine Angst. Kaum." }, { "In meiner Fassung wird es ein Drache gewesen sein!" }, { "Noch einmal? Nein? Gut!" },
    { "Schöner Zauber! Meine Brauen leben noch!", "mage", nil, nil, w = 2 }, { "Ihr habt mich geflickt wie neu!", "soigneur", nil, nil, w = 2 }, { "Ihr haut zu wie ein Gewitter!", "guerrier", nil, nil, w = 2 },
    { "Ein Leckerchen für das brave Tier!", "chasseur", nil, nil, w = 2 }, { "Ihr wart weg, dann war der Gegner weg. Prima!", "voleur", nil, nil, w = 2 }, { "Für den Anfang gar nicht übel!", "jeune", nil, nil, w = 2 },
    { "Ich habe tatkräftig beim Zusehen geholfen!", "aguerri", nil, nil, w = 2 }, { "Unsere Farben stehen uns gut!", "guilde", nil, nil, w = 2 }, { "Jetzt habe ich Hunger wie ein Wolf!", nil, "moimort" },
    { "Seht uns an, zwei Helden mit Muskelkater!" }, { "Davon erzähle ich noch meinen Enkeln!" }, { "Ich brauche ein Bad und ein Lied!" }, { "Gut gemacht, wir beide, vor allem ich!" },
    { "Lebendig und gut gelaunt, was will man mehr?", nil, "moimort" }, { "Schreibt das auf, sonst glaubt's keiner!" },
} },
thanks = {
acts = {
    { "verbeugt sich schwungvoll vor {cible}", nil, "monte", "corps" }, { "wirft {cible} eine Kusshand zu", "ami", "moiorc moitauren", "main", w = 2 },
    { "dankt {cible} mit beiden erhobenen Daumen", nil, nil, "main" }, { "schüttelt {cible} begeistert die Hand", nil, "monte", "main contact" },
    { "zieht vor {cible} den Hut", nil, nil, "main" }, { "strahlt {cible} dankbar an", nil, nil, "mine" }, { "legt beide Hände aufs Herz und sieht {cible} an", nil, nil, "main yeux" },
    { "nickt {cible} zum Dank vergnügt zu", nil, nil, "tete" },
},
manners = {
    { "mit einem Zwinkern", nil, nil, "yeux" }, { "übers ganze Gesicht strahlend", nil, nil, "mine" }, { "mit gespielter Rührung", nil, nil, "mine" }, 
},
speech = {
    { "Tausend Dank!" }, { "Ihr seid ein Schatz!" }, { "Danke! Dafür dürft Ihr über meinen nächsten Witz lachen!" }, { "Das hat meinen Tag gerettet!" }, { "Ich wusste doch, es gibt noch nette Leute!" },
    { "Danke, danke, und nochmals danke!" }, { "Wie lieb von Euch!" }, { "Ich werde Euren Namen in Liedern preisen. Falsch, aber laut!" }, { "Jetzt schulde ich Euch was. Bitte nichts Teures!" }, { "Ihr macht das einfach so? Großartig!" },
    { "Danke! Die nächste Runde geht auf mich!", nil, "aubergiste" }, { "Danke! Bei Euch schmeckt sogar das Warten!", "aubergiste", nil, nil, w = 4 }, { "Danke! Das hält bestimmt länger als ich!", "forgeron", nil, nil, w = 4 },
    { "Danke! Mein Beutel weint, ich nicht!", "marchand", nil, nil, w = 4 }, { "Danke! Mit Euch auf Posten schläft es sich prima!", "garde", nil, nil, w = 4 }, { "Danke! Und ein Extrakraulen für die Tiere!", "ecurie", nil, nil, w = 4 },
    { "Danke! Ich bin gleich ein bisschen klüger!", "maitre", nil, nil, w = 4 }, { "Danke! Gebt gut auf meine Schätze acht!", "banquier", nil, nil, w = 4 }, { "Danke! Mögen sie alle anbeißen!", "pecheur", nil, nil, w = 4 },
    { "Ich könnte Euch drücken. Ich tu's aber nicht!" }, { "Das merke ich mir, ich führe ein Büchlein!" }, { "Ihr habt ein Herz aus Gold!" }, { "Ohne Euch stünde ich schön dumm da!" },
    { "Ach, das wäre doch nicht nötig gewesen! Aber schön!" }, { "Wunderbar, einfach wunderbar!" }, { "Meine Mutter hätte Euch sofort zum Essen eingeladen!" }, { "Dankeschön, mit Schleife drum!" },
} },
farewell = {
acts = {
    { "winkt {cible} zu und hüpft davon", nil, "monte moitauren comptoir moiorc moimort", "corps main depart", mute = true }, { "schwenkt zum Abschied den Hut vor {cible}", nil, "moiorc moitauren", "main" },
    { "verabschiedet sich von {cible} mit einer großen Verbeugung", nil, "monte", "corps" }, { "zwinkert {cible} zum Abschied zu", nil, nil, "yeux" },
    { "läuft rückwärts davon und winkt {cible} dabei", nil, "monte auberge comptoir", "corps main depart", mute = true }, { "klopft {cible} zum Abschied auf die Schulter", nil, "monte trophaut pnj", "main contact" },
    { "winkt {cible} ausgiebig", nil, nil, "main" }, { "winkt {cible} vom davontrabenden Reittier aus", "monte", nil, "corps main depart", mute = true, w = 3 },
},
manners = {
    { "ein Liedchen pfeifend", nil, "moiorc moimort", "voix", mute = true }, { "mit breitem Lachen", nil, nil, "mine" }, { "mit einem Liedchen auf den Lippen", nil, "moiorc moimort", "voix", mute = true }, { "mit gespielten Tränen", nil, "moimort", "yeux" },
},
speech = {
    { "Bis bald!" }, { "Macht's gut, und macht's lustig!" }, { "Vermisst mich nicht zu sehr!" }, { "Ich geh ja schon, ich geh ja schon!" }, { "Passt auf Euch auf, Ihr seid ein Einzelstück!" },
    { "Beim nächsten Mal habe ich bessere Witze!" }, { "Bleibt fröhlich!" }, { "Tschüss, und keine Dummheiten ohne mich!", nil, "pnj moiorc moitauren" }, { "Wenn's brennt, ruft jemand anderen!" },
    { "Träumt was Schönes!", "nuit" }, { "Ab ins Bett, es war ein langer Tag!", "soir" }, { "Haltet Euch warm!", "froid", nil, "froid", w = 2 }, { "Trinkt genug, ich meine Wasser!", "chaud", nil, "chaud", w = 2 },
    { "Lasst Euch nicht von Gespenstern anquatschen!", "sombre", nil, nil, w = 3 }, { "Stolpert nicht, da liegen Steine!", "dehors", "pnj" }, { "Lasst das Bier nicht schal werden!", "aubergiste", nil, nil, w = 4 },
    { "Ich komme wieder, mein Geld leider nicht!", "marchand", nil, nil, w = 4 }, { "Schlaft nicht auf dem Posten ein!", "garde", nil, nil, w = 4 }, { "Ich übe fleißig. Versprochen. Ungefähr!", "maitre", nil, nil, w = 4 },
    { "Petri Heil und dicke Fische!", "pecheur", nil, nil, w = 4 }, { "Haut kräftig drauf, aufs Eisen natürlich!", "forgeron", nil, nil, w = 4 }, { "Gruß auch an Euren Vierbeiner!", "chasseur", nil, nil, w = 2 },
    { "Auf Wiedersehen, Ihr wunderbarer Mensch!", "humain" }, { "Die Straße ruft, und sie ruft ziemlich laut!" }, { "Ich muss los, mein Magen hat Pläne!", nil, "moimort" }, { "War mir ein Fest!" },
    { "Ihr werdet mich vermissen, gebt es zu!", nil, "pnj" }, { "Grüßt alle, sogar die Langweiler!" }, { "Und weg bin ich!" },
} },
} }

---------------------------------------------------------------- Voices (all tones: neutral, or the rustre flag)

V.Dwarf = { accent = "worn",
manners = {
    { "und grollt mit rollendem R", nil, nil, "voix", voiced = true }, { "und brummt in den Bart", "barbe", "jovial", "voix", voiced = true }, { "und poltert", nil, "noble mysterious", "voix", voiced = true },
},
speech = {
    greet = { { "Bei meinem Barte, Gesellschaft!", "barbe", "pnj mysterious" }, { "Ein Gruß aus den Bergen." }, { "Möge der Stein dir fest unter den Füßen sein.", "rustre" }, { "Möge der Stein Euch fest unter den Füßen sein.", nil, "rustre" },
        { "Macht schon Durst, so ein Tag.", "jour", "noble" }, { "Endlich ein ehrliches Gesicht.", nil, "pnj" }, { "Ho ho, was für eine Freude!", nil, "mysterious" }, { "Ein gutes Zwergenbier, oder wenigstens ein Bier.", "aubergiste" }, { "Hier wird gutes Eisen geschlagen.", "forgeron" } },
    present = { { "{moi}, aus Khaz Modan, und stolz darauf." }, { "{moi}, vom Volk der Berge." }, { "{moi}. Harter Schädel, festes Wort." }, { "{moi}. Den Namen merkt man sich besser." }, { "{moi}. Meine Ahnen haben halb Ironforge ausgehoben." } },
    friend = { { "Bei meinem Barte, endlich!", "barbe" }, { "Der Berg war recht leer in letzter Zeit." }, { "Ich hab ein Fass für diesen Tag aufgehoben." }, { "Freundschaft ist wie gutes Eisen. Sie hält." }, { "Das Feuer ist noch warm, und der Platz auch.", nil, "monte" }, { "Echte Gefährten sind seltener als Mithril." } },
    toast = { { "Auf Khaz Modan!" }, { "Auf die Bärte unserer Väter!" }, { "Möge das Fass keinen Boden haben!" }, { "Austrinken, sonst grollen die Ahnen." }, { "Auf Feuer, Eisen und Bier!" }, { "Den ersten Schluck für den Berg, den Rest für uns." } },
    battle = { { "Für Khaz Modan!" }, { "Stein weicht nicht. Ich auch nicht." }, { "Beim Hammer meiner Väter, vorwärts!" }, { "An diesem Fels beißen die sich die Zähne aus." }, { "Solange ein Zwerg steht, hält die Reihe." }, { "Ironforge, mir nach!", nil, "mysterious" } },
    victory = { { "Khaz Modan steht noch!" }, { "Gute Zwergenarbeit." }, { "Das ist ein ganzes Fass wert." }, { "Mein Schädel war härter als ihrer." }, { "Wir stehen noch. Die nicht." }, { "Das haben die Ahnen bis in ihre Hallen gehört." } },
    thanks = { { "Zwergenwort: Das wird vergolten." }, { "Zwerge vergessen keine Schuld." }, { "Danke. Das ist in Stein gemeißelt." }, { "Bei meinen Ahnen, danke." }, { "Danke. Der Berg hat ein gutes Gedächtnis." }, { "Danke. Das wiegt schwer wie Thorium." } },
    farewell = { { "Gut marschieren und heil ankommen!", nil, "pnj" }, { "Heißes Eisen und kühles Bier!" }, { "Der Berg ruft." }, { "Die Ahnen mögen die Straße hüten." }, { "Bis zum nächsten Fass!" }, { "In Ironforge gibt's immer ein Feuer und einen Krug.", nil, "ville" } },
} }

V.Gnome = {
manners = {
    { "und sprudelt hervor", nil, "noble mysterious", "voix", voiced = true }, { "und erklärt in belehrendem Ton", nil, nil, "voix", voiced = true }, { "und zählt dabei an den Fingern ab", nil, "noble mysterious", "voix main", voiced = true }, { "und sagt mit heller Stimme", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "Bei allen Schrauben, was für ein Zufall!", nil, "pnj mysterious" }, { "Faszinierend, wen man hier so trifft." }, { "Begegnung planmäßig, auf die Minute.", nil, "pnj" }, { "Hallo! Ja, hier unten!", "grand", "noble mysterious" },
        { "Heute ist noch nichts explodiert. Verdächtig.", nil, "matin nuit" }, { "Eine Variable, die ich nicht vorgesehen hatte.", nil, "pnj" }, { "Ich bräuchte drei Sprungfedern und eine Idee.", "marchand" }, { "Diese Esse könnte einen Kolben mehr vertragen.", "forgeron" } },
    present = { { "{moi}, aus Gnomeregan. Lange Geschichte." }, { "{moi}. Kleiner Wuchs, große Ideen." }, { "{moi}. Für den vollen Namen reicht die Zeit nicht." }, { "{moi}. Heute noch nichts in die Luft gejagt." }, { "{moi}. Ich habe einen Plan und einen Ersatzplan." } },
    friend = { { "Meine Berechnungen haben gestimmt!" }, { "Drei Dinge habe ich seither verbessert. Zwei sind verbrannt." }, { "Wiedersehen beim ersten Versuch geglückt!" }, { "Das kommt in mein Notizbuch, Seite für gute Nachrichten." }, { "Die neue Erfindung muss vorgeführt werden!" }, { "Da fehlte ein Teil im Getriebe. Jetzt ist es da." } },
    toast = { { "Auf Gnomeregan, das wir zurückholen!" }, { "Auf den Fortschritt und auf Löscheimer!" }, { "Genau abgemessen, auf den Vierteltropfen." }, { "Auf fest angezogene Schrauben!" }, { "Auf die Wissenschaft und alle, die sie überleben!" }, { "Wenn es blubbert, ist das normal. Glaube ich." } },
    battle = { { "Nach meinen Berechnungen haben wir eine Chance. Eine kleine." }, { "Für Gnomeregan!" }, { "Alles unter Kontrolle. Fast alles." }, { "Vorsicht, gleich fliegen Funken." }, { "Phase eins: draufhauen. Phase zwei: improvisieren." }, { "Kleines Ziel, großer Vorteil." } },
    victory = { { "Ergebnis wie vorhergesagt!" }, { "Notiz: nächstes Mal fester zuschlagen." }, { "Genau wie auf meinen Plänen. Beinahe." }, { "Nichts kaputt? Nichts Wichtiges?" }, { "Der Plan hat funktioniert. Muss noch herausfinden, warum." }, { "Weniger Knall als erwartet. Schade." } },
    thanks = { { "Danke. Das ist notiert." }, { "Tausend Dank. Tausendzwei, um genau zu sein." }, { "Das verdient eine Erfindung. Danke!" }, { "Danke. So viel Güte war nicht eingerechnet." }, { "Danke. Das hebt alle meine Durchschnittswerte." }, { "Danke. Das Zahnrad, das meinem Tag noch fehlte." } },
    farewell = { { "Ich muss los, da steht noch was auf dem Feuer!" }, { "Meine Uhr sagt, es ist Zeit." }, { "Bis zum nächsten Mal, sofern nichts explodiert." }, { "Bis heute Abend warten noch drei Erfindungen auf mich.", "matin" }, { "Bis dann! Und wenn was tickt: rennen!" }, { "Eine Idee wartet, und Ideen warten nicht gern." } },
} }

V.NightElf = { accent = "unworn",
manners = {
    { "und spricht mit melodischer Stimme", nil, "rustre", "voix", voiced = true }, { "und sagt gemessen wie in einem alten Lied", nil, "rustre jovial", "voix", voiced = true }, { "und sagt ruhig", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "Ishnu-alah." }, { "Elune-Adore." }, { "Elune-Adore. Die Sterne sind klar.", "nuit dehors", "sombre", nil, w = 2 }, { "Der Wald grüßt jeden, der leise geht.", "foret" }, { "Möge Elune mit dir sein.", "rustre" }, { "Möge Elune mit Euch sein.", nil, "rustre" },
        { "Friede sei an diesem Ort." }, { "Nichts eilt unter den Bäumen.", "foret" }, { "Mondbrunnenwasser, falls das Haus welches hat.", "aubergiste" } },
    present = { { "Ishnu-alah. Ich bin {moi}." }, { "{moi}, ein Kind der Sterne." }, { "{moi}. Dieser Name ist älter als manches Königreich." }, { "Elune-Adore. Man nennt mich {moi}." }, { "{moi}, aus Teldrassil." } },
    friend = { { "Unter Freunden zählen die Jahre nicht." }, { "Der Mond hatte diese Rückkehr angekündigt." }, { "Ishnu-alah. Der Wald war sehr still." }, { "Elune sei gepriesen." }, { "Die alten Wurzeln halten noch." }, { "Eine Jahreszeit ohne Freunde währt tausend Jahre." } },
    toast = { { "Auf Elune und ihr Licht." }, { "Auf den Wald, der uns überdauern wird." }, { "Auf jene, die unter den Wurzeln schlafen.", nil, "jovial", "laut" }, { "Auf den Mond und alle, die unter ihm wachen." }, { "Auf zehntausend Jahre und den nächsten Schluck." }, { "Auf Teldrassil und seine hohen Zweige." } },
    battle = { { "Elune lenke unsere Hiebe." }, { "Für Elune!" }, { "Auch der Wald weiß sich zu wehren." }, { "Die Nacht kämpft auf unserer Seite.", "nuit" }, { "Leise Schritte und sichere Hiebe." }, { "Sie haben den Wald geweckt. Ihr Pech.", "foret" }, { "Ich habe Kriege erlebt, die länger währten als ihr Leben." } },
    victory = { { "Das Gleichgewicht ist wiederhergestellt." }, { "Möge Elune ihnen Ruhe schenken.", nil, "jovial", "laut" }, { "Elune hat über uns gewacht." }, { "Ich habe ruhigere Jahrhunderte erlebt." }, { "Zehntausend Jahre, und ich mag es noch immer nicht." }, { "Ein Blatt ist gefallen. Der Baum steht." } },
    thanks = { { "Möge Elune es dir vergelten.", "rustre" }, { "Möge Elune es Euch vergelten.", nil, "rustre" }, { "Der Mond wird sich daran erinnern. Danke." }, { "Danke. Eine solche Tat altert nicht." }, { "Danke. In tausend Jahren weiß ich es noch." }, { "Elune sei Zeuge meiner Dankbarkeit." }, { "Danke. Die alten Bäume haben es gehört." } },
    farewell = { { "Ande'thoras-ethil." }, { "Elune-Adore." }, { "Mögen die Sterne den Weg erhellen.", nil, "pnj" }, { "Ande'thoras-ethil. Der Mond führt uns wieder zusammen." }, { "Der Mond kennt den Weg." }, { "Ein, zwei Jahrhunderte, dann sprechen wir weiter." }, { "Elune-Adore. Die Wälder warten." } },
} }

V.Human = {
manners = {
    { "und sagt geradeheraus", nil, "mysterious", "voix", voiced = true }, { "und sagt freundlich", nil, "mysterious rustre", "voix", voiced = true }, { "und meint nüchtern", nil, "noble", "voix", voiced = true },
},
speech = {
    greet = { { "Möge das Licht dich behüten.", "rustre" }, { "Möge das Licht Euch behüten.", nil, "rustre" }, { "Beim Licht, ein freundliches Gesicht!", nil, "mysterious" }, { "Harte Zeiten, aber gute Leute.", nil, "mysterious" }, { "Wieder ein Tag geschafft.", "soir" },
        { "Ein Gruß aus Sturmwind.", nil, "ville" }, { "Ein Gruß kostet nichts, hieß es bei uns daheim." }, { "Die Wache steht, das Reich kann schlafen.", "garde" }, { "Beim Licht, die Straßen sind sehr belebt.", "dehors", "noble" } },
    present = { { "{moi}, aus Sturmwind." }, { "{moi}. Ein schlichter Name für ein weniger schlichtes Leben." }, { "{moi}, aus dem Wald von Elwynn." }, { "{moi}. Schon mein Vater trug diesen Namen." }, { "{moi}. Weder adlig noch ein Held, aber noch auf den Beinen." } },
    friend = { { "Beim Licht, welche Freude!", nil, "mysterious" }, { "Man wird älter, aber man hält durch." }, { "Das Licht fügt es gut." }, { "Geteiltes Brot schmeckt besser." }, { "Gute Freunde sind mehr wert als eine Burg." }, { "Meine Tür knarrt, aber sie steht offen." } },
    toast = { { "Auf Sturmwind!" }, { "Auf den König und auf alle, die das Bier bezahlen!", nil, "noble mysterious" }, { "Auf die Ernte und auf friedliche Tage." }, { "Auf die, die in Westfall ausharren!" }, { "Auf die Unsrigen, die zu früh gingen.", nil, "jovial", "laut" }, { "Auf die Allianz!" }, { "Auf den Sold, wann immer er kommt!", nil, "noble mysterious" } },
    battle = { { "Für die Allianz!" }, { "Für Sturmwind!" }, { "Das Licht sei mit uns." }, { "Schilde hoch und kühlen Kopf." }, { "Daheim wartet man. Machen wir schnell." }, { "Menschen fallen oft, aber sie stehen wieder auf." } },
    victory = { { "Die Allianz kann ruhig schlafen." }, { "Das Licht war mit uns." }, { "Das erzählt man sich noch am Feuer." }, { "Sturmwind steht." }, { "Beim Licht, es ist vorbei." }, { "Durchzählen, und dann ab ins Warme." } },
    thanks = { { "Das Licht vergelte es." }, { "Danke. Gutes geht nie verloren, sagte meine Mutter." }, { "Beim Licht, danke!" }, { "Danke. Eine helfende Hand ist zehn Schwerter wert." }, { "Danke. Von solchen Leuten bräuchte es mehr." }, { "Danke. Das erinnert mich an daheim." } },
    farewell = { { "Das Licht leuchte auf allen Wegen." }, { "Sturmwind ist nie weit.", nil, "ville" }, { "Vorsicht auf den Straßen.", nil, "pnj" }, { "Das Licht wache über uns alle." }, { "Der Weg ist weit, und es wird früh dunkel.", "soir" }, { "Hohes Korn und kurze Winter!" }, { "Daheim wartet man auf mich." } },
} }

V.Orc = {
manners = {
    { "und grollt tief", nil, nil, "voix", voiced = true }, { "und knurrt kehlig", nil, "noble", "voix", voiced = true }, { "und sagt ohne Umschweife", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "Throm-ka." }, { "Lok'tar." }, { "Die Ahnen sehen uns zu." }, { "Wenige Worte, aber wahre." }, { "Erst die Stärke, dann die Höflichkeit.", nil, "noble" }, { "Mögen die Geister mit uns sein." },
        { "Fleisch, und nicht zu durch.", "aubergiste", "noble" }, { "Eine gute Klinge braucht kein Gold.", "forgeron" }, { "Sprich. Und fass dich kurz.", "rustre", "connu" } },
    present = { { "Throm-ka. Ich bin {moi}." }, { "{moi}. Meine Taten sprechen für mich." }, { "{moi}. Mein Klan ist die Horde." }, { "Lok'tar. {moi}." }, { "{moi}, aus Durotar." }, { "{moi}. Ich beuge mich nicht und ich weiche nicht." } },
    friend = { { "Throm-ka! Gut, dieses Gesicht zu sehen." }, { "Nun ist der Klan wieder stärker." }, { "Die Ahnen haben über unsere Wege gewacht." }, { "Lok'tar! Das Lagerfeuer wartet.", nil, "monte" }, { "Ein Freund aus dem Krieg wiegt zehn Vettern auf." }, { "Gut. Mir fehlte ein starker Arm." } },
    toast = { { "Lok'tar!" }, { "Auf die Horde!" }, { "Auf die Ahnen, die uns trinken sehen." }, { "Auf vergossenes Blut und bewahrte Ehre." }, { "Auf Orgrimmar!" }, { "Auf unsere Narben." }, { "Man trinkt, wie man kämpft: bis zum Letzten." } },
    battle = { { "Lok'tar ogar!" }, { "Für die Horde!" }, { "Sieg oder Tod." }, { "Sollen sie kommen." }, { "Heute ist ein guter Tag zum Kämpfen.", nil, "nuit" }, { "Keine Gnade. Kein Zurück." }, { "Für Orgrimmar!" } },
    victory = { { "Lok'tar!" }, { "Die Ehre ist gewahrt." }, { "Eine gute Schlacht. Die Ahnen sind zufrieden." }, { "Kraft und Ehre." }, { "Sie haben gut gekämpft. Wir besser." }, { "Ein Feind weniger, eine Geschichte mehr." } },
    thanks = { { "Danke. Bei meiner Ehre, das bleibt unvergessen." }, { "Der Klan vergisst nicht. Danke." }, { "Danke. Eine Ehrenschuld." }, { "Danke. Ein Orc sagt das nicht zweimal." }, { "Die Ahnen haben es gesehen. Danke." }, { "Danke. Im nächsten Kampf stehen wir Seite an Seite.", nil, "pnj" } },
    farewell = { { "Aka'Magosh." }, { "Mögen die Ahnen wachen." }, { "Kraft und Ehre." }, { "Einen trägen Feind und eine schnelle Klinge!" }, { "Der Weg gehört uns." }, { "Die Horde ruft." }, { "Genug geredet. Lok'tar." } },
} }

V.Troll = { accent = "isles",
manners = {
    { "und sagt gedehnt", nil, nil, "voix", voiced = true }, { "und kichert leise vor sich hin", nil, "noble", "voix", voiced = true }, { "und raunt in singendem Tonfall", nil, "rustre", "voix", voiced = true },
},
speech = {
    greet = { { "Taz'dingo!", nil, "mysterious" }, { "Die Loa haben ein Auge auf uns." }, { "Die Geister sind heute gut drauf.", nil, "nuit mysterious noble" }, { "Immer mit der Ruhe, Mann.", "homme", "noble" }, { "He, Mann, alles klar?", "homme", "noble pnj" },
        { "Ein Wetter, um mit den Geistern zu plaudern.", "dehors" }, { "Was Scharfes, und viel davon.", "aubergiste", "noble" }, { "Die Trommeln sagen Gutes über diesen Ort.", nil, "sombre" }, { "Was gibt es Neues bei den Geistern?" } },
    present = { { "{moi}. Die Darkspear, das ist meine Familie." }, { "Ich bin {moi}. Die Loa kennen mich gut." }, { "{moi}, vom Stamm der Darkspear." }, { "{moi}. Meine Großmutter hat den Namen aus den Knochen gelesen." }, { "Ich bin {moi}, Mann.", "homme", "noble" }, { "{moi}. Die Geister nennen mich anders.", nil, "jovial" } },
    friend = { { "Die Loa haben es mir gesagt." }, { "Die Knochen haben es gesagt. Die Knochen haben immer recht." }, { "Tut gut, dich zu sehen.", "rustre" }, { "Tut gut, Euch zu sehen.", nil, "rustre" }, { "Heute Abend singen die Trommeln.", "soir" }, { "Das ist ein gutes Omen." }, { "Jetzt sind wir vom selben Stamm." } },
    toast = { { "Auf die Loa!" }, { "Ein Tropfen für die Geister, der Rest für uns." }, { "Das ist gutes Voodoo." }, { "Auf die Darkspear!" }, { "Ein bisschen Feuer im Hals verjagt böse Geister." }, { "Auf die Ahnen, die haben auch Durst." } },
    battle = { { "Taz'dingo!", nil, "mysterious" }, { "Wir zeigen ihnen echtes Voodoo." }, { "Die Loa haben Hunger." }, { "Ganz sachte... und jetzt drauf." }, { "Die Geister sind unterwegs." }, { "Der böse Blick liegt auf ihnen." }, { "Für die Darkspear!" } },
    victory = { { "Das Voodoo ist mit uns." }, { "Die Loa sind zufrieden." }, { "Die Geister sind satt geworden." }, { "Die Darkspear können noch kämpfen." }, { "Das stand in den Knochen." }, { "Locker. Das war ganz locker.", nil, "noble" }, { "Gut gekämpft, Mann.", "homme", "noble" } },
    thanks = { { "Die Loa sollen es hundertfach vergelten. Danke." }, { "Die Geister haben alles gesehen. Danke." }, { "Danke. Das ist gutes Voodoo." }, { "Danke. Gute Taten machen gute Geister." }, { "Danke. Mein Stamm wird es erfahren." }, { "Danke. Das verdient einen guten Talisman." }, { "Danke, Mann.", "homme", "noble" } },
    farewell = { { "Mögen die Loa ein Auge offen halten." }, { "Die Geister wachen. Ich geh schlafen.", "nuit" }, { "Vorsicht vor dem Voodoo von Fremden." }, { "Immer schön locker bleiben." }, { "Der böse Blick soll woanders hinschauen." }, { "Die Trommeln rufen mich." }, { "Die Geister kennen den Weg." } },
} }

V.Tauren = { accent = "calm",
manners = {
    { "und sagt bedächtig", nil, nil, "voix", voiced = true }, { "und spricht mit tiefer Stimme", nil, nil, "voix", voiced = true }, { "und sagt nach langem Schweigen", nil, "jovial", "voix", voiced = true },
},
speech = {
    greet = { { "Die Erdenmutter behüte dich.", "rustre" }, { "Die Erdenmutter behüte Euch.", nil, "rustre" }, { "Die Erdenmutter lächelt über diese Begegnung." }, { "Der Wind riecht gut heute.", "dehors", "sombre nuit" }, { "Nehmen wir uns Zeit. Das Gras wächst nicht schneller." },
        { "An'she scheint für alle.", "jour dehors" }, { "Mu'sha wacht über uns.", "nuit dehors" }, { "Friede sei mit uns." }, { "Die Alten sagen, jede Begegnung sei ein Geschenk." }, { "Ein Kräutersud und ein stabiler Stuhl.", "aubergiste" } },
    present = { { "{moi}. Ich bin unter dem Himmel von Mulgore aufgewachsen." }, { "{moi}. Die Ältesten haben diesen Namen gewählt." }, { "{moi}, aus den Ebenen von Mulgore." }, { "Die Erde höre meinen Namen: {moi}." }, { "{moi}. Ich rede wenig, aber ich höre zu." } },
    friend = { { "Die Erdenmutter fügt es gut." }, { "Der Kreis ist wieder geschlossen." }, { "Die Pfade kreuzen sich immer wieder." }, { "Am Feuer ist es wärmer zu mehreren.", nil, "monte" }, { "Viel Gras ist gewachsen, seit wir uns sahen." }, { "Die Erdenmutter hat mich erhört." } },
    toast = { { "Auf die Erdenmutter, die uns nährt." }, { "Auf die Ebenen und alle, die sie durchstreifen." }, { "Trinken wir langsam. So ist es besser." }, { "Auf die Ahnen und ihre Geduld." }, { "Auf den Regen und alle, die auf ihn warten." }, { "Auf Thunder Bluff." }, { "Einen Schluck für die Erde, einen für uns." } },
    battle = { { "Die Erdenmutter möge uns vergeben." }, { "Mein Zorn kommt langsam. Nun ist er da." }, { "Der Boden wird beben." }, { "Geradeaus, wie ein Kodo." }, { "Lieber wäre mir der Friede gewesen." }, { "Die Ahnen mögen meinen Arm lenken." }, { "Die Herde stürmt." } },
    victory = { { "Möge die Erde zurücknehmen, was ihr gehört.", nil, "jovial", "laut" }, { "Ehren wir den Kampf, dann vergessen wir ihn.", nil, "jovial", "laut" }, { "Die Ruhe ist zurück. Lauschen wir ihr." }, { "Dank sei der Erdenmutter." }, { "Mögen ihre Geister Frieden finden.", nil, "jovial", "laut" }, { "Stärke ist nur zum Beschützen da." }, { "Atmen wir. Es ist vorbei." } },
    thanks = { { "Die Erdenmutter vergisst keine Güte. Danke." }, { "Danke. Die Ältesten sollen davon hören." }, { "Güte kehrt wieder wie die Jahreszeiten. Danke." }, { "Danke. Diese Tat hat einen Samen gepflanzt." }, { "Möge die Erdenmutter diese Güte vergelten." }, { "Danke. Das merke ich mir gut." } },
    farewell = { { "Möge die Ebene sanft unter den Hufen sein.", "tauren" }, { "Die Erdenmutter wache über diesen Weg." }, { "Die Pfade kreuzen sich immer wieder." }, { "Leichte Schritte und ein leichtes Herz." }, { "Die Ebene ist weit, doch man findet sich." }, { "Es ist Zeit, dem Pfad zu folgen." }, { "Die Erdenmutter führe uns wieder zusammen." } },
} }

V.Scourge = { accent = "calm",
manners = {
    { "und sagt mit hohler Stimme", nil, nil, "voix", voiced = true }, { "und sagt mit knirschendem Kiefer", nil, "noble", "voix", voiced = true }, { "und krächzt", nil, "noble", "voix", voiced = true }, { "und sagt tonlos", nil, "jovial", "voix", voiced = true },
},
speech = {
    greet = { { "Die Dunkle Fürstin sieht alles." }, { "Ich kenne Gräber, in denen mehr los war.", nil, "noble comptoir" }, { "Sieh an, jemand Lebendiges. Wird selten.", "rustre", "mort pnj" }, { "Noch auf den Beinen. Ich auch, wider Erwarten." }, { "Ah. Sehr schön." }, { "Wunderbar. Gesellschaft." },
        { "Ein schöner Tag, um nicht tot zu sein. Für manche.", "jour", "noble" }, { "Ein Zimmer ohne Sonne und ohne Priester.", "aubergiste", "noble" }, { "In Undercity schläft es sich besser. Viel besser.", nil, "ville" }, { "Nichts geht über einen Spaziergang, solange die Beine halten.", "dehors" } },
    present = { { "{moi}. So stand es auf dem Grabstein." }, { "{moi}, von den Verlassenen." }, { "{moi}. Tot, aber gut erzogen." }, { "{moi}. So hieß ich schon zu Lebzeiten." }, { "{moi}. Vieles ging verloren, der Name nicht." } },
    friend = { { "Mein Herz schlüge schneller, wenn es schlüge." }, { "Das wärmt mir die Knochen." }, { "Nichts verrottet langsamer als alte Freundschaft." }, { "Nicht einmal der Tod hat uns getrennt. Ich habe nachgesehen." }, { "Endlich ein Grund, aus der Gruft zu kriechen." }, { "Die Lebenden gehen. Wahre Freunde kommen wieder." } },
    toast = { { "Alles läuft durch, aber der Wille zählt." }, { "Auf die Dunkle Fürstin." }, { "Auf meine Gesundheit, was davon übrig ist." }, { "Auf die Lebenden. Das gibt sich." }, { "Auf die Ewigkeit. Länger als gedacht." }, { "Auf die teuren Verblichenen. Mich eingeschlossen." }, { "Auf die Verlassenen." } },
    battle = { { "Gestorben bin ich schon. Man erholt sich." }, { "Für Sylvanas." }, { "Bald gehören sie zu uns." }, { "Nichts zu verlieren. Nicht einmal das Leben." }, { "Der Tod kennt mich. Er lässt mich durch." }, { "Für die Verlassenen." }, { "Die haben es aber eilig, mir nachzufolgen." } },
    victory = { { "Jetzt sind sie schön still." }, { "Die Dunkle Fürstin wird zufrieden sein." }, { "Etwas Gesellschaft für den Friedhof." }, { "Enttäuschend. Ich hatte mehr erwartet." }, { "Nichts gespürt. Der Vorteil am Totsein." }, { "Das Grab hat guten Appetit." }, { "Alle Zähne noch da. Alle drei." } },
    thanks = { { "Danke. Das nehme ich mit ins nächste Grab." }, { "Danke. Aus dem, was mir als Herz dient." }, { "Danke. Auch Tote haben ein Gedächtnis." }, { "Ah. Danke. Das ist... ungewohnt." }, { "Danke. Ich würde weinen, wenn ich noch könnte." }, { "Danke. Plötzlich ist es weniger kalt." } },
    farewell = { { "Bis bald. Auf dieser Seite oder der anderen." }, { "Die Dunkle Fürstin wache über uns." }, { "Das Grab kann warten." }, { "Zurück in den Schatten. Die Sonne ruiniert den Teint.", "jour dehors", "sombre" }, { "Ich gehe. Möglichst am Stück." }, { "Man trifft sich immer wieder. Sechs Fuß tiefer." }, { "Die Würmer sollen sich gedulden.", nil, "noble" } },
} }

V.Skyborne = { accent = "unworn",
manners = {
    { "und sagt mit hauchzarter Stimme", nil, "rustre", "voix", voiced = true }, { "und spricht leise wie der Wind", nil, "rustre", "voix", voiced = true }, { "und sagt leichthin", nil, "mysterious", "voix", voiced = true },
},
speech = {
    greet = { { "Guten Wind und klaren Himmel." }, { "Seid gegrüßt an diesem Ort.", nil, "rustre" }, { "Der Wind hatte diese Begegnung angekündigt.", "dehors", "pnj" }, { "Endlich jemand, der mit beiden Füßen am Boden steht.", nil, "mysterious" }, { "An Treppen gewöhne ich mich noch.", nil, "mysterious" },
        { "So viele neue Gesichter hier unten.", "dehors", "nuit" }, { "Gehen, was für eine seltsame Erfindung.", nil, "mysterious monte" }, { "Ein offenes Fenster, und alles ist gut.", "auberge" }, { "Ein Bett unterm Dach, falls noch eines frei ist.", "aubergiste" } },
    present = { { "{moi}, von der Insel Zephras." }, { "{moi}. Ich komme von oberhalb der Wolken." }, { "{moi}. Ein neuer Name in dieser Gegend." }, { "{moi}. Fremd hier, aber guten Willens." }, { "{moi}. Ich lerne noch, auf festem Boden zu gehen." } },
    friend = { { "Der Wind hat sich zum Guten gedreht." }, { "Ein vertrautes Gesicht tut gut in der Fremde." }, { "Selbst über den Wolken sprach man von dieser Rückkehr." }, { "Es ist, als wäre ich ein Stück daheim." }, { "Das tut so wohl wie eine Brise von daheim." }, { "Die Freude ist ganz auf meiner Seite." } },
    toast = { { "Auf die Winde, die uns tragen." }, { "Auf Zephras, dort oben." }, { "Auf neue Freunde in einem neuen Land." }, { "Auf den ersten Wind des Morgens.", "matin" }, { "Auf alle, die daheim geblieben sind." }, { "Auf das, was es hier unten zu entdecken gibt." } },
    battle = { { "Der Wind erhebt sich." }, { "Bleiben wir dicht beisammen." }, { "Schnell und ohne Zögern!" }, { "Sie haben den Himmel noch nie zornig gesehen." }, { "Die Geister des Windes sind mit uns." }, { "Für Zephras!", nil, "mysterious" }, { "Ich weiche nicht von der Stelle." } },
    victory = { { "Der Sturm ist vorüber." }, { "Der Wind wird ihre Namen forttragen." }, { "Alle noch beisammen. Gut." }, { "Das wäre überstanden." }, { "Hinweggefegt." }, { "So etwas lernt man daheim nicht." } },
    thanks = { { "Danke. Das ist mehr, als ich erwartet hatte." }, { "Danke. Mein Herz ist leichter." }, { "Danke. Das behalte ich in Erinnerung." }, { "Danke. Hier unten gibt es gute Leute." }, { "Danke. Mögen die Windgeister sich daran erinnern." }, { "Danke. Ein solches Herz verdiente Flügel." } },
    farewell = { { "Mögen die Winde günstig stehen." }, { "Es wird Zeit für mich." }, { "Bis zum nächsten Mal." }, { "Ich kehre dorthin zurück, wo die Luft leichter ist." }, { "Alles Gute, bis wir uns wiedersehen." }, { "Mögen die Winde dich leiten.", "rustre" }, { "Mögen die Winde Euch leiten.", nil, "rustre" }, { "Rückenwind und hohe Wolken." } },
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
    tones = { isles = { rustre = true, jovial = true }, worn = { rustre = true, jovial = "light" }, unworn = { rustre = true },
        calm = { noble = true, rustre = true, mysterious = true, jovial = true } },
}

FRP.addLanguage("de", {
    ui = ui,
    tones = { noble = "Edel", rustre = "Derb", mysterious = "Geheimnisvoll", jovial = "Heiter" },
    gestures = { present = "Sich vorstellen", greet = "Grüßen", friend = "Wiedersehen", toast = "Anstoßen", battle = "Vor dem Kampf",
        victory = "Nach dem Kampf", thanks = "Danken", farewell = "Abschied nehmen", npc = "Grüßen" },
    emotes = { WAVE = "Winken", BOW = "Verbeugen", SALUTE = "Salutieren", SMILE = "Lächeln", BLUSH = "Erröten", LAUGH = "Lachen",
        GRIN = "Grinsen", ROLLEYES = "Augen verdrehen", SHRUG = "Achselzucken", THANK = "Danken", YW = "Gern geschehen", COMFORT = "Trösten",
        PAT = "Tätscheln", DANCE = "Tanzen", GLARE = "Finster anstarren", CALM = "Beruhigen", NOD = "Nicken", AGREE = "Zustimmen", SIGH = "Seufzen",
        NO = "Ablehnen", CONFUSED = "Verwirrt schauen" },
    kinds = { greeting = "Grüße", respect = "Respekt", farewell = "Abschiede", kindness = "Lächeln", joke = "Scherze", mockery = "Spott",
        praise = "Lob", thanks = "Dank", affection = "Zuneigung", distress = "Kummer", comfort = "Trost", dance = "Tanz",
        hostility = "Feindseligkeit", rudeness = "Grobheiten", fear = "Angst, Misstrauen", looks = "Blicke", talk = "Gespräch", disagree = "Widerspruch",
        requests = "Bitten", silly = "Albernheiten", drinks = "Getränke", other = "Sonstiges" },
    salutations = { "Guten Tag", "Guten Abend" },
    catalog = catalog,
    character = character,
    characterFrame = { "Man sagt, {er|sie} sei %s.", "Niemand zweifelt daran, dass {er|sie} %s ist." },
    enemy = { Alliance = "Horde", Horde = "Allianz" },
    unknownFace = "Ein Gesicht, das hier noch niemand kennt.",
    grammar = grammar,
    roles = roles,
    pieces = P,
    voices = V,
    accents = accents,
})

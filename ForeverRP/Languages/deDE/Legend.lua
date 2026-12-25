local _, FRP = ...

-- German (deDE): the legend, told by people of the world.

local catalog = {}
local function tell(id, text, epithet, past) catalog[id] = { text = text, epithet = epithet, past = past } end

local cities = {
    [72] = { "Die Menschen von Stormwind", "von Stormwind" }, [47] = { "Die Zwerge von Ironforge", "von Ironforge" },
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
tell("alchemy_1", "{Seine|Ihre} Kleider riechen nach Schwefel und Tinkturen.")
tell("alchemy_2", "{Seine|Ihre} Elixiere werden mit Gold aufgewogen.", "{der Alchemist|die Alchemistin}")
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
tell("q_vancleef", "Man erzählt, {er|sie} sei dabei gewesen, als van Cleef fiel.", nil,
    "Man erzählt, {er|sie} sei einst dabei gewesen, als van Cleef fiel.")
-- The deed as the character names it, in the journal.
catalog.q_deeprun_rats.matter = "die Ratten der Tiefenbahn"
catalog.q_vancleef.matter = "der Fall van Cleefs"

local character = {
    [1] = { [1] = "aufrecht und treu", [0] = "gütig und großherzig", [-1] = "großherzig, aber aufsässig" },
    [0] = { [1] = "der Ordnung ergeben", [-1] = "unberechenbar" },
    [-1] = { [1] = "kalt und unerbittlich", [0] = "ohne jeden Skrupel", [-1] = "gefährlich und gesetzlos" },
}

FRP.addLanguage("de", {
    catalog = catalog,
    character = character,
    characterFrame = { "Man sagt, {er|sie} sei %s.", "Niemand zweifelt daran, dass {er|sie} %s ist." },
    enemy = { Alliance = "Horde", Horde = "Allianz" },
    unknownFace = "Ein Gesicht, das hier noch niemand kennt.",
})

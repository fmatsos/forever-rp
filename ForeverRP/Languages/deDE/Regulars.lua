local _, FRP = ...

-- German: pieces added to the greetings of the NPCs one goes back to (Pieces.lua of the addon): "npc regular" (seen on three
-- different days), "npc longgone" (not seen for a month). Only one's own side is told: never what the NPC remembers, serves or says.
local add = FRP.addPieces("de")

---------------------------------------------------------------- Rough (du)
add("rough", "greet", "acts", {
    { "hebt beim Anblick von {target} sogleich die Hand", "npc regular", nil, "hand", w = 3 },
    { "haut {target} kumpelhaft gegen den Oberarm", "npc regular", "mounted outofreach", "hand contact", w = 3 },
    { "grinst {target} an wie nach einem alten Scherz", "npc regular", nil, "head face", w = 3 },
    { "meldet sich bei {target} nach langer Zeit zurück", "npc longgone", "mounted", "body", w = 3 },
})
add("rough", "greet", "speech", {
    { "Da bin ich wieder, wie gehabt.", "npc regular", "longgone", nil, w = 3 },
    { "Mich wirst du nicht mehr los.", "npc regular", nil, nil, w = 3 },
    { "Gleicher Kerl, gleiche Stiefel.", "npc regular selfman", "longgone selftauren", nil, w = 3 }, { "Ich schon wieder.", "npc regular", "longgone", nil, w = 3 },
    { "Wieder hier, und noch alles dran.", "npc regular", nil, nil, w = 3 },
    { "Dacht mir, ich schau mal wieder rein.", "npc regular", nil, nil, w = 3 },
    { "Wieder in deiner Schenke, und der Durst ist gleich mitgekommen.", "npc regular innkeeper", nil, nil, w = 3 },
    { "Meine Klinge schreit schon wieder nach dir.", "npc regular smith sword", "longgone", nil, w = 3 },
    { "Lange nicht gesehen. Hast du mich vermisst?", "npc longgone", nil, nil, w = 3 },
    { "Ich war ewig weg. Hat sich nicht vermeiden lassen.", "npc longgone", nil, nil, w = 3 },
    { "Was ist hier inzwischen passiert? Hab nichts mitbekommen.", "npc longgone", nil, nil, w = 3 },
    { "Hat gedauert, aber ich find noch her.", "npc longgone", nil, nil, w = 3 },
    { "Sieh an, mein Weg führt doch wieder an deinen Tresen.", "npc longgone innkeeper", nil, nil, w = 3 }, { "Bin zurück. Mach kein Gesicht.", "npc longgone", nil, nil, w = 3 },
})

---------------------------------------------------------------- Noble (Ihr)
add("noble", "greet", "acts", {
    { "hebt vor {target} die Hand zum vertrauten Gruß", "npc regular", nil, "hand", w = 3 },
    { "tritt mit vertrautem Nicken an {target} heran", "npc regular", "mounted", "body head", w = 3 },
    { "neigt vor {target} das Haupt wie gewohnt", "npc regular", "mounted", "head", w = 3 },
    { "tritt nach langer Zeit wieder vor {target}", "npc longgone", "mounted", "body", w = 3 },
})
add("noble", "greet", "speech", {
    { "Erneut führt mich mein Weg zu Euch.", "npc regular", nil, nil, w = 3 },
    { "Da bin ich wieder, wie es mir zur Gewohnheit wurde.", "npc regular", "longgone", nil, w = 3 },
    { "Ich kehre stets gern bei Euch ein.", "npc regular", nil, nil, w = 3 },
    { "Gut, dass ich Euch antreffe. Ich komme gewiss nicht zum letzten Mal.", "npc regular", "longgone", nil, w = 3 },
    { "Euer Haus ist mir lieb geworden, das darf ich sagen.", "npc regular innkeeper", nil, nil, w = 3 },
    { "Ich vertraue Euch abermals meine Klinge an.", "npc regular smith sword", nil, nil, w = 3 },
    { "Verzeiht mein langes Ausbleiben.", "npc longgone", nil, nil, w = 3 },
    { "Ich war weit fort, und nun kehre ich zurück.", "npc longgone", nil, nil, w = 3 },
    { "Viel Zeit ist vergangen, seit ich zuletzt vor Euch stand.", "npc longgone", nil, nil, w = 3 },
    { "Ich habe diesen Ort vermisst, das gestehe ich offen.", "npc longgone", nil, nil, w = 3 },
})

---------------------------------------------------------------- Mysterious (Ihr)
add("mysterious", "greet", "acts", {
    { "gibt {target} mit zwei Fingern ein vertrautes Zeichen", "npc regular", nil, "hand", w = 3 },
    { "hält vor {target} inne und nickt kaum merklich", "npc regular", "mounted", "body head", w = 3 },
    { "lehnt sich zu {target} hinüber und schweigt", "npc regular", "mounted", "body voice", w = 3, mute = true },
    { "taucht nach langer Abwesenheit wieder vor {target} auf", "npc longgone", "mounted", "body", w = 3 },
})
add("mysterious", "greet", "speech", {
    { "Ich bin zurück. Ich komme immer zurück.", "npc regular", nil, nil, w = 3 },
    { "Zufall ist das längst nicht mehr.", "npc regular", nil, nil, w = 3 },
    { "Meine Schritte finden von selbst hierher.", "npc regular", nil, nil, w = 3 },
    { "Wieder hier. Fragt nicht, warum.", "npc regular", nil, nil, w = 3 },
    { "Derselbe Durst, dieselbe Schenke. Ihr ahnt, was folgt.", "npc regular innkeeper", nil, nil, w = 3 },
    { "Es gibt noch Dinge, die ich von Euch lernen will.", "npc regular trainer", nil, nil, w = 3 },
    { "Lange fort gewesen. Vergessen habe ich nichts.", "npc longgone", nil, nil, w = 3 },
    { "Die Wege haben mich weit geführt. Jetzt bin ich wieder da.", "npc longgone", nil, nil, w = 3 },
    { "Manche Fäden reißen nicht, auch nach langer Zeit.", "npc longgone", nil, nil, w = 3 },
    { "Wo ich war, sage ich nicht. Hier bin ich wieder.", "npc longgone", nil, nil, w = 3 },
})

---------------------------------------------------------------- Jovial (Ihr)
add("jovial", "greet", "acts", {
    { "winkt {target} schwungvoll zu", "npc regular", "mounted", "hand", w = 3 },
    { "breitet vor {target} zum Wiedersehen die Arme aus", "npc regular", "mounted", "hand body", w = 3 },
    { "schlendert auf {target} zu wie zu {einem alten Bekannten|einer alten Bekannten}", "npc regular", "mounted", "body face", w = 3 },
    { "begrüßt {target} wie nach einer halben Ewigkeit", "npc longgone", "mounted", "body face", w = 3 },
})
add("jovial", "greet", "speech", {
    { "Da bin ich wieder, ganz ohne Einladung!", "npc regular", "longgone", nil, w = 3 },
    { "Mich wird man so leicht nicht los, ich weiß.", "npc regular", nil, nil, w = 3 },
    { "Ratet, wer schon wieder da ist!", "npc regular", "longgone", nil, w = 3 },
    { "Bei Euch lande ich immer wieder, ich hab mich damit abgefunden.", "npc regular", "longgone", nil, w = 3 },
    { "Eine Runde für den Stammgast, bitte. Ich bin's wieder.", "npc regular innkeeper", nil, nil, w = 3 },
    { "Meine Münzen werden schon wieder unruhig. Zeigt mal, was Ihr habt.", "npc regular merchant", "longgone", nil, w = 3 },
    { "Überraschung! Ich lebe noch!", "npc longgone", "selfundead", nil, w = 3 }, { "Kennt Ihr mich noch? Ich bin's, nur mit mehr Geschichten!", "npc longgone", nil, nil, w = 3 },
    { "Lange nicht hier gewesen. Ich hab sogar die Gerüche vermisst.", "npc longgone", nil, nil, w = 3 },
    { "So lange war das? Mir kam's höchstens halb so lang vor.", "npc longgone", nil, nil, w = 3 },
    { "Wieder da! Bitte keine Freudentränen, sonst fang ich auch an.", "npc longgone", nil, nil, w = 3 },
})

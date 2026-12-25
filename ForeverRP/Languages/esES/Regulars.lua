local _, FRP = ...

-- Spanish: the greetings of the NPCs one goes back to (npc regular: seen on three days; npc longgone: not for a month).
-- Only one's own side is told ("here I am again"): never what the NPC remembers, sold, served or said, nor when it was.
-- A regular piece excludes longgone; a longgone piece tells the absence. "tú" in every tone, as in Pieces.lua.

local add = FRP.addPieces("es")

add("noble", "greet", "acts", {
    { "vuelve a inclinarse ante {target} con la cortesía de siempre", "npc regular", "longgone", "head", w = 3 },
    { "se acerca de nuevo a {target} con la misma discreción", "npc regular", "longgone mounted", "body", w = 3 },
    { "tiende la mano a {target} con una sonrisa familiar", "npc regular", "longgone mounted", "hand contact", w = 3 },
    { "vuelve a saludar a {target} tras una larga ausencia", "npc longgone", "mounted", "head", w = 3 },
})
add("noble", "greet", "speech", {
    { "Heme aquí otra vez, como tengo por costumbre.", "npc regular", "longgone", nil, w = 3 },
    { "Aquí estoy de nuevo, fiel a la cita.", "npc regular", "longgone", nil, w = 3 },
    { "Es grato regresar a un lugar que ya se conoce.", "npc regular", "longgone", nil, w = 3 },
    { "No podía pasar de largo sin presentar mis respetos.", "npc regular", "longgone", nil, w = 3 },
    { "Qué grato es encontrar una cara conocida.", "npc regular", "longgone", nil, w = 3 },
    { "Regreso a tu posada; un buen techo siempre se agradece.", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "Me trae otra vez la forja, si no molesto.", "npc regular smith", "longgone", nil, w = 3 },
    { "Ha pasado mucho tiempo, lo sé. Vuelvo de todos modos.", "npc longgone", nil, nil, w = 3 },
    { "Perdona la tardanza. Los caminos me han retenido.", "npc longgone", nil, nil, w = 3 },
    { "Tanto tiempo lejos da para mucho, pero aquí sigo.", "npc longgone", nil, nil, w = 3 },
    { "Me alegra encontrar el lugar tal como lo dejé.", "npc longgone", nil, nil, w = 3 },
})

add("rough", "greet", "acts", {
    { "vuelve a dar una palmada en el mostrador delante de {target}", "npc regular counter", "longgone", "hand", w = 3 },
    { "vuelve a plantarse frente a {target} como si nada", "npc regular", "longgone mounted", "body", w = 3 },
    { "saluda a {target} con el gruñido de costumbre", "npc regular", "longgone", "voice", w = 3 },
    { "vuelve a saludar a {target} después de tanto tiempo", "npc longgone", nil, "head", w = 3 },
})
add("rough", "greet", "speech", {
    { "Ya me tienes por aquí, ¿qué tal todo?", "npc regular", "longgone", nil, w = 3 },
    { "No escarmiento: aquí me tienes.", "npc regular", "longgone", nil, w = 3 },
    { "Otra vez de vuelta, que aquí se está bien.", "npc regular", "longgone", nil, w = 3 },
    { "[Uno|Una] tira siempre a lo conocido, ya ves.", "npc regular", "longgone", nil, w = 3 },
    { "No te libras de mí tan fácilmente.", "npc regular", "longgone", nil, w = 3 },
    { "Vengo a dar la lata, como siempre.", "npc regular", "longgone", nil, w = 3 },
    { "Buena posada la tuya. Aquí vuelvo a caer.", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "A la fragua otra vez, a ver qué tal arde.", "npc regular smith", "longgone", nil, w = 3 },
    { "Hacía tiempo que no pasaba por aquí. Ya estoy.", "npc longgone", nil, nil, w = 3 },
    { "Mucho he andado desde la última vez. Aquí me tienes.", "npc longgone", nil, nil, w = 3 },
    { "Perdona que haya tardado tanto en volver.", "npc longgone", nil, nil, w = 3 },
    { "Larga ha sido la ausencia. De vuelta, para lo que haga falta.", "npc longgone", nil, nil, w = 3 },
})

add("mysterious", "greet", "acts", {
    { "se acerca de nuevo a {target} sin hacer ruido", "npc regular", "longgone", "body", w = 3 },
    { "vuelve la vista hacia {target} con un gesto de complicidad", "npc regular", "longgone", "eyes", w = 3 },
    { "baja la voz al volver junto a {target}", "npc regular", "longgone", "voice", w = 3 },
    { "reaparece ante {target} tras mucho tiempo fuera", "npc longgone", nil, "body", w = 3 },
})
add("mysterious", "greet", "speech", {
    { "Ya ves, sigo rondando por aquí.", "npc regular", "longgone", nil, w = 3 },
    { "Las sendas me traen de vuelta. Siempre.", "npc regular", "longgone", nil, w = 3 },
    { "Este rincón tiene algo que me atrae.", "npc regular", "longgone", nil, w = 3 },
    { "No preguntes por qué. Aquí estoy, y basta.", "npc regular", "longgone", nil, w = 3 },
    { "Por muchas vueltas que dé, acabo aquí.", "npc regular", "longgone", nil, w = 3 },
    { "Tu posada guarda un silencio que me sienta bien.", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "Tu tienda, otra vez. Siempre hay algo que mirar.", "npc regular merchant", "longgone", nil, w = 3 },
    { "Hacía mucho que no pisaba este lugar.", "npc longgone", nil, nil, w = 3 },
    { "Las sombras me han tenido [ocupado|ocupada]. Vuelvo.", "npc longgone", nil, nil, w = 3 },
    { "He faltado mucho. Algo me decía que regresara.", "npc longgone", nil, nil, w = 3 },
    { "Sigo siendo [el mismo|la misma]. Quizá algo más [callado|callada].", "npc longgone", nil, nil, w = 3 },
})

add("jovial", "greet", "acts", {
    { "vuelve a plantarse ante {target} con la mano en alto", "npc regular", "longgone mounted", "hand body", w = 3 },
    { "saluda de nuevo a {target} con un aspaviento exagerado", "npc regular", "longgone", "hand", w = 3 },
    { "se apoya en el mostrador de {target} como en casa", "npc regular counter", "longgone mounted", "body", w = 3 },
    { "vuelve a saludar a {target} con los brazos abiertos tras tanto tiempo", "npc longgone", "mounted", "hand body", w = 3 },
})
add("jovial", "greet", "speech", {
    { "¡Ya estoy otra vez aquí! Que no se diga que me pierdo.", "npc regular", "longgone", nil, w = 3 },
    { "Vengo por mi ración de buen humor.", "npc regular", "longgone", nil, w = 3 },
    { "Soy como un mal catarro: siempre regreso.", "npc regular", "longgone", nil, w = 3 },
    { "¿Ves? Ya no te libras de mí.", "npc regular", "longgone", nil, w = 3 },
    { "¡Sorpresa! La misma cara de siempre.", "npc regular", "longgone", nil, w = 3 },
    { "Pasaba por aquí y no he podido resistirme.", "npc regular", "longgone", nil, w = 3 },
    { "Tu posada ya es como mi casa, pero sin barrer yo.", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "Otro rato junto a la fragua, con mis chistes de regalo.", "npc regular smith", "longgone", nil, w = 3 },
    { "¡Dichosos los ojos! Aquí sigo, [entero|entera] más o menos.", "npc longgone", nil, nil, w = 3 },
    { "Desaparecí un buen tiempo, pero la función continúa.", "npc longgone", nil, nil, w = 3 },
    { "¡He vuelto! Los aplausos, cuando quieras.", "npc longgone", nil, nil, w = 3 },
    { "Disculpa el retraso. Ni yo sé en qué se me ha ido el tiempo.", "npc longgone", nil, nil, w = 3 },
})

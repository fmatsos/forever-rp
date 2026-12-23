local _, FRP = ...

-- Spanish (esES and esMX), written in the language: dev/LANGUAGES.md.
-- Address: "tú" in every tone, as both clients' NPCs do; courtesy is carried by the words in the noble, mysterious and
-- jovial tones. No "vosotros", "usted" or "vos". Lines follow the name: acts in the third person, lower case.

-- The names on which the two clients differ.
local mx = GetLocale() == "esMX"
local function either(es, mexico) if mx then return mexico end return es end
local DARKSPEAR = either("Trols de Lanza Negra", "Trols Lanza Negra")
local THORIUM = either("Hermandad del torio", "Hermandad del Torio")
local HYDRAXIS = either("Señores del Agua de Hydraxis", "Srs. del Agua de Hydraxis")
local ZEPHRAS = either("Isla de Zephras", "Isla Zephras")

---------------------------------------------------------------- Interface

local ui = {
    HELP = "/frp: ficha del personaje | /frp journal: tu diario | /frp options: opciones | /frp help: esta ayuda | probe: sondear este cliente | rate: prueba de ritmo de mensajes del addon (30 mensajes a ti mismo) | ping [whisper <nombre>|yell|party|guild]: pedir respuesta a otros clientes Forever RP | click: ventana de prueba del chat (envía una emoción visible) | simulate: restricciones de mazmorra y de jefe, simuladas | log: últimas líneas del registro",
    PROBE_DONE = "sondeo guardado (%d/%d API). Haz /reload o desconéctate y léelo en el servidor.",
    PROBE_WAIT = "mensajes a ti mismo enviados; las respuestas se anotan durante %d segundos.",
    RATE_DONE = "prueba de ritmo: %d enviados, %d aceptados, %d recibidos, primer rechazo: %s.",
    PING_SENT = "ping %s enviado por %s (resultado %s).",
    PONG = "%s ha respondido por %s en %d ms (Forever RP %s).",
    NO_TARGET = "no hay ningún jugador seleccionado ni se ha indicado un nombre.",
    LOCKDOWN = "los mensajes están bloqueados ahora mismo (encuentro, combate JcJ o mapa restringido).",
    CLICK_TITLE = "Forever RP: prueba del chat",
    CLICK_PLAIN = "Botón simple",
    CLICK_SECURE = "Macro segura",
    CLICK_HINT = "Con cada botón, tu personaje asiente y envía una línea de emoción, visible para los jugadores cercanos.",
    CLICK_TEXT = "asiente despacio.",
    CLICK_RESULT = "clic %s: emoción %s, línea de chat %s, ecos %d, bloqueos %d.",
    SIMULATE_START = "simulando las restricciones (unos 15 segundos). Selecciona antes a un jugador para la prueba de identidad.",
    SIMULATE_DONE = "simulación guardada, ajustes restaurados.",
    SIMULATE_COMBAT = "no se puede en combate: inténtalo de nuevo cuando termine la pelea.",
    SHEET_TITLE = "Forever RP",
    WHY = "¿Por qué?",
    BACK = "Volver",
    IDENTITY = "Identidad",
    GESTURES = "Gestos",
    STATUS_RP = "En personaje",
    STATUS_OPEN = "Abierto a conversar",
    STATUS_HRP = "Fuera de personaje",
    ID_NAME = "Nombre de uso (vacío: el nombre del personaje)",
    ID_TITLE = "Título",
    ID_LOOK = "A primera vista (por ahora solo lo ves tú)",
    TONE_AUTO = "según el carácter",
    SAVE = "Guardar",
    GESTURE_HINT = "Tus propias frases, una por línea, empezando con un verbo y con las palabras entre comillas. Vacío: las frases del tono %s:\n%s",
    IGNORE = "Ignorar",
    REPLIES = "Respuestas",
    TOKEN_ALL = "Toda la categoría",
    RESET = "Restablecer",
    REPLY_CURRENT = "Propuesto: %s %s",
    REPLY_FROM_DEFAULT = "(por defecto)",
    REPLY_FROM_KIND = "(de la categoría)",
    REPLY_FROM_EMOTE = "(ajustado para esta emoción)",
    REPLY_EMOTES = "Emociones del juego propuestas (%d como máximo):",
    REPLY_GESTURES = "Gestos propuestos:",
    REPLY_FULL = "%d emociones como máximo.",
    NEW_GESTURE = "Nuevo",
    NEW_GESTURE_NAME = "Mi gesto %d",
    DELETE = "Borrar",
    CUSTOM_HINT = "Tu propio gesto: ponle nombre arriba y escribe abajo sus frases, una por línea, empezando con un verbo y con las palabras entre comillas.",
    REPLY_TO = "Proponerlo también como respuesta a:",
    TODAY = "hoy",
    YESTERDAY = "ayer",
    DAYS_AGO = "hace %d días",
    MET_M = "Te cruzaste con él en %s, %s.",
    MET_F = "Te cruzaste con ella en %s, %s.",
    COMPANION_M = "Un compañero de viaje.",
    COMPANION_F = "Una compañera de viaje.",
    WHY_HINT = "Desmarca un hecho para que deje de mencionarse. Los hechos ocultos siguen forjando el carácter.",
    WHY_AXES = "Bien / Mal %+.2f · Legal / Caótico %+.2f · indicios %d",
    FACT_AXES = "bien %+d, ley %+d",
    BEFORE_INSTALL = "antes del addon",
    SINCE = "desde el %s",
    TOO_COMMON = "demasiado común para mencionarse",
    TOO_EARLY = "demasiado pronto para mencionarse",
    NOTORIETY = "renombre %d",
    SOURCE_HK = "%d muertes con honor",
    SOURCE_DK = "%d muertes sin honor",
    OPT_CHARACTER = "Tu personaje",
    OPT_STATUS = "Estado",
    OPT_STATUS_TIP = "Fuera de personaje: ni gestos ni respuestas. Los otros dos estados actúan igual por ahora.",
    OPT_TONE = "Tono",
    OPT_TONE_TIP = "La forma en que se redactan tus gestos.",
    OPT_SHEET = "Ficha del personaje",
    OPT_OPEN = "Abrir",
    OPT_TOOLTIPS = "Descripciones emergentes",
    OPT_LEGEND = "Tu leyenda en tu descripción",
    OPT_MET = "Dónde conociste a los jugadores",
    JOURNAL = "Diario",
    JOURNAL_DAY = "Día %d",
    JOURNAL_MORNING = "por la mañana",
    JOURNAL_DAYTIME = "de día",
    JOURNAL_EVENING = "al anochecer",
    JOURNAL_NIGHT = "de noche",
    JOURNAL_WRITE = "Escribir",
    JOURNAL_COPY = "Copiar",
    JOURNAL_COPY_HINT = "Ctrl+C copia todo el diario.",
    JOURNAL_READ = "Leer",
    JOURNAL_SAY = "Decir (%d/%d)",
    JOURNAL_OPENS = "abre su cuaderno y lee en voz alta.",
    JOURNAL_BLANK = "Las páginas siguen en blanco.",
    JOURNAL_TITLE = "Título del día (opcional)",
    JOURNAL_CLICK = "Haz clic para abrir",
    JOURNAL_SURE = "¿Seguro?",
    JOURNAL_UNSAVED = "El juego aún no lo ha guardado",
    JOURNAL_RELOAD = "Guardar (/reload)",
    JOURNAL_ASK = "Tu diario tiene páginas que el juego aún no ha guardado. ¿Guardarlas ahora? La interfaz se recargará.",
    JOURNAL_LATER = "Más tarde",
    OPT_JOURNAL_ASK = "Ofrecer guardar al cerrarlo",
    OPT_JOURNAL_ASK_TIP = "El juego solo guarda los datos de los addons al recargar la interfaz o al desconectarte.",
    JOURNAL_DRAFT = "Un borrador del addon: haz clic para conservarlo, cambiarlo o descartarlo.",
    JOURNAL_KEEP = "Conservar",
    JOURNAL_DISCARD = "Descartar",
    MOVE_SHOWN = "Movimiento: %s",
    OPT_MOVES = "Movimientos",
    OPT_TELLING = "Un gesto produce",
    OPT_TELLING_TIP = "El personaje solo se mueve con una emoción del juego, que siempre escribe su propia línea en el chat. Cada gesto se puede ajustar aparte, en la página Movimientos.",
    TELL_FULL = "Movimiento y frase entera",
    TELL_FULL_TIP = "La línea del juego y luego la tuya con /e.",
    TELL_WORDS = "Movimiento y solo tus palabras",
    TELL_WORDS_TIP = "La línea del juego y luego solo lo que dices, con /say. Una frase sin palabras dichas da solo el movimiento.",
    TELL_TEXT = "Frase entera, sin movimiento",
    TELL_TEXT_TIP = "Solo tu frase, con /e. El personaje no se mueve.",
    TELL_DEFAULT = "Como en Gestos: %s",
    MOVES_PICK = "Emociones del juego que mueven al personaje. Marca las que quieras; si hay varias, se elige una al azar cada vez.",
    MOVES_AUTO = "Movimiento: el que convenga a la frase; si no, %s.",
    MOVES_AUTO_OWN = "Movimiento: el que convenga a la frase, si lo hay.",
    MOVES_CHOSEN = "Tu elección: %s.",
    MOVES_NONE = "Sin movimiento: solo la frase, con /e.",
    OPTIONS = "Opciones",
    OPT_LINES = "Frases",
    LEGEND = "Leyenda",
    HIDDEN_FACT = "oculto",
    NO_GESTURE = "aquí no hay ningún gesto posible: selecciona a un jugador o a un PNJ amistoso, sin estar fuera de personaje.",
    KEY_WHEEL = "Rueda de gestos",
    KEY_GESTURE = "Gesto o respuesta %d",
    OPT_WINDOWS = "Ventanas",
    OPT_JOURNAL_PLACE = "Posición del diario",
    OPT_PLACE_HEADER = "Ubicación",
    OPT_PLACE = "Mostrar los gestos",
    PLACE_BAR = "Sobre las barras de acción",
    PLACE_BAR_TIP = "Una barra siempre en el mismo sitio. Sigue a tus barras si las mueves.",
    PLACE_CHAT = "Junto a la ventana de chat",
    PLACE_CHAT_TIP = "La misma barra, donde se leen las emociones.",
    PLACE_TARGET = "Un botón en el objetivo",
    PLACE_TARGET_TIP = "Un solo botón junto al retrato abre la lista de gestos.",
    PLACE_WHEEL = "Una rueda, con una tecla",
    PLACE_WHEEL_TIP = "Los gestos solo aparecen al pulsar la tecla; las respuestas siguen en una barra. Asigna la tecla abajo: hasta entonces, los gestos también siguen ahí.",
    OPT_KEYS = "Atajos de teclado",
    OPT_KEYS_TIP = "La rueda, los seis primeros gestos o respuestas, la ficha y el diario pueden tener una tecla cada uno. Al principio no hay ninguna asignada.",
    OPT_SIDE = "Posición",
    SIDE_LEFT = "Izquierda",
    SIDE_CENTER = "Centro",
    SIDE_RIGHT = "Derecha",
    SIDE_TOP = "Encima",
    SIDE_BOTTOM = "Debajo",
    SIDE_PORTRAIT = "A la derecha del retrato",
    SIDE_NAME = "Encima del nombre",
    OPT_LOOK = "Aspecto",
    LOOK_NAMES = "Iconos y nombres",
    LOOK_ICONS = "Solo iconos",
    OPT_SIZE = "Tamaño",
    OPT_GAP = "Distancia a las barras",
    OPT_REST = "Opacidad sin el ratón encima",
    OPT_BACK = "Fondo oscuro",
    OPT_WHEEL_OPEN = "Funcionamiento de la tecla",
    WHEEL_HOLD = "Mantener, apuntar, soltar",
    WHEEL_PRESS = "Pulsar y luego hacer clic",
    WHEEL_MOUSE = "Alrededor del ratón",
    WHEEL_CENTER = "En el centro de la pantalla",
    OPT_REPLIES_AT = "Mostrar las respuestas",
    OPT_REPLIES_AT_TIP = "Quien te dirige una emoción no siempre es tu objetivo: las respuestas tienen su propio sitio. Ahí aparecen también los gestos para un PNJ que te habla sin ser tu objetivo.",
    OPT_WHEN = "Cuándo",
    OPT_PLAYERS = "Al seleccionar a un jugador",
    OPT_NPCS = "Al seleccionar a un PNJ amistoso",
    OPT_PANEL = "Cuando te habla un PNJ",
    OPT_BUBBLE = "Respuestas a emociones de jugadores",
    OPT_BUBBLE_TIME = "Segundos que duran las respuestas",
    OPT_GESTURE_TITLE = "Nombre sobre los gestos",
    OPT_WHICH = "Gestos propuestos",
    OPT_WORDS = "Lo que dices",
    OPT_SPEECH = "Palabras que acompañan a un gesto",
    OPT_SPEECH_TIP = "Una presentación siempre da un nombre.",
    OPT_ALLUSIONS = "Alusiones a tu leyenda",
    OPT_ALLUSIONS_TIP = "En saludos y brindis. Un hecho oculto nunca se menciona.",
    OFTEN_NEVER = "Nunca",
    OFTEN_FEW = "Pocas veces",
    OFTEN_SOME = "A veces",
    OFTEN_MANY = "A menudo",
    OPT_ON_BAR = "Proponerlo también con los gestos para el objetivo",
    OPT_FACTS = "Hechos en tu descripción",
    OPT_DRAFTS_ON = "Escribir borradores",
    OPT_PROLOGUE = "Prólogo",
    OPT_DEATHS = "Tus muertes",
    OPT_REGIONS = "Regiones y ciudades descubiertas",
    OPT_PEOPLE = "Personas conocidas",
    OPT_DEEDS = "Hazañas, oficios y facciones",
    OPT_READ = "Canal para leer en voz alta",
    SIDE_NAME_LEFT = "A la izquierda del nombre",
    OPT_WHICH_TIP = "Cada uno aparece en su momento: presentarse a un desconocido, reencontrar a alguien con quien te cruzas a menudo, brindar en la taberna o en la ciudad, el combate en grupo.",
    OPT_NEXT = "Haz clic para pasar al siguiente.",
    SAVED_ALONE = "Se guarda automáticamente.",
    NPC = "PNJ",
    OPT_DRAFTS = "Borradores en el diario",
    OPT_DRAFTS_TIP = "Lo que le ocurre a tu personaje se anota en tinta pálida, para conservarlo o descartarlo. No se anota nada fuera de personaje.",
    SOURCE_ZONES = "%d regiones recorridas",
}

---------------------------------------------------------------- Legend

local catalog = {}
local function tell(id, text, epithet, past) catalog[id] = { text = text, epithet = epithet, past = past } end

local cities = {
    [72] = { "Las gentes de Ventormenta", "de Ventormenta" }, [47] = { "Los enanos de Forjaz", "de Forjaz" },
    [69] = { "Los elfos de la noche de Darnassus", "de Darnassus" }, [54] = { "Los gnomos de Gnomeregan", "de Gnomeregan" },
    [76] = { "Los orcos de Orgrimmar", "de Orgrimmar" }, [81] = { "Los tauren de Cima del Trueno", "de Cima del Trueno" },
    [68] = { "Los Renegados de Entrañas", "de Entrañas" }, [530] = { "Los " .. DARKSPEAR:gsub("^T", "t"), "de la Lanza Negra" },
}
for id, city in pairs(cities) do
    local people, of = city[1], city[2]
    tell("city" .. id .. "_honored", people .. " {lo|la} saludan con agrado.")
    tell("city" .. id .. "_revered", people .. " han aprendido a confiar en {él|ella}.")
    tell("city" .. id .. "_exalted", people .. " {lo|la} cuentan entre los suyos.", "{Amigo|Amiga} " .. of)
end

tell("argent_honored", "El Alba Argenta sabe que puede contar con {él|ella}.")
tell("argent_exalted", "Se cuenta entre {los campeones|las campeonas} del Alba Argenta.", "{Campeón|Campeona} del Alba")
tell("cenarion_honored", "Los druidas del Círculo Cenarion hablan de {él|ella} con respeto.")
tell("cenarion_exalted", "El Círculo Cenarion {lo|la} tiene por {un guardián|una guardiana} de las tierras salvajes.", "{Guardián|Guardiana} de los bosques")
tell("timbermaw_friendly", "Los Fauces de Madera {lo|la} dejan cruzar sus tierras.")
tell("timbermaw_exalted", "Los Fauces de Madera {lo|la} reciben como a {uno|una} de los suyos.", "{Amigo|Amiga} de los fúrbolgs")
tell("timbermaw_hated", "Los Fauces de Madera guardan de {él|ella} un recuerdo de sangre.")
tell("bloodsail_friendly", "Los Bucaneros Velasangre {lo|la} cuentan entre sus amigos.")
tell("bloodsail_honored", "Dicen que ha jurado lealtad a los Bucaneros Velasangre.", "{Hermano|Hermana} de la Vela")
tell("bootybay_hated", "En Bahía del Botín nadie pronuncia su nombre sin escupir.")
tell("bootybay_exalted", "En Bahía del Botín le fían sin pensarlo.")
tell("ravenholdt_honored", "Se murmura que tiene las puertas abiertas en Ravenholdt.")
tell("ravenholdt_exalted", "Dicen que Ravenholdt ya no tiene secretos para {él|ella}.", "la Sombra de Ravenholdt")
tell("thorium_honored", "La " .. THORIUM .. " aprecia su trabajo.")
tell("thorium_exalted", "La " .. THORIUM .. " {lo|la} ha admitido entre sus miembros.", "{Hermano|Hermana} " .. either("del torio", "del Torio"))
tell("hydraxian_revered", "Dicen que los " .. HYDRAXIS .. " le confían sus secretos.")
tell("zandalar_honored", "La tribu Zandalar reconoce su valía.")
tell("darkmoon_exalted", "Es {un asiduo|una asidua} de la Feria de la Luna Negra.")
tell("nozdormu_honored", "Dicen que el Linaje de Nozdormu no {lo|la} pierde de vista.")

local fields = { alterac = { "del Valle de Alterac", 730, 729 }, warsong = { "de la Garganta Grito de Guerra", 890, 889 },
    arathi = { "de la Cuenca de Arathi", 509, 510 } }
for key, field in pairs(fields) do
    for i = 2, 3 do tell(key .. "_" .. field[i], "Ha demostrado su valor en los combates " .. field[1] .. ".") end
end

tell("smith_1", { "A menudo se oye su martillo sobre el yunque.", "Sus manos conocen el peso del martillo y el calor de la fragua." })
tell("smith_2", "Sus hojas se reconocen a simple vista.", "{Maestro herrero|Maestra herrera}")
tell("mining_1", { "Sus manos llevan el polvo de las minas.", "A menudo se {lo|la} ve volver de las galerías con el pico al hombro." })
tell("mining_2", "Dicen que encuentra una veta con los ojos cerrados.")
tell("herbs_1", "Conoce las hierbas que crecen junto a los caminos.")
tell("herbs_2", "No hay planta que guarde secretos para {él|ella}.")
tell("skinning_1", "Sabe desollar una bestia sin echar a perder el cuero.")
tell("skinning_2", "Los tramperos hablan de su cuchillo con respeto.")
tell("alchemy_1", "Su ropa huele a azufre y a redomas.")
tell("alchemy_2", "Sus elixires se pagan a precio de oro.", "{el|la} Alquimista")
tell("enchanting_1", "Sus dedos aún conservan el brillo de las runas.")
tell("enchanting_2", "Dicen que sabe atar la magia al acero.")
tell("engineering_1", "Siempre lleva una herramienta en la mano y una idea en la cabeza.")
tell("engineering_2", "Sus inventos dan que hablar hasta en Gadgetzan.")
tell("leather_1", "Sus manos huelen a cuero curtido.")
tell("leather_2", "Sus cueros nada tienen que envidiar a los de los mejores talleres.")
tell("tailoring_1", "Sabe manejar la aguja.")
tell("tailoring_2", "Sus paños se buscan hasta en la corte.")
tell("cooking_1", "Sus guisos siempre son bienvenidos junto al fuego.")
tell("cooking_2", "Dicen que no hay posada que iguale su mesa.")
tell("firstaid_1", { "Sabe vendar una herida.", "Siempre lleva encima con qué vendar un corte." })
tell("firstaid_2", "Más de uno le debe la vida.")
tell("fishing_1", "A menudo se {lo|la} ve a la orilla del agua, sedal en mano.")
tell("fishing_2", "Sus capturas se cuentan en las tabernas.")

tell("hk_1", "Ya ha cruzado el acero con {enemy}.")
tell("hk_2", "Es {un veterano|una veterana} de las escaramuzas contra {enemy}.")
tell("hk_3", "Su nombre hace temblar las filas de {enemy}.", "el Terror de {enemy}")
tell("dk_1", "Hay quien {lo|la} acusa de haber alzado la mano contra inocentes.", nil,
    "Hay quien {lo|la} acusa de haber alzado antaño la mano contra inocentes.")
tell("dk_2", "Dicen que tiene las manos manchadas de sangre inocente.", nil, "Dicen que antaño derramó sangre inocente.")
tell("q_deeprun_rats", "Cuentan que expulsó a las ratas del Tranvía Subterráneo.", nil,
    "Cuentan que tiempo atrás expulsó a las ratas del Tranvía Subterráneo.")
tell("q_vancleef", "Cuentan que estaba allí cuando cayó VanCleef.", nil, "Cuentan que antaño estuvo presente en la caída de VanCleef.")

local character = {
    [1] = { [1] = "{recto y leal|recta y leal}", [0] = "{bueno y generoso|buena y generosa}", [-1] = "{generoso, pero indómito|generosa, pero indómita}" },
    [0] = { [1] = "{amigo|amiga} del orden", [-1] = "imprevisible" },
    [-1] = { [1] = "{frío e implacable|fría e implacable}", [0] = "alguien sin escrúpulos", [-1] = "{peligroso y sin ley|peligrosa y sin ley}" },
}

local P, V = {}, {}

---------------------------------------------------------------- Rough: greetings, introductions, townsfolk

P.rustre = {
acts = {
    { "alza dos dedos hacia {cible}", nil, "present", "main" },
    { "saluda a {cible} con un movimiento de barbilla", nil, "present", "tete" },
    { "saluda a {cible} con un seco gesto de cabeza", nil, nil, "tete" },
    { "gruñe un saludo a {cible}", nil, nil, "voix", mute = true },
    { "se para delante de {cible}", nil, "monte", "corps", weak = true },
    { "se planta frente a {cible}", nil, "monte pnj", "corps", weak = true },
    { "afloja el paso junto a {cible}", nil, "auberge monte pnj", "corps", weak = true },
    { "da una palmada en el hombro a {cible}", "connu", "monte trophaut", "main contact" },
    { "saluda a {cible} con dos dedos en la frente", nil, nil, "main" },
    { "agita la mano para saludar a {cible}", nil, nil, "main" },
    { "mira de arriba abajo a {cible}", "inconnu", "pnj trophaut", "yeux", weak = true },
    { "se golpea el pecho para saludar a {cible}", nil, nil, "main" },
    { "llama a {cible} a voz en grito", nil, "pnj", "voix", weak = true },
    { "se hace a un lado para dejar pasar a {cible}", nil, "monte pnj present auberge", "corps" },
    { "alza la jarra en dirección a {cible}", "auberge", "pnj", "main chope", w = 2 },
    { "arrima un taburete a {cible} de un puntapié", "auberge", "pnj monte", "corps", w = 2 },
    { "se acoda en la barra junto a {cible}", "auberge", "monte", "corps", weak = true, w = 2 },
    { "da un codazo amistoso a {cible}", "ami", "monte trophaut", "corps contact", w = 2 },
    { "frena su montura al lado de {cible}", "monte", nil, "corps main", weak = true, w = 3 },
    { "tiende a {cible} una mano encallecida", "present", "monte", "main contact" },
    { "se limpia la mano en el muslo antes de tendérsela a {cible}", "present", "monte", "main contact" },
    { "estruja la mano de {cible} a modo de saludo", "present", "monte", "main contact" },
    { "planta los codos en el mostrador de {cible}", "comptoir", "monte", "corps main", weak = true, w = 3 },
    { "golpea el mostrador para llamar a {cible}", "comptoir", nil, "main", weak = true, w = 2 },
    { "saca pecho al pasar junto a {cible}", "garde", "monte", "corps", w = 2, weak = true },
},
manners = {
    { "y gruñe", nil, nil, "voix", voiced = true }, { "y masculla", nil, nil, "voix", voiced = true, quiet = true },
    { "y suelta sin rodeos", nil, "present", "voix", voiced = true },
    { "sin decir ni pío", nil, nil, "mine voix", mute = true },
    { "sin andarse con ceremonias", nil, nil, "mine" },
    { "sin aflojar el paso", "greet", "auberge monte pnj", "corps", mute = true },
    { "rascándose el cogote", nil, nil, "main" },
    { "ahogando un bostezo", nil, "jour moimort", "voix" },
    { "quitándose las legañas", "matin", "moimort", "yeux main" },
    { "aguantándose la sonrisa", "connu", nil, "mine" },
    { "entornando los ojos con desconfianza", "inconnu", nil, "yeux" },
    { "cruzándose de brazos", nil, "monte", "main corps" },
    { "frotándose las manos negras de hollín", "forge", nil, "main metier", w = 2 },
    { "sacudiéndose el polvo de roca de la barba", "mine barbe", nil, "metier main", w = 2 },
    { "apoyándose en el pico de minero", "mine dehors", "monte", "metier main", w = 2 },
    { "cambiándose la caña de hombro", "peche dehors", nil, "metier main", w = 2 },
    { "encogiendo los hombros por el frío", "froid", "moimort", "froid corps", w = 2 },
    { "secándose el sudor de la frente", "chaud", "moimort", "chaud main", w = 2 },
    { "sin soltar la jarra", "auberge", nil, "main chope", w = 2 },
    { "masticando todavía", "auberge", "moimort", "voix", mute = true, w = 2 },
    { "estirando el cuello para verle la cara", "moipetit grand", nil, "yeux tete", w = 2 },
    { "sin molestarse en desmontar", "monte", nil, "corps", w = 2 },
},
speech = {
    { "{salutation}." }, { "{salutation}, colega.", nil, "connu pnj" }, { "¿Te conozco de algo?", "inconnu" },
    { "Tú no eres de por aquí.", "inconnu dehors", "memepeuple" }, { "No te quedes ahí como un poste.", "inconnu dehors" },
    { "¿Otra vez tú?", "connu", "ami" }, { "¿Todavía en pie?", "connu" }, { "¿Qué se cuenta?", "connu" },
    { "Ya me parecía que eras tú.", "connu", "ami" }, { "¿Te trata bien la vida?", "connu" },
    { "¡Mira lo que ha traído el camino!", "ami" }, { "Empezaba a echarte de menos. Casi.", "ami" },
    { "Más flaco no te has quedado, ¿eh?", "ami homme" },
    { "¿Ya en pie?", "matin", "pnj mort" }, { "¿Aún sin acostarte?", "nuit", "pnj mort" }, { "Un día largo, ¿eh?", "soir" },
    { "Calor, lo que se dice calor, no hace.", "froid", "moimort", "froid", w = 2 }, { "Maldito calor.", "chaud", "moimort", "chaud", w = 2 },
    { "Mira bien dónde pisas por aquí.", "dehors", "pnj" }, { "No me gusta este sitio. Apesta a muerto.", "sombre", "moimort", nil, w = 3 },
    { "Demasiada gente en esta ciudad.", "ville", "comptoir" }, { "Siéntate, que la cerveza está buena.", "auberge", "pnj", "chope", w = 2 },
    { "Si tienes hambre, el guiso no mata.", "auberge", "pnj", nil, w = 2 },
    { "Cuando te chirríe la armadura, ya sabes dónde estoy.", "forge connu maille", nil, "metier", w = 2 },
    { "¿Has visto buenas vetas por aquí?", "mine dehors", "pnj", "metier" },
    { "Casi no te veo ahí abajo.", "petit", "moipetit pnj", nil, w = 3 },
    { "Agáchate un poco, que te vea la cara.", "grand moipetit", "pnj", nil, w = 2 },
    { "Da gusto ver una barba como es debido.", "nain homme moinain", nil, nil, w = 3 },
    { "A una muchacha de los clanes se la saluda.", "nain femme moinain", nil, nil, w = 2 },
    { "No toques nada que pueda explotar, ¿eh?", "gnome", "pnj", nil, w = 2 },
    { "Muy lejos andas de tus árboles.", "elfe dehors", "pnj foret", nil, w = 2 },
    { "Pareces {duro|dura} de pelar. Me gusta.", "orc", "moiorc pnj", nil, w = 2 },
    { "Pareces de los que pegan primero. Así se hace.", "humain homme", "pnj moihumain" },
    { "¿Y cómo duermes con esos colmillos?", "troll", "moitroll pnj", nil, w = 2 },
    { "Cuidado con dónde pones las pezuñas.", "tauren", "moitauren pnj", nil, w = 2 },
    { "Se te va a caer algo un día de estos. Es broma.", "mort", "moimort pnj", nil, w = 2 },
    { "¿Qué tal se anda por el suelo firme?", "eolide", "moieolide pnj", nil, w = 2 },
    { "Vaya montón de chatarra llevas encima.", "maille", "pnj" }, { "Tienes pinta de saber dar un buen puñetazo.", "guerrier", nil, nil, w = 2 },
    { "Las manos lejos de mi bolsa, ¿eh?", "voleur", "ami", nil, w = 3 },
    { "A mí no me conviertas en oveja.", "mage", nil, nil, w = 3 }, { "Ata corto a tus demonios, ¿me oyes?", "demoniste", nil, nil, w = 3 },
    { "Si me atizan fuerte, cuento contigo.", "soigneur", "jeune", nil, w = 2 }, { "¿Muerde esa fiera tuya?", "chasseur", nil, nil, w = 2 },
    { "Entre gente de martillo nos entendemos.", "paladin moipaladin", nil, nil, w = 3 },
    { "¿Qué forma toca hoy? ¿Oso? ¿Gato?", "druide connu", "nuit", w = 2 },
    { "Poco músculo tienes para andar por aquí.", "jeune dehors", "pnj" }, { "Me han dicho que no busque pelea con los tuyos.", "aguerri inconnu", "pnj" },
    { "Mismos colores. Hay que arrimar el hombro.", "guilde", nil, nil, w = 2 },
    { "Ponme algo fuerte.", "aubergiste", nil, "chope", w = 4 }, { "¿Queda algún catre para esta noche?", "aubergiste soir", nil, nil, w = 3 },
    { "Hermoso yunque tienes ahí.", "forgeron forge", nil, "metier", w = 4 }, { "¿Cómo va esa fragua?", "forgeron", nil, nil, w = 3 },
    { "A ver qué tienes en la tienda.", "marchand", nil, nil, w = 4 }, { "No me cobres precio de forastero.", "marchand", "bienvu", nil, w = 3 },
    { "¿Algo se mueve por ahí?", "garde", nil, nil, w = 4 }, { "¿No se te hielan los pies ahí plantado?", "garde froid homme", "tauren troll", "froid", w = 3 },
    { "¿Han comido ya tus bestias?", "ecurie", nil, nil, w = 4 }, { "Aún me quedan un par de trucos por aprender.", "maitre", nil, nil, w = 3 },
    { "¿Pican hoy?", "pecheur", "nuit", w = 4 }, { "¿Sigue mi oro donde lo dejé?", "banquier", nil, nil, w = 4 },
    { "Bueno, ¿qué hay de nuevo?", "pnj" }, { "¿Tienes un momento?", "pnj" }, { "Siempre da gusto verte.", "pnj bienvu" },
    { "Descansa las piernas un rato.", nil, "pnj" }, { "Ponte a tus anchas.", "auberge", "pnj" }, { "Apriétate, que cabemos todos.", "auberge", "pnj monte" },
    { "¿Qué viento te trae?", nil, "pnj" }, { "Ja, algo de compañía.", nil, "pnj" }, { "Me hacía falta alguien con quien charlar.", nil, "pnj" },
    { "Tienes cara de gente honrada. Por fin.", "inconnu" }, { "¿Y en qué andas tú?", nil, "pnj" },
    { "¿Aún gastando suela?", "connu dehors", "tauren troll" }, { "Las mismas caras de siempre, ¿eh?", "connu" },
    { "Traigo dos preguntas y poca paciencia.", "pnj" }, { "Aún tienes abierto, ¿no?", "comptoir" },
    { "¿Me echas una mano con una cosa?", "pnj" }, { "Así que es a ti a quien viene a ver la gente.", "pnj", "bienvu" }, { "Tranquilo está esto.", "pnj" },
    { "Me llamo {moi}.", "present" }, { "{moi}. ¿Y a ti cómo te llaman?", "present" }, { "Me llaman {moi}. Apúntalo, que no repito.", "present" },
    { "{moi}. No hablo mucho, pero cumplo.", "present" }, { "Si te preguntan, has conocido a {moi}.", "present" },
    { "{moi}, de la fragua. Tú lo rompes y yo lo arreglo.", "present forge", nil, "metier", w = 2 }, { "{moi}. Pico piedra, doy golpes y bebo.", "present mine", nil, "metier", w = 2 },
    { "{moi}. Siéntate, que de pie no hablo.", "present auberge", "pnj", "chope", w = 2 },
    { "{moi}. Con que hechizos, ¿eh? Ya veremos.", "present mage", nil, nil, w = 2 }, { "{moi}. Sabes por dónde se agarra una espada. Buen comienzo.", "present guerrier", nil, nil, w = 2 },
    { "{moi}. Procura no olvidarlo.", "present" }, { "Soy {moi}. Lo demás, con una cerveza delante.", "present" },
    { "{moi}. Digo lo que pienso, y a quien le pique, que se rasque.", "present" }, { "Llámame {moi}. O pega un grito, también sirve.", "present" },
    { "{moi}. Hablo alto, luego no digas que no avisé.", "present" },
},
gestures = {
friend = {
acts = {
    { "envuelve a {cible} en un abrazo de oso", nil, "monte trophaut", "main contact" }, { "empuja a {cible} con el hombro", nil, "monte trophaut petit", "corps contact", weak = true },
    { "planta a {cible} una palmada tremenda en la espalda", nil, "monte trophaut", "main contact" }, { "suelta un gruñido de gusto al ver a {cible}", nil, nil, "voix yeux", mute = true },
    { "va hacia {cible} con los brazos abiertos", nil, "monte", "corps main" }, { "asiente al reconocer a {cible}", nil, nil, "tete yeux", weak = true },
    { "hace señas a {cible} para que se acerque", nil, nil, "main", weak = true }, { "casi tritura la mano de {cible} al estrecharla", nil, "monte", "main contact" },
    { "arrima una banqueta a {cible}", "auberge", "monte", "main", w = 2 }, { "tira de las riendas al reconocer a {cible}", "monte", nil, "corps yeux", weak = true, w = 2 },
},
manners = {
    { "sin poder disimular la alegría", nil, nil, "mine" }, { "con media sonrisa", nil, nil, "mine" }, { "sin medir nada la fuerza", nil, nil, "corps", after = "contact" },
    { "sorbiéndose la nariz", nil, "moimort", "voix", mute = true }, { "sacudiendo la cabeza sin creérselo", nil, nil, "tete" },
},
speech = {
    { "¡Ahí estás!" }, { "¿Aún sigues de una pieza?", nil, "mort" }, { "Sí que has tardado." }, { "Casi me preocupo y todo." }, { "Da gusto volver a verte la cara." },
    { "Ya era hora." }, { "Me aposté el jornal a que volvías." }, { "Sin ti esto es un aburrimiento." }, { "A ver, ¿por dónde íbamos?" }, { "No has cambiado. Una lástima." },
    { "Cuenta, cuenta. ¿A quién has zurrado?" }, { "Siéntate, que traes mala cara.", "auberge", "monte", nil, w = 2 },
    { "Sin crecer ni un dedo, por lo que veo.", "petit", "moipetit", nil, w = 2 }, { "¿Has crecido otra vez o qué?", "grand moipetit", nil, nil, w = 2 },
    { "¿Aún no te han comido tus demonios?", "demoniste", nil, nil, w = 2 }, { "¿Y esa bestia tuya, qué tal?", "chasseur", nil, nil, w = 2 },
    { "Devuélveme la bolsa y te doy un abrazo.", "voleur", nil, nil, w = 2 }, { "El clan preguntaba por ti.", "nain moinain", nil, nil, w = 2 },
    { "Arrímate, que tengo una buena que contarte." }, { "Aún me acuerdo de tus historias." }, { "¿Qué, se acabó el vagabundeo?" }, { "La misma cara de siempre. Bien." },
    { "Ha llovido mucho desde la última vez." }, { "No tenía con quién refunfuñar." }, { "Tenemos que ponernos al día, ¿eh?" }, { "Sabía que eras demasiado {terco|terca} para no volver." },
    { "Tu sitio sigue siendo tuyo." },
} },
toast = {
acts = {
    { "estampa su jarra contra la de {cible}", nil, "monte", "main chope" }, { "alza la jarra hacia {cible}", nil, nil, "main chope" },
    { "desliza una jarra hasta {cible}", "auberge", "monte", "main chope", w = 2 }, { "brinda con {cible}", nil, "monte", "main chope" },
    { "apura su jarra a la salud de {cible}", nil, nil, "main chope voix bu", mute = true }, { "llena la jarra de {cible} antes de brindar", nil, "monte", "main chope" },
    { "ofrece a {cible} un trago de su cantimplora", nil, "auberge", "main chope" }, { "levanta el vaso por {cible}", nil, nil, "main chope" },
    { "aporrea la mesa con la jarra en honor de {cible}", "auberge", "monte", "main chope" },
},
manners = {
    { "sin derramar una gota", nil, nil, "corps", after = "bu" }, { "con un eructo satisfecho", nil, nil, "voix", mute = true, after = "bu" },
    { "con una sonrisa torcida", nil, nil, "mine" }, { "salpicándolo todo de cerveza", "auberge", nil, "corps" }, { "sin hacer remilgos", nil, nil, "mine" },
},
speech = {
    { "¡Salud!" }, { "Bébetelo, que calienta.", nil, "chaud" }, { "¡Hasta el fondo!" }, { "Por los que ya no están." }, { "Por nuestros huesos viejos, mientras aguanten." },
    { "Si rasca, es que es de la buena." }, { "Primero se bebe y luego se habla." }, { "La próxima corre de tu cuenta." }, { "Por las buenas peleas y por quien sale de ellas." },
    { "Se te ve con sed." }, { "Despacio, que no estás {hecho|hecha} a esto.", "jeune" }, { "Por fin alguien que sabe beber.", "nain", nil, nil, w = 2 },
    { "A ver si los elfos aguantan la cerveza.", "elfe", "moielfe", nil, w = 2 }, { "Ese trago es más grande que tú.", "gnome", "moipetit", nil, w = 2 },
    { "Nada de magia en mi trago, ¿eh?", "mage", nil, nil, w = 2 }, { "No hay nada mejor contra el frío.", "froid", nil, "froid", w = 2 },
    { "Con este calor no se le hace ascos.", "chaud", nil, "chaud", w = 2 }, { "La última. Bueno, la penúltima.", "nuit" }, { "¡Por nuestros colores!", "guilde", nil, nil, w = 2 },
    { "A tu salud, y luego a la mía." }, { "Vacía eso, que hay que volver a llenar." }, { "Por nuestros pies y lo que llevan andado.", nil, "moitauren tauren" }, { "Por quien paga sus deudas." },
    { "Por el techo, el fuego y el barril.", "auberge" }, { "Por ti, y que el mañana se las arregle solo." }, { "Que nunca se te seque el gaznate." }, { "Por todos los sitios de donde aún no nos han echado." },
    { "Una por la sed y otra por el gusto." }, { "Por el primero que ruede bajo la mesa.", "auberge" }, { "Por nuestras madres, que no miran." },
    { "Bebe, antes de que lo haga yo por ti." }, { "Por la vida, mientras dure." }, { "Empinas bien el codo. Buena señal." },
} },
battle = {
acts = {
    { "hace crujir los nudillos al lado de {cible}", nil, nil, "main yeux" }, { "da un codazo cómplice a {cible}", nil, "monte trophaut", "corps contact", weak = true },
    { "se escupe en las palmas y hace señas a {cible}", nil, nil, "main" }, { "empuña su arma y se pone delante de {cible}", nil, "monte", "main corps" },
    { "indica a {cible} que se quede atrás", nil, "aguerri", "main" }, { "señala con la barbilla a {cible} el peligro que se acerca", nil, nil, "tete" },
    { "aprieta los dientes y hace una seña a {cible}", nil, nil, "mine yeux" }, { "choca el puño con {cible}", nil, "monte trophaut", "main contact" },
},
manners = {
    { "ajustándose el cinturón", nil, nil, "main" }, { "desentumeciendo los hombros", nil, nil, "corps" }, { "con una sonrisa fiera", nil, nil, "mine" },
    { "sin perder de vista al enemigo", nil, nil, "yeux" }, { "resoplando como un toro", nil, "moimort", "voix", mute = true },
},
speech = {
    { "¡Van a ver lo que es bueno!" }, { "Si tienes miedo, quédate detrás.", nil, "aguerri guerrier" }, { "Primero se atiza y luego se charla." }, { "El grandote es mío." },
    { "No te me cruces en medio." }, { "Si caigo, me levantas." }, { "¿Vas con todo? Yo sí." }, { "Vamos, a terminar con esto." }, { "Esto va a doler." },
    { "Más feos los he visto." }, { "Tú lanza tus hechizos, que yo hago el resto.", "mage", nil, nil, w = 2 }, { "Me remiendas si sale mal, ¿no?", "soigneur", nil, nil, w = 2 },
    { "Tú y yo, delante.", "guerrier", nil, nil, w = 2 }, { "Tu bestia y yo entramos primero.", "chasseur", nil, nil, w = 2 }, { "Yo los entretengo y tú pinchas.", "voleur", nil, nil, w = 2 },
    { "Que no me muerda ese demonio tuyo.", "demoniste", nil, nil, w = 2 }, { "Saca el oso, que con eso se arregla.", "druide", nil, nil, w = 2 }, { "Mira y aprende.", "jeune", nil, nil, w = 2 },
    { "Tú primero, que sabes del oficio.", "aguerri", nil, nil, w = 2 }, { "Tú a las rodillas, que te quedan a mano.", "gnome", "moipetit", nil, w = 2 }, { "De las rodillas me encargo yo.", "moipetit" },
    { "Guarda el aliento para los gritos de luego." }, { "Hazte a un lado, que pego con ganas." }, { "Se entra, se zurra y se sale." }, { "Me pican los puños." },
    { "A la señal, cargamos. La señal soy yo." }, { "Quédate a mi sombra, que es grande.", nil, "petit moipetit" }, { "Que me dejen sitio." }, { "{Tranquilo|Tranquila}, tengo un plan. Atizar." },
    { "Esto huele a pelea." },
} },
victory = {
acts = {
    { "da un empellón amistoso a {cible}", nil, "monte trophaut", "corps contact" }, { "se seca la frente y mira a {cible}", nil, "moimort", "main yeux", weak = true },
    { "recupera el resuello junto a {cible}", nil, "moimort", "corps", weak = true }, { "alza un puño triunfal hacia {cible}", nil, nil, "main" },
    { "hace recuento de golpes ante {cible}", nil, nil, "mine", weak = true }, { "guarda el arma y hace un gesto de aprobación a {cible}", nil, nil, "main tete" },
    { "choca los cinco con {cible}", nil, "monte trophaut", "main contact" }, { "dedica a {cible} una sonrisa agotada", nil, nil, "mine" },
},
manners = {
    { "frotándose el hombro", nil, nil, "main" }, { "con cara de satisfacción", nil, nil, "mine" }, { "bufando como un buey", nil, "moimort", "voix", mute = true },
    { "haciéndose crujir el cuello", nil, nil, "tete" },
},
speech = {
    { "No ha estado mal, ¿eh?" }, { "He visto cosas peores." }, { "Trabajo hecho." }, { "Sigues de una pieza, algo es algo." }, { "¿Queda alguno más?" }, { "Esto me ha dado sed." },
    { "Les has dado bien." }, { "Cuando quieras repetimos." }, { "Me duele todo. Buena señal.", nil, "moimort" }, { "No lo cuentes, pero casi me resbalo." },
    { "Huele a chamusquina. Buen trabajo.", "mage", nil, nil, w = 2 }, { "Sin ti no lo cuento.", "soigneur", nil, nil, w = 2 }, { "Pegas como un árbol que se cae.", "guerrier", nil, nil, w = 2 },
    { "Esa fiera tuya se ha ganado un hueso.", "chasseur", nil, nil, w = 2 }, { "Ni he visto moverse tu hoja.", "voleur", nil, nil, w = 2 }, { "Tu demonio ha arrimado el hombro.", "demoniste", nil, nil, w = 2 },
    { "Has aguantado como se debe.", "jeune", nil, nil, w = 2 }, { "Lo más difícil lo has hecho tú, lo reconozco.", "aguerri", nil, nil, w = 2 }, { "Esto habrá que enderezarlo a martillazos.", "forge", nil, "metier" },
    { "¿Quién conserva todos los dientes?" }, { "Pues ya está." }, { "Qué pinta tenemos." }, { "He echado siestas más descansadas.", nil, "moimort" },
    { "No has perdido la cabeza. Bien." }, { "Bueno, ¿se come o qué?" }, { "Así aprenderán." }, { "No puedo con mi alma, pero repetiría." },
    { "Esta la vamos a contar mucho tiempo." },
} },
thanks = {
acts = {
    { "da una palmada en el hombro a {cible}", nil, "monte trophaut pnj", "main contact", weak = true }, { "se rasca el cogote delante de {cible}", nil, nil, "main", weak = true },
    { "farfulla un agradecimiento a {cible}", nil, nil, "voix", mute = true }, { "da las gracias a {cible} con la cabeza", nil, nil, "tete" }, { "gruñe su agradecimiento a {cible}", nil, nil, "voix", mute = true },
    { "sacude la mano de {cible} con demasiado brío", nil, "monte", "main contact", weak = true }, { "agradece el detalle a {cible} con un empujón amistoso", nil, "pnj monte trophaut", "corps contact" },
    { "alza la mano hacia {cible} en señal de gratitud", nil, nil, "main" }, { "se mira las botas delante de {cible}", nil, "monte moitauren moitroll", "yeux", weak = true },
},
manners = {
    { "sin {mirarlo|mirarla} a los ojos", nil, nil, "yeux" }, { "con cara de apuro", nil, nil, "mine" }, { "sin dar con las palabras", nil, nil, "voix", mute = true }, { "carraspeando", nil, nil, "voix" },
},
speech = {
    { "Gracias, ¿eh?" }, { "Bueno. Te debo una." }, { "Estas cosas no las olvido. Gracias." }, { "No tenías por qué. Gracias." }, { "Gracias. La próxima ronda la pago yo.", nil, "aubergiste" },
    { "Eres buena gente. Gracias." }, { "No se me da bien decirlo. Gracias." }, { "Gracias. Si hacen falta brazos, ya sabes.", nil, "pnj" }, { "De esta me acordaré. Gracias." },
    { "Se agradece. Pero no lo vayas contando." }, { "Gracias. Lo que se te rompa, corre de mi cuenta.", "forge", "forgeron", "metier" }, { "Serás de poca talla, pero vaya corazón. Gracias.", "petit", "moipetit", nil, w = 2 },
    { "Gracias. Se está bien bajo tu techo.", "aubergiste", nil, nil, w = 4 }, { "Gracias. Eso es un buen trabajo.", "forgeron", nil, nil, w = 4 }, { "Gracias. Esta vez ni me has desplumado.", "marchand", nil, nil, w = 4 },
    { "Gracias por la guardia. Se duerme mejor.", "garde", nil, nil, w = 4 }, { "Gracias por cuidar de las bestias.", "ecurie", nil, nil, w = 4 }, { "Gracias por la lección.", "maitre", nil, nil, w = 4 },
    { "Gracias. Guárdamelo todo bien.", "banquier", nil, nil, w = 4 }, { "Gracias. Apártame uno gordo.", "pecheur", nil, nil, w = 4 },
    { "Mira, eso ha estado muy bien. Gracias." }, { "Gracias. Buen detalle, pero que no se te suba a la cabeza.", nil, "pnj" }, { "Te lo devolveré. Palabra." }, { "Pues eso... que gracias." },
    { "Gracias. Para estas cosas tengo buena memoria." }, { "Te has portado. Gracias." }, { "Gracias. Algún día me tocará a mí." }, { "Gracias. Me quitas un peso de encima." },
} },
farewell = {
acts = {
    { "se despide de {cible} con un gesto y da media vuelta", nil, "monte", "corps main depart", mute = true }, { "se echa el fardo al hombro y se despide de {cible}", nil, "monte", "main" },
    { "levanta la mano para despedirse de {cible}", nil, nil, "main" }, { "se despide de {cible} con un movimiento de barbilla", nil, nil, "tete" },
    { "da a {cible} una última palmada en el hombro", nil, "pnj monte trophaut", "main contact" }, { "gruñe un adiós a {cible}", nil, nil, "voix", mute = true },
    { "se aparta del mostrador de {cible}", "comptoir", "monte", "corps", weak = true, w = 2 }, { "echa atrás el taburete y se despide de {cible}", "auberge", "pnj monte", "corps", w = 2 },
    { "hace girar su montura y agita la mano hacia {cible}", "monte", nil, "corps main", w = 3 },
},
manners = {
    { "subiéndose el cinturón", nil, nil, "main" }, { "sin ceremonias", nil, nil, "mine" }, { "bostezando", "soir", "moimort", "voix", mute = true }, { "sin mirar atrás", nil, nil, "yeux", mute = true, after = "depart" },
},
speech = {
    { "¡Bueno, ya nos veremos!" }, { "No puedo estar aquí todo el día. Adiós." }, { "Cuídate el pellejo." }, { "Procura no morirte.", nil, "pnj mort" }, { "Ya nos cruzaremos." }, { "No te mueras de alguna bobada.", nil, "pnj mort" },
    { "Bueno, yo me voy." }, { "Hasta la próxima. Pagas tú.", nil, "pnj" }, { "¡Buen camino!", nil, "pnj" }, { "Duerme algo, que tienes mala pinta. Adiós.", "nuit", "pnj mort" }, { "Se hace tarde, me retiro.", "soir" },
    { "Abrígate, que hace un frío que corta. Adiós.", "froid", nil, "froid", w = 2 }, { "Por aquí no te quedes a solas.", "sombre", "pnj", nil, w = 3 }, { "Mira dónde pisas ahí fuera.", "dehors", "pnj" },
    { "Que no te pisen. Adiós.", "petit", "moipetit", nil, w = 2 }, { "Y ojo con el fuego. Adiós.", "mage", nil, nil, w = 2 }, { "Y las manos en tus bolsillos. Adiós.", "voleur", nil, nil, w = 2 },
    { "Da bien de comer a esa bestia. Adiós.", "chasseur", nil, nil, w = 2 }, { "Que no se te vacíe la jarra.", "nain moinain", nil, nil, w = 2 }, { "Lleva bien esos colores. Hasta otra.", "guilde", nil, nil, w = 2 },
    { "Guárdame un barril fresco.", "aubergiste", nil, nil, w = 4 }, { "Buena guardia. Y no des cabezadas.", "garde", nil, nil, w = 4 }, { "Que no se te apague la fragua.", "forgeron", nil, nil, w = 4 },
    { "Volveré con la bolsa más llena.", "marchand", nil, nil, w = 4 }, { "Dales de comer de mi parte. Adiós.", "ecurie", nil, nil, w = 3 }, { "Me voy a practicar todo eso. Hasta otra.", "maitre", nil, nil, w = 4 },
    { "Y mi oro, ni tocarlo.", "banquier", nil, nil, w = 4 }, { "Buena pesca.", "pecheur", nil, nil, w = 4 },
    { "Bueno, el camino espera.", nil, "pnj" }, { "Me voy antes de echar raíces." }, { "Ya nos veremos un día de estos." },
    { "Si alguien te busca las cosquillas, di que me conoces." }, { "Saluda a los tuyos de mi parte. Adiós." }, { "Me marcho, y sin lagrimitas." }, { "Come algo, que te lleva el viento. Adiós.", nil, "pnj tauren orc nain mort" },
    { "Esto hay que repetirlo.", nil, "pnj" }, { "Ojo abierto y panza llena. Adiós." }, { "Me quedan leguas por delante. Adiós.", "dehors", "pnj" }, { "He tenido peores compañías. Hasta otra." },
    { "Las botas me piden camino. Adiós.", nil, "moitauren moitroll" }, { "La cabeza alta y el golpe recto. Adiós.", nil, "pnj" }, { "Hasta que los caminos digan otra cosa." },
} },
} }

---------------------------------------------------------------- Noble: greetings, introductions, townsfolk

P.noble = {
acts = {
    { "saluda a {cible} con una inclinación de cabeza", nil, nil, "tete" },
    { "hace una reverencia ante {cible}", nil, "monte", "corps" },
    { "saluda a {cible} con la mano sobre el corazón", nil, nil, "main" },
    { "dirige a {cible} un cortés saludo", nil, nil, "voix" },
    { "se inclina ligeramente ante {cible}", nil, "monte", "corps" },
    { "se detiene a una distancia respetuosa de {cible}", nil, "monte ami", "corps", weak = true },
    { "dedica a {cible} una mirada benévola", nil, "aguerri", "yeux mine" },
    { "muestra la palma abierta a {cible} en señal de paz", "inconnu", nil, "main" },
    { "se vuelve hacia {cible}", nil, nil, "corps", weak = true },
    { "se adelanta al encuentro de {cible}", nil, "monte comptoir", "corps", weak = true },
    { "saluda con deferencia a {cible}", nil, nil, "mine" },
    { "cede el paso a {cible}", nil, "monte present pnj auberge ami", "corps" },
    { "baja la punta de su arma ante {cible}", nil, "present pnj auberge ville", "main" },
    { "estrecha el antebrazo de {cible}", "connu", "monte", "main contact" },
    { "posa una mano en el hombro de {cible}", "ami", "monte trophaut", "main contact", w = 2 },
    { "se levanta de la mesa al ver llegar a {cible}", "auberge", "pnj monte", "corps", w = 2 },
    { "invita con un ademán a {cible} a tomar asiento", "auberge", "pnj monte", "main", w = 2 },
    { "saluda a {cible} desde la silla de montar", "monte", nil, "corps main", w = 3 },
    { "se quita un guante y tiende la mano a {cible}", "present", "monte", "main contact" },
    { "se presenta ante {cible}", "present", "monte", "corps", weak = true },
    { "saluda a {cible} como mandan las formas", "garde", nil, "main", w = 3 },
    { "aguarda a que {cible} alce la vista de sus quehaceres", "comptoir", "monte", "yeux", weak = true, w = 2 },
},
manners = {
    { "sin apresurarse", nil, nil, "mine", after = "corps" }, { "con aire solemne", nil, "ami", "mine" }, { "con cierta reserva", "inconnu", nil, "mine" },
    { "sosteniendo su mirada", nil, "pnj", "yeux" }, { "con porte erguido", nil, "monte", "corps" },
    { "con una leve sonrisa", "connu", nil, "mine" }, { "sin ocultar su alegría", "ami", nil, "mine", w = 2 },
    { "arrebujándose en la capa", "froid", "moimort", "main froid", w = 2 }, { "enjugándose con discreción la frente", "chaud", "moimort", "chaud main", w = 2 },
    { "disimulando el cansancio", "soir", nil, "mine" }, { "dejando la copa en la mesa", "auberge", nil, "main chope", w = 2 }, { "sacudiéndose el hollín de la manga", "forge", nil, "main metier", w = 2 },
    { "y dice con voz pausada", nil, nil, "voix", voiced = true }, { "y pregunta con cortesía", nil, nil, "voix", voiced = true, asks = true },
    { "palmeando el cuello de su montura", "monte", nil, "main", w = 2 },
    { "agachándose un poco para {verlo|verla} mejor", "petit", "moipetit pnj monte", "tete corps", w = 2 },
},
speech = {
    { "{salutation}.", nil, "present" }, { "{salutation}. Espero no importunar." }, { "Espero que el camino te haya sido leve.", "dehors", "pnj" },
    { "¿Puedo servirte en algo?", "inconnu" }, { "Parece que buscas tu camino.", "inconnu dehors" }, { "Es grato encontrar un rostro honrado.", "inconnu" },
    { "Nuestras sendas vuelven a cruzarse.", "connu" }, { "Aquí estás. ¿Cómo te encuentras?", "connu" }, { "Guardaba un grato recuerdo de ti.", "connu" },
    { "Tu ausencia se ha hecho notar.", "ami", nil, nil, w = 2 }, { "Me alegra hallarte con vida.", "ami", "mort", nil, w = 2 },
    { "El día promete ser largo.", "matin" }, { "La hora es avanzada. Procura descansar.", "nuit", "pnj" }, { "La noche se echa encima.", "soir" },
    { "Guárdate del frío, que no perdona.", "froid", "pnj", "froid", w = 2 }, { "Bajo este sol, administra bien tu agua.", "chaud jour", "pnj", "chaud", w = 2 },
    { "Esta tierra está maldita. No bajes la guardia.", "sombre", nil, nil, w = 3 }, { "¿Querrás compartir mi mesa?", "auberge", "pnj", "chope", w = 2 },
    { "Esta ciudad nunca duerme.", "ville nuit" }, { "A tu armadura le vendría bien un martillo. Ven a verme.", "forge maille", "pnj", "metier", w = 2 },
    { "Siempre he admirado la obra de los enanos.", "nain", "moinain pnj", nil, w = 2 }, { "Que nuestros ancestros velen por ti.", "nain moinain", nil, nil, w = 3 },
    { "Tu pueblo ha obrado maravillas.", "gnome", "moignome pnj", nil, w = 2 }, { "Que la luna alumbre tus pasos.", "elfe", nil, nil, w = 2 },
    { "Los humanos tienen el arrojo de quien vive deprisa.", "humain", "moihumain pnj" }, { "El honor de los orcos no necesita pruebas.", "orc", "moiorc pnj", nil, w = 2 },
    { "Que tus loas te sean propicios.", "troll", "moitroll", nil, w = 2 }, { "Tu calma es una lección para todos.", "tauren", "moitauren pnj", nil, w = 2 },
    { "Ninguna pena dura eternamente, ni siquiera la tuya.", "mort", "moimort", nil, w = 2 }, { "Sé {bienvenido|bienvenida} entre quienes pisan el suelo.", "eolide", "moieolide pnj", nil, w = 2 },
    { "La Luz sea contigo.", "paladin", nil, nil, w = 2 }, { "Tu sola presencia tranquiliza a los heridos.", "soigneur", "pnj", nil, w = 2 },
    { "Se dice que las artes arcanas exigen mucho.", "mage", "pnj", nil, w = 2 }, { "Espero que tu arte no te cueste demasiado caro.", "demoniste", "pnj", nil, w = 2 },
    { "Las bestias eligen bien a quién seguir.", "chasseur", "pnj", nil, w = 2 }, { "Tu acero parece haber visto mucho.", "guerrier", "pnj", nil, w = 2 },
    { "No te he oído acercarte.", "voleur", "pnj", nil, w = 2 }, { "La naturaleza te sonríe.", "druide", nil, nil, w = 2 },
    { "Que los elementos te sean favorables.", "chaman", nil, nil, w = 2 }, { "Tus plegarias son muy apreciadas.", "pretre", "pnj", nil, w = 2 },
    { "Permíteme un consejo: no viajes {solo|sola}.", "jeune dehors", "pnj" }, { "Sería un honor aprender de ti.", "aguerri", "pnj", nil, w = 2 },
    { "Bajo un mismo estandarte, hasta el final.", "guilde", nil, nil, w = 2 },
    { "Si es posible, quisiera una habitación.", "aubergiste nuit", nil, nil, w = 3 }, { "Tu casa goza de buena fama.", "aubergiste", nil, nil, w = 4 },
    { "Tu trabajo habla por sí solo.", "forgeron", nil, nil, w = 4 }, { "¿Qué tienes hoy a la venta?", "marchand", "nuit", w = 4 },
    { "¿Está todo en calma en tu ronda?", "garde", nil, nil, w = 4 }, { "¿Has visto pasar algo fuera de lo común?", "garde", nil, nil, w = 3 },
    { "Se nota que tus animales están bien cuidados.", "ecurie", nil, nil, w = 4 }, { "Vengo a mejorar en mi arte, si te place.", "maitre", nil, nil, w = 4 },
    { "Que las aguas te sean generosas.", "pecheur", nil, nil, w = 4 }, { "Vengo a ocuparme de mis bienes.", "banquier", nil, nil, w = 4 },
    { "¿Qué nuevas hay por aquí?", "pnj" }, { "Disculpa la interrupción.", "pnj" }, { "¿Me concedes un instante?", "pnj" },
    { "Es grato volver a este lugar.", "pnj bienvu" }, { "No quisiera robarte mucho tiempo.", "pnj" }, { "Confío en que los negocios marchen bien.", "comptoir pnj" },
    { "Vengo en busca de consejo.", "pnj" }, { "Te agradezco que atiendas a quienes pasan.", "pnj" },
    { "Permíteme presentarme: {moi}.", "present" }, { "Me llamo {moi}, para servirte.", "present" }, { "Soy {moi}. Es un honor conocerte.", "present" },
    { "{moi}. ¿Puedo saber tu nombre?", "present inconnu" }, { "Mi nombre es {moi}, y mi palabra es firme.", "present" },
    { "Soy {moi}, y sirvo a la Luz.", "present moipaladin", nil, nil, w = 2 }, { "{moi}. El yunque y yo nos conocemos bien.", "present forge", nil, "metier", w = 2 },
    { "{moi}. Si hay mesa, hay conversación.", "present auberge", nil, "chope" },
},
gestures = {
friend = {
acts = {
    { "abre los brazos para recibir a {cible}", nil, "monte trophaut", "main" }, { "estrecha a {cible} en un abrazo", nil, "monte trophaut", "main contact" },
    { "no oculta su alegría al reconocer a {cible}", nil, nil, "mine", weak = true },
    { "hace a {cible} una honda reverencia de bienvenida", nil, "monte", "corps" }, { "se levanta para recibir a {cible}", "auberge", "monte", "corps", w = 2 },
    { "acerca su montura a la de {cible}", "monte", nil, "corps", weak = true, w = 2 }, { "saluda a {cible} como a un ser querido", nil, nil, "voix" },
},
manners = {
    { "visiblemente conmovido", "moihomme", nil, "mine" }, { "visiblemente conmovida", "moifemme", nil, "mine" },
    { "con una sonrisa sincera", nil, nil, "mine" }, { "sin prisa por soltarse", nil, nil, "main", after = "contact" }, { "olvidando toda etiqueta", nil, nil, "corps" },
    { "sin apartar los ojos de su rostro", nil, nil, "yeux contact" },
},
speech = {
    { "Cuánto me alegra volver a verte." }, { "Has vuelto." }, { "Cuánto ha pasado desde la última vez." }, { "Temí no volver a verte." },
    { "Bendito sea este reencuentro." }, { "Te veo igual de bien." }, { "Tenemos mucho que contarnos." }, { "Los caminos te devuelven sin daño.", nil, "mort" },
    { "Mi casa siempre tendrá un sitio para ti." }, { "Más de una vez me pregunté cómo te iba." }, { "¿Cómo te ha tratado el destino?" }, { "Permíteme mirarte bien." },
    { "Pocas cosas me dan tanta dicha." }, { "Cuéntame todo, sin prisa." }, { "Sigues en pie, y con eso me basta." }, { "La amistad no entiende de leguas." },
    { "Siéntate y descansa, te lo ruego.", "auberge", "monte", nil, w = 2 }, { "La Luz ha oído mis plegarias.", "paladin moipaladin", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "alza su copa hacia {cible}", nil, nil, "main chope" }, { "brinda solemnemente con {cible}", nil, "monte", "main chope" },
    { "sirve a {cible} antes de servirse", "auberge", "monte", "main chope" }, { "levanta la copa en honor de {cible}", nil, nil, "main chope" },
    { "bebe a la salud de {cible}", nil, nil, "main chope voix bu", mute = true }, { "ofrece su odre a {cible}", nil, "auberge", "main chope" },
    { "hace chocar su copa con la de {cible}", nil, "monte", "main chope" },
},
manners = {
    { "con gesto ceremonioso", nil, nil, "mine" }, { "sin prisa alguna", nil, nil, "corps" }, { "poniéndose en pie", "auberge", "monte", "corps" },
    { "{mirándolo|mirándola} a los ojos", nil, nil, "yeux" }, { "sin derramar ni una gota", nil, nil, "main", after = "bu" },
},
speech = {
    { "A tu salud." }, { "Por los ausentes." }, { "Por los que nos precedieron." }, { "Que la fortuna te acompañe." }, { "Por la paz, mientras dure." },
    { "Por los días venideros." }, { "Por la amistad, que todo lo aguanta." }, { "Que nunca falte pan en tu mesa." }, { "Por un feliz regreso a casa." },
    { "Por los valientes." }, { "Que tu nombre se pronuncie siempre con cariño." }, { "Por el honor y por quienes lo guardan." }, { "Bebamos por este instante." },
    { "Por la palabra dada." }, { "Que este trago te temple el ánimo.", "froid", nil, "froid", w = 2 }, { "Por la sombra y el agua fresca.", "chaud", nil, "chaud", w = 2 },
    { "Por una noche sin sobresaltos.", "nuit" }, { "Por nuestro estandarte.", "guilde", nil, nil, w = 2 },
} },
battle = {
acts = {
    { "desenvaina su arma y saluda con ella a {cible}", nil, nil, "main" }, { "se cuadra al lado de {cible}", nil, "monte", "corps", weak = true },
    { "se lleva el puño al pecho mirando a {cible}", nil, nil, "main yeux" }, { "hace a {cible} un grave gesto de cabeza", nil, nil, "tete", weak = true },
    { "se pone por delante de {cible}", nil, "monte aguerri", "corps" }, { "posa la mano en el hombro de {cible} para darle ánimo", nil, "monte trophaut aguerri", "main contact" },
    { "estrecha el antebrazo de {cible} antes del choque", nil, "monte", "main contact" },
},
manners = {
    { "con expresión grave", nil, nil, "mine" }, { "con la mirada fija al frente", nil, nil, "yeux" }, { "ciñéndose el cinto", nil, nil, "main" },
    { "respirando hondo", nil, "moimort", "corps" }, { "en completo silencio", nil, nil, "voix", mute = true },
},
speech = {
    { "Lucharé a tu lado." }, { "Que el valor no nos abandone." }, { "Mantengamos la unión." }, { "Mi arma está a tu servicio." },
    { "Sin temor." }, { "Con honor, hasta el final." }, { "Que nadie quede atrás." }, { "Yo abriré la marcha.", nil, "aguerri mage pretre demoniste" },
    { "Aguarda mi señal.", nil, "aguerri" }, { "Guarda mi costado y yo guardaré el tuyo." }, { "Hoy se verá de qué estamos hechos.", nil, "nuit" }, { "Con firmeza." },
    { "Si caigo, sigue adelante." }, { "Cuenta conmigo." }, { "Que la Luz guíe nuestro brazo.", "paladin moipaladin", nil, nil, w = 2 },
    { "Permanece cerca de mí.", "jeune", nil, nil, w = 2 }, { "Tu experiencia nos guiará.", "aguerri", nil, nil, w = 2 }, { "Confío en tus cuidados.", "soigneur", nil, nil, w = 2 },
    { "Que tus sortilegios sean certeros.", "mage", nil, nil, w = 2 }, { "Por nuestro estandarte.", "guilde", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "saluda a {cible} con su arma", nil, nil, "main" }, { "inclina la frente ante {cible} en señal de estima", nil, nil, "tete" },
    { "envaina su arma y se vuelve hacia {cible}", nil, nil, "main corps", weak = true }, { "estrecha la mano de {cible} con gravedad", nil, "monte", "main contact" },
    { "se cerciora con la mirada de que {cible} sigue en pie", nil, nil, "yeux", weak = true }, { "rinde homenaje a {cible} con la mano en el pecho", nil, nil, "main" },
    { "dedica a {cible} una sonrisa serena", nil, nil, "mine" },
},
manners = {
    { "recobrando el aliento", nil, "moimort", "voix" }, { "con alivio en el rostro", nil, nil, "mine" }, { "sin vanagloria alguna", nil, nil, "mine" },
    { "quitándose el polvo de la ropa", nil, nil, "main" }, { "con paso cansado", nil, "monte", "corps" },
},
speech = {
    { "Ha sido un honor." }, { "Has combatido bien." }, { "La jornada es nuestra." }, { "¿Estás {ileso|ilesa}?" }, { "Ya podemos respirar.", nil, "moimort" },
    { "No habrá sido en vano." }, { "Luchar a tu lado es un privilegio." }, { "Demos gracias por seguir en pie." }, { "Que descansen los caídos." },
    { "Has mostrado gran temple." }, { "Nuestros mayores estarían orgullosos." }, { "Tomemos aliento.", nil, "moimort" }, { "Bien está lo que bien acaba." },
    { "Sin ti, otro gallo habría cantado." }, { "La Luz ha estado con nosotros.", "paladin moipaladin", nil, nil, w = 2 },
    { "Tus cuidados nos han sostenido.", "soigneur", nil, nil, w = 2 }, { "Has crecido ante mis ojos.", "jeune", "inconnu", nil, w = 2 }, { "He aprendido mucho al verte.", "aguerri", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "se inclina con gratitud ante {cible}", nil, "monte", "corps" }, { "agradece el gesto a {cible} con la mano en el pecho", nil, nil, "main" },
    { "da las gracias a {cible} con una inclinación de cabeza", nil, nil, "tete" }, { "estrecha la mano de {cible} entre las suyas", nil, "monte", "main contact" },
    { "dirige a {cible} una mirada agradecida", nil, nil, "yeux" }, { "expresa su gratitud a {cible}", nil, nil, "voix", weak = true },
    { "se vuelve hacia {cible} con emoción contenida", nil, nil, "mine", weak = true },
},
manners = {
    { "con toda sinceridad", nil, nil, "voix" }, { "con una cálida sonrisa", nil, "moimort", "mine" }, { "sin escatimar cortesía", nil, nil, "corps" },
    { "con visible respeto", nil, nil, "mine" }, { "sin necesidad de palabras", nil, nil, "voix", mute = true },
},
speech = {
    { "Te doy las gracias." }, { "Estoy en deuda contigo." }, { "No olvidaré tu gentileza." }, { "Eres muy {generoso|generosa}." }, { "Que la fortuna te lo devuelva." },
    { "Gracias de todo corazón.", nil, "moimort" }, { "Has obrado con nobleza." }, { "Cuenta conmigo cuando lo precises." }, { "Mi gratitud te acompaña." },
    { "No sé cómo corresponderte." }, { "Un gesto así honra a quien lo hace." }, { "Te estoy muy [agradecido|agradecida]." }, { "Ojalá pueda devolverte el favor." },
    { "Tienes mi respeto y mi gratitud." }, { "Gracias por tu hospitalidad.", "aubergiste", nil, nil, w = 4 }, { "Gracias. Es una labor admirable.", "forgeron", nil, nil, w = 4 },
    { "Gracias por tus buenos oficios.", "marchand", nil, nil, w = 4 }, { "Gracias por velar por todos.", "garde", nil, nil, w = 4 }, { "Gracias por tus enseñanzas.", "maitre", nil, nil, w = 4 },
    { "Gracias por cuidar tan bien de las bestias.", "ecurie", nil, nil, w = 4 }, { "Gracias por custodiar mis bienes.", "banquier", nil, nil, w = 4 }, { "Gracias. Buena pesca tengas.", "pecheur", nil, nil, w = 4 },
} },
farewell = {
acts = {
    { "se despide de {cible} con una reverencia", nil, "monte", "corps" }, { "se despide de {cible} con una inclinación de cabeza", nil, nil, "tete" },
    { "alza la mano para despedir a {cible}", nil, nil, "main" }, { "saluda a {cible} una última vez y se aleja", nil, "monte", "corps main depart", mute = true },
    { "estrecha el antebrazo de {cible} a modo de adiós", nil, "monte", "main contact" }, { "se cubre con la capa y se despide de {cible}", "dehors", "monte", "main", w = 2 },
    { "se despide de {cible} desde su montura", "monte", nil, "corps", w = 3 }, { "se aparta cortésmente de {cible}", nil, "monte", "corps", weak = true },
},
manners = {
    { "con cierta melancolía", nil, nil, "mine" }, { "sin apresurar la despedida", nil, nil, "corps" }, { "volviendo una vez la vista", nil, nil, "yeux", mute = true, after = "depart" },
    { "con la mano sobre el pecho", nil, nil, "main" },
},
speech = {
    { "Hasta que volvamos a vernos." }, { "Que tu camino sea seguro.", nil, "pnj" }, { "Ve en paz.", nil, "pnj" }, { "Cuídate mucho." }, { "Ha sido un placer." },
    { "Que la fortuna guíe tus pasos.", nil, "pnj" }, { "No tardes en volver.", nil, "pnj" }, { "Debo partir." }, { "Guardaré memoria de este encuentro." },
    { "Que nada te falte." }, { "Adiós, y gracias por tu compañía." }, { "Mis mejores deseos te acompañan." }, { "El deber me llama." }, { "Que tengas un buen descanso.", "nuit" },
    { "Que la noche te sea tranquila.", "soir" }, { "Abrígate bien.", "froid", nil, "froid", w = 2 }, { "No te demores en estas tierras.", "sombre", "pnj", nil, w = 3 },
    { "Que la Luz te guarde.", "paladin moipaladin", nil, nil, w = 2 }, { "Queda con bien.", "pnj" }, { "Que te vaya bien en tu oficio.", "comptoir" },
} },
} }

---------------------------------------------------------------- Mysterious: greetings, introductions, townsfolk

P.mysterious = {
acts = {
    { "observa con atención a {cible}", nil, nil, "yeux", weak = true },
    { "inclina apenas la cabeza ante {cible}", nil, nil, "tete" },
    { "traza en el aire un signo leve ante {cible}", nil, nil, "main" },
    { "saluda a {cible} con dos dedos sobre los labios", nil, nil, "main" },
    { "clava la mirada en {cible}", nil, "ami", "yeux", weak = true },
    { "sale de las sombras junto a {cible}", "nuit", "monte auberge", "corps", weak = true, w = 2 },
    { "aparece sin ruido al lado de {cible}", nil, "monte moitauren", "corps", weak = true },
    { "dedica a {cible} una sonrisa enigmática", nil, nil, "mine" },
    { "se toca la frente al ver a {cible}", nil, nil, "main" },
    { "susurra un saludo a {cible}", nil, nil, "voix", mute = true },
    { "asiente como si llevara rato esperando a {cible}", nil, nil, "tete" },
    { "contempla largamente a {cible}", "inconnu", "pnj", "yeux", weak = true },
    { "alza despacio una mano hacia {cible}", nil, nil, "main" },
    { "se detiene un instante ante {cible}", nil, "monte", "corps", weak = true },
    { "mira por encima del hombro antes de saludar a {cible}", nil, nil, "tete yeux" },
    { "hace sitio en su mesa a {cible} sin levantar la vista", "auberge", "pnj monte", "main yeux", w = 2 },
    { "gira lentamente su copa mientras observa a {cible}", "auberge", "pnj", "main chope", weak = true, w = 2 },
    { "refrena su montura y observa a {cible}", "monte", nil, "corps yeux", weak = true, w = 3 },
    { "saluda a {cible} desde lo alto de su montura con un leve ademán", "monte", nil, "main", w = 2 },
    { "deja una moneda sobre el mostrador y mira a {cible}", "comptoir", nil, "main yeux", weak = true, w = 2 },
    { "esboza ante {cible} una reverencia apenas visible", nil, "monte", "corps" },
    { "tiende a {cible} una mano enguantada", "present", "monte", "main contact" },
},
manners = {
    { "sin despegar los labios", nil, nil, "voix", mute = true }, { "con una media sonrisa", nil, nil, "mine" }, { "sin parpadear", nil, nil, "yeux" },
    { "como quien sabe más de lo que dice", nil, nil, "mine" }, { "ocultando el rostro a medias", nil, "present", "tete" },
    { "vigilando los alrededores", nil, nil, "yeux" }, { "con las manos a la espalda", nil, "monte", "main" },
    { "envolviéndose en su capa", "froid", "moimort", "froid main", w = 2 }, { "sin que el calor parezca importarle", "chaud", nil, "chaud", w = 2 },
    { "apartándose de la luz", "nuit", nil, "corps", w = 2 }, { "dando vueltas a una moneda entre los dedos", nil, "monte", "main" },
    { "sin apartarse de su rincón", "auberge", nil, "corps", w = 2 }, { "desde lo alto de su silla", "monte", nil, "corps", w = 2 },
    { "con la mirada perdida más allá", nil, nil, "yeux" },
    { "y deja caer", nil, nil, "voix", voiced = true, quiet = true }, { "y dice con aire de misterio", nil, nil, "voix", voiced = true },
    { "y pregunta con intención", nil, nil, "voix", voiced = true, asks = true },
},
speech = {
    { "{salutation}. O eso dicen.", nil, "present" }, { "Sabía que nos encontraríamos." }, { "Las casualidades no existen." }, { "Te esperaba.", "connu" },
    { "Tu rostro me es desconocido. De momento.", "inconnu" }, { "Traes polvo de muy lejos.", "inconnu dehors", "pnj" }, { "Todos guardamos algo. ¿Tú qué guardas?", "inconnu" },
    { "Otra vez tú. Interesante.", "connu", "ami" }, { "Has cambiado. O he cambiado yo.", "connu" }, { "El hilo vuelve a anudarse.", "connu" },
    { "Los buenos secretos se comparten entre pocos.", "ami" }, { "Soñé con este encuentro. No preguntes.", "ami" }, { "Me preguntaba cuándo volveríamos a vernos.", "ami" },
    { "La mañana revela lo que la noche esconde.", "matin" }, { "A estas horas solo velan los que tienen motivos.", "nuit" }, { "Las sombras ya se alargan.", "soir" },
    { "El frío conserva bien los secretos.", "froid", nil, "froid", w = 2 }, { "La arena no olvida ninguna huella.", "chaud dehors", nil, "chaud", w = 2 },
    { "Aquí los muertos escuchan.", "sombre", nil, nil, w = 3 }, { "Los árboles tienen memoria.", "foret dehors", nil, nil, w = 2 },
    { "Las paredes oyen. Habla bajo.", "auberge" }, { "En la ciudad todo se compra, hasta el silencio.", "ville" }, { "No todos los caminos figuran en los mapas.", "dehors" },
    { "La piedra calla, pero recuerda.", "nain", "pnj", nil, w = 2 }, { "Tus engranajes no lo explican todo.", "gnome", "moignome pnj", nil, w = 2 },
    { "La luna te cuenta sus secretos.", "elfe", "pnj", nil, w = 2 }, { "Tu gente vive deprisa. Se le escapan cosas.", "humain", "moihumain pnj" },
    { "Tras tanta furia hay algo que vigila.", "orc", "moiorc pnj", nil, w = 2 }, { "Tus loas cuchichean.", "troll", "pnj", nil, w = 2 },
    { "El viento de las llanuras habla de ti.", "tauren", "pnj", nil, w = 2 }, { "Tú has visto el otro lado.", "mort", "moimort", nil, w = 3 },
    { "Dicen que el cielo cuenta cosas a los tuyos.", "eolide", "moieolide pnj", nil, w = 2 },
    { "Lo arcano siempre pide algo a cambio.", "mage", "pnj", nil, w = 2 }, { "Tu sombra no va sola.", "demoniste", nil, nil, w = 2 },
    { "Pisas con mucho cuidado. Haces bien.", "voleur", nil, nil, w = 2 }, { "Rezas por otros. ¿Quién reza por ti?", "pretre", nil, nil, w = 2 },
    { "Tu acero tiene historias que no cuentas.", "guerrier", "pnj", nil, w = 2 }, { "Las bestias ven lo que otros no.", "chasseur", nil, nil, w = 2 },
    { "Aún no sabes lo que te aguarda.", "jeune", "pnj", nil, w = 2 }, { "Ojos como los tuyos han visto demasiado.", "aguerri", nil, nil, w = 2 },
    { "Un mismo emblema, distintos secretos.", "guilde", nil, nil, w = 2 }, { "Reconozco una mano que sana.", "soigneur", "pnj", nil, w = 2 },
    { "Sirve algo oscuro y sin preguntas.", "aubergiste", nil, "chope", w = 4 }, { "¿Quién ha pasado por aquí esta noche?", "aubergiste nuit", nil, nil, w = 3 },
    { "El fuego de tu fragua dice cosas.", "forgeron", nil, nil, w = 4 }, { "Busco algo que no está a la vista.", "marchand", nil, nil, w = 4 },
    { "¿Qué has visto que no hayas contado?", "garde", nil, nil, w = 4 }, { "Tus bestias saben quién va y quién viene.", "ecurie", nil, nil, w = 3 },
    { "Enséñame lo que no está escrito.", "maitre", nil, nil, w = 4 }, { "Bajo el agua hay más que peces.", "pecheur", nil, nil, w = 4 }, { "Hay cosas que solo se confían a un cofre bien cerrado.", "banquier", nil, nil, w = 4 },
    { "No me has visto, si alguien pregunta.", "pnj" }, { "¿Qué se rumorea?", "pnj" }, { "Vengo por una respuesta, quizá por dos.", "pnj" },
    { "Sabes escuchar. Se nota.", "pnj" }, { "Este lugar guarda más de lo que enseña.", "pnj" }, { "Tu silencio vale tanto como tu mercancía.", "pnj bienvu marchand" },
    { "Las noticias corren. Algunas cojean.", "pnj" }, { "Hablemos sin que nadie escuche.", "pnj" },
    { "Puedes llamarme {moi}.", "present" }, { "{moi}. No hace falta que sepas más.", "present" }, { "Hoy respondo al nombre de {moi}.", "present", "nuit" },
    { "{moi}. Recuérdalo, o no.", "present" }, { "Mi nombre es {moi}. El resto, ya lo irás sabiendo.", "present" }, { "{moi}. Aunque algo me dice que ya lo sabías.", "present" },
    { "Me llaman {moi}, entre otras cosas.", "present" }, { "{moi}. Ahora me debes el tuyo.", "present" },
},
gestures = {
friend = {
acts = {
    { "se acerca a {cible} como si el tiempo no hubiera pasado", nil, "monte", "corps", weak = true }, { "toca con dos dedos el brazo de {cible}", nil, "monte trophaut", "main contact" },
    { "sonríe apenas al reconocer a {cible}", nil, nil, "mine", weak = true }, { "sale al encuentro de {cible}", nil, "monte", "corps", weak = true },
    { "saluda a {cible} con un antiguo ademán", nil, nil, "main" }, { "aparta una silla para {cible}", "auberge", "monte", "main", w = 2 },
    { "abraza brevemente a {cible}", nil, "monte trophaut", "main contact" }, { "saluda a {cible} con un asentimiento cómplice", nil, nil, "tete" },
},
manners = {
    { "sin mostrar sorpresa", nil, nil, "mine" }, { "con un brillo en la mirada", nil, nil, "yeux" }, { "tras una larga pausa", nil, nil, "corps" },
    { "sin decir palabra", nil, nil, "voix", mute = true },
},
speech = {
    { "Sabía que volverías." }, { "Las piedras ya me avisaron." }, { "Has tardado justo lo necesario." }, { "Volver es un arte, y lo dominas." },
    { "Guardé tu secreto." }, { "No todo el que se va regresa." }, { "Era hoy. Lo sabía.", nil, "nuit" }, { "¿Qué has visto ahí fuera?" },
    { "Seguimos donde lo dejamos." }, { "Hay cosas que solo puedo contarte a ti." }, { "El mundo ha dado muchas vueltas." },
    { "Me alegro de verte. No se lo digas a nadie." }, { "Siéntate. La historia es larga.", "auberge", "monte", nil, w = 2 }, { "Ni la muerte te retiene, por lo que veo.", "mort", nil, nil, w = 2 },
    { "Tu sombra te ha delatado." }, { "Lo pendiente sigue pendiente." },
} },
toast = {
acts = {
    { "alza su copa a media altura hacia {cible}", nil, nil, "main chope" }, { "roza con su jarra la de {cible}", nil, "monte", "main chope" },
    { "desliza una copa llena hasta {cible}", "auberge", "monte", "main chope" }, { "bebe sin dejar de mirar a {cible}", nil, nil, "main chope yeux bu", mute = true },
    { "vierte unas gotas en el suelo y ofrece el resto a {cible}", nil, "monte", "main chope" }, { "tiende a {cible} un frasco sin etiqueta", nil, nil, "main chope" },
    { "levanta el vaso hacia {cible}", nil, nil, "main chope" },
},
manners = {
    { "con una sonrisa fugaz", nil, nil, "mine" }, { "con mucha parsimonia", nil, nil, "corps" }, { "sin hacer ruido alguno", nil, nil, "voix", mute = true },
    { "mirando de soslayo", nil, nil, "yeux" },
},
speech = {
    { "Por lo que no se puede nombrar." }, { "Por los secretos bien guardados." }, { "Por los que miran sin ser vistos." }, { "Que lo que se diga aquí, aquí se quede." },
    { "Por las deudas que nadie ha escrito." }, { "Por los ausentes. Algunos escuchan." }, { "Bebe. Hay preguntas que sobran." }, { "Por la puerta que aún no hemos abierto." },
    { "Por el próximo encuentro, sea donde sea." }, { "Que la mala suerte mire hacia otro lado." }, { "Por lo que vendrá." }, { "Salud, mientras dure." },
    { "Por los nombres que ya no se pronuncian." }, { "Al apurar el trago llegan las respuestas." }, { "Por la noche, que todo lo tapa.", nil, "matin jour" },
    { "Contra el frío, y contra otras cosas.", "froid", nil, "froid", w = 2 }, { "Este vino desata lenguas. Cuidado.", "auberge" }, { "Por el emblema que nos une.", "guilde", nil, nil, w = 2 },
} },
battle = {
acts = {
    { "susurra algo a {cible}", nil, "monte trophaut", "voix contact", mute = true }, { "se desliza hasta ponerse junto a {cible}", nil, "monte", "corps", weak = true },
    { "traza un signo de protección hacia {cible}", nil, nil, "main" }, { "intercambia con {cible} una mirada que lo dice todo", nil, nil, "yeux voix", mute = true },
    { "prepara el arma sin ruido y hace una seña a {cible}", nil, nil, "main" }, { "se lleva un dedo a los labios mirando a {cible}", nil, nil, "main", mute = true },
    { "asiente lentamente hacia {cible}", nil, nil, "tete", weak = true },
},
manners = {
    { "con calma inquietante", nil, nil, "mine" }, { "sin perder de vista las sombras", nil, nil, "yeux" }, { "encapuchándose", nil, "moitauren", "tete" },
    { "sin hacer el menor ruido", "dehors", "monte", "corps voix", quiet = true },
},
speech = {
    { "Ya sé cómo acaba esto." }, { "Que no nos oigan llegar." }, { "Hoy alguien descubrirá algo.", nil, "nuit" }, { "Observa antes de golpear." },
    { "No todo es lo que parece ahí delante." }, { "La paciencia también es un arma." }, { "Estaré donde menos se espere." }, { "Silencio." },
    { "El destino aún no se ha decidido." }, { "Si ves mi sombra, no temas." }, { "Que ignoren quiénes somos hasta el final." }, { "Calma. Todo llega." },
    { "Cuida tu espalda. Yo vigilo las sombras." }, { "Los presagios son buenos. Casi todos." }, { "No preguntes cómo lo sé: saldremos de esta." },
    { "Sigue mis pasos.", "jeune", nil, nil, w = 2 }, { "Tú conoces este juego mejor que nadie.", "aguerri", nil, nil, w = 2 }, { "Que tu demonio guarde silencio.", "demoniste", nil, nil, w = 2 },
    { "Prepara tus hechizos.", "mage", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "limpia despacio su arma y mira a {cible}", nil, nil, "main", weak = true }, { "hace a {cible} una seña de aprobación", nil, nil, "main" },
    { "contempla un momento a {cible}", nil, nil, "yeux", weak = true }, { "inclina la cabeza con respeto ante {cible}", nil, nil, "tete" },
    { "sonríe de lado a {cible}", nil, nil, "mine" }, { "vuelve a la penumbra tras saludar a {cible}", "nuit", "monte", "corps depart", mute = true, w = 2 },
    { "roza el hombro de {cible} al pasar", nil, "monte trophaut", "main contact" },
},
manners = {
    { "como si nada hubiera ocurrido", nil, nil, "mine" }, { "sin alardes", nil, nil, "corps" }, { "escrutando aún los alrededores", nil, nil, "yeux" },
    { "con un suspiro casi imperceptible", nil, nil, "voix" },
},
speech = {
    { "Estaba escrito." }, { "Algunos no esperaban este final." }, { "Has visto cosas. Guárdalas." }, { "Esto apenas comienza." }, { "La suerte tenía una deuda con nosotros." },
    { "No cantes victoria muy alto." }, { "Lo has hecho mejor de lo que anunciaban los signos." }, { "Recuerda lo que has visto." }, { "Otra historia que no contaremos." },
    { "¿Lo has notado? Algo nos miraba." }, { "Todo llega a quien sabe esperar." }, { "El silencio que queda es el mejor premio." }, { "Seguimos aquí. Curioso." },
    { "Borremos nuestras huellas.", "dehors" }, { "Tienes más temple del que enseñas." }, { "Tu demonio disfrutó demasiado.", "demoniste", nil, nil, w = 2 },
    { "Tus manos han burlado a la muerte.", "soigneur", nil, nil, w = 2 }, { "Ni tu sombra hizo ruido.", "voleur", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "inclina la cabeza ante {cible} en señal de gratitud", nil, nil, "tete" }, { "se toca el pecho mirando a {cible}", nil, nil, "main yeux", weak = true },
    { "esboza ante {cible} una de sus escasas sonrisas", nil, nil, "mine", weak = true }, { "agradece el favor a {cible} con un leve ademán", nil, nil, "main" },
    { "susurra las gracias a {cible}", nil, nil, "voix", mute = true }, { "hace una breve reverencia a {cible}", nil, "monte", "corps" },
    { "roza la mano de {cible} con un gesto agradecido", nil, "monte", "main contact" },
},
manners = {
    { "sin explicar nada", nil, nil, "mine" }, { "con la mirada baja", nil, nil, "yeux" }, { "tomándose su tiempo", nil, nil, "corps" }, 
},
speech = {
    { "No lo olvidaré. Nunca olvido." }, { "Algún día sabrás cuánto ha valido." }, { "Gracias. Queda anotado." }, { "Te debo algo, y yo pago." },
    { "Pocos habrían hecho lo mismo." }, { "Gracias. Que quede entre nosotros." }, { "Los favores vuelven. Ya verás." }, { "No esperaba esto de nadie." },
    { "Gracias. Tus motivos son cosa tuya." }, { "La balanza se inclina a tu favor." }, { "Cuando lo necesites, lo sabré." }, { "Una deuda más, y de las buenas." },
    { "Has hecho más de lo que crees." }, { "Gracias. No pregunto cómo lo haces." }, { "Gracias. Esta taberna guarda bien sus secretos.", "aubergiste auberge", nil, nil, w = 4 },
    { "Gracias. Tu hierro no miente.", "forgeron", nil, nil, w = 4 }, { "Gracias. Y tú no me has visto.", "pnj" }, { "Gracias. Sabes dónde hallar lo raro.", "marchand", nil, nil, w = 4 },
    { "Gracias por vigilar lo que otros no ven.", "garde", nil, nil, w = 4 }, { "Gracias por compartir lo que pocos saben.", "maitre", nil, nil, w = 4 },
} },
farewell = {
acts = {
    { "se pierde entre las sombras tras mirar a {cible}", "nuit", "monte auberge", "corps depart yeux", mute = true, w = 2 }, { "se despide de {cible} con un leve gesto", nil, nil, "main" },
    { "se echa la capucha y se aleja de {cible}", nil, "monte moitauren", "tete depart", mute = true }, { "inclina la cabeza ante {cible} a modo de adiós", nil, nil, "tete" },
    { "da un paso atrás y se despide de {cible}", nil, "monte", "corps" }, { "se aleja de {cible} tras una última mirada", nil, nil, "yeux depart", mute = true },
    { "se despide de {cible} desde la silla", "monte", nil, "corps", w = 3 }, { "apura su copa y se despide de {cible}", "auberge", "monte pnj", "main chope", w = 2 },
},
manners = {
    { "sin volver la vista", nil, nil, "yeux", mute = true, after = "depart" }, { "con aire enigmático", nil, nil, "mine" }, { "tan en silencio como llegó", nil, nil, "voix", mute = true },
    { "ajustándose los guantes", nil, nil, "main" },
},
speech = {
    { "Nos veremos antes de lo que crees." }, { "Cuidado con lo que persigues." }, { "No me busques. Ya te encontraré." }, { "Hasta que nuestros hilos vuelvan a cruzarse." },
    { "No estuve aquí." }, { "Guarda bien lo que sabes." }, { "El camino me reclama." }, { "Mira atrás de vez en cuando.", "dehors", "pnj" },
    { "La noche tiene oídos. Adiós.", "nuit" }, { "Algo me espera. Adiós." }, { "Que tus sueños sean tranquilos. Si puedes.", nil, "mort matin jour" }, { "Volveré cuando haga falta." },
    { "Lo dicho, dicho está." }, { "Que las sombras te ignoren." }, { "Desconfía de los atajos.", "dehors", "pnj" }, { "Adiós. O algo parecido." },
    { "No te quedes mucho por aquí.", "sombre", "pnj", nil, w = 3 }, { "Vigila lo que se te confía.", "comptoir" }, { "Que tu guardia sea aburrida.", "garde", nil, nil, w = 3 },
} },
} }

---------------------------------------------------------------- Jovial: greetings, introductions, townsfolk

P.jovial = {
acts = {
    { "saluda alegremente a {cible} con la mano", nil, nil, "main" },
    { "dedica a {cible} una sonrisa de oreja a oreja", nil, nil, "mine" },
    { "guiña un ojo a {cible}", nil, nil, "yeux" },
    { "hace a {cible} una reverencia exageradísima", nil, "monte", "corps" },
    { "agita los dos brazos para llamar a {cible}", nil, nil, "main", weak = true },
    { "se quita un sombrero imaginario ante {cible}", nil, nil, "main tete" },
    { "se acerca a {cible} dando saltitos", nil, "monte moitauren moimort pnj moiorc", "corps", weak = true },
    { "asoma la cabeza junto a {cible}", nil, "monte trophaut", "tete corps", weak = true },
    { "tararea un saludo para {cible}", nil, nil, "voix", mute = true },
    { "da un toquecito en el hombro a {cible}", nil, "monte trophaut pnj", "main contact", weak = true },
    { "choca la mano con {cible}", "connu", "monte trophaut pnj", "main contact" },
    { "se planta ante {cible} con los brazos en jarras", nil, "monte", "corps main", weak = true },
    { "saluda a {cible} como si fueran viejos conocidos", nil, "ami", "voix" },
    { "alza su jarra hacia {cible}", "auberge", nil, "main chope", w = 2 },
    { "palmea el banco para invitar a {cible}", "auberge", "pnj monte", "main", w = 2 },
    { "hace caracolear su montura ante {cible}", "monte", nil, "corps", weak = true, w = 3 },
    { "saluda con grandes aspavientos a {cible} desde la silla", "monte", nil, "main", w = 2 },
    { "se asoma por encima del mostrador para saludar a {cible}", "comptoir", "monte moipetit", "corps", w = 2 },
    { "tiende la mano a {cible} con mucho entusiasmo", "present", "monte", "main contact" },
    { "se señala el pecho ante {cible}", "present", nil, "main", weak = true },
},
manners = {
    { "de muy buen humor", nil, nil, "mine" }, { "sin dejar de sonreír", nil, nil, "mine" }, { "con los ojos chispeantes", nil, "moimort", "yeux" },
    { "casi tropezando", nil, "monte", "corps" }, { "silbando entre dientes", nil, nil, "voix", mute = true },
    { "conteniendo la risa", nil, nil, "voix mine" }, { "como si fuera día de fiesta", nil, nil, "mine" },
    { "tiritando con mucho teatro", "froid", "moimort", "froid corps", w = 2 }, { "abanicándose con la mano", "chaud", "moimort", "chaud main", w = 2 },
    { "desperezándose a gusto", "matin", "monte moimort", "corps", w = 2 }, { "con ojos de sueño", "nuit", "moimort", "yeux", w = 2 },
    { "con la boca medio llena", "auberge", "moimort", "chope", w = 2, mute = true }, { "rebotando en la silla", "monte", nil, "corps", w = 2 },
    { "de puntillas para parecer más alto", "moipetit moihomme grand", "monte", "corps", w = 2 }, { "de puntillas para parecer más alta", "moipetit moifemme grand", "monte", "corps", w = 2 },
    { "y suelta con una carcajada", nil, nil, "voix", voiced = true }, { "y anuncia a los cuatro vientos", nil, "nuit", "voix", voiced = true },
    { "y canturrea", nil, nil, "voix", voiced = true },
},
speech = {
    { "¡{salutation}!", nil, "present" }, { "{salutation}. ¡Qué buena cara traes!" }, { "¡Hola, hola!" }, { "¡Vaya, gente nueva!", "inconnu" },
    { "No muerdo. Bueno, casi nunca.", "inconnu" }, { "Tienes pinta de saber reír. ¿Acierto?", "inconnu" }, { "¿Te has perdido? Yo me pierdo de maravilla.", "inconnu dehors" },
    { "¡Pero si eres tú!", "connu" }, { "¡Qué pequeño es el mundo!", "connu", "moipetit" }, { "Justo pensaba en ti. O en comida.", "connu" }, { "¿Qué tal te va la vida?", "connu" },
    { "¡Que alguien avise a los bardos!", "ami" }, { "Ya echaba en falta tu cara.", "ami" },
    { "¡Arriba, que ya ha cantado el gallo!", "matin" }, { "Trasnochando, ¿eh? Yo también.", "nuit" }, { "¡Hora de cenar, digo yo!", "soir" },
    { "Se me están congelando hasta las ideas.", "froid", "moimort", "froid", w = 2 }, { "Me derrito. Si acabo [hecho|hecha] un charco, recógeme.", "chaud", "moimort", "chaud", w = 2 },
    { "Qué sitio tan alegre. Casi me dan ganas de quedarme.", "sombre", nil, nil, w = 3 }, { "¡Qué bien sienta el aire libre!", "dehors jour", "sombre froid chaud" },
    { "¡Aquí dentro huele a gloria!", "auberge" }, { "¡Cuánto gentío! Me encanta.", "ville", "nuit comptoir" }, { "Ven, que aún queda sitio y algo de guiso.", "auberge", "pnj", "chope", w = 2 },
    { "¡{Un enano|Una enana}! Ahora sí que hay fiesta.", "nain", "moinain pnj", nil, w = 2 }, { "¡{Primo|Prima}! ¡Cuánto bueno por aquí!", "nain moinain", nil, nil, w = 2 },
    { "¿Eso que humea es tu último invento?", "gnome", "moignome pnj", nil, w = 2 }, { "Sonríe, que mil años dan para mucho.", "elfe", "moielfe pnj", nil, w = 2 },
    { "Los tuyos siempre tienen buenas canciones.", "humain", "moihumain pnj" }, { "¡Vaya brazos! Contigo no me peleo.", "orc", "pnj", nil, w = 2 },
    { "¡Qué colmillos tan bien peinados!", "troll", "moitroll pnj", nil, w = 2 }, { "A tu lado siempre hay sombra.", "tauren", "moitauren pnj", nil, w = 2 },
    { "Se te ve muy {vivo|viva}. Más o menos.", "mort", "moimort pnj", nil, w = 2 }, { "¿Allá arriba también se come bien?", "eolide", "moieolide pnj", nil, w = 2 },
    { "Nada de ovejas sin avisar, ¿eh?", "mage", nil, nil, w = 3 }, { "Vigilo mi bolsa, pero con cariño.", "voleur", nil, nil, w = 2 }, { "¿Tu demonio también saluda?", "demoniste", nil, nil, w = 2 },
    { "¿Se le puede rascar la barriga a tu fiera?", "chasseur", nil, nil, w = 2 }, { "Con tanta chapa brillas como el sol.", "maille", "pnj" }, { "Si me caigo, ¿me recoges tú?", "soigneur", nil, nil, w = 2 },
    { "¡Ánimo, que todos hemos empezado así!", "jeune", "pnj", nil, w = 2 }, 
    { "¡De los nuestros! Esto hay que celebrarlo.", "guilde", nil, nil, w = 2 },
    { "¡Lo mejor de la casa! O lo más barato.", "aubergiste", nil, "chope", w = 4 }, { "¿Tienes una cama que no muerda?", "aubergiste soir", nil, nil, w = 3 },
    { "¡Cómo cantas con ese martillo!", "forgeron", nil, nil, w = 4 }, { "Enséñame lo más bonito y lo menos caro.", "marchand", nil, nil, w = 4 },
    { "¿Algún peligro? ¿Alguno pequeñito?", "garde", nil, nil, w = 4 }, { "¿Puedo acariciar a las bestias?", "ecurie", nil, nil, w = 4 }, { "Vengo a aprender. Con paciencia, por favor.", "maitre", nil, nil, w = 4 },
    { "¿Pican, o solo disimulas?", "pecheur", nil, nil, w = 4 }, { "¿Ha tenido crías mi oro?", "banquier", nil, nil, w = 4 },
    { "¡Traigo mi mejor cara!", "pnj" }, { "¿Qué hay de bueno?", "pnj" }, { "¡Aquí me tienes otra vez!", "pnj bienvu" }, { "Vengo a alegrarte la jornada.", "pnj" },
    { "¿Tienes un ratito para una cara simpática?", "pnj" }, { "Si hay chismes, soy todo oídos.", "pnj" }, { "¡Qué ordenado lo tienes todo!", "comptoir" },
    { "Prometo no romper nada.", "pnj" }, { "¿Cómo marcha el día?", "pnj jour" },
    { "¡Soy {moi}! No hay otro igual.", "present moihomme" }, { "¡Soy {moi}! No hay otra igual.", "present moifemme" }, { "{moi}, para servirte y para reírnos.", "present" },
    { "Me llamo {moi}. No se admiten reclamaciones.", "present" }, { "{moi}. Si lo olvidas, te lo canto.", "present" }, { "Apunta: {moi}. Con cariño, si puede ser.", "present" },
    { "Soy {moi}, y vengo con buenas intenciones.", "present" }, { "{moi}. ¡Ya tienes una amistad nueva!", "present" }, { "{moi}. La primera ronda la jugamos a los dados.", "present auberge", nil, "chope" },
},
gestures = {
friend = {
acts = {
    { "se lanza a abrazar a {cible}", nil, "monte trophaut", "main contact" }, { "corre hacia {cible} con los brazos abiertos", nil, "monte", "corps main" },
    { "levanta en volandas a {cible}", nil, "monte grand moipetit moignome", "main corps contact" }, { "da brincos de alegría al ver a {cible}", nil, "monte moitauren moiorc", "corps" },
    { "suelta un grito de júbilo al ver a {cible}", nil, "moimort moitauren", "voix", weak = true }, { "se frota los ojos sin dar crédito al ver a {cible}", nil, nil, "yeux", weak = true },
    { "arrastra a {cible} hasta la mesa más cercana", "auberge", "monte", "main contact", w = 2 }, { "trota en su montura hasta {cible}", "monte", nil, "corps", w = 2 },
},
manners = {
    { "a punto de soltar la lagrimita", nil, "moimort moiorc moitauren", "yeux" }, { "con una sonrisa enorme", nil, nil, "mine" }, { "armando un alboroto", nil, nil, "voix" },
    { "casi sin aliento", nil, "moimort", "corps" }, { "sin querer soltarse", nil, nil, "main", after = "contact" },
},
speech = {
    { "¡Has vuelto!" }, { "¡Mira quién asoma!" }, { "¡Qué alegría más grande!" }, { "¡Creí que ya no querías saber nada de mí!" }, { "Cuéntamelo todo, con pelos y señales." },
    { "¡Te he guardado las mejores bromas!" }, { "Esto pide fiesta." }, { "¡Casi te he echado de menos! Bueno, sin casi." }, { "¡Estás de una pieza!", nil, "mort" },
    { "¿Me has traído algo? Es broma. ¿O no?" }, { "¡Dichosos los ojos!" }, { "Ya tengo con quién reírme." }, 
    { "No te escapas sin contarme tus aventuras." }, { "¡Cuánto tiempo!" }, { "¡Invito yo! Bueno, invitamos a medias.", "auberge", nil, "chope", w = 2 },
    { "¡No has crecido nada! Qué alivio.", "petit", "moipetit", nil, w = 2 }, { "¿Y tu fiera? ¿Aún me quiere morder?", "chasseur", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "hace chocar su jarra con la de {cible}", nil, "monte", "main chope" }, { "alza la jarra hasta las nubes por {cible}", nil, nil, "main chope" },
    { "planta una jarra rebosante delante de {cible}", "auberge", "monte", "main chope" }, { "brinda a lo grande con {cible}", nil, "monte", "main chope" },
    { "vacía su jarra de un trago a la salud de {cible}", nil, nil, "main chope voix bu", mute = true }, { "pasa su cantimplora a {cible}", nil, "auberge", "main chope" },
    { "levanta su copa en dirección a {cible}", nil, nil, "main chope" },
},
manners = {
    { "con un bigote de espuma", nil, nil, "mine", after = "bu" }, { "salpicando por todas partes", nil, nil, "corps" }, { "entre risas", nil, nil, "voix" },
    { "subiéndose a la banqueta", "auberge", "monte moitauren", "corps" }, { "con gran pompa", nil, nil, "mine" },
},
speech = {
    { "¡Salud!" }, { "¡Por nosotros!" }, { "¡Que no decaiga!" }, { "¡Por las barrigas llenas!", nil, "moimort" }, { "¡Por quien inventó la cerveza!" },
    { "¡De un trago, que se calienta!" }, { "Por los amigos, y por los que aún no lo son." }, { "¡Que nunca falte la risa!" }, { "Por mi salud, que de la tuya ya te ocupas tú." },
    { "¡Arriba, abajo, al centro y adentro!" }, { "Por los tropiezos, que dan buenas historias." }, { "La primera quita la sed. La segunda, ya veremos." },
    { "¡Por las canciones mal cantadas!" }, { "Por el camino, y por las posadas que hay en él." }, { "¡Que rebose!" },
    { "Para entrar en calor.", "froid", nil, "froid", w = 2 }, { "Fresquita, como debe ser.", "chaud", nil, "chaud", w = 2 },
    { "¡Por la hermandad!", "guilde", nil, nil, w = 2 }, { "La penúltima, que la última trae mala suerte.", "nuit" },
} },
battle = {
acts = {
    { "da ánimos a {cible} con el puño en alto", nil, nil, "main" }, { "choca los nudillos con {cible}", nil, "monte trophaut", "main contact" },
    { "hace aspavientos de guerrero feroz ante {cible}", nil, nil, "mine corps", weak = true }, { "guiña el ojo a {cible} mientras prepara el arma", nil, nil, "yeux main", weak = true },
    { "se pone a dar saltitos junto a {cible}", nil, "monte moitauren moiorc", "corps", weak = true }, { "desenvaina con un floreo junto a {cible}", nil, nil, "main" },
    { "da una palmada de aliento en la espalda a {cible}", nil, "monte trophaut aguerri", "main contact" },
},
manners = {
    { "con entusiasmo desbordante", nil, nil, "mine" }, { "calentando las muñecas", nil, nil, "main" }, { "haciendo estiramientos ridículos", nil, "monte", "corps" },
    { "tarareando una marcha", nil, nil, "voix", mute = true },
},
speech = {
    { "¡Vamos allá!" }, { "¡El último paga la ronda!" }, { "¡Que tiemblen!" }, { "Yo grito y tú pegas. O al revés." }, { "Tengo un plan buenísimo: ganar." },
    { "Si salgo corriendo, es para tomar impulso." }, { "¡A repartir golpes!" }, { "Ánimo, que luego hay comida." }, { "Que nadie se quede con toda la diversión.", "guilde" },
    { "¡Qué emoción! Me tiembla todo.", nil, "moimort" }, { "Hoy nos ganamos una canción.", nil, "nuit" }, { "Cuidado con mi peinado." }, { "A ver quién derriba más." },
    { "¡Con alegría!" }, { "Si me desmayo, di que fue con elegancia." },
    { "Tú cúrame y yo te cuento chistes.", "soigneur", nil, nil, w = 2 }, { "Tu mascota va primero, que tiene más dientes.", "chasseur", nil, nil, w = 2 },
    { "¡Fuego a discreción! Del tuyo, claro.", "mage", nil, nil, w = 2 }, { "Ponte detrás de mí, que tapo mucho.", "petit jeune", "moipetit", nil, w = 2 },
} },
victory = {
acts = {
    { "da unos pasos de baile delante de {cible}", nil, "monte moitauren moiorc", "corps" }, { "choca las dos manos con {cible}", nil, "monte trophaut", "main contact" },
    { "levanta los brazos en señal de triunfo ante {cible}", nil, nil, "main" }, { "hace una pose heroica para {cible}", nil, nil, "corps mine", weak = true },
    { "aplaude con ganas a {cible}", nil, nil, "main" }, { "se deja caer con mucho drama junto a {cible}", nil, "monte moitauren moiorc", "corps", weak = true },
},
manners = {
    { "con la cara radiante", nil, "moimort", "mine" }, { "resoplando entre risas", nil, "moimort", "voix" }, { "sacudiéndose el polvo con mucha gracia", nil, nil, "main" },
    { "como si nada", nil, nil, "mine" },
},
speech = {
    { "¡Nos ha salido redondo!" }, { "¿Has visto qué estilo?" }, { "¡Esto merece una canción!" }, { "Y ni me he despeinado. Casi." }, { "¡Qué gozada!" },
    { "Ahora toca picar algo." }, { "¡Somos imparables! Bueno, casi." }, { "Cuando lo cuente, serán el doble." }, { "¿Queda todo en su sitio? Cuenta los dedos." },
    { "¡Ha sido precioso! Qué emoción." }, { "Yo invito. La próxima." }, { "¡Así se hace!" }, { "¡Qué gran equipo!" }, { "Las rodillas me piden un banco.", nil, "moimort" },
    { "¡{Mi héroe|Mi heroína}!" }, { "¡Qué manos! Ni he notado los golpes.", "soigneur", nil, nil, w = 2 }, { "¡Vaya mamporros!", "guerrier", nil, nil, w = 2 },
    { "Un hueso para tu fiera, que se ha lucido.", "chasseur", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "hace a {cible} una reverencia de teatro", nil, "monte", "corps" },
    { "da las gracias a {cible} con un aplauso", nil, nil, "main" }, { "agradece el favor a {cible} con una sonrisa radiante", nil, nil, "mine" },
    { "no para de sacudirle la mano a {cible}", nil, "monte", "main contact", weak = true }, { "da las gracias a {cible} canturreando", nil, nil, "voix", mute = true },
    { "se lleva ambas manos al corazón mirando a {cible}", nil, nil, "main yeux", weak = true },
},
manners = {
    { "con una alegría contagiosa", nil, nil, "mine" }, { "haciendo mucho teatro", nil, nil, "corps" }, { "con voz de pregonero", nil, nil, "voix" },
    { "sin caber en sí de gozo", nil, nil, "mine" },
},
speech = {
    { "¡Mil gracias!" }, { "¡Eres un sol!", nil, "moiorc moitauren" }, { "¡Me has alegrado el día!", nil, "nuit" }, { "Te debo una, o una y media." }, { "Gracias. Prometo hablar bien de ti." },
    { "¡Qué detallazo!" }, { "Gracias. Te nombraría héroe, pero no me dejan.", "homme" }, { "Gracias. Te nombraría heroína, pero no me dejan.", "femme" },
    { "¡Así da gusto!" }, { "Gracias de parte mía y de mi estómago.", "auberge", "moimort" }, { "Si necesitas a alguien que anime, ya sabes." }, { "Gracias. Lloraría, pero me queda mal." },
    { "¡Todavía queda buena gente!" }, { "Gracias. Esto merece una canción." }, { "Gracias. Algún día te haré un pastel.", nil, "moiorc moitauren" }, { "¡Gracias, de corazón y con propina de abrazo!", nil, "moiorc moitauren" },
    { "¡Gracias! Tu casa es la mejor.", "aubergiste", nil, nil, w = 4 }, { "¡Gracias! Ha quedado como nuevo.", "forgeron", nil, nil, w = 4 }, { "¡Gracias! Mi bolsa llora, yo no.", "marchand", nil, nil, w = 4 },
    { "¡Gracias por la vigilancia! Sin bostezos.", "garde", nil, nil, w = 4 }, { "¡Gracias! Dales un mimo de mi parte.", "ecurie", "moiorc moitauren", w = 4 }, { "¡Gracias! Casi me entero de todo.", "maitre", nil, nil, w = 4 },
    { "¡Gracias! Cuida de mis ahorrillos.", "banquier", nil, nil, w = 4 }, { "¡Gracias! Que pique uno enorme.", "pecheur", nil, nil, w = 4 },
} },
farewell = {
acts = {
    { "se despide de {cible} agitando mucho el brazo", nil, nil, "main" }, { "se aleja de {cible} dando brincos", nil, "monte moitauren moimort moiorc", "corps depart", mute = true },
    { "se despide de {cible} con una última payasada", nil, nil, "corps" },
    { "guiña un ojo a {cible} antes de irse", nil, nil, "yeux" }, { "camina de espaldas diciendo adiós a {cible}", nil, "monte", "corps main depart voix", mute = true },
    { "despide desde la silla a {cible} con grandes aspavientos", "monte", nil, "main", w = 3 }, { "apura su jarra y se despide de {cible}", "auberge", "monte", "main chope", w = 2 },
},
manners = {
    { "con una pirueta", nil, "monte moitauren moiorc", "corps", after = "depart" }, { "silbando", nil, nil, "voix", mute = true }, { "a regañadientes", nil, nil, "mine main" },
    { "con la mejor de sus sonrisas", nil, nil, "mine" },
},
speech = {
    { "¡Hasta la vista!" }, { "¡No me eches mucho de menos!" }, { "¡Adiós, que me llama la cena!", "soir" }, { "¡Hasta pronto, y trae algo de picar!" },
    { "Me voy antes de que me pongan a trabajar." }, { "¡Cuídate, que me haces falta!" }, { "¡Buen viaje, y calcetines secos!", nil, "tauren troll pnj" }, { "No llores, que volveré." },
    { "¡Chao, criatura!", nil, "moiorc moitauren" }, { "Si no vuelvo, quédate con mis canciones." }, { "¡A dormir, que mañana más!", "nuit", "moimort" }, { "¡Abrígate, que no quiero verte {hecho|hecha} un carámbano!", "froid", nil, "froid", w = 2 },
    { "Que no te coma nada de por aquí.", "sombre", "pnj", nil, w = 3 }, { "¡Ojo con las piedras sueltas!", "dehors", "pnj" },
    { "¡Guárdame la receta!", "aubergiste", nil, nil, w = 4 }, { "¡Dale fuerte al yunque!", "forgeron", nil, nil, w = 4 }, { "Volveré cuando mi bolsa se reponga.", "marchand", nil, nil, w = 4 },
    { "¡No te duermas!", "garde", nil, nil, w = 4 }, { "¡Hasta la próxima lección!", "maitre", nil, nil, w = 4 }, { "¡Besitos a las bestias!", "ecurie", "moiorc moitauren", w = 3 },
    { "¡Que se te dé bien el día!", "pnj jour" }, { "¡Adiós, y gracias por las risas!", nil, "pnj" },
} },
} }

---------------------------------------------------------------- The peoples' voices (shared by the four tones)

V.Dwarf = {
manners = {
    { "y dice con voz de trueno", nil, "mysterious moifemme", "voix", voiced = true },
    { "y rezonga entre las barbas", "barbe", "jovial", "voix", voiced = true, quiet = true }, { "y dice con acento de la montaña", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "¡Vaya, qué buena cara se ve por aquí!" }, { "Bien se está en buena compañía." },
        { "¡Por mis barbas, visita!", "barbe", "pnj mysterious" }, { "Un saludo desde la montaña." }, { "Que la piedra siempre te sostenga." },
        { "¡Ja! Alguien con los pies bien puestos en el suelo.", nil, "pnj noble tauren troll" }, { "¡Por las barbas de mi padre, qué día!", "jour", "mysterious" },
        { "Roca buena, fuego bueno y compañía. ¿Qué más hace falta?", nil, "mysterious" }, { "Echo de menos los túneles. Las corrientes de aire, no.", "dehors" },
        { "Una cerveza enana. O, en su defecto, una cerveza.", "aubergiste" }, { "Ese hierro está bien batido.", "forgeron" },
    },
    present = {
        { "{moi}, de Khaz Modan. Y a mucha honra." }, { "{moi}, de las gentes de la montaña." }, { "{moi}. Cabeza dura y palabra firme." },
        { "{moi}. Un nombre tallado en piedra." }, { "{moi}. Los míos excavaron media Forjaz." }, { "Soy {moi}, de Forjaz. El resto pide una jarra.", nil, "mysterious" },
    },
    friend = {
        { "¡Ya era hora! Cuánto tiempo sin verte." }, { "Cuéntame, que soy todo oídos." },
        { "¡Por mis barbas, al fin!", "barbe" }, { "En la montaña se te echaba de menos." }, { "Tenía un barril guardado para este día." },
        { "La amistad es como el buen hierro. Aguanta." }, { "El fuego sigue vivo, y hay sitio a su lado.", "auberge" }, { "Una buena amistad vale más que el mitril." },
        { "¡Por el martillo de mi padre, qué alegría!", nil, "mysterious" },
    },
    toast = {
        { "¡Por Khaz Modan!" }, { "¡Por las barbas de nuestros padres!" }, { "¡Que el barril no tenga fondo!" }, { "Un trago sin apurar ofende a los ancestros." },
        { "¡Por el fuego, el hierro y la cerveza!" }, { "Por la piedra, que nos lo dio todo." }, { "El primer trago, por la montaña." },
    },
    battle = {
        { "¡A ellos!" }, { "Hombro con hombro y sin flojear." },
        { "¡Por Khaz Modan!" }, { "La piedra no retrocede. Yo tampoco." }, { "¡Por el martillo de mi padre, adelante!" }, { "Un enano no se dobla: golpea." },
        { "Contra esta roca se van a partir los dientes." }, { "Cerremos filas. La montaña no se desmorona.", "guilde" }, { "Mientras quede un enano en pie, la línea aguanta." },
    },
    victory = {
        { "Buen trabajo, sí señor." },
        { "¡Khaz Modan sigue en pie!" }, { "Eso ha sido trabajo de enanos, y del bueno." }, { "¡Por mis barbas, qué paliza!", "barbe", "noble mysterious" },
        { "Esto bien vale un barril." }, { "Sus cabezas no eran tan duras como la mía." }, { "Forjaz puede estar orgullosa." }, { "La roca sigue aquí. Ellos, no." },
    },
    thanks = {
        { "De corazón, gracias." },
        { "Palabra de [enano|enana] que te lo pago." }, { "Un enano no olvida una deuda. Gracias." }, { "Gracias. Esto queda grabado en piedra." },
        { "¡Por mis barbas, gracias!", "barbe", "mysterious" }, { "Gracias. La montaña tiene buena memoria, y yo también." }, { "Gracias. Ese gesto vale su peso en mitril." },
    },
    farewell = {
        { "Cuídate, y hasta la próxima." },
        { "Que tu camino sea firme como la piedra.", nil, "pnj" }, { "En Forjaz siempre hay fuego y una jarra esperando." }, { "¡Hierro caliente y cerveza fría!" },
        { "La montaña me llama." }, { "Que los ancestros velen por tu camino.", nil, "pnj" }, { "Los túneles son largos, pero todos acaban en una taberna.", nil, "mysterious" },
        { "Que no te fallen los pies." },
    },
} }

V.Gnome = {
manners = {
    { "y parlotea", nil, "mysterious noble", "voix", voiced = true }, { "y suelta a toda prisa", nil, "noble", "voix", voiced = true }, { "y dice con voz aguda", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "¡Saludos! Todo funciona correctamente." }, { "Vaya, una feliz coincidencia." }, { "Según mis cálculos, toca saludar." },
        { "No hagas caso del humo, suele ser inofensivo.", nil, "noble mysterious" }, { "¡Ah! Justo la variable que me faltaba." },
        { "Ya tengo una teoría sobre ti.", nil, "noble" }, { "¿Tienes un momento, y tal vez una tuerca de sobra?" },
    },
    present = {
        { "{moi}, de profesión inventar y sobrevivir a lo inventado." }, { "¡Soy {moi}! Talla pequeña, ideas enormes." }, { "{moi}, de Gnomeregan." },
        { "{moi}. Se escribe como suena, casi siempre." }, { "El nombre es {moi}. Archívalo en sitio seguro." },
    },
    friend = {
        { "¡Mis cálculos decían que volverías!" }, { "He construido una cosa en tu ausencia. Solo ha explotado una vez." },
        { "¡Eres un regalo para mis anteojos!" }, { "Te guardé la silla. Apenas la he desmontado." }, { "Esto pide un experimento. O un tentempié." }, { "¡Sigues completamente {ensamblado|ensamblada}!", nil, "noble mysterious" },
    },
    toast = {
        { "¡Por Gnomeregan, y por recuperarla!" }, { "¡Por la ciencia, y por sobrevivir a ella!" }, { "¡Que nunca chirríen tus engranajes!" },
        { "Por las explosiones controladas.", nil, "noble" }, { "¡Por el progreso!" }, { "¡Vasos pequeños, brindis grandes!" },
    },
    battle = {
        { "¡Por Gnomeregan!" }, { "Hora de una demostración práctica." }, { "He traído algo que probablemente funciona." }, { "Apártate bien, o al menos un poco." },
        { "¡Soy [pequeño|pequeña]: a ver quién me acierta!" }, { "Comprobemos mi última teoría." },
    },
    victory = {
        { "¡Resultados concluyentes!" }, { "¡Una prueba de campo impecable!" }, { "El ingenio gnómico vuelve a triunfar." }, { "¡Que alguien apunte eso!" },
        { "Diez dedos de diez. Excelente." }, { "Pérdida de cejas dentro de lo aceptable." },
    },
    thanks = {
        { "¡Muchísimas gracias!" }, { "¡Gracias! Lo anotaré en mi cuaderno." }, { "Muy amable. Gracias de veras." }, { "¡Gracias! Te debo un cachivache." },
        { "Mi gratitud es prácticamente incalculable." }, { "Gracias. Ha sido muy eficiente por tu parte." },
    },
    farewell = {
        { "¡Adiós! Vuelvo a la mesa de dibujo." }, { "Hasta otra, y cuidado con los " .. either("muelles", "resortes") .. " sueltos." }, { "Me voy corriendo, seguro que algo está ardiendo." },
        { "¡Chao, chao!", nil, "mysterious noble rustre" }, { "Adiós, y que te cuadren las cuentas." }, { "Parto a toda velocidad gnómica." },
    },
} }

V.NightElf = {
manners = {
    { "y dice con voz melodiosa", nil, "rustre", "voix", voiced = true }, { "y recita como un antiguo poema", nil, "rustre jovial", "voix", voiced = true },
    { "y dice con suavidad", nil, nil, "voix", voiced = true, quiet = true },
},
speech = {
    greet = {
        { "Ishnu-alah." }, { "Elune-adore." }, { "Ishnu-dal-dieb." }, { "Elune-adore. Cómo brillan las estrellas esta noche.", "nuit dehors", "sombre", nil, w = 2 },
        { "El bosque acoge a quien pisa con cuidado.", "foret" }, { "Elune te bendiga." }, { "Que la paz habite este lugar." },
        { "He visto caer robles más jóvenes que yo.", nil, "noble pnj" }, { "Ishnu-alah. Bajo las ramas nada corre prisa.", "foret" },
        { either("Zumo", "Jugo") .. " de bayas lunares, si la casa tiene.", "aubergiste" },
    },
    present = {
        { "Ishnu-alah. Soy {moi}." }, { "{moi}, [hijo|hija] de las estrellas." }, { "{moi}. Un nombre más antiguo que muchos reinos." },
        { "{moi}. Mi pueblo camina bajo la luna." }, { "Elune-adore. Me llaman {moi}." }, { "{moi}, de Teldrassil." },
    },
    friend = {
        { "Alabada sea Elune." }, { "Entre nosotros, los años no cuentan." }, { "La luna anunció tu regreso." }, { "Ishnu-alah. El bosque estaba demasiado callado.", "foret" },
        { "Una estación sin amigos dura mil años." }, { "¡Por las estrellas, qué dicha!", nil, "mysterious rustre" },
    },
    toast = {
        { "Por Elune." }, { "Por Teldrassil y todas sus ramas." }, { "Por los largos años, y quienes los comparten." }, { "Que las estrellas velen este brindis.", "nuit" },
        { "Por las tierras salvajes." }, { "Por quienes duermen en el Sueño Esmeralda." },
    },
    battle = {
        { "Que Elune guíe nuestras flechas." }, { "¡Por Teldrassil!" }, { "La naturaleza no les perdonará." }, { "Silencio, como al caer la noche." },
        { "Que Elune alumbre el camino." }, { "Cosas peores hemos resistido." },
    },
    victory = {
        { "Elune lo ha visto." }, { "El equilibrio se restablece." }, { "La noche guarda a los suyos.", "nuit" }, { "Que el bosque reclame todo esto.", "foret" },
        { "Un relato más para los largos años." }, { "Las estrellas son testigos.", "nuit" },
    },
    thanks = {
        { "Elune te bendiga. Gracias." }, { "Gracias. Lo recordaré durante siglos." }, { "El bosque recuerda la bondad, y yo también. Gracias." },
        { "Mi gratitud, bajo la luna y las estrellas.", "nuit" }, { "Gracias. La luna brilla sobre actos así.", "nuit" }, { "Tienes mi gratitud, y no se marchitará." },
    },
    farewell = {
        { "Que Elune esté contigo." }, { "Que las estrellas te guíen.", nil, "pnj" }, { "Que tus pasos sean ligeros. Adiós.", nil, "pnj" }, { "Ve con la gracia de Elune.", nil, "pnj" },
        { "Hasta que la luna nos reúna." }, { "Los árboles velarán tu camino.", "foret", "pnj" },
    },
} }

V.Human = {
manners = {
    { "y dice con voz clara", nil, "mysterious", "voix", voiced = true }, { "y dice con llaneza de labriego", "rustre", nil, "voix", voiced = true },
    { "y dice con calidez", nil, "mysterious", "voix", voiced = true },
},
speech = {
    greet = {
        { "La Luz te bendiga." }, { "Bien hallado.", "homme" }, { "Bien hallada.", "femme" }, { "Espero que no hayas topado con bandidos.", "dehors", "pnj noble" },
        { "Sin meterte en líos, espero.", nil, "noble" }, { "Hoy la Luz nos regala un buen día.", "jour dehors", "froid chaud sombre mysterious" },
        { "A Ventormenta le hacen falta más caras como la tuya.", "inconnu", "mysterious" }, { "¿Qué nuevas traes?" },
    },
    present = {
        { "{moi}, de Ventormenta." }, { "Soy {moi}. La Luz te guarde." }, { "{moi}, fiel a la Alianza." },
        { "Me llamo {moi}. Nací en estos reinos." }, { "{moi}, a tu servicio y al de la Luz." },
    },
    friend = {
        { "¡Alabada sea la Luz, estás a salvo!" }, { "Encendí una vela por ti." }, { "Ha pasado demasiado tiempo." }, { "Por la Luz, cuánto bien me hace verte." },
        { "¡Aún en pie! La Luz ha sido benigna." }, { "Vino viejo y buena compañía, ¿eh?", nil, "noble mysterious" },
    },
    toast = {
        { "¡Por la Alianza!" }, { "¡Por Ventormenta!" }, { "Por la Luz y quienes la llevan." }, { "Por el hogar y los nuestros." }, { "Por los caídos. Que descansen." }, { "Por la cosecha y el trabajo honrado." },
    },
    battle = {
        { "¡Por la Alianza!" }, { "¡Que la Luz nos dé fuerzas!" }, { "¡Por Ventormenta!" }, { "¡Aguantemos la línea!" }, { "Que la Luz nos proteja." }, { "Hombro con hombro, y se estrellarán contra nosotros." },
    },
    victory = {
        { "La Luz prevalece." }, { "La Alianza sigue en pie." }, { "Gracias sean dadas a la Luz." }, { "Esto merece figurar en las crónicas." }, { "Hemos aguantado. Es lo que cuenta." }, { "Ventormenta estaría orgullosa." },
    },
    thanks = {
        { "La Luz te bendiga, y gracias." }, { "Gracias. La Alianza necesita gente así." }, { "Muchas gracias. La Luz no olvida." }, { "De veras que lo agradezco." },
        { "Gracias, de todo corazón." }, { "Tienes mi agradecimiento." },
    },
    farewell = {
        { "Que la Luz te acompañe." }, { "Buen viaje, y que la Luz te guarde.", nil, "pnj" }, { "Adiós, y cuidado en los caminos.", nil, "pnj" }, { "Hasta más ver." }, { "No te metas en líos. Adiós.", nil, "pnj" }, { "Camina en la Luz.", nil, "pnj" },
    },
} }

V.Orc = {
manners = {
    { "y gruñe con voz áspera", nil, "noble jovial", "voix", voiced = true }, { "y dice con sequedad", nil, "noble jovial", "voix", voiced = true, quiet = true }, { "y brama con voz ronca", nil, "mysterious", "voix", voiced = true },
    { "y dice con voz grave", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Throm'ka." }, { "¡Lok'tar!" }, { "Fuerza y honor." }, { "Que tus ancestros te honren." },
        { "Tu hacha parece sedienta.", "guerrier" }, { "¡Sangre y trueno!", nil, "noble mysterious" }, { "Te saludo." },
    },
    present = {
        { "Soy {moi}." }, { "{moi}, de la Horda." }, { "{moi}. Recuérdalo." }, { "Throm'ka. Soy {moi}." }, { "Soy {moi}, y cumplo mi palabra." },
    },
    friend = {
        { "¡Lok'tar! Cuánto tiempo." }, { "Aún respiras. Bien.", nil, "mort" }, { "Vives. Los ancestros son generosos.", nil, "mort" }, { "Te guardé el mejor trozo." },
        { "Siéntate. Hay mucho que contar." }, { "Para ti siempre hay sitio junto a mi hoguera." },
    },
    toast = {
        { "¡Por la Horda!" }, { "Por los ancestros." }, { "¡Por la fuerza!" }, { "Bebe. Te lo has ganado." }, { "Por los caídos. Murieron bien." }, { "¡Sangre y trueno!", nil, "noble mysterious" },
    },
    battle = {
        { "¡Lok'tar Ogar!" }, { "¡Por la Horda!" }, { "¡Victoria o muerte!" }, { "Aplástalos." }, { "Sin piedad." }, { "Los ancestros miran. Lucha bien." },
    },
    victory = {
        { "La Horda sigue en pie." }, { "Un buen combate." }, { "¡Lok'tar!" }, { "Eran débiles." }, { "Los ancestros lo han visto." }, { "Victoria." },
    },
    thanks = {
        { "Gracias. Mi sangre está en deuda contigo." }, { "Tienes honor. Gracias." }, { "Gracias. No lo olvidaré." }, { "La Horda te lo agradece, y yo también." }, { "Una deuda es una deuda. Gracias." }, { "Bien. Gracias." },
    },
    farewell = {
        { "Fuerza y honor. Adiós." }, { "Ve con honor.", nil, "pnj" }, { "Lok'tar. Hasta el próximo combate." }, { "Que los espíritus guarden tu senda.", nil, "pnj" }, { "Que mueras bien. Pero hoy no.", nil, "nuit" }, { "Ve y no flaquees.", nil, "pnj" },
    },
} }

V.Troll = { accent = "troll",
manners = {
    { "y arrastra las palabras", nil, "noble", "voix", voiced = true }, { "y ríe por lo bajo antes de decir", nil, "noble", "voix", voiced = true, quiet = true }, { "y dice con voz cantarina", nil, "moifemme", "voix", voiced = true },
    { "y dice con acento de las islas", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Eh, colega.", "rustre" }, { "¿Qué pasa, colega?", "jovial" }, { "Que los espíritus te sean propicios." }, { "Soy todo oídos, colega.", "pnj", "noble" },
        { "Los loas están mirando, ¿sabes?" }, { "Vaya, una cara amiga.", "connu" }, { "Los espíritus me dijeron que vendrías.", "mysterious", "pnj" },
        { "Siéntate, que el fuego calienta.", "auberge", "pnj" }, { "Tienes pinta de venir de lejos.", "dehors", "pnj" },
    },
    present = {
        { "Soy {moi}." }, { "{moi}, de la Lanza Negra." }, { "Me llaman {moi}, colega.", nil, "noble" }, { "{moi}. Recuérdalo, que los espíritus lo harán." }, { "Por aquí me llaman {moi}." },
    },
    friend = {
        { "¡Mira a quién devuelven los loas!" }, { "¡Los espíritus son generosos!" }, { "Demasiado tiempo, colega. Demasiado.", nil, "noble" }, { "Te guardé un sitio junto al fuego.", "auberge" },
        { "Los huesos decían que volverías." }, { "Me alegra verte respirar.", nil, "mort" },
    },
    toast = {
        { "¡Por la Lanza Negra!" }, { "¡Por los loas y por nosotros!" }, { "Bebe, colega.", nil, "noble mysterious" }, { "Por las islas que dejamos atrás." }, { "Que a los espíritus no les falte de beber." }, { "Por quienes ya caminan con los loas." },
    },
    battle = {
        { "¡Que los loas vean esto!" }, { "¡Por la Lanza Negra!" }, { "Les espera un vudú muy malo." }, { "Hora de armar lío.", nil, "noble" }, { "Los espíritus hoy tienen hambre.", nil, "nuit" }, { "Ojo avizor, colega.", nil, "noble" },
    },
    victory = {
        { "¡Eso es vudú del bueno!" }, { "Los loas están contentos." }, { "Así es como se hace." }, { "Demasiado fácil, colega.", nil, "noble" }, { "Los espíritus han luchado a nuestro lado." }, { "Seguimos en pie." },
    },
    thanks = {
        { "Gracias, colega.", nil, "noble" }, { "Los loas lo han visto. Gracias." }, { "Esto no se me olvida. Gracias." }, { "Eres buena gente. Gracias." },
        { "Gracias. Los espíritus te lo pagarán." }, { "Me has hecho un gran favor. Gracias." },
    },
    farewell = {
        { "No te metas en líos, colega.", nil, "noble" }, { "Que los espíritus vayan contigo.", nil, "pnj" }, { "Que los loas te guarden las espaldas." }, { "Ya nos veremos." },
        { "Anda con ojo, no vayas a pisar un mal vudú.", nil, "pnj" }, { "Ve en paz, y lejos del mal vudú.", nil, "pnj" },
    },
} }

V.Tauren = { accent = "calm",
manners = {
    { "y dice despacio", nil, nil, "voix", voiced = true }, { "y dice con voz profunda", nil, nil, "voix", voiced = true }, { "y deja oír un murmullo grave antes de decir", nil, "rustre jovial", "voix", voiced = true, quiet = true },
},
speech = {
    greet = {
        { "Que la Madre Tierra vele por ti." }, { "La paz sea contigo." }, { "Que halles el equilibrio." }, { "Los vientos soplan suaves hoy.", "dehors jour", "sombre froid" },
        { "Saludos. No hay ninguna prisa." }, { "Los espíritus sonríen ante este encuentro." }, { "Bien hallado, joven.", "jeune homme" },
        { "Descansa las pezuñas un momento.", "tauren", "pnj" }, { "La tierra es buena con quien la escucha.", "dehors", "sombre" },
    },
    present = {
        { "Soy {moi}." }, { "{moi}. La Madre Tierra me vio nacer." }, { "{moi}, del pueblo tauren." }, { "Mi madre me llamó {moi}." }, { "{moi}. Que este encuentro sea bueno." },
    },
    friend = {
        { "La Madre Tierra te ha traído de vuelta." }, { "Mi corazón se alegra." }, { "Siéntate conmigo. Hay muchas estaciones que contar." }, { "Pregunté por ti al viento." },
        { "Una vieja amistad es como un viejo árbol." }, { "Estás bien. Eso es bueno." },
    },
    toast = {
        { "Por la Madre Tierra." }, { "Por Mulgore y sus verdes llanuras." }, { "Por los ancestros, que caminaron antes." }, { "Por el equilibrio de todas las cosas." },
        { "Que tu caza sea abundante." }, { "Por Cima del Trueno." },
    },
    battle = {
        { "Madre Tierra, danos fuerza." }, { "Por Cima del Trueno." }, { "Firmes como la montaña." }, { "Han roto el equilibrio." }, { "Los ancestros caminan a nuestro lado." }, { "Que retumben las llanuras." },
    },
    victory = {
        { "El equilibrio se mantiene." }, { "Honremos a los caídos, sean quienes sean." }, { "La Madre Tierra nos ha guardado." }, { "Está hecho. Que la tierra sane." },
        { "Hemos hecho lo que había que hacer." }, { "Los espíritus descansan." },
    },
    thanks = {
        { "Gracias. La Madre Tierra ve tu bondad." }, { "Gracias. Sigues un buen camino." }, { "Gracias. Llevaré esto conmigo." }, { "Tienes un espíritu generoso. Gracias." },
        { "Los ancestros sonríen. Gracias." }, { "Gracias de corazón." },
    },
    farewell = {
        { "Que la Madre Tierra te guíe.", nil, "pnj" }, { "Que el viento sople a tu espalda.", nil, "pnj" }, { "Ve en paz.", nil, "pnj" }, { "Que tus ancestros velen por ti. Adiós." },
        { "Hasta que las llanuras nos reúnan." }, { "Que tus pasos sean ligeros. Adiós.", nil, "pnj" },
    },
} }

V.Scourge = { accent = "calm",
manners = {
    { "y dice con voz cascada", nil, nil, "voix", voiced = true }, { "y dice con voz hueca", nil, "jovial", "voix", voiced = true }, { "y dice con sorna", nil, "noble", "voix", voiced = true },
},
speech = {
    greet = {
        { "La Dama Oscura te observa." }, { "Ah. Los vivos.", nil, "mort" }, { "Te veo muy... fresco.", "homme", "mort noble" },
        { "Sonreiría, pero se me caen cosas." }, { "No hagas caso del olor. Yo no lo hago." }, { "Qué bien. Compañía." }, { "Otro día más. Qué largos se hacen.", "jour" },
        { "La tumba era aburrida. Quizá tú lo seas menos.", nil, "noble" },
    },
    present = {
        { "Soy {moi}. Lo fui y lo sigo siendo." }, { "{moi}, de los Renegados." }, { "{moi}. Es lo que queda de mí." }, { "Me enterraron como {moi}. Conservo el nombre." }, { "Soy {moi}. No te quedes mirando." },
    },
    friend = {
        { "¿Aún sin morirte? Qué tesón.", nil, "mort" }, { "Creí que ya te tenían los gusanos." }, { "Algo se me remueve dentro. Alegría, creo." },
        { "Has vuelto. Pocos lo hacen. Yo lo hice." }, { "Ahí estás. Ya empezaba a preocuparme." }, { "Te guardé el asiento. Apenas tiene moho." },
    },
    toast = {
        { "Por la Dama Oscura." }, { "Por los Renegados." }, { "A tu salud. La mía ya no tiene arreglo." }, { "Por la tumba. Puede esperar." }, { "Bebe. A mí se me escapa todo." }, { "Por quienes no volvieron a levantarse." },
    },
    battle = {
        { "Por la Dama Oscura." }, { "Por los Renegados." }, { "Yo ya he muerto una vez. No es para tanto." }, { "Que se unan a nosotros." }, { "Muerte al enemigo." }, { "Acabarán envidiando a los muertos." },
    },
    victory = {
        { "Victoria para Sylvanas." }, { "Más cosecha para el camposanto." }, { "Sigo de una pieza. Casi." }, { "La muerte se cobra lo suyo." }, { "Qué satisfactorio." }, { "La Dama Oscura quedará complacida." },
    },
    thanks = {
        { "Gracias. Había olvidado lo que era la amabilidad." }, { "Gracias. Tengo la eternidad para devolverlo." }, { "Gracias. Qué inesperado." },
        { "Los Renegados recuerdan. Gracias." }, { "Gracias. Casi me conmueve." }, { "Tienes mi fría gratitud." },
    },
    farewell = {
        { "La Dama Oscura te guarde. Adiós." }, { "No te mueras por ahí. Es un fastidio.", nil, "mort pnj" }, { "Ve. Los muertos pueden esperar.", nil, "pnj" },
        { "Hasta la vista, sobre tierra o debajo." }, { "Adiós. Cuidado con las tumbas." }, { "Aquí estaré. No tengo adónde ir." },
    },
} }

V.Skyborne = {
manners = {
    { "y dice con voz etérea", nil, "rustre", "voix", voiced = true, quiet = true }, { "y dice como quien habla al viento", nil, "rustre", "voix", voiced = true },
    { "y dice con acento de las alturas", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Qué bien encontrar una cara amable." }, { "Todavía me asombra lo que veo aquí abajo." },
        { "Vientos amables para ti." }, { "El viento me ha traído hasta ti." }, { "Cielos despejados.", "dehors jour" }, { "Vientos favorables." }, { "Qué pesado es el aire aquí abajo." },
        { "Buena brisa para conocer gente.", "dehors" }, { "Las nubes andan inquietas hoy.", "dehors jour" }, { "Con alas o sin ellas, un saludo." }, { "Te saludan los espíritus del viento." },
    },
    present = {
        { "Me llamo {moi}. Aún estoy aprendiendo las costumbres de aquí." }, { "{moi}. Vengo de muy lejos." },
        { "Soy {moi}, de los cielonatos." }, { "{moi}. El viento conoce ese nombre." }, { "Me llaman {moi}, de más allá de las nubes." }, { "{moi}, de la " .. ZEPHRAS .. "." }, { "Soy {moi}. He bajado a ver el mundo." },
    },
    friend = {
        { "Qué ganas tenía de este reencuentro." }, { "Quédate un rato. Tengo mucho que preguntarte." },
        { "El viento ha cambiado para bien." }, { "El viento siempre trae de vuelta a quien se espera." }, { "Hasta sobre las nubes hablábamos de tu regreso." },
        { "El cielo acaba de despejarse.", "dehors" }, { "Pedí nuevas al viento. Las trajo buenas." }, { "Las nubes se separan y vuelven a juntarse." },
    },
    toast = {
        { "Por la buena compañía." }, { "Por todo lo que aún queda por descubrir." },
        { "Por los vientos que nos llevan." }, { "Por Zephras, allá arriba." }, { "Por la tormenta que pasa y los que quedan." }, { "Por el primer viento de la mañana.", "matin" }, { "Que se lleve el aire nuestras penas." }, { "Por la lluvia vista desde arriba." },
    },
    battle = {
        { "Cuenta conmigo." }, { "Sin vacilar." },
        { "Se levanta el viento." }, { "Que hable por nosotros la tormenta." }, { "Golpea como el rayo." }, { "No han visto el cielo enfadado." }, { "Los espíritus del viento están con nosotros." }, { "¡Por Zephras!", nil, "mysterious" },
    },
    victory = {
        { "Lo hemos logrado." }, { "No esperaba salir tan bien de esta." },
        { "La tormenta ha pasado." }, { "El viento se llevará sus nombres." }, { "Hasta el trueno ha callado." }, { "Al rayo le basta con caer una vez." }, { "Ya se respira mejor." }, { "En Zephras sabrán de esto." },
    },
    thanks = {
        { "Gracias. No lo olvidaré." }, { "Gracias. Aquí abajo también hay buena gente." },
        { "Los vientos hablarán de tu bondad. Gracias." }, { "Gracias. Siento el corazón más ligero." }, { "Gracias. El cielo tiene larga memoria." },
        { "Esto bien merece un viento favorable. Gracias." }, { "Gracias. Que los espíritus del viento lo recuerden." }, { "Un corazón así merece alas. Gracias." },
    },
    farewell = {
        { "Me ha alegrado verte. Adiós." }, { "Hasta otra ocasión." },
        { "Que los vientos te guíen. Adiós.", nil, "pnj" }, { "El viento me llama a otra parte." }, { "Ya nos reunirá una brisa." }, { "Que ninguna tormenta cierre tu camino.", nil, "pnj" }, { "Buen viento y nubes altas.", nil, "pnj" }, { "Cambia el viento, y yo con él." },
    },
} }

---------------------------------------------------------------- Accents, what a people does to any speech

-- Darkspear: as both clients' trolls, some final s breathed out and "pa'". Longer words are not needed.
local TROLL = {
    { "%f[%a]para ", "pa' " }, { "%f[%a]Para ", "Pa' " }, { "%f[%a]los ", "loh " }, { "%f[%a]Los ", "Loh " },
    { "%f[%a]eres%f[%A]", "ereh" }, { "%f[%a]Eres%f[%A]", "Ereh" }, { "%f[%a]quieres%f[%A]", "quiereh" }, { "%f[%a]tienes%f[%A]", "tieneh" },
    { "%f[%a]Tienes%f[%A]", "Tieneh" },
    { "loh loas", "los loas" }, { "Loh loas", "Los loas" },
}
-- Peoples who never raise their voice: both marks go.
local CALM = { { "%?!", "?" }, { "¡", "" }, { "!", "." } }

FRP.addLanguage("es", {
    ui = ui,
    tones = { noble = "Noble", rustre = "Rudo", mysterious = "Misterioso", jovial = "Jovial" },
    gestures = { present = "Presentarse", greet = "Saludar", friend = "Reencuentro", toast = "Brindar", battle = "Antes del combate",
        victory = "Tras el combate", thanks = "Dar las gracias", farewell = "Despedirse", npc = "Saludar" },
    emotes = { WAVE = "Saludar con la mano", BOW = "Hacer una reverencia", SALUTE = "Saludo militar", SMILE = "Sonreír", BLUSH = "Sonrojarse",
        LAUGH = "Reír", GRIN = "Sonreír con picardía", ROLLEYES = "Poner los ojos en blanco", SHRUG = "Encogerse de hombros",
        THANK = "Dar las gracias", YW = "No hay de qué", COMFORT = "Consolar", PAT = "Dar una palmadita", DANCE = "Bailar",
        GLARE = "Mirar con furia", CALM = "Calmar", NOD = "Asentir", AGREE = "Estar de acuerdo", SIGH = "Suspirar", NO = "Negarse",
        CONFUSED = "Quedarse perplejo" },
    kinds = { greeting = "Saludos", respect = "Respeto", farewell = "Despedidas", kindness = "Sonrisas", joke = "Bromas",
        mockery = "Burlas", praise = "Elogios", thanks = "Agradecimientos", affection = "Cariño", distress = "Angustia",
        comfort = "Consuelo", dance = "Baile", hostility = "Hostilidad", rudeness = "Groserías", fear = "Miedo, recelo",
        looks = "Miradas", talk = "Conversación", disagree = "Desacuerdo", requests = "Peticiones", silly = "Payasadas",
        drinks = "Bebidas", other = "Otros" },
    salutations = { "Buenos días", "Buenas noches", afternoon = { "Buenas tardes", 12, 20 } },
    catalog = catalog,
    character = character,
    characterFrame = { "Dicen que es %s.", "Nadie duda de que es %s." },
    enemy = { Alliance = "la Horda", Horde = "la Alianza" },
    unknownFace = "Un rostro aún desconocido por aquí.",
    grammar = {
        open = ": «", close = "»", stop = ".", comma = ", ", voiced = " ", echo = 4, inn = { "posada", "taberna" },
        guard = { "el guardia", "la guardia" },
        finish = function(line) return (line:gsub("%f[%a]a el guardia", "al guardia"):gsub("%f[%a]de el guardia", "del guardia")) end,
        -- As the generator compares them: "é" written "e", no final "s".
        common = FRP.wordSet([[como para pero porque cuando donde desde hasta entre sobre bajo ante tras este esta esto estos estas
            aquel aquello todo toda nada algo alguien nadie tambien solo mismo misma otro otra mucho poco vece ahora antes despue
            siempre nunca aqui ahí allí allá tiene tienen puede puedo quiere estoy estás está somo sido ella ellos nosotro contigo
            conmigo mientra entonce cible salutation]]),
        forbidden = { " nivel", "exaltado", "reverenciado", "misión de", "mazmorra", "reputación:", "puntos de", " pnj", "jugador", "muertes con honor", "muertes sin honor" },
    },
    -- The first match wins, at the start of a word: flight and stable masters before the trainers.
    roles = {
        { "ecurie", "establo", "grifo", "hipogrifo", "jinete", "murciélago" },
        { "aubergiste", "tabernero", "tabernera", "posadero", "posadera", "camarero", "camarera", "cantinero", "cantinera" },
        { "banquier", "banquero", "banquera" }, { "pecheur", "pesca" },
        { "forgeron", "herrer", "forjador", "armero", "armera", "fabricante de armaduras" },
        { "maitre", "instructor", "maestro", "maestra", "gran maestr", "entrenador" },
        { "marchand", "mercader", "vendedor", "suministros", "pertrechos", "objetos comerciables", "comerciante", "intendente" },
        { "garde", "guardia", "guardián", "guardiana", "centinela", "vigía", "montaraz", "bruto", "custodio", "velador" },
    },
    pieces = P, voices = V,
    accents = { rules = { troll = TROLL, calm = CALM },
        tones = { troll = { rustre = true, jovial = true }, calm = { noble = true, rustre = true, mysterious = true, jovial = true } } },
})

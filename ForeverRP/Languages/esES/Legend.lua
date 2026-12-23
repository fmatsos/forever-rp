local _, FRP = ...

-- Spanish (Spain and Latin America) (esES): the legend, told by people of the world.

local mx = GetLocale() == "esMX"
local function either(es, mexico) if mx then return mexico end return es end
local DARKSPEAR = either("Trols de Lanza Negra", "Trols Lanza Negra")
local THORIUM = either("Hermandad del torio", "Hermandad del Torio")
local HYDRAXIS = either("Señores del Agua de Hydraxis", "Srs. del Agua de Hydraxis")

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
-- The deed as the character names it, in the journal.
catalog.q_deeprun_rats.matter = "las ratas del Tranvía Subterráneo"
catalog.q_vancleef.matter = "la caída de VanCleef"

local character = {
    [1] = { [1] = "{recto y leal|recta y leal}", [0] = "{bueno y generoso|buena y generosa}", [-1] = "{generoso, pero indómito|generosa, pero indómita}" },
    [0] = { [1] = "{amigo|amiga} del orden", [-1] = "imprevisible" },
    [-1] = { [1] = "{frío e implacable|fría e implacable}", [0] = "alguien sin escrúpulos", [-1] = "{peligroso y sin ley|peligrosa y sin ley}" },
}

FRP.addLanguage("es", {
    catalog = catalog,
    character = character,
    characterFrame = { "Dicen que es %s.", "Nadie duda de que es %s." },
    enemy = { Alliance = "la Horda", Horde = "la Alianza" },
    unknownFace = "Un rostro aún desconocido por aquí.",
})

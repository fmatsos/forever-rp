local _, FRP = ...

-- Pieces of the feasts of the calendar, Spanish (esES and esMX, neutral wording). Same format as Pieces.lua.

local P = FRP.PIECES.es
local MEET = "greet friend"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- Rough
add("rustre", MEET, "acts", {
    { "saluda a {cible} con el buen humor de las fiestas de invierno", "voiledhiver", nil, "mine", w = 4 },
})
add("rustre", MEET, "speech", {
    { "¡Buen Festival de Invierno! Y no me vengas con caras largas.", "voiledhiver", nil, nil, w = 4 },
    { "El Gran Padre Invierno anda suelto. A ver qué te deja.", "voiledhiver", nil, nil, w = 4 },
    { "¿Ya tienes regalos, o esperas a que te caigan del cielo?", "voiledhiver", nil, nil, w = 4 },
    { "Festival de Invierno, ¿eh? Hasta yo ando de buenas.", "voiledhiver", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "¡Por el viejo de la barba! Que no se olvide de nadie.", "voiledhiver", nil, nil, w = 4 },
    { "Bebe. En el Festival de Invierno nadie se libra.", "voiledhiver", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Que el Gran Padre Invierno te traiga algo que sirva.", "voiledhiver", nil, nil, w = 4 },
    { "Me largo. Buen festival, y no le pegues a ningún muñeco de nieve.", "voiledhiver", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Gracias. Esto sí que es un regalo, y sin lazo.", "voiledhiver", nil, nil, w = 4 },
})
add("rustre", MEET, "acts", {
    { "saluda con el puño en alto a {cible} por las hogueras", "solstice", nil, "main", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Las hogueras ya arden. Arrima leña, que no arden solas.", "solstice", "pnj", nil, w = 4 },
    { "¡Buen Solsticio! No te chamusques las cejas.", "solstice", nil, nil, w = 4 },
    { "Festival de Fuego, ¿eh? A mí que me den una hoguera grande.", "solstice", nil, nil, w = 4 },
    { "Huele a humo por todas partes. Así da gusto.", "solstice", "moimort", nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "¡Por las hogueras! Que aguanten más que tú y que yo.", "solstice", nil, nil, w = 4 },
    { "Trago largo por el Solsticio, y que arda lo que sobre.", "solstice", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Que no se te apague la hoguera.", "solstice", nil, nil, w = 4 },
    { "Me voy a ver arder algo. Buen Solsticio.", "solstice", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Gracias. Tienes más chispa que una fogata.", "solstice", nil, nil, w = 4 },
})
add("rustre", MEET, "acts", {
    { "saluda a {cible} con una mueca de calabaza", "sanssaint", nil, "mine", w = 4 },
})
add("rustre", MEET, "speech", {
    { "¿Truco o trato? Elige rápido.", "sanssaint", nil, nil, w = 4 },
    { "Cuidado con el Jinete decapitado. Sujétate bien la cabeza.", "sanssaint", nil, nil, w = 4 },
    { "Calabazas hasta en la sopa. Buena fiesta.", "sanssaint", "moimort", nil, w = 4 },
    { "Esta fiesta es cosa de los Renegados. Y saben montarla.", "sanssaint", "moimort", nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "¡Por el Hombre de Mimbre! Que arda bien.", "sanssaint", nil, nil, w = 4 },
    { "Trago por los Renegados, que se soltaron de la Plaga.", "sanssaint", "moimort", nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Que los taberneros no te la jueguen.", "sanssaint", "aubergiste", nil, w = 4 },
    { "Yo me esfumo antes de que salga el tipo sin cabeza.", "sanssaint", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Gracias. Esto es trato y no truco.", "sanssaint", nil, nil, w = 4 },
})
add("rustre", MEET, "acts", {
    { "saluda a {cible} con un guiño de buena vecindad", "amour", nil, "yeux", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Algo flota en el aire. A ver si no es contagioso.", "amour", nil, nil, w = 4 },
    { "Todo el mundo intercambiando regalitos. Qué empalago.", "amour", nil, nil, w = 4 },
    { "Amor en el aire, dicen. Yo solo huelo colonia.", "amour", "moimort", nil, w = 4 },
    { "Buena fiesta. Y ni se te ocurra ponerte cursi.", "amour", "pnj", nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "Por los amigos, que de amoríos ya hablan otros.", "amour", nil, nil, w = 4 },
    { "Trago por quien te aguanta. Que tiene mérito.", "amour", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Que alguien te regale algo, a ver si sonríes.", "amour", nil, nil, w = 4 },
    { "Me voy antes de que me perfumen.", "amour", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Gracias. No te pongas {tierno|tierna}, pero gracias.", "amour", nil, nil, w = 4 },
})
add("rustre", MEET, "acts", {
    { "alza la mano hacia {cible} con la paciencia de quien pastorea críos", "enfants", nil, "main", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Semana de los Niños. Vigila tu bolsa y tus tobillos.", "enfants", nil, nil, w = 4 },
    { "Los huérfanos andan de paseo. Cuidado con las palabrotas.", "enfants", nil, nil, w = 4 },
    { "Buena semana. Si ves a un crío con un globo, déjalo en paz.", "enfants", nil, nil, w = 4 },
    { "Hasta el más bruto se lleva de paseo a un huérfano estos días.", "enfants", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "Por los críos, que aguantan más que muchos grandullones.", "enfants", nil, nil, w = 4 },
    { "Trago por quienes cuidan a los huérfanos.", "enfants", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Cuida a los renacuajos. Adiós.", "enfants", nil, nil, w = 4 },
    { "Me voy, que los críos no esperan.", "enfants", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Gracias. Así se enseña a los críos, con el ejemplo.", "enfants", nil, nil, w = 4 },
})
add("rustre", MEET, "acts", {
    { "señala hacia lo alto al saludar a {cible}", "artifices", nil, "main", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Fuegos artificiales toda la noche. Aquí no duerme nadie.", "artifices", "moimort", nil, w = 4 },
    { "¡Buena fiesta! Si algo silba, agáchate.", "artifices", nil, nil, w = 4 },
    { "Vaya estruendo arman con los cohetes. Me encanta.", "artifices", nil, nil, w = 4 },
    { "Azeroth de jarana. No seré yo quien se queje.", "artifices", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "¡Por la pólvora bien gastada!", "artifices", nil, nil, w = 4 },
    { "Trago antes de que otro petardo me lo tire.", "artifices", "jour matin", nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Que no te reviente un cohete cerca.", "artifices", nil, nil, w = 4 },
    { "Me voy a buscar buen sitio para ver los cohetes.", "artifices", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Gracias. Te has lucido más que los cohetes.", "artifices", nil, nil, w = 4 },
})
add("rustre", MEET, "acts", {
    { "saluda a {cible} sin quitar ojo a la hierba", "jardin", nil, "yeux", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Huevos escondidos entre la hierba. No me pises ninguno.", "jardin", nil, nil, w = 4 },
    { "¿Buscando huevos? Los buenos son para mí.", "jardin", "pnj", nil, w = 4 },
    { "Jardín Noble, ya ves. Hasta los duros andan agachados.", "jardin", nil, nil, w = 4 },
    { "Buena fiesta. Mira dónde pisas, que cruje.", "jardin", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "¡Por el huevo que nadie ha encontrado!", "jardin", nil, nil, w = 4 },
    { "Trago por el Jardín Noble, y por las espaldas doloridas.", "jardin", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Que encuentres más huevos que hierbajos.", "jardin", "pnj", nil, w = 4 },
    { "Me voy a escarbar. Tú a lo tuyo.", "jardin", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Gracias. Mejor que un huevo con premio.", "jardin", nil, nil, w = 4 },
})
add("rustre", MEET, "acts", {
    { "se toca el pecho por los viejos y saluda a {cible}", "lunaire", nil, "main", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Festival Lunar. Acuérdate de tus mayores, anda.", "lunaire", nil, nil, w = 4 },
    { "Los ancianos reparten monedas. A ver si cae alguna.", "lunaire", nil, nil, w = 4 },
    { "Buen festival. Que tus abuelos no tengan queja de ti.", "lunaire", nil, nil, w = 4 },
    { "Cohetes y banquetes por los ancestros. Ellos sí que sabían.", "lunaire", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "¡Por los viejos! Que aguantaron lo suyo.", "lunaire", nil, nil, w = 4 },
    { "Trago por los de antes, que sin ellos ni jarra habría.", "lunaire", nil, "chope", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Que tus viejos te echen un ojo desde donde estén.", "lunaire", nil, nil, w = 4 },
    { "Me voy. Saluda a los ancianos si vas al Claro.", "lunaire", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Gracias. Mi abuela te habría dado de cenar.", "lunaire", nil, nil, w = 4 },
})
add("rustre", MEET, "acts", {
    { "se golpea el pecho ante {cible} por los que ya no están", "moissons", nil, "main mine", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Buen Festival de la Cosecha. Acuérdate de los que faltan.", "moissons", nil, nil, w = 4 },
    { "Hay banquete por los caídos. No les hagas un feo.", "moissons", nil, nil, w = 4 },
    { "Cosecha hecha, y algunos no están para verla. Va por ellos.", "moissons", nil, nil, w = 4 },
    { "Días de comer bien y recordar a los compañeros.", "moissons", "moimort", nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "¡Por los que cayeron cubriéndonos!", "moissons", nil, nil, w = 4 },
    { "Este va por los caídos. Hasta el fondo.", "moissons", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Cuídate. No quiero brindar por ti el año que viene.", "moissons", "pnj mort", nil, w = 4 },
    { "Guarda memoria de los buenos. Adiós.", "moissons", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Gracias. Así se porta un compañero.", "moissons", nil, nil, w = 4 },
})
add("rustre", MEET, "acts", {
    { "saluda a {cible} con aire de feriante", "sombrelune", nil, "main", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Ha llegado la Feria de la Luna Negra. Vigila la bolsa.", "sombrelune", nil, nil, w = 4 },
    { "¿Vas a la feria? No te dejes desplumar en los juegos.", "sombrelune", nil, nil, w = 4 },
    { "Sayge anda echando la buenaventura. Que te diga algo decente.", "sombrelune", nil, nil, w = 4 },
    { "Ya está montada la feria. Hay de todo.", "sombrelune", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "¡Por Silas Lunanegra y sus juegos amañados!", "sombrelune", nil, nil, w = 4 },
    { "Trago por la feria, y por las monedas que se quedan allí.", "sombrelune", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Que ganes algo que no sea basura.", "sombrelune", nil, nil, w = 4 },
    { "Me largo a la feria. O a pensarlo, al menos.", "sombrelune", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Gracias. Mejor que cualquier premio de tómbola.", "sombrelune", nil, nil, w = 4 },
})
---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "desea a {cible} felices fiestas de invierno con una inclinación", "voiledhiver", nil, "tete", w = 4 },
})
add("noble", MEET, "speech", {
    { "Te deseo un venturoso Festival de Invierno.", "voiledhiver", nil, nil, w = 4 },
    { "Que la temporada de la alegría colme tu casa de paz.", "voiledhiver", nil, nil, w = 4 },
    { "El Festival de Invierno nos recuerda el valor de dar sin esperar nada.", "voiledhiver", nil, nil, w = 4 },
    { "Que el Gran Padre Invierno sea generoso contigo y con los tuyos.", "voiledhiver", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por el Festival de Invierno y por quienes se sientan a nuestra mesa.", "voiledhiver", nil, nil, w = 4 },
    { "Brindo para que a nadie le falte abrigo ni compañía.", "voiledhiver", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que la paz de estas fiestas te acompañe. Adiós.", "voiledhiver", nil, nil, w = 4 },
    { "Recibe mis mejores deseos para lo que queda de festival.", "voiledhiver", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Tu gentileza honra el Festival de Invierno.", "voiledhiver", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {cible} con la solemnidad de las hogueras", "solstice", nil, "tete", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que las hogueras del Solsticio iluminen tu senda.", "solstice", nil, nil, w = 4 },
    { "Te deseo un Festival de Fuego lleno de dicha.", "solstice", nil, nil, w = 4 },
    { "Sea el fuego de esta fiesta amparo de cuantos se reúnen a su lado.", "solstice", nil, nil, w = 4 },
    { "Cuando arden las hogueras, ningún viajero debería quedar apartado.", "solstice", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por el fuego que convoca a amigos y desconocidos.", "solstice", nil, nil, w = 4 },
    { "Alzo mi copa por el Solsticio de Verano y por tu buena estrella.", "solstice", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que la llama del Solsticio te guarde. Adiós.", "solstice", nil, nil, w = 4 },
    { "Parte en paz, y que no te falte una hoguera amiga.", "solstice", "pnj", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Tu bondad alumbra como las hogueras de esta fiesta.", "solstice", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {cible} con mucha compostura entre tanta calabaza", "sanssaint", nil, "tete", w = 4 },
})
add("noble", MEET, "speech", {
    { "Honremos la libertad que los Renegados ganaron frente a la Plaga.", "sanssaint", "moimort", nil, w = 4 },
    { "Que ninguna travesura turbe tu paz en estas fiestas.", "sanssaint", nil, nil, w = 4 },
    { "Cuando arde el Hombre de Mimbre, se recuerda una liberación.", "sanssaint", nil, nil, w = 4 },
    { "Te deseo que el trato te sea siempre más propicio que el truco.", "sanssaint", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por quienes rompieron las cadenas de la Plaga.", "sanssaint", nil, nil, w = 4 },
    { "Por la libertad, que también merece su fiesta.", "sanssaint", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que ningún jinete sin cabeza se cruce en tu camino.", "sanssaint", nil, nil, w = 4 },
    { "Guárdate de las sombras traviesas. Adiós.", "sanssaint", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Has tenido conmigo el mejor de los tratos.", "sanssaint", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {cible} con galante cortesía", "amour", nil, "tete", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que el afecto que flota en el aire alcance también tu puerta.", "amour", nil, nil, w = 4 },
    { "En estos días de Amor en el aire, recibe mi sincero aprecio.", "amour", nil, nil, w = 4 },
    { "Todo gesto de cariño merece ser correspondido con cortesía.", "amour", nil, nil, w = 4 },
    { "Que no te falte quien piense en ti con ternura.", "amour", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por los afectos leales, que no necesitan perfume.", "amour", nil, nil, w = 4 },
    { "Por quienes amamos, estén cerca o lejos.", "amour", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que el cariño de los tuyos te acompañe. Adiós.", "amour", nil, nil, w = 4 },
    { "Me despido deseándote afectos duraderos.", "amour", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Tu atención vale más que cualquier obsequio.", "amour", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {cible} con la dulzura que pide la Semana de los Niños", "enfants", nil, "mine", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que en la Semana de los Niños ninguna criatura se sienta sola.", "enfants", nil, nil, w = 4 },
    { "Mostrar a un huérfano la vida de un héroe es labor muy digna.", "enfants", nil, nil, w = 4 },
    { "Que la risa de los pequeños alegre tu jornada.", "enfants", nil, nil, w = 4 },
    { "Estos días nos recuerdan a quién debemos proteger.", "enfants", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por los niños sin hogar, que hallen uno en nuestro afecto.", "enfants", nil, nil, w = 4 },
    { "Por las supervisoras de huérfanos y su paciencia.", "enfants", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Sé ejemplo para los pequeños. Adiós.", "enfants", nil, nil, w = 4 },
    { "Que la inocencia que celebramos te acompañe.", "enfants", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Los niños aprenden de gestos como este.", "enfants", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {cible} con ademán festivo", "artifices", nil, "main", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que la celebración de Azeroth llene de luz tu ánimo.", "artifices", nil, nil, w = 4 },
    { "Te deseo una feliz fiesta de fuegos artificiales.", "artifices", nil, nil, w = 4 },
    { "Cuando Azeroth celebra, hasta las penas callan un momento.", "artifices", nil, nil, w = 4 },
    { "Que cada estallido sea un augurio de fortuna para ti.", "artifices", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por Azeroth y por sus días de júbilo.", "artifices", nil, nil, w = 4 },
    { "Que nuestra alegría brille como los fuegos.", "artifices", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que la fiesta te sea grata. Adiós.", "artifices", nil, nil, w = 4 },
    { "Disfruta de las luces, y que la fortuna te siga.", "artifices", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Tu gesto merece una salva de luces.", "artifices", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {cible} con la gentileza del Jardín Noble", "jardin", nil, "tete", w = 4 },
})
add("noble", MEET, "speech", {
    { "Te deseo una feliz celebración del Jardín Noble.", "jardin", nil, nil, w = 4 },
    { "Que la fortuna guíe tus ojos hasta lo que se oculta.", "jardin", nil, nil, w = 4 },
    { "El Jardín Noble premia a quien mira con paciencia.", "jardin", nil, nil, w = 4 },
    { "Que estos días florezcan en dichas para ti.", "jardin", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por los jóvenes héroes y los jardines donde crecen.", "jardin", nil, nil, w = 4 },
    { "Brindo por todo lo que aguarda escondido y por quien lo halle.", "jardin", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que tu búsqueda sea fructífera. Adiós.", "jardin", "pnj", nil, w = 4 },
    { "Parte con bien, y pisa con cuidado la hierba.", "jardin", "pnj", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Hallar a alguien como tú es una dicha.", "jardin", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {cible} en memoria de los ancestros", "lunaire", nil, "tete", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que la sabiduría de tus ancestros te guíe en este Festival Lunar.", "lunaire", nil, nil, w = 4 },
    { "Te deseo un Festival Lunar de paz y recuerdo.", "lunaire", nil, nil, w = 4 },
    { "Honrar a quienes nos precedieron es honrarnos a nosotros mismos.", "lunaire", nil, nil, w = 4 },
    { "Que la luna vele por ti y por la memoria de los tuyos.", "lunaire", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por los ancestros, cuya sabiduría aún nos sostiene.", "lunaire", nil, nil, w = 4 },
    { "Por los druidas del Claro de la Luna y su antigua victoria.", "lunaire", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que tus antepasados caminen a tu lado.", "lunaire", nil, nil, w = 4 },
    { "Adiós, y que la luna te sea propicia.", "lunaire", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Los ancestros sonríen ante gestos así.", "lunaire", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {cible} en recuerdo de los héroes caídos", "moissons", nil, "tete mine", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que el Festival de la Cosecha te traiga abundancia y memoria.", "moissons", nil, nil, w = 4 },
    { "Honremos a quienes dieron la vida por sus amigos y aliados.", "moissons", nil, nil, w = 4 },
    { "Ningún banquete es completo sin recordar a los ausentes.", "moissons", nil, nil, w = 4 },
    { "Cuanto ahora cosechamos lo debemos a quienes cayeron.", "moissons", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por los héroes caídos. Que su nombre perdure.", "moissons", nil, nil, w = 4 },
    { "Por la cosecha, y por quienes la hicieron posible con su sacrificio.", "moissons", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que la memoria de los valientes te acompañe.", "moissons", nil, nil, w = 4 },
    { "Ve en paz, y que tu mesa nunca quede vacía.", "moissons", "pnj", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Honras con tus actos a los que nos precedieron.", "moissons", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {cible} con ademán de maestro de ceremonias", "sombrelune", "monte", "corps", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que la Feria de la Luna Negra te depare asombro y buena ventura.", "sombrelune", nil, nil, w = 4 },
    { "Silas Lunanegra ha traído maravillas de todos los rincones de Azeroth.", "sombrelune", nil, nil, w = 4 },
    { "Te deseo temple y agudeza en los juegos de la feria.", "sombrelune", nil, nil, w = 4 },
    { "Ojalá Sayge te anuncie un destino venturoso.", "sombrelune", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por la feria y por quienes la llevan de tierra en tierra.", "sombrelune", nil, nil, w = 4 },
    { "Brindo para que la fortuna te favorezca en cada juego.", "sombrelune", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que disfrutes de la feria. Adiós.", "sombrelune", nil, nil, w = 4 },
    { "Que la fortuna te sonría como mereces.", "sombrelune", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Tu gesto es el mejor premio de la feria.", "sombrelune", nil, nil, w = 4 },
})
---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "saluda a {cible} con aire de quien esconde un regalo", "voiledhiver", nil, "yeux", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Dicen que el Gran Padre Invierno sabe quién se ha portado mal.", "voiledhiver", nil, nil, w = 4 },
    { "Hay paquetes que es mejor no sacudir antes de tiempo.", "voiledhiver", nil, nil, w = 4 },
    { "Algunos muñecos de nieve miran demasiado fijo. Yo solo aviso.", "voiledhiver", nil, nil, w = 4 },
    { "Sé lo que hay en ciertas cajas. No pienso decirlo.", "voiledhiver", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por lo que aguarda envuelto, sea lo que sea.", "voiledhiver", nil, nil, w = 4 },
    { "Por el anciano que entra en todas partes sin que nadie pregunte cómo.", "voiledhiver", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Cuenta tus regalos antes de darte la vuelta.", "voiledhiver", nil, nil, w = 4 },
    { "Volveremos a vernos cuando se abra lo que está cerrado.", "voiledhiver", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Alguien lo ha apuntado en su lista, créeme.", "voiledhiver", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {cible} como si leyera en las llamas", "solstice", nil, "yeux", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Las llamas cuentan cosas en el Solsticio. No todas amables.", "solstice", nil, nil, w = 4 },
    { "Quien salta una hoguera deja algo atrás. O eso se susurra.", "solstice", nil, nil, w = 4 },
    { "Fíjate en el humo. A veces dibuja nombres.", "solstice", nil, nil, w = 4 },
    { "No todas las hogueras las enciende quien tú crees.", "solstice", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por las cenizas, que son las que recuerdan.", "solstice", nil, nil, w = 4 },
    { "Por el fuego, que escucha y calla.", "solstice", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "No mires demasiado tiempo las brasas.", "solstice", nil, nil, w = 4 },
    { "El fuego ya me ha dicho que volveré a encontrarte.", "solstice", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Echaré tu nombre al fuego, pero para bien.", "solstice", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "observa a {cible} como quien mira tras una máscara", "sanssaint", nil, "yeux", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Las calabazas sonríen. Pregúntate de qué.", "sanssaint", nil, nil, w = 4 },
    { "Cuentan que el Jinete sigue buscando una cabeza. Cuida la tuya.", "sanssaint", nil, nil, w = 4 },
    { "No todo lo que va disfrazado lleva disfraz.", "sanssaint", nil, nil, w = 4 },
    { "El mimbre guarda secretos antes de arder.", "sanssaint", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por los que volvieron y no olvidan.", "sanssaint", nil, nil, w = 4 },
    { "Por la risa que se oye donde no hay nadie.", "sanssaint", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Si oyes cascos a tu espalda, no preguntes.", "sanssaint", nil, nil, w = 4 },
    { "Truco o trato... Ya sabrás cuál te ha tocado.", "sanssaint", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Te libras del truco.", "sanssaint", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {cible} como quien adivina un nombre secreto", "amour", nil, "yeux", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Alguien guarda un regalo y no se atreve a entregarlo.", "amour", nil, nil, w = 4 },
    { "El aire de estos días embruja. Respira con cautela.", "amour", "moimort", nil, w = 4 },
    { "Ciertos perfumes dicen más de la cuenta.", "amour", nil, nil, w = 4 },
    { "Hasta los guardias suspiran estos días. Algo se cuece.", "amour", "garde", nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por los nombres que se piensan y no se pronuncian.", "amour", nil, nil, w = 4 },
    { "Por las cartas sin firma.", "amour", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Si recibes un regalo sin nombre, piensa despacio.", "amour", nil, nil, w = 4 },
    { "El aire sabe a quién echas de menos.", "amour", "moimort", nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Guardaré el secreto de tu buen corazón.", "amour", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {cible} recordando quizá su propia infancia", "enfants", nil, "yeux", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Los niños ven cosas que los mayores ya no miran.", "enfants", nil, nil, w = 4 },
    { "Cada huérfano guarda una historia. No todas se cuentan.", "enfants", nil, nil, w = 4 },
    { "Ojo con lo que dices: hay oídos pequeños muy atentos.", "enfants", nil, nil, w = 4 },
    { "Algún huérfano de esta semana dará que hablar. Lo presiento.", "enfants", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por los héroes que aún no levantan un palmo del suelo.", "enfants", nil, nil, w = 4 },
    { "Por el niño que fuimos, si alguien se acuerda.", "enfants", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Recuerda que los pequeños lo recuerdan todo.", "enfants", nil, nil, w = 4 },
    { "Un niño preguntará por ti algún día. Ten lista la respuesta.", "enfants", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Hasta un niño habría visto tu buen fondo.", "enfants", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "saluda a {cible} como quien aguarda un estallido", "artifices", nil, "yeux", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Entre dos estallidos se dicen cosas que nadie más oye.", "artifices", nil, nil, w = 4 },
    { "No todas las luces del cielo son de la fiesta. Mira bien.", "artifices", nil, nil, w = 4 },
    { "Tanto ruido es buen momento para un secreto.", "artifices", nil, nil, w = 4 },
    { "Cuenta los cohetes. Si sobra uno, pregúntate quién lo lanzó.", "artifices", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por lo que ocultan las luces.", "artifices", nil, nil, w = 4 },
    { "Por el silencio que viene tras el trueno.", "artifices", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Cuando estalle el siguiente, ya no me verás.", "artifices", "jour matin", nil, w = 4 },
    { "Que ningún fogonazo delate tus pasos.", "artifices", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Hay gestos que brillan sin hacer ruido.", "artifices", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {cible} como si supiera dónde está cada huevo", "jardin", nil, "yeux", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Lo mejor escondido suele estar donde ya has mirado.", "jardin", nil, nil, w = 4 },
    { "Alguien puso esos huevos ahí. Nadie ha visto quién.", "jardin", nil, nil, w = 4 },
    { "No todos los huevos de la hierba quieren ser encontrados.", "jardin", nil, nil, w = 4 },
    { "Sé de un rincón. No, mejor no.", "jardin", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por lo que se oculta a simple vista.", "jardin", nil, nil, w = 4 },
    { "Por la cáscara y por lo que calla dentro.", "jardin", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Vuelve a mirar detrás de ti antes de irte.", "jardin", "pnj", nil, w = 4 },
    { "La hierba guarda memoria de tus pasos.", "jardin", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Te has ganado una pista, pero otro día.", "jardin", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "saluda a {cible} como si alguien más mirara por encima de su hombro", "lunaire", nil, "yeux", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Los ancianos escuchan estos días. Habla con tino.", "lunaire", nil, nil, w = 4 },
    { "La luna recuerda lo que las familias olvidan.", "lunaire", nil, nil, w = 4 },
    { "Cierto mal antiguo fue vencido. Los druidas no lo cuentan todo.", "lunaire", nil, nil, w = 4 },
    { "Una moneda de antepasado pesa más de lo que parece.", "lunaire", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por las voces que el Claro aún guarda.", "lunaire", nil, nil, w = 4 },
    { "Por quienes partieron y todavía aconsejan.", "lunaire", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Si un anciano te llama por tu nombre, acércate.", "lunaire", nil, nil, w = 4 },
    { "La luna sabrá dónde encontrarte.", "lunaire", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Los de antes toman nota.", "lunaire", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {cible} como quien cuenta las sillas vacías", "moissons", nil, "yeux", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "En el banquete de la cosecha siempre hay un sitio que nadie ocupa.", "moissons", nil, nil, w = 4 },
    { "Los caídos no comen, pero tal vez escuchen.", "moissons", nil, nil, w = 4 },
    { "Cada espiga guarda un nombre, dicen los más viejos.", "moissons", nil, nil, w = 4 },
    { "Lo que se siega no siempre se pierde.", "moissons", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por el sitio vacío.", "moissons", nil, nil, w = 4 },
    { "Por los nombres que el viento del campo repite.", "moissons", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Recuerda un nombre antes de dormir.", "moissons", nil, nil, w = 4 },
    { "Algún caído vela por ti. No preguntes quién.", "moissons", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Los ausentes también lo han visto.", "moissons", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {cible} como quien va a echar la buenaventura", "sombrelune", nil, "yeux", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Sayge ve cosas. Algunas preferirías no saberlas.", "sombrelune", nil, nil, w = 4 },
    { "La Luna Negra no llega a ningún sitio por casualidad.", "sombrelune", nil, nil, w = 4 },
    { "Entre las carpas hay rarezas que no figuran en ningún cartel.", "sombrelune", nil, nil, w = 4 },
    { "Silas sonríe mucho. Me pregunto qué cobra en realidad.", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por la fortuna, aunque venga torcida.", "sombrelune", nil, nil, w = 4 },
    { "Por las carpas que no dejan ver su interior.", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Si Sayge te pregunta, piensa bien la respuesta.", "sombrelune", nil, nil, w = 4 },
    { "Tu suerte ya está echada. Ve a averiguarla.", "sombrelune", "pnj", nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Los astros de la feria lo sabían.", "sombrelune", nil, nil, w = 4 },
})
---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "saluda a {cible} agitando unos cascabeles imaginarios", "voiledhiver", nil, "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Feliz Festival de Invierno! Yo vengo sin envolver.", "voiledhiver", nil, nil, w = 4 },
    { "¡Si ves al Gran Padre Invierno, dile que me he portado casi bien!", "voiledhiver", nil, nil, w = 4 },
    { "¡Temporada de alegría! ¡Me he apuntado [el primero|la primera]!", "voiledhiver", nil, nil, w = 4 },
    { "¡Ojo con las bolas de nieve! Yo las atrapo todas con la cara.", "voiledhiver", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los regalos que aún no sé que no quería!", "voiledhiver", nil, nil, w = 4 },
    { "¡Salud! Que el Festival de Invierno nos pille con la jarra llena.", "voiledhiver", nil, "chope", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a envolver regalos! Es decir, a enredarme en cintas.", "voiledhiver", nil, nil, w = 4 },
    { "¡Buen festival! Y guarda algo para mí, aunque sea el lazo.", "voiledhiver", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Lo pongo arriba en mi lista de cosas bonitas.", "voiledhiver", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {cible} fingiendo apagarse una chispa de la manga", "solstice", nil, "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Feliz Solsticio! Aún conservo las dos cejas.", "solstice", nil, nil, w = 4 },
    { "¡Hogueras por todas partes! Mi capa está muy preocupada.", "solstice cape", nil, nil, w = 4 },
    { "¡Si me ves echando humo, es la fiesta!", "solstice", nil, nil, w = 4 },
    { "¡Festival de Fuego! Yo me encargo de admirarlo desde lejos.", "solstice", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por las hogueras! Y por el cubo de agua, que nunca se sabe.", "solstice", nil, nil, w = 4 },
    { "¡Brindo por el Solsticio, que viene con luz de regalo!", "solstice", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy antes de que alguien me confunda con leña!", "solstice", nil, nil, w = 4 },
    { "¡Que tu hoguera sea la más presumida! Adiós.", "solstice", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te mereces una hoguera con tu nombre.", "solstice", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {cible} con un susto de mentirijillas", "sanssaint", nil, "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Buu! ¿Nada? Llevo practicando un buen rato.", "sanssaint", nil, nil, w = 4 },
    { "¡Truco o trato! Acepto ambos, pero prefiero el segundo.", "sanssaint", nil, nil, w = 4 },
    { "¡Si ves una cabeza suelta, no es mía!", "sanssaint", nil, nil, w = 4 },
    { "¡Fiesta de calabazas! Me han confundido con una y no me quejo.", "sanssaint", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los caramelos, y por las muelas que sobrevivan!", "sanssaint", "moimort", nil, w = 4 },
    { "¡Brindo por el tabernero que no se atreva con el truco!", "sanssaint", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a asustar a alguien más fácil!", "sanssaint", nil, nil, w = 4 },
    { "¡Que todos tus trucos sean de los que dan risa!", "sanssaint", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te libras de mi terrible truco.", "sanssaint", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {cible} lanzando pétalos imaginarios", "amour", nil, "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Amor en el aire! Ya he estornudado dos veces.", "amour", "moimort", nil, w = 4 },
    { "¡Feliz fiesta del amor! Acepto regalos de todos los tamaños.", "amour", nil, nil, w = 4 },
    { "¡Voy tan [perfumado|perfumada] que me piropeo [solo|sola]!", "amour", nil, nil, w = 4 },
    { "¡Si me ves suspirar, avísame, que no es propio de mí!", "amour", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por el amor, y por los dulces que lo acompañan!", "amour", nil, nil, w = 4 },
    { "¡Salud por mis admiradores, dondequiera que se escondan!", "amour", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a esperar regalos! [Sentado|Sentada], por si tardan.", "amour", nil, nil, w = 4 },
    { "¡Que te lluevan los obsequios, menos sobre la cabeza!", "amour", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Casi me enamoro, pero ya se me pasa.", "amour", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {cible} como se saluda a un crío travieso", "enfants", "pnj", "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Semana de los Niños! Por fin alguien de mi madurez.", "enfants", nil, nil, w = 4 },
    { "¡Cuidado, vienen huérfanos con preguntas sin fin!", "enfants", nil, nil, w = 4 },
    { "¡Feliz semana! Me han pedido un helado y luego otro.", "enfants", nil, nil, w = 4 },
    { "¡Si un niño pregunta, yo soy un héroe muy importante!", "enfants", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los pequeños, que mandan mucho más que nosotros!", "enfants", nil, nil, w = 4 },
    { "¡Salud! Sin pasarse, que hay niños delante.", "enfants", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy, que me han retado al escondite!", "enfants", nil, nil, w = 4 },
    { "¡Que ningún crío te gane a las adivinanzas!", "enfants", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Eso merece un globo.", "enfants", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {cible} imitando el estallido de un cohete", "artifices", nil, "voix", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Pum! Perdón, me he contagiado de la fiesta.", "artifices", nil, nil, w = 4 },
    { "¡Fuegos artificiales! Voy a tener el cuello torcido toda la semana.", "artifices", nil, nil, w = 4 },
    { "¡Feliz fiesta! Grita, que con los petardos no oigo nada.", "artifices", "jour matin", nil, w = 4 },
    { "¡Me han dado un cohete y nadie ha pensado en las consecuencias!", "artifices", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los cohetes que suben y no vuelven a buscarme!", "artifices", nil, nil, w = 4 },
    { "¡Salud! Antes de que otro estallido me lo derrame.", "artifices", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy, que un cohete lleva mi nombre!", "artifices", nil, nil, w = 4 },
    { "¡Que todo lo que te explote sea de colores!", "artifices", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te lanzaría un cohete de honor, pero no me dejan.", "artifices", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {cible} haciendo como que busca huevos por todas partes", "jardin", nil, "yeux", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Feliz Jardín Noble! He encontrado tres piedras muy ovaladas.", "jardin", nil, nil, w = 4 },
    { "¡Si ves un huevo, grita! Bajito, que hay competencia.", "jardin", nil, nil, w = 4 },
    { "¡De tanto andar a gatas se me olvida saludar de pie!", "jardin", "moitauren", nil, w = 4 },
    { "¡Huevos por todas partes! Menos donde miro yo.", "jardin", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los huevos enteros, que los aplastados ya los pisé yo!", "jardin", nil, nil, w = 4 },
    { "¡Salud! Que el Jardín Noble no nos deje la espalda doblada.", "jardin", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a buscar huevos antes de que los empollen!", "jardin", nil, nil, w = 4 },
    { "¡Que no te salga pollo ninguno! Adiós.", "jardin", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te guardaré un huevo, si no me lo como antes.", "jardin", "moimort", nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {cible} haciendo tintinear monedas imaginarias", "lunaire", nil, "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Feliz Festival Lunar! Mis ancestros dicen que me peine.", "lunaire", nil, nil, w = 4 },
    { "¡Banquetes por los antepasados! Qué considerados fueron.", "lunaire", nil, nil, w = 4 },
    { "¡Honra a tus mayores! Los míos aún me riñen desde lejos.", "lunaire", nil, nil, w = 4 },
    { "¡Voy a presentar mis respetos! Los tengo un poco arrugados.", "lunaire", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los abuelos, que nunca se equivocaban según ellos!", "lunaire", nil, nil, w = 4 },
    { "¡Salud! Los ancestros beben con la imaginación y nosotros por ellos.", "lunaire", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a buscar ancianos, que reparten monedas!", "lunaire", nil, nil, w = 4 },
    { "¡Que tus antepasados no te saquen los colores!", "lunaire", "moimort", nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Se lo cuento a mis ancestros para que presuman.", "lunaire", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {cible} palmeándose la panza ante la cosecha", "moissons", "moimort", "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Feliz Festival de la Cosecha! Hay mesa para todos.", "moissons", nil, nil, w = 4 },
    { "¡Cosecha abundante! Mi cinturón ya ha presentado su queja.", "moissons ceinture", "moimort", nil, w = 4 },
    { "¡Banquete por los héroes! Ellos querrían que repitiera.", "moissons", "moimort", nil, w = 4 },
    { "¡Por los valientes comemos, y con mucho empeño!", "moissons", "moimort", nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los héroes, que bien se ganaron su fiesta!", "moissons", nil, nil, w = 4 },
    { "¡Salud por los caídos! Que rían con nosotros, estén donde estén.", "moissons", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy al banquete antes de que solo queden nabos!", "moissons", "moimort", nil, w = 4 },
    { "¡Que tu granero engorde más que yo! Adiós.", "moissons", "moimort", nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te cedo el último panecillo. Casi.", "moissons", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {cible} con un ademán de malabarista", "sombrelune", nil, "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Ha llegado la feria! Mi dinero ya se está despidiendo.", "sombrelune", nil, nil, w = 4 },
    { "¡Pasen y vean! Bueno, pasa tú, que mi bolsa ya ha visto bastante.", "sombrelune", nil, nil, w = 4 },
    { "¡Sayge me anunció grandes cosas! No dijo si buenas.", "sombrelune", nil, nil, w = 4 },
    { "¡A la Feria de la Luna Negra! Allí mi puntería da espectáculo.", "sombrelune", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los juegos, y porque alguna vez acertemos!", "sombrelune", nil, nil, w = 4 },
    { "¡Salud! Por Silas, que se queda con nuestras monedas tan contento.", "sombrelune", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a perder con dignidad en la feria!", "sombrelune", nil, nil, w = 4 },
    { "¡Que te toque el premio gordo y no sepas dónde meterlo!", "sombrelune", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te has ganado un premio imaginario.", "sombrelune", nil, nil, w = 4 },
})

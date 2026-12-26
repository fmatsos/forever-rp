local _, FRP = ...

-- Pieces of the feasts of the calendar, Spanish (esES and esMX, neutral wording). Same format as Pieces.lua.

local MEET = "greet friend"

local add = FRP.addPieces("es")

---------------------------------------------------------------- Rough
add("rough", MEET, "acts", {
    { "saluda a {target} con el buen humor de las fiestas de invierno", "winterveil", nil, "face", w = 4 },
})
add("rough", MEET, "speech", {
    { "¡Buen Festival de Invierno! Y no me vengas con caras largas.", "winterveil", nil, nil, w = 4 },
    { "El Gran Padre Invierno anda suelto. A ver qué te deja.", "winterveil", nil, nil, w = 4 },
    { "¿Ya tienes regalos, o esperas a que te caigan del cielo?", "winterveil", nil, nil, w = 4 },
    { "Festival de Invierno, ¿eh? Hasta yo ando de buenas.", "winterveil", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "¡Por el viejo de la barba! Que no se olvide de nadie.", "winterveil", nil, nil, w = 4 },
    { "Bebe. En el Festival de Invierno nadie se libra.", "winterveil", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Que el Gran Padre Invierno te traiga algo que sirva.", "winterveil", nil, nil, w = 4 },
    { "Me largo. Buen festival, y no le pegues a ningún muñeco de nieve.", "winterveil", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Gracias. Esto sí que es un regalo, y sin lazo.", "winterveil", nil, nil, w = 4 },
})
add("rough", MEET, "acts", {
    { "saluda con el puño en alto a {target} por las hogueras", "midsummer", nil, "hand", w = 4 },
})
add("rough", MEET, "speech", {
    { "Las hogueras ya arden. Arrima leña, que no arden solas.", "midsummer", "npc", nil, w = 4 },
    { "¡Buen Solsticio! No te chamusques las cejas.", "midsummer", nil, nil, w = 4 },
    { "Festival de Fuego, ¿eh? A mí que me den una hoguera grande.", "midsummer", nil, nil, w = 4 },
    { "Huele a humo por todas partes. Así da gusto.", "midsummer", "selfundead", nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "¡Por las hogueras! Que aguanten más que tú y que yo.", "midsummer", nil, nil, w = 4 },
    { "Trago largo por el Solsticio, y que arda lo que sobre.", "midsummer", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Que no se te apague la hoguera.", "midsummer", nil, nil, w = 4 },
    { "Me voy a ver arder algo. Buen Solsticio.", "midsummer", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Gracias. Tienes más chispa que una fogata.", "midsummer", nil, nil, w = 4 },
})
add("rough", MEET, "acts", {
    { "saluda a {target} con una mueca de calabaza", "hallowsend", nil, "face", w = 4 },
})
add("rough", MEET, "speech", {
    { "¿Truco o trato? Elige rápido.", "hallowsend", nil, nil, w = 4 },
    { "Cuidado con el Jinete decapitado. Sujétate bien la cabeza.", "hallowsend", nil, nil, w = 4 },
    { "Calabazas hasta en la sopa. Buena fiesta.", "hallowsend", "selfundead", nil, w = 4 },
    { "Esta fiesta es cosa de los Renegados. Y saben montarla.", "hallowsend", "selfundead", nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "¡Por el Hombre de Mimbre! Que arda bien.", "hallowsend", nil, nil, w = 4 },
    { "Trago por los Renegados, que se soltaron de la Plaga.", "hallowsend", "selfundead", nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Que los taberneros no te la jueguen.", "hallowsend", "innkeeper", nil, w = 4 },
    { "Yo me esfumo antes de que salga el tipo sin cabeza.", "hallowsend", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Gracias. Esto es trato y no truco.", "hallowsend", nil, nil, w = 4 },
})
add("rough", MEET, "acts", {
    { "saluda a {target} con un guiño de buena vecindad", "love", nil, "eyes", w = 4 },
})
add("rough", MEET, "speech", {
    { "Algo flota en el aire. A ver si no es contagioso.", "love", nil, nil, w = 4 },
    { "Todo el mundo intercambiando regalitos. Qué empalago.", "love", nil, nil, w = 4 },
    { "Amor en el aire, dicen. Yo solo huelo colonia.", "love", "selfundead", nil, w = 4 },
    { "Buena fiesta. Y ni se te ocurra ponerte cursi.", "love", "npc", nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "Por los amigos, que de amoríos ya hablan otros.", "love", nil, nil, w = 4 },
    { "Trago por quien te aguanta. Que tiene mérito.", "love", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Que alguien te regale algo que valga la pena.", "love", nil, nil, w = 4 },
    { "Me voy antes de que me perfumen.", "love", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Gracias. No te pongas {tierno|tierna}, pero gracias.", "love", nil, nil, w = 4 },
})
add("rough", MEET, "acts", {
    { "alza la mano hacia {target} con la paciencia de quien pastorea críos", "children", nil, "hand", w = 4 },
})
add("rough", MEET, "speech", {
    { "Semana de los Niños. Ojo, que corretean entre los tobillos.", "children", nil, nil, w = 4 },
    { "Los huérfanos andan de paseo. Cuidado con las palabrotas.", "children", nil, nil, w = 4 },
    { "Buena semana. Si ves a un crío con un globo, déjalo en paz.", "children", nil, nil, w = 4 },
    { "Hasta el más bruto se lleva de paseo a un huérfano estos días.", "children", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "Por los críos, que aguantan más que muchos grandullones.", "children", nil, nil, w = 4 },
    { "Trago por quienes cuidan a los huérfanos.", "children", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Cuida a los renacuajos. Adiós.", "children", nil, nil, w = 4 },
    { "Me voy, que los críos no esperan.", "children", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Gracias. Así se enseña a los críos, con el ejemplo.", "children", nil, nil, w = 4 },
})
add("rough", MEET, "acts", {
    { "señala hacia lo alto al saludar a {target}", "fireworks", nil, "hand", w = 4 },
})
add("rough", MEET, "speech", {
    { "Fuegos artificiales toda la noche. Aquí no duerme nadie.", "fireworks", "selfundead", nil, w = 4 },
    { "¡Buena fiesta! Si algo silba, agáchate.", "fireworks", nil, nil, w = 4 },
    { "Vaya estruendo arman con los cohetes. Me encanta.", "fireworks", nil, nil, w = 4 },
    { "Azeroth de jarana. No seré yo quien se queje.", "fireworks", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "¡Por la pólvora bien gastada!", "fireworks", nil, nil, w = 4 },
    { "Trago antes de que otro petardo me lo tire.", "fireworks", "day morning", nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Que no te reviente un cohete cerca.", "fireworks", nil, nil, w = 4 },
    { "Me voy a buscar buen sitio para ver los cohetes.", "fireworks", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Gracias. Te has lucido más que los cohetes.", "fireworks", nil, nil, w = 4 },
})
add("rough", MEET, "acts", {
    { "saluda a {target} sin quitar ojo a la hierba", "noblegarden", nil, "eyes", w = 4 },
})
add("rough", MEET, "speech", {
    { "Huevos escondidos entre la hierba. No me pises ninguno.", "noblegarden", nil, nil, w = 4 },
    { "¿Buscando huevos? Los buenos son para mí.", "noblegarden", "npc", nil, w = 4 },
    { "Jardín Noble, ya ves. Hasta los duros andan agachados.", "noblegarden", nil, nil, w = 4 },
    { "Buena fiesta. Mira dónde pisas, que cruje.", "noblegarden", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "¡Por el huevo que nadie ha encontrado!", "noblegarden", nil, nil, w = 4 },
    { "Trago por el Jardín Noble, y por las espaldas doloridas.", "noblegarden", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Que encuentres más huevos que hierbajos.", "noblegarden", "npc", nil, w = 4 },
    { "Me voy a escarbar. Tú a lo tuyo.", "noblegarden", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Gracias. Mejor que un huevo con premio.", "noblegarden", nil, nil, w = 4 },
})
add("rough", MEET, "acts", {
    { "se toca el pecho por los viejos y saluda a {target}", "lunar", nil, "hand", w = 4 },
})
add("rough", MEET, "speech", {
    { "Festival Lunar. Acuérdate de tus mayores, anda.", "lunar", nil, nil, w = 4 },
    { "Los ancianos reparten monedas. A ver si cae alguna.", "lunar", nil, nil, w = 4 },
    { "Buen festival. Que tus abuelos no tengan queja de ti.", "lunar", nil, nil, w = 4 },
    { "Cohetes y banquetes por los ancestros. Ellos sí que sabían.", "lunar", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "¡Por los viejos! Que aguantaron lo suyo.", "lunar", nil, nil, w = 4 },
    { "Trago por los de antes, que sin ellos ni jarra habría.", "lunar", nil, "mug", w = 4 },
})
add("rough", "farewell", "speech", {
    { "Que tus viejos te echen un ojo desde donde estén.", "lunar", nil, nil, w = 4 },
    { "Me voy. Saluda a los ancianos si vas al Claro.", "lunar", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Gracias. Mi abuela te habría dado de cenar.", "lunar", nil, nil, w = 4 },
})
add("rough", MEET, "acts", {
    { "se golpea el pecho ante {target} por los que ya no están", "harvest", nil, "hand face", w = 4 },
})
add("rough", MEET, "speech", {
    { "Buen Festival de la Cosecha. Acuérdate de los que faltan.", "harvest", nil, nil, w = 4 },
    { "Hay banquete por los caídos. No les hagas un feo.", "harvest", nil, nil, w = 4 },
    { "Cosecha hecha, y algunos no están para verla. Va por ellos.", "harvest", nil, nil, w = 4 },
    { "Días de comer bien y recordar a los compañeros.", "harvest", "selfundead", nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "¡Por los que cayeron cubriéndonos!", "harvest", nil, nil, w = 4 },
    { "Este va por los caídos. Hasta el fondo.", "harvest", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Cuídate. No quiero brindar por ti el año que viene.", "harvest", "npc undead", nil, w = 4 },
    { "Guarda memoria de los buenos. Adiós.", "harvest", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Gracias. Así se porta un compañero.", "harvest", nil, nil, w = 4 },
})
add("rough", MEET, "acts", {
    { "saluda a {target} con aire de feriante", "darkmoon", nil, "hand", w = 4 },
})
add("rough", MEET, "speech", {
    { "Ha llegado la Feria de la Luna Negra. Habrá que verla.", "darkmoon", nil, nil, w = 4 },
    { "¿Vas a la feria? No te dejes desplumar en los juegos.", "darkmoon", nil, nil, w = 4 },
    { "Sayge anda echando la buenaventura. Que te diga algo decente.", "darkmoon", nil, nil, w = 4 },
    { "Ya está montada la feria. Hay de todo.", "darkmoon", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "¡Por Silas Lunanegra y sus juegos amañados!", "darkmoon", nil, nil, w = 4 },
    { "Trago por la feria, y por las monedas que se quedan allí.", "darkmoon", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Que ganes algo que no sea basura.", "darkmoon", nil, nil, w = 4 },
    { "Me largo a la feria. O a pensarlo, al menos.", "darkmoon", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Gracias. Mejor que cualquier premio de tómbola.", "darkmoon", nil, nil, w = 4 },
})
---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "desea a {target} felices fiestas de invierno con una inclinación", "winterveil", nil, "head", w = 4 },
})
add("noble", MEET, "speech", {
    { "Te deseo un venturoso Festival de Invierno.", "winterveil", nil, nil, w = 4 },
    { "Que la temporada de la alegría colme tu casa de paz.", "winterveil", nil, nil, w = 4 },
    { "El Festival de Invierno nos recuerda el valor de dar sin esperar nada.", "winterveil", nil, nil, w = 4 },
    { "Que el Gran Padre Invierno sea generoso contigo y con los tuyos.", "winterveil", "undead", nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por el Festival de Invierno y por quienes se sientan a nuestra mesa.", "winterveil", nil, nil, w = 4 },
    { "Brindo para que a nadie le falte abrigo ni compañía.", "winterveil", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que la paz de estas fiestas te acompañe. Adiós.", "winterveil", nil, nil, w = 4 },
    { "Recibe mis mejores deseos para lo que queda de festival.", "winterveil", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Tu gentileza honra el Festival de Invierno.", "winterveil", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {target} con la solemnidad de las hogueras", "midsummer", nil, "head", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que las hogueras del Solsticio iluminen tu senda.", "midsummer", nil, nil, w = 4 },
    { "Te deseo un Festival de Fuego lleno de dicha.", "midsummer", nil, nil, w = 4 },
    { "Sea el fuego de esta fiesta amparo de cuantos se reúnen a su lado.", "midsummer", nil, nil, w = 4 },
    { "Cuando arden las hogueras, ningún viajero debería quedar apartado.", "midsummer", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por el fuego que convoca a amigos y desconocidos.", "midsummer", nil, nil, w = 4 },
    { "Alzo mi copa por el Solsticio de Verano y por tu buena estrella.", "midsummer", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que la llama del Solsticio te guarde. Adiós.", "midsummer", nil, nil, w = 4 },
    { "Parte en paz, y que no te falte una hoguera amiga.", "midsummer", "npc", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Tu bondad alumbra como las hogueras de esta fiesta.", "midsummer", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {target} con mucha compostura entre tanta calabaza", "hallowsend", nil, "head", w = 4 },
})
add("noble", MEET, "speech", {
    { "Honremos la libertad que los Renegados ganaron frente a la Plaga.", "hallowsend", "selfundead", nil, w = 4 },
    { "Que ninguna travesura turbe tu paz en estas fiestas.", "hallowsend", nil, nil, w = 4 },
    { "Cuando arde el Hombre de Mimbre, se recuerda una liberación.", "hallowsend", nil, nil, w = 4 },
    { "Te deseo que el trato te sea siempre más propicio que el truco.", "hallowsend", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por quienes rompieron las cadenas de la Plaga.", "hallowsend", nil, nil, w = 4 },
    { "Por la libertad, que también merece su fiesta.", "hallowsend", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que ningún jinete sin cabeza se cruce en tu camino.", "hallowsend", nil, nil, w = 4 },
    { "Guárdate de las sombras traviesas. Adiós.", "hallowsend", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Has tenido conmigo el mejor de los tratos.", "hallowsend", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {target} con galante cortesía", "love", nil, "head", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que el afecto que flota en el aire alcance también tu puerta.", "love", nil, nil, w = 4 },
    { "En estos días de Amor en el aire, recibe mi sincero aprecio.", "love", nil, nil, w = 4 },
    { "Todo gesto de cariño merece ser correspondido con cortesía.", "love", nil, nil, w = 4 },
    { "Que no te falte quien piense en ti con ternura.", "love", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por los afectos leales, que no necesitan perfume.", "love", nil, nil, w = 4 },
    { "Por quienes amamos, estén cerca o lejos.", "love", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que el cariño de los tuyos te acompañe. Adiós.", "love", "undead", nil, w = 4 },
    { "Me despido deseándote afectos duraderos.", "love", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Tu atención vale más que cualquier obsequio.", "love", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {target} con la dulzura que pide la Semana de los Niños", "children", nil, "face", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que en la Semana de los Niños ninguna criatura se sienta sola.", "children", nil, nil, w = 4 },
    { "Mostrar a un huérfano la vida de un héroe es labor muy digna.", "children", nil, nil, w = 4 },
    { "Que la risa de los pequeños alegre tu jornada.", "children", nil, nil, w = 4 },
    { "Estos días nos recuerdan a quién debemos proteger.", "children", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por los niños sin hogar, que hallen uno en nuestro afecto.", "children", nil, nil, w = 4 },
    { "Por las supervisoras de huérfanos y su paciencia.", "children", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Sé ejemplo para los pequeños. Adiós.", "children", nil, nil, w = 4 },
    { "Que la inocencia que celebramos te acompañe.", "children", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Los niños aprenden de gestos como este.", "children", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {target} con ademán festivo", "fireworks", nil, "hand", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que la celebración de Azeroth llene de luz tu ánimo.", "fireworks", nil, nil, w = 4 },
    { "Te deseo una feliz fiesta de fuegos artificiales.", "fireworks", nil, nil, w = 4 },
    { "Cuando Azeroth celebra, hasta las penas callan un momento.", "fireworks", nil, nil, w = 4 },
    { "Que cada estallido sea un augurio de fortuna para ti.", "fireworks", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por Azeroth y por sus días de júbilo.", "fireworks", nil, nil, w = 4 },
    { "Que nuestra alegría brille como los fuegos.", "fireworks", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que la fiesta te sea grata. Adiós.", "fireworks", nil, nil, w = 4 },
    { "Disfruta de las luces, y que la fortuna te siga.", "fireworks", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Tu gesto merece una salva de luces.", "fireworks", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {target} con la gentileza del Jardín Noble", "noblegarden", nil, "head", w = 4 },
})
add("noble", MEET, "speech", {
    { "Te deseo una feliz celebración del Jardín Noble.", "noblegarden", nil, nil, w = 4 },
    { "Que la fortuna guíe tus ojos hasta lo que se oculta.", "noblegarden", nil, nil, w = 4 },
    { "El Jardín Noble premia a quien mira con paciencia.", "noblegarden", nil, nil, w = 4 },
    { "Que estos días florezcan en dichas para ti.", "noblegarden", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por los jóvenes héroes y los jardines donde crecen.", "noblegarden", nil, nil, w = 4 },
    { "Brindo por todo lo que aguarda escondido y por quien lo halle.", "noblegarden", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que tu búsqueda sea fructífera. Adiós.", "noblegarden", "npc", nil, w = 4 },
    { "Parte con bien, y pisa con cuidado la hierba.", "noblegarden", "npc", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Hallar a alguien como tú es una dicha.", "noblegarden", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {target} en memoria de los ancestros", "lunar", nil, "head", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que la sabiduría de tus ancestros te guíe en este Festival Lunar.", "lunar", nil, nil, w = 4 },
    { "Te deseo un Festival Lunar de paz y recuerdo.", "lunar", nil, nil, w = 4 },
    { "Honrar a quienes nos precedieron es honrarnos a nosotros mismos.", "lunar", nil, nil, w = 4 },
    { "Que la luna vele por ti y por la memoria de los tuyos.", "lunar", "undead", nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por los ancestros, cuya sabiduría aún nos sostiene.", "lunar", nil, nil, w = 4 },
    { "Por los druidas del Claro de la Luna y su antigua victoria.", "lunar", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que tus antepasados caminen a tu lado.", "lunar", nil, nil, w = 4 },
    { "Adiós, y que la luna te sea propicia.", "lunar", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Los ancestros sonríen ante gestos así.", "lunar", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {target} en recuerdo de los héroes caídos", "harvest", nil, "head face", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que el Festival de la Cosecha te traiga abundancia y memoria.", "harvest", nil, nil, w = 4 },
    { "Honremos a quienes dieron la vida por sus amigos y aliados.", "harvest", nil, nil, w = 4 },
    { "Ningún banquete está completo sin recordar a los ausentes.", "harvest", nil, nil, w = 4 },
    { "Cuanto ahora cosechamos lo debemos a quienes cayeron.", "harvest", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por los héroes caídos. Que su nombre perdure.", "harvest", nil, nil, w = 4 },
    { "Por la cosecha, y por quienes la hicieron posible con su sacrificio.", "harvest", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que la memoria de los valientes te acompañe.", "harvest", nil, nil, w = 4 },
    { "Ve en paz, y que tu mesa nunca quede vacía.", "harvest", "npc", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Honras con tus actos a los que nos precedieron.", "harvest", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "saluda a {target} con ademán de maestro de ceremonias", "darkmoon", "mounted", "body", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que la Feria de la Luna Negra te depare asombro y buena ventura.", "darkmoon", nil, nil, w = 4 },
    { "Silas Lunanegra ha traído maravillas de todos los rincones de Azeroth.", "darkmoon", nil, nil, w = 4 },
    { "Te deseo temple y agudeza en los juegos de la feria.", "darkmoon", nil, nil, w = 4 },
    { "Ojalá Sayge te anuncie un destino venturoso.", "darkmoon", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Por la feria y por quienes la llevan de tierra en tierra.", "darkmoon", nil, nil, w = 4 },
    { "Brindo para que la fortuna te favorezca en cada juego.", "darkmoon", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que disfrutes de la feria. Adiós.", "darkmoon", nil, nil, w = 4 },
    { "Que la fortuna te sonría como mereces.", "darkmoon", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Tu gesto es el mejor premio de la feria.", "darkmoon", nil, nil, w = 4 },
})
---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "saluda a {target} con aire de quien esconde un regalo", "winterveil", nil, "eyes", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Dicen que el Gran Padre Invierno sabe quién se ha portado mal.", "winterveil", nil, nil, w = 4 },
    { "Hay paquetes que es mejor no sacudir antes de tiempo.", "winterveil", nil, nil, w = 4 },
    { "Algunos muñecos de nieve miran demasiado fijo. Yo solo aviso.", "winterveil", nil, nil, w = 4 },
    { "Sé lo que hay en ciertas cajas. No pienso decirlo.", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por lo que aguarda envuelto, sea lo que sea.", "winterveil", nil, nil, w = 4 },
    { "Por el anciano que entra en todas partes sin que nadie pregunte cómo.", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Cuenta tus regalos antes de darte la vuelta.", "winterveil", nil, nil, w = 4 },
    { "Volveremos a vernos cuando se abra lo que está cerrado.", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Alguien lo ha apuntado en su lista, créeme.", "winterveil", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {target} como si leyera en las llamas", "midsummer", nil, "eyes", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Las llamas cuentan cosas en el Solsticio. No todas amables.", "midsummer", nil, nil, w = 4 },
    { "Quien salta una hoguera deja algo atrás. O eso se susurra.", "midsummer", nil, nil, w = 4 },
    { "Fíjate en el humo. A veces dibuja nombres.", "midsummer", nil, nil, w = 4 },
    { "No todas las hogueras las enciende quien tú crees.", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por las cenizas, que son las que recuerdan.", "midsummer", nil, nil, w = 4 },
    { "Por el fuego, que escucha y calla.", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "No mires demasiado tiempo las brasas.", "midsummer", nil, nil, w = 4 },
    { "El fuego ya me ha dicho que volveré a encontrarte.", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Echaré tu nombre al fuego, pero para bien.", "midsummer", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "observa a {target} como quien mira tras una máscara", "hallowsend", nil, "eyes", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Las calabazas sonríen. Pregúntate de qué.", "hallowsend", nil, nil, w = 4 },
    { "Cuentan que el Jinete sigue buscando una cabeza. Cuida la tuya.", "hallowsend", nil, nil, w = 4 },
    { "No todo lo que va disfrazado lleva disfraz.", "hallowsend", nil, nil, w = 4 },
    { "El mimbre guarda secretos antes de arder.", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por los que volvieron y no olvidan.", "hallowsend", nil, nil, w = 4 },
    { "Por la risa que se oye donde no hay nadie.", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Si oyes cascos a tu espalda, no preguntes.", "hallowsend", nil, nil, w = 4 },
    { "Truco o trato... Ya sabrás cuál te ha tocado.", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Te libras del truco.", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {target} como quien adivina un nombre secreto", "love", nil, "eyes", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Alguien guarda un regalo y no se atreve a entregarlo.", "love", nil, nil, w = 4 },
    { "El aire de estos días embruja. Respira con cautela.", "love", "selfundead", nil, w = 4 },
    { "Ciertos perfumes dicen más de la cuenta.", "love", nil, nil, w = 4 },
    { "Hasta los guardias suspiran estos días. Algo se cuece.", "love", "guard", nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por los nombres que se piensan y no se pronuncian.", "love", nil, nil, w = 4 },
    { "Por las cartas sin firma.", "love", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Si recibes un regalo sin nombre, piensa despacio.", "love", nil, nil, w = 4 },
    { "El aire sabe a quién echas de menos.", "love", "selfundead", nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Guardaré el secreto de tu buen corazón.", "love", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {target} recordando quizá su propia infancia", "children", nil, "eyes", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Los niños ven cosas que los mayores ya no miran.", "children", nil, nil, w = 4 },
    { "Cada huérfano guarda una historia. No todas se cuentan.", "children", nil, nil, w = 4 },
    { "Ojo con lo que dices: hay oídos pequeños muy atentos.", "children", nil, nil, w = 4 },
    { "Algún huérfano de esta semana dará que hablar. Lo presiento.", "children", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por los héroes que aún no levantan un palmo del suelo.", "children", nil, nil, w = 4 },
    { "Por el niño que fuimos, si alguien se acuerda.", "children", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Recuerda que los pequeños lo recuerdan todo.", "children", nil, nil, w = 4 },
    { "Un niño preguntará por ti algún día. Ten lista la respuesta.", "children", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Hasta un niño habría visto tu buen fondo.", "children", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "saluda a {target} como quien aguarda un estallido", "fireworks", nil, "eyes", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Entre dos estallidos se dicen cosas que nadie más oye.", "fireworks", nil, nil, w = 4 },
    { "No todas las luces del cielo son de la fiesta. Mira bien.", "fireworks", nil, nil, w = 4 },
    { "Tanto ruido es buen momento para un secreto.", "fireworks", nil, nil, w = 4 },
    { "Cuenta los cohetes. Si sobra uno, pregúntate quién lo lanzó.", "fireworks", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por lo que ocultan las luces.", "fireworks", nil, nil, w = 4 },
    { "Por el silencio que viene tras el trueno.", "fireworks", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Cuando estalle el siguiente, ya no me verás.", "fireworks", "day morning", nil, w = 4 },
    { "Que ningún fogonazo delate tus pasos.", "fireworks", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Hay gestos que brillan sin hacer ruido.", "fireworks", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {target} como si supiera dónde está cada huevo", "noblegarden", nil, "eyes", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Lo mejor escondido suele estar donde ya has mirado.", "noblegarden", nil, nil, w = 4 },
    { "Alguien puso esos huevos ahí. Nadie ha visto quién.", "noblegarden", nil, nil, w = 4 },
    { "No todos los huevos de la hierba quieren ser encontrados.", "noblegarden", nil, nil, w = 4 },
    { "Sé de un rincón. No, mejor no.", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por lo que se oculta a simple vista.", "noblegarden", nil, nil, w = 4 },
    { "Por la cáscara y por lo que calla dentro.", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Vuelve a mirar detrás de ti antes de irte.", "noblegarden", "npc", nil, w = 4 },
    { "La hierba guarda memoria de tus pasos.", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Te has ganado una pista, pero otro día.", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "saluda a {target} como si alguien más mirara por encima de su hombro", "lunar", nil, "eyes", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Los ancianos escuchan estos días. Habla con tino.", "lunar", nil, nil, w = 4 },
    { "La luna recuerda lo que las familias olvidan.", "lunar", nil, nil, w = 4 },
    { "Cierto mal antiguo fue vencido. Los druidas no lo cuentan todo.", "lunar", nil, nil, w = 4 },
    { "Una moneda de antepasado pesa más de lo que parece.", "lunar", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por las voces que el Claro aún guarda.", "lunar", nil, nil, w = 4 },
    { "Por quienes partieron y todavía aconsejan.", "lunar", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Si un anciano te llama por tu nombre, acércate.", "lunar", nil, nil, w = 4 },
    { "La luna sabrá dónde encontrarte.", "lunar", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Los de antes toman nota.", "lunar", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {target} como quien cuenta las sillas vacías", "harvest", nil, "eyes", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "En el banquete de la cosecha siempre hay un sitio que nadie ocupa.", "harvest", nil, nil, w = 4 },
    { "Los caídos no comen, pero tal vez escuchen.", "harvest", nil, nil, w = 4 },
    { "Cada espiga guarda un nombre, dicen los más viejos.", "harvest", nil, nil, w = 4 },
    { "Lo que se siega no siempre se pierde.", "harvest", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por el sitio vacío.", "harvest", nil, nil, w = 4 },
    { "Por los nombres que el viento del campo repite.", "harvest", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Recuerda un nombre antes de dormir.", "harvest", nil, nil, w = 4 },
    { "Algún caído vela por ti. No preguntes quién.", "harvest", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Los ausentes también lo han visto.", "harvest", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "mira a {target} como quien va a echar la buenaventura", "darkmoon", nil, "eyes", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Sayge ve cosas. Algunas preferirías no saberlas.", "darkmoon", nil, nil, w = 4 },
    { "La Luna Negra no llega a ningún sitio por casualidad.", "darkmoon", nil, nil, w = 4 },
    { "Entre las carpas hay rarezas que no figuran en ningún cartel.", "darkmoon", nil, nil, w = 4 },
    { "Silas sonríe mucho. Me pregunto qué cobra en realidad.", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Por la fortuna, aunque venga torcida.", "darkmoon", nil, nil, w = 4 },
    { "Por las carpas que no dejan ver su interior.", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Si Sayge te pregunta, piensa bien la respuesta.", "darkmoon", nil, nil, w = 4 },
    { "Tu suerte ya está echada. Ve a averiguarla.", "darkmoon", "npc", nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Los astros de la feria lo sabían.", "darkmoon", nil, nil, w = 4 },
})
---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "saluda a {target} agitando unos cascabeles imaginarios", "winterveil", nil, "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Feliz Festival de Invierno! Yo vengo sin envolver.", "winterveil", nil, nil, w = 4 },
    { "¡Si ves al Gran Padre Invierno, dile que me he portado casi bien!", "winterveil", nil, nil, w = 4 },
    { "¡Temporada de alegría! ¡Me he apuntado [el primero|la primera]!", "winterveil", nil, nil, w = 4 },
    { "¡Ojo con las bolas de nieve! Yo las atrapo todas con la cara.", "winterveil", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los regalos que aún no sé que no quería!", "winterveil", nil, nil, w = 4 },
    { "¡Salud! Que el Festival de Invierno nos pille con la jarra llena.", "winterveil", nil, "mug", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a envolver regalos! Es decir, a enredarme en cintas.", "winterveil", nil, nil, w = 4 },
    { "¡Buen festival! Y guarda algo para mí, aunque sea el lazo.", "winterveil", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Lo pongo arriba en mi lista de cosas bonitas.", "winterveil", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {target} fingiendo apagarse una chispa de la manga", "midsummer", nil, "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Feliz Solsticio! Aún conservo las dos cejas.", "midsummer", nil, nil, w = 4 },
    { "¡Hogueras por todas partes! Mi capa está muy preocupada.", "midsummer cloak", nil, nil, w = 4 },
    { "¡Si me ves echando humo, es la fiesta!", "midsummer", nil, nil, w = 4 },
    { "¡Festival de Fuego! Yo me encargo de admirarlo desde lejos.", "midsummer", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por las hogueras! Y por el cubo de agua, que nunca se sabe.", "midsummer", nil, nil, w = 4 },
    { "¡Brindo por el Solsticio, que viene con luz de regalo!", "midsummer", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy antes de que alguien me confunda con leña!", "midsummer", nil, nil, w = 4 },
    { "¡Que tu hoguera sea la más presumida! Adiós.", "midsummer", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te mereces una hoguera con tu nombre.", "midsummer", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {target} con un susto de mentirijillas", "hallowsend", nil, "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Buu! ¿Nada? Llevo practicando un buen rato.", "hallowsend", nil, nil, w = 4 },
    { "¡Truco o trato! Acepto ambos, pero prefiero el segundo.", "hallowsend", nil, nil, w = 4 },
    { "¡Si ves una cabeza suelta, no es mía!", "hallowsend", nil, nil, w = 4 },
    { "¡Fiesta de calabazas! Me han confundido con una y no me quejo.", "hallowsend", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los caramelos, y por las muelas que sobrevivan!", "hallowsend", "selfundead", nil, w = 4 },
    { "¡Brindo por el tabernero que no se atreva con el truco!", "hallowsend", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a asustar a alguien más fácil!", "hallowsend", nil, nil, w = 4 },
    { "¡Que todos tus trucos sean de los que dan risa!", "hallowsend", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te libras de mi terrible truco.", "hallowsend", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {target} lanzando pétalos imaginarios", "love", nil, "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Amor en el aire! Ya he estornudado dos veces.", "love", "selfundead", nil, w = 4 },
    { "¡Feliz fiesta del amor! Acepto regalos de todos los tamaños.", "love", nil, nil, w = 4 },
    { "¡Voy tan [perfumado|perfumada] que me piropeo [solo|sola]!", "love", nil, nil, w = 4 },
    { "¡Si me ves suspirar, avísame, que no es propio de mí!", "love", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por el amor, y por los dulces que lo acompañan!", "love", nil, nil, w = 4 },
    { "¡Salud por mis admiradores, dondequiera que se escondan!", "love", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a esperar regalos! [Sentado|Sentada], por si tardan.", "love", nil, nil, w = 4 },
    { "¡Que te lluevan los obsequios, menos sobre la cabeza!", "love", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Casi me enamoro, pero ya se me pasa.", "love", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {target} como se saluda a un crío travieso", "children", "npc", "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Semana de los Niños! Por fin alguien de mi madurez.", "children", nil, nil, w = 4 },
    { "¡Cuidado, vienen huérfanos con preguntas sin fin!", "children", nil, nil, w = 4 },
    { "¡Feliz semana! Me han pedido un helado y luego otro.", "children", nil, nil, w = 4 },
    { "¡Si un niño pregunta, yo soy [un héroe|una heroína] muy importante!", "children", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los pequeños, que mandan mucho más que nosotros!", "children", nil, nil, w = 4 },
    { "¡Salud! Sin pasarse, que hay niños delante.", "children", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy, que me han retado al escondite!", "children", nil, nil, w = 4 },
    { "¡Que ningún crío te gane a las adivinanzas!", "children", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Eso merece un globo.", "children", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {target} imitando el estallido de un cohete", "fireworks", nil, "voice", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Pum! Perdón, me he contagiado de la fiesta.", "fireworks", nil, nil, w = 4 },
    { "¡Fuegos artificiales! Voy a tener el cuello torcido toda la semana.", "fireworks", nil, nil, w = 4 },
    { "¡Feliz fiesta! Grita, que con los petardos no oigo nada.", "fireworks", "day morning", nil, w = 4 },
    { "¡Me han dado un cohete y nadie ha pensado en las consecuencias!", "fireworks", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los cohetes que suben y no vuelven a buscarme!", "fireworks", nil, nil, w = 4 },
    { "¡Salud! Antes de que otro estallido me lo derrame.", "fireworks", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy, que un cohete lleva mi nombre!", "fireworks", nil, nil, w = 4 },
    { "¡Que todo lo que te explote sea de colores!", "fireworks", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te lanzaría un cohete de honor, pero no me dejan.", "fireworks", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {target} haciendo como que busca huevos por todas partes", "noblegarden", nil, "eyes", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Feliz Jardín Noble! He encontrado tres piedras muy ovaladas.", "noblegarden", nil, nil, w = 4 },
    { "¡Si ves un huevo, grita! Bajito, que hay competencia.", "noblegarden", nil, nil, w = 4 },
    { "¡De tanto andar a gatas se me olvida saludar de pie!", "noblegarden", "selftauren", nil, w = 4 },
    { "¡Huevos por todas partes! Menos donde miro yo.", "noblegarden", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los huevos enteros, que los aplastados ya los pisé yo!", "noblegarden", nil, nil, w = 4 },
    { "¡Salud! Que el Jardín Noble no nos deje la espalda doblada.", "noblegarden", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a buscar huevos antes de que los empollen!", "noblegarden", nil, nil, w = 4 },
    { "¡Que no te salga pollo ninguno! Adiós.", "noblegarden", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te guardaré un huevo, si no me lo como antes.", "noblegarden", "selfundead", nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {target} haciendo tintinear monedas imaginarias", "lunar", nil, "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Feliz Festival Lunar! Mis ancestros dicen que me peine.", "lunar", nil, nil, w = 4 },
    { "¡Banquetes por los antepasados! Qué considerados fueron.", "lunar", nil, nil, w = 4 },
    { "¡Honra a tus mayores! Los míos aún me riñen desde lejos.", "lunar", nil, nil, w = 4 },
    { "¡Voy a presentar mis respetos! Los tengo un poco arrugados.", "lunar", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los abuelos, que nunca se equivocaban según ellos!", "lunar", nil, nil, w = 4 },
    { "¡Salud! Los ancestros beben con la imaginación y nosotros por ellos.", "lunar", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a buscar ancianos, que reparten monedas!", "lunar", nil, nil, w = 4 },
    { "¡Que tus antepasados no te saquen los colores!", "lunar", "selfundead", nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Se lo cuento a mis ancestros para que presuman.", "lunar", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {target} palmeándose la panza ante la cosecha", "harvest", "selfundead", "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Feliz Festival de la Cosecha! Hay mesa para todos.", "harvest", nil, nil, w = 4 },
    { "¡Cosecha abundante! Mi cinturón ya ha presentado su queja.", "harvest belt", "selfundead", nil, w = 4 },
    { "¡Banquete por los héroes! Ellos querrían que repitiera.", "harvest", "selfundead", nil, w = 4 },
    { "¡Por los valientes comemos, y con mucho empeño!", "harvest", "selfundead", nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los héroes, que bien se ganaron su fiesta!", "harvest", nil, nil, w = 4 },
    { "¡Salud por los caídos! Que rían con nosotros, estén donde estén.", "harvest", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy al banquete antes de que solo queden nabos!", "harvest", "selfundead", nil, w = 4 },
    { "¡Que tu granero engorde más que yo! Adiós.", "harvest", "selfundead", nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te cedo el último panecillo. Casi.", "harvest", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "saluda a {target} con un ademán de malabarista", "darkmoon", nil, "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "¡Ha llegado la feria! Mi dinero ya se está despidiendo.", "darkmoon", nil, nil, w = 4 },
    { "¡Pasen y vean! Bueno, pasa tú, que mi bolsa ya ha visto bastante.", "darkmoon", nil, nil, w = 4 },
    { "¡Sayge me anunció grandes cosas! No dijo si buenas.", "darkmoon", nil, nil, w = 4 },
    { "¡A la Feria de la Luna Negra! Allí mi puntería da espectáculo.", "darkmoon", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "¡Por los juegos, y porque alguna vez acertemos!", "darkmoon", nil, nil, w = 4 },
    { "¡Salud! Por Silas, que se queda con nuestras monedas tan contento.", "darkmoon", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "¡Me voy a perder con dignidad en la feria!", "darkmoon", nil, nil, w = 4 },
    { "¡Que te toque el premio gordo y no sepas dónde meterlo!", "darkmoon", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! Te has ganado un premio imaginario.", "darkmoon", nil, nil, w = 4 },
})

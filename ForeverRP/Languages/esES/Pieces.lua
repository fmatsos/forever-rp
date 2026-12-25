local _, FRP = ...

-- Spanish (esES and esMX), written in the language: dev/LANGUAGES.md.
-- Address: "tú" in every tone, as both clients' NPCs do; courtesy is carried by the words in the noble, mysterious and
-- jovial tones. No "vosotros", "usted" or "vos". Lines follow the name: acts in the third person, lower case.

-- The names on which the two clients differ.

local mx = GetLocale() == "esMX"
local function either(es, mexico) if mx then return mexico end return es end
local ZEPHRAS = either("Isla de Zephras", "Isla Zephras")

local P, V = {}, {}

---------------------------------------------------------------- Rough: greetings, introductions, townsfolk

P.rough = {
acts = {
    { "alza dos dedos hacia {target}", nil, "present", "hand" },
    { "saluda a {target} con un movimiento de barbilla", nil, "present", "head" },
    { "saluda a {target} con un seco gesto de cabeza", nil, nil, "head" },
    { "gruñe un saludo a {target}", nil, nil, "voice", mute = true },
    { "se para delante de {target}", nil, "mounted", "body", weak = true },
    { "se planta frente a {target}", nil, "mounted npc", "body", weak = true },
    { "afloja el paso junto a {target}", nil, "inn mounted npc", "body", weak = true },
    { "da una palmada en el hombro a {target}", "known", "mounted outofreach", "hand contact" },
    { "saluda a {target} con dos dedos en la frente", nil, nil, "hand" },
    { "agita la mano para saludar a {target}", nil, nil, "hand" },
    { "mira de arriba abajo a {target}", "stranger", "npc outofreach", "eyes", weak = true },
    { "se golpea el pecho para saludar a {target}", nil, nil, "hand" },
    { "llama a {target} a voz en grito", nil, "npc", "voice", weak = true },
    { "se hace a un lado para dejar pasar a {target}", nil, "mounted npc present inn", "body" },
    { "alza la jarra en dirección a {target}", "inn", "npc", "hand mug", w = 2 },
    { "arrima un taburete a {target} de un puntapié", "inn", "npc mounted", "body", w = 2 },
    { "se acoda en la barra junto a {target}", "inn", "mounted", "body", weak = true, w = 2 },
    { "da un codazo amistoso a {target}", "companion", "mounted outofreach", "body contact", w = 2 },
    { "frena su montura al lado de {target}", "mounted", nil, "body hand", weak = true, w = 3 },
    { "tiende a {target} una mano encallecida", "present", "mounted", "hand contact" },
    { "se limpia la mano en el muslo antes de tendérsela a {target}", "present", "mounted", "hand contact" },
    { "estruja la mano de {target} a modo de saludo", "present", "mounted", "hand contact" },
    { "planta los codos en el mostrador de {target}", "counter", "mounted", "body hand", weak = true, w = 3 },
    { "golpea el mostrador para llamar a {target}", "counter", nil, "hand", weak = true, w = 2 },
    { "saca pecho al pasar junto a {target}", "guard", "mounted", "body", w = 2, weak = true },
},
manners = {
    { "y gruñe", nil, nil, "voice", voiced = true }, { "y masculla", nil, nil, "voice", voiced = true, quiet = true },
    { "y suelta sin rodeos", nil, "present", "voice", voiced = true },
    { "sin decir ni pío", nil, nil, "face voice", mute = true },
    { "sin andarse con ceremonias", nil, nil, "face" },
    { "sin aflojar el paso", "greet", "inn mounted npc", "body", mute = true },
    { "rascándose el cogote", nil, nil, "hand" },
    { "ahogando un bostezo", nil, "day selfundead", "voice" },
    { "quitándose las legañas", "morning", "selfundead", "eyes hand" },
    { "aguantándose la sonrisa", "known", nil, "face" },
    { "entornando los ojos con desconfianza", "stranger", nil, "eyes" },
    { "cruzándose de brazos", nil, "mounted", "hand body" },
    { "frotándose las manos negras de hollín", "smithing", nil, "hand craft", w = 2 },
    { "sacudiéndose el polvo de roca de la barba", "mining beard", nil, "craft hand", w = 2 },
    { "apoyándose en el pico de minero", "mining outdoors", "mounted", "craft hand", w = 2 },
    { "cambiándose la caña de hombro", "fishing outdoors", nil, "craft hand", w = 2 },
    { "encogiendo los hombros por el frío", "cold", "selfundead", "cold body", w = 2 },
    { "secándose el sudor de la frente", "hot", "selfundead", "hot hand", w = 2 },
    { "sin soltar la jarra", "inn", nil, "hand mug", w = 2 },
    { "masticando todavía", "inn", "selfundead", "voice", mute = true, w = 2 },
    { "estirando el cuello para verle la cara", "selfshort tall", nil, "eyes head", w = 2 },
    { "sin molestarse en desmontar", "mounted", nil, "body", w = 2 },
},
speech = {
    { "{salutation}." }, { "{salutation}, colega.", nil, "known npc" }, { "¿Te conozco de algo?", "stranger" },
    { "Tú no eres de por aquí.", "stranger outdoors", "samepeople" }, { "No te quedes ahí como un poste.", "stranger outdoors" },
    { "¿Otra vez tú?", "known", "companion" }, { "¿Todavía en pie?", "known" }, { "¿Qué se cuenta?", "known" },
    { "Ya me parecía que eras tú.", "known", "companion" }, { "¿Te trata bien la vida?", "known" },
    { "¡Mira lo que ha traído el camino!", "companion" }, { "Empezaba a echarte de menos. Casi.", "companion" },
    { "Sigues igual que siempre, ¿eh? Qué gusto.", "companion man" },
    { "¿Ya en pie?", "morning", "npc undead" }, { "¿Aún sin acostarte?", "night", "npc undead" }, { "Un día largo, ¿eh?", "evening" },
    { "Calor, lo que se dice calor, no hace.", "cold", "selfundead", "cold", w = 2 }, { "Maldito calor.", "hot", "selfundead", "hot", w = 2 },
    { "Mira bien dónde pisas por aquí.", "outdoors", "npc" }, { "No me gusta este sitio. Apesta a muerto.", "grim", "selfundead", nil, w = 3 },
    { "Demasiada gente en esta ciudad.", "city", "counter" }, { "Siéntate, que la cerveza está buena.", "inn", "npc", "mug", w = 2 },
    { "Si tienes hambre, el guiso no mata.", "inn", "npc", nil, w = 2 },
    { "Cuando te chirríe la armadura, ya sabes dónde estoy.", "smithing known armored", nil, "craft", w = 2 },
    { "¿Has visto buenas vetas por aquí?", "mining outdoors", "npc", "craft" },
    { "¡Eh! Buen momento para una charla.", "short", "selfshort npc", nil, w = 3 },
    { "Agáchate un poco, que te vea la cara.", "tall selfshort", "npc", nil, w = 2 },
    { "Da gusto ver una barba como es debido.", "dwarf man selfdwarf", nil, nil, w = 3 },
    { "Un saludo a quien honra a los clanes.", "dwarf woman selfdwarf", nil, nil, w = 2 },
    { "No toques nada que pueda explotar, ¿eh?", "gnome", "npc", nil, w = 2 },
    { "Muy lejos andas de tus árboles.", "elf outdoors", "npc woods", nil, w = 2 },
    { "Pareces {duro|dura} de pelar. Me gusta.", "orc", "selforc npc", nil, w = 2 },
    { "Pareces de los que no se achican. Así se hace.", "human man", "npc selfhuman" },
    { "¿Y cómo duermes con esos colmillos?", "troll", "selftroll npc", nil, w = 2 },
    { "Cuidado con dónde pones las pezuñas.", "tauren", "selftauren npc", nil, w = 2 },
    { "Volver de la tumba y seguir andando: eso es terquedad.", "undead", "selfundead npc", nil, w = 2 },
    { "¿Qué tal se anda por el suelo firme?", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "Vaya montón de chatarra llevas encima.", "armored", "npc" }, { "Tienes pinta de saber dar un buen puñetazo.", "warrior", nil, nil, w = 2 },
    { "Las manos lejos de mi bolsa, ¿eh?", "rogue", "companion", nil, w = 3 },
    { "A mí no me conviertas en oveja.", "mage", nil, nil, w = 3 }, { "Ata corto a tus demonios, ¿me oyes?", "warlock", nil, nil, w = 3 },
    { "Si me atizan fuerte, cuento contigo.", "healer", "younger", nil, w = 2 }, { "¿Muerde esa fiera tuya?", "hunter", nil, nil, w = 2 },
    { "Entre gente de martillo nos entendemos.", "paladin selfpaladin", nil, nil, w = 3 },
    { "¿Qué forma toca hoy? ¿Oso? ¿Gato?", "druid known", "night", w = 2 },
    { "Poco rodaje tienes para andar por aquí.", "younger outdoors", "npc" }, { "Me han dicho que no busque pelea con los tuyos.", "seasoned stranger", "npc" },
    { "Mismos colores. Hay que arrimar el hombro.", "guild", nil, nil, w = 2 },
    { "Ponme algo fuerte.", "innkeeper", nil, "mug", w = 4 }, { "¿Queda algún catre para esta noche?", "innkeeper evening", nil, nil, w = 3 },
    { "Hermoso yunque tienes ahí.", "smith smithing", nil, "craft", w = 4 }, { "¿Cómo va esa fragua?", "smith", nil, nil, w = 3 },
    { "A ver qué tienes en la tienda.", "merchant", nil, nil, w = 4 }, { "No me cobres precio de forastero.", "merchant", "liked", nil, w = 3 },
    { "¿Algo se mueve por ahí?", "guard", nil, nil, w = 4 }, { "¿No se te hielan los pies ahí plantado?", "guard cold man", "tauren troll", "cold", w = 3 },
    { "¿Han comido ya tus bestias?", "stables", nil, nil, w = 4 }, { "Aún me quedan un par de trucos por aprender.", "trainer", nil, nil, w = 3 },
    { "¿Pican hoy?", "fisher", "night", w = 4 }, { "¿Sigue mi oro donde lo dejé?", "banker", nil, nil, w = 4 },
    { "Bueno, ¿qué hay de nuevo?", "npc" }, { "¿Tienes un momento?", "npc" }, { "Siempre da gusto verte.", "npc liked" },
    { "Descansa las piernas un rato.", nil, "npc" }, { "Ponte a tus anchas.", "inn", "npc" }, { "Apriétate, que cabemos todos.", "inn", "npc mounted" },
    { "¿Qué viento te trae?", nil, "npc" }, { "Ja, algo de compañía.", nil, "npc" }, { "Me hacía falta alguien con quien charlar.", nil, "npc" },
    { "Tienes cara de gente honrada. Por fin.", "stranger" }, { "¿Y en qué andas tú?", nil, "npc" },
    { "¿Aún gastando suela?", "known outdoors", "tauren troll" }, { "Las mismas caras de siempre, ¿eh?", "known" },
    { "Traigo dos preguntas y poca paciencia.", "npc" }, { "Aún tienes abierto, ¿no?", "counter" },
    { "¿Me echas una mano con una cosa?", "npc" }, { "Así que es a ti a quien viene a ver la gente.", "npc", "liked" }, { "Tranquilo está esto.", "npc" },
    { "Me llamo {me}.", "present" }, { "{me}. ¿Y a ti cómo te llaman?", "present" }, { "Me llaman {me}. Apúntalo, que no repito.", "present" },
    { "{me}. No hablo mucho, pero cumplo.", "present" }, { "Si te preguntan, has conocido a {me}.", "present" },
    { "{me}, de la fragua. Tú lo rompes y yo lo arreglo.", "present smithing", nil, "craft", w = 2 }, { "{me}. Pico piedra, doy golpes y bebo.", "present mining", nil, "craft", w = 2 },
    { "{me}. Siéntate, que de pie no hablo.", "present inn", "npc", "mug", w = 2 },
    { "{me}. Conque hechizos, ¿eh? Ya veremos.", "present mage", nil, nil, w = 2 }, { "{me}. Sabes por dónde se agarra una espada. Buen comienzo.", "present warrior", nil, nil, w = 2 },
    { "{me}. Procura no olvidarlo.", "present" }, { "Soy {me}. Lo demás, con una cerveza delante.", "present" },
    { "{me}. Digo lo que pienso, y a quien no le guste, que no escuche.", "present" }, { "Llámame {me}. O pega un grito, también sirve.", "present" },
    { "{me}. Hablo alto, luego no digas que no avisé.", "present" },
},
gestures = {
friend = {
acts = {
    { "envuelve a {target} en un abrazo de oso", nil, "mounted outofreach", "hand contact" }, { "empuja a {target} con el hombro", nil, "mounted outofreach short", "body contact", weak = true },
    { "planta a {target} una palmada tremenda en la espalda", nil, "mounted outofreach", "hand contact" }, { "suelta un gruñido de gusto al ver a {target}", nil, nil, "voice eyes", mute = true },
    { "va hacia {target} con los brazos abiertos", nil, "mounted", "body hand" }, { "asiente al reconocer a {target}", nil, nil, "head eyes", weak = true },
    { "hace señas a {target} para que se acerque", nil, nil, "hand", weak = true }, { "casi tritura la mano de {target} al estrecharla", nil, "mounted", "hand contact" },
    { "arrima una banqueta a {target}", "inn", "mounted", "hand", w = 2 }, { "tira de las riendas al reconocer a {target}", "mounted", nil, "body eyes", weak = true, w = 2 },
},
manners = {
    { "sin poder disimular la alegría", nil, nil, "face" }, { "con media sonrisa", nil, nil, "face" }, { "sin medir nada la fuerza", nil, nil, "body", after = "contact" },
    { "sorbiéndose la nariz", nil, "selfundead", "voice", mute = true }, { "sacudiendo la cabeza sin creérselo", nil, nil, "head" },
},
speech = {
    { "¡Ahí estás!" }, { "¿Aún sigues de una pieza?", nil, "undead" }, { "Sí que has tardado." }, { "Casi me preocupo y todo." }, { "Da gusto volver a verte la cara." },
    { "Ya era hora." }, { "Habría apostado el jornal a que volvías." }, { "Sin ti esto es un aburrimiento." }, { "A ver, ¿por dónde íbamos?" }, { "No has cambiado. Una lástima." },
    { "Cuenta, cuenta. ¿A quién has zurrado?" }, { "Siéntate, que traes mala cara.", "inn", "mounted", nil, w = 2 },
    { "Tan en forma como siempre, por lo que veo.", "short", "selfshort", nil, w = 2 }, { "¿Has crecido otra vez o qué?", "tall selfshort", nil, nil, w = 2 },
    { "¿Aún no te han comido tus demonios?", "warlock", nil, nil, w = 2 }, { "¿Y esa bestia tuya, qué tal?", "hunter", nil, nil, w = 2 },
    { "Devuélveme la bolsa y te doy un abrazo.", "rogue", nil, nil, w = 2 }, { "El clan preguntaba por ti.", "dwarf selfdwarf", nil, nil, w = 2 },
    { "Arrímate, que tengo una buena que contarte." }, { "Aún me acuerdo de tus historias." }, { "¿Qué, se acabó el vagabundeo?" }, { "La misma cara de siempre. Bien." },
    { "Ha llovido mucho desde la última vez." }, { "No tenía con quién refunfuñar." }, { "Tenemos que ponernos al día, ¿eh?" }, { "Sabía que eras demasiado {terco|terca} para no volver." },
    { "Tu sitio sigue siendo tuyo." },
} },
toast = {
acts = {
    { "estampa su jarra contra la de {target}", nil, "mounted", "hand mug" }, { "alza la jarra hacia {target}", nil, nil, "hand mug" },
    { "desliza una jarra hasta {target}", "inn", "mounted", "hand mug", w = 2 }, { "brinda con {target}", nil, "mounted", "hand mug" },
    { "apura su jarra a la salud de {target}", nil, nil, "hand mug voice drunk", mute = true }, { "llena la jarra de {target} antes de brindar", nil, "mounted", "hand mug" },
    { "ofrece a {target} un trago de su cantimplora", nil, "inn", "hand mug" }, { "levanta el vaso por {target}", nil, nil, "hand mug" },
    { "aporrea la mesa con la jarra en honor de {target}", "inn", "mounted", "hand mug" },
},
manners = {
    { "sin derramar una gota", nil, nil, "body", after = "drunk" }, { "con un eructo satisfecho", nil, nil, "voice", mute = true, after = "drunk" },
    { "con una sonrisa torcida", nil, nil, "face" }, { "salpicándolo todo de cerveza", "inn", nil, "body" }, { "sin hacer remilgos", nil, nil, "face" },
},
speech = {
    { "¡Salud!" }, { "Bébetelo, que calienta.", nil, "hot" }, { "¡Hasta el fondo!" }, { "Por los que ya no están." }, { "Por nuestros huesos viejos, mientras aguanten." },
    { "Si rasca, es que es de la buena." }, { "Primero se bebe y luego se habla." }, { "La próxima corre de tu cuenta." }, { "Por las buenas peleas y por quien sale de ellas." },
    { "Se te ve con sed." }, { "Despacio, que no estás {hecho|hecha} a esto.", "younger" }, { "Por fin alguien que sabe beber.", "dwarf", nil, nil, w = 2 },
    { "A ver si los elfos aguantan la cerveza.", "elf", "selfelf", nil, w = 2 }, { "{Un gnomo|Una gnoma} y una jarra: que tiemble el posadero.", "gnome", "selfshort", nil, w = 2 },
    { "Nada de magia en mi trago, ¿eh?", "mage", nil, nil, w = 2 }, { "No hay nada mejor contra el frío.", "cold", nil, "cold", w = 2 },
    { "Con este calor no se le hacen ascos.", "hot", nil, "hot", w = 2 }, { "La última. Bueno, la penúltima.", "night" }, { "¡Por nuestros colores!", "guild", nil, nil, w = 2 },
    { "A tu salud, y luego a la mía.", nil, "undead selfundead" }, { "Vacía eso, que hay que volver a llenar." }, { "Por nuestros pies y lo que llevan andado.", nil, "selftauren tauren" }, { "Por quien paga sus deudas." },
    { "Por el techo, el fuego y el barril.", "inn" }, { "Por ti, y que el mañana se las arregle solo." }, { "Que nunca se te seque el gaznate." }, { "Por todos los sitios de donde aún no nos han echado." },
    { "Una por la sed y otra por el gusto." }, { "Por el primero que ruede bajo la mesa.", "inn" }, { "Por nuestras madres, que no miran." },
    { "Bebe, antes de que lo haga yo por ti." }, { "Por la vida, mientras dure." }, { "Empinas bien el codo. Buena señal." },
} },
battle = {
acts = {
    { "hace crujir los nudillos al lado de {target}", nil, nil, "hand eyes" }, { "da un codazo cómplice a {target}", nil, "mounted outofreach", "body contact", weak = true },
    { "se escupe en las palmas y hace señas a {target}", nil, nil, "hand" }, { "empuña su arma y se pone delante de {target}", "weapon", "mounted", "hand body" },
    { "indica a {target} que se quede atrás", nil, "seasoned", "hand" }, { "señala con la barbilla a {target} el peligro que se acerca", nil, nil, "head" },
    { "aprieta los dientes y hace una seña a {target}", nil, nil, "face eyes" }, { "choca el puño con {target}", nil, "mounted outofreach", "hand contact" },
},
manners = {
    { "ajustándose el cinturón", "belt", nil, "hand" }, { "desentumeciendo los hombros", nil, nil, "body" }, { "con una sonrisa fiera", nil, nil, "face" },
    { "sin perder de vista al enemigo", nil, nil, "eyes" }, { "resoplando como un toro", nil, "selfundead", "voice", mute = true },
},
speech = {
    { "¡Van a ver lo que es bueno!" }, { "Si tienes miedo, quédate detrás.", nil, "seasoned warrior" }, { "Primero se atiza y luego se charla." }, { "El grandote es mío." },
    { "No te me cruces en medio." }, { "Si caigo, me levantas." }, { "¿Vas con todo? Yo sí." }, { "Vamos, a terminar con esto." }, { "Esto va a doler." },
    { "Más feos los he visto." }, { "Tú lanza tus hechizos, que yo hago el resto.", "mage", nil, nil, w = 2 }, { "Me remiendas si sale mal, ¿no?", "healer", nil, nil, w = 2 },
    { "Tú y yo, delante.", "warrior", nil, nil, w = 2 }, { "Tu bestia y yo entramos primero.", "hunter", nil, nil, w = 2 }, { "Yo los entretengo y tú pinchas.", "rogue", nil, nil, w = 2 },
    { "Que no me muerda ese demonio tuyo.", "warlock", nil, nil, w = 2 }, { "Saca el oso, que con eso se arregla.", "druid", nil, nil, w = 2 }, { "Mira y aprende.", "younger", nil, nil, w = 2 },
    { "Tú primero, que sabes del oficio.", "seasoned", nil, nil, w = 2 }, { "Tú pones el ingenio y yo los golpes.", "gnome", "selfshort", nil, w = 2 }, { "De las rodillas me encargo yo.", "selfshort" },
    { "Guarda el aliento para los gritos de luego." }, { "Hazte a un lado, que pego con ganas." }, { "Se entra, se zurra y se sale." }, { "Me pican los puños." },
    { "A la señal, cargamos. La señal soy yo." }, { "Quédate a mi sombra, que es grande.", nil, "short selfshort" }, { "Que me dejen sitio." }, { "{Tranquilo|Tranquila}, tengo un plan. Atizar." },
    { "Esto huele a pelea." },
} },
victory = {
acts = {
    { "da un empellón amistoso a {target}", nil, "mounted outofreach", "body contact" }, { "se seca la frente y mira a {target}", nil, "selfundead", "hand eyes", weak = true },
    { "recupera el resuello junto a {target}", nil, "selfundead", "body", weak = true }, { "alza un puño triunfal hacia {target}", nil, nil, "hand" },
    { "hace recuento de golpes ante {target}", nil, nil, "face", weak = true }, { "guarda el arma y hace un gesto de aprobación a {target}", "weapon", nil, "hand head" },
    { "choca los cinco con {target}", nil, "mounted outofreach", "hand contact" }, { "dedica a {target} una sonrisa agotada", nil, nil, "face" },
},
manners = {
    { "frotándose el hombro", nil, nil, "hand" }, { "con cara de satisfacción", nil, nil, "face" }, { "bufando como un buey", nil, "selfundead", "voice", mute = true },
    { "haciéndose crujir el cuello", nil, nil, "head" },
},
speech = {
    { "No ha estado mal, ¿eh?" }, { "He visto cosas peores." }, { "Trabajo hecho." }, { "Sigues de una pieza, algo es algo." }, { "¿Queda alguno más?" }, { "Esto me ha dado sed." },
    { "Les has dado bien." }, { "Cuando quieras repetimos." }, { "Me duele todo. Buena señal.", nil, "selfundead" }, { "No lo cuentes, pero casi me resbalo." },
    { "Huele a chamusquina. Buen trabajo.", "mage", nil, nil, w = 2 }, { "Sin ti no lo cuento.", "healer", nil, nil, w = 2 }, { "Pegas como un árbol que se cae.", "warrior", nil, nil, w = 2 },
    { "Esa fiera tuya se ha ganado un hueso.", "hunter", nil, nil, w = 2 }, { "Ni he visto moverse tu arma.", "rogue", nil, nil, w = 2 }, { "Tu demonio ha arrimado el hombro.", "warlock", nil, nil, w = 2 },
    { "Has aguantado como se debe.", "younger", nil, nil, w = 2 }, { "Lo más difícil lo has hecho tú, lo reconozco.", "seasoned", nil, nil, w = 2 }, { "Esto habrá que enderezarlo a martillazos.", "smithing", nil, "craft" },
    { "¿Quién conserva todos los dientes?" }, { "Pues ya está." }, { "Qué pinta tenemos." }, { "He echado siestas más descansadas.", nil, "selfundead" },
    { "No has perdido la cabeza. Bien." }, { "Bueno, ¿se come o qué?" }, { "Así aprenderán." }, { "No puedo con mi alma, pero repetiría." },
    { "Esta la vamos a contar mucho tiempo." },
} },
thanks = {
acts = {
    { "da una palmada en el hombro a {target}", nil, "mounted outofreach npc", "hand contact", weak = true }, { "se rasca el cogote delante de {target}", nil, nil, "hand", weak = true },
    { "farfulla un agradecimiento a {target}", nil, nil, "voice", mute = true }, { "da las gracias a {target} con la cabeza", nil, nil, "head" }, { "gruñe su agradecimiento a {target}", nil, nil, "voice", mute = true },
    { "sacude la mano de {target} con demasiado brío", nil, "mounted", "hand contact", weak = true }, { "agradece el detalle a {target} con un empujón amistoso", nil, "npc mounted outofreach", "body contact" },
    { "alza la mano hacia {target} en señal de gratitud", nil, nil, "hand" }, { "se mira las botas delante de {target}", "boots", "mounted selftauren selftroll", "eyes", weak = true },
},
manners = {
    { "sin {mirarlo|mirarla} a los ojos", nil, nil, "eyes" }, { "con cara de apuro", nil, nil, "face" }, { "sin dar con las palabras", nil, nil, "voice", mute = true }, { "carraspeando", nil, nil, "voice" },
},
speech = {
    { "Gracias, ¿eh?" }, { "Bueno. Te debo una." }, { "Estas cosas no las olvido. Gracias." }, { "No tenías por qué. Gracias." }, { "Gracias. La próxima ronda la pago yo.", nil, "innkeeper" },
    { "Eres buena gente. Gracias." }, { "No se me da bien decirlo. Gracias." }, { "Gracias. Si hacen falta brazos, ya sabes.", nil, "npc" }, { "De esta me acordaré. Gracias." },
    { "Se agradece. Pero no lo vayas contando." }, { "Gracias. Lo que se te rompa, corre de mi cuenta.", "smithing", "smith", "craft" }, { "Vaya corazón el tuyo. Gracias.", "short", "selfshort", nil, w = 2 },
    { "Gracias. Se está bien bajo tu techo.", "innkeeper", nil, nil, w = 4 }, { "Gracias. Eso es un buen trabajo.", "smith", nil, nil, w = 4 }, { "Gracias. Esta vez ni me has desplumado.", "merchant", nil, nil, w = 4 },
    { "Gracias por la guardia. Se duerme mejor.", "guard", nil, nil, w = 4 }, { "Gracias por cuidar de las bestias.", "stables", nil, nil, w = 4 }, { "Gracias por la lección.", "trainer", nil, nil, w = 4 },
    { "Gracias. Guárdamelo todo bien.", "banker", nil, nil, w = 4 }, { "Gracias. Apártame uno gordo.", "fisher", nil, nil, w = 4 },
    { "Mira, eso ha estado muy bien. Gracias." }, { "Gracias. Buen detalle, pero que no se te suba a la cabeza.", nil, "npc" }, { "Te lo devolveré. Palabra." }, { "Pues eso... que gracias." },
    { "Gracias. Para estas cosas tengo buena memoria." }, { "Te has portado. Gracias." }, { "Gracias. Algún día me tocará a mí." }, { "Gracias. Me quitas un peso de encima." },
} },
farewell = {
acts = {
    { "se despide de {target} con un gesto y da media vuelta", nil, "mounted", "body hand gone", mute = true }, { "se echa el fardo al hombro y se despide de {target}", nil, "mounted", "hand" },
    { "levanta la mano para despedirse de {target}", nil, nil, "hand" }, { "se despide de {target} con un movimiento de barbilla", nil, nil, "head" },
    { "da a {target} una última palmada en el hombro", nil, "npc mounted outofreach", "hand contact" }, { "gruñe un adiós a {target}", nil, nil, "voice", mute = true },
    { "se aparta del mostrador de {target}", "counter", "mounted", "body", weak = true, w = 2 }, { "echa atrás el taburete y se despide de {target}", "inn", "npc mounted", "body", w = 2 },
    { "hace girar su montura y agita la mano hacia {target}", "mounted", nil, "body hand", w = 3 },
},
manners = {
    { "subiéndose el cinturón", "belt", nil, "hand" }, { "sin ceremonias", nil, nil, "face" }, { "bostezando", "evening", "selfundead", "voice", mute = true }, { "sin mirar atrás", nil, nil, "eyes", mute = true, after = "gone" },
},
speech = {
    { "¡Bueno, ya nos veremos!" }, { "No puedo estar aquí todo el día. Adiós." }, { "Cuídate el pellejo." }, { "Procura no morirte.", nil, "npc undead" }, { "Ya nos cruzaremos." }, { "No te mueras de alguna bobada.", nil, "npc undead" },
    { "Bueno, yo me voy." }, { "Hasta la próxima. Pagas tú.", nil, "npc" }, { "¡Buen camino!", nil, "npc" }, { "Duerme algo, que tienes mala pinta. Adiós.", "night", "npc undead" }, { "Se hace tarde, me retiro.", "evening" },
    { "Abrígate, que hace un frío que corta. Adiós.", "cold", nil, "cold", w = 2 }, { "Por aquí no te quedes a solas.", "grim", "npc", nil, w = 3 }, { "Mira dónde pisas ahí fuera.", "outdoors", "npc" },
    { "Que te vaya bien por esos caminos. Adiós.", "short", "selfshort", nil, w = 2 }, { "Y ojo con el fuego. Adiós.", "mage", nil, nil, w = 2 }, { "Y las manos en tus bolsillos. Adiós.", "rogue", nil, nil, w = 2 },
    { "Da bien de comer a esa bestia. Adiós.", "hunter", nil, nil, w = 2 }, { "Que no se te vacíe la jarra.", "dwarf selfdwarf", nil, nil, w = 2 }, { "Lleva bien esos colores. Hasta otra.", "guild", nil, nil, w = 2 },
    { "Guárdame un barril fresco.", "innkeeper", nil, nil, w = 4 }, { "Buena guardia. Y no des cabezadas.", "guard", nil, nil, w = 4 }, { "Que no se te apague la fragua.", "smith", nil, nil, w = 4 },
    { "Volveré con la bolsa más llena.", "merchant", nil, nil, w = 4 }, { "Dales de comer de mi parte. Adiós.", "stables", nil, nil, w = 3 }, { "Me voy a practicar todo eso. Hasta otra.", "trainer", nil, nil, w = 4 },
    { "Y mi oro, ni tocarlo.", "banker", nil, nil, w = 4 }, { "Buena pesca.", "fisher", nil, nil, w = 4 },
    { "Bueno, el camino espera.", nil, "npc" }, { "Me voy antes de echar raíces." }, { "Ya nos veremos un día de estos." },
    { "Si alguien te busca las cosquillas, di que me conoces." }, { "Saluda a los tuyos de mi parte. Adiós." }, { "Me marcho, y sin lagrimitas." }, { "Come algo antes de salir. Adiós.", nil, "npc tauren orc dwarf undead" },
    { "Esto hay que repetirlo.", nil, "npc" }, { "Ojo abierto y panza llena. Adiós." }, { "Me quedan leguas por delante. Adiós.", "outdoors", "npc" }, { "He tenido peores compañías. Hasta otra." },
    { "Las botas me piden camino. Adiós.", nil, "selftauren selftroll" }, { "La cabeza alta y el golpe recto. Adiós.", nil, "npc" }, { "Hasta que los caminos digan otra cosa." },
} },
} }

---------------------------------------------------------------- Noble: greetings, introductions, townsfolk

P.noble = {
acts = {
    { "saluda a {target} con una inclinación de cabeza", nil, nil, "head" },
    { "hace una reverencia ante {target}", nil, "mounted", "body" },
    { "saluda a {target} con la mano sobre el corazón", nil, nil, "hand" },
    { "dirige a {target} un cortés saludo", nil, nil, "voice" },
    { "se inclina ligeramente ante {target}", nil, "mounted", "body" },
    { "se detiene a una distancia respetuosa de {target}", nil, "mounted companion", "body", weak = true },
    { "dedica a {target} una mirada benévola", nil, "seasoned", "eyes face" },
    { "muestra la palma abierta a {target} en señal de paz", "stranger", nil, "hand" },
    { "se vuelve hacia {target}", nil, nil, "body", weak = true },
    { "se adelanta al encuentro de {target}", nil, "mounted counter", "body", weak = true },
    { "saluda con deferencia a {target}", nil, nil, "face" },
    { "cede el paso a {target}", nil, "mounted present npc inn companion", "body" },
    { "baja la punta de su arma ante {target}", "weapon", "present npc inn city", "hand" },
    { "estrecha el antebrazo de {target}", "known", "mounted", "hand contact" },
    { "posa una mano en el hombro de {target}", "companion", "mounted outofreach", "hand contact", w = 2 },
    { "se levanta de la mesa al ver llegar a {target}", "inn", "npc mounted", "body", w = 2 },
    { "invita con un ademán a {target} a tomar asiento", "inn", "npc mounted", "hand", w = 2 },
    { "saluda a {target} desde la silla de montar", "mounted", nil, "body hand", w = 3 },
    { "se quita un guante y tiende la mano a {target}", "present gloves", "mounted", "hand contact" },
    { "se presenta ante {target}", "present", "mounted", "body", weak = true },
    { "saluda a {target} como mandan las formas", "guard", nil, "hand", w = 3 },
    { "aguarda a que {target} alce la vista de sus quehaceres", "counter", "mounted", "eyes", weak = true, w = 2 },
},
manners = {
    { "sin apresurarse", nil, nil, "face", after = "body" }, { "con aire solemne", nil, "companion", "face" }, { "con cierta reserva", "stranger", nil, "face" },
    { "sosteniendo su mirada", nil, "npc", "eyes" }, { "con porte erguido", nil, "mounted", "body" },
    { "con una leve sonrisa", "known", nil, "face" }, { "sin ocultar su alegría", "companion", nil, "face", w = 2 },
    { "arrebujándose en la capa", "cold cloak", "selfundead", "hand cold", w = 2 }, { "enjugándose con discreción la frente", "hot", "selfundead", "hot hand", w = 2 },
    { "disimulando el cansancio", "evening", nil, "face" }, { "dejando la copa en la mesa", "inn", nil, "hand mug", w = 2 }, { "sacudiéndose el hollín de la manga", "smithing", nil, "hand craft", w = 2 },
    { "y dice con voz pausada", nil, nil, "voice", voiced = true }, { "y pregunta con cortesía", nil, nil, "voice", voiced = true, asks = true },
    { "palmeando el cuello de su montura", "mounted", nil, "hand", w = 2 },
    { "agachándose un poco para {verlo|verla} mejor", "short", "selfshort npc mounted", "head body", w = 2 },
},
speech = {
    { "{salutation}.", nil, "present" }, { "{salutation}. Espero no importunar." }, { "Espero que el camino te haya sido leve.", "outdoors", "npc" },
    { "¿Puedo servirte en algo?", "stranger" }, { "Parece que buscas tu camino.", "stranger outdoors" }, { "Es grato encontrar un rostro honrado.", "stranger" },
    { "Nuestras sendas vuelven a cruzarse.", "known" }, { "Aquí estás. ¿Cómo te encuentras?", "known" }, { "Guardaba un grato recuerdo de ti.", "known" },
    { "Tu ausencia se ha hecho notar.", "companion", nil, nil, w = 2 }, { "Me alegra hallarte con vida.", "companion", "undead", nil, w = 2 },
    { "El día promete ser largo.", "morning" }, { "La hora es avanzada. Procura descansar.", "night", "npc" }, { "La noche se echa encima.", "evening" },
    { "Guárdate del frío, que no perdona.", "cold", "npc", "cold", w = 2 }, { "Bajo este sol, administra bien tu agua.", "hot day", "npc", "hot", w = 2 },
    { "Esta tierra está maldita. No bajes la guardia.", "grim", nil, nil, w = 3 }, { "¿Querrás compartir mi mesa?", "inn", "npc", "mug", w = 2 },
    { "Esta ciudad nunca duerme.", "city night" }, { "A tu armadura le vendría bien un martillo. Ven a verme.", "smithing armored", "npc", "craft", w = 2 },
    { "Siempre he admirado la obra de los enanos.", "dwarf", "selfdwarf npc", nil, w = 2 }, { "Que nuestros ancestros velen por ti.", "dwarf selfdwarf", nil, nil, w = 3 },
    { "Tu pueblo ha obrado maravillas.", "gnome", "selfgnome npc", nil, w = 2 }, { "Que la luna alumbre tus pasos.", "elf", nil, nil, w = 2 },
    { "Los humanos tienen el arrojo de quien vive deprisa.", "human", "selfhuman npc" }, { "El honor de los orcos no necesita pruebas.", "orc", "selforc npc", nil, w = 2 },
    { "Que tus loas te sean propicios.", "troll", "selftroll", nil, w = 2 }, { "Tu calma es una lección para todos.", "tauren", "selftauren npc", nil, w = 2 },
    { "Ninguna pena dura eternamente, ni siquiera la tuya.", "undead", "selfundead", nil, w = 2 }, { "Sé {bienvenido|bienvenida} entre quienes pisan el suelo.", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "La Luz sea contigo.", "paladin", nil, nil, w = 2 }, { "Tu sola presencia tranquiliza a los heridos.", "healer", "npc", nil, w = 2 },
    { "Se dice que las artes arcanas exigen mucho.", "mage", "npc", nil, w = 2 }, { "Espero que tu arte no te cueste demasiado caro.", "warlock", "npc", nil, w = 2 },
    { "Las bestias eligen bien a quién seguir.", "hunter", "npc", nil, w = 2 }, { "Tu acero parece haber visto mucho.", "warrior", "npc", nil, w = 2 },
    { "No te he oído acercarte.", "rogue", "npc", nil, w = 2 }, { "La naturaleza te sonríe.", "druid", nil, nil, w = 2 },
    { "Que los elementos te sean favorables.", "shaman", nil, nil, w = 2 }, { "Tus plegarias son muy apreciadas.", "priest", "npc", nil, w = 2 },
    { "Permíteme un consejo: no viajes {solo|sola}.", "younger outdoors", "npc" }, { "Sería un honor aprender de ti.", "seasoned", "npc", nil, w = 2 },
    { "Bajo un mismo estandarte, hasta el final.", "guild", nil, nil, w = 2 },
    { "Si es posible, quisiera una habitación.", "innkeeper night", nil, nil, w = 3 }, { "Tu casa goza de buena fama.", "innkeeper", nil, nil, w = 4 },
    { "Tu trabajo habla por sí solo.", "smith", nil, nil, w = 4 }, { "¿Qué tienes hoy a la venta?", "merchant", "night", w = 4 },
    { "¿Está todo en calma en tu ronda?", "guard", nil, nil, w = 4 }, { "¿Has visto pasar algo fuera de lo común?", "guard", nil, nil, w = 3 },
    { "Se nota que tus animales están bien cuidados.", "stables", nil, nil, w = 4 }, { "Vengo a mejorar en mi arte, si te place.", "trainer", nil, nil, w = 4 },
    { "Que las aguas te sean generosas.", "fisher", nil, nil, w = 4 }, { "Vengo a ocuparme de mis bienes.", "banker", nil, nil, w = 4 },
    { "¿Qué nuevas hay por aquí?", "npc" }, { "Disculpa la interrupción.", "npc" }, { "¿Me concedes un instante?", "npc" },
    { "Es grato volver a este lugar.", "npc liked" }, { "No quisiera robarte mucho tiempo.", "npc" }, { "Confío en que los negocios marchen bien.", "counter npc" },
    { "Vengo en busca de consejo.", "npc" }, { "Te agradezco que atiendas a quienes pasan.", "npc" },
    { "Permíteme presentarme: {me}.", "present" }, { "Me llamo {me}, para servirte.", "present" }, { "Soy {me}. Es un honor conocerte.", "present" },
    { "{me}. ¿Puedo saber tu nombre?", "present stranger" }, { "Mi nombre es {me}, y mi palabra es firme.", "present" },
    { "Soy {me}, y sirvo a la Luz.", "present selfpaladin", nil, nil, w = 2 }, { "{me}. El yunque y yo nos conocemos bien.", "present smithing", nil, "craft", w = 2 },
    { "{me}. Si hay mesa, hay conversación.", "present inn", nil, "mug" },
},
gestures = {
friend = {
acts = {
    { "abre los brazos para recibir a {target}", nil, "mounted outofreach", "hand" }, { "estrecha a {target} en un abrazo", nil, "mounted outofreach", "hand contact" },
    { "no oculta su alegría al reconocer a {target}", nil, nil, "face", weak = true },
    { "hace a {target} una honda reverencia de bienvenida", nil, "mounted", "body" }, { "se levanta para recibir a {target}", "inn", "mounted", "body", w = 2 },
    { "acerca su montura a la de {target}", "mounted", nil, "body", weak = true, w = 2 }, { "saluda a {target} como a un ser querido", nil, nil, "voice" },
},
manners = {
    { "visiblemente conmovido", "selfman", nil, "face" }, { "visiblemente conmovida", "selfwoman", nil, "face" },
    { "con una sonrisa sincera", nil, nil, "face" }, { "sin prisa por soltarse", nil, nil, "hand", after = "contact" }, { "olvidando toda etiqueta", nil, nil, "body" },
    { "sin apartar los ojos de su rostro", nil, nil, "eyes contact" },
},
speech = {
    { "Cuánto me alegra volver a verte." }, { "Has vuelto." }, { "Cuánto ha pasado desde la última vez." }, { "Temí no volver a verte." },
    { "Bendito sea este reencuentro." }, { "Te veo igual de bien." }, { "Tenemos mucho que contarnos." }, { "Los caminos te devuelven sin daño.", nil, "undead" },
    { "Mi casa siempre tendrá un sitio para ti." }, { "Más de una vez me pregunté cómo te iba." }, { "¿Cómo te ha tratado el destino?" }, { "Permíteme mirarte bien." },
    { "Pocas cosas me dan tanta dicha." }, { "Cuéntame todo, sin prisa." }, { "Sigues en pie, y con eso me basta." }, { "La amistad no entiende de leguas." },
    { "Siéntate y descansa, te lo ruego.", "inn", "mounted", nil, w = 2 }, { "La Luz ha oído mis plegarias.", "paladin selfpaladin", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "alza su copa hacia {target}", nil, nil, "hand mug" }, { "brinda solemnemente con {target}", nil, "mounted", "hand mug" },
    { "sirve a {target} antes de servirse", "inn", "mounted", "hand mug" }, { "levanta la copa en honor de {target}", nil, nil, "hand mug" },
    { "bebe a la salud de {target}", nil, nil, "hand mug voice drunk", mute = true }, { "ofrece su odre a {target}", nil, "inn", "hand mug" },
    { "hace chocar su copa con la de {target}", nil, "mounted", "hand mug" },
},
manners = {
    { "con gesto ceremonioso", nil, nil, "face" }, { "sin prisa alguna", nil, nil, "body" }, { "poniéndose en pie", "inn", "mounted", "body" },
    { "{mirándolo|mirándola} a los ojos", nil, nil, "eyes" }, { "sin derramar ni una gota", nil, nil, "hand", after = "drunk" },
},
speech = {
    { "A tu salud.", nil, "undead" }, { "Por los ausentes." }, { "Por los que nos precedieron." }, { "Que la fortuna te acompañe." }, { "Por la paz, mientras dure." },
    { "Por los días venideros." }, { "Por la amistad, que todo lo aguanta." }, { "Que nunca falte pan en tu mesa." }, { "Por un feliz regreso a casa." },
    { "Por los valientes." }, { "Que tu nombre se pronuncie siempre con cariño." }, { "Por el honor y por quienes lo guardan." }, { "Bebamos por este instante." },
    { "Por la palabra dada." }, { "Que este trago te temple el ánimo.", "cold", nil, "cold", w = 2 }, { "Por la sombra y el agua fresca.", "hot", nil, "hot", w = 2 },
    { "Por una noche sin sobresaltos.", "night" }, { "Por nuestro estandarte.", "guild", nil, nil, w = 2 },
} },
battle = {
acts = {
    { "desenvaina su arma y saluda con ella a {target}", "weapon", nil, "hand" }, { "se cuadra al lado de {target}", nil, "mounted", "body", weak = true },
    { "se lleva el puño al pecho mirando a {target}", nil, nil, "hand eyes" }, { "hace a {target} un grave gesto de cabeza", nil, nil, "head", weak = true },
    { "se pone por delante de {target}", nil, "mounted seasoned", "body" }, { "posa la mano en el hombro de {target} para darle ánimo", nil, "mounted outofreach seasoned", "hand contact" },
    { "estrecha el antebrazo de {target} antes del choque", nil, "mounted", "hand contact" },
    { "alza la mano hacia {target} en señal de apoyo", nil, nil, "hand" },
},
manners = {
    { "con expresión grave", nil, nil, "face" }, { "con la mirada fija al frente", nil, nil, "eyes" }, { "ciñéndose el cinto", "belt", nil, "hand" },
    { "respirando hondo", nil, "selfundead", "body" }, { "en completo silencio", nil, nil, "voice", mute = true },
},
speech = {
    { "Lucharé a tu lado." }, { "Que el valor no nos abandone." }, { "Mantengamos la unión." }, { "Mi arma está a tu servicio." },
    { "Sin temor." }, { "Con honor, hasta el final." }, { "Que nadie quede atrás." }, { "Yo abriré la marcha.", nil, "seasoned mage priest warlock" },
    { "Aguarda mi señal.", nil, "seasoned" }, { "Guarda mi costado y yo guardaré el tuyo." }, { "Hoy se verá de qué estamos hechos.", nil, "night" }, { "Con firmeza." },
    { "Si caigo, sigue adelante." }, { "Cuenta conmigo." }, { "Que la Luz guíe nuestro brazo.", "paladin selfpaladin", nil, nil, w = 2 },
    { "Permanece cerca de mí.", "younger", nil, nil, w = 2 }, { "Tu experiencia nos guiará.", "seasoned", nil, nil, w = 2 }, { "Confío en tus cuidados.", "healer", nil, nil, w = 2 },
    { "Que tus sortilegios sean certeros.", "mage", nil, nil, w = 2 }, { "Por nuestro estandarte.", "guild", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "saluda a {target} con su arma", "weapon", nil, "hand" }, { "inclina la frente ante {target} en señal de estima", nil, nil, "head" },
    { "envaina su arma y se vuelve hacia {target}", "weapon", nil, "hand body", weak = true }, { "estrecha la mano de {target} con gravedad", nil, "mounted", "hand contact" },
    { "se cerciora con la mirada de que {target} sigue en pie", nil, nil, "eyes", weak = true }, { "rinde homenaje a {target} con la mano en el pecho", nil, nil, "hand" },
    { "dedica a {target} una sonrisa serena", nil, nil, "face" },
},
manners = {
    { "recobrando el aliento", nil, "selfundead", "voice" }, { "con alivio en el rostro", nil, nil, "face" }, { "sin vanagloria alguna", nil, nil, "face" },
    { "quitándose el polvo de la ropa", nil, nil, "hand" }, { "con paso cansado", nil, "mounted", "body" },
},
speech = {
    { "Ha sido un honor." }, { "Has combatido bien." }, { "La jornada es nuestra." }, { "¿Estás {ileso|ilesa}?" }, { "Ya podemos respirar.", nil, "selfundead" },
    { "No habrá sido en vano." }, { "Luchar a tu lado es un privilegio." }, { "Demos gracias por seguir en pie." }, { "Que descansen los caídos." },
    { "Has mostrado gran temple." }, { "Nuestros mayores estarían orgullosos." }, { "Tomemos aliento.", nil, "selfundead" }, { "Al final, todo ha salido bien." },
    { "Sin ti, otro gallo habría cantado." }, { "La Luz ha estado con nosotros.", "paladin selfpaladin", nil, nil, w = 2 },
    { "Tus cuidados nos han sostenido.", "healer", nil, nil, w = 2 }, { "Has crecido ante mis ojos.", "younger", "stranger", nil, w = 2 }, { "He aprendido mucho al verte.", "seasoned", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "se inclina con gratitud ante {target}", nil, "mounted", "body" }, { "agradece el gesto a {target} con la mano en el pecho", nil, nil, "hand" },
    { "da las gracias a {target} con una inclinación de cabeza", nil, nil, "head" }, { "estrecha la mano de {target} entre las suyas", nil, "mounted", "hand contact" },
    { "dirige a {target} una mirada agradecida", nil, nil, "eyes" }, { "expresa su gratitud a {target}", nil, nil, "voice", weak = true },
    { "se vuelve hacia {target} con emoción contenida", nil, nil, "face", weak = true },
},
manners = {
    { "con toda sinceridad", nil, nil, "voice" }, { "con una cálida sonrisa", nil, "selfundead", "face" }, { "sin escatimar cortesía", nil, nil, "body" },
    { "con visible respeto", nil, nil, "face" }, { "sin necesidad de palabras", nil, nil, "voice", mute = true },
},
speech = {
    { "Te doy las gracias." }, { "Estoy en deuda contigo." }, { "No olvidaré tu gentileza." }, { "Eres muy {generoso|generosa}." }, { "Que la fortuna te lo devuelva." },
    { "Gracias de todo corazón.", nil, "selfundead" }, { "Has obrado con nobleza." }, { "Cuenta conmigo cuando lo precises." }, { "Mi gratitud te acompaña." },
    { "No sé cómo corresponderte." }, { "Un gesto así honra a quien lo hace." }, { "Te estoy muy [agradecido|agradecida]." }, { "Ojalá pueda devolverte el favor." },
    { "Tienes mi respeto y mi gratitud." }, { "Gracias por tu hospitalidad.", "innkeeper", nil, nil, w = 4 }, { "Gracias. Es una labor admirable.", "smith", nil, nil, w = 4 },
    { "Gracias por tus buenos oficios.", "merchant", nil, nil, w = 4 }, { "Gracias por velar por todos.", "guard", nil, nil, w = 4 }, { "Gracias por tus enseñanzas.", "trainer", nil, nil, w = 4 },
    { "Gracias por cuidar tan bien de las bestias.", "stables", nil, nil, w = 4 }, { "Gracias por custodiar mis bienes.", "banker", nil, nil, w = 4 }, { "Gracias. Buena pesca tengas.", "fisher", nil, nil, w = 4 },
} },
farewell = {
acts = {
    { "se despide de {target} con una reverencia", nil, "mounted", "body" }, { "se despide de {target} con una inclinación de cabeza", nil, nil, "head" },
    { "alza la mano para despedir a {target}", nil, nil, "hand" }, { "saluda a {target} una última vez y se aleja", nil, "mounted", "body hand gone", mute = true },
    { "estrecha el antebrazo de {target} a modo de adiós", nil, "mounted", "hand contact" }, { "se cubre con la capa y se despide de {target}", "outdoors cloak", "mounted", "hand", w = 2 },
    { "se despide de {target} desde su montura", "mounted", nil, "body", w = 3 }, { "se aparta cortésmente de {target}", nil, "mounted", "body", weak = true },
},
manners = {
    { "con cierta melancolía", nil, nil, "face" }, { "sin apresurar la despedida", nil, nil, "body" }, { "volviendo una vez la vista", nil, nil, "eyes", mute = true, after = "gone" },
    { "con la mano sobre el pecho", nil, nil, "hand" },
},
speech = {
    { "Hasta que volvamos a vernos." }, { "Que tu camino sea seguro.", nil, "npc" }, { "Ve en paz.", nil, "npc" }, { "Cuídate mucho." }, { "Ha sido un placer." },
    { "Que la fortuna guíe tus pasos.", nil, "npc" }, { "No tardes en volver.", nil, "npc" }, { "Debo partir." }, { "Guardaré memoria de este encuentro." },
    { "Que nada te falte." }, { "Adiós, y gracias por tu compañía." }, { "Mis mejores deseos te acompañan." }, { "El deber me llama." }, { "Que tengas un buen descanso.", "night" },
    { "Que la noche te sea tranquila.", "evening" }, { "Abrígate bien.", "cold", nil, "cold", w = 2 }, { "No te demores en estas tierras.", "grim", "npc", nil, w = 3 },
    { "Que la Luz te guarde.", "paladin selfpaladin", nil, nil, w = 2 }, { "Queda con bien.", "npc" }, { "Que te vaya bien en tu oficio.", "counter" },
} },
} }

---------------------------------------------------------------- Mysterious: greetings, introductions, townsfolk

P.mysterious = {
acts = {
    { "observa con atención a {target}", nil, nil, "eyes", weak = true },
    { "inclina apenas la cabeza ante {target}", nil, nil, "head" },
    { "traza en el aire un signo leve ante {target}", nil, nil, "hand" },
    { "saluda a {target} con dos dedos sobre los labios", nil, nil, "hand" },
    { "clava la mirada en {target}", nil, "companion", "eyes", weak = true },
    { "sale de las sombras junto a {target}", "night", "mounted inn", "body", weak = true, w = 2 },
    { "aparece sin ruido al lado de {target}", nil, "mounted selftauren", "body", weak = true },
    { "dedica a {target} una sonrisa enigmática", nil, nil, "face" },
    { "se toca la frente al ver a {target}", nil, nil, "hand" },
    { "susurra un saludo a {target}", nil, nil, "voice", mute = true },
    { "asiente como si llevara rato esperando a {target}", nil, nil, "head" },
    { "contempla largamente a {target}", "stranger", "npc", "eyes", weak = true },
    { "alza despacio una mano hacia {target}", nil, nil, "hand" },
    { "se detiene un instante ante {target}", nil, "mounted", "body", weak = true },
    { "mira por encima del hombro antes de saludar a {target}", nil, nil, "head eyes" },
    { "hace sitio en su mesa a {target} sin levantar la vista", "inn", "npc mounted", "hand eyes", w = 2 },
    { "gira lentamente su copa mientras observa a {target}", "inn", "npc", "hand mug", weak = true, w = 2 },
    { "refrena su montura y observa a {target}", "mounted", nil, "body eyes", weak = true, w = 3 },
    { "saluda a {target} desde lo alto de su montura con un leve ademán", "mounted", nil, "hand", w = 2 },
    { "deja una moneda sobre el mostrador y mira a {target}", "counter", nil, "hand eyes", weak = true, w = 2 },
    { "esboza ante {target} una reverencia apenas visible", nil, "mounted", "body" },
    { "tiende a {target} una mano enguantada", "present gloves", "mounted", "hand contact" },
},
manners = {
    { "sin despegar los labios", nil, nil, "voice", mute = true }, { "con una media sonrisa", nil, nil, "face" }, { "sin parpadear", nil, nil, "eyes" },
    { "como quien sabe más de lo que dice", nil, nil, "face" }, { "ocultando el rostro a medias", nil, "present", "head" },
    { "vigilando los alrededores", nil, nil, "eyes" }, { "con las manos a la espalda", nil, "mounted", "hand" },
    { "envolviéndose en su capa", "cold cloak", "selfundead", "cold hand", w = 2 }, { "sin que el calor parezca importarle", "hot", nil, "hot", w = 2 },
    { "apartándose de la luz", "night", nil, "body", w = 2 }, { "dando vueltas a una moneda entre los dedos", nil, "mounted", "hand" },
    { "sin apartarse de su rincón", "inn", nil, "body", w = 2 }, { "desde lo alto de su silla", "mounted", nil, "body", w = 2 },
    { "con la mirada perdida más allá", nil, nil, "eyes" },
    { "y deja caer", nil, nil, "voice", voiced = true, quiet = true }, { "y dice con aire de misterio", nil, nil, "voice", voiced = true },
    { "y pregunta con intención", nil, nil, "voice", voiced = true, asks = true },
},
speech = {
    { "{salutation}. O eso dicen.", nil, "present" }, { "Sabía que nos encontraríamos." }, { "Las casualidades no existen." }, { "Te esperaba.", "known" },
    { "Tu rostro me es desconocido. De momento.", "stranger" }, { "Traes polvo de muy lejos.", "stranger outdoors", "npc" }, { "Todos guardamos algo. ¿Tú qué guardas?", "stranger" },
    { "Otra vez tú. Interesante.", "known", "companion" }, { "Has cambiado. O he cambiado yo.", "known" }, { "El hilo vuelve a anudarse.", "known" },
    { "Los buenos secretos se comparten entre pocos.", "companion" }, { "Soñé con este encuentro. No preguntes.", "companion" }, { "Me preguntaba cuándo volveríamos a vernos.", "companion" },
    { "La mañana revela lo que la noche esconde.", "morning" }, { "A estas horas solo velan los que tienen motivos.", "night" }, { "Las sombras ya se alargan.", "evening" },
    { "El frío conserva bien los secretos.", "cold", nil, "cold", w = 2 }, { "La arena no olvida ninguna huella.", "hot outdoors", nil, "hot", w = 2 },
    { "Aquí los muertos escuchan.", "grim", nil, nil, w = 3 }, { "Los árboles tienen memoria.", "woods outdoors", nil, nil, w = 2 },
    { "Las paredes oyen. Habla bajo.", "inn" }, { "En la ciudad todo se compra, hasta el silencio.", "city" }, { "No todos los caminos figuran en los mapas.", "outdoors" },
    { "La piedra calla, pero recuerda.", "dwarf", "npc", nil, w = 2 }, { "Tus engranajes no lo explican todo.", "gnome", "selfgnome npc", nil, w = 2 },
    { "La luna te cuenta sus secretos.", "elf", "npc", nil, w = 2 }, { "Tu gente vive deprisa. ¿Qué buscará con tanto afán?", "human", "selfhuman npc" },
    { "Tras tu temple hay algo que vigila.", "orc", "selforc npc", nil, w = 2 }, { "Tus loas cuchichean.", "troll", "npc", nil, w = 2 },
    { "El viento de las llanuras habla de ti.", "tauren", "npc", nil, w = 2 }, { "Tú has visto el otro lado.", "undead", "selfundead", nil, w = 3 },
    { "Dicen que el cielo cuenta cosas a los tuyos.", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "Lo arcano siempre pide algo a cambio.", "mage", "npc", nil, w = 2 }, { "Tu sombra no va sola.", "warlock", nil, nil, w = 2 },
    { "Pisas con mucho cuidado. Haces bien.", "rogue", nil, nil, w = 2 }, { "Rezas por otros. ¿Quién reza por ti?", "priest", nil, nil, w = 2 },
    { "Tu acero tiene historias que no cuentas.", "warrior", "npc", nil, w = 2 }, { "Las bestias ven lo que otros no.", "hunter", nil, nil, w = 2 },
    { "Aún no sabes lo que te aguarda.", "younger", "npc", nil, w = 2 }, { "Ojos como los tuyos han visto demasiado.", "seasoned", nil, nil, w = 2 },
    { "Un mismo emblema, distintos secretos.", "guild", nil, nil, w = 2 }, { "Reconozco una mano que sana.", "healer", "npc", nil, w = 2 },
    { "Sirve algo oscuro y sin preguntas.", "innkeeper", nil, "mug", w = 4 }, { "¿Quién ha pasado por aquí esta noche?", "innkeeper night", nil, nil, w = 3 },
    { "El fuego de tu fragua dice cosas.", "smith", nil, nil, w = 4 }, { "Busco algo que no está a la vista.", "merchant", nil, nil, w = 4 },
    { "¿Qué has visto que no hayas contado?", "guard", nil, nil, w = 4 }, { "Tus bestias saben quién va y quién viene.", "stables", nil, nil, w = 3 },
    { "Enséñame lo que no está escrito.", "trainer", nil, nil, w = 4 }, { "Bajo el agua hay más que peces.", "fisher", nil, nil, w = 4 }, { "Hay cosas que solo se confían a un cofre bien cerrado.", "banker", nil, nil, w = 4 },
    { "No me has visto, si alguien pregunta.", "npc" }, { "¿Qué se rumorea?", "npc" }, { "Vengo por una respuesta, quizá por dos.", "npc" },
    { "Sabes escuchar. Se nota.", "npc" }, { "Este lugar guarda más de lo que enseña.", "npc" }, { "Tu silencio vale tanto como tu mercancía.", "npc liked merchant" },
    { "Las noticias corren. Algunas cojean.", "npc" }, { "Hablemos sin que nadie escuche.", "npc" },
    { "Puedes llamarme {me}.", "present" }, { "{me}. No hace falta que sepas más.", "present" }, { "Hoy respondo al nombre de {me}.", "present", "night" },
    { "{me}. Recuérdalo, o no.", "present" }, { "Mi nombre es {me}. El resto, ya lo irás sabiendo.", "present" }, { "{me}. Aunque algo me dice que ya lo sabías.", "present" },
    { "Me llaman {me}, entre otras cosas.", "present" }, { "{me}. Ahora me debes el tuyo.", "present" },
},
gestures = {
friend = {
acts = {
    { "se acerca a {target} como si el tiempo no hubiera pasado", nil, "mounted", "body", weak = true }, { "toca con dos dedos el brazo de {target}", nil, "mounted outofreach", "hand contact" },
    { "sonríe apenas al reconocer a {target}", nil, nil, "face", weak = true }, { "sale al encuentro de {target}", nil, "mounted", "body", weak = true },
    { "saluda a {target} con un antiguo ademán", nil, nil, "hand" }, { "aparta una silla para {target}", "inn", "mounted", "hand", w = 2 },
    { "abraza brevemente a {target}", nil, "mounted outofreach", "hand contact" }, { "saluda a {target} con un asentimiento cómplice", nil, nil, "head" },
},
manners = {
    { "sin mostrar sorpresa", nil, nil, "face" }, { "con un brillo en la mirada", nil, nil, "eyes" }, { "tras una larga pausa", nil, nil, "body" },
    { "sin decir palabra", nil, nil, "voice", mute = true },
},
speech = {
    { "Sabía que volverías." }, { "Las piedras ya me avisaron." }, { "Has tardado justo lo necesario." }, { "Volver es un arte, y lo dominas." },
    { "Guardé tu secreto." }, { "No todo el que se va regresa." }, { "Era hoy. Lo sabía.", nil, "night" }, { "¿Qué has visto ahí fuera?" },
    { "Seguimos donde lo dejamos." }, { "Hay cosas que solo puedo contarte a ti." }, { "El mundo ha dado muchas vueltas." },
    { "Me alegro de verte. No se lo digas a nadie." }, { "Siéntate. La historia es larga.", "inn", "mounted", nil, w = 2 }, { "Ni la muerte te retiene, por lo que veo.", "undead", nil, nil, w = 2 },
    { "Tu sombra te ha delatado." }, { "Lo pendiente sigue pendiente." },
} },
toast = {
acts = {
    { "alza su copa a media altura hacia {target}", nil, nil, "hand mug" }, { "roza con su jarra la de {target}", nil, "mounted", "hand mug" },
    { "desliza una copa llena hasta {target}", "inn", "mounted", "hand mug" }, { "bebe sin dejar de mirar a {target}", nil, nil, "hand mug eyes drunk", mute = true },
    { "vierte unas gotas en el suelo y ofrece el resto a {target}", nil, "mounted", "hand mug" }, { "tiende a {target} un frasco sin etiqueta", nil, nil, "hand mug" },
    { "levanta el vaso hacia {target}", nil, nil, "hand mug" },
},
manners = {
    { "con una sonrisa fugaz", nil, nil, "face" }, { "con mucha parsimonia", nil, nil, "body" }, { "sin hacer ruido alguno", nil, nil, "voice", mute = true },
    { "mirando de soslayo", nil, nil, "eyes" },
},
speech = {
    { "Por lo que no se puede nombrar." }, { "Por los secretos bien guardados." }, { "Por los que miran sin ser vistos." }, { "Que lo que se diga aquí, aquí se quede." },
    { "Por las deudas que nadie ha escrito." }, { "Por los ausentes. Algunos escuchan." }, { "Bebe. Hay preguntas que sobran." }, { "Por la puerta que aún no hemos abierto." },
    { "Por el próximo encuentro, sea donde sea." }, { "Que la mala suerte mire hacia otro lado." }, { "Por lo que vendrá." }, { "Salud, mientras dure." },
    { "Por los nombres que ya no se pronuncian." }, { "Al apurar el trago llegan las respuestas." }, { "Por la noche, que todo lo tapa.", nil, "morning day" },
    { "Contra el frío, y contra otras cosas.", "cold", nil, "cold", w = 2 }, { "Este vino desata lenguas. Cuidado.", "inn" }, { "Por el emblema que nos une.", "guild", nil, nil, w = 2 },
} },
battle = {
acts = {
    { "susurra algo a {target}", nil, "mounted outofreach", "voice contact", mute = true }, { "se desliza hasta ponerse junto a {target}", nil, "mounted", "body", weak = true },
    { "traza un signo de protección hacia {target}", nil, nil, "hand" }, { "intercambia con {target} una mirada que lo dice todo", nil, nil, "eyes voice", mute = true },
    { "prepara el arma sin ruido y hace una seña a {target}", "weapon", nil, "hand" }, { "se lleva un dedo a los labios mirando a {target}", nil, nil, "hand", mute = true },
    { "asiente lentamente hacia {target}", nil, nil, "head", weak = true },
},
manners = {
    { "con calma inquietante", nil, nil, "face" }, { "sin perder de vista las sombras", nil, nil, "eyes" }, { "encapuchándose", "hood", "selftauren", "head" },
    { "sin hacer el menor ruido", "outdoors", "mounted", "body voice", quiet = true },
},
speech = {
    { "Ya sé cómo acaba esto." }, { "Que no nos oigan llegar." }, { "Hoy alguien descubrirá algo.", nil, "night" }, { "Observa antes de golpear." },
    { "No todo es lo que parece ahí delante." }, { "La paciencia también es un arma." }, { "Estaré donde menos se espere." }, { "Silencio." },
    { "El destino aún no se ha decidido." }, { "Si ves mi sombra, no temas." }, { "Que ignoren quiénes somos hasta el final." }, { "Calma. Todo llega." },
    { "Cuida tu espalda. Yo vigilo las sombras." }, { "Los presagios son buenos. Casi todos." }, { "No preguntes cómo lo sé: saldremos de esta." },
    { "Sigue mis pasos.", "younger", nil, nil, w = 2 }, { "Tú conoces este juego mejor que nadie.", "seasoned", nil, nil, w = 2 }, { "Que tu demonio guarde silencio.", "warlock", nil, nil, w = 2 },
    { "Prepara tus hechizos.", "mage", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "limpia despacio su arma y mira a {target}", "weapon", nil, "hand", weak = true }, { "hace a {target} una seña de aprobación", nil, nil, "hand" },
    { "contempla un momento a {target}", nil, nil, "eyes", weak = true }, { "inclina la cabeza con respeto ante {target}", nil, nil, "head" },
    { "sonríe de lado a {target}", nil, nil, "face" }, { "vuelve a la penumbra tras saludar a {target}", "night", "mounted", "body gone", mute = true, w = 2 },
    { "roza el hombro de {target} al pasar", nil, "mounted outofreach", "hand contact" },
},
manners = {
    { "como si nada hubiera ocurrido", nil, nil, "face" }, { "sin alardes", nil, nil, "body" }, { "escrutando aún los alrededores", nil, nil, "eyes" },
    { "con un suspiro casi imperceptible", nil, "selfundead", "voice" },
},
speech = {
    { "Estaba escrito." }, { "Algunos no esperaban este final." }, { "Has visto cosas. Guárdalas." }, { "Esto apenas comienza." }, { "La suerte tenía una deuda con nosotros." },
    { "No cantes victoria muy alto." }, { "Lo has hecho mejor de lo que anunciaban los signos." }, { "Recuerda lo que has visto." }, { "Otra historia que no contaremos." },
    { "¿Lo has notado? Algo nos miraba." }, { "Todo llega a quien sabe esperar." }, { "El silencio que queda es el mejor premio." }, { "Seguimos aquí. Curioso." },
    { "Borremos nuestras huellas.", "outdoors" }, { "Tienes más temple del que enseñas." }, { "Tu demonio disfrutó demasiado.", "warlock", nil, nil, w = 2 },
    { "Tus manos han burlado a la muerte.", "healer", nil, nil, w = 2 }, { "Ni tu sombra hizo ruido.", "rogue", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "inclina la cabeza ante {target} en señal de gratitud", nil, nil, "head" }, { "se toca el pecho mirando a {target}", nil, nil, "hand eyes", weak = true },
    { "esboza ante {target} una de sus escasas sonrisas", nil, nil, "face", weak = true }, { "agradece el favor a {target} con un leve ademán", nil, nil, "hand" },
    { "susurra las gracias a {target}", nil, nil, "voice", mute = true }, { "hace una breve reverencia a {target}", nil, "mounted", "body" },
    { "roza la mano de {target} con un gesto agradecido", nil, "mounted", "hand contact" },
},
manners = {
    { "sin explicar nada", nil, nil, "face" }, { "con la mirada baja", nil, nil, "eyes" }, { "tomándose su tiempo", nil, nil, "body" }, 
},
speech = {
    { "No lo olvidaré. Nunca olvido." }, { "Algún día sabrás cuánto ha valido." }, { "Gracias. Queda anotado." }, { "Te debo algo, y yo pago." },
    { "Pocos habrían hecho lo mismo." }, { "Gracias. Que quede entre nosotros." }, { "Los favores vuelven. Ya verás." }, { "No esperaba esto de nadie." },
    { "Gracias. Tus motivos son cosa tuya." }, { "La balanza se inclina a tu favor." }, { "Cuando lo necesites, lo sabré." }, { "Una deuda más, y de las buenas." },
    { "Has hecho más de lo que crees." }, { "Gracias. No pregunto cómo lo haces." }, { "Gracias. Esta taberna guarda bien sus secretos.", "innkeeper inn", nil, nil, w = 4 },
    { "Gracias. Tu hierro no miente.", "smith", nil, nil, w = 4 }, { "Gracias. Y tú no me has visto.", "npc" }, { "Gracias. Sabes dónde hallar lo raro.", "merchant", nil, nil, w = 4 },
    { "Gracias por vigilar lo que otros no ven.", "guard", nil, nil, w = 4 }, { "Gracias por compartir lo que pocos saben.", "trainer", nil, nil, w = 4 },
} },
farewell = {
acts = {
    { "se pierde entre las sombras tras mirar a {target}", "night", "mounted inn", "body gone eyes", mute = true, w = 2 }, { "se despide de {target} con un leve gesto", nil, nil, "hand" },
    { "se echa la capucha y se aleja de {target}", "hood", "mounted selftauren", "head gone", mute = true }, { "inclina la cabeza ante {target} a modo de adiós", nil, nil, "head" },
    { "da un paso atrás y se despide de {target}", nil, "mounted", "body" }, { "se aleja de {target} tras una última mirada", nil, nil, "eyes gone", mute = true },
    { "se despide de {target} desde la silla", "mounted", nil, "body", w = 3 }, { "apura su copa y se despide de {target}", "inn", "mounted npc", "hand mug", w = 2 },
},
manners = {
    { "sin volver la vista", nil, nil, "eyes", mute = true, after = "gone" }, { "con aire enigmático", nil, nil, "face" }, { "tan en silencio como llegó", nil, nil, "voice", mute = true },
    { "ajustándose los guantes", "gloves", nil, "hand" },
},
speech = {
    { "Nos veremos antes de lo que crees." }, { "Cuidado con lo que persigues." }, { "No me busques. Ya te encontraré." }, { "Hasta que nuestros hilos vuelvan a cruzarse." },
    { "No estuve aquí." }, { "Guarda bien lo que sabes." }, { "El camino me reclama." }, { "Mira atrás de vez en cuando.", "outdoors", "npc" },
    { "La noche tiene oídos. Adiós.", "night" }, { "Algo me espera. Adiós." }, { "Que tus sueños sean tranquilos. Si puedes.", nil, "undead morning day" }, { "Volveré cuando haga falta." },
    { "Lo dicho, dicho está." }, { "Que las sombras te ignoren." }, { "Desconfía de los atajos.", "outdoors", "npc" }, { "Adiós. O algo parecido." },
    { "No te quedes mucho por aquí.", "grim", "npc", nil, w = 3 }, { "Vigila lo que se te confía.", "counter" }, { "Que tu guardia sea aburrida.", "guard", nil, nil, w = 3 },
} },
} }

---------------------------------------------------------------- Jovial: greetings, introductions, townsfolk

P.jovial = {
acts = {
    { "saluda alegremente a {target} con la mano", nil, nil, "hand" },
    { "dedica a {target} una sonrisa de oreja a oreja", nil, nil, "face" },
    { "guiña un ojo a {target}", nil, nil, "eyes" },
    { "hace a {target} una reverencia exageradísima", nil, "mounted", "body" },
    { "agita los dos brazos para llamar a {target}", nil, nil, "hand", weak = true },
    { "se quita un sombrero imaginario ante {target}", nil, nil, "hand head" },
    { "se acerca a {target} dando saltitos", nil, "mounted selftauren selfundead npc selforc", "body", weak = true },
    { "asoma la cabeza junto a {target}", nil, "mounted outofreach", "head body", weak = true },
    { "tararea un saludo para {target}", nil, nil, "voice", mute = true },
    { "da un toquecito en el hombro a {target}", nil, "mounted outofreach npc", "hand contact", weak = true },
    { "choca la mano con {target}", "known", "mounted outofreach npc", "hand contact" },
    { "se planta ante {target} con los brazos en jarras", nil, "mounted", "body hand", weak = true },
    { "saluda a {target} como si fueran viejos conocidos", nil, "companion", "voice" },
    { "alza su jarra hacia {target}", "inn", nil, "hand mug", w = 2 },
    { "palmea el banco para invitar a {target}", "inn", "npc mounted", "hand", w = 2 },
    { "hace caracolear su montura ante {target}", "mounted", nil, "body", weak = true, w = 3 },
    { "saluda con grandes aspavientos a {target} desde la silla", "mounted", nil, "hand", w = 2 },
    { "se asoma por encima del mostrador para saludar a {target}", "counter", "mounted selfshort", "body", w = 2 },
    { "tiende la mano a {target} con mucho entusiasmo", "present", "mounted", "hand contact" },
    { "se señala el pecho ante {target}", "present", nil, "hand", weak = true },
},
manners = {
    { "de muy buen humor", nil, nil, "face" }, { "sin dejar de sonreír", nil, nil, "face" }, { "con los ojos chispeantes", nil, "selfundead", "eyes" },
    { "casi tropezando", nil, "mounted", "body" }, { "silbando entre dientes", nil, nil, "voice", mute = true },
    { "conteniendo la risa", nil, nil, "voice face" }, { "como si fuera día de fiesta", nil, nil, "face" },
    { "tiritando con mucho teatro", "cold", "selfundead", "cold body", w = 2 }, { "abanicándose con la mano", "hot", "selfundead", "hot hand", w = 2 },
    { "desperezándose a gusto", "morning", "mounted selfundead", "body", w = 2 }, { "con ojos de sueño", "night", "selfundead", "eyes", w = 2 },
    { "con la boca medio llena", "inn", "selfundead", "mug", w = 2, mute = true }, { "rebotando en la silla", "mounted", nil, "body", w = 2 },
    { "de puntillas para parecer más alto", "selfshort selfman tall", "mounted", "body", w = 2 }, { "de puntillas para parecer más alta", "selfshort selfwoman tall", "mounted", "body", w = 2 },
    { "y suelta con una carcajada", nil, nil, "voice", voiced = true }, { "y anuncia a los cuatro vientos", nil, "night", "voice", voiced = true },
    { "y canturrea", nil, nil, "voice", voiced = true },
},
speech = {
    { "¡{salutation}!", nil, "present" }, { "{salutation}. ¡Qué buena cara traes!" }, { "¡Hola, hola!" }, { "¡Vaya, gente nueva!", "stranger" },
    { "No muerdo. Bueno, casi nunca.", "stranger" }, { "Tienes pinta de saber reír. ¿Acierto?", "stranger" }, { "¿Te has perdido? Yo me pierdo de maravilla.", "stranger outdoors" },
    { "¡Pero si eres tú!", "known" }, { "¡Qué pequeño es el mundo!", "known", "selfshort" }, { "Justo pensaba en ti. O en comida.", "known" }, { "¿Qué tal te va la vida?", "known" },
    { "¡Que alguien avise a los bardos!", "companion" }, { "Ya echaba en falta tu cara.", "companion" },
    { "¡Arriba, que ya ha cantado el gallo!", "morning" }, { "Trasnochando, ¿eh? Yo también.", "night" }, { "¡Hora de cenar, digo yo!", "evening" },
    { "Se me están congelando hasta las ideas.", "cold", "selfundead", "cold", w = 2 }, { "Me derrito. Si acabo [hecho|hecha] un charco, recógeme.", "hot", "selfundead", "hot", w = 2 },
    { "Qué sitio tan alegre. Casi me dan ganas de quedarme.", "grim", nil, nil, w = 3 }, { "¡Qué bien sienta el aire libre!", "outdoors day", "grim cold hot" },
    { "¡Aquí dentro huele a gloria!", "inn" }, { "¡Cuánto gentío! Me encanta.", "city", "night counter" }, { "Ven, que aún queda sitio y algo de guiso.", "inn", "npc", "mug", w = 2 },
    { "¡{Un enano|Una enana}! Ahora sí que hay fiesta.", "dwarf", "selfdwarf npc", nil, w = 2 }, { "¡{Primo|Prima}! ¡Cuánto bueno por aquí!", "dwarf selfdwarf", nil, nil, w = 2 },
    { "¿Eso que humea es tu último invento?", "gnome", "selfgnome npc", nil, w = 2 }, { "¡Cuéntame algo, que mil años dan para mucho!", "elf", "selfelf npc", nil, w = 2 },
    { "Los tuyos siempre tienen buenas canciones.", "human", "selfhuman npc" }, { "¡Vaya brazos! Contigo no me peleo.", "orc", "npc", nil, w = 2 },
    { "¡Qué colmillos tan bien peinados!", "troll", "selftroll npc", nil, w = 2 }, { "A tu lado siempre hay sombra.", "tauren", "selftauren npc", nil, w = 2 },
    { "Se te ve muy {vivo|viva}. Más o menos.", "undead", "selfundead npc", nil, w = 2 }, { "¿Allá arriba también se come bien?", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "Nada de ovejas sin avisar, ¿eh?", "mage", nil, nil, w = 3 }, { "Vigilo mi bolsa, pero con cariño.", "rogue", nil, nil, w = 2 }, { "¿Tu demonio también saluda?", "warlock", nil, nil, w = 2 },
    { "¿Se le puede rascar la barriga a tu fiera?", "hunter", nil, nil, w = 2 }, { "Con tanta chapa brillas como el sol.", "armored", "npc" }, { "Si me caigo, ¿me recoges tú?", "healer", nil, nil, w = 2 },
    { "¡Ánimo, que todos hemos empezado así!", "younger", "npc", nil, w = 2 }, 
    { "¡De los nuestros! Esto hay que celebrarlo.", "guild", nil, nil, w = 2 },
    { "¡Lo mejor de la casa! O lo más barato.", "innkeeper", nil, "mug", w = 4 }, { "¿Tienes una cama que no muerda?", "innkeeper evening", nil, nil, w = 3 },
    { "¡Cómo cantas con ese martillo!", "smith", nil, nil, w = 4 }, { "Enséñame lo más bonito y lo menos caro.", "merchant", nil, nil, w = 4 },
    { "¿Algún peligro? ¿Alguno pequeñito?", "guard", nil, nil, w = 4 }, { "¿Puedo acariciar a las bestias?", "stables", nil, nil, w = 4 }, { "Vengo a aprender. Con paciencia, por favor.", "trainer", nil, nil, w = 4 },
    { "¿Pican, o solo disimulas?", "fisher", nil, nil, w = 4 }, { "¿Ha tenido crías mi oro?", "banker", nil, nil, w = 4 },
    { "¡Traigo mi mejor cara!", "npc" }, { "¿Qué hay de bueno?", "npc" }, { "¡Aquí me tienes otra vez!", "npc liked" }, { "Vengo a alegrarte la jornada.", "npc" },
    { "¿Tienes un ratito para una cara simpática?", "npc" }, { "Si hay chismes, soy todo oídos.", "npc" }, { "¡Qué ordenado lo tienes todo!", "counter" },
    { "Prometo no romper nada.", "npc" }, { "¿Cómo marcha el día?", "npc day" },
    { "¡Soy {me}! No hay otro igual.", "present selfman" }, { "¡Soy {me}! No hay otra igual.", "present selfwoman" }, { "{me}, para servirte y para reírnos.", "present" },
    { "Me llamo {me}. No se admiten reclamaciones.", "present" }, { "{me}. Si lo olvidas, te lo canto.", "present" }, { "Apunta: {me}. Con cariño, si puede ser.", "present" },
    { "Soy {me}, y vengo con buenas intenciones.", "present" }, { "{me}. ¡Ya tienes una amistad nueva!", "present" }, { "{me}. La primera ronda la jugamos a los dados.", "present inn", nil, "mug" },
},
gestures = {
friend = {
acts = {
    { "se lanza a abrazar a {target}", nil, "mounted outofreach", "hand contact" }, { "corre hacia {target} con los brazos abiertos", nil, "mounted", "body hand" },
    { "levanta en volandas a {target}", nil, "mounted tall selfshort selfgnome", "hand body contact" }, { "da brincos de alegría al ver a {target}", nil, "mounted selftauren selforc", "body" },
    { "suelta un grito de júbilo al ver a {target}", nil, "selfundead selftauren", "voice", weak = true }, { "se frota los ojos sin dar crédito al ver a {target}", nil, nil, "eyes", weak = true },
    { "arrastra a {target} hasta la mesa más cercana", "inn", "mounted", "hand contact", w = 2 }, { "trota en su montura hasta {target}", "mounted", nil, "body", w = 2 },
},
manners = {
    { "a punto de soltar la lagrimita", nil, "selfundead selforc selftauren", "eyes" }, { "con una sonrisa enorme", nil, nil, "face" }, { "armando un alboroto", nil, nil, "voice" },
    { "casi sin aliento", nil, "selfundead", "body" }, { "sin querer soltarse", nil, nil, "hand", after = "contact" },
},
speech = {
    { "¡Has vuelto!" }, { "¡Mira quién asoma!" }, { "¡Qué alegría más grande!" }, { "¡Creí que ya no querías saber nada de mí!" }, { "Cuéntamelo todo, con pelos y señales." },
    { "¡Te he guardado las mejores bromas!" }, { "Esto pide fiesta." }, { "¡Casi te he echado de menos! Bueno, sin casi." }, { "¡Estás de una pieza!", nil, "undead" },
    { "¿Me has traído algo? Es broma. ¿O no?" }, { "¡Dichosos los ojos!" }, { "Ya tengo con quién reírme." }, 
    { "No te escapas sin contarme tus aventuras." }, { "¡Cuánto tiempo!" }, { "¡Invito yo! Bueno, invitamos a medias.", "inn", nil, "mug", w = 2 },
    { "¡Sigues como te recordaba! Qué alivio.", "short", "selfshort", nil, w = 2 }, { "¿Y tu fiera? ¿Aún me quiere morder?", "hunter", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "hace chocar su jarra con la de {target}", nil, "mounted", "hand mug" }, { "alza la jarra hasta las nubes por {target}", nil, nil, "hand mug" },
    { "planta una jarra rebosante delante de {target}", "inn", "mounted", "hand mug" }, { "brinda a lo grande con {target}", nil, "mounted", "hand mug" },
    { "vacía su jarra de un trago a la salud de {target}", nil, nil, "hand mug voice drunk", mute = true }, { "pasa su cantimplora a {target}", nil, "inn", "hand mug" },
    { "levanta su copa en dirección a {target}", nil, nil, "hand mug" },
},
manners = {
    { "con un bigote de espuma", nil, nil, "face", after = "drunk" }, { "salpicando por todas partes", nil, nil, "body" }, { "entre risas", nil, nil, "voice" },
    { "subiéndose a la banqueta", "inn", "mounted selftauren", "body" }, { "con gran pompa", nil, nil, "face" },
},
speech = {
    { "¡Salud!" }, { "¡Por nosotros!" }, { "¡Que no decaiga!" }, { "¡Por las barrigas llenas!", nil, "selfundead" }, { "¡Por quien inventó la cerveza!" },
    { "¡De un trago, que se calienta!" }, { "Por los amigos, y por los que aún no lo son." }, { "¡Que nunca falte la risa!" }, { "Por mi salud, que de la tuya ya te ocupas tú." },
    { "¡Arriba, abajo, al centro y adentro!" }, { "Por los tropiezos, que dan buenas historias." }, { "La primera quita la sed. La segunda, ya veremos." },
    { "¡Por las canciones mal cantadas!" }, { "Por el camino, y por las posadas que hay en él." }, { "¡Que rebose!" },
    { "Para entrar en calor.", "cold", nil, "cold", w = 2 }, { "Fresquita, como debe ser.", "hot", nil, "hot", w = 2 },
    { "¡Por la hermandad!", "guild", nil, nil, w = 2 }, { "La penúltima, que la última trae mala suerte.", "night" },
} },
battle = {
acts = {
    { "da ánimos a {target} con el puño en alto", nil, nil, "hand" }, { "dedica a {target} una sonrisa de oreja a oreja antes de empezar", nil, nil, "face" }, { "choca los nudillos con {target}", nil, "mounted outofreach", "hand contact" },
    { "hace aspavientos de guerrero feroz ante {target}", nil, nil, "face body", weak = true }, { "guiña el ojo a {target} mientras prepara el arma", "weapon", nil, "eyes hand", weak = true },
    { "se pone a dar saltitos junto a {target}", nil, "mounted selftauren selforc", "body", weak = true }, { "desenvaina con un floreo junto a {target}", "weapon", nil, "hand" },
    { "da una palmada de aliento en la espalda a {target}", nil, "mounted outofreach seasoned", "hand contact" },
},
manners = {
    { "con entusiasmo desbordante", nil, nil, "face" }, { "calentando las muñecas", nil, nil, "hand" }, { "haciendo estiramientos ridículos", nil, "mounted", "body" },
    { "tarareando una marcha", nil, nil, "voice", mute = true },
},
speech = {
    { "¡Vamos allá!" }, { "¡El último paga la ronda!" }, { "¡Que tiemblen!" }, { "Yo grito y tú pegas. O al revés." }, { "Tengo un plan buenísimo: ganar." },
    { "Si salgo corriendo, es para tomar impulso." }, { "¡A repartir golpes!" }, { "Ánimo, que luego hay comida." }, { "Que nadie se quede con toda la diversión.", "guild" },
    { "¡Qué emoción! Me tiembla todo.", nil, "selfundead" }, { "Hoy nos ganamos una canción.", nil, "night" }, { "Cuidado con mi peinado." }, { "A ver quién derriba más." },
    { "¡Con alegría!" }, { "Si me desmayo, di que fue con elegancia." },
    { "Tú cúrame y yo te cuento chistes.", "healer", nil, nil, w = 2 }, { "Tu mascota va primero, que tiene más dientes.", "hunter", nil, nil, w = 2 },
    { "¡Fuego a discreción! Del tuyo, claro.", "mage", nil, nil, w = 2 }, { "Ponte detrás de mí, que tapo mucho.", "short younger", "selfshort", nil, w = 2 },
} },
victory = {
acts = {
    { "da unos pasos de baile delante de {target}", nil, "mounted selftauren selforc", "body" }, { "choca las dos manos con {target}", nil, "mounted outofreach", "hand contact" },
    { "levanta los brazos en señal de triunfo ante {target}", nil, nil, "hand" }, { "hace una pose heroica para {target}", nil, nil, "body face", weak = true },
    { "aplaude con ganas a {target}", nil, nil, "hand" }, { "se deja caer con mucho drama junto a {target}", nil, "mounted selftauren selforc", "body", weak = true },
},
manners = {
    { "con la cara radiante", nil, "selfundead", "face" }, { "resoplando entre risas", nil, "selfundead", "voice" }, { "sacudiéndose el polvo con mucha gracia", nil, nil, "hand" },
    { "como si nada", nil, nil, "face" },
},
speech = {
    { "¡Nos ha salido redondo!" }, { "¿Has visto qué estilo?" }, { "¡Esto merece una canción!" }, { "Y ni me he despeinado. Casi." }, { "¡Qué gozada!" },
    { "Ahora toca picar algo." }, { "¡Somos imparables! Bueno, casi." }, { "Cuando lo cuente, serán el doble." }, { "¿Queda todo en su sitio? Cuenta los dedos." },
    { "¡Ha sido precioso! Qué emoción." }, { "Yo invito. La próxima." }, { "¡Así se hace!" }, { "¡Qué gran equipo!" }, { "Las rodillas me piden un banco.", nil, "selfundead" },
    { "¡{Mi héroe|Mi heroína}!" }, { "¡Qué manos! Ni he notado los golpes.", "healer", nil, nil, w = 2 }, { "¡Vaya mamporros!", "warrior", nil, nil, w = 2 },
    { "Un hueso para tu fiera, que se ha lucido.", "hunter", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "hace a {target} una reverencia de teatro", nil, "mounted", "body" },
    { "da las gracias a {target} con un aplauso", nil, nil, "hand" }, { "agradece el favor a {target} con una sonrisa radiante", nil, nil, "face" },
    { "no para de sacudirle la mano a {target}", nil, "mounted", "hand contact", weak = true }, { "da las gracias a {target} canturreando", nil, nil, "voice", mute = true },
    { "se lleva ambas manos al corazón mirando a {target}", nil, nil, "hand eyes", weak = true },
},
manners = {
    { "con una alegría contagiosa", nil, nil, "face" }, { "haciendo mucho teatro", nil, nil, "body" }, { "con voz de pregonero", nil, nil, "voice" },
    { "sin caber en sí de gozo", nil, nil, "face" },
},
speech = {
    { "¡Mil gracias!" }, { "¡Eres un sol!", nil, "selforc selftauren" }, { "¡Me has alegrado el día!", nil, "night" }, { "Te debo una, o una y media." }, { "Gracias. Prometo hablar bien de ti." },
    { "¡Qué detallazo!" }, { "Gracias. Te nombraría héroe, pero no me dejan.", "man" }, { "Gracias. Te nombraría heroína, pero no me dejan.", "woman" },
    { "¡Así da gusto!" }, { "Gracias de parte mía y de mi estómago.", "inn", "selfundead" }, { "Si necesitas a alguien que anime, ya sabes." }, { "Gracias. Lloraría, pero me queda mal." },
    { "¡Todavía queda buena gente!" }, { "Gracias. Esto merece una canción." }, { "Gracias. Algún día te haré un pastel.", nil, "selforc selftauren" }, { "¡Gracias, de corazón y con propina de abrazo!", nil, "selforc selftauren" },
    { "¡Gracias! Tu casa es la mejor.", "innkeeper", nil, nil, w = 4 }, { "¡Gracias! Ha quedado como nuevo.", "smith", nil, nil, w = 4 }, { "¡Gracias! Mi bolsa llora, yo no.", "merchant", nil, nil, w = 4 },
    { "¡Gracias por la vigilancia! Sin bostezos.", "guard", nil, nil, w = 4 }, { "¡Gracias! Dales un mimo de mi parte.", "stables", "selforc selftauren", w = 4 }, { "¡Gracias! Casi me entero de todo.", "trainer", nil, nil, w = 4 },
    { "¡Gracias! Cuida de mis ahorrillos.", "banker", nil, nil, w = 4 }, { "¡Gracias! Que pique uno enorme.", "fisher", nil, nil, w = 4 },
} },
farewell = {
acts = {
    { "se despide de {target} agitando mucho el brazo", nil, nil, "hand" }, { "se aleja de {target} dando brincos", nil, "mounted selftauren selfundead selforc", "body gone", mute = true },
    { "se despide de {target} con una última payasada", nil, nil, "body" },
    { "guiña un ojo a {target} antes de irse", nil, nil, "eyes" }, { "camina de espaldas diciendo adiós a {target}", nil, "mounted", "body hand gone voice", mute = true },
    { "despide desde la silla a {target} con grandes aspavientos", "mounted", nil, "hand", w = 3 }, { "apura su jarra y se despide de {target}", "inn", "mounted", "hand mug", w = 2 },
},
manners = {
    { "con una pirueta", nil, "mounted selftauren selforc", "body", after = "gone" }, { "silbando", nil, nil, "voice", mute = true }, { "a regañadientes", nil, nil, "face hand" },
    { "con la mejor de sus sonrisas", nil, nil, "face" },
},
speech = {
    { "¡Hasta la vista!" }, { "¡No me eches mucho de menos!" }, { "¡Adiós, que me llama la cena!", "evening" }, { "¡Hasta pronto, y trae algo de picar!" },
    { "Me voy antes de que me pongan a trabajar." }, { "¡Cuídate, que me haces falta!" }, { "¡Buen viaje, y calcetines secos!", nil, "tauren troll npc" }, { "No llores, que volveré." },
    { "¡Chao, criatura!", nil, "selforc selftauren" }, { "Si no vuelvo, quédate con mis canciones." }, { "¡A dormir, que mañana más!", "night", "selfundead" }, { "¡Abrígate, que no quiero verte {hecho|hecha} un carámbano!", "cold", nil, "cold", w = 2 },
    { "Que no te coma nada de por aquí.", "grim", "npc", nil, w = 3 }, { "¡Ojo con las piedras sueltas!", "outdoors", "npc" },
    { "¡Guárdame la receta!", "innkeeper", nil, nil, w = 4 }, { "¡Dale fuerte al yunque!", "smith", nil, nil, w = 4 }, { "Volveré cuando mi bolsa se reponga.", "merchant", nil, nil, w = 4 },
    { "¡No te duermas!", "guard", nil, nil, w = 4 }, { "¡Hasta la próxima lección!", "trainer", nil, nil, w = 4 }, { "¡Besitos a las bestias!", "stables", "selforc selftauren", w = 3 },
    { "¡Que se te dé bien el día!", "npc day" }, { "¡Adiós, y gracias por las risas!", nil, "npc" },
} },
} }

---------------------------------------------------------------- The peoples' voices (shared by the four tones)

V.Dwarf = {
manners = {
    { "y dice con voz de trueno", nil, "mysterious selfwoman", "voice", voiced = true },
    { "y rezonga entre las barbas", "beard", "jovial", "voice", voiced = true, quiet = true }, { "y dice con acento de la montaña", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "¡Vaya, qué buena cara se ve por aquí!" }, { "Bien se está en buena compañía." },
        { "¡Por mis barbas, visita!", "beard", "npc mysterious" }, { "Un saludo desde la montaña." }, { "Que la piedra siempre te sostenga." },
        { "¡Ja! Alguien con los pies bien puestos en el suelo.", nil, "npc noble tauren troll" }, { "¡Por las barbas de mi padre, qué día!", "day", "mysterious" },
        { "Roca buena, fuego bueno y compañía. ¿Qué más hace falta?", nil, "mysterious" }, { "Echo de menos los túneles. Las corrientes de aire, no.", "outdoors" },
        { "Una cerveza enana. O, en su defecto, una cerveza.", "innkeeper" }, { "Ese hierro está bien batido.", "smith" },
    },
    present = {
        { "{me}, de Khaz Modan. Y a mucha honra." }, { "{me}, de las gentes de la montaña." }, { "{me}. Cabeza dura y palabra firme." },
        { "{me}. Un nombre tallado en piedra." }, { "{me}. Los míos excavaron media Forjaz." }, { "Soy {me}, de Forjaz. El resto pide una jarra.", nil, "mysterious" },
    },
    friend = {
        { "¡Ya era hora! Cuánto tiempo sin verte." }, { "Cuéntame, que soy todo oídos." },
        { "¡Por mis barbas, al fin!", "beard" }, { "En la montaña se te echaba de menos." }, { "Tenía un barril guardado para este día." },
        { "La amistad es como el buen hierro. Aguanta." }, { "El fuego sigue vivo, y hay sitio a su lado.", "inn" }, { "Una buena amistad vale más que el mitril." },
        { "¡Por el martillo de mi padre, qué alegría!", nil, "mysterious" },
    },
    toast = {
        { "¡Por Khaz Modan!" }, { "¡Por las barbas de nuestros padres!" }, { "¡Que el barril no tenga fondo!" }, { "Un trago sin apurar ofende a los ancestros." },
        { "¡Por el fuego, el hierro y la cerveza!" }, { "Por la piedra, que nos lo dio todo." }, { "El primer trago, por la montaña." },
    },
    battle = {
        { "¡A ellos!" }, { "Hombro con hombro y sin flojear." },
        { "¡Por Khaz Modan!" }, { "La piedra no retrocede. Yo tampoco." }, { "¡Por el martillo de mi padre, adelante!" }, { "Un enano no se dobla: golpea." },
        { "Contra esta roca se van a partir los dientes." }, { "Cerremos filas. La montaña no se desmorona.", "guild" }, { "Mientras quede un enano en pie, la línea aguanta." },
    },
    victory = {
        { "Buen trabajo, sí señor." },
        { "¡Khaz Modan sigue en pie!" }, { "Eso ha sido trabajo de enanos, y del bueno." }, { "¡Por mis barbas, qué paliza!", "beard", "noble mysterious" },
        { "Esto bien vale un barril." }, { "Sus cabezas no eran tan duras como la mía." }, { "Forjaz puede estar orgullosa." }, { "La roca sigue aquí. Ellos, no." },
    },
    thanks = {
        { "De corazón, gracias." },
        { "Palabra de [enano|enana] que te lo pago." }, { "Un enano no olvida una deuda. Gracias." }, { "Gracias. Esto queda grabado en piedra." },
        { "¡Por mis barbas, gracias!", "beard", "mysterious" }, { "Gracias. La montaña tiene buena memoria, y yo también." }, { "Gracias. Ese gesto vale su peso en mitril." },
    },
    farewell = {
        { "Cuídate, y hasta la próxima." },
        { "Que tu camino sea firme como la piedra.", nil, "npc" }, { "En Forjaz siempre hay fuego y una jarra esperando." }, { "¡Hierro caliente y cerveza fría!" },
        { "La montaña me llama." }, { "Que los ancestros velen por tu camino.", nil, "npc" }, { "Los túneles son largos, pero todos acaban en una taberna.", nil, "mysterious" },
        { "Que no te fallen los pies." },
    },
} }

V.Gnome = {
manners = {
    { "y parlotea", nil, "mysterious noble", "voice", voiced = true }, { "y suelta a toda prisa", nil, "noble", "voice", voiced = true }, { "y dice con voz aguda", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "¡Saludos! Todo funciona correctamente." }, { "Vaya, una feliz coincidencia." }, { "Según mis cálculos, toca saludar." },
        { "No hagas caso del humo, suele ser inofensivo.", nil, "noble mysterious" }, { "¡Ah! Justo la variable que me faltaba." },
        { "Ya tengo una teoría sobre ti.", nil, "noble" }, { "¿Tienes un momento, y tal vez una tuerca de sobra?" },
    },
    present = {
        { "{me}, de profesión inventar y sobrevivir a lo inventado." }, { "¡Soy {me}! Talla pequeña, ideas enormes." }, { "{me}, de Gnomeregan." },
        { "{me}. Se escribe como suena, casi siempre." }, { "El nombre es {me}. Archívalo en sitio seguro." },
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
        { "¡Chao, chao!", nil, "mysterious noble rough" }, { "Adiós, y que te cuadren las cuentas." }, { "Parto a toda velocidad gnómica." },
    },
} }

V.NightElf = {
manners = {
    { "y dice con voz melodiosa", nil, "rough", "voice", voiced = true }, { "y recita como un antiguo poema", nil, "rough jovial", "voice", voiced = true },
    { "y dice con suavidad", nil, nil, "voice", voiced = true, quiet = true },
},
speech = {
    greet = {
        { "Ishnu-alah." }, { "Elune-adore." }, { "Ishnu-dal-dieb." }, { "Elune-adore. Cómo brillan las estrellas esta noche.", "night outdoors", "grim rain snow", nil, w = 2 },
        { "El bosque acoge a quien pisa con cuidado.", "woods" }, { "Elune te bendiga." }, { "Que la paz habite este lugar." },
        { "He visto caer robles más jóvenes que yo.", nil, "noble npc" }, { "Ishnu-alah. Bajo las ramas nada corre prisa.", "woods" },
        { either("Zumo", "Jugo") .. " de bayas lunares, si la casa tiene.", "innkeeper" },
    },
    present = {
        { "Ishnu-alah. Soy {me}." }, { "{me}, [hijo|hija] de las estrellas." }, { "{me}. Un nombre más antiguo que muchos reinos." },
        { "{me}. Mi pueblo camina bajo la luna." }, { "Elune-adore. Me llaman {me}." }, { "{me}, de Teldrassil." },
    },
    friend = {
        { "Alabada sea Elune." }, { "Entre nosotros, los años no cuentan." }, { "La luna anunció tu regreso." }, { "Ishnu-alah. El bosque estaba demasiado callado.", "woods" },
        { "Una estación sin amigos dura mil años." }, { "¡Por las estrellas, qué dicha!", nil, "mysterious rough" },
    },
    toast = {
        { "Por Elune." }, { "Por Teldrassil y todas sus ramas." }, { "Por los largos años, y quienes los comparten." }, { "Que las estrellas velen este brindis.", "night" },
        { "Por las tierras salvajes." }, { "Por quienes duermen en el Sueño Esmeralda." },
    },
    battle = {
        { "Que Elune guíe nuestras flechas." }, { "¡Por Teldrassil!" }, { "La naturaleza no les perdonará." }, { "Silencio, como al caer la noche." },
        { "Que Elune alumbre el camino." }, { "Cosas peores hemos resistido." },
    },
    victory = {
        { "Elune lo ha visto." }, { "El equilibrio se restablece." }, { "La noche guarda a los suyos.", "night" }, { "Que el bosque reclame todo esto.", "woods" },
        { "Un relato más para los largos años." }, { "Las estrellas son testigos.", "night" },
    },
    thanks = {
        { "Elune te bendiga. Gracias." }, { "Gracias. Lo recordaré durante siglos." }, { "El bosque recuerda la bondad, y yo también. Gracias." },
        { "Mi gratitud, bajo la luna y las estrellas.", "night" }, { "Gracias. La luna brilla sobre actos así.", "night" }, { "Tienes mi gratitud, y no se marchitará." },
    },
    farewell = {
        { "Que Elune esté contigo." }, { "Que las estrellas te guíen.", nil, "npc" }, { "Que tus pasos sean ligeros. Adiós.", nil, "npc" }, { "Ve con la gracia de Elune.", nil, "npc" },
        { "Hasta que la luna nos reúna." }, { "Los árboles velarán tu camino.", "woods", "npc" },
    },
} }

V.Human = {
manners = {
    { "y dice con voz clara", nil, "mysterious", "voice", voiced = true }, { "y dice con llaneza de labriego", "rough", nil, "voice", voiced = true },
    { "y dice con calidez", nil, "mysterious", "voice", voiced = true },
},
speech = {
    greet = {
        { "La Luz te bendiga." }, { "Bien hallado.", "man" }, { "Bien hallada.", "woman" }, { "Espero que no hayas topado con bandidos.", "outdoors", "npc noble" },
        { "Sin meterte en líos, espero.", nil, "noble" }, { "Hoy la Luz nos regala un buen día.", "day outdoors", "cold hot grim mysterious" },
        { "A Ventormenta le hacen falta más caras como la tuya.", "stranger", "mysterious" }, { "¿Qué nuevas traes?" },
    },
    present = {
        { "{me}, de Ventormenta." }, { "Soy {me}. La Luz te guarde." }, { "{me}, fiel a la Alianza." },
        { "Me llamo {me}. Nací en estos reinos." }, { "{me}, a tu servicio y al de la Luz." },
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
        { "Que la Luz te acompañe." }, { "Buen viaje, y que la Luz te guarde.", nil, "npc" }, { "Adiós, y cuidado en los caminos.", nil, "npc" }, { "Hasta más ver." }, { "No te metas en líos. Adiós.", nil, "npc" }, { "Camina en la Luz.", nil, "npc" },
    },
} }

V.Orc = {
manners = {
    { "y gruñe con voz áspera", nil, "noble jovial", "voice", voiced = true }, { "y dice con sequedad", nil, "noble jovial", "voice", voiced = true, quiet = true }, { "y brama con voz ronca", nil, "mysterious", "voice", voiced = true },
    { "y dice con voz grave", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Throm'ka." }, { "¡Lok'tar!" }, { "Fuerza y honor." }, { "Que tus ancestros te honren." },
        { "Tu arma parece sedienta.", "warrior" }, { "¡Sangre y trueno!", nil, "noble mysterious" }, { "Te saludo." },
    },
    present = {
        { "Soy {me}." }, { "{me}, de la Horda." }, { "{me}. Recuérdalo." }, { "Throm'ka. Soy {me}." }, { "Soy {me}, y cumplo mi palabra." },
    },
    friend = {
        { "¡Lok'tar! Cuánto tiempo." }, { "Aún respiras. Bien.", nil, "undead" }, { "Vives. Los ancestros son generosos.", nil, "undead" }, { "Te guardé el mejor trozo." },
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
        { "Fuerza y honor. Adiós." }, { "Ve con honor.", nil, "npc" }, { "Lok'tar. Hasta el próximo combate." }, { "Que los espíritus guarden tu senda.", nil, "npc" }, { "Que mueras bien. Pero hoy no.", nil, "night" }, { "Ve y no flaquees.", nil, "npc" },
    },
} }

V.Troll = { accent = "troll",
manners = {
    { "y arrastra las palabras", nil, "noble", "voice", voiced = true }, { "y ríe por lo bajo antes de decir", nil, "noble", "voice", voiced = true, quiet = true }, { "y dice con voz cantarina", nil, "selfwoman", "voice", voiced = true },
    { "y dice con acento de las islas", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Eh, colega.", "rough" }, { "¿Qué pasa, colega?", "jovial" }, { "Que los espíritus te sean propicios." }, { "Soy todo oídos, colega.", "npc", "noble" },
        { "Los loas están mirando, ¿sabes?" }, { "Vaya, una cara amiga.", "known" }, { "Los espíritus me dijeron que vendrías.", "mysterious", "npc" },
        { "Siéntate, que el fuego calienta.", "inn", "npc" }, { "Tienes pinta de venir de lejos.", "outdoors", "npc" },
    },
    present = {
        { "Soy {me}." }, { "{me}, de la Lanza Negra." }, { "Me llaman {me}, colega.", nil, "noble" }, { "{me}. Recuérdalo, que los espíritus lo harán." }, { "Por aquí me llaman {me}." },
    },
    friend = {
        { "¡Mira a quién devuelven los loas!" }, { "¡Los espíritus son generosos!" }, { "Demasiado tiempo, colega. Demasiado.", nil, "noble" }, { "Te guardé un sitio junto al fuego.", "inn" },
        { "Los huesos decían que volverías." }, { "Me alegra verte respirar.", nil, "undead" },
    },
    toast = {
        { "¡Por la Lanza Negra!" }, { "¡Por los loas y por nosotros!" }, { "Bebe, colega.", nil, "noble mysterious" }, { "Por las islas que dejamos atrás." }, { "Que a los espíritus no les falte de beber." }, { "Por quienes ya caminan con los loas." },
    },
    battle = {
        { "¡Que los loas vean esto!" }, { "¡Por la Lanza Negra!" }, { "Les espera un vudú muy malo." }, { "Hora de armar lío.", nil, "noble" }, { "Los espíritus hoy tienen hambre.", nil, "night" }, { "Ojo avizor, colega.", nil, "noble" },
    },
    victory = {
        { "¡Eso es vudú del bueno!" }, { "Los loas están contentos." }, { "Así es como se hace." }, { "Demasiado fácil, colega.", nil, "noble" }, { "Los espíritus han luchado a nuestro lado." }, { "Seguimos en pie." },
    },
    thanks = {
        { "Gracias, colega.", nil, "noble" }, { "Los loas lo han visto. Gracias." }, { "Esto no se me olvida. Gracias." }, { "Eres buena gente. Gracias." },
        { "Gracias. Los espíritus te lo pagarán." }, { "Me has hecho un gran favor. Gracias." },
    },
    farewell = {
        { "No te metas en líos, colega.", nil, "noble" }, { "Que los espíritus vayan contigo.", nil, "npc" }, { "Que los loas te guarden las espaldas." }, { "Ya nos veremos." },
        { "Anda con ojo, no vayas a pisar un mal vudú.", nil, "npc" }, { "Ve en paz, y lejos del mal vudú.", nil, "npc" },
    },
} }

V.Tauren = { accent = "calm",
manners = {
    { "y dice despacio", nil, nil, "voice", voiced = true }, { "y dice con voz profunda", nil, nil, "voice", voiced = true }, { "y deja oír un murmullo grave antes de decir", nil, "rough jovial", "voice", voiced = true, quiet = true },
},
speech = {
    greet = {
        { "Que la Madre Tierra vele por ti." }, { "La paz sea contigo." }, { "Que halles el equilibrio." }, { "Los vientos soplan suaves hoy.", "outdoors day", "grim cold" },
        { "Saludos. No hay ninguna prisa." }, { "Los espíritus sonríen ante este encuentro." }, { "Bien hallado, joven.", "younger man" },
        { "Descansa las pezuñas un momento.", "tauren", "npc" }, { "La tierra es buena con quien la escucha.", "outdoors", "grim" },
    },
    present = {
        { "Soy {me}." }, { "{me}. La Madre Tierra me vio nacer." }, { "{me}, del pueblo tauren." }, { "Mi madre me llamó {me}." }, { "{me}. Que este encuentro sea bueno." },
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
        { "Que la Madre Tierra te guíe.", nil, "npc" }, { "Que el viento sople a tu espalda.", nil, "npc" }, { "Ve en paz.", nil, "npc" }, { "Que tus ancestros velen por ti. Adiós." },
        { "Hasta que las llanuras nos reúnan." }, { "Que tus pasos sean ligeros. Adiós.", nil, "npc" },
    },
} }

V.Scourge = { accent = "calm",
manners = {
    { "y dice con voz cascada", nil, nil, "voice", voiced = true }, { "y dice con voz hueca", nil, "jovial", "voice", voiced = true }, { "y dice con sorna", nil, "noble", "voice", voiced = true },
},
speech = {
    greet = {
        { "La Dama Oscura te observa." }, { "Ah. Los vivos.", nil, "undead" }, { "Te veo muy... fresco.", "man", "undead noble" },
        { "Sonreiría, pero se me caen cosas." }, { "No hagas caso del olor. Yo no lo hago." }, { "Qué bien. Compañía." }, { "Otro día más. Qué largos se hacen.", "day" },
        { "La tumba era aburrida. Quizá tú lo seas menos.", nil, "noble" },
    },
    present = {
        { "Soy {me}. Lo fui y lo sigo siendo." }, { "{me}, de los Renegados." }, { "{me}. Es lo que queda de mí." }, { "Me enterraron como {me}. Conservo el nombre." }, { "Soy {me}. No te quedes mirando." },
    },
    friend = {
        { "¿Aún sin morirte? Qué tesón.", nil, "undead" }, { "Creí que ya te tenían los gusanos." }, { "Algo se me remueve dentro. Alegría, creo." },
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
        { "La Dama Oscura te guarde. Adiós." }, { "No te mueras por ahí. Es un fastidio.", nil, "undead npc" }, { "Ve. Los muertos pueden esperar.", nil, "npc" },
        { "Hasta la vista, sobre tierra o debajo." }, { "Adiós. Cuidado con las tumbas." }, { "Aquí estaré. No tengo adónde ir." },
    },
} }

V.Skyborne = {
manners = {
    { "y dice con voz etérea", nil, "rough", "voice", voiced = true, quiet = true }, { "y dice como quien habla al viento", nil, "rough", "voice", voiced = true },
    { "y dice con acento de las alturas", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Qué bien encontrar una cara amable." }, { "Todavía me asombra lo que veo aquí abajo." },
        { "Vientos amables para ti." }, { "El viento me ha traído hasta ti." }, { "Cielos despejados.", "outdoors day" }, { "Vientos favorables." }, { "Qué pesado es el aire aquí abajo." },
        { "Buena brisa para conocer gente.", "outdoors" }, { "Las nubes andan inquietas hoy.", "outdoors day" }, { "Con alas o sin ellas, un saludo." }, { "Buenos vientos te traen." },
    },
    present = {
        { "Me llamo {me}. Aún estoy aprendiendo las costumbres de aquí." }, { "{me}. Vengo de muy lejos." },
        { "Soy {me}, de los cielonatos." }, { "{me}. El viento conoce ese nombre." }, { "Me llaman {me}, de más allá de las nubes." }, { "{me}, de la " .. ZEPHRAS .. "." }, { "Soy {me}. He bajado a ver el mundo." },
    },
    friend = {
        { "Qué ganas tenía de este reencuentro." }, { "Quédate un rato. Tengo mucho que preguntarte." },
        { "El viento ha cambiado para bien." }, { "El viento siempre trae de vuelta a quien se espera." }, { "Hasta sobre las nubes hablábamos de tu regreso." },
        { "El cielo acaba de despejarse.", "outdoors" }, { "Pedí nuevas al viento. Las trajo buenas." }, { "Las nubes se separan y vuelven a juntarse." },
    },
    toast = {
        { "Por la buena compañía." }, { "Por todo lo que aún queda por descubrir." },
        { "Por los vientos que nos llevan." }, { "Por Zephras, allá arriba." }, { "Por la tormenta que pasa y los que quedan." }, { "Por el primer viento de la mañana.", "morning" }, { "Que se lleve el aire nuestras penas." }, { "Por la lluvia vista desde arriba." },
    },
    battle = {
        { "Cuenta conmigo." }, { "Sin vacilar." },
        { "Se levanta el viento." }, { "Que hable por nosotros la tormenta." }, { "Golpea como el rayo." }, { "No han visto el cielo enfadado." }, { "Que el viento esté con nosotros." }, { "¡Por Zephras!", nil, "mysterious" },
    },
    victory = {
        { "Lo hemos logrado." }, { "No esperaba salir tan bien de esta." },
        { "La tormenta ha pasado." }, { "El viento se llevará sus nombres." }, { "Hasta el trueno ha callado." }, { "Al rayo le basta con caer una vez." }, { "Ya se respira mejor." }, { "En Zephras sabrán de esto." },
    },
    thanks = {
        { "Gracias. No lo olvidaré." }, { "Gracias. Aquí abajo también hay buena gente." },
        { "Los vientos hablarán de tu bondad. Gracias." }, { "Gracias. Siento el corazón más ligero." }, { "Gracias. El cielo tiene larga memoria." },
        { "Esto bien merece un viento favorable. Gracias." }, { "Gracias. Que los vientos lo recuerden." }, { "Un corazón así merece alas. Gracias." },
    },
    farewell = {
        { "Me ha alegrado verte. Adiós." }, { "Hasta otra ocasión." },
        { "Que los vientos te guíen. Adiós.", nil, "npc" }, { "El viento me llama a otra parte." }, { "Ya nos reunirá una brisa." }, { "Que ninguna tormenta cierre tu camino.", nil, "npc" }, { "Buen viento y nubes altas.", nil, "npc" }, { "Cambia el viento, y yo con él." },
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
    pieces = P,
    voices = V,
    accents = { rules = { troll = TROLL, calm = CALM },
        tones = { troll = { rough = true, jovial = true }, calm = { noble = true, rough = true, mysterious = true, jovial = true } } },
})

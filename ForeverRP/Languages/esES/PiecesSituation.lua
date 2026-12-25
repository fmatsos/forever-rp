local _, FRP = ...

-- Pieces that suit the moment, Spanish (esES and esMX, neutral wording): the weather, the gear worn, a fight just
-- over, a return from the dead. Same format as Pieces.lua; "tú" in every tone.
-- An act or a manner that names a piece of gear needs its flag: the addon knows what is worn, not what is shown.

local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local add = FRP.addPieces("es")

---------------------------------------------------------------- Rough
add("rough", MEET, "acts", {
    { "se sacude como un perro mojado delante de {target}", "rain", "mounted", "body face", weak = true, w = 3 },
    { "saluda a {target} bajo el chaparrón", "rain", nil, "hand", w = 3 },
    { "se sacude la nieve de los hombros y saluda a {target}", "snow", nil, "hand", w = 3 },
    { "patea la nieve del suelo delante de {target}", "snow", "mounted", "body", weak = true, w = 3 },
    { "escupe un poco de arena antes de saludar a {target}", "sand", nil, "voice hand", w = 3 },
    { "saluda a {target} con los ojos entrecerrados contra la arena", "sand", nil, "eyes hand", w = 3 },
    { "limpia la hoja en el muslo y se vuelve hacia {target}", "sword afterfight", "mounted", "hand body", weak = true, w = 3 },
    { "planta la maza en el suelo y saluda a {target}", "mace", "mounted", "hand" },
    { "se echa el hacha al hombro y mira a {target}", "axe", nil, "hand eyes", weak = true },
    { "se apoya en su bastón y mira a {target}", "staff", "mounted", "hand eyes", weak = true },
    { "golpea su escudo con el puño al ver a {target}", "shield", nil, "hand eyes" },
    { "saluda a {target} dándose un toque en el casco", "helmet", nil, "hand" },
    { "se quita un guante con los dientes y saluda a {target}", "gloves", nil, "hand voice" },
    { "engancha los pulgares en el cinturón y saluda a {target} con la barbilla", "belt", nil, "hand head" },
    { "se golpea la pechera para saludar a {target}", "metal", nil, "hand" },
})
add("rough", LEAVE, "acts", {
    { "se escurre la barba delante de {target}", "rain beard", nil, "hand", weak = true, w = 3 },
    { "suelta un buen resoplido y se vuelve hacia {target}", "afterfight", "selfundead mounted", "body voice", weak = true, w = 2 },
    { "se sacude el barro de las botas delante de {target}", "rain boots", "mounted selftauren selftroll", "body", weak = true, w = 3 },
})
add("rough", "battle", "acts", {
    { "sopesa la maza y mira a {target}", "mace", nil, "hand eyes", weak = true },
    { "escupe en el filo del hacha y hace una seña a {target}", "axe", nil, "hand voice" },
    { "desenvaina la espada y se planta delante de {target}", "sword", "mounted", "hand body" },
    { "aporrea su escudo y hace señas a {target}", "shield", nil, "hand" },
    { "se aprieta los guantes y hace un gesto a {target}", "gloves", nil, "hand" },
    { "hace girar la daga y señala al frente mirando a {target}", "dagger", nil, "hand eyes" },
    { "da un golpe en el suelo con su bastón mirando a {target}", "staff", "mounted", "hand eyes" },
})
add("rough", ALL, "manners", {
    { "con el pulso todavía acelerado", "afterfight", "selfundead", "face", w = 2 },
    { "sacudiendo los brazos entumecidos", "afterfight", "mounted", "body", w = 2 },
    { "bajo un aguacero de mil demonios", "rain", nil, "body", w = 3 },
    { "con arena hasta en las cejas", "sand", nil, "face", w = 3 },
    { "con la sangre todavía caliente", "afterfight", "selfundead", "face", w = 2 },
    { "con cara de no creerse que sigue aquí", "returned", nil, "face", w = 2 },
    { "chorreando agua por todas partes", "rain", nil, "body", w = 3 },
    { "sin hacerle ni caso a la lluvia", "rain", nil, "face", w = 3 },
    { "soplándose las manos", "snow", "selfundead", "hand voice", w = 3 },
    { "quitándose la nieve de la barba", "snow beard", nil, "hand", w = 3 },
    { "frotándose los ojos", "sand", nil, "hand eyes", w = 3 },
    { "escupiendo arena", "sand", nil, "voice", w = 3 },
    { "secándose el sudor de la pelea", "afterfight", "selfundead rain helmet", "hand", w = 2 },
    { "palpándose las costillas", "returned", nil, "hand", w = 2 },
    { "retorciendo la capa empapada", "rain cloak", "mounted", "hand", w = 3 },
    { "dándose tirones de los guantes mojados", "rain gloves", nil, "hand", w = 3 },
    { "apretándose el cinturón", "snow belt", nil, "hand", w = 3 },
})
add("rough", MEET, "speech", {
    { "Qué tiempo de perros, ¿eh?", "rain", nil, nil, w = 3 },
    { "Estoy [calado|calada] hasta los huesos.", "rain", nil, nil, w = 3 },
    { "Las únicas contentas son las ranas.", "rain", nil, nil, w = 3 },
    { "Mi barba pesa el doble.", "rain beard", nil, nil, w = 3 },
    { "Todo esto se va a oxidar, ya verás.", "rain metal", nil, nil, w = 3 },
    { "Tengo los dedos de los pies tiesos.", "snow", "selfundead selftauren", nil, w = 3 },
    { "Un tiempo para no moverse de la barra.", "snow", nil, nil, w = 3 },
    { "Esto me recuerda a casa.", "snow selfdwarf", nil, nil, w = 3 },
    { "La arena me cruje entre las muelas.", "sand", nil, nil, w = 3 },
    { "Esta arena se mete en todas partes.", "sand", nil, nil, w = 3 },
    { "Perdona el olor, vengo de una pelea.", "afterfight", nil, nil, w = 2 },
    { "Aquí acaba de haber pelea, por si preguntas.", "afterfight", nil, nil, w = 2 },
    { "La muerte no me ha querido.", "returned", "selfundead", nil, w = 2 },
    { "Vuelvo de lejos. De muy lejos.", "returned", nil, nil, w = 2 },
    { "He visto el otro lado. Está mal alumbrado.", "returned", "selfundead", nil, w = 2 },
    { "Otra muerte más. [Uno|Una] se acostumbra.", "returned selfundead", nil, nil, w = 3 },
    { "Con esa armadura, mañana amaneces {oxidado|oxidada}.", "rain armored", nil, nil, w = 3 },
    { "Menos mal que llevo la cabeza tapada.", "rain headgear", nil, nil, w = 3 },
    { "La capa pesa como un ternero muerto.", "rain cloak", nil, nil, w = 3 },
    { "Ya me chapotean las botas.", "rain boots", "selftauren selftroll", nil, w = 3 },
    { "Con esta pechera, soy un barril de hielo.", "snow metal", "selfundead", nil, w = 3 },
    { "Llevo medio desierto en las botas.", "sand boots", "selftauren selftroll", nil, w = 3 },
    { "No me toques el casco, que aún retumba.", "afterfight helmet", nil, nil, w = 2 },
})
add("rough", "toast", "speech", {
    { "Al menos esta lluvia sí que se bebe.", "rain", nil, nil, w = 3 },
    { "Esto nos va a descongelar el gaznate.", "snow", nil, nil, w = 3 },
    { "Contra la arena, no hay nada mejor.", "sand", nil, nil, w = 3 },
    { "Después de repartir golpes, entra solo.", "afterfight", nil, nil, w = 2 },
    { "A mi salud. Me hacía falta.", "returned", "selfundead", nil, w = 2 },
    { "Bebe rápido, antes de que se llene de agua.", "rain outdoors", nil, nil, w = 3 },
    { "Por las muelas que siguen en su sitio.", "afterfight", nil, nil, w = 2 },
    { "Por los que vuelven. O sea, por mí.", "returned", nil, nil, w = 2 },
})
add("rough", "battle", "speech", {
    { "Ojo, que resbala.", "rain", nil, nil, w = 3 },
    { "Al menos así entramos en calor.", "snow", "selfundead", nil, w = 3 },
    { "Pega al bulto, que no se ve nada.", "sand", nil, nil, w = 3 },
    { "Mi maza se aburre.", "mace" },
    { "Mi hacha tiene sed.", "axe" },
    { "Mi espada está lista. Yo también.", "sword" },
    { "Ponte detrás de mi escudo.", "shield", "warrior" },
    { "Esta vez procuro no morirme.", "returned", nil, nil, w = 2 },
    { "Seguimos en caliente. Que vengan.", "afterfight", "selfundead", nil, w = 2 },
    { "Mi daga se encarga de las cosquillas.", "dagger" },
    { "Con este bastón se reparte muy bien.", "staff" },
})
add("rough", "victory", "speech", {
    { "De limpiar ya se ocupa la lluvia.", "rain", nil, nil, w = 3 },
    { "Bueno. Ya casi tengo calor.", "snow", "selfundead", nil, w = 3 },
    { "He tragado más arena que golpes.", "sand", nil, nil, w = 3 },
    { "Mi maza ha trabajado bien.", "mace" },
    { "Mi hacha ha mordido a gusto.", "axe" },
    { "Mi escudo las ha visto peores.", "shield" },
    { "Mi espada pide un trapo.", "sword" },
    { "La pechera ha quedado para el herrero.", "metal afterfight", nil, nil, w = 2 },
    { "[Muerto|Muerta], lo que se dice [muerto|muerta], esta vez no.", "returned", "selfundead", nil, w = 2 },
})
add("rough", "thanks", "speech", {
    { "Gracias. Y encima con este tiempo.", "rain", nil, nil, w = 3 },
    { "Gracias. Ya tenía un pie en la tumba.", "returned", "selfundead npc", nil, w = 2 },
    { "Gracias. Hasta se me quita el frío.", "snow", "selfundead", nil, w = 3 },
    { "Gracias. Con tanta arena, ni lo había visto venir.", "sand", nil, nil, w = 3 },
    { "Gracias. Acabo de repartir leña y ando torpe.", "afterfight", nil, nil, w = 2 },
})
add("rough", "farewell", "speech", {
    { "Ponte a cubierto, que está cayendo una buena.", "rain", nil, nil, w = 3 },
    { "Métete dentro antes de oxidarte.", "rain armored", "npc", nil, w = 3 },
    { "Tápate, que nieva con ganas.", "snow", nil, nil, w = 3 },
    { "Entorna los ojos, que la arena no perdona.", "sand", "innkeeper", nil, w = 3 },
    { "Ya he zurrado bastante por hoy. Adiós.", "afterfight", "night", nil, w = 2 },
    { "Procura no morirte. La vuelta es larga.", "returned", "npc undead", nil, w = 2 },
    { "Me voy a escurrir la capa. Adiós.", "rain cloak", nil, nil, w = 3 },
    { "Me largo antes de echar moho.", "rain", nil, nil, w = 3 },
})

add("rough", ALL, "manners", {
    { "comprobando que no le falta nada", "returned", nil, "hand eyes", w = 2 },
    { "con peor cara que de costumbre", "returned", nil, "face", w = 2 },
    { "crujiendo como una silla vieja", "returned", nil, "body", w = 2 },
    { "parpadeando como quien despierta de una mala siesta", "returned", nil, "eyes", w = 2 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "sacude la lluvia de su capa y saluda a {target}", "rain cloak", nil, "hand", w = 3 },
    { "saluda a {target} a pesar de la lluvia", "rain", nil, "head", w = 3 },
    { "se quita la nieve de la capa y saluda a {target}", "snow cloak", nil, "hand", w = 3 },
    { "se inclina ante {target} sobre la nieve", "snow", "mounted", "body", w = 3 },
    { "baja la mano con que se protegía los ojos y saluda a {target}", "sand", nil, "hand face", w = 3 },
    { "envaina la espada y saluda a {target}", "sword afterfight", nil, "hand", w = 3 },
    { "baja la maza y saluda a {target}", "mace afterfight", nil, "hand", w = 3 },
    { "se quita el casco para saludar a {target}", "helmet", nil, "hand head", w = 2 },
    { "se lleva el escudo al pecho y saluda a {target}", "shield", nil, "hand" },
    { "se echa atrás la capucha para saludar a {target}", "hood", nil, "hand head", w = 2 },
    { "se alisa los guantes y saluda a {target}", "gloves", nil, "hand" },
    { "apoya una mano en el cinturón y saluda a {target} con la cabeza", "belt", nil, "hand head" },
    { "aparta el bastón a un lado para saludar a {target}", "staff", nil, "hand" },
})
add("noble", MEET, "acts", {
    { "resguarda a {target} de la lluvia con el vuelo de su capa", "rain cloak", "mounted npc selfshort present", "hand contact", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "cubre a {target} con su escudo", "shield", "mounted outofreach", "hand body", w = 2 },
    { "desenvaina la espada y saluda con ella a {target}", "sword", nil, "hand" },
    { "alza la maza y hace una seña a {target}", "mace", nil, "hand" },
    { "apoya el hacha en el suelo e inclina la frente ante {target}", "axe", "mounted", "hand head" },
    { "alza su bastón en dirección a {target}", "staff", nil, "hand" },
    { "se cala el casco y asiente hacia {target}", "helmet", nil, "hand head" },
})
add("noble", ALL, "manners", {
    { "con la gravedad que deja el combate", "afterfight", nil, "face", w = 2 },
    { "irguiéndose pese al cansancio", "afterfight", nil, "body", w = 2 },
    { "con una serenidad que la lluvia no altera", "rain", nil, "body", w = 3 },
    { "entornando los párpados ante la arena", "sand", nil, "eyes", w = 3 },
    { "serenando la respiración", "afterfight", "selfundead", "voice", w = 2 },
    { "como quien saborea cada instante recobrado", "returned", nil, "eyes", w = 2 },
    { "embozándose en la capa contra la lluvia", "rain cloak", nil, "hand", w = 3 },
    { "sin una queja por la lluvia", "rain", nil, "face", w = 3 },
    { "ciñéndose bien la capa", "snow cloak", nil, "hand", w = 3 },
    { "protegiéndose los ojos de la arena", "sand", nil, "hand eyes", w = 3 },
    { "enderezándose el casco", "helmet", nil, "hand" },
    { "con la gravedad de quien ha mirado a la muerte", "returned", nil, "face", w = 2 },
    { "dejando que la nieve se pose en sus hombros", "snow", nil, "body", w = 3 },
    { "ajustándose la capucha con esmero", "rain hood", nil, "hand head", w = 3 },
})
add("noble", LEAVE, "manners", {
    { "recobrando la compostura", "afterfight", nil, "face", w = 2 },
    { "apoyando el escudo en el suelo", "shield afterfight", "mounted", "hand", w = 2 },
    { "aflojándose los guantes", "gloves afterfight", nil, "hand", w = 2 },
})
add("noble", MEET, "speech", {
    { "Qué triste tiempo para un encuentro.", "rain", nil, nil, w = 3 },
    { "Deberías ponerte a cubierto.", "rain", nil, "contact", w = 3 },
    { "Ni esta lluvia empaña el placer de verte.", "rain", nil, nil, w = 3 },
    { "La nieve todo lo serena.", "snow", nil, nil, w = 3 },
    { "Un frío así invita a compartir un buen fuego.", "snow", nil, nil, w = 3 },
    { "Esta arena no respeta a nadie.", "sand", nil, nil, w = 3 },
    { "Perdona mi aspecto, vengo de combatir.", "afterfight", nil, nil, w = 2 },
    { "La muerte me ha devuelto a los vivos. Ahora sé cuánto vale la vida.", "returned", "selfundead", nil, w = 2 },
    { "Vuelvo de muy lejos, y tu rostro me reconforta.", "returned", nil, nil, w = 2 },
    { "La Luz aún no había terminado conmigo.", "returned selfpaladin", nil, nil, w = 3 },
    { "Tu armadura sufrirá con esta lluvia.", "rain armored", nil, nil, w = 3 },
    { "Te ofrecería mi capa, mas está empapada.", "rain cloak", nil, "contact", w = 3 },
    { "Bajo este casco, la lluvia suena como un redoble.", "rain helmet", nil, "head", w = 3 },
    { "Con este frío, el peto muerde.", "snow metal", "selfundead", nil, w = 3 },
    { "Aún me tiemblan las manos del combate.", "afterfight", "selfundead", nil, w = 2 },
})
add("noble", "toast", "speech", {
    { "Que este trago nos haga olvidar la lluvia.", "rain", nil, nil, w = 3 },
    { "Que este trago haga las veces de hoguera.", "snow", nil, nil, w = 3 },
    { "Por quienes hoy han combatido.", "afterfight", "night", nil, w = 2 },
    { "Por la vida, que me ha sido devuelta.", "returned", "selfundead", nil, w = 2 },
    { "Bebamos, y que la arena aguarde.", "sand", nil, nil, w = 3 },
    { "Por los brazos que no han flaqueado.", "afterfight", nil, nil, w = 2 },
    { "Por un techo seco para todos.", "rain", nil, nil, w = 3 },
    { "Por las segundas oportunidades.", "returned", nil, nil, w = 2 },
})
add("noble", "battle", "speech", {
    { "La lluvia no nos detendrá.", "rain", nil, nil, w = 3 },
    { "Que este frío nos despeje la mente.", "snow", nil, nil, w = 3 },
    { "No nos separemos, o la arena lo hará.", "sand", nil, nil, w = 3 },
    { "Mi escudo te cubrirá.", "shield", nil, nil, w = 2 },
    { "Mi espada está a tu servicio.", "sword" },
    { "Que mi maza golpee con justicia.", "mace" },
    { "He visto la muerte de cerca. Ya no la temo.", "returned", "selfundead", nil, w = 2 },
    { "Que mi hacha sea digna de tu confianza.", "axe" },
    { "Aún no se ha enfriado la sangre. Adelante.", "afterfight", "selfundead", nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "Que la lluvia lave lo que deba lavarse.", "rain", nil, nil, w = 3 },
    { "La nieve pronto cubrirá todo esto.", "snow", nil, nil, w = 3 },
    { "La arena no tardará en borrar nuestras huellas.", "sand", nil, nil, w = 3 },
    { "Mi escudo ha resistido, y nosotros también.", "shield" },
    { "Puedo envainar la espada con la frente alta.", "sword" },
    { "Volver de la muerte para ver esto ha valido la pena.", "returned", "selfundead", nil, w = 2 },
    { "Mi peto guardará memoria de esta jornada.", "metal afterfight", nil, nil, w = 2 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Y con un tiempo semejante.", "rain", nil, nil, w = 3 },
    { "Gracias. Todo se ve distinto cuando se vuelve de tan lejos.", "returned", nil, nil, w = 2 },
    { "Gracias. Tu gesto calienta más que un fuego.", "snow", "selfundead", nil, w = 3 },
    { "Gracias. Ni esta arena empaña tu gentileza.", "sand", nil, nil, w = 3 },
    { "Gracias. Tras el combate, un gesto así se agradece el doble.", "afterfight", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "Ojalá escampe pronto.", "rain", nil, nil, w = 3 },
    { "Que la nieve te sea clemente.", "snow", nil, nil, w = 3 },
    { "Cúbrete el rostro, que esta arena no tiene piedad.", "sand", nil, nil, w = 3 },
    { "Atesora cada día. Yo sé lo que vale.", "returned", "undead", nil, w = 2 },
    { "Que ninguna gota traspase tu armadura.", "rain armored", nil, nil, w = 3 },
    { "Ahora debo recuperar fuerzas. Adiós.", "afterfight", nil, nil, w = 2 },
    { "Me cubro y prosigo. Hasta más ver.", "rain headgear", nil, nil, w = 3 },
})

add("noble", ALL, "manners", {
    { "sin jactancia alguna tras la lucha", "afterfight", nil, "face", w = 2 },
    { "dominando el temblor del pulso", "afterfight", "selfundead", "body", w = 2 },
    { "midiendo cada gesto como si fuera el primero", "returned", nil, "body", w = 2 },
    { "contemplándolo todo con ojos nuevos", "returned", nil, "eyes", w = 2 },
    { "con una gratitud callada por seguir en el mundo", "returned", "selfundead", "face", w = 2 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "surge de entre la lluvia ante {target}", "rain", nil, "body", weak = true, w = 3 },
    { "deja que la lluvia le resbale por la cara mientras observa a {target}", "rain", "headgear", "face eyes", weak = true, w = 3 },
    { "se detiene en la nieve a pocos pasos de {target}", "snow", nil, "body", weak = true, w = 3 },
    { "deja que un copo se derrita en su palma y mira a {target}", "snow", "selfundead gloves", "hand eyes", weak = true, w = 3 },
    { "emerge de la nube de arena ante {target}", "sand", nil, "body", weak = true, w = 3 },
    { "limpia despacio la hoja bajo la mirada de {target}", "sword afterfight", nil, "hand", weak = true, w = 3 },
    { "hace girar la daga entre los dedos observando a {target}", "dagger", nil, "hand eyes", weak = true, w = 2 },
    { "inclina su bastón hacia {target}", "staff", nil, "hand", w = 2 },
    { "saluda a {target} sin quitarse la capucha", "hood", nil, "head" },
    { "se lleva dos dedos enguantados a la sien ante {target}", "gloves", nil, "hand" },
    { "entreabre la capa y saluda a {target}", "cloak", nil, "hand" },
    { "observa a {target} desde la sombra de su casco", "helmet", nil, "eyes", weak = true },
})
add("mysterious", "battle", "acts", {
    { "desenvaina la espada sin un ruido y mira a {target}", "sword", nil, "hand eyes", weak = true },
    { "muestra la daga a {target} y sonríe", "dagger", nil, "hand face", w = 2 },
    { "traza un círculo con la punta de su bastón delante de {target}", "staff", "mounted", "hand", weak = true, w = 2 },
    { "se cala la capucha y asiente hacia {target}", "hood", nil, "hand head" },
    { "tantea el filo de su hacha mirando a {target}", "axe", nil, "hand eyes", weak = true },
    { "se enfunda bien los guantes sin apartar la vista de {target}", "gloves", nil, "hand eyes", weak = true },
})
add("mysterious", ALL, "manners", {
    { "con la calma que dejan los golpes", "afterfight", nil, "face", w = 2 },
    { "sin mover un músculo de más", "afterfight", nil, "body", w = 2 },
    { "con el rostro surcado de gotas", "rain", "headgear", "face", w = 3 },
    { "entre remolinos de arena", "sand", nil, "body", w = 3 },
    { "como si aún escuchara el combate", "afterfight", nil, "eyes", w = 2 },
    { "como si recordara algo que no debería", "returned", nil, "eyes", w = 2 },
    { "como si la lluvia no existiera", "rain", nil, "face", w = 3 },
    { "sin un solo escalofrío", "snow", nil, "body", w = 3 },
    { "dejando que la nieve le blanquee los hombros", "snow", nil, "body", w = 3 },
    { "sin inmutarse ante la arena", "sand", nil, "face", w = 3 },
    { "jugueteando con la daga", "dagger", nil, "hand" },
    { "pasando un dedo por la hoja", "sword", nil, "hand" },
    { "con aire todavía lejano", "returned", nil, "face", w = 2 },
    { "con el rostro hundido en la capucha", "hood", nil, "head", w = 2 },
    { "con la capa goteando en silencio", "rain cloak", nil, "body", w = 3 },
})
add("mysterious", "farewell", "manners", {
    { "sin una sola mirada atrás", "afterfight", nil, "eyes", w = 2 },
})
add("mysterious", MEET, "speech", {
    { "La lluvia borra las huellas. Muy oportuno.", "rain", nil, nil, w = 3 },
    { "Escucha la lluvia. Sabe muchas cosas.", "rain", nil, nil, w = 3 },
    { "La nieve guarda las pisadas. Ten cuidado.", "snow", nil, nil, w = 3 },
    { "Todo calla bajo la nieve.", "snow", nil, nil, w = 3 },
    { "Esta arena anda buscando a alguien.", "sand", nil, nil, w = 3 },
    { "Aquí no ha pasado nada. Recuérdalo bien.", "afterfight", nil, nil, w = 2 },
    { "Al otro lado me hablaron de ti.", "returned", nil, nil, w = 2 },
    { "Vuelvo de un lugar donde no se habla.", "returned", nil, nil, w = 2 },
    { "Tu armadura canta con cada gota.", "rain armored", nil, nil, w = 3 },
    { "Bajo la capucha se oye mejor la lluvia.", "rain hood", nil, nil, w = 3 },
    { "Mis botas han pisado nieve que nadie conoce.", "snow boots", "selftauren selftroll", nil, w = 3 },
    { "Aún queda el eco del acero.", "afterfight", nil, nil, w = 2 },
    { "Mi capa esconde arena. Entre otras cosas.", "sand cloak", nil, nil, w = 3 },
    { "Este casco ha oído cosas.", "helmet", nil, nil },
})
add("mysterious", "toast", "speech", {
    { "Por la lluvia, que enturbia los rastros.", "rain", nil, nil, w = 3 },
    { "Por lo que la nieve cubre.", "snow", nil, nil, w = 3 },
    { "Por los muertos. Te mandan saludos.", "returned", nil, nil, w = 2 },
    { "Por lo que la arena sepulta.", "sand", nil, nil, w = 3 },
    { "Por lo que acaba de ocurrir y nadie contará.", "afterfight", nil, nil, w = 2 },
    { "Por las puertas que se abren hacia atrás.", "returned", nil, nil, w = 2 },
})
add("mysterious", "battle", "speech", {
    { "Con esta lluvia no nos oirán.", "rain", nil, nil, w = 3 },
    { "Sobre la nieve no hay dónde esconderse.", "snow", nil, nil, w = 3 },
    { "La arena los ciega. A nosotros no.", "sand", nil, nil, w = 3 },
    { "Mi daga ya conoce el camino.", "dagger", nil, nil, w = 2 },
    { "Mi espada detesta esperar.", "sword" },
    { "Vuelvo de allá. Puedo enseñarles la ruta.", "returned", nil, nil, w = 2 },
    { "El aire aún vibra. Atención.", "afterfight", nil, nil, w = 2 },
    { "Mi bastón ya presiente el desenlace.", "staff" },
    { "Mi hacha susurra. No la contradigas.", "axe" },
})
add("mysterious", "victory", "speech", {
    { "La lluvia se llevará sus nombres.", "rain", nil, nil, w = 3 },
    { "La nieve guardará el secreto.", "snow", nil, nil, w = 3 },
    { "La arena no dirá nada.", "sand", nil, nil, w = 3 },
    { "Esta vez son ellos quienes se quedan al otro lado.", "returned", nil, nil, w = 2 },
    { "Mi daga no recordará nada de esto.", "dagger" },
    { "Guardo la hoja. La historia, también.", "sword afterfight", nil, "hand", w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Los muertos no tuvieron esa delicadeza.", "returned", "selfundead", nil, w = 2 },
    { "Gracias. Que la lluvia sea el único testigo.", "rain", nil, nil, w = 3 },
    { "Gracias. La nieve recordará tu gesto.", "snow", nil, nil, w = 3 },
    { "Gracias. Hasta entre la arena hay manos amigas.", "sand", nil, nil, w = 3 },
    { "Gracias. De lo que ha pasado, ni una palabra.", "afterfight", nil, nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "La lluvia encubrirá mi partida.", "rain", nil, nil, w = 3 },
    { "No sigas mis huellas en la nieve.", "snow", nil, nil, w = 3 },
    { "Mañana la arena lo habrá olvidado todo.", "sand", nil, nil, w = 3 },
    { "Si vuelvo a desaparecer, no me des por [perdido|perdida].", "returned", "npc", nil, w = 2 },
    { "Me cubro el rostro. Nunca estuve aquí.", "hood", nil, nil },
    { "Otros asuntos me esperan, menos ruidosos.", "afterfight", nil, nil, w = 2 },
    { "Mi capa y yo nos fundimos con la lluvia.", "rain cloak", nil, nil, w = 3 },
})

add("mysterious", ALL, "manners", {
    { "vigilando de reojo los alrededores", "afterfight", nil, "eyes", w = 2 },
    { "sin dar nada por terminado", "afterfight", nil, "face", w = 2 },
    { "ladeando la cabeza hacia una voz que nadie más oye", "returned", nil, "head", w = 2 },
    { "moviendo los dedos como si los estrenara", "returned", nil, "hand", w = 2 },
    { "con las pupilas fijas en algo invisible", "returned", nil, "eyes", w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "saca la lengua para probar la lluvia y saluda a {target}", "rain", nil, "hand voice face", w = 2 },
    { "salta con los dos pies en un charco delante de {target}", "rain", "mounted selftauren selforc", "body hand", weak = true, w = 2 },
    { "lanza una bola de nieve a los pies de {target}", "snow", "mounted npc", "hand", weak = true, w = 3 },
    { "dibuja una carita sonriente en la nieve delante de {target}", "snow", "mounted", "hand", weak = true, w = 3 },
    { "vacía las botas llenas de arena delante de {target}", "sand boots", "mounted selftauren selftroll", "hand", weak = true, w = 3 },
    { "alza los brazos ante {target} como tras un gran espectáculo", "afterfight", nil, "hand", weak = true },
    { "se levanta el casco para saludar a {target}", "helmet", nil, "hand", w = 2 },
    { "tamborilea en su escudo al ver a {target}", "shield", nil, "hand eyes" },
    { "hace malabares con la daga delante de {target}", "dagger", "mounted", "hand", weak = true },
    { "hace ondear la capa y saluda a {target}", "cloak", nil, "hand" },
    { "hace molinetes con su bastón delante de {target}", "staff", nil, "hand", weak = true },
    { "saluda a {target} agitando un guante en el aire", "gloves", nil, "hand" },
    { "se echa atrás la capucha como quien da una sorpresa a {target}", "hood", nil, "hand head" },
    { "da una palmada en la hebilla del cinturón y saluda a {target}", "belt", nil, "hand" },
})
add("jovial", "battle", "acts", {
    { "hace sonar su escudo como un gong y avisa a {target}", "shield", nil, "hand" },
    { "hace molinetes con la espada delante de {target}", "sword", nil, "hand", weak = true },
    { "presenta la maza a {target} como a una vieja amiga", "mace", nil, "hand", weak = true },
    { "besa el mango del hacha y sonríe a {target}", "axe", nil, "hand face" },
    { "se cala el casco del revés para hacer reír a {target}", "helmet", nil, "hand", weak = true },
    { "lanza la daga al aire y la recoge guiñando un ojo a {target}", "dagger", "mounted", "hand eyes body" },
})
add("jovial", ALL, "manners", {
    { "con los ojos todavía brillantes de la pelea", "afterfight", nil, "face", w = 2 },
    { "sacudiendo las muñecas tras la refriega", "afterfight", nil, "hand", w = 2 },
    { "parpadeando para quitarse la arena", "sand", nil, "eyes", w = 3 },
    { "como si estrenara la vida", "returned", "selfundead", "body", w = 2 },
    { "sacudiéndose el agua como un cachorro", "rain", "mounted", "body", w = 3 },
    { "riéndose bajo la lluvia", "rain", nil, "voice face", w = 3 },
    { "atrapando un copo al vuelo", "snow", nil, "hand", w = 3 },
    { "estornudando arena", "sand", "selfundead", "voice", w = 3 },
    { "haciendo restallar la capa", "cloak", nil, "hand" },
    { "enderezándose el casco ladeado", "helmet", nil, "hand" },
    { "con el entusiasmo de quien ya no contaba con volver", "returned", nil, "face", w = 2 },
    { "chapoteando dentro de las botas", "rain boots", "mounted selftauren selftroll", "body", w = 3 },
    { "dando palmadas con los guantes puestos", "gloves", nil, "hand" },
    { "todavía con la emoción de la pelea", "afterfight", nil, "face", w = 2 },
})
add("jovial", MEET, "speech", {
    { "¡Bonito día para las ranas!", "rain", "night", nil, w = 3 },
    { "¡[Empapado|Empapada], pero de buen humor!", "rain", nil, nil, w = 3 },
    { "¡El cielo nos regala un baño!", "rain", nil, nil, w = 3 },
    { "¿Quién ha sacudido las nubes?", "snow", nil, nil, w = 3 },
    { "¿Hacemos un muñeco de nieve?", "snow", "npc", nil, w = 3 },
    { "¡Llevo en los bolsillos arena para un castillo!", "sand", nil, nil, w = 3 },
    { "¡Qué espectáculo el de hace un momento!", "afterfight", nil, nil, w = 2 },
    { "¿Adivinas quién vuelve de entre los muertos?", "returned", "selfundead", nil, w = 2 },
    { "¡La muerte me encontró [demasiado charlatán|demasiado charlatana] y me devolvió!", "returned", nil, nil, w = 2 },
    { "¡Mi capucha ya es un canalón!", "rain hood", nil, "head", w = 3 },
    { "¡Mis botas ya son dos peceras!", "rain boots", "selftauren selftroll", nil, w = 3 },
    { "¡Con tanta chapa debes de sonar como un tejado!", "rain armored", nil, nil, w = 3 },
    { "¡La nariz no la noto, pero la sonrisa sí!", "snow", "selfundead", nil, w = 3 },
    { "¡Mi casco recoge más arena que las dunas!", "sand helmet", nil, nil, w = 3 },
    { "¡Todavía me bailan las piernas de la pelea!", "afterfight", nil, nil, w = 2 },
})
add("jovial", "toast", "speech", {
    { "¡Lluvia por fuera y cerveza por dentro!", "rain", nil, nil, w = 3 },
    { "¡Esto descongela hasta las ideas!", "snow", nil, nil, w = 3 },
    { "¡Por mi regreso! ¡Se me echaba de menos, seguro!", "returned", nil, nil, w = 2 },
    { "¡A beber, que arena ya hemos tragado bastante!", "sand", nil, nil, w = 3 },
    { "¡Por los dientes que siguen en su sitio!", "afterfight", nil, nil, w = 2 },
    { "¡Por las capas secas, que en paz descansen!", "rain cloak", nil, nil, w = 3 },
})
add("jovial", "battle", "speech", {
    { "¡El primero que resbale paga la ronda!", "rain", nil, nil, w = 3 },
    { "¡Yo prefería una guerra de bolas de nieve!", "snow", nil, nil, w = 3 },
    { "¡Boca cerrada y ojos abiertos!", "sand", nil, nil, w = 3 },
    { "¡Mi escudo tiene una abolladura y quiere otra!", "shield" },
    { "¡A mi maza le encanta conocer gente!", "mace" },
    { "¡Esta vez intento no morirme!", "returned", nil, nil, w = 2 },
    { "¡Seguimos en racha, no te enfríes!", "afterfight", "selfundead", nil, w = 2 },
    { "¡Mi hacha ha madrugado con hambre!", "axe morning" },
    { "¡Mi espada quiere salir a bailar!", "sword" },
})
add("jovial", "victory", "speech", {
    { "¡Y la lluvia lo deja todo limpio!", "rain", nil, nil, w = 3 },
    { "¿Quién se apunta ahora a un muñeco de nieve?", "snow", nil, nil, w = 3 },
    { "¡Mira, esta vez sigo en pie!", "returned", nil, "body", w = 2 },
    { "¡Hemos ganado hasta un saco de arena!", "sand", nil, nil, w = 3 },
    { "¡El casco sigue en su sitio, y la cabeza también!", "helmet", nil, nil },
    { "¡Ni la capa se ha arrugado! Bueno, un poquito.", "cloak", nil, nil },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! ¡Y bajo la lluvia vale el doble!", "rain", nil, nil, w = 3 },
    { "¡Gracias! ¡Ha valido la pena volver!", "returned", nil, nil, w = 2 },
    { "¡Gracias! Se me ha derretido hasta el corazón.", "snow", "selfundead", nil, w = 3 },
    { "¡Gracias! Te abrazaría, pero soy pura arena.", "sand", nil, nil, w = 3 },
    { "¡Gracias! Después de tanto ajetreo, sienta de maravilla.", "afterfight", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "¡No te mojes, si averiguas cómo!", "rain", nil, nil, w = 3 },
    { "¡Que no se te hiele la nariz!", "snow", "undead", nil, w = 3 },
    { "¡Sacude bien las botas al llegar a casa!", "sand", "tauren troll", nil, w = 3 },
    { "¡Esta vez miro dónde pongo los pies!", "returned", "selftauren", nil, w = 2 },
    { "¡Me voy a tender la capa! Adiós.", "rain cloak", nil, nil, w = 3 },
    { "¡A buscar una toalla muy grande! Adiós.", "rain", nil, nil, w = 3 },
    { "¡Me voy, que las emociones de antes dan hambre!", "afterfight", "selfundead", nil, w = 2 },
})
add("jovial", ALL, "manners", {
    { "con la risa floja de después del susto", "afterfight", nil, "voice face", w = 2 },
    { "dando saltitos para soltar los nervios", "afterfight", "mounted selftauren selforc", "body", w = 2 },
    { "con las mejillas todavía encendidas", "afterfight", "selfundead", "face", w = 2 },
    { "contándose los dedos, por si acaso", "returned", nil, "hand", w = 2 },
    { "mirándolo todo como si fuera nuevo", "returned", nil, "eyes", w = 2 },
    { "pellizcándose para comprobar que va en serio", "returned", "selfundead", "hand", w = 2 },
})

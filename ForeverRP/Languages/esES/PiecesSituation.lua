local _, FRP = ...

-- Pieces that suit the moment, Spanish (esES and esMX, neutral wording): the weather, the gear worn, a fight just
-- over, a return from the dead. Same format as Pieces.lua; "tú" in every tone.
-- An act or a manner that names a piece of gear needs its flag: the addon knows what is worn, not what is shown.

local P = FRP.PIECES.es
local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- Rough
add("rustre", MEET, "acts", {
    { "se sacude como un perro mojado delante de {cible}", "pluie", "monte", "corps mine", weak = true, w = 3 },
    { "saluda a {cible} bajo el chaparrón", "pluie", nil, "main", w = 3 },
    { "se sacude la nieve de los hombros y saluda a {cible}", "neige", nil, "main", w = 3 },
    { "patea la nieve del suelo delante de {cible}", "neige", "monte", "corps", weak = true, w = 3 },
    { "escupe un poco de arena antes de saludar a {cible}", "sable", nil, "voix main", w = 3 },
    { "saluda a {cible} con los ojos entrecerrados contra la arena", "sable", nil, "yeux main", w = 3 },
    { "limpia la hoja en el muslo y se vuelve hacia {cible}", "epee aprescombat", "monte", "main corps", weak = true, w = 3 },
    { "planta la maza en el suelo y saluda a {cible}", "masse", "monte", "main" },
    { "se echa el hacha al hombro y mira a {cible}", "hache", nil, "main yeux", weak = true },
    { "se apoya en su bastón y mira a {cible}", "baton", "monte", "main yeux", weak = true },
    { "golpea su escudo con el puño al ver a {cible}", "bouclier", nil, "main yeux" },
    { "saluda a {cible} dándose un toque en el casco", "casque", nil, "main" },
    { "se quita un guante con los dientes y saluda a {cible}", "gants", nil, "main voix" },
    { "engancha los pulgares en el cinturón y saluda a {cible} con la barbilla", "ceinture", nil, "main tete" },
    { "se golpea la pechera para saludar a {cible}", "metal", nil, "main" },
})
add("rustre", LEAVE, "acts", {
    { "se escurre la barba delante de {cible}", "pluie barbe", nil, "main", weak = true, w = 3 },
    { "suelta un buen resoplido y se vuelve hacia {cible}", "aprescombat", "moimort monte", "corps voix", weak = true, w = 2 },
    { "se sacude el barro de las botas delante de {cible}", "pluie bottes", "monte moitauren moitroll", "corps", weak = true, w = 3 },
})
add("rustre", "battle", "acts", {
    { "sopesa la maza y mira a {cible}", "masse", nil, "main yeux", weak = true },
    { "escupe en el filo del hacha y hace una seña a {cible}", "hache", nil, "main voix" },
    { "desenvaina la espada y se planta delante de {cible}", "epee", "monte", "main corps" },
    { "aporrea su escudo y hace señas a {cible}", "bouclier", nil, "main" },
    { "se aprieta los guantes y hace un gesto a {cible}", "gants", nil, "main" },
    { "hace girar la daga y señala al frente mirando a {cible}", "dague", nil, "main yeux" },
    { "da un golpe en el suelo con su bastón mirando a {cible}", "baton", "monte", "main yeux" },
})
add("rustre", ALL, "manners", {
    { "con el pulso todavía acelerado", "aprescombat", "moimort", "mine", w = 2 },
    { "sacudiendo los brazos entumecidos", "aprescombat", "monte", "corps", w = 2 },
    { "bajo un aguacero de mil demonios", "pluie", nil, "corps", w = 3 },
    { "con arena hasta en las cejas", "sable", nil, "mine", w = 3 },
    { "con la sangre todavía caliente", "aprescombat", "moimort", "mine", w = 2 },
    { "con cara de no creerse que sigue aquí", "revenant", nil, "mine", w = 2 },
    { "chorreando agua por todas partes", "pluie", nil, "corps", w = 3 },
    { "sin hacerle ni caso a la lluvia", "pluie", nil, "mine", w = 3 },
    { "soplándose las manos", "neige", "moimort", "main voix", w = 3 },
    { "quitándose la nieve de la barba", "neige barbe", nil, "main", w = 3 },
    { "frotándose los ojos", "sable", nil, "main yeux", w = 3 },
    { "escupiendo arena", "sable", nil, "voix", w = 3 },
    { "secándose el sudor de la pelea", "aprescombat", "moimort pluie casque", "main", w = 2 },
    { "palpándose las costillas", "revenant", nil, "main", w = 2 },
    { "retorciendo la capa empapada", "pluie cape", "monte", "main", w = 3 },
    { "dándose tirones de los guantes mojados", "pluie gants", nil, "main", w = 3 },
    { "apretándose el cinturón", "neige ceinture", nil, "main", w = 3 },
})
add("rustre", MEET, "speech", {
    { "Qué tiempo de perros, ¿eh?", "pluie", nil, nil, w = 3 },
    { "Estoy [calado|calada] hasta los huesos.", "pluie", nil, nil, w = 3 },
    { "Los únicos contentos son los patos.", "pluie", nil, nil, w = 3 },
    { "Mi barba pesa el doble.", "pluie barbe", nil, nil, w = 3 },
    { "Todo esto se va a oxidar, ya verás.", "pluie metal", nil, nil, w = 3 },
    { "Tengo los dedos de los pies tiesos.", "neige", "moimort moitauren", nil, w = 3 },
    { "Un tiempo para no moverse de la barra.", "neige", nil, nil, w = 3 },
    { "Esto me recuerda a casa.", "neige moinain", nil, nil, w = 3 },
    { "La arena me cruje entre las muelas.", "sable", nil, nil, w = 3 },
    { "Esta arena se mete en todas partes.", "sable", nil, nil, w = 3 },
    { "Perdona el olor, vengo de una pelea.", "aprescombat", nil, nil, w = 2 },
    { "Aquí acaba de haber pelea, por si preguntas.", "aprescombat", nil, nil, w = 2 },
    { "La muerte no me ha querido.", "revenant", "moimort", nil, w = 2 },
    { "Vuelvo de lejos. De muy lejos.", "revenant", nil, nil, w = 2 },
    { "He visto el otro lado. Está mal alumbrado.", "revenant", "moimort", nil, w = 2 },
    { "Otra muerte más. [Uno|Una] se acostumbra.", "revenant moimort", nil, nil, w = 3 },
    { "Con esa armadura, mañana amaneces {oxidado|oxidada}.", "pluie maille", nil, nil, w = 3 },
    { "Menos mal que llevo la cabeza tapada.", "pluie coiffe", nil, nil, w = 3 },
    { "La capa pesa como un ternero muerto.", "pluie cape", nil, nil, w = 3 },
    { "Ya me chapotean las botas.", "pluie bottes", "moitauren moitroll", nil, w = 3 },
    { "Con esta pechera, soy un barril de hielo.", "neige metal", "moimort", nil, w = 3 },
    { "Llevo medio desierto en las botas.", "sable bottes", "moitauren moitroll", nil, w = 3 },
    { "No me toques el casco, que aún retumba.", "aprescombat casque", nil, nil, w = 2 },
})
add("rustre", "toast", "speech", {
    { "Al menos esta lluvia sí que se bebe.", "pluie", nil, nil, w = 3 },
    { "Esto nos va a descongelar el gaznate.", "neige", nil, nil, w = 3 },
    { "Contra la arena, no hay nada mejor.", "sable", nil, nil, w = 3 },
    { "Después de repartir golpes, entra solo.", "aprescombat", nil, nil, w = 2 },
    { "A mi salud. Me hacía falta.", "revenant", "moimort", nil, w = 2 },
    { "Bebe rápido, antes de que se llene de agua.", "pluie dehors", nil, nil, w = 3 },
    { "Por las muelas que siguen en su sitio.", "aprescombat", nil, nil, w = 2 },
    { "Por los que vuelven. O sea, por mí.", "revenant", nil, nil, w = 2 },
})
add("rustre", "battle", "speech", {
    { "Ojo, que resbala.", "pluie", nil, nil, w = 3 },
    { "Al menos así entramos en calor.", "neige", "moimort", nil, w = 3 },
    { "Pega al bulto, que no se ve nada.", "sable", nil, nil, w = 3 },
    { "Mi maza se aburre.", "masse" },
    { "Mi hacha tiene sed.", "hache" },
    { "Mi espada está lista. Yo también.", "epee" },
    { "Ponte detrás de mi escudo.", "bouclier", "guerrier" },
    { "Esta vez procuro no morirme.", "revenant", nil, nil, w = 2 },
    { "Seguimos en caliente. Que vengan.", "aprescombat", "moimort", nil, w = 2 },
    { "Mi daga se encarga de las cosquillas.", "dague" },
    { "Con este bastón se reparte muy bien.", "baton" },
})
add("rustre", "victory", "speech", {
    { "De limpiar ya se ocupa la lluvia.", "pluie", nil, nil, w = 3 },
    { "Bueno. Ya casi tengo calor.", "neige", "moimort", nil, w = 3 },
    { "He tragado más arena que golpes.", "sable", nil, nil, w = 3 },
    { "Mi maza ha trabajado bien.", "masse" },
    { "Mi hacha ha mordido a gusto.", "hache" },
    { "Mi escudo las ha visto peores.", "bouclier" },
    { "Mi espada pide un trapo.", "epee" },
    { "La pechera ha quedado para el herrero.", "metal aprescombat", nil, nil, w = 2 },
    { "[Muerto|Muerta], lo que se dice [muerto|muerta], esta vez no.", "revenant", "moimort", nil, w = 2 },
})
add("rustre", "thanks", "speech", {
    { "Gracias. Y encima con este tiempo.", "pluie", nil, nil, w = 3 },
    { "Gracias. Ya tenía un pie en la tumba.", "revenant", "moimort pnj", nil, w = 2 },
    { "Gracias. Hasta se me quita el frío.", "neige", "moimort", nil, w = 3 },
    { "Gracias. Con tanta arena, ni lo había visto venir.", "sable", nil, nil, w = 3 },
    { "Gracias. Acabo de repartir leña y ando torpe.", "aprescombat", nil, nil, w = 2 },
})
add("rustre", "farewell", "speech", {
    { "Ponte a cubierto, que está cayendo una buena.", "pluie", nil, nil, w = 3 },
    { "Métete dentro antes de oxidarte.", "pluie maille", "pnj", nil, w = 3 },
    { "Tápate, que nieva con ganas.", "neige", nil, nil, w = 3 },
    { "Entorna los ojos, que la arena no perdona.", "sable", "aubergiste", nil, w = 3 },
    { "Ya he zurrado bastante por hoy. Adiós.", "aprescombat", "nuit", nil, w = 2 },
    { "Procura no morirte. La vuelta es larga.", "revenant", "pnj mort", nil, w = 2 },
    { "Me voy a escurrir la capa. Adiós.", "pluie cape", nil, nil, w = 3 },
    { "Me largo antes de echar moho.", "pluie", nil, nil, w = 3 },
})

add("rustre", ALL, "manners", {
    { "comprobando que no le falta nada", "revenant", nil, "main yeux", w = 2 },
    { "con peor cara que de costumbre", "revenant", nil, "mine", w = 2 },
    { "crujiendo como una silla vieja", "revenant", nil, "corps", w = 2 },
    { "parpadeando como quien despierta de una mala siesta", "revenant", nil, "yeux", w = 2 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "sacude la lluvia de su capa y saluda a {cible}", "pluie cape", nil, "main", w = 3 },
    { "saluda a {cible} a pesar de la lluvia", "pluie", nil, "tete", w = 3 },
    { "se quita la nieve de la capa y saluda a {cible}", "neige cape", nil, "main", w = 3 },
    { "se inclina ante {cible} sobre la nieve", "neige", "monte", "corps", w = 3 },
    { "baja la mano con que se protegía los ojos y saluda a {cible}", "sable", nil, "main mine", w = 3 },
    { "envaina la espada y saluda a {cible}", "epee aprescombat", nil, "main", w = 3 },
    { "baja la maza y saluda a {cible}", "masse aprescombat", nil, "main", w = 3 },
    { "se quita el casco para saludar a {cible}", "casque", nil, "main tete", w = 2 },
    { "se lleva el escudo al pecho y saluda a {cible}", "bouclier", nil, "main" },
    { "se echa atrás la capucha para saludar a {cible}", "capuche", nil, "main tete", w = 2 },
    { "se alisa los guantes y saluda a {cible}", "gants", nil, "main" },
    { "apoya una mano en el cinturón y saluda a {cible} con la cabeza", "ceinture", nil, "main tete" },
    { "aparta el bastón a un lado para saludar a {cible}", "baton", nil, "main" },
})
add("noble", MEET, "acts", {
    { "resguarda a {cible} de la lluvia con el vuelo de su capa", "pluie cape", "monte pnj moipetit present", "main contact", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "cubre a {cible} con su escudo", "bouclier", "monte trophaut", "main corps", w = 2 },
    { "desenvaina la espada y saluda con ella a {cible}", "epee", nil, "main" },
    { "alza la maza y hace una seña a {cible}", "masse", nil, "main" },
    { "apoya el hacha en el suelo e inclina la frente ante {cible}", "hache", "monte", "main tete" },
    { "alza su bastón en dirección a {cible}", "baton", nil, "main" },
    { "se cala el casco y asiente hacia {cible}", "casque", nil, "main tete" },
})
add("noble", ALL, "manners", {
    { "con la gravedad que deja el combate", "aprescombat", nil, "mine", w = 2 },
    { "irguiéndose pese al cansancio", "aprescombat", nil, "corps", w = 2 },
    { "con una serenidad que la lluvia no altera", "pluie", nil, "corps", w = 3 },
    { "entornando los párpados ante la arena", "sable", nil, "yeux", w = 3 },
    { "serenando la respiración", "aprescombat", "moimort", "voix", w = 2 },
    { "como quien saborea cada instante recobrado", "revenant", nil, "yeux", w = 2 },
    { "embozándose en la capa contra la lluvia", "pluie cape", nil, "main", w = 3 },
    { "sin una queja por la lluvia", "pluie", nil, "mine", w = 3 },
    { "ciñéndose bien la capa", "neige cape", nil, "main", w = 3 },
    { "protegiéndose los ojos de la arena", "sable", nil, "main yeux", w = 3 },
    { "enderezándose el casco", "casque", nil, "main" },
    { "con la gravedad de quien ha mirado a la muerte", "revenant", nil, "mine", w = 2 },
    { "dejando que la nieve se pose en sus hombros", "neige", nil, "corps", w = 3 },
    { "ajustándose la capucha con esmero", "pluie capuche", nil, "main tete", w = 3 },
})
add("noble", LEAVE, "manners", {
    { "recobrando la compostura", "aprescombat", nil, "mine", w = 2 },
    { "apoyando el escudo en el suelo", "bouclier aprescombat", "monte", "main", w = 2 },
    { "aflojándose los guantes", "gants aprescombat", nil, "main", w = 2 },
})
add("noble", MEET, "speech", {
    { "Qué triste tiempo para un encuentro.", "pluie", nil, nil, w = 3 },
    { "Deberías ponerte a cubierto.", "pluie", nil, "contact", w = 3 },
    { "Ni esta lluvia empaña el placer de verte.", "pluie", nil, nil, w = 3 },
    { "La nieve todo lo serena.", "neige", nil, nil, w = 3 },
    { "Un frío así invita a compartir un buen fuego.", "neige", nil, nil, w = 3 },
    { "Esta arena no respeta a nadie.", "sable", nil, nil, w = 3 },
    { "Perdona mi aspecto, vengo de combatir.", "aprescombat", nil, nil, w = 2 },
    { "La muerte me ha devuelto a los vivos. Ahora sé cuánto vale la vida.", "revenant", "moimort", nil, w = 2 },
    { "Vuelvo de muy lejos, y tu rostro me reconforta.", "revenant", nil, nil, w = 2 },
    { "La Luz aún no había terminado conmigo.", "revenant moipaladin", nil, nil, w = 3 },
    { "Tu armadura sufrirá con esta lluvia.", "pluie maille", nil, nil, w = 3 },
    { "Te ofrecería mi capa, mas está empapada.", "pluie cape", nil, "contact", w = 3 },
    { "Bajo este casco, la lluvia suena como un redoble.", "pluie casque", nil, "tete", w = 3 },
    { "Con este frío, el peto muerde.", "neige metal", "moimort", nil, w = 3 },
    { "Aún me tiemblan las manos del combate.", "aprescombat", "moimort", nil, w = 2 },
})
add("noble", "toast", "speech", {
    { "Que este trago nos haga olvidar la lluvia.", "pluie", nil, nil, w = 3 },
    { "Que este trago haga las veces de hoguera.", "neige", nil, nil, w = 3 },
    { "Por quienes hoy han combatido.", "aprescombat", "nuit", nil, w = 2 },
    { "Por la vida, que me ha sido devuelta.", "revenant", "moimort", nil, w = 2 },
    { "Bebamos, y que la arena aguarde.", "sable", nil, nil, w = 3 },
    { "Por los brazos que no han flaqueado.", "aprescombat", nil, nil, w = 2 },
    { "Por un techo seco para todos.", "pluie", nil, nil, w = 3 },
    { "Por las segundas oportunidades.", "revenant", nil, nil, w = 2 },
})
add("noble", "battle", "speech", {
    { "La lluvia no nos detendrá.", "pluie", nil, nil, w = 3 },
    { "Que este frío nos despeje la mente.", "neige", nil, nil, w = 3 },
    { "No nos separemos, o la arena lo hará.", "sable", nil, nil, w = 3 },
    { "Mi escudo te cubrirá.", "bouclier", nil, nil, w = 2 },
    { "Mi espada está a tu servicio.", "epee" },
    { "Que mi maza golpee con justicia.", "masse" },
    { "He visto la muerte de cerca. Ya no la temo.", "revenant", "moimort", nil, w = 2 },
    { "Que mi hacha sea digna de tu confianza.", "hache" },
    { "Aún no se ha enfriado la sangre. Adelante.", "aprescombat", "moimort", nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "Que la lluvia lave lo que deba lavarse.", "pluie", nil, nil, w = 3 },
    { "La nieve pronto cubrirá todo esto.", "neige", nil, nil, w = 3 },
    { "La arena no tardará en borrar nuestras huellas.", "sable", nil, nil, w = 3 },
    { "Mi escudo ha resistido, y nosotros también.", "bouclier" },
    { "Puedo envainar la espada con la frente alta.", "epee" },
    { "Volver de la muerte para ver esto ha valido la pena.", "revenant", "moimort", nil, w = 2 },
    { "Mi peto guardará memoria de esta jornada.", "metal aprescombat", nil, nil, w = 2 },
})
add("noble", "thanks", "speech", {
    { "Gracias. Y con un tiempo semejante.", "pluie", nil, nil, w = 3 },
    { "Gracias. Todo se ve distinto cuando se vuelve de tan lejos.", "revenant", nil, nil, w = 2 },
    { "Gracias. Tu gesto calienta más que un fuego.", "neige", "moimort", nil, w = 3 },
    { "Gracias. Ni esta arena empaña tu gentileza.", "sable", nil, nil, w = 3 },
    { "Gracias. Tras el combate, un gesto así se agradece el doble.", "aprescombat", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "Ojalá escampe pronto.", "pluie", nil, nil, w = 3 },
    { "Que la nieve te sea clemente.", "neige", nil, nil, w = 3 },
    { "Cúbrete el rostro, que esta arena no tiene piedad.", "sable", nil, nil, w = 3 },
    { "Atesora cada día. Yo sé lo que vale.", "revenant", "mort", nil, w = 2 },
    { "Que ninguna gota traspase tu armadura.", "pluie maille", nil, nil, w = 3 },
    { "Ahora debo recuperar fuerzas. Adiós.", "aprescombat", nil, nil, w = 2 },
    { "Me cubro y prosigo. Hasta más ver.", "pluie coiffe", nil, nil, w = 3 },
})

add("noble", ALL, "manners", {
    { "sin jactancia alguna tras la lucha", "aprescombat", nil, "mine", w = 2 },
    { "dominando el temblor del pulso", "aprescombat", "moimort", "corps", w = 2 },
    { "midiendo cada gesto como si fuera el primero", "revenant", nil, "corps", w = 2 },
    { "contemplándolo todo con ojos nuevos", "revenant", nil, "yeux", w = 2 },
    { "con una gratitud callada por seguir en el mundo", "revenant", "moimort", "mine", w = 2 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "surge de entre la lluvia ante {cible}", "pluie", nil, "corps", weak = true, w = 3 },
    { "deja que la lluvia le resbale por la cara mientras observa a {cible}", "pluie", "coiffe", "mine yeux", weak = true, w = 3 },
    { "se detiene en la nieve a pocos pasos de {cible}", "neige", nil, "corps", weak = true, w = 3 },
    { "deja que un copo se derrita en su palma y mira a {cible}", "neige", "moimort gants", "main yeux", weak = true, w = 3 },
    { "emerge de la nube de arena ante {cible}", "sable", nil, "corps", weak = true, w = 3 },
    { "limpia despacio la hoja bajo la mirada de {cible}", "epee aprescombat", nil, "main", weak = true, w = 3 },
    { "hace girar la daga entre los dedos observando a {cible}", "dague", nil, "main yeux", weak = true, w = 2 },
    { "inclina su bastón hacia {cible}", "baton", nil, "main", w = 2 },
    { "saluda a {cible} sin quitarse la capucha", "capuche", nil, "tete" },
    { "se lleva dos dedos enguantados a la sien ante {cible}", "gants", nil, "main" },
    { "entreabre la capa y saluda a {cible}", "cape", nil, "main" },
    { "observa a {cible} desde la sombra de su casco", "casque", nil, "yeux", weak = true },
})
add("mysterious", "battle", "acts", {
    { "desenvaina la espada sin un ruido y mira a {cible}", "epee", nil, "main yeux", weak = true },
    { "muestra la daga a {cible} y sonríe", "dague", nil, "main mine", w = 2 },
    { "traza un círculo con la punta de su bastón delante de {cible}", "baton", "monte", "main", weak = true, w = 2 },
    { "se cala la capucha y asiente hacia {cible}", "capuche", nil, "main tete" },
    { "tantea el filo de su hacha mirando a {cible}", "hache", nil, "main yeux", weak = true },
    { "se enfunda bien los guantes sin apartar la vista de {cible}", "gants", nil, "main yeux", weak = true },
})
add("mysterious", ALL, "manners", {
    { "con la calma que dejan los golpes", "aprescombat", nil, "mine", w = 2 },
    { "sin mover un músculo de más", "aprescombat", nil, "corps", w = 2 },
    { "con el rostro surcado de gotas", "pluie", "coiffe", "mine", w = 3 },
    { "entre remolinos de arena", "sable", nil, "corps", w = 3 },
    { "como si aún escuchara el combate", "aprescombat", nil, "yeux", w = 2 },
    { "como si recordara algo que no debería", "revenant", nil, "yeux", w = 2 },
    { "como si la lluvia no existiera", "pluie", nil, "mine", w = 3 },
    { "sin un solo escalofrío", "neige", nil, "corps", w = 3 },
    { "dejando que la nieve le blanquee los hombros", "neige", nil, "corps", w = 3 },
    { "sin inmutarse ante la arena", "sable", nil, "mine", w = 3 },
    { "jugueteando con la daga", "dague", nil, "main" },
    { "pasando un dedo por la hoja", "epee", nil, "main" },
    { "con aire todavía lejano", "revenant", nil, "mine", w = 2 },
    { "con el rostro hundido en la capucha", "capuche", nil, "tete", w = 2 },
    { "con la capa goteando en silencio", "pluie cape", nil, "corps", w = 3 },
})
add("mysterious", "farewell", "manners", {
    { "sin una sola mirada atrás", "aprescombat", nil, "yeux", w = 2 },
})
add("mysterious", MEET, "speech", {
    { "La lluvia borra las huellas. Muy oportuno.", "pluie", nil, nil, w = 3 },
    { "Escucha la lluvia. Sabe muchas cosas.", "pluie", nil, nil, w = 3 },
    { "La nieve guarda las pisadas. Ten cuidado.", "neige", nil, nil, w = 3 },
    { "Todo calla bajo la nieve.", "neige", nil, nil, w = 3 },
    { "Esta arena anda buscando a alguien.", "sable", nil, nil, w = 3 },
    { "Aquí no ha pasado nada. Recuérdalo bien.", "aprescombat", nil, nil, w = 2 },
    { "Al otro lado me hablaron de ti.", "revenant", nil, nil, w = 2 },
    { "Vuelvo de un lugar donde no se habla.", "revenant", nil, nil, w = 2 },
    { "Tu armadura canta con cada gota.", "pluie maille", nil, nil, w = 3 },
    { "Bajo la capucha se oye mejor la lluvia.", "pluie capuche", nil, nil, w = 3 },
    { "Mis botas han pisado nieve que nadie conoce.", "neige bottes", "moitauren moitroll", nil, w = 3 },
    { "Aún queda el eco del acero.", "aprescombat", nil, nil, w = 2 },
    { "Mi capa esconde arena. Entre otras cosas.", "sable cape", nil, nil, w = 3 },
    { "Este casco ha oído cosas.", "casque", nil, nil },
})
add("mysterious", "toast", "speech", {
    { "Por la lluvia, que enturbia los rastros.", "pluie", nil, nil, w = 3 },
    { "Por lo que la nieve cubre.", "neige", nil, nil, w = 3 },
    { "Por los muertos. Te mandan saludos.", "revenant", nil, nil, w = 2 },
    { "Por lo que la arena sepulta.", "sable", nil, nil, w = 3 },
    { "Por lo que acaba de ocurrir y nadie contará.", "aprescombat", nil, nil, w = 2 },
    { "Por las puertas que se abren hacia atrás.", "revenant", nil, nil, w = 2 },
})
add("mysterious", "battle", "speech", {
    { "Con esta lluvia no nos oirán.", "pluie", nil, nil, w = 3 },
    { "Sobre la nieve no hay dónde esconderse.", "neige", nil, nil, w = 3 },
    { "La arena los ciega. A nosotros no.", "sable", nil, nil, w = 3 },
    { "Mi daga ya conoce el camino.", "dague", nil, nil, w = 2 },
    { "Mi espada detesta esperar.", "epee" },
    { "Vuelvo de allá. Puedo enseñarles la ruta.", "revenant", nil, nil, w = 2 },
    { "El aire aún vibra. Atención.", "aprescombat", nil, nil, w = 2 },
    { "Mi bastón ya presiente el desenlace.", "baton" },
    { "Mi hacha susurra. No la contradigas.", "hache" },
})
add("mysterious", "victory", "speech", {
    { "La lluvia se llevará sus nombres.", "pluie", nil, nil, w = 3 },
    { "La nieve guardará el secreto.", "neige", nil, nil, w = 3 },
    { "La arena no dirá nada.", "sable", nil, nil, w = 3 },
    { "Esta vez son ellos quienes se quedan al otro lado.", "revenant", nil, nil, w = 2 },
    { "Mi daga no recordará nada de esto.", "dague" },
    { "Guardo la hoja. La historia, también.", "epee aprescombat", nil, "main", w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Gracias. Los muertos no tuvieron esa delicadeza.", "revenant", "moimort", nil, w = 2 },
    { "Gracias. Que la lluvia sea el único testigo.", "pluie", nil, nil, w = 3 },
    { "Gracias. La nieve recordará tu gesto.", "neige", nil, nil, w = 3 },
    { "Gracias. Hasta entre la arena hay manos amigas.", "sable", nil, nil, w = 3 },
    { "Gracias. De lo que ha pasado, ni una palabra.", "aprescombat", nil, nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "La lluvia encubrirá mi partida.", "pluie", nil, nil, w = 3 },
    { "No sigas mis huellas en la nieve.", "neige", nil, nil, w = 3 },
    { "Mañana la arena lo habrá olvidado todo.", "sable", nil, nil, w = 3 },
    { "Si vuelvo a desaparecer, no me llores.", "revenant", "pnj", nil, w = 2 },
    { "Me cubro el rostro. Nunca estuve aquí.", "capuche", nil, nil },
    { "Otros asuntos me esperan, menos ruidosos.", "aprescombat", nil, nil, w = 2 },
    { "Mi capa y yo nos fundimos con la lluvia.", "pluie cape", nil, nil, w = 3 },
})

add("mysterious", ALL, "manners", {
    { "vigilando de reojo los alrededores", "aprescombat", nil, "yeux", w = 2 },
    { "sin dar nada por terminado", "aprescombat", nil, "mine", w = 2 },
    { "ladeando la cabeza hacia una voz que nadie más oye", "revenant", nil, "tete", w = 2 },
    { "moviendo los dedos como si los estrenara", "revenant", nil, "main", w = 2 },
    { "con las pupilas fijas en algo invisible", "revenant", nil, "yeux", w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "saca la lengua para probar la lluvia y saluda a {cible}", "pluie", nil, "main voix mine", w = 2 },
    { "salta con los dos pies en un charco delante de {cible}", "pluie", "monte moitauren moiorc", "corps main", weak = true, w = 2 },
    { "lanza una bola de nieve a los pies de {cible}", "neige", "monte pnj", "main", weak = true, w = 3 },
    { "dibuja una carita sonriente en la nieve delante de {cible}", "neige", "monte", "main", weak = true, w = 3 },
    { "vacía las botas llenas de arena delante de {cible}", "sable bottes", "monte moitauren moitroll", "main", weak = true, w = 3 },
    { "alza los brazos ante {cible} como tras un gran espectáculo", "aprescombat", nil, "main", weak = true },
    { "se levanta el casco para saludar a {cible}", "casque", nil, "main", w = 2 },
    { "tamborilea en su escudo al ver a {cible}", "bouclier", nil, "main yeux" },
    { "hace malabares con la daga delante de {cible}", "dague", "monte", "main", weak = true },
    { "hace ondear la capa y saluda a {cible}", "cape", nil, "main" },
    { "hace molinetes con su bastón delante de {cible}", "baton", nil, "main", weak = true },
    { "saluda a {cible} agitando un guante en el aire", "gants", nil, "main" },
    { "se echa atrás la capucha como quien da una sorpresa a {cible}", "capuche", nil, "main tete" },
    { "da una palmada en la hebilla del cinturón y saluda a {cible}", "ceinture", nil, "main" },
})
add("jovial", "battle", "acts", {
    { "hace sonar su escudo como un gong y avisa a {cible}", "bouclier", nil, "main" },
    { "hace molinetes con la espada delante de {cible}", "epee", nil, "main", weak = true },
    { "presenta la maza a {cible} como a una vieja amiga", "masse", nil, "main", weak = true },
    { "besa el mango del hacha y sonríe a {cible}", "hache", nil, "main mine" },
    { "se cala el casco del revés para hacer reír a {cible}", "casque", nil, "main", weak = true },
    { "lanza la daga al aire y la recoge guiñando un ojo a {cible}", "dague", "monte", "main yeux corps" },
})
add("jovial", ALL, "manners", {
    { "con los ojos todavía brillantes de la pelea", "aprescombat", nil, "mine", w = 2 },
    { "sacudiendo las muñecas tras la refriega", "aprescombat", nil, "main", w = 2 },
    { "parpadeando para quitarse la arena", "sable", nil, "yeux", w = 3 },
    { "como si estrenara la vida", "revenant", "moimort", "corps", w = 2 },
    { "sacudiéndose el agua como un cachorro", "pluie", "monte", "corps", w = 3 },
    { "riéndose bajo la lluvia", "pluie", nil, "voix mine", w = 3 },
    { "atrapando un copo al vuelo", "neige", nil, "main", w = 3 },
    { "estornudando arena", "sable", "moimort", "voix", w = 3 },
    { "haciendo restallar la capa", "cape", nil, "main" },
    { "enderezándose el casco ladeado", "casque", nil, "main" },
    { "con el entusiasmo de quien ya no contaba con volver", "revenant", nil, "mine", w = 2 },
    { "chapoteando dentro de las botas", "pluie bottes", "monte moitauren moitroll", "corps", w = 3 },
    { "dando palmadas con los guantes puestos", "gants", nil, "main" },
    { "todavía con la emoción de la pelea", "aprescombat", nil, "mine", w = 2 },
})
add("jovial", MEET, "speech", {
    { "¡Bonito día para las ranas!", "pluie", "nuit", nil, w = 3 },
    { "¡[Empapado|Empapada], pero de buen humor!", "pluie", nil, nil, w = 3 },
    { "¡El cielo nos regala un baño!", "pluie", nil, nil, w = 3 },
    { "¿Quién ha sacudido las nubes?", "neige", nil, nil, w = 3 },
    { "¿Hacemos un muñeco de nieve?", "neige", "pnj", nil, w = 3 },
    { "¡Llevo en los bolsillos arena para un castillo!", "sable", nil, nil, w = 3 },
    { "¡Qué espectáculo el de hace un momento!", "aprescombat", nil, nil, w = 2 },
    { "¿Adivinas quién vuelve de entre los muertos?", "revenant", "moimort", nil, w = 2 },
    { "¡La muerte me encontró [demasiado charlatán|demasiado charlatana] y me devolvió!", "revenant", nil, nil, w = 2 },
    { "¡Mi capucha ya es un canalón!", "pluie capuche", nil, "tete", w = 3 },
    { "¡Mis botas ya son dos peceras!", "pluie bottes", "moitauren moitroll", nil, w = 3 },
    { "¡Con tanta chapa debes de sonar como un tejado!", "pluie maille", nil, nil, w = 3 },
    { "¡La nariz no la noto, pero la sonrisa sí!", "neige", "moimort", nil, w = 3 },
    { "¡Mi casco recoge más arena que las dunas!", "sable casque", nil, nil, w = 3 },
    { "¡Todavía me bailan las piernas de la pelea!", "aprescombat", nil, nil, w = 2 },
})
add("jovial", "toast", "speech", {
    { "¡Lluvia por fuera y cerveza por dentro!", "pluie", nil, nil, w = 3 },
    { "¡Esto descongela hasta las ideas!", "neige", nil, nil, w = 3 },
    { "¡Por mi regreso! ¡Se me echaba de menos, seguro!", "revenant", nil, nil, w = 2 },
    { "¡A beber, que arena ya hemos tragado bastante!", "sable", nil, nil, w = 3 },
    { "¡Por los dientes que siguen en su sitio!", "aprescombat", nil, nil, w = 2 },
    { "¡Por las capas secas, que en paz descansen!", "pluie cape", nil, nil, w = 3 },
})
add("jovial", "battle", "speech", {
    { "¡El primero que resbale paga la ronda!", "pluie", nil, nil, w = 3 },
    { "¡Yo prefería una guerra de bolas de nieve!", "neige", nil, nil, w = 3 },
    { "¡Boca cerrada y ojos abiertos!", "sable", nil, nil, w = 3 },
    { "¡Mi escudo tiene una abolladura y quiere otra!", "bouclier" },
    { "¡A mi maza le encanta conocer gente!", "masse" },
    { "¡Esta vez intento no morirme!", "revenant", nil, nil, w = 2 },
    { "¡Seguimos en racha, no te enfríes!", "aprescombat", "moimort", nil, w = 2 },
    { "¡Mi hacha ha madrugado con hambre!", "hache matin" },
    { "¡Mi espada quiere salir a bailar!", "epee" },
})
add("jovial", "victory", "speech", {
    { "¡Y la lluvia lo deja todo limpio!", "pluie", nil, nil, w = 3 },
    { "¿Quién se apunta ahora a un muñeco de nieve?", "neige", nil, nil, w = 3 },
    { "¡Mira, esta vez sigo en pie!", "revenant", nil, "corps", w = 2 },
    { "¡Hemos ganado hasta un saco de arena!", "sable", nil, nil, w = 3 },
    { "¡El casco sigue en su sitio, y la cabeza también!", "casque", nil, nil },
    { "¡Ni la capa se ha arrugado! Bueno, un poquito.", "cape", nil, nil },
})
add("jovial", "thanks", "speech", {
    { "¡Gracias! ¡Y bajo la lluvia vale el doble!", "pluie", nil, nil, w = 3 },
    { "¡Gracias! ¡Ha valido la pena volver!", "revenant", nil, nil, w = 2 },
    { "¡Gracias! Se me ha derretido hasta el corazón.", "neige", "moimort", nil, w = 3 },
    { "¡Gracias! Te abrazaría, pero soy pura arena.", "sable", nil, nil, w = 3 },
    { "¡Gracias! Después de tanto ajetreo, sienta de maravilla.", "aprescombat", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "¡No te mojes, si averiguas cómo!", "pluie", nil, nil, w = 3 },
    { "¡Que no se te hiele la nariz!", "neige", "mort", nil, w = 3 },
    { "¡Sacude bien las botas al llegar a casa!", "sable", "tauren troll", nil, w = 3 },
    { "¡Esta vez miro dónde pongo los pies!", "revenant", "moitauren", nil, w = 2 },
    { "¡Me voy a tender la capa! Adiós.", "pluie cape", nil, nil, w = 3 },
    { "¡A buscar una toalla muy grande! Adiós.", "pluie", nil, nil, w = 3 },
    { "¡Me voy, que las emociones de antes dan hambre!", "aprescombat", "moimort", nil, w = 2 },
})
add("jovial", ALL, "manners", {
    { "con la risa floja de después del susto", "aprescombat", nil, "voix mine", w = 2 },
    { "dando saltitos para soltar los nervios", "aprescombat", "monte moitauren moiorc", "corps", w = 2 },
    { "con las mejillas todavía encendidas", "aprescombat", "moimort", "mine", w = 2 },
    { "contándose los dedos, por si acaso", "revenant", nil, "main", w = 2 },
    { "mirándolo todo como si fuera nuevo", "revenant", nil, "yeux", w = 2 },
    { "pellizcándose para comprobar que va en serio", "revenant", "moimort", "main", w = 2 },
})

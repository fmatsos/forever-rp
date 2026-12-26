local _, FRP = ...

-- Spanish (esES and esMX): more acts and speeches for a toast, a victory, thanks and a farewell. Same format as Pieces.lua.

local add = FRP.addPieces("es")

---------------------------------------------------------------- Noble: ceremony, the body held upright
add("noble", "toast", "acts", {
    { "sostiene la copa con ambas manos y brinda por {target}", nil, nil, "hand mug" },
    { "pronuncia unas palabras en honor de {target} antes de llevarse la copa a los labios", nil, "mounted", "hand mug voice" },
    { "aguarda con la copa en alto a que {target} beba primero", nil, nil, "hand mug" },
    { "pasa su propia copa a {target} para compartirla en su honor", nil, "mounted", "hand mug" },
    { "se quita el yelmo y brinda por {target}", "helmet", nil, "hand head mug", w = 3 },
    { "se echa la capa sobre el hombro y alza la copa ante {target}", "cloak", nil, "hand body mug", w = 3 },
    { "cede a {target} el sitio junto a la chimenea y levanta la copa", "inn night", "mounted npc", "body mug", w = 3 },
    { "detiene su montura junto a {target} y alza la copa", "outdoors mounted", nil, "body mug", w = 2 },
})
add("noble", "toast", "speech", {
    { "Bebo por tu buen nombre." },
    { "Que este trago selle nuestro mutuo aprecio.", nil, nil },
    { "Brindemos por quienes velan para que otros descansen." },
    { "Alzo mi copa por la esperanza, que no se rinde." },
    { "Por quienes han cumplido su juramento en la lucha.", "afterfight", nil, w = 2 },
    { "Por los lazos que se forjan bajo un mismo emblema.", "guild", nil, w = 2 },
    { "Bebamos despacio: la noche aún puede ser amable.", "evening", nil, w = 2 },
    { "Que tus mejores años estén todavía por llegar.", "younger", nil, w = 2 },
})
add("noble", "victory", "acts", {
    { "cede a {target} todo el mérito del triunfo con un amplio ademán", nil, nil, "hand" },
    { "junta los talones y saluda marcialmente a {target}", nil, "mounted selftauren", "body hand" },
    { "tiende la mano abierta hacia {target} como si presentara a quien ha ganado la jornada", nil, nil, "hand" },
    { "posa la mano en el hombro de {target} en reconocimiento de su valor", nil, "mounted outofreach", "hand contact" },
    { "levanta la espada y luego la inclina ante {target}", "sword", nil, "hand", w = 2 },
    { "golpea tres veces su escudo en homenaje a {target}", "shield", nil, "hand", w = 2 },
    { "hinca una rodilla ante {target} para celebrar su victoria", "afterfight", "mounted", "body", w = 2 },
    { "echa su propia capa sobre los hombros de {target} como premio al valor", "cloak afterfight", "mounted outofreach npc", "hand contact", w = 2 },
})
add("noble", "victory", "speech", {
    { "Tu valor merece ser contado." },
    { "Hemos prevalecido, y lo hemos hecho con honra." },
    { "Jamás dudé de que resistirías." },
    { "Que este triunfo traiga sosiego a quienes lo necesitan." },
    { "Llueve a cántaros y no has cedido ni un paso.", "rain", nil, w = 2 },
    { "Ni el frío ha logrado doblegarnos.", "cold", nil, w = 2 },
    { "La noche nos ha visto vencer. Que nos vea también prudentes.", "night", nil, w = 2 },
    { "Has honrado nuestro estandarte.", "guild", nil, w = 3 },
})
add("noble", "thanks", "acts", {
    { "toma la mano de {target} y apoya en ella la frente en señal de gratitud", nil, "mounted outofreach stranger", "hand head contact" },
    { "abre los brazos ante {target} en un gesto de sincero agradecimiento", nil, nil, "hand body" },
    { "pronuncia despacio el nombre de {target} como quien no quiere olvidar un favor", nil, nil, "voice" },
    { "lleva la mano a la frente y la tiende abierta hacia {target} en señal de gratitud", nil, nil, "hand head" },
    { "sostiene el yelmo bajo el brazo y da las gracias a {target} con gravedad", "helmet", nil, "hand head", w = 3 },
    { "se quita el guante antes de estrechar con gratitud la mano de {target}", "gloves", "mounted", "hand contact", w = 3 },
    { "permanece bajo la lluvia sin prisa alguna para agradecer a {target} como es debido", "rain outdoors", nil, "body", w = 2 },
    { "apoya la punta de la espada en el suelo y agradece a {target} su gesto", "sword", "mounted", "hand body", w = 2 },
})
add("noble", "thanks", "speech", {
    { "Quede constancia de mi reconocimiento." },
    { "Me honras más de lo que merezco." },
    { "Sabré estar a la altura de tu generosidad." },
    { "No abundan las almas como la tuya." },
    { "Ni el cansancio del combate me impedirá darte las gracias.", "afterfight", "selfundead", w = 3 },
    { "Hasta el día más gris se aclara con un gesto así.", "rain", "night", w = 2 },
    { "Apenas empiezas y ya obras con nobleza. Te lo agradezco.", "younger", nil, w = 2 },
    { "Viniendo de alguien con tanta experiencia, este favor pesa doble.", "seasoned", nil, w = 2 },
})
add("noble", "farewell", "acts", {
    { "recita para {target} una antigua fórmula de despedida", nil, nil, "voice" },
    { "despide a {target} con gravedad y da media vuelta con paso solemne", nil, "mounted selftauren", "head body gone", mute = true },
    { "toma entre las suyas las manos de {target} antes de partir", nil, "mounted outofreach npc stranger", "hand contact" },
    { "alza la palma desde lejos para decir adiós a {target}", nil, "inn", "hand gone", mute = true },
    { "se ciñe la capa para marchar y ofrece a {target} un último saludo", "cloak", nil, "hand body", w = 2 },
    { "se lleva al rostro la empuñadura de la espada para saludar a {target} en la partida", "sword", nil, "hand", w = 2 },
    { "inclina su bastón hacia {target} a modo de despedida", "staff", nil, "hand", w = 2 },
    { "refrena su montura para dirigir un último adiós a {target}", "mounted", nil, "hand", w = 3 },
})
add("noble", "farewell", "speech", {
    { "Conserva la salud hasta nuestro próximo encuentro." },
    { "Parto con mejor ánimo del que traía." },
    { "Sea cual sea tu rumbo, camina con la frente alta.", nil, "npc" },
    { "Permíteme retirarme. Ha sido muy grato." },
    { "Que el alba te halle sin pesares.", "night", nil, w = 2 },
    { "Busca resguardo del frío. Hasta pronto.", "cold", "npc", w = 2 },
    { "Nuestro emblema nos volverá a reunir.", "guild", nil, w = 2 },
    { "Descansa: bien te has ganado el reposo.", "afterfight", "npc", w = 2 },
})

---------------------------------------------------------------- Rough: blunt body, things at hand
add("rough", "toast", "acts", {
    { "da un pisotón y brama un brindis por {target}", nil, "mounted", "body voice mug" },
    { "sopla la espuma de su jarra y bebe por {target}", nil, nil, "voice mug" },
    { "engancha su brazo en el de {target} para beber a la vez", nil, "mounted outofreach npc stranger", "hand contact mug" },
    { "señala a {target} con la jarra y echa un buen trago", nil, nil, "hand mug" },
    { "descorcha una botella con los dientes y la levanta por {target}", "outdoors", nil, "voice hand mug", w = 2 },
    { "se quita un guante y agarra bien la jarra para brindar por {target}", "gloves", nil, "hand mug", w = 2 },
    { "empuja con la bota un taburete hacia {target} y alza la jarra", "inn boots", "mounted selftauren selftroll npc", "body mug", w = 3 },
    { "protege el vaso de la lluvia con la mano y lo levanta por {target}", "rain outdoors", nil, "hand mug", w = 3 },
})
add("rough", "toast", "speech", {
    { "¡Venga ese trago!" },
    { "Menos mirar la jarra y más vaciarla." },
    { "Va por ti, que no se diga." },
    { "Lo que no se bebe hoy, se avinagra." },
    { "Adentro, {novato|novata}, sin respirar.", "younger", "selfundead", w = 2 },
    { "Tú has visto más tabernas que yo. A tu salud.", "seasoned", "undead", w = 2 },
    { "¡Por los de siempre, que aún no se han cansado de mí!", "companion", nil, w = 3 },
    { "Un trago tempranero. No se lo cuentes a nadie.", "morning", nil, w = 2 },
})
add("rough", "victory", "acts", {
    { "choca su antebrazo contra el de {target} con un rugido", nil, "mounted outofreach npc", "hand voice contact" },
    { "lanza un aullido de triunfo mirando a {target}", nil, nil, "voice eyes" },
    { "suelta una carcajada de vencedor y se palmea los muslos mirando a {target}", nil, nil, "hand voice eyes" },
    { "escupe al suelo y dedica un guiño de triunfo a {target}", nil, "inn", "voice face" },
    { "planta el escudo en el suelo y brama de júbilo junto a {target}", "shield", "mounted", "hand voice", w = 2 },
    { "se apoya en el hacha y sonríe con aire triunfal a {target}", "axe", "mounted", "hand body face", w = 2 },
    { "entrechoca los guantes en señal de triunfo ante {target}", "gloves", nil, "hand", w = 2 },
    { "hace girar la maza y la alza en señal de triunfo ante {target}", "mace", nil, "hand", w = 2 },
})
add("rough", "victory", "speech", {
    { "¡Eso ha sido pegar de verdad!" },
    { "Menuda paliza les ha caído." },
    { "Yo ya contaba con ganar. Bueno, casi." },
    { "Vaya casta tienes, sí señor." },
    { "Con agua hasta las cejas y todavía en pie.", "rain outdoors", nil, w = 2 },
    { "Se me había quedado el frío en los huesos. Ya no.", "cold", "selfundead", w = 2 },
    { "Con este bochorno y todavía hemos podido con ellos.", "hot", "selfundead", w = 2 },
    { "Acabamos de conocernos y ya ganamos juntos.", "stranger", nil, w = 3 },
})
add("rough", "thanks", "acts", {
    { "se da dos golpes en el pecho y señala [agradecido|agradecida] a {target}", nil, nil, "hand" },
    { "agarra a {target} por los hombros y asiente con gratitud", nil, "mounted outofreach npc stranger", "hand head contact" },
    { "levanta el pulgar hacia {target} y articula un gracias sin voz", nil, nil, "hand voice", mute = true },
    { "ensaya ante {target} una torpe reverencia como quien no suele dar las gracias", nil, "mounted", "body" },
    { "da un toque con los nudillos en su propio casco y masculla las gracias a {target}", "helmet", nil, "hand head voice", w = 2 },
    { "sacude los guantes contra la pierna y da las gracias a {target}", "gloves", nil, "hand", w = 2 },
    { "se pasa la manga por la cara antes de dar las gracias a {target}", "afterfight", nil, "hand face", w = 3 },
    { "agradece a voces el favor a {target} para hacerse oír por encima de la lluvia", "rain outdoors", nil, "voice", w = 2 },
})
add("rough", "thanks", "speech", {
    { "Vaya detalle. No me lo esperaba." },
    { "Favores así no se ven todos los días." },
    { "Cuando necesites un par de manos, silba.", nil, "npc" },
    { "Con gente como tú da gusto. Gracias." },
    { "Mira tú, tan {novato|novata} y ya haciendo favores. Gracias.", "younger", nil, w = 2 },
    { "Se nota que tienes callo. Gracias.", "seasoned", nil, w = 2 },
    { "Siempre al quite. Gracias.", "companion", nil, w = 3 },
    { "Con este frío, se agradece el doble.", "cold", "selfundead", w = 2 },
})
add("rough", "farewell", "acts", {
    { "alza dos dedos hacia {target} a modo de adiós", nil, nil, "hand" },
    { "suelta un silbido de despedida a {target}", nil, nil, "voice" },
    { "se marcha agitando la mano sobre la cabeza sin volverse hacia {target}", nil, "inn", "hand gone", mute = true },
    { "choca su frente contra la de {target} en una ruda despedida", nil, "mounted outofreach short npc stranger", "head contact" },
    { "se ajusta el cinturón y lanza un hasta otra a {target}", "belt", nil, "hand voice", mute = true, w = 2 },
    { "se sube el cuello de la capa y dice adiós a {target} con la mano", "cloak cold", nil, "hand body", w = 3 },
    { "levanta apenas el hacha a modo de adiós hacia {target}", "axe", nil, "hand", w = 2 },
    { "arrea a su montura tras soltar un adiós a {target}", "mounted", nil, "body voice gone", mute = true, w = 2 },
})
add("rough", "farewell", "speech", {
    { "Bueno, a cuidarse." },
    { "Cada cual a lo suyo. Adiós." },
    { "Si te metes en líos, que sean de los divertidos.", nil, "npc" },
    { "Menos cháchara. Nos vemos." },
    { "Anda con ojo, que aún te queda mucho por aprender.", "younger", "npc", w = 2 },
    { "A aprovechar la mañana. Yo tengo faena.", "morning", nil, w = 2 },
    { "Me voy a la sombra antes de asarme.", "hot outdoors", "selfundead npc", w = 2 },
    { "A ti no hace falta decirte que vigiles. Hasta otra.", "seasoned", nil, w = 2 },
})

---------------------------------------------------------------- Mysterious: small signs, distance
add("mysterious", "toast", "acts", {
    { "pasa un dedo por el borde de la copa y la inclina hacia {target}", nil, nil, "hand mug" },
    { "alza la copa tras la mano libre para que solo {target} lo vea", nil, nil, "hand mug" },
    { "observa el fondo de su copa y luego la levanta por {target}", nil, nil, "eyes mug" },
    { "da dos toques en su vaso y bebe a la salud de {target}", nil, nil, "hand mug" },
    { "bebe por {target} desde lo hondo de su capucha", "hood", nil, "head mug", w = 3 },
    { "deja junto a {target} una copa servida y alza la suya", "night", "mounted", "hand mug", w = 2 },
    { "mira hacia la puerta antes de alzar su copa por {target}", "inn", nil, "eyes mug", w = 2 },
    { "recoge unas gotas de lluvia en la copa antes de brindar por {target}", "rain outdoors", nil, "hand mug", w = 3 },
})
add("mysterious", "toast", "speech", {
    { "Brinda sin preguntar el motivo." },
    { "Hay copas que sellan pactos. Esta podría ser una." },
    { "Larga vida a quien sabe callar.", nil, "selfundead undead" },
    { "A la salud de tu sombra." },
    { "Los desconocidos son los mejores confidentes.", "stranger", nil, w = 2 },
    { "Tú y yo sabemos por qué brindamos. O casi.", "companion", nil, w = 3 },
    { "La mañana es mal momento para mentir. Bebe.", "morning", nil, w = 2 },
    { "Bajo estos árboles hasta los brindis se recuerdan.", "woods", nil, w = 2 },
})
add("mysterious", "victory", "acts", {
    { "abre la mano ante {target} como si le entregara la victoria", nil, nil, "hand" },
    { "se lleva un dedo a los labios y sonríe a {target} como quien comparte un triunfo secreto", nil, nil, "hand face" },
    { "cierra el puño lentamente en señal de victoria ante {target}", nil, nil, "hand" },
    { "alza una ceja y aplaude sin ruido el triunfo de {target}", nil, nil, "face hand" },
    { "echa atrás la capucha para saludar la victoria de {target}", "hood", nil, "hand head", w = 3 },
    { "hace destellar la daga para saludar el triunfo de {target}", "dagger", nil, "hand", w = 2 },
    { "recoge un puñado de nieve y lo ofrece como trofeo a {target}", "snow outdoors", "mounted", "hand", w = 3 },
    { "celebra la victoria con un susurro al oído de {target}", "afterfight", "mounted outofreach npc stranger", "voice", w = 2 },
})
add("mysterious", "victory", "speech", {
    { "El final ya lo conocía. Los detalles, no." },
    { "Alguien lamentará esta noticia.", nil, nil },
    { "Sabes moverte cuando importa." },
    { "Ellos creían saber cómo acabaría esto." },
    { "La oscuridad ha jugado a nuestro favor.", "night", nil, w = 3 },
    { "Los árboles han sido testigos. Por ahora, callan.", "woods", nil, w = 2 },
    { "En tierras así, vencer solo compra tiempo.", "grim", nil, w = 2 },
    { "No sé tu historia, pero ya conozco tu forma de pelear.", "stranger", nil, w = 3 },
})
add("mysterious", "thanks", "acts", {
    { "posa dos dedos sobre el corazón y mira [agradecido|agradecida] a {target}", nil, nil, "hand eyes" },
    { "cierra los ojos un instante ante {target} con honda gratitud", nil, nil, "eyes" },
    { "junta las yemas de los dedos e inclina las manos hacia {target} como quien da las gracias", nil, nil, "hand" },
    { "traza con un dedo un signo en la palma de {target} y le cierra la mano para que guarde su gratitud", nil, "mounted outofreach npc stranger", "hand contact" },
    { "inclina el rostro bajo la capucha como quien reconoce una deuda con {target}", "hood", nil, "head", w = 3 },
    { "desliza una moneda por la mesa hacia {target} en señal de gratitud", "inn", "mounted", "hand", w = 2 },
    { "entreabre la capa y se inclina [agradecido|agradecida] ante {target}", "cloak", "mounted", "body", w = 2 },
    { "deja caer arena entre los dedos y se inclina en señal de gratitud ante {target}", "sand outdoors", "mounted", "hand body", w = 3 },
})
add("mysterious", "thanks", "speech", {
    { "Has movido un hilo que no olvidaré." },
    { "La gratitud es un secreto que guardo mal. Gracias." },
    { "Quien da sin preguntar, recibe sin pedir." },
    { "Ahora sé algo más de ti. Y me agrada." },
    { "Ni siquiera nos conocemos. Eso lo hace más interesante.", "stranger", nil, w = 3 },
    { "Muchas cosas esconde la noche. Tu gesto no. Gracias.", "night", nil, w = 2 },
    { "En una tierra como esta, la bondad llama la atención. Gracias.", "grim", nil, w = 2 },
    { "Tan poco camino andado y ya tan buenas maneras.", "younger", nil, w = 2 },
})
add("mysterious", "farewell", "acts", {
    { "susurra un adiós a {target} y se vuelve sin prisa", nil, "mounted", "voice body gone", mute = true },
    { "dibuja un círculo en el aire como despedida para {target}", nil, nil, "hand" },
    { "muestra a {target} la palma vacía y la cierra despacio a modo de adiós", nil, nil, "hand" },
    { "se toca la sien a modo de adiós a {target}", nil, nil, "hand head" },
    { "despide a {target} con la mano y se envuelve en su capa", "cloak", "mounted", "hand body gone", mute = true, w = 2 },
    { "desaparece bajo la lluvia tras un leve adiós a {target}", "rain outdoors", nil, "body gone", mute = true, w = 3 },
    { "roza la empuñadura de su daga en señal de adiós a {target}", "dagger", nil, "hand", w = 2 },
    { "deja que la noche engulla su silueta tras un último gesto a {target}", "night outdoors", nil, "body gone", mute = true, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "Cada adiós deja una puerta entornada." },
    { "Si preguntan por mí, encógete de hombros." },
    { "El resto de la historia, otro día." },
    { "Duda de lo evidente. Adiós." },
    { "Eras una incógnita. Aún lo eres.", "stranger", nil, w = 2 },
    { "Las charlas de la mañana se olvidan pronto. Adiós.", "morning", nil, w = 2 },
    { "Los árboles repiten lo que oyen. Me callo y me voy.", "woods", nil, w = 2 },
    { "Ya conoces mis silencios. Quédate con este.", "companion", nil, w = 3 },
})

---------------------------------------------------------------- Jovial: theatre
add("jovial", "toast", "acts", {
    { "hace malabares con el vaso y brinda por {target}", nil, "mounted", "hand mug" },
    { "finge tropezar y salva la jarra justo a tiempo para brindar por {target}", nil, "mounted", "body mug" },
    { "se aclara la garganta con gran pompa y alza la jarra por {target}", nil, "selfundead", "voice mug" },
    { "bebe por {target} y acaba con un bigote de espuma", nil, nil, "face mug" },
    { "brinda por {target} con el yelmo ladeado sobre una oreja", "helmet", nil, "hand head mug", w = 2 },
    { "da una vuelta con revuelo de capa y alza la jarra por {target}", "cloak", "mounted", "body mug", w = 2 },
    { "se estira cuanto puede para chocar su jarra con la de {target}", "tall selfshort", "mounted", "body mug contact", w = 2 },
    { "tirita con mucho teatro y levanta su jarra por {target}", "cold", "selfundead", "body mug", w = 3 },
})
add("jovial", "toast", "speech", {
    { "¡Un brindis! El discurso se me quedó en la jarra anterior." },
    { "¡A tu salud, y que te dure más que esta jarra!", nil, "undead" },
    { "¡Choca fuerte, que la jarra no muerde!" },
    { "¡Brindo por lo primero que se te ocurra!" },
    { "¡Por ti, que aún no conoces mis chistes malos!", "stranger", nil, w = 3 },
    { "¡Esto sí que es empezar bien el día!", "morning", nil, w = 2 },
    { "¡Bebe, {novato|novata}, que esto también se aprende!", "younger", "selforc selftauren", w = 2 },
    { "¡Va por mi compadre de jarra favorito!", "companion man", nil, w = 3 },
})
add("jovial", "victory", "acts", {
    { "alza el brazo de {target} como se hace con quien gana un torneo", nil, "mounted outofreach npc", "hand contact" },
    { "corona a {target} con un laurel imaginario", nil, "mounted outofreach", "hand" },
    { "proclama el nombre de {target} a los cuatro vientos con voz de pregonero", nil, nil, "voice" },
    { "gira como un trompo y acaba señalando a {target} con gesto triunfal", nil, "mounted", "body hand" },
    { "ondea la capa como un estandarte para celebrar a {target}", "cloak", nil, "hand body", w = 2 },
    { "tamborilea en su casco una marcha triunfal para {target}", "helmet", nil, "hand head", w = 2 },
    { "desfila marcando el paso con las botas para celebrar a {target}", "boots", "mounted selftauren selftroll", "body", w = 2 },
    { "lanza un puñado de nieve al aire para festejar a {target}", "snow outdoors", nil, "hand", w = 3 },
})
add("jovial", "victory", "speech", {
    { "¡Que alguien lo apunte antes de que lo exagere!" },
    { "¡Qué elegancia repartiendo leña!" },
    { "¿Repetimos el final? No estaba mirando." },
    { "¡Tú y yo deberíamos cobrar entrada!" },
    { "¡Para no conocernos, qué bien bailamos!", "stranger", nil, w = 3 },
    { "¡Y todo antes del desayuno!", "morning", nil, w = 2 },
    { "¡Otro triunfo para el dúo de siempre!", "companion", nil, w = 3 },
    { "¡Con este calor, el mérito es triple!", "hot", nil, w = 2 },
})
add("jovial", "thanks", "acts", {
    { "finge desmayarse de gratitud ante {target}", nil, "mounted selfundead", "body" },
    { "empieza a contar con los dedos las mil gracias que debe a {target}", nil, nil, "hand" },
    { "entrega a {target} una medalla imaginaria en señal de gratitud", nil, "mounted outofreach", "hand" },
    { "lanza las dos manos al aire y bendice en broma a {target} por el favor", nil, nil, "hand voice" },
    { "hace con la capa una floritura de agradecimiento a {target}", "cloak", nil, "hand body", w = 2 },
    { "improvisa para {target} un enrevesadísimo saludo secreto de agradecimiento", "companion", nil, "hand", w = 2 },
    { "se desliza de rodillas hasta {target} para darle las gracias", "inn", "mounted npc selftauren", "body", w = 2 },
    { "traza un enorme GRACIAS en la nieve para {target}", "snow outdoors", "mounted", "hand", w = 3 },
})
add("jovial", "thanks", "speech", {
    { "¡Desde hoy eres de mi familia! Avisa a la tuya.", nil, "undead selfundead" },
    { "¡Qué maravilla! Casi me quedo sin palabras. Casi." },
    { "¡Gracias! Prometo no acostumbrarme demasiado." },
    { "¡Si existiera un premio a la amabilidad, sería tuyo!" },
    { "¡Un favor de alguien que acabo de conocer! ¡Qué lujo!", "stranger", nil, w = 3 },
    { "¡Tú, siempre con detalles! Me malacostumbras.", "companion", nil, w = 3 },
    { "¡Un detalle antes de abrir del todo los ojos! ¿Sigo soñando?", "morning", nil, w = 2 },
    { "¡Vaya criatura tan servicial! Gracias.", "younger", "selforc selftauren", w = 2 },
})
add("jovial", "farewell", "acts", {
    { "hace como que llora y agita un pañuelo invisible hacia {target}", nil, "selfundead", "hand face" },
    { "se aleja de puntillas diciendo adiós con los dedos a {target}", nil, "mounted selftauren", "hand body gone", mute = true },
    { "amaga con irse tres veces antes de despedirse por fin de {target}", nil, nil, "body" },
    { "imita las trompetas de una gran despedida y saluda a {target}", nil, nil, "voice hand" },
    { "se enreda a propósito en la capa al decir adiós con la mano a {target}", "cloak", "mounted", "hand body", w = 2 },
    { "se baja el casco sobre los ojos y dice adiós a una pared como si fuera {target}", "helmet inn", "mounted", "head voice", w = 2 },
    { "chapotea en un charco mientras agita la mano para despedir a {target}", "rain outdoors", "mounted", "hand body", w = 3 },
    { "hace a {target} desde la silla una reverencia de despedida tan exagerada que casi se cae", "mounted", "npc", "body", w = 2 },
})
add("jovial", "farewell", "speech", {
    { "¡Me marcho! Intenta sobrevivir al disgusto.", nil, nil },
    { "¡Pórtate mal con moderación!" },
    { "¡Adiós, y que no te pique nada!" },
    { "¡Si me echas de menos, imagíname haciendo el ridículo!", nil, "npc" },
    { "¡[Encantado|Encantada] de conocerte! Bueno, [encantadísimo|encantadísima].", "stranger", nil, w = 3 },
    { "¡Que la lluvia te caiga justo al lado!", "rain", nil, w = 2 },
    { "¡Hasta otra, inseparable! Que ya me separo.", "companion", nil, w = 3 },
    { "¡Que la mañana te trate con mimo!", "morning", nil, w = 2 },
})

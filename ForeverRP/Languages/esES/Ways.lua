local _, FRP = ...

-- Spanish: the ways of a class (Ways.lua). A witness tells of the character (legend), a private journal (note), what is said to someone just
-- greeted, about oneself (say: rough, polite), what one does alone (alone: think, tend), and the pages of the day one takes a way or changes it.
-- Nothing here names a talent, a number or the class; the way is felt, not named. No address to the other: no tu, no usted.
FRP.addLanguage("es", { ways = {
    taken = {
        noble = {
            "Hoy he hallado el camino que quiero seguir en mi oficio, y lo anoto con calma.",
            "Por fin sé hacia dónde me inclino. Me alegra haberlo visto con claridad.",
            "Tras muchas dudas, hoy he reconocido mi senda y la tomo de buen grado.",
            "Esto es lo mío. Lo sé con certeza serena y pienso honrarlo.",
        },
        rough = {
            "Pues ya lo tengo claro: esto es lo mío y punto.",
            "Por fin he visto por dónde tirar. Mira que he tardado.",
            "Llevaba tiempo dándole vueltas y hoy, de golpe, lo he visto claro.",
            "Se acabó lo de ir probando. Ya sé para qué valgo.",
        },
        mysterious = {
            "Algo ha encajado en su sitio sin que yo lo empujara.",
            "Una voz muy queda señalaba este camino. Hoy le he hecho caso.",
            "Al mirar atrás veo que mis pasos ya venían hacia aquí. Hoy lo he entendido.",
            "Las señales estaban ahí desde el principio. Por fin he sabido leerlas.",
        },
        jovial = {
            "¡Mira tú por dónde, he dado con lo mío! Y sin mapa.",
            "Tanto dar vueltas y lo mío estaba delante de mis narices.",
            "¡Anotado queda! Ya puedo dejar de probarlo todo.",
            "Resulta que algo se me da bien de verdad. ¡Quién lo iba a decir!",
        },
    },
    changed = {
        noble = {
            "Hasta ahora seguía otra senda. Hoy he decidido tomar una nueva.",
            "Mi manera de ejercer el oficio ha cambiado, y lo dejo escrito aquí.",
            "Dejo con respeto el camino que llevaba. El nuevo me pide aprender de nuevo.",
            "No ejerzo ya mi oficio como antes. Acepto el cambio y lo que traiga.",
        },
        rough = {
            "Pues ya no tiro por donde tiraba. Toca otra cosa.",
            "Tanto tiempo con lo mismo y mira: he cambiado de vereda.",
            "He cambiado de rumbo. Ya veremos adónde me lleva.",
            "Lo de antes no estaba mal, pero esto me tira más.",
        },
        mysterious = {
            "Había una puerta que antes no veía. Ya he cruzado el umbral.",
            "Lo que antes me llamaba ha callado. Ahora me llama otra voz.",
            "Mis pasos han torcido hacia otro lado, y no sé quién de los dos decidió.",
            "La senda se ha partido en dos y he dejado atrás la conocida.",
        },
        jovial = {
            "¡Cambio de rumbo a medio camino! Ni yo me lo esperaba.",
            "Antes iba por un lado y ahora por otro. Perderme, lo que se dice perderme, todavía no.",
            "He cambiado de maneras como quien cambia de botas: de momento, aprietan un poco.",
            "Camino nuevo, líos nuevos. Que vengan, que ya me apaño.",
        },
    },
    arms = {
        legend = {
            "Trabaja el arma como otros la caligrafía: cada trazo en su sitio y ninguno de más.",
            "Con la postura es de una terquedad sin remedio: la corrige una y otra vez hasta que queda a su gusto.",
        },
        note = {
            "Repito el mismo corte hasta que sale solo. Solo entonces lo doy por aprendido.",
            "Un golpe con prisa es un golpe mal dado. Primero los pies, después el brazo.",
            "Todavía me falla la muñeca cuando me canso. Ahí es donde tengo que trabajar.",
            "La disciplina pesa menos que el arrepentimiento. Por eso no me salto la práctica.",
        },
        say = {
            { "El brazo se cansa, pero la buena postura aguanta.", "Con una buena postura, el brazo aguanta mucho más." },
            { "Yo al arma la respeto, y por eso la practico.", "Tengo respeto a las armas, y por eso no dejo de practicar." },
            { "Más vale un tajo limpio que diez a lo loco.", "Prefiero un solo golpe preciso a diez dados sin pensar." },
        },
        alone = {
            think = {
                { "pasa despacio la piedra de afilar por el filo del arma", "weapon", nil, "hand eyes" },
                { "corrige la postura de los pies y ensaya el mismo giro de muñeca", nil, "selftauren", "body hand" },
            },
            tend = { { "limpia el arma con un trapo sin dejar un rincón", "weapon", nil, "hand" } },
        },
        toward = {
            greet = {
                { "endereza la espalda y saluda a {target} con la mano", nil, "mounted", "body hand" },
                { "planta bien los pies y saluda a {target} con un cabeceo firme", nil, "mounted selftauren", "body head" },
            },
            battle = {
                { "estrecha con fuerza el antebrazo de {target} para darle ánimo", nil, "mounted outofreach", "hand contact" },
            },
        },
    },
    fury = {
        legend = {
            "Cuando se enciende no mide nada: primero va el golpe y luego las cuentas.",
            "No sabe hacer nada a medias: ríe a carcajadas y se enfada con todo el cuerpo.",
        },
        note = {
            "Cuando la rabia sube ya no intento sujetarla. Le señalo hacia dónde ir.",
            "No sirvo para la cautela, y he dejado de fingir que sí.",
            "Después del arrebato llega un silencio enorme. Ahí es cuando mejor me conozco.",
            "Salto antes de pensar. Las disculpas, si tocan, vienen luego.",
        },
        say = {
            { "¡Yo a medias no hago ni la siesta!", "No sé hacer las cosas a medias, lo reconozco." },
            { "Cuando me enciendo, no hay quien me pare.", "Si algo me enciende, me cuesta muchísimo contenerme." },
            { "Lo mío es ir de frente y con todo.", "Suelo ir de frente y sin reservarme nada." },
        },
        alone = {
            think = {
                { "aprieta los puños hasta que crujen los nudillos", nil, nil, "hand" },
                { "descarga una patada contra el suelo y resopla entre dientes", nil, "selfundead", "body face" },
            },
            tend = { { "se aprieta las ataduras de la ropa a tirones", nil, nil, "hand body" } },
        },
        toward = {
            greet = {
                { "alza la mano con brío para saludar a {target}", nil, nil, "hand" },
                { "saluda a {target} con un cabeceo enérgico", nil, nil, "head" },
            },
            battle = {
                { "alza el puño junto a {target} con una sonrisa de puro arrojo", nil, nil, "hand face" },
            },
        },
    },
    bulwark = {
        legend = {
            "Donde haya que aguantar, ahí planta los pies, y no hay quien {lo|la} mueva.",
            "Se pone delante sin que nadie se lo pida, como si los golpes fueran cosa suya.",
        },
        note = {
            "Lo que pesa de verdad no es el escudo, sino pensar en quien pueda quedar detrás.",
            "Prefiero el moratón en mi piel antes que en la de otro.",
            "Aguantar no luce nada. Nadie canta al muro, y está bien así.",
            "Me duelen los hombros de cargar con lo de otros. No sabría vivir de otra manera.",
        },
        say = {
            { "De aquí no me muevo ni a empujones.", "No pienso ceder ni un paso, cueste lo que cueste." },
            { "Los palos, para mí, que ya tengo callo.", "Si alguien ha de recibir el golpe, mejor que sea yo." },
            { "Espaldas anchas y cabeza dura, eso es lo mío.", "Dicen que soy como un muro, y no me disgusta." },
        },
        alone = {
            think = {
                { "levanta el escudo y lo asienta delante del pecho", "shield", nil, "hand body" },
                { "separa los pies y reparte el peso como para resistir un empujón", nil, "selftauren", "body" },
            },
            tend = { { "ajusta una a una las correas del escudo", "shield", nil, "hand eyes" } },
        },
        toward = {
            greet = {
                { "se hace a un lado para dejar sitio a {target} y saluda con la mano", nil, "mounted", "body hand" },
                { "saluda a {target} dándose con el puño en el pecho", nil, nil, "hand body" },
            },
            battle = {
                { "se planta entre {target} y el peligro", nil, "mounted", "body" },
            },
        },
    },
    light = {
        legend = {
            "Se arrodilla junto a quien sufre sin preguntar quién es ni qué ha hecho.",
            "Habla bajo y con calma, y hasta los más asustados parecen respirar mejor a su lado.",
        },
        note = {
            "La Luz no pregunta quién merece sanar, y a mí no me toca preguntarlo.",
            "Ver que alguien vuelve a respirar tranquilo me paga de sobra. Las gracias no hacen falta.",
            "No siempre basta con sanar la herida. El miedo tarda más en cerrarse.",
            "La Luz no me ahorra el cansancio, pero me da razones para levantarme.",
        },
        say = {
            { "Quien anda herido no tiene de qué avergonzarse.", "Nadie debería avergonzarse de estar herido." },
            { "La Luz calienta hasta al más cabezota.", "La Luz alcanza incluso a quien no la busca." },
            { "Primero la calma, y luego las vendas.", "Antes que nada conviene la calma; la cura viene después." },
        },
        alone = {
            think = {
                { "vuelve las palmas hacia arriba y las contempla en silencio", nil, nil, "hand eyes" },
                { "se lleva una mano al pecho y musita unas palabras de consuelo", nil, nil, "hand voice" },
            },
            tend = { { "se frota los dedos doloridos uno por uno", nil, nil, "hand" } },
        },
        toward = {
            greet = {
                { "lleva la mano abierta al pecho e inclina un poco el cuerpo ante {target}", nil, nil, "hand body" },
                { "sonríe a {target} y alza la mano como quien bendice el encuentro", nil, nil, "face hand" },
            },
            battle = {
                { "entrelaza las manos y respira hondo al lado de {target}", nil, "selftauren selfundead", "hand body" },
            },
        },
    },
    aegis = {
        legend = {
            "Se coloca siempre entre el peligro y los demás, con tal naturalidad que ni lo parece.",
            "Duerme con un ojo abierto para que otros puedan cerrar los dos.",
        },
        note = {
            "Nadie me ha pedido que vigile, y vigilo igual. Me sale solo.",
            "Protegerse es fácil; lo difícil es cubrir al de al lado sin descuidar la propia guardia.",
            "A veces temo no llegar a tiempo. Ese miedo me mantiene alerta.",
            "Los días en calma son mi mejor paga, aunque nadie sepa quién los guardó.",
        },
        say = {
            { "Antes de tocar a nadie, que pasen por encima de mí.", "Quien quiera hacer daño tendrá que vérselas antes conmigo." },
            { "Yo vigilo; descansar, descanse quien pueda.", "Prefiero montar guardia a dormir con la duda." },
            { "Ponerme en medio es lo mío, y tan a gusto.", "Mi sitio está entre el peligro y los demás." },
        },
        alone = {
            think = {
                { "mira con atención a un lado y a otro como quien monta guardia", nil, nil, "eyes head" },
                { "alza el escudo a la altura del mentón y atisba por encima del borde", "shield", nil, "hand eyes" },
            },
            tend = { { "revisa uno por uno los cierres de su atuendo y los aprieta bien", nil, nil, "hand" } },
        },
        toward = {
            greet = {
                { "cede el paso a {target} con una cortés inclinación", nil, "mounted", "body" },
                { "muestra a {target} la palma abierta en señal de bienvenida", nil, nil, "hand" },
            },
            battle = {
                { "se sitúa a la par de {target} para cubrirle el costado", nil, "mounted", "body" },
            },
        },
    },
    retribution = {
        legend = {
            "No soporta el abuso: basta con que alguien humille a un débil para que se le mude el semblante.",
            "Habla de la justicia con tal ardor que más de un bribón prefiere esfumarse.",
        },
        note = {
            "Quien se ensaña con un indefenso tendrá que responder. De eso me ocupo yo.",
            "Vigilo mi ira. La justicia se me puede volver venganza si me descuido.",
            "Hay agravios que no se me olvidan, aunque el agraviado los haya olvidado ya.",
            "No me basta con lamentar el mal. Quiero enmendarlo con mis manos.",
        },
        say = {
            { "El que la hace la paga, y yo llevo la cuenta.", "Toda fechoría merece respuesta, a mi entender." },
            { "Con los abusones no tengo paciencia ninguna.", "No tolero que se abuse de quien no puede defenderse." },
            { "La justicia cojea, así que yo le echo una mano.", "Si la justicia tarda, procuro salir a su encuentro." },
        },
        alone = {
            think = {
                { "alza la barbilla y entorna los ojos como quien dicta sentencia", nil, nil, "face eyes" },
                { "sostiene el arma en alto un instante como si hiciera un juramento", "weapon", nil, "hand" },
            },
            tend = { { "bruñe el metal del arma hasta que no queda mancha", "weapon", nil, "hand eyes" } },
        },
        toward = {
            greet = {
                { "se cuadra y saluda a {target} con la barbilla alta", nil, nil, "head body" },
                { "da un taconazo y saluda a {target} con toda formalidad", nil, "mounted selftauren", "body" },
            },
            battle = {
                { "aprieta la mandíbula y asiente con firmeza mirando a {target}", nil, nil, "head face eyes" },
            },
        },
    },
    beasts = {
        legend = {
            "Entiende a las bestias mejor que a las personas, o eso dicen quienes {lo|la} conocen.",
            "Los perros desconfiados acaban tumbándose a sus pies sin que mueva un dedo.",
        },
        note = {
            "Un animal que confía en uno no se compra: se gana con paciencia.",
            "Las bestias no mienten: las orejas, el lomo y la cola lo dicen todo.",
            "A veces me entiendo mejor con un gruñido que con un discurso.",
            "Entre animales nadie me pide explicaciones. Qué descanso.",
        },
        say = {
            { "Con las bestias me entiendo; con la gente, voy tirando.", "Confieso que me entiendo mejor con los animales." },
            { "Un buen animal no vende a nadie por cuatro monedas.", "Un animal leal vale más que cualquier promesa." },
            { "En silencio se oye lo que dicen los bichos.", "Quien sabe callar oye muchísimo de los animales." },
        },
        alone = {
            think = {
                { "silba por lo bajo una llamada de dos notas", nil, nil, "voice face" },
                { "olfatea el viento y aguza el oído igual que un sabueso", "outdoors", nil, "head" },
            },
            tend = { { "se quita de la capa los pelos de animal uno a uno", "cloak", nil, "hand" } },
        },
        toward = {
            greet = {
                { "imita bajito el trino de un pájaro para saludar a {target}", nil, nil, "voice" },
                { "se inclina un poco y saluda a {target} con una sonrisa tranquila", nil, "mounted", "body face" },
            },
            battle = {
                { "da a {target} una palmada tranquila en el hombro", nil, "mounted outofreach", "hand contact" },
            },
        },
    },
    marksman = {
        legend = {
            "Puede pasarse media mañana sin pestañear, y cuando al fin tira no le hace falta repetir.",
            "Ve lo que otros no alcanzan a ver, y lo mide todo en pasos antes de decir palabra.",
        },
        note = {
            "Espero a que la mano se aquiete. El tiro sale cuando dejo de empujarlo.",
            "Cuando fallo casi nunca es del ojo, sino de la impaciencia.",
            "Me gusta el silencio antes del tiro, porque ahí se decide todo.",
            "Calculo distancias sin querer, hasta de la mesa a la puerta.",
        },
        say = {
            { "Yo apunto mucho y gasto poco.", "Me tomo mi tiempo para no malgastar ningún disparo." },
            { "El ojo lo tengo fino; la prisa, ninguna.", "No me apresuro: prefiero asegurar el blanco." },
            { "Si me tiembla la mano, no tiro y ya está.", "Cuando la mano no me acompaña, prefiero esperar." },
        },
        alone = {
            think = {
                { "entorna un ojo y mide la distancia hasta un punto lejano", nil, nil, "eyes" },
                { "contiene el aliento y apunta con el arma a una marca imaginaria", "weapon", "selfundead", "hand body" },
            },
            tend = { { "revisa a contraluz cada pieza del arma", "weapon", nil, "hand eyes" } },
        },
        toward = {
            greet = {
                { "se lleva dos dedos a la ceja para saludar a {target}", nil, nil, "hand" },
                { "entorna los ojos con simpatía y alza la mano hacia {target}", nil, nil, "eyes hand" },
            },
            battle = {
                { "indica a {target} con un gesto que le guardará las espaldas", nil, nil, "hand" },
            },
        },
    },
    survival = {
        legend = {
            "Saca cobijo y cena de un pedregal donde cualquiera se daría por perdido.",
            "Lee el suelo como otros leen una carta, y rara vez se equivoca de rastro.",
        },
        note = {
            "Hay que saber leer el suelo: una rama rota dice más que un mapa.",
            "Con un cordel, un cuchillo y paciencia me apaño casi en cualquier parte.",
            "Armar una trampa es pensar como quien va a caer en ella.",
            "El monte no perdona descuidos, pero avisa. Solo hay que hacerle caso.",
        },
        say = {
            { "Con un cordel ya me busco yo la cena.", "Con muy poco se sale adelante, si se sabe cómo." },
            { "Antes de pisar, miro dónde piso.", "Suelo mirar bien el suelo antes de dar un paso." },
            { "Más vale maña que fuerza cuando aprieta el hambre.", "En el monte, el ingenio me sirve más que la fuerza." },
        },
        alone = {
            think = {
                { "agacha la cabeza y estudia el suelo buscando huellas frescas", nil, "mounted", "eyes body" },
                { "anuda un cordel en un lazo corredizo y prueba el tirón", nil, nil, "hand" },
            },
            tend = { { "remienda con hilo fuerte un roto de la capa", "cloak", nil, "hand" } },
        },
        toward = {
            greet = {
                { "se sacude el polvo de la mano y saluda a {target}", nil, nil, "hand" },
                { "se vuelve hacia {target} con una sonrisa franca", nil, nil, "body face" },
            },
            battle = {
                { "señala a {target} el terreno más seguro donde pisar", nil, nil, "hand" },
            },
        },
    },
    assassin = {
        legend = {
            "Puede aguardar horas sin mudar el gesto, y eso inquieta más que cualquier amenaza.",
            "Trata sus frascos con un mimo que pone los pelos de punta.",
        },
        note = {
            "Una gota de más estropea el veneno tanto como una de menos.",
            "Prefiero esperar toda la noche a precipitarme un solo instante.",
            "Miro las manos antes que las caras. Las caras mienten mejor.",
            "Etiqueto cada frasco con letra clara. Una confusión sería la última.",
        },
        say = {
            { "Yo no tengo prisa, y eso juega a mi favor.", "La paciencia es, en mi caso, la mejor herramienta." },
            { "Yo miro mucho y hablo poco.", "Suelo observar con calma antes de dar cualquier paso." },
            { "De lo que llevo en los frascos, ni media palabra.", "Sobre el contenido de mis frascos prefiero guardar reserva." },
        },
        alone = {
            think = {
                { "mira al trasluz un frasquito y lo agita con cuidado", nil, nil, "hand eyes" },
                { "hace rodar una moneda por los nudillos sin el menor ruido", nil, nil, "hand" },
            },
            tend = { { "limpia la hoja de la daga y la devuelve a su vaina", "dagger", nil, "hand" } },
        },
        toward = {
            greet = {
                { "hace a {target} una leve seña con la cabeza", nil, nil, "head" },
                { "se inclina con elegancia ante {target} y sonríe de medio lado", nil, "mounted", "body face" },
            },
            battle = {
                { "guiña un ojo a {target} con aire cómplice", nil, nil, "eyes face" },
            },
        },
    },
    combat = {
        legend = {
            "Entra en la refriega con media sonrisa, como quien llega tarde a una fiesta.",
            "Tiene la mano más rápida que la lengua, que ya es decir.",
        },
        note = {
            "En plena pelea todo se vuelve sencillo. Es fuera de ella donde me enredo.",
            "Antes de meterme en una pelea miro dónde está la salida, por si acaso.",
            "El miedo aparece, claro. El truco está en moverme antes de que opine.",
            "Lo de no bajar la guardia se aprende a las malas. No quiero repetir la lección.",
        },
        say = {
            { "Si hay jaleo, no me escondo.", "No acostumbro a rehuir una pelea cuando se presenta." },
            { "Manos rápidas y lengua suelta, no tengo más.", "Tengo las manos ágiles y, me temo, la lengua también." },
            { "[Quieto|Quieta] me aburro, y cuando me aburro la lío.", "La quietud no es lo mío; enseguida busco movimiento." },
        },
        alone = {
            think = {
                { "hace bailar la daga entre los dedos sin mirarla", "dagger", nil, "hand" },
                { "rota los hombros y estira el cuello con una sonrisa torcida", nil, nil, "body face" },
            },
            tend = { { "se ajusta el cinturón con dos tirones secos", "belt", nil, "hand" } },
        },
        toward = {
            greet = {
                { "saluda a {target} de pasada con una sonrisa despreocupada", nil, nil, "hand face" },
                { "dibuja una floritura ágil con la mano para saludar a {target}", nil, nil, "hand" },
            },
            battle = {
                { "sacude las muñecas para soltarlas y sonríe a {target}", nil, nil, "hand face" },
            },
        },
    },
    subtlety = {
        legend = {
            "Está en una sala y nadie sabría decir desde cuándo.",
            "Camina sobre tarima vieja sin arrancarle un solo crujido.",
        },
        note = {
            "Ver sin que me vean me tranquiliza. Desde el rincón se entiende todo.",
            "Dejo las cosas tal como estaban, para que nadie note que he pasado.",
            "El silencio no me cae del cielo: lo fabrico paso a paso.",
            "Tanto esconderme tiene un precio: a veces nadie me echa en falta.",
        },
        say = {
            { "Si no me ven, mejor que mejor.", "Prefiero, si es posible, pasar [desapercibido|desapercibida]." },
            { "Hablo bajito, que las paredes tienen orejas.", "Acostumbro a hablar en voz baja; nunca se sabe quién escucha." },
            { "El rincón oscuro es el mejor asiento de la casa.", "Siempre escojo el sitio donde menos se repara en mí." },
        },
        alone = {
            think = {
                { "se desliza hacia un lado sin hacer el menor ruido", nil, "mounted", "body" },
                { "baja la capucha sobre los ojos y vigila desde la sombra", "hood", nil, "head eyes" },
            },
            tend = { { "se sacude de la ropa cualquier cosa que pueda tintinear", nil, nil, "hand body" } },
        },
        toward = {
            greet = {
                { "apenas mueve los dedos para saludar a {target}", nil, nil, "hand" },
                { "dedica a {target} una reverencia apenas esbozada", nil, "mounted", "body" },
            },
            battle = {
                { "se lleva un dedo a los labios e indica a {target} que irán a una", nil, nil, "hand face" },
            },
        },
    },
    discipline = {
        legend = {
            "No pierde la compostura ni cuando todo se tuerce alrededor.",
            "Escucha hasta el final antes de responder, y responde con las ideas en fila.",
        },
        note = {
            "Ordeno mis pensamientos cada mañana, o acaban mandando ellos en mí.",
            "El enfado llega igual que antes. Lo que ha cambiado es que le hago esperar.",
            "Para resguardar a otros necesito primero tener firme mi propio ánimo.",
            "Dominarme no es cosa que se logre una vez. Hay que ganarlo cada día.",
        },
        say = {
            { "Primero cuento hasta diez y luego contesto.", "Procuro pensarlo dos veces antes de dar una respuesta." },
            { "Cabeza en orden, y lo demás ya vendrá.", "Con la mente en orden, lo demás se vuelve llevadero." },
            { "El genio lo tengo, pero atado corto.", "Tengo mi carácter, aunque procuro gobernarlo." },
        },
        alone = {
            think = {
                { "entrelaza las manos y respira muy despacio con los ojos cerrados", nil, "selfundead", "hand eyes" },
                { "enumera algo en silencio contando con los dedos", nil, nil, "hand head" },
            },
            tend = { { "alisa las arrugas de la ropa y remete cada pliegue", nil, nil, "hand body" } },
        },
        toward = {
            greet = {
                { "cierra los ojos un instante y saluda a {target} con serenidad", nil, nil, "eyes hand" },
                { "cruza las manos sobre el pecho y saluda a {target} sin prisa", nil, nil, "hand body" },
            },
            battle = {
                { "posa una mano firme en el brazo de {target} para infundirle aplomo", nil, "mounted outofreach", "hand contact" },
            },
        },
    },
    holy = {
        legend = {
            "Acompaña a los que lloran sin decir apenas nada, y no se marcha hasta que amaina.",
            "Reza con palabras tan sencillas que hasta un niño podría repetirlas.",
        },
        note = {
            "Consolar a alguien no exige palabras bonitas; basta con estar.",
            "Rezo las mismas palabras de siempre, y cada vez me responden de otro modo.",
            "También mi fe flaquea algunas noches. Sigo rezando hasta que vuelve.",
            "La esperanza es lo único que puedo repartir sin que se me acabe.",
        },
        say = {
            { "Un rezo no pesa y abriga mucho.", "La fe brinda consuelo, aun cuando no lo parezca." },
            { "Si hay penas, aquí hay orejas.", "Para quien arrastre una pena, sé escuchar." },
            { "Las heridas piden tiempo, y compañía.", "El tiempo cura mejor cuando alguien acompaña." },
        },
        alone = {
            think = {
                { "cierra los ojos y murmura una oración corta y sin prisa", nil, nil, "voice eyes" },
                { "junta las manos e inclina la cabeza en recogimiento", nil, nil, "hand head" },
            },
            tend = { { "se lava las manos con esmero y las seca dedo a dedo", nil, nil, "hand" } },
        },
        toward = {
            greet = {
                { "hace a {target} un gesto de bienvenida con el brazo", nil, nil, "hand" },
                { "recibe a {target} con el rostro iluminado", nil, nil, "face" },
            },
            battle = {
                { "promete a {target} con la mirada que velará por su vida", nil, nil, "eyes" },
            },
        },
    },
    shadow = {
        legend = {
            "Cuando habla en susurros, más de uno quisiera no haberlo oído.",
            "Ha mirado donde otros que rezan apartan la vista, y se le nota.",
        },
        note = {
            "A veces oigo voces cuando intento dormir, y no sé si son mías.",
            "La fe tiene un envés que no se predica. Yo lo he tocado.",
            "Una mente es una casa con la puerta mal cerrada. Me cuido de no olvidar la mía.",
            "Lo oscuro no me asusta tanto como la facilidad con que lo entiendo.",
        },
        say = {
            { "Hay cosas que mejor ni nombrarlas en voz alta.", "Ciertas cosas solo conviene decirlas en voz baja." },
            { "Mi fe tiene sótano, y yo bajo a menudo.", "Mi fe tiene rincones que pocos querrían visitar." },
            { "La sombra también enseña, si hay quien la oiga.", "También de la oscuridad se aprende, si se la escucha." },
        },
        alone = {
            think = {
                { "ladea la cabeza como si alguien le hablara al oído", nil, nil, "head" },
                { "susurra una frase que no llega a sonar del todo", nil, nil, "voice" },
            },
            tend = { { "encoge los hombros bajo la ropa como si le rozara un frío antiguo", nil, nil, "body" } },
        },
        toward = {
            greet = {
                { "dedica a {target} una sonrisa tenue y enigmática", nil, nil, "face" },
                { "ladea la cabeza al saludar a {target} como si escuchara algo lejano", nil, nil, "head" },
            },
            battle = {
                { "se coloca junto a {target} y asiente despacio", nil, "mounted", "body head" },
            },
        },
    },
    elements = {
        legend = {
            "Cuando se avecina tormenta levanta la cara al cielo como quien saluda a una amiga.",
            "Habla del fuego y de la tierra como de parientes con mal genio.",
        },
        note = {
            "Los elementos no obedecen. Se les pide, y a veces conceden.",
            "Escucho el viento antes de tomar una decisión importante.",
            "La tierra aguanta sin quejarse, y yo intento aprender de ella.",
            "Las tormentas me gustan porque no piden permiso a nadie.",
        },
        say = {
            { "El rayo no avisa, y yo tampoco mucho.", "El rayo no pide permiso, y a veces yo tampoco." },
            { "Yo al viento le hablo, y hay días que contesta.", "Suelo hablar con el viento, y en ocasiones responde." },
            { "Con el fuego, respeto; con la tierra, confianza.", "Trato al fuego con respeto y me fío de la tierra." },
        },
        alone = {
            think = {
                { "alza el rostro para sentir de dónde sopla el viento", "outdoors", nil, "head face" },
                { "extiende la mano hacia el suelo y aguarda como quien toma un pulso", nil, "mounted", "hand body" },
            },
            tend = { { "se sacude la ceniza y el polvo de la ropa", nil, nil, "hand body" } },
        },
        toward = {
            greet = {
                { "saluda a {target} con el brazo extendido y los pies bien asentados", nil, "mounted selftauren", "body hand" },
                { "deja que una chispa salte entre dos dedos al saludar a {target}", nil, nil, "hand" },
            },
            battle = {
                { "apoya la mano en el suelo junto a {target} como quien pide fuerzas a la tierra", nil, "mounted", "hand body" },
            },
        },
    },
    enhancement = {
        legend = {
            "Pelea pegado al adversario, y cada golpe suyo parece traer un trueno detrás.",
            "No aguarda la tormenta desde lejos: se mete en ella con los puños por delante.",
        },
        note = {
            "De cerca es como mejor siento la fuerza de los elementos recorrerme el brazo.",
            "Si me quedo [quieto|quieta] se me duerme la chispa. Necesito moverme.",
            "La tierra me afirma los pies y el viento me suelta las manos. Entre ambos peleo.",
            "Después de pelear me hormiguean los dedos un buen rato.",
        },
        say = {
            { "A mí, cerquita, que de lejos me aburro.", "Me desenvuelvo mejor en las distancias cortas." },
            { "Puño firme y una chispa, no pido más.", "Me bastan un buen brazo y la fuerza de los elementos." },
            { "El viento me empuja y yo me dejo.", "Cuando el viento empuja, procuro seguirlo." },
        },
        alone = {
            think = {
                { "lanza un par de golpes cortos al aire y cambia de pie", nil, "mounted", "hand body" },
                { "hace girar el arma en la mano como si midiera su peso", "weapon", nil, "hand" },
            },
            tend = { { "abre y cierra los puños para desentumecer los dedos", nil, nil, "hand" } },
        },
        toward = {
            greet = {
                { "saluda a {target} con un movimiento corto y seguro del brazo", nil, nil, "hand body" },
                { "saluda a {target} con la palma en alto y una sonrisa ancha", nil, nil, "hand face" },
            },
            battle = {
                { "choca de buen humor su hombro contra el de {target}", nil, "mounted outofreach", "body contact" },
            },
        },
    },
    waters = {
        legend = {
            "Con su sola presencia se calman los ánimos, como cuando cesa el oleaje.",
            "Sabe esperar como sube la marea: sin ruido y sin dejar nada fuera.",
        },
        note = {
            "El agua rodea la piedra en vez de reñir con ella. Ojalá me saliera siempre.",
            "El rumor de un arroyo me ordena las penas mejor que cualquier consejo.",
            "Curar se parece a regar: poco a poco, y volviendo al día siguiente.",
            "Cargo con los males que alivio más de lo que dejo ver. Luego dejo que se los lleve la corriente.",
        },
        say = {
            { "El agua se cuela por todas partes, y sin prisas.", "El agua, con calma, siempre acaba hallando paso." },
            { "Un buen trago fresco quita muchos males.", "Un poco de agua fresca alivia más de lo que se cree." },
            { "No me peleo con la corriente, que gana ella.", "Prefiero acompañar la corriente antes que luchar contra ella." },
        },
        alone = {
            think = {
                { "mece las manos despacio al compás de una marea imaginaria", nil, nil, "hand" },
                { "tararea algo lento que suena a lluvia mansa", nil, nil, "voice" },
            },
            tend = { { "se refresca la cara con un poco de agua y suspira", nil, "selfundead", "hand face" } },
        },
        toward = {
            greet = {
                { "saluda a {target} con un ademán lento y suave", nil, nil, "hand" },
                { "saluda a {target} ahuecando las manos como quien ofrece agua", nil, nil, "hand" },
            },
            battle = {
                { "respira despacio junto a {target} para contagiarle la calma", nil, "selftauren selfundead", "body" },
            },
        },
    },
    arcane = {
        legend = {
            "Responde a una pregunta sencilla con tres más difíciles, y las disfruta.",
            "Se enfrasca de tal modo en sus cálculos que podría caerse el techo sin que levantara la vista.",
        },
        note = {
            "Cada respuesta me abre dos preguntas. No tengo intención de quejarme.",
            "Anoto las fórmulas con cuidado; un error pequeño cambia todo el resultado.",
            "La magia tiene una gramática. Todavía tropiezo con ella más de lo que quisiera.",
            "Me acuesto con un problema y a veces despierto con la solución.",
        },
        say = {
            { "Todo se aprende hincando los codos.", "Con estudio y paciencia, casi todo se comprende." },
            { "Lo que no entiendo me quita el sueño.", "Confieso que lo inexplicable me atrae sobremanera." },
            { "Un hechizo sin teoría es un petardo.", "A mi juicio, sin teoría no hay buen conjuro." },
        },
        alone = {
            think = {
                { "traza en el aire una figura con el dedo y la corrige", nil, nil, "hand" },
                { "murmura una fórmula y frunce el ceño antes de empezarla de nuevo", nil, nil, "voice face" },
            },
            tend = { { "se limpia una mancha de tinta de los dedos", nil, nil, "hand" } },
        },
        toward = {
            greet = {
                { "alza el índice en un saludo preciso a {target}", nil, nil, "hand" },
                { "saluda a {target} haciendo girar un hilo de luz entre los dedos", nil, nil, "hand" },
            },
            battle = {
                { "traza en el aire junto a {target} un esquema de lo que se avecina", nil, nil, "hand" },
            },
        },
    },
    fire = {
        legend = {
            "Con la llama se impacienta: siempre quiere más calor, más luz, y cuanto antes.",
            "Se acalora por cualquier cosa, y cuando pasa conviene apartar los papeles.",
        },
        note = {
            "Esperar me quema por dentro, y no siempre es una forma de hablar.",
            "Una llama obedece mientras la miro. En cuanto me distraigo, hace de las suyas.",
            "El fuego no admite medias respuestas. Prende o no prende.",
            "El fuego me gusta porque muestra al instante lo que he hecho.",
        },
        say = {
            { "¡Si hay que hacerlo, que sea ya!", "No soy [amigo|amiga] de las esperas, lo admito." },
            { "Con un buen fuego se arregla casi todo.", "Pocas cosas resisten a un fuego bien dirigido." },
            { "Genio de chispa, qué le voy a hacer.", "Tengo el genio vivo; procuro que no prenda nada." },
        },
        alone = {
            think = {
                { "chasquea los dedos una y otra vez como quien busca la chispa", nil, nil, "hand" },
                { "tamborilea con los dedos sin poder estarse [quieto|quieta]", nil, nil, "hand body" },
            },
            tend = { { "sacude el hollín de las mangas a manotazos", nil, nil, "hand body" } },
        },
        toward = {
            greet = {
                { "agita el brazo entero para saludar a {target}", nil, nil, "hand body" },
                { "chasquea los dedos con alegría para saludar a {target}", nil, nil, "hand" },
            },
            battle = {
                { "desentumece los hombros junto a {target} con ganas de que empiece la pelea", nil, nil, "body" },
            },
        },
    },
    frost = {
        legend = {
            "No alza la voz ni en el peor momento, y esa calma a veces hiela.",
            "Antes de decidir se queda como la escarcha, sin un gesto, y luego acierta de pleno.",
        },
        note = {
            "La cabeza fría me ha ahorrado muchas tonterías. No todas.",
            "Mientras los demás se precipitan, miro dónde va a resbalar cada cual.",
            "Me toman por distante. Por dentro siento lo mismo, solo que más despacio.",
            "El hielo no destruye: detiene. Y en esa pausa cabe pensar.",
        },
        say = {
            { "Calma, que con prisas sale todo torcido.", "Conviene no precipitarse; rara vez sale bien." },
            { "El frío despeja la mollera.", "Un poco de frío aclara mucho las ideas." },
            { "A mí los berridos no me descongelan.", "Los gritos no suelen alterar mi ánimo." },
        },
        alone = {
            think = {
                { "sopla despacio y observa el vaho que forma su aliento", "cold", "selfundead", "face eyes" },
                { "permanece inmóvil con la mirada clara y distante", nil, nil, "body eyes" },
            },
            tend = { { "se frota las manos para devolverles el calor", nil, nil, "hand" } },
        },
        toward = {
            greet = {
                { "alza la palma sin prisa para saludar a {target}", nil, nil, "hand" },
                { "saluda a {target} con un cabeceo sereno", nil, nil, "head" },
            },
            battle = {
                { "se queda inmóvil junto a {target} con la respiración lenta", nil, "mounted selftauren selfundead", "body" },
            },
        },
    },
    affliction = {
        legend = {
            "Sus maldiciones no corren, pero tampoco se cansan.",
            "No devuelve un agravio en el momento: lo deja madurar, y eso es peor.",
        },
        note = {
            "No hace falta golpear para que algo se rompa.",
            "La podredumbre tiene su calendario. Aprendo a leerlo.",
            "Guardo cada rencor en su sitio. Algunos han echado raíces.",
            "Lo más difícil es no mirar antes de tiempo si ya ha prendido.",
        },
        say = {
            { "Todo se pudre, es cuestión de esperar.", "A su debido tiempo, todo acaba por marchitarse." },
            { "Yo las cuentas las cobro despacito.", "No olvido un agravio, aunque tarde en responder." },
            { "Lo que empieza en picor, acaba en llaga.", "Los males pequeños, con tiempo, se vuelven grandes." },
        },
        alone = {
            think = {
                { "cuenta días con los dedos sin decir de qué", nil, nil, "hand head" },
                { "sonríe de medio lado como si algo lejano siguiera su curso", nil, nil, "face" },
            },
            tend = { { "se limpia bajo las uñas una mancha oscura que no sale", nil, nil, "hand eyes" } },
        },
        toward = {
            greet = {
                { "saluda a {target} con un gesto lento de quien tiene tiempo", nil, nil, "hand" },
                { "inclina muy despacio la frente ante {target}", nil, nil, "head" },
            },
            battle = {
                { "aguarda junto a {target} sin meter ninguna prisa", nil, nil, "body" },
            },
        },
    },
    demons = {
        legend = {
            "Trata a los demonios como a criados díscolos, y no tolera una réplica.",
            "Lee cada trato hasta la última línea, y luego vuelve a la primera.",
        },
        note = {
            "Un demonio obedece mientras no huela una duda. No me la puedo permitir.",
            "Todo pacto tiene una letra pequeña. La mía también, y la escribo yo.",
            "Mandar cansa. La voluntad no duerme, o duerme otro en mi lugar.",
            "A veces no sé quién sirve a quién. Prefiero no dejar esa pregunta sin vigilancia.",
        },
        say = {
            { "Aquí mando yo, y que nadie se equivoque.", "Acostumbro a llevar yo las riendas." },
            { "Trato hecho, trato cobrado.", "Cumplo mis acuerdos y espero lo mismo a cambio." },
            { "Ni un demonio me gana a cabezonería.", "Mi voluntad no se doblega con facilidad." },
        },
        alone = {
            think = {
                { "traza con el pie un signo en el suelo y lo borra enseguida", nil, "mounted", "body" },
                { "mueve los labios como quien repasa los términos de un pacto", nil, nil, "face voice" },
            },
            tend = { { "se ajusta los guantes dedo a dedo", "gloves", nil, "hand" } },
        },
        toward = {
            greet = {
                { "hace a {target} una reverencia breve y precisa", nil, "mounted", "body" },
                { "alza la mano con serena autoridad para saludar a {target}", nil, nil, "hand" },
            },
            battle = {
                { "cierra el puño ante {target} como quien sella un pacto de ayuda", nil, nil, "hand" },
            },
        },
    },
    destruction = {
        legend = {
            "Lo suyo no son las sutilezas: donde descarga su magia no queda gran cosa que discutir.",
            "Contempla las ruinas humeantes con la satisfacción de quien termina una buena faena.",
        },
        note = {
            "Cuando algo cede bajo mi poder, veo hasta dónde llego. No siempre me gusta verlo.",
            "La fuerza que no dirijo me alcanza a mí. Apunto con cuidado.",
            "Romper es fácil. Elegir qué merece arder es el verdadero trabajo.",
            "La sombra y el fuego piden salir juntos. Cuesta sujetarlos.",
        },
        say = {
            { "Lo que estorba, a la hoguera.", "Lo que no tiene arreglo conviene destruirlo sin demora." },
            { "Sutil no soy, pero eficaz, vaya si lo soy.", "La sutileza no es mi fuerte; la contundencia, sí." },
            { "Donde pongo el ojo, pongo las cenizas.", "Cuando descargo mi poder, poco queda en pie." },
        },
        alone = {
            think = {
                { "estruja algo invisible en el puño y luego abre los dedos", nil, nil, "hand" },
                { "contempla sus manos como si aún humearan", nil, nil, "eyes" },
            },
            tend = { { "sacude las cenizas que se le han quedado en la ropa", nil, nil, "hand body" } },
        },
        toward = {
            greet = {
                { "saluda a {target} con un amplio ademán como quien abre un portón", nil, nil, "hand body" },
                { "saluda a {target} agitando el puño con alborozo", nil, nil, "hand" },
            },
            battle = {
                { "entrechoca los puños junto a {target} con ganas de arrasar", nil, nil, "hand" },
            },
        },
    },
    balance = {
        legend = {
            "Antes de opinar mira al cielo, como si aguardara el parecer de la luna.",
            "Donde una parte pesa demasiado, se arrima a la otra hasta igualar la balanza.",
        },
        note = {
            "El sol y la luna se turnan sin reñir. A mis dos mitades les cuesta más.",
            "Me guío más por las estrellas que por los mapas.",
            "Cada exceso se paga tarde o temprano. Procuro no tirar demasiado de un solo lado.",
            "Con la luna llena duermo mal y pienso bien.",
        },
        say = {
            { "Todo vuelve a su sitio, ya lo verá quien espere.", "Tarde o temprano, cada cosa regresa a su lugar." },
            { "Ni tanto sol ni tanta luna, a medias se vive bien.", "En el justo medio se suele vivir mejor." },
            { "Yo las horas se las pregunto a las estrellas.", "Acostumbro a guiarme por lo que dicta el cielo." },
        },
        alone = {
            think = {
                { "pone las dos palmas hacia arriba como si sopesara el sol y la luna", nil, nil, "hand" },
                { "busca en el cielo una señal y la sigue con la mirada", "outdoors", nil, "eyes" },
            },
            tend = { { "se quita unas hojas enredadas en el pelo", nil, nil, "hand head" } },
        },
        toward = {
            greet = {
                { "junta las manos y saluda a {target} con calma", nil, nil, "hand" },
                { "señala el cielo y luego la tierra para saludar a {target}", nil, nil, "hand" },
            },
            battle = {
                { "se planta junto a {target} con el peso repartido entre ambos pies", nil, "mounted", "body" },
            },
        },
    },
    feral = {
        legend = {
            "Tiene algo de fiera en la manera de mirar, y más de uno da un paso atrás.",
            "Husmea el peligro antes de que nadie lo vea, y enseña los dientes.",
        },
        note = {
            "Cuando asoman las garras, sobran las razones. El cuerpo ya sabe.",
            "Hay una parte de mí que no se deja domar, y así me gusta.",
            "Volver de la fiera cuesta. Las palabras tardan un rato en regresar.",
            "El instinto me avisa antes que los ojos. He aprendido a no discutirle.",
        },
        say = {
            { "Muerdo poco, pero muerdo bien.", "Tengo un lado fiero que conviene no despertar." },
            { "Para mí el monte, y las paredes para quien las quiera.", "Me hallo mejor a cielo abierto que entre muros." },
            { "La nariz me dice más que cien chismes.", "Me fío mucho de mi olfato, y rara vez me engaña." },
        },
        alone = {
            think = {
                { "olisquea el aire y se queda al acecho", nil, nil, "head" },
                { "arquea la espalda y se estira como un gran gato", nil, "mounted", "body" },
            },
            tend = { { "se rasca detrás de la oreja con muy poca ceremonia", nil, nil, "hand head" } },
        },
        toward = {
            greet = {
                { "saluda a {target} con un movimiento juguetón de la cabeza", nil, nil, "head" },
                { "saluda a {target} con un suave ronroneo", nil, nil, "voice" },
            },
            battle = {
                { "roza con la frente el brazo de {target} como se hace en la manada", nil, "mounted outofreach", "head contact" },
            },
        },
    },
    restoration = {
        legend = {
            "Cuida un brote raquítico con la misma atención que un árbol centenario.",
            "Por donde pasa endereza tallos y aparta piedras, casi sin darse cuenta.",
        },
        note = {
            "Ver reverdecer lo que daba por seco me devuelve el ánimo.",
            "Antes de cortar algo, pienso si podrá volver a crecer.",
            "No puedo hacer que nada crezca más deprisa. Puedo quitarle estorbos.",
            "Algunas cosas no rebrotan. Me cuesta aceptarlo, y hago sitio a lo que venga.",
        },
        say = {
            { "Lo que se riega, agradece.", "Todo lo vivo agradece un poco de cuidado." },
            { "Para crecer no valen empujones.", "Cada cosa crece a su ritmo, y conviene respetarlo." },
            { "Tengo tierra hasta en las orejas, y tan feliz.", "No me importa mancharme si algo llega a brotar." },
        },
        alone = {
            think = {
                { "desmenuza un terrón entre los dedos y lo huele", "outdoors", "mounted", "hand face" },
                { "acaricia una hoja con la yema del dedo como si le tomara el pulso", "outdoors", nil, "hand" },
            },
            tend = { { "se limpia la tierra de las uñas con una ramita", nil, nil, "hand" } },
        },
        toward = {
            greet = {
                { "se inclina hacia {target} y abre la mano como quien ofrece una semilla", nil, "mounted", "body hand" },
                { "dedica a {target} una mirada cálida y un gesto amable de la mano", nil, nil, "eyes hand" },
            },
            battle = {
                { "posa un instante la mano sobre la de {target} para darle sosiego", nil, "mounted outofreach", "hand contact" },
            },
        },
    },
}})

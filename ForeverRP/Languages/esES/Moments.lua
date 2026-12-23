local _, FRP = ...

-- Spanish (esES and esMX): the sentence of the moment, added to the drafts of the journal (Drafts.lua), by subject and tone.
FRP.addLanguage("es", { moments = {
    pluie = {
        rustre = {
            "Llueve de lo lindo. Estoy [calado|calada] hasta los huesos.",
            "Menudo chaparrón. La tinta se me corre y yo maldigo.",
            "Agua por arriba, barro por abajo. Qué delicia.",
            "No para de llover. Que aproveche a las ranas.",
            "Me gotea hasta la paciencia con este aguacero.",
        },
        noble = {
            "La lluvia cae sin tregua. La recibo con la entereza que puedo.",
            "Resguardo estas páginas del agua como mejor sé.",
            "Bajo el aguacero, hasta el porte más digno se resiente.",
            "Llueve con ganas, y de poco sirve la altivez contra el cielo.",
            "Ojalá esta agua haga bien a los campos, ya que a mí me empapa.",
        },
        mysterious = {
            "La lluvia borra huellas. No todas.",
            "Cada gota repite algo. Aún no sé qué.",
            "Llueve. Buen momento para no ser [visto|vista].",
            "El agua baja buscando algo que está más hondo.",
            "Tras esta cortina de agua podría haber cualquiera.",
        },
        jovial = {
            "¡Vaya remojón! Hoy el baño me sale gratis.",
            "Chapoteo que es un primor. Nadie me gana a pisar charcos.",
            "Si sigue lloviendo así, aprenderé a remar.",
            "Mi elegancia chorrea por todas las costuras.",
            "He intentado esquivar las gotas. Van ganando ellas.",
        },
    },
    neige = {
        rustre = {
            "Está nevando. Los copos se me cuelan por el cogote.",
            "Nieve y más nieve. Como si hiciera falta.",
            "Nieva con ganas. Escribo con los dedos tiesos.",
            "Se me llena todo de copos. Ya me sacudiré luego.",
            "Bonita la nevada, no digo que no. Y bien fastidiosa.",
        },
        noble = {
            "La nieve cae en silencio y todo lo iguala.",
            "Un copo se posa sobre la página y se deshace sin ruido.",
            "Contemplo la nevada con admiración y algo de recogimiento.",
            "Nieva. Hay una serena majestad en este cielo blanco.",
            "Que la nieve me halle [sereno|serena], ya que abrigo no me ofrece.",
        },
        mysterious = {
            "La nieve cubre lo que quiere. Y calla.",
            "Cada copo parece saber dónde caer. Alguno me ha elegido.",
            "Nieva sin un solo sonido. Demasiado callado.",
            "Pronto mis huellas no dirán nada de mí.",
            "Blanco sobre blanco. Algo se esconde mejor así.",
        },
        jovial = {
            "¡Nieva! He intentado atrapar un copo con la lengua.",
            "Tengo nieve hasta en las ideas. Qué fresquito.",
            "Con tanto copo encima parezco un pastel azucarado.",
            "Pido permiso para hacer un muñeco. Me lo concedo.",
            "Cae nieve y se me ocurren guerras de bolas magníficas.",
        },
    },
    sable = {
        rustre = {
            "Arena en los ojos, en la boca y donde no digo.",
            "Vaya polvareda. No veo ni mis propias narices.",
            "Mastico arena a cada palabra. Asco de tormenta.",
        },
        noble = {
            "La tormenta de arena no respeta rango ni decoro.",
            "Me cubro el rostro y aguardo a que amaine la arena.",
            "Escribo a duras penas, entre ráfagas de polvo.",
        },
        mysterious = {
            "La arena lo tapa todo. Luego devuelve otra cosa.",
            "Entre tanto polvo, una sombra podría ser dos.",
            "El desierto se ha levantado. Quiere que no miremos.",
        },
        jovial = {
            "¡Tormenta de arena! Voy a estornudar dunas enteras.",
            "Mi equipaje pesa el doble. Es todo arena de regalo.",
            "Si alguien me busca, soy el montículo que tose.",
        },
    },
    matin = {
        rustre = {
            "Temprano es. Todavía tengo la cabeza espesa.",
            "Madrugar no es lo mío, pero aquí estoy.",
            "Tan de mañana, que no me hablen muy alto.",
            "Apenas empieza la mañana y ya estoy en danza.",
            "Los gallos estarán contentos. Yo, a medias.",
        },
        noble = {
            "La mañana apenas despunta, y con ella mis buenos propósitos.",
            "Temprano tomo la pluma, con el ánimo aún sin estrenar.",
            "Que el resto de la jornada sea digno de este comienzo callado.",
            "Las primeras horas invitan a ordenar el pensamiento.",
            "Madrugar tiene su recompensa: un rato de sosiego.",
        },
        mysterious = {
            "A primera hora, los secretos aún no se han vestido.",
            "Pocos están despiertos. Se oye mejor así.",
            "El día no ha decidido todavía qué va a ser.",
            "Algo de la noche se resiste a marcharse.",
            "Temprano. Las preguntas llegan antes que las respuestas.",
        },
        jovial = {
            "¡Buenos días, mundo! Contéstame cuando despiertes.",
            "Mis ideas aún no se han levantado. Les guardo sitio.",
            "Tan temprano y ya escribiendo. ¿Quién soy?",
            "He saludado a un poste. Cosas de madrugar.",
            "Amanezco con energía. Se me pasará, tranquilidad.",
        },
    },
    jour = {
        rustre = {
            "Pleno día. No hay excusa para hacer el vago.",
            "Queda jornada por delante. A moverse.",
            "Sol arriba o sol tapado, sigo en la brecha.",
            "Lo garabateo rápido, que hay cosas que hacer.",
        },
        noble = {
            "La jornada está en su apogeo, y yo procuro aprovecharla.",
            "Me concedo una breve pausa antes de proseguir con mis deberes.",
            "En horas de faena conviene dejar constancia sin demora.",
            "Aún resta mucho día. Quisiera emplearlo bien.",
        },
        mysterious = {
            "A plena jornada, lo más raro pasa inadvertido.",
            "Hago como que escribo y miro de reojo alrededor.",
            "Las horas claras también tienen sus rincones.",
            "Nadie sospecha de quien escribe a media jornada.",
        },
        jovial = {
            "Hora perfecta para hacer mil cosas. Empezaré por ninguna.",
            "¡En plena faena! Bueno, en plena pausa de la faena.",
            "Mi estómago anuncia que ya toca algo de picar.",
            "Llevo un rato muy [aplicado|aplicada]. Que conste por escrito.",
        },
    },
    soir = {
        rustre = {
            "Ya va tocando aflojar el paso y sentarse.",
            "Cae la tarde. Un guiso caliente no estaría mal.",
            "A esta hora me pesa todo el día encima.",
            "Buen rato para refunfuñar con calma.",
            "Anochece o casi. Ya he bregado bastante.",
        },
        noble = {
            "A la hora del repaso, ordeno cuanto me ha ocurrido.",
            "La tarde declina y el ánimo pide recogimiento.",
            "Es momento de templar la voz y sosegar el paso.",
            "Que el anochecer traiga paz a quienes amo.",
            "Escribo estas líneas mientras la jornada se va apagando.",
        },
        mysterious = {
            "A estas alturas del día, las sombras se alargan por dentro.",
            "La tarde guarda lo que la mañana no quiso decir.",
            "Se acerca la hora de las confidencias.",
            "Hora de bajar la voz y aguzar el oído.",
            "Algo cambia cuando el día se recoge.",
        },
        jovial = {
            "¡Hora de estirar las piernas y darse importancia un rato!",
            "La tarde pide cena, charla y alguna exageración.",
            "He llegado a esta hora casi [entero|entera]. ¡Aplausos!",
            "Ahora viene lo mejor: contar el día adornándolo un poco.",
            "Mis ganas de trabajar ya se han ido a cenar.",
        },
    },
    nuit = {
        rustre = {
            "Es tardísimo. La gente sensata ya está recogida.",
            "Escribo medio a tientas. Menuda hora.",
            "De noche, ojo abierto y pocas tonterías.",
            "Otra vez trasnochando. No aprendo.",
            "A oscuras todo cruje más de la cuenta.",
        },
        noble = {
            "La noche está avanzada y el silencio me acompaña.",
            "A deshora, el corazón de las cosas habla más bajo.",
            "Velo un poco más para no dejar estas líneas por escribir.",
            "Que quienes duermen lo hagan en paz.",
            "En horas tan calladas se piensa con mayor franqueza.",
        },
        mysterious = {
            "La noche es larga para quien sabe escuchar.",
            "Quien sigue en vela a deshora tiene sus motivos.",
            "Lo que se escribe tan tarde suele ser cierto.",
            "A estas horas, hasta mi propio nombre suena a clave.",
            "Es tarde. La oscuridad también toma notas.",
        },
        jovial = {
            "Trasnocho con gran dignidad y muy poco juicio.",
            "¿Quién dijo que las noches eran para descansar?",
            "Mi letra a estas horas parece de araña borracha.",
            "He confundido el tintero con la taza. Casi.",
            "Tan tarde y yo tan [despierto|despierta]. Alguien me lo explique.",
        },
    },
    auberge = {
        rustre = {
            "Una posada, un banco y que no me muevan.",
            "Aquí al menos hay techo y huele a puchero.",
            "Por fin descanso las posaderas. Ya era hora.",
            "Banco duro, pero nadie me manda levantarme. Así da gusto.",
            "[Calentito|Calentita] y a cubierto. No pido más.",
        },
        noble = {
            "Al amparo de esta posada recobro el sosiego.",
            "Agradezco un techo y un asiento donde escribir con calma.",
            "Vaya mi gratitud a la casa que hoy me acoge.",
            "Reposo junto al fuego y repaso mis pasos.",
            "Bajo techo, las ideas acuden más ordenadas.",
        },
        mysterious = {
            "En las posadas se oye más de lo que se dice.",
            "He elegido el rincón desde el que se ve la puerta.",
            "La vela de mi mesa tiembla sin motivo aparente.",
            "Descanso. Aunque nunca con los dos ojos cerrados.",
            "Cada huésped guarda una historia. Yo, varias.",
        },
        jovial = {
            "¡Posada, dulce posada! Me quedaría a echar raíces.",
            "He probado todas las sillas. Gana esta.",
            "Aquí el descanso se me da de maravilla.",
            "Junto al fuego me vuelvo una persona encantadora.",
            "Prometo levantarme enseguida. Es decir, nunca.",
        },
    },
    ville = {
        rustre = {
            "Tanto trasiego de ciudad me deja las patas molidas.",
            "En la gran ciudad hay que vigilar la bolsa.",
            "Calles y más calles. A mí que me den un camino de tierra.",
            "Huele a fragua, a guiso y a apreturas.",
        },
        noble = {
            "Entre estos muros se percibe el peso de la historia.",
            "La grandeza de una ciudad merece ser contemplada sin prisa.",
            "Recorro sus calles procurando no olvidar mis modales.",
            "Cuanto aquí se ha levantado obliga a alzar la mirada.",
        },
        mysterious = {
            "Toda gran ciudad tiene otra debajo de la que enseña.",
            "Los muros de una urbe así recuerdan muchas cosas.",
            "Entre tantas puertas, alguna no lleva adonde promete.",
            "Perderse en estas calles es fácil. Muy conveniente.",
        },
        jovial = {
            "¡Qué ciudad! He mirado hacia arriba hasta marearme.",
            "Con tanta esquina, doblo una y estreno despiste.",
            "Voy de [gran señor|gran señora], con cara de no haber visto nunca una fuente.",
            "Aquí hay tiendas suficientes para arruinar a cualquiera.",
        },
    },
    froid = {
        rustre = {
            "Hace un frío que pela. Escribo a trompicones.",
            "La nieve del suelo cruje y la tinta se espesa.",
            "Tierra helada. Aquí quien se para, se queda tieso.",
            "Qué frío tan bestia. Un buen fuego no me vendría mal.",
        },
        noble = {
            "El frío de estas tierras pone a prueba la constancia.",
            "Todo en derredor es blanco, y la mano responde con torpeza.",
            "Sobre el suelo nevado avanzo con cuanta dignidad me permite el hielo.",
            "Admiro a quienes hacen su hogar en parajes tan gélidos.",
        },
        mysterious = {
            "El hielo conserva las cosas. También las que sobran.",
            "Bajo la nieve vieja duerme algo que no tiene prisa.",
            "Aquí el frío hace callar hasta a los recuerdos.",
            "Un paisaje blanco engaña sobre las distancias.",
        },
        jovial = {
            "¡Brrr! Mis dientes opinan a toda velocidad.",
            "He resbalado en el hielo con muchísimo estilo.",
            "Con este frío, hasta mis ocurrencias salen con escarcha.",
            "Sueño con una sopa del tamaño de un barril.",
        },
    },
    chaud = {
        rustre = {
            "Un calor de mil demonios. Me estoy asando.",
            "Ni una sombra decente en este secarral.",
            "Tengo el gaznate como un estropajo viejo.",
            "El sol pega sin piedad y yo voy echando chispas.",
        },
        noble = {
            "El calor aprieta, mas procuro no perder la compostura.",
            "Bajo este sol implacable, cada sombra es un regalo.",
            "La tierra reseca exige paciencia a quien la recorre.",
            "Quisiera un sorbo de agua fresca antes que cualquier honor.",
        },
        mysterious = {
            "El aire tiembla a lo lejos y finge formas.",
            "La tierra agrietada parece querer contar algo.",
            "Con este sol, hasta mi sombra busca esconderse.",
            "La sed hace ver cosas. O las revela.",
        },
        jovial = {
            "¡Menudo horno! Ya estoy casi en mi punto.",
            "Daría mi mejor chiste por un charco fresco.",
            "El sol me quiere muchísimo. Demasiado, diría.",
            "Con este calor, hasta la tinta quiere darse un baño.",
        },
    },
    sombre = {
        rustre = {
            "Tierra lúgubre. No aparto la mano del arma.",
            "Aquí hasta los árboles tienen mala cara.",
            "Da grima este paraje, para qué negarlo.",
            "Huele a moho y a cosas viejas. Qué alegría.",
        },
        noble = {
            "Una honda tristeza pesa sobre estos parajes.",
            "Camino con respeto por una tierra que ha sufrido mucho.",
            "Lo sombrío del lugar no ha de apagar mi entereza.",
            "Aquí la luz parece pedir permiso para entrar.",
        },
        mysterious = {
            "Esta tierra no duerme. Solo disimula.",
            "La penumbra de por aquí tiene buena memoria.",
            "Algo observa entre lo gris. Lo saludo apenas.",
            "En parajes así, el silencio responde.",
        },
        jovial = {
            "Paisaje precioso, si a [uno|una] le gusta el gris sobre gris.",
            "Silbo para animar el ambiente. El ambiente no colabora.",
            "¡Qué sitio tan risueño! Lo digo para darme valor.",
            "Con unas cortinas de colores, esta tierra ganaría muchísimo.",
        },
    },
    foret = {
        rustre = {
            "Árboles más viejos que mis abuelos. Impone, la verdad.",
            "Mucha raíz traicionera en este bosque. Ojo al andar.",
            "Qué frondoso está esto. Casi me ablando.",
            "Hasta yo bajo la voz entre estos troncos.",
        },
        noble = {
            "Estos bosques antiguos invitan a la reverencia.",
            "Bajo las copas de la vieja fronda me siento de paso.",
            "Esta espesura lleva en pie más siglos de los que sé contar.",
            "Piso la hojarasca con cuidado, como quien entra en un templo.",
        },
        mysterious = {
            "Los árboles viejos conocen nombres olvidados.",
            "Entre las ramas hay un rumor que no es de pájaros.",
            "El bosque me deja pasar. Por ahora.",
            "Raíces muy hondas. Quién sabe a qué se aferran.",
        },
        jovial = {
            "He pedido perdón a un árbol al chocar con él.",
            "¡Menudos troncos! Para abrazarlos haría falta una cuadrilla.",
            "Este bosque es tan bonito que hasta tropiezo a gusto.",
            "He dicho una bobada en voz alta y ningún árbol protesta. Buen público.",
        },
    },
    aprescombat = {
        rustre = {
            "Todavía me tiemblan los brazos de la gresca.",
            "Vengo de andar a golpes. Dame un respiro.",
            "Menudo zafarrancho hace nada. Sigo en guardia.",
            "Escribo con el arma aún tibia a mi lado.",
            "Recién [salido|salida] de la bronca, y con las ideas revueltas.",
        },
        noble = {
            "Apenas ha cesado el combate y mi mano aún vacila.",
            "El fragor de la lucha resuena todavía en mis oídos.",
            "Envaino el ánimo belicoso y procuro recobrar la calma.",
            "Tras la refriega, el silencio se agradece como pocas cosas.",
            "Hace un instante combatía; ahora intento ordenar las ideas.",
        },
        mysterious = {
            "La quietud después de la lucha nunca es del todo limpia.",
            "Hace un momento no había lugar para las palabras.",
            "El polvo del combate aún no se ha posado.",
            "Estas líneas torcidas delatan más de lo que pienso contar.",
            "Después del estruendo, se oye lo pequeño.",
        },
        jovial = {
            "¡Uf, qué meneo! Aún no sé dónde tengo los codos.",
            "Vengo de una trifulca y traigo una pinta de espanto.",
            "La letra me sale a saltos: cosas de acabar de pelear.",
            "He cambiado el arma por la pluma, que corta menos.",
            "Ha habido jaleo hace un suspiro. Qué sofoco.",
        },
    },
    revenant = {
        rustre = {
            "Hace nada estaba en el otro barrio. Todavía me dura el susto.",
            "Recién [vuelto|vuelta] de entre los muertos, y sin ganas de charla.",
            "Me noto raro el pellejo desde que he vuelto.",
            "La muerte me ha soltado hace un rato. Tengo mal cuerpo.",
        },
        noble = {
            "Hace bien poco me hallaba entre los muertos.",
            "Todavía siento en mí la sombra de la que acabo de regresar.",
            "He regresado hace apenas un momento, y todo me sobrecoge.",
            "Mis primeros pasos tras el regreso son cautos y agradecidos.",
        },
        mysterious = {
            "Aún llevo encima el silencio del otro lado.",
            "Los colores tardan en volver a quien ha cruzado.",
            "No hace mucho, una voz sin boca me despedía.",
            "Mi sombra ha tardado un poco en reconocerme.",
        },
        jovial = {
            "¡De vuelta entre los que andan! Todo sigue en su sitio, creo.",
            "Acabo de resucitar y me pica justo donde no llego.",
            "Acabo de volver y el cuerpo aún me queda holgado.",
            "Me palpo por si me he dejado algo en el más allá.",
        },
    },
    monte = {
        rustre = {
            "Desde la montura se ve todo y duele el trasero.",
            "Mi bicho trota y la pluma hace garabatos.",
            "A lomos voy, que para andar ya habrá tiempo.",
            "La montura va a su aire. Yo, encima, disimulo.",
        },
        noble = {
            "Escribo a lomos de mi montura, que tiene la bondad de ir despacio.",
            "Mi fiel cabalgadura me lleva sin una queja.",
            "Sobre la silla, el camino se contempla con otra holgura.",
            "Agradezco a mi montura cada legua que me ahorra.",
        },
        mysterious = {
            "Mi montura ha dudado un instante. Sus motivos tendrá.",
            "Cabalgo sin prisa. Lo que aguarda no se irá.",
            "Las pisadas bajo mi silla marcan una cuenta secreta.",
            "Quien monta deja menos huellas propias.",
        },
        jovial = {
            "Anotar cabalgando es un arte. Yo aún no lo domino.",
            "¡Arre! Mi montura hace como que no me oye.",
            "Voy dando botes en la montura y tan [contento|contenta].",
            "La pobre montura carga conmigo y con mis cuentos.",
        },
    },
    metal = {
        rustre = {
            "Tanto hierro encima me tiene [molido|molida].",
            "La armadura roza justo donde más fastidia.",
            "Sueno como un carro de cacharros al moverme.",
        },
        noble = {
            "El peso del acero me recuerda la prudencia.",
            "Mi armadura, compañera severa, no admite posturas descuidadas.",
            "Bien ceñida la armadura, me siento [dispuesto|dispuesta] a cumplir.",
        },
        mysterious = {
            "Bajo el metal, nadie adivina lo que pienso.",
            "El metal que visto susurra a cada movimiento.",
            "El acero guarda el frío y los secretos.",
        },
        jovial = {
            "Con tanta chapa, no hay forma de rascarse.",
            "Tintineo al andar. Imposible dar sorpresas.",
            "Me sacudo como un perro y la armadura no se da por aludida.",
        },
    },
    cape = {
        rustre = {
            "La capa se engancha en todo lo que pilla.",
            "Me arrebujo en la capa y a callar.",
            "Este trapo a la espalda ya es casi de la familia.",
        },
        noble = {
            "Recojo el vuelo de mi capa antes de sentarme a escribir.",
            "Mi capa cae sobre los hombros con sobria prestancia.",
            "El manto que llevo ha conocido muchos caminos conmigo.",
        },
        mysterious = {
            "Bajo la capa cabe más de un secreto.",
            "Echo el embozo y soy una sombra cualquiera.",
            "El borde de mi manto roza cosas que no miro.",
        },
        jovial = {
            "Hago ondear la capa aunque nadie mire.",
            "Me he pisado el manto. Con mucha majestad, eso sí.",
            "¡Qué vuelo tiene esta capa! Giro dos veces por gusto.",
        },
    },
    groupe = {
        rustre = {
            "Voy en cuadrilla. Espero que nadie se despiste.",
            "Ahora somos una tropa. A ver cuánto dura el orden.",
            "Ando en compañía, y habrá que aguantarse.",
            "Tengo compadres de aventura. Que no se enteren, pero me alegra.",
            "En grupo se marcha mejor, aunque cada cual tire a su aire.",
        },
        noble = {
            "Comparto la senda con otros aventureros, y eso obliga.",
            "Me honra formar parte de esta compañía.",
            "He unido mi suerte, por ahora, a la de unos compañeros.",
            "Quien viaja acompañado debe velar por los suyos.",
            "Aunque la distancia nos separe, seguimos siendo un grupo.",
        },
        mysterious = {
            "Viajo en compañía. Cada cual con sus silencios.",
            "Nuestros caminos se han atado con un nudo flojo.",
            "Somos un grupo. No todos buscan lo mismo, quizá.",
            "Escribo con letra menuda. Mis compañeros tienen buena vista.",
            "Una compañía es un puñado de secretos en marcha.",
        },
        jovial = {
            "¡Tengo cuadrilla! Ya puedo perderme con testigos.",
            "Ya somos banda. Solo nos faltan el nombre y la canción.",
            "Con compañeros, mis chistes no tienen escapatoria.",
            "Alguien tiene que poner el entusiasmo del grupo. Me ofrezco.",
            "Ir en pandilla mejora cualquier camino, incluso el equivocado.",
        },
    },
    jourplein = {
        rustre = {
            "Vaya día llevo. No paran de pasar cosas.",
            "La hoja se me queda corta, y eso que abrevio.",
            "Con este trajín ya no me cabe nada en la mollera.",
            "Otra anotación más. Esto es un no parar.",
        },
        noble = {
            "La página de hoy se colma, y la memoria agradece el orden.",
            "Jornada abundante en sucesos, que procuro consignar con fidelidad.",
            "Mucho he anotado ya desde que comenzó el día.",
            "Pocas veces reclama una sola fecha tanta tinta.",
        },
        mysterious = {
            "Demasiadas cosas para un solo día. No parece casual.",
            "Se amontonan las líneas, como si alguien tuviera prisa.",
            "Hoy los renglones se buscan unos a otros.",
            "Releo la página. Algo une tantas líneas.",
        },
        jovial = {
            "A este paso gasto el cuaderno antes de cenar.",
            "¡Cuánto suceso! Mi pluma pide un jornal.",
            "Hoy no puede decirse que me haya aburrido.",
            "Con tanto apunte, se me ha dormido hasta la mano.",
        },
    },
    voiledhiver = {
        rustre = {
            "El Festival de Invierno me está ablandando. Qué vergüenza.",
            "Con tanto villancico se me pega la tonadilla.",
            "Luces, lazos y dulces por el Festival de Invierno. Pasable.",
        },
        noble = {
            "Que el Festival de Invierno traiga calor a todos los hogares.",
            "En estas fechas de invierno recuerdo con afecto a los ausentes.",
            "La temporada invita a ser generoso, y quisiera estar a la altura.",
        },
        mysterious = {
            "Hay un regalo que nadie reclama. Todavía.",
            "El Gran Padre Invierno sabe quién se ha portado mal.",
            "Bajo tanta guirnalda se esconde bien cualquier cosa.",
        },
        jovial = {
            "¡Feliz Festival de Invierno, hasta a mi tintero!",
            "He sacudido un paquete para adivinar qué trae.",
            "Entre dulces y lazos, hoy soy pura ternura.",
        },
    },
    solstice = {
        rustre = {
            "Con las hogueras del Solsticio, no hay quien pare quieto.",
            "Festival de Fuego. Que nadie me arrime una antorcha.",
        },
        noble = {
            "Las llamas del Festival de Fuego traen una noble alegría.",
            "Que las hogueras del Solsticio alejen las penas.",
        },
        mysterious = {
            "El fuego del Solsticio muestra más de lo que alumbra.",
            "Arden las hogueras. Alguna parece esperar respuesta.",
        },
        jovial = {
            "¡Es el Festival de Fuego! Ya me he chamuscado la dignidad.",
            "Mientras duren las hogueras, me declaro chispeante.",
        },
    },
    sanssaint = {
        rustre = {
            "Halloween anda suelto. Al que me asuste, le atizo.",
            "Me he hinchado a caramelos. Cosas de estas fechas.",
        },
        noble = {
            "Estas noches de calabazas tienen una solemnidad curiosa.",
            "Que la fiesta de Halloween transcurra sin más sustos de los debidos.",
        },
        mysterious = {
            "En Halloween, las máscaras dicen la verdad.",
            "Una calabaza sonríe. Sabe algo.",
        },
        jovial = {
            "¡Halloween! Mi mejor disfraz es esta cara de valiente.",
            "Por un puñado de dulces pongo voz de espectro.",
        },
    },
    amour = {
        rustre = {
            "Dicen que hay Amor en el aire. A mí me hace estornudar.",
            "Tanto corazoncito colgado me empalaga.",
        },
        noble = {
            "Amor en el aire: buena ocasión para recordar a quien se quiere.",
            "Que el afecto de estos días perdure cuando acaben.",
        },
        mysterious = {
            "El perfume de estas fechas disimula otras intenciones.",
            "Alguien, en alguna parte, guarda una carta sin enviar.",
        },
        jovial = {
            "¡Huelo a colonia de fiesta y no sé quién ha sido!",
            "Con Amor en el aire, hasta mi sombra me hace ojitos.",
        },
    },
    enfants = {
        rustre = {
            "Semana de los Niños. No me cambio por quien los cuida.",
            "Estos días hay que mirar dónde se pisa, con tanto crío.",
        },
        noble = {
            "La Semana de los Niños nos recuerda a quién debemos proteger.",
            "Que ningún huérfano se sienta solo en estas fechas.",
        },
        mysterious = {
            "Los niños ven cosas que ya no sabemos mirar.",
            "Los críos guardan secretos que nadie les sonsaca.",
        },
        jovial = {
            "En la Semana de los Niños reclamo mi derecho a un helado.",
            "¡A jugar! La fiesta de los críos no admite caras largas.",
        },
    },
    artifices = {
        rustre = {
            "Con tanto cohete no me oigo ni refunfuñar.",
            "Pum, pam y olor a pólvora. Menuda juerga.",
        },
        noble = {
            "Los fuegos artificiales engalanan estas horas de fiesta.",
            "Que cada cohete lleve consigo un buen augurio.",
        },
        mysterious = {
            "Tras el estallido queda un humo con formas raras.",
            "Pólvora y destellos. Buena señal para quien aguarda otra.",
        },
        jovial = {
            "¡Pirotecnia! He dicho oooh más veces de las que admito.",
            "Un petardo me ha hecho saltar con gran elegancia.",
        },
    },
    jardin = {
        rustre = {
            "Jardín Noble. Ya he mirado debajo de tres matas.",
            "Huevos escondidos por doquier. Como pise uno, gruño.",
        },
        noble = {
            "El Jardín Noble trae consigo un aire amable y florido.",
            "Que esta fiesta de primavera alegre a cuantos buscan.",
        },
        mysterious = {
            "No todo huevo escondido desea ser hallado.",
            "Con el Jardín Noble, hasta la hierba parece guardar algo.",
        },
        jovial = {
            "¡A la caza del huevo! Tengo olfato de campeonato.",
            "En pleno Jardín Noble, me he sentado sobre algo que crujía.",
        },
    },
    lunaire = {
        rustre = {
            "Festival Lunar. Vaya un recuerdo para los abuelos.",
            "Los viejos tienen su fiesta. Bien ganada la tienen.",
        },
        noble = {
            "En el Festival Lunar inclino la cabeza ante los ancestros.",
            "Que la memoria de los mayores guíe mis actos.",
        },
        mysterious = {
            "Bajo el Festival Lunar, los antepasados escuchan.",
            "Las linternas lunares llaman a quienes ya partieron.",
        },
        jovial = {
            "¡Festival Lunar! Saludo a mis tatarabuelos, por si miran.",
            "Los ancestros reparten sabiduría. A ver si me toca ración.",
        },
    },
    moissons = {
        rustre = {
            "Festival de la Cosecha. Primero un bocado por los caídos.",
            "Buen pan el de la Cosecha. Se mastica pensando en los que faltan.",
        },
        noble = {
            "Que la Cosecha nos halle agradecidos con quienes la hicieron posible.",
            "Este festival pide un recuerdo para los héroes ausentes.",
        },
        mysterious = {
            "La Cosecha recoge más que grano.",
            "Queda un plato intacto en la mesa. Así debe ser.",
        },
        jovial = {
            "¡Un hurra por los valientes en el Festival de la Cosecha!",
            "Mi panza celebra la Cosecha con todos los honores.",
        },
    },
    sombrelune = {
        rustre = {
            "La Feria de la Luna Negra anda por ahí. Ojo con la bolsa.",
            "Con la Feria abierta, todo huele a fritanga y a engaño.",
        },
        noble = {
            "La gran Feria de la Luna Negra despliega sus prodigios estos días.",
            "Admito que los pabellones de la Feria despiertan mi curiosidad.",
        },
        mysterious = {
            "La Luna Negra ha montado sus carpas. No será por nada.",
            "En la Feria, las cartas saben más que quien las reparte.",
        },
        jovial = {
            "¡Hay Feria! Quiero ver todas las rarezas, y la más rara dos veces.",
            "La adivina de la Feria me debe un porvenir mejor.",
        },
    },
} })

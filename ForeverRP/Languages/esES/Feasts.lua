local _, FRP = ...

-- Drafts of the journal during a feast, Spanish (esES and esMX): written in a city or at an inn.

FRP.addLanguage("es", {
    feasts = {
        voiledhiver = {
            rustre = {
                "Festival de Invierno. Todo son regalos y prisas. Miro el jaleo y, oye, no me molesta.",
                "El Gran Padre Invierno anda de visita. Mucha barba, mucho saco y mucho misterio.",
                "Muñecos de nieve, paquetes, canciones. Hasta los gruñones andan blandos.",
            },
            noble = {
                "Es la temporada de la alegría en todo Azeroth. Contemplo las guirnaldas y guardo silencio.",
                "El Festival de Invierno reúne a gentes que apenas se saludan. Me conmueve verlo.",
                "Se habla de regalos en cada mesa. Deseo que nadie quede sin el suyo.",
            },
            mysterious = {
                "Tantos paquetes cerrados, y cada cual fingiendo que no siente curiosidad.",
                "El Gran Padre Invierno sonríe mucho. Me pregunto cuánto sabe de mí.",
                "Los muñecos de nieve parecen vigilar la puerta. Yo, por si acaso, los vigilo a ellos.",
            },
            jovial = {
                "¡Festival de Invierno! Estoy [rodeado|rodeada] de lazos y [dispuesto|dispuesta] a enredarme en todos.",
                "Los Pastos de Bosquehumeante reparten dulces, dicen. Yo confieso que miro las cajas con descaro.",
                "Hay quien canta fatal y con entusiasmo. Me siento en mi ambiente.",
            },
        },
        solstice = {
            rustre = {
                "Las hogueras del Solsticio arden y todo el mundo anda alborotado. No está mal.",
                "Humo, chispas y gente dando voces. Así es el Festival de Fuego.",
                "Miro las llamas y se me quitan las ganas de refunfuñar. Casi.",
            },
            noble = {
                "El Festival de Fuego lo enciende todo. Contemplo las llamas con gratitud.",
                "En torno a las hogueras se juntan desconocidos como viejos amigos. Bello espectáculo.",
                "Esta fiesta celebra la estación más calurosa. Me alegra ver tanto júbilo.",
            },
            mysterious = {
                "Las llamas se mueven como si quisieran decir algo. Escucho, por prudencia.",
                "Cada hoguera echa su humo en una dirección. No todo será el viento.",
                "Las brasas parecen mirarme. El Solsticio tiene sus rarezas.",
            },
            jovial = {
                "¡Solsticio! Las chispas me buscan con una puntería admirable.",
                "Hogueras por doquier, y yo [encantado|encantada] de mirarlas a una distancia sensata.",
                "Hay quien salta las hogueras. Yo aplaudo, que también es un trabajo.",
            },
        },
        sanssaint = {
            rustre = {
                "Calabazas en cada rincón y taberneros con caramelos. Buena época para desconfiar.",
                "El Hombre de Mimbre, los disfraces, el alboroto. Los Renegados saben de fiestas.",
                "Se cuenta otra vez lo del Jinete decapitado. Yo me sujeto la cabeza, por si acaso.",
            },
            noble = {
                "Se celebra que los Renegados se apartaron de la Plaga. No es poca cosa.",
                "Entre tanta travesura, pienso en lo que significa recobrar la libertad.",
                "Las calabazas lo adornan todo. Hay en esta fiesta una alegría muy ganada.",
            },
            mysterious = {
                "Tras cada máscara puede haber un amigo. O alguien que dice serlo.",
                "Las calabazas tienen todas la misma sonrisa. Prefiero no preguntar por qué.",
                "Se oyen cuentos de un jinete sin cabeza. Los que más ríen miran a su espalda.",
            },
            jovial = {
                "¡Truco o trato! Me siento [tentado|tentada] de elegir truco, solo por ver qué pasa.",
                "Voy [rodeado|rodeada] de calabazas y ninguna me da conversación.",
                "Los disfraces son tan buenos que miro a los espantapájaros con mucho respeto.",
            },
        },
        amour = {
            rustre = {
                "Amor en el aire. Regalos por aquí, suspiros por allá. Qué cosa más pegajosa.",
                "Hasta los guardias andan cambiando detalles. Lo veo y no lo creo.",
                "No digo que me ablande tanta cursilería. Digo que la miro más de la cuenta.",
            },
            noble = {
                "Algo flota en el aire estos días, y vuelve amables a las gentes.",
                "Veo cambiar obsequios entre vecinos y pienso en quienes me son queridos.",
                "El cariño se muestra sin rubor estos días. Me parece cosa digna de elogio.",
            },
            mysterious = {
                "Un aroma extraño lo recorre todo. Nadie parece dueño de sus suspiros.",
                "Hay regalos sin firma que pasan de mano en mano. Algo se trama.",
                "Secretos a medias y miradas que se esquivan. Estos días nadie habla claro.",
            },
            jovial = {
                "Todo el mundo recibe regalitos. Yo pongo cara de no esperar ninguno, muy mal.",
                "¡Amor en el aire! Estoy [preparado|preparada] para que me admiren en cualquier momento.",
                "Tanto perfume junto es demasiado. Me declaro [enamorado|enamorada] del primer rincón ventilado.",
            },
        },
        enfants = {
            rustre = {
                "Semana de los Niños. Hay críos por todas partes, y preguntan sin parar.",
                "Veo a los huérfanos de paseo, con los ojos como platos. Bueno, se lo merecen.",
                "Los mocosos arman jaleo. No pienso admitir que me hace gracia.",
            },
            noble = {
                "Los huérfanos van de paseo de la mano de sus héroes. Me enternece verlo.",
                "Qué noble costumbre, la de enseñar a un niño sin hogar cómo se vive con valor.",
                "La risa de los pequeños se oye por doquier. Deseo que les dure.",
            },
            mysterious = {
                "Un niño me mira como si supiera algo que yo olvidé hace tiempo.",
                "Los huérfanos hablan bajo entre ellos. Sospecho que planean algo.",
                "Unos ojos muy pequeños me siguen sin perder detalle.",
            },
            jovial = {
                "¡Semana de los Niños! Me siento entre iguales, por fin.",
                "Los críos piden helados y cuentos. Yo solo tengo cuentos, y exagerados.",
                "Veo niños felices y héroes agotados. Me quedo [sentado|sentada], por prudencia.",
            },
        },
        artifices = {
            rustre = {
                "Cohetes cada hora. El que quiera dormir, que se busque otro mundo.",
                "Azeroth de celebración. Mucho estruendo, mucha luz. Me vale.",
                "Cada vez que revienta un petardo, alguien da un brinco. Me entretiene verlo.",
            },
            noble = {
                "Azeroth celebra con fuegos artificiales. Comparto de corazón el júbilo.",
                "Veo rostros alzados a la espera de la próxima luz. Hermoso.",
                "Pocas cosas unen tanto como asombrarse a la vez. La fiesta lo consigue.",
            },
            mysterious = {
                "Entre estallido y estallido se cuchichea mucho. Aguzo el oído.",
                "La fiesta de los fuegos hace tanto ruido que los secretos viajan tranquilos.",
                "Me quedo [atento|atenta] a las sombras que cada fogonazo descubre y vuelve a tapar.",
            },
            jovial = {
                "¡Fuegos artificiales! Mi cuello ya se ha resignado a mirar hacia arriba.",
                "Otro estallido y otro respingo. Me declaro muy valiente a partir del siguiente.",
                "Todo Azeroth de fiesta y yo con los oídos zumbando. Encantador.",
            },
        },
        jardin = {
            rustre = {
                "Jardín Noble. Gente hecha y derecha escarbando en la hierba por un huevo.",
                "Se habla de huevos escondidos en todas partes. Yo miro de reojo cada mata.",
                "La gente anda loca con la búsqueda. Bueno, algo de gracia tiene.",
            },
            noble = {
                "La celebración del Jardín Noble alegra los ánimos. Observo y sonrío.",
                "Veo a jóvenes y veteranos buscar con igual empeño. Grata estampa.",
                "Pequeños huevos ocultos con ingenio: una fiesta que premia la paciencia.",
            },
            mysterious = {
                "Dicen que quedan huevos sin hallar. Lo oculto siempre me atrae.",
                "Nadie sabe decir quién esconde tanto huevo. Yo tengo mis sospechas.",
                "Los escondites fingen ser simples matas. A mí no me engañan.",
            },
            jovial = {
                "¡Jardín Noble! Me siento muy capaz de encontrar cualquier huevo que me señalen.",
                "Todo el mundo presume de cestas llenas. Yo presumo de vista panorámica.",
                "Veo tantas espaldas dobladas buscando huevos que me compadezco solo de mirar.",
            },
        },
        lunaire = {
            rustre = {
                "Festival Lunar. Cohetes, comilonas y ancianos. No suena mal para recordar.",
                "Todos hablan de sus abuelos. A mí me vienen los míos a la cabeza.",
                "Las monedas de antepasado están en boca de todos. Se honra a los viejos con estruendo.",
            },
            noble = {
                "El Festival Lunar invita a venerar a quienes nos precedieron. Guardo su memoria.",
                "Los druidas celebran la victoria sobre un antiguo mal. Me uno en pensamiento.",
                "Entre banquetes y cohetes, se nota un hondo respeto por los ancestros.",
            },
            mysterious = {
                "La luna tiene estos días algo de testigo. Me cuido de lo que pienso.",
                "Se dice que los ancianos saben más de lo que entregan con cada moneda.",
                "Juraría que me acompañan voces antiguas que nadie más parece oír.",
            },
            jovial = {
                "¡Festival Lunar! Mis antepasados estarían orgullosos, o por lo menos entretenidos.",
                "Tanto banquete por los ancestros. Me siento muy [agradecido|agradecida] a la familia.",
                "Hay cohetes por los mayores. A los míos les habría molestado el ruido.",
            },
        },
        moissons = {
            rustre = {
                "Festival de la Cosecha. Hay mesa puesta por los que no volvieron.",
                "Mucha comida y algún silencio. Así se recuerda a los compañeros.",
                "No soy de ponerme [blando|blanda], pero ese banquete por los caídos me deja [callado|callada].",
            },
            noble = {
                "El Festival de la Cosecha honra a quienes dieron la vida por sus aliados.",
                "Veo las mesas dispuestas para los héroes caídos y siento una gratitud serena.",
                "Que su sacrificio no se olvide: eso pienso al contemplar la fiesta.",
            },
            mysterious = {
                "En el banquete parece sobrar un sitio. Tal vez no sobre.",
                "Las espigas susurran nombres. O soy yo, que los recuerdo demasiado.",
                "La fiesta sigue, y juraría que los ausentes la miran conmigo.",
            },
            jovial = {
                "¡Cosecha! Veo tanta mesa junta que me siento [obligado|obligada] a admirarla de cerca.",
                "Banquetes por los héroes. Yo me apunto a recordarlos con mucha dedicación.",
                "La fiesta está llena de brindis y yo, de buenas intenciones.",
            },
        },
        sombrelune = {
            rustre = {
                "La Feria de la Luna Negra anda instalada. Juegos, carpas y mil maneras de vaciar la bolsa.",
                "Todo el mundo habla de la feria. Silas siempre sale ganando.",
                "Dicen que Sayge acierta el porvenir. El mío ya lo sé: sin un cobre.",
            },
            noble = {
                "La feria de Silas Lunanegra trae maravillas de tierras lejanas. Me asombra.",
                "La feria alza sus carpas, y la gente habla de ella con ilusión.",
                "Juegos de ingenio y de temple: la feria pone a prueba a cualquiera.",
            },
            mysterious = {
                "La Luna Negra ha vuelto. Con ella llegan preguntas que no convienen.",
                "Sayge lee la fortuna. Dudo si quiero conocer la mía.",
                "Las carpas cerradas me tiran mucho más que las abiertas.",
            },
            jovial = {
                "¡La feria! Me siento [preparado|preparada] para fallar en todos los juegos con gran estilo.",
                "Silas Lunanegra estará frotándose las manos. Mi bolsa tiembla.",
                "Tanta rareza junta, y yo [convencido|convencida] de que esta vez sí me toca premio.",
            },
        },
    },
})

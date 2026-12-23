local _, FRP = ...

-- Brazilian Portuguese (ptBR): journal drafts written in a city or an inn while a feast is on.
FRP.addLanguage("pt", { feasts = {
    voiledhiver = {
        rustre = {
            "Véu de Inverno. A cidade tá toda melosa. Até que não acho ruim, não espalha.",
            "Todo mundo falando de presente. Tô de olho em quem tá falando do meu.",
            "Papai Inverno pra cá, Papai Inverno pra lá. Esse velho tem fama, viu?",
        },
        noble = {
            "O Véu de Inverno abranda os rostos mais severos. Contemplo isso com gosto.",
            "Há uma alegria mansa nas ruas, e as vozes soam mais generosas que de costume.",
            "Vejo embrulhos passarem de mão em mão. A generosidade anda às claras.",
        },
        mysterious = {
            "Véu de Inverno. Cada embrulho que passa é uma pergunta sem resposta.",
            "Todos sorriem. Observo quem sorri demais e anoto em silêncio.",
            "Há segredos em toda parte nesta época, e a maioria vem com laço.",
        },
        jovial = {
            "Véu de Inverno! Estou [cercado|cercada] de alegria e não tenho como escapar.",
            "Olho cada embrulho como se fosse meu. Algum há de ser, não é possível.",
            "Até os rabugentos cantarolam. Se isso pega, estou [perdido|perdida]!",
        },
    },
    solstice = {
        rustre = {
            "Festival do Fogo. O povo tá animado que só vendo. Festa boa é com chama.",
            "Solstício, né? Até o ar parece mais aceso. Gosto disso.",
            "Fogueira, lenha, faísca... Tô [doido|doida] pra ver onde isso vai dar.",
        },
        noble = {
            "O Festival do Fogo traz às ruas um júbilo que me alegra testemunhar.",
            "As vozes se erguem como labaredas. A estação pede celebração.",
            "Há um brilho de festa nos olhares. O Solstício cumpre o seu ofício.",
        },
        mysterious = {
            "Tanta gente atrás da luz do fogo. Poucos reparam nas sombras.",
            "Solstício. As chamas atraem a todos, e eu reparo em quem fica para trás.",
            "Há algo antigo nesse costume do fogo. A cidade finge não saber.",
        },
        jovial = {
            "Festival do Fogo! Já vi três pessoas de sobrancelha chamuscada.",
            "A cidade anda em brasa. Eu só cuido para não virar lenha.",
            "Solstício e gente animada. Difícil ficar de cara fechada, e olha que tento!",
        },
    },
    sanssaint = {
        rustre = {
            "Noturnália. Abóbora pra todo lado que se olha. Esse pessoal leva a sério.",
            "Gostosura pra cá, travessura pra lá. Tô de olho em quem tá rindo demais.",
            "Tem a história do cavaleiro sem cabeça. Que ele procure a dele bem longe de mim.",
        },
        noble = {
            "Noturnália. A liberdade dos Renegados é lembrada, e a lembrança impõe respeito.",
            "As abóboras sorriem nas ruas. Há festa, e por trás dela uma história grave.",
            "Vejo travessuras e risos, e penso em quanto vale não ter senhor.",
        },
        mysterious = {
            "Noturnália. Há máscaras por toda parte, e algumas parecem rostos.",
            "As abóboras vigiam a cidade. Não sou eu quem vai contrariá-las.",
            "Contam do cavaleiro em voz baixa. As pausas dizem mais que a história.",
        },
        jovial = {
            "Noturnália! Tem abóbora com um sorriso mais bonito que o meu. Que afronta.",
            "Todo mundo se fantasiando. Ando sem saber quem é monstro e quem é vizinho!",
            "Gostosuras e travessuras no ar. Torço pela primeira e temo a segunda.",
        },
    },
    amour = {
        rustre = {
            "O Amor Está No Ar, dizem. Pra mim é um cheiro enjoado que não vai embora.",
            "Guarda com presentinho na mão. Já vi que não se respeita mais nada.",
            "É cada suspiro nesta cidade que dá vontade de abrir as janelas.",
        },
        noble = {
            "Há ternura nas ruas. Os presentes trocados revelam afetos antes calados.",
            "Até a guarda parece enternecida. O amor não escolhe posto nem armadura.",
            "Observo os que se querem bem, e a cidade me parece menos dura.",
        },
        mysterious = {
            "Presentes mudam de mão sem nome algum. Alguém sabe mais do que diz.",
            "O Amor Está No Ar. E no ar também correm boatos, olhares e bilhetes.",
            "Sorrisos furtivos em cada esquina. Guardo o que percebo para mim.",
        },
        jovial = {
            "O Amor Está No Ar! Desvio como posso, mas ele vem de todo lado.",
            "Todo mundo trocando mimos. Fico aqui, com ar de quem não liga. Quase convence.",
            "Se mais alguém suspirar perto de mim, suspiro junto, por educação.",
        },
    },
    enfants = {
        rustre = {
            "Semana das Crianças. É guri correndo, guri perguntando, guri em todo canto.",
            "Essa molecada olha pra gente como se fosse herói. Tô sem saber o que fazer.",
            "Barulheira de criança na cidade. Ruim não é. Só não conta que eu disse.",
        },
        noble = {
            "Vejo os olhos dos órfãos diante dos aventureiros e sinto o peso do exemplo.",
            "A Semana das Crianças lembra por quem, afinal, se guardam as muralhas.",
            "O riso das crianças corre pelas ruas. Raramente a cidade soa tão bem.",
        },
        mysterious = {
            "As crianças observam tudo. Passo a escolher melhor os meus gestos.",
            "Um órfão sabe esperar em silêncio. Reconheço esse silêncio.",
            "Semana das Crianças. Há perguntas miúdas que ninguém ousa responder.",
        },
        jovial = {
            "Criança por toda parte! Endireito a postura, caso alguém procure um herói.",
            "Semana das Crianças. Há críticos muito pequenos medindo cada passo meu.",
            "A cidade ri alto e fininho. Até eu ando fazendo careta sem perceber.",
        },
    },
    artifices = {
        rustre = {
            "Festa do foguetório. Todo mundo esperando foguete, e eu fingindo que nem ligo.",
            "Fogos em toda capital, dizem. Barulho bom, desse eu não reclamo.",
            "A cidade tá em festa e falando alto. Fazia falta um pouco de bagunça.",
        },
        noble = {
            "Azeroth comemora, e é doce ver povos tão distintos partilharem a alegria.",
            "Os fogos dão à cidade um ar solene e festivo ao mesmo tempo.",
            "Há expectativa em cada rosto. Espera-se o próximo clarão como uma boa nova.",
        },
        mysterious = {
            "Na hora dos fogos, todos olham para o alto. Eu olho para quem não olha.",
            "Fogos e multidão alegre. Excelente ocasião para assuntos discretos.",
            "Um clarão de fogos revela rostos. Há quem prefira a penumbra.",
        },
        jovial = {
            "Festa de fogos! Meu sossego já pediu licença e sumiu.",
            "Já ensaio o pulo para o próximo estouro. Chamo isso de dança.",
            "Azeroth em festa! Faço cara de quem organizou tudo.",
        },
    },
    jardin = {
        rustre = {
            "Jardinova. Gente feita revirando moita atrás de ovo. Vai entender.",
            "Ovo, ovo, ovo. Essa cidade endoidou, e quase me deu vontade.",
            "Cestinha pra lá, cestinha pra cá. Essa festa é mansa, mas é divertida.",
        },
        noble = {
            "A Jardinova traz à cidade uma leveza que convém aos ânimos cansados.",
            "Há inocência nessa busca por ovos, e a cidade a veste bem.",
            "Cores e cestos pelas ruas. A vida insiste em florescer, e isso me comove.",
        },
        mysterious = {
            "Jardinova. Todos procuram o escondido. Para alguns, não é novidade.",
            "Ovos bem ocultos, dizem. A cidade guarda coisas maiores que ovos.",
            "Quem esconde sorri diferente de quem procura. É fácil distinguir.",
        },
        jovial = {
            "Jardinova! Já me pego olhando debaixo dos bancos, só por via das dúvidas.",
            "A cidade cheia de cestos, e a minha dignidade pendurada em um deles.",
            "Todo mundo atrás de ovo. Eu, [muito sério|muito séria], fingindo que não.",
        },
    },
    lunaire = {
        rustre = {
            "Festival da Lua. Os anciãos tão sendo paparicados. Merecem, vai.",
            "Foguete e banquete por causa da lua. Esses druidas não são bobos.",
            "A cidade anda falando dos antigos. Me deu uma saudade de ouvir bronca.",
        },
        noble = {
            "O Festival da Lua convida a honrar os anciãos. Atendo ao convite com o peito grato.",
            "Celebra-se um mal vencido há muito. A memória também é uma vitória.",
            "Os fogos e as vozes sobem juntos. Há reverência no meio da alegria.",
        },
        mysterious = {
            "A lua preside a festa e não diz nada. Sabe o que os anciãos calam.",
            "Um mal antigo foi vencido, dizem. Dizem depressa, e mudam de assunto.",
            "Os anciãos sorriem como quem já viu o fim de muitas histórias.",
        },
        jovial = {
            "Festival da Lua! Tanta gente honrando os velhos que já quero envelhecer.",
            "Banquete, fogos e conselhos de ancião. Fico com os dois primeiros!",
            "A lua está famosa nestes dias. Sinto uma pontinha de inveja.",
        },
    },
    moissons = {
        rustre = {
            "Colheita. Todo mundo falando dos que caíram. Engulo em seco e fico na minha.",
            "Festa dos heróis. Gosto de ouvir os nomes, mesmo que doa um pouco.",
            "Mesa posta pros caídos. Coisa bonita, sem frescura.",
        },
        noble = {
            "O Festival da Colheita impõe uma doce gravidade. Penso nos que se foram.",
            "Ouço nomes ditos em voz baixa. Cada um deles sustentou alguém.",
            "A memória dos heróis atravessa a cidade. Curvo-me a ela em silêncio.",
        },
        mysterious = {
            "Colheita. Os ausentes ocupam mais espaço que os presentes.",
            "Há quem sorria à mesa e olhe para uma cadeira. Sei reconhecer.",
            "Nomes antigos voltam às conversas. Certas histórias pedem um fim.",
        },
        jovial = {
            "Colheita. Contam os feitos dos caídos, e juro que alguns cresceram bastante.",
            "Até eu fico [calado|calada] nestes dias. Dura pouco, mas é sincero.",
            "Banquete em memória dos bravos. Eles iam querer risada, e eu obedeço.",
        },
    },
    sombrelune = {
        rustre = {
            "Feira de Negraluna. Jogo, prêmio, aposta... Meu bolso que se cuide.",
            "Silas Negraluna armou a feira de novo. Esse aí sabe fazer barulho.",
            "Essa história de ler a sorte me deixa com a pulga atrás da orelha. Tô [curioso|curiosa], pronto.",
        },
        noble = {
            "A Feira de Negraluna desperta um assombro quase infantil nos cidadãos.",
            "Encantam-me as maravilhas que se anunciam de longe. O mundo é vasto e generoso.",
            "Os saltimbancos devolvem à cidade o gosto do espanto. Que dure.",
        },
        mysterious = {
            "A Feira está aberta, Sayge atende, e presságio nunca vem de graça.",
            "Maravilhas exóticas à mostra. Pergunto-me o que não mostram.",
            "Cada visitante traz da Feira um segredo novo, mesmo sem saber.",
        },
        jovial = {
            "Feira de Negraluna! Só de ouvir falar, minhas moedas começam a tremer.",
            "A cidade cheia de gente contando vantagem de jogo. Eu acredito em tudo!",
            "Silas e sua trupe são o assunto do momento. Invejo quem faz malabarismo sem derrubar.",
        },
    },
} })

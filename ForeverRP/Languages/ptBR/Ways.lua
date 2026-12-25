local _, FRP = ...

-- Portuguese (ptBR): the ways of a class (Ways.lua), written in the language, not translated. Mark forms: {ele|ela} for the character
-- (legend), [m|f] for oneself (notes, says). The addon knows only the class and the way: no fight, companion, weapon or reason.
FRP.addLanguage("pt", { ways = {
    taken = {
        noble = { "Reconheço, enfim, o que há de mais meu no ofício que sigo.", "O que antes era busca tornou-se certeza, e a recebo com gratidão.", "Sei agora de que maneira desejo honrar o meu ofício.", "Há clareza em mim: é assim que pretendo seguir." },
        rough = { "Achei o meu jeito, e ninguém vai me convencer do contrário.", "Agora eu sei pra que eu sirvo de verdade.", "Chega de tatear. É assim que eu faço as coisas.", "Taí: esse jeito é o meu e de mais ninguém." },
        mysterious = { "Algo se assentou em mim, sem alarde.", "A névoa abriu, e do outro lado estava eu.", "Ninguém me disse. Eu simplesmente soube.", "Uma porta que eu nem via se abriu por dentro." },
        jovial = { "Descobri o meu jeito! Estava o tempo todo debaixo do meu nariz.", "Achei o meu lugar no ofício, e nem precisei pedir informação.", "Quem diria: eu levo jeito para alguma coisa!", "Pronto, me encontrei. Podem parar de procurar." },
    },
    changed = {
        noble = { "Mudei de caminho, e o antigo ainda pesa em mim.", "Já não sigo como antes, e levo comigo o que aprendi.", "Mudar não renega o que fui; é dar-lhe outra forma.", "Recomeço noutra senda do mesmo ofício, com humildade." },
        rough = { "Mudei o meu jeito de fazer as coisas, e ainda tô me acostumando.", "O jeito antigo deu o que tinha que dar. Agora é outro.", "Mudei de opinião a meu respeito. Acontece.", "Larguei o costume velho. O novo ainda aperta um pouco, feito bota." },
        mysterious = { "Troquei de pele sem que ninguém visse.", "Fechei uma porta atrás de mim e abri outra.", "Algo em mim mudou de direção, sem barulho.", "A mesma pessoa, outro avesso." },
        jovial = { "Mudei de ideia sobre como fazer tudo. Coisa pouca!", "Vida nova no mesmo ofício. Os velhos hábitos que reclamem.", "Troquei de jeito e já estou tropeçando com entusiasmo.", "Meu eu de antes ficaria espantado. Bem feito para ele." },
    },
    arms = {
        legend = { "Basta ver como {ele|ela} segura uma arma para saber que nada ali é ao acaso.", "Os recrutas tentam imitar a postura {dele|dela} e descobrem que há anos de treino em cada detalhe." },
        note = { "Cada golpe precisa ter um motivo; o resto é barulho.", "Força eu respeito, mas confio mais na mão que sabe onde a ponta vai cair.", "Repito o mesmo movimento até ele sair sem pensar. Só então é meu.", "Gosto de uma arma bem equilibrada como outros gostam de uma boa canção." },
        say = { { "Arma boa não faz milagre. Treino faz.", "Uma boa arma pede mais treino do que palavras." }, { "Repito o mesmo golpe até cansar o braço.", "Repito cada movimento até que ele me pareça natural." }, { "Postura primeiro, força depois. Sempre foi assim.", "Antes da força vem a postura. É no que acredito." } },
        alone = {
            think = { { "revê de olhos fechados a posição dos pés", nil, nil, "eyes body" }, { "gira o pulso devagar ensaiando um golpe que só existe na cabeça", nil, nil, "hand" } },
            tend = { { "passa a pedra de amolar no fio da espada com traços iguais", "sword", nil, "hand" } },
        },
        toward = {
            greet = { { "faz uma breve mesura com a cabeça para {target}", nil, nil, "head" }, { "ergue a mão à altura do ombro e olha com atenção para {target}", nil, nil, "hand" } },
            battle = { { "bate duas vezes no próprio peito e assente para {target}", nil, nil, "hand head" } },
        },
    },
    fury = {
        legend = { "Quando {ele|ela} decide fazer uma coisa, não há meio-termo nem segunda volta.", "Há um fogo nos olhos {dele|dela} que mesmo os valentes preferem não atiçar." },
        note = { "Meio-termo me cansa. Se é para fazer, faço inteiro.", "A raiva é um bicho meu. Melhor soltá-la com rumo do que fingir que não existe.", "Ficar [parado|parada] me custa mais do que qualquer esforço.", "Sinto tudo com força, a alegria e a mágoa também." },
        say = { { "Comigo é tudo ou nada.", "Não sei fazer as coisas pela metade." }, { "Pensar demais me dá coceira.", "Confesso que a demora me impacienta." }, { "Meu pavio é curto, mas o coração é grande.", "Tenho o pavio curto, admito, mas não guardo rancor." } },
        alone = {
            think = { { "aperta os punhos e solta o ar entre os dentes", nil, "selfundead", "hand voice" }, { "anda de um lado para outro como se o chão estivesse quente", nil, "mounted", "body" } },
            tend = { { "aperta as correias com puxões secos", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "abre um sorriso e acena com entusiasmo para {target}", nil, nil, "hand face" }, { "avança alguns passos e saúda {target} com um sorriso aberto", nil, "mounted", "body face" } },
            battle = { { "esfrega as mãos e sorri [animado|animada] para {target}", nil, "mounted", "hand face" } },
        },
    },
    bulwark = {
        legend = { "Enquanto {ele|ela} está de pé, quem vem atrás sabe que há um muro na frente.", "É o tipo de gente que se planta no lugar mais difícil e acha isso a coisa mais natural do mundo." },
        note = { "Não me importo de levar o golpe, desde que o outro chegue inteiro em casa.", "Parece pouco não sair do lugar, mas é isso que segura todo o resto.", "Penso mais nas costas que protejo do que nos golpes que levo.", "Ceder um passo é fácil. Difícil é lembrar quem está atrás desse passo." },
        say = { { "Couro grosso é comigo [mesmo|mesma].", "Suporto bem os golpes; é o que sei oferecer." }, { "Daqui ninguém me arranca.", "Quando firmo os pés, dificilmente saio do lugar." }, { "Prefiro apanhar a ver os outros apanharem.", "Prefiro receber o golpe a ver outro recebê-lo." } },
        alone = {
            think = { { "testa o próprio equilíbrio com os pés bem afastados", nil, "mounted", "body" }, { "mede com os olhos por onde um perigo poderia chegar", nil, nil, "eyes" } },
            tend = { { "repassa a borda do escudo procurando amassados", "shield", nil, "hand eyes" } },
        },
        toward = {
            greet = { { "inclina o tronco num cumprimento firme diante de {target}", nil, "mounted", "body" }, { "chega o corpo para o lado e saúda {target} com a cabeça", nil, "mounted", "head body" } },
            battle = { { "firma os pés no chão e olha para {target} sem vacilar", nil, "mounted", "body eyes" } },
        },
    },
    light = {
        legend = { "Falar com {ele|ela} alivia como tirar as botas depois de uma longa marcha.", "As mãos {dele|dela} têm uma calma que passa para quem as toca." },
        note = { "A Luz não me pede nada além de não fechar a mão a quem precisa.", "Nem toda dor se vê. É dessas que mais tento cuidar.", "Também preciso de consolo às vezes, e a Luz não me nega.", "Curar ensina a ter delicadeza, coisa que não nasceu comigo." },
        say = { { "Onde dói, eu chego com jeito.", "Procuro tratar cada dor com a delicadeza que ela pede." }, { "A Luz dá um jeito em muita coisa.", "A Luz consola onde as palavras não alcançam." }, { "Cara de dor eu reconheço de longe.", "Aprendi a reconhecer o sofrimento, mesmo calado." } },
        alone = {
            think = { { "pousa a mão sobre o peito e pede à Luz por quem sofre", nil, nil, "hand" }, { "contempla a palma da mão como se ainda sentisse um calor ali", nil, nil, "hand eyes" } },
            tend = { { "enrola com cuidado as faixas de linho que leva consigo", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "inclina a cabeça e sorri com brandura para {target}", nil, nil, "head face" }, { "ergue a mão aberta num gesto de paz para {target}", nil, nil, "hand" } },
            battle = { { "sorri para {target} com a serenidade de quem confia na Luz", nil, nil, "face" } },
        },
    },
    aegis = {
        legend = { "Sem que ninguém peça, {ele|ela} acaba sempre do lado de onde vem o perigo.", "Perto {dele|dela}, até quem se assusta com tudo dorme sossegado." },
        note = { "Antes de sentar, procuro a porta. Quero saber o que pode entrar por ela.", "A Luz me deu firmeza para que outros não precisem ter a sua.", "Proteger de verdade é não esperar que se lembrem disso depois.", "Pesa responder pela segurança dos outros. Pesaria mais não responder." },
        say = { { "Perigo, pra chegar aos outros, passa por mim.", "Se houver perigo, faço questão de ser quem o recebe." }, { "Durmo com um olho aberto, de costume.", "Tenho o costume de permanecer alerta, mesmo em repouso." }, { "Cuidar da retaguarda dos outros é comigo.", "Zelar pela segurança alheia é o que me move." } },
        alone = {
            think = { { "observa os arredores como sentinela em seu posto", nil, nil, "eyes" }, { "se planta de braços abertos como quem abriga alguém", nil, "mounted", "body" } },
            tend = { { "confere uma a uma as fivelas da armadura", "metal", nil, "hand" } },
        },
        toward = {
            greet = { { "faz uma reverência curta para {target}", nil, "mounted", "body" }, { "leva a mão à testa e saúda {target} como sentinela", nil, nil, "hand" } },
            battle = { { "põe-se um passo à frente de {target} para lhe dar cobertura", nil, "mounted", "body" } },
        },
    },
    retribution = {
        legend = { "Quem tem a consciência suja costuma desviar os olhos quando {ele|ela} se aproxima.", "Há coisas que ninguém se atreve a fazer na frente {dele|dela}, e com razão." },
        note = { "A Luz ilumina também o que alguns prefeririam esconder.", "Não gosto de vingança, gosto de contas acertadas.", "Injustiça engolida me fica atravessada na garganta.", "Antes de condenar, quero ter certeza. Depois, não volto atrás." },
        say = { { "Quem deve, um dia paga. Eu acredito nisso.", "Creio que toda dívida de sangue um dia se acerta." }, { "Covardia contra os fracos me faz ferver o sangue.", "Não suporto a crueldade contra quem não pode se defender." }, { "Comigo, o errado tem nome de errado.", "Prefiro chamar o mal pelo nome, sem rodeios." } },
        alone = {
            think = { { "repete em voz baixa as palavras de um juramento", nil, nil, "voice" }, { "cerra o punho e ergue o queixo como diante de um culpado", nil, nil, "hand face" } },
            tend = { { "esfrega uma mancha da armadura até o metal voltar a brilhar", "metal", nil, "hand" } },
        },
        toward = {
            greet = { { "inclina a cabeça com firmeza para {target} em sinal de respeito", nil, nil, "head" }, { "leva o punho fechado ao coração em saudação a {target}", nil, nil, "hand" } },
            battle = { { "endireita os ombros e olha para {target} com a certeza de quem luta pelo que é justo", nil, nil, "body eyes" } },
        },
    },
    beasts = {
        legend = { "Até bicho arisco parece sossegar perto {dele|dela}.", "{Ele|Ela} olha um animal e sabe se é fome, medo ou só manha." },
        note = { "Os bichos não mentem. Talvez por isso eu goste tanto da companhia deles.", "Um rosnado, uma orelha em pé, um rabo baixo: está tudo dito, para quem presta atenção.", "Um bicho bem tratado vale mais que três ordens gritadas.", "Às vezes falo com os animais como se fossem gente. Com alguns, rende mais." },
        say = { { "Entendo mais de bicho que de gente.", "Confesso que entendo melhor os animais do que as pessoas." }, { "Em matéria de amizade, fera não falha.", "A lealdade de um animal é das coisas que mais prezo." }, { "Saio cheirando a pelo e nem ligo.", "Perdoe os pelos na roupa; são os ossos do ofício." } },
        alone = {
            think = { { "imita baixinho o chamado de um pássaro", nil, nil, "voice" }, { "sorri como quem se lembra das manias de um bicho querido", nil, nil, "face" } },
            tend = { { "cata um por um os pelos presos na roupa", nil, nil, "hand eyes" } },
        },
        toward = {
            greet = { { "sorri para {target} e ergue a mão sem movimentos bruscos", nil, nil, "face hand" }, { "vira um pouco o corpo para não encarar {target} de frente e acena com a cabeça", nil, nil, "body head" } },
            battle = { { "assobia baixinho duas notas para avisar {target} de que está a postos", nil, nil, "voice" } },
        },
    },
    marksman = {
        legend = { "{Ele|Ela} enxerga o que os outros só percebem quando já está em cima.", "A calma no olhar {dele|dela} faz pensar que a distância não existe." },
        note = { "Gosto do silêncio antes do tiro, porque nele tudo fica claro.", "Antes de disparar, aquieto tudo por dentro. O tiro começa aí.", "Reparo em coisas miúdas ao longe e tropeço nas que estão perto.", "Quando erro, não culpo o vento. Volto ao ponto onde a mão tremeu." },
        say = { { "Um tiro só, e bem dado.", "Um só disparo certeiro basta, quase sempre." }, { "De longe eu vejo melhor que de perto.", "Meus olhos se sentem mais à vontade nas grandes distâncias." }, { "Mão quieta, olho aberto. É o segredo.", "Mão firme e olhar atento: não há outro segredo." } },
        alone = {
            think = { { "fecha um olho e mede um ponto distante com o polegar", nil, nil, "hand eyes" }, { "fixa o horizonte sem piscar", nil, nil, "eyes" } },
            tend = { { "massageia os dedos um a um para mantê-los ágeis", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "ergue dois dedos em saudação discreta para {target}", nil, nil, "hand" }, { "leva a mão acima dos olhos como quem avista longe e acena para {target}", nil, nil, "hand eyes" } },
            battle = { { "mostra a {target} por gestos que vai dar cobertura de longe", nil, nil, "hand eyes" } },
        },
    },
    survival = {
        legend = { "Mesmo no meio do nada, {ele|ela} dá um jeito de ter fogo aceso e jantar.", "Onde os outros veem só mato, {ele|ela} vê caminho, remédio e almoço." },
        note = { "Rastro é como carta escrita; é só saber ler.", "Guardo barbante, pederneira e anzóis de sobra. Um dia ainda me agradeço.", "Uma boa armadilha trabalha enquanto eu descanso.", "O ermo não é contra ninguém. Só não perdoa distração." },
        say = { { "Já jantei raiz e não reclamei.", "Aprendi a me contentar com o que a terra oferece." }, { "Nó bem dado já me salvou o couro.", "Um nó bem feito pode valer mais do que ouro." }, { "Teto de estrelas me serve muito bem.", "Não me incomoda dormir sob o céu aberto." } },
        alone = {
            think = { { "procura pegadas no chão por força do hábito", nil, nil, "eyes" }, { "trança e destrança um pedaço de corda sem olhar", nil, nil, "hand" } },
            tend = { { "remenda o alforje com pontos firmes", nil, nil, "hand eyes" } },
        },
        toward = {
            greet = { { "cumprimenta {target} com um aceno rápido e um meio sorriso", nil, nil, "hand face" }, { "acena para {target} como quem cruza com alguém numa trilha", nil, nil, "hand" } },
            battle = { { "confere num olhar se {target} tem tudo de que precisa", nil, nil, "eyes" } },
        },
    },
    assassin = {
        legend = { "Nunca se sabe há quanto tempo {ele|ela} está observando.", "Ninguém aceita uma bebida {dele|dela} sem pensar duas vezes, e {ele|ela} parece achar graça." },
        note = { "Sei quais ervas curam e quais calam. A diferença às vezes é só a dose.", "Todo mundo tem um hábito, e todo hábito é uma fresta.", "Não sinto raiva no serviço. Raiva faz a mão errar.", "Um frasco pequeno exige mais respeito do que muita lâmina grande." },
        say = { { "Não bebo nada sem cheirar antes.", "Tenho o hábito de cheirar a taça antes de beber." }, { "Eu reparo nos costumes das pessoas. Mania.", "Observar os hábitos alheios é um velho vício meu." }, { "De veneno eu entendo um bocado.", "Conheço bem os venenos e trato esse saber com cautela." } },
        alone = {
            think = { { "examina um frasquinho com atenção", nil, nil, "hand eyes" }, { "conta em silêncio nos dedos como quem calcula uma dose", nil, nil, "hand" } },
            tend = { { "limpa o fio da adaga sem tocar nele com a pele", "dagger", nil, "hand" } },
        },
        toward = {
            greet = { { "sorri com discrição para {target} e inclina o queixo", nil, nil, "face head" }, { "leva um dedo à têmpora num cumprimento cortês a {target}", nil, nil, "hand" } },
            battle = { { "troca com {target} um olhar de cumplicidade", nil, nil, "eyes" } },
        },
    },
    combat = {
        legend = { "Em briga de taberna, é melhor estar do mesmo lado que {ele|ela}.", "{Ele|Ela} tem o sorriso de quem já calculou a saída e prefere ficar." },
        note = { "Gosto de olhar o outro de frente. O resto a gente resolve no reflexo.", "Coragem é metade do serviço; a outra metade é não perder o pé.", "Uma finta bem feita me dá mais alegria do que um golpe forte.", "Falo alto, piso leve e penso ligeiro. Foi assim que aprendi a me virar." },
        say = { { "Briga eu não procuro. Mas também não corro dela.", "Não busco confusão, mas tampouco fujo dela." }, { "Meus pés pensam antes de mim.", "Devo muito à ligeireza dos meus pés." }, { "Jogo limpo quando o outro joga. Quase sempre.", "Jogo limpo sempre que o outro lado permite." } },
        alone = {
            think = { { "gira uma moeda entre os nós dos dedos", nil, nil, "hand" }, { "dá passos curtos para os lados como num duelo imaginário", nil, "mounted", "body" } },
            tend = { { "ajusta o cinto e confere se tudo sai fácil", nil, nil, "hand body" } },
        },
        toward = {
            greet = { { "faz um floreio ligeiro com os dedos para {target}", nil, nil, "hand" }, { "sorri de lado e faz meia mesura para {target}", nil, "mounted", "body face" } },
            battle = { { "estala o pescoço e sorri para {target} de olho no que vem por aí", nil, "mounted", "head face eyes" } },
        },
    },
    subtlety = {
        legend = { "Só se nota que {ele|ela} estava ali quando já foi embora.", "Há quem jure ter conversado com {ele|ela} e não consiga descrever por onde saiu." },
        note = { "O melhor lugar de uma sala é aquele para onde ninguém olha.", "Aprendi o nome de cada tábua que range. Elas me denunciariam.", "Ser [esquecido|esquecida] depressa é um elogio no meu ofício.", "Há um conforto na sombra que a luz do dia não entende." },
        say = { { "Se não me viram chegar, fiz direito.", "Chegar sem ser [notado|notada] é uma cortesia que cultivo." }, { "Falo pouco e escuto tudo.", "Falo pouco e ouço com atenção tudo o que se diz." }, { "Canto escuro, pra mim, é poltrona.", "Sinto-me à vontade onde há pouca claridade." } },
        alone = {
            think = { { "puxa o capuz e deixa o rosto na sombra", "hood", nil, "head hand" }, { "experimenta um passo sem fazer o menor ruído", nil, "mounted", "body" } },
            tend = { { "envolve em pano as fivelas que tilintam", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "acena para {target} com a mão junto ao corpo", nil, nil, "hand" }, { "faz um aceno de cabeça breve e discreto para {target}", nil, nil, "head" } },
            battle = { { "encosta o ombro no de {target} por um instante", nil, "mounted outofreach", "body contact" } },
        },
    },
    discipline = {
        legend = { "Pode o mundo cair que a voz {dele|dela} não sobe um tom.", "{Ele|Ela} pensa antes de falar, e quem ouve acaba fazendo o mesmo." },
        note = { "Uma mente arrumada é uma casa onde o medo não acha onde se esconder.", "Para amparar os outros, preciso antes me manter de pé por dentro.", "A ordem da mente não vem de graça. Eu a arrumo um pouco por vez.", "Domar um pensamento ruim dá mais trabalho do que parece a quem olha." },
        say = { { "Cabeça no lugar é meio caminho.", "Procuro manter o espírito em ordem antes de agir." }, { "Não falo tudo o que penso. Ainda bem.", "Nem tudo o que me ocorre merece ser dito." }, { "Fé sem rédea vira bagunça.", "Para mim, a fé pede método e constância." } },
        alone = {
            think = { { "conta cada respiração de olhos fechados", nil, "selfundead", "eyes body" }, { "recita em silêncio uma velha regra de conduta", nil, nil, "voice" } },
            tend = { { "alisa as dobras da roupa até não sobrar nenhuma", nil, nil, "hand body" } },
        },
        toward = {
            greet = { { "endireita a postura e faz uma saudação respeitosa a {target}", nil, nil, "body" }, { "fecha os olhos por um instante e inclina a cabeça para {target}", nil, nil, "eyes head" } },
            battle = { { "junta o indicador e o polegar e pede a {target} atenção e paciência", nil, nil, "hand" } },
        },
    },
    holy = {
        legend = { "Mesmo quem não crê em nada prefere a companhia {dele|dela} nas horas ruins.", "A fé {dele|dela} não faz sermão: senta ao lado e escuta." },
        note = { "A fé se cansa menos quando é repartida.", "Nem sempre posso curar. Ficar ao lado eu sempre posso.", "Sou [grato|grata] a quem aceita ajuda; não é coisa fácil de aceitar.", "Peço pelos outros com mais jeito do que peço por mim." },
        say = { { "Fé eu tenho de sobra, e não cobro nada.", "Tenho fé bastante para repartir sem nada pedir." }, { "Tristeza repartida pesa menos.", "Creio que nenhuma dor deveria ser carregada a sós." }, { "Rezo até por quem resmunga de reza.", "Costumo rezar também por quem não acredita em preces." } },
        alone = {
            think = { { "junta as mãos e murmura uma prece curta", nil, nil, "hand voice" }, { "sorri com brandura ao recordar alguém que melhorou", nil, nil, "face" } },
            tend = { { "lava as mãos com o vagar de quem cumpre um rito", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "une as palmas e faz uma leve vênia a {target}", nil, nil, "hand head" }, { "recebe {target} com um sorriso acolhedor e a mão aberta", nil, nil, "hand face" } },
            battle = { { "pousa a mão no ombro de {target} em sinal de apoio", nil, "mounted outofreach", "hand contact" } },
        },
    },
    shadow = {
        legend = { "Há quem baixe a voz perto {dele|dela}, por via das dúvidas.", "Os olhos {dele|dela} parecem ouvir o que a boca dos outros não disse." },
        note = { "Há sussurros que não são meus. Escuto, mas não obedeço.", "A fé também tem sombra, e eu a conheço bem.", "Conheço os medos que a mente inventa. Isso não me livra dos meus.", "Onde os outros acendem uma vela, eu espero os olhos se acostumarem." },
        say = { { "Ouço coisas que os outros não ouvem.", "Escuto coisas que a maioria das pessoas não percebe." }, { "A cabeça da gente é um porão fundo.", "A mente tem porões que poucos ousam visitar." }, { "Nem toda reza é bonita de ouvir.", "Há preces que não se fazem em voz alta." } },
        alone = {
            think = { { "inclina a cabeça como quem escuta um sussurro", nil, nil, "head" }, { "murmura sílabas que não pertencem a conversa nenhuma", nil, nil, "voice" } },
            tend = { { "esfrega as têmporas até aquietar os pensamentos", nil, nil, "hand head" } },
        },
        toward = {
            greet = { { "inclina a cabeça bem devagar para {target}", nil, nil, "head" }, { "abre lentamente os dedos num aceno enigmático para {target}", nil, nil, "hand face" } },
            battle = { { "põe-se ao lado de {target} e lhe passa com o olhar uma calma estranha", nil, "mounted", "body eyes" } },
        },
    },
    elements = {
        legend = { "Dizem que o tempo muda de humor quando {ele|ela} se zanga.", "{Ele|Ela} fala da terra, do fogo e do raio como quem fala de parentes geniosos." },
        note = { "No raio não se manda. Pede-se, e ele vem se quiser.", "Debaixo dos pés há algo antigo que não dorme. Gosto de saber que escuta.", "Chamar o fogo é a parte fácil. Difícil é despedi-lo com educação.", "O ar fica com gosto de metal antes da trovoada. Essa hora é minha." },
        say = { { "Trovão pra mim é conversa boa.", "Para mim, o trovão é uma voz antiga e familiar." }, { "Peço licença até pra pedra.", "Tenho o costume de pedir licença aos elementos." }, { "Fogo tem gênio; eu respeito.", "Trato o fogo com o respeito que ele exige." } },
        alone = {
            think = { { "ergue o rosto como quem cheira uma tempestade", "outdoors", nil, "head face" }, { "bate o pé no chão e espera a resposta da terra", nil, "mounted", "body" } },
            tend = { { "esfarela um torrão entre os dedos e o devolve ao chão", "outdoors", "mounted", "hand" } },
        },
        toward = {
            greet = { { "acena para {target} de braço erguido como quem chama o vento", nil, nil, "hand" }, { "volta a palma para o céu e depois para a terra em saudação a {target}", nil, nil, "hand" } },
            battle = { { "pisa firme no chão e convida {target} com um gesto a fazer o mesmo", nil, "mounted", "body hand" } },
        },
    },
    enhancement = {
        legend = { "{Ele|Ela} luta de perto, e há quem jure sentir o cheiro de chuva quando o braço {dele|dela} desce.", "Não é o tamanho do braço que impressiona: parece que o próprio vento o empurra." },
        note = { "Os elementos, comigo, não ficam de longe: moram no meu braço.", "Um formigamento nos dedos me avisa que o raio está perto.", "Gosto de estar onde o golpe acontece, com a terra firme debaixo de mim.", "Força emprestada se devolve com respeito. Nunca me esqueço disso." },
        say = { { "Meu braço tem parte com o trovão.", "Há em meus braços um pouco da força da tempestade." }, { "Sou de chegar junto, não de ficar lá atrás.", "Prefiro estar perto, onde posso sentir o combate." }, { "Vento nas costas e pé no chão, e tô feliz.", "Com o vento às costas e a terra sob os pés, nada me falta." } },
        alone = {
            think = { { "abre e fecha os dedos como se sentisse faíscas neles", nil, nil, "hand" }, { "gira os ombros para soltar a força presa nos braços", nil, nil, "body" } },
            tend = { { "enrola tiras de couro em volta dos punhos", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "ergue o punho bem alto num cumprimento alegre a {target}", nil, nil, "hand face" }, { "acena para {target} com um amplo e vigoroso movimento do braço", nil, nil, "body" } },
            battle = { { "dá dois socos no ar para animar {target}", nil, nil, "hand" } },
        },
    },
    waters = {
        legend = { "A voz {dele|dela} acalma como barulho de riacho em noite quente.", "{Ele|Ela} cuida dos outros sem pressa, do jeito que a maré lava a areia." },
        note = { "A água não briga com a pedra. Contorna, e no fim a alisa.", "Cada fonte tem um sabor, e eu guardo todos na memória.", "Lavar, dar de beber, esperar: muito remédio começa assim.", "Tem dias em que sou maré baixa. Também faz parte do mar." },
        say = { { "Um gole de água fresca ajeita muita coisa.", "Um pouco de água fresca faz mais do que se imagina." }, { "Sou de correr manso, igual rio largo.", "Procuro levar a vida como um rio de curso sereno." }, { "Água e conversa boa não se negam.", "Água fresca e um ouvido atento, nunca os nego." } },
        alone = {
            think = { { "balança o cantil junto ao ouvido e escuta a água", nil, nil, "hand head" }, { "murmura uma cantiga que sobe e desce como a maré", nil, nil, "voice" } },
            tend = { { "molha um pano e o passa no rosto e no pescoço", nil, nil, "hand face" } },
        },
        toward = {
            greet = { { "desenha uma onda no ar com a mão e sorri para {target}", nil, nil, "hand face" }, { "inclina-se com suavidade e sorri para {target}", nil, "mounted", "body face" } },
            battle = { { "respira devagar junto de {target} para marcar um ritmo tranquilo", nil, "selfundead selftauren", "body" } },
        },
    },
    arcane = {
        legend = { "{Ele|Ela} responde a uma pergunta simples com três teorias e um diagrama.", "Há sempre um pouco de tinta nos dedos {dele|dela} e uma ideia pela metade." },
        note = { "A magia tem gramática. Ainda tropeço nas exceções, e adoro.", "Acordo com uma dúvida e só sossego quando ela vira duas.", "Gosto do instante em que os números fecham e o ar começa a zumbir.", "Anoto até o que parece bobagem. Bobagens já me explicaram muita coisa." },
        say = { { "Mágica sem estudo é só fogo de palha.", "A magia sem estudo não passa de um brilho vazio." }, { "Pergunta difícil é meu prato favorito.", "Nada me alegra tanto quanto uma questão difícil." }, { "Tudo tem uma fórmula. Até sopa.", "Acredito que quase tudo se deixa explicar por uma fórmula." } },
        alone = {
            think = { { "traça no ar um diagrama que ninguém mais vê", nil, nil, "hand" }, { "refaz um cálculo de cabeça movendo os lábios", nil, nil, "head" } },
            tend = { { "limpa uma mancha de tinta dos dedos", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "acena com o ar pensativo e um sorriso para {target}", nil, nil, "hand face" }, { "traça com o dedo um pequeno floreio luminoso para saudar {target}", nil, nil, "hand" } },
            battle = { { "levanta três dedos para {target} e vai baixando um a um em contagem", nil, nil, "hand" } },
        },
    },
    fire = {
        legend = { "A paciência {dele|dela} dura o mesmo que um graveto seco.", "Quando {ele|ela} se anima, quem está perto jura que a sala esquentou." },
        note = { "Há uma brasa em mim que não se apaga nem quando eu queria.", "Faísca, palha, sopro. Sei onde isso vai dar, e por isso meço o sopro.", "O fogo aquece a casa e também a devora. Não me esqueço de nenhuma das duas coisas.", "Esperar me queima por dentro mais do que qualquer chama." },
        say = { { "Gênio quente, é o que dizem de mim.", "Dizem que tenho o gênio inflamável, e não discordo." }, { "Frio comigo não se cria.", "O frio raramente resiste à minha companhia." }, { "Se é pra fazer, que seja já.", "Confesso que prefiro agir de imediato." } },
        alone = {
            think = { { "tamborila os dedos com impaciência", nil, nil, "hand" }, { "estala os dedos como se quisesse tirar deles uma faísca", nil, nil, "hand" } },
            tend = { { "sacode a fuligem das mangas", nil, nil, "hand body" } },
        },
        toward = {
            greet = { { "acende uma faísca entre os dedos em saudação a {target}", nil, nil, "hand" }, { "levanta as duas mãos ao ver {target} e sorri", nil, nil, "hand face" } },
            battle = { { "bate a mão no próprio braço e mostra a {target} que está [pronto|pronta] para começar", nil, nil, "hand" } },
        },
    },
    frost = {
        legend = { "Ninguém {o|a} viu perder a cabeça, e olha que já tentaram.", "O olhar {dele|dela} esfria uma discussão antes que ela comece." },
        note = { "Primeiro esfrio a cabeça, depois respondo. Poupa muito arrependimento.", "Cada floco tem o seu desenho. A precisão também é bonita.", "Por fora, gelo; por dentro há mais coisa do que mostro.", "Parar uma coisa no lugar, sem quebrá-la, é uma arte delicada." },
        say = { { "Frio não me tira do sério. Quase nada tira.", "Poucas coisas conseguem me fazer perder a calma." }, { "Cabeça fria, resposta curta.", "Prefiro a cabeça fria e as palavras medidas." }, { "Calor e eu nunca nos demos bem.", "O calor jamais me foi boa companhia." } },
        alone = {
            think = { { "observa a geada se formar na ponta dos dedos", nil, nil, "hand eyes" }, { "fica imóvel com o semblante liso de um lago congelado", nil, nil, "face" } },
            tend = { { "esfrega o cajado até tirar dele a última nódoa", "staff", nil, "hand" } },
        },
        toward = {
            greet = { { "saúda {target} com um aceno sereno de cabeça", nil, nil, "head" }, { "faz com dois dedos um gesto contido de cumprimento para {target}", nil, nil, "hand" } },
            battle = { { "repassa com {target} o essencial em poucos gestos precisos", nil, nil, "hand" } },
        },
    },
    affliction = {
        legend = { "Quem {o|a} contraria costuma ter uma semana péssima e não saber por quê.", "{Ele|Ela} sorri como quem pode esperar muito mais do que os outros." },
        note = { "Uma maldição bem tecida não grita. Vai roendo, fio por fio.", "Nada definha de repente. Há sempre um começo que ninguém notou.", "Guardo mágoas em boa ordem. Algumas ainda vão servir.", "O que cresce devagar quase nunca é arrancado a tempo, seja erva, dívida ou praga." },
        say = { { "Eu não me vingo na hora. Deixo amadurecer.", "Não costumo ter pressa em acertar as minhas contas." }, { "Tenho boa memória pra desaforo.", "Guardo muito bem na memória cada descortesia." }, { "Coisa murcha também tem sua beleza.", "Vejo certa beleza naquilo que definha." } },
        alone = {
            think = { { "esfrega uma folha seca até virar pó", nil, nil, "hand" }, { "sorri de leve ao repassar uma lista de desafetos", nil, nil, "face" } },
            tend = { { "ata com linha preta um saquinho de ervas secas", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "dirige a {target} um sorriso cortês e demorado em cumprimento", nil, nil, "face" }, { "recua um passo e faz uma reverência educada a {target}", nil, "mounted", "body head" } },
            battle = { { "sorri com paciência para {target} como quem diz que tudo vem a seu tempo", nil, nil, "face" } },
        },
    },
    demons = {
        legend = { "{Ele|Ela} dá uma ordem em voz baixa de um jeito que não admite réplica.", "Antes de fechar trato com {ele|ela}, convém ler cada palavra duas vezes." },
        note = { "Um demônio obedece enquanto não acha uma brecha. Eu cuido das brechas.", "A minha vontade é a corrente. Se ela afrouxa, sou eu quem paga.", "Palavras têm preço. Peso cada uma antes de entregá-la.", "Dominar a própria vontade é mais difícil que dominar qualquer criatura." },
        say = { { "Trato é trato. Eu leio as letras miúdas.", "Cumpro o que acerto, e leio com atenção o que assino." }, { "Quem manda em mim sou eu, e mais ninguém.", "A minha vontade não se dobra com facilidade." }, { "Tudo tem preço. Só pergunto qual antes.", "Nada é de graça; prefiro saber o preço de antemão." } },
        alone = {
            think = { { "ensaia em voz baixa as palavras de um pacto", nil, nil, "voice" }, { "esboça com o dedo os traços de um círculo de contenção", nil, nil, "hand" } },
            tend = { { "limpa dos dedos o pó de giz", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "descreve com a mão um gesto formal de saudação a {target}", nil, nil, "hand" }, { "ergue a cabeça e dirige a {target} um cumprimento de cortesia medida", nil, nil, "head" } },
            battle = { { "assente para {target} como quem confirma um acordo", nil, nil, "head" } },
        },
    },
    destruction = {
        legend = { "Onde {ele|ela} perde a paciência, costuma sobrar pouca coisa em pé.", "Há um cheiro de coisa chamuscada que parece {o|a} acompanhar." },
        note = { "Há um poder em mim que só sabe desfazer. Escolho com cuidado para onde ele olha.", "Erguer leva anos; derrubar, um instante. É um peso saber fazer o segundo.", "Sombra e fogo não são mansos. Também não finjo que sou.", "Sutileza tem o seu valor. Só não é o meu forte." },
        say = { { "Delicadeza não é bem o meu ramo.", "Admito que a sutileza não é o meu maior talento." }, { "Sombra e fogo: é disso que eu vivo.", "Meu ofício se faz de sombra e de chama." }, { "Gosto de resolver as coisas de uma vez.", "Prefiro soluções que não deixem nada pendente." } },
        alone = {
            think = { { "fita as próprias mãos como quem vigia um incêndio", nil, nil, "hand eyes" }, { "solta um riso baixo com um brilho sombrio nos olhos", nil, nil, "voice eyes" } },
            tend = { { "espana a cinza das roupas", nil, nil, "hand body" } },
        },
        toward = {
            greet = { { "abre um sorriso franco e acena sem cerimônia para {target}", nil, nil, "hand face" }, { "ergue o queixo depressa num cumprimento sem rodeios a {target}", nil, nil, "head" } },
            battle = { { "estala os nós dos dedos e sorri confiante para {target}", nil, nil, "hand face" } },
        },
    },
    balance = {
        legend = { "{Ele|Ela} consulta o céu como outros consultam um velho amigo.", "Quando todos tomam partido, {ele|ela} é quem lembra que há o outro lado." },
        note = { "Nem só de sol vive a mata. A noite também trabalha.", "Sigo a fase da lua mais do que o calendário.", "Quando uma coisa pesa demais de um lado, sinto no corpo antes de entender.", "As estrelas não têm pressa de me explicar nada, e continuo perguntando." },
        say = { { "Sol e lua se revezam, e eu aprendo com os dois.", "O sol e a lua me ensinam que há um tempo para cada coisa." }, { "Nem tanto ao céu, nem tanto à terra.", "Procuro a justa medida em todas as coisas." }, { "Noite clara me deixa de bom humor.", "Uma noite de luar sempre me alegra o espírito." } },
        alone = {
            think = { { "procura no céu a posição da lua", "night outdoors", nil, "eyes head" }, { "equilibra um graveto na ponta do dedo", nil, nil, "hand" } },
            tend = { { "separa sementes por cor e as guarda", nil, nil, "hand eyes" } },
        },
        toward = {
            greet = { { "cumprimenta {target} com um movimento calmo de cabeça e um sorriso sereno", nil, nil, "head face" }, { "leva a mão ao peito e depois a abre para {target} num cumprimento", nil, nil, "hand" } },
            battle = { { "põe-se lado a lado com {target} e combina por gestos quem olha cada lado", nil, "mounted", "body" } },
        },
    },
    feral = {
        legend = { "{Ele|Ela} fareja encrenca antes que ela dobre a esquina.", "Há algo no andar {dele|dela} que faz os cães latirem e os gatos prestarem respeito." },
        note = { "Há uma fera em mim. Não a enjaulo: negocio com ela.", "Quando penso demais, perco o rumo; quando sigo o faro, acerto.", "Cadeiras, portas, boas maneiras: tudo isso me aperta um pouco.", "O corpo sabe antes da cabeça. Aprendi a não discutir com ele." },
        say = { { "Meu nariz não me engana.", "Confio bastante no meu faro." }, { "Se eu rosnar, é sem querer.", "Caso me escape um rosnado, peço desculpas." }, { "Ficar entre quatro paredes me dá agonia.", "Confesso que me sinto melhor ao ar livre." } },
        alone = {
            think = { { "fareja o ar com o queixo erguido", nil, "selfundead", "head face" }, { "se espreguiça como um grande felino", nil, "mounted selfundead", "body" } },
            tend = { { "coça atrás da orelha com gosto", nil, nil, "hand head" } },
        },
        toward = {
            greet = { { "inclina a cabeça de lado como um animal curioso e ergue a mão para {target}", nil, nil, "head hand" }, { "toca o próprio nariz e acena amistosamente para {target}", nil, nil, "hand head" } },
            battle = { { "sacode o corpo como uma fera antes da caçada e olha [animado|animada] para {target}", nil, "mounted", "body eyes" } },
        },
    },
    restoration = {
        legend = { "Planta que {ele|ela} toca vinga, até a que já tinha sido dada por perdida.", "{Ele|Ela} cuida de gente como de canteiro: com terra nas unhas e sem alarde." },
        note = { "Sob a casca seca quase sempre há um fio verde. Procuro antes de desistir.", "A vida vem devagar, e não a empurro.", "Trago sementes nos bolsos por costume. Sempre aparece um canto de terra.", "Cuidar também é podar, e essa é a parte que me custa." },
        say = { { "Terra debaixo da unha é sinal de dia bom.", "Poucas coisas me alegram como mexer na terra." }, { "Broto novo me ganha na hora.", "Um broto recém-nascido sempre me comove." }, { "Nada tá perdido enquanto tem raiz.", "Enquanto houver raiz, há esperança." } },
        alone = {
            think = { { "revira na palma um punhado de sementes", nil, nil, "hand eyes" }, { "se ajoelha para admirar um matinho que teima em crescer", "outdoors", "mounted", "body eyes" } },
            tend = { { "limpa a terra de baixo das unhas", nil, nil, "hand" } },
        },
        toward = {
            greet = { { "oferece a {target} uma semente na palma da mão à guisa de cumprimento", nil, nil, "hand face" }, { "dirige a {target} um aceno gentil com a cabeça", nil, nil, "head" } },
            battle = { { "passa a {target} num sorriso a certeza de que tudo vai acabar bem", nil, nil, "face" } },
        },
    },
} })

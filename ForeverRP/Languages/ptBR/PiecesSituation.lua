local _, FRP = ...

-- Brazilian Portuguese (ptBR): pieces that suit the moment (rain, snow, sand, a fight just over, a return from the dead,
-- the gear worn), written in the language. Same format as Pieces.lua; "greet" also stands for the introduction and the NPCs.
-- An act or a manner that names a piece of gear needs its flag.

local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local add = FRP.addPieces("pt")

---------------------------------------------------------------- Rough
add("rough", MEET, "acts", {
    { "se sacode feito cachorro molhado na frente de {target}", "rain", "mounted", "body", weak = true, w = 3 },
    { "acena para {target} no meio do aguaceiro", "rain", nil, "hand", w = 3 },
    { "espana a neve dos ombros e acena para {target}", "snow", nil, "hand", w = 3 },
    { "bate os pés na neve diante de {target}", "snow", "mounted selftauren", "body", weak = true, w = 3 },
    { "cospe um bocado de areia antes de cumprimentar {target}", "sand", nil, "voice", w = 3 },
    { "cumprimenta {target} com os olhos apertados por causa da areia", "sand", nil, "eyes head", w = 3 },
    { "limpa a espada na calça e se vira para {target}", "sword afterfight", "mounted", "hand body", weak = true, w = 3 },
    { "apoia a maça no chão e acena para {target}", "mace", "mounted", "hand" },
    { "descansa o machado no ombro e olha para {target}", "axe", nil, "hand eyes", weak = true },
    { "se escora no cajado e observa {target}", "staff", "mounted", "hand eyes", weak = true },
    { "dá um soco no escudo ao ver {target}", "shield", nil, "hand eyes" },
    { "cumprimenta {target} com um peteleco no próprio elmo", "helmet", nil, "hand" },
    { "enfia os polegares no cinto e mede {target}", "belt", "known", "hand eyes", weak = true },
})
add("rough", LEAVE, "acts", {
    { "torce a barba encharcada diante de {target}", "rain beard", nil, "hand", weak = true, w = 3 },
    { "solta o ar com força e se vira para {target}", "afterfight", "selfundead mounted", "body voice", weak = true, w = 2 },
})
add("rough", "battle", "acts", {
    { "sopesa a maça ao lado de {target}", "mace", nil, "hand eyes", weak = true },
    { "cospe no fio do machado e faz sinal para {target}", "axe", nil, "hand voice" },
    { "puxa a espada e se planta ao lado de {target}", "sword", "mounted", "hand body" },
    { "bate no escudo e chama {target} com a cabeça", "shield", nil, "hand head" },
    { "gira a adaga na mão e pisca para {target}", "dagger", nil, "hand face" },
})
add("rough", ALL, "manners", {
    { "pingando por todo lado", "rain", nil, "body", w = 3 }, { "sem dar a mínima para a chuva", "rain", nil, "face", w = 3 },
    { "assoprando as mãos", "snow", "selfundead", "hand voice face", w = 3 }, { "tirando neve da barba", "snow beard", nil, "hand", w = 3 },
    { "esfregando os olhos", "sand", nil, "hand eyes", w = 3 }, { "cuspindo areia", "sand", nil, "voice", mute = true, w = 3 },
    { "limpando o suor da testa", "afterfight", "selfundead rain helmet", "hand", w = 2 }, { "apalpando as próprias costelas", "returned", nil, "hand", w = 2 },
    { "com o elmo todo torto", "afterfight helmet", nil, "head", w = 2 }, { "com cara de quem dormiu demais", "returned", nil, "face", w = 2 },
})
add("rough", MEET, "speech", {
    { "Tá caindo um toró, hein?", "rain", nil, nil, w = 3 }, { "Tô [encharcado|encharcada] até o osso.", "rain", nil, nil, w = 3 }, { "Só pato gosta disso.", "rain", nil, nil, w = 3 },
    { "Minha barba tá pesando o dobro.", "rain beard", nil, nil, w = 3 }, { "Isso tudo vai enferrujar, escreve aí.", "rain metal", nil, nil, w = 3 },
    { "Nem sinto mais os dedos do pé.", "snow", "selfundead selftauren", nil, w = 3 }, { "Tempo bom pra ficar [encostado|encostada] no balcão.", "snow", nil, nil, w = 3 }, { "Isso me lembra a minha terra.", "snow selfdwarf", nil, nil, w = 3 },
    { "Tô mastigando areia até agora.", "sand", nil, nil, w = 3 }, { "Essa areia entra em todo canto.", "sand", nil, nil, w = 3 },
    { "Foi mal o fedor, acabei de sair da porrada.", "afterfight", "selfelf selfskyborne", nil, w = 2 }, { "O pau comeu feio agora há pouco.", "afterfight", "selfelf selfskyborne", nil, w = 2 },
    { "A morte não me quis.", "returned", "selfundead", nil, w = 2 }, { "Voltei de longe. Bem longe.", "returned", nil, nil, w = 2 },
    { "Vi o outro lado. Mal iluminado, viu?", "returned", "selfundead", nil, w = 2 }, { "Morri de novo. A gente acostuma.", "returned selfundead", nil, nil, w = 3 },
    { "Se eu escorregar, cê não viu nada.", "rain", nil, nil, w = 3 }, { "Vaso ruim não quebra, ó eu aqui.", "returned", "selfelf selfskyborne", nil, w = 2 },
})
add("rough", "toast", "speech", {
    { "Pelo menos essa bebida não cai do céu.", "rain", nil, nil, w = 3 }, { "Isso vai descongelar a goela.", "snow", "selfundead", nil, w = 3 }, { "Contra areia na garganta, só isso resolve.", "sand", nil, nil, w = 3 },
    { "Depois da pancadaria, desce redondo.", "afterfight", nil, nil, w = 2 }, { "À minha saúde. Tô precisando.", "returned", "selfundead", nil, w = 2 },
    { "Bebe antes que a chuva batize tudo.", "rain", "inn", nil, w = 3 },
})
add("rough", "battle", "speech", {
    { "Cuidado, que o chão tá liso.", "rain", nil, nil, w = 3 }, { "Pelo menos isso esquenta a gente.", "snow", "selfundead", nil, w = 3 }, { "Bate onde ouvir barulho, que não se vê nada.", "sand", nil, nil, w = 3 },
    { "Minha maça tá entediada.", "mace" }, { "Meu machado tá com sede.", "axe" }, { "Minha espada tá pronta. Eu também.", "sword" }, { "Fica atrás do meu escudo.", "shield", "warrior" },
    { "Dessa vez eu tento não morrer.", "returned", nil, nil, w = 2 }, { "Já peguei o embalo. Bora de novo.", "afterfight", "selfelf selfskyborne", nil, w = 2 },
})
add("rough", "victory", "speech", {
    { "A chuva que limpe essa bagunça.", "rain", nil, nil, w = 3 }, { "Olha só, quase esquentei.", "snow", "selfundead", nil, w = 3 }, { "Comi mais areia do que levei pancada.", "sand", nil, nil, w = 3 },
    { "Minha maça trabalhou bonito.", "mace" }, { "Meu machado mordeu bonito.", "axe" }, { "Meu escudo já viu coisa pior.", "shield" },
    { "Morrer uma vez já tá de bom tamanho.", "returned", "selfundead", nil, w = 2 },
})
add("rough", "thanks", "speech", {
    { "Valeu. Ainda mais com essa chuvarada.", "rain", nil, nil, w = 3 }, { "Valeu. Eu já tava com um pé na cova.", "returned", "selfundead npc", nil, w = 2 },
    { "Valeu. Já tava virando pedra de gelo.", "snow", "selfundead npc", nil, w = 3 },
})
add("rough", "farewell", "speech", {
    { "Sai dessa chuva, hein.", "rain", nil, nil, w = 3 }, { "Entra, antes que enferruje aí mesmo.", "rain armored", "npc", nil, w = 3 }, { "Se agasalha, que o negócio tá feio.", "snow", "undead", nil, w = 3 },
    { "Vê se não engole areia.", "sand", "innkeeper", nil, w = 3 }, { "Por hoje, já bati o bastante.", "afterfight", nil, nil, w = 2 },
    { "Vê se não morre. A volta é comprida.", "returned", "npc undead", nil, w = 2 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "sacode a chuva da capa e saúda {target}", "rain cloak", nil, "hand", w = 3 }, { "faz uma vênia a {target} apesar da chuva", "rain", nil, "head", w = 3 },
    { "limpa a neve da capa e saúda {target}", "snow cloak", nil, "hand", w = 3 }, { "se curva diante de {target} sobre a neve", "snow", "mounted", "body", w = 3 },
    { "baixa a mão que protegia os olhos e saúda {target}", "sand", nil, "hand face", w = 3 },
    { "devolve a espada à bainha e saúda {target}", "sword afterfight", nil, "hand", w = 3 }, { "abaixa a maça e saúda {target}", "mace afterfight", nil, "hand", w = 3 },
    { "tira o elmo para saudar {target}", "helmet", nil, "hand", w = 2 }, { "leva o escudo ao peito e saúda {target}", "shield", nil, "hand" },
    { "firma o cajado e inclina a cabeça para {target}", "staff", nil, "hand head" }, { "tira uma das luvas para acenar a {target}", "gloves", nil, "hand", w = 2 },
})
add("noble", MEET, "acts", {
    { "abriga {target} da chuva sob a aba da capa", "rain cloak", "mounted npc selfshort present", "hand contact", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "cobre {target} com o escudo", "shield", "mounted outofreach", "hand body", w = 2 }, { "desembainha a espada e saúda {target}", "sword", nil, "hand" },
    { "ergue a maça e acena a {target}", "mace", nil, "hand" }, { "alça o machado em saudação a {target}", "axe", nil, "hand" },
})
add("noble", ALL, "manners", {
    { "puxando a capa contra a chuva", "rain cloak", nil, "hand", w = 3 }, { "sem uma queixa sobre a chuva", "rain", nil, "face", w = 3 },
    { "fechando mais a capa", "snow cloak", "selfundead", "hand", w = 3 }, { "resguardando os olhos da areia", "sand", nil, "hand eyes", w = 3 },
    { "endireitando o elmo", "helmet", nil, "hand" }, { "com a gravidade de quem volta de muito longe", "returned", nil, "face", w = 2 },
    { "com flocos de neve sobre os ombros", "snow", nil, "body", w = 3 }, { "com o rosto marcado de areia", "sand", nil, "face", w = 3 },
})
add("noble", LEAVE, "manners", {
    { "recompondo a postura", "afterfight", nil, "body", w = 2 }, { "pousando o escudo no chão", "shield afterfight", "mounted", "hand", w = 2 },
})
add("noble", MEET, "speech", {
    { "Que tempo ingrato para um encontro.", "rain", nil, nil, w = 3 }, { "Convém procurar abrigo.", "rain", nil, nil, w = 3 }, { "Nem esta chuva diminui o prazer de ver você.", "rain", nil, nil, w = 3 },
    { "A neve deixa tudo tão sereno.", "snow", nil, nil, w = 3 }, { "Um frio destes pede uma boa fogueira.", "snow", "selfundead", nil, w = 3 }, { "Esta areia não respeita ninguém.", "sand", nil, nil, w = 3 },
    { "Perdoe o meu estado, venho de um combate.", "afterfight", nil, nil, w = 2 }, { "A morte me devolveu aos vivos. Sei o quanto isso vale.", "returned", "selfundead", nil, w = 2 },
    { "Venho de longe, e é bom ver um rosto amigo.", "returned", nil, nil, w = 2 }, { "A Luz ainda tinha planos para mim.", "returned selfpaladin", nil, nil, w = 3 },
    { "O céu resolveu lavar a todos nós.", "rain", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "Que este brinde nos faça esquecer a chuva.", "rain", nil, nil, w = 3 }, { "Que este gole nos sirva de lareira.", "snow", "selfundead", nil, w = 3 },
    { "Aos que lutaram há pouco.", "afterfight", nil, nil, w = 2 }, { "À vida, que me foi devolvida.", "returned", "selfundead", nil, w = 2 },
    { "Bebamos, antes que a areia se sirva primeiro.", "sand", nil, nil, w = 3 },
})
add("noble", "battle", "speech", {
    { "A chuva não há de nos deter.", "rain", nil, nil, w = 3 }, { "Que o frio nos conserve a mente clara.", "snow", "selfundead", nil, w = 3 }, { "Fiquemos próximos, ou a areia nos separará.", "sand", nil, nil, w = 3 },
    { "Meu escudo protegerá você.", "shield", nil, nil, w = 2 }, { "Minha espada está ao seu dispor.", "sword" }, { "Que minha maça acerte com justiça.", "mace" },
    { "Já vi a morte de perto. Não a temo mais.", "returned", "selfundead", nil, w = 2 }, { "Ainda não descansamos, mas avancemos.", "afterfight", nil, nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "Que a chuva lave o que precisa ser lavado.", "rain", nil, nil, w = 3 }, { "A neve logo cobrirá tudo isto.", "snow", nil, nil, w = 3 }, { "A areia não tardará a apagar nossas pegadas.", "sand", nil, nil, w = 3 },
    { "Meu escudo resistiu, e nós também.", "shield" }, { "Voltar da morte para ver isto valeu a pena.", "returned", "selfundead", nil, w = 2 },
})
add("noble", "thanks", "speech", {
    { "Eu agradeço. E com um tempo destes!", "rain", nil, nil, w = 3 }, { "Eu agradeço. Quem volta de longe vê tudo com outros olhos.", "returned", nil, nil, w = 2 },
    { "Eu agradeço. Sua gentileza aquece mais que o fogo.", "snow", "selfundead", nil, w = 3 },
})
add("noble", "farewell", "speech", {
    { "Que a chuva logo cesse.", "rain", nil, nil, w = 3 }, { "Que a neve lhe seja branda.", "snow", nil, nil, w = 3 }, { "Cubra o rosto, esta areia não perdoa.", "sand", nil, nil, w = 3 },
    { "Preze cada dia. Eu sei quanto vale.", "returned", "undead", nil, w = 2 }, { "Vou em busca de um merecido descanso.", "afterfight", nil, nil, w = 2 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "surge do meio da chuva diante de {target}", "rain", nil, "body", weak = true, w = 3 },
    { "deixa a chuva escorrer pelo rosto enquanto observa {target}", "rain", "headgear", "face eyes", weak = true, w = 3 },
    { "se detém na neve a poucos passos de {target}", "snow", nil, "body", weak = true, w = 3 },
    { "deixa um floco derreter na palma da mão e olha para {target}", "snow", "selfundead gloves", "hand eyes", weak = true, w = 3 },
    { "sai da nuvem de areia diante de {target}", "sand", nil, "body", weak = true, w = 3 },
    { "limpa devagar a espada sob o olhar de {target}", "sword afterfight", nil, "hand", weak = true, w = 3 },
    { "gira a adaga entre os dedos enquanto observa {target}", "dagger", nil, "hand eyes", weak = true, w = 2 },
    { "inclina o cajado na direção de {target}", "staff", nil, "hand", w = 2 },
    { "cumprimenta {target} sem tirar o capuz", "hood", nil, "head" },
    { "ajusta uma luva sem desviar os olhos de {target}", "gloves", nil, "hand eyes", weak = true },
})
add("mysterious", "battle", "acts", {
    { "saca a espada sem um som e olha para {target}", "sword", nil, "hand eyes", weak = true }, { "confere o fio da adaga e sorri de leve para {target}", "dagger", nil, "hand face", w = 2 },
    { "traça um círculo com a ponta do cajado diante de {target}", "staff", "mounted", "hand", weak = true, w = 2 },
    { "puxa o capuz e faz um sinal a {target}", "hood", nil, "hand head" },
})
add("mysterious", ALL, "manners", {
    { "como se a chuva não existisse", "rain", nil, "face", w = 3 }, { "sem um só arrepio", "snow", nil, "body", w = 3 }, { "deixando a neve branquear os ombros", "snow", nil, "body", w = 3 },
    { "indiferente à areia", "sand", nil, "face", w = 3 }, { "brincando com a adaga", "dagger", nil, "hand" }, { "correndo um dedo pela espada", "sword", nil, "hand" },
    { "com um olhar ainda distante", "returned", nil, "eyes", w = 2 }, { "meio oculto pela chuva", "rain", "selfwoman", "body", w = 3 }, { "meio oculta pela chuva", "rain", "selfman", "body", w = 3 },
})
add("mysterious", "farewell", "manners", { { "sem virar o rosto", "afterfight", nil, "eyes head", w = 2 } })
add("mysterious", MEET, "speech", {
    { "A chuva apaga rastros. Muito conveniente.", "rain", nil, nil, w = 3 }, { "Escute a chuva. Ela sabe das coisas.", "rain", nil, nil, w = 3 },
    { "A neve guarda pegadas. Cuidado.", "snow", nil, nil, w = 3 }, { "Tudo se cala sob a neve.", "snow", nil, nil, w = 3 }, { "Esta areia procura alguém.", "sand", nil, nil, w = 3 },
    { "Nada aconteceu aqui. Lembre-se disso.", "afterfight", nil, nil, w = 2 }, { "Do outro lado, me falaram de você.", "returned", nil, nil, w = 2 },
    { "Voltei de um lugar onde ninguém fala.", "returned", nil, nil, w = 2 }, { "Areia nos olhos, segredos a salvo.", "sand", nil, nil, w = 3 },
})
add("mysterious", "toast", "speech", {
    { "À chuva, que confunde as pistas.", "rain", nil, nil, w = 3 }, { "Ao que a neve esconde.", "snow", nil, nil, w = 3 }, { "Aos mortos. Mandaram lembranças.", "returned", nil, nil, w = 2 },
    { "Ao que a areia enterra.", "sand", nil, nil, w = 3 }, { "Ao que se passou há pouco, e que ninguém saberá.", "afterfight", nil, nil, w = 2 },
})
add("mysterious", "battle", "speech", {
    { "Sob esta chuva, não vão nos ouvir.", "rain", nil, nil, w = 3 }, { "O vermelho se vê de longe na neve.", "snow", nil, nil, w = 3 }, { "A areia cega o inimigo. A nós, não.", "sand", nil, nil, w = 3 },
    { "Minha adaga já conhece o caminho.", "dagger", nil, nil, w = 2 }, { "Minha espada detesta esperar.", "sword" },
    { "Voltei de lá. Posso mostrar o caminho a eles.", "returned", nil, nil, w = 2 }, { "O aço ainda está quente. Aproveitemos.", "afterfight", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "A chuva levará os nomes deles.", "rain", nil, nil, w = 3 }, { "A neve guardará o segredo deles.", "snow", nil, nil, w = 3 }, { "A areia não vai contar nada.", "sand", nil, nil, w = 3 },
    { "Desta vez, foram eles que ficaram por lá.", "returned", nil, nil, w = 2 }, { "Acabou. Como se nunca tivesse começado.", "afterfight", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Agradeço. Os mortos não tiveram essa delicadeza.", "returned", "selfundead", nil, w = 2 }, { "Agradeço. A chuva é testemunha.", "rain", nil, nil, w = 3 },
})
add("mysterious", "farewell", "speech", {
    { "A chuva vai encobrir minha partida.", "rain", nil, nil, w = 3 }, { "Não siga minhas pegadas na neve.", "snow", nil, nil, w = 3 }, { "Amanhã a areia terá esquecido tudo.", "sand", nil, nil, w = 3 },
    { "Se eu sumir de novo, guarde meu lugar, que eu volto.", "returned", "npc", nil, w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "põe a língua para fora para provar a chuva e acena para {target}", "rain", nil, "hand voice", w = 2 },
    { "pula de pés juntos numa poça na frente de {target}", "rain", "mounted selftauren", "body hand", weak = true, w = 2 },
    { "joga uma bola de neve aos pés de {target}", "snow", "mounted npc", "hand", weak = true, w = 3 },
    { "desenha uma carinha feliz na neve diante de {target}", "snow", "mounted", "hand", weak = true, w = 3 },
    { "esvazia as botas cheias de areia na frente de {target}", "sand boots", "mounted selftauren", "hand", weak = true, w = 3 },
    { "ergue os braços diante de {target} como quem pede aplausos", "afterfight", nil, "hand", weak = true },
    { "levanta o elmo para cumprimentar {target}", "helmet", nil, "hand", w = 2 }, { "batuca no escudo ao ver {target}", "shield", nil, "hand eyes" },
    { "faz malabarismo com a adaga na frente de {target}", "dagger", "mounted", "hand", weak = true }, { "faz a capa esvoaçar e acena para {target}", "cloak", nil, "hand" },
    { "faz o cajado rodopiar na frente de {target}", "staff", nil, "hand", weak = true },
    { "estala os dedos enluvados para chamar {target}", "gloves", nil, "hand", weak = true }, { "puxa o cinto para cima com pose de [herói|heroína] e olha para {target}", "belt", nil, "hand eyes", weak = true },
})
add("jovial", "battle", "acts", {
    { "batuca no escudo e faz sinal para {target}", "shield", nil, "hand" }, { "faz a espada zunir no ar ao lado de {target}", "sword", nil, "hand", weak = true },
    { "apresenta a maça a {target} como uma velha amiga", "mace", nil, "hand", weak = true }, { "beija o cabo do machado e sorri para {target}", "axe", nil, "hand face" },
})
add("jovial", ALL, "manners", {
    { "rindo debaixo da chuva", "rain", nil, "voice face", w = 3 }, { "apanhando um floco no ar", "snow", nil, "hand", w = 3 }, { "espirrando areia", "sand", "selfundead", "voice", mute = true, w = 3 },
    { "fazendo a capa estalar", "cloak", nil, "hand" }, { "ajeitando o elmo", "helmet", nil, "hand" },
    { "com a alegria de quem voltou contra todas as apostas", "returned", nil, "face", w = 2 },
    { "com um sorriso ensopado", "rain", nil, "face", w = 3 }, { "com neve até nas sobrancelhas", "snow", nil, "head", w = 3 }, { "com areia até nas orelhas", "sand", nil, "head", w = 3 },
})
add("jovial", MEET, "speech", {
    { "Que tempo lindo para os sapos!", "rain", nil, nil, w = 3 }, { "[Molhado|Molhada], mas feliz da vida!", "rain", nil, nil, w = 3 }, { "Chegou o banho de graça!", "rain", nil, nil, w = 3 },
    { "Quem foi que sacudiu as nuvens?", "snow", nil, nil, w = 3 }, { "Vamos fazer um boneco de neve?", "snow", "npc", nil, w = 3 }, { "Tenho areia no bolso para erguer um castelo!", "sand", nil, nil, w = 3 },
    { "Que espetáculo, agora há pouco!", "afterfight", nil, nil, w = 2 }, { "Adivinhe quem voltou dos mortos!", "returned", "selfundead", nil, w = 2 },
    { "A morte me achou tagarela demais e me mandou de volta!", "returned", nil, nil, w = 2 },
    { "Tem areia até dentro da minha alma!", "sand", nil, nil, w = 3 },
})
add("jovial", "toast", "speech", {
    { "Chega de água lá de cima, vamos de bebida aqui embaixo!", "rain", nil, nil, w = 3 }, { "Isso descongela até as ideias!", "snow", "selfundead", nil, w = 3 }, { "À minha volta triunfal!", "returned", nil, nil, w = 2 },
    { "Um gole para tirar essa areia da goela!", "sand", nil, nil, w = 3 }, { "Depois dessa briga, até com água eu brindava!", "afterfight", nil, nil, w = 2 },
})
add("jovial", "battle", "speech", {
    { "Quem escorregar primeiro paga a rodada!", "rain", nil, nil, w = 3 }, { "Eu preferia uma guerra de bolas de neve!", "snow", nil, nil, w = 3 }, { "Boca fechada e olho aberto!", "sand", nil, nil, w = 3 },
    { "Meu escudo tem um amassado e quer outro!", "shield" }, { "Minha maça adora fazer amizade!", "mace" }, { "Desta vez vou tentar não morrer!", "returned", nil, nil, w = 2 },
    { "Já aqueci, pode mandar mais!", "afterfight", "selfundead", nil, w = 2 },
})
add("jovial", "victory", "speech", {
    { "E a chuva ainda faz a faxina!", "rain", nil, nil, w = 3 }, { "Agora, quem topa um boneco de neve?", "snow", nil, nil, w = 3 }, { "Olhe só, dessa vez fiquei em pé!", "returned", nil, nil, w = 2 },
    { "Vencemos, e a areia nem ajudou!", "sand", nil, nil, w = 3 }, { "Alguém anotou? Eu quero contar direitinho depois!", "afterfight", nil, nil, w = 2 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Com chuva vale em dobro!", "rain", nil, nil, w = 3 }, { "[Obrigado|Obrigada]! Eu não voltei à toa!", "returned", nil, nil, w = 2 },
    { "[Obrigado|Obrigada]! Até esqueci que estou congelando!", "snow", "selfundead", nil, w = 3 },
})
add("jovial", "farewell", "speech", {
    { "Fique no seco, se descobrir como!", "rain", nil, nil, w = 3 }, { "Cuide bem do seu nariz no frio!", "snow", "undead", nil, w = 3 }, { "Sacuda as botas antes de entrar!", "sand", "tauren npc", nil, w = 3 },
    { "Desta vez eu olho onde piso!", "returned", nil, nil, w = 2 }, { "Vou atrás de um banho, que a briga foi boa!", "afterfight", nil, nil, w = 2 },
})

---------------------------------------------------------------- More of the moment
add("rough", MEET, "speech", {
    { "Chove canivete e cê aí de bobeira?", "rain", "npc", nil, w = 3 }, { "Friaca do capeta, hein?", "snow", "selfundead selfelf selfskyborne", nil, w = 3 },
    { "Virei farofa com essa areia toda.", "sand", nil, nil, w = 3 }, { "Dentro dessa lataria tá um forno.", "metal afterfight", "selfundead", nil, w = 2 },
    { "Dentro dessa lataria a chuva nem chega, né?", "rain armored", "npc", nil, w = 3 }, { "Minha cabeça tá cozinhando aqui debaixo.", "afterfight headgear", "selfundead", nil, w = 2 },
})
add("rough", "farewell", "speech", {
    { "Cuidado pra não escorregar.", "rain", nil, nil, w = 3 }, { "Não vai virar boneco de neve, hein.", "snow", nil, nil, w = 3 },
    { "Fecha a boca no caminho, que é areia pura.", "sand", "npc", nil, w = 3 },
})
add("rough", "victory", "manners", {
    { "ainda ofegante", "afterfight", "selfundead", "voice body", w = 2 }, { "sacudindo a neve das botas", "snow boots", "selftauren mounted", "body", w = 3 },
})
add("rough", "thanks", "speech", { { "Valeu. Até esqueci que tô mastigando areia.", "sand", nil, nil, w = 3 } })
add("noble", MEET, "speech", {
    { "Perdoe a lama nas minhas vestes.", "rain", "mounted", nil, w = 3 }, { "Que um bom agasalho não lhe falte.", "snow", "undead", nil, w = 3 },
    { "Que este frio lhe seja leve.", "snow", "undead", nil, w = 3 }, { "Permita que eu recupere o fôlego.", "afterfight", "selfundead", nil, w = 2 },
    { "Uma armadura assim deve pesar sob a chuva.", "rain armored", nil, nil, w = 3 },
})
add("noble", "friend", "speech", {
    { "Nem a morte me fez esquecer você.", "returned", nil, nil, w = 2 }, { "Sua companhia compensa este aguaceiro.", "rain", nil, nil, w = 3 },
})
add("noble", "farewell", "speech", {
    { "Que encontre um teto antes que a chuva piore.", "rain", "npc", nil, w = 3 }, { "Que um bom fogo espere por você.", "snow", "npc undead", nil, w = 3 },
})
add("noble", "battle", "manners", {
    { "apertando as luvas", "gloves", nil, "hand", w = 2 }, { "ajustando o cinto com calma", "belt", nil, "hand", w = 2 },
})
add("noble", "victory", "manners", { { "limpando a areia do rosto", "sand", nil, "hand face", w = 3 } })
add("mysterious", MEET, "speech", {
    { "A chuva me contou que você viria.", "rain", nil, nil, w = 3 }, { "Pegadas na neve falam demais.", "snow", nil, nil, w = 3 },
    { "A areia está inquieta.", "sand", nil, nil, w = 3 }, { "A morte e eu chegamos a um acordo.", "returned", nil, nil, w = 2 },
    { "Este capuz já ouviu coisas piores que a chuva.", "rain hood", nil, nil, w = 3 },
})
add("mysterious", "friend", "speech", {
    { "A morte perguntou por você. Não respondi.", "returned", nil, nil, w = 2 }, { "Ainda bem que a chuva abafa a nossa conversa.", "rain", nil, nil, w = 3 },
})
add("mysterious", "farewell", "speech", {
    { "Vá antes que a neve cubra o caminho.", "snow", "npc", nil, w = 3 }, { "Tenho sombras a visitar. Elas não se molham.", "rain", nil, nil, w = 3 },
})
add("mysterious", "battle", "manners", { { "puxando o capuz contra a areia", "sand hood", nil, "hand", w = 3 } })
add("jovial", MEET, "speech", {
    { "Tá chovendo canivete, alguém pegue um!", "rain", nil, nil, w = 3 }, { "Virei boneco de neve! Alguém me arruma um nariz?", "snow", "selfundead npc", nil, w = 3 },
    { "Alguém pediu farofa? Cheguei!", "sand", nil, nil, w = 3 }, { "Que festa! Pena que acabou!", "afterfight", nil, nil, w = 2 },
    { "Voltei! Pode devolver minhas coisas!", "returned", "stranger npc", nil, w = 2 }, { "Meu elmo virou um balde!", "rain helmet", nil, nil, w = 3 },
    { "Minhas botas estão fazendo ploc ploc!", "rain boots", "selftauren", nil, w = 3 },
})
add("jovial", "friend", "speech", {
    { "Nem a morte me segurou longe de você!", "returned", nil, nil, w = 2 }, { "Um abraço molhado, quer?", "rain", nil, nil, w = 3 },
})
add("jovial", "farewell", "speech", {
    { "Não vá derreter nessa chuva!", "rain", nil, nil, w = 3 }, { "Se virar boneco de neve, eu ponho o nariz!", "snow", nil, nil, w = 3 },
})
add("jovial", "thanks", "speech", { { "[Obrigado|Obrigada]! Tem areia até no meu agradecimento!", "sand", "selfundead", nil, w = 3 } })
add("jovial", "victory", "manners", { { "rodando a capa como num palco", "cloak", nil, "hand" }, { "ajeitando o cinto com ar de [campeão|campeã]", "belt", nil, "hand" } })
add("rough", "toast", "speech", { { "Bora molhar por dentro, que por fora já foi.", "rain", "selfelf selfskyborne", nil, w = 3 }, { "Vira logo, antes que congele.", "snow", nil, nil, w = 3 } })
add("rough", "battle", "manners", { { "apertando o cinto", "belt", nil, "hand", w = 2 }, { "estalando as luvas", "gloves", nil, "hand", w = 2 } })
add("noble", "toast", "manners", { { "com a chuva pingando na bebida", "rain outdoors", nil, "body", w = 3 }, { "soprando a areia da borda", "sand", "selfundead", "voice", w = 3 } })
add("noble", "thanks", "speech", { { "Eu agradeço. Nem a areia apaga uma gentileza.", "sand", nil, nil, w = 3 } })
add("mysterious", "victory", "manners", { { "enquanto a chuva apaga os vestígios", "rain", nil, "eyes", w = 3 }, { "sacudindo a areia do capuz", "sand hood", nil, "hand", w = 3 } })
add("mysterious", "thanks", "speech", { { "Agradeço. A neve não esquece, nem eu.", "snow", nil, nil, w = 3 }, { "Agradeço. Há pouco isso parecia improvável.", "afterfight", nil, nil, w = 2 } })
add("jovial", "toast", "manners", { { "rindo das gotas que caem na bebida", "rain", nil, "voice face", w = 3 }, { "soprando neve da borda", "snow", "selfundead", "voice", w = 3 } })
add("jovial", "battle", "speech", { { "Meu machado quer dar um oi!", "axe" }, { "Minha espada está louca para dançar!", "sword" }, { "Meu cajado está doido para cutucar alguém!", "staff", nil, nil, w = 2 } })
add("rough", ALL, "manners", { { "com a cabeça ainda rodando", "returned", nil, "head", w = 2 } })
add("jovial", ALL, "manners", { { "conferindo se ainda está tudo no lugar", "returned", nil, "hand", w = 2 } })
add("jovial", ALL, "manners", { { "com cara de quem viu a morte e achou graça", "returned", nil, "face", w = 2 }, { "estalando as juntas", "returned", nil, "hand body", w = 2 } })

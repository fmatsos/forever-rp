local _, FRP = ...

-- Brazilian Portuguese (ptBR): pieces that suit the moment (rain, snow, sand, a fight just over, a return from the dead,
-- the gear worn), written in the language. Same format as Pieces.lua; "greet" also stands for the introduction and the NPCs.
-- An act or a manner that names a piece of gear needs its flag.

local P = FRP.PIECES.pt
local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- Rustre
add("rustre", MEET, "acts", {
    { "se sacode feito cachorro molhado na frente de {cible}", "pluie", "monte", "corps", weak = true, w = 3 },
    { "acena para {cible} no meio do aguaceiro", "pluie", nil, "main", w = 3 },
    { "espana a neve dos ombros e acena para {cible}", "neige", nil, "main", w = 3 },
    { "bate os pés na neve diante de {cible}", "neige", "monte moitauren", "corps", weak = true, w = 3 },
    { "cospe um bocado de areia antes de cumprimentar {cible}", "sable", nil, "voix", w = 3 },
    { "cumprimenta {cible} com os olhos apertados por causa da areia", "sable", nil, "yeux tete", w = 3 },
    { "limpa a espada na calça e se vira para {cible}", "epee aprescombat", "monte", "main corps", weak = true, w = 3 },
    { "apoia a maça no chão e acena para {cible}", "masse", "monte", "main" },
    { "descansa o machado no ombro e olha para {cible}", "hache", nil, "main yeux", weak = true },
    { "se escora no cajado e observa {cible}", "baton", "monte", "main yeux", weak = true },
    { "dá um soco no escudo ao ver {cible}", "bouclier", nil, "main yeux" },
    { "cumprimenta {cible} com um peteleco no próprio elmo", "casque", nil, "main" },
    { "enfia os polegares no cinto e mede {cible}", "ceinture", "connu", "main yeux", weak = true },
})
add("rustre", LEAVE, "acts", {
    { "torce a barba encharcada diante de {cible}", "pluie barbe", nil, "main", weak = true, w = 3 },
    { "solta o ar com força e se vira para {cible}", "aprescombat", "moimort monte", "corps voix", weak = true, w = 2 },
})
add("rustre", "battle", "acts", {
    { "sopesa a maça ao lado de {cible}", "masse", nil, "main yeux", weak = true },
    { "cospe no fio do machado e faz sinal para {cible}", "hache", nil, "main voix" },
    { "puxa a espada e se planta ao lado de {cible}", "epee", "monte", "main corps" },
    { "bate no escudo e chama {cible} com a cabeça", "bouclier", nil, "main tete" },
    { "gira a adaga na mão e pisca para {cible}", "dague", nil, "main mine" },
})
add("rustre", ALL, "manners", {
    { "pingando por todo lado", "pluie", nil, "corps", w = 3 }, { "sem dar a mínima para a chuva", "pluie", nil, "mine", w = 3 },
    { "assoprando as mãos", "neige", "moimort", "main voix mine", w = 3 }, { "tirando neve da barba", "neige barbe", nil, "main", w = 3 },
    { "esfregando os olhos", "sable", nil, "main yeux", w = 3 }, { "cuspindo areia", "sable", nil, "voix", mute = true, w = 3 },
    { "limpando o suor da testa", "aprescombat", "moimort pluie casque", "main", w = 2 }, { "apalpando as próprias costelas", "revenant", nil, "main", w = 2 },
    { "com o elmo todo torto", "aprescombat casque", nil, "tete", w = 2 }, { "com cara de quem dormiu demais", "revenant", nil, "mine", w = 2 },
})
add("rustre", MEET, "speech", {
    { "Tá caindo um toró, hein?", "pluie", nil, nil, w = 3 }, { "Tô [encharcado|encharcada] até o osso.", "pluie", nil, nil, w = 3 }, { "Só pato gosta disso.", "pluie", nil, nil, w = 3 },
    { "Minha barba tá pesando o dobro.", "pluie barbe", nil, nil, w = 3 }, { "Isso tudo vai enferrujar, escreve aí.", "pluie metal", nil, nil, w = 3 },
    { "Nem sinto mais os dedos do pé.", "neige", "moimort moitauren", nil, w = 3 }, { "Tempo bom pra ficar [encostado|encostada] no balcão.", "neige", nil, nil, w = 3 }, { "Isso me lembra a minha terra.", "neige moinain", nil, nil, w = 3 },
    { "Tô mastigando areia até agora.", "sable", nil, nil, w = 3 }, { "Essa areia entra em todo canto.", "sable", nil, nil, w = 3 },
    { "Foi mal o fedor, acabei de sair da porrada.", "aprescombat", "moielfe moieolide", nil, w = 2 }, { "O pau comeu feio agora há pouco.", "aprescombat", "moielfe moieolide", nil, w = 2 },
    { "A morte não me quis.", "revenant", "moimort", nil, w = 2 }, { "Voltei de longe. Bem longe.", "revenant", nil, nil, w = 2 },
    { "Vi o outro lado. Mal iluminado, viu?", "revenant", "moimort", nil, w = 2 }, { "Morri de novo. A gente acostuma.", "revenant moimort", nil, nil, w = 3 },
    { "Se eu escorregar, cê não viu nada.", "pluie", nil, nil, w = 3 }, { "Vaso ruim não quebra, ó eu aqui.", "revenant", "moielfe moieolide", nil, w = 2 },
})
add("rustre", "toast", "speech", {
    { "Pelo menos essa bebida não cai do céu.", "pluie", nil, nil, w = 3 }, { "Isso vai descongelar a goela.", "neige", "moimort", nil, w = 3 }, { "Contra areia na garganta, só isso resolve.", "sable", nil, nil, w = 3 },
    { "Depois da pancadaria, desce redondo.", "aprescombat", nil, nil, w = 2 }, { "À minha saúde. Tô precisando.", "revenant", "moimort", nil, w = 2 },
    { "Bebe antes que a chuva batize tudo.", "pluie", "auberge", nil, w = 3 },
})
add("rustre", "battle", "speech", {
    { "Cuidado, que o chão tá liso.", "pluie", nil, nil, w = 3 }, { "Pelo menos isso esquenta a gente.", "neige", "moimort", nil, w = 3 }, { "Bate onde ouvir barulho, que não se vê nada.", "sable", nil, nil, w = 3 },
    { "Minha maça tá entediada.", "masse" }, { "Meu machado tá com sede.", "hache" }, { "Minha espada tá pronta. Eu também.", "epee" }, { "Fica atrás do meu escudo.", "bouclier", "guerrier" },
    { "Dessa vez eu tento não morrer.", "revenant", nil, nil, w = 2 }, { "Já peguei o embalo. Bora de novo.", "aprescombat", "moielfe moieolide", nil, w = 2 },
})
add("rustre", "victory", "speech", {
    { "A chuva que limpe essa bagunça.", "pluie", nil, nil, w = 3 }, { "Olha só, quase esquentei.", "neige", "moimort", nil, w = 3 }, { "Comi mais areia do que levei pancada.", "sable", nil, nil, w = 3 },
    { "Minha maça trabalhou bonito.", "masse" }, { "Meu machado mordeu bonito.", "hache" }, { "Meu escudo já viu coisa pior.", "bouclier" },
    { "Morrer uma vez já tá de bom tamanho.", "revenant", "moimort", nil, w = 2 },
})
add("rustre", "thanks", "speech", {
    { "Valeu. Ainda mais com essa chuvarada.", "pluie", nil, nil, w = 3 }, { "Valeu. Eu já tava com um pé na cova.", "revenant", "moimort pnj", nil, w = 2 },
    { "Valeu. Já tava virando pedra de gelo.", "neige", "moimort pnj", nil, w = 3 },
})
add("rustre", "farewell", "speech", {
    { "Sai dessa chuva, hein.", "pluie", nil, nil, w = 3 }, { "Entra, antes que enferruje aí mesmo.", "pluie maille", "pnj", nil, w = 3 }, { "Se agasalha, que o negócio tá feio.", "neige", "mort", nil, w = 3 },
    { "Vê se não engole areia.", "sable", "aubergiste", nil, w = 3 }, { "Por hoje, já bati o bastante.", "aprescombat", nil, nil, w = 2 },
    { "Vê se não morre. A volta é comprida.", "revenant", "pnj mort", nil, w = 2 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "sacode a chuva da capa e saúda {cible}", "pluie cape", nil, "main", w = 3 }, { "faz uma vênia a {cible} apesar da chuva", "pluie", nil, "tete", w = 3 },
    { "limpa a neve da capa e saúda {cible}", "neige cape", nil, "main", w = 3 }, { "se curva diante de {cible} sobre a neve", "neige", "monte", "corps", w = 3 },
    { "baixa a mão que protegia os olhos e saúda {cible}", "sable", nil, "main mine", w = 3 },
    { "devolve a espada à bainha e saúda {cible}", "epee aprescombat", nil, "main", w = 3 }, { "abaixa a maça e saúda {cible}", "masse aprescombat", nil, "main", w = 3 },
    { "tira o elmo para saudar {cible}", "casque", nil, "main", w = 2 }, { "leva o escudo ao peito e saúda {cible}", "bouclier", nil, "main" },
    { "firma o cajado e inclina a cabeça para {cible}", "baton", nil, "main tete" }, { "tira uma das luvas para acenar a {cible}", "gants", nil, "main", w = 2 },
})
add("noble", MEET, "acts", {
    { "abriga {cible} da chuva sob a aba da capa", "pluie cape", "monte pnj moipetit present", "main contact", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "cobre {cible} com o escudo", "bouclier", "monte trophaut", "main corps", w = 2 }, { "desembainha a espada e saúda {cible}", "epee", nil, "main" },
    { "ergue a maça e acena a {cible}", "masse", nil, "main" }, { "alça o machado em saudação a {cible}", "hache", nil, "main" },
})
add("noble", ALL, "manners", {
    { "puxando a capa contra a chuva", "pluie cape", nil, "main", w = 3 }, { "sem uma queixa sobre a chuva", "pluie", nil, "mine", w = 3 },
    { "fechando mais a capa", "neige cape", "moimort", "main", w = 3 }, { "resguardando os olhos da areia", "sable", nil, "main yeux", w = 3 },
    { "endireitando o elmo", "casque", nil, "main" }, { "com a gravidade de quem volta de muito longe", "revenant", nil, "mine", w = 2 },
    { "com flocos de neve sobre os ombros", "neige", nil, "corps", w = 3 }, { "com o rosto marcado de areia", "sable", nil, "mine", w = 3 },
})
add("noble", LEAVE, "manners", {
    { "recompondo a postura", "aprescombat", nil, "corps", w = 2 }, { "pousando o escudo no chão", "bouclier aprescombat", "monte", "main", w = 2 },
})
add("noble", MEET, "speech", {
    { "Que tempo ingrato para um encontro.", "pluie", nil, nil, w = 3 }, { "Convém procurar abrigo.", "pluie", nil, nil, w = 3 }, { "Nem esta chuva diminui o prazer de ver você.", "pluie", nil, nil, w = 3 },
    { "A neve deixa tudo tão sereno.", "neige", nil, nil, w = 3 }, { "Um frio destes pede uma boa fogueira.", "neige", "moimort", nil, w = 3 }, { "Esta areia não respeita ninguém.", "sable", nil, nil, w = 3 },
    { "Perdoe o meu estado, venho de um combate.", "aprescombat", nil, nil, w = 2 }, { "A morte me devolveu aos vivos. Sei o quanto isso vale.", "revenant", "moimort", nil, w = 2 },
    { "Venho de longe, e é bom ver um rosto amigo.", "revenant", nil, nil, w = 2 }, { "A Luz ainda tinha planos para mim.", "revenant moipaladin", nil, nil, w = 3 },
    { "O céu resolveu lavar a todos nós.", "pluie", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "Que este brinde nos faça esquecer a chuva.", "pluie", nil, nil, w = 3 }, { "Que este gole nos sirva de lareira.", "neige", "moimort", nil, w = 3 },
    { "Aos que lutaram há pouco.", "aprescombat", nil, nil, w = 2 }, { "À vida, que me foi devolvida.", "revenant", "moimort", nil, w = 2 },
    { "Bebamos, antes que a areia se sirva primeiro.", "sable", nil, nil, w = 3 },
})
add("noble", "battle", "speech", {
    { "A chuva não há de nos deter.", "pluie", nil, nil, w = 3 }, { "Que o frio nos conserve a mente clara.", "neige", "moimort", nil, w = 3 }, { "Fiquemos próximos, ou a areia nos separará.", "sable", nil, nil, w = 3 },
    { "Meu escudo protegerá você.", "bouclier", nil, nil, w = 2 }, { "Minha espada está ao seu dispor.", "epee" }, { "Que minha maça acerte com justiça.", "masse" },
    { "Já vi a morte de perto. Não a temo mais.", "revenant", "moimort", nil, w = 2 }, { "Ainda não descansamos, mas avancemos.", "aprescombat", nil, nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "Que a chuva lave o que precisa ser lavado.", "pluie", nil, nil, w = 3 }, { "A neve logo cobrirá tudo isto.", "neige", nil, nil, w = 3 }, { "A areia não tardará a apagar nossas pegadas.", "sable", nil, nil, w = 3 },
    { "Meu escudo resistiu, e nós também.", "bouclier" }, { "Voltar da morte para ver isto valeu a pena.", "revenant", "moimort", nil, w = 2 },
})
add("noble", "thanks", "speech", {
    { "Eu agradeço. E com um tempo destes!", "pluie", nil, nil, w = 3 }, { "Eu agradeço. Quem volta de longe vê tudo com outros olhos.", "revenant", nil, nil, w = 2 },
    { "Eu agradeço. Sua gentileza aquece mais que o fogo.", "neige", "moimort", nil, w = 3 },
})
add("noble", "farewell", "speech", {
    { "Que a chuva logo cesse.", "pluie", nil, nil, w = 3 }, { "Que a neve lhe seja branda.", "neige", nil, nil, w = 3 }, { "Cubra o rosto, esta areia não perdoa.", "sable", nil, nil, w = 3 },
    { "Preze cada dia. Eu sei quanto vale.", "revenant", "mort", nil, w = 2 }, { "Vou em busca de um merecido descanso.", "aprescombat", nil, nil, w = 2 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "surge do meio da chuva diante de {cible}", "pluie", nil, "corps", weak = true, w = 3 },
    { "deixa a chuva escorrer pelo rosto enquanto observa {cible}", "pluie", "coiffe", "mine yeux", weak = true, w = 3 },
    { "se detém na neve a poucos passos de {cible}", "neige", nil, "corps", weak = true, w = 3 },
    { "deixa um floco derreter na palma da mão e olha para {cible}", "neige", "moimort gants", "main yeux", weak = true, w = 3 },
    { "sai da nuvem de areia diante de {cible}", "sable", nil, "corps", weak = true, w = 3 },
    { "limpa devagar a espada sob o olhar de {cible}", "epee aprescombat", nil, "main", weak = true, w = 3 },
    { "gira a adaga entre os dedos enquanto observa {cible}", "dague", nil, "main yeux", weak = true, w = 2 },
    { "inclina o cajado na direção de {cible}", "baton", nil, "main", w = 2 },
    { "cumprimenta {cible} sem tirar o capuz", "capuche", nil, "tete" },
    { "ajusta uma luva sem desviar os olhos de {cible}", "gants", nil, "main yeux", weak = true },
})
add("mysterious", "battle", "acts", {
    { "saca a espada sem um som e olha para {cible}", "epee", nil, "main yeux", weak = true }, { "confere o fio da adaga e sorri de leve para {cible}", "dague", nil, "main mine", w = 2 },
    { "traça um círculo com a ponta do cajado diante de {cible}", "baton", "monte", "main", weak = true, w = 2 },
    { "puxa o capuz e faz um sinal a {cible}", "capuche", nil, "main tete" },
})
add("mysterious", ALL, "manners", {
    { "como se a chuva não existisse", "pluie", nil, "mine", w = 3 }, { "sem um só arrepio", "neige", nil, "corps", w = 3 }, { "deixando a neve branquear os ombros", "neige", nil, "corps", w = 3 },
    { "indiferente à areia", "sable", nil, "mine", w = 3 }, { "brincando com a adaga", "dague", nil, "main" }, { "correndo um dedo pela espada", "epee", nil, "main" },
    { "com um olhar ainda distante", "revenant", nil, "yeux", w = 2 }, { "meio oculto pela chuva", "pluie", "moifemme", "corps", w = 3 }, { "meio oculta pela chuva", "pluie", "moihomme", "corps", w = 3 },
})
add("mysterious", "farewell", "manners", { { "sem virar o rosto", "aprescombat", nil, "yeux tete", w = 2 } })
add("mysterious", MEET, "speech", {
    { "A chuva apaga rastros. Muito conveniente.", "pluie", nil, nil, w = 3 }, { "Escute a chuva. Ela sabe das coisas.", "pluie", nil, nil, w = 3 },
    { "A neve guarda pegadas. Cuidado.", "neige", nil, nil, w = 3 }, { "Tudo se cala sob a neve.", "neige", nil, nil, w = 3 }, { "Esta areia procura alguém.", "sable", nil, nil, w = 3 },
    { "Nada aconteceu aqui. Lembre-se disso.", "aprescombat", nil, nil, w = 2 }, { "Do outro lado, me falaram de você.", "revenant", nil, nil, w = 2 },
    { "Voltei de um lugar onde ninguém fala.", "revenant", nil, nil, w = 2 }, { "Areia nos olhos, segredos a salvo.", "sable", nil, nil, w = 3 },
})
add("mysterious", "toast", "speech", {
    { "À chuva, que confunde as pistas.", "pluie", nil, nil, w = 3 }, { "Ao que a neve esconde.", "neige", nil, nil, w = 3 }, { "Aos mortos. Mandaram lembranças.", "revenant", nil, nil, w = 2 },
    { "Ao que a areia enterra.", "sable", nil, nil, w = 3 }, { "Ao que se passou há pouco, e que ninguém saberá.", "aprescombat", nil, nil, w = 2 },
})
add("mysterious", "battle", "speech", {
    { "Sob esta chuva, não vão nos ouvir.", "pluie", nil, nil, w = 3 }, { "O vermelho se vê de longe na neve.", "neige", nil, nil, w = 3 }, { "A areia cega o inimigo. A nós, não.", "sable", nil, nil, w = 3 },
    { "Minha adaga já conhece o caminho.", "dague", nil, nil, w = 2 }, { "Minha espada detesta esperar.", "epee" },
    { "Voltei de lá. Posso mostrar o caminho a eles.", "revenant", nil, nil, w = 2 }, { "O aço ainda está quente. Aproveitemos.", "aprescombat", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "A chuva levará os nomes deles.", "pluie", nil, nil, w = 3 }, { "A neve guardará o segredo deles.", "neige", nil, nil, w = 3 }, { "A areia não vai contar nada.", "sable", nil, nil, w = 3 },
    { "Desta vez, foram eles que ficaram por lá.", "revenant", nil, nil, w = 2 }, { "Acabou. Como se nunca tivesse começado.", "aprescombat", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Agradeço. Os mortos não tiveram essa delicadeza.", "revenant", "moimort", nil, w = 2 }, { "Agradeço. A chuva é testemunha.", "pluie", nil, nil, w = 3 },
})
add("mysterious", "farewell", "speech", {
    { "A chuva vai encobrir minha partida.", "pluie", nil, nil, w = 3 }, { "Não siga minhas pegadas na neve.", "neige", nil, nil, w = 3 }, { "Amanhã a areia terá esquecido tudo.", "sable", nil, nil, w = 3 },
    { "Se eu sumir de novo, não chore por mim.", "revenant", "pnj", nil, w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "põe a língua para fora para provar a chuva e acena para {cible}", "pluie", nil, "main voix", w = 2 },
    { "pula de pés juntos numa poça na frente de {cible}", "pluie", "monte moitauren", "corps main", weak = true, w = 2 },
    { "joga uma bola de neve aos pés de {cible}", "neige", "monte pnj", "main", weak = true, w = 3 },
    { "desenha uma carinha feliz na neve diante de {cible}", "neige", "monte", "main", weak = true, w = 3 },
    { "esvazia as botas cheias de areia na frente de {cible}", "sable bottes", "monte moitauren", "main", weak = true, w = 3 },
    { "ergue os braços diante de {cible} como quem pede aplausos", "aprescombat", nil, "main", weak = true },
    { "levanta o elmo para cumprimentar {cible}", "casque", nil, "main", w = 2 }, { "batuca no escudo ao ver {cible}", "bouclier", nil, "main yeux" },
    { "faz malabarismo com a adaga na frente de {cible}", "dague", "monte", "main", weak = true }, { "faz a capa esvoaçar e acena para {cible}", "cape", nil, "main" },
    { "faz o cajado rodopiar na frente de {cible}", "baton", nil, "main", weak = true },
    { "estala os dedos enluvados para chamar {cible}", "gants", nil, "main", weak = true }, { "puxa o cinto para cima com pose de [herói|heroína] e olha para {cible}", "ceinture", nil, "main yeux", weak = true },
})
add("jovial", "battle", "acts", {
    { "batuca no escudo e faz sinal para {cible}", "bouclier", nil, "main" }, { "faz a espada zunir no ar ao lado de {cible}", "epee", nil, "main", weak = true },
    { "apresenta a maça a {cible} como uma velha amiga", "masse", nil, "main", weak = true }, { "beija o cabo do machado e sorri para {cible}", "hache", nil, "main mine" },
})
add("jovial", ALL, "manners", {
    { "rindo debaixo da chuva", "pluie", nil, "voix mine", w = 3 }, { "apanhando um floco no ar", "neige", nil, "main", w = 3 }, { "espirrando areia", "sable", "moimort", "voix", mute = true, w = 3 },
    { "fazendo a capa estalar", "cape", nil, "main" }, { "ajeitando o elmo", "casque", nil, "main" },
    { "com a alegria de quem voltou contra todas as apostas", "revenant", nil, "mine", w = 2 },
    { "com um sorriso ensopado", "pluie", nil, "mine", w = 3 }, { "com neve até nas sobrancelhas", "neige", nil, "tete", w = 3 }, { "com areia até nas orelhas", "sable", nil, "tete", w = 3 },
})
add("jovial", MEET, "speech", {
    { "Que tempo lindo para os sapos!", "pluie", nil, nil, w = 3 }, { "[Molhado|Molhada], mas feliz da vida!", "pluie", nil, nil, w = 3 }, { "Chegou o banho de graça!", "pluie", nil, nil, w = 3 },
    { "Quem foi que sacudiu as nuvens?", "neige", nil, nil, w = 3 }, { "Vamos fazer um boneco de neve?", "neige", "pnj", nil, w = 3 }, { "Tenho areia no bolso para erguer um castelo!", "sable", nil, nil, w = 3 },
    { "Que espetáculo, agora há pouco!", "aprescombat", nil, nil, w = 2 }, { "Adivinhe quem voltou dos mortos!", "revenant", "moimort", nil, w = 2 },
    { "A morte me achou tagarela demais e me mandou de volta!", "revenant", nil, nil, w = 2 },
    { "Tem areia até dentro da minha alma!", "sable", nil, nil, w = 3 },
})
add("jovial", "toast", "speech", {
    { "Chega de água lá de cima, vamos de bebida aqui embaixo!", "pluie", nil, nil, w = 3 }, { "Isso descongela até as ideias!", "neige", "moimort", nil, w = 3 }, { "À minha volta triunfal!", "revenant", nil, nil, w = 2 },
    { "Um gole para tirar essa areia da goela!", "sable", nil, nil, w = 3 }, { "Depois dessa briga, até com água eu brindava!", "aprescombat", nil, nil, w = 2 },
})
add("jovial", "battle", "speech", {
    { "Quem escorregar primeiro paga a rodada!", "pluie", nil, nil, w = 3 }, { "Eu preferia uma guerra de bolas de neve!", "neige", nil, nil, w = 3 }, { "Boca fechada e olho aberto!", "sable", nil, nil, w = 3 },
    { "Meu escudo tem um amassado e quer outro!", "bouclier" }, { "Minha maça adora fazer amizade!", "masse" }, { "Desta vez vou tentar não morrer!", "revenant", nil, nil, w = 2 },
    { "Já aqueci, pode mandar mais!", "aprescombat", "moimort", nil, w = 2 },
})
add("jovial", "victory", "speech", {
    { "E a chuva ainda faz a faxina!", "pluie", nil, nil, w = 3 }, { "Agora, quem topa um boneco de neve?", "neige", nil, nil, w = 3 }, { "Olhe só, dessa vez fiquei em pé!", "revenant", nil, nil, w = 2 },
    { "Vencemos, e a areia nem ajudou!", "sable", nil, nil, w = 3 }, { "Alguém anotou? Eu quero contar direitinho depois!", "aprescombat", nil, nil, w = 2 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Com chuva vale em dobro!", "pluie", nil, nil, w = 3 }, { "[Obrigado|Obrigada]! Eu não voltei à toa!", "revenant", nil, nil, w = 2 },
    { "[Obrigado|Obrigada]! Até esqueci que estou congelando!", "neige", "moimort", nil, w = 3 },
})
add("jovial", "farewell", "speech", {
    { "Fique no seco, se descobrir como!", "pluie", nil, nil, w = 3 }, { "Cuide bem do seu nariz no frio!", "neige", "mort", nil, w = 3 }, { "Sacuda as botas antes de entrar!", "sable", "tauren pnj", nil, w = 3 },
    { "Desta vez eu olho onde piso!", "revenant", nil, nil, w = 2 }, { "Vou atrás de um banho, que a briga foi boa!", "aprescombat", nil, nil, w = 2 },
})

---------------------------------------------------------------- More of the moment
add("rustre", MEET, "speech", {
    { "Chove canivete e cê aí de bobeira?", "pluie", "pnj", nil, w = 3 }, { "Friaca do capeta, hein?", "neige", "moimort moielfe moieolide", nil, w = 3 },
    { "Virei farofa com essa areia toda.", "sable", nil, nil, w = 3 }, { "Dentro dessa lataria tá um forno.", "metal aprescombat", "moimort", nil, w = 2 },
    { "Dentro dessa lataria a chuva nem chega, né?", "pluie maille", "pnj", nil, w = 3 }, { "Minha cabeça tá cozinhando aqui debaixo.", "aprescombat coiffe", "moimort", nil, w = 2 },
})
add("rustre", "farewell", "speech", {
    { "Cuidado pra não escorregar.", "pluie", nil, nil, w = 3 }, { "Não vai virar boneco de neve, hein.", "neige", nil, nil, w = 3 },
    { "Fecha a boca no caminho, que é areia pura.", "sable", "pnj", nil, w = 3 },
})
add("rustre", "victory", "manners", {
    { "ainda ofegante", "aprescombat", "moimort", "voix corps", w = 2 }, { "sacudindo a neve das botas", "neige bottes", "moitauren monte", "corps", w = 3 },
})
add("rustre", "thanks", "speech", { { "Valeu. Até esqueci que tô mastigando areia.", "sable", nil, nil, w = 3 } })
add("noble", MEET, "speech", {
    { "Perdoe a lama nas minhas vestes.", "pluie", "monte", nil, w = 3 }, { "Que um bom agasalho não lhe falte.", "neige", "mort", nil, w = 3 },
    { "Que este frio lhe seja leve.", "neige", "mort", nil, w = 3 }, { "Permita que eu recupere o fôlego.", "aprescombat", "moimort", nil, w = 2 },
    { "Uma armadura assim deve pesar sob a chuva.", "pluie maille", nil, nil, w = 3 },
})
add("noble", "friend", "speech", {
    { "Nem a morte me fez esquecer você.", "revenant", nil, nil, w = 2 }, { "Sua companhia compensa este aguaceiro.", "pluie", nil, nil, w = 3 },
})
add("noble", "farewell", "speech", {
    { "Que encontre um teto antes que a chuva piore.", "pluie", "pnj", nil, w = 3 }, { "Que um bom fogo espere por você.", "neige", "pnj mort", nil, w = 3 },
})
add("noble", "battle", "manners", {
    { "apertando as luvas", "gants", nil, "main", w = 2 }, { "ajustando o cinto com calma", "ceinture", nil, "main", w = 2 },
})
add("noble", "victory", "manners", { { "limpando a areia do rosto", "sable", nil, "main mine", w = 3 } })
add("mysterious", MEET, "speech", {
    { "A chuva me contou que você viria.", "pluie", nil, nil, w = 3 }, { "Pegadas na neve falam demais.", "neige", nil, nil, w = 3 },
    { "A areia está inquieta.", "sable", nil, nil, w = 3 }, { "A morte e eu chegamos a um acordo.", "revenant", nil, nil, w = 2 },
    { "Este capuz já ouviu coisas piores que a chuva.", "pluie capuche", nil, nil, w = 3 },
})
add("mysterious", "friend", "speech", {
    { "A morte perguntou por você. Não respondi.", "revenant", nil, nil, w = 2 }, { "Ainda bem que a chuva abafa a nossa conversa.", "pluie", nil, nil, w = 3 },
})
add("mysterious", "farewell", "speech", {
    { "Vá antes que a neve cubra o caminho.", "neige", "pnj", nil, w = 3 }, { "Tenho sombras a visitar. Elas não se molham.", "pluie", nil, nil, w = 3 },
})
add("mysterious", "battle", "manners", { { "puxando o capuz contra a areia", "sable capuche", nil, "main", w = 3 } })
add("jovial", MEET, "speech", {
    { "Tá chovendo canivete, alguém pegue um!", "pluie", nil, nil, w = 3 }, { "Virei boneco de neve! Alguém me arruma um nariz?", "neige", "moimort pnj", nil, w = 3 },
    { "Alguém pediu farofa? Cheguei!", "sable", nil, nil, w = 3 }, { "Que festa! Pena que acabou!", "aprescombat", nil, nil, w = 2 },
    { "Voltei! Pode devolver minhas coisas!", "revenant", "inconnu pnj", nil, w = 2 }, { "Meu elmo virou um balde!", "pluie casque", nil, nil, w = 3 },
    { "Minhas botas estão fazendo ploc ploc!", "pluie bottes", "moitauren", nil, w = 3 },
})
add("jovial", "friend", "speech", {
    { "Nem a morte me segurou longe de você!", "revenant", nil, nil, w = 2 }, { "Um abraço molhado, quer?", "pluie", nil, nil, w = 3 },
})
add("jovial", "farewell", "speech", {
    { "Não vá derreter nessa chuva!", "pluie", nil, nil, w = 3 }, { "Se virar boneco de neve, eu ponho o nariz!", "neige", nil, nil, w = 3 },
})
add("jovial", "thanks", "speech", { { "[Obrigado|Obrigada]! Tem areia até no meu agradecimento!", "sable", "moimort", nil, w = 3 } })
add("jovial", "victory", "manners", { { "rodando a capa como num palco", "cape", nil, "main" }, { "ajeitando o cinto com ar de [campeão|campeã]", "ceinture", nil, "main" } })
add("rustre", "toast", "speech", { { "Bora molhar por dentro, que por fora já foi.", "pluie", "moielfe moieolide", nil, w = 3 }, { "Vira logo, antes que congele.", "neige", nil, nil, w = 3 } })
add("rustre", "battle", "manners", { { "apertando o cinto", "ceinture", nil, "main", w = 2 }, { "estalando as luvas", "gants", nil, "main", w = 2 } })
add("noble", "toast", "manners", { { "com a chuva pingando na bebida", "pluie dehors", nil, "corps", w = 3 }, { "soprando a areia da borda", "sable", "moimort", "voix", w = 3 } })
add("noble", "thanks", "speech", { { "Eu agradeço. Nem a areia apaga uma gentileza.", "sable", nil, nil, w = 3 } })
add("mysterious", "victory", "manners", { { "enquanto a chuva apaga os vestígios", "pluie", nil, "yeux", w = 3 }, { "sacudindo a areia do capuz", "sable capuche", nil, "main", w = 3 } })
add("mysterious", "thanks", "speech", { { "Agradeço. A neve não esquece, nem eu.", "neige", nil, nil, w = 3 }, { "Agradeço. Há pouco isso parecia improvável.", "aprescombat", nil, nil, w = 2 } })
add("jovial", "toast", "manners", { { "rindo das gotas que caem na bebida", "pluie", nil, "voix mine", w = 3 }, { "soprando neve da borda", "neige", "moimort", "voix", w = 3 } })
add("jovial", "battle", "speech", { { "Meu machado quer dar um oi!", "hache" }, { "Minha espada está louca para dançar!", "epee" }, { "Meu cajado está doido para cutucar alguém!", "baton", nil, nil, w = 2 } })
add("rustre", ALL, "manners", { { "com a cabeça ainda rodando", "revenant", nil, "tete", w = 2 } })
add("jovial", ALL, "manners", { { "conferindo se ainda está tudo no lugar", "revenant", nil, "main", w = 2 } })
add("jovial", ALL, "manners", { { "com cara de quem viu a morte e achou graça", "revenant", nil, "mine", w = 2 }, { "estalando as juntas", "revenant", nil, "main corps", w = 2 } })

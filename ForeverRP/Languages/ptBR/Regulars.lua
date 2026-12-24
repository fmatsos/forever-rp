local _, FRP = ...

-- Portuguese (ptBR): the NPCs one goes back to (Regulars.lua). Only one's own side is told: "here I am again".
local add = FRP.addPieces("pt")

---------------------------------------------------------------- Noble
add("noble", "greet", "acts", {
    { "cumprimenta {target} com a cortesia de quem já é da casa", "npc regular", "longgone", "voice", w = 3 },
    { "inclina a cabeça para {target} com familiaridade", "npc regular", nil, "head", w = 3 },
    { "acena cordialmente para {target} como a um rosto conhecido", "npc regular", nil, "head", w = 3 },
    { "se apresenta de novo a {target} com um sorriso de desculpas", "npc longgone", nil, "face", w = 3 },
})
add("noble", "greet", "speech", {
    { "Cá estou novamente.", "npc regular", "longgone", w = 3 },
    { "Folgo em voltar por aqui.", "npc regular", "longgone", w = 3 },
    { "Passei por aqui outra vez. Espero não incomodar.", "npc regular", "longgone", w = 3 },
    { "Meus passos já conhecem este caminho.", "npc regular", "longgone", w = 3 },
    { "Venho pedir abrigo mais uma vez, se houver lugar.", "npc regular innkeeper", "longgone", w = 3 },
    { "Volto à sua forja, se o trabalho o permitir.", "npc regular smith", "longgone", w = 3 },
    { "Faz tempo que não passo por aqui. Peço desculpas pela ausência.", "npc longgone", w = 3 },
    { "Estive longe, mas guardei o caminho.", "npc longgone", w = 3 },
    { "Demorei a voltar, bem mais do que pretendia.", "npc longgone", w = 3 },
    { "Depois de tanto tempo, cá estou outra vez.", "npc longgone", w = 3 },
})

---------------------------------------------------------------- Rough
add("rough", "greet", "acts", {
    { "dá um tapinha de leve no braço de {target}", "npc regular", "longgone outofreach mounted", "hand contact", w = 3 },
    { "acena pra {target} na maior confiança", "npc regular", "longgone", "hand", w = 3 },
    { "encosta no balcão de {target} como quem é de casa", "npc regular counter", "longgone mounted", "body", w = 3 },
    { "coça a nuca diante de {target} meio sem jeito", "npc longgone", nil, "body", w = 3 },
})
add("rough", "greet", "speech", {
    { "Ó eu aqui outra vez.", "npc regular", "longgone", w = 3 },
    { "Voltei. Praga não some fácil.", "npc regular", "longgone", w = 3 },
    { "Passei aqui de novo pra dar uma olhada.", "npc regular", "longgone", w = 3 },
    { "Nem sei por que volto tanto, mas volto.", "npc regular", "longgone", w = 3 },
    { "Tem cama sobrando? Vim de novo.", "npc regular innkeeper", "longgone", w = 3 },
    { "Voltei. Minha tralha não se conserta sozinha.", "npc regular smith", "longgone", w = 3 },
    { "Faz um tempão que eu não passava por aqui, hein?", "npc longgone", w = 3 },
    { "Sumi um tanto, mas voltei. Saudade é coisa braba.", "npc longgone", w = 3 },
    { "Demorei, mas o caminho eu não esqueci.", "npc longgone", w = 3 },
    { "Rodei um bocado por aí antes de voltar.", "npc longgone", w = 3 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", "greet", "acts", {
    { "faz um aceno discreto para {target} sem chamar atenção", "npc regular", "longgone", "head", w = 3 },
    { "procura os olhos de {target} com um meio sorriso", "npc regular", "longgone", "eyes", w = 3 },
    { "se encosta num canto perto de {target} como de costume", "npc regular", "longgone mounted", "body", w = 3 },
    { "se detém diante de {target} sem explicar a longa ausência", "npc longgone", nil, "body", w = 3 },
})
add("mysterious", "greet", "speech", {
    { "Voltei. Sem perguntas, de preferência.", "npc regular", "longgone", w = 3 },
    { "Estou de volta, como uma sombra que insiste.", "npc regular", "longgone", w = 3 },
    { "Outra vez por aqui. Não é acaso.", "npc regular", "longgone", w = 3 },
    { "Chame de coincidência, se quiser.", "npc regular", "longgone", w = 3 },
    { "Um canto discreto, se a estalagem ainda tiver algum.", "npc regular innkeeper", "longgone", w = 3 },
    { "Volto para aprender o que não se ensina a qualquer um.", "npc regular trainer", "longgone", w = 3 },
    { "Fiquei fora um bom tempo. Tive meus motivos.", "npc longgone", w = 3 },
    { "Andei por onde ninguém vai. Voltei mesmo assim.", "npc longgone", w = 3 },
    { "O mundo me reteve. Ainda bem que soltou.", "npc longgone", w = 3 },
    { "Ausência é um assunto longo. Deixemos para outro dia.", "npc longgone", w = 3 },
})

---------------------------------------------------------------- Jovial
add("jovial", "greet", "acts", {
    { "dá um tapinha no ombro de {target} de brincadeira", "npc regular", "longgone outofreach mounted", "hand contact", w = 3 },
    { "levanta a caneca para {target} e ri do próprio gesto", "npc regular inn", "longgone", "hand mug", w = 3 },
    { "puxa prosa com {target} por cima do balcão", "npc regular counter", "longgone", "voice", w = 3 },
    { "aparece diante de {target} com cara de quem se perdeu no caminho", "npc longgone", nil, "face", w = 3 },
})
add("jovial", "greet", "speech", {
    { "Eu de novo! Prometo não dar muito trabalho.", "npc regular", "longgone", w = 3 },
    { "Passei para ver se ainda tem graça por aqui. Tem sim!", "npc regular", "longgone", w = 3 },
    { "Não consigo ficar longe. Já virou mania!", "npc regular", "longgone", w = 3 },
    { "Olha quem voltou! Vou dar uma pista: sou eu.", "npc regular", "longgone", w = 3 },
    { "Atrás de cama e caneca outra vez. Prometo pagar direitinho!", "npc regular innkeeper", "longgone", w = 3 },
    { "Vim gastar um pouco do que sobrou. Cadê as novidades?", "npc regular merchant", "longgone", w = 3 },
    { "Sumi um tempão, não é? Culpa do mundo, que é grande demais!", "npc longgone", w = 3 },
    { "Sumi tanto que quase mandei um recado avisando que era eu.", "npc longgone", w = 3 },
    { "Faz tanto tempo que já esqueci o caminho. Mas os pés lembraram.", "npc longgone", w = 3 },
    { "Nem me pergunte por onde andei. Histórias demais para uma só conversa!", "npc longgone", w = 3 },
})

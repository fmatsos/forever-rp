local _, FRP = ...

-- Brazilian Portuguese (ptBR): more acts and speeches for a toast, a victory, thanks and a farewell. Same format as Pieces.lua.

local add = FRP.addPieces("pt")

---------------------------------------------------------------- Noble
add("noble", "toast", "acts", {
    { "ergue a taça à altura do coração e a volta para {target}", nil, nil, "mug hand" },
    { "segura a taça com as duas mãos e a apresenta a {target}", nil, "mounted", "mug hand" },
    { "pousa a mão livre no peito e bebe em homenagem a {target}", nil, nil, "mug hand" },
    { "derrama no chão um primeiro gole e dedica o seguinte a {target}", nil, "inn mounted", "mug" },
    { "bate de leve na mesa para anunciar um brinde a {target}", "inn", "mounted", "mug hand", w = 2 },
    { "descobre a cabeça e ergue a taça diante de {target}", "helmet", nil, "mug head", w = 2 },
    { "abre a capa num gesto largo para erguer a taça a {target}", "cloak", nil, "mug body", w = 2 },
    { "se inclina na sela para estender a taça a {target}", "mounted", nil, "mug body", w = 3 },
})
add("noble", "toast", "speech", {
    { "Que seu nome seja sempre dito com respeito." },
    { "Que a sua palavra valha sempre mais que o ouro." },
    { "Que nunca lhe falte quem guarde as suas costas." },
    { "À firmeza de quem não desiste dos seus." },
    { "Às lareiras que se acendem a esta hora.", "evening", nil, w = 2 },
    { "Às grandes jornadas que ainda esperam por você.", "younger", nil, w = 2 },
    { "Aos verdes bosques, e a quem os respeita.", "woods", nil, w = 2 },
    { "Às muralhas, e aos que velam sobre elas.", "city", nil, w = 2 },
})
add("noble", "victory", "acts", {
    { "estende a mão aberta a {target} em reconhecimento pela luta", nil, "mounted", "hand contact" },
    { "ergue o punho cerrado num triunfo contido diante de {target}", nil, nil, "hand" },
    { "recua um passo para ceder a {target} as honras da vitória", nil, "mounted", "body" },
    { "proclama o nome de {target} como quem anuncia um triunfo", nil, nil, "voice" },
    { "ergue a espada numa saudação de vitória a {target}", "sword", nil, "hand", w = 3 },
    { "apoia o escudo no chão e se inclina diante de {target}", "shield", "mounted", "hand body", w = 2 },
    { "ergue o cajado bem alto em saudação ao triunfo de {target}", "staff outdoors", "mounted", "hand", w = 2 },
    { "faz a montaria baixar a cabeça em honra à vitória de {target}", "mounted", nil, "body", w = 3 },
})
add("noble", "victory", "speech", {
    { "A vitória é tanto sua quanto minha." },
    { "Sua coragem falou por si." },
    { "Bem combatido. Minha estima por você só cresceu." },
    { "Que nenhum de nós esqueça o que custa vencer." },
    { "Este brasão que partilhamos saiu engrandecido.", "guild", nil, w = 2 },
    { "Mal nos conhecemos, e eu já lhe confiaria a vida.", "stranger", nil, w = 2 },
    { "Mais uma vez, você não me deixou só.", "companion", nil, w = 3 },
    { "Nem a escuridão destas terras nos venceu.", "grim", nil, w = 2 },
})
add("noble", "thanks", "acts", {
    { "toca a testa e depois o peito em agradecimento a {target}", nil, nil, "head hand" },
    { "se volta por inteiro para {target} e agradece com toda a atenção", nil, nil, "body voice" },
    { "dirige a {target} palavras de sincero reconhecimento", nil, nil, "voice" },
    { "se apruma antes de agradecer a {target} com toda a formalidade", nil, "mounted", "body" },
    { "inclina o elmo para {target} num agradecimento solene", "helmet", nil, "head", w = 3 },
    { "dobra um joelho por um instante em gratidão a {target}", "outdoors", "mounted", "body", w = 2 },
    { "junta as mãos enluvadas e inclina a fronte para {target} em agradecimento", "gloves", nil, "hand head", w = 2 },
    { "baixa os olhos com respeito ao agradecer a {target}", "seasoned", nil, "eyes", w = 2 },
})
add("noble", "thanks", "speech", {
    { "Sua atenção não passou despercebida. [Grato|Grata]." },
    { "Permita-me dizer o quanto isso vale para mim." },
    { "Guardarei este gesto com carinho." },
    { "O mundo precisa de mais gente assim. [Grato|Grata]." },
    { "Mal começou a andar por aí e já ajuda assim. [Obrigado|Obrigada].", "younger", nil, w = 2 },
    { "Poder contar com os nossos é um tesouro. [Obrigado|Obrigada].", "guild", nil, w = 2 },
    { "Não se espera tanto de quem mal nos conhece. [Grato|Grata].", "stranger", nil, w = 2 },
    { "Sua mesa e seu teto acolhem como um lar. [Obrigado|Obrigada].", "innkeeper", nil, w = 3 },
})
add("noble", "farewell", "acts", {
    { "se despede de {target} com os votos de um bom porvir", nil, nil, "voice" },
    { "estende a mão a {target} num adeus demorado", nil, "mounted npc", "hand contact" },
    { "recua três passos sem dar as costas a {target} e só então se retira", nil, "mounted", "body gone", mute = true },
    { "ergue a mão aberta em bênção de despedida sobre {target}", nil, nil, "hand" },
    { "se envolve na capa e faz a {target} uma mesura de adeus", "cloak", "mounted", "body", w = 2 },
    { "ajusta o elmo e faz a {target} a saudação de quem parte", "helmet", nil, "head hand", w = 2 },
    { "acompanha {target} com os olhos ao lhe desejar uma boa noite", "night", nil, "eyes voice", w = 2 },
    { "ergue o escudo num último cumprimento a {target}", "shield", nil, "hand", w = 3 },
})
add("noble", "farewell", "speech", {
    { "Que a honra continue ao seu lado." },
    { "Levo comigo uma boa lembrança deste encontro." },
    { "Se precisar de mim, não hesite em chamar." },
    { "Que os seus dias sejam longos e justos.", nil, "undead" },
    { "Há muito pela frente para você. Vá com coragem.", "younger", "npc", w = 2 },
    { "Foi uma honra conhecer alguém da sua experiência. Adeus.", "seasoned stranger", nil, w = 2 },
    { "Que as árvores antigas velem por você.", "woods", nil, w = 2 },
    { "Deixo você aos encantos da cidade. Adeus.", "city", nil, w = 2 },
})

---------------------------------------------------------------- Rough
add("rough", "toast", "acts", {
    { "empurra a própria caneca na mão de {target}", nil, nil, "mug hand" },
    { "ergue a bebida num solavanco que quase encharca {target}", nil, "mounted outofreach npc", "mug" },
    { "solta um berro de saúde na direção de {target} e entorna", nil, nil, "mug voice" },
    { "cospe a rolha do cantil e o estende a {target}", nil, "inn", "mug face" },
    { "puxa {target} pelo ombro para brindar de pertinho", "companion", "mounted outofreach", "mug contact", w = 3 },
    { "sopra a espuma da caneca e a levanta para {target}", "inn", nil, "mug face", w = 2 },
    { "esfrega a boca na luva e passa a bebida a {target}", "gloves", nil, "mug hand", w = 2 },
    { "bate o copo no próprio elmo e o estende para {target}", "helmet", nil, "mug head", w = 2 },
})
add("rough", "toast", "speech", {
    { "Bebe aí, que goela não é enfeite." },
    { "Ao que é nosso. E azar de quem quiser tomar." },
    { "Sem cerimônia. Encosta o copo aqui." },
    { "Que amanhã a ressaca poupe a gente.", nil, "selfundead" },
    { "À poeira que você ainda vai engolir.", "younger", nil, w = 2 },
    { "Chega mais. Bebida não pergunta nome.", "stranger", nil, w = 2 },
    { "Às botas, que já pisaram em muita porcaria.", "boots outdoors", "selftauren", w = 2 },
    { "Ao fole, à bigorna e a essa sede danada.", "smithing", nil, w = 2 },
})
add("rough", "victory", "acts", {
    { "cutuca {target} com o cotovelo para comemorar", nil, "mounted outofreach", "body contact" },
    { "urra feito bicho e aponta para {target}", nil, nil, "voice hand" },
    { "sacode os dois punhos no alto e arreganha os dentes para {target}", nil, nil, "hand face" },
    { "estala a língua e faz para {target} um sinal de serviço bem feito", nil, nil, "face hand" },
    { "joga o machado no ombro e pisca para {target}", "axe", nil, "hand eyes", w = 3 },
    { "gira a maça no punho e grita vitória para {target}", "mace", nil, "hand voice", w = 3 },
    { "desaba de costas no chão e ergue o punho para {target}", "outdoors afterfight", "mounted", "body hand", w = 2 },
    { "ergue o escudo acima da cabeça para {target} ver quem ganhou", "shield", nil, "hand body", w = 2 },
})
add("rough", "victory", "speech", {
    { "Isso, sim, é que é briga!" },
    { "Você não correu. Gostei." },
    { "Ganhamos. O resto é conversa." },
    { "Deixa eu respirar antes da próxima.", nil, "undead selfundead" },
    { "Com esse couro grosso, você aguenta qualquer tranco.", "tauren", nil, w = 2 },
    { "Baixinho e brabo. Do jeito que tem que ser.", "gnome man", "selfgnome", w = 2 },
    { "Essa ferragem toda aguentou bem, hein.", "armored", nil, w = 2 },
    { "Lugar desgraçado, mas hoje quem riu foi a gente.", "grim", nil, w = 2 },
})
add("rough", "thanks", "acts", {
    { "bate duas vezes no peito em agradecimento e aponta para {target}", nil, nil, "hand" },
    { "vira a cara para disfarçar a emoção e agradece a {target}", nil, nil, "head face eyes" },
    { "engole o orgulho para agradecer a {target}", nil, nil, "face voice" },
    { "ergue a mão como quem jura não esquecer o que deve a {target}", nil, nil, "hand" },
    { "tira a luva e a sacode no ar em agradecimento a {target}", "gloves", nil, "hand", w = 2 },
    { "empurra o elmo para trás só para agradecer a {target}", "helmet", nil, "head voice", w = 2 },
    { "puxa {target} num abraço de urso para agradecer", "companion", "mounted outofreach npc", "body contact", w = 3 },
    { "puxa um banco para {target} em sinal de gratidão", "inn", "mounted npc", "hand", w = 2 },
})
add("rough", "thanks", "speech", {
    { "Que mão na roda, hein. Valeu." },
    { "Isso veio bem a calhar. Valeu." },
    { "Quando a coisa apertar pro seu lado, me chama.", nil, "npc" },
    { "Olha, essa foi grande. [Obrigado|Obrigada]." },
    { "Mal pegou a estrada e já ajuda. Valeu.", "younger", nil, w = 2 },
    { "Gente do nosso povo não se larga. Valeu.", "samepeople", nil, w = 2 },
    { "Dos nossos, eu não esperava menos. Valeu.", "guild", nil, w = 2 },
    { "Seu aço é dos bons, igual a você. Valeu.", "smith", nil, w = 3 },
})
add("rough", "farewell", "acts", {
    { "acena de longe e arrasta um até mais para {target}", nil, "selfundead", "voice face" },
    { "berra um adeus para {target} por cima do ombro e dá o fora", nil, "mounted", "voice body gone", mute = true },
    { "bate a poeira da própria roupa e avisa {target} de que já vai", nil, nil, "hand voice" },
    { "bate uma palma na outra e se despede de {target}", nil, nil, "hand voice" },
    { "enterra o elmo na cabeça e faz um aceno seco para {target}", "helmet", nil, "head hand", w = 2 },
    { "joga a capa por cima do ombro e vai embora com um aceno a {target}", "cloak", "mounted", "body gone", mute = true, w = 2 },
    { "ajusta o cinto e se despede de {target} sem enrolar", "belt", nil, "hand", w = 2 },
    { "olha o caminho por um instante e dá um até logo a {target}", "outdoors", "mounted npc", "eyes voice", w = 2 },
})
add("rough", "farewell", "speech", {
    { "Chega de prosa. Já falei mais que a conta." },
    { "Juízo, se sobrou algum." },
    { "Melhor eu ir antes que eu me apegue." },
    { "Aparece de vez em quando, hein.", nil, "npc" },
    { "Vai pela sombra, que o sol tá de rachar.", "hot day", "npc inn", w = 2 },
    { "Cuidado com os mãos-leves da cidade.", "city", "npc", w = 2 },
    { "Não baixa a guarda, guri{|a}.", "younger", "npc", w = 2 },
    { "Conta meus cobres direito. Até.", "banker", nil, w = 3 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", "toast", "acts", {
    { "toca a taça nos lábios e aponta com ela para {target}", nil, nil, "mug face" },
    { "ergue a bebida à altura dos olhos e observa {target} por cima da borda", nil, nil, "mug eyes" },
    { "bate a unha duas vezes no copo e o inclina para {target}", nil, nil, "mug hand" },
    { "troca a própria taça pela de {target} e bebe sem piscar", nil, "mounted npc stranger", "mug contact" },
    { "bebe à saúde de {target} sob a sombra do capuz", "hood", nil, "mug head", w = 2 },
    { "esconde a taça sob a capa e a ergue só para {target} ver", "cloak", nil, "mug body", w = 2 },
    { "passa a ponta da adaga pela borda do copo e brinda a {target}", "dagger", nil, "mug hand", w = 3 },
    { "ergue a taça contra o luar antes de oferecê-la a {target}", "night outdoors", "rain snow", "mug", w = 2 },
})
add("mysterious", "toast", "speech", {
    { "Ao fio que amarrou os nossos caminhos." },
    { "Às portas que ainda não abrimos." },
    { "Que ninguém descubra o que celebramos." },
    { "Ao seu segredo, seja qual for." },
    { "Ao primeiro encontro. Raramente é por acaso.", "stranger", nil, w = 2 },
    { "Às raízes, que ouvem tudo.", "woods", nil, w = 2 },
    { "Ao que se cochicha nos becos da cidade.", "city", nil, w = 2 },
    { "Ao dia que nasce sem perguntar o que fizemos.", "morning", nil, w = 2 },
})
add("mysterious", "victory", "acts", {
    { "leva um dedo aos lábios e faz a {target} um aceno de triunfo", nil, nil, "hand head" },
    { "descreve com a mão um arco triunfal diante de {target}", nil, nil, "hand" },
    { "sussurra ao ouvido de {target} que a vitória é dos dois", nil, "mounted outofreach npc stranger", "voice contact", mute = true },
    { "cruza os braços e saboreia a vitória ao lado de {target}", nil, nil, "body" },
    { "puxa o capuz para trás e encara {target} com ar de triunfo", "hood", nil, "head eyes", w = 2 },
    { "faz o cajado tocar o chão uma única vez em honra de {target}", "staff", "mounted", "hand", w = 3 },
    { "gira a adaga entre os dedos e saúda {target} com ela", "dagger", nil, "hand", w = 3 },
    { "surge das sombras ao lado de {target} e celebra com um leve aceno", "night", "mounted", "body", w = 2 },
})
add("mysterious", "victory", "speech", {
    { "O destino hesitou. Nós, não." },
    { "Poucos saberão. Melhor assim." },
    { "Você luta como quem já viu o fim." },
    { "Um nó a menos na trama." },
    { "Os anos ensinam, e ensinaram bem a você.", "seasoned", nil, w = 2 },
    { "Os mortos conhecem o valor de um bom aliado.", "undead", nil, w = 2 },
    { "Há magia em você que eu não conhecia.", "shaman", nil, w = 2 },
    { "A noite viu tudo, e aprovou.", "night", nil, w = 2 },
})
add("mysterious", "thanks", "acts", {
    { "desenha um pequeno círculo sobre o peito em agradecimento a {target}", nil, nil, "hand" },
    { "fecha os olhos um instante em gratidão a {target}", nil, nil, "eyes face" },
    { "fecha o punho junto ao peito como quem guarda o favor de {target}", nil, nil, "hand" },
    { "mostra a {target} as palmas abertas num gesto antigo de gratidão", nil, nil, "hand" },
    { "afasta a aba da capa e se inclina muito de leve em gratidão a {target}", "cloak", "mounted", "body", w = 2 },
    { "descobre o rosto por um momento para agradecer a {target}", "hood", nil, "face head", w = 3 },
    { "toca o punho da adaga e promete a {target} retribuir o favor", "dagger", nil, "hand voice", w = 2 },
    { "deixa que só os olhos agradeçam a {target} na penumbra", "evening", nil, "eyes", mute = true, w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Há favores que mudam o rumo das coisas. [Obrigado|Obrigada]." },
    { "Não direi a ninguém o quanto lhe sou [grato|grata]." },
    { "Minha memória é longa. A gratidão também." },
    { "O acaso não explica isso. [Obrigado|Obrigada]." },
    { "Entre desconhecidos, isso é quase um enigma. [Obrigado|Obrigada].", "stranger", nil, w = 2 },
    { "Tão pouca estrada, e já enxerga tão longe. [Obrigado|Obrigada].", "younger", nil, w = 2 },
    { "Há luz até em terras como esta. [Obrigado|Obrigada].", "grim", nil, w = 2 },
    { "Os peixes guardam silêncio, e eu também. [Obrigado|Obrigada].", "fisher", nil, w = 3 },
})
add("mysterious", "farewell", "acts", {
    { "faz no ar o gesto de apagar uma vela e se despede de {target}", nil, nil, "hand voice" },
    { "traça no ar um sinal de proteção sobre {target} antes de partir", nil, nil, "hand gone", mute = true },
    { "dá as costas devagar e ergue a mão a {target} sem olhar para trás", nil, "mounted", "hand body gone", mute = true },
    { "diz a {target} um adeus que soa como promessa", nil, nil, "voice" },
    { "se funde à noite depois de um breve aceno a {target}", "night", "mounted inn", "body gone", mute = true, w = 3 },
    { "se cobre com a capa até os olhos e se despede de {target}", "cloak", nil, "body face", w = 2 },
    { "some entre as árvores com um último sinal a {target}", "woods outdoors", "mounted", "body gone", mute = true, w = 2 },
    { "se embrenha nas vielas após um olhar de adeus a {target}", "city", "mounted inn", "eyes gone", mute = true, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "O resto fica para outra hora." },
    { "Lembre-se de mim apenas se for preciso." },
    { "Que ninguém siga os seus passos.", nil, "npc" },
    { "Há coisas que me esperam. Adeus." },
    { "Já clareou. É a minha deixa.", "morning", nil, w = 2 },
    { "Mal nos conhecemos. Haverá tempo.", "stranger", nil, w = 2 },
    { "Que os loas só lhe sussurrem boas coisas.", "troll", nil, w = 2 },
    { "Que os bichos daqui não contem que me viram. Adeus.", "stables", nil, w = 3 },
})

---------------------------------------------------------------- Jovial
add("jovial", "toast", "acts", {
    { "equilibra a caneca na cabeça um instante antes de oferecê-la a {target}", nil, "mounted", "mug head" },
    { "engrossa a voz e anuncia um brinde solene a {target}", nil, nil, "mug voice" },
    { "entrelaça o braço no de {target} para beberem juntos", nil, "mounted outofreach npc stranger", "mug contact" },
    { "agita o copo três vezes no ar e aponta {target} como a razão do brinde", nil, nil, "mug hand" },
    { "sobe na ponta dos pés para erguer o copo bem alto a {target}", "selfshort", "mounted selftauren", "mug body", w = 2 },
    { "finge que o elmo é uma taça e brinda a {target}", "helmet", nil, "mug head", w = 2 },
    { "rodopia com a capa esvoaçando e estende a bebida a {target}", "cloak", "mounted", "mug body", w = 2 },
    { "puxa uma cantiga desafinada e ergue a caneca para {target}", "inn", nil, "mug voice", w = 3 },
})
add("jovial", "toast", "speech", {
    { "Um brinde a você, que ainda não fugiu de mim!", nil, "mysterious" },
    { "Que o fundo do copo demore a aparecer!", nil, "mysterious" },
    { "À sua pessoa, essa preciosidade!", nil, "mysterious" },
    { "Brindemos, antes que alguém faça um discurso!", nil, "mysterious" },
    { "Às caras novas! A sua é das boas!", "stranger", "mysterious", w = 2 },
    { "Aos veteranos, que já ergueram mais copos do que eu sei contar!", "seasoned", "mysterious", w = 2 },
    { "Ao sol, que me deu essa sede toda!", "hot day", "selfundead mysterious", w = 2 },
    { "À pesca! Que hoje só o copo fique vazio!", "fishing", "mysterious", w = 2 },
})
add("jovial", "victory", "acts", {
    { "levanta a mão de {target} como a de quem venceu um torneio", nil, "mounted outofreach npc", "hand contact" },
    { "imita uma fanfarra com a boca em homenagem a {target}", nil, nil, "voice face" },
    { "põe uma coroa imaginária na cabeça de {target}", nil, "mounted outofreach", "hand" },
    { "dá pulos de alegria diante de {target}", nil, "mounted selftauren selfundead", "body" },
    { "empunha a espada como estandarte e desfila diante de {target}", "sword", "mounted", "hand body", w = 3 },
    { "batuca no escudo uma marcha triunfal para {target}", "shield", nil, "hand", w = 3 },
    { "faz a montaria dar uma voltinha triunfal em torno de {target}", "mounted", nil, "body", w = 2 },
    { "chapinha nas poças festejando com {target}", "rain outdoors", "mounted selfundead", "body", w = 2 },
})
add("jovial", "victory", "speech", {
    { "Que dupla! Deviam fazer uma estátua!", nil, "mysterious" },
    { "Eu fiz a pose, você fez o resto!", nil, "mysterious" },
    { "Vencemos! Agora pode me elogiar!", nil, "mysterious" },
    { "Se perguntarem, eram o dobro!", nil, "mysterious" },
    { "Somos o orgulho dos nossos! Alguém avise!", "guild", "mysterious", w = 2 },
    { "De novo você! Virou o meu talismã?", "companion", "mysterious", w = 2 },
    { "Ganhamos, e de quebra esquentei os ossos!", "cold", "selfundead mysterious", w = 2 },
    { "Minhas botas exigem descanso depois dessa!", "boots afterfight", "mysterious selftauren", w = 2 },
})
add("jovial", "thanks", "acts", {
    { "finge desmaiar de gratidão nos braços de {target}", nil, "mounted outofreach npc stranger", "body contact" },
    { "junta as mãos e pisca os olhos de gratidão para {target}", nil, nil, "hand eyes" },
    { "agradece a {target} cantarolando", nil, nil, "voice" },
    { "abre bem os braços para mostrar a {target} o tamanho da gratidão", nil, nil, "hand body" },
    { "faz o elmo repicar feito sino em agradecimento a {target}", "helmet", nil, "head hand", w = 2 },
    { "estende a capa no chão em agradecimento para {target} passar", "cloak", "mounted npc", "body hand", w = 2 },
    { "ergue a caneca e declara {target} a melhor alma da estalagem", "inn", nil, "mug voice", w = 3 },
    { "grita um agradecimento a {target} para a cidade inteira ouvir", "city", nil, "voice", w = 2 },
})
add("jovial", "thanks", "speech", {
    { "Vou contar para todo mundo que você presta!", nil, "mysterious" },
    { "Assim você me acostuma mal! [Obrigado|Obrigada]!", nil, "mysterious" },
    { "Que alma caridosa! [Obrigado|Obrigada]!", nil, "mysterious" },
    { "Aceita um obrigado bem caprichado? Embrulhei agora!", nil, "mysterious" },
    { "Gente nova e já indispensável! [Obrigado|Obrigada]!", "younger", "mysterious", w = 2 },
    { "É por isso que uso as mesmas cores! [Obrigado|Obrigada]!", "guild", "mysterious", w = 2 },
    { "Se os preços baixarem, agradeço em dobro!", "merchant", "selfundead mysterious", w = 3 },
    { "Vou praticar bem longe de gente inocente! [Obrigado|Obrigada]!", "trainer", "mysterious", w = 3 },
})
add("jovial", "farewell", "acts", {
    { "agita os dois braços num adeus exagerado para {target}", nil, nil, "hand body" },
    { "finge enxugar uma lágrima enquanto dá tchau a {target}", nil, nil, "eyes hand" },
    { "sai de fininho e volta só para acenar outra vez a {target}", nil, "mounted", "body gone", mute = true },
    { "se despede de {target} cantando em falsete", nil, nil, "voice", mute = true },
    { "sacode a capa como um lenço de despedida para {target}", "cloak", nil, "hand body", w = 2 },
    { "faz o elmo girar no dedo e dá tchau a {target}", "helmet", nil, "hand head", w = 2 },
    { "se despede de {target} fazendo da porta da estalagem um palco", "inn", "mounted", "body", w = 2 },
    { "agita a ponta do cajado num tchauzinho para {target}", "staff", nil, "hand", w = 3 },
})
add("jovial", "farewell", "speech", {
    { "Já vou! Segurem os aplausos!", nil, "mysterious" },
    { "Tchau! Prometo voltar com histórias piores!", nil, "mysterious" },
    { "Adeus! E mande lembranças a quem perguntar por mim!", nil, "mysterious" },
    { "Não chore muito, que eu volto!", nil, "mysterious" },
    { "Até! Foi ótimo estrear essa amizade!", "stranger", "npc mysterious", w = 2 },
    { "Cresça, mas não muito! Tchau!", "younger", "npc mysterious", w = 2 },
    { "Bom dia e até! Tente não voltar para a cama!", "morning", "mysterious", w = 2 },
    { "Dê um beijinho nas minhas moedas! Tchau!", "banker", "mysterious", w = 3 },
})

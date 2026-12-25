local _, FRP = ...

-- Brazilian Portuguese (ptBR), written in the language: dev/LANGUAGES.md.
-- Address: "você" in the four tones; the rough one is familiar by its words (tá, pra, cê), never noble nor mysterious.
-- What the voices rest on: there is no database of NPC texts by race for Portuguese. The character of each people
-- comes from the English and Spanish NPC texts; the Brazilian colour from the client's unsorted texts
-- (BroadcastText ptBR, no speaker): "guri", "guria", "bah", "tchê" and "tu" with a third person verb, attributed to
-- dwarves and trolls by inference; "Eluna", "Mãe Terra", "Dama Sombria", "Renegados", "loas", "Força e honra",
-- "Sangue e trovão", "Throm-Ka". "Mermão" is the usual Brazilian troll address, not found in that export.

local P = { noble = {}, rough = {}, mysterious = {}, jovial = {} }
local V = {}

---------------------------------------------------------------- Rough: greetings, introductions, townsfolk
P.rough.acts = {
    { "levanta dois dedos para {target}", nil, "present", "hand" },
    { "aponta o queixo na direção de {target}", nil, nil, "head" },
    { "cumprimenta {target} com um aceno seco de cabeça", nil, nil, "head" },
    { "resmunga um cumprimento para {target}", nil, nil, "voice", mute = true },
    { "solta um grunhido na direção de {target}", nil, "present", "voice", mute = true },
    { "se detém diante de {target}", nil, "mounted", "body", weak = true },
    { "se planta na frente de {target}", nil, "mounted", "body", weak = true },
    { "diminui o passo ao lado de {target}", nil, "inn mounted npc", "body", weak = true },
    { "dá um tapa no ombro de {target}", "known", "mounted outofreach", "hand contact" },
    { "cumprimenta {target} levando dois dedos à testa", nil, nil, "hand" },
    { "acena para {target}", nil, nil, "hand" },
    { "mede {target} de cima a baixo", nil, "known npc", "eyes", weak = true },
    { "bate no peito em saudação a {target}", nil, nil, "hand" },
    { "chama {target} a plenos pulmões", nil, "npc", "voice face", weak = true },
    { "chega para o lado e abre caminho a {target}", nil, "mounted npc present inn", "body" },
    { "ergue a caneca para {target}", "inn", "npc", "hand mug", w = 2 },
    { "empurra um banco com o pé na direção de {target}", "inn", "npc mounted selftauren", "body mug", w = 2 },
    { "se encosta no balcão ao lado de {target}", "inn", "mounted", "body", weak = true, w = 2 },
    { "cutuca {target} com o cotovelo", "companion", "mounted outofreach", "body contact", w = 2 },
    { "freia a montaria ao lado de {target}", "mounted", nil, "body hand", weak = true, w = 3 },
    { "estende a mão calejada a {target}", "present", "mounted", "hand contact" },
    { "limpa a palma na calça e estende a mão a {target}", "present", "mounted", "hand contact" },
    { "agarra a mão de {target} num aperto de esmagar", "present", "mounted", "hand contact" },
    { "apoia os cotovelos no balcão de {target}", "counter", "mounted", "body hand", weak = true, w = 3 },
    { "bate no balcão para chamar {target}", "counter", nil, "hand", weak = true, w = 2 },
    { "endireita as costas ao passar por {target}", "guard", "mounted", "body", w = 2 },
}
P.rough.manners = {
    { "e resmunga", nil, nil, "voice", voiced = true }, { "e rosna entre os dentes", nil, "night", "voice face", voiced = true },
    { "e pergunta na lata", nil, "present", "voice", voiced = true, asks = true },
    { "sem dizer nada", nil, nil, "voice", mute = true },
    { "de cara fechada", nil, "companion", "face" },
    { "sem cerimônia", nil, nil, "face" },
    { "sem nem diminuir o passo", "greet", "inn mounted npc", "body face", mute = true },
    { "coçando a nuca", nil, nil, "hand" },
    { "segurando um bocejo", nil, "day selfundead", "voice face" },
    { "piscando para espantar o sono", "morning", "selfundead", "eyes face" },
    { "disfarçando um sorriso", "known", nil, "face" },
    { "de olho meio desconfiado", "stranger", nil, "eyes face" },
    { "de braços cruzados", nil, "mounted", "hand" },
    { "esfregando as mãos pretas de fuligem", "smithing", nil, "hand craft", w = 2 },
    { "sacudindo o pó de pedra da barba", "mining beard", nil, "craft hand", w = 2 },
    { "apoiando o peso na picareta", "mining outdoors", "mounted", "craft hand", w = 2 },
    { "mudando a vara de pesca de ombro", "fishing outdoors", nil, "craft hand", w = 2 },
    { "encolhendo os ombros de frio", "cold", "selfundead", "cold head body", w = 2 },
    { "enxugando o suor da testa", "hot", "selfundead", "hot hand", w = 2 },
    { "sem largar a caneca", "inn", nil, "hand mug", w = 2 },
    { "de boca cheia", "inn", nil, "voice", mute = true, w = 2 },
    { "esticando o pescoço para enxergar direito", "selfshort tall", nil, "eyes head", w = 2 },
    { "sem se dar ao trabalho de desmontar", "mounted", nil, "body", w = 2 },
}
P.rough.speech = {
    { "Opa." }, { "E aí." }, { "Fala." }, { "Opa, tudo certo?", "known" }, { "Eu te conheço?", "stranger" },
    { "Cê não é daqui, não.", "stranger outdoors", "samepeople" }, { "Vai ficar aí só olhando?", "stranger outdoors" },
    { "Ih, cê de novo?", "known", "companion" }, { "Ainda de pé, é?", "known" }, { "Quais são as novas?", "known" },
    { "Bem que eu achei que era você.", "known", "companion" }, { "A vida tem te tratado bem?", "known" },
    { "Olha só o que a estrada trouxe de volta!", "companion" }, { "Já tava com saudade. Quase.", "companion" },
    { "Mais {magro|magra} você não ficou, não.", "companion" },
    { "Já de pé?", "morning", "npc" }, { "Ainda não foi dormir?", "night", "npc undead" }, { "Dia comprido, hein?", "evening" },
    { "Tá um gelo aqui fora.", "cold", "selfundead", "cold", w = 2 }, { "Calor do cão.", "hot", "selfundead", "hot", w = 2 },
    { "Olha onde pisa por essas bandas.", "outdoors", "npc" }, { "Não gosto daqui. Fede a morte.", "grim", nil, nil, w = 3 },
    { "Tem gente demais nessa cidade.", "city", "counter" }, { "Senta aí, a cerveja é boa.", "inn", "npc", "mug", w = 2 },
    { "Se tiver com fome, o ensopado não mata.", "inn", "npc undead", w = 2 },
    { "Se essa armadura começar a ranger, me procura.", "smithing known armored", nil, "craft", w = 2 },
    { "Viu algum veio bom por aí?", "mining outdoors", "npc", "craft" },
    -- The target's people
    { "Chegou de fininho, hein?", "short", "selfshort npc", nil, w = 3 },
    { "Abaixa um pouco, que eu quero ver essa cara.", "tall selfshort", "npc", nil, w = 2 },
    { "Bom ver uma barba de respeito.", "dwarf man selfdwarf", nil, nil, w = 3 },
    { "Gente dos clãs eu cumprimento com gosto.", "dwarf woman selfdwarf", nil, nil, w = 2 },
    { "Não mexe em nada que possa explodir, tá?", "gnome", "npc", nil, w = 2 },
    { "Tá longe das suas árvores, hein?", "elf outdoors", "npc woods", nil, w = 2 },
    { "Você tem jeito de quem não arreda o pé.", "human", "npc selfhuman" },
    { "Você tem cara de quem não foge de uma boa briga. Gostei.", "orc", "selforc npc", nil, w = 2 },
    { "Que presas bem cuidadas, hein? Capricho.", "troll", "selftroll npc", nil, w = 2 },
    { "Cuidado onde bota esses cascos.", "tauren", "selftauren npc", nil, w = 2 },
    { "Até que a morte te caiu bem, viu.", "undead", "selfundead npc", nil, w = 2 },
    { "Como é andar em chão firme?", "skyborne", "selfskyborne npc", nil, w = 2 },
    -- The target's class
    { "Bela pilha de ferro que você tá vestindo.", "armored", "npc" }, { "Você deve ter um soco pesado.", "warrior", nil, nil, w = 2 },
    { "Tira a mão da minha bolsa de moedas.", "rogue", "companion", nil, w = 3 },
    { "Nem pensa em me transformar em ovelha.", "mage", nil, nil, w = 3 }, { "Mantém esses demônios na coleira, ouviu?", "warlock", nil, nil, w = 3 },
    { "Se eu tomar uma pancada feia, conto com você.", "healer", "younger", nil, w = 2 }, { "Essa sua fera morde?", "hunter", nil, nil, w = 2 },
    { "[Paladino|Paladina] cumprimenta {paladino|paladina}.", "paladin selfpaladin", nil, nil, w = 3 },
    { "Qual é a forma de hoje? Urso? Gato?", "druid known", nil, nil, w = 2 },
    { "Pouca estrada pra andar por aqui {sozinho|sozinha}, não?", "younger outdoors", "npc" }, { "Me falaram pra não arrumar briga com gente do seu tipo.", "seasoned stranger", "npc" },
    { "Mesmas cores nas costas. A gente se ajuda.", "guild", nil, nil, w = 2 },
    -- What the NPC does
    { "Me serve uma coisa forte.", "innkeeper", nil, "mug", w = 4 }, { "Tem cama sobrando pra hoje à noite?", "innkeeper", "morning", nil, w = 3 },
    { "Bela bigorna essa sua.", "smith smithing", nil, "craft", w = 4 }, { "A forja tá quente?", "smith", nil, nil, w = 3 },
    { "Vamos ver o que tem aí pra vender.", "merchant", nil, nil, w = 4 }, { "Não vem me cobrar preço de forasteiro.", "merchant", "liked", nil, w = 3 },
    { "Alguma coisa se mexendo por aí?", "guard", nil, nil, w = 4 }, { "Não congela, {parado|parada} aí esse tempo todo?", "guard cold", nil, "cold", w = 3 },
    { "Os bichos já comeram?", "stables", nil, nil, w = 4 }, { "Ainda tenho uma coisa ou outra pra aprender.", "trainer", nil, nil, w = 3 },
    { "Os peixes tão mordendo hoje?", "fisher", nil, nil, w = 4 }, { "Meu dinheiro continua onde eu deixei?", "banker", nil, nil, w = 4 },
    { "E aí, o que manda?", "npc" }, { "Tem um minutinho?", "npc" }, { "Sempre bom ver essa cara.", "npc liked" },
    { "Descansa as pernas um pouco.", nil, "npc" }, { "Fica à vontade.", "inn", "npc" }, { "Chega pra lá, cabe mais um.", "inn", "npc mounted" },
    { "Que vento te traz pra cá?", nil, "npc" }, { "Ha, companhia.", nil, "npc" }, { "Eu tava querendo alguém pra prosear.", nil, "npc" },
    { "Você tem cara de gente honesta. Pra variar.", "stranger" }, { "Tá aprontando o quê?", nil, "npc" },
    { "Ainda gastando sola por aí?", "known outdoors" }, { "As mesmas figuras de sempre, hein?", "known" },
    { "Tenho duas perguntas e pouca paciência.", "npc" }, { "Ainda tá atendendo, pelo menos?", "counter" },
    { "Me dá uma mãozinha com um negócio?", "npc" }, { "É você que o pessoal vem procurar, né?", "npc", "liked" }, { "Parece tudo sossegado por aqui.", "npc" },
    -- Introductions
    { "Meu nome é {me}.", "present" }, { "{me}. E você, como te chamam?", "present" }, { "Me chamam de {me}. Guarda aí, que eu não repito.", "present" },
    { "{me}. Não falo muito, mas cumpro o que falo.", "present" }, { "Se perguntarem, você conheceu {me}.", "present" },
    { "{me}, das forjas. Você quebra, eu conserto.", "present smithing", nil, "craft", w = 2 }, { "{me}. Cavo, bato e bebo.", "present mining", nil, "craft", w = 2 },
    { "{me}. Senta, que eu não converso em pé.", "present inn", nil, "mug", w = 2 },
    { "{me}. Mexe com magia, é? Vamos ver.", "present mage", nil, nil, w = 2 }, { "{me}. Você parece saber qual lado da espada se segura. Bom começo.", "present warrior", nil, nil, w = 2 },
    { "{me}. Vê se não esquece.", "present" }, { "Sou {me}. O resto a gente conversa bebendo.", "present" },
    { "{me}. Falo o que penso, e doa a quem doer.", "present" }, { "Pode chamar de {me}. Ou só grita, que também serve.", "present" },
    { "{me}. Falo alto, já vou avisando.", "present" },
}

---------------------------------------------------------------- Rough: the other gestures
P.rough.gestures = {
friend = {
acts = {
    { "puxa {target} para um abraço de quebrar os ossos", nil, "mounted outofreach", "hand contact" }, { "dá um encontrão de ombro em {target}", nil, "mounted outofreach short", "body contact", weak = true },
    { "dá um tapão nas costas de {target}", nil, "mounted outofreach", "hand contact" }, { "grunhe de gosto ao ver {target}", nil, nil, "voice eyes", mute = true },
    { "vai até {target} de braços abertos", nil, "mounted", "body hand" }, { "balança a cabeça ao reconhecer {target}", nil, nil, "head eyes", weak = true },
    { "faz sinal para {target} chegar mais", nil, nil, "hand", weak = true }, { "quase esmaga os dedos de {target} num aperto de mão", nil, "mounted", "hand contact" },
    { "arrasta um banco para {target}", "inn", "mounted", "hand", w = 2 }, { "freia a montaria ao avistar {target}", "mounted", nil, "body eyes", weak = true, w = 2 },
},
manners = {
    { "sem conseguir esconder a alegria", nil, nil, "face" }, { "com um sorriso torto", nil, nil, "face" }, { "sem economizar na força", nil, nil, "body", after = "contact" },
    { "fungando alto", nil, "selfundead", "voice", mute = true }, { "balançando a cabeça sem acreditar", nil, nil, "head" },
},
speech = {
    { "Olha você aí!" }, { "Ainda {vivo|viva}, é?", nil, "undead" }, { "Demorou, hein?" }, { "Quase que eu comecei a me preocupar." }, { "Bom ver essa cara feia de novo." },
    { "Já não era sem tempo." }, { "Nunca duvidei que você voltava." }, { "Sem você isso aqui fica um tédio só." }, { "Onde é que a gente tinha parado?" }, { "Você não mudou nada. Que pena." },
    { "Anda, conta: em quem andou batendo?" }, { "Senta, que você tá um bagaço.", "inn", "mounted", nil, w = 2 },
    { "Pelo visto, continua ligeiro como sempre.", "short", "selfshort", nil, w = 2 }, { "Cresceu mais ainda, foi?", "tall selfshort", nil, nil, w = 2 },
    { "Os demônios ainda não te comeram?", "warlock", nil, nil, w = 2 }, { "E essa sua fera, como vai?", "hunter", nil, nil, w = 2 },
    { "Devolve minha bolsa que eu te dou um abraço.", "rogue", nil, nil, w = 2 }, { "O clã andou perguntando por você.", "dwarf selfdwarf", nil, nil, w = 2 },
    { "Chega aqui, que eu tenho um causo pra te contar." }, { "Fiquei remoendo aquelas suas histórias." }, { "Cansou de bater perna?" }, { "A mesma cara de sempre. Ainda bem." },
    { "Quanta estrada desde a última vez." }, { "Não tinha com quem resmungar." }, { "Tem muito assunto pra botar em dia, hein?" }, { "Eu sabia que você era cabeça-dura demais pra sumir." },
    { "Seu lugar continua guardado." },
} },
toast = {
acts = {
    { "bate a caneca na de {target}", nil, "mounted", "hand mug" }, { "levanta a caneca para {target}", nil, nil, "hand mug" },
    { "faz uma caneca deslizar até {target}", "inn", "mounted", "hand mug", w = 2 }, { "brinda com {target}", nil, "mounted", "hand mug" },
    { "esvazia a caneca à saúde de {target}", nil, nil, "hand mug voice drunk", mute = true }, { "completa a caneca de {target} antes de brindar", nil, "mounted", "hand mug" },
    { "oferece um gole do cantil a {target}", nil, "inn", "hand mug" }, { "ergue o copo para os lados de {target}", nil, nil, "hand mug" }, { "bate a caneca na mesa em honra de {target}", "inn", "mounted", "hand mug" },
},
manners = {
    { "sem derramar uma gota", nil, nil, "body", after = "drunk" }, { "com um arroto satisfeito", nil, nil, "face", mute = true, after = "drunk" },
    { "com um sorriso torto", nil, nil, "face" }, { "respingando bebida para todo lado", "inn", nil, "body" }, { "sem firula", nil, nil, "face" },
},
speech = {
    { "Saúde!" }, { "Manda pra dentro, que esquenta.", nil, "hot" }, { "Vira, vira!" }, { "Aos que não tão mais aqui.", nil, "jovial" }, { "Aos nossos ossos velhos, enquanto aguentarem." },
    { "Se arde, é da boa." }, { "Primeiro bebe, depois fala." }, { "A próxima é por sua conta." }, { "À boa briga, e a quem sai dela andando." },
    { "Cê tá com cara de quem precisa." }, { "Vai devagar, que você não tem costume.", "younger" }, { "Até que enfim, alguém que sabe beber.", "dwarf", nil, nil, w = 2 },
    { "Vamos ver se elfo aguenta cerveja.", "elf", "selfelf", nil, w = 2 }, { "Desliga as engrenagens um pouco e bebe!", "gnome", "selfshort", nil, w = 2 },
    { "Nada de truque mágico na minha bebida, ouviu?", "mage", nil, nil, w = 2 }, { "Não tem coisa melhor contra o frio.", "cold", "selfundead", "cold", w = 2 },
    { "Com um calor desses, não se recusa.", "hot", "selfundead", "hot", w = 2 }, { "A última. Bom, a penúltima.", "night" }, { "Às nossas cores!", "guild", nil, nil, w = 2 },
    { "À sua saúde, e depois à minha.", nil, "undead" }, { "Esvazia isso, pra gente começar de novo." }, { "Aos nossos pés, e a cada légua que aguentaram.", nil, "selftauren" }, { "A quem paga o que deve." },
    { "Ao teto, ao fogo e ao barril.", "inn" }, { "A você, e o amanhã que se dane." }, { "Que a sua goela nunca seque." }, { "Um pela sede, outro pelo gosto." },
    { "A quem cair primeiro debaixo da mesa.", "inn" }, { "Às nossas mães, que não tão olhando." },
    { "Bebe logo, antes que eu beba por você." }, { "À vida, enquanto dura." }, { "Você tem o cotovelo ligeiro. Bom sinal." },
} },
battle = {
acts = {
    { "estala os dedos e chama {target} para o seu lado", nil, nil, "hand eyes" }, { "cutuca {target} com o cotovelo", nil, "mounted outofreach", "body contact", weak = true },
    { "cospe nas mãos e faz sinal para {target} vir junto", nil, nil, "hand" }, { "empunha a arma e se põe à frente de {target}", "weapon", "mounted", "hand body" },
    { "faz sinal para {target} ficar para trás", nil, "seasoned", "hand" }, { "aponta a encrenca adiante para {target} com o queixo", nil, nil, "head" },
    { "cerra os dentes e troca um olhar com {target}", nil, nil, "face eyes" }, { "bate o punho no de {target}", nil, "mounted outofreach", "hand contact" },
},
manners = {
    { "ajeitando o cinto", "belt", nil, "hand" }, { "soltando os ombros", nil, nil, "body" }, { "com um sorriso feroz", nil, nil, "face" },
    { "sem tirar o olho do inimigo", nil, nil, "eyes" }, { "bufando pelo nariz", nil, "selfundead", "voice", mute = true },
},
speech = {
    { "Vamos mostrar pra eles!" }, { "Se tiver com medo, fica atrás de mim.", nil, "seasoned warrior" }, { "Bate primeiro, conversa depois." }, { "O grandão é meu." },
    { "Vê se não entra na minha frente." }, { "Se eu cair, cê me levanta." }, { "Tá {pronto|pronta}? Eu tô." }, { "Bora acabar logo com isso." }, { "Isso vai doer." },
    { "Já vi coisa mais feia." }, { "Você solta os feitiços, eu faço o resto.", "mage", nil, nil, w = 2 }, { "Se a coisa feder, você me remenda, tá?", "healer", nil, nil, w = 2 },
    { "Você e eu, na linha de frente.", "warrior", nil, nil, w = 2 }, { "Eu e a sua fera vamos na frente.", "hunter", nil, nil, w = 2 }, { "Eu seguro os bichos, cê fura.", "rogue", nil, nil, w = 2 },
    { "Não deixa esse demônio me morder.", "warlock", nil, nil, w = 2 }, { "Vira urso em cima deles, que resolve.", "druid", nil, nil, w = 2 }, { "Olha e aprende.", "younger", nil, nil, w = 2 },
    { "Vai na frente. É você que sabe como faz.", "seasoned", nil, nil, w = 2 }, { "Usa essa cabeça de inventor e acha o ponto fraco.", "gnome", "selfshort", nil, w = 2 }, { "Os joelhos são comigo.", "selfshort" },
    { "Guarda o fôlego pra gritar depois." }, { "Fica de lado, que eu bato largo." }, { "Entra, quebra e sai." }, { "Minha mão tá coçando." },
    { "No sinal, a gente avança. O sinal sou eu." }, { "Fica na minha sombra, que o bicho é grande.", nil, "short selfshort" }, { "Me dá um espaço." }, { "Relaxa, eu tenho um plano. É bater." },
    { "Tá cheirando a pancadaria." },
} },
victory = {
acts = {
    { "dá um empurrão amistoso em {target}", nil, "mounted outofreach", "body contact" }, { "enxuga a testa e olha para {target}", nil, "selfundead", "hand eyes", weak = true },
    { "recupera o fôlego ao lado de {target}", nil, "selfundead", "body", weak = true }, { "soca o ar em triunfo ao lado de {target}", nil, nil, "hand" },
    { "sacode a poeira na frente de {target}", nil, nil, "hand", weak = true }, { "guarda a arma e acena com a cabeça para {target}", "weapon", nil, "hand head" },
    { "bate a palma da mão na de {target}", nil, "mounted outofreach", "hand contact" }, { "dá um sorriso cansado a {target}", nil, nil, "face" },
},
manners = {
    { "massageando o ombro", nil, nil, "hand" }, { "com cara de quem gostou", nil, nil, "face" }, { "bufando feito um boi", nil, "selfundead", "voice", mute = true },
    { "estalando o pescoço", nil, nil, "head" },
},
speech = {
    { "Nada mau, hein?" }, { "Já passei por coisa pior." }, { "Serviço feito." }, { "Você tá {inteiro|inteira}, já é alguma coisa." }, { "Tem mais algum?" }, { "Isso me deu uma sede.", nil, "selfundead" },
    { "Você bateu bonito." }, { "Quando quiser, a gente repete." }, { "Tá doendo tudo. Bom sinal.", nil, "selfundead" }, { "Não conta pra ninguém, mas eu quase escorreguei." },
    { "Tá cheirando a chamuscado. Bom trabalho.", "mage", nil, nil, w = 2 }, { "Sem você eu tava [estirado|estirada] no chão.", "healer", nil, nil, w = 2 }, { "Você bate que nem árvore caindo.", "warrior", nil, nil, w = 2 },
    { "Essa sua fera mereceu um osso.", "hunter", nil, nil, w = 2 }, { "Nem vi a sua arma se mexer.", "rogue", nil, nil, w = 2 }, { "O seu demônio fez a parte dele.", "warlock", nil, nil, w = 2 },
    { "Até que você se virou bem.", "younger", nil, nil, w = 2 }, { "O pesado sobrou para você, tenho que admitir.", "seasoned", nil, nil, w = 2 }, { "Vai dar martelada pra desamassar isso tudo.", "smithing", nil, "craft" },
    { "Quem ainda tem todos os dentes?" }, { "Pronto, acabou." }, { "A gente tá uma beleza, hein?" }, { "Já tirei cochilo mais sossegado que isso.", nil, "selfundead" },
    { "Você não perdeu a cabeça. Boa." }, { "Certo. Vamos comer?", nil, "selfundead" }, { "Pra eles aprenderem." }, { "Tô [moído|moída], mas faria de novo.", nil, "selfundead" },
    { "Essa a gente ainda vai contar muito." },
} },
thanks = {
acts = {
    { "dá um tapa no ombro de {target}", nil, "mounted outofreach npc", "hand contact", weak = true }, { "coça a nuca diante de {target}", nil, nil, "hand", weak = true },
    { "resmunga um agradecimento a {target}", nil, nil, "voice", mute = true }, { "agradece a {target} com um aceno de cabeça", nil, nil, "head" }, { "grunhe sua gratidão a {target}", nil, nil, "voice", mute = true },
    { "aperta a mão de {target} com um pouco de força demais", nil, "mounted", "hand contact", weak = true }, { "agradece a {target} com um empurrão amistoso", nil, "npc mounted outofreach", "body contact" },
    { "levanta a mão para {target} em agradecimento", nil, nil, "hand" }, { "encara as próprias botas na frente de {target}", "boots", "mounted selftauren", "eyes", weak = true },
},
manners = {
    { "sem olhar direito nos olhos {dele|dela}", nil, nil, "eyes" }, { "meio sem jeito", nil, nil, "face" }, { "se enrolando com as palavras", nil, nil, "voice", mute = true }, { "limpando a garganta", nil, nil, "voice" },
},
speech = {
    { "Valeu." }, { "Certo. Fico te devendo uma." }, { "Não esqueço esse tipo de coisa. Valeu." }, { "Não precisava. Mas valeu." }, { "Valeu. A próxima rodada é minha.", nil, "innkeeper" },
    { "Você é gente boa. [Obrigado|Obrigada]." }, { "Não sou bom de falar isso. [Obrigado|Obrigada].", "selfman" }, { "Não sou boa de falar isso. [Obrigado|Obrigada].", "selfwoman" },
    { "Valeu. Precisando de braço forte, sabe onde achar.", nil, "npc" }, { "Vou lembrar disso. [Obrigado|Obrigada]." },
    { "[Agradecido|Agradecida]. Só não espalha." }, { "Valeu. O que precisar de conserto é por minha conta.", "smithing", "smith", "craft" }, { "Que coração enorme, o seu. Valeu.", "short", "selfshort", nil, w = 2 },
    { "Valeu. É bom ficar debaixo do seu teto.", "innkeeper", nil, nil, w = 4 }, { "Valeu. Serviço de primeira.", "smith", nil, nil, w = 4 }, { "Valeu. Desta vez nem me roubou.", "merchant", nil, nil, w = 4 },
    { "Valeu por montar guarda. O povo dorme melhor.", "guard", nil, nil, w = 4 }, { "Valeu por cuidar dos bichos.", "stables", nil, nil, w = 4 }, { "Valeu pela lição.", "trainer", nil, nil, w = 4 },
    { "Valeu. Continua guardando aquilo tudo pra mim.", "banker", nil, nil, w = 4 }, { "Valeu. Guarda um dos gordos pra mim.", "fisher", nil, nil, w = 4 },
    { "Isso foi decente. Valeu." }, { "Valeu. Você é legal, mas não vai se achar.", nil, "npc" }, { "Vou retribuir, dou minha palavra." }, { "Bom... [obrigado|obrigada], é isso." },
    { "Valeu. Tenho boa memória pra essas coisas." }, { "Você foi direito comigo. Valeu." }, { "Valeu. Um dia eu devolvo." }, { "Valeu. Tirou um peso das minhas costas." },
} },
farewell = {
acts = {
    { "acena para {target} e vira as costas", nil, "mounted", "body hand gone", mute = true }, { "joga a mochila no ombro e faz um aceno a {target}", nil, "mounted", "hand" },
    { "ergue a mão em despedida a {target}", nil, nil, "hand" }, { "se despede de {target} com um movimento de queixo", nil, nil, "head" },
    { "dá um último tapa no ombro de {target}", nil, "npc mounted outofreach", "hand contact" }, { "grunhe um até mais para {target}", nil, nil, "voice", mute = true },
    { "desencosta do balcão de {target}", "counter", "mounted", "body", weak = true, w = 2 }, { "empurra o banco para trás e faz um aceno a {target}", "inn", "npc mounted", "body", w = 2 },
    { "dá meia-volta na montaria e acena para {target}", "mounted", nil, "body hand", w = 3 },
},
manners = {
    { "ajeitando o cinto", "belt", nil, "hand" }, { "sem cerimônia", nil, nil, "face" }, { "bocejando", "evening", "selfundead", "voice", mute = true }, { "sem olhar para trás", nil, nil, "eyes", mute = true, after = "gone" },
},
speech = {
    { "Beleza, a gente se vê!" }, { "Não dá pra ficar aqui pra sempre. Fui." }, { "Se cuida." }, { "Vê se continua {vivo|viva}.", nil, "npc undead" }, { "A gente se esbarra por aí." }, { "Não vai morrer de bobeira.", nil, "npc undead" },
    { "Bom, tô indo." }, { "Até a próxima. Você paga.", nil, "npc" }, { "Boa estrada!", nil, "npc" }, { "Vai dormir, que você tá {acabado|acabada}. Boa noite.", "night", "npc undead" }, { "Tá ficando tarde, vou pra dentro.", "evening" },
    { "Se agasalha, que o frio tá brabo. Falou.", "cold", nil, "cold", w = 2 }, { "Não fica dando sopa por aqui {sozinho|sozinha}.", "grim", "npc", nil, w = 3 }, { "Olha onde pisa lá fora.", "outdoors", "npc" },
    { "Cuidado pelo caminho. Falou.", "short", "selfshort", nil, w = 2 }, { "E pega leve com o fogo. Até mais.", "mage", nil, nil, w = 2 }, { "Deixa essas mãos nos seus próprios bolsos. Fui.", "rogue", nil, nil, w = 2 },
    { "Dá comida boa pra essa fera. Até.", "hunter", nil, nil, w = 2 }, { "Que a sua caneca nunca seque.", "dwarf selfdwarf", nil, nil, w = 2 }, { "Honra essas cores. Até.", "guild", nil, nil, w = 2 },
    { "Guarda um barril gelado pra mim.", "innkeeper", nil, nil, w = 4 }, { "Boa guarda. Não vai cochilar.", "guard", nil, nil, w = 4 }, { "Não deixa essa forja esfriar.", "smith", nil, nil, w = 4 },
    { "Volto quando a bolsa tiver mais pesada.", "merchant", nil, nil, w = 4 }, { "Dá um agrado neles por mim. Falou.", "stables", nil, nil, w = 3 }, { "Vou praticar isso tudo. Até mais.", "trainer", nil, nil, w = 4 },
    { "Nada de botar a mão no meu dinheiro enquanto eu tô fora.", "banker", nil, nil, w = 4 }, { "Boa pescaria.", "fisher", nil, nil, w = 4 },
    { "Bom, a estrada tá esperando.", nil, "npc" }, { "Cuida desse couro aí." }, { "Vou antes que eu crie raiz." }, { "Qualquer dia desses eu apareço." },
    { "Se alguém te encher, diz que me conhece. Falou." }, { "Manda um abraço pros seus. Até." }, { "Tô indo, e nada de choradeira." }, { "Não pega estrada de barriga vazia, hein.", nil, "npc tauren orc dwarf undead" },
    { "Qualquer hora a gente repete.", nil, "npc" }, { "Olho aberto e bucho cheio. Fui." }, { "Tô indo, tem muito chão pela frente.", "outdoors", "npc" }, { "Já tive companhia pior. Até." },
    { "Minhas botas tão inquietas. Falou.", nil, "selftauren" }, { "Peito aberto e braço firme. Até.", nil, "npc" }, { "Até a estrada dizer o contrário." },
} },
}

---------------------------------------------------------------- Dwarves
V.Dwarf = { accent = "tu",
manners = {
    { "e diz com o vozeirão das montanhas", nil, nil, "voice", voiced = true }, { "e troveja", nil, "mysterious", "voice", voiced = true, loud = true },
    { "e resmunga por entre a barba", "beard", "jovial", "voice", voiced = true },
},
speech = {
    greet = {
        { "Bah, mas vejam só!", nil, "noble mysterious" }, { "Opa, tchê! Chega mais.", nil, "noble mysterious npc" },
        { "Pela minha barba, visita!", "beard", "npc mysterious" }, { "Uma saudação da montanha." }, { "Que a pedra seja firme sob os seus pés." },
        { "Bah, que dia bonito!", "day", "noble mysterious grim cold hot rain snow sand" }, { "Firme como rocha, pelo jeito.", nil, "npc" }, { "Lugarzinho que dá uma sede, não?", nil, "noble" },
        { "Boa pedra, bom fogo e boa companhia. Que mais se quer?", nil, "mysterious" },
        { "Saudade dos túneis. Das goteiras, não.", "outdoors" },
        { "Uma cerveja anã ou, na falta, uma cerveja.", "innkeeper" }, { "Esse ferro foi muito bem batido.", "smith" },
        { "Pelos antepassados, como é bom largar a mochila." },
    },
    present = {
        { "{me}, de Khaz Modan. E com orgulho." }, { "{me}, do povo das montanhas." }, { "{me}. Cabeça dura e palavra firme." }, { "{me}. Um nome talhado na pedra." },
        { "{me}. Meus antepassados cavaram meia Altaforja." }, { "Sou {me}, de Altaforja. O resto pede uma caneca.", nil, "mysterious" },
    },
    friend = {
        { "Bah, você por aqui, {guri|guria}!", nil, "noble mysterious" },
        { "Pela minha barba, até que enfim!", "beard", "mysterious" }, { "A montanha andava vazia sem você." }, { "Guardei um barril para este dia." }, { "Vem cá, e cuidado com as costelas!", nil, "noble mysterious mounted" },
        { "Amizade é que nem ferro bom. Aguenta." }, { "Pelo martelo do meu pai, que alegria!", nil, "mysterious" }, { "O fogo ainda está aceso, e há um lugar ao lado.", "inn" },
        { "{Companheiro|Companheira} de verdade é mais {raro|rara} que mithril." },
    },
    toast = {
        { "Manda pra dentro, {guri|guria}!", nil, "noble mysterious" },
        { "A Khaz Modan!", nil, "mysterious" }, { "Às barbas dos nossos pais!", nil, "mysterious" }, { "Que o barril não tenha fundo!", nil, "mysterious" }, { "Caneca vazia é ofensa aos antepassados." }, { "Ao fogo, ao ferro e à cerveja!", nil, "mysterious" },
        { "Que as barbas mergulhem fundo na espuma!", "beard", "noble mysterious" }, { "À pedra, que tudo nos deu." }, { "O primeiro gole é da montanha, o resto é nosso." },
        { "Barril cheio e coração contente!", nil, "mysterious" }, { "Ao martelo, à bigorna e à sede!", nil, "mysterious" },
    },
    battle = {
        { "Bah, vamos pra cima!", nil, "noble mysterious" },
        { "Por Khaz Modan!", nil, "mysterious" }, { "Pedra não recua. Eu também não." }, { "Pelo martelo do meu pai, avante!", nil, "mysterious" }, { "[Anão|Anã] não se curva: bate." },
        { "A primeira martelada é sempre a melhor." }, { "Vão quebrar os dentes nesta rocha." }, { "Cerrar fileiras. A montanha não desmorona." },
        { "Altaforja, comigo!", nil, "mysterious" }, { "Enquanto houver um anão de pé, a linha aguenta." },
    },
    victory = {
        { "Bah, é assim que se faz!", nil, "noble mysterious" },
        { "Khaz Modan continua de pé!", nil, "mysterious" }, { "Isso foi trabalho de anão, e dos bons." }, { "Pela forja, essa sacudiu os ossos!", nil, "noble mysterious" }, { "Isso vale um barril." },
        { "Minha cabeça é mais dura que a deles." }, { "Altaforja pode se orgulhar." }, { "A rocha segue aqui. Eles, não." }, { "Isso pede um barril aberto!", nil, "noble mysterious" },
        { "Meus antepassados devem ter ouvido essa." },
    },
    thanks = {
        { "Você é gente boa, {guri|guria}. [Obrigado|Obrigada].", nil, "noble mysterious npc" },
        { "Palavra de [anão|anã]: vou retribuir." }, { "[Anão|Anã] nunca esquece uma dívida. [Obrigado|Obrigada]." }, { "[Obrigado|Obrigada]. Essa fica gravada na pedra." }, { "Pela minha barba, [obrigado|obrigada]!", "beard", "mysterious" },
        { "Meus agradecimentos. Isso vale uma caneca cheia.", nil, "innkeeper" }, { "[Obrigado|Obrigada]. A montanha tem memória longa, e eu também." }, { "[Obrigado|Obrigada]. Um gesto desses vale mais que mithril." },
        { "Pelos antepassados, [obrigado|obrigada]." },
    },
    farewell = {
        { "Vai lá, {guri|guria}. E se cuida.", nil, "noble mysterious npc" },
        { "Que sua estrada seja firme como pedra.", nil, "npc" }, { "Sempre há fogo e caneca esperando em Altaforja." }, { "Ferro quente e cerveja gelada para você!", nil, "mysterious" }, { "A montanha me chama." },
        { "Barba ao vento e sempre em frente!", "beard", "noble mysterious" }, { "Que os antepassados vigiem seu caminho.", nil, "npc" }, { "Os túneis são longos, mas todos acabam numa taverna.", nil, "mysterious" },
        { "Até o próximo barril!", nil, "noble mysterious" }, { "Pés no chão, sempre." },
    },
} }

---------------------------------------------------------------- Trolls
V.Troll = { accent = "tu",
manners = {
    { "e diz arrastando as palavras", nil, nil, "voice", voiced = true }, { "e ri baixinho antes de dizer", nil, "noble", "voice", voiced = true, quiet = true },
    { "e diz num tom cantado", nil, "selfman", "voice", voiced = true },
},
speech = {
    greet = {
        { "Fala, mermão!", "rough man" }, { "Salve, mano!", "jovial man", "mysterious" }, { "Qual é a boa, mana?", "rough woman" }, { "Que os espíritos estejam com você.", nil, "rough" }, { "Tô te ouvindo.", "rough npc" },
        { "O que te traz até mim?", nil, "npc rough" }, { "Os loas estão vendo." }, { "Ora, um rosto amigo.", "known" }, { "Os espíritos avisaram que você vinha.", "mysterious" },
        { "Sente-se, o fogo está quente.", "inn", "npc" }, { "Você tem cara de quem andou muito.", "outdoors", "npc" },
    },
    present = {
        { "Eu sou {me}." }, { "{me}, dos Lançanegra." }, { "Me chamam de {me}." }, { "{me}. Os espíritos vão lembrar." }, { "O nome é {me}, mano.", "rough man" },
    },
    friend = {
        { "Vejam quem os loas mandaram de volta!", nil, "mysterious" }, { "Os espíritos são bons: você voltou!", nil, "mysterious" }, { "Quanto tempo, mano.", "man", "noble mysterious" }, { "Guardei um lugar para você junto ao fogo.", "inn" },
        { "Bom ver você respirando.", nil, "undead" }, { "Os ossos disseram que você voltava." },
    },
    toast = {
        { "Aos Lançanegra!", nil, "mysterious" }, { "Aos loas, e a nós!", nil, "mysterious" }, { "Bebe aí, mermão.", "rough man" }, { "Às ilhas que ficaram para trás." }, { "Que os espíritos nunca passem sede." },
        { "Aos que agora andam com os loas.", nil, "jovial" },
    },
    battle = {
        { "Que os loas vejam isso!", nil, "mysterious" }, { "Pelos Lançanegra!", nil, "mysterious" }, { "Vão provar uma mandinga das brabas.", "rough" }, { "Hora de aprontar.", "rough" }, { "Os espíritos hoje estão com fome." },
        { "Fica esperto, mano.", "rough man" },
    },
    victory = {
        { "Isso é que é mandinga forte!", nil, "mysterious" }, { "Os loas estão satisfeitos." }, { "É assim que se faz." }, { "Moleza, mano.", "rough man" }, { "Os espíritos lutaram conosco." },
        { "Ainda estamos de pé." },
    },
    thanks = {
        { "Valeu, mermão.", "rough man" }, { "Os loas viram isso. [Obrigado|Obrigada]." }, { "Disso eu não me esqueço. [Obrigado|Obrigada]." }, { "Você é gente boa. [Obrigado|Obrigada]." },
        { "[Agradecido|Agradecida]. Os espíritos vão retribuir." }, { "Você me fez um bem danado. [Obrigado|Obrigada].", nil, "noble" },
    },
    farewell = {
        { "Não vai se meter em encrenca, mano.", "rough man" }, { "Que os espíritos acompanhem você." }, { "Que os loas guardem as suas costas." }, { "Até a próxima." }, { "Ande com cuidado por aí.", nil, "npc" },
        { "Vá em paz, e longe da mandinga ruim." }, { "Fique longe de mau-olhado." },
    },
} }

---------------------------------------------------------------- Accents, what a people does to any speech
-- On the speech, a space put before it, markup still in place. The end of a word is a space or a mark: %a does not
-- match accented letters.
local END = "([ ,%.!%?;:])"
-- "tu" with the verb in the third person, as the client's dwarves and trolls say it; "você" as an object stays.
local TU = {
    { "([Cc])om você" .. END, "%1ontigo%2" },
    { "([Pp])ara você" .. END, "%1ra ti%2" }, { "([Pp])ra você" .. END, "%1ra ti%2" },
    { " ([Dd])e você" .. END, " %1e ti%2" }, { " ([Ee])m você" .. END, " %1m ti%2" }, { " ([Pp])or você" .. END, " %1or ti%2" }, { " ([Ss])em você" .. END, " %1em ti%2" },
    { " a você" .. END, " a ti%1" },
    { " Você" .. END, " Tu%1" }, { " que você" .. END, " que tu%1" }, { " se você" .. END, " se tu%1" }, { " E você" .. END, " E tu%1" },
    { " Cê" .. END, " Tu%1" }, { " cê" .. END, " tu%1" },
}
-- Peoples that never cut their words short: the rough tone, in their mouth.
local FORMAL = {
    { ", tá%?", ", certo?" }, { " pra gente", " para a gente" }, { " não tão ", " não estão " }, { " tiver com", " estiver com" }, { " tiver mais", " estiver mais" }, { " Mas valeu%.", " Mas [obrigado|obrigada]." }, { " Cê" .. END, " Você%1" }, { " cê" .. END, " você%1" }, { " Tá" .. END, " Está%1" }, { " tá" .. END, " está%1" },
    { " Tão ([^ {%[%-]+[aei]ndo)", " Estão %1" }, { " tão ([^ {%[%-]+[aei]ndo)", " estão %1" }, { " [Ee]stão lindo", " tão lindo" }, { "s tão te ", "s estão te " }, { "s tão só ", "s estão só " }, { "s tão de olho", "s estão de olho" }, { "s tão no jeito", "s estão no jeito" }, { "s tão bem guardados", "s estão bem guardados" }, { "s tão inquietas", "s estão inquietas" }, { " Tô" .. END, " Estou%1" }, { " tô" .. END, " estou%1" },
    { " tava" .. END, " estava%1" }, { " Pra" .. END, " Para%1" }, { " pra" .. END, " para%1" }, { " pro" .. END, " para o%1" },
    { " pros" .. END, " para os%1" }, { " pras" .. END, " para as%1" }, { " cês" .. END, " vocês%1" }, { " Valeu!", " [Obrigado|Obrigada]!" }, { " né%.", " não é." }, { " né%?", " não é?" }, { " Bora acabar", " Vamos acabar" }, { " Fui%.", " Até." },
    { " Valeu%.", " [Obrigado|Obrigada]." }, { " Valeu por", " [Obrigado|Obrigada] por" }, { " Valeu pela", " [Obrigado|Obrigada] pela" },
    { " Falou%.", " Adeus." },
}
local CALM = { { "%?!", "?" }, { "!", "." } }

---------------------------------------------------------------- Noble: greetings, introductions, townsfolk
P.noble.acts = {
    { "cumprimenta {target} com um aceno respeitoso", nil, nil, "head" },
    { "faz uma reverência a {target}", nil, "mounted", "body" },
    { "leva a mão ao peito ao cumprimentar {target}", nil, nil, "hand" },
    { "dirige a {target} um cumprimento cortês", nil, nil, "voice" },
    { "se curva diante de {target}", nil, "mounted", "body" },
    { "se detém a uma distância cortês de {target}", nil, "mounted companion", "body", weak = true },
    { "dirige a {target} um olhar benevolente", nil, "seasoned", "eyes face" },
    { "ergue a mão aberta para {target} em sinal de paz", "stranger", nil, "hand" },
    { "se volta para {target}", nil, nil, "body", weak = true },
    { "avança ao encontro de {target}", nil, "mounted counter", "body", weak = true },
    { "saúda {target} com deferência", nil, nil, "face hand" },
    { "abre passagem para {target}", nil, "mounted present npc inn companion", "body" },
    { "baixa a arma diante de {target}", "weapon", "present npc inn city", "hand" },
    { "aperta o antebraço de {target}", "known", "mounted", "hand contact" },
    { "pousa a mão no ombro de {target}", "companion", "mounted outofreach", "hand contact", w = 2 },
    { "se levanta da mesa à chegada de {target}", "inn", "npc mounted", "body mug", w = 2 },
    { "convida {target} a sentar com um gesto", "inn", "npc mounted", "hand mug", w = 2 },
    { "saúda {target} do alto da sela", "mounted", nil, "body hand", w = 3 },
    { "descalça a luva e oferece a mão a {target}", "present gloves", "mounted", "hand contact" },
    { "se apresenta diante de {target}", "present", "mounted", "body", weak = true },
    { "retribui com todo o aprumo a continência de {target}", "guard", nil, "hand", w = 3 },
    { "espera que {target} erga os olhos do trabalho", "counter", "mounted", "eyes", w = 2 },
}
P.noble.manners = {
    { "sem pressa", nil, nil, "face", after = "body" }, { "com ar solene", nil, "companion", "face" }, { "com certa reserva", "stranger", nil, "face" },
    { "sustentando o olhar", nil, "npc", "eyes" }, { "de postura ereta", nil, "mounted", "body" },
    { "com um sorriso sereno", "known", nil, "face" }, { "sem esconder o contentamento", "companion", nil, "face", w = 2 },
    { "aconchegando o manto contra o frio", "cold cloak", "selfundead", "hand cold", w = 2 }, { "enxugando discretamente a fronte", "hot", "selfundead", "hot hand", w = 2 },
    { "disfarçando o cansaço", "evening", nil, "face" }, { "e fala baixo para não acordar ninguém", "night inn", nil, "voice", w = 2, voiced = true, quiet = true },
    { "pousando a taça", "inn", nil, "hand mug", w = 2 }, { "limpando da manga uma mancha de fuligem", "smithing", nil, "hand craft", w = 2 },
    { "e diz em tom pausado", nil, nil, "voice", voiced = true }, { "e pergunta com cortesia", nil, nil, "voice", voiced = true, asks = true },
    { "afagando o pescoço da montaria", "mounted", nil, "hand", w = 2 },
    { "inclinando-se um pouco para ver melhor", "short", "selfshort npc mounted", "head body", w = 2 },
}
P.noble.speech = {
    { "{salutation}.", nil, "present" }, { "{salutation}. Espero não incomodar." }, { "Que seu caminho seja ameno.", "outdoors", "npc" },
    { "Posso lhe ser útil?", "stranger" }, { "Parece que você procura o caminho.", "stranger outdoors" }, { "É bom encontrar um rosto honesto.", "stranger" },
    { "Nossos caminhos se cruzam outra vez.", "known" }, { "Aí está você. Como tem passado?", "known" }, { "Eu guardava uma boa lembrança sua.", "known" },
    { "Sua ausência foi sentida.", "companion", nil, nil, w = 2 }, { "Alegra-me encontrar você com vida.", "companion", "undead", nil, w = 2 },
    { "O dia promete ser longo.", "morning" }, { "A hora vai avançada. Procure descansar.", "night", "npc" }, { "A noite caiu depressa.", "evening" },
    { "Cuidado com o frio, ele não perdoa ninguém.", "cold", "npc", "cold", w = 2 }, { "Poupe sua água sob este sol.", "hot day", "npc", "hot", w = 2 },
    { "Esta terra é amaldiçoada. Mantenha a guarda.", "grim", nil, nil, w = 3 }, { "Quer dividir a mesa comigo?", "inn", "npc", "mug", w = 2 },
    { "Esta cidade nunca dorme.", "city night" }, { "Sua armadura pede o toque do martelo. Venha me procurar.", "smithing armored", "npc", "craft", w = 2 },
    { "Sempre admirei o trabalho dos anões.", "dwarf", "selfdwarf npc", nil, w = 2 }, { "Que os antepassados velem por você.", "dwarf selfdwarf", nil, nil, w = 3 },
    { "Seu povo construiu maravilhas.", "gnome", "selfgnome npc", nil, w = 2 }, { "Que a lua ilumine seus passos.", "elf", nil, nil, w = 2 },
    { "Os humanos têm a coragem de quem vive poucos anos.", "human", "selfhuman npc" }, { "A honra dos orcs dispensa provas.", "orc", "selforc npc", nil, w = 2 },
    { "Que os seus loas lhe sejam propícios.", "troll", "selftroll", nil, w = 2 }, { "Sua calma é uma lição para todos.", "tauren", "selftauren npc", nil, w = 2 },
    { "A morte não lhe roubou as boas maneiras.", "undead", "selfundead npc", nil, w = 2 }, { "Seus olhos já viram o mundo de mais alto que os nossos.", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "Seu braço será precioso, se houver perigo.", "warrior", nil, nil, w = 2 },
    { "Que a Luz guarde você, irmão.", "paladin man selfpaladin", nil, nil, w = 3 }, { "Que a Luz guarde você, irmã.", "paladin woman selfpaladin", nil, nil, w = 3 },
    { "Suas preces valem muitas lâminas.", "priest", nil, nil, w = 3 }, { "Use seu saber com prudência.", "mage", nil, nil, w = 2 },
    { "Não julgo sua arte, mas a observo.", "warlock", nil, nil, w = 3 }, { "Seu companheiro é um belo animal.", "hunter", nil, nil, w = 2 },
    { "A discrição é uma virtude, dizem.", "rogue", nil, nil, w = 2 }, { "Os ermos encontraram em você alguém que os guarde.", "druid", nil, nil, w = 2 },
    { "Todos começam de algum lugar. Persista.", "younger", "npc", nil, w = 2 }, { "Sua fama chega antes de você.", "seasoned stranger", nil, nil, w = 2 },
    { "Servimos ao mesmo estandarte.", "guild", nil, nil, w = 2 },
    { "Sua casa é acolhedora.", "innkeeper", nil, nil, w = 4 }, { "Haveria um quarto para esta noite?", "innkeeper", "morning", nil, w = 3 },
    { "Este é um trabalho notável.", "smith", nil, nil, w = 3 }, { "Falam muito bem das suas mercadorias.", "merchant", nil, nil, w = 4 },
    { "Agradeço por velar por nós.", "guard", nil, nil, w = 4 }, { "Seus animais são muito bem cuidados.", "stables", nil, nil, w = 4 },
    { "Vim aprender, se me aceitar.", "trainer", nil, nil, w = 4 }, { "Admiro sua paciência. Não tenho metade dela.", "fisher", nil, nil, w = 3 },
    { "Minhas economias estão em boas mãos.", "banker", nil, nil, w = 4 }, { "A acolhida aqui é sempre calorosa.", "npc liked", nil, nil, w = 2 },
    { "Que feliz encontro.", nil, "npc" }, { "Posso acompanhar seus passos por um instante?", "outdoors", "npc mounted" }, { "Meus humildes cumprimentos." }, { "Sua companhia me honra.", nil, "npc" },
    { "Espero que o dia esteja sendo gentil com você.", "day" }, { "Ouvi boas coisas desta casa. Agora vejo o motivo.", "inn", "known" },
    { "Conversemos um pouco, se quiser." }, { "A sorte às vezes é generosa.", nil, "npc" },
    { "Como está a estrada por estas bandas?", "outdoors" }, { "Eu ficaria [grato|grata] por um conselho seu.", "npc" }, { "Perdoe a intromissão.", "npc" }, { "Conceda-me um instante, por favor.", "npc" },
    { "Aconselharam-me a procurar você.", "npc", "liked" }, { "Não vou tomar muito do seu tempo.", "npc" },
    { "Sou {me}. Com quem tenho a honra de falar?", "present" }, { "Permita que eu me apresente: {me}.", "present" }, { "{me}, às suas ordens.", "present" },
    { "Chamo-me {me}. De mim você nada tem a temer.", "present", "seasoned" }, { "Meu nome é {me}. Se precisar de auxílio, basta pedir.", "present" },
    { "{me}. Meu martelo está à sua disposição.", "present smithing", nil, "craft", w = 2 }, { "Sou {me}. Quer me dar o prazer de sentar?", "present inn", nil, "mug", w = 2 },
    { "{me}, a serviço da Luz.", "present selfpaladin", nil, nil, w = 2 },
    { "Sou {me}. É um prazer conhecer você.", "present" }, { "{me} é o meu nome, e sou [todo|toda] ouvidos.", "present" },
    { "{me}. Muito me honra este encontro.", "present" }, { "Sou {me}. Espero que sejamos amigos.", "present" }, { "Chamam-me {me}. Posso saber seu nome?", "present" },
}

---------------------------------------------------------------- Noble: the other gestures
P.noble.gestures = {
friend = {
acts = {
    { "recebe {target} calorosamente", nil, nil, "face" }, { "pousa a mão no ombro de {target}", nil, "mounted outofreach", "hand contact", weak = true },
    { "vai ao encontro de {target} com as mãos estendidas", nil, "mounted", "body hand" }, { "toma a mão de {target} e a retém por um longo momento", nil, "mounted", "hand contact" },
    { "se curva diante de {target} com franca alegria", nil, "mounted", "body face" }, { "se levanta para receber {target}", "inn", "mounted", "body", w = 2 },
    { "abraça {target}", nil, "mounted outofreach", "hand contact" }, { "saúda {target} como se saúda alguém da família", nil, nil, "face" },
    { "desmonta para acolher {target}", "mounted", nil, "body", w = 2 },
},
manners = {
    { "sem disfarçar a alegria", nil, nil, "face" }, { "com discreta emoção", nil, nil, "face" }, { "baixando a cabeça", nil, nil, "head body" },
    { "deixando a etiqueta de lado", nil, nil, "face", after = "contact" },
},
speech = {
    { "Que alegria ver você." }, { "Os dias foram longos sem você." }, { "Eis um rosto que eu esperava rever." }, { "Senti sua falta, confesso." },
    { "Espero que a estrada tenha sido clemente com você." }, { "Ainda lhe devo uma longa conversa." }, { "Como vão as pessoas que você estima?" }, { "Você esteve em meus pensamentos mais de uma vez." },
    { "Nada poderia me agradar mais." }, { "Sente-se, eu lhe peço.", "inn", "mounted", nil, w = 2 }, { "Suas preces devem ter velado por mim.", "priest", nil, nil, w = 2 },
    { "A Luz nos reúne mais uma vez.", "paladin selfpaladin", nil, nil, w = 3 }, { "Vejo que seu fiel companheiro vai bem.", "hunter", nil, nil, w = 2 },
    { "Você ganhou porte desde o último encontro.", "younger", nil, nil, w = 2 }, { "Saio mais [rico|rica] por rever você." }, { "Venha, conte-me tudo o que se passou." },
    { "Meu coração fica mais leve.", nil, "selfundead" }, { "Você é tão bem-{vindo|vinda} quanto a primavera." }, { "Que não fiquemos tanto tempo longe outra vez." }, { "Velhos amigos são um tesouro raro." },
    { "Eu não ousava esperar por isso hoje." }, { "Você parece bem. É bom ver isso." },
} },
toast = {
acts = {
    { "ergue a taça em honra de {target}", nil, nil, "hand mug" }, { "inclina o copo na direção de {target}", nil, nil, "hand mug" },
    { "serve {target} antes de levantar a própria taça", "inn", "mounted", "hand mug", w = 2 }, { "toca a taça na de {target}", nil, "mounted", "hand mug" },
    { "levanta alto a taça para {target}", nil, nil, "hand mug" }, { "bebe à saúde de {target}", nil, nil, "hand mug voice", mute = true },
    { "fica de pé e brinda a {target}", nil, "mounted", "hand mug body" },
},
manners = {
    { "com um sorriso gracioso", nil, nil, "face" }, { "com grande solenidade", nil, nil, "face" }, { "olhando-{o|a} nos olhos", nil, nil, "eyes" }, { "sem derramar uma gota", nil, nil, "body" },
},
speech = {
    { "À sua saúde.", nil, "undead" }, { "Aos que perdemos." }, { "Que sua casa prospere." }, { "Aos amigos ausentes, e aos presentes." }, { "À honra, e a quem a preserva." },
    { "Às estradas que nos trouxeram até aqui." }, { "Que a paz encontre você." }, { "Aos seus, onde quer que estejam." }, { "A dias melhores." }, { "Vida longa e céu limpo para você." },
    { "À coragem, que nunca é desperdiçada." }, { "Que este brinde seja a menor das suas alegrias." }, { "À Luz que nos guia.", "paladin selfpaladin", nil, nil, w = 3 },
    { "A Eluna, que vela pela noite.", "elf selfelf", nil, nil, w = 2 }, { "Aos seus antepassados e aos salões deles.", "dwarf", nil, nil, w = 2 },
    { "Que isto nos aqueça.", "cold", "selfundead", "cold", w = 2 }, { "À sombra fresca e à água boa.", "hot", nil, "hot", w = 2 }, { "Às cores que partilhamos.", "guild", nil, nil, w = 2 },
    { "À noite, e a um despertar tranquilo.", "night" }, { "Ao nosso anfitrião e a esta boa casa.", "inn" }, { "Que ainda bebamos juntos muitas vezes." }, { "À amizade, velha ou nova." },
} },
battle = {
acts = {
    { "saca a arma e saúda {target}", "weapon", "mounted", "hand" }, { "toma posição ao lado de {target}", nil, nil, "body", weak = true },
    { "pousa a mão no braço de {target}", nil, "mounted outofreach", "hand contact", weak = true }, { "troca um aceno solene com {target}", nil, nil, "head" },
    { "ergue a arma para {target} em juramento", "weapon", nil, "hand" }, { "se adianta para proteger {target}", nil, "mounted seasoned", "body" },
    { "fita {target} com firmeza", nil, nil, "eyes", weak = true }, { "traça sobre {target} um sinal de proteção", nil, "mounted", "hand face" },
},
manners = {
    { "de olhar firme", nil, nil, "eyes" }, { "sem estremecer", nil, nil, "face" }, { "ajustando a armadura", "metal", nil, "hand body" },
    { "respirando fundo", nil, "selfundead", "voice body" }, { "com o semblante grave", nil, nil, "face" },
},
speech = {
    { "Aguente firme. Estou com você." }, { "Venha o que vier, enfrentaremos juntos." }, { "Coragem. Não nos faltam motivos." }, { "Fique perto de mim.", nil, "seasoned" },
    { "Lute bem, e volte." }, { "Confio minhas costas a você." }, { "Que nos encontrem prontos." }, { "Que a honra guie seu braço." }, { "Resista, e não vacile." },
    { "Que a fortuna nos favoreça." }, { "Juntos, havemos de vencer." }, { "Que a Luz proteja você.", "paladin selfpaladin", nil, nil, w = 3 }, { "Que Eluna vele por nós.", "selfelf", nil, nil, w = 2 },
    { "Empreste-nos sua cura, se fraquejarmos.", "healer", nil, nil, w = 2 }, { "Seus feitiços e o meu aço, então.", "mage", nil, nil, w = 2 }, { "Vá à frente, e eu seguirei.", "seasoned", nil, nil, w = 2 },
    { "Fique atrás de mim e observe bem.", "younger", nil, nil, w = 2 }, { "Que o seu companheiro guarde nosso flanco.", "hunter", nil, nil, w = 2 }, { "Ataque das sombras. Eu prendo os olhares.", "rogue", nil, nil, w = 2 },
    { "Não deixemos que nos separem." }, { "O que defendemos vale o preço." }, { "Aja depressa, e tenha cuidado." }, { "O primeiro golpe é meu, se você permitir." },
    { "Hoje não cederemos." },
} },
victory = {
acts = {
    { "saúda {target} com a arma", "weapon", nil, "hand" }, { "inclina a cabeça para {target}", nil, nil, "head" },
    { "aperta o antebraço de {target}", nil, "mounted", "hand contact" }, { "guarda a arma e se volta para {target}", "weapon", nil, "hand", weak = true },
    { "recobra o fôlego junto de {target}", nil, "selfundead", "body", weak = true }, { "se curva em homenagem a {target}", nil, "mounted", "body" },
    { "procura em {target} algum sinal de ferimento", nil, nil, "eyes face", weak = true }, { "leva a mão ao peito diante de {target}", nil, nil, "hand", weak = true },
},
manners = {
    { "com um sorriso cansado", nil, nil, "face" }, { "com visível alívio", nil, nil, "face" }, { "enxugando a fronte", nil, "selfundead", "hand" }, { "com ar solene", nil, nil, "face" },
},
speech = {
    { "Bela luta." }, { "Foi uma honra lutar ao seu lado." }, { "Você está bem?" }, { "Podemos nos orgulhar desta luta." }, { "Agradeço pela sua coragem." },
    { "Você não vacilou." }, { "Recupere o fôlego. Você merece.", nil, "undead" }, { "Acabou, por ora." }, { "Lembremos os que caíram." }, { "Um combate duro, vencido com honra." },
    { "Melhor companhia eu não poderia desejar." }, { "Sua perícia é digna de louvor." }, { "A Luz esteve conosco.", "paladin selfpaladin", nil, nil, w = 3 },
    { "Eluna sorriu para nós.", "selfelf", nil, nil, w = 2 }, { "Sua cura nos manteve de pé.", "healer", nil, nil, w = 2 }, { "Sua arma não teve descanso.", "warrior", nil, nil, w = 2 },
    { "Você se portou com nobreza.", "younger", nil, nil, w = 2 }, { "Aprendi muito observando você.", "seasoned", nil, nil, w = 2 }, { "Seu companheiro lutou com bravura.", "hunter", nil, nil, w = 2 },
    { "Suas artes nos serviram bem.", "mage", nil, nil, w = 2 }, { "Nada de vanglória. Sejamos apenas gratos." }, { "Este feito será lembrado." },
    { "Descanse agora. Eu fico de vigia." },
} },
thanks = {
acts = {
    { "agradece a {target} inclinando a cabeça", nil, nil, "head" }, { "pousa a mão no coração diante de {target}", nil, nil, "hand", weak = true },
    { "toma gravemente a mão de {target}", nil, "mounted", "hand contact face", weak = true }, { "se curva profundamente diante de {target}", nil, "mounted", "body", weak = true },
    { "faz a {target} uma reverência de gratidão", nil, "mounted", "body" }, { "agradece a {target} do fundo do coração", nil, "selfundead", "face" },
    { "agradece a {target} com toda a cortesia", nil, nil, "face" },
},
manners = {
    { "sem desviar o olhar", nil, nil, "eyes" }, { "com toda a sinceridade", nil, nil, "face" }, { "e diz, pesando cada palavra", nil, nil, "voice face", voiced = true }, { "sorrindo", nil, nil, "face" },
},
speech = {
    { "Tenho uma dívida com você." }, { "Não esquecerei." }, { "Você tem toda a minha gratidão." }, { "É mais do que eu esperava. [Obrigado|Obrigada]." }, { "Sua bondade honra você." }, { "Mil vezes [obrigado|obrigada]." },
    { "Se um dia eu puder retribuir, basta dizer. [Obrigado|Obrigada]." }, { "[Obrigado|Obrigada]. Poucos fariam tanto.", nil, "npc" }, { "Você tem minha palavra e minha amizade. [Obrigado|Obrigada].", nil, "npc" }, { "Agradeço de coração.", nil, "selfundead" },
    { "[Obrigado|Obrigada]. Isso não ficará sem resposta." }, { "Sua generosidade foi grande. [Obrigado|Obrigada]." }, { "Aceite meus sinceros agradecimentos." }, { "Que a Luz abençoe você por isso.", "paladin selfpaladin", nil, nil, w = 3 },
    { "Que Eluna abençoe você por isso.", "selfelf", nil, nil, w = 2 }, { "[Obrigado|Obrigada]. Sua hospitalidade é uma bênção.", "innkeeper", nil, nil, w = 4 }, { "[Obrigado|Obrigada]. Seu ofício é impecável.", "smith", nil, nil, w = 4 },
    { "[Obrigado|Obrigada] pela lisura no negócio.", "merchant", nil, nil, w = 4 }, { "[Obrigado|Obrigada] pela vigilância.", "guard", nil, nil, w = 4 }, { "[Obrigado|Obrigada] pelo cuidado que dá a eles.", "stables", nil, nil, w = 4 },
    { "[Obrigado|Obrigada] pelo ensinamento.", "trainer", nil, nil, w = 4 }, { "Agradeço pela boa guarda dos meus bens.", "banker", nil, nil, w = 4 }, { "[Obrigado|Obrigada]. Que suas redes voltem cheias.", "fisher", nil, nil, w = 4 },
    { "[Obrigado|Obrigada]. Que amizade a sua.", "companion" }, { "Minha gratidão vai com você." },
} },
farewell = {
acts = {
    { "se despede cortesmente de {target}", nil, nil, "face" }, { "faz uma reverência a {target} e se retira", nil, "mounted", "body gone", mute = true },
    { "saúda {target} uma última vez", nil, nil, "hand" }, { "leva a mão ao coração ao se despedir de {target}", nil, nil, "hand" },
    { "inclina a cabeça em despedida a {target}", nil, nil, "head" }, { "aperta o antebraço de {target} em despedida", nil, "mounted npc", "hand contact" },
    { "se levanta e diz adeus a {target}", "inn", "mounted", "body", w = 2, mute = true }, { "toma as rédeas e saúda {target}", "mounted", nil, "body hand", w = 3 },
},
manners = {
    { "com certo pesar", nil, nil, "face" }, { "ajeitando o manto", "cloak", nil, "hand body" }, { "sem pressa", nil, nil, "body face" }, { "com um último sorriso", nil, nil, "face" },
},
speech = {
    { "Adeus." }, { "Que a estrada lhe seja gentil.", nil, "npc" }, { "Aqui nossos caminhos se separam." }, { "Até que nos vejamos outra vez." }, { "Cuide-se." },
    { "Que seus passos sejam seguros.", nil, "npc" }, { "Espero ver você em breve. Adeus." }, { "Preciso me despedir." }, { "Vá em paz." }, { "Que a fortuna caminhe com você." },
    { "Descanse bem. Boa noite.", "night" }, { "Tenha uma bela noite. Adeus.", "evening" }, { "Agasalhe-se pelo caminho. Adeus.", "cold", "npc", "cold", w = 2 }, { "Ande com cautela nestas terras. Adeus.", "grim", "npc", nil, w = 3 },
    { "Que a Luz acompanhe você.", "paladin selfpaladin", nil, nil, w = 3 }, { "Que Eluna esteja com você.", "selfelf", nil, nil, w = 2 }, { "Que a Mãe Terra vele por você.", "tauren", nil, nil, w = 2 },
    { "Que sua forja nunca esfrie. Adeus.", "smith", nil, nil, w = 4 }, { "Que sua casa siga cheia e alegre. Adeus.", "innkeeper", nil, nil, w = 4 }, { "Que sua vigília seja tranquila.", "guard", nil, nil, w = 4 },
    { "Que seu comércio prospere. Adeus.", "merchant", nil, nil, w = 4 }, { "Farei bom uso das suas lições. Adeus.", "trainer", nil, nil, w = 4 },
    { "Até que nossos estandartes se reencontrem.", "guild", nil, nil, w = 2 }, { "Foi um prazer. Adeus." }, { "Não demore a voltar. Adeus.", nil, "npc" },
} },
}

---------------------------------------------------------------- Mysterious: greetings, introductions, townsfolk
P.mysterious.acts = {
    { "faz um sinal discreto a {target}", nil, nil, "hand" }, { "cumprimenta {target} apenas com o olhar", nil, nil, "eyes face", mute = true },
    { "mal inclina a cabeça para {target}", nil, nil, "head" }, { "observa {target} por um longo momento", nil, "npc", "eyes", weak = true },
    { "fica imóvel a poucos passos de {target}", nil, "mounted", "body", weak = true }, { "surge sem ruído ao lado de {target}", nil, "mounted inn npc", "body", weak = true },
    { "esboça uma saudação para {target}", nil, nil, "hand" }, { "toca a borda do capuz ao passar por {target}", "hood", nil, "hand" },
    { "volta lentamente os olhos para {target}", nil, nil, "eyes" }, { "murmura um cumprimento a {target}", nil, nil, "voice", mute = true },
    { "contorna {target} sem desviar os olhos", "stranger", "mounted inn", "body eyes" }, { "acena de longe para {target}", nil, "npc present", "body hand" },
    { "se inclina na direção de {target}", nil, "mounted", "body contact", weak = true },
    { "desliza para junto de {target}", "known", "mounted", "body", weak = true }, { "aperta brevemente a mão de {target}", "companion", "mounted", "hand contact", w = 2 },
    { "indica a {target} uma cadeira vazia", "inn", "npc mounted", "hand mug", w = 2 }, { "empurra um copo na direção de {target}", "inn", "npc mounted", "hand mug", w = 2 },
    { "atravessa a montaria no caminho de {target}", "mounted", "npc", "body", weak = true, w = 2 }, { "deixa que {target} fale primeiro", "counter", nil, "voice", mute = true, w = 2 },
    { "faz a {target} um sinal quase imperceptível", "guard", nil, "hand", w = 2 }, { "baixa o capuz diante de {target}", "present hood", nil, "hand face" },
    { "por fim dirige a palavra a {target}", "present", nil, "voice", weak = true },
}
P.mysterious.manners = {
    { "sem dizer palavra", nil, nil, "voice", mute = true }, { "sem deixar transparecer nada", nil, nil, "face" }, { "com um sorriso indecifrável", nil, nil, "face" },
    { "sem sair das sombras", nil, "day mounted", "body" }, { "com uma olhada por cima do ombro", nil, nil, "eyes" },
    { "e sussurra", nil, nil, "voice", voiced = true, quiet = true }, { "e murmura", nil, nil, "voice", voiced = true, quiet = true }, { "e diz bem baixo", nil, nil, "voice", voiced = true, quiet = true },
    { "contando as saídas", "inn", nil, "eyes", w = 2 }, { "girando uma moeda entre os dedos", nil, nil, "hand" },
    { "como se não sentisse o frio", "cold", nil, "cold face", w = 2 }, { "sem uma gota de suor apesar do calor", "hot", nil, "hot face", w = 2 },
    { "se perdendo de novo na multidão", "city", "mounted counter present", "body", mute = true }, { "erguendo os olhos para as estrelas", "night outdoors", "rain snow", "eyes", w = 2 },
    { "amassando um raminho de erva entre os dedos", "herbs", nil, "hand craft", w = 2 },
    { "como quem partilha um segredo", "companion", nil, "face", w = 2 },
}
P.mysterious.speech = {
    { "{salutation}. Fale baixo." }, { "Eu estava à sua espera.", nil, "present npc" }, { "Você não está aqui por acaso.", "stranger" }, { "Estamos sendo observados. Disfarce.", nil, "counter" },
    { "Já ouvi falar de você.", "stranger" }, { "Seus passos fazem mais barulho do que você imagina.", "stranger outdoors" }, { "Você outra vez. O destino insiste.", "known" },
    { "Eu sabia que nos veríamos de novo.", "known" }, { "Você mudou desde a última vez.", "known" },
    { "Com você eu baixo a guarda. Um pouco.", "companion", nil, nil, w = 2 }, { "Não esqueci o nosso segredo.", "companion", nil, nil, w = 2 },
    { "A aurora esconde mal o que a noite fez.", "morning" }, { "A noite tem ouvidos.", "night", nil, nil, w = 2 }, { "As sombras se alongam.", "evening", "inn city" },
    { "O frio engole qualquer rastro. Que conveniente.", "cold", nil, "cold", w = 2 }, { "Esta terra guarda bem os seus mortos.", "hot", nil, "hot", w = 2 }, { "Os mortos estão falando aqui. Escute.", "grim", nil, nil, w = 3 },
    { "Não olhe para trás.", "outdoors", "present npc" }, { "Aprende-se tanto numa estalagem.", "inn", nil, nil, w = 2 }, { "A multidão é o melhor dos esconderijos.", "city", "counter" },
    { "A pedra se lembra. Você sabe disso melhor que eu.", "dwarf", "selfdwarf", nil, w = 2 }, { "Nossos pais selaram portas que não devem ser abertas.", "dwarf selfdwarf", nil, nil, w = 2 },
    { "Um dia suas engrenagens vão delatar você.", "gnome", nil, nil, w = 2 }, { "Você viu florestas crescerem. Eu vi segredos.", "elf", "selfelf", nil, w = 2 },
    { "O tempo apaga muita coisa. Eu guardo.", "human", "selfhuman npc", nil, w = 2 }, { "Sua força fala antes de você.", "orc", "npc", nil, w = 2 },
    { "Seus loas sussurram alto hoje.", "troll", "selftroll npc", nil, w = 2 }, { "Seu passo é calmo, e nada lhe escapa.", "tauren", "selftauren npc", nil, w = 2 },
    { "Você viu o outro lado. Precisamos conversar.", "undead", "selfundead npc", nil, w = 2 }, { "O vento me trouxe notícias suas.", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "Você não é de fugir. Dá para ver.", "warrior", nil, nil, w = 2 }, { "Sua fé tem resposta para tudo?", "priest", nil, nil, w = 3 },
    { "O arcano deixa marcas em quem o toca.", "mage", nil, nil, w = 3 }, { "Sua sombra tem uma sombra própria.", "warlock", nil, nil, w = 3 },
    { "Somos do mesmo ofício, creio eu.", "rogue stranger", nil, nil, w = 2 }, { "Sua fera me notou.", "hunter", nil, nil, w = 3 },
    { "Vi um grande gato rondando ontem à noite. Era você?", "druid", "mounted", nil, w = 3 }, { "A Luz vê muito. Não tudo.", "paladin", "selfpaladin", nil, w = 2 },
    { "Cure, mas lembre-se do que viu.", "healer known", nil, nil, w = 2 }, { "Um olhar desses, tão cedo na estrada.", "younger", nil, nil, w = 2 },
    { "Você sabe coisas que não diz.", "seasoned", nil, nil, w = 2 }, { "Entre os nossos, podemos falar. Um pouco.", "guild", nil, nil, w = 2 },
    { "Você ouve de tudo. O que ouviu?", "innkeeper", nil, nil, w = 4 }, { "Uma boa lâmina não conta histórias. As suas são boas?", "smith", nil, nil, w = 4 },
    { "Tem alguma coisa que você não deixa à mostra?", "merchant", nil, nil, w = 4 }, { "Quem passou por aqui esta noite?", "guard night", nil, nil, w = 4 },
    { "Fique de olhos abertos. Tenho meus motivos.", "guard", nil, nil, w = 3 }, { "Seus animais estão inquietos. Por que será?", "stables", nil, nil, w = 4 },
    { "Ensine-me o que não está nos livros.", "trainer", nil, nil, w = 4 }, { "A água esconde muitas coisas.", "fisher", nil, nil, w = 4 },
    { "Ninguém andou perguntando pelos meus cofres, espero.", "banker", nil, nil, w = 4 },
    { "Você sabe por que estou aqui. Ou vai saber.", "npc" }, { "Não me pergunte nada, e pouco perguntarei.", "npc" }, { "Fale baixo. Estas paredes têm amigos.", "npc city" },
    { "Disseram que posso confiar em você.", "npc", "liked" }, { "Um rosto conhecido. Isso vale alguma coisa.", "npc liked", nil, nil, w = 2 },
    { "Há algo que você não me contou.", "known" }, { "Não pergunte por onde andei.", "companion", nil, nil, w = 2 },
    { "Interessante.", "stranger" }, { "Precisamos conversar, você e eu.", nil, "npc" }, { "Certos encontros estão escritos.", nil, "npc" }, { "Você me notou. Isso é raro.", "stranger", "mounted" },
    { "Nada se perde. Só se esconde." }, { "Você tem cara de quem traz uma pergunta." }, { "Caminhe um pouco comigo.", "outdoors", "mounted npc" }, { "Sente-se. De costas para a parede.", "inn", "npc", "mug", w = 2 },
    { "O que você veio procurar, de verdade?", nil, "npc" }, { "A estrada me disse que alguém vinha.", "outdoors", "npc" }, { "Uma hora tranquila. Aproveite." }, { "Vai tudo bem? Tem certeza?" },
    -- Introductions
    { "{me}. Esqueça, se conseguir.", "present" }, { "Pode me chamar de {me}. Por hoje basta.", "present" }, { "{me}. Você não ouviu isso de mim.", "present" },
    { "Sou {me}. O resto virá com o tempo.", "present" }, { "Uns me chamam de {me}. Outros, de coisa pior.", "present" }, { "{me}. E você não me é de todo {estranho|estranha}.", "present" },
    { "Meu nome é {me}. Eis um segredo entregue.", "present" }, { "{me}. Lembre-se de quem falou primeiro.", "present" }, { "{me}, alguém de passagem que sabe ouvir.", "present" },
    { "{me}. Em certos lugares, o nome abre portas.", "present", "younger" }, { "Sou {me}. Sente-se e fale baixo.", "present inn", nil, "mug", w = 2 },
    { "{me}. Trabalho o metal, e não digo para quê.", "present smithing", nil, "craft", w = 2 },
}

---------------------------------------------------------------- Mysterious: the other gestures
P.mysterious.gestures = {
friend = {
acts = {
    { "concede a {target} um raro sorriso", nil, nil, "face" }, { "pousa dois dedos no pulso de {target}", nil, "mounted", "hand contact", weak = true },
    { "se aproxima de {target} sem fazer ruído", nil, "mounted", "body", weak = true }, { "lança a {target} um olhar cúmplice", nil, nil, "eyes" },
    { "segura por um instante o ombro de {target}", nil, "mounted outofreach", "hand contact" }, { "abre lugar para {target} ao seu lado", nil, "mounted", "body hand" },
    { "inclina a cabeça para {target} como para {um velho|uma velha} cúmplice", nil, nil, "head" }, { "refreia a montaria para seguir ao lado de {target}", "mounted", nil, "body", weak = true, w = 2 },
},
manners = {
    { "com algo próximo de ternura", nil, nil, "face" }, { "sem parecer [surpreso|surpresa]", nil, nil, "face eyes" }, { "baixando o capuz", "hood", nil, "hand" }, { "olhando em volta", nil, nil, "eyes" },
},
speech = {
    { "Eu sabia que você voltaria." }, { "Aí está você. Acabou a espera." }, { "Muita coisa mudou desde a última conversa." }, { "Sentiram sua falta. Não repita isso." },
    { "Guardei uma coisa para você ouvir." }, { "Seu silêncio começava a me inquietar." }, { "A estrada devolve o que toma emprestado." }, { "Ainda entre os vivos. Ótimo.", nil, "undead" },
    { "Certos rostos não se esquecem." }, { "Sente-se perto. Tenho novidades.", "inn", "mounted", nil, w = 2 }, { "Temos assuntos pendentes, você e eu." },
    { "Perguntei por você às sombras. Foram vagas." }, { "Menos olhos sobre nós do que da última vez. Bom." }, { "Você tem ar de quem traz histórias." }, { "Nunca duvidei. Quase nunca." },
    { "Sua fera me reconheceu antes de você.", "hunter", nil, nil, w = 2 }, { "Suas cartas seguem escondidas, espero.", "rogue", nil, nil, w = 2 }, { "Seus demônios ainda não vieram cobrar.", "warlock", nil, nil, w = 2 },
    { "O clã fala de você, aos sussurros.", "dwarf selfdwarf", nil, nil, w = 2 }, { "{Um amigo|Uma amiga} vale mais que cem informantes." },
} },
toast = {
acts = {
    { "ergue o copo para {target} sem desviar os olhos", nil, nil, "hand mug eyes" }, { "encosta a borda da taça na de {target}", nil, "mounted", "hand mug" },
    { "gira a taça uma vez antes de levantá-la para {target}", nil, nil, "hand mug" }, { "faz uma taça cheia deslizar até {target}", "inn", "mounted", "hand mug", w = 2 },
    { "inclina o cantil na direção de {target}", nil, "inn", "hand mug" }, { "bebe em silêncio à saúde de {target}", nil, nil, "hand mug voice", mute = true },
    { "ergue de leve o copo na direção de {target}", nil, nil, "hand mug" },
},
manners = {
    { "com um meio sorriso", nil, nil, "face" }, { "sem {o|a} perder de vista", nil, nil, "eyes" }, { "com uma olhada para a porta", "inn", nil, "eyes" }, { "sem pressa", nil, nil, "body face" },
},
speech = {
    { "Aos ausentes." }, { "Ao que não se diz." }, { "Aos segredos que levamos conosco." }, { "A quem está ouvindo." }, { "Que seus inimigos durmam mal." },
    { "Ao próximo encontro, onde quer que ele nos ache." }, { "À paciência." }, { "Beba. Não está envenenado. Desta vez." }, { "Às dívidas, pagas ou não." }, { "Às estradas que nenhum mapa mostra." },
    { "À noite, que guarda as confidências.", "night", nil, nil, w = 2 }, { "Às sombras, velhas amigas minhas." }, { "Não diga nada. Apenas beba." }, { "Aos nomes que não pronunciamos." },
    { "À sorte, que nos deve uma." }, { "Contra o frio, e outras coisas.", "cold", nil, "cold", w = 2 }, { "A uma gota de frescor nesta fornalha.", "hot", nil, "hot", w = 2 },
    { "À pedra, e ao que dorme debaixo dela.", "dwarf", nil, nil, w = 2 }, { "Ao lobo na soleira. Que passe.", "grim" }, { "Ao que fingimos não saber." },
} },
battle = {
acts = {
    { "dirige a {target} um único aceno", nil, nil, "head" }, { "saca a lâmina sem ruído ao lado de {target}", "sword", "mounted", "hand" },
    { "ergue a mão pedindo silêncio a {target}", nil, nil, "hand" }, { "troca um longo olhar com {target}", nil, nil, "eyes" },
    { "se posiciona atrás de {target}", nil, "mounted", "body", weak = true }, { "aponta o perigo a {target}", nil, nil, "hand" },
    { "traça um sinal no ar na direção de {target}", nil, nil, "hand" }, { "partilha com {target} um sorriso discreto", nil, nil, "face" },
},
manners = {
    { "puxando o capuz sobre os olhos", "hood", nil, "hand" }, { "sem sombra de medo", nil, nil, "face" }, { "de olhos nas sombras", nil, nil, "eyes" }, { "agachando-se de leve", nil, "mounted", "body" },
},
speech = {
    { "Ainda não nos viram." }, { "Ataque quando eu me mover." }, { "Em silêncio. Depois, tudo de uma vez." }, { "Desconfie do que cair fácil demais." }, { "Já vi como isso termina. Quase tudo." },
    { "Fique onde eu possa encontrar você." }, { "Que venham até nós." }, { "Um de nós sabe o que fazer. Fique perto." }, { "O medo é útil. Guarde um pouco." }, { "Sem heroísmos. Só resultados." },
    { "Respire. Espere. Agora.", nil, "selfundead" }, { "A sorte deles acabou." }, { "Vigie a esquerda. A direita é minha." }, { "Você traz o fogo, eu trago a surpresa.", "mage", nil, nil, w = 2 },
    { "Mantenha meu fôlego, e talvez ganhe meus segredos.", "healer", "selfundead", nil, w = 2 }, { "Faça barulho. Prefiro que olhem para você.", "warrior", nil, nil, w = 2 }, { "Você sabe onde ferir.", "rogue", nil, nil, w = 2 },
    { "Mande sua fera pelas costas deles.", "hunter", nil, nil, w = 2 }, { "Faça como eu, e nada além.", "younger", nil, nil, w = 2 }, { "Vá na frente. Eu vejo o que lhe escapar.", "seasoned", nil, nil, w = 2 },
    { "Ouça o que ouvir, não volte atrás." },
} },
victory = {
acts = {
    { "guarda a arma com uma olhada para {target}", "weapon", nil, "hand eyes" }, { "dá a {target} a sombra de um sorriso", nil, nil, "face" },
    { "examina {target} da cabeça aos pés", nil, nil, "eyes", weak = true }, { "acena devagar com a cabeça para {target}", nil, nil, "head" },
    { "limpa a lâmina enquanto observa {target}", "sword", nil, "hand", weak = true }, { "vai para junto de {target}", nil, "mounted", "body", weak = true },
    { "saúda {target} com dois dedos", nil, nil, "hand" }, { "corre os olhos pelo terreno antes de se voltar para {target}", nil, nil, "eyes body", weak = true },
},
manners = {
    { "nem sequer ofegante", nil, "selfundead", "voice face" }, { "com ar satisfeito", nil, nil, "face" }, { "e diz em voz baixa", nil, nil, "voice", voiced = true, quiet = true }, { "sacudindo o pó do manto", "cloak", nil, "hand" },
},
speech = {
    { "Está feito." }, { "O que houve aqui fica entre nós." }, { "Como eu previ. Quase." }, { "Você esconde bem os seus talentos." }, { "Não nos demoremos." },
    { "Isso podia ter acabado de outro jeito." }, { "Você não viu nada de estranho? Ótimo." }, { "Esses não vão contar história." }, { "A sorte esteve do nosso lado." }, { "Vou me lembrar de como você luta." },
    { "Agora, silêncio. Foi bem merecido." }, { "Formamos uma boa dupla." }, { "Algo me diz que foi só o começo." }, { "Olhe as sombras antes de descansar." }, { "Você não fugiu. Anotei." },
    { "Com as suas artes não se brinca.", "mage", nil, nil, w = 2 }, { "Você manteve a morte longe de nós.", "healer", nil, nil, w = 2 }, { "Seu demônio gostou disso até demais.", "warlock", nil, nil, w = 2 },
    { "Mais do que eu esperava de quem começou há tão pouco.", "younger", nil, nil, w = 2 }, { "Agora entendo por que falam de você.", "seasoned", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "inclina a cabeça para {target}", nil, nil, "head", weak = true }, { "murmura um agradecimento a {target}", nil, nil, "voice", mute = true },
    { "pousa a mão no peito diante de {target}", nil, nil, "hand", weak = true }, { "sustenta o olhar de {target}", nil, nil, "eyes", weak = true },
    { "agradece a {target} com um lento aceno", nil, nil, "head" }, { "toca a borda do capuz em agradecimento a {target}", "hood", nil, "hand" },
    { "agradece a {target} num fio de voz", nil, nil, "voice face", mute = true }, { "aperta a mão de {target} com gratidão", nil, "mounted", "hand contact" },
},
manners = {
    { "com rara franqueza", nil, nil, "face" }, { "com um meio sorriso", nil, nil, "face" }, { "e diz depois de uma longa pausa", nil, nil, "voice", voiced = true }, { "de modo que ninguém mais veja", nil, nil, "body" },
},
speech = {
    { "Devo essa a você. Raramente digo isso." }, { "Um dia eu retribuo." }, { "[Obrigado|Obrigada]. Vou lembrar quem estava lá." }, { "Uma gentileza. Coisa rara. [Obrigado|Obrigada]." }, { "Você tem meu agradecimento, e meu silêncio." },
    { "[Obrigado|Obrigada]. Fica anotado." }, { "Eu não esperava por isso. [Obrigado|Obrigada]." }, { "Considere-me em dívida." }, { "[Obrigado|Obrigada]. Quando precisar de uma sombra, chame." }, { "Agradeço. Não peça mais que isso." },
    { "Você ganhou um pouco da minha confiança. [Obrigado|Obrigada]." }, { "Isso não será esquecido. [Obrigado|Obrigada]." }, { "[Obrigado|Obrigada]. Você nunca me viu tão [grato|grata]." }, { "[Obrigado|Obrigada]. Você é melhor do que finge ser." }, { "Fico em dívida." },
    { "[Obrigado|Obrigada]. Sua discrição vale tanto quanto o resto.", "innkeeper", nil, nil, w = 4 }, { "[Obrigado|Obrigada]. Serviço limpo, e sem perguntas.", "smith", nil, nil, w = 4 }, { "[Obrigado|Obrigada]. Nunca fizemos negócio, você e eu.", "merchant", nil, nil, w = 3 },
    { "[Obrigado|Obrigada] por ver o que outros deixam passar.", "guard", nil, nil, w = 4 }, { "[Obrigado|Obrigada] pela lição, e pelo que havia por trás dela.", "trainer", nil, nil, w = 4 }, { "[Obrigado|Obrigada]. Guarde tudo tão bem quanto sempre.", "banker", nil, nil, w = 4 },
    { "Agradeço. Isso fica entre nós.", "companion" },
} },
farewell = {
acts = {
    { "se esgueira para longe com um último olhar a {target}", nil, "mounted", "body eyes gone", mute = true }, { "puxa o capuz e faz um aceno a {target}", "hood", nil, "hand head" },
    { "recua um passo com uma leve mesura a {target}", nil, "mounted", "body", weak = true }, { "ergue dois dedos para {target} em despedida", nil, nil, "hand" },
    { "inclina a cabeça em sinal de adeus a {target}", nil, nil, "head" }, { "se despede de {target} com um único olhar", nil, nil, "eyes", mute = true },
    { "deixa uma moeda na mesa e faz um aceno a {target}", "inn", "npc mounted", "hand", w = 2 }, { "faz um sinal a {target} e some com a montaria no crepúsculo", "mounted evening", nil, "body hand gone", mute = true, w = 2 },
    { "murmura palavras de despedida a {target}", nil, nil, "voice", mute = true }, { "ergue a mão para {target} e recua", nil, "mounted", "hand body" },
},
manners = {
    { "sem olhar para trás", nil, nil, "eyes", mute = true, after = "gone" }, { "sem deixar transparecer nada", nil, nil, "face" }, { "tão em silêncio quanto chegou", nil, nil, "body", mute = true }, { "com uma última olhada em volta", nil, nil, "eyes" },
},
speech = {
    { "Ainda nos veremos." }, { "Até a estrada cruzar a nossa outra vez." }, { "Eu nunca estive aqui. Adeus." }, { "Cuidado com as costas. Adeus." }, { "Vá sem que vejam você." },
    { "Adeus. Ouvirei falar de você." }, { "Até a próxima. Sempre há uma próxima." }, { "Que seus segredos continuem guardados." }, { "Cuidado com quem você confia. Adeus." }, { "Preciso ir. Não pergunte para onde." },
    { "Durma um sono leve. Adeus.", "night", "npc undead" }, { "A noite me chama a outro lugar. Adeus.", "evening" }, { "Não fique {sozinho|sozinha} por aqui. Adeus.", "grim", "npc", nil, w = 3 },
    { "Adeus. A neve há de cobrir meus rastros.", "snow outdoors", nil, "cold", w = 2 }, { "Que sua forja guarde seus segredos. Adeus.", "smith", nil, nil, w = 3 },
    { "Se perguntarem, você não me viu. Adeus.", "npc" }, { "Boa vigília. Adeus.", "guard", nil, nil, w = 3 },
    { "Adeus. Pense no que eu disse, e no que não disse." }, { "Que as sombras protejam você. Adeus." }, { "Até breve, talvez. Adeus." }, { "Pise de leve. Adeus." }, { "Nosso assunto está encerrado. Por ora. Adeus." },
} },
}

---------------------------------------------------------------- Jovial: greetings, introductions, townsfolk
P.jovial.acts = {
    { "acena com entusiasmo para {target}", nil, "counter", "hand" }, { "cumprimenta {target} [todo|toda] sorrisos", nil, nil, "face" },
    { "se ilumina ao ver {target}", "known", nil, "face eyes" },
    { "sacode a mão bem acima da cabeça para {target}", nil, "counter", "hand" }, { "faz a {target} uma reverência exagerada", nil, "mounted", "body" }, { "vai saltitando até {target}", nil, "mounted inn counter selftauren selforc selfundead", "body" },
    { "se achega a {target}", nil, "mounted", "body", weak = true }, { "chama {target} com alegria", nil, nil, "voice", weak = true }, { "bate palmas ao ver {target}", nil, nil, "hand eyes" },
    { "recebe {target} de braços escancarados", "known", "mounted", "hand" }, { "envolve {target} num abraço apertado", "companion", "mounted outofreach", "hand contact", w = 2 }, { "assobia para chamar a atenção de {target}", nil, "npc", "voice face" },
    { "dá uma piscadela para {target}", nil, nil, "eyes" }, { "oferece a {target} o melhor dos seus sorrisos", nil, nil, "face" }, { "vai dando pulinhos ao encontro de {target}", nil, "mounted counter selftauren selfundead selforc", "body", weak = true },
    { "levanta a caneca nas alturas para {target}", "inn", "npc", "hand mug", w = 2 }, { "chega para o canto do banco e abre lugar a {target}", "inn", "npc mounted", "body mug", w = 2 },
    { "faz a montaria dar uma volta em torno de {target}", "mounted outdoors", "npc", "body", w = 3 }, { "agarra a mão de {target} e sacode sem parar", "present", "mounted", "hand contact" }, { "estende a mão a {target} [todo animado|toda animada]", "present", "mounted", "hand face" },
    { "tamborila uma musiquinha no balcão de {target}", "counter", "mounted", "hand", w = 2 }, { "bate uma continência de brincadeira para {target}", "guard", "mounted", "hand body", w = 3 },
}
P.jovial.manners = {
    { "com um sorrisão", nil, nil, "face" }, { "rindo", nil, nil, "voice face" }, { "cantarolando", nil, nil, "voice", mute = true }, { "sem conseguir parar [quieto|quieta]", nil, "mounted inn selftauren selfundead", "body face" },
    { "quase tropeçando nos próprios pés", nil, "mounted inn selftauren", "body" }, { "e anuncia bem alto", nil, "selftauren selfundead", "voice", voiced = true, loud = true }, { "e exclama", nil, "selftauren selfundead", "voice", voiced = true, loud = true },
    { "se espreguiçando feito gato", "morning", "mounted selfundead selfdwarf selforc selftauren", "hand body", w = 2 }, { "e sussurra alto demais", "night inn", nil, "voice", w = 2, voiced = true },
    { "soprando os dedos gelados", "cold", "selfundead", "hand cold voice", w = 2 }, { "se abanando com a mão", "hot", "selfundead", "hand hot", w = 2 }, { "derramando um tantinho de cerveja", "inn", nil, "mug hand", w = 2 },
    { "abrindo caminho aos cotovelos na multidão", "city", "mounted counter", "body hand" }, { "limpando as mãos cheias de fuligem", "smithing", nil, "hand craft", w = 2 }, { "de picareta ainda no ombro", "mining outdoors", nil, "craft hand" },
    { "brandindo a vara de pesca", "fishing outdoors", nil, "craft hand", w = 2 }, { "lá do alto da sela", "mounted", nil, "body", w = 2 },
}
P.jovial.speech = {
    { "{salutation}, {amigo|amiga}!", nil, "present mysterious" }, { "{salutation}! Que bons ventos trazem você?", nil, "npc mysterious" }, { "Que encontro esplêndido!", "stranger", "mysterious" }, { "Você tem cara de boa companhia!", "stranger", "mysterious" }, { "Uma cara nova, até que enfim!", "stranger", "mysterious" },
    { "Ora, ora, olha quem apareceu!", "known", "mysterious" }, { "Bem na hora, eu já estava no tédio!", "known", "mysterious" }, { "E então, quais são as novidades?", "known" }, { "Ah, que saudade de você!", "companion", "mysterious", w = 2 }, { "Até que enfim! Pode ir contando tudo!", "companion", "mysterious", w = 2 },
    { "Já de pé? Achei que só eu fizesse isso!", "morning", "npc mysterious" }, { "As melhores histórias começam de noite!", "night", "mysterious" }, { "Já é quase hora do jantar, não é?", "evening", "inn" },
    { "Belo dia para ficar debaixo das cobertas!", "cold", "night mysterious", "cold", w = 2 }, { "Dá para fritar um ovo nessas pedras!", "hot day", "mysterious", "hot", w = 2 }, { "Lugar encantador. Meio morto, talvez?", "grim", nil, nil, w = 3 },
    { "A primeira rodada é minha!", "inn", "npc mysterious", "mug", w = 2 }, { "Dia lindo para um passeio!", "outdoors day", "npc grim cold hot mysterious rain snow sand" }, { "Numa cidade dessas a gente se perde!", "city", "mysterious" },
    { "Um anão! A noite está salva!", "dwarf man evening", "selfdwarf npc mysterious", w = 3 }, { "Nós, os barbudos, nos entendemos!", "dwarf man beard", "mysterious", w = 3 }, { "Diga que nada está para explodir!", "gnome", "mysterious", w = 3 },
    { "Vocês não envelhecem nunca, não?", "elf", "selfelf npc", nil, w = 2 }, { "Ah, os humanos! Sempre com pressa!", "human", "selfhuman npc mysterious", w = 2 }, { "Aposto que essa cara séria esconde uma bela gargalhada!", "orc", "npc mysterious", w = 2 },
    { "Adorei o que você fez no cabelo!", "troll", "npc mysterious", w = 2 }, { "Ao seu lado, a gente sempre fica na sombra!", "tauren", "selftauren npc mysterious", w = 2 }, { "Que disposição! Nem a morte te segura!", "undead", "npc mysterious", w = 2 }, { "E aí, o tempo anda bom lá em cima?", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "Que ombros! Depois me lembre de ficar atrás de você!", "warrior", "short mysterious", w = 2 },
    { "Um truquezinho de mágica para a viagem?", "mage", nil, nil, w = 3 }, { "Por acaso você não viu minha bolsa de moedas?", "rogue", nil, nil, w = 3 }, { "Posso fazer carinho na sua fera?", "hunter", nil, nil, w = 3 },
    { "Seu demônio está emburrado ou é a cara dele mesmo?", "warlock", nil, nil, w = 3 }, { "Urso, gato... a gente nunca sabe com quem fala!", "druid", "mysterious", w = 3 }, { "Com você por perto, posso relaxar!", "healer", "druid mysterious", w = 2 },
    { "Que armadura! Dava para ver você de longe!", "armored", "npc mysterious" }, { "Primeira viagem? Você vai adorar!", "younger", "npc mysterious", w = 2 }, { "Você deve ter cada história para contar!", "seasoned", "npc mysterious", w = 2 },
    { "Viva as nossas cores!", "guild", "mysterious", w = 2 }, { "Passe lá, que eu faço um bom preço no ferro!", "smithing armored", "npc mysterious", "craft" },
    { "Senti o cheiro da comida lá da rua!", "innkeeper", "mysterious", w = 4 }, { "A sua melhor cerveja, e a pior também!", "innkeeper", "mysterious", "mug", w = 3 }, { "Ah, a doce canção do martelo!", "smith", "mysterious", w = 4 },
    { "Pode me tentar, que hoje estou de bom humor!", "merchant", "mysterious", w = 4 }, { "Descansar, soldado!", "guard", "mysterious", w = 4 }, { "Tudo sossegado? Esplêndido!", "guard", "mysterious", w = 3 }, { "Que belezuras você tem aí!", "stables", "mysterious", w = 4 },
    { "Voltei! [Seu|Sua] pior aprendiz!", "trainer", "mysterious", w = 4 }, { "E aí, estão mordendo?", "fisher", nil, nil, w = 4 }, { "Vim ver se minhas moedas tiveram filhotes!", "banker", "mysterious", w = 4 },
    { "Belo dia para um dedo de prosa, não?", "npc day", "rain snow sand" }, { "Minha manhã já melhorou!", "npc liked morning", "mysterious", w = 2 }, { "Sempre firme no seu posto!", "npc", "mysterious" },
    { "Ah, justo quem eu queria ver!", "known", "npc mysterious" }, { "Que alegria ver gente!", nil, "npc mysterious" }, { "Esse sorriso pega?", nil, "npc" }, { "Adivinhe quem está de ótimo humor!", nil, "npc mysterious" },
    { "Pode chegar, eu só mordo pão!", nil, "npc mysterious" }, { "Soube da última? Nem eu!", nil, "npc mysterious" }, { "Aposto que você ia mesmo dizer oi!", nil, "npc mysterious" }, { "Ora, é a minha estrela da sorte em pessoa!", nil, "npc mysterious" },
    { "E então, como vai a grande aventura?", "known" }, { "Eu reconheceria você no meio de mil!", "known", "mysterious" }, { "Preciso dos seus talentos, e de um pouco de paciência!", "npc", "mysterious" }, { "Tem cinco minutos? Digamos dez!", "npc", "mysterious" },
    { "É aqui que se encontra a gente simpática?", "npc" }, { "Voltei, e não tem para onde fugir!", "npc liked", "mysterious" }, { "Nem se mexa, você está {perfeito|perfeita} aí!", "npc", "mysterious" },
    -- Introductions
    { "Eu sou {me}! E você?", "present", "mysterious" }, { "{me}! Muito prazer!", "present", "mysterious" }, { "{me}! Está com fome? Eu sempre estou!", "present inn", "selfundead mysterious", w = 2 }, { "Pode me chamar de {me}, todo mundo chama!", "present", "mysterious" },
    { "{me}! Guarde esse nome, ainda vai virar canção!", "present", "mysterious" }, { "Sou {me}, e não mordo!", "present", "mysterious" }, { "{me}! Vai um golinho, não vai?", "present inn", "mysterious", "mug", w = 2 },
    { "{me}, das forjas e da boa risada!", "present smithing", "mysterious", "craft", w = 2 }, { "{me}! Pronto, já nos conhecemos!", "present", "mysterious" },
    { "{me}! Fácil de lembrar, difícil de esquecer!", "present", "mysterious" }, { "Me chamam de {me}, geralmente na hora de comer!", "present", "mysterious" }, { "{me}, para servir e divertir!", "present", "mysterious" }, { "[Encantado|Encantada]! Meu nome é {me}!", "present", "mysterious" },
}

---------------------------------------------------------------- Jovial: the other gestures
P.jovial.gestures = {
friend = {
acts = {
    { "escancara os braços ao ver {target}", nil, "mounted", "hand" }, { "esmaga {target} num abraço de urso", nil, "mounted outofreach", "hand contact" },
    { "cai na risada ao avistar {target}", nil, nil, "voice face", weak = true }, { "corre até {target}", nil, "mounted", "body", weak = true },
    { "dá uns tapas alegres nas costas de {target}", nil, "mounted outofreach", "hand contact" }, { "faz uma dancinha ao ver {target}", nil, "mounted selfundead selforc selftauren", "body" },
    { "agarra as duas mãos de {target}", nil, "mounted", "hand contact", weak = true }, { "abre um sorriso radiante para {target}", nil, nil, "face" },
    { "pula da sela para cumprimentar {target}", "mounted", nil, "body", w = 2 },
},
manners = {
    { "sorrindo de orelha a orelha", nil, nil, "face" }, { "com lágrimas de alegria", nil, "selfundead", "eyes" }, { "quase {o|a} derrubando", nil, nil, "body", after = "contact" }, { "gargalhando", nil, nil, "voice face" },
},
speech = {
    { "{salutation}! Há quanto tempo!", nil, "mysterious" }, { "Ah, o dia está melhorando!", nil, "night mysterious" }, { "Minha cara favorita no mundo todo!", nil, "mysterious" }, { "Eu estava justamente pensando em você!", nil, "mysterious" },
    { "Onde você andava se escondendo?" }, { "Você me deve umas cem histórias!", nil, "mysterious" }, { "Agora virou festa!", nil, "mysterious" }, { "Eu quase dei o seu lugar para outro!", nil, "mysterious" },
    { "Olha só, {inteiro|inteira}!", nil, "mysterious" }, { "Você não mudou nada! Que sorte!", nil, "mysterious" }, { "Chega aqui, sua peça rara!", nil, "mysterious" }, { "Que notícias traz da estrada?" },
    { "Não vai me dizer que andou se comportando!", nil, "mysterious" }, { "Puxe uma cadeira, que isso vai longe!", "inn", "mounted mysterious", w = 2 }, { "Você cresceu ou eu que encolhi?", "tall selfshort", nil, nil, w = 2 },
    { "Sua fera ainda gosta de mim?", "hunter", nil, nil, w = 2 }, { "Depressa, escondam a prataria!", "rogue inn", "mysterious", w = 2 }, { "Ainda não se transformou em ovelha?", "mage", nil, nil, w = 2 },
    { "Gente da família! Alguém role um barril!", "dwarf selfdwarf inn", "mysterious", w = 2 }, { "A diversão pode recomeçar!", nil, "mysterious" }, { "Guardei minhas piores piadas para você!", nil, "mysterious" }, { "Alguém me belisque!", nil, "mysterious" },
    { "De volta, e mais {bonito|bonita} do que nunca!", nil, "mysterious" },
} },
toast = {
acts = {
    { "bate a caneca na de {target}", nil, "mounted", "hand mug" }, { "ergue a caneca para {target}", nil, nil, "hand mug" },
    { "sobe num banco para brindar a {target}", "inn", "mounted selforc selftauren selfundead", "body mug", w = 2 }, { "faz uma caneca transbordando deslizar até {target}", "inn", "mounted", "hand mug", w = 2 },
    { "vira a caneca de um gole só em honra de {target}", nil, nil, "hand mug voice", mute = true }, { "levanta o copo para {target} com um floreio", nil, nil, "hand mug" },
    { "passa o cantil a {target}", nil, "inn", "hand mug" },
},
manners = {
    { "com uma piscadela", nil, nil, "eyes" }, { "de bigode de espuma", "inn", nil, "face" }, { "derramando metade", nil, nil, "body" }, { "rindo à toa", nil, nil, "voice face" }, { "com um grande floreio", nil, nil, "face" },
},
speech = {
    { "Saúde!", nil, "mysterious" }, { "A você!", nil, "mysterious" }, { "À próxima rodada!", nil, "mysterious" }, { "Até o fundo!", nil, "mysterious" }, { "Aos amigos velhos e novos!", nil, "mysterious" }, { "Que sua bebida nunca acabe!", nil, "mysterious" },
    { "A nós, que somos maravilhosos!", nil, "mysterious" }, { "À boa companhia e às canções ruins!", nil, "mysterious" }, { "A quem estiver pagando!", nil, "mysterious" }, { "Mais uma, e depois mais uma!", nil, "mysterious" }, { "À sua saúde, e ao que sobrou da minha!", nil, "undead mysterious" },
    { "O primeiro que cair dorme debaixo da mesa!", "inn", "mysterious" }, { "Ao que quer que estivéssemos comemorando!", nil, "mysterious" }, { "Beba, que só melhora!", nil, "mysterious" }, { "Aos pés que ainda acham o caminho de casa!", nil, "selftauren mysterious" },
    { "Ao cervejeiro, um verdadeiro herói!", nil, "mysterious" }, { "À cerveja anã, e que a gente sobreviva!", "dwarf", "mysterious", w = 2 }, { "A alguma coisa sem gosto de óleo de máquina!", "gnome", "mysterious", w = 2 },
    { "Essa aqui descongela até o dedão!", "cold", "selfundead selftauren mysterious", "cold", w = 2 }, { "Beba antes que ferva!", "hot", "mysterious", "hot", w = 2 }, { "Às nossas cores, e que nunca desbotem!", "guild", "mysterious", w = 2 },
    { "Não é tarde, é cedo!", "night", "mysterious" }, { "Saúde, saúde e mais saúde!", nil, "mysterious" },
} },
battle = {
acts = {
    { "dá uma piscadela para {target}", nil, nil, "eyes" }, { "rodopia a arma para {target} ver", "weapon", "mounted", "hand" },
    { "bate o punho no de {target}", nil, "mounted outofreach", "hand contact" }, { "sorri de lado para {target}", nil, nil, "face", weak = true },
    { "saltita na ponta dos pés ao lado de {target}", nil, "mounted selfundead selforc selftauren", "body", weak = true }, { "saúda {target} com um floreio", nil, nil, "hand" },
    { "cutuca {target} e aponta a encrenca adiante", nil, "mounted outofreach", "hand contact", weak = true }, { "faz sinal de positivo para {target}", nil, nil, "hand" },
},
manners = {
    { "assobiando enquanto confere as correias", nil, nil, "voice hand", mute = true }, { "com um sorriso destemido", nil, nil, "face" }, { "pulando de um pé para o outro", nil, "mounted selftauren", "body" }, { "soltando os ombros", nil, nil, "body" },
},
speech = {
    { "Quem cair primeiro paga a rodada!", nil, "mysterious" }, { "Vamos, é bom para esticar as pernas!", nil, "mysterious" }, { "Vê se deixa um ou dois para mim!", nil, "mysterious" }, { "Dá risada, que eles odeiam isso!", nil, "mysterious" }, { "O que poderia dar errado?" },
    { "Estou com um bom pressentimento!", nil, "mysterious" }, { "O último a chegar é um murloc!", nil, "mysterious" }, { "Vamos dar um espetáculo!", nil, "mysterious" }, { "Calma, já fiz isso pelo menos uma vez!", nil, "mysterious" }, { "Aposto corrida até o grandão!", nil, "mysterious" },
    { "Se eu gritar, é tática!", nil, "mysterious" }, { "Só não me deixem passar vergonha!", nil, "mysterious" }, { "Tem jantar depois, então nada de morrer!", nil, "selfundead mysterious" }, { "Feitiços a postos, e cuidado com minhas sobrancelhas!", "mage", "mysterious", w = 2 },
    { "Me remende sem estragar a minha beleza, sim?", "healer", nil, nil, w = 2 }, { "Você primeiro, que tem mais armadura!", "warrior", "mysterious", w = 2 }, { "Avise a sua fera que estou do lado dela!", "hunter", "mysterious", w = 2 },
    { "Você vai de fininho, e eu faço barulho!", "rogue", "mysterious", w = 2 }, { "Preste atenção, que depois tem pergunta!", "younger", "mysterious", w = 2 }, { "Mostre aí como é que se faz!", "seasoned", "mysterious", w = 2 },
    { "Avante, rumo à glória e ao jantar!", nil, "mysterious" },
} },
victory = {
acts = {
    { "ergue um punho triunfante para {target}", nil, nil, "hand" }, { "aplaude {target} com força", nil, nil, "hand" },
    { "sacode a poeira e sorri para {target}", nil, nil, "face hand" }, { "se larga no chão ao lado de {target}", nil, "mounted", "body", weak = true },
    { "bate a palma da mão na de {target}", nil, "mounted outofreach", "hand contact" }, { "faz a dança da vitória em volta de {target}", nil, "mounted selfundead selforc selftauren", "body" },
    { "faz a {target} uma grande reverência", nil, "mounted", "body" }, { "solta o ar com força e olha para {target}", nil, "selfundead", "face eyes voice", weak = true },
},
manners = {
    { "rindo", nil, nil, "voice face" }, { "ainda sem fôlego", nil, "selfundead", "voice" }, { "fazendo pose de [herói|heroína]", nil, "mounted", "body" }, { "de olhos brilhando", nil, nil, "eyes" },
},
speech = {
    { "Mais uma vitória!", nil, "mysterious" }, { "Nem um arranhão! Bem, quase.", nil, "mysterious" }, { "Isso merece uma canção!", nil, "mysterious" }, { "Você viu aquilo? Diga que viu!", nil, "mysterious" }, { "Até que a gente leva jeito!", nil, "mysterious" },
    { "Só gritei duas vezes!", nil, "mysterious" }, { "Tudo isso, e antes do jantar!", "evening", "mysterious" }, { "Os bardos vão saber disso!", nil, "mysterious" }, { "Aquele tombo foi de propósito!", nil, "mysterious" }, { "Amanhã no mesmo horário?" },
    { "Eles não tiveram chance! Quase nenhuma.", nil, "mysterious" }, { "Você esteve {magnífico|magnífica}! Eu também!", nil, "mysterious" }, { "Meus joelhos querem ter uma conversinha comigo!", nil, "mysterious" }, { "Já está na hora de beber?", nil, "selfundead" }, { "Eu conto aumentado, e você confirma!", nil, "mysterious" },
    { "Você remenda que é uma beleza!", "healer", "mysterious", w = 2 }, { "Me lembre de nunca irritar você!", "warrior", "mysterious", w = 2 }, { "Esse cheiro é meu ou dos seus fogos de artifício?", "mage", nil, nil, w = 2 },
    { "Nada mau para começo de carreira! Nada mau mesmo!", "younger", "mysterious", w = 2 }, { "Quando eu crescer, quero ser como você!", "seasoned", "mysterious", w = 2 }, { "Um petisco para a sua fera, e outro para mim!", "hunter", "mysterious", w = 2 },
} },
thanks = {
acts = {
    { "agradece a {target} de todo o coração", nil, "selfundead", "face" }, { "sacode a mão de {target} com entusiasmo", nil, "mounted", "hand contact", weak = true },
    { "sorri de orelha a orelha para {target}", nil, nil, "face", weak = true }, { "sopra um beijo de gratidão para {target}", "companion", "selforc selftauren selfundead", "hand" },
    { "tira um chapéu imaginário para {target}", nil, nil, "hand" }, { "faz a {target} uma reverência agradecida", nil, "mounted", "body" },
    { "dá tapinhas alegres no braço de {target}", nil, "mounted npc", "hand contact", weak = true }, { "aplaude {target}", nil, nil, "hand", weak = true },
    { "dá uma piscadela agradecida a {target}", nil, nil, "eyes" },
},
manners = {
    { "e diz com uma risada contente", nil, nil, "voice face", voiced = true }, { "[todo|toda] radiante", nil, nil, "face" }, { "com um floreio", nil, nil, "body" }, { "com as bochechas coradas", nil, "selfundead", "face" },
},
speech = {
    { "Mil vezes [obrigado|obrigada]!", nil, "mysterious" }, { "Você é um tesouro!", nil, "mysterious" }, { "[Obrigado|Obrigada]! Dá vontade de abraçar você!", nil, "mysterious" }, { "[Obrigado|Obrigada]! Ganhei o dia!", nil, "mysterious" }, { "Não precisava! Mas [obrigado|obrigada]!", nil, "mysterious" },
    { "[Obrigado|Obrigada]! Vou batizar uma caneca com o seu nome!", nil, "mysterious" }, { "Abençoadas sejam as suas botas, [obrigado|obrigada]!", nil, "tauren mysterious" }, { "[Obrigado|Obrigada]! Eu sabia que ia com a sua cara!", nil, "mysterious" }, { "[Obrigado|Obrigada], [obrigado|obrigada] e, mais uma vez, [obrigado|obrigada]!", nil, "mysterious" }, { "Você é uma maravilha! [Obrigado|Obrigada]!", nil, "mysterious" },
    { "[Obrigado|Obrigada]! A próxima rodada é minha!", nil, "innkeeper mysterious" }, { "[Obrigado|Obrigada]! Vou cantar seus feitos, muito mal!", nil, "mysterious" }, { "[Obrigado|Obrigada]! Fico devendo uma torta!", nil, "mysterious" }, { "Tanta bondade! Acho que vou chorar!", nil, "mysterious" }, { "Muito [agradecido|agradecida], de verdade!", nil, "mysterious" },
    { "[Obrigado|Obrigada]! A melhor estalagem em cem léguas!", "innkeeper", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Seu martelo faz milagres!", "smith", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Minha bolsa chora, mas eu não!", "merchant", "mysterious", w = 4 },
    { "[Obrigado|Obrigada] por manter os monstrengos lá fora!", "guard", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Faça um carinho neles por mim!", "stables", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Entendi quase tudo!", "trainer", "mysterious", w = 4 },
    { "[Obrigado|Obrigada]! Trate bem o meu tesourinho!", "banker", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Que os gordos mordam a isca!", "fisher", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Que sorte ter você!", "companion", "mysterious" },
} },
farewell = {
acts = {
    { "acena para {target} até sumir de vista", nil, "mounted", "hand body gone", mute = true }, { "dá um tchau animado a {target}", nil, nil, "hand" },
    { "faz a {target} uma reverência de despedida", nil, "mounted", "body" }, { "dá um abraço de despedida em {target}", nil, "npc mounted outofreach", "hand contact" },
    { "sopra um beijo de adeus para {target}", "companion", "selforc selftauren selfundead", "hand" }, { "pisca para {target} à guisa de adeus", nil, nil, "eyes" },
    { "vai embora andando de costas e acenando para {target}", nil, "mounted", "hand body gone", mute = true }, { "se despede alegremente de {target}", nil, nil, "face" },
    { "acena do alto da sela para {target}", "mounted", nil, "hand", w = 3 },
},
manners = {
    { "e ainda tagarela", nil, nil, "voice", voiced = true }, { "com um sorrisão", nil, nil, "face" }, { "cantarolando", nil, nil, "voice", mute = true }, { "quase dando de cara num poste", "city", "mounted", "body eyes", after = "gone" },
},
speech = {
    { "Boa viagem e boa sorte!", nil, "npc mysterious" }, { "E tente voltar {inteiro|inteira}!", nil, "npc mysterious" }, { "Tchau! Não faça nada que eu não faria!", nil, "mysterious" }, { "Adeus! Morra de saudade!", nil, "selforc mysterious" }, { "Até a próxima! Traga petiscos!", nil, "mysterious" },
    { "Pode ir! Tchau!", nil, "mysterious" }, { "Até já, criatura esplêndida!", nil, "selforc mysterious" }, { "Vê se não some!", nil, "mysterious" }, { "Eu ficaria, mas meu estômago tem outros planos! Tchau!", nil, "selfundead mysterious" }, { "Boa estrada e meias secas!", nil, "tauren npc mysterious" },
    { "Bons sonhos! Cuidado com os percevejos!", "night", "npc mysterious" }, { "Tchauzinho! O jantar me espera!", "evening", "selfundead selforc mysterious" }, { "Fique no quentinho, ou pelo menos faça barulho! Tchau!", "cold", "mysterious", "cold", w = 2 }, { "Não deixe nada por aqui devorar você! Tchau!", "grim", "npc mysterious", w = 3 },
    { "Que sua cerveja nunca fique choca! Adeus!", "innkeeper", "mysterious", w = 4 }, { "Dê umas marteladas por mim! Tchau!", "smith", "mysterious", w = 4 }, { "Volto quando meus bolsos se recuperarem! Tchau!", "merchant", "mysterious", w = 4 },
    { "Nada de cochilar! Adeus!", "guard", "mysterious", w = 4 }, { "Dê boa-noite aos bichos por mim! Tchau!", "stables night", "mysterious", w = 3 }, { "Até a próxima lição! Adeus!", "trainer", "mysterious", w = 4 },
    { "Tchau! Não conte meus segredos a ninguém!", nil, "mysterious" }, { "Até mais, e [obrigado|obrigada] pela companhia!", nil, "mysterious" }, { "Adeus! Que suas botas nunca apertem!", nil, "tauren mysterious" }, { "Até! Tente não se divertir sem mim!", nil, "npc mysterious" },
} },
}

---------------------------------------------------------------- The other peoples' voices (shared by the four tones)
V.Gnome = {
manners = {
    { "e chilreia", nil, "mysterious", "voice", voiced = true }, { "e dispara de um fôlego só", nil, "noble", "voice", voiced = true }, { "e solta com a vozinha aguda", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Alô, aí em cima!", "tall", "noble mysterious" }, { "Saudações! Tudo em perfeito funcionamento?", nil, "mysterious" }, { "Esplêndido, uma cobaia! Brincadeirinha.", nil, "noble mysterious npc" }, { "Ora, não é uma feliz coincidência?" },
        { "Pelos meus cálculos, é hora de dizer olá." }, { "Não ligue para a fumaça, costuma ser inofensiva.", nil, "noble mysterious" }, { "Ah! Justo a variável que faltava.", nil, "mysterious" },
        { "Cuidado com os fios aí.", "rough" }, { "Já tenho uma teoria a seu respeito." }, { "Tem um momento, e quem sabe uma engrenagem sobrando?" },
    },
    present = {
        { "{me}, [inventor|inventora] e sobrevivente das próprias invenções." }, { "Sou {me}! Tamanho pequeno, ideias grandes.", nil, "mysterious" }, { "{me}, de Gnomeregan." }, { "{me}. Escreve-se como se fala, quase sempre." }, { "O nome é {me}. Favor arquivar em lugar seguro." },
    },
    friend = {
        { "Meus cálculos previam a sua volta!", nil, "mysterious" }, { "Ah, que ótimo! Você continua com todas as peças!", nil, "noble mysterious" }, { "Construí uma coisa enquanto você estava fora. Só explodiu uma vez." },
        { "Meus óculos agradecem a visão!", nil, "mysterious" }, { "Guardei a sua cadeira. Só desmontei um pouquinho.", "inn" }, { "Isso pede um experimento. Ou um lanche." },
    },
    toast = {
        { "A Gnomeregan, e a tê-la de volta!", nil, "mysterious" }, { "À ciência, e a sobreviver a ela!", nil, "mysterious" }, { "Que suas engrenagens nunca emperrem!", nil, "mysterious" }, { "Às explosões controladas!", nil, "noble mysterious" },
        { "Ao progresso!", nil, "mysterious" }, { "Gente pequena, brindes grandes!", nil, "mysterious" },
    },
    battle = {
        { "Por Gnomeregan!", nil, "mysterious" }, { "Hora de uma demonstração prática." }, { "Trouxe uma coisa que provavelmente funciona." }, { "Afaste-se bem, ou pelo menos um pouco." }, { "Alvo pequeno é difícil de acertar!", nil, "mysterious" }, { "Vamos testar minha última teoria." },
    },
    victory = {
        { "Resultados conclusivos!", nil, "mysterious" }, { "Teste de campo bem-sucedido!", nil, "mysterious" }, { "A engenhosidade gnômica vence outra vez." }, { "Alguém anote isso!", nil, "mysterious" }, { "Todos os dedos conferidos. Excelente." }, { "Perdas de sobrancelha dentro do aceitável." },
    },
    thanks = {
        { "Muitíssimo [obrigado|obrigada]!", nil, "mysterious" }, { "[Obrigado|Obrigada]! Vou anotar no meu diário.", nil, "mysterious" }, { "Muita gentileza. [Obrigado|Obrigada] de verdade." }, { "[Obrigado|Obrigada]! Fico devendo uma geringonça.", nil, "mysterious" }, { "Minha gratidão é praticamente imensurável." },
        { "[Obrigado|Obrigada]. Foi muito eficiente da sua parte." },
    },
    farewell = {
        { "Tchauzinho! De volta à prancheta.", nil, "mysterious" }, { "Adeus, e cuidado com as molas soltas." }, { "Tenho que correr, alguma coisa deve estar pegando fogo." }, { "Fui!", nil, "mysterious noble" }, { "Adeus, e que seus cálculos fechem." },
        { "Lá vou eu, a toda velocidade gnômica." },
    },
} }

V.NightElf = { accent = "formal",
manners = {
    { "e diz com voz melodiosa", nil, "rough", "voice", voiced = true }, { "e diz como quem recita um antigo poema", nil, "rough jovial", "voice", voiced = true },
    { "e diz suavemente", nil, nil, "voice", voiced = true, quiet = true },
},
speech = {
    greet = {
        { "Ishnu-alah." }, { "Que Eluna ilumine este encontro." }, { "As estrelas estão claras esta noite.", "night outdoors", "grim rain snow", nil, w = 2 }, { "A floresta acolhe quem pisa de leve.", "woods", "inn" },
        { "Que Eluna esteja com você." }, { "Pelas estrelas, uma alma amiga.", "known" }, { "Que a paz more aqui." }, { "Vi tombarem carvalhos mais jovens que eu.", nil, "noble npc" },
        { "Nada se apressa sob a copa das árvores.", "woods" }, { "Suco de Lunamora, se a casa tiver.", "innkeeper" }, { "O vento vem da floresta.", "woods outdoors" },
    },
    present = {
        { "Ishnu-alah. Sou {me}." }, { "{me}, [filho|filha] das estrelas." }, { "{me}. Um nome mais antigo que muitos reinos." }, { "{me}. Meu povo caminha sob a lua." },
        { "Que Eluna guarde você. Chamo-me {me}." }, { "{me}, de Teldrassil." },
    },
    friend = {
        { "Louvada seja Eluna." }, { "Entre nós, os anos não contam." }, { "A lua anunciou sua volta." }, { "A floresta andava quieta demais." },
        { "Pelas estrelas, que alegria!", nil, "mysterious rough" }, { "Uma estação sem amigos dura mil anos." },
    },
    toast = {
        { "A Eluna." }, { "A Teldrassil e a todos os seus ramos." }, { "Aos longos anos, e a quem os partilha." }, { "Que as estrelas velem por este brinde." }, { "Aos lugares selvagens." }, { "Aos que dormem no Sonho." },
    },
    battle = {
        { "Que Eluna guie nossos golpes." }, { "Por Teldrassil!", nil, "mysterious" }, { "Os ermos não perdoarão essa gente." }, { "Agora, em silêncio, como o cair da noite." }, { "Que Eluna ilumine nosso caminho." }, { "Já sobrevivemos a coisa pior." },
    },
    victory = {
        { "Eluna estava olhando." }, { "O equilíbrio foi restaurado." }, { "A noite protege os seus.", "night" }, { "Que a floresta retome este lugar." }, { "Mais uma história para os longos anos." }, { "As estrelas viram.", "night outdoors", "rain snow" },
    },
    thanks = {
        { "Que Eluna abençoe você. [Obrigado|Obrigada]." }, { "[Obrigado|Obrigada]. Vou lembrar disso por séculos." }, { "A floresta se lembra da bondade, e eu também. [Obrigado|Obrigada]." }, { "Minha gratidão, sob a lua e as estrelas." },
        { "[Obrigado|Obrigada]. A lua brilha sobre gestos assim." }, { "Você tem minha gratidão, e ela vive muito." },
    },
    farewell = {
        { "Que Eluna sempre acompanhe você." }, { "Que as estrelas guiem você." }, { "Caminhe de leve. Adeus.", nil, "npc" }, { "Vá com a graça de Eluna." }, { "Até que a lua nos reúna." }, { "As árvores vigiarão seu caminho.", nil, "npc" },
    },
} }

V.Human = {
manners = {
    { "e diz em voz clara", nil, "mysterious", "voice", voiced = true }, { "e diz sem firulas", "rough", nil, "voice", voiced = true },
    { "e diz calorosamente", nil, "mysterious", "voice", voiced = true },
},
speech = {
    greet = {
        { "Que a Luz abençoe você." }, { "Bom encontrar você." }, { "Um bom dia, cidadão.", "day man", "mysterious rough" }, { "Que a Luz esteja com você." }, { "Salve, gente boa!", nil, "mysterious npc noble" },
        { "Tomara que a estrada esteja livre de bandidos.", "outdoors", "npc noble" }, { "Longe de encrenca, espero." }, { "Um tempo abençoado pela Luz, não?", "day outdoors", "cold hot grim mysterious rain snow sand" },
        { "Ventobravo bem que podia ter mais gente assim.", "stranger", "mysterious" }, { "Que notícias traz?" },
    },
    present = {
        { "{me}, de Ventobravo." }, { "Sou {me}. Que a Luz guarde você." }, { "{me}, leal à Aliança." }, { "Meu nome é {me}, [filho|filha] destes reinos." }, { "{me}, a seu serviço e ao da Luz." },
    },
    friend = {
        { "Louvada seja a Luz, você está bem!", nil, "mysterious" }, { "Acendi uma vela por você." }, { "Faz tempo demais." }, { "Pela Luz, que bom ver você." }, { "Ainda de pé! A Luz foi generosa.", nil, "mysterious" }, { "Velhos amigos e vinho velho, hein?", nil, "noble mysterious" },
    },
    toast = {
        { "À Aliança!", nil, "mysterious" }, { "A Ventobravo!", nil, "mysterious" }, { "À Luz, e a quem a carrega." }, { "Ao lar e à lareira." }, { "Aos que caíram. Que descansem.", nil, "jovial" }, { "À colheita e ao trabalho honesto." },
    },
    battle = {
        { "Pela Aliança!", nil, "mysterious" }, { "Que a Luz nos dê forças!", nil, "mysterious" }, { "Por Ventobravo!", nil, "mysterious" }, { "Segurem a linha!", nil, "mysterious" }, { "Que a Luz nos proteja." }, { "Juntos, e eles não passam." },
    },
    victory = {
        { "A Luz prevalece." }, { "A Aliança continua de pé." }, { "Graças à Luz." }, { "Essa vai para as crônicas." }, { "Resistimos. É o que importa." }, { "Ventobravo teria orgulho." },
    },
    thanks = {
        { "Que a Luz abençoe você, e [obrigado|obrigada]." }, { "[Obrigado|Obrigada]. Você honra a Aliança." }, { "Muito [agradecido|agradecida]. A Luz não esquece." }, { "Sou muito [grato|grata], de verdade." }, { "[Obrigado|Obrigada] por tudo." }, { "Você tem meu agradecimento." },
    },
    farewell = {
        { "Que a Luz acompanhe você." }, { "Boa viagem, e que a Luz guarde você.", nil, "npc" }, { "Adeus, e olho nas estradas." }, { "Até a próxima." }, { "Fique longe de encrenca. Adeus." }, { "Caminhe na Luz." },
    },
} }

V.Orc = {
manners = {
    { "e rosna", nil, "noble jovial", "voice", voiced = true }, { "e diz sem rodeios", nil, "noble jovial", "voice", voiced = true }, { "e diz com voz grossa", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Throm-Ka." }, { "Lok'tar!", nil, "mysterious" }, { "Força e honra." }, { "Fale." }, { "Fala logo.", "rough" }, { "Eu saúdo você.", nil, "rough" }, { "Que os ancestrais olhem por você." },
        { "Sua arma parece com sede.", "warrior" }, { "Sangue e trovão!", nil, "noble mysterious" }, { "E então?", "npc" }, { "Aproxime-se." },
    },
    present = {
        { "Eu sou {me}." }, { "{me}, da Horda." }, { "{me}. Lembre-se." }, { "Throm-Ka. Sou {me}." }, { "Sou {me}, e cumpro minha palavra." },
    },
    friend = {
        { "Lok'tar, {velho|velha} camarada!", nil, "mysterious" }, { "Ainda respira. Bom.", nil, "undead" }, { "Você vive. Os ancestrais são bons.", nil, "undead" }, { "Guardei o melhor pedaço para você." }, { "Demorou. Sente e fale." }, { "{O bom|A boa} camarada volta para casa." },
    },
    toast = {
        { "Pela Horda!", nil, "mysterious" }, { "Aos ancestrais." }, { "À força!", nil, "mysterious" }, { "Beba. Você mereceu." }, { "Aos caídos. Morreram bem.", nil, "jovial" }, { "Sangue e trovão!", nil, "noble mysterious" },
    },
    battle = {
        { "Lok'tar ogar!", nil, "mysterious" }, { "Pela Horda!", nil, "mysterious" }, { "Vitória ou morte!", nil, "mysterious" }, { "Esmague todos." }, { "Sem piedade." }, { "Os ancestrais estão olhando. Lute bem." },
    },
    victory = {
        { "A Horda está de pé." }, { "Boa luta." }, { "Lok'tar!", nil, "mysterious" }, { "Eram fracos." }, { "Os ancestrais viram." }, { "Vitória." },
    },
    thanks = {
        { "[Obrigado|Obrigada]. Devo sangue a você." }, { "Você tem honra. [Obrigado|Obrigada]." }, { "[Agradecido|Agradecida]. Eu não esqueço." }, { "[Obrigado|Obrigada]. A Horda precisa de gente assim." }, { "Dívida é dívida. [Obrigado|Obrigada]." }, { "Bom. [Obrigado|Obrigada]." },
    },
    farewell = {
        { "Força e honra. Adeus." }, { "Vá com honra." }, { "Lok'tar. Até a próxima luta." }, { "Que os espíritos guardem seu caminho.", nil, "npc" }, { "Morra bem. Mas não hoje.", nil, "undead" }, { "Vá. Siga forte." },
    },
} }

V.Tauren = { accent = "calm",
manners = {
    { "e diz devagar", nil, nil, "voice", voiced = true }, { "e diz com voz profunda", nil, nil, "voice", voiced = true }, { "e solta um murmúrio grave antes de dizer", nil, "rough jovial", "voice", voiced = true },
},
speech = {
    greet = {
        { "Que a Mãe Terra vele por você." }, { "A paz esteja com você." }, { "Caminhe em equilíbrio." }, { "Os ventos estão mansos hoje.", "outdoors day", "grim cold rain snow sand" }, { "Saudações. Não há pressa." },
        { "Os espíritos sorriem para este encontro." }, { "Bom encontrar você, sangue novo.", "younger" }, { "Descanse os cascos um momento.", "tauren", "npc" }, { "A terra é boa com quem escuta.", "outdoors", "grim" }, { "Que bom que nossos caminhos se cruzam." },
    },
    present = {
        { "Eu sou {me}." }, { "Chamam-me {me}, da prole da Mãe Terra." }, { "{me}, do povo tauren." }, { "Minha mãe me chamou de {me}." }, { "{me}. Que este encontro seja bom." },
    },
    friend = {
        { "A Mãe Terra trouxe você de volta." }, { "Meu coração se alegra." }, { "Sente comigo. Temos muitas estações de conversa pela frente." }, { "Perguntei por você ao vento." }, { "Velhos amigos são como velhas árvores." }, { "Você está bem. Isso é bom." },
    },
    toast = {
        { "À Mãe Terra." }, { "A Mulgore e suas planícies verdes." }, { "Aos ancestrais, que caminharam antes de nós." }, { "Ao equilíbrio de todas as coisas." }, { "Que sua caçada seja farta." }, { "Ao Penhasco do Trovão." },
    },
    battle = {
        { "Mãe Terra, dê-nos força." }, { "Pelo Penhasco do Trovão!", nil, "mysterious" }, { "Firmes como a montanha." }, { "Eles perturbaram o equilíbrio." }, { "Os ancestrais caminham ao nosso lado." }, { "Que as planícies trovejem." },
    },
    victory = {
        { "O equilíbrio se mantém." }, { "Honremos os caídos, amigos e inimigos." }, { "A Mãe Terra nos guardou." }, { "Está feito. Que a terra sare." }, { "Fizemos o que era preciso." }, { "Os espíritos estão em paz." },
    },
    thanks = {
        { "[Obrigado|Obrigada]. A Mãe Terra vê sua bondade." }, { "[Agradecido|Agradecida]. Você caminha bem." }, { "[Obrigado|Obrigada]. Levarei isso comigo." }, { "Você tem um espírito generoso. [Obrigado|Obrigada]." }, { "Os ancestrais sorriem. [Obrigado|Obrigada]." }, { "Muito [obrigado|obrigada] por isso." },
    },
    farewell = {
        { "Que a Mãe Terra guie você." }, { "Ande com o vento às costas.", nil, "npc" }, { "Vá em paz." }, { "Que os ancestrais velem por você. Adeus." }, { "Até que as planícies nos reúnam." }, { "Pise com cuidado. Adeus.", nil, "npc" },
    },
} }

V.Scourge = { accent = "calm",
manners = {
    { "e diz com voz rouca", nil, nil, "voice", voiced = true }, { "e diz num tom cavernoso", nil, "jovial", "voice", voiced = true }, { "e diz secamente", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Que a Dama Sombria vele por você." }, { "Ah. Gente viva.", nil, "undead" }, { "Sim? O que foi?", nil, "noble jovial" }, { "Eu sorriria, mas as coisas caem." },
        { "Não repare no cheiro. Eu não reparo." }, { "Que ótimo. Companhia." }, { "Ainda respirando, pelo que vejo.", "stranger", "undead" }, { "Mais um dia. E como ele se arrasta.", "day" }, { "A cova era um tédio. Você pode ser melhor.", nil, "noble" },
    },
    present = {
        { "Sou {me}. Fui, e continuo sendo." }, { "{me}, dos Renegados." }, { "{me}. É o que resta de mim." }, { "Me enterraram como {me}. Fiquei com o nome." }, { "Sou {me}. Não encare." },
    },
    friend = {
        { "Ainda não morreu? Que persistência.", nil, "undead" }, { "Achei que os vermes já tivessem levado você." }, { "Algo se mexe em mim. Alegria, acho." }, { "Você voltou. Poucos voltam. Eu voltei." }, { "Aí está você. Já começava a estranhar." }, { "Guardei seu lugar. Só mofou um pouco." },
    },
    toast = {
        { "À Dama Sombria." }, { "Aos Renegados." }, { "À sua saúde. A minha não tem mais conserto.", nil, "undead" }, { "À cova. Ela que espere." }, { "Beba. Em mim passa direto." }, { "Aos que não se levantaram outra vez.", nil, "jovial" },
    },
    battle = {
        { "Pela Dama Sombria!", nil, "mysterious" }, { "Pelos Renegados." }, { "Já morri uma vez. Não é grande coisa." }, { "Que se juntem a nós." }, { "Morte aos inimigos." }, { "Vão invejar os mortos." },
    },
    victory = {
        { "Vitória para Sylvana." }, { "Mais uma safra para o cemitério." }, { "Continuo [inteiro|inteira]. Quase." }, { "A morte leva a sua parte." }, { "Que satisfatório." }, { "A Dama Sombria ficará satisfeita." },
    },
    thanks = {
        { "[Obrigado|Obrigada]. Eu tinha esquecido o que era gentileza." }, { "[Agradecido|Agradecida]. Tenho a eternidade para retribuir." }, { "[Obrigado|Obrigada]. Que inesperado." }, { "Os Renegados não esquecem. [Obrigado|Obrigada]." }, { "[Obrigado|Obrigada]. Quase me comovi." }, { "Você tem minha fria gratidão. [Obrigado|Obrigada]." },
    },
    farewell = {
        { "Que a Dama Sombria vele por você. Adeus." }, { "Não morra por aí. É cansativo.", nil, "undead" }, { "Vá. Os mortos podem esperar." }, { "Até a próxima, acima ou abaixo da terra." }, { "Adeus. Cuidado com as covas." }, { "Estarei aqui. Não tenho onde estar." },
    },
} }

V.Skyborne = { accent = "formal",
manners = {
    { "e diz numa voz aérea", nil, "rough", "voice", voiced = true }, { "e diz como quem fala ao vento", nil, "rough", "voice", voiced = true },
    { "e diz com a cadência das alturas", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Que os ventos guiem você." }, { "É bom encontrar você." }, { "Céu limpo para você." }, { "Bons ventos." }, { "O ar é pesado aqui embaixo." },
        { "Saúdo você, gente da terra firme.", nil, "skyborne rough" }, { "Uma boa brisa para encontros.", "outdoors" }, { "As nuvens estão inquietas hoje.", "outdoors day" }, { "Com ou sem asas, você é bem-{vindo|vinda}." }, { "Há muito o que ver por aqui." },
    },
    present = {
        { "Sou {me}, do povo celonato." }, { "{me}. O vento conhece o nome." }, { "Chamam-me {me}, e nasci acima das nuvens." }, { "{me}, da Ilha de Zefras." }, { "Sou {me}. Desci para ver o mundo." },
    },
    friend = {
        { "Aí está você, até que enfim." }, { "Os ventos sempre trazem de volta quem esperamos." }, { "Entre os meus, falávamos da sua volta." }, { "Guardei muitas perguntas para você." },
        { "Pedi notícias ao vento. Ele trouxe boas." }, { "As nuvens se separam e tornam a se encontrar." },
    },
    toast = {
        { "Aos ventos que nos levam." }, { "A Zefras, lá no alto." }, { "À tempestade que passa, e a quem fica." }, { "Aos que abrem as portas a quem chega." }, { "Às boas descobertas." }, { "A tudo o que ainda não vimos." },
    },
    battle = {
        { "O vento está aumentando.", "outdoors" }, { "Lado a lado, até o fim." }, { "Fique {atento|atenta}, e não se afaste." }, { "Vamos mostrar quem somos." }, { "Que o vento esteja conosco." }, { "Por Zefras!", nil, "mysterious" },
    },
    victory = {
        { "A tempestade passou." }, { "Aprendi muito com esta luta." }, { "Lutamos bem." }, { "Todos de pé? Ótimo." }, { "O ar ficou mais leve." }, { "Zefras vai saber disso." },
    },
    thanks = {
        { "Os ventos levarão notícia da sua bondade. [Obrigado|Obrigada]." }, { "[Obrigado|Obrigada]. Meu coração ficou mais leve." }, { "[Obrigado|Obrigada]. Não vou esquecer." }, { "É muita gentileza sua. [Obrigado|Obrigada]." },
        { "[Obrigado|Obrigada]. Que os ventos se lembrem." }, { "Ainda há muita bondade aqui embaixo. [Obrigado|Obrigada]." },
    },
    farewell = {
        { "Que os ventos guiem você. Adeus." }, { "Tenho muito o que conhecer ainda." }, { "Espero ver você de novo." }, { "Que nenhuma tempestade feche seu caminho.", nil, "npc" }, { "Bons ventos e nuvens altas." }, { "Cuide-se enquanto eu estiver longe." },
    },
} }

---------------------------------------------------------------- Grammar

FRP.addLanguage("pt", {
    pieces = P,
    voices = V,
    accents = { rules = { tu = TU, formal = FORMAL, calm = CALM },
        tones = { tu = { rough = true, jovial = true }, formal = { rough = true },
            calm = { noble = true, rough = true, mysterious = true, jovial = true } } },
})

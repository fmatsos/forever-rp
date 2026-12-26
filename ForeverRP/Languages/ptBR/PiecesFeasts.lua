local _, FRP = ...

-- Brazilian Portuguese (ptBR): pieces said while a feast of the game's calendar is on, written in the language.
-- Same format as PiecesSituation.lua; every piece needs the flag of its feast.

local MEET = "greet friend"

local add = FRP.addPieces("pt")

---------------------------------------------------------------- rough, winterveil
add("rough", MEET, "acts", {
    { "imita a gargalhada do Papai Inverno para {target}", "winterveil", nil, "voice", w = 4 },
})
add("rough", MEET, "speech", {
    { "Feliz Véu de Inverno, e nada de cara amarrada.", "winterveil", nil, nil, w = 4 },
    { "O Papai Inverno já viu a sua lista? Se viu, tá {encrencado|encrencada}.", "winterveil", "npc", nil, w = 4 },
    { "Véu de Inverno é bom: dá pra ser gentil e culpar a festa.", "winterveil", nil, nil, w = 4 },
    { "Cadê meu presente? Brincadeira. Mais ou menos.", "winterveil", "npc", nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "Ao Véu de Inverno, e ao velho que traz os presentes!", "winterveil", nil, nil, w = 4 },
    { "Pelos bonecos de neve que perderam a cabeça.", "winterveil", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Bom Véu de Inverno. Se ganhar meia, não reclama.", "winterveil", "npc tauren", nil, w = 4 },
    { "Tô indo atrás de um presente. Não espalha.", "winterveil", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Valeu. Melhor que muito presente de Véu de Inverno.", "winterveil", nil, nil, w = 4 },
})
---------------------------------------------------------------- rough, midsummer
add("rough", MEET, "acts", {
    { "finge atiçar uma fogueira de Solstício ao saudar {target}", "midsummer", nil, "hand", w = 4 },
})
add("rough", MEET, "speech", {
    { "Festival do Fogo! Até que enfim uma festa com coisa queimando.", "midsummer", nil, nil, w = 4 },
    { "Se for pular fogueira, segura as calças.", "midsummer", nil, nil, w = 4 },
    { "Essa fogueirada do Solstício me anima, viu?", "midsummer", nil, nil, w = 4 },
    { "Solstício é assim: fogo alto e conversa mole.", "midsummer", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "Às fogueiras, e que ninguém caia dentro!", "midsummer", nil, nil, w = 4 },
    { "Ao Solstício! Que queime bonito.", "midsummer", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Fica longe das brasas, hein. Falou.", "midsummer", nil, nil, w = 4 },
    { "Vou ver quem tá alimentando as fogueiras. Fui.", "midsummer", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Valeu. Acendeu meu humor feito fogueira de Solstício.", "midsummer", nil, nil, w = 4 },
})
---------------------------------------------------------------- rough, hallowsend
add("rough", MEET, "acts", {
    { "faz uma careta de abóbora para {target}", "hallowsend", nil, "face", w = 4 },
})
add("rough", MEET, "speech", {
    { "Gostosura ou travessura? Escolhe logo.", "hallowsend", "npc", nil, w = 4 },
    { "Noturnália chegou. A nossa festa, finalmente.", "hallowsend selfundead", nil, nil, w = 4 },
    { "Noturnália: até os vivos querem parecer com a gente hoje em dia.", "hallowsend selfundead", "undead", nil, w = 4 },
    { "Noturnália. Se vir um cavaleiro sem cabeça, não puxa papo.", "hallowsend", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "À liberdade dos Renegados! Essa é nossa.", "hallowsend selfundead", nil, nil, w = 4 },
    { "À Noturnália, e a quem sabe aprontar!", "hallowsend", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Cuidado com as travessuras. Falou.", "hallowsend", nil, nil, w = 4 },
    { "Vê se não perde a cabeça nesta Noturnália.", "hallowsend", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Valeu. Isso foi gostosura, sem travessura nenhuma.", "hallowsend", nil, nil, w = 4 },
})
---------------------------------------------------------------- rough, love
add("rough", MEET, "acts", {
    { "abana o ar perfumado com cara feia e acena para {target}", "love", nil, "hand face", w = 4 },
})
add("rough", MEET, "speech", {
    { "Tem um cheiro no ar. Não fui eu.", "love", nil, nil, w = 4 },
    { "O Amor Está No Ar. Tô tentando não respirar.", "love", "selfundead", nil, w = 4 },
    { "Essa festa do amor deixa até guarda de olho mole.", "love", nil, nil, w = 4 },
    { "Se vier com bombom, eu aceito. Só o bombom.", "love", "selfundead npc", nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "Ao amor, essa doença sem remédio!", "love", nil, nil, w = 4 },
    { "A quem levou um fora e segue de pé.", "love", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Se cuida, que o amor anda solto e morde.", "love", nil, nil, w = 4 },
    { "Vou antes que me entreguem uma florzinha.", "love", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Valeu. Não vou dizer que te amo, mas quase.", "love", "npc", nil, w = 4 },
})
---------------------------------------------------------------- rough, children
add("rough", MEET, "acts", {
    { "finge ser um bicho brabo de brincadeira diante de {target}", "children", "mounted", "body face", w = 4 },
})
add("rough", MEET, "speech", {
    { "Semana das Crianças. Esconde o que quebra.", "children", nil, nil, w = 4 },
    { "Essa gurizada faz mais pergunta que interrogatório.", "children", nil, nil, w = 4 },
    { "Criança órfã merece herói. Na falta, serve a gente.", "children", nil, nil, w = 4 },
    { "Se um pirralho perguntar, eu nunca fugi de briga.", "children", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "Aos órfãos, que são mais duros que muito soldado.", "children", nil, nil, w = 4 },
    { "À gurizada, e a quem aguenta o pique dela!", "children", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Se vir um órfão, trata bem. É ordem.", "children", nil, nil, w = 4 },
    { "Vou indo, antes que me peçam uma história.", "children", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Valeu. Você tem paciência até comigo.", "children", nil, nil, w = 4 },
})
---------------------------------------------------------------- rough, fireworks
add("rough", MEET, "acts", {
    { "imita um estouro de foguete ao avistar {target}", "fireworks", nil, "voice", w = 4 },
})
add("rough", MEET, "speech", {
    { "Fogos! Barulho bom é barulho sem pancada.", "fireworks", nil, nil, w = 4 },
    { "Nem adianta cochichar, os foguetes ganham.", "fireworks evening", nil, nil, w = 4 },
    { "Essa festa de fogos é a minha cara: faz estrondo.", "fireworks", nil, nil, w = 4 },
    { "Azeroth comemorando. Bora aproveitar antes que passe.", "fireworks", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "A tudo que estoura sem machucar ninguém!", "fireworks", nil, nil, w = 4 },
    { "Um gole por foguete, e haja goela.", "fireworks", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Olho no céu, que o próximo vem aí. Falou.", "fireworks evening", nil, nil, w = 4 },
    { "Vou procurar um lugar bom pra ver os fogos.", "fireworks", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Valeu! Você merecia um foguete só seu.", "fireworks", nil, nil, w = 4 },
})
---------------------------------------------------------------- rough, noblegarden
add("rough", MEET, "acts", {
    { "olha atrás de {target} como quem procura um ovo escondido", "noblegarden", nil, "eyes head", w = 4 },
})
add("rough", MEET, "speech", {
    { "Jardinova. Cuidado onde pisa, pode ter ovo.", "noblegarden", nil, nil, w = 4 },
    { "Você não tá escondendo ovo aí, tá?", "noblegarden", "npc", nil, w = 4 },
    { "Marmanjo catando ovo. E eu achando graça.", "noblegarden", nil, nil, w = 4 },
    { "Jardinova chegou. Quem achar mais ovo se gaba.", "noblegarden", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "À Jardinova, e aos ovos que ninguém achou!", "noblegarden", nil, nil, w = 4 },
    { "Um brinde a quem esconde bem. Cambada de malandro.", "noblegarden", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Se achar um ovo, guarda um pra mim.", "noblegarden", "npc", nil, w = 4 },
    { "Vou caçar ovo. Pode rir.", "noblegarden", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Valeu. Melhor que achar ovo recheado.", "noblegarden", nil, nil, w = 4 },
})
---------------------------------------------------------------- rough, lunar
add("rough", MEET, "acts", {
    { "bate no peito em honra dos anciãos e saúda {target}", "lunar", nil, "hand", w = 4 },
})
add("rough", MEET, "speech", {
    { "Festival da Lua. Trata bem os velhos, que um dia é você.", "lunar", nil, nil, w = 4 },
    { "Os anciãos têm causo pra dar e vender.", "lunar", nil, nil, w = 4 },
    { "Lua em festa e foguete estourando. Bom demais.", "lunar", nil, nil, w = 4 },
    { "Na Clareira da Lua os druidas devem andar numa animação só.", "lunar", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "Aos anciãos, que já erraram antes da gente!", "lunar", nil, nil, w = 4 },
    { "Ao Festival da Lua, e a quem chega à idade de ser honrado!", "lunar", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Vou ouvir os anciãos. Quem sabe eu aprendo.", "lunar", nil, nil, w = 4 },
    { "Bom Festival da Lua. Respeita os anciãos, hein.", "lunar", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Valeu. Você ainda vai dar {um bom ancião|uma boa anciã}.", "lunar", nil, nil, w = 4 },
})
---------------------------------------------------------------- rough, harvest
add("rough", MEET, "acts", {
    { "bate o punho no peito pelos caídos e saúda {target}", "harvest", nil, "hand", w = 4 },
})
add("rough", MEET, "speech", {
    { "Festival da Colheita. Come por quem não pode mais.", "harvest", "selfundead undead", nil, w = 4 },
    { "Época de lembrar dos nossos que ficaram no caminho.", "harvest", nil, nil, w = 4 },
    { "Mesa posta pros heróis. Coisa justa.", "harvest", nil, nil, w = 4 },
    { "Cada um tem um nome pra lembrar nesta Colheita.", "harvest", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "Aos que caíram pra gente ficar de pé.", "harvest", nil, nil, w = 4 },
    { "Aos heróis da mesa vazia.", "harvest", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Vai, e lembra de quem merece.", "harvest", nil, nil, w = 4 },
    { "Boa Colheita. Não deixa nome nenhum se perder.", "harvest", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Valeu. Quem ajuda amigo merece lugar na mesa.", "harvest", nil, nil, w = 4 },
})
---------------------------------------------------------------- rough, darkmoon
add("rough", MEET, "acts", {
    { "finge ler a sorte na palma da própria mão diante de {target}", "darkmoon", nil, "hand eyes", w = 4 },
})
add("rough", MEET, "speech", {
    { "A Feira de Negraluna chegou. Já separei as moedas pra perder.", "darkmoon", nil, nil, w = 4 },
    { "Já ouviu o que o Sayge anda prevendo? Eu nem quero saber.", "darkmoon", nil, nil, w = 4 },
    { "Feira na área: jogo, barulho e bolso vazio.", "darkmoon", nil, nil, w = 4 },
    { "Silas Negraluna sabe tirar dinheiro com um sorriso.", "darkmoon", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "À Feira, e à sorte que me deve!", "darkmoon", nil, nil, w = 4 },
    { "Um brinde ao Sayge. Que erre tudo de ruim.", "darkmoon", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "Vou tentar a sorte nos jogos. Reza por mim.", "darkmoon", nil, nil, w = 4 },
    { "Se o vidente perguntar, você não me viu.", "darkmoon", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "Valeu. Nem na Feira se ganha coisa assim.", "darkmoon", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, winterveil
add("noble", MEET, "acts", {
    { "leva a mão ao peito e deseja a {target} um bom Véu de Inverno", "winterveil", nil, "hand voice", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que o Véu de Inverno lhe traga paz.", "winterveil", nil, nil, w = 4 },
    { "É um prazer encontrá-{lo|la} nesta época de alegria.", "winterveil", nil, nil, w = 4 },
    { "O Papai Inverno visita as cidades, e os ânimos se abrandam.", "winterveil", nil, nil, w = 4 },
    { "Que não falte a ninguém um lugar à mesa neste Véu de Inverno.", "winterveil", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Ao Véu de Inverno, e aos que partilham o que têm.", "winterveil", nil, nil, w = 4 },
    { "Que a generosidade desta festa dure além dela.", "winterveil", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Desejo-lhe um sereno Véu de Inverno.", "winterveil", nil, nil, w = 4 },
    { "Que um bom presente lhe chegue às mãos. Até breve.", "winterveil", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Sua gentileza honra o Véu de Inverno. [Obrigado|Obrigada].", "winterveil", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, midsummer
add("noble", MEET, "acts", {
    { "ergue a mão como quem leva uma tocha de Solstício e saúda {target}", "midsummer", nil, "hand", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que as fogueiras do Solstício iluminem seus passos.", "midsummer", nil, nil, w = 4 },
    { "Bem-vindo seja o Festival do Fogo.", "midsummer", nil, nil, w = 4 },
    { "É tempo de celebrar, e as chamas nos convidam.", "midsummer", nil, nil, w = 4 },
    { "Que a chama do Solstício lhe seja propícia.", "midsummer", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Ao fogo que reúne os povos.", "midsummer", nil, nil, w = 4 },
    { "À estação ardente e a quem a celebra.", "midsummer", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que nenhuma sombra {o|a} alcance neste Solstício.", "midsummer", nil, nil, w = 4 },
    { "Despeço-me, e desejo-lhe um luminoso Festival do Fogo.", "midsummer", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Grato|Grata]. Seu gesto brilha como as fogueiras do Solstício.", "midsummer", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, hallowsend
add("noble", MEET, "acts", {
    { "saúda {target} como quem ergue uma lanterna de abóbora", "hallowsend", nil, "hand", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que a Noturnália lhe seja leve.", "hallowsend", nil, nil, w = 4 },
    { "Noturnália: a época em que o meu povo lembra que é livre.", "hallowsend selfundead", nil, nil, w = 4 },
    { "Saúdo a sua Noturnália, nascida da liberdade dos Renegados.", "hallowsend undead", "selfundead npc", nil, w = 4 },
    { "Honra à liberdade que a Noturnália celebra.", "hallowsend", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "À liberdade arrancada ao Flagelo.", "hallowsend", nil, nil, w = 4 },
    { "Que cada jugo termine como terminou o nosso.", "hallowsend selfundead", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Guarde-se das travessuras, e até breve.", "hallowsend", nil, nil, w = 4 },
    { "Desejo-lhe uma Noturnália sem sobressaltos.", "hallowsend", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Gesto assim vale mais que qualquer gostosura.", "hallowsend", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, love
add("noble", MEET, "acts", {
    { "dedica a {target} uma vênia de cortesia à moda da festa", "love", nil, "body head", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que estes dias de afeto {o|a} encontrem bem.", "love", nil, nil, w = 4 },
    { "Há ternura no ar das grandes cidades.", "love", nil, nil, w = 4 },
    { "Até os guardas parecem mais gentis nesta festa.", "love", nil, nil, w = 4 },
    { "Que não lhe falte quem lhe queira bem.", "love", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Às amizades, que também são amor.", "love", nil, nil, w = 4 },
    { "Aos afetos que o tempo não desgasta.", "love", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que leve consigo a estima de quem aqui fica.", "love", nil, nil, w = 4 },
    { "Até breve. Cuide de quem lhe é caro.", "love", "npc", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Sua bondade diz muito do que anda no ar.", "love", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, children
add("noble", MEET, "acts", {
    { "leva a mão ao peito e saúda {target} em nome dos órfãos", "children", nil, "hand", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que a Semana das Crianças nos torne mais pacientes.", "children", nil, nil, w = 4 },
    { "Uma criança órfã também merece sonhar.", "children", nil, nil, w = 4 },
    { "Nestes dias, o exemplo vale mais que a espada.", "children", nil, nil, w = 4 },
    { "As Matriarcas fazem um trabalho digno de canções.", "children", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Às crianças sem lar, e a quem lhes abre a porta.", "children", nil, nil, w = 4 },
    { "Ao futuro, que ainda é pequeno.", "children", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que seus atos sejam dignos dos olhos de uma criança.", "children", nil, nil, w = 4 },
    { "Até breve. Que nenhum órfão lhe passe despercebido.", "children", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Grato|Grata]. Um gesto que eu contaria a uma criança.", "children", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, fireworks
add("noble", MEET, "acts", {
    { "aponta para o alto em honra dos fogos e saúda {target}", "fireworks", nil, "hand", w = 4 },
})
add("noble", MEET, "speech", {
    { "Azeroth comemora, e comemoro este encontro.", "fireworks", nil, nil, w = 4 },
    { "Que os fogos anunciem dias mais felizes.", "fireworks", nil, nil, w = 4 },
    { "Que belo tempo de festa e luzes para um encontro.", "fireworks", nil, nil, w = 4 },
    { "As capitais celebram. Alegra-me ver tal coisa.", "fireworks", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "À alegria que todos os povos entendem.", "fireworks", nil, nil, w = 4 },
    { "Que só o céu conheça estrondos como estes.", "fireworks", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que os fogos {o|a} acompanhem pelo caminho.", "fireworks", "npc", nil, w = 4 },
    { "Despeço-me. Que aprecie a celebração.", "fireworks", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Um gesto luminoso como os fogos.", "fireworks", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, noblegarden
add("noble", MEET, "acts", {
    { "apresenta a {target} um ovo imaginário com toda a cerimônia", "noblegarden", nil, "hand", w = 4 },
})
add("noble", MEET, "speech", {
    { "A Jardinova chega risonha. Que bom encontrá-{lo|la} nela.", "noblegarden", nil, nil, w = 4 },
    { "Que a Jardinova lhe renove o ânimo.", "noblegarden", nil, nil, w = 4 },
    { "A terra celebra a vida, e eu com ela.", "noblegarden", "selfundead", nil, w = 4 },
    { "Que a sua busca pelos ovos seja afortunada.", "noblegarden", "npc", nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "À vida que recomeça.", "noblegarden", nil, nil, w = 4 },
    { "À Jardinova, e à paciência de quem procura.", "noblegarden", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que encontre o que procura, seja ovo ou destino.", "noblegarden", nil, nil, w = 4 },
    { "Até breve, e uma feliz Jardinova.", "noblegarden", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Grato|Grata]. Raro achado, como o melhor ovo da Jardinova.", "noblegarden", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, lunar
add("noble", MEET, "acts", {
    { "inclina a cabeça para {target} à maneira de quem honra um ancião", "lunar", nil, "head", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que a sabedoria dos anciãos {o|a} guie.", "lunar", nil, nil, w = 4 },
    { "O Festival da Lua nos reúne em boa hora.", "lunar", nil, nil, w = 4 },
    { "Honremos os que viveram antes de nós.", "lunar", nil, nil, w = 4 },
    { "Que a lua vele por seus passos.", "lunar", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Aos anciãos e à memória que guardam.", "lunar", nil, nil, w = 4 },
    { "Ao triunfo sobre o antigo mal.", "lunar", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que a experiência dos antigos {o|a} acompanhe.", "lunar", nil, nil, w = 4 },
    { "Até breve. Ouça os anciãos, se puder.", "lunar", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Os anciãos aprovariam tal gesto.", "lunar", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, harvest
add("noble", MEET, "acts", {
    { "abaixa os olhos em memória dos caídos e saúda {target}", "harvest", nil, "eyes head", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que a memória dos heróis esteja conosco.", "harvest", nil, nil, w = 4 },
    { "Saudações neste Festival da Colheita.", "harvest", nil, nil, w = 4 },
    { "A mesa dos caídos pede um instante de respeito.", "harvest", nil, nil, w = 4 },
    { "Lembremos quem deu a vida para que outros seguissem.", "harvest", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Aos heróis caídos. Que não sejam esquecidos.", "harvest", nil, nil, w = 4 },
    { "A quem deu tudo por amigos e aliados.", "harvest", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que os nomes que ama jamais se apaguem.", "harvest", nil, nil, w = 4 },
    { "Vá em paz, e lembre-se dos que tombaram.", "harvest", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Grato|Grata]. O Festival da Colheita ensina a não esquecer quem ajuda.", "harvest", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, darkmoon
add("noble", MEET, "acts", {
    { "imita o floreio de um saltimbanco ao saudar {target}", "darkmoon", nil, "hand", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que a Feira de Negraluna lhe reserve boas surpresas.", "darkmoon", nil, nil, w = 4 },
    { "Veja só: a trupe de Silas Negraluna trouxe maravilhas.", "darkmoon", nil, nil, w = 4 },
    { "Que a sorte lhe sorria nos jogos da Feira.", "darkmoon", "npc", nil, w = 4 },
    { "Há prodígios na Feira que merecem ser vistos.", "darkmoon", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "À boa fortuna, venha de que carta vier.", "darkmoon", nil, nil, w = 4 },
    { "Aos saltimbancos, que levam assombro pelo mundo.", "darkmoon", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que os presságios do Sayge lhe sejam gentis.", "darkmoon", nil, nil, w = 4 },
    { "Até breve. Que nos vejamos entre as maravilhas da Feira.", "darkmoon", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Nem a Feira oferece prêmio tão bom.", "darkmoon", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, winterveil
add("mysterious", MEET, "acts", {
    { "leva um dedo aos lábios como quem guarda um presente e saúda {target}", "winterveil", nil, "hand", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Há embrulhos que é melhor não sacudir.", "winterveil", nil, nil, w = 4 },
    { "O Papai Inverno sabe demais. Isso nunca lhe ocorreu?", "winterveil", nil, nil, w = 4 },
    { "Véu de Inverno. Até os segredos vêm embrulhados.", "winterveil", nil, nil, w = 4 },
    { "Repare nos bonecos de neve. Alguns parecem reparar de volta.", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Ao que se esconde sob o papel de presente.", "winterveil", nil, nil, w = 4 },
    { "Ao Véu de Inverno, e ao que o véu cobre.", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Desembrulhe os seus presentes devagar.", "winterveil", "npc", nil, w = 4 },
    { "Que o Véu de Inverno guarde os seus segredos.", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Certos presentes não cabem em embrulho.", "winterveil", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, midsummer
add("mysterious", MEET, "acts", {
    { "desenha no ar uma língua de fogo ao saudar {target}", "midsummer", nil, "hand", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "As chamas do Solstício contam coisas a quem sabe olhar.", "midsummer", nil, nil, w = 4 },
    { "Toda fogueira deixa sombras maiores que ela.", "midsummer", nil, nil, w = 4 },
    { "Festival do Fogo. Há quem queime mais que lenha.", "midsummer", nil, nil, w = 4 },
    { "Quem guarda as fogueiras vê tudo o que passa.", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Ao que o fogo revela.", "midsummer", nil, nil, w = 4 },
    { "À chama, que não guarda segredo de ninguém.", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Não olhe tempo demais para as brasas.", "midsummer", nil, nil, w = 4 },
    { "Que o Solstício lhe mostre apenas o que deseja ver.", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Isso não vira cinza na minha memória.", "midsummer", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, hallowsend
add("mysterious", MEET, "acts", {
    { "saúda {target} por trás dos dedos abertos como uma máscara", "hallowsend", nil, "hand face", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Na Noturnália, nem toda máscara sai.", "hallowsend", nil, nil, w = 4 },
    { "A nossa festa. Os outros só a tomam emprestada.", "hallowsend selfundead", nil, nil, w = 4 },
    { "Gostosura ou travessura. Cuidado com o que escolher.", "hallowsend", "npc", nil, w = 4 },
    { "A Noturnália lembra correntes que se partiram.", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Às correntes partidas. Nós sabemos quais.", "hallowsend selfundead", nil, nil, w = 4 },
    { "Ao que sorri dentro da abóbora.", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Se o cavaleiro chamar, não responda.", "hallowsend", nil, nil, w = 4 },
    { "Conte as abóboras ao sair. Depois conte de novo.", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Na Noturnália eu não esqueço quem dispensa a travessura.", "hallowsend", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, love
add("mysterious", MEET, "acts", {
    { "cumprimenta {target} com o ar de quem esconde um bilhete", "love", nil, "hand", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Há algo no ar, e ninguém confessa quem pôs.", "love", nil, nil, w = 4 },
    { "Muitos presentes mudam de mão. Poucos dizem a verdade.", "love", nil, nil, w = 4 },
    { "O Amor Está No Ar. Observo de longe, por prudência.", "love", nil, nil, w = 4 },
    { "Até os guardas escondem bilhetes. Eu não vi nada.", "love", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Aos afetos que ninguém declara.", "love", nil, nil, w = 4 },
    { "Ao que se oferece sem assinar.", "love", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Desconfie de admiradores sem rosto.", "love", "npc", nil, w = 4 },
    { "Que o segredo do seu coração continue seu.", "love", "npc", nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Há dívidas mais fundas que as do coração.", "love", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, children
add("mysterious", MEET, "acts", {
    { "faz surgir e sumir os dedos como num truque infantil para {target}", "children", nil, "hand", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "As crianças enxergam o que escondemos.", "children", nil, nil, w = 4 },
    { "Um órfão guarda mais segredos que um espião.", "children", nil, nil, w = 4 },
    { "Semana das Crianças. Alguém pequeno sempre está ouvindo.", "children", nil, nil, w = 4 },
    { "Todos já fomos pequenos o bastante para ouvir segredos.", "children", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Aos pequenos, que nos observam.", "children", nil, nil, w = 4 },
    { "Às histórias que só se contam às crianças.", "children", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Cuidado com o que diz perto de ouvidos miúdos.", "children", nil, nil, w = 4 },
    { "Que nenhuma criança adivinhe os seus segredos.", "children", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Até uma criança notaria esse gesto.", "children", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, fireworks
add("mysterious", MEET, "acts", {
    { "fecha e abre a mão como num estouro silencioso para {target}", "fireworks", nil, "hand", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Entre um estouro e outro, dizem-se coisas interessantes.", "fireworks", nil, nil, w = 4 },
    { "Com tantos fogos, quem vigia as sombras?", "fireworks", nil, nil, w = 4 },
    { "Quando Azeroth olha para o alto, convém olhar em volta.", "fireworks", nil, nil, w = 4 },
    { "Celebração ruidosa. Conveniente para certos assuntos.", "fireworks", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Ao que passa despercebido enquanto tudo brilha.", "fireworks", nil, nil, w = 4 },
    { "Ao clarão, e ao escuro que vem depois.", "fireworks", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Em noite de fogos, o barulho esconde muita coisa.", "fireworks", nil, nil, w = 4 },
    { "Sumo antes do próximo clarão.", "fireworks", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Isso dura mais que um clarão.", "fireworks", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, noblegarden
add("mysterious", MEET, "acts", {
    { "indica a {target} um esconderijo com um olhar de lado", "noblegarden", nil, "eyes", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Todos escondem algo. Na Jardinova, chamam de ovo.", "noblegarden", nil, nil, w = 4 },
    { "O melhor esconderijo está sempre à vista.", "noblegarden", nil, nil, w = 4 },
    { "Jardinova. Sei de um ovo, mas não sei se digo.", "noblegarden", nil, nil, w = 4 },
    { "Quem procura ovo acha outras coisas.", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Ao que ainda não foi encontrado.", "noblegarden", nil, nil, w = 4 },
    { "À casca, e ao que ela cala.", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Olhe duas vezes onde já olhou.", "noblegarden", nil, nil, w = 4 },
    { "Se achar um ovo sem dono, não faça perguntas.", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Achei mais do que procurava.", "noblegarden", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, lunar
add("mysterious", MEET, "acts", {
    { "saúda {target} erguendo dois dedos em forma de lua crescente", "lunar", nil, "hand", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "A lua viu o mal antigo e não esqueceu.", "lunar", nil, nil, w = 4 },
    { "Os anciãos sabem o que não está escrito.", "lunar", nil, nil, w = 4 },
    { "Festival da Lua. Os antigos escutam melhor agora.", "lunar", nil, nil, w = 4 },
    { "Uma moeda da ancestralidade pesa mais do que parece.", "lunar", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Ao que os anciãos preferem calar.", "lunar", nil, nil, w = 4 },
    { "À lua, testemunha paciente.", "lunar", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Que a lua não conte por onde você anda.", "lunar", "npc", nil, w = 4 },
    { "Os anciãos aguardam. Eu também tenho quem me aguarde.", "lunar", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. A lua guardou esse gesto, e eu também.", "lunar", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, harvest
add("mysterious", MEET, "acts", {
    { "pousa dois dedos no peito pelos ausentes e saúda {target}", "harvest", nil, "hand", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "À mesa da Colheita há mais convidados do que se vê.", "harvest", nil, nil, w = 4 },
    { "Alguns nomes pedem para ser ditos nestes dias.", "harvest", nil, nil, w = 4 },
    { "Cada herói caído deixou uma história pela metade.", "harvest", nil, nil, w = 4 },
    { "Há cadeiras vazias que ninguém ousa mudar de lugar.", "harvest", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "A um nome que não direi.", "harvest", nil, nil, w = 4 },
    { "Aos ausentes, que ainda nos cobram.", "harvest", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Caminhe por quem já não caminha.", "harvest", "npc", nil, w = 4 },
    { "Guarde bem os seus mortos. Até outra hora.", "harvest", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Os caídos teriam notado.", "harvest", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, darkmoon
add("mysterious", MEET, "acts", {
    { "embaralha cartas invisíveis e oferece uma a {target}", "darkmoon", nil, "hand", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Sayge já sabia deste encontro. Ou diz que sabia.", "darkmoon", nil, nil, w = 4 },
    { "A Feira de Negraluna vende perguntas, não respostas.", "darkmoon", nil, nil, w = 4 },
    { "Silas Negraluna raramente mostra tudo o que trouxe.", "darkmoon", nil, nil, w = 4 },
    { "Há maravilhas na Feira que olham de volta.", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "À carta que ainda está virada.", "darkmoon", nil, nil, w = 4 },
    { "Ao próximo presságio, se for dos bons.", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Não pergunte ao vidente o que não quer ouvir.", "darkmoon", nil, nil, w = 4 },
    { "A Feira me chama. Ou alguma coisa nela.", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Nenhuma carta previu tamanha gentileza.", "darkmoon", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, winterveil
add("jovial", MEET, "acts", {
    { "sacode a pança imaginária de Papai Inverno para {target}", "winterveil", nil, "hand body", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Feliz Véu de Inverno! Me comportei o ano todo, juro!", "winterveil", nil, nil, w = 4 },
    { "Aceito presentes, abraços e desculpas, nesta ordem!", "winterveil", "npc", nil, w = 4 },
    { "Véu de Inverno! Até meu mau humor ganhou um laço!", "winterveil", nil, nil, w = 4 },
    { "Meu boneco de neve saiu a minha cara. Coitado!", "winterveil", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Aos presentes que ninguém vai querer devolver!", "winterveil", nil, nil, w = 4 },
    { "Ao Papai Inverno, que nunca esquece de mim. Eu acho!", "winterveil", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Feliz Véu de Inverno! Guarde o embrulho bonito!", "winterveil", nil, nil, w = 4 },
    { "Vou ensaiar minha cara de surpresa. Até!", "winterveil", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Nem precisei pedir ao Papai Inverno!", "winterveil", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, midsummer
add("jovial", MEET, "acts", {
    { "dança em volta de uma fogueira imaginária antes de saudar {target}", "midsummer", "mounted", "body", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Festival do Fogo! Minhas sobrancelhas que se cuidem!", "midsummer", nil, nil, w = 4 },
    { "Saltei a fogueira em pensamento. Foi lindo!", "midsummer", nil, nil, w = 4 },
    { "Solstício chegou! Alguém esconde minha capa das faíscas!", "midsummer", nil, nil, w = 4 },
    { "Fogueira boa é a que chamusca só os outros!", "midsummer", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Às fogueiras e às sobrancelhas sobreviventes!", "midsummer", nil, nil, w = 4 },
    { "Ao Solstício, que ninguém apague a festa!", "midsummer", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Se sentir cheiro de queimado, confira a capa!", "midsummer", nil, nil, w = 4 },
    { "Vou atrás das fogueiras. Só olhar, prometo!", "midsummer", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Fiquei mais [aceso|acesa] que fogueira de Solstício!", "midsummer", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, hallowsend
add("jovial", MEET, "acts", {
    { "dá um susto de brincadeira em {target}", "hallowsend", nil, "voice face", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Buu! Gostosura ou travessura?", "hallowsend", "npc", nil, w = 4 },
    { "Noturnália! A minha festa, e nem preciso de fantasia!", "hallowsend selfundead", nil, nil, w = 4 },
    { "Noturnália! Vou de [eu mesmo|eu mesma], que já é um sucesso!", "hallowsend selfundead", nil, nil, w = 4 },
    { "Noturnália! Quem tem travessura que se apresente!", "hallowsend", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Às gostosuras, e que a travessura erre de porta!", "hallowsend", nil, nil, w = 4 },
    { "À nossa liberdade, e sem Flagelo na festa!", "hallowsend selfundead", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Feliz Noturnália! Não aceite doce de nenhuma abóbora falante!", "hallowsend", nil, nil, w = 4 },
    { "Vou bater na porta de um estalajadeiro. Até!", "hallowsend", "innkeeper", nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Desta vez não apronto nada!", "hallowsend", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, love
add("jovial", MEET, "acts", {
    { "faz um coração com os dedos para {target}", "love", "npc", "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "O Amor Está No Ar! Deve ser por isso que espirrei!", "love", "selfundead", nil, w = 4 },
    { "O Amor Está No Ar, e eu aqui desviando!", "love", nil, nil, w = 4 },
    { "Ganho tanto presente amoroso... em sonho!", "love", nil, nil, w = 4 },
    { "Que festa! Até o meu reflexo anda me elogiando!", "love", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Ao amor, que sempre erra o endereço comigo!", "love", nil, nil, w = 4 },
    { "Aos corações partidos e remendados com fita!", "love", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Se receber flor demais, mande uma para cá!", "love", "npc", nil, w = 4 },
    { "Vou ali fingir que alguém me espera. Até!", "love", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Cuidado, que assim eu me apaixono!", "love", "npc", nil, w = 4 },
})
---------------------------------------------------------------- jovial, children
add("jovial", MEET, "acts", {
    { "faz uma careta de divertir criança para {target}", "children", nil, "face", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Semana das Crianças! Finalmente uma semana no meu nível!", "children", nil, nil, w = 4 },
    { "Se vir um herói por aí, avise que as crianças procuram!", "children", nil, nil, w = 4 },
    { "Criança pergunta cada coisa... e eu invento cada resposta!", "children", nil, nil, w = 4 },
    { "Vou treinar minha pose de [herói|heroína] para os órfãos.", "children", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "À criançada, que ainda ri das minhas piadas!", "children", nil, nil, w = 4 },
    { "Aos órfãos, os únicos que acreditam nas minhas façanhas!", "children", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Vou indo! [Herói|Heroína] de órfão não se atrasa!", "children", nil, nil, w = 4 },
    { "Se um guri perguntar, diga que sou incrível!", "children", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Vou contar às crianças, com exageros!", "children", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, fireworks
add("jovial", MEET, "acts", {
    { "imita um foguete subindo com o dedo diante de {target}", "fireworks", nil, "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Bum! Desculpa, ando treinando para os fogos!", "fireworks", nil, nil, w = 4 },
    { "Fogos a noite toda! Adeus, sono!", "fireworks night", "selfundead", nil, w = 4 },
    { "Azeroth em festa, e nem é por minha causa. Ainda!", "fireworks", nil, nil, w = 4 },
    { "Festa com fogos! Meus ouvidos já estão pedindo clemência!", "fireworks", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Aos foguetes, que sobem mais que a minha fama!", "fireworks", nil, nil, w = 4 },
    { "Que o estouro seja só lá no alto!", "fireworks", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Vou ver os fogos. Se eu ficar de boca aberta, ignore!", "fireworks", nil, nil, w = 4 },
    { "Até mais! Sumo num clarão, ou quase!", "fireworks", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Solto um foguete em sua homenagem!", "fireworks", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, noblegarden
add("jovial", MEET, "acts", {
    { "finge tirar um ovo da orelha e mostra a {target}", "noblegarden", nil, "hand", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Feliz Jardinova! Algum ovo no seu bolso? Só conferindo!", "noblegarden", "npc", nil, w = 4 },
    { "Procuro ovos e acho pedras. Sou um talento!", "noblegarden", nil, nil, w = 4 },
    { "Jardinova! Quem escondeu os ovos tem senso de humor!", "noblegarden", nil, nil, w = 4 },
    { "Jardinova! Que ninguém sente em cima de um ovo!", "noblegarden", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Aos ovos, que se escondem melhor que eu!", "noblegarden", nil, nil, w = 4 },
    { "À Jardinova, e a quem pisou no ovo sem querer!", "noblegarden", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Vou à caça! Os ovos que tremam!", "noblegarden", nil, nil, w = 4 },
    { "Boa caçada! O ovo maior é meu!", "noblegarden", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Valeu mais que um ovo recheado!", "noblegarden", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, lunar
add("jovial", MEET, "acts", {
    { "saúda {target} com a pose solene de um ancião", "lunar", nil, "body", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Festival da Lua! Hora de bajular os anciãos!", "lunar", "npc", nil, w = 4 },
    { "Um dia serei [ancião|anciã], e vão me dar razão!", "lunar", nil, nil, w = 4 },
    { "Lua, fogos e banquete! Os druidas sabem viver!", "lunar", nil, nil, w = 4 },
    { "Os anciãos contam a mesma história. Eu rio de novo!", "lunar", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Aos anciãos, e à paciência que têm comigo!", "lunar", nil, nil, w = 4 },
    { "À lua, que aguenta meus discursos sem reclamar!", "lunar", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Vou pedir bênção a um ancião. Vai que funciona!", "lunar", nil, nil, w = 4 },
    { "Feliz Festival da Lua! Cuidado com os foguetes!", "lunar", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Se eu fosse [ancião|anciã], isso valia uma moeda da ancestralidade!", "lunar", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, harvest
add("jovial", MEET, "acts", {
    { "ergue um brinde imaginário aos heróis e sorri para {target}", "harvest", nil, "hand face", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Festival da Colheita! Os heróis de antes gostavam de boa conversa.", "harvest", nil, nil, w = 4 },
    { "Nesta Colheita, conto as façanhas dos que se foram, sem cortar os tombos.", "harvest", nil, nil, w = 4 },
    { "Boa Colheita! Ter um amigo vivo por perto já vale o banquete!", "harvest", "selfundead undead", nil, w = 4 },
    { "Boa Colheita! Os ausentes ririam de ver a minha cara solene!", "harvest", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Aos heróis, que riam mais alto que nós!", "harvest", nil, nil, w = 4 },
    { "Aos que se foram e ainda nos fazem sorrir.", "harvest", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Até mais! Trate de continuar na minha lista dos vivos!", "harvest", "npc undead selfundead", nil, w = 4 },
    { "Boa Colheita! Lembre dos bons, e das piadas deles!", "harvest", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Coisa de herói, e dos que ainda falam!", "harvest", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, darkmoon
add("jovial", MEET, "acts", {
    { "faz malabarismo com nada e finge agradecer os aplausos diante de {target}", "darkmoon", nil, "hand body", w = 4 },
})
add("jovial", MEET, "speech", {
    { "A Feira de Negraluna chegou! Alguém segure minhas moedas!", "darkmoon", nil, nil, w = 4 },
    { "Sayge disse que eu teria sorte. Não disse quando!", "darkmoon", nil, nil, w = 4 },
    { "Vou ganhar todos os jogos! Na minha imaginação, já ganhei!", "darkmoon", nil, nil, w = 4 },
    { "Silas Negraluna devia me contratar como atração!", "darkmoon", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "À Feira, e ao prêmio que um dia sai!", "darkmoon", nil, nil, w = 4 },
    { "Ao Silas, e aos jogos que eu quase ganho!", "darkmoon", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Vou à Feira perder com estilo. Até!", "darkmoon", nil, nil, w = 4 },
    { "Se eu voltar sem um cobre, finja surpresa!", "darkmoon", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Prêmio melhor que o das barracas!", "darkmoon", nil, nil, w = 4 },
})

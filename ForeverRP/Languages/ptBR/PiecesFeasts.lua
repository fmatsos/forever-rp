local _, FRP = ...

-- Brazilian Portuguese (ptBR): pieces said while a feast of the game's calendar is on, written in the language.
-- Same format as PiecesSituation.lua; every piece needs the flag of its feast.

local P = FRP.PIECES.pt
local MEET = "greet friend"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- rustre, voiledhiver
add("rustre", MEET, "acts", {
    { "imita a risada gorda do Papai Inverno para {cible}", "voiledhiver", nil, "voix", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Feliz Véu de Inverno, e nada de cara amarrada.", "voiledhiver", nil, nil, w = 4 },
    { "O Papai Inverno já viu a sua lista? Se viu, tá {encrencado|encrencada}.", "voiledhiver", "pnj", nil, w = 4 },
    { "Véu de Inverno é bom: dá pra ser gentil e culpar a festa.", "voiledhiver", nil, nil, w = 4 },
    { "Cadê meu presente? Brincadeira. Mais ou menos.", "voiledhiver", "pnj", nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "Ao Véu de Inverno, e ao velho que traz os presentes!", "voiledhiver", nil, nil, w = 4 },
    { "Pelos bonecos de neve que perderam a cabeça.", "voiledhiver", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Bom Véu de Inverno. Se ganhar meia, não reclama.", "voiledhiver", "pnj tauren", nil, w = 4 },
    { "Tô indo atrás de um presente. Não espalha.", "voiledhiver", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Valeu. Melhor que muito presente de Véu de Inverno.", "voiledhiver", nil, nil, w = 4 },
})
---------------------------------------------------------------- rustre, solstice
add("rustre", MEET, "acts", {
    { "finge atiçar uma fogueira de Solstício ao saudar {cible}", "solstice", nil, "main", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Festival do Fogo! Até que enfim uma festa com coisa queimando.", "solstice", nil, nil, w = 4 },
    { "Se for pular fogueira, segura as calças.", "solstice", nil, nil, w = 4 },
    { "Essa fogueirada do Solstício me anima, viu?", "solstice", nil, nil, w = 4 },
    { "Solstício é assim: fogo alto e conversa mole.", "solstice", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "Às fogueiras, e que ninguém caia dentro!", "solstice", nil, nil, w = 4 },
    { "Ao Solstício! Que queime bonito.", "solstice", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Fica longe das brasas, hein. Falou.", "solstice", nil, nil, w = 4 },
    { "Vou ver quem tá alimentando as fogueiras. Fui.", "solstice", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Valeu. Acendeu meu humor feito fogueira de Solstício.", "solstice", nil, nil, w = 4 },
})
---------------------------------------------------------------- rustre, sanssaint
add("rustre", MEET, "acts", {
    { "faz uma careta de abóbora para {cible}", "sanssaint", nil, "mine", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Gostosura ou travessura? Escolhe logo.", "sanssaint", "pnj", nil, w = 4 },
    { "Noturnália chegou. A nossa festa, finalmente.", "sanssaint moimort", nil, nil, w = 4 },
    { "Noturnália: até os vivos querem parecer com a gente hoje em dia.", "sanssaint moimort", "mort", nil, w = 4 },
    { "Noturnália. Se vir um cavaleiro sem cabeça, não puxa papo.", "sanssaint", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "À liberdade dos Renegados! Essa é nossa.", "sanssaint moimort", nil, nil, w = 4 },
    { "À Noturnália, e a quem sabe aprontar!", "sanssaint", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Cuidado com as travessuras. Falou.", "sanssaint", nil, nil, w = 4 },
    { "Vê se não perde a cabeça nesta Noturnália.", "sanssaint", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Valeu. Isso foi gostosura, sem travessura nenhuma.", "sanssaint", nil, nil, w = 4 },
})
---------------------------------------------------------------- rustre, amour
add("rustre", MEET, "acts", {
    { "abana o ar perfumado com cara feia e acena para {cible}", "amour", nil, "main mine", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Tem um cheiro no ar. Não fui eu.", "amour", nil, nil, w = 4 },
    { "O Amor Está No Ar. Tô tentando não respirar.", "amour", "moimort", nil, w = 4 },
    { "Essa festa do amor deixa até guarda de olho mole.", "amour", nil, nil, w = 4 },
    { "Se vier com bombom, eu aceito. Só o bombom.", "amour", "moimort pnj", nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "Ao amor, essa doença sem remédio!", "amour", nil, nil, w = 4 },
    { "A quem levou um fora e segue de pé.", "amour", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Se cuida, que o amor anda solto e morde.", "amour", nil, nil, w = 4 },
    { "Vou antes que me entreguem uma florzinha.", "amour", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Valeu. Não vou dizer que te amo, mas quase.", "amour", "pnj", nil, w = 4 },
})
---------------------------------------------------------------- rustre, enfants
add("rustre", MEET, "acts", {
    { "finge ser um bicho brabo de brincadeira diante de {cible}", "enfants", "monte", "corps mine", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Semana das Crianças. Esconde o que quebra.", "enfants", nil, nil, w = 4 },
    { "Essa gurizada faz mais pergunta que interrogatório.", "enfants", nil, nil, w = 4 },
    { "Criança órfã merece herói. Na falta, serve a gente.", "enfants", nil, nil, w = 4 },
    { "Se um pirralho perguntar, eu nunca fugi de briga.", "enfants", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "Aos órfãos, que são mais duros que muito soldado.", "enfants", nil, nil, w = 4 },
    { "À gurizada, e a quem aguenta o pique dela!", "enfants", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Se vir um órfão, trata bem. É ordem.", "enfants", nil, nil, w = 4 },
    { "Vou indo, antes que me peçam uma história.", "enfants", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Valeu. Você tem paciência até comigo.", "enfants", nil, nil, w = 4 },
})
---------------------------------------------------------------- rustre, artifices
add("rustre", MEET, "acts", {
    { "imita um estouro de foguete ao avistar {cible}", "artifices", nil, "voix", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Fogos! Barulho bom é barulho sem pancada.", "artifices", nil, nil, w = 4 },
    { "Nem adianta cochichar, os foguetes ganham.", "artifices soir", nil, nil, w = 4 },
    { "Essa festa de fogos é a minha cara: faz estrondo.", "artifices", nil, nil, w = 4 },
    { "Azeroth comemorando. Bora aproveitar antes que passe.", "artifices", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "A tudo que estoura sem machucar ninguém!", "artifices", nil, nil, w = 4 },
    { "Um gole por foguete, e haja goela.", "artifices", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Olho no céu, que o próximo vem aí. Falou.", "artifices soir", nil, nil, w = 4 },
    { "Vou procurar um lugar bom pra ver os fogos.", "artifices", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Valeu! Você merecia um foguete só seu.", "artifices", nil, nil, w = 4 },
})
---------------------------------------------------------------- rustre, jardin
add("rustre", MEET, "acts", {
    { "olha atrás de {cible} como quem procura um ovo escondido", "jardin", nil, "yeux tete", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Jardinova. Cuidado onde pisa, pode ter ovo.", "jardin", nil, nil, w = 4 },
    { "Você não tá escondendo ovo aí, tá?", "jardin", "pnj", nil, w = 4 },
    { "Marmanjo catando ovo. E eu achando graça.", "jardin", nil, nil, w = 4 },
    { "Jardinova chegou. Quem achar mais ovo se gaba.", "jardin", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "À Jardinova, e aos ovos que ninguém achou!", "jardin", nil, nil, w = 4 },
    { "Um brinde a quem esconde bem. Cambada de malandro.", "jardin", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Se achar um ovo, guarda um pra mim.", "jardin", "pnj", nil, w = 4 },
    { "Vou caçar ovo. Pode rir.", "jardin", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Valeu. Melhor que achar ovo recheado.", "jardin", nil, nil, w = 4 },
})
---------------------------------------------------------------- rustre, lunaire
add("rustre", MEET, "acts", {
    { "bate no peito em honra dos anciãos e saúda {cible}", "lunaire", nil, "main", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Festival da Lua. Trata bem os velhos, que um dia é você.", "lunaire", nil, nil, w = 4 },
    { "Os anciãos têm causo pra dar e vender.", "lunaire", nil, nil, w = 4 },
    { "Lua em festa e foguete estourando. Bom demais.", "lunaire", nil, nil, w = 4 },
    { "Na Clareira da Lua os druidas devem andar numa animação só.", "lunaire", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "Aos anciãos, que já erraram antes da gente!", "lunaire", nil, nil, w = 4 },
    { "Ao Festival da Lua, e a quem chega à idade de ser honrado!", "lunaire", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Vou ouvir conselho de velho. Se eu aguentar.", "lunaire", nil, nil, w = 4 },
    { "Bom Festival da Lua. Respeita os anciãos, hein.", "lunaire", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Valeu. Você ainda vai dar {um bom ancião|uma boa anciã}.", "lunaire", nil, nil, w = 4 },
})
---------------------------------------------------------------- rustre, moissons
add("rustre", MEET, "acts", {
    { "bate o punho no peito pelos caídos e saúda {cible}", "moissons", nil, "main", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Festival da Colheita. Come por quem não pode mais.", "moissons", "moimort mort", nil, w = 4 },
    { "Época de lembrar dos nossos que ficaram no caminho.", "moissons", nil, nil, w = 4 },
    { "Mesa posta pros heróis. Coisa justa.", "moissons", nil, nil, w = 4 },
    { "Cada um tem um nome pra lembrar nesta Colheita.", "moissons", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "Aos que caíram pra gente ficar de pé.", "moissons", nil, nil, w = 4 },
    { "Aos heróis da mesa vazia.", "moissons", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Vai, e lembra de quem merece.", "moissons", nil, nil, w = 4 },
    { "Boa Colheita. Não deixa nome nenhum se perder.", "moissons", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Valeu. Quem ajuda amigo merece lugar na mesa.", "moissons", nil, nil, w = 4 },
})
---------------------------------------------------------------- rustre, sombrelune
add("rustre", MEET, "acts", {
    { "finge ler a sorte na palma da própria mão diante de {cible}", "sombrelune", nil, "main yeux", w = 4 },
})
add("rustre", MEET, "speech", {
    { "A Feira de Negraluna chegou. Esconde as moedas.", "sombrelune", nil, nil, w = 4 },
    { "Já ouviu o que o Sayge anda prevendo? Eu nem quero saber.", "sombrelune", nil, nil, w = 4 },
    { "Feira na área: jogo, barulho e bolso vazio.", "sombrelune", nil, nil, w = 4 },
    { "Silas Negraluna sabe tirar dinheiro com um sorriso.", "sombrelune", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "À Feira, e à sorte que me deve!", "sombrelune", nil, nil, w = 4 },
    { "Um brinde ao Sayge. Que erre tudo de ruim.", "sombrelune", nil, nil, w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Vou tentar a sorte nos jogos. Reza por mim.", "sombrelune", nil, nil, w = 4 },
    { "Se o vidente perguntar, você não me viu.", "sombrelune", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Valeu. Nem na Feira se ganha coisa assim.", "sombrelune", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, voiledhiver
add("noble", MEET, "acts", {
    { "leva a mão ao peito e deseja a {cible} um bom Véu de Inverno", "voiledhiver", nil, "main voix", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que o Véu de Inverno lhe traga paz.", "voiledhiver", nil, nil, w = 4 },
    { "É um prazer encontrar-{o|a} nesta época de alegria.", "voiledhiver", nil, nil, w = 4 },
    { "O Papai Inverno visita as cidades, e os ânimos se abrandam.", "voiledhiver", nil, nil, w = 4 },
    { "Que não falte a ninguém um lugar à mesa neste Véu de Inverno.", "voiledhiver", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Ao Véu de Inverno, e aos que partilham o que têm.", "voiledhiver", nil, nil, w = 4 },
    { "Que a generosidade desta festa dure além dela.", "voiledhiver", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Desejo-lhe um sereno Véu de Inverno.", "voiledhiver", nil, nil, w = 4 },
    { "Que um bom presente lhe chegue às mãos. Até breve.", "voiledhiver", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "Sua gentileza honra o Véu de Inverno. [Obrigado|Obrigada].", "voiledhiver", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, solstice
add("noble", MEET, "acts", {
    { "ergue a mão como quem leva uma tocha de Solstício e saúda {cible}", "solstice", nil, "main", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que as fogueiras do Solstício iluminem seus passos.", "solstice", nil, nil, w = 4 },
    { "Bem-vindo seja o Festival do Fogo.", "solstice", nil, nil, w = 4 },
    { "É tempo de celebrar, e as chamas nos convidam.", "solstice", nil, nil, w = 4 },
    { "Que a chama do Solstício lhe seja propícia.", "solstice", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Ao fogo que reúne os povos.", "solstice", nil, nil, w = 4 },
    { "À estação ardente e a quem a celebra.", "solstice", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que nenhuma sombra {o|a} alcance neste Solstício.", "solstice", nil, nil, w = 4 },
    { "Despeço-me, e desejo-lhe um luminoso Festival do Fogo.", "solstice", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Grato|Grata]. Seu gesto brilha como as fogueiras do Solstício.", "solstice", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, sanssaint
add("noble", MEET, "acts", {
    { "saúda {cible} como quem ergue uma lanterna de abóbora", "sanssaint", nil, "main", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que a Noturnália lhe seja leve.", "sanssaint", nil, nil, w = 4 },
    { "Noturnália: a época em que o meu povo lembra que é livre.", "sanssaint moimort", nil, nil, w = 4 },
    { "Saúdo a sua Noturnália, nascida da liberdade dos Renegados.", "sanssaint mort", "moimort pnj", nil, w = 4 },
    { "Honra à liberdade que a Noturnália celebra.", "sanssaint", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "À liberdade arrancada ao Flagelo.", "sanssaint", nil, nil, w = 4 },
    { "Que cada jugo termine como terminou o nosso.", "sanssaint moimort", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Guarde-se das travessuras, e até breve.", "sanssaint", nil, nil, w = 4 },
    { "Desejo-lhe uma Noturnália sem sobressaltos.", "sanssaint", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Gesto assim vale mais que qualquer gostosura.", "sanssaint", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, amour
add("noble", MEET, "acts", {
    { "dedica a {cible} uma vênia de cortesia à moda da festa", "amour", nil, "corps tete", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que estes dias de afeto {o|a} encontrem bem.", "amour", nil, nil, w = 4 },
    { "Há ternura no ar das grandes cidades.", "amour", nil, nil, w = 4 },
    { "Até os guardas parecem mais gentis nesta festa.", "amour", nil, nil, w = 4 },
    { "Que não lhe falte quem lhe queira bem.", "amour", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Às amizades, que também são amor.", "amour", nil, nil, w = 4 },
    { "Aos afetos que o tempo não desgasta.", "amour", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que leve consigo a estima de quem aqui fica.", "amour", nil, nil, w = 4 },
    { "Até breve. Cuide de quem lhe é caro.", "amour", "pnj", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Sua bondade diz muito do que anda no ar.", "amour", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, enfants
add("noble", MEET, "acts", {
    { "leva a mão ao peito e saúda {cible} em nome dos órfãos", "enfants", nil, "main", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que a Semana das Crianças nos torne mais pacientes.", "enfants", nil, nil, w = 4 },
    { "Uma criança órfã também merece sonhar.", "enfants", nil, nil, w = 4 },
    { "Nestes dias, o exemplo vale mais que a espada.", "enfants", nil, nil, w = 4 },
    { "As Matriarcas fazem um trabalho digno de canções.", "enfants", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Às crianças sem lar, e a quem lhes abre a porta.", "enfants", nil, nil, w = 4 },
    { "Ao futuro, que ainda é pequeno.", "enfants", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que seus atos sejam dignos dos olhos de uma criança.", "enfants", nil, nil, w = 4 },
    { "Até breve. Que nenhum órfão lhe passe despercebido.", "enfants", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Grato|Grata]. Um gesto que eu contaria a uma criança.", "enfants", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, artifices
add("noble", MEET, "acts", {
    { "aponta para o alto em honra dos fogos e saúda {cible}", "artifices", nil, "main", w = 4 },
})
add("noble", MEET, "speech", {
    { "Azeroth comemora, e comemoro este encontro.", "artifices", nil, nil, w = 4 },
    { "Que os fogos anunciem dias mais felizes.", "artifices", nil, nil, w = 4 },
    { "Que belo tempo de festa e luzes para um encontro.", "artifices", nil, nil, w = 4 },
    { "As capitais celebram. Alegra-me ver tal coisa.", "artifices", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "À alegria que todos os povos entendem.", "artifices", nil, nil, w = 4 },
    { "Que só o céu conheça estrondos como estes.", "artifices", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que os fogos {o|a} acompanhem pelo caminho.", "artifices", "pnj", nil, w = 4 },
    { "Despeço-me. Que aprecie a celebração.", "artifices", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Um gesto luminoso como os fogos.", "artifices", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, jardin
add("noble", MEET, "acts", {
    { "apresenta a {cible} um ovo imaginário com toda a cerimônia", "jardin", nil, "main", w = 4 },
})
add("noble", MEET, "speech", {
    { "A Jardinova chega risonha. Que bom encontrar-{o|a} nela.", "jardin", nil, nil, w = 4 },
    { "Que a Jardinova lhe renove o ânimo.", "jardin", nil, nil, w = 4 },
    { "A terra celebra a vida, e eu com ela.", "jardin", "moimort", nil, w = 4 },
    { "Que a sua busca pelos ovos seja afortunada.", "jardin", "pnj", nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "À vida que recomeça.", "jardin", nil, nil, w = 4 },
    { "À Jardinova, e à paciência de quem procura.", "jardin", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que encontre o que procura, seja ovo ou destino.", "jardin", nil, nil, w = 4 },
    { "Até breve, e uma feliz Jardinova.", "jardin", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Grato|Grata]. Raro achado, como o melhor ovo da Jardinova.", "jardin", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, lunaire
add("noble", MEET, "acts", {
    { "inclina a cabeça para {cible} à maneira de quem honra um ancião", "lunaire", nil, "tete", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que a sabedoria dos anciãos {o|a} guie.", "lunaire", nil, nil, w = 4 },
    { "O Festival da Lua nos reúne em boa hora.", "lunaire", nil, nil, w = 4 },
    { "Honremos os que viveram antes de nós.", "lunaire", nil, nil, w = 4 },
    { "Que a lua vele por seus passos.", "lunaire", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Aos anciãos e à memória que guardam.", "lunaire", nil, nil, w = 4 },
    { "Ao triunfo sobre o antigo mal.", "lunaire", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que a experiência dos antigos {o|a} acompanhe.", "lunaire", nil, nil, w = 4 },
    { "Até breve. Ouça os anciãos, se puder.", "lunaire", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Os anciãos aprovariam tal gesto.", "lunaire", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, moissons
add("noble", MEET, "acts", {
    { "abaixa os olhos em memória dos caídos e saúda {cible}", "moissons", nil, "yeux tete", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que a memória dos heróis esteja conosco.", "moissons", nil, nil, w = 4 },
    { "Saudações neste Festival da Colheita.", "moissons", nil, nil, w = 4 },
    { "A mesa dos caídos pede um instante de respeito.", "moissons", nil, nil, w = 4 },
    { "Lembremos quem deu a vida para que outros seguissem.", "moissons", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "Aos heróis caídos. Que não sejam esquecidos.", "moissons", nil, nil, w = 4 },
    { "A quem deu tudo por amigos e aliados.", "moissons", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que os nomes que ama jamais se apaguem.", "moissons", nil, nil, w = 4 },
    { "Vá em paz, e lembre-se dos que tombaram.", "moissons", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Grato|Grata]. O Festival da Colheita ensina a não esquecer quem ajuda.", "moissons", nil, nil, w = 4 },
})
---------------------------------------------------------------- noble, sombrelune
add("noble", MEET, "acts", {
    { "imita o floreio de um saltimbanco ao saudar {cible}", "sombrelune", nil, "main", w = 4 },
})
add("noble", MEET, "speech", {
    { "Que a Feira de Negraluna lhe reserve boas surpresas.", "sombrelune", nil, nil, w = 4 },
    { "Veja só: a trupe de Silas Negraluna trouxe maravilhas.", "sombrelune", nil, nil, w = 4 },
    { "Que a sorte lhe sorria nos jogos da Feira.", "sombrelune", "pnj", nil, w = 4 },
    { "Há prodígios na Feira que merecem ser vistos.", "sombrelune", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "À boa fortuna, venha de que carta vier.", "sombrelune", nil, nil, w = 4 },
    { "Aos saltimbancos, que levam assombro pelo mundo.", "sombrelune", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "Que os presságios do Sayge lhe sejam gentis.", "sombrelune", nil, nil, w = 4 },
    { "Até breve. Que nos vejamos entre as maravilhas da Feira.", "sombrelune", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Nem a Feira oferece prêmio tão bom.", "sombrelune", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, voiledhiver
add("mysterious", MEET, "acts", {
    { "leva um dedo aos lábios como quem guarda um presente e saúda {cible}", "voiledhiver", nil, "main", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Há embrulhos que é melhor não sacudir.", "voiledhiver", nil, nil, w = 4 },
    { "O Papai Inverno sabe demais. Isso nunca lhe ocorreu?", "voiledhiver", nil, nil, w = 4 },
    { "Véu de Inverno. Até os segredos vêm embrulhados.", "voiledhiver", nil, nil, w = 4 },
    { "Repare nos bonecos de neve. Alguns parecem reparar de volta.", "voiledhiver", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Ao que se esconde sob o papel de presente.", "voiledhiver", nil, nil, w = 4 },
    { "Ao Véu de Inverno, e ao que o véu cobre.", "voiledhiver", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Desembrulhe os seus presentes devagar.", "voiledhiver", "pnj", nil, w = 4 },
    { "Que o Véu de Inverno guarde os seus segredos.", "voiledhiver", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Certos presentes não cabem em embrulho.", "voiledhiver", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, solstice
add("mysterious", MEET, "acts", {
    { "desenha no ar uma língua de fogo ao saudar {cible}", "solstice", nil, "main", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "As chamas do Solstício contam coisas a quem sabe olhar.", "solstice", nil, nil, w = 4 },
    { "Toda fogueira deixa sombras maiores que ela.", "solstice", nil, nil, w = 4 },
    { "Festival do Fogo. Há quem queime mais que lenha.", "solstice", nil, nil, w = 4 },
    { "Quem guarda as fogueiras vê tudo o que passa.", "solstice", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Ao que o fogo revela.", "solstice", nil, nil, w = 4 },
    { "À chama, que não guarda segredo de ninguém.", "solstice", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Não olhe tempo demais para as brasas.", "solstice", nil, nil, w = 4 },
    { "Que o Solstício lhe mostre apenas o que deseja ver.", "solstice", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Isso não vira cinza na minha memória.", "solstice", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, sanssaint
add("mysterious", MEET, "acts", {
    { "saúda {cible} por trás dos dedos abertos como uma máscara", "sanssaint", nil, "main mine", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Na Noturnália, nem toda máscara sai.", "sanssaint", nil, nil, w = 4 },
    { "A nossa festa. Os outros só a tomam emprestada.", "sanssaint moimort", nil, nil, w = 4 },
    { "Gostosura ou travessura. Cuidado com o que escolher.", "sanssaint", "pnj", nil, w = 4 },
    { "A Noturnália lembra correntes que se partiram.", "sanssaint", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Às correntes partidas. Nós sabemos quais.", "sanssaint moimort", nil, nil, w = 4 },
    { "Ao que sorri dentro da abóbora.", "sanssaint", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Se o cavaleiro chamar, não responda.", "sanssaint", nil, nil, w = 4 },
    { "Conte as abóboras ao sair. Depois conte de novo.", "sanssaint", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Na Noturnália eu não esqueço quem dispensa a travessura.", "sanssaint", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, amour
add("mysterious", MEET, "acts", {
    { "cumprimenta {cible} com o ar de quem esconde um bilhete", "amour", nil, "main", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Há algo no ar, e ninguém confessa quem pôs.", "amour", nil, nil, w = 4 },
    { "Muitos presentes mudam de mão. Poucos dizem a verdade.", "amour", nil, nil, w = 4 },
    { "O Amor Está No Ar. Observo de longe, por prudência.", "amour", nil, nil, w = 4 },
    { "Até os guardas escondem bilhetes. Eu não vi nada.", "amour", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Aos afetos que ninguém declara.", "amour", nil, nil, w = 4 },
    { "Ao que se oferece sem assinar.", "amour", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Desconfie de admiradores sem rosto.", "amour", "pnj", nil, w = 4 },
    { "Que o segredo do seu coração continue seu.", "amour", "pnj", nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Há dívidas mais fundas que as do coração.", "amour", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, enfants
add("mysterious", MEET, "acts", {
    { "faz surgir e sumir os dedos como num truque infantil para {cible}", "enfants", nil, "main", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "As crianças enxergam o que escondemos.", "enfants", nil, nil, w = 4 },
    { "Um órfão guarda mais segredos que um espião.", "enfants", nil, nil, w = 4 },
    { "Semana das Crianças. Alguém pequeno sempre está ouvindo.", "enfants", nil, nil, w = 4 },
    { "Todos já fomos pequenos o bastante para ouvir segredos.", "enfants", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Aos pequenos, que nos observam.", "enfants", nil, nil, w = 4 },
    { "Às histórias que só se contam às crianças.", "enfants", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Cuidado com o que diz perto de ouvidos miúdos.", "enfants", nil, nil, w = 4 },
    { "Que nenhuma criança adivinhe os seus segredos.", "enfants", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Até uma criança notaria esse gesto.", "enfants", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, artifices
add("mysterious", MEET, "acts", {
    { "fecha e abre a mão como num estouro silencioso para {cible}", "artifices", nil, "main", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Entre um estouro e outro, dizem-se coisas interessantes.", "artifices", nil, nil, w = 4 },
    { "Com tantos fogos, quem vigia as sombras?", "artifices", nil, nil, w = 4 },
    { "Quando Azeroth olha para o alto, convém olhar em volta.", "artifices", nil, nil, w = 4 },
    { "Celebração ruidosa. Conveniente para certos assuntos.", "artifices", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Ao que passa despercebido enquanto tudo brilha.", "artifices", nil, nil, w = 4 },
    { "Ao clarão, e ao escuro que vem depois.", "artifices", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Em noite de fogos, o barulho esconde muita coisa.", "artifices", nil, nil, w = 4 },
    { "Sumo antes do próximo clarão.", "artifices", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Isso dura mais que um clarão.", "artifices", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, jardin
add("mysterious", MEET, "acts", {
    { "indica a {cible} um esconderijo com um olhar de lado", "jardin", nil, "yeux", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Todos escondem algo. Na Jardinova, chamam de ovo.", "jardin", nil, nil, w = 4 },
    { "O melhor esconderijo está sempre à vista.", "jardin", nil, nil, w = 4 },
    { "Jardinova. Sei de um ovo, mas não sei se digo.", "jardin", nil, nil, w = 4 },
    { "Quem procura ovo acha outras coisas.", "jardin", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Ao que ainda não foi encontrado.", "jardin", nil, nil, w = 4 },
    { "À casca, e ao que ela cala.", "jardin", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Olhe duas vezes onde já olhou.", "jardin", nil, nil, w = 4 },
    { "Se achar um ovo sem dono, não faça perguntas.", "jardin", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Achei mais do que procurava.", "jardin", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, lunaire
add("mysterious", MEET, "acts", {
    { "saúda {cible} erguendo dois dedos em forma de lua crescente", "lunaire", nil, "main", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "A lua viu o mal antigo e não esqueceu.", "lunaire", nil, nil, w = 4 },
    { "Os anciãos sabem o que não está escrito.", "lunaire", nil, nil, w = 4 },
    { "Festival da Lua. Os antigos escutam melhor agora.", "lunaire", nil, nil, w = 4 },
    { "Uma moeda da ancestralidade pesa mais do que parece.", "lunaire", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "Ao que os anciãos preferem calar.", "lunaire", nil, nil, w = 4 },
    { "À lua, testemunha paciente.", "lunaire", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Que a lua não conte por onde anda.", "lunaire", "pnj", nil, w = 4 },
    { "Os anciãos aguardam. Eu também tenho quem me aguarde.", "lunaire", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. A lua guardou esse gesto, e eu também.", "lunaire", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, moissons
add("mysterious", MEET, "acts", {
    { "pousa dois dedos no peito pelos ausentes e saúda {cible}", "moissons", nil, "main", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "À mesa da Colheita há mais convidados do que se vê.", "moissons", nil, nil, w = 4 },
    { "Alguns nomes pedem para ser ditos nestes dias.", "moissons", nil, nil, w = 4 },
    { "Cada herói caído deixou uma história pela metade.", "moissons", nil, nil, w = 4 },
    { "Há cadeiras vazias que ninguém ousa mudar de lugar.", "moissons", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "A um nome que não direi.", "moissons", nil, nil, w = 4 },
    { "Aos ausentes, que ainda nos cobram.", "moissons", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Caminhe por quem já não caminha.", "moissons", "pnj", nil, w = 4 },
    { "Guarde bem os seus mortos. Até outra hora.", "moissons", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Os caídos teriam notado.", "moissons", nil, nil, w = 4 },
})
---------------------------------------------------------------- mysterious, sombrelune
add("mysterious", MEET, "acts", {
    { "embaralha cartas invisíveis e oferece uma a {cible}", "sombrelune", nil, "main", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Sayge já sabia deste encontro. Ou diz que sabia.", "sombrelune", nil, nil, w = 4 },
    { "A Feira de Negraluna vende perguntas, não respostas.", "sombrelune", nil, nil, w = 4 },
    { "Silas Negraluna raramente mostra tudo o que trouxe.", "sombrelune", nil, nil, w = 4 },
    { "Há maravilhas na Feira que olham de volta.", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "À carta que ainda está virada.", "sombrelune", nil, nil, w = 4 },
    { "Ao próximo presságio, se for dos bons.", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Não pergunte ao vidente o que não quer ouvir.", "sombrelune", nil, nil, w = 4 },
    { "A Feira me chama. Ou alguma coisa nela.", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "[Obrigado|Obrigada]. Nenhuma carta previu tamanha gentileza.", "sombrelune", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, voiledhiver
add("jovial", MEET, "acts", {
    { "sacode a pança imaginária de Papai Inverno para {cible}", "voiledhiver", nil, "main corps", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Feliz Véu de Inverno! Me comportei o ano todo, juro!", "voiledhiver", nil, nil, w = 4 },
    { "Aceito presentes, abraços e desculpas, nesta ordem!", "voiledhiver", "pnj", nil, w = 4 },
    { "Véu de Inverno! Até meu mau humor ganhou um laço!", "voiledhiver", nil, nil, w = 4 },
    { "Meu boneco de neve saiu a minha cara. Coitado!", "voiledhiver", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Aos presentes que ninguém vai querer devolver!", "voiledhiver", nil, nil, w = 4 },
    { "Ao Papai Inverno, que nunca esquece de mim. Eu acho!", "voiledhiver", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Feliz Véu de Inverno! Guarde o embrulho bonito!", "voiledhiver", nil, nil, w = 4 },
    { "Vou ensaiar minha cara de surpresa. Até!", "voiledhiver", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Nem precisei pedir ao Papai Inverno!", "voiledhiver", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, solstice
add("jovial", MEET, "acts", {
    { "dança em volta de uma fogueira imaginária antes de saudar {cible}", "solstice", "monte", "corps", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Festival do Fogo! Minhas sobrancelhas que se cuidem!", "solstice", nil, nil, w = 4 },
    { "Saltei a fogueira em pensamento. Foi lindo!", "solstice", nil, nil, w = 4 },
    { "Solstício chegou! Alguém esconde minha capa das faíscas!", "solstice", nil, nil, w = 4 },
    { "Fogueira boa é a que chamusca só os outros!", "solstice", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Às fogueiras e às sobrancelhas sobreviventes!", "solstice", nil, nil, w = 4 },
    { "Ao Solstício, que ninguém apague a festa!", "solstice", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Se sentir cheiro de queimado, confira a capa!", "solstice", nil, nil, w = 4 },
    { "Vou atrás das fogueiras. Só olhar, prometo!", "solstice", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Fiquei mais [aceso|acesa] que fogueira de Solstício!", "solstice", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, sanssaint
add("jovial", MEET, "acts", {
    { "dá um susto de brincadeira em {cible}", "sanssaint", nil, "voix mine", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Buu! Gostosura ou travessura?", "sanssaint", "pnj", nil, w = 4 },
    { "Noturnália! A minha festa, e nem preciso de fantasia!", "sanssaint moimort", nil, nil, w = 4 },
    { "Noturnália! Vou de [eu mesmo|eu mesma], que já é um sucesso!", "sanssaint moimort", nil, nil, w = 4 },
    { "Noturnália! Quem tem travessura que se apresente!", "sanssaint", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Às gostosuras, e que a travessura erre de porta!", "sanssaint", nil, nil, w = 4 },
    { "À nossa liberdade, e sem Flagelo na festa!", "sanssaint moimort", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Feliz Noturnália! Não aceite doce de nenhuma abóbora falante!", "sanssaint", nil, nil, w = 4 },
    { "Vou bater na porta de um estalajadeiro. Até!", "sanssaint", "aubergiste", nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Desta vez não apronto nada!", "sanssaint", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, amour
add("jovial", MEET, "acts", {
    { "faz um coração com os dedos para {cible}", "amour", "pnj", "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "O Amor Está No Ar! Deve ser por isso que espirrei!", "amour", "moimort", nil, w = 4 },
    { "O Amor Está No Ar, e eu aqui desviando!", "amour", nil, nil, w = 4 },
    { "Ganho tanto presente amoroso... em sonho!", "amour", nil, nil, w = 4 },
    { "Que festa! Até o meu reflexo anda me elogiando!", "amour", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Ao amor, que sempre erra o endereço comigo!", "amour", nil, nil, w = 4 },
    { "Aos corações partidos e remendados com fita!", "amour", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Se receber flor demais, mande uma para cá!", "amour", "pnj", nil, w = 4 },
    { "Vou ali fingir que alguém me espera. Até!", "amour", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Cuidado, que assim eu me apaixono!", "amour", "pnj", nil, w = 4 },
})
---------------------------------------------------------------- jovial, enfants
add("jovial", MEET, "acts", {
    { "faz uma careta de divertir criança para {cible}", "enfants", nil, "mine", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Semana das Crianças! Finalmente uma semana no meu nível!", "enfants", nil, nil, w = 4 },
    { "Se vir um herói por aí, avise que as crianças procuram!", "enfants", nil, nil, w = 4 },
    { "Criança pergunta cada coisa... e eu invento cada resposta!", "enfants", nil, nil, w = 4 },
    { "Vou treinar minha pose de [herói|heroína] para os órfãos.", "enfants", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "À criançada, que ainda ri das minhas piadas!", "enfants", nil, nil, w = 4 },
    { "Aos órfãos, os únicos que acreditam nas minhas façanhas!", "enfants", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Vou indo! Herói de órfão não se atrasa!", "enfants", nil, nil, w = 4 },
    { "Se um guri perguntar, diga que sou incrível!", "enfants", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Vou contar às crianças, com exageros!", "enfants", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, artifices
add("jovial", MEET, "acts", {
    { "imita um foguete subindo com o dedo diante de {cible}", "artifices", nil, "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Bum! Desculpa, ando treinando para os fogos!", "artifices", nil, nil, w = 4 },
    { "Fogos a noite toda! Meu sono que lute!", "artifices nuit", "moimort", nil, w = 4 },
    { "Azeroth em festa, e nem é por minha causa. Ainda!", "artifices", nil, nil, w = 4 },
    { "Festa com fogos! Meus ouvidos já estão pedindo clemência!", "artifices", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Aos foguetes, que sobem mais que a minha fama!", "artifices", nil, nil, w = 4 },
    { "Que o estouro seja só lá no alto!", "artifices", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Vou ver os fogos. Se eu ficar de boca aberta, ignore!", "artifices", nil, nil, w = 4 },
    { "Até mais! Sumo num clarão, ou quase!", "artifices", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Solto um foguete em sua homenagem!", "artifices", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, jardin
add("jovial", MEET, "acts", {
    { "finge tirar um ovo da orelha e mostra a {cible}", "jardin", nil, "main", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Feliz Jardinova! Algum ovo no seu bolso? Só conferindo!", "jardin", "pnj", nil, w = 4 },
    { "Procuro ovos e acho pedras. Sou um talento!", "jardin", nil, nil, w = 4 },
    { "Jardinova! Quem escondeu os ovos tem senso de humor!", "jardin", nil, nil, w = 4 },
    { "Jardinova! Que ninguém sente em cima de um ovo!", "jardin", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Aos ovos, que se escondem melhor que eu!", "jardin", nil, nil, w = 4 },
    { "À Jardinova, e a quem pisou no ovo sem querer!", "jardin", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Vou à caça! Os ovos que tremam!", "jardin", nil, nil, w = 4 },
    { "Boa caçada! O ovo maior é meu!", "jardin", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Valeu mais que um ovo recheado!", "jardin", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, lunaire
add("jovial", MEET, "acts", {
    { "imita um ancião de bengala ao saudar {cible}", "lunaire", nil, "corps", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Festival da Lua! Hora de bajular os anciãos!", "lunaire", "pnj", nil, w = 4 },
    { "Um dia serei [ancião|anciã], e vão me dar razão!", "lunaire", nil, nil, w = 4 },
    { "Lua, fogos e banquete! Os druidas sabem viver!", "lunaire", nil, nil, w = 4 },
    { "Os anciãos contam a mesma história. Eu rio de novo!", "lunaire", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Aos anciãos, e à paciência que têm comigo!", "lunaire", nil, nil, w = 4 },
    { "À lua, que aguenta meus discursos sem reclamar!", "lunaire", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Vou pedir bênção a um ancião. Vai que funciona!", "lunaire", nil, nil, w = 4 },
    { "Feliz Festival da Lua! Cuidado com os foguetes!", "lunaire", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Se eu fosse [ancião|anciã], isso valia uma moeda da ancestralidade!", "lunaire", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, moissons
add("jovial", MEET, "acts", {
    { "ergue um brinde imaginário aos heróis e sorri para {cible}", "moissons", nil, "main mine", w = 4 },
})
add("jovial", MEET, "speech", {
    { "Festival da Colheita! Os heróis de antes gostavam de boa conversa.", "moissons", nil, nil, w = 4 },
    { "Nesta Colheita, conto as façanhas dos que se foram, sem cortar os tombos.", "moissons", nil, nil, w = 4 },
    { "Boa Colheita! Ter um amigo vivo por perto já vale o banquete!", "moissons", "moimort mort", nil, w = 4 },
    { "Boa Colheita! Os ausentes ririam de ver a minha cara solene!", "moissons", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "Aos heróis, que riam mais alto que nós!", "moissons", nil, nil, w = 4 },
    { "Aos que se foram e ainda nos fazem sorrir.", "moissons", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Até mais! Trate de continuar na minha lista dos vivos!", "moissons", "pnj mort moimort", nil, w = 4 },
    { "Boa Colheita! Lembre dos bons, e das piadas deles!", "moissons", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Coisa de herói, e dos que ainda falam!", "moissons", nil, nil, w = 4 },
})
---------------------------------------------------------------- jovial, sombrelune
add("jovial", MEET, "acts", {
    { "faz malabarismo com nada e finge agradecer os aplausos diante de {cible}", "sombrelune", nil, "main corps", w = 4 },
})
add("jovial", MEET, "speech", {
    { "A Feira de Negraluna chegou! Alguém segure minhas moedas!", "sombrelune", nil, nil, w = 4 },
    { "Sayge disse que eu teria sorte. Não disse quando!", "sombrelune", nil, nil, w = 4 },
    { "Vou ganhar todos os jogos! Na minha imaginação, já ganhei!", "sombrelune", nil, nil, w = 4 },
    { "Silas Negraluna devia me contratar como atração!", "sombrelune", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "À Feira, e ao prêmio que um dia sai!", "sombrelune", nil, nil, w = 4 },
    { "Ao Silas, e à sua mão leve com o meu dinheiro!", "sombrelune", nil, nil, w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Vou à Feira perder com estilo. Até!", "sombrelune", nil, nil, w = 4 },
    { "Se eu voltar sem um cobre, finja surpresa!", "sombrelune", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "[Obrigado|Obrigada]! Prêmio melhor que o das barracas!", "sombrelune", nil, nil, w = 4 },
})

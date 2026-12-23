local _, FRP = ...

-- Brazilian Portuguese (ptBR), written in the language: dev/LANGUAGES.md.
-- Address: "você" in the four tones; the rough one is familiar by its words (tá, pra, cê), never noble nor mysterious.
-- What the voices rest on: there is no database of NPC texts by race for Portuguese. The character of each people
-- comes from the English and Spanish NPC texts; the Brazilian colour from the client's unsorted texts
-- (BroadcastText ptBR, no speaker): "guri", "guria", "bah", "tchê" and "tu" with a third person verb, attributed to
-- dwarves and trolls by inference; "Eluna", "Mãe Terra", "Dama Sombria", "Renegados", "loas", "Força e honra",
-- "Sangue e trovão", "Throm-Ka". "Mermão" is the usual Brazilian troll address, not found in that export.

---------------------------------------------------------------- Interface

local ui = {
    HELP = "/frp: ficha do personagem | /frp journal: seu diário | /frp options: opções | /frp help: esta ajuda | probe: sondar este cliente | rate: teste de taxa de mensagens de addon (30 mensagens para si mesmo) | ping [whisper <nome>|yell|party|guild]: pedir resposta a outros clientes Forever RP | click: janela de teste do chat (envia um emote visível) | simulate: restrições de masmorras e chefes, simuladas | log: últimas linhas do registro",
    PROBE_DONE = "sondagem salva (%d/%d APIs). Recarregue ou saia do jogo e leia no servidor.",
    PROBE_WAIT = "mensagens enviadas a si mesmo, as respostas são registradas por %d segundos.",
    RATE_DONE = "teste de taxa: %d enviadas, %d aceitas, %d recebidas, primeira recusa: %s.",
    PING_SENT = "ping %s enviado em %s (resultado %s).",
    PONG = "%s respondeu em %s em %d ms (Forever RP %s).",
    NO_TARGET = "nenhum jogador selecionado e nenhum nome informado.",
    LOCKDOWN = "as mensagens estão bloqueadas agora (encontro, partida JxJ ou mapa restrito).",
    CLICK_TITLE = "Forever RP: teste do chat",
    CLICK_PLAIN = "Botão simples",
    CLICK_SECURE = "Macro segura",
    CLICK_HINT = "Cada botão acena com a cabeça e diz uma linha de emote, visível para quem está por perto.",
    CLICK_TEXT = "acena devagar com a cabeça.",
    CLICK_RESULT = "clique %s: emote %s, linha do chat %s, ecos %d, bloqueios %d.",
    SIMULATE_START = "simulando as restrições (cerca de 15 segundos). Selecione um jogador antes para o teste de identidade.",
    SIMULATE_DONE = "simulação salva, configurações restauradas.",
    SIMULATE_COMBAT = "impossível em combate: tente de novo quando a luta acabar.",
    SHEET_TITLE = "Forever RP",
    WHY = "Por quê?",
    BACK = "Voltar",
    IDENTITY = "Identidade",
    GESTURES = "Gestos",
    STATUS_RP = "Dentro do personagem",
    STATUS_OPEN = "Aberto a conversas",
    STATUS_HRP = "Fora do personagem",
    ID_NAME = "Nome usado (vazio: o nome do personagem)",
    ID_TITLE = "Título",
    ID_LOOK = "À primeira vista (por enquanto só você vê)",
    TONE_AUTO = "conforme o caráter",
    SAVE = "Salvar",
    GESTURE_HINT = "Suas próprias frases, uma por linha, começando com um verbo e com as falas entre aspas. Vazio: as frases do tom %s:\n%s",
    IGNORE = "Ignorar",
    REPLIES = "Respostas",
    TOKEN_ALL = "A categoria inteira",
    RESET = "Restaurar",
    REPLY_CURRENT = "Oferecido: %s %s",
    REPLY_FROM_DEFAULT = "(padrão)",
    REPLY_FROM_KIND = "(da categoria)",
    REPLY_FROM_EMOTE = "(definido para este emote)",
    REPLY_EMOTES = "Emotes do jogo oferecidos (no máximo %d):",
    REPLY_GESTURES = "Gestos oferecidos:",
    REPLY_FULL = "No máximo %d emotes.",
    NEW_GESTURE = "Novo",
    NEW_GESTURE_NAME = "Meu gesto %d",
    DELETE = "Excluir",
    CUSTOM_HINT = "Seu próprio gesto: dê um nome acima e escreva as frases abaixo, uma por linha, começando com um verbo e com as falas entre aspas.",
    REPLY_TO = "Oferecer também em resposta a:",
    TODAY = "hoje",
    YESTERDAY = "ontem",
    DAYS_AGO = "há %d dias",
    MET_M = "Você já o encontrou: %s, %s.",
    MET_F = "Você já a encontrou: %s, %s.",
    COMPANION_M = "Um companheiro de jornada.",
    COMPANION_F = "Uma companheira de jornada.",
    WHY_HINT = "Desmarque um fato para que ele não seja mais contado. Fatos ocultos continuam moldando o caráter.",
    WHY_AXES = "Bem / Mal %+.2f · Ordem / Caos %+.2f · indícios %d",
    FACT_AXES = "bem %+d, ordem %+d",
    BEFORE_INSTALL = "antes do addon",
    SINCE = "desde %s",
    TOO_COMMON = "comum demais para ser contado",
    TOO_EARLY = "cedo demais para ser contado",
    NOTORIETY = "renome %d",
    SOURCE_HK = "%d abates honrosos",
    SOURCE_DK = "%d abates desonrosos",
    OPT_CHARACTER = "Seu personagem",
    OPT_STATUS = "Status",
    OPT_STATUS_TIP = "Fora do personagem: sem gestos nem respostas. Os outros dois status agem igual por enquanto.",
    OPT_TONE = "Tom",
    OPT_TONE_TIP = "O jeito como seus gestos são escritos.",
    OPT_SHEET = "Ficha do personagem",
    OPT_OPEN = "Abrir",
    OPT_TOOLTIPS = "Dicas de interface",
    OPT_LEGEND = "Sua lenda na sua dica",
    OPT_MET = "Onde você encontrou os jogadores",
    JOURNAL = "Diário",
    JOURNAL_DAY = "Dia %d",
    JOURNAL_MORNING = "de manhã",
    JOURNAL_DAYTIME = "durante o dia",
    JOURNAL_EVENING = "ao anoitecer",
    JOURNAL_NIGHT = "à noite",
    JOURNAL_WRITE = "Escrever",
    JOURNAL_COPY = "Copiar",
    JOURNAL_COPY_HINT = "Ctrl+C copia o diário inteiro.",
    JOURNAL_READ = "Ler",
    JOURNAL_SAY = "Dizer (%d/%d)",
    JOURNAL_OPENS = "abre o caderno e lê em voz alta.",
    JOURNAL_BLANK = "As páginas ainda estão em branco.",
    JOURNAL_TITLE = "Título do dia (opcional)",
    JOURNAL_CLICK = "Clique para abrir",
    JOURNAL_SURE = "Certeza?",
    JOURNAL_UNSAVED = "Ainda não salvo pelo jogo",
    JOURNAL_RELOAD = "Salvar (/reload)",
    JOURNAL_ASK = "Seu diário tem páginas que o jogo ainda não salvou. Salvar agora? A interface será recarregada.",
    JOURNAL_LATER = "Mais tarde",
    OPT_JOURNAL_ASK = "Perguntar se quer salvar ao fechar",
    OPT_JOURNAL_ASK_TIP = "O jogo só salva os dados dos addons ao recarregar a interface ou ao sair.",
    JOURNAL_DRAFT = "Um rascunho do addon: clique para guardar, mudar ou descartar.",
    JOURNAL_KEEP = "Guardar",
    JOURNAL_DISCARD = "Descartar",
    MOVE_SHOWN = "Movimento: %s",
    OPT_MOVES = "Movimentos",
    OPT_TELLING = "Um gesto produz",
    OPT_TELLING_TIP = "O personagem só se move com um emote do jogo, que sempre escreve a própria linha no bate-papo. Cada gesto pode ser ajustado à parte, na página Movimentos.",
    TELL_FULL = "Movimento e frase inteira",
    TELL_FULL_TIP = "A linha do jogo e depois a sua com /e.",
    TELL_WORDS = "Movimento e só as palavras",
    TELL_WORDS_TIP = "A linha do jogo e depois só o que você diz, com /dizer. Uma frase sem falas dá só o movimento.",
    TELL_TEXT = "Frase inteira, sem movimento",
    TELL_TEXT_TIP = "Só a sua frase, com /e. O personagem não se move.",
    TELL_DEFAULT = "Como em Gestos: %s",
    MOVES_PICK = "Emotes do jogo que movem o personagem. Marque os que quiser; com vários, um é sorteado a cada vez.",
    MOVES_AUTO = "Movimento: o que combinar com a frase; senão, %s.",
    MOVES_AUTO_OWN = "Movimento: o que combinar com a frase, se houver.",
    MOVES_CHOSEN = "Sua escolha: %s.",
    MOVES_NONE = "Sem movimento: só a frase, com /e.",
    OPTIONS = "Opções",
    OPT_LINES = "Frases",
    LEGEND = "Lenda",
    HIDDEN_FACT = "oculto",
    NO_GESTURE = "nenhum gesto é possível aqui: selecione um jogador ou um PNJ amigável, sem estar fora do personagem.",
    KEY_WHEEL = "Roda de gestos",
    KEY_GESTURE = "Gesto ou resposta %d",
    OPT_WINDOWS = "Janelas",
    OPT_JOURNAL_PLACE = "Posição do diário",
    OPT_PLACE_HEADER = "Localização",
    OPT_PLACE = "Mostrar os gestos",
    PLACE_BAR = "Acima das barras de ação",
    PLACE_BAR_TIP = "Uma barra sempre no mesmo lugar. Ela acompanha suas barras se você as mover.",
    PLACE_CHAT = "Junto à janela de bate-papo",
    PLACE_CHAT_TIP = "A mesma barra, onde os emotes são lidos.",
    PLACE_TARGET = "Um botão no alvo",
    PLACE_TARGET_TIP = "Um único botão junto ao retrato abre a lista de gestos.",
    PLACE_WHEEL = "Uma roda, com uma tecla",
    PLACE_WHEEL_TIP = "Os gestos só aparecem quando você pressiona a tecla; as respostas continuam em uma barra. Defina a tecla abaixo: até lá, os gestos também ficam na barra.",
    OPT_KEYS = "Atalhos do teclado",
    OPT_KEYS_TIP = "A roda, os seis primeiros gestos ou respostas, a ficha e o diário podem ter uma tecla cada. No início nenhuma está definida.",
    OPT_SIDE = "Posição",
    SIDE_LEFT = "Esquerda",
    SIDE_CENTER = "Centro",
    SIDE_RIGHT = "Direita",
    SIDE_TOP = "Acima",
    SIDE_BOTTOM = "Abaixo",
    SIDE_PORTRAIT = "À direita do retrato",
    SIDE_NAME = "Acima do nome",
    OPT_LOOK = "Aparência",
    LOOK_NAMES = "Ícones e nomes",
    LOOK_ICONS = "Somente ícones",
    OPT_SIZE = "Tamanho",
    OPT_GAP = "Distância das barras",
    OPT_REST = "Opacidade sem o mouse em cima",
    OPT_BACK = "Fundo escuro",
    OPT_WHEEL_OPEN = "Funcionamento da tecla",
    WHEEL_HOLD = "Segurar, apontar, soltar",
    WHEEL_PRESS = "Pressionar e depois clicar",
    WHEEL_MOUSE = "Em volta do mouse",
    WHEEL_CENTER = "No meio da tela",
    OPT_REPLIES_AT = "Mostrar as respostas",
    OPT_REPLIES_AT_TIP = "Quem dirige um emote a você nem sempre é o seu alvo: as respostas têm um lugar próprio. Os gestos para um PNJ que fala com você sem ser o seu alvo também aparecem ali.",
    OPT_WHEN = "Quando",
    OPT_PLAYERS = "Ao selecionar um jogador",
    OPT_NPCS = "Ao selecionar um PNJ amigável",
    OPT_PANEL = "Quando um PNJ fala com você",
    OPT_BUBBLE = "Respostas a emotes de jogadores",
    OPT_BUBBLE_TIME = "Segundos que as respostas permanecem",
    OPT_GESTURE_TITLE = "Nome acima dos gestos",
    OPT_WHICH = "Gestos oferecidos",
    OPT_WORDS = "O que você diz",
    OPT_SPEECH = "Palavras que acompanham um gesto",
    OPT_SPEECH_TIP = "Uma apresentação sempre dá um nome.",
    OPT_ALLUSIONS = "Alusões à sua lenda",
    OPT_ALLUSIONS_TIP = "Em saudações e brindes. Um fato oculto nunca é mencionado.",
    OFTEN_NEVER = "Nunca",
    OFTEN_FEW = "Raramente",
    OFTEN_SOME = "Às vezes",
    OFTEN_MANY = "Frequentemente",
    OPT_ON_BAR = "Oferecer também com os gestos para o alvo",
    OPT_FACTS = "Fatos na sua dica",
    OPT_DRAFTS_ON = "Escrever rascunhos",
    OPT_PROLOGUE = "Prólogo",
    OPT_DEATHS = "Suas mortes",
    OPT_REGIONS = "Regiões e cidades descobertas",
    OPT_PEOPLE = "Pessoas encontradas",
    OPT_DEEDS = "Feitos, ofícios e facções",
    OPT_READ = "Canal da leitura em voz alta",
    SIDE_NAME_LEFT = "À esquerda do nome",
    OPT_WHICH_TIP = "Cada um aparece no momento certo: apresentar-se a um desconhecido, reencontrar alguém com quem você sempre cruza, brindar na taverna ou na cidade, o combate em grupo.",
    OPT_NEXT = "Clique para passar ao próximo.",
    SAVED_ALONE = "Salvo automaticamente.",
    NPC = "PNJ",
    OPT_DRAFTS = "Rascunhos no diário",
    OPT_DRAFTS_TIP = "O que acontece com seu personagem é anotado em tinta clara, para guardar ou descartar. Nada é anotado fora do personagem.",
    SOURCE_ZONES = "%d regiões percorridas",
}

---------------------------------------------------------------- Legend

local catalog = {}
local function tell(id, text, epithet, past) catalog[id] = { text = text, epithet = epithet, past = past } end

local function capital(text) return (text:gsub("^%l", string.upper)) end
local cities = { -- people, "of the city", agreement of the three verbs
    [72] = { "o povo de Ventobravo", "de Ventobravo", "recebe", "confia", "considera" },
    [47] = { "os anões de Altaforja", "de Altaforja", "recebem", "confiam", "consideram" },
    [69] = { "os elfos noturnos de Darnassus", "de Darnassus", "recebem", "confiam", "consideram" },
    [54] = { "os gnomos de Gnomeregan", "de Gnomeregan", "recebem", "confiam", "consideram" },
    [76] = { "os orcs de Orgrimmar", "de Orgrimmar", "recebem", "confiam", "consideram" },
    [81] = { "os taurens do Penhasco do Trovão", "do Penhasco do Trovão", "recebem", "confiam", "consideram" },
    [68] = { "os Renegados da Cidade Baixa", "da Cidade Baixa", "recebem", "confiam", "consideram" },
    [530] = { "os trolls Lançanegra", "dos Lançanegra", "recebem", "confiam", "consideram" },
}
for id, city in pairs(cities) do
    local people, of = capital(city[1]), city[2]
    tell("city" .. id .. "_honored", people .. " {o|a} " .. city[3] .. " de braços abertos.")
    tell("city" .. id .. "_revered", people .. " " .. city[4] .. " {nele|nela}.")
    tell("city" .. id .. "_exalted", people .. " {o|a} " .. city[5] .. " gente de casa.", "{o Amigo|a Amiga} " .. of)
end

tell("argent_honored", "A Aurora Argêntea sabe que pode contar com {ele|ela}.")
tell("argent_exalted", "{Ele|Ela} é {contado|contada} entre os campeões da Aurora Argêntea.", "{o Campeão|a Campeã} da Aurora")
tell("cenarion_honored", "Os druidas do Círculo Cenariano falam {dele|dela} com respeito.")
tell("cenarion_exalted", "O Círculo Cenariano {o|a} tem como {um guardião|uma guardiã} das terras selvagens.", "{o Guardião|a Guardiã} dos ermos")
tell("timbermaw_friendly", "Os Presamatos {o|a} deixam atravessar as terras deles.")
tell("timbermaw_exalted", "Os Presamatos {o|a} acolhem como {um|uma} dos seus.", "{o Amigo|a Amiga} dos furbolgs")
tell("timbermaw_hated", "Os Presamatos guardam {dele|dela} uma lembrança de sangue.")
tell("bloodsail_friendly", "Os Bucaneiros da Vela Sangrenta {o|a} contam entre os amigos.")
tell("bloodsail_honored", "Dizem que {ele|ela} jurou lealdade à Vela Sangrenta.", "{o Irmão|a Irmã} da Vela")
tell("bootybay_hated", "Na Angra do Butim, ninguém diz o nome {dele|dela} sem cuspir no chão.")
tell("bootybay_exalted", "Na Angra do Butim, {ele|ela} compra fiado.")
tell("ravenholdt_honored", "Corre o boato de que {ele|ela} é bem-{vindo|vinda} em Corvoforte.")
tell("ravenholdt_exalted", "Dizem que Corvoforte não tem segredos para {ele|ela}.", "a Sombra de Corvoforte")
tell("thorium_honored", "A Irmandade do Tório aprecia o trabalho {dele|dela}.")
tell("thorium_exalted", "A Irmandade do Tório {o|a} recebeu em suas fileiras.", "{o Irmão|a Irmã} do Tório")
tell("hydraxian_revered", "Dizem que os Senhores das Águas Hidraxianos lhe confiam segredos.")
tell("zandalar_honored", "A Tribo Zandalar reconhece o valor {dele|dela}.")
tell("darkmoon_exalted", "{Ele|Ela} é figura conhecida na Feira de Negraluna.")
tell("nozdormu_honored", "Dizem que a Revoada Bronze está de olho {nele|nela}.")

local fields = { alterac = { "do Vale Alterac", 730, 729 }, warsong = { "da Ravina Brado Guerreiro", 890, 889 }, arathi = { "da Bacia Arathi", 509, 510 } }
for key, field in pairs(fields) do
    for i = 2, 3 do tell(key .. "_" .. field[i], "{Ele|Ela} já provou seu valor nas batalhas " .. field[1] .. ".") end
end

tell("smith_1", { "É comum ouvir o martelo {dele|dela} na bigorna.", "As mãos {dele|dela} conhecem o peso do martelo e o calor da forja." })
tell("smith_2", "As lâminas que {ele|ela} forja são reconhecidas de longe.", "{o Mestre Ferreiro|a Mestra Ferreira}")
tell("mining_1", { "As mãos {dele|dela} trazem o pó das minas.", "Muita gente {o|a} vê voltar das galerias com a picareta no ombro." })
tell("mining_2", "Dizem que {ele|ela} acha um veio de olhos fechados.")
tell("herbs_1", "{Ele|Ela} conhece as ervas que crescem à beira dos caminhos.")
tell("herbs_2", "Nenhuma planta tem segredos para {ele|ela}.")
tell("skinning_1", "{Ele|Ela} sabe esfolar um bicho sem estragar o couro.")
tell("skinning_2", "Os caçadores de peles falam com respeito da faca {dele|dela}.")
tell("alchemy_1", "As roupas {dele|dela} cheiram a enxofre e reagentes.")
tell("alchemy_2", "Os elixires {dele|dela} valem o peso em ouro.", "{o Alquimista|a Alquimista}")
tell("enchanting_1", "Os dedos {dele|dela} ainda guardam o brilho das runas.")
tell("enchanting_2", "Dizem que {ele|ela} consegue prender a magia ao aço.")
tell("engineering_1", "{Ele|Ela} anda sempre com uma ferramenta na mão e uma ideia na cabeça.")
tell("engineering_2", "Falam das invenções {dele|dela} até em Geringontzan.")
tell("leather_1", "As mãos {dele|dela} cheiram a couro curtido.")
tell("leather_2", "Os couros {dele|dela} não devem nada aos das melhores oficinas.")
tell("tailoring_1", "{Ele|Ela} sabe manejar uma agulha.")
tell("tailoring_2", "Os tecidos {dele|dela} são procurados até nas cortes.")
tell("cooking_1", "A comida {dele|dela} é sempre bem-vinda ao pé da fogueira.")
tell("cooking_2", "Dizem que não há estalagem com mesa como a {dele|dela}.")
tell("firstaid_1", { "{Ele|Ela} sabe cuidar de um ferimento.", "{Ele|Ela} sempre leva consigo alguma atadura." })
tell("firstaid_2", "Há mais de uma pessoa que lhe deve a vida.")
tell("fishing_1", "{Ele|Ela} costuma ser {visto|vista} à beira d'água, de linha na mão.")
tell("fishing_2", "Nas tavernas se contam histórias das pescarias {dele|dela}.")

tell("hk_1", "{Ele|Ela} já cruzou armas com a {enemy}.")
tell("hk_2", "É {um veterano|uma veterana} das escaramuças contra a {enemy}.")
tell("hk_3", "O nome {dele|dela} faz tremer as fileiras da {enemy}.", "o Terror da {enemy}")
tell("dk_1", "Há quem {o|a} acuse de ter erguido a mão contra inocentes.", nil, "Há quem {o|a} acuse de, no passado, ter erguido a mão contra inocentes.")
tell("dk_2", "Dizem que {ele|ela} tem sangue inocente nas mãos.", nil, "Dizem que {ele|ela} já derramou sangue inocente.")
tell("q_deeprun_rats", "Contam que {ele|ela} expulsou os ratos do Metrô Correfundo.", nil, "Contam que, há muito tempo, {ele|ela} expulsou os ratos do Metrô Correfundo.")
tell("q_vancleef", "Contam que {ele|ela} estava lá quando VanCleef caiu.", nil, "Contam que, há muito tempo, {ele|ela} estava lá quando VanCleef caiu.")

local character = {
    [1] = { [1] = "{íntegro e leal|íntegra e leal}", [0] = "{bondoso e generoso|bondosa e generosa}", [-1] = "{generoso, mas indomável|generosa, mas indomável}" },
    [0] = { [1] = "{apegado|apegada} à ordem", [-1] = "imprevisível" },
    [-1] = { [1] = "{frio e implacável|fria e implacável}", [0] = "sem escrúpulos", [-1] = "{perigoso e sem lei|perigosa e sem lei}" },
}

local P = { noble = {}, rustre = {}, mysterious = {}, jovial = {} }
local V = {}

---------------------------------------------------------------- Rough: greetings, introductions, townsfolk
P.rustre.acts = {
    { "levanta dois dedos para {cible}", nil, "present", "main" },
    { "aponta o queixo na direção de {cible}", nil, nil, "tete" },
    { "cumprimenta {cible} com um aceno seco de cabeça", nil, nil, "tete" },
    { "resmunga um cumprimento para {cible}", nil, nil, "voix", mute = true },
    { "solta um grunhido na direção de {cible}", nil, "present", "voix", mute = true },
    { "se detém diante de {cible}", nil, "monte", "corps", weak = true },
    { "se planta na frente de {cible}", nil, "monte", "corps", weak = true },
    { "diminui o passo ao lado de {cible}", nil, "auberge monte pnj", "corps", weak = true },
    { "dá um tapa no ombro de {cible}", "connu", "monte trophaut", "main contact" },
    { "cumprimenta {cible} levando dois dedos à testa", nil, nil, "main" },
    { "acena para {cible}", nil, nil, "main" },
    { "mede {cible} de cima a baixo", nil, "connu pnj", "yeux", weak = true },
    { "bate no peito em saudação a {cible}", nil, nil, "main" },
    { "chama {cible} a plenos pulmões", nil, "pnj", "voix mine", weak = true },
    { "chega para o lado e abre caminho a {cible}", nil, "monte pnj present auberge", "corps" },
    { "ergue a caneca para {cible}", "auberge", "pnj", "main chope", w = 2 },
    { "empurra um banco com o pé na direção de {cible}", "auberge", "pnj monte moitauren", "corps chope", w = 2 },
    { "se encosta no balcão ao lado de {cible}", "auberge", "monte", "corps", weak = true, w = 2 },
    { "cutuca {cible} com o cotovelo", "ami", "monte trophaut", "corps contact", w = 2 },
    { "freia a montaria ao lado de {cible}", "monte", nil, "corps main", weak = true, w = 3 },
    { "estende a mão calejada a {cible}", "present", "monte", "main contact" },
    { "limpa a palma na calça e estende a mão a {cible}", "present", "monte", "main contact" },
    { "agarra a mão de {cible} num aperto de esmagar", "present", "monte", "main contact" },
    { "apoia os cotovelos no balcão de {cible}", "comptoir", "monte", "corps main", weak = true, w = 3 },
    { "bate no balcão para chamar {cible}", "comptoir", nil, "main", weak = true, w = 2 },
    { "endireita as costas ao passar por {cible}", "garde", "monte", "corps", w = 2 },
}
P.rustre.manners = {
    { "e resmunga", nil, nil, "voix", voiced = true }, { "e rosna entre os dentes", nil, "nuit", "voix mine", voiced = true },
    { "e pergunta na lata", nil, "present", "voix", voiced = true, asks = true },
    { "sem dizer nada", nil, nil, "voix", mute = true },
    { "de cara fechada", nil, "ami", "mine" },
    { "sem cerimônia", nil, nil, "mine" },
    { "sem nem diminuir o passo", "greet", "auberge monte pnj", "corps mine", mute = true },
    { "coçando a nuca", nil, nil, "main" },
    { "segurando um bocejo", nil, "jour moimort", "voix mine" },
    { "piscando para espantar o sono", "matin", "moimort", "yeux mine" },
    { "disfarçando um sorriso", "connu", nil, "mine" },
    { "de olho meio desconfiado", "inconnu", nil, "yeux mine" },
    { "de braços cruzados", nil, "monte", "main" },
    { "esfregando as mãos pretas de fuligem", "forge", nil, "main metier", w = 2 },
    { "sacudindo o pó de pedra da barba", "mine barbe", nil, "metier main", w = 2 },
    { "apoiando o peso na picareta", "mine dehors", "monte", "metier main", w = 2 },
    { "mudando a vara de pesca de ombro", "peche dehors", nil, "metier main", w = 2 },
    { "encolhendo os ombros de frio", "froid", "moimort", "froid tete corps", w = 2 },
    { "enxugando o suor da testa", "chaud", "moimort", "chaud main", w = 2 },
    { "sem largar a caneca", "auberge", nil, "main chope", w = 2 },
    { "de boca cheia", "auberge", nil, "voix", mute = true, w = 2 },
    { "esticando o pescoço para enxergar direito", "moipetit grand", nil, "yeux tete", w = 2 },
    { "sem se dar ao trabalho de desmontar", "monte", nil, "corps", w = 2 },
}
P.rustre.speech = {
    { "Opa." }, { "E aí." }, { "Fala." }, { "Opa, tudo certo?", "connu" }, { "Eu te conheço?", "inconnu" },
    { "Cê não é daqui, não.", "inconnu dehors", "memepeuple" }, { "Vai ficar aí só olhando?", "inconnu dehors" },
    { "Ih, cê de novo?", "connu", "ami" }, { "Ainda de pé, é?", "connu" }, { "Quais são as novas?", "connu" },
    { "Bem que eu achei que era você.", "connu", "ami" }, { "A vida tem te tratado bem?", "connu" },
    { "Olha só o que a estrada trouxe de volta!", "ami" }, { "Já tava com saudade. Quase.", "ami" },
    { "Mais {magro|magra} você não ficou, não.", "ami" },
    { "Já de pé?", "matin", "pnj" }, { "Ainda não foi dormir?", "nuit", "pnj mort" }, { "Dia comprido, hein?", "soir" },
    { "Tá um gelo aqui fora.", "froid", "moimort", "froid", w = 2 }, { "Calor do cão.", "chaud", "moimort", "chaud", w = 2 },
    { "Olha onde pisa por essas bandas.", "dehors", "pnj" }, { "Não gosto daqui. Fede a morte.", "sombre", nil, nil, w = 3 },
    { "Tem gente demais nessa cidade.", "ville", "comptoir" }, { "Senta aí, a cerveja é boa.", "auberge", "pnj", "chope", w = 2 },
    { "Se tiver com fome, o ensopado não mata.", "auberge", "pnj mort", w = 2 },
    { "Se essa armadura começar a ranger, me procura.", "forge connu maille", nil, "metier", w = 2 },
    { "Viu algum veio bom por aí?", "mine dehors", "pnj", "metier" },
    -- The target's people
    { "Nem te vi aí embaixo.", "petit", "moipetit pnj", nil, w = 3 },
    { "Abaixa um pouco, que eu quero ver essa cara.", "grand moipetit", "pnj", nil, w = 2 },
    { "Bom ver uma barba de respeito.", "nain homme moinain", nil, nil, w = 3 },
    { "Mulher dos clãs eu cumprimento com gosto.", "nain femme moinain", nil, nil, w = 2 },
    { "Não mexe em nada que possa explodir, tá?", "gnome", "pnj", nil, w = 2 },
    { "Tá longe das suas árvores, hein?", "elfe dehors", "pnj foret", nil, w = 2 },
    { "Até que você parece firme, pra um ser humano.", "humain", "pnj moihumain" },
    { "Você tem cara de quem bate primeiro e pergunta depois. Gostei.", "orc", "moiorc pnj", nil, w = 2 },
    { "Como é que se dorme com essas presas?", "troll", "moitroll pnj", nil, w = 2 },
    { "Cuidado onde bota esses cascos.", "tauren", "moitauren pnj", nil, w = 2 },
    { "Parece que caiu um pedaço seu. Brincadeira.", "mort", "moimort pnj", nil, w = 2 },
    { "Como é andar em chão firme?", "eolide", "moieolide pnj", nil, w = 2 },
    -- The target's class
    { "Bela pilha de ferro que você tá vestindo.", "maille", "pnj" }, { "Você deve ter um soco pesado.", "guerrier", nil, nil, w = 2 },
    { "Tira a mão da minha bolsa de moedas.", "voleur", "ami", nil, w = 3 },
    { "Nem pensa em me transformar em ovelha.", "mage", nil, nil, w = 3 }, { "Mantém esses demônios na coleira, ouviu?", "demoniste", nil, nil, w = 3 },
    { "Se eu tomar uma pancada feia, conto com você.", "soigneur", "jeune", nil, w = 2 }, { "Essa sua fera morde?", "chasseur", nil, nil, w = 2 },
    { "[Paladino|Paladina] cumprimenta {paladino|paladina}.", "paladin moipaladin", nil, nil, w = 3 },
    { "Qual é a forma de hoje? Urso? Gato?", "druide connu", nil, nil, w = 2 },
    { "Meio {franzino|franzina} pra andar {solto|solta} aqui, não?", "jeune dehors", "pnj" }, { "Me falaram pra não arrumar briga com gente do seu tipo.", "aguerri inconnu", "pnj" },
    { "Mesmas cores nas costas. A gente se ajuda.", "guilde", nil, nil, w = 2 },
    -- What the NPC does
    { "Me serve uma coisa forte.", "aubergiste", nil, "chope", w = 4 }, { "Tem cama sobrando pra hoje à noite?", "aubergiste", "matin", nil, w = 3 },
    { "Bela bigorna essa sua.", "forgeron forge", nil, "metier", w = 4 }, { "A forja tá quente?", "forgeron", nil, nil, w = 3 },
    { "Vamos ver o que tem aí pra vender.", "marchand", nil, nil, w = 4 }, { "Não vem me cobrar preço de forasteiro.", "marchand", "bienvu", nil, w = 3 },
    { "Alguma coisa se mexendo por aí?", "garde", nil, nil, w = 4 }, { "Não congela, {parado|parada} aí o dia todo?", "garde froid", nil, "froid", w = 3 },
    { "Os bichos já comeram?", "ecurie", nil, nil, w = 4 }, { "Ainda tenho uma coisa ou outra pra aprender.", "maitre", nil, nil, w = 3 },
    { "Os peixes tão mordendo hoje?", "pecheur", nil, nil, w = 4 }, { "Meu dinheiro continua onde eu deixei?", "banquier", nil, nil, w = 4 },
    { "E aí, o que manda?", "pnj" }, { "Tem um minutinho?", "pnj" }, { "Sempre bom ver essa cara.", "pnj bienvu" },
    { "Descansa as pernas um pouco.", nil, "pnj" }, { "Fica à vontade.", "auberge", "pnj" }, { "Chega pra lá, cabe mais um.", "auberge", "pnj monte" },
    { "Que vento te traz pra cá?", nil, "pnj" }, { "Ha, companhia.", nil, "pnj" }, { "Eu tava querendo alguém pra prosear.", nil, "pnj" },
    { "Você tem cara de gente honesta. Pra variar.", "inconnu" }, { "Tá aprontando o quê?", nil, "pnj" },
    { "Ainda gastando sola por aí?", "connu dehors" }, { "As mesmas figuras de sempre, hein?", "connu" },
    { "Tenho duas perguntas e pouca paciência.", "pnj" }, { "Ainda tá atendendo, pelo menos?", "comptoir" },
    { "Me dá uma mãozinha com um negócio?", "pnj" }, { "É você que o pessoal vem procurar, né?", "pnj", "bienvu" }, { "Parece tudo sossegado por aqui.", "pnj" },
    -- Introductions
    { "Meu nome é {moi}.", "present" }, { "{moi}. E você, como te chamam?", "present" }, { "Me chamam de {moi}. Guarda aí, que eu não repito.", "present" },
    { "{moi}. Não falo muito, mas cumpro o que falo.", "present" }, { "Se perguntarem, você conheceu {moi}.", "present" },
    { "{moi}, das forjas. Você quebra, eu conserto.", "present forge", nil, "metier", w = 2 }, { "{moi}. Cavo, bato e bebo.", "present mine", nil, "metier", w = 2 },
    { "{moi}. Senta, que eu não converso em pé.", "present auberge", nil, "chope", w = 2 },
    { "{moi}. Mexe com magia, é? Vamos ver.", "present mage", nil, nil, w = 2 }, { "{moi}. Você parece saber qual lado da espada se segura. Bom começo.", "present guerrier", nil, nil, w = 2 },
    { "{moi}. Vê se não esquece.", "present" }, { "Sou {moi}. O resto a gente conversa bebendo.", "present" },
    { "{moi}. Falo o que penso, e doa a quem doer.", "present" }, { "Pode chamar de {moi}. Ou só grita, que também serve.", "present" },
    { "{moi}. Falo alto, já vou avisando.", "present" },
}

---------------------------------------------------------------- Rough: the other gestures
P.rustre.gestures = {
friend = {
acts = {
    { "puxa {cible} para um abraço de quebrar os ossos", nil, "monte trophaut", "main contact" }, { "dá um encontrão de ombro em {cible}", nil, "monte trophaut petit", "corps contact", weak = true },
    { "dá um tapão nas costas de {cible}", nil, "monte trophaut", "main contact" }, { "grunhe de gosto ao ver {cible}", nil, nil, "voix yeux", mute = true },
    { "vai até {cible} de braços abertos", nil, "monte", "corps main" }, { "balança a cabeça ao reconhecer {cible}", nil, nil, "tete yeux", weak = true },
    { "faz sinal para {cible} chegar mais", nil, nil, "main", weak = true }, { "quase esmaga os dedos de {cible} num aperto de mão", nil, "monte", "main contact" },
    { "arrasta um banco para {cible}", "auberge", "monte", "main", w = 2 }, { "freia a montaria ao avistar {cible}", "monte", nil, "corps yeux", weak = true, w = 2 },
},
manners = {
    { "sem conseguir esconder a alegria", nil, nil, "mine" }, { "com um sorriso torto", nil, nil, "mine" }, { "sem economizar na força", nil, nil, "corps", after = "contact" },
    { "fungando alto", nil, "moimort", "voix", mute = true }, { "balançando a cabeça sem acreditar", nil, nil, "tete" },
},
speech = {
    { "Olha você aí!" }, { "Ainda {vivo|viva}, é?", nil, "mort" }, { "Demorou, hein?" }, { "Quase que eu comecei a me preocupar." }, { "Bom ver essa cara feia de novo." },
    { "Já não era sem tempo." }, { "Apostei dinheiro que você voltava." }, { "Sem você isso aqui fica um tédio só." }, { "Onde é que a gente tinha parado?" }, { "Você não mudou nada. Que pena." },
    { "Anda, conta: em quem andou batendo?" }, { "Senta, que você tá um bagaço.", "auberge", "monte", nil, w = 2 },
    { "Pelo visto, não cresceu nada.", "petit", "moipetit", nil, w = 2 }, { "Cresceu mais ainda, foi?", "grand moipetit", nil, nil, w = 2 },
    { "Os demônios ainda não te comeram?", "demoniste", nil, nil, w = 2 }, { "E essa sua fera, como vai?", "chasseur", nil, nil, w = 2 },
    { "Devolve minha bolsa que eu te dou um abraço.", "voleur", nil, nil, w = 2 }, { "O clã andou perguntando por você.", "nain moinain", nil, nil, w = 2 },
    { "Chega aqui, que eu tenho um causo pra te contar." }, { "Fiquei remoendo aquelas suas histórias." }, { "Cansou de bater perna?" }, { "A mesma cara de sempre. Ainda bem." },
    { "Quanta estrada desde a última vez." }, { "Não tinha com quem resmungar." }, { "Tem muito assunto pra botar em dia, hein?" }, { "Eu sabia que você era cabeça-dura demais pra sumir." },
    { "Seu lugar continua guardado." },
} },
toast = {
acts = {
    { "bate a caneca na de {cible}", nil, "monte", "main chope" }, { "levanta a caneca para {cible}", nil, nil, "main chope" },
    { "faz uma caneca deslizar até {cible}", "auberge", "monte", "main chope", w = 2 }, { "brinda com {cible}", nil, "monte", "main chope" },
    { "esvazia a caneca à saúde de {cible}", nil, nil, "main chope voix bu", mute = true }, { "completa a caneca de {cible} antes de brindar", nil, "monte", "main chope" },
    { "oferece um gole do cantil a {cible}", nil, "auberge", "main chope" }, { "ergue o copo para os lados de {cible}", nil, nil, "main chope" }, { "bate a caneca na mesa em honra de {cible}", "auberge", "monte", "main chope" },
},
manners = {
    { "sem derramar uma gota", nil, nil, "corps", after = "bu" }, { "com um arroto satisfeito", nil, nil, "mine", mute = true, after = "bu" },
    { "com um sorriso torto", nil, nil, "mine" }, { "respingando bebida para todo lado", "auberge", nil, "corps" }, { "sem frescura", nil, nil, "mine" },
},
speech = {
    { "Saúde!" }, { "Manda pra dentro, que esquenta.", nil, "chaud" }, { "Vira, vira!" }, { "Aos que não tão mais aqui.", nil, "jovial" }, { "Aos nossos ossos velhos, enquanto aguentarem." },
    { "Se arde, é da boa." }, { "Primeiro bebe, depois fala." }, { "A próxima é por sua conta." }, { "À boa briga, e a quem sai dela andando." },
    { "Cê tá com cara de quem precisa." }, { "Vai devagar, que você não tem costume.", "jeune" }, { "Até que enfim, alguém que sabe beber.", "nain", nil, nil, w = 2 },
    { "Vamos ver se elfo aguenta cerveja.", "elfe", "moielfe", nil, w = 2 }, { "Essa caneca é maior que você.", "gnome", "moipetit", nil, w = 2 },
    { "Nada de truque mágico na minha bebida, ouviu?", "mage", nil, nil, w = 2 }, { "Não tem coisa melhor contra o frio.", "froid", "moimort", "froid", w = 2 },
    { "Com um calor desses, não se recusa.", "chaud", "moimort", "chaud", w = 2 }, { "A última. Bom, a penúltima.", "nuit" }, { "Às nossas cores!", "guilde", nil, nil, w = 2 },
    { "À sua saúde, e depois à minha.", nil, "mort" }, { "Esvazia isso, pra gente começar de novo." }, { "Aos nossos pés, e a cada légua que aguentaram.", nil, "moitauren" }, { "A quem paga o que deve." },
    { "Ao teto, ao fogo e ao barril.", "auberge" }, { "A você, e o amanhã que se dane." }, { "Que a sua goela nunca seque." }, { "Um pela sede, outro pelo gosto." },
    { "A quem cair primeiro debaixo da mesa.", "auberge" }, { "Às nossas mães, que não tão olhando." },
    { "Bebe logo, antes que eu beba por você." }, { "À vida, enquanto dura." }, { "Você tem o cotovelo ligeiro. Bom sinal." },
} },
battle = {
acts = {
    { "estala os dedos e chama {cible} para o seu lado", nil, nil, "main yeux" }, { "cutuca {cible} com o cotovelo", nil, "monte trophaut", "corps contact", weak = true },
    { "cospe nas mãos e faz sinal para {cible} vir junto", nil, nil, "main" }, { "empunha a arma e se põe à frente de {cible}", nil, "monte", "main corps" },
    { "faz sinal para {cible} ficar para trás", nil, "aguerri", "main" }, { "aponta a encrenca adiante para {cible} com o queixo", nil, nil, "tete" },
    { "cerra os dentes e troca um olhar com {cible}", nil, nil, "mine yeux" }, { "bate o punho no de {cible}", nil, "monte trophaut", "main contact" },
},
manners = {
    { "ajeitando o cinto", nil, nil, "main" }, { "soltando os ombros", nil, nil, "corps" }, { "com um sorriso feroz", nil, nil, "mine" },
    { "sem tirar o olho do inimigo", nil, nil, "yeux" }, { "bufando pelo nariz", nil, "moimort", "voix", mute = true },
},
speech = {
    { "Vamos mostrar pra eles!" }, { "Se tiver com medo, fica atrás de mim.", nil, "aguerri guerrier" }, { "Bate primeiro, conversa depois." }, { "O grandão é meu." },
    { "Vê se não entra na minha frente." }, { "Se eu cair, cê me levanta." }, { "Tá {pronto|pronta}? Eu tô." }, { "Bora acabar logo com isso." }, { "Isso vai doer." },
    { "Já vi coisa mais feia." }, { "Você solta os feitiços, eu faço o resto.", "mage", nil, nil, w = 2 }, { "Se a coisa feder, você me remenda, tá?", "soigneur", nil, nil, w = 2 },
    { "Você e eu, na linha de frente.", "guerrier", nil, nil, w = 2 }, { "Eu e a sua fera vamos na frente.", "chasseur", nil, nil, w = 2 }, { "Eu seguro os bichos, cê fura.", "voleur", nil, nil, w = 2 },
    { "Não deixa esse demônio me morder.", "demoniste", nil, nil, w = 2 }, { "Vira urso em cima deles, que resolve.", "druide", nil, nil, w = 2 }, { "Olha e aprende.", "jeune", nil, nil, w = 2 },
    { "Vai na frente. É você que sabe como faz.", "aguerri", nil, nil, w = 2 }, { "Mira nos joelhos, que é a sua altura.", "gnome", "moipetit", nil, w = 2 }, { "Os joelhos são comigo.", "moipetit" },
    { "Guarda o fôlego pra gritar depois." }, { "Fica de lado, que eu bato largo." }, { "Entra, quebra e sai." }, { "Minha mão tá coçando." },
    { "No sinal, a gente avança. O sinal sou eu." }, { "Fica na minha sombra, que o bicho é grande.", nil, "petit moipetit" }, { "Me dá um espaço." }, { "Relaxa, eu tenho um plano. É bater." },
    { "Tá cheirando a pancadaria." },
} },
victory = {
acts = {
    { "dá um empurrão amistoso em {cible}", nil, "monte trophaut", "corps contact" }, { "enxuga a testa e olha para {cible}", nil, "moimort", "main yeux", weak = true },
    { "recupera o fôlego ao lado de {cible}", nil, "moimort", "corps", weak = true }, { "soca o ar em triunfo ao lado de {cible}", nil, nil, "main" },
    { "conta os hematomas na frente de {cible}", nil, nil, "mine", weak = true }, { "guarda a arma e acena com a cabeça para {cible}", nil, nil, "main tete" },
    { "bate a palma da mão na de {cible}", nil, "monte trophaut", "main contact" }, { "dá um sorriso cansado a {cible}", nil, nil, "mine" },
},
manners = {
    { "massageando o ombro", nil, nil, "main" }, { "com cara de quem gostou", nil, nil, "mine" }, { "bufando feito um boi", nil, "moimort", "voix", mute = true },
    { "estalando o pescoço", nil, nil, "tete" },
},
speech = {
    { "Nada mau, hein?" }, { "Já passei por coisa pior." }, { "Serviço feito." }, { "Você tá {inteiro|inteira}, já é alguma coisa." }, { "Tem mais algum?" }, { "Isso me deu uma sede.", nil, "moimort" },
    { "Você bateu bonito." }, { "Quando quiser, a gente repete." }, { "Tá doendo tudo. Bom sinal.", nil, "moimort" }, { "Não conta pra ninguém, mas eu quase escorreguei." },
    { "Tá cheirando a chamuscado. Bom trabalho.", "mage", nil, nil, w = 2 }, { "Sem você eu tava [estirado|estirada] no chão.", "soigneur", nil, nil, w = 2 }, { "Você bate que nem árvore caindo.", "guerrier", nil, nil, w = 2 },
    { "Essa sua fera mereceu um osso.", "chasseur", nil, nil, w = 2 }, { "Nem vi a sua lâmina se mexer.", "voleur", nil, nil, w = 2 }, { "O seu demônio fez a parte dele.", "demoniste", nil, nil, w = 2 },
    { "Até que você se virou bem.", "jeune", nil, nil, w = 2 }, { "O pesado sobrou para você, tenho que admitir.", "aguerri", nil, nil, w = 2 }, { "Vai dar martelada pra desamassar isso tudo.", "forge", nil, "metier" },
    { "Quem ainda tem todos os dentes?" }, { "Pronto, acabou." }, { "A gente tá uma beleza, hein?" }, { "Já tirei cochilo mais sossegado que isso.", nil, "moimort" },
    { "Você não perdeu a cabeça. Boa." }, { "Certo. Vamos comer?", nil, "moimort" }, { "Pra eles aprenderem." }, { "Tô [moído|moída], mas faria de novo.", nil, "moimort" },
    { "Essa a gente ainda vai contar muito." },
} },
thanks = {
acts = {
    { "dá um tapa no ombro de {cible}", nil, "monte trophaut pnj", "main contact", weak = true }, { "coça a nuca diante de {cible}", nil, nil, "main", weak = true },
    { "resmunga um agradecimento a {cible}", nil, nil, "voix", mute = true }, { "agradece a {cible} com um aceno de cabeça", nil, nil, "tete" }, { "grunhe sua gratidão a {cible}", nil, nil, "voix", mute = true },
    { "aperta a mão de {cible} com um pouco de força demais", nil, "monte", "main contact", weak = true }, { "agradece a {cible} com um empurrão amistoso", nil, "pnj monte trophaut", "corps contact" },
    { "levanta a mão para {cible} em agradecimento", nil, nil, "main" }, { "encara as próprias botas na frente de {cible}", nil, "monte moitauren", "yeux", weak = true },
},
manners = {
    { "sem olhar direito nos olhos {dele|dela}", nil, nil, "yeux" }, { "meio sem jeito", nil, nil, "mine" }, { "se enrolando com as palavras", nil, nil, "voix", mute = true }, { "limpando a garganta", nil, nil, "voix" },
},
speech = {
    { "Valeu." }, { "Certo. Fico te devendo uma." }, { "Não esqueço esse tipo de coisa. Valeu." }, { "Não precisava. Mas valeu." }, { "Valeu. A próxima rodada é minha.", nil, "aubergiste" },
    { "Você é gente boa. [Obrigado|Obrigada]." }, { "Não sou bom de falar isso. [Obrigado|Obrigada].", "moihomme" }, { "Não sou boa de falar isso. [Obrigado|Obrigada].", "moifemme" },
    { "Valeu. Precisando de braço forte, sabe onde achar.", nil, "pnj" }, { "Vou lembrar disso. [Obrigado|Obrigada]." },
    { "[Agradecido|Agradecida]. Só não espalha." }, { "Valeu. O que precisar de conserto é por minha conta.", "forge", "forgeron", "metier" }, { "Pode ser {baixinho|baixinha}, mas tem um coração enorme. Valeu.", "petit", "moipetit", nil, w = 2 },
    { "Valeu. É bom ficar debaixo do seu teto.", "aubergiste", nil, nil, w = 4 }, { "Valeu. Serviço de primeira.", "forgeron", nil, nil, w = 4 }, { "Valeu. Desta vez nem me roubou.", "marchand", nil, nil, w = 4 },
    { "Valeu por montar guarda. O povo dorme melhor.", "garde", nil, nil, w = 4 }, { "Valeu por cuidar dos bichos.", "ecurie", nil, nil, w = 4 }, { "Valeu pela lição.", "maitre", nil, nil, w = 4 },
    { "Valeu. Continua guardando aquilo tudo pra mim.", "banquier", nil, nil, w = 4 }, { "Valeu. Guarda um dos gordos pra mim.", "pecheur", nil, nil, w = 4 },
    { "Isso foi decente. Valeu." }, { "Valeu. Você é legal, mas não vai se achar.", nil, "pnj" }, { "Vou retribuir, dou minha palavra." }, { "Bom... [obrigado|obrigada], é isso." },
    { "Valeu. Tenho boa memória pra essas coisas." }, { "Você foi direito comigo. Valeu." }, { "Valeu. Um dia eu devolvo." }, { "Valeu. Tirou um peso das minhas costas." },
} },
farewell = {
acts = {
    { "acena para {cible} e vira as costas", nil, "monte", "corps main depart", mute = true }, { "joga a mochila no ombro e faz um aceno a {cible}", nil, "monte", "main" },
    { "ergue a mão em despedida a {cible}", nil, nil, "main" }, { "se despede de {cible} com um movimento de queixo", nil, nil, "tete" },
    { "dá um último tapa no ombro de {cible}", nil, "pnj monte trophaut", "main contact" }, { "grunhe um até mais para {cible}", nil, nil, "voix", mute = true },
    { "desencosta do balcão de {cible}", "comptoir", "monte", "corps", weak = true, w = 2 }, { "empurra o banco para trás e faz um aceno a {cible}", "auberge", "pnj monte", "corps", w = 2 },
    { "dá meia-volta na montaria e acena para {cible}", "monte", nil, "corps main", w = 3 },
},
manners = {
    { "ajeitando o cinto", nil, nil, "main" }, { "sem cerimônia", nil, nil, "mine" }, { "bocejando", "soir", "moimort", "voix", mute = true }, { "sem olhar para trás", nil, nil, "yeux", mute = true, after = "depart" },
},
speech = {
    { "Beleza, a gente se vê!" }, { "Não dá pra ficar aqui o dia todo. Fui." }, { "Se cuida." }, { "Vê se continua {vivo|viva}.", nil, "pnj mort" }, { "A gente se esbarra por aí." }, { "Não vai morrer de bobeira.", nil, "pnj mort" },
    { "Bom, tô indo." }, { "Até a próxima. Você paga.", nil, "pnj" }, { "Boa estrada!", nil, "pnj" }, { "Vai dormir, que você tá {acabado|acabada}. Boa noite.", "nuit", "pnj mort" }, { "Tá ficando tarde, vou pra dentro.", "soir" },
    { "Se agasalha, que o frio tá brabo. Falou.", "froid", nil, "froid", w = 2 }, { "Não fica dando sopa por aqui {sozinho|sozinha}.", "sombre", "pnj", nil, w = 3 }, { "Olha onde pisa lá fora.", "dehors", "pnj" },
    { "Cuidado pra não te pisarem. Falou.", "petit", "moipetit", nil, w = 2 }, { "E pega leve com o fogo. Até mais.", "mage", nil, nil, w = 2 }, { "Deixa essas mãos nos seus próprios bolsos. Fui.", "voleur", nil, nil, w = 2 },
    { "Dá comida boa pra essa fera. Até.", "chasseur", nil, nil, w = 2 }, { "Que a sua caneca nunca seque.", "nain moinain", nil, nil, w = 2 }, { "Honra essas cores. Até.", "guilde", nil, nil, w = 2 },
    { "Guarda um barril gelado pra mim.", "aubergiste", nil, nil, w = 4 }, { "Boa guarda. Não vai cochilar.", "garde", nil, nil, w = 4 }, { "Não deixa essa forja esfriar.", "forgeron", nil, nil, w = 4 },
    { "Volto quando a bolsa tiver mais pesada.", "marchand", nil, nil, w = 4 }, { "Dá um agrado neles por mim. Falou.", "ecurie", nil, nil, w = 3 }, { "Vou praticar isso tudo. Até mais.", "maitre", nil, nil, w = 4 },
    { "Nada de botar a mão no meu dinheiro enquanto eu tô fora.", "banquier", nil, nil, w = 4 }, { "Boa pescaria.", "pecheur", nil, nil, w = 4 },
    { "Bom, a estrada tá esperando.", nil, "pnj" }, { "Cuida desse couro aí." }, { "Vou antes que eu crie raiz." }, { "Qualquer dia desses eu apareço." },
    { "Se alguém te encher, diz que me conhece. Falou." }, { "Manda um abraço pros seus. Até." }, { "Tô indo, e nada de choradeira." }, { "Come alguma coisa, senão o vento leva.", nil, "pnj tauren orc nain mort" },
    { "Qualquer hora a gente repete.", nil, "pnj" }, { "Olho aberto e bucho cheio. Fui." }, { "Tô indo, tem muito chão pela frente.", "dehors", "pnj" }, { "Já tive companhia pior. Até." },
    { "Minhas botas tão inquietas. Falou.", nil, "moitauren" }, { "Peito aberto e braço firme. Até.", nil, "pnj" }, { "Até a estrada dizer o contrário." },
} },
}

---------------------------------------------------------------- Dwarves
V.Dwarf = { accent = "tu",
manners = {
    { "e diz com o vozeirão das montanhas", nil, nil, "voix", voiced = true }, { "e troveja", nil, "mysterious", "voix", voiced = true, loud = true },
    { "e resmunga por entre a barba", "barbe", "jovial", "voix", voiced = true },
},
speech = {
    greet = {
        { "Bah, mas vejam só!", nil, "noble mysterious" }, { "Opa, tchê! Chega mais.", nil, "noble mysterious pnj" },
        { "Pela minha barba, visita!", "barbe", "pnj mysterious" }, { "Uma saudação da montanha." }, { "Que a pedra seja firme sob os seus pés." },
        { "Bah, que dia bonito!", "jour", "noble mysterious sombre froid chaud" }, { "Firme como rocha, pelo jeito.", nil, "pnj" }, { "Lugarzinho que dá uma sede, não?", nil, "noble" },
        { "Boa pedra, bom fogo e boa companhia. Que mais se quer?", nil, "mysterious" },
        { "Saudade dos túneis. Das goteiras, não.", "dehors" },
        { "Uma cerveja anã ou, na falta, uma cerveja.", "aubergiste" }, { "Esse ferro foi muito bem batido.", "forgeron" },
        { "Pelos antepassados, como é bom largar a mochila." },
    },
    present = {
        { "{moi}, de Khaz Modan. E com orgulho." }, { "{moi}, do povo das montanhas." }, { "{moi}. Cabeça dura e palavra firme." }, { "{moi}. Um nome talhado na pedra." },
        { "{moi}. Meus antepassados cavaram meia Altaforja." }, { "Sou {moi}, de Altaforja. O resto pede uma caneca.", nil, "mysterious" },
    },
    friend = {
        { "Bah, você por aqui, {guri|guria}!", nil, "noble mysterious" },
        { "Pela minha barba, até que enfim!", "barbe", "mysterious" }, { "A montanha andava vazia sem você." }, { "Guardei um barril para este dia." }, { "Vem cá, e cuidado com as costelas!", nil, "noble mysterious monte" },
        { "Amizade é que nem ferro bom. Aguenta." }, { "Pelo martelo do meu pai, que alegria!", nil, "mysterious" }, { "O fogo ainda está aceso, e há um lugar ao lado.", "auberge" },
        { "{Companheiro|Companheira} de verdade é mais {raro|rara} que mithril." },
    },
    toast = {
        { "Manda pra dentro, {guri|guria}!", nil, "noble mysterious" },
        { "A Khaz Modan!", nil, "mysterious" }, { "Às barbas dos nossos pais!", nil, "mysterious" }, { "Que o barril não tenha fundo!", nil, "mysterious" }, { "Caneca vazia é ofensa aos antepassados." }, { "Ao fogo, ao ferro e à cerveja!", nil, "mysterious" },
        { "Que as barbas mergulhem fundo na espuma!", "barbe", "noble mysterious" }, { "À pedra, que tudo nos deu." }, { "O primeiro gole é da montanha, o resto é nosso." },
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
        { "Você é gente boa, {guri|guria}. [Obrigado|Obrigada].", nil, "noble mysterious pnj" },
        { "Palavra de [anão|anã]: vou retribuir." }, { "[Anão|Anã] nunca esquece uma dívida. [Obrigado|Obrigada]." }, { "[Obrigado|Obrigada]. Essa fica gravada na pedra." }, { "Pela minha barba, [obrigado|obrigada]!", "barbe", "mysterious" },
        { "Meus agradecimentos. Isso vale uma caneca cheia.", nil, "aubergiste" }, { "[Obrigado|Obrigada]. A montanha tem memória longa, e eu também." }, { "[Obrigado|Obrigada]. Um gesto desses vale mais que mithril." },
        { "Pelos antepassados, [obrigado|obrigada]." },
    },
    farewell = {
        { "Vai lá, {guri|guria}. E se cuida.", nil, "noble mysterious pnj" },
        { "Que sua estrada seja firme como pedra.", nil, "pnj" }, { "Sempre há fogo e caneca esperando em Altaforja." }, { "Ferro quente e cerveja gelada para você!", nil, "mysterious" }, { "A montanha me chama." },
        { "Barba ao vento e sempre em frente!", "barbe", "noble mysterious" }, { "Que os antepassados vigiem seu caminho.", nil, "pnj" }, { "Os túneis são longos, mas todos acabam numa taverna.", nil, "mysterious" },
        { "Até o próximo barril!", nil, "noble mysterious" }, { "Pés no chão, sempre." },
    },
} }

---------------------------------------------------------------- Trolls
V.Troll = { accent = "tu",
manners = {
    { "e diz arrastando as palavras", nil, nil, "voix", voiced = true }, { "e ri baixinho antes de dizer", nil, "noble", "voix", voiced = true, quiet = true },
    { "e diz num tom cantado", nil, "moihomme", "voix", voiced = true },
},
speech = {
    greet = {
        { "Fala, mermão!", "rustre homme" }, { "Salve, mano!", "jovial homme", "mysterious" }, { "Qual é a boa, mana?", "rustre femme" }, { "Que os espíritos estejam com você.", nil, "rustre" }, { "Tô te ouvindo.", "rustre pnj" },
        { "O que te traz até mim?", nil, "pnj rustre" }, { "Os loas estão vendo." }, { "Ora, um rosto amigo.", "connu" }, { "Os espíritos avisaram que você vinha.", "mysterious" },
        { "Sente-se, o fogo está quente.", "auberge", "pnj" }, { "Você tem cara de quem andou muito.", "dehors", "pnj" },
    },
    present = {
        { "Eu sou {moi}." }, { "{moi}, dos Lançanegra." }, { "Me chamam de {moi}." }, { "{moi}. Os espíritos vão lembrar." }, { "O nome é {moi}, mano.", "rustre homme" },
    },
    friend = {
        { "Vejam quem os loas mandaram de volta!", nil, "mysterious" }, { "Os espíritos são bons: você voltou!", nil, "mysterious" }, { "Quanto tempo, mano.", "homme", "noble mysterious" }, { "Guardei um lugar para você junto ao fogo.", "auberge" },
        { "Bom ver você respirando.", nil, "mort" }, { "Os ossos disseram que você voltava." },
    },
    toast = {
        { "Aos Lançanegra!", nil, "mysterious" }, { "Aos loas, e a nós!", nil, "mysterious" }, { "Bebe aí, mermão.", "rustre homme" }, { "Às ilhas que ficaram para trás." }, { "Que os espíritos nunca passem sede." },
        { "Aos que agora andam com os loas.", nil, "jovial" },
    },
    battle = {
        { "Que os loas vejam isso!", nil, "mysterious" }, { "Pelos Lançanegra!", nil, "mysterious" }, { "Vão provar uma mandinga das brabas.", "rustre" }, { "Hora de aprontar.", "rustre" }, { "Os espíritos hoje estão com fome." },
        { "Fica esperto, mano.", "rustre homme" },
    },
    victory = {
        { "Isso é que é mandinga forte!", nil, "mysterious" }, { "Os loas estão satisfeitos." }, { "É assim que se faz." }, { "Moleza, mano.", "rustre homme" }, { "Os espíritos lutaram conosco." },
        { "Ainda estamos de pé." },
    },
    thanks = {
        { "Valeu, mermão.", "rustre homme" }, { "Os loas viram isso. [Obrigado|Obrigada]." }, { "Disso eu não me esqueço. [Obrigado|Obrigada]." }, { "Você é gente boa. [Obrigado|Obrigada]." },
        { "[Agradecido|Agradecida]. Os espíritos vão retribuir." }, { "Você me fez um bem danado. [Obrigado|Obrigada].", nil, "noble" },
    },
    farewell = {
        { "Não vai se meter em encrenca, mano.", "rustre homme" }, { "Que os espíritos acompanhem você." }, { "Que os loas guardem as suas costas." }, { "Até a próxima." }, { "Ande com cuidado por aí.", nil, "pnj" },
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
    { " Tão" .. END, " Estão%1" }, { "s tão" .. END, "s estão%1" }, { " Tô" .. END, " Estou%1" }, { " tô" .. END, " estou%1" },
    { " tava" .. END, " estava%1" }, { " Pra" .. END, " Para%1" }, { " pra" .. END, " para%1" }, { " pro" .. END, " para o%1" },
    { " pros" .. END, " para os%1" }, { " né%?", " não é?" }, { " Bora acabar", " Vamos acabar" }, { " Fui%.", " Até." },
    { " Valeu%.", " [Obrigado|Obrigada]." }, { " Valeu por", " [Obrigado|Obrigada] por" }, { " Valeu pela", " [Obrigado|Obrigada] pela" },
    { " Falou%.", " Adeus." },
}
local CALM = { { "%?!", "?" }, { "!", "." } }

---------------------------------------------------------------- Noble: greetings, introductions, townsfolk
P.noble.acts = {
    { "cumprimenta {cible} com um aceno respeitoso", nil, nil, "tete" },
    { "faz uma reverência a {cible}", nil, "monte", "corps" },
    { "leva a mão ao peito ao cumprimentar {cible}", nil, nil, "main" },
    { "dirige a {cible} um cumprimento cortês", nil, nil, "voix" },
    { "se curva diante de {cible}", nil, "monte", "corps" },
    { "se detém a uma distância cortês de {cible}", nil, "monte ami", "corps", weak = true },
    { "dirige a {cible} um olhar benevolente", nil, "aguerri", "yeux mine" },
    { "ergue a mão aberta para {cible} em sinal de paz", "inconnu", nil, "main" },
    { "se volta para {cible}", nil, nil, "corps", weak = true },
    { "avança ao encontro de {cible}", nil, "monte comptoir", "corps", weak = true },
    { "saúda {cible} com deferência", nil, nil, "mine main" },
    { "abre passagem para {cible}", nil, "monte present pnj auberge ami", "corps" },
    { "baixa a ponta da arma diante de {cible}", nil, "present pnj auberge ville", "main" },
    { "aperta o antebraço de {cible}", "connu", "monte", "main contact" },
    { "pousa a mão no ombro de {cible}", "ami", "monte trophaut", "main contact", w = 2 },
    { "se levanta da mesa à chegada de {cible}", "auberge", "pnj monte", "corps chope", w = 2 },
    { "convida {cible} a sentar com um gesto", "auberge", "pnj monte", "main chope", w = 2 },
    { "saúda {cible} do alto da sela", "monte", nil, "corps main", w = 3 },
    { "descalça a luva e oferece a mão a {cible}", "present", "monte", "main contact" },
    { "se apresenta diante de {cible}", "present", "monte", "corps", weak = true },
    { "retribui com todo o aprumo a continência de {cible}", "garde", nil, "main", w = 3 },
    { "espera que {cible} erga os olhos do trabalho", "comptoir", "monte", "yeux", w = 2 },
}
P.noble.manners = {
    { "sem pressa", nil, nil, "mine", after = "corps" }, { "com ar solene", nil, "ami", "mine" }, { "com certa reserva", "inconnu", nil, "mine" },
    { "sustentando o olhar", nil, "pnj", "yeux" }, { "de postura ereta", nil, "monte", "corps" },
    { "com um sorriso sereno", "connu", nil, "mine" }, { "sem esconder o contentamento", "ami", nil, "mine", w = 2 },
    { "aconchegando o manto contra o frio", "froid", "moimort", "main froid", w = 2 }, { "enxugando discretamente a fronte", "chaud", "moimort", "chaud main", w = 2 },
    { "disfarçando o cansaço", "soir", nil, "mine" }, { "e fala baixo para não acordar ninguém", "nuit auberge", nil, "voix", w = 2, voiced = true, quiet = true },
    { "pousando a taça", "auberge", nil, "main chope", w = 2 }, { "limpando da manga uma mancha de fuligem", "forge", nil, "main metier", w = 2 },
    { "e diz em tom pausado", nil, nil, "voix", voiced = true }, { "e pergunta com cortesia", nil, nil, "voix", voiced = true, asks = true },
    { "afagando o pescoço da montaria", "monte", nil, "main", w = 2 },
    { "inclinando-se um pouco para ver melhor", "petit", "moipetit pnj monte", "tete corps", w = 2 },
}
P.noble.speech = {
    { "{salutation}.", nil, "present" }, { "{salutation}. Espero não incomodar." }, { "Que seu caminho seja ameno.", "dehors", "pnj" },
    { "Posso lhe ser útil?", "inconnu" }, { "Parece que você procura o caminho.", "inconnu dehors" }, { "É bom encontrar um rosto honesto.", "inconnu" },
    { "Nossos caminhos se cruzam outra vez.", "connu" }, { "Aí está você. Como tem passado?", "connu" }, { "Eu guardava uma boa lembrança sua.", "connu" },
    { "Sua ausência foi sentida.", "ami", nil, nil, w = 2 }, { "Alegra-me encontrar você com vida.", "ami", "mort", nil, w = 2 },
    { "O dia promete ser longo.", "matin" }, { "A hora vai avançada. Procure descansar.", "nuit", "pnj" }, { "A noite caiu depressa.", "soir" },
    { "Cuidado com o frio, ele não perdoa ninguém.", "froid", "pnj", "froid", w = 2 }, { "Poupe sua água sob este sol.", "chaud jour", "pnj", "chaud", w = 2 },
    { "Esta terra é amaldiçoada. Mantenha a guarda.", "sombre", nil, nil, w = 3 }, { "Quer dividir a mesa comigo?", "auberge", "pnj", "chope", w = 2 },
    { "Esta cidade nunca dorme.", "ville nuit" }, { "Sua armadura pede o toque do martelo. Venha me procurar.", "forge maille", "pnj", "metier", w = 2 },
    { "Sempre admirei o trabalho dos anões.", "nain", "moinain pnj", nil, w = 2 }, { "Que os antepassados velem por você.", "nain moinain", nil, nil, w = 3 },
    { "Seu povo construiu maravilhas.", "gnome", "moignome pnj", nil, w = 2 }, { "Que a lua ilumine seus passos.", "elfe", nil, nil, w = 2 },
    { "Os humanos têm a coragem de quem vive poucos anos.", "humain", "moihumain pnj" }, { "A honra dos orcs dispensa provas.", "orc", "moiorc pnj", nil, w = 2 },
    { "Que os seus loas lhe sejam propícios.", "troll", "moitroll", nil, w = 2 }, { "Sua calma é uma lição para todos.", "tauren", "moitauren pnj", nil, w = 2 },
    { "A morte não lhe roubou as boas maneiras.", "mort", "moimort pnj", nil, w = 2 }, { "Seus olhos já viram o mundo de mais alto que os nossos.", "eolide", "moieolide pnj", nil, w = 2 },
    { "Seu braço será precioso, se houver perigo.", "guerrier", nil, nil, w = 2 },
    { "Que a Luz guarde você, irmão.", "paladin homme moipaladin", nil, nil, w = 3 }, { "Que a Luz guarde você, irmã.", "paladin femme moipaladin", nil, nil, w = 3 },
    { "Suas preces valem muitas lâminas.", "pretre", nil, nil, w = 3 }, { "Use seu saber com prudência.", "mage", nil, nil, w = 2 },
    { "Não julgo sua arte, mas a observo.", "demoniste", nil, nil, w = 3 }, { "Seu companheiro é um belo animal.", "chasseur", nil, nil, w = 2 },
    { "A discrição é uma virtude, dizem.", "voleur", nil, nil, w = 2 }, { "Os ermos encontraram em você alguém que os guarde.", "druide", nil, nil, w = 2 },
    { "Todos começam de algum lugar. Persista.", "jeune", "pnj", nil, w = 2 }, { "Sua fama chega antes de você.", "aguerri inconnu", nil, nil, w = 2 },
    { "Servimos ao mesmo estandarte.", "guilde", nil, nil, w = 2 },
    { "Sua casa é acolhedora.", "aubergiste", nil, nil, w = 4 }, { "Haveria um quarto para esta noite?", "aubergiste", "matin", nil, w = 3 },
    { "Este é um trabalho notável.", "forgeron", nil, nil, w = 3 }, { "Falam muito bem das suas mercadorias.", "marchand", nil, nil, w = 4 },
    { "Agradeço por velar por nós.", "garde", nil, nil, w = 4 }, { "Seus animais são muito bem cuidados.", "ecurie", nil, nil, w = 4 },
    { "Vim aprender, se me aceitar.", "maitre", nil, nil, w = 4 }, { "Admiro sua paciência. Não tenho metade dela.", "pecheur", nil, nil, w = 3 },
    { "Minhas economias estão em boas mãos.", "banquier", nil, nil, w = 4 }, { "A acolhida aqui é sempre calorosa.", "pnj bienvu", nil, nil, w = 2 },
    { "Que feliz encontro.", nil, "pnj" }, { "Posso acompanhar seus passos por um instante?", "dehors", "pnj monte" }, { "Meus humildes cumprimentos." }, { "Sua companhia me honra.", nil, "pnj" },
    { "Espero que o dia esteja sendo gentil com você.", "jour" }, { "Ouvi boas coisas desta casa. Agora vejo o motivo.", "auberge", "connu" },
    { "Conversemos um pouco, se quiser." }, { "A sorte às vezes é generosa.", nil, "pnj" },
    { "Como está a estrada por estas bandas?", "dehors" }, { "Eu ficaria [grato|grata] por um conselho seu.", "pnj" }, { "Perdoe a intromissão.", "pnj" }, { "Conceda-me um instante, por favor.", "pnj" },
    { "Aconselharam-me a procurar você.", "pnj", "bienvu" }, { "Não vou tomar muito do seu tempo.", "pnj" },
    { "Sou {moi}. Com quem tenho a honra de falar?", "present" }, { "Permita que eu me apresente: {moi}.", "present" }, { "{moi}, às suas ordens.", "present" },
    { "Chamo-me {moi}. De mim você nada tem a temer.", "present", "aguerri" }, { "Meu nome é {moi}. Se precisar de auxílio, basta pedir.", "present" },
    { "{moi}. Meu martelo está à sua disposição.", "present forge", nil, "metier", w = 2 }, { "Sou {moi}. Quer me dar o prazer de sentar?", "present auberge", nil, "chope", w = 2 },
    { "{moi}, a serviço da Luz.", "present moipaladin", nil, nil, w = 2 },
    { "Sou {moi}. É um prazer conhecer você.", "present" }, { "{moi} é o meu nome, e sou [todo|toda] ouvidos.", "present" },
    { "{moi}. Muito me honra este encontro.", "present" }, { "Sou {moi}. Espero que sejamos amigos.", "present" }, { "Chamam-me {moi}. Posso saber seu nome?", "present" },
}

---------------------------------------------------------------- Noble: the other gestures
P.noble.gestures = {
friend = {
acts = {
    { "recebe {cible} calorosamente", nil, nil, "mine" }, { "pousa a mão no ombro de {cible}", nil, "monte trophaut", "main contact", weak = true },
    { "vai ao encontro de {cible} com as mãos estendidas", nil, "monte", "corps main" }, { "toma a mão de {cible} e a retém por um longo momento", nil, "monte", "main contact" },
    { "se curva diante de {cible} com franca alegria", nil, "monte", "corps mine" }, { "se levanta para receber {cible}", "auberge", "monte", "corps", w = 2 },
    { "abraça {cible}", nil, "monte trophaut", "main contact" }, { "saúda {cible} como se saúda alguém da família", nil, nil, "mine" },
    { "desmonta para acolher {cible}", "monte", nil, "corps", w = 2 },
},
manners = {
    { "sem disfarçar a alegria", nil, nil, "mine" }, { "com discreta emoção", nil, nil, "mine" }, { "baixando a cabeça", nil, nil, "tete corps" },
    { "deixando a etiqueta de lado", nil, nil, "mine", after = "contact" },
},
speech = {
    { "Que alegria ver você." }, { "Os dias foram longos sem você." }, { "Eis um rosto que eu esperava rever." }, { "Senti sua falta, confesso." },
    { "Espero que a estrada tenha sido clemente com você." }, { "Ainda lhe devo uma longa conversa." }, { "Como vão as pessoas que você estima?" }, { "Você esteve em meus pensamentos mais de uma vez." },
    { "Nada poderia me agradar mais." }, { "Sente-se, eu lhe peço.", "auberge", "monte", nil, w = 2 }, { "Suas preces devem ter velado por mim.", "pretre", nil, nil, w = 2 },
    { "A Luz nos reúne mais uma vez.", "paladin moipaladin", nil, nil, w = 3 }, { "Vejo que seu fiel companheiro vai bem.", "chasseur", nil, nil, w = 2 },
    { "Você ganhou porte desde o último encontro.", "jeune", nil, nil, w = 2 }, { "Saio mais [rico|rica] por rever você." }, { "Venha, conte-me tudo o que se passou." },
    { "Meu coração fica mais leve.", nil, "moimort" }, { "Você é tão bem-{vindo|vinda} quanto a primavera." }, { "Que não fiquemos tanto tempo longe outra vez." }, { "Velhos amigos são um tesouro raro." },
    { "Eu não ousava esperar por isso hoje." }, { "Você parece bem. É bom ver isso." },
} },
toast = {
acts = {
    { "ergue a taça em honra de {cible}", nil, nil, "main chope" }, { "inclina o copo na direção de {cible}", nil, nil, "main chope" },
    { "serve {cible} antes de levantar a própria taça", "auberge", "monte", "main chope", w = 2 }, { "toca a taça na de {cible}", nil, "monte", "main chope" },
    { "levanta alto a taça para {cible}", nil, nil, "main chope" }, { "bebe à saúde de {cible}", nil, nil, "main chope voix", mute = true },
    { "fica de pé e brinda a {cible}", nil, "monte", "main chope corps" },
},
manners = {
    { "com um sorriso gracioso", nil, nil, "mine" }, { "com grande solenidade", nil, nil, "mine" }, { "olhando-{o|a} nos olhos", nil, nil, "yeux" }, { "sem derramar uma gota", nil, nil, "corps" },
},
speech = {
    { "À sua saúde.", nil, "mort" }, { "Aos que perdemos." }, { "Que sua casa prospere." }, { "Aos amigos ausentes, e aos presentes." }, { "À honra, e a quem a preserva." },
    { "Às estradas que nos trouxeram até aqui." }, { "Que a paz encontre você." }, { "Aos seus, onde quer que estejam." }, { "A dias melhores." }, { "Vida longa e céu limpo para você." },
    { "À coragem, que nunca é desperdiçada." }, { "Que este brinde seja a menor das suas alegrias." }, { "À Luz que nos guia.", "paladin moipaladin", nil, nil, w = 3 },
    { "A Eluna, que vela pela noite.", "elfe moielfe", nil, nil, w = 2 }, { "Aos seus antepassados e aos salões deles.", "nain", nil, nil, w = 2 },
    { "Que isto nos aqueça.", "froid", "moimort", "froid", w = 2 }, { "À sombra fresca e à água boa.", "chaud", nil, "chaud", w = 2 }, { "Às cores que partilhamos.", "guilde", nil, nil, w = 2 },
    { "À noite, e a um despertar tranquilo.", "nuit" }, { "Ao nosso anfitrião e a esta boa casa.", "auberge" }, { "Que ainda bebamos juntos muitas vezes." }, { "À amizade, velha ou nova." },
} },
battle = {
acts = {
    { "desembainha a arma e saúda {cible}", nil, "monte", "main" }, { "toma posição ao lado de {cible}", nil, nil, "corps", weak = true },
    { "pousa a mão no braço de {cible}", nil, "monte trophaut", "main contact", weak = true }, { "troca um aceno solene com {cible}", nil, nil, "tete" },
    { "ergue a arma para {cible} em juramento", nil, nil, "main" }, { "se adianta para proteger {cible}", nil, "monte aguerri", "corps" },
    { "fita {cible} com firmeza", nil, nil, "yeux", weak = true }, { "traça sobre {cible} um sinal de proteção", nil, "monte", "main mine" },
},
manners = {
    { "de olhar firme", nil, nil, "yeux" }, { "sem estremecer", nil, nil, "mine" }, { "ajustando a armadura", nil, nil, "main corps" },
    { "respirando fundo", nil, "moimort", "voix corps" }, { "com o semblante grave", nil, nil, "mine" },
},
speech = {
    { "Aguente firme. Estou com você." }, { "Venha o que vier, enfrentaremos juntos." }, { "Coragem. Não nos faltam motivos." }, { "Fique perto de mim.", nil, "aguerri" },
    { "Lute bem, e volte." }, { "Confio minhas costas a você." }, { "Que nos encontrem prontos." }, { "Que a honra guie seu braço." }, { "Resista, e não vacile." },
    { "Que a fortuna nos favoreça." }, { "Juntos, havemos de vencer." }, { "Que a Luz proteja você.", "paladin moipaladin", nil, nil, w = 3 }, { "Que Eluna vele por nós.", "moielfe", nil, nil, w = 2 },
    { "Empreste-nos sua cura, se fraquejarmos.", "soigneur", nil, nil, w = 2 }, { "Seus feitiços e o meu aço, então.", "mage", nil, nil, w = 2 }, { "Vá à frente, e eu seguirei.", "aguerri", nil, nil, w = 2 },
    { "Fique atrás de mim e observe bem.", "jeune", nil, nil, w = 2 }, { "Que o seu companheiro guarde nosso flanco.", "chasseur", nil, nil, w = 2 }, { "Ataque das sombras. Eu prendo os olhares.", "voleur", nil, nil, w = 2 },
    { "Não deixemos que nos separem." }, { "O que defendemos vale o preço." }, { "Aja depressa, e tenha cuidado." }, { "O primeiro golpe é meu, se você permitir." },
    { "Hoje não cederemos." },
} },
victory = {
acts = {
    { "saúda {cible} com a arma", nil, nil, "main" }, { "inclina a cabeça para {cible}", nil, nil, "tete" },
    { "aperta o antebraço de {cible}", nil, "monte", "main contact" }, { "embainha a arma e se volta para {cible}", nil, nil, "main", weak = true },
    { "recobra o fôlego junto de {cible}", nil, "moimort", "corps", weak = true }, { "se curva em homenagem a {cible}", nil, "monte", "corps" },
    { "procura em {cible} algum sinal de ferimento", nil, nil, "yeux mine", weak = true }, { "leva a mão ao peito diante de {cible}", nil, nil, "main", weak = true },
},
manners = {
    { "com um sorriso cansado", nil, nil, "mine" }, { "com visível alívio", nil, nil, "mine" }, { "enxugando a fronte", nil, "moimort", "main" }, { "com ar solene", nil, nil, "mine" },
},
speech = {
    { "Bela luta." }, { "Foi uma honra lutar ao seu lado." }, { "Você está bem?" }, { "Podemos nos orgulhar desta luta." }, { "Agradeço pela sua coragem." },
    { "Você não vacilou." }, { "Recupere o fôlego. Você merece.", nil, "mort" }, { "Acabou, por ora." }, { "Lembremos os que caíram." }, { "Um combate duro, vencido com honra." },
    { "Melhor companhia eu não poderia desejar." }, { "Sua perícia é digna de louvor." }, { "A Luz esteve conosco.", "paladin moipaladin", nil, nil, w = 3 },
    { "Eluna sorriu para nós.", "moielfe", nil, nil, w = 2 }, { "Sua cura nos manteve de pé.", "soigneur", nil, nil, w = 2 }, { "Sua lâmina não teve descanso.", "guerrier", nil, nil, w = 2 },
    { "Você se portou com nobreza.", "jeune", nil, nil, w = 2 }, { "Aprendi muito observando você.", "aguerri", nil, nil, w = 2 }, { "Seu companheiro lutou com bravura.", "chasseur", nil, nil, w = 2 },
    { "Suas artes nos serviram bem.", "mage", nil, nil, w = 2 }, { "Nada de vanglória. Sejamos apenas gratos." }, { "Este feito será lembrado." },
    { "Descanse agora. Eu fico de vigia." },
} },
thanks = {
acts = {
    { "agradece a {cible} inclinando a cabeça", nil, nil, "tete" }, { "pousa a mão no coração diante de {cible}", nil, nil, "main", weak = true },
    { "toma gravemente a mão de {cible}", nil, "monte", "main contact mine", weak = true }, { "se curva profundamente diante de {cible}", nil, "monte", "corps", weak = true },
    { "faz a {cible} uma reverência de gratidão", nil, "monte", "corps" }, { "agradece a {cible} do fundo do coração", nil, "moimort", "mine" },
    { "agradece a {cible} com toda a cortesia", nil, nil, "mine" },
},
manners = {
    { "sem desviar o olhar", nil, nil, "yeux" }, { "com toda a sinceridade", nil, nil, "mine" }, { "e diz, pesando cada palavra", nil, nil, "voix mine", voiced = true }, { "sorrindo", nil, nil, "mine" },
},
speech = {
    { "Tenho uma dívida com você." }, { "Não esquecerei." }, { "Você tem toda a minha gratidão." }, { "É mais do que eu esperava. [Obrigado|Obrigada]." }, { "Sua bondade honra você." }, { "Mil vezes [obrigado|obrigada]." },
    { "Se um dia eu puder retribuir, basta dizer. [Obrigado|Obrigada]." }, { "[Obrigado|Obrigada]. Poucos fariam tanto.", nil, "pnj" }, { "Você tem minha palavra e minha amizade. [Obrigado|Obrigada].", nil, "pnj" }, { "Agradeço de coração.", nil, "moimort" },
    { "[Obrigado|Obrigada]. Isso não ficará sem resposta." }, { "Sua generosidade foi grande. [Obrigado|Obrigada]." }, { "Aceite meus sinceros agradecimentos." }, { "Que a Luz abençoe você por isso.", "paladin moipaladin", nil, nil, w = 3 },
    { "Que Eluna abençoe você por isso.", "moielfe", nil, nil, w = 2 }, { "[Obrigado|Obrigada]. Sua hospitalidade é uma bênção.", "aubergiste", nil, nil, w = 4 }, { "[Obrigado|Obrigada]. Seu ofício é impecável.", "forgeron", nil, nil, w = 4 },
    { "[Obrigado|Obrigada] pela lisura no negócio.", "marchand", nil, nil, w = 4 }, { "[Obrigado|Obrigada] pela vigilância.", "garde", nil, nil, w = 4 }, { "[Obrigado|Obrigada] pelo cuidado que dá a eles.", "ecurie", nil, nil, w = 4 },
    { "[Obrigado|Obrigada] pelo ensinamento.", "maitre", nil, nil, w = 4 }, { "Agradeço pela boa guarda dos meus bens.", "banquier", nil, nil, w = 4 }, { "[Obrigado|Obrigada]. Que suas redes voltem cheias.", "pecheur", nil, nil, w = 4 },
    { "[Obrigado|Obrigada]. Que amizade a sua.", "ami" }, { "Minha gratidão vai com você." },
} },
farewell = {
acts = {
    { "se despede cortesmente de {cible}", nil, nil, "mine" }, { "faz uma reverência a {cible} e se retira", nil, "monte", "corps depart", mute = true },
    { "saúda {cible} uma última vez", nil, nil, "main" }, { "leva a mão ao coração ao se despedir de {cible}", nil, nil, "main" },
    { "inclina a cabeça em despedida a {cible}", nil, nil, "tete" }, { "aperta o antebraço de {cible} em despedida", nil, "monte pnj", "main contact" },
    { "se levanta e diz adeus a {cible}", "auberge", "monte", "corps", w = 2, mute = true }, { "toma as rédeas e saúda {cible}", "monte", nil, "corps main", w = 3 },
},
manners = {
    { "com certo pesar", nil, nil, "mine" }, { "ajeitando o manto", nil, nil, "main corps" }, { "sem pressa", nil, nil, "corps mine" }, { "com um último sorriso", nil, nil, "mine" },
},
speech = {
    { "Adeus." }, { "Que a estrada lhe seja gentil.", nil, "pnj" }, { "Aqui nossos caminhos se separam." }, { "Até que nos vejamos outra vez." }, { "Cuide-se." },
    { "Que seus passos sejam seguros.", nil, "pnj" }, { "Espero ver você em breve. Adeus." }, { "Preciso me despedir." }, { "Vá em paz." }, { "Que a fortuna caminhe com você." },
    { "Descanse bem. Boa noite.", "nuit" }, { "Tenha uma bela noite. Adeus.", "soir" }, { "Agasalhe-se pelo caminho. Adeus.", "froid", "pnj", "froid", w = 2 }, { "Ande com cautela nestas terras. Adeus.", "sombre", "pnj", nil, w = 3 },
    { "Que a Luz acompanhe você.", "paladin moipaladin", nil, nil, w = 3 }, { "Que Eluna esteja com você.", "moielfe", nil, nil, w = 2 }, { "Que a Mãe Terra vele por você.", "tauren", nil, nil, w = 2 },
    { "Que sua forja nunca esfrie. Adeus.", "forgeron", nil, nil, w = 4 }, { "Que sua casa siga cheia e alegre. Adeus.", "aubergiste", nil, nil, w = 4 }, { "Que sua vigília seja tranquila.", "garde", nil, nil, w = 4 },
    { "Que seu comércio prospere. Adeus.", "marchand", nil, nil, w = 4 }, { "Farei bom uso das suas lições. Adeus.", "maitre", nil, nil, w = 4 },
    { "Até que nossos estandartes se reencontrem.", "guilde", nil, nil, w = 2 }, { "Foi um prazer. Adeus." }, { "Não demore a voltar. Adeus.", nil, "pnj" },
} },
}

---------------------------------------------------------------- Mysterious: greetings, introductions, townsfolk
P.mysterious.acts = {
    { "faz um sinal discreto a {cible}", nil, nil, "main" }, { "cumprimenta {cible} apenas com o olhar", nil, nil, "yeux mine", mute = true },
    { "mal inclina a cabeça para {cible}", nil, nil, "tete" }, { "observa {cible} por um longo momento", nil, "pnj", "yeux", weak = true },
    { "fica imóvel a poucos passos de {cible}", nil, "monte", "corps", weak = true }, { "surge sem ruído ao lado de {cible}", nil, "monte auberge pnj", "corps", weak = true },
    { "esboça uma saudação para {cible}", nil, nil, "main" }, { "toca a borda do capuz ao passar por {cible}", nil, nil, "main" },
    { "volta lentamente os olhos para {cible}", nil, nil, "yeux" }, { "murmura um cumprimento a {cible}", nil, nil, "voix", mute = true },
    { "contorna {cible} sem desviar os olhos", "inconnu", "monte auberge", "corps yeux" }, { "acena de longe para {cible}", nil, "pnj present", "corps main" },
    { "se inclina na direção de {cible}", nil, "monte", "corps contact", weak = true },
    { "desliza para junto de {cible}", "connu", "monte", "corps", weak = true }, { "aperta brevemente a mão de {cible}", "ami", "monte", "main contact", w = 2 },
    { "indica a {cible} uma cadeira vazia", "auberge", "pnj monte", "main chope", w = 2 }, { "empurra um copo na direção de {cible}", "auberge", "pnj monte", "main chope", w = 2 },
    { "atravessa a montaria no caminho de {cible}", "monte", "pnj", "corps", weak = true, w = 2 }, { "deixa que {cible} fale primeiro", "comptoir", nil, "voix", mute = true, w = 2 },
    { "faz a {cible} um sinal quase imperceptível", "garde", nil, "main", w = 2 }, { "baixa o capuz diante de {cible}", "present", nil, "main mine" },
    { "por fim dirige a palavra a {cible}", "present", nil, "voix", weak = true },
}
P.mysterious.manners = {
    { "sem dizer palavra", nil, nil, "voix", mute = true }, { "sem deixar transparecer nada", nil, nil, "mine" }, { "com um sorriso indecifrável", nil, nil, "mine" },
    { "sem sair das sombras", nil, "jour monte", "corps" }, { "com uma olhada por cima do ombro", nil, nil, "yeux" },
    { "e sussurra", nil, nil, "voix", voiced = true, quiet = true }, { "e murmura", nil, nil, "voix", voiced = true, quiet = true }, { "e diz bem baixo", nil, nil, "voix", voiced = true, quiet = true },
    { "contando as saídas", "auberge", nil, "yeux", w = 2 }, { "girando uma moeda entre os dedos", nil, nil, "main" },
    { "como se não sentisse o frio", "froid", nil, "froid mine", w = 2 }, { "sem uma gota de suor apesar do calor", "chaud", nil, "chaud mine", w = 2 },
    { "se perdendo de novo na multidão", "ville", "monte comptoir present", "corps", mute = true }, { "erguendo os olhos para as estrelas", "nuit dehors", nil, "yeux", w = 2 },
    { "amassando um raminho de erva entre os dedos", "herbes", nil, "main metier", w = 2 },
    { "como quem partilha um segredo", "ami", nil, "mine", w = 2 },
}
P.mysterious.speech = {
    { "{salutation}. Fale baixo." }, { "Eu estava à sua espera.", nil, "present pnj" }, { "Você não está aqui por acaso.", "inconnu" }, { "Estamos sendo observados. Sorria.", nil, "comptoir" },
    { "Já ouvi falar de você.", "inconnu" }, { "Seus passos fazem mais barulho do que você imagina.", "inconnu dehors" }, { "Você outra vez. O destino insiste.", "connu" },
    { "Eu sabia que nos veríamos de novo.", "connu" }, { "Você mudou desde a última vez.", "connu" },
    { "Com você eu baixo a guarda. Um pouco.", "ami", nil, nil, w = 2 }, { "Não esqueci o nosso segredo.", "ami", nil, nil, w = 2 },
    { "A aurora esconde mal o que a noite fez.", "matin" }, { "A noite tem ouvidos.", "nuit", nil, nil, w = 2 }, { "As sombras se alongam.", "soir", "auberge ville" },
    { "O frio engole qualquer rastro. Que conveniente.", "froid", nil, "froid", w = 2 }, { "Esta terra guarda bem os seus mortos.", "chaud", nil, "chaud", w = 2 }, { "Os mortos estão falando aqui. Escute.", "sombre", nil, nil, w = 3 },
    { "Não olhe para trás.", "dehors", "present pnj" }, { "Aprende-se tanto numa estalagem.", "auberge", nil, nil, w = 2 }, { "A multidão é o melhor dos esconderijos.", "ville", "comptoir" },
    { "A pedra se lembra. Você sabe disso melhor que eu.", "nain", "moinain", nil, w = 2 }, { "Nossos pais selaram portas que não devem ser abertas.", "nain moinain", nil, nil, w = 2 },
    { "Um dia suas engrenagens vão delatar você.", "gnome", nil, nil, w = 2 }, { "Você viu florestas crescerem. Eu vi segredos.", "elfe", "moielfe", nil, w = 2 },
    { "Os humanos esquecem depressa. Eu não.", "humain", "moihumain pnj", nil, w = 2 }, { "Sua fúria fala antes de você.", "orc", "pnj", nil, w = 2 },
    { "Seus loas sussurram alto hoje.", "troll", "moitroll pnj", nil, w = 2 }, { "Seu passo é pesado, mas nada lhe escapa.", "tauren", "moitauren pnj", nil, w = 2 },
    { "Você viu o outro lado. Precisamos conversar.", "mort", "moimort pnj", nil, w = 2 }, { "O vento me trouxe notícias suas.", "eolide", "moieolide pnj", nil, w = 2 },
    { "Você não é de fugir. Dá para ver.", "guerrier", nil, nil, w = 2 }, { "Sua fé tem resposta para tudo?", "pretre", nil, nil, w = 3 },
    { "O arcano deixa marcas em quem o toca.", "mage", nil, nil, w = 3 }, { "Sua sombra tem uma sombra própria.", "demoniste", nil, nil, w = 3 },
    { "Somos do mesmo ofício, creio eu.", "voleur inconnu", nil, nil, w = 2 }, { "Sua fera me notou.", "chasseur", nil, nil, w = 3 },
    { "Vi um grande pássaro ontem à noite. Era você?", "druide", "monte", nil, w = 3 }, { "A Luz vê muito. Não tudo.", "paladin", "moipaladin", nil, w = 2 },
    { "Cure, mas lembre-se do que viu.", "soigneur connu", nil, nil, w = 2 }, { "Um olhar desses, tão cedo na vida.", "jeune", nil, nil, w = 2 },
    { "Você sabe coisas que não diz.", "aguerri", nil, nil, w = 2 }, { "Entre os nossos, podemos falar. Um pouco.", "guilde", nil, nil, w = 2 },
    { "Você ouve de tudo. O que ouviu?", "aubergiste", nil, nil, w = 4 }, { "Uma boa lâmina não conta histórias. As suas são boas?", "forgeron", nil, nil, w = 4 },
    { "Tem alguma coisa que você não deixa à mostra?", "marchand", nil, nil, w = 4 }, { "Quem passou por aqui esta noite?", "garde nuit", nil, nil, w = 4 },
    { "Fique de olhos abertos. Tenho meus motivos.", "garde", nil, nil, w = 3 }, { "Seus animais estão inquietos. Por que será?", "ecurie", nil, nil, w = 4 },
    { "Ensine-me o que não está nos livros.", "maitre", nil, nil, w = 4 }, { "A água esconde muitas coisas.", "pecheur", nil, nil, w = 4 },
    { "Ninguém andou perguntando pelos meus cofres, espero.", "banquier", nil, nil, w = 4 },
    { "Você sabe por que estou aqui. Ou vai saber.", "pnj" }, { "Não me pergunte nada, e pouco perguntarei.", "pnj" }, { "Fale baixo. Estas paredes têm amigos.", "pnj ville" },
    { "Disseram que posso confiar em você.", "pnj", "bienvu" }, { "Um rosto conhecido. Isso vale alguma coisa.", "pnj bienvu", nil, nil, w = 2 },
    { "Há algo que você não me contou.", "connu" }, { "Não pergunte por onde andei.", "ami", nil, nil, w = 2 },
    { "Interessante.", "inconnu" }, { "Precisamos conversar, você e eu.", nil, "pnj" }, { "Certos encontros estão escritos.", nil, "pnj" }, { "Você me notou. Isso é raro.", "inconnu", "monte" },
    { "Nada se perde. Só se esconde." }, { "Você tem cara de quem traz uma pergunta." }, { "Caminhe um pouco comigo.", "dehors", "monte pnj" }, { "Sente-se. De costas para a parede.", "auberge", "pnj", "chope", w = 2 },
    { "O que você veio procurar, de verdade?", nil, "pnj" }, { "A estrada me disse que alguém vinha.", "dehors", "pnj" }, { "Uma hora tranquila. Aproveite." }, { "Vai tudo bem? Tem certeza?" },
    -- Introductions
    { "{moi}. Esqueça, se conseguir.", "present" }, { "Pode me chamar de {moi}. Por hoje basta.", "present" }, { "{moi}. Você não ouviu isso de mim.", "present" },
    { "Sou {moi}. O resto virá com o tempo.", "present" }, { "Uns me chamam de {moi}. Outros, de coisa pior.", "present" }, { "{moi}. E você não me é de todo {estranho|estranha}.", "present" },
    { "Meu nome é {moi}. Eis um segredo entregue.", "present" }, { "{moi}. Lembre-se de quem falou primeiro.", "present" }, { "{moi}, alguém de passagem que sabe ouvir.", "present" },
    { "{moi}. Em certos lugares, o nome abre portas.", "present", "jeune" }, { "Sou {moi}. Sente-se e fale baixo.", "present auberge", nil, "chope", w = 2 },
    { "{moi}. Trabalho o metal, e não digo para quê.", "present forge", nil, "metier", w = 2 },
}

---------------------------------------------------------------- Mysterious: the other gestures
P.mysterious.gestures = {
friend = {
acts = {
    { "concede a {cible} um raro sorriso", nil, nil, "mine" }, { "pousa dois dedos no pulso de {cible}", nil, "monte", "main contact", weak = true },
    { "se aproxima de {cible} sem fazer ruído", nil, "monte", "corps", weak = true }, { "lança a {cible} um olhar cúmplice", nil, nil, "yeux" },
    { "segura por um instante o ombro de {cible}", nil, "monte trophaut", "main contact" }, { "abre lugar para {cible} ao seu lado", nil, "monte", "corps main" },
    { "inclina a cabeça para {cible} como para {um velho|uma velha} cúmplice", nil, nil, "tete" }, { "refreia a montaria para seguir ao lado de {cible}", "monte", nil, "corps", weak = true, w = 2 },
},
manners = {
    { "com algo próximo de ternura", nil, nil, "mine" }, { "sem parecer [surpreso|surpresa]", nil, nil, "mine yeux" }, { "baixando o capuz", nil, nil, "main" }, { "olhando em volta", nil, nil, "yeux" },
},
speech = {
    { "Eu sabia que você voltaria." }, { "Aí está você. Acabou a espera." }, { "Muita coisa mudou desde a última conversa." }, { "Sentiram sua falta. Não repita isso." },
    { "Guardei uma coisa para você ouvir." }, { "Seu silêncio começava a me inquietar." }, { "A estrada devolve o que toma emprestado." }, { "Ainda entre os vivos. Ótimo.", nil, "mort" },
    { "Certos rostos não se esquecem." }, { "Sente-se perto. Tenho novidades.", "auberge", "monte", nil, w = 2 }, { "Temos assuntos pendentes, você e eu." },
    { "Perguntei por você às sombras. Foram vagas." }, { "Menos olhos sobre nós do que da última vez. Bom." }, { "Você tem ar de quem traz histórias." }, { "Nunca duvidei. Quase nunca." },
    { "Sua fera me reconheceu antes de você.", "chasseur", nil, nil, w = 2 }, { "Suas cartas seguem escondidas, espero.", "voleur", nil, nil, w = 2 }, { "Seus demônios ainda não vieram cobrar.", "demoniste", nil, nil, w = 2 },
    { "O clã fala de você, aos sussurros.", "nain moinain", nil, nil, w = 2 }, { "{Um amigo|Uma amiga} vale mais que cem informantes." },
} },
toast = {
acts = {
    { "ergue o copo para {cible} sem desviar os olhos", nil, nil, "main chope yeux" }, { "encosta a borda da taça na de {cible}", nil, "monte", "main chope" },
    { "gira a taça uma vez antes de levantá-la para {cible}", nil, nil, "main chope" }, { "faz uma taça cheia deslizar até {cible}", "auberge", "monte", "main chope", w = 2 },
    { "inclina o cantil na direção de {cible}", nil, "auberge", "main chope" }, { "bebe em silêncio à saúde de {cible}", nil, nil, "main chope voix", mute = true },
    { "ergue de leve o copo na direção de {cible}", nil, nil, "main chope" },
},
manners = {
    { "com um meio sorriso", nil, nil, "mine" }, { "sem {o|a} perder de vista", nil, nil, "yeux" }, { "com uma olhada para a porta", "auberge", nil, "yeux" }, { "sem pressa", nil, nil, "corps mine" },
},
speech = {
    { "Aos ausentes." }, { "Ao que não se diz." }, { "Aos segredos que levamos conosco." }, { "A quem está ouvindo." }, { "Que seus inimigos durmam mal." },
    { "Ao próximo encontro, onde quer que ele nos ache." }, { "À paciência." }, { "Beba. Não está envenenado. Desta vez." }, { "Às dívidas, pagas ou não." }, { "Às estradas que nenhum mapa mostra." },
    { "À noite, que guarda as confidências.", "nuit", nil, nil, w = 2 }, { "Às sombras, velhas amigas minhas." }, { "Não diga nada. Apenas beba." }, { "Aos nomes que não pronunciamos." },
    { "À sorte, que nos deve uma." }, { "Contra o frio, e outras coisas.", "froid", nil, "froid", w = 2 }, { "A uma gota de frescor nesta fornalha.", "chaud", nil, "chaud", w = 2 },
    { "À pedra, e ao que dorme debaixo dela.", "nain", nil, nil, w = 2 }, { "Ao lobo na soleira. Que passe.", "sombre" }, { "Ao que fingimos não saber." },
} },
battle = {
acts = {
    { "dirige a {cible} um único aceno", nil, nil, "tete" }, { "saca a lâmina sem ruído ao lado de {cible}", nil, "monte", "main" },
    { "ergue a mão pedindo silêncio a {cible}", nil, nil, "main" }, { "troca um longo olhar com {cible}", nil, nil, "yeux" },
    { "se posiciona atrás de {cible}", nil, "monte", "corps", weak = true }, { "aponta o perigo a {cible}", nil, nil, "main" },
    { "traça um sinal no ar na direção de {cible}", nil, nil, "main" }, { "partilha com {cible} um sorriso discreto", nil, nil, "mine" },
},
manners = {
    { "puxando o capuz sobre os olhos", nil, nil, "main" }, { "sem sombra de medo", nil, nil, "mine" }, { "de olhos na escuridão", nil, nil, "yeux" }, { "agachando-se de leve", nil, "monte", "corps" },
},
speech = {
    { "Ainda não nos viram." }, { "Ataque quando eu me mover." }, { "Em silêncio. Depois, tudo de uma vez." }, { "Desconfie do que cair fácil demais." }, { "Já vi como isso termina. Quase tudo." },
    { "Fique onde eu possa encontrar você." }, { "Que venham até nós." }, { "Um de nós sabe o que fazer. Fique perto." }, { "O medo é útil. Guarde um pouco." }, { "Sem heroísmos. Só resultados." },
    { "Respire. Espere. Agora.", nil, "moimort" }, { "A sorte deles acabou." }, { "Vigie a esquerda. A direita é minha." }, { "Você traz o fogo, eu trago a surpresa.", "mage", nil, nil, w = 2 },
    { "Mantenha meu fôlego, e talvez ganhe meus segredos.", "soigneur", "moimort", nil, w = 2 }, { "Faça barulho. Prefiro que olhem para você.", "guerrier", nil, nil, w = 2 }, { "Você sabe onde ferir.", "voleur", nil, nil, w = 2 },
    { "Mande sua fera pelas costas deles.", "chasseur", nil, nil, w = 2 }, { "Faça como eu, e nada além.", "jeune", nil, nil, w = 2 }, { "Vá na frente. Eu vejo o que lhe escapar.", "aguerri", nil, nil, w = 2 },
    { "Ouça o que ouvir, não volte atrás." },
} },
victory = {
acts = {
    { "guarda a arma com uma olhada para {cible}", nil, nil, "main yeux" }, { "dá a {cible} a sombra de um sorriso", nil, nil, "mine" },
    { "examina {cible} da cabeça aos pés", nil, nil, "yeux", weak = true }, { "acena devagar com a cabeça para {cible}", nil, nil, "tete" },
    { "limpa a lâmina enquanto observa {cible}", nil, nil, "main", weak = true }, { "vai para junto de {cible}", nil, "monte", "corps", weak = true },
    { "saúda {cible} com dois dedos", nil, nil, "main" }, { "corre os olhos pelo terreno antes de se voltar para {cible}", nil, nil, "yeux corps", weak = true },
},
manners = {
    { "nem sequer ofegante", nil, "moimort", "voix mine" }, { "com ar satisfeito", nil, nil, "mine" }, { "e diz em voz baixa", nil, nil, "voix", voiced = true, quiet = true }, { "sacudindo o pó do manto", nil, nil, "main" },
},
speech = {
    { "Está feito." }, { "Nenhuma testemunha além de nós." }, { "Como eu previ. Quase." }, { "Você esconde bem os seus talentos." }, { "Não nos demoremos." },
    { "Isso podia ter acabado de outro jeito." }, { "Você não viu nada de estranho? Ótimo." }, { "Esses não vão contar história." }, { "A sorte esteve do nosso lado." }, { "Vou me lembrar de como você luta." },
    { "Agora, silêncio. Foi bem merecido." }, { "Formamos uma boa dupla." }, { "Algo me diz que foi só o começo." }, { "Olhe as sombras antes de descansar." }, { "Você não fugiu. Anotei." },
    { "Com as suas artes não se brinca.", "mage", nil, nil, w = 2 }, { "Você manteve a morte longe de nós.", "soigneur", nil, nil, w = 2 }, { "Seu demônio gostou disso até demais.", "demoniste", nil, nil, w = 2 },
    { "Mais do que eu esperava de alguém tão jovem.", "jeune", nil, nil, w = 2 }, { "Agora entendo por que falam de você.", "aguerri", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "inclina a cabeça para {cible}", nil, nil, "tete", weak = true }, { "murmura um agradecimento a {cible}", nil, nil, "voix", mute = true },
    { "pousa a mão no peito diante de {cible}", nil, nil, "main", weak = true }, { "sustenta o olhar de {cible}", nil, nil, "yeux", weak = true },
    { "agradece a {cible} com um lento aceno", nil, nil, "tete" }, { "toca a borda do capuz em agradecimento a {cible}", nil, nil, "main" },
    { "agradece a {cible} num fio de voz", nil, nil, "voix mine", mute = true }, { "aperta a mão de {cible} com gratidão", nil, "monte", "main contact" },
},
manners = {
    { "com rara franqueza", nil, nil, "mine" }, { "com um meio sorriso", nil, nil, "mine" }, { "e diz depois de uma longa pausa", nil, nil, "voix", voiced = true }, { "de modo que ninguém mais veja", nil, nil, "corps" },
},
speech = {
    { "Devo essa a você. Raramente digo isso." }, { "Um dia eu retribuo." }, { "[Obrigado|Obrigada]. Vou lembrar quem estava lá." }, { "Uma gentileza. Coisa rara. [Obrigado|Obrigada]." }, { "Você tem meu agradecimento, e meu silêncio." },
    { "[Obrigado|Obrigada]. Fica anotado." }, { "Eu não esperava por isso. [Obrigado|Obrigada]." }, { "Considere-me em dívida." }, { "[Obrigado|Obrigada]. Quando precisar de uma sombra, chame." }, { "Agradeço. Não peça mais que isso." },
    { "Você ganhou um pouco da minha confiança. [Obrigado|Obrigada]." }, { "Isso não será esquecido. [Obrigado|Obrigada]." }, { "[Obrigado|Obrigada]. Você nunca me viu tão [grato|grata]." }, { "[Obrigado|Obrigada]. Você é melhor do que finge ser." }, { "Fico em dívida." },
    { "[Obrigado|Obrigada]. Sua discrição vale tanto quanto o resto.", "aubergiste", nil, nil, w = 4 }, { "[Obrigado|Obrigada]. Serviço limpo, e sem perguntas.", "forgeron", nil, nil, w = 4 }, { "[Obrigado|Obrigada]. Nunca fizemos negócio, você e eu.", "marchand", nil, nil, w = 3 },
    { "[Obrigado|Obrigada] por ver o que outros deixam passar.", "garde", nil, nil, w = 4 }, { "[Obrigado|Obrigada] pela lição, e pelo que havia por trás dela.", "maitre", nil, nil, w = 4 }, { "[Obrigado|Obrigada]. Guarde tudo tão bem quanto sempre.", "banquier", nil, nil, w = 4 },
    { "Agradeço. Isso fica entre nós.", "ami" },
} },
farewell = {
acts = {
    { "se esgueira para longe com um último olhar a {cible}", nil, "monte", "corps yeux depart", mute = true }, { "puxa o capuz e faz um aceno a {cible}", nil, nil, "main tete" },
    { "recua um passo com uma leve mesura a {cible}", nil, "monte", "corps", weak = true }, { "ergue dois dedos para {cible} em despedida", nil, nil, "main" },
    { "inclina a cabeça em sinal de adeus a {cible}", nil, nil, "tete" }, { "se despede de {cible} com um único olhar", nil, nil, "yeux", mute = true },
    { "deixa uma moeda na mesa e faz um aceno a {cible}", "auberge", "pnj monte", "main", w = 2 }, { "faz um sinal a {cible} e some com a montaria no crepúsculo", "monte soir", nil, "corps main depart", mute = true, w = 2 },
    { "murmura palavras de despedida a {cible}", nil, nil, "voix", mute = true }, { "ergue a mão para {cible} e recua", nil, "monte", "main corps" },
},
manners = {
    { "sem olhar para trás", nil, nil, "yeux", mute = true, after = "depart" }, { "sem deixar transparecer nada", nil, nil, "mine" }, { "tão em silêncio quanto chegou", nil, nil, "corps", mute = true }, { "com uma última olhada em volta", nil, nil, "yeux" },
},
speech = {
    { "Ainda nos veremos." }, { "Até a estrada cruzar a nossa outra vez." }, { "Eu nunca estive aqui. Adeus." }, { "Cuidado com as costas. Adeus." }, { "Vá sem que vejam você." },
    { "Adeus. Ouvirei falar de você." }, { "Até a próxima. Sempre há uma próxima." }, { "Que seus segredos continuem guardados." }, { "Cuidado com quem você confia. Adeus." }, { "Preciso ir. Não pergunte para onde." },
    { "Durma um sono leve. Adeus.", "nuit", "pnj mort" }, { "A noite me chama a outro lugar. Adeus.", "soir" }, { "Não fique {sozinho|sozinha} por aqui. Adeus.", "sombre", "pnj", nil, w = 3 },
    { "Adeus. A neve há de cobrir meus rastros.", "froid dehors", nil, "froid", w = 2 }, { "Que sua forja guarde seus segredos. Adeus.", "forgeron", nil, nil, w = 3 },
    { "Se perguntarem, você não me viu. Adeus.", "pnj" }, { "Boa vigília. Adeus.", "garde", nil, nil, w = 3 },
    { "Adeus. Pense no que eu disse, e no que não disse." }, { "Que as sombras protejam você. Adeus." }, { "Até breve, talvez. Adeus." }, { "Pise de leve. Adeus." }, { "Nosso assunto está encerrado. Por ora. Adeus." },
} },
}

---------------------------------------------------------------- Jovial: greetings, introductions, townsfolk
P.jovial.acts = {
    { "acena com entusiasmo para {cible}", nil, "comptoir", "main" }, { "cumprimenta {cible} [todo|toda] sorrisos", nil, nil, "mine" },
    { "se ilumina ao ver {cible}", "connu", nil, "mine yeux" },
    { "sacode a mão bem acima da cabeça para {cible}", nil, "comptoir", "main" }, { "faz a {cible} uma reverência exagerada", nil, "monte", "corps" }, { "vai saltitando até {cible}", nil, "monte auberge comptoir moitauren moiorc moimort", "corps" },
    { "se achega a {cible}", nil, "monte", "corps", weak = true }, { "chama {cible} com alegria", nil, nil, "voix", weak = true }, { "bate palmas ao ver {cible}", nil, nil, "main yeux" },
    { "recebe {cible} de braços escancarados", "connu", "monte", "main" }, { "envolve {cible} num abraço apertado", "ami", "monte trophaut", "main contact", w = 2 }, { "assobia para chamar a atenção de {cible}", nil, "pnj", "voix mine" },
    { "dá uma piscadela para {cible}", nil, nil, "yeux" }, { "oferece a {cible} o melhor dos seus sorrisos", nil, nil, "mine" }, { "vai dando pulinhos ao encontro de {cible}", nil, "monte comptoir moitauren moimort moiorc", "corps", weak = true },
    { "levanta a caneca nas alturas para {cible}", "auberge", "pnj", "main chope", w = 2 }, { "chega para o canto do banco e abre lugar a {cible}", "auberge", "pnj monte", "corps chope", w = 2 },
    { "faz a montaria dar uma volta em torno de {cible}", "monte dehors", "pnj", "corps", w = 3 }, { "agarra a mão de {cible} e sacode sem parar", "present", "monte", "main contact" }, { "estende a mão a {cible} [todo animado|toda animada]", "present", "monte", "main mine" },
    { "tamborila uma musiquinha no balcão de {cible}", "comptoir", "monte", "main", w = 2 }, { "bate uma continência de brincadeira para {cible}", "garde", "monte", "main corps", w = 3 },
}
P.jovial.manners = {
    { "com um sorrisão", nil, nil, "mine" }, { "rindo", nil, nil, "voix mine" }, { "cantarolando", nil, nil, "voix", mute = true }, { "sem conseguir parar [quieto|quieta]", nil, "monte auberge moitauren moimort", "corps mine" },
    { "quase tropeçando nos próprios pés", nil, "monte auberge moitauren", "corps" }, { "e anuncia bem alto", nil, "moitauren moimort", "voix", voiced = true, loud = true }, { "e exclama", nil, "moitauren moimort", "voix", voiced = true, loud = true },
    { "se espreguiçando feito gato", "matin", "monte moimort moinain moiorc moitauren", "main corps", w = 2 }, { "e sussurra alto demais", "nuit auberge", nil, "voix", w = 2, voiced = true },
    { "soprando os dedos gelados", "froid", "moimort", "main froid voix", w = 2 }, { "se abanando com a mão", "chaud", "moimort", "main chaud", w = 2 }, { "derramando um tantinho de cerveja", "auberge", nil, "chope main", w = 2 },
    { "abrindo caminho aos cotovelos na multidão", "ville", "monte comptoir", "corps main" }, { "limpando as mãos cheias de fuligem", "forge", nil, "main metier", w = 2 }, { "de picareta ainda no ombro", "mine dehors", nil, "metier main" },
    { "brandindo a vara de pesca", "peche dehors", nil, "metier main", w = 2 }, { "lá do alto da sela", "monte", nil, "corps", w = 2 },
}
P.jovial.speech = {
    { "{salutation}, {amigo|amiga}!", nil, "present mysterious" }, { "{salutation}! Que bons ventos trazem você?", nil, "pnj mysterious" }, { "Que encontro esplêndido!", "inconnu", "mysterious" }, { "Você tem cara de boa companhia!", "inconnu", "mysterious" }, { "Uma cara nova, até que enfim!", "inconnu", "mysterious" },
    { "Ora, ora, olha quem apareceu!", "connu", "mysterious" }, { "Bem na hora, eu já estava no tédio!", "connu", "mysterious" }, { "E então, quais são as novidades?", "connu" }, { "Ah, que saudade de você!", "ami", "mysterious", w = 2 }, { "Até que enfim! Pode ir contando tudo!", "ami", "mysterious", w = 2 },
    { "Já de pé? Achei que só eu fizesse isso!", "matin", "pnj mysterious" }, { "As melhores histórias começam de noite!", "nuit", "mysterious" }, { "Já é quase hora do jantar, não é?", "soir", "auberge" },
    { "Belo dia para ficar debaixo das cobertas!", "froid", "nuit mysterious", "froid", w = 2 }, { "Dá para fritar um ovo nessas pedras!", "chaud jour", "mysterious", "chaud", w = 2 }, { "Lugar encantador. Meio morto, talvez?", "sombre", nil, nil, w = 3 },
    { "A primeira rodada é minha!", "auberge", "pnj mysterious", "chope", w = 2 }, { "Dia lindo para um passeio!", "dehors jour", "pnj sombre froid chaud mysterious" }, { "Numa cidade dessas a gente se perde!", "ville", "mysterious" },
    { "Um anão! A noite está salva!", "nain homme soir", "moinain pnj mysterious", w = 3 }, { "Nós, os barbudos, nos entendemos!", "nain homme barbe", "mysterious", w = 3 }, { "Diga que nada está para explodir!", "gnome", "mysterious", w = 3 },
    { "Vocês não envelhecem nunca, não?", "elfe", "moielfe pnj", nil, w = 2 }, { "Ah, os humanos! Sempre com pressa!", "humain", "moihumain pnj mysterious", w = 2 }, { "Vamos, um sorriso! Pequenininho!", "orc", "pnj mysterious", w = 2 },
    { "Adorei o que você fez no cabelo!", "troll", "pnj mysterious", w = 2 }, { "Ao seu lado, a gente sempre fica na sombra!", "tauren", "moitauren pnj mysterious", w = 2 }, { "Que aparência ótima! Não, sério, eu insisto!", "mort", "pnj mysterious", w = 2 }, { "E aí, o tempo anda bom lá em cima?", "eolide", "moieolide pnj", nil, w = 2 },
    { "Que ombros! Depois me lembre de ficar atrás de você!", "guerrier", "petit mysterious", w = 2 },
    { "Um truquezinho de mágica para a viagem?", "mage", nil, nil, w = 3 }, { "Por acaso você não viu minha bolsa de moedas?", "voleur", nil, nil, w = 3 }, { "Posso fazer carinho na sua fera?", "chasseur", nil, nil, w = 3 },
    { "Seu demônio está emburrado ou é a cara dele mesmo?", "demoniste", nil, nil, w = 3 }, { "Urso, gato... a gente nunca sabe com quem fala!", "druide", "mysterious", w = 3 }, { "Com você por perto, posso relaxar!", "soigneur", "druide mysterious", w = 2 },
    { "Que armadura! Dava para ver você de longe!", "maille", "pnj mysterious" }, { "Primeira viagem? Você vai adorar!", "jeune", "pnj mysterious", w = 2 }, { "Você deve ter cada história para contar!", "aguerri", "pnj mysterious", w = 2 },
    { "Viva as nossas cores!", "guilde", "mysterious", w = 2 }, { "Passe lá, que eu faço um bom preço no ferro!", "forge maille", "pnj mysterious", "metier" },
    { "Senti o cheiro da comida lá da rua!", "aubergiste", "mysterious", w = 4 }, { "A sua melhor cerveja, e a pior também!", "aubergiste", "mysterious", "chope", w = 3 }, { "Ah, a doce canção do martelo!", "forgeron", "mysterious", w = 4 },
    { "Pode me tentar, que hoje estou de bom humor!", "marchand", "mysterious", w = 4 }, { "Descansar, soldado!", "garde", "mysterious", w = 4 }, { "Tudo sossegado? Esplêndido!", "garde", "mysterious", w = 3 }, { "Que belezuras você tem aí!", "ecurie", "mysterious", w = 4 },
    { "Voltei! [Seu|Sua] pior aprendiz!", "maitre", "mysterious", w = 4 }, { "E aí, estão mordendo?", "pecheur", nil, nil, w = 4 }, { "Vim ver se minhas moedas tiveram filhotes!", "banquier", "mysterious", w = 4 },
    { "Belo dia para um dedo de prosa, não?", "pnj jour" }, { "Minha manhã já melhorou!", "pnj bienvu matin", "mysterious", w = 2 }, { "Sempre firme no seu posto!", "pnj", "mysterious" },
    { "Ah, justo quem eu queria ver!", "connu", "pnj mysterious" }, { "Que alegria ver gente!", nil, "pnj mysterious" }, { "Esse sorriso pega?", nil, "pnj" }, { "Adivinhe quem está de ótimo humor!", nil, "pnj mysterious" },
    { "Pode chegar, eu só mordo pão!", nil, "pnj mysterious" }, { "Soube da última? Nem eu!", nil, "pnj mysterious" }, { "Aposto que você ia mesmo dizer oi!", nil, "pnj mysterious" }, { "Ora, é a minha estrela da sorte em pessoa!", nil, "pnj mysterious" },
    { "E então, como vai a grande aventura?", "connu" }, { "Eu reconheceria você no meio de mil!", "connu", "mysterious" }, { "Preciso dos seus talentos, e de um pouco de paciência!", "pnj", "mysterious" }, { "Tem cinco minutos? Digamos dez!", "pnj", "mysterious" },
    { "É aqui que se encontra a gente simpática?", "pnj" }, { "Voltei, e não tem para onde fugir!", "pnj bienvu", "mysterious" }, { "Nem se mexa, você está {perfeito|perfeita} aí!", "pnj", "mysterious" },
    -- Introductions
    { "Eu sou {moi}! E você?", "present", "mysterious" }, { "{moi}! Muito prazer!", "present", "mysterious" }, { "{moi}! Está com fome? Eu sempre estou!", "present auberge", "moimort mysterious", w = 2 }, { "Pode me chamar de {moi}, todo mundo chama!", "present", "mysterious" },
    { "{moi}! Guarde esse nome, ainda vai virar canção!", "present", "mysterious" }, { "Sou {moi}, e não mordo!", "present", "mysterious" }, { "{moi}! Vai um golinho, não vai?", "present auberge", "mysterious", "chope", w = 2 },
    { "{moi}, das forjas e da boa risada!", "present forge", "mysterious", "metier", w = 2 }, { "{moi}! Pronto, já nos conhecemos!", "present", "mysterious" },
    { "{moi}! Fácil de lembrar, difícil de esquecer!", "present", "mysterious" }, { "Me chamam de {moi}, geralmente na hora de comer!", "present", "mysterious" }, { "{moi}, para servir e divertir!", "present", "mysterious" }, { "[Encantado|Encantada]! Meu nome é {moi}!", "present", "mysterious" },
}

---------------------------------------------------------------- Jovial: the other gestures
P.jovial.gestures = {
friend = {
acts = {
    { "escancara os braços ao ver {cible}", nil, "monte", "main" }, { "esmaga {cible} num abraço de urso", nil, "monte trophaut", "main contact" },
    { "cai na risada ao avistar {cible}", nil, nil, "voix mine", weak = true }, { "corre até {cible}", nil, "monte", "corps", weak = true },
    { "dá uns tapas alegres nas costas de {cible}", nil, "monte trophaut", "main contact" }, { "faz uma dancinha ao ver {cible}", nil, "monte moimort moiorc moitauren", "corps" },
    { "agarra as duas mãos de {cible}", nil, "monte", "main contact", weak = true }, { "abre um sorriso radiante para {cible}", nil, nil, "mine" },
    { "pula da sela para cumprimentar {cible}", "monte", nil, "corps", w = 2 },
},
manners = {
    { "sorrindo de orelha a orelha", nil, nil, "mine" }, { "com lágrimas de alegria", nil, "moimort", "yeux" }, { "quase {o|a} derrubando", nil, nil, "corps", after = "contact" }, { "gargalhando", nil, nil, "voix mine" },
},
speech = {
    { "{salutation}! Há quanto tempo!", nil, "mysterious" }, { "Ah, o dia está melhorando!", nil, "nuit mysterious" }, { "Minha cara favorita no mundo todo!", nil, "mysterious" }, { "Eu estava justamente pensando em você!", nil, "mysterious" },
    { "Onde você andava se escondendo?" }, { "Você me deve umas cem histórias!", nil, "mysterious" }, { "Agora virou festa!", nil, "mysterious" }, { "Eu quase dei o seu lugar para outro!", nil, "mysterious" },
    { "Olha só, {inteiro|inteira}!", nil, "mysterious" }, { "Você não mudou nada! Que sorte!", nil, "mysterious" }, { "Chega aqui, sua peça rara!", nil, "mysterious" }, { "Que notícias traz da estrada?" },
    { "Não vai me dizer que andou se comportando!", nil, "mysterious" }, { "Puxe uma cadeira, isso vai levar a noite toda!", "auberge", "monte mysterious", w = 2 }, { "Você cresceu ou eu que encolhi?", "grand moipetit", nil, nil, w = 2 },
    { "Sua fera ainda gosta de mim?", "chasseur", nil, nil, w = 2 }, { "Depressa, escondam a prataria!", "voleur auberge", "mysterious", w = 2 }, { "Ainda não se transformou em ovelha?", "mage", nil, nil, w = 2 },
    { "Gente da família! Alguém role um barril!", "nain moinain auberge", "mysterious", w = 2 }, { "A diversão pode recomeçar!", nil, "mysterious" }, { "Guardei minhas piores piadas para você!", nil, "mysterious" }, { "Alguém me belisque!", nil, "mysterious" },
    { "De volta, e mais {bonito|bonita} do que nunca!", nil, "mysterious" },
} },
toast = {
acts = {
    { "bate a caneca na de {cible}", nil, "monte", "main chope" }, { "ergue a caneca para {cible}", nil, nil, "main chope" },
    { "sobe num banco para brindar a {cible}", "auberge", "monte moiorc moitauren moimort", "corps chope", w = 2 }, { "faz uma caneca transbordando deslizar até {cible}", "auberge", "monte", "main chope", w = 2 },
    { "vira a caneca de um gole só em honra de {cible}", nil, nil, "main chope voix", mute = true }, { "levanta o copo para {cible} com um floreio", nil, nil, "main chope" },
    { "passa o cantil a {cible}", nil, "auberge", "main chope" },
},
manners = {
    { "com uma piscadela", nil, nil, "yeux" }, { "de bigode de espuma", "auberge", nil, "mine" }, { "derramando metade", nil, nil, "corps" }, { "rindo à toa", nil, nil, "voix mine" }, { "com um grande floreio", nil, nil, "mine" },
},
speech = {
    { "Saúde!", nil, "mysterious" }, { "A você!", nil, "mysterious" }, { "À próxima rodada!", nil, "mysterious" }, { "Até o fundo!", nil, "mysterious" }, { "Aos amigos velhos e novos!", nil, "mysterious" }, { "Que sua bebida nunca acabe!", nil, "mysterious" },
    { "A nós, que somos maravilhosos!", nil, "mysterious" }, { "À boa companhia e às canções ruins!", nil, "mysterious" }, { "A quem estiver pagando!", nil, "mysterious" }, { "Mais uma, e depois mais uma!", nil, "mysterious" }, { "À sua saúde, e ao que sobrou da minha!", nil, "mort mysterious" },
    { "O primeiro que cair dorme debaixo da mesa!", "auberge", "mysterious" }, { "Ao que quer que estivéssemos comemorando!", nil, "mysterious" }, { "Beba, que só melhora!", nil, "mysterious" }, { "Aos pés que ainda acham o caminho de casa!", nil, "moitauren mysterious" },
    { "Ao cervejeiro, um verdadeiro herói!", nil, "mysterious" }, { "À cerveja anã, e que a gente sobreviva!", "nain", "mysterious", w = 2 }, { "A alguma coisa sem gosto de óleo de máquina!", "gnome", "mysterious", w = 2 },
    { "Essa aqui descongela até o dedão!", "froid", "moimort moitauren mysterious", "froid", w = 2 }, { "Beba antes que ferva!", "chaud", "mysterious", "chaud", w = 2 }, { "Às nossas cores, e que nunca desbotem!", "guilde", "mysterious", w = 2 },
    { "Não é tarde, é cedo!", "nuit", "mysterious" }, { "Saúde, saúde e mais saúde!", nil, "mysterious" },
} },
battle = {
acts = {
    { "dá uma piscadela para {cible}", nil, nil, "yeux" }, { "rodopia a arma para {cible} ver", nil, "monte", "main" },
    { "bate o punho no de {cible}", nil, "monte trophaut", "main contact" }, { "sorri de lado para {cible}", nil, nil, "mine", weak = true },
    { "saltita na ponta dos pés ao lado de {cible}", nil, "monte moimort moiorc moitauren", "corps", weak = true }, { "saúda {cible} com um floreio", nil, nil, "main" },
    { "cutuca {cible} e aponta a encrenca adiante", nil, "monte trophaut", "main contact", weak = true }, { "faz sinal de positivo para {cible}", nil, nil, "main" },
},
manners = {
    { "assobiando enquanto confere as correias", nil, nil, "voix main", mute = true }, { "com um sorriso destemido", nil, nil, "mine" }, { "pulando de um pé para o outro", nil, "monte", "corps" }, { "soltando os ombros", nil, nil, "corps" },
},
speech = {
    { "Quem cair primeiro paga a rodada!", nil, "mysterious" }, { "Vamos, é bom para esticar as pernas!", nil, "mysterious" }, { "Vê se deixa um ou dois para mim!", nil, "mysterious" }, { "Sorria, eles odeiam isso!", nil, "mysterious" }, { "O que poderia dar errado?" },
    { "Estou com um bom pressentimento!", nil, "mysterious" }, { "O último a chegar é um murloc!", nil, "mysterious" }, { "Vamos dar um espetáculo!", nil, "mysterious" }, { "Calma, já fiz isso pelo menos uma vez!", nil, "mysterious" }, { "Aposto corrida até o grandão!", nil, "mysterious" },
    { "Se eu gritar, é tática!", nil, "mysterious" }, { "Só não me deixem passar vergonha!", nil, "mysterious" }, { "Tem jantar depois, então nada de morrer!", nil, "moimort mysterious" }, { "Feitiços a postos, e cuidado com minhas sobrancelhas!", "mage", "mysterious", w = 2 },
    { "Me remende sem estragar a minha beleza, sim?", "soigneur", nil, nil, w = 2 }, { "Você primeiro, que tem mais armadura!", "guerrier", "mysterious", w = 2 }, { "Avise a sua fera que estou do lado dela!", "chasseur", "mysterious", w = 2 },
    { "Você vai de fininho, e eu faço barulho!", "voleur", "mysterious", w = 2 }, { "Preste atenção, que depois tem pergunta!", "jeune", "mysterious", w = 2 }, { "Mostre aí como é que se faz!", "aguerri", "mysterious", w = 2 },
    { "Avante, rumo à glória e ao jantar!", nil, "mysterious" },
} },
victory = {
acts = {
    { "ergue um punho triunfante para {cible}", nil, nil, "main" }, { "aplaude {cible} com força", nil, nil, "main" },
    { "sacode a poeira e sorri para {cible}", nil, nil, "mine main" }, { "se larga no chão ao lado de {cible}", nil, "monte", "corps", weak = true },
    { "bate a palma da mão na de {cible}", nil, "monte trophaut", "main contact" }, { "faz a dança da vitória em volta de {cible}", nil, "monte moimort moiorc moitauren", "corps" },
    { "faz a {cible} uma grande reverência", nil, "monte", "corps" }, { "solta o ar com força e olha para {cible}", nil, nil, "mine yeux voix", weak = true },
},
manners = {
    { "rindo", nil, nil, "voix mine" }, { "ainda sem fôlego", nil, "moimort", "voix" }, { "fazendo pose de [herói|heroína]", nil, "monte", "corps" }, { "de olhos brilhando", nil, nil, "yeux" },
},
speech = {
    { "Mais uma vitória!", nil, "mysterious" }, { "Nem um arranhão! Bem, quase.", nil, "mysterious" }, { "Isso merece uma canção!", nil, "mysterious" }, { "Você viu aquilo? Diga que viu!", nil, "mysterious" }, { "Até que a gente leva jeito!", nil, "mysterious" },
    { "Só gritei duas vezes!", nil, "mysterious" }, { "Tudo isso, e antes do jantar!", "soir", "mysterious" }, { "Os bardos vão saber disso!", nil, "mysterious" }, { "Aquele tombo foi de propósito!", nil, "mysterious" }, { "Amanhã no mesmo horário?" },
    { "Eles não tiveram chance! Quase nenhuma.", nil, "mysterious" }, { "Você esteve {magnífico|magnífica}! Eu também!", nil, "mysterious" }, { "Meus joelhos querem ter uma conversinha comigo!", nil, "mysterious" }, { "Já está na hora de beber?", nil, "moimort" }, { "Eu conto aumentado, e você confirma!", nil, "mysterious" },
    { "Você remenda que é uma beleza!", "soigneur", "mysterious", w = 2 }, { "Me lembre de nunca irritar você!", "guerrier", "mysterious", w = 2 }, { "Esse cheiro é meu ou dos seus fogos de artifício?", "mage", nil, nil, w = 2 },
    { "Nada mau para começo de carreira! Nada mau mesmo!", "jeune", "mysterious", w = 2 }, { "Quando eu crescer, quero ser como você!", "aguerri", "mysterious", w = 2 }, { "Um petisco para a sua fera, e outro para mim!", "chasseur", "mysterious", w = 2 },
} },
thanks = {
acts = {
    { "agradece a {cible} de todo o coração", nil, "moimort", "mine" }, { "sacode a mão de {cible} com entusiasmo", nil, "monte", "main contact", weak = true },
    { "sorri de orelha a orelha para {cible}", nil, nil, "mine", weak = true }, { "sopra um beijo de gratidão para {cible}", "ami", "moiorc moitauren moimort", "main" },
    { "tira um chapéu imaginário para {cible}", nil, nil, "main" }, { "faz a {cible} uma reverência agradecida", nil, "monte", "corps" },
    { "dá tapinhas alegres no braço de {cible}", nil, "monte pnj", "main contact", weak = true }, { "aplaude {cible}", nil, nil, "main", weak = true },
    { "dá uma piscadela agradecida a {cible}", nil, nil, "yeux" },
},
manners = {
    { "e diz com uma risada contente", nil, nil, "voix mine", voiced = true }, { "[todo|toda] radiante", nil, nil, "mine" }, { "com um floreio", nil, nil, "corps" }, { "com as bochechas coradas", nil, "moimort", "mine" },
},
speech = {
    { "Mil vezes [obrigado|obrigada]!", nil, "mysterious" }, { "Você é um tesouro!", nil, "mysterious" }, { "[Obrigado|Obrigada]! Dá vontade de abraçar você!", nil, "mysterious" }, { "[Obrigado|Obrigada]! Ganhei o dia!", nil, "mysterious" }, { "Não precisava! Mas [obrigado|obrigada]!", nil, "mysterious" },
    { "[Obrigado|Obrigada]! Vou batizar uma caneca com o seu nome!", nil, "mysterious" }, { "Abençoadas sejam as suas botas, [obrigado|obrigada]!", nil, "tauren mysterious" }, { "[Obrigado|Obrigada]! Eu sabia que ia com a sua cara!", nil, "mysterious" }, { "[Obrigado|Obrigada], [obrigado|obrigada] e, mais uma vez, [obrigado|obrigada]!", nil, "mysterious" }, { "Você é uma maravilha! [Obrigado|Obrigada]!", nil, "mysterious" },
    { "[Obrigado|Obrigada]! A próxima rodada é minha!", nil, "aubergiste mysterious" }, { "[Obrigado|Obrigada]! Vou cantar seus feitos, muito mal!", nil, "mysterious" }, { "[Obrigado|Obrigada]! Fico devendo uma torta!", nil, "mysterious" }, { "Tanta bondade! Acho que vou chorar!", nil, "mysterious" }, { "Muito [agradecido|agradecida], de verdade!", nil, "mysterious" },
    { "[Obrigado|Obrigada]! A melhor estalagem em cem léguas!", "aubergiste", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Seu martelo faz milagres!", "forgeron", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Minha bolsa chora, mas eu não!", "marchand", "mysterious", w = 4 },
    { "[Obrigado|Obrigada] por manter os monstrengos lá fora!", "garde", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Faça um carinho neles por mim!", "ecurie", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Entendi quase tudo!", "maitre", "mysterious", w = 4 },
    { "[Obrigado|Obrigada]! Trate bem o meu tesourinho!", "banquier", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Que os gordos mordam a isca!", "pecheur", "mysterious", w = 4 }, { "[Obrigado|Obrigada]! Que sorte ter você!", "ami", "mysterious" },
} },
farewell = {
acts = {
    { "acena para {cible} até sumir de vista", nil, "monte", "main corps depart", mute = true }, { "dá um tchau animado a {cible}", nil, nil, "main" },
    { "faz a {cible} uma reverência de despedida", nil, "monte", "corps" }, { "dá um abraço de despedida em {cible}", nil, "pnj monte trophaut", "main contact" },
    { "sopra um beijo de adeus para {cible}", "ami", "moiorc moitauren moimort", "main" }, { "pisca para {cible} à guisa de adeus", nil, nil, "yeux" },
    { "vai embora andando de costas e acenando para {cible}", nil, "monte", "main corps depart", mute = true }, { "se despede alegremente de {cible}", nil, nil, "mine" },
    { "acena do alto da sela para {cible}", "monte", nil, "main", w = 3 },
},
manners = {
    { "e ainda tagarela", nil, nil, "voix", voiced = true }, { "com um sorrisão", nil, nil, "mine" }, { "cantarolando", nil, nil, "voix", mute = true }, { "quase dando de cara num poste", "ville", "monte", "corps yeux", after = "depart" },
},
speech = {
    { "Boa viagem e boa sorte!", nil, "pnj mysterious" }, { "E tente voltar {inteiro|inteira}!", nil, "pnj mysterious" }, { "Tchau! Não faça nada que eu não faria!", nil, "mysterious" }, { "Adeus! Morra de saudade!", nil, "moiorc mysterious" }, { "Até a próxima! Traga petiscos!", nil, "mysterious" },
    { "Pode ir! Tchau!", nil, "mysterious" }, { "Até já, criatura esplêndida!", nil, "moiorc mysterious" }, { "Vê se não some!", nil, "mysterious" }, { "Eu ficaria, mas meu estômago tem outros planos! Tchau!", nil, "moimort mysterious" }, { "Boa estrada e meias secas!", nil, "moitauren pnj mysterious" },
    { "Bons sonhos! Cuidado com os percevejos!", "nuit", "pnj mysterious" }, { "Tchauzinho! O jantar me espera!", "soir", "moimort moiorc mysterious" }, { "Fique no quentinho, ou pelo menos faça barulho! Tchau!", "froid", "mysterious", "froid", w = 2 }, { "Não deixe nada por aqui devorar você! Tchau!", "sombre", "pnj mysterious", w = 3 },
    { "Que sua cerveja nunca fique choca! Adeus!", "aubergiste", "mysterious", w = 4 }, { "Dê umas marteladas por mim! Tchau!", "forgeron", "mysterious", w = 4 }, { "Volto quando meus bolsos se recuperarem! Tchau!", "marchand", "mysterious", w = 4 },
    { "Nada de cochilar! Adeus!", "garde", "mysterious", w = 4 }, { "Dê boa-noite aos bichos por mim! Tchau!", "ecurie nuit", "mysterious", w = 3 }, { "Até a próxima lição! Adeus!", "maitre", "mysterious", w = 4 },
    { "Tchau! Não conte meus segredos a ninguém!", nil, "mysterious" }, { "Até mais, e [obrigado|obrigada] pela companhia!", nil, "mysterious" }, { "Adeus! Que suas botas nunca apertem!", nil, "tauren mysterious" }, { "Até! Tente não se divertir sem mim!", nil, "pnj mysterious" },
} },
}

---------------------------------------------------------------- The other peoples' voices (shared by the four tones)
V.Gnome = {
manners = {
    { "e chilreia", nil, "mysterious", "voix", voiced = true }, { "e dispara de um fôlego só", nil, "noble", "voix", voiced = true }, { "e solta com a vozinha aguda", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Alô, aí em cima!", "grand", "noble mysterious" }, { "Saudações! Tudo em perfeito funcionamento?", nil, "mysterious" }, { "Esplêndido, uma cobaia! Brincadeirinha.", nil, "noble mysterious pnj" }, { "Ora, não é uma feliz coincidência?" },
        { "Pelos meus cálculos, é hora de dizer olá." }, { "Não ligue para a fumaça, costuma ser inofensiva.", nil, "noble mysterious" }, { "Ah! Justo a variável que faltava.", nil, "mysterious" },
        { "Cuidado com os fios aí.", "rustre" }, { "Já tenho uma teoria a seu respeito." }, { "Tem um momento, e quem sabe uma engrenagem sobrando?" },
    },
    present = {
        { "{moi}, [inventor|inventora] e sobrevivente das próprias invenções." }, { "Sou {moi}! Tamanho pequeno, ideias grandes.", nil, "mysterious" }, { "{moi}, de Gnomeregan." }, { "{moi}. Escreve-se como se fala, quase sempre." }, { "O nome é {moi}. Favor arquivar em lugar seguro." },
    },
    friend = {
        { "Meus cálculos previam a sua volta!", nil, "mysterious" }, { "Ah, que ótimo! Você continua com todas as peças!", nil, "noble mysterious" }, { "Construí uma coisa enquanto você estava fora. Só explodiu uma vez." },
        { "Meus óculos agradecem a visão!", nil, "mysterious" }, { "Guardei a sua cadeira. Só desmontei um pouquinho.", "auberge" }, { "Isso pede um experimento. Ou um lanche." },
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
    { "e diz com voz melodiosa", nil, "rustre", "voix", voiced = true }, { "e diz como quem recita um antigo poema", nil, "rustre jovial", "voix", voiced = true },
    { "e diz suavemente", nil, nil, "voix", voiced = true, quiet = true },
},
speech = {
    greet = {
        { "Ishnu-alah." }, { "Que Eluna ilumine este encontro." }, { "As estrelas estão claras esta noite.", "nuit dehors", "sombre", nil, w = 2 }, { "A floresta acolhe quem pisa de leve.", "foret", "auberge" },
        { "Que Eluna esteja com você." }, { "Pelas estrelas, uma alma amiga.", "connu" }, { "Que a paz more aqui." }, { "Vi tombarem carvalhos mais jovens que eu.", nil, "noble pnj" },
        { "Nada se apressa sob a copa das árvores.", "foret" }, { "Suco de Lunamora, se a casa tiver.", "aubergiste" }, { "O vento vem da floresta.", "foret dehors" },
    },
    present = {
        { "Ishnu-alah. Sou {moi}." }, { "{moi}, [filho|filha] das estrelas." }, { "{moi}. Um nome mais antigo que muitos reinos." }, { "{moi}. Meu povo caminha sob a lua." },
        { "Que Eluna guarde você. Chamo-me {moi}." }, { "{moi}, de Teldrassil." },
    },
    friend = {
        { "Louvada seja Eluna." }, { "Entre nós, os anos não contam." }, { "A lua anunciou sua volta." }, { "A floresta andava quieta demais." },
        { "Pelas estrelas, que alegria!", nil, "mysterious rustre" }, { "Uma estação sem amigos dura mil anos." },
    },
    toast = {
        { "A Eluna." }, { "A Teldrassil e a todos os seus ramos." }, { "Aos longos anos, e a quem os partilha." }, { "Que as estrelas velem por este brinde." }, { "Aos lugares selvagens." }, { "Aos que dormem no Sonho." },
    },
    battle = {
        { "Que Eluna guie nossas flechas." }, { "Por Teldrassil!", nil, "mysterious" }, { "Os ermos não perdoarão essa gente." }, { "Agora, em silêncio, como o cair da noite." }, { "Que Eluna ilumine nosso caminho." }, { "Já sobrevivemos a coisa pior." },
    },
    victory = {
        { "Eluna estava olhando." }, { "O equilíbrio foi restaurado." }, { "A noite protege os seus." }, { "Que a floresta retome este lugar." }, { "Mais uma história para os longos anos." }, { "As estrelas viram." },
    },
    thanks = {
        { "Que Eluna abençoe você. [Obrigado|Obrigada]." }, { "[Obrigado|Obrigada]. Vou lembrar disso por séculos." }, { "A floresta se lembra da bondade, e eu também. [Obrigado|Obrigada]." }, { "Minha gratidão, sob a lua e as estrelas." },
        { "[Obrigado|Obrigada]. A lua brilha sobre gestos assim." }, { "Você tem minha gratidão, e ela vive muito." },
    },
    farewell = {
        { "Que Eluna sempre acompanhe você." }, { "Que as estrelas guiem você." }, { "Caminhe de leve. Adeus.", nil, "pnj" }, { "Vá com a graça de Eluna." }, { "Até que a lua nos reúna." }, { "As árvores vigiarão seu caminho.", nil, "pnj" },
    },
} }

V.Human = {
manners = {
    { "e diz em voz clara", nil, "mysterious", "voix", voiced = true }, { "e diz sem firulas", "rustre", nil, "voix", voiced = true },
    { "e diz calorosamente", nil, "mysterious", "voix", voiced = true },
},
speech = {
    greet = {
        { "Que a Luz abençoe você." }, { "Bom encontrar você." }, { "Um bom dia, cidadão.", "jour homme", "mysterious rustre" }, { "Que a Luz esteja com você." }, { "Salve, gente boa!", nil, "mysterious pnj noble" },
        { "Tomara que a estrada esteja livre de bandidos.", "dehors", "pnj noble" }, { "Longe de encrenca, espero." }, { "Um tempo abençoado pela Luz, não?", "jour dehors", "froid chaud sombre mysterious" },
        { "Ventobravo bem que podia ter mais gente assim.", "inconnu", "mysterious" }, { "Que notícias traz?" },
    },
    present = {
        { "{moi}, de Ventobravo." }, { "Sou {moi}. Que a Luz guarde você." }, { "{moi}, leal à Aliança." }, { "Meu nome é {moi}, [filho|filha] destes reinos." }, { "{moi}, a seu serviço e ao da Luz." },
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
        { "Que a Luz acompanhe você." }, { "Boa viagem, e que a Luz guarde você.", nil, "pnj" }, { "Adeus, e olho nas estradas." }, { "Até a próxima." }, { "Fique longe de encrenca. Adeus." }, { "Caminhe na Luz." },
    },
} }

V.Orc = {
manners = {
    { "e rosna", nil, "noble jovial", "voix", voiced = true }, { "e diz sem rodeios", nil, "noble jovial", "voix", voiced = true }, { "e diz com voz grossa", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Throm-Ka." }, { "Lok'tar!", nil, "mysterious" }, { "Força e honra." }, { "Fale." }, { "Fala logo.", "rustre" }, { "Eu saúdo você.", nil, "rustre" }, { "Que os ancestrais olhem por você." },
        { "Seu machado parece com sede.", "guerrier" }, { "Sangue e trovão!", nil, "noble mysterious" }, { "E então?", "pnj" }, { "Aproxime-se." },
    },
    present = {
        { "Eu sou {moi}." }, { "{moi}, da Horda." }, { "{moi}. Lembre-se." }, { "Throm-Ka. Sou {moi}." }, { "Sou {moi}, e cumpro minha palavra." },
    },
    friend = {
        { "Lok'tar, {velho|velha} camarada!", nil, "mysterious" }, { "Ainda respira. Bom." }, { "Você vive. Os ancestrais são bons.", nil, "mort" }, { "Guardei o melhor pedaço para você." }, { "Demorou. Sente e fale." }, { "{O bom|A boa} camarada volta para casa." },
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
        { "Força e honra. Adeus." }, { "Vá com honra." }, { "Lok'tar. Até a próxima luta." }, { "Que os espíritos guardem seu caminho.", nil, "pnj" }, { "Morra bem. Mas não hoje.", nil, "mort" }, { "Vá. Siga forte." },
    },
} }

V.Tauren = { accent = "calm",
manners = {
    { "e diz devagar", nil, nil, "voix", voiced = true }, { "e diz com voz profunda", nil, nil, "voix", voiced = true }, { "e solta um murmúrio grave antes de dizer", nil, "rustre jovial", "voix", voiced = true },
},
speech = {
    greet = {
        { "Que a Mãe Terra vele por você." }, { "A paz esteja com você." }, { "Caminhe em equilíbrio." }, { "Os ventos estão mansos hoje.", "dehors jour", "sombre froid" }, { "Saudações. Não há pressa." },
        { "Os espíritos sorriem para este encontro." }, { "Bom encontrar você, sangue novo.", "jeune" }, { "Descanse os cascos um momento.", "tauren", "pnj" }, { "A terra é boa com quem escuta.", "dehors", "sombre" }, { "Que bom que nossos caminhos se cruzam." },
    },
    present = {
        { "Eu sou {moi}." }, { "Chamam-me {moi}, da prole da Mãe Terra." }, { "{moi}, do povo tauren." }, { "Minha mãe me chamou de {moi}." }, { "{moi}. Que este encontro seja bom." },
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
        { "Que a Mãe Terra guie você." }, { "Ande com o vento às costas.", nil, "pnj" }, { "Vá em paz." }, { "Que os ancestrais velem por você. Adeus." }, { "Até que as planícies nos reúnam." }, { "Pise com cuidado. Adeus.", nil, "pnj" },
    },
} }

V.Scourge = { accent = "calm",
manners = {
    { "e diz com voz rouca", nil, nil, "voix", voiced = true }, { "e diz num tom cavernoso", nil, "jovial", "voix", voiced = true }, { "e diz secamente", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Que a Dama Sombria vele por você." }, { "Ah. Gente viva.", nil, "mort" }, { "Sim? O que foi?", nil, "noble jovial" }, { "Eu sorriria, mas as coisas caem." },
        { "Não repare no cheiro. Eu não reparo." }, { "Que ótimo. Companhia." }, { "Ainda respirando, pelo que vejo.", "inconnu", "mort" }, { "Mais um dia. E como ele se arrasta.", "jour" }, { "A cova era um tédio. Você pode ser melhor.", nil, "noble" },
    },
    present = {
        { "Sou {moi}. Fui, e continuo sendo." }, { "{moi}, dos Renegados." }, { "{moi}. É o que resta de mim." }, { "Me enterraram como {moi}. Fiquei com o nome." }, { "Sou {moi}. Não encare." },
    },
    friend = {
        { "Ainda não morreu? Que persistência.", nil, "mort" }, { "Achei que os vermes já tivessem levado você." }, { "Algo se mexe em mim. Alegria, acho." }, { "Você voltou. Poucos voltam. Eu voltei." }, { "Aí está você. Já começava a estranhar." }, { "Guardei seu lugar. Só mofou um pouco." },
    },
    toast = {
        { "À Dama Sombria." }, { "Aos Renegados." }, { "À sua saúde. A minha não tem mais conserto." }, { "À cova. Ela que espere." }, { "Beba. Em mim passa direto." }, { "Aos que não se levantaram outra vez.", nil, "jovial" },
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
        { "Que a Dama Sombria vele por você. Adeus." }, { "Não morra por aí. É cansativo.", nil, "mort" }, { "Vá. Os mortos podem esperar." }, { "Até a próxima, acima ou abaixo da terra." }, { "Adeus. Cuidado com as covas." }, { "Estarei aqui. Não tenho onde estar." },
    },
} }

V.Skyborne = { accent = "formal",
manners = {
    { "e diz numa voz aérea", nil, "rustre", "voix", voiced = true }, { "e diz como quem fala ao vento", nil, "rustre", "voix", voiced = true },
    { "e diz com a cadência das alturas", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Que os ventos guiem você." }, { "É bom encontrar você." }, { "Céu limpo para você." }, { "Bons ventos." }, { "O ar é pesado aqui embaixo." },
        { "Saúdo você, gente do chão.", nil, "eolide rustre" }, { "Uma boa brisa para encontros.", "dehors" }, { "As nuvens estão inquietas hoje.", "dehors jour" }, { "Com ou sem asas, você é bem-{vindo|vinda}." }, { "Há muito o que ver por aqui." },
    },
    present = {
        { "Sou {moi}, do povo celonato." }, { "{moi}. O vento conhece o nome." }, { "Chamam-me {moi}, e nasci acima das nuvens." }, { "{moi}, da Ilha de Zefras." }, { "Sou {moi}. Desci para ver o mundo." },
    },
    friend = {
        { "Aí está você, até que enfim." }, { "Os ventos sempre trazem de volta quem esperamos." }, { "Entre os meus, falávamos da sua volta." }, { "Guardei muitas perguntas para você." },
        { "Pedi notícias ao vento. Ele trouxe boas." }, { "As nuvens se separam e tornam a se encontrar." },
    },
    toast = {
        { "Aos ventos que nos levam." }, { "A Zefras, lá no alto." }, { "À tempestade que passa, e a quem fica." }, { "Aos que abrem as portas a quem chega." }, { "Às boas descobertas." }, { "A tudo o que ainda não vimos." },
    },
    battle = {
        { "O vento está aumentando.", "dehors" }, { "Lado a lado, até o fim." }, { "Fique atento, e não se afaste." }, { "Vamos mostrar quem somos." }, { "Os espíritos do vento estão conosco." }, { "Por Zefras!", nil, "mysterious" },
    },
    victory = {
        { "A tempestade passou." }, { "Aprendi muito com esta luta." }, { "Lutamos bem." }, { "Todos de pé? Ótimo." }, { "O ar ficou mais leve." }, { "Zefras vai saber disso." },
    },
    thanks = {
        { "Os ventos levarão notícia da sua bondade. [Obrigado|Obrigada]." }, { "[Obrigado|Obrigada]. Meu coração ficou mais leve." }, { "[Obrigado|Obrigada]. Não vou esquecer." }, { "É muita gentileza sua. [Obrigado|Obrigada]." },
        { "[Obrigado|Obrigada]. Que os espíritos do vento se lembrem." }, { "Ainda há muita bondade aqui embaixo. [Obrigado|Obrigada]." },
    },
    farewell = {
        { "Que os ventos guiem você. Adeus." }, { "Tenho muito o que conhecer ainda." }, { "Espero ver você de novo." }, { "Que nenhuma tempestade feche seu caminho.", nil, "pnj" }, { "Bons ventos e nuvens altas." }, { "Cuide-se enquanto eu estiver longe." },
    },
} }

---------------------------------------------------------------- Grammar

FRP.addLanguage("pt", {
    ui = ui,
    tones = { noble = "Nobre", rustre = "Rústico", mysterious = "Misterioso", jovial = "Jovial" },
    gestures = { present = "Apresentar-se", greet = "Cumprimentar", friend = "Reencontro", toast = "Brindar", battle = "Antes da luta",
        victory = "Depois da luta", thanks = "Agradecer", farewell = "Despedir-se", npc = "Cumprimentar" },
    emotes = { WAVE = "Acenar", BOW = "Fazer reverência", SALUTE = "Prestar continência", SMILE = "Sorrir", BLUSH = "Corar", LAUGH = "Rir",
        GRIN = "Sorrir de canto", ROLLEYES = "Revirar os olhos", SHRUG = "Dar de ombros", THANK = "Agradecer", YW = "De nada",
        COMFORT = "Consolar", PAT = "Dar um tapinha", DANCE = "Dançar", GLARE = "Encarar", CALM = "Acalmar", NOD = "Assentir",
        AGREE = "Concordar", SIGH = "Suspirar", NO = "Recusar", CONFUSED = "Ficar confuso" },
    kinds = { greeting = "Cumprimentos", respect = "Respeito", farewell = "Despedidas", kindness = "Sorrisos", joke = "Brincadeiras",
        mockery = "Zombarias", praise = "Elogios", thanks = "Agradecimentos", affection = "Afeto", distress = "Aflição",
        comfort = "Consolo", dance = "Dança", hostility = "Hostilidade", rudeness = "Grosserias", fear = "Medo, desconfiança",
        looks = "Olhares", talk = "Conversa", disagree = "Discordância", requests = "Pedidos", silly = "Palhaçadas",
        drinks = "Bebidas", other = "Outros" },
    -- The engine has one word from 5 am to 6 pm: "Bom dia" would be wrong all afternoon.
    salutations = { "Bom dia", "Boa noite", afternoon = { "Boa tarde", 12, 18 } },
    catalog = catalog,
    character = character,
    characterFrame = { "Dizem que {ele|ela} é %s.", "Ninguém duvida que {ele|ela} seja %s." },
    -- Without the article: the texts write "a {enemy}", "da {enemy}" (both names are feminine).
    enemy = { Alliance = "Horda", Horde = "Aliança" },
    unknownFace = "Um rosto ainda desconhecido por aqui.",
    grammar = {
        open = ": “", close = "”", stop = ".", comma = ", ", voiced = " ", echo = 4,
        guard = { "o guarda", "a guarda" },
        finish = function(line) -- ao guarda, da guarda
            for from, to in pairs({ ["a o"] = "ao", ["a a"] = "à", ["de o"] = "do", ["de a"] = "da", ["em o"] = "no", ["em a"] = "na", ["por o"] = "pelo", ["por a"] = "pela" }) do
                line = line:gsub("%f[%a]" .. from .. " guarda", to .. " guarda")
            end
            return line
        end, inn = { "estalagem", "taverna", "taberna" },
        -- As compared: lower case, one final "s" gone, è é ê ë read as e.
        common = FRP.wordSet([[para como quem quando onde isso esse essa este esta está aqui ainda tudo todo toda nada muito minha
            pelo pela dele dela sobre entre diante voce tambem alguem ninguem depoi ante sempre mesmo mai cible salutation]]),
        forbidden = { " nível", "exaltado", "reverenciado", " missão", " missões", "masmorra", "reputação:", "pontos de experiência",
            "pontos de honra", " npc", "jogador", "abate honroso", "abates honrosos", "abate desonroso", "abates desonrosos" },
    },
    -- The first match wins, at the start of a word: flight and stable masters before the trainers.
    roles = {
        { "ecurie", "mestre de voo", "mestra de voo", "mestre de estábulo", "mestra de estábulo", "estábulo", "grifo", "hipogrifo", "mantícora", "morceg" },
        { "aubergiste", "estalajadeir", "taverneir", "taberneir", "barman", "atendente do bar", "garçonete" },
        { "banquier", "banqueir" }, { "pecheur", "pesca" },
        { "forgeron", "ferreir", "armeir", "armoreir", "forjador" },
        { "maitre", "instrutor", "treinador", "mestre de armas", "mestra de armas", "adestrador" },
        { "marchand", "mercador", "comerciante", "vendedor", "fornecedor", "suprimentos", "intendente", "negociante", "mercadorias" },
        { "garde", "guarda", "sentinela", "montanhês", "patrulh", "vigia", "brutamontes" },
    },
    pieces = P, voices = V,
    accents = { rules = { tu = TU, formal = FORMAL, calm = CALM },
        tones = { tu = { rustre = true, jovial = true }, formal = { rustre = true },
            calm = { noble = true, rustre = true, mysterious = true, jovial = true } } },
})

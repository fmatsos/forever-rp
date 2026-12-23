local _, FRP = ...

-- Portuguese (ptBR): the legend, told by people of the world.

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
-- The deed as the character names it, in the journal.
catalog.q_deeprun_rats.matter = "os ratos do Metrô Correfundo"
catalog.q_vancleef.matter = "a queda de VanCleef"

local character = {
    [1] = { [1] = "{íntegro e leal|íntegra e leal}", [0] = "{bondoso e generoso|bondosa e generosa}", [-1] = "{generoso, mas indomável|generosa, mas indomável}" },
    [0] = { [1] = "{apegado|apegada} à ordem", [-1] = "imprevisível" },
    [-1] = { [1] = "{frio e implacável|fria e implacável}", [0] = "sem escrúpulos", [-1] = "{perigoso e sem lei|perigosa e sem lei}" },
}

FRP.addLanguage("pt", {
    catalog = catalog,
    character = character,
    characterFrame = { "Dizem que {ele|ela} é %s.", "Ninguém duvida que {ele|ela} seja %s." },
    -- Without the article: the texts write "a {enemy}", "da {enemy}" (both names are feminine).
    enemy = { Alliance = "Horda", Horde = "Aliança" },
    unknownFace = "Um rosto ainda desconhecido por aqui.",
})

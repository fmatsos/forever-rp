local _, FRP = ...

-- Portuguese: drafts of the journal that belong to a place (Drafts.lua): by map id for the regions, then the capitals of one's own
-- side, of one's own people and of the other side. They may tell the land, never what one does there. {place}: see Journal.lua.
local places = {
[1411] = {
    rough = { "{place}. É pedra em cima de pedra. Pelo menos ninguém finge que é jardim.", "Este chão tá mais seco que pão velho. Quem vinga aqui é osso duro." },
    noble = { "Árida e rubra, esta é a terra de Orgrimmar. Quem a escolheu não buscava conforto.", "{place}. O mar está logo a leste, e nem assim esta terra se abranda." },
    mysterious = { "{place}. Debaixo de cada pedra pode haver um ferrão. Melhor sentar com juízo.", "A poeira vermelha gruda em quem passa. É o jeito que a terra tem de marcar quem chega." },
    jovial = { "{place}. Vermelho no chão, nas pedras e, daqui a pouco, na minha roupa também.", "Javalis de um lado, escorpídeos do outro. Que vizinhança animada!" },
},
[1412] = {
    rough = { "Dá pra andar um bocado sem trombar em ninguém. Capim não reclama.", "{place}. Kodo grande daquele jeito não pede licença. Eu que saia da frente." },
    noble = { "{place}. As planícies verdes dos taurens pedem passo sereno.", "De qualquer ponto se avista o Penhasco do Trovão. Um povo que vela do alto." },
    mysterious = { "As chapadas se erguem do capim como se alguém as tivesse posto ali. Para quem?", "{place}. Aqui o horizonte é tão aberto que os segredos precisam andar abaixados." },
    jovial = { "{place}. Aquelas aves pernaltas correm como quem deve dinheiro.", "Tanto verde que dá vontade de rolar ladeira abaixo. Com dignidade, claro." },
},
[1413] = {
    rough = { "Haja perna: a estrada é comprida e o capim não dá sombra.", "{place}. Leão solto, raptor solto. Não é lugar pra tirar soneca." },
    noble = { "{place}. Vasta savana: aqui um oásis vale mais que um tesouro.", "Dizem que a Encruzilhada reúne gente de muitos rumos. Toda imensidão pede um ponto de encontro." },
    mysterious = { "Os javatuscos se fecham entre espinhos. Alguma coisa eles guardam ali.", "{place}. Muita terra e uma só estrada. Fora dela, ninguém pergunta por ninguém." },
    jovial = { "Girafas! Aquele pescoço sabe das fofocas antes de todo mundo.", "{place}. As zevras são cavalos que resolveram se arrumar para a festa." },
},
[1416] = {
    rough = { "Morar no gelo, com ogro de vizinho: haja coragem.", "{place}. Sobrou um monte de parede caída de um reino. Rei nenhum veio varrer." },
    noble = { "{place}. Aqui jaz um reino caído. Caminho com respeito entre as suas ruínas.", "Perto daqui cintila a cúpula violeta de Dalaran, serena sobre tanta desolação." },
    mysterious = { "A Camarilha anda por estas montanhas. Gente que não assina o que faz.", "{place}. Reinos caem, mas os papéis e os rancores costumam sobreviver." },
    jovial = { "{place}. Subir penhasco nevado para apreciar ruína. Meu gosto anda refinado.", "Aquela bolha violeta lá de Dalaran é o maior abajur que já vi!" },
},
[1417] = {
    rough = { "Segura o chapéu, se tiver um. Essa ventania não brinca.", "{place}. Uns pedregulhos em roda. Alguém teve um trabalhão, vai saber pra quê." },
    noble = { "{place}. Stromgarde, dizem, foi orgulhosa. Agora ensina quanto dura o orgulho.", "Um dos vãos da Ponte Thandol está partido. Nem as maiores obras se sustentam sem cuidado." },
    mysterious = { "Os círculos de pedra estão aqui há muito. Contam algo a quem sabe contar pedras.", "{place}. Há pedra mais velha que os reinos nestas colinas. Ela não opina sobre quem é o dono." },
    jovial = { "{place}. Se o vento me levar, que pelo menos me largue num canto abrigado.", "Duas pontes lado a lado, e uma acaba no meio! Cada margem jura que a culpa foi da outra." },
},
[1418] = {
    rough = { "Quando sobra osso e falta casa, o recado tá dado.", "{place}. Engulo poeira até em pensamento." },
    noble = { "{place}. Cânions rubros e silenciosos, onde quase ninguém ergue morada.", "Uldaman guarda, segundo se conta, memórias anteriores às nossas. Que sejam tratadas com zelo." },
    mysterious = { "Há filhotes de dragão nestes ermos. Falta saber onde anda quem os pôs.", "{place}. A terra aberta em camadas mostra o que foi. Leio de baixo para cima." },
    jovial = { "{place}. Se aquela caveira for o letreiro da estalagem, durmo ao relento.", "Filhote de dragão parece fofo, até a parte do fogo. Admiro de longe!" },
},
[1419] = {
    rough = { "Buraco no chão já é ruim. Com demônio de brinde, que beleza.", "{place}. Se o fim do mundo tiver quintal, é este." },
    noble = { "{place}. Aqui se ergue o Portal Negro, lembrança do que o descuido pode custar.", "A guarnição de Etergarde mantém vigília sobre este ermo. Ofício ingrato e necessário." },
    mysterious = { "Um portal não se importa com quem o atravessa, nem de que lado vem.", "{place}. As crateras parecem letras. Alguém escreveu daqui para o céu, ou do céu para cá." },
    jovial = { "{place}. A quem eu reclamo de tanta cratera? Ao demônio?", "Um portal daquele tamanho, e ninguém pensou em pôr uma porta!" },
},
[1420] = {
    rough = { "Já vi mata com cara melhor. Essa luz verde é de doente.", "{place}. Fazenda caindo aos pedaços. Ninguém vem capinar faz tempo." },
    noble = { "{place}. Estas clareiras sombrias abrigam os Renegados, a quem a morte não bastou.", "A Cruzada Escarlate também reclama este chão. O zelo sem piedade me inquieta." },
    mysterious = { "Sob este céu esverdeado, nem sempre quem anda está vivo. Convém não perguntar.", "{place}. As casas vazias ainda parecem esperar alguém para o jantar." },
    jovial = { "{place}. Morcegos por toda parte! Pelo menos alguém aqui anda bem-disposto.", "Esse verde no ar não combina com ninguém. Nem comigo, que combino com tudo." },
},
[1421] = {
    rough = { "Pinheiro escuro, névoa e fama de uivo. Nem preciso de mais motivo pra apertar o passo.", "{place}. A muralha de Guilnéas tá fechada. Gente que não quer papo." },
    noble = { "{place}. O Espelho de Lordaeron repousa entre os pinhais, alheio ao que se perdeu.", "A Bastilha da Presa Negra domina a sua colina. Poucos falam dela sem baixar a voz." },
    mysterious = { "Fala-se de worgens nestes pinheirais. Homens ou lobos? A pergunta já é a resposta.", "{place}. A névoa não esconde tudo. Só escolhe o que mostrar." },
    jovial = { "{place}. Se algum lobo de duas pernas perguntar, eu sou só um arbusto.", "Muralha enorme e trancada! Que será que Guilnéas está cozinhando lá dentro?" },
},
[1422] = {
    rough = { "Aqui nem praga de lavoura acha serviço. Tá tudo morto.", "{place}. Caldeirão fervendo no meio do campo. Essa sopa eu passo." },
    noble = { "{place}. As ruínas de Andorhal recordam que nenhuma prosperidade está a salvo.", "Os mortos caminham por estas lavouras. Que um dia lhes seja dado repousar." },
    mysterious = { "A praga tem método: um caldeirão aqui, outro ali. Alguém mexe a colher.", "{place}. A névoa cor de ferrugem não passa. Apenas se acostuma a quem chega." },
    jovial = { "{place}. Quem pintou o ar de laranja podia ao menos ter escolhido um tom alegre.", "Terras Pestilentas Ocidentais: o nome já avisa, e mesmo assim cá estou. Que gênio!" },
},
[1423] = {
    rough = { "Cogumelo maior que telhado não vai pra minha panela nem a pau.", "{place}. Esse ar marrom? Nem que me pagassem." },
    noble = { "{place}. Em meio a tanta corrupção, a Capela Esperança da Luz resiste.", "Stratholme arde sem se consumir. Há feridas que a história não consegue fechar." },
    mysterious = { "As abominações são feitas de muitos. Pergunto-me se algum deles ainda se lembra.", "{place}. A terra daqui adoeceu tão fundo que passou a inventar coisas." },
    jovial = { "{place}. Vim pelo ar puro. Fui muitíssimo mal [informado|informada].", "Uma capela firme no meio disso tudo? Teimosia das boas, gostei!" },
},
[1424] = {
    rough = { "Com pomar desses, o povo ainda arruma tempo pra se estranhar.", "{place}. Falam de yeti por aqui. Bicho peludo eu olho de longe." },
    noble = { "{place}. Colinas verdes e pomares, que mereciam vizinhos mais pacíficos.", "Costa Sul e a Serraria Tarren não se perdoam. Entre ambas, a boa terra espera." },
    mysterious = { "Duas vilas se odeiam à distância de uma caminhada. Alguém lucra com isso.", "{place}. Sob o verde manso há contas antigas que ninguém deu por encerradas." },
    jovial = { "{place}. Pomares! Prometo admirar as frutas com as mãos para trás.", "Duas cidades brigadas e eu no meio, sorrindo para os dois lados. Diplomacia!" },
},
[1425] = {
    rough = { "Êta subida. Morro que não acaba mais.", "{place}. Os anões Martelo Feroz montam grifo. Eu fico no chão, valeu." },
    noble = { "{place}. No Ninho da Águia, o clã Martelo Feroz vive onde poucos ousariam.", "Os penhascos se debruçam sobre o mar com uma majestade que impõe silêncio." },
    mysterious = { "Os trolls da floresta conhecem trilhas que não constam em parte alguma.", "{place}. A água que cai sem parar é boa para abafar conversas." },
    jovial = { "{place}. Um urso com cara de coruja! A natureza estava com sono nesse dia.", "Grifos para lá, grifos para cá. Olho para cima e torço para nada cair." },
},
[1426] = {
    rough = { "Aqui a neve manda e a cerveja consola. Tá certo assim.", "{place}. Trogg é feio, burro e brigão. Não quero nem saber." },
    noble = { "{place}. Anões e gnomos fizeram lar entre estes cumes alvos. Tal constância merece respeito.", "Os portões de Altaforja se abrem na própria montanha, obra de mãos que não desistem." },
    mysterious = { "A neve engole os passos e os ruídos. Os wendigos agradecem.", "{place}. Os troggs vieram de baixo. O que mais estará esperando lá?" },
    jovial = { "{place}. Frio de lascar, mas a cerveja daqui, pela fama, esquenta até pensamento.", "Se um wendigo quiser me abraçar, vou alegar compromisso anterior." },
},
[1427] = {
    rough = { "Já vi forno de padaria mais fresco. Aqui nem o chão presta.", "{place}. Os anões Ferro Negro cavam sem parar. Alguma coisa eles querem." },
    noble = { "{place}. A terra foi aqui revolvida sem piedade, e o que resta são cinzas e escória.", "Entre elementais de fogo e escavações, convém lembrar que a cobiça também queima." },
    mysterious = { "Quem escava tão fundo acaba encontrando quem não queria ser encontrado.", "{place}. As aranhas tecem até sobre a rocha quente. Persistência é uma espécie de aviso." },
    jovial = { "{place}. Sentar onde, se até as pedras parecem recém-assadas?", "Aranhas e bichos de fogo no mesmo buraco! Escolha o seu pesadelo." },
},
[1428] = {
    rough = { "Só doido passeia onde o chão cospe fogo e o dragão é preto.", "{place}. A Montanha Rocha Negra tá lá em cima, encarando todo mundo." },
    noble = { "{place}. Orcs e dragões negros andam por um campo que o fogo já reclamou.", "Sob a Montanha Rocha Negra, todo viajante mede a própria pequenez." },
    mysterious = { "A cinza cobre tudo por igual, vencedores e vencidos.", "{place}. A lava corre como quem sabe aonde vai. Invejo-a um pouco." },
    jovial = { "{place}. Se eu sair daqui sem me chamuscar, me dou um presente.", "Dragões negros por perto! Melhor não ficar com cheiro de churrasco." },
},
[1429] = {
    rough = { "Mata mansa, parreira e estrada boa. Desconfio de tanto sossego.", "{place}. Kobold só pensa em vela. Que não venha pedir a minha." },
    noble = { "{place}. Bosques gentis e vinhedos bem cuidados guardam o caminho de Ventobravo.", "A estalagem de Vila d'Ouro é afamada. Um teto acolhedor honra uma estrada." },
    mysterious = { "Os murlocs falam na beira d'água. Ninguém anota o que dizem, e talvez devesse.", "{place}. Lugar tranquilo. As minas, porém, não andam vazias." },
    jovial = { "{place}. Um vinhedo! Vim apoiar a agricultura, gole por gole.", "O tal gargarejo dos murlocs é conversa ou engasgo? Respondo por educação?" },
},
[1430] = {
    rough = { "Passa reto. Abutre parado em árvore pelada nunca é boa notícia.", "{place}. Silêncio demais. Meu resmungo ecoa que é uma beleza." },
    noble = { "{place}. A torre de Karazhan permanece fechada, e não serei eu a bater-lhe à porta.", "Nem folha nem canto de ave nesta garganta morta. A quietude aqui pesa." },
    mysterious = { "Karazhan não abre. O que me intriga é se isso protege quem está fora ou dentro.", "{place}. Os abutres sabem esperar. Não têm pressa porque sabem de algo." },
    jovial = { "{place}. Puxar assunto com abutre? Melhor não, ele já parece calcular meu peso.", "Uma torre trancada! Aposto que alguém perdeu a chave e tem vergonha de contar." },
},
[1431] = {
    rough = { "Como é que alguém dorme onde a noite não acaba?", "{place}. Com tanto cemitério, teia e uivo, só falta cobrarem entrada." },
    noble = { "{place}. Em Vila Sombria mantêm-se os lampiões acesos, humilde e brava resistência.", "Onde a manhã jamais chega, a coragem precisa acender-se sozinha." },
    mysterious = { "Nesta floresta a noite não vem: mora. E tem inquilinos.", "{place}. As sepulturas são muitas. Nem todas quietas, segundo dizem." },
    jovial = { "{place}. Ótimo para quem tem olheiras. Ninguém repara!", "Quem topa um piquenique entre os túmulos? Ninguém? Nem eu!" },
},
[1432] = {
    rough = { "Tem peixe nesse lago? Então não reclamo de mais nada.", "{place}. Tão furando o chão pra tudo que é lado. Os troggs que o digam." },
    noble = { "{place}. A grande represa contém as águas com a paciência da boa engenharia.", "Em Thelsamar os anões guardam lume e mesa entre pinheiros. Há virtude na simplicidade." },
    mysterious = { "As escavações procuram o passado. Nem sempre ele quer ser achado.", "{place}. Um lago quieto atrás de um muro. Toda represa esconde o que submergiu." },
    jovial = { "{place}. Represa imponente! Prometo não mexer em nenhuma alavanca.", "Os troggs apareceram sem convite nas escavações. Gente sem modos existe em todo buraco." },
},
[1433] = {
    rough = { "Gnoll fazendo arruaça em volta de um lago bonito. Essa gente não merece a vista.", "{place}. Ponte comprida. Quem fez sabia o que tava fazendo." },
    noble = { "{place}. Vila Plácida repousa à beira do lago, malgrado o que ronda as colinas.", "Gnolls e orcs pressionam estas encostas. A gente daqui resiste com brio." },
    mysterious = { "Os gnolls riem nas colinas. Seria bom saber de quê.", "{place}. As águas refletem o vermelho dos montes. Nem tudo que é rubro é argila." },
    jovial = { "{place}. Atravessar uma ponte dessas merece até discurso.", "Gnoll e orc nas colinas, e o lago aí, na maior calma. Quero aprender com ele!" },
},
[1434] = {
    rough = { "Não me peça pra relaxar num mato onde o tigre mora.", "{place}. Pirata pra um lado, tigre pro outro. Guarda o dinheiro no fundo." },
    noble = { "{place}. A selva recobre ruínas de um poder antigo, sem pressa e sem reverência.", "No extremo sul fica a Angra do Butim, onde, ao que dizem, tudo tem preço." },
    mysterious = { "Panteras não fazem barulho. Por isso me preocupa o silêncio.", "{place}. Sob as raízes há ruínas. A selva sabe o que se fazia nelas." },
    jovial = { "{place}. Com uma umidade dessas, logo brota cogumelo em mim.", "Piratas! Se perguntarem pelo meu tesouro, viro os bolsos do avesso e faço cara de pena." },
},
[1435] = {
    rough = { "Se é pra atolar, que seja longe da boca dos crocoliscos.", "{place}. Tem um templo afundado. Deixa lá, que afundou com motivo." },
    noble = { "{place}. Exilados draeneis fizeram deste lamaçal um refúgio. A necessidade não escolhe morada.", "Dragões verdes velam sobre o templo submerso. Há sonos que não convém perturbar." },
    mysterious = { "O templo desceu às águas, mas não creio que tenha parado de rezar.", "{place}. Neste cinza tudo parece dormir. Dragões verdes entendem de sonhos." },
    jovial = { "{place}. Água por baixo, água pelos lados. Se eu soubesse, vinha de barco!", "Cada passo faz ploft. Estou compondo uma canção inteira assim!" },
},
[1436] = {
    rough = { "Largaram os sítios e o trigo ficou. Encrenca certa.", "{place}. Máquina de ceifar endoidada. Não confio em ferramenta que anda sozinha." },
    noble = { "{place}. Fazendas abandonadas contam a história de gente que merecia melhor sorte.", "O farol permanece junto ao mar. Mesmo a terra ferida guarda quem indique o rumo." },
    mysterious = { "Os Défias andam de rosto coberto. O descontentamento raramente gosta de se mostrar.", "{place}. O trigo cresce onde ninguém o chama. Entre as hastes, há quem escute." },
    jovial = { "{place}. Se um espantalho de metal me cumprimentar, eu devolvo e saio correndo.", "Ladrões Défias à solta! Sorte que minha fortuna cabe num bolso furado." },
},
[1437] = {
    rough = { "Neste brejo, pisar é dar palpite. Errou o palpite, afundou.", "{place}. No Porto de Menethil o chão é firme. Guarda isso." },
    noble = { "{place}. Cascos naufragados jazem no pântano, memória de viagens interrompidas.", "O Porto de Menethil se mantém de pé entre as águas. Honro quem guarda um cais assim." },
    mysterious = { "Os navios encalhados ainda têm porões. Ninguém inventariou todos.", "{place}. Fala-se em anões Ferro Negro neste brejo. Tão longe, o que procuram?" },
    jovial = { "{place}. Quantos dentes moram neste brejo! Melhor não sorrir de volta.", "Tanta lama que já posso me considerar parte da paisagem." },
},
[1438] = {
    rough = { "Tem país menor que esta árvore. E ela nem faz alarde.", "{place}. Coruja piando e aranha graúda. Olha onde pisa e onde encosta." },
    noble = { "{place}. Os elfos noturnos vivem sobre os ramos de uma só árvore. Poucas maravilhas se comparam a essa.", "Bosques violáceos e lampiões serenos cercam Darnassus. Pede-se voz baixa." },
    mysterious = { "Se isto tudo é uma árvore, onde andarão as raízes, e o que elas bebem?", "{place}. As corujas viram a cabeça por inteiro. Nada se passa sem testemunha." },
    jovial = { "{place}. Quem rega isso aqui? Pergunto porque tenho uma samambaia sofrida.", "Luzinhas, galhos e tudo roxo. Alguém decorou com muito capricho!" },
},
[1439] = {
    rough = { "Encalhou monstro do mar na praia. Imagina o cheiro.", "{place}. Com essa névoa, se eu não me perder já tô no lucro." },
    noble = { "{place}. Ruínas antigas contemplam o mar, que devolve destroços sem explicação.", "Em Auberdine os elfos mantêm um porto discreto diante da névoa." },
    mysterious = { "O mar anda devolvendo criaturas das profundezas. O que as terá expulsado de lá?", "{place}. A névoa apaga a linha entre praia e água. E outras linhas." },
    jovial = { "{place}. Uma praia comprida! Sem rede, sem coqueiro e com monstro. Quase perfeita.", "Se eu catar conchinhas e vier um tentáculo junto, devolvo os dois." },
},
[1440] = {
    rough = { "Que desperdício, mata tão bonita com uma briga tão feia.", "{place}. Árvore velha, roxa, enorme. Até eu falo baixo." },
    noble = { "{place}. Sob esta mata antiga, lenhadores e guardiões não chegam a acordo.", "Os lagos quietos refletem copas seculares. Toda pressa aqui soa como ofensa." },
    mysterious = { "Há sátiros entre os troncos. Prometem muito e cobram depois.", "{place}. Árvores tão velhas guardam nomes. O meu ainda não, espero." },
    jovial = { "{place}. Um pelurso me parece um urso com opinião. Não vou discutir.", "Tanto roxo que meu guarda-roupa ficaria com inveja!" },
},
[1441] = {
    rough = { "Não olha pra baixo. Sério. E se o elevador ranger, finge que não ouviu.", "{place}. Gnomo e goblin apostando corrida no sal. Gente sem o que fazer." },
    noble = { "{place}. Os pilares se elevam como colunas de um templo sem teto.", "Centauros e harpias disputam estas alturas. Cumpre andar com prudência." },
    mysterious = { "As harpias gritam do alto. Lá de cima se vê quem anda só.", "{place}. O vento assobia entre as colunas. Às vezes parece soletrar." },
    jovial = { "{place}. Elevador de corda e madeira! Entrego meu destino a um nó.", "Corrida no deserto de sal! Torço pelo que explodir com mais estilo." },
},
[1442] = {
    rough = { "Goblin derruba pinheiro a rodo e chama de serviço. Serviço porco.", "{place}. Um vale torrado e harpia em cima. Já vi convite melhor." },
    noble = { "{place}. O maquinário goblin avança sobre a mata, e o que tomba não se repõe.", "Um vale calcinado entre os cumes. Que ao menos sirva de advertência." },
    mysterious = { "Mantícoras fazem ninho onde as máquinas ainda não chegaram. Por enquanto.", "{place}. Cada toco é uma pergunta. Duvido que os lenhadores saibam responder." },
    jovial = { "{place}. Sobe, desce, desvia de engenhoca. Meus joelhos pediram demissão.", "Os goblins chamam isso de progresso. Os pinheiros têm outra opinião!" },
},
[1443] = {
    rough = { "Terra cinza e morta. Nem mosca se anima.", "{place}. Clã de centauro brigando com clã de centauro. Que se entendam." },
    noble = { "{place}. Os kodos vêm findar aqui. Passo entre as ossadas com reverência.", "Uma estreita faixa de mar consola quem atravessa tamanha aridez." },
    mysterious = { "Os animais sabem onde morrer. Quem lhes ensinou o caminho?", "{place}. Demônios gostam de terra vazia. Há menos quem os contrarie." },
    jovial = { "{place}. Nunca um lugar fez tanta questão de viver à altura do nome.", "Ainda bem que trouxe minha própria alegria, porque aqui está em falta." },
},
[1444] = {
    rough = { "Pode admirar as cachoeiras. Só não bobeia, que tem ogro.", "{place}. Ruína de elfo tomada pelo mato. Ninguém poda nada." },
    noble = { "{place}. A mata chuvosa abraça colunas élficas com vagar de séculos.", "Gládio Cruel: assim chamam o que resta de uma glória élfica hoje mal habitada." },
    mysterious = { "Fadas travessas riem entre as folhas. Segui-las raramente leva aonde se queria.", "{place}. Sob o rumor das quedas d'água, as ruínas ainda murmuram." },
    jovial = { "{place}. Uma fada! Se for aprontar comigo, que pelo menos seja engraçado.", "Ogros em palácio de elfo! Imagina o estado das cortinas." },
},
[1445] = {
    rough = { "Só entra neste pântano quem precisa. Ou quem é [teimoso|teimosa] feito eu.", "{place}. Pro sul tem dragão preto. Tá anotado: não ir pro sul à toa." },
    noble = { "{place}. Além das águas erguem-se as torres de Theramore, firmes sobre o mar.", "Este lamaçal sombrio não perdoa distraídos. Seguirei [atento|atenta]." },
    mysterious = { "As teias são tantas que o brejo parece costurado. Por quem?", "{place}. Ao sul, asas negras. O silêncio em volta delas diz o bastante." },
    jovial = { "{place}. Só faltou um tapete de boas-vindas, para eu atolar com classe.", "As torres de Theramore parecem tão sequinhas daqui. Que inveja!" },
},
[1446] = {
    rough = { "Calor de rachar. Se tem ruína aí embaixo, tá mais fresca que eu.", "{place}. Pirata na costa e escorpídeo na duna. Nenhum lado presta." },
    noble = { "{place}. Sob estas areias dormem ruínas que o calor não conseguiu apagar.", "Em Geringontzan os goblins fazem do deserto um mercado. Engenho não lhes falta." },
    mysterious = { "A areia cobre e descobre. Quem tiver paciência verá surgir um telhado antigo.", "{place}. Os trolls conheciam este deserto antes das feiras. Não esqueceram." },
    jovial = { "{place}. Goblin vende de tudo. Será que vende sombra? Pago bem!", "Tanta areia que vou tirar punhado da orelha até ficar [velhinho|velhinha]!" },
},
[1447] = {
    rough = { "Quase não mora ninguém por aqui. Já gostei do lugar.", "{place}. Naga na praia. Banho de mar tá cancelado." },
    noble = { "{place}. Ruínas élficas coroam falésias tingidas de ouro e cobre.", "Fala-se de um dragão azul nestas solidões. Curiosa solidão a de quem poderia ter qualquer céu." },
    mysterious = { "Onde quase ninguém vive, os nagas sobem à praia sem pedir licença. Que buscam?", "{place}. Há lugares esquecidos de propósito. Este tem todo o jeito." },
    jovial = { "{place}. Que vista! Pena não ter ninguém a quem dizer \"que vista\".", "Folhas cor de fogo por todo lado. A floresta se arrumou toda para plateia nenhuma." },
},
[1448] = {
    rough = { "Nem por aposta eu bebo dessa água verde.", "{place}. Bicho estragado e sátiro de conversa mole. Fica [esperto|esperta]." },
    noble = { "{place}. Uma floresta enferma. Dói ver o que já foi nobre assim corrompido.", "Os pelursos sofrem o mesmo mal que as árvores. Merecem piedade, mais que temor." },
    mysterious = { "O veneno não caiu do céu. Toda podridão tem um jardineiro.", "{place}. As gosmas se movem devagar, como um pensamento ruim." },
    jovial = { "{place}. Se a gosma acenar, devo acenar de volta? Prefiro não descobrir.", "Quem pôs água verde-limão nos rios? Devolvam a original, por favor!" },
},
[1449] = {
    rough = { "Lagartão do tamanho de casa. Eu corro primeiro e escrevo depois.", "{place}. Desci num buraco com selva e vulcão. Caprichei na escolha." },
    noble = { "{place}. No fundo da cratera vive um mundo que o tempo pareceu poupar.", "Cristais e vulcão dividem a selva. A criação mostra aqui a sua força primeira." },
    mysterious = { "Os cristais zumbem para si mesmos. Alguém os afinou.", "{place}. O piche guarda o que engole e não devolve nem o nome." },
    jovial = { "{place}. Dinossauros! Metade de mim pula de alegria, a outra metade treme.", "Um vulcão no meio da selva! Tomara que esteja só de enfeite." },
},
[1450] = {
    rough = { "Aqui não pode brigar. Vou ter que engolir o mau humor.", "{place}. Os druidas cuidam do sossego. Bom pra esticar as pernas." },
    noble = { "{place}. Nesta clareira as armas se calam, e a alma agradece.", "Os druidas velam no Refúgio Noturno. Entre eles, até o pensamento anda mais lento." },
    mysterious = { "Tanta paz precisa de quem a guarde. Os druidas sabem disso melhor que ninguém.", "{place}. O lago está tão liso que parece esperar uma pergunta." },
    jovial = { "{place}. Proibido brigar! Finalmente um regulamento que sei cumprir.", "Tudo tão calmo que meu espirro vai virar acontecimento histórico." },
},
[1451] = {
    rough = { "Coço o corpo todo só de ouvir falar destas colmeias.", "{place}. Muralha de Ahn'Qiraj. Do outro lado? Nem quero saber." },
    noble = { "{place}. A muralha de Ahn'Qiraj separa o mundo de um mal muito antigo.", "Há cultistas entre estas areias. Triste devoção ao fim de tudo." },
    mysterious = { "As colmeias zumbem em uníssono. Uma só vontade, muitas patas.", "{place}. Há quem venha rezar para o que rasteja. E há quem responda." },
    jovial = { "{place}. Trouxe um mata-moscas. Agora vejo que foi otimismo.", "Que insetos enormes! Quem anda dando comida a eles precisa parar já." },
},
[1452] = {
    rough = { "Neve que não derrete nunca. Quem gosta é tigre de presa comprida.", "{place}. Tem fonte quente. Só por isso já perdoo o resto." },
    noble = { "{place}. Sob a neve perpétua, dragões azuis guardam os seus mistérios.", "Visteterna, dizem, é negócio goblin em pleno gelo. Há audácia nisso." },
    mysterious = { "Os sabres-de-gelo são da cor do chão. Só se veem quando querem.", "{place}. O vapor sobe da terra em pleno branco. Algo arde lá embaixo." },
    jovial = { "{place}. Se eu virar estátua de gelo, que me ponham numa pose bonita.", "Neve sem fim! Já tenho material para um exército de bonecos." },
},
[2482] = {
    rough = { "{place}. A tal Árvore do Mundo fica lá no alto. Só de pensar me dói o pescoço.", "Tem resto do Arquimonde nesta montanha. Grandalhão, e bem morto, espero.", "{place}. Acampamento em ruína, sobra da grande guerra. Teve gente que não voltou pra casa.", "Nem todo pelurso aqui é de boa. Os da Lenha Morta que fiquem com a lenha deles.", "{place}. Harpia faz ninho por essas bandas. Fico de olho no que passa por cima da cabeça." },
    noble = { "{place}. O Santuário de Aviana vela estas encostas. Portar-me-ei com recato.", "Os elfos noturnos têm este monte por sagrado. Caminho nele como visita.", "{place}. O Contraforte Maculado ensina que o preço de uma guerra se paga muito depois da paz.", "Contam que os Pele de Árvore são amigos dos druidas. Amizade que muito estimo.", "{place}. Cervos altivos e hipogrifos habitam estas alturas. A majestade dispensa coroa." },
    mysterious = { "{place}. Sob as raízes da grande árvore dorme uma água antiquíssima. Que ninguém a acorde.", "Em Dae'gun ainda ardem fogueiras entre demônios. Quem as alimenta?", "{place}. Os fogos-fátuos seguem seu caminho. Talvez se lembrem por quem esqueceu.", "As corujas do monte viram tudo. A opinião, guardam para si.", "Um eremita mora nestas alturas. Ninguém se afasta tanto sem ter o que calar." },
    jovial = { "{place}. Uma árvore no topo do mundo: coitado de quem varre as folhas.", "Quimeras! Duas cabeças cada uma: vou ter que dar bom-dia em dobro.", "{place}. Velhamata: com um nome desses, espero um banquinho e muita fofoca.", "Prometeram montanha sagrada e me entregaram um viveiro de harpias mal-educadas.", "Demônios e fogueiras em Dae'gun. Acho que não vou pedir para me esquentar ali." },
},
[2652] = {
    rough = { "{place}. Obra velha de elfo. Ainda está em pé, mas não me encosto.", "Flor que ataca, nos Jardins Desolados. Era o que faltava. Não colho nada.", "{place}. Magram contra Gelkis de novo. Passo de fininho, que a briga não é minha.", "Um vale cheio de osso, e os mortos levantando. Deitados estavam ótimos.", "Javatusco se estranhando no Refúgio dos Costagulha. Eles que se resolvam, focinho com focinho." },
    noble = { "{place}. Um templo dos antigos elfos, entre dois grandes pilares de cristal. Inclino-me.", "Guardiões forjados outrora seguem a postos. Admirável lealdade a senhores que já se foram.", "{place}. Magram e Gelkis se dilaceram. Triste é um povo partido em dois.", "Dizem que espíritos permanecem nesta terra. Que um dia alcancem descanso.", "As fendas de mana são instáveis. O saber dos antigos pedia mais comedimento." },
    mysterious = { "{place}. Os guardiões ainda guardam. Ninguém lhes disse para parar. Talvez já nem saibam o que protegem.", "Fendas de mana que não sossegam. Algo vaza, ou tenta entrar.", "{place}. No Vale dos Ossos os mortos se levantam. Algum assunto pendente, talvez.", "Dois pilares de cristal ladeiam o templo. Não se junta tamanha força à toa.", "{place}. Há jardins onde as flores têm apetite. Convém saber de quê." },
    jovial = { "{place}. Flor que morde: meu buquê romântico vou buscar em outra freguesia.", "Esqueletos que se levantam! Eu, que sofro para sair da cama, fiquei [ofendido|ofendida].", "{place}. Dois cristais gigantes na porta do templo. Elfo antigo não lia à luz de vela!", "Centauros brigados entre si: o dobro de cascos para desviar. Que sorte a minha.", "Os javatuscos batem boca no Refúgio dos Costagulha. Belo refúgio me saiu esse!" },
},
[2521] = {
    rough = { "{place}. Parreira aqui em cima. Pelo visto, o povo sabe beber.", "Navio que voa, saindo das Aerodocas de Valanaar. Prefiro o que boia.", "{place}. Pedra em pé cantando com o vento. Contanto que não desafine a noite toda.", "Tem hipogrifo lá pelo Planalto de Shen'dar. Bicho de bico e garra eu cumprimento de longe.", "{place}. Até aqui no alto tem bandido. Minha bolsa fica onde está." },
    noble = { "{place}. Os Pináculos Rohashi pendem do próprio céu. Contemplo-os com deferência.", "Os pomares dos Baixios dos Lufopomos revelam o zelo de quem os cultiva.", "{place}. A Alta Ordem e os Moldavento não se entendem. Medirei cada palavra.", "Dizem que os Al'Aketh adoram a tormenta nas ruínas de Falaath. O fervor também se extravia.", "{place}. Valanaar, com seus navios que sulcam o ar, é prodígio que honra quem a ergueu." },
    mysterious = { "{place}. As pedras eólicas cantam. Resta saber para quem.", "A Floresta Umbréola tem guinchotes. E, dizem, ocos onde o vento entra e fica conversando.", "{place}. Em Falaath há quem anseie pela tempestade. Desejo curioso.", "Torres suspensas no ar. O que as segura não parece ter pressa de soltar.", "A Alta Ordem de um lado, os Moldavento do outro. O mesmo vento, lido de dois jeitos." },
    jovial = { "{place}. Vinhedos! Eis uma altitude que combina muito comigo.", "Pomar que não acaba mais. Se me procurarem, estarei atrás de um tronco, de boca cheia.", "{place}. Pedras cantoras: enfim uma plateia que não pode fugir de mim.", "Navios voadores! E eu que já enjoava nos que ficam na água.", "Gente que venera tempestade! Eu já reclamo de garoa, então passo longe dessa reunião." },
},
[2548] = {
    rough = { "{place}. Chão chato e um monte de rio. Vou acabar de pé encharcado.", "Bastilha de Ermoforte de um lado, Rog'mar do outro. Esses dois não tiram o olho um do outro.", "{place}. Ogro com arena, lá em Bolder'ok. Que se arrebentem entre eles.", "Crocolisco e murloc. Antes de botar a mão nessa água, eu olho bem.", "{place}. Gnoll nas Colinas Cerdosas. Quando a risada deles chega perto, eu aperto o passo." },
    noble = { "{place}. Duas fortalezas se encaram. Que a prudência vença o orgulho.", "As lavouras do Arroio dos Prados sustentam estas várzeas. Tal labuta merece amparo.", "{place}. Sussurra-se que o Martelo do Crepúsculo se oculta sob Solclaro. Ficarei [atento|atenta].", "Há piratas na Costa da Lestada. O mar lhes dá caminho, não absolvição.", "Leões percorrem estas vastidões. Seu porte impõe respeito e distância." },
    mysterious = { "{place}. Todo rio vai dar no mar. O que ele leva junto é outra história.", "Solclaro: nome luminoso para um lugar com um culto nas cavernas de baixo.", "{place}. Em Porto Detonapavio tudo tem preço. Até o silêncio, imagino.", "Na Madeireira dos Turner, árvore cai. Um dia se verá o que a mata escondia.", "{place}. Os coiotes rondam a planície. Sabem onde terminam os imprudentes." },
    jovial = { "{place}. Ogros com arena própria! Vou aplaudir de bem, bem longe.", "Moas: só perna e traseiro. Não julgo, por solidariedade.", "{place}. Porto cheio de pólvora e comerciantes. Anotado: nada de faísca nem de pechincha.", "Murlocs e piratas na mesma costa! Meu mergulho vai ter que esperar.", "Terreno plano a perder de vista. Meus joelhos mandam agradecimentos." },
},
capital = {
[1453] = {
    rough = { "{place}. Pedra branca e canal. Alguém lava isso tudo?" }, noble = { "{place}. Ventobravo reergueu-se pedra por pedra. Há lição nessa teimosia." },
    mysterious = { "Os canais levam os reflexos da catedral. Levarão também o que se cochicha?" }, jovial = { "Parque, praça de comércio, catedral! Vou me perder com muito bom gosto." } },
[1455] = {
    rough = { "Martelo batendo dia e noite. Ninguém dorme, mas sai coisa boa." }, noble = { "{place}. Talhada na montanha, a cidade mantém acesa a grande forja. Curvo-me à obra." },
    mysterious = { "{place}. Os salões formam um anel. Quem anda em círculo ouve duas vezes." }, jovial = { "Lava correndo dentro de casa! Os anões têm um jeito ousado de aquecer a sala." } },
[1457] = {
    rough = { "Silêncio, ponte e água parada. Até meu pigarro incomoda." }, noble = { "{place}. No templo da lua, a quietude é tal que se ouve a própria consciência." },
    mysterious = { "{place}. As águas quietas guardam o que refletem. E quem se debruça nelas." }, jovial = { "Cidade tão serena que, se tropeço, peço desculpa aos arbustos." } },
[1454] = {
    rough = { "{place}. Tambor, couro e fumaça. Cidade sem firula." }, noble = { "Os vales rubros de Orgrimmar ressoam como um peito que não se rende." },
    mysterious = { "Entre espinhos e tambores, os recados passam sem que se ouça uma sílaba." }, jovial = { "{place}. Uma arena na cidade! Vou torcer, de preferência bem [sentadinho|sentadinha]." } },
[1456] = {
    rough = { "Ponte de corda lá nas alturas. Quem desenhou não tinha medo de nada." }, noble = { "{place}. No alto das chapadas, os totens velam com a calma do povo tauren." },
    mysterious = { "{place}. Tão perto do céu, há quem escute os ancestrais. Ou finja." }, jovial = { "Elevador, ponte bamba e precipício. Minha coragem ficou lá embaixo!" } },
[1458] = {
    rough = { "{place}. Lodo verde no canal. Não é lugar de molhar a mão." }, noble = { "Sob as ruínas de Lordaeron, os Renegados ergueram um lar. Não lhes nego a tenacidade." },
    mysterious = { "Os boticários trabalham sem descanso. Melhor não provar nada que ofereçam." }, jovial = { "{place}. Guardas costurados! Elogio o alinhavo, ou é falta de educação?" } },
},
home = {
[1453] = {
    rough = { "{place}. Cidade de gente como eu. Aqui eu sei pechinchar." }, noble = { "Meu povo reconstruiu estes muros brancos. Ao vê-los, endireito os ombros." },
    mysterious = { "{place}. Sob a catedral e nas vielas, a minha gente fala de dois modos." }, jovial = { "Canal, pão fresco e fofoca de vizinho: coisa da minha gente, e eu adoro!" } },
[1455] = {
    rough = { "{place}. Barulho de martelo e gente do meu tamanho. Perfeito." }, noble = { "A grande forja não se apaga. Que eu saiba merecer o calor deste lar." },
    mysterious = { "{place}. Os meus escavam, constroem, calculam. Nem tudo fica à vista." }, jovial = { "Aqui todo balcão fica na altura certa. Isso, sim, é civilização!" } },
[1457] = {
    rough = { "Meu povo, minhas árvores. Sem gritaria, do jeito certo." }, noble = { "{place}. Sob as árvores do meu povo, a lua parece conhecer-me o nome." },
    mysterious = { "Os meus falam pouco junto às águas. O resto eu entendo pelas pausas." }, jovial = { "{place}. Minha gente, tão serena! E eu aqui, [cheio|cheia] de histórias compridas." } },
[1454] = {
    rough = { "{place}. Cheiro de couro, tambor, gente minha. Tá bom demais." }, noble = { "Esta é a cidade do meu povo e dos que com ele marcham. Honrá-la é dever." },
    mysterious = { "{place}. Os meus conhecem o valor de um olhar. Poupa muita palavra." }, jovial = { "Na minha cidade até o encontrão no vale vem com carinho. Quase sempre!" } },
[1456] = {
    rough = { "Totem, chapada e gente grande de fala mansa. Meu povo." }, noble = { "{place}. Aqui o meu povo vive junto ao céu, sem perder o chão de vista." },
    mysterious = { "{place}. Os totens dos meus têm rostos. Alguns parecem conhecer o meu." }, jovial = { "Minha gente mora no alto e nunca reclama da subida. Mas também, tem elevador!" } },
[1458] = {
    rough = { "{place}. Úmido, verde e cheio dos meus. Ninguém estranha a minha cara." }, noble = { "Entre os Renegados não preciso justificar que ainda caminho. Isso é muito." },
    mysterious = { "{place}. Os meus sabem o que se cala depois do fim." }, jovial = { "Minha gente! Onde mais iam elogiar o meu tom pálido e perguntar a receita?" } },
},
enemy = {
[1453] = {
    rough = { "{place}. Muro branco bonito, gente que não vai com a minha cara." }, noble = { "A catedral de Ventobravo é bela. A honra manda admiti-lo, mesmo aqui." },
    mysterious = { "Os canais deles refletem tudo. Ando longe da beirada." }, jovial = { "{place}. Se perguntarem, sou uma estátua nova. Muito nova e muito nervosa." } },
[1455] = {
    rough = { "{place}. Toca de anão. Quente, barulhenta e nada minha." }, noble = { "Altaforja é obra admirável de um povo adversário. Não diminuirei o mérito." },
    mysterious = { "{place}. Com tanto martelo, ninguém ouve o que [um estranho|uma estranha] anota." }, jovial = { "Entrei na montanha alheia. Acho que me fingir de barril não vai colar!" } },
[1457] = {
    rough = { "Cidade calada de elfo. Aqui até o passo denuncia." }, noble = { "{place}. Também os adversários têm templos. Pisarei neste com o respeito devido." },
    mysterious = { "{place}. Silêncio de elfo não é distração. É atenção." }, jovial = { "Sem fazer um pio na cidade deles. Nunca fui tão [discreto|discreta] na vida!" } },
[1454] = {
    rough = { "{place}. Estaca pontuda pra todo lado. Isso não é boas-vindas." }, noble = { "Os tambores de Orgrimmar falam de um povo altivo. Ouço-os com cautela." },
    mysterious = { "A fumaça dos vales deles encobre muita coisa. Inclusive quem passa." }, jovial = { "{place}. Sorrio para todos os lados. Ninguém sorri de volta, que povo sério!" } },
[1456] = {
    rough = { "{place}. Cidade deles, e bem no alto. Saída ruim, essa." }, noble = { "Os totens dos taurens velam sobre mim sem me conhecer. Não os ofenderei." },
    mysterious = { "{place}. De tão alto, eles veem longe. Nem sempre veem perto." }, jovial = { "Visita não convidada em cidade pendurada! Seguro na corda e no bom humor." } },
[1458] = {
    rough = { "{place}. Esgoto verde dos outros. E eu achando que já tinha visto tudo." }, noble = { "Desço à capital dos Renegados. O que era Lordaeron pede, ainda, um silêncio." },
    mysterious = { "{place}. Os boticários deles olham para mim como para um ingrediente." }, jovial = { "Vim parar numa cidade debaixo da cidade. Até o lodo aqui tem má vontade comigo!" } },
},
}

FRP.addLanguage("pt", { places = places })

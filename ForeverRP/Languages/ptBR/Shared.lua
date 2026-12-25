local _, FRP = ...

-- Portuguese (ptBR): what makes a thousand draws unlike one another (FRP.unsaid, World.lua), by tone: manners that suit any gesture, any scene and
-- anybody; sentences that go around any page of the journal (page), and around anything one says (words).
FRP.addLanguage("pt", {
    shared = {
        rough = {
            { "de sobrancelha erguida", nil, nil, "face" }, { "com um canto da boca torto", nil, nil, "face" },
            { "de queixo duro", nil, nil, "face" }, { "fazendo cara de paisagem", nil, nil, "face" }, { "disfarçando um sorriso", nil, nil, "face" },
            { "girando o pulso", nil, nil, "hand" }, { "estalando os dedos", nil, nil, "hand" }, { "com um gesto curto", nil, nil, "hand" },
            { "sacudindo a mão de leve", nil, nil, "hand" }, { "coçando a nuca", nil, nil, "hand" },
            { "olhando de esguelha", nil, nil, "eyes" }, { "de olhos apertados", nil, nil, "eyes" }, { "correndo os olhos em volta", nil, nil, "eyes" },
            { "piscando pouco", nil, nil, "eyes" }, { "sem desviar a vista", nil, nil, "eyes" },
            { "esticando o pescoço", nil, nil, "head" }, { "com a cabeça de lado", nil, nil, "head" }, { "apontando o queixo", nil, nil, "head" },
            { "fazendo que sim com a cabeça", nil, nil, "head" }, { "farejando o ar", nil, nil, "head" },
            { "endireitando as costas", nil, nil, "body" }, { "com o peito para fora", nil, nil, "body" }, { "de braços soltos", nil, nil, "body" },
            { "firme feito um toco", nil, nil, "body" }, { "com o corpo meio virado", nil, nil, "body" },
            { "fazendo um muxoxo", nil, nil, "voice", mute = true }, { "soltando um grunhido", nil, nil, "voice", mute = true },
            { "engolindo as palavras", nil, nil, "voice", mute = true }, { "pigarreando", nil, nil, "voice", mute = true },
            { "sem abrir a boca", nil, nil, "voice", mute = true },
        },
        noble = {
            { "de semblante grave", nil, nil, "face" }, { "com o rosto sereno", nil, nil, "face" }, { "de expressão branda", nil, nil, "face" },
            { "com um sorriso contido", nil, nil, "face" }, { "de lábios cerrados", nil, nil, "face" },
            { "com a mão sobre o peito", nil, nil, "hand" }, { "estendendo a mão livre", nil, nil, "hand" },
            { "palma voltada para cima", nil, nil, "hand" }, { "fazendo um gesto amplo", nil, nil, "hand" }, { "tocando a testa com dois dedos", nil, nil, "hand" },
            { "de olhos firmes", nil, nil, "eyes" }, { "com os olhos atentos", nil, nil, "eyes" }, { "olhando com respeito", nil, nil, "eyes" },
            { "de pálpebras baixas", nil, nil, "eyes" }, { "piscando com vagar", nil, nil, "eyes" },
            { "girando o rosto de leve", nil, nil, "head" }, { "curvando a cabeça", nil, nil, "head" }, { "assentindo devagar", nil, nil, "head" },
            { "fazendo uma breve mesura", nil, nil, "head" }, { "erguendo o queixo", nil, nil, "head" },
            { "de postura reta", nil, nil, "body" }, { "alinhando os ombros", nil, nil, "body" }, { "de peito aberto", nil, nil, "body" },
            { "com movimentos comedidos", nil, nil, "body" }, { "sem o menor alvoroço", nil, nil, "body" },
            { "em silêncio solene", nil, nil, "voice", mute = true }, { "sem proferir palavra", nil, nil, "voice", mute = true },
            { "guardando as palavras", nil, nil, "voice", mute = true }, { "num murmúrio grave", nil, nil, "voice", mute = true },
            { "calando por um instante", nil, nil, "voice", mute = true },
        },
        mysterious = {
            { "de expressão impenetrável", nil, nil, "face" }, { "com um quase sorriso", nil, nil, "face" },
            { "sem alterar o semblante", nil, nil, "face" }, { "com ar de quem sabe mais", nil, nil, "face" }, { "mordendo o canto do lábio", nil, nil, "face" },
            { "tocando o queixo", nil, nil, "hand" }, { "recolhendo os dedos um a um", nil, nil, "hand" },
            { "desenhando um círculo no ar", nil, nil, "hand" }, { "mão escondida nas costas", nil, nil, "hand" }, { "polegar pousado no pulso", nil, nil, "hand" },
            { "de olhar fixo", nil, nil, "eyes" }, { "fitando o vazio", nil, nil, "eyes" }, { "de pupilas atentas", nil, nil, "eyes" },
            { "espiando por entre as pálpebras", nil, nil, "eyes" }, { "sem piscar", nil, nil, "eyes" },
            { "com o queixo recolhido", nil, nil, "head" }, { "inclinando a cabeça um pouco", nil, nil, "head" }, { "assentindo de leve", nil, nil, "head" },
            { "com a nuca reta", nil, nil, "head" }, { "virando só o pescoço", nil, nil, "head" },
            { "com o peso para trás", nil, nil, "body" }, { "de ombros curvados", nil, nil, "body" }, { "sem se virar por inteiro", nil, nil, "body" },
            { "recolhendo os braços", nil, nil, "body" }, { "imóvel por um momento", nil, nil, "body" },
            { "num murmúrio ininteligível", nil, nil, "voice", mute = true }, { "deixando a frase no ar", nil, nil, "voice", mute = true },
            { "com um ruído indecifrável", nil, nil, "voice", mute = true }, { "sem dizer o que pensa", nil, nil, "voice", mute = true },
            { "sem soltar um som", nil, nil, "voice", mute = true },
        },
        jovial = {
            { "com cara de [bobo|boba] feliz", nil, nil, "face" }, { "fazendo uma careta enorme", nil, nil, "face" }, { "com a sobrancelha dançando", nil, nil, "face" },
            { "com um sorriso de orelha a orelha", nil, nil, "face" }, { "segurando o riso", nil, nil, "face" },
            { "abanando a mão com alarde", nil, nil, "hand" }, { "rodopiando o pulso", nil, nil, "hand" },
            { "de polegar para cima", nil, nil, "hand" }, { "levando a mão à testa em drama", nil, nil, "hand" },
            { "de dedo em riste", nil, nil, "hand" },
            { "piscando um olho", nil, nil, "eyes" }, { "de olhos arregalados", nil, nil, "eyes" }, { "com brilho no olhar", nil, nil, "eyes" },
            { "espiando pelo canto do olho", nil, nil, "eyes" }, { "virando os olhos para o alto", nil, nil, "eyes" },
            { "tombando a cabeça para o lado", nil, nil, "head" }, { "balançando o cocuruto", nil, nil, "head" },
            { "assentindo com exagero", nil, nil, "head" }, { "erguendo o queixo com pompa", nil, nil, "head" }, { "fazendo uma mesura cômica", nil, nil, "head" },
            { "estufando o peito", nil, nil, "body" }, { "posando de [herói|heroína]", nil, nil, "body" }, { "gingando o corpo", nil, nil, "body" },
            { "sacudindo os ombros", nil, nil, "body" }, { "de braços bem abertos", nil, nil, "body" },
            { "cantarolando sem letra", nil, nil, "voice", mute = true }, { "soltando um cocoricó", nil, nil, "voice", mute = true },
            { "imitando uma fanfarra", nil, nil, "voice", mute = true }, { "estalando a língua de gosto", nil, nil, "voice", mute = true },
            { "fazendo fom-fom com a boca", nil, nil, "voice", mute = true },
        },
    },
    frames = {
        page = {
            open = {
                rough = {
                    "Vou anotar do meu jeito.", "Escrevo sem enfeite nem rodeio.", "Lá vai a pena, sem cerimônia.", "Minha letra é feia, mas é minha.",
                    "Isso vai pro papel, que aguenta.", "Deixa eu botar no caderno.", "Não é pra ficar bonito, é pra guardar.", "Pena na mão, cabeça no lugar.",
                    "Anoto antes que a memória falhe.", "Vai pra folha sem passar a limpo.", "Começo sem pensar muito.", "Melhor botar isso por escrito.",
                },
                noble = {
                    "Lavro estas linhas com esmero.", "Detenho-me para escrever.", "Cumpre-me pôr isto por escrito.",
                    "Tomo a pena com gravidade.", "Deixo nota, como é de costume.", "Confio ao papel o que a memória guarda.",
                    "Para que não se perca, escrevo.", "Uma página, dedicada a isto.", "Anoto, pois a memória é frágil.",
                    "Convém registrar enquanto me lembro.", "Abro o caderno com toda a atenção.", "Passo ao papel o que me cabe guardar.",
                },
                mysterious = {
                    "Anoto o que não se diz em voz alta.", "Molho a pena em silêncio.", "Escrevo para quem souber ler.", "Há coisas que só cabem no papel.",
                    "Escrevo miúdo, de propósito.", "Deixo um rastro, pouco visível.", "Abro a página devagar.", "Confio isto a poucas linhas.",
                    "Uma marca discreta, como sempre.", "A memória pede um esconderijo.", "Vou anotar sem que ninguém saiba.", "Tomo a pena com cuidado.",
                },
                jovial = {
                    "Ah, a pena já pulou na minha mão!", "Vou escrever, e não reclame do borrão.", "A minha caligrafia pede desculpas.",
                    "Cá estou eu, de caderno em punho!", "Anoto com garranchos, sem vergonha.", "Mais tinta para a minha velha mania.",
                    "Lá vou eu, memória afora!", "Registro logo, antes que eu exagere.", "Aquecendo os dedos para escrever.",
                    "Aviso logo: a ortografia é por minha conta.", "Pena a postos, e que ela colabore.", "Tomo nota, que a minha cabeça é furada.",
                },
            },
            close = {
                rough = {
                    "Fica assim, do jeito que é.", "Fecho o caderno e pronto.", "Tinta seca, serviço feito.", "Releio um dia, se der vontade.",
                    "Chega de rabisco.", "Que fique escrito e basta.", "Vou parando por aqui.", "Não tem mais o que pôr.",
                    "A lembrança fica, o resto passa.", "Tampa no tinteiro e acabou.", "Pronto, tá guardado.", "O que faltar, a cabeça lembra.",
                },
                noble = {
                    "Assim fica registrado.", "Fecho o caderno com a devida calma.", "Ponho a pena de lado, com respeito.",
                    "A tinta seca, e a nota permanece.", "Que a página o preserve.", "Aqui termino a escrita.",
                    "Concluo com o decoro possível.", "Que se conserve como está.", "Que a memória se contente com isto.",
                    "Encerro o registro com sobriedade.", "Que o tempo respeite estas linhas.", "Nada mais me cabe escrever.",
                },
                mysterious = {
                    "O resto fica entre as linhas.", "Que a memória seja discreta.", "Fecho o tinteiro sem ruído.", "Ficará na sombra, como convém.",
                    "A pena se cala.", "Paro antes de dizer demais.", "Cada um lerá como puder.", "Ninguém precisa saber mais.",
                    "Que a página guarde o segredo.", "Dobro o canto da folha.", "Tudo o mais é silêncio.", "Selo estas palavras comigo.",
                },
                jovial = {
                    "Assinado: eu, [o próprio|a própria].", "Pronto, o caderno sobreviveu.", "Guardo a pena antes que ela reclame.", "A tinta que se entenda com o papel.",
                    "Fecho o caderno antes que eu enrole.", "Viro a folha sem derrubar a tinta.", "Quem ler, que perdoe os garranchos.", "Tinteiro fechado, dedos manchados.",
                    "Ponto final, e dos bem redondos.", "Se a memória falhar, está escrito.", "Chega, que a mão pede folga.", "Mais uma linha para a posteridade.",
                },
            },
        },
        words = {
            open = {
                rough = {
                    "Aqui, ó.", "Deixa eu falar, e tu escuta.", "Um dedo de prosa.", "Olha, é o seguinte.",
                    "Tá, lá vai.", "Escuta, que é rápido.", "Ô, uma palavra.", "Já que é pra falar, falo.",
                    "Ouve aí.", "Vou direto ao assunto.", "Abre o ouvido.", "Deixa eu soltar o verbo.",
                },
                noble = {
                    "Permita-me uma palavra.", "Peço um momento de atenção.", "Se me permite falar.", "Conceda-me um instante.",
                    "Seja-me lícito falar.", "Gostaria de dizer uma coisa.", "Com a sua licença.", "Tenha a bondade de ouvir.",
                    "Solicito a sua atenção, por obséquio.", "Não me alongarei.", "Tomo a liberdade de falar.", "Peço vênia para falar.",
                },
                mysterious = {
                    "Uma coisa, e só uma.", "Preste atenção às entrelinhas.", "Não vou repetir.", "Escute bem, se puder.",
                    "Cá entre nós.", "Vou dizer uma parte.", "Se quiser ouvir, ouça.", "Serei breve, talvez.",
                    "Repare no que fica de fora.", "Vou falar baixo, e você entende.", "Chegue o ouvido.", "Só para os seus ouvidos.",
                },
                jovial = {
                    "Ah, deixa eu falar!", "Atenção, lá vem discurso!", "Um minutinho da sua ilustre orelha!", "Abram alas para a minha voz!",
                    "Vou falar, e ninguém me impede!", "Rufem os tambores, que eu falo!", "Eu sei que sou eloquente, então ouça!", "Tenho a palavra e vou usar!",
                    "Silêncio na plateia, por gentileza!", "Esta vai ser rápida, eu juro!", "Dou a palavra a mim [mesmo|mesma]!", "Prepare o ouvido, que eu começo!",
                },
            },
            close = {
                rough = {
                    "Pronto, falei.", "Tá dito, e não volto atrás.", "Era isso, e acabou.", "Já falei o que tinha.",
                    "Ponto final, sem enrolação.", "Pronto, a coisa tá dita.", "Falei e tô quite.", "Tá falado, deixa pra lá.",
                    "Disse o que tinha de dizer.", "Acabou a prosa, e não tem mais.", "Fica assim, e tá bom.", "Não vou repetir nada, não.",
                },
                noble = {
                    "Está dito, com o devido respeito.", "Assim falei.", "Nada mais direi.", "Eis o que tinha a expressar.",
                    "É o que me cabia dizer.", "Encerro a minha fala.", "Não há mais o que acrescentar.", "Com isso, concluo.",
                    "São essas as minhas palavras.", "Tenho dito.", "O restante fica por conta da discrição.", "Que assim se considere.",
                },
                mysterious = {
                    "O resto fica comigo.", "Não há mais que isso.", "Ficou entre nós, ou não.", "Entenda como quiser.",
                    "Faça de conta que não ouviu.", "Depois disso, silêncio.", "Digo isso e calo.", "Que fique por aí.",
                    "Já falei demais.", "Melhor deixar assim, sem pressa.", "Fica a dúvida, e a dúvida é sua.", "Chega, e não se fala mais disso.",
                },
                jovial = {
                    "Aplausos, por favor! Ou nem tanto.", "Pronto, o discurso acabou!", "Fim do espetáculo, vaiem à vontade.", "E é só, sem bis.",
                    "Falei bonito, modéstia à parte.", "Fim da palestra, deixo o palco.", "Pronto, a voz já cansou.", "Ufa, quase me emocionei comigo.",
                    "Cortina! Ah, não tem cortina.", "Guardem os tomates, já terminei!", "Tá, eu paro antes que piore.", "Falei demais, como de costume.",
                },
            },
        },
    },
})

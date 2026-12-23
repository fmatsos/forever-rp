local _, FRP = ...

-- Pieces that suit the moment, Russian (ruRU), written in the language: the weather, the gear worn, a fight just over,
-- a return from the dead. Same format as Pieces.lua; "greet" also stands for the introduction and for the NPCs.
-- "moment" in the uses: an act and a manner never both tell the same moment. е is written for ё.

local P = FRP.PIECES.ru
local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- Rough: ты
add("rustre", MEET, "acts", {
    { "отряхивается как мокрый пес и кивает {cible:2}", "pluie", "monte", "corps tete moment", w = 3 },
    { "машет {cible:2} из-под струй дождя", "pluie", nil, "main moment", w = 3 },
    { "шлепает по лужам навстречу {cible:2}", "pluie", "monte", "corps moment", w = 3 },
    { "сбивает снег с плеч и кивает {cible:2}", "neige", nil, "main tete moment", w = 3 },
    { "топчется в снегу перед {cible:4}", "neige", "monte", "corps moment", weak = true, w = 3 },
    { "отплевывается от песка и кивает {cible:2}", "sable", nil, "voix tete moment", w = 3 },
    { "щурится от песка и машет {cible:2}", "sable", nil, "yeux main moment", w = 3 },
    { "обтирает меч о штанину и поворачивается к {cible:2}", "epee aprescombat", "monte", "main corps moment", weak = true, w = 3 },
    { "опускает булаву на землю и кивает {cible:2}", "masse", "monte", "main tete" },
    { "закидывает топор на плечо и глядит на {cible:3}", "hache", nil, "main yeux", weak = true },
    { "опирается на посох и разглядывает {cible:3}", "baton", "monte pnj", "main yeux", weak = true },
    { "бухает кулаком по щиту при виде {cible:1}", "bouclier", nil, "main yeux" },
    { "стучит пальцем по шлему и кивает {cible:2}", "casque", nil, "main tete" },
    { "откидывает капюшон и кивает {cible:2}", "capuche", nil, "main tete" },
    { "сует большие пальцы за ремень и кивает {cible:2}", "ceinture", nil, "main tete" },
    { "хлопает перчаткой о перчатку и машет {cible:2}", "gants", nil, "main" },
})
add("rustre", LEAVE, "acts", {
    { "выжимает бороду на глазах у {cible:1}", "pluie barbe", nil, "main moment", weak = true, w = 3 },
    { "выливает воду из сапога под взглядом {cible:1}", "pluie bottes", "monte moitauren", "main moment", weak = true, w = 3 },
    { "шумно переводит дух и поворачивается к {cible:2}", "aprescombat", "moimort monte", "corps voix moment", weak = true, w = 2 },
    { "вытирает лоб и кивает {cible:2}", "aprescombat", "moimort casque", "main tete moment", w = 2 },
    { "ощупывает себе ребра и кивает {cible:2}", "revenant", nil, "main tete moment", w = 2 },
})
add("rustre", "battle", "acts", {
    { "взвешивает булаву на ладони и кивает {cible:2}", "masse", nil, "main tete" },
    { "плюет на лезвие топора и подмигивает {cible:2}", "hache", nil, "main voix yeux" },
    { "выдергивает меч и встает рядом с {cible:4}", "epee", "monte", "main corps" },
    { "гремит щитом и подзывает {cible:3}", "bouclier", nil, "main" },
    { "перебрасывает кинжал из руки в руку и подмигивает {cible:2}", "dague", nil, "main yeux" },
})
add("rustre", ALL, "manners", {
    { "роняя капли во все стороны", "pluie", nil, "corps moment", w = 3 },
    { "начихав на дождь", "pluie", nil, "mine moment", w = 3 },
    { "надвинув капюшон по самый нос", "pluie capuche", nil, "tete moment", w = 3 },
    { "дыша в озябшие кулаки", "neige", "moimort", "main voix moment", w = 3 },
    { "вытряхивая снег из бороды", "neige barbe", nil, "main moment", w = 3 },
    { "топая, чтобы согреться", "neige", "moimort monte", "corps moment", w = 3 },
    { "протирая глаза кулаком", "sable", nil, "main yeux moment", w = 3 },
    { "выплевывая песок", "sable", nil, "voix moment", w = 3 },
    { "смахивая пот с бровей", "aprescombat", "moimort pluie casque", "main chaud moment", w = 2 },
    { "еще не отдышавшись", "aprescombat", "moimort", "voix moment", w = 2 },
    { "щупая себя за бока", "revenant", nil, "main moment", w = 2 },
    { "поправляя съехавший шлем", "casque", nil, "main tete" },
})
add("rustre", MEET, "speech", {
    { "Ну и погодка, а?", "pluie", nil, nil, w = 3 },
    { "Промок[|ла] до исподнего.", "pluie", "moimort", nil, w = 3 },
    { "Одним лягушкам раздолье.", "pluie", nil, nil, w = 3 },
    { "Борода весит как мокрый тулуп.", "pluie barbe", nil, nil, w = 3 },
    { "Все железо заржавеет, помяни мое слово.", "pluie metal", nil, nil, w = 3 },
    { "Пальцев на ногах не чую.", "neige", "moimort moitauren", nil, w = 3 },
    { "В такую пору сидят у печки.", "neige", nil, nil, w = 3 },
    { "Прямо как дома.", "neige moinain", nil, nil, w = 3 },
    { "Снегу за шиворот набилось, чтоб его.", "neige", "moimort", nil, w = 3 },
    { "Песок уже на зубах скрипит.", "sable", nil, nil, w = 3 },
    { "Эта дрянь лезет во все щели.", "sable", nil, nil, w = 3 },
    { "Рот лишний раз не разевай, наешься песку.", "sable", nil, nil, w = 3 },
    { "Не принюхивайся, я только из драки.", "aprescombat", nil, nil, w = 2 },
    { "Тут только что было весело.", "aprescombat", nil, nil, w = 2 },
    { "Безносая меня не взяла.", "revenant", "moimort", nil, w = 2 },
    { "Я с того света. Не спрашивай.", "revenant", "moimort", nil, w = 2 },
    { "Был[|а] на той стороне. Темно и наливать некому.", "revenant", "moimort", nil, w = 2 },
    { "Ну, помер[|ла] разок. С кем не бывает.", "revenant moimort", nil, nil, w = 3 },
})
add("rustre", "toast", "speech", {
    { "Вот такую сырость я уважаю.", "pluie", nil, nil, w = 3 },
    { "Разбавлять не надо, с неба уже долили.", "pluie", nil, nil, w = 3 },
    { "Ну, чтоб кишки оттаяли.", "neige", "moimort", nil, w = 3 },
    { "Прикрой кружку, не то будет каша с песком.", "sable", nil, "kubok", w = 3 },
    { "После мордобоя идет как по маслу.", "aprescombat", nil, nil, w = 2 },
    { "За мою шкуру. Ей досталось.", "revenant", "moimort", "za", w = 2 },
    { "Наливай полнее, на том свете не подают.", "revenant", nil, nil, w = 2 },
})
add("rustre", "battle", "speech", {
    { "Под ногами скользко, не навернись.", "pluie", nil, nil, w = 3 },
    { "Помашем железом — согреемся.", "neige", "moimort", nil, w = 3 },
    { "Ни черта не видать, бей на звук.", "sable", nil, nil, w = 3 },
    { "Булава застоялась.", "masse" },
    { "Топор просит работы.", "hache" },
    { "Меч наточен. Я тоже.", "epee" },
    { "Держись за моим щитом.", "bouclier", "guerrier" },
    { "Ткну кинжалом, где не ждут.", "dague" },
    { "Ну, еще разок.", "aprescombat", nil, nil, w = 2 },
    { "На этот раз помирать не стану.", "revenant", nil, nil, w = 2 },
})
add("rustre", "victory", "speech", {
    { "Дождь за нами приберет.", "pluie", nil, nil, w = 3 },
    { "Ну вот, хоть кровь по жилам пошла.", "neige", "moimort", nil, w = 3 },
    { "Песку наглотал[ся|ась] больше, чем тумаков.", "sable", nil, nil, w = 3 },
    { "Добрая булава, не подвела.", "masse" },
    { "Топор поработал на славу.", "hache" },
    { "Щит и не такое видал.", "bouclier" },
    { "Меч можно и в ножны.", "epee" },
})
add("rustre", "thanks", "speech", {
    { "Спасибо. Да еще в такую погоду.", "pluie", nil, nil, w = 3 },
    { "Спасибо. На морозе такое вдвойне ценно.", "neige", "moimort", nil, w = 3 },
    { "Спасибо. После того света любой доброте рад[|а].", "revenant", "moimort pnj", nil, w = 2 },
})
add("rustre", "farewell", "speech", {
    { "Дуй под крышу, льет же.", "pluie", "pnj", nil, w = 3 },
    { "Прячься, пока не заржавел{|а}.", "pluie maille", "pnj", nil, w = 3 },
    { "Укутайся, а то превратишься в сугроб.", "neige", "pnj", nil, w = 3 },
    { "Глаза береги, песок злой.", "sable", nil, nil, w = 3 },
    { "Намахал[ся|ась] я на сегодня.", "aprescombat", nil, nil, w = 2 },
    { "Смотри не помри, обратно топать долго.", "revenant", "pnj mort", nil, w = 2 },
})

---------------------------------------------------------------- Noble: вы
add("noble", MEET, "acts", {
    { "стряхивает капли с плаща и кланяется {cible:2}", "pluie cape", "monte", "main corps moment", w = 3 },
    { "кланяется {cible:2} прямо под дождем", "pluie", "monte", "corps moment", w = 3 },
    { "смахивает снег с плаща и приветствует {cible:3}", "neige cape", nil, "main moment", w = 3 },
    { "склоняется перед {cible:4} посреди снегопада", "neige", "monte", "corps moment", w = 3 },
    { "отнимает ладонь от глаз и приветствует {cible:3}", "sable", nil, "main yeux moment", w = 3 },
    { "вкладывает меч в ножны и кланяется {cible:2}", "epee aprescombat", "monte", "main corps moment", w = 3 },
    { "опускает булаву и приветствует {cible:3}", "masse aprescombat", nil, "main moment", w = 3 },
    { "снимает шлем перед {cible:4}", "casque", nil, "main", w = 2 },
    { "прижимает щит к груди и кланяется {cible:2}", "bouclier", "monte", "main corps" },
    { "откидывает капюшон и склоняет голову перед {cible:4}", "capuche", nil, "main tete" },
    { "снимает перчатку и приветствует {cible:3}", "gants", nil, "main" },
    { "оправляет плащ и кланяется {cible:2}", "cape", "monte", "main corps" },
    { "касается посохом земли в знак уважения к {cible:2}", "baton", "monte", "main" },
})
add("noble", MEET, "acts", {
    { "укрывает {cible:3} от дождя краем плаща", "pluie cape", "monte pnj moipetit present", "main contact moment", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "заслоняет {cible:3} щитом", "bouclier", "monte trophaut", "main corps", w = 2 },
    { "обнажает меч и салютует {cible:2}", "epee", nil, "main" },
    { "поднимает булаву и кивает {cible:2}", "masse", nil, "main tete" },
    { "берет топор наизготовку и встает подле {cible:1}", "hache", "monte", "main corps" },
})
add("noble", ALL, "manners", {
    { "укрывшись плащом от дождя", "pluie cape", nil, "main moment", w = 3 },
    { "нимало не сетуя на ливень", "pluie", nil, "mine moment", w = 3 },
    { "не замечая стекающих по лицу капель", "pluie", "coiffe", "mine moment", w = 3 },
    { "запахнув плащ потуже", "neige cape", nil, "main moment", w = 3 },
    { "смахивая снежинки с ресниц", "neige", nil, "yeux main moment", w = 3 },
    { "заслоняя глаза от песка", "sable", nil, "main yeux moment", w = 3 },
    { "поправив шлем", "casque", nil, "main" },
    { "с тихой благодарностью в глазах", "revenant", nil, "yeux mine moment", w = 2 },
    { "с какой-то новой ясностью во взгляде", "revenant", nil, "yeux mine moment", w = 2 },
})
add("noble", LEAVE, "manners", {
    { "переводя дух после схватки", "aprescombat", "moimort", "voix moment", w = 2 },
    { "вновь обретая спокойствие", "aprescombat", nil, "mine moment", w = 2 },
    { "опустив щит", "bouclier aprescombat", "monte", "main moment", w = 2 },
})
add("noble", MEET, "speech", {
    { "Печальная погода для встречи.", "pluie", nil, nil, w = 3 },
    { "Вам бы укрыться от этой воды.", "pluie", nil, nil, w = 3 },
    { "Даже ливень не омрачит мне встречу с вами.", "pluie", nil, nil, w = 3 },
    { "Под снегом все дышит покоем.", "neige", nil, nil, w = 3 },
    { "В такую стужу хорошо делить очаг.", "neige", "moimort", nil, w = 3 },
    { "Как бел этот день. Рад[|а] вас видеть.", "neige jour", nil, nil, w = 3 },
    { "Этот песок не щадит никого.", "sable", nil, nil, w = 3 },
    { "Прикройте лицо, прошу вас.", "sable", nil, nil, w = 3 },
    { "Простите мой вид, я прямо из боя.", "aprescombat", nil, nil, w = 2 },
    { "Смерть вернула меня [живым|живой]. Я это ценю.", "revenant", "moimort", nil, w = 2 },
    { "Долгим был мой путь назад. Отрадно видеть ваше лицо.", "revenant", nil, nil, w = 2 },
    { "У Света на меня еще есть планы.", "revenant moipaladin", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "Пусть эта чаша заставит нас забыть о дожде.", "pluie", nil, "kubok", w = 3 },
    { "Пусть эта чаша заменит нам очаг.", "neige", "moimort", "kubok", w = 3 },
    { "Выпьем, пока песок не добрался до дна.", "sable", nil, nil, w = 3 },
    { "За тех, кто сегодня сражался.", "aprescombat", nil, "za", w = 2 },
    { "За жизнь, что мне возвращена.", "revenant", "moimort", "za", w = 2 },
    { "За то, что я снова могу поднять с вами чашу.", "revenant", nil, "za kubok", w = 2 },
})
add("noble", "battle", "speech", {
    { "Дождь нас не остановит.", "pluie", nil, nil, w = 3 },
    { "Пусть мороз сохранит нам ясность ума.", "neige", "moimort", nil, w = 3 },
    { "Держимся вместе, в этой мгле легко потеряться.", "sable", nil, nil, w = 3 },
    { "Мой щит прикроет вас.", "bouclier", nil, nil, w = 2 },
    { "Мой меч к вашим услугам.", "epee" },
    { "Да не промахнется моя булава.", "masse" },
    { "Мой топор будет рядом с вами.", "hache" },
    { "Еще один бой. Я готов[|а].", "aprescombat", nil, nil, w = 2 },
    { "Я видел[|а] смерть вблизи. Более она меня не страшит.", "revenant", "moimort", nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "Пусть дождь омоет это место.", "pluie", nil, nil, w = 3 },
    { "Скоро снег укроет все это.", "neige", nil, nil, w = 3 },
    { "Песок вскоре скроет наши следы.", "sable", nil, nil, w = 3 },
    { "Щит выдержал, и мы тоже.", "bouclier" },
    { "Клинок может отдохнуть.", "epee" },
    { "Судьба дала мне еще один день, и не напрасно.", "revenant", nil, nil, w = 2 },
})
add("noble", "thanks", "speech", {
    { "Благодарю. И это в такой ливень.", "pluie", nil, nil, w = 3 },
    { "Благодарю вас. Ваша доброта греет и в мороз.", "neige", "moimort", nil, w = 3 },
    { "Благодарю. Вернувшись издалека, на многое смотришь иначе.", "revenant", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "Да стихнет поскорее этот дождь.", "pluie", nil, nil, w = 3 },
    { "Пусть снег будет к вам милостив.", "neige", nil, nil, w = 3 },
    { "Берегите глаза, этот песок беспощаден.", "sable", nil, nil, w = 3 },
    { "Отдохните. Боев на сегодня довольно.", "aprescombat", "pnj", nil, w = 2 },
    { "Дорожите каждым днем. Я знаю ему цену.", "revenant", "mort", nil, w = 2 },
})

---------------------------------------------------------------- Mysterious: вы
add("mysterious", MEET, "acts", {
    { "выступает из пелены дождя перед {cible:4}", "pluie", nil, "corps moment", weak = true, w = 3 },
    { "наблюдает за {cible:4} сквозь струи дождя", "pluie", nil, "yeux moment", weak = true, w = 3 },
    { "замирает под снегом в нескольких шагах от {cible:1}", "neige", nil, "corps moment", weak = true, w = 3 },
    { "дает снежинке растаять на ладони и глядит на {cible:3}", "neige", "moimort gants", "main yeux moment", weak = true, w = 3 },
    { "выходит из песчаной мглы перед {cible:4}", "sable", "monte", "corps moment", weak = true, w = 3 },
    { "медленно отирает клинок на глазах у {cible:1}", "epee aprescombat", nil, "main moment", weak = true, w = 3 },
    { "вертит кинжал в пальцах и следит за {cible:4}", "dague", nil, "main yeux", weak = true, w = 2 },
    { "склоняет посох в сторону {cible:1}", "baton", nil, "main", w = 2 },
    { "кивает {cible:2} из глубины капюшона", "capuche", nil, "tete" },
    { "медленно стягивает перчатку и смотрит на {cible:3}", "gants", nil, "main yeux", weak = true },
    { "запахивает плащ и кивает {cible:2}", "cape", nil, "main tete" },
    { "медленно снимает шлем и смотрит на {cible:3}", "casque", "pnj", "main yeux", weak = true },
})
add("mysterious", "battle", "acts", {
    { "плавно обнажает меч и встает рядом с {cible:4}", "epee", "monte", "main corps" },
    { "проверяет остроту кинжала и кивает {cible:2}", "dague", nil, "main tete", w = 2 },
    { "чертит концом посоха круг перед {cible:4}", "baton", "monte", "main", w = 2 },
    { "поглаживает лезвие топора и кивает {cible:2}", "hache", nil, "main tete" },
})
add("mysterious", ALL, "manners", {
    { "словно дождя не существует", "pluie", nil, "mine moment", w = 3 },
    { "не пытаясь укрыться от дождя", "pluie", nil, "corps moment", w = 3 },
    { "надвинув капюшон на самые глаза", "pluie capuche", nil, "tete moment", w = 3 },
    { "ни разу не поежившись", "neige", nil, "corps moment", w = 3 },
    { "позволяя снегу белить плечи", "neige", nil, "corps moment", w = 3 },
    { "не боясь песка", "sable", nil, "mine moment", w = 3 },
    { "прикрыв лицо краем плаща", "sable cape", nil, "main mine moment", w = 3 },
    { "играя кинжалом", "dague", nil, "main" },
    { "проведя пальцем по клинку", "epee", nil, "main" },
    { "все еще глядя куда-то вдаль", "revenant", nil, "yeux moment", w = 2 },
    { "с нездешним выражением лица", "revenant", nil, "mine moment", w = 2 },
})
add("mysterious", "farewell", "manners", {
    { "не оглядываясь на место схватки", "aprescombat", nil, "yeux moment", w = 2 },
})
add("mysterious", MEET, "speech", {
    { "Дождь смывает следы. Весьма кстати.", "pluie", nil, nil, w = 3 },
    { "Прислушайтесь к каплям. Они многое знают.", "pluie", nil, nil, w = 3 },
    { "Снег хранит отпечатки. Будьте осторожны.", "neige", nil, nil, w = 3 },
    { "Как все смолкает под снегом.", "neige", nil, nil, w = 3 },
    { "Этот песок кого-то ищет.", "sable", nil, nil, w = 3 },
    { "Песок засыпает и дороги, и тайны.", "sable", nil, nil, w = 3 },
    { "Здесь ничего не произошло. Запомните это.", "aprescombat", nil, nil, w = 2 },
    { "Вы слышали шум? Вам показалось.", "aprescombat", nil, nil, w = 2 },
    { "По ту сторону о вас спрашивали.", "revenant", nil, nil, w = 2 },
    { "Я вернул[ся|ась] оттуда, где не разговаривают.", "revenant", nil, nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "За дождь, что путает следы.", "pluie", nil, "za", w = 3 },
    { "За то, что лежит под снегом.", "neige", nil, "za", w = 3 },
    { "За то, что занесли пески.", "sable", nil, "za", w = 3 },
    { "За мертвых. Они передают поклон.", "revenant", nil, "za", w = 2 },
})
add("mysterious", "battle", "speech", {
    { "В таком дожде нас не услышат.", "pluie", nil, nil, w = 3 },
    { "На снегу красное видно издалека.", "neige", nil, nil, w = 3 },
    { "Песок слепит их. Не нас.", "sable", nil, nil, w = 3 },
    { "Мой кинжал уже знает дорогу.", "dague", nil, nil, w = 2 },
    { "Мой клинок не любит ждать.", "epee" },
    { "Топору надоело молчать.", "hache" },
    { "Еще не стихло, а уже все сначала.", "aprescombat", nil, nil, w = 2 },
    { "Я только что оттуда. Могу показать им дорогу.", "revenant", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "Дождь унесет их имена.", "pluie", nil, nil, w = 3 },
    { "Снег сохранит эту тайну.", "neige", nil, nil, w = 3 },
    { "Песок никому не расскажет.", "sable", nil, nil, w = 3 },
    { "Клинок доволен. Пока.", "epee" },
    { "На этот раз там остались они.", "revenant", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Благодарю. Даже дождь не смоет этот долг.", "pluie", nil, nil, w = 3 },
    { "Благодарю. Мертвые не бывают столь любезны.", "revenant", "moimort", nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "Дождь скроет мой уход.", "pluie", nil, nil, w = 3 },
    { "Не ходите по моим следам на снегу.", "neige", "pnj", nil, w = 3 },
    { "К утру пески все забудут.", "sable", nil, nil, w = 3 },
    { "Забудьте, откуда доносился лязг.", "aprescombat", nil, nil, w = 2 },
    { "Если я снова исчезну, не оплакивайте.", "revenant", "pnj", nil, w = 2 },
})

---------------------------------------------------------------- Jovial: вы
add("jovial", MEET, "acts", {
    { "ловит языком капли и машет {cible:2}", "pluie", nil, "main voix moment", w = 2 },
    { "прыгает обеими ногами в лужу перед {cible:4}", "pluie", "monte moitauren", "corps moment", weak = true, w = 2 },
    { "кидает снежок к ногам {cible:1}", "neige", "monte pnj", "main moment", weak = true, w = 3 },
    { "рисует на снегу рожицу для {cible:1}", "neige", "monte", "main moment", weak = true, w = 3 },
    { "высыпает песок из сапога на глазах у {cible:1}", "sable bottes", "monte moitauren", "main moment", weak = true, w = 3 },
    { "вскидывает руки перед {cible:4} как после славного представления", "aprescombat", nil, "main moment", weak = true },
    { "приподнимает шлем вместо шляпы перед {cible:4}", "casque", nil, "main", w = 2 },
    { "отбивает дробь на щите при виде {cible:1}", "bouclier", nil, "main yeux" },
    { "жонглирует кинжалом перед {cible:4}", "dague", "monte", "main", weak = true },
    { "взмахивает плащом и кланяется {cible:2}", "cape", "monte", "main corps" },
    { "крутит посох колесом перед {cible:4}", "baton", nil, "main", weak = true },
    { "выглядывает из-под капюшона и подмигивает {cible:2}", "capuche", nil, "yeux tete" },
    { "щелкает пряжкой ремня и подмигивает {cible:2}", "ceinture", nil, "main yeux" },
    { "машет {cible:2} снятой перчаткой", "gants", nil, "main" },
})
add("jovial", "battle", "acts", {
    { "барабанит по щиту и подзывает {cible:3}", "bouclier", nil, "main" },
    { "выписывает мечом восьмерки перед {cible:4}", "epee", "monte", "main", weak = true },
    { "представляет {cible:2} свою булаву как старую подругу", "masse", nil, "main" },
    { "чмокает топорище и ухмыляется {cible:2}", "hache", nil, "main mine voix" },
})
add("jovial", ALL, "manners", {
    { "хохоча под дождем", "pluie", nil, "voix mine moment", w = 3 },
    { "прыгая через лужи", "pluie", "monte moitauren", "corps contact moment", w = 3 },
    { "ловя снежинки ртом", "neige", nil, "voix moment", w = 3, mute = true },
    { "приплясывая на морозе", "neige", "moimort moitauren monte", "corps moment", w = 3 },
    { "чихая от песка", "sable", "moimort", "voix moment", w = 3 },
    { "отмахиваясь от песка обеими руками", "sable", "monte", "main moment", w = 3 },
    { "хлопнув полой плаща", "cape", nil, "main" },
    { "сдвинув шлем набекрень", "casque", nil, "main" },
    { "еще не остыв после драки", "aprescombat", "moimort", "mine moment" },
    { "с задором [того|той], кого уже не ждали", "revenant", nil, "mine moment", w = 2 },
})
add("jovial", MEET, "speech", {
    { "Лягушкам сегодня праздник!", "pluie", nil, nil, w = 3 },
    { "Промок[|ла], зато какое настроение!", "pluie", nil, nil, w = 3 },
    { "Небо устроило нам баню!", "pluie", nil, nil, w = 3 },
    { "Кто там наверху трясет перину?", "neige", nil, nil, w = 3 },
    { "Слепим снеговика?", "neige", "pnj", nil, w = 3 },
    { "У меня в карманах песка на целый замок!", "sable", nil, nil, w = 3 },
    { "Кто заказывал песочное печенье? Уже на зубах!", "sable", nil, nil, w = 3 },
    { "Какое было зрелище, вы бы видели!", "aprescombat", nil, nil, w = 2 },
    { "Угадайте, кто вернулся с того света?", "revenant", "moimort", nil, w = 2 },
    { "Смерть сочла меня болтлив[ым|ой] и выставила вон!", "revenant", nil, nil, w = 2 },
})
add("jovial", "toast", "speech", {
    { "Дождь снаружи, пиво внутри!", "pluie", nil, nil, w = 3 },
    { "Вот что отогреет самые замерзшие мысли!", "neige", "moimort", nil, w = 3 },
    { "Пьем быстро, пока в кружках не захрустело!", "sable", nil, nil, w = 3 },
    { "За мое возвращение в ваши ряды!", "revenant", nil, "za", w = 2 },
})
add("jovial", "battle", "speech", {
    { "Кто первый поскользнется, тот и угощает!", "pluie", nil, nil, w = 3 },
    { "Я бы лучше в снежки сразил[ся|ась]!", "neige", nil, nil, w = 3 },
    { "Рты закрыть, глаза открыть!", "sable", nil, nil, w = 3 },
    { "На щите одна вмятина, ей скучно без подружки!", "bouclier" },
    { "Моя булава обожает новые знакомства!", "masse" },
    { "Топорик, не подведи, ты у меня один!", "hache" },
    { "Меч? Помню, за какой конец держать!", "epee" },
    { "Второй заход! А передышка где?", "aprescombat", nil, nil, w = 2 },
    { "На этот раз постараюсь не помереть!", "revenant", nil, nil, w = 2 },
})
add("jovial", "victory", "speech", {
    { "А уборку поручим дождю!", "pluie", nil, nil, w = 3 },
    { "А теперь кто со мной лепить снеговика?", "neige", nil, nil, w = 3 },
    { "Победа! Правда, с песочком на зубах!", "sable", nil, nil, w = 3 },
    { "Смотрите, в этот раз я на ногах!", "revenant", nil, nil, w = 2 },
})
add("jovial", "thanks", "speech", {
    { "Спасибо! Под дождем это считается вдвойне!", "pluie", nil, nil, w = 3 },
    { "Спасибо! Аж потеплело!", "neige", "moimort", nil, w = 3 },
    { "Спасибо! Не зря я воскрес[|ла]!", "revenant", "moimort", nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "Оставайтесь сух{им|ой}, если сумеете!", "pluie", "pnj", nil, w = 3 },
    { "Берегите нос, отморозите!", "neige", "mort pnj", nil, w = 3 },
    { "Вытряхните сапоги, как придете!", "sable", "moitauren tauren pnj", nil, w = 3 },
    { "Пойду хвастаться, пока свежо в памяти!", "aprescombat", nil, nil, w = 2 },
    { "Теперь уж я смотрю, куда ступаю!", "revenant", nil, nil, w = 2 },
})

---------------------------------------------------------------- More of the moment
add("rustre", MEET, "speech", {
    { "Льет, как из дырявой бочки.", "pluie", nil, nil, w = 3 },
    { "Нос сейчас отвалится.", "neige", "moimort", nil, w = 3 },
    { "Опять я по колено в этой белой каше.", "neige", "moitauren moipetit", nil, w = 3 },
    { "В сапогах уже своя пустыня.", "sable bottes", "moitauren", nil, w = 3 },
    { "Руки еще гудят после драки.", "aprescombat", nil, nil, w = 2 },
})
add("rustre", "toast", "speech", {
    { "За сухие портянки!", "pluie", "moitauren", "za", w = 3 },
})
add("rustre", "farewell", "speech", {
    { "Шагай, пока совсем не развезло.", "pluie", "pnj", nil, w = 3 },
})
add("rustre", "friend", "acts", {
    { "сгребает {cible:3} прямо мокрыми ручищами", "pluie", "monte trophaut pnj", "main contact moment", w = 3 },
    { "стряхивает снег с плеча {cible:1}", "neige", "monte trophaut pnj", "main contact moment", w = 3 },
})
add("rustre", "victory", "acts", {
    { "втыкает меч в землю и кивает {cible:2}", "epee", "monte", "main tete" },
    { "стягивает шлем и ухмыляется {cible:2}", "casque", nil, "main mine" },
})
add("noble", MEET, "speech", {
    { "Дождь застал нас врасплох. Переждем вместе?", "pluie", "pnj", nil, w = 3 },
    { "Снег на ваших плечах вам даже к лицу.", "neige", nil, nil, w = 3 },
    { "Бой позади. Теперь можно и поздороваться.", "aprescombat", nil, nil, w = 2 },
})
add("noble", "friend", "acts", {
    { "накидывает край плаща на плечи {cible:1}", "cape pluie", "monte trophaut pnj", "main contact moment", w = 3 },
    { "стряхивает снежинки с рукава {cible:1}", "neige", "monte pnj", "main contact moment", w = 3 },
})
add("noble", "victory", "acts", {
    { "салютует {cible:2} мечом", "epee", nil, "main" },
    { "снимает шлем и склоняет голову перед {cible:4}", "casque", nil, "main tete" },
})
add("noble", "toast", "speech", {
    { "За то, чтобы под ливнем нашелся кров.", "pluie", nil, "za", w = 3 },
})
add("noble", "farewell", "speech", {
    { "Укройтесь потеплее, снег не шутит.", "neige", "pnj", nil, w = 3 },
})
add("mysterious", MEET, "speech", {
    { "В дождь говорят откровеннее. Не замечали?", "pluie", nil, nil, w = 3 },
    { "Белое прячет многое. Но не все.", "neige", nil, nil, w = 3 },
    { "Вы пришли вместе с бурей. Совпадение?", "sable", "pnj", nil, w = 3 },
})
add("mysterious", "friend", "acts", {
    { "делится с {cible:4} краем плаща", "cape pluie", "monte pnj trophaut", "main contact moment", w = 3 },
    { "касается посохом плеча {cible:1}", "baton", "monte pnj trophaut", "main contact", weak = true },
})
add("mysterious", "farewell", "speech", {
    { "Уходите, пока дождь глушит шаги.", "pluie", "pnj", nil, w = 3 },
    { "Снег заметет следы. Ступайте спокойно.", "neige", "pnj", nil, w = 3 },
})
add("mysterious", "victory", "acts", {
    { "убирает кинжал и кивает {cible:2}", "dague", nil, "main tete" },
})
add("jovial", MEET, "speech", {
    { "Я теперь не гость, а ходячая лужа!", "pluie", nil, nil, w = 3 },
    { "Нос красный, зато праздничный!", "neige", "moimort", nil, w = 3 },
    { "Только что драл[ся|ась], теперь хочу обниматься!", "aprescombat", nil, nil, w = 2 },
    { "На том свете не наливают, вот я и вернул[ся|ась]!", "revenant", "moimort", nil, w = 2 },
})
add("jovial", "friend", "acts", {
    { "мокрым ураганом бросается к {cible:2}", "pluie", "monte pnj", "corps moment", w = 3 },
    { "швыряет горсть снега над головой {cible:1}", "neige", "monte pnj trophaut", "main moment", w = 3 },
})
add("jovial", "victory", "acts", {
    { "подбрасывает шлем и ловит его на глазах у {cible:1}", "casque", "monte", "main joie", weak = true },
    { "победно вскидывает меч и подмигивает {cible:2}", "epee", nil, "main yeux joie" },
})
add("jovial", "toast", "speech", {
    { "За снежную бабу и ее здоровье!", "neige", nil, "za", w = 3 },
})
add("jovial", "farewell", "speech", {
    { "Бегите, пока дождь не передумал вас щадить!", "pluie", "pnj", nil, w = 3 },
    { "Не превратитесь по дороге в сугроб!", "neige", "pnj", nil, w = 3 },
})

add("rustre", ALL, "manners", {
    { "все еще проверяя, целы ли руки-ноги", "revenant", nil, "main moment", w = 2 },
    { "жадно глотая воздух", "revenant", "moimort", "voix moment", w = 2 },
    { "отжимая рукав", "pluie", nil, "main moment", w = 3 },
    { "смаргивая песок", "sable", nil, "yeux moment", w = 3 },
})
add("noble", ALL, "manners", {
    { "словно заново дивясь белому свету", "revenant", nil, "yeux moment", w = 2 },
    { "дорожа каждым мгновением", "revenant", nil, "mine moment", w = 2 },
    { "не обращая внимания на снег", "neige", nil, "mine moment", w = 3 },
    { "отирая песок со щеки", "sable", nil, "main moment", w = 3 },
})
add("mysterious", ALL, "manners", {
    { "будто прислушиваясь к голосам с той стороны", "revenant", nil, "tete moment", w = 2 },
})
add("jovial", ALL, "manners", {
    { "на радостях щипая себя за руку", "revenant", nil, "main moment", w = 2 },
    { "еще в запале после драки", "aprescombat", nil, "mine moment", w = 2 },
})
add("jovial", ALL, "manners", {
    { "сияя, как после долгой разлуки с белым светом", "revenant", nil, "mine moment", w = 2 },
})
add("rustre", ALL, "manners", {
    { "утирая нос после драки", "aprescombat", nil, "main moment", w = 2 },
})

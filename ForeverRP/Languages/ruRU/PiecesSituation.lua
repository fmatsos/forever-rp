local _, FRP = ...

-- Pieces that suit the moment, Russian (ruRU), written in the language: the weather, the gear worn, a fight just over,
-- a return from the dead. Same format as Pieces.lua; "greet" also stands for the introduction and for the NPCs.
-- "moment" in the uses: an act and a manner never both tell the same moment. е is written for ё.

local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local add = FRP.addPieces("ru")

---------------------------------------------------------------- Rough: ты
add("rough", MEET, "acts", {
    { "отряхивается как мокрый пес и кивает {target:2}", "rain", "mounted", "body head moment", w = 3 },
    { "машет {target:2} из-под струй дождя", "rain", nil, "hand moment", w = 3 },
    { "шлепает по лужам навстречу {target:2}", "rain", "mounted", "body moment", w = 3 },
    { "сбивает снег с плеч и кивает {target:2}", "snow", nil, "hand head moment", w = 3 },
    { "топчется в снегу перед {target:4}", "snow", "mounted", "body moment", weak = true, w = 3 },
    { "отплевывается от песка и кивает {target:2}", "sand", nil, "voice head moment", w = 3 },
    { "щурится от песка и машет {target:2}", "sand", nil, "eyes hand moment", w = 3 },
    { "обтирает меч о штанину и поворачивается к {target:2}", "sword afterfight", "mounted", "hand body moment", weak = true, w = 3 },
    { "опускает булаву на землю и кивает {target:2}", "mace", "mounted", "hand head" },
    { "закидывает топор на плечо и глядит на {target:3}", "axe", nil, "hand eyes", weak = true },
    { "опирается на посох и разглядывает {target:3}", "staff", "mounted npc", "hand eyes", weak = true },
    { "бухает кулаком по щиту при виде {target:1}", "shield", nil, "hand eyes" },
    { "стучит пальцем по шлему и кивает {target:2}", "helmet", nil, "hand head" },
    { "откидывает капюшон и кивает {target:2}", "hood", nil, "hand head" },
    { "сует большие пальцы за ремень и кивает {target:2}", "belt", nil, "hand head" },
    { "хлопает перчаткой о перчатку и машет {target:2}", "gloves", nil, "hand" },
})
add("rough", LEAVE, "acts", {
    { "выжимает бороду на глазах у {target:1}", "rain beard", nil, "hand moment", weak = true, w = 3 },
    { "выливает воду из сапога под взглядом {target:1}", "rain boots", "mounted selftauren", "hand moment", weak = true, w = 3 },
    { "шумно переводит дух и поворачивается к {target:2}", "afterfight", "selfundead mounted", "body voice moment", weak = true, w = 2 },
    { "вытирает лоб и кивает {target:2}", "afterfight", "selfundead helmet", "hand head moment", w = 2 },
    { "ощупывает себе ребра и кивает {target:2}", "returned", nil, "hand head moment", w = 2 },
})
add("rough", "battle", "acts", {
    { "взвешивает булаву на ладони и кивает {target:2}", "mace", nil, "hand head" },
    { "плюет на лезвие топора и подмигивает {target:2}", "axe", nil, "hand voice eyes" },
    { "выдергивает меч и встает рядом с {target:4}", "sword", "mounted", "hand body" },
    { "гремит щитом и подзывает {target:3}", "shield", nil, "hand" },
    { "перебрасывает кинжал из руки в руку и подмигивает {target:2}", "dagger", nil, "hand eyes" },
})
add("rough", ALL, "manners", {
    { "роняя капли во все стороны", "rain", nil, "body moment", w = 3 },
    { "начихав на дождь", "rain", nil, "face moment", w = 3 },
    { "надвинув капюшон по самый нос", "rain hood", nil, "head moment", w = 3 },
    { "дыша в озябшие кулаки", "snow", "selfundead", "hand voice moment", w = 3 },
    { "вытряхивая снег из бороды", "snow beard", nil, "hand moment", w = 3 },
    { "топая, чтобы согреться", "snow", "selfundead mounted", "body moment", w = 3 },
    { "протирая глаза кулаком", "sand", nil, "hand eyes moment", w = 3 },
    { "выплевывая песок", "sand", nil, "voice moment", w = 3 },
    { "смахивая пот с бровей", "afterfight", "selfundead rain helmet", "hand hot moment", w = 2 },
    { "еще не отдышавшись", "afterfight", "selfundead", "voice moment", w = 2 },
    { "щупая себя за бока", "returned", nil, "hand moment", w = 2 },
    { "поправляя съехавший шлем", "helmet", nil, "hand head" },
})
add("rough", MEET, "speech", {
    { "Ну и погодка, а?", "rain", nil, nil, w = 3 },
    { "Промок[|ла] до исподнего.", "rain", "selfundead", nil, w = 3 },
    { "Одним лягушкам раздолье.", "rain", nil, nil, w = 3 },
    { "Борода весит как мокрый тулуп.", "rain beard", nil, nil, w = 3 },
    { "Все железо заржавеет, помяни мое слово.", "rain metal", nil, nil, w = 3 },
    { "Пальцев на ногах не чую.", "snow", "selfundead selftauren", nil, w = 3 },
    { "В такую пору сидят у печки.", "snow", nil, nil, w = 3 },
    { "Прямо как дома.", "snow selfdwarf", nil, nil, w = 3 },
    { "Снегу за шиворот набилось, чтоб его.", "snow", "selfundead", nil, w = 3 },
    { "Песок уже на зубах скрипит.", "sand", nil, nil, w = 3 },
    { "Эта дрянь лезет во все щели.", "sand", nil, nil, w = 3 },
    { "Рот лишний раз не разевай, наешься песку.", "sand", nil, nil, w = 3 },
    { "Не принюхивайся, я только из драки.", "afterfight", nil, nil, w = 2 },
    { "Тут только что было весело.", "afterfight", nil, nil, w = 2 },
    { "Безносая меня не взяла.", "returned", "selfundead", nil, w = 2 },
    { "Я с того света. Не спрашивай.", "returned", "selfundead", nil, w = 2 },
    { "Был[|а] на той стороне. Темно и наливать некому.", "returned", "selfundead", nil, w = 2 },
    { "Ну, помер[|ла] разок. С кем не бывает.", "returned selfundead", nil, nil, w = 3 },
})
add("rough", "toast", "speech", {
    { "Вот такую сырость я уважаю.", "rain", nil, nil, w = 3 },
    { "Разбавлять не надо, с неба уже долили.", "rain", nil, nil, w = 3 },
    { "Ну, чтоб кишки оттаяли.", "snow", "selfundead", nil, w = 3 },
    { "Прикрой кружку, не то будет каша с песком.", "sand", nil, "cup", w = 3 },
    { "После мордобоя идет как по маслу.", "afterfight", nil, nil, w = 2 },
    { "За мою шкуру. Ей досталось.", "returned", "selfundead", "behind", w = 2 },
    { "Наливай полнее, на том свете не подают.", "returned", nil, nil, w = 2 },
})
add("rough", "battle", "speech", {
    { "Под ногами скользко, не навернись.", "rain", nil, nil, w = 3 },
    { "Помашем железом — согреемся.", "snow", "selfundead", nil, w = 3 },
    { "Ни черта не видать, бей на звук.", "sand", nil, nil, w = 3 },
    { "Булава застоялась.", "mace" },
    { "Топор просит работы.", "axe" },
    { "Меч наточен. Я тоже.", "sword" },
    { "Держись за моим щитом.", "shield", "warrior" },
    { "Ткну кинжалом, где не ждут.", "dagger" },
    { "Ну, еще разок.", "afterfight", nil, nil, w = 2 },
    { "На этот раз помирать не стану.", "returned", nil, nil, w = 2 },
})
add("rough", "victory", "speech", {
    { "Дождь за нами приберет.", "rain", nil, nil, w = 3 },
    { "Ну вот, хоть кровь по жилам пошла.", "snow", "selfundead", nil, w = 3 },
    { "Песку наглотал[ся|ась] больше, чем тумаков.", "sand", nil, nil, w = 3 },
    { "Добрая булава, не подвела.", "mace" },
    { "Топор поработал на славу.", "axe" },
    { "Щит и не такое видал.", "shield" },
    { "Меч можно и в ножны.", "sword" },
})
add("rough", "thanks", "speech", {
    { "Спасибо. Да еще в такую погоду.", "rain", nil, nil, w = 3 },
    { "Спасибо. На морозе такое вдвойне ценно.", "snow", "selfundead", nil, w = 3 },
    { "Спасибо. После того света любой доброте рад[|а].", "returned", "selfundead npc", nil, w = 2 },
})
add("rough", "farewell", "speech", {
    { "Дуй под крышу, льет же.", "rain", "npc", nil, w = 3 },
    { "Прячься, пока не заржавел{|а}.", "rain armored", "npc", nil, w = 3 },
    { "Укутайся, а то превратишься в сугроб.", "snow", "npc", nil, w = 3 },
    { "Глаза береги, песок злой.", "sand", nil, nil, w = 3 },
    { "Намахал[ся|ась] я на сегодня.", "afterfight", nil, nil, w = 2 },
    { "Смотри не помри, обратно топать долго.", "returned", "npc undead", nil, w = 2 },
})

---------------------------------------------------------------- Noble: вы
add("noble", MEET, "acts", {
    { "стряхивает капли с плаща и кланяется {target:2}", "rain cloak", "mounted", "hand body moment", w = 3 },
    { "кланяется {target:2} прямо под дождем", "rain", "mounted", "body moment", w = 3 },
    { "смахивает снег с плаща и приветствует {target:3}", "snow cloak", nil, "hand moment", w = 3 },
    { "склоняется перед {target:4} посреди снегопада", "snow", "mounted", "body moment", w = 3 },
    { "отнимает ладонь от глаз и приветствует {target:3}", "sand", nil, "hand eyes moment", w = 3 },
    { "вкладывает меч в ножны и кланяется {target:2}", "sword afterfight", "mounted", "hand body moment", w = 3 },
    { "опускает булаву и приветствует {target:3}", "mace afterfight", nil, "hand moment", w = 3 },
    { "снимает шлем перед {target:4}", "helmet", nil, "hand", w = 2 },
    { "прижимает щит к груди и кланяется {target:2}", "shield", "mounted", "hand body" },
    { "откидывает капюшон и склоняет голову перед {target:4}", "hood", nil, "hand head" },
    { "снимает перчатку и приветствует {target:3}", "gloves", nil, "hand" },
    { "оправляет плащ и кланяется {target:2}", "cloak", "mounted", "hand body" },
    { "касается посохом земли в знак уважения к {target:2}", "staff", "mounted", "hand" },
})
add("noble", MEET, "acts", {
    { "укрывает {target:3} от дождя краем плаща", "rain cloak", "mounted npc selfshort present", "hand contact moment", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "заслоняет {target:3} щитом", "shield", "mounted outofreach", "hand body", w = 2 },
    { "обнажает меч и салютует {target:2}", "sword", nil, "hand" },
    { "поднимает булаву и кивает {target:2}", "mace", nil, "hand head" },
    { "берет топор наизготовку и встает подле {target:1}", "axe", "mounted", "hand body" },
})
add("noble", ALL, "manners", {
    { "укрывшись плащом от дождя", "rain cloak", nil, "hand moment", w = 3 },
    { "нимало не сетуя на ливень", "rain", nil, "face moment", w = 3 },
    { "не замечая стекающих по лицу капель", "rain", "headgear", "face moment", w = 3 },
    { "запахнув плащ потуже", "snow cloak", nil, "hand moment", w = 3 },
    { "смахивая снежинки с ресниц", "snow", nil, "eyes hand moment", w = 3 },
    { "заслоняя глаза от песка", "sand", nil, "hand eyes moment", w = 3 },
    { "поправив шлем", "helmet", nil, "hand" },
    { "с тихой благодарностью в глазах", "returned", nil, "eyes face moment", w = 2 },
    { "с какой-то новой ясностью во взгляде", "returned", nil, "eyes face moment", w = 2 },
})
add("noble", LEAVE, "manners", {
    { "переводя дух после схватки", "afterfight", "selfundead", "voice moment", w = 2 },
    { "вновь обретая спокойствие", "afterfight", nil, "face moment", w = 2 },
    { "опустив щит", "shield afterfight", "mounted", "hand moment", w = 2 },
})
add("noble", MEET, "speech", {
    { "Печальная погода для встречи.", "rain", nil, nil, w = 3 },
    { "Вам бы укрыться от этой воды.", "rain", nil, nil, w = 3 },
    { "Даже ливень не омрачит мне встречу с вами.", "rain", nil, nil, w = 3 },
    { "Под снегом все дышит покоем.", "snow", nil, nil, w = 3 },
    { "В такую стужу хорошо делить очаг.", "snow", "selfundead", nil, w = 3 },
    { "Как бел этот день. Рад[|а] вас видеть.", "snow day", nil, nil, w = 3 },
    { "Этот песок не щадит никого.", "sand", nil, nil, w = 3 },
    { "Прикройте лицо, прошу вас.", "sand", nil, nil, w = 3 },
    { "Простите мой вид, я прямо из боя.", "afterfight", nil, nil, w = 2 },
    { "Смерть вернула меня [живым|живой]. Я это ценю.", "returned", "selfundead", nil, w = 2 },
    { "Долгим был мой путь назад. Отрадно видеть ваше лицо.", "returned", nil, nil, w = 2 },
    { "У Света на меня еще есть планы.", "returned selfpaladin", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "Пусть эта чаша заставит нас забыть о дожде.", "rain", nil, "cup", w = 3 },
    { "Пусть эта чаша заменит нам очаг.", "snow", "selfundead", "cup", w = 3 },
    { "Выпьем, пока песок не добрался до дна.", "sand", nil, nil, w = 3 },
    { "За тех, кто сегодня сражался.", "afterfight", nil, "behind", w = 2 },
    { "За жизнь, что мне возвращена.", "returned", "selfundead", "behind", w = 2 },
    { "За то, что я снова могу поднять с вами чашу.", "returned", nil, "behind cup", w = 2 },
})
add("noble", "battle", "speech", {
    { "Дождь нас не остановит.", "rain", nil, nil, w = 3 },
    { "Пусть мороз сохранит нам ясность ума.", "snow", "selfundead", nil, w = 3 },
    { "Держимся вместе, в этой мгле легко потеряться.", "sand", nil, nil, w = 3 },
    { "Мой щит прикроет вас.", "shield", nil, nil, w = 2 },
    { "Мой меч к вашим услугам.", "sword" },
    { "Да не промахнется моя булава.", "mace" },
    { "Мой топор будет рядом с вами.", "axe" },
    { "Еще один бой. Я готов[|а].", "afterfight", nil, nil, w = 2 },
    { "Я видел[|а] смерть вблизи. Более она меня не страшит.", "returned", "selfundead", nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "Пусть дождь омоет это место.", "rain", nil, nil, w = 3 },
    { "Скоро снег укроет все это.", "snow", nil, nil, w = 3 },
    { "Песок вскоре скроет наши следы.", "sand", nil, nil, w = 3 },
    { "Щит выдержал, и мы тоже.", "shield" },
    { "Клинок может отдохнуть.", "sword" },
    { "Судьба дала мне еще один день, и не напрасно.", "returned", nil, nil, w = 2 },
})
add("noble", "thanks", "speech", {
    { "Благодарю. И это в такой ливень.", "rain", nil, nil, w = 3 },
    { "Благодарю вас. Ваша доброта греет и в мороз.", "snow", "selfundead", nil, w = 3 },
    { "Благодарю. Вернувшись издалека, на многое смотришь иначе.", "returned", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "Да стихнет поскорее этот дождь.", "rain", nil, nil, w = 3 },
    { "Пусть снег будет к вам милостив.", "snow", nil, nil, w = 3 },
    { "Берегите глаза, этот песок беспощаден.", "sand", nil, nil, w = 3 },
    { "Отдохните. Боев на сегодня довольно.", "afterfight", "npc", nil, w = 2 },
    { "Дорожите каждым днем. Я знаю ему цену.", "returned", "undead", nil, w = 2 },
})

---------------------------------------------------------------- Mysterious: вы
add("mysterious", MEET, "acts", {
    { "выступает из пелены дождя перед {target:4}", "rain", nil, "body moment", weak = true, w = 3 },
    { "наблюдает за {target:4} сквозь струи дождя", "rain", nil, "eyes moment", weak = true, w = 3 },
    { "замирает под снегом в нескольких шагах от {target:1}", "snow", nil, "body moment", weak = true, w = 3 },
    { "дает снежинке растаять на ладони и глядит на {target:3}", "snow", "selfundead gloves", "hand eyes moment", weak = true, w = 3 },
    { "выходит из песчаной мглы перед {target:4}", "sand", "mounted", "body moment", weak = true, w = 3 },
    { "медленно отирает клинок на глазах у {target:1}", "sword afterfight", nil, "hand moment", weak = true, w = 3 },
    { "вертит кинжал в пальцах и следит за {target:4}", "dagger", nil, "hand eyes", weak = true, w = 2 },
    { "склоняет посох в сторону {target:1}", "staff", nil, "hand", w = 2 },
    { "кивает {target:2} из глубины капюшона", "hood", nil, "head" },
    { "медленно стягивает перчатку и смотрит на {target:3}", "gloves", nil, "hand eyes", weak = true },
    { "запахивает плащ и кивает {target:2}", "cloak", nil, "hand head" },
    { "медленно снимает шлем и смотрит на {target:3}", "helmet", "npc", "hand eyes", weak = true },
})
add("mysterious", "battle", "acts", {
    { "плавно обнажает меч и встает рядом с {target:4}", "sword", "mounted", "hand body" },
    { "проверяет остроту кинжала и кивает {target:2}", "dagger", nil, "hand head", w = 2 },
    { "чертит концом посоха круг перед {target:4}", "staff", "mounted", "hand", w = 2 },
    { "поглаживает лезвие топора и кивает {target:2}", "axe", nil, "hand head" },
})
add("mysterious", ALL, "manners", {
    { "словно дождя не существует", "rain", nil, "face moment", w = 3 },
    { "не пытаясь укрыться от дождя", "rain", nil, "body moment", w = 3 },
    { "надвинув капюшон на самые глаза", "rain hood", nil, "head moment", w = 3 },
    { "ни разу не поежившись", "snow", nil, "body moment", w = 3 },
    { "позволяя снегу белить плечи", "snow", nil, "body moment", w = 3 },
    { "не боясь песка", "sand", nil, "face moment", w = 3 },
    { "прикрыв лицо краем плаща", "sand cloak", nil, "hand face moment", w = 3 },
    { "играя кинжалом", "dagger", nil, "hand" },
    { "проведя пальцем по клинку", "sword", nil, "hand" },
    { "все еще глядя куда-то вдаль", "returned", nil, "eyes moment", w = 2 },
    { "с нездешним выражением лица", "returned", nil, "face moment", w = 2 },
})
add("mysterious", "farewell", "manners", {
    { "не оглядываясь на место схватки", "afterfight", nil, "eyes moment", w = 2 },
})
add("mysterious", MEET, "speech", {
    { "Дождь смывает следы. Весьма кстати.", "rain", nil, nil, w = 3 },
    { "Прислушайтесь к каплям. Они многое знают.", "rain", nil, nil, w = 3 },
    { "Снег хранит отпечатки. Будьте осторожны.", "snow", nil, nil, w = 3 },
    { "Как все смолкает под снегом.", "snow", nil, nil, w = 3 },
    { "Этот песок кого-то ищет.", "sand", nil, nil, w = 3 },
    { "Песок засыпает и дороги, и тайны.", "sand", nil, nil, w = 3 },
    { "Здесь ничего не произошло. Запомните это.", "afterfight", nil, nil, w = 2 },
    { "Вы слышали шум? Вам показалось.", "afterfight", nil, nil, w = 2 },
    { "По ту сторону о вас спрашивали.", "returned", nil, nil, w = 2 },
    { "Я вернул[ся|ась] оттуда, где не разговаривают.", "returned", nil, nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "За дождь, что путает следы.", "rain", nil, "behind", w = 3 },
    { "За то, что лежит под снегом.", "snow", nil, "behind", w = 3 },
    { "За то, что занесли пески.", "sand", nil, "behind", w = 3 },
    { "За мертвых. Они передают поклон.", "returned", nil, "behind", w = 2 },
})
add("mysterious", "battle", "speech", {
    { "В таком дожде нас не услышат.", "rain", nil, nil, w = 3 },
    { "На снегу красное видно издалека.", "snow", nil, nil, w = 3 },
    { "Песок слепит их. Не нас.", "sand", nil, nil, w = 3 },
    { "Мой кинжал уже знает дорогу.", "dagger", nil, nil, w = 2 },
    { "Мой клинок не любит ждать.", "sword" },
    { "Топору надоело молчать.", "axe" },
    { "Еще не стихло, а уже все сначала.", "afterfight", nil, nil, w = 2 },
    { "Я только что оттуда. Могу показать им дорогу.", "returned", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "Дождь унесет их имена.", "rain", nil, nil, w = 3 },
    { "Снег сохранит эту тайну.", "snow", nil, nil, w = 3 },
    { "Песок никому не расскажет.", "sand", nil, nil, w = 3 },
    { "Клинок доволен. Пока.", "sword" },
    { "На этот раз там остались они.", "returned", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Благодарю. Даже дождь не смоет этот долг.", "rain", nil, nil, w = 3 },
    { "Благодарю. Мертвые не бывают столь любезны.", "returned", "selfundead", nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "Дождь скроет мой уход.", "rain", nil, nil, w = 3 },
    { "Не ходите по моим следам на снегу.", "snow", "npc", nil, w = 3 },
    { "К утру пески все забудут.", "sand", nil, nil, w = 3 },
    { "Забудьте, откуда доносился лязг.", "afterfight", nil, nil, w = 2 },
    { "Если я снова исчезну, просто подождите.", "returned", "npc", nil, w = 2 },
})

---------------------------------------------------------------- Jovial: вы
add("jovial", MEET, "acts", {
    { "ловит языком капли и машет {target:2}", "rain", nil, "hand voice moment", w = 2 },
    { "прыгает обеими ногами в лужу перед {target:4}", "rain", "mounted selftauren", "body moment", weak = true, w = 2 },
    { "кидает снежок к ногам {target:1}", "snow", "mounted npc", "hand moment", weak = true, w = 3 },
    { "рисует на снегу рожицу для {target:1}", "snow", "mounted", "hand moment", weak = true, w = 3 },
    { "высыпает песок из сапога на глазах у {target:1}", "sand boots", "mounted selftauren", "hand moment", weak = true, w = 3 },
    { "вскидывает руки перед {target:4} как после славного представления", "afterfight", nil, "hand moment", weak = true },
    { "приподнимает шлем вместо шляпы перед {target:4}", "helmet", nil, "hand", w = 2 },
    { "отбивает дробь на щите при виде {target:1}", "shield", nil, "hand eyes" },
    { "жонглирует кинжалом перед {target:4}", "dagger", "mounted", "hand", weak = true },
    { "взмахивает плащом и кланяется {target:2}", "cloak", "mounted", "hand body" },
    { "крутит посох колесом перед {target:4}", "staff", nil, "hand", weak = true },
    { "выглядывает из-под капюшона и подмигивает {target:2}", "hood", nil, "eyes head" },
    { "щелкает пряжкой ремня и подмигивает {target:2}", "belt", nil, "hand eyes" },
    { "машет {target:2} снятой перчаткой", "gloves", nil, "hand" },
})
add("jovial", "battle", "acts", {
    { "барабанит по щиту и подзывает {target:3}", "shield", nil, "hand" },
    { "выписывает мечом восьмерки перед {target:4}", "sword", "mounted", "hand", weak = true },
    { "представляет {target:2} свою булаву как старую подругу", "mace", nil, "hand" },
    { "чмокает топорище и ухмыляется {target:2}", "axe", nil, "hand face voice" },
})
add("jovial", ALL, "manners", {
    { "хохоча под дождем", "rain", nil, "voice face moment", w = 3 },
    { "прыгая через лужи", "rain", "mounted selftauren", "body contact moment", w = 3 },
    { "ловя снежинки ртом", "snow", nil, "voice moment", w = 3, mute = true },
    { "приплясывая на морозе", "snow", "selfundead selftauren mounted", "body moment", w = 3 },
    { "чихая от песка", "sand", "selfundead", "voice moment", w = 3 },
    { "отмахиваясь от песка обеими руками", "sand", "mounted", "hand moment", w = 3 },
    { "хлопнув полой плаща", "cloak", nil, "hand" },
    { "сдвинув шлем набекрень", "helmet", nil, "hand" },
    { "еще не остыв после драки", "afterfight", "selfundead", "face moment" },
    { "с задором [того|той], кого уже не ждали", "returned", nil, "face moment", w = 2 },
})
add("jovial", MEET, "speech", {
    { "Лягушкам сегодня праздник!", "rain", nil, nil, w = 3 },
    { "Промок[|ла], зато какое настроение!", "rain", nil, nil, w = 3 },
    { "Небо устроило нам баню!", "rain", nil, nil, w = 3 },
    { "Кто там наверху трясет перину?", "snow", nil, nil, w = 3 },
    { "Слепим снеговика?", "snow", "npc", nil, w = 3 },
    { "У меня в карманах песка на целый замок!", "sand", nil, nil, w = 3 },
    { "Кто заказывал песочное печенье? Уже на зубах!", "sand", nil, nil, w = 3 },
    { "Какое было зрелище, вы бы видели!", "afterfight", nil, nil, w = 2 },
    { "Угадайте, кто вернулся с того света?", "returned", "selfundead", nil, w = 2 },
    { "Смерть сочла меня болтлив[ым|ой] и выставила вон!", "returned", nil, nil, w = 2 },
})
add("jovial", "toast", "speech", {
    { "Дождь снаружи, пиво внутри!", "rain", nil, nil, w = 3 },
    { "Вот что отогреет самые замерзшие мысли!", "snow", "selfundead", nil, w = 3 },
    { "Пьем быстро, пока в кружках не захрустело!", "sand", nil, nil, w = 3 },
    { "За мое возвращение в ваши ряды!", "returned", nil, "behind", w = 2 },
})
add("jovial", "battle", "speech", {
    { "Кто первый поскользнется, тот и угощает!", "rain", nil, nil, w = 3 },
    { "Я бы лучше в снежки сразил[ся|ась]!", "snow", nil, nil, w = 3 },
    { "Рты закрыть, глаза открыть!", "sand", nil, nil, w = 3 },
    { "На щите одна вмятина, ей скучно без подружки!", "shield" },
    { "Моя булава обожает новые знакомства!", "mace" },
    { "Топорик, не подведи, ты у меня один!", "axe" },
    { "Меч? Помню, за какой конец держать!", "sword" },
    { "Второй заход! А передышка где?", "afterfight", nil, nil, w = 2 },
    { "На этот раз постараюсь не помереть!", "returned", nil, nil, w = 2 },
})
add("jovial", "victory", "speech", {
    { "А уборку поручим дождю!", "rain", nil, nil, w = 3 },
    { "А теперь кто со мной лепить снеговика?", "snow", nil, nil, w = 3 },
    { "Победа! Правда, с песочком на зубах!", "sand", nil, nil, w = 3 },
    { "Смотрите, в этот раз я на ногах!", "returned", nil, nil, w = 2 },
})
add("jovial", "thanks", "speech", {
    { "Спасибо! Под дождем это считается вдвойне!", "rain", nil, nil, w = 3 },
    { "Спасибо! Аж потеплело!", "snow", "selfundead", nil, w = 3 },
    { "Спасибо! Не зря я воскрес[|ла]!", "returned", "selfundead", nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "Оставайтесь сух{им|ой}, если сумеете!", "rain", "npc", nil, w = 3 },
    { "Берегите нос, отморозите!", "snow", "undead npc", nil, w = 3 },
    { "Вытряхните сапоги, как придете!", "sand", "selftauren tauren npc", nil, w = 3 },
    { "Пойду хвастаться, пока свежо в памяти!", "afterfight", nil, nil, w = 2 },
    { "Теперь уж я смотрю, куда ступаю!", "returned", nil, nil, w = 2 },
})

---------------------------------------------------------------- More of the moment
add("rough", MEET, "speech", {
    { "Льет, как из дырявой бочки.", "rain", nil, nil, w = 3 },
    { "Нос сейчас отвалится.", "snow", "selfundead", nil, w = 3 },
    { "Опять я по колено в этой белой каше.", "snow", "selftauren selfshort", nil, w = 3 },
    { "В сапогах уже своя пустыня.", "sand boots", "selftauren", nil, w = 3 },
    { "Руки еще гудят после драки.", "afterfight", nil, nil, w = 2 },
})
add("rough", "toast", "speech", {
    { "За сухие портянки!", "rain", "selftauren", "behind", w = 3 },
})
add("rough", "farewell", "speech", {
    { "Шагай, пока совсем не развезло.", "rain", "npc", nil, w = 3 },
})
add("rough", "friend", "acts", {
    { "сгребает {target:3} прямо мокрыми ручищами", "rain", "mounted outofreach npc", "hand contact moment", w = 3 },
    { "стряхивает снег с плеча {target:1}", "snow", "mounted outofreach npc", "hand contact moment", w = 3 },
})
add("rough", "victory", "acts", {
    { "втыкает меч в землю и кивает {target:2}", "sword", "mounted", "hand head" },
    { "стягивает шлем и ухмыляется {target:2}", "helmet", nil, "hand face" },
})
add("noble", MEET, "speech", {
    { "Дождь застал нас врасплох. Переждем вместе?", "rain", "npc", nil, w = 3 },
    { "Снег на ваших плечах вам даже к лицу.", "snow", nil, nil, w = 3 },
    { "Бой позади. Теперь можно и поздороваться.", "afterfight", nil, nil, w = 2 },
})
add("noble", "friend", "acts", {
    { "накидывает край плаща на плечи {target:1}", "cloak rain", "mounted outofreach npc", "hand contact moment", w = 3 },
    { "стряхивает снежинки с рукава {target:1}", "snow", "mounted npc", "hand contact moment", w = 3 },
})
add("noble", "victory", "acts", {
    { "салютует {target:2} мечом", "sword", nil, "hand" },
    { "снимает шлем и склоняет голову перед {target:4}", "helmet", nil, "hand head" },
})
add("noble", "toast", "speech", {
    { "За то, чтобы под ливнем нашелся кров.", "rain", nil, "behind", w = 3 },
})
add("noble", "farewell", "speech", {
    { "Укройтесь потеплее, снег не шутит.", "snow", "npc", nil, w = 3 },
})
add("mysterious", MEET, "speech", {
    { "В дождь говорят откровеннее. Не замечали?", "rain", nil, nil, w = 3 },
    { "Белое прячет многое. Но не все.", "snow", nil, nil, w = 3 },
    { "Вы пришли вместе с бурей. Совпадение?", "sand", "npc", nil, w = 3 },
})
add("mysterious", "friend", "acts", {
    { "делится с {target:4} краем плаща", "cloak rain", "mounted npc outofreach", "hand contact moment", w = 3 },
    { "касается посохом плеча {target:1}", "staff", "mounted npc outofreach", "hand contact", weak = true },
})
add("mysterious", "farewell", "speech", {
    { "Уходите, пока дождь глушит шаги.", "rain", "npc", nil, w = 3 },
    { "Снег заметет следы. Ступайте спокойно.", "snow", "npc", nil, w = 3 },
})
add("mysterious", "victory", "acts", {
    { "убирает кинжал и кивает {target:2}", "dagger", nil, "hand head" },
})
add("jovial", MEET, "speech", {
    { "Я теперь не гость, а ходячая лужа!", "rain", nil, nil, w = 3 },
    { "Нос красный, зато праздничный!", "snow", "selfundead", nil, w = 3 },
    { "Только что драл[ся|ась], теперь хочу обниматься!", "afterfight", nil, nil, w = 2 },
    { "На том свете не наливают, вот я и вернул[ся|ась]!", "returned", "selfundead", nil, w = 2 },
})
add("jovial", "friend", "acts", {
    { "мокрым ураганом бросается к {target:2}", "rain", "mounted npc", "body moment", w = 3 },
    { "швыряет горсть снега над головой {target:1}", "snow", "mounted npc outofreach", "hand moment", w = 3 },
})
add("jovial", "victory", "acts", {
    { "подбрасывает шлем и ловит его на глазах у {target:1}", "helmet", "mounted", "hand joy", weak = true },
    { "победно вскидывает меч и подмигивает {target:2}", "sword", nil, "hand eyes joy" },
})
add("jovial", "toast", "speech", {
    { "За снежную бабу и ее здоровье!", "snow", nil, "behind", w = 3 },
})
add("jovial", "farewell", "speech", {
    { "Бегите, пока дождь не передумал вас щадить!", "rain", "npc", nil, w = 3 },
    { "Не превратитесь по дороге в сугроб!", "snow", "npc", nil, w = 3 },
})

add("rough", ALL, "manners", {
    { "все еще проверяя, целы ли руки-ноги", "returned", nil, "hand moment", w = 2 },
    { "жадно глотая воздух", "returned", "selfundead", "voice moment", w = 2 },
    { "отжимая рукав", "rain", nil, "hand moment", w = 3 },
    { "смаргивая песок", "sand", nil, "eyes moment", w = 3 },
})
add("noble", ALL, "manners", {
    { "словно заново дивясь белому свету", "returned", nil, "eyes moment", w = 2 },
    { "дорожа каждым мгновением", "returned", nil, "face moment", w = 2 },
    { "не обращая внимания на снег", "snow", nil, "face moment", w = 3 },
    { "отирая песок со щеки", "sand", nil, "hand moment", w = 3 },
})
add("mysterious", ALL, "manners", {
    { "будто прислушиваясь к голосам с той стороны", "returned", nil, "head moment", w = 2 },
})
add("jovial", ALL, "manners", {
    { "на радостях щипая себя за руку", "returned", nil, "hand moment", w = 2 },
    { "еще в запале после драки", "afterfight", nil, "face moment", w = 2 },
})
add("jovial", ALL, "manners", {
    { "сияя, как после долгой разлуки с белым светом", "returned", nil, "face moment", w = 2 },
})
add("rough", ALL, "manners", {
    { "утирая нос после драки", "afterfight", nil, "hand moment", w = 2 },
})

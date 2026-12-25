local _, FRP = ...

-- Russian: the NPCs one goes back to. Only one's own side is told ("здесь я снова"): never what they remember, sold or said.
-- "npc regular": seen on three different days; "npc longgone": not seen for a month. Acts name {target}, no comma.
local add = FRP.addPieces("ru")

-- noble: вы
add("noble", "greet", "acts", {
    { "почтительно кланяется {target:2}", "npc regular", "longgone mounted", "head body", w = 3 },
    { "вновь подходит к {target:2} как к {давнему знакомцу|давней знакомой}", "npc regular", "longgone mounted", "body", w = 3 },
    { "протягивает {target:2} руку", "npc regular", "longgone mounted", "hand contact", w = 3 },
    { "с нескрываемой радостью подходит к {target:2}", "npc longgone", "mounted", "body", w = 3 },
})
add("noble", "greet", "speech", {
    { "Вот я и снова здесь.", "npc regular", "longgone", w = 3 },
    { "Рад[|а] вас видеть в добром здравии.", "npc regular", "longgone", w = 3 },
    { "Дорога опять привела меня к вам.", "npc regular", "longgone", w = 3 },
    { "Рад[|а], что вы еще на месте.", "npc regular", "longgone", w = 3 },
    { "Вот и я у вашей стойки, хозяин.", "npc regular innkeeper", "longgone woman", w = 3 },
    { "Опять к вам с делом, мастер.", "npc regular smith", "longgone", w = 3 },
    { "Прошло немало времени, но вот я снова здесь.", "npc longgone", nil, w = 3 },
    { "Не думалось уже свидеться с вами.", "npc longgone", nil, w = 3 },
    { "Давно не виделись. Рад[|а] вас снова видеть.", "npc longgone", nil, w = 3 },
    { "Какая радость снова застать вас здесь.", "npc longgone", nil, w = 3 },
})

-- rough: ты
add("rough", "greet", "acts", {
    { "по-свойски хлопает {target:3} по плечу", "npc regular", "longgone mounted outofreach", "hand contact", w = 3 },
    { "машет {target:2} в знак привета", "npc regular", "longgone", "hand", w = 3 },
    { "приветственно кивает {target:2}", "npc regular", "longgone", "head", w = 3 },
    { "расплывается в улыбке при виде {target:1}", "npc longgone", nil, "face", w = 3 },
})
add("rough", "greet", "speech", {
    { "Ну, опять я. Не прогонишь?", "npc regular", "longgone", w = 3 },
    { "Снова тут. Не скучаешь без меня?", "npc regular", "longgone", w = 3 },
    { "Куда ж я денусь. Как ты тут?", "npc regular", "longgone", w = 3 },
    { "Здорово! Принимай [гостя|гостью]. Что нового?", "npc regular", "longgone", w = 3 },
    { "Снова я у тебя, хозяин. Наливай.", "npc regular innkeeper", "longgone woman", w = 3 },
    { "Опять с железом к тебе, мастер. Глянешь?", "npc regular smith", "longgone", w = 3 },
    { "Ух ты, сто лет не виделись. {Живой|Живая}?", "npc longgone", nil, w = 3 },
    { "Долго меня не было, знаю. Ну, я тут.", "npc longgone", nil, w = 3 },
    { "Прости, что надолго пропал[|а]. {Здоров|Здорова}?", "npc longgone", nil, w = 3 },
    { "Глазам не верю! Ты еще здесь, хорошо.", "npc longgone", nil, w = 3 },
})

-- mysterious: вы
add("mysterious", "greet", "acts", {
    { "молча кивает {target:2}", "npc regular", "longgone", "head", w = 3 },
    { "задерживает взгляд на {target:5}", "npc regular", "longgone", "eyes", w = 3 },
    { "коротко склоняет голову перед {target:4}", "npc regular", "longgone", "head", w = 3 },
    { "внимательно всматривается в {target:3} и узнает", "npc longgone", nil, "eyes", w = 3 },
})
add("mysterious", "greet", "speech", {
    { "Опять я. Вы, верно, не удивлены.", "npc regular", "longgone", w = 3 },
    { "Снова на вашем пороге. Есть новости?", "npc regular", "longgone", w = 3 },
    { "Тропа вновь привела меня сюда. Не случайно.", "npc regular", "longgone", w = 3 },
    { "Есть разговор, если найдется свободная минута.", "npc regular", "longgone", w = 3 },
    { "Снова при[шел|шла] за наукой. Учиться есть чему.", "npc regular trainer", "longgone", w = 3 },
    { "Опять я. Что-то подсказывает: не с пустыми руками уйду.", "npc regular merchant", "longgone", w = 3 },
    { "Прошло немало времени. Кое-что успело измениться.", "npc longgone", nil, w = 3 },
    { "Нити расходятся, а после снова сходятся.", "npc longgone", nil, w = 3 },
    { "Долго же меня не было. Что здесь нового?", "npc longgone", nil, w = 3 },
    { "Тени длинные, а дорога длиннее. Вот и я.", "npc longgone", nil, w = 3 },
})

-- jovial: вы
add("jovial", "greet", "acts", {
    { "торжественно раскланивается с {target:4}", "npc regular", "longgone mounted", "body head", w = 3 },
    { "дружески хлопает {target:3} по плечу", "npc regular", "longgone mounted outofreach", "hand contact", w = 3 },
    { "приветственно машет {target:2}", "npc regular", "longgone", "hand", w = 3 },
    { "с широкой улыбкой кидается навстречу {target:2}", "npc longgone", "mounted", "body", w = 3 },
})
add("jovial", "greet", "speech", {
    { "Ага, вот и я опять! Вы, наверное, устали от меня?", "npc regular", "longgone", w = 3 },
    { "Снова тут, как шутка, которая не кончается.", "npc regular", "longgone", w = 3 },
    { "Кто тут нашумел? Пока никто, но я уже здесь!", "npc regular", "longgone", w = 3 },
    { "Гоните не гоните, а дорогу сюда я знаю!", "npc regular", "longgone", w = 3 },
    { "Найдется для меня местечко, хозяин? Я ненадолго!", "npc regular innkeeper", "longgone woman", w = 3 },
    { "Ну как тут ваши питомцы, по мне не скучали?", "npc regular stables", "longgone", w = 3 },
    { "Ого, сколько воды утекло! Здравствуйте!", "npc longgone", nil, w = 3 },
    { "Месяц, а то и больше, меня не было видно. Вот и я!", "npc longgone", nil, w = 3 },
    { "А я, представьте, успел[|а] соскучиться!", "npc longgone", nil, w = 3 },
    { "Все на месте? Тогда и я в строю!", "npc longgone", nil, w = 3 },
})

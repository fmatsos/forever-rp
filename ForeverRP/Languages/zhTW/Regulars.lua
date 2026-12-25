local _, FRP = ...

-- Traditional Chinese (zhTW), written for Taiwanese players: what one says to the NPCs one goes back to. Only one's own side is told
-- ("又來了"): never that they remember, nor what they served or sold. Noble 您, the other three tones 你.
local add = FRP.addPieces("tw")

add("noble", "greet", "acts", {
    { "向{target}又一次頷首致意", "npc regular", "longgone", "head", w = 3 },
    { "再次走到{target}跟前將手輕按胸口", "npc regular", "longgone", "hand body", w = 3 },
    { "向{target}微微欠身神色一如從前", "npc regular", "longgone", "body", w = 3 },
    { "隔了許久重新走到{target}面前", "npc longgone", nil, "body", w = 3 },
})
add("noble", "greet", "speech", {
    { "又來叨擾，還請見諒。", "npc regular", "longgone", nil, w = 3 },
    { "回到這裡，心中總覺得安穩些。", "npc regular", "longgone", nil, w = 3 },
    { "能再見到您，我便覺得踏實。", "npc regular", "longgone", nil, w = 3 },
    { "看來我與此處頗有緣分，今日又登門了。", "npc regular", "longgone", nil, w = 3 },
    { "又來投宿，若有空房，還望您多費心。", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "學藝未精，今日再來請您指點。", "npc regular trainer", "longgone", nil, w = 3 },
    { "許久不見，不知您一切安好否？", "npc longgone", nil, nil, w = 3 },
    { "一別多日，重回舊地，頗有感慨。", "npc longgone", nil, nil, w = 3 },
    { "久違了。此番重訪，倍感親切。", "npc longgone", nil, nil, w = 3 },
    { "有段時日未曾來訪，還望您見諒。", "npc longgone", nil, nil, w = 3 },
})

add("rough", "greet", "acts", {
    { "又晃到{target}跟前抬手打了個招呼", "npc regular", "longgone", "hand", w = 3 },
    { "朝{target}咧嘴一笑順手拍了拍褲腿上的灰", "npc regular", "longgone", "face hand", w = 3 },
    { "往{target}身邊湊了湊", "npc regular", "longgone", "body", w = 3 },
    { "隔了好一陣子又晃到{target}跟前", "npc longgone", nil, "body", w = 3 },
})
add("rough", "greet", "speech", {
    { "喲，我又來啦。", "npc regular", "longgone", nil, w = 3 },
    { "甩不掉我吧？嘿。", "npc regular", "longgone", nil, w = 3 },
    { "這一圈繞來繞去，還是回你這裡最自在。", "npc regular", "longgone", nil, w = 3 },
    { "腳自己拐過來的，就順道打個招呼。", "npc regular", "longgone", nil, w = 3 },
    { "老樣子來投宿，有張床就行，我不挑。", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "我這些鐵傢伙，還是交給你才放心。", "npc regular smith", "longgone", nil, w = 3 },
    { "好久沒來晃了，你這裡還撐得住吧？", "npc longgone", nil, nil, w = 3 },
    { "喂，我還沒走丟，回來啦。", "npc longgone", nil, nil, w = 3 },
    { "隔了這麼久，還是摸回你這裡。", "npc longgone", nil, nil, w = 3 },
    { "有陣子沒露臉了，別跟我生分啊。", "npc longgone", nil, nil, w = 3 },
})

add("mysterious", "greet", "acts", {
    { "不動聲色地走到{target}身邊", "npc regular", "longgone", "body", w = 3 },
    { "朝{target}微微點頭像是早有預料", "npc regular", "longgone", "head", w = 3 },
    { "從不遠處的角落看了{target}一眼便走了過來", "npc regular", "longgone", "eyes body", w = 3 },
    { "悄然消失過一陣子這回又走到{target}面前", "npc longgone", nil, "body", w = 3 },
})
add("mysterious", "greet", "speech", {
    { "路走著走著，總會繞到這裡。", "npc regular", "longgone", nil, w = 3 },
    { "這一帶的風，又把我吹到你面前。", "npc regular", "longgone", nil, w = 3 },
    { "不必多問，只是路過的次數多了些。", "npc regular", "longgone", nil, w = 3 },
    { "來來去去，這裡是我最常繞回的地方。", "npc regular", "longgone", nil, w = 3 },
    { "今天沒帶消息，只帶了我自己。", "npc regular", "longgone", nil, w = 3 },
    { "再看看你的貨。買不買，看緣分。", "npc regular merchant", "longgone", nil, w = 3 },
    { "隔了許久，連我的影子都有些認生。", "npc longgone", nil, nil, w = 3 },
    { "離開的時候，我還沒想好要不要回來。", "npc longgone", nil, nil, w = 3 },
    { "以為不會再繞回來的路，還是繞回來了。", "npc longgone", nil, nil, w = 3 },
    { "消失了一陣子。這段時間，我去了別的地方。", "npc longgone", nil, nil, w = 3 },
})

add("jovial", "greet", "acts", {
    { "蹦蹦跳跳地跑到{target}面前", "npc regular", "longgone selftauren mounted", "body", w = 3 },
    { "大聲朝{target}打招呼手舞足蹈", "npc regular", "longgone", "hand voice", w = 3 },
    { "一見到{target}就樂呵呵地笑出聲", "npc regular", "longgone", "face voice", w = 3 },
    { "睽違已久興沖沖地衝到{target}面前", "npc longgone", nil, "body", w = 3 },
})
add("jovial", "greet", "speech", {
    { "當當！你的常客大駕光臨啦！", "npc regular", "longgone", nil, w = 3 },
    { "嘿，我的笑話還沒講完，所以我回來了。", "npc regular", "longgone", nil, w = 3 },
    { "猜猜是誰？對啦，又是我！", "npc regular", "longgone", nil, w = 3 },
    { "兩條腿自己走到這裡，我只是跟著來的。", "npc regular", "longgone", nil, w = 3 },
    { "這地方是不是偷偷綁了繩子拉我回來？", "npc regular", "longgone", nil, w = 3 },
    { "師傅，手癢了，再來練兩招！", "npc regular trainer", "longgone", nil, w = 3 },
    { "好久不見！有沒有想我？一點點也算。", "npc longgone", nil, nil, w = 3 },
    { "鏘鏘，失蹤人口回來啦，掌聲呢？", "npc longgone", nil, nil, w = 3 },
    { "這麼久沒露面，我自己都想念我了。", "npc longgone", nil, nil, w = 3 },
    { "睽違多日，本尊依舊精神百倍！", "npc longgone", nil, nil, w = 3 },
})

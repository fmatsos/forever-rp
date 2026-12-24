local _, FRP = ...

-- Pieces that suit the moment, Traditional Chinese (zhTW), written for Taiwanese players: the weather, the gear worn, a
-- fight just over, a return from the dead. Same format as Pieces.lua; each is added to the lists of the gestures it goes
-- with. "greet" also stands for the introduction and for the NPCs, whose pieces are the same.
-- An act or a manner that names a piece of gear needs its flag: the addon knows what is worn, not what is shown.

local P = FRP.PIECES.tw
local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local function add(tone, gestures, kind, pieces)
    for _, piece in ipairs(pieces) do -- a shout never follows a silent or grave gesture (Pieces.lua)
        if kind == "speech" and piece[1]:find("！", 1, true) then piece[4] = piece[4] and (piece[4] .. " shout") or "shout" end
    end
    for _, piece in ipairs(pieces) do
        local uses, needs = piece[4] or "", " " .. (piece[2] or "") .. " "
        if kind == "speech" then -- no "today" at night
            if piece[1]:find("今天", 1, true) or piece[1]:find("今日", 1, true) then piece[3] = piece[3] and (piece[3] .. " night") or "night" end
        else
            -- one mention of the weather a line, and no merry gesture before words of mourning
            if needs:find(" rain ", 1, true) or needs:find(" snow ", 1, true) or needs:find(" sand ", 1, true) then uses = uses .. " weather" end
            if tone == "jovial" or piece[1]:find("咧", 1, true) then uses = uses .. " mourning" end
            if uses ~= "" then piece[4] = uses end
        end
    end
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- Rough
add("rough", MEET, "acts", {
    { "像落水狗一樣甩著水湊近{target}", "rain", "mounted", "body", weak = true, w = 3 },
    { "冒著大雨朝{target}招呼了一下", "rain", nil, "hand", w = 3 },
    { "一腳踩過水窪朝{target}抬了抬下巴", "rain", "mounted selftauren", "body head", w = 3 },
    { "拍掉肩上的積雪朝{target}點頭", "snow", nil, "hand head", w = 3 },
    { "在雪地裡跺著腳瞧向{target}", "snow", "mounted selftauren", "body eyes", weak = true, w = 3 },
    { "呸掉嘴裡的沙才朝{target}開口招呼", "sand", nil, "voice", w = 3 },
    { "瞇著眼頂著風沙朝{target}揮手", "sand", nil, "eyes hand", w = 3 },
    { "把劍在褲腿上抹了抹才轉向{target}", "sword afterfight", "mounted", "hand body", weak = true, w = 3 },
    { "把錘子往地上一拄朝{target}點頭", "mace", "mounted", "hand head" },
    { "扛著斧頭朝{target}瞧了過去", "axe", nil, "hand eyes", weak = true },
    { "拄著法杖打量起{target}", "staff", "mounted", "hand eyes", weak = true },
    { "一見{target}就拿拳頭敲了敲盾牌", "shield", nil, "hand" },
    { "拿指節叩了叩頭盔向{target}致意", "helmet", nil, "hand" },
    { "把匕首插回腰間朝{target}一點頭", "dagger", nil, "hand head" },
})
add("rough", LEAVE, "acts", {
    { "當著{target}的面擰了擰鬍子裡的水", "rain beard", nil, "hand", weak = true, w = 3 },
    { "重重吐出一口氣轉向{target}", "afterfight", "selfundead mounted", "body voice", weak = true, w = 2 },
})
add("rough", "battle", "acts", {
    { "掂著錘子朝{target}使了個眼色", "mace", nil, "hand eyes" },
    { "往斧刃上啐了一口再朝{target}招手", "axe", nil, "hand voice" },
    { "拔出劍擋到{target}身前", "sword", "mounted", "hand body" },
    { "敲著盾牌催{target}跟上", "shield", nil, "hand" },
    { "把匕首在指間一轉朝{target}咧嘴", "dagger", nil, "hand face" },
})
add("rough", ALL, "manners", {
    { "渾身滴著水", "rain", nil, "body", w = 3 }, { "壓根不把這場雨當回事", "rain", nil, "face", w = 3 },
    { "抹掉滿臉雨水", "rain", nil, "hand face", w = 3 },
    { "往手心呵著熱氣", "snow", "selfundead", "hand voice cold", w = 3 }, { "撥掉鬍子上的雪", "snow beard", nil, "hand", w = 3 },
    { "猛揉著眼睛", "sand", nil, "hand eyes", w = 3 }, { "呸呸地吐著沙子", "sand", nil, "voice", w = 3 },
    { "抹掉額頭上的汗", "afterfight", "selfundead rain helmet", "hand", w = 2 }, { "摸了摸自己的肋骨", "returned", nil, "hand", w = 2 },
    { "扶正歪掉的頭盔", "helmet afterfight", nil, "hand head", w = 2 }, { "扯了扯濕透的斗篷", "rain cloak", nil, "hand", w = 3 },
})
add("rough", MEET, "speech", {
    { "這什麼鬼天氣。", "rain", nil, nil, w = 3 }, { "連骨頭縫都在滴水。", "rain", nil, "laugh", w = 3 }, { "這下只有青蛙高興了。", "rain", nil, "laugh", w = 3 },
    { "老天爺是在倒洗腳水嗎？", "rain", nil, "laugh", w = 3 },
    { "鬍子吸飽水，重了一倍。", "rain beard", nil, "laugh", w = 3 }, { "再淋下去，這身鐵全要生鏽。", "rain metal", nil, nil, w = 3 },
    { "你那身鐵甲不怕生鏽啊？", "rain armored", nil, nil, w = 3 },
    { "腳趾頭凍到沒知覺了。", "snow", "selfundead selftauren", "cold", w = 3 }, { "這種天就該窩在酒館裡。", "snow", nil, nil, w = 3 },
    { "這雪讓我想起老家。", "snow selfdwarf", nil, nil, w = 3 }, { "下成這樣，路都看不見了。", "snow", nil, nil, w = 3 },
    { "牙縫裡全是沙，煩死了。", "sand", nil, nil, w = 3 }, { "這沙子沒有鑽不進去的地方。", "sand", nil, nil, w = 3 }, { "張嘴就吃飽了，省一頓。", "sand", nil, "laugh", w = 3 },
    { "身上味道重，多擔待。剛打完。", "afterfight", "npc", nil, w = 2 }, { "剛才打得可兇了。", "afterfight", nil, nil, w = 2 },
    { "手還在麻，剛幹完一架。", "afterfight", nil, nil, w = 2 },
    { "那邊嫌我太吵，把我踢回來了。", "returned", "selfundead", "laugh", w = 2 }, { "我可是從鬼門關爬回來的。", "returned", "selfundead", nil, w = 2 },
    { "死過一回了，那邊沒酒。", "returned", nil, "laugh", w = 2 }, { "又死一次。熟門熟路了。", "returned selfundead", nil, "laugh", w = 3 },
    { "這身鐵穿起來像背了個爐子。", "afterfight metal", "selfundead rain snow", "hot", w = 2 },
    { "頭盔裡嗡嗡響到現在。", "helmet afterfight", nil, nil, w = 2 },
})
add("rough", "toast", "speech", {
    { "起碼這一杯不是雨水。", "rain", nil, "laugh", w = 3 }, { "外頭濕透了，肚子裡也得澆一澆。", "rain", nil, "laugh", w = 3 },
    { "灌下去，把喉嚨解凍。", "snow", "selfundead", "cold", w = 3 }, { "滿嘴沙，拿這個沖下去。", "sand", nil, nil, w = 3 },
    { "打完架這一口最順。", "afterfight", nil, nil, w = 2 }, { "敬我自己，撿回一條命。", "returned", "selfundead", nil, w = 2 },
    { "在那邊渴壞了，滿上！", "returned", nil, "laugh", w = 2 },
})
add("rough", "battle", "speech", {
    { "地滑，踩穩了。", "rain", nil, nil, w = 3 }, { "動一動，身子就熱了。", "snow", "selfundead", "cold", w = 3 }, { "看不清就往有聲音的地方打。", "sand", nil, nil, w = 3 },
    { "我的錘子閒得發慌了。", "mace" }, { "這把斧頭渴了。", "axe" }, { "劍磨好了，人也醒了。", "sword" },
    { "躲到我盾牌後面。", "shield", "warrior" }, { "匕首很短，下手很快。", "dagger" },
    { "這回我可不想再躺下。", "returned", nil, nil, w = 2 }, { "手還熱著，再來一輪！", "afterfight", "selfundead", w = 2 },
})
add("rough", "victory", "speech", {
    { "身上的泥讓雨去洗就好。", "rain", nil, nil, w = 3 }, { "總算暖和一點了。", "snow", "selfundead", "cold", w = 3 }, { "吃的沙比挨的揍還多。", "sand", nil, "laugh", w = 3 },
    { "我這錘子沒白扛。", "mace" }, { "這斧頭咬得真夠勁！", "axe" }, { "這面盾挨過更狠的。", "shield" }, { "劍還沒鈍，算他們好運。", "sword" },
})
add("rough", "thanks", "speech", {
    { "謝啦，這種天還肯幫忙。", "rain", nil, nil, w = 3 }, { "謝啦，凍成這樣還肯幫一把。", "snow", "selfundead", "cold", w = 3 },
    { "謝啦，剛爬出棺材就有人照應。", "returned", "selfundead npc", nil, w = 2 },
})
add("rough", "farewell", "speech", {
    { "快找地方躲，雨大了。", "rain", nil, nil, w = 3 }, { "趕緊進屋，別杵在原地生鏽。", "rain armored", "npc", nil, w = 3 },
    { "雪大，多套一件。", "snow", nil, nil, w = 3 }, { "風沙大，眼睛瞇緊點。", "sand", nil, nil, w = 3 },
    { "今天的架打夠了，走啦。", "afterfight", nil, nil, w = 2 }, { "別死啊，回來那條路長得很。", "returned", "npc undead", nil, w = 2 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "抖落斗篷上的雨珠向{target}致意", "rain cloak", nil, "hand", w = 3 }, { "不顧風雨向{target}頷首", "rain", nil, "head", w = 3 },
    { "冒雨向{target}欠身行禮", "rain", "mounted", "body", w = 3 },
    { "拂去斗篷上的落雪向{target}問安", "snow cloak", nil, "hand", w = 3 }, { "在紛飛大雪中向{target}欠身", "snow", "mounted", "body", w = 3 },
    { "放下遮擋風沙的手向{target}致意", "sand", nil, "hand face", w = 3 },
    { "收劍入鞘後向{target}行禮", "sword afterfight", "mounted", "hand body", w = 3 }, { "垂下戰錘向{target}致意", "mace afterfight", nil, "hand", w = 3 },
    { "摘下頭盔向{target}問安", "helmet", nil, "hand", w = 2 }, { "將盾牌貼近胸前向{target}致意", "shield", nil, "hand" },
    { "手持法杖向{target}微微一禮", "staff", nil, "hand" },
})
add("noble", MEET, "acts", {
    { "掀起斗篷一角替{target}遮雨", "rain cloak", "mounted npc selfshort present outofreach", "hand contact", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "舉起盾牌護住{target}", "shield", "mounted outofreach", "hand body", w = 2 }, { "拔劍向{target}致禮", "sword", nil, "hand" },
    { "舉起戰錘向{target}示意", "mace", nil, "hand" }, { "橫持法杖站到{target}身側", "staff", "mounted", "hand body", weak = true },
})
add("noble", ALL, "manners", {
    { "攏緊斗篷擋著雨", "rain cloak", nil, "hand", w = 3 }, { "對這場雨毫無怨言", "rain", nil, "face", w = 3 },
    { "任雨水順著臉頰滑落", "rain", "headgear", "face", w = 3 },
    { "裹緊身上的斗篷", "snow cloak", nil, "hand", w = 3 }, { "舉手遮著眼前的風沙", "sand", nil, "hand eyes", w = 3 },
    { "扶正頭盔", "helmet", nil, "hand" }, { "帶著劫後重生者的肅穆", "returned", nil, "face shout laugh", w = 2 },
})
add("noble", LEAVE, "manners", {
    { "定了定心神", "afterfight", nil, "face", w = 2 }, { "放下手中的盾牌", "shield afterfight", "mounted", "hand", w = 2 },
})
add("noble", MEET, "speech", {
    { "相逢偏遇上這般天色。", "rain", nil, nil, w = 3 }, { "您該找個地方避避雨。", "rain", nil, nil, w = 3 }, { "雨雖大，見到您仍是樂事。", "rain", "stranger", nil, w = 3 },
    { "雨聲淅瀝，倒也別有韻味。", "rain", nil, nil, w = 3 },
    { "一場雪，萬物都靜了。", "snow", nil, nil, w = 3 }, { "這般寒意，正宜圍爐敘話。", "snow", nil, "cold", w = 3 }, { "雪地難行，請您留神。", "snow", nil, nil, w = 3 },
    { "這風沙真是一視同仁。", "sand", nil, nil, w = 3 }, { "風沙迷眼，請您多留意。", "sand", nil, nil, w = 3 },
    { "方才一戰，儀容不整，還請見諒。", "afterfight", nil, nil, w = 2 }, { "剛從戰陣中脫身，失禮了。", "afterfight", nil, nil, w = 2 },
    { "死而復生，方知此身可貴。", "returned", "selfundead", "mourning", w = 2 }, { "走過一遭幽冥，能見到人真好。", "returned", nil, nil, w = 2 },
    { "看來聖光尚不許我長眠。", "returned selfpaladin", nil, "mourning", w = 3 }, { "得以重返人世，是我之幸。", "returned", "selfundead", nil, w = 2 },
    { "雨中著甲，想必格外沉重。", "rain armored", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "願此杯讓人忘卻風雨。", "rain", nil, nil, w = 3 }, { "權以此酒代爐火，為您驅寒。", "snow", nil, "cold", w = 3 },
    { "且以此杯滌去風塵。", "sand", nil, nil, w = 3 },
    { "敬今日奮戰之人。", "afterfight", nil, nil, w = 2 }, { "敬失而復得的性命。", "returned", "selfundead", nil, w = 2 },
    { "能再舉杯，已是莫大的福分。", "returned", nil, nil, w = 2 },
})
add("noble", "battle", "speech", {
    { "風雨擋不住我們。", "rain", nil, nil, w = 3 }, { "願這寒意讓我們保持清醒。", "snow", nil, "cold", w = 3 }, { "請靠緊些，莫讓風沙把我們吹散。", "sand", nil, nil, w = 3 },
    { "我的盾牌會護您周全。", "shield", nil, nil, w = 2 }, { "我的劍任您差遣。", "sword" }, { "願我這一錘不落空。", "mace" }, { "願此斧為正道而揮。", "axe" },
    { "我已見過死亡，無所畏懼。", "returned", "selfundead", nil, w = 2 }, { "餘勇尚在，可以再戰。", "afterfight", nil, nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "願這場雨洗淨一切。", "rain", nil, "mourning", w = 3 }, { "不久白雪便會掩去這一切。", "snow", nil, "mourning", w = 3 }, { "風沙很快就會撫平戰痕。", "sand", nil, nil, w = 3 },
    { "盾未破，人亦無恙。", "shield" }, { "此劍今日不辱使命。", "sword" },
})
add("noble", "thanks", "speech", {
    { "這般天氣仍蒙您相助，感激不盡。", "rain", nil, nil, w = 3 }, { "風雪之中得您援手，銘感於心。", "snow", nil, nil, w = 3 },
    { "死過一回，方知恩情之重。多謝。", "returned", "selfundead", nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "但願雨早些停歇。", "rain", nil, nil, w = 3 }, { "願風雪莫要為難您。", "snow", nil, nil, w = 3 }, { "風沙無情，請掩好口鼻。", "sand", nil, nil, w = 3 },
    { "請珍惜每一天，我深知其可貴。", "returned", "undead", nil, w = 2 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "從雨幕中無聲地走向{target}", "rain", "mounted", "body", weak = true, w = 3 },
    { "任雨水淌過臉龐凝視著{target}", "rain", "headgear", "face eyes", weak = true, w = 3 },
    { "在離{target}幾步遠的雪中停住", "snow", "mounted", "body", weak = true, w = 3 },
    { "讓一片雪花化在掌心再望向{target}", "snow", "selfundead gloves", "hand eyes", weak = true, w = 3 },
    { "自漫天黃沙中現身在{target}眼前", "sand", nil, "body", weak = true, w = 3 },
    { "在{target}注視下慢慢拭淨劍刃", "sword afterfight", nil, "hand", weak = true, w = 3 },
    { "指間轉著匕首端詳{target}", "dagger", nil, "hand eyes", weak = true, w = 2 },
    { "將法杖朝{target}微微一傾", "staff", nil, "hand", w = 2 },
    { "從兜帽的陰影下向{target}點頭", "hood", nil, "head" },
    { "壓低帽簷向{target}示意", "headgear", "hood helmet", "hand head" },
})
add("mysterious", "battle", "acts", {
    { "悄聲拔劍後望向{target}", "sword", nil, "hand eyes", weak = true },
    { "指間轉著匕首朝{target}淺淺一笑", "dagger", nil, "hand face", w = 2 },
    { "以法杖尖端在{target}面前劃了個圈", "staff", "mounted", "hand", weak = true, w = 2 },
})
add("mysterious", ALL, "manners", {
    { "彷彿這場雨並不存在", "rain", nil, "face", w = 3 }, { "聽著雨聲出神了片刻", "rain", nil, "eyes", w = 3 },
    { "一絲寒顫也沒有", "snow", nil, "body", w = 3 }, { "任肩頭漸漸積白", "snow", nil, "body", w = 3 },
    { "對撲面的風沙視若無睹", "sand", nil, "face", w = 3 },
    { "把玩著匕首", "dagger", nil, "hand" }, { "指尖撫過劍刃", "sword", nil, "hand" },
    { "眼神仍像停在遠方", "returned", nil, "eyes face", w = 2 },
})
add("mysterious", "farewell", "manners", { { "不願多作停留", "afterfight", nil, "eyes head", w = 2 } })
add("mysterious", MEET, "speech", {
    { "雨會沖掉足跡。正好。", "rain", nil, nil, w = 3 }, { "聽聽這雨。它知道的可多了。", "rain", nil, nil, w = 3 }, { "淋雨的人，藏不住心事。", "rain", nil, nil, w = 3 },
    { "雪會記住腳印。小心點。", "snow", nil, nil, w = 3 }, { "雪一落，什麼聲音都埋了。", "snow", nil, nil, w = 3 }, { "白得太乾淨的地方，最可疑。", "snow", nil, nil, w = 3 },
    { "這風沙在找某個人。", "sand", nil, nil, w = 3 }, { "沙子蓋住的，遲早會露出來。", "sand", nil, nil, w = 3 },
    { "這裡什麼都沒發生過。記住了。", "afterfight", nil, nil, w = 2 }, { "剛才的事，你沒看見最好。", "afterfight", nil, nil, w = 2 },
    { "那一邊，有人提起過你。", "returned", "stranger", "mourning", w = 2 }, { "我剛從一個沒人說話的地方回來。", "returned", nil, "mourning", w = 2 },
    { "死亡只是一扇門。我剛關上它。", "returned", nil, "mourning", w = 2 },
})
add("mysterious", "toast", "speech", {
    { "敬這場抹去行蹤的雨。", "rain", nil, nil, w = 3 }, { "敬雪底下埋著的東西。", "snow", nil, nil, w = 3 }, { "敬沙子吞掉的秘密。", "sand", nil, nil, w = 3 },
    { "敬亡者。他們要我代為問好。", "returned", nil, "mourning", w = 2 },
})
add("mysterious", "battle", "speech", {
    { "雨聲這麼大，他們聽不見我們。", "rain", nil, nil, w = 3 }, { "雪地上藏不住身影，老遠就看得見。", "snow", nil, nil, w = 3 }, { "風沙矇他們的眼，不矇我們的。", "sand", nil, nil, w = 3 },
    { "我的匕首認得路。", "dagger", nil, nil, w = 2 }, { "這把劍最討厭等待。", "sword" }, { "法杖在低語。時候到了。", "staff" },
    { "我剛從那邊回來，可以替他們帶路。", "returned", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "雨水會帶走他們的名字。", "rain", nil, "mourning", w = 3 }, { "雪會替他們守密。", "snow", nil, "mourning", w = 3 }, { "黃沙什麼都不會說。", "sand", nil, nil, w = 3 },
    { "這次，留在那邊的是他們。", "returned", nil, "mourning", w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。死人可沒這麼體貼。", "returned", "selfundead", nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "這場雨會掩護我離開。", "rain", nil, nil, w = 3 }, { "別循著我在雪上的足跡。", "snow", nil, nil, w = 3 }, { "到了明天，沙子就什麼都忘了。", "sand", nil, nil, w = 3 },
    { "如果我又消失了，別急著哀悼。", "returned", "npc", nil, w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "伸舌頭嚐了嚐雨水再向{target}招手", "rain", nil, "hand voice", w = 2 },
    { "雙腳跳進{target}面前的水窪", "rain", "mounted selftauren", "body", weak = true, w = 2 },
    { "往{target}腳邊丟了顆雪球", "snow", "mounted npc", "hand", weak = true, w = 3 },
    { "在{target}面前的雪地上畫了個笑臉", "snow", "mounted", "hand", weak = true, w = 3 },
    { "當著{target}的面倒出靴子裡的沙", "sand boots", "mounted selftauren", "hand body", weak = true, w = 3 },
    { "像謝幕一樣朝{target}張開雙臂", "afterfight", nil, "hand", weak = true },
    { "掀了掀頭盔向{target}打招呼", "helmet", nil, "hand", w = 2 }, { "一見{target}就把盾牌當鼓敲", "shield", nil, "hand" },
    { "耍著匕首逗{target}開心", "dagger", "mounted", "hand", weak = true }, { "一甩斗篷向{target}亮相", "cloak", nil, "hand" },
    { "朝{target}把法杖轉得像風車", "staff", nil, "hand", weak = true },
})
add("jovial", "battle", "acts", {
    { "敲著盾牌招呼{target}開工", "shield", nil, "hand" }, { "在{target}面前把劍舞出幾朵花", "sword", nil, "hand", weak = true },
    { "把錘子當老朋友介紹給{target}", "mace", nil, "hand", weak = true }, { "親了親斧柄再朝{target}咧嘴", "axe", nil, "hand face" },
})
add("jovial", ALL, "manners", {
    { "淋著雨笑哈哈", "rain", nil, "voice face", w = 3 }, { "伸手去接雪花", "snow", nil, "hand", w = 3 }, { "打了個滿是沙子的噴嚏", "sand", "selfundead", "voice", w = 3 },
    { "把斗篷甩得啪啪響", "cloak", nil, "hand" }, { "敲正歪掉的頭盔", "helmet", nil, "hand head" },
    { "精神好得像沒死過一樣", "returned", "selfundead", "face", w = 2 },
})
add("jovial", MEET, "speech", {
    { "青蛙最愛的好天氣！", "rain", nil, "laugh", w = 3 }, { "淋成落湯雞，心情照樣好！", "rain", nil, "laugh", w = 3 }, { "老天請大家洗澡耶！", "rain", nil, "laugh", w = 3 },
    { "是誰在天上拍枕頭？", "snow", nil, "laugh", w = 3 }, { "要不要來堆個雪人？", "snow", "npc", "laugh", w = 3 }, { "下雪耶！好想來碗熱湯！", "snow", "selfundead", "cold", w = 3 },
    { "我口袋裡的沙，夠蓋一座城堡！", "sand", nil, "laugh", w = 3 }, { "這風沙免費幫人磨臉皮耶。", "sand", nil, "laugh", w = 3 },
    { "剛剛那場，精彩到沒話說！", "afterfight", nil, nil, w = 2 }, { "剛打完一架，髮型還行吧？", "afterfight", "helmet hood", "laugh", w = 2 },
    { "猜猜誰從鬼門關回來啦？", "returned", "selfundead", "laugh", w = 2 }, { "死神嫌我話多，把我退貨了！", "returned", nil, "laugh", w = 2 },
    { "去那邊逛了一圈，沒什麼好買的。", "returned", nil, "laugh", w = 2 },
})
add("jovial", "toast", "speech", {
    { "外面下雨，裡面下酒！", "rain", nil, "laugh", w = 3 }, { "一口下去，腦袋就解凍啦！", "snow", "selfundead", "cold", w = 3 },
    { "快喝，不然要加沙了！", "sand", nil, "laugh", w = 3 }, { "剛打完架，這杯特別好喝！", "afterfight", nil, nil, w = 2 },
    { "敬我重出江湖！", "returned", nil, "laugh", w = 2 },
})
add("jovial", "battle", "speech", {
    { "先滑倒的人請喝酒！", "rain", nil, "laugh", w = 3 }, { "我比較想打雪仗啦！", "snow", nil, "laugh", w = 3 }, { "嘴巴閉緊，跟緊別走散！", "sand", nil, nil, w = 3 },
    { "我的盾牌缺個新凹痕！", "shield", nil, "laugh" }, { "我的錘子最愛認識新朋友！", "mace", nil, "laugh" }, { "我的斧頭手癢啦！", "axe", nil, "laugh" },
    { "這次我盡量別死！", "returned", nil, "laugh", w = 2 }, { "熱身完畢，再來！", "afterfight", nil, nil, w = 2 },
})
add("jovial", "victory", "speech", {
    { "收拾善後就交給雨啦！", "rain", nil, "laugh", w = 3 }, { "打完了，誰要堆雪人？", "snow", nil, "laugh", w = 3 }, { "贏了！慶功宴不要加沙！", "sand", nil, "laugh", w = 3 },
    { "看，這次我還站著耶！", "returned", nil, "laugh", w = 2 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！下雨天的恩情算雙倍！", "rain", nil, "laugh", w = 3 }, { "謝啦！心裡暖到雪都要融了！", "snow", "selfundead", "hot", w = 3 },
    { "謝謝！我這趟回來值得了！", "returned", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "找得到乾的地方就待著吧！", "rain", nil, "laugh", w = 3 }, { "鼻子要顧好，別凍掉了喔！", "snow", "undead", "laugh", w = 3 }, { "回去記得把靴子倒一倒！", "sand", "tauren", "laugh", w = 3 },
    { "這回走路我會看腳下！", "returned", nil, "laugh", w = 2 },
})

---------------------------------------------------------------- Rough, more
add("rough", MEET, "speech", {
    { "靴子裡都能養魚了。", "rain boots", "selftauren", "laugh", w = 3 }, { "鼻涕都快結成冰柱了。", "snow", "selfundead", "laugh cold", w = 3 },
    { "手套裡全是沙，癢死。", "sand gloves", nil, nil, w = 3 }, { "打到一半腰帶差點鬆掉。", "afterfight belt", nil, "laugh", w = 2 },
    { "躺了一回，腰更痠了。", "returned", "selfundead", nil, w = 2 },
})
add("rough", "toast", "speech", {
    { "快喝，杯裡要變雨水了。", "rain", "inn", "laugh", w = 3 }, { "再不喝，酒要結冰了。", "snow", nil, "laugh", w = 3 },
})
add("rough", "victory", "speech", {
    { "打完還活著，淋點雨算什麼。", "rain afterfight", "selfundead", w = 3 },
})
add("rough", "farewell", "speech", {
    { "我去找地方把自己擰乾。", "rain", nil, "laugh", w = 3 }, { "我得回去暖暖這把老骨頭。", "snow", "selfundead", "cold", w = 3 },
    { "先走，沙子吃夠了。", "sand", nil, nil, w = 3 }, { "我得找張床癱一下。", "afterfight", "selfundead", nil, w = 2 },
})

---------------------------------------------------------------- Noble, more
add("noble", MEET, "speech", {
    { "這身斗篷怕是擰得出水來了。", "rain cloak", nil, nil, w = 3 }, { "落雪沾衣，倒添了幾分詩意。", "snow", nil, nil, w = 3 },
    { "滿面風塵，讓您見笑了。", "sand", nil, nil, w = 3 }, { "方才刀光劍影，此刻得見故人，甚慰。", "afterfight known", nil, nil, w = 2 },
    { "此身重返塵世，還望您多指教。", "returned stranger", "selfundead", nil, w = 2 },
})
add("noble", "toast", "speech", {
    { "願杯中只有酒，沒有雨。", "rain", "inn", nil, w = 3 }, { "願此酒勝過漫天風雪。", "snow", nil, nil, w = 3 },
})
add("noble", "battle", "speech", {
    { "雨天路滑，請穩住腳步。", "rain", nil, nil, w = 3 }, { "雪地之上，且讓我們步步為營。", "snow", nil, nil, w = 3 },
})
add("noble", "victory", "speech", {
    { "勝負已分，也該避避雨了。", "rain", nil, nil, w = 3 }, { "此戰已畢，且尋爐火暖身。", "snow", "selfundead", "cold", w = 3 },
    { "能活著見證此勝，足矣。", "returned", "selfundead", w = 2 },
})
add("noble", "thanks", "speech", {
    { "風沙之中仍不忘援手，多謝。", "sand", nil, nil, w = 3 }, { "方才承蒙關照，在此謝過。", "afterfight", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "雨勢未歇，請恕我先行一步。", "rain", nil, nil, w = 3 }, { "風雪漸緊，就此別過。", "snow", nil, nil, w = 3 },
    { "一戰方罷，容我先去歇息。", "afterfight", nil, nil, w = 2 },
})
add("noble", "farewell", "acts", {
    { "撩起斗篷向{target}施禮作別", "cloak", "mounted", "hand body" },
})

---------------------------------------------------------------- Mysterious, more
add("mysterious", MEET, "acts", {
    { "抖去斗篷上的水珠後瞥向{target}", "rain cloak", nil, "hand eyes", weak = true, w = 3 },
    { "拍去手套上的沙粒再望向{target}", "sand gloves", nil, "hand eyes", weak = true, w = 3 },
})
add("mysterious", MEET, "speech", {
    { "雨天來的客人，多半有故事。", "rain", "stranger", nil, w = 3 }, { "雪下得越久，藏得越深。", "snow", nil, nil, w = 3 },
    { "風沙裡看到的臉，別太相信。", "sand", nil, nil, w = 3 }, { "劍還是熱的。別問。", "afterfight sword", nil, nil, w = 2 },
    { "有些門，回來時關不緊。", "returned", nil, "mourning", w = 2 },
})
add("mysterious", "toast", "speech", {
    { "敬這一戰。沒人會記得的那種。", "afterfight", nil, nil, w = 2 }, { "喝吧。雨水可不會保守秘密。", "rain", nil, nil, w = 3 },
    { "酒能暖身，雪能藏話。", "snow", "selfundead", "cold", w = 3 },
})
add("mysterious", "battle", "speech", {
    { "劍上的餘溫還沒散。正好。", "afterfight sword", nil, nil, w = 2 }, { "雨幕是最好的斗篷。", "rain", nil, nil, w = 3 },
})
add("mysterious", "victory", "speech", {
    { "結束了。雨會收拾剩下的。", "rain", nil, "mourning", w = 3 }, { "再下一會兒雪，就像沒打過。", "snow", nil, nil, w = 3 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。這份人情，雨沖不掉。", "rain", nil, nil, w = 3 },
})
add("mysterious", "farewell", "speech", {
    { "雪停之前，我就走遠了。", "snow", nil, nil, w = 3 }, { "該走了。此地不宜久留。", "afterfight", nil, nil, w = 2 },
})

---------------------------------------------------------------- Jovial, more
add("jovial", MEET, "speech", {
    { "我的靴子在唱歌，咕啾咕啾的！", "rain boots", "selftauren", "laugh", w = 3 }, { "雪花一直親我，我好受歡迎！", "snow", nil, "laugh", w = 3 },
    { "呸呸！今天的沙子偏鹹耶。", "sand", nil, "laugh", w = 3 }, { "打完架肚子好餓喔！", "afterfight", "selfundead", nil, w = 2 },
    { "我回來啦！有沒有人想我？", "returned", "stranger", nil, w = 2 },
})
add("jovial", "toast", "speech", {
    { "先乾了，免得被雨偷喝！", "rain", "inn", "laugh", w = 3 }, { "敬雪人！雖然他不能喝。", "snow", nil, "laugh", w = 3 },
})
add("jovial", "victory", "speech", {
    { "打贏了，順便洗了個澡！", "rain afterfight", nil, "laugh", w = 3 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！剛打完就有你，好貼心！", "afterfight", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "我先閃去躲雨啦！", "rain", nil, nil, w = 3 }, { "再不走，我就變雪人啦！", "snow", nil, "laugh", w = 3 },
    { "打累了，我去找枕頭啦！", "afterfight", "selfundead", nil, w = 2 },
})

---------------------------------------------------------------- More manners, not to hear the same one again and again
add("rough", ALL, "manners", {
    { "拍著衣服抖出一堆沙", "sand", nil, "hand", w = 3 }, { "活動著剛撿回來的筋骨", "returned", nil, "body", w = 2 },
})
add("noble", ALL, "manners", {
    { "撢了撢衣上的沙塵", "sand", nil, "hand", w = 3 }, { "深深感受著重返人世的滋味", "returned", "selfundead", "face shout laugh", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "在風沙裡瞇起雙眼", "sand", nil, "eyes", w = 3 }, { "像還聽著另一邊的聲音", "returned", nil, "head", w = 2 },
})
add("jovial", ALL, "manners", {
    { "摸摸自己確認沒少零件", "returned", nil, "hand", w = 2 }, { "抖得滿身沙子直掉", "sand", nil, "body", w = 3 },
})
add("noble", ALL, "manners", {
    { "為仍能站在此處而心懷感念", "returned", nil, "face shout laugh", w = 2 },
})
add("jovial", ALL, "manners", {
    { "捏了捏自己的臉確認不是做夢", "returned", nil, "hand", w = 2 }, { "一副賺到了的表情", "returned", nil, "face", w = 2 },
    { "活蹦亂跳得不像剛躺過", "returned", "selfundead selftauren", "body", w = 2 },
})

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
        if kind == "speech" and piece[1]:find("！", 1, true) then piece[4] = piece[4] and (piece[4] .. " cri") or "cri" end
    end
    for _, piece in ipairs(pieces) do
        local uses, needs = piece[4] or "", " " .. (piece[2] or "") .. " "
        if kind == "speech" then -- no "today" at night
            if piece[1]:find("今天", 1, true) or piece[1]:find("今日", 1, true) then piece[3] = piece[3] and (piece[3] .. " nuit") or "nuit" end
        else
            -- one mention of the weather a line, and no merry gesture before words of mourning
            if needs:find(" pluie ", 1, true) or needs:find(" neige ", 1, true) or needs:find(" sable ", 1, true) then uses = uses .. " temps" end
            if tone == "jovial" or piece[1]:find("咧", 1, true) then uses = uses .. " deuil" end
            if uses ~= "" then piece[4] = uses end
        end
    end
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- 粗豪
add("rustre", MEET, "acts", {
    { "像落水狗一樣甩著水湊近{cible}", "pluie", "monte", "corps", weak = true, w = 3 },
    { "冒著大雨朝{cible}招呼了一下", "pluie", nil, "main", w = 3 },
    { "一腳踩過水窪朝{cible}抬了抬下巴", "pluie", "monte moitauren", "corps tete", w = 3 },
    { "拍掉肩上的積雪朝{cible}點頭", "neige", nil, "main tete", w = 3 },
    { "在雪地裡跺著腳瞧向{cible}", "neige", "monte moitauren", "corps yeux", weak = true, w = 3 },
    { "呸掉嘴裡的沙才朝{cible}開口招呼", "sable", nil, "voix", w = 3 },
    { "瞇著眼頂著風沙朝{cible}揮手", "sable", nil, "yeux main", w = 3 },
    { "把劍在褲腿上抹了抹才轉向{cible}", "epee aprescombat", "monte", "main corps", weak = true, w = 3 },
    { "把錘子往地上一拄朝{cible}點頭", "masse", "monte", "main tete" },
    { "扛著斧頭朝{cible}瞧了過去", "hache", nil, "main yeux", weak = true },
    { "拄著法杖打量起{cible}", "baton", "monte", "main yeux", weak = true },
    { "一見{cible}就拿拳頭敲了敲盾牌", "bouclier", nil, "main" },
    { "拿指節叩了叩頭盔向{cible}致意", "casque", nil, "main" },
    { "把匕首插回腰間朝{cible}一點頭", "dague", nil, "main tete" },
})
add("rustre", LEAVE, "acts", {
    { "當著{cible}的面擰了擰鬍子裡的水", "pluie barbe", nil, "main", weak = true, w = 3 },
    { "重重吐出一口氣轉向{cible}", "aprescombat", "moimort monte", "corps voix", weak = true, w = 2 },
})
add("rustre", "battle", "acts", {
    { "掂著錘子朝{cible}使了個眼色", "masse", nil, "main yeux" },
    { "往斧刃上啐了一口再朝{cible}招手", "hache", nil, "main voix" },
    { "拔出劍擋到{cible}身前", "epee", "monte", "main corps" },
    { "敲著盾牌催{cible}跟上", "bouclier", nil, "main" },
    { "把匕首在指間一轉朝{cible}咧嘴", "dague", nil, "main mine" },
})
add("rustre", ALL, "manners", {
    { "渾身滴著水", "pluie", nil, "corps", w = 3 }, { "壓根不把這場雨當回事", "pluie", nil, "mine", w = 3 },
    { "抹掉滿臉雨水", "pluie", nil, "main mine", w = 3 },
    { "往手心呵著熱氣", "neige", "moimort", "main voix froid", w = 3 }, { "撥掉鬍子上的雪", "neige barbe", nil, "main", w = 3 },
    { "猛揉著眼睛", "sable", nil, "main yeux", w = 3 }, { "呸呸地吐著沙子", "sable", nil, "voix", w = 3 },
    { "抹掉額頭上的汗", "aprescombat", "moimort pluie casque", "main", w = 2 }, { "摸了摸自己的肋骨", "revenant", nil, "main", w = 2 },
    { "扶正歪掉的頭盔", "casque aprescombat", nil, "main tete", w = 2 }, { "扯了扯濕透的斗篷", "pluie cape", nil, "main", w = 3 },
})
add("rustre", MEET, "speech", {
    { "這什麼鬼天氣。", "pluie", nil, nil, w = 3 }, { "連骨頭縫都在滴水。", "pluie", nil, "rire", w = 3 }, { "這下只有青蛙高興了。", "pluie", nil, "rire", w = 3 },
    { "老天爺是在倒洗腳水嗎？", "pluie", nil, "rire", w = 3 },
    { "鬍子吸飽水，重了一倍。", "pluie barbe", nil, "rire", w = 3 }, { "再淋下去，這身鐵全要生鏽。", "pluie metal", nil, nil, w = 3 },
    { "你那身鐵甲不怕生鏽啊？", "pluie maille", nil, nil, w = 3 },
    { "腳趾頭凍到沒知覺了。", "neige", "moimort moitauren", "froid", w = 3 }, { "這種天就該窩在酒館裡。", "neige", nil, nil, w = 3 },
    { "這雪讓我想起老家。", "neige moinain", nil, nil, w = 3 }, { "下成這樣，路都看不見了。", "neige", nil, nil, w = 3 },
    { "牙縫裡全是沙，煩死了。", "sable", nil, nil, w = 3 }, { "這沙子沒有鑽不進去的地方。", "sable", nil, nil, w = 3 }, { "張嘴就吃飽了，省一頓。", "sable", nil, "rire", w = 3 },
    { "身上味道重，多擔待。剛打完。", "aprescombat", "pnj", nil, w = 2 }, { "剛才打得可兇了。", "aprescombat", nil, nil, w = 2 },
    { "手還在麻，剛幹完一架。", "aprescombat", nil, nil, w = 2 },
    { "那邊嫌我太吵，把我踢回來了。", "revenant", "moimort", "rire", w = 2 }, { "我可是從鬼門關爬回來的。", "revenant", "moimort", nil, w = 2 },
    { "死過一回了，那邊沒酒。", "revenant", nil, "rire", w = 2 }, { "又死一次。熟門熟路了。", "revenant moimort", nil, "rire", w = 3 },
    { "這身鐵穿起來像背了個爐子。", "aprescombat metal", "moimort pluie neige", "chaud", w = 2 },
    { "頭盔裡嗡嗡響到現在。", "casque aprescombat", nil, nil, w = 2 },
})
add("rustre", "toast", "speech", {
    { "起碼這一杯不是雨水。", "pluie", nil, "rire", w = 3 }, { "外頭濕透了，肚子裡也得澆一澆。", "pluie", nil, "rire", w = 3 },
    { "灌下去，把喉嚨解凍。", "neige", "moimort", "froid", w = 3 }, { "滿嘴沙，拿這個沖下去。", "sable", nil, nil, w = 3 },
    { "打完架這一口最順。", "aprescombat", nil, nil, w = 2 }, { "敬我自己，撿回一條命。", "revenant", "moimort", nil, w = 2 },
    { "在那邊渴壞了，滿上！", "revenant", nil, "rire", w = 2 },
})
add("rustre", "battle", "speech", {
    { "地滑，踩穩了。", "pluie", nil, nil, w = 3 }, { "動一動，身子就熱了。", "neige", "moimort", "froid", w = 3 }, { "看不清就往有聲音的地方打。", "sable", nil, nil, w = 3 },
    { "我的錘子閒得發慌了。", "masse" }, { "這把斧頭渴了。", "hache" }, { "劍磨好了，人也醒了。", "epee" },
    { "躲到我盾牌後面。", "bouclier", "guerrier" }, { "匕首很短，下手很快。", "dague" },
    { "這回我可不想再躺下。", "revenant", nil, nil, w = 2 }, { "手還熱著，再來一輪！", "aprescombat", "moimort", w = 2 },
})
add("rustre", "victory", "speech", {
    { "身上的泥讓雨去洗就好。", "pluie", nil, nil, w = 3 }, { "總算暖和一點了。", "neige", "moimort", "froid", w = 3 }, { "吃的沙比挨的揍還多。", "sable", nil, "rire", w = 3 },
    { "我這錘子沒白扛。", "masse" }, { "這斧頭咬得真夠勁！", "hache" }, { "這面盾挨過更狠的。", "bouclier" }, { "劍還沒鈍，算他們好運。", "epee" },
})
add("rustre", "thanks", "speech", {
    { "謝啦，這種天還肯幫忙。", "pluie", nil, nil, w = 3 }, { "謝啦，凍成這樣還肯幫一把。", "neige", "moimort", "froid", w = 3 },
    { "謝啦，剛爬出棺材就有人照應。", "revenant", "moimort pnj", nil, w = 2 },
})
add("rustre", "farewell", "speech", {
    { "快找地方躲，雨大了。", "pluie", nil, nil, w = 3 }, { "趕緊進屋，別杵在原地生鏽。", "pluie maille", "pnj", nil, w = 3 },
    { "雪大，多套一件。", "neige", nil, nil, w = 3 }, { "風沙大，眼睛瞇緊點。", "sable", nil, nil, w = 3 },
    { "今天的架打夠了，走啦。", "aprescombat", nil, nil, w = 2 }, { "別死啊，回來那條路長得很。", "revenant", "pnj mort", nil, w = 2 },
})

---------------------------------------------------------------- 高雅
add("noble", MEET, "acts", {
    { "抖落斗篷上的雨珠向{cible}致意", "pluie cape", nil, "main", w = 3 }, { "不顧風雨向{cible}頷首", "pluie", nil, "tete", w = 3 },
    { "冒雨向{cible}欠身行禮", "pluie", "monte", "corps", w = 3 },
    { "拂去斗篷上的落雪向{cible}問安", "neige cape", nil, "main", w = 3 }, { "在紛飛大雪中向{cible}欠身", "neige", "monte", "corps", w = 3 },
    { "放下遮擋風沙的手向{cible}致意", "sable", nil, "main mine", w = 3 },
    { "收劍入鞘後向{cible}行禮", "epee aprescombat", "monte", "main corps", w = 3 }, { "垂下戰錘向{cible}致意", "masse aprescombat", nil, "main", w = 3 },
    { "摘下頭盔向{cible}問安", "casque", nil, "main", w = 2 }, { "將盾牌貼近胸前向{cible}致意", "bouclier", nil, "main" },
    { "手持法杖向{cible}微微一禮", "baton", nil, "main" },
})
add("noble", MEET, "acts", {
    { "掀起斗篷一角替{cible}遮雨", "pluie cape", "monte pnj moipetit present trophaut", "main contact", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "舉起盾牌護住{cible}", "bouclier", "monte trophaut", "main corps", w = 2 }, { "拔劍向{cible}致禮", "epee", nil, "main" },
    { "舉起戰錘向{cible}示意", "masse", nil, "main" }, { "橫持法杖站到{cible}身側", "baton", "monte", "main corps", weak = true },
})
add("noble", ALL, "manners", {
    { "攏緊斗篷擋著雨", "pluie cape", nil, "main", w = 3 }, { "對這場雨毫無怨言", "pluie", nil, "mine", w = 3 },
    { "任雨水順著臉頰滑落", "pluie", "coiffe", "mine", w = 3 },
    { "裹緊身上的斗篷", "neige cape", nil, "main", w = 3 }, { "舉手遮著眼前的風沙", "sable", nil, "main yeux", w = 3 },
    { "扶正頭盔", "casque", nil, "main" }, { "帶著劫後重生者的肅穆", "revenant", nil, "mine cri rire", w = 2 },
})
add("noble", LEAVE, "manners", {
    { "定了定心神", "aprescombat", nil, "mine", w = 2 }, { "放下手中的盾牌", "bouclier aprescombat", "monte", "main", w = 2 },
})
add("noble", MEET, "speech", {
    { "相逢偏遇上這般天色。", "pluie", nil, nil, w = 3 }, { "您該找個地方避避雨。", "pluie", nil, nil, w = 3 }, { "雨雖大，見到您仍是樂事。", "pluie", "inconnu", nil, w = 3 },
    { "雨聲淅瀝，倒也別有韻味。", "pluie", nil, nil, w = 3 },
    { "一場雪，萬物都靜了。", "neige", nil, nil, w = 3 }, { "這般寒意，正宜圍爐敘話。", "neige", nil, "froid", w = 3 }, { "雪地難行，請您留神。", "neige", nil, nil, w = 3 },
    { "這風沙真是一視同仁。", "sable", nil, nil, w = 3 }, { "風沙迷眼，請您多留意。", "sable", nil, nil, w = 3 },
    { "方才一戰，儀容不整，還請見諒。", "aprescombat", nil, nil, w = 2 }, { "剛從戰陣中脫身，失禮了。", "aprescombat", nil, nil, w = 2 },
    { "死而復生，方知此身可貴。", "revenant", "moimort", "deuil", w = 2 }, { "走過一遭幽冥，能見到人真好。", "revenant", nil, nil, w = 2 },
    { "看來聖光尚不許我長眠。", "revenant moipaladin", nil, "deuil", w = 3 }, { "得以重返人世，是我之幸。", "revenant", "moimort", nil, w = 2 },
    { "雨中著甲，想必格外沉重。", "pluie maille", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "願此杯讓人忘卻風雨。", "pluie", nil, nil, w = 3 }, { "權以此酒代爐火，為您驅寒。", "neige", nil, "froid", w = 3 },
    { "且以此杯滌去風塵。", "sable", nil, nil, w = 3 },
    { "敬今日奮戰之人。", "aprescombat", nil, nil, w = 2 }, { "敬失而復得的性命。", "revenant", "moimort", nil, w = 2 },
    { "能再舉杯，已是莫大的福分。", "revenant", nil, nil, w = 2 },
})
add("noble", "battle", "speech", {
    { "風雨擋不住我們。", "pluie", nil, nil, w = 3 }, { "願這寒意讓我們保持清醒。", "neige", nil, "froid", w = 3 }, { "請靠緊些，莫讓風沙把我們吹散。", "sable", nil, nil, w = 3 },
    { "我的盾牌會護您周全。", "bouclier", nil, nil, w = 2 }, { "我的劍任您差遣。", "epee" }, { "願我這一錘不落空。", "masse" }, { "願此斧為正道而揮。", "hache" },
    { "我已見過死亡，無所畏懼。", "revenant", "moimort", nil, w = 2 }, { "餘勇尚在，可以再戰。", "aprescombat", nil, nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "願這場雨洗淨一切。", "pluie", nil, "deuil", w = 3 }, { "不久白雪便會掩去這一切。", "neige", nil, "deuil", w = 3 }, { "風沙很快就會撫平戰痕。", "sable", nil, nil, w = 3 },
    { "盾未破，人亦無恙。", "bouclier" }, { "此劍今日不辱使命。", "epee" },
})
add("noble", "thanks", "speech", {
    { "這般天氣仍蒙您相助，感激不盡。", "pluie", nil, nil, w = 3 }, { "風雪之中得您援手，銘感於心。", "neige", nil, nil, w = 3 },
    { "死過一回，方知恩情之重。多謝。", "revenant", "moimort", nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "但願雨早些停歇。", "pluie", nil, nil, w = 3 }, { "願風雪莫要為難您。", "neige", nil, nil, w = 3 }, { "風沙無情，請掩好口鼻。", "sable", nil, nil, w = 3 },
    { "請珍惜每一天，我深知其可貴。", "revenant", "mort", nil, w = 2 },
})

---------------------------------------------------------------- 神秘
add("mysterious", MEET, "acts", {
    { "從雨幕中無聲地走向{cible}", "pluie", "monte", "corps", weak = true, w = 3 },
    { "任雨水淌過臉龐凝視著{cible}", "pluie", "coiffe", "mine yeux", weak = true, w = 3 },
    { "在離{cible}幾步遠的雪中停住", "neige", "monte", "corps", weak = true, w = 3 },
    { "讓一片雪花化在掌心再望向{cible}", "neige", "moimort gants", "main yeux", weak = true, w = 3 },
    { "自漫天黃沙中現身在{cible}眼前", "sable", nil, "corps", weak = true, w = 3 },
    { "在{cible}注視下慢慢拭淨劍刃", "epee aprescombat", nil, "main", weak = true, w = 3 },
    { "指間轉著匕首端詳{cible}", "dague", nil, "main yeux", weak = true, w = 2 },
    { "將法杖朝{cible}微微一傾", "baton", nil, "main", w = 2 },
    { "從兜帽的陰影下向{cible}點頭", "capuche", nil, "tete" },
    { "壓低帽簷向{cible}示意", "coiffe", "capuche casque", "main tete" },
})
add("mysterious", "battle", "acts", {
    { "悄聲拔劍後望向{cible}", "epee", nil, "main yeux", weak = true },
    { "指間轉著匕首朝{cible}淺淺一笑", "dague", nil, "main mine", w = 2 },
    { "以法杖尖端在{cible}面前劃了個圈", "baton", "monte", "main", weak = true, w = 2 },
})
add("mysterious", ALL, "manners", {
    { "彷彿這場雨並不存在", "pluie", nil, "mine", w = 3 }, { "聽著雨聲出神了片刻", "pluie", nil, "yeux", w = 3 },
    { "一絲寒顫也沒有", "neige", nil, "corps", w = 3 }, { "任肩頭漸漸積白", "neige", nil, "corps", w = 3 },
    { "對撲面的風沙視若無睹", "sable", nil, "mine", w = 3 },
    { "把玩著匕首", "dague", nil, "main" }, { "指尖撫過劍刃", "epee", nil, "main" },
    { "眼神仍像停在遠方", "revenant", nil, "yeux mine", w = 2 },
})
add("mysterious", "farewell", "manners", { { "不願多作停留", "aprescombat", nil, "yeux tete", w = 2 } })
add("mysterious", MEET, "speech", {
    { "雨會沖掉足跡。正好。", "pluie", nil, nil, w = 3 }, { "聽聽這雨。它知道的可多了。", "pluie", nil, nil, w = 3 }, { "淋雨的人，藏不住心事。", "pluie", nil, nil, w = 3 },
    { "雪會記住腳印。小心點。", "neige", nil, nil, w = 3 }, { "雪一落，什麼聲音都埋了。", "neige", nil, nil, w = 3 }, { "白得太乾淨的地方，最可疑。", "neige", nil, nil, w = 3 },
    { "這風沙在找某個人。", "sable", nil, nil, w = 3 }, { "沙子蓋住的，遲早會露出來。", "sable", nil, nil, w = 3 },
    { "這裡什麼都沒發生過。記住了。", "aprescombat", nil, nil, w = 2 }, { "剛才的事，你沒看見最好。", "aprescombat", nil, nil, w = 2 },
    { "那一邊，有人提起過你。", "revenant", "inconnu", "deuil", w = 2 }, { "我剛從一個沒人說話的地方回來。", "revenant", nil, "deuil", w = 2 },
    { "死亡只是一扇門。我剛關上它。", "revenant", nil, "deuil", w = 2 },
})
add("mysterious", "toast", "speech", {
    { "敬這場抹去行蹤的雨。", "pluie", nil, nil, w = 3 }, { "敬雪底下埋著的東西。", "neige", nil, nil, w = 3 }, { "敬沙子吞掉的秘密。", "sable", nil, nil, w = 3 },
    { "敬亡者。他們要我代為問好。", "revenant", nil, "deuil", w = 2 },
})
add("mysterious", "battle", "speech", {
    { "雨聲這麼大，他們聽不見我們。", "pluie", nil, nil, w = 3 }, { "雪地上藏不住身影，老遠就看得見。", "neige", nil, nil, w = 3 }, { "風沙矇他們的眼，不矇我們的。", "sable", nil, nil, w = 3 },
    { "我的匕首認得路。", "dague", nil, nil, w = 2 }, { "這把劍最討厭等待。", "epee" }, { "法杖在低語。時候到了。", "baton" },
    { "我剛從那邊回來，可以替他們帶路。", "revenant", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "雨水會帶走他們的名字。", "pluie", nil, "deuil", w = 3 }, { "雪會替他們守密。", "neige", nil, "deuil", w = 3 }, { "黃沙什麼都不會說。", "sable", nil, nil, w = 3 },
    { "這次，留在那邊的是他們。", "revenant", nil, "deuil", w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。死人可沒這麼體貼。", "revenant", "moimort", nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "這場雨會掩護我離開。", "pluie", nil, nil, w = 3 }, { "別循著我在雪上的足跡。", "neige", nil, nil, w = 3 }, { "到了明天，沙子就什麼都忘了。", "sable", nil, nil, w = 3 },
    { "如果我又消失了，別急著哀悼。", "revenant", "pnj", nil, w = 2 },
})

---------------------------------------------------------------- 開朗
add("jovial", MEET, "acts", {
    { "伸舌頭嚐了嚐雨水再向{cible}招手", "pluie", nil, "main voix", w = 2 },
    { "雙腳跳進{cible}面前的水窪", "pluie", "monte moitauren", "corps", weak = true, w = 2 },
    { "往{cible}腳邊丟了顆雪球", "neige", "monte pnj", "main", weak = true, w = 3 },
    { "在{cible}面前的雪地上畫了個笑臉", "neige", "monte", "main", weak = true, w = 3 },
    { "當著{cible}的面倒出靴子裡的沙", "sable bottes", "monte moitauren", "main corps", weak = true, w = 3 },
    { "像謝幕一樣朝{cible}張開雙臂", "aprescombat", nil, "main", weak = true },
    { "掀了掀頭盔向{cible}打招呼", "casque", nil, "main", w = 2 }, { "一見{cible}就把盾牌當鼓敲", "bouclier", nil, "main" },
    { "耍著匕首逗{cible}開心", "dague", "monte", "main", weak = true }, { "一甩斗篷向{cible}亮相", "cape", nil, "main" },
    { "朝{cible}把法杖轉得像風車", "baton", nil, "main", weak = true },
})
add("jovial", "battle", "acts", {
    { "敲著盾牌招呼{cible}開工", "bouclier", nil, "main" }, { "在{cible}面前把劍舞出幾朵花", "epee", nil, "main", weak = true },
    { "把錘子當老朋友介紹給{cible}", "masse", nil, "main", weak = true }, { "親了親斧柄再朝{cible}咧嘴", "hache", nil, "main mine" },
})
add("jovial", ALL, "manners", {
    { "淋著雨笑哈哈", "pluie", nil, "voix mine", w = 3 }, { "伸手去接雪花", "neige", nil, "main", w = 3 }, { "打了個滿是沙子的噴嚏", "sable", "moimort", "voix", w = 3 },
    { "把斗篷甩得啪啪響", "cape", nil, "main" }, { "敲正歪掉的頭盔", "casque", nil, "main tete" },
    { "精神好得像沒死過一樣", "revenant", "moimort", "mine", w = 2 },
})
add("jovial", MEET, "speech", {
    { "青蛙最愛的好天氣！", "pluie", nil, "rire", w = 3 }, { "淋成落湯雞，心情照樣好！", "pluie", nil, "rire", w = 3 }, { "老天請大家洗澡耶！", "pluie", nil, "rire", w = 3 },
    { "是誰在天上拍枕頭？", "neige", nil, "rire", w = 3 }, { "要不要來堆個雪人？", "neige", "pnj", "rire", w = 3 }, { "下雪耶！好想來碗熱湯！", "neige", "moimort", "froid", w = 3 },
    { "我口袋裡的沙，夠蓋一座城堡！", "sable", nil, "rire", w = 3 }, { "這風沙免費幫人磨臉皮耶。", "sable", nil, "rire", w = 3 },
    { "剛剛那場，精彩到沒話說！", "aprescombat", nil, nil, w = 2 }, { "剛打完一架，髮型還行吧？", "aprescombat", "casque capuche", "rire", w = 2 },
    { "猜猜誰從鬼門關回來啦？", "revenant", "moimort", "rire", w = 2 }, { "死神嫌我話多，把我退貨了！", "revenant", nil, "rire", w = 2 },
    { "去那邊逛了一圈，沒什麼好買的。", "revenant", nil, "rire", w = 2 },
})
add("jovial", "toast", "speech", {
    { "外面下雨，裡面下酒！", "pluie", nil, "rire", w = 3 }, { "一口下去，腦袋就解凍啦！", "neige", "moimort", "froid", w = 3 },
    { "快喝，不然要加沙了！", "sable", nil, "rire", w = 3 }, { "剛打完架，這杯特別好喝！", "aprescombat", nil, nil, w = 2 },
    { "敬我重出江湖！", "revenant", nil, "rire", w = 2 },
})
add("jovial", "battle", "speech", {
    { "先滑倒的人請喝酒！", "pluie", nil, "rire", w = 3 }, { "我比較想打雪仗啦！", "neige", nil, "rire", w = 3 }, { "嘴巴閉緊，跟緊別走散！", "sable", nil, nil, w = 3 },
    { "我的盾牌缺個新凹痕！", "bouclier", nil, "rire" }, { "我的錘子最愛認識新朋友！", "masse", nil, "rire" }, { "我的斧頭手癢啦！", "hache", nil, "rire" },
    { "這次我盡量別死！", "revenant", nil, "rire", w = 2 }, { "熱身完畢，再來！", "aprescombat", nil, nil, w = 2 },
})
add("jovial", "victory", "speech", {
    { "收拾善後就交給雨啦！", "pluie", nil, "rire", w = 3 }, { "打完了，誰要堆雪人？", "neige", nil, "rire", w = 3 }, { "贏了！慶功宴不要加沙！", "sable", nil, "rire", w = 3 },
    { "看，這次我還站著耶！", "revenant", nil, "rire", w = 2 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！下雨天的恩情算雙倍！", "pluie", nil, "rire", w = 3 }, { "謝啦！心裡暖到雪都要融了！", "neige", "moimort", "chaud", w = 3 },
    { "謝謝！我這趟回來值得了！", "revenant", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "找得到乾的地方就待著吧！", "pluie", nil, "rire", w = 3 }, { "鼻子要顧好，別凍掉了喔！", "neige", "mort", "rire", w = 3 }, { "回去記得把靴子倒一倒！", "sable", "tauren", "rire", w = 3 },
    { "這回走路我會看腳下！", "revenant", nil, "rire", w = 2 },
})

---------------------------------------------------------------- 粗豪：再添幾句
add("rustre", MEET, "speech", {
    { "靴子裡都能養魚了。", "pluie bottes", "moitauren", "rire", w = 3 }, { "鼻涕都快結成冰柱了。", "neige", "moimort", "rire froid", w = 3 },
    { "手套裡全是沙，癢死。", "sable gants", nil, nil, w = 3 }, { "打到一半腰帶差點鬆掉。", "aprescombat ceinture", nil, "rire", w = 2 },
    { "躺了一回，腰更痠了。", "revenant", "moimort", nil, w = 2 },
})
add("rustre", "toast", "speech", {
    { "快喝，杯裡要變雨水了。", "pluie", "auberge", "rire", w = 3 }, { "再不喝，酒要結冰了。", "neige", nil, "rire", w = 3 },
})
add("rustre", "victory", "speech", {
    { "打完還活著，淋點雨算什麼。", "pluie aprescombat", "moimort", w = 3 },
})
add("rustre", "farewell", "speech", {
    { "我去找地方把自己擰乾。", "pluie", nil, "rire", w = 3 }, { "我得回去暖暖這把老骨頭。", "neige", "moimort", "froid", w = 3 },
    { "先走，沙子吃夠了。", "sable", nil, nil, w = 3 }, { "我得找張床癱一下。", "aprescombat", "moimort", nil, w = 2 },
})

---------------------------------------------------------------- 高雅：再添幾句
add("noble", MEET, "speech", {
    { "這身斗篷怕是擰得出水來了。", "pluie cape", nil, nil, w = 3 }, { "落雪沾衣，倒添了幾分詩意。", "neige", nil, nil, w = 3 },
    { "滿面風塵，讓您見笑了。", "sable", nil, nil, w = 3 }, { "方才刀光劍影，此刻得見故人，甚慰。", "aprescombat connu", nil, nil, w = 2 },
    { "此身重返塵世，還望您多指教。", "revenant inconnu", "moimort", nil, w = 2 },
})
add("noble", "toast", "speech", {
    { "願杯中只有酒，沒有雨。", "pluie", "auberge", nil, w = 3 }, { "願此酒勝過漫天風雪。", "neige", nil, nil, w = 3 },
})
add("noble", "battle", "speech", {
    { "雨天路滑，請穩住腳步。", "pluie", nil, nil, w = 3 }, { "雪地之上，且讓我們步步為營。", "neige", nil, nil, w = 3 },
})
add("noble", "victory", "speech", {
    { "勝負已分，也該避避雨了。", "pluie", nil, nil, w = 3 }, { "此戰已畢，且尋爐火暖身。", "neige", "moimort", "froid", w = 3 },
    { "能活著見證此勝，足矣。", "revenant", "moimort", w = 2 },
})
add("noble", "thanks", "speech", {
    { "風沙之中仍不忘援手，多謝。", "sable", nil, nil, w = 3 }, { "方才承蒙關照，在此謝過。", "aprescombat", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "雨勢未歇，請恕我先行一步。", "pluie", nil, nil, w = 3 }, { "風雪漸緊，就此別過。", "neige", nil, nil, w = 3 },
    { "一戰方罷，容我先去歇息。", "aprescombat", nil, nil, w = 2 },
})
add("noble", "farewell", "acts", {
    { "撩起斗篷向{cible}施禮作別", "cape", "monte", "main corps" },
})

---------------------------------------------------------------- 神秘：再添幾句
add("mysterious", MEET, "acts", {
    { "抖去斗篷上的水珠後瞥向{cible}", "pluie cape", nil, "main yeux", weak = true, w = 3 },
    { "拍去手套上的沙粒再望向{cible}", "sable gants", nil, "main yeux", weak = true, w = 3 },
})
add("mysterious", MEET, "speech", {
    { "雨天來的客人，多半有故事。", "pluie", "inconnu", nil, w = 3 }, { "雪下得越久，藏得越深。", "neige", nil, nil, w = 3 },
    { "風沙裡看到的臉，別太相信。", "sable", nil, nil, w = 3 }, { "劍還是熱的。別問。", "aprescombat epee", nil, nil, w = 2 },
    { "有些門，回來時關不緊。", "revenant", nil, "deuil", w = 2 },
})
add("mysterious", "toast", "speech", {
    { "敬這一戰。沒人會記得的那種。", "aprescombat", nil, nil, w = 2 }, { "喝吧。雨水可不會保守秘密。", "pluie", nil, nil, w = 3 },
    { "酒能暖身，雪能藏話。", "neige", "moimort", "froid", w = 3 },
})
add("mysterious", "battle", "speech", {
    { "劍上的餘溫還沒散。正好。", "aprescombat epee", nil, nil, w = 2 }, { "雨幕是最好的斗篷。", "pluie", nil, nil, w = 3 },
})
add("mysterious", "victory", "speech", {
    { "結束了。雨會收拾剩下的。", "pluie", nil, "deuil", w = 3 }, { "再下一會兒雪，就像沒打過。", "neige", nil, nil, w = 3 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。這份人情，雨沖不掉。", "pluie", nil, nil, w = 3 },
})
add("mysterious", "farewell", "speech", {
    { "雪停之前，我就走遠了。", "neige", nil, nil, w = 3 }, { "該走了。此地不宜久留。", "aprescombat", nil, nil, w = 2 },
})

---------------------------------------------------------------- 開朗：再添幾句
add("jovial", MEET, "speech", {
    { "我的靴子在唱歌，咕啾咕啾的！", "pluie bottes", "moitauren", "rire", w = 3 }, { "雪花一直親我，我好受歡迎！", "neige", nil, "rire", w = 3 },
    { "呸呸！今天的沙子偏鹹耶。", "sable", nil, "rire", w = 3 }, { "打完架肚子好餓喔！", "aprescombat", "moimort", nil, w = 2 },
    { "我回來啦！有沒有人想我？", "revenant", "inconnu", nil, w = 2 },
})
add("jovial", "toast", "speech", {
    { "先乾了，免得被雨偷喝！", "pluie", "auberge", "rire", w = 3 }, { "敬雪人！雖然他不能喝。", "neige", nil, "rire", w = 3 },
})
add("jovial", "victory", "speech", {
    { "打贏了，順便洗了個澡！", "pluie aprescombat", nil, "rire", w = 3 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！剛打完就有你，好貼心！", "aprescombat", nil, nil, w = 2 },
})
add("jovial", "farewell", "speech", {
    { "我先閃去躲雨啦！", "pluie", nil, nil, w = 3 }, { "再不走，我就變雪人啦！", "neige", nil, "rire", w = 3 },
    { "打累了，我去找枕頭啦！", "aprescombat", "moimort", nil, w = 2 },
})

---------------------------------------------------------------- 神情舉止：多幾種，免得老是同一句
add("rustre", ALL, "manners", {
    { "拍著衣服抖出一堆沙", "sable", nil, "main", w = 3 }, { "活動著剛撿回來的筋骨", "revenant", nil, "corps", w = 2 },
})
add("noble", ALL, "manners", {
    { "撢了撢衣上的沙塵", "sable", nil, "main", w = 3 }, { "深深感受著重返人世的滋味", "revenant", "moimort", "mine cri rire", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "在風沙裡瞇起雙眼", "sable", nil, "yeux", w = 3 }, { "像還聽著另一邊的聲音", "revenant", nil, "tete", w = 2 },
})
add("jovial", ALL, "manners", {
    { "摸摸自己確認沒少零件", "revenant", nil, "main", w = 2 }, { "抖得滿身沙子直掉", "sable", nil, "corps", w = 3 },
})
add("noble", ALL, "manners", {
    { "為仍能站在此處而心懷感念", "revenant", nil, "mine cri rire", w = 2 },
})
add("jovial", ALL, "manners", {
    { "捏了捏自己的臉確認不是做夢", "revenant", nil, "main", w = 2 }, { "一副賺到了的表情", "revenant", nil, "mine", w = 2 },
    { "活蹦亂跳得不像剛躺過", "revenant", "moimort moitauren", "corps", w = 2 },
})

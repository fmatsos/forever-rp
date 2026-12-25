local _, FRP = ...

-- Traditional Chinese (zhTW), written in the language for Taiwanese players: dev/LANGUAGES.md.
-- A line reads "<name>[manner，]act[，voiced manner]：「speech」". Acts and manners are predicates of the character, no subject.
-- Address: noble 您, the three other tones 你. Voices are shared by the four tones: no pronoun of address there unless the
-- tone is excluded or asked for.

local P, V = {}, {}

---------------------------------------------------------------- Rough: plain-spoken, 你

P.rough = {
acts = {
    { "併起兩指在額邊朝{target}一揮", nil, "present", "hand" },
    { "朝{target}點了下頭", nil, nil, "head" },
    { "朝{target}揚了揚下巴", nil, nil, "head" },
    { "對著{target}含糊地咕噥一聲", nil, nil, "voice", mute = true },
   
    { "在{target}面前停下腳步", nil, "mounted", "body", weak = true },
    { "大剌剌地往{target}面前一站", nil, "mounted npc", "body", weak = true },
    { "晃到{target}身邊放慢了腳步", nil, "inn mounted npc", "body", weak = true },
    { "往{target}肩上拍了一把", "known", "mounted outofreach npc", "hand contact body" },
    { "朝{target}大手一揮", nil, "present", "hand" },
    { "在褲腿上抹抹手再伸向{target}", nil, "mounted npc", "hand contact" },
    { "把{target}從頭到腳打量了一遍", "stranger", "npc", "eyes", weak = true },
    { "叉著腰瞧著{target}", nil, "mounted", "hand eyes", weak = true },
    { "坐在鞍上朝{target}點了下頭", "mounted", nil, "head", w = 2 },
    { "敲敲桌面招呼{target}", "inn", "mounted npc", "hand", w = 2 },
    { "把手肘往{target}的櫃檯上一擱", "counter", "mounted", "body hand", weak = true, w = 2 },
    { "站在一旁等{target}放下鐵鎚", "smith", "mounted", "eyes", weak = true, w = 2 },
    { "朝{target}豎起拇指咧嘴一笑", "companion", "npc", "hand face", w = 2 },
},
manners = {
    { "板著一張臉", nil, "companion", "face" }, { "咧嘴一笑", nil, nil, "face" }, { "一臉嫌麻煩的樣子", nil, "companion present", "face" },
    { "雙臂抱胸", nil, nil, "hand" }, { "揉了揉鼻子", nil, nil, "hand" }, { "瞇起眼睛", "stranger", nil, "eyes" },
    { "掩不住滿臉高興", "companion", nil, "face", w = 2 }, { "呵出一口白氣", "cold", "selfundead", "cold", w = 2 },
    { "抹了把汗", "hot", "selfundead", "hand hot", w = 2 }, { "硬吞下一個呵欠", "morning", "selfundead", "voice", w = 2 },
    { "搔了搔鬍子", "beard", nil, "hand", w = 2 }, { "揉著惺忪睡眼", "night", nil, "hand eyes", w = 2 },
    { "拍掉手上的煤灰", "smithing", nil, "hand craft", w = 2 }, { "鬆了鬆肩膀", nil, "mounted", "body" },
    { "粗聲粗氣地說", nil, nil, "voice", voiced = true },
    { "乾脆地說", nil, nil, "voice", voiced = true },
    { "扯開嗓門喊道", nil, "selftauren selfundead", "voice", voiced = true, loud = true },
},
speech = {
    { "喂，混得怎樣啊？" }, { "{salutation}。行了，客套話就這樣。", nil, "present" }, { "喲，還活著啊。", "known", "npc undead" },
    { "生面孔喔。從哪裡來的？", "stranger", "npc" }, { "迷路啦？一看就知道。", "stranger outdoors", "npc" },
    { "杵在這裡發什麼呆？", nil, "npc" }, { "氣色不錯嘛。", "known", "npc undead" }, { "又是你。這孽緣還真夠韌。", "known" },
    { "沒出什麼事吧？有事就講。", "known" }, { "來得好！坐啦，坐。", "companion inn", "npc mounted", nil, w = 2 },
    { "看到你這張臉，整個人都活過來了。", "companion", "selfundead" }, { "最近又跑去哪裡野了？", "known", "npc" },
    { "皮繃緊點，這地方可不好混。", "grim", nil, nil, w = 2 }, { "冷死了，骨頭都要結冰了。", "cold", nil, "cold", w = 2 },
    { "熱成這樣，喉嚨快冒煙了。", "hot", nil, "hot", w = 2 }, { "三更半夜的，別一個人亂晃。", "night outdoors", "npc", nil, w = 2 },
    { "起得真早嘛。", "morning", "npc" }, { "天都黑了，該去喝一杯啦。", "evening", "npc inn", nil, w = 2 },
    { "沒別的事，路過吭一聲。" }, { "缺什麼就喊一聲。", nil, "npc" }, { "今天手氣怎樣？" }, { "別客氣，我又不咬人。" },
    { "沒見過你，架勢倒是挺足。", "short stranger", "selfshort npc" }, { "脖子痠死了，蹲下來講話啦。", "tall selfshort", "npc mounted", nil, w = 2 },
    { "矮人跟矮人，講話就是爽快。", "dwarf selfdwarf", nil, nil, w = 2 }, { "地精啊？有什麼新玩意沒有？", "gnome", "selfgnome npc", nil, w = 2 },
    { "精靈啊？稀客稀客。", "elf stranger", "selfelf npc", nil, w = 2 }, { "好結實的身板，力氣肯定不小。", "tauren", "selftauren npc", nil, w = 2 },
    { "法師？別拿我練法術。", "mage", "npc", nil, w = 2 }, { "叫你的惡魔離我遠一點。", "warlock", "npc", nil, w = 2 },
    { "你那頭野獸不咬人吧？", "hunter", "npc", nil, w = 2 }, { "手放在我看得到的地方，老實點。", "rogue", "npc", nil, w = 2 },
    { "這身鐵皮亮得刺眼。", "armored", "npc" }, { "哪天掛彩了，我第一個找你。", "healer", "npc", nil, w = 2 },
    { "一看就是菜鳥，自己當心。", "younger", "npc companion known", nil, w = 2 }, { "你這資歷，改天得跟你請教請教。", "seasoned", "npc", nil, w = 2 },
    { "自己人，可別裝作不認識。", "guild", nil, nil, w = 2 },
    { "我，{me}。記牢了。", "present" }, { "叫我{me}就行，省事。", "present" }, { "{me}。多的就不說了。", "present" },
    { "{me}。你呢？", "present stranger" }, { "名字是{me}，別給我叫錯。", "present" }, { "我叫{me}，幸不幸會隨你。", "present" },
    { "生意還過得去吧？", "npc counter", nil }, { "最近有啥新鮮事？", "npc" }, { "喂，耽擱你一下。", "npc" }, { "我又來啦。想我沒？", "npc liked", nil, nil, w = 2 },
    { "忙你的，我不急。", "npc" }, { "這裡還是老樣子嘛。", "npc liked" }, { "問你件事，可以吧？", "npc" },
    { "忙成這副德性啊。", "npc" }, { "辛苦啦。", "npc" },
    { "麥酒一杯，泡沫少一點。", "innkeeper", nil, nil, w = 2 }, { "還有空房嗎？我得瞇一下。", "innkeeper", nil, nil, w = 2 },
    { "幫我瞧瞧這吃飯的傢伙。", "smith", nil, nil, w = 2 }, { "先講好，別坑我。", "merchant", nil, nil, w = 2 },
    { "有沒有看到什麼可疑的傢伙？", "guard", nil, nil, w = 2 }, { "幫我顧一下坐騎，手腳輕點。", "stables", nil, nil, w = 2 },
    { "教我兩招，我挨得住。", "trainer", nil, nil, w = 2 }, { "魚有上鉤嗎？", "fisher", nil, nil, w = 2 },
    { "我寄的家當都還在吧？", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "一把摟住{target}", nil, "mounted outofreach", "hand contact" }, { "用肩膀撞了{target}一下", nil, "mounted outofreach short", "body contact", weak = true },
    { "往{target}背上重重一拍", nil, "mounted outofreach", "hand contact" }, { "一認出{target}就樂得嘿了一聲", nil, nil, "voice", mute = true },
    { "張開雙臂朝{target}走去", nil, "mounted", "body hand" }, { "認出是{target}後點了點頭", nil, nil, "head", weak = true },
    { "朝{target}招手叫人過來", nil, nil, "hand", weak = true }, { "把{target}的手握得嘎嘎作響", nil, "mounted", "hand contact" },
    { "替{target}拖來一張椅子", "inn", "mounted", "hand", w = 2 }, { "一看見{target}就扯住韁繩", "mounted", nil, "body", weak = true, w = 2 },
},
manners = {
    { "一臉藏不住的高興", nil, nil, "face" }, { "嘴角一歪", nil, nil, "face" }, { "連力道都不收", nil, nil, "body", after = "contact" },
    { "吸了吸鼻子", nil, nil, "voice" }, { "上下打量個夠", nil, nil, "eyes" },
},
speech = {
    { "總算回來啦！" }, { "還沒掛啊？", nil, "undead" }, { "怎麼拖到現在才來？" }, { "害我白擔心一場。" }, { "又看到你這張臉，真好。" },
    { "大人物總算駕到了。" }, { "就知道你會回來，早該下注的。" }, { "沒有你，悶得快發霉了。" }, { "上次我們聊到哪裡？" }, { "一點都沒變，真可惜。" },
    { "來，招了吧，這回又揍了誰？" }, { "坐下啦，看你累得跟狗一樣。", "inn", "mounted", nil, w = 2 },
    { "又見面啦，咱們視線剛好對齊。", "short", "selfshort", nil, w = 2 }, { "你是不是又長高了？脖子好痠。", "tall selfshort", nil, nil, w = 2 },
    { "你那惡魔還沒把你吞了啊？", "warlock", nil, nil, w = 2 }, { "你那隻小傢伙還好吧？", "hunter", nil, nil, w = 2 },
    { "錢袋先還來，再給你抱。", "rogue", nil, nil, w = 2 }, { "族裡的人還在問起你呢。", "dwarf selfdwarf", nil, nil, w = 2 },
    { "過來過來，有件事非講給你聽。" }, { "少了你吹牛，耳根子都生鏽了。" }, { "這陣子死到哪裡去了？" },
    { "你的位子一直給你留著。" }, { "沒人陪著發牢騷，難受得很。" }, { "就知道你命硬。", nil, "undead" },
} },
toast = {
acts = {
    { "拿酒杯往{target}杯上鏘地一撞", nil, "mounted", "hand mug" }, { "朝{target}高高舉起酒杯", nil, nil, "hand mug" }, { "朝{target}晃了晃手裡的酒壺", nil, nil, "hand mug" },
    { "把一杯酒推到{target}面前", "inn", "mounted", "hand mug", w = 2 }, { "跟{target}碰了個杯", nil, "mounted", "hand mug" },
    { "敬了{target}一杯後仰頭喝乾", nil, nil, "hand mug voice drunk", mute = true }, { "替{target}斟滿酒後舉杯相邀", nil, "mounted", "hand mug" },
    { "把酒囊遞給{target}", nil, "inn", "hand mug" }, { "拿杯底敲著桌子給{target}助興", "inn", "mounted", "hand mug" },
},
manners = {
    { "一滴都沒灑", nil, nil, "body" }, { "打出一聲響亮的嗝", nil, nil, "voice" }, { "拿袖子抹了抹嘴", nil, nil, "face hand" },
    { "灑得到處都是", "inn", nil, "body" }, { "半點規矩也不講", nil, nil, "face" },
},
speech = {
    { "乾啦！" }, { "喝，喝了就舒坦了。" }, { "不准剩，一口乾掉！" }, { "敬先走一步的弟兄。" }, { "敬這把還撐得住的老骨頭！" },
    { "喉嚨燒得起來的才是好酒。" }, { "先喝再說。" }, { "下一杯算你的。" }, { "敬打完架還爬得回來的傢伙！" },
    { "看你渴得很，拿去。" }, { "喝慢點，你還嫩著呢。", "younger" }, { "會喝酒的來了。", "dwarf", nil, nil, w = 2 },
    { "看看精靈扛不扛得住麥酒！", "elf", "selfelf", nil, w = 2 }, { "地精的酒量，今天讓我開開眼！", "gnome", "selfgnome", nil, w = 2 },
    { "別對我的酒施法。", "mage", nil, nil, w = 2 }, { "天寒地凍，就靠這一味。", "cold", nil, "cold", w = 2 },
    { "熱成這樣，誰推得掉這杯？", "hot", nil, "hot", w = 2 }, { "最後一杯。好啦，倒數第二杯。", "night" }, { "敬我們公會的旗子！", "guild", nil, nil, w = 2 },
    { "一杯敬你，一杯敬我。" }, { "喝光它，我再倒。" }, { "敬腳下走過的路。" }, { "敬有借有還的好朋友。" },
    { "敬屋頂、爐火和酒桶！", "inn" }, { "明天的事明天再愁。" }, { "但願喉嚨永遠不乾！" }, { "先倒下的算輸。", "inn" },
    { "不喝？那我替你喝。" }, { "趁還有口氣，喝！", nil, "selfundead" },
} },
battle = {
acts = {
    { "在{target}身旁把指節扳得喀喀響", nil, nil, "hand" }, { "用手肘頂了頂{target}", nil, "mounted outofreach", "body contact", weak = true },
    { "在{target}身旁掂了掂手裡的武器", "weapon", nil, "hand" }, { "往{target}身邊一站", nil, "mounted", "body", weak = true },
    { "朝{target}使了個眼色", nil, nil, "eyes" }, { "朝{target}抬抬下巴指向前頭", nil, nil, "head", weak = true },
    { "捶了{target}肩頭一拳", nil, "mounted outofreach", "hand contact" }, { "朝{target}咧嘴一笑", nil, nil, "face", weak = true },
},
manners = {
    { "往掌心啐了口口水", nil, nil, "hand" }, { "扭了扭脖子", nil, nil, "head" }, { "盯著前方不放", nil, nil, "eyes face" },
    { "一臉躍躍欲試", nil, nil, "face" }, { "把護具束緊", nil, nil, "hand" },
},
speech = {
    { "跟緊了！" }, { "別給我死在這裡。", nil, "undead" }, { "背後有我。", nil, "short" }, { "上啊，讓他們吃點苦頭！" },
    { "腿軟的話現在講。" }, { "打完我請喝酒。" }, { "別逞英雄，聽到沒？" }, { "我左你右。" },
    { "準備好挨揍沒？我是說他們。" }, { "別把我那份也砍光了。" }, { "怕就站我後面。", nil, "seasoned tall" }, { "幹活了。" },
    { "咬緊牙關，挺住！" }, { "讓他們後悔爬出窩！" }, { "你盯著傷口，我盯著敵人。", "healer", nil, nil, w = 2 },
    { "法術瞄準點，別燒到我。", "mage", nil, nil, w = 2 }, { "你扛前面，我收尾。", "warrior", nil, nil, w = 2 },
    { "菜鳥別衝太前面。", "younger", nil, nil, w = 2 }, { "老手帶路，我跟著。", "seasoned", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "往{target}背上重重一拍", nil, "mounted outofreach", "hand contact" }, { "跟{target}一起高舉武器", "weapon", nil, "hand" },
    { "朝{target}豎起大拇指", nil, nil, "hand" }, { "喘著粗氣朝{target}點點頭", nil, "selfundead", "head voice" },
    { "一屁股坐下朝{target}招手", nil, "mounted", "body hand", weak = true }, { "朝{target}咧開嘴笑", nil, nil, "face" },
    { "上下檢查{target}有沒有少塊肉", nil, "undead", "eyes", weak = true }, { "把水袋拋給{target}", nil, nil, "hand mug", weak = true },
},
manners = {
    { "喘得像頭科多獸", nil, "selfundead", "body voice" }, { "抹了一把臉", nil, nil, "hand face" }, { "一臉暢快", nil, nil, "face" },
    { "甩了甩發麻的手臂", nil, nil, "hand body" },
},
speech = {
    { "痛快！" }, { "還喘氣吧？很好。", nil, "undead" }, { "打得不賴嘛。" }, { "就這點本事也敢來？" }, { "這筆帳算清了。" },
    { "指頭一根沒少吧？數數看。" }, { "我就說死不了。" }, { "剛才那一下，有你的！" }, { "收工，來喝！" }, { "躺一下不丟臉。" },
    { "下回手腳快一點。" }, { "活著就是賺到。", nil, "selfundead" }, { "跟你搭檔，不壞。" }, { "累歸累，爽也是真爽。" },
    { "治得好，我這條命算你的。", "healer", nil, nil, w = 2 }, { "你那幾下法術，夠勁！", "mage", nil, nil, w = 2 },
    { "嫩歸嫩，膽子不小。", "younger", nil, nil, w = 2 }, { "老手就是不一樣。", "seasoned", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "朝{target}重重點了個頭", nil, nil, "head" }, { "用拳頭碰了碰胸口向{target}致意", nil, nil, "hand body" },
    { "朝{target}抬了抬手", nil, nil, "hand", weak = true }, { "往{target}肩上拍了兩下", nil, "mounted outofreach npc", "hand contact" },
    { "朝{target}豎了豎拇指", nil, nil, "hand" }, { "紅著耳根向{target}彎了彎腰", nil, "mounted", "body" },
    { "朝{target}看了好一會兒", nil, nil, "eyes", weak = true }, { "在鞍上朝{target}揮了下手", "mounted", nil, "hand", weak = true, w = 2 },
},
manners = {
    { "搔著後腦勺", nil, nil, "hand head" }, { "彆彆扭扭地清了清喉嚨", nil, nil, "voice" }, { "難得正經起來", nil, nil, "face" },
    { "眼神飄向一旁", nil, nil, "eyes" },
},
speech = {
    { "謝啦。" }, { "這份情，我記下了。" }, { "算我欠你一次。" }, { "幫大忙了，真的。" }, { "改天請你喝兩杯。" },
    { "夠意思！" }, { "有事儘管喊我。" }, { "不太會講好聽話，反正，謝了。" }, { "你這人不錯。" }, { "這下子我可欠你一回了。" },
    { "欠的我一定還。" }, { "多虧有你。" }, { "夠朋友。" }, { "不跟你客套，謝就是謝。" },
    { "貨色實在，謝啦。", "merchant" }, { "好手藝，謝了。", "smith" }, { "吃飽睡足，謝啦。", "innkeeper" },
    { "受教了，師父。", "trainer" }, { "守得好，辛苦了。", "guard" },
} },
farewell = {
acts = {
    { "朝{target}揮揮手就走了", nil, "mounted", "hand gone", mute = true }, { "朝{target}一擺手轉身就走", nil, "mounted", "hand gone body", mute = true },
    { "朝{target}一點頭便上路", nil, nil, "head gone", mute = true }, { "朝{target}抬了抬下巴道別", nil, nil, "head" },
    { "拍了拍{target}的肩膀", nil, "mounted outofreach npc", "hand contact body", weak = true }, { "朝{target}舉手告辭", nil, nil, "hand" },
    { "臨走前回頭看了{target}一眼", nil, nil, "eyes head", weak = true }, { "朝{target}一扯韁繩掉轉方向", "mounted", nil, "hand", weak = true, w = 2 },
},
manners = {
    { "把行囊甩上肩", nil, "mounted", "body" }, { "伸了個懶腰", nil, "mounted", "body" },
    { "嘴裡哼著小調", nil, nil, "voice" },
},
speech = {
    { "走啦。" }, { "改天見。" }, { "別死啊。", nil, "undead" }, { "路上當心點。" }, { "下次輪你請。", nil, "npc" }, { "閃了，有事再喊。", nil, "npc" },
    { "後會有期啦。" }, { "別太想我。" }, { "自己保重，懶得收你的屍。", nil, "npc undead" }, { "改天再聊。" },
    { "晚上眼睛放亮點。", "night" }, { "趁時候還早，趕路去。", "morning outdoors" }, { "天熱，水囊灌滿再走。", "hot outdoors", "npc" },
    { "錢都讓你賺走了，走啦。", "merchant" }, { "爐火別熄啊。", "smith" }, { "床不錯，下回再來。", "innkeeper" },
    { "好好站你的崗。", "guard" }, { "練熟了再來找你。", "trainer" }, { "下次路過再來。", "npc" },
    { "保重啦，朋友。" },
} },
} }

---------------------------------------------------------------- Noble: grave and courteous, 您

P.noble = {
acts = {
    { "向{target}鄭重地點頭致意", nil, nil, "head" },
    { "手撫胸口向{target}致意", nil, nil, "hand body" },
    { "向{target}欠身行禮", nil, "mounted", "body" },
    { "向{target}舉手問安", nil, nil, "hand" },
    { "在{target}面前端正了站姿", nil, "mounted", "body", weak = true },
    { "側身讓路並向{target}頷首", nil, "mounted", "body head" },
    { "以目光向{target}致意", nil, nil, "eyes" },
    { "低聲向{target}道出祝禱", nil, nil, "voice", mute = true },
    { "從容地轉身面向{target}", nil, "mounted", "body", weak = true },
    { "緩步走到{target}面前", nil, "mounted", "body", weak = true },
    { "向{target}伸出手鄭重一握", nil, "mounted outofreach npc", "hand contact" },
    { "退後半步向{target}施禮", nil, "mounted", "body" },
    { "在鞍上向{target}頷首為禮", "mounted", nil, "head", w = 2 },
    { "起身迎向{target}", "inn", "mounted npc", "body", w = 2 },
    { "靜靜等候{target}忙完手邊的事", "counter", "mounted", "eyes", weak = true, w = 2 },
    { "作勢脫盔向{target}行禮", "selfpaladin helmet", nil, "hand head", w = 2 },
    { "屈膝與{target}平視", "short", "selfshort mounted", "body", weak = true, w = 2 },
},
manners = {
    { "不疾不徐", nil, nil, "face" }, { "神情肅穆", nil, "companion", "face" }, { "略顯拘謹", "stranger", nil, "face" },
    { "目光坦然", nil, "npc", "eyes" }, { "挺直了背脊", nil, "mounted", "body" }, { "面帶淺淺笑意", "known", nil, "face" },
    { "滿面欣喜", "companion", nil, "face", w = 2 }, { "攏了攏衣領", "cold", nil, "hand cold", w = 2 },
    { "輕拭額上汗珠", "hot", "selfundead", "hand hot", w = 2 }, { "強掩倦意", "evening", nil, "face" },
    { "輕輕擱下酒杯", "inn", nil, "hand mug", w = 2 }, { "撢去袖上的煤灰", "smithing", nil, "hand craft", w = 2 },
    { "鬆鬆挽著韁繩", "mounted", nil, "hand", w = 2 }, { "迎著晨光瞇起雙眼", "morning outdoors", nil, "eyes", w = 2 },
    { "理了理衣襟", nil, nil, "hand" },
    { "語氣溫和地說道", nil, nil, "voice", voiced = true, quiet = true },
    { "恭敬地說道", nil, nil, "voice", voiced = true, quiet = true },
    { "客氣地詢問", nil, nil, "voice", voiced = true, asks = true, quiet = true },
},
speech = {
    { "{salutation}。", nil, "present" }, { "{salutation}。但願沒有打擾到您。", nil, "present" }, { "願您平安順遂。", "outdoors", "npc" },
    { "可有我能效勞之處？", "stranger", "npc" }, { "您似乎正在尋路？", "stranger outdoors", "npc" }, { "幸會，不勝榮幸。", "stranger", "npc" },
    { "能再次見到您，真好。", "known" }, { "別來無恙？", "known" }, { "見您安好，我便放心了。", "companion" },
    { "想不到能在此遇見摯友。", "companion" }, { "請坐，我很想聽聽您的經歷。", "companion inn", "npc mounted", nil, w = 2 },
    { "同在一個屋簷下，也是緣分。", "inn", "npc", nil, w = 2 }, { "竟能在城中與您重逢。", "city known", "npc", nil, w = 2 },
    { "身在此地，還請您多加提防。", "grim", nil, nil, w = 2 }, { "天寒，請您保重身子。", "cold", nil, "cold", w = 2 },
    { "日頭毒辣，請莫忘了飲水。", "hot", nil, "hot", w = 2 }, { "夜已深了，請您當心。", "night outdoors", "npc", nil, w = 2 },
    { "願這個早晨為您帶來好運。", "morning", "npc" }, { "天色已晚，您辛苦了。", "evening" },
    { "特來向您問候。" }, { "願您前程光明。", nil, "npc" }, { "但願您諸事順遂。" },
    { "可否請教尊姓大名？", "stranger", "npc" }, { "幸會，堅毅的矮人朋友。", "dwarf", "selfdwarf npc", nil, w = 2 },
    { "久聞地精巧思過人。", "gnome", "selfgnome npc", nil, w = 2 }, { "謹向夜精靈的古老智慧致敬。", "elf", "selfelf npc", nil, w = 2 },
    { "謹向大地之母的子女致敬。", "tauren", "selftauren npc", nil, w = 2 }, { "得遇同胞，心裡踏實多了。", "samepeople", "npc", nil, w = 2 },
    { "願聖光常伴您左右。", "paladin", "npc", nil, w = 2 }, { "改日定要向您請教學問。", "mage", "npc", nil, w = 2 },
    { "幸會，自然之友。", "druid", "npc", nil, w = 2 }, { "您這身甲冑，令人安心。", "armored", "npc" },
    { "有您這位醫者在側，眾人有福了。", "healer", "npc", nil, w = 2 }, { "資歷尚淺便敢遠行，令人佩服。", "younger", "npc", nil, w = 2 },
    { "看得出您身經百戰。", "seasoned", "npc", nil, w = 2 }, { "同在一面旗幟下，實在有幸。", "guild", nil, nil, w = 2 },
    { "在下{me}。", "present" }, { "請喚我{me}。", "present" }, { "容我自我介紹，在下{me}。", "present" },
    { "我是{me}，很榮幸認識您。", "present" }, { "我的名字是{me}，還望您記得。", "present" }, { "在下{me}，敢問尊姓大名？", "present stranger" },
    { "願您生意興隆。", "merchant" }, { "可否耽擱您片刻？", "npc" }, { "百忙之中，打擾了。", "npc" },
    { "承蒙您一如既往地關照。", "npc liked", nil, nil, w = 2 }, { "可否向您打聽此地的消息？", "npc" }, { "您辛苦了。", "npc" },
    { "您的辛勞，我都看在眼裡。", "npc liked" }, { "若您得閒，想請您幫個忙。", "npc" },
    { "可否給我一間客房與一頓熱食？", "innkeeper", nil, nil, w = 2 }, { "能否請您看看我的裝備？", "smith", nil, nil, w = 2 },
    { "可否讓我看看貨品？", "merchant", nil, nil, w = 2 }, { "感謝您堅守崗位。", "guard", nil, nil, w = 2 },
    { "我的坐騎，可否託您照料？", "stables", nil, nil, w = 2 }, { "懇請您不吝指教。", "trainer", nil, nil, w = 2 },
    { "敢問今日漁獲如何？", "fisher", nil, nil, w = 2 }, { "我想清點寄存之物，有勞了。", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "熱切地擁抱{target}", nil, "mounted outofreach", "hand contact" }, { "以雙手握住{target}的手", nil, "mounted", "hand contact" },
    { "滿面春風地迎向{target}", nil, "mounted", "body face" }, { "手撫胸口迎接{target}", nil, nil, "hand body" },
    { "將手輕搭在{target}肩上", nil, "mounted outofreach", "hand contact", weak = true }, { "一認出{target}便停下腳步", nil, "mounted", "body eyes", weak = true },
    { "向{target}深深頷首", nil, nil, "head" }, { "請{target}在身旁就座", "inn", "mounted", "hand", weak = true, w = 2 },
    { "從鞍上傾身招呼{target}", "mounted", nil, "body", w = 2 },
},
manners = {
    { "感慨萬千", nil, nil, "face" }, { "眼裡盈滿笑意", nil, nil, "eyes face" }, { "如釋重負地舒了口氣", nil, nil, "voice" },
    { "凝望良久", nil, nil, "eyes" }, { "喜形於色", nil, nil, "face" },
},
speech = {
    { "您平安歸來了。" }, { "這些日子，我一直掛念著您。" }, { "我一直盼著重逢的這一天。" }, { "見您一切安好，甚慰。", nil, "undead" },
    { "這段時日您過得如何？" }, { "千金易得，故友難求。" }, { "我很想念您說的那些故事。" }, { "您的氣色很好。", nil, "undead" },
    { "我們的緣分，又續上了。" }, { "您的事情可還順利？" }, { "有您在側，心中踏實多了。" }, { "您的笑容一如往昔。" },
    { "還以為您不來了呢。" }, { "繞了一大圈，終究重逢。" }, { "您的席位，我一直留著。" },
    { "且飲一杯，敘敘別後之情。", "inn", nil, nil, w = 2 }, { "您那頭夥伴，想必依然忠心？", "hunter", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "向{target}高舉酒杯", nil, nil, "hand mug" }, { "與{target}輕輕碰杯", nil, "mounted", "hand mug" },
    { "起身為{target}舉杯", "inn", "mounted", "body hand mug", w = 2 }, { "朝{target}略傾酒杯致敬", nil, nil, "hand mug" },
    { "親手為{target}斟滿酒杯", nil, "mounted", "hand mug" }, { "祝{target}安康後一飲而盡", nil, "undead", "hand mug voice", mute = true },
    { "默默向{target}遞上一杯", nil, nil, "hand mug", mute = true }, { "手撫胸口向{target}舉杯", nil, nil, "hand mug body" },
},
manners = {
    { "神色莊重", nil, nil, "face" }, { "神態端莊", nil, nil, "body" }, { "溫和一笑", nil, nil, "face" }, { "閉目片刻", nil, nil, "eyes" },
   
},
speech = {
    { "敬您身體康健。" }, { "敬那些先行離去的人。" }, { "願彼此友誼長存。" }, { "謹以此杯，祝您平安。" },
    { "願好運常隨您的腳步。" }, { "敬所有勇者。" }, { "為今日的相逢乾杯。" }, { "敬故鄉盼著我們的人。" },
    { "請您賞臉飲下這杯。" }, { "願來日還能如此對飲。" }, { "敬我們守住的一切。" }, { "願榮耀照亮您的前路。" },
    { "敬重信守義的朋友。" }, { "敬我們旗幟的榮光！", "guild", nil, nil, w = 2 },
    { "請飲此杯，暖暖身子。", "cold", nil, "cold", w = 2 }, { "天熱，請您潤潤喉。", "hot", nil, "hot", w = 2 },
    { "趁長夜未盡，再飲一杯吧。", "night" }, { "願此間爐火長明。", "inn" },
} },
battle = {
acts = {
    { "在{target}身旁舉起武器致意", "weapon", nil, "hand" }, { "擋到{target}身前握緊武器", "weapon", "mounted seasoned", "hand body" },
    { "毅然向{target}點頭", nil, nil, "head" }, { "握拳抵胸望向{target}", nil, nil, "hand eyes", weak = true },
    { "用力按住{target}的肩頭", nil, "mounted outofreach", "hand contact", weak = true }, { "站到{target}身側", nil, "mounted", "body", weak = true },
    { "為{target}默唸一段禱詞", nil, nil, "voice", mute = true }, { "舉手向{target}示意時候到了", nil, nil, "hand" },
},
manners = {
    { "目光堅定", nil, nil, "eyes" }, { "調勻了氣息", nil, "selfundead", "body" }, { "神色凜然", nil, nil, "face" }, { "直視著敵陣", nil, nil, "eyes" },
},
speech = {
    { "我們一步也不退。" }, { "您的後背由我守護。", nil, "short" }, { "請鼓起勇氣。" }, { "並肩上吧。" },
    { "願勝利與我們同在。" }, { "您準備好了嗎？" }, { "請讓我打頭陣。", nil, "seasoned" }, { "堂堂正正地一戰吧。" },
    { "切莫輕身犯險。" }, { "務必一同歸來。" }, { "我信得過您。" }, { "莫忘了我們要守護的人。" },
    { "時候到了。" }, { "請退到我身後。", nil, "seasoned" }, { "療傷之事，有勞您了。", "healer", nil, nil, w = 2 },
    { "後方就仰仗您的法術了。", "mage", nil, nil, w = 2 }, { "請與我並肩擋住敵鋒。", "warrior", nil, nil, w = 2 },
    { "照平日所學去做便是。", "younger", nil, nil, w = 2 }, { "我聽候您的號令。", "seasoned", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "手撫胸口向{target}致敬", nil, nil, "hand body" }, { "收起兵刃向{target}頷首", "weapon", nil, "hand head" },
    { "緊緊握住{target}的手", nil, "mounted outofreach", "hand contact" }, { "仰望蒼穹後轉向{target}", nil, nil, "head eyes", weak = true },
    { "向{target}投以敬佩的目光", nil, nil, "eyes", weak = true }, { "細看{target}的臉色", nil, "undead", "eyes", weak = true },
    { "恭敬地向{target}遞上水袋", nil, nil, "hand mug", weak = true }, { "與{target}一同舉起兵刃", "weapon", nil, "hand" },
},
manners = {
    { "氣息未定", nil, "selfundead", "body" }, { "整了整衣甲", nil, nil, "hand" }, { "如釋重負", nil, nil, "face" }, { "閉上眼又緩緩睜開", nil, nil, "eyes" },
},
speech = {
    { "打得漂亮。" }, { "您平安無事就好。" }, { "有您同行，令人安心。" }, { "今日之勝，我當銘記。" },
    { "願逝者安息。" }, { "您可有受傷？" }, { "您的勇氣令人欽佩。" }, { "全賴上天眷顧。" },
    { "稍歇片刻再走吧。" }, { "此戰我畢生難忘。" }, { "這是眾人齊心之功。" }, { "總算度過難關了。" },
    { "您的身手當真凌厲。", "warrior", nil, nil, w = 2 }, { "幸有您妙手回春。", "healer", nil, nil, w = 2 },
    { "您的法術教人嘆服。", "mage", nil, nil, w = 2 }, { "初出茅廬便有此膽識，難得。", "younger", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "向{target}深深一鞠躬", nil, "mounted", "body" }, { "手撫胸口向{target}道謝", nil, nil, "hand body" },
    { "向{target}頷首致謝", nil, nil, "head" }, { "向{target}鄭重表達謝忱", nil, nil, "body" },
    { "以誠摯的目光望著{target}", nil, nil, "eyes", weak = true }, { "以雙手握住{target}的手致謝", nil, "mounted outofreach npc", "hand contact" },
    { "低頭向{target}致意", nil, nil, "head" }, { "在鞍上向{target}揚手致謝", "mounted", nil, "hand", w = 2 },
},
manners = {
    { "態度恭謹", nil, nil, "body" }, { "展露溫暖的笑容", nil, nil, "face" }, { "眼神懇切", nil, nil, "eyes" }, { "斟酌了一下字句", nil, nil, "voice" },
},
speech = {
    { "衷心感謝您。" }, { "此恩我不會忘記。" }, { "承蒙相助，獲益良多。" }, { "我欠您一份人情。" },
    { "他日定當報答。" }, { "感謝您的一番心意。" }, { "您的好意，我銘記於心。" }, { "若有需要，請儘管吩咐。" },
    { "真不知該如何謝您。" }, { "願您也得此福報。" }, { "您真是一位善心人。" }, { "承您大恩了。" },
    { "感謝您挑給我這般好貨。", "merchant" }, { "多謝您的好手藝。", "smith" }, { "承蒙款待。", "innkeeper" },
    { "您的教誨，我謹記在心。", "trainer" }, { "多虧您長年守護。", "guard" },
} },
farewell = {
acts = {
    { "向{target}行禮後告退", nil, "mounted", "body gone", mute = true }, { "向{target}揮手作別後啟程", nil, nil, "hand gone", mute = true },
    { "向{target}比了個祝福的手勢便離去", nil, nil, "hand gone", mute = true }, { "向{target}頷首道別", nil, nil, "head" },
    { "向{target}躬身辭行", nil, "mounted", "body" }, { "手撫胸口凝望{target}", nil, nil, "hand eyes", weak = true },
    { "依依不捨地握住{target}的手", nil, "mounted outofreach npc", "hand contact" }, { "臨行前回望{target}", nil, nil, "eyes head", weak = true },
},
manners = {
    { "面露不捨", nil, nil, "face" }, { "稍作遲疑", nil, nil, "body" }, { "把衣領理得整整齊齊", nil, nil, "hand" },
    { "目光柔和", nil, nil, "eyes" },
},
speech = {
    { "期待再會。" }, { "願您一路順風。" }, { "請多保重。" }, { "願好運指引著您。" },
    { "容我先行告辭。" }, { "再見之前，願您安好。" }, { "今日一晤，我會珍藏於心。" }, { "願清風助您前行。", "outdoors" },
    { "靜候您的佳音。", "companion", "npc" }, { "祝您一夜好眠。", "night" }, { "願您有美好的一天。", "morning" },
    { "祝您財源廣進。", "merchant" }, { "願爐火長旺。", "smith" }, { "感謝款待，就此別過。", "innkeeper" },
    { "願您值守平安。", "guard" }, { "改日再來向您討教。", "trainer" }, { "路過時定當再來拜訪。", "npc" },
    { "願您永遠行在聖光之中。", "paladin" },
} },
} }

---------------------------------------------------------------- Mysterious: hints, cool and brief, 你

P.mysterious = {
acts = {
    { "意味深長地向{target}點了點頭", nil, nil, "head" },
    { "從陰影裡凝視著{target}", nil, nil, "eyes head", weak = true },
    { "朝{target}在半空中劃了個記號", nil, nil, "hand" },
    { "緩緩向{target}攤開掌心", nil, nil, "hand" },
    { "向{target}露出若有似無的微笑", nil, nil, "face" },
    { "以只有{target}聽得見的聲音問候", nil, "outofreach mounted", "voice", mute = true },
    { "先瞧了瞧{target}腳邊的影子", "outdoors", "night", "eyes", weak = true },
    { "悄無聲息地來到{target}身旁", nil, "mounted", "body", weak = true },
    { "向{target}豎指唇邊後才點頭招呼", nil, "npc", "hand head" },
    { "彷彿久候多時般轉向{target}", nil, "mounted stranger", "body", weak = true },
    { "半闔著眼向{target}頷首", nil, nil, "head eyes" },
    { "撥弄著銅板瞥了{target}一眼", nil, nil, "hand eyes", weak = true },
    { "指尖輕點額角向{target}示意", nil, nil, "hand head", weak = true },
    { "從鞍上俯視著{target}", "mounted", nil, "eyes", weak = true, w = 2 },
    { "在昏暗角落朝{target}勾了勾手指", "inn", "mounted npc", "hand", weak = true, w = 2 },
    { "往{target}面前擱下一枚銅板", "counter", "mounted", "hand", weak = true, w = 2 },
    { "隔著火光望向{target}", "grim", nil, "eyes", weak = true, w = 2 },
},
manners = {
    { "神色莫測", nil, nil, "face" }, { "嘴角微微一勾", nil, nil, "face" }, { "左右張望了一下", nil, nil, "eyes head" },
    { "把臉偏向暗處", nil, nil, "head" }, { "沉默了半晌", nil, nil, "voice" }, { "瞇起雙眼", "stranger", nil, "eyes" },
    { "像是早已料到一般", "known", nil, "face" }, { "卸下幾分戒心", "companion", nil, "face", w = 2 },
    { "呵出一縷白霧", "cold", "selfundead", "cold", w = 2 }, { "躲著毒辣的太陽", "hot outdoors", "mounted", "body hot", w = 2 },
    { "身影半沒在夜色中", "night outdoors", nil, "body", w = 2 }, { "指間轉著一株乾草藥", "herbs", "mounted", "hand craft", w = 2 },
    { "搓了搓指尖", nil, nil, "hand" },
    { "壓低了聲音", nil, nil, "voice", voiced = true, quiet = true },
    { "幽幽吐出一句", nil, nil, "voice", voiced = true, quiet = true },
    { "意有所指地問道", nil, nil, "voice", voiced = true, asks = true },
},
speech = {
    { "{salutation}。風向變了。", nil, "present" }, { "你我相遇，未必是巧合。" }, { "這回，是我先看見你的。", "known", "npc" },
    { "生面孔。生面孔總帶著故事。", "stranger", "npc" }, { "你在找什麼？或是在躲什麼？", "stranger" },
    { "路有很多條，你偏走了這一條。", "outdoors", "npc" }, { "又見面了。命運的線打了結。", "known" },
    { "你看起來知道得比上次多。", "known", "npc" }, { "別來無恙。至少看起來如此。", "known" },
    { "難得有張能信的臉。", "companion" }, { "坐下吧，牆也有耳朵，小聲些。", "companion inn", "npc mounted", nil, w = 2 },
    { "有些話，只能對你說。", "companion" }, { "這裡的影子會聽人說話。", "grim", nil, nil, w = 2 },
    { "寒氣裡有別的東西。", "cold", nil, "cold", w = 2 }, { "熱浪裡看到的，別全信。", "hot", nil, "hot", w = 2 },
    { "夜裡趕路的人，多半有秘密。", "night outdoors", nil, nil, w = 2 }, { "清晨人少，藏得住不少事。", "morning outdoors", nil, nil, w = 2 },
    { "天色暗了，話也好說了。", "evening" },
    { "我只是路過。或許不是。" }, { "你什麼也沒看見，對吧？" }, { "時機到了，你自會明白。" }, { "留神身後。只是個忠告。" },
    { "個子小的人，看得見桌子底下的事。", "short", "selfshort npc" }, { "矮人的嘴，撬得開嗎？", "dwarf", "selfdwarf npc", nil, w = 2 },
    { "地精的腦袋裡，藏著不少機關吧。", "gnome", "selfgnome npc", nil, w = 2 }, { "精靈記得的事太多了。", "elf", "selfelf npc", nil, w = 2 },
    { "你的族人聽得見大地低語吧。", "tauren", "selftauren npc", nil, w = 2 }, { "死過一回的人，看得比較清楚。", "undead", "npc", nil, w = 2 },
    { "法術會留下痕跡，你的也是。", "mage", "npc", nil, w = 2 }, { "你身邊跟著不止一道影子。", "warlock", "npc", nil, w = 2 },
    { "腳步很輕。練過的吧？", "rogue", "npc", nil, w = 2 }, { "聖光照不到的地方，你去過嗎？", "paladin", "npc", nil, w = 2 },
    { "風裡的消息，你聽得懂嗎？", "shaman", "npc", nil, w = 2 }, { "你聽得見樹的低語吧。", "druid", "npc", nil, w = 2 },
    { "眼力還嫩著呢，小心別被騙了。", "younger", "npc known companion", nil, w = 2 }, { "你身上有很多往事的味道。", "seasoned", "npc", nil, w = 2 },
    { "同一面旗下，也有各自的秘密。", "guild", nil, nil, w = 2 },
    { "叫我{me}。知道這些就夠了。", "present" }, { "{me}。忘了也無妨。", "present" }, { "你可以喚我{me}。", "present" },
    { "{me}。至少今天是這個名字。", "present" }, { "名字是{me}。別隨便對人提起。", "present" }, { "{me}。你的名字，我或許早已知道。", "present stranger" },
    { "最近可有不尋常的客人？", "npc" }, { "你這裡聽得到不少風聲吧。", "npc" }, { "借一步說話。", "npc" }, { "你認得我。最好裝作不認得。", "npc liked", nil, nil, w = 2 },
    { "老地方，老面孔。這樣很好。", "npc liked" }, { "不急。我有的是耐心。", "npc" }, { "有件事，想向你打聽。", "npc" },
    { "你什麼都看在眼裡，對吧？", "npc" },
    { "一間角落的房，別問名字。", "innkeeper", nil, nil, w = 2 }, { "這東西經歷過什麼，別問。", "smith", nil, nil, w = 2 },
    { "有沒有不擺在檯面上的貨？", "merchant", nil, nil, w = 2 }, { "夜裡可曾聽見什麼動靜？", "guard", nil, nil, w = 2 },
    { "照看好牠，牠見過太多事。", "stables", nil, nil, w = 2 }, { "教我你沒教過別人的那一手。", "trainer", nil, nil, w = 2 },
    { "水底下，可有撈起過怪東西？", "fisher", nil, nil, w = 2 }, { "我寄存的東西，沒人問起吧？", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "伸手與{target}緊緊一握", nil, "mounted", "hand contact" }, { "難得地擁抱了{target}", nil, "mounted outofreach", "hand contact" },
    { "向{target}露出罕見的笑意", nil, nil, "face" }, { "朝{target}比了個舊日的暗號", nil, nil, "hand" },
    { "默默在{target}身旁站定", nil, "mounted", "body", weak = true }, { "一見{target}便挑起了眉", nil, nil, "eyes face", weak = true },
    { "朝{target}緩緩點頭", nil, nil, "head", weak = true }, { "用腳替{target}勾出一張椅子", "inn", "mounted", "body", w = 2 },
    { "勒住韁繩停在{target}身旁", "mounted", nil, "body", weak = true, w = 2 },
},
manners = {
    { "眼底掠過一絲暖意", nil, nil, "eyes" }, { "像是毫不意外", nil, nil, "face" }, { "環顧了一下四周", nil, nil, "head" },
    { "輕輕吐了口氣", nil, nil, "voice" },
},
speech = {
    { "你果然回來了。" }, { "我夢見過這一刻。" }, { "還活著。很好。", nil, "undead" }, { "消失這麼久，想必有故事。" }, { "你不在時，影子替你守著。如今人回來了。" },
    { "上回的話，還沒說完。" }, { "我一直替你留著一個秘密。" }, { "風早就告訴我了。" }, { "你變了。眼神變了。" }, { "別問我怎麼知道你會來。" },
    { "能讓我放下戒心的人不多。" }, { "走了那麼多路，我們又碰上了。" }, { "你欠我一個故事。" }, { "活著回來，比什麼都好。", nil, "undead" },
    { "想你？也許吧。" }, { "有件事只有你能聽。" },
    { "老位子。背靠牆的那張。", "inn", nil, nil, w = 2 }, { "你那個惡魔，還守著約定嗎？", "warlock", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "朝{target}無聲地舉杯", nil, nil, "hand mug" }, { "讓杯緣輕輕碰上{target}的杯子", nil, "mounted", "hand mug" },
    { "將一杯酒滑到{target}面前", "inn", "mounted", "hand mug", w = 2 }, { "隔著杯口望了{target}一眼", nil, nil, "mug eyes", weak = true },
    { "什麼也不問便替{target}斟酒", nil, "mounted", "hand mug" }, { "向{target}舉杯後一口飲盡", nil, nil, "hand mug voice", mute = true },
    { "把酒瓶默默遞給{target}", nil, nil, "hand mug" }, { "朝{target}晃了晃杯中殘酒", nil, nil, "hand mug", weak = true },
},
manners = {
    { "嘴角含著一抹笑", nil, nil, "face" }, { "若有所思", nil, nil, "eyes" }, { "先抿了抿唇", nil, nil, "face" },
    { "沉吟了一會兒", nil, nil, "body" },
},
speech = {
    { "敬不能說出口的事。" }, { "敬缺席的人。" }, { "喝吧，沒下毒。這次沒有。" }, { "敬黑夜，它守口如瓶。" },
    { "敬那些沒人知道的勝仗。" }, { "酒後的話，我當沒聽見。" }, { "願你的秘密比你長壽。", nil, "undead" }, { "敬下一次重逢，不論在何處。" },
    { "敬還看不清的明天。" }, { "這一杯，敬舊債。" }, { "別問敬誰，喝就是了。" }, { "敬命運，免得它記恨。" },
    { "敬影子，它從不離棄誰。" }, { "一杯忘憂，兩杯露餡。" }, { "杯底見真章。" },
    { "暖暖手吧，寒夜還長。", "cold", nil, "cold", w = 2 }, { "熱天喝酒，最容易說溜嘴。", "hot", nil, "hot", w = 2 },
    { "敬同一面旗下的沉默。", "guild", nil, nil, w = 2 },
} },
battle = {
acts = {
    { "在{target}身旁緩緩拔出武器", "weapon", nil, "hand" }, { "向{target}遞去一個眼神", nil, nil, "eyes" },
    { "在{target}身旁低聲唸誦", nil, nil, "voice", mute = true }, { "朝{target}比出噤聲的手勢", nil, nil, "hand", weak = true },
    { "與{target}背靠背站定", nil, "mounted outofreach short", "body contact" }, { "向{target}微微頷首", nil, nil, "head" },
    { "指了指前方讓{target}留意", nil, nil, "hand", weak = true }, { "悄悄移到{target}側翼", nil, "mounted", "body", weak = true },
},
manners = {
    { "眼神驟然一冷", nil, nil, "eyes" }, { "屏住了氣息", nil, "selfundead", "voice" }, { "面無表情", nil, nil, "face" }, { "側耳聽著風聲", nil, nil, "head" },
},
speech = {
    { "別出聲。" }, { "今天不是你的死期。大概。", nil, "undead" }, { "看清楚再動手。" }, { "暗處的動靜，我看著。" },
    { "倒下的不會是我們。" }, { "敵人不只眼前這些。" }, { "信我，就跟緊。" }, { "一擊就夠了。" },
    { "讓他們先露出破綻。" }, { "該了結了。" }, { "恐懼是好事，它讓人清醒。" }, { "後面有我。", nil, "seasoned" },
    { "記住退路在哪裡。" }, { "影子站在我們這邊。" }, { "你的傷藥與禱詞，備著吧。", "healer", nil, nil, w = 2 },
    { "法術留到最要緊的時候。", "mage", nil, nil, w = 2 }, { "別急著逞勇，新來的。", "younger", nil, nil, w = 2 },
    { "你見過的場面多，你先請。", "seasoned", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "拭淨兵刃後看向{target}", "weapon", nil, "hand eyes", weak = true }, { "向{target}緩緩點了點頭", nil, nil, "head" },
    { "默默查看{target}是否帶傷", nil, "undead", "eyes", weak = true }, { "在{target}身旁輕舉兵刃", "weapon", nil, "hand" },
    { "朝{target}露出淡淡笑意", nil, nil, "face" }, { "拍了拍{target}的手臂", nil, "mounted outofreach", "hand contact" },
    { "把水袋遞到{target}手邊", nil, nil, "hand mug", weak = true }, { "環顧四周後朝{target}一頷首", nil, nil, "head eyes" },
},
manners = {
    { "神情淡漠", nil, nil, "face" }, { "不動聲色地收勢", nil, nil, "body" }, { "望了望遠方", nil, nil, "eyes" }, { "長長吁出一口氣", nil, nil, "voice" },
},
speech = {
    { "結束了。暫時。" }, { "果然如我所料。" }, { "你藏了一手，我看見了。" }, { "塵埃落定。" },
    { "死者不會開口。這樣也好。", nil, "undead" }, { "活下來的人，才有故事可講。" }, { "走吧，血腥味會引來別的東西。" }, { "你比看上去難纏。" },
    { "命運今天放過了我們。" }, { "別高興得太早。" }, { "這筆帳，勾銷了。" }, { "你沒讓人失望。" },
    { "記住這一刻，然後忘掉它。" }, { "還有氣，就夠了。", nil, "undead" },
    { "你的手，救回的不只一條命。", "healer", nil, nil, w = 2 }, { "那道法術，不是誰都會的。", "mage", nil, nil, w = 2 },
    { "初生之犢，倒有幾分運氣。", "younger", nil, nil, w = 2 }, { "老手出手，果然乾淨俐落。", "seasoned", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "向{target}深深看了一眼", nil, nil, "eyes", weak = true }, { "手按心口向{target}頷首", nil, nil, "hand head" },
    { "朝{target}略一欠身", nil, "mounted", "body" }, { "向{target}緩緩點頭致謝", nil, nil, "head" },
    { "往{target}掌心塞了一枚舊銅板", nil, "mounted npc", "hand contact", weak = true }, { "對{target}比了個致謝的手勢", nil, nil, "hand" },
    { "朝{target}露出感激的微笑", nil, nil, "face" }, { "在鞍上向{target}略一頷首", "mounted", nil, "head", w = 2 },
},
manners = {
    { "沉吟片刻", nil, nil, "voice" }, { "罕見地神色柔和", nil, nil, "face" }, { "目光停留了片刻", nil, nil, "eyes" },
    { "把衣襟往身上一攏", nil, nil, "hand body" },
},
speech = {
    { "這份情，我不會忘。" }, { "暗處自有人記得你的好。" }, { "你我之間，又多了一份人情。" }, { "多謝。我很少說這兩個字。" },
    { "善意總會找到回家的路。" }, { "改日，我還你一個秘密。" }, { "記下了。" }, { "你不問緣由，很好。" },
    { "有朝一日，你會收到回禮。" }, { "欠你的，遲早奉還。" }, { "命運會記得這份情。" }, { "謝了。別聲張。" },
    { "你幫的比你知道的多。" }, { "難得有人肯費心。" },
    { "貨好，嘴也緊。謝了。", "merchant" }, { "好鐵能保命。謝了。", "smith" }, { "一夜無人打擾，多謝。", "innkeeper" },
    { "你教的，我不會外傳。", "trainer" }, { "有你守著，有人才能安睡。", "guard" },
} },
farewell = {
acts = {
    { "向{target}一點頭便隱入人群", "city", "mounted", "head gone", mute = true }, { "沒等{target}開口便轉身離去", nil, "mounted", "body gone", mute = true },
    { "朝{target}豎指唇邊後悄然離開", nil, "mounted", "hand gone", mute = true }, { "向{target}微微欠身作別", nil, "mounted", "body" },
    { "朝{target}劃了個護身的記號", nil, nil, "hand" }, { "臨走前深深望了{target}一眼", nil, nil, "eyes", weak = true },
    { "向{target}輕輕頷首道別", nil, nil, "head" }, { "掉轉坐騎時朝{target}一瞥", "mounted", nil, "eyes body", weak = true, w = 2 },
},
manners = {
    { "拉緊了衣領", nil, nil, "hand head" }, { "神色如常", nil, nil, "face" },
    { "欲言又止", nil, nil, "voice" },
},
speech = {
    { "我們還會再見。" }, { "路上別回頭。" }, { "就當沒遇見過我。" }, { "風起了，我該走了。", "outdoors" },
    { "保重。自有人看顧著你。" }, { "下回見面，或許是別的地方。" }, { "願黑夜掩護你。", "night" }, { "時候未到，先行一步。" },
    { "慢走。岔路多。" }, { "別忘了我說的話。" }, { "後會有期。我說有，就有。" }, { "你知道上哪裡找我。不，你不知道。", nil, "npc" },
    { "白天太亮，我不久留。", "morning" },
    { "今天的交易，不曾發生。", "merchant" }, { "讓爐火替你守著秘密。", "smith" }, { "房錢在桌上，別問去向。", "innkeeper" },
    { "眼睛放亮些，守衛。", "guard" }, { "下一課，改天再學。", "trainer" }, { "我該走了。替我留神風聲。", "npc" },
} },
} }

---------------------------------------------------------------- Jovial: jokes, laughs at oneself, 你

P.jovial = {
acts = {
    { "朝{target}用力揮了揮手", nil, "present", "hand" },
    { "笑瞇瞇地向{target}點頭", nil, nil, "head face" },
    { "蹦蹦跳跳地湊到{target}跟前", "selfshort", "mounted", "body", w = 2 },
    { "朝{target}誇張地行了個大禮", nil, "mounted", "body" },
    { "朝{target}擠了擠眼", nil, nil, "eyes" },
    { "向{target}露出燦爛的笑容", nil, nil, "face" },
    { "拍著胸脯向{target}打招呼", nil, nil, "hand body" },
    { "笑嘻嘻地擋在{target}前頭", nil, "mounted npc", "body face", weak = true },
    { "晃到{target}身邊探頭探腦", nil, "mounted", "body head", weak = true },
    { "熱情地向{target}伸出手", nil, "mounted npc outofreach", "hand contact" },
    { "高高舉起雙手向{target}打招呼", nil, nil, "hand" },
    { "吹著口哨向{target}走去", nil, "mounted", "body voice", weak = true },
    { "朝{target}比了個大拇指", "known", nil, "hand" },
    { "在鞍上朝{target}猛揮手", "mounted", nil, "hand", w = 2 },
    { "朝{target}招手邀來同桌", "inn", "mounted npc", "hand", weak = true, w = 2 },
    { "趴在{target}的櫃檯上", "counter", "mounted", "body", weak = true, w = 2 },
    { "踮起腳尖朝{target}揮手", "selfshort", "mounted", "hand body", w = 2 },
},
manners = {
    { "滿臉堆笑", nil, nil, "face" }, { "樂呵呵的", nil, nil, "face" }, { "眼睛一亮", nil, nil, "eyes" },
    { "嘴裡還哼著歌", nil, "present", "voice" }, { "差點被自己絆倒", nil, "mounted", "body" }, { "搓著雙手", nil, nil, "hand" },
    { "高興得直跺腳", "companion", "mounted", "body", w = 2 }, { "凍得直打哆嗦", "cold", nil, "cold body", w = 2 },
    { "熱得直搧風", "hot", nil, "hot hand", w = 2 }, { "打了個長長的呵欠", "morning", "selfundead", "voice", w = 2 },
    { "伸個懶腰舒展痠痛的身子", "evening", "mounted", "body", w = 2 }, { "捻著鬍子直笑", "beard", nil, "hand face", w = 2 },
    { "肚子咕嚕叫了一聲", "inn", nil, "belly", w = 2 }, { "身上還帶著魚腥味", "fishing", nil, "craft", w = 2 },
    { "興高采烈地嚷道", nil, "selftauren selfundead", "voice", voiced = true, loud = true },
    { "笑著說", nil, nil, "voice face", voiced = true },
    { "眨著眼問", nil, nil, "voice eyes", voiced = true, asks = true },
},
speech = {
    { "{salutation}！今天也活蹦亂跳的！", nil, "present selfundead" }, { "嗨嗨！看這邊！" }, { "唷，老朋友！還記得我吧？", "known", "npc" },
    { "新面孔！太好了，我的笑話又能講了。", "stranger", "npc" }, { "你好啊！我不咬人，通常啦。", "stranger", "npc" },
    { "迷路了嗎？太巧了，我也是。", "stranger outdoors", "npc" }, { "又碰面啦！是你跟蹤我，還是我跟蹤你？", "known" },
    { "最近好嗎？看你紅光滿面的。", "known", "npc undead" }, { "今天是個適合闖禍的好日子！" },
    { "哎呀，我最想見的人來了！", "companion" }, { "快坐快坐，這攤算我的……一半。", "companion inn", "npc mounted", nil, w = 2 },
    { "看到你，我連腳痠都忘了。", "companion", "mounted" }, { "這裡的酒不錯，我試了好幾輪。", "inn", "npc", nil, w = 2 },
    { "城裡真熱鬧，荷包也跟著發抖。", "city", "npc", nil, w = 2 }, { "這鬼地方，幸好碰到活人。", "grim", "undead", nil, w = 2 },
    { "冷得鼻子都要掉了！", "cold", "undead", "cold", w = 2 }, { "熱死啦，我快熟了！", "hot", nil, "hot", w = 2 },
    { "這麼晚還不睡？跟我一樣嘛。", "night", "npc", nil, w = 2 }, { "早啊！我大概只醒了一半。", "morning", "npc", nil, w = 2 },
    { "收工啦！雖然我也沒做什麼。", "evening", "npc" },
    { "沒什麼事，就是想打個招呼。" }, { "聊兩句嘛，不收錢。" }, { "有好玩的事記得叫我。" }, { "今天運氣不錯，遇到你了。" },
    { "嘿，走得真俐落，我差點跟不上！", "short", "selfshort npc" }, { "上面的空氣好嗎？", "tall selfshort", "npc", nil, w = 2 },
    { "矮人！快說你有帶酒。", "dwarf", "npc", nil, w = 2 }, { "地精朋友！拜託這次別爆炸。", "gnome", "selfgnome npc", nil, w = 2 },
    { "精靈耶！講段老故事來聽？不行喔？", "elf stranger", "selfelf npc", nil, w = 2 }, { "好大的個子，下雨借我躲一下。", "tauren", "selftauren npc", nil, w = 2 },
    { "食人妖朋友，今天也很有精神嘛！", "troll", "selftroll npc", nil, w = 2 }, { "法師大人，變個點心出來吧？", "mage", "npc", nil, w = 2 },
    { "你的惡魔會不會講笑話？", "warlock", "npc", nil, w = 2 }, { "你那夥伴真俊，借我摸一下？", "hunter", "npc", nil, w = 2 },
    { "我先摸一下錢袋。好，還在。", "rogue", "npc", nil, w = 2 }, { "有聖光照著，晚上省燈油啦。", "paladin", "npc", nil, w = 2 },
    { "治病的來了！我昨天那一跤還疼呢。", "healer", "npc", nil, w = 2 },
    { "穿這麼重，走路不累喔？", "armored", "npc" }, { "小老弟，有不懂的儘管問！", "younger man", "npc", nil, w = 2 },
    { "前輩好！請多關照啊。", "seasoned", "npc", nil, w = 2 }, { "自家人！快來讓我蹭一蹭好運。", "guild", nil, nil, w = 2 },
    { "我叫{me}，好記又好叫！", "present" }, { "{me}來也！掌聲可以省了。", "present" }, { "在下{me}，專長是迷路。", "present" },
    { "我是{me}。你呢？快說快說！", "present stranger" }, { "叫我{me}就好，叫錯了也沒關係。", "present" }, { "{me}！不是什麼大人物……暫時還不是。", "present" },
    { "老闆，生意興隆喔！", "merchant" }, { "有什麼八卦？快說給我聽。", "npc" }, { "打擾一下，一下就好，大概。", "npc" },
    { "我又來煩你啦！", "npc liked", nil, nil, w = 2 }, { "每次來都有賓至如歸的感覺。", "npc liked" }, { "今天心情如何呀？", "npc" },
    { "辛苦啦！記得喘口氣。", "npc" }, { "不趕不趕，我陪你聊。", "npc" },
    { "老闆！最便宜的那種好酒！", "innkeeper", nil, nil, w = 2 }, { "有軟一點的床嗎？我的腰在抗議。", "innkeeper", nil, nil, w = 2 },
    { "我的裝備又鬧脾氣了，嘿嘿。", "smith", nil, nil, w = 2 }, { "有沒有便宜又耐用的？", "merchant", nil, nil, w = 2 },
    { "站崗很悶吧？聽個笑話？", "guard", nil, nil, w = 2 }, { "我的坐騎就拜託你，牠挑食喔。", "stables", nil, nil, w = 2 },
    { "師父，今天能不能放水一點？", "trainer", nil, nil, w = 2 }, { "釣到大的沒？還是只釣到靴子？", "fisher", nil, nil, w = 2 },
    { "我的寶貝們沒有偷偷跑掉吧？", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "張開雙臂朝{target}撲過去", nil, "mounted outofreach", "hand contact body" }, { "一把抱住{target}轉了半圈", nil, "mounted outofreach selfshort tauren", "hand contact" },
    { "朝{target}直揮手", nil, nil, "hand" }, { "跟{target}響亮地擊了個掌", nil, "mounted outofreach", "hand contact" },
    { "一見{target}就笑開了花", nil, nil, "face" }, { "蹦到{target}面前", nil, "mounted", "body", weak = true },
    { "朝{target}大呼小叫地招手", nil, "selftauren selfundead", "hand voice", weak = true }, { "把{target}拉到桌邊坐下", "inn", "mounted outofreach", "hand contact", w = 2 },
    { "一瞧見{target}就跳下鞍", "mounted", nil, "body", weak = true, w = 2 },
},
manners = {
    { "笑得合不攏嘴", nil, nil, "face" }, { "兩眼發亮", nil, nil, "eyes" }, { "樂得手舞足蹈", nil, "mounted", "hand body" },
    { "扯開嗓門大喊", nil, "selftauren selfundead", "voice" },
},
speech = {
    { "你回來啦！想死你了！" }, { "稀客稀客！" }, { "我還以為你被龍叼走了。" }, { "快說，有沒有帶伴手禮？" },
    { "再不出現，我就要貼尋人啟事了。" }, { "看起來還是一樣帥，跟我差一點。", "man" }, { "氣勢還是那麼足，害我都緊張了。", "woman" },
    { "沒有你，笑話都沒人捧場。" }, { "來來來，從頭講給我聽！" }, { "四肢健全，很好很好。", nil, "undead" },
    { "今天非慶祝不可！" }, { "看你精神好得很，有什麼好事啊？", nil, "undead tauren" }, { "我就知道好事要上門了。" },
    { "你欠我的那頓飯，我可記著呢。" }, { "哈哈，活蹦亂跳的嘛！", nil, "undead" }, { "別跑，這次要聊個夠！" },
    { "老闆，拿兩個杯子來！", "inn", "npc", nil, w = 2 }, { "你的寵物還記得我嗎？", "hunter", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "朝{target}高舉酒杯晃了晃", nil, nil, "hand mug" }, { "跟{target}使勁碰杯", nil, "mounted", "hand mug" },
    { "站到椅子上向{target}敬酒", "inn", "mounted tall", "body mug", w = 2 }, { "替{target}把酒倒到快溢出來", nil, "mounted", "hand mug" },
    { "向{target}舉杯一飲而盡", nil, nil, "hand mug voice drunk", mute = true }, { "笑嘻嘻地把酒塞給{target}", nil, "mounted", "hand mug face" },
    { "舉著杯子朝{target}擠眼", nil, nil, "mug eyes", weak = true }, { "把酒囊拋給{target}", nil, "inn", "hand mug" },
},
manners = {
    { "灑了自己一身", nil, nil, "body" }, { "滿足地打了個嗝", nil, nil, "voice", after = "drunk" }, { "臉已經紅通通的", nil, "selfundead", "face" },
    { "清清喉嚨裝模作樣", nil, nil, "voice" }, { "唇邊沾著一圈白沫", nil, nil, "face" },
},
speech = {
    { "乾杯！" }, { "喝啦喝啦！" }, { "敬好天氣、壞天氣和沒天氣！" }, { "敬你，敬我，敬付帳的那位！" },
    { "杯子裡可不准養魚喔！" }, { "祝大家荷包滿滿！" }, { "敬還沒闖完的禍！" }, { "第一杯敬友情，第二杯敬膽量。" },
    { "喝完這杯，我唱歌給你聽。" }, { "敬我們這兩個大人物！" }, { "一口氣，不准偷倒！" }, { "敬明天的宿醉！" },
    { "有酒就喝，喝了再說！" }, { "敬跑得比敵人快的腿！" }, { "先乾為敬，你隨意，才怪。" },
    { "矮人請客？那我可不客氣啦！", "dwarf", "selfdwarf", nil, w = 2 }, { "地精朋友海量！失敬失敬！", "gnome", "selfgnome", nil, w = 2 },
    { "暖暖身子，不然要結冰了！", "cold", nil, "cold", w = 2 }, { "這麼熱，就該喝冰涼的！", "hot", nil, "hot", w = 2 },
    { "敬我們公會最會喝的！就是我。", "guild", nil, nil, w = 2 },
} },
battle = {
acts = {
    { "在{target}身旁興沖沖地揮舞武器", "weapon", nil, "hand" }, { "跟{target}擊掌打氣", nil, "mounted outofreach", "hand contact" },
    { "朝{target}擠眉弄眼", nil, nil, "eyes face", weak = true }, { "朝{target}比了個大拇指打氣", nil, nil, "hand" },
    { "在{target}身旁蹦來蹦去熱身", nil, "mounted", "body", weak = true }, { "朝{target}秀了秀手臂肌肉", nil, "mounted", "hand body", weak = true },
    { "向{target}咧嘴一笑", nil, nil, "face" }, { "鄭重其事地朝{target}點點頭", nil, nil, "head face" },
},
manners = {
    { "雙腿發抖還要逞強", nil, "mounted", "body" }, { "一臉興奮", nil, nil, "face" }, { "拍了拍自己的臉頰", nil, nil, "hand" },
    { "哼起自編的戰歌", nil, nil, "voice" },
},
speech = {
    { "衝啊！" }, { "打贏的請吃飯！" }, { "我負責帥氣，你負責打。" }, { "別怕，我也怕！" },
    { "要是我跑了，記得跟上。" }, { "看我的，看好喔！" }, { "加油加油！" }, { "輸的人洗碗！" },
    { "我的幸運襪子穿好了，上吧！", nil, "selftauren" }, { "讓他們見識見識！" }, { "受傷就喊，喊大聲一點。" }, { "打完再聊，別走喔！" },
    { "這次我絕對不睡著。" }, { "一、二、三，上！" }, { "醫生大人，我的小命交給你啦。", "healer", nil, nil, w = 2 },
    { "法師，來點大場面！", "mage", nil, nil, w = 2 }, { "你塊頭大，我躲你後面！", "tall selfshort", nil, nil, w = 2 },
    { "前輩，罩我一下！", "seasoned", nil, nil, w = 2 }, { "新來的，跟緊大哥我！", "younger", "selfwoman", nil, w = 2 },
} },
victory = {
acts = {
    { "跟{target}大力擊掌", nil, "mounted outofreach", "hand contact" }, { "朝{target}跳起得意的舞步", nil, "mounted", "body" },
    { "朝{target}高舉雙手歡呼", nil, nil, "hand voice" }, { "癱坐在地上朝{target}傻笑", nil, "mounted", "body face" },
    { "朝{target}豎起兩根大拇指", nil, nil, "hand" }, { "朝{target}誇張地鞠躬謝幕", nil, "mounted", "body" },
    { "繞著{target}看有沒有缺手缺腳", nil, "mounted undead", "eyes body", weak = true }, { "把水壺塞到{target}手裡", nil, nil, "hand mug", weak = true },
},
manners = {
    { "喘得話都講不清", nil, "selfundead", "voice" }, { "笑得肚子痛", nil, nil, "belly face" }, { "滿臉得意", nil, nil, "face" },
    { "抹著滿頭大汗", nil, "selfundead", "hand" },
},
speech = {
    { "贏啦！" }, { "看到沒？看到沒！" }, { "我就說我們很強吧！" }, { "剛剛那招，我練了很久。騙你的。" },
    { "活著真好，肚子還會餓。", nil, "selfundead" }, { "走走走，慶功去！" }, { "好險好險，腿都嚇軟了。" }, { "你太神啦！" },
    { "這件事我要吹一輩子。" }, { "下次讓敵人排好隊。" }, { "沒受傷吧？有的話別嚇我。" }, { "默契滿分！" },
    { "我閉著眼都能贏。剛才就閉了。" }, { "讓我喘口氣啦。", nil, "selfundead" },
    { "神醫！受我一拜！", "healer", nil, nil, w = 2 }, { "法師好猛，下次烤肉找你。", "mage", nil, nil, w = 2 },
    { "剛出道就這麼有膽，讚喔！", "younger", nil, nil, w = 2 }, { "老手果然不一樣！", "seasoned", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "朝{target}鞠了個差點摔倒的大躬", nil, "mounted", "body" }, { "雙手合十向{target}道謝", nil, nil, "hand" },
    { "笑嘻嘻地向{target}點頭道謝", nil, nil, "head face" }, { "朝{target}俏皮地眨了眨眼", nil, nil, "eyes", weak = true },
    { "握住{target}的手猛搖", nil, "mounted outofreach npc", "hand contact" }, { "拍著胸口朝{target}猛點頭", nil, nil, "hand body head", weak = true },
    { "向{target}豎起兩根大拇指", nil, nil, "hand" }, { "在鞍上向{target}揮手致謝", "mounted", nil, "hand", w = 2 },
},
manners = {
    { "眼眶泛淚", nil, "selfundead", "eyes" }, { "樂得嘴都歪了", nil, nil, "face" }, { "不好意思地搔搔頭", nil, nil, "hand head" },
    { "誇張地吸了吸鼻子", nil, nil, "voice" },
},
speech = {
    { "謝啦謝啦！" }, { "你真是我的救星！" }, { "大恩大德，請你喝一杯！" }, { "這份人情我記在小本子上。" },
    { "好人有好報喔！" }, { "太感動了，我都想唱歌了。" }, { "有你真好！" }, { "下次換我罩你。" },
    { "謝謝！我欠你一頓好的。" }, { "你人也太好了吧！" }, { "幫大忙啦！" }, { "以後你的事就是我的事。" },
    { "嘿嘿，謝啦，下回換我。" }, { "感恩喔！" },
    { "老闆實在，下次還找你！", "merchant" }, { "這手藝，神了！謝啦。", "smith" }, { "吃飽喝足，謝謝招待！", "innkeeper" },
    { "謝謝師父，我會偷偷練習。", "trainer" }, { "守衛大哥辛苦啦，謝啦！", "guard man" },
} },
farewell = {
acts = {
    { "一邊朝{target}猛揮手一邊倒退著走", nil, "mounted", "hand gone", mute = true }, { "朝{target}揮揮手一溜煙跑了", nil, "mounted npc", "hand gone", mute = true },
    { "笑著朝{target}揮手離去", nil, nil, "hand gone face", mute = true }, { "朝{target}行了個花俏的禮", nil, nil, "hand" },
    { "跟{target}擊掌道別", nil, "mounted outofreach npc", "hand contact" }, { "向{target}用力揮手道別", nil, nil, "hand" },
    { "回頭朝{target}扮了個鬼臉", nil, nil, "face head", weak = true }, { "在鞍上扭身向{target}道別", "mounted", nil, "body", w = 2 },
},
manners = {
    { "蹦蹦跳跳的", nil, "mounted", "body" }, { "吹起輕快的口哨", nil, nil, "voice" },
    { "揹起鼓鼓的行囊", nil, "mounted", "body" },
},
speech = {
    { "走啦走啦，下次見！" }, { "路上小心，別踩到陷阱！" }, { "要想我喔！" }, { "我走啦，不用哭。" },
    { "下次帶點心來找你。" }, { "後會有期，跑不掉的。" }, { "保重啊，吃飽睡好！" }, { "再會啦，好運黏著你！" },
    { "有空再聊，沒空也要聊。" }, { "一路順風，半路順酒！" }, { "好玩的事別先玩光喔。", nil, "npc" }, { "閃人啦！" },
    { "晚安，睡個好覺。", "night" }, { "今天才剛開始，衝啦！", "morning" },
    { "下次算我便宜點喔！", "merchant" }, { "下回裝備出毛病，還要麻煩你。", "smith" }, { "床很舒服，我差點不想走。", "innkeeper" },
    { "好好站崗，別打瞌睡喔！", "guard" }, { "師父保重，作業下次交。", "trainer" }, { "走囉，改天再來叨擾！", "npc" },
} },
} }

---------------------------------------------------------------- The voices of the peoples (shared by the four tones: no address, unless limited to a tone)

V.Dwarf = {
manners = {
    { "捋著鬍子", "beard", nil, "hand" }, { "拍了拍肚皮", nil, "noble", "hand belly" },
    { "扯著洪亮的嗓門說", nil, "mysterious", "voice", voiced = true, loud = true },
},
speech = {
    greet = { { "願爐火常旺！" }, { "以我的鬍子起誓，幸會啊！", "selfman" }, { "鐵爐堡向你問好啦！", nil, "noble" }, { "石頭夠硬，朋友夠真！" }, { "嘿！有麥酒的地方就有交情！" },
        { "願您腳下的岩石穩固。", "noble" } },
    present = { { "鐵爐堡的{me}是也！" }, { "{me}，石頭裡長大的。" }, { "我叫{me}，矮人一個。", nil, "noble" }, { "{me}，銅鬚的子民。" },
        { "記好啦，{me}，千杯不倒的那個。", nil, "noble" } },
    friend = { { "老夥伴！鬍子都等白啦！", "selfman" }, { "以鐵爐起誓，總算盼到啦！" }, { "這就是緣分，比秘銀還韌！" }, { "嗝！眼睛沒花吧，真是老朋友！", nil, "noble" },
        { "石頭會裂，交情不會。" } },
    toast = { { "敬鐵爐堡！" }, { "敬銅鬚一族！" }, { "乾啦！喝到爐火熄！", nil, "noble" }, { "敬麥酒、敬石頭、敬好交情！" }, { "嗝！再來一桶！", nil, "noble" } },
    battle = { { "為了卡茲莫丹！" }, { "讓斧頭講話吧！", "axe" }, { "像山一樣站穩！" }, { "鐵爐堡的子民不退半步！" }, { "敲碎他們的腦殼！", nil, "noble" } },
    victory = { { "哈哈！鐵打的就是耐用！", nil, "noble" }, { "這一仗夠配三桶酒！" }, { "祖先在上，贏啦！" }, { "打完收工，開桶！", nil, "noble" }, { "鬍子一根沒少！", "selfman" } },
    thanks = { { "矮人記恩，比石頭記得久。" }, { "這恩情，我刻在石頭上！", nil, "noble" }, { "以我的鬍子起誓，定當回報！", "selfman" }, { "哎唷，夠意思！", nil, "noble" }, { "鐵爐堡不忘這份情。" } },
    farewell = { { "爐火照著回家的路！" }, { "腳下踩穩，別撞到頭！", nil, "noble" }, { "下回酒館見！" }, { "願群山護佑一路。" }, { "別讓酒杯空著啊！" } },
},
}

V.Gnome = {
manners = {
    { "推了推護目鏡", nil, nil, "hand eyes" }, { "扳著手指盤算", nil, nil, "hand face" },
    { "連珠炮似地說道", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "幸會幸會！" }, { "齒輪順轉，天天順利！" }, { "嗨！根據計算，今天是好日子！" }, { "來個諾姆瑞根式的招呼！" }, { "很好！太好了！又認識一位！", "stranger" },
        { "願您的發條永遠上得飽滿。", "noble" } },
    present = { { "{me}，諾姆瑞根出身！" }, { "我是{me}，個子小，點子多！" }, { "{me}！名字短，好記！" }, { "敝人{me}，業餘發明家。" },
        { "{me}，不是小朋友，謝謝。", nil, "gnome dwarf noble" } },
    friend = { { "機率這麼低也碰得到！" }, { "太好了！我正缺個試驗夥伴！", nil, "noble" }, { "又見面啦！比一次就發動成功還開心！" }, { "零件少一個不打緊，朋友可不行。" },
        { "哇！真是好久好久好久不見！" } },
    toast = { { "敬諾姆瑞根！" }, { "敬不會爆炸的發明！" }, { "乾杯！杯子小，氣魄大！" }, { "敬扳手與靈感！" }, { "為了奪回家園！" } },
    battle = { { "啟動作戰程序！" }, { "為了諾姆瑞根！" }, { "勝算很高！大概六成！" }, { "個子小，目標也小！" }, { "螺絲鎖緊，上工！" } },
    victory = { { "實驗成功！" }, { "跟計算的分毫不差！差一點點啦。" }, { "完美運轉！" }, { "小個子大勝利！" }, { "記下來，記下來！這次沒爆炸！" } },
    thanks = { { "太感謝了！記在筆記本第一頁！" }, { "這個忙，遠遠超出計算啦！" }, { "改天做個小玩意當謝禮！" }, { "我的感激，塞得比齒輪箱還滿！" }, { "這份情，定期上油保養！" } },
    farewell = { { "運轉順利，下次見！" }, { "別踩到奇怪的按鈕喔！", nil, "noble" }, { "我得回去鎖螺絲了！" }, { "後會有期，機率很高！" }, { "一路別拋錨！" } },
},
}

V.NightElf = {
manners = {
    { "仰望天上的雙月", "night outdoors", nil, "eyes head" }, { "一手輕撫心口", nil, nil, "hand" },
    { "以古老悠緩的語調說", nil, nil, "voice", voiced = true, quiet = true },
},
speech = {
    greet = { { "願伊露恩與你同在。", nil, "noble" }, { "願伊露恩與您同在。", "noble" }, { "月神照看著這次相遇。", nil, "rough" }, { "願星光引路。" }, { "森林歡迎來客。" }, { "願自然的平衡常在。" } },
    present = { { "達納蘇斯的{me}。" }, { "{me}，泰達希爾枝葉下的子民。" }, { "吾名{me}，伊露恩的孩子。" }, { "{me}。月光認得這個名字。" },
        { "{me}。活得夠久，名字倒不長。" } },
    friend = { { "萬年歲月裡，重逢仍是喜事。" }, { "伊露恩讓你我的路再度交會。", nil, "noble" }, { "月有圓缺，故人終歸。" }, { "林間的風早已捎來消息。" },
        { "別來無恙，故友。" } },
    toast = { { "敬伊露恩。" }, { "敬世界之樹的綠蔭。" }, { "願月光落滿杯中。" }, { "敬遠古的森林。" }, { "敬長眠的德魯伊，願他們好夢。" } },
    battle = { { "伊露恩賜我等力量！" }, { "為了卡林多！" }, { "願月神之箭不虛發。" }, { "自然與我等同在。" }, { "守護森林，寸步不讓。" } },
    victory = { { "讚美伊露恩。" }, { "平衡重歸大地。" }, { "願亡者安息於月光下。" }, { "女神眷顧了這一戰。" }, { "黑夜終究站在我們這邊。" } },
    thanks = { { "願伊露恩回報這份善意。" }, { "樹木記得恩情，我亦如是。" }, { "這份心意，千年不忘。" }, { "月神見證，銘記在心。" }, { "這份感激，如森林般生生不息。" } },
    farewell = { { "願伊露恩照亮歸途。" }, { "願星辰守護腳下的路。" }, { "林深露重，一路珍重。" }, { "月下再會。" }, { "願森林為行路人遮風擋雨。" } },
},
}

V.Human = {
manners = {
    { "敬了個標準的軍禮", nil, "mounted", "hand body" }, { "爽朗地笑了笑", nil, nil, "face" },
    { "用道地的王國腔調說", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "願聖光與你同在。", nil, "noble" }, { "願聖光與您同在。", "noble" }, { "聖光在上，幸會。", "stranger" }, { "暴風城向你問好。", nil, "noble" }, { "願今日平安無事。" }, { "嘿，朋友！", "rough" } },
    present = { { "暴風城的{me}。" }, { "{me}，暴風王國的子民。" }, { "在下{me}，聯盟的一份子。" }, { "{me}，艾爾文森林邊長大的。" },
        { "{me}。父母取的，將就著叫。" } },
    friend = { { "聖光保佑，又見面了！" }, { "好久不見，老朋友。" }, { "看到熟面孔，心就定了。" }, { "好久好久，總算又見到面了。" },
        { "平安就是福，平安就好。" } },
    toast = { { "敬暴風城！" }, { "敬聯盟！" }, { "願聖光賜福這一杯。" }, { "敬家鄉的麵包與麥酒。" }, { "敬還在守夜的弟兄姊妹。" } },
    battle = { { "為了聯盟！" }, { "聖光指引我們！" }, { "以聖光之名！" }, { "為了暴風城，舉起武器來！" }, { "守住陣線！" } },
    victory = { { "聖光庇佑，贏了！" }, { "聯盟萬歲！" }, { "暴風城會以今日為榮。" }, { "讚美聖光，總算平安。" }, { "又能回家吃飯了。" } },
    thanks = { { "願聖光回報這份善心。" }, { "聯盟有這樣的人，是福氣。" }, { "感激不盡，聖光見證。" }, { "這份恩情，定當奉還。" }, { "好人一定有好報。" } },
    farewell = { { "願聖光照亮前路。" }, { "一路平安，聖光保佑。" }, { "暴風城的大門永遠敞開。" }, { "保重，後會有期。" }, { "路上當心迪菲亞那幫人。" } },
},
}

V.Orc = {
manners = {
    { "一拳捶在胸口", nil, nil, "hand body" }, { "露出獠牙一笑", nil, nil, "face" },
    { "用低沉的喉音說", nil, nil, "voice", voiced = true, quiet = true },
},
speech = {
    greet = { { "力量與榮耀！" }, { "為了部落！" }, { "願戰斧常利。" }, { "血與榮耀，幸會。" }, { "有話直說，部落不繞彎子。", nil, "noble" },
        { "願榮耀與您同行。", "noble" } },
    present = { { "奧格瑪的{me}！" }, { "{me}，部落的戰士。" }, { "吾名{me}，記住了。" }, { "{me}，從杜洛塔的紅土上來。" },
        { "{me}。看戰績認識我，比聽我講快。" } },
    friend = { { "戰友！先祖讓我們再會！" }, { "這身傷疤又多了幾道吧？", nil, "noble" }, { "活著回來的，才是真戰士。" }, { "血盟之誼，不分遠近。" },
        { "好！又能並肩喝一場了！" } },
    toast = { { "敬部落！" }, { "敬大酋長！" }, { "敬倒下的戰士，先祖收留。" }, { "敬力量與榮耀！" }, { "大口喝，部落不養小鳥胃！", nil, "noble" } },
    battle = { { "血與雷霆！" }, { "為了部落！殺！" }, { "不勝利，毋寧死！" }, { "讓大地記住我們的戰吼！" }, { "砸爛他們！", nil, "noble" } },
    victory = { { "部落勝利！" }, { "榮耀屬於部落！" }, { "先祖看見了這一戰。" }, { "敵人的血，敬大地。" }, { "戰歌要唱個痛快！" } },
    thanks = { { "部落不忘恩情。" }, { "這份人情，以榮耀償還。" }, { "受人之助，獸人記一輩子。" }, { "夠義氣，謝了！", nil, "noble" }, { "這份情，我的斧頭記下了。", "axe" } },
    farewell = { { "力量與榮耀，再會！" }, { "願先祖看顧前路。" }, { "為了部落，活著回來。" }, { "願風沙不迷眼。" }, { "走吧，戰場上見！", nil, "npc" } },
},
}

V.Troll = {
manners = {
    { "摸了摸獠牙", nil, nil, "hand" }, { "踩著拍子輕晃", nil, "mounted", "body" },
    { "拖著悠哉的長音說", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "嘿呀，老兄。", "man", "noble" }, { "嘿呀，朋友。" }, { "放輕鬆啦，神靈都看著呢。" }, { "好巫毒，好日子。" }, { "暗矛部族向你問好啦。", nil, "noble" },
        { "願神靈保佑您呀。", "noble" } },
    present = { { "暗矛部族的{me}。" }, { "{me}，打回音群島來的。" }, { "叫{me}就對啦。", "man", "noble" }, { "{me}，略通巫毒之道。" },
        { "在下{me}，暗矛的子孫。" } },
    friend = { { "嘿呀！神靈把人送回來啦！" }, { "老兄！還以為你進了哪口鍋！", "man", "noble npc" }, { "好久不見喔，身上沒被下咒吧？" }, { "緣分這東西，巫毒也算不準。" },
        { "看到熟面孔，心情就好。" } },
    toast = { { "敬暗矛！" }, { "敬神靈，也敬肚皮啦！" }, { "喝，把煩惱丟進海裡！" }, { "敬回音群島的浪花。" }, { "乾啦，老兄！", "man", "noble" } },
    battle = { { "巫毒上身啦！" }, { "為了暗矛！" }, { "神靈餓了，餵飽祂們！" }, { "讓他們嚐嚐叢林的厲害！" }, { "別怕啦，有神靈罩著。" } },
    victory = { { "嘿嘿，巫毒靈得很！" }, { "暗矛贏啦！" }, { "神靈吃得飽飽的。" }, { "部落厲害啦！" }, { "打完囉，該跳舞啦！" } },
    thanks = { { "謝啦，老兄。", "man", "noble" }, { "這份情，神靈幫忙記著呢。" }, { "好心有好巫毒。" }, { "暗矛不忘朋友。" }, { "感謝啦，真的真的。" } },
    farewell = { { "神靈陪著走啦。", nil, "noble" }, { "慢慢走，別踩到迅猛龍啦。" }, { "再會啦，老兄。", "man", "noble" }, { "願好巫毒一路相隨。" }, { "暗矛的門開著，再來喔。" } },
},
}

V.Tauren = {
accent = "calm",
manners = {
    { "鼻息沉沉", nil, nil, "voice" }, { "蹄子在地上輕踏一下", nil, "mounted", "body" },
    { "以低沉渾厚的嗓音說", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "願大地之母指引你。", nil, "noble" }, { "願大地之母指引您。", "noble" }, { "願風平，心也靜。" }, { "願先祖的智慧常在。" }, { "願蹄下的大地永遠堅實。" }, { "願今日如草原般安詳。" } },
    present = { { "雷霆崖的{me}。" }, { "{me}，大地之母的孩子。" }, { "吾名{me}，來自莫高雷的草原。" }, { "{me}。慢慢記，不急。" },
        { "{me}，血蹄的子民。" } },
    friend = { { "大地之母讓道路再度相合。" }, { "河流終究匯於大海。" }, { "季節輪轉，故友歸來。", nil, "rough" }, { "心中的戰鼓因重逢而響。", nil, "rough" }, { "見到故人，心頭一暖。" } },
    toast = { { "敬大地之母。" }, { "第一杯敬先祖。" }, { "願牧草常青。" }, { "敬營火旁的朋友。" }, { "敬風、敬水、敬大地。" } },
    battle = { { "大地之母護佑我們。" }, { "願先祖之靈與我們並肩。" }, { "如磐石般站定，如雷霆般前進。" }, { "為了大地，為了部落。" }, { "為了平衡而戰。" } },
    victory = { { "願大地重歸寧靜。" }, { "願逝去的靈魂回到大地懷抱。" }, { "感謝先祖庇佑。" }, { "平衡得以保全。" }, { "風暴過去了，草原依舊。", nil, "rough" } },
    thanks = { { "願大地之母的祝福回報於你。", nil, "noble" }, { "願大地之母的祝福回報於您。", "noble" }, { "這份恩情，如樹根般深植。" }, { "此事當告知先祖。" }, { "願甘霖常潤善心。" }, { "牛頭人不忘恩義。" } },
    farewell = { { "願清風從背後相送。" }, { "願大地之母與你同行。", nil, "noble" }, { "願大地之母與您同行。", "noble" }, { "願先祖看顧每一步。" }, { "地平線那端再會。" }, { "慢行，大地會承載一切。" } },
},
}

V.Scourge = {
accent = "calm",
manners = {
    { "關節喀啦一聲", nil, nil, "body" }, { "扶正鬆脫的下顎", nil, nil, "hand face" },
    { "用乾澀的嗓音說", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "黑暗女王看顧著你。", nil, "noble" }, { "黑暗女王看顧著您。", "noble" }, { "願死亡繞道而行，雖然遲了點。" }, { "願生者死者，皆得安寧。" }, { "願腐朽來得慢些。" }, { "我還沒爛光。你好。" } },
    present = { { "幽暗城的{me}。" }, { "{me}，墳裡爬回來的名字。" }, { "被遺忘者，{me}。" }, { "墓碑上刻過的名字，{me}。" },
        { "{me}。不是鬼，不用尖叫。" } },
    friend = { { "連墳墓都拆不散的交情。" }, { "世上若有不腐之物，便是這份交情。" }, { "心要是還會跳，此刻該快了。" }, { "這副骨架，怎麼會認不出。" },
        { "手腳都還在，可喜可賀。" } },
    toast = { { "敬被遺忘者。" }, { "敬那些離棄我們的人。" }, { "但願別從肋骨縫漏出去。" }, { "敬黑暗女王。" }, { "喝吧，反正死不了第二次。大概。" } },
    battle = { { "為了黑暗女王。" }, { "讓敵人嚐嚐死亡的滋味。" }, { "命早丟過了，沒什麼好怕。" }, { "天譴軍團也好，活人也罷，擋路者死。" }, { "很快，他們就會跟我們一樣。" } },
    victory = { { "今天沒有再死一次。" }, { "勝利獻給黑暗女王。" }, { "願敵人長眠不醒。" }, { "挖墳的差事，留給別人。" }, { "掉幾根骨頭換一場勝仗，划算。" } },
    thanks = { { "這份恩情，死了也記得。" }, { "這番好意，得封存起來防腐。" }, { "活人身上都少見的善心。" }, { "願黑暗溫柔地庇護恩人。" }, { "以這身老骨頭擔保，必定回報。" } },
    farewell = { { "願黑暗掩護行蹤。" }, { "願今夜如墳墓般安寧。" }, { "散架之前，再會。" }, { "願黑暗女王的目光護佑一路。" }, { "我走啦，骨頭掉了記得幫我撿。", nil, "noble" } },
},
}

V.Skyborne = {
manners = {
    { "以指尖試了試風向", nil, "inn", "hand" }, { "抬眼望向天邊", "outdoors", nil, "eyes head" },
    { "用輕盈悠揚的嗓音說", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "願清風相伴。" }, { "願長空永遠開闊。" }, { "願今日雲開見晴。" }, { "願風捎來好消息。" } },
    present = { { "天裔精靈{me}。" }, { "{me}，乘著微風島的風而來。" }, { "{me}，天空下漂泊的名字。" }, { "風最先知道的名字，{me}。" },
        { "{me}。名字記好，別讓風吹走了。" } },
    friend = { { "風兜了一大圈，又回到此地。" }, { "散開的雲，終會再聚。" }, { "蒼天又牽起這段緣分。", nil, "rough" }, { "是熟悉的風的氣息！" }, { "這陣子飛到哪片雲上去了？" } },
    toast = { { "敬遼闊的天空！" }, { "敬微風島！" }, { "敬風的朋友們！" }, { "願人人永不墜落！" }, { "飲下此杯，身輕如雲！" } },
    battle = { { "願風暴站在我方！" }, { "迅如疾風！" }, { "蒼天正看著這一戰！" }, { "願狂風迷住敵眼！" }, { "乘風而上！" } },
    victory = { { "風暴過去了！" }, { "榮耀歸於蒼天！" }, { "願風傳回捷報。" }, { "天空又放晴了！", nil, "rain snow sand" }, { "一陣風，掃得乾乾淨淨！" } },
    thanks = { { "這份情，願化作順風回報。" }, { "願風把這樁善行傳向遠方。" }, { "願恩人的天空沒有烏雲。" }, { "這恩情可不像羽毛那麼輕。" }, { "這份人情，風會記著。" } },
    farewell = { { "願風再把人帶回來。" }, { "願一路順風。" }, { "雲的那頭再見！" }, { "願天路平穩。" }, { "別被風吹遠了。" } },
},
}

---------------------------------------------------------------- What each people says in each tone

local function says(race, tone, gesture, ...)
    local list = V[race].speech[gesture]
    for _, line in ipairs({ ... }) do -- a text, or { text, needs, no }
        if type(line) == "string" then line = { line } end
        list[#list + 1] = { line[1], line[2] and (tone .. " " .. line[2]) or tone, line[3] }
    end
end

says("Dwarf", "noble", "greet", "矮人一族向您致意。")
says("Dwarf", "rough", "greet", "喲，站穩啦，矮人來了。")
says("Dwarf", "rough", "thanks", "好，這份人情算我欠的。")
says("Dwarf", "rough", "farewell", "走了，別讓爐子涼了。")
says("Dwarf", "rough", "friend", "你這傢伙，總算露臉了。")
says("Dwarf", "mysterious", "greet", "山底下的事，矮人聽得見。")
says("Dwarf", "mysterious", "friend", "老礦脈，總會再挖到。")
says("Dwarf", "mysterious", "thanks", "矮人的帳本上，記了一份人情。")
says("Dwarf", "mysterious", "farewell", "深處有路，各走各的。")
says("Dwarf", "jovial", "greet", "哈哈，看清楚，是我啦！")
says("Dwarf", "jovial", "friend", { "想你想到鬍子打結！", "selfman" })
says("Dwarf", "jovial", "thanks", "太夠意思啦，下一輪我的！")
says("Dwarf", "jovial", "farewell", "走啦，腿短得早點出發！")

says("Gnome", "noble", "greet", "諾姆瑞根的子民向您問好。")
says("Gnome", "rough", "greet", { "喂，往下看，這裡。", nil, "gnome dwarf" })
says("Gnome", "rough", "friend", "零件還都在嘛。")
says("Gnome", "rough", "thanks", "好，算你幫上了忙。")
says("Gnome", "rough", "farewell", "走了，還有東西要修。")
says("Gnome", "mysterious", "greet", "有些公式，只能悄悄算。")
says("Gnome", "mysterious", "friend", "這次相遇，不在我的計算裡。")
says("Gnome", "mysterious", "thanks", "這個變數，我記下了。")
says("Gnome", "mysterious", "farewell", "有項實驗，不便多說。告辭。")
says("Gnome", "jovial", "greet", "噹噹！發明家登場！")
says("Gnome", "jovial", "friend", "快來看我的新玩意！")
says("Gnome", "jovial", "thanks", "你比扳手還好用！")
says("Gnome", "jovial", "farewell", "走啦，鍋爐還開著呢！")

says("NightElf", "noble", "greet", "達納蘇斯向您致意。")
says("NightElf", "rough", "greet", "活得久，客套話就省了。")
says("NightElf", "rough", "friend", "幾百年不見似的。")
says("NightElf", "rough", "thanks", "這份情，我記得住。")
says("NightElf", "rough", "farewell", "走了，林子裡還有事。")
says("NightElf", "mysterious", "greet", "古樹早知道誰會來。")
says("NightElf", "mysterious", "friend", "有些重逢，寫在很久以前。")
says("NightElf", "mysterious", "thanks", "森林也看見了。")
says("NightElf", "mysterious", "farewell", "我回林影裡去了。")
says("NightElf", "jovial", "greet", { "嗨，別盯著我耳朵看！", nil, "elf" })
says("NightElf", "jovial", "friend", "等你等得樹都長高了！")
says("NightElf", "jovial", "thanks", "太感謝了，我記它個一千年！")
says("NightElf", "jovial", "farewell", "走啦，貓頭鷹在催了！")

says("Human", "noble", "greet", "暴風王國向您致意。")
says("Human", "rough", "greet", "嘿，你好啊，人類可不怕生。")
says("Human", "rough", "friend", "命還挺大嘛，老傢伙。")
says("Human", "rough", "thanks", "這回算我欠你的。")
says("Human", "rough", "farewell", "走了，還得討生活。")
says("Human", "mysterious", "greet", "暴風城的牆，聽過很多秘密。")
says("Human", "mysterious", "friend", "聖光繞了個彎，又把人帶來。")
says("Human", "mysterious", "thanks", "善行自有人看著。")
says("Human", "mysterious", "farewell", "聖光照不到的路，我去走走。")
says("Human", "jovial", "greet", "嗨，路過的好人一個！")
says("Human", "jovial", "friend", "我還說今天怎麼左眼直跳！")
says("Human", "jovial", "thanks", "好人一個，聖光都給你鼓掌！")
says("Human", "jovial", "farewell", "走啦，飯菜不等人！")

says("Orc", "noble", "greet", "部落的戰士向您致意。")
says("Orc", "rough", "greet", "喂，獸人跟你打聲招呼。")
says("Orc", "rough", "friend", "你這身骨頭還挺硬。")
says("Orc", "rough", "thanks", "欠你一次，記著了。")
says("Orc", "rough", "farewell", { "走了，斧頭還沒磨。", "axe" })
says("Orc", "mysterious", "greet", "先祖在看著這次相遇。")
says("Orc", "mysterious", "friend", "火堆早告訴我，你會回來。")
says("Orc", "mysterious", "thanks", "先祖會記得你。")
says("Orc", "mysterious", "farewell", "風裡有戰鼓，我先走了。")
says("Orc", "jovial", "greet", { "哈！別怕獠牙，不咬人！", nil, "orc troll" })
says("Orc", "jovial", "friend", "來，比比誰的傷疤多！")
says("Orc", "jovial", "thanks", "夠朋友！烤肉分你一半！")
says("Orc", "jovial", "farewell", "走啦，別太想這對獠牙！")

says("Troll", "noble", "greet", "暗矛部族向您致意。")
says("Troll", "rough", "greet", "嘿呀，在忙什麼啊？")
says("Troll", "rough", "friend", "還沒被下咒啊，不錯。")
says("Troll", "rough", "thanks", "行，欠你一回。")
says("Troll", "rough", "farewell", "走了，別惹惱神靈。")
says("Troll", "mysterious", "greet", "神靈提過你。")
says("Troll", "mysterious", "friend", "骨頭占卜早說了，你會回來。")
says("Troll", "mysterious", "thanks", "神靈記下了這份情。")
says("Troll", "mysterious", "farewell", "巫毒在叫我了。")
says("Troll", "jovial", "greet", "嘿嘿，來跳支舞嗎？")
says("Troll", "jovial", "friend", { "老兄，想死你的臭臉啦！", "man" })
says("Troll", "jovial", "thanks", "讚啦，幫你跳個祈福舞！")
says("Troll", "jovial", "farewell", "走啦，鍋裡還燉著東西！")

says("Tauren", "noble", "greet", "雷霆崖的子民向您致意。")
says("Tauren", "rough", "greet", "嗯，你好。不急。")
says("Tauren", "rough", "friend", "人還在，很好。")
says("Tauren", "rough", "thanks", "謝了。牛頭人記得住。")
says("Tauren", "rough", "farewell", "走了。草原在等。")
says("Tauren", "mysterious", "greet", "大地早告訴我，你會來。")
says("Tauren", "mysterious", "friend", "夢裡見過你回來。")
says("Tauren", "mysterious", "thanks", "先祖聽見了這份善意。")
says("Tauren", "mysterious", "farewell", "大地在低語，我去聽聽。")
says("Tauren", "jovial", "friend", "抱一下，我會輕一點。")
says("Tauren", "jovial", "thanks", "你的好心，比我的個頭還大。")
says("Tauren", "jovial", "farewell", { "走了，出門幫我看著點，別撞上門框。", "inn" })

says("Scourge", "noble", "greet", "幽暗城的子民向您致意。")
says("Scourge", "rough", "greet", "看什麼，沒見過骨頭？")
says("Scourge", "rough", "friend", "你也還沒散架啊。")
says("Scourge", "rough", "thanks", "謝了。難得有人理我。")
says("Scourge", "rough", "farewell", "走了，別踩到我掉的東西。")
says("Scourge", "mysterious", "greet", "墳裡聽來的事，比活人多。")
says("Scourge", "mysterious", "friend", "死亡都沒能讓我忘記。")
says("Scourge", "mysterious", "thanks", "這份善意，我帶進墳裡。")
says("Scourge", "mysterious", "farewell", "幽暗之處，有人等我。")
says("Scourge", "jovial", "greet", "別緊張，我只是長得像死人。")
says("Scourge", "jovial", "friend", "高興得下巴都要掉了，真的。")
says("Scourge", "jovial", "thanks", "謝謝，感動得肋骨直響。")
says("Scourge", "jovial", "farewell", "走了，回去補個眼窩。")

says("Skyborne", "noble", "greet", "天裔精靈向您致意。")
says("Skyborne", "rough", "greet", { "喂，地面上的朋友，你好。", nil, "skyborne" }, "喂，路過，打聲招呼。")
says("Skyborne", "rough", "friend", "你還是老樣子。")
says("Skyborne", "rough", "thanks", "欠你一次，我記得。")
says("Skyborne", "rough", "farewell", "走了，各忙各的。")
says("Skyborne", "mysterious", "greet", "高處看得見的事，比較多。")
says("Skyborne", "mysterious", "friend", "我早料到會再遇上。")
says("Skyborne", "mysterious", "thanks", "這件事，我不會忘。")
says("Skyborne", "mysterious", "farewell", "有人在遠方喚我。")
says("Skyborne", "jovial", "greet", "嗨，沒見過這麼好看的吧？")
says("Skyborne", "jovial", "friend", "可找到你了，我眼睛都望痠了！")
says("Skyborne", "jovial", "thanks", "太好了，你是大好人！")
says("Skyborne", "jovial", "farewell", "走啦，別羨慕我腳步輕！")

---------------------------------------------------------------- Who can do it, when it is said, which face goes with which words

local function has(text, words)
    for word in words:gmatch("%S+") do if text:find(word, 1, true) then return true end end
    return false
end
-- Adds flags to needs (2), no (3) or uses (4), never a flag the piece needs to its no.
local function mark(piece, i, flags)
    for flag in flags:gmatch("%S+") do
        local all = " " .. (piece[i] or "") .. " "
        if not all:find(" " .. flag .. " ", 1, true) and not (i == 3 and (" " .. (piece[2] or "") .. " "):find(" " .. flag .. " ", 1, true)) then
            piece[i] = piece[i] and (piece[i] .. " " .. flag) or flag
        end
    end
end

-- A silent or grave gesture never meets a shout or a joke, a merry one never meets words of mourning.
local function gesture(piece)
    local text = piece[1]
    if has(text, "默默 無聲 悄 豎指唇邊 噤聲 低聲 屏住 沉默 肅穆 凜然 面無表情 淡漠 不動聲色 禱 凝 莫測 陰影 傷勢 臉色 莊重 端莊 若有似無 欲言又止 落寞") then
        mark(piece, 4, "shout laugh")
    end
    if has(text, "手撫胸口 手按心口 鄭重 深深 欠身 施禮") then mark(piece, 4, "laugh") end
    if has(text, "跳 蹦 鬼臉 歡呼 擊掌 咧 傻笑 興沖沖 笑嘻嘻 口哨 哼著 擠眉 大拇指 舞") then mark(piece, 4, "mourning") end
    if has(text, "輕撫心口") then mark(piece, 4, "mourning") end
    if has(text, "嫌麻煩 板著 叉著腰") then mark(piece, 4, "kind") end
    if has(text, "喘 汗 呵欠 耳根 淚 白霧 鼻子 肚子 舒了口氣 吐了口氣 吁 氣息 打哆嗦 嗝 搧風 春風 溫暖 熱情 唾沫 呵出") then mark(piece, 3, "selfundead") end
    if has(text, "跳 蹦 踮 椅子上 手舞足蹈 跺腳 用腳 絆倒") then mark(piece, 3, "selftauren") end
    if has(text, "笑了笑 一拳捶 連珠炮") then mark(piece, 4, "laugh") end
    if has(text, "一認出 一瞧見 如釋重負地") then mark(piece, 4, "face") end
    if has(text, "扳著手指") then mark(piece, 4, "hand body") end
end
local function speech(piece)
    local text = piece[1]
    if has(text, "！") then mark(piece, 4, "shout") end
    if has(text, "啦 嘿 哈 喔 玩笑 開玩笑") then mark(piece, 4, "laugh") end
    if has(text, "安息 逝 亡 靈魂 長眠 先祖 禱 聖光 伊露恩 大地之母 黑暗女王") then mark(piece, 4, "mourning") end
    if has(text, "好巫毒 好日子 幸會 歡迎 安好 問好") then mark(piece, 4, "kind") end
    if has(text, "今天 今日 晴 日頭") then mark(piece, 3, "night") end
    if has(text, "星光 月下 星辰 黑夜 今夜") then mark(piece, 3, "morning day") end
    if has(text, "森林歡迎 林間 雲開 草原 蒼天正 天空又 風向") then mark(piece, 3, "inn") end
    if has(text, "知道上哪裡找我") then mark(piece, 3, "stranger") end
    if has(text, "部落不繞彎子") then mark(piece, 3, "jovial") end
end
local function farewell(piece) -- the one spoken to stays: no safe journey to an NPC
    if has(piece[1], "路上 一路 歸途 前路 走好 慢走 慢行 趕路 去路 腳步 順風 前行 行路 天路 回家的路") then mark(piece, 3, "npc") end
end
local function each(list, ...) for _, piece in ipairs(list) do for _, fn in ipairs({ ... }) do fn(piece) end end end

for _, tone in pairs(P) do
    each(tone.acts, gesture) each(tone.manners, gesture) each(tone.speech, speech)
    for name, source in pairs(tone.gestures) do
        each(source.acts, gesture) each(source.manners, gesture)
        each(source.speech, speech, name == "farewell" and farewell or nil)
    end
end
-- Voices are heard in the four tones: no shout from the mysterious, no blessing from the rough or the merry (they have
-- their own lines above), no slang from the noble.
local function voiced(piece)
    local text = piece[1]
    if has(text, "！") then mark(piece, 3, "mysterious") end
    if text:find("^願") then mark(piece, 3, "rough jovial") end
    if has(text, "啦 嘿 喔 呀 啊 唷") then mark(piece, 3, "noble mysterious") end
    if has(text, "定當 黑夜終究 女神眷顧 世上若有 擔保 告知先祖 樹根 封存 善心 千年 見證 樹木記得 聯盟有這樣 受人之助 不忘恩 榮耀償還 好人一定 吾名{me}，伊露恩") then
        mark(piece, 3, "rough jovial")
    end
end
for _, voice in pairs(V) do
    each(voice.manners, gesture, function(piece)
        if has(piece[1], "爽朗 肚皮 連珠炮 拍子") then mark(piece, 3, "mysterious") end
        if has(piece[1], "古老") then mark(piece, 3, "rough jovial") end
    end)
    for name, list in pairs(voice.speech) do each(list, speech, voiced, name == "farewell" and farewell or nil) end
end

FRP.addLanguage("tw", {
    pieces = P,
    voices = V,
    accents = {
        rules = { calm = { { "？！", "？" }, { "！", "。" } } },
        tones = { calm = { noble = true, rough = true, mysterious = true, jovial = true } },
    },
})

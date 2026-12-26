local _, FRP = ...

-- Traditional Chinese: more acts and speeches for a toast, a victory, thanks and a farewell. Same format as Pieces.lua.

local add = FRP.addPieces("tw")

add("noble", "toast", "acts", {
    { "將酒杯舉至眉間向{target}致意", nil, nil, "hand mug" },
    { "一手托著杯底向{target}敬酒", nil, nil, "hand mug" },
    { "刻意壓低杯沿與{target}相碰", nil, "mounted", "hand mug" },
    { "以指尖蘸酒彈向天際後向{target}舉杯", nil, nil, "hand mug" },
    { "喚人取來佳釀為{target}斟上", "inn", "mounted", "hand mug voice", w = 2 },
    { "將溫好的酒雙手奉予{target}", "cold", "mounted", "hand mug cold", w = 2 },
    { "摘下頭盔後向{target}舉杯", "helmet", nil, "hand mug head", w = 2 },
    { "依同袍之禮與{target}換杯而飲", "guild", "mounted npc", "hand mug", w = 3 },
})

add("noble", "toast", "speech", {
    { "這一杯，先敬您。" },
    { "願此酒為您添福。" },
    { "若蒙不棄，請與我共飲。" },
    { "但願年年有此良辰。" },
    { "難得同席，容我敬您。", "inn", w = 2 },
    { "敬您，也敬這片林子的清幽。", "woods", w = 3 },
    { "同袍之誼，盡在此杯。", "guild", w = 3 },
    { "且敬這漸沉的暮色。", "evening", w = 2 },
})

add("rough", "toast", "acts", {
    { "灌了一口便把酒壺塞給{target}", nil, "mounted", "hand mug" },
    { "拿袖子抹抹瓶口才把酒遞給{target}", nil, nil, "hand mug" },
    { "用指節敲兩下酒杯朝{target}一抬", nil, nil, "hand mug" },
    { "把酒勻成兩份跟{target}一人一半", nil, "mounted", "hand mug" },
    { "脫了手套抓起酒杯敬{target}", "gloves", nil, "hand mug", w = 2 },
    { "在鞍上探身跟{target}碰了下酒壺", "mounted", nil, "hand mug body", w = 3 },
    { "朝櫃檯那頭比兩根指頭替{target}叫酒", "inn", "mounted", "hand mug", w = 2 },
    { "跟{target}輪流對著壺嘴猛灌", "afterfight", "mounted", "hand mug", w = 3 },
})

add("rough", "toast", "speech", {
    { "來，乾一個！", nil, nil, "shout" },
    { "別客氣，我這壺還滿著。" },
    { "有酒不喝是傻子。" },
    { "這口算我請的。" },
    { "老闆的酒再爛，也得喝！", "inn", "innkeeper", "shout", w = 2 },
    { "上午就喝這麼烈的，你行不行？", "morning", w = 3 },
    { "熱得冒煙，快灌一口降降火。", "hot", nil, "hot", w = 2 },
    { "躺過一回，酒更香啦！", "returned", "npc selfundead", "shout laugh", w = 2 },
})

add("mysterious", "toast", "acts", {
    { "將杯柄轉向{target}再緩緩舉杯", nil, nil, "hand mug" },
    { "先抿一口再把同一個杯子遞給{target}", nil, nil, "hand mug" },
    { "用指甲輕彈杯緣讓清響傳向{target}", nil, nil, "hand mug" },
    { "當著面斟好兩杯再將一杯交給{target}", nil, "mounted", "hand mug body" },
    { "把兩只酒杯在桌面併攏後敬{target}", "inn", "mounted", "hand mug", w = 2 },
    { "掀起兜帽一角向{target}舉杯", "hood", nil, "hand mug head", w = 2 },
    { "以匕首尖挑開壺塞後敬{target}", "dagger", nil, "hand mug", w = 3 },
    { "讓月色落進杯中才舉向{target}", "night outdoors", "rain snow", "hand mug", w = 2 },
})

add("mysterious", "toast", "speech", {
    { "這一杯，只有你我明白。" },
    { "杯子裡裝的，不只是酒。" },
    { "有些事，得喝了酒才聽得懂。" },
    { "祝你夢裡沒有訪客。" },
    { "老闆記性不好，這是好事。", "inn", "innkeeper", w = 2 },
    { "月亮作證，僅此一杯。", "night outdoors", "rain snow", w = 2 },
    { "初次照面，我先喝為敬。", "stranger", "npc", w = 3 },
    { "矮人的酒窖裡，藏得住話嗎？", "dwarf", "selfdwarf", w = 2 },
})

add("jovial", "toast", "acts", {
    { "假裝手滑又穩穩接住酒杯敬{target}", nil, nil, "hand mug mourning" },
    { "一手叉腰擺出致詞架勢朝{target}舉杯", nil, nil, "hand mug voice mourning" },
    { "像行家似地聞了聞酒再敬{target}", nil, nil, "hand mug face mourning" },
    { "把酒杯托在掌心轉了一圈敬{target}", nil, nil, "hand mug mourning" },
    { "捧來兩大杯啤酒硬要跟{target}乾一杯", "inn", "mounted", "hand mug body mourning", w = 3 },
    { "拿盾牌當托盤把酒端給{target}", "shield", "mounted", "hand mug mourning", w = 3 },
    { "解下腰帶上的酒壺哼著曲子遞給{target}", "belt", nil, "hand mug voice mourning", w = 2 },
    { "在鞍上高舉酒壺朝{target}吆喝", "mounted", nil, "hand mug voice mourning", w = 2 },
})

add("jovial", "toast", "speech", {
    { "來來來，杯子給我舉高！", nil, nil, "shout" },
    { "我宣布，現在是乾杯時間！", nil, nil, "shout" },
    { "誰先皺眉誰是小狗！", nil, nil, "shout" },
    { "這杯敬你那張好看的臉！", nil, "undead", "shout" },
    { "掌櫃的，酒壺別走遠啊！", "inn", "innkeeper", "shout", w = 2 },
    { "喝下去，肚子裡就生火爐啦！", "cold", "selfundead undead", "cold shout laugh", w = 2 },
    { "慶祝我們四肢健全！", "afterfight", nil, "shout", w = 3 },
    { "一早就開喝，我可真勤勞！", "morning", nil, "shout", w = 2 },
})

add("noble", "victory", "acts", {
    { "右拳抵住左肩向{target}行凱旋之禮", nil, nil, "hand mourning" },
    { "向{target}朗聲宣告此戰大獲全勝", nil, nil, "voice mourning" },
    { "向{target}欠身拱手讓出首功", nil, "mounted", "hand body laugh" },
    { "高舉右掌與{target}同慶凱旋", nil, nil, "hand mourning" },
    { "以指節輕叩盔沿向{target}賀捷", "helmet", nil, "hand head", w = 2 },
    { "立盾於身側向{target}肅然道賀", "shield", "mounted", "hand", w = 3 },
    { "將劍脊貼上額頭向{target}賀捷", "sword", nil, "hand", w = 3 },
    { "解下斗篷如旌旗般高舉向{target}慶功", "cloak", nil, "hand mourning", w = 2 },
})

add("noble", "victory", "speech", {
    { "此役得勝，您功不可沒。" },
    { "能與您並肩，實乃快事。" },
    { "請容我向您道一聲賀。" },
    { "勝而不驕，方為正道。" },
    { "有您在旗下，是眾人之幸。", "guild", w = 2 },
    { "這身寒氣，也該驅一驅了。", "cold", "selfundead", "cold", w = 2 },
    { "在此惡地得勝，實屬不易。", "grim", w = 3 },
    { "您的老練，令我大開眼界。", "seasoned", w = 2 },
})

add("rough", "victory", "acts", {
    { "伸出拳頭跟{target}碰了一記慶功", nil, "mounted outofreach", "hand contact mourning" },
    { "扯正歪掉的衣領朝{target}得意地挑眉", nil, nil, "hand face mourning" },
    { "勾住{target}的脖子歡呼著晃了兩晃", nil, "mounted outofreach npc", "hand contact body voice mourning" },
    { "朝{target}振臂大吼一聲", nil, nil, "hand voice mourning" },
    { "扯下手套朝{target}比出得勝的手勢", "gloves", nil, "hand mourning", w = 2 },
    { "把斧頭往肩上一扛朝{target}昂首大笑", "axe", nil, "hand face mourning", w = 3 },
    { "往{target}肩頭結實搥了一記慶功", "dwarf", "selfdwarf selfgnome mounted", "hand contact body mourning", w = 2 },
    { "跺掉靴上的泥朝{target}嘿嘿笑著慶功", "rain boots", "mounted selftauren selftroll", "face body weather mourning", w = 2 },
})

add("rough", "victory", "speech", {
    { "成了！", nil, nil, "shout" },
    { "看誰還敢惹我們倆。" },
    { "剛才那架，夠本了。" },
    { "嚇到沒？我可沒有。" },
    { "下回還找你打頭陣。", "companion", "npc", w = 2 },
    { "冷歸冷，身子倒打熱了。", "cold", "selfundead", "cold", w = 2 },
    { "這鬼地方也啃不動咱們。", "grim", w = 3 },
    { "菜鳥沒尿褲子，不錯。", "younger", "npc undead", w = 2 },
})

add("mysterious", "victory", "acts", {
    { "朝{target}遙遙比了個得勝的暗號", nil, nil, "hand mourning" },
    { "與{target}背靠背低笑一聲慶此一勝", nil, "mounted", "body voice mourning" },
    { "以指尖在半空為{target}畫下得勝的記號", nil, nil, "hand mourning" },
    { "朝{target}緩緩撫掌以賀此勝", nil, nil, "hand mourning" },
    { "讓匕首在指間轉了一圈向{target}賀勝", "dagger", nil, "hand mourning", w = 3 },
    { "高舉法杖朝{target}遙賀此戰告捷", "staff", nil, "hand mourning", w = 3 },
    { "拉低兜帽朝{target}露出早料到會贏的笑", "hood", nil, "hand face mourning", w = 2 },
    { "藉著夜色悄然站到{target}身側", "night outdoors", "mounted", "body shout laugh", w = 2, weak = true },
})

add("mysterious", "victory", "speech", {
    { "勝者不必多言。" },
    { "聽，安靜下來了。" },
    { "該贏的，終究贏了。" },
    { "資歷不深，下手倒很老練。", "younger", "npc", w = 2 },
    { "影子裡看得清楚，你沒退縮。" },
    { "夜色會替我們收尾。", "night outdoors", w = 2 },
    { "這片土地記仇，快走。", "grim", "npc", w = 3 },
    { "同一面旗下，果然靠得住。", "guild", w = 2 },
})

add("jovial", "victory", "acts", {
    { "比手畫腳地向{target}重演剛才的招式", nil, nil, "hand body mourning" },
    { "假裝被勝利沖昏頭往{target}身上一倒", "companion", "mounted outofreach npc", "body contact mourning" },
    { "朝{target}吹了聲凱旋的口哨", nil, nil, "voice mourning" },
    { "扳著手指向{target}吹噓自己的戰功", nil, nil, "hand voice body mourning" },
    { "把盾牌敲得咚咚響向{target}慶功", "shield", nil, "hand mourning", w = 3 },
    { "策著坐騎原地打轉向{target}誇耀勝利", "mounted", nil, "body mourning", w = 2 },
    { "把頭盔拋高又接住朝{target}笑", "helmet", nil, "hand head face mourning", w = 2 },
    { "捧起雪朝{target}頭上一撒慶祝", "snow outdoors", "mounted outofreach npc", "hand weather mourning", w = 2 },
})

add("jovial", "victory", "speech", {
    { "快幫我記下來，本人打贏了！", nil, nil, "shout laugh" },
    { "剛剛我帥不帥？快說帥。" },
    { "打架結束，吹牛開始！", nil, nil, "shout" },
    { "幸好你在，不然我只能裝死。" },
    { "淋成落湯雞的英雄，也是英雄！", "rain", nil, "weather shout", w = 2 },
    { "公會傳說又多一章！", "guild", nil, "shout", w = 2 },
    { "贏是贏了，誰先去生個火啊？", "cold", "selfundead undead", "cold", w = 2 },
    { "新來的很會嘛，要不要收我為徒？", "younger", "npc", w = 2 },
})

add("noble", "thanks", "acts", {
    { "雙手抱拳向{target}一揖", nil, nil, "hand body" },
    { "雙手舉至額前向{target}致謝", nil, nil, "hand" },
    { "挺直背脊向{target}行了正式的謝禮", nil, nil, "body" },
    { "側身讓路向{target}致上謝意", nil, "mounted", "body" },
    { "解下佩劍橫捧著向{target}道謝", "sword", "mounted", "hand", w = 3 },
    { "起身讓出座位向{target}致謝", "inn", "mounted npc", "hand", w = 2 },
    { "隔著櫃檯向{target}端正行禮致謝", "counter", "mounted", "body", w = 2 },
    { "摘下手套向{target}伸手致謝", "gloves", nil, "hand", w = 2 },
})

add("noble", "thanks", "speech", {
    { "您費心了。" },
    { "此番情義，無以為報。" },
    { "請受我一拜。", nil, "mounted" },
    { "能得您相助，是我的福分。" },
    { "勞您費心照料牲口，感激不盡。", "stables", w = 2 },
    { "承您分享垂釣的門道，多謝。", "fisher", w = 2 },
    { "託您保管，我很放心，多謝。", "banker", w = 2 },
    { "林間得您相助，難能可貴。", "woods", "inn", w = 3 },
})

add("rough", "thanks", "acts", {
    { "朝{target}粗聲道了句多謝", nil, nil, "voice" },
    { "搔著臉頰朝{target}嘿嘿道謝", nil, nil, "hand face voice mourning" },
    { "拿肩膀頂了{target}一下當作道謝", nil, "mounted outofreach npc", "body contact" },
    { "指指{target}又拍拍自己胸口表示記在心裡", nil, nil, "hand" },
    { "把濕手在衣服上胡亂抹兩下才跟{target}緊緊一握", "rain", "mounted outofreach npc", "hand contact weather", w = 2 },
    { "扶著盾緣朝{target}咧嘴道謝", "shield", nil, "hand", w = 3 },
    { "拍拍腰間錢袋向{target}道謝並許下一頓酒", "belt", "innkeeper", "hand", w = 2 },
    { "招呼人給{target}添酒當謝禮", "inn", "mounted innkeeper", "hand mug voice", w = 2 },
})

add("rough", "thanks", "speech", {
    { "行啦，這恩我認了。", nil, nil, "laugh" },
    { "哎，麻煩你了。" },
    { "沒你我還真搞不定。" },
    { "回頭有好康的分你。" },
    { "牲口交給你我放心，謝啦。", "stables", nil, "laugh", w = 2 },
    { "聽你一說，魚都要上鉤了，謝啦。", "fisher", nil, "laugh", w = 2 },
    { "新來的挺懂事嘛，謝了。", "younger", "npc", w = 2 },
    { "一大早就麻煩你，夠意思。", "morning", w = 2 },
})

add("mysterious", "thanks", "acts", {
    { "指尖輕點眉心再指向{target}道謝", nil, nil, "hand head" },
    { "在掌心虛寫一字亮給{target}致謝", nil, nil, "hand" },
    { "湊近{target}耳邊道了聲謝", "known", "mounted outofreach npc", "voice head" },
    { "對著{target}緩緩閉眼致謝", nil, nil, "eyes" },
    { "將一小束乾藥草塞進{target}手中致謝", "herbs", "mounted npc", "hand contact craft", w = 3 },
    { "以法杖輕點兩下向{target}致謝", "staff", nil, "hand", w = 3 },
    { "微掀兜帽露出雙眼向{target}道謝", "hood", nil, "hand eyes", w = 2 },
    { "在櫃面用指節敲出暗號向{target}致謝", "banker", "mounted", "hand", w = 2 },
})

add("mysterious", "thanks", "speech", {
    { "這份人情，我收在最深處。" },
    { "不必解釋，好意我收到了。" },
    { "影子欠你的，我替它謝了。" },
    { "沒料到會是你。多謝。" },
    { "你的嘴想必跟金庫一樣緊。謝了。", "banker", w = 2 },
    { "熱天還肯出力，你藏著什麼秘方？謝了。", "hot", nil, "hot", w = 2 },
    { "初次相識就出手，有意思。多謝。", "stranger", "npc", w = 3 },
    { "黃昏的人情，天黑了也不忘。", "evening", w = 2 },
})

add("jovial", "thanks", "acts", {
    { "雙手捧心向{target}道謝", nil, nil, "hand" },
    { "拉著{target}的袖子連聲道謝", nil, "mounted outofreach npc", "hand contact voice" },
    { "扯開嗓子用唱的向{target}道謝", nil, nil, "voice" },
    { "裝模作樣地抹著淚向{target}道謝", nil, "selfundead", "hand face voice eyes" },
    { "喀地併攏靴跟向{target}道謝", "boots", "mounted selftauren", "body", w = 2 },
    { "脫下頭盔扣在胸前向{target}道謝", "helmet", nil, "hand head", w = 2 },
    { "拉開椅子硬把{target}按下要請客答謝", "inn known", "mounted npc outofreach", "hand contact", w = 3 },
    { "在鞍上手舞足蹈地向{target}道謝", "mounted", "selftauren", "body hand mourning", w = 2 },
})

add("jovial", "thanks", "speech", {
    { "哇，我該拿什麼報答你？" },
    { "你一出手，煩惱全跑光！", nil, nil, "shout" },
    { "這恩情我要裱起來掛牆上。" },
    { "天下第一好人就是你！", nil, nil, "shout" },
    { "你把牲口養得比我還胖，感恩！", "stables", "selfundead", "shout", w = 2 },
    { "魚兒見了你都自己跳上岸吧？謝啦！", "fisher", nil, "shout laugh", w = 2 },
    { "我的家當全靠你啦，大恩人！", "banker", nil, "shout laugh", w = 2 },
    { "精靈朋友出手相助，太感謝啦！", "elf", "selfelf", "shout", w = 2 },
})

add("noble", "farewell", "acts", {
    { "肅立向{target}舉手為禮辭別", nil, "mounted", "hand body" },
    { "雙手交疊腹前向{target}欠身辭行", nil, nil, "hand body laugh" },
    { "後退三步向{target}行禮辭別", nil, "mounted", "body" },
    { "向{target}道聲珍重才從容轉身", nil, "mounted", "voice body gone laugh", mute = true },
    { "扶正頭盔向{target}辭行", "helmet", nil, "hand head", w = 2 },
    { "按著劍柄向{target}告辭", "sword", nil, "hand", w = 3 },
    { "起身將座椅推回向{target}告辭", "inn", "mounted npc", "body hand", w = 2 },
    { "勒韁回身向{target}拱手辭別", "mounted", nil, "hand body", w = 3 },
})

add("noble", "farewell", "speech", {
    { "後會有日，請善自珍攝。" },
    { "能與您相聚片刻，是我的榮幸。" },
    { "此別之後，盼聞您安康。", nil, "undead" },
    { "但願重逢之日不遠。" },
    { "寄存之物，有勞您費心。告辭。", "banker", w = 2 },
    { "同袍珍重，旗下再會。", "guild", w = 3 },
    { "願牲口安穩，您也安好。", "stables", nil, "kind", w = 2 },
    { "願您日日滿載，就此別過。", "fisher", w = 3 },
})

add("rough", "farewell", "acts", {
    { "拿拇指朝身後一比跟{target}道別", nil, nil, "hand" },
    { "頭也不回地舉手向{target}晃了晃就走", nil, "mounted", "hand gone", mute = true },
    { "拍拍衣服跟{target}打聲招呼就動身", nil, nil, "hand voice" },
    { "走出兩步又朝{target}喊了聲下次見", nil, "mounted", "body voice", mute = true },
    { "蹲下把靴帶勒緊就跟{target}道別", "boots", "mounted selftauren", "body hand", w = 2 },
    { "朝{target}指指漸暗的天色示意該走了", "evening", "inn", "hand eyes", w = 2 },
    { "把空杯倒扣在桌上跟{target}道別", "inn", "mounted npc", "hand mug", w = 3 },
    { "縮著脖子朝{target}擺手道別", "cold", "selfundead", "hand cold", w = 2 },
})

add("rough", "farewell", "speech", {
    { "先撤啦。" },
    { "有緣再碰頭。" },
    { "不囉嗦了，走。" },
    { "少惹麻煩啊。" },
    { "天都亮了，各忙各的吧。", "morning", w = 2 },
    { "那些牲口記得餵飽啊，走了。", "stables", w = 2 },
    { "大魚留一條給我，走啦。", "fisher", nil, "laugh", w = 3 },
    { "再杵著就凍僵了，走啦。", "cold", "selfundead npc", "cold laugh", w = 2 },
})

add("mysterious", "farewell", "acts", {
    { "側身讓陰影遮住半張臉向{target}作別", nil, nil, "head shout laugh" },
    { "伸指在半空畫個圓向{target}約定重逢", nil, nil, "hand eyes" },
    { "低語一句便與{target}錯身而去", nil, "mounted outofreach", "voice gone", mute = true },
    { "將掌心覆上心口再翻向{target}作別", nil, nil, "hand" },
    { "拄著法杖朝{target}頷首辭行", "staff", "mounted", "hand head", w = 3 },
    { "拉起兜帽遮住面容向{target}道別", "hood", nil, "hand head", w = 2 },
    { "拐進巷口前朝{target}豎起一指作別", "city", "inn mounted", "hand body gone", mute = true, w = 2 },
    { "豎起衣領向{target}低聲道別", "rain outdoors", "inn", "hand voice weather shout laugh", w = 2 },
})

add("mysterious", "farewell", "speech", {
    { "該散了。" },
    { "下次，換你先找到我。" },
    { "別問歸期。" },
    { "願你的影子一直跟著你。", nil, "selfundead undead" },
    { "天色不等人，我先走了。", "evening", w = 2 },
    { "帳目的事，只當沒提過。", "banker", w = 3 },
    { "林子在聽，改日再談。", "woods", "npc", w = 3 },
    { "城裡耳目多，各走各的吧。", "city", "npc", w = 2 },
})

add("jovial", "farewell", "acts", {
    { "學著說書人的腔調朝{target}道了聲再見", nil, nil, "voice" },
    { "單腳轉了個圈跟{target}道別", nil, "mounted selftauren", "body" },
    { "裝作被人拖走般跟{target}依依道別", nil, "mounted", "body voice" },
    { "朝{target}敬了個歪歪扭扭的軍禮道別", nil, nil, "hand" },
    { "敲敲頭盔當鐘聲跟{target}道別", "helmet", nil, "hand head", w = 2 },
    { "踩著鞍鐙站起身朝{target}喊再見", "mounted", nil, "body voice", w = 3 },
    { "揉個小雪團拋向{target}當作道別", "snow outdoors", "mounted npc", "hand weather", w = 2 },
    { "甩起斗篷擺出英雄退場的架勢跟{target}道別", "cloak", nil, "hand face", w = 2 },
})

add("jovial", "farewell", "speech", {
    { "掰掰，別太捨不得！", nil, nil, "shout" },
    { "本人要退場了，掌聲呢？" },
    { "下回見面記得誇我。" },
    { "趁沒人攔我，趕緊溜！", nil, nil, "shout" },
    { "晚安啦，夢到我算你賺到！", "night", "npc", "shout laugh", w = 2 },
    { "熱死了，我找水缸泡著去！", "hot", "npc", "shout", w = 2 },
    { "再會啦小老弟，別學我亂花錢！", "younger man", "npc", "shout laugh", w = 3 },
    { "掰啦，替我摸摸那些小可愛！", "stables", nil, "shout laugh", w = 2 },
})

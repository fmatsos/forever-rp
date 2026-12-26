local _, FRP = ...

-- Simplified Chinese: more acts and speeches for a toast, a victory, thanks and a farewell. Same format as Pieces.lua.

local add = FRP.addPieces("zh")

---------------------------------------------------------------- noble: 您

add("noble", "toast", "acts", {
    { "屈指在杯沿上轻叩两下邀{target}共饮", nil, nil, "hand mug" },
    { "碰杯时特意将杯口压得比{target}的低一分", nil, "outofreach", "hand mug alone" },
    { "先往{target}的杯中匀了些自己的酒", nil, "mounted", "hand mug" },
    { "举杯齐眉敬向{target}", nil, nil, "hand mug" },
    { "将兵器解下搁在一旁才向{target}举杯", "weapon", "mounted", "hand mug alone", w = 2 },
    { "催坐骑上前向{target}高擎酒囊致意", "mounted", nil, "hand mug flask body alone", w = 2 },
    { "捧杯离席走到{target}面前相敬", "inn", "mounted", "hand mug body alone", w = 2 },
    { "将酒囊在掌心焐暖了才敬与{target}", "cold", "selfundead", "hand mug flask cold alone", w = 3 },
})
add("noble", "toast", "speech", {
    { "这一杯，当由我敬您。", nil, nil, "water flask" },
    { "薄酒一杯，聊表心意。", nil, nil, "water flask" },
    { "但愿您所念之人，皆得平安。" },
    { "举杯之际，不论尊卑。", nil, nil, "water flask" },
    { "忙了一日，且饮此杯。", "evening", nil, "water flask", w = 2 },
    { "晨间不宜多饮，浅尝即止。", "morning", nil, "water flask", w = 2 },
    { "敬林中古木，它们见过太多离合。", "woods", nil, nil, w = 3 },
    { "身在这等险地，更当珍惜此刻。", "grim", nil, nil, w = 2 },
})
add("noble", "victory", "acts", {
    { "将右拳抵在额前向{target}行战礼", nil, nil, "hand head" },
    { "向{target}拱手把功劳尽数相让", nil, nil, "hand alone" },
    { "朗声为{target}喝了声彩", nil, nil, "voice mourning alone", mute = true },
    { "向{target}展颜一笑同庆此胜", nil, nil, "face mourning", weak = true },
    { "倒转长剑以剑柄向{target}致礼", "sword", nil, "hand", w = 2 },
    { "以拳叩盾向{target}致意", "shield", nil, "hand", w = 2 },
    { "勒住缰绳在鞍上向{target}振臂庆贺", "mounted", nil, "hand body mourning", w = 2 },
    { "替{target}扶正肩甲以贺得胜", "armored", "mounted outofreach npc", "hand contact", w = 2 },
})
add("noble", "victory", "speech", {
    { "此胜当记您首功。" },
    { "进退有度，您堪为表率。" },
    { "方才若有失礼之处，还望海涵。" },
    { "能与您同立于此，已是幸事。" },
    { "城里也不太平，幸好有您。", "city", nil, nil, w = 2 },
    { "暗夜难辨敌我，您出手却分毫不差。", "night", nil, nil, w = 2 },
    { "林木为证，您当得起英勇二字。", "woods", nil, nil, w = 3 },
    { "酷暑鏖战而气度不减，佩服。", "hot", nil, nil, w = 2 },
})
add("noble", "thanks", "acts", {
    { "双手交叠举至额前向{target}致谢", nil, nil, "hand head" },
    { "取出随身手札郑重记下{target}的名字以志恩情", nil, "mounted", "hand alone" },
    { "扶住{target}的双臂诚恳道谢", nil, "mounted outofreach npc", "hand contact alone" },
    { "向{target}一揖再揖郑重道谢", nil, "mounted", "hand body alone" },
    { "摘下头盔捧在臂弯向{target}道谢", "helmet", nil, "hand head", w = 2 },
    { "摘下手套以赤手紧握{target}的手道谢", "gloves", "mounted outofreach npc", "hand contact alone", w = 2 },
    { "手按剑柄向{target}低首称谢", "sword", nil, "hand head", w = 2 },
    { "撩起斗篷向{target}屈身称谢", "cloak", "mounted", "hand body", w = 3 },
})
add("noble", "thanks", "speech", {
    { "这番周全，实在难得。" },
    { "劳您费神，这份心意我领了。" },
    { "您本不必如此，却仍出手相助。" },
    { "这一回，实在是我欠您良多。" },
    { "寒天里仍肯相帮，感佩之至。", "cold", nil, nil, w = 2 },
    { "夜深犹蒙照拂，实在过意不去。", "night", nil, nil, w = 2 },
    { "您打理钱财一丝不苟，有劳了。", "banker", nil, nil, w = 3 },
    { "素昧平生而肯援手，这般胸襟少见。", "stranger", "npc", nil, w = 2 },
})
add("noble", "farewell", "acts", {
    { "向{target}长揖到底而后缓步离去", nil, "mounted", "body gone alone", mute = true },
    { "平举手掌向{target}作别良久方才放下", nil, nil, "hand alone" },
    { "抬手请{target}留步不必相送", nil, nil, "hand alone" },
    { "理正衣襟向{target}郑重辞行", nil, nil, "hand body alone" },
    { "在鞍上以手触额向{target}辞别", "mounted", nil, "hand head", w = 2 },
    { "以剑尖点地向{target}道别", "sword", "mounted", "hand", w = 2 },
    { "理了理手套向{target}告辞", "gloves", nil, "hand", w = 2 },
    { "拢紧斗篷向{target}道了声珍重便离去", "cold cloak", "mounted", "hand voice gone alone", mute = true, w = 3 },
})
add("noble", "farewell", "speech", {
    { "就到此处吧，望您勿怪。" },
    { "愿您夜夜安眠。", nil, "undead" },
    { "山高水长，各自保重。", nil, "npc" },
    { "他日若有所需，只管知会一声。" },
    { "晨光正好，愿您今日顺遂。", "morning", "rain snow sand", nil, w = 2 },
    { "酒馆暖和，您且宽坐，我先行了。", "inn", "npc", nil, w = 2 },
    { "有劳您照料坐骑，改日再会。", "stables", nil, nil, w = 3 },
    { "此地不祥，您切莫久留。", "grim", "npc", nil, w = 2 },
})

---------------------------------------------------------------- rough: 你

add("rough", "toast", "acts", {
    { "用牙咬掉瓶塞冲{target}晃了晃酒瓶", nil, nil, "hand mug flask alone" },
    { "拿袖子蹭蹭瓶口把酒递给{target}", nil, nil, "hand mug flask" },
    { "搂住{target}的肩膀非要一块儿干一杯", nil, "mounted outofreach npc stranger", "hand mug contact alone" },
    { "对着壶嘴灌了一口又把酒壶塞给{target}", nil, nil, "hand mug flask drunk alone" },
    { "连手套都懒得摘就抄起酒杯朝{target}一亮", "gloves", nil, "hand mug flask", w = 2 },
    { "抹掉胡子上的酒沫冲{target}亮出杯底", "beard", nil, "hand mug drunk", w = 2 },
    { "把空杯往桌上一扣跟{target}叫阵", "inn", "mounted", "hand mug drunk alone", w = 2 },
    { "拿手掌盖着杯口凑过去跟{target}碰杯", "rain", "mounted outofreach", "hand mug alone", w = 3 },
})
add("rough", "toast", "speech", {
    { "来，别光瞅着！", nil, nil, "hush" },
    { "这口归你，痛快点。", nil, nil, "water flask" },
    { "酒不好别怨我，心意是好的。", nil, nil, "water flask" },
    { "啥也不为，就是馋了。", nil, nil, "water flask" },
    { "一大早就开喝，够出息的。", "morning", nil, "water flask", w = 2 },
    { "你们兽人喝酒，从不含糊吧？", "orc", "selforc", "water flask", w = 2 },
    { "城里的酒兑水，凑合喝。", "city", nil, "water flask", w = 2 },
    { "矿灰呛了一嗓子，得拿酒冲冲。", "mining", nil, "water flask", w = 3 },
})
add("rough", "victory", "acts", {
    { "举拳朝天冲{target}吼了声痛快", nil, nil, "hand voice mourning alone", mute = true },
    { "双手叉腰冲{target}放声大笑", nil, nil, "hand voice mourning alone", mute = true },
    { "勾住{target}的脖子使劲晃了晃", nil, "mounted outofreach npc stranger", "hand contact mourning" },
    { "伸拳跟{target}对撞了一记", nil, "mounted outofreach", "hand contact" },
    { "把斧子往肩上一扛冲{target}挤挤眼", "axe", nil, "hand face", w = 2 },
    { "拿锤头在靴底磕了两下朝{target}咧嘴", "mace", "mounted selftauren selftroll", "hand face alone", w = 2 },
    { "把匕首在指间转了一圈冲{target}挑挑眉", "dagger", nil, "hand face alone", w = 2 },
    { "甩掉一把汗冲{target}嘿嘿直乐", "hot", "selfundead", "hand face hot mourning", w = 3 },
})
add("rough", "victory", "speech", {
    { "就这？我还没使劲呢。", nil, nil, "voice" },
    { "你手脚挺利索啊。" },
    { "干完收工！", nil, nil, "hush" },
    { "往后打架还叫上我。" },
    { "林子里动静闹大了，撤吧。", "woods", nil, nil, w = 2 },
    { "摸黑都能赢，咱可以啊。", "night", nil, nil, w = 2 },
    { "牛头人这身劲道，服了。", "tauren", "selftauren", nil, w = 3 },
    { "当街干了一架，够热闹的。", "city", nil, nil, w = 2 },
})
add("rough", "thanks", "acts", {
    { "抱起胳膊冲{target}咧嘴一笑表示领情", nil, nil, "hand face alone" },
    { "一拍大腿冲{target}连声道谢", nil, nil, "hand voice alone", mute = true },
    { "扯着嗓门冲{target}嚷了声谢", nil, nil, "voice alone", mute = true },
    { "冲{target}使劲拍了几下巴掌道谢", nil, nil, "hand alone" },
    { "从兜里摸出块亮石头塞给{target}当谢礼", "mining", "mounted", "hand craft alone", w = 2 },
    { "揪着胡子朝{target}瓮声瓮气地道了声谢", "beard", nil, "hand voice alone", mute = true, w = 2 },
    { "拿胳膊肘撑着柜台冲{target}道谢", "innkeeper counter", "mounted selfshort", "hand body", w = 2 },
    { "隔着雨朝{target}高高抬手道谢", "rain", nil, "hand", w = 2 },
})
add("rough", "thanks", "speech", {
    { "帮到点子上了！", nil, nil, "hush" },
    { "行，这情我认了。" },
    { "省了我老大力气。" },
    { "嘴上不说，心里记着呢。" },
    { "大清早的就麻烦你，对不住啊。", "morning", nil, nil, w = 2 },
    { "道行不深倒挺仗义，好样的。", "younger", "npc", nil, w = 2 },
    { "天这么冷还肯搭把手，够爷们。", "cold man", "npc", nil, w = 2 },
    { "钱搁你这儿，我睡得着。", "banker", "selfundead", nil, w = 3 },
})
add("rough", "farewell", "acts", {
    { "冲{target}响亮地打了声唿哨就走", nil, "selfundead", "voice gone alone", mute = true },
    { "拿胳膊肘拱了拱{target}算是作别", nil, "mounted outofreach npc", "hand contact" },
    { "伸个懒腰冲{target}摆摆手开溜", nil, "mounted", "hand body gone alone", mute = true },
    { "拿大拇指往身后一指跟{target}示意要走", nil, nil, "hand alone" },
    { "紧了紧靴带冲{target}挥手作别", "boots", "mounted selftauren", "hand body alone", w = 2 },
    { "冻得直跺脚还冲{target}摆手告别", "cold", "mounted selfundead", "hand body cold", w = 2 },
    { "把斧子别好冲{target}抬手作别", "axe", nil, "hand", w = 2 },
    { "拖着步子冲{target}有气无力地摆摆手走了", "afterfight", "mounted selfundead", "hand gone alone", mute = true, w = 3 },
})
add("rough", "farewell", "speech", {
    { "不磨叽了，走喽。" },
    { "你忙你的。" },
    { "改天接着唠。" },
    { "好好的啊，别逞能。" },
    { "天不早了，早点歇着。", "evening", nil, nil, w = 2 },
    { "林子密，别走岔了。", "woods", "npc", nil, w = 2 },
    { "前辈面前不敢多啰嗦，走了。", "seasoned", "npc", nil, w = 2 },
    { "公会里见，别装不认识。", "guild", "npc", nil, w = 3 },
})

---------------------------------------------------------------- mysterious: 你

add("mysterious", "toast", "acts", {
    { "将几滴酒洒在脚边才向{target}举杯", nil, "mounted", "hand mug hush alone" },
    { "以指尖蘸酒朝{target}虚画了一个记号", nil, nil, "hand mug alone" },
    { "从袖中摸出一只细颈小瓶请{target}共饮", nil, nil, "hand mug flask" },
    { "以杯掩住半张脸朝{target}致意", nil, nil, "hand mug face alone" },
    { "从兜帽的阴影里向{target}抬起酒杯", "hood", nil, "hand mug", w = 2 },
    { "往酒里捻了些草叶才递给{target}", "herbs", nil, "hand mug craft alone", w = 3 },
    { "将两只空杯并排摆在{target}面前缓缓斟满", "inn", "mounted", "hand mug hush alone", w = 2 },
    { "借着夜色把酒瓶无声地送到{target}手边", "night", "mounted", "hand mug flask hush alone", w = 2 },
})
add("mysterious", "toast", "speech", {
    { "这酒的来历，不提也罢。", nil, nil, "water flask" },
    { "喝下去，有些话就算立了誓。", nil, nil, "water flask" },
    { "杯中倒影，比人诚实。", nil, nil, "water flask" },
    { "为将要发生的事，先饮一口。", nil, nil, "water flask" },
    { "灯影摇晃，正好藏话。", "inn night", nil, nil, w = 2 },
    { "这地方的亡魂，也该分一口。", "grim", nil, nil, w = 3 },
    { "你们人类总爱问为什么。喝吧。", "human", "selfhuman", "water flask", w = 2 },
    { "初次对饮，名字可以先欠着。", "stranger", "npc", "water flask", w = 2 },
})
add("mysterious", "victory", "acts", {
    { "朝{target}无声地鼓了两下掌", nil, nil, "hand hush alone" },
    { "朝{target}摊开手掌又缓缓攥紧以示尘埃落定", nil, nil, "hand alone" },
    { "掸去袖口的灰朝{target}淡淡一笑", nil, nil, "hand face mourning alone", weak = true },
    { "朝{target}低声笑了笑仿佛早知胜负", nil, nil, "face voice mourning alone", mute = true },
    { "掀开兜帽让{target}看清自己难得的笑意", "hood", nil, "hand face mourning alone", w = 2 },
    { "以匕首尖轻点自己眉心向{target}致意", "dagger", nil, "hand head", w = 2 },
    { "将法杖首端朝{target}缓缓一倾以示敬意", "staff", nil, "hand", w = 3 },
    { "拾起一撮土任其从指缝漏下向{target}示意一切了结", "outdoors", "mounted", "hand hush alone", w = 2 },
})
add("mysterious", "victory", "speech", {
    { "结局比我梦见的要好。" },
    { "记住你刚才的样子。" },
    { "胜利从不白给，账日后再算。" },
    { "有双眼睛一直在看你。是我。" },
    { "月亮看见了，但它守口如瓶。", "night", "rain snow sand", nil, w = 2 },
    { "这片土地会记下这一笔。", "grim", nil, nil, w = 2 },
    { "古树低语，说你我命不该绝。", "woods", nil, nil, w = 3 },
    { "巨魔的门道，果然不浅。", "troll", "selftroll", nil, w = 2 },
})
add("mysterious", "thanks", "acts", {
    { "以指在空中缓缓朝{target}写下一个谢字", nil, nil, "hand hush alone" },
    { "用指尖在心口画了个圈向{target}致谢", nil, nil, "hand hush" },
    { "侧过身压低嗓音向{target}道了句谢", nil, nil, "body voice hush alone", mute = true },
    { "朝{target}虚虚一握将这份情收进怀里", nil, nil, "hand alone" },
    { "把一小束干草药放进{target}手里权作谢礼", "herbs", "mounted", "hand craft alone", w = 2 },
    { "将法杖横托掌上向{target}垂首称谢", "staff", nil, "hand head", w = 2 },
    { "用指节在柜台上轻叩三下向{target}称谢", "banker counter", "mounted", "hand", w = 3 },
    { "照着{target}传授的架势比划一遍以谢指点", "trainer", "mounted", "hand body alone", w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "你的名字，我记在不会丢的地方。" },
    { "你种下的东西，会发芽。" },
    { "帮我的缘由，我不问。这份情，我收下了。" },
    { "一只手的恩，两只手来还。" },
    { "夜里相助的人，我格外记得。", "night", nil, nil, w = 2 },
    { "落雪盖得住足迹，盖不住恩情。", "snow", nil, nil, w = 2 },
    { "侏儒的心思，比齿轮还细。", "gnome", "selfgnome", nil, w = 3 },
    { "生面孔里，难得有好心人。", "stranger", "npc", nil, w = 2 },
})
add("mysterious", "farewell", "acts", {
    { "朝{target}留下一抹意味深长的笑便转身离去", nil, "mounted", "face gone alone", mute = true },
    { "向{target}亮了亮空无一物的手掌便背身走开", nil, "mounted", "hand gone alone", mute = true },
    { "走出几步忽然回头朝{target}一颔首", nil, "mounted", "head body alone" },
    { "指指自己又指指远方向{target}示意就此别过", nil, nil, "hand alone" },
    { "朝{target}扬了扬斗篷一角便悄然走远", "cloak", "mounted", "hand body gone alone hush", mute = true, w = 2 },
    { "替{target}比了个辟邪的手势作别", "grim", nil, "hand hush", w = 2 },
    { "一步步退进雨幕朝{target}抬手作别", "rain", "mounted", "hand body gone alone", mute = true, w = 2 },
    { "以法杖轻叩地面向{target}辞行", "staff", "mounted", "hand", w = 3 },
})
add("mysterious", "farewell", "speech", {
    { "该忘的忘掉，该记的记牢。" },
    { "缘分未尽，你我还会再见。" },
    { "别回头找我。找不着的。" },
    { "睡觉时，也留一只耳朵醒着。", nil, "undead" },
    { "日头正亮，影子藏不住我了。走了。", "day outdoors", "rain snow sand", nil, w = 2 },
    { "城墙也有耳朵，换个地方再说。", "city", nil, nil, w = 2 },
    { "会里的暗号，别忘了。", "guild", "npc", nil, w = 3 },
    { "清晨的告别，最少人听见。", "morning", nil, nil, w = 2 },
})

---------------------------------------------------------------- jovial: 你

add("jovial", "toast", "acts", {
    { "左右手各执一杯自己先碰一下再分给{target}", nil, "mounted", "hand mug alone" },
    { "清清嗓子摆出要念长篇祝词的架势朝{target}举杯", nil, nil, "hand mug voice alone", mute = true },
    { "把酒瓶抛起又手忙脚乱接住才敬{target}", nil, nil, "hand mug flask mourning alone" },
    { "翘着小指捏起酒杯冲{target}装斯文", nil, nil, "hand mug mourning alone" },
    { "摘下头盔当大海碗朝{target}一晃", "helmet", nil, "hand head mug alone", w = 2 },
    { "一手揉着腰一手朝{target}举起酒杯", "afterfight", nil, "hand mug body alone", w = 2 },
    { "在鞍上摇头晃脑地朝{target}高举酒杯", "mounted", nil, "hand head mug", mute = true, w = 2 },
    { "踩着拍子敲着酒杯邀{target}干一个", "inn", "mounted", "hand mug mourning alone", w = 3 },
})
add("jovial", "toast", "speech", {
    { "这杯要是不喝，它会伤心的。", nil, nil, "water flask" },
    { "祝你鞋里永远没石子！", nil, "tauren troll", "hush" },
    { "来来来，看谁的杯子先见底！", nil, nil, "hush water flask" },
    { "祝酒词我忘了，直接喝！", nil, nil, "hush water flask" },
    { "热得我只想泡进酒桶里！", "hot", "selfundead", "hush water flask", w = 2 },
    { "敬城里的好酒，和吓人的酒价！", "city", nil, "hush water flask", w = 2 },
    { "你们巨魔的酒，敢不敢让我尝一口？", "troll", "selftroll", "water flask", w = 3 },
    { "初次见面，先干为敬，再问大名！", "stranger", "npc", "hush water flask", w = 2 },
})
add("jovial", "victory", "acts", {
    { "原地转了个圈冲{target}张开双臂欢呼", nil, "mounted", "body hand mourning alone" },
    { "两手拢成喇叭冲{target}大喊赢啦", nil, nil, "hand voice mourning alone", mute = true },
    { "掰着手指头向{target}细数自己有多英勇", nil, nil, "hand mourning alone" },
    { "弯起胳膊鼓足了劲冲{target}显摆", nil, nil, "hand body mourning alone" },
    { "把盾牌顶在脑袋上朝{target}得意地晃悠", "shield", nil, "hand head mourning alone", w = 2 },
    { "把头盔往天上一抛冲{target}欢呼", "helmet", nil, "hand head voice mourning alone", mute = true, w = 2 },
    { "催着坐骑朝{target}蹦跶两下庆功", "mounted", nil, "body mourning alone", w = 2 },
    { "扯起斗篷当战旗朝{target}呼啦啦地挥舞", "cloak", nil, "hand body mourning alone", w = 3 },
})
add("jovial", "victory", "speech", {
    { "记下来没有？我可不演第二遍！", nil, nil, "hush" },
    { "咱俩这配合，能去卖艺了。" },
    { "我宣布，咱们赢得真漂亮！", nil, nil, "hush" },
    { "输的不是咱们，我反复确认过了。" },
    { "赢在大清早，一整天都顺了！", "morning", "selfundead", "hush", w = 2 },
    { "矮人一出手，对面直发愁！", "dwarf", nil, "hush", w = 3 },
    { "热死了热死了，赢得我直冒烟！", "hot", "selfundead", "hush", w = 2 },
    { "摸黑打赢，我自己都不敢信！", "night", nil, "hush", w = 2 },
})
add("jovial", "thanks", "acts", {
    { "朝{target}深鞠一躬险些把自己栽出去", nil, "mounted", "body alone", weak = true },
    { "张开胳膊作势要扑上去抱{target}道谢", nil, "mounted", "hand body alone" },
    { "朝{target}夸张地抹了把感动的泪花道谢", nil, "selfundead", "hand face alone" },
    { "朝{target}一口气说了十来个谢字", nil, nil, "voice alone", mute = true },
    { "当街冲{target}高喊三声多谢", "city", "inn", "voice alone", mute = true, w = 2 },
    { "把最得意的鱼漂郑重其事地送给{target}", "fishing", "mounted", "hand craft alone", w = 2 },
    { "拽着缰绳让坐骑也朝{target}低头道谢", "mounted", nil, "hand body alone", w = 2 },
    { "敲着桌子拖长调子向{target}高唱谢词", "inn", "mounted", "hand voice alone", mute = true, w = 3 },
})
add("jovial", "thanks", "speech", {
    { "哎呀，这怎么好意思！下回还来啊？" },
    { "你帮我这一回，我夸你一整天。" },
    { "感动得我都不会贫嘴了。差一点。" },
    { "好人呐！快让我记住这张脸。" },
    { "大晚上还肯帮我，你不困啊？", "night", "undead", nil, w = 2 },
    { "精灵果然讲究，帮人都帮得这么好看！", "elf", "selfelf", "hush", w = 2 },
    { "侏儒出手，又快又巧，谢啦！", "gnome", "selfgnome", "hush", w = 3 },
    { "这么热还帮忙，你也不怕化了！", "hot", "undead", "hush", w = 2 },
})
add("jovial", "farewell", "acts", {
    { "一步三回头地冲{target}挥手作别", nil, "mounted", "hand head gone alone", mute = true },
    { "揪着{target}的衣角装作依依不舍又松开", nil, "mounted outofreach npc stranger", "hand contact alone" },
    { "扮个苦瓜脸冲{target}挥手道别", nil, nil, "hand face" },
    { "抡圆了胳膊冲{target}划了个大圈告别", nil, nil, "hand alone" },
    { "从盾牌后面探出脑袋冲{target}挥手告辞", "shield", "mounted", "hand head alone", w = 2 },
    { "催着坐骑兜了一圈才冲{target}挥别", "mounted", nil, "hand body alone", w = 2 },
    { "走到门口又探回脑袋冲{target}摆手", "inn", "mounted", "hand head alone", w = 3 },
    { "缩着脖子搓着手冲{target}蹦跳着告别", "cold", "mounted tauren selftauren", "hand body cold alone", w = 2 },
})
add("jovial", "farewell", "speech", {
    { "散了散了，有缘再聚！", nil, "npc", "hush" },
    { "我要走了，快说你舍不得。" },
    { "不许在背后夸我，要夸当面夸！", nil, nil, "hush" },
    { "祝你出门就捡钱！", nil, "npc", "hush" },
    { "一大早就道别，今天可真够赶的！", "morning", nil, "hush", w = 2 },
    { "你们牛头人走路可看着点，别踩我！", "tauren selfshort", "npc", "hush", w = 2 },
    { "你把炉子烧旺点，我还来蹭！", "smith", nil, "hush", w = 3 },
    { "林子里有精灵盯着，我先溜啦！", "woods", "selfelf elf", "hush", w = 2 },
})

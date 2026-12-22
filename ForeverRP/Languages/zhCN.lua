local _, FRP = ...

-- Simplified Chinese (zhCN), written in the language: dev/LANGUAGES.md.
-- Address: the noble tone says 您, the three others 你 (as the client's people do).
-- Acts and manners are narration without a subject; the manner goes before the act and carries its own 「，」
-- when it needs one. A manner of speaking follows the act and ends in 道, so it also fits before a question.
-- uses, beyond LANGUAGES.md: air (adverbial 地 or 着) and yi (以) keep two alike turns apart, bu, full and slow
-- two that would contradict each other; deuil (joy against mourning), hush (silence against a shout), water and
-- flask (what is drunk from).
-- Voices are shared by the four tones: a line with 你 has no = "noble" (or needs rustre).

---------------------------------------------------------------- Grammar

local grammar = {
    open = "：“", close = "”", date = "%Y/%m/%d", stop = "。", comma = "", voiced = "，", mannerFirst = true, glued = true, list = "、",
    pairs = true, common = FRP.wordSet("一个 自己 一声 一下 起来 我们 没有 什么 这个 今天 咱们 这么 那么 你的 我的 他们"),
    inn = { "旅店", "旅馆", "酒馆" },
    forbidden = { "等级", "任务", "副本", "地下城", "声望", "玩家", "经验值", "荣誉击杀", "崇拜", "崇敬", "npc" },
}

-- Client titles, anywhere in them; the first match wins: a fishing or smithing trainer counts for the craft.
local roles = {
    anywhere = true,
    { "aubergiste", "旅店老板", "调酒师", "酒吧招待", "女招待", "招待员" },
    { "banquier", "银行" },
    { "ecurie", "兽栏", "狮鹫管理员", "双足飞龙管理员", "角鹰兽管理员", "蝙蝠管理员" },
    { "pecheur", "钓鱼", "渔具" },
    { "forgeron", "铁匠", "锻造", "铸甲" },
    { "maitre", "训练师", "武器大师" },
    { "marchand", "商", "军需官" },
    { "garde", "卫兵", "守卫", "卫士", "哨兵", "巡山人", "步兵", "蛮兵", "看守", "守夜人", "巡逻", "斥候" },
}

---------------------------------------------------------------- Interface

local ui = {
    HELP = "/frp：角色档案 | /frp help：本帮助 | probe：探测客户端 | rate：插件消息速率测试（给自己发30条） | ping [whisper <名字>|yell|party|guild]：请其他 Forever RP 用户回应 | click：聊天测试窗口（会发送一条可见的表情） | simulate：模拟地下城与首领战限制 | log：最近的日志",
    PROBE_DONE = "探测结果已保存（API %d/%d）。请重载界面或退出游戏，再到服务器上读取。",
    PROBE_WAIT = "已给自己发送消息，接下来%d秒内记录回应。",
    RATE_DONE = "速率测试：发出%d条，接受%d条，收到%d条，首次拒绝：%s。",
    PING_SENT = "已发送 ping %s，频道 %s（结果 %s）。",
    PONG = "%s通过%s回应，用时%d毫秒（Forever RP %s）。",
    NO_TARGET = "没有选中玩家，也没有输入名字。",
    LOCKDOWN = "插件消息目前被封锁（首领战、PvP 比赛或受限地图）。",
    CLICK_TITLE = "Forever RP：聊天测试",
    CLICK_PLAIN = "普通按钮",
    CLICK_SECURE = "安全宏",
    CLICK_HINT = "每个按钮都会点头并发送一行表情，附近的玩家看得见。",
    CLICK_TEXT = "缓缓点了点头。",
    CLICK_RESULT = "点击 %s：表情 %s，聊天行 %s，回显 %d，拦截 %d。",
    SIMULATE_START = "正在模拟限制（约15秒）。要测试身份读取，请先选中一名玩家。",
    SIMULATE_DONE = "模拟结果已保存，设置已恢复。",
    SIMULATE_COMBAT = "战斗中无法进行：请等战斗结束后再试。",
    SHEET_TITLE = "Forever RP",
    WHY = "缘由？",
    BACK = "返回",
    IDENTITY = "身份",
    GESTURES = "举止",
    STATUS_RP = "扮演中",
    STATUS_OPEN = "欢迎结识",
    STATUS_HRP = "暂离角色",
    ID_NAME = "使用的名字（留空则用角色名）",
    ID_TITLE = "头衔",
    ID_LOOK = "第一印象（旁人一眼能看到的）",
    TONE = "口吻：",
    TONE_AUTO = "随性格而定",
    SAVE = "保存",
    GESTURE_HINT = "写下你自己的句子，一行一句，用 /e 说出（以动作开头）。留空则使用%s口吻的句子：\n%s",
    IGNORE = "不理会",
    REPLIES = "回应",
    TOKEN_ALL = "整个类别",
    RESET = "还原",
    REPLY_CURRENT = "当前提供：%s %s",
    REPLY_FROM_DEFAULT = "（默认）",
    REPLY_FROM_KIND = "（随类别）",
    REPLY_FROM_EMOTE = "（本表情专设）",
    REPLY_EMOTES = "提供的游戏表情（最多%d个）：",
    REPLY_GESTURES = "提供的句子：",
    REPLY_FULL = "最多%d个表情。",
    NEW_GESTURE = "新建",
    NEW_GESTURE_NAME = "我的举止%d",
    DELETE = "删除",
    CUSTOM_HINT = "你自创的举止：在上方命名，在下方写句子，一行一句，用 /e 说出（以动作开头）。",
    REPLY_TO = "也用来回应：",
    TODAY = "今天",
    YESTERDAY = "昨天",
    DAYS_AGO = "%d天前",
    MET_M = "你曾在%s遇见过他（%s）。",
    MET_F = "你曾在%s遇见过她（%s）。",
    COMPANION_M = "一位同路的伙伴。",
    COMPANION_F = "一位同路的伙伴。",
    WHY_HINT = "取消勾选，这件事就不再被人提起。隐去的事迹依然影响性格。",
    WHY_AXES = "善 / 恶 %+.2f · 守序 / 混乱 %+.2f · 凭据 %d",
    FACT_AXES = "善 %+d，秩序 %+d",
    BEFORE_INSTALL = "安装插件之前",
    SINCE = "自%s起",
    TOO_COMMON = "太过寻常，不值一提",
    TOO_EARLY = "为时尚早，还无人提起",
    NOTORIETY = "名望 %d",
    SOURCE_HK = "荣誉消灭 %d 次",
    SOURCE_DK = "非荣誉消灭 %d 次",
}

---------------------------------------------------------------- Legend

local catalog = {}
local function tell(id, text, epithet, past) catalog[id] = { text = text, epithet = epithet, past = past } end

local cities = {
    [72] = { "暴风城的人们", "暴风城" }, [47] = { "铁炉堡的矮人们", "铁炉堡" },
    [69] = { "达纳苏斯的暗夜精灵", "达纳苏斯" }, [54] = { "诺莫瑞根的侏儒们", "诺莫瑞根" },
    [76] = { "奥格瑞玛的兽人们", "奥格瑞玛" }, [81] = { "雷霆崖的牛头人", "雷霆崖" },
    [68] = { "幽暗城的被遗忘者", "幽暗城" }, [530] = { "暗矛巨魔", "暗矛部族" },
}
for id, city in pairs(cities) do
    local people, of = city[1], city[2]
    tell("city" .. id .. "_honored", people .. "见了{他|她}，总会热情招呼。")
    tell("city" .. id .. "_revered", people .. "已经把{他|她}当作可以托付的人。")
    tell("city" .. id .. "_exalted", people .. "早就把{他|她}看作自家人。", of .. "之友")
end

tell("argent_honored", "银色黎明知道，{他|她}是靠得住的人。")
tell("argent_exalted", "银色黎明的勇士里，数得上{他|她}一个。", "黎明勇士")
tell("cenarion_honored", "塞纳里奥议会的德鲁伊说起{他|她}，语气很是敬重。")
tell("cenarion_exalted", "塞纳里奥议会把{他|她}看作荒野的守护者。", "荒野守护者")
tell("timbermaw_friendly", "木喉要塞的熊怪肯让{他|她}从自家地界上走过。")
tell("timbermaw_exalted", "木喉要塞的熊怪待{他|她}如同族人。", "熊怪之友")
tell("timbermaw_hated", "木喉要塞的熊怪一提起{他|她}，记得的只有血债。")
tell("bloodsail_friendly", "血帆海盗把{他|她}算作朋友。")
tell("bloodsail_honored", "听说{他|她}已经向血帆海盗宣誓效忠。", "血帆{兄弟|姐妹}")
tell("bootybay_hated", "在藏宝海湾，人人提起{他|她}的名字都要啐上一口。")
tell("bootybay_exalted", "在藏宝海湾，{他|她}赊账也没人多话。")
tell("ravenholdt_honored", "有传言说，{他|她}进得了拉文霍德庄园的门。")
tell("ravenholdt_exalted", "据说拉文霍德对{他|她}再没有什么秘密。", "拉文霍德之影")
tell("thorium_honored", "瑟银兄弟会很看重{他|她}的手艺。")
tell("thorium_exalted", "瑟银兄弟会已经接纳{他|她}入会。", "瑟银{兄弟|姐妹}")
tell("hydraxian_revered", "据说海达希亚水元素肯把秘密说给{他|她}听。")
tell("zandalar_honored", "赞达拉部族认可{他|她}的本事。")
tell("darkmoon_exalted", "{他|她}是暗月马戏团的老主顾了。")
tell("nozdormu_honored", "据说诺兹多姆的子嗣一直留意着{他|她}。")

local fields = { alterac = { "奥特兰克山谷", 730, 729 }, warsong = { "战歌峡谷", 890, 889 }, arathi = { "阿拉希盆地", 509, 510 } }
for key, field in pairs(fields) do
    for i = 2, 3 do tell(key .. "_" .. field[i], "{他|她}在" .. field[1] .. "的厮杀中证明过自己。") end
end

tell("smith_1", { "常能听见{他|她}在铁砧前敲敲打打。", "{他|她}的双手熟知铁锤的分量和炉火的热度。" })
tell("smith_2", "{他|她}打的刀剑，行家一眼就认得出。", "锻造大师")
tell("mining_1", { "{他|她}的手上总沾着矿洞里的尘土。", "常有人看见{他|她}扛着矿锄从坑道里出来。" })
tell("mining_2", "据说{他|她}闭着眼睛也能找到矿脉。")
tell("herbs_1", "路边的草药，{他|她}大多叫得出名字。")
tell("herbs_2", "没有哪株草能瞒得过{他|她}。")
tell("skinning_1", "{他|她}剥起兽皮来，一点料子都不糟蹋。")
tell("skinning_2", "猎户们说起{他|她}的剥皮刀，无不佩服。")
tell("alchemy_1", "{他|她}的衣服上有股硫磺和药瓶的气味。")
tell("alchemy_2", "{他|她}配的药剂，卖得比同样重的金子还贵。", "炼金大师")
tell("enchanting_1", "{他|她}的指尖还留着符文的微光。")
tell("enchanting_2", "据说{他|她}能把魔法牢牢缚在钢铁上。")
tell("engineering_1", "{他|她}手里总有件工具，脑子里总有个主意。")
tell("engineering_2", "{他|她}的发明，连加基森都有人谈论。")
tell("leather_1", "{他|她}的手上带着鞣过皮子的气味。")
tell("leather_2", "{他|她}做的皮货，不输给任何名家作坊。")
tell("tailoring_1", "{他|她}拿得起针线。")
tell("tailoring_2", "{他|她}做的衣料，连宫廷里都有人打听。")
tell("cooking_1", "营火边上，大家都盼着{他|她}掌勺。")
tell("cooking_2", "据说哪家旅店的饭菜都比不过{他|她}的手艺。")
tell("firstaid_1", { "{他|她}懂得怎么包扎伤口。", "{他|她}身上总带着裹伤的布条。" })
tell("firstaid_2", "欠{他|她}一条命的人，可不止一个。")
tell("fishing_1", "常能看见{他|她}在水边握着鱼竿。")
tell("fishing_2", "酒馆里总有人讲起{他|她}钓上来的大鱼。")

tell("hk_1", "{他|她}早就跟{enemy}交过手。")
tell("hk_2", "{他|她}是同{enemy}周旋多年的老兵。")
tell("hk_3", "{enemy}的队伍里，听见{他|她}的名字都要胆寒。", "{enemy}克星")
tell("dk_1", "有人指责{他|她}对无辜之人下过手。", nil, "有人指责{他|她}从前对无辜之人下过手。")
tell("dk_2", "据说{他|她}的手上沾着无辜者的血。", nil, "据说{他|她}从前杀害过无辜的人。")
tell("q_deeprun_rats", "据说是{他|她}赶走了矿道地铁里的老鼠。", nil, "据说很久以前，是{他|她}赶走了矿道地铁里的老鼠。")
tell("q_vancleef", "据说范克里夫倒下的时候，{他|她}就在场。", nil, "据说当年范克里夫倒下的时候，{他|她}就在场。")

local character = {
    [1] = { [1] = "正直忠诚", [0] = "善良慷慨", [-1] = "慷慨却不服管束" },
    [0] = { [1] = "看重规矩", [-1] = "叫人捉摸不透" },
    [-1] = { [1] = "冷酷无情", [0] = "行事毫无顾忌", [-1] = "无法无天、十分危险" },
}

local P, V = {}, {}

---------------------------------------------------------------- 粗犷：你

P.rustre = {
acts = {
    { "朝{cible}竖起两根手指晃了晃", nil, "present", "main" },
    { "冲{cible}点了点头", nil, nil, "tete" },
    { "朝{cible}扬了扬下巴", nil, nil, "tete" },
    { "含含糊糊地跟{cible}打了个招呼", nil, nil, "voix air", mute = true },
    { "冲{cible}哼了一声算是问好", nil, nil, "voix", mute = true },
    { "在{cible}面前站住脚", nil, "monte", "corps", weak = true },
    { "大咧咧地拦在{cible}跟前", nil, "monte pnj", "corps air", weak = true },
    { "走到{cible}身边放慢了脚步", nil, "auberge monte pnj", "corps", weak = true },
    { "在{cible}肩上拍了一巴掌", "connu", "monte trophaut", "main contact" },
    { "扬起手招呼{cible}", nil, "present", "main" },
    { "把手在裤子上蹭了蹭伸向{cible}", nil, "monte pnj", "main contact" },
    { "上上下下打量着{cible}", "inconnu", "pnj", "yeux air", weak = true },
    { "从坐骑上低头冲{cible}示意", "monte", nil, "tete", w = 2 },
    { "敲敲桌子招呼{cible}过来", "auberge", "monte pnj", "main", w = 2 },
    { "往{cible}的柜台上一靠", "comptoir", "monte", "corps main", weak = true, w = 2 },
    { "等着{cible}手里的锤声停下来", "forgeron", "monte", "yeux air", weak = true, w = 2 },
    { "笑着朝{cible}伸出拳头要碰", "ami", nil, "main", w = 2 },
    { "单手叉腰瞅着{cible}", nil, nil, "main yeux air", weak = true },
},
manners = {
    { "板着脸", nil, "ami", "mine air" }, { "咧嘴一笑，", nil, nil, "mine" }, { "一副懒得动弹的样子，", nil, "ami", "mine" },
    { "抱着胳膊", nil, nil, "main air" }, { "揉了揉鼻子，", nil, "moimort", "main" }, { "眯起眼睛", "inconnu", nil, "yeux" },
    { "喜色藏都藏不住，", "ami", nil, "mine", w = 2 }, { "哈着白气", "froid", "moimort", "froid air", w = 2 },
    { "抹了把额头上的汗，", "chaud", "moimort", "main chaud", w = 2 }, { "忍住一个哈欠，", "matin", "moimort", "voix", w = 2 },
    { "捻着须梢", "barbe", nil, "main air", w = 2 }, { "揉着惺忪的眼睛", "nuit", "moimort", "main yeux", w = 2 },
    { "坐在鞍上", "monte", nil, "corps", w = 2 }, { "掸掸手上的煤灰，", "forge", nil, "main metier", w = 2 },
    { "粗声粗气地说道", nil, nil, "voix", voiced = true },
    { "随口甩出一句", nil, nil, "voix", voiced = true },
},
speech = {
    { "嘿，过得咋样？", nil, "inconnu" }, { "{salutation}啊。" }, { "哟，还活着呢。", "connu", "pnj mort" },
    { "面生啊。打哪儿来的？", "inconnu", "pnj" }, { "迷路了吧？你那张脸上写着呢。", "inconnu dehors", "pnj" },
    { "杵在这儿发什么呆呢？", nil, "pnj" }, { "气色不错嘛。", "connu", "pnj mort" }, { "又是你。咱俩这缘分甩都甩不掉。", "connu" },
    { "没出啥事吧？有事就吱声。", "connu" }, { "来啦！坐，坐。", "ami auberge", "pnj", nil, w = 2 },
    { "看见你这张脸，我就踏实了。", "ami" }, { "最近上哪儿野去了？", "connu", "pnj" },
    { "当心点，这地方可不好混。", "sombre", nil, nil, w = 2 }, { "冷死了，手脚都没知觉了。", "froid", "moimort", "froid", w = 2 },
    { "热死人了，嗓子直冒烟。", "chaud", "moimort", "chaud", w = 2 }, { "黑灯瞎火的，别一个人瞎逛。", "nuit dehors", "pnj", nil, w = 2 },
    { "起得够早的啊。", "matin", "pnj" }, { "一天又混过去了，该喝一口了。", "soir", "pnj", nil, w = 2 },
    { "没别的事，露个脸而已。" }, { "缺帮手就喊一声。", nil, "pnj" }, { "今天手气咋样？" },
    { "个头不大，精神头倒足。", "petit inconnu", "moipetit pnj" }, { "脖子都仰酸了，你坐下说话。", "grand moipetit", "pnj monte", nil, w = 2 },
    { "矮人跟矮人，说话就是痛快。", "nain moinain", nil, nil, w = 2 }, { "侏儒啊？我得看着点脚底下。", "gnome", "moignome pnj", nil, w = 2 },
    { "在精灵里头，你算顺眼的了。", "elfe inconnu", "moielfe pnj", nil, w = 2 }, { "这么大个子，一顿得吃多少啊。", "tauren", "moitauren pnj", nil, w = 2 },
    { "法师？别拿我试你那些咒语。", "mage", "pnj", nil, w = 2 }, { "让你那恶魔离我远点儿。", "demoniste", "pnj", nil, w = 2 },
    { "你那野兽不咬人吧？", "chasseur", "pnj", nil, w = 2 }, { "手别往我兜里伸，有话好说。", "voleur", "pnj", nil, w = 2 },
    { "这身铁壳子够晃眼的。", "maille", "pnj" }, { "挂了彩头一个找你，记住了啊。", "soigneur", "pnj", nil, w = 2 },
    { "一看就是新手，机灵点。", "jeune", "pnj", nil, w = 2 }, { "你可不是一般人，教我两手。", "aguerri", "pnj", nil, w = 2 },
    { "自家兄弟，可别装不认识。", "guilde homme", nil, nil, w = 2 }, { "自家姐妹，可别装不认识。", "guilde femme", nil, nil, w = 2 },
    { "我叫{moi}，记牢了。", "present" }, { "喊我{moi}就行，别整虚的。", "present" }, { "{moi}。多的废话没有。", "present" },
    { "我是{moi}，你叫啥？", "present", "pnj" }, { "{moi}，这名字你迟早还会听见。", "present" }, { "叫我{moi}。认识一下，不亏。", "present" },
    { "买卖还行吧？", "pnj" }, { "有啥新鲜事没有？", "pnj" }, { "腾个空，说两句。", "pnj" }, { "我又来了，不欢迎啊？", "pnj bienvu", nil, nil, w = 2 },
    { "你先忙你的，我不急。", "pnj" }, { "这地方还是老样子。", "pnj bienvu" }, { "跟你打听点事儿。", "pnj" },
    { "嚯，够忙的啊。", "pnj" }, { "辛苦了啊。", "pnj" },
    { "来一杯麦酒，少给我掺沫子。", "aubergiste", nil, "water flask", w = 2 }, { "还有空房没？我得眯一觉。", "aubergiste", "moimort", w = 2 },
    { "帮我瞧瞧这刃口，钝得不像话了。", "forgeron", nil, nil, w = 2 }, { "价钱实在点，别想宰我。", "marchand", nil, nil, w = 2 },
    { "见着啥鬼鬼祟祟的家伙没有？", "garde", nil, nil, w = 2 }, { "我那牲口劳你照看，手轻点。", "ecurie", nil, nil, w = 2 },
    { "教我一手，我皮糙肉厚。", "maitre", nil, nil, w = 2 }, { "今儿鱼咬钩不？", "pecheur", nil, nil, w = 2 },
    { "我那点家当还在吧？", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "一把搂住{cible}", nil, "monte trophaut", "main contact" }, { "拿肩膀撞了{cible}一下", nil, "monte trophaut petit", "corps contact", weak = true },
    { "照着{cible}后背就是一巴掌", nil, "monte trophaut", "main contact air" }, { "认出{cible}后乐得哼出声来", nil, nil, "voix", mute = true },
    { "张开胳膊迎向{cible}", nil, "monte", "corps main" }, { "认出{cible}后重重点了点头", nil, nil, "tete", weak = true },
    { "招手叫{cible}过来", nil, nil, "main", weak = true }, { "攥住{cible}的手死命摇晃", nil, "monte", "main contact" },
    { "给{cible}拖过来一把椅子", "auberge", "monte", "main", w = 2 }, { "见是{cible}便一把勒住缰绳", "monte", nil, "corps main", weak = true, w = 2 },
},
manners = {
    { "高兴劲儿全写在脸上，", nil, nil, "mine" }, { "歪着嘴一乐，", nil, nil, "mine air" }, { "手上也没个轻重，", nil, nil, "corps", after = "contact" },
    { "使劲吸了吸鼻子，", nil, "moimort", "voix" },
},
speech = {
    { "可算回来了！" }, { "你小子命还挺硬！", "homme", "mort" }, { "咋这会儿才露面？" }, { "害我白担心一场。" }, { "又见着你这张脸了，好事。" },
    { "哟，大人物驾到了。" }, { "我就知道你会回来，赌都敢打。" }, { "你不在，我都快闷出毛病了。" }, { "上回咱俩说到哪儿了？" }, { "一点没变，可惜啊。" },
    { "快说说，最近又揍谁了？" }, { "坐下，瞧你累得那样。", "auberge", "monte", nil, w = 2 },
    { "你还是这么小一只。", "petit", "moipetit", nil, w = 2 }, { "你是不是又长个儿了？", "grand moipetit", nil, nil, w = 2 },
    { "你那恶魔还没把你吃了啊？", "demoniste", nil, nil, w = 2 }, { "你那头野兽还好吧？", "chasseur", nil, nil, w = 2 },
    { "先把我钱袋还来，再让你抱。", "voleur", nil, nil, w = 2 }, { "族里那帮老家伙还问起你呢。", "nain moinain", nil, nil, w = 2 },
    { "跟你说，有个故事你非听不可。" }, { "没人吹牛给我听，怪想的。" }, { "这阵子钻哪儿去了？" }, { "还是那副德行，挺好。" },
    { "这一别，可走了不少路吧。" }, { "没你在，发牢骚都没人接茬。" }, { "攒了一肚子话，慢慢聊。" }, { "我就说你没那么容易倒下。" },
    { "你的位子一直给你留着呢。" },
} },
toast = {
acts = {
    { "拿杯子往{cible}的杯上哐地一碰", nil, "monte", "main chope" }, { "朝{cible}高高举起酒杯", nil, nil, "main chope full" },
    { "把一杯酒推到{cible}面前", "auberge", "monte", "main chope", w = 2 }, { "跟{cible}碰了个杯", nil, nil, "main chope" },
    { "仰脖干了一杯祝{cible}身子硬朗", nil, "mort", "main chope voix bu", mute = true }, { "给{cible}满上催着快喝", nil, "monte", "main chope" },
    { "把水袋递给{cible}", nil, "auberge", "main chope water" }, { "为{cible}拿杯底敲得桌子直响", "auberge", "monte", "main chope deuil" },
},
manners = {
    { "闷声不响地", nil, nil, "voix air", mute = true }, { "打着响亮的酒嗝，", "auberge", nil, "voix water", mute = true },
    { "拿袖子抹抹嘴，", nil, nil, "mine" }, { "也不怕洒出来，", "auberge", nil, "corps" }, { "半点规矩不讲，", nil, nil, "mine" },
},
speech = {
    { "满上，走一个！" }, { "喝，一口下去浑身舒坦。", nil, "chaud" }, { "一滴也别剩！" }, { "敬先走一步的那些家伙。", nil, nil, "deuil" }, { "敬咱这把老骨头还撑得住！" },
    { "辣嗓子的才是好酒。", nil, nil, "water" }, { "先喝了再说。" }, { "下一轮算你的。" }, { "敬打过的架，敬活着回来的人！" },
    { "看你渴得那样，拿着。" }, { "慢点喝，你还嫩着呢。", "jeune" }, { "懂喝酒的来了。", "nain", nil, "water", w = 2 },
    { "让我瞧瞧精灵顶不顶得住麦酒。", "elfe", "moielfe", "water", w = 2 }, { "这杯子比你脑袋还大。", "gnome", "moipetit", "water flask", w = 2 },
    { "别往我杯里施法啊。", "mage", nil, "water flask", w = 2 }, { "天寒地冻，就靠这个了。", "froid", nil, "froid", w = 2 },
    { "这么热的天，谁能推得掉？", "chaud", nil, "chaud", w = 2 }, { "最后一杯。不对，倒数第二杯。", "nuit", nil, "water flask" }, { "敬咱们的战旗！", "guilde", nil, nil, w = 2 },
    { "一杯敬你，一杯敬我自己。", nil, nil, "water flask" }, { "喝光，我好再倒。" }, { "敬这两条腿，敬走过的路。" }, { "敬有债必还的好汉。" },
    { "敬屋顶、炉火和酒桶！", "auberge" }, { "明天的事，明天再愁。" }, { "愿咱的嗓子永远不干！" }, { "给惹过咱们的混蛋也来一杯。", nil, nil, "water flask" },
    { "一口解渴，两口解乏。" }, { "使点劲碰，听不见！" }, { "谁先趴下算谁输。", "auberge" }, { "你不喝，我可替你喝了。" },
    { "趁还有口气，喝！" },
} },
battle = {
acts = {
    { "在{cible}身旁把指节捏得咔咔响", nil, nil, "main" }, { "拿胳膊肘捅了捅{cible}", nil, "monte trophaut", "corps contact", weak = true },
    { "往手心啐一口朝{cible}招手", nil, nil, "main" }, { "抄起家伙挡在{cible}前头", nil, "monte", "main corps" },
    { "打手势让{cible}跟在后面", nil, "aguerri", "main" }, { "朝敌人那边努努嘴给{cible}看", nil, nil, "tete" },
    { "咬紧牙朝{cible}一点头", nil, nil, "mine yeux air" }, { "跟{cible}对了对拳头", nil, "monte trophaut", "main contact" },
},
manners = {
    { "紧了紧腰带，", nil, nil, "main" }, { "活动着肩膀", nil, nil, "corps air" }, { "斗志昂扬地笑着", nil, nil, "mine air" },
    { "两眼死盯着敌人，", nil, nil, "yeux air" },
},
speech = {
    { "给他们点颜色瞧瞧！" }, { "怕就躲我后头。", nil, "aguerri guerrier" }, { "先揍了再说。" }, { "最大的那个归我。" },
    { "别在我跟前碍事。" }, { "我要是趴下了，拉我一把。" }, { "好了没？我可好了。" }, { "来吧，速战速决。" }, { "有一场好打了。" },
    { "比这凶险的我也见过。" }, { "你只管放法术，剩下的归我。", "mage", nil, nil, w = 2 }, { "万一不妙，可得把我捞回来啊。", "soigneur", nil, nil, w = 2 },
    { "你我两个打头阵。", "guerrier", nil, nil, w = 2 }, { "你那野兽跟我先上。", "chasseur", nil, nil, w = 2 }, { "我引开他们，你捅后腰。", "voleur", nil, nil, w = 2 },
    { "管好你那恶魔，别咬着我。", "demoniste", nil, nil, w = 2 }, { "变头大熊，吓破他们的胆。", "druide", nil, nil, w = 2 }, { "看好了，跟着学。", "jeune", nil, nil, w = 2 },
    { "你走前头，让我开开眼。", "aguerri", nil, nil, w = 2 }, { "打膝盖，正合你的个头。", "gnome", "moipetit", nil, w = 2 }, { "他们的膝盖包在我身上。", "moipetit" },
    { "省点气力，待会儿再嚷嚷。" }, { "闪开点，我这一下抡得大。" }, { "冲进去，揍完，出来。" }, { "拳头早就痒痒了。" },
    { "听我的信号。信号就是我先冲。" }, { "地方腾宽点。" }, { "放心，有计划：揍他们。" },
    { "看样子要见血了。" },
} },
victory = {
acts = {
    { "在{cible}背上咚咚捶了两下", nil, "monte trophaut", "main contact" }, { "举着拳头看向{cible}", nil, nil, "main yeux air", weak = true },
    { "冲{cible}竖起大拇指", nil, nil, "main" }, { "喘着粗气冲{cible}直乐", nil, "moimort", "mine voix air", weak = true },
    { "收起家伙朝{cible}一点头", nil, nil, "main tete" }, { "跟{cible}啪地击了一掌", nil, "monte trophaut", "main contact" },
    { "一屁股坐下冲{cible}摆手", nil, "monte", "corps main" }, { "把水袋抛给{cible}", nil, nil, "main chope water" },
},
manners = {
    { "胡乱抹了把脑门，", nil, "moimort", "main" }, { "哈哈大笑着", nil, nil, "voix air deuil", mute = true }, { "上气不接下气地", nil, "moimort", "corps air" },
    { "揉着肩膀", nil, nil, "corps main air" },
},
speech = {
    { "摆平了！" }, { "瞧见没？我说啥来着。" }, { "活着就成。", nil, "moimort mort" }, { "不过如此嘛。" }, { "再来一场？" },
    { "打得漂亮，真心话。" }, { "打架就图这个痛快。" }, { "腿有点软，别往外说。", nil, "moimort" }, { "就算你没让我趴下吧。" }, { "走，喝酒去。" },
    { "刚才那一下，够劲。" }, { "看他们还敢不敢来。" }, { "伤着没？让我瞅瞅。" }, { "可算出了身汗。", nil, "moimort" }, { "数我放倒的最多，别数了。" },
    { "有你在后头，我打得放心。", "soigneur", nil, nil, w = 2 }, { "你那法术还真有两下子。", "mage", nil, nil, w = 2 },
    { "给你那野兽喂块肉吧。", "chasseur", nil, nil, w = 2 }, { "你这身板没白长。", "guerrier", nil, nil, w = 2 },
    { "谁敢小看咱们个头小？活该！", "petit moipetit", nil, nil, w = 2 }, { "新手能不掉头就跑，不赖。", "jeune" }, { "跟你这样的搭伙，省心。", "aguerri" },
    { "咱们这帮人，够硬吧？", "guilde", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "冲{cible}重重一点头", nil, nil, "tete", weak = true }, { "在{cible}肩上拍了两下", nil, "monte trophaut pnj", "main contact", weak = true },
    { "拿拳头捶捶胸口向{cible}道谢", nil, nil, "main" }, { "朝{cible}摆了个道谢的手势", nil, nil, "main" },
    { "笨手笨脚地向{cible}低了低头", nil, "monte", "tete corps air" }, { "比划着要请{cible}喝一杯", nil, nil, "main chope air" },
    { "在{cible}跟前直挠后脑勺", nil, nil, "main", weak = true }, { "朝{cible}随手敬了个礼", nil, nil, "main", weak = true },
},
manners = {
    { "一脸不好意思地", nil, nil, "mine air" }, { "不敢正眼看人，", nil, nil, "yeux" }, { "嘴上硬邦邦，心里倒实诚，", nil, nil, "mine" },
    { "干咳两声，", nil, nil, "voix" },
},
speech = {
    { "谢了。" }, { "欠你个人情。" }, { "这笔账我记着，早晚还。" }, { "你这人不赖。" }, { "肉麻话我不会说，谢了。" },
    { "多亏有你。" }, { "记下了。" }, { "下回换我帮你。" }, { "客套话就免了，反正谢啦。" }, { "这份情，拿酒还。", nil, nil, "water" },
    { "没有你，可就麻烦大了。" }, { "我这人嘴笨，心意到了就行。" }, { "有事喊一声，立马到。" }, { "够意思。" },
    { "买卖公道，谢了。", "marchand" }, { "这手艺，没得说。", "forgeron" }, { "招呼得周到，谢了啊。", "aubergiste", "moimort" },
    { "你教的，我拿身子记着。", "maitre" }, { "有你守着，这地方踏实。", "garde" },
    { "能治伤的手，谢多少回都不够。", "soigneur", nil, nil, w = 2 }, { "自家人就是靠得住。", "guilde" },
} },
farewell = {
acts = {
    { "朝{cible}胡乱挥挥手就走了", nil, "pnj monte", "main depart", mute = true }, { "背过身冲{cible}摆摆手走远了", nil, "monte", "main depart", mute = true },
    { "朝{cible}一扬下巴便上路了", nil, "auberge", "tete depart", mute = true }, { "在{cible}肩头拍了一下", nil, "monte trophaut pnj", "main contact", weak = true },
    { "冲{cible}点点头", nil, nil, "tete", weak = true }, { "扛起行囊看了看{cible}", nil, "monte", "corps yeux", weak = true },
    { "朝{cible}比了两根手指", nil, nil, "main", weak = true }, { "跟{cible}使劲握了握手", nil, "monte pnj", "main contact" },
    { "理着缰绳望向{cible}", "monte", nil, "main yeux air", weak = true, w = 2 },
},
manners = {
    { "头也不回地", nil, nil, "yeux air", after = "depart" }, { "装作没啥舍不得的样子，", nil, nil, "mine" }, { "吹着口哨", nil, nil, "voix air", mute = true },
    { "跺掉靴子上的泥，", nil, "monte moitauren moitroll", "corps" },
},
speech = {
    { "走了。" }, { "别死了啊。", nil, "mort pnj" }, { "回见。" }, { "保重，说正经的。" }, { "路上别摔个狗啃泥。", nil, "pnj" },
    { "活着回来见我。", nil, "mort pnj" }, { "先撤了，还有事。" }, { "下回喝一杯。", nil, nil, "water flask" }, { "快走吧，再磨蹭该舍不得了。" }, { "当心背后。" },
    { "太久不露面，我可去找你。", "ami", "pnj" }, { "走啦，看好你的货。", "marchand" }, { "炉火可别灭了。", "forgeron" },
    { "我那张床别让给别人。", "aubergiste", nil, nil, w = 2 }, { "站岗别打瞌睡。", "garde" }, { "天黑，看着脚下。", "nuit dehors", "pnj" },
    { "别冻着了。", "froid" }, { "挑阴凉地儿走。", "chaud" }, { "出门低头，别让角挂住门框。", "tauren auberge", nil, nil, w = 2 },
} },
} }

---------------------------------------------------------------- 高雅：您

P.noble = {
acts = {
    { "向{cible}郑重颔首", nil, nil, "tete" },
    { "抚胸向{cible}致意", nil, nil, "main corps" },
    { "向{cible}躬身行礼", nil, "monte", "corps" },
    { "抬手向{cible}致意", nil, nil, "main" },
    { "在{cible}面前端正了身姿", nil, "monte", "corps", weak = true },
    { "侧身为{cible}让路并微微欠身", nil, "monte", "corps tete" },
    { "以目光向{cible}致意", nil, nil, "yeux yi", mute = true },
    { "低声为{cible}念了一句祝福", nil, nil, "voix", mute = true },
    { "缓步走到{cible}面前", nil, "monte", "corps air", weak = true },
    { "向{cible}行了一个端正的军礼", "garde", nil, "main", w = 2 },
    { "在鞍上向{cible}欠身", "monte", nil, "corps", w = 2 },
    { "起身向{cible}见礼", "auberge", "monte pnj", "corps", w = 2 },
    { "向{cible}伸出右手", nil, "monte trophaut pnj", "main contact", weak = true },
    { "为{cible}拉开一把椅子", "auberge", "monte pnj", "main", weak = true, w = 2 },
    { "在{cible}的柜台前停步", "comptoir", "monte", "corps", weak = true, w = 2 },
    { "脱下手套向{cible}致意", nil, "monte", "main" },
    { "手按兵器向{cible}示敬", "moipaladin", "present", "main", w = 2 },
    { "向{cible}深深一揖", "aguerri", "monte", "corps main" },
},
manners = {
    { "神色庄重地", nil, nil, "mine air" }, { "面带温和的笑意，", nil, "moimort", "mine" }, { "从容地", nil, nil, "corps air" },
    { "理了理衣襟，", nil, nil, "main" }, { "目光沉静地", nil, nil, "yeux air" }, { "不失礼数地", nil, nil, "mine air" },
    { "难掩欣喜地", "ami", nil, "mine air", w = 2 }, { "拂去肩头的雪屑，", "froid", "monte", "main froid", w = 2 },
    { "拭去额角的汗水，", "chaud", "moimort", "main chaud", w = 2 }, { "扶正兜帽，", "nuit dehors", nil, "main tete", w = 2 },
    { "以平和的声音说道", nil, nil, "voix yi", voiced = true },
    { "恭敬地问道", nil, nil, "voix", voiced = true, asks = true },
},
speech = {
    { "愿您今日安好。", nil, "nuit" }, { "{salutation}，愿您诸事顺遂。" }, { "幸会，阁下。", "inconnu" },
    { "能与您结识，是我的荣幸。", "inconnu", "pnj" }, { "又见面了，您一向可好？", "connu" }, { "能再见到您，实在令人欣慰。", "connu" },
    { "老朋友，您让我惦念许久。", "ami" }, { "您的气色很好，我也就放心了。", "ami", "mort" },
    { "愿圣光照耀您的道路。", "moipaladin", nil, nil, w = 3 }, { "若有用得着我的地方，请尽管开口。" }, { "但愿今日待您宽厚。", nil, "nuit" },
    { "请恕我冒昧打扰。" }, { "愿先祖庇佑您与您的家人。" }, { "能在此地相逢，想必自有缘故。" },
    { "此地凶险，请您务必小心。", "sombre", nil, nil, w = 2 }, { "天寒露重，请多添件衣裳。", "froid", nil, "froid", w = 2 },
    { "烈日当头，请爱惜身子。", "chaud", nil, "chaud", w = 2 }, { "夜深了，您还在奔波吗？", "nuit", "pnj" },
    { "清晨相逢，是个好兆头。", "matin" }, { "暮色将临，愿您早得安歇。", "soir" },
    { "久仰矮人的信义，幸会。", "nain inconnu", "moinain pnj", nil, w = 2 }, { "群星在上，同胞安好。", "elfe moielfe", nil, nil, w = 2 },
    { "诺莫瑞根人的巧思，我向来佩服。", "gnome", "moignome pnj", nil, w = 2 }, { "愿大地之母看顾您。", "tauren", nil, nil, w = 2 },
    { "法师阁下，愿您学识日进。", "mage", "pnj", nil, w = 2 }, { "愿您的祷言总能得到回应。", "pretre", "pnj", nil, w = 2 },
    { "圣光的卫士，向您致敬。", "paladin", "pnj", nil, w = 2 }, { "荒野的朋友，愿林木常青。", "druide", "pnj", nil, w = 2 },
    { "您初上征途，便有这般胆气。", "jeune", "pnj", nil, w = 2 }, { "见您风采，便知身经百战。", "aguerri", "pnj", nil, w = 2 },
    { "同会之人，自当守望相助。", "guilde", nil, nil, w = 2 },
    { "在下{moi}，幸会。", "present" }, { "我是{moi}，愿为您略尽绵力。", "present" }, { "请容我自陈姓名：{moi}。", "present" },
    { "贱名不足挂齿，您唤我{moi}便好。", "present" }, { "{moi}，向您问安。", "present" }, { "在下{moi}，敢问阁下尊姓大名？", "present", "pnj" },
    { "叨扰了，您此刻可得空？", "pnj" }, { "近来可有什么消息？", "pnj" }, { "有您在此，令人安心。", "pnj" },
    { "愿您的营生兴旺。", "pnj" }, { "承蒙照应，我又来了。", "pnj bienvu", nil, nil, w = 2 }, { "您先忙，我在此稍候便是。", "pnj" },
    { "可否向您请教一事？", "pnj" }, { "辛劳一日，也请保重自己。", "pnj" },
    { "劳驾，可否赐一席歇脚之处？", "aubergiste", nil, nil, w = 2 }, { "想请您费心修整一下兵刃。", "forgeron", nil, nil, w = 2 },
    { "可否让我看看您的货品？", "marchand", nil, nil, w = 2 }, { "一方安宁，全赖诸位守护。", "garde", nil, nil, w = 2 },
    { "我的坐骑就托付给您了。", "ecurie", nil, nil, w = 2 }, { "愿得您指点一二。", "maitre", nil, nil, w = 2 },
    { "愿您今日鱼获丰足。", "pecheur", nil, nil, w = 2 }, { "寄存之物，有劳您看顾。", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "上前握住{cible}的双手", nil, "monte trophaut", "main contact" }, { "张开双臂迎向{cible}", nil, "monte", "corps main" },
    { "抚胸向{cible}深深一礼", nil, "monte", "main corps" }, { "含笑向{cible}颔首", nil, nil, "tete", weak = true },
    { "轻轻扶住{cible}的肩", nil, "monte trophaut", "main contact", weak = true }, { "起身迎接{cible}", "auberge", "monte", "corps", w = 2 },
    { "翻身下鞍迎向{cible}", "monte", nil, "corps", weak = true, w = 2 }, { "遥遥向{cible}举手致意", nil, nil, "main" },
},
manners = {
    { "喜形于色地", nil, nil, "mine air" }, { "眼中含着暖意，", nil, "moimort", "yeux air" }, { "一时忘了礼数，", nil, nil, "mine" },
    { "长舒一口气，", nil, "moimort", "voix" },
},
speech = {
    { "您平安归来，我心甚慰。" }, { "别来无恙？" }, { "一日不见，如隔三秋。" }, { "我时常想起您。" }, { "终于又见到您了。" },
    { "您不在的日子，此处冷清了许多。" }, { "愿这次能与您多叙片刻。" }, { "看到您安然无恙，再好不过。" }, { "故人重逢，实乃幸事。" },
    { "您的座位，我一直留着。", "auberge" }, { "请坐下，慢慢讲与我听。", "auberge", "monte" }, { "路途想必辛苦了。", nil, "pnj" },
    { "矮人的情谊，历久弥坚。", "nain moinain", nil, nil, w = 2 }, { "艾露恩又让你我相逢。", "elfe moielfe", nil, nil, w = 3 },
    { "圣光护佑，让您平安归来。", "moipaladin", nil, nil, w = 3 }, { "您的伙伴也一切安好吧？", "chasseur", nil, nil, w = 2 },
    { "今日能重逢，全是缘分。" }, { "您风采依旧。" }, { "先前的话，我们还未说完。" }, { "有您在侧，我便安心。" },
    { "但愿分别不再这样长久。" },
} },
toast = {
acts = {
    { "向{cible}举杯致敬", nil, nil, "main chope" }, { "双手捧杯敬向{cible}", nil, "monte", "main chope" },
    { "为{cible}斟满一杯", "auberge", "monte", "main chope", w = 2 }, { "与{cible}轻轻碰杯", nil, nil, "main chope" },
    { "起身为{cible}举杯", "auberge", "monte", "corps main chope" }, { "将水囊递与{cible}", nil, "auberge", "main chope water" },
    { "朝{cible}略一举杯便饮尽", nil, nil, "main chope voix bu", mute = true }, { "遥向{cible}举起酒杯", nil, nil, "main chope" },
},
manners = {
    { "郑重其事地", nil, nil, "mine air" }, { "含笑", nil, nil, "mine" }, { "姿态端庄地", nil, nil, "corps air" }, { "从容起立，", "auberge", "monte", "corps" },
},
speech = {
    { "敬您的健康。", nil, "mort" }, { "敬故人，敬新知。" }, { "愿和平长存。" }, { "敬那些未能归来的人。", nil, nil, "deuil" }, { "敬您的家人与故土。" },
    { "愿您前路光明。", nil, "pnj" }, { "为荣誉，干杯。", nil, nil, "water flask" }, { "请满饮此杯。", nil, nil, "water flask" }, { "愿此刻长留心间。" }, { "敬今日的相聚。" },
    { "愿我们再会之时，仍能对饮。" }, { "敬守望长夜之人。" }, { "为您的勇气，敬您一杯。", nil, nil, "water flask" }, { "先干为敬。" },
    { "敬炉火与屋檐。", "auberge" }, { "饮一杯暖暖身子吧。", "froid", nil, "froid water flask", w = 2 }, { "请饮一口解解暑气。", "chaud", "auberge", "chaud", w = 2 },
    { "敬矮人的好酒与好汉。", "nain", nil, "water", w = 2 }, { "敬群星与林海。", "elfe", nil, nil, w = 2 }, { "敬大地之母的恩赐。", "tauren", nil, nil, w = 2 },
    { "为圣光干杯。", "paladin moipaladin", nil, "water flask", w = 3 }, { "敬我们共守的旗帜。", "guilde", nil, nil, w = 2 },
    { "敬后起之秀。", "jeune" }, { "敬您多年的功勋。", "aguerri" },
} },
battle = {
acts = {
    { "举起兵器向{cible}致意", nil, nil, "main" }, { "与{cible}并肩而立", nil, "monte", "corps" }, { "向{cible}沉着地颔首", nil, nil, "tete air" },
    { "紧握{cible}的手", nil, "monte trophaut", "main contact" }, { "抚胸向{cible}立誓", nil, nil, "main", weak = true },
    { "上前一步护在{cible}身侧", nil, "monte", "corps" }, { "低声为{cible}祈福", nil, nil, "voix", mute = true },
    { "与{cible}对视片刻", nil, nil, "yeux", weak = true },
},
manners = {
    { "神情凛然地", nil, nil, "mine air" }, { "深吸一口气，", nil, "moimort", "voix" }, { "按住兵器，", nil, nil, "main" }, { "目视前方，", nil, nil, "yeux" },
},
speech = {
    { "愿与您共进退。" }, { "请多加小心。" }, { "为了荣誉！" }, { "我必护您周全。" }, { "愿胜利属于我们。" },
    { "进退之间，听凭您吩咐。" }, { "无论胜败，与您并肩是我之幸。" }, { "勿要轻敌。" }, { "勇气与您同在。" }, { "请随我来。", nil, "aguerri" },
    { "今日之战，当无愧于先人。" }, { "稳住阵脚，切莫冒进。" }, { "您的后背，交给我便是。" },
    { "愿圣光护佑我们。", "moipaladin", nil, nil, w = 3 }, { "法师阁下，请在后方施法。", "mage", nil, nil, w = 2 },
    { "我等的性命，托付给您了。", "soigneur", nil, nil, w = 2 }, { "勇士，请与我同为前锋。", "guerrier", nil, nil, w = 2 },
    { "请让您的猎兽守住侧翼。", "chasseur", nil, nil, w = 2 }, { "潜行之事，仰仗您了。", "voleur", nil, nil, w = 2 },
    { "别离我太远，一切有我。", "jeune" }, { "能与您这样的老兵同阵，幸甚。", "aguerri" }, { "同袍们，为了我们的旗帜！", "guilde", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "收起兵器向{cible}行礼", nil, nil, "main" }, { "抚胸向{cible}致敬", nil, nil, "main corps" }, { "向{cible}欣然颔首", nil, nil, "tete" },
    { "上前与{cible}握手相庆", nil, "monte trophaut", "main contact" }, { "气息未平便向{cible}欠身", nil, "monte moimort", "corps voix", weak = true },
    { "以赞许的目光看向{cible}", nil, nil, "yeux yi" }, { "将水囊递给{cible}", nil, nil, "main chope water" }, { "为{cible}掸去肩上尘土", nil, "monte trophaut pnj", "main contact", weak = true },
},
manners = {
    { "如释重负地", nil, nil, "mine air" }, { "拭去额头的汗水，", nil, "moimort", "main" }, { "面露欣慰之色，", nil, nil, "mine" }, { "稍稍平复气息，", nil, "moimort", "corps voix" },
},
speech = {
    { "打得漂亮，阁下。" }, { "胜利属于我们。" }, { "您没有受伤吧？" }, { "全赖您鼎力相助。" }, { "您的身手令人钦佩。" },
    { "总算平安过了这一关。" }, { "愿逝者安息。", nil, nil, "deuil" }, { "此战之后，当好生歇息。" }, { "与您并肩，实乃快事。" }, { "荣耀归于诸位。" },
    { "您临危不乱，难得。" }, { "且容我喘口气。" }, { "愿此后再无兵戈。" }, { "这一仗，值得铭记。" },
    { "圣光护佑，我们安然无恙。", "moipaladin", nil, nil, w = 3 }, { "您的法术精妙绝伦。", "mage", nil, nil, w = 2 },
    { "多蒙您妙手回护。", "soigneur", nil, nil, w = 2 }, { "您的锋芒，锐不可当。", "guerrier", nil, nil, w = 2 },
    { "初经战阵便如此镇定，可嘉。", "jeune" }, { "果然是百战之身。", "aguerri" }, { "诸位同袍，今日无愧于旗帜。", "guilde", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "向{cible}躬身致谢", nil, "monte", "corps" }, { "抚胸向{cible}道谢", nil, nil, "main corps" }, { "向{cible}颔首称谢", nil, nil, "tete" },
    { "郑重地向{cible}抱拳", nil, nil, "main air" }, { "双手握住{cible}的手", nil, "monte trophaut pnj", "main contact", weak = true },
    { "以感念的目光望着{cible}", nil, nil, "yeux yi air", weak = true }, { "在鞍上向{cible}欠身称谢", "monte", nil, "corps", w = 2 },
    { "向{cible}深施一礼", nil, "monte", "corps main" },
},
manners = {
    { "诚挚地", nil, nil, "mine air" }, { "神情恳切地", nil, nil, "mine air" }, { "心头一暖，", nil, "moimort", "voix air" }, { "不无动容地", nil, nil, "mine air" },
},
speech = {
    { "万分感谢。" }, { "您的恩情，我铭记在心。" }, { "承蒙援手，感激不尽。" }, { "此情我必当回报。" }, { "您费心了。" },
    { "若非有您，后果难料。" }, { "高义如此，令人敬佩。" }, { "请接受我的敬意。" }, { "言语难表谢意。" }, { "日后但有差遣，绝不推辞。" },
    { "您的善意，我不会忘。" }, { "有劳阁下。" }, { "得您相助，是我之幸。" },
    { "愿圣光回报您的善举。", "moipaladin", nil, nil, w = 3 }, { "多谢款待。", "aubergiste" }, { "好手艺，多谢您。", "forgeron" },
    { "有劳您招呼，多谢。", "marchand" }, { "多谢指点，受益良多。", "maitre" }, { "诸位辛劳，感念于心。", "garde" },
    { "多谢您悉心照看。", "ecurie" }, { "您医者仁心，感激不尽。", "soigneur", nil, nil, w = 2 }, { "同会之谊，尽在不言中。", "guilde" },
} },
farewell = {
acts = {
    { "向{cible}躬身作别", nil, "monte", "corps" }, { "抬手向{cible}道别", nil, nil, "main" }, { "向{cible}颔首告辞", nil, nil, "tete" },
    { "抚胸向{cible}辞行", nil, nil, "main corps" }, { "与{cible}郑重握别", nil, "monte trophaut pnj", "main contact" },
    { "向{cible}行礼后转身离去", nil, "monte", "corps depart", mute = true }, { "拨转坐骑回望{cible}一眼", "monte", nil, "yeux corps", weak = true, w = 2 },
    { "久久目送着{cible}", "ami", "pnj", "yeux air", weak = true },
},
manners = {
    { "略带不舍地", nil, nil, "mine air" }, { "整了整行装，", nil, nil, "main" }, { "礼数周全地", nil, nil, "corps air" }, { "目光温和地", nil, nil, "yeux air" },
},
speech = {
    { "后会有期。" }, { "愿您一路顺风。", nil, "pnj" }, { "恕我先走一步。" }, { "请多保重。" }, { "愿群星指引您。", "elfe" },
    { "期待与您再会。" }, { "愿前路无险。", nil, "pnj" }, { "就此别过，勿念。" }, { "代我向您的家人问安。", nil, "pnj" }, { "愿您归途平安。", nil, "pnj" },
    { "时候不早，我该动身了。" }, { "今日一叙，受益匪浅。" }, { "愿圣光与您同在。", "moipaladin", nil, nil, w = 3 },
    { "愿大地之母与您同行。", "tauren", nil, nil, w = 2 }, { "夜路难行，请留神脚下。", "nuit dehors", "pnj" }, { "风寒路远，请添衣。", "froid" },
    { "愿您生意兴隆。", "marchand" }, { "有劳诸位继续守望。", "garde" }, { "改日再来叨扰。", "aubergiste" }, { "愿炉火长明。", "forgeron" },
} },
} }

---------------------------------------------------------------- 神秘：你

P.mysterious = {
acts = {
    { "朝{cible}极轻地点了点头", nil, nil, "tete air" },
    { "竖起一指抵在唇边看向{cible}", nil, nil, "main hush" },
    { "注视着{cible}", nil, nil, "yeux air", weak = true },
    { "朝{cible}抬了抬两根手指", nil, "present", "main" },
    { "在{cible}身旁悄然停步", nil, "monte", "corps", weak = true },
    { "用只有{cible}听得见的气声问好", nil, nil, "voix", mute = true },
    { "向{cible}递去一个心照不宣的眼神", nil, nil, "yeux", mute = true },
    { "悄然出现在{cible}身侧", nil, "monte pnj auberge", "corps air", weak = true },
    { "朝{cible}抬手扶了扶兜帽", nil, "present", "main tete" },
    { "指尖轻敲桌面向{cible}示意", "auberge", "monte pnj", "main", w = 2 },
    { "勒住坐骑居高端详{cible}", "monte", nil, "yeux corps", weak = true, w = 2 },
    { "从阴影里向{cible}欠了欠身", "nuit", "monte", "corps", w = 2 },
    { "在{cible}的柜台上轻叩一指", "comptoir", "monte", "main", weak = true, w = 2 },
    { "侧过头打量着{cible}", "inconnu", nil, "tete yeux air", weak = true },
    { "朝{cible}意味深长地点头", "connu", nil, "tete mine air" },
    { "掌心朝下冲{cible}轻轻一按", nil, nil, "main" },
    { "倚着墙朝{cible}抬起眼皮", "ville", "monte", "yeux corps air" },
    { "半掩着脸向{cible}致意", nil, nil, "mine air" },
},
manners = {
    { "不动声色地", nil, nil, "mine air" }, { "似笑非笑地", nil, nil, "mine air" }, { "眼帘半垂，", nil, nil, "yeux" },
    { "先环顾了一圈，", nil, nil, "yeux tete" }, { "拢了拢斗篷，", nil, nil, "main" }, { "悄无声息地", nil, "monte", "corps air" },
    { "仿佛早有预料似的，", nil, nil, "mine" }, { "呵出一缕白雾，", "froid", "moimort", "froid voix", w = 2 },
    { "压低帽檐避开烈日，", "chaud", nil, "main chaud tete", w = 2 }, { "借着夜色", "nuit", nil, "corps air", w = 2 },
    { "压低声音道", nil, nil, "voix hush", voiced = true },
    { "停顿了很久，才开口道", nil, nil, "voix", voiced = true },
},
speech = {
    { "我们还会见面的。" }, { "{salutation}。或者说，但愿如此。" }, { "你来得正是时候。" },
    { "你的影子，比你先到一步。", "inconnu", "pnj" }, { "陌生的面孔，熟悉的气息。", "inconnu", "pnj" },
    { "别问我怎么认得你。", "connu" }, { "果然又是你。", "connu", "pnj" }, { "上次的事，我没有对任何人提起。", "connu", "pnj" },
    { "朋友不必多言，一眼就够了。", "ami" }, { "我正想着你，你就来了。", "ami" },
    { "有些路，只有走上去才看得见。" }, { "小心你身后。也小心身前。" }, { "今天的风，带着话来。", "dehors" },
    { "墙有耳朵，说话轻些。", "auberge" }, { "这座城里，秘密比人还多。", "ville" },
    { "这片土地记得太多事情。", "sombre", nil, nil, w = 2 }, { "寒意之中，藏着别的东西。", "froid", nil, "froid", w = 2 },
    { "热浪里看见的，未必是真的。", "chaud", nil, "chaud", w = 2 }, { "夜里出门的人，都有缘由。", "nuit", nil, nil, w = 2 },
    { "清晨的梦最准。你梦见了什么？", "matin" }, { "黄昏是交换秘密的好时候。", "soir" },
    { "矮人的酒量深，心事更深。", "nain", "moinain pnj", "water", w = 2 }, { "小个子往往看得最清楚。", "petit", "moipetit pnj", nil, w = 2 },
    { "千年的记性，记得住我吗？", "elfe", "moielfe pnj", nil, w = 2 }, { "你走得很慢，大地却听得很清。", "tauren", nil, nil, w = 2 },
    { "法术会留下气味。我闻到了。", "mage", nil, nil, w = 2 }, { "你身边那位，一直在听。", "demoniste", nil, nil, w = 2 },
    { "你的脚步很轻，可惜还不够。", "voleur", "pnj", nil, w = 2 }, { "你祈祷时，有人回答过吗？", "pretre", nil, nil, w = 2 },
    { "你的路才刚开头，慢些走。", "jeune", "pnj", nil, w = 2 }, { "你见过的东西，都写在眼睛里。", "aguerri", "pnj", nil, w = 2 },
    { "同一面旗下，不同的秘密。", "guilde", nil, nil, w = 2 },
    { "{moi}。记不记得住，随你。", "present" }, { "叫我{moi}。至少今天是。", "present" }, { "有人唤我{moi}，有人不敢唤。", "present" },
    { "{moi}。其余的，以后再说。", "present" }, { "这个名字只说一次：{moi}。", "present" }, { "{moi}。你的名字，我或许已经知道。", "present", "pnj" },
    { "听说了什么不该听的吗？", "pnj" }, { "不忙的话，有件小事请教。", "pnj" }, { "你什么都没看见，对吧？", "pnj" },
    { "老地方，老规矩。", "pnj bienvu", nil, nil, w = 2 }, { "忙你的，我只是看看。", "pnj" }, { "有些话，只能慢慢说。", "pnj" },
    { "你的消息总是很灵通。", "pnj" }, { "这里今天格外安静。", "pnj" },
    { "一个角落的位子，背靠墙。", "aubergiste", nil, nil, w = 2 }, { "这把刀，别问它的来历。", "forgeron", nil, nil, w = 2 },
    { "摆在外面的，想必不是全部吧？", "marchand", nil, nil, w = 2 }, { "昨夜没什么动静吗？当真？", "garde", nil, nil, w = 2 },
    { "牲口最清楚谁是坏人。", "ecurie", nil, nil, w = 2 }, { "教我那些书上没有的。", "maitre", nil, nil, w = 2 },
    { "水底下的事，你知道得最多。", "pecheur", nil, nil, w = 2 }, { "我的东西，没人打听过吧？", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "朝{cible}露出难得一见的笑意", nil, nil, "mine" }, { "用力握了握{cible}的手臂", nil, "monte trophaut", "main contact" },
    { "像早有预料般朝{cible}点头", nil, nil, "tete", weak = true }, { "为{cible}挪出身旁的位子", "auberge", "monte", "corps", w = 2 },
    { "两指轻点眉心向{cible}致意", nil, nil, "main" }, { "久久凝视着{cible}", nil, nil, "yeux air", weak = true },
    { "悄然走到{cible}身旁", nil, "monte", "corps", weak = true }, { "朝{cible}抬起手来掌心向上", nil, nil, "main", weak = true },
},
manners = {
    { "眼底闪过一丝暖意，", nil, "moimort", "yeux" }, { "嘴角微扬，", nil, nil, "mine" }, { "毫不意外地", nil, nil, "mine air" }, { "轻轻叹了口气，", nil, "moimort", "voix" },
},
speech = {
    { "你终究回来了。" }, { "我就知道。" }, { "别来无恙。" }, { "这些日子，我一直在听风声。" }, { "你的脚步声，我认得。" },
    { "路绕了一圈，又到了这里。" }, { "你变了一点。只有一点。" }, { "有件事，一直留着等你。" }, { "活着回来就好。别的不问。", nil, "mort" },
    { "有些人走了就不回来。你不是。" }, { "影子拉长了几回，你才露面。" }, { "你欠我一个故事。" }, { "坐近些，有话要说。", "auberge", "monte" },
    { "星象没有说错。", "nuit" }, { "你的老伙计还认得我吗？", "chasseur", nil, nil, w = 2 }, { "你那仆从看我的眼神没变。", "demoniste", nil, nil, w = 2 },
    { "艾露恩没有忘记我们。", "elfe moielfe", nil, nil, w = 3 }, { "地底的老话说：好友如矿脉。", "nain moinain", nil, nil, w = 2 },
    { "你不在时，这里发生了些事。" }, { "有人打听过你。我什么都没说。" }, { "缘分这东西，比锁链结实。" }, { "先别说话，让我看看你。" },
} },
toast = {
acts = {
    { "朝{cible}缓缓举了举杯", nil, nil, "main chope air" }, { "把一杯酒缓缓推向{cible}", "auberge", "monte", "main chope", w = 2 },
    { "以杯沿轻触{cible}的酒杯", nil, nil, "main chope yi" }, { "越过杯沿看着{cible}举杯", nil, nil, "main chope yeux air" },
    { "将一只旧酒壶递给{cible}", nil, nil, "main chope flask" }, { "朝{cible}一举杯便独自饮尽", nil, nil, "main chope voix bu", mute = true },
    { "一言不发地为{cible}斟酒", nil, "monte", "main chope voix air", mute = true }, { "冲着{cible}转了转手中的杯子", nil, nil, "main chope air" },
},
manners = {
    { "似笑非笑地", nil, nil, "mine air" }, { "慢条斯理地", nil, nil, "corps air" }, { "先嗅了嗅酒味，", nil, nil, "mine" }, { "扫了一眼四周，", nil, nil, "yeux" },
},
speech = {
    { "敬那些说不出口的事。" }, { "喝吧，没下毒。这回没有。" }, { "敬缺席的人。", nil, nil, "deuil" }, { "敬秘密，愿它们睡得安稳。" }, { "酒过三巡，真话自来。", nil, nil, "water" },
    { "敬下一个转角。" }, { "敬那些看着我们的眼睛。" }, { "只喝一杯。多了嘴会松。", nil, nil, "water flask" }, { "敬活下来的理由。" }, { "敬过去，它还没过去。" },
    { "为不必相问的交情。" }, { "愿杯底没有别的东西。", nil, nil, "water flask" }, { "敬月色。", "nuit" }, { "敬墙上的耳朵。", "auberge" },
    { "这一口，驱寒也驱鬼。", "froid", nil, "froid", w = 2 }, { "热天的酒，醉得快。", "chaud", nil, "chaud water", w = 2 },
    { "敬旗帜背后的无名者。", "guilde", nil, nil, w = 2 }, { "敬地底深处沉睡的东西。", "nain moinain", nil, nil, w = 3 },
    { "别让你的戏法碰我的杯子。", "mage", nil, "water flask", w = 2 }, { "敬你还不知道的事。", "jeune" }, { "敬你宁愿忘掉的事。", "aguerri" },
    { "敬今晚，明天难说。", "soir" }, { "你先喝。我看着。" },
} },
battle = {
acts = {
    { "朝{cible}比了个噤声的手势", nil, nil, "main hush" }, { "在{cible}身侧稳稳站定", nil, "monte", "corps air" },
    { "朝{cible}缓缓点头", nil, nil, "tete" }, { "在{cible}臂上画了个记号", nil, "monte trophaut", "main contact" },
    { "以眼神向{cible}指明方向", nil, nil, "yeux yi", mute = true }, { "用古语低声为{cible}念了一句", nil, nil, "voix", mute = true },
    { "掂着兵器朝{cible}一点头", nil, nil, "main yeux air", weak = true }, { "朝{cible}拉起了面巾", nil, nil, "main mine", weak = true },
},
manners = {
    { "神色难辨地", nil, nil, "mine air" }, { "侧耳倾听片刻，", nil, nil, "tete" }, { "屏住气息，", nil, "moimort", "voix" }, { "盯着暗处，", nil, nil, "yeux air" },
},
speech = {
    { "影子站在我们这边。" }, { "别出声，先看。" }, { "今天不是你的死期。", nil, "mort" }, { "有人会倒下。别是我们。" }, { "等他们先露破绽。" },
    { "记住退路。" }, { "风向变了，是时候了。" }, { "我见过这一幕。结局还行。" }, { "恐惧也有气味。别让他们闻到。" }, { "动手要快，忘掉要更快。" },
    { "你看前面，我看其余的。" }, { "若我消失了，不必找。" }, { "命数未定，刀还在手。" },
    { "你的法术，留到他们得意时。", "mage", nil, nil, w = 2 }, { "生死之间的门，你替我看着。", "soigneur", nil, nil, w = 2 },
    { "走在前面吧，铁壁。", "guerrier", nil, nil, w = 2 }, { "从他们看不见的那一侧下手。", "voleur", nil, nil, w = 2 },
    { "让你的猎兽闭上嘴。", "chasseur", nil, nil, w = 2 }, { "放出你的东西吧，我不看。", "demoniste", nil, nil, w = 2 },
    { "踩着我的脚印走。", "jeune" }, { "你带路，老手的眼睛亮。", "aguerri" }, { "夜色是最好的盔甲。", "nuit" },
} },
victory = {
acts = {
    { "朝{cible}微微颔首", nil, nil, "tete" }, { "收起兵器后望向{cible}", nil, nil, "main yeux", weak = true },
    { "抬指向{cible}虚点一下", nil, nil, "main" }, { "扶了{cible}一把", nil, "monte trophaut", "main contact", weak = true },
    { "向{cible}投去赞许的一瞥", nil, nil, "yeux" }, { "把一小瓶清水递给{cible}", nil, nil, "main chope water" },
    { "朝{cible}拂了拂衣上的灰", nil, "monte", "corps main", weak = true }, { "朝{cible}行了个古怪的礼", nil, nil, "main corps" },
},
manners = {
    { "气息丝毫不乱地", nil, "moimort", "voix air" }, { "若无其事地", nil, nil, "mine air" }, { "又环顾了一圈，", nil, nil, "yeux tete" }, { "擦净兵器，", nil, nil, "main" },
},
speech = {
    { "结束了。暂时的。" }, { "不出所料。" }, { "你比看上去难对付。" }, { "刚才那一下，不是运气吧？" }, { "死神今天空手而归。" },
    { "别回头看。走。" }, { "有些东西倒下了，有些醒了。" }, { "这事最好不要张扬。" }, { "你的血还是热的。很好。", nil, "mort" }, { "胜负早写好了，我们照着念。" },
    { "欠命运一次。" }, { "记住这份安静，它不长久。" }, { "留神，影子还在动。" }, { "做得干净。" },
    { "你的手在暗处也稳。", "voleur", nil, nil, w = 2 }, { "是你把我拉回了这一边。", "soigneur", nil, nil, w = 2 },
    { "你那火候，藏得够深。", "mage", nil, nil, w = 2 }, { "你的猎兽闻出了什么。", "chasseur", nil, nil, w = 2 },
    { "初次尝到的滋味，不会忘的。", "jeune" }, { "传闻没有夸大你。", "aguerri" }, { "同旗之下，自有默契。", "guilde", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "朝{cible}欠了欠身", nil, "monte", "corps" }, { "以两指轻触眉梢向{cible}致谢", nil, nil, "main yi" },
    { "向{cible}缓缓颔首", nil, nil, "tete" }, { "朝{cible}比了个古怪的手势", nil, nil, "main" },
    { "深深看了{cible}一眼", nil, nil, "yeux", weak = true }, { "用唇语向{cible}道了声谢", nil, nil, "voix", mute = true },
    { "朝{cible}抚胸片刻", nil, nil, "main corps" }, { "朝{cible}露出一丝感念的神色", nil, nil, "mine" },
},
manners = {
    { "声色不露地", nil, nil, "mine air" }, { "垂下眼帘，", nil, nil, "yeux" }, { "迟疑了一瞬，", nil, nil, "corps" }, { "少见地认真，", nil, nil, "mine" },
},
speech = {
    { "这份情，我记在暗处。" }, { "总有一天，你会收到回礼。" }, { "谢了。别声张。" }, { "你帮的，比你知道的多。" }, { "欠债的滋味，我不常尝。" },
    { "善意很少见。我认得它。" }, { "记下了，一笔一划。" }, { "将来某个夜里，我会到的。" }, { "你没问缘由。很好。" }, { "命运会替我记账。" },
    { "多谢。这话我不轻易出口。" }, { "你本可以袖手旁观。" }, { "我们两清的日子，还远。" },
    { "这手艺里藏着耐心。", "forgeron" }, { "货真价实，难得。", "marchand" }, { "这里的灯火，让人安心。", "aubergiste" },
    { "受教了。书上可没有这些。", "maitre" }, { "有你盯着，夜里睡得着。", "garde", "moimort" },
    { "会治伤的人，值得记在心里。", "soigneur", nil, nil, w = 2 }, { "矮人记恩，比记仇还久。", "nain moinain", nil, nil, w = 2 },
    { "圣光认得你的善举。", "moipaladin" }, { "同一面旗，不必言谢。可还是谢了。", "guilde" },
} },
farewell = {
acts = {
    { "朝{cible}点过头便拐进小巷", "ville", "monte", "tete depart", mute = true }, { "向{cible}一抬手便转身走远", nil, "monte", "main depart", mute = true },
    { "朝{cible}拉低兜帽", nil, nil, "main tete", weak = true }, { "向{cible}颔首作别", nil, nil, "tete" },
    { "在{cible}肩上轻轻一触", nil, "monte trophaut pnj", "main contact" }, { "临行前深深望了{cible}一眼", nil, nil, "yeux", weak = true },
    { "向{cible}欠身后退入阴影", "nuit", "monte", "corps depart", mute = true, w = 2 }, { "提醒似地朝{cible}竖起一指", nil, nil, "main air", weak = true },
},
manners = {
    { "一如来时般安静，", nil, nil, "corps" }, { "若有所思地", nil, nil, "mine air" }, { "拢紧斗篷，", nil, nil, "main" }, { "意味深长地", nil, nil, "mine air" },
},
speech = {
    { "再会。不会太久。" }, { "忘了见过我。" }, { "走你的路，别回头。", nil, "pnj" }, { "下次见面，或许换个名字。" }, { "保重。有人在看。", nil, "pnj" },
    { "路口左边那条，别走。", "dehors", "pnj" }, { "我该消失了。" }, { "愿影子护着你。" }, { "今天的话，出口即忘。" }, { "风会把消息带给我。" },
    { "后会有期，若星辰应允。" }, { "别相信太早到来的好运。" }, { "夜里锁好门。", "auberge" },
    { "愿艾露恩照看你的脚步。", "elfe moielfe", nil, nil, w = 3 }, { "黑夜是老朋友，替我问好。", "nuit" }, { "寒夜长，别睡在外头。", "froid", "pnj" },
    { "货色留好，我还会来。", "marchand" }, { "守好这道门。今晚尤其。", "garde" }, { "账上别写我的名字。", "aubergiste" },
    { "让炉子烧着，总有人要来。", "forgeron" },
} },
} }

---------------------------------------------------------------- 开朗：你

P.jovial = {
acts = {
    { "冲{cible}使劲挥了挥手", nil, "present", "main" },
    { "笑眯眯地朝{cible}点头", nil, nil, "tete mine air" },
    { "朝{cible}夸张地鞠了一躬", nil, "monte", "corps air" },
    { "乐呵呵地向{cible}问好", nil, nil, "voix air", mute = true },
    { "蹦到{cible}跟前", "petit moipetit", "monte moimort moitauren", "corps", weak = true, w = 2 },
    { "凑到{cible}身边", nil, "monte", "corps", weak = true },
    { "冲{cible}眨了眨眼", nil, nil, "yeux" },
    { "向{cible}摘下一顶看不见的帽子", nil, "present", "main" },
    { "朝{cible}张开双手晃了晃", nil, "present", "main" },
    { "冲{cible}竖起大拇指", "connu", "pnj", "main", weak = true },
    { "拍了拍身旁的空位招呼{cible}", "auberge", "monte pnj", "main", w = 2 },
    { "在鞍上歪着身子冲{cible}招手", "monte", nil, "main corps air", w = 2 },
    { "往{cible}的柜台上一趴", "comptoir", "monte", "corps", weak = true, w = 2 },
    { "朝{cible}递出右手", nil, "monte trophaut pnj", "main contact", weak = true },
    { "踮起脚尖朝{cible}张望", "moipetit grand", "monte", "corps yeux", weak = true, w = 2 },
    { "拿胳膊肘轻轻碰了碰{cible}", "ami", "monte trophaut", "corps contact", weak = true },
    { "朝{cible}打了个响指", nil, nil, "main" },
    { "笑着向{cible}行了个歪歪扭扭的礼", nil, nil, "main corps mine air" },
},
manners = {
    { "眉开眼笑地", nil, nil, "mine air" }, { "一脸灿烂地", nil, nil, "mine air" }, { "哼着小曲", nil, nil, "voix air", mute = true },
    { "晃着脑袋", nil, nil, "tete air" }, { "拍拍肚皮，", nil, "moimort", "main" }, { "脚步轻快地", nil, "monte moimort moitauren", "corps air" },
    { "乐得合不拢嘴，", "ami", nil, "mine", w = 2 }, { "缩着脖子直跺脚，", "froid", "monte moimort", "corps froid", w = 2 },
    { "拿手当扇子扇着风，", "chaud", "moimort", "main chaud air", w = 2 }, { "打着哈欠", "matin", "moimort", "voix air", w = 2 },
    { "笑呵呵地说道", nil, nil, "voix", voiced = true },
    { "清了清嗓子，煞有介事地道", nil, nil, "voix", voiced = true },
},
speech = {
    { "哎呀，今天运气不错！" }, { "{salutation}！吃了没？", nil, "moimort" }, { "嗨！笑一个，不收钱。" },
    { "新面孔！我最喜欢新面孔了。", "inconnu", "pnj" }, { "你看着像个有故事的人。", "inconnu", "pnj" },
    { "又碰上啦，你是不是跟着我？", "connu", "pnj" }, { "是你啊！气色好得很嘛。", "connu", "mort" }, { "我上回欠你的，没忘吧？忘了最好。", "connu", "pnj" },
    { "我最想见的人来了！", "ami" }, { "快来快来，想死你了。", "ami" },
    { "路上遇见人，总比遇见狼强。", "dehors", "pnj" }, { "我正闲得数石子呢。", "dehors", "pnj" },
    { "这地方阴森森的，搭个伴吧？", "sombre", "pnj", nil, w = 2 }, { "冻得我舌头都打结了！", "froid", "moimort", "froid", w = 2 },
    { "再热下去，我就熟了。", "chaud", "moimort", "chaud", w = 2 }, { "这么晚还不睡？跟我一样！", "nuit", "pnj", nil, w = 2 },
    { "起这么早，是床咬你了吗？", "matin", "pnj" }, { "天快黑了，肚子先知道了。", "soir", "moimort" },
    { "这儿的酒不错，我替你试过了。", "auberge", "pnj", "water" }, { "进城了！钱袋要遭殃喽。", "ville", "pnj" },
    { "矮人！想必知道哪儿有好酒？", "nain", "moinain pnj", "water", w = 2 }, { "侏儒朋友，今天炸了几回？", "gnome", "moignome pnj", nil, w = 2 },
    { "精灵啊，笑一笑又不会长皱纹。", "elfe", "moielfe pnj", nil, w = 2 }, { "你这身量，真适合遮太阳！", "tauren", "moitauren pnj nuit", w = 2 },
    { "法师！变块面包来尝尝？", "mage", "pnj", nil, w = 2 }, { "好乖的野兽！它不吃我吧？", "chasseur", "pnj", nil, w = 2 },
    { "等我先摸摸钱袋，再跟你握手。", "voleur", "pnj", nil, w = 2 }, { "有你在，我可以放心摔跤了。", "soigneur", "pnj", nil, w = 2 },
    { "小家伙，跟着我，包你迷路！", "jeune petit", "pnj moipetit" }, { "新手吧？别怕，我也常犯傻。", "jeune", "pnj", nil, w = 2 },
    { "哇，大行家！收不收徒弟？", "aguerri", "pnj", nil, w = 2 }, { "一家人！今天谁请客？", "guilde", nil, nil, w = 2 },
    { "我是{moi}，很好记吧？", "present" }, { "在下{moi}，迷路的本事一流。", "present" }, { "叫我{moi}，叫别的我不应。", "present" },
    { "{moi}！不是吹的，好人一个。", "present" }, { "{moi}，幸会幸会！", "present" }, { "我叫{moi}，你呢？快说快说。", "present", "pnj" },
    { "生意兴隆啊！", "pnj" }, { "有什么好听的闲话没有？", "pnj" }, { "忙着呢？那我只打扰一下下。", "pnj" },
    { "你最惦记的人回来啦！", "pnj bienvu", nil, nil, w = 2 }, { "今天也精神得很嘛。", "pnj" }, { "我来看看你还认不认得我。", "pnj bienvu" },
    { "问个事，保证不是借钱。", "pnj" }, { "干活别太拼，脸都皱了。", "pnj" },
    { "最好的那桶酒，藏哪儿了？", "aubergiste", nil, "water", w = 2 }, { "这玩意儿还有救吗？别摇头啊。", "forgeron", nil, nil, w = 2 },
    { "我只看不买。好吧，看情况。", "marchand", nil, nil, w = 2 }, { "别盯着我，我今天很乖。", "garde", nil, nil, w = 2 },
    { "我那宝贝坐骑没想我吧？", "ecurie", nil, nil, w = 2 }, { "老师，我这回真练过了！", "maitre", nil, nil, w = 2 },
    { "钓到什么了？靴子也算。", "pecheur", nil, nil, w = 2 }, { "我的钱生小钱了没有？", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "一下子扑过去抱住{cible}", nil, "monte trophaut", "main contact corps" }, { "冲{cible}又蹦又招手", nil, "monte moimort moitauren moiorc", "corps main deuil" },
    { "张开胳膊拦住{cible}", nil, "monte", "main", weak = true }, { "乐得直冲{cible}嚷嚷", nil, nil, "voix", mute = true },
    { "跟{cible}击了个掌", nil, "monte trophaut", "main contact" }, { "乐颠颠地打量着{cible}", nil, "monte", "corps yeux air", weak = true },
    { "给{cible}拉开椅子做了个请", "auberge", "monte", "main", w = 2 }, { "朝{cible}笑得见牙不见眼", nil, nil, "mine" }, { "老远就冲{cible}挥起了手", nil, nil, "main" },
},
manners = {
    { "喜出望外地", nil, nil, "mine air" }, { "笑得肩膀直抖，", nil, nil, "corps" }, { "怪腔怪调地吹着口哨，", nil, nil, "voix air", mute = true },
    { "揉揉眼睛，", nil, nil, "yeux" },
},
speech = {
    { "哈，你可算回来了！" }, { "我还以为你发财跑路了！" }, { "想我了没？说想了。" }, { "你一回来，天都亮堂了。", nil, "nuit" }, { "稀客稀客！" },
    { "快掐我一下，真是你？" }, { "你不在，我的笑话都没人捧场。" }, { "瘦了！走，吃饭去。", nil, "mort" }, { "好久不见，你还是没我好看。" },
    { "我攒了一箩筐闲话等你呢。" }, { "来，先抱一个再说。" }, { "活蹦乱跳的，太好了！", nil, "mort" }, { "坐！今天不醉不归。", "auberge", "monte" },
    { "你这小不点，一点没长。", "petit", "moipetit", nil, w = 2 }, { "蹲下蹲下，让我看看脸。", "grand moipetit", nil, nil, w = 2 },
    { "你家恶魔瘦了，虐待它了？", "demoniste", nil, nil, w = 2 }, { "你那毛茸茸的伙计呢？也想它了。", "chasseur", nil, nil, w = 2 },
    { "抱归抱，手别往我兜里伸。", "voleur", nil, nil, w = 2 }, { "老矮人没有白等的酒！", "nain moinain", nil, "water", w = 3 },
    { "可把我给盼来了！" }, { "走到哪儿都能撞见你，好事！" }, { "最近又闯什么祸了？快讲。" }, { "咱俩这交情，狗都拆不散。" },
} },
toast = {
acts = {
    { "朝{cible}高举起满满一杯", nil, nil, "main chope full" }, { "跟{cible}咣当碰了一杯", nil, nil, "main chope" },
    { "把酒杯塞进{cible}手里", nil, "monte trophaut", "main chope contact", weak = true }, { "给{cible}倒得满满当当", "auberge", "monte", "main chope full", w = 2 },
    { "爬上凳子向{cible}敬酒", "auberge moipetit", "monte", "corps main chope", w = 2 }, { "冲{cible}晃晃酒壶", nil, nil, "main chope deuil flask" },
    { "为{cible}一口闷了整杯", nil, nil, "main chope voix bu deuil", mute = true }, { "端着杯子朝{cible}扭了两步", nil, "monte moitauren", "main chope corps air deuil" },
},
manners = {
    { "兴高采烈地", nil, nil, "mine air" }, { "泼出小半杯，", nil, nil, "corps bu full water" }, { "打了个嗝，", "auberge", nil, "voix water" }, { "摇头晃脑地", nil, nil, "tete air" },
},
speech = {
    { "干杯！洒了的不算。", nil, nil, "water flask" }, { "敬咱们这张嘴！" }, { "喝！明天头疼明天说。" }, { "敬还没挨过的揍。" }, { "这杯敬你，下杯也敬你。", nil, nil, "water flask" },
    { "一口闷！我先看你闷。" }, { "敬好天气和坏主意。" }, { "愿酒桶永远见不着底！" }, { "敬钱袋，愿它胖起来。" }, { "喝完这杯，还有下一杯。", nil, nil, "water flask" },
    { "敬朋友！敌人自己倒酒去。", nil, nil, "water" }, { "敬我自己，顺便敬你。" }, { "最后一杯，我发誓。第三次发。", nil, nil, "water flask" },
    { "敬老板，愿他忘了记账。", "auberge" }, { "暖身子的好东西，信我。", "froid", nil, "froid", w = 2 }, { "再不喝就蒸干了！", "chaud", nil, "chaud", w = 2 },
    { "跟矮人拼酒，我图什么呀。", "nain", "moinain", "water", w = 2 }, { "侏儒喝一口，顶我喝一碗。", "gnome", "moignome", nil, w = 2 },
    { "精灵也划拳吗？我教你。", "elfe", "moielfe", nil, w = 2 }, { "敬咱们公会，一个不少！", "guilde", nil, nil, w = 2 },
    { "小口喝，别学我。", "jeune" }, { "敬前辈，酒钱也归前辈。", "aguerri", nil, "water" }, { "敬月亮，它还没喝醉。", "nuit" },
} },
battle = {
acts = {
    { "朝{cible}一笑并撸起袖子", nil, nil, "main" }, { "朝{cible}摆出一副英勇模样", nil, nil, "mine" }, { "在{cible}身边原地蹦了两下", nil, "monte moimort moitauren moiorc", "corps" },
    { "跟{cible}碰了碰拳", nil, "monte trophaut", "main contact" }, { "朝{cible}比了个加油的手势", nil, nil, "main" },
    { "拍拍{cible}的后背打气", nil, "monte trophaut", "main contact" }, { "朝{cible}身边又靠近半步", nil, "monte aguerri", "corps", weak = true },
    { "冲{cible}挤了挤眼睛", nil, nil, "yeux" },
},
manners = {
    { "摩拳擦掌地", nil, nil, "main air" }, { "强装镇定地", nil, nil, "mine air" }, { "活蹦乱跳地", nil, "monte moimort moitauren moiorc", "corps air" }, { "哼着跑调的战歌", nil, nil, "voix", mute = true },
},
speech = {
    { "上吧！输了算我没说。" }, { "打赢了我请客！打输了你请。" }, { "别紧张，我替咱俩紧张过了。" }, { "冲啊！但别冲太快。" }, { "谁先倒谁洗碗。" },
    { "我的腿说跑，我的嘴说上！" }, { "打完开饭，快点打。", nil, "moimort" }, { "记住，跑得快也是本事。" }, { "看我的！不行就看你的。" }, { "愿他们今天手滑。" },
    { "活着回来，听我吹牛。", nil, "mort" }, { "数人头了啊，不许赖账。" }, { "我有个妙计：别挨打。" },
    { "大盾牌，你走前面，请！", "guerrier", nil, nil, w = 2 }, { "我快趴下时，拉我一把啊。", "soigneur", nil, nil, w = 2 },
    { "火球瞄准点，别燎我眉毛。", "mage", nil, nil, w = 2 }, { "让你那宝贝先上，我殿后。", "chasseur", nil, nil, w = 2 },
    { "你绕后，我负责大喊大叫。", "voleur", nil, nil, w = 2 }, { "小家伙，躲我后头！", "jeune petit", "moipetit" },
    { "前辈，罩着我点！", "aguerri" }, { "低处归我，高处归你！", "moipetit" }, { "咱公会的脸面，靠你了！", "guilde", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "跟{cible}啪地一击掌", nil, "monte trophaut", "main contact deuil" }, { "冲{cible}跳起了得胜舞", nil, "monte", "corps main deuil" },
    { "朝{cible}竖起两个大拇指", nil, nil, "main" }, { "瘫坐在地朝{cible}傻笑", nil, "monte", "corps mine air deuil", weak = true },
    { "冲{cible}扮了个鬼脸", nil, nil, "mine deuil" }, { "把水壶扔给{cible}", nil, nil, "main chope water" },
    { "朝{cible}行了个浮夸的谢幕礼", nil, "monte", "corps" }, { "冲{cible}吹了声响亮的口哨", nil, nil, "voix", mute = true },
},
manners = {
    { "手舞足蹈地", nil, nil, "main corps air deuil" }, { "喘得像头牛似的，", nil, "moimort moitauren", "voix" }, { "得意洋洋地", nil, nil, "mine air deuil" }, { "抹着一脸灰", nil, nil, "main air" },
},
speech = {
    { "赢啦！我就没担心过。" }, { "哈哈，看见我那一下没有？" }, { "胳膊腿都在？清点完毕！" }, { "这一仗够我吹三年。" }, { "再来？不不不，说着玩的。" },
    { "打得好！主要是我好。" }, { "谁请客？别都看我。" }, { "我刚才是故意摔的。" }, { "他们跑得真有精神。" }, { "活着，还饿着，好极了。", nil, "moimort" },
    { "今晚的故事有着落了。" }, { "刚才闭眼打的，别告诉别人。" }, { "漂亮！给咱们鼓鼓掌。" },
    { "有你在，我摔了也不怕。", "soigneur", nil, nil, w = 2 }, { "法师大人，火候正好！", "mage", nil, nil, w = 2 },
    { "你一个人顶一堵墙啊。", "guerrier", nil, nil, w = 2 }, { "给你家伙计记一大功！", "chasseur", nil, nil, w = 2 },
    { "你刚才躲哪儿去了？教教我。", "voleur", nil, nil, w = 2 }, { "个头小，战果大！", "petit moipetit", nil, nil, w = 3 },
    { "首战告捷，值得喝一个！", "jeune" }, { "跟着你混，果然有肉吃。", "aguerri" }, { "咱们公会，天下第一！", "guilde", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "朝{cible}连连作揖", nil, "monte", "main corps" }, { "冲{cible}抛了个大大的笑脸", nil, nil, "mine" },
    { "朝{cible}夸张地抚胸道谢", nil, nil, "main corps air" }, { "使劲摇着{cible}的手", nil, "monte trophaut pnj", "main contact air", weak = true },
    { "冲{cible}猛点头", nil, nil, "tete", weak = true }, { "向{cible}献上一朵看不见的花", nil, nil, "main" },
    { "乐颠颠地向{cible}道谢", nil, nil, "voix air", mute = true }, { "冲{cible}竖起拇指谢过", nil, nil, "main" },
},
manners = {
    { "一副感动到不行的样子，", nil, nil, "mine" }, { "笑嘻嘻地", nil, nil, "mine air" }, { "吸着鼻子假装抹泪，", nil, "moimort", "main mine" }, { "摸摸后脑勺，", nil, nil, "main" },
},
speech = {
    { "太谢谢啦！" }, { "你真是个大好人。" }, { "这恩情，我拿笑话还。" }, { "帮大忙了！我正发愁呢。" }, { "谢啦，回头请你吃好的。" },
    { "你这么好，我会赖上你的。" }, { "我要把你的好事到处说。" }, { "感激不尽，钱就先欠着。" }, { "没有你，我可要出洋相了。" },
    { "好人有好报，报应马上到。" }, { "爱你这样的热心肠！" }, { "记你一功，记在心尖上。" }, { "谢了！下回换我显摆。" },
    { "有你招呼就是舒坦！", "aubergiste" }, { "这手艺，漂亮！", "forgeron" }, { "跟你做买卖，痛快！", "marchand" },
    { "学到了！脑袋有点胀。", "maitre" }, { "辛苦辛苦，有你们睡得香。", "garde", "moimort" }, { "有你照看，牲口都踏实。", "ecurie" },
    { "妙手仁心！佩服佩服。", "soigneur", nil, nil, w = 2 }, { "公会有你，是咱们赚了。", "guilde" },
} },
farewell = {
acts = {
    { "倒退着朝{cible}一路挥手", nil, "monte auberge", "main depart air", mute = true }, { "冲{cible}挥挥手一溜烟走了", nil, "monte", "main depart slow", mute = true },
    { "朝{cible}行了个滑稽的告别礼", nil, "monte", "corps" }, { "冲{cible}飞快地眨眨眼", nil, nil, "yeux air", weak = true },
    { "拍拍{cible}的胳膊", nil, "monte trophaut pnj", "main contact", weak = true }, { "背起行囊朝{cible}点点头", nil, nil, "tete", weak = true },
    { "在鞍上扭头冲{cible}挥手", "monte", nil, "main", w = 2 }, { "朝{cible}使劲摆了摆手", nil, nil, "main" },
},
manners = {
    { "依依不舍地", nil, nil, "mine air slow" }, { "哼着小调", nil, nil, "voix air", mute = true }, { "一步三回头地", nil, "monte", "tete air slow" }, { "笑着", nil, nil, "mine air" },
},
speech = {
    { "走啦，别太想我！" }, { "回见！我记性好，你跑不掉。" }, { "保重啊，胳膊腿都带齐。" }, { "我得走了，晚饭不等人。", nil, "moimort" }, { "下回见，记得带酒。", nil, nil, "water" },
    { "慢走！我先慢走。" }, { "别掉沟里了，我可不在旁边笑。", nil, "pnj" }, { "有空再来逗我玩。", nil, "pnj" }, { "好运！多出来的分我点。" }, { "拜别拜别，后会有期！" },
    { "迷路了就喊，我也帮不上。", nil, "pnj" }, { "活蹦乱跳地回来啊！", nil, "pnj mort" }, { "不送不送，你也别送。" },
    { "多穿点，冻僵了可不好抱。", "froid" }, { "找个阴凉地，别晒成肉干。", "chaud" }, { "黑灯瞎火的，踩稳喽。", "nuit dehors", "pnj" },
    { "赊的账下次一定！", "aubergiste" }, { "我走了，钱包谢谢你。", "marchand" }, { "站好岗啊，我会想你的长枪。", "garde" },
    { "替我亲一口我的坐骑。好吧，摸摸。", "ecurie" }, { "学完啦，溜了！", "maitre" },
} },
} }

---------------------------------------------------------------- 各族口音

V.Dwarf = {
manners = {
    { "捻了捻须梢，", "barbe", nil, "main" }, { "拍拍圆滚滚的肚皮，", nil, "noble", "main" },
    { "嗓门洪亮地说道", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "愿炉火常旺！", nil, nil, "hush" }, { "幸会，幸会！", nil, nil, "hush" }, { "铁砧要热，麦酒要凉！", nil, "chaud", "hush" }, { "卡兹莫丹向你问好！", nil, "noble", "hush" }, { "嘿，身子骨还好吧？", "rustre", "inconnu mort" },
        { "小伙子，来一口不？", "rustre homme" }, { "姑娘，来一口不？", "rustre femme" } },
    present = { { "铁炉堡的{moi}！", nil, nil, "hush" }, { "群山的子孙，{moi}。" }, { "{moi}，锤子和酒杯的朋友！", nil, nil, "hush water flask" }, { "{moi}，打山里来的。" },
        { "俺叫{moi}，请酒的时候记着点！", "rustre", nil, "hush water" } },
    friend = { { "以我的胡子起誓，可算见着了！", "barbe", nil, "hush" }, { "这张脸比麦酒还招人喜欢！", nil, nil, "hush water" }, { "山塌了，老交情也塌不了！", nil, nil, "hush" }, { "老天开眼，又碰上了！", nil, nil, "hush" },
        { "老伙计，你还硬朗着呢！", "rustre homme", "mort", "hush" }, { "好姑娘，可想死大伙了！", "rustre femme", nil, "hush" } },
    toast = { { "为铁炉堡干杯！", nil, nil, "hush water flask" }, { "不见杯底不罢休！", nil, nil, "hush water flask" }, { "泡沫归胡子，酒归肚子！", "barbe", nil, "hush water" }, { "敬山下的列祖列宗！", nil, nil, "hush" }, { "干了！嗝儿！", "rustre", nil, "hush" } },
    battle = { { "为了铁炉堡！", nil, nil, "hush" }, { "锤子底下不留情！", nil, nil, "hush" }, { "像岩石一样站稳喽！", nil, nil, "hush" }, { "先祖的铁锤与我们同在！", nil, nil, "hush" }, { "敲碎他们的脑壳！", "rustre", nil, "hush" } },
    victory = { { "铁炉堡万岁！", nil, nil, "hush" }, { "这一仗，对得起祖宗！", nil, nil, "hush" }, { "今晚麦酒加倍！", nil, nil, "hush water" }, { "好家伙，这一仗够扎实！", nil, nil, "hush" }, { "瞧见没？这就是矮人！", "rustre", nil, "hush" } },
    thanks = { { "这份情义，值得刻在石头上！", nil, nil, "hush" }, { "愿府上的酒桶永远不空！", nil, nil, "hush" }, { "矮人欠账，从来不赖！", nil, nil, "hush" }, { "这份情，一准还上！", nil, nil, "hush" },
        { "够朋友！这杯算我的。", "rustre", nil, "water flask" } },
    farewell = { { "愿山路平安！", nil, "pnj", "hush" }, { "愿炉火不熄。" }, { "一路保重，早点回来！", nil, "pnj", "hush" }, { "铁砧响处，再会！", nil, nil, "hush" }, { "走稳喽，别摔个大马趴！", "rustre", "pnj", "hush" } },
},
}

V.Gnome = {
manners = {
    { "推了推护目镜，", nil, nil, "main yeux" }, { "踮起脚尖", nil, "monte", "corps" },
    { "连珠炮似地说道", nil, "noble", "voix", voiced = true }, { "兴致勃勃地说道", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "愿齿轮永远顺滑！", nil, nil, "hush" }, { "嗨！今天什么都还没爆炸！", nil, nil, "hush" }, { "根据我的计算，这次相遇纯属幸运！", nil, nil, "hush" }, { "诺莫瑞根向你问好！", nil, "noble", "hush" }, { "哎呀，差点踩着我！", "rustre", "grand", "hush" },
        { "你的个头，很值得研究。", "grand", "noble" } },
    present = { { "{moi}，诺莫瑞根出身！", nil, nil, "hush" }, { "{moi}，发明家，偶尔成功。" }, { "敝人{moi}，个头小，主意多！", nil, nil, "hush" }, { "{moi}！请记下来，要考的。" },
        { "我叫{moi}，别踩着！", "rustre", nil, "hush" } },
    friend = { { "太好了！零件全都在！", nil, nil, "hush" }, { "概率那么低，居然又遇上了！", nil, nil, "hush" }, { "我的记忆装置运转良好，认得你！", nil, "noble", "hush" }, { "这下机器和心情都运转正常了！", nil, nil, "hush" },
        { "嘿！你还没散架啊！", "rustre", nil, "hush" } },
    toast = { { "为诺莫瑞根干杯！", nil, nil, "hush water flask" }, { "敬下一个不爆炸的发明！", nil, nil, "hush" }, { "敬齿轮，敬扳手！", nil, nil, "hush" }, { "敬科学，敬意外！", nil, nil, "hush" }, { "润滑一下！", "rustre", nil, "hush" } },
    battle = { { "为了诺莫瑞根！", nil, nil, "hush" }, { "启动作战方案！备用方案是跑。" }, { "别小看小个子！", nil, nil, "hush" }, { "扳手在手，谁怕谁！", nil, nil, "hush" }, { "放倒他们，回去接着拧螺丝！", "rustre", nil, "hush" } },
    victory = { { "实验成功！", nil, nil, "hush" }, { "和计算的结果完全一致！几乎。" }, { "诺莫瑞根万岁！", nil, nil, "hush" }, { "我得把这个记进笔记！", nil, nil, "hush" }, { "嘿嘿，这下服了吧！", "rustre", nil, "hush" } },
    thanks = { { "万分感谢，齿轮都乐得打转了！", nil, nil, "hush" }, { "这份人情我记在图纸上了！", nil, nil, "hush" }, { "有你帮忙，事半功倍！", nil, "noble", "hush" }, { "回头给你做个小玩意儿！", nil, "noble", "hush" },
        { "够哥们儿！送你颗螺丝！", "rustre homme", nil, "hush" } },
    farewell = { { "愿你的齿轮永不卡壳！", nil, "noble", "hush" }, { "回头见！我有个实验要盯着！", nil, nil, "hush" }, { "一路顺风，别碰红色按钮！", nil, "pnj", "hush" }, { "下次给你看新发明！", nil, "noble", "hush" }, { "走了走了，锅炉还开着呢！", "rustre", nil, "hush" } },
},
}

V.NightElf = {
manners = {
    { "仰头望了望月色，", "nuit dehors", nil, "yeux tete" }, { "以古老的礼节抚胸，", nil, "rustre", "main yi" },
    { "语声如林风般轻柔地说道", nil, "rustre", "voix hush", voiced = true }, { "不紧不慢地说道", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "Ishnu-alah。" }, { "愿艾露恩照亮你的道路。", nil, "noble" }, { "愿星光指引前路。", nil, "matin jour" }, { "愿月神护佑。" }, { "林间的风带来了问候。", "dehors foret" },
        { "哟，月亮底下又见面了。", "rustre nuit dehors" } },
    present = { { "{moi}，来自泰达希尔。" }, { "{moi}，艾露恩的子民。" }, { "我名{moi}，愿群星见证。" }, { "{moi}，卡多雷的一员。" },
        { "叫我{moi}，别嫌我活得长。", "rustre" } },
    friend = { { "艾露恩让道路再次交汇。" }, { "千年的树，也记得故人。" }, { "月光之下，故人归来。" }, { "离别不过一瞬，重逢胜过千年。" },
        { "你这家伙，还是老样子！", "rustre", nil, "hush" } },
    toast = { { "敬艾露恩！", nil, nil, "hush" }, { "敬古老的森林。" }, { "愿泰达希尔枝繁叶茂。" }, { "敬月色，敬长夜。", nil, "matin jour" }, { "喝吧，月亮看着呢。", "rustre nuit" } },
    battle = { { "艾露恩与我们同在。" }, { "为了卡多雷！", nil, nil, "hush" }, { "让他们见识森林的怒火！", nil, nil, "hush" }, { "愿月神之箭不落空。" }, { "动手吧，我等了够久了。", "rustre" } },
    victory = { { "赞美艾露恩。" }, { "森林又能安眠了。" }, { "黑暗退去了，暂且如此。" }, { "愿倒下者得享安宁。", nil, nil, "deuil" }, { "总算清静了。", "rustre" } },
    thanks = { { "艾露恩会记得这份善意。" }, { "愿星辰回报你。", nil, "noble" }, { "此恩长存，如古木常青。" }, { "林中之友，永志不忘。" }, { "谢了，这情分我记几百年。", "rustre" } },
    farewell = { { "愿艾露恩看顾你的归途。", nil, "noble pnj" }, { "愿艾露恩与你同在。", nil, "noble" }, { "愿月光照亮归途。", nil, "matin jour pnj" }, { "群星之下，自会再见。", nil, "matin jour" }, { "走好，别在林子里迷了路。", "rustre", "pnj" } },
},
}

V.Human = {
manners = {
    { "按住胸口，", nil, "rustre", "main" }, { "爽朗地一笑，", nil, nil, "mine" },
    { "诚恳地说道", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "愿圣光与你同在。", nil, "noble" }, { "圣光在上，幸会。" }, { "暴风城向你问好。", nil, "noble" }, { "愿圣光照耀今天。", nil, "nuit" }, { "嘿，老乡，过得好吧？", "rustre", "inconnu" } },
    present = { { "暴风城的{moi}。" }, { "{moi}，联盟的一员。" }, { "在下{moi}，愿圣光见证。" }, { "{moi}，愿为乡邻出一份力。" },
        { "{moi}，庄稼人的脾气，直来直去。", "rustre" } },
    friend = { { "圣光在上，总算重逢了！", nil, nil, "hush" }, { "老朋友回来，比过节还高兴！", nil, nil, "hush" }, { "圣光一直眷顾着咱们。" }, { "平安归来，谢天谢地！", nil, nil, "hush" },
        { "好家伙，你还喘着气呢！", "rustre", "mort", "hush" } },
    toast = { { "为了联盟！", nil, nil, "hush" }, { "敬暴风城！", nil, nil, "hush" }, { "愿圣光赐福。" }, { "敬国王陛下！", nil, nil, "hush" }, { "走一个！不喝是看不起人。", "rustre" } },
    battle = { { "为了联盟！", nil, nil, "hush" }, { "愿圣光赐予我们力量！", nil, nil, "hush" }, { "为暴风城而战！", nil, nil, "hush" }, { "圣光与正义同在！", nil, nil, "hush" }, { "揍得他们亲娘都认不出！", "rustre", nil, "hush" } },
    victory = { { "联盟万岁！", nil, nil, "hush" }, { "圣光保佑，胜了！", nil, nil, "hush" }, { "暴风城以我们为荣！", nil, nil, "hush" }, { "愿圣光安抚亡者。", nil, nil, "deuil" }, { "痛快！回去喝个够！", "rustre", nil, "hush" } },
    thanks = { { "愿圣光回报这份善行。" }, { "圣光在上，感激不尽！", nil, nil, "hush" }, { "好心必有好报。" }, { "这份恩情，不敢相忘。" }, { "仗义！改天请你喝一壶。", "rustre" } },
    farewell = { { "愿圣光护佑归途。", nil, "pnj" }, { "一路保重，圣光同行。", nil, "pnj" }, { "暴风城的大门永远敞开。" }, { "愿圣光指引你。", nil, "noble" }, { "走啦，别让狼叼了去！", "rustre", "pnj", "hush" } },
},
}

V.Orc = {
manners = {
    { "一拳捶在胸口上，", nil, nil, "main corps" }, { "露出獠牙一笑，", nil, nil, "mine" },
    { "瓮声瓮气地说道", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "Lok'tar！", nil, nil, "hush" }, { "力量与荣耀！", nil, nil, "hush" }, { "为了部落！", nil, nil, "hush" }, { "愿先祖注视着你。", nil, "noble" }, { "Throm-Ka，朋友。" }, { "还站得直嘛，不错。", "rustre" } },
    present = { { "奥格瑞玛的{moi}！", nil, nil, "hush" }, { "{moi}，部落的战士。" }, { "记住这个名字：{moi}！", nil, nil, "hush" }, { "{moi}，以先祖之名。" },
        { "{moi}。废话少说。", "rustre" } },
    friend = { { "先祖有灵，战友归来！", nil, nil, "hush" }, { "同流血者，即是兄弟！", nil, nil, "hush" }, { "再见到你，是荣耀。", nil, "noble" }, { "部落又添了一员猛将！", nil, nil, "hush" },
        { "哈！你这硬骨头还活着！", "rustre", nil, "hush" } },
    toast = { { "为了部落！", nil, nil, "hush" }, { "敬先祖！", nil, nil, "hush" }, { "敬战死的勇士！", nil, nil, "deuil hush" }, { "愿战鼓不息！", nil, nil, "hush" }, { "灌下去！软蛋才剩酒。", "rustre", nil, "water" } },
    battle = { { "Lok'tar ogar！", nil, nil, "hush" }, { "胜利或者死亡！", nil, nil, "hush" }, { "为了部落！血战到底！", nil, nil, "hush" }, { "让敌人记住这一天！", nil, nil, "hush" }, { "砸扁他们！", "rustre", nil, "hush" } },
    victory = { { "部落万岁！", nil, nil, "hush" }, { "荣耀属于部落！", nil, nil, "hush" }, { "先祖看见了我们的胜利！", nil, nil, "hush" }, { "今天的血没有白流！", nil, nil, "hush" }, { "哈哈！就这点能耐？", "rustre" } },
    thanks = { { "这份情，部落人不会忘。" }, { "你有荣誉。", nil, "noble" }, { "先祖为证，必当回报。" }, { "真正的战友！", nil, nil, "hush" }, { "够硬气，谢了。", "rustre" } },
    farewell = { { "力量与荣耀！", nil, nil, "hush" }, { "愿先祖指引你的路。", nil, "noble pnj" }, { "愿兵刃常利。" }, { "为了部落，保重。" }, { "走了，别死在半道上。", "rustre", "pnj" } },
},
}

V.Troll = {
manners = {
    { "晃悠着身子", nil, "monte noble", "corps air" }, { "咧开大嘴，露出长牙，", nil, "noble", "mine" },
    { "拖长了腔调说道", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "嘿，老兄，咋样啊？", "homme", "noble inconnu" }, { "嘿，姐妹，咋样啊？", "femme", "noble inconnu" }, { "愿神灵看顾着。" }, { "暗矛部族向你问好。", nil, "noble" },
        { "放松点儿，伙计。", nil, "noble" }, { "灵魂们说今天是好日子。", nil, "nuit" }, { "你身上的魔精挺旺啊。", nil, "noble" } },
    present = { { "暗矛部族的{moi}。" }, { "{moi}，大海那边来的。" }, { "叫我{moi}就成，老兄。", "homme", "noble" }, { "{moi}，灵魂都认得这名字。" },
        { "我是{moi}，记住喽，伙计。", "rustre" } },
    friend = { { "灵魂把老朋友送回来啦！", nil, nil, "hush" }, { "我的老兄回来咯！", "homme", "noble", "hush" }, { "我的好姐妹回来咯！", "femme", "noble", "hush" }, { "占卜骨头早就说了，会再见的。" }, { "又能一块儿晒太阳啦！", nil, "auberge nuit sombre", "hush" },
        { "嘿！还没让鳄鱼吃了啊！", "rustre", nil, "hush" } },
    toast = { { "敬暗矛部族！", nil, nil, "hush" }, { "敬神灵，也敬咱们！", nil, nil, "hush" }, { "喝了这口，魔精旺旺的！", nil, nil, "hush" }, { "敬大海那边的老家！", nil, nil, "hush" }, { "灌下去，老兄，别磨叽！", "rustre homme", nil, "hush" } },
    battle = { { "为了暗矛！", nil, nil, "hush" }, { "神灵与我们同在！", nil, nil, "hush" }, { "让他们尝尝巫毒的厉害！", nil, nil, "hush" }, { "今天灵魂们胃口好得很！", nil, nil, "hush" }, { "给他们点儿厉害，伙计！", "rustre", nil, "hush" } },
    victory = { { "部族万岁！", nil, nil, "hush" }, { "灵魂们吃饱咯！", nil, nil, "hush" }, { "巫毒灵得很呐！", nil, nil, "hush" }, { "暗矛没那么好惹！", nil, nil, "hush" }, { "嘿嘿，让他们跳，这下不跳了！", "rustre", nil, "hush" } },
    thanks = { { "谢啦，老兄。", "homme", "noble" }, { "谢啦，姐妹。", "femme", "noble" }, { "神灵会记着这好处的。" }, { "暗矛有恩必报。" }, { "好心肠，好魔精。" },
        { "够朋友，伙计！", "rustre", nil, "hush" } },
    farewell = { { "愿神灵看着你的路。", nil, "noble pnj" }, { "回见咯，老兄。", "homme", "noble" }, { "回见咯，姐妹。", "femme", "noble" }, { "一路好魔精！", nil, "pnj", "hush" }, { "别惹坏灵魂，走好。" },
        { "走啦，别让虎吃咯。", "rustre", "pnj" } },
},
}

V.Tauren = {
accent = "calm",
manners = {
    { "将手按在胸前，", nil, "rustre", "main" }, { "缓缓低下头上的角，", nil, "monte", "tete" },
    { "以沉稳浑厚的声音说道", nil, nil, "voix yi", voiced = true },
},
speech = {
    greet = { { "愿大地之母看顾你。", nil, "noble" }, { "愿风儿带来好消息。" }, { "大地在脚下，问候在心头。" }, { "愿先祖保佑你。", nil, "noble" }, { "慢慢走，大地不着急。", "rustre" } },
    present = { { "雷霆崖的{moi}。" }, { "{moi}，大地之母的孩子。" }, { "我叫{moi}，愿风记得这个名字。" }, { "{moi}，来自莫高雷的草原。" },
        { "叫我{moi}。个子大，脾气小。", "rustre" } },
    friend = { { "大地之母让我们重逢。" }, { "风早就带来了归来的气息。" }, { "河流绕远，终会相汇。" }, { "心里的营火又旺起来了。" }, { "老伙计，蹄子还稳当吧。", "rustre" } },
    toast = { { "敬大地之母。" }, { "敬先祖之灵。", nil, nil, "deuil" }, { "愿草原丰美，部族安康。" }, { "敬风，敬大地。" }, { "喝吧，大个子渴得快。", "rustre" } },
    battle = { { "大地之母，赐我力量。" }, { "为了部族。" }, { "先祖在看着我们。" }, { "守护该守护的。" }, { "踩平他们，别留情。", "rustre" } },
    victory = { { "大地重归安宁。" }, { "愿逝者回归大地。", nil, nil, "deuil" }, { "先祖护佑，我们还站着。" }, { "胜利了，但愿不必再战。" }, { "结实，这一仗打得结实。", "rustre" } },
    thanks = { { "大地之母会记得这份善心。" }, { "愿你的营火长明。", nil, "noble" }, { "这份情，重如山岩。" }, { "部族以朋友相称。" }, { "谢了，好心肠的。", "rustre" } },
    farewell = { { "愿大地之母指引你。", nil, "noble" }, { "愿风送你一程。", nil, "noble" }, { "愿先祖照看前路。", nil, "pnj" }, { "草原宽广，总会再见。" }, { "走稳当点，回头见。", "rustre", "pnj" } },
},
}

V.Scourge = {
accent = "calm",
manners = {
    { "扶了扶松动的颌骨，", nil, "noble", "main mine" }, { "眼窝里幽光一闪，", nil, nil, "yeux" },
    { "用空洞沙哑的声音说道", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "黑暗女王保佑。" }, { "还没烂透？很好。", nil, "noble" }, { "活人的礼数，姑且用一用。" }, { "幽暗城向你致意。", nil, "noble" }, { "哟，又一个喘气的。", "rustre" } },
    present = { { "幽暗城的{moi}。" }, { "{moi}，被遗忘者。" }, { "{moi}。死过一次的那个。" }, { "墓碑上刻的是{moi}。" },
        { "{moi}。别问我多大岁数。", "rustre" } },
    friend = { { "死亡都没能分开，何况路远。" }, { "腐烂的心，居然还会高兴。" }, { "你还在。难得。", nil, "noble" }, { "我记性漏风，但认得出故人。" }, { "嘿，零件都没掉吧。", "rustre" } },
    toast = { { "敬黑暗女王。" }, { "敬死亡，老相识了。" }, { "喝吧，反正肚子是漏的。" }, { "敬还记得我们的人。没几个。" }, { "干了，从肋骨缝里流掉拉倒。", "rustre" } },
    battle = { { "为了被遗忘者。" }, { "为希尔瓦娜斯女王。" }, { "让他们尝尝死亡的滋味。" }, { "我死过了，不怕第二回。" }, { "拆了他们的骨头。", "rustre" } },
    victory = { { "又多了几位邻居。" }, { "胜利。总算有件像样的事。" }, { "黑暗女王会满意的。" }, { "胳膊还在，不错。" }, { "躺下的不是我，好极了。", "rustre" } },
    thanks = { { "被遗忘者记性不好，这事例外。" }, { "没想到还有人肯帮死人。" }, { "感激。一种快忘了的感觉。" }, { "黑暗女王的子民记下了。" }, { "谢了，够意思。", "rustre" } },
    farewell = { { "愿黑暗女王注视着你。", nil, "noble" }, { "走吧，趁还热乎。", nil, "noble" }, { "死亡会让我们再见的。" }, { "保重。活着挺难得。" }, { "走了，别把腿落下。", "rustre", "pnj" } },
},
}

V.Skyborne = {
manners = {
    { "伸指试了试风向，", nil, "auberge", "main" }, { "抬眼望向高远的天际，", "dehors", nil, "yeux tete" },
    { "声音轻得像风一样地说道", nil, "rustre", "voix hush", voiced = true }, { "带着高处的腔调说道", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "幸会，愿你平安。", nil, "noble" }, { "地面上的事，还请多指点。" }, { "很高兴在此相遇。" }, { "愿天空晴朗。", nil, "nuit" }, { "风向正好。", nil, "auberge" },
        { "哟，风把人吹到一块儿了。", "rustre", "auberge" } },
    present = { { "{moi}，来自泽风岛。" }, { "{moi}，天裔的一员。" }, { "{moi}。风早已传过这个名字。" }, { "{moi}，从云上下来的。" },
        { "{moi}。别当耳旁风。", "rustre" } },
    friend = { { "总算又见面了。" }, { "这些日子，常想起从前的话。" }, { "风里早就有重逢的消息。" }, { "散开的云，总会再聚。" }, { "飘哪儿去了你？", "rustre" } },
    toast = { { "敬泽风岛！", nil, nil, "hush" }, { "敬今日的缘分！", nil, nil, "hush" }, { "愿大家平安。" }, { "愿烦恼随风而去。" }, { "喝！喝完轻得能飘起来。", "rustre" } },
    battle = { { "大家小心！", nil, nil, "hush" }, { "同进同退！", nil, nil, "hush" }, { "疾如狂风！", nil, nil, "hush" }, { "愿风暴站在我们这边！", nil, nil, "hush" }, { "刮他们个人仰马翻！", "rustre", nil, "hush" } },
    victory = { { "赢得漂亮。" }, { "大家平安就好。" }, { "让风把捷报带回泽风岛。" }, { "风暴过去了。" }, { "吹得干干净净！", "rustre", nil, "hush" } },
    thanks = { { "多谢相助。" }, { "这份恩情，我记下了。" }, { "这份善意，愿风传扬。" }, { "愿你头顶永无阴云。", nil, "noble" }, { "谢了，欠你一阵好风。", "rustre" } },
    farewell = { { "后会有期。" }, { "就此别过，多保重。" }, { "云那边再会。" }, { "愿归途风平浪静。", nil, "pnj" }, { "走啦，别让风刮跑了。", "rustre", "pnj" } },
},
}

---------------------------------------------------------------- The language

FRP.addLanguage("zh", {
    ui = ui,
    tones = { noble = "高雅", rustre = "粗犷", mysterious = "神秘", jovial = "开朗" },
    gestures = { present = "自我介绍", greet = "问好", friend = "重逢", toast = "敬酒", battle = "战前", victory = "战后",
        thanks = "道谢", farewell = "告别", npc = "问好" },
    emotes = { WAVE = "挥手", BOW = "鞠躬", SALUTE = "敬礼", SMILE = "微笑", BLUSH = "脸红", LAUGH = "大笑",
        GRIN = "咧嘴笑", ROLLEYES = "翻白眼", SHRUG = "耸肩", THANK = "感谢", WELCOME = "不客气", COMFORT = "安慰",
        PAT = "轻拍", DANCE = "跳舞", GLARE = "怒视", CALM = "安抚", NOD = "点头", AGREE = "赞同", SIGH = "叹气",
        NO = "拒绝", CONFUSED = "困惑" },
    kinds = { greeting = "问候", respect = "敬意", farewell = "道别", kindness = "笑意", joke = "玩笑", mockery = "嘲弄",
        praise = "称赞", thanks = "答谢", affection = "亲昵", distress = "难过", comfort = "宽慰", dance = "舞蹈",
        hostility = "敌意", rudeness = "无礼", fear = "惊惧与戒备", looks = "目光", talk = "交谈", disagree = "异议",
        requests = "请求", silly = "嬉闹", drinks = "饮酒", other = "其他" },
    salutations = { "日安", "晚上好" },
    catalog = catalog,
    character = character,
    characterFrame = { "有人说{他|她}%s。", "谁都知道{他|她}%s。" },
    enemy = { Alliance = "部落", Horde = "联盟" },
    unknownFace = "这一带还没人认得的面孔。",
    grammar = grammar,
    roles = roles,
    pieces = P,
    voices = V,
    accents = {
        rules = { calm = { { "？！", "？" }, { "！？", "？" }, { "！", "。" } } },
        tones = { calm = { noble = true, rustre = true, mysterious = true, jovial = true } },
    },
})

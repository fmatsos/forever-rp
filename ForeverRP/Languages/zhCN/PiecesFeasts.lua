local _, FRP = ...

-- Simplified Chinese (zhCN): pieces of the feasts of the game's calendar. Same layout as PiecesSituation.lua.
-- Noble says 您, the other tones 你. mourning keeps a joyful gesture away from words of mourning.

local MEET = "greet friend"
local ALL = "greet friend toast battle victory thanks farewell"

local add = FRP.addPieces("zh")

-- winterveil, rough
add("rough", MEET, "speech", {
    { "冬幕节好啊！", "winterveil", nil, nil, w = 4 },
    { "冬天爷爷给你塞啥好东西没有？", "winterveil", nil, nil, w = 4 },
    { "到处挂得花里胡哨的，看着还挺顺眼。", "winterveil", nil, nil, w = 4 },
    { "过节了，别老绷着个脸。", "winterveil", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "冬幕节，满上满上！", "winterveil", nil, "hush water flask", w = 4 },
    { "敬那个大胡子老头儿，礼物可别漏了我！", "winterveil", nil, "hush", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了啊，冬幕节乐呵着点。", "winterveil", nil, nil, w = 4 },
    { "回头见，别忘了去瞅瞅礼物。", "winterveil", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "谢啦，你比冬天爷爷还靠得住。", "winterveil", nil, nil, w = 4 },
})
add("rough", MEET, "acts", {
    { "朝{target}晃了晃手里的节日礼包", "winterveil", nil, "hand", w = 4 },
})

-- winterveil, noble
add("noble", MEET, "speech", {
    { "冬幕节安康，愿您阖家和乐。", "winterveil", "undead", nil, w = 4 },
    { "值此冬幕佳节，向您问好。", "winterveil", nil, nil, w = 4 },
    { "街市张灯结彩，您也添了几分喜气吧？", "winterveil", nil, nil, w = 4 },
    { "愿冬幕节的欢喜，也有您的一份。", "winterveil", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "愿这冬幕节，人人都不至孤单。", "winterveil", nil, nil, w = 4 },
    { "敬佳节，敬在座的诸位。", "winterveil", nil, "water flask", w = 4 },
})
add("noble", "farewell", "speech", {
    { "就此别过，愿您冬幕节喜乐。", "winterveil", nil, nil, w = 4 },
    { "愿节日的灯火一路伴着您。", "winterveil", "npc", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，这份心意胜过节礼。", "winterveil", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{target}拱手道了一声佳节安好", "winterveil", nil, "hand voice", w = 4, mute=true },
})

-- winterveil, mysterious
add("mysterious", MEET, "speech", {
    { "冬幕节到了。有些盒子，拆开前最有意思。", "winterveil", nil, nil, w = 4 },
    { "冬天爷爷知道的事，比他说出来的多。", "winterveil", nil, nil, w = 4 },
    { "那些雪人一直在看着，你发觉没有？", "winterveil", nil, nil, w = 4 },
    { "礼物总会送到。问题是谁送的。", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬没署名的那份礼物。", "winterveil", nil, nil, w = 4 },
    { "敬冬幕节，敬包得严严实实的秘密。", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。留神身后的雪人。", "winterveil", nil, nil, w = 4 },
    { "冬幕节愉快。今年你会收到什么，我先不说。", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。这份情，我替你包好收着。", "winterveil", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "不动声色地藏起一个扎着缎带的小盒子，", "winterveil", nil, "hand alone", w = 4 },
})

-- winterveil, jovial
add("jovial", MEET, "speech", {
    { "冬幕节快乐！礼物呢礼物呢？", "winterveil", nil, nil, w = 4 },
    { "我刚跟一个雪人聊了半天，它比我沉得住气。", "winterveil", nil, nil, w = 4 },
    { "过节啦！谁不笑谁负责拆缎带。", "winterveil", nil, nil, w = 4 },
    { "你看我像不像冬天爷爷？就差那把胡子和肚子了。", "winterveil", "selfwoman beard", nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "为冬天爷爷干杯，愿他的口袋没有底！", "winterveil", nil, "water flask", w = 4 },
    { "敬烟林牧场，敬吃撑了的自己！", "winterveil", "selfundead", "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "拜拜！我去礼物堆里碰碰运气。", "winterveil", nil, nil, w = 4 },
    { "冬幕节快乐，拆礼物可别手抖啊！", "winterveil", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢多谢！你一定是冬天爷爷派来的。", "winterveil", nil, nil, w = 4 },
})
add("jovial", ALL, "manners", {
    { "哼着冬幕节的小调，", "winterveil", nil, "voice mourning alone", w = 4 },
})

-- midsummer, rough
add("rough", MEET, "speech", {
    { "火焰节到了，篝火烧得够旺！", "midsummer", nil, nil, w = 4 },
    { "敢不敢从火堆上蹦过去？", "midsummer", "tauren", nil, w = 4 },
    { "这节过得，连眉毛都快燎着了。", "midsummer", nil, nil, w = 4 },
    { "过节嘛，往火边凑凑，热闹。", "midsummer", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬篝火，烧他个痛快！", "midsummer", nil, "hush", w = 4 },
    { "节火再旺，也烤不干我这杯！", "midsummer", nil, "water flask", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，看着点火星子，别燎了衣裳。", "midsummer", nil, nil, w = 4 },
    { "回见，火边给你占个地儿。", "midsummer", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "谢了啊，你这人，热乎！", "midsummer", nil, nil, w = 4 },
})
add("rough", ALL, "manners", {
    { "掸掸身上的火星子，", "midsummer", nil, "hand alone", w = 4 },
})

-- midsummer, noble
add("noble", MEET, "speech", {
    { "仲夏火焰节安好，愿圣火为您添福。", "midsummer", "undead", nil, w = 4 },
    { "篝火长明，谨向您致节日之意。", "midsummer", nil, nil, w = 4 },
    { "适逢盛夏佳节，愿您神采常在。", "midsummer", nil, nil, w = 4 },
    { "各处燃起节火，见之令人振奋。", "midsummer", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬这长燃的节火。", "midsummer", nil, nil, w = 4 },
    { "愿盛夏的光焰，常照诸位前路。", "midsummer", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞了，愿节火护您周全。", "midsummer", nil, nil, w = 4 },
    { "愿您在火光与欢笑中尽兴。", "midsummer", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "承蒙相助，这份热忱如节火一般。", "midsummer", "selfundead", nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "抬手向{target}致以火焰节的问候", "midsummer", nil, "hand", w = 4 },
})

-- midsummer, mysterious
add("mysterious", MEET, "speech", {
    { "火光里能看见些东西，你敢看吗？", "midsummer", nil, nil, w = 4 },
    { "仲夏的火，烧的不只是柴。", "midsummer", nil, nil, w = 4 },
    { "影子在篝火旁跳得比人欢。", "midsummer", nil, nil, w = 4 },
    { "一年里火最旺的时候，秘密也最容易见光。", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬火焰，它从不替人保密。", "midsummer", nil, nil, w = 4 },
    { "敬篝火熄灭后剩下的那点东西。", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我往暗处去了，火光太亮。", "midsummer", nil, nil, w = 4 },
    { "别盯着火看太久，它会回望你。", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。火会记得你，我也会。", "midsummer", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "眼里映着跳动的火光，", "midsummer", nil, "eyes alone", w = 4 },
})

-- midsummer, jovial
add("jovial", MEET, "speech", {
    { "火焰节快乐！我的袖子暂时还没着。", "midsummer", nil, nil, w = 4 },
    { "跳火堆比赛，我负责在边上叫好！", "midsummer", nil, nil, w = 4 },
    { "热热闹闹的，连石头都想跳舞了。", "midsummer", nil, nil, w = 4 },
    { "这么大的篝火，烤点什么不过分吧？", "midsummer", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬篝火，敬我那差点烧焦的眉毛！", "midsummer", nil, nil, w = 4 },
    { "干杯！这会儿谁泼水谁扫兴！", "midsummer", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，我再去给火堆添把柴！", "midsummer", nil, nil, w = 4 },
    { "回头见，别让火苗追着你屁股跑！", "midsummer", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "谢啦！你这人比篝火还热心。", "midsummer", "undead", nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "学着火苗扭来扭去地向{target}问好", "midsummer", "mounted selftauren", "body mourning alone", w = 4 },
})

-- hallowsend, rough
add("rough", MEET, "speech", {
    { "万圣节了，给糖还是捣蛋？", "hallowsend", nil, nil, w = 4 },
    { "南瓜头摆得到处都是，瞅着还挺带劲。", "hallowsend", nil, nil, w = 4 },
    { "听说无头骑士又要出来溜达了。", "hallowsend", nil, nil, w = 4 },
    { "烧柳条人去，看着就解气！", "hallowsend", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬那个没脑袋的家伙！", "hallowsend", nil, "hush", w = 4 },
    { "喝！管他什么鬼，来了一块儿灌。", "hallowsend", nil, "water flask", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，当心脑袋，别叫那骑士借了去。", "hallowsend", nil, nil, w = 4 },
    { "回见，糖省着点吃。", "hallowsend", "undead", nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "谢了，这可比一把糖实在。", "hallowsend", nil, nil, w = 4 },
})
add("rough", ALL, "manners", {
    { "颠着手里的小南瓜，", "hallowsend", nil, "hand alone", w = 4 },
})

-- hallowsend, noble
add("noble", MEET, "speech", {
    { "万圣节安好，愿您不受邪祟惊扰。", "hallowsend", nil, nil, w = 4 },
    { "自由得来不易，愿您佳节顺意。", "hallowsend", nil, nil, w = 4 },
    { "灯影幢幢，适逢万圣，特来问候。", "hallowsend", nil, nil, w = 4 },
    { "愿您收获的只有糖果，没有恶作剧。", "hallowsend", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬挣脱枷锁的意志。", "hallowsend", nil, nil, w = 4 },
    { "愿邪祟远避，诸位平安。", "hallowsend", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "就此告辞，愿您佳节无惊无扰。", "hallowsend", nil, nil, w = 4 },
    { "南瓜灯明，愿它照您安稳。", "hallowsend", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "谢过您，这可比糖果珍贵得多。", "hallowsend", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{target}欠身奉上一颗节日糖果", "hallowsend", "mounted", "hand body", w = 4 },
})

-- hallowsend, mysterious
add("mysterious", MEET, "speech", {
    { "万圣节。这几天连影子都不大老实。", "hallowsend", nil, nil, w = 4 },
    { "南瓜里的烛火在眨眼，你看见了吗？", "hallowsend", nil, nil, w = 4 },
    { "有个骑手在找脑袋。看好你的。", "hallowsend", nil, nil, w = 4 },
    { "这一天，死去的和活着的离得很近。", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬柳条人，烧掉的就别再回来。", "hallowsend", nil, nil, w = 4 },
    { "敬那些不肯再受人摆布的亡魂。", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我先走。听见马蹄声就别回头。", "hallowsend", nil, nil, w = 4 },
    { "万圣节愉快。敲门声响时，想清楚再开。", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。这笔账记在南瓜灯底下。", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "把半张脸藏进南瓜灯的影子里，", "hallowsend", nil, "body alone", w = 4 },
})

-- hallowsend, jovial
add("jovial", MEET, "speech", {
    { "不给糖我就扮鬼脸啦！", "hallowsend", nil, nil, w = 4 },
    { "我这张脸，不用打扮就很应景！", "hallowsend", "selfwoman selfhuman selfelf", nil, w = 4 },
    { "万圣节快乐！你脑袋还在脖子上吧？", "hallowsend", nil, nil, w = 4 },
    { "旅店老板发糖呢，晚了可只剩恶作剧了。", "hallowsend", "innkeeper", nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬南瓜，敬肚子里的糖！", "hallowsend", "selfundead", "water flask", w = 4 },
    { "干杯！变成什么怪样都别赖我。", "hallowsend", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "溜了溜了，我得赶在糖发完前到旅店。", "hallowsend", nil, nil, w = 4 },
    { "拜拜，愿你捉弄得了别人，别人捉弄不了你！", "hallowsend", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢！下回捣蛋一定绕开你。", "hallowsend", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "冲{target}龇牙咧嘴扮了个鬼脸", "hallowsend", nil, "face mourning alone", w = 4 },
})

-- love, rough
add("rough", MEET, "speech", {
    { "情人节了，到处腻歪得慌。", "love", nil, nil, w = 4 },
    { "咋样，有人给你递信物没有？", "love", nil, nil, w = 4 },
    { "卫兵都忙着收礼呢，稀罕。", "love", "guard", nil, w = 4 },
    { "过节嘛，好听话我也整一句：祝你有人惦记。", "love", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬看对眼的，也敬打光棍的！", "love", nil, "hush water flask", w = 4 },
    { "这杯敬心上人，没有就敬酒。", "love", nil, "water flask", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，别光顾着傻乐，把钱袋看好。", "love", nil, nil, w = 4 },
    { "回见，祝你收礼收到手软。", "love", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "谢了啊，可别多想，纯道谢。", "love", nil, nil, w = 4 },
})
add("rough", ALL, "manners", {
    { "别别扭扭地装出一副不稀罕过节的样子，", "love", nil, "hand alone", w = 4 },
})

-- love, noble
add("noble", MEET, "speech", {
    { "情人节安好，愿您得遇知心之人。", "love", nil, nil, w = 4 },
    { "值此佳节，愿您所念皆有回音。", "love", nil, nil, w = 4 },
    { "佳节温情，也请收下我的问候。", "love", nil, nil, w = 4 },
    { "愿珍重您的人，都在身旁。", "love", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬真挚的情意。", "love", nil, nil, w = 4 },
    { "愿有情人长相守，离别者得重逢。", "love", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞了，愿您为人所念。", "love", nil, nil, w = 4 },
    { "愿这佳节的温柔常随您身。", "love", "selfundead", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，此番盛情我铭记于心。", "love", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{target}递上一份聊表敬意的小礼", "love", nil, "hand", w = 4 },
})

-- love, mysterious
add("mysterious", MEET, "speech", {
    { "情人节。有人偷偷看你呢，不是我。", "love", nil, nil, w = 4 },
    { "香气太浓的礼物，往往藏着话。", "love", nil, nil, w = 4 },
    { "这几天送出去的东西，可不容易收回来。", "love", nil, nil, w = 4 },
    { "卫兵也在收信物。想想他们会说漏什么。", "love", "guard", nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那些没说出口的名字。", "love", nil, nil, w = 4 },
    { "敬暗处的倾慕，亮处的装傻。", "love", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。若有人问起信物，你没见过我。", "love", nil, nil, w = 4 },
    { "佳节愉快。看清落款再脸红。", "love", "undead", nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。这份好意，我不告诉别人。", "love", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "朝{target}意味深长地挤了挤眼", "love", "stranger", "eyes face alone", w = 4 },
})

-- love, jovial
add("jovial", MEET, "speech", {
    { "情人节快乐！我的礼物在路上，大概吧。", "love", nil, nil, w = 4 },
    { "这几天谁对我笑，我都当是喜欢我。", "love", nil, nil, w = 4 },
    { "到处都在送礼，连我的影子都成双了。", "love", nil, nil, w = 4 },
    { "要信物没有，要笑脸管够！", "love", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬爱情！敬它千万别绕着我走！", "love", nil, "water flask", w = 4 },
    { "为所有没收到礼物的好汉干一杯！", "love", nil, "water flask hush", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，我得去偶遇一下我的缘分。", "love", nil, nil, w = 4 },
    { "拜拜，愿你的信物多得抱不住！", "love", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "谢谢你！我差点就当成表白了。", "love", nil, nil, w = 4 },
})
add("jovial", ALL, "manners", {
    { "捧着脸笑得甜滋滋的，", "love", "selfundead", "hand face mourning alone", w = 4 },
})

-- children, rough
add("rough", MEET, "speech", {
    { "儿童周了，到处是娃娃在跑。", "children", nil, nil, w = 4 },
    { "带娃的活儿可不比打架轻松。", "children", nil, nil, w = 4 },
    { "孤儿院的小家伙们出来玩了，热闹得很。", "children", nil, nil, w = 4 },
    { "走路看着点，别踢着小娃娃。", "children", "tauren", nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬那帮无依无靠的小鬼，愿他们长得壮实！", "children", nil, "mourning", w = 4 },
    { "敬小崽子们，嗓门一个比一个大！", "children", nil, "water flask", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，见着哪个孩子迷路给搭把手。", "children", nil, nil, w = 4 },
    { "回见，给小鬼们买糖可别把兜掏空了。", "children", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "谢了，够意思，回头让小鬼们也学学你。", "children", nil, nil, w = 4 },
})
add("rough", ALL, "manners", {
    { "扭头瞅了瞅乱跑的小鬼，", "children", nil, "head alone", w = 4 },
})

-- children, noble
add("noble", MEET, "speech", {
    { "儿童周安好，愿孩子们笑语常在。", "children", nil, nil, w = 4 },
    { "能见孤儿们开怀，实乃幸事。", "children", nil, nil, w = 4 },
    { "这一周，愿您也怀一颗赤子之心。", "children", "undead", nil, w = 4 },
    { "孩子们正盼着见识英雄风采呢。", "children", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "愿每个孩子都有归处。", "children", nil, "mourning", w = 4 },
    { "敬那些照看孤儿的人们。", "children", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞，愿您童心常在。", "children", nil, nil, w = 4 },
    { "愿您此行所见，皆是孩童笑颜。", "children", "npc", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，您的善意堪为孩子们的榜样。", "children", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "颔首向{target}致以儿童周的问候", "children", nil, "head", w = 4 },
})

-- children, mysterious
add("mysterious", MEET, "speech", {
    { "儿童周。小孩子看得见大人忽略的东西。", "children", nil, nil, w = 4 },
    { "有个孩子一直盯着我，大概看穿了什么。", "children", nil, nil, w = 4 },
    { "别在小鬼面前说秘密，他们记性好得很。", "children", nil, nil, w = 4 },
    { "眼下的英雄，在孩子嘴里会变成什么样呢？", "children", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那些早早学会沉默的孩子。", "children", nil, "mourning", w = 4 },
    { "敬童言，它最难收买。", "children", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。有个小家伙正跟着我。", "children", nil, nil, w = 4 },
    { "记住，孩子问的问题，别急着答。", "children", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。这事连小鬼我也不告诉。", "children", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "朝周围的小家伙们扫了一眼，", "children", nil, "eyes alone", w = 4 },
})

-- children, jovial
add("jovial", MEET, "speech", {
    { "儿童周快乐！你也是来装大英雄的？", "children", nil, nil, w = 4 },
    { "小家伙问我打过龙没有，我正编着呢。", "children", nil, nil, w = 4 },
    { "小鬼们精力太旺，我先认输，你呢？", "children", nil, nil, w = 4 },
    { "我跟孩子们比赛鬼脸，输得很惨。", "children", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬小鬼头们，敬他们用不完的力气！", "children", nil, "water flask", w = 4 },
    { "为终于能坐下歇会儿的大人们干杯！", "children", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，再不走，小家伙们又要缠着我讲故事了。", "children", nil, nil, w = 4 },
    { "拜拜，愿你被问到的问题都答得上来！", "children", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "谢啦！我要跟小家伙们说你是大英雄。", "children", nil, nil, w = 4 },
})
add("jovial", ALL, "manners", {
    { "学着小孩子的样子摇头晃脑的，", "children", nil, "head mourning alone", w = 4 },
})

-- fireworks, rough
add("rough", MEET, "speech", {
    { "放烟花啦，动静够大的！", "fireworks", nil, nil, w = 4 },
    { "砰砰砰的，耳朵都震麻了。", "fireworks", nil, nil, w = 4 },
    { "整夜不停地放，谁还睡得着。", "fireworks", nil, nil, w = 4 },
    { "一个钟头一回，可别错过了。", "fireworks", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬那几声响，听着就提气！", "fireworks", nil, nil, w = 4 },
    { "走一个，跟着烟花一块儿响！", "fireworks", nil, "hush water flask", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，找个好地方看炮仗去。", "fireworks", nil, nil, w = 4 },
    { "回见，别站太近，燎了眉毛。", "fireworks", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "谢了，这忙帮得响亮！", "fireworks", nil, nil, w = 4 },
})
add("rough", ALL, "manners", {
    { "捂着一只耳朵扯开嗓门，", "fireworks", nil, "hand voice alone", w = 4, loud=true },
})

-- fireworks, noble
add("noble", MEET, "speech", {
    { "烟花盛典，愿您目悦心欢。", "fireworks", nil, nil, w = 4 },
    { "适逢大庆，谨向您道贺。", "fireworks", nil, nil, w = 4 },
    { "各族同庆，愿这份喜悦也属于您。", "fireworks", nil, nil, w = 4 },
    { "烟火虽短，愿您的好时光长久。", "fireworks", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬这普天同庆之时。", "fireworks", nil, nil, w = 4 },
    { "愿此盛景，岁岁常有。", "fireworks", nil, "hush", w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞了，愿您尽赏今番花火。", "fireworks", nil, nil, w = 4 },
    { "愿漫天华彩为您添喜。", "fireworks", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，这一臂之助，胜过满天花火。", "fireworks", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{target}拱手致庆典之贺", "fireworks", nil, "hand", w = 4 },
})

-- fireworks, mysterious
add("mysterious", MEET, "speech", {
    { "烟花一响，说什么都没人听得见。正好。", "fireworks", nil, nil, w = 4 },
    { "火光亮起的那一瞬，看清身边是谁。", "fireworks", nil, nil, w = 4 },
    { "每个钟头一次。有人拿它对暗号。", "fireworks", nil, nil, w = 4 },
    { "热闹的时候，最适合悄悄离开。", "fireworks", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那一闪即逝的光。", "fireworks", nil, nil, w = 4 },
    { "敬巨响掩护下的悄悄话。", "fireworks", nil, "hush", w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我趁下一轮花火走。", "fireworks", nil, nil, w = 4 },
    { "下一声响过，你就找不着我了。", "fireworks", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。响声过后，我还记得。", "fireworks", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "掐着指头算着下一轮花火，", "fireworks", nil, "hand alone", w = 4 },
})

-- fireworks, jovial
add("jovial", MEET, "speech", {
    { "庆典快乐！我的耳朵还在嗡嗡呢。", "fireworks", nil, nil, w = 4 },
    { "看烟花看得脖子都僵了！", "fireworks", nil, nil, w = 4 },
    { "嘭！怎么样，我学得像不像？", "fireworks", nil, nil, w = 4 },
    { "放得这么欢，我的钱袋看着都心疼。", "fireworks", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬烟花，敬它炸得比我的嗓门还响！", "fireworks", nil, "hush water flask", w = 4 },
    { "干杯！下一朵开之前喝完。", "fireworks", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，我得抢个看热闹的好位置。", "fireworks", nil, nil, w = 4 },
    { "拜拜，愿火星子专挑别人落！", "fireworks", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢！真想给你单放一朵大的。", "fireworks", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "张开双手冲{target}比了个烟花炸开的样子", "fireworks", nil, "hand body mourning", w = 4 },
})

-- noblegarden, rough
add("rough", MEET, "speech", {
    { "复活节到了，草里藏的蛋找着没？", "noblegarden", nil, nil, w = 4 },
    { "这么大个人了还扒草找蛋，你别笑。", "noblegarden", "younger", nil, w = 4 },
    { "彩蛋藏得够贼的。", "noblegarden", nil, nil, w = 4 },
    { "过节了，踩草地可得看着脚下。", "noblegarden", "tauren", nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬那些藏蛋的，藏得真损！", "noblegarden", nil, "water flask", w = 4 },
    { "喝！找不着蛋，酒总找得着。", "noblegarden", nil, "water flask", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，扒草丛去。", "noblegarden", nil, nil, w = 4 },
    { "回见，捡着好的别忘了吱一声。", "noblegarden", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "谢了，比捡个大彩蛋还美。", "noblegarden", nil, nil, w = 4 },
})
add("rough", ALL, "manners", {
    { "拍掉膝盖上的草屑，", "noblegarden", "mounted selftauren", "hand alone", w = 4 },
})

-- noblegarden, noble
add("noble", MEET, "speech", {
    { "复活节安好，愿您处处逢惊喜。", "noblegarden", nil, nil, w = 4 },
    { "春意融融，愿您节日顺遂。", "noblegarden", "selfundead", nil, w = 4 },
    { "听闻彩蛋藏于少年英杰启程之地，颇有雅趣。", "noblegarden", nil, nil, w = 4 },
    { "愿您所寻之物，皆不落空。", "noblegarden", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬草木新生。", "noblegarden", nil, nil, w = 4 },
    { "愿年轻的勇者们各有所获。", "noblegarden", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "就此别过，愿您满载欢喜。", "noblegarden", nil, nil, w = 4 },
    { "愿您脚下处处有彩头。", "noblegarden", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "承您援手，感激不尽。", "noblegarden", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{target}奉上一枚描花彩蛋", "noblegarden", nil, "hand", w = 4 },
})

-- noblegarden, mysterious
add("mysterious", MEET, "speech", {
    { "复活节。藏起来的，未必只有蛋。", "noblegarden", nil, nil, w = 4 },
    { "蛋壳里装着什么，敲开之前谁也不知道。", "noblegarden", nil, nil, w = 4 },
    { "草丛这几天格外有心事。", "noblegarden", nil, nil, w = 4 },
    { "会藏东西的人，这几天最得意。", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬藏得最深的那一枚。", "noblegarden", nil, nil, w = 4 },
    { "敬壳里的沉默。", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。我的蛋藏在哪儿，别问。", "noblegarden", nil, nil, w = 4 },
    { "佳节愉快。低头时，也别忘了身后。", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。回头告诉你一处好草丛，只告诉你。", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "朝{target}亮了亮掌心里的彩蛋又悄悄收起", "noblegarden", nil, "hand alone", w = 4 },
})

-- noblegarden, jovial
add("jovial", MEET, "speech", {
    { "复活节快乐！你兜里鼓鼓的，是蛋吧？", "noblegarden", nil, nil, w = 4 },
    { "我找蛋的本事一流，就是眼神不太配合。", "noblegarden", nil, nil, w = 4 },
    { "要是有个蛋自己滚到我跟前就好了。", "noblegarden", nil, nil, w = 4 },
    { "嘘，那丛草我先看上的！", "noblegarden", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬彩蛋，敬我空空的篮子！", "noblegarden", nil, "water flask", w = 4 },
    { "干杯！祝大家捡的彩蛋一个都别磕破。", "noblegarden", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，再不去蛋都被小年轻捡光了。", "noblegarden", "younger", nil, w = 4 },
    { "拜拜，愿你一弯腰就是一个蛋！", "noblegarden", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢！这份情值一篮子彩蛋。", "noblegarden", nil, nil, w = 4 },
})
add("jovial", ALL, "manners", {
    { "晃着个空篮子乐呵呵的，", "noblegarden", nil, "hand mourning alone", w = 4 },
})

-- lunar, rough
add("rough", MEET, "speech", {
    { "春节好！放炮仗喽！", "lunar", nil, "hush", w = 4 },
    { "长者们可都出来了，去磕个头不亏。", "lunar", "selftauren", nil, w = 4 },
    { "这几天好吃好喝，甭客气。", "lunar", "undead", nil, w = 4 },
    { "月光林地那边闹腾着呢。", "lunar", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬老祖宗，敬他们攒下的家底！", "lunar", nil, nil, w = 4 },
    { "过节就得喝，喝它个热热闹闹！", "lunar", nil, "hush water flask", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，看长者去，听说还给硬币呢。", "lunar", nil, nil, w = 4 },
    { "回见，炮仗声大，护着点耳朵。", "lunar", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "谢了，这情分比先祖硬币还沉。", "lunar", nil, nil, w = 4 },
})
add("rough", ALL, "manners", {
    { "抱拳晃了两下，", "lunar", nil, "hand alone", w = 4 },
})

-- lunar, noble
add("noble", MEET, "speech", {
    { "春节安康，愿您福泽绵长。", "lunar", "undead", nil, w = 4 },
    { "值此佳节，愿先祖护佑您阖家。", "lunar", "undead", nil, w = 4 },
    { "恭祝节禧，万事顺遂。", "lunar", nil, nil, w = 4 },
    { "愿长者的恩泽，您我同沐。", "lunar", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬睿智的先祖。", "lunar", nil, nil, w = 4 },
    { "愿古老的邪恶永不复起。", "lunar", nil, "hush", w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞了，愿您节中诸事吉祥。", "lunar", nil, nil, w = 4 },
    { "愿长者的智慧与您同在。", "lunar", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，愿这份善意带来福报。", "lunar", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{target}躬身恭贺春节", "lunar", "mounted", "body", w = 4 },
})

-- lunar, mysterious
add("mysterious", MEET, "speech", {
    { "春节。老人家们记得的事，比书上多。", "lunar", nil, nil, w = 4 },
    { "一枚先祖硬币，能买到什么，你想过没有？", "lunar", nil, nil, w = 4 },
    { "炮声是赶东西的。赶什么，你知道吧？", "lunar", nil, nil, w = 4 },
    { "月光林地那边，有些旧账又被翻出来了。", "lunar", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬被打退的那股邪恶，愿它睡得沉些。", "lunar", nil, nil, w = 4 },
    { "敬先祖，他们还听着呢。", "lunar", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。长者还有话等着我听。", "lunar", nil, nil, w = 4 },
    { "佳节愉快。这几天的响动，未必都是烟花。", "lunar", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。先祖看见了，我也看见了。", "lunar", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "摩挲着指间一枚古旧的硬币，", "lunar", nil, "hand alone", w = 4 },
})

-- lunar, jovial
add("jovial", MEET, "speech", {
    { "春节快乐！恭喜发财，硬币拿来！", "lunar", nil, nil, w = 4 },
    { "我这个头磕得可标准了，长者都夸响亮。", "lunar", "selftauren", nil, w = 4 },
    { "过节啦！吃到走不动才算数。", "lunar", "selfundead", nil, w = 4 },
    { "到处噼里啪啦的，我说话得靠吼。", "lunar", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬大餐，敬我快撑破的腰带！", "lunar", "selfundead", "water flask", w = 4 },
    { "为长者干杯，愿他们发硬币手松点！", "lunar", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，还有好几位长者等我去讨硬币呢。", "lunar", nil, nil, w = 4 },
    { "拜拜，祝你财运比炮仗还旺！", "lunar", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢多谢！祝你口袋叮当响。", "lunar", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "冲{target}连连作揖讨个节日彩头", "lunar", "mounted", "hand body mourning alone", w = 4 },
})

-- harvest, rough
add("rough", MEET, "speech", {
    { "收获节了，长桌都摆上了。", "harvest", nil, nil, w = 4 },
    { "过节归过节，别忘了那些没回来的兄弟。", "harvest", nil, "mourning", w = 4 },
    { "这顿席，是给硬骨头们摆的。", "harvest", nil, "mourning", w = 4 },
    { "吃好喝好，也算对得起替咱扛事的人。", "harvest", "selfundead", "mourning", w = 4 },
})
add("rough", "toast", "speech", {
    { "敬倒下的好汉！", "harvest", nil, "mourning hush water flask", w = 4 },
    { "这杯敬那些拿命换朋友周全的。", "harvest", nil, "mourning", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，去席上给老伙计们敬一杯。", "harvest", nil, "mourning", w = 4 },
    { "回见，好好活着，别辜负人家。", "harvest", nil, "mourning", w = 4 },
})
add("rough", "thanks", "speech", {
    { "谢了。肯拉人一把的，都是好样的。", "harvest", nil, nil, w = 4 },
})
add("rough", MEET, "acts", {
    { "按着胸口向{target}致意", "harvest", nil, "hand mourning alone", w = 4 },
})

-- harvest, noble
add("noble", MEET, "speech", {
    { "收获节安好，愿您不忘故人，亦得安宁。", "harvest", nil, "mourning", w = 4 },
    { "值此追思英烈之时，向您致意。", "harvest", nil, "mourning", w = 4 },
    { "盛宴当前，当念为同伴舍身之人。", "harvest", nil, "mourning", w = 4 },
    { "愿这份丰足，告慰昔日的牺牲。", "harvest", nil, "mourning", w = 4 },
})
add("noble", "toast", "speech", {
    { "敬为友捐躯的英雄们。", "harvest", nil, "mourning", w = 4 },
    { "愿逝者安息，生者不忘。", "harvest", nil, "mourning", w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞了，愿英灵护佑您。", "harvest", nil, nil, w = 4 },
    { "愿您珍重，莫负先烈所托。", "harvest", nil, "mourning", w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，危难相扶正是英雄本色。", "harvest", nil, nil, w = 4 },
})
add("noble", ALL, "manners", {
    { "肃然垂目，", "harvest", nil, "eyes mourning alone", w = 4 },
})

-- harvest, mysterious
add("mysterious", MEET, "speech", {
    { "收获节。席上总有几个空位，不是没人坐。", "harvest", nil, "mourning", w = 4 },
    { "这几天念谁的名字，谁就听得见。", "harvest", nil, "mourning", w = 4 },
    { "有些英雄，只剩下记得他们的人知道。", "harvest", nil, "mourning", w = 4 },
    { "丰收的不只是庄稼，还有回忆。", "harvest", nil, "mourning", w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬空着的那把椅子。", "harvest", nil, "mourning", w = 4 },
    { "敬没留下名字的那一位。", "harvest", nil, "mourning", w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。还有一位故人要悼。", "harvest", nil, "mourning", w = 4 },
    { "别忘了他们。他们可没忘了你。", "harvest", nil, "mourning", w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。肯伸手的人，会被记很久。", "harvest", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "往身旁的空处望了一眼，", "harvest", nil, "eyes mourning alone", w = 4 },
})

-- harvest, jovial
add("jovial", MEET, "speech", {
    { "收获节好！席面够大，挤挤还能坐。", "harvest", nil, nil, w = 4 },
    { "我替那些英雄多吃一份，他们准没意见。", "harvest", "selfundead", "mourning", w = 4 },
    { "过节呢，讲讲老伙计的糗事，他们爱听。", "harvest", nil, "mourning", w = 4 },
    { "那些好汉要是在，准跟我抢座位。", "harvest", nil, "mourning", w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬老伙计们，笑着敬，别哭丧脸！", "harvest", nil, "mourning water flask", w = 4 },
    { "为英雄们干杯，也为还能干杯的我们！", "harvest", nil, "mourning water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，席上的好位子可不等人。", "harvest", nil, nil, w = 4 },
    { "拜拜，吃好喝好，替他们也乐一乐！", "harvest", "undead", "mourning", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢！你这样的，够格上英雄席了。", "harvest", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "冲{target}指了指身边空出来的座位", "harvest", nil, "hand mourning alone", w = 4 },
})

-- darkmoon, rough
add("rough", MEET, "speech", {
    { "马戏团来了，去耍两把不？", "darkmoon", nil, nil, w = 4 },
    { "听说暗月的玩意儿挺费胆子。", "darkmoon", nil, nil, w = 4 },
    { "那算命的嘴里没一句废话，邪门。", "darkmoon", nil, nil, w = 4 },
    { "暗月马戏团一到，钱袋子就见瘦。", "darkmoon", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬马戏团，敬那些坑钱的摊子！", "darkmoon", nil, "water flask", w = 4 },
    { "喝！手气不好就拿酒补。", "darkmoon", nil, "water flask", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，逛马戏团去，手痒。", "darkmoon", nil, nil, w = 4 },
    { "回见，别把裤子都输摊子上。", "darkmoon", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "谢啦，比抽着上上签还痛快。", "darkmoon", nil, nil, w = 4 },
})
add("rough", ALL, "manners", {
    { "掂着钱袋盘算着玩几把，", "darkmoon", nil, "hand alone", w = 4 },
})

-- darkmoon, noble
add("noble", MEET, "speech", {
    { "暗月马戏团莅临，愿您尽兴而归。", "darkmoon", nil, nil, w = 4 },
    { "欣逢盛会，向您问好。", "darkmoon", nil, nil, w = 4 },
    { "听闻希拉斯·暗月又携奇珍而来，您可有兴致？", "darkmoon", nil, nil, w = 4 },
    { "愿命运的签文待您宽厚。", "darkmoon", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬远道而来的艺人们。", "darkmoon", nil, nil, w = 4 },
    { "愿诸位胆识与运气兼备。", "darkmoon", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "就此别过，愿您游园愉快。", "darkmoon", nil, nil, w = 4 },
    { "愿您在帐篷之间觅得妙趣。", "darkmoon", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，得此相助，实乃好运。", "darkmoon", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "扬手邀{target}同赏马戏盛况", "darkmoon", nil, "hand", w = 4 },
})

-- darkmoon, mysterious
add("mysterious", MEET, "speech", {
    { "暗月升起时，马戏团就知道该来了。", "darkmoon", nil, nil, w = 4 },
    { "算命的话，信一半就够你睡不着了。", "darkmoon", nil, nil, w = 4 },
    { "有些珍品，是自己挑主人的。", "darkmoon", nil, nil, w = 4 },
    { "帐篷后头的事，比台上的好看。", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那张还没翻开的牌。", "darkmoon", nil, nil, w = 4 },
    { "敬暗月照见的，也敬它藏起的。", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。有个签还没解完。", "darkmoon", nil, nil, w = 4 },
    { "马戏团拔营前，你我或许还会碰面。", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。签上说会有人帮我，原来是你。", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "在{target}眼前翻出一张暗月纸牌", "darkmoon", nil, "hand", w = 4 },
})

-- darkmoon, jovial
add("jovial", MEET, "speech", {
    { "马戏团来啦！你玩哪个摊子？", "darkmoon", nil, nil, w = 4 },
    { "算命的说我要走运，我付了钱他才说的。", "darkmoon", nil, nil, w = 4 },
    { "我刚赢了个大奖！在梦里。", "darkmoon", nil, nil, w = 4 },
    { "暗月的游戏太难了，肯定不是我手笨。", "darkmoon", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬暗月马戏团，敬我输掉的铜板！", "darkmoon", nil, "water flask", w = 4 },
    { "干杯！祝下一把准能赢！", "darkmoon", nil, "water flask hush", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，我跟那个套圈摊子还没完呢。", "darkmoon", nil, nil, w = 4 },
    { "拜拜，愿你抽到的全是好签！", "darkmoon", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢！好运分你一半，不许嫌少。", "darkmoon", nil, nil, w = 4 },
})
add("jovial", ALL, "manners", {
    { "抛着个小彩球笑嘻嘻的，", "darkmoon", nil, "hand mourning alone", w = 4 },
})

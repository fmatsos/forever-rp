local _, FRP = ...

-- Simplified Chinese (zhCN): pieces of the feasts of the game's calendar. Same layout as PiecesSituation.lua.
-- Noble says 您, the other tones 你. deuil keeps a joyful gesture away from words of mourning.

local P = FRP.PIECES.zh
local MEET = "greet friend"
local ALL = "greet friend toast battle victory thanks farewell"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end


-- voiledhiver, 粗犷
add("rustre", MEET, "speech", {
    { "冬幕节好啊！", "voiledhiver", nil, nil, w = 4 },
    { "冬天爷爷给你塞啥好东西没有？", "voiledhiver", nil, nil, w = 4 },
    { "到处挂得花里胡哨的，看着还挺顺眼。", "voiledhiver", nil, nil, w = 4 },
    { "过节了，别老绷着个脸。", "voiledhiver", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "冬幕节，满上满上！", "voiledhiver", nil, "hush water flask", w = 4 },
    { "敬那个大胡子老头儿，礼物可别漏了我！", "voiledhiver", nil, "hush", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "走了啊，冬幕节乐呵着点。", "voiledhiver", nil, nil, w = 4 },
    { "回头见，别忘了去瞅瞅礼物。", "voiledhiver", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "谢啦，你比冬天爷爷还靠得住。", "voiledhiver", nil, nil, w = 4 },
})
add("rustre", MEET, "acts", {
    { "朝{cible}晃了晃手里的节日礼包", "voiledhiver", nil, "main", w = 4 },
})

-- voiledhiver, 高雅
add("noble", MEET, "speech", {
    { "冬幕节安康，愿您阖家和乐。", "voiledhiver", nil, nil, w = 4 },
    { "值此冬幕佳节，向您问好。", "voiledhiver", nil, nil, w = 4 },
    { "街市张灯结彩，您也添了几分喜气吧？", "voiledhiver", nil, nil, w = 4 },
    { "愿冬幕节的欢喜，也有您的一份。", "voiledhiver", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "愿这冬幕节，人人都不至孤单。", "voiledhiver", nil, nil, w = 4 },
    { "敬佳节，敬在座的诸位。", "voiledhiver", nil, "water flask", w = 4 },
})
add("noble", "farewell", "speech", {
    { "就此别过，愿您冬幕节喜乐。", "voiledhiver", nil, nil, w = 4 },
    { "愿节日的灯火一路伴着您。", "voiledhiver", "pnj", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，这份心意胜过节礼。", "voiledhiver", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{cible}拱手道了一声佳节安好", "voiledhiver", nil, "main voix", w = 4, mute=true },
})

-- voiledhiver, 神秘
add("mysterious", MEET, "speech", {
    { "冬幕节到了。有些盒子，拆开前最有意思。", "voiledhiver", nil, nil, w = 4 },
    { "冬天爷爷知道的事，比他说出来的多。", "voiledhiver", nil, nil, w = 4 },
    { "那些雪人一直在看着，你发觉没有？", "voiledhiver", nil, nil, w = 4 },
    { "礼物总会送到。问题是谁送的。", "voiledhiver", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬没署名的那份礼物。", "voiledhiver", nil, nil, w = 4 },
    { "敬冬幕节，敬包得严严实实的秘密。", "voiledhiver", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。留神身后的雪人。", "voiledhiver", nil, nil, w = 4 },
    { "冬幕节愉快。今年你会收到什么，我先不说。", "voiledhiver", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。这份情，我替你包好收着。", "voiledhiver", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "不动声色地藏起一个扎着缎带的小盒子，", "voiledhiver", nil, "main solo", w = 4 },
})

-- voiledhiver, 开朗
add("jovial", MEET, "speech", {
    { "冬幕节快乐！礼物呢礼物呢？", "voiledhiver", nil, nil, w = 4 },
    { "我刚跟一个雪人聊了半天，它比我沉得住气。", "voiledhiver", nil, nil, w = 4 },
    { "过节啦！谁不笑谁负责拆缎带。", "voiledhiver", nil, nil, w = 4 },
    { "你看我像不像冬天爷爷？就差那把胡子和肚子了。", "voiledhiver", "moifemme barbe", nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "为冬天爷爷干杯，愿他的口袋没有底！", "voiledhiver", nil, "water flask", w = 4 },
    { "敬烟林牧场，敬吃撑了的自己！", "voiledhiver", "moimort", "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "拜拜！我去礼物堆里碰碰运气。", "voiledhiver", nil, nil, w = 4 },
    { "冬幕节快乐，拆礼物可别手抖啊！", "voiledhiver", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢多谢！你一定是冬天爷爷派来的。", "voiledhiver", nil, nil, w = 4 },
})
add("jovial", ALL, "manners", {
    { "哼着冬幕节的小调，", "voiledhiver", nil, "voix deuil solo", w = 4 },
})

-- solstice, 粗犷
add("rustre", MEET, "speech", {
    { "火焰节到了，篝火烧得够旺！", "solstice", nil, nil, w = 4 },
    { "敢不敢从火堆上蹦过去？", "solstice", "tauren", nil, w = 4 },
    { "这节过得，连眉毛都快燎着了。", "solstice", nil, nil, w = 4 },
    { "过节嘛，往火边凑凑，热闹。", "solstice", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "敬篝火，烧他个痛快！", "solstice", nil, "hush", w = 4 },
    { "节火再旺，也烤不干我这杯！", "solstice", nil, "water flask", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "走了，看着点火星子，别燎了衣裳。", "solstice", nil, nil, w = 4 },
    { "回见，火边给你占个地儿。", "solstice", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "谢了啊，你这人，热乎！", "solstice", nil, nil, w = 4 },
})
add("rustre", ALL, "manners", {
    { "掸掸身上的火星子，", "solstice", nil, "main solo", w = 4 },
})

-- solstice, 高雅
add("noble", MEET, "speech", {
    { "仲夏火焰节安好，愿圣火为您添福。", "solstice", "mort", nil, w = 4 },
    { "篝火长明，谨向您致节日之意。", "solstice", nil, nil, w = 4 },
    { "适逢盛夏佳节，愿您神采常在。", "solstice", nil, nil, w = 4 },
    { "各处燃起节火，见之令人振奋。", "solstice", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬这长燃的节火。", "solstice", nil, nil, w = 4 },
    { "愿盛夏的光焰，常照诸位前路。", "solstice", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞了，愿节火护您周全。", "solstice", nil, nil, w = 4 },
    { "愿您在火光与欢笑中尽兴。", "solstice", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "承蒙相助，这份热忱如节火一般。", "solstice", "moimort", nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "抬手向{cible}致以火焰节的问候", "solstice", nil, "main", w = 4 },
})

-- solstice, 神秘
add("mysterious", MEET, "speech", {
    { "火光里能看见些东西，你敢看吗？", "solstice", nil, nil, w = 4 },
    { "仲夏的火，烧的不只是柴。", "solstice", nil, nil, w = 4 },
    { "影子在篝火旁跳得比人欢。", "solstice", nil, nil, w = 4 },
    { "一年里火最旺的时候，秘密也最容易见光。", "solstice", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬火焰，它从不替人保密。", "solstice", nil, nil, w = 4 },
    { "敬篝火熄灭后剩下的那点东西。", "solstice", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我往暗处去了，火光太亮。", "solstice", nil, nil, w = 4 },
    { "别盯着火看太久，它会回望你。", "solstice", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。火会记得你，我也会。", "solstice", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "眼里映着跳动的火光，", "solstice", nil, "yeux solo", w = 4 },
})

-- solstice, 开朗
add("jovial", MEET, "speech", {
    { "火焰节快乐！我的袖子暂时还没着。", "solstice", nil, nil, w = 4 },
    { "跳火堆比赛，我负责在边上叫好！", "solstice", nil, nil, w = 4 },
    { "热热闹闹的，连石头都想跳舞了。", "solstice", nil, nil, w = 4 },
    { "这么大的篝火，烤点什么不过分吧？", "solstice", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬篝火，敬我那差点烧焦的眉毛！", "solstice", nil, nil, w = 4 },
    { "干杯！这会儿谁泼水谁扫兴！", "solstice", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，我再去给火堆添把柴！", "solstice", nil, nil, w = 4 },
    { "回头见，别让火苗追着你屁股跑！", "solstice", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "谢啦！你这人比篝火还热心。", "solstice", "mort", nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "学着火苗扭来扭去地向{cible}问好", "solstice", "monte moitauren", "corps deuil solo", w = 4 },
})

-- sanssaint, 粗犷
add("rustre", MEET, "speech", {
    { "万圣节了，给糖还是捣蛋？", "sanssaint", nil, nil, w = 4 },
    { "南瓜头摆得到处都是，瞅着还挺带劲。", "sanssaint", nil, nil, w = 4 },
    { "听说无头骑士又要出来溜达了。", "sanssaint", nil, nil, w = 4 },
    { "烧柳条人去，看着就解气！", "sanssaint", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "敬那个没脑袋的家伙！", "sanssaint", nil, "hush", w = 4 },
    { "喝！管他什么鬼，来了一块儿灌。", "sanssaint", nil, "water flask", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "走了，当心脑袋，别叫那骑士借了去。", "sanssaint", nil, nil, w = 4 },
    { "回见，糖省着点吃。", "sanssaint", "mort", nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "谢了，这可比一把糖实在。", "sanssaint", nil, nil, w = 4 },
})
add("rustre", ALL, "manners", {
    { "颠着手里的小南瓜，", "sanssaint", nil, "main solo", w = 4 },
})

-- sanssaint, 高雅
add("noble", MEET, "speech", {
    { "万圣节安好，愿您不受邪祟惊扰。", "sanssaint", nil, nil, w = 4 },
    { "自由得来不易，愿您佳节顺意。", "sanssaint", nil, nil, w = 4 },
    { "灯影幢幢，适逢万圣，特来问候。", "sanssaint", nil, nil, w = 4 },
    { "愿您收获的只有糖果，没有恶作剧。", "sanssaint", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬挣脱枷锁的意志。", "sanssaint", nil, nil, w = 4 },
    { "愿邪祟远避，诸位平安。", "sanssaint", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "就此告辞，愿您佳节无惊无扰。", "sanssaint", nil, nil, w = 4 },
    { "南瓜灯明，愿它照您安稳。", "sanssaint", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "谢过您，这可比糖果珍贵得多。", "sanssaint", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{cible}欠身奉上一颗节日糖果", "sanssaint", "monte", "main corps", w = 4 },
})

-- sanssaint, 神秘
add("mysterious", MEET, "speech", {
    { "万圣节。这几天连影子都不大老实。", "sanssaint", nil, nil, w = 4 },
    { "南瓜里的烛火在眨眼，你看见了吗？", "sanssaint", nil, nil, w = 4 },
    { "有个骑手在找脑袋。看好你的。", "sanssaint", nil, nil, w = 4 },
    { "这一天，死去的和活着的离得很近。", "sanssaint", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬柳条人，烧掉的就别再回来。", "sanssaint", nil, nil, w = 4 },
    { "敬那些不肯再受人摆布的亡魂。", "sanssaint", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我先走。听见马蹄声就别回头。", "sanssaint", nil, nil, w = 4 },
    { "万圣节愉快。敲门声响时，想清楚再开。", "sanssaint", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。这笔账记在南瓜灯底下。", "sanssaint", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "把半张脸藏进南瓜灯的影子里，", "sanssaint", nil, "corps solo", w = 4 },
})

-- sanssaint, 开朗
add("jovial", MEET, "speech", {
    { "不给糖我就扮鬼脸啦！", "sanssaint", nil, nil, w = 4 },
    { "我这张脸，不用打扮就很应景！", "sanssaint", "moifemme moihumain moielfe", nil, w = 4 },
    { "万圣节快乐！你脑袋还在脖子上吧？", "sanssaint", nil, nil, w = 4 },
    { "旅店老板发糖呢，晚了可只剩恶作剧了。", "sanssaint", "aubergiste", nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬南瓜，敬肚子里的糖！", "sanssaint", "moimort", "water flask", w = 4 },
    { "干杯！变成什么怪样都别赖我。", "sanssaint", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "溜了溜了，我得赶在糖发完前到旅店。", "sanssaint", nil, nil, w = 4 },
    { "拜拜，愿你捉弄得了别人，别人捉弄不了你！", "sanssaint", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢！下回捣蛋一定绕开你。", "sanssaint", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "冲{cible}龇牙咧嘴扮了个鬼脸", "sanssaint", nil, "mine deuil solo", w = 4 },
})

-- amour, 粗犷
add("rustre", MEET, "speech", {
    { "情人节了，到处腻歪得慌。", "amour", nil, nil, w = 4 },
    { "咋样，有人给你递信物没有？", "amour", nil, nil, w = 4 },
    { "卫兵都忙着收礼呢，稀罕。", "amour", "garde", nil, w = 4 },
    { "过节嘛，好听话我也整一句：祝你有人惦记。", "amour", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "敬看对眼的，也敬打光棍的！", "amour", nil, "hush water flask", w = 4 },
    { "这杯敬心上人，没有就敬酒。", "amour", nil, "water flask", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "走了，别光顾着傻乐，把钱袋看好。", "amour", nil, nil, w = 4 },
    { "回见，祝你收礼收到手软。", "amour", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "谢了啊，可别多想，纯道谢。", "amour", nil, nil, w = 4 },
})
add("rustre", ALL, "manners", {
    { "别别扭扭地装出一副不稀罕过节的样子，", "amour", nil, "main solo", w = 4 },
})

-- amour, 高雅
add("noble", MEET, "speech", {
    { "情人节安好，愿您得遇知心之人。", "amour", nil, nil, w = 4 },
    { "值此佳节，愿您所念皆有回音。", "amour", nil, nil, w = 4 },
    { "佳节温情，也请收下我的问候。", "amour", nil, nil, w = 4 },
    { "愿珍重您的人，都在身旁。", "amour", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬真挚的情意。", "amour", nil, nil, w = 4 },
    { "愿有情人长相守，离别者得重逢。", "amour", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞了，愿您为人所念。", "amour", nil, nil, w = 4 },
    { "愿这佳节的温柔常随您身。", "amour", "moimort", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，此番盛情我铭记于心。", "amour", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{cible}递上一份聊表敬意的小礼", "amour", nil, "main", w = 4 },
})

-- amour, 神秘
add("mysterious", MEET, "speech", {
    { "情人节。有人偷偷看你呢，不是我。", "amour", nil, nil, w = 4 },
    { "香气太浓的礼物，往往藏着话。", "amour", nil, nil, w = 4 },
    { "这几天送出去的东西，可不容易收回来。", "amour", nil, nil, w = 4 },
    { "卫兵也在收信物。想想他们会说漏什么。", "amour", "garde", nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那些没说出口的名字。", "amour", nil, nil, w = 4 },
    { "敬暗处的倾慕，亮处的装傻。", "amour", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。若有人问起信物，你没见过我。", "amour", nil, nil, w = 4 },
    { "佳节愉快。看清落款再脸红。", "amour", "mort", nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。这份好意，我不告诉别人。", "amour", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "朝{cible}意味深长地挤了挤眼", "amour", nil, "yeux mine solo", w = 4 },
})

-- amour, 开朗
add("jovial", MEET, "speech", {
    { "情人节快乐！我的礼物在路上，大概吧。", "amour", nil, nil, w = 4 },
    { "这几天谁对我笑，我都当是喜欢我。", "amour", nil, nil, w = 4 },
    { "到处都在送礼，连我的影子都成双了。", "amour", nil, nil, w = 4 },
    { "要信物没有，要笑脸管够！", "amour", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬爱情！敬它千万别绕着我走！", "amour", nil, "water flask", w = 4 },
    { "为所有没收到礼物的好汉干一杯！", "amour", nil, "water flask hush", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，我得去偶遇一下我的缘分。", "amour", nil, nil, w = 4 },
    { "拜拜，愿你的信物多得抱不住！", "amour", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "谢谢你！我差点就当成表白了。", "amour", nil, nil, w = 4 },
})
add("jovial", ALL, "manners", {
    { "捧着脸笑得甜滋滋地，", "amour", "moimort", "main mine deuil solo", w = 4 },
})

-- enfants, 粗犷
add("rustre", MEET, "speech", {
    { "儿童周了，到处是小崽子乱窜。", "enfants", nil, nil, w = 4 },
    { "带娃的活儿可不比打架轻松。", "enfants", nil, nil, w = 4 },
    { "孤儿院的小家伙们放风了，热闹得很。", "enfants", nil, nil, w = 4 },
    { "走路看着点，别踢着小娃娃。", "enfants", "tauren", nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "敬那帮无依无靠的小鬼，愿他们长得壮实！", "enfants", nil, "deuil", w = 4 },
    { "敬小崽子们，嗓门一个比一个大！", "enfants", nil, "water flask", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "走了，见着哪个孩子迷路给搭把手。", "enfants", nil, nil, w = 4 },
    { "回见，别让小鬼把你兜里掏空了。", "enfants", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "谢了，够意思，回头让小鬼们也学学你。", "enfants", nil, nil, w = 4 },
})
add("rustre", ALL, "manners", {
    { "扭头瞅了瞅乱跑的小鬼，", "enfants", nil, "tete solo", w = 4 },
})

-- enfants, 高雅
add("noble", MEET, "speech", {
    { "儿童周安好，愿孩子们笑语常在。", "enfants", nil, nil, w = 4 },
    { "能见孤儿们开怀，实乃幸事。", "enfants", nil, nil, w = 4 },
    { "这一周，愿您也怀一颗赤子之心。", "enfants", "mort", nil, w = 4 },
    { "孩子们正盼着见识英雄风采呢。", "enfants", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "愿每个孩子都有归处。", "enfants", nil, "deuil", w = 4 },
    { "敬那些照看孤儿的人们。", "enfants", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞，愿您童心常在。", "enfants", nil, nil, w = 4 },
    { "愿您此行所见，皆是孩童笑颜。", "enfants", "pnj", nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，您的善意堪为孩子们的榜样。", "enfants", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "颔首向{cible}致以儿童周的问候", "enfants", nil, "tete", w = 4 },
})

-- enfants, 神秘
add("mysterious", MEET, "speech", {
    { "儿童周。小孩子看得见大人忽略的东西。", "enfants", nil, nil, w = 4 },
    { "有个孩子一直盯着我，大概看穿了什么。", "enfants", nil, nil, w = 4 },
    { "别在小鬼面前说秘密，他们记性好得很。", "enfants", nil, nil, w = 4 },
    { "眼下的英雄，在孩子嘴里会变成什么样呢？", "enfants", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那些早早学会沉默的孩子。", "enfants", nil, "deuil", w = 4 },
    { "敬童言，它最难收买。", "enfants", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。有个小家伙正跟着我。", "enfants", nil, nil, w = 4 },
    { "记住，孩子问的问题，别急着答。", "enfants", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。这事连小鬼我也不告诉。", "enfants", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "朝周围的小家伙们扫了一眼，", "enfants", nil, "yeux solo", w = 4 },
})

-- enfants, 开朗
add("jovial", MEET, "speech", {
    { "儿童周快乐！你也是来装大英雄的？", "enfants", nil, nil, w = 4 },
    { "小家伙问我打过龙没有，我正编着呢。", "enfants", nil, nil, w = 4 },
    { "小鬼们精力太旺，我先认输，你呢？", "enfants", nil, nil, w = 4 },
    { "我跟孩子们比赛鬼脸，输得很惨。", "enfants", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬小鬼头们，敬他们用不完的力气！", "enfants", nil, "water flask", w = 4 },
    { "为终于能坐下歇会儿的大人们干杯！", "enfants", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，再不走，小家伙们又要缠着我讲故事了。", "enfants", nil, nil, w = 4 },
    { "拜拜，愿你被问到的问题都答得上来！", "enfants", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "谢啦！我要跟小家伙们说你是大英雄。", "enfants", nil, nil, w = 4 },
})
add("jovial", ALL, "manners", {
    { "学着小孩子的样子摇头晃脑地，", "enfants", nil, "tete deuil solo", w = 4 },
})

-- artifices, 粗犷
add("rustre", MEET, "speech", {
    { "放烟花啦，动静够大的！", "artifices", nil, nil, w = 4 },
    { "砰砰砰的，耳朵都震麻了。", "artifices", nil, nil, w = 4 },
    { "整夜不停地放，谁还睡得着。", "artifices", nil, nil, w = 4 },
    { "一个钟头一回，可别错过了。", "artifices", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "敬那几声响，听着就提气！", "artifices", nil, nil, w = 4 },
    { "走一个，跟着烟花一块儿响！", "artifices", nil, "hush water flask", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "走了，找个好地方看炮仗去。", "artifices", nil, nil, w = 4 },
    { "回见，别站太近，燎了眉毛。", "artifices", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "谢了，这忙帮得响亮！", "artifices", nil, nil, w = 4 },
})
add("rustre", ALL, "manners", {
    { "捂着一只耳朵扯开嗓门，", "artifices", nil, "main voix solo", w = 4, loud=true },
})

-- artifices, 高雅
add("noble", MEET, "speech", {
    { "烟花盛典，愿您目悦心欢。", "artifices", nil, nil, w = 4 },
    { "适逢大庆，谨向您道贺。", "artifices", nil, nil, w = 4 },
    { "各族同庆，愿这份喜悦也属于您。", "artifices", nil, nil, w = 4 },
    { "烟火虽短，愿您的好时光长久。", "artifices", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬这普天同庆之时。", "artifices", nil, nil, w = 4 },
    { "愿此盛景，岁岁常有。", "artifices", nil, "hush", w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞了，愿您尽赏今番花火。", "artifices", nil, nil, w = 4 },
    { "愿漫天华彩为您添喜。", "artifices", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，这一臂之助，胜过满天花火。", "artifices", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{cible}拱手致庆典之贺", "artifices", nil, "main", w = 4 },
})

-- artifices, 神秘
add("mysterious", MEET, "speech", {
    { "烟花一响，说什么都没人听得见。正好。", "artifices", nil, nil, w = 4 },
    { "火光亮起的那一瞬，看清身边是谁。", "artifices", nil, nil, w = 4 },
    { "每个钟头一次。有人拿它对暗号。", "artifices", nil, nil, w = 4 },
    { "热闹的时候，最适合悄悄离开。", "artifices", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那一闪即逝的光。", "artifices", nil, nil, w = 4 },
    { "敬巨响掩护下的悄悄话。", "artifices", nil, "hush", w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我趁下一轮花火走。", "artifices", nil, nil, w = 4 },
    { "下一声响过，你就找不着我了。", "artifices", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。响声过后，我还记得。", "artifices", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "掐着指头算着下一轮花火，", "artifices", nil, "main solo", w = 4 },
})

-- artifices, 开朗
add("jovial", MEET, "speech", {
    { "庆典快乐！我的耳朵还在嗡嗡呢。", "artifices", nil, nil, w = 4 },
    { "看烟花看得脖子都僵了！", "artifices", nil, nil, w = 4 },
    { "嘭！怎么样，我学得像不像？", "artifices", nil, nil, w = 4 },
    { "放得这么欢，我的钱袋看着都心疼。", "artifices", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬烟花，敬它炸得比我的嗓门还响！", "artifices", nil, "hush water flask", w = 4 },
    { "干杯！下一朵开之前喝完。", "artifices", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，我得抢个看热闹的好位置。", "artifices", nil, nil, w = 4 },
    { "拜拜，愿火星子专挑别人落！", "artifices", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢！真想给你单放一朵大的。", "artifices", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "张开双手冲{cible}比了个烟花炸开的样子", "artifices", nil, "main corps deuil", w = 4 },
})

-- jardin, 粗犷
add("rustre", MEET, "speech", {
    { "复活节到了，草里藏的蛋找着没？", "jardin", nil, nil, w = 4 },
    { "一把年纪了还扒草找蛋，你别笑。", "jardin", "jeune", nil, w = 4 },
    { "彩蛋藏得够贼的。", "jardin", nil, nil, w = 4 },
    { "过节了，踩草地可得看着脚下。", "jardin", "tauren", nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "敬那些藏蛋的，藏得真损！", "jardin", nil, "water flask", w = 4 },
    { "喝！找不着蛋，酒总找得着。", "jardin", nil, "water flask", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "走了，扒草丛去。", "jardin", nil, nil, w = 4 },
    { "回见，捡着好的别忘了吱一声。", "jardin", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "谢了，比捡个大彩蛋还美。", "jardin", nil, nil, w = 4 },
})
add("rustre", ALL, "manners", {
    { "拍掉膝盖上的草屑，", "jardin", "monte moitauren", "main solo", w = 4 },
})

-- jardin, 高雅
add("noble", MEET, "speech", {
    { "复活节安好，愿您处处逢惊喜。", "jardin", nil, nil, w = 4 },
    { "春意融融，愿您节日顺遂。", "jardin", "moimort", nil, w = 4 },
    { "听闻彩蛋藏于少年英杰启程之地，颇有雅趣。", "jardin", nil, nil, w = 4 },
    { "愿您所寻之物，皆不落空。", "jardin", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬草木新生。", "jardin", nil, nil, w = 4 },
    { "愿年轻的勇者们各有所获。", "jardin", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "就此别过，愿您满载欢喜。", "jardin", nil, nil, w = 4 },
    { "愿您脚下处处有彩头。", "jardin", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "承您援手，感激不尽。", "jardin", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{cible}奉上一枚描花彩蛋", "jardin", nil, "main", w = 4 },
})

-- jardin, 神秘
add("mysterious", MEET, "speech", {
    { "复活节。藏起来的，未必只有蛋。", "jardin", nil, nil, w = 4 },
    { "蛋壳里装着什么，敲开之前谁也不知道。", "jardin", nil, nil, w = 4 },
    { "草丛这几天格外有心事。", "jardin", nil, nil, w = 4 },
    { "会藏东西的人，这几天最得意。", "jardin", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬藏得最深的那一枚。", "jardin", nil, nil, w = 4 },
    { "敬壳里的沉默。", "jardin", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。我的蛋藏在哪儿，别问。", "jardin", nil, nil, w = 4 },
    { "佳节愉快。低头时，也别忘了身后。", "jardin", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。回头告诉你一处好草丛，只告诉你。", "jardin", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "朝{cible}亮了亮掌心里的彩蛋又悄悄收起", "jardin", nil, "main solo", w = 4 },
})

-- jardin, 开朗
add("jovial", MEET, "speech", {
    { "复活节快乐！你兜里鼓鼓的，是蛋吧？", "jardin", nil, nil, w = 4 },
    { "我找蛋的本事一流，就是眼神不太配合。", "jardin", nil, nil, w = 4 },
    { "要是有个蛋自己滚到我跟前就好了。", "jardin", nil, nil, w = 4 },
    { "嘘，那丛草我先看上的！", "jardin", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬彩蛋，敬我空空的篮子！", "jardin", nil, "water flask", w = 4 },
    { "干杯！祝大家的蛋都别碎在兜里。", "jardin", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，再不去蛋都被小年轻捡光了。", "jardin", "jeune", nil, w = 4 },
    { "拜拜，愿你一弯腰就是一个蛋！", "jardin", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢！这份情值一篮子彩蛋。", "jardin", nil, nil, w = 4 },
})
add("jovial", ALL, "manners", {
    { "晃着个空篮子乐呵呵地，", "jardin", nil, "main deuil solo", w = 4 },
})

-- lunaire, 粗犷
add("rustre", MEET, "speech", {
    { "春节好！放炮仗喽！", "lunaire", nil, "hush", w = 4 },
    { "长者们可都出来了，去磕个头不亏。", "lunaire", "moitauren", nil, w = 4 },
    { "这几天好吃好喝，甭客气。", "lunaire", "mort", nil, w = 4 },
    { "月光林地那边闹腾着呢。", "lunaire", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "敬老祖宗，敬他们攒下的家底！", "lunaire", nil, nil, w = 4 },
    { "过节就得喝，喝它个热热闹闹！", "lunaire", nil, "hush water flask", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "走了，看长者去，听说还给硬币呢。", "lunaire", nil, nil, w = 4 },
    { "回见，炮仗声大，护着点耳朵。", "lunaire", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "谢了，这情分比先祖硬币还沉。", "lunaire", nil, nil, w = 4 },
})
add("rustre", ALL, "manners", {
    { "抱拳晃了两下，", "lunaire", nil, "main solo", w = 4 },
})

-- lunaire, 高雅
add("noble", MEET, "speech", {
    { "春节安康，愿您福泽绵长。", "lunaire", "mort", nil, w = 4 },
    { "值此佳节，愿先祖护佑您阖家。", "lunaire", nil, nil, w = 4 },
    { "恭祝节禧，万事顺遂。", "lunaire", nil, nil, w = 4 },
    { "愿长者的恩泽，您我同沐。", "lunaire", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬睿智的先祖。", "lunaire", nil, nil, w = 4 },
    { "愿古老的邪恶永不复起。", "lunaire", nil, "hush", w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞了，愿您节中诸事吉祥。", "lunaire", nil, nil, w = 4 },
    { "愿长者的智慧与您同在。", "lunaire", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，愿这份善意带来福报。", "lunaire", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{cible}躬身恭贺春节", "lunaire", "monte", "corps", w = 4 },
})

-- lunaire, 神秘
add("mysterious", MEET, "speech", {
    { "春节。老人家们记得的事，比书上多。", "lunaire", nil, nil, w = 4 },
    { "一枚先祖硬币，能买到什么，你想过没有？", "lunaire", nil, nil, w = 4 },
    { "炮声是赶东西的。赶什么，你知道吧？", "lunaire", nil, nil, w = 4 },
    { "月光林地那边，有些旧账又被翻出来了。", "lunaire", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬被打退的那股邪恶，愿它睡得沉些。", "lunaire", nil, nil, w = 4 },
    { "敬先祖，他们还听着呢。", "lunaire", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。长者还有话等着我听。", "lunaire", nil, nil, w = 4 },
    { "佳节愉快。这几天的响动，未必都是烟花。", "lunaire", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。先祖看见了，我也看见了。", "lunaire", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "摩挲着指间一枚古旧的硬币，", "lunaire", nil, "main solo", w = 4 },
})

-- lunaire, 开朗
add("jovial", MEET, "speech", {
    { "春节快乐！恭喜发财，硬币拿来！", "lunaire", nil, nil, w = 4 },
    { "我这个头磕得可标准了，长者都夸响亮。", "lunaire", "moitauren", nil, w = 4 },
    { "过节啦！吃到走不动才算数。", "lunaire", "moimort", nil, w = 4 },
    { "到处噼里啪啦的，我说话得靠吼。", "lunaire", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬大餐，敬我快撑破的腰带！", "lunaire", "moimort", "water flask", w = 4 },
    { "为长者干杯，愿他们发硬币手松点！", "lunaire", nil, "water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，还有好几位长者等我去讨硬币呢。", "lunaire", nil, nil, w = 4 },
    { "拜拜，祝你财运比炮仗还旺！", "lunaire", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢多谢！祝你口袋叮当响。", "lunaire", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "冲{cible}连连作揖讨个节日彩头", "lunaire", "monte", "main corps deuil solo", w = 4 },
})

-- moissons, 粗犷
add("rustre", MEET, "speech", {
    { "收获节了，长桌都摆上了。", "moissons", nil, nil, w = 4 },
    { "过节归过节，别忘了那些没回来的兄弟。", "moissons", nil, "deuil", w = 4 },
    { "这顿席，是给硬骨头们摆的。", "moissons", nil, "deuil", w = 4 },
    { "吃好喝好，也算对得起替咱扛事的人。", "moissons", "moimort", "deuil", w = 4 },
})
add("rustre", "toast", "speech", {
    { "敬倒下的好汉！", "moissons", nil, "deuil hush water flask", w = 4 },
    { "这杯敬那些拿命换朋友周全的。", "moissons", nil, "deuil", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "走了，去席上给老伙计们敬一杯。", "moissons", nil, "deuil", w = 4 },
    { "回见，好好活着，别辜负人家。", "moissons", nil, "deuil", w = 4 },
})
add("rustre", "thanks", "speech", {
    { "谢了。肯拉人一把的，都是好样的。", "moissons", nil, nil, w = 4 },
})
add("rustre", MEET, "acts", {
    { "按着胸口向{cible}致意", "moissons", nil, "main deuil solo", w = 4 },
})

-- moissons, 高雅
add("noble", MEET, "speech", {
    { "收获节安好，愿您不忘故人，亦得安宁。", "moissons", nil, "deuil", w = 4 },
    { "值此追思英烈之时，向您致意。", "moissons", nil, "deuil", w = 4 },
    { "盛宴当前，当念为同伴舍身之人。", "moissons", nil, "deuil", w = 4 },
    { "愿这份丰足，告慰昔日的牺牲。", "moissons", nil, "deuil", w = 4 },
})
add("noble", "toast", "speech", {
    { "敬为友捐躯的英雄们。", "moissons", nil, "deuil", w = 4 },
    { "愿逝者安息，生者不忘。", "moissons", nil, "deuil", w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辞了，愿英灵护佑您。", "moissons", nil, nil, w = 4 },
    { "愿您珍重，莫负先烈所托。", "moissons", nil, "deuil", w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，危难相扶正是英雄本色。", "moissons", nil, nil, w = 4 },
})
add("noble", ALL, "manners", {
    { "肃然垂目，", "moissons", nil, "yeux deuil solo", w = 4 },
})

-- moissons, 神秘
add("mysterious", MEET, "speech", {
    { "收获节。席上总有几个空位，不是没人坐。", "moissons", nil, "deuil", w = 4 },
    { "这几天念谁的名字，谁就听得见。", "moissons", nil, "deuil", w = 4 },
    { "有些英雄，只剩下记得他们的人知道。", "moissons", nil, "deuil", w = 4 },
    { "丰收的不只是庄稼，还有回忆。", "moissons", nil, "deuil", w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬空着的那把椅子。", "moissons", nil, "deuil", w = 4 },
    { "敬没留下名字的那一位。", "moissons", nil, "deuil", w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。还有一位故人要悼。", "moissons", nil, "deuil", w = 4 },
    { "别忘了他们。他们可没忘了你。", "moissons", nil, "deuil", w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。肯伸手的人，会被记很久。", "moissons", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "往身旁的空处望了一眼，", "moissons", nil, "yeux deuil solo", w = 4 },
})

-- moissons, 开朗
add("jovial", MEET, "speech", {
    { "收获节好！席面够大，挤挤还能坐。", "moissons", nil, nil, w = 4 },
    { "我替那些英雄多吃一份，他们准没意见。", "moissons", "moimort", "deuil", w = 4 },
    { "过节呢，讲讲老伙计的糗事，他们爱听。", "moissons", nil, "deuil", w = 4 },
    { "那些好汉要是在，准跟我抢座位。", "moissons", nil, "deuil", w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬老伙计们，笑着敬，别哭丧脸！", "moissons", nil, "deuil water flask", w = 4 },
    { "为英雄们干杯，也为还能干杯的我们！", "moissons", nil, "deuil water flask", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，席上的好位子可不等人。", "moissons", nil, nil, w = 4 },
    { "拜拜，吃好喝好，替他们也乐一乐！", "moissons", "mort", "deuil", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢！你这样的，够格上英雄席了。", "moissons", nil, nil, w = 4 },
})
add("jovial", MEET, "acts", {
    { "冲{cible}指了指身边空出来的座位", "moissons", nil, "main deuil solo", w = 4 },
})

-- sombrelune, 粗犷
add("rustre", MEET, "speech", {
    { "马戏团来了，去耍两把不？", "sombrelune", nil, nil, w = 4 },
    { "听说暗月的玩意儿挺费胆子。", "sombrelune", nil, nil, w = 4 },
    { "那算命的嘴里没一句废话，邪门。", "sombrelune", nil, nil, w = 4 },
    { "暗月马戏团一到，钱袋子就见瘦。", "sombrelune", nil, nil, w = 4 },
})
add("rustre", "toast", "speech", {
    { "敬马戏团，敬那些坑钱的摊子！", "sombrelune", nil, "water flask", w = 4 },
    { "喝！手气不好就拿酒补。", "sombrelune", nil, "water flask", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "走了，逛马戏团去，手痒。", "sombrelune", nil, nil, w = 4 },
    { "回见，别把裤子都输摊子上。", "sombrelune", nil, nil, w = 4 },
})
add("rustre", "thanks", "speech", {
    { "谢啦，比抽着上上签还痛快。", "sombrelune", nil, nil, w = 4 },
})
add("rustre", ALL, "manners", {
    { "掂着钱袋盘算着玩几把，", "sombrelune", nil, "main solo", w = 4 },
})

-- sombrelune, 高雅
add("noble", MEET, "speech", {
    { "暗月马戏团莅临，愿您尽兴而归。", "sombrelune", nil, nil, w = 4 },
    { "欣逢盛会，向您问好。", "sombrelune", nil, nil, w = 4 },
    { "听闻希拉斯·暗月又携奇珍而来，您可有兴致？", "sombrelune", nil, nil, w = 4 },
    { "愿命运的签文待您宽厚。", "sombrelune", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬远道而来的艺人们。", "sombrelune", nil, nil, w = 4 },
    { "愿诸位胆识与运气兼备。", "sombrelune", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "就此别过，愿您游园愉快。", "sombrelune", nil, nil, w = 4 },
    { "愿您在帐篷之间觅得妙趣。", "sombrelune", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多谢您，得此相助，实乃好运。", "sombrelune", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{cible}扬手，邀其同赏马戏盛况", "sombrelune", nil, "main", w = 4 },
})

-- sombrelune, 神秘
add("mysterious", MEET, "speech", {
    { "暗月升起时，马戏团就知道该来了。", "sombrelune", nil, nil, w = 4 },
    { "算命的话，信一半就够你睡不着了。", "sombrelune", nil, nil, w = 4 },
    { "有些珍品，是自己挑主人的。", "sombrelune", nil, nil, w = 4 },
    { "帐篷后头的事，比台上的好看。", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那张还没翻开的牌。", "sombrelune", nil, nil, w = 4 },
    { "敬暗月照见的，也敬它藏起的。", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。有个签还没解完。", "sombrelune", nil, nil, w = 4 },
    { "马戏团拔营前，你我或许还会碰面。", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。签上说会有人帮我，原来是你。", "sombrelune", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "在{cible}眼前翻出一张暗月纸牌", "sombrelune", nil, "main", w = 4 },
})

-- sombrelune, 开朗
add("jovial", MEET, "speech", {
    { "马戏团来啦！你玩哪个摊子？", "sombrelune", nil, nil, w = 4 },
    { "算命的说我要走运，我付了钱他才说的。", "sombrelune", nil, nil, w = 4 },
    { "我刚赢了个大奖！在梦里。", "sombrelune", nil, nil, w = 4 },
    { "暗月的游戏太难了，肯定不是我手笨。", "sombrelune", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬暗月马戏团，敬我输掉的铜板！", "sombrelune", nil, "water flask", w = 4 },
    { "干杯！祝下一把准能赢！", "sombrelune", nil, "water flask hush", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，我跟那个套圈摊子还没完呢。", "sombrelune", nil, nil, w = 4 },
    { "拜拜，愿你抽到的全是好签！", "sombrelune", nil, nil, w = 4 },
})
add("jovial", "thanks", "speech", {
    { "多谢！好运分你一半，不许嫌少。", "sombrelune", nil, nil, w = 4 },
})
add("jovial", ALL, "manners", {
    { "抛着个小彩球笑嘻嘻地，", "sombrelune", nil, "main deuil solo", w = 4 },
})

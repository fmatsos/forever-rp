local _, FRP = ...

-- Simplified Chinese (zhCN): pieces that suit the moment (weather, gear worn, a fight just over, back from the dead).
-- Written in the language, same layout as frFR/PiecesSituation.lua. Noble says 您, the other tones 你.
-- uses, beside those of Pieces.lua: meteo, arme, combat, retour keep an act and a manner from saying the same thing twice.

local P = FRP.PIECES.zh
local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- 粗犷
add("rustre", MEET, "acts", {
    { "像落水狗似的在{cible}跟前甩了甩水", "pluie", "monte", "corps meteo solo", weak = true, w = 3 },
    { "顶着大雨冲{cible}扬了扬手", "pluie", nil, "main meteo", w = 3 },
    { "拍掉肩上的雪冲{cible}招呼了一下", "neige", nil, "main meteo solo", w = 3 },
    { "在雪地里跺着脚瞅着{cible}", "neige", "monte moimort moitauren", "corps yeux meteo solo", weak = true, w = 3 },
    { "啐掉嘴里的沙子冲{cible}一点头", "sable", nil, "voix tete meteo solo", w = 3 },
    { "眯缝着眼顶着风沙朝{cible}挥手", "sable", nil, "yeux main meteo solo", w = 3 },
    { "把剑在裤腿上蹭干净转向{cible}", "epee aprescombat", "monte", "main corps arme combat solo", weak = true, w = 2 },
    { "把锤子往地上一杵招呼{cible}", "masse", "monte", "main arme solo" },
    { "把斧子往肩上一扛瞅着{cible}", "hache", nil, "main yeux arme solo", weak = true },
    { "拄着法杖打量{cible}", "baton", "monte", "main yeux arme solo", weak = true },
    { "看见{cible}就咣咣敲了两下盾牌", "bouclier", nil, "main arme solo" },
    { "敲了敲自己的头盔算是招呼{cible}", "casque", nil, "main solo" },
})
add("rustre", LEAVE, "acts", {
    { "当着{cible}的面拧了一把胡子上的水", "pluie barbe", nil, "main meteo solo", weak = true, w = 3 },
    { "长出一口气扭头看向{cible}", "aprescombat", "moimort monte", "corps voix combat solo", weak = true, w = 2 },
})
add("rustre", "battle", "acts", {
    { "掂了掂手里的锤子冲{cible}一点头", "masse", nil, "main tete arme solo", weak = true },
    { "往斧刃上啐一口再朝{cible}招手", "hache", nil, "main voix arme solo" },
    { "拔出剑往{cible}身前一站", "epee", "monte", "main corps arme solo" },
    { "把盾牌横在胸前朝{cible}点头", "bouclier", nil, "main tete arme solo" },
})
add("rustre", ALL, "manners", {
    { "浑身滴着水，", "pluie", nil, "corps meteo solo", w = 3 },
    { "压根不把这雨当回事，", "pluie", nil, "mine meteo solo", w = 3 },
    { "往手心里哈着热气，", "neige", "moimort", "main voix meteo froid solo", w = 3 },
    { "扒拉掉胡子上的雪，", "neige barbe", nil, "main meteo solo", w = 3 },
    { "使劲揉着进了沙的眼睛，", "sable", nil, "main yeux meteo solo", w = 3 },
    { "呸呸地吐着沙子，", "sable", nil, "voix meteo solo", w = 3 },
    { "抹了把打架打出来的汗，", "aprescombat", "moimort pluie casque", "main combat solo", w = 2 },
    { "揉着还发僵的肋巴骨，", "revenant", nil, "main retour solo", w = 2 },
})
add("rustre", MEET, "speech", {
    { "这鬼天气，是吧？", "pluie", nil, nil, w = 3 }, { "浇了个透心凉。", "pluie", "moimort", nil, w = 3 }, { "也就鸭子乐意赶上这天。", "pluie", nil, nil, w = 3 },
    { "胡子吸饱了水，沉了一倍。", "pluie barbe", nil, nil, w = 3 }, { "再这么淋下去，铁家伙全得生锈。", "pluie metal", nil, nil, w = 3 },
    { "脚指头都冻木了。", "neige", "moimort moitauren", nil, w = 3 }, { "这天就该窝着烤火喝酒。", "neige", nil, nil, w = 3 }, { "这雪一下，倒像回了老家。", "neige moinain", nil, nil, w = 3 },
    { "牙缝里全是沙子。", "sable", nil, nil, w = 3 }, { "这破沙子，哪儿都钻。", "sable", nil, nil, w = 3 },
    { "身上味儿冲，刚打完一架，别介意。", "aprescombat", nil, nil, w = 2 }, { "刚才这儿打得可热闹了。", "aprescombat", nil, nil, w = 2 },
    { "死神不收我。", "revenant", "moimort", nil, w = 2 }, { "刚从鬼门关爬回来。", "revenant", "moimort", nil, w = 2 },
    { "那边我瞧过了，黑咕隆咚的。", "revenant", "moimort", nil, w = 2 }, { "又死了一回，熟门熟路了。", "revenant moimort", nil, nil, w = 3 },
})
add("rustre", "toast", "speech", {
    { "起码这天上掉的水不用掏钱。", "pluie", nil, nil, w = 3 }, { "来，暖暖嗓子，化化冻。", "neige", "moimort", "water", w = 3 }, { "冲冲嗓子眼里的沙子。", "sable", nil, nil, w = 3 },
    { "打完架这一口，最顺溜。", "aprescombat", nil, nil, w = 2 }, { "敬我自己，刚捡回一条命。", "revenant", "moimort", nil, w = 2 },
})
add("rustre", "battle", "speech", {
    { "脚下滑，留点神。", "pluie", nil, nil, w = 3 }, { "正好，动动手暖和暖和。", "neige", "moimort", nil, w = 3 }, { "啥也看不清，听着声儿揍。", "sable", nil, nil, w = 3 },
    { "我这锤子早闲得慌了。", "masse" }, { "我这斧子渴了。", "hache" }, { "剑磨好了，我也好了。", "epee" }, { "躲我盾牌后头。", "bouclier", "aguerri" },
    { "这回说啥也不能再死了。", "revenant", nil, nil, w = 2 },
})
add("rustre", "victory", "speech", {
    { "剩下的让雨冲去。", "pluie", nil, nil, w = 3 }, { "行，总算打热乎了。", "neige", "moimort", nil, w = 3 }, { "拳头没挨几下，沙子倒吃了一嘴。", "sable", nil, nil, w = 3 },
    { "这锤子没白带。", "masse" }, { "这斧子今天开荤了。", "hache" }, { "这面盾啥阵仗没见过。", "bouclier" },
})
add("rustre", "thanks", "speech", {
    { "这种天还肯帮忙，谢了。", "pluie", nil, nil, w = 3 }, { "谢了，我一只脚都进棺材了。", "revenant", "moimort pnj", nil, w = 2 },
})
add("rustre", "farewell", "speech", {
    { "找地方躲躲吧，下大了。", "pluie", "pnj", nil, w = 3 }, { "快回屋，别在这儿锈住了。", "pluie maille", "pnj", nil, w = 3 }, { "雪大，裹严实点。", "neige", nil, nil, w = 3 },
    { "风沙大，眼睛眯着点。", "sable", nil, nil, w = 3 }, { "今天架打够了，撤。", "aprescombat", nil, nil, w = 2 },
    { "别死啊，回来的路长着呢。", "revenant", "pnj mort", nil, w = 2 },
})

---------------------------------------------------------------- 高雅
add("noble", MEET, "acts", {
    { "抖落斗篷上的雨水向{cible}致意", "pluie cape", nil, "main meteo solo", w = 3 },
    { "冒着雨向{cible}拱手", "pluie", nil, "main meteo", w = 3 },
    { "拂去斗篷上的积雪向{cible}行礼", "neige cape", nil, "main meteo solo", w = 3 },
    { "立在雪中向{cible}躬身", "neige", "monte", "corps meteo", w = 3 },
    { "放下遮挡风沙的手向{cible}致意", "sable", nil, "main meteo solo", w = 3 },
    { "还剑入鞘向{cible}行礼", "epee aprescombat", nil, "main arme combat solo", w = 3 },
    { "垂下战锤向{cible}致意", "masse aprescombat", nil, "main arme combat solo", w = 3 },
    { "摘下头盔向{cible}致意", "casque", nil, "main solo", w = 2 },
    { "将盾牌贴在胸前向{cible}行礼", "bouclier", nil, "main arme solo" },
})
add("noble", MEET, "acts", {
    { "撑开斗篷替{cible}挡雨", "pluie cape", "monte pnj moipetit present", "main contact meteo", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "举盾护住{cible}", "bouclier", "monte trophaut", "main corps arme", w = 2 },
    { "拔剑向{cible}行礼", "epee", nil, "main arme" },
    { "高举战锤向{cible}示意", "masse", nil, "main arme" },
})
add("noble", ALL, "manners", {
    { "裹紧斗篷挡着雨，", "pluie cape", nil, "main meteo solo", w = 3 },
    { "任凭雨水打湿衣襟，", "pluie", nil, "mine meteo solo", w = 3 },
    { "拢了拢落满雪的斗篷，", "neige cape", nil, "main meteo solo", w = 3 },
    { "抬袖挡着扑面的风沙，", "sable", nil, "main yeux meteo solo", w = 3 },
    { "扶正头盔，", "casque", nil, "main solo" },
    { "带着历经生死的沉静，", "revenant", nil, "mine retour solo", w = 2 },
})
add("noble", LEAVE, "manners", {
    { "平复下方才交战的心绪，", "aprescombat", nil, "mine combat solo", w = 2 },
    { "将盾牌放低，", "bouclier aprescombat", "monte", "main arme combat solo", w = 2 },
})
add("noble", MEET, "speech", {
    { "偏在这样的天气与您相遇。", "pluie", nil, nil, w = 3 }, { "雨势不小，您该避一避才是。", "pluie", "pnj", nil, w = 3 }, { "纵有风雨，见到您仍是乐事。", "pluie", nil, nil, w = 3 },
    { "瑞雪之下，万物都安静了。", "neige", nil, nil, w = 3 }, { "这般寒天，正宜围炉叙话。", "neige", nil, nil, w = 3 }, { "这风沙对谁都不讲情面。", "sable", nil, nil, w = 3 },
    { "方才经过一场恶战，仪容不整，还请见谅。", "aprescombat", nil, nil, w = 2 }, { "死而复生，方知性命可贵。", "revenant", "moimort", nil, w = 2 },
    { "从生死关头归来，能见到您真好。", "revenant", nil, nil, w = 2 }, { "圣光尚不许我长眠。", "revenant moipaladin", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "愿这一杯，让人忘却凄风苦雨。", "pluie", nil, "water flask", w = 3 }, { "天寒雪重，权以此杯代炉火。", "neige", nil, "water flask", w = 3 },
    { "敬今日并肩奋战之人。", "aprescombat", nil, nil, w = 2 }, { "敬这失而复得的性命。", "revenant", "moimort", nil, w = 2 },
})
add("noble", "battle", "speech", {
    { "风雨阻不住我等。", "pluie", nil, nil, w = 3 }, { "愿这寒气令我等心神清明。", "neige", nil, nil, w = 3 }, { "风沙迷眼，请勿走散。", "sable", nil, nil, w = 3 },
    { "我的盾牌会为您遮挡。", "bouclier", nil, nil, w = 2 }, { "我这柄剑，愿听您调遣。", "epee" }, { "愿我这战锤不落空。", "masse" }, { "我已见过死亡，不再惧它。", "revenant", "moimort", nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "且让雨水洗净这片土地。", "pluie", nil, nil, w = 3 }, { "大雪很快便会掩去这一切。", "neige", nil, nil, w = 3 }, { "风沙转眼就会抹平我们的足迹。", "sable", nil, nil, w = 3 },
    { "盾牌无恙，我等亦无恙。", "bouclier" },
})
add("noble", "thanks", "speech", {
    { "冒雨相助，感激不尽。", "pluie", nil, nil, w = 3 }, { "从鬼门关走过一遭，才知这份情义之重。", "revenant", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "愿这场雨早些停歇。", "pluie", nil, nil, w = 3 }, { "愿风雪不侵您身。", "neige", nil, nil, w = 3 }, { "风沙无情，请掩好口鼻。", "sable", nil, nil, w = 3 },
    { "请珍惜每一日，我深知它的分量。", "revenant", "mort", nil, w = 2 },
})

---------------------------------------------------------------- 神秘
add("mysterious", MEET, "acts", {
    { "从雨幕里走到{cible}面前", "pluie", "monte", "corps meteo solo", weak = true, w = 3 },
    { "任雨水顺着脸颊流下静静看着{cible}", "pluie", "coiffe", "mine yeux meteo solo hush", weak = true, w = 3 },
    { "在风雪中离{cible}几步处站住", "neige", "monte", "corps meteo", weak = true, w = 3 },
    { "让一片雪花化在掌心里抬眼看{cible}", "neige", "moimort gants", "main yeux meteo solo", weak = true, w = 3 },
    { "从漫天黄沙中现身于{cible}面前", "sable", "monte pnj", "corps meteo solo", weak = true, w = 3 },
    { "当着{cible}的面慢慢拭净剑锋", "epee aprescombat", nil, "main arme combat solo hush", weak = true, w = 3 },
    { "指间转着匕首打量{cible}", "dague", nil, "main yeux arme solo hush", weak = true, w = 2 },
    { "将法杖朝{cible}微微一倾", "baton", nil, "main arme", w = 2 },
    { "连兜帽也不摘便朝{cible}点头", "capuche", nil, "tete solo" },
})
add("mysterious", "battle", "acts", {
    { "无声地抽出剑看了{cible}一眼", "epee", nil, "main yeux arme solo", weak = true },
    { "拍了拍腰间的匕首朝{cible}一笑", "dague", nil, "main mine arme solo", w = 2 },
    { "用杖尖在{cible}脚前划了个圈", "baton", "monte", "main arme", weak = true, w = 2 },
})
add("mysterious", ALL, "manners", {
    { "仿佛这雨淋不到自己似的，", "pluie", nil, "mine meteo solo", w = 3 },
    { "在风雪里面不改色，", "neige", nil, "mine meteo solo", w = 3 },
    { "任由肩头积雪渐白，", "neige", nil, "corps meteo solo", w = 3 },
    { "在风沙里连眼也不眨，", "sable", nil, "yeux meteo solo", w = 3 },
    { "把玩着匕首，", "dague", nil, "main arme solo" },
    { "指尖抚过剑刃，", "epee", nil, "main arme solo" },
    { "眼神仿佛还停在另一边，", "revenant", nil, "yeux retour solo", w = 2 },
})
add("mysterious", "farewell", "manners", { { "绝口不提方才的厮杀，", "aprescombat", nil, "combat solo", w = 2 } })
add("mysterious", MEET, "speech", {
    { "雨把足迹都抹掉了。正好。", "pluie", nil, nil, w = 3 }, { "听这雨声，它知道不少事。", "pluie", nil, nil, w = 3 },
    { "雪地会记下脚印。当心。", "neige", nil, nil, w = 3 }, { "雪一落，什么声音都藏起来了。", "neige", nil, nil, w = 3 }, { "这阵风沙像是在找什么人。", "sable", nil, nil, w = 3 },
    { "这里什么也没发生过。记住了。", "aprescombat", nil, nil, w = 2 }, { "在那一边，有人提起过你。", "revenant", nil, nil, w = 2 },
    { "我刚从一个没人开口的地方回来。", "revenant", nil, nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "敬这场雨，它让追踪的人迷了路。", "pluie", nil, nil, w = 3 }, { "敬雪底下埋着的东西。", "neige", nil, nil, w = 3 }, { "敬亡者。他们托我问好。", "revenant", nil, nil, w = 2 },
})
add("mysterious", "battle", "speech", {
    { "雨声这么大，他们听不见我们。", "pluie", nil, nil, w = 3 }, { "雪地上，红色格外显眼。", "neige", nil, nil, w = 3 }, { "风沙迷得住他们，迷不住我们。", "sable", nil, nil, w = 3 },
    { "匕首认得路。", "dague", nil, nil, w = 2 }, { "我的剑最讨厌等。", "epee" }, { "那条死路我熟，可以给他们指一指。", "revenant", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "雨水会把他们的名字冲走。", "pluie", nil, nil, w = 3 }, { "大雪会替他们保守秘密。", "neige", nil, nil, w = 3 }, { "黄沙什么都不会说。", "sable", nil, nil, w = 3 },
    { "这回留在那边的，是他们。", "revenant", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", { { "谢了。死人可没这么周到。", "revenant", "moimort", nil, w = 2 } })
add("mysterious", "farewell", "speech", {
    { "这场雨会掩护我离开。", "pluie", nil, nil, w = 3 }, { "别跟着我的脚印走。", "neige", nil, nil, w = 3 }, { "到了明天，风沙会忘掉一切。", "sable", nil, nil, w = 3 },
    { "若我再次消失，不必哀悼。", "revenant", "pnj", nil, w = 2 },
})

---------------------------------------------------------------- 开朗
add("jovial", MEET, "acts", {
    { "伸舌头尝了尝雨水又冲{cible}招手", "pluie", nil, "main voix meteo solo", w = 2 },
    { "在{cible}跟前啪叽一脚踩进水洼", "pluie", "monte", "corps meteo solo", weak = true, w = 2 },
    { "朝{cible}脚边丢了个雪球", "neige", "monte pnj", "main meteo", weak = true, w = 3 },
    { "在雪地上给{cible}画了张笑脸", "neige", "monte", "main meteo", weak = true, w = 3 },
    { "当着{cible}的面从靴子里倒出一堆沙", "sable bottes", "monte moitauren", "main meteo solo", weak = true, w = 3 },
    { "像刚看完大戏似的冲{cible}直拍巴掌", "aprescombat", nil, "main combat solo", weak = true },
    { "掀了掀头盔向{cible}问好", "casque", nil, "main solo", w = 2 },
    { "看见{cible}就把盾牌敲得当当响", "bouclier", nil, "main yeux arme" },
    { "在{cible}面前抛着匕首玩", "dague", "monte", "main arme", weak = true },
    { "一甩斗篷冲{cible}行了个礼", "cape", nil, "main corps solo" },
    { "在{cible}跟前把法杖舞得呼呼转", "baton", "monte", "main arme", weak = true },
})
add("jovial", "battle", "acts", {
    { "把盾牌敲得震天响招呼{cible}", "bouclier", nil, "main arme" },
    { "在{cible}面前挽了个剑花", "epee", nil, "main arme solo", weak = true },
    { "像引见老朋友似的向{cible}亮出战锤", "masse", nil, "main arme solo", weak = true },
    { "亲了一口斧柄冲{cible}咧嘴笑", "hache", nil, "main mine arme solo" },
})
add("jovial", ALL, "manners", {
    { "在雨里哈哈笑着，", "pluie", nil, "voix mine meteo solo deuil", w = 3 },
    { "伸手接住一片雪花，", "neige", nil, "main meteo solo", w = 3 },
    { "打着喷嚏喷出一股沙子，", "sable", "moimort", "voix meteo solo deuil", w = 3 },
    { "把斗篷甩得啪啪响，", "cape", nil, "main solo" },
    { "把头盔扶正，", "casque", nil, "main solo" },
    { "带着几分死里逃生的得意劲儿，", "revenant", nil, "mine retour solo deuil", w = 2 },
})
add("jovial", MEET, "speech", {
    { "好天气呀，青蛙肯定这么想！", "pluie", nil, "hush", w = 3 }, { "淋成这样，心情照样好！", "pluie", nil, "hush", w = 3 }, { "老天爷请咱们洗澡呢！", "pluie", nil, "hush", w = 3 },
    { "谁在天上抖棉被呢？", "neige", nil, nil, w = 3 }, { "来堆个雪人不？", "neige", "pnj", nil, w = 3 }, { "我兜里的沙子够盖座城堡了！", "sable", nil, "hush", w = 3 },
    { "刚才那场面，可太精彩了！", "aprescombat", nil, "hush", w = 2 }, { "猜猜谁从死神那儿回来啦？", "revenant", "moimort", nil, w = 2 },
    { "死神嫌我话多，把我退回来了！", "revenant", nil, "hush", w = 2 },
})
add("jovial", "toast", "speech", {
    { "外头下雨，肚里也得下点！", "pluie", nil, "hush", w = 3 }, { "来一口，把冻住的脑子化开！", "neige", "moimort", "hush water", w = 3 }, { "敬我从阴间凯旋归来！", "revenant", nil, "hush", w = 2 },
})
add("jovial", "battle", "speech", {
    { "谁先滑倒谁请客！", "pluie", nil, "hush", w = 3 }, { "我本来只想打雪仗的！", "neige", nil, "hush", w = 3 }, { "闭上嘴，睁大眼！", "sable", nil, "hush", w = 3 },
    { "我的盾多了个坑，它还想再来一个！", "bouclier", nil, "hush" }, { "我的锤子最爱交新朋友！", "masse", nil, "hush" }, { "这回我争取不死！", "revenant", nil, "hush", w = 2 },
})
add("jovial", "victory", "speech", {
    { "打扫的活儿就交给雨啦！", "pluie", nil, "hush", w = 3 }, { "现在谁陪我堆雪人？", "neige", nil, nil, w = 3 }, { "快看，这回我还站着呢！", "revenant", "monte", "hush corps", w = 2 },
})
add("jovial", "thanks", "speech", {
    { "谢啦！冒雨帮忙，情分翻倍！", "pluie", nil, "hush", w = 3 }, { "谢啦！我可没白活这一回！", "revenant", nil, "hush", w = 2 },
})
add("jovial", "farewell", "speech", {
    { "别淋湿了！办不到就当我没说！", "pluie", nil, "hush", w = 3 }, { "护好鼻子，别冻掉了！", "neige", "mort", "hush", w = 3 }, { "回去记得把靴子倒一倒！", "sable", "tauren", "hush", w = 3 },
    { "这回我一定看着脚下走！", "revenant", nil, "hush", w = 2 },
})

---------------------------------------------------------------- 粗犷（续）
add("rustre", MEET, "acts", {
    { "抹掉一脸雨水冲{cible}咧了咧嘴", "pluie", nil, "main mine meteo solo", w = 3 },
    { "从雪堆里拔出脚来招呼{cible}", "neige", "monte moitauren", "corps meteo solo", weak = true, w = 3 },
    { "抖了抖衣领里的沙子瞅着{cible}", "sable", nil, "main yeux meteo solo", weak = true, w = 3 },
    { "甩着震麻的手冲{cible}扬了扬下巴", "aprescombat", nil, "main tete combat solo", w = 2 },
    { "扯下手套向{cible}伸出手", "gants", "monte pnj", "main contact solo" },
    { "扯了扯腰带上下打量{cible}", "ceinture", "pnj", "main yeux solo", weak = true },
})
add("rustre", "battle", "acts", {
    { "活动着脖子朝{cible}咧嘴", "aprescombat", nil, "tete mine combat solo", weak = true, w = 2 },
    { "把靴子往泥水里一踩冲{cible}点头", "pluie bottes", "monte moitauren", "corps tete meteo solo", w = 3 },
})
add("rustre", ALL, "manners", {
    { "抹着顺脸淌的雨水，", "pluie", nil, "main meteo solo", w = 3 },
    { "冻得直吸溜鼻子，", "neige", "moimort", "voix meteo froid solo", w = 3 },
    { "眯着被风沙打疼的眼，", "sable", nil, "yeux meteo solo", w = 3 },
    { "气还没喘匀，", "aprescombat", "moimort", "voix combat solo", w = 2 },
})
add("rustre", MEET, "speech", {
    { "淋得跟落汤鸡似的。", "pluie", nil, nil, w = 3 }, { "这雨还有完没完了？", "pluie", nil, nil, w = 3 }, { "好大的雪，眉毛都白了。", "neige", nil, nil, w = 3 },
    { "张嘴就吃一口沙，长话短说。", "sable", nil, nil, w = 3 }, { "刚活动完筋骨，气还没喘匀呢。", "aprescombat", "moimort", nil, w = 2 },
    { "躺了一回，又爬起来了。", "revenant", nil, nil, w = 2 }, { "别用那眼神看我，还没散架呢。", "revenant", "pnj", nil, w = 2 },
    { "这脑袋上的铁桶总算没白戴。", "casque aprescombat", nil, nil, w = 2 }, { "靴子里能养鱼了。", "pluie bottes", "moitauren", nil, w = 3 },
})
add("rustre", "toast", "speech", {
    { "外头泼水，里头灌酒，扯平。", "pluie", nil, "water", w = 3 }, { "下雪天喝酒，天经地义。", "neige", nil, "water", w = 3 }, { "打赢打输不说，先润润嗓子。", "aprescombat", nil, nil, w = 2 },
})
add("rustre", "battle", "speech", {
    { "淋着雨打，打完正好不用洗。", "pluie", nil, nil, w = 3 }, { "别冻僵了，手脚利索点。", "neige", nil, nil, w = 3 }, { "闭紧嘴，别吃一肚子沙。", "sable", nil, nil, w = 3 },
    { "刚热完身，接着来。", "aprescombat", nil, nil, w = 2 }, { "法杖可不光能放烟花。", "baton" }, { "匕首藏好了，等他们凑近。", "dague" },
})
add("rustre", "victory", "speech", {
    { "淋着雨也照样收拾他们。", "pluie", nil, "hush", w = 3 }, { "打完就冻上了，快走。", "neige", "moimort", nil, w = 3 }, { "下回挑个没沙子的地儿打。", "sable", nil, nil, w = 3 },
    { "死过一回的人，打架就是硬气。", "revenant", nil, nil, w = 2 }, { "头盔瘪了一块，脑袋没事。", "casque" },
})
add("rustre", "thanks", "speech", {
    { "淋成这样还搭把手，够意思。", "pluie", "pnj", nil, w = 3 }, { "刚爬回来就碰上好人，谢了。", "revenant", "moimort", nil, w = 2 },
})
add("rustre", "farewell", "speech", {
    { "走了，再淋下去要长蘑菇了。", "pluie", nil, nil, w = 3 }, { "别在雪里杵着，小心冻成冰坨子。", "neige", "pnj", nil, w = 3 }, { "走了，回去好好抖抖沙子。", "sable", nil, nil, w = 3 },
    { "刚捡回来的命，我可得省着用。", "revenant", nil, nil, w = 2 },
})

---------------------------------------------------------------- 高雅（续）
add("noble", MEET, "acts", {
    { "拭去面上的雨水向{cible}欠身", "pluie", nil, "main corps meteo solo", w = 3 },
    { "踏着积雪缓步迎向{cible}", "neige", "monte moitauren", "corps meteo solo", weak = true, w = 3 },
    { "背过风沙向{cible}颔首", "sable", nil, "tete meteo", w = 3 },
    { "理好战后凌乱的衣衫向{cible}致意", "aprescombat", nil, "main combat solo", w = 2 },
})
add("noble", "battle", "acts", {
    { "紧了紧手套向{cible}颔首", "gants", nil, "main tete", w = 2 },
})
add("noble", ALL, "manners", {
    { "抖了抖靴上的积雪，", "neige bottes", "monte moitauren", "corps meteo solo", w = 3 },
    { "不顾发梢滴落的雨水，", "pluie", "coiffe", "tete meteo solo", w = 3 },
    { "眯起双眼避着风沙，", "sable", nil, "yeux meteo solo", w = 3 },
    { "强压下尚未平复的气息，", "aprescombat", "moimort", "voix combat solo", w = 2 },
})
add("noble", MEET, "speech", {
    { "雨中相逢，别有一番缘分。", "pluie", nil, nil, w = 3 }, { "雪天路滑，还请当心脚下。", "neige", "pnj", nil, w = 3 }, { "风沙甚大，容我长话短说。", "sable", nil, nil, w = 3 },
    { "刀兵方歇，能与您说上话，实在难得。", "aprescombat", nil, nil, w = 2 }, { "我曾一度离世，如今又站在您面前。", "revenant", "moimort pnj", nil, w = 2 },
    { "这场雨倒让大地得了滋润。", "pluie", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "敬这润泽大地的甘霖。", "pluie", nil, nil, w = 3 }, { "敬瑞雪，愿来年丰足。", "neige", nil, nil, w = 3 }, { "敬能在风沙中同行之人。", "sable", nil, nil, w = 3 },
})
add("noble", "battle", "speech", {
    { "雨中地滑，请稳住脚步。", "pluie", nil, nil, w = 3 }, { "风雪虽急，我自岿然。", "neige", nil, nil, w = 3 }, { "纵然黄沙蔽日，我也不会离您左右。", "sable", "nuit", nil, w = 3 },
    { "一战方歇，且再振精神。", "aprescombat", nil, nil, w = 2 }, { "此身已死过一回，愿为您当先。", "revenant", "moimort", nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "雨中得胜，亦是一段佳话。", "pluie", nil, nil, w = 3 }, { "愿白雪还此地一片清净。", "neige", nil, "deuil", w = 3 }, { "风沙之中，幸而彼此未曾失散。", "sable", nil, nil, w = 3 },
    { "能活着见证这一胜，我别无他求。", "revenant", "moimort", nil, w = 2 }, { "我这柄剑，今日未负所托。", "epee" },
})
add("noble", "thanks", "speech", {
    { "风雪之中得您相助，铭感五内。", "neige", nil, nil, w = 3 }, { "重返人世便蒙您关照，感激不尽。", "revenant", "moimort", nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "雨天路滑，请慢行。", "pluie", "pnj", nil, w = 3 }, { "天降大雪，请早些寻个暖处。", "neige", "pnj", nil, w = 3 }, { "愿风沙早日平息。", "sable", nil, nil, w = 3 },
    { "死里逃生之身，更盼与您再会。", "revenant", "moimort", nil, w = 2 },
})

---------------------------------------------------------------- 神秘（续）
add("mysterious", MEET, "acts", {
    { "抹去睫上的雨珠望向{cible}", "pluie", nil, "main yeux meteo solo", weak = true, w = 3 },
    { "踏着雪无声走近{cible}", "neige", "monte", "corps meteo hush solo", weak = true, w = 3 },
    { "以袖掩住口鼻朝{cible}点头", "sable", nil, "main tete meteo", w = 3 },
    { "不紧不慢地收起架势转向{cible}", "aprescombat", nil, "corps combat solo", weak = true, w = 2 },
    { "将兜帽压低一分朝{cible}致意", "capuche", nil, "main tete solo" },
    { "慢慢褪下一只手套朝{cible}抬手", "gants", nil, "main solo" },
})
add("mysterious", "battle", "acts", {
    { "将兜帽拉得更低朝{cible}点头", "capuche", nil, "main tete solo", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "借着雨声的掩护，", "pluie", nil, "meteo solo", w = 3 },
    { "呵着白气，", "neige", "moimort", "voix meteo froid solo", w = 3 },
    { "半眯着眼透过风沙，", "sable", nil, "yeux meteo solo", w = 3 },
    { "拢了拢斗篷的下摆，", "cape", nil, "main solo" },
    { "带着一丝说不清的寒意，", "revenant", nil, "mine retour solo", w = 2 },
})
add("mysterious", "farewell", "manners", { { "留下一地尚未冷却的寂静，", "aprescombat", nil, "combat hush solo", w = 2 } })
add("mysterious", MEET, "speech", {
    { "雨天适合说些见不得光的话。", "pluie", nil, nil, w = 3 }, { "雪能盖住很多东西，但不是全部。", "neige", nil, nil, w = 3 }, { "沙子底下，埋着比你想的更多的事。", "sable", nil, nil, w = 3 },
    { "刀兵刚歇，长话短说。", "aprescombat", nil, nil, w = 2 }, { "死过一回，有些事反倒看清了。", "revenant", nil, nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "敬风沙，它不问来人的名字。", "sable", nil, nil, w = 3 }, { "敬刚刚沉寂下来的兵刃。", "aprescombat", nil, nil, w = 2 }, { "敬那扇没能关住我的门。", "revenant", nil, nil, w = 2 },
})
add("mysterious", "battle", "speech", {
    { "雨会洗掉气味，正合我意。", "pluie", nil, nil, w = 3 }, { "踩轻些，雪会出声。", "neige", nil, nil, w = 3 }, { "顺着风走，让沙子替我们开路。", "sable", nil, nil, w = 3 },
    { "这把剑只说一次话。", "epee" }, { "死神刚放过我，轮到他们了。", "revenant", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "雨停之前，痕迹就没了。", "pluie", nil, nil, w = 3 }, { "雪会把这里盖得像什么都没发生。", "neige", nil, nil, w = 3 }, { "让风沙来收尾吧。", "sable", nil, nil, w = 3 },
    { "死亡认得我，这次装作没看见。", "revenant", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。雨里伸出的手，我记得住。", "pluie", nil, nil, w = 3 }, { "谢了。回来之后，头一回觉得暖。", "revenant", "moimort", nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "趁着雨声，我该走了。", "pluie", nil, nil, w = 3 }, { "雪停之前，我就不在了。", "neige", nil, nil, w = 3 }, { "沙起时走，最省麻烦。", "sable", nil, nil, w = 3 },
    { "那边的门还开着，我尽量不回去。", "revenant", nil, nil, w = 2 },
})

---------------------------------------------------------------- 开朗（续）
add("jovial", MEET, "acts", {
    { "拿手遮着脑袋小碎步跑向{cible}", "pluie", "monte moitauren", "main corps meteo solo", weak = true, w = 2 },
    { "顶着满头的雪冲{cible}直乐", "neige", nil, "tete mine meteo solo voix", weak = true, w = 3 },
    { "一边呸沙子一边冲{cible}招手", "sable", nil, "main voix meteo solo", w = 3 },
    { "比划着刚才那几下子迎向{cible}", "aprescombat", "monte", "main corps combat solo", weak = true },
    { "拿戴着手套的手冲{cible}啪啪鼓掌", "gants", nil, "main", weak = true },
    { "拍拍腰带扣冲{cible}问好", "ceinture", nil, "main solo" },
    { "咔哒咔哒地踩着靴子朝{cible}行礼", "bottes", "monte moitauren", "corps solo" },
})
add("jovial", "battle", "acts", {
    { "把兜帽往后一掀冲{cible}眨眼", "capuche", nil, "main yeux tete solo" },
})
add("jovial", ALL, "manners", {
    { "像只落水鸡似的扑棱着胳膊，", "pluie", "monte", "main corps meteo solo deuil", w = 3 },
    { "冻得直蹦跶，", "neige", "monte moimort moitauren moiorc", "corps meteo froid solo deuil", w = 3 },
    { "眨巴着进了沙的眼睛，", "sable", nil, "yeux meteo solo", w = 3 },
    { "比划着刚才的招式，", "aprescombat", nil, "main combat solo deuil", w = 2 },
})
add("jovial", MEET, "speech", {
    { "这雨下的，鱼都要上街了！", "pluie", nil, "hush", w = 3 }, { "下雪啦！谁先来挨我一个雪球？", "neige", "pnj", "hush", w = 3 }, { "风沙大，我就当免费搓澡了！", "sable", nil, "hush", w = 3 },
    { "打完啦！现在是聊天时间。", "aprescombat", nil, nil, w = 2 }, { "别慌，我不是鬼，你摸摸看。", "revenant", "moimort pnj", "contact", w = 2 },
    { "我这身行头现在能拧出一缸水！", "pluie", nil, "hush", w = 3 },
})
add("jovial", "toast", "speech", {
    { "敬下雨天，淋着喝才痛快！", "pluie", nil, "hush", w = 3 }, { "敬这场雨，替我把杯子添满了！", "pluie", nil, "hush water flask", w = 3 }, { "打完就喝，这才叫正经事！", "aprescombat", nil, "hush", w = 2 },
    { "敬雪人，它喝不着，我替它喝！", "neige", nil, "hush water flask", w = 3 },
})
add("jovial", "battle", "speech", {
    { "淋着雨打架，就当洗战袍了！", "pluie", nil, "hush", w = 3 }, { "动起来动起来，不然冻住了！", "neige", "moimort", "hush", w = 3 }, { "谁扬的沙子？不许赖皮！", "sable", nil, "hush", w = 3 },
    { "热身完毕，下一场！", "aprescombat", nil, "hush", w = 2 }, { "我这法杖今天手感特别好！", "baton", nil, "hush" },
})
add("jovial", "victory", "speech", {
    { "落汤鸡也能打胜仗！", "pluie", nil, "hush", w = 3 }, { "赢了！奖品是一嘴沙子。", "sable", nil, nil, w = 3 }, { "死过一次果然长本事！", "revenant", nil, "hush", w = 2 },
    { "我的盾说它也要记一功。", "bouclier" },
})
add("jovial", "thanks", "speech", {
    { "谢啦！雪这么大，你的心是热的！", "neige", nil, "hush", w = 3 }, { "谢啦！刚回阳间就有人疼我！", "revenant", "moimort", "hush", w = 2 },
})
add("jovial", "farewell", "speech", {
    { "我游回去啦，回头见！", "pluie", nil, "hush", w = 3 }, { "走啦，趁我还没变成雪人！", "neige", nil, "hush", w = 3 }, { "走啦，回去把自己倒一倒！", "sable", nil, "hush", w = 3 },
    { "我走啦，这次是走路，不是去世！", "revenant", "moimort monte", "hush", w = 2 },
})

---------------------------------------------------------------- 各调子的神态（续）
add("rustre", ALL, "manners", {
    { "身上那股打架的劲头还没过去，", "aprescombat", nil, "mine combat solo", w = 2 },
    { "拍打着身上打架蹭的土，", "aprescombat", nil, "main combat solo", w = 2 },
    { "晃了晃还发懵的脑袋，", "revenant", nil, "tete retour solo", w = 2 },
    { "使劲眨巴了两下眼，像刚睡醒似的，", "revenant", nil, "yeux retour solo", w = 2 },
    { "缩起脖子躲着雪，", "neige", "moimort", "corps tete meteo froid solo", w = 3 },
})
add("noble", ALL, "manners", {
    { "敛去方才的杀气，", "aprescombat", nil, "mine combat solo", w = 2 },
    { "稍整战后的仪容，", "aprescombat", nil, "main combat solo", w = 2 },
    { "目光中多了几分珍重，", "revenant", nil, "yeux retour solo", w = 2 },
    { "恍如隔世般怔了一瞬，", "revenant", nil, "corps retour solo", w = 2 },
    { "任由雪花落满双肩，", "neige", nil, "corps meteo solo", w = 3 },
})
add("mysterious", ALL, "manners", {
    { "像什么也没发生过似的，", "aprescombat", nil, "mine combat solo", w = 2 },
    { "余光扫过方才交手的地方，", "aprescombat", nil, "yeux combat solo", w = 2 },
    { "像在重新辨认这个世界似的，", "revenant", nil, "yeux retour solo", w = 2 },
    { "缓缓活动着失而复得的手指，", "revenant", nil, "main retour solo", w = 2 },
})
add("jovial", ALL, "manners", {
    { "喘着气还不忘咧嘴笑，", "aprescombat", "moimort", "voix mine combat solo deuil", w = 2 },
    { "拍打着一身的土，", "aprescombat", nil, "main combat solo", w = 2 },
    { "摸摸自己的脸确认还在，", "revenant", nil, "main retour solo", w = 2 },
    { "重新做人似的伸了个大懒腰，", "revenant", "monte", "corps retour solo deuil", w = 2 },
    { "顶着一脑袋雪，", "neige", nil, "tete meteo solo", w = 3 },
})

---------------------------------------------------------------- 战后与归来的神态（换换花样）
add("rustre", ALL, "manners", {
    { "甩了甩发酸的胳膊，", "aprescombat", nil, "main combat solo", w = 2 },
    { "拍了拍胸脯，", "aprescombat", nil, "main combat solo", w = 2 },
    { "一脸还没打过瘾的样子，", "aprescombat", nil, "mine combat solo", w = 2 },
    { "把脖子扭得嘎嘣一响，", "aprescombat", nil, "tete combat solo", w = 2 },
    { "抻抻胳膊腿看看零件齐不齐，", "revenant", "monte", "corps retour solo", w = 2 },
    { "一脸“老子又回来了”的神气，", "revenant", nil, "mine retour solo", w = 2 },
    { "掏掏还在嗡嗡响的耳朵，", "revenant", nil, "main retour solo", w = 2 },
    { "脚底下还有点打飘，", "revenant", "monte", "corps retour solo", w = 2 },
})
add("noble", ALL, "manners", {
    { "将心神从方才的厮杀中收回，", "aprescombat", nil, "mine combat solo", w = 2 },
    { "拂去衣袖上的尘土，", "aprescombat", nil, "main combat solo", w = 2 },
    { "重新端正了身姿，", "aprescombat", "monte", "corps combat solo", w = 2 },
    { "目光仍带着几分战时的锐利，", "aprescombat", nil, "yeux combat solo", w = 2 },
    { "怀着重见天日的感念，", "revenant", nil, "mine retour solo", w = 2 },
    { "定了定神，", "revenant", nil, "tete retour solo", w = 2 },
    { "一手轻按胸口，", "revenant", nil, "main retour solo", w = 2 },
    { "目光里带着劫后余生的郑重，", "revenant", nil, "yeux retour solo", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "让气息一点点沉下去，", "aprescombat", "moimort", "voix combat solo", w = 2 },
    { "掸去袖口的一点灰烬，", "aprescombat", nil, "main combat solo", w = 2 },
    { "神色平静得近乎反常，", "aprescombat", nil, "mine combat solo", w = 2 },
    { "侧耳确认四周再无动静，", "aprescombat", nil, "tete combat solo", w = 2 },
    { "仿佛仍听得见彼岸的低语，", "revenant", nil, "tete retour solo", w = 2 },
    { "许久才眨一下眼，", "revenant", nil, "yeux retour solo", w = 2 },
    { "脚步轻得不像活人，", "revenant", "monte moimort", "corps retour solo", w = 2 },
    { "神情里还留着一抹未褪的阴影，", "revenant", nil, "mine retour solo", w = 2 },
})
add("jovial", ALL, "manners", {
    { "意犹未尽地挥了两下拳头，", "aprescombat", nil, "main combat deuil solo", w = 2 },
    { "一脸“看见我刚才多威风没”的表情，", "aprescombat", nil, "mine combat deuil solo", w = 2 },
    { "哼着轻快的小调，", "aprescombat", nil, "voix combat deuil solo", w = 2 },
    { "脚下还踩着打架的步子，", "aprescombat", "monte moitauren", "corps combat solo", w = 2 },
    { "乐得像中了头彩似的，", "revenant", nil, "mine retour deuil solo", w = 2 },
    { "数完手指头发现一个没少，", "revenant", nil, "main retour solo", w = 2 },
    { "清清嗓子试了试还能不能出声，", "revenant", nil, "voix retour solo", w = 2 },
    { "眨巴着眼东瞧西看，", "revenant", nil, "yeux retour solo", w = 2 },
})

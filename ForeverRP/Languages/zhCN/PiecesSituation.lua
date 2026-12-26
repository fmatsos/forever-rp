local _, FRP = ...

-- Simplified Chinese (zhCN): pieces that suit the moment (weather, gear worn, a fight just over, back from the dead).
-- Written in the language, same layout as frFR/PiecesSituation.lua. Noble says 您, the other tones 你.
-- uses, beside those of Pieces.lua: weather, weapon, combat, return keep an act and a manner from saying the same thing twice.

local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local add = FRP.addPieces("zh")

---------------------------------------------------------------- Rough
add("rough", MEET, "acts", {
    { "像落水狗似的在{target}跟前甩了甩水", "rain", "mounted", "body weather alone", weak = true, w = 3 },
    { "顶着大雨冲{target}扬了扬手", "rain", nil, "hand weather", w = 3 },
    { "拍掉肩上的雪冲{target}招呼了一下", "snow", nil, "hand weather alone", w = 3 },
    { "在雪地里跺着脚瞅着{target}", "snow", "mounted selfundead selftauren", "body eyes weather alone", weak = true, w = 3 },
    { "啐掉嘴里的沙子冲{target}一点头", "sand", nil, "voice head weather alone", w = 3 },
    { "眯缝着眼顶着风沙朝{target}挥手", "sand", nil, "eyes hand weather alone", w = 3 },
    { "把剑在裤腿上蹭干净转向{target}", "sword afterfight", "mounted", "hand body weapon combat alone", weak = true, w = 2 },
    { "把锤子往地上一杵招呼{target}", "mace", "mounted", "hand weapon alone" },
    { "把斧子往肩上一扛瞅着{target}", "axe", nil, "hand eyes weapon alone", weak = true },
    { "拄着法杖打量{target}", "staff", "mounted", "hand eyes weapon alone", weak = true },
    { "看见{target}就咣咣敲了两下盾牌", "shield", nil, "hand weapon alone" },
    { "敲了敲自己的头盔算是招呼{target}", "helmet", nil, "hand alone" },
})
add("rough", LEAVE, "acts", {
    { "当着{target}的面拧了一把胡子上的水", "rain beard", nil, "hand weather alone", weak = true, w = 3 },
    { "长出一口气扭头看向{target}", "afterfight", "selfundead mounted", "body voice combat alone", weak = true, w = 2 },
})
add("rough", "battle", "acts", {
    { "掂了掂手里的锤子冲{target}一点头", "mace", nil, "hand head weapon alone", weak = true },
    { "往斧刃上啐一口再朝{target}招手", "axe", nil, "hand voice weapon alone" },
    { "拔出剑往{target}身前一站", "sword", "mounted", "hand body weapon alone" },
    { "把盾牌横在胸前朝{target}点头", "shield", nil, "hand head weapon alone" },
})
add("rough", ALL, "manners", {
    { "浑身滴着水，", "rain", nil, "body weather alone", w = 3 },
    { "压根不把这雨当回事，", "rain", nil, "face weather alone", w = 3 },
    { "往手心里哈着热气，", "snow", "selfundead", "hand voice weather cold alone", w = 3 },
    { "扒拉掉胡子上的雪，", "snow beard", nil, "hand weather alone", w = 3 },
    { "使劲揉着进了沙的眼睛，", "sand", nil, "hand eyes weather alone", w = 3 },
    { "呸呸地吐着沙子，", "sand", nil, "voice weather alone", w = 3 },
    { "抹了把打架打出来的汗，", "afterfight", "selfundead rain helmet", "hand combat alone", w = 2 },
    { "揉着还发僵的肋巴骨，", "returned", nil, "hand return alone", w = 2 },
})
add("rough", MEET, "speech", {
    { "这鬼天气，是吧？", "rain", nil, nil, w = 3 }, { "浇了个透心凉。", "rain", "selfundead", nil, w = 3 }, { "也就鸭子乐意赶上这天。", "rain", nil, nil, w = 3 },
    { "胡子吸饱了水，沉了一倍。", "rain beard", nil, nil, w = 3 }, { "再这么淋下去，铁家伙全得生锈。", "rain metal", nil, nil, w = 3 },
    { "脚指头都冻木了。", "snow", "selfundead selftauren", nil, w = 3 }, { "这天就该窝着烤火喝酒。", "snow", nil, nil, w = 3 }, { "这雪一下，倒像回了老家。", "snow selfdwarf", nil, nil, w = 3 },
    { "牙缝里全是沙子。", "sand", nil, nil, w = 3 }, { "这破沙子，哪儿都钻。", "sand", nil, nil, w = 3 },
    { "身上味儿冲，刚打完一架，别介意。", "afterfight", nil, nil, w = 2 }, { "刚才这儿打得可热闹了。", "afterfight", nil, nil, w = 2 },
    { "胳膊腿还听使唤，挺好。", "returned", "selfundead", nil, w = 2 }, { "刚从鬼门关爬回来。", "returned", "selfundead", nil, w = 2 },
    { "那边我瞧过了，黑咕隆咚的。", "returned", "selfundead", nil, w = 2 }, { "又死了一回，熟门熟路了。", "returned selfundead", nil, nil, w = 3 },
})
add("rough", "toast", "speech", {
    { "起码这天上掉的水不用掏钱。", "rain", nil, nil, w = 3 }, { "来，暖暖嗓子，化化冻。", "snow", "selfundead", "water", w = 3 }, { "冲冲嗓子眼里的沙子。", "sand", nil, nil, w = 3 },
    { "打完架这一口，最顺溜。", "afterfight", nil, nil, w = 2 }, { "敬我自己，刚捡回一条命。", "returned", "selfundead", nil, w = 2 },
})
add("rough", "battle", "speech", {
    { "脚下滑，留点神。", "rain", nil, nil, w = 3 }, { "正好，动动手暖和暖和。", "snow", "selfundead", nil, w = 3 }, { "啥也看不清，听着声儿揍。", "sand", nil, nil, w = 3 },
    { "我这锤子早闲得慌了。", "mace" }, { "我这斧子渴了。", "axe" }, { "剑磨好了，我也好了。", "sword" }, { "躲我盾牌后头。", "shield", "seasoned" },
    { "这回说啥也不能再死了。", "returned", nil, nil, w = 2 },
})
add("rough", "victory", "speech", {
    { "剩下的让雨冲去。", "rain", nil, nil, w = 3 }, { "行，总算打热乎了。", "snow", "selfundead", nil, w = 3 }, { "拳头没挨几下，沙子倒吃了一嘴。", "sand", nil, nil, w = 3 },
    { "这锤子没白带。", "mace" }, { "这斧子今天开荤了。", "axe" }, { "这面盾啥阵仗没见过。", "shield" },
})
add("rough", "thanks", "speech", {
    { "这种天还肯帮忙，谢了。", "rain", nil, nil, w = 3 }, { "谢了，我一只脚都进棺材了。", "returned", "selfundead npc", nil, w = 2 },
})
add("rough", "farewell", "speech", {
    { "找地方躲躲吧，下大了。", "rain", "npc", nil, w = 3 }, { "快回屋，别在这儿锈住了。", "rain armored", "npc", nil, w = 3 }, { "雪大，裹严实点。", "snow", nil, nil, w = 3 },
    { "风沙大，眼睛眯着点。", "sand", nil, nil, w = 3 }, { "今天架打够了，撤。", "afterfight", nil, nil, w = 2 },
    { "别死啊，回来的路长着呢。", "returned", "npc undead", nil, w = 2 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "抖落斗篷上的雨水向{target}致意", "rain cloak", nil, "hand weather alone", w = 3 },
    { "冒着雨向{target}拱手", "rain", nil, "hand weather", w = 3 },
    { "拂去斗篷上的积雪向{target}行礼", "snow cloak", nil, "hand weather alone", w = 3 },
    { "立在雪中向{target}躬身", "snow", "mounted", "body weather", w = 3 },
    { "放下遮挡风沙的手向{target}致意", "sand", nil, "hand weather alone", w = 3 },
    { "还剑入鞘向{target}行礼", "sword afterfight", nil, "hand weapon combat alone", w = 3 },
    { "垂下战锤向{target}致意", "mace afterfight", nil, "hand weapon combat alone", w = 3 },
    { "摘下头盔向{target}致意", "helmet", nil, "hand alone", w = 2 },
    { "将盾牌贴在胸前向{target}行礼", "shield", nil, "hand weapon alone" },
})
add("noble", MEET, "acts", {
    { "撑开斗篷替{target}挡雨", "rain cloak", "mounted npc selfshort present", "hand contact weather", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "举盾护住{target}", "shield", "mounted outofreach", "hand body weapon", w = 2 },
    { "拔剑向{target}行礼", "sword", nil, "hand weapon" },
    { "高举战锤向{target}示意", "mace", nil, "hand weapon" },
})
add("noble", ALL, "manners", {
    { "裹紧斗篷挡着雨，", "rain cloak", nil, "hand weather alone", w = 3 },
    { "任凭雨水打湿衣襟，", "rain", nil, "face weather alone", w = 3 },
    { "拢了拢落满雪的斗篷，", "snow cloak", nil, "hand weather alone", w = 3 },
    { "抬袖挡着扑面的风沙，", "sand", nil, "hand eyes weather alone", w = 3 },
    { "扶正头盔，", "helmet", nil, "hand alone" },
    { "带着历经生死的沉静，", "returned", nil, "face return alone", w = 2 },
})
add("noble", LEAVE, "manners", {
    { "平复下方才交战的心绪，", "afterfight", nil, "face combat alone", w = 2 },
    { "将盾牌放低，", "shield afterfight", "mounted", "hand weapon combat alone", w = 2 },
})
add("noble", MEET, "speech", {
    { "偏在这样的天气与您相遇。", "rain", nil, nil, w = 3 }, { "雨势不小，您该避一避才是。", "rain", "npc", nil, w = 3 }, { "纵有风雨，见到您仍是乐事。", "rain", nil, nil, w = 3 },
    { "瑞雪之下，万物都安静了。", "snow", nil, nil, w = 3 }, { "这般寒天，正宜围炉叙话。", "snow", nil, nil, w = 3 }, { "这风沙对谁都不讲情面。", "sand", nil, nil, w = 3 },
    { "方才经过一场恶战，仪容不整，还请见谅。", "afterfight", nil, nil, w = 2 }, { "死而复生，方知性命可贵。", "returned", "selfundead", nil, w = 2 },
    { "从生死关头归来，能见到您真好。", "returned", nil, nil, w = 2 }, { "圣光尚不许我长眠。", "returned selfpaladin", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "愿这一杯，让人忘却凄风苦雨。", "rain", nil, "water flask", w = 3 }, { "天寒雪重，权以此杯代炉火。", "snow", nil, "water flask", w = 3 },
    { "敬今日并肩奋战之人。", "afterfight", nil, nil, w = 2 }, { "敬这失而复得的性命。", "returned", "selfundead", nil, w = 2 },
})
add("noble", "battle", "speech", {
    { "风雨阻不住我等。", "rain", nil, nil, w = 3 }, { "愿这寒气令我等心神清明。", "snow", nil, nil, w = 3 }, { "风沙迷眼，请勿走散。", "sand", nil, nil, w = 3 },
    { "我的盾牌会为您遮挡。", "shield", nil, nil, w = 2 }, { "我这柄剑，愿听您调遣。", "sword" }, { "愿我这战锤不落空。", "mace" }, { "我已见过死亡，不再惧它。", "returned", "selfundead", nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "且让雨水洗净这片土地。", "rain", nil, nil, w = 3 }, { "大雪很快便会掩去这一切。", "snow", nil, nil, w = 3 }, { "风沙转眼就会抹平我们的足迹。", "sand", nil, nil, w = 3 },
    { "盾牌无恙，我等亦无恙。", "shield" },
})
add("noble", "thanks", "speech", {
    { "冒雨相助，感激不尽。", "rain", nil, nil, w = 3 }, { "从鬼门关走过一遭，才知这份情义之重。", "returned", nil, nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "愿这场雨早些停歇。", "rain", nil, nil, w = 3 }, { "愿风雪不侵您身。", "snow", nil, nil, w = 3 }, { "风沙无情，请掩好口鼻。", "sand", nil, nil, w = 3 },
    { "请珍惜每一日，我深知它的分量。", "returned", "undead", nil, w = 2 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "从雨幕里走到{target}面前", "rain", "mounted", "body weather alone", weak = true, w = 3 },
    { "任雨水顺着脸颊流下静静看着{target}", "rain", "headgear", "face eyes weather alone hush", weak = true, w = 3 },
    { "在风雪中离{target}几步处站住", "snow", "mounted", "body weather", weak = true, w = 3 },
    { "让一片雪花化在掌心里抬眼看{target}", "snow", "selfundead gloves", "hand eyes weather alone", weak = true, w = 3 },
    { "从漫天黄沙中现身于{target}面前", "sand", "mounted npc", "body weather alone", weak = true, w = 3 },
    { "当着{target}的面慢慢拭净剑锋", "sword afterfight", nil, "hand weapon combat alone hush", weak = true, w = 3 },
    { "指间转着匕首打量{target}", "dagger", nil, "hand eyes weapon alone hush", weak = true, w = 2 },
    { "将法杖朝{target}微微一倾", "staff", nil, "hand weapon", w = 2 },
    { "连兜帽也不摘便朝{target}点头", "hood", nil, "head alone" },
})
add("mysterious", "battle", "acts", {
    { "无声地抽出剑看了{target}一眼", "sword", nil, "hand eyes weapon alone", weak = true },
    { "拍了拍腰间的匕首朝{target}一笑", "dagger", nil, "hand face weapon alone", w = 2 },
    { "用杖尖在{target}脚前划了个圈", "staff", "mounted", "hand weapon", weak = true, w = 2 },
})
add("mysterious", ALL, "manners", {
    { "仿佛这雨淋不到自己似的，", "rain", nil, "face weather alone", w = 3 },
    { "在风雪里面不改色，", "snow", nil, "face weather alone", w = 3 },
    { "任由肩头积雪渐白，", "snow", nil, "body weather alone", w = 3 },
    { "在风沙里连眼也不眨，", "sand", nil, "eyes weather alone", w = 3 },
    { "把玩着匕首，", "dagger", nil, "hand weapon alone" },
    { "指尖抚过剑刃，", "sword", nil, "hand weapon alone" },
    { "眼神仿佛还停在另一边，", "returned", nil, "eyes return alone", w = 2 },
})
add("mysterious", "farewell", "manners", { { "绝口不提方才的厮杀，", "afterfight", nil, "combat alone", w = 2 } })
add("mysterious", MEET, "speech", {
    { "雨把足迹都抹掉了。正好。", "rain", nil, nil, w = 3 }, { "听这雨声，它知道不少事。", "rain", nil, nil, w = 3 },
    { "雪地会记下脚印。当心。", "snow", nil, nil, w = 3 }, { "雪一落，什么声音都藏起来了。", "snow", nil, nil, w = 3 }, { "这阵风沙像是在找什么人。", "sand", nil, nil, w = 3 },
    { "这里什么也没发生过。记住了。", "afterfight", nil, nil, w = 2 }, { "在那一边，有人提起过你。", "returned", nil, nil, w = 2 },
    { "我刚从一个没人开口的地方回来。", "returned", nil, nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "敬这场雨，它让追踪的人迷了路。", "rain", nil, nil, w = 3 }, { "敬雪底下埋着的东西。", "snow", nil, nil, w = 3 }, { "敬亡者。他们托我问好。", "returned", nil, nil, w = 2 },
})
add("mysterious", "battle", "speech", {
    { "雨声这么大，他们听不见我们。", "rain", nil, nil, w = 3 }, { "雪地上，红色格外显眼。", "snow", nil, nil, w = 3 }, { "风沙迷得住他们，迷不住我们。", "sand", nil, nil, w = 3 },
    { "匕首认得路。", "dagger", nil, nil, w = 2 }, { "我的剑最讨厌等。", "sword" }, { "那条死路我熟，可以给他们指一指。", "returned", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "雨水会把他们的名字冲走。", "rain", nil, nil, w = 3 }, { "大雪会替他们保守秘密。", "snow", nil, nil, w = 3 }, { "黄沙什么都不会说。", "sand", nil, nil, w = 3 },
    { "这回留在那边的，是他们。", "returned", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", { { "谢了。死人可没这么周到。", "returned", "selfundead", nil, w = 2 } })
add("mysterious", "farewell", "speech", {
    { "这场雨会掩护我离开。", "rain", nil, nil, w = 3 }, { "别跟着我的脚印走。", "snow", nil, nil, w = 3 }, { "到了明天，风沙会忘掉一切。", "sand", nil, nil, w = 3 },
    { "若我哪天又不见了，多半还会回来。", "returned", "npc", nil, w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "伸舌头尝了尝雨水又冲{target}招手", "rain", nil, "hand voice weather alone", w = 2 },
    { "在{target}跟前啪叽一脚踩进水洼", "rain", "mounted", "body weather alone", weak = true, w = 2 },
    { "朝{target}脚边丢了个雪球", "snow", "mounted npc", "hand weather", weak = true, w = 3 },
    { "在雪地上给{target}画了张笑脸", "snow", "mounted", "hand weather", weak = true, w = 3 },
    { "当着{target}的面从靴子里倒出一堆沙", "sand boots", "mounted selftauren", "hand weather alone", weak = true, w = 3 },
    { "像刚看完大戏似的冲{target}直拍巴掌", "afterfight", nil, "hand combat alone", weak = true },
    { "掀了掀头盔向{target}问好", "helmet", nil, "hand alone", w = 2 },
    { "看见{target}就把盾牌敲得当当响", "shield", nil, "hand eyes weapon" },
    { "在{target}面前抛着匕首玩", "dagger", "mounted", "hand weapon", weak = true },
    { "一甩斗篷冲{target}行了个礼", "cloak", nil, "hand body alone" },
    { "在{target}跟前把法杖舞得呼呼转", "staff", "mounted", "hand weapon", weak = true },
})
add("jovial", "battle", "acts", {
    { "把盾牌敲得震天响招呼{target}", "shield", nil, "hand weapon" },
    { "在{target}面前挽了个剑花", "sword", nil, "hand weapon alone", weak = true },
    { "像引见老朋友似的向{target}亮出战锤", "mace", nil, "hand weapon alone", weak = true },
    { "亲了一口斧柄冲{target}咧嘴笑", "axe", nil, "hand face weapon alone" },
})
add("jovial", ALL, "manners", {
    { "在雨里哈哈笑着，", "rain", nil, "voice face weather alone mourning", w = 3 },
    { "伸手接住一片雪花，", "snow", nil, "hand weather alone", w = 3 },
    { "打着喷嚏喷出一股沙子，", "sand", "selfundead", "voice weather alone mourning", w = 3 },
    { "把斗篷甩得啪啪响，", "cloak", nil, "hand alone" },
    { "把头盔扶正，", "helmet", nil, "hand alone" },
    { "带着几分死里逃生的得意劲儿，", "returned", nil, "face return alone mourning", w = 2 },
})
add("jovial", MEET, "speech", {
    { "好天气呀，青蛙肯定这么想！", "rain", nil, "hush", w = 3 }, { "淋成这样，心情照样好！", "rain", nil, "hush", w = 3 }, { "老天爷请咱们洗澡呢！", "rain", nil, "hush", w = 3 },
    { "谁在天上抖棉被呢？", "snow", nil, nil, w = 3 }, { "来堆个雪人不？", "snow", "npc", nil, w = 3 }, { "我兜里的沙子够盖座城堡了！", "sand", nil, "hush", w = 3 },
    { "刚才那场面，可太精彩了！", "afterfight", nil, "hush", w = 2 }, { "猜猜谁从死神那儿回来啦？", "returned", "selfundead", nil, w = 2 },
    { "死神嫌我话多，把我退回来了！", "returned", nil, "hush", w = 2 },
})
add("jovial", "toast", "speech", {
    { "外头下雨，肚里也得下点！", "rain", nil, "hush", w = 3 }, { "来一口，把冻住的脑子化开！", "snow", "selfundead", "hush water", w = 3 }, { "敬我从那边凯旋归来！", "returned", nil, "hush", w = 2 },
})
add("jovial", "battle", "speech", {
    { "谁先滑倒谁请客！", "rain", nil, "hush", w = 3 }, { "我本来只想打雪仗的！", "snow", nil, "hush", w = 3 }, { "闭上嘴，睁大眼！", "sand", nil, "hush", w = 3 },
    { "我的盾还没过瘾，想再挨一下！", "shield", nil, "hush" }, { "我的锤子最爱交新朋友！", "mace", nil, "hush" }, { "这回我争取不死！", "returned", nil, "hush", w = 2 },
})
add("jovial", "victory", "speech", {
    { "打扫的活儿就交给雨啦！", "rain", nil, "hush", w = 3 }, { "现在谁陪我堆雪人？", "snow", nil, nil, w = 3 }, { "快看，这回我还站着呢！", "returned", "mounted", "hush body", w = 2 },
})
add("jovial", "thanks", "speech", {
    { "谢啦！冒雨帮忙，情分翻倍！", "rain", nil, "hush", w = 3 }, { "谢啦！我可没白活这一回！", "returned", nil, "hush", w = 2 },
})
add("jovial", "farewell", "speech", {
    { "别淋湿了！办不到就当我没说！", "rain", nil, "hush", w = 3 }, { "护好鼻子，别冻掉了！", "snow", "undead", "hush", w = 3 }, { "回去记得把靴子倒一倒！", "sand", "tauren", "hush", w = 3 },
    { "这回我一定看着脚下走！", "returned", nil, "hush", w = 2 },
})

---------------------------------------------------------------- Rough, more
add("rough", MEET, "acts", {
    { "抹掉一脸雨水冲{target}咧了咧嘴", "rain", nil, "hand face weather alone", w = 3 },
    { "从雪堆里拔出脚来招呼{target}", "snow", "mounted selftauren", "body weather alone", weak = true, w = 3 },
    { "抖了抖衣领里的沙子瞅着{target}", "sand", nil, "hand eyes weather alone", weak = true, w = 3 },
    { "甩着震麻的手冲{target}扬了扬下巴", "afterfight", nil, "hand head combat alone", w = 2 },
    { "扯下手套向{target}伸出手", "gloves", "mounted npc", "hand contact alone" },
    { "扯了扯腰带冲{target}一扬下巴", "belt", "npc", "hand eyes alone", weak = true },
})
add("rough", "battle", "acts", {
    { "活动着脖子朝{target}咧嘴", "afterfight", nil, "head face combat alone", weak = true, w = 2 },
    { "把靴子往泥水里一踩冲{target}点头", "rain boots", "mounted selftauren", "body head weather alone", w = 3 },
})
add("rough", ALL, "manners", {
    { "抹着顺脸淌的雨水，", "rain", nil, "hand weather alone", w = 3 },
    { "冻得直吸溜鼻子，", "snow", "selfundead", "voice weather cold alone", w = 3 },
    { "眯着被风沙打疼的眼，", "sand", nil, "eyes weather alone", w = 3 },
    { "气还没喘匀，", "afterfight", "selfundead", "voice combat alone", w = 2 },
})
add("rough", MEET, "speech", {
    { "淋得跟落汤鸡似的。", "rain", nil, nil, w = 3 }, { "这雨还有完没完了？", "rain", nil, nil, w = 3 }, { "好大的雪，眉毛都白了。", "snow", nil, nil, w = 3 },
    { "张嘴就吃一口沙，长话短说。", "sand", nil, nil, w = 3 }, { "刚活动完筋骨，气还没喘匀呢。", "afterfight", "selfundead", nil, w = 2 },
    { "躺了一回，又爬起来了。", "returned", nil, nil, w = 2 }, { "别用那眼神看我，还没散架呢。", "returned", "npc", nil, w = 2 },
    { "这脑袋上的铁桶总算没白戴。", "helmet afterfight", nil, nil, w = 2 }, { "靴子里能养鱼了。", "rain boots", "selftauren", nil, w = 3 },
})
add("rough", "toast", "speech", {
    { "外头泼水，里头灌酒，扯平。", "rain", nil, "water", w = 3 }, { "下雪天喝酒，天经地义。", "snow", nil, "water", w = 3 }, { "打赢打输不说，先润润嗓子。", "afterfight", nil, nil, w = 2 },
})
add("rough", "battle", "speech", {
    { "淋着雨打，打完正好不用洗。", "rain", nil, nil, w = 3 }, { "别冻僵了，手脚利索点。", "snow", nil, nil, w = 3 }, { "闭紧嘴，别吃一肚子沙。", "sand", nil, nil, w = 3 },
    { "刚热完身，接着来。", "afterfight", nil, nil, w = 2 }, { "法杖可不光能放烟花。", "staff" }, { "匕首藏好了，等他们凑近。", "dagger" },
})
add("rough", "victory", "speech", {
    { "淋着雨也照样收拾他们。", "rain", nil, "hush", w = 3 }, { "打完就冻上了，快走。", "snow", "selfundead", nil, w = 3 }, { "下回挑个没沙子的地儿打。", "sand", nil, nil, w = 3 },
    { "死过一回的人，打架就是硬气。", "returned", nil, nil, w = 2 }, { "脑袋没事，头盔记一功。", "helmet" },
})
add("rough", "thanks", "speech", {
    { "淋成这样还搭把手，够意思。", "rain", "npc", nil, w = 3 }, { "刚爬回来就碰上好人，谢了。", "returned", "selfundead", nil, w = 2 },
})
add("rough", "farewell", "speech", {
    { "走了，再淋下去要长蘑菇了。", "rain", nil, nil, w = 3 }, { "别在雪里杵着，小心冻成冰坨子。", "snow", "npc", nil, w = 3 }, { "走了，回去好好抖抖沙子。", "sand", nil, nil, w = 3 },
    { "刚捡回来的命，我可得省着用。", "returned", nil, nil, w = 2 },
})

---------------------------------------------------------------- Noble, more
add("noble", MEET, "acts", {
    { "拭去面上的雨水向{target}欠身", "rain", "helmet headgear", "hand body weather alone", w = 3 },
    { "踏着积雪缓步迎向{target}", "snow", "mounted selftauren", "body weather alone", weak = true, w = 3 },
    { "背过风沙向{target}颔首", "sand", nil, "head weather", w = 3 },
    { "理好战后凌乱的衣衫向{target}致意", "afterfight", nil, "hand combat alone", w = 2 },
})
add("noble", "battle", "acts", {
    { "紧了紧手套向{target}颔首", "gloves", nil, "hand head", w = 2 },
})
add("noble", ALL, "manners", {
    { "抖了抖靴上的积雪，", "snow boots", "mounted selftauren", "body weather alone", w = 3 },
    { "不顾发梢滴落的雨水，", "rain", "headgear", "head weather alone", w = 3 },
    { "眯起双眼避着风沙，", "sand", nil, "eyes weather alone", w = 3 },
    { "强压下尚未平复的气息，", "afterfight", "selfundead", "voice combat alone", w = 2 },
})
add("noble", MEET, "speech", {
    { "雨中相逢，别有一番缘分。", "rain", nil, nil, w = 3 }, { "雪天路滑，还请当心脚下。", "snow", "npc", nil, w = 3 }, { "风沙甚大，容我长话短说。", "sand", nil, nil, w = 3 },
    { "刀兵方歇，能与您说上话，实在难得。", "afterfight", nil, nil, w = 2 }, { "我曾一度离世，如今又站在您面前。", "returned", "selfundead npc", nil, w = 2 },
    { "这场雨倒让大地得了滋润。", "rain", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "敬这润泽大地的甘霖。", "rain", nil, nil, w = 3 }, { "敬瑞雪，愿来年丰足。", "snow", nil, nil, w = 3 }, { "敬能在风沙中同行之人。", "sand", nil, nil, w = 3 },
})
add("noble", "battle", "speech", {
    { "雨中地滑，请稳住脚步。", "rain", nil, nil, w = 3 }, { "风雪虽急，我自岿然。", "snow", nil, nil, w = 3 }, { "纵然黄沙蔽日，我也不会离您左右。", "sand", "night", nil, w = 3 },
    { "一战方歇，且再振精神。", "afterfight", nil, nil, w = 2 }, { "此身已死过一回，愿为您当先。", "returned", "selfundead", nil, w = 2 },
})
add("noble", "victory", "speech", {
    { "雨中得胜，亦是一段佳话。", "rain", nil, nil, w = 3 }, { "愿白雪还此地一片清净。", "snow", nil, "mourning", w = 3 }, { "风沙之中，幸而彼此未曾失散。", "sand", nil, nil, w = 3 },
    { "能活着见证这一胜，我别无他求。", "returned", "selfundead", nil, w = 2 }, { "我这柄剑，今日未负所托。", "sword" },
})
add("noble", "thanks", "speech", {
    { "风雪之中得您相助，铭感五内。", "snow", nil, nil, w = 3 }, { "重返人世便蒙您关照，感激不尽。", "returned", "selfundead", nil, w = 2 },
})
add("noble", "farewell", "speech", {
    { "雨天路滑，请慢行。", "rain", "npc", nil, w = 3 }, { "天降大雪，请早些寻个暖处。", "snow", "npc", nil, w = 3 }, { "愿风沙早日平息。", "sand", nil, nil, w = 3 },
    { "死里逃生之身，更盼与您再会。", "returned", "selfundead", nil, w = 2 },
})

---------------------------------------------------------------- Mysterious, more
add("mysterious", MEET, "acts", {
    { "抹去睫上的雨珠望向{target}", "rain", nil, "hand eyes weather alone", weak = true, w = 3 },
    { "踏着雪无声走近{target}", "snow", "mounted", "body weather hush alone", weak = true, w = 3 },
    { "以袖掩住口鼻朝{target}点头", "sand", nil, "hand head weather", w = 3 },
    { "不紧不慢地收起架势转向{target}", "afterfight", nil, "body combat alone", weak = true, w = 2 },
    { "将兜帽压低一分朝{target}致意", "hood", nil, "hand head alone" },
    { "慢慢褪下一只手套朝{target}抬手", "gloves", nil, "hand alone" },
})
add("mysterious", "battle", "acts", {
    { "将兜帽拉得更低朝{target}点头", "hood", nil, "hand head alone", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "借着雨声的掩护，", "rain", nil, "weather alone", w = 3 },
    { "呵着白气，", "snow", "selfundead", "voice weather cold alone", w = 3 },
    { "半眯着眼透过风沙，", "sand", nil, "eyes weather alone", w = 3 },
    { "拢了拢斗篷的下摆，", "cloak", nil, "hand alone" },
    { "带着一丝说不清的寒意，", "returned", nil, "face return alone", w = 2 },
})
add("mysterious", "farewell", "manners", { { "留下一地尚未冷却的寂静，", "afterfight", nil, "combat hush alone", w = 2 } })
add("mysterious", MEET, "speech", {
    { "雨天适合说些见不得光的话。", "rain", nil, nil, w = 3 }, { "雪能盖住很多东西，但不是全部。", "snow", nil, nil, w = 3 }, { "沙子底下，埋着比你想的更多的事。", "sand", nil, nil, w = 3 },
    { "刀兵刚歇，长话短说。", "afterfight", nil, nil, w = 2 }, { "死过一回，有些事反倒看清了。", "returned", nil, nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "敬风沙，它不问来人的名字。", "sand", nil, nil, w = 3 }, { "敬刚刚沉寂下来的兵刃。", "afterfight", nil, nil, w = 2 }, { "敬那扇没能关住我的门。", "returned", nil, nil, w = 2 },
})
add("mysterious", "battle", "speech", {
    { "雨会洗掉气味，正合我意。", "rain", nil, nil, w = 3 }, { "踩轻些，雪会出声。", "snow", nil, nil, w = 3 }, { "顺着风走，让沙子替我们开路。", "sand", nil, nil, w = 3 },
    { "这把剑只说一次话。", "sword" }, { "死神刚放过我，轮到他们了。", "returned", nil, nil, w = 2 },
})
add("mysterious", "victory", "speech", {
    { "雨停之前，痕迹就没了。", "rain", nil, nil, w = 3 }, { "雪会把这里盖得像什么都没发生。", "snow", nil, nil, w = 3 }, { "让风沙来收尾吧。", "sand", nil, nil, w = 3 },
    { "死亡认得我，这次装作没看见。", "returned", nil, nil, w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "谢了。雨里伸出的手，我记得住。", "rain", nil, nil, w = 3 }, { "谢了。回来之后，头一回觉得暖。", "returned", "selfundead", nil, w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "趁着雨声，我该走了。", "rain", nil, nil, w = 3 }, { "雪停之前，我就不在了。", "snow", nil, nil, w = 3 }, { "沙起时走，最省麻烦。", "sand", nil, nil, w = 3 },
    { "那边的门还开着，我尽量不回去。", "returned", nil, nil, w = 2 },
})

---------------------------------------------------------------- Jovial, more
add("jovial", MEET, "acts", {
    { "拿手遮着脑袋小碎步跑向{target}", "rain", "mounted selftauren", "hand body weather alone", weak = true, w = 2 },
    { "顶着满头的雪冲{target}直乐", "snow", nil, "head face weather alone voice", weak = true, w = 3 },
    { "一边呸沙子一边冲{target}招手", "sand", nil, "hand voice weather alone", w = 3 },
    { "比划着刚才那几下子迎向{target}", "afterfight", "mounted", "hand body combat alone", weak = true },
    { "拿戴着手套的手冲{target}啪啪鼓掌", "gloves", nil, "hand", weak = true },
    { "拍拍腰带扣冲{target}问好", "belt", nil, "hand alone" },
    { "咔哒咔哒地踩着靴子朝{target}行礼", "boots", "mounted selftauren", "body alone" },
})
add("jovial", "battle", "acts", {
    { "把兜帽往后一掀冲{target}眨眼", "hood", nil, "hand eyes head alone" },
})
add("jovial", ALL, "manners", {
    { "像只落水鸡似的扑棱着胳膊，", "rain", "mounted", "hand body weather alone mourning", w = 3 },
    { "冻得直蹦跶，", "snow", "mounted selfundead selftauren selforc", "body weather cold alone mourning", w = 3 },
    { "眨巴着进了沙的眼睛，", "sand", nil, "eyes weather alone", w = 3 },
    { "比划着刚才的招式，", "afterfight", nil, "hand combat alone mourning", w = 2 },
})
add("jovial", MEET, "speech", {
    { "这雨下的，鱼都要上街了！", "rain", nil, "hush", w = 3 }, { "下雪啦！谁先来挨我一个雪球？", "snow", "npc", "hush", w = 3 }, { "风沙大，我就当免费搓澡了！", "sand", nil, "hush", w = 3 },
    { "打完啦！现在是聊天时间。", "afterfight", nil, nil, w = 2 }, { "别慌，我不是鬼，你摸摸看。", "returned", "selfundead npc", "contact", w = 2 },
    { "我这身行头现在能拧出一缸水！", "rain", nil, "hush", w = 3 },
})
add("jovial", "toast", "speech", {
    { "敬下雨天，淋着喝才痛快！", "rain", nil, "hush", w = 3 }, { "敬这场雨，替我把杯子添满了！", "rain", nil, "hush water flask", w = 3 }, { "打完就喝，这才叫正经事！", "afterfight", nil, "hush", w = 2 },
    { "敬雪人，它喝不着，我替它喝！", "snow", nil, "hush water flask", w = 3 },
})
add("jovial", "battle", "speech", {
    { "淋着雨打架，就当洗战袍了！", "rain", nil, "hush", w = 3 }, { "动起来动起来，不然冻住了！", "snow", "selfundead", "hush", w = 3 }, { "谁扬的沙子？不许赖皮！", "sand", nil, "hush", w = 3 },
    { "热身完毕，下一场！", "afterfight", nil, "hush", w = 2 }, { "我这法杖今天手感特别好！", "staff", nil, "hush" },
})
add("jovial", "victory", "speech", {
    { "落汤鸡也能打胜仗！", "rain", nil, "hush", w = 3 }, { "赢了！奖品是一嘴沙子。", "sand", nil, nil, w = 3 }, { "死过一次果然长本事！", "returned", nil, "hush", w = 2 },
    { "我的盾说它也要记一功。", "shield" },
})
add("jovial", "thanks", "speech", {
    { "谢啦！雪这么大，你的心是热的！", "snow", nil, "hush", w = 3 }, { "谢啦！刚活过来就有人疼我！", "returned", "selfundead", "hush", w = 2 },
})
add("jovial", "farewell", "speech", {
    { "我游回去啦，回头见！", "rain", nil, "hush", w = 3 }, { "走啦，趁我还没变成雪人！", "snow", nil, "hush", w = 3 }, { "走啦，回去把自己倒一倒！", "sand", nil, "hush", w = 3 },
    { "我走啦，这次是走路，不是去世！", "returned", "selfundead mounted", "hush", w = 2 },
})

---------------------------------------------------------------- Manners of each tone, more
add("rough", ALL, "manners", {
    { "身上那股打架的劲头还没过去，", "afterfight", nil, "face combat alone", w = 2 },
    { "拍打着身上打架蹭的土，", "afterfight", nil, "hand combat alone", w = 2 },
    { "晃了晃还发懵的脑袋，", "returned", nil, "head return alone", w = 2 },
    { "使劲眨巴了两下眼，像刚睡醒似的，", "returned", nil, "eyes return alone", w = 2 },
    { "缩起脖子躲着雪，", "snow", "selfundead", "body head weather cold alone", w = 3 },
})
add("noble", ALL, "manners", {
    { "敛去方才的杀气，", "afterfight", nil, "face combat alone", w = 2 },
    { "稍整战后的仪容，", "afterfight", nil, "hand combat alone", w = 2 },
    { "目光中多了几分珍重，", "returned", nil, "eyes return alone", w = 2 },
    { "恍如隔世般怔了一瞬，", "returned", nil, "body return alone", w = 2 },
    { "任由雪花落满双肩，", "snow", nil, "body weather alone", w = 3 },
})
add("mysterious", ALL, "manners", {
    { "像什么也没发生过似的，", "afterfight", nil, "face combat alone", w = 2 },
    { "余光扫过方才交手的地方，", "afterfight", nil, "eyes combat alone", w = 2 },
    { "像在重新辨认这个世界似的，", "returned", nil, "eyes return alone", w = 2 },
    { "缓缓活动着失而复得的手指，", "returned", nil, "hand return alone", w = 2 },
})
add("jovial", ALL, "manners", {
    { "喘着气还不忘咧嘴笑，", "afterfight", "selfundead", "voice face combat alone mourning", w = 2 },
    { "拍打着一身的土，", "afterfight", nil, "hand combat alone", w = 2 },
    { "摸摸自己的脸确认还在，", "returned", nil, "hand return alone", w = 2 },
    { "重活了一回似的伸个大懒腰，", "returned", "mounted", "body return alone mourning", w = 2 },
    { "顶着一脑袋雪，", "snow", nil, "head weather alone", w = 3 },
})

---------------------------------------------------------------- Manners after a fight and back from the dead, for variety
add("rough", ALL, "manners", {
    { "甩了甩发酸的胳膊，", "afterfight", nil, "hand combat alone", w = 2 },
    { "拍了拍胸脯，", "afterfight", nil, "hand combat alone", w = 2 },
    { "一脸还没打过瘾的样子，", "afterfight", nil, "face combat alone", w = 2 },
    { "把脖子扭得嘎嘣一响，", "afterfight", nil, "head combat alone", w = 2 },
    { "抻抻胳膊腿看看零件齐不齐，", "returned", "mounted", "body return alone", w = 2 },
    { "一脸大难不死的神气，", "returned", nil, "face return alone", w = 2 },
    { "掏掏还在嗡嗡响的耳朵，", "returned", nil, "hand return alone", w = 2 },
    { "脚底下还有点打飘，", "returned", "mounted", "body return alone", w = 2 },
})
add("noble", ALL, "manners", {
    { "将心神从方才的厮杀中收回，", "afterfight", nil, "face combat alone", w = 2 },
    { "拂去衣袖上的尘土，", "afterfight", nil, "hand combat alone", w = 2 },
    { "重新端正了身姿，", "afterfight", "mounted", "body combat alone", w = 2 },
    { "目光仍带着几分战时的锐利，", "afterfight", nil, "eyes combat alone", w = 2 },
    { "怀着重见天日的感念，", "returned", nil, "face return alone", w = 2 },
    { "定了定神，", "returned", nil, "head return alone", w = 2 },
    { "一手轻按胸口，", "returned", nil, "hand return alone", w = 2 },
    { "目光里带着劫后余生的郑重，", "returned", nil, "eyes return alone", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "让气息一点点沉下去，", "afterfight", "selfundead", "voice combat alone", w = 2 },
    { "掸去袖口的一点灰烬，", "afterfight", nil, "hand combat alone", w = 2 },
    { "神色平静得近乎反常，", "afterfight", nil, "face combat alone", w = 2 },
    { "侧耳确认四周再无动静，", "afterfight", nil, "head combat alone", w = 2 },
    { "仿佛仍听得见彼岸的低语，", "returned", nil, "head return alone", w = 2 },
    { "许久才眨一下眼，", "returned", nil, "eyes return alone", w = 2 },
    { "脚步轻得不像活人，", "returned", "mounted selfundead", "body return alone", w = 2 },
    { "神情里还留着一抹未褪的阴影，", "returned", nil, "face return alone", w = 2 },
})
add("jovial", ALL, "manners", {
    { "意犹未尽地挥了两下拳头，", "afterfight", nil, "hand combat mourning alone", w = 2 },
    { "一脸等人夸刚才那两下子的表情，", "afterfight", nil, "face combat mourning alone", w = 2 },
    { "哼着轻快的小调，", "afterfight", nil, "voice combat mourning alone", w = 2 },
    { "脚下还踩着打架的步子，", "afterfight", "mounted selftauren", "body combat alone", w = 2 },
    { "乐得像中了头彩似的，", "returned", nil, "face return mourning alone", w = 2 },
    { "数完手指头发现一个没少，", "returned", nil, "hand return alone", w = 2 },
    { "清清嗓子试了试还能不能出声，", "returned", nil, "voice return alone", w = 2 },
    { "眨巴着眼东瞧西看，", "returned", nil, "eyes return alone", w = 2 },
})

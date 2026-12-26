local _, FRP = ...

-- Simplified Chinese (zhCN), written in the language: dev/LANGUAGES.md.
-- Address: the noble tone says 您, the three others 你 (as the client's people do).
-- Acts and manners are narration without a subject; the manner goes before the act and carries its own 「，」
-- when it needs one. A manner of speaking follows the act and ends in 道, so it also fits before a question.
-- uses, beyond LANGUAGES.md: alone (an act that already says how, or has two steps, takes no manner but the
-- voiced ones), drunk, full, mourning (joy against mourning), hush (silence against a shout), water and flask.
-- Voices are shared by the four tones: a line with 你 has no = "noble" (or needs rough).

local P, V = {}, {}

---------------------------------------------------------------- Rough: 你

P.rough = {
acts = {
    { "冲{target}点了点头", nil, nil, "head" },
    { "朝{target}扬了扬下巴", nil, nil, "head" },
    { "含含糊糊地跟{target}打了个招呼", nil, nil, "voice alone", mute = true },
    { "冲{target}哼了一声算是问好", nil, nil, "voice face", mute = true },
    { "走到{target}面前停住", nil, "mounted", "body", weak = true },
    { "大咧咧地拦在{target}跟前", nil, "mounted npc", "body alone", weak = true },
    { "经过{target}身边时放慢了脚步", nil, "inn mounted npc", "body", weak = true },
    { "在{target}肩上拍了一巴掌", "known", "mounted outofreach", "hand contact" },
    { "扬起手招呼{target}", nil, "present", "hand" },
    { "在裤子上蹭蹭手再伸向{target}", nil, "mounted npc", "hand contact" },
    { "歪着头认了认{target}", "stranger", "npc", "eyes alone", weak = true },
    { "在坐骑上冲{target}点头示意", "mounted", nil, "head body", w = 2 },
    { "敲敲桌子招呼{target}过来", "inn", "mounted npc", "hand", w = 2 },
    { "往{target}的柜台上一靠", "counter", "mounted", "body hand", weak = true, w = 2 },
    { "等着{target}手里的锤声停下来", "smith", "mounted", "eyes alone", weak = true, w = 2 },
    { "伸出拳头要跟{target}碰一下", "companion", nil, "hand face", w = 2 },
    { "单手叉腰瞅着{target}", nil, nil, "hand eyes alone", weak = true },
},
manners = {
    { "板着脸", nil, "companion", "face alone" }, { "咧嘴一笑，", nil, nil, "face alone" }, { "懒洋洋地", nil, "companion", "face alone" },
    { "抱着胳膊", nil, nil, "hand alone" }, { "揉了揉鼻子，", nil, "selfundead", "hand alone" }, { "眯起眼睛", "stranger", nil, "eyes alone" },
    { "喜色藏都藏不住，", "companion", nil, "face alone", w = 2 }, { "哈着白气", "cold", "selfundead", "cold alone", w = 2 },
    { "抹了把额头上的汗，", "hot", "selfundead", "hand hot alone", w = 2 }, { "忍住一个哈欠，", "morning", "selfundead", "voice alone", w = 2 },
    { "捻着胡子", "beard", nil, "hand alone", w = 2 }, { "揉着发困的眼睛", "night", "selfundead", "hand eyes alone", w = 2 },
    { "坐在鞍上", "mounted", nil, "body alone", w = 2 }, { "掸掸手上的煤灰，", "smithing", nil, "hand craft alone", w = 2 },
    { "粗声粗气地说道", nil, nil, "voice", voiced = true },
    { "大大咧咧地说道", nil, nil, "voice", voiced = true },
},
speech = {
    { "嘿，打个招呼。" },
    { "来啦？" , nil, "npc" },
    { "喂，打个招呼总行吧。", nil, "npc" },
    { "哟，这么巧。", nil, "npc" },
    { "嘿，忙啥呢？" },
    { "嘿，过得咋样？", nil, "stranger" }, { "{salutation}啊。" }, { "哟，还活着呢。", "known", "npc undead" },
    { "面生啊。打哪儿来的？", "stranger", "npc" }, { "迷路了吧？脸上都写着呢。", "stranger outdoors", "npc" },
    { "杵在这儿发什么呆呢？", nil, "npc" }, { "气色不错嘛。", "known", "npc undead" }, { "又是你。咱俩这缘分甩都甩不掉。", "known" },
    { "没出啥事吧？有事就吱声。", "known" }, { "来啦！坐，坐。", "companion inn", "npc", nil, w = 2 },
    { "看见你这张脸，我就踏实了。", "companion" }, { "最近上哪儿野去了？", "known", "npc" },
    { "当心点，这地方可不好混。", "grim", "npc", w = 2 }, { "冷死了，骨头缝里都冒寒气。", "cold", "selfundead", "cold", w = 2 },
    { "热死人了，嗓子直冒烟。", "hot", "selfundead", "hot", w = 2 }, { "黑灯瞎火的，别一个人瞎逛。", "night outdoors", "npc", nil, w = 2 },
    { "起得够早的啊。", "morning", "npc" }, { "一天又混过去了，该喝一口了。", "evening", "npc", nil, w = 2 },
    { "没别的事，露个脸而已。" }, { "缺帮手就喊一声。", nil, "npc" }, { "今天顺不顺？" },
    { "精神头挺足嘛。", "short stranger", "selfshort npc" }, { "脖子都仰酸了，你蹲下点。", "tall selfshort", "npc mounted", w = 2 },
    { "矮人跟矮人，说话就是痛快。", "dwarf selfdwarf", nil, nil, w = 2 }, { "可得看着点脚底下，别把你给踩了。", "gnome", "selfgnome npc", w = 2 },
    { "精灵朋友，头回见，看着就面善。", "elf stranger", "selfelf npc", nil, w = 2 }, { "牛头人！蹄声老远就听见了。", "tauren", "selftauren npc", nil, w = 2 },
    { "法师？别拿我试你那些咒语。", "mage", "npc", nil, w = 2 }, { "让你那恶魔离我远点儿。", "warlock", "npc", nil, w = 2 },
    { "你那野兽不咬人吧？", "hunter", "npc", nil, w = 2 }, { "手别往我兜里伸，有话好说。", "rogue", "npc", nil, w = 2 },
    { "这身铁壳子够结实的。", "armored", "npc" }, { "受了伤我头一个找你，记住啊。", "healer", "npc", w = 2 },
    { "一看就是新手，机灵点。", "younger", "npc", nil, w = 2 }, { "一看你就是个老手，教我两招。", "seasoned", "npc", w = 2 },
    { "自家兄弟，可别装不认识。", "guild man", nil, nil, w = 2 }, { "自家姐妹，可别装不认识。", "guild woman", nil, nil, w = 2 },
    { "我叫{me}，记牢了。", "present" }, { "喊我{me}就行，别整虚的。", "present" }, { "{me}。别的没啥好说的。", "present" },
    { "我是{me}，你叫啥？", "present", "npc" }, { "{me}，这名字你迟早还会听见。", "present" }, { "叫我{me}。认识一下，不亏。", "present" },
    { "日子还过得去吧？", "npc" }, { "有啥新鲜事没有？", "npc" }, { "腾个空，说两句。", "npc" }, { "我又来了，不欢迎啊？", "npc liked", nil, nil, w = 2 },
    { "你先忙你的，我不急。", "npc" }, { "这地方还是老样子。", "npc liked" }, { "跟你打听点事儿。", "npc" },
    { "嚯，够忙的啊。", "npc" }, { "辛苦了啊。", "npc" },
    { "给我倒杯麦酒，别净是沫子。", "innkeeper", nil, "water flask", w = 2 }, { "还有空房没？我得眯一觉。", "innkeeper", "selfundead", w = 2 },
    { "帮我瞧瞧这家伙什儿，该修修了。", "smith", w = 2 }, { "价钱实在点，别想宰我。", "merchant", nil, nil, w = 2 },
    { "瞧见啥鬼鬼祟祟的家伙没有？", "guard", w = 2 }, { "我那坐骑劳你费心，手轻点。", "stables", w = 2 },
    { "教我两招，我扛得住。", "trainer", w = 2 }, { "今儿鱼咬钩不？", "fisher", nil, nil, w = 2 },
    { "我那点家当还在吧？", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "一把搂住{target}", nil, "mounted outofreach", "hand contact" }, { "拿肩膀撞了{target}一下", nil, "mounted outofreach short", "body contact", weak = true },
    { "照着{target}后背就是一巴掌", nil, "mounted outofreach", "hand contact alone" }, { "认出{target}后乐得笑出了声", nil, nil, "voice alone", mute = true },
    { "张开胳膊迎向{target}", nil, "mounted", "body hand" }, { "认出{target}后重重点了点头", nil, nil, "head alone", weak = true },
    { "招手叫{target}过来", nil, nil, "hand", weak = true }, { "攥住{target}的手使劲直晃", nil, "mounted", "hand contact" },
    { "给{target}拖过来一把椅子", "inn", "mounted", "hand", w = 2 }, { "见是{target}便一把勒住缰绳", "mounted", nil, "body hand alone", weak = true, w = 2 },
},
manners = {
    { "高兴劲儿全写在脸上，", nil, nil, "face alone" }, { "咧着嘴乐呵，", nil, nil, "face alone" }, { "没轻没重地", nil, nil, "body alone", after = "contact" },
    { "使劲吸了吸鼻子，", nil, "selfundead", "voice alone" },
},
speech = {
    { "还是那副德行，挺好。" },
    { "可算回来了！", nil, nil, "hush" }, { "你小子命还挺硬！", "man", "undead", "hush" }, { "咋这会儿才露面？" }, { "害我白担心一场。" }, { "又见着你了，真好。" },
    { "哟，大人物驾到了。" }, { "我就知道你会回来，敢打赌。" }, { "你不在，我都快闷出毛病了。" }, { "上回咱俩说到哪儿了？" }, { "还是老样子，一点长进没有。" },
    { "快说说，最近又揍谁了？" }, { "坐下，瞧你累得那样。", "inn", "mounted undead", "far", w = 2 },
    { "你还是这么小一只。", "short", "selfshort", nil, w = 2 }, { "你是不是又长高了？", "tall selfshort", w = 2 },
    { "你那恶魔还没把你吃了啊？", "warlock", nil, nil, w = 2 }, { "你那头野兽还好吧？", "hunter", nil, nil, w = 2 },
    { "先把我钱袋还来，再让你抱。", "rogue", nil, "contact", w = 2 }, { "族里那帮老家伙还问起你呢。", "dwarf selfdwarf", nil, nil, w = 2 },
    { "跟你说，有个故事你非听不可。" }, { "没你在边上吹牛，怪冷清的。" }, { "这阵子钻哪儿去了？" }, 
    { "这阵子没少跑路吧？" }, { "没你在，发牢骚都没人接茬。" }, { "攒了一肚子话，慢慢聊。" }, { "我就说你没那么容易倒下。" },
    { "你的位子一直给你留着呢。", "inn" },
} },
toast = {
acts = {
    { "拿杯子往{target}的杯上哐地一碰", nil, "mounted", "hand mug alone" }, { "朝{target}高高举起酒杯", nil, nil, "hand mug full" },
    { "把一杯酒推到{target}面前", "inn", "mounted", "hand mug", w = 2 }, { "跟{target}碰了个杯", nil, nil, "hand mug" },
    { "仰脖干了一大杯敬{target}", nil, "undead", "hand mug voice drunk head", mute = true }, { "给{target}满满倒上一杯", nil, "mounted", "hand mug alone drunk" },
    { "把水袋递给{target}", nil, "inn", "hand mug water" }, { "拿杯底敲着桌子给{target}叫好", "inn", "mounted", "hand mug mourning alone" },
},
manners = {
    { "闷声不响地", nil, nil, "voice alone", mute = true }, { "打着响亮的酒嗝，", "inn", "selfundead", "voice water alone", mute = true },
    { "拿袖子抹抹嘴，", nil, nil, "face alone" }, { "也不怕洒出来，", "inn", nil, "body alone" }, { "也不讲什么规矩，", nil, nil, "face alone" },
},
speech = {
    { "满上，走一个！", nil, nil, "hush water flask" }, { "喝，一口下去浑身舒坦。", nil, "hot" }, { "一滴也别剩！", nil, nil, "hush water flask" }, { "敬先走一步的那些家伙。", nil, nil, "mourning" }, { "敬咱这把老骨头还撑得住！", nil, nil, "hush" },
    { "辣嗓子的才是好酒。", nil, nil, "water" }, { "先喝了再说。" }, { "下一轮算你的。", nil, nil, "water flask" }, { "敬打过的架，敬活着回来的人！", nil, nil, "hush" },
    { "慢点喝，你还嫩着呢。", "younger" }, { "懂喝酒的来了。", "dwarf", nil, "water", w = 2 },
    { "让我瞧瞧精灵顶不顶得住麦酒。", "elf", "selfelf", "water", w = 2 }, { "这杯子比你脑袋还大。", "gnome", "selfshort", "water flask", w = 2 },
    { "别往我杯里施法啊。", "mage", nil, "water flask", w = 2 }, { "天寒地冻，就靠这个了。", "cold", nil, "cold", w = 2 },
    { "这么热的天，正好解解渴。", "hot", nil, "hot", w = 2 }, { "最后一杯。不对，倒数第二杯。", "night", nil, "water flask" }, { "敬咱们公会！", "guild", nil, "hush", w = 2 },
    { "一杯敬你，一杯敬我自己。", nil, nil, "water flask" }, { "喝光，我好再倒。", nil, nil, "water flask" }, { "敬这两条腿，敬走过的路。" }, { "敬说话算数的好汉！" },
    { "敬屋顶、炉火和酒桶！", "inn", nil, "hush" }, { "明天的事，明天再愁。" }, { "愿咱的嗓子永远不干！", nil, nil, "hush" }, { "惹过咱们的混蛋，祝他们倒霉！", nil, nil, "water flask" },
    { "一口解渴，两口解乏。" }, { "谁先趴下算谁输。", "inn" }, { "你不喝，我可替你喝了。" },
    { "趁还有口气，喝！", nil, "selfundead", "hush" },
} },
battle = {
acts = {
    { "在{target}身旁把指节捏得咔咔响", nil, nil, "hand hush" }, { "拿胳膊肘捅了捅{target}", nil, "mounted outofreach", "body contact", weak = true },
    { "抄起家伙挡在{target}前头", "weapon", "mounted", "hand body" },
    { "打手势让{target}跟在后面", nil, "seasoned", "hand alone" }, { "朝敌人那边努努嘴提醒{target}", nil, nil, "head face" },
    { "咬紧牙朝{target}一点头", nil, nil, "face eyes" }, { "跟{target}对了对拳头", nil, "mounted outofreach", "hand contact" },
},
manners = {
    { "紧了紧腰带，", "belt", nil, "hand alone" }, { "活动着肩膀", nil, nil, "body alone" }, { "斗志昂扬地笑着", nil, nil, "face alone" },
    { "两眼死盯着敌人，", nil, nil, "eyes alone" },
},
speech = {
    { "给他们点颜色瞧瞧！", nil, nil, "hush" }, { "怕就躲我后头。", nil, "seasoned warrior" }, { "先揍了再说。" }, { "最大的那个归我。" },
    { "别挡我的道就行。" }, { "我要是趴下了，拉我一把。" }, { "准备好没？我可好了。" }, { "来吧，速战速决。" }, { "有架打了！" },
    { "比这凶险的我也见过。" }, { "你只管放法术，剩下的归我。", "mage", nil, nil, w = 2 }, { "万一不妙，可得把我捞回来啊。", "healer", nil, nil, w = 2 },
    { "你我两个打头阵。", "warrior", nil, nil, w = 2 }, { "我跟你那宠物先上。", "hunter", w = 2 }, { "我引开他们，你捅后腰。", "rogue", nil, nil, w = 2 },
    { "管好你那恶魔，别咬着我。", "warlock", nil, nil, w = 2 }, { "变头大熊，吓破他们的胆。", "druid", nil, nil, w = 2 }, { "看好了，跟着学。", "younger", nil, nil, w = 2 },
    { "你走前头，让我开开眼。", "seasoned", nil, nil, w = 2 }, { "打膝盖，正合你的个头。", "gnome", "selfshort", nil, w = 2 }, { "他们的膝盖包在我身上。", "selfshort" },
    { "省点气力，待会儿再嚷嚷。" }, { "冲进去，揍完，出来。" }, { "拳头早就痒痒了。" },
    { "听我的信号。信号就是我先冲。" }, { "放心，我有计划：揍他们。" },
    { "看样子要见血了。" },
} },
victory = {
acts = {
    { "在{target}背上咚咚捶了两下", nil, "mounted outofreach", "hand contact mourning" }, 
    { "冲{target}竖起大拇指", nil, nil, "hand" }, { "喘着粗气冲{target}直乐", nil, "selfundead", "face voice alone mourning", weak = true },
    { "收起家伙朝{target}一点头", "weapon", nil, "hand head" }, { "跟{target}啪地击了一掌", nil, "mounted outofreach", "hand contact alone" },
    { "一屁股坐下冲{target}招手", nil, "mounted", "body hand alone" }, { "把水袋抛给{target}", nil, nil, "hand mug water" },
},
manners = {
    { "胡乱抹了把脑门，", nil, "selfundead", "hand alone" }, { "哈哈大笑着", nil, nil, "voice mourning alone", mute = true }, { "上气不接下气地", nil, "selfundead", "body alone" },
    { "揉着肩膀", nil, nil, "body hand alone" },
},
speech = {
    { "摆平了！", nil, nil, "hush" }, { "瞧见没？我说啥来着。" }, { "活着就成。", nil, "selfundead undead" }, { "不过如此嘛。" }, { "再来一场？" },
    { "打得漂亮，说真的。" }, { "打架就图这个痛快。" }, { "腿有点软，别往外说。", nil, "selfundead" }, { "走，喝酒去。" },
    { "刚才那一下，够劲。" }, { "看他们还敢不敢来。" }, { "伤着没？让我瞅瞅。" }, { "可算出了身汗。", nil, "selfundead" }, { "肯定我放倒的最多，不用数了。" },
    { "有你在后头，我打得放心。", "healer", nil, nil, w = 2 }, { "你那法术还真有两下子。", "mage", nil, nil, w = 2 },
    { "给你那野兽喂块肉吧。", "hunter", nil, nil, w = 2 }, { "你这身板没白长。", "warrior", nil, nil, w = 2 },
    { "谁敢小看咱们个头小？活该！", "short selfshort", nil, "hush", w = 2 }, { "没掉头跑，行啊。", "younger" }, { "跟你这样的搭伙，省心。", "seasoned" },
    { "咱们这帮人，够硬吧？", "guild", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "冲{target}重重一点头", nil, nil, "head", weak = true }, { "在{target}肩上拍了两下", nil, "mounted outofreach npc", "hand contact", weak = true },
    { "拿拳头捶捶胸口向{target}道谢", nil, nil, "hand" }, { "冲{target}抱了抱拳", nil, nil, "hand" },
    { "笨手笨脚地向{target}低了低头", nil, "mounted", "head body alone" }, { "比划着要请{target}喝一杯", nil, nil, "hand mug alone" },
    { "在{target}跟前直挠后脑勺", nil, nil, "hand alone", weak = true }, { "朝{target}敬了个礼", nil, nil, "hand", weak = true },
},
manners = {
    { "一脸不好意思地", nil, nil, "face alone" }, { "有点难为情地别开眼，", nil, nil, "eyes alone" }, 
    { "干咳两声，", nil, nil, "voice alone" },
},
speech = {
    { "谢了。" }, { "欠你个人情。" }, { "这份人情我记着，早晚还你。" }, { "你这人没得说。" }, { "肉麻话我不会说，谢了。" },
    { "多亏有你。" }, { "下回换我帮你。" }, { "客套话就免了，反正谢啦。" }, { "改天请你喝酒。", nil, nil, "mug" },
    { "没有你，可就麻烦大了。" }, { "我嘴笨，心意你懂就行。" }, { "有事喊一声，立马到。" }, { "够意思。" },
    { "买卖公道，谢了。", "merchant" }, { "这手艺，够地道！", "smith" }, { "招呼得周到，谢了啊。", "innkeeper", "selfundead" },
    { "学到真东西了，谢啦。", "trainer" }, { "有你守着，这地方踏实。", "guard" },
    { "你治伤的本事，谢多少回都不够。", "healer", w = 2 }, { "自家人就是靠得住。", "guild" },
} },
farewell = {
acts = {
    { "朝{target}胡乱挥挥手就走了", nil, "npc mounted", "hand gone", mute = true }, { "背过身冲{target}摆摆手走远了", nil, "mounted", "hand gone alone", mute = true },
    { "朝{target}一扬下巴便上路了", nil, "inn", "head gone alone", mute = true }, { "在{target}肩头拍了一下", nil, "mounted outofreach npc", "hand contact", weak = true },
    { "冲{target}点点头", nil, nil, "head", weak = true }, { "扛起行囊看了看{target}", nil, "mounted", "body eyes alone", weak = true },
    { "朝{target}扬了扬手", nil, nil, "hand", weak = true }, { "跟{target}使劲握了握手", nil, "mounted npc", "hand contact" },
    { "理着缰绳望向{target}", "mounted", nil, "hand eyes alone", weak = true, w = 2 },
},
manners = {
    { "头也不回地", nil, nil, "eyes alone", after = "gone" }, { "装作没啥舍不得的样子，", "known", nil, "face alone" }, { "吹着口哨", nil, "selfundead", "voice alone", mute = true },
    { "跺掉靴子上的泥，", "outdoors boots", "mounted selftauren selftroll", "body alone" },
},
speech = {
    { "就这样，撤了。" },
    { "有缘再碰头。" },
    { "走了。" }, { "别死了啊。", nil, "undead npc" }, { "回见。" }, { "说正经的，保重啊。", nil, nil, "face" }, 
    { "下回见面，可别缺胳膊少腿。", nil, "undead npc" }, { "先撤了，还有事。" }, { "下回喝一杯。", nil, nil, "water flask" }, { "我走啦，再磨蹭该舍不得了。", "known" }, { "当心背后。" },
    { "太久不露面，我可去找你。", "companion", "npc" }, { "走啦，看好你的货。", "merchant" }, { "走啦，炉火看好喽。", "smith" },
    { "我那张床别让给别人。", "innkeeper", nil, nil, w = 2 }, { "站岗别打瞌睡。", "guard" }, { "天黑了，你也当心点。", "night outdoors", "npc" },
    { "别冻着了。", "cold" }, { "天热，别晒坏了。", "hot" }, { "出门低头，别让角挂住门框。", "tauren inn", nil, nil, w = 2 },
} },
} }

---------------------------------------------------------------- Noble: 您

P.noble = {
acts = {
    { "向{target}郑重颔首", nil, nil, "head alone" },
    { "抚胸向{target}致意", nil, nil, "hand body" },
    { "向{target}躬身行礼", nil, "mounted", "body" },
    { "抬手向{target}致意", nil, nil, "hand" },
    { "在{target}面前端正了身姿", nil, "mounted", "body hand alone", weak = true },
    { "侧身为{target}让路并微微欠身", nil, "mounted npc", "body head alone" },
    { "以目光向{target}致意", nil, nil, "eyes alone", mute = true },
    { "低声为{target}念了一句祝福", nil, nil, "voice hush mourning", mute = true },
    { "缓步走到{target}面前", nil, "mounted", "body alone", weak = true },
    { "向{target}行了一个端正的军礼", "guard", nil, "hand", w = 2 },
    { "在鞍上向{target}欠身", "mounted", nil, "body", w = 2 },
    { "起身向{target}见礼", "inn", "mounted npc", "body alone", w = 2 },
    { "向{target}伸出右手", nil, "mounted outofreach npc", "hand contact", weak = true },
    { "为{target}拉开一把椅子", "inn", "mounted npc", "hand", weak = true, w = 2 },
    { "在{target}的柜台前停步", "counter", "mounted", "body hush", weak = true, w = 2 },
    { "脱下手套向{target}致意", "gloves", "mounted", "hand" },
    { "向{target}深深一揖", "seasoned", "mounted", "body hand" },
},
manners = {
    { "神色庄重地", nil, nil, "face alone" }, { "面带温和的笑意，", nil, "selfundead", "face alone" }, { "从容地", nil, nil, "body alone" },
    { "理了理衣襟，", nil, nil, "hand alone" }, { "目光沉静地", nil, nil, "eyes alone" }, 
    { "难掩欣喜地", "companion", nil, "face alone", w = 2 }, { "拢紧衣领，", "cold", "mounted", "hand cold alone", w = 2 },
    { "拭去额角的汗水，", "hot", "selfundead", "hand hot alone", w = 2 }, 
    { "以平和的声音说道", nil, nil, "voice", voiced = true },
    { "恭敬地问道", nil, nil, "voice", voiced = true, asks = true },
},
speech = {
    { "愿您平安顺遂。" },
    { "见到您，很是高兴。" },
    { "能与您相遇，是件幸事。", "stranger" },
    { "向您问好。" },
    { "愿您今日安好。", nil, "night" }, { "{salutation}，愿您诸事顺遂。" }, { "幸会，阁下。", "stranger" },
    { "能与您结识，是我的荣幸。", "stranger", "npc" }, { "又见面了，您一向可好？", "known" }, { "能再见到您，实在令人欣慰。", "known" },
    { "老朋友，您让我惦念许久。", "companion" }, { "您的气色很好，我也就放心了。", "companion", "undead" },
    { "愿圣光照耀您的道路。", "selfpaladin", "undead", w = 3 }, { "若有用得着我的地方，请尽管开口。" }, 
    { "请恕我冒昧打扰。" }, { "愿先祖庇佑您与您的家人。", nil, "undead" }, { "今日相逢，即是有缘。", "stranger", "night" },
    { "此地凶险，请您务必小心。", "grim", "npc", w = 2 }, { "天气寒冷，请多添件衣裳。", "cold", "undead", "cold", w = 2 },
    { "烈日当头，请爱惜身子。", "hot", "undead", "hot", w = 2 }, { "夜深了，您还未歇息吗？", "night", "npc" },
    { "清晨相逢，是个好兆头。", "morning" }, { "天色已晚，愿您早得安歇。", "evening" },
    { "久仰矮人的信义，幸会。", "dwarf stranger", "selfdwarf npc", nil, w = 2 }, { "群星在上，同胞安好。", "elf selfelf", nil, nil, w = 2 },
    { "诺莫瑞根人的巧思，我向来佩服。", "gnome", "selfgnome npc", nil, w = 2 }, { "愿大地之母看顾您。", "tauren", nil, nil, w = 2 },
    { "法师阁下，愿您学识日进。", "mage", "npc", nil, w = 2 }, { "愿您的祷言总能得到回应。", "priest", "npc", nil, w = 2 },
    { "圣光的卫士，向您致敬。", "paladin", "npc", nil, w = 2 }, { "荒野的朋友，愿林木常青。", "druid", "npc", nil, w = 2 },
    { "您初上征途便有这般胆气，难得。", "younger", "npc", w = 2 }, { "见您风采，便知身经百战。", "seasoned", "npc", nil, w = 2 },
    { "同会之人，自当守望相助。", "guild", nil, nil, w = 2 },
    { "在下{me}，幸会。", "present stranger" }, { "我是{me}，愿为您略尽绵力。", "present" }, { "请容我通报姓名：{me}。", "present" },
    { "贱名不足挂齿，您唤我{me}便好。", "present" }, { "{me}，向您问安。", "present" }, { "在下{me}，敢问阁下尊姓大名？", "present", "npc" },
    { "叨扰了，您此刻可得空？", "npc" }, { "近来可有什么消息？", "npc" }, { "有您在此，令人安心。", "npc" },
    { "愿您的营生兴旺。", "npc", "guard trainer" }, { "承蒙照应，我又来了。", "npc liked", nil, nil, w = 2 }, { "您先忙，我在此稍候便是。", "npc" },
    { "可否向您请教一事？", "npc" }, { "辛劳一日，也请保重自己。", "npc evening" },
    { "劳驾，可否赐一席歇脚之处？", "innkeeper", nil, nil, w = 2 }, { "想请您费心修整一下兵刃。", "smith", nil, nil, w = 2 },
    { "可否让我看看您的货品？", "merchant", nil, nil, w = 2 }, { "一方安宁，全赖您守护。", "guard", w = 2 },
    { "我的坐骑就托付给您了。", "stables", nil, nil, w = 2 }, { "愿得您指点一二。", "trainer", nil, nil, w = 2 },
    { "愿您今日鱼获丰足。", "fisher", nil, nil, w = 2 }, { "寄存之物，有劳您看顾。", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "上前握住{target}的双手", nil, "mounted outofreach", "hand contact" }, { "张开双臂迎向{target}", nil, "mounted", "body hand" },
    { "抚胸向{target}深深一礼", nil, "mounted", "hand body alone" }, { "含笑向{target}颔首", nil, nil, "head", weak = true },
    { "轻轻扶住{target}的肩", nil, "mounted outofreach", "hand contact hush", weak = true }, { "起身迎接{target}", "inn", "mounted", "body alone", w = 2 },
    { "翻身下鞍迎向{target}", "mounted", nil, "body", weak = true, w = 2 }, { "遥遥向{target}举手致意", nil, nil, "hand far" },
},
manners = {
    { "喜形于色地", nil, nil, "face alone" }, { "眼中含着暖意，", nil, "selfundead", "eyes alone" }, { "一时忘了礼数，", nil, nil, "face alone", after = "contact" },
    { "长舒一口气，", nil, "selfundead", "voice alone" },
},
speech = {
    { "许久不见，甚是挂念。" },
    { "您平安归来，我心甚慰。" }, { "别来无恙？" }, { "分别以来，时常念及您。" }, { "终于又见到您了。" },
    { "您不在的日子，此处冷清了许多。" }, { "愿这次能与您多叙片刻。" }, { "看到您安然无恙，再好不过。" }, { "故人重逢，实乃幸事。" },
    { "您的座位，我一直留着。", "inn" }, { "请坐下，慢慢讲与我听。", "inn", "mounted", "far" }, { "路途想必辛苦了。", nil, "npc" },
    { "矮人的情谊，历久弥坚。", "dwarf selfdwarf", nil, nil, w = 2 }, { "艾露恩让我们再度相逢。", "elf selfelf", w = 3 },
    { "圣光护佑，让您平安归来。", "selfpaladin", "undead", w = 3 }, { "您的伙伴也一切安好吧？", "hunter", nil, nil, w = 2 },
    { "今日重逢，实在是缘分。" }, { "您风采依旧。" }, { "先前的话，我们还未说完。" }, { "有您在侧，我便安心。" },
    { "但愿下次分别，不会这么久。" },
} },
toast = {
acts = {
    { "向{target}举杯致敬", nil, nil, "hand mug" }, { "双手捧杯敬向{target}", nil, "mounted", "hand mug" },
    { "为{target}斟满一杯", "inn", "mounted", "hand mug", w = 2 }, { "与{target}轻轻碰杯", nil, nil, "hand mug hush" },
    { "起身为{target}举杯", "inn", "mounted", "body hand mug alone" }, { "将水囊递与{target}", nil, "inn", "hand mug water" },
    { "朝{target}略一举杯便饮尽", nil, nil, "hand mug voice drunk alone", mute = true }, { "遥向{target}举起酒杯", nil, nil, "hand mug" },
},
manners = {
    { "郑重其事地", nil, nil, "face alone" }, { "含笑", nil, nil, "face alone" }, { "仪态庄重地", nil, nil, "body alone" }, { "从容起立，", "inn", "mounted", "body alone" },
},
speech = {
    { "敬您的健康。", nil, "undead" }, { "敬故人，敬新知。" }, { "愿和平长存。" }, { "敬那些未能归来的人。", nil, nil, "mourning" }, { "敬您的家人与故土。", nil, "undead" },
    { "愿您前路光明。", nil, "npc" }, { "为荣誉，干杯。", nil, nil, "water flask" }, { "请满饮此杯。", nil, nil, "water flask" }, { "愿此刻长留心间。" }, { "敬今日的相聚。" },
    { "愿我们再会之时，仍能对饮。" }, { "敬守望长夜之人。" }, { "敬您的勇气。", nil, nil, "water flask" }, { "先干为敬。", nil, nil, "water flask" },
    { "敬炉火与屋檐。", "inn" }, { "饮一杯暖暖身子吧。", "cold", nil, "cold water flask", w = 2 }, { "请饮一口解解暑气。", "hot", "inn", "hot", w = 2 },
    { "敬矮人的好酒与好汉。", "dwarf", nil, "water", w = 2 }, { "敬群星与林海。", "elf", nil, nil, w = 2 }, { "敬大地之母的恩赐。", "tauren", nil, nil, w = 2 },
    { "为圣光干杯。", "paladin selfpaladin", nil, "water flask", w = 3 }, { "敬我们共守的旗帜。", "guild", nil, nil, w = 2 },
    { "敬后起之秀。", "younger" }, { "敬您多年的功勋。", "seasoned" },
} },
battle = {
acts = {
    { "举起兵器向{target}致意", "weapon", nil, "hand" }, { "与{target}并肩而立", nil, "mounted", "body alone" }, { "向{target}沉着地颔首", nil, nil, "head alone" },
    { "紧握{target}的手", nil, "mounted outofreach", "hand contact" }, { "抚胸向{target}郑重行礼", nil, nil, "hand", weak = true },
    { "上前一步护在{target}身侧", nil, "mounted", "body" }, { "低声为{target}祈福", nil, nil, "voice hush mourning", mute = true },
    { "与{target}对视片刻", nil, nil, "eyes", weak = true },
},
manners = {
    { "神情凛然地", nil, nil, "face alone" }, { "深吸一口气，", nil, "selfundead", "voice alone" }, { "按住兵器，", "weapon", nil, "hand alone" }, { "目视前方，", nil, nil, "eyes alone" },
},
speech = {
    { "愿与您共进退。" }, { "请多加小心。" }, { "为了荣誉！", nil, nil, "hush" }, { "我必护您周全。" }, { "愿胜利属于我们。" },
    { "进退之间，听凭您吩咐。" }, { "无论胜败，与您并肩是我之幸。" }, { "切勿轻敌。" }, { "勇气与您同在。" }, { "请随我来。", nil, "seasoned" },
    { "今日之战，当无愧于先人。" }, { "稳住阵脚，切莫冒进。" }, { "您的后背，交给我便是。" },
    { "愿圣光护佑我们。", "selfpaladin", nil, nil, w = 3 }, { "法师阁下，请在后方施法。", "mage", nil, nil, w = 2 },
    { "我的性命，就托付给您了。", "healer", w = 2 }, { "勇士，请与我同为前锋。", "warrior", nil, nil, w = 2 },
    { "请让您的伙伴守住侧翼。", "hunter", w = 2 }, { "潜行之事，仰仗您了。", "rogue", nil, nil, w = 2 },
    { "别离我太远，一切有我。", "younger" }, { "能与您这样的老兵同阵，幸甚。", "seasoned" }, { "为了我们的旗帜！", "guild", nil, "hush", w = 2 },
} },
victory = {
acts = {
    { "收起兵器向{target}行礼", "weapon", nil, "hand" }, { "抚胸向{target}致敬", nil, nil, "hand body" }, { "向{target}颔首", nil, nil, "head mourning" },
    { "上前与{target}握手相庆", nil, "mounted outofreach", "hand contact mourning" }, { "气息未平便向{target}欠身", nil, "mounted selfundead", "body voice alone", weak = true },
    { "以赞许的目光看向{target}", nil, nil, "eyes alone" }, { "将水囊递给{target}", nil, nil, "hand mug water" }, { "为{target}掸去肩上尘土", nil, "mounted outofreach npc", "hand contact", weak = true },
},
manners = {
    { "如释重负地", nil, nil, "face alone" }, { "拭去额头的汗水，", nil, "selfundead", "hand alone" }, { "面露欣慰之色，", nil, nil, "face alone mourning" }, { "稍稍平复气息，", nil, "selfundead", "body voice alone" },
},
speech = {
    { "打得漂亮，阁下。" }, { "胜利属于我们。" }, { "您没有受伤吧？" }, { "全赖您鼎力相助。" }, { "您的身手令人钦佩。" },
    { "总算平安过了这一关。" }, { "愿逝者安息。", nil, nil, "mourning" }, { "此战之后，当好生歇息。" }, { "与您并肩，实乃快事。" }, { "这份荣耀，有您一半。" },
    { "您临危不乱，难得。" }, { "且容我喘口气。", nil, "selfundead" }, { "愿此后再无兵戈。" }, { "这一仗，值得铭记。" },
    { "圣光护佑，我们安然无恙。", "selfpaladin", "undead", w = 3 }, { "您的法术精妙绝伦。", "mage", nil, nil, w = 2 },
    { "多蒙您妙手回护。", "healer", nil, nil, w = 2 }, { "您的锋芒，锐不可当。", "warrior", nil, nil, w = 2 },
    { "临阵如此镇定，可嘉。", "younger" }, { "果然是百战之身。", "seasoned" }, { "今日一战，无愧于我们的旗帜。", "guild", w = 2 },
} },
thanks = {
acts = {
    { "向{target}躬身致谢", nil, "mounted", "body" }, { "抚胸向{target}道谢", nil, nil, "hand body" }, { "向{target}颔首称谢", nil, nil, "head" },
    { "郑重地向{target}抱拳", nil, nil, "hand alone" }, { "双手握住{target}的手", nil, "mounted outofreach npc", "hand contact", weak = true },
    { "以感念的目光望着{target}", nil, nil, "eyes alone", weak = true }, { "在鞍上向{target}欠身称谢", "mounted", nil, "body", w = 2 },
    { "向{target}深施一礼", nil, "mounted", "body hand" },
},
manners = {
    { "诚挚地", nil, nil, "face alone" }, { "神情恳切地", nil, nil, "face alone" }, { "心头一暖，", nil, "selfundead", "voice alone" }, { "不无动容地", nil, nil, "face alone" },
},
speech = {
    { "此番相助，永生难忘。" },
    { "您的恩情，我铭记在心。" }, { "承蒙援手，感激不尽。" }, { "此情我必当回报。" }, { "您费心了。" },
    { "若非有您，后果不堪设想。" }, { "高义如此，令人敬佩。" }, { "请接受我的敬意。" }, { "言语难表谢意。" }, { "日后但有差遣，绝不推辞。" },
    { "您的善意，我不会忘。" }, { "有劳阁下。" }, { "得您相助，是我之幸。" },
    { "愿圣光回报您的善举。", "selfpaladin", "undead", w = 3 }, { "多谢款待。", "innkeeper" }, { "好手艺，多谢您。", "smith" },
    { "有劳您招呼，多谢。", "merchant" }, { "多谢指点，受益良多。", "trainer" }, { "您守护辛劳，感念于心。", "guard" },
    { "多谢您悉心照看。", "stables" }, { "您医者仁心，感激不尽。", "healer", nil, nil, w = 2 }, { "同会之谊，尽在不言中。", "guild" },
} },
farewell = {
acts = {
    { "向{target}躬身作别", nil, "mounted", "body" }, { "抬手向{target}道别", nil, nil, "hand" }, { "向{target}颔首告辞", nil, nil, "head" },
    { "抚胸向{target}辞行", nil, nil, "hand body" }, { "与{target}郑重握别", nil, "mounted outofreach npc", "hand contact" },
    { "向{target}行礼后转身离去", nil, "mounted", "body gone alone", mute = true }, { "拨转坐骑回望{target}一眼", "mounted", nil, "eyes body", weak = true, w = 2 },
},
manners = {
    { "略带不舍地", "known", nil, "face alone" }, { "整了整行装，", nil, nil, "hand alone" }, { "礼数周全地", nil, nil, "body alone" }, { "目光温和地", nil, nil, "eyes alone" },
},
speech = {
    { "愿您安好，改日再叙。" },
    { "容我就此告退。" },
    { "有缘自会重逢。" },
    { "愿您诸事顺意。" },
    { "后会有期。" }, { "恕我先走一步。" }, { "请多保重。" }, { "愿群星指引您。", "elf" },
    { "期待与您再会。" }, { "就此别过，勿念。" }, { "代我向您的家人问安。", nil, "npc undead" }, 
    { "时候不早，我该动身了。" }, { "今日一叙，受益匪浅。", "known" }, { "愿圣光与您同在。", "selfpaladin", "undead", w = 3 },
    { "愿大地之母与您同行。", "tauren", nil, nil, w = 2 }, { "夜色已深，您也多加小心。", "night outdoors", "npc" }, { "天寒，请多添衣。", "cold", "undead" },
    { "愿您生意兴隆。", "merchant" }, { "有劳您继续守望。", "guard" }, { "改日再来叨扰。", "innkeeper" }, { "愿炉火长明。", "smith" },
} },
} }

---------------------------------------------------------------- Mysterious: 你

P.mysterious = {
acts = {
    { "朝{target}极轻地点了点头", nil, nil, "head alone" },
    { "竖起一指抵在唇边看向{target}", nil, nil, "hand hush" },
    { "注视着{target}", nil, nil, "eyes alone hush", weak = true },
    { "朝{target}两指轻轻一抬", nil, "present", "hand" },
    { "在{target}身旁悄然停步", nil, "mounted", "body hush alone", weak = true },
    { "用只有{target}听得见的气声问好", nil, nil, "voice hush", mute = true },
    { "向{target}递去一个意味深长的眼神", nil, nil, "eyes hush", mute = true },
    { "悄然出现在{target}身侧", nil, "mounted npc inn", "body hush alone", weak = true },
    { "指尖轻敲桌面向{target}示意", "inn", "mounted npc", "hand", w = 2 },
    { "勒住坐骑从高处端详{target}", "mounted", nil, "eyes body", weak = true, w = 2 },
    { "从阴影里向{target}欠了欠身", "night", "mounted", "body alone hush", w = 2 },
    { "用指节在{target}的柜台上轻轻一叩", "counter", "mounted", "hand hush", weak = true, w = 2 },
    { "侧过头打量着{target}", "stranger", nil, "head eyes alone", weak = true },
    { "朝{target}意味深长地点头", "known", nil, "head face alone" },
    { "朝{target}微微抬了抬手", nil, nil, "hand hush" },
    { "倚着墙朝{target}抬起眼皮", "city", "mounted", "eyes body alone" },
    { "半掩着脸向{target}致意", nil, nil, "face alone" },
},
manners = {
    { "不动声色地", nil, nil, "face alone" }, { "似笑非笑地", nil, nil, "face alone" }, { "眼帘半垂，", nil, nil, "eyes alone" },
    { "先环顾了一圈，", nil, nil, "eyes head alone" }, { "拢了拢斗篷，", "cloak", nil, "hand alone" }, { "悄无声息地", nil, "mounted", "body alone hush" },
    { "仿佛早有预料似的，", "known", nil, "face alone" }, { "呵出一缕白雾，", "cold", "selfundead", "cold voice alone", w = 2 },
    { "压低帽檐避开烈日，", "hot headgear", nil, "hand hot head alone", w = 2 }, { "借着夜色", "night outdoors", nil, "body alone", w = 2 },
    { "压低声音道", nil, nil, "voice hush", voiced = true, quiet = true },
    { "沉默良久，才开口道", nil, nil, "voice", voiced = true, quiet = true },
},
speech = {
    { "有缘。" },
    { "有意思。" },
    { "你好像在找什么。", nil, "npc" },
    { "看来，该遇上的总会遇上。", nil, "npc" },
    { "又是一个巧合，对吧？", nil, "npc" },
    { "这一面，不会是偶然。" }, { "{salutation}。或者说，但愿如此。" }, { "你来得正是时候。" },
    { "你的影子，比你先到一步。", "stranger", "npc night" }, { "陌生的面孔，熟悉的气息。", "stranger", "npc" },
    { "别问我怎么认得你。", "stranger", "npc" }, { "果然又是你。", "known", "npc" }, { "放心，我没向任何人提起过你。", "known", "npc" },
    { "朋友不必多言，一眼就够了。", "companion" }, { "我正想着你呢。", "companion" },
    { "有些路，只有走上去才看得见。" }, { "小心你身后。也小心身前。" }, { "今天的风，带着话来。", "outdoors" },
    { "隔墙有耳，说话轻些。", "inn" }, { "这座城里，秘密比人还多。", "city" },
    { "这片土地记得太多事情。", "grim", nil, nil, w = 2 }, { "寒意之中，藏着别的东西。", "cold", nil, "cold", w = 2 },
    { "热浪里看见的，未必是真的。", "hot", nil, "hot", w = 2 }, { "夜里出门的人，都有缘由。", "night", nil, nil, w = 2 },
    { "清晨的梦最准。你梦见了什么？", "morning", "undead" }, { "黄昏是交换秘密的好时候。", "evening" },
    { "矮人的酒量深，心事更深。", "dwarf", "selfdwarf npc", "water", w = 2 }, { "小个子往往看得最清楚。", "short", "selfshort npc", nil, w = 2 },
    { "千年的记性，记得住我吗？", "elf", "selfelf npc", nil, w = 2 }, { "你的蹄声，大地听得很清。", "tauren", w = 2 },
    { "法术会留下气味。我闻到了。", "mage", nil, nil, w = 2 }, { "你身边那位，一直在听。", "warlock", nil, nil, w = 2 },
    { "你的脚步很轻，可惜还不够。", "rogue", "npc", nil, w = 2 }, { "你祈祷时，有人回答过吗？", "priest", nil, nil, w = 2 },
    { "你的路才刚开头，慢些走。", "younger", "npc", nil, w = 2 }, { "你见过的东西，都写在眼睛里。", "seasoned", "npc", nil, w = 2 },
    { "同一面旗下，不同的秘密。", "guild", nil, nil, w = 2 },
    { "{me}。记不记得住，随你。", "present" }, { "叫我{me}。至少今天是。", "present" }, { "有人唤我{me}，有人不敢唤。", "present" },
    { "{me}。其余的，以后再说。", "present" }, { "这个名字只说一次：{me}。", "present" }, { "{me}。你的名字，我或许已经知道。", "present", "npc" },
    { "听说了什么不该听的吗？", "npc" }, { "不忙的话，有件小事请教。", "npc" }, { "你什么都没看见，对吧？", "npc" },
    { "老地方，老规矩。", "npc liked", nil, nil, w = 2 }, { "忙你的，我只是看看。", "npc" }, { "有些话，只能慢慢说。", "npc" },
    { "你的消息总是很灵通。", "npc liked" }, { "这里……安静得有些过头。", "npc" },
    { "一个角落的位子，背靠墙。", "innkeeper", nil, nil, w = 2 }, { "这把刀，别问它的来历。", "smith", nil, nil, w = 2 },
    { "摆在外面的，想必不是全部吧？", "merchant", nil, nil, w = 2 }, { "昨夜没什么动静吗？当真？", "guard", nil, nil, w = 2 },
    { "牲口最清楚谁是坏人。", "stables", nil, nil, w = 2 }, { "教我那些书上没有的。", "trainer", nil, nil, w = 2 },
    { "水底下的事，你知道得最多。", "fisher", nil, nil, w = 2 }, { "我的东西，没人打听过吧？", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "朝{target}露出难得一见的笑意", nil, nil, "face" }, { "用力握了握{target}的手臂", nil, "mounted outofreach", "hand contact" },
    { "像早有预料般朝{target}点头", nil, nil, "head alone", weak = true }, { "为{target}挪出身旁的位子", "inn", "mounted", "body", w = 2 },
    { "两指轻点眉心向{target}致意", nil, nil, "hand" }, { "凝视着{target}", nil, nil, "eyes alone hush", weak = true },
    { "悄然走到{target}身旁", nil, "mounted", "body hush alone", weak = true }, 
},
manners = {
    { "眼底闪过一丝暖意，", nil, "selfundead", "eyes alone" }, { "嘴角微扬，", nil, nil, "face alone" }, { "毫不意外地", nil, nil, "face alone" }, { "轻轻叹了口气，", nil, "selfundead", "voice alone" },
},
speech = {
    { "你终究回来了。" }, { "我就知道你会回来。" }, { "别来无恙。" }, { "这些日子，我一直在打听你的消息。" }, { "你的脚步声，我认得。" },
    { "绕了一圈，我们又碰上了。" }, { "你变了一点。只有一点。" }, { "有件事，我一直等着告诉你。" }, { "活着回来就好。别的不问。", nil, "undead" },
    { "有些人走了就不回来。你不是。" }, { "影子拉长了几回，你才露面。" }, { "你欠我一个故事。" }, { "坐近些，有话要说。", "inn", "mounted", "far" },
    { "星象没有说错。", "night" }, { "你的老伙计还认得我吗？", "hunter", nil, nil, w = 2 }, { "你那仆从看我的眼神没变。", "warlock", nil, nil, w = 2 },
    { "艾露恩没有忘记我们。", "elf selfelf", nil, nil, w = 3 }, { "矮人有句老话：好友如矿脉。", "dwarf selfdwarf", w = 2 },
    { "你不在时，这里发生了些事。" }, { "有人打听过你。我什么都没说。" }, { "缘分这东西，比锁链结实。" }, { "先别说话，让我看看你。" },
} },
toast = {
acts = {
    { "朝{target}缓缓举了举杯", nil, nil, "hand mug alone" }, { "把一杯酒推向{target}", "inn", "mounted", "hand mug", w = 2 },
    { "以杯沿轻触{target}的酒杯", nil, nil, "hand mug alone" }, { "举杯时越过杯沿望着{target}", nil, nil, "hand mug eyes alone" },
    { "将一只旧酒壶递给{target}", nil, nil, "hand mug flask" }, { "朝{target}一举杯便独自饮尽", nil, nil, "hand mug voice drunk alone", mute = true },
    { "一言不发地为{target}斟酒", nil, "mounted", "hand mug voice alone", mute = true }, { "冲着{target}转了转手中的杯子", nil, nil, "hand mug alone" },
},
manners = {
    { "似笑非笑地", nil, nil, "face alone" }, { "慢条斯理地", nil, nil, "body alone" }, { "先嗅了嗅酒味，", nil, nil, "face alone" }, { "扫了一眼四周，", nil, nil, "eyes alone" },
},
speech = {
    { "敬那些说不出口的事。" }, { "喝吧，没下毒。这回没有。" }, { "敬缺席的人。", nil, nil, "mourning" }, { "敬秘密，愿它们睡得安稳。" }, { "酒过三巡，真话自来。", nil, nil, "water" },
    { "敬下一次转机。" }, { "敬那些看着我们的眼睛。" }, { "只喝一杯。多了嘴会松。", nil, nil, "water flask" }, { "敬活下来的理由。" }, { "敬过去，它还没过去。" },
    { "敬不必多问的交情。" }, { "愿杯底没有别的东西。", nil, nil, "water flask" }, { "敬月色。", "night" }, { "敬隔墙的耳朵。", "inn" },
    { "这一口，驱寒也驱鬼。", "cold", "undead selfundead", "cold", w = 2 }, { "热天的酒，醉得快。", "hot", nil, "hot water", w = 2 },
    { "敬旗帜背后的无名者。", "guild", nil, nil, w = 2 }, { "敬地底深处沉睡的东西。", "dwarf selfdwarf", nil, nil, w = 3 },
    { "别让你的戏法碰我的杯子。", "mage", nil, "water flask", w = 2 }, { "敬你还不知道的事。", "younger" }, { "敬你宁愿忘掉的事。", "seasoned" },
    { "敬今晚，明天难说。", "evening" }, { "你先喝。我看着。" },
} },
battle = {
acts = {
    { "朝{target}比了个噤声的手势", nil, nil, "hand hush" }, { "在{target}身侧稳稳站定", nil, "mounted", "body" },
    { "朝{target}缓缓点头", nil, nil, "head" }, { "在{target}臂上画了个记号", nil, "mounted outofreach", "hand contact" },
    { "以眼神向{target}指明方向", nil, nil, "eyes alone hush", mute = true }, { "用古语低声为{target}祈愿", nil, nil, "voice hush", mute = true },
    { "握紧兵器朝{target}一点头", "weapon", nil, "hand eyes", weak = true }, 
},
manners = {
    { "神色难辨地", nil, nil, "face alone" }, { "侧耳倾听片刻，", nil, nil, "head alone" }, { "屏住气息，", nil, "selfundead", "voice alone" }, { "盯着暗处，", nil, nil, "eyes alone" },
},
speech = {
    { "影子站在我们这边。" }, { "别出声，先看。" }, { "今天不是你的死期。", nil, "undead" }, { "总有人会倒下。但愿不是我们。" }, { "等他们先露破绽。" },
    { "记住退路。" }, { "风向变了，是时候了。", nil, "inn" }, { "这一幕我见过。结局不坏。" }, { "恐惧也有气味。别让他们闻到。" }, { "动手要快，忘掉要更快。" },
    { "你看前面，我看其余的。" }, { "若我消失了，不必找。" }, { "命数未定，还有得打。" },
    { "你的法术，留到他们得意时。", "mage", nil, nil, w = 2 }, { "生死之间的门，你替我看着。", "healer", nil, nil, w = 2 },
    { "走前面吧，你这堵铁墙。", "warrior", nil, nil, w = 2 }, { "从他们看不见的那一侧下手。", "rogue", nil, nil, w = 2 },
    { "让你的野兽安静些。", "hunter", w = 2 }, { "叫你的仆从出来吧，我不多问。", "warlock", w = 2 },
    { "踩着我的脚印走。", "younger" }, { "你经验老到，你带路。", "seasoned" }, { "夜色是最好的盔甲。", "night" },
} },
victory = {
acts = {
    { "朝{target}微微颔首", nil, nil, "head" }, { "收起兵器后望向{target}", "weapon", nil, "hand eyes alone", weak = true },
    { "抬指朝{target}虚虚一点", nil, nil, "hand" }, { "扶了{target}一把", nil, "mounted outofreach", "hand contact", weak = true },
    { "向{target}投去赞许的一瞥", nil, nil, "eyes" }, { "把一小瓶清水递给{target}", nil, nil, "hand mug water" },
    { "朝{target}行了个古怪的礼", nil, nil, "hand body" },
},
manners = {
    { "气息丝毫不乱地", nil, "selfundead", "voice alone" }, { "若无其事地", nil, nil, "face alone" }, { "环顾了一圈，", nil, nil, "eyes head alone" }, { "擦净兵器，", "weapon", nil, "hand alone" },
},
speech = {
    { "结束了。暂时而已。" }, { "不出所料。" }, { "你比看上去厉害。" }, { "刚才那一下，不是运气吧？" }, { "死神今天空手而归。" },
    { "别回头看。走。" }, { "有些东西倒下了，有些醒了。" }, { "这事最好不要张扬。" }, { "你的血还是热的。很好。", nil, "undead" }, { "胜负早有定数，我们只是走个过场。" },
    { "又欠了命运一回。" }, { "记住这份安静，它不长久。" }, { "留神，影子还在动。" }, { "干得利落。" },
    { "你的手在暗处也稳。", "rogue", nil, nil, w = 2 }, { "是你把我拉回了这一边。", "healer", nil, nil, w = 2 },
    { "你的本事，藏得够深。", "mage", w = 2 }, { "你的野兽好像闻到了什么。", "hunter", w = 2 },
    { "刚才的滋味，你不会忘的。", "younger" }, { "关于你的传闻，一点不夸张。", "seasoned" }, { "同旗之下，自有默契。", "guild", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "向{target}躬了躬身", nil, "mounted", "body" }, { "以两指轻触眉梢向{target}致谢", nil, nil, "hand alone" },
    { "向{target}缓缓颔首", nil, nil, "head" }, { "朝{target}做了个古怪的手势致谢", nil, nil, "hand" },
    { "深深看了{target}一眼", nil, nil, "eyes hush", weak = true }, { "用口型向{target}道了声谢", nil, nil, "voice hush", mute = true },
    { "抚胸向{target}致谢", nil, nil, "hand body" }, { "朝{target}露出一丝感念的神色", nil, nil, "face alone" },
},
manners = {
    { "不露声色地", nil, nil, "face alone" }, { "垂下眼帘，", nil, nil, "eyes alone" }, { "迟疑了一瞬，", nil, nil, "body alone" }, { "难得认真地", nil, nil, "face alone" },
},
speech = {
    { "这份情，我默默记下了。" }, { "总有一天，你会收到回礼。" }, { "谢了。别声张。" }, { "你帮的忙，比你以为的大。" }, { "欠债的滋味，我不常尝。" },
    { "善意很少见。我分得清。" }, { "哪天夜里你缺人手，我会到。" }, { "你什么都没问。很好。" }, { "命运会替我还这份情。" },
    { "多谢。这话我不轻易出口。" }, { "你本可以袖手旁观。" }, { "我们两清的日子，还远。" },
    { "这手艺里藏着耐心。", "smith" }, { "货真价实，难得。", "merchant" }, { "这里的灯火，让人安心。", "innkeeper" },
    { "受教了。书上可没有这些。", "trainer" }, { "有你盯着，夜里睡得着。", "guard", "selfundead" },
    { "会治伤的人，值得记在心里。", "healer", nil, nil, w = 2 }, { "矮人记恩，比记仇还久。", "dwarf selfdwarf", nil, nil, w = 2 },
    { "圣光看得见你的善举。", "selfpaladin", "undead" }, { "同一面旗，不必言谢。可还是谢了。", "guild" },
} },
farewell = {
acts = {
    { "朝{target}点过头便拐进小巷", "city", "mounted", "head gone alone", mute = true }, { "向{target}一抬手便转身走远", nil, "mounted", "hand gone alone", mute = true },
    { "朝{target}抬了抬两指作别", nil, nil, "hand", weak = true },
    { "拉低兜帽向{target}告辞", "hood", nil, "hand head hush", weak = true }, { "向{target}颔首作别", nil, nil, "head" },
    { "在{target}肩上轻轻一触", nil, "mounted outofreach npc", "hand contact hush" }, { "深深望了{target}一眼作别", nil, nil, "eyes alone", weak = true },
    { "朝{target}欠了欠身便隐入阴影", "night", "mounted", "body gone alone hush", mute = true, w = 2 }, 
},
manners = {
    { "一如来时般安静，", nil, nil, "body alone" }, { "若有所思地", nil, nil, "face alone" }, { "拢紧斗篷，", "cloak", nil, "hand alone" }, { "意味深长地", nil, nil, "face alone" },
},
speech = {
    { "再会。不会太久。" }, { "就当没见过我。" }, { "下次见面，或许换个名字。" }, { "保重。有人在看。", nil, "npc" },
    { "路口左边那条，别走。", "outdoors", "npc" }, { "我该消失了。" }, { "愿影子护着你。" }, { "今天的话，出口即忘。" }, { "风会把消息带给我。" },
    { "后会有期，若命运应允。" }, { "别相信太早到来的好运。" }, { "夜里锁好门。", "inn" },
    { "愿艾露恩照看你的脚步。", "elf selfelf", nil, nil, w = 3 }, { "寒夜长，别睡在外头。", "cold night", "npc" },
    { "货色留好，我还会来。", "merchant" }, { "守好这地方。眼下尤其。", "guard" }, { "账上别写我的名字。", "innkeeper" },
    { "炉火别熄，我还会来的。", "smith" },
} },
} }

---------------------------------------------------------------- Jovial: 你

P.jovial = {
acts = {
    { "冲{target}使劲挥了挥手", nil, "present", "hand" },
    { "笑眯眯地朝{target}点头", nil, nil, "head face alone voice" },
    { "朝{target}夸张地鞠了一躬", nil, "mounted", "body alone" },
    { "乐呵呵地向{target}问好", nil, nil, "voice alone", mute = true },
    { "蹦到{target}跟前", "short selfshort", "mounted selfundead selftauren", "body", weak = true, w = 2 },
    { "凑到{target}身边", nil, "mounted", "body", weak = true },
    { "冲{target}眨了眨眼", nil, "stranger", "eyes" },
    { "作势向{target}脱帽行礼", nil, "present", "hand alone" },
    { "朝{target}挥舞着双手", nil, "present", "hand alone" },
    { "冲{target}竖起大拇指", "known", "npc", "hand", weak = true },
    { "拍了拍身旁的空位招呼{target}", "inn", "mounted npc", "hand", w = 2 },
    { "在鞍上歪着身子冲{target}招手", "mounted", nil, "hand body alone", w = 2 },
    { "往{target}的柜台上一趴", "counter", "mounted", "body", weak = true, w = 2 },
    { "朝{target}伸出右手", nil, "mounted outofreach npc", "hand contact", weak = true },
    { "踮起脚尖朝{target}张望", "selfshort tall", "mounted", "body eyes", weak = true, w = 2 },
    { "拿胳膊肘轻轻碰了碰{target}", "companion", "mounted outofreach", "body contact hush", weak = true },
    { "朝{target}打了个响指", nil, nil, "hand" },
    { "笑着向{target}行了个歪歪扭扭的礼", nil, nil, "hand body face alone voice" },
},
manners = {
    { "眉开眼笑地", nil, nil, "face alone" }, { "一脸灿烂地", nil, nil, "face alone" }, { "哼着小曲", nil, nil, "voice alone", mute = true },
    { "晃着脑袋", nil, nil, "head alone" }, { "拍拍肚皮，", nil, "selfundead", "hand alone" }, { "脚步轻快地", nil, "mounted selfundead selftauren", "body alone" },
    { "乐得合不拢嘴，", "companion", nil, "face alone", w = 2 }, { "缩着脖子直跺脚，", "cold", "mounted selfundead", "body cold alone", w = 2 },
    { "拿手当扇子扇着风，", "hot", "selfundead", "hand hot alone contact", w = 2 }, { "打着哈欠", "morning", "selfundead", "voice alone hand", w = 2 },
    { "笑呵呵地说道", nil, nil, "voice", voiced = true },
    { "清了清嗓子，煞有介事地道", nil, nil, "voice", voiced = true },
},
speech = {
    { "来来来，打个招呼！" },
    { "嘿，你好呀！" },
    { "嘿，今儿个心情好得很！", nil, "noble" },
    { "嘿嘿，逮到一个能聊天的！" },
    { "嘿！看你顺眼，打个招呼。", "stranger" },
    { "哟，碰上就是缘分！", "stranger" },
    { "{salutation}！吃了没？", nil, "selfundead" }, { "嗨！今儿个可让我逮着你了。" },
    { "新面孔！我最喜欢新面孔了。", "stranger", "npc" }, { "你看着像个有故事的人。", "stranger", "npc" },
    { "又碰上啦，你是不是跟着我？", "known", "npc" }, { "是你啊！气色好得很嘛。", "known", "undead" }, { "我是不是还欠你点什么？忘了最好。", "known", "npc" },
    { "我最想见的人来了！", "companion", nil, "hush" }, { "快来快来，想死你了。", "companion" },
    { "路上遇见人，总比遇见狼强。", "outdoors", "npc companion" }, { "我正闲得数石子呢。", "outdoors", "npc" },
    { "这地方阴森森的，搭个伴吧？", "grim", "npc", nil, w = 2 }, { "冻得我舌头都打结了！", "cold", "selfundead", "cold hush", w = 2 },
    { "再热下去，我就熟了。", "hot", "selfundead", "hot", w = 2 }, { "这么晚还不睡？跟我一样！", "night", "npc", "hush", w = 2 },
    { "起这么早，是床咬你了吗？", "morning", "npc" }, { "天快黑了，肚子先知道了。", "evening", "selfundead" },
    { "这儿的酒不错，我替你试过了。", "inn", "npc", "water" }, { "进城了！钱袋要遭殃喽。", "city", "npc" },
    { "矮人！想必知道哪儿有好酒？", "dwarf", "selfdwarf npc", "water", w = 2 }, { "侏儒朋友，今天炸了几回？", "gnome", "selfgnome npc", nil, w = 2 },
    { "精灵朋友！有啥老故事，给讲一段？", "elf", "selfelf npc", nil, w = 2 }, { "你这身量，真适合遮太阳！", "tauren", "selftauren npc night inn", "hush", w = 2 },
    { "法师！变块面包来尝尝？", "mage", "npc", nil, w = 2 }, { "好乖的野兽！它不吃我吧？", "hunter", "npc", nil, w = 2 },
    { "等我先摸摸钱袋，再跟你握手。", "rogue", "npc", "contact", w = 2 }, { "有你在，我可以放心摔跤了。", "healer", "npc", nil, w = 2 },
    { "新朋友，跟着我，包你迷路！", "younger short", "npc selfshort", "hush" }, { "新手吧？别怕，我也常犯傻。", "younger", "npc", nil, w = 2 },
    { "哇，大行家！收不收徒弟？", "seasoned", "npc", nil, w = 2 }, { "一家人！今天谁请客？", "guild", nil, nil, w = 2 },
    { "我是{me}，很好记吧？", "present" }, { "在下{me}，迷路的本事一流。", "present" }, { "叫我{me}，叫别的我不应。", "present" },
    { "{me}！不是吹的，好人一个。", "present" }, { "{me}，幸会幸会！", "present stranger", nil, "hush" }, { "我叫{me}，你呢？快说快说。", "present", "npc selftauren" },
    { "生意兴隆啊！", "npc", "guard trainer", "hush" }, { "有什么好听的闲话没有？", "npc" }, { "忙着呢？那我只打扰一下下。", "npc" },
    { "你最惦记的人回来啦！", "npc liked", nil, "hush", w = 2 }, { "今天也精神得很嘛。", "npc", "undead" }, { "我来看看你还认不认得我。", "npc liked" },
    { "问个事，保证不是借钱。", "npc" }, { "别太拼啦，偶尔也喘口气。", "npc" },
    { "最好的那桶酒，藏哪儿了？", "innkeeper", nil, "water", w = 2 }, 
    { "我只看不买。好吧，看情况。", "merchant", nil, nil, w = 2 }, { "别盯着我，我今天很乖。", "guard", nil, nil, w = 2 },
    { "我那宝贝坐骑想我了没？", "stables", w = 2 }, { "老师，我这回真练过了！", "trainer", nil, "hush", w = 2 },
    { "钓到什么了？靴子也算。", "fisher", nil, nil, w = 2 }, { "我的钱生利息了没有？", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "一下子扑过去抱住{target}", nil, "mounted outofreach", "hand contact body alone" }, { "冲{target}又蹦又招手", nil, "mounted selfundead selftauren selforc", "body hand mourning" },
    { "张开胳膊迎向{target}", nil, "mounted", "hand", weak = true }, { "乐得直喊{target}的名字", nil, nil, "voice face alone", mute = true },
    { "跟{target}击了个掌", nil, "mounted outofreach", "hand contact" }, { "乐颠颠地打量着{target}", nil, "mounted", "body eyes alone", weak = true },
    { "给{target}拉开一把椅子", "inn", "mounted", "hand", w = 2 }, { "朝{target}笑得见牙不见眼", nil, "selfundead", "face voice" }, { "冲{target}高高挥起了手", nil, nil, "hand far" },
},
manners = {
    { "喜出望外地", nil, nil, "face alone" }, { "笑得肩膀直抖，", nil, nil, "body alone" }, { "吹着不成调的口哨，", nil, nil, "voice alone", mute = true },
    { "揉揉眼睛，", nil, nil, "eyes alone face" },
},
speech = {
    { "哈，你可算回来了！", nil, nil, "hush" }, { "我还以为你发财跑路了！", nil, nil, "hush" }, { "想我了没？说想了。" }, { "你一回来，天都亮堂了。", nil, "night" }, { "稀客稀客！", nil, nil, "hush" },
    { "快掐我一下，真是你？" }, { "你不在，我的笑话都没人捧场。" }, { "瘦了！走，吃饭去。", nil, "undead" }, { "好久不见，你还是没我好看。" },
    { "我攒了一箩筐闲话等你呢。" }, { "来，先抱一个再说。", nil, nil, "contact far" }, { "活蹦乱跳的，太好了！", nil, "undead", "hush" }, { "坐！今天不醉不归。", "inn", "mounted", "far" },
    { "你这小不点，一点没长。", "short", "selfshort", nil, w = 2 }, { "蹲下蹲下，让我看看脸。", "tall selfshort", nil, nil, w = 2 },
    { "你家恶魔瘦了，是不是没喂它？", "warlock", w = 2 }, { "你那位野兽伙计呢？也想它了。", "hunter", w = 2 },
    { "抱归抱，手别往我兜里伸。", "rogue", nil, "far", w = 2 }, { "矮人重逢，哪有不喝的道理！", "dwarf selfdwarf", nil, "water hush", w = 3 },
    { "可把我给盼来了！", nil, nil, "hush" }, { "走到哪儿都能撞见你，好事！", nil, nil, "hush" }, { "最近又闯什么祸了？快讲。" }, { "咱俩这交情，雷打不散。" },
} },
toast = {
acts = {
    { "朝{target}高举起满满一杯", nil, nil, "hand mug full" }, { "跟{target}咣当碰了一杯", nil, nil, "hand mug" },
    { "把酒杯塞进{target}手里", nil, "mounted outofreach", "hand mug contact", weak = true }, { "给{target}满满斟了一杯", "inn", "mounted", "hand mug full", w = 2 },
    { "爬上凳子向{target}敬酒", "inn selfshort", "mounted", "body hand mug", w = 2 }, { "冲{target}扬了扬酒壶", nil, "selfelf", "hand mug mourning flask water" },
    { "为{target}一口闷了整杯", nil, nil, "hand mug voice drunk mourning", mute = true }, { "端着杯子朝{target}扭了两步", nil, "mounted selftauren", "hand mug body mourning alone" },
},
manners = {
    { "兴高采烈地", nil, nil, "face alone" }, { "泼出小半杯，", nil, nil, "body drunk full water alone" }, { "打了个嗝，", "inn", "selfundead", "voice water alone" }, { "摇头晃脑地", nil, nil, "head alone" },
},
speech = {
    { "干杯！洒了的不算。", nil, nil, "water flask" }, { "敬咱们这张嘴！", nil, nil, "hush" }, { "喝！明天头疼明天说。", nil, nil, "water" }, { "这杯敬你，下杯也敬你。", nil, nil, "water flask" },
    { "一口闷！你先来，我看着。", nil, nil, "water flask" }, { "敬好天气和坏主意。" }, { "愿酒桶永远见不着底！", nil, nil, "hush" }, { "愿咱们的钱袋鼓起来！", nil, nil, "hush" }, { "喝完这杯，还有下一杯。", nil, nil, "water flask" },
    { "敬朋友！敌人自己倒酒去。", nil, nil, "water" }, { "敬我自己，顺便敬你。" }, { "最后一杯！这话我说第三回了。", nil, nil, "water flask" },
    { "敬老板，愿他忘了记账。", "inn" }, { "暖身子的好东西，信我。", "cold", nil, "cold", w = 2 }, { "再不喝就蒸干了！", "hot", nil, "hot hush", w = 2 },
    { "跟矮人拼酒，我图什么呀。", "dwarf", "selfdwarf", "water", w = 2 }, { "敬侏儒朋友，个子小酒量大！", "gnome", "selfgnome", w = 2 },
    { "精灵也划拳吗？我教你。", "elf", "selfelf", nil, w = 2 }, { "敬咱们公会，一个不少！", "guild", nil, "hush", w = 2 },
    { "小口喝，别学我。", "younger" }, { "敬前辈，酒钱也归前辈。", "seasoned", nil, "water" }, { "敬月亮，它还没喝醉。", "night" },
} },
battle = {
acts = {
    { "撸起袖子扭头冲{target}笑了笑", nil, nil, "hand alone voice" }, { "朝{target}摆出一副英勇模样", nil, nil, "face" }, { "在{target}身边原地蹦了两下", nil, "mounted selfundead selftauren selforc", "body alone" },
    { "跟{target}碰了碰拳", nil, "mounted outofreach", "hand contact" }, { "朝{target}比了个加油的手势", nil, nil, "hand" },
    { "拍拍{target}的后背打气", nil, "mounted outofreach", "hand contact alone" }, { "朝{target}身边靠近半步", nil, "mounted seasoned", "body", weak = true },
    { "冲{target}挤了挤眼睛", nil, nil, "eyes" },
},
manners = {
    { "摩拳擦掌地", nil, nil, "hand alone" }, { "强装镇定地", nil, nil, "face alone" }, { "活蹦乱跳地", nil, "mounted selfundead selftauren selforc", "body alone" }, { "哼着跑调的战歌", nil, nil, "voice alone", mute = true },
},
speech = {
    { "上吧！输了算我没说。" }, { "打赢了我请客！打输了你请。" }, { "别紧张，我替咱俩紧张过了。" }, { "冲啊！但别冲太快。" }, { "谁先倒谁洗碗。" },
    { "我的腿说跑，我的嘴说上！", nil, nil, "hush" }, { "打完开饭，快点打。", nil, "selfundead" }, { "记住，跑得快也是本事。" }, { "看我的！不行就看你的。" }, { "愿他们今天手滑。" },
    { "打完都别缺席，听我吹牛。", nil, "undead" }, { "放倒几个自己数，不许赖！" }, { "我有个妙计：别挨打。" },
    { "铁罐头，你先请！", "warrior", nil, "hush", w = 2 }, { "我快趴下时，拉我一把啊。", "healer", nil, nil, w = 2 },
    { "法术瞄准点，别燎我眉毛。", "mage", w = 2 }, { "让你那宝贝先上，我殿后。", "hunter", nil, nil, w = 2 },
    { "你绕后，我负责大喊大叫。", "rogue", nil, nil, w = 2 }, { "别怕，躲我后头！", "younger short", "selfshort", "hush" },
    { "前辈，罩着我点！", "seasoned", nil, "hush" }, { "低处归我，高处归你！", "selfshort", nil, "hush" }, { "咱公会的脸面，靠你了！", "guild", nil, "hush", w = 2 },
} },
victory = {
acts = {
    { "跟{target}啪地一击掌", nil, "mounted outofreach", "hand contact mourning" }, { "冲{target}跳起了得胜舞", nil, "mounted", "body hand mourning alone" },
    { "朝{target}竖起两个大拇指", nil, nil, "hand" }, { "瘫坐在地朝{target}傻笑", nil, "mounted", "body face mourning alone", weak = true },
    { "冲{target}扮了个鬼脸", nil, nil, "face mourning" }, { "把水壶扔给{target}", nil, nil, "hand mug water" },
    { "朝{target}行了个浮夸的谢幕礼", nil, "mounted", "body" }, { "冲{target}吹了声响亮的口哨", nil, "selfundead", "voice", mute = true },
},
manners = {
    { "手舞足蹈地", nil, nil, "hand body mourning alone" }, { "喘得像头牛似的，", nil, "selfundead selftauren", "voice alone" }, { "得意洋洋地", nil, nil, "face mourning alone" }, { "顶着一脸灰", nil, nil, "hand alone" },
},
speech = {
    { "赢啦！我就没担心过。" }, { "哈哈，看见我那一下没有？" }, { "胳膊腿都在？清点完毕！", nil, nil, "hush" }, { "这一仗够我吹三年。" }, { "再来？不不不，说着玩的。" },
    { "打得好！主要是我好。" }, { "谁请客？反正别看我。" }, { "我刚才是故意摔的。" }, { "活着，还饿着，好极了。", nil, "selfundead" },
    { "赢了就好，细节以后慢慢编。" }, { "刚才闭眼打的，别告诉别人。" }, { "漂亮！给咱们鼓鼓掌。" },
    { "有你在，我摔了也不怕。", "healer", nil, nil, w = 2 }, { "法师大人，火候正好！", "mage", nil, "hush", w = 2 },
    { "你一个人顶一堵墙啊。", "warrior", nil, nil, w = 2 }, { "你那位伙伴该记一大功！", "hunter", nil, "hush", w = 2 },
    { "你刚才躲哪儿去了？教教我。", "rogue", nil, nil, w = 2 }, { "个头小，战果大！", "short selfshort", nil, "hush", w = 3 },
    { "新人就这么能打，值得喝一个！", "younger", nil, "hush" }, { "跟着你混，果然有肉吃。", "seasoned" }, { "咱们公会，天下第一！", "guild", nil, "hush", w = 2 },
} },
thanks = {
acts = {
    { "朝{target}连连作揖", nil, "mounted", "hand body" }, { "冲{target}绽开大大的笑脸", nil, nil, "face" },
    { "朝{target}夸张地抚胸道谢", nil, nil, "hand body alone" }, { "使劲摇着{target}的手", nil, "mounted outofreach npc", "hand contact alone", weak = true },
    { "冲{target}猛点头", nil, nil, "head", weak = true }, 
    { "乐颠颠地向{target}道谢", nil, nil, "voice alone", mute = true }, { "冲{target}竖起拇指谢过", nil, nil, "hand" },
},
manners = {
    { "一副感动得不行的样子，", nil, nil, "face alone" }, { "笑嘻嘻地", nil, nil, "face alone" }, { "吸着鼻子假装抹泪，", nil, "selfundead", "hand face alone" }, { "摸摸后脑勺，", nil, nil, "hand alone" },
},
speech = {
    { "太谢谢啦！", nil, nil, "hush" }, { "你真是个大好人。" }, { "这恩情，我拿笑话还。" }, { "帮大忙了！我刚才还发愁呢。" }, { "谢啦，回头请你吃好的。" },
    { "你这么好，我会赖上你的。" }, { "你的仗义，我要到处传扬。" }, { "没有你，我可要出洋相了。" },
    { "就喜欢你这样的热心肠！", nil, nil, "hush" }, { "这回可欠你个大人情！", nil, nil, "hush" }, { "下回换我帮你，顺便显摆一下。" },
    { "有你招呼就是舒坦！", "innkeeper", nil, "hush" }, { "这手艺，漂亮！", "smith", nil, "hush" }, { "跟你做买卖，痛快！", "merchant", nil, "hush" },
    { "学到了！脑袋有点胀。", "trainer" }, { "辛苦辛苦！有你守着，我睡得香。", "guard", "selfundead" }, { "有你照看，我那坐骑都不想走了。", "stables" },
    { "妙手仁心！佩服佩服。", "healer", nil, nil, w = 2 }, { "公会有你，是咱们赚了。", "guild" },
} },
farewell = {
acts = {
    { "倒退着朝{target}一路挥手", nil, "mounted inn", "hand gone alone", mute = true }, { "冲{target}挥挥手一溜烟走了", nil, "mounted", "hand gone alone", mute = true },
    { "朝{target}行了个滑稽的告别礼", nil, "mounted", "body" }, { "冲{target}飞快地眨眨眼", nil, nil, "eyes alone", weak = true },
    { "拍拍{target}的胳膊", nil, "mounted outofreach npc", "hand contact", weak = true }, { "背起行囊朝{target}点点头", nil, "mounted", "head alone", weak = true },
    { "在鞍上扭头冲{target}挥手", "mounted", nil, "hand", w = 2 }, { "朝{target}使劲摆了摆手", nil, nil, "hand" },
},
manners = {
    { "依依不舍地", "known", nil, "face alone" }, { "哼着小调", nil, nil, "voice alone", mute = true }, { "笑着", nil, nil, "face alone" },
},
speech = {
    { "今天就先撤啦！", nil, "morning" },
    { "先走一步，回头见！" },
    { "撤啦撤啦，下回接着聊！" },
    { "走啦，别太想我！", nil, nil, "hush" }, { "回见！我记性好，你跑不掉。" }, { "保重啊，胳膊腿都带齐。" }, { "我得走了，晚饭不等人。", "evening", "selfundead" }, { "下回见，记得带酒。", nil, "npc", "water" },
    { "留步留步，别送啦！", nil, nil, "hush" }, { "别掉沟里啊，我不在场，可笑不着你。", nil, "npc" }, { "有空来找我玩啊。", nil, "npc" }, { "好运多到用不完，就分我点。" }, { "告辞告辞，后会有期！", nil, nil, "hush" },
    { "多穿点，冻僵了可没法干杯。", "cold", "undead" }, { "找个阴凉地，别晒成肉干。", "hot", "undead" }, { "黑灯瞎火的，你也当心！", "night outdoors", "npc" },
    { "赊的账，下回准结！", "innkeeper", nil, "hush" }, { "我走啦，钱包总算能喘口气了。", "merchant" }, { "站好岗啊，别想我想得走神。", "guard" },
    { "替我亲亲我的坐骑。摸摸也行。", "stables" }, { "学完啦，溜了！", "trainer", nil, "hush" },
} },
} }

---------------------------------------------------------------- The accents of the peoples

V.Dwarf = {
manners = {
    { "捻了捻胡子，", "beard", nil, "hand alone" }, { "拍拍腰带，", nil, "noble mysterious", "hand alone" },
    { "嗓门洪亮地说道", nil, "mysterious", "voice", voiced = true },
},
speech = {
    greet = { { "愿您炉火长旺。", "noble" }, { "愿炉火常旺！", nil, nil, "hush" }, { "幸会，幸会！", "stranger", nil, "hush" }, { "铁砧要热，麦酒要凉！", nil, "hot", "hush" }, { "卡兹莫丹向你问好！", nil, "noble", "hush" }, { "嘿，身子骨还好吧？", "rough", "stranger undead" },
        { "小伙子，来一口不？", "rough man", "undead" }, { "姐妹，来一口不？", "rough woman" } },
    present = { { "铁炉堡的{me}！", nil, nil, "hush" }, { "群山的子孙，{me}。" }, { "{me}，锤不离手，杯不离口！", nil, "noble", "hush water flask" }, { "{me}，打山里来。" },
        { "俺叫{me}，请酒的时候记着点！", "rough", nil, "hush water" } },
    friend = { { "以我的胡子起誓，可算见着了！", "beard", nil, "hush" }, { "这张脸比麦酒还招人喜欢！", nil, nil, "hush water" }, { "山塌了，老交情也塌不了！", nil, nil, "hush" }, { "老天开眼，又碰上了！", nil, nil, "hush" },
        { "老伙计，你还硬朗着呢！", "rough man", "undead", "hush" }, { "好姐妹，可想死大伙了！", "rough woman", nil, "hush" } },
    toast = { { "为铁炉堡干杯！", nil, nil, "hush water flask" }, { "不见杯底不罢休！", nil, nil, "hush water flask" }, { "泡沫归胡子，酒归肚子！", "beard", nil, "hush water" }, { "敬山下的列祖列宗！", nil, nil, "hush" }, { "干了！嗝儿！", "rough", nil, "hush" } },
    battle = { { "为了铁炉堡！", nil, nil, "hush" }, { "锤子底下不留情！", nil, nil, "hush" }, { "像岩石一样站稳喽！", nil, nil, "hush" }, { "先祖的铁锤与我们同在！", nil, nil, "hush" }, { "敲碎他们的脑壳！", "rough", nil, "hush" } },
    victory = { { "铁炉堡万岁！", nil, nil, "hush" }, { "这一仗，对得起祖宗！", nil, nil, "hush" }, { "回头麦酒加倍！", nil, nil, "hush water" }, { "好家伙，这一仗够扎实！", nil, "noble", "hush" }, { "瞧见没？这就是矮人！", "rough", nil, "hush" } },
    thanks = { { "您的情义，矮人记下了。", "noble" }, { "这份情义，值得刻在石头上！", nil, nil, "hush" }, { "愿府上的酒桶永远不空！", nil, nil, "hush" }, { "矮人欠的情，从不赖账！", nil, nil, "hush" }, { "这份情，一准还上！", nil, nil, "hush" },
        { "够朋友！这杯算我的。", "rough", nil, "water flask" } },
    farewell = { { "走啦，回头见！", "rough", nil, "hush" }, { "愿群山保佑！", nil, nil, "hush" }, { "愿炉火不熄。" }, { "多多保重，后会有期！", nil, nil, "hush" }, { "铁砧响处，再会！", nil, nil, "hush" }, },
},
}

V.Gnome = {
manners = {
    { "推了推护目镜，", nil, nil, "hand eyes alone" }, { "踮起脚尖", "tall", "mounted", "body alone" },
    { "连珠炮似的说道", nil, "noble mysterious", "voice", voiced = true }, { "兴致勃勃地说道", nil, "mysterious", "voice face", voiced = true },
},
speech = {
    greet = { { "愿齿轮永远顺滑！", nil, nil, "hush" }, { "嗨！今天什么都还没爆炸！", nil, nil, "hush" }, { "根据我的计算，这次相遇纯属幸运！", nil, nil, "hush" }, { "诺莫瑞根向你问好！", nil, "noble", "hush" }, { "哎呀，差点踩着我！", "rough tall", nil, "hush" },
        { "你这身高，很有研究价值！", "tall", "noble" } },
    present = { { "{me}，诺莫瑞根出身！", nil, nil, "hush" }, { "{me}，发明家，偶尔成功。" }, { "敝人{me}，个头小，主意多！", nil, nil, "hush" }, { "{me}！请记下来。" },
        { "我叫{me}，别踩着我！", "rough tall", nil, "hush" } },
    friend = { { "太好了！零件全都在！", nil, nil, "hush" }, { "概率那么低，居然又遇上了！", nil, nil, "hush" }, { "我的记忆装置运转良好，认得你！", nil, "noble", "hush" }, { "这下机器和心情都运转正常了！", nil, nil, "hush" },
        { "嘿！你还没散架啊！", "rough", nil, "hush" } },
    toast = { { "为诺莫瑞根干杯！", nil, nil, "hush water flask" }, { "敬下一个不爆炸的发明！", nil, nil, "hush" }, { "敬齿轮，敬扳手！", nil, nil, "hush" }, { "敬科学，敬意外！", nil, nil, "hush" }, { "润润齿轮！", "rough", nil, "hush" } },
    battle = { { "为了诺莫瑞根！", nil, nil, "hush" }, { "启动作战方案！备用方案是跑。" }, { "别小看小个子！", nil, nil, "hush" }, { "扳手在手，谁怕谁！", nil, nil, "hush" }, { "放倒他们，回去接着拧螺丝！", "rough", nil, "hush" } },
    victory = { { "实验成功！", nil, nil, "hush" }, { "和计算的结果完全一致！几乎。" }, { "诺莫瑞根万岁！", nil, nil, "hush" }, { "我得把这个记进笔记！", nil, nil, "hush" }, { "嘿嘿，这下服了吧！", "rough", nil, "hush" } },
    thanks = { { "感谢您，我会记在笔记首页。", "noble" }, { "万分感谢，齿轮都乐得打转了！", nil, nil, "hush face" }, { "这份人情我记在图纸上了！", nil, nil, "hush" }, { "有你帮忙，事半功倍！", nil, "noble", "hush" }, { "回头给你做个小玩意儿！", nil, "noble", "hush" },
        { "够哥们儿！送你颗螺丝！", "rough man", nil, "hush" } },
    farewell = { { "愿您一切运转顺利。", "noble" }, { "愿你的齿轮永不卡壳！", nil, "noble", "hush" }, { "回头见！我有个实验要盯着！", nil, nil, "hush" }, { "走啦，别碰红色按钮！", nil, "npc", "hush" }, { "下次给你看新发明！", nil, "noble", "hush" }, { "走了走了，锅炉还开着呢！", "rough", nil, "hush" } },
},
}

V.NightElf = {
manners = {
    { "仰头望了望月色，", "night outdoors", "rain snow sand", "eyes head alone" }, { "以古老的礼节抚胸，", nil, "rough jovial", "hand alone" },
    { "用林风般轻柔的声音说道", nil, "rough jovial", "voice hush", voiced = true, quiet = true }, { "不紧不慢地说道", nil, nil, "voice", voiced = true, quiet = true },
},
speech = {
    greet = { { "艾露恩庇佑您。", "noble" }, { "Ishnu-alah。" }, { "愿艾露恩照亮你的道路。", nil, "noble rough" }, { "愿星光指引前路。", nil, "morning day npc" }, { "愿月神护佑。" }, { "林间的风带来了问候。", "outdoors woods" },
        { "哟，月亮底下又见面了。", "rough night outdoors known" } },
    present = { { "{me}，来自泰达希尔。" }, { "{me}，艾露恩的子民。" }, { "我名{me}，愿群星见证。" }, { "{me}，卡多雷的一员。" },
        { "叫我{me}，别嫌我年纪大。", "rough" } },
    friend = { { "艾露恩让道路再次交汇。" }, { "千年的树，也记得故人。" }, { "月光之下，故人归来。", nil, "morning day" }, { "分别再久，在精灵眼里也只是一瞬。" },
        { "你这家伙，还是老样子！", "rough", nil, "hush" } },
    toast = { { "敬艾露恩！", nil, nil, "hush" }, { "敬古老的森林。" }, { "愿泰达希尔枝繁叶茂。" }, { "敬月色，敬长夜。", nil, "morning day" }, { "喝吧，月亮看着呢。", "rough night" } },
    battle = { { "艾露恩与我们同在。" }, { "为了卡多雷！", nil, nil, "hush" }, { "让他们见识森林的怒火！", nil, nil, "hush" }, { "愿月神之箭不落空。" }, { "动手吧，我等了够久了。", "rough" } },
    victory = { { "赞美艾露恩。" }, { "森林又能安眠了。" }, { "黑暗退去了，暂且如此。" }, { "愿倒下者得享安宁。", nil, nil, "mourning" }, { "总算清静了。", "rough" } },
    thanks = { { "艾露恩会记得这份善意。" }, { "愿星辰回报你。", nil, "noble" }, { "此恩长存，如古木常青。" }, { "林中之友，永志不忘。" }, { "谢了，这情分我记几百年。", "rough" } },
    farewell = { { "愿艾露恩庇佑您。", "noble" }, { "愿星辰长明。" }, { "愿林风常伴你。", nil, "noble" }, { "愿艾露恩与你同在。", nil, "noble" }, { "群星之下，自会再见。", nil, "morning day" }, { "走啦，别太惦记我。", "rough", "npc" } },
},
}

V.Human = {
manners = {
    { "按住胸口，", nil, "rough", "hand alone" }, { "爽朗地一笑，", nil, nil, "face alone mourning" },
    { "诚恳地说道", nil, "rough jovial", "voice", voiced = true },
},
speech = {
    greet = { { "愿圣光赐您安宁。", "noble" }, { "圣光在上，向您问好。", "noble" }, { "愿圣光与你同在。", nil, "noble" }, { "圣光在上，幸会。", "stranger" }, { "暴风城向你问好。", nil, "noble" }, { "愿圣光照耀今天。", nil, "night" }, { "嘿，老乡，过得好吧？", "rough human", "stranger" } },
    present = { { "暴风城的{me}。" }, { "{me}，联盟的一员。" }, { "在下{me}，愿圣光见证。" }, { "{me}，愿为乡邻出一份力。" },
        { "{me}，庄稼人的脾气，直来直去。", "rough" } },
    friend = { { "圣光在上，总算重逢了！", nil, nil, "hush" }, { "老朋友回来，比过节还高兴！", nil, nil, "hush" }, { "圣光一直眷顾着我们。" }, { "平安归来，谢天谢地！", nil, nil, "hush" },
        { "好家伙，你还喘着气呢！", "rough", "undead", "hush" } },
    toast = { { "为了联盟！", nil, nil, "hush" }, { "敬暴风城！", nil, nil, "hush" }, { "愿圣光赐福。" }, { "敬国王陛下！", nil, nil, "hush" }, { "走一个！不喝是看不起人。", "rough", nil, "water flask" } },
    battle = { { "为了联盟！", nil, nil, "hush" }, { "愿圣光赐予我们力量！", nil, nil, "hush" }, { "为暴风城而战！", nil, nil, "hush" }, { "圣光与正义同在！", nil, nil, "hush" }, { "揍得他们亲娘都认不出！", "rough", nil, "hush" } },
    victory = { { "联盟万岁！", nil, nil, "hush" }, { "圣光保佑，胜了！", nil, nil, "hush" }, { "暴风城以我们为荣！", nil, nil, "hush" }, { "愿圣光安抚亡者。", nil, nil, "mourning" }, { "痛快！回去喝个够！", "rough", nil, "hush" } },
    thanks = { { "愿圣光回报这份善行。" }, { "圣光在上，感激不尽！", nil, nil, "hush" }, { "能遇上您这样的人，是我的运气。" }, { "这份恩情，不敢相忘。" }, { "仗义！改天请你喝一壶。", "rough" } },
    farewell = { { "愿圣光常伴您左右。", "noble" }, { "愿圣光护佑你。", nil, "noble" }, { "多多保重，圣光同在。" }, { "暴风城的大门永远敞开。", nil, "npc" }, { "愿圣光指引你。", nil, "noble" }, { "走啦，回头找你喝酒！", "rough", nil, "hush" } },
},
}

V.Orc = {
manners = {
    { "一拳捶在胸口上，", nil, nil, "hand body alone" }, { "露出獠牙一笑，", nil, nil, "face alone mourning" },
    { "瓮声瓮气地说道", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "Lok'tar！", nil, nil, "hush" }, { "力量与荣耀！", nil, nil, "hush" }, { "为了部落！", nil, nil, "hush" }, { "愿先祖注视着你。", nil, "noble" }, { "Throm-Ka，朋友。" }, { "还站得直嘛，不错。", "rough" } },
    present = { { "奥格瑞玛的{me}！", nil, nil, "hush" }, { "{me}，部落的战士。" }, { "记住这个名字：{me}！", nil, nil, "hush" }, { "{me}。先祖为证。" },
        { "{me}。废话少说。", "rough" } },
    friend = { { "先祖有灵，战友归来！", nil, nil, "hush" }, { "一同流过血的，便是兄弟！", nil, nil, "hush" }, { "再见到你，是荣耀。", nil, "noble" }, { "部落的猛将回来了！", nil, nil, "hush" },
        { "哈！你这硬骨头还活着！", "rough", "undead", "hush" } },
    toast = { { "为了部落！", nil, nil, "hush" }, { "敬先祖！", nil, nil, "hush" }, { "敬战死的勇士！", nil, nil, "mourning hush" }, { "愿战鼓不息！", nil, nil, "hush" }, { "灌下去！剩酒的罚三杯。", "rough", nil, "water" } },
    battle = { { "Lok'tar ogar！", nil, nil, "hush" }, { "胜利或者死亡！", nil, nil, "hush" }, { "为了部落！血战到底！", nil, nil, "hush" }, { "让敌人记住这一天！", nil, nil, "hush" }, { "砸扁他们！", "rough", nil, "hush" } },
    victory = { { "部落万岁！", nil, nil, "hush" }, { "荣耀属于部落！", nil, nil, "hush" }, { "先祖看见了我们的胜利！", nil, nil, "hush" }, { "今天的血没有白流！", nil, nil, "hush" }, { "哈哈！就这点能耐？", "rough" } },
    thanks = { { "这份情，部落人不会忘。" }, { "你是个讲荣誉的人。", nil, "noble" }, { "先祖为证，必当回报。" }, { "真正的战友！", nil, "npc", "hush" }, { "够硬气，谢了。", "rough" } },
    farewell = { { "力量与荣耀！", nil, nil, "hush" }, { "愿先祖指引你的路。", nil, "noble npc" }, { "愿兵刃常利。" }, { "为了部落，保重。" }, { "走了，别死在半道上。", "rough", "npc undead" } },
},
}

V.Troll = {
manners = {
    { "晃悠着身子", nil, "mounted noble", "body alone" }, { "咧开大嘴，露出长牙，", nil, "noble", "face alone mourning" },
    { "拖长了腔调说道", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "愿神灵保佑您。", "noble" }, { "嘿，老兄，咋样啊？", "man", "noble stranger" }, { "嘿，姐妹，咋样啊？", "woman", "noble stranger" }, { "愿神灵保佑。" }, { "暗矛部族向你问好。", nil, "noble" },
        { "放松点儿，伙计。", nil, "noble" }, { "灵魂们说今天是好日子。", nil, "night" }, { "你身上的魔精挺旺啊。", nil, "noble" } },
    present = { { "{me}，暗矛的好手。" }, { "暗矛部族的{me}。" }, { "{me}，大海那边来的。" }, { "叫我{me}就成，老兄。", "man", "noble" }, { "{me}，灵魂都认得这名字。" },
        { "我是{me}，记住喽，伙计。", "rough" } },
    friend = { { "神灵保佑，又见面了。" }, { "嘿，老朋友，又碰面啦！", nil, "noble", "hush" }, { "灵魂把老朋友送回来啦！", nil, nil, "hush" }, { "我的老兄回来咯！", "man", "noble", "hush" }, { "我的好姐妹回来咯！", "woman", "noble", "hush" }, { "占卜骨头早就说了，会再见的。" }, { "又能一块儿晒太阳啦！", "outdoors", "inn night grim", "hush" },
        { "嘿！还没让鳄鱼吃了啊！", "rough", "undead", "hush" } },
    toast = { { "敬暗矛部族！", nil, nil, "hush" }, { "敬神灵，也敬我们！", nil, nil, "hush" }, { "喝了这口，魔精旺旺的！", nil, nil, "hush" }, { "敬大海那边的老家！", nil, nil, "hush" }, { "灌下去，老兄，别磨叽！", "rough man", nil, "hush" } },
    battle = { { "为了暗矛！", nil, nil, "hush" }, { "神灵与我们同在！", nil, nil, "hush" }, { "让他们尝尝巫毒的厉害！", nil, nil, "hush" }, { "今天灵魂们胃口好得很！", nil, nil, "hush" }, { "给他们点儿厉害，伙计！", "rough", nil, "hush" } },
    victory = { { "暗矛万岁！", nil, nil, "hush" }, { "灵魂们吃饱咯！", nil, nil, "hush" }, { "巫毒灵得很呐！", nil, nil, "hush" }, { "暗矛没那么好惹！", nil, nil, "hush" }, { "嘿嘿，让他们蹦跶，这下蹦不动了！", "rough", nil, "hush" } },
    thanks = { { "这份情，暗矛记下了。" }, { "谢啦，老兄。", "man", "noble" }, { "谢啦，姐妹。", "woman", "noble" }, { "神灵会记着这好处的。" }, { "暗矛有恩必报。" }, { "好心肠，好魔精。" },
        { "够朋友，伙计！", "rough", nil, "hush" } },
    farewell = { { "愿神灵一路看顾您。", "noble" }, { "愿神灵保佑，后会有期。" }, { "愿神灵看着你的路。", nil, "noble npc" }, { "回见咯，老兄。", "man", "noble" }, { "回见咯，姐妹。", "woman", "noble" }, { "魔精护着你呐！", nil, "npc noble", "hush" }, { "当心恶灵，后会有期。" },
        },
},
}

V.Tauren = {
accent = "calm",
manners = {
    { "将手按在胸前，", nil, "rough", "hand alone" }, { "低下长角的脑袋，", nil, "mounted", "head alone" },
    { "以沉稳浑厚的声音说道", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "愿大地之母赐您安宁。", "noble" }, { "愿大地之母看顾你。", nil, "noble" }, { "愿风儿带来好消息。" }, { "大地在脚下，问候在心头。" }, { "愿先祖保佑你。", nil, "noble" }, { "别急，大地不着急。", "rough" } },
    present = { { "雷霆崖的{me}。" }, { "{me}，大地之母的孩子。" }, { "我叫{me}，愿风记得这个名字。" }, { "{me}，来自莫高雷的草原。" },
        { "叫我{me}。个子大，脾气好。", "rough" } },
    friend = { { "大地之母让我们重逢。" }, { "风早就带来了归来的气息。" }, { "河流绕远，终会相汇。" }, { "心里的营火又旺起来了。" }, { "老伙计，蹄子还稳当吧？", "rough tauren" } },
    toast = { { "敬大地之母。" }, { "敬先祖之灵。", nil, nil, "mourning" }, { "愿草原丰美，部族安康。" }, { "敬风，敬大地。" }, { "喝吧，大个子渴得快。", "rough tall" } },
    battle = { { "大地之母，赐我力量。" }, { "为了部落。" }, { "先祖在看着我们。" }, { "守护该守护的。" }, { "踩平他们，别留情。", "rough" } },
    victory = { { "大地重归安宁。", nil, nil, "mourning" }, { "愿逝者回归大地。", nil, nil, "mourning" }, { "先祖一直护佑着我们。" }, { "胜利了，但愿不必再战。", nil, nil, "mourning" }, { "扎实，这一仗打得扎实。", "rough" } },
    thanks = { { "您的善意，大地会记得。", "noble" }, { "大地之母会记得这份善心。" }, { "愿你的营火长明。", nil, "noble" }, { "这份情，重如山岩。" }, { "部族会把你当朋友。", nil, "noble" }, { "谢了，好心人。", "rough" } },
    farewell = { { "风会让我们再相见。" }, { "愿大地之母指引你。", nil, "noble" }, { "愿先祖保佑。" }, { "草原宽广，总会再见。" }, { "走啦，回头见。", "rough" } },
},
}

V.Scourge = {
accent = "calm",
manners = {
    { "扶了扶松动的颌骨，", nil, "noble", "hand face alone" }, { "眼窝里幽光一闪，", nil, nil, "eyes alone" },
    { "用空洞沙哑的声音说道", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "黑暗女王庇佑您。", "noble" }, { "又见面了。是死是活，倒不打紧。" }, { "黑暗女王保佑。" }, { "还没烂光？很好。", "undead", "noble" }, { "活人的礼数，姑且用一用。" }, { "幽暗城向你致意。", nil, "noble" }, { "哟，又一个喘气的。", "rough", "undead" } },
    present = { { "幽暗城的{me}。" }, { "{me}，被遗忘者。" }, { "{me}。死过一次的那个。" }, { "墓碑上刻的是{me}。" },
        { "{me}。别问我多大岁数。", "rough" } },
    friend = { { "死亡都没把人分开，何况几里路。" }, { "腐烂的心，居然还会高兴。" }, { "你还在。难得。", nil, "noble" }, { "我的记忆千疮百孔，故人却还认得。" }, { "嘿，零件都没掉吧。", "rough undead" } },
    toast = { { "敬黑暗女王。" }, { "敬死亡，老相识了。" }, { "反正我这肚子是漏的，干！", nil, nil, "water flask" }, { "敬还记得我们的人。没几个。" }, { "干了，从肋骨缝里流掉拉倒。", "rough" } },
    battle = { { "为了被遗忘者。" }, { "为希尔瓦娜斯女王。" }, { "让他们尝尝死亡的滋味。" }, { "我死过了，不怕第二回。" }, { "拆了他们的骨头。", "rough" } },
    victory = { { "又多了几位邻居。" }, { "胜利。总算有件像样的事。" }, { "黑暗女王会满意的。" }, { "胳膊还在，不错。" }, { "躺下的不是我，好极了。", "rough" } },
    thanks = { { "被遗忘者记性不好，这事例外。" }, { "没想到还有人肯帮死人。", nil, "undead" }, { "感激。一种快忘了的感觉。" }, { "黑暗女王的子民记下了。" }, { "谢了，够意思。", "rough" } },
    farewell = { { "后会有期，我有的是时间。" }, { "愿黑暗女王注视着你。", nil, "noble" }, { "趁你还热乎，好好活着。", nil, "noble undead" }, { "反正死亡迟早让我们碰头。" }, { "保重。活着挺难得。", nil, "undead" }, { "走了，趁腿还在。", "rough" } },
},
}

V.Skyborne = {
manners = {
    { "伸指试了试风向，", nil, "inn", "hand alone" }, { "抬眼望向高远的天际，", "outdoors", nil, "eyes head alone" },
    { "用风一般轻的声音说道", nil, "rough jovial", "voice hush", voiced = true, quiet = true }, { "带着云上人的腔调说道", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "愿清风与您相伴。", "noble" }, { "愿你一切安好。", nil, "noble" }, { "幸会，愿你平安。", "stranger", "noble" }, { "地面上的事，还请多指点。", "stranger" }, { "今天遇上你，运气不错。", nil, "noble night" }, { "愿天空晴朗。", nil, "night" }, { "风向正好。", nil, "inn" },
        { "哟，风把人吹到一块儿了。", "rough", "inn" } },
    present = { { "{me}，来自泽风岛。" }, { "{me}，天裔的一员。" }, { "{me}。这名字，风早就传开了。" }, { "{me}，自云端而来。" },
        { "{me}。别当耳旁风。", "rough" } },
    friend = { { "总算又见面了。" }, { "这些日子，常想起从前的闲谈。" }, { "风里早就有重逢的消息。" }, { "散开的云，总会再聚。" }, { "你飘哪儿去了？", "rough" } },
    toast = { { "敬泽风岛！", nil, nil, "hush" }, { "敬今日的缘分！", nil, nil, "hush" }, { "愿各自平安。" }, { "愿烦恼随风而去。" }, { "喝！喝完轻得能飘起来。", "rough" } },
    battle = { { "看准风头再动！", nil, nil, "hush" }, { "同进同退！", nil, nil, "hush" }, { "疾如狂风！", nil, nil, "hush" }, { "愿风暴站在我们这边！", nil, nil, "hush" }, { "刮他们个人仰马翻！", "rough", nil, "hush" } },
    victory = { { "赢得漂亮。" }, { "平安就好。" }, { "让风把捷报带回泽风岛。" }, { "风暴过去了。" }, { "吹得干干净净！", "rough", nil, "hush" } },
    thanks = { { "多谢相助。" }, { "这份恩情，我记下了。" }, { "愿风传扬这份善意。" }, { "愿你头顶永无阴云。", nil, "noble" }, { "谢了，欠你一阵好风。", "rough" } },
    farewell = { { "有风的地方，总能再见。" }, { "后会有期。" }, { "就此别过，多保重。" }, { "云那边再会。" }, { "走啦，别让风刮跑了。", "rough", "npc" } },
},
}

---------------------------------------------------------------- The language

FRP.addLanguage("zh", {
    pieces = P,
    voices = V,
    accents = {
        rules = { calm = { { "？！", "？" }, { "！？", "？" }, { "！", "。" } } },
        tones = { calm = { noble = true, rough = true, mysterious = true, jovial = true } },
    },
})

local _, FRP = ...

-- Traditional Chinese (zhTW), written for Taiwanese players: pieces of the feasts of the game's calendar. Same layout as
-- PiecesSituation.lua. Noble says 您, the other tones 你. mourning keeps a merry gesture away from words of mourning.

local MEET = "greet friend"
local ALL = "greet friend toast battle victory thanks farewell"

local add = FRP.addPieces("tw")

-- winterveil, rough
add("rough", MEET, "speech", {
    { "喂，都冬幕節了，別擺那張討債臉。", "winterveil", "npc", nil, w = 4 },
    { "你襪子裡塞東西了沒？我是說冬天爺爺給的。", "winterveil", "npc", nil, w = 4 },
    { "那些掛飾亮得刺眼。行啦，是好看。", "winterveil", nil, "laugh", w = 4 },
    { "冬幕節啦，欠我的帳准你晚幾天還。", "winterveil", "npc", "laugh", w = 4 },
})
add("rough", "toast", "speech", {
    { "敬冬天爺爺那一大袋禮物！", "winterveil", nil, "shout", w = 4 },
    { "冬幕節就該喝到杯底朝天！", "winterveil", nil, "shout", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走啦，禮物自己看好，少一盒別找我。", "winterveil", nil, "laugh", w = 4 },
    { "閃了。冬幕節給我過痛快點。", "winterveil", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "夠義氣！冬幕節欠你一份大的。", "winterveil", nil, "shout", w = 4 },
})
add("rough", MEET, "acts", {
    { "把一顆雪球塞到{target}手裡當招呼", "winterveil", "mounted npc inn", "hand", w = 4 },
})

-- winterveil, noble
add("noble", MEET, "speech", {
    { "歲末佳節，謹祝您平安順遂。", "winterveil", nil, nil, w = 4 },
    { "冬幕節到了，願您身邊有人相伴。", "winterveil", nil, nil, w = 4 },
    { "燈彩映雪的時節，能向您問候一聲，甚好。", "winterveil", nil, nil, w = 4 },
    { "願冬天爺爺的祝福，也落到您家門前。", "winterveil", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "願分贈出去的心意，皆有回音。", "winterveil", nil, nil, w = 4 },
    { "敬遠方未能團聚的親友。", "winterveil", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "恕我先行，願您佳節裡事事稱心。", "winterveil", nil, nil, w = 4 },
    { "改日再敘，願冬幕節的安寧與您同行。", "winterveil", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "承您援手，這是我今年佳節最好的餽贈。", "winterveil", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "向{target}含笑抱拳恭賀佳節", "winterveil", nil, "hand voice face", w = 4, mute = true },
})

-- winterveil, mysterious
add("mysterious", MEET, "speech", {
    { "緞帶打了死結的那盒，你敢拆嗎？", "winterveil", nil, nil, w = 4 },
    { "紅衣老人記得每一個名字。每一個。", "winterveil", nil, nil, w = 4 },
    { "昨夜有雪人換了位置。也可能是我記錯。", "winterveil", nil, nil, w = 4 },
    { "你想要什麼，有人早就寫下來了。", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬煙囪裡傳來的動靜。", "winterveil", nil, nil, w = 4 },
    { "敬那個猜中了也不說破的人。", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "樹下多了一包東西。我得去瞧瞧。", "winterveil", nil, nil, w = 4 },
    { "告辭。鈴聲在催了。", "winterveil", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "謝了。你的名字，該寫進好孩子那一頁。", "winterveil", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "一副藏著禮物不肯說的神情", "winterveil", "present battle victory", "face", w = 4 },
})

-- winterveil, jovial
add("jovial", MEET, "speech", {
    { "冬幕節快樂！禮物我先幫你搖過了，開玩笑的。", "winterveil", nil, "shout laugh", w = 4 },
    { "你也在等冬天爺爺嗎？排隊排隊！", "winterveil", nil, "shout", w = 4 },
    { "我跟雪人比誰笑得久，目前落後。", "winterveil", nil, nil, w = 4 },
    { "燻木牧場的禮盒一出現，我的定力就下班了。", "winterveil", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬冬天爺爺的肚子，願它永遠圓滾滾！", "winterveil", nil, "shout", w = 4 },
    { "冬幕節乾杯！誰喝最慢誰負責包禮物！", "winterveil", nil, "shout", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "掰啦！我得回去假裝沒偷看禮物。", "winterveil", nil, "shout laugh", w = 4 },
    { "冬幕節玩得開心喔，雪球記得閃！", "winterveil", nil, "shout laugh", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！我要在冬天爺爺面前幫你美言幾句。", "winterveil", nil, "shout laugh", w = 4 },
})
add("jovial", MEET, "acts", {
    { "抱著空禮盒朝{target}笑嘻嘻地晃了晃", "winterveil", nil, "hand face mourning", w = 4 },
})

-- midsummer, rough
add("rough", MEET, "speech", {
    { "火燒得真旺，這才叫過節！", "midsummer", nil, "shout", w = 4 },
    { "火焰節到了，眉毛顧好，別燒光。", "midsummer", nil, nil, w = 4 },
    { "到處鬧哄哄的，都是那幾堆火惹的。", "midsummer", nil, nil, w = 4 },
    { "滿身煙味？很好，代表你有去湊熱鬧。", "midsummer", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬篝火，燒旺一點！", "midsummer", nil, "shout", w = 4 },
    { "火焰節這一杯，一滴都不准剩。", "midsummer", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，去火邊佔個好位子。", "midsummer", nil, nil, w = 4 },
    { "回頭見。玩火小心別燒到自己。", "midsummer", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "謝啦，夠意思，改天火邊請你一杯。", "midsummer", nil, "laugh", w = 4 },
})
add("rough", MEET, "acts", {
    { "拿燻黑的手朝{target}一揮", "midsummer", nil, "hand", w = 4 },
})

-- midsummer, noble
add("noble", MEET, "speech", {
    { "仲夏佳節，願聖火照亮您的前程。", "midsummer", nil, nil, w = 4 },
    { "值此火焰節慶，謹向您致意。", "midsummer", nil, nil, w = 4 },
    { "篝火長明，歡聲不絕，實在令人欣喜。", "midsummer", nil, nil, w = 4 },
    { "一年中最炎熱的時節，還望您保重。", "midsummer", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬不熄的篝火，敬相聚之人。", "midsummer", nil, nil, w = 4 },
    { "願今年盛夏的熱鬧，人人有份。", "midsummer", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辭了，願篝火的光明與您同在。", "midsummer", nil, nil, w = 4 },
    { "就此別過，願您盡享仲夏歡慶。", "midsummer", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多謝相助，您的熱忱不遜於篝火。", "midsummer", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "朝篝火方向抬手後再向{target}致禮", "midsummer", nil, "hand", w = 4 },
})

-- midsummer, mysterious
add("mysterious", MEET, "speech", {
    { "火舌一跳，像是有話要說。", "midsummer", nil, nil, w = 4 },
    { "仲夏的火，燒掉的不只是柴。", "midsummer", nil, nil, w = 4 },
    { "盯著篝火看久了，它也會看回來。", "midsummer", nil, nil, w = 4 },
    { "影子在火邊跳舞。數清楚有幾個。", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬火裡那些看不清的形狀。", "midsummer", nil, nil, w = 4 },
    { "敬灰燼。它什麼都知道。", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我循著煙走了。", "midsummer", nil, nil, w = 4 },
    { "火滅之前，也許還會再見。", "midsummer", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。這份情，火替我記著。", "midsummer", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "用指尖虛描火苗並望向{target}", "midsummer", nil, "hand eyes", w = 4, weak = true },
})

-- midsummer, jovial
add("jovial", MEET, "speech", {
    { "火焰節快樂！我負責歡呼，添柴交給別人！", "midsummer", nil, "shout", w = 4 },
    { "有沒有聞到焦味？放心，這次不是我。大概。", "midsummer", nil, nil, w = 4 },
    { "繞著火跳一圈，煩惱全部烤乾！", "midsummer", "selftauren", "shout", w = 4 },
    { "這麼多篝火，我的舞步終於有觀眾了。", "midsummer", "selftauren", nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬篝火！還有我倖存的眉毛！", "midsummer", nil, "shout", w = 4 },
    { "仲夏乾杯，熱鬧不嫌多！", "midsummer", nil, "shout", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "我去火邊獻醜啦，掰！", "midsummer", nil, "shout laugh", w = 4 },
    { "火焰節玩開一點，衣角顧好喔！", "midsummer", nil, "shout laugh", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！你這人比篝火還暖場！", "midsummer", nil, "shout laugh", w = 4 },
})
add("jovial", ALL, "manners", {
    { "身上帶著一股篝火的煙味", "midsummer", nil, "mourning", w = 4 },
})

-- hallowsend, rough
add("rough", MEET, "speech", {
    { "萬鬼節啦，敢整我試試看。", "hallowsend", "npc", "laugh", w = 4 },
    { "有糖沒有？交出來，別逼我動手整你。", "hallowsend", "npc", nil, w = 4 },
    { "路上遇到無頭騎士，別跟他搭話。", "hallowsend", nil, nil, w = 4 },
    { "外頭的糖別亂吃，吃了變成什麼可沒人賠。", "hallowsend", "selfundead", nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬鬼敬怪，敬膽子大的！", "hallowsend", nil, "shout", w = 4 },
    { "喝！這杯裡應該沒有惡作劇。", "hallowsend", nil, "shout", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走啦，小心背後有南瓜。", "hallowsend", nil, "laugh", w = 4 },
    { "閃人。被整了別來哭。", "hallowsend", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "謝啦，比給糖還實在。", "hallowsend", nil, "laugh", w = 4 },
})
add("rough", MEET, "acts", {
    { "扮了個嚇人的鬼臉向{target}打招呼", "hallowsend", nil, "face mourning", w = 4 },
})

-- hallowsend, noble
add("noble", MEET, "speech", {
    { "萬鬼節安好，願惡作劇對您手下留情。", "hallowsend", nil, nil, w = 4 },
    { "此節紀念掙脫枷鎖之日，謹向您致意。", "hallowsend", nil, nil, w = 4 },
    { "南瓜燈火搖曳，別有一番風情。", "hallowsend", nil, nil, w = 4 },
    { "旅店備了糖果，您可曾嚐過？", "hallowsend", "selfundead npc undead", nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬自由，敬掙脫束縛的意志。", "hallowsend", nil, nil, w = 4 },
    { "願萬鬼節的歡笑，驅散一切陰霾。", "hallowsend", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辭，願今年的鬼怪不擾您清靜。", "hallowsend", nil, nil, w = 4 },
    { "就此別過，願您佳節盡興。", "hallowsend", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多謝您，佳節裡得此真心相助，實屬難得。", "hallowsend", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "如幽靈般悄然向{target}行了一禮", "hallowsend", nil, "body", w = 4 },
})

-- hallowsend, mysterious
add("mysterious", MEET, "speech", {
    { "萬鬼節裡，面具底下未必是熟人。", "hallowsend", nil, nil, w = 4 },
    { "無頭騎士的故事，有人只敢講一半。", "hallowsend", nil, nil, w = 4 },
    { "柳條人燒起來時，仔細聽。", "hallowsend", nil, nil, w = 4 },
    { "糖，還是惡作劇？選錯的人都不肯說後來怎樣了。", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬面具後面的那張臉。", "hallowsend", nil, nil, w = 4 },
    { "敬掙脫鎖鏈的那一刻。", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。身後若有笑聲，不是我。", "hallowsend", nil, nil, w = 4 },
    { "別回頭數南瓜，數目會不對。", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。這回沒有暗藏機關，我很意外。", "hallowsend", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "從南瓜燈的陰影裡向{target}招手", "hallowsend", nil, "hand", w = 4 },
})

-- hallowsend, jovial
add("jovial", MEET, "speech", {
    { "萬鬼節快樂！不給糖我就……再問一次！", "hallowsend", nil, "shout", w = 4 },
    { "這身打扮是過節用的嗎？好看喔！", "hallowsend", "npc undead", nil, w = 4 },
    { "我剛被一顆南瓜嚇到，它先瞪我的！", "hallowsend", nil, "shout", w = 4 },
    { "旅店老闆發糖耶！排隊了沒？", "hallowsend", "selfundead", "shout", w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬南瓜！它們今年笑得比我好看！", "hallowsend", nil, "shout", w = 4 },
    { "萬鬼節乾杯，喝完變什麼都不准怪我！", "hallowsend", nil, "shout", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "掰啦！我去找下一顆糖。", "hallowsend", nil, "shout laugh", w = 4 },
    { "路上被嚇到，記得叫大聲一點！", "hallowsend", "npc", "shout", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！這次居然不是整人耶！", "hallowsend", nil, "shout laugh", w = 4 },
})
add("jovial", MEET, "acts", {
    { "假裝頂著南瓜頭朝{target}手舞足蹈", "hallowsend", "selftauren mounted", "body mourning", w = 4 },
})

-- love, rough
add("rough", MEET, "speech", {
    { "愛就在身邊？別靠我太近就好。", "love", nil, nil, w = 4 },
    { "這幾天人人黏成一團，嘖。", "love", nil, nil, w = 4 },
    { "收到信物沒？沒有也別哭喪著臉。", "love", "npc", nil, w = 4 },
    { "這幾天連守衛都在收禮，稀奇。", "love", "guard", nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬那些肯忍受咱們的人。", "love", nil, nil, w = 4 },
    { "敬愛情，反正總得有人敬。", "love", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，別對著我拋媚眼。", "love", "npc", nil, w = 4 },
    { "回頭見。有喜歡的就直接講，扭捏個屁。", "love", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "謝啦。先講清楚，我可沒愛上你。", "love", nil, "laugh", w = 4 },
})
add("rough", ALL, "manners", {
    { "被香水味薰得渾身不自在", "love", "selfundead battle victory", nil, w = 4 },
})

-- love, noble
add("noble", MEET, "speech", {
    { "值此佳節，願您為人所念。", "love", nil, nil, w = 4 },
    { "愛意盈盈，願您亦得一份溫柔。", "love", "selfundead", nil, w = 4 },
    { "互贈信物之時，一句問候亦是心意。", "love", nil, nil, w = 4 },
    { "願您所思之人，也正思念著您。", "love", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬天下有情人，亦敬孤身之人。", "love", nil, nil, w = 4 },
    { "願真摯之情，歷久不渝。", "love", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辭了，願情誼常伴您身側。", "love", nil, nil, w = 4 },
    { "就此別過，願您不負心中所愛。", "love", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多謝您，這份善意我珍而重之。", "love", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "將手輕按胸前向{target}致意", "love", nil, "hand", w = 4 },
})

-- love, mysterious
add("mysterious", MEET, "speech", {
    { "空氣裡有點什麼。有人管那叫愛。", "love", nil, nil, w = 4 },
    { "每一件信物，都藏著一個沒說出口的名字。", "love", nil, nil, w = 4 },
    { "你袖裡那封信，是寫給誰的？", "love", "npc", nil, w = 4 },
    { "這幾天，眼神比話誠實。", "love", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那個沒敢說出名字的人。", "love", nil, nil, w = 4 },
    { "敬寫了又燒掉的信。", "love", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我先走。有些事不便旁觀。", "love", nil, nil, w = 4 },
    { "留意身後的目光。也許是好事。", "love", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。這份情怎麼還，且看緣分。", "love", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "目光像看穿了誰的心事", "love", "battle victory", "eyes", w = 4 },
})

-- love, jovial
add("jovial", MEET, "speech", {
    { "愛就在身邊！那它怎麼老是繞過我？", "love", nil, "shout", w = 4 },
    { "你今年收到幾個信物？我先說，我不比。", "love", nil, nil, w = 4 },
    { "到處甜蜜蜜，我快被膩倒啦！", "love", "selfundead", "shout laugh", w = 4 },
    { "守衛大哥都有人送禮，我輸得心服口服。", "love", "guard", nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬單身的各位！咱們自成一桌！", "love", nil, "shout", w = 4 },
    { "敬愛情！哪天它路過記得叫我！", "love", nil, "shout", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "掰啦！我去撿沒人要的信物。", "love", nil, "shout laugh", w = 4 },
    { "祝你桃花旺旺，挑不完喔！", "love", nil, "shout laugh", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！我差點就要寫情書給你了！", "love", nil, "shout laugh", w = 4 },
})
add("jovial", MEET, "acts", {
    { "朝{target}比了個大大的心形", "love", nil, "hand mourning", w = 4 },
})

-- children, rough
add("rough", MEET, "speech", {
    { "兒童週，嘴巴放乾淨點。", "children", "npc", nil, w = 4 },
    { "到處都是小鬼，走路看著腳下。", "children", nil, nil, w = 4 },
    { "小傢伙的問題多得要命，考得我滿頭大汗。", "children", nil, nil, w = 4 },
    { "對小的好一點，又不會少塊肉。", "children", "selfundead", nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬小鬼們，長大要比咱們耐打！", "children", nil, "shout", w = 4 },
    { "敬孩子。他們喝奶，咱們喝酒。", "children", "selfundead", nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，免得又被小鬼頭纏上。", "children", nil, nil, w = 4 },
    { "回頭見。別把孩子教壞了。", "children", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "謝啦，這事我會跟小鬼吹上一吹。", "children", nil, "laugh", w = 4 },
})
add("rough", ALL, "manners", {
    { "一副努力裝和善的彆扭樣", "children", "present battle victory", "face", w = 4 },
})

-- children, noble
add("noble", MEET, "speech", {
    { "兒童週安好，願孩子們笑顏常在。", "children", nil, nil, w = 4 },
    { "這一週理當屬於孩子，您說是嗎？", "children", nil, nil, w = 4 },
    { "見孤兒得人陪伴，著實令人寬慰。", "children", nil, nil, w = 4 },
    { "願每個孩子都能見識這廣闊世界。", "children", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬孩子們，敬他們的明日。", "children", nil, nil, w = 4 },
    { "願天下孤兒皆有歸處。", "children", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辭，願您與孩子們共度佳時。", "children", nil, nil, w = 4 },
    { "就此別過，願童稚的笑聲伴您左右。", "children", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多謝您，此舉堪為孩子們的榜樣。", "children", nil, nil, w = 4 },
})
add("noble", ALL, "manners", {
    { "舉止格外輕柔，像怕驚著孩童", "children", "battle victory", "body", w = 4 },
})

-- children, mysterious
add("mysterious", MEET, "speech", {
    { "孩子看得見大人裝作沒看見的事。", "children", nil, nil, w = 4 },
    { "兒童週裡，最小的嘴藏不住最大的秘密。", "children", nil, nil, w = 4 },
    { "有個孤兒盯著你很久了。別問我哪個。", "children", "npc", nil, w = 4 },
    { "今天隨手做的事，有個孩子會記一輩子。", "children", "night", nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那些還沒被世界教乖的眼睛。", "children", nil, nil, w = 4 },
    { "敬沒人講完的床邊故事。", "children", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我走了。小耳朵太多。", "children", nil, nil, w = 4 },
    { "說話當心，孩子在記。", "children", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。孩子們大概早料到你會幫忙。", "children", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "目光放低，像在留意矮處的動靜", "children", "battle victory", "eyes", w = 4 },
})

-- children, jovial
add("jovial", MEET, "speech", {
    { "兒童週快樂！我自己也想被帶出去玩。", "children", nil, "shout", w = 4 },
    { "小朋友問我天為什麼那麼高，救命！", "children", nil, "shout", w = 4 },
    { "帶孩子比打架還累，我認輸啦。", "children", "selfundead", "laugh", w = 4 },
    { "看到沒？到處都是比我講理的小傢伙。", "children", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬小搗蛋們！還有追得喘吁吁的大人！", "children", "selfundead", "shout", w = 4 },
    { "兒童週乾杯，偷喝果汁的我不追究！", "children", nil, "shout", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "掰啦！有個故事我還沒編完。", "children", nil, "shout laugh", w = 4 },
    { "玩得開心喔，別跟小朋友搶糖！", "children", nil, "shout laugh", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！我要叫小朋友跟你學！", "children", nil, "shout laugh", w = 4 },
})
add("jovial", MEET, "acts", {
    { "蹲低身子朝{target}扮了個鬼臉", "children", "mounted selftauren selfgnome selfdwarf short", "face body mourning", w = 4 },
})

-- fireworks, rough
add("rough", MEET, "speech", {
    { "砰砰砰的，講話都得用吼的！", "fireworks", nil, "shout", w = 4 },
    { "這煙火放得夠兇，我喜歡。", "fireworks", nil, nil, w = 4 },
    { "抬頭小心，掉下來的火星可不認人。", "fireworks", nil, nil, w = 4 },
    { "那麼多火藥拿來看好玩，真捨得。", "fireworks", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬那些響的！越響越好！", "fireworks", nil, "shout", w = 4 },
    { "煙火慶典，喝到耳朵嗡嗡叫。", "fireworks", nil, nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，找個看煙火的好地方。", "fireworks", nil, nil, w = 4 },
    { "回頭見。別拿鞭炮往人身上丟。", "fireworks", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "謝啦，爽快得跟沖天炮一樣。", "fireworks", nil, "laugh", w = 4 },
})
add("rough", MEET, "acts", {
    { "雙臂猛地一張朝{target}學煙火轟了一聲", "fireworks", "mounted", "hand body voice", w = 4 },
})

-- fireworks, noble
add("noble", MEET, "speech", {
    { "煙火慶典之際，願您盡興。", "fireworks", nil, nil, w = 4 },
    { "各大城煙火璀璨，各族同歡，實屬盛事。", "fireworks", nil, nil, w = 4 },
    { "艾澤拉斯歡慶佳節，謹向您道賀。", "fireworks", nil, nil, w = 4 },
    { "願您的喜悅如煙火般絢爛。", "fireworks", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬同慶此刻的各族賓朋。", "fireworks", nil, nil, w = 4 },
    { "願歡慶過後，情誼不散。", "fireworks", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辭了，願煙火為您添彩。", "fireworks", nil, nil, w = 4 },
    { "就此別過，願您長享歡樂。", "fireworks", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "您這份情，比漫天煙火還要明亮，多謝。", "fireworks", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "雙手比出煙火綻開的樣子向{target}道賀", "fireworks", nil, "hand", w = 4 },
})

-- fireworks, mysterious
add("mysterious", MEET, "speech", {
    { "聲響越大，越適合說悄悄話。", "fireworks", nil, nil, w = 4 },
    { "煙火亮起的一瞬，看清身邊是誰。", "fireworks", nil, nil, w = 4 },
    { "每一朵火花，都像在打暗號。", "fireworks", nil, nil, w = 4 },
    { "鐘點一到，天就開口了。", "fireworks", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那轉眼就熄的光。", "fireworks", nil, nil, w = 4 },
    { "敬爆響掩蓋住的那句話。", "fireworks", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "下一聲炸響時，我已經不在了。", "fireworks", nil, nil, w = 4 },
    { "去吧。餘燼會指路。", "fireworks", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。這事比火花留得久。", "fireworks", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "指了指高處向{target}遞了個眼色", "fireworks", nil, "hand eyes", w = 4 },
})

-- fireworks, jovial
add("jovial", MEET, "speech", {
    { "煙火慶典！我的耳朵已經請假了！", "fireworks", nil, "shout", w = 4 },
    { "每個鐘點都放煙火，脖子仰到痠啦！", "fireworks", "selfundead", "shout laugh", w = 4 },
    { "你說什麼？聽不見！反正快樂就對了！", "fireworks", nil, "shout", w = 4 },
    { "剛那一發是愛心嗎？還是炸歪的圓圈？", "fireworks", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬煙火！敬我還沒聾的那隻耳朵！", "fireworks", nil, "shout", w = 4 },
    { "砰！乾杯！跟上煙火的節奏！", "fireworks", nil, "shout", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "掰啦！下一發不能錯過！", "fireworks", nil, "shout laugh", w = 4 },
    { "玩得開心喔，火星燙到屁股要趕快跳！", "fireworks", "selftauren", "shout laugh", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！我想為你放一發最大的！", "fireworks", nil, "shout laugh", w = 4 },
})
add("jovial", ALL, "manners", {
    { "嘴裡不停模仿著咻咻砰砰", "fireworks", nil, "voice mourning", w = 4 },
})

-- noblegarden, rough
add("rough", MEET, "speech", {
    { "一群大人撅著屁股在草裡找蛋，像話嗎。", "noblegarden", nil, nil, w = 4 },
    { "貴族花園到了，踩到蛋可別賴我。", "noblegarden", nil, nil, w = 4 },
    { "找到幾顆了？拿來瞧瞧。", "noblegarden", "npc", nil, w = 4 },
    { "誰先撿到誰的，沒得商量。", "noblegarden", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬藏蛋的傢伙，藏得真夠賊。", "noblegarden", nil, nil, w = 4 },
    { "喝！喝完好接著找蛋。", "noblegarden", nil, "shout", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，草叢等著我翻呢。", "noblegarden", nil, nil, w = 4 },
    { "回頭見。敢搶我的蛋試試。", "noblegarden", "npc", nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "謝啦，下回撿到蛋分你半顆。", "noblegarden", nil, "laugh", w = 4 },
})
add("rough", MEET, "acts", {
    { "掂著手裡的彩蛋朝{target}一抬", "noblegarden", nil, "hand", w = 4 },
})

-- noblegarden, noble
add("noble", MEET, "speech", {
    { "貴族花園佳節，願您此行有所收穫。", "noblegarden", nil, nil, w = 4 },
    { "貴族花園裡，今日正是各族同遊。", "noblegarden", "night", nil, w = 4 },
    { "尋蛋之樂不分長幼，您可有興致？", "noblegarden", nil, nil, w = 4 },
    { "願您俯拾之間，皆是驚喜。", "noblegarden", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬這園遊之樂，敬同遊諸君。", "noblegarden", nil, nil, w = 4 },
    { "願藏起的美好，終能為人尋得。", "noblegarden", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辭，願您覓得精巧的彩蛋。", "noblegarden", nil, nil, w = 4 },
    { "就此別過，願花園之樂常隨。", "noblegarden", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多謝您，這番相助比彩蛋更為珍貴。", "noblegarden", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "托著一枚彩蛋向{target}欠身致意", "noblegarden", nil, "hand body", w = 4 },
})

-- noblegarden, mysterious
add("mysterious", MEET, "speech", {
    { "最好的蛋，藏在看過兩遍的地方。", "noblegarden", nil, nil, w = 4 },
    { "貴族花園裡，不是每顆蛋都想被找到。", "noblegarden", nil, nil, w = 4 },
    { "草葉動了。是風，還是有人先到？", "noblegarden", nil, nil, w = 4 },
    { "蛋殼裡裝的，搖一搖也猜不透。", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬還沒被發現的那一顆。", "noblegarden", nil, nil, w = 4 },
    { "敬藏東西的那雙手。", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我去看看石頭後面。別跟來。", "noblegarden", nil, nil, w = 4 },
    { "腳下留神。有些秘密很脆。", "noblegarden", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。藏著的善意，今天露了面。", "noblegarden", "night", nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "目光不時掃向草叢深處", "noblegarden", "inn battle victory city", "eyes", w = 4 },
})

-- noblegarden, jovial
add("jovial", MEET, "speech", {
    { "貴族花園快樂！我找蛋找到眼冒金星！", "noblegarden", nil, "shout", w = 4 },
    { "剛撿到一顆超漂亮的……石頭。", "noblegarden", nil, nil, w = 4 },
    { "你籃子裡是彩蛋吧？分一顆嘛！", "noblegarden", "npc", "shout", w = 4 },
    { "年輕英雄大顯身手的日子，我也算年輕吧？", "noblegarden", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬彩蛋！別坐到就好！", "noblegarden", nil, "shout", w = 4 },
    { "乾杯！祝大家籃籃滿載，一顆不破！", "noblegarden", nil, "shout", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "掰啦！有顆蛋在呼喚我！", "noblegarden", nil, "shout laugh", w = 4 },
    { "祝你一彎腰就撿到寶喔！", "noblegarden", nil, "shout laugh", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！這恩情比一籃蛋還大！", "noblegarden", nil, "shout laugh", w = 4 },
})
add("jovial", MEET, "acts", {
    { "捧著看不見的一窩蛋向{target}獻寶", "noblegarden", nil, "hand mourning", w = 4 },
})

-- lunar, rough
add("rough", MEET, "speech", {
    { "新年慶典了，對老人家客氣點。", "lunar", nil, nil, w = 4 },
    { "那群德魯伊辦起宴來倒是不含糊。", "lunar", nil, nil, w = 4 },
    { "長者的硬幣收好，別拿出來亮。", "lunar", "npc", nil, w = 4 },
    { "吵吵鬧鬧的，煙火加酒席，行。", "lunar", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬老傢伙們，能活這麼久算本事！", "lunar", nil, "shout", w = 4 },
    { "敬長者，願咱們也熬得出一臉皺紋。", "lunar", "selfundead selfelf", nil, w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，去給老前輩點個頭。", "lunar", nil, nil, w = 4 },
    { "回頭見。別讓長輩等太久。", "lunar", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "謝啦，你這份人情跟老酒一樣實在。", "lunar", nil, "laugh", w = 4 },
})
add("rough", MEET, "acts", {
    { "難得恭敬地向{target}抱了抱拳", "lunar", nil, "hand", w = 4 },
})

-- lunar, noble
add("noble", MEET, "speech", {
    { "新年慶典之際，願您得蒙長者庇佑。", "lunar", nil, nil, w = 4 },
    { "值此佳節，理當緬懷先輩的智慧。", "lunar", nil, nil, w = 4 },
    { "月光林地的歡慶，想必您亦有耳聞。", "lunar", nil, nil, w = 4 },
    { "敬老尊賢之時，亦向您問一聲安。", "lunar", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬長者，敬他們傳下的智慧。", "lunar", nil, nil, w = 4 },
    { "願昔日的勝利，永受傳頌。", "lunar", nil, nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辭，願長者的智慧為您引路。", "lunar", nil, nil, w = 4 },
    { "就此別過，願您福澤綿長。", "lunar", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多謝您，此番高誼頗有古人之風。", "lunar", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "依敬奉長者之禮向{target}深深一揖", "lunar", nil, "body", w = 4 },
})

-- lunar, mysterious
add("mysterious", MEET, "speech", {
    { "長者們開口之前，總先看看月亮。", "lunar", "morning day", nil, w = 4 },
    { "古老的魔物敗了。但歌裡少唱了一段。", "lunar", nil, nil, w = 4 },
    { "長者的硬幣，一面刻著過去。另一面呢？", "lunar", nil, nil, w = 4 },
    { "老人笑而不答的事，才是正題。", "lunar", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬記得太多的那些人。", "lunar", nil, nil, w = 4 },
    { "敬月光林地沒有寫下的故事。", "lunar", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我去聽老人說話。他們只說一次。", "lunar", nil, nil, w = 4 },
    { "去吧。有位長者或許在等你。", "lunar", "npc", nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。長者會說，這是緣。", "lunar", nil, nil, w = 4 },
})
add("mysterious", ALL, "manners", {
    { "神情彷彿聽見了古老的低語", "lunar", nil, "face", w = 4 },
})

-- lunar, jovial
add("jovial", MEET, "speech", {
    { "新年慶典快樂！長輩問起近況，快幫我擋一下！", "lunar", nil, "shout", w = 4 },
    { "我向長者求智慧，他叫我早點睡。", "lunar", nil, nil, w = 4 },
    { "宴席、煙火、老故事，三樣我全要！", "lunar", "selfundead", "shout", w = 4 },
    { "德魯伊辦的宴會，該不會只有樹葉吧？", "lunar", nil, nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬長者！敬他們講第八遍的故事！", "lunar", nil, "shout", w = 4 },
    { "乾杯！祝大家都活到鬍子拖地！", "lunar", "selfundead selfelf", "shout", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "掰啦！長輩又要講古了，我先溜！", "lunar", nil, "shout laugh", w = 4 },
    { "佳節愉快喔，記得向長輩裝乖！", "lunar", nil, "shout laugh", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！我要跟長者誇你三天！", "lunar", nil, "shout laugh", w = 4 },
})
add("jovial", MEET, "acts", {
    { "雙手抱拳朝{target}搖了三搖拜年", "lunar", nil, "body head mourning", w = 4 },
})

-- harvest, rough
add("rough", MEET, "speech", {
    { "收穫節了，想想那幾個回不來的。", "harvest", nil, "mourning", w = 4 },
    { "收穫節那一桌是留給倒下弟兄的，誰都別亂碰。", "harvest", nil, "mourning", w = 4 },
    { "咱們能好好吃喝，是有人拿命換的。", "harvest", "selfundead", "mourning", w = 4 },
    { "心裡惦著幾個名字。你也有吧。", "harvest", nil, "mourning", w = 4 },
})
add("rough", "toast", "speech", {
    { "敬沒回來的人。", "harvest", nil, "mourning", w = 4 },
    { "敬倒下的。喝，廢話免了。", "harvest", nil, "mourning", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，去桌邊站一會兒。", "harvest", nil, "mourning", w = 4 },
    { "回頭見。命留著，別逞能。", "harvest", "npc", "mourning", w = 4 },
})
add("rough", "thanks", "speech", {
    { "謝啦。肯伸手的人，我記得住。", "harvest", nil, "laugh mourning", w = 4 },
})
add("rough", ALL, "manners", {
    { "神色比平常沉了幾分", "harvest", nil, "face shout laugh", w = 4 },
})

-- harvest, noble
add("noble", MEET, "speech", {
    { "值此收穫節，願英靈受人銘記。", "harvest", nil, "mourning", w = 4 },
    { "為友捨身的勇士，理當受此一敬。", "harvest", nil, "mourning", w = 4 },
    { "盛筵虛席以待，令人肅然起敬。", "harvest", nil, "mourning", w = 4 },
    { "願您所懷念之人，安息無憂。", "harvest", nil, "mourning", w = 4 },
})
add("noble", "toast", "speech", {
    { "敬捨身護友的英雄。", "harvest", nil, "mourning", w = 4 },
    { "敬缺席之人，願其名不朽。", "harvest", nil, "mourning", w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辭，願先烈的勇氣與您同在。", "harvest", nil, "mourning", w = 4 },
    { "就此別過，願您珍重此身。", "harvest", nil, "mourning", w = 4 },
})
add("noble", "thanks", "speech", {
    { "多謝您，同袍相扶，正合今日追思之意。", "harvest", "night", "mourning", w = 4 },
})
add("noble", MEET, "acts", {
    { "右拳輕抵胸口向{target}肅然致意", "harvest", nil, "hand shout laugh", w = 4 },
})

-- harvest, mysterious
add("mysterious", MEET, "speech", {
    { "空著的座位，未必真的空著。", "harvest", nil, "mourning", w = 4 },
    { "收穫節的風裡，有人在點名。", "harvest", "inn", "mourning", w = 4 },
    { "有些名字，念出口就會有回音。", "harvest", nil, "mourning", w = 4 },
    { "倒下的人，比活著的記性好。", "harvest", nil, "mourning", w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬坐在我們看不見處的客人。", "harvest", nil, "mourning", w = 4 },
    { "敬那些沒能說完的話。", "harvest", nil, "mourning", w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "我去赴一場安靜的約。", "harvest", nil, "mourning", w = 4 },
    { "保重。名單不需要再長了。", "harvest", nil, "mourning", w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。逝者看見了。", "harvest", nil, "mourning", w = 4 },
})
add("mysterious", ALL, "manners", {
    { "視線停在空無一人之處片刻", "harvest", "battle victory", "eyes", w = 4 },
})

-- harvest, jovial
add("jovial", MEET, "speech", {
    { "收穫節了，敬完英雄，陪我坐一下吧。", "harvest", "npc", "mourning", w = 4 },
    { "笑著記住他們，他們大概比較喜歡。", "harvest", nil, "mourning", w = 4 },
    { "那一桌好菜是給英雄的，我忍得住，真的。", "harvest", "selfundead", "mourning", w = 4 },
    { "我認識的那幾位英雄，最愛聽人吵吵鬧鬧。", "harvest", nil, "mourning", w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬英雄們！願他們那邊也有好酒！", "harvest", nil, "shout mourning", w = 4 },
    { "這杯敬老朋友，不許哭喪著臉！", "harvest", nil, "shout mourning", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "走啦，我還欠某位英雄一個笑話。", "harvest", nil, "laugh mourning", w = 4 },
    { "好好過節喔，平平安安最要緊。", "harvest", nil, "laugh mourning", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "謝啦，有你這種夥伴，真好。", "harvest", nil, "laugh mourning", w = 4 },
})
add("jovial", MEET, "acts", {
    { "舉起一隻手向{target}溫和地笑了笑", "harvest", nil, "hand face shout laugh voice", w = 4 },
})

-- darkmoon, rough
add("rough", MEET, "speech", {
    { "馬戲團來了，我的銅板要保不住啦。", "darkmoon", nil, nil, w = 4 },
    { "那些遊戲八成有鬼，我敢打賭。", "darkmoon", nil, nil, w = 4 },
    { "去找占卜師沒？聽了別嚇哭。", "darkmoon", "npc", nil, w = 4 },
    { "希拉斯那傢伙又來撈錢了。", "darkmoon", nil, nil, w = 4 },
})
add("rough", "toast", "speech", {
    { "敬馬戲團，敬我輸掉的銅板！", "darkmoon", nil, "shout", w = 4 },
    { "喝！壯了膽再去玩一把。", "darkmoon", nil, "shout", w = 4 },
})
add("rough", "farewell", "speech", {
    { "走了，那攤子我還沒討回本。", "darkmoon", nil, nil, w = 4 },
    { "回頭見。別什麼帳篷都亂鑽。", "darkmoon", nil, nil, w = 4 },
})
add("rough", "thanks", "speech", {
    { "謝啦，比占卜師講話中聽。", "darkmoon", nil, "laugh", w = 4 },
})
add("rough", MEET, "acts", {
    { "拋著一枚銅板朝{target}一點頭", "darkmoon", nil, "hand head", w = 4 },
})

-- darkmoon, noble
add("noble", MEET, "speech", {
    { "暗月馬戲團蒞臨，您可曾往觀？", "darkmoon", nil, nil, w = 4 },
    { "戲團奇觀雲集，值得一遊。", "darkmoon", nil, nil, w = 4 },
    { "願命運之籤予您吉兆。", "darkmoon", nil, nil, w = 4 },
    { "那些考驗智慧與膽量的遊戲，想必難不倒您。", "darkmoon", nil, nil, w = 4 },
})
add("noble", "toast", "speech", {
    { "敬四方奇觀，敬同遊之樂。", "darkmoon", nil, nil, w = 4 },
    { "願命運眷顧今宵舉杯之人。", "darkmoon", "morning day", nil, w = 4 },
})
add("noble", "farewell", "speech", {
    { "告辭，願您遊園盡興。", "darkmoon", nil, nil, w = 4 },
    { "就此別過，願好運常伴。", "darkmoon", nil, nil, w = 4 },
})
add("noble", "thanks", "speech", {
    { "多謝您，得此相助，勝似抽得上籤。", "darkmoon", nil, nil, w = 4 },
})
add("noble", MEET, "acts", {
    { "如戲團司儀般向{target}展臂致禮", "darkmoon", nil, "hand body", w = 4 },
})

-- darkmoon, mysterious
add("mysterious", MEET, "speech", {
    { "占卜師的話，要過些日子才聽得懂。", "darkmoon", nil, nil, w = 4 },
    { "馬戲團帳篷的數目，好像每次都不一樣。", "darkmoon", nil, nil, w = 4 },
    { "你抽到的牌，早就在等你了。", "darkmoon", "npc", nil, w = 4 },
    { "暗月之下，輸贏都不是偶然。", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "toast", "speech", {
    { "敬那張沒翻開的牌。", "darkmoon", nil, nil, w = 4 },
    { "敬希拉斯·暗月藏在帽子裡的事。", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "命運在喚我了。我先走。", "darkmoon", nil, nil, w = 4 },
    { "簾子後面的事，別問太多。", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "多謝。占卜裡可沒提到你這一段。", "darkmoon", nil, nil, w = 4 },
})
add("mysterious", MEET, "acts", {
    { "指間翻著一張看不見的牌向{target}示意", "darkmoon", nil, "hand", w = 4 },
})

-- darkmoon, jovial
add("jovial", MEET, "speech", {
    { "暗月馬戲團來啦！我的零錢在發抖！", "darkmoon", nil, "shout laugh", w = 4 },
    { "占卜師說我會破財，還真準！", "darkmoon", nil, "shout", w = 4 },
    { "套圈圈我很行的，只是圈圈不聽話。", "darkmoon", nil, nil, w = 4 },
    { "看過戲團的奇珍異獸沒？我差點認親。", "darkmoon", "npc", nil, w = 4 },
})
add("jovial", "toast", "speech", {
    { "敬馬戲團！敬我清潔溜溜的口袋！", "darkmoon", nil, "shout", w = 4 },
    { "乾杯！祝大家抽到好籤！", "darkmoon", nil, "shout", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "掰啦！再玩最後一把，真的最後！", "darkmoon", nil, "shout laugh", w = 4 },
    { "去玩個痛快喔，贏了記得請客！", "darkmoon", "npc", "shout laugh", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "謝啦！你是我今年抽到的大獎！", "darkmoon", nil, "shout laugh", w = 4 },
})
add("jovial", MEET, "acts", {
    { "像變戲法般一抖手向{target}問好", "darkmoon", nil, "hand mourning", w = 4 },
})

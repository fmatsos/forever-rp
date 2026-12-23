local _, FRP = ...

-- Traditional Chinese (zhTW), written in the language for Taiwanese players: dev/LANGUAGES.md.
-- A line reads "<name>[manner，]act[，voiced manner]：「speech」". Acts and manners are predicates of the character, no subject.
-- Address: noble 您, the three other tones 你. Voices are shared by the four tones: no pronoun of address there unless the
-- tone is excluded or asked for.

---------------------------------------------------------------- Grammar

local grammar = {
    open = "：「", close = "」", date = "%Y/%m/%d", stop = "。", comma = "，", voiced = "，", mannerFirst = true, pairs = true, common = FRP.wordSet("一個 自己 一聲 起來 我們 沒有 什麼 這個 今天"), glued = true, list = "、",
    inn = { "旅店", "旅館", "酒館", "酒吧", "客棧" },
    forbidden = { "等級", "任務", "副本", "聲望", "玩家", "npc", "經驗值", "榮譽擊殺" },
}

-- Client titles, anywhere in the line under the name; the first match wins: a 供應商 or a 訓練師 of a trade is not a smith.
local roles = {
    anywhere = true,
    { "aubergiste", "旅店老闆", "旅館老闆", "酒保", "酒吧", "服務生" },
    { "banquier", "銀行" },
    { "ecurie", "管理員" },
    { "garde", "守衛", "衛兵", "衛士", "哨兵", "巡山人", "蠻兵", "守夜人" },
    { "marchand", "商", "軍需官" },
    { "pecheur", "釣魚" },
    { "maitre", "訓練師", "武器大師" },
    { "forgeron", "鐵匠", "鍛造師", "鑄造師", "鑄甲師" },
}

---------------------------------------------------------------- Interface

local ui = {
    HELP = "/frp：角色資料 | /frp journal：日誌 | /frp options：設定 | /frp help：說明 | probe：偵測用戶端 | rate：插件訊息速率測試（傳30則給自己） | ping [whisper <名字>|yell|party|guild]：請其他 Forever RP 使用者回應 | click：聊天測試視窗（會送出看得到的表情動作） | simulate：模擬地城與首領戰限制 | log：最近的紀錄",
    PROBE_DONE = "偵測結果已儲存（API %d/%d）。請重新載入介面或登出，再到伺服器上讀取。",
    PROBE_WAIT = "已傳訊息給自己，接下來 %d 秒內記錄回應。",
    RATE_DONE = "速率測試：送出 %d 則，接受 %d 則，收到 %d 則，首次遭拒：%s。",
    PING_SENT = "已送出 ping %s，頻道 %s（結果 %s）。",
    PONG = "%s 透過 %s 回應，耗時 %d 毫秒（Forever RP %s）。",
    NO_TARGET = "沒有選取玩家，也沒有輸入名字。",
    LOCKDOWN = "訊息目前遭封鎖（首領戰、PvP 對戰或受限地圖）。",
    CLICK_TITLE = "Forever RP：聊天測試",
    CLICK_PLAIN = "一般按鈕",
    CLICK_SECURE = "安全巨集",
    CLICK_HINT = "每個按鈕都會點頭並送出一行表情動作，附近的玩家看得到。",
    CLICK_TEXT = "緩緩點了點頭。",
    CLICK_RESULT = "點擊 %s：表情動作 %s，聊天訊息 %s，回傳 %d 次，封鎖 %d。",
    SIMULATE_START = "正在模擬限制（約15秒）。要測試身分辨識，請先選取一名玩家。",
    SIMULATE_DONE = "模擬結果已儲存，設定已還原。",
    SIMULATE_COMBAT = "戰鬥中無法執行，請在戰鬥結束後再試。",
    SHEET_TITLE = "Forever RP",
    WHY = "為什麼？",
    BACK = "返回",
    IDENTITY = "身分",
    GESTURES = "動作",
    STATUS_RP = "角色扮演中",
    STATUS_OPEN = "歡迎攀談",
    STATUS_HRP = "暫離角色",
    ID_NAME = "使用的名字（留白則用角色名）",
    ID_TITLE = "稱號",
    ID_LOOK = "第一眼印象（目前只有你自己看得到）",
    TONE_AUTO = "依性格決定",
    SAVE = "儲存",
    GESTURE_HINT = "寫下你自己的句子，一行一句，接在角色名之後，請以動詞開頭，說的話放在引號裡。留白則使用%s口吻的句子：\n%s",
    IGNORE = "忽略",
    REPLIES = "回應",
    TOKEN_ALL = "整個類別",
    RESET = "還原",
    REPLY_CURRENT = "建議：%s %s",
    REPLY_FROM_DEFAULT = "（預設）",
    REPLY_FROM_KIND = "（沿用類別）",
    REPLY_FROM_EMOTE = "（此表情專屬）",
    REPLY_EMOTES = "建議的遊戲表情（最多%d個）：",
    REPLY_GESTURES = "建議的動作：",
    REPLY_FULL = "表情最多%d個。",
    NEW_GESTURE = "新增",
    NEW_GESTURE_NAME = "我的動作 %d",
    DELETE = "刪除",
    CUSTOM_HINT = "自訂動作：在上方命名，再於下方寫下句子，一行一句，請以動詞開頭，說的話放在引號裡。",
    REPLY_TO = "也用來回應：",
    TODAY = "今天",
    YESTERDAY = "昨天",
    DAYS_AGO = "%d天前",
    MET_M = "你在%s遇見過他，那是%s的事。",
    MET_F = "你在%s遇見過她，那是%s的事。",
    COMPANION_M = "你的旅伴。",
    COMPANION_F = "你的旅伴。",
    WHY_HINT = "取消勾選，那件事就不再被人提起。隱藏的事蹟仍會影響性格。",
    WHY_AXES = "善／惡 %+.2f · 守序／混亂 %+.2f · 依據 %d 項",
    FACT_AXES = "善 %+d，守序 %+d",
    BEFORE_INSTALL = "安裝插件之前",
    SINCE = "自%s起",
    TOO_COMMON = "太過平常，沒人會提",
    TOO_EARLY = "現在提起還太早",
    NOTORIETY = "名氣 %d",
    SOURCE_HK = "榮譽擊殺 %d 次",
    SOURCE_DK = "非榮譽擊殺 %d 次",
    OPT_CHARACTER = "你的角色",
    OPT_STATUS = "狀態",
    OPT_STATUS_TIP = "暫離角色時，不提供動作和回應。另外兩種狀態目前效果相同。",
    OPT_TONE = "口吻",
    OPT_TONE_TIP = "你的動作文字的風格。",
    OPT_SHEET = "角色資料",
    OPT_OPEN = "開啟",
    OPT_TOOLTIPS = "提示資訊",
    OPT_LEGEND = "在你自己的提示資訊中顯示你的傳說",
    OPT_MET = "顯示你在哪裡遇見過其他玩家",
    JOURNAL = "日誌",
    JOURNAL_DAY = "第%d天",
    JOURNAL_MORNING = "清晨",
    JOURNAL_DAYTIME = "白天",
    JOURNAL_EVENING = "傍晚",
    JOURNAL_NIGHT = "夜裡",
    JOURNAL_WRITE = "書寫",
    JOURNAL_COPY = "複製",
    JOURNAL_COPY_HINT = "按Ctrl+C複製整本日誌。",
    JOURNAL_READ = "朗讀",
    JOURNAL_SAY = "說出（%d/%d）",
    JOURNAL_OPENS = "翻開筆記本，大聲唸了起來。",
    JOURNAL_BLANK = "書頁還是空白的。",
    JOURNAL_TITLE = "當日標題（可不填）",
    JOURNAL_CLICK = "點擊開啟",
    JOURNAL_SURE = "確定嗎？",
    JOURNAL_UNSAVED = "遊戲尚未儲存",
    JOURNAL_RELOAD = "儲存（/reload）",
    JOURNAL_ASK = "你的日誌中有遊戲尚未儲存的內容。現在儲存嗎？介面將會重新載入。",
    JOURNAL_LATER = "稍後",
    OPT_JOURNAL_ASK = "關閉時詢問是否儲存",
    OPT_JOURNAL_ASK_TIP = "遊戲只會在重新載入介面或登出時儲存插件資料。",
    JOURNAL_DRAFT = "插件寫的草稿：點擊可保留、修改或丟棄。",
    JOURNAL_KEEP = "保留",
    JOURNAL_DISCARD = "丟棄",
    MOVE_SHOWN = "身體動作：%s",
    OPT_MOVES = "身體動作",
    OPT_TELLING = "動作的表現方式",
    OPT_TELLING_TIP = "角色只有在使用遊戲內建的表情時才會動，而且聊天中總會出現遊戲自己的一行文字。每個動作都可以在「身體動作」頁單獨設定。",
    TELL_FULL = "身體動作和完整句子",
    TELL_FULL_TIP = "先是遊戲的一行，然後是你以 /e 說出的句子。",
    TELL_WORDS = "身體動作和話語",
    TELL_WORDS_TIP = "先是遊戲的一行，然後以 /說 只說出你的話。沒有話語的句子只做身體動作。",
    TELL_TEXT = "完整句子，不做身體動作",
    TELL_TEXT_TIP = "只有你以 /e 說出的句子，角色不動。",
    TELL_DEFAULT = "與「動作」頁相同：%s",
    MOVES_PICK = "會讓角色動起來的遊戲表情。勾選你想要的；勾選多個時每次隨機選用一個。",
    MOVES_AUTO = "與句子相配的身體動作，否則：%s。",
    MOVES_AUTO_OWN = "與句子相配的身體動作（如果有）。",
    MOVES_CHOSEN = "你的選擇：%s。",
    MOVES_NONE = "無身體動作：只以 /e 說出句子。",
    OPTIONS = "設定",
    OPT_LINES = "句子",
    LEGEND = "傳說",
    HIDDEN_FACT = "已隱藏",
    NO_GESTURE = "此刻沒有可做的動作：請選取一名玩家或友善的NPC。暫離角色時無法使用。",
    KEY_WHEEL = "開啟動作輪盤",
    KEY_GESTURE = "動作或回應 %d",
    OPT_WINDOWS = "視窗",
    OPT_JOURNAL_PLACE = "日誌的位置",
    OPT_PLACE_HEADER = "位置",
    OPT_PLACE = "動作顯示在",
    PLACE_BAR = "快捷列上方",
    PLACE_BAR_TIP = "始終在同一位置的面板，會隨你的快捷列移動。",
    PLACE_CHAT = "緊貼聊天視窗",
    PLACE_CHAT_TIP = "同樣的面板，放在閱讀表情的地方。",
    PLACE_TARGET = "目標框架上的按鈕",
    PLACE_TARGET_TIP = "頭像旁的一個按鈕，點擊開啟動作清單。",
    PLACE_WHEEL = "按鍵呼出的輪盤",
    PLACE_WHEEL_TIP = "按下按鍵才顯示動作；回應仍顯示在面板中。請在下方設定按鍵；在此之前動作也顯示在面板中。",
    OPT_KEYS = "按鍵設定",
    OPT_KEYS_TIP = "輪盤、前六個動作或回應、角色資料和日誌都可以設定按鍵。預設均未設定。",
    OPT_SIDE = "位置",
    SIDE_LEFT = "左側",
    SIDE_CENTER = "置中",
    SIDE_RIGHT = "右側",
    SIDE_TOP = "上方",
    SIDE_BOTTOM = "下方",
    SIDE_PORTRAIT = "頭像右側",
    SIDE_NAME = "名字上方",
    OPT_LOOK = "樣式",
    LOOK_NAMES = "圖示和名稱",
    LOOK_ICONS = "僅圖示",
    OPT_SIZE = "大小",
    OPT_GAP = "與快捷列的間距",
    OPT_REST = "滑鼠移開時的不透明度",
    OPT_BACK = "深色背景",
    OPT_WHEEL_OPEN = "按鍵方式",
    WHEEL_HOLD = "按住、指向、放開",
    WHEEL_PRESS = "按下，然後點擊",
    WHEEL_MOUSE = "滑鼠周圍",
    WHEEL_CENTER = "畫面中央",
    OPT_REPLIES_AT = "回應顯示在",
    OPT_REPLIES_AT_TIP = "對你做表情的人未必是你的目標，因此回應有單獨的位置。未被選取卻與你交談的NPC，對其可做的動作也顯示在那裡。",
    OPT_WHEN = "何時顯示",
    OPT_PLAYERS = "選取玩家時",
    OPT_NPCS = "選取友善NPC時",
    OPT_PANEL = "NPC與你交談時",
    OPT_BUBBLE = "對玩家表情的回應",
    OPT_BUBBLE_TIME = "回應停留秒數",
    OPT_GESTURE_TITLE = "在動作上方顯示名字",
    OPT_WHICH = "提供的動作",
    OPT_WORDS = "你說的話",
    OPT_SPEECH = "伴隨動作的話語",
    OPT_SPEECH_TIP = "自我介紹時總會說出名字。",
    OPT_ALLUSIONS = "提及你的傳說",
    OPT_ALLUSIONS_TIP = "在問候和祝酒時提及；絕不提及已隱藏的事蹟。",
    OFTEN_NEVER = "從不",
    OFTEN_FEW = "很少",
    OFTEN_SOME = "有時",
    OFTEN_MANY = "經常",
    OPT_ON_BAR = "也在對目標的動作中提供",
    OPT_FACTS = "提示資訊中講述的事蹟數量",
    OPT_DRAFTS_ON = "書寫草稿",
    OPT_PROLOGUE = "序章",
    OPT_DEATHS = "你的死亡",
    OPT_REGIONS = "發現的地區與城市",
    OPT_PEOPLE = "遇見的人",
    OPT_DEEDS = "事蹟、專業與陣營",
    OPT_READ = "朗讀頻道",
    SIDE_NAME_LEFT = "名字左側",
    OPT_WHICH_TIP = "只在合適的時機提供：向陌生人自我介紹、與常打交道的人重逢、在旅店或城市舉杯、隊伍中的戰鬥。",
    OPT_NEXT = "點擊切換到下一個。",
    SAVED_ALONE = "自動儲存。",
    NPC = "NPC",
    OPT_DRAFTS = "日誌草稿",
    OPT_DRAFTS_TIP = "用淡墨記下你的角色經歷的事，由你保留或丟棄。暫離角色時不會記錄。",
    SOURCE_ZONES = "走過%d個地區",
}

---------------------------------------------------------------- Legend

local catalog = {}
local function tell(id, text, epithet, past) catalog[id] = { text = text, epithet = epithet, past = past } end

local cities = {
    [72] = { "暴風城的人們", "暴風城" }, [47] = { "鐵爐堡的矮人", "鐵爐堡" },
    [69] = { "達納蘇斯的夜精靈", "達納蘇斯" }, [54] = { "諾姆瑞根的地精", "諾姆瑞根" },
    [76] = { "奧格瑪的獸人", "奧格瑪" }, [81] = { "雷霆崖的牛頭人", "雷霆崖" },
    [68] = { "幽暗城的被遺忘者", "幽暗城" }, [530] = { "暗矛食人妖", "暗矛部族" },
}
for id, city in pairs(cities) do
    local people, of = city[1], city[2]
    tell("city" .. id .. "_honored", people .. "見到{他|她}，總是熱絡地招呼。")
    tell("city" .. id .. "_revered", people .. "很信得過{他|她}。")
    tell("city" .. id .. "_exalted", people .. "早把{他|她}當成自己人。", of .. "之友")
end

tell("argent_honored", "銀色黎明知道{他|她}靠得住。")
tell("argent_exalted", "{他|她}名列銀色黎明的勇士之中。", "黎明勇士")
tell("cenarion_honored", "塞納里奧議會的德魯伊提起{他|她}，語氣裡帶著敬意。")
tell("cenarion_exalted", "塞納里奧議會將{他|她}視為荒野的守護者。", "荒野守護者")
tell("timbermaw_friendly", "木喉要塞的熊怪肯讓{他|她}借道他們的土地。")
tell("timbermaw_exalted", "木喉要塞的熊怪待{他|她}如同族人。", "熊怪之友")
tell("timbermaw_hated", "木喉要塞的熊怪一提起{他|她}，想到的只有血債。")
tell("bloodsail_friendly", "血帆海盜把{他|她}當成朋友。")
tell("bloodsail_honored", "聽說{他|她}已經向血帆海盜宣誓效忠。", "血帆{兄弟|姊妹}")
tell("bootybay_hated", "在藏寶海灣，提起{他|她}的名字，沒有人不啐一口。")
tell("bootybay_exalted", "在藏寶海灣，{他|她}說要賒帳，店家二話不說就答應。")
tell("ravenholdt_honored", "有人私下說，{他|她}進得了拉文霍德莊園的門。")
tell("ravenholdt_exalted", "聽說拉文霍德對{他|她}再沒有半點秘密。", "拉文霍德之影")
tell("thorium_honored", "瑟銀兄弟會很看重{他|她}的手藝。")
tell("thorium_exalted", "瑟銀兄弟會已經接納{他|她}入會。", "瑟銀{兄弟|姊妹}")
tell("hydraxian_revered", "聽說海達希亞水元素肯把秘密託付給{他|她}。")
tell("zandalar_honored", "贊達拉部族認可{他|她}的本事。")
tell("darkmoon_exalted", "{他|她}是暗月馬戲團的老主顧。")
tell("nozdormu_honored", "聽說諾茲多姆的子嗣一直留意著{他|她}。")

local fields = { alterac = { "奧特蘭克山谷", 730, 729 }, warsong = { "戰歌峽谷", 890, 889 }, arathi = { "阿拉希盆地", 509, 510 } }
for key, field in pairs(fields) do
    for i = 2, 3 do tell(key .. "_" .. field[i], "{他|她}在" .. field[1] .. "的戰事中證明過自己。") end
end

tell("smith_1", { "常聽見{他|她}在鐵砧前敲敲打打。", "{他|她}那雙手，熟知鐵鎚的分量與爐火的熱度。" })
tell("smith_2", "{他|她}打出來的刀劍，一眼就認得出。", "鍛造大師")
tell("mining_1", { "{他|她}的雙手沾滿礦坑的塵土。", "常看見{他|她}扛著鶴嘴鋤從坑道裡回來。" })
tell("mining_2", "聽說{他|她}閉著眼睛也找得到礦脈。")
tell("herbs_1", "{他|她}認得路旁的各種藥草。")
tell("herbs_2", "沒有哪一株草木瞞得過{他|她}。")
tell("skinning_1", "{他|她}剝起獸皮乾淨俐落，一點也不糟蹋。")
tell("skinning_2", "老獵戶提起{他|她}那把剝皮刀，都要豎起拇指。")
tell("alchemy_1", "{他|她}的衣服帶著硫磺和藥瓶的氣味。")
tell("alchemy_2", "{他|她}調的藥劑，價比黃金。", "鍊金大師")
tell("enchanting_1", "{他|她}的指尖還留著符文的微光。")
tell("enchanting_2", "聽說{他|她}能把魔法封進鋼鐵裡。")
tell("engineering_1", "{他|她}手裡總有件工具，腦裡總有個點子。")
tell("engineering_2", "{他|她}那些發明，名聲一路傳到了加基森。")
tell("leather_1", "{他|她}的手上帶著鞣皮的味道。")
tell("leather_2", "{他|她}做的皮件，比起名坊毫不遜色。")
tell("tailoring_1", "{他|她}使得一手好針線。")
tell("tailoring_2", "{他|她}織的布料，連王宮裡都有人指名要。")
tell("cooking_1", "圍著營火時，大家都盼著{他|她}下廚。")
tell("cooking_2", "聽說沒有哪家旅店比得上{他|她}的手藝。")
tell("firstaid_1", { "{他|她}懂得怎麼包紮傷口。", "{他|她}身上總帶著繃帶。" })
tell("firstaid_2", "欠{他|她}一條命的，可不只一兩個人。")
tell("fishing_1", "常看見{他|她}在水邊握著釣竿。")
tell("fishing_2", "酒館裡總有人聊起{他|她}釣上的大魚。")

tell("hk_1", "{他|她}已經跟{enemy}交過手了。")
tell("hk_2", "跟{enemy}周旋多年的沙場老將。")
tell("hk_3", "{enemy}陣中，人人聽見{他|她}的名字都膽寒。", "{enemy}的剋星")
tell("dk_1", "有人指控{他|她}對無辜之人下過手。", nil, "有人指控{他|她}從前對無辜之人下過手。")
tell("dk_2", "聽說{他|她}手上沾著無辜者的血。", nil, "聽說{他|她}從前讓無辜者流過血。")
tell("q_deeprun_rats", "聽說{他|她}替礦道地鐵趕走了鼠群。", nil, "聽說很久以前，{他|她}替礦道地鐵趕走了鼠群。")
tell("q_vancleef", "聽說范克里夫倒下的時候，{他|她}就在現場。", nil, "聽說很久以前，范克里夫倒下的時候，{他|她}就在現場。")

local character = {
    [1] = { [1] = "正直忠義", [0] = "善良大方", [-1] = "慷慨卻不受拘束" },
    [0] = { [1] = "重規矩守秩序", [-1] = "教人捉摸不透" },
    [-1] = { [1] = "冷酷無情", [0] = "做事不擇手段", [-1] = "危險又無法無天" },
}

local P, V = {}, {}

---------------------------------------------------------------- 粗豪：直來直往，用「你」

P.rustre = {
acts = {
    { "併起兩指在額邊朝{cible}一揮", nil, "present", "main" },
    { "朝{cible}點了下頭", nil, nil, "tete" },
    { "朝{cible}揚了揚下巴", nil, nil, "tete" },
    { "對著{cible}含糊地咕噥一聲", nil, nil, "voix", mute = true },
   
    { "在{cible}面前停下腳步", nil, "monte", "corps", weak = true },
    { "大剌剌地往{cible}面前一站", nil, "monte pnj", "corps", weak = true },
    { "晃到{cible}身邊放慢了腳步", nil, "auberge monte pnj", "corps", weak = true },
    { "往{cible}肩上拍了一把", "connu", "monte trophaut pnj", "main contact corps" },
    { "朝{cible}大手一揮", nil, "present", "main" },
    { "在褲腿上抹抹手再伸向{cible}", nil, "monte pnj", "main contact" },
    { "把{cible}從頭到腳打量了一遍", "inconnu", "pnj", "yeux", weak = true },
    { "叉著腰瞧著{cible}", nil, "monte", "main yeux", weak = true },
    { "坐在鞍上朝{cible}點了下頭", "monte", nil, "tete", w = 2 },
    { "敲敲桌面招呼{cible}", "auberge", "monte pnj", "main", w = 2 },
    { "把手肘往{cible}的櫃檯上一擱", "comptoir", "monte", "corps main", weak = true, w = 2 },
    { "站在一旁等{cible}放下鐵鎚", "forgeron", "monte", "yeux", weak = true, w = 2 },
    { "朝{cible}豎起拇指咧嘴一笑", "ami", "pnj", "main mine", w = 2 },
},
manners = {
    { "板著一張臉", nil, "ami", "mine" }, { "咧嘴一笑", nil, nil, "mine" }, { "一臉嫌麻煩的樣子", nil, "ami present", "mine" },
    { "雙臂抱胸", nil, nil, "main" }, { "揉了揉鼻子", nil, nil, "main" }, { "瞇起眼睛", "inconnu", nil, "yeux" },
    { "掩不住滿臉高興", "ami", nil, "mine", w = 2 }, { "呵出一口白氣", "froid", nil, "froid", w = 2 },
    { "抹了把汗", "chaud", nil, "main chaud", w = 2 }, { "硬吞下一個呵欠", "matin", nil, "voix", w = 2 },
    { "搔了搔鬍子", "barbe", nil, "main", w = 2 }, { "揉著惺忪睡眼", "nuit", nil, "main yeux", w = 2 },
    { "拍掉手上的煤灰", "forge", nil, "main metier", w = 2 }, { "鬆了鬆肩膀", nil, "monte", "corps" },
    { "粗聲粗氣地說", nil, nil, "voix", voiced = true },
    { "乾脆地說", nil, nil, "voix", voiced = true },
    { "扯開嗓門喊道", nil, "moitauren moimort", "voix", voiced = true, loud = true },
},
speech = {
    { "喂，混得怎樣啊？" }, { "{salutation}。行了，客套話就這樣。", nil, "present" }, { "喲，還活著啊。", "connu", "pnj mort" },
    { "生面孔喔。從哪裡來的？", "inconnu", "pnj" }, { "迷路啦？一看就知道。", "inconnu dehors", "pnj" },
    { "杵在這裡發什麼呆？", nil, "pnj" }, { "氣色不錯嘛。", "connu", "pnj" }, { "又是你。這孽緣還真夠韌。", "connu" },
    { "沒出什麼事吧？有事就講。", "connu" }, { "來得好！坐啦，坐。", "ami auberge", "pnj monte", nil, w = 2 },
    { "看到你這張臉，整個人都活過來了。", "ami", "moimort" }, { "最近又跑去哪裡野了？", "connu", "pnj" },
    { "皮繃緊點，這地方可不好混。", "sombre", nil, nil, w = 2 }, { "冷死了，骨頭都要結冰了。", "froid", nil, "froid", w = 2 },
    { "熱成這樣，喉嚨快冒煙了。", "chaud", nil, "chaud", w = 2 }, { "三更半夜的，別一個人亂晃。", "nuit dehors", "pnj", nil, w = 2 },
    { "起得真早嘛。", "matin", "pnj" }, { "天都黑了，該去喝一杯啦。", "soir", "pnj auberge", nil, w = 2 },
    { "沒別的事，路過吭一聲。" }, { "缺什麼就喊一聲。", nil, "pnj" }, { "今天手氣怎樣？" }, { "別客氣，我又不咬人。" },
    { "個頭小小，架勢倒不小。", "petit inconnu", "moipetit pnj" }, { "脖子痠死了，蹲下來講話啦。", "grand moipetit", "pnj monte", nil, w = 2 },
    { "矮人跟矮人，講話就是爽快。", "nain moinain", nil, nil, w = 2 }, { "地精啊？走路得留神腳下了。", "gnome", "moignome pnj", nil, w = 2 },
    { "以精靈來說，你還算順眼。", "elfe inconnu", "moielfe pnj", nil, w = 2 }, { "這身板，一餐得吃掉多少啊。", "tauren", "moitauren pnj", nil, w = 2 },
    { "法師？別拿我練法術。", "mage", "pnj", nil, w = 2 }, { "叫你的惡魔離我遠一點。", "demoniste", "pnj", nil, w = 2 },
    { "你那頭野獸不咬人吧？", "chasseur", "pnj", nil, w = 2 }, { "手放在我看得到的地方，老實點。", "voleur", "pnj", nil, w = 2 },
    { "這身鐵皮亮得刺眼。", "maille", "pnj" }, { "哪天掛彩了，我第一個找你。", "soigneur", "pnj", nil, w = 2 },
    { "一看就是菜鳥，自己當心。", "jeune", "pnj ami connu", nil, w = 2 }, { "你這資歷，改天得跟你請教請教。", "aguerri", "pnj", nil, w = 2 },
    { "自己人，可別裝作不認識。", "guilde", nil, nil, w = 2 },
    { "我，{moi}。記牢了。", "present" }, { "叫我{moi}就行，省事。", "present" }, { "{moi}。多的就不說了。", "present" },
    { "{moi}。你呢？", "present inconnu" }, { "名字是{moi}，別給我叫錯。", "present" }, { "我叫{moi}，幸不幸會隨你。", "present" },
    { "生意還過得去吧？", "pnj comptoir", nil }, { "最近有啥新鮮事？", "pnj" }, { "喂，耽擱你一下。", "pnj" }, { "我又來啦。想我沒？", "pnj bienvu", nil, nil, w = 2 },
    { "忙你的，我不急。", "pnj" }, { "這裡還是老樣子嘛。", "pnj bienvu" }, { "問你件事，可以吧？", "pnj" },
    { "忙成這副德性啊。", "pnj" }, { "辛苦啦。", "pnj" },
    { "麥酒一杯，泡沫少一點。", "aubergiste", nil, nil, w = 2 }, { "還有空房嗎？我得瞇一下。", "aubergiste", nil, nil, w = 2 },
    { "幫我瞧瞧這傢伙，鈍得不像話。", "forgeron", nil, nil, w = 2 }, { "先講好，別坑我。", "marchand", nil, nil, w = 2 },
    { "有沒有看到什麼可疑的傢伙？", "garde", nil, nil, w = 2 }, { "幫我顧一下坐騎，手腳輕點。", "ecurie", nil, nil, w = 2 },
    { "教我兩招，我挨得住。", "maitre", nil, nil, w = 2 }, { "魚有上鉤嗎？", "pecheur", nil, nil, w = 2 },
    { "我寄的家當都還在吧？", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "一把摟住{cible}", nil, "monte trophaut", "main contact" }, { "用肩膀撞了{cible}一下", nil, "monte trophaut petit", "corps contact", weak = true },
    { "往{cible}背上重重一拍", nil, "monte trophaut", "main contact" }, { "一認出{cible}就樂得嘿了一聲", nil, nil, "voix", mute = true },
    { "張開雙臂朝{cible}走去", nil, "monte", "corps main" }, { "認出是{cible}後點了點頭", nil, nil, "tete", weak = true },
    { "朝{cible}招手叫人過來", nil, nil, "main", weak = true }, { "把{cible}的手握得嘎嘎作響", nil, "monte", "main contact" },
    { "替{cible}拖來一張椅子", "auberge", "monte", "main", w = 2 }, { "一看見{cible}就扯住韁繩", "monte", nil, "corps", weak = true, w = 2 },
},
manners = {
    { "一臉藏不住的高興", nil, nil, "mine" }, { "嘴角一歪", nil, nil, "mine" }, { "連力道都不收", nil, nil, "corps", after = "contact" },
    { "吸了吸鼻子", nil, nil, "voix" }, { "上下打量個夠", nil, nil, "yeux" },
},
speech = {
    { "總算回來啦！" }, { "還沒掛啊？", nil, "mort" }, { "怎麼拖到現在才來？" }, { "害我白擔心一場。" }, { "又看到你這張臉，真好。" },
    { "大人物總算駕到了。" }, { "就知道你會回來，早該下注的。" }, { "沒有你，悶得快發霉了。" }, { "上次我們聊到哪裡？" }, { "一點都沒變，真可惜。" },
    { "來，招了吧，這回又揍了誰？" }, { "坐下啦，看你累得跟狗一樣。", "auberge", "monte", nil, w = 2 },
    { "還是這麼一丁點大。", "petit", "moipetit", nil, w = 2 }, { "你是不是又長高了？脖子好痠。", "grand moipetit", nil, nil, w = 2 },
    { "你那惡魔還沒把你吞了啊？", "demoniste", nil, nil, w = 2 }, { "你那隻畜牲還好吧？", "chasseur", nil, nil, w = 2 },
    { "錢袋先還來，再給你抱。", "voleur", nil, nil, w = 2 }, { "族裡的人還在問起你呢。", "nain moinain", nil, nil, w = 2 },
    { "過來過來，有件事非講給你聽。" }, { "少了你吹牛，耳根子都生鏽了。" }, { "這陣子死到哪裡去了？" },
    { "你的位子一直給你留著。" }, { "沒人陪著發牢騷，難受得很。" }, { "就知道你命硬。", nil, "mort" },
} },
toast = {
acts = {
    { "拿酒杯往{cible}杯上鏘地一撞", nil, "monte", "main chope" }, { "朝{cible}高高舉起酒杯", nil, nil, "main chope" }, { "朝{cible}晃了晃手裡的酒壺", nil, nil, "main chope" },
    { "把一杯酒推到{cible}面前", "auberge", "monte", "main chope", w = 2 }, { "跟{cible}碰了個杯", nil, "monte", "main chope" },
    { "敬了{cible}一杯後仰頭喝乾", nil, nil, "main chope voix bu", mute = true }, { "替{cible}斟滿酒後舉杯相邀", nil, "monte", "main chope" },
    { "把酒囊遞給{cible}", nil, "auberge", "main chope" }, { "拿杯底敲著桌子給{cible}助興", "auberge", "monte", "main chope" },
},
manners = {
    { "一滴都沒灑", nil, nil, "corps" }, { "打出一聲響亮的嗝", nil, nil, "voix" }, { "拿袖子抹了抹嘴", nil, nil, "mine main" },
    { "灑得到處都是", "auberge", nil, "corps" }, { "半點規矩也不講", nil, nil, "mine" },
},
speech = {
    { "乾啦！" }, { "喝，喝了就舒坦了。" }, { "不准剩，一口乾掉！" }, { "敬先走一步的弟兄。" }, { "敬這把還撐得住的老骨頭！" },
    { "喉嚨燒得起來的才是好酒。" }, { "先喝再說。" }, { "下一杯算你的。" }, { "敬打完架還爬得回來的傢伙！" },
    { "看你渴得很，拿去。" }, { "喝慢點，你還嫩著呢。", "jeune" }, { "會喝酒的來了。", "nain", nil, nil, w = 2 },
    { "看看精靈扛不扛得住麥酒！", "elfe", "moielfe", nil, w = 2 }, { "杯子比你的頭還大啦。", "gnome", "moignome", nil, w = 2 },
    { "別對我的酒施法。", "mage", nil, nil, w = 2 }, { "天寒地凍，就靠這一味。", "froid", nil, "froid", w = 2 },
    { "熱成這樣，誰推得掉這杯？", "chaud", nil, "chaud", w = 2 }, { "最後一杯。好啦，倒數第二杯。", "nuit" }, { "敬我們公會的旗子！", "guilde", nil, nil, w = 2 },
    { "一杯敬你，一杯敬我。" }, { "喝光它，我再倒。" }, { "敬腳下走過的路。" }, { "敬有借有還的好朋友。" },
    { "敬屋頂、爐火和酒桶！", "auberge" }, { "明天的事明天再愁。" }, { "但願喉嚨永遠不乾！" }, { "先倒下的算輸。", "auberge" },
    { "不喝？那我替你喝。" }, { "趁還有口氣，喝！", nil, "moimort" },
} },
battle = {
acts = {
    { "在{cible}身旁把指節扳得喀喀響", nil, nil, "main" }, { "用手肘頂了頂{cible}", nil, "monte trophaut", "corps contact", weak = true },
    { "在{cible}身旁掂了掂手裡的武器", nil, nil, "main" }, { "往{cible}身邊一站", nil, "monte", "corps", weak = true },
    { "朝{cible}使了個眼色", nil, nil, "yeux" }, { "朝{cible}抬抬下巴指向前頭", nil, nil, "tete", weak = true },
    { "捶了{cible}肩頭一拳", nil, "monte trophaut", "main contact" }, { "朝{cible}咧嘴一笑", nil, nil, "mine", weak = true },
},
manners = {
    { "往掌心啐了口口水", nil, nil, "main" }, { "扭了扭脖子", nil, nil, "tete" }, { "盯著前方不放", nil, nil, "yeux mine" },
    { "一臉躍躍欲試", nil, nil, "mine" }, { "把護具束緊", nil, nil, "main" },
},
speech = {
    { "跟緊了！" }, { "別給我死在這裡。", nil, "mort" }, { "背後有我。", nil, "petit" }, { "上啊，讓他們吃點苦頭！" },
    { "腿軟的話現在講。" }, { "打完我請喝酒。" }, { "別逞英雄，聽到沒？" }, { "我左你右。" },
    { "準備好挨揍沒？我是說他們。" }, { "別把我那份也砍光了。" }, { "怕就站我後面。", nil, "aguerri grand" }, { "幹活了。" },
    { "咬緊牙關，挺住！" }, { "讓他們後悔爬出窩！" }, { "你盯著傷口，我盯著敵人。", "soigneur", nil, nil, w = 2 },
    { "法術瞄準點，別燒到我。", "mage", nil, nil, w = 2 }, { "你扛前面，我收尾。", "guerrier", nil, nil, w = 2 },
    { "菜鳥別衝太前面。", "jeune", nil, nil, w = 2 }, { "老手帶路，我跟著。", "aguerri", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "往{cible}背上重重一拍", nil, "monte trophaut", "main contact" }, { "跟{cible}一起高舉武器", nil, nil, "main" },
    { "朝{cible}豎起大拇指", nil, nil, "main" }, { "喘著粗氣朝{cible}點點頭", nil, nil, "tete voix" },
    { "一屁股坐下朝{cible}招手", nil, "monte", "corps main", weak = true }, { "朝{cible}咧開嘴笑", nil, nil, "mine" },
    { "上下檢查{cible}有沒有少塊肉", nil, "mort", "yeux", weak = true }, { "把水袋拋給{cible}", nil, nil, "main chope", weak = true },
},
manners = {
    { "喘得像頭科多獸", nil, nil, "corps voix" }, { "抹了一把臉", nil, nil, "main mine" }, { "一臉暢快", nil, nil, "mine" },
    { "甩了甩發麻的手臂", nil, nil, "main corps" },
},
speech = {
    { "痛快！" }, { "還喘氣吧？很好。", nil, "mort" }, { "打得不賴嘛。" }, { "就這點本事也敢來？" }, { "這筆帳算清了。" },
    { "指頭一根沒少吧？數數看。" }, { "我就說死不了。" }, { "剛才那一下，有你的！" }, { "收工，來喝！" }, { "躺一下不丟臉。" },
    { "下回手腳快一點。" }, { "活著就是賺到。", nil, "moimort" }, { "跟你搭檔，不壞。" }, { "累歸累，爽也是真爽。" },
    { "治得好，我這條命算你的。", "soigneur", nil, nil, w = 2 }, { "你那幾下法術，夠勁！", "mage", nil, nil, w = 2 },
    { "嫩歸嫩，膽子不小。", "jeune", nil, nil, w = 2 }, { "老手就是不一樣。", "aguerri", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "朝{cible}重重點了個頭", nil, nil, "tete" }, { "用拳頭碰了碰胸口向{cible}致意", nil, nil, "main corps" },
    { "朝{cible}抬了抬手", nil, nil, "main", weak = true }, { "往{cible}肩上拍了兩下", nil, "monte trophaut pnj", "main contact" },
    { "朝{cible}豎了豎拇指", nil, nil, "main" }, { "紅著耳根向{cible}彎了彎腰", nil, "monte", "corps" },
    { "朝{cible}看了好一會兒", nil, nil, "yeux", weak = true }, { "在鞍上朝{cible}揮了下手", "monte", nil, "main", weak = true, w = 2 },
},
manners = {
    { "搔著後腦勺", nil, nil, "main tete" }, { "彆彆扭扭地清了清喉嚨", nil, nil, "voix" }, { "難得正經起來", nil, nil, "mine" },
    { "眼神飄向一旁", nil, nil, "yeux" },
},
speech = {
    { "謝啦。" }, { "這份情，我記下了。" }, { "算我欠你一次。" }, { "幫大忙了，真的。" }, { "改天請你喝兩杯。" },
    { "夠意思！" }, { "有事儘管喊我。" }, { "不太會講好聽話，反正，謝了。" }, { "你這人不錯。" }, { "這下子我可欠你一回了。" },
    { "欠的我一定還。" }, { "多虧有你。" }, { "夠朋友。" }, { "不跟你客套，謝就是謝。" },
    { "貨色實在，謝啦。", "marchand" }, { "好手藝，謝了。", "forgeron" }, { "吃飽睡足，謝啦。", "aubergiste" },
    { "受教了，師父。", "maitre" }, { "守得好，辛苦了。", "garde" },
} },
farewell = {
acts = {
    { "朝{cible}揮揮手就走了", nil, "monte", "main depart", mute = true }, { "朝{cible}一擺手轉身就走", nil, "monte", "main depart corps", mute = true },
    { "朝{cible}一點頭便上路", nil, nil, "tete depart", mute = true }, { "朝{cible}抬了抬下巴道別", nil, nil, "tete" },
    { "拍了拍{cible}的肩膀", nil, "monte trophaut pnj", "main contact corps", weak = true }, { "朝{cible}舉手告辭", nil, nil, "main" },
    { "臨走前回頭看了{cible}一眼", nil, nil, "yeux tete", weak = true }, { "朝{cible}一扯韁繩掉轉方向", "monte", nil, "main", weak = true, w = 2 },
},
manners = {
    { "把行囊甩上肩", nil, "monte", "corps" }, { "伸了個懶腰", nil, "monte", "corps" },
    { "嘴裡哼著小調", nil, nil, "voix" },
},
speech = {
    { "走啦。" }, { "改天見。" }, { "別死啊。", nil, "mort" }, { "路上當心點。" }, { "下次輪你請。", nil, "pnj" }, { "閃了，有事再喊。", nil, "pnj" },
    { "後會有期啦。" }, { "別太想我。" }, { "自己保重，懶得收你的屍。", nil, "pnj mort" }, { "改天再聊。" },
    { "晚上眼睛放亮點。", "nuit" }, { "趁天色好，趕路去。", "matin dehors" }, { "風沙大，臉包好。", "chaud dehors", "pnj" },
    { "錢都讓你賺走了，走啦。", "marchand" }, { "爐火別熄啊。", "forgeron" }, { "床不錯，下回再來。", "aubergiste" },
    { "好好站你的崗。", "garde" }, { "練熟了再來找你。", "maitre" }, { "下次路過再來。", "pnj" },
    { "保重啦，朋友。" },
} },
} }

---------------------------------------------------------------- 高雅：鄭重有禮，用「您」

P.noble = {
acts = {
    { "向{cible}鄭重地點頭致意", nil, nil, "tete" },
    { "手撫胸口向{cible}致意", nil, nil, "main corps" },
    { "向{cible}欠身行禮", nil, "monte", "corps" },
    { "向{cible}舉手問安", nil, nil, "main" },
    { "在{cible}面前端正了站姿", nil, "monte", "corps", weak = true },
    { "側身讓路並向{cible}頷首", nil, "monte", "corps tete" },
    { "以目光向{cible}致意", nil, nil, "yeux" },
    { "低聲向{cible}道出祝禱", nil, nil, "voix", mute = true },
    { "從容地轉身面向{cible}", nil, "monte", "corps", weak = true },
    { "緩步走到{cible}面前", nil, "monte", "corps", weak = true },
    { "向{cible}伸出手鄭重一握", nil, "monte trophaut pnj", "main contact" },
    { "退後半步向{cible}施禮", nil, "monte", "corps" },
    { "在鞍上向{cible}頷首為禮", "monte", nil, "tete", w = 2 },
    { "起身迎向{cible}", "auberge", "monte pnj", "corps", w = 2 },
    { "靜靜等候{cible}忙完手邊的事", "comptoir", "monte", "yeux", weak = true, w = 2 },
    { "作勢脫盔向{cible}行禮", "moipaladin", nil, "main tete", w = 2 },
    { "屈膝與{cible}平視", "petit", "moipetit monte", "corps", weak = true, w = 2 },
},
manners = {
    { "不疾不徐", nil, nil, "mine" }, { "神情肅穆", nil, "ami", "mine" }, { "略顯拘謹", "inconnu", nil, "mine" },
    { "目光坦然", nil, "pnj", "yeux" }, { "挺直了背脊", nil, "monte", "corps" }, { "面帶淺淺笑意", "connu", nil, "mine" },
    { "滿面欣喜", "ami", nil, "mine", w = 2 }, { "攏了攏衣領", "froid", nil, "main froid", w = 2 },
    { "輕拭額上汗珠", "chaud", nil, "main chaud", w = 2 }, { "強掩倦意", "soir", nil, "mine" },
    { "輕輕擱下酒杯", "auberge", nil, "main chope", w = 2 }, { "撢去袖上的煤灰", "forge", nil, "main metier", w = 2 },
    { "鬆鬆挽著韁繩", "monte", nil, "main", w = 2 }, { "迎著晨光瞇起雙眼", "matin dehors", nil, "yeux", w = 2 },
    { "理了理衣襟", nil, nil, "main" },
    { "語氣溫和地說道", nil, nil, "voix", voiced = true, quiet = true },
    { "恭敬地說道", nil, nil, "voix", voiced = true, quiet = true },
    { "客氣地詢問", nil, nil, "voix", voiced = true, asks = true, quiet = true },
},
speech = {
    { "{salutation}。", nil, "present" }, { "{salutation}。但願沒有打擾到您。", nil, "present" }, { "願您平安順遂。", "dehors", "pnj" },
    { "可有我能效勞之處？", "inconnu", "pnj" }, { "您似乎正在尋路？", "inconnu dehors", "pnj" }, { "幸會，不勝榮幸。", "inconnu", "pnj" },
    { "能再次見到您，真好。", "connu" }, { "別來無恙？", "connu" }, { "見您安好，我便放心了。", "ami" },
    { "想不到能在此遇見摯友。", "ami" }, { "請坐，我很想聽聽您的經歷。", "ami auberge", "pnj monte", nil, w = 2 },
    { "同在一個屋簷下，也是緣分。", "auberge", "pnj", nil, w = 2 }, { "竟能在城中與您重逢。", "ville connu", "pnj", nil, w = 2 },
    { "身在此地，還請您多加提防。", "sombre", nil, nil, w = 2 }, { "天寒，請您保重身子。", "froid", nil, "froid", w = 2 },
    { "日頭毒辣，請莫忘了飲水。", "chaud", nil, "chaud", w = 2 }, { "夜已深了，請您當心。", "nuit dehors", "pnj", nil, w = 2 },
    { "願這個早晨為您帶來好運。", "matin", "pnj" }, { "忙了一整天，您辛苦了。", "soir" },
    { "特來向您問候。" }, { "願您前程光明。", nil, "pnj" }, { "但願您諸事順遂。" },
    { "可否請教尊姓大名？", "inconnu", "pnj" }, { "幸會，堅毅的矮人朋友。", "nain", "moinain pnj", nil, w = 2 },
    { "久聞地精巧思過人。", "gnome", "moignome pnj", nil, w = 2 }, { "謹向夜精靈的古老智慧致敬。", "elfe", "moielfe pnj", nil, w = 2 },
    { "謹向大地之母的子女致敬。", "tauren", "moitauren pnj", nil, w = 2 }, { "得遇同胞，心裡踏實多了。", "memepeuple", "pnj", nil, w = 2 },
    { "願聖光常伴您左右。", "paladin", "pnj", nil, w = 2 }, { "改日定要向您請教學問。", "mage", "pnj", nil, w = 2 },
    { "幸會，自然之友。", "druide", "pnj", nil, w = 2 }, { "您這身甲冑，令人安心。", "maille", "pnj" },
    { "有您這位醫者在側，眾人有福了。", "soigneur", "pnj", nil, w = 2 }, { "年紀尚輕便遠行，令人佩服。", "jeune", "pnj", nil, w = 2 },
    { "看得出您身經百戰。", "aguerri", "pnj", nil, w = 2 }, { "同在一面旗幟下，實在有幸。", "guilde", nil, nil, w = 2 },
    { "在下{moi}。", "present" }, { "請喚我{moi}。", "present" }, { "容我自我介紹，在下{moi}。", "present" },
    { "我是{moi}，很榮幸認識您。", "present" }, { "我的名字是{moi}，還望您記得。", "present" }, { "在下{moi}，敢問尊姓大名？", "present inconnu" },
    { "願您生意興隆。", "marchand" }, { "可否耽擱您片刻？", "pnj" }, { "百忙之中，打擾了。", "pnj" },
    { "承蒙您一如既往地款待。", "pnj bienvu", nil, nil, w = 2 }, { "可否向您打聽此地的消息？", "pnj" }, { "您辛苦了。", "pnj" },
    { "您的辛勞，我都看在眼裡。", "pnj bienvu" }, { "若您得閒，想請您幫個忙。", "pnj" },
    { "可否給我一間客房與一頓熱食？", "aubergiste", nil, nil, w = 2 }, { "能否請您看看我的裝備？", "forgeron", nil, nil, w = 2 },
    { "可否讓我看看貨品？", "marchand", nil, nil, w = 2 }, { "感謝您堅守崗位。", "garde", nil, nil, w = 2 },
    { "我的坐騎，可否託您照料？", "ecurie", nil, nil, w = 2 }, { "懇請您不吝指教。", "maitre", nil, nil, w = 2 },
    { "敢問今日漁獲如何？", "pecheur", nil, nil, w = 2 }, { "我想清點寄存之物，有勞了。", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "熱切地擁抱{cible}", nil, "monte trophaut", "main contact" }, { "以雙手握住{cible}的手", nil, "monte", "main contact" },
    { "滿面春風地迎向{cible}", nil, "monte", "corps mine" }, { "手撫胸口迎接{cible}", nil, nil, "main corps" },
    { "將手輕搭在{cible}肩上", nil, "monte trophaut", "main contact", weak = true }, { "一認出{cible}便停下腳步", nil, "monte", "corps yeux", weak = true },
    { "向{cible}深深頷首", nil, nil, "tete" }, { "請{cible}在身旁就座", "auberge", "monte", "main", weak = true, w = 2 },
    { "從鞍上傾身招呼{cible}", "monte", nil, "corps", w = 2 },
},
manners = {
    { "感慨萬千", nil, nil, "mine" }, { "眼裡盈滿笑意", nil, nil, "yeux mine" }, { "如釋重負地舒了口氣", nil, nil, "voix" },
    { "凝望良久", nil, nil, "yeux" }, { "喜形於色", nil, nil, "mine" },
},
speech = {
    { "您平安歸來了。" }, { "這些日子，我一直掛念著您。" }, { "我一直盼著重逢的這一天。" }, { "見您一切安好，甚慰。", nil, "mort" },
    { "這段時日您過得如何？" }, { "千金易得，故友難求。" }, { "我很想念您說的那些故事。" }, { "您的氣色很好。", nil, "mort" },
    { "我們的緣分，又續上了。" }, { "您的事情可還順利？" }, { "有您在側，心中踏實多了。" }, { "您的笑容一如往昔。" },
    { "還以為您不來了呢。" }, { "繞了一大圈，終究重逢。" }, { "您的席位，我一直留著。" },
    { "且飲一杯，敘敘別後之情。", "auberge", nil, nil, w = 2 }, { "您那頭夥伴，想必依然忠心？", "chasseur", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "向{cible}高舉酒杯", nil, nil, "main chope" }, { "與{cible}輕輕碰杯", nil, "monte", "main chope" },
    { "起身為{cible}舉杯", "auberge", "monte", "corps main chope", w = 2 }, { "朝{cible}略傾酒杯致敬", nil, nil, "main chope" },
    { "親手為{cible}斟滿酒杯", nil, "monte", "main chope" }, { "祝{cible}安康後一飲而盡", nil, nil, "main chope voix", mute = true },
    { "默默向{cible}遞上一杯", nil, nil, "main chope", mute = true }, { "手撫胸口向{cible}舉杯", nil, nil, "main chope corps" },
},
manners = {
    { "神色莊重", nil, nil, "mine" }, { "神態端莊", nil, nil, "corps" }, { "溫和一笑", nil, nil, "mine" }, { "閉目片刻", nil, nil, "yeux" },
   
},
speech = {
    { "敬您身體康健。" }, { "敬那些先行離去的人。" }, { "願彼此友誼長存。" }, { "謹以此杯，祝您平安。" },
    { "願好運常隨您的腳步。" }, { "敬所有勇者。" }, { "為今日的相逢乾杯。" }, { "敬故鄉盼著我們的人。" },
    { "請您賞臉飲下這杯。" }, { "願來日還能如此對飲。" }, { "敬我們守住的一切。" }, { "願榮耀照亮您的前路。" },
    { "敬重信守義的朋友。" }, { "敬我們旗幟的榮光！", "guilde", nil, nil, w = 2 },
    { "請飲此杯，暖暖身子。", "froid", nil, "froid", w = 2 }, { "天熱，請您潤潤喉。", "chaud", nil, "chaud", w = 2 },
    { "趁長夜未盡，再飲一杯吧。", "nuit" }, { "願此間爐火長明。", "auberge" },
} },
battle = {
acts = {
    { "在{cible}身旁舉起武器致意", nil, nil, "main" }, { "擋到{cible}身前握緊武器", nil, "monte aguerri", "main corps" },
    { "毅然向{cible}點頭", nil, nil, "tete" }, { "握拳抵胸望向{cible}", nil, nil, "main yeux", weak = true },
    { "用力按住{cible}的肩頭", nil, "monte trophaut", "main contact", weak = true }, { "站到{cible}身側", nil, "monte", "corps", weak = true },
    { "為{cible}默唸一段禱詞", nil, nil, "voix", mute = true }, { "舉手向{cible}示意時候到了", nil, nil, "main" },
},
manners = {
    { "目光堅定", nil, nil, "yeux" }, { "調勻了氣息", nil, nil, "corps" }, { "神色凜然", nil, nil, "mine" }, { "直視著敵陣", nil, nil, "yeux" },
},
speech = {
    { "我們一步也不退。" }, { "您的後背由我守護。", nil, "petit" }, { "請鼓起勇氣。" }, { "並肩上吧。" },
    { "願勝利與我們同在。" }, { "您準備好了嗎？" }, { "請讓我打頭陣。", nil, "aguerri" }, { "堂堂正正地一戰吧。" },
    { "切莫輕身犯險。" }, { "務必一同歸來。" }, { "我信得過您。" }, { "莫忘了我們要守護的人。" },
    { "時候到了。" }, { "請退到我身後。", nil, "aguerri" }, { "療傷之事，有勞您了。", "soigneur", nil, nil, w = 2 },
    { "後方就仰仗您的法術了。", "mage", nil, nil, w = 2 }, { "請與我並肩擋住敵鋒。", "guerrier", nil, nil, w = 2 },
    { "照平日所學去做便是。", "jeune", nil, nil, w = 2 }, { "我聽候您的號令。", "aguerri", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "手撫胸口向{cible}致敬", nil, nil, "main corps" }, { "收起兵刃向{cible}頷首", nil, nil, "main tete" },
    { "緊緊握住{cible}的手", nil, "monte trophaut", "main contact" }, { "仰望蒼穹後轉向{cible}", nil, nil, "tete yeux", weak = true },
    { "向{cible}投以敬佩的目光", nil, nil, "yeux", weak = true }, { "細看{cible}的臉色", nil, "mort", "yeux", weak = true },
    { "恭敬地向{cible}遞上水袋", nil, nil, "main chope", weak = true }, { "與{cible}一同舉起兵刃", nil, nil, "main" },
},
manners = {
    { "氣息未定", nil, nil, "corps" }, { "整了整衣甲", nil, nil, "main" }, { "如釋重負", nil, nil, "mine" }, { "閉上眼又緩緩睜開", nil, nil, "yeux" },
},
speech = {
    { "打得漂亮。" }, { "您平安無事就好。" }, { "有您同行，令人安心。" }, { "今日之勝，我當銘記。" },
    { "願逝者安息。" }, { "您可有受傷？" }, { "您的勇氣令人欽佩。" }, { "全賴上天眷顧。" },
    { "稍歇片刻再走吧。" }, { "此戰我畢生難忘。" }, { "這是眾人齊心之功。" }, { "總算度過難關了。" },
    { "您的身手當真凌厲。", "guerrier", nil, nil, w = 2 }, { "幸有您妙手回春。", "soigneur", nil, nil, w = 2 },
    { "您的法術教人嘆服。", "mage", nil, nil, w = 2 }, { "初出茅廬便有此膽識，難得。", "jeune", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "向{cible}深深一鞠躬", nil, "monte", "corps" }, { "手撫胸口向{cible}道謝", nil, nil, "main corps" },
    { "向{cible}頷首致謝", nil, nil, "tete" }, { "向{cible}鄭重表達謝忱", nil, nil, "corps" },
    { "以誠摯的目光望著{cible}", nil, nil, "yeux", weak = true }, { "以雙手握住{cible}的手致謝", nil, "monte trophaut pnj", "main contact" },
    { "低頭向{cible}致意", nil, nil, "tete" }, { "在鞍上向{cible}揚手致謝", "monte", nil, "main", w = 2 },
},
manners = {
    { "態度恭謹", nil, nil, "corps" }, { "展露溫暖的笑容", nil, nil, "mine" }, { "眼神懇切", nil, nil, "yeux" }, { "斟酌了一下字句", nil, nil, "voix" },
},
speech = {
    { "衷心感謝您。" }, { "此恩我不會忘記。" }, { "承蒙相助，獲益良多。" }, { "我欠您一份人情。" },
    { "他日定當報答。" }, { "感謝您的一番心意。" }, { "您的好意，我銘記於心。" }, { "若有需要，請儘管吩咐。" },
    { "真不知該如何謝您。" }, { "願您也得此福報。" }, { "您真是一位善心人。" }, { "承您大恩了。" },
    { "感謝您挑給我這般好貨。", "marchand" }, { "多謝您的好手藝。", "forgeron" }, { "承蒙款待。", "aubergiste" },
    { "您的教誨，我謹記在心。", "maitre" }, { "多虧您長年守護。", "garde" },
} },
farewell = {
acts = {
    { "向{cible}行禮後告退", nil, "monte", "corps depart", mute = true }, { "向{cible}揮手作別後啟程", nil, nil, "main depart", mute = true },
    { "向{cible}比了個祝福的手勢便離去", nil, nil, "main depart", mute = true }, { "向{cible}頷首道別", nil, nil, "tete" },
    { "向{cible}躬身辭行", nil, "monte", "corps" }, { "手撫胸口凝望{cible}", nil, nil, "main yeux", weak = true },
    { "依依不捨地握住{cible}的手", nil, "monte trophaut pnj", "main contact" }, { "臨行前回望{cible}", nil, nil, "yeux tete", weak = true },
},
manners = {
    { "面露不捨", nil, nil, "mine" }, { "稍作遲疑", nil, nil, "corps" }, { "把衣領理得整整齊齊", nil, nil, "main" },
    { "目光柔和", nil, nil, "yeux" },
},
speech = {
    { "期待再會。" }, { "願您一路順風。" }, { "請多保重。" }, { "願好運指引著您。" },
    { "容我先行告辭。" }, { "再見之前，願您安好。" }, { "今日一晤，我會珍藏於心。" }, { "願清風助您前行。", "dehors" },
    { "靜候您的佳音。", "ami", "pnj" }, { "祝您一夜好眠。", "nuit" }, { "願您有美好的一天。", "matin" },
    { "祝您財源廣進。", "marchand" }, { "願爐火長旺。", "forgeron" }, { "感謝款待，就此別過。", "aubergiste" },
    { "願您值守平安。", "garde" }, { "改日再來向您討教。", "maitre" }, { "路過時定當再來拜訪。", "pnj" },
    { "願您永遠行在聖光之中。", "paladin" },
} },
} }

---------------------------------------------------------------- 神秘：話中有話，冷淡簡短，用「你」

P.mysterious = {
acts = {
    { "意味深長地向{cible}點了點頭", nil, nil, "tete" },
    { "從陰影裡凝視著{cible}", nil, nil, "yeux tete", weak = true },
    { "朝{cible}在半空中劃了個記號", nil, nil, "main" },
    { "緩緩向{cible}攤開掌心", nil, nil, "main" },
    { "向{cible}露出若有似無的微笑", nil, nil, "mine" },
    { "以只有{cible}聽得見的聲音問候", nil, "trophaut monte", "voix", mute = true },
    { "先瞧了瞧{cible}腳邊的影子", "dehors", "nuit", "yeux", weak = true },
    { "悄無聲息地來到{cible}身旁", nil, "monte", "corps", weak = true },
    { "向{cible}豎指唇邊後才點頭招呼", nil, "pnj", "main tete" },
    { "彷彿久候多時般轉向{cible}", nil, "monte inconnu", "corps", weak = true },
    { "半闔著眼向{cible}頷首", nil, nil, "tete yeux" },
    { "撥弄著銅板瞥了{cible}一眼", nil, nil, "main yeux", weak = true },
    { "指尖輕點額角向{cible}示意", nil, nil, "main tete", weak = true },
    { "從鞍上俯視著{cible}", "monte", nil, "yeux", weak = true, w = 2 },
    { "在昏暗角落朝{cible}勾了勾手指", "auberge", "monte pnj", "main", weak = true, w = 2 },
    { "往{cible}面前擱下一枚銅板", "comptoir", "monte", "main", weak = true, w = 2 },
    { "隔著火光望向{cible}", "sombre", nil, "yeux", weak = true, w = 2 },
},
manners = {
    { "神色莫測", nil, nil, "mine" }, { "嘴角微微一勾", nil, nil, "mine" }, { "左右張望了一下", nil, nil, "yeux tete" },
    { "把臉偏向暗處", nil, nil, "tete" }, { "沉默了半晌", nil, nil, "voix" }, { "瞇起雙眼", "inconnu", nil, "yeux" },
    { "像是早已料到一般", "connu", nil, "mine" }, { "卸下幾分戒心", "ami", nil, "mine", w = 2 },
    { "呵出一縷白霧", "froid", nil, "froid", w = 2 }, { "躲著毒辣的太陽", "chaud dehors", "monte", "corps chaud", w = 2 },
    { "身影半沒在夜色中", "nuit dehors", nil, "corps", w = 2 }, { "指間轉著一株乾草藥", "herbes", "monte", "main metier", w = 2 },
    { "搓了搓指尖", nil, nil, "main" },
    { "壓低了聲音", nil, nil, "voix", voiced = true, quiet = true },
    { "幽幽吐出一句", nil, nil, "voix", voiced = true, quiet = true },
    { "意有所指地問道", nil, nil, "voix", voiced = true, asks = true },
},
speech = {
    { "{salutation}。風向變了。", nil, "present" }, { "你我相遇，未必是巧合。" }, { "這回，是我先看見你的。", "connu", "pnj" },
    { "生面孔。生面孔總帶著故事。", "inconnu", "pnj" }, { "你在找什麼？或是在躲什麼？", "inconnu" },
    { "路有很多條，你偏走了這一條。", "dehors", "pnj" }, { "又見面了。命運的線打了結。", "connu" },
    { "你看起來知道得比上次多。", "connu", "pnj" }, { "別來無恙。至少看起來如此。", "connu" },
    { "難得有張能信的臉。", "ami" }, { "坐下吧，牆也有耳朵，小聲些。", "ami auberge", "pnj monte", nil, w = 2 },
    { "有些話，只能對你說。", "ami" }, { "這裡的影子會聽人說話。", "sombre", nil, nil, w = 2 },
    { "寒氣裡有別的東西。", "froid", nil, "froid", w = 2 }, { "熱浪裡看到的，別全信。", "chaud", nil, "chaud", w = 2 },
    { "夜裡趕路的人，多半有秘密。", "nuit dehors", nil, nil, w = 2 }, { "清晨人少，藏得住不少事。", "matin dehors", nil, nil, w = 2 },
    { "天色暗了，話也好說了。", "soir" },
    { "我只是路過。或許不是。" }, { "你什麼也沒看見，對吧？" }, { "時機到了，你自會明白。" }, { "留神身後。只是個忠告。" },
    { "個子小的人，看得見桌子底下的事。", "petit", "moipetit pnj" }, { "矮人的嘴，撬得開嗎？", "nain", "moinain pnj", nil, w = 2 },
    { "地精的腦袋裡，藏著不少機關吧。", "gnome", "moignome pnj", nil, w = 2 }, { "精靈記得的事太多了。", "elfe", "moielfe pnj", nil, w = 2 },
    { "你的族人聽得見大地低語吧。", "tauren", "moitauren pnj", nil, w = 2 }, { "死過一回的人，看得比較清楚。", "mort", "pnj", nil, w = 2 },
    { "法術會留下痕跡，你的也是。", "mage", "pnj", nil, w = 2 }, { "你身邊跟著不止一道影子。", "demoniste", "pnj", nil, w = 2 },
    { "腳步很輕。同行？", "voleur", "pnj", nil, w = 2 }, { "聖光照不到的地方，你去過嗎？", "paladin", "pnj", nil, w = 2 },
    { "風裡的消息，你聽得懂嗎？", "chaman", "pnj", nil, w = 2 }, { "你聽得見樹的低語吧。", "druide", "pnj", nil, w = 2 },
    { "眼睛還很年輕，小心別被騙了。", "jeune", "pnj connu ami", nil, w = 2 }, { "你身上有很多往事的味道。", "aguerri", "pnj", nil, w = 2 },
    { "同一面旗下，也有各自的秘密。", "guilde", nil, nil, w = 2 },
    { "叫我{moi}。知道這些就夠了。", "present" }, { "{moi}。忘了也無妨。", "present" }, { "你可以喚我{moi}。", "present" },
    { "{moi}。至少今天是這個名字。", "present" }, { "名字是{moi}。別隨便對人提起。", "present" }, { "{moi}。你的名字，我或許早已知道。", "present inconnu" },
    { "最近可有不尋常的客人？", "pnj" }, { "你這裡聽得到不少風聲吧。", "pnj" }, { "借一步說話。", "pnj" }, { "你認得我。最好裝作不認得。", "pnj bienvu", nil, nil, w = 2 },
    { "老地方，老面孔。這樣很好。", "pnj bienvu" }, { "不急。我有的是耐心。", "pnj" }, { "有件事，想向你打聽。", "pnj" },
    { "你什麼都看在眼裡，對吧？", "pnj" },
    { "一間角落的房，別問名字。", "aubergiste", nil, nil, w = 2 }, { "這刃口，別問它砍過什麼。", "forgeron", nil, nil, w = 2 },
    { "有沒有不擺在檯面上的貨？", "marchand", nil, nil, w = 2 }, { "夜裡可曾聽見什麼動靜？", "garde", nil, nil, w = 2 },
    { "照看好牠，牠見過太多事。", "ecurie", nil, nil, w = 2 }, { "教我你沒教過別人的那一手。", "maitre", nil, nil, w = 2 },
    { "水底下，可有撈起過怪東西？", "pecheur", nil, nil, w = 2 }, { "我寄存的東西，沒人問起吧？", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "伸手與{cible}緊緊一握", nil, "monte", "main contact" }, { "難得地擁抱了{cible}", nil, "monte trophaut", "main contact" },
    { "向{cible}露出罕見的笑意", nil, nil, "mine" }, { "朝{cible}比了個舊日的暗號", nil, nil, "main" },
    { "默默在{cible}身旁站定", nil, "monte", "corps", weak = true }, { "一見{cible}便挑起了眉", nil, nil, "yeux mine", weak = true },
    { "朝{cible}緩緩點頭", nil, nil, "tete", weak = true }, { "用腳替{cible}勾出一張椅子", "auberge", "monte", "corps", w = 2 },
    { "勒住韁繩停在{cible}身旁", "monte", nil, "corps", weak = true, w = 2 },
},
manners = {
    { "眼底掠過一絲暖意", nil, nil, "yeux" }, { "像是毫不意外", nil, nil, "mine" }, { "環顧了一下四周", nil, nil, "tete" },
    { "輕輕吐了口氣", nil, nil, "voix" },
},
speech = {
    { "你果然回來了。" }, { "我夢見過這一刻。" }, { "還活著。很好。", nil, "mort" }, { "消失這麼久，想必有故事。" }, { "你不在時，影子替你守著。如今人回來了。" },
    { "上回的話，還沒說完。" }, { "我一直替你留著一個秘密。" }, { "風早就告訴我了。" }, { "你變了。眼神變了。" }, { "別問我怎麼知道你會來。" },
    { "能讓我放下戒心的人不多。" }, { "走了那麼多路，我們又碰上了。" }, { "你欠我一個故事。" }, { "活著回來，比什麼都好。", nil, "mort" },
    { "想你？也許吧。" }, { "有件事只有你能聽。" },
    { "老位子。背靠牆的那張。", "auberge", nil, nil, w = 2 }, { "你那個惡魔，還守著約定嗎？", "demoniste", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "朝{cible}無聲地舉杯", nil, nil, "main chope" }, { "讓杯緣輕輕碰上{cible}的杯子", nil, "monte", "main chope" },
    { "將一杯酒滑到{cible}面前", "auberge", "monte", "main chope", w = 2 }, { "隔著杯口望了{cible}一眼", nil, nil, "chope yeux", weak = true },
    { "什麼也不問便替{cible}斟酒", nil, "monte", "main chope" }, { "向{cible}舉杯後一口飲盡", nil, nil, "main chope voix", mute = true },
    { "把酒瓶默默遞給{cible}", nil, nil, "main chope" }, { "朝{cible}晃了晃杯中殘酒", nil, nil, "main chope", weak = true },
},
manners = {
    { "嘴角含著一抹笑", nil, nil, "mine" }, { "若有所思", nil, nil, "yeux" }, { "先抿了抿唇", nil, nil, "mine" },
    { "沉吟了一會兒", nil, nil, "corps" },
},
speech = {
    { "敬不能說出口的事。" }, { "敬缺席的人。" }, { "喝吧，沒下毒。這次沒有。" }, { "敬黑夜，它守口如瓶。" },
    { "敬那些沒人知道的勝仗。" }, { "酒後的話，我當沒聽見。" }, { "願你的秘密比你長壽。", nil, "mort" }, { "敬下一次重逢，不論在何處。" },
    { "敬還看不清的明天。" }, { "這一杯，敬舊債。" }, { "別問敬誰，喝就是了。" }, { "敬命運，免得它記恨。" },
    { "敬影子，它從不離棄誰。" }, { "一杯忘憂，兩杯露餡。" }, { "杯底見真章。" },
    { "暖暖手吧，寒夜還長。", "froid", nil, "froid", w = 2 }, { "熱天喝酒，最容易說溜嘴。", "chaud", nil, "chaud", w = 2 },
    { "敬同一面旗下的沉默。", "guilde", nil, nil, w = 2 },
} },
battle = {
acts = {
    { "在{cible}身旁緩緩拔出武器", nil, nil, "main" }, { "向{cible}遞去一個眼神", nil, nil, "yeux" },
    { "在{cible}身旁低聲唸誦", nil, nil, "voix", mute = true }, { "朝{cible}比出噤聲的手勢", nil, nil, "main", weak = true },
    { "與{cible}背靠背站定", nil, "monte trophaut petit", "corps contact" }, { "向{cible}微微頷首", nil, nil, "tete" },
    { "指了指前方讓{cible}留意", nil, nil, "main", weak = true }, { "悄悄移到{cible}側翼", nil, "monte", "corps", weak = true },
},
manners = {
    { "眼神驟然一冷", nil, nil, "yeux" }, { "屏住了氣息", nil, nil, "voix" }, { "面無表情", nil, nil, "mine" }, { "側耳聽著風聲", nil, nil, "tete" },
},
speech = {
    { "別出聲。" }, { "今天不是你的死期。大概。", nil, "mort" }, { "看清楚再動手。" }, { "暗處的動靜，我看著。" },
    { "倒下的不會是我們。" }, { "敵人不只眼前這些。" }, { "信我，就跟緊。" }, { "一擊就夠了。" },
    { "讓他們先露出破綻。" }, { "該了結了。" }, { "恐懼是好事，它讓人清醒。" }, { "後面有我。", nil, "aguerri" },
    { "記住退路在哪裡。" }, { "影子站在我們這邊。" }, { "你的傷藥與禱詞，備著吧。", "soigneur", nil, nil, w = 2 },
    { "法術留到最要緊的時候。", "mage", nil, nil, w = 2 }, { "別急著逞勇，年輕人。", "jeune", nil, nil, w = 2 },
    { "你見過的場面多，你先請。", "aguerri", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "拭淨兵刃後看向{cible}", nil, nil, "main yeux", weak = true }, { "向{cible}緩緩點了點頭", nil, nil, "tete" },
    { "默默檢視{cible}的傷勢", nil, "mort", "yeux", weak = true }, { "在{cible}身旁輕舉兵刃", nil, nil, "main" },
    { "朝{cible}露出淡淡笑意", nil, nil, "mine" }, { "拍了拍{cible}的手臂", nil, "monte trophaut", "main contact" },
    { "把水袋遞到{cible}手邊", nil, nil, "main chope", weak = true }, { "環顧四周後朝{cible}一頷首", nil, nil, "tete yeux" },
},
manners = {
    { "神情淡漠", nil, nil, "mine" }, { "不動聲色地收勢", nil, nil, "corps" }, { "望了望遠方", nil, nil, "yeux" }, { "長長吁出一口氣", nil, nil, "voix" },
},
speech = {
    { "結束了。暫時。" }, { "果然如我所料。" }, { "你藏了一手，我看見了。" }, { "塵埃落定。" },
    { "死者不會開口。這樣也好。", nil, "mort" }, { "活下來的人，才有故事可講。" }, { "走吧，血腥味會引來別的東西。" }, { "你比看上去難纏。" },
    { "命運今天放過了我們。" }, { "別高興得太早。" }, { "這筆帳，勾銷了。" }, { "你沒讓人失望。" },
    { "記住這一刻，然後忘掉它。" }, { "還有氣，就夠了。", nil, "mort" },
    { "你的手，救回的不只一條命。", "soigneur", nil, nil, w = 2 }, { "那道法術，不是誰都會的。", "mage", nil, nil, w = 2 },
    { "初生之犢，倒有幾分運氣。", "jeune", nil, nil, w = 2 }, { "老手出手，果然乾淨俐落。", "aguerri", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "向{cible}深深看了一眼", nil, nil, "yeux", weak = true }, { "手按心口向{cible}頷首", nil, nil, "main tete" },
    { "朝{cible}略一欠身", nil, "monte", "corps" }, { "向{cible}緩緩點頭致謝", nil, nil, "tete" },
    { "往{cible}掌心塞了一枚舊銅板", nil, "monte pnj", "main contact", weak = true }, { "對{cible}比了個致謝的手勢", nil, nil, "main" },
    { "朝{cible}露出感激的微笑", nil, nil, "mine" }, { "在鞍上向{cible}略一頷首", "monte", nil, "tete", w = 2 },
},
manners = {
    { "沉吟片刻", nil, nil, "voix" }, { "罕見地神色柔和", nil, nil, "mine" }, { "目光停留了片刻", nil, nil, "yeux" },
    { "把衣襟往身上一攏", nil, nil, "main corps" },
},
speech = {
    { "這份情，我不會忘。" }, { "暗處自有人記得你的好。" }, { "你我之間，又多了一份人情。" }, { "多謝。我很少說這兩個字。" },
    { "善意總會找到回家的路。" }, { "改日，我還你一個秘密。" }, { "記下了。" }, { "你不問緣由，很好。" },
    { "有朝一日，你會收到回禮。" }, { "欠你的，遲早奉還。" }, { "命運會記得這份情。" }, { "謝了。別聲張。" },
    { "你幫的比你知道的多。" }, { "難得有人肯費心。" },
    { "貨好，嘴也緊。謝了。", "marchand" }, { "好鐵能保命。謝了。", "forgeron" }, { "一夜無人打擾，多謝。", "aubergiste" },
    { "你教的，我不會外傳。", "maitre" }, { "有你守著，有人才能安睡。", "garde" },
} },
farewell = {
acts = {
    { "向{cible}一點頭便隱入人群", "ville", "monte", "tete depart", mute = true }, { "沒等{cible}開口便轉身離去", nil, "monte", "corps depart", mute = true },
    { "朝{cible}豎指唇邊後悄然離開", nil, "monte", "main depart", mute = true }, { "向{cible}微微欠身作別", nil, "monte", "corps" },
    { "朝{cible}劃了個護身的記號", nil, nil, "main" }, { "臨走前深深望了{cible}一眼", nil, nil, "yeux", weak = true },
    { "向{cible}輕輕頷首道別", nil, nil, "tete" }, { "掉轉坐騎時朝{cible}一瞥", "monte", nil, "yeux corps", weak = true, w = 2 },
},
manners = {
    { "拉緊了衣領", nil, nil, "main tete" }, { "神色如常", nil, nil, "mine" },
    { "欲言又止", nil, nil, "voix" },
},
speech = {
    { "我們還會再見。" }, { "路上別回頭。" }, { "就當沒遇見過我。" }, { "風起了，我該走了。", "dehors" },
    { "保重。自有人看顧著你。" }, { "下回見面，或許是別的地方。" }, { "願黑夜掩護你。", "nuit" }, { "時候未到，先行一步。" },
    { "慢走。岔路多。" }, { "別忘了我說的話。" }, { "後會有期。我說有，就有。" }, { "你知道上哪裡找我。不，你不知道。", nil, "pnj" },
    { "白天太亮，我不久留。", "matin" },
    { "今天的交易，不曾發生。", "marchand" }, { "讓爐火替你守著秘密。", "forgeron" }, { "房錢在桌上，別問去向。", "aubergiste" },
    { "眼睛放亮些，守衛。", "garde" }, { "下一課，改天再學。", "maitre" }, { "我該走了。替我留神風聲。", "pnj" },
} },
} }

---------------------------------------------------------------- 開朗：愛說笑、會自嘲，用「你」

P.jovial = {
acts = {
    { "朝{cible}用力揮了揮手", nil, "present", "main" },
    { "笑瞇瞇地向{cible}點頭", nil, nil, "tete mine" },
    { "蹦蹦跳跳地湊到{cible}跟前", "moipetit", "monte", "corps", w = 2 },
    { "朝{cible}誇張地行了個大禮", nil, "monte", "corps" },
    { "朝{cible}擠了擠眼", nil, nil, "yeux" },
    { "向{cible}露出燦爛的笑容", nil, nil, "mine" },
    { "拍著胸脯向{cible}打招呼", nil, nil, "main corps" },
    { "笑嘻嘻地擋在{cible}前頭", nil, "monte pnj", "corps mine", weak = true },
    { "晃到{cible}身邊探頭探腦", nil, "monte", "corps tete", weak = true },
    { "熱情地向{cible}伸出手", nil, "monte pnj trophaut", "main contact" },
    { "高高舉起雙手向{cible}打招呼", nil, nil, "main" },
    { "吹著口哨向{cible}走去", nil, "monte", "corps voix", weak = true },
    { "朝{cible}比了個大拇指", "connu", nil, "main" },
    { "在鞍上朝{cible}猛揮手", "monte", nil, "main", w = 2 },
    { "朝{cible}招手邀來同桌", "auberge", "monte pnj", "main", weak = true, w = 2 },
    { "趴在{cible}的櫃檯上", "comptoir", "monte", "corps", weak = true, w = 2 },
    { "踮起腳尖朝{cible}揮手", "moipetit", "monte", "main corps", w = 2 },
},
manners = {
    { "滿臉堆笑", nil, nil, "mine" }, { "樂呵呵的", nil, nil, "mine" }, { "眼睛一亮", nil, nil, "yeux" },
    { "嘴裡還哼著歌", nil, "present", "voix" }, { "差點被自己絆倒", nil, "monte", "corps" }, { "搓著雙手", nil, nil, "main" },
    { "高興得直跺腳", "ami", "monte", "corps", w = 2 }, { "凍得直打哆嗦", "froid", nil, "froid corps", w = 2 },
    { "熱得直搧風", "chaud", nil, "chaud main", w = 2 }, { "打了個長長的呵欠", "matin", nil, "voix", w = 2 },
    { "伸個懶腰舒展痠痛的身子", "soir", "monte", "corps", w = 2 }, { "捻著鬍子直笑", "barbe", nil, "main mine", w = 2 },
    { "肚子咕嚕叫了一聲", "auberge", nil, "ventre", w = 2 }, { "身上還帶著魚腥味", "peche", nil, "metier", w = 2 },
    { "興高采烈地嚷道", nil, "moitauren moimort", "voix", voiced = true, loud = true },
    { "笑著說", nil, nil, "voix mine", voiced = true },
    { "眨著眼問", nil, nil, "voix yeux", voiced = true, asks = true },
},
speech = {
    { "{salutation}！今天也活蹦亂跳的！", nil, "present moimort" }, { "嗨嗨！看這邊！" }, { "唷，老朋友！還記得我吧？", "connu", "pnj" },
    { "新面孔！太好了，我的笑話又能講了。", "inconnu", "pnj" }, { "你好啊！我不咬人，通常啦。", "inconnu", "pnj" },
    { "迷路了嗎？太巧了，我也是。", "inconnu dehors", "pnj" }, { "又碰面啦！是你跟蹤我，還是我跟蹤你？", "connu" },
    { "最近好嗎？看你紅光滿面的。", "connu", "pnj mort" }, { "今天是個適合闖禍的好日子！" },
    { "哎呀，我最想見的人來了！", "ami" }, { "快坐快坐，這攤算我的……一半。", "ami auberge", "pnj monte", nil, w = 2 },
    { "看到你，我連腳痠都忘了。", "ami", "monte" }, { "這裡的酒不錯，我試了好幾輪。", "auberge", "pnj", nil, w = 2 },
    { "城裡真熱鬧，荷包也跟著發抖。", "ville", "pnj", nil, w = 2 }, { "這鬼地方，幸好碰到活人。", "sombre", "mort", nil, w = 2 },
    { "冷得鼻子都要掉了！", "froid", "mort", "froid", w = 2 }, { "熱死啦，我快熟了！", "chaud", nil, "chaud", w = 2 },
    { "這麼晚還不睡？跟我一樣嘛。", "nuit", "pnj", nil, w = 2 }, { "早啊！我大概只醒了一半。", "matin", "pnj", nil, w = 2 },
    { "收工啦！雖然我也沒做什麼。", "soir", "pnj" },
    { "沒什麼事，就是想打個招呼。" }, { "笑一個嘛，不收錢。" }, { "有好玩的事記得叫我。" }, { "今天運氣不錯，遇到你了。" },
    { "小不點，走路可別被人踩到。", "petit", "moipetit pnj" }, { "上面的空氣好嗎？", "grand moipetit", "pnj", nil, w = 2 },
    { "矮人！快說你有帶酒。", "nain", "pnj", nil, w = 2 }, { "地精朋友！拜託這次別爆炸。", "gnome", "moignome pnj", nil, w = 2 },
    { "精靈耶！耳朵借看一下？不行喔？", "elfe inconnu", "moielfe pnj", nil, w = 2 }, { "好大的個子，下雨借我躲一下。", "tauren", "moitauren pnj", nil, w = 2 },
    { "食人妖朋友，今天也很有精神嘛！", "troll", "moitroll pnj", nil, w = 2 }, { "法師大人，變個點心出來吧？", "mage", "pnj", nil, w = 2 },
    { "你的惡魔會不會講笑話？", "demoniste", "pnj", nil, w = 2 }, { "你那夥伴真俊，借我摸一下？", "chasseur", "pnj", nil, w = 2 },
    { "我先摸一下錢袋。好，還在。", "voleur", "pnj", nil, w = 2 }, { "有聖光照著，晚上省燈油啦。", "paladin", "pnj", nil, w = 2 },
    { "治病的來了！我昨天那一跤還疼呢。", "soigneur", "pnj", nil, w = 2 },
    { "穿這麼重，走路不累喔？", "maille", "pnj" }, { "小老弟，有不懂的儘管問！", "jeune homme", "pnj", nil, w = 2 },
    { "前輩好！請多關照啊。", "aguerri", "pnj", nil, w = 2 }, { "自家人！快來讓我蹭一蹭好運。", "guilde", nil, nil, w = 2 },
    { "我叫{moi}，好記又好叫！", "present" }, { "{moi}來也！掌聲可以省了。", "present" }, { "在下{moi}，專長是迷路。", "present" },
    { "我是{moi}。你呢？快說快說！", "present inconnu" }, { "叫我{moi}就好，叫錯了也沒關係。", "present" }, { "{moi}！不是什麼大人物……暫時還不是。", "present" },
    { "老闆，生意興隆喔！", "marchand" }, { "有什麼八卦？快說給我聽。", "pnj" }, { "打擾一下，一下就好，大概。", "pnj" },
    { "我又來煩你啦！", "pnj bienvu", nil, nil, w = 2 }, { "每次來都有賓至如歸的感覺。", "pnj bienvu" }, { "今天心情如何呀？", "pnj" },
    { "辛苦啦！記得喘口氣。", "pnj" }, { "不趕不趕，我陪你聊。", "pnj" },
    { "老闆！最便宜的那種好酒！", "aubergiste", nil, nil, w = 2 }, { "有軟一點的床嗎？我的腰在抗議。", "aubergiste", nil, nil, w = 2 },
    { "我的傢伙又撞出缺口了，嘿嘿。", "forgeron", nil, nil, w = 2 }, { "有沒有便宜又耐用的？", "marchand", nil, nil, w = 2 },
    { "站崗很悶吧？聽個笑話？", "garde", nil, nil, w = 2 }, { "我的坐騎就拜託你，牠挑食喔。", "ecurie", nil, nil, w = 2 },
    { "師父，今天能不能放水一點？", "maitre", nil, nil, w = 2 }, { "釣到大的沒？還是只釣到靴子？", "pecheur", nil, nil, w = 2 },
    { "我的寶貝們沒有偷偷跑掉吧？", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "張開雙臂朝{cible}撲過去", nil, "monte trophaut", "main contact corps" }, { "一把抱住{cible}轉了半圈", nil, "monte trophaut moipetit tauren", "main contact" },
    { "朝{cible}直揮手", nil, nil, "main" }, { "跟{cible}響亮地擊了個掌", nil, "monte trophaut", "main contact" },
    { "一見{cible}就笑開了花", nil, nil, "mine" }, { "蹦到{cible}面前", nil, "monte", "corps", weak = true },
    { "朝{cible}大呼小叫地招手", nil, "moitauren moimort", "main voix", weak = true }, { "把{cible}拉到桌邊坐下", "auberge", "monte trophaut", "main contact", w = 2 },
    { "一瞧見{cible}就跳下鞍", "monte", nil, "corps", weak = true, w = 2 },
},
manners = {
    { "笑得合不攏嘴", nil, nil, "mine" }, { "兩眼發亮", nil, nil, "yeux" }, { "樂得手舞足蹈", nil, "monte", "main corps" },
    { "扯開嗓門大喊", nil, "moitauren moimort", "voix" },
},
speech = {
    { "你回來啦！想死你了！" }, { "稀客稀客！" }, { "我還以為你被龍叼走了。" }, { "快說，有沒有帶伴手禮？" },
    { "再不出現，我就要貼尋人啟事了。" }, { "看起來還是一樣帥，跟我差一點。", "homme" }, { "還是那麼漂亮，害我都緊張了。", "femme" },
    { "沒有你，笑話都沒人捧場。" }, { "來來來，從頭講給我聽！" }, { "四肢健全，很好很好。", nil, "mort" },
    { "今天非慶祝不可！" }, { "你瘦了？還是我胖了？", nil, "mort tauren" }, { "我就知道好事要上門了。" },
    { "你欠我的那頓飯，我可記著呢。" }, { "哈哈，活蹦亂跳的嘛！", nil, "mort" }, { "別跑，這次要聊個夠！" },
    { "老闆，拿兩個杯子來！", "auberge", "pnj", nil, w = 2 }, { "你的寵物還記得我嗎？", "chasseur", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "朝{cible}高舉酒杯晃了晃", nil, nil, "main chope" }, { "跟{cible}使勁碰杯", nil, "monte", "main chope" },
    { "站到椅子上向{cible}敬酒", "auberge", "monte grand", "corps chope", w = 2 }, { "替{cible}把酒倒到快溢出來", nil, "monte", "main chope" },
    { "向{cible}舉杯一飲而盡", nil, nil, "main chope voix bu", mute = true }, { "笑嘻嘻地把酒塞給{cible}", nil, "monte", "main chope mine" },
    { "舉著杯子朝{cible}擠眼", nil, nil, "chope yeux", weak = true }, { "把酒囊拋給{cible}", nil, "auberge", "main chope" },
},
manners = {
    { "灑了自己一身", nil, nil, "corps" }, { "滿足地打了個嗝", nil, nil, "voix", after = "bu" }, { "臉已經紅通通的", nil, "moimort", "mine" },
    { "清清喉嚨裝模作樣", nil, nil, "voix" }, { "唇邊沾著一圈白沫", nil, nil, "mine" },
},
speech = {
    { "乾杯！" }, { "喝啦喝啦！" }, { "敬好天氣、壞天氣和沒天氣！" }, { "敬你，敬我，敬付帳的那位！" },
    { "杯子裡可不准養魚喔！" }, { "祝大家荷包滿滿！" }, { "敬還沒闖完的禍！" }, { "第一杯敬友情，第二杯敬膽量。" },
    { "喝完這杯，我唱歌給你聽。" }, { "敬我們這兩個大人物！" }, { "一口氣，不准偷倒！" }, { "敬明天的宿醉！" },
    { "今朝有酒今朝醉！" }, { "敬跑得比敵人快的腿！" }, { "先乾為敬，你隨意，才怪。" },
    { "矮人請客？天下紅雨啦！", "nain", "moinain", nil, w = 2 }, { "地精也能喝？失敬失敬！", "gnome", "moignome", nil, w = 2 },
    { "暖暖身子，不然要結冰了！", "froid", nil, "froid", w = 2 }, { "這麼熱，就該喝冰涼的！", "chaud", nil, "chaud", w = 2 },
    { "敬我們公會最會喝的！就是我。", "guilde", nil, nil, w = 2 },
} },
battle = {
acts = {
    { "在{cible}身旁興沖沖地揮舞武器", nil, nil, "main" }, { "跟{cible}擊掌打氣", nil, "monte trophaut", "main contact" },
    { "朝{cible}擠眉弄眼", nil, nil, "yeux mine", weak = true }, { "朝{cible}比了個大拇指打氣", nil, nil, "main" },
    { "在{cible}身旁蹦來蹦去熱身", nil, "monte", "corps", weak = true }, { "朝{cible}秀了秀手臂肌肉", nil, "monte", "main corps", weak = true },
    { "向{cible}咧嘴一笑", nil, nil, "mine" }, { "鄭重其事地朝{cible}點點頭", nil, nil, "tete" },
},
manners = {
    { "雙腿發抖還要逞強", nil, "monte", "corps" }, { "一臉興奮", nil, nil, "mine" }, { "拍了拍自己的臉頰", nil, nil, "main" },
    { "哼起自編的戰歌", nil, nil, "voix" },
},
speech = {
    { "衝啊！" }, { "打贏的請吃飯！" }, { "我負責帥氣，你負責打。" }, { "別怕，我也怕！" },
    { "要是我跑了，記得跟上。" }, { "看我的，看好喔！" }, { "加油加油！" }, { "輸的人洗碗！" },
    { "我的幸運襪子穿好了，上吧！" }, { "讓他們見識見識！" }, { "受傷就喊，喊大聲一點。" }, { "打完再聊，別走喔！" },
    { "這次我絕對不睡著。" }, { "一、二、三，上！" }, { "醫生大人，我的小命交給你啦。", "soigneur", nil, nil, w = 2 },
    { "法師，來點大場面！", "mage", nil, nil, w = 2 }, { "你塊頭大，我躲你後面！", "grand moipetit", nil, nil, w = 2 },
    { "前輩，罩我一下！", "aguerri", nil, nil, w = 2 }, { "新來的，跟緊大哥我！", "jeune", "moifemme", nil, w = 2 },
} },
victory = {
acts = {
    { "跟{cible}大力擊掌", nil, "monte trophaut", "main contact" }, { "朝{cible}跳起得意的舞步", nil, "monte", "corps" },
    { "朝{cible}高舉雙手歡呼", nil, nil, "main voix" }, { "癱坐在地上朝{cible}傻笑", nil, "monte", "corps mine" },
    { "朝{cible}豎起兩根大拇指", nil, nil, "main" }, { "朝{cible}誇張地鞠躬謝幕", nil, "monte", "corps" },
    { "繞著{cible}看有沒有缺手缺腳", nil, "monte mort", "yeux corps", weak = true }, { "把水壺塞到{cible}手裡", nil, nil, "main chope", weak = true },
},
manners = {
    { "喘得話都講不清", nil, nil, "voix" }, { "笑得肚子痛", nil, nil, "ventre mine" }, { "滿臉得意", nil, nil, "mine" },
    { "抹著滿頭大汗", nil, nil, "main" },
},
speech = {
    { "贏啦！" }, { "看到沒？看到沒！" }, { "我就說我們很強吧！" }, { "剛剛那招，我練了很久。騙你的。" },
    { "活著真好，肚子還會餓。", nil, "moimort" }, { "走走走，慶功去！" }, { "好險好險，腿都嚇軟了。" }, { "你太神啦！" },
    { "這件事我要吹一輩子。" }, { "下次讓敵人排好隊。" }, { "沒受傷吧？有的話別嚇我。" }, { "默契滿分！" },
    { "我閉著眼都能贏。剛才就閉了。" }, { "讓我喘口氣啦。", nil, "moimort" },
    { "神醫！受我一拜！", "soigneur", nil, nil, w = 2 }, { "法師好猛，下次烤肉找你。", "mage", nil, nil, w = 2 },
    { "初生之犢不怕虎，讚喔！", "jeune", nil, nil, w = 2 }, { "薑果然是老的辣！", "aguerri", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "朝{cible}鞠了個差點摔倒的大躬", nil, "monte", "corps" }, { "雙手合十向{cible}道謝", nil, nil, "main" },
    { "笑嘻嘻地向{cible}點頭道謝", nil, nil, "tete mine" }, { "朝{cible}俏皮地眨了眨眼", nil, nil, "yeux", weak = true },
    { "握住{cible}的手猛搖", nil, "monte trophaut pnj", "main contact" }, { "拍著胸口朝{cible}猛點頭", nil, nil, "main corps tete", weak = true },
    { "向{cible}豎起兩根大拇指", nil, nil, "main" }, { "在鞍上向{cible}揮手致謝", "monte", nil, "main", w = 2 },
},
manners = {
    { "眼眶泛淚", nil, "moimort", "yeux" }, { "樂得嘴都歪了", nil, nil, "mine" }, { "不好意思地搔搔頭", nil, nil, "main tete" },
    { "誇張地吸了吸鼻子", nil, nil, "voix" },
},
speech = {
    { "謝啦謝啦！" }, { "你真是我的救星！" }, { "大恩大德，請你喝一杯！" }, { "這份人情我記在小本本上。" },
    { "好人有好報喔！" }, { "太感動了，我都想唱歌了。" }, { "有你真好！" }, { "下次換我罩你。" },
    { "謝謝！我欠你一頓好的。" }, { "你人也太好了吧！" }, { "幫大忙啦！" }, { "以後你的事就是我的事。" },
    { "嘿嘿，謝啦，下回換我。" }, { "感恩喔！" },
    { "老闆實在，下次還找你！", "marchand" }, { "這手藝，神了！謝啦。", "forgeron" }, { "吃飽喝足，謝謝招待！", "aubergiste" },
    { "謝謝師父，我會偷偷練習。", "maitre" }, { "守衛大哥辛苦啦，謝啦！", "garde homme" },
} },
farewell = {
acts = {
    { "一邊朝{cible}猛揮手一邊倒退著走", nil, "monte", "main depart", mute = true }, { "朝{cible}揮揮手一溜煙跑了", nil, "monte pnj", "main depart", mute = true },
    { "笑著朝{cible}揮手離去", nil, nil, "main depart mine", mute = true }, { "朝{cible}行了個花俏的禮", nil, nil, "main" },
    { "跟{cible}擊掌道別", nil, "monte trophaut pnj", "main contact" }, { "向{cible}用力揮手道別", nil, nil, "main" },
    { "回頭朝{cible}扮了個鬼臉", nil, nil, "mine tete", weak = true }, { "在鞍上扭身向{cible}道別", "monte", nil, "corps", w = 2 },
},
manners = {
    { "蹦蹦跳跳的", nil, "monte", "corps" }, { "吹起輕快的口哨", nil, nil, "voix" },
    { "揹起鼓鼓的行囊", nil, "monte", "corps" },
},
speech = {
    { "走啦走啦，下次見！" }, { "路上小心，別踩到陷阱！" }, { "要想我喔！" }, { "我走啦，不用哭。" },
    { "下次帶點心來找你。" }, { "後會有期，跑不掉的。" }, { "保重啊，吃飽睡好！" }, { "再會啦，好運黏著你！" },
    { "有空再聊，沒空也要聊。" }, { "一路順風，半路順酒！" }, { "好玩的事別先玩光喔。", nil, "pnj" }, { "閃人啦！" },
    { "晚安，別讓床蟲咬了。", "nuit" }, { "今天才剛開始，衝啦！", "matin" },
    { "下次算我便宜點喔！", "marchand" }, { "下回的缺口，還要麻煩你。", "forgeron" }, { "床很舒服，我差點不想走。", "aubergiste" },
    { "好好站崗，別打瞌睡喔！", "garde" }, { "師父保重，作業下次交。", "maitre" }, { "走囉，改天再來叨擾！", "pnj" },
} },
} }

---------------------------------------------------------------- 各族口吻（四種口吻共用：不帶稱呼，除非限定）

V.Dwarf = {
manners = {
    { "捋著鬍子", "barbe", nil, "main" }, { "拍了拍肚皮", nil, "noble", "main ventre" },
    { "扯著洪亮的嗓門說", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "願爐火常旺！" }, { "以我的鬍子起誓，幸會啊！", "moihomme" }, { "鐵爐堡向你問好啦！", nil, "noble" }, { "石頭夠硬，朋友夠真！" }, { "嘿！有麥酒的地方就有交情！" },
        { "願您腳下的岩石穩固。", "noble" } },
    present = { { "鐵爐堡的{moi}是也！" }, { "{moi}，石頭裡長大的。" }, { "我叫{moi}，矮人一個。", nil, "noble" }, { "{moi}，銅鬚的子民。" },
        { "記好啦，{moi}，千杯不倒的那個。", nil, "noble" } },
    friend = { { "老夥伴！鬍子都等白啦！", "moihomme" }, { "以鐵爐起誓，總算盼到啦！" }, { "這就是緣分，比秘銀還韌！" }, { "嗝！眼睛沒花吧，真是老朋友！", nil, "noble" },
        { "石頭會裂，交情不會。" } },
    toast = { { "敬鐵爐堡！" }, { "敬銅鬚一族！" }, { "乾啦！喝到爐火熄！", nil, "noble" }, { "敬麥酒、敬石頭、敬好交情！" }, { "嗝！再來一桶！", nil, "noble" } },
    battle = { { "為了卡茲莫丹！" }, { "讓斧頭講話吧！" }, { "像山一樣站穩！" }, { "鐵爐堡的子民不退半步！" }, { "敲碎他們的腦殼！", nil, "noble" } },
    victory = { { "哈哈！鐵打的就是耐用！", nil, "noble" }, { "這一仗夠配三桶酒！" }, { "祖先在上，贏啦！" }, { "打完收工，開桶！", nil, "noble" }, { "鬍子一根沒少！", "moihomme" } },
    thanks = { { "矮人記恩，比石頭記得久。" }, { "這恩情，我刻在石頭上！", nil, "noble" }, { "以我的鬍子起誓，定當回報！", "moihomme" }, { "哎唷，夠意思！", nil, "noble" }, { "鐵爐堡不忘這份情。" } },
    farewell = { { "爐火照著回家的路！" }, { "腳下踩穩，別撞到頭！", nil, "noble" }, { "下回酒館見！" }, { "願群山護佑一路。" }, { "別讓酒杯空著啊！" } },
},
}

V.Gnome = {
manners = {
    { "推了推護目鏡", nil, nil, "main yeux" }, { "扳著手指盤算", nil, nil, "main mine" },
    { "連珠炮似地說道", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "幸會幸會！" }, { "齒輪順轉，天天順利！" }, { "嗨！根據計算，今天是好日子！" }, { "來個諾姆瑞根式的招呼！" }, { "很好！太好了！又認識一位！", "inconnu" },
        { "願您的發條永遠上得飽滿。", "noble" } },
    present = { { "{moi}，諾姆瑞根出身！" }, { "我是{moi}，個子小，點子多！" }, { "{moi}！名字短，好記！" }, { "敝人{moi}，業餘發明家。" },
        { "{moi}，不是小朋友，謝謝。", nil, "gnome nain noble" } },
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
    { "仰望天上的雙月", "nuit dehors", nil, "yeux tete" }, { "一手輕撫心口", nil, nil, "main" },
    { "以古老悠緩的語調說", nil, nil, "voix", voiced = true, quiet = true },
},
speech = {
    greet = { { "願伊露恩與你同在。", nil, "noble" }, { "願伊露恩與您同在。", "noble" }, { "月神照看著這次相遇。", nil, "rustre" }, { "願星光引路。" }, { "森林歡迎來客。" }, { "願自然的平衡常在。" } },
    present = { { "達納蘇斯的{moi}。" }, { "{moi}，泰達希爾枝葉下的子民。" }, { "吾名{moi}，伊露恩的孩子。" }, { "{moi}。月光認得這個名字。" },
        { "{moi}。活得夠久，名字倒不長。" } },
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
    { "敬了個標準的軍禮", nil, "monte", "main corps" }, { "爽朗地笑了笑", nil, nil, "mine" },
    { "用道地的王國腔調說", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "願聖光與你同在。", nil, "noble" }, { "願聖光與您同在。", "noble" }, { "聖光在上，幸會。", "inconnu" }, { "暴風城向你問好。", nil, "noble" }, { "願今日平安無事。" }, { "嘿，朋友！", "rustre" } },
    present = { { "暴風城的{moi}。" }, { "{moi}，暴風王國的子民。" }, { "在下{moi}，聯盟的一份子。" }, { "{moi}，艾爾文森林邊長大的。" },
        { "{moi}。父母取的，將就著叫。" } },
    friend = { { "聖光保佑，又見面了！" }, { "好久不見，老朋友。" }, { "看到熟面孔，心就定了。" }, { "好久好久，總算又見到面了。" },
        { "平安就是福，平安就好。" } },
    toast = { { "敬暴風城！" }, { "敬聯盟！" }, { "願聖光賜福這一杯。" }, { "敬家鄉的麵包與麥酒。" }, { "敬還在守夜的弟兄姊妹。" } },
    battle = { { "為了聯盟！" }, { "聖光指引我們！" }, { "以聖光之名！" }, { "為了暴風城，舉起劍來！" }, { "守住陣線！" } },
    victory = { { "聖光庇佑，贏了！" }, { "聯盟萬歲！" }, { "暴風城會以今日為榮。" }, { "讚美聖光，總算平安。" }, { "又能回家吃晚飯了。" } },
    thanks = { { "願聖光回報這份善心。" }, { "聯盟有這樣的人，是福氣。" }, { "感激不盡，聖光見證。" }, { "這份恩情，定當奉還。" }, { "好人一定有好報。" } },
    farewell = { { "願聖光照亮前路。" }, { "一路平安，聖光保佑。" }, { "暴風城的大門永遠敞開。" }, { "保重，後會有期。" }, { "路上當心迪菲亞那幫人。" } },
},
}

V.Orc = {
manners = {
    { "一拳捶在胸口", nil, nil, "main corps" }, { "露出獠牙一笑", nil, nil, "mine" },
    { "用低沉的喉音說", nil, nil, "voix", voiced = true, quiet = true },
},
speech = {
    greet = { { "力量與榮耀！" }, { "為了部落！" }, { "願戰斧常利。" }, { "血與榮耀，幸會。" }, { "有話直說，部落不繞彎子。", nil, "noble" },
        { "願榮耀與您同行。", "noble" } },
    present = { { "奧格瑪的{moi}！" }, { "{moi}，部落的戰士。" }, { "吾名{moi}，記住了。" }, { "{moi}，杜洛塔的紅土養大的。" },
        { "{moi}。看戰績認識我，比聽我講快。" } },
    friend = { { "戰友！先祖讓我們再會！" }, { "這身傷疤又多了幾道吧？", nil, "noble" }, { "活著回來的，才是真戰士。" }, { "血盟之誼，不分遠近。" },
        { "好！又能並肩喝一場了！" } },
    toast = { { "敬部落！" }, { "敬大酋長！" }, { "敬倒下的戰士，先祖收留。" }, { "敬力量與榮耀！" }, { "大口喝，部落不養小鳥胃！", nil, "noble" } },
    battle = { { "血與雷霆！" }, { "為了部落！殺！" }, { "不勝利，毋寧死！" }, { "讓大地記住我們的戰吼！" }, { "砸爛他們！", nil, "noble" } },
    victory = { { "部落勝利！" }, { "榮耀屬於部落！" }, { "先祖看見了這一戰。" }, { "敵人的血，敬大地。" }, { "戰歌今晚要唱到天亮！" } },
    thanks = { { "部落不忘恩情。" }, { "這份人情，以榮耀償還。" }, { "受人之助，獸人記一輩子。" }, { "夠義氣，謝了！", nil, "noble" }, { "這份情，我的斧頭記下了。" } },
    farewell = { { "力量與榮耀，再會！" }, { "願先祖看顧前路。" }, { "為了部落，活著回來。" }, { "願風沙不迷眼。" }, { "走吧，戰場上見！" } },
},
}

V.Troll = {
manners = {
    { "摸了摸獠牙", nil, nil, "main" }, { "踩著拍子輕晃", nil, "monte", "corps" },
    { "拖著悠哉的長音說", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "嘿呀，老兄。", "homme", "noble" }, { "嘿呀，朋友。" }, { "放輕鬆啦，神靈都看著呢。" }, { "好巫毒，好日子。" }, { "暗矛部族向你問好啦。", nil, "noble" },
        { "願神靈保佑您呀。", "noble" } },
    present = { { "暗矛部族的{moi}。" }, { "{moi}，打回音群島來的。" }, { "叫{moi}就對啦。", "homme", "noble" }, { "{moi}，略通巫毒之道。" },
        { "在下{moi}，暗矛的子孫。" } },
    friend = { { "嘿呀！神靈把人送回來啦！" }, { "老兄！還以為你進了哪口鍋！", "homme", "noble pnj" }, { "好久不見喔，身上沒被下咒吧？" }, { "緣分這東西，巫毒也算不準。" },
        { "看到熟面孔，心情就好。" } },
    toast = { { "敬暗矛！" }, { "敬神靈，也敬肚皮啦！" }, { "喝，把煩惱丟進海裡！" }, { "敬回音群島的浪花。" }, { "乾啦，老兄！", "homme", "noble" } },
    battle = { { "巫毒上身啦！" }, { "為了暗矛！" }, { "神靈餓了，餵飽祂們！" }, { "讓他們嚐嚐叢林的厲害！" }, { "別怕啦，有神靈罩著。" } },
    victory = { { "嘿嘿，巫毒靈得很！" }, { "暗矛贏啦！" }, { "神靈今晚吃得飽飽的。" }, { "部落厲害啦！" }, { "打完囉，該跳舞啦！" } },
    thanks = { { "謝啦，老兄。", "homme", "noble" }, { "這份情，神靈幫忙記著呢。" }, { "好心有好巫毒。" }, { "暗矛不忘朋友。" }, { "感謝啦，真的真的。" } },
    farewell = { { "神靈陪著走啦。", nil, "noble" }, { "慢慢走，別踩到迅猛龍啦。" }, { "再會啦，老兄。", "homme", "noble" }, { "願好巫毒一路相隨。" }, { "暗矛的門開著，再來喔。" } },
},
}

V.Tauren = {
accent = "calm",
manners = {
    { "鼻息沉沉", nil, nil, "voix" }, { "蹄子在地上輕踏一下", nil, "monte", "corps" },
    { "以低沉渾厚的嗓音說", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "願大地之母指引你。", nil, "noble" }, { "願大地之母指引您。", "noble" }, { "願風平，心也靜。" }, { "願先祖的智慧常在。" }, { "願蹄下的大地永遠堅實。" }, { "願今日如草原般安詳。" } },
    present = { { "雷霆崖的{moi}。" }, { "{moi}，大地之母的孩子。" }, { "吾名{moi}，莫高雷的草原養大的。" }, { "{moi}。慢慢記，不急。" },
        { "{moi}，血蹄的子民。" } },
    friend = { { "大地之母讓道路再度相合。" }, { "河流終究匯於大海。" }, { "季節輪轉，故友歸來。", nil, "rustre" }, { "心中的戰鼓因重逢而響。", nil, "rustre" }, { "見到故人，心頭一暖。" } },
    toast = { { "敬大地之母。" }, { "第一杯敬先祖。" }, { "願牧草常青。" }, { "敬營火旁的朋友。" }, { "敬風、敬水、敬大地。" } },
    battle = { { "大地之母護佑我們。" }, { "願先祖之靈與我們並肩。" }, { "如磐石般站定，如雷霆般前進。" }, { "為了大地，為了部落。" }, { "為了平衡而戰。" } },
    victory = { { "願大地重歸寧靜。" }, { "願逝去的靈魂回到大地懷抱。" }, { "感謝先祖庇佑。" }, { "平衡得以保全。" }, { "風暴過去了，草原依舊。", nil, "rustre" } },
    thanks = { { "願大地之母的祝福回報於你。", nil, "noble" }, { "願大地之母的祝福回報於您。", "noble" }, { "這份恩情，如樹根般深植。" }, { "此事當告知先祖。" }, { "願甘霖常潤善心。" }, { "牛頭人不忘恩義。" } },
    farewell = { { "願清風從背後相送。" }, { "願大地之母與你同行。", nil, "noble" }, { "願大地之母與您同行。", "noble" }, { "願先祖看顧每一步。" }, { "地平線那端再會。" }, { "慢行，大地會承載一切。" } },
},
}

V.Scourge = {
accent = "calm",
manners = {
    { "關節喀啦一聲", nil, nil, "corps" }, { "扶正鬆脫的下顎", nil, nil, "main mine" },
    { "用乾澀的嗓音說", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "黑暗女王看顧著你。", nil, "noble" }, { "黑暗女王看顧著您。", "noble" }, { "願死亡繞道而行，雖然遲了點。" }, { "願生者死者，皆得安寧。" }, { "願腐朽來得慢些。" }, { "我還沒爛光。你好。" } },
    present = { { "幽暗城的{moi}。" }, { "{moi}，墳裡爬回來的名字。" }, { "被遺忘者，{moi}。" }, { "墓碑上刻過的名字，{moi}。" },
        { "{moi}。不是鬼，不用尖叫。" } },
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
    { "以指尖試了試風向", nil, "auberge", "main" }, { "抬眼望向天邊", "dehors", nil, "yeux tete" },
    { "用輕盈悠揚的嗓音說", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "願清風相伴。" }, { "願長空永遠開闊。" }, { "願今日雲開見晴。" }, { "願風捎來好消息。" } },
    present = { { "天裔精靈{moi}。" }, { "{moi}，乘著微風島的風而來。" }, { "{moi}，天空下漂泊的名字。" }, { "風最先知道的名字，{moi}。" },
        { "{moi}。名字記好，別讓風吹走了。" } },
    friend = { { "風兜了一大圈，又回到此地。" }, { "散開的雲，終會再聚。" }, { "蒼天又牽起這段緣分。", nil, "rustre" }, { "是熟悉的風的氣息！" }, { "這陣子飛到哪片雲上去了？" } },
    toast = { { "敬遼闊的天空！" }, { "敬微風島！" }, { "敬風的朋友們！" }, { "願人人永不墜落！" }, { "飲下此杯，身輕如雲！" } },
    battle = { { "願風暴站在我方！" }, { "迅如疾風！" }, { "蒼天正看著這一戰！" }, { "願狂風迷住敵眼！" }, { "乘風而上！" } },
    victory = { { "風暴過去了！" }, { "榮耀歸於蒼天！" }, { "願風傳回捷報。" }, { "天空又放晴了！" }, { "一陣風，掃得乾乾淨淨！" } },
    thanks = { { "這份情，願化作順風回報。" }, { "願風把這樁善行傳向遠方。" }, { "願恩人的天空沒有烏雲。" }, { "這恩情可不像羽毛那麼輕。" }, { "這份人情，風會記著。" } },
    farewell = { { "願風再把人帶回來。" }, { "願一路順風。" }, { "雲的那頭再見！" }, { "願天路平穩。" }, { "別被風吹遠了。" } },
},
}

---------------------------------------------------------------- 各族在四種口吻裡各自的話

local function says(race, tone, gesture, ...)
    local list = V[race].speech[gesture]
    for _, line in ipairs({ ... }) do -- a text, or { text, needs, no }
        if type(line) == "string" then line = { line } end
        list[#list + 1] = { line[1], line[2] and (tone .. " " .. line[2]) or tone, line[3] }
    end
end

says("Dwarf", "noble", "greet", "矮人一族向您致意。")
says("Dwarf", "rustre", "greet", "喲，站穩啦，矮人來了。")
says("Dwarf", "rustre", "thanks", "好，這份人情算我欠的。")
says("Dwarf", "rustre", "farewell", "走了，別讓爐子涼了。")
says("Dwarf", "rustre", "friend", "你這傢伙，總算露臉了。")
says("Dwarf", "mysterious", "greet", "山底下的事，矮人聽得見。")
says("Dwarf", "mysterious", "friend", "老礦脈，總會再挖到。")
says("Dwarf", "mysterious", "thanks", "矮人的帳本上，記了一份人情。")
says("Dwarf", "mysterious", "farewell", "深處有路，各走各的。")
says("Dwarf", "jovial", "greet", "哈哈，看清楚，是我啦！")
says("Dwarf", "jovial", "friend", { "想你想到鬍子打結！", "moihomme" })
says("Dwarf", "jovial", "thanks", "太夠意思啦，下一輪我的！")
says("Dwarf", "jovial", "farewell", "走啦，腿短得早點出發！")

says("Gnome", "noble", "greet", "諾姆瑞根的子民向您問好。")
says("Gnome", "rustre", "greet", { "喂，往下看，這裡。", nil, "gnome nain" })
says("Gnome", "rustre", "friend", "零件還都在嘛。")
says("Gnome", "rustre", "thanks", "好，算你幫上了忙。")
says("Gnome", "rustre", "farewell", "走了，還有東西要修。")
says("Gnome", "mysterious", "greet", "有些公式，只能悄悄算。")
says("Gnome", "mysterious", "friend", "這次相遇，不在我的計算裡。")
says("Gnome", "mysterious", "thanks", "這個變數，我記下了。")
says("Gnome", "mysterious", "farewell", "有項實驗，不便多說。告辭。")
says("Gnome", "jovial", "greet", "噹噹！發明家登場！")
says("Gnome", "jovial", "friend", "快來看我的新玩意！")
says("Gnome", "jovial", "thanks", "你比扳手還好用！")
says("Gnome", "jovial", "farewell", "走啦，鍋爐還開著呢！")

says("NightElf", "noble", "greet", "達納蘇斯向您致意。")
says("NightElf", "rustre", "greet", "活得久，客套話就省了。")
says("NightElf", "rustre", "friend", "幾百年不見似的。")
says("NightElf", "rustre", "thanks", "這份情，我記得住。")
says("NightElf", "rustre", "farewell", "走了，林子裡還有事。")
says("NightElf", "mysterious", "greet", "古樹早知道誰會來。")
says("NightElf", "mysterious", "friend", "有些重逢，寫在很久以前。")
says("NightElf", "mysterious", "thanks", "森林也看見了。")
says("NightElf", "mysterious", "farewell", "我回林影裡去了。")
says("NightElf", "jovial", "greet", { "嗨，別盯著我耳朵看！", nil, "elfe" })
says("NightElf", "jovial", "friend", "等你等得樹都長高了！")
says("NightElf", "jovial", "thanks", "太感謝了，我記它個一千年！")
says("NightElf", "jovial", "farewell", "走啦，貓頭鷹在催了！")

says("Human", "noble", "greet", "暴風王國向您致意。")
says("Human", "rustre", "greet", "嘿，聯盟自己人，你好啊。")
says("Human", "rustre", "friend", "命還挺大嘛，老傢伙。")
says("Human", "rustre", "thanks", "這回算我欠你的。")
says("Human", "rustre", "farewell", "走了，還得討生活。")
says("Human", "mysterious", "greet", "暴風城的牆，聽過很多秘密。")
says("Human", "mysterious", "friend", "聖光繞了個彎，又把人帶來。")
says("Human", "mysterious", "thanks", "善行自有人看著。")
says("Human", "mysterious", "farewell", "聖光照不到的路，我去走走。")
says("Human", "jovial", "greet", "嗨，路過的好人一個！")
says("Human", "jovial", "friend", "我還說今天怎麼左眼直跳！")
says("Human", "jovial", "thanks", "好人一個，聖光都給你鼓掌！")
says("Human", "jovial", "farewell", "走啦，晚飯不等人！")

says("Orc", "noble", "greet", "部落的戰士向您致意。")
says("Orc", "rustre", "greet", "喂，獸人跟你打聲招呼。")
says("Orc", "rustre", "friend", "你這身骨頭還挺硬。")
says("Orc", "rustre", "thanks", "欠你一次，記著了。")
says("Orc", "rustre", "farewell", "走了，斧頭還沒磨。")
says("Orc", "mysterious", "greet", "先祖在看著這次相遇。")
says("Orc", "mysterious", "friend", "火堆早告訴我，你會回來。")
says("Orc", "mysterious", "thanks", "先祖會記得你。")
says("Orc", "mysterious", "farewell", "風裡有戰鼓，我先走了。")
says("Orc", "jovial", "greet", { "哈！別怕獠牙，不咬人！", nil, "orc troll" })
says("Orc", "jovial", "friend", "來，比比誰的傷疤多！")
says("Orc", "jovial", "thanks", "夠朋友！烤肉分你一半！")
says("Orc", "jovial", "farewell", "走啦，別太想這對獠牙！")

says("Troll", "noble", "greet", "暗矛部族向您致意。")
says("Troll", "rustre", "greet", "嘿呀，在忙什麼啊？")
says("Troll", "rustre", "friend", "還沒被下咒啊，不錯。")
says("Troll", "rustre", "thanks", "行，欠你一回。")
says("Troll", "rustre", "farewell", "走了，別惹惱神靈。")
says("Troll", "mysterious", "greet", "神靈提過你。")
says("Troll", "mysterious", "friend", "骨頭占卜早說了，你會回來。")
says("Troll", "mysterious", "thanks", "神靈記下了這份情。")
says("Troll", "mysterious", "farewell", "巫毒在叫我了。")
says("Troll", "jovial", "greet", "嘿嘿，來跳支舞嗎？")
says("Troll", "jovial", "friend", { "老兄，想死你的臭臉啦！", "homme" })
says("Troll", "jovial", "thanks", "讚啦，幫你跳個祈福舞！")
says("Troll", "jovial", "farewell", "走啦，鍋裡還燉著東西！")

says("Tauren", "noble", "greet", "雷霆崖的子民向您致意。")
says("Tauren", "rustre", "greet", "嗯，你好。不急。")
says("Tauren", "rustre", "friend", "角還在，很好。")
says("Tauren", "rustre", "thanks", "謝了。牛頭人記得住。")
says("Tauren", "rustre", "farewell", "走了。草原在等。")
says("Tauren", "mysterious", "greet", "大地早告訴我，你會來。")
says("Tauren", "mysterious", "friend", "夢裡見過你回來。")
says("Tauren", "mysterious", "thanks", "先祖聽見了這份善意。")
says("Tauren", "mysterious", "farewell", "大地在低語，我去聽聽。")
says("Tauren", "jovial", "friend", "抱一下，我會輕一點。")
says("Tauren", "jovial", "thanks", "你的好心，比我的個頭還大。")
says("Tauren", "jovial", "farewell", { "走了，出門幫我看著點，別撞上門框。", "auberge" })

says("Scourge", "noble", "greet", "幽暗城的子民向您致意。")
says("Scourge", "rustre", "greet", "看什麼，沒見過骨頭？")
says("Scourge", "rustre", "friend", "你也還沒散架啊。")
says("Scourge", "rustre", "thanks", "謝了。難得有人理我。")
says("Scourge", "rustre", "farewell", "走了，別踩到我掉的東西。")
says("Scourge", "mysterious", "greet", "墳裡聽來的事，比活人多。")
says("Scourge", "mysterious", "friend", "死亡都沒能讓我忘記。")
says("Scourge", "mysterious", "thanks", "這份善意，我帶進墳裡。")
says("Scourge", "mysterious", "farewell", "幽暗之處，有人等我。")
says("Scourge", "jovial", "greet", "別緊張，我只是長得像死人。")
says("Scourge", "jovial", "friend", "高興得下巴都要掉了，真的。")
says("Scourge", "jovial", "thanks", "謝謝，感動得肋骨直響。")
says("Scourge", "jovial", "farewell", "走了，回去補個眼窩。")

says("Skyborne", "noble", "greet", "天裔精靈向您致意。")
says("Skyborne", "rustre", "greet", "喂，地上的，你好。", "喂，路過，打聲招呼。")
says("Skyborne", "rustre", "friend", "你還是老樣子。")
says("Skyborne", "rustre", "thanks", "欠你一次，我記得。")
says("Skyborne", "rustre", "farewell", "走了，各忙各的。")
says("Skyborne", "mysterious", "greet", "高處看得見的事，比較多。")
says("Skyborne", "mysterious", "friend", "我早料到會再遇上。")
says("Skyborne", "mysterious", "thanks", "這件事，我不會忘。")
says("Skyborne", "mysterious", "farewell", "有人在遠方喚我。")
says("Skyborne", "jovial", "greet", "嗨，沒見過這麼好看的吧？")
says("Skyborne", "jovial", "friend", "可找到你了，我眼睛都望痠了！")
says("Skyborne", "jovial", "thanks", "太好了，你是大好人！")
says("Skyborne", "jovial", "farewell", "走啦，別羨慕我腳步輕！")

---------------------------------------------------------------- 誰能做、何時說、什麼神情配什麼話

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
        mark(piece, 4, "cri rire")
    end
    if has(text, "手撫胸口 手按心口 鄭重 深深 欠身 施禮") then mark(piece, 4, "rire") end
    if has(text, "跳 蹦 鬼臉 歡呼 擊掌 咧 傻笑 興沖沖 笑嘻嘻 口哨 哼著 擠眉 大拇指 舞") then mark(piece, 4, "deuil") end
    if has(text, "輕撫心口") then mark(piece, 4, "deuil") end
    if has(text, "嫌麻煩 板著 叉著腰") then mark(piece, 4, "aimable") end
    if has(text, "喘 汗 呵欠 耳根 淚 白霧 鼻子 肚子 舒了口氣 吐了口氣 吁 氣息 打哆嗦 嗝 搧風 春風 溫暖 熱情 唾沫 呵出") then mark(piece, 3, "moimort") end
    if has(text, "跳 蹦 踮 椅子上 手舞足蹈 跺腳 用腳 絆倒") then mark(piece, 3, "moitauren") end
    if has(text, "笑了笑 一拳捶 連珠炮") then mark(piece, 4, "rire") end
    if has(text, "一認出 一瞧見 如釋重負地") then mark(piece, 4, "mine") end
    if has(text, "扳著手指") then mark(piece, 4, "main corps") end
end
local function speech(piece)
    local text = piece[1]
    if has(text, "！") then mark(piece, 4, "cri") end
    if has(text, "啦 嘿 哈 喔 玩笑 開玩笑") then mark(piece, 4, "rire") end
    if has(text, "安息 逝 亡 靈魂 長眠 先祖 禱 聖光 伊露恩 大地之母 黑暗女王") then mark(piece, 4, "deuil") end
    if has(text, "好巫毒 好日子 幸會 歡迎 安好 問好") then mark(piece, 4, "aimable") end
    if has(text, "今天 今日 晴 日頭") then mark(piece, 3, "nuit") end
    if has(text, "星光 月下 星辰 黑夜 今夜") then mark(piece, 3, "matin jour") end
    if has(text, "森林歡迎 林間 雲開 草原 蒼天正 天空又 風向") then mark(piece, 3, "auberge") end
    if has(text, "知道上哪裡找我") then mark(piece, 3, "inconnu") end
    if has(text, "部落不繞彎子") then mark(piece, 3, "jovial") end
end
local function farewell(piece) -- the one spoken to stays: no safe journey to an NPC
    if has(piece[1], "路上 一路 歸途 前路 走好 慢走 慢行 趕路 去路 腳步 順風 前行 行路 天路 回家的路") then mark(piece, 3, "pnj") end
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
    if text:find("^願") then mark(piece, 3, "rustre jovial") end
    if has(text, "啦 嘿 喔 呀 啊 唷") then mark(piece, 3, "noble mysterious") end
    if has(text, "定當 黑夜終究 女神眷顧 世上若有 擔保 告知先祖 樹根 封存 善心 千年 見證 樹木記得 聯盟有這樣 受人之助 不忘恩 榮耀償還 好人一定 吾名{moi}，伊露恩") then
        mark(piece, 3, "rustre jovial")
    end
end
for _, voice in pairs(V) do
    each(voice.manners, gesture, function(piece)
        if has(piece[1], "爽朗 肚皮 連珠炮 拍子") then mark(piece, 3, "mysterious") end
        if has(piece[1], "古老") then mark(piece, 3, "rustre jovial") end
    end)
    for name, list in pairs(voice.speech) do each(list, speech, voiced, name == "farewell" and farewell or nil) end
end

FRP.addLanguage("tw", {
    ui = ui,
    tones = { noble = "高雅", rustre = "粗豪", mysterious = "神秘", jovial = "開朗" },
    gestures = { present = "自我介紹", greet = "問候", friend = "重逢", toast = "敬酒", battle = "戰前", victory = "戰後",
        thanks = "道謝", farewell = "道別", npc = "問候" },
    emotes = { WAVE = "揮手", BOW = "鞠躬", SALUTE = "敬禮", SMILE = "微笑", BLUSH = "臉紅", LAUGH = "大笑",
        GRIN = "咧嘴笑", ROLLEYES = "翻白眼", SHRUG = "聳肩", THANK = "道謝", YW = "不客氣", COMFORT = "安慰",
        PAT = "輕拍", DANCE = "跳舞", GLARE = "瞪視", CALM = "安撫", NOD = "點頭", AGREE = "贊同", SIGH = "嘆氣",
        NO = "拒絕", CONFUSED = "一頭霧水" },
    kinds = { greeting = "問候", respect = "敬意", farewell = "道別", kindness = "笑意", joke = "玩笑", mockery = "嘲弄",
        praise = "讚美", thanks = "道謝", affection = "親暱", distress = "難受", comfort = "寬慰", dance = "舞蹈",
        hostility = "敵意", rudeness = "無禮", fear = "畏懼與戒心", looks = "目光", talk = "交談", disagree = "異議",
        requests = "請求", silly = "胡鬧", drinks = "飲酒", other = "其他" },
    salutations = { "早安", "晚安", afternoon = { "午安", 12, 18 } },
    catalog = catalog,
    character = character,
    characterFrame = { "大家都說{他|她}是個%s的人。", "誰都看得出{他|她}是個%s的人。" },
    enemy = { Alliance = "部落", Horde = "聯盟" },
    unknownFace = "這一帶還沒人認得的生面孔。",
    grammar = grammar,
    roles = roles,
    pieces = P,
    voices = V,
    accents = {
        rules = { calm = { { "？！", "？" }, { "！", "。" } } },
        tones = { calm = { noble = true, rustre = true, mysterious = true, jovial = true } },
    },
})

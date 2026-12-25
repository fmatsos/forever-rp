local _, FRP = ...

-- Traditional Chinese (zhTW): the legend, told by people of the world.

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
tell("hk_2", "{他|她}是跟{enemy}周旋多年的沙場老將。")
tell("hk_3", "{enemy}陣中，人人聽見{他|她}的名字都膽寒。", "{enemy}的剋星")
tell("dk_1", "有人指控{他|她}對無辜之人下過手。", nil, "有人指控{他|她}從前對無辜之人下過手。")
tell("dk_2", "聽說{他|她}手上沾著無辜者的血。", nil, "聽說{他|她}從前讓無辜者流過血。")
tell("q_deeprun_rats", "聽說{他|她}替礦道地鐵趕走了鼠群。", nil, "聽說很久以前，{他|她}替礦道地鐵趕走了鼠群。")
tell("q_vancleef", "聽說范克里夫倒下的時候，{他|她}就在現場。", nil, "聽說很久以前，范克里夫倒下的時候，{他|她}就在現場。")
-- The deed as the character names it, in the journal.
catalog.q_deeprun_rats.matter = "礦道地鐵的鼠群"
catalog.q_vancleef.matter = "范克里夫的末日"

local character = {
    [1] = { [1] = "正直忠義", [0] = "善良大方", [-1] = "慷慨卻不受拘束" },
    [0] = { [1] = "重規矩守秩序", [-1] = "教人捉摸不透" },
    [-1] = { [1] = "冷酷無情", [0] = "做事不擇手段", [-1] = "危險又無法無天" },
}

FRP.addLanguage("tw", {
    catalog = catalog,
    character = character,
    characterFrame = { "大家都說{他|她}是個%s的人。", "誰都看得出{他|她}是個%s的人。" },
    enemy = { Alliance = "部落", Horde = "聯盟" },
    unknownFace = "這一帶還沒人認得的生面孔。",
})

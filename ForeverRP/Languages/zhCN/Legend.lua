local _, FRP = ...

-- Simplified Chinese (zhCN): the legend, told by people of the world.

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
-- The deed as the character names it, in the journal.
catalog.q_deeprun_rats.matter = "矿道地铁里的老鼠"
catalog.q_vancleef.matter = "范克里夫的末日"

local character = {
    [1] = { [1] = "正直忠诚", [0] = "善良慷慨", [-1] = "慷慨却不服管束" },
    [0] = { [1] = "看重规矩", [-1] = "叫人捉摸不透" },
    [-1] = { [1] = "冷酷无情", [0] = "行事毫无顾忌", [-1] = "无法无天、十分危险" },
}

FRP.addLanguage("zh", {
    catalog = catalog,
    character = character,
    characterFrame = { "有人说{他|她}%s。", "谁都知道{他|她}%s。" },
    enemy = { Alliance = "部落", Horde = "联盟" },
    unknownFace = "这一带还没人认得的面孔。",
})

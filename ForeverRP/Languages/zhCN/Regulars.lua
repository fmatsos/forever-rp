local _, FRP = ...

-- Simplified Chinese: the NPCs one goes back to (Regulars.lua). Only one's own side is told: "here I am again". Never what
-- the NPC remembers, sold or said. Every condition is "npc regular" (seen on three days) or "npc longgone" (away a month);
-- a line that would ring false after a long absence excludes longgone. An act names {target} and has no comma; an act that
-- walks up to someone excludes mounted. The address follows the tone: 您 noble, 你 otherwise.

local add = FRP.addPieces("zh")

---------------------------------------------------------------- Noble

add("noble", "greet", "acts", {
    { "冲{target}拱了拱手像见了老相识", "npc regular", nil, "hand", w = 3 },
    { "带着几分熟稔走到{target}跟前", "npc regular", "longgone mounted", "body", weak = true, w = 3 },
    { "对{target}微微颔首仿佛回到了熟悉的地方", "npc regular", nil, "head", w = 3 },
    { "久违地对{target}郑重拱了拱手", "npc longgone", nil, "hand", w = 3 },
})
add("noble", "greet", "speech", {
    { "又来叨扰了，还望海涵。", "npc regular", "longgone", nil, w = 3 },
    { "途经此地，顺道又来看看。", "npc regular", "longgone", nil, w = 3 },
    { "我还是习惯来您这儿。", "npc regular", "longgone", nil, w = 3 },
    { "又见面了，您一切都好？", "npc regular", nil, nil, w = 3 },
    { "看来我同您这儿，倒是颇有缘分。", "npc regular", "longgone", nil, w = 3 },
    { "今日仍想在您这儿歇一歇脚。", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "好久不见，我又回来了。", "npc longgone", nil, nil, w = 3 },
    { "这一阵走得远了，总算又回到此处。", "npc longgone", nil, nil, w = 3 },
    { "许久没来，您这儿一切还好吧。", "npc longgone", nil, nil, w = 3 },
    { "在外辗转多时，今日才又登门。", "npc longgone", nil, nil, w = 3 },
})

---------------------------------------------------------------- Rough

add("rough", "greet", "acts", {
    { "咧嘴冲{target}一乐凑了过去", "npc regular", "mounted", "face body", w = 3 },
    { "朝{target}扬了扬下巴熟门熟路地走过去", "npc regular", "longgone mounted", "head body", weak = true, w = 3 },
    { "冲{target}摆摆手像在串门", "npc regular", nil, "hand", w = 3 },
    { "冲{target}扬了扬手打招呼", "npc longgone", nil, "hand", w = 3 },
})
add("rough", "greet", "speech", {
    { "又来溜达了，别嫌烦啊。", "npc regular", "longgone", nil, w = 3 },
    { "路过，顺道又来你这儿歇歇脚。", "npc regular", "longgone", nil, w = 3 },
    { "又杵在你跟前了，没办法，还得来。", "npc regular", "longgone", nil, w = 3 },
    { "我这人就这德行，总往这儿跑。", "npc regular", "longgone", nil, w = 3 },
    { "老地方老面孔，我又来了。", "npc regular", "longgone", nil, w = 3 },
    { "又来麻烦你，帮我瞧瞧这家伙什儿。", "npc regular smith", "longgone", nil, w = 3 },
    { "好久没来，我可不是走丢了啊。", "npc longgone", nil, nil, w = 3 },
    { "外头跑远了，今儿才又踅摸回来。", "npc longgone", nil, nil, w = 3 },
    { "这一去好些日子，你这儿还好吧。", "npc longgone", nil, nil, w = 3 },
    { "跑了一大圈，总算又回到这儿了。", "npc longgone", nil, nil, w = 3 },
})

---------------------------------------------------------------- Mysterious

add("mysterious", "greet", "acts", {
    { "不声不响走到{target}面前仿佛来过很多次", "npc regular", "longgone mounted", "body", weak = true, w = 3 },
    { "冲{target}轻轻点头眼里闪过一丝熟悉", "npc regular", nil, "head eyes", w = 3 },
    { "平静如常地在{target}跟前站定", "npc regular", "mounted", "body", weak = true, w = 3 },
    { "隔了许久又悄然走近{target}", "npc longgone", "mounted", "body", weak = true, w = 3 },
})
add("mysterious", "greet", "speech", {
    { "又回到这里了，像绕了一圈的风。", "npc regular", "longgone", nil, w = 3 },
    { "路线绕来绕去，最后还是到了这儿。", "npc regular", "longgone", nil, w = 3 },
    { "兜兜转转，又转回你这儿。", "npc regular", nil, nil, w = 3 },
    { "有些路，走的次数多了，就成了习惯。", "npc regular", "longgone", nil, w = 3 },
    { "这地方像有根线，总把我牵回来。", "npc regular", "longgone", nil, w = 3 },
    { "要添置东西，我还是认你这儿。", "npc regular merchant", "longgone", nil, w = 3 },
    { "离开了些时日，心里却总惦记着这里。", "npc longgone", nil, nil, w = 3 },
    { "消失了一阵，又悄悄回来了。", "npc longgone", nil, nil, w = 3 },
    { "走得远了，才发觉还是这里踏实。", "npc longgone", nil, nil, w = 3 },
    { "好一阵没露面的影子，又回来了。", "npc longgone", nil, nil, w = 3 },
})

---------------------------------------------------------------- Jovial

add("jovial", "greet", "acts", {
    { "一蹦一跳地冲到{target}跟前", "npc regular", "longgone mounted selftauren", "body", weak = true, w = 3 },
    { "熟门熟路地冲{target}挤挤眼", "npc regular", nil, "face", w = 3 },
    { "冲{target}扬着手仿佛带了好消息", "npc regular", "mounted", "hand", weak = true, w = 3 },
    { "冲{target}大叫一声活像失散已久的老友", "npc longgone", nil, "voice", w = 3 },
})
add("jovial", "greet", "speech", {
    { "嘿，我又溜达回来了！", "npc regular", "longgone", nil, w = 3 },
    { "没办法，腿自己就往你这儿拐！", "npc regular", "longgone", nil, w = 3 },
    { "我这张脸，是不是快成你这儿的招牌了？", "npc regular", "longgone", nil, w = 3 },
    { "又来啦！别嫌我烦，我可是很有诚意的。", "npc regular", "longgone", nil, w = 3 },
    { "来来来，我又来报到了！", "npc regular", "longgone", nil, w = 3 },
    { "师父，我又来讨教啦！", "npc regular trainer", "longgone", nil, w = 3 },
    { "好久没来，我差点以为自己迷路了！", "npc longgone", nil, nil, w = 3 },
    { "在外头转了一大圈，这才想起还有这地方！", "npc longgone", nil, nil, w = 3 },
    { "一走就是这么久，好在路我还认得！", "npc longgone", nil, nil, w = 3 },
    { "消失这么久，罚我喝一杯，我认！", "npc longgone", nil, nil, w = 3 },
})

local _, FRP = ...

-- Korean: the NPCs one goes back to (Regulars.lua). Only one's own side is told: "here I am again", never what the NPC remembers.
-- Speech levels as in Pieces.lua: noble 하십시오체, rough 반말, mysterious 하오체, jovial 해요체.
local add = FRP.addPieces("ko")

-- Noble
add("noble", "greet", "acts", {
    { "{target}에게 정중히 고개를 숙여 보인다", "npc regular", "longgone", "head", w = 3 },
    { "{target}(을/를) 알아보고 반가이 목례한다", "npc regular", "longgone", "head eyes", w = 3 },
    { "{target}에게 낯익은 인사를 건네듯 손을 들어 보인다", "npc regular", "longgone", "hand", w = 3 },
    { "{target} 앞에서 가슴에 손을 얹고 오랜만의 인사를 올린다", "npc longgone", nil, "hand", w = 3 },
})
add("noble", "greet", "speech", {
    { "또 뵙습니다. 이제는 이곳이 낯설지 않습니다.", "npc regular", "longgone", nil, w = 3 },
    { "다시 찾아왔습니다. 이렇게 뵈니 마음이 놓입니다.", "npc regular", "longgone", nil, w = 3 },
    { "오늘도 신세를 지러 왔습니다.", "npc regular", "longgone", nil, w = 3 },
    { "발길이 자연히 이쪽으로 향하더군요.", "npc regular", "longgone", nil, w = 3 },
    { "주인장, 또 묵으러 왔습니다. 방이 있겠습니까?", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "대장장이님, 또 신세를 지러 들렀습니다.", "npc regular smith", "longgone", nil, w = 3 },
    { "오랜만입니다. 한동안 발길이 뜸했습니다.", "npc longgone", nil, nil, w = 3 },
    { "먼 길을 돌아 이제야 다시 뵙습니다.", "npc longgone", nil, nil, w = 3 },
    { "그간 적조했습니다. 평안하셨습니까?", "npc longgone", nil, nil, w = 3 },
    { "오래 자리를 비웠다가 돌아왔습니다. 다시 인사드립니다.", "npc longgone", nil, nil, w = 3 },
})

-- Rough
add("rough", "greet", "acts", {
    { "{target}에게 턱짓으로 알은체를 한다", "npc regular", "longgone", "head", w = 3 },
    { "{target}에게 손을 흔들어 보이고 씩 웃는다", "npc regular", "longgone", "hand face", w = 3 },
    { "{target}에게 손가락 두 개를 들어 보이며 씩 웃는다", "npc regular", "longgone", "hand eyes", w = 3 },
    { "{target}에게 오랜만이라는 듯 두 팔을 벌려 보인다", "npc longgone", nil, "hand body", w = 3 },
})
add("rough", "greet", "speech", {
    { "또 나야. 이쯤 되면 단골이지?", "npc regular", "longgone", nil, w = 3 },
    { "또 굴러들어 왔어. 별일 없었냐?", "npc regular", "longgone", nil, w = 3 },
    { "오늘도 신세 좀 지자.", "npc regular", "longgone", nil, w = 3 },
    { "또 이 낯짝이다. 질려도 참아.", "npc regular", "longgone", nil, w = 3 },
    { "여관 주인, 맥주 한 잔 줘. 또 왔어.", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "대장장이, 또 왔다. 망치 소리가 그립더라고.", "npc regular smith", "longgone", nil, w = 3 },
    { "이야, 오랜만이다. 한동안 통 못 왔지.", "npc longgone", nil, nil, w = 3 },
    { "뜸했지? 이래저래 바빴어. 잘 지냈냐?", "npc longgone", nil, nil, w = 3 },
    { "한참 떠돌다 왔다. 여기 흙먼지도 반갑네.", "npc longgone", nil, nil, w = 3 },
    { "멀쩡히 돌아왔다. 좀 멀리 갔었거든.", "npc longgone", nil, nil, w = 3 },
})

-- Mysterious
add("mysterious", "greet", "acts", {
    { "{target}에게 말없이 눈인사를 건넨다", "npc regular", "longgone", "eyes head", w = 3 },
    { "{target}에게 고개를 아주 조금 끄덕여 보인다", "npc regular", "longgone", "head", w = 3 },
    { "{target}에게 옅은 웃음을 건넨다", "npc regular", "longgone", "face", w = 3 },
    { "{target} 앞에서 두건을 걷듯 고개를 천천히 든다", "npc longgone", nil, "head", w = 3 },
})
add("mysterious", "greet", "speech", {
    { "또 찾아왔소. 이곳이 나를 부르는구려.", "npc regular", "longgone", nil, w = 3 },
    { "발길이 자꾸 이쪽으로 향하오. 이유는 말하지 않겠소.", "npc regular", "longgone", nil, w = 3 },
    { "돌고 돌아 결국 여기로 왔구려.", "npc regular", "longgone", nil, w = 3 },
    { "같은 얼굴이 또 왔다고 놀라지는 마시오.", "npc regular", "longgone", nil, w = 3 },
    { "여관 주인, 오늘도 한 잔 부탁하오.", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "대장장이, 쇳소리를 따라 또 왔소.", "npc regular smith", "longgone", nil, w = 3 },
    { "오랜만이오. 그간 바람이 여러 번 바뀌었소.", "npc longgone", nil, nil, w = 3 },
    { "한동안 발길이 끊겼었소. 그사이 많은 길을 돌았지.", "npc longgone", nil, nil, w = 3 },
    { "다시 여기 섰소. 떠났던 자리는 아직 그대로구려.", "npc longgone", nil, nil, w = 3 },
    { "오래 걸렸소. 어디에 있었는지는 묻지 마시오.", "npc longgone", nil, nil, w = 3 },
})

-- Jovial
add("jovial", "greet", "acts", {
    { "{target}에게 반갑게 손을 흔들며 인사한다", "npc regular", "longgone", "hand joy", w = 3 },
    { "{target}(을/를) 보자마자 얼굴이 환해진다", "npc regular", "longgone", "face", w = 3 },
    { "{target}에게 두 손을 팔랑팔랑 흔들어 보인다", "npc regular", "longgone", "hand", w = 3 },
    { "{target}에게 두 팔을 활짝 벌리고 웃는다", "npc longgone", nil, "face voice", w = 3 },
})
add("jovial", "greet", "speech", {
    { "또 왔어요! 여기만 오면 마음이 편해요.", "npc regular", "longgone", nil, w = 3 },
    { "또 저예요! 지겨워도 반겨 주세요.", "npc regular", "longgone", nil, w = 3 },
    { "또 뵈어요! 제 발이 알아서 여기로 왔네요.", "npc regular", "longgone", nil, w = 3 },
    { "어김없이 왔어요. 안 오면 허전하더라고요.", "npc regular", "longgone", nil, w = 3 },
    { "여관 주인님, 또 왔어요! 한 잔 부탁드려요.", "npc regular innkeeper", "longgone", nil, w = 3 },
    { "대장장이님, 또 왔어요! 망치 소리가 반가워요.", "npc regular smith", "longgone", nil, w = 3 },
    { "오랜만이에요! 한참 떠돌다 왔어요.", "npc longgone", nil, nil, w = 3 },
    { "한동안 못 왔어요. 그사이 길을 많이 잃었지 뭐예요.", "npc longgone", nil, nil, w = 3 },
    { "돌아왔어요! 떠나 있는 동안 여기 생각이 났어요.", "npc longgone", nil, nil, w = 3 },
    { "오래 자리를 비웠어요. 그래도 여긴 그대로네요!", "npc longgone", nil, nil, w = 3 },
})

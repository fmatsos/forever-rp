local _, FRP = ...

-- Korean (koKR): pieces that suit the moment (weather, gear worn, a fight just over, a return from the dead).
-- Same levels as Pieces.lua: rough 반말, noble 하십시오체, mysterious 하오체, jovial 해요체. Manners come before the act.
-- "rain", "snow", "sand": one mention of the rain, snow or sand by line; "sword", "mace"...: one of the weapon.

local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local add = FRP.addPieces("ko")

---------------------------------------------------------------- Rough
add("rough", MEET, "acts", {
    { "젖은 개처럼 몸을 부르르 떨고 {target}(을/를) 쳐다본다", "rain", "mounted npc present", "body eyes while", weak = true, w = 3 },
    { "빗속에서 {target}에게 손을 번쩍 든다", "rain", nil, "hand rain", w = 3 },
    { "얼굴의 빗물을 훔치며 {target}에게 고개를 까딱한다", "rain", "helmet", "hand head rain while", w = 3 },
    { "어깨의 눈을 털고 {target}에게 알은체한다", "snow", nil, "hand snow while", w = 3 },
    { "눈밭에서 발을 쿵쿵 구르며 {target} 앞에 선다", "snow", "mounted selftauren", "body snow while", weak = true, w = 3 },
    { "입에 든 모래를 퉤 뱉고 {target}에게 고개를 까딱한다", "sand", nil, "voice head sand while", w = 3 },
    { "모래바람에 눈을 가늘게 뜨고 {target}에게 손을 든다", "sand", nil, "eyes hand sand while", w = 3 },
    { "검을 허벅지에 쓱 닦고 {target}(을/를) 돌아본다", "sword afterfight", "mounted", "hand body sword front while", weak = true, w = 3 },
    { "철퇴를 바닥에 쿵 내려놓고 {target}에게 턱짓한다", "mace", "mounted", "hand head mace while" },
    { "도끼를 어깨에 척 걸치고 {target}(을/를) 쳐다본다", "axe", nil, "hand eyes axe while", weak = true },
    { "지팡이에 몸을 기대고 {target}(을/를) 쳐다본다", "staff", "mounted", "hand body eyes while", weak = true },
    { "방패를 주먹으로 텅 두드려 {target}(을/를) 부른다", "shield", nil, "hand shield while" },
    { "손가락으로 투구를 툭 치며 {target}에게 알은체한다", "helmet", nil, "hand helmet while" },
})
add("rough", LEAVE, "acts", {
    { "젖은 수염을 쭉 짜며 {target}(을/를) 쳐다본다", "rain beard", "present", "hand eyes while", weak = true, w = 3 },
    { "크게 한숨 돌리고 {target} 쪽으로 돌아선다", "afterfight", "selfundead mounted", "body voice front while", weak = true, w = 2 },
    { "장화에 고인 빗물을 쏟아 내고 {target}(을/를) 돌아본다", "rain boots", "mounted selftauren npc", "body eyes rain while", weak = true, w = 3 },
})
add("rough", "battle", "acts", {
    { "철퇴 무게를 가늠하며 {target}(을/를) 쳐다본다", "mace", nil, "hand eyes mace while", weak = true },
    { "도끼날에 침을 탁 뱉고 {target}에게 손짓한다", "axe", nil, "hand voice axe while" },
    { "검을 뽑아 들고 {target} 곁에 버티고 선다", "sword", "mounted", "hand body sword while" },
    { "방패를 쾅 두드리고 {target}에게 손짓한다", "shield", nil, "hand shield while" },
    { "지팡이를 고쳐 쥐고 {target}에게 고개를 끄덕인다", "staff", nil, "hand head while" },
    { "투구를 푹 눌러쓰고 {target}(을/를) 돌아본다", "helmet", nil, "hand eyes helmet while", weak = true },
})

add("rough", ALL, "manners", {
    { "물을 뚝뚝 흘리며", "rain", nil, "body rain while", w = 3 },
    { "비 따위는 아랑곳없이", "rain", nil, "face rain while", w = 3 },
    { "손에 입김을 불며", "snow", "selfundead", "hand voice while", w = 3 },
    { "수염에 엉긴 눈을 털며", "snow beard", nil, "hand snow while", w = 3 },
    { "눈을 벅벅 비비며", "sand", nil, "hand eyes sand while", w = 3 },
    { "모래를 퉤퉤 뱉으며", "sand", "toast", "voice sand while", w = 3 },
    { "이마의 땀을 훔치며", "afterfight", "selfundead rain snow helmet", "hand front while", w = 2 },
    { "뻐근한 어깨를 돌리며", "afterfight", nil, "body front while", w = 2 },
    { "갈비뼈를 더듬어 보며", "returned", nil, "hand death while", w = 2 },
    { "팔다리가 다 붙었나 한번 살피고", "returned", nil, "body eyes death while", w = 2 },
})

add("rough", MEET, "speech", {
    { "날씨 한번 더럽네.", "rain", nil, nil, w = 3 },
    { "뼛속까지 홀딱 젖었어.", "rain", nil, nil, w = 3 },
    { "좋아하는 건 개구리뿐이겠군.", "rain", nil, nil, w = 3 },
    { "수염이 두 배로 무거워졌어.", "rain beard", nil, nil, w = 3 },
    { "이러다 온몸이 녹슬겠다.", "rain metal", nil, nil, w = 3 },
    { "비 맞고 서서 뭐 하냐?", "rain", "npc", "rain", w = 3 },
    { "발가락에 감각이 없어.", "snow", "selfundead selftauren", nil, w = 3 },
    { "이런 날은 화덕 옆이 최고인데.", "snow", "selfundead", nil, w = 3 },
    { "눈 내리는 걸 보니 고향 생각이 나네.", "snow selfdwarf", nil, "snow eyes", w = 3 },
    { "콧물까지 얼겠다.", "snow", "selfundead", nil, w = 3 },
    { "이빨 사이에서 모래가 씹혀.", "sand", nil, "sand", w = 3 },
    { "망할 모래, 안 들어가는 데가 없어.", "sand", nil, "sand", w = 3 },
    { "눈도 못 뜨겠네.", "sand", nil, "eyes", w = 3 },
    { "냄새나도 참아. 한바탕하고 왔어.", "afterfight", nil, "front", w = 2 },
    { "방금 여기서 제대로 치고받았지.", "afterfight", nil, "front", w = 2 },
    { "죽음이 날 퇴짜 놓더라.", "returned", "selfundead", "death", w = 2 },
    { "멀리 갔다 왔어. 아주 멀리.", "returned", nil, "death", w = 2 },
    { "저쪽 구경해 봤는데, 더럽게 어두워.", "returned", "selfundead", "death", w = 2 },
    { "또 한 번 죽었지 뭐. 성가시게 말이야.", "returned selfundead", nil, "death", w = 3 },
})
add("rough", "toast", "speech", {
    { "이 비는 못 마셔도 술은 마시지.", "rain", nil, "rain", w = 3 },
    { "언 목구멍부터 녹이자.", "snow", "selfundead", nil, w = 3 },
    { "모래 씻어 내는 데는 이게 딱이야.", "sand", nil, "sand", w = 3 },
    { "치고받은 뒤엔 술술 넘어가지.", "afterfight", nil, "front", w = 2 },
    { "살아 돌아온 나를 위하여.", "returned", "selfundead", "death", w = 2 },
    { "젖은 김에 속까지 적시자.", "rain", nil, nil, w = 3 },
})
add("rough", "battle", "speech", {
    { "발 조심해. 미끄럽다.", "rain", nil, nil, w = 3 },
    { "몸 좀 데우기엔 딱이네.", "snow", "selfundead", nil, w = 3 },
    { "안 보이면 소리 나는 데를 쳐.", "sand", nil, nil, w = 3 },
    { "내 철퇴가 심심하다더라.", "mace", nil, "mace" },
    { "내 도끼가 목마르대.", "axe", nil, "axe" },
    { "검은 갈아 놨다. 나도 준비됐고.", "sword", nil, "sword" },
    { "내 방패 뒤에 붙어.", "shield", "warrior", "shield" },
    { "이번엔 안 죽는 게 목표야.", "returned", nil, "death", w = 2 },
    { "지팡이 휘두를 자리 좀 내.", "staff", nil, nil },
})
add("rough", "victory", "speech", {
    { "뒷정리는 비가 해 주겠지.", "rain", nil, "rain", w = 3 },
    { "이제야 손끝이 좀 녹네.", "snow", "selfundead", nil, w = 3 },
    { "얻어맞은 것보다 먹은 모래가 많아.", "sand", nil, "sand", w = 3 },
    { "내 철퇴, 밥값 했지?", "mace", nil, "mace" },
    { "도끼가 아주 신났더라.", "axe", nil, "axe" },
    { "내 방패는 더한 꼴도 겪었어.", "shield", nil, "shield" },
    { "검이 녹슬기 전에 닦아야지.", "sword rain", nil, "sword", w = 3 },
})
add("rough", "thanks", "speech", {
    { "비까지 맞아 가며 애썼다. 고맙다.", "rain", nil, "rain", w = 3 },
    { "고맙다. 벌써 한 발은 무덤에 있었는데.", "returned", "selfundead npc", "death", w = 2 },
    { "얼어 죽을 날씨에 애썼다.", "snow", "selfundead", nil, w = 3 },
})
add("rough", "farewell", "speech", {
    { "쏟아진다. 어디 들어가 있어.", "rain", "npc", nil, w = 3 },
    { "녹슬어 굳기 전에 들어가라.", "rain armored", "npc", nil, w = 3 },
    { "눈발이 굵다. 꽁꽁 싸매고 다녀.", "snow", "npc undead", "snow", w = 3 },
    { "실눈 뜨고 다녀. 모래 들어간다.", "sand", "npc", "sand eyes", w = 3 },
    { "오늘 싸움질은 이걸로 됐어.", "afterfight", "night", "front", w = 2 },
    { "죽지 마라. 돌아오는 길이 멀더라.", "returned", "npc undead", "death", w = 2 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "망토의 빗물을 털고 {target}에게 목례한다", "rain cloak", nil, "hand head rain while", w = 3 },
    { "비를 맞으면서도 {target}에게 정중히 고개를 숙인다", "rain", nil, "head rain while", w = 3 },
    { "망토의 눈을 털어 내고 {target}에게 예를 표한다", "snow cloak", nil, "hand snow while", w = 3 },
    { "눈밭 위에서 {target}에게 허리를 굽혀 절한다", "snow", "mounted", "body snow", w = 3 },
    { "눈을 가리던 손을 내리고 {target}에게 인사한다", "sand", nil, "hand face eyes while", w = 3 },
    { "검을 검집에 거두고 {target}에게 목례한다", "sword afterfight", nil, "hand head sword front while", w = 3 },
    { "철퇴를 내리고 {target}에게 인사를 건넨다", "mace afterfight", nil, "hand mace front while", w = 3 },
    { "투구를 벗어 {target}에게 예를 갖춘다", "helmet", nil, "hand helmet while", w = 2 },
    { "방패를 가슴께로 당기고 {target}에게 목례한다", "shield", nil, "hand head shield while" },
    { "두건을 뒤로 젖히고 {target}에게 고개를 숙인다", "hood", nil, "hand head while" },
})
add("noble", MEET, "acts", {
    { "망토 자락으로 {target}에게 쏟아지는 비를 가려 준다", "rain cloak", "mounted npc selfshort present outofreach", "hand contact rain", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "{target} 앞을 방패로 막아선다", "shield", "mounted outofreach", "hand body shield", w = 2 },
    { "검을 뽑아 {target}에게 예를 표한다", "sword", nil, "hand sword while" },
    { "철퇴를 들어 {target}에게 신호를 보낸다", "mace", nil, "hand mace while" },
    { "도끼를 세워 들고 {target}에게 목례한다", "axe", nil, "hand head axe while" },
})

add("noble", ALL, "manners", {
    { "망토 깃을 세워 비를 막으며", "rain cloak", nil, "hand rain while", w = 3 },
    { "비에도 낯빛 하나 바꾸지 않고", "rain", nil, "face rain while", w = 3 },
    { "망토를 여미며", "snow cloak", nil, "hand while", w = 3 },
    { "손으로 모래바람을 막으며", "sand", nil, "hand sand while", w = 3 },
    { "투구를 바로 고쳐 쓰며", "helmet", nil, "hand helmet while" },
    { "먼 길에서 돌아온 이의 엄숙한 얼굴로", "returned", nil, "face death while", w = 2 },
    { "살아 숨 쉬는 것을 새삼 느끼며", "returned", "selfundead", "body death while", w = 2 },
})
add("noble", LEAVE, "manners", {
    { "방패를 내려놓으며", "shield afterfight", "mounted", "hand shield front while", w = 2 },
})

add("noble", MEET, "speech", {
    { "궂은 날에 뵙게 되었습니다.", "rain", nil, nil, w = 3 },
    { "어서 비를 피하셔야겠습니다.", "rain", nil, "rain", w = 3 },
    { "비가 와도 뵙는 기쁨은 그대로입니다.", "rain", nil, "rain", w = 3 },
    { "눈이 내리니 세상이 고요합니다.", "snow", nil, "snow eyes", w = 3 },
    { "함께 불을 쬐기 좋은 날씨입니다.", "snow", "selfundead", nil, w = 3 },
    { "이 모래바람은 누구도 가리지 않는군요.", "sand", nil, "sand", w = 3 },
    { "방금 싸움을 마친 터라 차림이 흉합니다.", "afterfight", nil, "front", w = 2 },
    { "다시 산 자들 곁에 서니 모든 것이 귀합니다.", "returned", "selfundead", "death", w = 2 },
    { "먼 길에서 돌아오니 그 얼굴이 참으로 반갑습니다.", "returned", "stranger npc", "death", w = 2 },
    { "빛께서 아직 저를 놓지 않으셨습니다.", "returned selfpaladin", nil, "death", w = 3 },
    { "젖은 몸으로 인사드려 송구합니다.", "rain", nil, nil, w = 3 },
})
add("noble", "toast", "speech", {
    { "이 잔이 비의 시름을 잊게 하기를.", "rain", nil, "rain", w = 3 },
    { "이 한 잔이 화톳불을 대신하기를.", "snow", "selfundead", nil, w = 3 },
    { "오늘 싸운 모든 이들을 위하여.", "afterfight", "night", "front", w = 2 },
    { "다시 얻은 삶을 위하여.", "returned", "selfundead", "death", w = 2 },
    { "목에 낀 모래를 이 잔으로 씻으시지요.", "sand", nil, "sand", w = 3 },
})
add("noble", "battle", "speech", {
    { "비가 우리의 걸음을 막지는 못합니다.", "rain", nil, "rain", w = 3 },
    { "이 추위가 머리를 맑게 해 주기를.", "snow", "selfundead", nil, w = 3 },
    { "모래 속에서 흩어지지 않도록 가까이 계십시오.", "sand", nil, "sand", w = 3 },
    { "제 방패가 그대를 지킬 것입니다.", "shield", nil, "shield", w = 2 },
    { "이 검을 그대에게 바치겠습니다.", "sword", nil, "sword" },
    { "제 철퇴가 빗나가지 않기를.", "mace", nil, "mace" },
    { "죽음을 가까이서 보았으니 이제 두렵지 않습니다.", "returned", "selfundead", "death", w = 2 },
})
add("noble", "victory", "speech", {
    { "씻겨야 할 것은 비가 씻어 주겠지요.", "rain", nil, "rain", w = 3 },
    { "머지않아 눈이 이 자리를 덮을 것입니다.", "snow", nil, "snow eyes", w = 3 },
    { "우리의 흔적은 곧 모래에 묻히겠지요.", "sand", nil, "sand", w = 3 },
    { "방패가 버텼고, 우리도 버텼습니다.", "shield", nil, "shield" },
    { "검을 거둘 수 있어 다행입니다.", "sword", nil, "sword" },
})
add("noble", "thanks", "speech", {
    { "이런 빗속에서 마음 써 주셔서 감사합니다.", "rain", nil, "rain", w = 3 },
    { "먼 길에서 돌아오니 고마움이 새삼 깊습니다.", "returned", nil, "death", w = 2 },
    { "함박눈 속에서도 베풀어 주신 은혜, 잊지 않겠습니다.", "snow", "npc", "snow", w = 3 },
})
add("noble", "farewell", "speech", {
    { "비가 어서 그치기를 바랍니다.", "rain", nil, "rain", w = 3 },
    { "가시는 길에 눈이 너무 쌓이지 않기를.", "snow", "npc", "snow eyes", w = 3 },
    { "모래바람이 매서우니 얼굴을 가리십시오.", "sand", nil, "sand", w = 3 },
    { "하루하루를 아끼십시오. 그 값을 알게 되었습니다.", "returned", "undead night", "death", w = 2 },
    { "눈길이 미끄러우니 살펴 가십시오.", "snow", "npc", "snow", w = 3 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "빗줄기 사이에서 {target} 앞으로 불쑥 나타난다", "rain", "npc", "body rain", weak = true, w = 3 },
    { "빗물이 뺨을 타게 둔 채 {target}(을/를) 바라본다", "rain", "headgear", "face eyes rain while", weak = true, w = 3 },
    { "눈밭에서 {target}(을/를) 몇 걸음 앞두고 멈춰 선다", "snow", "mounted", "body snow while", weak = true, w = 3 },
    { "손바닥에서 눈송이를 녹이며 {target}(을/를) 바라본다", "snow", "selfundead gloves", "hand eyes snow while", weak = true, w = 3 },
    { "모래 먼지를 헤치고 {target} 앞에 모습을 드러낸다", "sand", "npc", "body sand while", weak = true, w = 3 },
    { "{target}의 눈길을 받으며 검을 천천히 닦는다", "sword afterfight", nil, "hand sword front while", weak = true, w = 3 },
    { "손가락 사이로 단검을 돌리며 {target}(을/를) 살핀다", "dagger", nil, "hand eyes dagger while", weak = true, w = 2 },
    { "{target} 쪽으로 지팡이를 슬며시 기울인다", "staff", nil, "hand", w = 2 },
    { "두건을 벗지 않은 채 {target}에게 목례한다", "hood", nil, "head while" },
})
add("mysterious", "battle", "acts", {
    { "소리 없이 검을 뽑고 {target}(을/를) 바라본다", "sword", nil, "hand eyes sword while", weak = true },
    { "{target}에게 단검을 내보이며 엷게 웃는다", "dagger", nil, "hand face dagger while", w = 2 },
    { "{target} 앞 땅에 지팡이 끝으로 원을 그린다", "staff", "mounted", "hand", weak = true, w = 2 },
    { "두건을 깊이 눌러쓰고 {target}에게 눈짓한다", "hood", nil, "hand eyes while" },
})

add("mysterious", ALL, "manners", {
    { "비 따위는 없다는 듯", "rain", nil, "face rain while", w = 3 },
    { "몸 한 번 떨지 않고", "snow", nil, "body while", w = 3 },
    { "어깨에 눈이 쌓이게 둔 채", "snow", nil, "body snow while", w = 3 },
    { "모래바람을 두려워하는 기색 없이", "sand", nil, "face sand while", w = 3 },
    { "단검을 손끝에서 놀리며", "dagger", nil, "hand dagger while" },
    { "검날을 손가락으로 쓸며", "sword", nil, "hand sword while" },
    { "아직 먼 곳을 보는 눈빛으로", "returned", nil, "face eyes death while", w = 2 },
})
add("mysterious", "farewell", "manners", {
    { "뒤 한 번 돌아보지 않고", "afterfight", "mounted", "eyes front while", w = 2 },
})

add("mysterious", MEET, "speech", {
    { "비가 흔적을 지워 주는구려. 편리하게도.", "rain", nil, "rain", w = 3 },
    { "빗소리를 들어 보시오. 아는 것이 많소.", "rain", nil, "rain", w = 3 },
    { "눈은 발자국을 기억하오. 조심하시오.", "snow", nil, "snow eyes", w = 3 },
    { "흰 눈 아래에선 모두가 입을 다무는구려.", "snow", nil, "snow eyes", w = 3 },
    { "이 모래바람은 누군가를 찾고 있소.", "sand", nil, "sand", w = 3 },
    { "여기선 아무 일도 없었소. 그리 기억하시오.", "afterfight", nil, "front", w = 2 },
    { "저 너머에서 그대 이야기를 들었소.", "returned", nil, "death", w = 2 },
    { "아무도 말하지 않는 곳에서 돌아왔소.", "returned", nil, "death", w = 2 },
    { "젖은 것은 옷뿐, 비밀은 멀쩡하오.", "rain", nil, nil, w = 3 },
})
add("mysterious", "toast", "speech", {
    { "발자취를 지워 주는 비를 위하여.", "rain", nil, "rain", w = 3 },
    { "흰 눈 아래 잠든 것들을 위하여.", "snow", nil, "snow eyes", w = 3 },
    { "죽은 이들을 위하여. 그대에게 안부를 전하더이다.", "returned", nil, "death", w = 2 },
    { "모래 속에 묻힌 이름들을 위하여.", "sand", nil, "sand", w = 3 },
})
add("mysterious", "battle", "speech", {
    { "이 빗속이면 저들은 우리 소리를 못 듣소.", "rain", nil, "rain", w = 3 },
    { "눈 위에서는 작은 불빛도 멀리 가는 법이오.", "snow", nil, "snow eyes", w = 3 },
    { "모래는 저들의 눈만 가릴 것이오.", "sand", nil, "sand eyes", w = 3 },
    { "내 단검은 이미 길을 알고 있소.", "dagger", nil, "dagger", w = 2 },
    { "내 검은 기다리는 것을 싫어하오.", "sword", nil, "sword" },
    { "저 너머에서 왔으니, 길을 안내해 줄 수도 있소.", "returned", nil, "death", w = 2 },
})
add("mysterious", "victory", "speech", {
    { "저들의 이름은 비가 씻어 갈 것이오.", "rain", nil, "rain", w = 3 },
    { "쌓인 눈이 비밀을 지켜 줄 것이오.", "snow", nil, "snow eyes", w = 3 },
    { "모래는 아무 말도 하지 않을 것이오.", "sand", nil, "sand", w = 3 },
    { "이번에는 저들이 저쪽에 남았구려.", "returned", nil, "death", w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "고맙소. 죽은 이들은 이런 배려를 모르더이다.", "returned", "selfundead", "death", w = 2 },
    { "빗속의 호의는 잘 씻기지 않는 법이오.", "rain", nil, "rain", w = 3 },
})
add("mysterious", "farewell", "speech", {
    { "내 발소리는 빗소리가 덮어 줄 것이오.", "rain", nil, "rain", w = 3 },
    { "눈 위의 내 발자국은 쫓지 마시오.", "snow", nil, "snow eyes", w = 3 },
    { "내일이면 모래가 다 잊을 것이오.", "sand", nil, "sand", w = 3 },
    { "애써 돌아온 길이니, 이번엔 조심하리다.", "returned", "npc", "death", w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "혀를 내밀어 빗방울을 맛보고 {target}에게 손을 흔든다", "rain", "npc present", "hand voice rain while", w = 2 },
    { "{target} 앞 웅덩이에 첨벙 뛰어든다", "rain", "mounted npc present selftauren", "body rain", weak = true, w = 2 },
    { "{target}의 발치에 눈덩이를 휙 던진다", "snow", "mounted npc present", "hand snow", weak = true, w = 3 },
    { "{target} 앞 눈밭에 웃는 얼굴을 그려 놓는다", "snow", "mounted npc", "hand snow", weak = true, w = 3 },
    { "{target} 앞에서 장화에 든 모래를 탈탈 털어 낸다", "sand boots", "mounted npc present selftauren", "hand sand", weak = true, w = 3 },
    { "멋진 공연이라도 본 듯 {target} 앞에서 두 팔을 번쩍 든다", "afterfight", nil, "hand front while", weak = true },
    { "투구를 살짝 들어 올리며 {target}에게 인사한다", "helmet", nil, "hand helmet while", w = 2 },
    { "방패를 북처럼 두드리며 {target}(을/를) 반긴다", "shield", "npc", "hand shield while" },
    { "{target} 앞에서 단검을 휙휙 던졌다 받는다", "dagger", "mounted npc present", "hand dagger", weak = true },
    { "망토를 펄럭이며 {target}에게 인사한다", "cloak", nil, "hand while" },
    { "{target} 앞에서 지팡이를 빙글빙글 돌린다", "staff", "mounted npc", "hand", weak = true },
})
add("jovial", "battle", "acts", {
    { "방패를 텅텅 두드리며 {target}에게 손짓한다", "shield", nil, "hand shield while" },
    { "{target} 앞에서 검을 붕붕 돌려 보인다", "sword", "mounted npc", "hand sword", weak = true },
    { "{target}에게 철퇴를 오랜 친구처럼 소개한다", "mace", nil, "hand shield mace while", weak = true },
    { "도낏자루에 입을 맞추고 {target}에게 웃어 보인다", "axe", nil, "hand face axe while" },
    { "지팡이를 번쩍 치켜들고 {target}에게 눈짓한다", "staff", nil, "hand eyes while" },
})

add("jovial", ALL, "manners", {
    { "비를 맞으며 깔깔 웃고", "rain", nil, "voice face rain while", w = 3 },
    { "눈송이를 손으로 낚아채며", "snow", nil, "hand snow while", w = 3 },
    { "모래 때문에 재채기를 하며", "sand", "selfundead", "voice sand while", w = 3 },
    { "망토를 촥 젖히며", "cloak", nil, "hand while" },
    { "비뚤어진 투구를 고쳐 쓰며", "helmet", nil, "hand helmet while" },
    { "저승 구경 한번 하고 왔다고 신이 나서", "returned", nil, "face death while", w = 2 },
})

add("jovial", MEET, "speech", {
    { "개구리들은 신났겠어요!", "rain", nil, nil, w = 3 },
    { "홀딱 젖었지만 기분은 뽀송해요!", "rain", nil, nil, w = 3 },
    { "하늘이 목욕을 시켜 주네요!", "rain", nil, nil, w = 3 },
    { "누가 하늘에서 베개 싸움 해요?", "snow", nil, nil, w = 3 },
    { "우리 눈사람 만들까요?", "snow", "npc", "snow eyes", w = 3 },
    { "주머니 속 모래로 성도 쌓겠어요!", "sand", nil, "sand", w = 3 },
    { "방금 거 봤어요? 굉장했죠!", "afterfight", nil, "front", w = 2 },
    { "저승에서 누가 돌아왔게요?", "returned", "selfundead", "death", w = 2 },
    { "죽음도 제 수다는 못 견디겠대요!", "returned", nil, "death", w = 2 },
    { "우산 장수는 어디 갔대요?", "rain", nil, nil, w = 3 },
})
add("jovial", "toast", "speech", {
    { "비는 밖에, 술은 안에!", "rain", nil, "rain", w = 3 },
    { "얼었던 농담까지 녹겠네요!", "snow", nil, nil, w = 3 },
    { "제 귀환을 위하여!", "returned", nil, "death", w = 2 },
    { "모래 맛 말고 술맛 좀 봐요!", "sand", nil, "sand", w = 3 },
})
add("jovial", "battle", "speech", {
    { "먼저 미끄러지는 사람이 한턱내기예요!", "rain", nil, nil, w = 3 },
    { "눈싸움이면 더 좋았을 텐데!", "snow", nil, "snow eyes", w = 3 },
    { "입은 닫고, 눈은 뜨고 가요!", "sand", nil, "eyes", w = 3 },
    { "제 방패가 흠집 하나 더 갖고 싶대요!", "shield", nil, "shield" },
    { "제 철퇴는 낯을 안 가려요!", "mace", nil, "mace" },
    { "이번엔 안 죽어 볼게요!", "returned", nil, "death", w = 2 },
})
add("jovial", "victory", "speech", {
    { "청소는 비한테 맡겨요!", "rain", nil, "rain", w = 3 },
    { "이제 눈사람 만들 사람?", "snow", "npc", "snow eyes", w = 3 },
    { "보세요, 이번엔 멀쩡해요!", "returned", nil, "death", w = 2 },
    { "온몸이 모래 튀김옷이에요!", "sand", nil, "sand", w = 3 },
})
add("jovial", "thanks", "speech", {
    { "고마워요! 빗속이니까 두 배로!", "rain", nil, "rain", w = 3 },
    { "고마워요! 괜히 돌아온 게 아니었네요!", "returned", nil, "death", w = 2 },
})
add("jovial", "farewell", "speech", {
    { "안 젖는 법 알면 저도 알려 줘요!", "rain", nil, nil, w = 3 },
    { "코끝 꼭 따뜻하게 하고 다녀요!", "snow", "npc undead", nil, w = 3 },
    { "들어가기 전에 장화부터 털어요!", "sand", "npc selftauren tauren", nil, w = 3 },
    { "이번엔 발밑 잘 보고 다닐게요!", "returned", nil, "death", w = 2 },
})

---------------------------------------------------------------- Rough, more
add("rough", MEET, "acts", {
    { "빗물 섞인 콧바람을 뿜고 {target}에게 턱짓한다", "rain", "selfundead", "voice head rain while", w = 3 },
    { "눈을 한 움큼 뭉쳐 쥐고 {target}에게 씩 웃는다", "snow", "mounted npc present stranger", "hand face snow while", weak = true, w = 3 },
    { "소매로 입가의 모래를 훔치고 {target}에게 손을 든다", "sand", nil, "hand sand while", w = 3 },
})
add("rough", ALL, "manners", {
    { "젖은 얼굴을 손바닥으로 훔치며", "rain", "helmet", "hand face while", w = 3 },
    { "어깨를 잔뜩 움츠리고", "snow", "selfundead", "body while", w = 3 },
    { "귀에 들어간 모래를 후비며", "sand", "helmet", "hand sand while", w = 3 },
    { "아직 가쁜 숨을 몰아쉬며", "afterfight", "selfundead", "voice front while", w = 2 },
    { "장갑 낀 손을 탁탁 털며", "gloves afterfight", nil, "hand front while", w = 2 },
})
add("rough", MEET, "speech", {
    { "장화 속에서 개울이 흐른다.", "rain boots", "selftauren", nil, w = 3 },
    { "귓속까지 모래야. 말도 마.", "sand", "npc", "sand", w = 3 },
    { "아직 손이 덜 식었어.", "afterfight", "selfundead", "front", w = 2 },
    { "저승 문지기가 나보고 시끄럽다더라.", "returned", nil, "death", w = 2 },
})
add("rough", "battle", "speech", {
    { "비 온다고 봐주진 않을 거다. 가자.", "rain", nil, "rain", w = 3 },
    { "손 곱기 전에 끝내자.", "snow", "selfundead", nil, w = 3 },
    { "입 벌리고 덤비면 모래나 먹는다.", "sand", nil, "sand", w = 3 },
})
add("rough", "toast", "speech", {
    { "눈 녹기 전에 한 통 비우자.", "snow", nil, "snow eyes", w = 3 },
})
add("rough", "victory", "speech", {
    { "싹 다 젖었지만 이겼으면 됐지.", "rain", nil, nil, w = 3 },
    { "눈 위에 뻗는 건 사양이야.", "snow", nil, "body snow eyes", w = 3 },
})

---------------------------------------------------------------- Noble, more
add("noble", MEET, "acts", {
    { "젖은 머리칼을 쓸어 넘기고 {target}에게 목례한다", "rain", "headgear selftauren", "hand head while", w = 3 },
    { "눈송이를 맞으며 {target}에게 손을 들어 인사한다", "snow", nil, "hand snow while", w = 3 },
    { "모래바람을 등지고 서서 {target}에게 고개를 숙인다", "sand", "mounted", "body head sand while", w = 3 },
})
add("noble", ALL, "manners", {
    { "젖은 옷자락에도 흐트러짐 없이", "rain", nil, "body while", w = 3 },
    { "어깨에 쌓인 눈을 조용히 털며", "snow", nil, "hand snow while", w = 3 },
    { "모래바람에 눈을 가늘게 뜨고", "sand", nil, "eyes sand while", w = 3 },
    { "거칠어진 숨을 고르며", "afterfight", "selfundead", "voice front while", w = 2 },
})
add("noble", MEET, "speech", {
    { "빗길에 고생이 많으셨겠습니다.", "rain", "npc", "rain", w = 3 },
    { "눈길에 발이 묶이지는 않으셨습니까?", "snow", "stranger npc", "snow", w = 3 },
    { "모래바람에 눈이 상하지 않으셨습니까?", "sand", "stranger npc", "sand eyes", w = 3 },
    { "소란을 피웠다면 용서하십시오. 이제 끝났습니다.", "afterfight", nil, "front", w = 2 },
    { "다시는 못 뵐 줄 알았습니다.", "returned companion", nil, "death", w = 2 },
})
add("noble", "battle", "speech", {
    { "빗속에서는 발밑을 살피며 나아갑시다.", "rain", nil, "rain", w = 3 },
    { "눈밭에서는 서두르지 않는 편이 좋겠습니다.", "snow", nil, "snow", w = 3 },
})
add("noble", "victory", "speech", {
    { "비를 맞으며 거둔 승리라 더 값집니다.", "rain", nil, "rain", w = 3 },
})
add("noble", "toast", "speech", {
    { "눈 내리는 날의 인연을 위하여.", "snow", nil, "snow eyes", w = 3 },
})

---------------------------------------------------------------- Mysterious, more
add("mysterious", MEET, "acts", {
    { "빗방울을 손가락으로 튕기며 {target}(을/를) 바라본다", "rain", nil, "hand eyes rain while", weak = true, w = 3 },
    { "눈 위에 알 수 없는 표식을 남기고 {target}(을/를) 돌아본다", "snow", "mounted", "hand eyes snow while", weak = true, w = 3 },
    { "손에서 모래를 흘려 보이며 {target}(을/를) 바라본다", "sand", nil, "hand eyes sand while", weak = true, w = 3 },
})
add("mysterious", ALL, "manners", {
    { "젖어 드는 것도 잊은 듯", "rain", nil, "body while", w = 3 },
    { "내리는 눈을 올려다보며", "snow", nil, "body head eyes snow while", w = 3 },
    { "소매로 입가를 가리고", "sand", nil, "hand face while", w = 3 },
    { "한 번 죽어 본 이의 고요함으로", "returned", nil, "face death while", w = 2 },
})
add("mysterious", MEET, "speech", {
    { "하늘이 대신 울어 주는구려.", "rain", nil, nil, w = 3 },
    { "흰 것은 무엇이든 감추는 법이오.", "snow", nil, nil, w = 3 },
    { "모래는 천 년 전 일도 속삭이오.", "sand", nil, "sand", w = 3 },
    { "싸움이 남긴 냄새는 곧 흩어질 것이오.", "afterfight", nil, "front", w = 2 },
    { "저승의 문은 생각보다 헐겁더이다.", "returned", nil, "death", w = 2 },
})
add("mysterious", "battle", "speech", {
    { "빗소리에 맞춰 움직이시오.", "rain", nil, "rain", w = 3 },
    { "눈밭에서는 입김도 멀리서 보이오. 숨을 죽이시오.", "snow", "undead selfundead", "snow", w = 3 },
})
add("mysterious", "toast", "speech", {
    { "젖은 밤의 비밀을 위하여.", "rain night", nil, nil, w = 3 },
})

---------------------------------------------------------------- Jovial, more
add("jovial", MEET, "acts", {
    { "머리 위에 손우산을 만들고 {target}에게 웃어 보인다", "rain", "headgear", "hand face joy rain while", w = 3 },
    { "눈사람 흉내를 내다가 {target}에게 손을 흔든다", "snow", "mounted npc present", "hand body snow while", w = 3 },
    { "모래투성이 얼굴로 {target}에게 활짝 웃는다", "sand", nil, "face joy sand while", w = 3 },
})
add("jovial", ALL, "manners", {
    { "물에 빠진 생쥐 꼴로 싱글벙글하며", "rain", nil, "face rain while", w = 3 },
    { "모래를 푸푸 뱉으며", "sand", "toast", "voice sand while", w = 3 },
    { "장갑 낀 손가락을 꼬물거리며", "gloves snow", nil, "hand while", w = 3 },
})
add("jovial", MEET, "speech", {
    { "빨래는 안 해도 되겠어요!", "rain", nil, nil, w = 3 },
    { "눈사람이 말을 거는 줄 알았죠?", "snow", nil, "snow eyes", w = 3 },
    { "씹는 맛이 있는 바람이네요!", "sand", nil, "sand", w = 3 },
    { "싸움은 끝! 이제 수다 시간이에요!", "afterfight", nil, "front", w = 2 },
    { "저 없는 동안 심심했죠? 돌아왔어요!", "returned", "stranger npc", "death", w = 2 },
})
add("jovial", "battle", "speech", {
    { "빗속 춤판 한번 벌여 봐요!", "rain", nil, "rain", w = 3 },
    { "몸이 얼기 전에 신나게 뛰어요!", "snow", "selfundead", nil, w = 3 },
})
add("jovial", "victory", "speech", {
    { "눈밭에서 이긴 건 두 배로 뿌듯해요!", "snow", nil, "snow eyes", w = 3 },
})
add("jovial", "toast", "speech", {
    { "싸운 뒤의 한 잔이 제일 맛있죠!", "afterfight", nil, "front", w = 2 },
})

add("rough", MEET, "speech", {
    { "눈 위를 걸으니 뽀드득 소리밖에 안 들려.", "snow", "mounted", "snow eyes", w = 3 },
    { "이런 비엔 쥐구멍도 만원이겠다.", "rain", nil, "rain", w = 3 },
})
add("rough", "farewell", "speech", {
    { "흠뻑 젖기 전에 뛰어가라.", "rain", "npc", nil, w = 3 },
})
add("noble", "farewell", "speech", {
    { "싸움이 막 끝난 곳이니 살펴 가십시오.", "afterfight", "npc", "front", w = 2 },
    { "젖으신 옷부터 말리시기를 바랍니다.", "rain", "npc", nil, w = 3 },
})
add("noble", "victory", "speech", {
    { "죽음에서 돌아와 맞은 승리라 더욱 뜻깊습니다.", "returned", "selfundead", "death", w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "싸움의 흔적이 식기 전에 가야겠소.", "afterfight", nil, "front", w = 2 },
})
add("mysterious", "victory", "speech", {
    { "아무도 이 일을 입에 올리지 않을 것이오.", "afterfight", nil, "front", w = 2 },
})
add("jovial", "farewell", "speech", {
    { "한바탕했으니 저는 낮잠 자러 가요!", "afterfight", "night npc", "front", w = 2 },
    { "눈길에서 엉덩방아 찧지 마요!", "snow", "npc", "snow eyes", w = 3 },
})
add("jovial", "thanks", "speech", {
    { "고마워요! 얼었던 마음이 사르르 녹아요!", "snow", "selfundead", nil, w = 3 },
})
add("jovial", "toast", "speech", {
    { "빗물 섞이기 전에 얼른 마셔요!", "rain", nil, "rain", w = 3 },
})

add("rough", ALL, "manners", {
    { "흙먼지를 툭툭 털며", "afterfight", "rain snow", "hand front while", w = 2 },
    { "저승 냄새라도 털듯 어깨를 으쓱이고", "returned", nil, "body death while", w = 2 },
})
add("noble", ALL, "manners", {
    { "옷깃의 먼지를 가볍게 털고", "afterfight", "rain snow", "hand front while", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "싸움의 기척을 지운 얼굴로", "afterfight", nil, "face front while", w = 2 },
    { "그림자를 새로 얻은 사람처럼", "returned", nil, "body death while", w = 2 },
})
add("jovial", ALL, "manners", {
    { "숨도 안 찬 척하며", "afterfight", "selfundead", "voice face front while", w = 2 },
    { "새로 태어난 듯 개운한 얼굴로", "returned", nil, "face death while", w = 2 },
})

-- Not after a thanks; no scurrying while pouring a drink.
add("jovial", "greet friend toast battle victory farewell", "manners", {
    { "방금 일은 식은 죽 먹기였다는 듯", "afterfight", nil, "face front while", w = 2 },
})
add("mysterious", "greet friend toast battle victory farewell", "manners", {
    { "방금 일은 없었다는 듯", "afterfight", nil, "face front while", w = 2 },
})
add("jovial", "greet friend farewell", "manners", {
    { "눈 위에서 종종걸음을 치며", "snow", "mounted selftauren", "body snow while", w = 3 },
})

-- After a fight and back from the dead come up often: more manners, for any gesture.
add("rough", ALL, "manners", {
    { "옷매무새를 대충 추스르고", "afterfight", nil, "hand front while", w = 2 },
    { "손을 쥐었다 폈다 해 보며", "returned", nil, "hand death while", w = 2 },
    { "뻣뻣한 목을 이리저리 돌리며", "returned", nil, "head death while", w = 2 },
})
add("noble", ALL, "manners", {
    { "흐트러진 매무새를 가다듬으며", "afterfight", nil, "body front while", w = 2 },
    { "자세를 곧게 바로잡으며", "afterfight", nil, "body front while", w = 2 },
    { "가슴에 가만히 손을 대어 보며", "returned", "selfundead", "hand death while", w = 2 },
    { "세상을 처음 보는 듯한 눈으로", "returned", nil, "eyes death while", w = 2 },
})
add("mysterious", ALL, "manners", {
    { "싸움의 여운을 털어 내며", "afterfight", nil, "body front while", w = 2 },
    { "소매의 먼지를 천천히 털며", "afterfight", "rain snow", "hand front while", w = 2 },
    { "주위의 고요를 음미하듯", "afterfight", "rain sand city inn", "face front while", w = 2 },
    { "제 손을 낯선 듯 내려다보며", "returned", nil, "eyes hand death while", w = 2 },
    { "두고 온 것이 있는 듯 뒤를 흘끗 보고", "returned", "mounted", "eyes death while", w = 2 },
})
add("jovial", ALL, "manners", {
    { "옷의 먼지를 탈탈 털며", "afterfight", "rain snow toast", "hand front while", w = 2 },
    { "아직 들뜬 얼굴로", "afterfight", nil, "face front while", w = 2 },
    { "눈을 반짝반짝 빛내며", "afterfight", nil, "eyes front while", w = 2 },
    { "제 볼을 꼬집어 보며", "returned", "selfundead", "hand death while", w = 2 },
    { "모든 게 새롭다는 듯 두리번거리며", "returned", nil, "eyes head death while", w = 2 },
})

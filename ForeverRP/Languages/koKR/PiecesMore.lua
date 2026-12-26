local _, FRP = ...

-- Korean: more acts and speeches for a toast, a victory, thanks and a farewell. Same format as Pieces.lua.

local add = FRP.addPieces("ko")

---------------------------------------------------------------- Noble: 하십시오체

add("noble", "toast", "acts", {
    { "잔 밑을 왼손으로 받쳐 들고 {target}에게 술을 권한다", nil, nil, "hand mug while" },
    { "자기 잔을 {target}의 잔보다 낮추어 맞댄다", nil, "mounted outofreach", "hand mug body" },
    { "첫 모금을 마시기 전에 {target}의 이름을 소리 높여 부른다", nil, nil, "mug voice while" },
    { "빈 잔을 뒤집어 들어 {target}에게 한 방울도 남기지 않았음을 보인다", nil, nil, "hand mug gesture while", mute = true },
    { "망토 자락을 젖히고 {target}에게 축배를 올린다", "cloak", nil, "body hand mug while", w = 2 },
    { "{target}의 곁에 나란히 서서 때를 맞추어 잔을 들어 올린다", "companion", "mounted", "hand mug body while", w = 3 },
    { "저녁의 첫 잔을 {target}의 몫으로 돌린다", "evening", nil, "hand mug while", w = 2 },
    { "탁자를 가볍게 두드리고 {target}의 이름으로 축배를 청한다", "inn", nil, "voice mug hand while", w = 2 },
})
add("noble", "toast", "speech", {
    { "우리의 정이 이 술처럼 깊어지기를.", nil, "stranger" },
    { "맹세는 무겁게 하되, 잔은 가볍게 듭시다." },
    { "먼저 드시지요. 저도 뒤이어 들겠습니다." },
    { "약속을 지키는 모든 이를 위하여." },
    { "이 도시의 평온이 오래 이어지기를.", "city", w = 2 },
    { "아침 첫 잔은 새로운 다짐에 바치겠습니다.", "morning", w = 2 },
    { "숲의 오랜 나무들처럼 강녕하시기를.", "woods", w = 2 },
    { "그 젊음에 지혜가 더해지기를 빕니다.", "younger", w = 3 },
})
add("noble", "victory", "acts", {
    { "승리의 공을 돌리듯 손을 펴 {target}(을/를) 가리켜 보인다", nil, nil, "hand gesture while" },
    { "승리를 가슴에 새기듯 {target}의 이름을 세 번 되뇐다", nil, nil, "voice while", mute = true },
    { "{target}에게 다가가 흐트러진 옷깃을 바로잡아 준다", nil, "mounted outofreach npc", "hand contact while", weak = true },
    { "한 걸음 물러서서 {target}에게 승자의 자리를 내어 준다", nil, "mounted", "body pace while" },
    { "검을 얼굴 앞에 곧게 세워 {target}의 승전을 기린다", "sword", "mounted", "hand while", w = 3 },
    { "방패를 두드려 {target}의 분전을 치하한다", "shield", nil, "hand while", w = 2 },
    { "자기 망토를 벗어 {target}의 어깨에 둘러 준다", "cold cloak", "mounted outofreach npc", "hand contact body while", w = 3, weak = true },
    { "안장 위에서 몸을 세워 {target}에게 승리의 예를 올린다", "mounted", nil, "body head while", w = 2 },
})
add("noble", "victory", "speech", {
    { "이 영광의 절반은 그대의 몫입니다." },
    { "물러서지 않는 모습, 똑똑히 보았습니다." },
    { "검보다 굳센 것이 신의임을 알았습니다." },
    { "승전의 기쁨을 함께 누리게 되어 영광입니다." },
    { "어둠 속에서도 승리는 우리를 찾아왔습니다.", "night", w = 2 },
    { "우리 깃발에 부끄럽지 않은 싸움이었습니다.", "guild", w = 3 },
    { "원숙한 솜씨를 곁에서 보며 많이 배웠습니다.", "seasoned", w = 2 },
    { "험한 땅도 그대의 기개는 꺾지 못하였습니다.", "grim", w = 2 },
})
add("noble", "thanks", "acts", {
    { "{target}에게 한 손을 내밀어 정중히 감사의 악수를 청한다", nil, "mounted outofreach", "hand contact while" },
    { "두 발을 가지런히 모으고 {target}에게 감사의 뜻을 전한다", nil, "mounted selftauren", "body while" },
    { "손끝을 이마에서 {target} 쪽으로 천천히 내려 감사를 표한다", nil, nil, "hand head pace while" },
    { "{target}의 호의를 품듯 두 손을 가슴께로 거두며 감사를 표한다", nil, nil, "hand body while" },
    { "투구를 벗어 옆구리에 끼고 {target}에게 고마움을 전한다", "helmet", nil, "hand head while", w = 3 },
    { "검 손잡이에 손을 얹고 {target}에게 보은을 맹세한다", "sword", nil, "hand while", w = 2 },
    { "{target}의 솜씨에 경의를 담아 감사를 표한다", "smith", "mounted", "body while", w = 3 },
    { "자리를 내어 주며 {target}에게 고마움을 표한다", "inn", "mounted npc", "body hand while", w = 2 },
})
add("noble", "thanks", "speech", {
    { "그 마음 씀을 헛되이 하지 않겠습니다." },
    { "청하기도 전에 살펴 주시니 송구합니다." },
    { "제게는 과분한 후의입니다." },
    { "받은 도움은 반드시 갚아 드리지요." },
    { "벗의 도움은 언제나 든든합니다.", "companion", w = 3 },
    { "맡긴 것을 살뜰히 지켜 주시니 감사합니다.", "banker", w = 3 },
    { "짐승을 돌보시는 손길이 참으로 정성스럽습니다. 감사합니다.", "stables", w = 2 },
    { "젊은 분의 속이 참으로 깊습니다.", "younger", w = 2 },
})
add("noble", "farewell", "acts", {
    { "{target}에게서 세 걸음 물러난 뒤에야 등을 돌린다", nil, "mounted", "body pace gone while", mute = true },
    { "두 손을 앞에 포개고 선 채 {target}에게 작별의 예를 갖춘다", nil, "mounted", "hand body while" },
    { "눈을 감고 {target}의 평안을 짧게 기원한 뒤 떠난다", nil, nil, "eyes gone while", mute = true },
    { "손바닥을 {target} 쪽으로 펴 들어 무사를 빌며 헤어진다", nil, nil, "hand gone while", mute = true },
    { "망토 자락을 여미며 {target}에게 하직 인사를 올린다", "cloak", nil, "body hand while", w = 2 },
    { "고삐를 천천히 당겨 돌아서며 {target}에게 손을 들어 작별한다", "mounted", nil, "hand pace gone while", w = 3, mute = true },
    { "문가에서 다시 돌아서서 {target}에게 작별의 절을 한다", "inn", "mounted", "body bow while", w = 2 },
    { "검 끝을 땅으로 내려 {target}에게 예를 올리고 물러난다", "sword", "mounted", "hand gone while", w = 2, mute = true },
})
add("noble", "farewell", "speech", {
    { "함께한 시간이 참으로 귀했습니다." },
    { "아쉽지만 여기서 인사를 올려야겠습니다." },
    { "그대가 뜻하는 바를 모두 이루시기를." },
    { "부르시면 언제든 다시 오겠습니다." },
    { "날이 찹니다. 옷깃을 단단히 여미십시오.", "cold", "undead", w = 2 },
    { "더위에 지치지 않도록 쉬어 가며 지내십시오.", "hot", "undead", w = 2 },
    { "동족이여, 우리 고향에 늘 복이 깃들기를.", "samepeople", "npc", w = 3 },
    { "낚싯대 끝에 늘 묵직한 손맛이 있기를.", "fisher", w = 3 },
})

---------------------------------------------------------------- Rough: 반말

add("rough", "toast", "acts", {
    { "술통 마개를 뽑는 시늉을 하며 {target}에게 한잔하자고 한다", nil, nil, "hand mug voice while" },
    { "자기 잔을 {target}의 손에 떠안기고 술병째 치켜든다", nil, "mounted", "hand mug contact while" },
    { "이로 마개를 뽑은 술병을 {target}에게 먼저 내민다", nil, "selfundead", "hand mug face while" },
    { "{target}에게 눈짓하고 단숨에 잔을 털어 넣는다", nil, nil, "eyes mug while", mute = true },
    { "도낏자루로 바닥을 쿵 찧고 {target}에게 건배를 외친다", "axe", "mounted", "hand mug voice while", w = 3, mute = true },
    { "장갑 낀 주먹으로 잔을 움켜쥐고 {target}에게 치켜든다", "gloves", nil, "hand mug while", w = 2 },
    { "안장 너머로 {target}에게 술병을 불쑥 내민다", "mounted", nil, "hand mug while", w = 3 },
    { "찬 손을 비비고는 {target}의 잔에 독한 술을 콸콸 붓는다", "cold", "mounted", "hand mug cold while", w = 2 },
})
add("rough", "toast", "speech", {
    { "혀 꼬부라질 때까지 가 보자!" },
    { "한 방울이라도 흘리면 벌주다." },
    { "네 낯짝 보니 술맛이 나네." },
    { "원수들 배나 아파라!" },
    { "숲 귀신도 한 모금 달라겠다.", "woods", w = 2 },
    { "아침 댓바람부터 마시는 맛, 너도 알지?", "morning", w = 3 },
    { "타우렌 배를 채우려면 통째로 가져와야지.", "tauren", "selftauren", w = 3 },
    { "음침한 동네일수록 술은 독해야 해.", "grim", w = 2 },
})
add("rough", "victory", "acts", {
    { "{target}(와/과) 주먹을 쿵 맞부딪친다", nil, "mounted outofreach", "hand contact" },
    { "목청껏 함성을 지르며 {target}에게 따라 외치라고 손짓한다", nil, nil, "voice hand joy while", mute = true },
    { "이겼다는 듯 {target}에게 턱을 치켜든다", nil, nil, "face head while" },
    { "{target}의 머리를 마구 헝클어뜨리며 이겼다고 낄낄댄다", nil, "stranger mounted outofreach short npc", "hand contact head joy while" },
    { "도끼를 어깨에 턱 걸치고 {target}(와/과) 나란히 거들먹거린다", "axe", "mounted", "hand body joy while", w = 3 },
    { "방패를 내던지듯 내려놓고 {target}에게 두 팔을 벌려 보인다", "shield", "mounted", "hand body while", w = 2 },
    { "철퇴를 빙 돌려 보이며 {target}에게 으스댄다", "mace", nil, "hand joy while", w = 3 },
    { "장갑을 벗어 흔들며 {target}에게 환호한다", "gloves", nil, "hand joy while", w = 2 },
})
add("rough", "victory", "speech", {
    { "덤빌 놈 더 없냐!" },
    { "봤지? 이렇게 하는 거야." },
    { "네 몫까지 팰 뻔했다." },
    { "손발이 척척 맞더라." },
    { "드워프 주먹 맵다는 말, 진짜더라.", "dwarf", "selfdwarf", w = 3 },
    { "풋내기치고는 제법인데?", "younger", "npc", w = 2 },
    { "이 추위에 몸 한번 잘 데웠네.", "cold", "selfundead", w = 2 },
    { "밤잠 설친 보람은 있네.", "night", "selfundead", w = 2 },
})
add("rough", "thanks", "acts", {
    { "{target}의 팔뚝을 꽉 잡고 고맙다고 흔든다", nil, "mounted outofreach npc", "hand contact while" },
    { "손가락을 하나씩 접어 가며 {target}에게 진 빚을 세어 보인다", nil, nil, "hand while" },
    { "{target}에게 주먹을 가볍게 들어 보이며 고마워한다", nil, nil, "hand gesture while" },
    { "헛기침을 하고는 {target}에게 고맙다고 우물거린다", nil, nil, "voice face while", mute = true },
    { "투구를 손마디로 똑똑 두드리며 {target}에게 고마움을 표한다", "helmet", nil, "hand head while", w = 3 },
    { "허리띠를 추스르며 {target}에게 고맙다는 듯 턱짓한다", "belt", nil, "hand head body while", w = 2 },
    { "{target}의 계산대를 손바닥으로 탁 치며 고마워한다", "counter", "mounted selfshort", "hand while", w = 2 },
    { "빗물을 훔치고는 {target}에게 고맙다며 손을 번쩍 든다", "rain", nil, "head hand while", w = 2 },
})
add("rough", "thanks", "speech", {
    { "네가 최고다, 이번만큼은." },
    { "뭘 이렇게까지. 아무튼 고맙다." },
    { "내가 은혜를 모르진 않아." },
    { "솔직히 혼자선 어림없었어." },
    { "덕분에 월척 좀 낚겠다.", "fisher", w = 3 },
    { "어린 게 속이 깊네. 고맙다.", "younger", "npc", w = 2 },
    { "연륜은 못 속이는구먼. 고맙다.", "seasoned", "npc", w = 2 },
    { "손 시린데 수고했다. 고맙다.", "cold", w = 2 },
})
add("rough", "farewell", "acts", {
    { "{target}에게 주먹으로 제 가슴을 퉁 치고는 휙 가 버린다", nil, "mounted", "hand gone while", mute = true },
    { "엄지로 제 어깨 너머를 가리키며 먼저 간다고 {target}에게 알린다", nil, nil, "hand gone while", mute = true },
    { "{target}에게 휘파람을 길게 한 번 불어 주고 떠난다", nil, nil, "voice face gone while", mute = true },
    { "손바닥을 툭툭 털고 이만 간다며 {target}에게 손짓한다", nil, nil, "hand gone while", mute = true },
    { "방패를 등에 메고 {target}에게 손을 흔든다", "shield", "mounted", "hand body while", w = 2 },
    { "도끼를 챙겨 들고 {target}에게 작별의 턱짓을 한다", "axe", nil, "hand head while", w = 3 },
    { "안장을 고쳐 앉으며 {target}에게 손을 휙 들어 작별한다", "mounted", nil, "hand while", w = 3 },
    { "망토를 뒤집어쓰고 {target}에게 손만 까딱하며 빗속으로 나선다", "rain cloak", "mounted", "hand body gone while", w = 3, mute = true },
})
add("rough", "farewell", "speech", {
    { "빚진 거 있으면 다음에 받으마." },
    { "어디 가서 맞고 다니지 마." },
    { "질질 끄는 건 질색이야. 간다!" },
    { "밥은 챙겨 먹고 살아라.", nil, "undead selfundead" },
    { "애송이, 겁 없이 나대지 마라.", "younger", "npc", w = 3 },
    { "동족끼리 또 보겠지. 잘 있어.", "samepeople", w = 2 },
    { "숲에서 길 잃고 징징대지 마.", "woods", "npc", w = 2 },
    { "아침부터 얼굴 봤으니 됐다. 간다.", "morning", w = 2 },
})

---------------------------------------------------------------- Mysterious: 하오체

add("mysterious", "toast", "acts", {
    { "잔 가장자리를 손톱으로 한 번 튕기고 {target}에게 들어 보인다", nil, nil, "hand mug gesture while" },
    { "{target}의 잔과 자기 잔을 천천히 맞바꾼다", nil, "mounted", "hand mug pace while" },
    { "잔 너머로 {target}(을/를) 응시하다가 잔을 까딱 들어 보이고 마신다", nil, nil, "eyes mug face while", mute = true },
    { "술에 적신 손가락으로 허공에 둥근 표식을 그리고 {target}에게 잔을 든다", nil, nil, "hand mug while" },
    { "두건 그늘 아래에서 {target}에게 잔을 치켜든다", "hood", nil, "hand mug head while", w = 2 },
    { "단검 끝으로 잔을 두드려 {target}에게 건배를 알린다", "dagger", nil, "hand mug while", w = 3 },
    { "달빛에 잔을 비춰 본 뒤 {target}에게 내민다", "night outdoors", "rain snow sand", "hand mug eyes while", w = 3 },
    { "구석 자리에서 {target}에게만 보이게 잔을 든다", "inn", "mounted", "hand mug hush while", w = 2 },
})
add("mysterious", "toast", "speech", {
    { "이 잔의 뜻은 그대만 알면 되오." },
    { "한때 잃었던 것을 위하여." },
    { "묻지 않는 벗이 가장 귀하오." },
    { "잔이 비기 전에 소원을 비시오." },
    { "초면에 나누는 잔이 가장 정직하오.", "stranger", w = 3 },
    { "험한 땅은 술 취한 혀를 엿듣는다오.", "grim", w = 2 },
    { "해가 더 높이 오르기 전에 비우시오.", "morning", w = 2 },
    { "도시의 벽에는 귀가 많소. 조용히 드시오.", "city", w = 2 },
})
add("mysterious", "victory", "acts", {
    { "입술에 손가락을 댄 채 {target}에게 눈으로 승리를 알린다", nil, nil, "hand face eyes while" },
    { "{target}의 그림자를 밟지 않게 비켜서며 경의를 보인다", nil, "mounted", "body while" },
    { "발끝으로 바닥에 선을 하나 긋고 {target}에게 싸움이 끝났음을 알린다", nil, "mounted selftauren", "body gesture while" },
    { "{target}의 손을 잠시 쥐었다 놓으며 승리를 나눈다", nil, "mounted outofreach", "hand contact while" },
    { "단검을 거두어 보이며 {target}에게 승리의 눈짓을 보낸다", "dagger", nil, "hand eyes while", w = 3 },
    { "지팡이 끝을 {target} 쪽으로 기울여 공을 인정한다", "staff", nil, "hand while", w = 3 },
    { "두건을 뒤로 넘기고 {target}에게 승리의 미소를 지어 보인다", "hood", nil, "hand head face while", w = 2 },
    { "어둠 속에서 {target} 곁으로 다가가 손바닥을 소리 없이 마주 댄다", "night", "mounted outofreach", "hand contact hush while", w = 2 },
})
add("mysterious", "victory", "speech", {
    { "끝은 늘 이렇게 조용한 법이오." },
    { "그대가 있어 패가 뒤집혔소." },
    { "이 승리에는 증인이 적을수록 좋소." },
    { "운명이 잠시 한눈을 팔았구려." },
    { "낯선 이에게 등을 맡길 줄은 몰랐소.", "stranger", w = 3 },
    { "이 땅은 진 자를 오래 기억한다오.", "grim", w = 2 },
    { "숲은 다 보았으나 말하지 않을 것이오.", "woods", w = 2 },
    { "흑마술이 때로는 반갑기도 하구려.", "warlock", w = 3 },
})
add("mysterious", "thanks", "acts", {
    { "빚을 잊지 않겠다는 듯 제 손바닥에 {target}의 이름을 적는 시늉을 한다", nil, nil, "hand while" },
    { "{target}의 귓가에 몸을 기울여 고맙다고 속삭인다", nil, "stranger mounted outofreach", "body voice hush while", mute = true },
    { "눈가를 손끝으로 짚어 {target}의 호의를 똑똑히 보았다는 감사를 전한다", nil, nil, "hand eyes while" },
    { "손바닥을 아래로 눕히고 {target}에게 은밀한 감사의 신호를 보낸다", nil, nil, "hand gesture while" },
    { "두건 끝을 살짝 당겨 {target}에게 감사의 뜻을 비친다", "hood", nil, "hand head while", w = 3 },
    { "칼집에 든 단검을 {target} 앞에 가로로 받쳐 들어 감사를 전한다", "dagger", nil, "hand body while", w = 2 },
    { "지팡이로 발치를 두 번 두드려 {target}에게 감사를 전한다", "staff", "mounted", "hand while", w = 2 },
    { "밤그늘에 몸을 낮추고 {target}에게 말없이 고마움을 표한다", "night", "mounted", "body bow hush while", w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "그대 속은 알 수 없으나, 아무튼 고맙소." },
    { "내 장부에 그대 이름이 올랐소." },
    { "갚는 날은 내가 고르겠소. 고맙소." },
    { "말은 아끼리다. 마음은 받았소." },
    { "낯선 손이 내민 도움이라 더 놀랍소.", "stranger", w = 3 },
    { "맡긴 비밀이 잘 있겠구려. 고맙소.", "banker", w = 3 },
    { "그대도 물속 깊은 비밀을 낚으시길. 고맙소.", "fisher", w = 2 },
    { "짐승들도 그대를 믿는 눈치요. 고맙소.", "stables", w = 2 },
})
add("mysterious", "farewell", "acts", {
    { "{target}에게 눈을 한 번 감았다 뜨고 발길을 돌린다", nil, "mounted", "eyes gone while", mute = true },
    { "{target}의 눈앞으로 손을 한 번 가볍게 그어 보이고 조용히 떠난다", nil, "mounted outofreach", "hand gone while", mute = true },
    { "{target}에게 빈 손바닥을 보였다가 천천히 쥐며 작별한다", nil, nil, "hand gesture while" },
    { "{target}의 곁을 스치며 낮게 작별을 흘린다", nil, "mounted", "body voice gone while", mute = true },
    { "두건을 깊이 눌러쓰며 {target}에게 조용히 작별을 고한다", "hood", nil, "hand head while", w = 3 },
    { "망토를 한 번 휘날리며 {target}에게서 멀어진다", "cloak", "mounted", "body gone while", w = 2, mute = true },
    { "어둠에 반쯤 잠긴 채 {target}에게 손을 들어 보이고 사라진다", "night", "mounted", "hand body gone while", w = 2, mute = true },
    { "고삐를 쥔 손의 두 손가락만 펴서 {target}에게 작별한다", "mounted", nil, "hand while", w = 3 },
})
add("mysterious", "farewell", "speech", {
    { "헤어짐도 하나의 징조라오." },
    { "오늘의 이야기는 여기까지 해 둡시다.", nil, "night" },
    { "굳이 찾지 않아도 되오. 때가 되면 내가 가리다." },
    { "그대의 비밀이 늘 안전하기를." },
    { "서로 사연은 묻지 않고 헤어지는 것이 좋겠소.", "stranger", "npc", w = 3 },
    { "아침 햇살에 그림자가 물러가듯 가겠소.", "morning outdoors", "rain snow sand", w = 2 },
    { "도시의 골목에는 보는 눈이 많으니 조심하시오.", "city", "npc", w = 2 },
    { "약초 냄새가 나거든 내가 다녀간 줄 아시오.", "herbs", "npc", w = 3 },
})

---------------------------------------------------------------- Jovial: 해요체

add("jovial", "toast", "acts", {
    { "잔을 머리에 얹는 묘기를 부리며 {target}에게 건배를 청한다", nil, "mounted", "head mug joy while" },
    { "{target}에게 건배사를 거창하게 늘어놓으며 잔을 흔든다", nil, nil, "hand mug voice joy while", mute = true },
    { "콧수염처럼 거품을 묻힌 채 {target}에게 잔을 들어 보인다", nil, "selfundead", "hand mug face while" },
    { "{target}에게 잔을 내밀었다 뺐다 장난치다가 쨍 하고 부딪친다", nil, "mounted outofreach", "hand mug joy while" },
    { "허리띠를 한 칸 풀고 {target}에게 술잔을 치켜든다", "belt", nil, "hand mug body while", w = 2 },
    { "투구를 술잔인 양 들고 {target}에게 건배하는 시늉을 한다", "helmet", nil, "hand mug head joy while", w = 3 },
    { "눈 뭉치를 잔에 퐁당 넣고 {target}에게 들어 보인다", "snow outdoors", "mounted", "hand mug cold while", w = 3 },
    { "한쪽 장화를 의자에 턱 올리고 {target}에게 잔을 치켜든다", "inn boots", "mounted selftauren", "body hand mug while", w = 2 },
})
add("jovial", "toast", "speech", {
    { "건배사 준비했는데 까먹었어요!" },
    { "제 잔이 더 작아 보이는데, 착각이죠?" },
    { "오래오래 같이 떠들 수 있기를!" },
    { "웃다가 뿜으면 안 돼요!" },
    { "노움 잔에도 넘치게, 공평하게!", "gnome", w = 3 },
    { "우리 식구 술값은 제가 책임질게요. 이번만요!", "guild inn", w = 2 },
    { "백전노장의 무용담에 한 잔! 짧게 부탁해요.", "seasoned", "npc", w = 2 },
    { "우리 햇병아리를 위해 건배, 박수!", "younger", "npc", w = 2 },
})
add("jovial", "victory", "acts", {
    { "승리의 나팔을 입으로 불며 {target} 앞을 행진한다", nil, "mounted", "voice body joy pace while", mute = true },
    { "{target}의 팔을 번쩍 들어 올리며 최고의 용사라고 외친다", nil, "mounted outofreach npc", "hand contact voice joy while" },
    { "보이지 않는 훈장을 {target}의 가슴에 달아 준다", nil, "mounted outofreach npc", "hand contact while" },
    { "{target}에게 이마의 땀을 훔치는 시늉을 하며 휴 하고 웃는다", nil, "selfundead", "hand face joy while" },
    { "방패를 썰매처럼 깔고 앉아 {target}에게 만세를 부른다", "shield", "mounted", "hand body voice joy while", w = 3, mute = true },
    { "망토를 깃발처럼 휘두르며 {target}에게 승전보를 알린다", "cloak", "mounted", "hand body voice joy while", w = 3, mute = true },
    { "지팡이를 빙글빙글 돌리며 {target} 주위에서 깡충거린다", "staff", "mounted selftauren selfundead", "hand body joy while", w = 2 },
    { "눈을 뭉쳐 하늘 높이 던지며 {target}에게 환호한다", "snow outdoors", nil, "hand joy cold while", w = 2 },
})
add("jovial", "victory", "speech", {
    { "우리 노래 하나 지어야겠어요!" },
    { "방금 건 연습이었다고 해도 믿겠어요?" },
    { "심장이 아직도 쿵쿵거려요!", nil, "selfundead" },
    { "그쪽 편이라 천만다행이에요!" },
    { "타우렌이 앞에 서니까 벽처럼 든든하네요!", "tauren", w = 3 },
    { "그렇게 매섭게 싸우는 비결이 뭐예요!", "short", "selfshort npc", w = 2 },
    { "밤새도록 자랑해도 되겠죠?", "night", w = 2 },
    { "숲의 새들도 놀라 자빠졌겠어요!", "woods", w = 2 },
})
add("jovial", "thanks", "acts", {
    { "두 팔로 커다란 원을 그리며 {target}에게 고마움의 크기를 보여 준다", nil, nil, "hand body joy while" },
    { "{target}에게 두 손을 나비처럼 팔랑이며 고마워한다", nil, nil, "hand joy while" },
    { "광대처럼 한 바퀴 빙 돌고 {target}에게 감사 인사를 바친다", nil, "mounted", "body joy while" },
    { "보이지 않는 금화 자루를 {target}에게 안겨 주며 고마워한다", nil, "mounted", "hand joy while" },
    { "투구를 벗었다 썼다 하며 {target}에게 연신 고맙다고 한다", "helmet", nil, "hand head voice joy while", w = 3 },
    { "망토 자락을 펼쳐 들고 {target}에게 호들갑스럽게 감사를 바친다", "cloak", "mounted", "hand body joy while", w = 2 },
    { "장화 뒤축을 딱 부딪치며 {target}에게 고마움의 경례를 붙인다", "boots", "mounted selftauren selftroll", "body hand while", w = 2 },
    { "{target}의 계산대에 턱을 괴고 감사의 눈웃음을 보낸다", "counter", "mounted selfshort", "face eyes while", w = 2 },
})
add("jovial", "thanks", "speech", {
    { "제 마음속 일등이에요!" },
    { "어휴, 황송해서 몸 둘 바를 모르겠네요!" },
    { "갚을 게 자꾸 쌓이는데 어쩌죠?" },
    { "믿을 구석이 있다는 게 이렇게 좋네요!" },
    { "역시 동족밖에 없네요!", "samepeople", w = 2 },
    { "오늘부터 스승님이라고 부를게요!", "seasoned", "npc night", w = 3 },
    { "어린데 어쩜 이리 기특해요!", "younger", "npc", w = 2 },
    { "이 더위에 고생했어요, 고마워요!", "hot", w = 2 },
})
add("jovial", "farewell", "acts", {
    { "{target}에게 작별의 노래를 한 소절 뽑고 떠난다", nil, nil, "voice gone while", mute = true },
    { "가는 척했다가 되돌아와 {target}에게 다시 손을 흔든다", nil, "mounted", "hand body while" },
    { "게걸음으로 물러나며 {target}에게 손가락을 꼼지락거려 보인다", nil, "mounted", "body hand joy gone while", mute = true },
    { "{target}(와/과) 새끼손가락을 걸고 다시 만나자고 약속한다", nil, "mounted outofreach npc", "hand contact voice while" },
    { "투구를 눌러쓰다 앞이 안 보이는 척하며 {target}에게 작별한다", "helmet", nil, "hand head while", w = 2 },
    { "장화를 탁탁 구르고 {target}에게 손을 흔들며 행진하듯 떠난다", "boots", "mounted selftauren selftroll", "body pace gone while", w = 2, mute = true },
    { "고삐를 흔들며 {target}에게 요란하게 작별 인사를 외친다", "mounted", nil, "hand voice while", w = 3, mute = true },
    { "눈 위에 발자국으로 동그라미를 그리고 {target}에게 손을 흔든다", "snow outdoors", "mounted", "hand body while", w = 3 },
})
add("jovial", "farewell", "speech", {
    { "아쉬운 티 안 내려 했는데 벌써 들켰네요!" },
    { "헤어지는 연습은 해도 안 늘어요." },
    { "웃는 얼굴 그대로 또 만나요!" },
    { "뒤통수 따갑게 쳐다보지 마요!" },
    { "아침부터 헤어지다니, 해 지기도 전에 보고 싶겠어요!", "morning", "npc", w = 2 },
    { "좋은 저녁 보내요, 제 몫까지!", "evening", "undead", w = 2 },
    { "어르신, 무릎 조심하세요!", "seasoned", "npc undead", w = 2 },
    { "빵빵한 지갑으로 다시 올게요, 꿈은 크게!", "merchant", w = 3 },
})

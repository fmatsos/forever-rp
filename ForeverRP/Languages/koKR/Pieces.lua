local _, FRP = ...

-- Korean (koKR), written in the language: dev/LANGUAGES.md.
-- Speech levels, one per tone: rough 반말, noble 하십시오체, mysterious 하오체, jovial 해요체. Acts and manners are
-- narration in -ㄴ다. Voices are shared by the four tones: no address level there, or the rough flag.
-- Particles that depend on a name are written {target}(을/를), {me}(이라/라), {target}(이): see grammar.finish.

local P, V = {}, {}

-- "joy", taken up by merry acts and manners and by words for the fallen: never both in one line.

---------------------------------------------------------------- Rough: 반말

P.rough = {
acts = {
    { "{target}에게 손가락 두 개로 까딱 인사한다", nil, "present", "hand while" },
    { "{target} 쪽으로 고개를 까딱한다", nil, nil, "head while" },
    { "{target}에게 턱짓으로 알은체한다", nil, nil, "head while" },
    { "{target}에게 투박하게 인사를 웅얼거린다", nil, nil, "voice", mute = true },
    { "{target}에게 짧은 고갯짓으로 인사를 대신한다", nil, "selfundead", "head while", mute = true },
    { "{target} 앞에 멈춰 선다", nil, "mounted", "body", weak = true },
    { "{target} 앞을 떡하니 막아선다", nil, "mounted npc", "body", weak = true },
    { "{target} 곁에서 걸음을 늦춘다", nil, "inn mounted npc", "body while", weak = true },
    { "{target}의 어깨를 툭 친다", "known", "mounted outofreach", "hand contact face eyes tap" },
    { "{target}에게 손을 번쩍 들어 보인다", nil, "present", "hand face gesture pace while" },
    { "손을 옷에 쓱 닦고 {target}에게 내민다", nil, "mounted npc", "hand contact while" },
    { "{target}(이) 누구인지 눈을 가늘게 뜨고 살핀다", "stranger", "npc", "eyes while", weak = true },
    { "안장 위에서 {target}에게 고개를 까딱한다", "mounted", nil, "head while", w = 2 },
    { "탁자를 두드려 {target}(을/를) 부른다", "inn", "mounted npc", "hand while", w = 2 },
    { "{target}의 계산대에 팔꿈치를 걸친다", "counter", "mounted selfshort", "body hand", weak = true, w = 2 },
    { "{target} 곁에서 일손이 비기를 기다린다", "smith", "mounted", "eyes while", weak = true, w = 2 },
    { "{target}에게 주먹을 들어 보이고 씩 웃는다", "companion", nil, "hand face joy while", w = 2 },
    { "한 손을 허리에 얹고 {target}(을/를) 쳐다본다", nil, nil, "hand eyes while", weak = true },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠깐 뜸을 들이고", nil, nil, "while" },
    { "안장에 앉은 채", "mounted", nil, "body while" },
    { "그러고는 스스럼없이 말한다", nil, nil, "voice", voiced = true },
    { "그러고는 편하게 말한다", nil, nil, "voice", voiced = true },
},
speech = {
    { "어이, 잘 지내냐?", nil, "stranger" }, { "살아 있었냐.", "known", "npc undead" },
    { "낯선 얼굴인데. 어디서 왔어?", "stranger", "npc" }, { "길 잃었냐? 그런 얼굴인데.", "stranger outdoors", "npc" },
    { "거기 멀뚱히 서서 뭐 해?", nil, "npc" }, { "얼굴 좋아졌네.", "known", "npc undead" }, { "또 보네. 질긴 인연이야.", "known" },
    { "별일 없지? 있으면 말하고.", "known" }, { "왔구나! 앉아, 앉아.", "companion inn", "npc", nil, w = 2 },
    { "네 얼굴 보니 살 것 같다.", "companion", "selfundead" }, { "요즘 어디를 싸돌아다녔냐?", "known", "npc" },
    { "몸조심해. 여긴 만만한 데가 아니야.", "grim", nil, nil, w = 2 }, { "춥다. 얼어 죽겠네.", "cold", "selfundead", "cold", w = 2 },
    { "덥다. 목이 바짝 타는군.", "hot", "selfundead", "hot", w = 2 }, 
    { "일찍도 일어났네.", "morning", "npc" }, { "하루도 다 갔군. 한잔해야지.", "evening", "npc night", w = 2 },
    { "별 용건은 없어. 그냥 인사나 하려고." }, { "뭐 필요한 거 있으면 말해.", nil, "npc" }, { "오늘 일진은 좀 어떠냐?", nil, "night stranger" },
 { "목 아프다. 좀 앉아라.", "tall selfshort", "npc mounted", nil, w = 2 },
    { "드워프끼리는 말이 통하지. 안 그래?", "dwarf selfdwarf", nil, nil, w = 2 }, { "노움이냐? 발밑 조심해야겠군.", "gnome stranger", "selfgnome npc", w = 2 },

    { "마법사냐? 나한테 주문 걸지 마.", "mage", "npc", nil, w = 2 }, { "악마는 저만치 떼어 놔.", "warlock", "npc", nil, w = 2 },
    { "네 짐승, 사람은 안 물지?", "hunter", "npc", w = 2 },
    { "갑옷 한번 묵직해 보이네.", "armored", "npc" }, { "다치면 너부터 찾으면 되겠네.", "healer", "npc", nil, w = 2 },
    { "풋내기 티가 나는데. 조심해라.", "younger", "npc", nil, w = 2 }, { "보통내기가 아닌데. 제법 하겠어.", "seasoned", "npc", nil, w = 2 },
    { "한 식구끼리 모른 척하기 없기다.", "guild", nil, nil, w = 2 },
    { "나 {me}(이)야. 잘 부탁해.", "present" }, { "{me}(이라/라)고 불러. 그게 편해.", "present" }, { "난 {me}. 긴말은 안 해.", "present" },
    { "{me}(이)다. 네 이름은?", "present", "npc" }, { "난 {me}(이)야. 반갑다.", "present" },
    { "일은 할 만해?", "npc" }, { "뭐 새로운 소식 없어?", "npc" }, { "잠깐 시간 좀 내 봐.", "npc" }, { "나 왔다. 안 반갑냐?", "npc liked", nil, nil, w = 2 },
    { "하던 일 마저 해. 안 급하니까.", "npc" }, { "여긴 올 때마다 그대로네.", "npc liked" }, { "뭐 좀 물어봐도 되지?", "npc" },
    { "거 참, 바빠 보이네.", "npc" }, { "수고가 많다.", "npc" },
    { "맥주 한 잔. 거품은 빼고.", "innkeeper", nil, nil, w = 2 }, { "빈방 있어? 눈 좀 붙이게.", "innkeeper", nil, nil, w = 2 },
    { "연장 좀 봐 줘. 영 무뎌졌어.", "smith", w = 2 },
    { "뭐 수상한 놈 못 봤어?", "guard", nil, nil, w = 2 }, { "내 짐승 좀 맡아 줘. 살살 다루고.", "stables", nil, nil, w = 2 },
    { "한 수 가르쳐 줘. 몸은 튼튼하니까.", "trainer", nil, nil, w = 2 }, { "입질은 좀 있어?", "fisher", nil, nil, w = 2 },
    { "내 돈 잘 있지?", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "{target}(을/를) 와락 끌어안는다", nil, "mounted outofreach", "hand contact pace" }, { "어깨로 {target}(을/를) 툭 밀친다", nil, "mounted outofreach short", "body contact eyes tap while", weak = true },
    { "{target}의 등을 철썩 친다", nil, "mounted outofreach", "hand contact eyes" }, { "{target}(을/를) 알아보고 반색한다", nil, nil, "voice eyes while", mute = true },
    { "두 팔을 벌리고 {target}에게 다가간다", nil, "mounted", "body hand while" }, { "{target}(을/를) 알아보고 고개를 끄덕인다", nil, nil, "head eyes while", weak = true },
    { "{target}에게 이리 오라고 손짓한다", nil, nil, "hand while", weak = true }, { "{target}의 손을 으스러져라 움켜쥔다", nil, "mounted", "hand contact" },
    { "{target}에게 의자를 끌어다 준다", "inn", "mounted", "hand while", w = 2 }, { "{target}(을/를) 보고 고삐를 잡아당긴다", "mounted", nil, "body hand while", weak = true, w = 2 },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠깐 멈칫했다가", nil, nil, "body pace while" },
},
speech = {
    { "돌아왔구나!" }, { "왜 이제 와?" }, { "걱정했잖아." }, { "그 얼굴 다시 보니 좋네." },
    { "드디어 납셨군." }, { "돌아올 줄 알았어. 내기라도 걸 걸 그랬네." }, { "너 없으니 심심해 죽는 줄 알았다." }, { "우리 어디까지 얘기했더라?" },
 { "앉아. 얘기 좀 하자.", "inn", "mounted", w = 2 },
 { "너 더 컸냐? 목 아프다.", "tall selfshort", nil, nil, w = 2 },
    { "네 악마가 아직 널 안 잡아먹었냐?", "warlock", nil, nil, w = 2 }, { "그 짐승 놈은 잘 있고?", "hunter", nil, nil, w = 2 },
 { "일족에서 네 안부를 묻더라.", "dwarf selfdwarf", nil, nil, w = 2 },
    { "이리 와. 들려줄 얘기가 있어." }, { "네 허풍이 그립더라." }, { "그동안 어딜 쏘다녔어?" }, { "얼굴은 그대로네." },
    { "둘 다 참 멀리도 돌아왔네." }, { "같이 투덜댈 녀석이 없었어." }, { "네가 그리 쉽게 사라질 녀석은 아니지." },
    { "네 자리는 비워 뒀다.", "inn" },
} },
toast = {
acts = {
    { "{target}(와/과) 잔을 쾅 부딪친다", nil, "mounted", "hand mug joy" }, { "{target} 쪽으로 술잔을 번쩍 든다", nil, nil, "hand mug pace while" },
    { "{target} 앞으로 술잔을 쭉 밀어 준다", "inn", "mounted", "hand mug while", w = 2 }, { "{target}(와/과) 잔을 맞부딪친다", nil, nil, "hand mug" },
    { "{target}의 건강을 빌고 잔을 비운다", nil, "undead", "hand mug voice drunk while", mute = true }, { "{target}에게 잔을 들어 보이고 비운 뒤 거하게 트림한다", nil, "selfundead", "hand mug voice face while", mute = true }, { "{target}의 잔을 채우고 건배를 청한다", nil, "mounted", "hand mug while" },
    { "{target}에게 술주머니를 건넨다", nil, "inn", "hand mug" }, { "{target}(을/를) 위해 잔으로 탁자를 두드린다", "inn", "mounted", "hand mug while" },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠깐 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "건배!" }, { "마셔. 속이 확 풀릴 거다.", nil, "hot" }, { "남기지 말고 쭉!" }, { "우리 뼈다귀가 버티는 그날까지!" },
    { "목이 따끔하면 좋은 술이야." }, { "마시고 나서 얘기해." }, { "다음 잔은 네가 사라." }, { "싸움판에서 살아 돌아온 놈들을 위하여!" },
    { "목마른 얼굴이네. 받아." }, { "천천히 마셔. 아직 풋내기잖아.", "younger" }, { "술 마실 줄 아는 녀석이 왔군.", "dwarf", w = 2 },
    { "엘프가 맥주를 얼마나 버티나 보자.", "elf", "selfelf", w = 2 }, { "잔이 너보다 크다, 야.", "gnome", "selfshort", nil, w = 2 },
    { "내 잔에 마법은 걸지 마.", "mage", nil, nil, w = 2 }, { "추위엔 이게 최고지.", "cold", nil, "cold", w = 2 },
    { "이 더위에 마다할 수 있나.", "hot", nil, "hot", w = 2 }, { "마지막 잔이다. 아니, 끝에서 두 번째.", "night" }, { "우리 깃발을 위하여!", "guild", nil, nil, w = 2 },
    { "네 건강에 한 잔, 내 건강에 한 잔.", nil, "undead selfundead" }, { "비워. 또 따르게." }, 
    { "이 집 술통을 위하여!", "inn" }, { "내일 일은 내일 걱정하자고." }, { "목구멍 마를 날 없기를!" },
    { "한 잔은 목 축이고 한 잔은 즐기고." }, { "뭘 봐. 잔이나 들어." }, { "먼저 뻗는 놈이 지는 거다.", "inn" },
    { "안 마시면 내가 마신다." }, { "목숨 붙어 있는 동안 마시자.", nil, "undead selfundead" },
} },
battle = {
acts = {
    { "{target} 옆에서 손마디를 우두둑 꺾는다", nil, nil, "hand eyes while" }, { "팔꿈치로 {target}(을/를) 쿡 찌른다", nil, "mounted outofreach", "body contact while", weak = true },
 { "{target} 앞을 지키고 서서 무기를 움켜쥔다", "weapon", "mounted", "hand body while" },
    { "{target}에게 뒤에 있으라고 손짓한다", nil, "seasoned", "hand while" }, { "{target}에게 턱짓으로 적을 가리킨다", nil, nil, "head while" },
    { "이를 악물고 {target}에게 고개를 끄덕인다", nil, nil, "face head while" }, { "{target}의 주먹에 주먹을 맞부딪친다", nil, "mounted outofreach", "hand contact" },
},
manners = {
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠깐 뜸을 들이고", nil, nil, "while" },
    { "서두르지 않고", nil, nil, "pace while" },
},
speech = {
    { "본때를 보여 주자!" }, { "겁나면 뒤에 붙어.", nil, "seasoned warrior" }, { "일단 패고 얘기는 나중에." },
    { "내 뒤는 네가 봐라." }, { "내가 자빠지면 일으켜 줘." }, { "준비됐냐? 난 됐다." }, { "자, 빨리 끝내자." }, { "한바탕하겠구만." },
    { "더 험한 꼴도 봤어." }, { "마법이나 날려. 나머진 내가 해.", "mage", nil, nil, w = 2 }, { "일 꼬이면 나 살려야 한다, 알지?", "healer", nil, nil, w = 2 },
    { "너랑 나, 앞장선다.", "warrior", nil, nil, w = 2 }, { "네 짐승이랑 내가 먼저 간다.", "hunter", nil, nil, w = 2 }, { "내가 시선 끌 테니 뒤를 찔러.", "rogue", nil, nil, w = 2 },
    { "네 악마가 날 물지 않게 해.", "warlock", nil, nil, w = 2 }, { "잘 보고 배워.", "younger", nil, nil, w = 2 },
    { "네가 앞서라. 솜씨 좀 보자.", "seasoned", nil, nil, w = 2 }, { "무릎을 노려. 네 키에 딱이야.", "gnome", "selfshort", nil, w = 2 }, { "놈들 무릎은 내가 맡는다.", "selfshort" },
    { "숨 아껴. 소리는 나중에 질러.", nil, "undead" }, { "옆으로 비켜. 내가 크게 휘두를 거니까." }, { "들어가서, 패고, 나온다." }, { "주먹이 근질거리는데." },
    { "내가 뛰면 너도 뛰어." }, { "내 뒤에 숨어. 자리는 널찍하다.", nil, "short selfshort" }, { "자리 좀 넓게 비워." }, { "걱정 마. 작전은 있어. 그냥 패는 거야." },
    { "피 튀기게 생겼군." },
} },
victory = {
acts = {
    { "{target}의 등을 탕탕 두드린다", nil, "mounted outofreach", "hand contact eyes joy" }, { "주먹을 치켜들고 {target}(을/를) 쳐다본다", nil, nil, "hand eyes joy while", weak = true },
    { "{target}에게 엄지를 척 세워 보인다", nil, nil, "hand joy gesture" }, { "가쁜 숨 사이로 {target}에게 씩 웃는다", nil, "selfundead", "face voice joy while", weak = true },
    { "무기를 거두고 {target}에게 고개를 끄덕인다", "weapon", nil, "hand head while" }, { "{target}의 손바닥을 짝 소리 나게 친다", nil, "mounted outofreach", "hand contact joy" },
    { "털썩 주저앉아 {target}에게 손을 흔든다", nil, "mounted", "body hand joy while" }, { "{target}에게 물주머니를 휙 던진다", nil, nil, "hand mug joy" },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠깐 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "해치웠다!" }, { "살아 있으면 됐어.", nil, "undead selfundead" }, { "별것도 아니었네." }, { "한 판 더?" },
    { "잘 싸우더라. 진짜로." }, { "이 맛에 싸우지." }, { "다리가 후들거리네. 비밀이다." }, { "네 덕에 안 뻗었다고 치자." }, { "이제 술이나 마시러 가자." },
    { "아까 그 한 방, 쓸 만했어." }, { "멀쩡하냐? 어디 보자." }, { "땀 좀 뺐네.", nil, "selfundead" },
    { "네가 뒤에 있으니 맘 놓고 팼다.", "healer", nil, nil, w = 2 }, { "마법 솜씨 제법이던데.", "mage", nil, nil, w = 2 },
    { "네 짐승한테 고기 좀 줘라.", "hunter", nil, nil, w = 2 }, { "한몫 제대로 하던데.", "warrior", w = 2 },
 { "너 같은 녀석 옆이라 편하더라.", "seasoned" },
    { "우리 패거리, 쓸 만하지?", "guild", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "{target}에게 고개를 크게 끄덕인다", nil, nil, "head", weak = true }, { "{target}의 어깨를 두어 번 두드린다", nil, "mounted outofreach npc", "hand contact while", weak = true },
    { "가슴을 짚고 {target}에게 고마움을 전한다", nil, nil, "hand while" }, { "{target}에게 고맙다는 손짓을 해 보인다", nil, nil, "hand gesture while" },
    { "{target}에게 투박하게 고개를 숙인다", nil, "mounted", "head body" }, { "{target}에게 술 한 잔을 사겠다고 손짓한다", nil, nil, "hand mug while" },
    { "{target}(을/를) 앞에 두고 뒷머리를 긁적인다", nil, nil, "hand eyes while", weak = true }, { "{target}에게 두 손가락으로 경례한다", nil, nil, "hand while", weak = true },
},
manners = {
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠깐 뜸을 들이고", nil, nil, "while" },
    { "멋쩍은 듯", nil, nil, "face while" },
},
speech = {
    { "고맙다." }, { "신세 졌다." }, { "이 빚은 갚는다." }, { "너, 괜찮은 녀석이네." }, { "말로 하긴 쑥스럽지만, 고맙다." },
    { "덕분에 살았다.", nil, "selfundead" }, { "이 일은 안 잊으마." }, { "다음엔 내가 도와주지." }, { "빈말 아니야. 진짜 고맙다." }, { "이 은혜, 술로 갚지." },
    { "네가 아니었으면 골치 아팠어." }, { "나 원래 이런 말 안 해. 고맙다." }, { "필요하면 불러. 당장 간다." },
    { "수고했다. 거스름돈은 가져.", "merchant" }, { "솜씨 하나는 알아줘야 해.", "smith" }, { "잘 먹고 잘 쉬었다.", "innkeeper" },
    { "배운 건 안 까먹으마.", "trainer" }, { "수고해. 여긴 네가 있어 든든하다.", "guard" },
    { "치유하는 손은 늘 고맙지.", "healer", nil, nil, w = 2 }, { "한 식구 좋다는 게 뭐냐.", "guild" },
} },
farewell = {
acts = {
    { "{target}에게 손을 휘휘 젓고 자리를 뜬다", nil, "npc mounted", "hand gone while", mute = true }, { "돌아선 채 {target}에게 손만 흔들며 떠난다", nil, "mounted", "hand gone while", mute = true },
    { "{target}에게 턱짓하고 길을 나선다", nil, "inn", "head gone while", mute = true }, { "{target}의 어깨를 툭 친다", nil, "mounted outofreach npc", "hand contact eyes tap", weak = true },
    { "{target}에게 고개를 까딱한다", nil, nil, "head", weak = true }, { "짐을 둘러메고 {target}(을/를) 돌아본다", nil, "mounted", "body eyes hand while", weak = true },
    { "{target}에게 손가락 두 개로 인사를 던진다", nil, nil, "hand while", weak = true }, { "{target}의 손을 꽉 잡았다 놓는다", nil, "mounted npc", "hand contact while" },
    { "고삐를 고쳐 쥐고 {target}(을/를) 돌아본다", "mounted", nil, "hand eyes while", weak = true, w = 2 },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠깐 멈칫했다가", nil, nil, "body pace while" },
},
speech = {
    { "간다." }, { "다음에 보자." }, { "이만 가 본다." }, { "또 들를게.", "npc" }, { "잘 있어라." }, { "그럼 수고해라." }, { "죽지 마라.", nil, "undead npc" }, { "또 보자고." }, { "몸조심해. 진담이야." }, { "길에서 자빠지지 말고.", nil, "npc" },
    { "살아서 봐.", nil, "undead selfundead npc" }, { "난 이만. 할 일이 있어." }, { "다음에 한잔해." }, { "나 간다. 더 있다간 정들겠다." },
    { "너무 오래 안 보이면 찾으러 간다.", "companion", "npc" }, { "잘 있어라. 가게 털리지 말고.", "merchant" }, { "불씨 꺼뜨리지 마.", "smith" },
    { "내 침대 남 주지 마.", "innkeeper", nil, nil, w = 2 }, { "졸지 말고 잘 지켜.", "guard" }, { "어두우니 발밑 봐.", "night outdoors" },
    { "감기 걸리지 마.", "cold", "undead" }, { "그늘로 다녀.", "hot", "npc night evening" }, { "네 뿔이 안 걸리게 고개 숙여.", "tauren inn", nil, nil, w = 2 },
} },
} }

---------------------------------------------------------------- Noble: 하십시오체

P.noble = {
acts = {
    { "{target}에게 정중히 고개를 숙인다", nil, nil, "head body" },
    { "가슴에 손을 얹고 {target}에게 예를 표한다", nil, nil, "hand body while" },
    { "{target}에게 허리를 굽혀 절한다", nil, "mounted", "body bow" },
    { "{target}에게 손을 들어 인사한다", nil, nil, "hand while" },
    { "{target} 앞에서 자세를 바로 한다", nil, "mounted", "body while", weak = true },
    { "{target}에게 길을 비켜 주고 목례한다", nil, "mounted", "body head eyes while" },
    { "{target}에게 눈인사를 건넨다", nil, nil, "eyes" },
    { "{target}에게 나직이 축복의 말을 읊조린다", nil, nil, "voice", mute = true },
    { "{target}(을/를) 향해 천천히 돌아선다", nil, "mounted", "body pace while", weak = true },
    { "{target}에게 다가가 걸음을 멈춘다", nil, "mounted", "body", weak = true },
    { "{target}에게 손을 내밀어 악수를 청한다", nil, "mounted outofreach npc", "hand contact while" },
    { "한 걸음 물러서서 {target}에게 예를 갖춘다", nil, "mounted", "body while" },
    { "안장 위에서 {target}에게 정중히 목례한다", "mounted", nil, "head while", w = 2 },
    { "자리에서 일어나 {target}(을/를) 맞이한다", "inn", "mounted npc", "body while", w = 2 },
    { "{target}의 일이 끝나기를 잠자코 기다린다", "counter", "mounted", "eyes", weak = true, w = 2 },
    { "{target}에게 투구를 벗는 시늉으로 인사한다", "selfpaladin helmet", nil, "hand head while", w = 2 },
    { "{target} 앞에서 자세를 가다듬고 눈을 마주 본다", "short", "selfshort mounted", "body eyes while", weak = true, w = 2 },
},
manners = {
    { "차분하게", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "서두르지 않고", nil, nil, "pace while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
    { "그러고는 차분한 목소리로 말한다", nil, nil, "voice", voiced = true, quiet = true },
    { "정중하게 묻는다", nil, nil, "voice", voiced = true, asks = true },
},
speech = {
    { "{salutation}입니다.", nil, "present" }, { "{salutation}입니다. 방해가 되지 않았으면 합니다." }, { "길에서 뵙게 되니 반갑습니다.", "outdoors", "npc" },
    { "제가 도울 일이 있겠습니까?", "stranger", "npc" }, { "길을 찾고 계신 듯합니다.", "stranger outdoors", "npc" }, { "뵙게 되어 영광입니다.", "stranger", "npc" },
    { "다시 뵈니 반갑습니다.", "known" }, { "그간 평안하셨습니까?", "known" }, { "그대를 다시 보니 마음이 놓입니다.", "companion" },
    { "귀한 벗을 여기서 만났습니다.", "companion" }, { "앉으시지요. 긴 이야기를 듣고 싶습니다.", "companion inn", "npc", nil, w = 2 },
    { "한 지붕 아래에서 만난 것도 인연입니다.", "inn", "npc", nil, w = 2 }, { "이 도성에서 뵙다니 뜻밖입니다.", "city known", "npc", nil, w = 2 },
    { "이 땅에서는 부디 경계를 늦추지 마십시오.", "grim", nil, nil, w = 2 }, { "날이 찹니다. 몸을 살피십시오.", "cold", "undead", "cold", w = 2 },
    { "볕이 뜨겁습니다. 물을 아끼지 마십시오.", "hot", "night undead evening", "hot", w = 2 }, { "밤이 깊었는데, 별일 없으십니까?", "night outdoors", "npc", nil, w = 2 },
    { "이 아침이 그대에게 상서롭기를.", "morning", "npc" }, { "오늘 하루도 고단하셨겠습니다.", "evening", "night" },
    { "잠시 인사 올리겠습니다." }, { "인사를 나눌 수 있어 기쁩니다.", nil, "npc known companion" }, { "별고 없으셨습니까?", nil, "stranger" },
    { "성함을 여쭈어도 되겠습니까?", "stranger", "npc" }, { "굳센 드워프를 뵙게 되어 든든합니다.", "dwarf", "selfdwarf npc", w = 2 },
    { "노움의 지혜는 익히 들었습니다.", "gnome", "selfgnome npc", nil, w = 2 }, { "그대 일족의 오랜 지혜에 경의를 표합니다.", "elf", "selfelf npc", nil, w = 2 },
    { "대지를 섬기는 일족께 경의를 표합니다.", "tauren", "selftauren npc", nil, w = 2 }, { "동족을 만나니 마음이 든든합니다.", "samepeople", "npc", nil, w = 2 },
    { "빛의 가호가 그대 곁에 머물기를.", "paladin", "npc", nil, w = 2 }, { "그대의 학식을 한번 청해 듣고 싶습니다.", "mage", "npc", w = 2 },
    { "자연의 벗을 뵙게 되었습니다.", "druid", "npc", nil, w = 2 }, { "갑주가 참으로 믿음직합니다.", "armored", "npc" },
    { "치유사께서 곁에 계시니 든든합니다.", "healer", "npc", w = 2 }, { "젊은 분을 뵈니 앞날이 기대됩니다.", "younger", "npc undead", w = 2 },
    { "많은 싸움을 겪으신 분 같으십니다.", "seasoned", "npc", nil, w = 2 }, { "같은 깃발 아래 뵙게 되어 기쁩니다.", "guild", nil, nil, w = 2 },
    { "저는 {me}(이라/라) 합니다.", "present" }, { "{me}(이라/라) 불러 주십시오.", "present" }, { "인사드립니다. 저는 {me}입니다.", "present" },
    { "{me}입니다. 뵙게 되어 기쁩니다.", "present" }, { "제 이름은 {me}입니다. 기억해 주신다면 영광이겠습니다.", "present" }, { "{me}(이라/라) 합니다. 성함을 여쭈어도 되겠습니까?", "present stranger" },
    { "그대의 일에 번영이 있기를 빕니다.", "npc" }, { "잠시 말씀을 여쭈어도 되겠습니까?", "npc" }, { "바쁘신 중에 실례하겠습니다.", "npc" },
    { "변함없이 맞아 주시니 고맙습니다.", "npc liked", nil, nil, w = 2 }, { "이곳의 소식을 들려주시겠습니까?", "npc" }, { "수고가 많으십니다.", "npc" },
    { "늘 애쓰시는 것을 알고 있습니다.", "npc liked" }, { "시간이 허락하신다면 도움을 청하고 싶습니다.", "npc" },
    { "방 하나와 따뜻한 식사를 청할 수 있겠습니까?", "innkeeper", nil, nil, w = 2 }, { "제 무구를 한번 살펴 주시겠습니까?", "smith", nil, nil, w = 2 },
    { "물건을 좀 둘러봐도 되겠습니까?", "merchant", nil, nil, w = 2 }, { "그대의 파수에 감사드립니다.", "guard", nil, nil, w = 2 },
    { "제 탈것을 부탁드려도 되겠습니까?", "stables", nil, nil, w = 2 }, { "부디 가르침을 청합니다.", "trainer", nil, nil, w = 2 },
    { "오늘 입질은 어떻습니까?", "fisher", "night", w = 2 }, { "맡겨 둔 것을 살펴보고 싶습니다.", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "{target}(을/를) 따뜻이 끌어안는다", nil, "mounted outofreach", "hand contact while" }, { "두 손으로 {target}의 손을 감싸 쥔다", nil, "mounted", "hand contact while" },
    { "{target}에게 환한 얼굴로 다가간다", nil, "mounted", "body face joy while" }, { "가슴에 손을 얹고 {target}(을/를) 반긴다", nil, nil, "hand body while" },
    { "{target}의 어깨에 손을 얹는다", nil, "mounted outofreach", "hand contact", weak = true }, { "{target}(을/를) 알아보고 걸음을 멈춘다", nil, "mounted", "body eyes while", weak = true },
    { "{target}에게 깊이 고개를 숙인다", nil, nil, "head body" }, { "{target}에게 곁의 자리를 권한다", "inn", "mounted", "hand", weak = true, w = 2 },
    { "안장에서 {target}에게 몸을 기울인다", "mounted", nil, "body while", w = 2 },
},
manners = {
    { "차분하게", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "무사히 돌아오셔서 다행입니다." }, { "그간 그대를 염려하였습니다." }, { "다시 뵐 날을 기다렸습니다." }, { "이렇게 건강하신 모습을 뵈니 좋습니다.", nil, "undead" },
    { "그동안 어찌 지내셨습니까?" }, { "오랜 벗만 한 것이 없습니다." }, { "그대의 이야기가 그리웠습니다." }, { "얼굴빛이 좋아 보이십니다.", nil, "undead" },
    { "우리의 인연이 다시 이어졌습니다." }, { "하시던 일은 잘되셨습니까?" }, { "곁이 한결 든든해졌습니다." }, { "여전하신 모습이 반갑습니다." },
    { "언제 오시나 하였습니다." }, { "먼 길을 돌아 다시 만났습니다." }, { "그대의 자리는 늘 남겨 두었습니다.", "inn" },
    { "한 잔 나누며 회포를 푸시지요.", "inn", nil, nil, w = 2 }, { "그 짐승도 여전히 그대를 잘 따릅니까?", "hunter", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "{target}에게 잔을 높이 들어 보인다", nil, nil, "hand mug gesture while" }, { "{target}(와/과) 가볍게 잔을 맞댄다", nil, "mounted", "hand mug" },
    { "자리에서 일어나 {target}(을/를) 위해 잔을 든다", "inn", "mounted", "body hand mug while", w = 2 }, { "{target}(을/를) 향해 잔을 기울인다", nil, nil, "hand mug while" },
    { "{target}의 빈 잔을 손수 채워 준다", nil, "mounted", "hand mug" }, { "{target}의 안녕을 빌고 잔을 비운다", nil, nil, "hand mug voice while", mute = true },
    { "{target}에게 말없이 잔을 건넨다", nil, nil, "hand mug hush voice while", mute = true }, { "가슴에 손을 얹고 {target}(을/를) 향해 잔을 든다", nil, nil, "hand mug body while" },
},
manners = {
    { "차분하게", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "그대의 건강을 위하여.", nil, "undead" }, { "우리의 우정이 오래가기를.", nil, "stranger" }, { "이 잔에 평안을 담아 올립니다." },
    { "가는 길마다 행운이 함께하기를.", nil, "npc" }, { "용기 있는 이들을 위하여." }, { "오늘의 만남을 위하여 건배하시지요.", nil, "night" }, { "고향에서 기다리는 이들을 위하여." },
    { "부디 한 잔 받아 주십시오." }, { "함께 잔을 드시지요." }, { "귀한 인연이 오래가기를 바랍니다." }, { "내일도 이렇게 잔을 나눌 수 있기를." }, { "지켜 낸 모든 것을 위하여." }, { "그대의 앞날에 영광이 있기를." },
    { "신의를 아는 벗에게 바칩니다.", nil, "stranger" }, { "우리 깃발의 명예를 위하여.", "guild", nil, nil, w = 2 },
    { "몸을 녹이시라고 한 잔 올립니다.", "cold", "undead", "cold", w = 2 }, { "목을 축이십시오. 볕이 따갑습니다.", "hot", "night undead evening", "hot", w = 2 },
    { "밤이 다하기 전에 한 잔 더 나눕시다.", "night" }, { "이 집의 화덕이 꺼지지 않기를.", "inn" },
} },
battle = {
acts = {
    { "{target}에게 무기를 들어 예를 표한다", "weapon", nil, "hand while" }, { "{target} 앞에 나서서 무기를 고쳐 쥔다", "weapon", "mounted seasoned", "hand body while" },
    { "{target}에게 결연히 고개를 끄덕인다", nil, nil, "head while" }, { "주먹을 가슴에 대고 {target}(을/를) 바라본다", nil, nil, "hand eyes while", weak = true },
    { "{target}의 어깨를 굳게 잡는다", nil, "mounted outofreach", "hand contact", weak = true }, { "{target} 곁에 나란히 선다", nil, "mounted", "body", weak = true },
    { "{target}(을/를) 위해 짧은 기도를 올린다", nil, nil, "voice while", mute = true }, { "{target}에게 손을 들어 때가 됐음을 알린다", nil, nil, "hand while" },
},
manners = {
    { "차분하게", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "물러서지 맙시다." }, { "그대의 등은 제가 지키겠습니다.", nil, "short" }, { "함께 싸우게 되어 영광입니다." }, { "함께 나아갑시다." },
    { "하늘이 우리를 지켜보기를." }, { "준비가 되셨습니까?" }, { "제가 앞장서겠습니다.", nil, "seasoned" }, { "명예롭게 싸웁시다." },
    { "무모한 걸음은 삼가 주십시오." }, { "반드시 함께 돌아옵시다." }, { "그대를 믿겠습니다." }, { "지켜야 할 이들을 잊지 맙시다." },
    { "때가 되었습니다." }, { "제 뒤에 서십시오.", nil, "seasoned short" }, { "치유의 손길을 부탁드립니다.", "healer", nil, nil, w = 2 },
    { "그대의 주문에 뒤를 맡기겠습니다.", "mage", nil, nil, w = 2 }, { "나란히 서서 막읍시다.", "warrior", nil, nil, w = 2 },
    { "배운 대로만 하시면 됩니다.", "younger", nil, nil, w = 2 }, { "그대의 지휘를 따르겠습니다.", "seasoned", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "가슴에 손을 얹고 {target}에게 경의를 표한다", nil, nil, "hand body while" }, { "무기를 내리고 {target}에게 목례한다", "weapon", nil, "hand head while" },
    { "{target}의 손을 굳게 맞잡는다", nil, "mounted outofreach", "hand contact" }, { "하늘을 우러른 뒤 {target}(을/를) 돌아본다", "outdoors", nil, "head eyes while", weak = true },
    { "{target}에게 존경의 눈길을 보낸다", nil, nil, "eyes", weak = true }, { "다친 데는 없는지 {target}의 안색을 살핀다", nil, "undead", "eyes", mute = true },
    { "{target}에게 정중히 물병을 내민다", nil, nil, "hand mug", weak = true }, { "{target}(을/를) 향해 무기를 들어 올린다", "weapon", nil, "hand while" },
},
manners = {
    { "차분하게", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "훌륭히 싸우셨습니다." }, { "무사하셔서 다행입니다." }, { "그대와 함께라 든든했습니다." }, { "오늘의 승리를 잊지 않겠습니다.", nil, "night" },
 { "다치신 데는 없습니까?" }, { "그대의 용기에 감탄했습니다." }, { "하늘이 살펴 주신 덕분입니다." },
    { "잠시 쉬었다 가시지요." }, { "제 평생 기억할 싸움입니다.", nil, "selfundead" }, { "함께 이룬 일입니다." }, { "한고비 넘겼습니다." },
    { "그대의 솜씨는 참으로 매섭습니다.", "warrior", nil, nil, w = 2 }, { "치유의 손길이 곁에 있어 든든했습니다.", "healer", nil, nil, w = 2 },
    { "주문 솜씨가 놀라웠습니다.", "mage", nil, nil, w = 2 }, { "처음답지 않은 담력이셨습니다.", "younger", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "{target}에게 깊이 허리를 굽힌다", nil, "mounted", "body bow", weak = true }, { "가슴에 손을 얹고 {target}에게 감사를 표한다", nil, nil, "hand body while" },
    { "{target}에게 감사의 목례를 건넨다", nil, nil, "head" }, { "두 손을 모아 {target}에게 감사를 표한다", nil, nil, "hand while" },
    { "{target}에게 진심 어린 눈길을 보낸다", nil, nil, "eyes", weak = true }, { "{target}의 손을 두 손으로 감싸 쥔다", nil, "mounted outofreach npc", "hand contact while", weak = true },
    { "{target}에게 고개 숙여 고마움을 전한다", nil, nil, "head while" }, { "안장 위에서 {target}에게 감사의 손짓을 한다", "mounted", nil, "hand while", w = 2 },
},
manners = {
    { "차분하게", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "진심으로 감사드립니다." }, { "이 은혜는 잊지 않겠습니다." }, { "덕분에 큰 도움이 되었습니다." }, { "그대에게 빚을 졌습니다." },
    { "언젠가 꼭 보답하겠습니다." }, { "베풀어 주신 마음에 감사드립니다." }, { "그대의 호의를 가슴에 새기겠습니다." }, { "필요하실 때는 저를 불러 주십시오." },
    { "어찌 감사해야 할지 모르겠습니다." }, { "그대에게도 같은 복이 돌아가기를." }, { "참으로 고마운 분이십니다." }, { "큰 신세를 졌습니다." },
    { "좋은 물건을 내주셔서 감사합니다.", "merchant" }, { "훌륭한 솜씨에 감사드립니다.", "smith" }, { "편히 쉬다 갑니다.", "innkeeper" },
    { "가르침을 깊이 새기겠습니다.", "trainer" }, { "늘 지켜 주셔서 고맙습니다.", "guard" },
} },
farewell = {
acts = {
    { "{target}에게 정중히 절하고 물러난다", nil, "mounted", "body gone while", mute = true }, { "{target}에게 손을 들어 작별하고 길을 나선다", nil, nil, "hand gone while", mute = true },
    { "{target}에게 축복의 손짓을 남기고 떠난다", nil, nil, "hand gone while", mute = true }, { "{target}에게 작별의 목례를 건넨다", nil, nil, "head", weak = true },
    { "{target}에게 허리를 숙여 작별을 고한다", nil, "mounted", "body bow while" }, { "가슴에 손을 얹고 {target}(을/를) 바라본다", nil, nil, "hand eyes while", weak = true },
    { "{target}의 손을 잡고 작별을 아쉬워한다", nil, "mounted outofreach npc", "hand contact while" }, { "떠나기에 앞서 {target}(을/를) 돌아본다", nil, nil, "eyes while", weak = true },
},
manners = {
    { "차분하게", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "다시 뵙기를 바랍니다." }, { "가시는 길이 평탄하기를.", nil, "npc" }, { "부디 몸조심하십시오." }, { "행운이 그대를 인도하기를." },
    { "저는 이만 물러가겠습니다." }, { "이만 작별 인사를 드립니다." }, { "다음에 또 뵙겠습니다." }, { "늘 평안하시기를 빕니다." }, { "오늘은 이만 가 보겠습니다." }, { "언제나 무탈하시기를 빕니다." }, { "다시 만날 때까지 평안하십시오." }, { "오늘의 만남을 간직하겠습니다.", nil, "night" },
    { "그대의 소식을 기다리겠습니다.", "companion", "npc" }, { "편안한 밤 보내십시오.", "night" }, { "좋은 하루 보내십시오.", "morning", "night" },
    { "하시는 일마다 번창하기를 빕니다.", "merchant" }, { "화덕의 불이 늘 밝기를.", "smith" }, { "따뜻한 대접에 감사드리며 이만 가겠습니다.", "innkeeper" },
    { "파수에 무탈함이 있기를.", "guard" }, { "다음에 더 배우러 오겠습니다.", "trainer" }, { "지나는 길에 다시 들르겠습니다.", "npc" },
    { "언제나 빛 가운데 걸으시기를.", "paladin" },
} },
} }

---------------------------------------------------------------- Mysterious: 하오체

P.mysterious = {
acts = {
    { "{target}에게 의미심장하게 고개를 끄덕인다", nil, nil, "head" },
    { "{target}(을/를) 한동안 지그시 바라본다", nil, nil, "eyes", weak = true },
    { "{target}(을/를) 향해 허공에 표식을 그려 보인다", nil, nil, "hand gesture while" },
    { "{target}(을/를) 향해 천천히 손바닥을 펴 보인다", nil, nil, "hand gesture pace while" },
    { "{target}에게 알 듯 말 듯한 미소를 건넨다", nil, nil, "face while" },
    { "{target}에게만 들리게 인사를 읊조린다", nil, "outofreach mounted", "voice", mute = true },
    { "{target}의 그림자를 먼저 살핀다", "outdoors", "night", "eyes", weak = true },
    { "소리 없이 {target} 곁에 다가선다", nil, "mounted selftauren", "body hush while", weak = true },
    { "{target}에게 손가락을 입술에 대고 인사한다", nil, "npc", "hand face while" },
    
    { "옅은 미소를 띠고 {target}에게 목례한다", nil, nil, "face head while" },

    { "{target}에게 고개를 살짝 기울인다", nil, nil, "hand head", weak = true },
    { "안장 위에서 {target}(을/를) 지그시 내려다본다", "mounted", nil, "eyes while", weak = true, w = 2 },
    { "어두운 구석 자리에서 {target}에게 손짓한다", "inn", "mounted npc", "hand while", weak = true, w = 2 },
    { "{target} 앞에 동전 한 닢을 올려놓는다", "counter", "mounted selfshort", "hand", weak = true, w = 2 },
    { "어둠 속 {target}에게 고개를 기울인다", "night outdoors", nil, "head", w = 2 },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "face while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
    { "그러고는 속삭이듯 말한다", nil, nil, "voice", voiced = true, quiet = true },
    { "한참 뜸을 들였다가 말한다", nil, nil, "voice", voiced = true },
},
speech = {
    { "또 마주쳤구려.", "known" }, { "그대가 올 줄 알았소.", nil, "npc" }, { "우연이란 말은 믿지 않소." }, { "바람이 그대 얘기를 하더구려.", "outdoors", "npc" },
    { "낯선 얼굴이구려. 무엇을 찾아 왔소?", "stranger", "npc" }, { "길을 잃은 게요, 길을 버린 게요?", "stranger outdoors", "npc" },
    { "또 만났구려. 별들의 장난이오.", "known night" }, { "살아 있었구려. 점괘가 맞았소.", "known", "npc undead" },
    { "그대에게만은 감출 것이 없소.", "companion" }, { "앉으시오. 벽에도 귀가 있으니 가까이.", "companion inn", "npc", nil, w = 2 },
    { "그림자가 긴 땅이오. 발밑을 살피시오.", "grim", nil, nil, w = 2 }, { "추위는 거짓말을 못 하오.", "cold", nil, "cold", w = 2 },
    { "이 볕 아래에선 비밀도 말라붙겠소.", "hot", "night evening", "hot", w = 2 }, { "밤에는 묻지 않는 것이 예의라오.", "night" },
    { "해가 뜨면 잊히는 것도 있는 법이오.", "morning" }, { "땅거미가 질 때 만난 인연은 질기다 하오.", "evening" }, { "숲이 숨을 죽였소. 그대도 들었소?", "woods", "npc", nil, w = 2 },
    { "이 소란 속에서도 그대는 눈에 띄는구려.", "city" }, { "조용히 지나칠 수가 없구려." }, { "아는 것은 많지만 말은 아끼겠소." },
    { "눈빛이 많은 것을 말하는구려." }, { "때가 되면 알게 될 것이오." }, { "드워프의 입이 무겁다는 말, 참이오?", "dwarf", "selfdwarf npc", nil, w = 2 },
    { "작은 몸에 큰 비밀을 품었구려.", "gnome", "selfgnome npc", nil, w = 2 }, { "그대의 눈은 긴 세월을 보았구려.", "elf", "selfelf npc", nil, w = 2 },
    { "대지가 그대의 발소리를 기억하는구려.", "tauren", "selftauren npc", nil, w = 2 }, { "무덤 너머에도 길은 있구려.", "undead", "selfundead npc", nil, w = 2 },
    { "그대 곁의 속삭임이 여기까지 들리오.", "warlock", "npc", nil, w = 2 }, { "발걸음이 가벼운 분이구려. 마음에 드오.", "rogue", "npc", w = 2 },
    { "비전의 냄새가 나는구려.", "mage", "npc", nil, w = 2 }, { "그 기도는 누구를 향하는 것이오?", "priest", "npc", nil, w = 2 },
    { "정령들이 그대를 유심히 보고 있소.", "shaman", "npc", nil, w = 2 }, 
    { "그리 침착하다니, 예사롭지 않소.", "seasoned", "npc", w = 2 }, { "우리는 같은 깃발 아래 사람이 아니오?", "guild", w = 2 },
    { "{me}(이오/요). 그 이상은 묻지 마시오.", "present" }, { "{me}(이라/라) 불러 주시오. 지금은.", "present" }, { "이름이라… {me}, 그것이면 족하오.", "present" },
    { "{me}(이오/요). 기억해도 좋고, 잊어도 좋소.", "present" }, { "나는 {me}(이오/요). 그대의 이름은 무엇이오?", "present stranger", "npc" }, { "나를 {me}(이라/라) 부르는 이들이 있소.", "present" },
    { "은밀히 물을 것이 있소.", "npc" }, { "그대는 많은 것을 보고 들었겠구려.", "npc" }, { "요즘 수상한 소문은 없소?", "npc" },
    { "내가 여기 온 것은 잊어 주시오.", "npc" }, { "늘 그 자리에 있구려. 마음이 놓이오.", "npc liked" }, { "우리 사이의 일은 비밀로 합시다.", "npc liked", nil, nil, w = 2 },
    { "잠깐이면 되오. 길게 머물지 않소.", "npc" },
    { "구석진 방이 하나 있소?", "innkeeper", nil, nil, w = 2 }, { "소리 나지 않게 연장을 손봐 줄 수 있소?", "smith", w = 2 },
    { "진열대에 없는 물건도 있소?", "merchant", nil, nil, w = 2 }, { "간밤에 무엇이 지나갔는지 보았소?", "guard", w = 2 },
    { "내 벗을 맡아 주시오. 낯을 가리오.", "stables", nil, nil, w = 2 }, { "책에 없는 가르침을 청하오.", "trainer", nil, nil, w = 2 },
    { "깊은 물에서 무엇이 올라왔소?", "fisher", nil, nil, w = 2 }, { "내가 맡긴 것은 아무도 보지 않았소?", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "{target}에게 두 팔을 조용히 벌려 보인다", nil, "mounted", "hand body gesture hush while" }, { "{target}의 어깨에 가만히 손을 얹는다", nil, "mounted outofreach", "hand contact hush" },
    { "{target}(을/를) 알아보고 눈빛을 누그러뜨린다", nil, nil, "eyes while", weak = true }, { "{target}에게 둘만 아는 손짓을 해 보인다", nil, nil, "hand gesture while" },
    { "그늘에서 걸어 나와 {target}(을/를) 맞이한다", nil, "mounted night", "body while" }, { "{target}에게 오랜 정이 담긴 미소를 보인다", nil, nil, "face gesture" },
    { "{target}에게 가만히 고개를 끄덕인다", nil, nil, "head hush", weak = true }, { "{target}에게 눈짓으로 자리를 권한다", "inn", "mounted", "eyes while", weak = true, w = 2 },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "face while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "돌아올 줄 알았소." }, { "별이 다시 제자리를 찾았구려.", nil, "day morning" }, { "그대의 빈자리가 제법 컸소." }, { "살아 돌아왔구려.", nil, "undead" },
    { "무엇을 보고 왔소? 얼굴에 쓰여 있소." }, { "할 말이 많지만 천천히 합시다." }, { "그대 꿈을 꾸었다 하면 믿겠소?" }, { "세월도 그대는 비켜 갔구려." },
    { "약속을 지키는 사람이구려." }, { "그간의 발자취를 들려주시오." }, { "문은 늘 열어 두었소." }, { "우리의 인연이 아직 끊기지 않았소." },
    { "오랜만이오. 달이 몇 번이나 찼는지." }, { "걸음걸이만으로 알아보았소." }, { "조용히 걱정했소." },
} },
toast = {
acts = {
    { "{target}(을/를) 향해 잔을 살짝 기울인다", nil, nil, "hand mug while" }, { "{target}(와/과) 소리 없이 잔을 맞댄다", nil, "mounted", "hand mug hush while" },
    { "{target} 앞으로 잔 하나를 밀어 놓는다", "inn", "mounted", "hand mug while", w = 2 }, { "{target}(와/과) 눈을 맞추고 잔을 든다", nil, nil, "hand mug eyes while" },
    { "{target}의 무운을 빌며 잔을 비운다", nil, nil, "hand mug voice while", mute = true }, { "{target}에게 정체 모를 술병을 내민다", nil, nil, "hand mug" },
    { "땅에 술을 뿌리고 {target}에게 잔을 든다", nil, "inn mounted", "hand mug body eyes while" }, { "조용히 {target}의 잔을 채운다", nil, "mounted", "hand mug hush while" },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "face while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "말하지 않은 것들을 위하여." }, { "드시오. 독은 없소. 아마도." }, { "비밀은 잔 바닥에 두는 법이오." },
    { "다음 만남이 있기를." }, { "이 잔이 그대의 혀를 풀어 주려나." }, { "오늘 밤의 일은 잔과 함께 비우시오.", "night" },
    { "별들이 눈감아 주기를.", "night outdoors" }, { "살아 있음에 건배하오.", nil, "undead selfundead" }, { "천천히 드시오. 밤은 길다오.", "night" },
    { "약속 하나를 여기 담겠소." }, { "오늘의 만남에 건배하오.", nil, "night" }, { "이 한 잔, 사양 마시오." }, { "추위를 쫓는 데는 이만한 주문이 없소.", "cold", nil, "cold", w = 2 }, { "목마름은 속일 수 없는 법이오.", "hot", "undead", "hot", w = 2 },
    { "우리 깃발을 위하여.", "guild", nil, nil, w = 2 },
} },
battle = {
acts = {
    { "{target}에게 손가락을 입술에 대 보인다", nil, nil, "hand face gesture", weak = true }, { "{target}의 이마께에 표식을 그려 준다", nil, "mounted outofreach", "hand contact while" },
    { "{target}에게 적이 있는 쪽을 눈짓으로 알린다", nil, nil, "head eyes while" }, { "무기의 날을 살피다가 {target}(을/를) 본다", "sword", nil, "hand eyes while", weak = true },
    { "{target}에게 치고 빠질 길을 일러 준다", nil, nil, "hand while" }, { "{target}의 뒤를 지켜 선다", nil, "mounted", "body hush", weak = true },
    { "{target}(을/를) 위해 옛 기도문을 읊조린다", nil, nil, "voice while", mute = true }, { "{target}에게 손가락 셋을 차례로 접어 보인다", nil, nil, "hand gesture while" },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "face while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "징조는 나쁘지 않소." }, { "그림자가 우리 편이기를." }, { "내가 신호하기 전에는 움직이지 마시오." }, { "적도 우리를 보고 있소." },
    { "두려움은 냄새를 남기오. 감추시오." }, { "내 등 뒤는 그대에게 맡기겠소." }, { "조용히, 그리고 단번에." },
    { "이 싸움, 꿈에서 본 것 같소." }, { "각오는 되었소?" }, { "뒤를 돌아보지 마시오." }, { "말은 그만. 때가 왔소." },
    { "살아서 다시 이야기합시다.", nil, "undead selfundead" }, { "그대의 주문을 아껴 두시오.", "mage", nil, nil, w = 2 }, { "짐승의 귀를 믿으시오.", "hunter", nil, nil, w = 2 },
    { "내가 쓰러지거든 그대의 손을 빌리겠소.", "healer", w = 2 }, { "잘 보고 배우시오.", "younger", w = 2 },
} },
victory = {
acts = {
    { "{target}에게 천천히 고개를 숙인다", nil, nil, "head body pace" }, { "무기를 거두고 {target}(을/를) 지그시 본다", "weapon", nil, "hand eyes while", weak = true },
    { "{target}에게 펼친 손을 높이 들어 보인다", nil, nil, "hand gesture while" }, { "주위를 살핀 뒤 {target}에게 손짓한다", nil, nil, "body hand eyes while", weak = true },
    { "{target}에게 옅은 미소를 건넨다", nil, nil, "face" }, { "{target}에게 슬쩍 물병을 내민다", nil, nil, "hand mug", weak = true },
    { "{target}의 어깨를 한 번 짚고 지나간다", nil, "mounted outofreach", "hand contact while" }, { "눈을 감고 {target} 곁에서 숨을 고른다", nil, "mounted selfundead", "eyes body while", weak = true },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "face while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "징조대로였소." }, { "아직은 때가 아니었던 게요." }, { "그대는 운이 좋구려. 나도 그렇고." }, { "이긴 자에게도 값은 따르는 법이오." },
    { "오늘 본 것은 가슴에 묻어 두시오.", nil, "night" }, { "그대의 솜씨, 눈여겨보았소." }, { "잠잠해졌소. 지금은." },
    { "서 있는 것은 우리뿐이구려." }, { "무사하오?" }, { "죽음이 이번에는 우리를 비껴갔소.", nil, "undead selfundead" }, { "다음에도 곁에 있어 주시오." },
    { "빛이든 그림자든 고마운 일이오." }, { "치유하는 손이 곁에 있어 마음이 놓였소.", "healer", nil, nil, w = 2 }, { "그대의 솜씨에는 망설임이 없구려.", "hunter", nil, nil, w = 2 },
    { "떨지 않더구려. 처음치고는.", "younger", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "손을 가슴에 대고 {target}에게 목례한다", nil, nil, "hand head while" }, { "제 손바닥에 선 하나를 긋고 {target}에게 보인다", nil, "mounted outofreach npc", "hand contact while", weak = true },
    { "{target}에게 깊은 눈인사를 보낸다", nil, nil, "eyes", weak = true }, { "{target}에게 천천히 허리를 굽힌다", nil, "mounted", "body bow pace", weak = true },
    { "잊지 않겠다는 듯 {target}(을/를) 바라본다", nil, nil, "eyes while" }, { "이마에 손을 얹어 {target}에게 예를 표한다", nil, nil, "hand while" },
    { "{target}에게 낮게 축복을 읊조린다", nil, nil, "voice", mute = true }, { "{target}에게 고개를 숙여 감사를 표한다", nil, nil, "head while" },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "face while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "빚으로 적어 두겠소." }, { "이 호의, 오래 기억하겠소." }, { "그대에게 신세를 졌소." }, { "고맙소. 흔히 하는 말은 아니오." }, { "이 일은 기억 속에 새겨 두겠소." }, { "언젠가 뜻밖의 곳에서 갚으리다." },
    { "그대의 선의를 보았소." }, { "필요할 때 내 이름을 부르시오." }, { "별들도 보았을 것이오.", nil, "day morning" },
    { "마음 깊이 고맙소." }, { "이런 친절은 드물구려." },
    { "좋은 거래였소. 고맙소.", "merchant" }, { "좋은 솜씨요. 고맙소.", "smith" }, { "덕분에 조용히 잘 잤소.", "innkeeper" },
    { "가르침은 헛되이 흘리지 않겠소.", "trainer" }, { "그대가 지키니 마음 놓고 자겠소.", "guard" },
} },
farewell = {
acts = {
    { "{target}에게 목례하고 조용히 자취를 감춘다", nil, "mounted", "head gone while", mute = true }, { "{target}에게 손끝만 들어 보이고 떠난다", nil, nil, "hand gone while", mute = true },
    { "{target}에게서 말없이 돌아선다", nil, "mounted", "gone body while", mute = true }, { "{target}에게 작별의 손짓을 남긴다", nil, nil, "hand", weak = true },
    { "떠나기 전 {target}에게 눈길을 던진다", nil, nil, "eyes while", weak = true }, { "{target}에게 고개를 천천히 숙인다", nil, nil, "head body pace", weak = true },
    { "{target}의 손에 낡은 동전 하나를 쥐여 준다", nil, "mounted outofreach npc", "hand contact while" }, { "고삐를 당겨 잡고 {target}(을/를) 한 번 돌아본다", "mounted", nil, "hand eyes while", weak = true, w = 2 },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "face while" },
    { "잠시 뜸을 들이고", nil, nil, "while" },
},
speech = {
    { "또 보게 될 것이오." }, { "이만 가 보겠소." }, { "다음에 봅시다." }, { "인연이 닿으면 또 봅시다." }, { "남은 말은 다음에 하겠소." }, { "부디 무탈하시오." }, { "길이 겹치는 날에 봅시다.", nil, "npc" }, { "나를 본 적 없는 것으로 해 주시오." }, { "부디 조심하시오." },
    { "바람이 바뀌기 전에 가야겠소.", "outdoors" }, { "그림자가 그대를 감싸 주기를." }, { "다음은 별이 정할 것이오.", "night" }, { "작별이라 부르지는 맙시다." },
    { "가는 길이 환하기를.", nil, "npc" }, 
    { "그대를 위해 촛불 하나 켜 두겠소.", "companion", "npc" }, { "밤눈 밝게 지키시오.", "guard night" },
    { "다음에도 좋은 물건을 남겨 두시오.", "merchant" }, { "늘 그 자리에 있어 주시오.", "npc liked" },
} },
} }

---------------------------------------------------------------- Jovial: 해요체

P.jovial = {
acts = {
    { "{target}에게 손을 크게 흔든다", nil, "present", "hand" },
    { "{target}에게 활짝 웃어 보인다", nil, nil, "face joy gesture while" },
    { "{target}에게 한쪽 눈을 찡긋한다", nil, "npc selforc selftauren", "eyes" },
    { "{target}에게 과장된 몸짓으로 절한다", nil, "mounted", "body bow while" },
    { "{target}에게 손을 팔랑팔랑 흔들어 보인다", nil, "present selforc selftauren", "hand joy gesture while" },
    { "{target} 앞에 폴짝 뛰어나온다", nil, "mounted tall npc selforc selftauren selfundead", "body hand pace", weak = true },
    { "{target}에게 콧노래를 섞어 인사한다", nil, nil, "voice joy face while", mute = true },
    { "{target}에게 입으로 나팔 소리를 내며 인사한다", nil, "selfundead selftauren", "voice joy while", mute = true },
    { "{target}(을/를) 보고 두 팔을 번쩍 든다", nil, nil, "hand body joy pace while" },
    { "{target} 곁으로 슬그머니 끼어든다", nil, "mounted npc", "body while", weak = true },
    { "{target}에게 손바닥을 들어 마주치자고 한다", "known", "mounted outofreach npc", "hand contact while" },
    { "{target}에게 모자를 벗어 흔드는 시늉을 한다", nil, nil, "hand head while" },
    { "안장 위에서 {target}에게 두 손을 흔들어 댄다", "mounted", nil, "hand body while", w = 2 },
    { "빈 의자를 발로 밀어 주고 {target}(을/를) 부른다", "inn", "mounted npc selftauren", "body while", w = 2 },
    { "{target}의 계산대를 똑똑 두드린다", "counter", "mounted selfshort", "hand", weak = true, w = 2 },
    { "{target} 앞에서 빙그르르 한 바퀴 돈다", "companion", "mounted selforc selftauren", "body pace while", w = 2 },
    { "{target}에게 고개를 갸웃하고 웃어 보인다", nil, nil, "head face joy gesture while" },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "밝은 얼굴로", nil, nil, "face joy while" },
    { "그러고는 한마디 건넨다", nil, nil, "voice", voiced = true },
},
speech = {
    { "안녕하세요! 좋은 날이죠?", "day", "night" }, { "{salutation}이에요!", nil, "present" }, { "여기서 보다니, 오늘 운수 좋네요!", nil, "npc night" },
    { "처음 뵙죠? 안 물어요, 걱정 마세요.", "stranger", "npc" }, { "길 잃었어요? 저도 가끔 그래요.", "stranger outdoors", "npc" },
    { "인상이 좋으시네요. 빈말 아니에요.", "stranger", "npc" }, { "또 만났네요! 저 따라다니는 거 아니죠?", "known", "npc" },
    { "지난번보다 훤해졌어요!", "known", "npc undead" }, { "그동안 별일 없었어요?", "known" }, { "제가 제일 좋아하는 얼굴이 왔네요!", "companion", "npc" },
    { "앉아요, 앉아! 얘기보따리 풀어야죠.", "companion inn", "npc", nil, w = 2 }, { "보고 싶었어요. 조금, 아주 조금.", "companion", "npc" },
    { "여긴 좀 으스스하네요. 같이 있어 줄래요?", "grim", "npc", nil, w = 2 }, { "코가 떨어질 것 같아요! 붙어 있죠?", "cold", nil, "cold", w = 2 },
    { "이대로면 통구이가 되겠어요!", "hot", "selftauren selfundead", "hot", w = 2 }, { "아직 안 자요? 저도요!", "night", "npc undead" }, { "좋은 아침! 눈은 떴는데 아직 자는 중이에요.", "morning", nil, nil, w = 2 },
 { "저는 웃는 게 공짜라 좋아요!" }, 
    { "심심하던 참이었어요.", nil, "npc" }, { "그냥 인사하고 싶었어요!" },
    { "드워프다! 맥주 얘기 좀 해 봐요.", "dwarf", "selfdwarf npc", nil, w = 2 }, { "노움이다! 오늘은 뭐가 터졌어요?", "gnome", "selfgnome npc night", w = 2 },
    { "그 귀, 바람 소리 잘 들려요?", "elf", "selfelf npc", nil, w = 2 }, { "우와, 올려다보느라 목이 꺾이겠어요.", "tall selfshort", "npc mounted", nil, w = 2 },
    { "드디어 눈높이가 맞는 분을 만났네요!", "short selfshort", "npc", nil, w = 2 }, { "그 뿔에 모자 걸어도 돼요? 농담이에요!", "tauren", "selftauren npc", nil, w = 2 },
    { "마법사님! 빵 한 조각만 뚝딱 안 될까요?", "mage", "npc", nil, w = 2 }, { "그 친구, 사람 안 잡아먹죠?", "warlock", "npc", nil, w = 2 },
    { "제 주머니는 텅 비었어요. 미리 말해요.", "rogue", "npc", nil, w = 2 }, { "갑옷 무겁지 않아요? 보기만 해도 땀나요.", "armored", "npc selfundead", w = 2 },
    { "쓰러지면 그쪽만 믿을게요!", "healer", "npc", nil, w = 2 }, { "아직 풋풋하네요! 모르는 건 물어봐요.", "younger", "npc", w = 2 },
 { "우리 식구! 밥은 먹고 다녀요?", "guild", nil, nil, w = 2 },
    { "저는 {me}(이에요/예요)! 잊으면 서운해요.", "present" },
    { "{me}(이라/라)고 해요. 반가워요!", "present" }, { "저요? {me}(이)요!", "present" }, { "{me}입니다! 박수는 사양할게요.", "present" },
    { "{me}(이라/라)고 불러 줘요. 그게 제일 좋아요.", "present" }, { "{me}(이라/라)고 하는데, 들어 본 적 없죠? 괜찮아요!", "present stranger" }, { "저는 {me}! 이름값은 차차 할게요.", "present" },
    { "일은 할 만해요? 저는 구경이 제일 좋던데!", "npc" }, { "안녕하세요! 저 또 왔어요.", "npc liked", nil, nil, w = 2 }, { "뭐 재미있는 소문 없어요?", "npc" },
    { "바쁘세요? 딱 한 마디만요!", "npc" }, { "일하는 모습이 아주 멋진데요!", "npc" }, { "여긴 올 때마다 반가워요.", "npc liked" },
    { "저 좀 도와주실래요? 착하게 굴게요.", "npc" }, { "오늘도 고생 많으세요!", "npc", "night" },
    { "맛있는 거 있어요? 배에서 꼬르륵 소리가 나요.", "innkeeper", "selfundead", w = 2 }, { "이것 좀 고쳐 줘요. 저절로 망가졌어요. 진짜예요!", "smith", w = 2 },
    { "구경만 할게요. 진짜 구경만!", "merchant", nil, nil, w = 2 }, { "수상한 사람 없죠? 저 말고요!", "guard", nil, nil, w = 2 },
    { "우리 녀석 좀 부탁해요. 간식을 밝혀요.", "stables", nil, nil, w = 2 }, { "살살 가르쳐 주세요. 제가 겁이 좀 많아요.", "trainer", w = 2 },
    { "월척 낚았어요? 팔 벌려 보여 줘요!", "fisher", nil, nil, w = 2 }, { "제 돈 얌전히 잘 있나요?", "banker", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "{target}에게 와락 달려들어 끌어안는다", nil, "mounted outofreach", "body contact hand pace while" }, { "{target}의 손을 잡고 마구 흔든다", nil, "mounted", "hand contact while" },
    { "{target}(을/를) 보고 펄쩍펄쩍 뛴다", nil, "mounted selforc selftauren selfundead", "body joy hand pace while" }, { "{target}에게 두 팔을 활짝 벌린다", nil, nil, "hand", weak = true },
    { "{target}의 옆구리를 콕콕 찌른다", nil, "mounted", "hand contact eyes", weak = true }, { "{target}(을/를) 알아보고 함박웃음을 터뜨린다", nil, nil, "face voice joy eyes while", mute = true },
    { "{target}에게 목청껏 소리쳐 알은체한다", nil, "selfundead selftauren", "voice" }, { "의자를 빙 돌려 {target}(을/를) 맞이한다", "inn", "mounted", "body while", weak = true, w = 2 },
    { "{target}(을/를) 보고 안장에서 벌떡 일어선다", "mounted", nil, "body hand pace while", w = 2 },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "밝은 얼굴로", nil, nil, "face joy while" },
},
speech = {
    { "이게 누구야! 살아 있었네요!", nil, "undead" }, { "드디어 왔네요!" }, { "어디 갔다 이제 와요?" }, { "당신 없으니 농담 받아 줄 사람이 없었어요." },
    { "반가워서 눈물 날 것 같아요. 안 울어요!", nil, "selfundead" }, { "얼굴 좀 봐요. 여전히 그대로네요!" }, { "선물은요? 농담이에요, 반은." }, { "오늘은 안 놓아줄 거예요!", nil, "night" },
    { "그동안 무슨 사고 쳤어요?" }, { "제 최고의 말동무가 돌아왔어요!" }, { "우리 얘기 어디서 끊겼죠?" }, { "보니까 기운이 솟네요!" },
    { "하나도 안 늙었네요. 비결이 뭐예요?" }, { "자리 맡아 놨어요. 방금요.", "inn" }, { "기다렸어요. 방금부터요." }, { "한턱낼 때가 됐죠?" },
    { "또 키 컸어요? 반칙이에요!", "tall selfshort", nil, nil, w = 2 }, { "그 녀석도 잘 있죠? 간식은 챙겨 주고요?", "hunter", w = 2 },
} },
toast = {
acts = {
    { "{target}(와/과) 챙 하고 잔을 부딪친다", nil, "mounted", "hand mug joy while" }, { "{target}에게 잔을 번쩍 들어 보인다", nil, nil, "hand mug gesture pace while" },
    { "의자에 올라서서 {target}(을/를) 위해 잔을 든다", "inn", "mounted selftauren selforc", "body hand mug while", w = 2 }, { "{target}의 잔에 넘치도록 술을 따른다", nil, "mounted", "hand mug" },
    { "{target}의 몫까지 시원하게 들이켠다", nil, nil, "hand mug voice drunk", mute = true }, { "{target}(와/과) 팔을 걸고 마시자고 한다", nil, "stranger mounted outofreach short npc", "hand mug contact while" },
    { "{target}에게 술병을 흔들어 보인다", nil, nil, "hand mug gesture while" }, { "{target} 앞에 거품 넘치는 잔을 내려놓는다", "inn", "mounted", "hand mug", w = 2 },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "밝은 얼굴로", nil, nil, "face joy while" },
},
speech = {
    { "건배! 이유는 나중에 정해요." }, { "우리의 잘생긴 얼굴을 위하여!" }, { "한 모금에 걱정 하나씩!" }, { "이번 잔은 제가 살게요. 아마도." },
    { "마셔요! 안 마시면 제가 마셔요." }, { "넘어지지 않을 만큼만!" }, { "어제 일은 잊고, 오늘 일도 잊고!", nil, "night" }, { "우정은 영원히, 외상은 내일까지!" },
    { "쭉 들이켜요! 쭉!" }, { "맛은 묻지 말고 마셔요." }, { "세상 모든 빈 잔을 위하여!" }, { "살아 있으니 마시는 거죠!", nil, "undead selfundead" },
    { "첫 잔은 목을 위해, 둘째 잔은 흥을 위해!" }, { "우리 식구 만세!", "guild", nil, nil, w = 2 }, { "이거면 추위도 도망가요!", "cold", nil, "cold", w = 2 },
    { "시원하게 한 잔, 살 것 같네요!", "hot", nil, "hot", w = 2 }, { "진짜 마지막 잔이에요. 방금 거 말고.", "night" }, { "주인장 복 많이 받으라고 한 잔!", "inn" },
} },
battle = {
acts = {
    { "{target}에게 주먹을 불끈 쥐어 보인다", nil, nil, "hand gesture while" }, { "{target}의 등을 짝 때려 기운을 북돋는다", nil, "mounted outofreach", "hand contact while" },
    { "{target}에게 씩씩하게 고개를 끄덕인다", nil, nil, "head" }, { "무기를 빙글 돌리다가 {target}(을/를) 본다", "weapon", "mounted", "hand eyes body while", weak = true },
    { "{target} 곁에서 제자리뛰기를 한다", nil, "mounted selforc selftauren selfundead", "body while", weak = true }, { "{target}에게 엄지를 치켜세운다", nil, nil, "hand" },
    { "{target}의 주먹에 주먹을 콩 부딪친다", nil, "mounted outofreach", "hand contact" }, { "{target}에게 혀를 쏙 내밀어 보인다", nil, "npc selforc selftauren selfundead", "face joy while", weak = true },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "밝은 얼굴로", nil, nil, "face joy while" },
},
speech = {
    { "자, 신나게 한판 해 봐요!" }, { "다치면 안 돼요. 저 마음 약해요." }, { "제 뒤에 숨어도 돼요. 반대도 되고요." },
    { "셋 하면 가는 거예요! 셋 다음 말고요." }, { "이기면 한턱낼게요!" }, { "무섭냐고요? 아뇨. 조금요." }, { "준비됐죠? 전 대충 됐어요!" },
 { "도망칠 땐 같이 가기예요." }, { "누가 더 많이 잡나 내기해요!" }, { "살아서 자랑해요!", nil, "undead selfundead" },
    { "큰 놈은 양보할게요. 인심 썼다!" }, { "주문 빗나가도 저는 맞히지 마요!", "mage", nil, nil, w = 2 }, { "쓰러지면 일으켜 주기예요!", "healer", nil, nil, w = 2 },
    { "그 녀석더러 저는 물지 말라고 해요!", "hunter", nil, nil, w = 2 }, { "잘 따라와요. 저도 배우는 중이지만!", "younger", nil, nil, w = 2 },
    { "당신만 믿을게요!", "seasoned", w = 2 }, { "우린 작으니까 맞히기도 어려울 거예요!", "short selfshort", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "{target}(와/과) 손바닥을 짝 마주친다", nil, "mounted outofreach", "hand contact joy" }, { "{target} 앞에서 덩실덩실 춤을 춘다", nil, "mounted selforc selftauren", "body joy pace while" },
    { "{target}에게 승리의 손짓을 해 보인다", nil, nil, "hand gesture joy while" }, { "바닥에 벌렁 드러누워 {target}(을/를) 올려다본다", nil, "mounted", "body eyes head while", weak = true },
    { "{target}(을/를) 보고 참았던 웃음을 터뜨린다", nil, nil, "voice face joy while", mute = true }, { "{target}에게 물주머니를 던져 준다", nil, nil, "hand mug", weak = true },
    { "개선장군처럼 {target}에게 손을 흔든다", nil, "mounted", "body joy bow while" }, { "{target}(을/를) 향해 두 주먹을 치켜든다", nil, nil, "hand joy while" },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "밝은 얼굴로", nil, nil, "face joy while" },
},
speech = {
    { "이겼다! 봤죠? 봤죠?" }, { "다친 데 없죠? 자존심 빼고요." },
    { "이 얘기, 선술집에서 세 배로 부풀릴 거예요." }, { "아이고, 다리야. 업어 줄 사람?" }, { "환상의 짝꿍이네요!" },
    { "살았다! 솔직히 좀 놀랐어요.", nil, "selfundead" }, { "덕분이에요. 아, 제 덕도 있고요." }, { "수고 많았어요!" }, { "다 같이 해냈네요!" }, { "이제 목 축일 시간이죠?", nil, "selfundead" }, { "한 번 더? 아뇨, 농담이에요!" },
    { "몸놀림이 춤추는 것 같았어요!", "warrior", nil, nil, w = 2 }, { "치유하는 손이 있으니 겁이 안 났어요!", "healer", nil, nil, w = 2 },
    { "불꽃놀이 잘 봤어요!", "mage", nil, nil, w = 2 }, { "처음치고 대단했어요!", "younger", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "{target}에게 넙죽 절한다", nil, "mounted", "body bow while" }, 
    { "{target}에게 두 손 모아 고마움을 전한다", nil, nil, "hand while" }, { "{target}에게 고개를 꾸벅한다", nil, nil, "head", weak = true },
    { "{target}에게 양손 엄지를 치켜올린다", nil, nil, "hand" }, { "{target}의 손을 붙잡고 위아래로 흔든다", nil, "mounted outofreach npc", "hand contact while", weak = true },
    { "감격한 척 가슴을 부여잡고 {target}(을/를) 본다", nil, nil, "hand eyes face voice body while", weak = true }, { "모자 벗는 시늉을 하며 {target}에게 고마움을 전한다", nil, "mounted", "hand body while" },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "밝은 얼굴로", nil, nil, "face joy while" },
},
speech = {
    { "고마워요! 진짜로요!" }, { "정말 최고예요!" }, { "이 은혜, 파이로 갚을게요." }, { "덕분에 살았어요!", nil, "selfundead" },
    { "복 받으실 거예요. 제가 장담해요." }, { "어쩜 이렇게 친절해요?" }, { "빚졌네요. 적어 둘게요, 어딘가에." }, { "다음엔 제가 도울게요!" },
    { "감동이에요. 손수건 있어요?" }, { "이 친절, 절대 안 잊을 거예요." }, { "한 잔 살게요. 작은 걸로!" }, { "다 이런 분만 있으면 좋겠어요." },
    { "좋은 물건 고마워요! 지갑은 울지만요.", "merchant" }, { "새것 같아요! 솜씨 좋네요.", "smith" }, { "잘 먹고 푹 쉬었어요!", "innkeeper" },
    { "머리에 쏙쏙 들어왔어요. 아마도!", "trainer" }, { "지켜 줘서 고마워요. 발 뻗고 자겠어요.", "guard" },
} },
farewell = {
acts = {
    { "뒷걸음질을 치면서 {target}에게 손을 흔든다", nil, "mounted", "hand body eyes gone while", mute = true }, { "{target}에게 손을 흔들고 총총 사라진다", nil, "mounted selforc selftauren", "hand eyes gone while", mute = true },
    { "{target}에게 크게 손을 흔들고 길을 나선다", nil, nil, "hand gone while", mute = true }, { "{target}에게 깊이 절하며 작별한다", nil, "mounted", "body bow while" },
    { "{target}에게 눈물 닦는 시늉을 해 보인다", nil, "selforc selftauren", "hand eyes gesture voice face while", weak = true }, { "손뼉을 마주치자며 {target}에게 손을 내민다", nil, "mounted outofreach npc", "hand contact while" },
    { "짐을 챙기다가 {target}에게 웃어 보인다", nil, "mounted", "body hand face joy gesture while", weak = true }, { "안장에서 {target}에게 모자를 흔든다", "mounted headgear", "helmet", "hand while", w = 2 },
    { "{target}에게 손을 번쩍 들어 작별 인사를 한다", nil, nil, "hand while" },
},
manners = {
    { "스스럼없이", nil, nil, "while" },
    { "눈을 맞추며", nil, nil, "eyes head while" },
    { "밝은 얼굴로", nil, nil, "face joy while" },
},
speech = {
    { "또 봐요!" }, { "다음에 또 놀아요!", nil, "npc stranger" }, { "이만 가 볼게요!" }, { "좋은 일만 가득하길 바라요!" }, { "잘 지내요!" }, { "저 보고 싶어도 울지 마요." }, { "길 조심! 돌부리도 조심!", nil, "npc" }, { "갈게요. 붙잡아도 소용없어요. 안 잡아요?" },
    { "다음엔 맛있는 거 들고 올게요!" }, { "몸 성히 다녀요!", nil, "npc" }, { "진짜 갈게요! 아직 안 갔지만요." }, { "제 생각 하루에 한 번만 해요." },
    { "재미있는 일 생기면 꼭 불러요!" }, { "꿈에서 만나요. 술값은 그쪽이!", "night" }, { "감기 조심해요!", "cold", "undead" }, { "그늘 찾아 다녀요!", "hot", "npc night evening" },
    { "또 놀러 올게요. 말려도 올 거예요.", "npc" }, { "많이 파세요!", "merchant" }, { "망치질 살살 해요, 귀청 떨어져요.", "smith" },
    { "제 자리 남겨 둬요!", "innkeeper" }, { "졸면 안 돼요!", "guard" }, { "너무 오래 사라지지 마요.", "companion", "npc" },
} },
} }

---------------------------------------------------------------- The voices of the peoples
-- Shared by the four tones: names, noun phrases and wishes in -기를 carry no address level; the rest is rough only.

V.Dwarf = {
manners = {
    { "수염을 쓸어내리며", "beard", nil, "hand pace while" },
    { "그러고는 굵은 목소리로 말한다", nil, "noble mysterious", "voice", voiced = true },
},
speech = {
    greet = { { "만나서 반갑구만.", "rough" }, { "어이, 반갑구만!", "rough" }, { "여기서 다 보는구만.", "rough", "npc" }, { "카즈 모단의 산바람이 함께하기를!", nil, "rough" }, { "수염이 늘 풍성하기를.", nil, "woman elf tauren undead rough" }, { "모루는 뜨겁게, 맥주는 차갑게!", nil, "rough" }, { "아이언포지의 화로가 이 자리도 덥히기를.", nil, "hot rough" },
        { "어이, 목은 좀 축이고 다니냐?", "rough" }, { "돌처럼 단단해 보이는구만!", "rough" } },
    present = { { "난 {me}. 드워프다.", "rough" }, { "{me}(이)라고 불러라.", "rough" }, { "아이언포지의 {me}!", nil, nil }, { "산의 자손, {me}!", nil, "rough" }, { "망치와 술잔의 벗, {me}!", nil, "rough" }, { "{me}! 돌산에서 내려온 몸!", nil, "rough noble" },
        { "{me}(이)다. 맥주 살 때 기억해라.", "rough" } },
    friend = { { "다시 만나 반갑구만!", "rough" }, { "또 보니 좋구만!", "rough" }, { "잘 지냈냐?", "rough" }, { "마그니 왕의 수염에 맹세코, 참으로 오랜만!", nil, "rough" }, { "맥주보다 반가운 얼굴!", nil, "rough noble mysterious" }, { "돌고 돌아 다시 만난 벗!", nil, "rough" }, { "산이 무너져도 벗은 벗!", nil, "rough" },
        { "살아 있었구만, 이 녀석!", "rough", "undead" } },
    toast = { { "자, 한잔하자!", "rough" }, { "건배다, 건배!", "rough" }, { "아이언포지를 위하여!", nil, nil }, { "바닥이 보일 때까지!", nil, "rough noble mysterious" }, { "거품은 수염에, 술은 배 속에!", nil, "rough noble mysterious" }, { "산 아래 선조들을 위하여!", nil, nil }, { "쭉 비워! 딸꾹!", "rough" } },
    battle = { { "가 보자고!", "rough" }, { "정신 바짝 차려.", "rough" }, { "카즈 모단을 위하여!", nil, nil }, { "망치에는 망설임 없기를!", nil, "rough" }, { "바위처럼 굳건히!", nil, "rough" }, { "선조들의 망치가 함께하기를!", nil, "rough" }, },
    victory = { { "이겼구만!", "rough" }, { "잘 버텼다.", "rough" }, { "아이언포지 만세!", nil, nil }, { "모루도 울고 갈 솜씨!", nil, "rough noble mysterious" }, { "이런 날 맥주는 곱절로!", nil, "rough noble mysterious" }, { "산에 부끄럽지 않은 싸움!", nil, "rough" }, },
    thanks = { { "잊지 않으마.", "rough" }, { "고맙구만.", "rough" }, { "덕분이야.", "rough" }, { "돌에 새길 만한 은혜!", nil, "rough" }, { "맥주통이 마를 날 없기를!", nil, "rough" }, { "드워프의 셈에 외상은 없는 법!", nil, "rough" }, { "수염을 걸고 갚을 빚!", nil, "selfwoman rough" },
        { "고맙다. 한 잔 산다.", "rough" } },
    farewell = { { "또 보자고!", "rough" }, { "몸조심해라.", "rough" }, { "산길이 무너지지 않기를!", nil, "npc rough" }, { "화롯불 꺼지지 않기를.", nil, "hot rough" }, { "가는 길에 맥주가 넉넉하기를!", nil, "npc rough" }, { "모루 소리 들리는 곳에서 다시!", nil, "rough" }, { "화덕의 불씨가 오래가기를!", nil, "rough" }, { "술잔이 늘 가득하기를!", nil, "rough" }, { "다시 만날 날까지 튼튼하기를!", nil, "rough" }, { "가다가 자빠지지 마라!", "rough", "npc" } },
},
}

V.Gnome = {
manners = {
    { "보안경을 고쳐 쓰며", nil, nil, "hand head while" },
    { "그러고는 또박또박 말한다", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "반갑다, 반가워.", "rough" }, { "안녕! 반가워.", "rough" }, { "어, 여기서 보네.", "rough", "npc" }, { "톱니바퀴가 매끄럽게 도는 하루 되기를!", nil, "night rough evening" }, { "놀라운 발견이 가득한 날 되기를!", nil, "night rough evening" }, { "계산상 오늘은 만나기 좋은 날!", nil, "night rough noble mysterious evening" }, { "놈리건식 인사, 삼 초 완료!", nil, "noble rough mysterious" },
        { "안녕! 안 터졌지? 좋아!", "rough" }, { "오, 새 표본… 아니, 새 얼굴!", "stranger", "rough noble mysterious" } },
    present = { { "난 {me}. 노움이야.", "rough" }, { "{me}(이)라고 불러.", "rough" }, { "놈리건의 {me}!", nil, nil }, { "{me}! 발명과 탐구의 벗!", nil, "rough" }, { "이름 {me}, 상태 양호!", nil, "rough noble mysterious" }, { "{me}! 키는 작아도 생각은 큰 노움!", nil, "rough noble mysterious" },
        { "난 {me}. 설계도에 적어 둬.", "rough" } },
    friend = { { "다시 보니 좋다!", "rough" }, { "다시 만난 반가운 벗.", nil, "rough" }, { "오랜만의 반가운 얼굴.", nil, "rough" }, { "또 만났네!", "rough" }, { "잘 지냈어?", "rough" }, { "확률을 뚫고 재회!", nil, "rough noble mysterious" }, { "실험 결과, 반가움 최대치!", nil, "rough noble mysterious" }, { "내 셈이 맞았다면 정확히 오랜만!", nil, "rough noble mysterious" }, { "고장 없이 돌아온 벗 만세!", nil, nil },
        { "부품 다 붙어 있냐?", "rough" } },
    toast = { { "자, 건배!", "rough" }, { "한 잔 쭉 마셔.", "rough" }, { "놈리건의 내일을 위하여!", nil, nil }, { "폭발 없는 저녁을 위하여!", nil, "morning day" }, { "과학과 거품에 건배!", nil, "rough noble mysterious" }, { "다음 발명품에 영광 있으라!", nil, "rough" }, { "마셔! 윤활유 대신이야.", "rough" } },
    battle = { { "가자!", "rough" }, { "조심해서 움직여.", "rough" }, { "놈리건을 위하여!", nil, nil }, { "이론은 끝, 이제 실전!", nil, "rough" }, { "작전 성공 확률, 충분!", nil, "rough" }, { "태엽 감기 완료!", nil, "rough noble mysterious" }, { "발목부터 노려!", "rough" } },
    victory = { { "해냈다!", "rough" }, { "잘 끝났네.", "rough" }, { "실험 대성공!", nil, "rough" }, { "예상 오차 범위 안의 승리!", nil, "rough" }, { "놈리건 만세!", nil, nil }, { "역사에 길이 남을 순간!", nil, "rough" }, },
    thanks = { { "신세 졌어.", "rough" }, { "고마워.", "rough" }, { "덕분에 잘 풀렸어.", "rough" }, { "이 친절, 설계도에 길이 남을 일!", nil, "rough" }, { "계산이 안 될 만큼 고마운 일!", nil, "rough" }, { "감격에 태엽이 다 풀릴 지경!", nil, "rough noble mysterious" }, { "앞날에 불발 없기를!", nil, "rough" },
        { "고맙다! 나사 하나 빚졌어.", "rough" } },
    farewell = { { "또 보자!", "rough" }, { "몸조심해.", "rough" }, { "태엽이 풀리기 전에 또!", nil, "rough" }, { "가는 길에 폭발 없기를!", nil, "npc rough" }, { "다음 실험 때 다시!", nil, "rough" }, { "모든 톱니가 제자리에 있기를!", nil, "rough" }, { "앞날에 행운이 가득하기를!", nil, "rough" }, { "잘 가. 버튼 함부로 누르지 말고.", "rough", "npc" } },
},
}

V.NightElf = {
manners = {
    { "그러고는 나직이 말한다", nil, "jovial rough", "voice", voiced = true, quiet = true },
},
speech = {
    greet = { { "만나서 반갑다.", "rough" }, { "반갑다.", "rough" }, { "여기서 보는구나.", "rough", "npc" }, { "달빛 아래 평안하기를.", nil, "day morning rough" }, { "엘룬께서 함께하시기를.", nil, "rough" }, { "오늘도 달빛이 함께하기를.", nil, "night day morning rough" }, { "별들이 이 만남을 굽어보기를.", nil, "day morning rough" },
        { "엘룬 아도레.", nil, "rough" }, { "여신의 눈길이 머물기를.", nil, "rough" } },
    present = { { "난 {me}. 칼도레이다.", "rough" }, { "{me}(이)라고 불러라.", "rough" }, { "칼도레이의 {me}.", nil, "jovial" }, { "{me}. 다르나서스의 그늘에서 온 자.", nil, "rough" }, { "별빛 아래 이름은 {me}.", nil, "day morning rough" }, { "{me}, 숲을 벗 삼는 이름.", nil, "rough" },
        { "난 {me}. 잘 부탁한다.", "rough" } },
    friend = { { "오랜만이다.", "rough" }, { "다시 보니 좋다.", "rough" }, { "잘 지냈느냐.", "rough" }, { "달이 여러 번 차고 기운 뒤의 재회.", nil, "rough" }, { "엘룬께서 이어 주신 재회.", nil, "rough" }, { "세월도 지우지 못한 반가움.", nil, "rough" }, { "새잎처럼 다시 돌아온 얼굴.", nil, "rough" },
        { "오랜만이다. 나무보다 천천히 오는군.", "rough" } },
    toast = { { "자, 들자.", "rough" }, { "너를 위해 한 잔.", "rough" }, { "엘룬의 은총을 위하여.", nil, nil }, { "세계수의 뿌리를 위하여.", nil, nil }, { "달빛 어린 잔에 평안을.", nil, "day morning rough" }, { "오래된 숲의 안녕을 위하여.", nil, nil }, { "마셔라. 밤은 길다.", "rough night" } },
    battle = { { "가자.", "rough" }, { "방심하지 마라.", "rough" }, { "안두 팔라 도르!", "noble" }, { "엘룬께서 우리 손끝을 이끄시기를.", nil, "rough" }, { "별빛이 앞길을 밝히기를.", nil, "day morning rough" }, { "어둠 속에서도 달은 지켜보는 법.", nil, "rough day morning jovial" }, { "그림자처럼 치고 빠진다.", "rough" } },
    victory = { { "끝났다.", "rough" }, { "잘 싸웠다.", "rough" }, { "엘룬께 영광을.", nil, "rough" }, { "달이 오늘의 승리를 기억하기를.", nil, "day morning rough" }, { "이 땅에 다시 고요가 깃들기를.", nil, "rough" }, { "제법이었다. 인정하지.", "rough" } },
    thanks = { { "잊지 않으마.", "rough" }, { "고맙다.", "rough" }, { "네 덕이다.", "rough" }, { "앞길에 달빛이 넉넉하기를.", nil, "npc rough day morning" }, { "베푼 손에 엘룬의 은총이 있기를.", nil, "rough" }, { "천 년이 지나도 남을 고마움.", nil, "rough" }, { "별들이 이 선행을 기억하기를.", nil, "day morning rough" },
        { "빚은 잊지 않는다.", "rough" } },
    farewell = { { "또 보자.", "rough" }, { "잘 가라.", "rough", "npc" }, { "다시 달이 뜨는 날까지 평안하기를.", nil, "rough" }, { "엘룬의 은총이 늘 머물기를.", nil, "rough" }, { "오래된 숲의 평안이 함께하기를.", nil, "rough" }, { "별빛이 늘 곁에 머물기를.", nil, "day morning rough" }, { "달이 그대의 밤길을 지키기를.", "noble", "npc day morning" }, { "가는 곳마다 엘룬의 가호가 있기를.", nil, "npc rough" }, { "바람이 밤길을 열어 주기를.", nil, "npc day morning rough" }, { "가라. 달이 지켜 줄 거다.", "rough", "npc" } },
},
}

V.Human = {
manners = {
    { "그러고는 또렷한 목소리로 말한다", nil, "mysterious", "voice", voiced = true },
},
speech = {
    greet = { { "만나서 반가워.", "rough" }, { "반가워.", "rough" }, { "여기서 보네.", "rough", "npc" }, { "빛의 가호가 있기를.", nil, "rough" }, { "스톰윈드의 이름으로 인사를!", nil, "rough" }, { "왕의 평화가 함께하기를.", nil, "rough" }, { "빛이 오늘 하루를 밝혀 주기를.", nil, "night rough evening" },
        },
    present = { { "난 {me}(이)야.", "rough" }, { "{me}(이)라고 불러.", "rough" }, { "스톰윈드의 {me}!", nil, nil }, { "{me}. 얼라이언스의 이름 아래.", nil, "rough" }, { "빛 아래 떳떳한 이름, {me}.", nil, "rough" }, { "{me}, 인간 왕국의 자손.", nil, "rough" },
 },
    friend = { { "오랜만이야!", "rough" }, { "다시 보니 좋다.", "rough" }, { "잘 지냈어?", "rough" }, { "빛께서 무사히 돌려보내 주셨으니!", nil, "rough" }, { "이렇게 다시 만나는 것도 빛의 뜻!", nil, "rough" }, { "옛 벗보다 든든한 성벽은 없는 법!", nil, "rough" }, { "살아 돌아온 벗에게 축복을!", nil, "rough" },
        { "이게 누구야, 안 죽고 버텼네!", "rough", "undead" } },
    toast = { { "자, 건배하자!", "rough" }, { "한 잔 들어.", "rough" }, { "국왕 폐하를 위하여!", nil, nil }, { "스톰윈드를 위하여!", nil, nil }, { "얼라이언스의 영광을 위하여!", nil, nil }, { "돌아올 집을 위하여!", nil, nil }, { "골드샤이어 맥주만 못해도 마셔!", "rough" } },
    battle = { { "가자!", "rough" }, { "조심해.", "rough" }, { "얼라이언스를 위하여!", nil, nil }, { "빛이 우리와 함께하기를!", nil, "rough" }, { "스톰윈드의 성벽처럼 굳게!", nil, "rough" }, { "정의가 칼끝에 깃들기를!", nil, "rough" }, { "한 놈도 놓치지 마!", "rough" } },
    victory = { { "이겼어!", "rough" }, { "잘 버텼어.", "rough" }, { "얼라이언스 만세!", nil, nil }, { "빛께 감사를.", nil, "rough" }, { "스톰윈드의 깃발에 영광을!", nil, "rough" }, },
    thanks = { { "신세 졌어.", "rough" }, { "고마워.", "rough" }, { "덕분이야.", "rough" }, { "베푼 마음에 빛의 축복이 있기를.", nil, "rough" }, { "훈장을 드려야 할 친절!", nil, "rough noble mysterious" }, { "빛께서 이 선행을 굽어보시기를.", nil, "rough" }, { "집안에 복이 깃들기를.", nil, "rough" },
        { "덕 봤다. 고맙다.", "rough" } },
    farewell = { { "잘 지내.", "rough" }, { "또 보자.", "rough" }, { "잘 가.", "rough", "npc" }, { "가는 길을 빛이 지켜 주기를.", nil, "npc rough" }, { "가는 걸음 무사하기를.", nil, "npc rough" }, { "가는 길이 왕의 큰길처럼 평탄하기를.", nil, "npc rough" }, { "다시 만날 그날까지, 빛과 함께.", nil, "rough" }, { "빛의 가호가 늘 머물기를.", nil, "rough" }, { "집과 일터에 평안이 깃들기를.", nil, "rough" }, { "늘 무탈하기를.", nil, "rough" }, { "늑대 조심하고 가라.", "rough outdoors", "npc" } },
},
}

V.Orc = {
manners = {
    { "그러고는 낮게 으르렁거리듯 말한다", "rough", nil, "voice face", voiced = true },
},
speech = {
    greet = { { "어이, 반갑다!", "rough" }, { "여기 있었군.", "rough", "npc" }, { "록타르!", nil, nil }, { "트롬카!", nil, nil }, { "힘과 명예를!", nil, "rough" }, { "선조들의 눈길이 머물기를.", nil, "rough" }, { "도끼날이 무뎌지지 않기를!", nil, "rough" },
 },
    present = { { "난 {me}. 오크다.", "rough" }, { "{me}(이)라고 불러라.", "rough" }, { "호드의 {me}!", nil, nil }, { "{me}! 부족의 피를 이은 자!", nil, "rough" }, { "오그리마의 {me}. 힘과 명예를!", nil, "rough" }, { "{me}, 늑대의 벗.", nil, "rough" },
        { "내 이름은 {me}. 기억해 주면 좋고.", "rough" } },
    friend = { { "다시 보니 좋군!", "rough" }, { "잘 지냈냐?", "rough" }, { "록타르! 전우의 귀환!", nil, nil }, { "선조들이 아직 부르지 않았으니 다행!", nil, "undead selfundead rough" }, { "피로 맺은 벗은 잊지 않는 법!", nil, "rough" }, { "흉터가 늘어도 반가운 얼굴!", nil, "rough" },
        { "살아 있었냐, 이 질긴 놈!", "rough", "undead" } },
    toast = { { "자, 마시자!", "rough" }, { "한 잔 받아라.", "rough" }, { "호드를 위하여!", nil, nil }, { "선조들을 위하여!", nil, nil }, { "피와 천둥을 위하여!", nil, nil }, { "스랄 대족장을 위하여!", nil, nil }, },
    battle = { { "가자!", "rough" }, { "정신 똑바로 차려.", "rough" }, { "록타르 오가르!", nil, nil }, { "승리 아니면 죽음!", nil, "rough" }, { "호드를 위하여!", nil, nil }, { "선조들이여, 굽어보소서!", nil, "rough jovial" }, },
    victory = { { "이겼다!", "rough" }, { "잘 싸웠다.", "rough" }, { "록타르! 승리!", nil, nil }, { "호드에 영광을!", nil, "rough" }, { "선조들도 흡족해할 싸움!", nil, "rough" }, { "이 맛이지! 으하하!", "rough" } },
    thanks = { { "잊지 않겠다.", "rough" }, { "고맙다.", "rough" }, { "네 덕이다.", "rough" }, { "명예를 걸고 갚을 은혜!", nil, "rough" }, { "명예를 아는 손길!", nil, "rough" }, { "오크는 은혜를 잊지 않는 법!", nil, "rough" }, { "베푼 손에 선조들의 축복이 있기를.", nil, "rough" },
        { "빚졌다. 도끼가 필요하면 불러.", "rough" } },
    farewell = { { "또 보자!", "rough" }, { "잘 가라.", "rough", "npc" }, { "다음 사냥까지 강건하기를!", nil, "rough" }, { "힘과 명예가 함께하기를!", nil, "rough" }, { "선조들의 가호가 늘 함께하기를.", nil, "rough" }, { "뜨거운 피가 식지 않기를!", nil, "undead rough" }, { "선조들이 길을 지키기를.", nil, "npc rough" }, { "적에게 등 보일 일 없기를!", nil, "npc rough" }, { "가라. 몸조심하고.", "rough", "npc" } },
},
}

V.Troll = {
manners = {
    { "목에 건 부적을 만지작거리며", nil, nil, "hand while" },
    { "그러고는 느긋하게 말한다", nil, nil, "voice", voiced = true },
},
speech = {
    greet = { { "여, 반갑다, 친구!", "rough" }, { "여기서 보네, 친구.", "rough", "npc" }, { "로아의 가호가 있기를.", nil, "rough" }, { "어이, 친구! 영혼은 안녕하고?", "rough" }, { "로아가 굽어보기를!", nil, "rough" }, { "정령들이 오늘을 보살펴 주기를.", nil, "night rough evening" }, { "좋은 기운이 흐르는 만남!", nil, "rough" },
        { "여, 친구! 별일 없지?", "rough" } },
    present = { { "난 {me}(이)야, 친구.", "rough" }, { "{me}(이)라고 불러.", "rough" }, { "검은창부족의 {me}.", nil, nil }, { "{me}! 로아가 아는 이름이지, 친구!", "rough" }, { "센진 마을에서 온 {me}!", nil, "rough" }, { "{me}, 검은창의 자손.", nil, "rough" },
        { "{me}(이)야. 외워 두라고, 친구.", "rough" } },
    friend = { { "오랜만이야, 친구!", "rough" }, { "또 보네, 친구!", "rough" }, { "잘 지냈어?", "rough" }, { "로아가 다시 이어 준 재회!", nil, "rough" }, { "오래된 친구, 돌아온 친구!", nil, "rough" }, { "영혼끼리는 길을 잃지 않는 법.", nil, "rough" }, { "이 반가운 얼굴!", nil, "rough" },
        { "살아 있었어? 부두 마법이 먹혔네!", "rough", "undead" } },
    toast = { { "자, 마시자고!", "rough" }, { "한 잔 해치우자, 친구.", "rough" }, { "검은창을 위하여!", nil, nil }, { "로아에게 첫 방울을!", nil, "rough" }, { "볼진의 건강을 위하여!", nil, nil }, { "정령들도 한 모금, 우리도 한 모금!", nil, "rough" }, { "쭉 마셔, 친구! 뱀술은 아니야.", "rough" } },
    battle = { { "방심하지 마.", "rough" }, { "가 보자고, 친구!", "rough" }, { "조심하라고.", "rough" }, { "로아의 이름으로!", nil, "rough" }, { "로아가 창끝을 이끌기를!", nil, "rough" }, { "적의 영혼이 먼저 떨기를.", nil, "rough" }, },
    victory = { { "잘 끝났네, 친구.", "rough" }, { "해냈어, 친구!", "rough" }, { "잘 버텼네.", "rough" }, { "로아에게 승리를!", nil, "rough" }, { "로아가 웃을 만한 승리!", nil, "rough" }, { "검은창의 창은 빗나가지 않는 법!", nil, "rough" }, { "북을 울릴 만한 싸움!", nil, "rough" }, },
    thanks = { { "신세 졌어, 친구.", "rough" }, { "고맙다, 친구.", "rough" }, { "덕분이야.", "rough" }, { "로아가 갚아 주기를.", nil, "rough" }, { "친구의 은혜는 뼈에 새기는 법.", nil, "rough" }, { "좋은 정령이 늘 따르기를!", nil, "rough" }, { "검은창은 빚을 잊지 않지, 친구.", "rough" },
        { "고마워, 친구. 진짜로.", "rough" } },
    farewell = { { "또 보자고.", "rough" }, { "몸조심해, 친구.", "rough" }, { "로아와 함께 걸어가기를.", nil, "npc rough" }, { "나쁜 부두 마법은 피해 가기를!", nil, "npc rough" }, { "정령이 길을 살펴 주기를.", nil, "npc rough" }, { "다시 만날 때까지, 친구.", nil, "rough" }, { "로아의 가호가 늘 함께하기를.", nil, "rough" }, { "좋은 정령이 늘 곁에 머물기를.", nil, "rough" }, { "로아가 늘 웃어 주기를.", nil, "rough" }, { "잘 가, 친구. 잡아먹히지 말고.", "rough", "npc" } },
},
}

V.Tauren = {
accent = "calm",
manners = {
    { "그러고는 낮은 목소리로 말한다", nil, "jovial", "voice", voiced = true, quiet = true },
},
speech = {
    greet = { { "만나서 반갑다.", "rough" }, { "반갑다.", "rough" }, { "얼굴 보니 반갑다.", "rough", "npc" }, { "대지모신의 인도가 있기를.", nil, "rough" }, { "바람이 온화하게 불기를.", nil, "rough" }, { "선조들의 지혜가 함께하기를.", nil, "rough" }, { "발아래 땅이 늘 단단하기를.", nil, "rough" },
        { "평원만큼 평안하기를.", nil, "rough" } },
    present = { { "난 {me}. 타우렌이다.", "rough" }, { "{me}(이)라고 불러라.", "rough" }, { "타우렌의 {me}.", nil, nil }, { "{me}. 대지모신의 자식.", nil, "rough" }, { "썬더 블러프의 바람을 맞으며 사는 {me}.", nil, "rough" }, { "멀고어의 풀밭에서 온 {me}.", nil, "rough" },
        { "{me}(이)다. 편하게 불러라.", "rough" } },
    friend = { { "오랜만이다.", "rough" }, { "다시 보니 좋다.", "rough" }, { "잘 지냈느냐.", "rough" }, { "대지모신께서 이어 주신 재회.", nil, "rough" }, { "강물이 바다에서 만나듯 이어진 재회.", nil, "rough" }, { "계절이 돌아 벗도 돌아오니 좋은 일.", nil, "rough" }, { "가슴속 북이 울리는 반가움.", nil, "rough" },
        { "오랜만이다. 뿔은 멀쩡하군.", "rough tauren" } },
    toast = { { "자, 들어라.", "rough" }, { "너를 위해 한 잔.", "rough" }, { "대지모신을 위하여.", nil, nil }, { "선조들께 첫 잔을.", nil, "rough" }, { "풀이 푸르게 자라기를.", nil, "rough" }, { "곁에 선 벗들을 위하여.", nil, nil }, { "마셔라. 황소처럼.", "rough" } },
    battle = { { "가자.", "rough" }, { "서두르지 마라.", "rough" }, { "대지모신께서 우리를 지키시기를.", nil, "rough" }, { "선조들의 영혼이 곁에 서기를.", nil, "rough" }, { "바위처럼 버티고 폭풍처럼 나아가기를.", nil, "rough" }, { "땅을 위하여, 부족을 위하여.", nil, nil }, },
    victory = { { "끝났다.", "rough" }, { "잘 버텼다.", "rough" }, { "대지에 다시 평온이 오기를.", nil, "rough" }, { "선조들께 감사를.", nil, "rough" }, { "잘 버텼다. 작지 않은 싸움이었어.", "rough" } },
    thanks = { { "잊지 않으마.", "rough" }, { "고맙다.", "rough" }, { "네 덕이다.", "rough" }, { "베푼 손에 대지모신의 축복이 있기를.", nil, "rough" }, { "뿌리처럼 깊이 남을 고마움.", nil, "rough" }, { "선조들께 이름을 고할 만한 은혜.", nil, "rough" }, { "마음에 늘 단비가 내리기를.", nil, "rough" },
        { "고맙다. 진심이다.", "rough" } },
    farewell = { { "또 보자.", "rough" }, { "잘 가라.", "rough", "npc" }, { "바람이 등을 밀어 주기를.", nil, "npc rough" }, { "대지모신의 품처럼 평안하기를.", nil, "rough" }, { "선조들의 지혜가 늘 머물기를.", nil, "rough" }, { "마음의 불씨가 꺼지지 않기를.", nil, "rough" }, { "선조들의 축복이 늘 함께하기를.", nil, "rough" }, { "대지모신의 품 안에서 걷기를.", nil, "npc rough" }, { "선조들이 발걸음을 살피기를.", nil, "npc rough" }, { "지평선 너머에서 다시 만나기를.", nil, "npc rough" }, { "가라. 땅이 지켜 줄 거다.", "rough", "npc" } },
},
}

V.Scourge = {
accent = "calm",
manners = {
    { "그러고는 마른 목소리로 말한다", nil, "jovial", "voice", voiced = true, quiet = true },
},
speech = {
    greet = { { "만나서 반갑군.", "rough" }, { "반갑다.", "rough" }, { "여기서 보는군.", "rough", "npc" }, { "어둠의 여왕의 가호가 있기를.", nil, "rough" }, { "죽음이 비켜 가기를.", nil, "rough" }, { "어둠이 아늑하게 감싸기를.", nil, "rough" }, { "두 번째 죽음만은 비켜 가기를.", "undead", "rough" }, { "산 자도 죽은 자도 평안하기를.", nil, "rough" }, { "부패가 더디기를.", "undead", "rough" },
        { "아직 안 썩고 버티는군.", "rough undead" } },
    present = { { "난 {me}. 포세이큰이다.", "rough" }, { "{me}(이)라고 불러라.", "rough" }, { "언더시티의 {me}.", nil, nil }, { "{me}. 무덤에서 돌아온 이름.", nil, "rough" }, { "포세이큰, {me}.", nil, "rough" }, { "한때 묘비에 새겨졌던 이름, {me}.", nil, "rough" },
        { "{me}(이)다. 유령은 아니야.", "rough" } },
    friend = { { "오랜만이다.", "rough" }, { "또 보는군.", "rough" }, { "그럭저럭 지냈냐.", "rough" }, { "무덤도 갈라놓지 못한 인연.", nil, "rough" }, { "썩지 않은 것이 있다면 이 인연.", nil, "rough" }, { "멎은 가슴이 다시 뛸 뻔한 반가움.", nil, "rough noble mysterious" }, { "익숙한 뼈대, 잊을 리가.", nil, "rough noble mysterious" },
        { "아직 팔다리 다 붙어 있냐?", "rough" } },
    toast = { { "자, 들지.", "rough" }, { "한 잔 받아.", "rough" }, { "포세이큰을 위하여.", nil, nil }, { "우리를 버린 모든 것에 안녕을.", nil, "rough" }, { "갈비뼈 사이로 새지 않기를.", nil, "rough noble mysterious" }, { "어둠의 여왕을 위하여.", nil, nil }, { "마셔. 죽기밖에 더 하겠어.", "rough" } },
    battle = { { "가지.", "rough" }, { "조심해라.", "rough" }, { "어둠의 여왕을 위하여.", nil, nil }, { "죽음이 적의 몫이기를.", nil, "rough" }, { "스컬지든 누구든 앞을 막지 못하기를.", nil, "rough" }, },
    victory = { { "값진 승리.", nil, "rough" }, { "끝났군.", "rough" }, { "그럭저럭 이겼어.", "rough" }, { "어둠의 여왕께 승리를.", nil, "rough" }, { "무덤 파는 수고는 남의 몫.", nil, "rough noble mysterious" }, { "뼈 몇 개 잃고 이겼으면 남는 장사지.", "rough" } },
    thanks = { { "잊지 않지.", "rough" }, { "고맙다.", "rough" }, { "덕을 봤어.", "rough" }, { "뼈가 삭아도 남을 고마움.", nil, "rough" }, { "이 친절, 썩지 않게 간직할 일.", nil, "rough" }, { "산 자에게서도 드문 호의.", nil, "rough" }, { "어둠이 곁을 아늑하게 지키기를.", nil, "rough" },
        { "고맙다. 이 빚, 뼈에 새기지.", "rough" } },
    farewell = { { "또 보게 되겠지.", "rough" }, { "잘 가라.", "rough", "npc" }, { "어둠이 길을 감춰 주기를.", nil, "npc rough" }, { "무덤처럼 평온한 밤 되기를.", nil, "day morning rough" }, { "다음 밤에도 무사히 만나기를.", nil, "rough" }, { "어둠이 늘 곁을 지키기를.", nil, "rough" }, { "다시 만날 때까지 무사하기를.", nil, "rough" }, { "어둠의 여왕의 가호가 늘 함께하기를.", nil, "rough" }, { "어둠의 여왕의 눈길 아래 무사하기를.", nil, "npc rough" }, { "가다가 뼈 흘리지 마라.", "rough", "npc" } },
},
}

V.Skyborne = {
manners = {
    { "그러고는 조용히 말한다", nil, "jovial rough", "voice", voiced = true, quiet = true },
},
speech = {
    greet = { { "만나서 반갑다.", "rough" }, { "반갑다.", "rough" }, { "여기서 다 보네.", "rough", "npc" }, { "맑은 바람이 함께하기를.", nil, "rough" }, { "하늘이 늘 열려 있기를.", nil, "rough" }, { "순풍 부는 날이 되기를.", nil, "night rough evening" }, { "구름 걷힌 하루 되기를.", nil, "night rough evening" }, { "바람이 좋은 소식을 실어 오기를.", nil, "rough" },
        { "바람 따라 왔냐?", "rough", "npc" }, { "좋은 만남이 되기를.", nil, "rough companion known" } },
    present = { { "난 {me}(이)야.", "rough" }, { "{me}(이)라고 불러.", "rough" }, { "스카이본의 {me}.", nil, nil }, { "제프라스 섬의 바람을 타고 온 {me}.", nil, "rough" }, { "{me}. 하늘 아래 떠도는 이름.", nil, "rough" }, { "바람이 먼저 아는 이름, {me}.", nil, "rough" },
        { "{me}(이)다. 바람처럼 편하게 불러라.", "rough" } },
    friend = { { "오랜만이야!", "rough" }, { "다시 보니 좋네.", "rough" }, { "잘 지냈냐?", "rough" }, { "바람처럼 돌고 돌아 다시 이 자리.", nil, "rough" }, { "흩어진 구름도 다시 모이는 법.", nil, "rough" }, { "하늘이 다시 이어 준 만남.", nil, "rough" }, { "그리던 바람 냄새!", nil, "rough" }, { "다시 보니 반가운 얼굴!", nil, "rough" }, { "오래 그리던 재회.", nil, "rough" },
        { "어딜 날아다녔냐?", "rough" } },
    toast = { { "자, 건배!", "rough" }, { "한 잔 들어.", "rough" }, { "드넓은 하늘을 위하여!", nil, nil }, { "제프라스 섬을 위하여!", nil, nil }, { "바람의 벗들을 위하여!", nil, nil }, { "추락 없는 앞날을 위하여!", nil, nil }, { "오늘의 만남을 위하여!", nil, "night" }, { "먼 고향의 벗들을 위하여!", nil, nil }, { "마셔! 구름보다 가벼워질 거다.", "rough" } },
    battle = { { "가자!", "rough" }, { "조심해.", "rough" }, { "폭풍이 우리 편이기를!", nil, "rough" }, { "바람처럼 빠르게!", nil, "rough" }, { "하늘이 지켜보는 싸움!", nil, "rough" }, { "돌풍이 적의 눈을 가리기를!", nil, "rough" }, { "모두 무사하기를.", nil, "rough" }, { "한바탕 휩쓸어 버리자!", "rough" } },
    victory = { { "해냈다!", "rough" }, { "잘 끝났어.", "rough" }, { "폭풍은 지나갔다!", nil, "rough" }, { "하늘에 영광을!", nil, "rough" }, { "값진 승리!", nil, "rough" }, { "바람이 승전보를 실어 가기를.", nil, "rough" }, { "바람도 기뻐할 승리!", nil, "rough" }, { "싹 날려 버렸군!", "rough" } },
    thanks = { { "신세 졌어.", "rough" }, { "고맙다.", "rough" }, { "덕분이야.", "rough" }, { "이 고마움이 순풍으로 돌아가기를.", nil, "rough" }, { "바람이 이 선행을 멀리 전하기를.", nil, "rough" }, { "머리 위에 먹구름 없기를.", nil, "rough" }, { "오래 기억할 고마움.", nil, "rough" }, { "깃털처럼 가벼이 넘길 수 없는 은혜.", nil, "rough" },
        { "고맙다. 바람에 걸고, 빚 하나 졌다.", "rough" } },
    farewell = { { "또 보자.", "rough" }, { "잘 가.", "rough", "npc" }, { "바람이 다시 이끌어 주기를.", nil, "rough" }, { "가는 길마다 순풍이 불기를.", nil, "npc rough" }, { "구름 너머에서 또!", nil, "rough" }, { "다시 만날 그날까지.", nil, "rough" }, { "늘 평안하기를.", nil, "rough" }, { "하늘길이 평온하기를.", nil, "npc rough" }, { "바람에 날려 가지 마라.", "rough", "npc" } },
},
}

-- The same peoples in each tone's own speech level: noble, mysterious, jovial. A shout is not for the mysterious.
local BY_TONE = {
    Dwarf = {
        greet = { "아이언포지의 인사를 드립니다.", "모루 소리가 그리운 날이구려.", { "따끈한 화롯가만큼 반가워요!", "hot" } },
        present = { "아이언포지에서 온 {me}입니다.", "{me}(이오/요). 산에서 왔소.", "아이언포지의 {me}(이에요/예요)!" },
        friend = { { "수염을 걸고, 무척 반갑습니다.", "selfwoman" }, "돌은 잊지 않는 법이라 했소.", "맥주보다 반가운 얼굴이에요!" },
        toast = { "산 아래 선조들께 이 잔을 올립니다.", "맥주는 거짓말을 하지 않소.", "거품 꺼지기 전에 마셔요!" },
        battle = { "카즈 모단의 이름으로 함께 싸우겠습니다.", "바위는 먼저 움직이지 않는 법이오.", "망치 나갑니다, 비켜 주세요!" },
        victory = { "산에 부끄럽지 않은 싸움이었습니다.", { "바위는 오늘도 버텼소.", "night" }, "이긴 날 맥주가 제일 맛있어요!" },
        thanks = { "드워프는 은혜를 잊지 않습니다.", "돌에 새겨 두겠소.", "맥주 한 통 빚졌어요!" },
        farewell = { { "화롯불 곁에서 다시 뵙겠습니다.", "hot" }, "화롯가에서 다시 볼 날이 있을 것이오.", { "넘어지지 말고 조심히 가요!", "npc" } },
    },
    Gnome = {
        greet = { "놈리건의 예법으로 인사드립니다.", "계산에 없던 만남이구려.", { "오늘 톱니가 잘 돌아가요!", "night" } },
        present = { "놈리건의 {me}입니다.", "{me}(이오/요). 나머지는 설계도에 없소.", "저는 노움 {me}(이에요/예요)!" },
        friend = { "다시 뵙게 되어 정말 기쁩니다.", "확률이 우리를 다시 묶었구려.", "제 계산보다 빨리 만났네요!" },
        toast = { "놈리건의 앞날에 이 잔을 올립니다.", "거품 속에도 공식은 있는 법이오.", { "안 터지는 저녁에 건배해요!", "morning day" } },
        battle = { "계산한 대로 움직이겠습니다.", "태엽은 이미 감겼소.", "버튼 누를 준비 됐어요!" },
        victory = { "훌륭한 실험 결과였습니다.", "오차는 있었으나 답은 맞았소.", "우와, 진짜로 작동했어요!" },
        thanks = { "베풀어 주신 도움을 기록해 두겠습니다.", "이 빚은 장부에 적어 두었소.", "톱니 하나 선물하고 싶어요!" },
        farewell = { "다음 실험 때 다시 뵙겠습니다.", "태엽이 다 풀리기 전에 가야겠소.", { "버튼 조심하면서 가요!", "npc" } },
    },
    NightElf = {
        greet = { "엘룬의 이름으로 인사드립니다.", { "별들이 이 만남을 알고 있었소.", "day morning" }, "달빛처럼 반가워요!" },
        present = { "다르나서스에서 온 {me}입니다.", { "{me}(이오/요). 달은 이 이름을 아오.", "day morning" }, "저는 칼도레이 {me}(이에요/예요)!" },
        friend = { "오랜 세월 끝에 다시 뵙습니다.", "달은 기울어도 인연은 남는 법이오.", "나무가 자랄 만큼 오랜만이에요!" },
        toast = { "엘룬께 첫 잔을 올립니다.", { "달은 잔 속에도 뜨는 법이오.", "day morning" }, { "달빛 한 잔 나눠요!", "day morning" } },
        battle = { "엘룬께서 함께하시리라 믿습니다.", "그림자는 소리를 내지 않소.", { "달이 우리 편이에요!", "day morning" } },
        victory = { "엘룬께 감사를 올려야겠습니다.", { "달이 모두 지켜보았소.", "day morning" }, { "해냈어요, 달도 지켜봤을 거예요!", "day morning" } },
        thanks = { "천 년이 지나도 잊지 않겠습니다.", { "별들이 오늘 일을 적어 두었소.", "day morning" }, "마음이 달빛처럼 환해졌어요!" },
        farewell = { "달이 다시 차면 뵙겠습니다.", { "밤이 부르니 가야겠소.", "day morning" }, { "달빛 따라 조심히 가요!", "npc day morning" } },
    },
    Human = {
        greet = { "빛의 이름으로 인사드립니다.", "빛은 뜻 없는 만남을 주지 않소.", "빛의 인사를 드려요!" },
        present = { "스톰윈드의 {me}입니다.", "{me}(이오/요). 빛 아래 숨길 것은 없소.", "스톰윈드에서 온 {me}(이에요/예요)!" },
        friend = { "빛께서 다시 뵙게 해 주셨습니다.", "길은 돌아도 결국 만나는 법이오.", "살아서 보니 정말 좋아요!" },
        toast = { "국왕 폐하께 이 잔을 올립니다.", "잔이 차면 진심도 나오는 법이오.", "스톰윈드를 위해 쭉 마셔요!" },
        battle = { "얼라이언스를 위해 싸우겠습니다.", "빛은 가장 어두운 곳을 비추오.", "빛이 함께해요, 가요!" },
        victory = { "빛의 도우심에 감사드립니다.", "빛이 이번에도 외면하지 않았소.", "얼라이언스가 해냈어요!" },
        thanks = { "은혜를 베푸신 그대에게 빛의 축복이 있기를 빕니다.", "선행은 빛이 먼저 아는 법이오.", "빛의 복을 듬뿍 받으세요!" },
        farewell = { "빛 가운데 다시 뵙겠습니다.", "다음 종이 울리기 전에 가야겠소.", { "빛과 함께 잘 가요!", "npc" } },
    },
    Orc = {
        greet = { "힘과 명예를 담아 인사드립니다.", "선조들이 이 만남을 보고 있소.", "힘이 넘쳐 보여요!" },
        present = { "오그리마의 {me}입니다.", "{me}(이오/요). 선조들은 이미 아오.", "호드의 {me}(이에요/예요)!" },
        friend = { { "살아서 다시 뵈니 영광입니다.", "undead selfundead" }, "전우의 길은 다시 만나는 법이오.", "전우가 돌아왔어요!" },
        toast = { "선조들께 이 잔을 바칩니다.", "술잔 앞에선 흉터도 말을 하오.", "호드를 위해 쭉 마셔요!" },
        battle = { "명예롭게 싸우겠습니다.", "도끼는 말보다 정직하오.", "놈들에게 본때를 보여 줘요!" },
        victory = { "선조들께 부끄럽지 않은 승리였습니다.", "선조들이 고개를 끄덕였을 것이오.", "우리가 이겼어요!" },
        thanks = { "이 은혜는 명예를 걸고 갚겠습니다.", "오크는 진 빚을 잊지 않소.", "도끼 쓸 일 있으면 불러 주세요!" },
        farewell = { "힘과 명예가 함께하시기를 빕니다.", "선조들이 가리키는 길로 가야겠소.", { "조심해서 가요!", "npc" } },
    },
    Troll = {
        greet = { "로아의 인사를 전합니다.", "정령들이 그대 얘기를 속삭였소.", "좋은 기운이 팍팍 와요, 친구!" },
        present = { "검은창부족의 {me}입니다.", "{me}(이오/요). 로아는 벌써 아오.", "센진에서 온 {me}(이에요/예요)!" },
        friend = { "다시 뵙게 해 준 로아께 감사드립니다.", "영혼은 돌아오는 길을 아오.", "이게 누구예요!" },
        toast = { "첫 방울은 로아께 올립니다.", "술 속에서 정령이 말을 거는구려.", "한잔해요, 친구!" },
        battle = { "검은창의 이름으로 싸우겠습니다.", "로아가 창끝을 지켜보고 있소.", "창 맛을 보여 줘요!" },
        victory = { "로아께 승리를 바칩니다.", "정령들이 웃고 있소.", "북 치고 춤출 일이에요!" },
        thanks = { "이 은혜는 뼈에 새기겠습니다.", "좋은 일은 정령이 기억하오.", "진짜 고마워요!" },
        farewell = { "로아의 가호 속에 다시 뵙겠습니다.", "정령이 부르니 가야겠소.", "나쁜 부두 마법 조심해요, 친구!" },
    },
    Tauren = {
        greet = { "대지모신의 이름으로 인사드립니다.", "바람이 먼저 소식을 전하더구려.", "평원 바람처럼 반가워요." },
        present = { "썬더 블러프의 {me}입니다.", "{me}(이오/요). 대지가 아는 이름이오.", "멀고어에서 온 {me}(이에요/예요)." },
        friend = { "다시 뵙게 되니 마음이 놓입니다.", "강은 돌아도 바다에서 만나는 법이오.", "보고 싶었어요." },
        toast = { "선조들께 첫 잔을 올립니다.", "대지는 엎지른 술도 받아 주는 법이오.", "다 같이 한잔해요." },
        battle = { "대지를 지키기 위해 싸우겠습니다.", "폭풍 전의 평원은 고요한 법이오.", "제 뿔에 부딪히지 않게 조심해요." },
        victory = { "대지모신께 감사를 올립니다.", "균형이 제자리를 찾았소.", "다 같이 버텨 냈어요." },
        thanks = { "베풀어 주신 마음을 잊지 않겠습니다.", "뿌리는 비를 기억하는 법이오.", "마음이 든든해졌어요." },
        farewell = { "대지모신의 품에서 다시 뵙겠습니다.", { "해가 기우는 쪽으로 가야겠소.", "night morning" }, { "바람 따라 살펴 가요.", "npc" } },
    },
    Scourge = {
        greet = { "언더시티의 예를 갖춰 인사드립니다.", "무덤 밖에서 만나는구려.", "아직 안 썩었어요, 반가워요." },
        present = { "언더시티의 {me}입니다.", "{me}(이오/요). 한 번 죽은 이름이오.", "저는 포세이큰 {me}(이에요/예요)." },
        friend = { "다시 뵙게 되어 다행입니다.", "죽음도 이 인연은 못 끊었구려.", "뼈에 사무치게 보고 싶었어요." },
        toast = { "어둠의 여왕께 이 잔을 올립니다.", "산 자의 술맛은 잊은 지 오래요.", "술이 좀 새도 이해해 주세요." },
        battle = { "어둠의 여왕을 위해 싸우겠습니다.", "죽음은 내 편이오.", "한 번 죽어 봤으니 안 무서워요." },
        victory = { "어둠의 여왕께 바칠 승리입니다.", { "무덤이 오늘 붐비겠구려.", "night" }, "뼈 하나 안 빠지고 이겼어요." },
        thanks = { "이 호의는 썩지 않게 간직하겠습니다.", "죽은 자도 빚은 기억하오.", "죽고 나서 이런 친절은 처음이에요." },
        farewell = { "다음 밤에 다시 뵙겠습니다.", { "어둠이 짙어지니 가야겠소.", "day morning" }, { "뼈 조심해서 가요.", "npc" } },
    },
    Skyborne = {
        greet = { "하늘의 인사를 전해 드립니다.", "바람이 그대를 먼저 알려 주었소.", "만나서 정말 반가워요!" },
        present = { "제프라스 섬에서 온 {me}입니다.", "{me}(이오/요). 바람이 실어 온 이름이오.", "저는 스카이본 {me}(이에요/예요)!" },
        friend = { "바람이 다시 뵙게 해 주었습니다.", "흩어진 구름도 때가 되면 모이오.", "날아갈 듯 반가워요!" },
        toast = { "드넓은 하늘에 이 잔을 올립니다.", "구름은 잔 속에 머물지 않는 법이오.", "바람처럼 시원하게 마셔요!" },
        battle = { "폭풍처럼 함께 나아가겠습니다.", "바람이 방향을 바꾸고 있소.", "휙 날려 버려요!" },
        victory = { "하늘에 부끄럽지 않은 싸움이었습니다.", "폭풍은 제 갈 길을 갔소.", "하늘에 대고 자랑해요!" },
        thanks = { "베풀어 주신 도움을 잊지 않겠습니다.", "바람은 받은 것을 돌려주는 법이오.", "마음이 둥실 떠올라요!" },
        farewell = { "순풍 부는 날 다시 뵙겠습니다.", "바람이 바뀌니 떠나야겠소.", { "날려 가지 말고 잘 가요!", "npc" } },
    },
}
for race, gestures in pairs(V) do
    for gesture, list in pairs(gestures.speech) do
        for i, tone in ipairs({ "noble", "mysterious", "jovial" }) do
            local text, no = BY_TONE[race][gesture][i], nil
            if type(text) == "table" then text, no = text[1], text[2] end
            list[#list + 1] = { text, tone, no, w = 2 }
        end
        for _, piece in ipairs(list) do -- [1] text, [2] needs, [3] no
            if piece[1]:find("!") and piece[2] ~= "mysterious" then piece[3] = piece[3] and piece[3] .. " mysterious" or "mysterious" end
        end
    end
end

FRP.addLanguage("ko", {
    pieces = P,
    voices = V,
    accents = {
        rules = { calm = { { "%?!", "?" }, { "!", "." } } },
        tones = { calm = { noble = true, rough = true, mysterious = true, jovial = true } },
    },
})

local _, FRP = ...

-- Korean (koKR), written in the language: dev/LANGUAGES.md.
-- Speech levels, one per tone: rough 반말, noble 하십시오체, mysterious 하오체, jovial 해요체. Acts and manners are
-- narration in -ㄴ다. Voices are shared by the four tones: no address level there, or the rustre flag.
-- Particles that depend on a name are written {cible}(을/를), {moi}(이라/라), {cible}(이): see grammar.finish.

---------------------------------------------------------------- Grammar

-- Has the word a final consonant, and is it ㄹ? Hangul from its code point; Latin letters by ear.
local function final(word)
    local a, b, c = word:byte(-3, -1)
    if c and a >= 234 and a <= 237 and b >= 128 and c >= 128 then
        local code = (a - 224) * 4096 + (b - 128) * 64 + (c - 128)
        if code >= 0xAC00 and code <= 0xD7A3 then
            local jong = (code - 0xAC00) % 28
            return jong ~= 0, jong == 8
        end
    end
    local latin = word:lower()
    if latin:find("l$") then return true, true end
    return latin:find("[mnckp]$") ~= nil or latin:find("ng$") ~= nil, false
end

-- "이름(을/를)": the first form after a final consonant, the second otherwise; 와/과 is written the other way round,
-- 으로 becomes 로 after ㄹ too, and (이) stands for 이 or nothing. A marker left after {cible} stays as it is.
local function particles(line)
    return (line:gsub("([^ %(%)]+)%(([\128-\255/]+)%)", function(word, key)
        if word:sub(-1) == "}" then return nil end
        local a, b = key:match("^([^/]+)/([^/]+)$")
        if key == "이" then a, b = "이", "" elseif not a then return nil end
        if a == "와" then a, b = b, a end
        local closed, rieul = final(word)
        if a == "으로" and rieul then closed = false end
        return word .. (closed and a or b)
    end))
end

local grammar = {
    open = ". “", close = "”", date = "%Y/%m/%d", stop = ".", comma = " ", voiced = ". ", mannerFirst = true, glued = true,
    inn = { "여관", "선술집", "주점" },
    forbidden = { "레벨", "퀘스트", "던전", "평판", "플레이어", "npc", "경험치", "명예 승수", "아이템", "확고한 동맹", "매우 우호" },
    finish = particles,
    -- Two pieces of a line sharing the first two syllables of a word ("손을", "고개를") are not drawn together.
    echo = 2, common = FRP.wordSet("그대 그대의 우리 친구 그러고는"),
}

-- Client names of the trades, anywhere in the title; the first match wins.
local roles = {
    anywhere = true,
    { "aubergiste", "여관주인", "여관 주인", "바텐더", "종업원" },
    { "banquier", "은행원" },
    { "ecurie", "그리핀 조련사", "와이번 조련사", "히포그리프 조련사", "박쥐 조련사", "야수 관리인" },
    { "pecheur", "낚시" },
    { "forgeron", "대장장이", "제작자" },
    { "marchand", "상인", "병참장교" },
    { "maitre", "상급 ", "전문 ", "조련사", "요리사", "무기 전문가", "의 대가", "의 거장", "주문각인사" },
    { "garde", "경비", "파수", "순찰", "보초", "호위", "수비", "그런트", "감시", "망꾼" },
}

---------------------------------------------------------------- Interface

local ui = {
    HELP = "/frp: 캐릭터 정보창 | /frp journal: 일지 | /frp options: 설정 | /frp help: 도움말 | probe: 클라이언트 점검 | rate: 애드온 메시지 속도 시험 (자신에게 30개) | ping [whisper <이름>|yell|party|guild]: 다른 Forever RP 사용자에게 응답 요청 | click: 대화창 시험 (보이는 감정 표현을 보냄) | simulate: 던전·우두머리 제한 모의 시험 | log: 마지막 기록",
    PROBE_DONE = "점검 결과를 저장했습니다 (API %d/%d). UI를 다시 불러오거나(/reload) 접속을 종료한 뒤 서버에서 읽으십시오.",
    PROBE_WAIT = "자신에게 메시지를 보냈습니다. %d초 동안 응답을 기록합니다.",
    RATE_DONE = "속도 시험: %d개 보냄, %d개 수락, %d개 받음, 첫 거부: %s.",
    PING_SENT = "ping %s 전송, 경로 %s (결과 %s).",
    PONG = "%s님이 %s 경로로 %d ms 만에 응답했습니다 (Forever RP %s).",
    NO_TARGET = "대상 플레이어가 없고 이름도 입력하지 않았습니다.",
    LOCKDOWN = "지금은 메시지가 차단되어 있습니다 (우두머리 전투, PvP 전장 또는 제한 지역).",
    CLICK_TITLE = "Forever RP: 대화창 시험",
    CLICK_PLAIN = "일반 버튼",
    CLICK_SECURE = "보안 매크로",
    CLICK_HINT = "버튼을 누를 때마다 고개를 끄덕이고 감정 표현 한 줄을 내보냅니다. 주변 플레이어에게 보입니다.",
    CLICK_TEXT = "천천히 고개를 끄덕인다.",
    CLICK_RESULT = "클릭 %s: 감정 표현 %s, 대화 줄 %s, 반향 %d, 차단 %d.",
    SIMULATE_START = "제한 상황을 모의합니다 (약 15초). 신원 시험을 하려면 먼저 플레이어를 대상으로 지정하십시오.",
    SIMULATE_DONE = "모의 결과를 저장하고 설정을 되돌렸습니다.",
    SIMULATE_COMBAT = "전투 중에는 할 수 없습니다. 전투가 끝난 뒤 다시 시도하십시오.",
    SHEET_TITLE = "Forever RP",
    WHY = "왜?",
    BACK = "뒤로",
    IDENTITY = "인물",
    GESTURES = "몸짓",
    STATUS_RP = "역할에 몰입 중",
    STATUS_OPEN = "대화 환영",
    STATUS_HRP = "역할극 쉬는 중",
    ID_NAME = "사용할 이름 (비우면 캐릭터 이름)",
    ID_TITLE = "칭호",
    ID_LOOK = "첫인상 (아직은 나에게만 보임)",
    TONE_AUTO = "성격에 따름",
    SAVE = "저장",
    GESTURE_HINT = "직접 쓴 문장을 한 줄에 하나씩 적으십시오. 캐릭터 이름 뒤에 이어지며, 하는 말은 따옴표 안에 넣으십시오. 비우면 %s 말투의 문장을 씁니다:\n%s",
    IGNORE = "무시",
    REPLIES = "대답",
    TOKEN_ALL = "이 종류 전체",
    RESET = "초기화",
    REPLY_CURRENT = "제안: %s %s",
    REPLY_FROM_DEFAULT = "(기본값)",
    REPLY_FROM_KIND = "(종류 설정)",
    REPLY_FROM_EMOTE = "(이 감정 표현 전용)",
    REPLY_EMOTES = "제안할 게임 감정 표현 (최대 %d개):",
    REPLY_GESTURES = "제안할 몸짓:",
    REPLY_FULL = "감정 표현은 최대 %d개입니다.",
    NEW_GESTURE = "새로 만들기",
    NEW_GESTURE_NAME = "내 몸짓 %d",
    DELETE = "삭제",
    CUSTOM_HINT = "나만의 몸짓: 위에서 이름을 정하고 아래에 문장을 한 줄에 하나씩 쓰십시오. 캐릭터 이름 뒤에 이어지며, 하는 말은 따옴표 안에 넣으십시오.",
    REPLY_TO = "다음에 대한 대답으로도 제안:",
    TODAY = "오늘",
    YESTERDAY = "어제",
    DAYS_AGO = "%d일 전",
    MET_M = "%s에서 만난 적이 있는 사람입니다 (%s).",
    MET_F = "%s에서 만난 적이 있는 사람입니다 (%s).",
    COMPANION_M = "길동무입니다.",
    COMPANION_F = "길동무입니다.",
    WHY_HINT = "더는 이야기되지 않길 바라는 사실은 선택을 해제하십시오. 숨긴 사실도 성격에는 계속 반영됩니다.",
    WHY_AXES = "선 / 악 %+.2f · 질서 / 혼돈 %+.2f · 근거 %d",
    FACT_AXES = "선 %+d, 질서 %+d",
    BEFORE_INSTALL = "애드온 설치 전",
    SINCE = "%s부터",
    TOO_COMMON = "너무 흔한 일",
    TOO_EARLY = "아직 이야기하기엔 이른 일",
    NOTORIETY = "명성 %d",
    SOURCE_HK = "명예 승수 %d",
    SOURCE_DK = "불명예 승수 %d",
    OPT_CHARACTER = "내 캐릭터",
    OPT_STATUS = "상태",
    OPT_STATUS_TIP = "역할극을 쉬는 중에는 몸짓과 대답이 제안되지 않습니다. 다른 두 상태는 아직 똑같이 동작합니다.",
    OPT_TONE = "말투",
    OPT_TONE_TIP = "몸짓 문장의 분위기입니다.",
    OPT_SHEET = "캐릭터 정보",
    OPT_OPEN = "열기",
    OPT_TOOLTIPS = "툴팁",
    OPT_LEGEND = "내 툴팁에 내 전설 표시",
    OPT_MET = "다른 플레이어를 만난 곳 표시",
    JOURNAL = "일지",
    JOURNAL_DAY = "%d일째",
    JOURNAL_MORNING = "아침",
    JOURNAL_DAYTIME = "낮",
    JOURNAL_EVENING = "저녁",
    JOURNAL_NIGHT = "밤",
    JOURNAL_WRITE = "쓰기",
    JOURNAL_COPY = "복사",
    JOURNAL_COPY_HINT = "Ctrl+C를 누르면 일지 전체가 복사됩니다.",
    JOURNAL_READ = "낭독",
    JOURNAL_SAY = "말하기 (%d/%d)",
    JOURNAL_OPENS = "수첩을 펼쳐 소리 내어 읽습니다.",
    JOURNAL_BLANK = "아직 아무것도 쓰지 않았습니다.",
    JOURNAL_TITLE = "그날의 제목 (선택)",
    JOURNAL_CLICK = "클릭하면 열립니다",
    JOURNAL_SURE = "정말로?",
    JOURNAL_UNSAVED = "아직 게임에 저장되지 않음",
    JOURNAL_RELOAD = "저장 (/reload)",
    JOURNAL_ASK = "아직 게임에 저장되지 않은 일지가 있습니다. 지금 저장하시겠습니까? UI를 다시 불러옵니다.",
    JOURNAL_LATER = "나중에",
    OPT_JOURNAL_ASK = "닫을 때 저장할지 묻기",
    OPT_JOURNAL_ASK_TIP = "게임은 UI를 다시 불러오거나 접속을 종료할 때만 애드온 데이터를 저장합니다.",
    JOURNAL_DRAFT = "애드온이 쓴 초안입니다. 클릭하여 남기거나 고치거나 버리십시오.",
    JOURNAL_KEEP = "남기기",
    JOURNAL_DISCARD = "버리기",
    MOVE_SHOWN = "동작: %s",
    OPT_MOVES = "동작",
    OPT_TELLING = "몸짓 표현 방식",
    OPT_TELLING_TIP = "캐릭터는 게임의 감정 표현을 쓸 때만 움직이며, 그때마다 대화창에 게임의 문장이 나타납니다. 몸짓마다 동작 페이지에서 따로 설정할 수 있습니다.",
    TELL_FULL = "동작과 전체 문장",
    TELL_FULL_TIP = "게임의 문장 다음에 내 문장이 /e로 나옵니다.",
    TELL_WORDS = "동작과 말만",
    TELL_WORDS_TIP = "게임의 문장 다음에 하는 말만 일반 대화로 나옵니다. 하는 말이 없는 문장은 동작만 합니다.",
    TELL_TEXT = "전체 문장만, 동작 없음",
    TELL_TEXT_TIP = "내 문장만 /e로 나옵니다. 캐릭터는 움직이지 않습니다.",
    TELL_DEFAULT = "몸짓 페이지 설정: %s",
    MOVES_PICK = "캐릭터를 움직이는 게임 감정 표현입니다. 원하는 것을 선택하십시오. 여러 개면 매번 하나가 무작위로 쓰입니다.",
    MOVES_AUTO = "문장에 어울리는 동작, 없으면: %s.",
    MOVES_AUTO_OWN = "문장에 어울리는 동작이 있으면 그 동작.",
    MOVES_CHOSEN = "내 선택: %s.",
    MOVES_NONE = "동작 없음: 문장만 /e로 나옵니다.",
    OPTIONS = "설정",
    OPT_LINES = "문장",
    LEGEND = "전설",
    HIDDEN_FACT = "숨김",
    NO_GESTURE = "지금은 할 수 있는 몸짓이 없습니다. 플레이어나 우호적인 NPC를 대상으로 지정하십시오. 역할극을 쉬는 중에는 할 수 없습니다.",
    KEY_WHEEL = "몸짓 바퀴 열기",
    KEY_GESTURE = "몸짓 또는 대답 %d",
    OPT_WINDOWS = "창",
    OPT_JOURNAL_PLACE = "일지 위치",
    OPT_PLACE_HEADER = "위치",
    OPT_PLACE = "몸짓 표시 위치",
    PLACE_BAR = "행동 단축바 위",
    PLACE_BAR_TIP = "언제나 같은 자리에 있는 막대입니다. 단축바를 옮기면 따라갑니다.",
    PLACE_CHAT = "대화창 옆",
    PLACE_CHAT_TIP = "감정 표현을 읽는 곳에 같은 막대를 둡니다.",
    PLACE_TARGET = "대상 창의 버튼",
    PLACE_TARGET_TIP = "초상화 옆의 버튼 하나로 몸짓 목록을 엽니다.",
    PLACE_WHEEL = "단축키로 여는 바퀴",
    PLACE_WHEEL_TIP = "몸짓은 단축키를 눌러야 나타나며, 대답은 계속 막대에 표시됩니다. 아래에서 단축키를 지정하십시오. 그 전까지는 몸짓도 막대에 표시됩니다.",
    OPT_KEYS = "단축키",
    OPT_KEYS_TIP = "바퀴, 처음 여섯 개의 몸짓이나 대답, 캐릭터 정보, 일지에 단축키를 지정할 수 있습니다. 처음에는 지정되어 있지 않습니다.",
    OPT_SIDE = "위치",
    SIDE_LEFT = "왼쪽",
    SIDE_CENTER = "가운데",
    SIDE_RIGHT = "오른쪽",
    SIDE_TOP = "위",
    SIDE_BOTTOM = "아래",
    SIDE_PORTRAIT = "초상화 오른쪽",
    SIDE_NAME = "이름 위",
    OPT_LOOK = "모양",
    LOOK_NAMES = "아이콘과 이름",
    LOOK_ICONS = "아이콘만",
    OPT_SIZE = "크기",
    OPT_GAP = "단축바와의 간격",
    OPT_REST = "마우스를 올리지 않았을 때 불투명도",
    OPT_BACK = "어두운 배경",
    OPT_WHEEL_OPEN = "단축키 사용 방식",
    WHEEL_HOLD = "누른 채 가리키고 떼기",
    WHEEL_PRESS = "누른 뒤 클릭",
    WHEEL_MOUSE = "마우스 주위",
    WHEEL_CENTER = "화면 가운데",
    OPT_REPLIES_AT = "대답 표시 위치",
    OPT_REPLIES_AT_TIP = "감정 표현을 한 사람이 늘 대상은 아니므로 대답에는 따로 자리가 있습니다. 대상이 아닌 NPC가 말을 걸 때의 몸짓도 그곳에 표시됩니다.",
    OPT_WHEN = "표시 시점",
    OPT_PLAYERS = "플레이어를 대상으로 지정했을 때",
    OPT_NPCS = "우호적 NPC를 대상으로 지정했을 때",
    OPT_PANEL = "NPC와 대화할 때",
    OPT_BUBBLE = "감정 표현을 받았을 때 대답",
    OPT_BUBBLE_TIME = "대답 표시 시간(초)",
    OPT_GESTURE_TITLE = "몸짓 위에 이름 표시",
    OPT_WHICH = "제안할 몸짓",
    OPT_WORDS = "하는 말",
    OPT_SPEECH = "몸짓에 곁들이는 말",
    OPT_SPEECH_TIP = "자기소개에는 언제나 이름이 들어갑니다.",
    OPT_ALLUSIONS = "내 전설에 대한 언급",
    OPT_ALLUSIONS_TIP = "인사와 건배에서 언급합니다. 숨긴 사실은 언급하지 않습니다.",
    OFTEN_NEVER = "없음",
    OFTEN_FEW = "드물게",
    OFTEN_SOME = "가끔",
    OFTEN_MANY = "자주",
    OPT_ON_BAR = "대상에게 하는 몸짓에도 표시",
    OPT_FACTS = "툴팁에 표시할 사실 수",
    OPT_DRAFTS_ON = "초안 쓰기",
    OPT_PROLOGUE = "서막",
    OPT_DEATHS = "나의 죽음",
    OPT_REGIONS = "발견한 지역과 도시",
    OPT_PEOPLE = "만난 사람들",
    OPT_DEEDS = "업적, 기술, 진영",
    OPT_READ = "낭독 채널",
    SIDE_NAME_LEFT = "이름 왼쪽",
    OPT_WHICH_TIP = "상황에 맞을 때만 제안됩니다. 낯선 이에게는 자기소개, 자주 만난 이와는 재회, 여관이나 도시에서는 건배, 파티에서는 전투 몸짓입니다.",
    OPT_NEXT = "클릭하면 다음 항목으로 넘어갑니다.",
    SAVED_ALONE = "자동으로 저장됩니다.",
    NPC = "NPC",
    OPT_DRAFTS = "일지에 초안 쓰기",
    OPT_DRAFTS_TIP = "캐릭터에게 일어난 일을 옅은 잉크로 적어 둡니다. 역할극을 쉬는 중에는 적지 않습니다.",
    SOURCE_ZONES = "지나온 지역 %d곳",
}

---------------------------------------------------------------- Legend

local catalog = {}
local function tell(id, text, epithet, past) catalog[id] = { text = text, epithet = epithet, past = past } end

local cities = {
    [72] = { "스톰윈드 주민들", "스톰윈드" }, [47] = { "아이언포지의 드워프들", "아이언포지" },
    [69] = { "다르나서스의 나이트 엘프들", "다르나서스" }, [54] = { "놈리건의 노움들", "놈리건" },
    [76] = { "오그리마의 오크들", "오그리마" }, [81] = { "썬더 블러프의 타우렌들", "썬더 블러프" },
    [68] = { "언더시티의 포세이큰", "언더시티" }, [530] = { "검은창 트롤들", "검은창 부족" },
}
for id, city in pairs(cities) do
    local people, of = city[1], city[2]
    tell("city" .. id .. "_honored", people .. "은 이 사람을 반갑게 맞는다.")
    tell("city" .. id .. "_revered", people .. "은 이 사람을 믿고 일을 맡긴다.")
    tell("city" .. id .. "_exalted", people .. "은 이 사람을 한식구로 여긴다.", of .. "의 벗")
end

tell("argent_honored", "은빛 여명회는 이 사람을 믿을 만한 사람으로 안다.")
tell("argent_exalted", "은빛 여명회의 용사 가운데 하나로 꼽힌다.", "여명의 용사")
tell("cenarion_honored", "세나리온 의회의 드루이드들은 이 사람을 정중히 입에 올린다.")
tell("cenarion_exalted", "세나리온 의회는 이 사람을 야생의 수호자로 여긴다.", "야생의 수호자")
tell("timbermaw_friendly", "나무구렁 요새의 펄볼그들은 자기네 땅을 지나가도 내버려 둔다.")
tell("timbermaw_exalted", "나무구렁 요새의 펄볼그들은 이 사람을 동족처럼 맞아들인다.", "펄볼그의 벗")
tell("timbermaw_hated", "나무구렁 요새의 펄볼그들은 이 사람에게 피맺힌 원한을 품고 있다.")
tell("bloodsail_friendly", "붉은해적단은 이 사람을 한패로 친다.")
tell("bloodsail_honored", "붉은해적단에 충성을 맹세했다고들 한다.", "붉은해적단의 {형제|자매}")
tell("bootybay_hated", "무법항에서는 누구도 침을 뱉지 않고는 이름을 말하지 않는다.")
tell("bootybay_exalted", "무법항에서는 이 사람에게 외상을 내준다.")
tell("ravenholdt_honored", "라벤홀트 장원을 드나든다는 소문이 있다.")
tell("ravenholdt_exalted", "라벤홀트는 이 사람에게 숨기는 것이 없다고들 한다.", "라벤홀트의 그림자")
tell("thorium_honored", "토륨 대장조합은 솜씨를 높이 산다.")
tell("thorium_exalted", "토륨 대장조합은 이 사람을 식구로 받아들였다.", "토륨의 {형제|자매}")
tell("hydraxian_revered", "히드락시안 물의 군주들이 이 사람에게 비밀을 맡긴다고들 한다.")
tell("zandalar_honored", "잔달라 부족은 진가를 알아본다.")
tell("darkmoon_exalted", "다크문 유랑단의 단골이다.")
tell("nozdormu_honored", "청동용군단이 이 사람을 눈여겨보고 있다고들 한다.")

local fields = { alterac = { "알터랙 계곡", 730, 729 }, warsong = { "전쟁노래 협곡", 890, 889 }, arathi = { "아라시 분지", 509, 510 } }
for key, field in pairs(fields) do
    for i = 2, 3 do tell(key .. "_" .. field[i], "" .. field[1] .. "의 싸움에서 실력을 증명했다.") end
end

tell("smith_1", { "모루를 두드리는 모습을 자주 본다.", "손은 망치의 무게와 화덕의 열기를 안다." })
tell("smith_2", "손수 벼린 칼날은 한눈에 알아볼 수 있다.", "대장장이 명장")
tell("mining_1", { "손에는 광산의 흙먼지가 배어 있다.", "곡괭이를 메고 갱도에서 나오는 이 사람을 자주 본다." })
tell("mining_2", "눈을 감고도 광맥을 찾아낸다고들 한다.")
tell("herbs_1", "길가의 약초를 훤히 안다.")
tell("herbs_2", "어떤 풀도 이 사람에게는 비밀이 없다.")
tell("skinning_1", "가죽이 상하지 않게 짐승을 손질할 줄 안다.")
tell("skinning_2", "덫사냥꾼들은 칼솜씨를 두고 혀를 내두른다.")
tell("alchemy_1", "옷에서는 유황과 약병 냄새가 난다.")
tell("alchemy_2", "비약은 같은 무게의 금값에 팔린다.", "연금술사")
tell("enchanting_1", "손끝에는 아직 룬의 빛이 남아 있다.")
tell("enchanting_2", "강철에 마법을 붙들어 맬 수 있다고들 한다.")
tell("engineering_1", "늘 손에는 연장을 들고, 머릿속엔 궁리를 품고 다닌다.")
tell("engineering_2", "발명품 이야기는 가젯잔까지 퍼졌다.")
tell("leather_1", "손에서는 무두질한 가죽 냄새가 난다.")
tell("leather_2", "이 사람의 가죽 물건은 이름난 공방에도 뒤지지 않는다.")
tell("tailoring_1", "바늘을 다룰 줄 안다.")
tell("tailoring_2", "이 사람이 짠 옷감은 궁정에서도 찾는다.")
tell("cooking_1", "모닥불가에서 이 사람이 차린 음식은 누구나 반긴다.")
tell("cooking_2", "어느 여관도 이 사람의 밥상만 못하다고들 한다.")
tell("firstaid_1", { "상처를 싸맬 줄 안다.", "늘 붕대감을 지니고 다닌다." })
tell("firstaid_2", "이 사람에게 목숨을 빚진 이가 한둘이 아니다.")
tell("fishing_1", "낚싯대를 쥐고 물가에 있을 때가 많다.")
tell("fishing_2", "선술집마다 이 사람이 낚은 고기 이야기가 돈다.")

tell("hk_1", "이미 {enemy}와 칼을 맞대 보았다.")
tell("hk_2", "{enemy}와 숱하게 맞붙은 역전의 용사다.")
tell("hk_3", "이름만 들어도 {enemy} 진영이 떤다.", "{enemy}의 공포")
tell("dk_1", "죄 없는 이에게 손을 댔다고 탓하는 사람들이 있다.", nil,
    "죄 없는 이에게 한때 손을 댔다고 탓하는 사람들이 있다.")
tell("dk_2", "손에는 무고한 이의 피가 묻어 있다고들 한다.", nil,
    "한때 무고한 이의 피를 흘렸다고들 한다.")
tell("q_deeprun_rats", "깊은굴 지하철의 쥐를 몰아냈다고들 한다.", nil,
    "예전에 깊은굴 지하철의 쥐를 몰아냈다고들 한다.")
tell("q_vancleef", "밴클리프가 쓰러질 때 이 사람도 그 자리에 있었다고들 한다.", nil,
    "예전에 밴클리프가 쓰러질 때 이 사람도 그 자리에 있었다고들 한다.")

local character = {
    [1] = { [1] = "올곧고 충직한", [0] = "선하고 너그러운", [-1] = "너그럽지만 굽힐 줄 모르는" },
    [0] = { [1] = "질서를 중히 여기는", [-1] = "속을 종잡을 수 없는" },
    [-1] = { [1] = "차갑고 가차 없는", [0] = "양심의 가책을 모르는", [-1] = "법도 도리도 없는 위험한" },
}

local P, V = {}, {}

-- "joy", taken up by merry acts and manners and by words for the fallen: never both in one line.

---------------------------------------------------------------- 거친 말투: 반말

P.rustre = {
acts = {
    { "{cible}에게 손가락 두 개로 까딱 인사한다", nil, "present", "main myeo" },
    { "{cible} 쪽으로 고개를 까딱한다", nil, nil, "tete myeo" },
    { "{cible}에게 턱짓으로 알은체한다", nil, nil, "tete myeo" },
    { "{cible}에게 투박하게 인사를 웅얼거린다", nil, nil, "voix", mute = true },
    { "{cible}에게 짧은 고갯짓으로 인사를 대신한다", nil, "moimort", "tete myeo", mute = true },
    { "{cible} 앞에 멈춰 선다", nil, "monte", "corps", weak = true },
    { "{cible} 앞을 떡하니 막아선다", nil, "monte pnj", "corps", weak = true },
    { "{cible} 곁에서 걸음을 늦춘다", nil, "auberge monte pnj", "corps myeo", weak = true },
    { "{cible}의 어깨를 툭 친다", "connu", "monte trophaut", "main contact mine yeux tap" },
    { "{cible}에게 손을 번쩍 들어 보인다", nil, "present", "main mine geste pace myeo" },
    { "손을 옷에 쓱 닦고 {cible}에게 내민다", nil, "monte pnj", "main contact myeo" },
    { "{cible}(을/를) 위아래로 훑어본다", "inconnu", "pnj", "yeux myeo", weak = true },
    { "안장 위에서 {cible}에게 고개를 까딱한다", "monte", nil, "tete myeo", w = 2 },
    { "탁자를 두드려 {cible}(을/를) 부른다", "auberge", "monte pnj", "main myeo", w = 2 },
    { "{cible}의 계산대에 팔꿈치를 걸친다", "comptoir", "monte moipetit", "corps main", weak = true, w = 2 },
    { "{cible} 곁에서 일손이 비기를 기다린다", "forgeron", "monte", "yeux myeo", weak = true, w = 2 },
    { "{cible}에게 주먹을 들어 보이고 씩 웃는다", "ami", nil, "main mine joy myeo", w = 2 },
    { "한 손을 허리에 얹고 {cible}(을/를) 쳐다본다", nil, nil, "main yeux myeo", weak = true },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠깐 뜸을 들이고", nil, nil, "myeo" },
    { "안장에 앉은 채", "monte", nil, "corps myeo" },
    { "그러고는 스스럼없이 말한다", nil, nil, "voix", voiced = true },
    { "그러고는 편하게 말한다", nil, nil, "voix", voiced = true },
},
speech = {
    { "어이, 잘 지내냐?", nil, "inconnu" }, { "살아 있었냐.", "connu", "pnj mort" },
    { "낯선 얼굴인데. 어디서 왔어?", "inconnu", "pnj" }, { "길 잃었냐? 그런 얼굴인데.", "inconnu dehors", "pnj" },
    { "거기 멀뚱히 서서 뭐 해?", nil, "pnj" }, { "얼굴 좋아졌네.", "connu", "pnj mort" }, { "또 보네. 질긴 인연이야.", "connu" },
    { "별일 없지? 있으면 말하고.", "connu" }, { "왔구나! 앉아, 앉아.", "ami auberge", "pnj", nil, w = 2 },
    { "네 얼굴 보니 살 것 같다.", "ami", "moimort" }, { "요즘 어디를 싸돌아다녔냐?", "connu", "pnj" },
    { "몸조심해. 여긴 만만한 데가 아니야.", "sombre", nil, nil, w = 2 }, { "춥다. 얼어 죽겠네.", "froid", "moimort", "froid", w = 2 },
    { "덥다. 목이 바짝 타는군.", "chaud", "moimort", "chaud", w = 2 }, 
    { "일찍도 일어났네.", "matin", "pnj" }, { "하루도 다 갔군. 한잔해야지.", "soir", "pnj nuit", w = 2 },
    { "별 용건은 없어. 그냥 인사나 하려고." }, { "뭐 필요한 거 있으면 말해.", nil, "pnj" }, { "오늘 일진은 좀 어떠냐?", nil, "nuit inconnu" },
 { "목 아프다. 좀 앉아라.", "grand moipetit", "pnj monte", nil, w = 2 },
    { "드워프끼리는 말이 통하지. 안 그래?", "nain moinain", nil, nil, w = 2 }, { "노움이냐? 발밑 조심해야겠군.", "gnome inconnu", "moignome pnj", w = 2 },

    { "마법사냐? 나한테 주문 걸지 마.", "mage", "pnj", nil, w = 2 }, { "악마는 저만치 떼어 놔.", "demoniste", "pnj", nil, w = 2 },
    { "네 짐승, 사람은 안 물지?", "chasseur", "pnj", w = 2 },
    { "갑옷 한번 묵직해 보이네.", "maille", "pnj" }, { "다치면 너부터 찾으면 되겠네.", "soigneur", "pnj", nil, w = 2 },
    { "풋내기 티가 나는데. 조심해라.", "jeune", "pnj", nil, w = 2 }, { "보통내기가 아닌데. 제법 하겠어.", "aguerri", "pnj", nil, w = 2 },
    { "한 식구끼리 모른 척하기 없기다.", "guilde", nil, nil, w = 2 },
    { "나 {moi}(이)야. 잘 부탁해.", "present" }, { "{moi}(이라/라)고 불러. 그게 편해.", "present" }, { "난 {moi}. 긴말은 안 해.", "present" },
    { "{moi}(이)다. 네 이름은?", "present", "pnj" }, { "난 {moi}(이)야. 반갑다.", "present" },
    { "일은 할 만해?", "pnj" }, { "뭐 새로운 소식 없어?", "pnj" }, { "잠깐 시간 좀 내 봐.", "pnj" }, { "나 왔다. 안 반갑냐?", "pnj bienvu", nil, nil, w = 2 },
    { "하던 일 마저 해. 안 급하니까.", "pnj" }, { "여긴 올 때마다 그대로네.", "pnj bienvu" }, { "뭐 좀 물어봐도 되지?", "pnj" },
    { "거 참, 바빠 보이네.", "pnj" }, { "수고가 많다.", "pnj" },
    { "맥주 한 잔. 거품은 빼고.", "aubergiste", nil, nil, w = 2 }, { "빈방 있어? 눈 좀 붙이게.", "aubergiste", nil, nil, w = 2 },
    { "연장 좀 봐 줘. 영 무뎌졌어.", "forgeron", w = 2 },
    { "뭐 수상한 놈 못 봤어?", "garde", nil, nil, w = 2 }, { "내 짐승 좀 맡아 줘. 살살 다루고.", "ecurie", nil, nil, w = 2 },
    { "한 수 가르쳐 줘. 몸은 튼튼하니까.", "maitre", nil, nil, w = 2 }, { "입질은 좀 있어?", "pecheur", nil, nil, w = 2 },
    { "내 돈 잘 있지?", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "{cible}(을/를) 와락 끌어안는다", nil, "monte trophaut", "main contact pace" }, { "어깨로 {cible}(을/를) 툭 밀친다", nil, "monte trophaut petit", "corps contact yeux tap myeo", weak = true },
    { "{cible}의 등을 철썩 친다", nil, "monte trophaut", "main contact yeux" }, { "{cible}(을/를) 알아보고 반색한다", nil, nil, "voix yeux myeo", mute = true },
    { "두 팔을 벌리고 {cible}에게 다가간다", nil, "monte", "corps main myeo" }, { "{cible}(을/를) 알아보고 고개를 끄덕인다", nil, nil, "tete yeux myeo", weak = true },
    { "{cible}에게 이리 오라고 손짓한다", nil, nil, "main myeo", weak = true }, { "{cible}의 손을 으스러져라 움켜쥔다", nil, "monte", "main contact" },
    { "{cible}에게 의자를 끌어다 준다", "auberge", "monte", "main myeo", w = 2 }, { "{cible}(을/를) 보고 고삐를 잡아당긴다", "monte", nil, "corps main myeo", weak = true, w = 2 },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠깐 멈칫했다가", nil, nil, "corps pace myeo" },
},
speech = {
    { "돌아왔구나!" }, { "왜 이제 와?" }, { "걱정했잖아." }, { "그 얼굴 다시 보니 좋네." },
    { "드디어 납셨군." }, { "돌아올 줄 알았어. 내기라도 걸 걸 그랬네." }, { "너 없으니 심심해 죽는 줄 알았다." }, { "우리 어디까지 얘기했더라?" },
 { "앉아. 얘기 좀 하자.", "auberge", "monte", w = 2 },
 { "너 더 컸냐? 목 아프다.", "grand moipetit", nil, nil, w = 2 },
    { "네 악마가 아직 널 안 잡아먹었냐?", "demoniste", nil, nil, w = 2 }, { "그 짐승 놈은 잘 있고?", "chasseur", nil, nil, w = 2 },
 { "일족에서 네 안부를 묻더라.", "nain moinain", nil, nil, w = 2 },
    { "이리 와. 들려줄 얘기가 있어." }, { "네 허풍이 그립더라." }, { "그동안 어딜 쏘다녔어?" }, { "얼굴은 그대로네." },
    { "둘 다 참 멀리도 돌아왔네." }, { "같이 투덜댈 녀석이 없었어." }, { "네가 그리 쉽게 사라질 녀석은 아니지." },
    { "네 자리는 비워 뒀다.", "auberge" },
} },
toast = {
acts = {
    { "{cible}(와/과) 잔을 쾅 부딪친다", nil, "monte", "main chope joy" }, { "{cible} 쪽으로 술잔을 번쩍 든다", nil, nil, "main chope pace myeo" },
    { "{cible} 앞으로 술잔을 쭉 밀어 준다", "auberge", "monte", "main chope myeo", w = 2 }, { "{cible}(와/과) 잔을 맞부딪친다", nil, nil, "main chope" },
    { "{cible}의 건강을 빌고 잔을 비운다", nil, "mort", "main chope voix bu myeo", mute = true }, { "{cible}에게 잔을 들어 보이고 비운 뒤 거하게 트림한다", nil, "moimort", "main chope voix mine myeo", mute = true }, { "{cible}의 잔을 채우고 건배를 청한다", nil, "monte", "main chope myeo" },
    { "{cible}에게 술주머니를 건넨다", nil, "auberge", "main chope" }, { "{cible}(을/를) 위해 잔으로 탁자를 두드린다", "auberge", "monte", "main chope myeo" },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠깐 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "건배!" }, { "마셔. 속이 확 풀릴 거다.", nil, "chaud" }, { "남기지 말고 쭉!" }, { "우리 뼈다귀가 버티는 그날까지!" },
    { "목이 따끔하면 좋은 술이야." }, { "마시고 나서 얘기해." }, { "다음 잔은 네가 사라." }, { "싸움판에서 살아 돌아온 놈들을 위하여!" },
    { "목마른 얼굴이네. 받아." }, { "천천히 마셔. 아직 풋내기잖아.", "jeune" }, { "술 마실 줄 아는 녀석이 왔군.", "nain", w = 2 },
    { "엘프가 맥주를 얼마나 버티나 보자.", "elfe", "moielfe", w = 2 }, { "잔이 너보다 크다, 야.", "gnome", "moipetit", nil, w = 2 },
    { "내 잔에 마법은 걸지 마.", "mage", nil, nil, w = 2 }, { "추위엔 이게 최고지.", "froid", nil, "froid", w = 2 },
    { "이 더위에 마다할 수 있나.", "chaud", nil, "chaud", w = 2 }, { "마지막 잔이다. 아니, 끝에서 두 번째.", "nuit" }, { "우리 깃발을 위하여!", "guilde", nil, nil, w = 2 },
    { "네 건강에 한 잔, 내 건강에 한 잔.", nil, "mort moimort" }, { "비워. 또 따르게." }, 
    { "이 집 술통을 위하여!", "auberge" }, { "내일 일은 내일 걱정하자고." }, { "목구멍 마를 날 없기를!" },
    { "한 잔은 목 축이고 한 잔은 즐기고." }, { "뭘 봐. 잔이나 들어." }, { "먼저 뻗는 놈이 지는 거다.", "auberge" },
    { "안 마시면 내가 마신다." }, { "목숨 붙어 있는 동안 마시자.", nil, "mort moimort" },
} },
battle = {
acts = {
    { "{cible} 옆에서 손마디를 우두둑 꺾는다", nil, nil, "main yeux myeo" }, { "팔꿈치로 {cible}(을/를) 쿡 찌른다", nil, "monte trophaut", "corps contact myeo", weak = true },
 { "{cible} 앞을 지키고 서서 무기를 움켜쥔다", nil, "monte", "main corps myeo" },
    { "{cible}에게 뒤에 있으라고 손짓한다", nil, "aguerri", "main myeo" }, { "{cible}에게 턱짓으로 적을 가리킨다", nil, nil, "tete myeo" },
    { "이를 악물고 {cible}에게 고개를 끄덕인다", nil, nil, "mine tete myeo" }, { "{cible}의 주먹에 주먹을 맞부딪친다", nil, "monte trophaut", "main contact" },
},
manners = {
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠깐 뜸을 들이고", nil, nil, "myeo" },
    { "서두르지 않고", nil, nil, "pace myeo" },
},
speech = {
    { "본때를 보여 주자!" }, { "겁나면 뒤에 붙어.", nil, "aguerri guerrier" }, { "일단 패고 얘기는 나중에." },
    { "내 뒤는 네가 봐라." }, { "내가 자빠지면 일으켜 줘." }, { "준비됐냐? 난 됐다." }, { "자, 빨리 끝내자." }, { "한바탕하겠구만." },
    { "더 험한 꼴도 봤어." }, { "마법이나 날려. 나머진 내가 해.", "mage", nil, nil, w = 2 }, { "일 꼬이면 나 살려야 한다, 알지?", "soigneur", nil, nil, w = 2 },
    { "너랑 나, 앞장선다.", "guerrier", nil, nil, w = 2 }, { "네 짐승이랑 내가 먼저 간다.", "chasseur", nil, nil, w = 2 }, { "내가 시선 끌 테니 뒤를 찔러.", "voleur", nil, nil, w = 2 },
    { "네 악마가 날 물지 않게 해.", "demoniste", nil, nil, w = 2 }, { "잘 보고 배워.", "jeune", nil, nil, w = 2 },
    { "네가 앞서라. 솜씨 좀 보자.", "aguerri", nil, nil, w = 2 }, { "무릎을 노려. 네 키에 딱이야.", "gnome", "moipetit", nil, w = 2 }, { "놈들 무릎은 내가 맡는다.", "moipetit" },
    { "숨 아껴. 소리는 나중에 질러.", nil, "mort" }, { "옆으로 비켜. 내가 크게 휘두를 거니까." }, { "들어가서, 패고, 나온다." }, { "주먹이 근질거리는데." },
    { "내가 뛰면 너도 뛰어." }, { "내 뒤에 숨어. 자리는 널찍하다.", nil, "petit moipetit" }, { "자리 좀 넓게 비워." }, { "걱정 마. 작전은 있어. 그냥 패는 거야." },
    { "피 튀기게 생겼군." },
} },
victory = {
acts = {
    { "{cible}의 등을 탕탕 두드린다", nil, "monte trophaut", "main contact yeux joy" }, { "주먹을 치켜들고 {cible}(을/를) 쳐다본다", nil, nil, "main yeux joy myeo", weak = true },
    { "{cible}에게 엄지를 척 세워 보인다", nil, nil, "main joy geste" }, { "가쁜 숨 사이로 {cible}에게 씩 웃는다", nil, "moimort", "mine voix joy myeo", weak = true },
    { "무기를 거두고 {cible}에게 고개를 끄덕인다", nil, nil, "main tete myeo" }, { "{cible}의 손바닥을 짝 소리 나게 친다", nil, "monte trophaut", "main contact joy" },
    { "털썩 주저앉아 {cible}에게 손을 흔든다", nil, "monte", "corps main joy myeo" }, { "{cible}에게 물주머니를 휙 던진다", nil, nil, "main chope joy" },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠깐 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "해치웠다!" }, { "살아 있으면 됐어.", nil, "mort moimort" }, { "별것도 아니었네." }, { "한 판 더?" },
    { "잘 싸우더라. 진짜로." }, { "이 맛에 싸우지." }, { "다리가 후들거리네. 비밀이다." }, { "네 덕에 안 뻗었다고 치자." }, { "이제 술이나 마시러 가자." },
    { "아까 그 한 방, 쓸 만했어." }, { "멀쩡하냐? 어디 보자." }, { "땀 좀 뺐네.", nil, "moimort" },
    { "네가 뒤에 있으니 맘 놓고 팼다.", "soigneur", nil, nil, w = 2 }, { "마법 솜씨 제법이던데.", "mage", nil, nil, w = 2 },
    { "네 짐승한테 고기 좀 줘라.", "chasseur", nil, nil, w = 2 }, { "한몫 제대로 하던데.", "guerrier", w = 2 },
 { "너 같은 녀석 옆이라 편하더라.", "aguerri" },
    { "우리 패거리, 쓸 만하지?", "guilde", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "{cible}에게 고개를 크게 끄덕인다", nil, nil, "tete", weak = true }, { "{cible}의 어깨를 두어 번 두드린다", nil, "monte trophaut pnj", "main contact myeo", weak = true },
    { "가슴을 짚고 {cible}에게 고마움을 전한다", nil, nil, "main myeo" }, { "{cible}에게 고맙다는 손짓을 해 보인다", nil, nil, "main geste myeo" },
    { "{cible}에게 투박하게 고개를 숙인다", nil, "monte", "tete corps" }, { "{cible}에게 술 한 잔을 사겠다고 손짓한다", nil, nil, "main chope myeo" },
    { "{cible}(을/를) 앞에 두고 뒷머리를 긁적인다", nil, nil, "main yeux myeo", weak = true }, { "{cible}에게 두 손가락으로 경례한다", nil, nil, "main myeo", weak = true },
},
manners = {
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠깐 뜸을 들이고", nil, nil, "myeo" },
    { "멋쩍은 듯", nil, nil, "mine myeo" },
},
speech = {
    { "고맙다." }, { "신세 졌다." }, { "이 빚은 갚는다." }, { "너, 괜찮은 녀석이네." }, { "말로 하긴 쑥스럽지만, 고맙다." },
    { "덕분에 살았다.", nil, "moimort" }, { "이 일은 안 잊으마." }, { "다음엔 내가 도와주지." }, { "빈말 아니야. 진짜 고맙다." }, { "이 은혜, 술로 갚지." },
    { "네가 아니었으면 골치 아팠어." }, { "나 원래 이런 말 안 해. 고맙다." }, { "필요하면 불러. 당장 간다." },
    { "수고했다. 거스름돈은 가져.", "marchand" }, { "솜씨 하나는 알아줘야 해.", "forgeron" }, { "잘 먹고 잘 쉬었다.", "aubergiste" },
    { "배운 건 안 까먹으마.", "maitre" }, { "수고해. 여긴 네가 있어 든든하다.", "garde" },
    { "치유하는 손은 늘 고맙지.", "soigneur", nil, nil, w = 2 }, { "한 식구 좋다는 게 뭐냐.", "guilde" },
} },
farewell = {
acts = {
    { "{cible}에게 손을 휘휘 젓고 자리를 뜬다", nil, "pnj monte", "main depart myeo", mute = true }, { "돌아선 채 {cible}에게 손만 흔들며 떠난다", nil, "monte", "main depart myeo", mute = true },
    { "{cible}에게 턱짓하고 길을 나선다", nil, "auberge", "tete depart myeo", mute = true }, { "{cible}의 어깨를 툭 친다", nil, "monte trophaut pnj", "main contact yeux tap", weak = true },
    { "{cible}에게 고개를 까딱한다", nil, nil, "tete", weak = true }, { "짐을 둘러메고 {cible}(을/를) 돌아본다", nil, "monte", "corps yeux main myeo", weak = true },
    { "{cible}에게 손가락 두 개로 인사를 던진다", nil, nil, "main myeo", weak = true }, { "{cible}의 손을 꽉 잡았다 놓는다", nil, "monte pnj", "main contact myeo" },
    { "고삐를 고쳐 쥐고 {cible}(을/를) 돌아본다", "monte", nil, "main yeux myeo", weak = true, w = 2 },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠깐 멈칫했다가", nil, nil, "corps pace myeo" },
},
speech = {
    { "간다." }, { "다음에 보자." }, { "이만 가 본다." }, { "또 들를게.", "pnj" }, { "잘 있어라." }, { "난 이만 간다." }, { "죽지 마라.", nil, "mort pnj" }, { "또 보자고." }, { "몸조심해. 진담이야." }, { "길에서 자빠지지 말고.", nil, "pnj" },
    { "살아서 봐.", nil, "mort moimort pnj" }, { "난 이만. 할 일이 있어." }, { "다음에 한잔해." }, { "나 간다. 더 있다간 정들겠다." },
    { "너무 오래 안 보이면 찾으러 간다.", "ami", "pnj" }, { "잘 있어라. 가게 털리지 말고.", "marchand" }, { "불씨 꺼뜨리지 마.", "forgeron" },
    { "내 침대 남 주지 마.", "aubergiste", nil, nil, w = 2 }, { "졸지 말고 잘 지켜.", "garde" }, { "어두우니 발밑 봐.", "nuit dehors" },
    { "감기 걸리지 마.", "froid", "mort" }, { "그늘로 다녀.", "chaud", "pnj nuit soir" }, { "네 뿔이 안 걸리게 고개 숙여.", "tauren auberge", nil, nil, w = 2 },
} },
} }

---------------------------------------------------------------- 품위 있는 말투: 하십시오체

P.noble = {
acts = {
    { "{cible}에게 정중히 고개를 숙인다", nil, nil, "tete corps" },
    { "가슴에 손을 얹고 {cible}에게 예를 표한다", nil, nil, "main corps myeo" },
    { "{cible}에게 허리를 굽혀 절한다", nil, "monte", "corps bow" },
    { "{cible}에게 손을 들어 인사한다", nil, nil, "main myeo" },
    { "{cible} 앞에서 자세를 바로 한다", nil, "monte", "corps myeo", weak = true },
    { "{cible}에게 길을 비켜 주고 목례한다", nil, "monte", "corps tete yeux myeo" },
    { "{cible}에게 눈인사를 건넨다", nil, nil, "yeux" },
    { "{cible}에게 나직이 축복의 말을 읊조린다", nil, nil, "voix", mute = true },
    { "{cible}(을/를) 향해 천천히 돌아선다", nil, "monte", "corps pace myeo", weak = true },
    { "{cible}에게 다가가 걸음을 멈춘다", nil, "monte", "corps", weak = true },
    { "{cible}에게 손을 내밀어 악수를 청한다", nil, "monte trophaut pnj", "main contact myeo" },
    { "한 걸음 물러서서 {cible}에게 예를 갖춘다", nil, "monte", "corps myeo" },
    { "안장 위에서 {cible}에게 정중히 목례한다", "monte", nil, "tete myeo", w = 2 },
    { "자리에서 일어나 {cible}(을/를) 맞이한다", "auberge", "monte pnj", "corps myeo", w = 2 },
    { "{cible}의 일이 끝나기를 잠자코 기다린다", "comptoir", "monte", "yeux", weak = true, w = 2 },
    { "{cible}에게 투구를 벗는 시늉으로 인사한다", "moipaladin", nil, "main tete myeo", w = 2 },
    { "눈높이를 맞추려 {cible} 앞에 몸을 낮춘다", "petit", "moipetit monte", "corps yeux myeo", weak = true, w = 2 },
},
manners = {
    { "차분하게", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "서두르지 않고", nil, nil, "pace myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
    { "그러고는 차분한 목소리로 말한다", nil, nil, "voix", voiced = true, quiet = true },
    { "정중하게 묻는다", nil, nil, "voix", voiced = true, asks = true },
},
speech = {
    { "{salutation}입니다.", nil, "present" }, { "{salutation}입니다. 방해가 되지 않았으면 합니다." }, { "길에서 뵙게 되니 반갑습니다.", "dehors", "pnj" },
    { "제가 도울 일이 있겠습니까?", "inconnu", "pnj" }, { "길을 찾고 계신 듯합니다.", "inconnu dehors", "pnj" }, { "뵙게 되어 영광입니다.", "inconnu", "pnj" },
    { "다시 뵈니 반갑습니다.", "connu" }, { "그간 평안하셨습니까?", "connu" }, { "그대를 다시 보니 마음이 놓입니다.", "ami" },
    { "귀한 벗을 여기서 만났습니다.", "ami" }, { "앉으시지요. 긴 이야기를 듣고 싶습니다.", "ami auberge", "pnj", nil, w = 2 },
    { "한 지붕 아래에서 만난 것도 인연입니다.", "auberge", "pnj", nil, w = 2 }, { "이 도성에서 뵙다니 뜻밖입니다.", "ville connu", "pnj", nil, w = 2 },
    { "이 땅에서는 부디 경계를 늦추지 마십시오.", "sombre", nil, nil, w = 2 }, { "날이 찹니다. 몸을 살피십시오.", "froid", "mort", "froid", w = 2 },
    { "볕이 뜨겁습니다. 물을 아끼지 마십시오.", "chaud", "nuit mort soir", "chaud", w = 2 }, { "밤이 깊었는데, 별일 없으십니까?", "nuit dehors", "pnj", nil, w = 2 },
    { "이 아침이 그대에게 상서롭기를.", "matin", "pnj" }, { "오늘 하루도 고단하셨겠습니다.", "soir", "nuit" },
    { "잠시 인사 올리겠습니다." }, { "인사를 나눌 수 있어 기쁩니다.", nil, "pnj connu ami" }, { "별고 없으셨습니까?", nil, "inconnu" },
    { "성함을 여쭈어도 되겠습니까?", "inconnu", "pnj" }, { "굳센 드워프를 뵙게 되어 든든합니다.", "nain", "moinain pnj", w = 2 },
    { "노움의 지혜는 익히 들었습니다.", "gnome", "moignome pnj", nil, w = 2 }, { "그대 일족의 오랜 지혜에 경의를 표합니다.", "elfe", "moielfe pnj", nil, w = 2 },
    { "대지를 섬기는 일족께 경의를 표합니다.", "tauren", "moitauren pnj", nil, w = 2 }, { "동족을 만나니 마음이 든든합니다.", "memepeuple", "pnj", nil, w = 2 },
    { "빛의 가호가 그대 곁에 머물기를.", "paladin", "pnj", nil, w = 2 }, { "그대의 학식을 한번 청해 듣고 싶습니다.", "mage", "pnj", w = 2 },
    { "자연의 벗을 뵙게 되었습니다.", "druide", "pnj", nil, w = 2 }, { "갑주가 참으로 믿음직합니다.", "maille", "pnj" },
    { "치유사께서 곁에 계시니 든든합니다.", "soigneur", "pnj", w = 2 }, { "젊은 분을 뵈니 앞날이 기대됩니다.", "jeune", "pnj mort", w = 2 },
    { "많은 싸움을 겪으신 분 같으십니다.", "aguerri", "pnj", nil, w = 2 }, { "같은 깃발 아래 뵙게 되어 기쁩니다.", "guilde", nil, nil, w = 2 },
    { "저는 {moi}(이라/라) 합니다.", "present" }, { "{moi}(이라/라) 불러 주십시오.", "present" }, { "인사드립니다. 저는 {moi}입니다.", "present" },
    { "{moi}입니다. 뵙게 되어 기쁩니다.", "present" }, { "제 이름은 {moi}입니다. 기억해 주신다면 영광이겠습니다.", "present" }, { "{moi}(이라/라) 합니다. 성함을 여쭈어도 되겠습니까?", "present inconnu" },
    { "그대의 일에 번영이 있기를 빕니다.", "pnj" }, { "잠시 말씀을 여쭈어도 되겠습니까?", "pnj" }, { "바쁘신 중에 실례하겠습니다.", "pnj" },
    { "변함없이 맞아 주시니 고맙습니다.", "pnj bienvu", nil, nil, w = 2 }, { "이곳의 소식을 들려주시겠습니까?", "pnj" }, { "수고가 많으십니다.", "pnj" },
    { "늘 애쓰시는 것을 알고 있습니다.", "pnj bienvu" }, { "시간이 허락하신다면 도움을 청하고 싶습니다.", "pnj" },
    { "방 하나와 따뜻한 식사를 청할 수 있겠습니까?", "aubergiste", nil, nil, w = 2 }, { "제 무구를 한번 살펴 주시겠습니까?", "forgeron", nil, nil, w = 2 },
    { "물건을 좀 둘러봐도 되겠습니까?", "marchand", nil, nil, w = 2 }, { "그대의 파수에 감사드립니다.", "garde", nil, nil, w = 2 },
    { "제 탈것을 부탁드려도 되겠습니까?", "ecurie", nil, nil, w = 2 }, { "부디 가르침을 청합니다.", "maitre", nil, nil, w = 2 },
    { "오늘 입질은 어떻습니까?", "pecheur", "nuit", w = 2 }, { "맡겨 둔 것을 살펴보고 싶습니다.", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "{cible}(을/를) 따뜻이 끌어안는다", nil, "monte trophaut", "main contact myeo" }, { "두 손으로 {cible}의 손을 감싸 쥔다", nil, "monte", "main contact myeo" },
    { "{cible}에게 환한 얼굴로 다가간다", nil, "monte", "corps mine joy myeo" }, { "가슴에 손을 얹고 {cible}(을/를) 반긴다", nil, nil, "main corps myeo" },
    { "{cible}의 어깨에 손을 얹는다", nil, "monte trophaut", "main contact", weak = true }, { "{cible}(을/를) 알아보고 걸음을 멈춘다", nil, "monte", "corps yeux myeo", weak = true },
    { "{cible}에게 깊이 고개를 숙인다", nil, nil, "tete corps" }, { "{cible}에게 곁의 자리를 권한다", "auberge", "monte", "main", weak = true, w = 2 },
    { "안장에서 {cible}에게 몸을 기울인다", "monte", nil, "corps myeo", w = 2 },
},
manners = {
    { "차분하게", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "무사히 돌아오셔서 다행입니다." }, { "그간 그대를 염려하였습니다." }, { "다시 뵐 날을 기다렸습니다." }, { "이렇게 건강하신 모습을 뵈니 좋습니다.", nil, "mort" },
    { "그동안 어찌 지내셨습니까?" }, { "오랜 벗만 한 것이 없습니다." }, { "그대의 이야기가 그리웠습니다." }, { "얼굴빛이 좋아 보이십니다.", nil, "mort" },
    { "우리의 인연이 다시 이어졌습니다." }, { "하시던 일은 잘되셨습니까?" }, { "곁이 한결 든든해졌습니다." }, { "여전하신 모습이 반갑습니다." },
    { "언제 오시나 하였습니다." }, { "먼 길을 돌아 다시 만났습니다." }, { "그대의 자리는 늘 남겨 두었습니다.", "auberge" },
    { "한 잔 나누며 회포를 푸시지요.", "auberge", nil, nil, w = 2 }, { "그 짐승도 여전히 그대를 잘 따릅니까?", "chasseur", nil, nil, w = 2 },
} },
toast = {
acts = {
    { "{cible}에게 잔을 높이 들어 보인다", nil, nil, "main chope geste myeo" }, { "{cible}(와/과) 가볍게 잔을 맞댄다", nil, "monte", "main chope" },
    { "자리에서 일어나 {cible}(을/를) 위해 잔을 든다", "auberge", "monte", "corps main chope myeo", w = 2 }, { "{cible}(을/를) 향해 잔을 기울인다", nil, nil, "main chope myeo" },
    { "{cible}의 빈 잔을 손수 채워 준다", nil, "monte", "main chope" }, { "{cible}의 안녕을 빌고 잔을 비운다", nil, nil, "main chope voix myeo", mute = true },
    { "{cible}에게 말없이 잔을 건넨다", nil, nil, "main chope hush myeo", mute = true }, { "가슴에 손을 얹고 {cible}(을/를) 향해 잔을 든다", nil, nil, "main chope corps myeo" },
},
manners = {
    { "차분하게", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "그대의 건강을 위하여.", nil, "mort" }, { "우리의 우정이 오래가기를.", nil, "inconnu" }, { "이 잔에 평안을 담아 올립니다." },
    { "가는 길마다 행운이 함께하기를.", nil, "pnj" }, { "용기 있는 이들을 위하여." }, { "오늘의 만남을 위하여 건배하시지요.", nil, "nuit" }, { "고향에서 기다리는 이들을 위하여." },
    { "부디 한 잔 받아 주십시오." }, { "함께 잔을 드시지요." }, { "오늘의 인연에 건배하시지요." }, { "내일도 이렇게 잔을 나눌 수 있기를." }, { "지켜 낸 모든 것을 위하여." }, { "그대의 앞날에 영광이 있기를." },
    { "신의를 아는 벗에게 바칩니다.", nil, "inconnu" }, { "우리 깃발의 명예를 위하여.", "guilde", nil, nil, w = 2 },
    { "몸을 녹이시라고 한 잔 올립니다.", "froid", "mort", "froid", w = 2 }, { "목을 축이십시오. 볕이 모집니다.", "chaud", "nuit mort soir", "chaud", w = 2 },
    { "밤이 다하기 전에 한 잔 더 나눕시다.", "nuit" }, { "이 집의 화덕이 꺼지지 않기를.", "auberge" },
} },
battle = {
acts = {
    { "{cible}에게 무기를 들어 예를 표한다", nil, nil, "main myeo" }, { "{cible} 앞에 나서서 무기를 고쳐 쥔다", nil, "monte aguerri", "main corps myeo" },
    { "{cible}에게 결연히 고개를 끄덕인다", nil, nil, "tete myeo" }, { "주먹을 가슴에 대고 {cible}(을/를) 바라본다", nil, nil, "main yeux myeo", weak = true },
    { "{cible}의 어깨를 굳게 잡는다", nil, "monte trophaut", "main contact", weak = true }, { "{cible} 곁에 나란히 선다", nil, "monte", "corps", weak = true },
    { "{cible}(을/를) 위해 짧은 기도를 올린다", nil, nil, "voix myeo", mute = true }, { "{cible}에게 손을 들어 때가 됐음을 알린다", nil, nil, "main myeo" },
},
manners = {
    { "차분하게", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "물러서지 맙시다." }, { "그대의 등은 제가 지키겠습니다.", nil, "petit" }, { "함께 싸우게 되어 영광입니다." }, { "함께 나아갑시다." },
    { "하늘이 우리를 지켜보기를." }, { "준비가 되셨습니까?" }, { "제가 앞장서겠습니다.", nil, "aguerri" }, { "명예롭게 싸웁시다." },
    { "무모한 걸음은 삼가 주십시오." }, { "반드시 함께 돌아옵시다." }, { "그대를 믿겠습니다." }, { "지켜야 할 이들을 잊지 맙시다." },
    { "때가 되었습니다." }, { "제 뒤에 서십시오.", nil, "aguerri petit" }, { "치유의 손길을 부탁드립니다.", "soigneur", nil, nil, w = 2 },
    { "그대의 주문에 뒤를 맡기겠습니다.", "mage", nil, nil, w = 2 }, { "나란히 서서 막읍시다.", "guerrier", nil, nil, w = 2 },
    { "배운 대로만 하시면 됩니다.", "jeune", nil, nil, w = 2 }, { "그대의 지휘를 따르겠습니다.", "aguerri", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "가슴에 손을 얹고 {cible}에게 경의를 표한다", nil, nil, "main corps myeo" }, { "무기를 내리고 {cible}에게 목례한다", nil, nil, "main tete myeo" },
    { "{cible}의 손을 굳게 맞잡는다", nil, "monte trophaut", "main contact" }, { "하늘을 우러른 뒤 {cible}(을/를) 돌아본다", "dehors", nil, "tete yeux myeo", weak = true },
    { "{cible}에게 존경의 눈길을 보낸다", nil, nil, "yeux", weak = true }, { "다친 데는 없는지 {cible}의 안색을 살핀다", nil, "mort", "yeux", mute = true },
    { "{cible}에게 정중히 물병을 내민다", nil, nil, "main chope", weak = true }, { "{cible}(을/를) 향해 무기를 들어 올린다", nil, nil, "main myeo" },
},
manners = {
    { "차분하게", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "훌륭히 싸우셨습니다." }, { "무사하셔서 다행입니다." }, { "그대와 함께라 든든했습니다." }, { "오늘의 승리를 잊지 않겠습니다.", nil, "nuit" },
 { "다치신 데는 없습니까?" }, { "그대의 용기에 감탄했습니다." }, { "하늘이 살펴 주신 덕분입니다." },
    { "잠시 쉬었다 가시지요." }, { "제 평생 기억할 싸움입니다.", nil, "moimort" }, { "함께 이룬 일입니다." }, { "한고비 넘겼습니다." },
    { "그대의 솜씨는 참으로 매섭습니다.", "guerrier", nil, nil, w = 2 }, { "치유의 손길이 곁에 있어 든든했습니다.", "soigneur", nil, nil, w = 2 },
    { "주문 솜씨가 놀라웠습니다.", "mage", nil, nil, w = 2 }, { "처음답지 않은 담력이셨습니다.", "jeune", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "{cible}에게 깊이 허리를 굽힌다", nil, "monte", "corps bow", weak = true }, { "가슴에 손을 얹고 {cible}에게 감사를 표한다", nil, nil, "main corps myeo" },
    { "{cible}에게 감사의 목례를 건넨다", nil, nil, "tete" }, { "두 손을 모아 {cible}에게 감사를 표한다", nil, nil, "main myeo" },
    { "{cible}에게 진심 어린 눈길을 보낸다", nil, nil, "yeux", weak = true }, { "{cible}의 손을 두 손으로 감싸 쥔다", nil, "monte trophaut pnj", "main contact myeo", weak = true },
    { "{cible}에게 고개 숙여 고마움을 전한다", nil, nil, "tete myeo" }, { "안장 위에서 {cible}에게 감사의 손짓을 한다", "monte", nil, "main myeo", w = 2 },
},
manners = {
    { "차분하게", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "진심으로 감사드립니다." }, { "이 은혜는 잊지 않겠습니다." }, { "덕분에 큰 도움이 되었습니다." }, { "그대에게 빚을 졌습니다." },
    { "언젠가 꼭 보답하겠습니다." }, { "베풀어 주신 마음에 감사드립니다." }, { "그대의 호의를 가슴에 새기겠습니다." }, { "필요하실 때는 저를 불러 주십시오." },
    { "어찌 감사해야 할지 모르겠습니다." }, { "그대에게도 같은 복이 돌아가기를." }, { "참으로 고마운 분이십니다." }, { "큰 신세를 졌습니다." },
    { "좋은 물건을 내주셔서 감사합니다.", "marchand" }, { "훌륭한 솜씨에 감사드립니다.", "forgeron" }, { "편히 쉬다 갑니다.", "aubergiste" },
    { "가르침을 깊이 새기겠습니다.", "maitre" }, { "늘 지켜 주셔서 고맙습니다.", "garde" },
} },
farewell = {
acts = {
    { "{cible}에게 정중히 절하고 물러난다", nil, "monte", "corps depart myeo", mute = true }, { "{cible}에게 손을 들어 작별하고 길을 나선다", nil, nil, "main depart myeo", mute = true },
    { "{cible}에게 축복의 손짓을 남기고 떠난다", nil, nil, "main depart myeo", mute = true }, { "{cible}에게 작별의 목례를 건넨다", nil, nil, "tete", weak = true },
    { "{cible}에게 허리를 숙여 작별을 고한다", nil, "monte", "corps bow myeo" }, { "가슴에 손을 얹고 {cible}(을/를) 바라본다", nil, nil, "main yeux myeo", weak = true },
    { "{cible}의 손을 잡고 작별을 아쉬워한다", nil, "monte trophaut pnj", "main contact myeo" }, { "떠나기에 앞서 {cible}(을/를) 돌아본다", nil, nil, "yeux myeo", weak = true },
},
manners = {
    { "차분하게", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "다시 뵙기를 바랍니다." }, { "가시는 길이 평탄하기를.", nil, "pnj" }, { "부디 몸조심하십시오." }, { "행운이 그대를 인도하기를." },
    { "저는 이만 물러가겠습니다." }, { "이만 작별 인사를 드립니다." }, { "다음에 또 뵙겠습니다." }, { "늘 평안하시기를 빕니다." }, { "오늘은 이만 가 보겠습니다." }, { "언제나 무탈하시기를 빕니다." }, { "다시 만날 때까지 평안하십시오." }, { "오늘의 만남을 간직하겠습니다.", nil, "nuit" },
    { "그대의 소식을 기다리겠습니다.", "ami", "pnj" }, { "편안한 밤 되십시오.", "nuit" }, { "좋은 하루 보내십시오.", "matin", "nuit" },
    { "하시는 일마다 번창하기를 빕니다.", "marchand" }, { "화덕의 불이 늘 밝기를.", "forgeron" }, { "따뜻한 대접에 감사드리며 이만 가겠습니다.", "aubergiste" },
    { "파수에 무탈함이 있기를.", "garde" }, { "다음에 더 배우러 오겠습니다.", "maitre" }, { "지나는 길에 다시 들르겠습니다.", "pnj" },
    { "언제나 빛 가운데 걸으시기를.", "paladin" },
} },
} }

---------------------------------------------------------------- 수수께끼 같은 말투: 하오체

P.mysterious = {
acts = {
    { "{cible}에게 의미심장하게 고개를 끄덕인다", nil, nil, "tete" },
    { "{cible}(을/를) 한동안 지그시 바라본다", nil, nil, "yeux", weak = true },
    { "{cible}(을/를) 향해 허공에 표식을 그려 보인다", nil, nil, "main geste myeo" },
    { "{cible}(을/를) 향해 천천히 손바닥을 펴 보인다", nil, nil, "main geste pace myeo" },
    { "{cible}에게 알 듯 말 듯한 미소를 건넨다", nil, nil, "mine myeo" },
    { "{cible}에게만 들리게 인사를 읊조린다", nil, "trophaut monte", "voix", mute = true },
    { "{cible}의 그림자를 먼저 살핀다", "dehors", "nuit", "yeux", weak = true },
    { "소리 없이 {cible} 곁에 다가선다", nil, "monte moitauren", "corps hush myeo", weak = true },
    { "{cible}에게 손가락을 입술에 대고 인사한다", nil, "pnj", "main mine myeo" },
    
    { "옅은 미소를 띠고 {cible}에게 목례한다", nil, nil, "mine tete myeo" },

    { "{cible}에게 고개를 살짝 기울인다", nil, nil, "main tete", weak = true },
    { "안장 위에서 {cible}(을/를) 지그시 내려다본다", "monte", nil, "yeux myeo", weak = true, w = 2 },
    { "어두운 구석 자리에서 {cible}에게 손짓한다", "auberge", "monte pnj", "main myeo", weak = true, w = 2 },
    { "{cible} 앞에 동전 한 닢을 올려놓는다", "comptoir", "monte moipetit", "main", weak = true, w = 2 },
    { "어둠 속 {cible}에게 고개를 기울인다", "nuit dehors", nil, "tete", w = 2 },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "mine myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
    { "그러고는 속삭이듯 말한다", nil, nil, "voix", voiced = true, quiet = true },
    { "한참 뜸을 들였다가 말한다", nil, nil, "voix", voiced = true },
},
speech = {
    { "또 마주쳤구려.", "connu" }, { "그대가 올 줄 알았소.", nil, "pnj" }, { "우연이란 말은 믿지 않소." }, { "바람이 그대 얘기를 하더구려.", "dehors", "pnj" },
    { "낯선 얼굴이구려. 무엇을 찾아 왔소?", "inconnu", "pnj" }, { "길을 잃은 게요, 길을 버린 게요?", "inconnu dehors", "pnj" },
    { "또 만났구려. 별들의 장난이오.", "connu nuit" }, { "살아 있었구려. 점괘가 맞았소.", "connu", "pnj mort" },
    { "그대에게만은 감출 것이 없소.", "ami" }, { "앉으시오. 벽에도 귀가 있으니 가까이.", "ami auberge", "pnj", nil, w = 2 },
    { "그림자가 긴 땅이오. 발밑을 살피시오.", "sombre", nil, nil, w = 2 }, { "추위는 거짓말을 못 하오.", "froid", nil, "froid", w = 2 },
    { "이 볕 아래에선 비밀도 말라붙겠소.", "chaud", "nuit soir", "chaud", w = 2 }, { "밤에는 묻지 않는 것이 예의라오.", "nuit" },
    { "해가 뜨면 잊히는 것도 있는 법이오.", "matin" }, { "땅거미가 질 때 만난 인연은 질기다 하오.", "soir" }, { "숲이 숨을 죽였소. 그대도 들었소?", "foret", "pnj", nil, w = 2 },
    { "이 소란 속에서도 그대는 눈에 띄는구려.", "ville" }, { "조용히 지나칠 수가 없구려." }, { "아는 것은 많지만 말은 아끼겠소." },
    { "눈빛이 많은 것을 말하는구려." }, { "때가 되면 알게 될 것이오." }, { "드워프의 입이 무겁다는 말, 참이오?", "nain", "moinain pnj", nil, w = 2 },
    { "작은 몸에 큰 비밀을 품었구려.", "gnome", "moignome pnj", nil, w = 2 }, { "그대의 눈은 긴 세월을 보았구려.", "elfe", "moielfe pnj", nil, w = 2 },
    { "대지가 그대의 발소리를 기억하는구려.", "tauren", "moitauren pnj", nil, w = 2 }, { "무덤 너머에도 길은 있구려.", "mort", "moimort pnj", nil, w = 2 },
    { "그대 곁의 속삭임이 여기까지 들리오.", "demoniste", "pnj", nil, w = 2 }, { "발걸음이 가벼운 분이구려. 마음에 드오.", "voleur", "pnj", w = 2 },
    { "비전의 냄새가 나는구려.", "mage", "pnj", nil, w = 2 }, { "그 기도는 누구를 향하는 것이오?", "pretre", "pnj", nil, w = 2 },
    { "정령들이 그대를 유심히 보고 있소.", "chaman", "pnj", nil, w = 2 }, 
    { "그리 침착하다니, 예사롭지 않소.", "aguerri", "pnj", w = 2 }, { "우리는 같은 깃발 아래 사람이 아니오?", "guilde", w = 2 },
    { "{moi}(이오/요). 그 이상은 묻지 마시오.", "present" }, { "{moi}(이라/라) 불러 주시오. 지금은.", "present" }, { "이름이라… {moi}, 그것이면 족하오.", "present" },
    { "{moi}(이오/요). 기억해도 좋고, 잊어도 좋소.", "present" }, { "나는 {moi}(이오/요). 그대의 이름은 무엇이오?", "present inconnu", "pnj" }, { "나를 {moi}(이라/라) 부르는 이들이 있소.", "present" },
    { "은밀히 물을 것이 있소.", "pnj" }, { "그대는 많은 것을 보고 들었겠구려.", "pnj" }, { "요즘 수상한 소문은 없소?", "pnj" },
    { "내가 여기 온 것은 잊어 주시오.", "pnj" }, { "늘 그 자리에 있구려. 마음이 놓이오.", "pnj bienvu" }, { "우리 사이의 일은 비밀로 합시다.", "pnj bienvu", nil, nil, w = 2 },
    { "잠깐이면 되오. 길게 머물지 않소.", "pnj" },
    { "구석진 방이 하나 있소?", "aubergiste", nil, nil, w = 2 }, { "소리 없이 베도록 날을 벼려 줄 수 있소?", "forgeron", w = 2 },
    { "진열대에 없는 물건도 있소?", "marchand", nil, nil, w = 2 }, { "간밤에 무엇이 지나갔는지 보았소?", "garde", w = 2 },
    { "내 벗을 맡아 주시오. 낯을 가리오.", "ecurie", nil, nil, w = 2 }, { "책에 없는 가르침을 청하오.", "maitre", nil, nil, w = 2 },
    { "깊은 물에서 무엇이 올라왔소?", "pecheur", nil, nil, w = 2 }, { "내가 맡긴 것은 아무도 보지 않았소?", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "{cible}에게 두 팔을 조용히 벌려 보인다", nil, "monte", "main corps geste hush myeo" }, { "{cible}의 어깨에 가만히 손을 얹는다", nil, "monte trophaut", "main contact hush" },
    { "{cible}(을/를) 알아보고 눈빛을 누그러뜨린다", nil, nil, "yeux myeo", weak = true }, { "{cible}에게 둘만 아는 손짓을 해 보인다", nil, nil, "main geste myeo" },
    { "그늘에서 걸어 나와 {cible}(을/를) 맞이한다", nil, "monte nuit", "corps myeo" }, { "{cible}에게 오랜 정이 담긴 미소를 보인다", nil, nil, "mine geste" },
    { "{cible}에게 가만히 고개를 끄덕인다", nil, nil, "tete hush", weak = true }, { "{cible}에게 눈짓으로 자리를 권한다", "auberge", "monte", "yeux myeo", weak = true, w = 2 },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "mine myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "돌아올 줄 알았소." }, { "별이 다시 제자리를 찾았구려.", nil, "jour matin" }, { "그대의 빈자리가 제법 컸소." }, { "살아 돌아왔구려.", nil, "mort" },
    { "무엇을 보고 왔소? 얼굴에 쓰여 있소." }, { "할 말이 많지만 천천히 합시다." }, { "그대 꿈을 꾸었다 하면 믿겠소?" }, { "세월도 그대는 비켜 갔구려." },
    { "약속을 지키는 사람이구려." }, { "그간의 발자취를 들려주시오." }, { "문은 늘 열어 두었소." }, { "우리의 인연이 아직 끊기지 않았소." },
    { "오랜만이오. 달이 몇 번이나 찼는지." }, { "걸음걸이만으로 알아보았소." }, { "조용히 걱정했소." },
} },
toast = {
acts = {
    { "{cible}(을/를) 향해 잔을 살짝 기울인다", nil, nil, "main chope myeo" }, { "{cible}(와/과) 소리 없이 잔을 맞댄다", nil, "monte", "main chope hush myeo" },
    { "{cible} 앞으로 잔 하나를 밀어 놓는다", "auberge", "monte", "main chope myeo", w = 2 }, { "{cible}(와/과) 눈을 맞추고 잔을 든다", nil, nil, "main chope yeux myeo" },
    { "{cible}의 무운을 빌며 잔을 비운다", nil, nil, "main chope voix myeo", mute = true }, { "{cible}에게 정체 모를 술병을 내민다", nil, nil, "main chope" },
    { "땅에 술을 뿌리고 {cible}에게 잔을 든다", nil, "auberge monte", "main chope corps yeux myeo" }, { "조용히 {cible}의 잔을 채운다", nil, "monte", "main chope hush myeo" },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "mine myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "말하지 않은 것들을 위하여." }, { "드시오. 독은 없소. 아마도." }, { "비밀은 잔 바닥에 두는 법이오." },
    { "다음 만남이 있기를." }, { "이 잔이 그대의 혀를 풀어 주려나." }, { "오늘 밤의 일은 잔과 함께 비우시오.", "nuit" },
    { "별들이 눈감아 주기를.", "nuit dehors" }, { "살아 있음에 건배하오.", nil, "mort moimort" }, { "천천히 드시오. 밤은 길다오.", "nuit" },
    { "약속 하나를 여기 담겠소." }, { "오늘의 만남에 건배하오." }, { "이 한 잔, 사양 마시오." }, { "추위를 쫓는 데는 이만한 주문이 없소.", "froid", nil, "froid", w = 2 }, { "목마름은 속일 수 없는 법이오.", "chaud", "mort", "chaud", w = 2 },
    { "우리 깃발을 위하여.", "guilde", nil, nil, w = 2 },
} },
battle = {
acts = {
    { "{cible}에게 손가락을 입술에 대 보인다", nil, nil, "main mine geste", weak = true }, { "{cible}의 이마께에 표식을 그려 준다", nil, "monte trophaut", "main contact myeo" },
    { "{cible}에게 적이 있는 쪽을 눈짓으로 알린다", nil, nil, "tete yeux myeo" }, { "무기의 날을 살피다가 {cible}(을/를) 본다", nil, nil, "main yeux myeo", weak = true },
    { "{cible}에게 치고 빠질 길을 일러 준다", nil, nil, "main myeo" }, { "{cible}의 뒤를 지켜 선다", nil, "monte", "corps hush", weak = true },
    { "{cible}(을/를) 위해 옛 기도문을 읊조린다", nil, nil, "voix myeo", mute = true }, { "{cible}에게 손가락 셋을 차례로 접어 보인다", nil, nil, "main geste myeo" },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "mine myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "징조는 나쁘지 않소." }, { "그림자가 우리 편이기를." }, { "내가 신호하기 전에는 움직이지 마시오." }, { "적도 우리를 보고 있소." },
    { "두려움은 냄새를 남기오. 감추시오." }, { "내 등 뒤는 그대에게 맡기겠소." }, { "조용히, 그리고 단번에." },
    { "이 싸움, 꿈에서 본 것 같소." }, { "각오는 되었소?" }, { "뒤를 돌아보지 마시오." }, { "말은 그만. 때가 왔소." },
    { "살아서 다시 이야기합시다.", nil, "mort moimort" }, { "그대의 주문을 아껴 두시오.", "mage", nil, nil, w = 2 }, { "짐승의 귀를 믿으시오.", "chasseur", nil, nil, w = 2 },
    { "내가 쓰러지거든 그대의 손을 빌리겠소.", "soigneur", w = 2 }, { "잘 보고 배우시오.", "jeune", w = 2 },
} },
victory = {
acts = {
    { "{cible}에게 천천히 고개를 숙인다", nil, nil, "tete corps pace" }, { "무기를 거두고 {cible}(을/를) 지그시 본다", nil, nil, "main yeux myeo", weak = true },
    { "{cible}에게 펼친 손을 높이 들어 보인다", nil, nil, "main geste myeo" }, { "주위를 살핀 뒤 {cible}에게 손짓한다", nil, nil, "corps main yeux myeo", weak = true },
    { "{cible}에게 옅은 미소를 건넨다", nil, nil, "mine" }, { "{cible}에게 슬쩍 물병을 내민다", nil, nil, "main chope", weak = true },
    { "{cible}의 어깨를 한 번 짚고 지나간다", nil, "monte trophaut", "main contact myeo" }, { "눈을 감고 {cible} 곁에서 숨을 고른다", nil, "monte moimort", "yeux corps myeo", weak = true },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "mine myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "징조대로였소." }, { "아직은 때가 아니었던 게요." }, { "그대는 운이 좋구려. 나도 그렇고." }, { "이긴 자에게도 값은 따르는 법이오." },
    { "오늘 본 것은 가슴에 묻어 두시오.", nil, "nuit" }, { "그대의 솜씨, 눈여겨보았소." }, { "잠잠해졌소. 지금은." },
    { "서 있는 것은 우리뿐이구려." }, { "무사하오?" }, { "죽음이 이번에는 우리를 비껴갔소.", nil, "mort moimort" }, { "다음에도 곁에 있어 주시오." },
    { "빛이든 그림자든 고마운 일이오." }, { "치유하는 손이 곁에 있어 마음이 놓였소.", "soigneur", nil, nil, w = 2 }, { "그대의 솜씨에는 망설임이 없구려.", "chasseur", nil, nil, w = 2 },
    { "떨지 않더구려. 처음치고는.", "jeune", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "손을 가슴에 대고 {cible}에게 목례한다", nil, nil, "main tete myeo" }, { "{cible}의 손바닥에 손끝으로 선을 긋는다", nil, "monte trophaut pnj", "main contact myeo", weak = true },
    { "{cible}에게 깊은 눈인사를 보낸다", nil, nil, "yeux", weak = true }, { "{cible}에게 천천히 허리를 굽힌다", nil, "monte", "corps bow pace", weak = true },
    { "잊지 않겠다는 듯 {cible}(을/를) 바라본다", nil, nil, "yeux myeo" }, { "이마에 손을 얹어 {cible}에게 예를 표한다", nil, nil, "main myeo" },
    { "{cible}에게 낮게 축복을 읊조린다", nil, nil, "voix", mute = true }, { "{cible}에게 고개를 숙여 감사를 표한다", nil, nil, "tete myeo" },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "mine myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "빚으로 적어 두겠소." }, { "이 호의, 오래 기억하겠소." }, { "그대에게 신세를 졌소." }, { "고맙소. 흔히 하는 말은 아니오." }, { "이 일은 기억 속에 새겨 두겠소." }, { "언젠가 뜻밖의 곳에서 갚으리다." },
    { "그대의 선의를 보았소." }, { "필요할 때 내 이름을 부르시오." }, { "별들도 보았을 것이오.", nil, "jour matin" },
    { "마음 깊이 고맙소." }, { "이런 친절은 드물구려." },
    { "좋은 거래였소. 고맙소.", "marchand" }, { "좋은 솜씨요. 고맙소.", "forgeron" }, { "덕분에 조용히 잘 잤소.", "aubergiste" },
    { "가르침은 헛되이 흘리지 않겠소.", "maitre" }, { "그대가 지키니 마음 놓고 자겠소.", "garde" },
} },
farewell = {
acts = {
    { "{cible}에게 목례하고 조용히 자취를 감춘다", nil, "monte", "tete depart myeo", mute = true }, { "{cible}에게 손끝만 들어 보이고 떠난다", nil, nil, "main depart myeo", mute = true },
    { "{cible}에게서 말없이 돌아선다", nil, "monte", "depart corps myeo", mute = true }, { "{cible}에게 작별의 손짓을 남긴다", nil, nil, "main", weak = true },
    { "떠나기 전 {cible}에게 눈길을 던진다", nil, nil, "yeux myeo", weak = true }, { "{cible}에게 고개를 천천히 숙인다", nil, nil, "tete corps pace", weak = true },
    { "{cible}의 손에 낡은 동전 하나를 쥐여 준다", nil, "monte trophaut pnj", "main contact myeo" }, { "고삐를 당겨 잡고 {cible}(을/를) 한 번 돌아본다", "monte", nil, "main yeux myeo", weak = true, w = 2 },
},
manners = {
    { "속을 알 수 없는 얼굴로", nil, nil, "mine myeo" },
    { "잠시 뜸을 들이고", nil, nil, "myeo" },
},
speech = {
    { "또 보게 될 것이오." }, { "이만 가 보겠소." }, { "다음에 봅시다." }, { "인연이 닿으면 또 봅시다." }, { "남은 말은 다음에 하겠소." }, { "부디 무탈하시오." }, { "길이 겹치는 날에 봅시다.", nil, "pnj" }, { "나를 본 적 없는 것으로 해 주시오." }, { "부디 조심하시오." },
    { "바람이 바뀌기 전에 가야겠소.", "dehors" }, { "그림자가 그대를 감싸 주기를." }, { "다음은 별이 정할 것이오.", "nuit" }, { "작별이라 부르지는 맙시다." },
    { "가는 길이 환하기를.", nil, "pnj" }, 
    { "그대를 위해 촛불 하나 켜 두겠소.", "ami", "pnj" }, { "밤눈 밝게 지키시오.", "garde nuit" },
    { "다음에도 좋은 물건을 남겨 두시오.", "marchand" }, { "늘 그 자리에 있어 주시오.", "pnj bienvu" },
} },
} }

---------------------------------------------------------------- 쾌활한 말투: 해요체

P.jovial = {
acts = {
    { "{cible}에게 손을 크게 흔든다", nil, "present", "main" },
    { "{cible}에게 활짝 웃어 보인다", nil, nil, "mine joy geste myeo" },
    { "{cible}에게 한쪽 눈을 찡긋한다", nil, "pnj moiorc moitauren", "yeux" },
    { "{cible}에게 과장된 몸짓으로 절한다", nil, "monte", "corps bow myeo" },
    { "{cible}에게 손을 팔랑팔랑 흔들어 보인다", nil, "present moiorc moitauren", "main joy geste myeo" },
    { "{cible} 앞에 폴짝 뛰어나온다", nil, "monte grand pnj moiorc moitauren moimort", "corps main pace", weak = true },
    { "{cible}에게 콧노래를 섞어 인사한다", nil, nil, "voix joy mine myeo", mute = true },
    { "{cible}에게 휘파람으로 인사를 건넨다", nil, "moimort moitauren", "voix joy myeo", mute = true },
    { "{cible}(을/를) 보고 두 팔을 번쩍 든다", nil, nil, "main corps joy pace myeo" },
    { "{cible} 곁으로 슬그머니 끼어든다", nil, "monte pnj", "corps myeo", weak = true },
    { "{cible}에게 손바닥을 들어 마주치자고 한다", "connu", "monte trophaut pnj", "main contact myeo" },
    { "{cible}에게 모자를 벗어 흔드는 시늉을 한다", nil, nil, "main tete myeo" },
    { "안장 위에서 {cible}에게 두 손을 흔들어 댄다", "monte", nil, "main corps myeo", w = 2 },
    { "빈 의자를 발로 밀어 주고 {cible}(을/를) 부른다", "auberge", "monte pnj moitauren", "corps myeo", w = 2 },
    { "{cible}의 계산대를 똑똑 두드린다", "comptoir", "monte moipetit", "main", weak = true, w = 2 },
    { "{cible} 앞에서 빙그르르 한 바퀴 돈다", "ami", "monte moiorc moitauren", "corps pace myeo", w = 2 },
    { "{cible}에게 고개를 갸웃하고 웃어 보인다", nil, nil, "tete mine joy geste myeo" },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "밝은 얼굴로", nil, nil, "mine joy myeo" },
    { "그러고는 한마디 건넨다", nil, nil, "voix", voiced = true },
},
speech = {
    { "안녕하세요! 좋은 날이죠?", "jour", "nuit" }, { "{salutation}이에요!", nil, "present" }, { "여기서 보다니, 오늘 운수 좋네요!", nil, "pnj nuit" },
    { "처음 뵙죠? 안 물어요, 걱정 마세요.", "inconnu", "pnj" }, { "길 잃었어요? 저도 가끔 그래요.", "inconnu dehors", "pnj" },
    { "인상이 좋으시네요. 빈말 아니에요.", "inconnu", "pnj" }, { "또 만났네요! 저 따라다니는 거 아니죠?", "connu", "pnj" },
    { "지난번보다 훤해졌어요!", "connu", "pnj mort" }, { "그동안 별일 없었어요?", "connu" }, { "제가 제일 좋아하는 얼굴이 왔네요!", "ami", "pnj" },
    { "앉아요, 앉아! 얘기보따리 풀어야죠.", "ami auberge", "pnj", nil, w = 2 }, { "보고 싶었어요. 조금, 아주 조금.", "ami", "pnj" },
    { "여긴 좀 으스스하네요. 같이 있어 줄래요?", "sombre", "pnj", nil, w = 2 }, { "코가 떨어질 것 같아요! 붙어 있죠?", "froid", nil, "froid", w = 2 },
    { "이대로면 통구이가 되겠어요!", "chaud", "moitauren moimort", "chaud", w = 2 }, { "아직 안 자요? 저도요!", "nuit", "pnj mort" }, { "좋은 아침! 눈은 떴는데 아직 자는 중이에요.", "matin", nil, nil, w = 2 },
 { "웃어요! 공짜잖아요." }, 
    { "심심하던 참이었어요.", nil, "pnj" }, { "그냥 인사하고 싶었어요!" },
    { "드워프다! 맥주 얘기 좀 해 봐요.", "nain", "moinain pnj", nil, w = 2 }, { "노움이다! 오늘은 뭐가 터졌어요?", "gnome", "moignome pnj nuit", w = 2 },
    { "그 귀, 바람 소리 잘 들려요?", "elfe", "moielfe pnj", nil, w = 2 }, { "우와, 올려다보느라 목이 꺾이겠어요.", "grand moipetit", "pnj monte", nil, w = 2 },
    { "드디어 눈높이가 맞는 분을 만났네요!", "petit moipetit", "pnj", nil, w = 2 }, { "그 뿔에 모자 걸어도 돼요? 농담이에요!", "tauren", "moitauren pnj", nil, w = 2 },
    { "마법사님! 빵 한 조각만 뚝딱 안 될까요?", "mage", "pnj", nil, w = 2 }, { "그 친구, 사람 안 잡아먹죠?", "demoniste", "pnj", nil, w = 2 },
    { "제 주머니는 텅 비었어요. 미리 말해요.", "voleur", "pnj", nil, w = 2 }, { "갑옷 무겁지 않아요? 보기만 해도 땀나요.", "maille", "pnj moimort", w = 2 },
    { "쓰러지면 그쪽만 믿을게요!", "soigneur", "pnj", nil, w = 2 }, { "아직 풋풋하네요! 모르는 건 물어봐요.", "jeune", "pnj", w = 2 },
 { "우리 식구! 밥은 먹고 다녀요?", "guilde", nil, nil, w = 2 },
    { "저는 {moi}(이에요/예요)! 잊으면 서운해요.", "present" },
    { "{moi}(이라/라)고 해요. 반가워요!", "present" }, { "저요? {moi}(이)요!", "present" }, { "{moi}입니다! 박수는 사양할게요.", "present" },
    { "{moi}(이라/라)고 불러 줘요. 그게 제일 좋아요.", "present" }, { "{moi}(이라/라)고 하는데, 들어 본 적 없죠? 괜찮아요!", "present inconnu" }, { "저는 {moi}! 이름값은 차차 할게요.", "present" },
    { "일은 할 만해요? 저는 구경이 제일 좋던데!", "pnj" }, { "안녕하세요! 저 또 왔어요.", "pnj bienvu", nil, nil, w = 2 }, { "뭐 재미있는 소문 없어요?", "pnj" },
    { "바쁘세요? 딱 한 마디만요!", "pnj" }, { "일하는 모습이 아주 멋진데요!", "pnj" }, { "여긴 올 때마다 반가워요.", "pnj bienvu" },
    { "저 좀 도와주실래요? 착하게 굴게요.", "pnj" }, { "오늘도 고생 많으세요!", "pnj", "nuit" },
    { "맛있는 거 있어요? 배에서 꼬르륵 소리가 나요.", "aubergiste", "moimort", w = 2 }, { "이것 좀 고쳐 줘요. 저절로 망가졌어요. 진짜예요!", "forgeron", w = 2 },
    { "구경만 할게요. 진짜 구경만!", "marchand", nil, nil, w = 2 }, { "수상한 사람 없죠? 저 말고요!", "garde", nil, nil, w = 2 },
    { "우리 녀석 좀 부탁해요. 간식을 밝혀요.", "ecurie", nil, nil, w = 2 }, { "살살 가르쳐 주세요. 제가 겁이 좀 많아요.", "maitre", w = 2 },
    { "월척 낚았어요? 팔 벌려 보여 줘요!", "pecheur", nil, nil, w = 2 }, { "제 돈 얌전히 잘 있나요?", "banquier", nil, nil, w = 2 },
},
gestures = {
friend = {
acts = {
    { "{cible}에게 와락 달려들어 끌어안는다", nil, "monte trophaut", "corps contact main pace myeo" }, { "{cible}의 손을 잡고 마구 흔든다", nil, "monte", "main contact myeo" },
    { "{cible}(을/를) 보고 펄쩍펄쩍 뛴다", nil, "monte moiorc moitauren moimort", "corps joy main pace myeo" }, { "{cible}에게 두 팔을 활짝 벌린다", nil, nil, "main", weak = true },
    { "{cible}의 옆구리를 콕콕 찌른다", nil, "monte", "main contact yeux", weak = true }, { "{cible}(을/를) 알아보고 함박웃음을 터뜨린다", nil, nil, "mine voix joy yeux myeo", mute = true },
    { "{cible}에게 목청껏 소리쳐 알은체한다", nil, "moimort moitauren", "voix" }, { "의자를 빙 돌려 {cible}(을/를) 맞이한다", "auberge", "monte", "corps myeo", weak = true, w = 2 },
    { "{cible}(을/를) 보고 안장에서 벌떡 일어선다", "monte", nil, "corps main pace myeo", w = 2 },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "밝은 얼굴로", nil, nil, "mine joy myeo" },
},
speech = {
    { "이게 누구야! 살아 있었네요!", nil, "mort" }, { "드디어 왔네요!" }, { "어디 갔다 이제 와요?" }, { "당신 없으니 농담 받아 줄 사람이 없었어요." },
    { "반가워서 눈물 날 것 같아요. 안 울어요!", nil, "moimort" }, { "얼굴 좀 봐요. 여전히 그대로네요!" }, { "선물은요? 농담이에요, 반은." }, { "오늘은 안 놓아줄 거예요!", nil, "nuit" },
    { "그동안 무슨 사고 쳤어요?" }, { "제 최고의 말동무가 돌아왔어요!" }, { "우리 얘기 어디서 끊겼더라?" }, { "보니까 기운이 솟네요!" },
    { "하나도 안 늙었네요. 비결이 뭐예요?" }, { "자리 맡아 놨어요. 방금요.", "auberge" }, { "기다렸어요. 방금부터요." }, { "한턱낼 때가 됐죠?" },
    { "또 키 컸어요? 반칙이에요!", "grand moipetit", nil, nil, w = 2 }, { "그 녀석도 잘 있죠? 간식은 챙겨 주고요?", "chasseur", w = 2 },
} },
toast = {
acts = {
    { "{cible}(와/과) 챙 하고 잔을 부딪친다", nil, "monte", "main chope joy myeo" }, { "{cible}에게 잔을 번쩍 들어 보인다", nil, nil, "main chope geste pace myeo" },
    { "의자에 올라서서 {cible}(을/를) 위해 잔을 든다", "auberge", "monte moitauren moiorc", "corps main chope myeo", w = 2 }, { "{cible}의 잔에 넘치도록 술을 따른다", nil, "monte", "main chope" },
    { "{cible}의 몫까지 시원하게 들이켠다", nil, nil, "main chope voix bu", mute = true }, { "{cible}(와/과) 팔을 걸고 마시자고 한다", nil, "monte trophaut petit pnj", "main chope contact myeo" },
    { "{cible}에게 술병을 흔들어 보인다", nil, nil, "main chope geste myeo" }, { "{cible} 앞에 거품 넘치는 잔을 내려놓는다", "auberge", "monte", "main chope", w = 2 },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "밝은 얼굴로", nil, nil, "mine joy myeo" },
},
speech = {
    { "건배! 이유는 나중에 정해요." }, { "우리의 잘생긴 얼굴을 위하여!" }, { "한 모금에 걱정 하나씩!" }, { "이번 잔은 제가 살게요. 아마도." },
    { "마셔요! 안 마시면 제가 마셔요." }, { "넘어지지 않을 만큼만!" }, { "어제 일은 잊고, 오늘 일도 잊고!", nil, "nuit" }, { "우정은 영원히, 외상은 내일까지!" },
    { "쭉 들이켜요! 쭉!" }, { "맛은 묻지 말고 마셔요." }, { "세상 모든 빈 잔을 위하여!" }, { "살아 있으니 마시는 거죠!", nil, "mort moimort" },
    { "첫 잔은 목을 위해, 둘째 잔은 흥을 위해!" }, { "우리 식구 만세!", "guilde", nil, nil, w = 2 }, { "이거면 추위도 도망가요!", "froid", nil, "froid", w = 2 },
    { "시원하게 한 잔, 살 것 같네요!", "chaud", nil, "chaud", w = 2 }, { "진짜 마지막 잔이에요. 방금 거 말고.", "nuit" }, { "주인장 복 많이 받으라고 한 잔!", "auberge" },
} },
battle = {
acts = {
    { "{cible}에게 주먹을 불끈 쥐어 보인다", nil, nil, "main geste myeo" }, { "{cible}의 등을 짝 때려 기운을 북돋는다", nil, "monte trophaut", "main contact myeo" },
    { "{cible}에게 씩씩하게 고개를 끄덕인다", nil, nil, "tete" }, { "무기를 빙글 돌리다가 {cible}(을/를) 본다", nil, "monte", "main yeux corps myeo", weak = true },
    { "{cible} 곁에서 제자리뛰기를 한다", nil, "monte moiorc moitauren moimort", "corps myeo", weak = true }, { "{cible}에게 엄지를 치켜세운다", nil, nil, "main" },
    { "{cible}의 주먹에 주먹을 콩 부딪친다", nil, "monte trophaut", "main contact" }, { "{cible}에게 혀를 쏙 내밀어 보인다", nil, "pnj moiorc moitauren moimort", "mine joy myeo", weak = true },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "밝은 얼굴로", nil, nil, "mine joy myeo" },
},
speech = {
    { "자, 신나게 한판 해 봐요!" }, { "다치면 안 돼요. 저 마음 약해요." }, { "제 뒤에 숨어도 돼요. 반대도 되고요." },
    { "셋 하면 가는 거예요! 셋 다음 말고요." }, { "이기면 한턱낼게요!" }, { "무섭냐고요? 아뇨. 조금요." }, { "준비됐죠? 전 대충 됐어요!" },
 { "도망칠 땐 같이 가기예요." }, { "누가 더 많이 잡나 내기해요!" }, { "살아서 자랑해요!", nil, "mort moimort" },
    { "큰 놈은 양보할게요. 인심 썼다!" }, { "주문 빗나가도 저는 맞히지 마요!", "mage", nil, nil, w = 2 }, { "쓰러지면 일으켜 주기예요!", "soigneur", nil, nil, w = 2 },
    { "그 녀석더러 저는 물지 말라고 해요!", "chasseur", nil, nil, w = 2 }, { "잘 따라와요. 저도 배우는 중이지만!", "jeune", nil, nil, w = 2 },
    { "당신만 믿을게요!", "aguerri", w = 2 }, { "우린 작으니까 맞히기도 어려울 거예요!", "petit moipetit", nil, nil, w = 2 },
} },
victory = {
acts = {
    { "{cible}(와/과) 손바닥을 짝 마주친다", nil, "monte trophaut", "main contact joy" }, { "{cible} 앞에서 덩실덩실 춤을 춘다", nil, "monte moiorc moitauren", "corps joy pace myeo" },
    { "{cible}에게 승리의 손짓을 해 보인다", nil, nil, "main geste joy myeo" }, { "바닥에 벌렁 드러누워 {cible}(을/를) 올려다본다", nil, "monte", "corps yeux tete myeo", weak = true },
    { "{cible}(을/를) 보고 참았던 웃음을 터뜨린다", nil, nil, "voix mine joy myeo", mute = true }, { "{cible}에게 물주머니를 던져 준다", nil, nil, "main chope", weak = true },
    { "개선장군처럼 {cible}에게 손을 흔든다", nil, "monte", "corps joy bow myeo" }, { "{cible}(을/를) 향해 두 주먹을 치켜든다", nil, nil, "main joy myeo" },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "밝은 얼굴로", nil, nil, "mine joy myeo" },
},
speech = {
    { "이겼다! 봤죠? 봤죠?" }, { "다친 데 없죠? 자존심 빼고요." },
    { "이 얘기, 선술집에서 세 배로 부풀릴 거예요." }, { "아이고, 다리야. 업어 줄 사람?" }, { "환상의 짝꿍이네요!" },
    { "살았다! 솔직히 좀 놀랐어요.", nil, "moimort" }, { "덕분이에요. 아, 제 덕도 있고요." }, { "수고 많았어요!" }, { "다 같이 해냈네요!" }, { "이제 목 축일 시간이죠?", nil, "moimort" }, { "한 번 더? 아뇨, 농담이에요!" },
    { "몸놀림이 춤추는 것 같았어요!", "guerrier", nil, nil, w = 2 }, { "치유하는 손이 있으니 겁이 안 났어요!", "soigneur", nil, nil, w = 2 },
    { "불꽃놀이 잘 봤어요!", "mage", nil, nil, w = 2 }, { "처음치고 대단했어요!", "jeune", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "{cible}에게 넙죽 절한다", nil, "monte", "corps bow myeo" }, 
    { "{cible}에게 두 손 모아 고마움을 전한다", nil, nil, "main myeo" }, { "{cible}에게 고개를 꾸벅한다", nil, nil, "tete", weak = true },
    { "{cible}에게 양손 엄지를 치켜올린다", nil, nil, "main" }, { "{cible}의 손을 붙잡고 위아래로 흔든다", nil, "monte trophaut pnj", "main contact myeo", weak = true },
    { "감격한 척 가슴을 부여잡고 {cible}(을/를) 본다", nil, nil, "main yeux mine voix corps myeo", weak = true }, { "모자 벗는 시늉을 하며 {cible}에게 고마움을 전한다", nil, "monte", "main corps myeo" },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "밝은 얼굴로", nil, nil, "mine joy myeo" },
},
speech = {
    { "고마워요! 진짜로요!" }, { "정말 최고예요!" }, { "이 은혜, 파이로 갚을게요." }, { "덕분에 살았어요!", nil, "moimort" },
    { "복 받으실 거예요. 제가 장담해요." }, { "어쩜 이렇게 친절해요?" }, { "빚졌네요. 적어 둘게요, 어딘가에." }, { "다음엔 제가 도울게요!" },
    { "감동이에요. 손수건 있어요?" }, { "이 친절, 절대 안 잊을 거예요." }, { "한 잔 살게요. 작은 걸로!" }, { "다 이런 분만 있으면 좋겠어요." },
    { "좋은 물건 고마워요! 지갑은 울지만요.", "marchand" }, { "새것 같아요! 솜씨 좋네요.", "forgeron" }, { "잘 먹고 푹 쉬었어요!", "aubergiste" },
    { "머리에 쏙쏙 들어왔어요. 아마도!", "maitre" }, { "지켜 줘서 고마워요. 발 뻗고 자겠어요.", "garde" },
} },
farewell = {
acts = {
    { "뒷걸음질을 치면서 {cible}에게 손을 흔든다", nil, "monte", "main corps yeux depart myeo", mute = true }, { "{cible}에게 손을 흔들고 총총 사라진다", nil, "monte moiorc moitauren", "main yeux depart myeo", mute = true },
    { "{cible}에게 크게 손을 흔들고 길을 나선다", nil, nil, "main depart myeo", mute = true }, { "{cible}에게 깊이 절하며 작별한다", nil, "monte", "corps bow myeo" },
    { "{cible}에게 눈물 닦는 시늉을 해 보인다", nil, "moiorc moitauren", "main yeux geste voix mine myeo", weak = true }, { "손뼉을 마주치자며 {cible}에게 손을 내민다", nil, "monte trophaut pnj", "main contact myeo" },
    { "짐을 챙기다가 {cible}에게 웃어 보인다", nil, "monte", "corps main mine joy geste myeo", weak = true }, { "안장에서 {cible}에게 모자를 흔든다", "monte", nil, "main myeo", w = 2 },
},
manners = {
    { "스스럼없이", nil, nil, "myeo" },
    { "눈을 맞추며", nil, nil, "yeux tete myeo" },
    { "밝은 얼굴로", nil, nil, "mine joy myeo" },
},
speech = {
    { "또 봐요!" }, { "다음에 또 놀아요!", nil, "pnj inconnu" }, { "이만 가 볼게요!" }, { "좋은 일만 가득하길 바라요!" }, { "잘 지내요!" }, { "저 보고 싶어도 울지 마요." }, { "길 조심! 돌부리도 조심!", nil, "pnj" }, { "갈게요. 붙잡아도 소용없어요. 안 잡아요?" },
    { "다음엔 맛있는 거 들고 올게요!" }, { "몸 성히 다녀요!", nil, "pnj" }, { "진짜 갈게요! 아직 안 갔지만요." }, { "제 생각 하루에 한 번만 해요." },
    { "재미있는 일 생기면 꼭 불러요!" }, { "꿈에서 만나요. 술값은 그쪽이!", "nuit" }, { "감기 조심해요!", "froid", "mort" }, { "그늘 찾아 다녀요!", "chaud", "pnj nuit soir" },
    { "또 놀러 올게요. 말려도 올 거예요.", "pnj" }, { "많이 파세요!", "marchand" }, { "망치질 살살 해요, 귀청 떨어져요.", "forgeron" },
    { "제 자리 남겨 둬요!", "aubergiste" }, { "졸면 안 돼요!", "garde" }, { "너무 오래 사라지지 마요.", "ami", "pnj" },
} },
} }

---------------------------------------------------------------- 종족의 목소리
-- Shared by the four tones: names, noun phrases and wishes in -기를 carry no address level; the rest is rustre only.

V.Dwarf = {
manners = {
    { "수염을 쓸어내리며", "barbe", nil, "main pace myeo" },
    { "그러고는 굵은 목소리로 말한다", nil, "noble mysterious", "voix", voiced = true },
},
speech = {
    greet = { { "만나서 반갑구만.", "rustre" }, { "어이, 반갑구만!", "rustre" }, { "여기서 다 보는구만.", "rustre", "pnj" }, { "카즈 모단의 산바람이 함께하기를!", nil, "rustre" }, { "수염이 늘 풍성하기를.", nil, "femme elfe tauren mort rustre" }, { "모루는 뜨겁게, 맥주는 차갑게!", nil, "rustre" }, { "아이언포지의 화로가 이 자리도 덥히기를.", nil, "chaud rustre" },
        { "어이, 목은 좀 축이고 다니냐?", "rustre" }, { "돌처럼 단단해 보이는구만!", "rustre" } },
    present = { { "난 {moi}. 드워프다.", "rustre" }, { "{moi}(이)라고 불러라.", "rustre" }, { "아이언포지의 {moi}!", nil, nil }, { "산의 자손, {moi}!", nil, "rustre" }, { "망치와 술잔의 벗, {moi}!", nil, "rustre" }, { "{moi}! 돌산에서 내려온 몸!", nil, "rustre noble" },
        { "{moi}(이)다. 맥주 살 때 기억해라.", "rustre" } },
    friend = { { "다시 만나 반갑구만!", "rustre" }, { "또 보니 좋구만!", "rustre" }, { "잘 지냈냐?", "rustre" }, { "마그니 왕의 수염에 맹세코, 참으로 오랜만!", nil, "rustre" }, { "맥주보다 반가운 얼굴!", nil, "rustre noble mysterious" }, { "돌고 돌아 다시 만난 벗!", nil, "rustre" }, { "산이 무너져도 벗은 벗!", nil, "rustre" },
        { "살아 있었구만, 이 녀석!", "rustre", "mort" } },
    toast = { { "자, 한잔하자!", "rustre" }, { "건배다, 건배!", "rustre" }, { "아이언포지를 위하여!", nil, nil }, { "바닥이 보일 때까지!", nil, "rustre noble mysterious" }, { "거품은 수염에, 술은 배 속에!", nil, "rustre noble mysterious" }, { "산 아래 선조들을 위하여!", nil, nil }, { "쭉 비워! 딸꾹!", "rustre" } },
    battle = { { "가 보자고!", "rustre" }, { "정신 바짝 차려.", "rustre" }, { "카즈 모단을 위하여!", nil, nil }, { "망치에는 망설임 없기를!", nil, "rustre" }, { "바위처럼 굳건히!", nil, "rustre" }, { "선조들의 망치가 함께하기를!", nil, "rustre" }, },
    victory = { { "이겼구만!", "rustre" }, { "잘 버텼다.", "rustre" }, { "아이언포지 만세!", nil, nil }, { "모루도 울고 갈 솜씨!", nil, "rustre noble mysterious" }, { "오늘 밤 맥주는 곱절로!", nil, "rustre noble mysterious" }, { "산에 부끄럽지 않은 싸움!", nil, "rustre" }, },
    thanks = { { "잊지 않으마.", "rustre" }, { "고맙구만.", "rustre" }, { "덕분이야.", "rustre" }, { "돌에 새길 만한 은혜!", nil, "rustre" }, { "맥주통이 마를 날 없기를!", nil, "rustre" }, { "드워프의 셈에 외상은 없는 법!", nil, "rustre" }, { "수염을 걸고 갚을 빚!", nil, "moifemme rustre" },
        { "고맙다. 한 잔 산다.", "rustre" } },
    farewell = { { "또 보자고!", "rustre" }, { "몸조심해라.", "rustre" }, { "산길이 무너지지 않기를!", nil, "pnj rustre" }, { "화롯불 꺼지지 않기를.", nil, "chaud rustre" }, { "가는 길에 맥주가 넉넉하기를!", nil, "pnj rustre" }, { "모루 소리 들리는 곳에서 다시!", nil, "rustre" }, { "화덕의 불씨가 오래가기를!", nil, "rustre" }, { "술잔이 늘 가득하기를!", nil, "rustre" }, { "다시 만날 날까지 튼튼하기를!", nil, "rustre" }, { "가다가 자빠지지 마라!", "rustre", "pnj" } },
},
}

V.Gnome = {
manners = {
    { "보안경을 고쳐 쓰며", nil, nil, "main tete myeo" },
    { "그러고는 또박또박 말한다", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "반갑다, 반가워.", "rustre" }, { "안녕! 반가워.", "rustre" }, { "어, 여기서 보네.", "rustre", "pnj" }, { "톱니바퀴가 매끄럽게 도는 하루 되기를!", nil, "nuit rustre soir" }, { "놀라운 발견이 가득한 날 되기를!", nil, "nuit rustre soir" }, { "계산상 오늘은 만나기 좋은 날!", nil, "nuit rustre noble mysterious soir" }, { "놈리건식 인사, 삼 초 완료!", nil, "noble rustre mysterious" },
        { "안녕! 안 터졌지? 좋아!", "rustre" }, { "오, 새 표본… 아니, 새 얼굴!", "inconnu", "rustre noble mysterious" } },
    present = { { "난 {moi}. 노움이야.", "rustre" }, { "{moi}(이)라고 불러.", "rustre" }, { "놈리건의 {moi}!", nil, nil }, { "{moi}! 발명과 탐구의 벗!", nil, "rustre" }, { "이름 {moi}, 상태 양호!", nil, "rustre noble mysterious" }, { "{moi}! 키는 작아도 생각은 큰 노움!", nil, "rustre noble mysterious" },
        { "난 {moi}. 설계도에 적어 둬.", "rustre" } },
    friend = { { "다시 보니 좋다!", "rustre" }, { "다시 만난 반가운 벗.", nil, "rustre" }, { "오랜만의 반가운 얼굴.", nil, "rustre" }, { "또 만났네!", "rustre" }, { "잘 지냈어?", "rustre" }, { "확률을 뚫고 재회!", nil, "rustre noble mysterious" }, { "실험 결과, 반가움 최대치!", nil, "rustre noble mysterious" }, { "내 셈이 맞았다면 정확히 오랜만!", nil, "rustre noble mysterious" }, { "고장 없이 돌아온 벗 만세!", nil, nil },
        { "부품 다 붙어 있냐?", "rustre" } },
    toast = { { "자, 건배!", "rustre" }, { "한 잔 쭉 마셔.", "rustre" }, { "놈리건의 내일을 위하여!", nil, nil }, { "폭발 없는 저녁을 위하여!", nil, "matin jour" }, { "과학과 거품에 건배!", nil, "rustre noble mysterious" }, { "다음 발명품에 영광 있으라!", nil, "rustre" }, { "마셔! 윤활유 대신이야.", "rustre" } },
    battle = { { "가자!", "rustre" }, { "조심해서 움직여.", "rustre" }, { "놈리건을 위하여!", nil, nil }, { "이론은 끝, 이제 실전!", nil, "rustre" }, { "작전 성공 확률, 충분!", nil, "rustre" }, { "태엽 감기 완료!", nil, "rustre noble mysterious" }, { "발목부터 노려!", "rustre" } },
    victory = { { "해냈다!", "rustre" }, { "잘 끝났네.", "rustre" }, { "실험 대성공!", nil, "rustre" }, { "예상 오차 범위 안의 승리!", nil, "rustre" }, { "놈리건 만세!", nil, nil }, { "역사에 길이 남을 순간!", nil, "rustre" }, },
    thanks = { { "신세 졌어.", "rustre" }, { "고마워.", "rustre" }, { "덕분에 잘 풀렸어.", "rustre" }, { "이 친절, 설계도에 길이 남을 일!", nil, "rustre" }, { "계산이 안 될 만큼 고마운 일!", nil, "rustre" }, { "감격에 태엽이 다 풀릴 지경!", nil, "rustre noble mysterious" }, { "앞날에 불발 없기를!", nil, "rustre" },
        { "고맙다! 나사 하나 빚졌어.", "rustre" } },
    farewell = { { "또 보자!", "rustre" }, { "몸조심해.", "rustre" }, { "태엽이 풀리기 전에 또!", nil, "rustre" }, { "가는 길에 폭발 없기를!", nil, "pnj rustre" }, { "다음 실험 때 다시!", nil, "rustre" }, { "모든 톱니가 제자리에 있기를!", nil, "rustre" }, { "앞날에 행운이 가득하기를!", nil, "rustre" }, { "잘 가. 버튼 함부로 누르지 말고.", "rustre", "pnj" } },
},
}

V.NightElf = {
manners = {
    { "그러고는 나직이 말한다", nil, "jovial rustre", "voix", voiced = true, quiet = true },
},
speech = {
    greet = { { "만나서 반갑다.", "rustre" }, { "반갑다.", "rustre" }, { "여기서 보는구나.", "rustre", "pnj" }, { "달빛 아래 평안하기를.", nil, "jour matin rustre" }, { "엘룬께서 함께하시기를.", nil, "rustre" }, { "오늘도 달빛이 함께하기를.", nil, "nuit jour matin rustre" }, { "별들이 이 만남을 굽어보기를.", nil, "jour matin rustre" },
        { "엘룬 아도레.", nil, "rustre" }, { "여신의 눈길이 머물기를.", nil, "rustre" } },
    present = { { "난 {moi}. 칼도레이다.", "rustre" }, { "{moi}(이)라고 불러라.", "rustre" }, { "칼도레이의 {moi}.", nil, "jovial" }, { "{moi}. 다르나서스의 그늘에서 온 자.", nil, "rustre" }, { "별빛 아래 이름은 {moi}.", nil, "jour matin rustre" }, { "{moi}, 숲을 벗 삼는 이름.", nil, "rustre" },
        { "난 {moi}. 잘 부탁한다.", "rustre" } },
    friend = { { "오랜만이다.", "rustre" }, { "다시 보니 좋다.", "rustre" }, { "잘 지냈느냐.", "rustre" }, { "달이 여러 번 차고 기운 뒤의 재회.", nil, "rustre" }, { "엘룬께서 이어 주신 재회.", nil, "rustre" }, { "세월도 지우지 못한 반가움.", nil, "rustre" }, { "새잎처럼 다시 돌아온 얼굴.", nil, "rustre" },
        { "오랜만이다. 나무보다 천천히 오는군.", "rustre" } },
    toast = { { "자, 들자.", "rustre" }, { "너를 위해 한 잔.", "rustre" }, { "엘룬의 은총을 위하여.", nil, nil }, { "세계수의 뿌리를 위하여.", nil, nil }, { "달빛 어린 잔에 평안을.", nil, "jour matin rustre" }, { "오래된 숲의 안녕을 위하여.", nil, nil }, { "마셔라. 밤은 길다.", "rustre nuit" } },
    battle = { { "가자.", "rustre" }, { "방심하지 마라.", "rustre" }, { "안두 팔라 도르!", "noble" }, { "엘룬께서 우리 손끝을 이끄시기를.", nil, "rustre" }, { "별빛이 앞길을 밝히기를.", nil, "jour matin rustre" }, { "어둠 속에서도 달은 지켜보는 법.", nil, "rustre jour matin jovial" }, { "그림자처럼 치고 빠진다.", "rustre" } },
    victory = { { "끝났다.", "rustre" }, { "잘 싸웠다.", "rustre" }, { "엘룬께 영광을.", nil, "rustre" }, { "달이 오늘의 승리를 기억하기를.", nil, "jour matin rustre" }, { "이 땅에 다시 고요가 깃들기를.", nil, "rustre" }, { "제법이었다. 인정하지.", "rustre" } },
    thanks = { { "잊지 않으마.", "rustre" }, { "고맙다.", "rustre" }, { "네 덕이다.", "rustre" }, { "앞길에 달빛이 넉넉하기를.", nil, "pnj rustre jour matin" }, { "베푼 손에 엘룬의 은총이 있기를.", nil, "rustre" }, { "천 년이 지나도 남을 고마움.", nil, "rustre" }, { "별들이 이 선행을 기억하기를.", nil, "jour matin rustre" },
        { "빚은 잊지 않는다.", "rustre" } },
    farewell = { { "또 보자.", "rustre" }, { "잘 가라.", "rustre", "pnj" }, { "다시 달이 뜨는 날까지 평안하기를.", nil, "rustre" }, { "엘룬의 은총이 늘 머물기를.", nil, "rustre" }, { "오래된 숲의 평안이 함께하기를.", nil, "rustre" }, { "별빛이 늘 곁에 머물기를.", nil, "jour matin rustre" }, { "달이 그대의 밤길을 지키기를.", "noble", "pnj jour matin" }, { "가는 곳마다 엘룬의 가호가 있기를.", nil, "pnj rustre" }, { "바람이 밤길을 열어 주기를.", nil, "pnj jour matin rustre" }, { "가라. 달이 지켜 줄 거다.", "rustre", "pnj" } },
},
}

V.Human = {
manners = {
    { "그러고는 또렷한 목소리로 말한다", nil, "mysterious", "voix", voiced = true },
},
speech = {
    greet = { { "만나서 반가워.", "rustre" }, { "반가워.", "rustre" }, { "여기서 보네.", "rustre", "pnj" }, { "빛의 가호가 있기를.", nil, "rustre" }, { "스톰윈드의 이름으로 인사를!", nil, "rustre" }, { "왕의 평화가 함께하기를.", nil, "rustre" }, { "빛이 오늘 하루를 밝혀 주기를.", nil, "nuit rustre soir" },
        },
    present = { { "난 {moi}(이)야.", "rustre" }, { "{moi}(이)라고 불러.", "rustre" }, { "스톰윈드의 {moi}!", nil, nil }, { "{moi}. 얼라이언스의 이름 아래.", nil, "rustre" }, { "빛 아래 떳떳한 이름, {moi}.", nil, "rustre" }, { "{moi}, 인간 왕국의 자손.", nil, "rustre" },
 },
    friend = { { "오랜만이야!", "rustre" }, { "다시 보니 좋다.", "rustre" }, { "잘 지냈어?", "rustre" }, { "빛께서 무사히 돌려보내 주셨으니!", nil, "rustre" }, { "이렇게 다시 만나는 것도 빛의 뜻!", nil, "rustre" }, { "옛 벗보다 든든한 성벽은 없는 법!", nil, "rustre" }, { "살아 돌아온 벗에게 축복을!", nil, "rustre" },
        { "이게 누구야, 안 죽고 버텼네!", "rustre", "mort" } },
    toast = { { "자, 건배하자!", "rustre" }, { "한 잔 들어.", "rustre" }, { "국왕 폐하를 위하여!", nil, nil }, { "스톰윈드를 위하여!", nil, nil }, { "얼라이언스의 영광을 위하여!", nil, nil }, { "돌아올 집을 위하여!", nil, nil }, { "골드샤이어 맥주만 못해도 마셔!", "rustre" } },
    battle = { { "가자!", "rustre" }, { "조심해.", "rustre" }, { "얼라이언스를 위하여!", nil, nil }, { "빛이 우리와 함께하기를!", nil, "rustre" }, { "스톰윈드의 성벽처럼 굳게!", nil, "rustre" }, { "정의가 칼끝에 깃들기를!", nil, "rustre" }, { "한 놈도 놓치지 마!", "rustre" } },
    victory = { { "이겼어!", "rustre" }, { "잘 버텼어.", "rustre" }, { "얼라이언스 만세!", nil, nil }, { "빛께 감사를.", nil, "rustre" }, { "스톰윈드의 깃발에 영광을!", nil, "rustre" }, },
    thanks = { { "신세 졌어.", "rustre" }, { "고마워.", "rustre" }, { "덕분이야.", "rustre" }, { "베푼 마음에 빛의 축복이 있기를.", nil, "rustre" }, { "훈장을 드려야 할 친절!", nil, "rustre noble mysterious" }, { "빛께서 이 선행을 굽어보시기를.", nil, "rustre" }, { "집안에 복이 깃들기를.", nil, "rustre" },
        { "덕 봤다. 고맙다.", "rustre" } },
    farewell = { { "잘 지내.", "rustre" }, { "또 보자.", "rustre" }, { "잘 가.", "rustre", "pnj" }, { "가는 길을 빛이 지켜 주기를.", nil, "pnj rustre" }, { "가는 걸음 무사하기를.", nil, "pnj rustre" }, { "가는 길이 왕의 큰길처럼 평탄하기를.", nil, "pnj rustre" }, { "다시 만날 그날까지, 빛과 함께.", nil, "rustre" }, { "빛의 가호가 늘 머물기를.", nil, "rustre" }, { "집과 일터에 평안이 깃들기를.", nil, "rustre" }, { "늘 무탈하기를.", nil, "rustre" }, { "늑대 조심하고 가라.", "rustre dehors", "pnj" } },
},
}

V.Orc = {
manners = {
    { "그러고는 낮게 으르렁거리듯 말한다", "rustre", nil, "voix mine", voiced = true },
},
speech = {
    greet = { { "어이, 반갑다!", "rustre" }, { "여기 있었군.", "rustre", "pnj" }, { "록타르!", nil, nil }, { "트롬카!", nil, nil }, { "힘과 명예를!", nil, "rustre" }, { "선조들의 눈길이 머물기를.", nil, "rustre" }, { "도끼날이 무뎌지지 않기를!", nil, "rustre" },
 },
    present = { { "난 {moi}. 오크다.", "rustre" }, { "{moi}(이)라고 불러라.", "rustre" }, { "호드의 {moi}!", nil, nil }, { "{moi}! 부족의 피를 이은 자!", nil, "rustre" }, { "오그리마의 {moi}. 힘과 명예를!", nil, "rustre" }, { "{moi}, 늑대의 벗.", nil, "rustre" },
        { "내 이름은 {moi}. 기억해 주면 좋고.", "rustre" } },
    friend = { { "다시 보니 좋군!", "rustre" }, { "잘 지냈냐?", "rustre" }, { "록타르! 전우의 귀환!", nil, nil }, { "선조들이 아직 부르지 않았으니 다행!", nil, "mort moimort rustre" }, { "피로 맺은 벗은 잊지 않는 법!", nil, "rustre" }, { "흉터가 늘어도 반가운 얼굴!", nil, "rustre" },
        { "살아 있었냐, 이 질긴 놈!", "rustre", "mort" } },
    toast = { { "자, 마시자!", "rustre" }, { "한 잔 받아라.", "rustre" }, { "호드를 위하여!", nil, nil }, { "선조들을 위하여!", nil, nil }, { "피와 천둥을 위하여!", nil, nil }, { "스랄 대족장을 위하여!", nil, nil }, },
    battle = { { "가자!", "rustre" }, { "정신 똑바로 차려.", "rustre" }, { "록타르 오가르!", nil, nil }, { "승리 아니면 죽음!", nil, "rustre" }, { "호드를 위하여!", nil, nil }, { "선조들이여, 굽어보소서!", nil, "rustre jovial" }, },
    victory = { { "이겼다!", "rustre" }, { "잘 싸웠다.", "rustre" }, { "록타르! 승리!", nil, nil }, { "호드에 영광을!", nil, "rustre" }, { "선조들도 흡족해할 싸움!", nil, "rustre" }, { "이 맛이지! 으하하!", "rustre" } },
    thanks = { { "잊지 않겠다.", "rustre" }, { "고맙다.", "rustre" }, { "네 덕이다.", "rustre" }, { "명예를 걸고 갚을 은혜!", nil, "rustre" }, { "명예를 아는 손길!", nil, "rustre" }, { "오크는 은혜를 잊지 않는 법!", nil, "rustre" }, { "베푼 손에 선조들의 축복이 있기를.", nil, "rustre" },
        { "빚졌다. 도끼가 필요하면 불러.", "rustre" } },
    farewell = { { "또 보자!", "rustre" }, { "잘 가라.", "rustre", "pnj" }, { "다음 사냥까지 강건하기를!", nil, "rustre" }, { "힘과 명예가 함께하기를!", nil, "rustre" }, { "선조들의 가호가 늘 함께하기를.", nil, "rustre" }, { "뜨거운 피가 식지 않기를!", nil, "mort rustre" }, { "선조들이 길을 지키기를.", nil, "pnj rustre" }, { "적에게 등 보일 일 없기를!", nil, "pnj rustre" }, { "가라. 몸조심하고.", "rustre", "pnj" } },
},
}

V.Troll = {
manners = {
    { "목에 건 부적을 만지작거리며", nil, nil, "main myeo" },
    { "그러고는 느긋하게 말한다", nil, nil, "voix", voiced = true },
},
speech = {
    greet = { { "여, 반갑다, 친구!", "rustre" }, { "여기서 보네, 친구.", "rustre", "pnj" }, { "로아의 가호가 있기를.", nil, "rustre" }, { "어이, 친구! 영혼은 안녕하고?", "rustre" }, { "로아가 굽어보기를!", nil, "rustre" }, { "정령들이 오늘을 보살펴 주기를.", nil, "nuit rustre soir" }, { "좋은 기운이 흐르는 만남!", nil, "rustre" },
        { "여, 친구! 별일 없지?", "rustre" } },
    present = { { "난 {moi}(이)야, 친구.", "rustre" }, { "{moi}(이)라고 불러.", "rustre" }, { "검은창 부족의 {moi}.", nil, nil }, { "{moi}! 로아가 아는 이름이지, 친구!", "rustre" }, { "센진 마을이 낳은 {moi}!", nil, "rustre" }, { "{moi}, 검은창의 자손.", nil, "rustre" },
        { "{moi}(이)야. 외워 두라고, 친구.", "rustre" } },
    friend = { { "오랜만이야, 친구!", "rustre" }, { "또 보네, 친구!", "rustre" }, { "잘 지냈어?", "rustre" }, { "로아가 다시 이어 준 재회!", nil, "rustre" }, { "오래된 친구, 돌아온 친구!", nil, "rustre" }, { "영혼끼리는 길을 잃지 않는 법.", nil, "rustre" }, { "이 반가운 얼굴!", nil, "rustre" },
        { "살아 있었어? 부두 마법이 먹혔네!", "rustre", "mort" } },
    toast = { { "자, 마시자고!", "rustre" }, { "한 잔 해치우자, 친구.", "rustre" }, { "검은창을 위하여!", nil, nil }, { "로아에게 첫 방울을!", nil, "rustre" }, { "볼진의 건강을 위하여!", nil, nil }, { "정령들도 한 모금, 우리도 한 모금!", nil, "rustre" }, { "쭉 마셔, 친구! 뱀술은 아니야.", "rustre" } },
    battle = { { "방심하지 마.", "rustre" }, { "가 보자고, 친구!", "rustre" }, { "조심하라고.", "rustre" }, { "로아의 이름으로!", nil, "rustre" }, { "로아가 창끝을 이끌기를!", nil, "rustre" }, { "적의 영혼이 먼저 떨기를.", nil, "rustre" }, },
    victory = { { "잘 끝났네, 친구.", "rustre" }, { "해냈어, 친구!", "rustre" }, { "잘 버텼네.", "rustre" }, { "로아에게 승리를!", nil, "rustre" }, { "로아가 웃을 만한 승리!", nil, "rustre" }, { "검은창의 창은 빗나가지 않는 법!", nil, "rustre" }, { "북을 울릴 만한 싸움!", nil, "rustre" }, },
    thanks = { { "신세 졌어, 친구.", "rustre" }, { "고맙다, 친구.", "rustre" }, { "덕분이야.", "rustre" }, { "로아가 갚아 주기를.", nil, "rustre" }, { "친구의 은혜는 뼈에 새기는 법.", nil, "rustre" }, { "좋은 정령이 늘 따르기를!", nil, "rustre" }, { "검은창은 빚을 잊지 않지, 친구.", "rustre" },
        { "고마워, 친구. 진짜로.", "rustre" } },
    farewell = { { "또 보자고.", "rustre" }, { "몸조심해, 친구.", "rustre" }, { "로아와 함께 걸어가기를.", nil, "pnj rustre" }, { "나쁜 부두 마법은 피해 가기를!", nil, "pnj rustre" }, { "정령이 길을 살펴 주기를.", nil, "pnj rustre" }, { "다시 만날 때까지, 친구.", nil, "rustre" }, { "로아의 가호가 늘 함께하기를.", nil, "rustre" }, { "좋은 정령이 늘 곁에 머물기를.", nil, "rustre" }, { "로아가 늘 웃어 주기를.", nil, "rustre" }, { "잘 가, 친구. 잡아먹히지 말고.", "rustre", "pnj" } },
},
}

V.Tauren = {
accent = "calm",
manners = {
    { "그러고는 낮은 목소리로 말한다", nil, "jovial", "voix", voiced = true, quiet = true },
},
speech = {
    greet = { { "만나서 반갑다.", "rustre" }, { "반갑다.", "rustre" }, { "얼굴 보니 반갑다.", "rustre", "pnj" }, { "대지모신의 인도가 있기를.", nil, "rustre" }, { "바람이 온화하게 불기를.", nil, "rustre" }, { "선조들의 지혜가 함께하기를.", nil, "rustre" }, { "발아래 땅이 늘 단단하기를.", nil, "rustre" },
        { "평원만큼 평안하기를.", nil, "rustre" } },
    present = { { "난 {moi}. 타우렌이다.", "rustre" }, { "{moi}(이)라고 불러라.", "rustre" }, { "타우렌의 {moi}.", nil, nil }, { "{moi}. 대지모신의 자식.", nil, "rustre" }, { "썬더 블러프의 바람을 맞고 자란 {moi}.", nil, "rustre" }, { "멀고어의 풀밭에서 온 {moi}.", nil, "rustre" },
        { "{moi}(이)다. 편하게 불러라.", "rustre" } },
    friend = { { "오랜만이다.", "rustre" }, { "다시 보니 좋다.", "rustre" }, { "잘 지냈느냐.", "rustre" }, { "대지모신께서 이어 주신 재회.", nil, "rustre" }, { "강물이 바다에서 만나듯 이어진 재회.", nil, "rustre" }, { "계절이 돌아 벗도 돌아오니 좋은 일.", nil, "rustre" }, { "가슴속 북이 울리는 반가움.", nil, "rustre" },
        { "오랜만이다. 뿔은 멀쩡하군.", "rustre tauren" } },
    toast = { { "자, 들어라.", "rustre" }, { "너를 위해 한 잔.", "rustre" }, { "대지모신을 위하여.", nil, nil }, { "선조들께 첫 잔을.", nil, "rustre" }, { "풀이 푸르게 자라기를.", nil, "rustre" }, { "곁에 선 벗들을 위하여.", nil, nil }, { "마셔라. 황소처럼.", "rustre" } },
    battle = { { "가자.", "rustre" }, { "서두르지 마라.", "rustre" }, { "대지모신께서 우리를 지키시기를.", nil, "rustre" }, { "선조들의 영혼이 곁에 서기를.", nil, "rustre" }, { "바위처럼 버티고 폭풍처럼 나아가기를.", nil, "rustre" }, { "땅을 위하여, 부족을 위하여.", nil, nil }, },
    victory = { { "끝났다.", "rustre" }, { "잘 버텼다.", "rustre" }, { "대지에 다시 평온이 오기를.", nil, "rustre" }, { "선조들께 감사를.", nil, "rustre" }, { "잘 버텼다. 작지 않은 싸움이었어.", "rustre" } },
    thanks = { { "잊지 않으마.", "rustre" }, { "고맙다.", "rustre" }, { "네 덕이다.", "rustre" }, { "베푼 손에 대지모신의 축복이 있기를.", nil, "rustre" }, { "뿌리처럼 깊이 남을 고마움.", nil, "rustre" }, { "선조들께 이름을 고할 만한 은혜.", nil, "rustre" }, { "마음에 늘 단비가 내리기를.", nil, "rustre" },
        { "고맙다. 진심이다.", "rustre" } },
    farewell = { { "또 보자.", "rustre" }, { "잘 가라.", "rustre", "pnj" }, { "바람이 등을 밀어 주기를.", nil, "pnj rustre" }, { "대지모신의 품처럼 평안하기를.", nil, "rustre" }, { "선조들의 지혜가 늘 머물기를.", nil, "rustre" }, { "마음의 불씨가 꺼지지 않기를.", nil, "rustre" }, { "선조들의 축복이 늘 함께하기를.", nil, "rustre" }, { "대지모신의 품 안에서 걷기를.", nil, "pnj rustre" }, { "선조들이 발걸음을 살피기를.", nil, "pnj rustre" }, { "지평선 너머에서 다시 만나기를.", nil, "pnj rustre" }, { "가라. 땅이 지켜 줄 거다.", "rustre", "pnj" } },
},
}

V.Scourge = {
accent = "calm",
manners = {
    { "그러고는 마른 목소리로 말한다", nil, "jovial", "voix", voiced = true, quiet = true },
},
speech = {
    greet = { { "만나서 반갑군.", "rustre" }, { "반갑다.", "rustre" }, { "여기서 보는군.", "rustre", "pnj" }, { "어둠의 여왕의 가호가 있기를.", nil, "rustre" }, { "죽음이 비켜 가기를.", nil, "rustre" }, { "어둠이 아늑하게 감싸기를.", nil, "rustre" }, { "두 번째 죽음만은 비켜 가기를.", "mort", "rustre" }, { "산 자도 죽은 자도 평안하기를.", nil, "rustre" }, { "부패가 더디기를.", "mort", "rustre" },
        { "아직 안 썩고 버티는군.", "rustre mort" } },
    present = { { "난 {moi}. 포세이큰이다.", "rustre" }, { "{moi}(이)라고 불러라.", "rustre" }, { "언더시티의 {moi}.", nil, nil }, { "{moi}. 무덤에서 돌아온 이름.", nil, "rustre" }, { "포세이큰, {moi}.", nil, "rustre" }, { "한때 묘비에 새겨졌던 이름, {moi}.", nil, "rustre" },
        { "{moi}(이)다. 유령은 아니야.", "rustre" } },
    friend = { { "오랜만이다.", "rustre" }, { "또 보는군.", "rustre" }, { "그럭저럭 지냈냐.", "rustre" }, { "무덤도 갈라놓지 못한 인연.", nil, "rustre" }, { "썩지 않은 것이 있다면 이 인연.", nil, "rustre" }, { "멎은 가슴이 다시 뛸 뻔한 반가움.", nil, "rustre noble mysterious" }, { "익숙한 뼈대, 잊을 리가.", nil, "rustre noble mysterious" },
        { "아직 팔다리 다 붙어 있냐?", "rustre" } },
    toast = { { "자, 들지.", "rustre" }, { "한 잔 받아.", "rustre" }, { "포세이큰을 위하여.", nil, nil }, { "우리를 버린 모든 것에 안녕을.", nil, "rustre" }, { "갈비뼈 사이로 새지 않기를.", nil, "rustre noble mysterious" }, { "어둠의 여왕을 위하여.", nil, nil }, { "마셔. 죽기밖에 더 하겠어.", "rustre" } },
    battle = { { "가지.", "rustre" }, { "조심해라.", "rustre" }, { "어둠의 여왕을 위하여.", nil, nil }, { "죽음이 적의 몫이기를.", nil, "rustre" }, { "스컬지든 누구든 앞을 막지 못하기를.", nil, "rustre" }, },
    victory = { { "값진 승리.", nil, "rustre" }, { "끝났군.", "rustre" }, { "그럭저럭 이겼어.", "rustre" }, { "어둠의 여왕께 승리를.", nil, "rustre" }, { "무덤 파는 수고는 남의 몫.", nil, "rustre noble mysterious" }, { "뼈 몇 개 잃고 이겼으면 남는 장사지.", "rustre" } },
    thanks = { { "잊지 않지.", "rustre" }, { "고맙다.", "rustre" }, { "덕을 봤어.", "rustre" }, { "뼈가 삭아도 남을 고마움.", nil, "rustre" }, { "이 친절, 썩지 않게 간직할 일.", nil, "rustre" }, { "산 자에게서도 드문 호의.", nil, "rustre" }, { "어둠이 곁을 아늑하게 지키기를.", nil, "rustre" },
        { "고맙다. 이 빚, 뼈에 새기지.", "rustre" } },
    farewell = { { "또 보게 되겠지.", "rustre" }, { "잘 가라.", "rustre", "pnj" }, { "어둠이 길을 감춰 주기를.", nil, "pnj rustre" }, { "무덤처럼 평온한 밤 되기를.", nil, "jour matin rustre" }, { "다음 밤에도 무사히 만나기를.", nil, "rustre" }, { "어둠이 늘 곁을 지키기를.", nil, "rustre" }, { "다시 만날 때까지 무사하기를.", nil, "rustre" }, { "어둠의 여왕의 가호가 늘 함께하기를.", nil, "rustre" }, { "어둠의 여왕의 눈길 아래 무사하기를.", nil, "pnj rustre" }, { "가다가 뼈 흘리지 마라.", "rustre", "pnj" } },
},
}

V.Skyborne = {
manners = {
    { "그러고는 조용히 말한다", nil, "jovial rustre", "voix", voiced = true, quiet = true },
},
speech = {
    greet = { { "만나서 반갑다.", "rustre" }, { "반갑다.", "rustre" }, { "여기서 다 보네.", "rustre", "pnj" }, { "맑은 바람이 함께하기를.", nil, "rustre" }, { "하늘이 늘 열려 있기를.", nil, "rustre" }, { "순풍 부는 날이 되기를.", nil, "nuit rustre soir" }, { "구름 걷힌 하루 되기를.", nil, "nuit rustre soir" }, { "바람이 좋은 소식을 실어 오기를.", nil, "rustre" },
        { "바람 따라 왔냐?", "rustre", "pnj" }, { "좋은 만남이 되기를.", nil, "rustre ami connu" } },
    present = { { "난 {moi}(이)야.", "rustre" }, { "{moi}(이)라고 불러.", "rustre" }, { "스카이본의 {moi}.", nil, nil }, { "제프라스 섬의 바람을 타고 온 {moi}.", nil, "rustre" }, { "{moi}. 하늘 아래 떠도는 이름.", nil, "rustre" }, { "바람이 먼저 아는 이름, {moi}.", nil, "rustre" },
        { "{moi}(이)다. 바람처럼 편하게 불러라.", "rustre" } },
    friend = { { "오랜만이야!", "rustre" }, { "다시 보니 좋네.", "rustre" }, { "잘 지냈냐?", "rustre" }, { "바람처럼 돌고 돌아 다시 이 자리.", nil, "rustre" }, { "흩어진 구름도 다시 모이는 법.", nil, "rustre" }, { "하늘이 다시 이어 준 만남.", nil, "rustre" }, { "그리던 바람 냄새!", nil, "rustre" }, { "다시 보니 반가운 얼굴!", nil, "rustre" }, { "오래 그리던 재회.", nil, "rustre" },
        { "어딜 날아다녔냐?", "rustre" } },
    toast = { { "자, 건배!", "rustre" }, { "한 잔 들어.", "rustre" }, { "드넓은 하늘을 위하여!", nil, nil }, { "제프라스 섬을 위하여!", nil, nil }, { "바람의 벗들을 위하여!", nil, nil }, { "추락 없는 앞날을 위하여!", nil, nil }, { "오늘의 만남을 위하여!", nil, "nuit" }, { "먼 고향의 벗들을 위하여!", nil, nil }, { "마셔! 구름보다 가벼워질 거다.", "rustre" } },
    battle = { { "가자!", "rustre" }, { "조심해.", "rustre" }, { "폭풍이 우리 편이기를!", nil, "rustre" }, { "바람처럼 빠르게!", nil, "rustre" }, { "하늘이 지켜보는 싸움!", nil, "rustre" }, { "돌풍이 적의 눈을 가리기를!", nil, "rustre" }, { "모두 무사하기를.", nil, "rustre" }, { "한바탕 휩쓸어 버리자!", "rustre" } },
    victory = { { "해냈다!", "rustre" }, { "잘 끝났어.", "rustre" }, { "폭풍은 지나갔다!", nil, "rustre" }, { "하늘에 영광을!", nil, "rustre" }, { "값진 승리!", nil, "rustre" }, { "바람이 승전보를 실어 가기를.", nil, "rustre" }, { "바람도 기뻐할 승리!", nil, "rustre" }, { "싹 날려 버렸군!", "rustre" } },
    thanks = { { "신세 졌어.", "rustre" }, { "고맙다.", "rustre" }, { "덕분이야.", "rustre" }, { "이 고마움이 순풍으로 돌아가기를.", nil, "rustre" }, { "바람이 이 선행을 멀리 전하기를.", nil, "rustre" }, { "머리 위에 먹구름 없기를.", nil, "rustre" }, { "오래 기억할 고마움.", nil, "rustre" }, { "깃털처럼 가벼이 넘길 수 없는 은혜.", nil, "rustre" },
        { "고맙다. 바람에 걸고, 빚 하나 졌다.", "rustre" } },
    farewell = { { "또 보자.", "rustre" }, { "잘 가.", "rustre", "pnj" }, { "바람이 다시 이끌어 주기를.", nil, "rustre" }, { "가는 길마다 순풍이 불기를.", nil, "pnj rustre" }, { "구름 너머에서 또!", nil, "rustre" }, { "다시 만날 그날까지.", nil, "rustre" }, { "늘 평안하기를.", nil, "rustre" }, { "하늘길이 평온하기를.", nil, "pnj rustre" }, { "바람에 날려 가지 마라.", "rustre", "pnj" } },
},
}

-- The same peoples in each tone's own speech level: noble, mysterious, jovial. A shout is not for the mysterious.
local BY_TONE = {
    Dwarf = {
        greet = { "아이언포지의 인사를 드립니다.", "모루 소리가 그리운 날이구려.", { "따끈한 화롯가만큼 반가워요!", "chaud" } },
        present = { "아이언포지에서 온 {moi}입니다.", "{moi}(이오/요). 산에서 왔소.", "아이언포지의 {moi}(이에요/예요)!" },
        friend = { { "수염을 걸고, 무척 반갑습니다.", "moifemme" }, "돌은 잊지 않는 법이라 했소.", "맥주보다 반가운 얼굴이에요!" },
        toast = { "산 아래 선조들께 이 잔을 올립니다.", "맥주는 거짓말을 하지 않소.", "거품 꺼지기 전에 마셔요!" },
        battle = { "카즈 모단의 이름으로 함께 싸우겠습니다.", "바위는 먼저 움직이지 않는 법이오.", "망치 나갑니다, 비켜 주세요!" },
        victory = { "산에 부끄럽지 않은 싸움이었습니다.", { "바위는 오늘도 버텼소.", "nuit" }, "이긴 날 맥주가 제일 맛있어요!" },
        thanks = { "드워프는 은혜를 잊지 않습니다.", "돌에 새겨 두겠소.", "맥주 한 통 빚졌어요!" },
        farewell = { { "화롯불 곁에서 다시 뵙겠습니다.", "chaud" }, "화롯가에서 다시 볼 날이 있을 것이오.", { "넘어지지 말고 조심히 가요!", "pnj" } },
    },
    Gnome = {
        greet = { "놈리건의 예법으로 인사드립니다.", "계산에 없던 만남이구려.", { "오늘 톱니가 잘 돌아가요!", "nuit" } },
        present = { "놈리건의 {moi}입니다.", "{moi}(이오/요). 나머지는 설계도에 없소.", "저는 노움 {moi}(이에요/예요)!" },
        friend = { "다시 뵙게 되어 정말 기쁩니다.", "확률이 우리를 다시 묶었구려.", "제 계산보다 빨리 만났네요!" },
        toast = { "놈리건의 앞날에 이 잔을 올립니다.", "거품 속에도 공식은 있는 법이오.", { "안 터지는 저녁에 건배해요!", "matin jour" } },
        battle = { "계산한 대로 움직이겠습니다.", "태엽은 이미 감겼소.", "버튼 누를 준비 됐어요!" },
        victory = { "훌륭한 실험 결과였습니다.", "오차는 있었으나 답은 맞았소.", "우와, 진짜로 작동했어요!" },
        thanks = { "베풀어 주신 도움을 기록해 두겠습니다.", "이 빚은 장부에 적어 두었소.", "톱니 하나 선물하고 싶어요!" },
        farewell = { "다음 실험 때 다시 뵙겠습니다.", "태엽이 다 풀리기 전에 가야겠소.", { "버튼 조심하면서 가요!", "pnj" } },
    },
    NightElf = {
        greet = { "엘룬의 이름으로 인사드립니다.", { "별들이 이 만남을 알고 있었소.", "jour matin" }, "달빛처럼 반가워요!" },
        present = { "다르나서스에서 온 {moi}입니다.", { "{moi}(이오/요). 달은 이 이름을 아오.", "jour matin" }, "저는 칼도레이 {moi}(이에요/예요)!" },
        friend = { "오랜 세월 끝에 다시 뵙습니다.", "달은 기울어도 인연은 남는 법이오.", "나무가 자랄 만큼 오랜만이에요!" },
        toast = { "엘룬께 첫 잔을 올립니다.", { "달은 잔 속에도 뜨는 법이오.", "jour matin" }, { "달빛 한 잔 나눠요!", "jour matin" } },
        battle = { "엘룬께서 함께하시리라 믿습니다.", "그림자는 소리를 내지 않소.", { "달이 우리 편이에요!", "jour matin" } },
        victory = { "엘룬께 감사를 올려야겠습니다.", { "달이 모두 지켜보았소.", "jour matin" }, { "해냈어요, 달도 지켜봤을 거예요!", "jour matin" } },
        thanks = { "천 년이 지나도 잊지 않겠습니다.", { "별들이 오늘 일을 적어 두었소.", "jour matin" }, "마음이 달빛처럼 환해졌어요!" },
        farewell = { "달이 다시 차면 뵙겠습니다.", { "밤이 부르니 가야겠소.", "jour matin" }, { "달빛 따라 조심히 가요!", "pnj jour matin" } },
    },
    Human = {
        greet = { "빛의 이름으로 인사드립니다.", "빛은 뜻 없는 만남을 주지 않소.", "빛의 인사를 드려요!" },
        present = { "스톰윈드의 {moi}입니다.", "{moi}(이오/요). 빛 아래 숨길 것은 없소.", "스톰윈드에서 온 {moi}(이에요/예요)!" },
        friend = { "빛께서 다시 뵙게 해 주셨습니다.", "길은 돌아도 결국 만나는 법이오.", "살아서 보니 정말 좋아요!" },
        toast = { "국왕 폐하께 이 잔을 올립니다.", "잔이 차면 진심도 나오는 법이오.", "스톰윈드를 위해 쭉 마셔요!" },
        battle = { "얼라이언스를 위해 싸우겠습니다.", "빛은 가장 어두운 곳을 비추오.", "빛이 함께해요, 가요!" },
        victory = { "빛의 도우심에 감사드립니다.", "빛이 이번에도 외면하지 않았소.", "얼라이언스가 해냈어요!" },
        thanks = { "은혜를 베푸신 그대에게 빛의 축복이 있기를 빕니다.", "선행은 빛이 먼저 아는 법이오.", "빛의 복을 듬뿍 받으세요!" },
        farewell = { "빛 가운데 다시 뵙겠습니다.", "다음 종이 울리기 전에 가야겠소.", { "빛과 함께 잘 가요!", "pnj" } },
    },
    Orc = {
        greet = { "힘과 명예를 담아 인사드립니다.", "선조들이 이 만남을 보고 있소.", "힘이 넘쳐 보여요!" },
        present = { "오그리마의 {moi}입니다.", "{moi}(이오/요). 선조들은 이미 아오.", "호드의 {moi}(이에요/예요)!" },
        friend = { { "살아서 다시 뵈니 영광입니다.", "mort moimort" }, "전우의 길은 다시 만나는 법이오.", "전우가 돌아왔어요!" },
        toast = { "선조들께 이 잔을 바칩니다.", "술잔 앞에선 흉터도 말을 하오.", "호드를 위해 쭉 마셔요!" },
        battle = { "명예롭게 싸우겠습니다.", "도끼는 말보다 정직하오.", "놈들에게 본때를 보여 줘요!" },
        victory = { "선조들께 부끄럽지 않은 승리였습니다.", "선조들이 고개를 끄덕였을 것이오.", "우리가 이겼어요!" },
        thanks = { "이 은혜는 명예를 걸고 갚겠습니다.", "오크는 진 빚을 잊지 않소.", "도끼 쓸 일 있으면 불러 주세요!" },
        farewell = { "힘과 명예가 함께하시기를 빕니다.", "선조들이 가리키는 길로 가야겠소.", { "조심해서 가요!", "pnj" } },
    },
    Troll = {
        greet = { "로아의 인사를 전합니다.", "정령들이 그대 얘기를 속삭였소.", "좋은 기운이 팍팍 와요, 친구!" },
        present = { "검은창 부족의 {moi}입니다.", "{moi}(이오/요). 로아는 벌써 아오.", "센진에서 온 {moi}(이에요/예요)!" },
        friend = { "다시 뵙게 해 준 로아께 감사드립니다.", "영혼은 돌아오는 길을 아오.", "이게 누구예요!" },
        toast = { "첫 방울은 로아께 올립니다.", "술 속에서 정령이 말을 거는구려.", "한잔해요, 친구!" },
        battle = { "검은창의 이름으로 싸우겠습니다.", "로아가 창끝을 지켜보고 있소.", "창 맛을 보여 줘요!" },
        victory = { "로아께 승리를 바칩니다.", "정령들이 웃고 있소.", "북 치고 춤출 일이에요!" },
        thanks = { "이 은혜는 뼈에 새기겠습니다.", "좋은 일은 정령이 기억하오.", "진짜 고마워요!" },
        farewell = { "로아의 가호 속에 다시 뵙겠습니다.", "정령이 부르니 가야겠소.", "나쁜 부두 마법 조심해요, 친구!" },
    },
    Tauren = {
        greet = { "대지모신의 이름으로 인사드립니다.", "바람이 먼저 소식을 전하더구려.", "평원 바람처럼 반가워요." },
        present = { "썬더 블러프의 {moi}입니다.", "{moi}(이오/요). 대지가 아는 이름이오.", "멀고어에서 온 {moi}(이에요/예요)." },
        friend = { "다시 뵙게 되니 마음이 놓입니다.", "강은 돌아도 바다에서 만나는 법이오.", "보고 싶었어요." },
        toast = { "선조들께 첫 잔을 올립니다.", "대지는 엎지른 술도 받아 주는 법이오.", "다 같이 한잔해요." },
        battle = { "대지를 지키기 위해 싸우겠습니다.", "폭풍 전의 평원은 고요한 법이오.", "제 뿔에 부딪히지 않게 조심해요." },
        victory = { "대지모신께 감사를 올립니다.", "균형이 제자리를 찾았소.", "다 같이 버텨 냈어요." },
        thanks = { "베풀어 주신 마음을 잊지 않겠습니다.", "뿌리는 비를 기억하는 법이오.", "마음이 든든해졌어요." },
        farewell = { "대지모신의 품에서 다시 뵙겠습니다.", { "해가 기우는 쪽으로 가야겠소.", "nuit matin" }, { "바람 따라 살펴 가요.", "pnj" } },
    },
    Scourge = {
        greet = { "언더시티의 예를 갖춰 인사드립니다.", "무덤 밖에서 만나는구려.", "아직 안 썩었어요, 반가워요." },
        present = { "언더시티의 {moi}입니다.", "{moi}(이오/요). 한 번 죽은 이름이오.", "저는 포세이큰 {moi}(이에요/예요)." },
        friend = { "다시 뵙게 되어 다행입니다.", "죽음도 이 인연은 못 끊었구려.", "뼈에 사무치게 보고 싶었어요." },
        toast = { "어둠의 여왕께 이 잔을 올립니다.", "산 자의 술맛은 잊은 지 오래요.", "술이 좀 새도 이해해 주세요." },
        battle = { "어둠의 여왕을 위해 싸우겠습니다.", "죽음은 내 편이오.", "한 번 죽어 봤으니 안 무서워요." },
        victory = { "어둠의 여왕께 바칠 승리입니다.", { "무덤이 오늘 붐비겠구려.", "nuit" }, "뼈 하나 안 빠지고 이겼어요." },
        thanks = { "이 호의는 썩지 않게 간직하겠습니다.", "죽은 자도 빚은 기억하오.", "멎은 가슴이 따뜻해졌어요." },
        farewell = { "다음 밤에 다시 뵙겠습니다.", { "어둠이 짙어지니 가야겠소.", "jour matin" }, { "뼈 조심해서 가요.", "pnj" } },
    },
    Skyborne = {
        greet = { "하늘의 인사를 전해 드립니다.", "바람이 그대를 먼저 알려 주었소.", "만나서 정말 반가워요!" },
        present = { "제프라스 섬에서 온 {moi}입니다.", "{moi}(이오/요). 바람이 실어 온 이름이오.", "저는 스카이본 {moi}(이에요/예요)!" },
        friend = { "바람이 다시 뵙게 해 주었습니다.", "흩어진 구름도 때가 되면 모이오.", "날아갈 듯 반가워요!" },
        toast = { "드넓은 하늘에 이 잔을 올립니다.", "구름은 잔 속에 머물지 않는 법이오.", "바람처럼 시원하게 마셔요!" },
        battle = { "폭풍처럼 함께 나아가겠습니다.", "바람이 방향을 바꾸고 있소.", "휙 날려 버려요!" },
        victory = { "하늘에 부끄럽지 않은 싸움이었습니다.", "폭풍은 제 갈 길을 갔소.", "하늘에 대고 자랑해요!" },
        thanks = { "베풀어 주신 도움을 잊지 않겠습니다.", "바람은 받은 것을 돌려주는 법이오.", "마음이 둥실 떠올라요!" },
        farewell = { "순풍 부는 날 다시 뵙겠습니다.", "바람이 바뀌니 떠나야겠소.", { "날려 가지 말고 잘 가요!", "pnj" } },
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
    ui = ui,
    tones = { noble = "품위 있는", rustre = "거친", mysterious = "신비로운", jovial = "쾌활한" },
    gestures = { present = "자기소개", greet = "인사", friend = "재회", toast = "건배", battle = "전투 전", victory = "전투 후",
        thanks = "감사", farewell = "작별", npc = "인사" },
    emotes = { WAVE = "손 흔들기", BOW = "절하기", SALUTE = "경례", SMILE = "미소", BLUSH = "얼굴 붉히기", LAUGH = "웃기",
        GRIN = "씩 웃기", ROLLEYES = "어이없어하기", SHRUG = "어깨 으쓱", THANK = "감사", YW = "천만에", COMFORT = "위로",
        PAT = "토닥이기", DANCE = "춤", GLARE = "노려보기", CALM = "진정시키기", NOD = "끄덕임", AGREE = "동의", SIGH = "한숨",
        NO = "거절", CONFUSED = "어리둥절" },
    kinds = { greeting = "인사", respect = "경의", farewell = "작별", kindness = "미소", joke = "농담", mockery = "조롱",
        praise = "칭찬", thanks = "감사 인사", affection = "애정", distress = "괴로움", comfort = "위로", dance = "춤",
        hostility = "적의", rudeness = "무례", fear = "두려움, 경계", looks = "시선", talk = "대화", disagree = "반대",
        requests = "부탁", silly = "장난", drinks = "술", other = "기타" },
    salutations = { "좋은 날", "좋은 저녁" },
    catalog = catalog,
    character = character,
    characterFrame = { "다들 %s 사람이라고 한다.", "누가 봐도 %s 사람이다." },
    enemy = { Alliance = "호드", Horde = "얼라이언스" },
    unknownFace = "이 근방에서는 아직 낯선 얼굴.",
    grammar = grammar,
    roles = roles,
    pieces = P,
    voices = V,
    accents = {
        rules = { calm = { { "%?!", "?" }, { "!", "." } } },
        tones = { calm = { noble = true, rustre = true, mysterious = true, jovial = true } },
    },
})

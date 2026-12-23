local _, FRP = ...

-- Korean (koKR): the legend, told by people of the world.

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
-- The deed as the character names it, in the journal.
catalog.q_deeprun_rats.matter = "깊은굴 지하철의 쥐 떼"
catalog.q_vancleef.matter = "밴클리프의 최후"

local character = {
    [1] = { [1] = "올곧고 충직한", [0] = "선하고 너그러운", [-1] = "너그럽지만 굽힐 줄 모르는" },
    [0] = { [1] = "질서를 중히 여기는", [-1] = "속을 종잡을 수 없는" },
    [-1] = { [1] = "차갑고 가차 없는", [0] = "양심의 가책을 모르는", [-1] = "법도 도리도 없는 위험한" },
}

FRP.addLanguage("ko", {
    catalog = catalog,
    character = character,
    characterFrame = { "다들 %s 사람이라고 한다.", "누가 봐도 %s 사람이다." },
    enemy = { Alliance = "호드", Horde = "얼라이언스" },
    unknownFace = "이 근방에서는 아직 낯선 얼굴.",
})

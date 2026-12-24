local _, FRP = ...
if FRP.lang ~= "en" then return end -- the other languages have their own

-- Pieces that suit the moment, English: the weather, the gear worn, a fight just over, a return from the dead. Same
-- format as Pieces.lua; each is added to the lists of the gestures it goes with. "greet" also stands for the
-- introduction and for the NPCs, whose pieces are the same.
-- An act or a manner that names a piece of gear needs its flag: the addon knows what is worn, not what is shown.

local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local add = FRP.addPieces("en")

---------------------------------------------------------------- Rough
add("rough", MEET, "acts", {
    { "shakes [himself|herself] like a wet hound in front of {target}", "rain", "mounted", "body face", weak = true, w = 3 },
    { "flicks the rain off [his|her] fingers and waves at {target}", "rain", nil, "hand", w = 3 },
    { "thumps the snow off [his|her] shoulders and nods to {target}", "snow", nil, "hand head", w = 3 },
    { "stamps the snow off beside {target}", "snow", "mounted", "body", weak = true, w = 3 },
    { "spits out a mouthful of grit and nods at {target}", "sand", nil, "voice head", w = 3 },
    { "squints through the blowing sand and waves at {target}", "sand", nil, "eyes hand", w = 3 },
    { "wipes [his|her] blade on [his|her] thigh and turns to {target}", "sword afterfight", "mounted", "hand body", weak = true, w = 3 },
    { "plants [his|her] mace head-down and nods to {target}", "mace", "mounted", "hand head" },
    { "slings [his|her] axe over a shoulder and eyes {target}", "axe", nil, "hand eyes", weak = true },
    { "leans on [his|her] staff and eyes {target}", "staff", "mounted", "hand eyes", weak = true },
    { "bangs a fist on [his|her] shield at the sight of {target}", "shield", nil, "hand eyes" },
    { "raps [his|her] helmet in greeting to {target}", "helmet", nil, "hand" },
    { "hooks [his|her] thumbs in [his|her] belt and nods to {target}", "belt", nil, "hand head" },
    { "tugs off a glove with [his|her] teeth and waves at {target}", "gloves", nil, "hand voice" },
})
add("rough", LEAVE, "acts", {
    { "wrings out [his|her] beard in front of {target}", "rain beard", nil, "hand", weak = true, w = 3 },
    { "blows out [his|her] cheeks and turns to {target}", "afterfight", "selfundead mounted", "body voice", weak = true, w = 2 },
    { "knocks the mud off [his|her] boots beside {target}", "rain boots", "mounted selftauren selftroll", "body", weak = true, w = 3 },
})
add("rough", "battle", "acts", {
    { "hefts [his|her] mace and glances at {target}", "mace", nil, "hand eyes", weak = true },
    { "spits on the edge of [his|her] axe and nods to {target}", "axe", nil, "hand voice head" },
    { "draws [his|her] blade and takes [his|her] place beside {target}", "sword", "mounted", "hand body" },
    { "bangs [his|her] shield and jerks [his|her] head for {target} to follow", "shield", nil, "hand head" },
    { "cinches [his|her] belt and nods to {target}", "belt", nil, "hand head" },
    { "spins [his|her] dagger once and winks at {target}", "dagger", nil, "hand face eyes" },
})
add("rough", ALL, "manners", {
    { "dripping all over", "rain", nil, "body", w = 3 },
    { "not giving a damn about the rain", "rain", nil, "face", w = 3 },
    { "blowing into [his|her] hands", "snow", "selfundead", "hand voice", w = 3 },
    { "brushing the snow out of [his|her] beard", "snow beard", nil, "hand", w = 3 },
    { "rubbing the grit from [his|her] eyes", "sand", nil, "hand eyes", w = 3 },
    { "spitting out sand", "sand", nil, "voice", w = 3 },
    { "wiping the sweat off [his|her] brow", "afterfight", "selfundead rain helmet", "hand", w = 2 },
    { "patting [himself|herself] down to check it's all there", "returned", nil, "hand", w = 2 },
    { "scraping [his|her] boots on a rock", "rain boots", "mounted selftauren selftroll", "body", w = 3 },
    { "slapping [his|her] gloves together", "snow gloves", nil, "hand", w = 3 },
})
add("rough", MEET, "speech", {
    { "Filthy weather, eh?", "rain", w = 3 }, { "I'm soaked to the bone.", "rain", "selfundead", w = 3 }, { "Only the ducks are happy.", "rain", w = 3 },
    { "My beard weighs double.", "rain beard", w = 3 }, { "This lot's gonna rust, you watch.", "rain metal", w = 3 },
    { "Wet right through to my drawers.", "rain", w = 3 },
    { "Can't feel my toes.", "snow", "selfundead selftauren", w = 3 }, { "Weather for staying by the fire.", "snow", w = 3 }, { "Reminds me of home.", "snow selfdwarf", w = 3 },
    { "Snow down my neck. Lovely.", "snow", "selfundead", w = 3 },
    { "I've got sand in my teeth.", "sand", w = 3 }, { "Blasted sand gets everywhere.", "sand", w = 3 }, { "Can't see my own nose in this.", "sand", w = 3 },
    { "Pardon the stink, I've just had a scrap.", "afterfight", w = 2 }, { "Got a bit lively just now.", "afterfight", w = 2 }, { "Still got the shakes from that one.", "afterfight", "selfundead", w = 2 },
    { "Death didn't want me.", "returned", "selfundead", w = 2 }, { "I've come back a long way. A real long way.", "returned", w = 2 },
    { "Seen the other side. Poorly lit.", "returned", "selfundead", w = 2 }, { "Died again. You get used to it.", "returned selfundead", w = 3 },
    { "Turns out I'm too stubborn to stay dead.", "returned", "selfundead", w = 2 },
    { "This helmet's cooking my head.", "helmet hot", "selfundead", w = 2 },
    { "Gear's heavy, but it kept me whole.", "metal", w = 2 },
})
add("rough", "toast", "speech", {
    { "At least this rain you can drink.", "rain", w = 3 }, { "This'll thaw the pipes.", "snow", "selfundead", w = 3 }, { "Only thing that shifts the sand.", "sand", w = 3 },
    { "Goes down easy after a punch-up.", "afterfight", w = 2 }, { "To my health. I've had need of it.", "returned", "selfundead", w = 2 },
    { "Cover your drink, the sky's watering it.", "rain", w = 3 }, { "Drink fast, before it freezes.", "snow", w = 3 },
})
add("rough", "battle", "speech", {
    { "Watch it, it's slippery.", "rain", w = 3 }, { "Least it'll warm us up.", "snow", "selfundead", w = 3 }, { "Swing at the noise, you can't see a thing.", "sand", w = 3 },
    { "My mace is getting bored.", "mace" }, { "My axe is thirsty.", "axe" }, { "Blade's ready. So am I.", "sword" }, { "Get behind my shield.", "shield", "warrior outofreach" },
    { "This time I'm skipping the dying part.", "returned", w = 2 },
    { "Wet through and short-tempered. Perfect.", "rain", w = 3 }, { "Another one? I've only just put my fists down.", "afterfight", w = 2 },
    { "Arm's still warm. Let's go.", "afterfight", "selfundead", w = 2 },
})
add("rough", "victory", "speech", {
    { "Rain'll do the washing up.", "rain", w = 3 }, { "Good. I'm nearly warm now.", "snow", "selfundead", w = 3 }, { "I ate more sand than punches.", "sand", w = 3 },
    { "That mace earned its keep.", "mace" }, { "My axe did the talking.", "axe" }, { "This shield's had worse.", "shield" },
    { "My blade's due a sharpening after that.", "sword" }, { "Snow's cooling my knuckles for free.", "snow", "selfundead", w = 3 },
})
add("rough", "thanks", "speech", {
    { "Thanks. In this weather and all.", "rain", w = 3 }, { "Thanks. I had one foot in the grave.", "returned", "selfundead npc", w = 2 },
    { "Much obliged. That's me warmed up a bit.", "snow", "selfundead", w = 3 },
})
add("rough", "farewell", "speech", {
    { "Get under cover, it's coming down.", "rain", "mounted", w = 3 }, { "Get inside before you rust solid.", "rain armored", "npc", w = 3 }, { "Wrap up, it's coming down thick.", "snow", nil, w = 3 },
    { "Keep your eyes screwed up in this muck.", "sand", "innkeeper", w = 3 }, { "I've punched enough for one day.", "afterfight", w = 2 },
    { "Try not to die. It's a long walk back.", "returned", "npc undead", w = 2 },
    { "I'm off before I drown. So long.", "rain", w = 3 }, { "Don't stand still, you'll turn into a snowman.", "snow", "npc", w = 3 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "shakes the rain from [his|her] cloak and salutes {target}", "rain cloak", nil, "hand", w = 3 },
    { "greets {target} with head high despite the downpour", "rain", nil, "head", w = 3 },
    { "brushes the snow from [his|her] cloak and greets {target}", "snow cloak", nil, "hand", w = 3 },
    { "bows to {target} amid the falling snow", "snow", "mounted", "body", w = 3 },
    { "lowers the hand shielding [his|her] eyes and salutes {target}", "sand", nil, "hand face", w = 3 },
    { "returns [his|her] blade to its sheath and salutes {target}", "sword afterfight", nil, "hand", w = 3 },
    { "lowers [his|her] mace and salutes {target}", "mace afterfight", nil, "hand", w = 3 },
    { "removes [his|her] helmet to greet {target}", "helmet", nil, "hand", w = 2 },
    { "raises [his|her] shield to [his|her] breast and salutes {target}", "shield", nil, "hand" },
    { "puts back [his|her] hood to greet {target}", "hood", nil, "hand head" },
})
add("noble", MEET, "acts", {
    { "shelters {target} from the rain under a fold of [his|her] cloak", "rain cloak", "mounted npc selfshort present outofreach", "hand contact", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "covers {target} with [his|her] shield", "shield", "mounted outofreach", "hand body", w = 2 },
    { "draws [his|her] blade and salutes {target}", "sword", nil, "hand" },
    { "raises [his|her] mace and signals to {target}", "mace", nil, "hand" },
    { "grounds [his|her] staff and nods gravely to {target}", "staff", "mounted", "hand head" },
    { "lifts [his|her] axe in salute to {target}", "axe", nil, "hand" },
})
add("noble", ALL, "manners", {
    { "drawing [his|her] cloak against the rain", "rain cloak", nil, "hand", w = 3 },
    { "uncomplaining in the rain", "rain", nil, "face", w = 3 },
    { "drawing [his|her] cloak close", "snow cloak", nil, "hand", w = 3 },
    { "shading [his|her] eyes from the sand", "sand", nil, "hand eyes", w = 3 },
    { "setting [his|her] helmet straight", "helmet", nil, "hand" },
    { "with the gravity of one returned from far away", "returned", nil, "face", w = 2 },
    { "as the snow settles on [his|her] shoulders", "snow", nil, "body", w = 3 },
    { "smoothing the fingers of [his|her] glove", "gloves", nil, "hand" },
})
add("noble", LEAVE, "manners", {
    { "gathering [his|her] composure", "afterfight", nil, "face", w = 2 },
    { "easing [his|her] shield down", "shield afterfight", "mounted", "hand", w = 2 },
    { "straightening [his|her] belt after the fray", "belt afterfight", nil, "hand", w = 2 },
})
add("noble", MEET, "speech", {
    { "A sorry sky for a meeting.", "rain", w = 3 }, { "You ought to find shelter.", "rain", w = 3 }, { "No rain could spoil the pleasure of seeing you.", "rain", w = 3 },
    { "Snow brings a peace to all things.", "snow", w = 3 }, { "Such cold calls for a shared fire.", "snow", "selfundead", w = 3 }, { "This sand respects no one.", "sand", w = 3 },
    { "Forgive my appearance. I come straight from a fight.", "afterfight", w = 2 },
    { "Death has given me back. I know the worth of it.", "returned", "selfundead", w = 2 },
    { "I return from afar, and your face does me good.", "returned", w = 2 },
    { "The Light had not finished with me.", "returned selfpaladin", w = 3 },
    { "Were it not for this sand, I would see you better.", "sand", w = 3 },
    { "Grant me a moment. The fight is scarcely over.", "afterfight", w = 2 },
    { "I did not expect to stand among the living again so soon.", "returned", "selfundead", w = 2 },
})
add("noble", "toast", "speech", {
    { "May this drink make us forget the rain.", "rain", w = 3 }, { "Let this serve us for a hearth.", "snow", "selfundead", w = 3 },
    { "To those who fought.", "afterfight", w = 2 }, { "To life, which has been restored to me.", "returned", "selfundead", w = 2 },
    { "May this wash the dust from our throats.", "sand", w = 3 },
})
add("noble", "battle", "speech", {
    { "The rain shall not stop us.", "rain", w = 3 }, { "May this cold keep our heads clear.", "snow", "selfundead", w = 3 }, { "Stay close, lest the sand part us.", "sand", w = 3 },
    { "My shield shall cover you.", "shield", "outofreach", w = 2 }, { "My blade is at your service.", "sword" }, { "May my mace strike true.", "mace" },
    { "I have looked upon death. I fear it no longer.", "returned", "selfundead", w = 2 },
    { "My axe stands with you.", "axe" }, { "Once more. I am not yet spent.", "afterfight", w = 2 },
})
add("noble", "victory", "speech", {
    { "Let the rain wash what must be washed.", "rain", w = 3 }, { "The snow will soon cover all this.", "snow", w = 3 }, { "The sand will soon erase our tracks.", "sand", w = 3 },
    { "My shield held, and so did we.", "shield" }, { "My blade has done its duty.", "sword" },
})
add("noble", "thanks", "speech", {
    { "Thank you. And in such weather.", "rain", w = 3 }, { "Thank you. One sees things differently, having come back.", "returned", w = 2 },
    { "Your kindness warms better than a fire. Thank you.", "snow", "selfundead", w = 3 },
})
add("noble", "farewell", "speech", {
    { "May the rain soon cease for you.", "rain", w = 3 }, { "May the snow spare you.", "snow", w = 3 }, { "Cover your face. This sand is without mercy.", "sand", w = 3 },
    { "Cherish each day. I know what it is worth.", "returned", "undead", w = 2 },
    { "I must go and rest. Farewell.", "afterfight", w = 2 }, { "Keep dry, if the sky allows it.", "rain", w = 3 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "steps out of the rain before {target}", "rain", "mounted", "body face", weak = true, w = 3 },
    { "lets the rain run down [his|her] face while watching {target}", "rain", "headgear", "face eyes", weak = true, w = 3 },
    { "halts in the falling snow a few paces from {target}", "snow", "mounted", "body", weak = true, w = 3 },
    { "lets a snowflake melt in [his|her] palm as [he|she] regards {target}", "snow", "selfundead gloves", "hand eyes", weak = true, w = 3 },
    { "emerges from the swirling sand before {target}", "sand", "mounted", "body", weak = true, w = 3 },
    { "slowly wipes [his|her] blade under {target}'s gaze", "sword afterfight", nil, "hand", weak = true, w = 3 },
    { "turns [his|her] dagger over in [his|her] fingers while watching {target}", "dagger", nil, "hand eyes", weak = true, w = 2 },
    { "tips [his|her] staff toward {target}", "staff", nil, "hand", w = 2 },
    { "salutes {target} from the depths of [his|her] hood", "hood", nil, "hand" },
    { "draws [his|her] cloak aside just enough to nod to {target}", "cloak", nil, "hand head" },
    { "touches a gloved finger to [his|her] lips at {target}", "gloves", nil, "hand face" },
})
add("mysterious", "battle", "acts", {
    { "draws [his|her] blade without a whisper and looks to {target}", "sword", nil, "hand eyes", weak = true },
    { "readies [his|her] dagger and gives {target} a thin smile", "dagger", nil, "hand face", w = 2 },
    { "traces a circle with the tip of [his|her] staff before {target}", "staff", "mounted", "hand", weak = true, w = 2 },
    { "settles [his|her] hood and nods to {target}", "hood", nil, "hand head", w = 2 },
    { "tests the edge of [his|her] axe beside {target}", "axe", nil, "hand", weak = true, w = 2 },
})
add("mysterious", ALL, "manners", {
    { "as though the rain did not exist", "rain", nil, "face", w = 3 },
    { "without so much as a shiver", "snow", nil, "body", w = 3 },
    { "letting the snow whiten [his|her] shoulders", "snow", nil, "body", w = 3 },
    { "unbothered by the sand", "sand", nil, "face", w = 3 },
    { "toying with [his|her] dagger", "dagger", nil, "hand" },
    { "drawing a finger along [his|her] blade", "sword", nil, "hand" },
    { "with a gaze still far away", "returned", nil, "eyes", w = 2 },
    { "peering out from under [his|her] dripping hood", "rain hood", nil, "eyes", w = 3 },
    { "narrowing [his|her] eyes to slits against the grit", "sand", nil, "eyes", w = 3 },
})
add("mysterious", "farewell", "manners", { { "without a backward glance", "afterfight", nil, "eyes", w = 2 } })
add("mysterious", MEET, "speech", {
    { "The rain washes away tracks. Convenient.", "rain", w = 3 }, { "Listen to the rain. It knows a great deal.", "rain", w = 3 },
    { "Snow keeps every footprint. Take care.", "snow", w = 3 }, { "All falls quiet under snow.", "snow", w = 3 }, { "This sand is looking for someone.", "sand", w = 3 },
    { "Nothing happened here. Remember that.", "afterfight", w = 2 }, { "On the other side, they spoke of you.", "returned", w = 2 },
    { "I come from a place where no one talks.", "returned", w = 2 },
    { "Few will be abroad in such rain. And yet.", "rain", w = 3 }, { "The sand buries what it likes.", "sand", w = 3 },
    { "That was not the first fight. Nor the last.", "afterfight", w = 2 },
    { "Death let me pass. It wants something in return.", "returned", "selfundead", w = 2 },
    { "You may not have seen me under this hood.", "hood", nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "To the rain, which muddles the trail.", "rain", w = 3 }, { "To what the snow covers.", "snow", w = 3 }, { "To the dead. They send their regards.", "returned", w = 2 },
    { "To what the sand has swallowed.", "sand", w = 3 }, { "To what just happened. Or did not.", "afterfight", w = 2 },
})
add("mysterious", "battle", "speech", {
    { "In this rain, they will not hear us.", "rain", w = 3 }, { "Dark cloaks show on snow. Keep low.", "snow", w = 3 }, { "The sand blinds them. Not us.", "sand", w = 3 },
    { "My dagger already knows the way.", "dagger", w = 2 }, { "My blade detests waiting.", "sword" }, { "I have just come from there. I can show them the way.", "returned", w = 2 },
    { "Still warm from the last. Good.", "afterfight", "selfundead", w = 2 }, { "My staff is humming. Be ready.", "staff" },
})
add("mysterious", "victory", "speech", {
    { "The rain will carry off their names.", "rain", w = 3 }, { "The snow will keep their secret.", "snow", w = 3 }, { "The sand will say nothing.", "sand", w = 3 },
    { "This time, they are the ones who do not get up.", "returned", w = 2 },
    { "My dagger will not speak of it either.", "dagger", w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Thank you. The dead showed me no such courtesy.", "returned", "selfundead", w = 2 },
    { "Thank you. Some things even the rain cannot wash away.", "rain", w = 3 },
})
add("mysterious", "farewell", "speech", {
    { "The rain will cover my leaving.", "rain", w = 3 }, { "Do not follow my tracks in the snow.", "snow", w = 3 }, { "By tomorrow the sand will have forgotten.", "sand", w = 3 },
    { "Should I vanish again, do not mourn me.", "returned", "npc", w = 2 },
    { "If anyone asks about the fighting, you saw nothing.", "afterfight", w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "catches raindrops on [his|her] tongue and waves at {target}", "rain", nil, "hand voice head", w = 2 },
    { "jumps into a puddle with both feet in front of {target}", "rain", "mounted selftauren selfundead selforc", "body", weak = true, w = 2 },
    { "plops a snowball down at {target}'s feet", "snow", "mounted npc", "hand", weak = true, w = 3 },
    { "traces a smiling face in the snow for {target}", "snow", "mounted", "hand", weak = true, w = 3 },
    { "empties a bootful of sand in front of {target}", "sand boots", "mounted selftauren selftroll", "hand", weak = true, w = 3 },
    { "flings both arms up before {target} like a prize winner", "afterfight", "selftauren", "hand", weak = true },
    { "tips [his|her] helmet to {target}", "helmet", nil, "hand", w = 2 },
    { "drums on [his|her] shield at the sight of {target}", "shield", nil, "hand eyes" },
    { "juggles [his|her] dagger for {target}", "dagger", "mounted", "hand", weak = true },
    { "swishes [his|her] cloak and salutes {target}", "cloak", nil, "hand" },
    { "twirls [his|her] staff before {target}", "staff", nil, "hand", weak = true },
    { "waggles [his|her] gloved fingers at {target}", "gloves", nil, "hand" },
})
add("jovial", "battle", "acts", {
    { "drums on [his|her] shield and beckons {target}", "shield", nil, "hand" },
    { "whirls [his|her] blade about beside {target}", "sword", nil, "hand", weak = true },
    { "introduces [his|her] mace to {target} like an old friend", "mace", nil, "hand", weak = true },
    { "kisses the haft of [his|her] axe and grins at {target}", "axe", nil, "hand face" },
    { "snaps [his|her] belt tight and winks at {target}", "belt", nil, "hand eyes" },
})
add("jovial", ALL, "manners", {
    { "laughing in the rain", "rain", nil, "voice face", w = 3 },
    { "snatching a snowflake out of the air", "snow", nil, "hand", w = 3 },
    { "sneezing out sand", "sand", "selfundead", "voice", w = 3 },
    { "giving [his|her] cloak a flap", "cloak", nil, "hand" },
    { "setting [his|her] helmet back on straight", "helmet", nil, "hand" },
    { "with the gusto of someone nobody expected back", "returned", nil, "face", w = 2 },
    { "shaking off the raindrops", "rain", "mounted", "body head", w = 3 },
    { "clapping [his|her] gloves together", "snow gloves", nil, "hand", w = 3 },
})
add("jovial", MEET, "speech", {
    { "Lovely weather for frogs!", "rain", w = 3 }, { "Soaked, but cheerful!", "rain", w = 3 }, { "Free baths from the sky!", "rain", w = 3 },
    { "Who's been shaking out the pillows up there?", "snow", w = 3 }, { "Shall we build a snowman?", "snow", "npc", w = 3 }, { "I've enough in my pockets to build a sandcastle!", "sand", w = 3 },
    { "You should have seen that just now!", "afterfight", w = 2 }, { "Guess who's back from the dead?", "returned", "selfundead", w = 2 },
    { "Death found me too chatty and sent me home!", "returned", "selfundead", w = 2 },
    { "Is it raining? I hadn't noticed!", "rain", w = 3 }, { "I've just had a brisk bit of exercise!", "afterfight", w = 2 },
    { "I died a little! It didn't take!", "returned", "selfundead", w = 2 }, { "The sand and I are now very close!", "sand", w = 3 },
})
add("jovial", "toast", "speech", {
    { "Plenty of rain outside, let's get some ale inside!", "rain", w = 3 }, { "That'll thaw out the wits!", "snow", "selfundead", w = 3 }, { "To my return to your company!", "returned", w = 2 },
    { "Rinse that sand down!", "sand", w = 3 }, { "To still having all our fingers!", "afterfight", w = 2 },
})
add("jovial", "battle", "speech", {
    { "First one to slip buys the drinks!", "rain", w = 3 }, { "I'd have preferred a snowball fight!", "snow", w = 3 }, { "Mouths shut, eyes open!", "sand", w = 3 },
    { "My shield's got one dent and wants another!", "shield" }, { "My mace loves meeting new folk!", "mace" }, { "This time I'm trying not to die!", "returned", w = 2 },
    { "Straight back into it? Count me in!", "afterfight", w = 2 }, { "My blade's feeling itchy!", "sword" },
})
add("jovial", "victory", "speech", {
    { "And the rain does the mopping up!", "rain", w = 3 }, { "Snowman, anyone?", "snow", w = 3 }, { "Look, still standing this time!", "returned", w = 2 },
    { "I'll be finding this sand for a week!", "sand", "npc", w = 3 },
})
add("jovial", "thanks", "speech", {
    { "Thank you! In the rain, it counts double!", "rain", w = 3 }, { "Thank you! I didn't come back for nothing!", "returned", w = 2 },
    { "Thank you! You've thawed my heart, at least!", "snow", "selfundead", w = 3 },
})
add("jovial", "farewell", "speech", {
    { "Stay dry, if you can work out how!", "rain", w = 3 }, { "Keep that nose warm!", "snow", "undead", w = 3 }, { "Shake out your boots when you get in!", "sand", "tauren troll", w = 3 },
    { "This time I'm watching where I put my feet!", "returned", "selftauren", w = 2 },
    { "Off to find a towel! Bye!", "rain", w = 3 }, { "Off to brag about that one! Bye!", "afterfight", w = 2 },
})

---------------------------------------------------------------- More of the moment, so that none comes round too often
add("rough", ALL, "manners", {
    { "blinking like a mole dug up too soon", "returned", nil, "eyes", w = 2 },
    { "stretching as if the joints were brand new", "returned", "mounted selfundead", "body", w = 2 },
    { "still puffing from the scrap", "afterfight", "selfundead", "voice", w = 2 },
    { "shaking the sand out of [his|her] collar", "sand", nil, "hand", w = 3 },
    { "stamping to keep the blood going", "snow", "mounted selfundead selftauren", "body", w = 3 },
})
add("rough", MEET, "speech", {
    { "Miss me? I was dead.", "returned known", "selfundead", nil, w = 2 }, { "You should see the other lot.", "afterfight", nil, nil, w = 2 },
    { "Now that's proper snow.", "snow", nil, nil, w = 3 }, { "Don't open your gob too wide in this.", "sand", nil, nil, w = 3 },
    { "That's a lot of iron to haul about.", "armored", "npc" },
})

add("noble", ALL, "manners", {
    { "with quiet wonder at being here at all", "returned", nil, "face", w = 2 },
    { "looking about as though the world were new", "returned", "battle", "eyes", w = 1 },
    { "mastering [his|her] breath", "afterfight", "selfundead", "voice", w = 2 },
    { "brushing the sand from [his|her] sleeve", "sand", nil, "hand", w = 3 },
    { "as the rain streams down [his|her] face", "rain", "headgear", "face", w = 3 },
})
add("noble", MEET, "speech", {
    { "I had feared I would not see another face.", "returned", nil, nil, w = 2 },
    { "This rain must be a trial in such armor.", "rain armored", "npc", nil, w = 3 },
    { "The snow lends you a solemn air.", "snow", "npc", nil, w = 3 },
})

add("mysterious", ALL, "manners", {
    { "as if nothing at all had happened to [him|her]", "returned", nil, "face", w = 2 },
    { "with the calm of one who has seen the end of it", "returned", nil, "body", w = 2 },
    { "as though the fighting had been someone else's", "afterfight", nil, "face", w = 2 },
    { "letting the rain do the talking for a moment", "rain", nil, "voice eyes", mute = true, w = 3 },
})
add("mysterious", MEET, "speech", {
    { "Do not ask how I returned.", "returned", nil, nil, w = 2 }, { "Snow hides much. Not everything.", "snow", nil, nil, w = 3 },
    { "A fine veil, this sand. Use it.", "sand", nil, nil, w = 3 }, { "Such armor cannot walk quietly.", "armored", "npc" },
})

add("jovial", ALL, "manners", {
    { "counting [his|her] fingers just in case", "returned", nil, "hand", w = 2 },
    { "grinning like someone who got away with it", "returned", nil, "face", w = 2 },
    { "still a bit giddy from the scuffle", "afterfight", nil, "face", w = 2 },
    { "shaking sand out of [his|her] sleeve", "sand", nil, "hand", w = 3 },
    { "hopping from foot to foot in the snow", "snow", "mounted selfundead selftauren selforc", "body", w = 3 },
})
add("jovial", MEET, "speech", {
    { "Did I miss anything while I was dead?", "returned", "selfundead", nil, w = 2 },
    { "My boots have turned into two little ponds!", "rain boots", "selftauren selftroll", nil, w = 3 },
    { "Snow! Quick, look dignified!", "snow", nil, nil, w = 3 },
    { "You clank beautifully, you know!", "armored", "npc" },
})

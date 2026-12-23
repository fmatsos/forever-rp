local _, FRP = ...

-- Pieces that suit the moment, English: the weather, the gear worn, a fight just over, a return from the dead. Same
-- format as Pieces.lua; each is added to the lists of the gestures it goes with. "greet" also stands for the
-- introduction and for the NPCs, whose pieces are the same.
-- An act or a manner that names a piece of gear needs its flag: the addon knows what is worn, not what is shown.

local P = FRP.PIECES.en
local MEET = "greet friend"
local LEAVE = "greet friend farewell"
local ALL = "greet friend toast battle victory thanks farewell"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- Rough
add("rustre", MEET, "acts", {
    { "shakes [himself|herself] like a wet hound in front of {cible}", "pluie", "monte", "corps mine", weak = true, w = 3 },
    { "flicks the rain off [his|her] fingers and waves at {cible}", "pluie", nil, "main", w = 3 },
    { "thumps the snow off [his|her] shoulders and nods to {cible}", "neige", nil, "main tete", w = 3 },
    { "stamps the snow off beside {cible}", "neige", "monte", "corps", weak = true, w = 3 },
    { "spits out a mouthful of grit and nods at {cible}", "sable", nil, "voix tete", w = 3 },
    { "squints through the blowing sand and waves at {cible}", "sable", nil, "yeux main", w = 3 },
    { "wipes [his|her] blade on [his|her] thigh and turns to {cible}", "epee aprescombat", "monte", "main corps", weak = true, w = 3 },
    { "plants [his|her] mace head-down and nods to {cible}", "masse", "monte", "main tete" },
    { "slings [his|her] axe over a shoulder and eyes {cible}", "hache", nil, "main yeux", weak = true },
    { "leans on [his|her] staff and eyes {cible}", "baton", "monte", "main yeux", weak = true },
    { "bangs a fist on [his|her] shield at the sight of {cible}", "bouclier", nil, "main yeux" },
    { "raps [his|her] helmet in greeting to {cible}", "casque", nil, "main" },
    { "hooks [his|her] thumbs in [his|her] belt and nods to {cible}", "ceinture", nil, "main tete" },
    { "tugs off a glove with [his|her] teeth and waves at {cible}", "gants", nil, "main voix" },
})
add("rustre", LEAVE, "acts", {
    { "wrings out [his|her] beard in front of {cible}", "pluie barbe", nil, "main", weak = true, w = 3 },
    { "blows out [his|her] cheeks and turns to {cible}", "aprescombat", "moimort monte", "corps voix", weak = true, w = 2 },
    { "knocks the mud off [his|her] boots beside {cible}", "pluie bottes", "monte moitauren moitroll", "corps", weak = true, w = 3 },
})
add("rustre", "battle", "acts", {
    { "hefts [his|her] mace and glances at {cible}", "masse", nil, "main yeux", weak = true },
    { "spits on the edge of [his|her] axe and nods to {cible}", "hache", nil, "main voix tete" },
    { "draws [his|her] blade and takes [his|her] place beside {cible}", "epee", "monte", "main corps" },
    { "bangs [his|her] shield and jerks [his|her] head for {cible} to follow", "bouclier", nil, "main tete" },
    { "cinches [his|her] belt and nods to {cible}", "ceinture", nil, "main tete" },
    { "spins [his|her] dagger once and winks at {cible}", "dague", nil, "main mine yeux" },
})
add("rustre", ALL, "manners", {
    { "dripping all over", "pluie", nil, "corps", w = 3 },
    { "not giving a damn about the rain", "pluie", nil, "mine", w = 3 },
    { "blowing into [his|her] hands", "neige", "moimort", "main voix", w = 3 },
    { "brushing the snow out of [his|her] beard", "neige barbe", nil, "main", w = 3 },
    { "rubbing the grit from [his|her] eyes", "sable", nil, "main yeux", w = 3 },
    { "spitting out sand", "sable", nil, "voix", w = 3 },
    { "wiping the sweat off [his|her] brow", "aprescombat", "moimort pluie casque", "main", w = 2 },
    { "patting [himself|herself] down to check it's all there", "revenant", nil, "main", w = 2 },
    { "scraping [his|her] boots on a rock", "pluie bottes", "monte moitauren moitroll", "corps", w = 3 },
    { "slapping [his|her] gloves together", "neige gants", nil, "main", w = 3 },
})
add("rustre", MEET, "speech", {
    { "Filthy weather, eh?", "pluie", w = 3 }, { "I'm soaked to the bone.", "pluie", "moimort", w = 3 }, { "Only the ducks are happy.", "pluie", w = 3 },
    { "My beard weighs double.", "pluie barbe", w = 3 }, { "This lot's gonna rust, you watch.", "pluie metal", w = 3 },
    { "Wet right through to my smalls.", "pluie", w = 3 },
    { "Can't feel my toes.", "neige", "moimort moitauren", w = 3 }, { "Weather for staying by the fire.", "neige", w = 3 }, { "Reminds me of home.", "neige moinain", w = 3 },
    { "Snow down my neck. Lovely.", "neige", "moimort", w = 3 },
    { "I've got sand in my teeth.", "sable", w = 3 }, { "Blasted sand gets everywhere.", "sable", w = 3 }, { "Can't see my own nose in this.", "sable", w = 3 },
    { "Pardon the stink, I've just had a scrap.", "aprescombat", w = 2 }, { "Got a bit lively just now.", "aprescombat", w = 2 }, { "Still got the shakes from that one.", "aprescombat", "moimort", w = 2 },
    { "Death didn't want me.", "revenant", "moimort", w = 2 }, { "I've come back a long way. A real long way.", "revenant", w = 2 },
    { "Seen the other side. Poorly lit.", "revenant", "moimort", w = 2 }, { "Died again. You get used to it.", "revenant moimort", w = 3 },
    { "Turns out I'm too stubborn to stay dead.", "revenant", "moimort", w = 2 },
    { "This helmet's cooking my head.", "casque chaud", "moimort", w = 2 },
    { "Gear's heavy, but it kept me whole.", "metal", w = 2 },
})
add("rustre", "toast", "speech", {
    { "At least this rain you can drink.", "pluie", w = 3 }, { "This'll thaw the pipes.", "neige", "moimort", w = 3 }, { "Only thing that shifts the sand.", "sable", w = 3 },
    { "Goes down easy after a punch-up.", "aprescombat", w = 2 }, { "To my health. I've had need of it.", "revenant", "moimort", w = 2 },
    { "Cover your drink, the sky's watering it.", "pluie", w = 3 }, { "Drink fast, before it freezes.", "neige", w = 3 },
})
add("rustre", "battle", "speech", {
    { "Watch it, it's slippery.", "pluie", w = 3 }, { "Least it'll warm us up.", "neige", "moimort", w = 3 }, { "Swing at the noise, you can't see a thing.", "sable", w = 3 },
    { "My mace is getting bored.", "masse" }, { "My axe is thirsty.", "hache" }, { "Blade's ready. So am I.", "epee" }, { "Get behind my shield.", "bouclier", "guerrier trophaut" },
    { "This time I'm skipping the dying part.", "revenant", w = 2 },
    { "Wet through and short-tempered. Perfect.", "pluie", w = 3 }, { "Another one? I've only just put my fists down.", "aprescombat", w = 2 },
    { "Arm's still warm. Let's go.", "aprescombat", "moimort", w = 2 },
})
add("rustre", "victory", "speech", {
    { "Rain'll do the washing up.", "pluie", w = 3 }, { "Good. I'm nearly warm now.", "neige", "moimort", w = 3 }, { "I ate more sand than punches.", "sable", w = 3 },
    { "That mace earned its keep.", "masse" }, { "My axe did the talking.", "hache" }, { "This shield's had worse.", "bouclier" },
    { "My blade's due a sharpening after that.", "epee" }, { "Snow's cooling my knuckles for free.", "neige", "moimort", w = 3 },
})
add("rustre", "thanks", "speech", {
    { "Thanks. In this weather and all.", "pluie", w = 3 }, { "Thanks. I had one foot in the grave.", "revenant", "moimort pnj", w = 2 },
    { "Much obliged. That's me warmed up a bit.", "neige", "moimort", w = 3 },
})
add("rustre", "farewell", "speech", {
    { "Get under cover, it's coming down.", "pluie", "monte", w = 3 }, { "Get inside before you rust solid.", "pluie maille", "pnj", w = 3 }, { "Wrap up, it's coming down thick.", "neige", nil, w = 3 },
    { "Keep your eyes screwed up in this muck.", "sable", "aubergiste", w = 3 }, { "I've punched enough for one day.", "aprescombat", w = 2 },
    { "Try not to die. It's a long walk back.", "revenant", "pnj mort", w = 2 },
    { "I'm off before I drown. So long.", "pluie", w = 3 }, { "Don't stand still, you'll turn into a snowman.", "neige", "pnj", w = 3 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "shakes the rain from [his|her] cloak and salutes {cible}", "pluie cape", nil, "main", w = 3 },
    { "greets {cible} with head high despite the downpour", "pluie", nil, "tete", w = 3 },
    { "brushes the snow from [his|her] cloak and greets {cible}", "neige cape", nil, "main", w = 3 },
    { "bows to {cible} amid the falling snow", "neige", "monte", "corps", w = 3 },
    { "lowers the hand shielding [his|her] eyes and salutes {cible}", "sable", nil, "main mine", w = 3 },
    { "returns [his|her] blade to its sheath and salutes {cible}", "epee aprescombat", nil, "main", w = 3 },
    { "lowers [his|her] mace and salutes {cible}", "masse aprescombat", nil, "main", w = 3 },
    { "removes [his|her] helmet to greet {cible}", "casque", nil, "main", w = 2 },
    { "raises [his|her] shield to [his|her] breast and salutes {cible}", "bouclier", nil, "main" },
    { "puts back [his|her] hood to greet {cible}", "capuche", nil, "main tete" },
})
add("noble", MEET, "acts", {
    { "shelters {cible} from the rain under a fold of [his|her] cloak", "pluie cape", "monte pnj moipetit present trophaut", "main contact", weak = true, w = 3 },
})
add("noble", "battle", "acts", {
    { "covers {cible} with [his|her] shield", "bouclier", "monte trophaut", "main corps", w = 2 },
    { "draws [his|her] blade and salutes {cible}", "epee", nil, "main" },
    { "raises [his|her] mace and signals to {cible}", "masse", nil, "main" },
    { "grounds [his|her] staff and nods gravely to {cible}", "baton", "monte", "main tete" },
    { "lifts [his|her] axe in salute to {cible}", "hache", nil, "main" },
})
add("noble", ALL, "manners", {
    { "drawing [his|her] cloak against the rain", "pluie cape", nil, "main", w = 3 },
    { "uncomplaining in the rain", "pluie", nil, "mine", w = 3 },
    { "drawing [his|her] cloak close", "neige cape", nil, "main", w = 3 },
    { "shading [his|her] eyes from the sand", "sable", nil, "main yeux", w = 3 },
    { "setting [his|her] helmet straight", "casque", nil, "main" },
    { "with the gravity of one returned from far away", "revenant", nil, "mine", w = 2 },
    { "as the snow settles on [his|her] shoulders", "neige", nil, "corps", w = 3 },
    { "smoothing the fingers of [his|her] glove", "gants", nil, "main" },
})
add("noble", LEAVE, "manners", {
    { "gathering [his|her] composure", "aprescombat", nil, "mine", w = 2 },
    { "easing [his|her] shield down", "bouclier aprescombat", "monte", "main", w = 2 },
    { "straightening [his|her] belt after the fray", "ceinture aprescombat", nil, "main", w = 2 },
})
add("noble", MEET, "speech", {
    { "A sorry sky for a meeting.", "pluie", w = 3 }, { "You ought to find shelter.", "pluie", w = 3 }, { "No rain could spoil the pleasure of seeing you.", "pluie", w = 3 },
    { "Snow brings a peace to all things.", "neige", w = 3 }, { "Such cold calls for a shared fire.", "neige", "moimort", w = 3 }, { "This sand respects no one.", "sable", w = 3 },
    { "Forgive my appearance. I come straight from a fight.", "aprescombat", w = 2 },
    { "Death has given me back. I know the worth of it.", "revenant", "moimort", w = 2 },
    { "I return from afar, and your face does me good.", "revenant", w = 2 },
    { "The Light had not finished with me.", "revenant moipaladin", w = 3 },
    { "Were it not for this sand, I would see you better.", "sable", w = 3 },
    { "Grant me a moment. The fight is scarcely over.", "aprescombat", w = 2 },
    { "I did not expect to stand among the living again so soon.", "revenant", "moimort", w = 2 },
})
add("noble", "toast", "speech", {
    { "May this drink make us forget the rain.", "pluie", w = 3 }, { "Let this serve us for a hearth.", "neige", "moimort", w = 3 },
    { "To those who fought.", "aprescombat", w = 2 }, { "To life, which has been restored to me.", "revenant", "moimort", w = 2 },
    { "May this wash the dust from our throats.", "sable", w = 3 },
})
add("noble", "battle", "speech", {
    { "The rain shall not stop us.", "pluie", w = 3 }, { "May this cold keep our heads clear.", "neige", "moimort", w = 3 }, { "Stay close, lest the sand part us.", "sable", w = 3 },
    { "My shield shall cover you.", "bouclier", "trophaut", w = 2 }, { "My blade is at your service.", "epee" }, { "May my mace strike true.", "masse" },
    { "I have looked upon death. I fear it no longer.", "revenant", "moimort", w = 2 },
    { "My axe stands with you.", "hache" }, { "Once more. I am not yet spent.", "aprescombat", w = 2 },
})
add("noble", "victory", "speech", {
    { "Let the rain wash what must be washed.", "pluie", w = 3 }, { "The snow will soon cover all this.", "neige", w = 3 }, { "The sand will soon erase our tracks.", "sable", w = 3 },
    { "My shield held, and so did we.", "bouclier" }, { "My blade has done its duty.", "epee" },
})
add("noble", "thanks", "speech", {
    { "Thank you. And in such weather.", "pluie", w = 3 }, { "Thank you. One sees things differently, having come back.", "revenant", w = 2 },
    { "Your kindness warms better than a fire. Thank you.", "neige", "moimort", w = 3 },
})
add("noble", "farewell", "speech", {
    { "May the rain soon cease for you.", "pluie", w = 3 }, { "May the snow spare you.", "neige", w = 3 }, { "Cover your face. This sand is without mercy.", "sable", w = 3 },
    { "Cherish each day. I know what it is worth.", "revenant", "mort", w = 2 },
    { "I must go and rest. Farewell.", "aprescombat", w = 2 }, { "Keep dry, if the sky allows it.", "pluie", w = 3 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "steps out of the rain before {cible}", "pluie", "monte", "corps mine", weak = true, w = 3 },
    { "lets the rain run down [his|her] face while watching {cible}", "pluie", "coiffe", "mine yeux", weak = true, w = 3 },
    { "halts in the falling snow a few paces from {cible}", "neige", "monte", "corps", weak = true, w = 3 },
    { "lets a snowflake melt in [his|her] palm as [he|she] regards {cible}", "neige", "moimort gants", "main yeux", weak = true, w = 3 },
    { "emerges from the swirling sand before {cible}", "sable", "monte", "corps", weak = true, w = 3 },
    { "slowly wipes [his|her] blade under {cible}'s gaze", "epee aprescombat", nil, "main", weak = true, w = 3 },
    { "turns [his|her] dagger over in [his|her] fingers while watching {cible}", "dague", nil, "main yeux", weak = true, w = 2 },
    { "tips [his|her] staff toward {cible}", "baton", nil, "main", w = 2 },
    { "salutes {cible} from the depths of [his|her] hood", "capuche", nil, "main" },
    { "draws [his|her] cloak aside just enough to nod to {cible}", "cape", nil, "main tete" },
    { "touches a gloved finger to [his|her] lips at {cible}", "gants", nil, "main mine" },
})
add("mysterious", "battle", "acts", {
    { "draws [his|her] blade without a whisper and looks to {cible}", "epee", nil, "main yeux", weak = true },
    { "readies [his|her] dagger and gives {cible} a thin smile", "dague", nil, "main mine", w = 2 },
    { "traces a circle with the tip of [his|her] staff before {cible}", "baton", "monte", "main", weak = true, w = 2 },
    { "settles [his|her] hood and nods to {cible}", "capuche", nil, "main tete", w = 2 },
    { "tests the edge of [his|her] axe beside {cible}", "hache", nil, "main", weak = true, w = 2 },
})
add("mysterious", ALL, "manners", {
    { "as though the rain did not exist", "pluie", nil, "mine", w = 3 },
    { "without so much as a shiver", "neige", nil, "corps", w = 3 },
    { "letting the snow whiten [his|her] shoulders", "neige", nil, "corps", w = 3 },
    { "unbothered by the sand", "sable", nil, "mine", w = 3 },
    { "toying with [his|her] dagger", "dague", nil, "main" },
    { "drawing a finger along [his|her] blade", "epee", nil, "main" },
    { "with a gaze still far away", "revenant", nil, "yeux", w = 2 },
    { "peering out from under [his|her] dripping hood", "pluie capuche", nil, "yeux", w = 3 },
    { "narrowing [his|her] eyes to slits against the grit", "sable", nil, "yeux", w = 3 },
})
add("mysterious", "farewell", "manners", { { "without a backward glance", "aprescombat", nil, "yeux", w = 2 } })
add("mysterious", MEET, "speech", {
    { "The rain washes away tracks. Convenient.", "pluie", w = 3 }, { "Listen to the rain. It knows a great deal.", "pluie", w = 3 },
    { "Snow keeps every footprint. Take care.", "neige", w = 3 }, { "All falls quiet under snow.", "neige", w = 3 }, { "This sand is looking for someone.", "sable", w = 3 },
    { "Nothing happened here. Remember that.", "aprescombat", w = 2 }, { "On the other side, they spoke of you.", "revenant", w = 2 },
    { "I come from a place where no one talks.", "revenant", w = 2 },
    { "Few will be abroad in such rain. And yet.", "pluie", w = 3 }, { "The sand buries what it likes.", "sable", w = 3 },
    { "That was not the first fight. Nor the last.", "aprescombat", w = 2 },
    { "Death let me pass. It wants something in return.", "revenant", "moimort", w = 2 },
    { "You may not have seen me under this hood.", "capuche", nil, w = 2 },
})
add("mysterious", "toast", "speech", {
    { "To the rain, which muddles the trail.", "pluie", w = 3 }, { "To what the snow covers.", "neige", w = 3 }, { "To the dead. They send their regards.", "revenant", w = 2 },
    { "To what the sand has swallowed.", "sable", w = 3 }, { "To what just happened. Or did not.", "aprescombat", w = 2 },
})
add("mysterious", "battle", "speech", {
    { "In this rain, they will not hear us.", "pluie", w = 3 }, { "Dark cloaks show on snow. Keep low.", "neige", w = 3 }, { "The sand blinds them. Not us.", "sable", w = 3 },
    { "My dagger already knows the way.", "dague", w = 2 }, { "My blade detests waiting.", "epee" }, { "I have just come from there. I can show them the way.", "revenant", w = 2 },
    { "Still warm from the last. Good.", "aprescombat", "moimort", w = 2 }, { "My staff is humming. Be ready.", "baton" },
})
add("mysterious", "victory", "speech", {
    { "The rain will carry off their names.", "pluie", w = 3 }, { "The snow will keep their secret.", "neige", w = 3 }, { "The sand will say nothing.", "sable", w = 3 },
    { "This time, they are the ones who do not get up.", "revenant", w = 2 },
    { "My dagger will not speak of it either.", "dague", w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Thank you. The dead showed me no such courtesy.", "revenant", "moimort", w = 2 },
    { "Thank you. Some things even the rain cannot wash away.", "pluie", w = 3 },
})
add("mysterious", "farewell", "speech", {
    { "The rain will cover my leaving.", "pluie", w = 3 }, { "Do not follow my tracks in the snow.", "neige", w = 3 }, { "By tomorrow the sand will have forgotten.", "sable", w = 3 },
    { "Should I vanish again, do not mourn me.", "revenant", "pnj", w = 2 },
    { "If anyone asks about the fighting, you saw nothing.", "aprescombat", w = 2 },
})

---------------------------------------------------------------- Jovial
add("jovial", MEET, "acts", {
    { "catches raindrops on [his|her] tongue and waves at {cible}", "pluie", nil, "main voix tete", w = 2 },
    { "jumps into a puddle with both feet in front of {cible}", "pluie", "monte moitauren moimort moiorc", "corps", weak = true, w = 2 },
    { "plops a snowball down at {cible}'s feet", "neige", "monte pnj", "main", weak = true, w = 3 },
    { "traces a smiling face in the snow for {cible}", "neige", "monte", "main", weak = true, w = 3 },
    { "empties a bootful of sand in front of {cible}", "sable bottes", "monte moitauren moitroll", "main", weak = true, w = 3 },
    { "flings both arms up before {cible} like a prize winner", "aprescombat", "moitauren", "main", weak = true },
    { "tips [his|her] helmet to {cible}", "casque", nil, "main", w = 2 },
    { "drums on [his|her] shield at the sight of {cible}", "bouclier", nil, "main yeux" },
    { "juggles [his|her] dagger for {cible}", "dague", "monte", "main", weak = true },
    { "swishes [his|her] cloak and salutes {cible}", "cape", nil, "main" },
    { "twirls [his|her] staff before {cible}", "baton", nil, "main", weak = true },
    { "waggles [his|her] gloved fingers at {cible}", "gants", nil, "main" },
})
add("jovial", "battle", "acts", {
    { "drums on [his|her] shield and beckons {cible}", "bouclier", nil, "main" },
    { "whirls [his|her] blade about beside {cible}", "epee", nil, "main", weak = true },
    { "introduces [his|her] mace to {cible} like an old friend", "masse", nil, "main", weak = true },
    { "kisses the haft of [his|her] axe and grins at {cible}", "hache", nil, "main mine" },
    { "snaps [his|her] belt tight and winks at {cible}", "ceinture", nil, "main yeux" },
})
add("jovial", ALL, "manners", {
    { "laughing in the rain", "pluie", nil, "voix mine", w = 3 },
    { "snatching a snowflake out of the air", "neige", nil, "main", w = 3 },
    { "sneezing out sand", "sable", "moimort", "voix", w = 3 },
    { "giving [his|her] cloak a flap", "cape", nil, "main" },
    { "setting [his|her] helmet back on straight", "casque", nil, "main" },
    { "with the gusto of someone nobody expected back", "revenant", nil, "mine", w = 2 },
    { "shaking off the raindrops", "pluie", "monte", "corps tete", w = 3 },
    { "clapping [his|her] gloves together", "neige gants", nil, "main", w = 3 },
})
add("jovial", MEET, "speech", {
    { "Lovely weather for frogs!", "pluie", w = 3 }, { "Soaked, but cheerful!", "pluie", w = 3 }, { "Free baths from the sky!", "pluie", w = 3 },
    { "Who's been shaking out the pillows up there?", "neige", w = 3 }, { "Shall we build a snowman?", "neige", "pnj", w = 3 }, { "I've enough in my pockets to build a sandcastle!", "sable", w = 3 },
    { "You should have seen that just now!", "aprescombat", w = 2 }, { "Guess who's back from the dead?", "revenant", "moimort", w = 2 },
    { "Death found me too chatty and sent me home!", "revenant", "moimort", w = 2 },
    { "Is it raining? I hadn't noticed!", "pluie", w = 3 }, { "I've just had a brisk bit of exercise!", "aprescombat", w = 2 },
    { "I died a little! It didn't take!", "revenant", "moimort", w = 2 }, { "The sand and I are now very close!", "sable", w = 3 },
})
add("jovial", "toast", "speech", {
    { "Plenty of rain outside, let's get some ale inside!", "pluie", w = 3 }, { "That'll thaw out the wits!", "neige", "moimort", w = 3 }, { "To my return to your company!", "revenant", w = 2 },
    { "Rinse that sand down!", "sable", w = 3 }, { "To still having all our fingers!", "aprescombat", w = 2 },
})
add("jovial", "battle", "speech", {
    { "First one to slip buys the drinks!", "pluie", w = 3 }, { "I'd have preferred a snowball fight!", "neige", w = 3 }, { "Mouths shut, eyes open!", "sable", w = 3 },
    { "My shield's got one dent and wants another!", "bouclier" }, { "My mace loves meeting new folk!", "masse" }, { "This time I'm trying not to die!", "revenant", w = 2 },
    { "Straight back into it? Count me in!", "aprescombat", w = 2 }, { "My blade's feeling itchy!", "epee" },
})
add("jovial", "victory", "speech", {
    { "And the rain does the mopping up!", "pluie", w = 3 }, { "Snowman, anyone?", "neige", w = 3 }, { "Look, still standing this time!", "revenant", w = 2 },
    { "I'll be finding this sand for a week!", "sable", "pnj", w = 3 },
})
add("jovial", "thanks", "speech", {
    { "Thank you! In the rain, it counts double!", "pluie", w = 3 }, { "Thank you! I didn't come back for nothing!", "revenant", w = 2 },
    { "Thank you! You've thawed my heart, at least!", "neige", "moimort", w = 3 },
})
add("jovial", "farewell", "speech", {
    { "Stay dry, if you can work out how!", "pluie", w = 3 }, { "Keep that nose warm!", "neige", "mort", w = 3 }, { "Shake out your boots when you get in!", "sable", "tauren troll", w = 3 },
    { "This time I'm watching where I put my feet!", "revenant", "moitauren", w = 2 },
    { "Off to find a towel! Bye!", "pluie", w = 3 }, { "Off to brag about that one! Bye!", "aprescombat", w = 2 },
})

---------------------------------------------------------------- More of the moment, so that none comes round too often
add("rustre", ALL, "manners", {
    { "blinking like a mole dug up too soon", "revenant", nil, "yeux", w = 2 },
    { "stretching as if the joints were brand new", "revenant", "monte moimort", "corps", w = 2 },
    { "still puffing from the scrap", "aprescombat", "moimort", "voix", w = 2 },
    { "shaking the sand out of [his|her] collar", "sable", nil, "main", w = 3 },
    { "stamping to keep the blood going", "neige", "monte moimort moitauren", "corps", w = 3 },
})
add("rustre", MEET, "speech", {
    { "Miss me? I was dead.", "revenant connu", "moimort", nil, w = 2 }, { "You should see the other lot.", "aprescombat", nil, nil, w = 2 },
    { "Now that's proper snow.", "neige", nil, nil, w = 3 }, { "Don't open your gob too wide in this.", "sable", nil, nil, w = 3 },
    { "That's a lot of iron to haul about.", "maille", "pnj" },
})

add("noble", ALL, "manners", {
    { "with quiet wonder at being here at all", "revenant", nil, "mine", w = 2 },
    { "looking about as though the world were new", "revenant", "battle", "yeux", w = 1 },
    { "mastering [his|her] breath", "aprescombat", "moimort", "voix", w = 2 },
    { "brushing the sand from [his|her] sleeve", "sable", nil, "main", w = 3 },
    { "as the rain streams down [his|her] face", "pluie", "coiffe", "mine", w = 3 },
})
add("noble", MEET, "speech", {
    { "I had feared I would not see another face.", "revenant", nil, nil, w = 2 },
    { "This rain must be a trial in such armor.", "pluie maille", "pnj", nil, w = 3 },
    { "The snow lends you a solemn air.", "neige", "pnj", nil, w = 3 },
})

add("mysterious", ALL, "manners", {
    { "as if nothing at all had happened to [him|her]", "revenant", nil, "mine", w = 2 },
    { "with the calm of one who has seen the end of it", "revenant", nil, "corps", w = 2 },
    { "as though the fighting had been someone else's", "aprescombat", nil, "mine", w = 2 },
    { "letting the rain do the talking for a moment", "pluie", nil, "voix yeux", mute = true, w = 3 },
})
add("mysterious", MEET, "speech", {
    { "Do not ask how I returned.", "revenant", nil, nil, w = 2 }, { "Snow hides much. Not everything.", "neige", nil, nil, w = 3 },
    { "A fine veil, this sand. Use it.", "sable", nil, nil, w = 3 }, { "Such armor cannot walk quietly.", "maille", "pnj" },
})

add("jovial", ALL, "manners", {
    { "counting [his|her] fingers just in case", "revenant", nil, "main", w = 2 },
    { "grinning like someone who got away with it", "revenant", nil, "mine", w = 2 },
    { "still a bit giddy from the scuffle", "aprescombat", nil, "mine", w = 2 },
    { "shaking sand out of [his|her] sleeve", "sable", nil, "main", w = 3 },
    { "hopping from foot to foot in the snow", "neige", "monte moimort moitauren moiorc", "corps", w = 3 },
})
add("jovial", MEET, "speech", {
    { "Did I miss anything while I was dead?", "revenant", "moimort", nil, w = 2 },
    { "My boots have turned into two little ponds!", "pluie bottes", "moitauren moitroll", nil, w = 3 },
    { "Snow! Quick, look dignified!", "neige", nil, nil, w = 3 },
    { "You clank beautifully, you know!", "maille", "pnj" },
})

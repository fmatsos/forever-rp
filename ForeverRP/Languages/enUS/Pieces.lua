local _, FRP = ...
if FRP.lang ~= "en" then return end -- the other languages have their own

-- The English lines of Forever RP (dev/LANGUAGES.md). A piece: { text, needs, no, uses, w = weight, ... }, see frFR/Pieces.lua.

local P = { noble = {}, rough = {}, mysterious = {}, jovial = {} }
local V = {}

---------------------------------------------------------------- Rough: greetings, introductions, townsfolk
P.rough.acts = {
    { "raises two fingers to {target}", nil, "present", "hand" },
    { "tips [his|her] chin at {target}", nil, nil, "head" },
    { "gives {target} a short nod", nil, nil, "head" },
    { "grunts a greeting at {target}", nil, "selfelf", "voice", mute = true },
    { "stops in front of {target}", nil, "mounted", "body", weak = true },
    { "plants [himself|herself] in front of {target}", nil, "mounted", "body", weak = true },
    { "slows [his|her] step beside {target}", nil, "inn mounted npc", "body", weak = true },
    { "claps {target} on the shoulder", "known", "mounted outofreach", "hand contact" },
    { "touches two fingers to [his|her] brow at {target}", nil, nil, "hand eyes" },
    { "waves a hand at {target}", nil, nil, "hand" },
    { "sizes {target} up", nil, "known npc", "eyes", weak = true },
    { "thumps [his|her] chest in salute to {target}", nil, nil, "hand" },
    { "calls out to {target}", nil, "npc", "voice face", weak = true },
    { "steps aside for {target} with a nod", nil, "mounted npc present inn", "body" },
    { "grumbles a gruff hello to {target}", nil, "present evening night", "voice face", mute = true },
    { "raises [his|her] tankard to {target}", "inn", "npc", "hand mug", w = 2 },
    { "hooks a stool out for {target} with one boot", "inn boots", "npc mounted selftauren", "body mug", w = 2 },
    { "leans on the bar beside {target}", "inn", "mounted", "body", weak = true, w = 2 },
    { "digs a friendly elbow into {target}'s side", "companion", "mounted outofreach", "body contact", w = 2 },
    { "reins in beside {target}", "mounted", nil, "body hand", weak = true, w = 3 },
    { "holds out a calloused hand to {target}", "present", "mounted", "hand contact" },
    { "wipes [his|her] palm on [his|her] thigh before offering it to {target}", "present", "mounted", "hand contact" },
    { "seizes {target}'s hand in a crushing grip", "present", "mounted", "hand contact" },
    { "plants both elbows on {target}'s counter", "counter", "mounted", "body hand", weak = true, w = 3 },
    { "raps on the counter to get {target}'s attention", "counter", nil, "hand", weak = true, w = 2 },
    { "stands a little straighter while passing {target}", "guard", "mounted", "body", w = 2 },
}
P.rough.manners = {
    { "and grumbles", nil, nil, "voice", voiced = true }, { "and mutters", nil, nil, "voice", voiced = true },
    { "and asks bluntly", nil, "present", "voice", voiced = true, asks = true },
    { "without a word", nil, nil, "face", mute = true },
    { "with a gruff look", nil, nil, "face" },
    { "without any fuss", nil, nil, "face" },
    { "without even slowing down", "greet", "inn mounted npc", "body face", mute = true },
    { "scratching the back of [his|her] neck", nil, nil, "hand" },
    { "stifling a yawn", nil, "day selfundead", "voice face" },
    { "blinking the sleep from [his|her] eyes", "morning", "selfundead", "eyes face" },
    { "biting back a grin", "known", nil, "face" },
    { "squinting warily", "stranger", nil, "eyes face" },
    { "keeping [his|her] arms folded", nil, "mounted", "hand" },
    { "rubbing [his|her] soot-black hands together", "smithing", nil, "hand craft", w = 2 },
    { "shaking rock dust out of [his|her] beard", "mining beard", nil, "craft hand", w = 2 },
    { "leaning on [his|her] pickaxe", "mining outdoors", "mounted", "craft hand", w = 2 },
    { "shifting [his|her] fishing pole to the other shoulder", "fishing outdoors", nil, "craft hand", w = 2 },
    { "hunching [his|her] shoulders against the cold", "cold", "selfundead", "cold head body", w = 2 },
    { "mopping [his|her] brow", "hot", "selfundead", "hot hand", w = 2 },
    { "without setting down [his|her] tankard", "inn", nil, "hand mug", w = 2 },
    { "chewing all the while", "inn", nil, "voice", mute = true, w = 2 },
    { "craning [his|her] neck to get a look at {him|her}", "selfshort tall", nil, "eyes head", w = 2 },
    { "without bothering to dismount", "mounted", nil, "body", w = 2 },
}
P.rough.speech = {
    { "{salutation}." }, { "{salutation}, friend.", nil, "known npc" }, { "Do I know you?", "stranger" },
    { "You ain't from around here.", "stranger outdoors", "samepeople" }, { "Don't just stand there gawking.", "stranger outdoors" },
    { "You again, eh?", "known", "companion" }, { "Still on your feet, then?", "known" }, { "What's the word?", "known" },
    { "Thought that was you.", "known", "companion" }, { "Life treating you all right?", "known" },
    { "Look what the road dragged back!", "companion" }, { "I was starting to miss you. Almost.", "companion" },
    { "You ain't got any thinner.", "companion" },
    { "Up already?", "morning", "npc" }, { "Still not in your bed?", "night", "npc" }, { "Long day, eh?", "evening" },
    { "Ain't exactly warm out here.", "cold", nil, "cold", w = 2 }, { "Blasted heat.", "hot", nil, "hot", w = 2 },
    { "Watch your step around these parts.", "outdoors", "npc" }, { "Don't like this place. Reeks of death.", "grim", nil, nil, w = 3 },
    { "Too many folk in this city.", "city", "counter" }, { "Sit down, the ale's good.", "inn", "npc", "mug", w = 2 },
    { "If you're hungry, the stew won't kill you.", "inn", "npc", w = 2 },
    { "If that armor starts squeaking, you know where to find me.", "smithing known armored", nil, "craft", w = 2 },
    { "Seen any good veins around here?", "mining outdoors", "npc", "craft" },
    -- The target's people
    { "Well, hello! Good to have company.", "short", "selfshort npc", nil, w = 3 },
    { "Stoop a bit, so I can see your face.", "tall selfshort", "npc", nil, w = 2 },
    { "Good to see a proper beard.", "dwarf man selfdwarf", nil, nil, w = 3 },
    { "Kin of the clans gets a proper greeting.", "dwarf woman selfdwarf", nil, nil, w = 2 },
    { "Don't touch nothing that might blow up, all right?", "gnome", "npc", nil, w = 2 },
    { "Miss your woods yet? Good country, that.", "elf outdoors", "npc woods", nil, w = 2 },
    { "Humans, eh? Good folk to have at your back.", "human", "npc selfhuman" },
    { "You look like good company in a scrap. Suits me.", "orc", "selforc npc", nil, w = 2 },
    { "How d'you sleep with tusks like them?", "troll", "selftroll npc", nil, w = 2 },
    { "Watch where you put them hooves.", "tauren", "selftauren npc", nil, w = 2 },
    { "Takes more than dying to stop you, eh? Good.", "undead", "selfundead npc", nil, w = 2 },
    { "What's it like, walking on solid ground?", "skyborne", "selfskyborne npc", nil, w = 2 },
    -- The target's class
    { "Nice heap of scrap you're wearing.", "armored", "npc" }, { "You look like you can throw a punch.", "warrior", nil, nil, w = 2 },
    { "Keep your hands off my coin purse.", "rogue", "companion", nil, w = 3 },
    { "Don't you go turning me into a sheep.", "mage", nil, nil, w = 3 }, { "You keep them demons on a leash, you hear?", "warlock", nil, nil, w = 3 },
    { "If I take a bad knock, I'm counting on you.", "healer", "younger", nil, w = 2 }, { "That beast of yours bite?", "hunter", nil, nil, w = 2 },
    { "One paladin greets another.", "paladin selfpaladin", nil, nil, w = 3 },
    { "What shape are you in? Bear? Cat?", "druid known", nil, nil, w = 2 },
    { "Rough country to be new in, ain't it?", "younger outdoors", "npc" }, { "I was told not to pick a fight with your sort.", "seasoned stranger", "npc" },
    { "Same colors on our backs. We stick together.", "guild", nil, nil, w = 2 },
    -- What the NPC does
    { "Pour me something strong.", "innkeeper", nil, "mug", w = 4 }, { "Got a bed going for tonight?", "innkeeper", "morning", nil, w = 3 },
    { "That's a handsome anvil you've got.", "smith smithing", nil, "craft", w = 4 }, { "Forge running hot?", "smith", nil, nil, w = 3 },
    { "Let's see what you've got in stock.", "merchant", nil, nil, w = 4 }, { "Don't go giving me the stranger's price.", "merchant", "liked", nil, w = 3 },
    { "Anything stirring?", "guard", nil, nil, w = 4 }, { "Your feet ain't froze, standing there all day?", "guard cold", nil, "cold", w = 3 },
    { "Your beasts been fed?", "stables", nil, nil, w = 4 }, { "I've still got a trick or two to learn.", "trainer", nil, nil, w = 3 },
    { "Fish biting?", "fisher", nil, nil, w = 4 }, { "My coin still where I left it?", "banker", nil, nil, w = 4 },
    { "So, what's new?", "npc" }, { "Got a moment?", "npc" }, { "Always good to see your face.", "npc liked" },
    { "Take the weight off a minute.", nil, "npc" }, { "Make yourself at home.", "inn", "npc" }, { "Shove up, there's room for one more.", "inn", "npc mounted" },
    { "What blows you this way?", nil, "npc" }, { "Ha, some company.", nil, "npc" }, { "I was wanting someone to jaw with.", nil, "npc" },
    { "You've got an honest mug. Makes a change.", "stranger" }, { "What are you up to, then?", nil, "npc" },
    { "Still tramping the roads?", "known outdoors" }, { "Same old faces hanging about, eh?", "known" },
    { "I've got two questions and not much patience.", "npc" }, { "You still open, at least?", "counter" },
    { "Lend me a hand with something?", "npc" }, { "You're the one folk come to see, eh?", "npc", "liked" }, { "Looks quiet at your end.", "npc" },
    -- Introductions
    { "Name's {me}.", "present" }, { "{me}. And what do they call you?", "present" }, { "They call me {me}. Remember it, I don't repeat myself.", "present" },
    { "{me}. I ain't much of a talker, but my word holds.", "present" }, { "If anyone asks, you met {me}.", "present" },
    { "{me}, smith. You break it, I mend it.", "present smithing", nil, "craft", w = 2 }, { "{me}. I dig, I hit things, I drink.", "present mining", nil, "craft", w = 2 },
    { "{me}. Sit down, I don't talk standing up.", "present inn", nil, "mug", w = 2 },
    { "{me}. A spell-slinger, eh? We'll see.", "present mage", nil, nil, w = 2 }, { "{me}. You look like you know which end of a weapon to hold. Good start.", "present warrior", nil, nil, w = 2 },
    { "{me}. Try not to forget it.", "present" }, { "I'm {me}. The rest we can chew over with an ale.", "present" },
    { "{me}. I speak my mind, and never mind whose ears it hurts.", "present" }, { "Call me {me}. Or just holler, that works too.", "present" },
    { "{me}. I talk loud, so you've been warned.", "present" },
}

---------------------------------------------------------------- Rough: the other gestures
P.rough.gestures = {
friend = {
acts = {
    { "pulls {target} into a rough hug", nil, "mounted outofreach", "hand contact" }, { "bumps {target} with a shoulder", nil, "mounted outofreach short", "body contact", weak = true },
    { "slaps {target} hard on the back", nil, "mounted outofreach", "hand contact" }, { "lets out a pleased grunt at the sight of {target}", nil, nil, "voice eyes", mute = true },
    { "strides toward {target} with arms spread", nil, "mounted", "body hand" }, { "nods as [he|she] recognizes {target}", nil, nil, "head eyes", weak = true },
    { "waves {target} over", nil, nil, "hand", weak = true }, { "nearly crushes {target}'s fingers in a handshake", nil, "mounted", "hand contact" },
    { "drags out a stool for {target}", "inn", "mounted", "hand", w = 2 }, { "pulls up [his|her] mount at the sight of {target}", "mounted", nil, "body eyes", weak = true, w = 2 },
},
manners = {
    { "doing a poor job of hiding [his|her] joy", nil, nil, "face" }, { "with a lopsided grin", nil, nil, "face" }, { "not holding back one bit", nil, nil, "body", after = "contact" },
    { "with a loud sniff", nil, "selfundead", "voice", mute = true }, { "shaking [his|her] head in disbelief", nil, nil, "head" },
},
speech = {
    { "There you are!" }, { "Still alive, are you?", nil, "undead" }, { "You took your time." }, { "I was nearly worried." }, { "Good to see that ugly mug again." },
    { "About time." }, { "I always said you'd come back." }, { "It's dull as ditchwater without you." }, { "Now, where were we?" }, { "You ain't changed. Shame." },
    { "Come on, then. Who've you been thumping?" }, { "Sit down, you look done in.", "inn", "mounted", nil, w = 2 },
    { "Still on your feet, I see.", "short", "selfshort", nil, w = 2 }, { "Have you grown again, or what?", "tall selfshort", nil, nil, w = 2 },
    { "Them demons ain't eaten you yet?", "warlock", nil, nil, w = 2 }, { "And how's that beast of yours?", "hunter", nil, nil, w = 2 },
    { "Give me back my purse and I'll give you a hug.", "rogue", nil, nil, w = 2 }, { "The clan's been asking after you.", "dwarf selfdwarf", nil, nil, w = 2 },
    { "Get over here, I've got a tale for you." }, { "Been chewing on them yarns of yours, you know." }, { "Done with your wandering, are you?" }, { "Same face as ever. Good." },
    { "A lot of road since last time." }, { "I've had nobody to grumble with." }, { "Got some catching up to do, eh?" }, { "Knew you were too stubborn to stay gone." },
    { "Your spot's still yours." },
} },
toast = {
acts = {
    { "knocks [his|her] tankard against {target}'s", nil, "mounted", "hand mug" }, { "hoists [his|her] tankard at {target}", nil, nil, "hand mug" },
    { "slides a tankard over to {target}", "inn", "mounted", "hand mug", w = 2 }, { "clinks mugs with {target}", nil, "mounted", "hand mug" },
    { "drains [his|her] mug to {target}'s health", nil, nil, "hand mug voice drunk", mute = true }, { "tops up {target}'s mug before clinking it", nil, "mounted", "hand mug" },
    { "offers {target} a pull from [his|her] flask", nil, "inn", "hand mug" }, { "raises a mug {target}'s way", nil, nil, "hand mug" }, { "bangs [his|her] mug on the table in {target}'s honor", "inn", "mounted", "hand mug" },
},
manners = {
    { "without spilling a drop", nil, nil, "body", after = "drunk" }, { "with a satisfied belch", nil, "selfundead", "face", mute = true, after = "drunk" },
    { "with a lopsided grin", nil, nil, "face" }, { "slopping ale all over the place", "inn", nil, "body voice" }, { "without any fuss", nil, nil, "face" },
},
speech = {
    { "Cheers!" }, { "Get that down you, it'll warm you up.", nil, "hot" }, { "Down the hatch!" }, { "To them that ain't here no more." }, { "To our old bones, long as they hold." },
    { "If it burns, it's good." }, { "Drink first, talk after." }, { "Next one's on you." }, { "To a good scrap, and them that walk away from it." },
    { "You look like you need it." }, { "Go easy, you ain't used to it.", "younger" }, { "At last, someone who can drink.", "dwarf", nil, nil, w = 2 },
    { "Let's see if elves can hold their ale.", "elf", "selfelf", nil, w = 2 }, { "That's a serious drink. Pace yourself.", "gnome", "selfshort", nil, w = 2 },
    { "No magic tricks in my drink, hear?", "mage", nil, nil, w = 2 }, { "Nothing better against the cold.", "cold", nil, "cold", w = 2 },
    { "In this heat, you don't say no.", "hot", nil, "hot", w = 2 }, { "Last one. Well, last but one.", "night" }, { "To our colors!", "guild", nil, nil, w = 2 },
    { "To your health, and to mine after.", nil, "undead" }, { "Empty that, so we can start over." }, { "To our feet, and every mile they've done.", nil, "selftauren" }, { "To folk who pay their debts." },
    { "To the roof, the fire and the barrel.", "inn" }, { "To you, and hang tomorrow." }, { "May your gullet never run dry." }, { "To every alehouse we ain't been thrown out of." },
    { "One for the thirst, one for the fun of it." }, { "To whoever slides under the table first.", "inn" }, { "To our mothers, who ain't looking." },
    { "Drink, before I do it for you." }, { "To life, while it lasts." }, { "You've got a quick elbow. Good sign." },
} },
battle = {
acts = {
    { "cracks [his|her] knuckles beside {target}", nil, nil, "hand eyes" }, { "nudges {target} with an elbow", nil, "mounted outofreach", "body contact", weak = true },
    { "spits in [his|her] palms and beckons {target} to follow", nil, nil, "hand" }, { "grips [his|her] weapon and steps between {target} and the foe", "weapon", "mounted", "hand body" },
    { "signals {target} to stay back", nil, "seasoned", "hand" }, { "points out the trouble ahead to {target} with a jerk of the chin", nil, nil, "head" },
    { "grits [his|her] teeth and glances at {target}", nil, nil, "face eyes" }, { "bumps fists with {target}", nil, "mounted outofreach", "hand contact" },
},
manners = {
    { "hitching up [his|her] belt", "belt", nil, "hand" }, { "rolling [his|her] shoulders", nil, nil, "body" }, { "grinning nastily", nil, nil, "face" },
    { "without taking [his|her] eyes off the foe", nil, nil, "eyes" }, { "breathing hard through [his|her] nose", nil, "selfundead", "voice", mute = true },
},
speech = {
    { "Let's show 'em!" }, { "Stay behind me if you're scared.", nil, "seasoned warrior" }, { "Hit first, talk after." }, { "Big one's mine." },
    { "Don't get under my feet.", nil, "selftauren" }, { "If I go down, you pick me up." }, { "You ready? I am." }, { "Come on, let's get it done." }, { "This is gonna hurt." },
    { "Seen uglier." }, { "You sling your spells, I'll do the rest.", "mage", nil, nil, w = 2 }, { "You'll patch me up if it goes bad, eh?", "healer", nil, nil, w = 2 },
    { "You and me, up front.", "warrior", nil, nil, w = 2 }, { "Me and your beast go in first.", "hunter", nil, nil, w = 2 }, { "I keep 'em busy, you stick 'em.", "rogue", nil, nil, w = 2 },
    { "Keep that demon from biting me.", "warlock", nil, nil, w = 2 }, { "Go bear on 'em, that'll settle it.", "druid", nil, nil, w = 2 }, { "Watch and learn.", "younger", nil, nil, w = 2 },
    { "After you. You're the one who knows how.", "seasoned", nil, nil, w = 2 }, { "You pick the spot, I'll keep 'em looking.", "gnome", "selfshort", nil, w = 2 }, { "I'll see to the kneecaps.", "selfshort" },
    { "Save your breath for the shouting after." }, { "Stay off to the side, I swing wide." }, { "In, smash, out." }, { "My fists are itching." },
    { "On the signal, we charge. I'm the signal." }, { "Stay in my shadow, it's a big one.", nil, "short selfshort" }, { "Give me some room." }, { "Don't fret, I've got a plan. Hit 'em." },
    { "Smells like a brawl." },
} },
victory = {
acts = {
    { "gives {target} a friendly shove", nil, "mounted outofreach", "body contact" }, { "wipes [his|her] brow and looks over at {target}", nil, "selfundead snow rain", "hand eyes", weak = true },
    { "catches [his|her] breath beside {target}", nil, "selfundead", "body", weak = true }, { "pumps a fist in triumph beside {target}", nil, nil, "hand" },
    { "counts [his|her] fingers in front of {target}", nil, "selfundead", "face", weak = true }, { "stows [his|her] weapon and nods to {target}", "weapon", nil, "hand head" },
    { "slaps palms with {target}", nil, "mounted outofreach selfelf", "hand contact" }, { "gives {target} a tired grin", nil, nil, "face" },
},
manners = {
    { "rubbing [his|her] own shoulder", nil, nil, "hand body" }, { "looking mighty pleased", nil, nil, "face" }, { "puffing like an ox", nil, "selfundead selftauren", "voice", mute = true },
    { "rolling [his|her] neck", nil, nil, "head" },
},
speech = {
    { "Not bad, eh?" }, { "I've had worse." }, { "Job done." }, { "You're still in one piece, that's something." }, { "Any more of 'em?" }, { "That's given me a thirst.", nil, "selfundead" },
    { "You hit 'em good." }, { "We'll do that again whenever you like." }, { "Hurts all over. Good sign.", nil, "selfundead" }, { "Don't tell nobody, but I near slipped." },
    { "Smells singed. Nice work.", "mage", nil, nil, w = 2 }, { "I'd be flat on my back without you.", "healer", nil, nil, w = 2 }, { "You hit like a falling tree.", "warrior", nil, nil, w = 2 },
    { "That beast of yours earned a bone.", "hunter", nil, nil, w = 2 }, { "Never even saw your hands move.", "rogue", nil, nil, w = 2 }, { "Your demon pulled its weight.", "warlock", nil, nil, w = 2 },
    { "You held up all right, you did.", "younger", nil, nil, w = 2 }, { "You did the heavy lifting, I'll own it.", "seasoned", nil, nil, w = 2 }, { "Gonna take a hammer to straighten all this out.", "smithing", nil, "craft" },
    { "Who's still got all their teeth?" }, { "Well, that's that." }, { "Bet we look a sight." }, { "I've had naps more restful than that." },
    { "You kept your head. Good." }, { "Right. When do we eat?" }, { "That'll learn 'em." }, { "I'm worn to the bone, but I'd do it again." },
    { "We'll be telling that one for a while." },
} },
thanks = {
acts = {
    { "claps {target} on the shoulder", nil, "mounted outofreach npc", "hand contact", weak = true }, { "scratches the back of [his|her] neck in front of {target}", nil, nil, "hand", weak = true },
    { "mumbles [his|her] thanks to {target}", nil, nil, "voice", mute = true }, { "gives {target} a nod of thanks", nil, nil, "head" }, { "grunts [his|her] thanks to {target}", nil, "selfelf", "voice", mute = true },
    { "shakes {target}'s hand a mite too hard", nil, "mounted", "hand contact", weak = true }, { "thanks {target} with a friendly shove", nil, "npc mounted outofreach", "body contact" },
    { "lifts a hand to {target} in thanks", nil, nil, "hand" }, { "stares at the ground in front of {target}", nil, "mounted", "eyes", weak = true },
},
manners = {
    { "not quite meeting {his|her} eye", nil, nil, "eyes" }, { "looking awkward", nil, nil, "face" }, { "fumbling for words", nil, nil, "voice", mute = true }, { "clearing [his|her] throat", nil, nil, "voice" },
},
speech = {
    { "Thanks, eh." }, { "Right. I owe you one." }, { "I don't forget that sort of thing. Thanks." }, { "You didn't have to. Thanks." }, { "Thanks. Next round's on me.", nil, "innkeeper" },
    { "You're a good sort. Thanks." }, { "I ain't good at saying it. Thanks." }, { "Thanks. You need muscle, you know where to look.", nil, "npc" }, { "I'll remember that. Thank you." },
    { "Much obliged. Don't go spreading it about." }, { "Thanks. Anything wants mending, it's on me.", "smithing", "smith", "craft" }, { "You've a big heart, you have. Thanks.", "short", "selfshort", nil, w = 2 },
    { "Thanks. It's good under your roof.", "innkeeper", nil, nil, w = 4 }, { "Thanks. That's solid work.", "smith", nil, nil, w = 4 }, { "Thanks. You didn't even rob me this time.", "merchant", nil, nil, w = 4 },
    { "Thanks for standing watch. Folk sleep better.", "guard", nil, nil, w = 4 }, { "Thanks for seeing to the beasts.", "stables", nil, nil, w = 4 }, { "Thanks for the lesson.", "trainer", nil, nil, w = 4 },
    { "Thanks. You hang on to that lot for me.", "banker", nil, nil, w = 4 }, { "Thanks. Save me a fat one.", "fisher", nil, nil, w = 4 },
    { "Now that was decent. Thanks." }, { "Thanks. You're all right, but don't let it swell your head.", nil, "npc" }, { "I'll pay you back, word on it." }, { "Well... thanks, is all." },
    { "Thanks. I've a long memory for such things." }, { "You did right by me. Thanks." }, { "Thanks. One day it'll be my turn." }, { "Thanks. That's a weight off." },
} },
farewell = {
acts = {
    { "waves to {target} and turns on [his|her] heel", nil, "mounted", "body hand gone", mute = true }, { "shoulders [his|her] pack with a nod to {target}", nil, "mounted", "hand" },
    { "raises a parting hand to {target}", nil, nil, "hand" }, { "takes leave of {target} with a jerk of the chin", nil, nil, "head" },
    { "gives {target} a last thump on the shoulder", nil, "npc mounted outofreach", "hand contact" }, { "grunts a goodbye at {target}", nil, "selfelf", "voice", mute = true },
    { "pushes off from {target}'s counter", "counter", "mounted", "body", weak = true, w = 2 }, { "shoves back [his|her] stool and nods to {target}", "inn", "npc mounted", "body", w = 2 },
    { "wheels [his|her] mount about with a wave to {target}", "mounted", nil, "body hand", w = 3 },
},
manners = {
    { "tugging [his|her] belt straight", "belt", nil, "hand" }, { "without any fuss", nil, nil, "face" }, { "yawning", "evening", "selfundead", "voice", mute = true }, { "without looking back", nil, nil, "eyes", mute = true, after = "gone" },
},
speech = {
    { "Right, be seeing you!" }, { "Can't stand here all day. So long." }, { "Look after yourself." }, { "Try and stay alive.", nil, "npc undead" }, { "We'll cross paths again." }, { "Don't go dying of something stupid.", nil, "npc undead" },
    { "Well, I'm off." }, { "Till next time. You're buying.", nil, "npc" }, { "Safe road!" }, { "Get some sleep, you look rough. Night.", "night", "npc" }, { "It's getting late, I'm heading in.", "evening" },
    { "Wrap up, it's bitter. Bye.", "cold", nil, "cold", w = 2 }, { "Don't hang about here on your own.", "grim", "npc", nil, w = 3 }, { "Watch your footing out there.", "outdoors", "npc" },
    { "Don't get yourself into bother. So long.", "short", "selfshort", nil, w = 2 }, { "And go easy with the fire. Bye.", "mage", nil, nil, w = 2 }, { "Keep them hands in your own pockets. So long.", "rogue", nil, nil, w = 2 },
    { "Feed that beast well. Bye now.", "hunter", nil, nil, w = 2 }, { "May your mug never run dry.", "dwarf selfdwarf", nil, nil, w = 2 }, { "Wear them colors well. So long.", "guild", nil, nil, w = 2 },
    { "Keep a barrel cool for me.", "innkeeper", nil, nil, w = 4 }, { "Good watch. Don't nod off.", "guard", nil, nil, w = 4 }, { "Don't let that forge go cold.", "smith", nil, nil, w = 4 },
    { "I'll be back when my purse is heavier.", "merchant", nil, nil, w = 4 }, { "Give 'em a feed from me. So long.", "stables", nil, nil, w = 3 }, { "I'm off to practice all that. Be seeing you.", "trainer", nil, nil, w = 4 },
    { "Paws off my coin while I'm gone.", "banker", nil, nil, w = 4 }, { "Good fishing to you.", "fisher", nil, nil, w = 4 },
    { "Well, the road's waiting.", nil, "npc" }, { "Take care of that hide of yours." }, { "I'm off before I take root." }, { "See you one of these days." },
    { "Anyone gives you bother, say you know me. So long." }, { "Say hello to your kin from me. Bye." }, { "Right. I'm going, and no weeping." }, { "Eat something when you get the chance. So long.", nil, "npc tauren orc dwarf" },
    { "We'll do this again sometime.", nil, "npc" }, { "Eyes open and belly full. So long." }, { "I'm off, got miles to make.", "outdoors", "npc" }, { "I've had worse company. So long." },
    { "My boots are getting restless. Bye.", nil, "selftauren" }, { "Stand tall and hit straight. So long.", nil, "npc" }, { "Till the roads cross again." },
} },
}

---------------------------------------------------------------- Dwarves
V.Dwarf = { accent = "dwarf",
manners = {
    { "and says with a rolling burr", nil, nil, "voice", voiced = true }, { "and booms", nil, "mysterious selftauren", "voice", voiced = true },
    { "and mutters into [his|her] beard", "beard", "jovial", "voice", voiced = true },
},
speech = {
    greet = {
        { "Aye, well met.", nil, "noble mysterious" }, { "Och, look what the wind blew in!", nil, "noble mysterious npc" },
        { "By my beard, company!", "beard", "npc mysterious" }, { "The mountain sends its greetings." }, { "May the stone hold firm under you." },
        { "By my father's beard, what a day!", "day", "mysterious" }, { "Solid as bedrock, by the look of you.", nil, "npc" }, { "Thirsty sort of spot, isn't it?", nil, "noble" },
        { "Now there's someone with both feet on the ground.", nil, "npc mysterious" }, { "Good rock, a good fire and good company. What more is there?", nil, "mysterious" },
        { "I miss the tunnels. Too much sky out here.", "outdoors" }, { "Ho there, and a good day to you!", "day", "mysterious" },
        { "Well met, by the hammer!", nil, "mysterious" }, { "A dwarven ale, or failing that, an ale.", "innkeeper" }, { "That iron's been well beaten.", "smith" },
        { "By my forebears, it's good to set down the pack." },
    },
    present = {
        { "{me}, of Khaz Modan. And proud of it." }, { "{me}, of the mountain folk." }, { "{me}. Hard head and a solid word." }, { "{me}. A name cut in stone." },
        { "{me}. My forebears dug out half of Ironforge." }, { "{me}. Where I'm from, you wear your name like armor." },
        { "I'm {me}, out of Ironforge. The rest wants a mug in hand.", nil, "mysterious" },
    },
    friend = {
        { "Och, there you are, {lad|lass}!", nil, "noble mysterious" },
        { "By my beard, at last!", "beard" }, { "The mountain's been empty without you." }, { "I've been saving a keg for this very day." }, { "Come here, and mind your ribs!", nil, "noble mysterious mounted" },
        { "Friendship's like good iron. It holds." }, { "By my father's hammer, what joy!", nil, "mysterious" }, { "The fire's still warm, and there's a seat by it." },
        { "A true companion's rarer than mithril." },
    },
    toast = {
        { "Get it down you, {lad|lass}!", nil, "noble mysterious" },
        { "To Khaz Modan!" }, { "To the beards of our fathers!" }, { "May the barrel have no bottom!" }, { "An empty mug is an insult to the ancestors." }, { "To fire, iron and ale!" },
        { "May our beards dip deep in the foam!", "beard", "noble mysterious" }, { "To the stone, that gave us everything." }, { "First swallow for the mountain, the rest for us." },
        { "A full keg and a glad heart!", nil, "mysterious" }, { "To the hammer, the anvil and the thirst!" },
    },
    battle = {
        { "Aye, let's be at them!", nil, "noble mysterious" },
        { "For Khaz Modan!" }, { "Stone doesn't give ground. Nor do I." }, { "By my father's hammer, forward!" }, { "A dwarf doesn't bend, a dwarf strikes." },
        { "The first hammer blow is always the best one." }, { "They'll break their teeth on this rock." }, { "Close ranks. The mountain doesn't crumble." },
        { "Ironforge, with me!", nil, "mysterious" }, { "While one dwarf stands, the line stands." },
    },
    victory = {
        { "Aye, that's the way to do it!", nil, "noble mysterious" },
        { "Khaz Modan still stands!" }, { "That was dwarf work, and good work." }, { "By my beard, that rattled the bones!", "beard", "noble mysterious" }, { "That's worth a keg." },
        { "My head's harder than theirs." }, { "Ironforge can be proud." }, { "The rock's still here. They aren't." }, { "That calls for tapping a barrel!", nil, "noble mysterious" },
        { "My forebears must have heard that one." },
    },
    thanks = {
        { "Och, you're a good {lad|lass}. Thank you.", nil, "noble mysterious npc" },
        { "On my word as a dwarf, I'll repay it." }, { "A dwarf never forgets a debt. Thank you." }, { "Thank you. That one's carved in stone." }, { "By my beard, thank you!", "beard", "mysterious" },
        { "My thanks. That's worth a full mug.", nil, "innkeeper" }, { "Thank you. The mountain has a long memory, and so do I." }, { "Thank you. That deed's worth its weight in mithril." },
        { "By my forebears, thank you." },
    },
    farewell = {
        { "Off you go, then, {lad|lass}. Mind how you go.", nil, "noble mysterious npc" },
        { "May your road be as sound as stone.", nil, "npc" }, { "There's always a fire and a mug waiting in Ironforge." }, { "Hot iron and cold ale to you!" }, { "The mountain calls." },
        { "Beard to the wind, and straight ahead!", "beard", "noble mysterious" }, { "May the ancestors watch your road." }, { "The tunnels run long, but they all end at a tavern.", nil, "mysterious" },
        { "Till the next keg!", nil, "noble mysterious" }, { "Keep your feet on the ground." },
    },
} }

---------------------------------------------------------------- Trolls
V.Troll = { accent = "troll",
manners = {
    { "and drawls", nil, nil, "voice", voiced = true }, { "and chuckles low before saying", nil, "noble", "voice", voiced = true },
    { "and says in a lilting voice", nil, "selfman", "voice", voiced = true },
},
speech = {
    greet = {
        { "Hey there, mon.", "rough" }, { "How you be, mon?", "jovial" }, { "The spirits be with you.", nil, "rough" }, { "Go on, I be all ears.", "npc" },
        { "What brings you my way, mon?", nil, "npc mysterious noble" }, { "The loa be watching, you know." }, { "Well now, a friendly face.", "known" }, { "The spirits told me you'd come.", "mysterious" },
        { "Sit, the fire be warm.", "inn", "npc" }, { "You got the look of one who's walked far.", "outdoors", "npc" },
    },
    present = {
        { "I be {me}." }, { "{me}, of the Darkspear." }, { "They be calling me {me}." }, { "{me}. Remember it, the spirits will." }, { "The name be {me}, mon.", nil, "noble mysterious" },
    },
    friend = {
        { "Look who the loa sent back!" }, { "My old friend! The spirits be kind." }, { "Too long, mon. Too long.", nil, "noble mysterious" }, { "I kept a place by the fire for you." },
        { "I be glad to see you breathing.", nil, "undead" }, { "The bones said you'd return." },
    },
    toast = {
        { "To the Darkspear!" }, { "To the loa, and to us!" }, { "Drink up, mon.", nil, "noble mysterious" }, { "To the islands we left behind." }, { "May the spirits never go thirsty." },
        { "To them that walk with the loa now." },
    },
    battle = {
        { "Let the loa watch this!" }, { "For the Darkspear!" }, { "They be in for some bad voodoo." }, { "Time to make some trouble.", nil, "noble" }, { "The spirits be hungry." },
        { "Stay sharp, mon.", nil, "noble mysterious" },
    },
    victory = {
        { "That be some strong voodoo!" }, { "The loa be pleased." }, { "Now that be how you do it." }, { "Too easy, mon.", nil, "noble mysterious" }, { "The spirits fought with us." },
        { "We still be standing." },
    },
    thanks = {
        { "Thank you, mon.", nil, "noble mysterious" }, { "The loa saw that. Thank you." }, { "I won't be forgetting it. Thank you." }, { "You be good people. Thank you." },
        { "My thanks. The spirits will repay you." }, { "You did me a good turn. Thank you." },
    },
    farewell = {
        { "Stay out of trouble, mon.", nil, "noble mysterious" }, { "Spirits be with you." }, { "May the loa watch your back." }, { "I be seeing you." }, { "Walk careful out there." },
        { "Go well, and keep the bad voodoo off." },
    },
} }

---------------------------------------------------------------- Accents
-- On the speech, a space put before it, markup still in place. Longest forms first.
local DWARF = {
    { "%f[%a]You're%f[%A]", "Yer" }, { "%f[%a]you're%f[%A]", "yer" }, { "%f[%a]You've%f[%A]", "Ye've" }, { "%f[%a]you've%f[%A]", "ye've" },
    { "%f[%a]Your", "Yer" }, { "%f[%a]your", "yer" }, { "%f[%a]You%f[%A]", "Ye" }, { "%f[%a]you%f[%A]", "ye" },
    { "%f[%a]Yes%f[%A]", "Aye" }, { "%f[%a]yes%f[%A]", "aye" }, { "%f[%a]My%f[%A]", "Me" }, { "%f[%a]my%f[%A]", "me" }, { "%f[%a]of the%f[%A]", "o' the" },
    { "%f[%a]girl%f[%A]", "lass" }, { "(%a[aeiou]%a+)ing%f[^%a']", "%1in'" }, { "(%a%a%a+)ing%f[^%a']", "%1in'" },
}
local TROLL = {
    { "%f[%a]I'm%f[%A]", "I be" }, { "%f[%a]We're%f[%A]", "We be" }, { "%f[%a]we're%f[%A]", "we be" }, { "%f[%a]They're%f[%A]", "Dey be" }, { "%f[%a]they're%f[%A]", "dey be" },
    { "%f[%a]You're%f[%A]", "Ya be" }, { "%f[%a]you're%f[%A]", "ya be" }, { "%f[%a]You are%f[%A]", "Ya be" }, { "%f[%a]you are%f[%A]", "ya be" },
    { "%f[%a]You'll%f[%A]", "Ya will" }, { "%f[%a]you'll%f[%A]", "ya will" }, { "%f[%a]yourself%f[%A]", "yaself" },
    { "%f[%a]Your%f[%A]", "Ya" }, { "%f[%a]your%f[%A]", "ya" }, { "%f[%a]You%f[%A]", "Ya" }, { "%f[%a]you%f[%A]", "ya" },
    { "%f[%a]That%f[%A]", "Dat" }, { "%f[%a]that%f[%A]", "dat" }, { "%f[%a]This%f[%A]", "Dis" }, { "%f[%a]this%f[%A]", "dis" },
    { "%f[%a]The%f[%A]", "Da" }, { "%f[%a]the%f[%A]", "da" }, { "(%a%a%a+)ing%f[^%a']", "%1in'" },
    { "{salutation}([%.!%?])", "{salutation}, mon%1" },
}

---------------------------------------------------------------- Noble: greetings, introductions, townsfolk
P.noble.acts = {
    { "greets {target} with a respectful nod", nil, nil, "head" },
    { "bows to {target}", nil, "mounted", "body" },
    { "lays a hand over [his|her] heart in greeting to {target}", nil, nil, "hand" },
    { "offers {target} a courteous greeting", nil, nil, "voice" },
    { "bows slightly before {target}", nil, "mounted", "body" },
    { "halts at a polite distance from {target}", nil, "mounted companion", "body", weak = true },
    { "favors {target} with a kindly look", nil, "seasoned", "eyes face" },
    { "raises an open hand to {target} in peace", "stranger", nil, "hand" },
    { "turns to face {target}", nil, nil, "body", weak = true },
    { "steps forward to meet {target}", nil, "mounted counter", "body", weak = true },
    { "salutes {target} respectfully", nil, nil, "face hand" },
    { "makes way for {target}", nil, "mounted present npc inn companion", "body" },
    { "lowers [his|her] weapon before {target}", "weapon", "present npc inn city", "hand" },
    { "clasps {target}'s forearm", "known", "mounted", "hand contact" },
    { "rests a hand on {target}'s shoulder", "companion", "mounted outofreach", "hand contact", w = 2 },
    { "rises from the table as {target} draws near", "inn", "npc mounted", "body mug", w = 2 },
    { "invites {target} to sit with a gesture", "inn", "npc mounted", "hand mug", w = 2 },
    { "salutes {target} from the saddle", "mounted", nil, "body hand", w = 3 },
    { "draws off a glove and offers [his|her] hand to {target}", "present gloves", "mounted", "hand contact" },
    { "presents [himself|herself] before {target}", "present", "mounted", "body", weak = true },
    { "gives {target} a salute in proper form", "guard", nil, "hand", w = 3 },
    { "waits for {target} to look up from the work at hand", "counter", "mounted", "eyes", w = 2 },
}
P.noble.manners = {
    { "without haste", nil, nil, "face", after = "body" }, { "with a solemn air", nil, "companion", "face" }, { "with some reserve", "stranger", nil, "face" },
    { "holding {his|her} gaze", nil, "npc", "eyes" }, { "standing tall", nil, "mounted", "body" },
    { "with a quiet smile", "known", nil, "face" }, { "making no secret of [his|her] pleasure", "companion", nil, "face", w = 2 },
    { "drawing [his|her] cloak closer against the cold", "cold cloak", "selfundead", "hand cold", w = 2 }, { "dabbing discreetly at [his|her] brow", "hot", "selfundead", "hot hand", w = 2 },
    { "hiding [his|her] weariness", "evening", "selfundead", "face" }, { "and speaks low so as to wake no one", "night inn", nil, "voice", w = 2, voiced = true, quiet = true },
    { "setting down [his|her] cup", "inn", nil, "hand mug", w = 2 }, { "brushing a smear of soot from [his|her] sleeve", "smithing", nil, "hand craft", w = 2 },
    { "and says in a measured voice", nil, nil, "voice", voiced = true }, { "and asks courteously", nil, nil, "voice", voiced = true, asks = true },
    { "patting [his|her] mount's neck", "mounted", nil, "hand", w = 2 },
    { "bending a little to see {him|her} better", "short", "selfshort npc mounted", "head body", w = 2 },
}
P.noble.speech = {
    { "{salutation} to you.", nil, "present" }, { "{salutation}. I hope I am not disturbing you." }, { "May your road be gentle.", "outdoors", "npc" },
    { "May I be of service?", "stranger" }, { "You seem to be seeking your way.", "stranger outdoors" }, { "It is good to meet an honest face.", "stranger" },
    { "Our paths cross once more.", "known" }, { "There you are. How do you fare?", "known" }, { "I had kept a fond memory of you.", "known" },
    { "Your absence has been felt.", "companion", nil, nil, w = 2 }, { "I am glad to find you alive.", "companion", "undead", nil, w = 2 },
    { "The day promises to be a long one.", "morning" }, { "The hour is late. Take some rest.", "night", "npc" }, { "Evening has fallen quickly.", "evening" },
    { "Beware the cold, it forgives no one.", "cold", "npc", "cold", w = 2 }, { "Spare your water under this sun.", "hot day", "npc", "hot", w = 2 },
    { "This land is cursed. Stay on your guard.", "grim", nil, nil, w = 3 }, { "Will you share my table?", "inn", "npc", "mug", w = 2 },
    { "This city never sleeps.", "city night" }, { "Your armor could use a touch of the hammer. Come and see me.", "smithing armored", "npc", "craft", w = 2 },
    { "I have always admired the work of the dwarves.", "dwarf", "selfdwarf npc", nil, w = 2 }, { "May our ancestors watch over you.", "dwarf selfdwarf", nil, nil, w = 3 },
    { "Your people have built marvels.", "gnome", "selfgnome npc", nil, w = 2 }, { "May the moon light your steps.", "elf", nil, nil, w = 2 },
    { "Humans have the courage of those whose years are few.", "human", "selfhuman npc" }, { "The honor of the orcs needs no proving.", "orc", "selforc npc", nil, w = 2 },
    { "May your loa look kindly on you.", "troll", "selftroll", nil, w = 2 }, { "Your calm is a lesson to us all.", "tauren", "selftauren npc", nil, w = 2 },
    { "Death has not robbed you of your manners.", "undead", "selfundead npc", nil, w = 2 }, { "Your eyes have seen the world from higher than ours.", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "Your arm will be precious, should trouble come.", "warrior", nil, nil, w = 2 },
    { "The Light keep you, brother.", "paladin man selfpaladin", nil, nil, w = 3 }, { "The Light keep you, sister.", "paladin woman selfpaladin", nil, nil, w = 3 },
    { "Your prayers are worth many blades.", "priest", nil, nil, w = 3 }, { "Use your learning wisely.", "mage", nil, nil, w = 2 },
    { "I do not judge your art, but I do watch it.", "warlock", nil, nil, w = 3 }, { "Your companion is a fine sight.", "hunter", nil, nil, w = 2 },
    { "Discretion is a virtue, they say.", "rogue", nil, nil, w = 2 }, { "The wild has found a guardian in you.", "druid", nil, nil, w = 2 },
    { "Everyone begins somewhere. Hold fast.", "younger", "npc", nil, w = 2 }, { "Your reputation precedes you.", "seasoned stranger", nil, nil, w = 2 },
    { "We serve the same banner.", "guild", nil, nil, w = 2 },
    { "Yours is a welcoming house.", "innkeeper", nil, nil, w = 4 }, { "Might you have a room for tonight?", "innkeeper", "morning", nil, w = 3 },
    { "That is remarkable work.", "smith", nil, nil, w = 3 }, { "Your wares are well spoken of.", "merchant", nil, nil, w = 4 },
    { "Thank you for watching over us.", "guard", nil, nil, w = 4 }, { "Your animals are well cared for.", "stables", nil, nil, w = 4 },
    { "I have come to learn, if you will have me.", "trainer", nil, nil, w = 4 }, { "I admire your patience. I have not half of it.", "fisher", nil, nil, w = 3 },
    { "My savings are in good hands.", "banker", nil, nil, w = 4 }, { "The welcome is always warm with you.", "npc liked", nil, nil, w = 2 },
    { "What a happy meeting.", nil, "npc" }, { "May I walk a few steps with you?", "outdoors", "npc mounted" }, { "My humble greetings." }, { "Your company honors me.", nil, "npc" },
    { "I trust the day is treating you well.", "day" }, { "I had heard good things of this house. Now I see why.", "inn", "known" },
    { "Let us talk a while, if you will." }, { "Fortune is sometimes kind.", nil, "npc" },
    { "How is the road hereabouts?", "outdoors" }, { "I would be grateful for your counsel.", "npc" }, { "Forgive my intrusion.", "npc" }, { "Grant me a moment, I pray you.", "npc" },
    { "I was advised to seek you out.", "npc", "liked" }, { "I shall not take much of your time.", "npc" },
    { "I am {me}. Whom do I have the honor of addressing?", "present" }, { "Allow me to introduce myself. I am {me}.", "present" }, { "{me}, at your service.", "present" },
    { "I am called {me}. You have nothing to fear from me.", "present", "seasoned" }, { "My name is {me}. Should you need aid, you have only to ask.", "present" },
    { "{me}. My hammer is at your disposal.", "present smithing", nil, "craft", w = 2 }, { "I am {me}. Will you do me the pleasure of sitting?", "present inn", nil, "mug", w = 2 },
    { "{me}, servant of the Light.", "present selfpaladin", nil, nil, w = 2 },
    { "I am {me}. It is a pleasure to make your acquaintance.", "present" }, { "{me} is my name. And yours?", "present" },
    { "{me}. I am truly honored to meet you.", "present" }, { "I am {me}. I hope we shall be friends.", "present" }, { "They call me {me}. May I know your name?", "present" },
}

---------------------------------------------------------------- Noble: the other gestures
P.noble.gestures = {
friend = {
acts = {
    { "welcomes {target} warmly", nil, nil, "face" }, { "lays a hand on {target}'s shoulder", nil, "mounted outofreach", "hand contact", weak = true },
    { "steps toward {target} with both hands outstretched", nil, "mounted", "body hand" }, { "clasps {target}'s hand and holds it long", nil, "mounted", "hand contact" },
    { "bows to {target} with open joy", nil, "mounted", "body face" }, { "rises to welcome {target}", "inn", "mounted", "body", w = 2 },
    { "embraces {target}", nil, "mounted outofreach", "hand contact" }, { "greets {target} as one greets kin", nil, nil, "face" },
    { "dismounts to welcome {target}", "mounted", nil, "body", w = 2 },
},
manners = {
    { "making no secret of [his|her] delight", nil, nil, "face" }, { "with quiet feeling", nil, nil, "face" }, { "bowing [his|her] head", nil, nil, "head body" },
    { "heedless of etiquette", nil, nil, "face", after = "contact" },
},
speech = {
    { "It gladdens me to see you." }, { "The days were long without you." }, { "Here is a face I hoped to see again." }, { "I have missed you, I confess." },
    { "I hope the road has been merciful to you." }, { "I still owe you a long conversation." }, { "How do those dear to you fare?" }, { "You were in my thoughts more than once." },
    { "Nothing could have pleased me more." }, { "Sit, I beg you.", "inn", "mounted", nil, w = 2 }, { "Your prayers must have watched over me.", "priest", nil, nil, w = 2 },
    { "The Light brings us together once more.", "paladin selfpaladin", nil, nil, w = 3 }, { "Your faithful companion is well, I see.", "hunter", nil, nil, w = 2 },
    { "You have grown in bearing since last we met.", "younger", nil, nil, w = 2 }, { "I am the richer for seeing you again." }, { "Come, tell me all that has passed." },
    { "My heart is lighter for this." }, { "You are as welcome as the spring." }, { "May we not be parted so long again." }, { "Old friends are a rare treasure." },
    { "I had not dared hope for this." }, { "You look well. That is good to see." },
} },
toast = {
acts = {
    { "raises [his|her] cup in {target}'s honor", nil, nil, "hand mug" }, { "tilts [his|her] glass toward {target}", nil, nil, "hand mug" },
    { "pours {target} a drink before lifting [his|her] own", "inn", "mounted", "hand mug", w = 2 }, { "touches cups with {target}", nil, "mounted", "hand mug" },
    { "lifts [his|her] cup high to {target}", nil, nil, "hand mug" }, { "drinks to {target}'s health", nil, nil, "hand mug voice", mute = true },
    { "rises with [his|her] cup to salute {target}", nil, "mounted", "hand mug body" },
},
manners = {
    { "with a gracious smile", nil, nil, "face" }, { "with great solemnity", nil, nil, "face" }, { "meeting {his|her} eyes", nil, nil, "eyes" }, { "without spilling a drop", nil, nil, "body" },
},
speech = {
    { "To your health.", nil, "undead" }, { "To those we have lost." }, { "May your house prosper." }, { "To absent friends, and present ones." }, { "To honor, and to those who keep it." },
    { "To the roads that brought us here." }, { "May peace find you." }, { "To your kin, wherever they may be." }, { "To better days." }, { "Long life and clear skies to you.", nil, "undead" },
    { "To courage, which is never wasted." }, { "May this be the least of your joys." }, { "To the Light that guides us.", "paladin selfpaladin", nil, nil, w = 3 },
    { "To Elune, who watches the night.", "elf selfelf", nil, nil, w = 2 }, { "To your forefathers and their halls.", "dwarf", nil, nil, w = 2 },
    { "Let this warm us both.", "cold", nil, "cold", w = 2 }, { "To cool shade and sweet water.", "hot", nil, "hot", w = 2 }, { "To the colors we share.", "guild", nil, nil, w = 2 },
    { "To the night, and a safe waking.", "night" }, { "To our host and this good house.", "inn" }, { "May we drink together many times more." }, { "To friendship, old or new." },
} },
battle = {
acts = {
    { "draws [his|her] weapon and salutes {target}", "weapon", "mounted", "hand" }, { "takes [his|her] place at {target}'s side", nil, nil, "body", weak = true },
    { "lays a hand on {target}'s arm", nil, "mounted outofreach", "hand contact", weak = true }, { "exchanges a solemn nod with {target}", nil, nil, "head" },
    { "raises [his|her] weapon to {target} in pledge", "weapon", nil, "hand" }, { "steps forward to shield {target}", nil, "mounted seasoned", "body" },
    { "looks {target} steadily in the eye", nil, nil, "eyes", weak = true }, { "makes a warding sign over {target}", nil, "mounted outofreach", "hand face" },
},
manners = {
    { "with a steady gaze", nil, nil, "eyes" }, { "without a tremor", nil, nil, "face" }, { "settling [his|her] armor", nil, nil, "hand body" },
    { "drawing a long breath", nil, "selfundead", "voice body" }, { "with a grave face", nil, nil, "face" },
},
speech = {
    { "Stand fast. I am with you." }, { "Whatever comes, we meet it together." }, { "Courage. We have cause enough." }, { "Stay close to me.", nil, "seasoned" },
    { "Fight well, and come back." }, { "I trust my back to you." }, { "Let them find us ready." }, { "Honor guide your arm." }, { "Hold, and do not waver." },
    { "May fortune favor us." }, { "Together we shall prevail." }, { "The Light protect you.", "paladin selfpaladin", nil, nil, w = 3 }, { "Elune watch over us.", "selfelf", nil, nil, w = 2 },
    { "Lend us your healing, should we falter.", "healer", nil, nil, w = 2 }, { "Your spells and my arm, then.", "mage", nil, nil, w = 2 }, { "Lead, and I shall follow.", "seasoned", nil, nil, w = 2 },
    { "Stay behind me and watch closely.", "younger", nil, nil, w = 2 }, { "Let your companion guard our flank.", "hunter", nil, nil, w = 2 }, { "Strike from the shadows. I will hold their eyes.", "rogue", nil, nil, w = 2 },
    { "Do not let them divide us." }, { "What we defend is worth the cost." }, { "Be swift, and be careful." }, { "Mine is the first blow, if you permit." },
    { "We do not yield." },
} },
victory = {
acts = {
    { "salutes {target} with [his|her] weapon", "weapon", nil, "hand" }, { "bows [his|her] head to {target}", nil, nil, "head" },
    { "clasps {target}'s forearm", nil, "mounted", "hand contact" }, { "puts away [his|her] weapon and turns to {target}", "weapon", nil, "hand", weak = true },
    { "catches [his|her] breath at {target}'s side", nil, "selfundead", "body", weak = true }, { "bows to {target} in tribute", nil, "mounted", "body" },
    { "looks over at {target}", nil, nil, "eyes", weak = true }, { "lays a hand over [his|her] heart before {target}", nil, nil, "hand", weak = true },
},
manners = {
    { "with a weary smile", nil, nil, "face" }, { "with evident relief", nil, nil, "face" }, { "wiping [his|her] brow", nil, "selfundead", "hand" }, { "with a solemn air", nil, nil, "face" },
},
speech = {
    { "Well fought." }, { "It was an honor to stand beside you." }, { "Are you unharmed?" }, { "We may be proud of this fight." }, { "My thanks for your courage." },
    { "You did not waver." }, { "Catch your breath. You have earned it.", nil, "undead" }, { "It is over, for now." }, { "Spare a thought for the fallen." }, { "A hard fight, honorably won." },
    { "I could not have wished for a better companion." }, { "Your skill does you great credit." }, { "The Light was with us.", "paladin selfpaladin", nil, nil, w = 3 },
    { "Elune smiled on us.", "selfelf", nil, nil, w = 2 }, { "Your healing kept us standing.", "healer", nil, nil, w = 2 }, { "Your arm was never idle.", "warrior", nil, nil, w = 2 },
    { "You acquitted yourself nobly.", "younger", nil, nil, w = 2 }, { "I have learned much from watching you.", "seasoned", nil, nil, w = 2 }, { "Your companion fought bravely.", "hunter", nil, nil, w = 2 },
    { "Your sorcery served us well.", "mage", nil, nil, w = 2 }, { "Let us not boast. Let us be thankful." }, { "This deed will be remembered." },
    { "Rest now. I shall keep watch." },
} },
thanks = {
acts = {
    { "thanks {target} with a bow of the head", nil, nil, "head" }, { "lays a hand on [his|her] heart before {target}", nil, nil, "hand", weak = true },
    { "gravely takes {target}'s hand", nil, "mounted", "hand contact face", weak = true }, { "bows deeply before {target}", nil, "mounted", "body", weak = true },
    { "bows to {target} in gratitude", nil, "mounted", "body" }, { "thanks {target} with real warmth", nil, nil, "face" },
    { "thanks {target} most courteously", nil, nil, "face" },
},
manners = {
    { "meeting {his|her} eyes", nil, nil, "eyes" }, { "with plain sincerity", nil, nil, "face" }, { "and says, weighing each word", nil, nil, "voice face", voiced = true }, { "smiling", nil, nil, "face" },
},
speech = {
    { "I am in your debt." }, { "I shall not forget this." }, { "You have all my gratitude." }, { "It is more than I had hoped for. Thank you." }, { "Your kindness does you honor." }, { "A thousand thanks to you." },
    { "If ever I may repay you, only say so. Thank you." }, { "Thank you. Few would have done as much.", nil, "npc" }, { "You have my word and my friendship. Thank you.", nil, "npc" }, { "I thank you from my heart." },
    { "Thank you. It will not go unrepaid." }, { "You have been most generous. Thank you." }, { "Accept my sincere thanks." }, { "The Light bless you for it.", "paladin selfpaladin", nil, nil, w = 3 },
    { "Elune bless you for this.", "selfelf", nil, nil, w = 2 }, { "Thank you. Your hospitality is a blessing.", "innkeeper", nil, nil, w = 4 }, { "Thank you. Your craft is beyond reproach.", "smith", nil, nil, w = 4 },
    { "Thank you for your honest dealing.", "merchant", nil, nil, w = 4 }, { "Thank you for your vigilance.", "guard", nil, nil, w = 4 }, { "Thank you for your care of the animals.", "stables", nil, nil, w = 4 },
    { "Thank you for your teaching.", "trainer", nil, nil, w = 4 }, { "You look after what is mine. I thank you.", "banker", nil, nil, w = 4 }, { "Thank you. May your nets be full.", "fisher", nil, nil, w = 4 },
    { "Thank you. You are a true friend.", "companion" }, { "My gratitude goes with you." },
} },
farewell = {
acts = {
    { "takes courteous leave of {target}", nil, nil, "face" }, { "bows to {target} and withdraws", nil, "mounted", "body gone", mute = true },
    { "salutes {target} one last time", nil, nil, "hand" }, { "lays a hand on [his|her] heart in parting from {target}", nil, nil, "hand" },
    { "inclines [his|her] head in farewell to {target}", nil, nil, "head" }, { "clasps {target}'s forearm in parting", nil, "mounted npc", "hand contact" },
    { "rises and bids {target} farewell", "inn", "mounted", "body", w = 2 }, { "gathers the reins and salutes {target}", "mounted", nil, "body hand", w = 3 },
},
manners = {
    { "with some regret", nil, nil, "face" }, { "adjusting [his|her] cloak", "cloak", nil, "hand body" }, { "without haste", nil, nil, "body face" }, { "with a last smile", nil, nil, "face" },
},
speech = {
    { "Farewell." }, { "May the road be kind to you." }, { "Here our roads part. Fare you well." }, { "Until we meet again." }, { "Take care of yourself." },
    { "May your steps be sure." }, { "I hope to see you soon. Farewell." }, { "I must take my leave." }, { "Go in peace." }, { "May fortune walk with you." },
    { "Rest well. Good night.", "night" }, { "Have a fair evening. Farewell.", "evening" }, { "Keep warm on your way. Farewell.", "cold", "npc", "cold", w = 2 }, { "Tread with care in these lands. Farewell.", "grim", "npc", nil, w = 3 },
    { "The Light go with you.", "paladin selfpaladin", nil, nil, w = 3 }, { "Elune be with you.", "selfelf", nil, nil, w = 2 }, { "May the Earth Mother watch over you.", "tauren", nil, nil, w = 2 },
    { "May your forge never cool. Farewell.", "smith", nil, nil, w = 4 }, { "May your house stay full and merry. Farewell.", "innkeeper", nil, nil, w = 4 }, { "May your watch be a quiet one.", "guard", nil, nil, w = 4 },
    { "May your trade prosper. Farewell.", "merchant", nil, nil, w = 4 }, { "I shall put your lessons to use. Farewell.", "trainer", nil, nil, w = 4 },
    { "Until our banners meet again.", "guild", nil, nil, w = 2 }, { "It has been a pleasure. Farewell." }, { "Do not be a stranger. Farewell.", nil, "npc" },
} },
}

---------------------------------------------------------------- Mysterious: greetings, introductions, townsfolk
P.mysterious.acts = {
    { "makes a discreet sign to {target}", nil, nil, "hand" }, { "greets {target} with no more than a look", nil, nil, "eyes face", mute = true },
    { "barely inclines [his|her] head to {target}", nil, nil, "head" }, { "watches {target} for a long moment", nil, "npc", "eyes", weak = true },
    { "goes still a few paces from {target}", nil, "mounted", "body", weak = true }, { "appears without a sound beside {target}", nil, "mounted inn npc", "body", weak = true },
    { "sketches a salute to {target}", nil, nil, "hand" }, { "touches the edge of [his|her] hood as [he|she] passes {target}", "hood", nil, "hand" },
    { "slowly turns [his|her] eyes to {target}", nil, nil, "eyes" }, { "murmurs a greeting to {target}", nil, nil, "voice", mute = true },
    { "circles {target} without taking [his|her] eyes off {him|her}", "stranger", "mounted inn", "body eyes" }, { "salutes {target} from a distance", nil, "npc present", "body hand" },
    { "leans in toward {target}", nil, "mounted", "body contact", weak = true },
    { "slips to {target}'s side", "known", "mounted", "body", weak = true }, { "briefly presses {target}'s hand", "companion", "mounted", "hand contact", w = 2 },
    { "waves {target} toward an empty chair", "inn", "npc mounted", "hand mug", w = 2 }, { "slides a cup toward {target}", "inn", "npc mounted", "hand mug", w = 2 },
    { "brings [his|her] mount across {target}'s path", "mounted", "npc", "body", weak = true, w = 2 }, { "lets {target} speak first", "counter", nil, "voice", mute = true, w = 2 },
    { "gives {target} a sign so slight it is nearly missed", "guard", nil, "hand", w = 2 }, { "pushes back [his|her] hood before {target}", "present hood", nil, "hand face" },
    { "turns at last to {target}", "present", nil, "voice", weak = true },
}
P.mysterious.manners = {
    { "without a word", nil, nil, "voice", mute = true }, { "betraying nothing", nil, nil, "face" }, { "with an unreadable smile", nil, nil, "face" },
    { "keeping to the shadows", nil, "day mounted", "body" }, { "with a glance over [his|her] shoulder", nil, nil, "eyes" },
    { "and whispers", nil, nil, "voice", voiced = true, quiet = true }, { "and murmurs", nil, nil, "voice", voiced = true, quiet = true }, { "and says very low", nil, nil, "voice", voiced = true, quiet = true },
    { "counting the exits", "inn", nil, "eyes", w = 2 }, { "turning a coin over between [his|her] fingers", nil, nil, "hand" },
    { "seeming not to feel the cold", "cold", nil, "cold face", w = 2 }, { "cool as ever", "hot", nil, "hot face", w = 2 },
    { "melting back into the city", "city", "mounted counter present", "body", mute = true }, { "lifting [his|her] eyes to the stars", "night outdoors", nil, "eyes", w = 2 },
    { "crushing a sprig of herb between [his|her] fingers", "herbs", nil, "hand craft", w = 2 },
    { "like someone with a secret to share", "companion", nil, "face", w = 2 },
}
P.mysterious.speech = {
    { "{salutation}. Keep your voice down." }, { "I have been expecting you.", nil, "present npc" }, { "You are not here by chance.", "stranger" }, { "We are being watched. Smile.", nil, "counter" },
    { "I have heard of you.", "stranger" }, { "Your steps are louder than you think.", "stranger outdoors" }, { "You again. Fate is insistent.", "known" },
    { "I knew we would meet again.", "known" }, { "You have changed since last time.", "known" },
    { "With you, I lower my guard. A little.", "companion", nil, nil, w = 2 }, { "I have not forgotten what we both know.", "companion", nil, nil, w = 2 },
    { "Dawn does a poor job of hiding what the night has done.", "morning" }, { "The night has ears.", "night", nil, nil, w = 2 }, { "The shadows grow long.", "evening", "inn city" },
    { "The cold swallows every track. How convenient.", "cold", nil, "cold", w = 2 }, { "The heat hides more than the shadows do.", "hot", nil, "hot", w = 2 }, { "The dead are talking here. Listen.", "grim", nil, nil, w = 3 },
    { "Do not look behind you.", "outdoors", "present npc" }, { "One learns so much at an inn.", "inn", nil, nil, w = 2 }, { "A crowd is the finest hiding place.", "city", "counter" },
    { "Stone remembers. You know that better than I.", "dwarf", "selfdwarf", nil, w = 2 }, { "Our fathers sealed doors that must not be opened.", "dwarf selfdwarf", nil, nil, w = 2 },
    { "Your clockwork will betray you one day.", "gnome", nil, nil, w = 2 }, { "You have watched forests grow. I have watched secrets.", "elf", "selfelf", nil, w = 2 },
    { "Humans build in haste. I wait to see what stands.", "human", "selfhuman npc", nil, w = 2 }, { "Your silence says more than you think.", "orc", "npc", nil, w = 2 },
    { "Your loa whisper loudly.", "troll", "selftroll npc", nil, w = 2 }, { "Your step is sure. Nothing gets past you.", "tauren", "selftauren npc", nil, w = 2 },
    { "You have seen the other side. We should talk.", "undead", "selfundead npc", nil, w = 2 }, { "The wind brought me word of you.", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "You are not one to flee. I can tell.", "warrior", nil, nil, w = 2 }, { "Does your faith tell you everything?", "priest", nil, nil, w = 3 },
    { "The arcane leaves marks on those who handle it.", "mage", nil, nil, w = 3 }, { "Your shadow has a shadow of its own.", "warlock", nil, nil, w = 3 },
    { "We are of one trade, I believe.", "rogue stranger", nil, nil, w = 2 }, { "Your beast has noticed me.", "hunter", nil, nil, w = 3 },
    { "I saw a great cat prowling last night. Was it you?", "druid", "mounted", nil, w = 3 }, { "The Light sees much. Not all.", "paladin", "selfpaladin", nil, w = 2 },
    { "Mend, but remember what you have seen.", "healer known", nil, nil, w = 2 }, { "Such a gaze, so early on the road.", "younger", nil, nil, w = 2 },
    { "You know things you do not say.", "seasoned", nil, nil, w = 2 }, { "Among our own, we may speak. A little.", "guild", nil, nil, w = 2 },
    { "You hear everything. What have you heard?", "innkeeper", nil, nil, w = 4 }, { "A good blade tells no tales. Are yours good?", "smith", nil, nil, w = 4 },
    { "Do you have anything you do not put on display?", "merchant", nil, nil, w = 4 }, { "Who has passed this way tonight?", "guard night", nil, nil, w = 4 },
    { "Keep your eyes open. I have my reasons.", "guard", nil, nil, w = 3 }, { "Your beasts are restless. Why, I wonder?", "stables", nil, nil, w = 4 },
    { "Teach me what is not in the books.", "trainer", nil, nil, w = 4 }, { "The water hides many things.", "fisher", nil, nil, w = 4 },
    { "No one has asked after my coffers, I trust?", "banker", nil, nil, w = 4 },
    { "The road brought me to you, and not by chance.", "npc" }, { "Ask me nothing, and I shall ask little.", "npc" }, { "Speak low. These walls have friends.", "npc city" },
    { "I am told you can be trusted.", "npc", "liked" }, { "A familiar face. That is worth something.", "npc liked", nil, nil, w = 2 },
    { "There is something you have not told me.", "known" }, { "Do not ask where I have been.", "companion", nil, nil, w = 2 },
    { "Interesting.", "stranger" }, { "We should speak, you and I.", nil, "npc" }, { "Some meetings are written.", nil, "npc" }, { "You noticed me. That is rare.", "stranger", "mounted" },
    { "Nothing is ever lost. Only hidden." }, { "You look like someone with a question." }, { "Walk a little way with me.", "outdoors", "mounted npc" }, { "Sit. Your back to the wall.", "inn", "npc", "mug", w = 2 },
    { "What did you come looking for, truly?", nil, "npc" }, { "The road told me someone was coming.", "outdoors", "npc" }, { "A quiet hour. Enjoy it." }, { "Are you quite sure all is well?" },
    -- Introductions
    { "{me}. Forget it, if you can.", "present" }, { "Call me {me}. It will do for now.", "present" }, { "{me}. Keep that to yourself.", "present" },
    { "I am {me}. The rest will come in time.", "present" }, { "They call me {me}. Some call me worse.", "present" }, { "{me}. And you are not quite a stranger to me.", "present" },
    { "My name is {me}. That is one secret given.", "present" }, { "{me}. You have my name. Yours can wait.", "present" }, { "{me}, a passer-by who listens.", "present" },
    { "{me}. In some places, the name opens doors.", "present", "younger" }, { "I am {me}. Sit, and speak softly.", "present inn", nil, "mug", w = 2 },
    { "{me}. I work metal, and never say what it is for.", "present smithing", nil, "craft", w = 2 },
}

---------------------------------------------------------------- Mysterious: the other gestures
P.mysterious.gestures = {
friend = {
acts = {
    { "allows {target} a rare smile", nil, nil, "face" }, { "lays two fingers on {target}'s wrist", nil, "mounted", "hand contact", weak = true },
    { "draws near {target} without a sound", nil, "mounted", "body", weak = true }, { "gives {target} a knowing look", nil, nil, "eyes" },
    { "briefly grips {target}'s shoulder", nil, "mounted outofreach", "hand contact" }, { "makes room at [his|her] side for {target}", nil, "mounted", "body hand" },
    { "bows [his|her] head to {target} as to an old comrade", nil, nil, "head" }, { "slows [his|her] mount to ride alongside {target}", "mounted", nil, "body", weak = true, w = 2 },
},
manners = {
    { "with something close to warmth", nil, nil, "face" }, { "without seeming surprised", nil, nil, "face eyes" }, { "lowering [his|her] hood", "hood", nil, "hand" }, { "with a glance about", nil, nil, "eyes" },
},
speech = {
    { "I knew you would come back." }, { "There you are. The waiting is over." }, { "Much has changed since we last spoke." }, { "You were missed. Do not repeat that." },
    { "I have kept something for you to hear." }, { "Your silence was beginning to trouble me." }, { "The road returns what it borrows." }, { "Still among the living. Good.", nil, "undead" },
    { "Some faces one does not forget." }, { "Sit close. I have news.", "inn", "mounted", nil, w = 2 }, { "We have threads to tie, you and I." },
    { "I asked the shadows after you. They were vague." }, { "Fewer eyes on us than last time. Good." }, { "You wear the look of someone with stories." }, { "I never doubted you would turn up. Hardly ever." },
    { "Your beast knew me before you did.", "hunter", nil, nil, w = 2 }, { "Your cards are still hidden, I hope.", "rogue", nil, nil, w = 2 }, { "Your demons have not claimed you yet.", "warlock", nil, nil, w = 2 },
    { "The clan speaks of you, in whispers.", "dwarf selfdwarf", nil, nil, w = 2 }, { "One friend is worth a hundred informants." },
} },
toast = {
acts = {
    { "raises [his|her] glass and holds {target}'s eye", nil, nil, "hand mug eyes" }, { "touches the rim of [his|her] cup to {target}'s", nil, "mounted", "hand mug" },
    { "turns [his|her] cup once before lifting it to {target}", nil, nil, "hand mug" }, { "slides a full cup across to {target}", "inn", "mounted", "hand mug", w = 2 },
    { "tilts [his|her] flask toward {target}", nil, "inn", "hand mug" }, { "drinks to {target} in silence", nil, nil, "hand mug voice", mute = true },
    { "lifts [his|her] cup an inch in {target}'s direction", nil, nil, "hand mug" },
},
manners = {
    { "with a thin smile", nil, nil, "face" }, { "watching {him|her} all the while", nil, nil, "eyes" }, { "with a glance at the door", "inn", nil, "eyes" }, { "without haste", nil, nil, "body face" },
},
speech = {
    { "To absent friends." }, { "To what goes unsaid." }, { "To the secrets we take with us." }, { "To those who are listening." }, { "May your enemies sleep poorly." },
    { "To the next meeting, wherever it finds us." }, { "To patience." }, { "Drink. It is not poisoned. This time." }, { "To debts, paid and unpaid." }, { "To the roads no map shows." },
    { "To the night, which keeps our confidences.", "night", nil, nil, w = 2 }, { "To the shadows, old friends of mine." }, { "Say nothing. Just drink." }, { "To names we do not speak." },
    { "To luck, who owes us both." }, { "Against the cold, and other things.", "cold", nil, "cold", w = 2 }, { "To a drop of coolness in this furnace.", "hot", nil, "hot", w = 2 },
    { "To the stone, and what sleeps under it.", "dwarf", nil, nil, w = 2 }, { "To the wolf at the door. May it pass.", "grim" }, { "To what we both pretend not to know." },
} },
battle = {
acts = {
    { "gives {target} a single nod", nil, nil, "head" }, { "draws [his|her] blade without a sound beside {target}", "sword", "mounted", "hand" },
    { "holds up a hand to {target} for silence", nil, nil, "hand" }, { "exchanges a long look with {target}", nil, nil, "eyes" },
    { "slips into position behind {target}", nil, "mounted", "body", weak = true }, { "points out the danger to {target}", nil, nil, "hand" },
    { "traces a sign in the air toward {target}", nil, nil, "hand" }, { "shares a thin smile with {target}", nil, nil, "face" },
},
manners = {
    { "drawing [his|her] hood low", "hood", nil, "hand" }, { "without a flicker of fear", nil, nil, "face" }, { "with [his|her] eyes on the way ahead", nil, nil, "eyes" }, { "settling into a crouch", nil, "mounted", "body" },
},
speech = {
    { "They have not seen us." }, { "Strike when I move." }, { "Quietly. Then all at once." }, { "Trust nothing that falls too easily." }, { "I have seen how this goes. Mostly." },
    { "Stay where I can find you." }, { "Let them come to us." }, { "One of us knows what to do. Stay close." }, { "Fear is useful. Keep a little." }, { "No heroics. Only results." },
    { "Breathe. Wait. Now.", nil, "undead" }, { "Their luck has run out." }, { "Watch the left. I have the right." }, { "You bring the fire, I bring the surprise.", "mage", nil, nil, w = 2 },
    { "Keep me breathing and you may have my secrets.", "healer", "selfundead", nil, w = 2 }, { "Make noise. I prefer them looking at you.", "warrior", nil, nil, w = 2 }, { "You know exactly where to strike.", "rogue", nil, nil, w = 2 },
    { "Send your beast round behind them.", "hunter", nil, nil, w = 2 }, { "Do as I do, and no more.", "younger", nil, nil, w = 2 }, { "You lead. I shall see what you miss.", "seasoned", nil, nil, w = 2 },
    { "Whatever you hear, do not turn back." },
} },
victory = {
acts = {
    { "puts away [his|her] weapon with a glance at {target}", "weapon", nil, "hand eyes" }, { "gives {target} the ghost of a smile", nil, nil, "face" },
    { "looks {target} over from head to foot", nil, nil, "eyes", weak = true }, { "nods slowly at {target}", nil, nil, "head" },
    { "cleans [his|her] blade while watching {target}", "sword", nil, "hand", weak = true }, { "moves to {target}'s side", nil, "mounted", "body", weak = true },
    { "salutes {target} with two fingers", nil, nil, "hand" }, { "surveys the field before turning to {target}", nil, nil, "eyes body", weak = true },
},
manners = {
    { "not even out of breath", nil, "selfundead", "voice face" }, { "with a satisfied look", nil, nil, "face" }, { "and says in a low voice", nil, nil, "voice", voiced = true, quiet = true }, { "brushing off [his|her] cloak", "cloak", nil, "hand" },
},
speech = {
    { "It is done." }, { "No witnesses but us.", nil, "selftauren" }, { "As I foresaw. Nearly." }, { "You hide your talents well." }, { "Let us not linger." },
    { "That could have gone another way." }, { "You saw nothing unusual? Good." }, { "They will tell no tales.", nil, "selftauren" }, { "Fortune looked our way." }, { "I shall remember how you fight." },
    { "Silence, now. It is well earned." }, { "We make a fair pair." }, { "Something tells me this was only the beginning." }, { "Check the shadows before you rest." }, { "You did not run. I took note." },
    { "Your arts are not to be trifled with.", "mage", nil, nil, w = 2 }, { "You held death at arm's length for us.", "healer", nil, nil, w = 2 }, { "Your demon enjoyed that too much.", "warlock", nil, nil, w = 2 },
    { "Better than I expected, so early on your road.", "younger", nil, nil, w = 2 }, { "Now I see why they speak of you.", "seasoned", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "bows [his|her] head to {target}", nil, nil, "head", weak = true }, { "murmurs [his|her] thanks to {target}", nil, nil, "voice", mute = true },
    { "lays a hand on [his|her] chest before {target}", nil, nil, "hand", weak = true }, { "meets {target}'s eyes and holds them", nil, nil, "eyes", weak = true },
    { "gives {target} a slow nod of thanks", nil, nil, "head" }, { "touches [his|her] hood to {target} in thanks", "hood", nil, "hand" },
    { "thanks {target} under [his|her] breath", nil, nil, "voice face", mute = true }, { "presses {target}'s hand in quiet thanks", nil, "mounted", "hand contact" },
},
manners = {
    { "with rare candor", nil, nil, "face" }, { "with a half smile", nil, nil, "face" }, { "and says after a long pause", nil, nil, "voice", voiced = true }, { "discreetly", nil, nil, "body" },
},
speech = {
    { "I owe you. I seldom say so." }, { "One day I shall repay this." }, { "Thank you. I will remember who was there." }, { "A kindness. Those are scarce. Thank you." }, { "You have my thanks, and my silence." },
    { "Thank you. This is noted." }, { "I did not expect that. Thank you." }, { "Consider yourself owed." }, { "Thank you. When you need a shadow, call." }, { "My thanks. Ask no more than that." },
    { "You have earned a little of my trust. Thank you." }, { "That will not be forgotten. Thank you." }, { "Thank you. You have never seen me so grateful." }, { "Thank you. You are better than you pretend." }, { "I am obliged to you." },
    { "Thank you. Your discretion is worth as much as the rest.", "innkeeper", nil, nil, w = 4 }, { "Thank you. Sharp work, and no questions.", "smith", nil, nil, w = 4 }, { "Thank you. We never did business, you and I.", "merchant", nil, nil, w = 3 },
    { "Thank you for seeing what others miss.", "guard", nil, nil, w = 4 }, { "Thank you for the lesson, and for what lay behind it.", "trainer", nil, nil, w = 4 }, { "Thank you. Guard it as closely as ever.", "banker", nil, nil, w = 4 },
    { "My thanks, friend. It stays between us.", "companion" },
} },
farewell = {
acts = {
    { "slips away with a last look at {target}", nil, "mounted", "body eyes gone", mute = true }, { "pulls up [his|her] hood and nods to {target}", "hood", nil, "hand head" },
    { "takes a step back with a small bow to {target}", nil, "mounted", "body", weak = true }, { "lifts two fingers to {target} in parting", nil, nil, "hand" },
    { "bows [his|her] head to {target} in farewell", nil, nil, "head" }, { "takes leave of {target} with a single look", nil, nil, "eyes", mute = true },
    { "lays a coin on the table and nods to {target}", "inn", "npc mounted", "hand", w = 2 }, { "turns [his|her] mount into the dusk after a sign to {target}", "mounted evening", nil, "body hand gone", mute = true, w = 2 },
    { "murmurs a parting word to {target}", nil, nil, "voice", mute = true }, { "raises a hand to {target} and steps away", nil, "mounted", "hand body" },
},
manners = {
    { "without looking back", nil, nil, "eyes", mute = true, after = "gone" }, { "betraying nothing", nil, nil, "face" }, { "with a last glance around", nil, nil, "eyes" },
},
speech = {
    { "We shall meet again." }, { "Until our roads cross again." }, { "I was never here. Farewell." }, { "Watch your back. Farewell." }, { "Go unseen.", nil, "selftauren npc" },
    { "Farewell. I shall hear of you." }, { "Until next time. There is always a next time." }, { "May your secrets keep." }, { "Be careful whom you trust. Goodbye." }, { "I must go. Do not ask where." },
    { "Sleep lightly. Farewell.", "night", "npc" }, { "The evening calls me elsewhere. Farewell.", "evening" }, { "Do not stay alone out here. Farewell.", "grim", "npc", nil, w = 3 },
    { "Farewell. The snow will cover my tracks.", "snow outdoors", nil, "cold", w = 2 }, { "May your forge keep your counsel. Farewell.", "smith", nil, nil, w = 3 },
    { "If anyone asks, you have not seen me. Farewell.", "npc" }, { "Keep your watch well. Goodbye.", "guard", nil, nil, w = 3 },
    { "Farewell. Think of what I said, and of what I did not." }, { "The shadows keep you. Farewell." }, { "Soon, perhaps. Farewell." }, { "Walk softly. Farewell." }, { "Our business is done. For now. Farewell." },
} },
}

---------------------------------------------------------------- Jovial: greetings, introductions, townsfolk
P.jovial.acts = {
    { "waves broadly at {target}", nil, "counter", "hand" }, { "greets {target} brightly", nil, nil, "face" }, { "lights up at the sight of {target}", "known", nil, "face eyes" },
    { "waves [his|her] hand high over [his|her] head at {target}", nil, "counter", "hand" }, { "sweeps {target} an outrageous bow", nil, "mounted selforc selftauren", "body" }, { "bounces up to {target}", nil, "mounted inn counter selftauren selforc selfundead", "body" },
    { "strolls up to {target}", nil, "mounted", "body", weak = true }, { "hails {target} merrily", nil, nil, "voice", weak = true }, { "claps [his|her] hands at the sight of {target}", nil, "selforc selftauren", "hand eyes" },
    { "welcomes {target} with arms flung wide", "known", "mounted", "hand" }, { "scoops {target} into a hug", "companion", "mounted outofreach", "hand contact", w = 2 }, { "whistles to catch {target}'s ear", nil, "npc", "voice face" },
    { "gives {target} a wink", nil, nil, "eyes" }, { "treats {target} to [his|her] very best smile", nil, nil, "face" }, { "bounds over to {target}", nil, "mounted counter selftauren selfundead selforc", "body", weak = true },
    { "raises [his|her] tankard sky-high to {target}", "inn", "npc", "hand mug", w = 2 }, { "scoots along the bench to make room for {target}", "inn", "npc mounted", "body mug", w = 2 },
    { "makes [his|her] mount prance around {target}", "mounted outdoors", "npc", "body", w = 3 }, { "catches {target}'s hand and pumps it", "present", "mounted", "hand contact" }, { "thrusts an eager hand out to {target}", "present", "mounted", "hand face" },
    { "drums a little tune on {target}'s counter", "counter", "mounted", "hand", w = 2 }, { "snaps to mock attention before {target}", "guard", "mounted", "body", w = 3 },
}
P.jovial.manners = {
    { "with a wide grin", nil, nil, "face" }, { "laughing", nil, nil, "voice face" }, { "humming a tune", nil, nil, "voice", mute = true }, { "unable to keep still", nil, "mounted inn selftauren selfundead", "body face" },
    { "nearly tripping over [his|her] own feet", nil, "mounted inn selftauren", "body" }, { "and sings out", nil, "selftauren selfundead", "voice", voiced = true }, { "and exclaims", nil, "selftauren selfundead", "voice", voiced = true, loud = true },
    { "stretching like a cat", "morning", "mounted selfundead selfdwarf", "hand body", w = 2 }, { "and whispers far too loudly", "night inn", nil, "voice", w = 2, voiced = true },
    { "blowing on [his|her] frozen fingers", "cold", "selfundead", "hand cold voice", w = 2 }, { "fanning [himself|herself] with one hand", "hot", "selfundead", "hand hot", w = 2 }, { "slopping a little ale", "inn", nil, "mug hand", w = 2 },
    { "weaving across the street", "city", "mounted counter", "body hand" }, { "wiping [his|her] sooty hands", "smithing", nil, "hand craft", w = 2 }, { "with [his|her] pickaxe still on [his|her] shoulder", "mining outdoors", nil, "craft hand" },
    { "brandishing [his|her] fishing pole", "fishing outdoors", nil, "craft hand", w = 2 }, { "from high in the saddle", "mounted", nil, "body", w = 2 },
}
P.jovial.speech = {
    { "{salutation} to you!", nil, "present" }, { "{salutation}! What fair wind blows you in?", nil, "npc" }, { "What a splendid meeting!", "stranger", "selforc selftauren" }, { "You look like good company!", "stranger" }, { "A new face, at last!", "stranger" },
    { "Well, look who it is!", "known" }, { "Perfect timing, I was bored!", "known" }, { "So, what's the news?", "known" }, { "Oh, how I've missed you!", "companion", "selforc", nil, w = 2 }, { "There you are at last! Tell me everything!", "companion", nil, nil, w = 2 },
    { "Up already? I thought I was the only one!", "morning", "npc" }, { "The best stories start at night!", "night" }, { "Nearly suppertime, isn't it?", "evening", "inn" },
    { "A fine day to stay under the blankets!", "cold", "evening night", "cold", w = 2 }, { "You could fry an egg on these stones!", "hot day", nil, "hot", w = 2 }, { "Charming spot. A bit dead, maybe?", "grim", "selforc selftauren", nil, w = 3 },
    { "First round's on me!", "inn", "npc", "mug", w = 2 }, { "Lovely day for a stroll!", "outdoors day", "npc grim rain snow sand" }, { "A person could get lost in a city like this!", "city" },
    { "A dwarf! The evening is saved!", "dwarf evening", "selfdwarf npc", nil, w = 3 }, { "We bearded folk understand each other!", "dwarf man beard", nil, nil, w = 3 }, { "Tell me nothing's about to explode!", "gnome", nil, nil, w = 3 },
    { "Don't your lot ever get any older?", "elf", "selfelf npc", nil, w = 2 }, { "Ah, humans! Always in a hurry!", "human", "selfhuman npc", nil, w = 2 }, { "Come on, one war story! Just a little one!", "orc", "npc", nil, w = 2 },
    { "Love the tusks! Truly, splendid!", "troll", "npc selforc selftauren", nil, w = 2 }, { "Next to you, I'm always in the shade!", "tauren", "selftauren npc", nil, w = 2 }, { "What luck to run into you! No, truly!", "undead", "npc", nil, w = 2 }, { "So, nice weather up there?", "skyborne", "selfskyborne npc", nil, w = 2 },
    { "What shoulders! Remind me to stand behind you!", "warrior", "short", nil, w = 2 },
    { "A little magic trick for the road?", "mage", nil, nil, w = 3 }, { "You haven't seen my coin purse, by any chance?", "rogue", nil, nil, w = 3 }, { "May I pet your beast?", "hunter", "selforc selftauren", nil, w = 3 },
    { "Is your demon sulking, or is that its usual face?", "warlock", nil, nil, w = 3 }, { "A bear, a cat... you never know who you're talking to!", "druid", nil, nil, w = 3 }, { "With you about, I can relax!", "healer", "druid", nil, w = 2 },
    { "What armor! I could see you a mile off!", "armored", "npc" }, { "First time out? You'll love it!", "younger", "npc", nil, w = 2 }, { "You must have some tales to tell!", "seasoned", "npc", nil, w = 2 },
    { "Hurrah for our colors!", "guild", "selforc", nil, w = 2 }, { "Come and see me, I'll give you a good price on iron!", "smithing armored", "npc", "craft" },
    { "I could smell the cooking from the street!", "innkeeper", nil, nil, w = 4 }, { "Your best ale, and your worst one too!", "innkeeper", nil, "mug", w = 3 }, { "Ah, the sweet song of the hammer!", "smith", nil, nil, w = 4 },
    { "Tempt me, I'm in a good mood!", "merchant", nil, nil, w = 4 }, { "At ease, soldier!", "guard", nil, nil, w = 4 }, { "All quiet? Good!", "guard", nil, nil, w = 3 }, { "Nothing to report? Splendid!", "guard", "selforc selftroll", nil, w = 3 }, { "What beauties you've got in there!", "stables", nil, nil, w = 4 },
    { "Your next worst student, reporting!", "trainer", nil, nil, w = 4 }, { "So, are they biting?", "fisher", nil, nil, w = 4 }, { "I've come to see whether my coins had babies!", "banker", nil, nil, w = 4 },
    { "Fine day for a chat, isn't it?", "npc day", "rain snow sand" }, { "My morning's looking up already!", "npc liked morning", nil, nil, w = 2 }, { "Ever faithful at your post!", "npc" },
    { "Ah, just the person!", nil, "npc" }, { "What a joy to see people!", nil, "npc selforc selftauren selfundead" }, { "Is good cheer catching?", nil, "npc" }, { "Guess who's in a fine mood!", nil, "npc" },
    { "Come closer, I only bite bread!", nil, "npc" }, { "Have you heard the latest? Neither have I!", nil, "npc" }, { "I bet you were just about to say hello!", nil, "npc" }, { "Ha, my lucky star must be shining!", nil, "npc selforc selftauren" },
    { "So, how goes the great adventure?", "known" }, { "I'd know you among a thousand!", "known" }, { "I need your talents, and a little patience!", "npc" }, { "Got five minutes? Let's say ten!", "npc" },
    { "Is this where the charming people are?", "npc" }, { "I'm back, and you can't be rid of me!", "npc liked" }, { "Don't move, you're perfect just there!", "npc" },
    -- Introductions
    { "I'm {me}! And you?", "present" }, { "{me}! Delighted to meet you!", "present" }, { "{me}! Are you hungry? I always am!", "present inn", "selfundead", nil, w = 2 }, { "Call me {me}, everyone does!", "present" },
    { "{me}! Remember the name, they'll put it in songs!", "present" }, { "I'm {me}, and I don't bite!", "present" }, { "{me}! You'll have a little something, won't you?", "present inn", nil, "mug", w = 2 },
    { "{me}, smith and merry soul!", "present smithing", nil, "craft", w = 2 }, { "{me}! From this moment on, we're acquainted!", "present" },
    { "{me}! Easy to remember, hard to forget!", "present" }, { "They call me {me}, mostly at mealtimes!", "present" }, { "{me}, here to serve and entertain!", "present" }, { "Charmed! The name's {me}!", "present", "selforc selftauren" },
}

---------------------------------------------------------------- Jovial: the other gestures
P.jovial.gestures = {
friend = {
acts = {
    { "throws [his|her] arms wide at the sight of {target}", nil, "mounted", "hand" }, { "sweeps {target} into a bear hug", nil, "mounted outofreach selfgnome", "hand contact" },
    { "bursts out laughing on spotting {target}", nil, nil, "voice face", weak = true }, { "hurries over to {target}", nil, "mounted", "body", weak = true },
    { "slaps {target} cheerfully on the back", nil, "mounted outofreach", "hand contact" }, { "does a little jig at the sight of {target}", nil, "mounted selfundead selftauren selforc", "body" },
    { "seizes both of {target}'s hands", nil, "mounted", "hand contact", weak = true }, { "beams at {target}", nil, nil, "face" },
    { "hops down from the saddle to greet {target}", "mounted", "selftauren", "body", w = 2 },
},
manners = {
    { "beaming from ear to ear", nil, nil, "face" }, { "with tears of joy", nil, "selfundead selforc", "eyes" }, { "nearly knocking {him|her} over", nil, "outofreach", "body", after = "contact" }, { "chortling", nil, nil, "voice face" },
},
speech = {
    { "{salutation}, old friend!" }, { "Ah, things are looking up!" }, { "My favorite face in all the world!" }, { "I was just thinking of you!" },
    { "Where have you been hiding?" }, { "You owe me a hundred stories!" }, { "Now it's a party!" }, { "I'd nearly given your seat away!", "inn", nil },
    { "Look at you, all in one piece!" }, { "You haven't changed a bit! Lucky you!" }, { "Come here, you old rascal!" }, { "What news from the road?" },
    { "Don't tell me you've behaved yourself!" }, { "Pull up a chair, this will take all night!", "inn", "mounted", nil, w = 2 }, { "Did you grow, or did I shrink?", "tall selfshort", nil, nil, w = 2 },
    { "Is that beast of yours still fond of me?", "hunter", nil, nil, w = 2 }, { "Quick, hide the silver!", "rogue", nil, nil, w = 2 }, { "Still not turned yourself into a sheep?", "mage", nil, nil, w = 2 },
    { "Kinsfolk! Somebody roll out a keg!", "dwarf selfdwarf", nil, nil, w = 2 }, { "The fun can start again!" }, { "I've been saving my worst jokes for you!" }, { "Somebody pinch me!" },
    { "Back again, and prettier than ever!" },
} },
toast = {
acts = {
    { "clinks mugs with {target}", nil, "mounted", "hand mug" }, { "hoists [his|her] mug at {target}", nil, nil, "hand mug" },
    { "climbs onto a stool to toast {target}", "inn", "mounted selftauren", "body mug", w = 2 }, { "slides a brimming mug to {target}", "inn", "mounted", "hand mug", w = 2 },
    { "downs [his|her] mug to {target} in one go", nil, nil, "hand mug voice", mute = true }, { "lifts [his|her] cup to {target} with a flourish", nil, nil, "hand mug" },
    { "passes {target} [his|her] flask", nil, "inn", "hand mug" },
},
manners = {
    { "with a wink", nil, nil, "eyes" }, { "with a foam mustache", "inn", nil, "face" }, { "slopping half the ale", nil, nil, "body voice" }, { "laughing merrily", nil, nil, "voice face" }, { "with a grand flourish", nil, nil, "face" },
},
speech = {
    { "Cheers!" }, { "Here's to you!" }, { "To the next round!" }, { "Bottoms up!" }, { "To friends old and new!" }, { "May you never run dry!" },
    { "To us, we're marvelous!" }, { "To good company and bad songs!" }, { "To whoever's buying!" }, { "One more, and then one more!" }, { "To your health, and what's left of mine!", nil, "undead" },
    { "First to fall sleeps under the table!", "inn" }, { "To whatever we were celebrating!" }, { "Drink up, it only gets better!" }, { "To feet that still find the way home!", nil, "selftauren" },
    { "To the brewer, a true hero!" }, { "To dwarven ale, and may we survive it!", "dwarf", nil, nil, w = 2 }, { "To something that doesn't taste of engine oil!", "gnome", nil, nil, w = 2 },
    { "This one will thaw your toes!", "cold", "undead tauren", "cold", w = 2 }, { "Drink, before it boils!", "hot", nil, "hot", w = 2 }, { "To our colors, and may they never fade!", "guild", nil, nil, w = 2 },
    { "It's not late, it's early!", "night" }, { "Here's mud in your eye!" },
} },
battle = {
acts = {
    { "gives {target} a wink", nil, nil, "eyes" }, { "twirls [his|her] weapon beside {target}", "weapon", "mounted", "hand" },
    { "bumps fists with {target}", nil, "mounted outofreach", "hand contact" }, { "grins over at {target}", nil, nil, "face", weak = true },
    { "bounces on [his|her] toes beside {target}", nil, "mounted selfundead selftauren", "body", weak = true }, { "salutes {target} with a flourish", nil, nil, "hand" },
    { "nudges {target} and points at the trouble ahead", nil, "mounted outofreach", "hand contact", weak = true }, { "gives {target} a thumbs-up", nil, nil, "hand" },
},
manners = {
    { "whistling while checking [his|her] straps", nil, nil, "voice hand", mute = true }, { "with a reckless grin", nil, nil, "face" }, { "hopping from foot to foot", nil, "mounted selftauren selfundead", "body" }, { "loosening [his|her] shoulders", nil, nil, "body" },
},
speech = {
    { "First to fall buys the round!" }, { "Come on, it'll stretch our legs!" }, { "Try to leave me one or two!" }, { "Smile, they hate that!" }, { "What could possibly go wrong?" },
    { "I've got a good feeling about this!" }, { "Last one in is a murloc!" }, { "Let's give them a show!" }, { "Don't worry, I've done this at least once!" }, { "Race you to the big one!" },
    { "If I scream, it's tactics!" }, { "Mind my good side!", nil, "selforc selftauren" }, { "Dinner afterwards, so no dying!" }, { "Spells at the ready, and mind my eyebrows!", "mage", nil, nil, w = 2 },
    { "Keep me pretty, will you?", "healer", nil, nil, w = 2 }, { "You first, you wear more metal!", "warrior", nil, nil, w = 2 }, { "Tell your beast I'm on its side!", "hunter", nil, nil, w = 2 },
    { "You sneak, I'll be loud!", "rogue", nil, nil, w = 2 }, { "Watch closely, there'll be questions after!", "younger", nil, nil, w = 2 }, { "Show us how it's done, then!", "seasoned", nil, nil, w = 2 },
    { "Onward, to glory and supper!" },
} },
victory = {
acts = {
    { "raises a triumphant fist to {target}", nil, nil, "hand" }, { "applauds {target} wildly", nil, nil, "hand" },
    { "dusts [himself|herself] off with a grin at {target}", nil, nil, "face hand" }, { "flops down beside {target}", nil, "mounted", "body", weak = true },
    { "slaps palms with {target}", nil, "mounted outofreach selfelf", "hand contact" }, { "does a victory jig around {target}", nil, "mounted selfundead selftauren selforc", "body" },
    { "sweeps {target} a grand bow", nil, "mounted", "body" }, { "puffs out [his|her] cheeks at {target}", nil, nil, "face", weak = true },
},
manners = {
    { "laughing", nil, nil, "voice face" }, { "still catching [his|her] breath", nil, "selfundead", "voice" }, { "striking a heroic pose", nil, "mounted", "body" }, { "with sparkling eyes", nil, nil, "eyes" },
},
speech = {
    { "Another victory!" }, { "Not a scratch! Well, almost." }, { "Now that deserves a song!" }, { "Did you see that? Tell me you saw that!" }, { "We're pretty good at this!" },
    { "I only screamed twice!" }, { "All that, and before supper!", "evening" }, { "The bards will hear of this!" }, { "I meant to fall over like that!" }, { "Same again tomorrow?" },
    { "They never stood a chance! Much." }, { "You were magnificent! So was I!" }, { "My knees would like a word with me!" }, { "Is it time for a drink yet?" }, { "I'll tell it bigger, you back me up!" },
    { "You patch like a seamstress! Wonderful!", "healer", "selforc selftauren", nil, w = 2 }, { "Remind me never to annoy you!", "warrior", nil, nil, w = 2 }, { "Is that smell me, or your fireworks?", "mage", nil, nil, w = 2 },
    { "Not bad for a beginner! Not bad at all!", "younger", nil, nil, w = 2 }, { "I'd like to be you when I grow up!", "seasoned", nil, nil, w = 2 }, { "A treat for your beast, and one for me!", "hunter", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "thanks {target} with all [his|her] heart", nil, nil, "face" }, { "pumps {target}'s hand with enthusiasm", nil, "mounted", "hand contact", weak = true },
    { "grins at {target} from ear to ear", nil, nil, "face", weak = true }, { "blows {target} a grateful kiss", "companion", "selforc selfundead selftauren", "hand" },
    { "doffs an imaginary hat to {target}", nil, "selforc selftauren selfelf selftroll", "hand" }, { "sweeps {target} a grateful bow", nil, "mounted", "body" },
    { "claps {target} merrily on the arm", nil, "mounted npc", "hand contact", weak = true }, { "applauds {target}", nil, nil, "hand", weak = true },
    { "gives {target} a thankful wink", nil, nil, "eyes" },
},
manners = {
    { "and says with a delighted laugh", nil, nil, "voice face", voiced = true }, { "beaming", nil, nil, "face" }, { "with a flourish", nil, nil, "body" }, { "blushing a little", nil, "selfundead selforc", "face" },
},
speech = {
    { "A thousand thanks!" }, { "You're a treasure!", nil, "selforc" }, { "Thank you! I could hug you!", nil, "selfundead" }, { "Thanks! You've made my day!" }, { "You shouldn't have! But thank you!" },
    { "Thank you! I'll name a mug after you!" }, { "Bless your boots, thank you!", nil, "selftauren selftroll tauren troll" }, { "Thanks! I knew I liked you!" }, { "Thank you, thank you, and once more, thank you!" }, { "You're a marvel! Thank you!", nil, "selforc" },
    { "Thanks! The next round's mine!", nil, "innkeeper" }, { "Thank you! I'll sing your praises, badly!", nil, "selforc" }, { "Thanks! I owe you a pie!" }, { "Such kindness! I may weep!", nil, "selfundead" }, { "Many thanks, good friend!" },
    { "Thank you! Best inn for a hundred miles!", "innkeeper", nil, nil, w = 4 }, { "Thanks! Your hammer's a wonder!", "smith", nil, nil, w = 4 }, { "Thank you! My purse weeps, but I don't!", "merchant", nil, nil, w = 4 },
    { "Thanks for keeping the nasties out!", "guard", nil, nil, w = 4 }, { "Thank you! Give them a scratch from me!", "stables", nil, nil, w = 4 }, { "Thank you! I almost understood all of it!", "trainer", nil, nil, w = 4 },
    { "Thanks! Be gentle with my little hoard!", "banker", nil, nil, w = 4 }, { "Thank you! May the fat ones bite!", "fisher", nil, nil, w = 4 }, { "Thank you, my favorite person!", "companion" },
} },
farewell = {
acts = {
    { "waves to {target} until well out of sight", nil, "mounted inn", "hand body gone", mute = true }, { "waves merrily to {target}", nil, nil, "hand" },
    { "sweeps {target} a farewell bow", nil, "mounted", "body" }, { "hugs {target} goodbye", "known", "npc mounted outofreach", "hand contact" },
    { "blows {target} a parting kiss", "companion", "selforc selfundead selftauren", "hand" }, { "winks a goodbye at {target}", nil, nil, "eyes" },
    { "walks off backwards while waving at {target}", nil, "mounted", "hand body gone", mute = true }, { "takes cheerful leave of {target}", nil, nil, "face" },
    { "waves from the saddle to {target}", "mounted", nil, "hand", w = 3 },
},
manners = {
    { "and chatters on", nil, nil, "voice", voiced = true }, { "with a broad grin", nil, nil, "face" }, { "humming a tune", nil, nil, "voice", mute = true }, { "nearly walking into a post", "city", "mounted", "body eyes", after = "gone" },
},
speech = {
    { "Safe travels, and good luck!" }, { "And try to stay in one piece!" }, { "Goodbye! Don't do anything I would!" }, { "Farewell! Miss me terribly!", nil, "selforc selftauren" }, { "Until next time! Bring snacks!" },
    { "Scoot, now! Bye!", nil, "selforc selftroll selftauren selfelf selfundead" }, { "Bye for now, you splendid thing!", nil, "selforc selftauren" }, { "Don't be a stranger!" }, { "I'd stay, but my stomach has plans! Bye!", nil, "selfundead selfelf selfundead" }, { "Good road to you, and dry socks!", nil, "selftauren selftroll tauren troll" },
    { "Sweet dreams! Mind the bedbugs!", "night", "npc" }, { "Toodle-oo! Supper awaits!", "evening", "selforc selftroll selftauren selfelf selfundead" }, { "Stay warm, or at least stay loud! Bye!", "cold", nil, "cold", w = 2 }, { "Don't let anything here eat you! Bye!", "grim", "npc", nil, w = 3 },
    { "May your ale never go flat! Farewell!", "innkeeper", nil, nil, w = 4 }, { "Bang that anvil for me! Bye!", "smith", nil, nil, w = 4 }, { "I'll be back when my pockets recover! Bye!", "merchant", nil, nil, w = 4 },
    { "Stay awake now! Farewell!", "guard", nil, nil, w = 4 }, { "Kiss the beasts goodnight for me! Bye!", "stables night", "selforc selftauren", nil, w = 3 }, { "Till the next lesson! Farewell!", "trainer", nil, nil, w = 4 },
    { "So long! Tell no one my secrets!" }, { "So long, and thanks for the company!" }, { "Farewell! May your boots never pinch!", nil, "selftauren selftroll tauren troll" }, { "See you! Try not to have fun without me!", nil, "npc" },
} },
}

---------------------------------------------------------------- The other peoples' voices (shared by the four tones)
V.Gnome = {
manners = {
    { "and chirps", nil, "mysterious", "voice", voiced = true }, { "and rattles off", nil, "noble", "voice", voiced = true }, { "and pipes up", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Hello up there!", "tall", "noble mysterious" }, { "Salutations! Everything is in working order." }, { "Splendid, a test subject! Only joking.", nil, "noble mysterious npc" }, { "Well, isn't this a happy coincidence?" },
        { "By my calculations, it is time to say hello." }, { "Don't mind the smoke, it's usually harmless.", nil, "noble mysterious" }, { "Ah! Just the variable I was missing." },
        { "Good to see you! Watch the wires.", "rough", nil }, { "I have a theory about you already." }, { "Have you got a moment, and perhaps a spare cog?" },
    },
    present = {
        { "{me}, inventor, tinkerer and, so far, survivor." }, { "I'm {me}! Small in size, large in ideas.", nil, "mysterious" }, { "{me}, of Gnomeregan." }, { "{me}. Spelled just as it sounds, mostly." }, { "The name is {me}. Please file it somewhere safe." },
    },
    friend = {
        { "My calculations said you'd be back!" }, { "Oh, splendid! You're still fully assembled!", nil, "noble mysterious" }, { "I built something while you were away. It only exploded once." },
        { "You're a sight for sore goggles." }, { "I kept your chair. I only took it apart a little." }, { "This calls for an experiment. Or a snack." },
    },
    toast = {
        { "To Gnomeregan, and getting it back!" }, { "To science, and to surviving it!" }, { "May your gears never grind!" }, { "Here's to controlled explosions!", nil, "noble" },
        { "To progress!" }, { "Small folk, big toasts!" },
    },
    battle = {
        { "For Gnomeregan!" }, { "Time for a practical demonstration." }, { "I've brought something that probably works." }, { "Stand well back, or at least slightly." }, { "Small targets are hard to hit!" }, { "Let's test my latest theory." },
    },
    victory = {
        { "Results conclusive!" }, { "A successful field test!" }, { "Gnomish ingenuity wins again." }, { "Write that down, somebody!" }, { "All fingers accounted for. Excellent." }, { "Only one eyebrow singed. A triumph!" },
    },
    thanks = {
        { "Thank you ever so much!" }, { "Thank you! I shall note it in my journal." }, { "Most kind. Thank you, truly." }, { "Thank you! I owe you a whirligig." }, { "My gratitude is roughly immeasurable." },
        { "Thank you. That was very efficient of you." },
    },
    farewell = {
        { "Cheerio! Back to the drawing board." }, { "Goodbye, and watch for loose springs." }, { "Must dash, something is probably on fire." }, { "Toodle-pip!", nil, "mysterious noble rough" }, { "Farewell, and may your calculations come out even." },
        { "Off I go, at full gnomish speed." },
    },
} }

V.NightElf = { accent = "formal",
manners = {
    { "and says in a melodious voice", nil, "rough", "voice", voiced = true }, { "and says as though reciting an old poem", nil, "rough jovial", "voice", voiced = true },
    { "and says softly", nil, "jovial", "voice", voiced = true, quiet = true },
},
speech = {
    greet = {
        { "Ishnu-alah." }, { "Elune-adore." }, { "Ishnu-dal-dieb." }, { "Elune-adore. The stars are clear tonight.", "night outdoors", "grim rain snow sand", nil, w = 2 }, { "The forest greets those who tread softly.", "woods" },
        { "Elune be with you." }, { "By the stars, a friendly soul.", "known" }, { "May peace dwell here." }, { "I have seen oaks fall that were younger than I.", nil, "noble npc" },
        { "Ishnu-alah. Nothing hurries under the boughs.", "woods" }, { "Moonberry juice, if the house has any.", "innkeeper" }, { "Elune-adore. The wind comes off the forest.", "woods outdoors" },
    },
    present = {
        { "Ishnu-alah. I am {me}." }, { "{me}, [son|daughter] of the stars." }, { "{me}. It is a name older than many kingdoms." }, { "{me}. My people walk beneath the moon." },
        { "Elune-adore. I am called {me}." }, { "{me}, of Teldrassil." },
    },
    friend = {
        { "Elune be praised." }, { "Between us, the years do not count." }, { "The moon foretold your return." }, { "Ishnu-alah. The forest was far too quiet." },
        { "By the stars, what joy!", nil, "mysterious rough" }, { "A season without friends lasts a thousand years." },
    },
    toast = {
        { "To Elune." }, { "To Teldrassil, and all its boughs." }, { "To the long years, and those who share them." }, { "May the stars watch over us all." }, { "To the wild places." }, { "To those who sleep in the Dream." },
    },
    battle = {
        { "Elune guide our hands." }, { "For Teldrassil!" }, { "The wild will not forgive them." }, { "Silent as nightfall, now." }, { "Elune light our way." }, { "We have waited out worse than this." },
    },
    victory = {
        { "Elune was watching." }, { "The balance is restored." }, { "The night keeps its own.", "night" }, { "Let the forest reclaim this.", "woods" }, { "Another tale for the long years." }, { "The stars have seen it.", "night" },
    },
    thanks = {
        { "Elune bless you. Thank you." }, { "Thank you. I will remember it for centuries." }, { "The forest remembers kindness, as do I. Thank you." }, { "My thanks, under moon and star." },
        { "Thank you. The moon shines on such deeds." }, { "You have my gratitude, and it is long-lived." },
    },
    farewell = {
        { "Elune be with you always." }, { "May the stars guide you." }, { "Walk lightly. Farewell." }, { "Go with Elune's grace." }, { "Until the moon brings us together." }, { "The trees will watch your road." },
    },
} }

V.Human = {
manners = {
    { "and says in a clear voice", nil, "mysterious", "voice", voiced = true }, { "and says in a farmhand's drawl", "rough", nil, "voice", voiced = true },
    { "and says warmly", nil, "mysterious", "voice", voiced = true },
},
speech = {
    greet = {
        { "Light bless you." }, { "Well met." }, { "Good day to you, citizen.", "day", "mysterious" }, { "Light be with you." }, { "Hail there!", nil, "mysterious npc" },
        { "Hope the road's been free of bandits.", "outdoors", "npc noble" }, { "Keeping out of trouble, I hope." }, { "The Light's own weather, isn't it?", "day outdoors", "cold hot grim mysterious rain snow sand" },
        { "Stormwind could use more faces like yours.", "stranger", "mysterious" }, { "What news?" },
    },
    present = {
        { "{me}, of Stormwind." }, { "I'm {me}. Light keep you." }, { "{me}, loyal to the Alliance." }, { "I am {me}, born and raised in these kingdoms." }, { "{me}, at your service and the Light's." },
    },
    friend = {
        { "Light be praised, you're safe!" }, { "I lit a candle for you." }, { "It's been too long." }, { "By the Light, it does me good to see you." }, { "Still standing! The Light's been kind." }, { "Old friends and old wine, eh?", nil, "noble mysterious" },
    },
    toast = {
        { "To the Alliance!" }, { "To Stormwind!" }, { "To the Light, and those who carry it." }, { "To home and hearth." }, { "To the fallen. May they rest." }, { "To the harvest, and honest work." },
    },
    battle = {
        { "For the Alliance!" }, { "Light give us strength!" }, { "For Stormwind!" }, { "Hold the line!" }, { "Light protect us." }, { "Stand together, and they'll break." },
    },
    victory = {
        { "The Light prevails." }, { "The Alliance stands." }, { "Light be thanked." }, { "That's one for the chronicles." }, { "We held. That's what matters." }, { "Stormwind would be proud." },
    },
    thanks = {
        { "Light bless you, and thank you." }, { "Thank you. You're a credit to the Alliance." }, { "Many thanks. The Light remembers." }, { "I'm grateful, truly." }, { "Thank you, citizen." }, { "You have my thanks." },
    },
    farewell = {
        { "Light be with you." }, { "Safe journey, and the Light keep you." }, { "Farewell, and mind the roads." }, { "Until next time." }, { "Stay out of trouble. Farewell." }, { "Walk in the Light." },
    },
} }

V.Orc = {
manners = {
    { "and growls", nil, "noble jovial", "voice", voiced = true }, { "and says curtly", nil, "noble jovial", "voice", voiced = true }, { "and rumbles", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Throm-Ka." }, { "Lok'tar!" }, { "Strength and honor." }, { "Speak.", nil, "jovial" }, { "I greet you.", nil, "rough" }, { "May your ancestors watch over you." },
        { "Your weapon looks thirsty.", "warrior", nil }, { "Blood and thunder!", nil, "noble mysterious" }, { "Well?", "npc", "jovial noble" }, { "I see you." },
    },
    present = {
        { "I am {me}." }, { "{me}, of the Horde." }, { "{me}. Remember it." }, { "Throm-Ka. I am {me}." }, { "I am {me}, and I keep my word." },
    },
    friend = {
        { "Lok'tar, old friend!" }, { "Still breathing. Good.", nil, "undead" }, { "You live. The ancestors are kind.", nil, "undead" }, { "I saved you the best cut." }, { "Too long. Sit, and speak." }, { "My friend returns. Good." },
    },
    toast = {
        { "For the Horde!" }, { "To the ancestors." }, { "To strength!" }, { "Drink. You have earned it." }, { "To the fallen. They died well." }, { "Blood and thunder!", nil, "noble mysterious" },
    },
    battle = {
        { "Lok'tar ogar!" }, { "For the Horde!" }, { "Victory or death!" }, { "Crush them." }, { "No mercy." }, { "The ancestors are watching. Fight well." },
    },
    victory = {
        { "The Horde stands." }, { "A good fight." }, { "Lok'tar!" }, { "They fell." }, { "The ancestors saw it." }, { "Victory." },
    },
    thanks = {
        { "Thank you. My strength is yours." }, { "You have honor. Thank you." }, { "My thanks. I do not forget." }, { "Thank you, friend of the Horde." }, { "A debt is a debt. Thank you." }, { "Good. Thank you." },
    },
    farewell = {
        { "Strength and honor. Farewell." }, { "Go with honor." }, { "Lok'tar. Until the next fight." }, { "May the spirits guard your path." }, { "Die well. But not today." }, { "Go. Stay strong." },
    },
} }

V.Tauren = { accent = "tauren",
manners = {
    { "and says slowly", nil, nil, "voice", voiced = true }, { "and says in a deep voice", nil, nil, "voice", voiced = true }, { "and says in a soft rumble", nil, "rough jovial", "voice", voiced = true },
},
speech = {
    greet = {
        { "May the Earth Mother watch over you." }, { "Peace be with you." }, { "Walk in balance." }, { "The winds are gentle today.", "outdoors day", "grim cold rain snow sand" }, { "Greetings. There is no need to hurry." },
        { "The spirits smile on this meeting." }, { "Well met, new friend.", "younger" }, { "Rest your hooves a moment.", "tauren", "npc" }, { "The land is good to those who listen.", "outdoors", "grim" }, { "I am glad our paths cross." },
    },
    present = {
        { "I am {me}." }, { "I am called {me}, child of the Earth Mother." }, { "I am {me}, of Mulgore." }, { "My mother named me {me}." }, { "{me}. May our meeting be a good one." },
    },
    friend = {
        { "The Earth Mother has brought you back." }, { "My heart is glad." }, { "Sit with me. We have seasons to speak of." }, { "I asked the wind about you." }, { "Old friends are like old trees." }, { "You are well. That is good." },
    },
    toast = {
        { "To the Earth Mother." }, { "To Mulgore and its green plains." }, { "To the ancestors, who walked before us." }, { "To the balance of all things." }, { "May your hunt be plentiful." }, { "To Thunder Bluff." },
    },
    battle = {
        { "Earth Mother, lend us strength." }, { "For Thunder Bluff!" }, { "Stand like the mountain." }, { "They have disturbed the balance." }, { "The ancestors walk beside us." }, { "Let the plains thunder." },
    },
    victory = {
        { "The balance holds." }, { "Honor the fallen, friend and foe." }, { "The Earth Mother kept us." }, { "It is done. Let the land heal." }, { "We did what had to be done." }, { "The spirits are at peace." },
    },
    thanks = {
        { "Thank you. The Earth Mother sees your kindness." }, { "My thanks. You walk with honor." }, { "Thank you. I will carry this with me." }, { "You have a generous spirit. Thank you." }, { "The ancestors smile. Thank you." }, { "Thank you, friend." },
    },
    farewell = {
        { "May the Earth Mother guide you." }, { "Walk with the wind at your back." }, { "Go in peace." }, { "May your ancestors watch over you. Farewell." }, { "Until the plains bring us together." }, { "Tread gently. Farewell." },
    },
} }

V.Scourge = { accent = "calm",
manners = {
    { "and rasps", nil, nil, "voice", voiced = true }, { "and says in a hollow voice", nil, "jovial", "voice", voiced = true }, { "and says drily", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "Dark Lady watch over you." }, { "Ah. The living.", nil, "undead" }, { "A moment, if you can spare it.", nil, "noble jovial" }, { "You look... fresh.", nil, "undead noble" }, { "I would smile, but things fall off." },
        { "Do not mind the smell. I don't." }, { "How nice. Company." }, { "Still breathing, I see.", "stranger", "undead" }, { "Another day. How it drags.", "day" }, { "The grave was dull. You may do better.", nil, "noble" },
    },
    present = {
        { "I am {me}. I was, and I still am." }, { "{me}, of the Forsaken." }, { "{me}. It is what remains of me." }, { "They buried me as {me}. I kept the name." }, { "I am {me}. Yes, look your fill." },
    },
    friend = {
        { "Not dead yet? How persistent.", nil, "undead" }, { "I thought the worms had you." }, { "Something stirs in me. Gladness, I think." }, { "You came back. Few do. I did." }, { "There you are. I had begun to wonder." }, { "I kept your seat. It is only slightly moldy." },
    },
    toast = {
        { "To the Dark Lady." }, { "To the Forsaken." }, { "To your health. Mine is past saving." }, { "To the grave. It can wait." }, { "Drink. Mine goes straight through me." }, { "To those who did not get up again." },
    },
    battle = {
        { "For the Dark Lady!" }, { "For the Forsaken." }, { "I have died once. It was overrated." }, { "Let them join us." }, { "Death to our enemies." }, { "They will envy the dead." },
    },
    victory = {
        { "Victory for Sylvanas." }, { "Another crop for the graveyard." }, { "I am still in one piece. Mostly." }, { "Death takes its share." }, { "How satisfying." }, { "The Dark Lady will be pleased." },
    },
    thanks = {
        { "Thank you. I had forgotten what kindness was." }, { "My thanks. I have eternity to repay it." }, { "Thank you. How unexpected." }, { "The Forsaken remember. Thank you." }, { "Thank you. I am almost touched." }, { "You have my cold gratitude. Thank you." },
    },
    farewell = {
        { "Dark Lady watch over you. Farewell." }, { "Do not die out there. It is tiresome." }, { "Go. The dead can wait." }, { "Until we meet again, above ground or below." }, { "Farewell. Mind the graves." }, { "I shall be here. I have nowhere to be." },
    },
} }

V.Skyborne = { accent = "formal",
manners = {
    { "and says in an airy voice", nil, "rough", "voice", voiced = true }, { "and says half to the wind", nil, "rough", "voice", voiced = true },
    { "and says in a lilting voice", nil, nil, "voice", voiced = true },
},
speech = {
    greet = {
        { "May the winds guide you." }, { "Your folk do build a great many stairs." }, { "Greetings. I am still learning your customs." }, { "Fair winds, friend." }, { "The air is heavy down here." },
        { "I greet you, child of the ground.", nil, "skyborne rough" }, { "Folk are so polite down here.", "outdoors" }, { "The clouds are restless today.", "outdoors day" }, { "Good to find a kind face so far from home." }, { "Fair skies to you." },
    },
    present = {
        { "I am {me}, of the Skyborne." }, { "{me}. It is a new name in these lands." }, { "They call me {me}, born above the clouds." }, { "{me}, of Zephras Isle." }, { "I am {me}, a stranger here, and a curious one." },
    },
    friend = {
        { "I am glad. I know so few faces here." }, { "The winds always bring back those we wait for." }, { "Back again! You make this land feel less strange." }, { "I was hoping to find you." },
        { "I asked the wind for news. It brought good news." }, { "Clouds drift apart, and meet again." },
    },
    toast = {
        { "To solid ground. I am getting used to it." }, { "To Zephras, up above." }, { "To the passing storm, and those who stay." }, { "To the first wind of morning.", "morning" }, { "To new friends and strange food." }, { "To the courtesy of people far from my home." },
    },
    battle = {
        { "Stay together." }, { "Let the storm speak for us." }, { "Strike swiftly." }, { "They have not met my people before." }, { "May the wind be at our backs." }, { "For Zephras!", nil, "mysterious" },
    },
    victory = {
        { "The storm has passed." }, { "The sky is clear again." }, { "Even the thunder has hushed." }, { "Well done, all of us." }, { "I did not expect that of this place." }, { "Zephras will hear of this." },
    },
    thanks = {
        { "Such kindness, and to a stranger. Thank you." }, { "Thank you. My heart is lighter." }, { "Thank you. My people will hear of this." }, { "You did not have to help an outlander. Thank you." },
        { "Thank you. May the winds remember it." }, { "A heart like yours deserves wings. Thank you." },
    },
    farewell = {
        { "May the winds guide you. Farewell." }, { "I have much left to see. Farewell." }, { "I hope to meet you again." }, { "May your stairs be few. Farewell." }, { "Fair winds and high clouds." }, { "The wind turns, and I with it." },
    },
} }

---------------------------------------------------------------- Accents, what a people does to any speech
-- A people that never cuts its words short: the rough tone, in its mouth.
local FORMAL = {
    { "ain't it%?", "is it not?" }, { "ain't they%?", "are they not?" }, { "Busy, ain't you,", "Busy, are you not," }, { "Ain't going to ", "I am not going to " }, { "it's had", "it has had" }, { "it's got", "it has got" }, { "It's been", "It has been" }, { "Don't you start", "Do not start" }, { "Don't you dare", "Do not dare" }, { "Don't know her", "I do not know her" }, { "Don't know the rules", "I do not know the rules" }, { "Don't much care", "I do not much care" },
    { "(%a)'uns%f[%A]", "%1 ones" }, { "Don't miss much", "You do not miss much" }, { "Don't say much", "You do not say much" }, { "Don't envy you", "I do not envy you" }, { "Don't see one like me", "You do not see one like me" }, { "Don't sound good", "That does not sound good" }, { "Don't they sleep", "Do they not sleep" }, { "Don't your lot ever", "Do your lot never" }, { "don't it%f[%A]", "does it not" }, { "didn't I%?", "did I not?" }, { "isn't it%?", "is it not?" }, { "Rock don't", "Rock does not" }, { "really don't smear", "really does not smear" }, { "rift don't bother", "rift does not bother" }, { "didn't see nothing", "saw nothing" }, { "Don't spill none", "Do not spill any" }, { "won't mend no feud", "will not mend any feud" }, { "It's got", "It has got" }, { "Isn't this a happy coincidence%?", "Is this not a happy coincidence?" }, { "Dark Irons, ain't you%?", "Dark Irons, have you not?" },
    { "%f[%a]Don't like this", "I do not like this" }, { "%f[%a]Don't you go%f[%A]", "Do not go" }, { "%f[%a]feet ain't froze", "feet are not frozen" },
    { "%f[%a]That's given", "That has given" }, { "%f[%a]That'll learn 'em", "That will teach them" }, { "%f[%a]that'll%f[%A]", "that will" },
    { "%f[%a]Them demons", "Those demons" }, { "%f[%a]Let's%f[%A]", "Let us" }, { "%f[%a]won't%f[%A]", "will not" }, { "%f[%a]I'd%f[%A]", "I would" },
    { "%f[%a]ain't got any%f[%A]", "have not grown any" }, { "%f[%a]You ain't from%f[%A]", "You are not from" }, { "%f[%a]ain't you%?", "are you not?" },
    { "%f[%a]Ain't exactly%f[%A]", "It is not exactly" }, { "%f[%a]I ain't%f[%A]", "I am not" }, { "%f[%a]that ain't here no more", "that are not here any more" },
    { "%f[%a]we ain't been%f[%A]", "we have not been" }, { "%f[%a]You ain't changed", "You have not changed" }, { "%f[%a]ain't eaten", "have not eaten" },
    { "%f[%a]who ain't looking", "who are not looking" }, { "%f[%a]you ain't used", "you are not used" }, { "%f[%a]Don't touch nothing", "Do not touch anything" }, { "%f[%a]Don't tell nobody", "Do not tell anyone" },
    { "%f[%a]I'm%f[%A]", "I am" }, { "%f[%a]You're%f[%A]", "You are" }, { "%f[%a]you're%f[%A]", "you are" }, { "%f[%a]I've%f[%A]", "I have" }, { "%f[%a]You've%f[%A]", "You have" }, { "%f[%a]you've%f[%A]", "you have" },
    { "%f[%a]I'll%f[%A]", "I will" }, { "%f[%a]We'll%f[%A]", "We will" }, { "%f[%a]That'll%f[%A]", "That will" }, { "%f[%a]it'll%f[%A]", "it will" },
    { "%f[%a]Can't stand", "I cannot stand" }, { "%f[%a]Don't%f[%A]", "Do not" }, { "%f[%a]don't%f[%A]", "do not" }, { "%f[%a]didn't%f[%A]", "did not" }, { "%f[%a]Didn't see", "I did not see" },
    { "%f[%a]That's%f[%A]", "That is" }, { "%f[%a]that's%f[%A]", "that is" }, { "%f[%a]It's%f[%A]", "It is" }, { "%f[%a]it's%f[%A]", "it is" }, { "%f[%a]there's%f[%A]", "there is" },
    { "%f[%a]What's%f[%A]", "What is" }, { "%f[%a]what's%f[%A]", "what is" },
    { "%f[%a]gonna%f[%A]", "going to" }, { " 'em%f[%A]", " them" }, { "%f[%a]d'you%f[%A]", "do you" }, { "%f[%a]them hooves", "those hooves" }, { "%f[%a]them that%f[%A]", "those who" }, { "give those who%.", "give them that." },
    { "%f[%a]them demons", "those demons" }, { "%f[%a]them yarns", "those yarns" }, { "%f[%a]them hands", "those hands" }, { "%f[%a]them colors", "those colors" }, { "%f[%a]tusks like them", "tusks like those" },
{ "%f[%a]Them orphans", "Those orphans" }, { "%f[%a]them orphans", "those orphans" }, { "%f[%a]Them druids", "Those druids" }, { "%f[%a]Them games", "Those games" }, { "%f[%a]Them eggs", "Those eggs" }, { "%f[%a]them bonfires", "those bonfires" }, { "%f[%a]them fires", "those fires" }, { "%f[%a]them as did not", "those who did not" }, { "'uns%f[%A]", "ones" }, { "%f[%a]Can't feel my", "I cannot feel my" }, { "%f[%a]Can't see my", "I cannot see my" }, { "%f[%a]ain't half bad", "are not half bad" },
{ "%f[%a]Keep them old", "Keep those old" }, { "%f[%a]talk you into nothing", "talk you into anything" }, { "%f[%a]Didn't like that neither", "Did not like that either" }, { "%f[%a]Can't%f[%A]", "Cannot" }, { "%f[%a]can't%f[%A]", "cannot" }, { "%f[%a]Didn't%f[%A]", "Did not" }, { "%f[%a]Doesn't%f[%A]", "Does not" }, { "%f[%a]doesn't%f[%A]", "does not" }, { "%f[%a]Isn't%f[%A]", "Is not" }, { "%f[%a]isn't%f[%A]", "is not" },
}

local TROLL_LIGHT = {
    { "%f[%a]That%f[%A]", "Dat" }, { "%f[%a]that%f[%A]", "dat" }, { "%f[%a]This%f[%A]", "Dis" }, { "%f[%a]this%f[%A]", "dis" },
    { "%f[%a]The%f[%A]", "Da" }, { "%f[%a]the%f[%A]", "da" },
}
local CALM = { { "!", "." } }
local ROUGH_CALM = {}
for _, rules in ipairs({ FORMAL, CALM }) do for _, rule in ipairs(rules) do ROUGH_CALM[#ROUGH_CALM + 1] = rule end end

FRP.addLanguage("en", {
    pieces = P,
    voices = V,
    accents = { rules = { dwarf = DWARF, troll = TROLL, trolllight = TROLL_LIGHT, formal = FORMAL, calm = CALM, roughcalm = ROUGH_CALM },
        tones = { dwarf = { rough = true, jovial = true }, troll = { rough = true, jovial = true, noble = "trolllight", mysterious = "trolllight" }, formal = { rough = true },
            calm = { noble = true, rough = true, mysterious = true, jovial = true },
            tauren = { noble = "calm", rough = "roughcalm", mysterious = "calm", jovial = "calm" } } },
})

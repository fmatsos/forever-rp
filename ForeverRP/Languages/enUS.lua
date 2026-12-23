local _, FRP = ...

-- The English lines of Forever RP (dev/LANGUAGES.md). Labels, legend and interface are already in Locale.lua,
-- Catalog.lua and Phrases.lua. A piece: { text, needs, no, uses, w = weight, ... }, see Pieces.lua.

local P = { noble = {}, rustre = {}, mysterious = {}, jovial = {} }
local V = {}

---------------------------------------------------------------- Rough: greetings, introductions, townsfolk
P.rustre.acts = {
    { "raises two fingers to {cible}", nil, "present", "main" },
    { "tips [his|her] chin at {cible}", nil, nil, "tete" },
    { "gives {cible} a short nod", nil, nil, "tete" },
    { "grunts a greeting at {cible}", nil, "moielfe", "voix", mute = true },
    { "stops in front of {cible}", nil, "monte", "corps", weak = true },
    { "plants [himself|herself] in front of {cible}", nil, "monte", "corps", weak = true },
    { "slows [his|her] step beside {cible}", nil, "auberge monte pnj", "corps", weak = true },
    { "claps {cible} on the shoulder", "connu", "monte trophaut", "main contact" },
    { "touches two fingers to [his|her] brow at {cible}", nil, nil, "main yeux" },
    { "waves a hand at {cible}", nil, nil, "main" },
    { "sizes {cible} up", nil, "connu pnj", "yeux", weak = true },
    { "thumps [his|her] chest in salute to {cible}", nil, nil, "main" },
    { "calls out to {cible}", nil, "pnj", "voix mine", weak = true },
    { "steps aside for {cible} with a nod", nil, "monte pnj present auberge", "corps" },
    { "grumbles a gruff hello to {cible}", nil, "present soir nuit", "voix mine", mute = true },
    { "raises [his|her] tankard to {cible}", "auberge", "pnj", "main chope", w = 2 },
    { "hooks a stool out for {cible} with one boot", "auberge", "pnj monte moitauren", "corps chope", w = 2 },
    { "leans on the bar beside {cible}", "auberge", "monte", "corps", weak = true, w = 2 },
    { "digs a friendly elbow into {cible}'s side", "ami", "monte trophaut", "corps contact", w = 2 },
    { "reins in beside {cible}", "monte", nil, "corps main", weak = true, w = 3 },
    { "holds out a calloused hand to {cible}", "present", "monte", "main contact" },
    { "wipes [his|her] palm on [his|her] thigh before offering it to {cible}", "present", "monte", "main contact" },
    { "seizes {cible}'s hand in a crushing grip", "present", "monte", "main contact" },
    { "plants both elbows on {cible}'s counter", "comptoir", "monte", "corps main", weak = true, w = 3 },
    { "raps on the counter to get {cible}'s attention", "comptoir", nil, "main", weak = true, w = 2 },
    { "stands a little straighter while passing {cible}", "garde", "monte", "corps", w = 2 },
}
P.rustre.manners = {
    { "and grumbles", nil, nil, "voix", voiced = true }, { "and mutters", nil, nil, "voix", voiced = true },
    { "and asks bluntly", nil, "present", "voix", voiced = true, asks = true },
    { "without a word", nil, nil, "mine", mute = true },
    { "with a gruff look", nil, nil, "mine" },
    { "without any fuss", nil, nil, "mine" },
    { "without even slowing down", "greet", "auberge monte pnj", "corps mine", mute = true },
    { "scratching the back of [his|her] neck", nil, nil, "main" },
    { "stifling a yawn", nil, "jour moimort", "voix mine" },
    { "blinking the sleep from [his|her] eyes", "matin", "moimort", "yeux mine" },
    { "biting back a grin", "connu", nil, "mine" },
    { "squinting warily", "inconnu", nil, "yeux mine" },
    { "keeping [his|her] arms folded", nil, "monte", "main" },
    { "rubbing [his|her] soot-black hands together", "forge", nil, "main metier", w = 2 },
    { "shaking rock dust out of [his|her] beard", "mine barbe", nil, "metier main", w = 2 },
    { "leaning on [his|her] pickaxe", "mine dehors", "monte", "metier main", w = 2 },
    { "shifting [his|her] fishing pole to the other shoulder", "peche dehors", nil, "metier main", w = 2 },
    { "hunching [his|her] shoulders against the cold", "froid", "moimort", "froid tete corps", w = 2 },
    { "mopping [his|her] brow", "chaud", "moimort", "chaud main", w = 2 },
    { "without setting down [his|her] tankard", "auberge", nil, "main chope", w = 2 },
    { "chewing all the while", "auberge", nil, "voix", mute = true, w = 2 },
    { "craning [his|her] neck to get a look at {him|her}", "moipetit grand", nil, "yeux tete", w = 2 },
    { "without bothering to dismount", "monte", nil, "corps", w = 2 },
}
P.rustre.speech = {
    { "{salutation}." }, { "{salutation}, friend.", nil, "connu pnj" }, { "Do I know you?", "inconnu" },
    { "You ain't from around here.", "inconnu dehors", "memepeuple" }, { "Don't just stand there gawking.", "inconnu dehors" },
    { "You again, eh?", "connu", "ami" }, { "Still on your feet, then?", "connu" }, { "What's the word?", "connu" },
    { "Thought that was you.", "connu", "ami" }, { "Life treating you all right?", "connu" },
    { "Look what the road dragged back!", "ami" }, { "I was starting to miss you. Almost.", "ami" },
    { "You ain't got any thinner.", "ami" },
    { "Up already?", "matin", "pnj" }, { "Still not in your bed?", "nuit", "pnj" }, { "Long day, eh?", "soir" },
    { "Ain't exactly warm out here.", "froid", nil, "froid", w = 2 }, { "Blasted heat.", "chaud", nil, "chaud", w = 2 },
    { "Watch your step around these parts.", "dehors", "pnj" }, { "Don't like this place. Reeks of death.", "sombre", nil, nil, w = 3 },
    { "Too many folk in this city.", "ville", "comptoir" }, { "Sit down, the ale's good.", "auberge", "pnj", "chope", w = 2 },
    { "If you're hungry, the stew won't kill you.", "auberge", "pnj", w = 2 },
    { "If that armor starts squeaking, you know where to find me.", "forge connu maille", nil, "metier", w = 2 },
    { "Seen any good veins around here?", "mine dehors", "pnj", "metier" },
    -- The target's people
    { "Didn't see you down there.", "petit", "moipetit pnj", nil, w = 3 },
    { "Stoop a bit, so I can see your face.", "grand moipetit", "pnj", nil, w = 2 },
    { "Good to see a proper beard.", "nain homme moinain", nil, nil, w = 3 },
    { "A lass of the clans gets a greeting.", "nain femme moinain", nil, nil, w = 2 },
    { "Don't touch nothing that might blow up, all right?", "gnome", "pnj", nil, w = 2 },
    { "You're a long way from your trees.", "elfe dehors", "pnj foret", nil, w = 2 },
    { "You look sturdy enough, for a human.", "humain", "pnj moihumain" },
    { "You look like you hit first and ask later. Suits me.", "orc", "moiorc pnj", nil, w = 2 },
    { "How d'you sleep with tusks like them?", "troll", "moitroll pnj", nil, w = 2 },
    { "Watch where you put them hooves.", "tauren", "moitauren pnj", nil, w = 2 },
    { "Looks like you dropped a bit of yourself. Only joking.", "mort", "moimort pnj", nil, w = 2 },
    { "What's it like, walking on solid ground?", "eolide", "moieolide pnj", nil, w = 2 },
    -- The target's class
    { "Nice heap of scrap you're wearing.", "maille", "pnj" }, { "You look like you can throw a punch.", "guerrier", nil, nil, w = 2 },
    { "Keep your hands off my coin purse.", "voleur", "ami", nil, w = 3 },
    { "Don't you go turning me into a sheep.", "mage", nil, nil, w = 3 }, { "You keep them demons on a leash, you hear?", "demoniste", nil, nil, w = 3 },
    { "If I take a bad knock, I'm counting on you.", "soigneur", "jeune", nil, w = 2 }, { "That beast of yours bite?", "chasseur", nil, nil, w = 2 },
    { "One blade-kin greets another.", "paladin moipaladin", nil, nil, w = 3 },
    { "What shape are you in today? Bear? Cat?", "druide connu", nil, nil, w = 2 },
    { "Bit scrawny to be wandering out here, ain't you?", "jeune dehors", "pnj" }, { "I was told not to pick a fight with your sort.", "aguerri inconnu", "pnj" },
    { "Same colors on our backs. We stick together.", "guilde", nil, nil, w = 2 },
    -- What the NPC does
    { "Pour me something strong.", "aubergiste", nil, "chope", w = 4 }, { "Got a bed going for tonight?", "aubergiste", "matin", nil, w = 3 },
    { "That's a handsome anvil you've got.", "forgeron forge", nil, "metier", w = 4 }, { "Forge running hot?", "forgeron", nil, nil, w = 3 },
    { "Let's see what you've got in stock.", "marchand", nil, nil, w = 4 }, { "Don't go giving me the stranger's price.", "marchand", "bienvu", nil, w = 3 },
    { "Anything stirring?", "garde", nil, nil, w = 4 }, { "Your feet ain't froze, standing there all day?", "garde froid", nil, "froid", w = 3 },
    { "Your beasts been fed?", "ecurie", nil, nil, w = 4 }, { "I've still got a trick or two to learn.", "maitre", nil, nil, w = 3 },
    { "Fish biting today?", "pecheur", nil, nil, w = 4 }, { "My coin still where I left it?", "banquier", nil, nil, w = 4 },
    { "So, what's new?", "pnj" }, { "Got a moment?", "pnj" }, { "Always good to see your face.", "pnj bienvu" },
    { "Take the weight off a minute.", nil, "pnj" }, { "Make yourself at home.", "auberge", "pnj" }, { "Shove up, there's room for one more.", "auberge", "pnj monte" },
    { "What blows you this way?", nil, "pnj" }, { "Ha, some company.", nil, "pnj" }, { "I was wanting someone to jaw with.", nil, "pnj" },
    { "You've got an honest mug. Makes a change.", "inconnu" }, { "What are you up to, then?", nil, "pnj" },
    { "Still tramping the roads?", "connu dehors" }, { "Same old faces hanging about, eh?", "connu" },
    { "I've got two questions and not much patience.", "pnj" }, { "You still open, at least?", "comptoir" },
    { "Lend me a hand with something?", "pnj" }, { "You're the one folk come to see, eh?", "pnj", "bienvu" }, { "Looks quiet at your end.", "pnj" },
    -- Introductions
    { "Name's {moi}.", "present" }, { "{moi}. And what do they call you?", "present" }, { "They call me {moi}. Remember it, I don't repeat myself.", "present" },
    { "{moi}. I ain't much of a talker, but my word holds.", "present" }, { "If anyone asks, you met {moi}.", "present" },
    { "{moi}, smith. You break it, I mend it.", "present forge", nil, "metier", w = 2 }, { "{moi}. I dig, I hit things, I drink.", "present mine", nil, "metier", w = 2 },
    { "{moi}. Sit down, I don't talk standing up.", "present auberge", nil, "chope", w = 2 },
    { "{moi}. A spell-slinger, eh? We'll see.", "present mage", nil, nil, w = 2 }, { "{moi}. You look like you know which end of a blade to hold. Good start.", "present guerrier", nil, nil, w = 2 },
    { "{moi}. Try not to forget it.", "present" }, { "I'm {moi}. The rest we can chew over with an ale.", "present" },
    { "{moi}. I speak my mind, and never mind whose ears it hurts.", "present" }, { "Call me {moi}. Or just holler, that works too.", "present" },
    { "{moi}. I talk loud, so you've been warned.", "present" },
}

---------------------------------------------------------------- Rough: the other gestures
P.rustre.gestures = {
friend = {
acts = {
    { "pulls {cible} into a rough hug", nil, "monte trophaut", "main contact" }, { "bumps {cible} with a shoulder", nil, "monte trophaut petit", "corps contact", weak = true },
    { "slaps {cible} hard on the back", nil, "monte trophaut", "main contact" }, { "lets out a pleased grunt at the sight of {cible}", nil, nil, "voix yeux", mute = true },
    { "strides toward {cible} with arms spread", nil, "monte", "corps main" }, { "nods as [he|she] recognizes {cible}", nil, nil, "tete yeux", weak = true },
    { "waves {cible} over", nil, nil, "main", weak = true }, { "nearly crushes {cible}'s fingers in a handshake", nil, "monte", "main contact" },
    { "drags out a stool for {cible}", "auberge", "monte", "main", w = 2 }, { "pulls up [his|her] mount at the sight of {cible}", "monte", nil, "corps yeux", weak = true, w = 2 },
},
manners = {
    { "doing a poor job of hiding [his|her] joy", nil, nil, "mine" }, { "with a lopsided grin", nil, nil, "mine" }, { "not holding back one bit", nil, nil, "corps", after = "contact" },
    { "with a loud sniff", nil, "moimort", "voix", mute = true }, { "shaking [his|her] head in disbelief", nil, nil, "tete" },
},
speech = {
    { "There you are!" }, { "Still alive, are you?", nil, "mort" }, { "You took your time." }, { "I was nearly worried." }, { "Good to see that ugly mug again." },
    { "About time." }, { "I had money on you coming back." }, { "It's dull as ditchwater without you." }, { "Now, where were we?" }, { "You ain't changed. Shame." },
    { "Come on, then. Who've you been thumping?" }, { "Sit down, you look done in.", "auberge", "monte", nil, w = 2 },
    { "Still no taller, I see.", "petit", "moipetit", nil, w = 2 }, { "Have you grown again, or what?", "grand moipetit", nil, nil, w = 2 },
    { "Them demons ain't eaten you yet?", "demoniste", nil, nil, w = 2 }, { "And how's that beast of yours?", "chasseur", nil, nil, w = 2 },
    { "Give me back my purse and I'll give you a hug.", "voleur", nil, nil, w = 2 }, { "The clan's been asking after you.", "nain moinain", nil, nil, w = 2 },
    { "Get over here, I've got a tale for you." }, { "Been chewing on them yarns of yours, you know." }, { "Done with your wandering, are you?" }, { "Same face as ever. Good." },
    { "A lot of road since last time." }, { "I've had nobody to grumble with." }, { "Got some catching up to do, eh?" }, { "Knew you were too stubborn to stay gone." },
    { "Your spot's still yours." },
} },
toast = {
acts = {
    { "knocks [his|her] tankard against {cible}'s", nil, "monte", "main chope" }, { "hoists [his|her] tankard at {cible}", nil, nil, "main chope" },
    { "slides a tankard over to {cible}", "auberge", "monte", "main chope", w = 2 }, { "clinks mugs with {cible}", nil, "monte", "main chope" },
    { "drains [his|her] mug to {cible}'s health", nil, nil, "main chope voix bu", mute = true }, { "tops up {cible}'s mug before clinking it", nil, "monte", "main chope" },
    { "offers {cible} a pull from [his|her] flask", nil, "auberge", "main chope" }, { "raises a mug {cible}'s way", nil, nil, "main chope" }, { "bangs [his|her] mug on the table in {cible}'s honor", "auberge", "monte", "main chope" },
},
manners = {
    { "without spilling a drop", nil, nil, "corps", after = "bu" }, { "with a satisfied belch", nil, "moimort", "mine", mute = true, after = "bu" },
    { "with a lopsided grin", nil, nil, "mine" }, { "slopping ale all over the place", "auberge", nil, "corps voix" }, { "without any fuss", nil, nil, "mine" },
},
speech = {
    { "Cheers!" }, { "Get that down you, it'll warm you up.", nil, "chaud" }, { "Down the hatch!" }, { "To them that ain't here no more." }, { "To our old bones, long as they hold." },
    { "If it burns, it's good." }, { "Drink first, talk after." }, { "Next one's on you." }, { "To a good scrap, and them that walk away from it." },
    { "You look like you need it." }, { "Go easy, you ain't used to it.", "jeune" }, { "At last, someone who can drink.", "nain", nil, nil, w = 2 },
    { "Let's see if elves can hold their ale.", "elfe", "moielfe", nil, w = 2 }, { "That drink's bigger than you are.", "gnome", "moipetit", nil, w = 2 },
    { "No magic tricks in my drink, hear?", "mage", nil, nil, w = 2 }, { "Nothing better against the cold.", "froid", nil, "froid", w = 2 },
    { "In this heat, you don't say no.", "chaud", nil, "chaud", w = 2 }, { "Last one. Well, last but one.", "nuit" }, { "To our colors!", "guilde", nil, nil, w = 2 },
    { "To your health, and to mine after." }, { "Empty that, so we can start over." }, { "To our feet, and every mile they've done.", nil, "moitauren" }, { "To folk who pay their debts." },
    { "To the roof, the fire and the barrel.", "auberge" }, { "To you, and hang tomorrow." }, { "May your gullet never run dry." }, { "To every bastion we ain't been thrown out of." },
    { "One for the thirst, one for the fun of it." }, { "To whoever slides under the table first.", "auberge" }, { "To our mothers, who ain't looking." },
    { "Drink, before I do it for you." }, { "To life, while it lasts." }, { "You've got a quick elbow. Good sign." },
} },
battle = {
acts = {
    { "cracks [his|her] knuckles beside {cible}", nil, nil, "main yeux" }, { "nudges {cible} with an elbow", nil, "monte trophaut", "corps contact", weak = true },
    { "spits in [his|her] palms and beckons {cible} to follow", nil, nil, "main" }, { "grips [his|her] weapon and steps between {cible} and the foe", nil, "monte", "main corps" },
    { "signals {cible} to stay back", nil, "aguerri", "main" }, { "points out the trouble ahead to {cible} with a jerk of the chin", nil, nil, "tete" },
    { "grits [his|her] teeth and glances at {cible}", nil, nil, "mine yeux" }, { "bumps fists with {cible}", nil, "monte trophaut", "main contact" },
},
manners = {
    { "hitching up [his|her] belt", nil, nil, "main" }, { "rolling [his|her] shoulders", nil, nil, "corps" }, { "grinning nastily", nil, nil, "mine" },
    { "without taking [his|her] eyes off the foe", nil, nil, "yeux" }, { "breathing hard through [his|her] nose", nil, "moimort", "voix", mute = true },
},
speech = {
    { "Let's show 'em!" }, { "Stay behind me if you're scared.", nil, "aguerri guerrier" }, { "Hit first, talk after." }, { "Big one's mine." },
    { "Don't get under my feet.", nil, "moitauren" }, { "If I go down, you pick me up." }, { "You ready? I am." }, { "Come on, let's get it done." }, { "This is gonna hurt." },
    { "Seen uglier." }, { "You sling your spells, I'll do the rest.", "mage", nil, nil, w = 2 }, { "You'll patch me up if it goes bad, eh?", "soigneur", nil, nil, w = 2 },
    { "You and me, up front.", "guerrier", nil, nil, w = 2 }, { "Me and your beast go in first.", "chasseur", nil, nil, w = 2 }, { "I keep 'em busy, you stick 'em.", "voleur", nil, nil, w = 2 },
    { "Keep that demon from biting me.", "demoniste", nil, nil, w = 2 }, { "Go bear on 'em, that'll settle it.", "druide", nil, nil, w = 2 }, { "Watch and learn.", "jeune", nil, nil, w = 2 },
    { "After you. You're the one who knows how.", "aguerri", nil, nil, w = 2 }, { "Go for the knees, that's your height.", "gnome", "moipetit", nil, w = 2 }, { "I'll see to the kneecaps.", "moipetit" },
    { "Save your breath for the shouting after." }, { "Stay off to the side, I swing wide." }, { "In, smash, out." }, { "My fists are itching." },
    { "On the signal, we charge. I'm the signal." }, { "Stay in my shadow, it's a big one.", nil, "petit moipetit" }, { "Give me some room." }, { "Don't fret, I've got a plan. Hit 'em." },
    { "Smells like a brawl." },
} },
victory = {
acts = {
    { "gives {cible} a friendly shove", nil, "monte trophaut", "corps contact" }, { "wipes [his|her] brow and looks over at {cible}", nil, "moimort", "main yeux", weak = true },
    { "catches [his|her] breath beside {cible}", nil, "moimort", "corps", weak = true }, { "pumps a fist in triumph beside {cible}", nil, nil, "main" },
    { "counts [his|her] bruises in front of {cible}", nil, "moimort", "mine", weak = true }, { "stows [his|her] weapon and nods to {cible}", nil, nil, "main tete" },
    { "slaps palms with {cible}", nil, "monte trophaut moielfe", "main contact" }, { "gives {cible} a tired grin", nil, nil, "mine" },
},
manners = {
    { "rubbing [his|her] own shoulder", nil, nil, "main corps" }, { "looking mighty pleased", nil, nil, "mine" }, { "puffing like an ox", nil, "moimort moitauren", "voix", mute = true },
    { "rolling [his|her] neck", nil, nil, "tete" },
},
speech = {
    { "Not bad, eh?" }, { "I've had worse." }, { "Job done." }, { "You're still in one piece, that's something." }, { "Any more of 'em?" }, { "That's given me a thirst.", nil, "moimort" },
    { "You hit 'em good." }, { "We'll do that again whenever you like." }, { "Hurts all over. Good sign.", nil, "moimort" }, { "Don't tell nobody, but I near slipped." },
    { "Smells singed. Nice work.", "mage", nil, nil, w = 2 }, { "I'd be flat on my back without you.", "soigneur", nil, nil, w = 2 }, { "You hit like a falling tree.", "guerrier", nil, nil, w = 2 },
    { "That beast of yours earned a bone.", "chasseur", nil, nil, w = 2 }, { "Never even saw your blade move.", "voleur", nil, nil, w = 2 }, { "Your demon pulled its weight.", "demoniste", nil, nil, w = 2 },
    { "You held up all right, you did.", "jeune", nil, nil, w = 2 }, { "You did the heavy lifting, I'll own it.", "aguerri", nil, nil, w = 2 }, { "Gonna take a hammer to straighten all this out.", "forge", nil, "metier" },
    { "Who's still got all their teeth?" }, { "Well, that's that." }, { "Bet we look a sight." }, { "I've had naps more restful than that." },
    { "You kept your head. Good." }, { "Right. When do we eat?" }, { "That'll learn 'em." }, { "I'm worn to the bone, but I'd do it again." },
    { "We'll be telling that one for a while." },
} },
thanks = {
acts = {
    { "claps {cible} on the shoulder", nil, "monte trophaut pnj", "main contact", weak = true }, { "scratches the back of [his|her] neck in front of {cible}", nil, nil, "main", weak = true },
    { "mumbles [his|her] thanks to {cible}", nil, nil, "voix", mute = true }, { "gives {cible} a nod of thanks", nil, nil, "tete" }, { "grunts [his|her] thanks to {cible}", nil, "moielfe", "voix", mute = true },
    { "shakes {cible}'s hand a mite too hard", nil, "monte", "main contact", weak = true }, { "thanks {cible} with a friendly shove", nil, "pnj monte trophaut", "corps contact" },
    { "lifts a hand to {cible} in thanks", nil, nil, "main" }, { "stares at the ground in front of {cible}", nil, "monte", "yeux", weak = true },
},
manners = {
    { "not quite meeting {his|her} eye", nil, nil, "yeux" }, { "looking awkward", nil, nil, "mine" }, { "fumbling for words", nil, nil, "voix", mute = true }, { "clearing [his|her] throat", nil, nil, "voix" },
},
speech = {
    { "Thanks, eh." }, { "Right. I owe you one." }, { "I don't forget that sort of thing. Thanks." }, { "You didn't have to. Thanks." }, { "Thanks. Next round's on me.", nil, "aubergiste" },
    { "You're a good sort. Thanks." }, { "I ain't good at saying it. Thanks." }, { "Thanks. You need muscle, you know where to look.", nil, "pnj" }, { "I'll remember that. Thank you." },
    { "Much obliged. Don't go spreading it about." }, { "Thanks. Anything wants mending, it's on me.", "forge", "forgeron", "metier" }, { "Small you may be, but you've a big heart. Thanks.", "petit", "moipetit", nil, w = 2 },
    { "Thanks. It's good under your roof.", "aubergiste", nil, nil, w = 4 }, { "Thanks. That's solid work.", "forgeron", nil, nil, w = 4 }, { "Thanks. You didn't even rob me this time.", "marchand", nil, nil, w = 4 },
    { "Thanks for standing watch. Folk sleep better.", "garde", nil, nil, w = 4 }, { "Thanks for seeing to the beasts.", "ecurie", nil, nil, w = 4 }, { "Thanks for the lesson.", "maitre", nil, nil, w = 4 },
    { "Thanks. You hang on to that lot for me.", "banquier", nil, nil, w = 4 }, { "Thanks. Save me a fat one.", "pecheur", nil, nil, w = 4 },
    { "Now that was decent. Thanks." }, { "Thanks. You're all right, but don't let it swell your head.", nil, "pnj" }, { "I'll pay you back, word on it." }, { "Well... thanks, is all." },
    { "Thanks. I've a long memory for such things." }, { "You did right by me. Thanks." }, { "Thanks. One day it'll be my turn." }, { "Thanks. That's a weight off." },
} },
farewell = {
acts = {
    { "waves to {cible} and turns on [his|her] heel", nil, "monte", "corps main depart", mute = true }, { "shoulders [his|her] pack with a nod to {cible}", nil, "monte", "main" },
    { "raises a parting hand to {cible}", nil, nil, "main" }, { "takes leave of {cible} with a jerk of the chin", nil, nil, "tete" },
    { "gives {cible} a last thump on the shoulder", nil, "pnj monte trophaut", "main contact" }, { "grunts a goodbye at {cible}", nil, "moielfe", "voix", mute = true },
    { "pushes off from {cible}'s counter", "comptoir", "monte", "corps", weak = true, w = 2 }, { "shoves back [his|her] stool and nods to {cible}", "auberge", "pnj monte", "corps", w = 2 },
    { "wheels [his|her] mount about with a wave to {cible}", "monte", nil, "corps main", w = 3 },
},
manners = {
    { "tugging [his|her] belt straight", nil, nil, "main" }, { "without any fuss", nil, nil, "mine" }, { "yawning", "soir", "moimort", "voix", mute = true }, { "without looking back", nil, nil, "yeux", mute = true, after = "depart" },
},
speech = {
    { "Right, be seeing you!" }, { "Can't stand here all day. So long." }, { "Look after yourself." }, { "Try and stay alive.", nil, "pnj mort" }, { "We'll cross paths again." }, { "Don't go dying of something stupid.", nil, "pnj mort" },
    { "Well, I'm off." }, { "Till next time. You're buying.", nil, "pnj" }, { "Safe road!" }, { "Get some sleep, you look rough. Night.", "nuit", "pnj" }, { "It's getting late, I'm heading in.", "soir" },
    { "Wrap up, it's bitter. Bye.", "froid", nil, "froid", w = 2 }, { "Don't hang about here on your own.", "sombre", "pnj", nil, w = 3 }, { "Watch your footing out there.", "dehors", "pnj" },
    { "Don't get yourself trod on. So long.", "petit", "moipetit", nil, w = 2 }, { "And go easy with the fire. Bye.", "mage", nil, nil, w = 2 }, { "Keep them hands in your own pockets. So long.", "voleur", nil, nil, w = 2 },
    { "Feed that beast well. Bye now.", "chasseur", nil, nil, w = 2 }, { "May your mug never run dry.", "nain moinain", nil, nil, w = 2 }, { "Wear them colors well. So long.", "guilde", nil, nil, w = 2 },
    { "Keep a barrel cool for me.", "aubergiste", nil, nil, w = 4 }, { "Good watch. Don't nod off.", "garde", nil, nil, w = 4 }, { "Don't let that forge go cold.", "forgeron", nil, nil, w = 4 },
    { "I'll be back when my purse is heavier.", "marchand", nil, nil, w = 4 }, { "Give 'em a feed from me. So long.", "ecurie", nil, nil, w = 3 }, { "I'm off to practice all that. Be seeing you.", "maitre", nil, nil, w = 4 },
    { "Paws off my coin while I'm gone.", "banquier", nil, nil, w = 4 }, { "Good fishing to you.", "pecheur", nil, nil, w = 4 },
    { "Well, the road's waiting.", nil, "pnj" }, { "Take care of that hide of yours." }, { "I'm off before I take root." }, { "See you one of these days." },
    { "Anyone gives you bother, say you know me. So long." }, { "Say hello to your kin from me. Bye." }, { "Right. I'm going, and no weeping." }, { "Eat something, you'll blow away. So long.", nil, "pnj tauren orc nain" },
    { "We'll do this again sometime.", nil, "pnj" }, { "Eyes open and belly full. So long." }, { "I'm off, got miles to make.", "dehors", "pnj" }, { "I've had worse company. So long." },
    { "My boots are getting restless. Bye.", nil, "moitauren" }, { "Stand tall and hit straight. So long.", nil, "pnj" }, { "Till the roads cross again." },
} },
}

---------------------------------------------------------------- Dwarves
V.Dwarf = { accent = "dwarf",
manners = {
    { "and says with a rolling burr", nil, nil, "voix", voiced = true }, { "and booms", nil, "mysterious moitauren", "voix", voiced = true },
    { "and mutters into [his|her] beard", "barbe", "jovial", "voix", voiced = true },
},
speech = {
    greet = {
        { "Aye, well met.", nil, "noble mysterious" }, { "Och, look what the wind blew in!", nil, "noble mysterious pnj" },
        { "By my beard, company!", "barbe", "pnj mysterious" }, { "The mountain sends its greetings." }, { "May the stone hold firm under you." },
        { "By my father's beard, what a day!", "jour", "mysterious" }, { "Solid as bedrock, by the look of you.", nil, "pnj" }, { "Thirsty sort of spot, isn't it?", nil, "noble" },
        { "Now there's someone with both feet on the ground.", nil, "pnj mysterious" }, { "Good rock, a good fire and good company. What more is there?", nil, "mysterious" },
        { "I miss the tunnels. Too much sky out here.", "dehors" }, { "Ho there, and a good day to you!", "jour", "mysterious" },
        { "Well met, by the hammer!", nil, "mysterious" }, { "A dwarven ale, or failing that, an ale.", "aubergiste" }, { "That iron's been well beaten.", "forgeron" },
        { "By my forebears, it's good to set down the pack." },
    },
    present = {
        { "{moi}, of Khaz Modan. And proud of it." }, { "{moi}, of the mountain folk." }, { "{moi}. Hard head and a solid word." }, { "{moi}. A name cut in stone." },
        { "{moi}. My forebears dug out half of Ironforge." }, { "{moi}. Where I'm from, you wear your name like armor." },
        { "I'm {moi}, out of Ironforge. The rest wants a mug in hand.", nil, "mysterious" },
    },
    friend = {
        { "Och, there you are, {lad|lass}!", nil, "noble mysterious" },
        { "By my beard, at last!", "barbe" }, { "The mountain's been empty without you." }, { "I've been saving a keg for this very day." }, { "Come here, and mind your ribs!", nil, "noble mysterious monte" },
        { "Friendship's like good iron. It holds." }, { "By my father's hammer, what joy!", nil, "mysterious" }, { "The fire's still warm, and there's a seat by it." },
        { "A true companion's rarer than mithril." },
    },
    toast = {
        { "Get it down you, {lad|lass}!", nil, "noble mysterious" },
        { "To Khaz Modan!" }, { "To the beards of our fathers!" }, { "May the barrel have no bottom!" }, { "An empty mug is an insult to the ancestors." }, { "To fire, iron and ale!" },
        { "May our beards dip deep in the foam!", "barbe", "noble mysterious" }, { "To the stone, that gave us everything." }, { "First swallow for the mountain, the rest for us." },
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
        { "Khaz Modan still stands!" }, { "That was dwarf work, and good work." }, { "By my beard, that rattled the bones!", "barbe", "noble mysterious" }, { "That's worth a keg." },
        { "My head's harder than theirs." }, { "Ironforge can be proud." }, { "The rock's still here. They aren't." }, { "That calls for tapping a barrel!", nil, "noble mysterious" },
        { "My forebears must have heard that one." },
    },
    thanks = {
        { "Och, you're a good {lad|lass}. Thank you.", nil, "noble mysterious pnj" },
        { "On my word as a dwarf, I'll repay it." }, { "A dwarf never forgets a debt. Thank you." }, { "Thank you. That one's carved in stone." }, { "By my beard, thank you!", "barbe", "mysterious" },
        { "My thanks. That's worth a full mug.", nil, "aubergiste" }, { "Thank you. The mountain has a long memory, and so do I." }, { "Thank you. That deed's worth its weight in mithril." },
        { "By my forebears, thank you." },
    },
    farewell = {
        { "Off you go, then, {lad|lass}. Mind how you go.", nil, "noble mysterious pnj" },
        { "May your road be as sound as stone.", nil, "pnj" }, { "There's always a fire and a mug waiting in Ironforge." }, { "Hot iron and cold ale to you!" }, { "The mountain calls." },
        { "Beard to the wind, and straight ahead!", "barbe", "noble mysterious" }, { "May the ancestors watch your road." }, { "The tunnels run long, but they all end at a tavern.", nil, "mysterious" },
        { "Till the next keg!", nil, "noble mysterious" }, { "Keep your feet on the ground." },
    },
} }

---------------------------------------------------------------- Trolls
V.Troll = { accent = "troll",
manners = {
    { "and drawls", nil, nil, "voix", voiced = true }, { "and chuckles low before saying", nil, "noble", "voix", voiced = true },
    { "and says in a lilting voice", nil, "moihomme", "voix", voiced = true },
},
speech = {
    greet = {
        { "Hey there, mon.", "rustre" }, { "How you be, mon?", "jovial" }, { "The spirits be with you.", nil, "rustre" }, { "Go on, I be all ears.", "pnj" },
        { "What brings you my way, mon?", nil, "pnj mysterious noble" }, { "The loa be watching, you know." }, { "Well now, a friendly face.", "connu" }, { "The spirits told me you'd come.", "mysterious" },
        { "Sit, the fire be warm.", "auberge", "pnj" }, { "You got the look of one who's walked far.", "dehors", "pnj" },
    },
    present = {
        { "I be {moi}." }, { "{moi}, of the Darkspear." }, { "They be calling me {moi}." }, { "{moi}. Remember it, the spirits will." }, { "The name be {moi}, mon.", nil, "noble mysterious" },
    },
    friend = {
        { "Look who the loa sent back!" }, { "My old friend! The spirits be kind." }, { "Too long, mon. Too long.", nil, "noble mysterious" }, { "I kept a place by the fire for you." },
        { "I be glad to see you breathing.", nil, "mort" }, { "The bones said you'd return." },
    },
    toast = {
        { "To the Darkspear!" }, { "To the loa, and to us!" }, { "Drink up, mon.", nil, "noble mysterious" }, { "To the islands we left behind." }, { "May the spirits never go thirsty." },
        { "To them that walk with the loa now." },
    },
    battle = {
        { "Let the loa watch this!" }, { "For the Darkspear!" }, { "They be in for some bad voodoo." }, { "Time to make some trouble.", nil, "noble" }, { "The spirits be hungry today." },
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
    { "greets {cible} with a respectful nod", nil, nil, "tete" },
    { "bows to {cible}", nil, "monte", "corps" },
    { "lays a hand over [his|her] heart in greeting to {cible}", nil, nil, "main" },
    { "offers {cible} a courteous greeting", nil, nil, "voix" },
    { "bows slightly before {cible}", nil, "monte", "corps" },
    { "halts at a polite distance from {cible}", nil, "monte ami", "corps", weak = true },
    { "favors {cible} with a kindly look", nil, "aguerri", "yeux mine" },
    { "raises an open hand to {cible} in peace", "inconnu", nil, "main" },
    { "turns to face {cible}", nil, nil, "corps", weak = true },
    { "steps forward to meet {cible}", nil, "monte comptoir", "corps", weak = true },
    { "salutes {cible} respectfully", nil, nil, "mine main" },
    { "makes way for {cible}", nil, "monte present pnj auberge ami", "corps" },
    { "lowers the point of [his|her] weapon before {cible}", nil, "present pnj auberge ville", "main" },
    { "clasps {cible}'s forearm", "connu", "monte", "main contact" },
    { "rests a hand on {cible}'s shoulder", "ami", "monte trophaut", "main contact", w = 2 },
    { "rises from the table as {cible} draws near", "auberge", "pnj monte", "corps chope", w = 2 },
    { "invites {cible} to sit with a gesture", "auberge", "pnj monte", "main chope", w = 2 },
    { "salutes {cible} from the saddle", "monte", nil, "corps main", w = 3 },
    { "draws off a glove and offers [his|her] hand to {cible}", "present", "monte", "main contact" },
    { "presents [himself|herself] before {cible}", "present", "monte", "corps", weak = true },
    { "returns {cible}'s salute in proper form", "garde", nil, "main", w = 3 },
    { "waits for {cible} to look up from the work at hand", "comptoir", "monte", "yeux", w = 2 },
}
P.noble.manners = {
    { "without haste", nil, nil, "mine", after = "corps" }, { "with a solemn air", nil, "ami", "mine" }, { "with some reserve", "inconnu", nil, "mine" },
    { "holding {his|her} gaze", nil, "pnj", "yeux" }, { "standing tall", nil, "monte", "corps" },
    { "with a quiet smile", "connu", nil, "mine" }, { "making no secret of [his|her] pleasure", "ami", nil, "mine", w = 2 },
    { "drawing [his|her] cloak closer against the cold", "froid", "moimort", "main froid", w = 2 }, { "dabbing discreetly at [his|her] brow", "chaud", "moimort", "chaud main", w = 2 },
    { "hiding [his|her] weariness", "soir", "moimort", "mine" }, { "and speaks low so as to wake no one", "nuit auberge", nil, "voix", w = 2, voiced = true, quiet = true },
    { "setting down [his|her] cup", "auberge", nil, "main chope", w = 2 }, { "brushing a smear of soot from [his|her] sleeve", "forge", nil, "main metier", w = 2 },
    { "and says in a measured voice", nil, nil, "voix", voiced = true }, { "and asks courteously", nil, nil, "voix", voiced = true, asks = true },
    { "patting [his|her] mount's neck", "monte", nil, "main", w = 2 },
    { "bending a little to see {him|her} better", "petit", "moipetit pnj monte", "tete corps", w = 2 },
}
P.noble.speech = {
    { "{salutation} to you.", nil, "present" }, { "{salutation}. I hope I am not disturbing you." }, { "May your road be gentle.", "dehors", "pnj" },
    { "May I be of service?", "inconnu" }, { "You seem to be seeking your way.", "inconnu dehors" }, { "It is good to meet an honest face.", "inconnu" },
    { "Our paths cross once more.", "connu" }, { "There you are. How do you fare?", "connu" }, { "I had kept a fond memory of you.", "connu" },
    { "Your absence has been felt.", "ami", nil, nil, w = 2 }, { "I am glad to find you alive.", "ami", "mort", nil, w = 2 },
    { "The day promises to be a long one.", "matin" }, { "The hour is late. Take some rest.", "nuit", "pnj" }, { "Evening has fallen quickly.", "soir" },
    { "Beware the cold, it forgives no one.", "froid", "pnj", "froid", w = 2 }, { "Spare your water under this sun.", "chaud jour", "pnj", "chaud", w = 2 },
    { "This land is cursed. Stay on your guard.", "sombre", nil, nil, w = 3 }, { "Will you share my table?", "auberge", "pnj", "chope", w = 2 },
    { "This city never sleeps.", "ville nuit" }, { "Your armor could use a touch of the hammer. Come and see me.", "forge maille", "pnj", "metier", w = 2 },
    { "I have always admired the work of the dwarves.", "nain", "moinain pnj", nil, w = 2 }, { "May our ancestors watch over you.", "nain moinain", nil, nil, w = 3 },
    { "Your people have built marvels.", "gnome", "moignome pnj", nil, w = 2 }, { "May the moon light your steps.", "elfe", nil, nil, w = 2 },
    { "Humans have the courage of those whose years are few.", "humain", "moihumain pnj" }, { "The honor of the orcs needs no proving.", "orc", "moiorc pnj", nil, w = 2 },
    { "May your loa look kindly on you.", "troll", "moitroll", nil, w = 2 }, { "Your calm is a lesson to us all.", "tauren", "moitauren pnj", nil, w = 2 },
    { "Death has not robbed you of your manners.", "mort", "moimort pnj", nil, w = 2 }, { "Your eyes have seen the world from higher than ours.", "eolide", "moieolide pnj", nil, w = 2 },
    { "Your arm will be precious, should trouble come.", "guerrier", nil, nil, w = 2 },
    { "The Light keep you, brother.", "paladin homme moipaladin", nil, nil, w = 3 }, { "The Light keep you, sister.", "paladin femme moipaladin", nil, nil, w = 3 },
    { "Your prayers are worth many blades.", "pretre", nil, nil, w = 3 }, { "Use your learning wisely.", "mage", nil, nil, w = 2 },
    { "I do not judge your art, but I do watch it.", "demoniste", nil, nil, w = 3 }, { "Your companion is a fine sight.", "chasseur", nil, nil, w = 2 },
    { "Discretion is a virtue, they say.", "voleur", nil, nil, w = 2 }, { "The wild has found a guardian in you.", "druide", nil, nil, w = 2 },
    { "Everyone begins somewhere. Hold fast.", "jeune", "pnj", nil, w = 2 }, { "Your reputation precedes you.", "aguerri inconnu", nil, nil, w = 2 },
    { "We serve the same banner.", "guilde", nil, nil, w = 2 },
    { "Yours is a welcoming house.", "aubergiste", nil, nil, w = 4 }, { "Might you have a room for tonight?", "aubergiste", "matin", nil, w = 3 },
    { "That is remarkable work.", "forgeron", nil, nil, w = 3 }, { "Your wares are well spoken of.", "marchand", nil, nil, w = 4 },
    { "Thank you for watching over us.", "garde", nil, nil, w = 4 }, { "Your animals are well cared for.", "ecurie", nil, nil, w = 4 },
    { "I have come to learn, if you will have me.", "maitre", nil, nil, w = 4 }, { "I admire your patience. I have not half of it.", "pecheur", nil, nil, w = 3 },
    { "My savings are in good hands.", "banquier", nil, nil, w = 4 }, { "The welcome is always warm with you.", "pnj bienvu", nil, nil, w = 2 },
    { "What a happy meeting.", nil, "pnj" }, { "May I walk a few steps with you?", "dehors", "pnj monte" }, { "My humble greetings." }, { "Your company honors me.", nil, "pnj" },
    { "I trust the day is treating you well.", "jour" }, { "I had heard good things of this house. Now I see why.", "auberge", "connu" },
    { "Let us talk a while, if you will." }, { "Fortune is sometimes kind.", nil, "pnj" },
    { "How is the road hereabouts?", "dehors" }, { "I would be grateful for your counsel.", "pnj" }, { "Forgive my intrusion.", "pnj" }, { "Grant me a moment, I pray you.", "pnj" },
    { "I was advised to seek you out.", "pnj", "bienvu" }, { "I shall not take much of your time.", "pnj" },
    { "I am {moi}. Whom do I have the honor of addressing?", "present" }, { "Allow me to introduce myself. I am {moi}.", "present" }, { "{moi}, at your service.", "present" },
    { "I am called {moi}. You have nothing to fear from me.", "present", "aguerri" }, { "My name is {moi}. Should you need aid, you have only to ask.", "present" },
    { "{moi}. My hammer is at your disposal.", "present forge", nil, "metier", w = 2 }, { "I am {moi}. Will you do me the pleasure of sitting?", "present auberge", nil, "chope", w = 2 },
    { "{moi}, servant of the Light.", "present moipaladin", nil, nil, w = 2 },
    { "I am {moi}. It is a pleasure to make your acquaintance.", "present" }, { "{moi} is my name. And yours?", "present" },
    { "{moi}. I am truly honored to meet you.", "present" }, { "I am {moi}. I hope we shall be friends.", "present" }, { "They call me {moi}. May I know your name?", "present" },
}

---------------------------------------------------------------- Noble: the other gestures
P.noble.gestures = {
friend = {
acts = {
    { "welcomes {cible} warmly", nil, nil, "mine" }, { "lays a hand on {cible}'s shoulder", nil, "monte trophaut", "main contact", weak = true },
    { "steps toward {cible} with both hands outstretched", nil, "monte", "corps main" }, { "clasps {cible}'s hand and holds it long", nil, "monte", "main contact" },
    { "bows to {cible} with open joy", nil, "monte", "corps mine" }, { "rises to welcome {cible}", "auberge", "monte", "corps", w = 2 },
    { "embraces {cible}", nil, "monte trophaut", "main contact" }, { "greets {cible} as one greets kin", nil, nil, "mine" },
    { "dismounts to welcome {cible}", "monte", nil, "corps", w = 2 },
},
manners = {
    { "making no secret of [his|her] delight", nil, nil, "mine" }, { "with quiet feeling", nil, nil, "mine" }, { "bowing [his|her] head", nil, nil, "tete corps" },
    { "heedless of etiquette", nil, nil, "mine", after = "contact" },
},
speech = {
    { "It gladdens me to see you." }, { "The days were long without you." }, { "Here is a face I hoped to see again." }, { "I have missed you, I confess." },
    { "I hope the road has been merciful to you." }, { "I still owe you a long conversation." }, { "How do those dear to you fare?" }, { "You were in my thoughts more than once." },
    { "Nothing could have pleased me more." }, { "Sit, I beg you.", "auberge", "monte", nil, w = 2 }, { "Your prayers must have watched over me.", "pretre", nil, nil, w = 2 },
    { "The Light brings us together once more.", "paladin moipaladin", nil, nil, w = 3 }, { "Your faithful companion is well, I see.", "chasseur", nil, nil, w = 2 },
    { "You have grown in bearing since last we met.", "jeune", nil, nil, w = 2 }, { "I am the richer for seeing you again." }, { "Come, tell me all that has passed." },
    { "My heart is lighter for this." }, { "You are as welcome as the spring." }, { "May we not be parted so long again." }, { "Old friends are a rare treasure." },
    { "I had not dared hope for this today." }, { "You look well. That is good to see." },
} },
toast = {
acts = {
    { "raises [his|her] cup in {cible}'s honor", nil, nil, "main chope" }, { "tilts [his|her] glass toward {cible}", nil, nil, "main chope" },
    { "pours {cible} a drink before lifting [his|her] own", "auberge", "monte", "main chope", w = 2 }, { "touches cups with {cible}", nil, "monte", "main chope" },
    { "lifts [his|her] cup high to {cible}", nil, nil, "main chope" }, { "drinks to {cible}'s health", nil, nil, "main chope voix", mute = true },
    { "rises with [his|her] cup to salute {cible}", nil, "monte", "main chope corps" },
},
manners = {
    { "with a gracious smile", nil, nil, "mine" }, { "with great solemnity", nil, nil, "mine" }, { "meeting {his|her} eyes", nil, nil, "yeux" }, { "without spilling a drop", nil, nil, "corps" },
},
speech = {
    { "To your health." }, { "To those we have lost." }, { "May your house prosper." }, { "To absent friends, and present ones." }, { "To honor, and to those who keep it." },
    { "To the roads that brought us here." }, { "May peace find you." }, { "To your kin, wherever they may be." }, { "To better days." }, { "Long life and clear skies to you.", nil, "mort" },
    { "To courage, which is never wasted." }, { "May this be the least of your joys." }, { "To the Light that guides us.", "paladin moipaladin", nil, nil, w = 3 },
    { "To Elune, who watches the night.", "elfe moielfe", nil, nil, w = 2 }, { "To your forefathers and their halls.", "nain", nil, nil, w = 2 },
    { "Let this warm us both.", "froid", nil, "froid", w = 2 }, { "To cool shade and sweet water.", "chaud", nil, "chaud", w = 2 }, { "To the colors we share.", "guilde", nil, nil, w = 2 },
    { "To the night, and a safe waking.", "nuit" }, { "To our host and this good house.", "auberge" }, { "May we drink together many times more." }, { "To friendship, old or new." },
} },
battle = {
acts = {
    { "draws [his|her] weapon and salutes {cible}", nil, "monte", "main" }, { "takes [his|her] place at {cible}'s side", nil, nil, "corps", weak = true },
    { "lays a hand on {cible}'s arm", nil, "monte trophaut", "main contact", weak = true }, { "exchanges a solemn nod with {cible}", nil, nil, "tete" },
    { "raises [his|her] weapon to {cible} in pledge", nil, nil, "main" }, { "steps forward to shield {cible}", nil, "monte aguerri", "corps" },
    { "looks {cible} steadily in the eye", nil, nil, "yeux", weak = true }, { "makes a warding sign over {cible}", nil, "monte trophaut", "main mine" },
},
manners = {
    { "with a steady gaze", nil, nil, "yeux" }, { "without a tremor", nil, nil, "mine" }, { "settling [his|her] armor", nil, nil, "main corps" },
    { "drawing a long breath", nil, "moimort", "voix corps" }, { "with a grave face", nil, nil, "mine" },
},
speech = {
    { "Stand fast. I am with you." }, { "Whatever comes, we meet it together." }, { "Courage. We have cause enough." }, { "Stay close to me.", nil, "aguerri" },
    { "Fight well, and come back." }, { "I trust my back to you." }, { "Let them find us ready." }, { "Honor guide your arm." }, { "Hold, and do not waver." },
    { "May fortune favor us." }, { "Together we shall prevail." }, { "The Light protect you.", "paladin moipaladin", nil, nil, w = 3 }, { "Elune watch over us.", "moielfe", nil, nil, w = 2 },
    { "Lend us your healing, should we falter.", "soigneur", nil, nil, w = 2 }, { "Your spells and my steel, then.", "mage", nil, nil, w = 2 }, { "Lead, and I shall follow.", "aguerri", nil, nil, w = 2 },
    { "Stay behind me and watch closely.", "jeune", nil, nil, w = 2 }, { "Let your companion guard our flank.", "chasseur", nil, nil, w = 2 }, { "Strike from the shadows. I will hold their eyes.", "voleur", nil, nil, w = 2 },
    { "Do not let them divide us." }, { "What we defend is worth the cost." }, { "Be swift, and be careful." }, { "Mine is the first blow, if you permit." },
    { "We do not yield today." },
} },
victory = {
acts = {
    { "salutes {cible} with [his|her] weapon", nil, nil, "main" }, { "bows [his|her] head to {cible}", nil, nil, "tete" },
    { "clasps {cible}'s forearm", nil, "monte", "main contact" }, { "sheathes [his|her] weapon and turns to {cible}", nil, nil, "main", weak = true },
    { "catches [his|her] breath at {cible}'s side", nil, "moimort", "corps", weak = true }, { "bows to {cible} in tribute", nil, "monte", "corps" },
    { "looks over at {cible}", nil, nil, "yeux", weak = true }, { "lays a hand over [his|her] heart before {cible}", nil, nil, "main", weak = true },
},
manners = {
    { "with a weary smile", nil, nil, "mine" }, { "with evident relief", nil, nil, "mine" }, { "wiping [his|her] brow", nil, "moimort", "main" }, { "with a solemn air", nil, nil, "mine" },
},
speech = {
    { "Well fought." }, { "It was an honor to stand beside you." }, { "Are you unharmed?" }, { "We may be proud of this day." }, { "My thanks for your courage." },
    { "You did not waver." }, { "Catch your breath. You have earned it.", nil, "mort" }, { "It is over, for now." }, { "Spare a thought for the fallen." }, { "A hard fight, honorably won." },
    { "I could not have wished for a better companion." }, { "Your skill does you great credit." }, { "The Light was with us.", "paladin moipaladin", nil, nil, w = 3 },
    { "Elune smiled on us.", "moielfe", nil, nil, w = 2 }, { "Your healing kept us standing.", "soigneur", nil, nil, w = 2 }, { "Your blade was never idle.", "guerrier", nil, nil, w = 2 },
    { "You acquitted yourself nobly.", "jeune", nil, nil, w = 2 }, { "I have learned much from watching you.", "aguerri", nil, nil, w = 2 }, { "Your companion fought bravely.", "chasseur", nil, nil, w = 2 },
    { "Your sorcery served us well.", "mage", nil, nil, w = 2 }, { "Let us not boast. Let us be thankful." }, { "This deed will be remembered." },
    { "Rest now. I shall keep watch." },
} },
thanks = {
acts = {
    { "thanks {cible} with a bow of the head", nil, nil, "tete" }, { "lays a hand on [his|her] heart before {cible}", nil, nil, "main", weak = true },
    { "gravely takes {cible}'s hand", nil, "monte", "main contact mine", weak = true }, { "bows deeply before {cible}", nil, "monte", "corps", weak = true },
    { "bows to {cible} in gratitude", nil, "monte", "corps" }, { "thanks {cible} with real warmth", nil, nil, "mine" },
    { "thanks {cible} most courteously", nil, nil, "mine" },
},
manners = {
    { "meeting {his|her} eyes", nil, nil, "yeux" }, { "with plain sincerity", nil, nil, "mine" }, { "and says, weighing each word", nil, nil, "voix mine", voiced = true }, { "smiling", nil, nil, "mine" },
},
speech = {
    { "I am in your debt." }, { "I shall not forget this." }, { "You have all my gratitude." }, { "It is more than I had hoped for. Thank you." }, { "Your kindness does you honor." }, { "A thousand thanks to you." },
    { "If ever I may repay you, only say so. Thank you." }, { "Thank you. Few would have done as much.", nil, "pnj" }, { "You have my word and my friendship. Thank you.", nil, "pnj" }, { "I thank you from my heart." },
    { "Thank you. It will not go unrepaid." }, { "You have been most generous. Thank you." }, { "Accept my sincere thanks." }, { "The Light bless you for it.", "paladin moipaladin", nil, nil, w = 3 },
    { "Elune bless you for this.", "moielfe", nil, nil, w = 2 }, { "Thank you. Your hospitality is a blessing.", "aubergiste", nil, nil, w = 4 }, { "Thank you. Your craft is beyond reproach.", "forgeron", nil, nil, w = 4 },
    { "Thank you for your honest dealing.", "marchand", nil, nil, w = 4 }, { "Thank you for your vigilance.", "garde", nil, nil, w = 4 }, { "Thank you for your care of the animals.", "ecurie", nil, nil, w = 4 },
    { "Thank you for your teaching.", "maitre", nil, nil, w = 4 }, { "You look after what is mine. I thank you.", "banquier", nil, nil, w = 4 }, { "Thank you. May your nets be full.", "pecheur", nil, nil, w = 4 },
    { "Thank you. You are a true friend.", "ami" }, { "My gratitude goes with you." },
} },
farewell = {
acts = {
    { "takes courteous leave of {cible}", nil, nil, "mine" }, { "bows to {cible} and withdraws", nil, "monte", "corps depart", mute = true },
    { "salutes {cible} one last time", nil, nil, "main" }, { "lays a hand on [his|her] heart in parting from {cible}", nil, nil, "main" },
    { "inclines [his|her] head in farewell to {cible}", nil, nil, "tete" }, { "clasps {cible}'s forearm in parting", nil, "monte pnj", "main contact" },
    { "rises and bids {cible} farewell", "auberge", "monte", "corps", w = 2 }, { "gathers the reins and salutes {cible}", "monte", nil, "corps main", w = 3 },
},
manners = {
    { "with some regret", nil, nil, "mine" }, { "adjusting [his|her] cloak", nil, nil, "main corps" }, { "without haste", nil, nil, "corps mine" }, { "with a last smile", nil, nil, "mine" },
},
speech = {
    { "Farewell." }, { "May the road be kind to you." }, { "Here our roads part. Fare you well." }, { "Until we meet again." }, { "Take care of yourself." },
    { "May your steps be sure." }, { "I hope to see you soon. Farewell." }, { "I must take my leave." }, { "Go in peace." }, { "May fortune walk with you." },
    { "Rest well. Good night.", "nuit" }, { "Have a fair evening. Farewell.", "soir" }, { "Keep warm on your way. Farewell.", "froid", "pnj", "froid", w = 2 }, { "Tread with care in these lands. Farewell.", "sombre", "pnj", nil, w = 3 },
    { "The Light go with you.", "paladin moipaladin", nil, nil, w = 3 }, { "Elune be with you.", "moielfe", nil, nil, w = 2 }, { "May the Earth Mother watch over you.", "tauren", nil, nil, w = 2 },
    { "May your forge never cool. Farewell.", "forgeron", nil, nil, w = 4 }, { "May your house stay full and merry. Farewell.", "aubergiste", nil, nil, w = 4 }, { "May your watch be a quiet one.", "garde", nil, nil, w = 4 },
    { "May your trade prosper. Farewell.", "marchand", nil, nil, w = 4 }, { "I shall put your lessons to use. Farewell.", "maitre", nil, nil, w = 4 },
    { "Until our banners meet again.", "guilde", nil, nil, w = 2 }, { "It has been a pleasure. Farewell." }, { "Do not be a stranger. Farewell.", nil, "pnj" },
} },
}

---------------------------------------------------------------- Mysterious: greetings, introductions, townsfolk
P.mysterious.acts = {
    { "makes a discreet sign to {cible}", nil, nil, "main" }, { "greets {cible} with no more than a look", nil, nil, "yeux mine", mute = true },
    { "barely inclines [his|her] head to {cible}", nil, nil, "tete" }, { "watches {cible} for a long moment", nil, "pnj", "yeux", weak = true },
    { "goes still a few paces from {cible}", nil, "monte", "corps", weak = true }, { "appears without a sound beside {cible}", nil, "monte auberge pnj", "corps", weak = true },
    { "sketches a salute to {cible}", nil, nil, "main" }, { "touches the edge of [his|her] hood as [he|she] passes {cible}", nil, nil, "main" },
    { "slowly turns [his|her] eyes to {cible}", nil, nil, "yeux" }, { "murmurs a greeting to {cible}", nil, nil, "voix", mute = true },
    { "circles {cible} without taking [his|her] eyes off {him|her}", "inconnu", "monte auberge", "corps yeux" }, { "salutes {cible} from a distance", nil, "pnj present", "corps main" },
    { "leans in toward {cible}", nil, "monte", "corps contact", weak = true },
    { "slips to {cible}'s side", "connu", "monte", "corps", weak = true }, { "briefly presses {cible}'s hand", "ami", "monte", "main contact", w = 2 },
    { "waves {cible} toward an empty chair", "auberge", "pnj monte", "main chope", w = 2 }, { "slides a cup toward {cible}", "auberge", "pnj monte", "main chope", w = 2 },
    { "brings [his|her] mount across {cible}'s path", "monte", "pnj", "corps", weak = true, w = 2 }, { "lets {cible} speak first", "comptoir", nil, "voix", mute = true, w = 2 },
    { "gives {cible} a sign so slight it is nearly missed", "garde", nil, "main", w = 2 }, { "pushes back [his|her] hood before {cible}", "present", nil, "main mine" },
    { "turns at last to {cible}", "present", nil, "voix", weak = true },
}
P.mysterious.manners = {
    { "without a word", nil, nil, "voix", mute = true }, { "betraying nothing", nil, nil, "mine" }, { "with an unreadable smile", nil, nil, "mine" },
    { "keeping to the shadows", nil, "jour monte", "corps" }, { "with a glance over [his|her] shoulder", nil, nil, "yeux" },
    { "and whispers", nil, nil, "voix", voiced = true, quiet = true }, { "and murmurs", nil, nil, "voix", voiced = true, quiet = true }, { "and says very low", nil, nil, "voix", voiced = true, quiet = true },
    { "counting the exits", "auberge", nil, "yeux", w = 2 }, { "turning a coin over between [his|her] fingers", nil, nil, "main" },
    { "seeming not to feel the cold", "froid", nil, "froid mine", w = 2 }, { "cool as ever", "chaud", nil, "chaud mine", w = 2 },
    { "melting back into the crowd", "ville", "monte comptoir present", "corps", mute = true }, { "lifting [his|her] eyes to the stars", "nuit dehors", nil, "yeux", w = 2 },
    { "crushing a sprig of herb between [his|her] fingers", "herbes", nil, "main metier", w = 2 },
    { "like someone with a secret to share", "ami", nil, "mine", w = 2 },
}
P.mysterious.speech = {
    { "{salutation}. Keep your voice down." }, { "I have been expecting you.", nil, "present pnj" }, { "You are not here by chance.", "inconnu" }, { "We are being watched. Smile.", nil, "comptoir" },
    { "I have heard of you.", "inconnu" }, { "Your steps are louder than you think.", "inconnu dehors" }, { "You again. Fate is insistent.", "connu" },
    { "I knew we would meet again.", "connu" }, { "You have changed since last time.", "connu" },
    { "With you, I lower my guard. A little.", "ami", nil, nil, w = 2 }, { "I have not forgotten what we both know.", "ami", nil, nil, w = 2 },
    { "Dawn does a poor job of hiding what the night has done.", "matin" }, { "The night has ears.", "nuit", nil, nil, w = 2 }, { "The shadows grow long.", "soir", "auberge ville" },
    { "The cold swallows every track. How convenient.", "froid", nil, "froid", w = 2 }, { "The dead lie quiet in this land.", "chaud", nil, "chaud", w = 2 }, { "The dead are talking here. Listen.", "sombre", nil, nil, w = 3 },
    { "Do not look behind you.", "dehors", "present pnj" }, { "One learns so much at an inn.", "auberge", nil, nil, w = 2 }, { "A crowd is the finest hiding place.", "ville", "comptoir" },
    { "Stone remembers. You know that better than I.", "nain", "moinain", nil, w = 2 }, { "Our fathers sealed doors that must not be opened.", "nain moinain", nil, nil, w = 2 },
    { "Your clockwork will betray you one day.", "gnome", nil, nil, w = 2 }, { "You have watched forests grow. I have watched secrets.", "elfe", "moielfe", nil, w = 2 },
    { "Humans forget quickly. I do not.", "humain", "moihumain pnj", nil, w = 2 }, { "Your anger speaks before you do.", "orc", "pnj", nil, w = 2 },
    { "Your loa whisper loudly today.", "troll", "moitroll pnj", nil, w = 2 }, { "You walk heavy, and yet you miss nothing.", "tauren", "moitauren pnj", nil, w = 2 },
    { "You have seen the other side. We should talk.", "mort", "moimort pnj", nil, w = 2 }, { "The wind brought me word of you.", "eolide", "moieolide pnj", nil, w = 2 },
    { "You are not one to flee. I can tell.", "guerrier", nil, nil, w = 2 }, { "Does your faith tell you everything?", "pretre", nil, nil, w = 3 },
    { "The arcane leaves marks on those who handle it.", "mage", nil, nil, w = 3 }, { "Your shadow has a shadow of its own.", "demoniste", nil, nil, w = 3 },
    { "We are of one trade, I believe.", "voleur inconnu", nil, nil, w = 2 }, { "Your beast has noticed me.", "chasseur", nil, nil, w = 3 },
    { "I saw a great bird last night. Was it you?", "druide", "monte", nil, w = 3 }, { "The Light sees much. Not all.", "paladin", "moipaladin", nil, w = 2 },
    { "Mend, but remember what you have seen.", "soigneur connu", nil, nil, w = 2 }, { "You are young, to carry such a gaze.", "jeune", nil, nil, w = 2 },
    { "You know things you do not say.", "aguerri", nil, nil, w = 2 }, { "Among our own, we may speak. A little.", "guilde", nil, nil, w = 2 },
    { "You hear everything. What have you heard?", "aubergiste", nil, nil, w = 4 }, { "A good blade tells no tales. Are yours good?", "forgeron", nil, nil, w = 4 },
    { "Do you have anything you do not put on display?", "marchand", nil, nil, w = 4 }, { "Who has passed this way tonight?", "garde nuit", nil, nil, w = 4 },
    { "Keep your eyes open. I have my reasons.", "garde", nil, nil, w = 3 }, { "Your beasts are restless. Why, I wonder?", "ecurie", nil, nil, w = 4 },
    { "Teach me what is not in the books.", "maitre", nil, nil, w = 4 }, { "The water hides many things.", "pecheur", nil, nil, w = 4 },
    { "No one has asked after my coffers, I trust?", "banquier", nil, nil, w = 4 },
    { "The road brought me to you, and not by chance.", "pnj" }, { "Ask me nothing, and I shall ask little.", "pnj" }, { "Speak low. These walls have friends.", "pnj ville" },
    { "I am told you can be trusted.", "pnj", "bienvu" }, { "A familiar face. That is worth something.", "pnj bienvu", nil, nil, w = 2 },
    { "There is something you have not told me.", "connu" }, { "Do not ask where I have been.", "ami", nil, nil, w = 2 },
    { "Interesting.", "inconnu" }, { "We should speak, you and I.", nil, "pnj" }, { "Some meetings are written.", nil, "pnj" }, { "You noticed me. That is rare.", "inconnu", "monte" },
    { "Nothing is ever lost. Only hidden." }, { "You look like someone with a question." }, { "Walk a little way with me.", "dehors", "monte pnj" }, { "Sit. Your back to the wall.", "auberge", "pnj", "chope", w = 2 },
    { "What did you come looking for, truly?", nil, "pnj" }, { "The road told me someone was coming.", "dehors", "pnj" }, { "A quiet hour. Enjoy it." }, { "Are you quite sure all is well?" },
    -- Introductions
    { "{moi}. Forget it, if you can.", "present" }, { "Call me {moi}. It will do for today.", "present" }, { "{moi}. Keep that to yourself.", "present" },
    { "I am {moi}. The rest will come in time.", "present" }, { "They call me {moi}. Some call me worse.", "present" }, { "{moi}. And you are not quite a stranger to me.", "present" },
    { "My name is {moi}. That is one secret given.", "present" }, { "{moi}. You have my name. Yours can wait.", "present" }, { "{moi}, a passer-by who listens.", "present" },
    { "{moi}. In some places, the name opens doors.", "present", "jeune" }, { "I am {moi}. Sit, and speak softly.", "present auberge", nil, "chope", w = 2 },
    { "{moi}. I work metal, and never say what it is for.", "present forge", nil, "metier", w = 2 },
}

---------------------------------------------------------------- Mysterious: the other gestures
P.mysterious.gestures = {
friend = {
acts = {
    { "allows {cible} a rare smile", nil, nil, "mine" }, { "lays two fingers on {cible}'s wrist", nil, "monte", "main contact", weak = true },
    { "draws near {cible} without a sound", nil, "monte", "corps", weak = true }, { "gives {cible} a knowing look", nil, nil, "yeux" },
    { "briefly grips {cible}'s shoulder", nil, "monte trophaut", "main contact" }, { "makes room at [his|her] side for {cible}", nil, "monte", "corps main" },
    { "bows [his|her] head to {cible} as to an old comrade", nil, nil, "tete" }, { "slows [his|her] mount to ride alongside {cible}", "monte", nil, "corps", weak = true, w = 2 },
},
manners = {
    { "with something close to warmth", nil, nil, "mine" }, { "without seeming surprised", nil, nil, "mine yeux" }, { "lowering [his|her] hood", nil, nil, "main" }, { "with a glance about", nil, nil, "yeux" },
},
speech = {
    { "I knew you would come back." }, { "There you are. The waiting is over." }, { "Much has changed since we last spoke." }, { "You were missed. Do not repeat that." },
    { "I have kept something for you to hear." }, { "Your silence was beginning to trouble me." }, { "The road returns what it borrows." }, { "Still among the living. Good.", nil, "mort" },
    { "Some faces one does not forget." }, { "Sit close. I have news.", "auberge", "monte", nil, w = 2 }, { "We have threads to tie, you and I." },
    { "I asked the shadows after you. They were vague." }, { "Fewer eyes on us than last time. Good." }, { "You wear the look of someone with stories." }, { "I never doubted you would turn up. Hardly ever." },
    { "Your beast knew me before you did.", "chasseur", nil, nil, w = 2 }, { "Your cards are still hidden, I hope.", "voleur", nil, nil, w = 2 }, { "Your demons have not claimed you yet.", "demoniste", nil, nil, w = 2 },
    { "The clan speaks of you, in whispers.", "nain moinain", nil, nil, w = 2 }, { "One friend is worth a hundred informants." },
} },
toast = {
acts = {
    { "raises [his|her] glass and holds {cible}'s eye", nil, nil, "main chope yeux" }, { "touches the rim of [his|her] cup to {cible}'s", nil, "monte", "main chope" },
    { "turns [his|her] cup once before lifting it to {cible}", nil, nil, "main chope" }, { "slides a full cup across to {cible}", "auberge", "monte", "main chope", w = 2 },
    { "tilts [his|her] flask toward {cible}", nil, "auberge", "main chope" }, { "drinks to {cible} in silence", nil, nil, "main chope voix", mute = true },
    { "lifts [his|her] cup an inch in {cible}'s direction", nil, nil, "main chope" },
},
manners = {
    { "with a thin smile", nil, nil, "mine" }, { "watching {him|her} all the while", nil, nil, "yeux" }, { "with a glance at the door", "auberge", nil, "yeux" }, { "without haste", nil, nil, "corps mine" },
},
speech = {
    { "To absent friends." }, { "To what goes unsaid." }, { "To the secrets we take with us." }, { "To those who are listening." }, { "May your enemies sleep poorly." },
    { "To the next meeting, wherever it finds us." }, { "To patience." }, { "Drink. It is not poisoned. This time." }, { "To debts, paid and unpaid." }, { "To the roads no map shows." },
    { "To the night, which keeps our confidences.", "nuit", nil, nil, w = 2 }, { "To the shadows, old friends of mine." }, { "Say nothing. Just drink." }, { "To names we do not speak." },
    { "To luck, who owes us both." }, { "Against the cold, and other things.", "froid", nil, "froid", w = 2 }, { "To a drop of coolness in this furnace.", "chaud", nil, "chaud", w = 2 },
    { "To the stone, and what sleeps under it.", "nain", nil, nil, w = 2 }, { "To the wolf at the door. May it pass.", "sombre" }, { "To what we both pretend not to know." },
} },
battle = {
acts = {
    { "gives {cible} a single nod", nil, nil, "tete" }, { "draws [his|her] blade without a sound beside {cible}", nil, "monte", "main" },
    { "holds up a hand to {cible} for silence", nil, nil, "main" }, { "exchanges a long look with {cible}", nil, nil, "yeux" },
    { "slips into position behind {cible}", nil, "monte", "corps", weak = true }, { "points out the danger to {cible}", nil, nil, "main" },
    { "traces a sign in the air toward {cible}", nil, nil, "main" }, { "shares a thin smile with {cible}", nil, nil, "mine" },
},
manners = {
    { "drawing [his|her] hood low", nil, nil, "main" }, { "without a flicker of fear", nil, nil, "mine" }, { "with [his|her] eyes on the way ahead", nil, nil, "yeux" }, { "settling into a crouch", nil, "monte", "corps" },
},
speech = {
    { "They have not seen us." }, { "Strike when I move." }, { "Quietly. Then all at once." }, { "Trust nothing that falls too easily." }, { "I have seen how this goes. Mostly." },
    { "Stay where I can find you." }, { "Let them come to us." }, { "One of us knows what to do. Stay close." }, { "Fear is useful. Keep a little." }, { "No heroics. Only results." },
    { "Breathe. Wait. Now.", nil, "mort" }, { "Their luck has run out." }, { "Watch the left. I have the right." }, { "You bring the fire, I bring the surprise.", "mage", nil, nil, w = 2 },
    { "Keep me breathing and you may have my secrets.", "soigneur", "moimort", nil, w = 2 }, { "Make noise. I prefer them looking at you.", "guerrier", nil, nil, w = 2 }, { "You know where to put the blade.", "voleur", nil, nil, w = 2 },
    { "Send your beast round behind them.", "chasseur", nil, nil, w = 2 }, { "Do as I do, and no more.", "jeune", nil, nil, w = 2 }, { "You lead. I shall see what you miss.", "aguerri", nil, nil, w = 2 },
    { "Whatever you hear, do not turn back." },
} },
victory = {
acts = {
    { "puts away [his|her] weapon with a glance at {cible}", nil, nil, "main yeux" }, { "gives {cible} the ghost of a smile", nil, nil, "mine" },
    { "looks {cible} over from head to foot", nil, nil, "yeux", weak = true }, { "nods slowly at {cible}", nil, nil, "tete" },
    { "cleans [his|her] blade while watching {cible}", nil, nil, "main", weak = true }, { "moves to {cible}'s side", nil, "monte", "corps", weak = true },
    { "salutes {cible} with two fingers", nil, nil, "main" }, { "surveys the field before turning to {cible}", nil, nil, "yeux corps", weak = true },
},
manners = {
    { "not even out of breath", nil, "moimort", "voix mine" }, { "with a satisfied look", nil, nil, "mine" }, { "and says in a low voice", nil, nil, "voix", voiced = true, quiet = true }, { "brushing off [his|her] cloak", nil, nil, "main" },
},
speech = {
    { "It is done." }, { "No witnesses but us.", nil, "moitauren" }, { "As I foresaw. Nearly." }, { "You hide your talents well." }, { "Let us not linger." },
    { "That could have gone another way." }, { "You saw nothing unusual? Good." }, { "They will tell no tales.", nil, "moitauren" }, { "Fortune looked our way." }, { "I shall remember how you fight." },
    { "Silence, now. It is well earned." }, { "We make a fair pair." }, { "Something tells me this was only the beginning." }, { "Check the shadows before you rest." }, { "You did not run. I took note." },
    { "Your arts are not to be trifled with.", "mage", nil, nil, w = 2 }, { "You held death at arm's length for us.", "soigneur", nil, nil, w = 2 }, { "Your demon enjoyed that too much.", "demoniste", nil, nil, w = 2 },
    { "Better than I expected of one so young.", "jeune", nil, nil, w = 2 }, { "Now I see why they speak of you.", "aguerri", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "bows [his|her] head to {cible}", nil, nil, "tete", weak = true }, { "murmurs [his|her] thanks to {cible}", nil, nil, "voix", mute = true },
    { "lays a hand on [his|her] chest before {cible}", nil, nil, "main", weak = true }, { "meets {cible}'s eyes and holds them", nil, nil, "yeux", weak = true },
    { "gives {cible} a slow nod of thanks", nil, nil, "tete" }, { "touches [his|her] hood to {cible} in thanks", nil, nil, "main" },
    { "thanks {cible} under [his|her] breath", nil, nil, "voix mine", mute = true }, { "presses {cible}'s hand in quiet thanks", nil, "monte", "main contact" },
},
manners = {
    { "with rare candor", nil, nil, "mine" }, { "with a half smile", nil, nil, "mine" }, { "and says after a long pause", nil, nil, "voix", voiced = true }, { "discreetly", nil, nil, "corps" },
},
speech = {
    { "I owe you. I seldom say so." }, { "One day I shall repay this." }, { "Thank you. I will remember who was there." }, { "A kindness. Those are scarce. Thank you." }, { "You have my thanks, and my silence." },
    { "Thank you. This is noted." }, { "I did not expect that. Thank you." }, { "Consider yourself owed." }, { "Thank you. When you need a shadow, call." }, { "My thanks. Ask no more than that." },
    { "You have earned a little of my trust. Thank you." }, { "That will not be forgotten. Thank you." }, { "Thank you. You have never seen me so grateful." }, { "Thank you. You are better than you pretend." }, { "I am obliged to you." },
    { "Thank you. Your discretion is worth as much as the rest.", "aubergiste", nil, nil, w = 4 }, { "Thank you. Sharp work, and no questions.", "forgeron", nil, nil, w = 4 }, { "Thank you. We never did business, you and I.", "marchand", nil, nil, w = 3 },
    { "Thank you for seeing what others miss.", "garde", nil, nil, w = 4 }, { "Thank you for the lesson, and for what lay behind it.", "maitre", nil, nil, w = 4 }, { "Thank you. Guard it as closely as ever.", "banquier", nil, nil, w = 4 },
    { "My thanks, friend. It stays between us.", "ami" },
} },
farewell = {
acts = {
    { "slips away with a last look at {cible}", nil, "monte", "corps yeux depart", mute = true }, { "pulls up [his|her] hood and nods to {cible}", nil, nil, "main tete" },
    { "takes a step back with a small bow to {cible}", nil, "monte", "corps", weak = true }, { "lifts two fingers to {cible} in parting", nil, nil, "main" },
    { "bows [his|her] head to {cible} in farewell", nil, nil, "tete" }, { "takes leave of {cible} with a single look", nil, nil, "yeux", mute = true },
    { "lays a coin on the table and nods to {cible}", "auberge", "pnj monte", "main", w = 2 }, { "turns [his|her] mount into the dusk after a sign to {cible}", "monte soir", nil, "corps main depart", mute = true, w = 2 },
    { "murmurs a parting word to {cible}", nil, nil, "voix", mute = true }, { "raises a hand to {cible} and steps away", nil, "monte", "main corps" },
},
manners = {
    { "without looking back", nil, nil, "yeux", mute = true, after = "depart" }, { "betraying nothing", nil, nil, "mine" }, { "with a last glance around", nil, nil, "yeux" },
},
speech = {
    { "We shall meet again." }, { "Until our roads cross again." }, { "I was never here. Farewell." }, { "Watch your back. Farewell." }, { "Go unseen.", nil, "moitauren pnj" },
    { "Farewell. I shall hear of you." }, { "Until next time. There is always a next time." }, { "May your secrets keep." }, { "Be careful whom you trust. Goodbye." }, { "I must go. Do not ask where." },
    { "Sleep lightly. Farewell.", "nuit", "pnj" }, { "The evening calls me elsewhere. Farewell.", "soir" }, { "Do not stay alone out here. Farewell.", "sombre", "pnj", nil, w = 3 },
    { "Farewell. The snow will cover my tracks.", "froid dehors", nil, "froid", w = 2 }, { "May your forge keep your counsel. Farewell.", "forgeron", nil, nil, w = 3 },
    { "If anyone asks, you have not seen me. Farewell.", "pnj" }, { "Keep your watch well. Goodbye.", "garde", nil, nil, w = 3 },
    { "Farewell. Think of what I said, and of what I did not." }, { "The shadows keep you. Farewell." }, { "Soon, perhaps. Farewell." }, { "Walk softly. Farewell." }, { "Our business is done. For now. Farewell." },
} },
}

---------------------------------------------------------------- Jovial: greetings, introductions, townsfolk
P.jovial.acts = {
    { "waves broadly at {cible}", nil, "comptoir", "main" }, { "greets {cible} brightly", nil, nil, "mine" }, { "lights up at the sight of {cible}", "connu", nil, "mine yeux" },
    { "waves [his|her] hand high over [his|her] head at {cible}", nil, "comptoir", "main" }, { "sweeps {cible} an outrageous bow", nil, "monte moiorc moitauren", "corps" }, { "bounces up to {cible}", nil, "monte auberge comptoir moitauren moiorc moimort", "corps" },
    { "strolls up to {cible}", nil, "monte", "corps", weak = true }, { "hails {cible} merrily", nil, nil, "voix", weak = true }, { "claps [his|her] hands at the sight of {cible}", nil, "moiorc moitauren", "main yeux" },
    { "welcomes {cible} with arms flung wide", "connu", "monte", "main" }, { "scoops {cible} into a hug", "ami", "monte trophaut", "main contact", w = 2 }, { "whistles to catch {cible}'s ear", nil, "pnj", "voix mine" },
    { "gives {cible} a wink", nil, nil, "yeux" }, { "treats {cible} to [his|her] very best smile", nil, nil, "mine" }, { "bounds over to {cible}", nil, "monte comptoir moitauren moimort moiorc", "corps", weak = true },
    { "raises [his|her] tankard sky-high to {cible}", "auberge", "pnj", "main chope", w = 2 }, { "scoots along the bench to make room for {cible}", "auberge", "pnj monte", "corps chope", w = 2 },
    { "makes [his|her] mount prance around {cible}", "monte dehors", "pnj", "corps", w = 3 }, { "catches {cible}'s hand and pumps it", "present", "monte", "main contact" }, { "thrusts an eager hand out to {cible}", "present", "monte", "main mine" },
    { "drums a little tune on {cible}'s counter", "comptoir", "monte", "main", w = 2 }, { "snaps to mock attention before {cible}", "garde", "monte", "corps", w = 3 },
}
P.jovial.manners = {
    { "with a wide grin", nil, nil, "mine" }, { "laughing", nil, nil, "voix mine" }, { "humming a tune", nil, nil, "voix", mute = true }, { "unable to keep still", nil, "monte auberge moitauren moimort", "corps mine" },
    { "nearly tripping over [his|her] own feet", nil, "monte auberge moitauren", "corps" }, { "and sings out", nil, "moitauren moimort", "voix", voiced = true }, { "and exclaims", nil, "moitauren moimort", "voix", voiced = true, loud = true },
    { "stretching like a cat", "matin", "monte moimort moinain", "main corps", w = 2 }, { "and whispers far too loudly", "nuit auberge", nil, "voix", w = 2, voiced = true },
    { "blowing on [his|her] frozen fingers", "froid", "moimort", "main froid voix", w = 2 }, { "fanning [himself|herself] with one hand", "chaud", "moimort", "main chaud", w = 2 }, { "slopping a little ale", "auberge", nil, "chope main", w = 2 },
    { "elbowing through the crowd", "ville", "monte comptoir", "corps main" }, { "wiping [his|her] sooty hands", "forge", nil, "main metier", w = 2 }, { "with [his|her] pickaxe still on [his|her] shoulder", "mine dehors", nil, "metier main" },
    { "brandishing [his|her] fishing pole", "peche dehors", nil, "metier main", w = 2 }, { "from high in the saddle", "monte", nil, "corps", w = 2 },
}
P.jovial.speech = {
    { "{salutation} to you!", nil, "present" }, { "{salutation}! What fair wind blows you in?", nil, "pnj" }, { "What a splendid meeting!", "inconnu", "moiorc moitauren" }, { "You look like good company!", "inconnu" }, { "A new face, at last!", "inconnu" },
    { "Well, look who it is!", "connu" }, { "Perfect timing, I was bored!", "connu" }, { "So, what's the news?", "connu" }, { "Oh, how I've missed you!", "ami", "moiorc", nil, w = 2 }, { "There you are at last! Tell me everything!", "ami", nil, nil, w = 2 },
    { "Up already? I thought I was the only one!", "matin", "pnj" }, { "The best stories start at night!", "nuit" }, { "Nearly suppertime, isn't it?", "soir", "auberge" },
    { "A fine day to stay under the blankets!", "froid", nil, "froid", w = 2 }, { "You could fry an egg on these stones!", "chaud jour", nil, "chaud", w = 2 }, { "Charming spot. A bit dead, maybe?", "sombre", "moiorc moitauren", nil, w = 3 },
    { "First round's on me!", "auberge", "pnj", "chope", w = 2 }, { "Lovely day for a stroll!", "dehors jour", "pnj sombre" }, { "A person could get lost in a city like this!", "ville" },
    { "A dwarf! The evening is saved!", "nain soir", "moinain pnj", nil, w = 3 }, { "We bearded folk understand each other!", "nain homme barbe", nil, nil, w = 3 }, { "Tell me nothing's about to explode!", "gnome", nil, nil, w = 3 },
    { "Don't your lot ever get any older?", "elfe", "moielfe pnj", nil, w = 2 }, { "Ah, humans! Always in a hurry!", "humain", "moihumain pnj", nil, w = 2 }, { "Come on, a smile! Just a little one!", "orc", "pnj", nil, w = 2 },
    { "I love what you've done with your hair!", "troll", "pnj moiorc moitauren", nil, w = 2 }, { "Next to you, I'm always in the shade!", "tauren", "moitauren pnj", nil, w = 2 }, { "You look marvelous! No, truly, I insist!", "mort", "pnj", nil, w = 2 }, { "So, nice weather up there?", "eolide", "moieolide pnj", nil, w = 2 },
    { "What shoulders! Remind me to stand behind you!", "guerrier", "petit", nil, w = 2 },
    { "A little magic trick for the road?", "mage", nil, nil, w = 3 }, { "You haven't seen my coin purse, by any chance?", "voleur", nil, nil, w = 3 }, { "May I pet your beast?", "chasseur", "moiorc moitauren", nil, w = 3 },
    { "Is your demon sulking, or is that its usual face?", "demoniste", nil, nil, w = 3 }, { "A bear, a cat... you never know who you're talking to!", "druide", nil, nil, w = 3 }, { "With you about, I can relax!", "soigneur", "druide", nil, w = 2 },
    { "What armor! I could see you a mile off!", "maille", "pnj" }, { "First time out? You'll love it!", "jeune", "pnj", nil, w = 2 }, { "You must have some tales to tell!", "aguerri", "pnj", nil, w = 2 },
    { "Hurrah for our colors!", "guilde", "moiorc", nil, w = 2 }, { "Come and see me, I'll give you a good price on iron!", "forge maille", "pnj", "metier" },
    { "I could smell the cooking from the street!", "aubergiste", nil, nil, w = 4 }, { "Your best ale, and your worst one too!", "aubergiste", nil, "chope", w = 3 }, { "Ah, the sweet song of the hammer!", "forgeron", nil, nil, w = 4 },
    { "Tempt me, I'm in a good mood!", "marchand", nil, nil, w = 4 }, { "At ease, soldier!", "garde", nil, nil, w = 4 }, { "All quiet? Good!", "garde", nil, nil, w = 3 }, { "All quiet? Splendid!", "garde", "moiorc moitroll", nil, w = 3 }, { "What beauties you've got in there!", "ecurie", nil, nil, w = 4 },
    { "Your next worst student, reporting!", "maitre", nil, nil, w = 4 }, { "So, are they biting?", "pecheur", nil, nil, w = 4 }, { "I've come to see whether my coins had babies!", "banquier", nil, nil, w = 4 },
    { "Fine day for a chat, isn't it?", "pnj jour" }, { "My morning's looking up already!", "pnj bienvu matin", nil, nil, w = 2 }, { "Ever faithful at your post!", "pnj" },
    { "Ah, just the person!", nil, "pnj" }, { "What a joy to see people!", nil, "pnj moiorc moitauren moimort" }, { "Is good cheer catching?", nil, "pnj" }, { "Guess who's in a fine mood!", nil, "pnj" },
    { "Come closer, I only bite bread!", nil, "pnj" }, { "Have you heard the latest? Neither have I!", nil, "pnj" }, { "I bet you were just about to say hello!", nil, "pnj" }, { "Ha, my lucky star must be shining!", nil, "pnj moiorc moitauren" },
    { "So, how goes the great adventure?", "connu" }, { "I'd know you among a thousand!", "connu" }, { "I need your talents, and a little patience!", "pnj" }, { "Got five minutes? Let's say ten!", "pnj" },
    { "Is this where the charming people are?", "pnj" }, { "I'm back, and you can't be rid of me!", "pnj bienvu" }, { "Don't move, you're perfect just there!", "pnj" },
    -- Introductions
    { "I'm {moi}! And you?", "present" }, { "{moi}! Delighted to meet you!", "present" }, { "{moi}! Are you hungry? I always am!", "present auberge", "moimort", nil, w = 2 }, { "Call me {moi}, everyone does!", "present" },
    { "{moi}! Remember the name, they'll put it in songs!", "present" }, { "I'm {moi}, and I don't bite!", "present" }, { "{moi}! You'll have a little something, won't you?", "present auberge", nil, "chope", w = 2 },
    { "{moi}, smith and merry soul!", "present forge", nil, "metier", w = 2 }, { "{moi}! From this moment on, we're acquainted!", "present" },
    { "{moi}! Easy to remember, hard to forget!", "present" }, { "They call me {moi}, mostly at mealtimes!", "present" }, { "{moi}, here to serve and entertain!", "present" }, { "Charmed! The name's {moi}!", "present", "moiorc moitauren" },
}

---------------------------------------------------------------- Jovial: the other gestures
P.jovial.gestures = {
friend = {
acts = {
    { "throws [his|her] arms wide at the sight of {cible}", nil, "monte", "main" }, { "sweeps {cible} into a bear hug", nil, "monte trophaut moignome", "main contact" },
    { "bursts out laughing on spotting {cible}", nil, nil, "voix mine", weak = true }, { "hurries over to {cible}", nil, "monte", "corps", weak = true },
    { "slaps {cible} cheerfully on the back", nil, "monte trophaut", "main contact" }, { "does a little jig at the sight of {cible}", nil, "monte moimort moitauren moiorc", "corps" },
    { "seizes both of {cible}'s hands", nil, "monte", "main contact", weak = true }, { "beams at {cible}", nil, nil, "mine" },
    { "hops down from the saddle to greet {cible}", "monte", "moitauren", "corps", w = 2 },
},
manners = {
    { "beaming from ear to ear", nil, nil, "mine" }, { "with tears of joy", nil, "moimort moiorc", "yeux" }, { "nearly knocking {him|her} over", nil, "trophaut", "corps", after = "contact" }, { "chortling", nil, nil, "voix mine" },
},
speech = {
    { "{salutation}, old friend!" }, { "Ah, this day is looking up!" }, { "My favorite face in all the world!" }, { "I was just thinking of you!" },
    { "Where have you been hiding?" }, { "You owe me a hundred stories!" }, { "Now it's a party!" }, { "I'd nearly given your seat away!", "auberge", nil },
    { "Look at you, all in one piece!" }, { "You haven't changed a bit! Lucky you!" }, { "Come here, you old rascal!" }, { "What news from the road?" },
    { "Don't tell me you've behaved yourself!" }, { "Pull up a chair, this will take all night!", "auberge", "monte", nil, w = 2 }, { "Did you grow, or did I shrink?", "grand moipetit", nil, nil, w = 2 },
    { "Is that beast of yours still fond of me?", "chasseur", nil, nil, w = 2 }, { "Quick, hide the silver!", "voleur", nil, nil, w = 2 }, { "Still not turned yourself into a sheep?", "mage", nil, nil, w = 2 },
    { "Kinsfolk! Somebody roll out a keg!", "nain moinain", nil, nil, w = 2 }, { "The fun can start again!" }, { "I've been saving my worst jokes for you!" }, { "Somebody pinch me!" },
    { "Back again, and prettier than ever!" },
} },
toast = {
acts = {
    { "clinks mugs with {cible}", nil, "monte", "main chope" }, { "hoists [his|her] mug at {cible}", nil, nil, "main chope" },
    { "climbs onto a stool to toast {cible}", "auberge", "monte moitauren", "corps chope", w = 2 }, { "slides a brimming mug to {cible}", "auberge", "monte", "main chope", w = 2 },
    { "downs [his|her] mug to {cible} in one go", nil, nil, "main chope voix", mute = true }, { "lifts [his|her] cup to {cible} with a flourish", nil, nil, "main chope" },
    { "passes {cible} [his|her] flask", nil, "auberge", "main chope" },
},
manners = {
    { "with a wink", nil, nil, "yeux" }, { "with a foam mustache", "auberge", nil, "mine" }, { "slopping half the ale", nil, nil, "corps voix" }, { "laughing merrily", nil, nil, "voix mine" }, { "with a grand flourish", nil, nil, "mine" },
},
speech = {
    { "Cheers!" }, { "Here's to you!" }, { "To the next round!" }, { "Bottoms up!" }, { "To friends old and new!" }, { "May you never run dry!" },
    { "To us, we're marvelous!" }, { "To good company and bad songs!" }, { "To whoever's buying!" }, { "One more, and then one more!" }, { "To your health, and what's left of mine!" },
    { "First to fall sleeps under the table!", "auberge" }, { "To whatever we were celebrating!" }, { "Drink up, it only gets better!" }, { "To feet that still find the way home!", nil, "moitauren" },
    { "To the brewer, a true hero!" }, { "To dwarven ale, and may we survive it!", "nain", nil, nil, w = 2 }, { "To something that doesn't taste of engine oil!", "gnome", nil, nil, w = 2 },
    { "This one will thaw your toes!", "froid", "mort", "froid", w = 2 }, { "Drink, before it boils!", "chaud", nil, "chaud", w = 2 }, { "To our colors, and may they never fade!", "guilde", nil, nil, w = 2 },
    { "It's not late, it's early!", "nuit" }, { "Here's mud in your eye!" },
} },
battle = {
acts = {
    { "gives {cible} a wink", nil, nil, "yeux" }, { "twirls [his|her] weapon beside {cible}", nil, "monte", "main" },
    { "bumps fists with {cible}", nil, "monte trophaut", "main contact" }, { "grins over at {cible}", nil, nil, "mine", weak = true },
    { "bounces on [his|her] toes beside {cible}", nil, "monte moimort moitauren", "corps", weak = true }, { "salutes {cible} with a flourish", nil, nil, "main" },
    { "nudges {cible} and points at the trouble ahead", nil, "monte trophaut", "main contact", weak = true }, { "gives {cible} a thumbs-up", nil, nil, "main" },
},
manners = {
    { "whistling while checking [his|her] straps", nil, nil, "voix main", mute = true }, { "with a reckless grin", nil, nil, "mine" }, { "hopping from foot to foot", nil, "monte moitauren moimort", "corps" }, { "loosening [his|her] shoulders", nil, nil, "corps" },
},
speech = {
    { "First to fall buys the round!" }, { "Come on, it'll stretch our legs!" }, { "Try to leave me one or two!" }, { "Smile, they hate that!" }, { "What could possibly go wrong?" },
    { "I've got a good feeling about this!" }, { "Last one in is a murloc!" }, { "Let's give them a show!" }, { "Don't worry, I've done this at least once!" }, { "Race you to the big one!" },
    { "If I scream, it's tactics!" }, { "Mind my good side!", nil, "moiorc moitauren" }, { "Dinner afterwards, so no dying!" }, { "Spells at the ready, and mind my eyebrows!", "mage", nil, nil, w = 2 },
    { "Keep me pretty, will you?", "soigneur", nil, nil, w = 2 }, { "You first, you wear more metal!", "guerrier", nil, nil, w = 2 }, { "Tell your beast I'm on its side!", "chasseur", nil, nil, w = 2 },
    { "You sneak, I'll be loud!", "voleur", nil, nil, w = 2 }, { "Watch closely, there'll be questions after!", "jeune", nil, nil, w = 2 }, { "Show us how it's done, then!", "aguerri", nil, nil, w = 2 },
    { "Onward, to glory and supper!" },
} },
victory = {
acts = {
    { "raises a triumphant fist to {cible}", nil, nil, "main" }, { "applauds {cible} wildly", nil, nil, "main" },
    { "dusts [himself|herself] off with a grin at {cible}", nil, nil, "mine main" }, { "flops down beside {cible}", nil, "monte", "corps", weak = true },
    { "slaps palms with {cible}", nil, "monte trophaut moielfe", "main contact" }, { "does a victory jig around {cible}", nil, "monte moimort moitauren moiorc", "corps" },
    { "sweeps {cible} a grand bow", nil, "monte", "corps" }, { "puffs out [his|her] cheeks at {cible}", nil, nil, "mine", weak = true },
},
manners = {
    { "laughing", nil, nil, "voix mine" }, { "still catching [his|her] breath", nil, "moimort", "voix" }, { "striking a heroic pose", nil, "monte", "corps" }, { "with sparkling eyes", nil, nil, "yeux" },
},
speech = {
    { "Another victory!" }, { "Not a scratch! Well, almost." }, { "Now that deserves a song!" }, { "Did you see that? Tell me you saw that!" }, { "We're pretty good at this!" },
    { "I only screamed twice!" }, { "All that, and before supper!", "soir" }, { "The bards will hear of this!" }, { "I meant to fall over like that!" }, { "Same again tomorrow?" },
    { "They never stood a chance! Much." }, { "You were magnificent! So was I!" }, { "My knees would like a word with me!" }, { "Is it time for a drink yet?" }, { "I'll tell it bigger, you back me up!" },
    { "You patch like a seamstress! Wonderful!", "soigneur", "moiorc moitauren", nil, w = 2 }, { "Remind me never to annoy you!", "guerrier", nil, nil, w = 2 }, { "Is that smell me, or your fireworks?", "mage", nil, nil, w = 2 },
    { "Not bad for a beginner! Not bad at all!", "jeune", nil, nil, w = 2 }, { "I'd like to be you when I grow up!", "aguerri", nil, nil, w = 2 }, { "A treat for your beast, and one for me!", "chasseur", nil, nil, w = 2 },
} },
thanks = {
acts = {
    { "thanks {cible} with all [his|her] heart", nil, nil, "mine" }, { "pumps {cible}'s hand with enthusiasm", nil, "monte", "main contact", weak = true },
    { "grins at {cible} from ear to ear", nil, nil, "mine", weak = true }, { "blows {cible} a grateful kiss", "ami", "moiorc moimort moitauren", "main" },
    { "doffs an imaginary hat to {cible}", nil, "moiorc moitauren moielfe moitroll", "main" }, { "sweeps {cible} a grateful bow", nil, "monte", "corps" },
    { "claps {cible} merrily on the arm", nil, "monte pnj", "main contact", weak = true }, { "applauds {cible}", nil, nil, "main", weak = true },
    { "gives {cible} a thankful wink", nil, nil, "yeux" },
},
manners = {
    { "and says with a delighted laugh", nil, nil, "voix mine", voiced = true }, { "beaming", nil, nil, "mine" }, { "with a flourish", nil, nil, "corps" }, { "blushing a little", nil, "moimort moiorc", "mine" },
},
speech = {
    { "A thousand thanks!" }, { "You're a treasure!", nil, "moiorc" }, { "Thank you! I could hug you!", nil, "moimort" }, { "Thanks! You've made my day!" }, { "You shouldn't have! But thank you!" },
    { "Thank you! I'll name a mug after you!" }, { "Bless your boots, thank you!", nil, "moitauren moitroll tauren troll" }, { "Thanks! I knew I liked you!" }, { "Thank you, thank you, and once more, thank you!" }, { "You're a marvel! Thank you!", nil, "moiorc" },
    { "Thanks! The next round's mine!", nil, "aubergiste" }, { "Thank you! I'll sing your praises, badly!", nil, "moiorc" }, { "Thanks! I owe you a pie!" }, { "Such kindness! I may weep!", nil, "moimort" }, { "Many thanks, good friend!" },
    { "Thank you! Best inn for a hundred miles!", "aubergiste", nil, nil, w = 4 }, { "Thanks! Your hammer's a wonder!", "forgeron", nil, nil, w = 4 }, { "Thank you! My purse weeps, but I don't!", "marchand", nil, nil, w = 4 },
    { "Thanks for keeping the nasties out!", "garde", nil, nil, w = 4 }, { "Thank you! Give them a scratch from me!", "ecurie", nil, nil, w = 4 }, { "Thank you! I almost understood all of it!", "maitre", nil, nil, w = 4 },
    { "Thanks! Be gentle with my little hoard!", "banquier", nil, nil, w = 4 }, { "Thank you! May the fat ones bite!", "pecheur", nil, nil, w = 4 }, { "Thank you, my favorite person!", "ami" },
} },
farewell = {
acts = {
    { "waves to {cible} until well out of sight", nil, "monte auberge", "main corps depart", mute = true }, { "waves merrily to {cible}", nil, nil, "main" },
    { "sweeps {cible} a farewell bow", nil, "monte", "corps" }, { "hugs {cible} goodbye", "connu", "pnj monte trophaut", "main contact" },
    { "blows {cible} a parting kiss", "ami", "moiorc moimort moitauren", "main" }, { "winks a goodbye at {cible}", nil, nil, "yeux" },
    { "walks off backwards while waving at {cible}", nil, "monte", "main corps depart", mute = true }, { "takes cheerful leave of {cible}", nil, nil, "mine" },
    { "waves from the saddle to {cible}", "monte", nil, "main", w = 3 },
},
manners = {
    { "and chatters on", nil, nil, "voix", voiced = true }, { "with a broad grin", nil, nil, "mine" }, { "humming a tune", nil, nil, "voix", mute = true }, { "nearly walking into a post", "ville", "monte", "corps yeux", after = "depart" },
},
speech = {
    { "Safe travels, and good luck!" }, { "And try to stay in one piece!" }, { "Goodbye! Don't do anything I would!" }, { "Farewell! Miss me terribly!", nil, "moiorc moitauren" }, { "Until next time! Bring snacks!" },
    { "Off you pop! Bye!", nil, "moiorc moitroll moitauren moielfe moimort" }, { "Bye for now, you splendid thing!", nil, "moiorc moitauren" }, { "Don't be a stranger!" }, { "I'd stay, but my stomach has plans! Bye!", nil, "moimort moielfe moimort" }, { "Good road to you, and dry socks!", nil, "moitauren moitroll tauren troll" },
    { "Sweet dreams! Mind the bedbugs!", "nuit", "pnj" }, { "Toodle-oo! Supper awaits!", "soir", "moiorc moitroll moitauren moielfe moimort" }, { "Stay warm, or at least stay loud! Bye!", "froid", nil, "froid", w = 2 }, { "Don't let anything here eat you! Bye!", "sombre", "pnj", nil, w = 3 },
    { "May your ale never go flat! Farewell!", "aubergiste", nil, nil, w = 4 }, { "Bang that anvil for me! Bye!", "forgeron", nil, nil, w = 4 }, { "I'll be back when my pockets recover! Bye!", "marchand", nil, nil, w = 4 },
    { "Stay awake now! Farewell!", "garde", nil, nil, w = 4 }, { "Kiss the beasts goodnight for me! Bye!", "ecurie nuit", "moiorc moitauren", nil, w = 3 }, { "Till the next lesson! Farewell!", "maitre", nil, nil, w = 4 },
    { "So long! Tell no one my secrets!" }, { "So long, and thanks for the company!" }, { "Farewell! May your boots never pinch!", nil, "moitauren moitroll tauren troll" }, { "See you! Try not to have fun without me!", nil, "pnj" },
} },
}

---------------------------------------------------------------- The other peoples' voices (shared by the four tones)
V.Gnome = {
manners = {
    { "and chirps", nil, "mysterious", "voix", voiced = true }, { "and rattles off", nil, "noble", "voix", voiced = true }, { "and pipes up", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Hello up there!", "grand", "noble mysterious" }, { "Salutations! Everything is in working order." }, { "Splendid, a test subject! Only joking.", nil, "noble mysterious pnj" }, { "Well, isn't this a happy coincidence?" },
        { "By my calculations, it is time to say hello." }, { "Don't mind the smoke, it's usually harmless.", nil, "noble mysterious" }, { "Ah! Just the variable I was missing." },
        { "Good to see you! Watch the wires.", "rustre", nil }, { "I have a theory about you already." }, { "Have you got a moment, and perhaps a spare cog?" },
    },
    present = {
        { "{moi}, inventor, tinkerer and, so far, survivor." }, { "I'm {moi}! Small in size, large in ideas.", nil, "mysterious" }, { "{moi}, of Gnomeregan." }, { "{moi}. Spelled just as it sounds, mostly." }, { "The name is {moi}. Please file it somewhere safe." },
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
        { "Cheerio! Back to the drawing board." }, { "Goodbye, and watch for loose springs." }, { "Must dash, something is probably on fire." }, { "Toodle-pip!", nil, "mysterious noble rustre" }, { "Farewell, and may your calculations come out even." },
        { "Off I go, at full gnomish speed." },
    },
} }

V.NightElf = { accent = "formal",
manners = {
    { "and says in a melodious voice", nil, "rustre", "voix", voiced = true }, { "and says as though reciting an old poem", nil, "rustre jovial", "voix", voiced = true },
    { "and says softly", nil, "jovial", "voix", voiced = true, quiet = true },
},
speech = {
    greet = {
        { "Ishnu-alah." }, { "Elune-adore." }, { "Ishnu-dal-dieb." }, { "Elune-adore. The stars are clear tonight.", "nuit dehors", "sombre", nil, w = 2 }, { "The forest greets those who tread softly.", "foret" },
        { "Elune be with you." }, { "By the stars, a friendly soul.", "connu" }, { "May peace dwell here." }, { "I have seen oaks fall that were younger than I.", nil, "noble pnj" },
        { "Ishnu-alah. Nothing hurries under the boughs.", "foret" }, { "Moonberry juice, if the house has any.", "aubergiste" }, { "Elune-adore. The wind comes off the forest.", "foret dehors" },
    },
    present = {
        { "Ishnu-alah. I am {moi}." }, { "{moi}, [son|daughter] of the stars." }, { "{moi}. It is a name older than many kingdoms." }, { "{moi}. My people walk beneath the moon." },
        { "Elune-adore. I am called {moi}." }, { "{moi}, of Teldrassil." },
    },
    friend = {
        { "Elune be praised." }, { "Between us, the years do not count." }, { "The moon foretold your return." }, { "Ishnu-alah. The forest was far too quiet." },
        { "By the stars, what joy!", nil, "mysterious rustre" }, { "A season without friends lasts a thousand years." },
    },
    toast = {
        { "To Elune." }, { "To Teldrassil, and all its boughs." }, { "To the long years, and those who share them." }, { "May the stars watch over us all." }, { "To the wild places." }, { "To those who sleep in the Dream." },
    },
    battle = {
        { "Elune guide our arrows." }, { "For Teldrassil!" }, { "The wild will not forgive them." }, { "Silent as nightfall, now." }, { "Elune light our way." }, { "We have waited out worse than this." },
    },
    victory = {
        { "Elune was watching." }, { "The balance is restored." }, { "The night keeps its own.", "nuit" }, { "Let the forest reclaim this." }, { "Another tale for the long years." }, { "The stars have seen it.", "nuit" },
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
    { "and says in a clear voice", nil, "mysterious", "voix", voiced = true }, { "and says in a farmhand's drawl", "rustre", nil, "voix", voiced = true },
    { "and says warmly", nil, "mysterious", "voix", voiced = true },
},
speech = {
    greet = {
        { "Light bless you." }, { "Well met." }, { "Good day to you, citizen.", "jour", "mysterious" }, { "Light be with you." }, { "Hail there!", nil, "mysterious pnj" },
        { "Hope the road's been free of bandits.", "dehors", "pnj noble" }, { "Keeping out of trouble, I hope." }, { "The Light's own weather, isn't it?", "jour dehors", "froid chaud sombre mysterious" },
        { "Stormwind could use more faces like yours.", "inconnu", "mysterious" }, { "What news?" },
    },
    present = {
        { "{moi}, of Stormwind." }, { "I'm {moi}. Light keep you." }, { "{moi}, loyal to the Alliance." }, { "I am {moi}, born and raised in these kingdoms." }, { "{moi}, at your service and the Light's." },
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
    { "and growls", nil, "noble jovial", "voix", voiced = true }, { "and says curtly", nil, "noble jovial", "voix", voiced = true }, { "and rumbles", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Throm-Ka." }, { "Lok'tar!" }, { "Strength and honor." }, { "Speak.", nil, "jovial" }, { "I greet you.", nil, "rustre" }, { "May your ancestors watch over you." },
        { "Your axe looks thirsty.", "guerrier", nil }, { "Blood and thunder!", nil, "noble mysterious" }, { "Well?", "pnj", "jovial noble" }, { "I see you." },
    },
    present = {
        { "I am {moi}." }, { "{moi}, of the Horde." }, { "{moi}. Remember it." }, { "Throm-Ka. I am {moi}." }, { "I am {moi}, and I keep my word." },
    },
    friend = {
        { "Lok'tar, old friend!" }, { "Still breathing. Good." }, { "You live. The ancestors are kind.", nil, "mort" }, { "I saved you the best cut." }, { "Too long. Sit, and speak." }, { "My friend returns. Good." },
    },
    toast = {
        { "For the Horde!" }, { "To the ancestors." }, { "To strength!" }, { "Drink. You have earned it." }, { "To the fallen. They died well." }, { "Blood and thunder!", nil, "noble mysterious" },
    },
    battle = {
        { "Lok'tar ogar!" }, { "For the Horde!" }, { "Victory or death!" }, { "Crush them." }, { "No mercy." }, { "The ancestors are watching. Fight well." },
    },
    victory = {
        { "The Horde stands." }, { "A good fight." }, { "Lok'tar!" }, { "They were weak." }, { "The ancestors saw it." }, { "Victory." },
    },
    thanks = {
        { "Thank you. My axe is yours." }, { "You have honor. Thank you." }, { "My thanks. I do not forget." }, { "Thank you, friend of the Horde." }, { "A debt is a debt. Thank you." }, { "Good. Thank you." },
    },
    farewell = {
        { "Strength and honor. Farewell." }, { "Go with honor." }, { "Lok'tar. Until the next fight." }, { "May the spirits guard your path." }, { "Die well. But not today." }, { "Go. Stay strong." },
    },
} }

V.Tauren = { accent = "tauren",
manners = {
    { "and says slowly", nil, nil, "voix", voiced = true }, { "and says in a deep voice", nil, nil, "voix", voiced = true }, { "and says in a soft rumble", nil, "rustre jovial", "voix", voiced = true },
},
speech = {
    greet = {
        { "May the Earth Mother watch over you." }, { "Peace be with you." }, { "Walk in balance." }, { "The winds are gentle today.", "dehors jour", "sombre froid" }, { "Greetings. There is no need to hurry." },
        { "The spirits smile on this meeting." }, { "Well met, young one.", "jeune" }, { "Rest your hooves a moment.", "tauren", "pnj" }, { "The land is good to those who listen.", "dehors", "sombre" }, { "I am glad our paths cross." },
    },
    present = {
        { "I am {moi}." }, { "I am called {moi}, child of the Earth Mother." }, { "I am {moi}, of Mulgore." }, { "My mother named me {moi}." }, { "{moi}. May our meeting be a good one." },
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
    { "and rasps", nil, nil, "voix", voiced = true }, { "and says in a hollow voice", nil, "jovial", "voix", voiced = true }, { "and says drily", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "Dark Lady watch over you." }, { "Ah. The living.", nil, "mort" }, { "Yes? What is it?", nil, "noble jovial" }, { "You look... fresh.", nil, "mort noble" }, { "I would smile, but things fall off." },
        { "Do not mind the smell. I don't." }, { "How nice. Company." }, { "Still breathing, I see.", "inconnu", "mort" }, { "Another day. How it drags.", "jour" }, { "The grave was dull. You may do better.", nil, "noble" },
    },
    present = {
        { "I am {moi}. I was, and I still am." }, { "{moi}, of the Forsaken." }, { "{moi}. It is what remains of me." }, { "They buried me as {moi}. I kept the name." }, { "I am {moi}. Yes, look your fill." },
    },
    friend = {
        { "Not dead yet? How persistent.", nil, "mort" }, { "I thought the worms had you." }, { "Something stirs in me. Gladness, I think." }, { "You came back. Few do. I did." }, { "There you are. I had begun to wonder." }, { "I kept your seat. It is only slightly moldy." },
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
    { "and says in an airy voice", nil, "rustre", "voix", voiced = true }, { "and says half to the wind", nil, "rustre", "voix", voiced = true },
    { "and says in a lilting voice", nil, nil, "voix", voiced = true },
},
speech = {
    greet = {
        { "May the winds guide you." }, { "Your folk do build a great many stairs." }, { "Greetings. I am still learning your customs." }, { "Fair winds, friend." }, { "The air is heavy down here." },
        { "I greet you, child of the ground.", nil, "eolide rustre" }, { "Folk are so polite down here.", "dehors" }, { "The clouds are restless today.", "dehors jour" }, { "Good to find a kind face so far from home." }, { "The spirits of the wind greet you." },
    },
    present = {
        { "I am {moi}, of the Skyborne." }, { "{moi}. It is a new name in these lands." }, { "They call me {moi}, born above the clouds." }, { "{moi}, of Zephras Isle." }, { "I am {moi}, a stranger here, and a curious one." },
    },
    friend = {
        { "I am glad. I know so few faces here." }, { "The winds always bring back those we wait for." }, { "Back again! You make this land feel less strange." }, { "I was hoping to find you." },
        { "I asked the wind for news. It brought good news." }, { "Clouds drift apart, and meet again." },
    },
    toast = {
        { "To solid ground. I am getting used to it." }, { "To Zephras, up above." }, { "To the passing storm, and those who stay." }, { "To the first wind of morning.", "matin" }, { "To new friends and strange food." }, { "To the courtesy of people far from my home." },
    },
    battle = {
        { "Stay together." }, { "Let the storm speak for us." }, { "Strike swiftly." }, { "They have not met my people before." }, { "The spirits of the wind are with us." }, { "For Zephras!", nil, "mysterious" },
    },
    victory = {
        { "The storm has passed." }, { "The sky is clear again." }, { "Even the thunder has hushed." }, { "Well done, all of us." }, { "I did not expect that of this place." }, { "Zephras will hear of this." },
    },
    thanks = {
        { "Such kindness, and to a stranger. Thank you." }, { "Thank you. My heart is lighter." }, { "Thank you. My people will hear of this." }, { "You did not have to help an outlander. Thank you." },
        { "Thank you. May the wind spirits remember it." }, { "A heart like yours deserves wings. Thank you." },
    },
    farewell = {
        { "May the winds guide you. Farewell." }, { "I have much left to see. Farewell." }, { "I hope to meet you again." }, { "May your stairs be few. Farewell." }, { "Fair winds and high clouds." }, { "The wind turns, and I with it." },
    },
} }

---------------------------------------------------------------- Accents, what a people does to any speech
-- A people that never cuts its words short: the rough tone, in its mouth.
local FORMAL = {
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
    { "%f[%a]gonna%f[%A]", "going to" }, { " 'em%f[%A]", " them" }, { "%f[%a]d'you%f[%A]", "do you" }, { "%f[%a]them hooves", "those hooves" }, { "%f[%a]them that%f[%A]", "those who" },
    { "%f[%a]them demons", "those demons" }, { "%f[%a]them yarns", "those yarns" }, { "%f[%a]them hands", "those hands" }, { "%f[%a]them colors", "those colors" }, { "%f[%a]tusks like them", "tusks like those" },
}

local TROLL_LIGHT = {
    { "%f[%a]That%f[%A]", "Dat" }, { "%f[%a]that%f[%A]", "dat" }, { "%f[%a]This%f[%A]", "Dis" }, { "%f[%a]this%f[%A]", "dis" },
    { "%f[%a]The%f[%A]", "Da" }, { "%f[%a]the%f[%A]", "da" },
}
local CALM = { { "!", "." } }
local ROUGH_CALM = {}
for _, rules in ipairs({ FORMAL, CALM }) do for _, rule in ipairs(rules) do ROUGH_CALM[#ROUGH_CALM + 1] = rule end end

FRP.addLanguage("en", {
    characterFrame = FRP.CHARACTER_FRAME.en, enemy = FRP.ENEMY.en, unknownFace = FRP.UNKNOWN_FACE.en, salutations = FRP.SALUTATIONS.en,
    grammar = {
        open = ": \"", close = "\"", date = "%m/%d/%Y", stop = ".", comma = ", ", voiced = " ", echo = 4, guard = { "the guard", "the guard" }, inn = { "%f[%a]inn%f[%A]", "tavern" },
        common = FRP.wordSet([[with without into onto from over under about toward after before again still just very much more than then
            here there this thi that what when where which while will would could should have been were your their them they
            some other like well good only even also back down himself herself yourself cible salutation]]),
        -- Matched anywhere in a line, hence the spaces and marks around "quest" (question, request).
        forbidden = { " level ", "exalted", "revered", " quest ", " quests", " quest.", " quest!", " quest?", "dungeon", "reputation:", "experience points", "honor points", " npc", " player", "honorable kill" },
    },
    -- The first match wins, at the start of a word: flight and stable masters before the trainers.
    roles = {
        { "ecurie", "stable", "flight master", "gryphon", "hippogryph", "wind rider", "bat handler" },
        { "aubergiste", "innkeeper", "bartender", "barkeep", "barmaid", "waitress", "waiter" }, { "banquier", "banker" }, { "pecheur", "fish" },
        { "forgeron", "blacksmith", "weaponsmith", "armorsmith", "armorer", "forge%f[%A]" },
        { "maitre", "trainer", "instructor", "weapon master" },
        { "marchand", "merchant", "vendor", "supplies", "supplier", "goods", "trader" },
        { "garde", "guard", "deathguard", "grunt", "sentinel", "mountaineer", "patrol", "bluffwatcher", "watchman" },
    },
    pieces = P, voices = V,
    accents = { rules = { dwarf = DWARF, troll = TROLL, trolllight = TROLL_LIGHT, formal = FORMAL, calm = CALM, roughcalm = ROUGH_CALM },
        tones = { dwarf = { rustre = true, jovial = true }, troll = { rustre = true, jovial = true, noble = "trolllight", mysterious = "trolllight" }, formal = { rustre = true },
            calm = { noble = true, rustre = true, mysterious = true, jovial = true },
            tauren = { noble = "calm", rustre = "roughcalm", mysterious = "calm", jovial = "calm" } } },
})

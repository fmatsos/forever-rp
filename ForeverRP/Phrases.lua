local _, FRP = ...

-- Gesture library (docs/design.md 3.4): the gestures, the tones, and what is offered in reply to a received emote.
-- The lines are put together by Generator.lua and said with /e: the game puts the character's name first, so a line
-- starts with a verb, in the present, third person (rendering rule 8). It never repeats an emote's own text.
-- Their labels are in the language packs. icon: the emote token whose icon (EmoteIcons.lua) shows the gesture.

FRP.TONES = { "noble", "rough", "mysterious", "jovial" }

FRP.GESTURES = {
    present = { icon = "INTRODUCE" },
    greet = { icon = "WAVE" },
    friend = { icon = "HUG" },
    toast = { icon = "DRINK" },
    battle = { icon = "ROAR" },
    victory = { icon = "CHEER" },
    thanks = { icon = "THANK" },
    farewell = { icon = "BYE" },
    npc = { icon = "BOW" },
    -- With nobody in front of one (Alone.lua)
    weather = { icon = "SHIVER" },
    rest = { icon = "SIT" },
    look = { icon = "GAZE" },
    tend = { icon = "WORK" },
    think = { icon = "PONDER" },
    -- Small scenes, played step by step (Scenes.lua). alone: with nobody; moves: the usual emote of each step
    halt = { icon = "SIT", scene = { alone = true, moves = { "SIT" } } },
    hearthside = { icon = "SIT", scene = { alone = true, moves = { "SIT" } } },
    drink = { icon = "DRINK", scene = { moves = { "HAIL", "DRINK" } } },
    parting = { icon = "BYE", scene = { moves = { nil, nil, "BYE" } } },
}
FRP.GESTURE_ORDER = { "present", "greet", "friend", "toast", "battle", "victory", "thanks", "farewell", "npc" }
FRP.ALONE_ORDER = { "weather", "rest", "look", "tend", "think" }
FRP.SCENE_ORDER = { "halt", "hearthside", "drink", "parting" }
FRP.SCENE_STEPS = 3

-- Received emotes, by kind: replies (game emotes, aimed at whoever made the emote; only tokens the client has, checked at
-- login) and the library gesture that suits (a line of the player's tone).
-- The player can add gestures to any kind (options, Lines and Replies).
FRP.RESPONSE_ORDER = { "greeting", "respect", "farewell", "kindness", "joke", "mockery", "praise", "thanks", "affection",
    "distress", "comfort", "dance", "hostility", "rudeness", "fear", "looks", "talk", "disagree", "requests", "silly", "drinks", "other" }
FRP.RESPONSE_KINDS = {
    greeting = { emotes = { "WAVE", "BOW" }, gesture = "greet" },
    respect = { emotes = { "BOW", "SALUTE" }, gesture = "greet" },
    farewell = { emotes = { "WAVE", "BOW" }, gesture = "farewell" }, -- no GOODLUCK on Forever
    kindness = { emotes = { "SMILE", "BLUSH" } },
    joke = { emotes = { "LAUGH", "GRIN" } },
    mockery = { emotes = { "ROLLEYES", "SHRUG" } },
    praise = { emotes = { "THANK", "BOW" }, gesture = "thanks" },
    thanks = { emotes = { "YW", "BOW" } },
    affection = { emotes = { "BLUSH", "SMILE" } },
    distress = { emotes = { "COMFORT", "PAT" } },
    comfort = { emotes = { "THANK", "NOD" }, gesture = "thanks" },
    dance = { emotes = { "DANCE", "LAUGH" } },
    hostility = { emotes = { "GLARE", "SHRUG" } },
    rudeness = { emotes = { "ROLLEYES", "GLARE" } },
    fear = { emotes = { "CALM", "SMILE" } },
    looks = { emotes = { "SHRUG", "WAVE" } },
    talk = { emotes = { "NOD", "AGREE" } },
    disagree = { emotes = { "SHRUG", "SIGH" } },
    requests = { emotes = { "NOD", "NO" } },
    silly = { emotes = { "LAUGH", "CONFUSED" } },
    drinks = { emotes = { "THANK", "SMILE" }, gesture = "toast" },
    other = { emotes = { "NOD", "SMILE" } },
}

-- Every emote the client can aim at you (EmotesTextData, 239 tokens), sorted by kind.
local KINDS_OF = {
    greeting = "WAVE HAIL GREET INTRODUCE RAISE HELLO",
    respect = "BOW CURTSEY KNEEL SALUTE GROVEL",
    farewell = "GOING GOODLUCK LUCK BYE",
    kindness = "SMILE SHY HAPPY BLINK WINK CHARM AWE WELCOME YW BLUSH",
    joke = "CHUCKLE GIGGLE JOKE JK TEASE BOOP RUFFLE PUNCH PINCH BONK HIGHFIVE POKE TICKLE",
    mockery = "LAUGH MOCK ROFL SCOFF SNICKER SMIRK GRIN ROLLEYES SNORT CACKLE GOLFCLAP PITY EMBARRASS FAIL BLAME FACEPALM CHICKEN GLOAT GUFFAW HEADACHE",
    praise = "PRAISE CHEER CLAP CONGRATULATE COMMEND VICTORY AMAZE APPLAUD DING ENCOURAGE PROUD WHOA",
    thanks = "THANK",
    affection = "HUG KISS LOVE CUDDLE HOLDHAND ARM PET MASSAGE PURR FLIRT SEXY SING MOAN LICK POUNCE",
    distress = "CRY WHINE FLOP SIGH TIRED COLD LOST PLEAD MERCY POUT BORED OOPS VIOLIN BEG",
    comfort = "COMFORT SOOTHE CALM BREATH PAT PRAY PROMISE TRUCE",
    dance = "DANCE BOUNCE SHIMMY SHAKE",
    hostility = "ANGRY THREATEN GLARE GLOWER GROWL SNARL HISS SHAKEFIST BRANDISH CRACK CHALLENGE REVENGE REGRET ATTACKMYTARGET SHOUT SCOLD INSULT SMACK BITE MUTTER ROAR SCRATCH SLAP TAUNT",
    rudeness = "RUDE RASP SPIT BURP FART MOON NOSEPICK GO SNUB YAWN SHOO SILENCE SNEEZE STINK",
    fear = "SCARED COWER CRINGE SHUDDER SWEAT NERVOUS PANIC SUSPICIOUS SHIFTY BADFEELING DOUBT FAINT DUCK GASP SNEAK SHIVER",
    looks = "LOOK STARE GAZE PEER EYE EYEBROW CONFUSED BOGGLE CURIOUS TALKQ PONDER LISTEN BLANK ABSENT POINT SNIFF SEARCH PULSE FROWN SCOWL GROAN COUGH DROOL PUZZLE SHRUG SURPRISED",
    talk = "TALK TALKEX AGREE NOD SERIOUS SIGNAL WORK THINK WARN ENEMY READY",
    disagree = "DISAGREE NO OBJECT VETO CROSSARMS",
    requests = "BECKON FOLLOW WAIT HURRY TAP FIDGET BRB STOPATTACK OFFER FLEE HUNGRY THIRSTY",
    silly = "BARK MEOW MOO SQUEAL WHISTLE SNAP EAT LAYDOWN COVEREARS BASHFUL JEALOUS FLEX",
    drinks = "DRINK TOAST CHUG",
    other = "APOLOGIZE MOURN SURRENDER",
}
FRP.EMOTE_KIND = {}
for kind, tokens in pairs(KINDS_OF) do
    for token in tokens:gmatch("%u+") do FRP.EMOTE_KIND[token] = kind end
end

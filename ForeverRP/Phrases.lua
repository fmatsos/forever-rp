local _, FRP = ...

-- Gesture library (docs/conception.md 3.4): the gestures, the tones, and what is offered in reply to a received emote.
-- The lines are put together by Generator.lua and said with /e: the game puts the character's name first, so a line
-- starts with a verb, in the present, third person (rendering rule 8). It never repeats an emote's own text.
-- icon: the emote token whose icon (EmoteIcons.lua) shows the gesture above the target's name.

FRP.TONES = { "noble", "rustre", "mysterious", "jovial" }
FRP.TONE_LABELS = {
    noble = { fr = "Noble", en = "Noble" }, rustre = { fr = "Rustre", en = "Rough" },
    mysterious = { fr = "Mystérieux", en = "Mysterious" }, jovial = { fr = "Jovial", en = "Jovial" },
}

FRP.GESTURES = {
    present = { icon = "INTRODUCE", label = { fr = "Se présenter", en = "Introduce" } },
    greet = { icon = "WAVE", label = { fr = "Saluer", en = "Greet" } },
    friend = { icon = "HUG", label = { fr = "Retrouvailles", en = "Welcome back" } },
    toast = { icon = "DRINK", label = { fr = "Lever son verre", en = "Raise a glass" } },
    battle = { icon = "ROAR", label = { fr = "Avant le combat", en = "Before the fight" } },
    victory = { icon = "CHEER", label = { fr = "Après le combat", en = "After the fight" } },
    thanks = { icon = "THANK", label = { fr = "Remercier", en = "Thank" } },
    farewell = { icon = "BYE", label = { fr = "Prendre congé", en = "Take leave" } },
    npc = { icon = "BOW", label = { fr = "Saluer", en = "Greet" } },
}
FRP.GESTURE_ORDER = { "present", "greet", "friend", "toast", "battle", "victory", "thanks", "farewell", "npc" }

FRP.SALUTATIONS = { fr = { "Bonjour", "Bonsoir" }, en = { "Good morning", "Good evening" } }

-- Replies with a game emote, aimed at whoever made the emote (its own text is the game's, already natural).
-- Only tokens the client has: checked at login against EMOTEn_TOKEN (TOAST, for one, is missing on Forever).
FRP.EMOTE_LABELS = {
    WAVE = { fr = "Faire signe", en = "Wave" }, BOW = { fr = "S'incliner", en = "Bow" },
    SALUTE = { fr = "Saluer", en = "Salute" },
    SMILE = { fr = "Sourire", en = "Smile" }, BLUSH = { fr = "Rougir", en = "Blush" },
    LAUGH = { fr = "Rire", en = "Laugh" }, GRIN = { fr = "Sourire en coin", en = "Grin" },
    ROLLEYES = { fr = "Lever les yeux au ciel", en = "Roll eyes" }, SHRUG = { fr = "Hausser les épaules", en = "Shrug" },
    THANK = { fr = "Remercier", en = "Thank" }, WELCOME = { fr = "Ce n'était rien", en = "You're welcome" },
    COMFORT = { fr = "Consoler", en = "Comfort" }, PAT = { fr = "Tapoter l'épaule", en = "Pat" },
    DANCE = { fr = "Danser", en = "Dance" }, GLARE = { fr = "Toiser", en = "Glare" },
    CALM = { fr = "Rassurer", en = "Calm" }, NOD = { fr = "Acquiescer", en = "Nod" },
    AGREE = { fr = "Approuver", en = "Agree" }, SIGH = { fr = "Soupirer", en = "Sigh" },
    NO = { fr = "Refuser", en = "Refuse" }, CONFUSED = { fr = "Rester perplexe", en = "Look confused" },
}

-- Received emotes, by kind: replies (game emotes) and the library gesture that suits (a line of the player's tone).
-- The player can add their own gestures to any kind (sheet, Gestures).
FRP.RESPONSE_ORDER = { "greeting", "respect", "farewell", "kindness", "joke", "mockery", "praise", "thanks", "affection",
    "distress", "comfort", "dance", "hostility", "rudeness", "fear", "looks", "talk", "disagree", "requests", "silly", "drinks", "other" }
FRP.RESPONSE_KINDS = {
    greeting = { label = { fr = "Salutations", en = "Greetings" }, emotes = { "WAVE", "BOW" }, gesture = "greet" },
    respect = { label = { fr = "Respect", en = "Respect" }, emotes = { "BOW", "SALUTE" }, gesture = "greet" },
    farewell = { label = { fr = "Adieux", en = "Farewells" }, emotes = { "WAVE", "BOW" }, gesture = "farewell" }, -- no GOODLUCK on Forever
    kindness = { label = { fr = "Sourires", en = "Smiles" }, emotes = { "SMILE", "BLUSH" } },
    joke = { label = { fr = "Plaisanteries", en = "Jokes" }, emotes = { "LAUGH", "GRIN" } },
    mockery = { label = { fr = "Moqueries", en = "Mockery" }, emotes = { "ROLLEYES", "SHRUG" } },
    praise = { label = { fr = "Éloges", en = "Praise" }, emotes = { "THANK", "BOW" }, gesture = "thanks" },
    thanks = { label = { fr = "Remerciements", en = "Thanks" }, emotes = { "WELCOME", "BOW" } },
    affection = { label = { fr = "Tendresse", en = "Affection" }, emotes = { "BLUSH", "SMILE" } },
    distress = { label = { fr = "Détresse", en = "Distress" }, emotes = { "COMFORT", "PAT" } },
    comfort = { label = { fr = "Réconfort", en = "Comfort" }, emotes = { "THANK", "NOD" }, gesture = "thanks" },
    dance = { label = { fr = "Danse", en = "Dancing" }, emotes = { "DANCE", "LAUGH" } },
    hostility = { label = { fr = "Hostilité", en = "Hostility" }, emotes = { "GLARE", "SHRUG" } },
    rudeness = { label = { fr = "Grossièretés", en = "Rudeness" }, emotes = { "ROLLEYES", "GLARE" } },
    fear = { label = { fr = "Peur, méfiance", en = "Fear, distrust" }, emotes = { "CALM", "SMILE" } },
    looks = { label = { fr = "Regards", en = "Looks" }, emotes = { "SHRUG", "WAVE" } },
    talk = { label = { fr = "Discussion", en = "Talk" }, emotes = { "NOD", "AGREE" } },
    disagree = { label = { fr = "Désaccord", en = "Disagreement" }, emotes = { "SHRUG", "SIGH" } },
    requests = { label = { fr = "Demandes", en = "Requests" }, emotes = { "NOD", "NO" } },
    silly = { label = { fr = "Pitreries", en = "Antics" }, emotes = { "LAUGH", "CONFUSED" } },
    drinks = { label = { fr = "Boissons", en = "Drinks" }, emotes = { "THANK", "SMILE" }, gesture = "toast" },
    other = { label = { fr = "Autres", en = "Other" }, emotes = { "NOD", "SMILE" } },
}

-- Every emote the client can aim at you (EmotesTextData, 239 tokens), sorted by kind.
local KINDS_OF = {
    greeting = "WAVE HAIL GREET INTRODUCE RAISE HELLO",
    respect = "BOW CURTSEY KNEEL SALUTE GROVEL",
    farewell = "GOING GOODLUCK LUCK BYE",
    kindness = "SMILE SHY HAPPY BLINK WINK CHARM AWE WELCOME BLUSH",
    joke = "CHUCKLE GIGGLE JOKE JK TEASE BOOP RUFFLE PUNCH PINCH BONK HIGHFIVE POKE TICKLE",
    mockery = "LAUGH MOCK ROFL SCOFF SNICKER SMIRK GRIN ROLLEYES SNORT CACKLE GOLFCLAP PITY EMBARRASS FAIL BLAME FACEPALM CHICKEN GLOAT GUFFAW HEADACHE",
    praise = "PRAISE CHEER CLAP CONGRATULATE COMMEND VICTORY YW AMAZE APPLAUD DING ENCOURAGE PROUD WHOA",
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

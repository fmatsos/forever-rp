local _, FRP = ...

-- Gesture library (docs/conception.md 3.4). Every line is said with /e: the game puts the character's name first,
-- so a line starts with a verb, in the present, third person (rendering rule 8). It never repeats an emote's
-- own text: a gesture is either a line (/e) or a game emote, never both.
-- Markup: {masculine|feminine} agrees with the target, [masculine|feminine] with one's own character.
-- Variables: {cible} (the target's first name), {salutation} (good morning / good evening), {lieu} (where).
-- icon: the emote token whose icon (EmoteIcons.lua) shows the gesture above the target's name.

FRP.TONES = { "noble", "rustre", "mysterious", "jovial" }
FRP.TONE_LABELS = {
    noble = { fr = "Noble", en = "Noble" }, rustre = { fr = "Rustre", en = "Rough" },
    mysterious = { fr = "Mystérieux", en = "Mysterious" }, jovial = { fr = "Jovial", en = "Jovial" },
}

FRP.GESTURES = {
    present = { icon = "INTRODUCE", label = { fr = "Se présenter", en = "Introduce" }, lines = {
        noble = { fr = { "s'incline avec courtoisie devant {cible} et se présente.",
                         "porte la main à son cœur et salue {cible} avec déférence." },
                  en = { "bows courteously to {cible} and introduces [himself|herself].",
                         "places a hand over [his|her] heart and greets {cible} with deference." } },
        rustre = { fr = { "tend une main calleuse à {cible}, sans façons.",
                          "hoche le menton vers {cible} : « Salut, {l'ami|l'amie}. »" },
                   en = { "offers {cible} a calloused hand, without ceremony.",
                          "jerks [his|her] chin at {cible}: \"Hey there, friend.\"" } },
        mysterious = { fr = { "incline légèrement la tête vers {cible}, sans dire son nom.",
                              "observe {cible} un instant, puis {le|la} salue d'un geste mesuré." },
                       en = { "tilts [his|her] head slightly toward {cible}, without giving a name.",
                              "studies {cible} for a moment, then greets {him|her} with a measured gesture." } },
        jovial = { fr = { "salue {cible} d'un grand sourire et se présente volontiers.",
                          "s'avance vers {cible}, la main tendue et l'air [ravi|ravie]." },
                   en = { "greets {cible} with a broad smile and gladly introduces [himself|herself].",
                          "steps toward {cible}, hand outstretched, clearly delighted." } },
    } },
    greet = { icon = "WAVE", label = { fr = "Saluer", en = "Greet" }, lines = {
        noble = { fr = { "salue {cible} d'un signe de tête respectueux.", "s'incline brièvement : « {salutation}, {cible}. »" },
                  en = { "greets {cible} with a respectful nod.", "bows briefly: \"{salutation}, {cible}.\"" } },
        rustre = { fr = { "lève une main vers {cible} : « {salutation} ! »", "grogne un salut à l'adresse de {cible}." },
                   en = { "raises a hand at {cible}: \"{salutation}!\"", "grunts a greeting in {cible}'s direction." } },
        mysterious = { fr = { "adresse à {cible} un signe discret.", "salue {cible} d'un regard, sans un mot." },
                       en = { "gives {cible} a discreet sign.", "greets {cible} with a glance, without a word." } },
        jovial = { fr = { "fait de grands signes à {cible} : « {salutation} ! »", "salue {cible} avec entrain." },
                   en = { "waves broadly at {cible}: \"{salutation}!\"", "greets {cible} cheerfully." } },
    } },
    friend = { icon = "HUG", label = { fr = "Retrouvailles", en = "Welcome back" }, lines = {
        noble = { fr = {
                "accueille {cible} avec chaleur, [heureux|heureuse] de {le|la} revoir.",
                "pose une main sur l'épaule de {cible} : « Votre présence me réjouit. »",
                "s'avance vers {cible}, le visage soudain moins grave." },
                  en = {
                "welcomes {cible} warmly, glad to see {him|her} again.",
                "rests a hand on {cible}'s shoulder: \"It gladdens me to see you.\"",
                "steps toward {cible}, [his|her] face suddenly less stern." } },
        rustre = { fr = {
                "donne une franche accolade à {cible} : « Te revoilà ! »",
                "bouscule {cible} de l'épaule, l'air content : « Toujours en vie, toi ? »",
                "grommelle, mais son œil s'éclaire en voyant {cible}." },
                   en = {
                "gives {cible} a hearty slap on the back: \"There you are!\"",
                "bumps {cible} with a shoulder, looking pleased: \"Still alive, are you?\"",
                "grumbles, but [his|her] eyes light up at the sight of {cible}." } },
        mysterious = { fr = {
                "esquisse un rare sourire en reconnaissant {cible}.",
                "s'approche de {cible} sans bruit : « Je savais que nos chemins se recroiseraient. »",
                "adresse à {cible} un regard entendu, comme on partage un secret." },
                       en = {
                "allows [himself|herself] a rare smile on recognising {cible}.",
                "draws near {cible} without a sound: \"I knew our paths would cross again.\"",
                "gives {cible} a knowing look, as if sharing a secret." } },
        jovial = { fr = {
                "ouvre grand les bras en voyant {cible} : « {salutation}, vieille branche ! »",
                "éclate de rire en apercevant {cible} : « Ah, la journée s'annonce bien ! »",
                "accourt vers {cible} : « Alors, quelles nouvelles de la route ? »" },
                   en = {
                "throws [his|her] arms wide at the sight of {cible}: \"{salutation}, old friend!\"",
                "bursts out laughing on spotting {cible}: \"Ah, this day is looking up!\"",
                "hurries over to {cible}: \"So, what news from the road?\"" } },
    } },
    toast = { icon = "DRINK", label = { fr = "Lever son verre", en = "Raise a glass" }, lines = {
        noble = { fr = {
                "lève son verre en l'honneur de {cible}.",
                "incline sa coupe vers {cible} : « À votre santé, et à celle des vôtres. »",
                "invite {cible} à partager sa table et lui sert à boire." }, en = {
                "raises [his|her] glass in {cible}'s honour.",
                "tilts [his|her] cup toward {cible}: \"To your health, and to your kin.\"",
                "invites {cible} to share [his|her] table and pours a drink." } },
        rustre = { fr = {
                "cogne sa chope contre celle de {cible} : « À la tienne ! »",
                "fait glisser une chope vers {cible} : « Bois, ça réchauffe. »",
                "vide sa chope d'un trait et s'essuie la bouche du revers de la main." },
                   en = {
                "knocks [his|her] tankard against {cible}'s: \"Cheers!\"",
                "slides a tankard over to {cible}: \"Drink, it warms you up.\"",
                "drains [his|her] tankard in one go and wipes [his|her] mouth." } },
        mysterious = { fr = {
                "lève son verre vers {cible}, sans {le|la} quitter des yeux.",
                "fait tourner son verre entre ses doigts en observant {cible}.",
                "trinque du bout du verre avec {cible} : « Aux absents. »" },
                       en = {
                "raises [his|her] glass to {cible} without looking away.",
                "turns [his|her] glass between [his|her] fingers while watching {cible}.",
                "touches glasses with {cible}: \"To absent friends.\"" } },
        jovial = { fr = {
                "trinque avec {cible} : « À la vôtre, et à la prochaine tournée ! »",
                "tape sur la table : « Une tournée pour {cible}, c'est moi qui régale ! »",
                "entonne une chanson à boire et fait signe à {cible} de reprendre en chœur." },
                   en = {
                "clinks glasses with {cible}: \"Here's to you, and to the next round!\"",
                "slaps the table: \"A round for {cible}, it's on me!\"",
                "strikes up a drinking song and waves {cible} to join in." } },
    } },
    battle = { icon = "ROAR", label = { fr = "Avant le combat", en = "Before the fight" }, lines = {
        noble = { fr = {
                "dégaine et adresse un signe à {cible} : « Restons ensemble. »",
                "ajuste son armure et se place aux côtés de {cible}.",
                "regarde {cible} droit dans les yeux : « Quoi qu'il advienne, tenez bon. »" },
                  en = {
                "draws [his|her] weapon and signals {cible}: \"Stay close.\"",
                "adjusts [his|her] armour and takes a place beside {cible}.",
                "looks {cible} straight in the eye: \"Whatever comes, stand firm.\"" } },
        rustre = { fr = {
                "fait craquer ses jointures : « On va leur montrer ! »",
                "crache dans ses mains et empoigne son arme.",
                "donne un coup de coude à {cible} : « Reste derrière si t'as peur. »" },
                   en = {
                "cracks [his|her] knuckles: \"Let's show them!\"",
                "spits in [his|her] palms and grips [his|her] weapon.",
                "elbows {cible}: \"Stay behind if you're scared.\"" } },
        mysterious = { fr = {
                "se fond dans l'ombre, [prêt|prête] à frapper.",
                "ferme les yeux un instant et murmure quelques mots pour [lui|elle]-même.",
                "tend l'oreille, puis souffle à {cible} : « Ils sont proches. »" }, en = {
                "melts into the shadows, ready to strike.",
                "closes [his|her] eyes for a moment and murmurs a few words.",
                "listens, then whispers to {cible}: \"They are close.\"" } },
        jovial = { fr = {
                "lance un clin d'œil à {cible} : « Le premier qui tombe paie la tournée ! »",
                "fait tournoyer son arme : « Allons, ça va nous dégourdir les jambes ! »",
                "sifflote en vérifiant ses sangles et sourit à {cible}." },
                   en = {
                "winks at {cible}: \"First to fall buys the round!\"",
                "twirls [his|her] weapon: \"Come on, it'll stretch our legs!\"",
                "whistles while checking [his|her] straps and grins at {cible}." } },
    } },
    victory = { icon = "CHEER", label = { fr = "Après le combat", en = "After the fight" }, lines = {
        noble = { fr = {
                "essuie sa lame et salue {cible} : « Bien combattu. »",
                "s'incline devant {cible} : « Ce fut un honneur de lutter à vos côtés. »",
                "reprend son souffle et s'assure que {cible} n'est pas {blessé|blessée}." },
                  en = {
                "wipes [his|her] blade and salutes {cible}: \"Well fought.\"",
                "bows to {cible}: \"It was an honour to fight beside you.\"",
                "catches [his|her] breath and makes sure {cible} is unharmed." } },
        rustre = { fr = {
                "pose un pied sur le butin : « Pas mal, hein ? »",
                "s'essuie le front d'un revers de manche : « J'ai connu pire. »",
                "décoche une bourrade amicale à {cible}." }, en = {
                "plants a foot on the spoils: \"Not bad, eh?\"",
                "wipes [his|her] brow with a sleeve: \"I've seen worse.\"",
                "lands a friendly punch on {cible}'s shoulder." } },
        mysterious = { fr = {
                "rengaine sans un mot, un fin sourire aux lèvres.",
                "contemple le champ de bataille en silence.",
                "nettoie sa lame avec soin, le regard ailleurs." },
                       en = {
                "sheathes [his|her] weapon without a word, a thin smile on [his|her] lips.",
                "gazes at the battlefield in silence.",
                "cleans [his|her] blade with care, eyes elsewhere." } },
        jovial = { fr = {
                "lève le poing vers {cible} en riant : « Encore une victoire ! »",
                "époussette ses habits : « Et pas une égratignure ! Ou presque. »",
                "applaudit {cible} à tout rompre : « Voilà qui mérite une chanson ! »" },
                   en = {
                "raises a fist at {cible}, laughing: \"Another victory!\"",
                "dusts [himself|herself] off: \"Not a scratch! Well, almost.\"",
                "applauds {cible} wildly: \"Now that deserves a song!\"" } },
    } },
    thanks = { icon = "THANK", label = { fr = "Remercier", en = "Thank" }, lines = {
        noble = { fr = {
                "remercie {cible} d'une inclinaison de tête.",
                "pose la main sur son cœur : « Je vous suis redevable, {cible}. »",
                "serre la main de {cible} avec gravité : « Je n'oublierai pas. »" }, en = {
                "thanks {cible} with a bow of the head.",
                "places a hand over [his|her] heart: \"I am in your debt, {cible}.\"",
                "gravely shakes {cible}'s hand: \"I will not forget this.\"" } },
        rustre = { fr = {
                "tape sur l'épaule de {cible} : « Merci, hein. »",
                "se gratte la nuque : « Bon… je t'en dois une. »",
                "marmonne quelque chose qui ressemble à un merci." }, en = {
                "claps {cible} on the shoulder: \"Thanks, eh.\"",
                "scratches the back of [his|her] neck: \"Right... I owe you one.\"",
                "mumbles something that sounds like thanks." } },
        mysterious = { fr = {
                "murmure un remerciement à {cible}.",
                "croise le regard de {cible} : « Un jour, je vous rendrai cela. »",
                "incline la tête devant {cible}, une main sur la poitrine." }, en = {
                "murmurs [his|her] thanks to {cible}.",
                "meets {cible}'s gaze: \"One day, I shall repay this.\"",
                "bows [his|her] head to {cible}, a hand on [his|her] chest." } },
        jovial = { fr = {
                "remercie chaleureusement {cible}.",
                "secoue la main de {cible} avec enthousiasme : « Mille mercis ! »",
                "sourit jusqu'aux oreilles : « {cible}, vous êtes une perle ! »" }, en = {
                "thanks {cible} warmly.",
                "pumps {cible}'s hand with enthusiasm: \"A thousand thanks!\"",
                "grins from ear to ear: \"{cible}, you are a treasure!\"" } },
    } },
    farewell = { icon = "BYE", label = { fr = "Prendre congé", en = "Take leave" }, lines = {
        noble = { fr = {
                "prend congé de {cible} avec courtoisie.",
                "salue {cible} une dernière fois : « Que la route vous soit douce. »",
                "s'incline devant {cible} : « Nos routes se séparent ici. Portez-vous bien. »" }, en = {
                "takes leave of {cible} courteously.",
                "salutes {cible} one last time: \"May the road be kind to you.\"",
                "bows to {cible}: \"Here our roads part. Fare you well.\"" } },
        rustre = { fr = {
                "lève la main : « Allez, à la revoyure ! »",
                "remet son sac sur l'épaule : « Bon, c'est pas tout ça, mais j'ai à faire. »",
                "tourne les talons, une main levée en guise d'adieu à {cible}." }, en = {
                "raises a hand: \"Right, see you around!\"",
                "shoulders [his|her] pack: \"Well, I've got things to do.\"",
                "turns on [his|her] heel, one hand raised in farewell to {cible}." } },
        mysterious = { fr = {
                "s'éloigne sans bruit, après un dernier regard à {cible}.",
                "rabat sa capuche : « Nous nous reverrons, {cible}. »",
                "recule d'un pas, salue {cible} et reprend sa route sans se retourner." },
                       en = {
                "slips away quietly after a last glance at {cible}.",
                "pulls up [his|her] hood: \"We shall meet again, {cible}.\"",
                "takes a step back, nods to {cible} and walks on without looking back." } },
        jovial = { fr = {
                "salue {cible} : « Bonne route, et que la chance vous sourie ! »",
                "agite la main jusqu'à perdre {cible} de vue.",
                "serre {cible} dans ses bras : « Et tâchez de rester en un seul morceau ! »" },
                   en = {
                "waves to {cible}: \"Safe travels, and good luck!\"",
                "keeps waving until {cible} is out of sight.",
                "hugs {cible}: \"And try to stay in one piece!\"" } },
    } },
    npc = { icon = "BOW", label = { fr = "Saluer", en = "Greet" }, lines = {
        noble = { fr = {
                "s'incline poliment devant {cible}.",
                "salue {cible} avec les égards dus à son rang.",
                "incline la tête : « {salutation}, {cible}. Je ne vous dérange pas, j'espère ? »" }, en = {
                "bows politely to {cible}.",
                "greets {cible} with all due courtesy.",
                "inclines [his|her] head: \"{salutation}, {cible}. I hope I am not disturbing you?\"" } },
        rustre = { fr = {
                "salue {cible} d'un hochement de tête.",
                "s'accoude devant {cible} : « {salutation}. Alors, quoi de neuf ? »",
                "se racle la gorge pour attirer l'attention de {cible}." }, en = {
                "gives {cible} a nod.",
                "leans in front of {cible}: \"{salutation}. So, what's new?\"",
                "clears [his|her] throat to get {cible}'s attention." } },
        mysterious = { fr = {
                "salue {cible} d'un geste bref.",
                "s'arrête devant {cible} et attend, sans un mot.",
                "jette un œil alentour, puis se penche vers {cible}." }, en = {
                "greets {cible} with a brief gesture.",
                "stops before {cible} and waits, without a word.",
                "glances around, then leans toward {cible}." } },
        jovial = { fr = {
                "adresse un sourire avenant à {cible}.",
                "lance un joyeux « {salutation} ! » à {cible}.",
                "s'approche de {cible} : « Belle journée pour bavarder, pas vrai ? »" }, en = {
                "gives {cible} a friendly smile.",
                "throws {cible} a cheerful \"{salutation}!\"",
                "walks up to {cible}: \"Fine day for a chat, isn't it?\"" } },
    } },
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

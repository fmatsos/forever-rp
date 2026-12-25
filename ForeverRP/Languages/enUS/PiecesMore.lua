local _, FRP = ...
if FRP.lang ~= "en" then return end          -- in enUS only

-- English: more acts and speeches for a toast, a victory, thanks and a farewell. Same format as Pieces.lua.

local add = FRP.addPieces("en")

---------------------------------------------------------------- Noble
add("noble", "toast", "acts", {
    { "holds [his|her] cup to [his|her] heart and bows [his|her] head to {target}", nil, nil, "hand mug head eyes" },
    { "offers [his|her] own cup to {target} for the first sip", nil, "outofreach", "hand mug" },
    { "turns to face {target} squarely and drinks in {his|her} honor", nil, nil, "body mug eyes" },
    { "lifts [his|her] cup with both hands toward {target}", nil, nil, "hand mug" },
    { "draws off [his|her] glove before lifting a cup to {target}", "gloves", nil, "hand mug", w = 2 },
    { "lays [his|her] shield aside to drink to {target}", "shield", "mounted", "body hand mug", w = 2 },
    { "pours the first drops to the earth and drinks to {target}", "outdoors", "mounted", "hand mug", w = 2 },
    { "calls for silence at the table and drinks to {target}", "inn", "mounted", "voice mug", w = 2 },
})
add("noble", "toast", "speech", {
    { "May your name always be spoken kindly." },
    { "I drink to your good heart.", nil, "undead" },
    { "Let us drink to promises that were kept." },
    { "To those who wait for us at home." },
    { "To a new face. May you always find a place at my table.", "stranger", "npc", w = 2 },
    { "To the years you have seen, and what they taught you.", "seasoned", nil, w = 2 },
    { "Your eagerness gives me hope. I drink to it.", "younger", nil, w = 2 },
    { "Here is to the morning, and to what we make of it.", "morning", nil, w = 2 },
})
add("noble", "victory", "acts", {
    { "stands aside so that {target} may claim the honors of victory", nil, "mounted", "body" },
    { "stands tall and gives {target} a soldier's salute", nil, "mounted", "hand body" },
    { "inclines [his|her] head to {target} as to an equal in arms", nil, nil, "head" },
    { "extends an open hand to {target} in comradeship", nil, "outofreach", "hand" },
    { "raises [his|her] blade upright before {target}", "sword", nil, "hand", w = 3 },
    { "grounds [his|her] staff and bows to {target}", "staff", "mounted", "hand body", w = 3 },
    { "removes [his|her] helmet and salutes {target}", "helmet", nil, "hand head", w = 2 },
    { "taps [his|her] shield once in salute to {target}", "shield", nil, "hand", w = 2 },
})
add("noble", "victory", "speech", {
    { "Victory is ours, and you had a great part in it." },
    { "I would gladly fight at your side again." },
    { "Courage such as yours is not often seen." },
    { "We held together. That made all the difference." },
    { "You stood as firm as the armor you wear.", "armored", nil, w = 2 },
    { "Our guild may be proud of you.", "guild", "npc", w = 2 },
    { "We have shared many days, and you have never failed me.", "companion", "npc", w = 3 },
    { "You fought through the dark as if it were noon.", "night", nil, w = 2 },
})
add("noble", "thanks", "acts", {
    { "rises to [his|her] full height and thanks {target} formally", nil, "mounted", "body voice" },
    { "presses both palms together and bows [his|her] head to {target}", nil, nil, "hand head eyes" },
    { "steps back and salutes {target} in gratitude", nil, "mounted", "body hand" },
    { "speaks solemn words of thanks to {target}", nil, nil, "voice" },
    { "lowers [his|her] sword point to the ground before {target} in thanks", "sword", "mounted", "hand body", w = 2 },
    { "goes down on one knee to thank {target}", "liked", "mounted", "body", w = 2 },
    { "rises from the table and bows to {target} in thanks", "inn", "mounted npc", "body", w = 3 },
    { "shields {target} from the rain with [his|her] cloak in thanks", "rain cloak", "mounted outofreach npc", "hand body rain", w = 3 },
})
add("noble", "thanks", "speech", {
    { "I am more touched than I can easily say." },
    { "You have done me a true service." },
    { "Words are a poor payment, yet they are sincerely meant." },
    { "May such kindness find its way back to you." },
    { "That was nobly done, and so early on your road. Thank you.", "younger", nil, w = 2 },
    { "I see that wisdom and kindness came to you together. Thank you.", "seasoned", nil, w = 2 },
    { "We had never met, and yet you did me this kindness. Thank you.", "stranger", "npc", w = 2 },
    { "You are as patient with me as with your beasts. Thank you.", "stables", nil, w = 3 },
})
add("noble", "farewell", "acts", {
    { "raises a hand high in farewell to {target} and holds it there", nil, nil, "hand" },
    { "sweeps an open hand wide to wish {target} farewell", nil, nil, "hand" },
    { "speaks a solemn blessing of parting over {target}", nil, nil, "voice" },
    { "holds {target}'s gaze a moment before taking [his|her] leave", nil, nil, "eyes" },
    { "sweeps [his|her] cloak about [himself|herself] and bids {target} adieu", "cloak", nil, "hand body", w = 2 },
    { "touches [his|her] helmet in a parting salute to {target}", "helmet", nil, "hand head", w = 2 },
    { "lifts [his|her] sword hilt to [his|her] lips to bid {target} farewell", "sword", nil, "hand face", w = 3 },
    { "clasps {target}'s hand between both of [his|her] own in farewell", "companion", "mounted outofreach npc", "hand contact", w = 2 },
})
add("noble", "farewell", "speech", {
    { "I wish you every good thing." },
    { "Until fate is kind enough to cross our paths again." },
    { "Remember that you have a friend in me.", nil, "npc" },
    { "It is time. Be well." },
    { "May the morning treat you gently. Farewell.", "morning", nil, w = 2 },
    { "Should you have need of me, send word through the guild.", "guild", "npc", w = 2 },
    { "Your years have much to teach. I hope to learn from them.", "seasoned", nil, w = 2 },
    { "May your coffers and your word stay equally sound.", "banker", nil, w = 3 },
})

---------------------------------------------------------------- Rough
add("rough", "toast", "acts", {
    { "thumps [his|her] mug twice on [his|her] chest at {target}", nil, nil, "hand mug" },
    { "jerks [his|her] mug at {target} and takes a long swallow", nil, nil, "hand mug" },
    { "throws an arm round {target}'s shoulders and raises a mug", nil, "mounted outofreach npc", "body contact mug" },
    { "wipes the rim on [his|her] sleeve and passes the drink to {target}", nil, "outofreach", "hand mug" },
    { "bites off a glove and grabs a mug to toast {target}", "gloves", nil, "hand voice mug", w = 2 },
    { "plants a boot on the bench and roars a toast to {target}", "inn boots", "mounted selftauren selftroll", "body voice mug", w = 2 },
    { "blows the snow off [his|her] mug and drinks to {target}", "snow", nil, "voice mug snow", w = 3 },
    { "pours a splash on [his|her] axe and drinks the rest to {target}", "axe", nil, "hand mug", w = 2 },
})
add("rough", "toast", "speech", {
    { "Here's to you, you stubborn lump." },
    { "Wet your whistle. You've earned nothing, but go on." },
    { "May the bad days be short ones." },
    { "No fancy words. Drink." },
    { "To the newest face I don't mind looking at.", "stranger", "npc", w = 2 },
    { "A dwarf's table is a fine place for an elf to be.", "dwarf selfelf", nil, w = 2 },
    { "To hammer, tongs, and a thumb that's still whole.", "smithing", nil, w = 2 },
    { "Morning drinks don't count. Everybody knows that.", "morning", nil, w = 2 },
})
add("rough", "victory", "acts", {
    { "bumps [his|her] forehead against {target}'s with a growl", nil, "mounted outofreach npc", "head contact voice" },
    { "lets out a hoarse cheer and points at {target}", nil, nil, "voice hand" },
    { "spits to one side and winks at {target}", nil, "selfundead", "face", weak = true },
    { "throws both arms wide and roars at {target}", nil, nil, "hand voice body" },
    { "wipes [his|her] blade clean and grins in triumph at {target}", "sword", nil, "hand face", w = 2 },
    { "raises [his|her] mace high and hollers at {target}", "mace", nil, "hand voice", w = 3 },
    { "drops [his|her] shield and lets out a whoop at {target}", "shield", "mounted", "hand voice", w = 2 },
    { "hooks [his|her] thumbs in [his|her] belt and gives {target} a proud nod", "belt", nil, "hand head face", w = 2, weak = true },
})
add("rough", "victory", "speech", {
    { "Ha! Done and dusted." },
    { "Knew we'd manage. Mostly." },
    { "You hit, I hit, they drop. Simple." },
    { "Nobody ran. Good enough for me." },
    { "Stout work, that. Stout as they come.", "dwarf", nil, w = 2 },
    { "You bite hard. Remind me not to cross you.", "gnome", "selfshort", w = 2 },
    { "Us lot don't lose. Told you.", "guild", "npc", w = 2 },
    { "In the dark and all. Not bad.", "night", nil, w = 2 },
})
add("rough", "thanks", "acts", {
    { "thumps a fist to [his|her] chest and points at {target}", nil, nil, "hand" },
    { "clears [his|her] throat and thanks {target} without looking up", nil, "selfundead", "voice eyes" },
    { "holds out [his|her] flask to {target} by way of thanks", nil, "outofreach", "hand mug" },
    { "gives {target} the smallest bow [he|she] can get away with in thanks", nil, "mounted", "body" },
    { "tugs off [his|her] glove and offers {target} a callused hand", "gloves", "outofreach", "hand", w = 2 },
    { "shoves the best seat at the fire toward {target} by way of thanks", "inn", "mounted npc", "body", w = 2 },
    { "raps [his|her] own helmet with [his|her] knuckles and nods thanks to {target}", "helmet", nil, "hand head", w = 2 },
    { "kicks at the snow and grumbles [his|her] thanks to {target}", "snow boots", "mounted", "body voice snow", w = 3 },
})
add("rough", "thanks", "speech", {
    { "Cheers for that." },
    { "Saved me a heap of bother, you did." },
    { "Ta. Now quit looking so pleased." },
    { "That was handsome of you, and I ain't one to gush." },
    { "Good lad. Thanks.", "younger man", "npc", w = 2 },
    { "Guild looks after its own, eh? Thanks.", "guild", "npc", w = 2 },
    { "You've had my back, same as ever. Thanks.", "companion", "npc", w = 3 },
    { "Your prices ain't half bad. Ta.", "merchant", nil, w = 3 },
})
add("rough", "farewell", "acts", {
    { "slaps [his|her] thigh and tells {target} [he|she] is off", nil, nil, "hand voice" },
    { "throws {target} a lazy salute and turns [his|her] back", nil, "mounted", "hand body eyes gone", mute = true },
    { "jabs a thumb over [his|her] shoulder and nods goodbye to {target}", nil, nil, "hand head" },
    { "bawls a farewell at {target}", nil, nil, "voice" },
    { "hitches up [his|her] belt and tells {target} so long", "belt", nil, "hand voice", w = 2 },
    { "slings [his|her] axe on [his|her] shoulder and grunts goodbye to {target}", "axe", "selfelf", "hand voice", w = 2 },
    { "yanks [his|her] hood down low and grumbles so long to {target}", "hood rain", nil, "hand voice rain", w = 3 },
    { "drains the dregs and slaps the table as a goodbye to {target}", "inn", "mounted", "hand mug", w = 2 },
})
add("rough", "farewell", "speech", {
    { "Off you pop, then." },
    { "Mind how you go." },
    { "Don't let the clever ones talk you into nothing." },
    { "That's me done. Ta-ra." },
    { "Off you go, then. Mind yourself.", "younger", "npc", w = 2 },
    { "Keep them old boots moving. So long.", "seasoned", "npc undead", w = 2 },
    { "Early start beats a late one. See ya.", "morning", "npc", w = 2 },
    { "Hook me something big next time.", "fisher", nil, w = 3 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", "toast", "acts", {
    { "traces a sign over [his|her] drink and offers it up to {target}", nil, nil, "hand mug" },
    { "gazes at {target} over the brim and drinks without blinking", nil, nil, "eyes mug" },
    { "whispers {target}'s name into [his|her] cup before drinking", nil, nil, "voice mug" },
    { "taps one nail twice on [his|her] cup and tips it toward {target}", nil, "selftauren", "hand mug" },
    { "drinks to {target} from the shadow of [his|her] hood", "hood", nil, "face mug", w = 2 },
    { "stirs [his|her] drink with a dagger and salutes {target} with it", "dagger", nil, "hand mug", w = 3 },
    { "turns [his|her] back to the room and drinks to {target} and no one else", "inn", "mounted", "body mug", w = 2 },
    { "holds [his|her] cup up to the night sky and then to {target}", "night outdoors", nil, "hand mug", w = 2 },
})
add("mysterious", "toast", "speech", {
    { "To the question you will not ask." },
    { "Some doors are best left shut. To those." },
    { "May we both be underestimated." },
    { "To whatever you are keeping from me." },
    { "A stranger's health. It may matter one day.", "stranger", "npc", w = 2 },
    { "To oaths sworn under a banner, and what was left out of them.", "guild", "npc", w = 2 },
    { "Herbs remember who picked them. To that.", "herbs", nil, w = 2 },
    { "Drink to the dawn, which pretends nothing happened.", "morning", nil, w = 2 },
})
add("mysterious", "victory", "acts", {
    { "lays a finger to [his|her] lips and nods to {target}", nil, nil, "hand head face" },
    { "raises an empty hand to {target} and slowly closes it into a fist", nil, nil, "hand" },
    { "tallies something on [his|her] fingers and then points to {target}", nil, nil, "hand" },
    { "taps [his|her] knuckles once against {target}'s arm in triumph", nil, "mounted outofreach npc", "hand contact" },
    { "draws [his|her] hood lower and salutes {target}", "hood", nil, "hand face", w = 2 },
    { "twirls [his|her] dagger once and points the hilt at {target}", "dagger", nil, "hand", w = 3 },
    { "rests both hands on [his|her] staff and nods to {target}", "staff", nil, "hand head", w = 2, weak = true },
    { "folds [his|her] cloak close and regards {target} with approval", "cloak", nil, "body eyes", w = 2, weak = true },
})
add("mysterious", "victory", "speech", {
    { "Remember exactly how this went. Someone may ask." },
    { "Curious. We are still here." },
    { "You and I will keep the details to ourselves." },
    { "That was the easy part." },
    { "Stone does not yield, and neither did you.", "dwarf", nil, w = 2 },
    { "The loa were watching you, I suspect.", "troll", nil, w = 2 },
    { "A stranger, and yet you knew where to stand.", "stranger", "npc", w = 2 },
    { "Night hides much. Not your skill.", "night", nil, w = 2 },
})
add("mysterious", "thanks", "acts", {
    { "touches a finger to [his|her] temple in thanks to {target}", nil, nil, "hand head" },
    { "closes [his|her] eyes and dips [his|her] chin in gratitude to {target}", nil, nil, "eyes head" },
    { "speaks a word of thanks so low only {target} can catch it", nil, "outofreach", "voice" },
    { "turns an open palm upward to {target} in thanks", nil, nil, "hand" },
    { "draws back [his|her] hood just long enough to thank {target}", "hood", nil, "hand face", w = 2 },
    { "offers {target} the hilt of [his|her] dagger in token of a debt", "dagger", "outofreach", "hand", w = 3 },
    { "slips the barkeep a coin for {target}'s next drink in quiet thanks", "inn", "mounted npc", "hand", w = 2 },
    { "sweeps [his|her] cloak aside and bows to {target} in gratitude", "cloak", "mounted", "hand body", w = 2 },
})
add("mysterious", "thanks", "speech", {
    { "Few surprise me. You managed it." },
    { "There is a mark beside your name now. A good one." },
    { "I will not ask what it cost you. Thank you." },
    { "We never spoke of this. Still, thank you." },
    { "Strangers are seldom kind without a price. Thank you.", "stranger", "npc", w = 2 },
    { "Long years have taught you when to help. Thank you.", "seasoned", nil, w = 2 },
    { "Much passes under your roof. Thank you for your silence.", "innkeeper", nil, w = 3 },
    { "The night owes you, and so do I.", "night", nil, w = 2 },
})
add("mysterious", "farewell", "acts", {
    { "shows {target} an empty palm and takes [his|her] leave", nil, nil, "hand" },
    { "whispers something in parting and leaves {target} to puzzle it out", nil, nil, "voice gone", mute = true },
    { "draws a small sign of parting in the air before {target}", nil, nil, "hand" },
    { "looks past {target} and then bids {him|her} a quiet goodbye", nil, nil, "eyes voice" },
    { "draws [his|her] cloak shut and murmurs farewell to {target}", "cloak", nil, "hand voice", w = 2 },
    { "lets [his|her] hood shadow [his|her] face as [he|she] takes leave of {target}", "hood", nil, "face", w = 2 },
    { "bids {target} goodbye and melts into the night before any answer comes", "night outdoors", "mounted", "voice body gone", w = 3, mute = true },
    { "leans close to breathe a farewell in {target}'s ear", "companion", "mounted outofreach npc selfundead", "body voice", w = 2 },
})
add("mysterious", "farewell", "speech", {
    { "Forget my face, if you can." },
    { "There are things I must see to. Alone." },
    { "Some tales must wait for another time." },
    { "Count your shadows as you go.", nil, "npc" },
    { "Dawn asks too many questions. I am leaving.", "morning", "npc", w = 2 },
    { "Trust the guild, though not all of it. Farewell.", "guild", "npc", w = 2 },
    { "Count it twice after I am gone. Farewell.", "banker", nil, w = 3 },
    { "Your best wares are never on the counter. Farewell.", "merchant", nil, w = 3 },
})

---------------------------------------------------------------- Jovial
add("jovial", "toast", "acts", {
    { "balances [his|her] mug on [his|her] head before drinking to {target}", nil, "mounted selftauren", "head mug" },
    { "drums on [his|her] mug and then raises it to {target}", nil, nil, "hand mug" },
    { "links elbows with {target} to drink crosswise", nil, "mounted outofreach npc", "body contact mug" },
    { "sings {target}'s name off key over a lifted mug", nil, nil, "voice mug" },
    { "pours a drink into [his|her] helmet and toasts {target} with it", "helmet", nil, "hand mug", w = 2 },
    { "clanks [his|her] mug on [his|her] shield to toast {target}", "shield", nil, "hand mug", w = 3 },
    { "stands on tiptoe to clink mugs with {target}", "selfshort", "mounted short", "body mug", w = 2 },
    { "catches a snowflake in [his|her] mug and drinks it to {target}", "snow outdoors", nil, "mug snow", w = 3 },
})
add("jovial", "toast", "speech", {
    { "To your wits! Sharp ones, if you ask me.", nil, "undead" },
    { "Quick, a toast, before I think of something sensible!" },
    { "May your boots be dry and your neighbors deaf!", nil, "selftauren selftroll tauren troll" },
    { "Raise it higher! No, that's far enough!" },
    { "New friend! Don't worry, the singing comes later.", "stranger", "npc", w = 2 },
    { "To our guild! The finest rabble I know!", "guild", "npc", w = 3 },
    { "A morning toast! I call it breakfast.", "morning", nil, w = 2 },
    { "Here's to fish that are exactly as big as I say!", "fishing", nil, w = 2 },
})
add("jovial", "victory", "acts", {
    { "hoists {target}'s arm high as if to present the winner", nil, "mounted outofreach npc", "hand contact" },
    { "crows like a rooster at {target}", nil, nil, "voice" },
    { "hums a little fanfare and points both hands at {target}", nil, nil, "voice hand" },
    { "pretends to pin a medal on {target}", nil, "outofreach npc", "hand" },
    { "drums a victory march on [his|her] shield for {target}", "shield", nil, "hand", w = 3 },
    { "tosses [his|her] helmet in the air and whoops at {target}", "helmet", "mounted", "hand voice head", w = 3 },
    { "swirls [his|her] cloak like a champion before {target}", "cloak", nil, "body hand", w = 2 },
    { "flexes [his|her] arms and waggles [his|her] eyebrows at {target}", "afterfight", nil, "hand face", w = 2 },
})
add("jovial", "victory", "speech", {
    { "We won! I'm as surprised as anyone!" },
    { "Somebody write this down! Spell my name right!" },
    { "I call that teamwork, and mostly mine!" },
    { "Quick, look heroic!" },
    { "Small legs, big win! Well done, us!", "gnome selfshort", nil, w = 2 },
    { "Look at you, winning fights already!", "younger", nil, w = 2 },
    { "Our guild never loses! We just win slowly!", "guild", "npc", w = 2 },
    { "Who needs sleep when you can win things?", "night", nil, w = 2 },
})
add("jovial", "thanks", "acts", {
    { "pretends to swoon with gratitude at {target}", nil, "selfundead mounted", "body face" },
    { "clasps both hands under [his|her] chin and beams at {target}", nil, nil, "hand face" },
    { "bounces on [his|her] heels and thanks {target} over and over", nil, "mounted selftauren selfundead", "body voice" },
    { "sings a tiny song of thanks to {target}", nil, nil, "voice" },
    { "bows so low in thanks to {target} that [his|her] helmet slides over [his|her] eyes", "helmet", "mounted", "body head eyes", w = 2 },
    { "spreads [his|her] cloak on the ground for {target} in thanks", "cloak outdoors", "mounted npc", "body hand", w = 3 },
    { "drags {target} into a little jig of thanks", "companion", "mounted outofreach npc selfundead selftauren selforc", "body contact", w = 3 },
    { "stands on a chair to cheer {target} in thanks", "inn", "mounted selftauren", "body voice", w = 2 },
})
add("jovial", "thanks", "speech", {
    { "Oh, you lovely creature! Thank you!", nil, "selforc selftauren" },
    { "I'd pay you in compliments! You have splendid elbows!" },
    { "Hooray for you! Truly!" },
    { "How kind! Now I'll have to be nice to someone!" },
    { "Helped by a perfect stranger! Perfect indeed!", "stranger", "npc", w = 2 },
    { "Thank you! New faces these days are marvelous!", "younger", nil, w = 2 },
    { "Your inn, your ale, your lovely face! Thank you!", "innkeeper", nil, w = 3 },
    { "My head's so full it may leak! Thank you!", "trainer", nil, w = 2 },
})
add("jovial", "farewell", "acts", {
    { "honks a goodbye at {target} through cupped hands", nil, nil, "hand voice" },
    { "waggles [his|her] fingers goodbye at {target}", nil, nil, "hand" },
    { "pretends to dab away a tear while bidding {target} goodbye", nil, "selfundead", "hand face voice" },
    { "calls a sing-song goodbye to {target}", nil, nil, "voice" },
    { "flaps [his|her] cloak like a flag to wave {target} goodbye", "cloak", nil, "hand body", w = 2 },
    { "lifts [his|her] helmet like a fine hat in farewell to {target}", "helmet", nil, "hand head", w = 2 },
    { "skips away waving both arms at {target}", "outdoors", "mounted selftauren selfundead", "body hand gone", w = 2, mute = true },
    { "rattles [his|her] mug in cheerful farewell to {target}", "inn", nil, "hand mug", w = 3 },
})
add("jovial", "farewell", "speech", {
    { "Ta-ta! I was never very good at leaving!" },
    { "Off I trot! Try to cope!", nil, "npc" },
    { "Keep smiling! It confuses people!" },
    { "Cheerio! Till we bump into each other again!" },
    { "Lovely meeting you! I'm keeping the memory!", "stranger", "npc", w = 2 },
    { "Bye, old hand! Don't outrun me!", "seasoned", "npc", w = 2 },
    { "Guard well! If anyone asks, I'm delightful!", "guard", nil, w = 3 },
    { "Morning's here and I'm off to meet it! Bye!", "morning", nil, w = 2 },
})

local _, FRP = ...

-- The feasts of the calendar, English. Same format as PiecesSituation.lua; every piece needs its feast.

local P = FRP.PIECES.en
local MEET = "greet friend"
local ALL = "greet friend toast battle victory thanks farewell"

local function add(tone, gestures, kind, pieces)
    for gesture in gestures:gmatch("%a+") do
        local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
        for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
    end
end

---------------------------------------------------------------- Rough
add("rustre", MEET, "acts", {
    { "gives {cible} a big Winter Veil wave", "voiledhiver", nil, "main", w = 4 },
    { "waves soot-smudged fingers at {cible}", "solstice", nil, "main", w = 4 },
    { "pulls a ghoulish face at {cible} by way of hello", "sanssaint", nil, "mine", w = 4 },
    { "jerks [his|her] chin at {cible} and tries not to look soppy", "amour", nil, "tete mine", w = 4 },
    { "salutes {cible} the way the little ones do", "enfants", nil, "main", w = 4 },
    { "flings both arms wide at {cible} like a bursting rocket", "artifices", "monte", "main corps", w = 4 },
    { "looks up from hunting for eggs to wave at {cible}", "jardin", "monte auberge ville", "main yeux", w = 4 },
    { "dips [his|her] head to {cible} as one would to an elder", "lunaire", nil, "tete", w = 4 },
    { "thumps a fist to [his|her] chest for the fallen and nods to {cible}", "moissons", nil, "main tete mine yeux corps", w = 4 },
    { "flourishes an imaginary prize from the Faire at {cible}", "sombrelune", nil, "main", w = 4 },
})
add("rustre", MEET, "speech", {
    { "Happy Winter Veil, you lump.", "voiledhiver", "pnj", w = 4 }, { "Greatfather Winter skipped my stocking again, I bet.", "voiledhiver", w = 4 },
    { "Winter Veil. Even I can't stay grumpy. Much.", "voiledhiver", w = 4 }, { "Watch for snowballs. Folk get ideas at Winter Veil.", "voiledhiver", w = 4 },
    { "Midsummer! Mind your eyebrows near them bonfires.", "solstice", w = 4 }, { "Midsummer, eh? I like a fire that's meant to be there.", "solstice", w = 4 },
    { "Big fires, loud folk. That's Midsummer done right.", "solstice", w = 4 }, { "Nothing like bonfire smoke in your clothes.", "solstice", w = 4 },
    { "Happy Hallow's End. Trick me and I bite.", "sanssaint", w = 4 }, { "Got any treats? Don't make me ask twice.", "sanssaint", "pnj", w = 4 },
    { "Seen a horseman missing his head? Me neither. So far.", "sanssaint", w = 4 }, { "Hallow's End. Trust no sweet you didn't unwrap.", "sanssaint", w = 4 },
    { "Love is in the Air. Don't get any on me.", "amour", w = 4 }, { "Everybody's gone soft. Blame the season.", "amour", w = 4 },
    { "Somebody handed you a love token yet?", "amour", "pnj", w = 4 }, { "All this mooning about. Gives me a rash.", "amour", "moimort", w = 4 },
    { "Children's Week. Watch your language, eh?", "enfants", w = 4 }, { "Little ones everywhere. Mind where you stomp.", "enfants", w = 4 },
    { "Them orphans ask more questions than a jailer.", "enfants", w = 4 }, { "Good week to be kind to a kid. Just saying.", "enfants", w = 4 },
    { "Fireworks on the hour. Try hearing yourself think.", "artifices", w = 4 }, { "Big bangs in the capitals. My kind of party.", "artifices", w = 4 },
    { "Fireworks! All that powder and nobody to fight.", "artifices", w = 4 }, { "Mind your head. What goes up comes down smoking.", "artifices", w = 4 },
    { "Noblegarden. Found any eggs, or just stepped on 'em?", "jardin", "pnj", w = 4 }, { "Eggs in the grass. Grown folk on their knees.", "jardin", w = 4 },
    { "Happy Noblegarden. Finders keepers.", "jardin", w = 4 }, { "I'd fight a gnome for a good egg. Nearly.", "jardin", "moignome gnome", w = 4 },
    { "Lunar Festival. Be nice to your elders, or else.", "lunaire", w = 4 }, { "Them druids sure know how to throw a feast.", "lunaire", w = 4 },
    { "Old folk get the honors this festival. About time.", "lunaire", w = 4 }, { "Got your coins of ancestry? Don't flash 'em about.", "lunaire", "pnj", w = 4 },
    { "Harvest Festival. Spare a thought for the ones who fell.", "moissons", w = 4 }, { "Eat hearty. Better folk than us paid for it.", "moissons", "moimort", w = 4 },
    { "Harvest time. I've a few names on my mind.", "moissons", w = 4 }, { "They laid a table for the fallen. Good on 'em.", "moissons", w = 4 },
    { "Darkmoon Faire's on. Hang on to your purse.", "sombrelune", w = 4 }, { "Been to the Faire? Them games are rigged, I swear.", "sombrelune", "pnj", w = 4 },
    { "Sayge'll tell your fortune. No promise you'll like it.", "sombrelune", w = 4 }, { "Silas Darkmoon's pitched his tents again.", "sombrelune", w = 4 },
})
add("rustre", "toast", "speech", {
    { "To Greatfather Winter, the old sack-hauler!", "voiledhiver", w = 4 }, { "Winter Veil! Drink up before someone wraps it.", "voiledhiver", w = 4 },
    { "To the bonfires! May they burn high.", "solstice", w = 4 }, { "Midsummer! Wet your throat, them fires are thirsty work.", "solstice", "moimort", w = 4 },
    { "To Hallow's End, and whatever's under the mask!", "sanssaint", w = 4 }, { "Drink up. It's probably not a trick.", "sanssaint", w = 4 },
    { "To love. Somebody's got to drink to it.", "amour", w = 4 }, { "Here's to whoever puts up with us.", "amour", w = 4 },
    { "To the little 'uns. Milk for them, ale for us.", "enfants", "moimort", w = 4 }, { "To the brats. May they grow up tougher than us.", "enfants", w = 4 },
    { "To loud skies and full mugs!", "artifices", w = 4 }, { "Bang! That's the whole toast.", "artifices", w = 4 },
    { "To eggs! Treasure that never bites back.", "jardin", w = 4 }, { "Noblegarden! Get cracking.", "jardin", w = 4 },
    { "To the old ones. They lasted, I'll give 'em that.", "lunaire", w = 4 }, { "To the elders, and may we get that wrinkly.", "lunaire", "moimort moielfe", w = 4 },
    { "To them as didn't come back.", "moissons", w = 4 }, { "The fallen. Drink, and no speeches.", "moissons", w = 4 },
    { "To the Faire, where my coin goes to die.", "sombrelune", w = 4 }, { "Darkmoon! Here's to winning something for once.", "sombrelune", w = 4 },
})
add("rustre", "farewell", "speech", {
    { "Off you go. No peeking at your presents.", "voiledhiver", w = 4 }, { "Have a fat Winter Veil.", "voiledhiver", w = 4 },
    { "Go on. Don't fall in a bonfire.", "solstice", w = 4 }, { "Enjoy the fires. Keep your breeches clear.", "solstice", w = 4 },
    { "Watch out for pumpkin heads.", "sanssaint", w = 4 }, { "Go get your treats. Save me one.", "sanssaint", w = 4 },
    { "Go find somebody to be soppy with.", "amour", w = 4 }, { "Off, before the love rubs off on me.", "amour", w = 4 },
    { "See you. Be somebody a kid can look up to.", "enfants", w = 4 }, { "Off you trot. Be good to them orphans.", "enfants", "pnj", w = 4 },
    { "Go catch the next volley.", "artifices", "matin jour", w = 4 }, { "Bye. Don't light anything you can't run from.", "artifices", w = 4 },
    { "Happy hunting. Them eggs won't find themselves.", "jardin", w = 4 }, { "Go on. Look under every tuft.", "jardin", w = 4 },
    { "Go pay your elders a visit.", "lunaire", w = 4 }, { "Good festival. Don't go getting old on me.", "lunaire", "pnj mort", w = 4 },
    { "Go well. Remember who got you here.", "moissons", w = 4 }, { "Off you go. Raise one for the fallen.", "moissons", w = 4 },
    { "Win me something at the Faire.", "sombrelune", "pnj", w = 4 }, { "Go on. Don't bet your boots at Darkmoon's.", "sombrelune", "moitauren", w = 4 },
})
add("rustre", "thanks", "speech", {
    { "Much obliged. Best Winter Veil present going.", "voiledhiver", w = 4 }, { "Thanks. May your fire never fizzle.", "solstice", w = 4 },
    { "Thanks. That's a treat, no trick.", "sanssaint", w = 4 }, { "Thanks. Don't make me go all mushy.", "amour", w = 4 },
    { "Thanks. A kid could learn from you.", "enfants", w = 4 }, { "Thanks! You're a proper rocket, you.", "artifices", w = 4 },
    { "Thanks. That beats finding an egg.", "jardin", w = 4 }, { "Thanks. Your elders raised you right.", "lunaire", w = 4 },
    { "Thanks. Folk who help, that's what we drink to.", "moissons", w = 4 }, { "Thanks. Beats any prize at the Faire.", "sombrelune", w = 4 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "offers {cible} a courtly Winter Veil bow", "voiledhiver", "monte", "corps", w = 4 },
    { "raises an open hand to {cible} in honor of the Midsummer flames", "solstice", nil, "main", w = 4 },
    { "greets {cible} with a playful Hallow's End flourish", "sanssaint", nil, "main", w = 4 },
    { "lays a hand over [his|her] breast and inclines [his|her] head to {cible}", "amour", "moimort", "main tete", w = 4 },
    { "bows to {cible} with the care of one whom children are watching", "enfants", "monte", "corps", w = 4 },
    { "sweeps a hand skyward and then lowers it toward {cible}", "artifices", nil, "main", w = 4 },
    { "salutes {cible} with all the dignity an egg hunt allows", "jardin", nil, "main", w = 4 },
    { "bows low to {cible} after the custom of honoring elders", "lunaire", "monte", "corps", w = 4 },
    { "bows [his|her] head to {cible} in remembrance of the fallen", "moissons", nil, "tete mine yeux corps", w = 4 },
    { "sweeps {cible} a showman's bow worthy of the Faire", "sombrelune", "monte", "corps", w = 4 },
})
add("noble", MEET, "speech", {
    { "A blessed Feast of Winter Veil to you.", "voiledhiver", w = 4 }, { "May Greatfather Winter remember your household.", "voiledhiver", w = 4 },
    { "Winter Veil bids us be jolly. I shall endeavor.", "voiledhiver", w = 4 }, { "May this season of gifts find you in good company.", "voiledhiver", w = 4 },
    { "A joyous Midsummer Fire Festival to you.", "solstice", w = 4 }, { "May the Midsummer flames light your path.", "solstice", w = 4 },
    { "The bonfires are a fine sight. May you share in their cheer.", "solstice", w = 4 }, { "In this season of merriment, I wish you joy.", "solstice", w = 4 },
    { "I wish you a merry Hallow's End.", "sanssaint", w = 4 }, { "This feast recalls a hard-won freedom. I honor it.", "sanssaint", w = 4 },
    { "May your treats be many and your tricks be gentle.", "sanssaint", w = 4 }, { "Beware of mischief. Hallow's End spares no dignity.", "sanssaint", w = 4 },
    { "Love is in the Air. May it treat you kindly.", "amour", w = 4 }, { "May someone dear remember you in this season.", "amour", w = 4 },
    { "Even the guards exchange gifts. A rare and gentle time.", "amour", "garde", w = 4 }, { "I wish you affection, freely given and well returned.", "amour", w = 4 },
    { "A happy Children's Week to you.", "enfants", w = 4 }, { "May every orphan find a kind hand this week.", "enfants", w = 4 },
    { "This week we owe the young our very best conduct.", "enfants", w = 4 }, { "A child's dream is a worthy charge. May we serve it.", "enfants", w = 4 },
    { "Azeroth celebrates. May you rejoice with it.", "artifices", w = 4 }, { "May the fireworks crown your festivities.", "artifices", w = 4 },
    { "The capitals set their skies alight. A splendid custom.", "artifices", w = 4 }, { "I wish you a bright and glorious celebration.", "artifices", w = 4 },
    { "The feast of Noblegarden has arrived. I wish you joy of it.", "jardin", w = 4 }, { "May your search for eggs be richly rewarded.", "jardin", w = 4 },
    { "A happy Noblegarden to you and yours.", "jardin", w = 4 }, { "Even a grave soul may stoop for a hidden egg.", "jardin", w = 4 },
    { "A wise and peaceful Lunar Festival to you.", "lunaire", w = 4 }, { "May the elders look upon you with favor.", "lunaire", w = 4 },
    { "Let us honor those whose years have taught them much.", "lunaire", w = 4 }, { "Moonglade remembers a great triumph. Let us rejoice.", "lunaire", w = 4 },
    { "In this Harvest Festival, let us remember the fallen.", "moissons", w = 4 }, { "May the heroes we have lost never want for remembrance.", "moissons", w = 4 },
    { "What we enjoy, others gave their lives to keep.", "moissons", w = 4 }, { "May your Harvest Festival bring gratitude and peace.", "moissons", w = 4 },
    { "The Darkmoon Faire is here. I wish you fortune at it.", "sombrelune", w = 4 }, { "Silas Darkmoon promises wonders. May you find them.", "sombrelune", w = 4 },
    { "Have you had your fortune from Sayge at the Faire?", "sombrelune", "pnj", w = 4 }, { "May your mind and nerve serve you well at the Faire.", "sombrelune", w = 4 },
})
add("noble", "toast", "speech", {
    { "To Winter Veil, and to every hearth that welcomes.", "voiledhiver", w = 4 }, { "To Greatfather Winter, and to generous hands.", "voiledhiver", w = 4 },
    { "To the flame of Midsummer. Long may it burn.", "solstice", w = 4 }, { "To merriment, in the brightest of seasons.", "solstice", w = 4 },
    { "To Hallow's End, and to every chain broken.", "sanssaint", w = 4 }, { "To freedom of will, so dearly won.", "sanssaint", w = 4 },
    { "To those we cherish, present or far away.", "amour", w = 4 }, { "To love, which asks no rank.", "amour", w = 4 },
    { "To the children, in whose care tomorrow rests.", "enfants", w = 4 }, { "To every orphan. May none be forgotten.", "enfants", w = 4 },
    { "To Azeroth, and may it long have cause to celebrate.", "artifices", w = 4 }, { "To the lights above and the friends below.", "artifices", w = 4 },
    { "To Noblegarden, and to treasures found.", "jardin", w = 4 }, { "To the season of eggs. May innocence endure.", "jardin", w = 4 },
    { "To our elders, and the wisdom they lend us.", "lunaire", w = 4 }, { "To those who came before us.", "lunaire", w = 4 },
    { "To the fallen heroes. Their deeds stand.", "moissons", w = 4 }, { "In memory of those who died for their friends.", "moissons", w = 4 },
    { "To the Darkmoon troupe, and their marvels.", "sombrelune", w = 4 }, { "To fortune, however Sayge may read it.", "sombrelune", w = 4 },
})
add("noble", "farewell", "speech", {
    { "Farewell, and a merry Winter Veil.", "voiledhiver", w = 4 }, { "May your gifts be well chosen. Farewell.", "voiledhiver", w = 4 },
    { "Farewell. May your Midsummer be joyous.", "solstice", w = 4 }, { "Go well, and may the festival fires guide you.", "solstice", w = 4 },
    { "Farewell. May nothing worse than mischief find you.", "sanssaint", w = 4 }, { "Go with care on this Hallow's End.", "sanssaint", w = 4 },
    { "Farewell, and may you be fondly thought of.", "amour", w = 4 }, { "Go to those who hold you dear.", "amour", w = 4 },
    { "Farewell. Set the young a fine example.", "enfants", w = 4 }, { "May your Children's Week be full of wonder. Farewell.", "enfants", w = 4 },
    { "Farewell. May you find a fine view of the fireworks.", "artifices", w = 4 }, { "Go, and enjoy the celebration to the fullest.", "artifices", w = 4 },
    { "Farewell. May no egg escape your notice.", "jardin", w = 4 }, { "I leave you to your treasure hunt.", "jardin", "pnj", w = 4 },
    { "Farewell. Give the elders their due.", "lunaire", w = 4 }, { "May your years be long and wise. Farewell.", "lunaire", "moimort mort", w = 4 },
    { "Farewell. Keep the fallen in your thoughts.", "moissons", w = 4 }, { "Go in peace, and in grateful memory.", "moissons", w = 4 },
    { "Farewell. May the Faire delight you.", "sombrelune", w = 4 }, { "Should you go to the Faire, may fortune favor you.", "sombrelune", w = 4 },
})
add("noble", "thanks", "speech", {
    { "I thank you. No Winter Veil gift could be finer.", "voiledhiver", w = 4 }, { "My thanks, as bright as any Midsummer fire.", "solstice", w = 4 },
    { "Thank you. A treat indeed, with no trick in it.", "sanssaint", w = 4 }, { "I thank you for a kindness worthy of the season.", "amour", w = 4 },
    { "My thanks. You set an example for the young.", "enfants", w = 4 }, { "My thanks. You give me cause to celebrate.", "artifices", w = 4 },
    { "I thank you. Kindness is the rarest find of Noblegarden.", "jardin", w = 4 }, { "My thanks. Your elders would be proud.", "lunaire", w = 4 },
    { "Thank you. Such aid is what this festival honors.", "moissons", w = 4 }, { "I thank you. No prize of the Faire could equal it.", "sombrelune", w = 4 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "traces a falling snowflake in the air toward {cible}", "voiledhiver", nil, "main", w = 4 },
    { "draws a curl of flame in the air before {cible}", "solstice", nil, "main", w = 4 },
    { "peers at {cible} from behind spread fingers", "sanssaint", nil, "main yeux", w = 4 },
    { "touches a finger to [his|her] lips and nods to {cible}", "amour", nil, "main tete", w = 4 },
    { "makes {cible} the sort of secret sign orphans share", "enfants", nil, "main", w = 4 },
    { "points skyward and then slowly at {cible}", "artifices", nil, "main", w = 4 },
    { "cups an empty hand like a hidden egg and tips it to {cible}", "jardin", nil, "main", w = 4 },
    { "traces a crescent in the air for {cible}", "lunaire", nil, "main", w = 4 },
    { "lowers [his|her] eyes before {cible} as if counting absent friends", "moissons", nil, "yeux mine corps", w = 4 },
    { "turns an empty palm over like a fortune card before {cible}", "sombrelune", nil, "main", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Winter Veil. So many wrappings, so many secrets.", "voiledhiver", w = 4 }, { "Greatfather Winter knows who has been careless. So do I.", "voiledhiver", w = 4 },
    { "Snowmen watch. Few think to watch them back.", "voiledhiver", w = 4 }, { "Do not shake your gift. Some things shake back.", "voiledhiver", "pnj", w = 4 },
    { "Midsummer. Watch the smoke, it leans toward liars.", "solstice", w = 4 }, { "Every bonfire keeps something it was fed.", "solstice", w = 4 },
    { "The fires are lit. Shadows grow longer for it.", "solstice", w = 4 }, { "Merry Midsummer. Or so the flames whisper.", "solstice", w = 4 },
    { "Hallow's End. Not every mask comes off.", "sanssaint", w = 4 }, { "A headless rider needs no eyes to find you.", "sanssaint", w = 4 },
    { "The Wickerman remembers. Do you?", "sanssaint", "pnj", w = 4 }, { "Trick or treat? Choose as if it mattered.", "sanssaint", w = 4 },
    { "Love is in the Air. So are a great many secrets.", "amour", w = 4 }, { "Someone is thinking of you. I shall not say who.", "amour", w = 4 },
    { "A token changes hands. A fate changes course.", "amour", w = 4 }, { "Beware sweet words this season. Some have thorns.", "amour", w = 4 },
    { "Children's Week. Small eyes notice everything.", "enfants", w = 4 }, { "An orphan's question can undo a careful lie.", "enfants", w = 4 },
    { "The young see things we have agreed not to.", "enfants", w = 4 }, { "Be careful what you show a child. It stays.", "enfants", w = 4 },
    { "Loud skies. A fine time for quiet business.", "artifices", "matin jour", w = 4 }, { "While all look up, look elsewhere.", "artifices", "matin jour", w = 4 },
    { "The fireworks spell something, if you read quickly.", "artifices", "matin jour", w = 4 }, { "Each burst is a signal to someone.", "artifices", "matin jour", w = 4 },
    { "Noblegarden. The best things hide in plain grass.", "jardin", w = 4 }, { "An egg is a secret with a shell on.", "jardin", w = 4 },
    { "Someone hid them all. Ask yourself who.", "jardin", w = 4 }, { "Tread softly. Not every egg wishes to be found.", "jardin", w = 4 },
    { "Lunar Festival. The elders are listening.", "lunaire", w = 4 }, { "Moonglade keeps older memories than it tells.", "lunaire", w = 4 },
    { "An old coin, an old name. Each still has its worth.", "lunaire", w = 4 }, { "Ask an elder. Then heed what they leave out.", "lunaire", w = 4 },
    { "Harvest Festival. Some chairs stay empty on purpose.", "moissons", w = 4 }, { "The fallen are honored. Perhaps they notice.", "moissons", w = 4 },
    { "Every harvest has its price. Some paid it in full.", "moissons", w = 4 }, { "Speak softly of the dead. They have few defenders.", "moissons", "mort", w = 4 },
    { "The Darkmoon Faire. Wonders arrive, and leave unexplained.", "sombrelune", w = 4 }, { "Sayge knows a little. That is already too much.", "sombrelune", w = 4 },
    { "Has the Faire read your fortune yet?", "sombrelune", "pnj", w = 4 }, { "Silas Darkmoon never shows the whole of his hand.", "sombrelune", w = 4 },
})
add("mysterious", "toast", "speech", {
    { "To what lies still wrapped.", "voiledhiver", w = 4 }, { "To Winter Veil, and whatever comes down the chimney.", "voiledhiver", w = 4 },
    { "To the fire, which keeps our secrets.", "solstice", w = 4 }, { "To the ash that will remain.", "solstice", w = 4 },
    { "To the faces under the faces.", "sanssaint", w = 4 }, { "To Hallow's End. Drink, if you dare.", "sanssaint", w = 4 },
    { "To the names we do not say aloud.", "amour", w = 4 }, { "To whoever sends tokens unsigned.", "amour", w = 4 },
    { "To the little listeners under the table.", "enfants", w = 4 }, { "To what the children will remember.", "enfants", w = 4 },
    { "To the dark between two bursts.", "artifices", "matin jour", w = 4 }, { "To sparks, brief and telling.", "artifices", "matin jour", w = 4 },
    { "To what hides, and waits.", "jardin", w = 4 }, { "To the egg nobody will ever find.", "jardin", w = 4 },
    { "To the elders, and what they have not told.", "lunaire", w = 4 }, { "To the moon, the oldest guest.", "lunaire", w = 4 },
    { "To absent company.", "moissons", w = 4 }, { "To the empty places, and who held them.", "moissons", w = 4 },
    { "To the next card, whatever it shows.", "sombrelune", w = 4 }, { "To a fortune worth not knowing.", "sombrelune", w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Go. Something wrapped awaits you, perhaps.", "voiledhiver", w = 4 }, { "A quiet Winter Veil to you. If such a thing exists.", "voiledhiver", w = 4 },
    { "Go. Keep the smoke behind you.", "solstice", w = 4 }, { "Midsummer passes. Watch what it leaves.", "solstice", w = 4 },
    { "Go. Do not answer a voice without a head.", "sanssaint", w = 4 }, { "Keep your mask on until you are home.", "sanssaint", "pnj", w = 4 },
    { "Go. Someone may be waiting with a token.", "amour", w = 4 }, { "Guard your secrets. The season pries at them.", "amour", w = 4 },
    { "Go. Small eyes may be following.", "enfants", w = 4 }, { "Mind your words. Young ears carry far.", "enfants", w = 4 },
    { "Go, while the noise covers your steps.", "artifices", "matin jour", w = 4 }, { "The next burst will not see us here.", "artifices", "pnj matin jour", w = 4 },
    { "Go. Look where nobody else bothered.", "jardin", w = 4 }, { "May you find what was not meant for you.", "jardin", w = 4 },
    { "Go. The elders remember who visits.", "lunaire", w = 4 }, { "Walk well under the moon.", "lunaire", "matin jour", w = 4 },
    { "Go. You do not walk entirely alone this season.", "moissons", w = 4 }, { "Carry a name with you. It is enough.", "moissons", w = 4 },
    { "Go. The cards have not finished with you.", "sombrelune", w = 4 }, { "Perhaps the Faire will find you first.", "sombrelune", w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "My thanks. A gift that needed no ribbon.", "voiledhiver", w = 4 }, { "Thank you. I shall remember it past the last ember.", "solstice", w = 4 },
    { "Thank you. A treat. I had braced for the trick.", "sanssaint", w = 4 }, { "My thanks. I will not ask what moved you.", "amour", w = 4 },
    { "Thank you. Someone young was surely watching.", "enfants", w = 4 }, { "My thanks. That outshone all the noise in the sky.", "artifices", w = 4 },
    { "Thank you. A kindness like that was well hidden.", "jardin", w = 4 }, { "My thanks. The elders will hear of it, somehow.", "lunaire", w = 4 },
    { "Thank you. The fallen helped too. You keep good company.", "moissons", w = 4 }, { "My thanks. No card foretold that.", "sombrelune", w = 4 },
})

---------------------------------------------------------------- Cheerful
add("jovial", MEET, "acts", {
    { "waves both hands at {cible} in a flurry of Winter Veil cheer", "voiledhiver", nil, "main", w = 4 },
    { "pats out an imaginary spark on [his|her] sleeve and waves at {cible}", "solstice", nil, "main", w = 4 },
    { "wiggles spooky fingers at {cible}", "sanssaint", nil, "main", w = 4 },
    { "blows {cible} a huge and very silly kiss", "amour", "pnj moimort", "main mine", w = 4 },
    { "makes a funny face at {cible} to stay in practice for the little ones", "enfants", nil, "mine", w = 4 },
    { "mimes a great big rocket burst with both hands at {cible}", "artifices", nil, "main", w = 4 },
    { "waves an imaginary egg in triumph at {cible}", "jardin", nil, "main", w = 4 },
    { "bows to {cible} with a creaky old elder's groan", "lunaire", "monte", "corps voix", w = 4 },
    { "raises an imaginary mug to {cible} and to the fallen", "moissons", nil, "main mine yeux corps voix", w = 4 },
    { "announces [himself|herself] to {cible} like a barker at the Faire", "sombrelune", nil, "voix", w = 4, weak = true },
})
add("jovial", MEET, "speech", {
    { "Happy Winter Veil! I've been jolly since I woke up.", "voiledhiver", w = 4 }, { "If you see Greatfather Winter, tell him I've been very good.", "voiledhiver", w = 4 },
    { "Snowmen make lovely company. Terrible with directions.", "voiledhiver", w = 4 }, { "It's the season to be jolly, and I'm overdoing it!", "voiledhiver", w = 4 },
    { "Happy Midsummer! Do I still have both eyebrows?", "solstice", w = 4 }, { "Bonfires everywhere! I'm trying not to sit in one.", "solstice", w = 4 },
    { "Fire festival! Finally, smelling of smoke is fashionable.", "solstice", w = 4 }, { "I'd dance round a bonfire, but folk have suffered enough.", "solstice", w = 4 },
    { "Happy Hallow's End! This is my scary face. Terrifying, eh?", "sanssaint", w = 4 }, { "A treat, please, or I shall be mildly annoying!", "sanssaint", "pnj", w = 4 },
    { "Don't lose your head this Hallow's End. One horseman's enough.", "sanssaint", w = 4 }, { "Ask the innkeeper for a treat. Brace for a trick!", "sanssaint", "aubergiste", w = 4 },
    { "Love is in the Air! I think I sneezed some.", "amour", w = 4 }, { "No love tokens for me yet. I'm not counting. Zero.", "amour", w = 4 },
    { "Everyone's giving presents! I'm giving compliments. Nice face!", "amour", "pnj", w = 4 }, { "Careful, affection's going around. It's catching.", "amour", w = 4 },
    { "Happy Children's Week! I'm on my best behavior.", "enfants", w = 4 }, { "If an orphan asks what a hero does, what do we say?", "enfants", w = 4 },
    { "The little ones have more energy than all of us.", "enfants", w = 4 }, { "Children's Week! I expect to be beaten at every game.", "enfants", w = 4 },
    { "Fireworks! I gasp every single time.", "artifices", w = 4 }, { "Azeroth's celebrating, and who am I to argue?", "artifices", w = 4 },
    { "What? Sorry, my ears are still full of fireworks!", "artifices", w = 4 }, { "A show every hour! My neck may never come down.", "artifices", w = 4 },
    { "Happy Noblegarden! So far, so much grass.", "jardin", w = 4 }, { "If you see an egg, you didn't. It's mine.", "jardin", "pnj", w = 4 },
    { "Is this an egg or a rock? I'm choosing to be hopeful.", "jardin", w = 4 }, { "Egg season! Green knees are a badge of honor.", "jardin", "moimort", w = 4 },
    { "Happy Lunar Festival! Respect your elders. Ahem. Meaning me.", "lunaire", w = 4 }, { "Feasts and fireworks, and the druids call it wisdom. I'm in!", "lunaire", w = 4 },
    { "I asked an elder the secret of long life. Naps, apparently.", "lunaire", w = 4 }, { "Moonglade throws a party, and everyone gets wiser. Allegedly.", "lunaire", w = 4 },
    { "Happy Harvest Festival! Let's be worth remembering.", "moissons", w = 4 }, { "Harvest Festival. I'll take seconds, to honor the fallen.", "moissons", "moimort", w = 4 },
    { "A feast for brave folk. I'm only here to thank them.", "moissons", w = 4 }, { "The fallen would want us smiling, so here's mine.", "moissons", w = 4 },
    { "The Darkmoon Faire's here! My purse is already hiding.", "sombrelune", w = 4 }, { "If Sayge tells my fortune, I'll choose to misunderstand it.", "sombrelune", w = 4 },
    { "Tried the Faire's games yet? I'm excellent at losing.", "sombrelune", "pnj", w = 4 }, { "Exotic sights from beyond Azeroth! And then there's me.", "sombrelune", w = 4 },
})
add("jovial", "toast", "speech", {
    { "To Winter Veil, and presents shaped nothing like socks!", "voiledhiver", w = 4 }, { "To Greatfather Winter's knees. All those sacks!", "voiledhiver", w = 4 },
    { "To bonfires, and those who jump them badly!", "solstice", w = 4 }, { "Midsummer! May only the wood get roasted.", "solstice", w = 4 },
    { "To treats! And to surviving the tricks!", "sanssaint", w = 4 }, { "To the horseman. May he find a hat rack.", "sanssaint", w = 4 },
    { "To love! Or to snacks, which love me back.", "amour", "moimort", w = 4 }, { "To secret admirers. Speak up, I'm waiting!", "amour", w = 4 },
    { "To the kids, who are clearly in charge now!", "enfants", w = 4 }, { "To nap time! The little ones can skip it. I won't.", "enfants", w = 4 },
    { "Ooh! Aah! Cheers!", "artifices", w = 4 }, { "To whoever lights the fuses, and runs!", "artifices", w = 4 },
    { "To the egg I'll find next. It's out there!", "jardin", w = 4 }, { "Noblegarden! Yolks all round!", "jardin", w = 4 },
    { "To the elders! May they forget our pranks.", "lunaire", w = 4 }, { "To growing old disgracefully!", "lunaire", w = 4 },
    { "To the brave ones. They'd have wanted our mugs full.", "moissons", w = 4 }, { "To absent heroes. We'll make noise for them.", "moissons", w = 4 },
    { "To the Faire, and my lighter pockets!", "sombrelune", w = 4 }, { "To Darkmoon! May the games go easy on us.", "sombrelune", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Bye! Save me the biggest present.", "voiledhiver", w = 4 }, { "Off you go! Dodge the snowballs!", "voiledhiver", w = 4 },
    { "Bye! If you catch light, do it cheerfully.", "solstice", w = 4 }, { "Have a blazing Midsummer! Not too blazing.", "solstice", w = 4 },
    { "Toodle-oo! Don't let the pumpkins bite.", "sanssaint", "moiorc", w = 4 }, { "Bye! If a head rolls past, don't pick it up.", "sanssaint", w = 4 },
    { "Bye! May someone make big soppy eyes at you.", "amour", "pnj", w = 4 }, { "Off you go, you heartbreaker!", "amour", "pnj", w = 4 },
    { "Bye! If a child asks, I'm the fun one.", "enfants", w = 4 }, { "Off you go, hero! Small folk are watching.", "enfants", w = 4 },
    { "Bye! Don't stand near anything with a fuse.", "artifices", w = 4 }, { "Off you go! The next show won't wait.", "artifices", "matin jour", w = 4 },
    { "Bye! Good hunting, and mind the yolk.", "jardin", w = 4 }, { "Off you go! Leave one egg for me.", "jardin", w = 4 },
    { "Bye! Hug an elder, gently.", "lunaire", w = 4 }, { "Toddle along, youngster! Happy Lunar Festival.", "lunaire", "moielfe pnj aguerri elfe mort", w = 4 },
    { "Bye! Keep a seat for me at the harvest table.", "moissons", w = 4 }, { "Off you go, and do the fallen proud.", "moissons", w = 4 },
    { "Bye! Come home with a prize, or a good excuse.", "sombrelune", w = 4 }, { "Off you go! Don't let Sayge scare you.", "sombrelune", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "Thank you! I'd wrap you a gift, but I'm all thumbs.", "voiledhiver", w = 4 }, { "Thanks! You're brighter than the biggest bonfire.", "solstice", w = 4 },
    { "Thanks! Best treat going, and I'm still the right shape!", "sanssaint", w = 4 }, { "Thanks! Careful, I might adore you now.", "amour", "pnj", w = 4 },
    { "Thanks! I'll tell a child you're a hero.", "enfants", w = 4 }, { "Thanks! You deserve your very own rocket.", "artifices", w = 4 },
    { "Thanks! You're a real golden egg.", "jardin", w = 4 }, { "Thanks! May you live to be gloriously old.", "lunaire", "moimort mort", w = 4 },
    { "Thanks! You're going on my list for the harvest toast.", "moissons", w = 4 }, { "Thanks! Far better than any prize at the Faire.", "sombrelune", w = 4 },
})

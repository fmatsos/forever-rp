local _, FRP = ...
if FRP.lang ~= "en" then return end -- the other languages have their own

-- The feasts of the calendar, English. Same format as PiecesSituation.lua; every piece needs its feast.

local MEET = "greet friend"
local ALL = "greet friend toast battle victory thanks farewell"

local add = FRP.addPieces("en")

---------------------------------------------------------------- Rough
add("rough", MEET, "acts", {
    { "gives {target} a big Winter Veil wave", "winterveil", nil, "hand", w = 4 },
    { "waves soot-smudged fingers at {target}", "midsummer", nil, "hand", w = 4 },
    { "pulls a ghoulish face at {target} by way of hello", "hallowsend", nil, "face", w = 4 },
    { "jerks [his|her] chin at {target} and tries not to look soppy", "love", nil, "head face", w = 4 },
    { "salutes {target} the way the little ones do", "children", nil, "hand", w = 4 },
    { "flings both arms wide at {target} like a bursting rocket", "fireworks", "mounted", "hand body", w = 4 },
    { "looks up from hunting for eggs to wave at {target}", "noblegarden", "mounted inn city", "hand eyes", w = 4 },
    { "dips [his|her] head to {target} as one would to an elder", "lunar", nil, "head", w = 4 },
    { "thumps a fist to [his|her] chest for the fallen and nods to {target}", "harvest", nil, "hand head face eyes body", w = 4 },
    { "flourishes an imaginary prize from the Faire at {target}", "darkmoon", nil, "hand", w = 4 },
})
add("rough", MEET, "speech", {
    { "Happy Winter Veil, you lump.", "winterveil", "npc", w = 4 }, { "Greatfather Winter skipped my stocking again, I bet.", "winterveil", w = 4 },
    { "Winter Veil. Even I can't stay grumpy. Much.", "winterveil", w = 4 }, { "Watch for snowballs. Folk get ideas at Winter Veil.", "winterveil", w = 4 },
    { "Midsummer! Mind your eyebrows near them bonfires.", "midsummer", w = 4 }, { "Midsummer, eh? I like a fire that's meant to be there.", "midsummer", w = 4 },
    { "Big fires, loud folk. That's Midsummer done right.", "midsummer", w = 4 }, { "Nothing like bonfire smoke in your clothes.", "midsummer", w = 4 },
    { "Happy Hallow's End. Trick me and I bite.", "hallowsend", w = 4 }, { "Got any treats? Don't make me ask twice.", "hallowsend", "npc", w = 4 },
    { "Seen a horseman missing his head? Me neither. So far.", "hallowsend", w = 4 }, { "Hallow's End. Trust no sweet you didn't unwrap.", "hallowsend", w = 4 },
    { "Love is in the Air. Don't get any on me.", "love", w = 4 }, { "Everybody's gone soft. Blame the season.", "love", w = 4 },
    { "Somebody handed you a love token yet?", "love", "npc", w = 4 }, { "All this mooning about. Gives me a rash.", "love", "selfundead", w = 4 },
    { "Children's Week. Watch your language, eh?", "children", w = 4 }, { "Little ones everywhere. Mind where you stomp.", "children", w = 4 },
    { "Them orphans ask more questions than a jailer.", "children", w = 4 }, { "Good week to be kind to a kid. Just saying.", "children", w = 4 },
    { "Fireworks on the hour. Try hearing yourself think.", "fireworks", w = 4 }, { "Big bangs in the capitals. My kind of party.", "fireworks", w = 4 },
    { "Fireworks! All that powder and nobody to fight.", "fireworks", w = 4 }, { "Mind your head. What goes up comes down smoking.", "fireworks", w = 4 },
    { "Noblegarden. Found any eggs, or just stepped on 'em?", "noblegarden", "npc", w = 4 }, { "Eggs in the grass. Grown folk on their knees.", "noblegarden", w = 4 },
    { "Happy Noblegarden. Finders keepers.", "noblegarden", w = 4 }, { "I'd fight a gnome for a good egg. Nearly.", "noblegarden", "selfgnome gnome", w = 4 },
    { "Lunar Festival. Be nice to your elders, or else.", "lunar", w = 4 }, { "Them druids sure know how to throw a feast.", "lunar", w = 4 },
    { "Old folk get the honors this festival. About time.", "lunar", w = 4 }, { "Got your coins of ancestry? Don't flash 'em about.", "lunar", "npc", w = 4 },
    { "Harvest Festival. Spare a thought for the ones who fell.", "harvest", w = 4 }, { "Eat hearty. Better folk than us paid for it.", "harvest", "selfundead", w = 4 },
    { "Harvest time. I've a few names on my mind.", "harvest", w = 4 }, { "They laid a table for the fallen. Good on 'em.", "harvest", w = 4 },
    { "Darkmoon Faire's on. Hang on to your purse.", "darkmoon", w = 4 }, { "Been to the Faire? Them games are rigged, I swear.", "darkmoon", "npc", w = 4 },
    { "Sayge'll tell your fortune. No promise you'll like it.", "darkmoon", w = 4 }, { "Silas Darkmoon's pitched his tents again.", "darkmoon", w = 4 },
})
add("rough", "toast", "speech", {
    { "To Greatfather Winter, the old sack-hauler!", "winterveil", w = 4 }, { "Winter Veil! Drink up before someone wraps it.", "winterveil", w = 4 },
    { "To the bonfires! May they burn high.", "midsummer", w = 4 }, { "Midsummer! Wet your throat, them fires are thirsty work.", "midsummer", "selfundead", w = 4 },
    { "To Hallow's End, and whatever's under the mask!", "hallowsend", w = 4 }, { "Drink up. It's probably not a trick.", "hallowsend", w = 4 },
    { "To love. Somebody's got to drink to it.", "love", w = 4 }, { "Here's to whoever puts up with us.", "love", w = 4 },
    { "To the little 'uns. Milk for them, ale for us.", "children", "selfundead", w = 4 }, { "To the brats. May they grow up tougher than us.", "children", w = 4 },
    { "To loud skies and full mugs!", "fireworks", w = 4 }, { "Bang! That's the whole toast.", "fireworks", w = 4 },
    { "To eggs! Treasure that never bites back.", "noblegarden", w = 4 }, { "Noblegarden! Get cracking.", "noblegarden", w = 4 },
    { "To the old ones. They lasted, I'll give 'em that.", "lunar", w = 4 }, { "To the elders, and may we get that wrinkly.", "lunar", "selfundead selfelf", w = 4 },
    { "To them as didn't come back.", "harvest", w = 4 }, { "The fallen. Drink, and no speeches.", "harvest", w = 4 },
    { "To the Faire, where my coin goes to die.", "darkmoon", w = 4 }, { "Darkmoon! Here's to winning something for once.", "darkmoon", w = 4 },
})
add("rough", "farewell", "speech", {
    { "Off you go. No peeking at your presents.", "winterveil", w = 4 }, { "Have a fat Winter Veil.", "winterveil", w = 4 },
    { "Go on. Don't fall in a bonfire.", "midsummer", w = 4 }, { "Enjoy the fires. Keep your breeches clear.", "midsummer", w = 4 },
    { "Watch out for pumpkin heads.", "hallowsend", w = 4 }, { "Go get your treats. Save me one.", "hallowsend", w = 4 },
    { "Go find somebody to be soppy with.", "love", w = 4 }, { "Off, before the love rubs off on me.", "love", w = 4 },
    { "See you. Be somebody a kid can look up to.", "children", w = 4 }, { "Off you trot. Be good to them orphans.", "children", "npc", w = 4 },
    { "Go catch the next volley.", "fireworks", "morning day", w = 4 }, { "Bye. Don't light anything you can't run from.", "fireworks", w = 4 },
    { "Happy hunting. Them eggs won't find themselves.", "noblegarden", w = 4 }, { "Go on. Look under every tuft.", "noblegarden", w = 4 },
    { "Go pay your elders a visit.", "lunar", w = 4 }, { "Good festival. Don't go getting old on me.", "lunar", "npc undead", w = 4 },
    { "Go well. Remember who got you here.", "harvest", w = 4 }, { "Off you go. Raise one for the fallen.", "harvest", w = 4 },
    { "Win me something at the Faire.", "darkmoon", "npc", w = 4 }, { "Go on. Don't bet your boots at Darkmoon's.", "darkmoon", "tauren troll", w = 4 },
})
add("rough", "thanks", "speech", {
    { "Much obliged. Best Winter Veil present going.", "winterveil", w = 4 }, { "Thanks. May your fire never fizzle.", "midsummer", w = 4 },
    { "Thanks. That's a treat, no trick.", "hallowsend", w = 4 }, { "Thanks. Don't make me go all mushy.", "love", w = 4 },
    { "Thanks. A kid could learn from you.", "children", w = 4 }, { "Thanks! You're a proper rocket, you.", "fireworks", w = 4 },
    { "Thanks. That beats finding an egg.", "noblegarden", w = 4 }, { "Thanks. Your elders raised you right.", "lunar", w = 4 },
    { "Thanks. Folk who help, that's what we drink to.", "harvest", w = 4 }, { "Thanks. Beats any prize at the Faire.", "darkmoon", w = 4 },
})

---------------------------------------------------------------- Noble
add("noble", MEET, "acts", {
    { "offers {target} a courtly Winter Veil bow", "winterveil", "mounted", "body", w = 4 },
    { "raises an open hand to {target} in honor of the Midsummer flames", "midsummer", nil, "hand", w = 4 },
    { "greets {target} with a playful Hallow's End flourish", "hallowsend", nil, "hand", w = 4 },
    { "lays a hand over [his|her] breast and inclines [his|her] head to {target}", "love", "selfundead", "hand head", w = 4 },
    { "bows to {target} with the care of one whom children are watching", "children", "mounted", "body", w = 4 },
    { "sweeps a hand skyward and then lowers it toward {target}", "fireworks", nil, "hand", w = 4 },
    { "salutes {target} with all the dignity an egg hunt allows", "noblegarden", nil, "hand", w = 4 },
    { "bows low to {target} after the custom of honoring elders", "lunar", "mounted", "body", w = 4 },
    { "bows [his|her] head to {target} in remembrance of the fallen", "harvest", nil, "head face eyes body", w = 4 },
    { "sweeps {target} a showman's bow worthy of the Faire", "darkmoon", "mounted", "body", w = 4 },
})
add("noble", MEET, "speech", {
    { "A blessed Feast of Winter Veil to you.", "winterveil", w = 4 }, { "May Greatfather Winter remember your household.", "winterveil", w = 4 },
    { "Winter Veil bids us be jolly. I shall endeavor.", "winterveil", w = 4 }, { "May this season of gifts find you in good company.", "winterveil", w = 4 },
    { "A joyous Midsummer Fire Festival to you.", "midsummer", w = 4 }, { "May the Midsummer flames light your path.", "midsummer", w = 4 },
    { "The bonfires are a fine sight. May you share in their cheer.", "midsummer", w = 4 }, { "In this season of merriment, I wish you joy.", "midsummer", w = 4 },
    { "I wish you a merry Hallow's End.", "hallowsend", w = 4 }, { "This feast recalls a hard-won freedom. I honor it.", "hallowsend", w = 4 },
    { "May your treats be many and your tricks be gentle.", "hallowsend", w = 4 }, { "Beware of mischief. Hallow's End spares no dignity.", "hallowsend", w = 4 },
    { "Love is in the Air. May it treat you kindly.", "love", w = 4 }, { "May someone dear remember you in this season.", "love", w = 4 },
    { "Even the guards exchange gifts. A rare and gentle time.", "love", "guard", w = 4 }, { "I wish you affection, freely given and well returned.", "love", w = 4 },
    { "A happy Children's Week to you.", "children", w = 4 }, { "May every orphan find a kind hand this week.", "children", w = 4 },
    { "This week we owe the young our very best conduct.", "children", w = 4 }, { "A child's dream is a worthy charge. May we serve it.", "children", w = 4 },
    { "Azeroth celebrates. May you rejoice with it.", "fireworks", w = 4 }, { "May the fireworks crown your festivities.", "fireworks", w = 4 },
    { "The capitals set their skies alight. A splendid custom.", "fireworks", w = 4 }, { "I wish you a bright and glorious celebration.", "fireworks", w = 4 },
    { "The feast of Noblegarden has arrived. I wish you joy of it.", "noblegarden", w = 4 }, { "May your search for eggs be richly rewarded.", "noblegarden", w = 4 },
    { "A happy Noblegarden to you and yours.", "noblegarden", w = 4 }, { "Even a grave soul may stoop for a hidden egg.", "noblegarden", w = 4 },
    { "A wise and peaceful Lunar Festival to you.", "lunar", w = 4 }, { "May the elders look upon you with favor.", "lunar", w = 4 },
    { "Let us honor those whose years have taught them much.", "lunar", w = 4 }, { "Moonglade remembers a great triumph. Let us rejoice.", "lunar", w = 4 },
    { "At this Harvest Festival, let us remember the fallen.", "harvest", w = 4 }, { "May the heroes we have lost never want for remembrance.", "harvest", w = 4 },
    { "What we enjoy, others gave their lives to keep.", "harvest", w = 4 }, { "May your Harvest Festival bring gratitude and peace.", "harvest", w = 4 },
    { "The Darkmoon Faire is here. I wish you fortune at it.", "darkmoon", w = 4 }, { "Silas Darkmoon promises wonders. May you find them.", "darkmoon", w = 4 },
    { "Have you had your fortune from Sayge at the Faire?", "darkmoon", "npc", w = 4 }, { "May your mind and nerve serve you well at the Faire.", "darkmoon", w = 4 },
})
add("noble", "toast", "speech", {
    { "To Winter Veil, and to every hearth that welcomes.", "winterveil", w = 4 }, { "To Greatfather Winter, and to generous hands.", "winterveil", w = 4 },
    { "To the flame of Midsummer. Long may it burn.", "midsummer", w = 4 }, { "To merriment, in the brightest of seasons.", "midsummer", w = 4 },
    { "To Hallow's End, and to every chain broken.", "hallowsend", w = 4 }, { "To freedom of will, so dearly won.", "hallowsend", w = 4 },
    { "To those we cherish, present or far away.", "love", w = 4 }, { "To love, which asks no rank.", "love", w = 4 },
    { "To the children, in whose care tomorrow rests.", "children", w = 4 }, { "To every orphan. May none be forgotten.", "children", w = 4 },
    { "To Azeroth, and may it long have cause to celebrate.", "fireworks", w = 4 }, { "To the lights above and the friends below.", "fireworks", w = 4 },
    { "To Noblegarden, and to treasures found.", "noblegarden", w = 4 }, { "To the season of eggs. May innocence endure.", "noblegarden", w = 4 },
    { "To our elders, and the wisdom they lend us.", "lunar", w = 4 }, { "To those who came before us.", "lunar", w = 4 },
    { "To the fallen heroes. Their deeds stand.", "harvest", w = 4 }, { "In memory of those who died for their friends.", "harvest", w = 4 },
    { "To the Darkmoon troupe, and their marvels.", "darkmoon", w = 4 }, { "To fortune, however Sayge may read it.", "darkmoon", w = 4 },
})
add("noble", "farewell", "speech", {
    { "Farewell, and a merry Winter Veil.", "winterveil", w = 4 }, { "May your gifts be well chosen. Farewell.", "winterveil", w = 4 },
    { "Farewell. May your Midsummer be joyous.", "midsummer", w = 4 }, { "Go well, and may the festival fires guide you.", "midsummer", w = 4 },
    { "Farewell. May nothing worse than mischief find you.", "hallowsend", w = 4 }, { "Go with care on this Hallow's End.", "hallowsend", w = 4 },
    { "Farewell, and may you be fondly thought of.", "love", w = 4 }, { "Go to those who hold you dear.", "love", w = 4 },
    { "Farewell. Set the young a fine example.", "children", w = 4 }, { "May your Children's Week be full of wonder. Farewell.", "children", w = 4 },
    { "Farewell. May you find a fine view of the fireworks.", "fireworks", w = 4 }, { "Go, and enjoy the celebration to the fullest.", "fireworks", w = 4 },
    { "Farewell. May no egg escape your notice.", "noblegarden", w = 4 }, { "I leave you to your treasure hunt.", "noblegarden", "npc", w = 4 },
    { "Farewell. Give the elders their due.", "lunar", w = 4 }, { "May your years be long and wise. Farewell.", "lunar", "selfundead undead", w = 4 },
    { "Farewell. Keep the fallen in your thoughts.", "harvest", w = 4 }, { "Go in peace, and in grateful memory.", "harvest", w = 4 },
    { "Farewell. May the Faire delight you.", "darkmoon", w = 4 }, { "Should you go to the Faire, may fortune favor you.", "darkmoon", w = 4 },
})
add("noble", "thanks", "speech", {
    { "I thank you. No Winter Veil gift could be finer.", "winterveil", w = 4 }, { "My thanks, as bright as any Midsummer fire.", "midsummer", w = 4 },
    { "Thank you. A treat indeed, with no trick in it.", "hallowsend", w = 4 }, { "I thank you for a kindness worthy of the season.", "love", w = 4 },
    { "My thanks. You set an example for the young.", "children", w = 4 }, { "My thanks. You give me cause to celebrate.", "fireworks", w = 4 },
    { "I thank you. Kindness is the rarest find of Noblegarden.", "noblegarden", w = 4 }, { "My thanks. Your elders would be proud.", "lunar", w = 4 },
    { "Thank you. Such aid is what this festival honors.", "harvest", w = 4 }, { "I thank you. No prize of the Faire could equal it.", "darkmoon", w = 4 },
})

---------------------------------------------------------------- Mysterious
add("mysterious", MEET, "acts", {
    { "traces a falling snowflake in the air toward {target}", "winterveil", nil, "hand", w = 4 },
    { "draws a curl of flame in the air before {target}", "midsummer", nil, "hand", w = 4 },
    { "peers at {target} from behind spread fingers", "hallowsend", nil, "hand eyes", w = 4 },
    { "touches a finger to [his|her] lips and nods to {target}", "love", nil, "hand head", w = 4 },
    { "makes {target} the sort of secret sign orphans share", "children", nil, "hand", w = 4 },
    { "points skyward and then slowly at {target}", "fireworks", nil, "hand", w = 4 },
    { "cups an empty hand like a hidden egg and tips it to {target}", "noblegarden", nil, "hand", w = 4 },
    { "traces a crescent in the air for {target}", "lunar", nil, "hand", w = 4 },
    { "lowers [his|her] eyes before {target} as if counting absent friends", "harvest", nil, "eyes face body", w = 4 },
    { "turns an empty palm over like a fortune card before {target}", "darkmoon", nil, "hand", w = 4 },
})
add("mysterious", MEET, "speech", {
    { "Winter Veil. So many wrappings, so many secrets.", "winterveil", w = 4 }, { "Greatfather Winter knows who has been careless. So do I.", "winterveil", w = 4 },
    { "Snowmen watch. Few think to watch them back.", "winterveil", w = 4 }, { "Do not shake your gift. Some things shake back.", "winterveil", "npc", w = 4 },
    { "Midsummer. Watch the smoke, it leans toward liars.", "midsummer", w = 4 }, { "Every bonfire keeps something it was fed.", "midsummer", w = 4 },
    { "The fires are lit. Shadows grow longer for it.", "midsummer", w = 4 }, { "Merry Midsummer. Or so the flames whisper.", "midsummer", w = 4 },
    { "Hallow's End. Not every mask comes off.", "hallowsend", w = 4 }, { "A headless rider needs no eyes to find you.", "hallowsend", w = 4 },
    { "The Wickerman remembers. Do you?", "hallowsend", "npc", w = 4 }, { "Trick or treat? Choose as if it mattered.", "hallowsend", w = 4 },
    { "Love is in the Air. So are a great many secrets.", "love", w = 4 }, { "Someone is thinking of you. I shall not say who.", "love", w = 4 },
    { "A token changes hands. A fate changes course.", "love", w = 4 }, { "Beware sweet words this season. Some have thorns.", "love", w = 4 },
    { "Children's Week. Small eyes notice everything.", "children", w = 4 }, { "An orphan's question can undo a careful lie.", "children", w = 4 },
    { "The young see things we have agreed not to.", "children", w = 4 }, { "Be careful what you show a child. It stays.", "children", w = 4 },
    { "Loud skies. A fine time for quiet business.", "fireworks", "morning day", w = 4 }, { "While all look up, look elsewhere.", "fireworks", "morning day", w = 4 },
    { "The fireworks spell something, if you read quickly.", "fireworks", "morning day", w = 4 }, { "Each burst is a signal to someone.", "fireworks", "morning day", w = 4 },
    { "Noblegarden. The best things hide in plain grass.", "noblegarden", w = 4 }, { "An egg is a secret with a shell on.", "noblegarden", w = 4 },
    { "Someone hid them all. Ask yourself who.", "noblegarden", w = 4 }, { "Tread softly. Not every egg wishes to be found.", "noblegarden", w = 4 },
    { "Lunar Festival. The elders are listening.", "lunar", w = 4 }, { "Moonglade keeps older memories than it tells.", "lunar", w = 4 },
    { "An old coin, an old name. Each still has its worth.", "lunar", w = 4 }, { "Ask an elder. Then heed what they leave out.", "lunar", w = 4 },
    { "Harvest Festival. Some chairs stay empty on purpose.", "harvest", w = 4 }, { "The fallen are honored. Perhaps they notice.", "harvest", w = 4 },
    { "Every harvest has its price. Some paid it in full.", "harvest", w = 4 }, { "Speak softly of the dead. They have few defenders.", "harvest", "undead", w = 4 },
    { "The Darkmoon Faire. Wonders arrive, and leave unexplained.", "darkmoon", w = 4 }, { "Sayge knows a little. That is already too much.", "darkmoon", w = 4 },
    { "Has the Faire read your fortune yet?", "darkmoon", "npc", w = 4 }, { "Silas Darkmoon never shows the whole of his hand.", "darkmoon", w = 4 },
})
add("mysterious", "toast", "speech", {
    { "To what lies still wrapped.", "winterveil", w = 4 }, { "To Winter Veil, and whatever comes down the chimney.", "winterveil", w = 4 },
    { "To the fire, which keeps our secrets.", "midsummer", w = 4 }, { "To the ash that will remain.", "midsummer", w = 4 },
    { "To the faces under the faces.", "hallowsend", w = 4 }, { "To Hallow's End. Drink, if you dare.", "hallowsend", w = 4 },
    { "To the names we do not say aloud.", "love", w = 4 }, { "To whoever sends tokens unsigned.", "love", w = 4 },
    { "To the little listeners under the table.", "children", w = 4 }, { "To what the children will remember.", "children", w = 4 },
    { "To the dark between two bursts.", "fireworks", "morning day", w = 4 }, { "To sparks, brief and telling.", "fireworks", "morning day", w = 4 },
    { "To what hides, and waits.", "noblegarden", w = 4 }, { "To the egg nobody will ever find.", "noblegarden", w = 4 },
    { "To the elders, and what they have not told.", "lunar", w = 4 }, { "To the moon, the oldest guest.", "lunar", w = 4 },
    { "To absent company.", "harvest", w = 4 }, { "To the empty places, and who held them.", "harvest", w = 4 },
    { "To the next card, whatever it shows.", "darkmoon", w = 4 }, { "To a fortune worth not knowing.", "darkmoon", w = 4 },
})
add("mysterious", "farewell", "speech", {
    { "Go. Something wrapped awaits you, perhaps.", "winterveil", w = 4 }, { "A quiet Winter Veil to you. If such a thing exists.", "winterveil", w = 4 },
    { "Go. Keep the smoke behind you.", "midsummer", w = 4 }, { "Midsummer passes. Watch what it leaves.", "midsummer", w = 4 },
    { "Go. Do not answer a voice without a head.", "hallowsend", w = 4 }, { "Keep your mask on until you are home.", "hallowsend", "npc", w = 4 },
    { "Go. Someone may be waiting with a token.", "love", w = 4 }, { "Guard your secrets. The season pries at them.", "love", w = 4 },
    { "Go. Small eyes may be following.", "children", w = 4 }, { "Mind your words. Young ears carry far.", "children", w = 4 },
    { "Go, while the noise covers your steps.", "fireworks", "morning day", w = 4 }, { "The next burst will not see us here.", "fireworks", "npc morning day", w = 4 },
    { "Go. Look where nobody else bothered.", "noblegarden", w = 4 }, { "May you find what was not meant for you.", "noblegarden", w = 4 },
    { "Go. The elders remember who visits.", "lunar", w = 4 }, { "Walk well under the moon.", "lunar", "morning day", w = 4 },
    { "Go. You do not walk entirely alone this season.", "harvest", w = 4 }, { "Carry a name with you. It is enough.", "harvest", w = 4 },
    { "Go. The cards have not finished with you.", "darkmoon", w = 4 }, { "Perhaps the Faire will find you first.", "darkmoon", w = 4 },
})
add("mysterious", "thanks", "speech", {
    { "My thanks. A gift that needed no ribbon.", "winterveil", w = 4 }, { "Thank you. I shall remember it past the last ember.", "midsummer", w = 4 },
    { "Thank you. A treat. I had braced for the trick.", "hallowsend", w = 4 }, { "My thanks. I will not ask what moved you.", "love", w = 4 },
    { "Thank you. Someone young was surely watching.", "children", w = 4 }, { "My thanks. That outshone all the noise in the sky.", "fireworks", w = 4 },
    { "Thank you. A kindness like that was well hidden.", "noblegarden", w = 4 }, { "My thanks. The elders will hear of it, somehow.", "lunar", w = 4 },
    { "Thank you. The fallen helped too. You keep good company.", "harvest", w = 4 }, { "My thanks. No card foretold that.", "darkmoon", w = 4 },
})

---------------------------------------------------------------- Cheerful
add("jovial", MEET, "acts", {
    { "waves both hands at {target} in a flurry of Winter Veil cheer", "winterveil", nil, "hand", w = 4 },
    { "pats out an imaginary spark on [his|her] sleeve and waves at {target}", "midsummer", nil, "hand", w = 4 },
    { "wiggles spooky fingers at {target}", "hallowsend", nil, "hand", w = 4 },
    { "blows {target} a huge and very silly kiss", "love", "npc selfundead stranger", "hand face", w = 4 },
    { "makes a funny face at {target} to stay in practice for the little ones", "children", nil, "face", w = 4 },
    { "mimes a great big rocket burst with both hands at {target}", "fireworks", nil, "hand", w = 4 },
    { "waves an imaginary egg in triumph at {target}", "noblegarden", nil, "hand", w = 4 },
    { "bows to {target} with all the ceremony an elder could wish", "lunar", "mounted", "body voice", w = 4 },
    { "raises an imaginary mug to {target} and to the fallen", "harvest", nil, "hand face eyes body voice", w = 4 },
    { "announces [himself|herself] to {target} like a barker at the Faire", "darkmoon", nil, "voice", w = 4, weak = true },
})
add("jovial", MEET, "speech", {
    { "Happy Winter Veil! I've been jolly since I woke up.", "winterveil", w = 4 }, { "If you see Greatfather Winter, tell him I've been very good.", "winterveil", w = 4 },
    { "Snowmen make lovely company. Terrible with directions.", "winterveil", w = 4 }, { "It's the season to be jolly, and I'm overdoing it!", "winterveil", w = 4 },
    { "Happy Midsummer! Do I still have both eyebrows?", "midsummer", w = 4 }, { "Bonfires everywhere! I'm trying not to sit in one.", "midsummer", w = 4 },
    { "Fire festival! Finally, smelling of smoke is fashionable.", "midsummer", w = 4 }, { "I'd dance round a bonfire, but folk have suffered enough.", "midsummer", w = 4 },
    { "Happy Hallow's End! This is my scary face. Terrifying, eh?", "hallowsend", w = 4 }, { "A treat, please, or I shall be mildly annoying!", "hallowsend", "npc", w = 4 },
    { "Don't lose your head this Hallow's End. One horseman's enough.", "hallowsend", w = 4 }, { "Ask the innkeeper for a treat. Brace for a trick!", "hallowsend", "innkeeper", w = 4 },
    { "Love is in the Air! I think I sneezed some.", "love", w = 4 }, { "No love tokens for me yet. I'm not counting. Zero.", "love", w = 4 },
    { "Everyone's giving presents! I'm giving compliments. Nice face!", "love", "npc", w = 4 }, { "Careful, affection's going around. It's catching.", "love", w = 4 },
    { "Happy Children's Week! I'm on my best behavior.", "children", w = 4 }, { "If an orphan asks what a hero does, what do we say?", "children", w = 4 },
    { "The little ones have more energy than all of us.", "children", w = 4 }, { "Children's Week! I expect to be beaten at every game.", "children", w = 4 },
    { "Fireworks! I gasp every single time.", "fireworks", w = 4 }, { "Azeroth's celebrating, and who am I to argue?", "fireworks", w = 4 },
    { "What? Sorry, my ears are still full of fireworks!", "fireworks", w = 4 }, { "A show every hour! My neck may never come down.", "fireworks", w = 4 },
    { "Happy Noblegarden! So far, so much grass.", "noblegarden", w = 4 }, { "If you see an egg, you didn't. It's mine.", "noblegarden", "npc", w = 4 },
    { "Is this an egg or a rock? I'm choosing to be hopeful.", "noblegarden", w = 4 }, { "Egg season! Green knees are a badge of honor.", "noblegarden", "selfundead", w = 4 },
    { "Happy Lunar Festival! Respect your elders. Ahem. Meaning me.", "lunar", w = 4 }, { "Feasts and fireworks, and the druids call it wisdom. I'm in!", "lunar", w = 4 },
    { "I asked an elder the secret of long life. Naps, apparently.", "lunar", w = 4 }, { "Moonglade throws a party, and everyone gets wiser. Allegedly.", "lunar", w = 4 },
    { "Happy Harvest Festival! Let's be worth remembering.", "harvest", w = 4 }, { "Harvest Festival. I'll take seconds, to honor the fallen.", "harvest", "selfundead", w = 4 },
    { "A feast for brave folk. I'm only here to thank them.", "harvest", w = 4 }, { "The fallen would want us smiling, so here's mine.", "harvest", w = 4 },
    { "The Darkmoon Faire's here! My purse is already hiding.", "darkmoon", w = 4 }, { "If Sayge tells my fortune, I'll choose to misunderstand it.", "darkmoon", w = 4 },
    { "Tried the Faire's games yet? I'm excellent at losing.", "darkmoon", "npc", w = 4 }, { "Exotic sights from beyond Azeroth! And then there's me.", "darkmoon", w = 4 },
})
add("jovial", "toast", "speech", {
    { "To Winter Veil, and presents shaped nothing like socks!", "winterveil", w = 4 }, { "To Greatfather Winter's knees. All those sacks!", "winterveil", w = 4 },
    { "To bonfires, and those who jump them badly!", "midsummer", w = 4 }, { "Midsummer! May only the wood get roasted.", "midsummer", w = 4 },
    { "To treats! And to surviving the tricks!", "hallowsend", w = 4 }, { "To the horseman. May he find a hat rack.", "hallowsend", w = 4 },
    { "To love! Or to snacks, which love me back.", "love", "selfundead", w = 4 }, { "To secret admirers. Speak up, I'm waiting!", "love", w = 4 },
    { "To the kids, who are clearly in charge now!", "children", w = 4 }, { "To nap time! The little ones can skip it. I won't.", "children", w = 4 },
    { "Ooh! Aah! Cheers!", "fireworks", w = 4 }, { "To whoever lights the fuses, and runs!", "fireworks", w = 4 },
    { "To the egg I'll find next. It's out there!", "noblegarden", w = 4 }, { "Noblegarden! Yolks all round!", "noblegarden", w = 4 },
    { "To the elders! May they forget our pranks.", "lunar", w = 4 }, { "To growing old disgracefully!", "lunar", w = 4 },
    { "To the brave ones. They'd have wanted our mugs full.", "harvest", w = 4 }, { "To absent heroes. We'll make noise for them.", "harvest", w = 4 },
    { "To the Faire, and my lighter pockets!", "darkmoon", w = 4 }, { "To Darkmoon! May the games go easy on us.", "darkmoon", w = 4 },
})
add("jovial", "farewell", "speech", {
    { "Bye! Save me the biggest present.", "winterveil", w = 4 }, { "Off you go! Dodge the snowballs!", "winterveil", w = 4 },
    { "Bye! If you catch light, do it cheerfully.", "midsummer", w = 4 }, { "Have a blazing Midsummer! Not too blazing.", "midsummer", w = 4 },
    { "Toodle-oo! Don't let the pumpkins bite.", "hallowsend", "selforc", w = 4 }, { "Bye! If a head rolls past, don't pick it up.", "hallowsend", w = 4 },
    { "Bye! May someone make big soppy eyes at you.", "love", "npc", w = 4 }, { "Off you go, you heartbreaker!", "love", "npc", w = 4 },
    { "Bye! If a child asks, I'm the fun one.", "children", w = 4 }, { "Off you go, hero! Small folk are watching.", "children", w = 4 },
    { "Bye! Don't stand near anything with a fuse.", "fireworks", w = 4 }, { "Off you go! The next show won't wait.", "fireworks", "morning day", w = 4 },
    { "Bye! Good hunting, and mind the yolk.", "noblegarden", w = 4 }, { "Off you go! Leave one egg for me.", "noblegarden", w = 4 },
    { "Bye! Hug an elder, gently.", "lunar", w = 4 }, { "Toddle along, youngster! Happy Lunar Festival.", "lunar", "selfelf npc seasoned elf undead", w = 4 },
    { "Bye! Keep a seat for me at the harvest table.", "harvest", w = 4 }, { "Off you go, and do the fallen proud.", "harvest", w = 4 },
    { "Bye! Come home with a prize, or a good excuse.", "darkmoon", w = 4 }, { "Off you go! Don't let Sayge scare you.", "darkmoon", w = 4 },
})
add("jovial", "thanks", "speech", {
    { "Thank you! I'd wrap you a gift, but I'm all thumbs.", "winterveil", w = 4 }, { "Thanks! You're brighter than the biggest bonfire.", "midsummer", w = 4 },
    { "Thanks! Best treat going, and I'm still the right shape!", "hallowsend", w = 4 }, { "Thanks! Careful, I might adore you now.", "love", "npc", w = 4 },
    { "Thanks! I'll tell a child you're a hero.", "children", w = 4 }, { "Thanks! You deserve your very own rocket.", "fireworks", w = 4 },
    { "Thanks! You're a real golden egg.", "noblegarden", w = 4 }, { "Thanks! May you live to be gloriously old.", "lunar", "selfundead undead", w = 4 },
    { "Thanks! You're going on my list for the harvest toast.", "harvest", w = 4 }, { "Thanks! Far better than any prize at the Faire.", "darkmoon", w = 4 },
})

local _, FRP = ...
if FRP.lang ~= "en" then return end -- the other languages have their own

-- Drafts of the journal during a feast, English, written in a city or at an inn.
FRP.addLanguage("en", { feasts = {
    voiledhiver = {
        rustre = { "Winter Veil. Folk are lugging parcels about, and I'm pretending not to guess what's inside.", "Snowmen, ribbons, and everyone yelling about Greatfather Winter. Fine. It's not bad.", "All this jolly talk. I grumble, but I'd miss it if it stopped." },
        noble = { "The Feast of Winter Veil is upon us, and I find even stern faces softened by it.", "I hear much talk of Greatfather Winter. I confess the old tale still moves me.", "To see gifts change hands so freely makes me think better of the world." },
        mysterious = { "Winter Veil. Every parcel is a small mystery, and I am fond of those.", "They speak of Greatfather Winter. Who watches so closely, and what else does he know?", "Amid the cheer, I notice who receives nothing. Such things are worth noting." },
        jovial = { "Winter Veil! I'm surrounded by presents and not one has my name shouting from it. Yet.", "Everyone's so jolly that I've caught it too. I may be humming. Send help.", "Talk of Smokywood Pastures goodies everywhere. My coin purse is trembling." },
    },
    solstice = {
        rustre = { "Midsummer. Bonfire smoke on everything, and folk acting like fools. Suits me.", "Big fires, loud songs, not a quiet corner anywhere. Could be worse.", "Everyone's gawking at flames. I'll admit they're worth a gawk." },
        noble = { "The Midsummer Fire Festival brings out a gladness I had not thought so common.", "The bonfires burn high, and strangers gather round them as if they were kin.", "There is merriment on every side, and I find myself grateful for it." },
        mysterious = { "Midsummer. The flames lean and flicker as though they had something to say.", "All eyes are on the fire. I prefer to watch the shadows it throws.", "A festival of light, and yet so much is whispered just beyond it." },
        jovial = { "Midsummer! The air is all smoke and merriment, and I'm [the man|the woman] for it.", "So many bonfires. I fear for my eyebrows, which I'm rather attached to.", "Everyone's dancing round the flames with no shame at all. My sort of people." },
    },
    sanssaint = {
        rustre = { "Hallow's End. Pumpkins grinning at me from every side. I grin back, meaner.", "Treats and tricks all round. I don't trust any of it, and I love it.", "They're on about the Headless Horseman again. Let him try it on with me." },
        noble = { "Hallow's End recalls the breaking of chains. Amid the games, I do not forget it.", "Mischief reigns about me, and I cannot find it in me to disapprove.", "The tale of the Headless Horseman is told again, and there is sorrow beneath it." },
        mysterious = { "Hallow's End. So many masks, and I wonder which of them are not masks at all.", "Everyone speaks of the Wickerman. Old debts have long memories.", "A pumpkin grins at me as though we shared a secret. Perhaps we do." },
        jovial = { "Hallow's End! Every innkeeper is a gamble: treat or trick. I'm feeling lucky.", "There are pumpkins everywhere, and one of them looks just like me. Rude.", "I keep hearing hoofbeats. Probably nothing. I'm not looking behind me." },
    },
    amour = {
        rustre = { "Love is in the Air. Can't move for folk swapping trinkets and going pink.", "Even the guards are making sheep's eyes. There's a sight.", "All this cooing. I'm not jealous. Nobody can prove I am." },
        noble = { "Love is in the Air, and the city wears a gentler face than is its habit.", "I watch tokens pass from hand to hand, and think of those dear to me.", "It is a tender season. I find I am not so guarded as I would wish to appear." },
        mysterious = { "Love is in the Air. Every token carries a message, and not all are what they seem.", "So many glances exchanged. I read them more easily than their owners would like.", "There is someone I think of in this season. The page need not know the name." },
        jovial = { "Love is in the Air! I keep checking my pockets for tokens. Just crumbs so far.", "Lovebirds left, lovebirds right. I'm perfectly content on my own, honest.", "So many smiles going about. Surely one's meant for me, and not the wall." },
    },
    enfants = {
        rustre = { "Children's Week. Little ones gawking at every scar and blade. Makes a body stand straighter.", "The orphans are out and about. Gets to me more than I'll say out loud.", "So many small questions flying round. Glad I'm not the one answering." },
        noble = { "It is Children's Week, and the sight of the orphans' wonder humbles me.", "A child looks upon every passerby as a hero. I would that we all deserved it.", "I see small hands held by strong ones, and I am much moved." },
        mysterious = { "Children's Week. The orphans watch us closely. What do they see that we hide?", "A small voice asked why, then why again. Few secrets would survive it.", "Somewhere among these orphans walks someone the world will remember." },
        jovial = { "Children's Week! The little ones outrun, outshout and outask everyone in sight.", "An orphan's idea of a hero involves a lot of snacks. I approve entirely.", "So much giggling about. I'd complain, but I'm the one doing half of it." },
    },
    artifices = {
        rustre = { "Fireworks on the hour. Can't hear myself think, which is no great loss.", "Another burst outside. Loud, bright, pointless. I like it fine.", "Folk crane their necks at every bang. So do I, truth be told." },
        noble = { "Azeroth celebrates, and the thunder of fireworks lifts even a weary spirit.", "Each burst of color draws a single sigh from the whole crowd. It is a fine thing.", "The capitals light their skies, and I am glad to be here to witness it." },
        mysterious = { "Fireworks. So much noise that anything might be said unheard.", "Each burst lights every face for an instant. An instant is often enough.", "The sparks fade so fast. I wonder what else leaves so little trace." },
        jovial = { "Fireworks again! I say \"ooh\" as if I'd never seen one. No dignity left.", "My ears are ringing and I'm grinning like a fool. Marvelous.", "Every hour, more bangs. Sleep is a rumor, and I can't say I mind." },
    },
    jardin = {
        rustre = { "Noblegarden. Grown folk crawling in the grass after eggs. Daft. I keep looking too.", "Heard the eggs are hid out where the young ones train. Sly place for it.", "Egg this, egg that. Somebody's bound to sit on one." },
        noble = { "Noblegarden has arrived, and there is a simple joy abroad that does me good.", "To see seasoned warriors hunt for eggs is to be reminded that we were all young.", "The talk is of hidden eggs, and I find the innocence of it most welcome." },
        mysterious = { "Noblegarden. Hidden things everywhere, and everyone suddenly pays attention.", "Who hides so many eggs, unseen by all? A question nobody else seems to ask.", "A shell tells nothing of what it holds. I know a few people like that." },
        jovial = { "Noblegarden! I'm eyeing every tuft of grass like it owes me an egg.", "Egg hunters everywhere, all acting casual. Nobody is fooling anybody.", "I hear some eggs hold treasure. I'm trying very hard to stay calm." },
    },
    lunaire = {
        rustre = { "Lunar Festival. Everyone's being polite to the old-timers. Strange times.", "Fireworks, feasting, druids going on about wisdom. I'm here for two of those.", "Makes you think of the old folk you knew. Makes me, anyway." },
        noble = { "The Lunar Festival is here, and I think with gratitude of those who taught me.", "To honor one's elders is no small custom. I am glad to see it so well kept.", "They speak of Moonglade and its old triumph. Such things should be remembered." },
        mysterious = { "The Lunar Festival. The elders say little, and every word has a second meaning.", "Coins of ancestry pass from old hands. What else is passed along with them?", "The moon over Moonglade has seen that ancient evil. It is not telling." },
        jovial = { "Lunar Festival! Elders are wise, they say. Mine mostly told me to sit up.", "Feasts, fireworks and wise old folk. Two out of three suit me perfectly.", "Elders everywhere, and every one with a story. I'd best look attentive!" },
    },
    moissons = {
        rustre = { "Harvest Festival. Got a few faces in my head that won't budge. Let them stay.", "Folk talk of the tables laid for the fallen. Seems the right way to do it.", "Everyone's a bit quieter between mouthfuls. I don't mind that." },
        noble = { "The Harvest Festival is here, and I hold in my thoughts those who fell for us.", "Tables are spread for fallen heroes. May we prove worthy of what they gave.", "There is gratitude and grief in equal measure about this season." },
        mysterious = { "The Harvest Festival. A table for the absent. I wonder who takes their seat.", "Names are spoken low. Each one is a door that does not quite close.", "The living feast and the fallen are praised. Which of them listens more?" },
        jovial = { "Harvest Festival! I'm merry, then I think of old friends, then merry for them.", "All this feasting in honor of heroes. May we all be remembered so kindly.", "So much food talk, and a few quiet toasts. It's a fine mix." },
    },
    sombrelune = {
        rustre = { "The Darkmoon Faire's on. Everyone back from it is broke and bragging.", "Silas Darkmoon and his lot again. Rigged games, I bet. I'd still have a go.", "All this talk of fortunes. Don't need telling mine. Probably." },
        noble = { "The Darkmoon Faire is the talk of all, and I share a child's curiosity for it.", "They say Silas Darkmoon brings marvels from the four corners of the world.", "Such a Faire reminds us that wonder is not reserved for the young." },
        mysterious = { "The Darkmoon Faire. It appears, it delights, it vanishes. Nobody asks enough.", "Sayge reads fortunes, they say. Some cards are better left face down.", "People return from the Faire with trinkets, and a look they cannot explain." },
        jovial = { "The Darkmoon Faire's here! I can hear my coins begging for mercy.", "Everyone's on about games of nerve. My nerve has asked to stay out of it.", "A fortune teller, strange sights and games. I'm the easiest mark in sight." },
    },
} })

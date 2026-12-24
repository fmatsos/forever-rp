local _, FRP = ...
if FRP.lang ~= "en" then return end -- the other languages have their own

-- English: the long stories, begun, recalled at their end or left open in a chapter (Threads.lua).
FRP.addLanguage("en", { turns = { thread = {
    -- A story begun: {start} is "who, where", alone between two marks. Nothing else of it is known.
    start = {
        noble = {
            "Begun in good faith: {start}. I shall be glad to see where it leads.",
            "I offered a small kindness, and more has grown from it: {start}. I do not yet see its end.",
            "What seemed a simple errand has proved to have a second part: {start}.",
            "{start}. What I first took for a passing courtesy has not yet run its course.",
            "Of this I can say only so much: {start}. I am a [man|woman] of my word, and more may come of it.",
            "Some service, rendered as well as I knew how: {start}. I did not expect it to reach further.",
            "{start}. I have put my hand to this, and I will not withdraw it before the end.",
            "The first step is taken: {start}. The road beyond is not yet mine to read." },
        rough = {
            "{start}. Didn't expect that one to lead anywhere, but here we are.",
            "Just a bit of help, I thought: {start}. Now it's got me by the sleeve.",
            "{start}. Reckoned I'd be shut of it in no time. Reckoned wrong.",
            "Lent a hand where one was needed: {start}. Hasn't finished with me yet.",
            "Thought I'd seen the last of it: {start}. Turns out there's more.", "Took it for a short job: {start}. Not so short, as it turns out.",
            "Stuck my nose in: {start}. Might be a while before I get it back.",
            "Said yes easy enough: {start}. Getting to the end of it won't be so quick." },
        mysterious = {
            "{start}. Something tugs at the edge of this one, and I have not let go.",
            "Plain enough, on the face of it: {start}. I have my doubts about the back of it.",
            "I have a feeling: {start}. Our paths are not finished crossing.",
            "Stopped to help, which may have been foolish: {start}. I have not managed to move on since.",
            "Seemed a small thing: {start}. Small things have a way of growing.",
            "A road has opened: {start}. Where it goes, I have yet to see.", "One kindness, quietly done: {start}. Quiet things tend to multiply.",
            "The door stood ajar, so I looked in: {start}. Most of the room is still dark." },
        jovial = {
            "{start}. I thought I had picked a single berry, and it turns out to be the whole bush.",
            "Lent a hand, thinking nothing of it: {start}. I have not had the hand back yet.",
            "Nobody warned me a kindness could grow legs: {start}!",
            "Just a moment of my time, I thought: {start}. It has been a remarkably long moment.",
            "A quick word and a nod: {start}. The nod was the easy part.",
            "Cheerfully said yes before asking how much there was to it: {start}. Classic me.",
            "One honest little favor, and now look: {start}. Favors breed, it turns out.",
            "Surely that would be the end of it, said I: {start}. It was the beginning of it." },
    },
    -- The page of the deed that ends it: how long ago the story began. Never the number of days, nor a season.
    recall = {
        today = {
            noble = {
                "And it was only today that it began: {start}.", "This very day saw its first step: {start}.",
                "I need look no further back than today: {start}.", "Today it first came to me: {start}." },
            rough = {
                "Only started today, that did: {start}.", "Same day, start to finish: {start}.", "Got going today and no sooner: {start}.",
                "Wasn't even on my plate when I got up: {start}." },
            mysterious = {
                "Its beginning and its end share one day: {start}.", "One day held both ends of it: {start}.",
                "The thread was first pulled today: {start}.", "Today, a small beginning: {start}." },
            jovial = {
                "All in one day, the cheek of it: {start}.", "{start}. Until today I had never heard of any of it.",
                "Fresh from today's batch of beginnings: {start}.", "Began today, and I had no notion what I was in for: {start}." },
        },
        yesterday = {
            noble = { "It was only yesterday that this began: {start}.", "{start}. Yesterday I took it for a modest errand." },
            rough = { "Only got into this yesterday: {start}.", "{start}. Hadn't even heard of it the day before yesterday." },
            mysterious = { "Yesterday, a first thread: {start}. Already I hold its end.", "{start}. A single night lies between that beginning and today." },
            jovial = { "And yesterday I thought it was a small favour: {start}!", "{start}. That was yesterday, and it already feels like ten pages." },
        },
        days = {
            noble = {
                "It was not today that this began: {start}.", "{start}. There it started, and I have carried it with me since.",
                "Some days ago, I took the first step of this: {start}.", "I think back to how it opened, before today: {start}.",
                "When first I took it up, I did not see this day: {start}.", "The first word of it reached me the other day: {start}." },
            rough = {
                "Kicked off the other day, this one: {start}.", "{start}. That's where it got its hooks in, before today.",
                "Got tangled in it a little while back: {start}.", "Some days back, it was, that this got going: {start}.",
                "Didn't start today, mind: {start}.", "Goes back further than this morning: {start}." },
            mysterious = {
                "Some days ago, a small stirring: {start}.", "Not today, but not so far behind me: {start}.",
                "I turn back a page or more, and there it starts: {start}.", "The thread was first pulled before today: {start}.",
                "{start}. I remember the start well; I did not guess the rest.", "A small beginning, not yet faded: {start}." },
            jovial = {
                "And to think how innocently it started the other day: {start}.", "{start}. Could have sworn it was smaller then.",
                "Flip back a little and you'll find me none the wiser: {start}.",
                "My first mistake, or my first good idea, came before today: {start}.",
                "{start}. That was me, the other day, expecting nothing much.", "Not today's foolishness, this: {start}." },
        },
        long = {
            noble = {
                "It was long ago that this began: {start}.", "{start}. So it opened, in a time now far behind me.",
                "I must look far back for the first step: {start}.", "Much has passed since I first took this up: {start}.",
                "Long had this waited for its end, since that first day: {start}.", "A first word was spoken long ago: {start}." },
            rough = {
                "Long since, this one started: {start}.", "Way back, that's where it got going: {start}.", "{start}. Ages ago, that was.",
                "Started so far back I'd nearly forgotten how: {start}.", "Old business, this. Goes all the way back: {start}.",
                "The first day of it is long gone: {start}." },
            mysterious = {
                "The beginning lies long behind: {start}.", "Once, in a time no longer near: {start}.",
                "So long ago that the first day has grown thin in memory: {start}.", "Long ago, and quietly: {start}.",
                "A thread first pulled in another time of my life: {start}.", "Far back among the old pages: {start}." },
            jovial = {
                "Started so long ago that I was a different sort of fool then: {start}.",
                "{start}. The ink on that page has had ample time to dry.", "Ancient history now, and it looked so harmless: {start}.",
                "Way back when I knew even less than I do now: {start}.", "{start}. Back then I still believed in short errands.",
                "Once upon a very long time ago: {start}." },
        },
    },
    -- A chapter that looks back, before its closing: a story still open, with no end yet.
    open = {
        noble = {
            "One thread is still open: {start}. I have not forgotten it.", "Not everything I began has found its ending: {start}.",
            "Among my unfinished affairs: {start}.", "A knot yet untied: {start}. It keeps its own time.",
            "Here is a tale with no end written yet: {start}." },
        rough = {
            "Still got one of them hanging: {start}.", "{start}. Haven't tied that one off yet.", "Loose end, that one: {start}.",
            "Something I started and haven't closed off: {start}.", "Unfinished business: {start}." },
        mysterious = {
            "A thread not yet cut: {start}.", "Still open, and I cannot tell how it will end: {start}.", "One door I have left ajar: {start}.",
            "Unfinished, and still mine: {start}.", "The last page of this one is blank: {start}." },
        jovial = {
            "Another one dangling, like a button by its last stitch: {start}.",
            "{start}. Not finished, not forgotten, and still cluttering up my head.", "I keep a loose string in my pocket: {start}.",
            "Unfinished, like most of my finest works: {start}.", "The ending has wandered off somewhere and not written home: {start}." },
    },
    -- A class: how someone of that calling takes on a matter that will last. True of every people; no spell, weapon, animal or god.
    class = {
        WARRIOR = {
            "I did not learn a warrior's trade to turn back halfway.", "Few fights end at the first blow, and I have not forgotten it.",
            "Long hauls are part of my trade, and my back knows it.",
            "Once I have taken my stand, I hold it for as long as it takes." },
        PALADIN = {
            "A paladin's word does not wear out with time.", "What I have sworn to, even in silence, I do not set down lightly.",
            "I was taught that help half given is a debt still owing.", "My calling leaves little room for turning aside." },
        HUNTER = {
            "A hunter learns not to hurry a long trail.", "Following is most of my craft, and I can follow for a good while.",
            "The first track is seldom the last, as my calling teaches.",
            "I have waited out long trails before. Tracking does that to a person." },
        ROGUE = {
            "In my line of work, one learns to keep both eyes open and wait.", "A rogue knows that the small detail often opens the large lock.",
            "I shall go about this the quiet way, as is my habit.",
            "Small favors have led those of my trade into stranger places than they planned." },
        PRIEST = {
            "My calling has taught me to listen well past the first telling.", "A priest learns that little is mended in a single sitting.",
            "I will give it time; faith of any sort is practice in that.", "Those who tend others seldom get to say when their work is done." },
        SHAMAN = {
            "The elements are never hurried, and a shaman learns not to be.", "I have been taught that no stirring comes alone.",
            "Where a ripple starts, my calling says to watch where it spreads.", "What must ripen, I will let ripen. So a shaman is taught." },
        MAGE = {
            "A mage is not easily content with half an answer.", "My studies taught me that the first page rarely holds the point.",
            "I mean to understand this to the bottom, as any student of the arcane would.",
            "Curiosity is the failing of my trade, and I feel it stirring." },
        WARLOCK = {
            "I know better than most that what is begun will ask for its due.",
            "Nothing in a warlock's studies comes without a second price, so I watch for one.",
            "Those of my craft learn to see a thing through, for a thing left half done seldom stays quiet.",
            "Whatever I take on, I mean to remain its master." },
        DRUID = {
            "A druid does not tug at the shoot to make it grow.", "My calling takes the long view: seasons turn whether one hurries or not.",
            "Some things grow slowly, root first. I can tend them.", "I have learned from the wild that nothing ripens all at once." },
    },
} } })

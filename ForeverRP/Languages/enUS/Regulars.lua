local _, FRP = ...
if FRP.lang ~= "en" then return end -- the other languages have their own

local add = FRP.addPieces("en")

-- The NPCs one goes back to: only one's own side is told. Regular: seen on three different days; longgone: not for a month.
add("noble", "greet", "acts", {
    { "greets {target} with a familiar nod", "npc regular", "longgone", "head", w = 3 },
    { "bows to {target} as to an old acquaintance", "npc regular", "longgone mounted", "body", w = 3 },
    { "inclines [his|her] head to {target} once more", "npc regular", "longgone", "head", w = 3 },
    { "halts before {target} and is plainly glad to be back", "npc longgone", nil, "eyes face", w = 3 },
})
add("noble", "greet", "speech", {
    { "{salutation}. I have come back to these parts.", "npc regular", "longgone", w = 3 },
    { "Here I am again, and glad of it.", "npc regular", "longgone", w = 3 },
    { "The road has brought me back to you.", "npc regular", "longgone", w = 3 },
    { "I have a habit of returning to good company.", "npc regular", "longgone", w = 3 },
    { "It is good to be under this roof again.", "npc regular innkeeper", "longgone", w = 3 },
    { "I return to look over your wares.", "npc regular merchant", "longgone", w = 3 },
    { "It has been a while, I know. I am still here.", "npc longgone", w = 3 },
    { "Too long since I came by. My apologies for it.", "npc longgone", w = 3 },
    { "I have been away far too long. I am back now.", "npc longgone", w = 3 },
    { "Much time has passed since I last stood here.", "npc longgone", w = 3 },
})

add("rough", "greet", "acts", {
    { "gives {target} the usual nod", "npc regular", "longgone", "head", w = 3 },
    { "leans on {target}'s counter like it's an old friend", "npc regular counter", "longgone mounted", "body", w = 3 },
    { "grins at {target} and holds out a hand", "npc regular", "longgone mounted", "hand contact", w = 3 },
    { "lifts a hand at {target} and grins as if no time had passed", "npc longgone", nil, "hand face", w = 3 },
})
add("rough", "greet", "speech", {
    { "Back again. Can't keep away.", "npc regular", "longgone", w = 3 },
    { "Me again. Don't look so thrilled.", "npc regular", "longgone", w = 3 },
    { "Brought my coin back. Mostly.", "npc regular", "longgone", w = 3 },
    { "Thought I'd see what's new with you.", "npc regular", "longgone", w = 3 },
    { "Here I am, wanting a roof again.", "npc regular innkeeper", "longgone", w = 3 },
    { "Back at your forge. I've missed the heat.", "npc regular smith", "longgone", w = 3 },
    { "Been a while. Don't ask where.", "npc longgone", w = 3 },
    { "Long time, eh? I'm still kicking.", "npc longgone", w = 3 },
    { "I know, I know. I vanished for ages.", "npc longgone", w = 3 },
    { "Still breathing. Bit of a surprise, that.", "npc longgone", "undead selfundead", w = 3 },
})

add("mysterious", "greet", "acts", {
    { "inclines [his|her] head to {target} as to someone already known", "npc regular", "longgone", "head", w = 3 },
    { "gives {target} the small sign of one who has been here before", "npc regular", "longgone", "hand", w = 3 },
    { "meets {target}'s eye and needs no introduction", "npc regular", "longgone", "eyes", w = 3 },
    { "steps out of a long silence to face {target}", "npc longgone", nil, "eyes face", w = 3 },
})
add("mysterious", "greet", "speech", {
    { "Once more, the same corner of the world.", "npc regular", "longgone", w = 3 },
    { "I do not always mean to return, and yet here I am.", "npc regular", "longgone", w = 3 },
    { "I have been circling back. You know how it is.", "npc regular", "longgone", w = 3 },
    { "Some paths bend the same way every time.", "npc regular", "longgone", w = 3 },
    { "The road keeps bringing me to your door.", "npc regular innkeeper", "longgone", w = 3 },
    { "Hay and leather. I know where I am.", "npc regular stables", "longgone", w = 3 },
    { "It has been long. I was not sure of the way back.", "npc longgone", w = 3 },
    { "I went quiet for a while. It was necessary.", "npc longgone", w = 3 },
    { "A long absence. My reasons are my own.", "npc longgone", w = 3 },
    { "So many days slipped past. Here I am.", "npc longgone", w = 3 },
})

add("jovial", "greet", "acts", {
    { "waves at {target} as if they were a favorite cousin", "npc regular", "longgone", "hand", w = 3 },
    { "drapes [himself|herself] over {target}'s counter and grins", "npc regular counter", "longgone mounted", "body face", w = 3 },
    { "pumps {target}'s hand with great enthusiasm", "npc regular", "longgone mounted", "hand contact", w = 3 },
    { "throws both arms wide at {target} and very nearly knocks something over", "npc longgone", nil, "hand body", w = 3 },
})
add("jovial", "greet", "speech", {
    { "Back again! Did you miss me? Be honest.", "npc regular", "longgone", w = 3 },
    { "Look at me, a regular! My family would be so proud.", "npc regular", "longgone", w = 3 },
    { "Here I am, back for more of the same, and I am not sorry.", "npc regular", "longgone", w = 3 },
    { "I keep coming back. I blame your very persuasive roof.", "npc regular innkeeper", "longgone", w = 3 },
    { "It's me! Try to contain your joy.", "npc regular", "longgone", w = 3 },
    { "Got coin, got time, got no sense. Back again!", "npc regular", "longgone", w = 3 },
    { "I can't stay away from a good clang. Hello!", "npc regular smith", "longgone", w = 3 },
    { "Ha! I'm alive! Mostly! Hello again!", "npc longgone", w = 3 },
    { "Missed me? Don't answer, I was gone for ages.", "npc longgone", w = 3 },
    { "I went off to be dramatic somewhere else. Back now.", "npc longgone", w = 3 },
    { "Gone all this while, and still charming. Behold!", "npc longgone", w = 3 },
})

-- What was saved up to 0.3.0, with the French names it had (Core.lua).
local FRP = FRP_NS
ForeverRPCharDB = {
    identity = { status = "rp", tone = "rustre" }, feasts = { voiledhiver = 12, lunar = 5 },
    lines = { greet = { "salue {cible}, {il|elle} et {cible:2}.", "ici, à {lieu}, {moi} : {salutation}, {target} {objet}" }, thanks = {} },
}
ForeverRPDB = { encounters = { ["Player-1-0101"] = { first = 1, last = time(), days = 4, name = "Brenna Clairval" } } }
fire("ADDON_LOADED", "ForeverRP")
local db = ForeverRPCharDB
assert(db.identity.tone == "rough" and FRP.tone() == "rough" and db.identity.status == "rp")
assert(db.feasts.winterveil == 12 and db.feasts.lunar == 5 and not db.feasts.voiledhiver)
assert(db.lines.greet[1] == "salue {target}, {il|elle} et {target:2}.", db.lines.greet[1])
assert(db.lines.greet[2] == "ici, à {place}, {me} : {salutation}, {target} {item}", db.lines.greet[2])
-- The players met were those of the account: each character now has its own, from an empty list, and keeps it.
assert(ForeverRPDB.encounters == nil and next(db.encounters) == nil)
db.encounters["Player-1-0101"] = { first = 1, last = time(), days = 1, name = "Brenna Clairval" }
fire("ADDON_LOADED", "ForeverRP")
assert(FRP.encounter("Player-1-0101").name == "Brenna Clairval")
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))

-- What was saved up to 0.3.0, with the French names it had (Core.lua).
local FRP = FRP_NS
ForeverRPCharDB = {
    identity = { status = "rp", tone = "rustre" }, feasts = { voiledhiver = 12, lunar = 5 },
    lines = { greet = { "salue {cible}, {il|elle} et {cible:2}.", "ici, à {lieu}, {moi} : {salutation}, {target} {objet}" }, thanks = {} },
}
fire("ADDON_LOADED", "ForeverRP")
local db = ForeverRPCharDB
assert(db.identity.tone == "rough" and FRP.tone() == "rough" and db.identity.status == "rp")
assert(db.feasts.winterveil == 12 and db.feasts.lunar == 5 and not db.feasts.voiledhiver)
assert(db.lines.greet[1] == "salue {target}, {il|elle} et {target:2}.", db.lines.greet[1])
assert(db.lines.greet[2] == "ici, à {place}, {me} : {salutation}, {target} {item}", db.lines.greet[2])
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))

local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP") fire("PLAYER_LOGIN")
math.randomseed(1914)
FRP.lastSnapshot = { skills = {} }
gear, resting, indoors, mounted, zoneName, gameHour = {}, false, false, false, "Loch Modan", 14
FRP.feasts = function() return {} end
playerRace, playerSex = "Dwarf", 2
FRP.identity().name = "Borin"
ForeverRPCharDB.encounters = ForeverRPCharDB.encounters or {}
ForeverRPCharDB.encounters.companion = { first = time() - 900000, last = time(), days = 5 }
local all, total, out = {}, 0, {}
local n = 0
for _, tone in ipairs(FRP.TONES) do
  FRP.identity().tone = tone
  for _, list in ipairs({ FRP.GESTURE_ORDER, { "rest", "look", "tend", "think" } }) do
    for _, g in ipairs(list) do
      local alone = list ~= FRP.GESTURE_ORDER
      local target = alone and FRP.NOBODY or g == "npc" and { name = "Edda", full = "Edda", sex = 3, npc = true, role = "innkeeper", guid = "edda" } or { name = "Brenna", full = "Brenna", sex = 3, race = "Human", class = "MAGE", level = 20, guid = g == "friend" and "companion" or "stranger" }
      local seen, d = {}, 0
      for _ = 1, 1000 do
        ForeverRPCharDB.encounters.stranger = nil
        local p = FRP.prepareGesture(g, target)
        FRP.sendGesture(target, p)
        total = total + 1
        if not seen[p.line] then seen[p.line] = true d = d + 1 end
        if not all[p.line] then all[p.line] = true n = n + 1 end
      end
      out[#out+1] = tone .. " " .. g .. " " .. d
    end
  end
end
OUTPUT = "drawn " .. total .. " distinct " .. n .. " | " .. table.concat(out, ", ")

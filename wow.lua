--[[
    Adonis rank check + auto-readd
    Checks if UserId 8880940631 exists in ANY rank ≥900.
    If missing, re-adds them to rank 900.
]]

local Admin = require(game.ServerScriptService.Adonis.Loader.Server.Admin)
local Settings = Admin.Settings
local Ranks = Settings.Ranks

local TARGET_UID = 8880940631
local TARGET_RANK = 900

local function isUserInHighRank(uid)
    for rankName, data in pairs(Ranks) do
        -- data.Level  = numeric rank level
        -- data.Users  = {UserId strings or usernames}
        if data.Level and data.Level >= 900 then
            for _, v in pairs(data.Users or {}) do
                -- Adonis stores users as strings; convert
                local asNumber = tonumber(v)
                if asNumber == uid then
                    return true
                end
            end
        end
    end
    return false
end

-- Re-add if not found
if not isUserInHighRank(TARGET_UID) then
    Admin:SetRank(TARGET_UID, TARGET_RANK)  -- Write only when missing
end

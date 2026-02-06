local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local PLACE_ID = 3226555017

if not _G.JobId then
    warn("Missing JobId")
    return
end

local success, err = pcall(function()
    TeleportService:TeleportToPlaceInstance(PLACE_ID, _G.JobId, player)
end)

if not success then
    warn("Teleport failed:", err)
end

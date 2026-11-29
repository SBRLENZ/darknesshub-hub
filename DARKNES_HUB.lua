--[[ DARKNES HUB - MAIN LOADER ]]
-- // Hanya mendukung map [KITTY] Ruang Belakang
-- // 100% Support Delta Executor

local url = "https://raw.githubusercontent.com/SBRLENZ/darknesshub-hub/main/"
local bypass = "?v=" .. tostring(tick())

local function getGame()
    local success, name = pcall(function()
        return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
    end)
    return success and name or "Unknown"
end

local GameName = string.lower(getGame())
local PlaceId = game.PlaceId

local function Load(scr)
    local success, err = pcall(function()
        loadstring(game:HttpGet(url .. scr .. bypass))()
    end)
    if not success then
        warn("[DARKNES HUB] Gagal load " .. scr .. " | Error: " .. tostring(err))
    end
end

-- DETEKSI MAP (Hanya Backrooms Kitty)
if GameName:find("kitty") or GameName:find("ruang belakang") or GameName:find("backrooms") then
    Load("darknesbackroom.lua")
else
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "DARKNES HUB",
        Text = "Game belum didukung: " .. GameName,
        Duration = 4
    })
end

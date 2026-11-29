-- [[ DARKNES HUB - MAIN LOADER ]] --
local url = "https://raw.githubusercontent.com/SBRLENZ/darknesshub-hub/main/"
local bypass = "?v=" .. tostring(tick())

local function getGame()
    local success, name = pcall(function()
        return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
    end)
    return success and name or "Unknown"
end

local GameName = string.lower(getGame())

local function Load(scr)
    local success, err = pcall(function()
        loadstring(game:HttpGet(url .. scr .. bypass))()
    end)
    if not success then
        warn("[DARKNES HUB] Gagal load " .. scr .. " | Error: " .. tostring(err))
    end
end

-- Deteksi Map Throw Food For Animals
if GameName:find("throw food") or GameName:find("lemparkan makanan") or GameName:find("hewan") then
    Load("darknesthrowfood.lua")
elseif GameName:find("kitty") or GameName:find("ruang belakang") or GameName:find("backrooms") then
    Load("darknesbackroom.lua")
else
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "DARKNES HUB",
        Text = "Game belum didukung: " .. GameName,
        Duration = 4
    })
end

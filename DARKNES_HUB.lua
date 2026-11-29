--[[ DARKNES HUB - MAIN LOADER ]]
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

-- DETEKSI MAP
if PlaceId == 750114916 or GameName:find("opah") or GameName:find("malam") then
    Load("darknesopah.lua")

elseif GameName:find("brookhaven") then
    Load("colihub.lua")

elseif GameName:find("evade") then
    Load("darknesevade.lua")

elseif GameName:find("math") or GameName:find("matematika") or GameName:find("balapan") then
    Load("darknesmath.lua")

elseif GameName:find("backrooms") or GameName:find("kitty") or GameName:find("ruang belakang") or GameName:find("[KITTY] Ruang Belakang") then
    Load("darknesbackroom.lua")

else
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "DARKNES HUB",
        Text = "Game belum didukung: " .. GameName,
        Duration = 4
    })
end

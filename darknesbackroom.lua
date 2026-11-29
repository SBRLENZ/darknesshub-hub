-- // DARKNES Hub | Backroom (Optimized Fast Load)
-- // Map: [KITTY] Ruang Belakang
-- // Dibuat oleh Opt

local success, Rayfield = pcall(function()
    return loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
end)
if not success or not Rayfield then
    warn("[DARKNES] Gagal load Rayfield")
    return
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local Window = Rayfield:CreateWindow({
    Name = "DARKNES Hub",
    LoadingTitle = "DARKNES Hub",
    LoadingSubtitle = "by Opt",
    ConfigurationSaving = {Enabled = false},
    KeySystem = false
})

local Connections = {}
local EspFolder = Instance.new("Folder")
EspFolder.Name = "DARKNES_ESP"
EspFolder.Parent = game:GetService("CoreGui")

local function Kill(name)
    if Connections[name] then
        Connections[name]:Disconnect()
        Connections[name] = nil
    end
end

local function MakeESP(obj, color)
    if not obj or not obj.Parent then return end
    if EspFolder:FindFirstChild(obj.Name) then return end
    local h = Instance.new("Highlight")
    h.Name = obj.Name
    h.Adornee = obj
    h.FillColor = color
    h.FillTransparency = 0.55
    h.OutlineColor = color
    h.OutlineTransparency = 0
    h.Parent = EspFolder
end

local function ClearESP(check)
    for _, v in pairs(EspFolder:GetChildren()) do
        if not check or check(v) then
            v:Destroy()
        end
    end
end

-- ================= MAIN =================
local Main = Window:CreateTab("Main", 4483362458)
Main:CreateSection("Welcome")
Main:CreateLabel("Welcome @" .. LocalPlayer.Name)
Main:CreateLabel("Noted: Hub/script ini masih tahap pengembangan dan akan diperbarui lagi, tunggu update selanjutnya di komunitas resmi DARKNES Hub! Terima kasih!")

Main:CreateButton({
    Name = "Copy Telegram",
    Callback = function()
        setclipboard("https://t.me/Darknes_Hub")
        Rayfield:Notify({Title="DARKNES", Content="Telegram dicopy", Duration=2})
    end
})
Main:CreateButton({
    Name = "Copy Discord",
    Callback = function()
        setclipboard("https://discord.gg/jzDxbbJhy")
        Rayfield:Notify({Title="DARKNES", Content="Discord dicopy", Duration=2})
    end
})

-- ================= VISUAL =================
local Visual = Window:CreateTab("Visual", 4483362458)

Visual:CreateToggle({
    Name = "ESP Player",
    CurrentValue = false,
    Flag = "EspPlayer",
    Callback = function(on)
        _G.EspPlayer = on
        ClearESP(function(v) return Players:FindFirstChild(v.Name) end)
        if on then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    MakeESP(p.Character, _G.EspBlue and Color3.fromRGB(0,150,255) or Color3.fromRGB(255,255,255))
                end
            end
            Kill("EspPlr")
            Connections.EspPlr = Players.PlayerAdded:Connect(function(p)
                p.CharacterAdded:Connect(function(c)
                    task.wait(0.4)
                    if _G.EspPlayer then
                        MakeESP(c, _G.EspBlue and Color3.fromRGB(0,150,255) or Color3.fromRGB(255,255,255))
                    end
                end)
            end)
        else
            Kill("EspPlr")
        end
    end
})

Visual:CreateToggle({
    Name = "ESP Player Biru",
    CurrentValue = false,
    Flag = "EspBlue",
    Callback = function(on)
        _G.EspBlue = on
        if _G.EspPlayer then
            for _, v in pairs(EspFolder:GetChildren()) do
                if Players:FindFirstChild(v.Name) then
                    local col = on and Color3.fromRGB(0,150,255) or Color3.fromRGB(255,255,255)
                    v.FillColor = col
                    v.OutlineColor = col
                end
            end
        end
    end
})

Visual:CreateToggle({
    Name = "ESP Entity",
    CurrentValue = false,
    Flag = "EspEntity",
    Callback = function(on)
        _G.EspEntity = on
        ClearESP(function(v)
            return not Players:FindFirstChild(v.Name) and not string.find(v.Name:lower(),"portal")
        end)
        if on then
            local function Scan()
                for _, v in pairs(Workspace:GetDescendants()) do
                    if v:IsA("Model") then
                        local n = v.Name:lower()
                        if (n:find("entity") or n:find("monster") or n:find("kitty") or n:find("smiler") or n:find("hound")) and not EspFolder:FindFirstChild(v.Name) then
                            MakeESP(v, _G.EspRed and Color3.fromRGB(255,0,0) or Color3.fromRGB(255,255,255))
                        end
                    end
                end
            end
            Scan()
            Kill("EspEnt")
            Connections.EspEnt = RunService.Heartbeat:Connect(function()
                if tick() % 1.2 < 0.03 then Scan() end
            end)
        else
            Kill("EspEnt")
        end
    end
})

Visual:CreateToggle({
    Name = "ESP Entity Merah",
    CurrentValue = false,
    Flag = "EspRed",
    Callback = function(on)
        _G.EspRed = on
        if _G.EspEntity then
            for _, v in pairs(EspFolder:GetChildren()) do
                if not Players:FindFirstChild(v.Name) then
                    local col = on and Color3.fromRGB(255,0,0) or Color3.fromRGB(255,255,255)
                    v.FillColor = col
                    v.OutlineColor = col
                end
            end
        end
    end
})

Visual:CreateToggle({
    Name = "ESP Portal",
    CurrentValue = false,
    Flag = "EspPortal",
    Callback = function(on)
        _G.EspPortal = on
        ClearESP(function(v) return v.Name:lower():find("portal") or v.Name:lower():find("door") end)
        if on then
            local function Scan()
                for _, v in pairs(Workspace:GetDescendants()) do
                    if v:IsA("BasePart") then
                        local n = v.Name:lower()
                        if (n:find("portal") or n:find("door") or n:find("exit")) and not EspFolder:FindFirstChild(v.Name) then
                            MakeESP(v, _G.EspGreen and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,255,255))
                        end
                    end
                end
            end
            Scan()
            Kill("EspPort")
            Connections.EspPort = RunService.Heartbeat:Connect(function()
                if tick() % 1.5 < 0.03 then Scan() end
            end)
        else
            Kill("EspPort")
        end
    end
})

Visual:CreateToggle({
    Name = "ESP Portal Hijau",
    CurrentValue = false,
    Flag = "EspGreen",
    Callback = function(on)
        _G.EspGreen = on
        if _G.EspPortal then
            for _, v in pairs(EspFolder:GetChildren()) do
                if v.Name:lower():find("portal") or v.Name:lower():find("door") then
                    local col = on and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,255,255)
                    v.FillColor = col
                    v.OutlineColor = col
                end
            end
        end
    end
})

Visual:CreateToggle({
    Name = "Fullbright",
    CurrentValue = false,
    Flag = "FB",
    Callback = function(on)
        if on then
            Lighting.Ambient = Color3.new(1,1,1)
            Lighting.OutdoorAmbient = Color3.new(1,1,1)
            Lighting.Brightness = 2.5
            Lighting.ClockTime = 12
            Lighting.FogEnd = 9e9
        else
            Lighting.Ambient = Color3.new(0,0,0)
            Lighting.OutdoorAmbient = Color3.fromRGB(128,128,128)
            Lighting.Brightness = 1
            Lighting.ClockTime = 14
        end
    end
})

Visual:CreateToggle({
    Name = "No Fog",
    CurrentValue = false,
    Flag = "NoFog",
    Callback = function(on)
        Lighting.FogEnd = on and 9e9 or 1000
        Lighting.FogStart = 0
    end
})

-- ================= PLAYER =================
local Player = Window:CreateTab("Player", 4483362458)

Player:CreateToggle({
    Name = "NoClip",
    CurrentValue = false,
    Flag = "NoClip",
    Callback = function(on)
        _G.NoClip = on
        Kill("NC")
        if on then
            Connections.NC = RunService.Stepped:Connect(function()
                local c = LocalPlayer.Character
                if c then
                    for _, p in pairs(c:GetDescendants()) do
                        if p:IsA("BasePart") then p.CanCollide = false end
                    end
                end
            end)
        end
    end
})

Player:CreateToggle({
    Name = "Invisible",
    CurrentValue = false,
    Flag = "Inv",
    Callback = function(on)
        _G.Inv = on
        local function Apply(c)
            if not c then return end
            for _, v in pairs(c:GetDescendants()) do
                if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
                    v.Transparency = on and 1 or 0
                    v.LocalTransparencyModifier = on and 1 or 0
                elseif v:IsA("Decal") or v:IsA("Texture") then
                    v.Transparency = on and 1 or 0
                elseif v:IsA("BillboardGui") or v:IsA("SurfaceGui") then
                    v.Enabled = not on
                end
            end
        end
        Apply(LocalPlayer.Character)
        Kill("InvChar")
        if on then
            Connections.InvChar = LocalPlayer.CharacterAdded:Connect(function(c)
                task.wait(0.25)
                Apply(c)
            end)
        end
    end
})

Player:CreateToggle({
    Name = "Auto Wake Up",
    CurrentValue = false,
    Flag = "Wake",
    Callback = function(on)
        _G.Wake = on
        Kill("Wake")
        if on then
            Connections.Wake = RunService.Heartbeat:Connect(function()
                local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if h then
                    local s = h:GetState()
                    if s == Enum.HumanoidStateType.Physics or s == Enum.HumanoidStateType.Ragdoll or s == Enum.HumanoidStateType.FallingDown then
                        h.PlatformStand = false
                        h:ChangeState(Enum.HumanoidStateType.GettingUp)
                    end
                end
            end)
        end
    end
})

-- ================= TELEPORT =================
local TP = Window:CreateTab("Teleport", 4483362458)
local selected = nil

local drop = TP:CreateDropdown({
    Name = "Pilih Player",
    Options = {"None"},
    CurrentOption = {"None"},
    MultipleOptions = false,
    Flag = "SelPlr",
    Callback = function(o) selected = o[1] end
})

local function RefreshDrop()
    local list = {"None"}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(list, p.Name) end
    end
    drop:Refresh(list)
end
Players.PlayerAdded:Connect(RefreshDrop)
Players.PlayerRemoving:Connect(RefreshDrop)
RefreshDrop()

TP:CreateButton({
    Name = "TP ke Player",
    Callback = function()
        if selected and selected ~= "None" then
            local t = Players:FindFirstChild(selected)
            if t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = t.Character.HumanoidRootPart.CFrame + Vector3.new(0,3,0)
            end
        end
    end
})

TP:CreateButton({
    Name = "TP Portal / Lobby",
    Callback = function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                local n = v.Name:lower()
                if n:find("portal") or n:find("spawn") or n:find("lobby") then
                    hrp.CFrame = v.CFrame + Vector3.new(0,5,0)
                    break
                end
            end
        end
    end
})

TP:CreateButton({
    Name = "TP Main Lobby",
    Callback = function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.CFrame = CFrame.new(0,10,0) end
    end
})

TP:CreateButton({
    Name = "TP Bunker",
    Callback = function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                local n = v.Name:lower()
                if n:find("bunker") or n:find("nuclear") or n:find("nuklir") then
                    hrp.CFrame = v.CFrame + Vector3.new(0,5,0)
                    break
                end
            end
        end
    end
})

-- ================= COMBAT =================
local Combat = Window:CreateTab("Combat", 4483362458)

Combat:CreateToggle({
    Name = "Aimlock Entity",
    CurrentValue = false,
    Flag = "Aim",
    Callback = function(on)
        _G.Aim = on
        Kill("Aim")
        if on then
            Connections.Aim = RunService.RenderStepped:Connect(function()
                local best, dist = nil, 999
                for _, v in pairs(Workspace:GetDescendants()) do
                    if v:IsA("Model") and v:FindFirstChild("HumanoidRootPart") then
                        local n = v.Name:lower()
                        if n:find("entity") or n:find("kitty") or n:find("monster") or n:find("smiler") or n:find("hound") then
                            local pos, onScreen = Camera:WorldToViewportPoint(v.HumanoidRootPart.Position)
                            if onScreen and pos.Z > 0 then
                                local d = (Camera.CFrame.Position - v.HumanoidRootPart.Position).Magnitude
                                if d < dist and d < 180 then
                                    best = v.HumanoidRootPart
                                    dist = d
                                end
                            end
                        end
                    end
                end
                if best then
                    Camera.CFrame = CFrame.new(Camera.CFrame.Position, best.Position)
                end
            end)
        end
    end
})

-- AIMLOCK HEAD
Combat:CreateToggle({
    Name = "Aimlock Head (Entity)",
    CurrentValue = false,
    Flag = "AimHead",
    Callback = function(on)
        _G.AimHead = on
        Kill("AimHead")
        if on then
            Connections.AimHead = RunService.RenderStepped:Connect(function()
                local best, dist = nil, 999
                for _, v in pairs(Workspace:GetDescendants()) do
                    if v:IsA("Model") then
                        local n = v.Name:lower()
                        if n:find("entity") or n:find("kitty") or n:find("monster") or n:find("smiler") or n:find("hound") then
                            local targetPart = v:FindFirstChild("Head") or v:FindFirstChild("head") or v:FindFirstChild("HumanoidRootPart")
                            if targetPart then
                                local pos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
                                if onScreen and pos.Z > 0 then
                                    local d = (Camera.CFrame.Position - targetPart.Position).Magnitude
                                    if d < dist and d < 180 then
                                        best = targetPart
                                        dist = d
                                    end
                                end
                            end
                        end
                    end
                end
                if best then
                    Camera.CFrame = CFrame.new(Camera.CFrame.Position, best.Position)
                end
            end)
        end
    end
})

Combat:CreateToggle({
    Name = "Auto Reload",
    CurrentValue = false,
    Flag = "Reload",
    Callback = function(on)
        _G.Reload = on
        Kill("Reload")
        if on then
            Connections.Reload = RunService.Heartbeat:Connect(function()
                local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if tool then
                    local ammo = tool:FindFirstChild("Ammo") or tool:FindFirstChild("Clip") or tool:FindFirstChild("Bullets")
                    if ammo and ammo.Value <= 0 then
                        local r = tool:FindFirstChild("Reload") or tool:FindFirstChild("reload")
                        if r and r:IsA("RemoteEvent") then
                            r:FireServer()
                        end
                    end
                end
            end)
        end
    end
})

Combat:CreateToggle({
    Name = "Instant Interact",
    CurrentValue = false,
    Flag = "Instant",
    Callback = function(on)
        _G.Instant = on
        Kill("Instant")
        if on then
            for _, v in pairs(Workspace:GetDescendants()) do
                if v:IsA("ProximityPrompt") then
                    v.HoldDuration = 0
                    v.MaxActivationDistance = 120
                    v.RequiresLineOfSight = false
                end
            end
            Connections.Instant = Workspace.DescendantAdded:Connect(function(v)
                if v:IsA("ProximityPrompt") and _G.Instant then
                    v.HoldDuration = 0
                    v.MaxActivationDistance = 120
                    v.RequiresLineOfSight = false
                end
            end)
        end
    end
})

Rayfield:Notify({
    Title = "DARKNES Hub",
    Content = "Backroom loaded (Fast)",
    Duration = 3
})

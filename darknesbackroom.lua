-- // DARKNES Hub
-- // Map: [KITTY] Ruang Belakang
-- // File: darknesbackroom.lua
-- // Fixed & cleaned by Opt

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local Window = Rayfield:CreateWindow({
    Name = "DARKNES Hub",
    LoadingTitle = "Memuat DARKNES Hub...",
    LoadingSubtitle = "by Opt",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "DarknesHub",
        FileName = "DarknesConfig"
    },
    KeySystem = false
})

local Connections = {}
local EspFolder = Instance.new("Folder")
EspFolder.Name = "DARKNES_ESP"
EspFolder.Parent = game:GetService("CoreGui")

local function safeDisconnect(name)
    if Connections[name] then
        Connections[name]:Disconnect()
        Connections[name] = nil
    end
end

local function createESP(object, color)
    if not object or not object.Parent then return end
    local existing = EspFolder:FindFirstChild(object.Name)
    if existing then existing:Destroy() end

    local highlight = Instance.new("Highlight")
    highlight.Name = object.Name
    highlight.Adornee = object
    highlight.FillColor = color
    highlight.FillTransparency = 0.5
    highlight.OutlineColor = color
    highlight.OutlineTransparency = 0
    highlight.Parent = EspFolder
    return highlight
end

local function clearESP(filter)
    for _, v in pairs(EspFolder:GetChildren()) do
        if filter then
            if filter(v) then v:Destroy() end
        else
            v:Destroy()
        end
    end
end

local MainTab = Window:CreateTab("Main", 4483362458)

MainTab:CreateSection("Welcome")
MainTab:CreateLabel("Welcome @" .. LocalPlayer.Name .. "! Apa kabar?")
MainTab:CreateLabel("Noted: Hub/script ini masih tahap pengembangan dan akan diperbarui lagi, tunggu update selanjutnya di komunitas resmi DARKNES Hub! Terima kasih!")

MainTab:CreateSection("Komunitas Resmi")
MainTab:CreateButton({
    Name = "Channel Telegram DARKNES Hub",
    Callback = function()
        setclipboard("https://t.me/Darknes_Hub")
        Rayfield:Notify({Title = "DARKNES Hub", Content = "Link Telegram disalin ke clipboard!", Duration = 3})
    end,
})
MainTab:CreateButton({
    Name = "Channel Discord DARKNES Hub",
    Callback = function()
        setclipboard("https://discord.gg/jzDxbbJhy")
        Rayfield:Notify({Title = "DARKNES Hub", Content = "Link Discord disalin ke clipboard!", Duration = 3})
    end,
})

local VisualTab = Window:CreateTab("Visual", 4483362458)

VisualTab:CreateToggle({
    Name = "ESP Player",
    CurrentValue = false,
    Flag = "EspPlayer",
    Callback = function(Value)
        _G.EspPlayer = Value
        clearESP(function(v)
            return Players:FindFirstChild(v.Name) \~= nil
        end)

        if Value then
            for _, plr in pairs(Players:GetPlayers()) do
                if plr \~= LocalPlayer and plr.Character then
                    createESP(plr.Character, Color3.fromRGB(255, 255, 255))
                end
            end

            safeDisconnect("EspPlayerAdded")
            Connections.EspPlayerAdded = Players.PlayerAdded:Connect(function(plr)
                plr.CharacterAdded:Connect(function(char)
                    if _G.EspPlayer then
                        task.wait(0.5)
                        createESP(char, _G.EspPlayerBlue and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(255, 255, 255))
                    end
                end)
            end)

            for _, plr in pairs(Players:GetPlayers()) do
                if plr \~= LocalPlayer then
                    plr.CharacterAdded:Connect(function(char)
                        if _G.EspPlayer then
                            task.wait(0.5)
                            createESP(char, _G.EspPlayerBlue and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(255, 255, 255))
                        end
                    end)
                end
            end
        end
    end,
})

VisualTab:CreateToggle({
    Name = "ESP Player Berwarna Biru",
    CurrentValue = false,
    Flag = "EspPlayerBlue",
    Callback = function(Value)
        _G.EspPlayerBlue = Value
        if _G.EspPlayer then
            for _, v in pairs(EspFolder:GetChildren()) do
                if Players:FindFirstChild(v.Name) then
                    local color = Value and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(255, 255, 255)
                    v.FillColor = color
                    v.OutlineColor = color
                end
            end
        end
    end,
})

VisualTab:CreateToggle({
    Name = "ESP Entity",
    CurrentValue = false,
    Flag = "EspEntity",
    Callback = function(Value)
        _G.EspEntity = Value
        clearESP(function(v)
            return Players:FindFirstChild(v.Name) == nil and not string.find(v.Name:lower(), "portal")
        end)

        if Value then
            local function scanEntities()
                for _, v in pairs(Workspace:GetDescendants()) do
                    if v:IsA("Model") and (string.find(v.Name:lower(), "entity") or string.find(v.Name:lower(), "monster") or string.find(v.Name:lower(), "kitty") or string.find(v.Name:lower(), "smiler") or string.find(v.Name:lower(), "hound")) then
                        if not EspFolder:FindFirstChild(v.Name) then
                            createESP(v, _G.EspEntityRed and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(255, 255, 255))
                        end
                    end
                end
            end
            scanEntities()

            safeDisconnect("EspEntityScan")
            Connections.EspEntityScan = RunService.Heartbeat:Connect(function()
                if _G.EspEntity then
                    scanEntities()
                end
            end)
        else
            safeDisconnect("EspEntityScan")
        end
    end,
})

VisualTab:CreateToggle({
    Name = "ESP Entity Warna Merah",
    CurrentValue = false,
    Flag = "EspEntityRed",
    Callback = function(Value)
        _G.EspEntityRed = Value
        if _G.EspEntity then
            for _, v in pairs(EspFolder:GetChildren()) do
                if Players:FindFirstChild(v.Name) == nil and not string.find(v.Name:lower(), "portal") then
                    local color = Value and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(255, 255, 255)
                    v.FillColor = color
                    v.OutlineColor = color
                end
            end
        end
    end,
})

VisualTab:CreateToggle({
    Name = "ESP Portal",
    CurrentValue = false,
    Flag = "EspPortal",
    Callback = function(Value)
        _G.EspPortal = Value
        clearESP(function(v)
            return string.find(v.Name:lower(), "portal") or string.find(v.Name:lower(), "door")
        end)

        if Value then
            local function scanPortals()
                for _, v in pairs(Workspace:GetDescendants()) do
                    if v:IsA("BasePart") and (string.find(v.Name:lower(), "portal") or string.find(v.Name:lower(), "door") or string.find(v.Name:lower(), "exit")) then
                        if not EspFolder:FindFirstChild(v.Name) then
                            createESP(v, _G.EspPortalGreen and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255))
                        end
                    end
                end
            end
            scanPortals()

            safeDisconnect("EspPortalScan")
            Connections.EspPortalScan = RunService.Heartbeat:Connect(function()
                if _G.EspPortal then
                    scanPortals()
                end
            end)
        else
            safeDisconnect("EspPortalScan")
        end
    end,
})

VisualTab:CreateToggle({
    Name = "ESP Portal Warna Hijau",
    CurrentValue = false,
    Flag = "EspPortalGreen",
    Callback = function(Value)
        _G.EspPortalGreen = Value
        if _G.EspPortal then
            for _, v in pairs(EspFolder:GetChildren()) do
                if string.find(v.Name:lower(), "portal") or string.find(v.Name:lower(), "door") then
                    local color = Value and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
                    v.FillColor = color
                    v.OutlineColor = color
                end
            end
        end
    end,
})

VisualTab:CreateToggle({
    Name = "Fullbright",
    CurrentValue = false,
    Flag = "Fullbright",
    Callback = function(Value)
        if Value then
            Lighting.Ambient = Color3.fromRGB(255, 255, 255)
            Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
            Lighting.Brightness = 3
            Lighting.ClockTime = 12
            Lighting.FogEnd = 100000
        else
            Lighting.Ambient = Color3.fromRGB(0, 0, 0)
            Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
            Lighting.Brightness = 1
            Lighting.ClockTime = 14
        end
    end,
})

VisualTab:CreateToggle({
    Name = "No Fog",
    CurrentValue = false,
    Flag = "NoFog",
    Callback = function(Value)
        if Value then
            Lighting.FogEnd = 100000
            Lighting.FogStart = 0
        else
            Lighting.FogEnd = 1000
            Lighting.FogStart = 0
        end
    end,
})

local PlayerTab = Window:CreateTab("Player", 4483362458)

PlayerTab:CreateToggle({
    Name = "No Clip",
    CurrentValue = false,
    Flag = "NoClip",
    Callback = function(Value)
        _G.NoClip = Value
        safeDisconnect("NoClip")
        if Value then
            Connections.NoClip = RunService.Stepped:Connect(function()
                if LocalPlayer.Character then
                    for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                        if v:IsA("BasePart") then
                            v.CanCollide = false
                        end
                    end
                end
            end)
        end
    end,
})

PlayerTab:CreateToggle({
    Name = "Invisible (Username & Karakter tak terlihat)",
    CurrentValue = false,
    Flag = "Invisible",
    Callback = function(Value)
        _G.Invisible = Value
        local function applyInvisible(char)
            if not char then return end
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") and v.Name \~= "HumanoidRootPart" then
                    v.Transparency = Value and 1 or 0
                    v.LocalTransparencyModifier = Value and 1 or 0
                elseif v:IsA("Decal") or v:IsA("Texture") then
                    v.Transparency = Value and 1 or 0
                elseif v:IsA("BillboardGui") or v:IsA("SurfaceGui") then
                    v.Enabled = not Value
                end
            end
            local head = char:FindFirstChild("Head")
            if head then
                local nameTag = head:FindFirstChildOfClass("BillboardGui")
                if nameTag then nameTag.Enabled = not Value end
            end
        end

        applyInvisible(LocalPlayer.Character)

        safeDisconnect("InvisibleChar")
        if Value then
            Connections.InvisibleChar = LocalPlayer.CharacterAdded:Connect(function(char)
                task.wait(0.3)
                applyInvisible(char)
            end)
        end
    end,
})

PlayerTab:CreateToggle({
    Name = "Auto Wake Up",
    CurrentValue = false,
    Flag = "AutoWakeUp",
    Callback = function(Value)
        _G.AutoWakeUp = Value
        safeDisconnect("AutoWakeUp")
        if Value then
            Connections.AutoWakeUp = RunService.Heartbeat:Connect(function()
                if LocalPlayer.Character then
                    local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if humanoid then
                        local state = humanoid:GetState()
                        if state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown then
                            humanoid.PlatformStand = false
                            humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
                        end
                    end
                end
            end)
        end
    end,
})

local TeleportTab = Window:CreateTab("Teleport", 4483362458)

local selectedPlayer = nil
local playerDropdown = TeleportTab:CreateDropdown({
    Name = "Pilih Player (Selected)",
    Options = {"None"},
    CurrentOption = {"None"},
    MultipleOptions = false,
    Flag = "SelectedPlayer",
    Callback = function(Option)
        selectedPlayer = Option[1]
    end,
})

local function updateDropdown()
    local plrs = {"None"}
    for _, p in pairs(Players:GetPlayers()) do
        if p \~= LocalPlayer then
            table.insert(plrs, p.Name)
        end
    end
    playerDropdown:Refresh(plrs)
end

Players.PlayerAdded:Connect(updateDropdown)
Players.PlayerRemoving:Connect(updateDropdown)
updateDropdown()

TeleportTab:CreateButton({
    Name = "Teleport to Player",
    Callback = function()
        if selectedPlayer and selectedPlayer \~= "None" then
            local target = Players:FindFirstChild(selectedPlayer)
            if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
            end
        end
    end,
})

TeleportTab:CreateButton({
    Name = "Teleport to Portal (Lobby Awal)",
    Callback = function()
        if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") and (string.find(v.Name:lower(), "portal") or string.find(v.Name:lower(), "spawn") or string.find(v.Name:lower(), "lobby")) then
                LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame + Vector3.new(0, 5, 0)
                break
            end
        end
    end,
})

TeleportTab:CreateButton({
    Name = "Teleport to Main Lobby",
    Callback = function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
        end
    end,
})

TeleportTab:CreateButton({
    Name = "Teleport ke Bunker (Nuklir)",
    Callback = function()
        if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") and (string.find(v.Name:lower(), "bunker") or string.find(v.Name:lower(), "nuclear") or string.find(v.Name:lower(), "nuklir")) then
                LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame + Vector3.new(0, 5, 0)
                break
            end
        end
    end,
})

local CombatTab = Window:CreateTab("Combat", 4483362458)

CombatTab:CreateToggle({
    Name = "Aimlock (Entity di layar)",
    CurrentValue = false,
    Flag = "Aimlock",
    Callback = function(Value)
        _G.Aimlock = Value
        safeDisconnect("Aimlock")
        if Value then
            Connections.Aimlock = RunService.RenderStepped:Connect(function()
                local closest = nil
                local shortest = math.huge
                for _, v in pairs(Workspace:GetDescendants()) do
                    if v:IsA("Model") and v:FindFirstChild("HumanoidRootPart") then
                        local name = v.Name:lower()
                        if string.find(name, "entity") or string.find(name, "kitty") or string.find(name, "monster") or string.find(name, "smiler") or string.find(name, "hound") then
                            local pos, onScreen = Camera:WorldToViewportPoint(v.HumanoidRootPart.Position)
                            if onScreen and pos.Z > 0 then
                                local dist = (Camera.CFrame.Position - v.HumanoidRootPart.Position).Magnitude
                                if dist < shortest and dist < 200 then
                                    closest = v.HumanoidRootPart
                                    shortest = dist
                                end
                            end
                        end
                    end
                end
                if closest then
                    Camera.CFrame = CFrame.new(Camera.CFrame.Position, closest.Position)
                end
            end)
        end
    end,
})

CombatTab:CreateToggle({
    Name = "Auto Reload",
    CurrentValue = false,
    Flag = "AutoReload",
    Callback = function(Value)
        _G.AutoReload = Value
        safeDisconnect("AutoReload")
        if Value then
            Connections.AutoReload = RunService.Heartbeat:Connect(function()
                if LocalPlayer.Character then
                    local tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
                    if tool then
                        local ammo = tool:FindFirstChild("Ammo") or tool:FindFirstChild("Clip") or tool:FindFirstChild("Bullets")
                        if ammo and (ammo:IsA("IntValue") or ammo:IsA("NumberValue")) and ammo.Value <= 0 then
                            local reload = tool:FindFirstChild("Reload") or tool:FindFirstChild("reload")
                            if reload and reload:IsA("RemoteEvent") then
                                reload:FireServer()
                            elseif tool:FindFirstChild("RemoteEvent") then
                                tool.RemoteEvent:FireServer("Reload")
                            end
                        end
                    end
                end
            end)
        end
    end,
})

CombatTab:CreateToggle({
    Name = "Instant Interact",
    CurrentValue = false,
    Flag = "InstantInteract",
    Callback = function(Value)
        _G.InstantInteract = Value
        safeDisconnect("InstantInteract")
        if Value then
            local function applyInstant()
                for _, v in pairs(Workspace:GetDescendants()) do
                    if v:IsA("ProximityPrompt") then
                        v.HoldDuration = 0
                        v.MaxActivationDistance = 150
                        v.RequiresLineOfSight = false
                    end
                end
            end
            applyInstant()
            Connections.InstantInteract = Workspace.DescendantAdded:Connect(function(v)
                if v:IsA("ProximityPrompt") and _G.InstantInteract then
                    v.HoldDuration = 0
                    v.MaxActivationDistance = 150
                    v.RequiresLineOfSight = false
                end
            end)
        end
    end,
})

Rayfield:Notify({
    Title = "DARKNES Hub",
    Content = "Script darknesbackroom.lua berhasil dimuat! (Fixed EOF)",
    Duration = 5,
    Image = 4483362458,
})

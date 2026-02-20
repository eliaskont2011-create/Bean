-- Ultimate Admin Script by maggakos
-- SIMPLE VERSION - Aimbot, ESP, Noclip, and Infinite Jump
-- TEAM CHECK: Manual system that actually works
-- ESP: Shows health and button turns green when enabled
-- FIXED: Aimbot no longer targets dead players

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Create main GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UltimateAdminGUI"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false

-- Main Container
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
MainFrame.BorderColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 2
MainFrame.Position = UDim2.new(0.05, 0, 0.05, 0)
MainFrame.Size = UDim2.new(0, 280, 0, 220)
MainFrame.Active = true
MainFrame.Draggable = true

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TitleBar.BorderSizePixel = 0
TitleBar.Size = UDim2.new(1, 0, 0, 30)

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Parent = TitleBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 10, 0, 0)
Title.Size = UDim2.new(0, 200, 1, 0)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "Rivals Beanbot"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Parent = TitleBar
CloseButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(1, -30, 0, 5)
CloseButton.Size = UDim2.new(0, 20, 0, 20)
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 14

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Parent = TitleBar
MinimizeButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Position = UDim2.new(1, -55, 0, 5)
MinimizeButton.Size = UDim2.new(0, 20, 0, 20)
MinimizeButton.Font = Enum.Font.SourceSansBold
MinimizeButton.Text = "_"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.TextSize = 14

-- Content Area
local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ContentFrame.BorderSizePixel = 0
ContentFrame.Position = UDim2.new(0, 0, 0, 30)
ContentFrame.Size = UDim2.new(1, 0, 1, -30)
ContentFrame.ClipsDescendants = true

-- Features Frame
local FeaturesFrame = Instance.new("ScrollingFrame")
FeaturesFrame.Name = "FeaturesFrame"
FeaturesFrame.Parent = ContentFrame
FeaturesFrame.BackgroundTransparency = 1
FeaturesFrame.BorderSizePixel = 0
FeaturesFrame.Size = UDim2.new(1, 0, 1, 0)
FeaturesFrame.CanvasSize = UDim2.new(0, 0, 0, 250)
FeaturesFrame.ScrollBarThickness = 5
FeaturesFrame.Visible = true

-- Row 1: ESP and Aimbot
local ESPToggle = Instance.new("TextButton")
ESPToggle.Name = "ESPToggle"
ESPToggle.Parent = FeaturesFrame
ESPToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
ESPToggle.BorderSizePixel = 0
ESPToggle.Position = UDim2.new(0, 10, 0, 10)
ESPToggle.Size = UDim2.new(0, 120, 0, 30)
ESPToggle.Font = Enum.Font.SourceSans
ESPToggle.Text = "ESP: OFF"
ESPToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
ESPToggle.TextSize = 14

local AimbotToggle = Instance.new("TextButton")
AimbotToggle.Name = "AimbotToggle"
AimbotToggle.Parent = FeaturesFrame
AimbotToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
AimbotToggle.BorderSizePixel = 0
AimbotToggle.Position = UDim2.new(0, 140, 0, 10)
AimbotToggle.Size = UDim2.new(0, 120, 0, 30)
AimbotToggle.Font = Enum.Font.SourceSans
AimbotToggle.Text = "Aimbot: OFF"
AimbotToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
AimbotToggle.TextSize = 14

-- Row 2: Team Check and Death Check
local TeamCheckToggle = Instance.new("TextButton")
TeamCheckToggle.Name = "TeamCheckToggle"
TeamCheckToggle.Parent = FeaturesFrame
TeamCheckToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
TeamCheckToggle.BorderSizePixel = 0
TeamCheckToggle.Position = UDim2.new(0, 10, 0, 50)
TeamCheckToggle.Size = UDim2.new(0, 120, 0, 30)
TeamCheckToggle.Font = Enum.Font.SourceSans
TeamCheckToggle.Text = "Team Check: OFF"
TeamCheckToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
TeamCheckToggle.TextSize = 14

local DeathCheckToggle = Instance.new("TextButton")
DeathCheckToggle.Name = "DeathCheckToggle"
DeathCheckToggle.Parent = FeaturesFrame
DeathCheckToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
DeathCheckToggle.BorderSizePixel = 0
DeathCheckToggle.Position = UDim2.new(0, 140, 0, 50)
DeathCheckToggle.Size = UDim2.new(0, 120, 0, 30)
DeathCheckToggle.Font = Enum.Font.SourceSans
DeathCheckToggle.Text = "Death Check: ON"
DeathCheckToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
DeathCheckToggle.TextSize = 14

-- Row 3: Noclip and Infinite Jump
local NoclipToggle = Instance.new("TextButton")
NoclipToggle.Name = "NoclipToggle"
NoclipToggle.Parent = FeaturesFrame
NoclipToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
NoclipToggle.BorderSizePixel = 0
NoclipToggle.Position = UDim2.new(0, 10, 0, 90)
NoclipToggle.Size = UDim2.new(0, 120, 0, 30)
NoclipToggle.Font = Enum.Font.SourceSans
NoclipToggle.Text = "Noclip: OFF"
NoclipToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
NoclipToggle.TextSize = 14

local InfiniteJumpToggle = Instance.new("TextButton")
InfiniteJumpToggle.Name = "InfiniteJumpToggle"
InfiniteJumpToggle.Parent = FeaturesFrame
InfiniteJumpToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
InfiniteJumpToggle.BorderSizePixel = 0
InfiniteJumpToggle.Position = UDim2.new(0, 140, 0, 90)
InfiniteJumpToggle.Size = UDim2.new(0, 120, 0, 30)
InfiniteJumpToggle.Font = Enum.Font.SourceSans
InfiniteJumpToggle.Text = "Inf Jump: OFF"
InfiniteJumpToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
InfiniteJumpToggle.TextSize = 14

-- Row 4: Manual Team Management Buttons
local AddTeammateButton = Instance.new("TextButton")
AddTeammateButton.Name = "AddTeammateButton"
AddTeammateButton.Parent = FeaturesFrame
AddTeammateButton.BackgroundColor3 = Color3.fromRGB(60, 100, 180)
AddTeammateButton.BorderSizePixel = 0
AddTeammateButton.Position = UDim2.new(0, 10, 0, 130)
AddTeammateButton.Size = UDim2.new(0, 120, 0, 30)
AddTeammateButton.Font = Enum.Font.SourceSans
AddTeammateButton.Text = "Add Teammate"
AddTeammateButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AddTeammateButton.TextSize = 14

local RemoveTeammateButton = Instance.new("TextButton")
RemoveTeammateButton.Name = "RemoveTeammateButton"
RemoveTeammateButton.Parent = FeaturesFrame
RemoveTeammateButton.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
RemoveTeammateButton.BorderSizePixel = 0
RemoveTeammateButton.Position = UDim2.new(0, 140, 0, 130)
RemoveTeammateButton.Size = UDim2.new(0, 120, 0, 30)
RemoveTeammateButton.Font = Enum.Font.SourceSans
RemoveTeammateButton.Text = "Remove Teammate"
RemoveTeammateButton.TextColor3 = Color3.fromRGB(255, 255, 255)
RemoveTeammateButton.TextSize = 14

-- Row 5: Clear Teams and Team List
local ClearTeamsButton = Instance.new("TextButton")
ClearTeamsButton.Name = "ClearTeamsButton"
ClearTeamsButton.Parent = FeaturesFrame
ClearTeamsButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
ClearTeamsButton.BorderSizePixel = 0
ClearTeamsButton.Position = UDim2.new(0, 10, 0, 170)
ClearTeamsButton.Size = UDim2.new(1, -20, 0, 25)
ClearTeamsButton.Font = Enum.Font.SourceSans
ClearTeamsButton.Text = "Clear All Teammates"
ClearTeamsButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ClearTeamsButton.TextSize = 14

-- Team List Display
local TeamListLabel = Instance.new("TextLabel")
TeamListLabel.Name = "TeamListLabel"
TeamListLabel.Parent = FeaturesFrame
TeamListLabel.BackgroundTransparency = 1
TeamListLabel.Position = UDim2.new(0, 10, 0, 205)
TeamListLabel.Size = UDim2.new(1, -20, 0, 30)
TeamListLabel.Font = Enum.Font.SourceSans
TeamListLabel.Text = "Teammates: None"
TeamListLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
TeamListLabel.TextSize = 12
TeamListLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Notification System
local NotificationFrame = Instance.new("Frame")
NotificationFrame.Name = "NotificationFrame"
NotificationFrame.Parent = ScreenGui
NotificationFrame.BackgroundTransparency = 1
NotificationFrame.Position = UDim2.new(1, -300, 1, -150)
NotificationFrame.Size = UDim2.new(0, 290, 0, 140)

local NotificationLayout = Instance.new("UIListLayout")
NotificationLayout.Name = "NotificationLayout"
NotificationLayout.Parent = NotificationFrame
NotificationLayout.SortOrder = Enum.SortOrder.LayoutOrder
NotificationLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
NotificationLayout.Padding = UDim.new(0, 5)

-- Variables
local espEnabled = false
local aimbotEnabled = false
local noclipEnabled = false
local infiniteJumpEnabled = false
local espConnections = {}
local isMinimized = false
local teamCheckEnabled = false
local deathCheckEnabled = true

-- Noclip and Jump variables
local noclipConnection = nil
local jumpConnection = nil

-- SIMPLE TEAM SYSTEM: Just store UserIds of teammates
local teammates = {}
local teammateNames = {}

-- Functions
local function createNotification(title, text, duration)
    duration = duration or 3
    
    local notification = Instance.new("Frame")
    notification.Name = "Notification"
    notification.Parent = NotificationFrame
    notification.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    notification.BorderSizePixel = 0
    notification.Size = UDim2.new(1, 0, 0, 50)
    notification.ZIndex = 10
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "TitleLabel"
    titleLabel.Parent = notification
    titleLabel.BackgroundTransparency = 1
    titleLabel.Position = UDim2.new(0, 10, 0, 5)
    titleLabel.Size = UDim2.new(1, -20, 0, 20)
    titleLabel.Font = Enum.Font.SourceSansBold
    titleLabel.Text = title
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.TextSize = 16
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Name = "TextLabel"
    textLabel.Parent = notification
    textLabel.BackgroundTransparency = 1
    textLabel.Position = UDim2.new(0, 10, 0, 25)
    textLabel.Size = UDim2.new(1, -20, 0, 20)
    textLabel.Font = Enum.Font.SourceSans
    textLabel.Text = text
    textLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    textLabel.TextSize = 14
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    
    local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local showTween = TweenService:Create(notification, tweenInfo, {Position = UDim2.new(0, 0, 0, 0)})
    showTween:Play()
    
    task.delay(duration, function()
        local hideTween = TweenService:Create(notification, tweenInfo, {Position = UDim2.new(1, 0, 0, 0)})
        hideTween:Play()
        hideTween.Completed:Connect(function()
            notification:Destroy()
        end)
    end)
end

-- SIMPLE Team Check Function
local function isSameTeam(player)
    if not teamCheckEnabled then
        return false
    end
    return teammates[player.UserId] == true
end

-- Update team list display
local function updateTeamListDisplay()
    local count = 0
    local names = ""
    
    for userId, isTeammate in pairs(teammates) do
        if isTeammate then
            local player = Players:GetPlayerByUserId(userId)
            if player then
                count = count + 1
                if names == "" then
                    names = player.Name
                else
                    names = names .. ", " .. player.Name
                end
            end
        end
    end
    
    if count == 0 then
        TeamListLabel.Text = "Teammates: None"
    else
        TeamListLabel.Text = "Teammates (" .. count .. "): " .. names
    end
end

-- Death Check Function - FIXED
local function isPlayerDead(player)
    if not deathCheckEnabled then
        return false
    end
    
    if player.Character then
        local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            return humanoid.Health <= 0
        end
    end
    return true -- If no humanoid found, consider them dead/invalid
end

-- Noclip System
local function toggleNoclip()
    noclipEnabled = not noclipEnabled
    NoclipToggle.Text = "Noclip: " .. (noclipEnabled and "ON" or "OFF")
    NoclipToggle.BackgroundColor3 = noclipEnabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(80, 80, 80)
    
    if noclipEnabled then
        createNotification("Noclip", "Noclip enabled - Walk through walls", 3)
        
        if noclipConnection then
            noclipConnection:Disconnect()
        end
        
        noclipConnection = RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
                for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        createNotification("Noclip", "Noclip disabled", 3)
        
        if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
        end
        
        if LocalPlayer.Character then
            for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

-- INFINITE JUMP SYSTEM
local function toggleInfiniteJump()
    infiniteJumpEnabled = not infiniteJumpEnabled
    InfiniteJumpToggle.Text = "Inf Jump: " .. (infiniteJumpEnabled and "ON" or "OFF")
    InfiniteJumpToggle.BackgroundColor3 = infiniteJumpEnabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(80, 80, 80)
    
    if infiniteJumpEnabled then
        createNotification("Infinite Jump", "Infinite Jump enabled - Press Space to jump infinitely", 3)
        
        if jumpConnection then
            jumpConnection:Disconnect()
        end
        
        jumpConnection = UserInputService.JumpRequest:Connect(function()
            if infiniteJumpEnabled and LocalPlayer.Character then
                local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end
        end)
        
    else
        createNotification("Infinite Jump", "Infinite Jump disabled", 3)
        
        if jumpConnection then
            jumpConnection:Disconnect()
            jumpConnection = nil
        end
    end
end

-- ENHANCED ESP System with Health Display
local function createESP(target)
    if target == LocalPlayer then return end
    if not target.Character then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = target.Name .. "ESP"
    
    if teamCheckEnabled and teammates[target.UserId] then
        highlight.FillColor = Color3.new(0, 0, 1)
        highlight.OutlineColor = Color3.new(0, 0, 1)
    else
        highlight.FillColor = Color3.new(1, 0, 0)
        highlight.OutlineColor = Color3.new(1, 0, 0)
    end
    
    highlight.FillTransparency = 0.8
    highlight.OutlineTransparency = 0
    highlight.Parent = target.Character

    local billboard = Instance.new("BillboardGui")
    billboard.Name = target.Name .. "Info"
    billboard.Adornee = target.Character:WaitForChild("Head")
    billboard.Size = UDim2.new(0, 200, 0, 80)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = target.Character

    local nameLabel = Instance.new("TextLabel")
    if teammates[target.UserId] then
        nameLabel.Text = target.Name .. " [TEAM]"
        nameLabel.TextColor3 = Color3.new(0, 0, 1)
    else
        nameLabel.Text = target.Name .. " [ENEMY]"
        nameLabel.TextColor3 = Color3.new(1, 0, 0)
    end
    
    nameLabel.TextSize = 16
    nameLabel.Font = Enum.Font.SourceSansBold
    nameLabel.BackgroundTransparency = 1
    nameLabel.Size = UDim2.new(1, 0, 0, 25)
    nameLabel.Position = UDim2.new(0, 0, 0, 0)
    nameLabel.Parent = billboard

    local healthText = Instance.new("TextLabel")
    healthText.Name = "HealthText"
    healthText.TextSize = 14
    healthText.Font = Enum.Font.SourceSansBold
    healthText.BackgroundTransparency = 1
    healthText.Size = UDim2.new(1, 0, 0, 20)
    healthText.Position = UDim2.new(0, 0, 0, 25)
    healthText.Text = "Health: 100/100"
    healthText.TextColor3 = Color3.new(0, 1, 0)
    healthText.Parent = billboard

    local healthBarBg = Instance.new("Frame")
    healthBarBg.Name = "HealthBarBg"
    healthBarBg.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    healthBarBg.BorderSizePixel = 0
    healthBarBg.Size = UDim2.new(1, 0, 0, 10)
    healthBarBg.Position = UDim2.new(0, 0, 0, 45)
    healthBarBg.Parent = billboard

    local healthBar = Instance.new("Frame")
    healthBar.Name = "HealthBar"
    healthBar.BackgroundColor3 = Color3.new(0, 1, 0)
    healthBar.BorderSizePixel = 0
    healthBar.Size = UDim2.new(1, 0, 1, 0)
    healthBar.Position = UDim2.new(0, 0, 0, 0)
    healthBar.Parent = healthBarBg

    local distanceLabel = Instance.new("TextLabel")
    distanceLabel.Name = "DistanceLabel"
    distanceLabel.TextSize = 12
    distanceLabel.Font = Enum.Font.SourceSans
    distanceLabel.BackgroundTransparency = 1
    distanceLabel.Size = UDim2.new(1, 0, 0, 15)
    distanceLabel.Position = UDim2.new(0, 0, 0, 60)
    distanceLabel.Text = "Distance: 0"
    distanceLabel.TextColor3 = Color3.new(1, 1, 1)
    distanceLabel.Parent = billboard

    local updateConnection
    updateConnection = RunService.RenderStepped:Connect(function()
        if target.Character and highlight.Parent and billboard.Parent then
            local humanoid = target.Character:FindFirstChild("Humanoid")
            if humanoid then
                local health = math.floor(humanoid.Health)
                local maxHealth = math.floor(humanoid.MaxHealth)
                healthText.Text = "Health: " .. health .. "/" .. maxHealth
                
                local healthPercent = humanoid.Health / humanoid.MaxHealth
                healthBar.Size = UDim2.new(healthPercent, 0, 1, 0)
                
                if healthPercent > 0.5 then
                    healthBar.BackgroundColor3 = Color3.new(0, 1, 0)
                elseif healthPercent > 0.2 then
                    healthBar.BackgroundColor3 = Color3.new(1, 1, 0)
                else
                    healthBar.BackgroundColor3 = Color3.new(1, 0, 0)
                end
                
                if healthPercent > 0.5 then
                    healthText.TextColor3 = Color3.new(0, 1, 0)
                elseif healthPercent > 0.2 then
                    healthText.TextColor3 = Color3.new(1, 1, 0)
                else
                    healthText.TextColor3 = Color3.new(1, 0, 0)
                end
                
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and target.Character:FindFirstChild("HumanoidRootPart") then
                    local localRoot = LocalPlayer.Character.HumanoidRootPart
                    local targetRoot = target.Character.HumanoidRootPart
                    local distance = (localRoot.Position - targetRoot.Position).Magnitude
                    distanceLabel.Text = "Distance: " .. math.floor(distance) .. " studs"
                end
                
                if humanoid.Health <= 0 then
                    highlight.FillColor = Color3.new(0.5, 0.5, 0.5)
                    highlight.OutlineColor = Color3.new(0.5, 0.5, 0.5)
                    healthBar.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
                    healthText.TextColor3 = Color3.new(0.5, 0.5, 0.5)
                    nameLabel.TextColor3 = Color3.new(0.5, 0.5, 0.5)
                end
            end
        else
            updateConnection:Disconnect()
        end
    end)

    table.insert(espConnections, updateConnection)
    
    local charAddedConnection = target.CharacterAdded:Connect(function()
        createESP(target)
    end)
    table.insert(espConnections, charAddedConnection)
    
    local charRemovingConnection = target.CharacterRemoving:Connect(function()
        if highlight then highlight:Destroy() end
        if billboard then billboard:Destroy() end
    end)
    table.insert(espConnections, charRemovingConnection)
end

local function toggleESP()
    espEnabled = not espEnabled
    ESPToggle.Text = "ESP: " .. (espEnabled and "ON" or "OFF")
    ESPToggle.BackgroundColor3 = espEnabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(80, 80, 80)
    
    if espEnabled then
        createNotification("ESP", "ESP enabled - Health bars and distance shown", 3)
        
        for _, target in ipairs(Players:GetPlayers()) do
            if target ~= LocalPlayer and target.Character then
                createESP(target)
            end
        end
        
        local playerAddedConnection = Players.PlayerAdded:Connect(function(target)
            target.CharacterAdded:Connect(function()
                if espEnabled then
                    createESP(target)
                end
            end)
        end)
        table.insert(espConnections, playerAddedConnection)
        
        local deathConnection = LocalPlayer.CharacterAdded:Connect(function()
            task.wait(1)
            if espEnabled then
                for _, target in ipairs(Players:GetPlayers()) do
                    if target ~= LocalPlayer and target.Character then
                        createESP(target)
                    end
                end
            end
        end)
        table.insert(espConnections, deathConnection)
        
    else
        createNotification("ESP", "ESP disabled", 3)
        
        for _, connection in ipairs(espConnections) do
            connection:Disconnect()
        end
        espConnections = {}
        
        for _, player in ipairs(Players:GetPlayers()) do
            if player.Character then
                local esp = player.Character:FindFirstChild(player.Name .. "ESP")
                if esp then esp:Destroy() end
                
                local info = player.Character:FindFirstChild(player.Name .. "Info")
                if info then info:Destroy() end
            end
        end
    end
end

-- FIXED Aimbot Functions - Proper death check
local function getClosestEnemyToCursor()
    local closestPlayer = nil
    local shortestDistance = math.huge

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            
            if teamCheckEnabled and teammates[player.UserId] then
                continue
            end
            
            -- CRITICAL FIX: Properly check if player is alive and valid
            local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
            if not humanoid or humanoid.Health <= 0 then
                continue -- Skip dead or invalid players
            end
            
            local head = player.Character:FindFirstChild("Head")
            if not head then
                continue -- Skip if no head
            end
            
            local screenPoint, onScreen = Camera:WorldToScreenPoint(head.Position)
            if onScreen then
                local distance = (Vector2.new(screenPoint.X, screenPoint.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
                if distance < shortestDistance then
                    shortestDistance = distance
                    closestPlayer = player
                end
            end
        end
    end

    return closestPlayer
end

local function toggleAimbot()
    aimbotEnabled = not aimbotEnabled
    AimbotToggle.Text = "Aimbot: " .. (aimbotEnabled and "ON" or "OFF")
    AimbotToggle.BackgroundColor3 = aimbotEnabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(80, 80, 80)
    
    if aimbotEnabled then
        createNotification("Aimbot", "Aimbot enabled - Hold Right Click", 3)
    else
        createNotification("Aimbot", "Aimbot disabled", 3)
    end
end

local function toggleTeamCheck()
    teamCheckEnabled = not teamCheckEnabled
    TeamCheckToggle.Text = "Team Check: " .. (teamCheckEnabled and "ON" or "OFF")
    TeamCheckToggle.BackgroundColor3 = teamCheckEnabled and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(80, 80, 80)
    
    if teamCheckEnabled then
        createNotification("Team Check", "Team Check ON - Add teammates manually", 3)
        createNotification("Tip", "Teammates = Blue, Enemies = Red", 3)
    else
        createNotification("Team Check", "Team Check OFF", 3)
    end
    
    if espEnabled then
        toggleESP()
        task.wait(0.1)
        toggleESP()
    end
end

local function toggleDeathCheck()
    deathCheckEnabled = not deathCheckEnabled
    DeathCheckToggle.Text = "Death Check: " .. (deathCheckEnabled and "ON" or "OFF")
    DeathCheckToggle.BackgroundColor3 = deathCheckEnabled and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(80, 80, 80)
    
    if deathCheckEnabled then
        createNotification("Death Check", "Death check ON - Skip dead players", 3)
    else
        createNotification("Death Check", "Death check OFF - Target dead players", 3)
    end
end

-- Add teammate function
local function addTeammate()
    createNotification("Add Teammate", "Click on a player to add as teammate", 5)
    
    local connection
    connection = Mouse.Button1Down:Connect(function()
        local target = Mouse.Target
        if target and target.Parent then
            local character = target.Parent
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                local player = Players:GetPlayerFromCharacter(character)
                if player and player ~= LocalPlayer then
                    teammates[player.UserId] = true
                    createNotification("Team", "Added " .. player.Name .. " as teammate", 3)
                    updateTeamListDisplay()
                    
                    if espEnabled then
                        toggleESP()
                        task.wait(0.1)
                        toggleESP()
                    end
                end
            end
        end
        connection:Disconnect()
    end)
end

-- Remove teammate function
local function removeTeammate()
    createNotification("Remove Teammate", "Click on a player to remove from team", 5)
    
    local connection
    connection = Mouse.Button1Down:Connect(function()
        local target = Mouse.Target
        if target and target.Parent then
            local character = target.Parent
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                local player = Players:GetPlayerFromCharacter(character)
                if player and player ~= LocalPlayer then
                    teammates[player.UserId] = nil
                    createNotification("Team", "Removed " .. player.Name .. " from team", 3)
                    updateTeamListDisplay()
                    
                    if espEnabled then
                        toggleESP()
                        task.wait(0.1)
                        toggleESP()
                    end
                end
            end
        end
        connection:Disconnect()
    end)
end

-- Clear all teammates
local function clearAllTeammates()
    teammates = {}
    createNotification("Team", "Cleared all teammates", 3)
    updateTeamListDisplay()
    
    if espEnabled then
        toggleESP()
        task.wait(0.1)
        toggleESP()
    end
end

-- Minimize Function
local function toggleMinimize()
    isMinimized = not isMinimized
    
    if isMinimized then
        ContentFrame.Visible = false
        MainFrame.Size = UDim2.new(0, 280, 0, 30)
        MinimizeButton.Text = "+"
        createNotification("GUI", "GUI minimized", 2)
    else
        ContentFrame.Visible = true
        MainFrame.Size = UDim2.new(0, 280, 0, 220)
        MinimizeButton.Text = "_"
        createNotification("GUI", "GUI restored", 2)
    end
end

-- Event Connections
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    createNotification("GUI", "GUI closed", 2)
end)

MinimizeButton.MouseButton1Click:Connect(toggleMinimize)

-- Feature toggles
ESPToggle.MouseButton1Click:Connect(toggleESP)
AimbotToggle.MouseButton1Click:Connect(toggleAimbot)
NoclipToggle.MouseButton1Click:Connect(toggleNoclip)
InfiniteJumpToggle.MouseButton1Click:Connect(toggleInfiniteJump)
TeamCheckToggle.MouseButton1Click:Connect(toggleTeamCheck)
DeathCheckToggle.MouseButton1Click:Connect(toggleDeathCheck)

-- Team management buttons
AddTeammateButton.MouseButton1Click:Connect(addTeammate)
RemoveTeammateButton.MouseButton1Click:Connect(removeTeammate)
ClearTeamsButton.MouseButton1Click:Connect(clearAllTeammates)

-- Keybinds
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed then
        if input.KeyCode == Enum.KeyCode.F1 then
            toggleESP()
        elseif input.KeyCode == Enum.KeyCode.F2 then
            toggleAimbot()
        elseif input.KeyCode == Enum.KeyCode.F3 then
            toggleMinimize()
        elseif input.KeyCode == Enum.KeyCode.F4 then
            toggleNoclip()
        elseif input.KeyCode == Enum.KeyCode.F5 then
            toggleInfiniteJump()
        elseif input.KeyCode == Enum.KeyCode.T then
            toggleTeamCheck()
        elseif input.KeyCode == Enum.KeyCode.D then
            toggleDeathCheck()
        end
    end
end)

-- FIXED Aimbot loop - Now properly respects death check
RunService.RenderStepped:Connect(function()
    if aimbotEnabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = getClosestEnemyToCursor()
        if target and target.Character and target.Character:FindFirstChild("Head") then
            local shouldAim = true
            
            if teamCheckEnabled and teammates[target.UserId] then
                shouldAim = false
            end
            
            -- CRITICAL FIX: Double-check death status in the aim loop
            if deathCheckEnabled then
                local humanoid = target.Character:FindFirstChildOfClass("Humanoid")
                if not humanoid or humanoid.Health <= 0 then
                    shouldAim = false
                end
            end
            
            if shouldAim then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.Head.Position)
            end
        end
    end
end)

-- Initialize
createNotification("Aimbot & ESP", "Loaded successfully!", 5)
createNotification("Controls", "F1: ESP (Green=ON), F2: Aimbot, F3: Minimize, F4: Noclip, F5: Inf Jump", 5)
createNotification("Team System", "USE MANUAL TEAM SELECTION", 5)
createNotification("ESP Features", "Health bars, health numbers, and distance shown", 5)
createNotification("FIXED", "Aimbot no longer targets dead players", 5)

-- Persist across respawns
LocalPlayer.CharacterAdded:Connect(function(character)
    if noclipEnabled then
        noclipEnabled = false
        NoclipToggle.Text = "Noclip: OFF"
        NoclipToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
        end
    end
    
    if infiniteJumpEnabled then
        infiniteJumpEnabled = false
        InfiniteJumpToggle.Text = "Inf Jump: OFF"
        InfiniteJumpToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        if jumpConnection then
            jumpConnection:Disconnect()
            jumpConnection = nil
        end
    end
    
    if espEnabled then
        task.wait(1)
        for _, target in ipairs(Players:GetPlayers()) do
            if target ~= LocalPlayer and target.Character then
                createESP(target)
            end
        end
    end
    
    createNotification("Respawn", "Character respawned - Features reset", 3)
end)
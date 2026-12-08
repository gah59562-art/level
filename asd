--==================================================
-- GHOST | AUTO LEVEL & MASTER V6
-- DELTA EDITION - ANDROID
-- Local Monitoring & Control Panel
--==================================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local Backpack = Player:WaitForChild("Backpack")

--==================================================
-- SETTINGS
--==================================================

local Settings = {
    Tracking = true,
    Priority = "Kitsune",
    SearchRadius = 1500,
    Minimize = false
}

local Running = true

--==================================================
-- GUI PARENT
--==================================================

local GUIParent = Player:WaitForChild("PlayerGui")

if type(gethui) == "function" then
    local success, result = pcall(gethui)

    if success and result then
        GUIParent = result
    end
end

-- Remove old GUI
local OldGUI = GUIParent:FindFirstChild("GHOST_V6")

if OldGUI then
    OldGUI:Destroy()
end

--==================================================
-- GUI
--==================================================

local GUI = Instance.new("ScreenGui")
GUI.Name = "GHOST_V6"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = GUIParent

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(310, 355)
Main.Position = UDim2.new(0.5, -155, 0.5, -177)
Main.BackgroundColor3 = Color3.fromRGB(19, 20, 30)
Main.BorderSizePixel = 0
Main.Parent = GUI

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(130, 75, 230)
Stroke.Thickness = 1.5
Stroke.Parent = Main

--==================================================
-- DRAG SYSTEM
--==================================================

local Dragging = false
local DragStart
local StartPosition

Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then

        Dragging = true
        DragStart = input.Position
        StartPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not Dragging then return end

    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseMovement then

        local Delta = input.Position - DragStart

        Main.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + Delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + Delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = false
    end
end)

--==================================================
-- UI HELPERS
--==================================================

local function CreateLabel(name, text, position, size)

    local Label = Instance.new("TextLabel")

    Label.Name = name
    Label.Text = text
    Label.Position = position
    Label.Size = size

    Label.BackgroundTransparency = 1
    Label.TextColor3 = Color3.fromRGB(240, 240, 245)

    Label.TextSize = 14
    Label.Font = Enum.Font.GothamBold

    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.TextTruncate = Enum.TextTruncate.AtEnd

    Label.Parent = Main

    return Label
end

local function CreateButton(name, text, position, size)

    local Button = Instance.new("TextButton")

    Button.Name = name
    Button.Text = text
    Button.Position = position
    Button.Size = size

    Button.BackgroundColor3 = Color3.fromRGB(48, 43, 68)
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)

    Button.TextSize = 13
    Button.Font = Enum.Font.GothamBold

    Button.AutoButtonColor = true
    Button.Parent = Main

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 7)
    Corner.Parent = Button

    return Button
end

--==================================================
-- TITLE
--==================================================

local Title = CreateLabel(
    "Title",
    "GHOST AUTO LEVEL & MASTER V6",
    UDim2.fromOffset(12, 8),
    UDim2.fromOffset(250, 30)
)

Title.TextSize = 16
Title.TextColor3 = Color3.fromRGB(180, 130, 255)

local Close = CreateButton(
    "Close",
    "X",
    UDim2.fromOffset(273, 8),
    UDim2.fromOffset(25, 25)
)

--==================================================
-- STATUS
--==================================================

local Status = CreateLabel(
    "Status",
    "STATUS: RUNNING",
    UDim2.fromOffset(13, 48),
    UDim2.fromOffset(280, 23)
)

local LevelLabel = CreateLabel(
    "Level",
    "LEVEL: Detecting...",
    UDim2.fromOffset(13, 77),
    UDim2.fromOffset(280, 23)
)

local HealthLabel = CreateLabel(
    "Health",
    "PLAYER HP: Detecting...",
    UDim2.fromOffset(13, 105),
    UDim2.fromOffset(280, 23)
)

local TargetLabel = CreateLabel(
    "Target",
    "TARGET: Searching...",
    UDim2.fromOffset(13, 133),
    UDim2.fromOffset(280, 23)
)

local EnemyHealth = CreateLabel(
    "EnemyHealth",
    "ENEMY HP: --",
    UDim2.fromOffset(13, 161),
    UDim2.fromOffset(280, 23)
)

local WeaponLabel = CreateLabel(
    "Weapon",
    "EQUIPPED: None",
    UDim2.fromOffset(13, 189),
    UDim2.fromOffset(280, 23)
)

local PriorityLabel = CreateLabel(
    "Priority",
    "PRIORITY: Kitsune",
    UDim2.fromOffset(13, 217),
    UDim2.fromOffset(280, 23)
)

--==================================================
-- TRACKING BUTTON
--==================================================

local TrackButton = CreateButton(
    "Tracking",
    "TRACKING: ON",
    UDim2.fromOffset(12, 251),
    UDim2.fromOffset(286, 34)
)

TrackButton.MouseButton1Click:Connect(function()

    Settings.Tracking = not Settings.Tracking

    TrackButton.Text = Settings.Tracking
        and "TRACKING: ON"
        or "TRACKING: OFF"

    TrackButton.BackgroundColor3 = Settings.Tracking
        and Color3.fromRGB(50, 110, 75)
        or Color3.fromRGB(110, 45, 45)

end)

--==================================================
-- PRIORITY BUTTONS
--==================================================

local SwordButton = CreateButton(
    "Sword",
    "SWORD",
    UDim2.fromOffset(12, 294),
    UDim2.fromOffset(90, 32)
)

local KitsuneButton = CreateButton(
    "Kitsune",
    "KITSUNE",
    UDim2.fromOffset(109, 294),
    UDim2.fromOffset(90, 32)
)

local FightingButton = CreateButton(
    "Fighting",
    "FIGHT",
    UDim2.fromOffset(206, 294),
    UDim2.fromOffset(92, 32)
)

local function SetPriority(name)

    Settings.Priority = name

    PriorityLabel.Text = "PRIORITY: " .. string.upper(name)

    SwordButton.BackgroundColor3 =
        name == "Sword"
        and Color3.fromRGB(100, 65, 160)
        or Color3.fromRGB(48, 43, 68)

    KitsuneButton.BackgroundColor3 =
        name == "Kitsune"
        and Color3.fromRGB(100, 65, 160)
        or Color3.fromRGB(48, 43, 68)

    FightingButton.BackgroundColor3 =
        name == "Fighting Style"
        and Color3.fromRGB(100, 65, 160)
        or Color3.fromRGB(48, 43, 68)
end

SwordButton.MouseButton1Click:Connect(function()
    SetPriority("Sword")
end)

KitsuneButton.MouseButton1Click:Connect(function()
    SetPriority("Kitsune")
end)

FightingButton.MouseButton1Click:Connect(function()
    SetPriority("Fighting Style")
end)

--==================================================
-- LEVEL DETECTION
--==================================================

local function GetLevel()

    local Leaderstats = Player:FindFirstChild("leaderstats")

    if not Leaderstats then
        return "Unknown"
    end

    for _, Value in ipairs(Leaderstats:GetChildren()) do

        if string.find(string.lower(Value.Name), "level") then

            if Value:IsA("IntValue")
            or Value:IsA("NumberValue") then

                return tostring(Value.Value)
            end
        end
    end

    return "Unknown"
end

--==================================================
-- CHARACTER DETECTION
--==================================================

local function GetCharacterInfo()

    local Character = Player.Character

    if not Character then
        return nil
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    local Root = Character:FindFirstChild("HumanoidRootPart")

    if not Humanoid or not Root then
        return nil
    end

    return Character, Humanoid, Root
end

--==================================================
-- EQUIPPED TOOL
--==================================================

local function GetEquippedTool(Character)

    for _, Item in ipairs(Character:GetChildren()) do

        if Item:IsA("Tool") then
            return Item.Name
        end
    end

    return "None"
end

--==================================================
-- NEAREST NPC
--==================================================

local function GetNearestNPC(Root)

    local Folder = workspace:FindFirstChild("Enemies")

    if not Folder then
        return nil
    end

    local Nearest = nil
    local ShortestDistance = Settings.SearchRadius

    for _, Enemy in ipairs(Folder:GetChildren()) do

        if Enemy:IsA("Model") then

            local Humanoid =
                Enemy:FindFirstChildOfClass("Humanoid")

            local EnemyRoot =
                Enemy:FindFirstChild("HumanoidRootPart")

            if Humanoid and EnemyRoot and Humanoid.Health > 0 then

                local Distance =
                    (Root.Position - EnemyRoot.Position).Magnitude

                if Distance < ShortestDistance then

                    ShortestDistance = Distance
                    Nearest = Enemy
                end
            end
        end
    end

    return Nearest, ShortestDistance
end

--==================================================
-- UPDATE SYSTEM
--==================================================

local function UpdatePanel()

    local Character, Humanoid, Root = GetCharacterInfo()

    LevelLabel.Text = "LEVEL: " .. GetLevel()

    if not Character then

        HealthLabel.Text = "PLAYER HP: Respawning..."
        WeaponLabel.Text = "EQUIPPED: None"

        return
    end

    HealthLabel.Text = string.format(
        "PLAYER HP: %d / %d",
        Humanoid.Health,
        Humanoid.MaxHealth
    )

    WeaponLabel.Text =
        "EQUIPPED: " .. GetEquippedTool(Character)

    PriorityLabel.Text =
        "PRIORITY: " .. string.upper(Settings.Priority)

    if not Settings.Tracking then

        TargetLabel.Text = "TARGET: Tracking OFF"
        EnemyHealth.Text = "ENEMY HP: --"

        return
    end

    local Enemy, Distance = GetNearestNPC(Root)

    if not Enemy then

        TargetLabel.Text = "TARGET: None Found"
        EnemyHealth.Text = "ENEMY HP: --"

        return
    end

    local EnemyHumanoid =
        Enemy:FindFirstChildOfClass("Humanoid")

    TargetLabel.Text = string.format(
        "TARGET: %s | %.0f studs",
        Enemy.Name,
        Distance
    )

    EnemyHealth.Text = string.format(
        "ENEMY HP: %d / %d",
        EnemyHumanoid.Health,
        EnemyHumanoid.MaxHealth
    )
end

--==================================================
-- MINIMIZE
--==================================================

local Minimize = CreateButton(
    "Minimize",
    "_",
    UDim2.fromOffset(245, 8),
    UDim2.fromOffset(25, 25)
)

Minimize.MouseButton1Click:Connect(function()

    Settings.Minimize = not Settings.Minimize

    for _, Object in ipairs(Main:GetChildren()) do

        if Object ~= Title
        and Object ~= Close
        and Object ~= Minimize
        and Object ~= Stroke
        and Object ~= Corner then

            Object.Visible = not Settings.Minimize
        end
    end

    Main.Size = Settings.Minimize
        and UDim2.fromOffset(310, 43)
        or UDim2.fromOffset(310, 355)
end)

--==================================================
-- CLOSE
--==================================================

Close.MouseButton1Click:Connect(function()

    Running = false
    GUI:Destroy()

end)

--==================================================
-- MAIN LOOP
--==================================================

task.spawn(function()

    while Running and GUI.Parent do

        local Success, Error = pcall(UpdatePanel)

        if not Success then
            Status.Text = "STATUS: UPDATE ERROR"
            warn("[GHOST V6]", Error)
        end

        task.wait(1)
    end
end)

--==================================================
-- INITIALIZATION
--==================================================

SetPriority("Kitsune")

TrackButton.BackgroundColor3 =
    Color3.fromRGB(50, 110, 75)

print("GHOST AUTO LEVEL & MASTER V6 LOADED")

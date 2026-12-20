--========================================--
--              DRAVEX HUB                --
--       RED / BLACK MOBILE REDESIGN      --
--========================================--

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local ConfigFile = "DRAVEX_HUB_CONFIG.json"

local Settings = {
    Fly = false,
    Camlock = false,
    WalkSpeed = 16,
    JumpPower = 50,
    FullBright = false
}

--========================================--
--                 THEME                  --
--========================================--

local RED = Color3.fromRGB(218, 35, 48)
local RED_DARK = Color3.fromRGB(92, 15, 25)
local PANEL = Color3.fromRGB(17, 15, 19)
local CARD = Color3.fromRGB(30, 23, 28)
local MUTED = Color3.fromRGB(160, 145, 150)
local WHITE = Color3.fromRGB(245, 240, 242)

local function Corner(object, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 12)
    c.Parent = object
    return c
end

local function Stroke(object, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or RED
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    s.Parent = object
    return s
end

local function Label(parent, text, size, position, textSize, color, font)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Size = size
    l.Position = position
    l.Text = text
    l.TextColor3 = color or WHITE
    l.TextSize = textSize or 14
    l.Font = font or Enum.Font.Gotham
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

--========================================--
--                 GUI                    --
--========================================--

local GUI = Instance.new("ScreenGui")
GUI.Name = "DRAVEX_HUB"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() GUI.Parent = gethui() end)
if not GUI.Parent then
    GUI.Parent = Player:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0.92, 0, 0.76, 0)
Main.Position = UDim2.new(0.5, 0, 0.5, 0)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = PANEL
Main.BackgroundTransparency = 0.04
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = GUI
Corner(Main, 22)
Stroke(Main, RED_DARK, 2)

local sizeLimit = Instance.new("UISizeConstraint")
sizeLimit.MinSize = Vector2.new(290, 330)
sizeLimit.MaxSize = Vector2.new(720, 590)
sizeLimit.Parent = Main

-- Subtle topographic-style background lines
local Pattern = Instance.new("ImageLabel")
Pattern.Name = "BackgroundPattern"
Pattern.BackgroundTransparency = 1
Pattern.Image = "rbxassetid://5553946656"
Pattern.ImageTransparency = 0.91
Pattern.ScaleType = Enum.ScaleType.Tile
Pattern.TileSize = UDim2.new(0, 180, 0, 180)
Pattern.Size = UDim2.new(1, 0, 1, 0)
Pattern.ZIndex = 0
Pattern.Parent = Main

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, -24, 0, 64)
Header.Position = UDim2.new(0, 12, 0, 8)
Header.BackgroundColor3 = Color3.fromRGB(24, 18, 22)
Header.BackgroundTransparency = 0.08
Header.BorderSizePixel = 0
Header.ZIndex = 2
Header.Parent = Main
Corner(Header, 15)

local Avatar = Instance.new("ImageLabel")
Avatar.Size = UDim2.new(0, 44, 0, 44)
Avatar.Position = UDim2.new(0, 10, 0.5, -22)
Avatar.BackgroundColor3 = RED_DARK
Avatar.Image = ""
Avatar.Parent = Header
Avatar.ZIndex = 3
Corner(Avatar, 12)
Stroke(Avatar, RED, 1)

local Title = Label(Header, "DRAVEX HUB", UDim2.new(0.58, -55, 0, 25),
    UDim2.new(0, 64, 0, 9), 18, WHITE, Enum.Font.GothamBlack)
Title.ZIndex = 3

local Subtitle = Label(Header, "PREMIUM SCRIPT  •  MOBILE", UDim2.new(0.62, -55, 0, 16),
    UDim2.new(0, 65, 0, 35), 8, RED, Enum.Font.GothamBold)
Subtitle.ZIndex = 3

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 38, 0, 38)
Minimize.Position = UDim2.new(1, -48, 0.5, -19)
Minimize.BackgroundColor3 = RED_DARK
Minimize.Text = "—"
Minimize.TextColor3 = WHITE
Minimize.TextSize = 22
Minimize.Font = Enum.Font.GothamBold
Minimize.ZIndex = 4
Minimize.Parent = Header
Corner(Minimize, 11)

-- Drag support (mouse + touch)
local function MakeDraggable(object, dragArea)
    local dragging, dragStart, startPosition = false, nil, nil
    dragArea.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = object.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            object.Position = UDim2.new(startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
        end
    end)
end
MakeDraggable(Main, Header)

local Mini = Instance.new("TextButton")
Mini.Size = UDim2.new(0, 124, 0, 43)
Mini.Position = UDim2.new(0, 18, 0.5, 0)
Mini.BackgroundColor3 = PANEL
Mini.Text = "DRAVEX  ◈"
Mini.TextColor3 = WHITE
Mini.TextSize = 14
Mini.Font = Enum.Font.GothamBlack
Mini.Visible = false
Mini.Parent = GUI
Corner(Mini, 13)
Stroke(Mini, RED, 1.5)
MakeDraggable(Mini, Mini)

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Mini.Visible = true
end)
Mini.MouseButton1Click:Connect(function()
    Main.Visible = true
    Mini.Visible = false
end)

--========================================--
--            PAGE TITLE / SEARCH         --
--========================================--

local PageKicker = Label(Main, "DRAVEX  /  CONTROL CENTER",
    UDim2.new(1, -30, 0, 14), UDim2.new(0, 20, 0, 82), 8, RED, Enum.Font.GothamBold)
PageKicker.ZIndex = 2

local PageTitle = Label(Main, "MAIN", UDim2.new(0.45, 0, 0, 34),
    UDim2.new(0, 20, 0, 98), 24, WHITE, Enum.Font.GothamBlack)
PageTitle.ZIndex = 2

local Search = Instance.new("TextBox")
Search.Size = UDim2.new(0.48, -12, 0, 34)
Search.Position = UDim2.new(0.52, 0, 0, 100)
Search.BackgroundColor3 = Color3.fromRGB(35, 26, 31)
Search.PlaceholderText = "⌕  Search features..."
Search.PlaceholderColor3 = MUTED
Search.Text = ""
Search.TextColor3 = WHITE
Search.TextSize = 11
Search.Font = Enum.Font.Gotham
Search.ClearTextOnFocus = false
Search.Parent = Main
Search.ZIndex = 3
Corner(Search, 17)
Stroke(Search, RED_DARK, 1)

--========================================--
--                 TABS                   --
--========================================--

local TabHolder = Instance.new("Frame")
TabHolder.Size = UDim2.new(1, -24, 0, 34)
TabHolder.Position = UDim2.new(0, 12, 0, 142)
TabHolder.BackgroundTransparency = 1
TabHolder.ZIndex = 3
TabHolder.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
TabLayout.Padding = UDim.new(0, 6)
TabLayout.Parent = TabHolder

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -24, 1, -190)
Content.Position = UDim2.new(0, 12, 0, 184)
Content.BackgroundTransparency = 1
Content.Parent = Main
Content.ZIndex = 2

local Tabs, TabButtons = {}, {}
local CurrentTab = "Main"

local function CreateTab(name)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0, 72, 1, 0)
    Button.BackgroundColor3 = Color3.fromRGB(35, 26, 31)
    Button.Text = name:upper()
    Button.TextColor3 = MUTED
    Button.TextSize = 9
    Button.Font = Enum.Font.GothamBold
    Button.Parent = TabHolder
    Button.ZIndex = 4
    Corner(Button, 10)

    local Page = Instance.new("ScrollingFrame")
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.ScrollBarThickness = 2
    Page.ScrollBarImageColor3 = RED
    Page.CanvasSize = UDim2.new(0, 0, 0, 0)
    Page.Visible = false
    Page.Parent = Content
    Page.ZIndex = 2

    local Grid = Instance.new("UIGridLayout")
    Grid.CellPadding = UDim2.new(0, 9, 0, 9)
    Grid.CellSize = UDim2.new(0.5, -5, 0, 78)
    Grid.SortOrder = Enum.SortOrder.LayoutOrder
    Grid.Parent = Page
    Grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        Page.CanvasSize = UDim2.new(0, 0, 0, Grid.AbsoluteContentSize.Y + 12)
    end)

    Tabs[name] = Page
    TabButtons[name] = Button

    Button.MouseButton1Click:Connect(function()
        CurrentTab = name
        PageTitle.Text = name:upper()
        for tab, page in pairs(Tabs) do
            page.Visible = tab == name
            TabButtons[tab].BackgroundColor3 = tab == name and RED_DARK
                or Color3.fromRGB(35, 26, 31)
            TabButtons[tab].TextColor3 = tab == name and WHITE or MUTED
        end
        Search.Text = ""
        for _, item in ipairs(Page:GetChildren()) do
            if item:IsA("GuiObject") then item.Visible = true end
        end
    end)
    return Page
end

local MainTab = CreateTab("Main")
local SlidesTab = CreateTab("Slides")
local UtilityTab = CreateTab("Utility")
local SettingsTab = CreateTab("Settings")

--========================================--
--             FEATURE CARDS              --
--========================================--

local function CreateCard(parent, name, description, icon, callback, isToggle)
    local Card = Instance.new("TextButton")
    Card.Name = name
    Card.Size = UDim2.new(0, 100, 0, 78)
    Card.BackgroundColor3 = CARD
    Card.Text = ""
    Card.AutoButtonColor = false
    Card.Parent = parent
    Card.ZIndex = 3
    Corner(Card, 14)
    Stroke(Card, RED_DARK, 1)

    local Accent = Instance.new("Frame")
    Accent.Size = UDim2.new(0, 3, 1, -18)
    Accent.Position = UDim2.new(0, 0, 0, 9)
    Accent.BackgroundColor3 = RED
    Accent.BorderSizePixel = 0
    Accent.Parent = Card
    Accent.ZIndex = 4
    Corner(Accent, 3)

    local Icon = Instance.new("TextLabel")
    Icon.Size = UDim2.new(0, 34, 0, 34)
    Icon.Position = UDim2.new(0, 10, 0.5, -17)
    Icon.BackgroundColor3 = RED_DARK
    Icon.Text = icon or "◇"
    Icon.TextColor3 = WHITE
    Icon.TextSize = 17
    Icon.Font = Enum.Font.GothamBold
    Icon.Parent = Card
    Icon.ZIndex = 4
    Corner(Icon, 10)

    local Name = Label(Card, name:upper(), UDim2.new(1, -54, 0, 20),
        UDim2.new(0, 51, 0, 13), 11, WHITE, Enum.Font.GothamBold)
    Name.ZIndex = 4

    local Desc = Label(Card, description, UDim2.new(1, -57, 0, 25),
        UDim2.new(0, 51, 0, 34), 8, MUTED, Enum.Font.Gotham)
    Desc.TextWrapped = true
    Desc.ZIndex = 4

    local state = false
    local Status = Instance.new("TextLabel")
    Status.Size = UDim2.new(0, 28, 0, 14)
    Status.Position = UDim2.new(1, -36, 1, -19)
    Status.BackgroundTransparency = 1
    Status.Text = isToggle and "OFF" or "OPEN"
    Status.TextColor3 = MUTED
    Status.TextSize = 7
    Status.Font = Enum.Font.GothamBold
    Status.Parent = Card
    Status.ZIndex = 4

    Card.MouseButton1Click:Connect(function()
        if isToggle then
            state = not state
            Status.Text = state and "ON" or "OFF"
            Status.TextColor3 = state and Color3.fromRGB(255, 90, 100) or MUTED
            Stroke(Card, state and RED or RED_DARK, state and 1.6 or 1)
        end
        callback(state)
    end)
    return Card
end

local function CreateSlider(parent, name, default, minValue, maxValue, callback)
    local Card = Instance.new("Frame")
    Card.Name = name
    Card.Size = UDim2.new(0, 100, 0, 88)
    Card.BackgroundColor3 = CARD
    Card.Parent = parent
    Card.ZIndex = 3
    Corner(Card, 14)
    Stroke(Card, RED_DARK, 1)

    Label(Card, name:upper(), UDim2.new(1, -18, 0, 20),
        UDim2.new(0, 12, 0, 9), 10, WHITE, Enum.Font.GothamBold).ZIndex = 4

    local Value = Label(Card, tostring(default), UDim2.new(0, 45, 0, 20),
        UDim2.new(1, -55, 0, 9), 10, RED, Enum.Font.GothamBold)
    Value.TextXAlignment = Enum.TextXAlignment.Right
    Value.ZIndex = 4

    local Bar = Instance.new("TextButton")
    Bar.Size = UDim2.new(1, -24, 0, 7)
    Bar.Position = UDim2.new(0, 12, 0, 53)
    Bar.BackgroundColor3 = Color3.fromRGB(65, 48, 55)
    Bar.Text = ""
    Bar.AutoButtonColor = false
    Bar.Parent = Card
    Bar.ZIndex = 4
    Corner(Bar, 5)

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((default - minValue) / (maxValue - minValue), 0, 1, 0)
    Fill.BackgroundColor3 = RED
    Fill.BorderSizePixel = 0
    Fill.Parent = Bar
    Fill.ZIndex = 5
    Corner(Fill, 5)

    local dragging = false
    local function Update(input)
        local percent = math.clamp((input.Position.X - Bar.AbsolutePosition.X) /
            math.max(Bar.AbsoluteSize.X, 1), 0, 1)
        local value = math.floor(minValue + percent * (maxValue - minValue))
        Fill.Size = UDim2.new(percent, 0, 1, 0)
        Value.Text = tostring(value)
        callback(value)
    end
    Bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            Update(input)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then Update(input) end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)
end

--========================================--
--                  FLY                   --
--========================================--

local FlyConnection, FlyVelocity, FlyGyro

local function StopFly()
    Settings.Fly = false
    if FlyConnection then FlyConnection:Disconnect(); FlyConnection = nil end
    if FlyVelocity then FlyVelocity:Destroy(); FlyVelocity = nil end
    if FlyGyro then FlyGyro:Destroy(); FlyGyro = nil end
end

local function StartFly()
    local Character = Player.Character
    if not Character then return end
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")
    local Root = Character:FindFirstChild("HumanoidRootPart")
    if not Humanoid or not Root then return end

    StopFly()
    Settings.Fly = true
    FlyVelocity = Instance.new("BodyVelocity")
    FlyVelocity.MaxForce = Vector3.new(1000000, 1000000, 1000000)
    FlyVelocity.P = 10000
    FlyVelocity.Velocity = Vector3.zero
    FlyVelocity.Parent = Root

    FlyGyro = Instance.new("BodyGyro")
    FlyGyro.MaxTorque = Vector3.new(1000000, 1000000, 1000000)
    FlyGyro.P = 10000
    FlyGyro.CFrame = Camera.CFrame
    FlyGyro.Parent = Root
    Humanoid.PlatformStand = true

    FlyConnection = RunService.RenderStepped:Connect(function()
        if not Settings.Fly or not Root.Parent then StopFly(); return end
        Camera = workspace.CurrentCamera
        local direction = Camera.CFrame.LookVector
        FlyVelocity.Velocity = direction * 65
        FlyGyro.CFrame = CFrame.lookAt(Root.Position, Root.Position + direction)
    end)
end

local function ToggleFly(state)
    if state then
        StartFly()
    else
        StopFly()
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        if Humanoid then Humanoid.PlatformStand = false end
    end
end

Player.CharacterAdded:Connect(function()
    StopFly()
end)

--========================================--
--                CAMLOCK                 --
--========================================--

local CamlockConnection
local CamlockSmoothness = 0.25

local function GetNearestPlayerToScreenCenter()
    Camera = workspace.CurrentCamera
    if not Camera then return nil end
    local viewport = Camera.ViewportSize
    local center = Vector2.new(viewport.X / 2, viewport.Y / 2)
    local nearest, shortest = nil, math.huge

    for _, target in ipairs(Players:GetPlayers()) do
        if target ~= Player then
            local character = target.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local head = character and character:FindFirstChild("Head")
            if humanoid and head and humanoid.Health > 0 then
                local point, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen and point.Z > 0 then
                    local distance = (Vector2.new(point.X, point.Y) - center).Magnitude
                    if distance < shortest then nearest, shortest = target, distance end
                end
            end
        end
    end
    return nearest
end

local function StopCamlock()
    Settings.Camlock = false
    if CamlockConnection then CamlockConnection:Disconnect(); CamlockConnection = nil end
end

local function StartCamlock()
    StopCamlock()
    Settings.Camlock = true
    CamlockConnection = RunService.RenderStepped:Connect(function()
        Camera = workspace.CurrentCamera
        if not Camera then return end
        local target = GetNearestPlayerToScreenCenter()
        local character = target and target.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local head = character and character:FindFirstChild("Head")
        if humanoid and head and humanoid.Health > 0 then
            local current = Camera.CFrame
            Camera.CFrame = current:Lerp(
                CFrame.lookAt(current.Position, head.Position), CamlockSmoothness)
        end
    end)
end

local function ToggleCamlock(state)
    if state then StartCamlock() else StopCamlock() end
end

--========================================--
--               FULL BRIGHT              --
--========================================--

local OriginalLighting = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    GlobalShadows = Lighting.GlobalShadows,
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient
}

local function FullBright(state)
    Settings.FullBright = state
    if state then
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    else
        Lighting.Brightness = OriginalLighting.Brightness
        Lighting.ClockTime = OriginalLighting.ClockTime
        Lighting.GlobalShadows = OriginalLighting.GlobalShadows
        Lighting.Ambient = OriginalLighting.Ambient
        Lighting.OutdoorAmbient = OriginalLighting.OutdoorAmbient
    end
end

--========================================--
--              CONFIG SYSTEM             --
--========================================--

local function SaveConfig()
    if not writefile then warn("DRAVEX: File saving is not supported."); return end
    local data = {
        WalkSpeed = Settings.WalkSpeed,
        JumpPower = Settings.JumpPower,
        FullBright = Settings.FullBright
    }
    local success, err = pcall(function()
        writefile(ConfigFile, HttpService:JSONEncode(data))
    end)
    if success then print("DRAVEX: Configuration saved!")
    else warn("DRAVEX Save Error: " .. tostring(err)) end
end

local function LoadConfig()
    if not readfile or not isfile then
        warn("DRAVEX: File loading is not supported.")
        return
    end
    if not isfile(ConfigFile) then warn("DRAVEX: No saved configuration found!"); return end
    local success, data = pcall(function()
        return HttpService:JSONDecode(readfile(ConfigFile))
    end)
    if not success or type(data) ~= "table" then
        warn("DRAVEX: Invalid configuration!")
        return
    end
    if type(data.WalkSpeed) == "number" then
        Settings.WalkSpeed = math.clamp(data.WalkSpeed, 0, 100)
        local character = Player.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if humanoid then humanoid.WalkSpeed = Settings.WalkSpeed end
    end
    if type(data.JumpPower) == "number" then
        Settings.JumpPower = math.clamp(data.JumpPower, 0, 100)
        local character = Player.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.UseJumpPower = true
            humanoid.JumpPower = Settings.JumpPower
        end
    end
    if type(data.FullBright) == "boolean" then FullBright(data.FullBright) end
    print("DRAVEX: Configuration loaded!")
end

--========================================--
--               BUILD PAGES              --
--========================================--

CreateCard(MainTab, "FLY", "Move through the air", "➤", ToggleFly, true)
CreateCard(MainTab, "CAMLOCK", "Track nearest player", "◎", ToggleCamlock, true)

CreateSlider(SlidesTab, "WALKSPEED", 16, 0, 100, function(value)
    Settings.WalkSpeed = value
    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid.WalkSpeed = value end
end)

CreateSlider(SlidesTab, "JUMPPOWER", 50, 0, 100, function(value)
    Settings.JumpPower = value
    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = value
    end
end)

CreateCard(UtilityTab, "FULL BRIGHT", "Brighten the whole map", "☼", FullBright, true)
CreateCard(SettingsTab, "SAVE CONFIG", "Save your current settings", "↓", SaveConfig, false)
CreateCard(SettingsTab, "LOAD CONFIG", "Load your saved settings", "↻", LoadConfig, false)

-- Search filters cards on the currently selected page
Search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(Search.Text)
    local page = Tabs[CurrentTab]
    for _, item in ipairs(page:GetChildren()) do
        if item:IsA("GuiObject") and item.Name ~= "" then
            item.Visible = query == "" or string.find(string.lower(item.Name), query, 1, true) ~= nil
        end
    end
end)

-- Responsive grid: two columns on phone, three on wider screens
local function UpdateGrid()
    local columns = Main.AbsoluteSize.X >= 540 and 3 or 2
    for _, page in pairs(Tabs) do
        local grid = page:FindFirstChildOfClass("UIGridLayout")
        if grid then
            grid.CellSize = UDim2.new(1 / columns, -((columns - 1) * 9 / columns) - 4, 0, 78)
        end
    end
end
Main:GetPropertyChangedSignal("AbsoluteSize"):Connect(UpdateGrid)
UpdateGrid()

for name, page in pairs(Tabs) do
    page.Visible = name == "Main"
    TabButtons[name].BackgroundColor3 = name == "Main" and RED_DARK
        or Color3.fromRGB(35, 26, 31)
    TabButtons[name].TextColor3 = name == "Main" and WHITE or MUTED
end

print("================================")
print("       DRAVEX HUB LOADED")
print("================================")
--========================================--
--              DRAVEX HUB                --
--       RED / BLACK MOBILE REDESIGN      --
--========================================--

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local ConfigFile = "DRAVEX_HUB_CONFIG.json"

local Settings = {
    Fly = false,
    Camlock = false,
    WalkSpeed = 16,
    JumpPower = 50,
    FullBright = false
}

--========================================--
--                 THEME                  --
--========================================--

local RED = Color3.fromRGB(218, 35, 48)
local RED_DARK = Color3.fromRGB(92, 15, 25)
local PANEL = Color3.fromRGB(17, 15, 19)
local CARD = Color3.fromRGB(30, 23, 28)
local MUTED = Color3.fromRGB(160, 145, 150)
local WHITE = Color3.fromRGB(245, 240, 242)

local function Corner(object, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 12)
    c.Parent = object
    return c
end

local function Stroke(object, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or RED
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    s.Parent = object
    return s
end

local function Label(parent, text, size, position, textSize, color, font)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Size = size
    l.Position = position
    l.Text = text
    l.TextColor3 = color or WHITE
    l.TextSize = textSize or 14
    l.Font = font or Enum.Font.Gotham
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

--========================================--
--                 GUI                    --
--========================================--

local GUI = Instance.new("ScreenGui")
GUI.Name = "DRAVEX_HUB"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() GUI.Parent = gethui() end)
if not GUI.Parent then
    GUI.Parent = Player:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0.92, 0, 0.76, 0)
Main.Position = UDim2.new(0.5, 0, 0.5, 0)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = PANEL
Main.BackgroundTransparency = 0.04
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = GUI
Corner(Main, 22)
Stroke(Main, RED_DARK, 2)

local sizeLimit = Instance.new("UISizeConstraint")
sizeLimit.MinSize = Vector2.new(290, 330)
sizeLimit.MaxSize = Vector2.new(720, 590)
sizeLimit.Parent = Main

-- Subtle topographic-style background lines
local Pattern = Instance.new("ImageLabel")
Pattern.Name = "BackgroundPattern"
Pattern.BackgroundTransparency = 1
Pattern.Image = "rbxassetid://5553946656"
Pattern.ImageTransparency = 0.91
Pattern.ScaleType = Enum.ScaleType.Tile
Pattern.TileSize = UDim2.new(0, 180, 0, 180)
Pattern.Size = UDim2.new(1, 0, 1, 0)
Pattern.ZIndex = 0
Pattern.Parent = Main

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, -24, 0, 64)
Header.Position = UDim2.new(0, 12, 0, 8)
Header.BackgroundColor3 = Color3.fromRGB(24, 18, 22)
Header.BackgroundTransparency = 0.08
Header.BorderSizePixel = 0
Header.ZIndex = 2
Header.Parent = Main
Corner(Header, 15)

local Avatar = Instance.new("ImageLabel")
Avatar.Size = UDim2.new(0, 44, 0, 44)
Avatar.Position = UDim2.new(0, 10, 0.5, -22)
Avatar.BackgroundColor3 = RED_DARK
Avatar.Image = ""
Avatar.Parent = Header
Avatar.ZIndex = 3
Corner(Avatar, 12)
Stroke(Avatar, RED, 1)

local Title = Label(Header, "DRAVEX HUB", UDim2.new(0.58, -55, 0, 25),
    UDim2.new(0, 64, 0, 9), 18, WHITE, Enum.Font.GothamBlack)
Title.ZIndex = 3

local Subtitle = Label(Header, "PREMIUM SCRIPT  •  MOBILE", UDim2.new(0.62, -55, 0, 16),
    UDim2.new(0, 65, 0, 35), 8, RED, Enum.Font.GothamBold)
Subtitle.ZIndex = 3

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 38, 0, 38)
Minimize.Position = UDim2.new(1, -48, 0.5, -19)
Minimize.BackgroundColor3 = RED_DARK
Minimize.Text = "—"
Minimize.TextColor3 = WHITE
Minimize.TextSize = 22
Minimize.Font = Enum.Font.GothamBold
Minimize.ZIndex = 4
Minimize.Parent = Header
Corner(Minimize, 11)

-- Drag support (mouse + touch)
local function MakeDraggable(object, dragArea)
    local dragging, dragStart, startPosition = false, nil, nil
    dragArea.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = object.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            object.Position = UDim2.new(startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
        end
    end)
end
MakeDraggable(Main, Header)

local Mini = Instance.new("TextButton")
Mini.Size = UDim2.new(0, 124, 0, 43)
Mini.Position = UDim2.new(0, 18, 0.5, 0)
Mini.BackgroundColor3 = PANEL
Mini.Text = "DRAVEX  ◈"
Mini.TextColor3 = WHITE
Mini.TextSize = 14
Mini.Font = Enum.Font.GothamBlack
Mini.Visible = false
Mini.Parent = GUI
Corner(Mini, 13)
Stroke(Mini, RED, 1.5)
MakeDraggable(Mini, Mini)

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Mini.Visible = true
end)
Mini.MouseButton1Click:Connect(function()
    Main.Visible = true
    Mini.Visible = false
end)

--========================================--
--            PAGE TITLE / SEARCH         --
--========================================--

local PageKicker = Label(Main, "DRAVEX  /  CONTROL CENTER",
    UDim2.new(1, -30, 0, 14), UDim2.new(0, 20, 0, 82), 8, RED, Enum.Font.GothamBold)
PageKicker.ZIndex = 2

local PageTitle = Label(Main, "MAIN", UDim2.new(0.45, 0, 0, 34),
    UDim2.new(0, 20, 0, 98), 24, WHITE, Enum.Font.GothamBlack)
PageTitle.ZIndex = 2

local Search = Instance.new("TextBox")
Search.Size = UDim2.new(0.48, -12, 0, 34)
Search.Position = UDim2.new(0.52, 0, 0, 100)
Search.BackgroundColor3 = Color3.fromRGB(35, 26, 31)
Search.PlaceholderText = "⌕  Search features..."
Search.PlaceholderColor3 = MUTED
Search.Text = ""
Search.TextColor3 = WHITE
Search.TextSize = 11
Search.Font = Enum.Font.Gotham
Search.ClearTextOnFocus = false
Search.Parent = Main
Search.ZIndex = 3
Corner(Search, 17)
Stroke(Search, RED_DARK, 1)

--========================================--
--                 TABS                   --
--========================================--

local TabHolder = Instance.new("Frame")
TabHolder.Size = UDim2.new(1, -24, 0, 34)
TabHolder.Position = UDim2.new(0, 12, 0, 142)
TabHolder.BackgroundTransparency = 1
TabHolder.ZIndex = 3
TabHolder.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
TabLayout.Padding = UDim.new(0, 6)
TabLayout.Parent = TabHolder

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -24, 1, -190)
Content.Position = UDim2.new(0, 12, 0, 184)
Content.BackgroundTransparency = 1
Content.Parent = Main
Content.ZIndex = 2

local Tabs, TabButtons = {}, {}
local CurrentTab = "Main"

local function CreateTab(name)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0, 72, 1, 0)
    Button.BackgroundColor3 = Color3.fromRGB(35, 26, 31)
    Button.Text = name:upper()
    Button.TextColor3 = MUTED
    Button.TextSize = 9
    Button.Font = Enum.Font.GothamBold
    Button.Parent = TabHolder
    Button.ZIndex = 4
    Corner(Button, 10)

    local Page = Instance.new("ScrollingFrame")
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.ScrollBarThickness = 2
    Page.ScrollBarImageColor3 = RED
    Page.CanvasSize = UDim2.new(0, 0, 0, 0)
    Page.Visible = false
    Page.Parent = Content
    Page.ZIndex = 2

    local Grid = Instance.new("UIGridLayout")
    Grid.CellPadding = UDim2.new(0, 9, 0, 9)
    Grid.CellSize = UDim2.new(0.5, -5, 0, 78)
    Grid.SortOrder = Enum.SortOrder.LayoutOrder
    Grid.Parent = Page
    Grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        Page.CanvasSize = UDim2.new(0, 0, 0, Grid.AbsoluteContentSize.Y + 12)
    end)

    Tabs[name] = Page
    TabButtons[name] = Button

    Button.MouseButton1Click:Connect(function()
        CurrentTab = name
        PageTitle.Text = name:upper()
        for tab, page in pairs(Tabs) do
            page.Visible = tab == name
            TabButtons[tab].BackgroundColor3 = tab == name and RED_DARK
                or Color3.fromRGB(35, 26, 31)
            TabButtons[tab].TextColor3 = tab == name and WHITE or MUTED
        end
        Search.Text = ""
        for _, item in ipairs(Page:GetChildren()) do
            if item:IsA("GuiObject") then item.Visible = true end
        end
    end)
    return Page
end

local MainTab = CreateTab("Main")
local SlidesTab = CreateTab("Slides")
local UtilityTab = CreateTab("Utility")
local SettingsTab = CreateTab("Settings")

--========================================--
--             FEATURE CARDS              --
--========================================--

local function CreateCard(parent, name, description, icon, callback, isToggle)
    local Card = Instance.new("TextButton")
    Card.Name = name
    Card.Size = UDim2.new(0, 100, 0, 78)
    Card.BackgroundColor3 = CARD
    Card.Text = ""
    Card.AutoButtonColor = false
    Card.Parent = parent
    Card.ZIndex = 3
    Corner(Card, 14)
    Stroke(Card, RED_DARK, 1)

    local Accent = Instance.new("Frame")
    Accent.Size = UDim2.new(0, 3, 1, -18)
    Accent.Position = UDim2.new(0, 0, 0, 9)
    Accent.BackgroundColor3 = RED
    Accent.BorderSizePixel = 0
    Accent.Parent = Card
    Accent.ZIndex = 4
    Corner(Accent, 3)

    local Icon = Instance.new("TextLabel")
    Icon.Size = UDim2.new(0, 34, 0, 34)
    Icon.Position = UDim2.new(0, 10, 0.5, -17)
    Icon.BackgroundColor3 = RED_DARK
    Icon.Text = icon or "◇"
    Icon.TextColor3 = WHITE
    Icon.TextSize = 17
    Icon.Font = Enum.Font.GothamBold
    Icon.Parent = Card
    Icon.ZIndex = 4
    Corner(Icon, 10)

    local Name = Label(Card, name:upper(), UDim2.new(1, -54, 0, 20),
        UDim2.new(0, 51, 0, 13), 11, WHITE, Enum.Font.GothamBold)
    Name.ZIndex = 4

    local Desc = Label(Card, description, UDim2.new(1, -57, 0, 25),
        UDim2.new(0, 51, 0, 34), 8, MUTED, Enum.Font.Gotham)
    Desc.TextWrapped = true
    Desc.ZIndex = 4

    local state = false
    local Status = Instance.new("TextLabel")
    Status.Size = UDim2.new(0, 28, 0, 14)
    Status.Position = UDim2.new(1, -36, 1, -19)
    Status.BackgroundTransparency = 1
    Status.Text = isToggle and "OFF" or "OPEN"
    Status.TextColor3 = MUTED
    Status.TextSize = 7
    Status.Font = Enum.Font.GothamBold
    Status.Parent = Card
    Status.ZIndex = 4

    Card.MouseButton1Click:Connect(function()
        if isToggle then
            state = not state
            Status.Text = state and "ON" or "OFF"
            Status.TextColor3 = state and Color3.fromRGB(255, 90, 100) or MUTED
            Stroke(Card, state and RED or RED_DARK, state and 1.6 or 1)
        end
        callback(state)
    end)
    return Card
end

local function CreateSlider(parent, name, default, minValue, maxValue, callback)
    local Card = Instance.new("Frame")
    Card.Name = name
    Card.Size = UDim2.new(0, 100, 0, 88)
    Card.BackgroundColor3 = CARD
    Card.Parent = parent
    Card.ZIndex = 3
    Corner(Card, 14)
    Stroke(Card, RED_DARK, 1)

    Label(Card, name:upper(), UDim2.new(1, -18, 0, 20),
        UDim2.new(0, 12, 0, 9), 10, WHITE, Enum.Font.GothamBold).ZIndex = 4

    local Value = Label(Card, tostring(default), UDim2.new(0, 45, 0, 20),
        UDim2.new(1, -55, 0, 9), 10, RED, Enum.Font.GothamBold)
    Value.TextXAlignment = Enum.TextXAlignment.Right
    Value.ZIndex = 4

    local Bar = Instance.new("TextButton")
    Bar.Size = UDim2.new(1, -24, 0, 7)
    Bar.Position = UDim2.new(0, 12, 0, 53)
    Bar.BackgroundColor3 = Color3.fromRGB(65, 48, 55)
    Bar.Text = ""
    Bar.AutoButtonColor = false
    Bar.Parent = Card
    Bar.ZIndex = 4
    Corner(Bar, 5)

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((default - minValue) / (maxValue - minValue), 0, 1, 0)
    Fill.BackgroundColor3 = RED
    Fill.BorderSizePixel = 0
    Fill.Parent = Bar
    Fill.ZIndex = 5
    Corner(Fill, 5)

    local dragging = false
    local function Update(input)
        local percent = math.clamp((input.Position.X - Bar.AbsolutePosition.X) /
            math.max(Bar.AbsoluteSize.X, 1), 0, 1)
        local value = math.floor(minValue + percent * (maxValue - minValue))
        Fill.Size = UDim2.new(percent, 0, 1, 0)
        Value.Text = tostring(value)
        callback(value)
    end
    Bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            Update(input)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then Update(input) end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)
end

--========================================--
--                  FLY                   --
--========================================--

local FlyConnection, FlyVelocity, FlyGyro

local function StopFly()
    Settings.Fly = false
    if FlyConnection then FlyConnection:Disconnect(); FlyConnection = nil end
    if FlyVelocity then FlyVelocity:Destroy(); FlyVelocity = nil end
    if FlyGyro then FlyGyro:Destroy(); FlyGyro = nil end
end

local function StartFly()
    local Character = Player.Character
    if not Character then return end
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")
    local Root = Character:FindFirstChild("HumanoidRootPart")
    if not Humanoid or not Root then return end

    StopFly()
    Settings.Fly = true
    FlyVelocity = Instance.new("BodyVelocity")
    FlyVelocity.MaxForce = Vector3.new(1000000, 1000000, 1000000)
    FlyVelocity.P = 10000
    FlyVelocity.Velocity = Vector3.zero
    FlyVelocity.Parent = Root

    FlyGyro = Instance.new("BodyGyro")
    FlyGyro.MaxTorque = Vector3.new(1000000, 1000000, 1000000)
    FlyGyro.P = 10000
    FlyGyro.CFrame = Camera.CFrame
    FlyGyro.Parent = Root
    Humanoid.PlatformStand = true

    FlyConnection = RunService.RenderStepped:Connect(function()
        if not Settings.Fly or not Root.Parent then StopFly(); return end
        Camera = workspace.CurrentCamera
        local direction = Camera.CFrame.LookVector
        FlyVelocity.Velocity = direction * 65
        FlyGyro.CFrame = CFrame.lookAt(Root.Position, Root.Position + direction)
    end)
end

local function ToggleFly(state)
    if state then
        StartFly()
    else
        StopFly()
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        if Humanoid then Humanoid.PlatformStand = false end
    end
end

Player.CharacterAdded:Connect(function()
    StopFly()
end)

--========================================--
--                CAMLOCK                 --
--========================================--

local CamlockConnection
local CamlockSmoothness = 0.25

local function GetNearestPlayerToScreenCenter()
    Camera = workspace.CurrentCamera
    if not Camera then return nil end
    local viewport = Camera.ViewportSize
    local center = Vector2.new(viewport.X / 2, viewport.Y / 2)
    local nearest, shortest = nil, math.huge

    for _, target in ipairs(Players:GetPlayers()) do
        if target ~= Player then
            local character = target.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local head = character and character:FindFirstChild("Head")
            if humanoid and head and humanoid.Health > 0 then
                local point, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen and point.Z > 0 then
                    local distance = (Vector2.new(point.X, point.Y) - center).Magnitude
                    if distance < shortest then nearest, shortest = target, distance end
                end
            end
        end
    end
    return nearest
end

local function StopCamlock()
    Settings.Camlock = false
    if CamlockConnection then CamlockConnection:Disconnect(); CamlockConnection = nil end
end

local function StartCamlock()
    StopCamlock()
    Settings.Camlock = true
    CamlockConnection = RunService.RenderStepped:Connect(function()
        Camera = workspace.CurrentCamera
        if not Camera then return end
        local target = GetNearestPlayerToScreenCenter()
        local character = target and target.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local head = character and character:FindFirstChild("Head")
        if humanoid and head and humanoid.Health > 0 then
            local current = Camera.CFrame
            Camera.CFrame = current:Lerp(
                CFrame.lookAt(current.Position, head.Position), CamlockSmoothness)
        end
    end)
end

local function ToggleCamlock(state)
    if state then StartCamlock() else StopCamlock() end
end

--========================================--
--               FULL BRIGHT              --
--========================================--

local OriginalLighting = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    GlobalShadows = Lighting.GlobalShadows,
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient
}

local function FullBright(state)
    Settings.FullBright = state
    if state then
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    else
        Lighting.Brightness = OriginalLighting.Brightness
        Lighting.ClockTime = OriginalLighting.ClockTime
        Lighting.GlobalShadows = OriginalLighting.GlobalShadows
        Lighting.Ambient = OriginalLighting.Ambient
        Lighting.OutdoorAmbient = OriginalLighting.OutdoorAmbient
    end
end

--========================================--
--              CONFIG SYSTEM             --
--========================================--

local function SaveConfig()
    if not writefile then warn("DRAVEX: File saving is not supported."); return end
    local data = {
        WalkSpeed = Settings.WalkSpeed,
        JumpPower = Settings.JumpPower,
        FullBright = Settings.FullBright
    }
    local success, err = pcall(function()
        writefile(ConfigFile, HttpService:JSONEncode(data))
    end)
    if success then print("DRAVEX: Configuration saved!")
    else warn("DRAVEX Save Error: " .. tostring(err)) end
end

local function LoadConfig()
    if not readfile or not isfile then
        warn("DRAVEX: File loading is not supported.")
        return
    end
    if not isfile(ConfigFile) then warn("DRAVEX: No saved configuration found!"); return end
    local success, data = pcall(function()
        return HttpService:JSONDecode(readfile(ConfigFile))
    end)
    if not success or type(data) ~= "table" then
        warn("DRAVEX: Invalid configuration!")
        return
    end
    if type(data.WalkSpeed) == "number" then
        Settings.WalkSpeed = math.clamp(data.WalkSpeed, 0, 100)
        local character = Player.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if humanoid then humanoid.WalkSpeed = Settings.WalkSpeed end
    end
    if type(data.JumpPower) == "number" then
        Settings.JumpPower = math.clamp(data.JumpPower, 0, 100)
        local character = Player.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.UseJumpPower = true
            humanoid.JumpPower = Settings.JumpPower
        end
    end
    if type(data.FullBright) == "boolean" then FullBright(data.FullBright) end
    print("DRAVEX: Configuration loaded!")
end

--========================================--
--               BUILD PAGES              --
--========================================--

CreateCard(MainTab, "FLY", "Move through the air", "➤", ToggleFly, true)
CreateCard(MainTab, "CAMLOCK", "Track nearest player", "◎", ToggleCamlock, true)

CreateSlider(SlidesTab, "WALKSPEED", 16, 0, 100, function(value)
    Settings.WalkSpeed = value
    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid.WalkSpeed = value end
end)

CreateSlider(SlidesTab, "JUMPPOWER", 50, 0, 100, function(value)
    Settings.JumpPower = value
    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = value
    end
end)

CreateCard(UtilityTab, "FULL BRIGHT", "Brighten the whole map", "☼", FullBright, true)
CreateCard(SettingsTab, "SAVE CONFIG", "Save your current settings", "↓", SaveConfig, false)
CreateCard(SettingsTab, "LOAD CONFIG", "Load your saved settings", "↻", LoadConfig, false)

-- Search filters cards on the currently selected page
Search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(Search.Text)
    local page = Tabs[CurrentTab]
    for _, item in ipairs(page:GetChildren()) do
        if item:IsA("GuiObject") and item.Name ~= "" then
            item.Visible = query == "" or string.find(string.lower(item.Name), query, 1, true) ~= nil
        end
    end
end)

-- Responsive grid: two columns on phone, three on wider screens
local function UpdateGrid()
    local columns = Main.AbsoluteSize.X >= 540 and 3 or 2
    for _, page in pairs(Tabs) do
        local grid = page:FindFirstChildOfClass("UIGridLayout")
        if grid then
            grid.CellSize = UDim2.new(1 / columns, -((columns - 1) * 9 / columns) - 4, 0, 78)
        end
    end
end
Main:GetPropertyChangedSignal("AbsoluteSize"):Connect(UpdateGrid)
UpdateGrid()

for name, page in pairs(Tabs) do
    page.Visible = name == "Main"
    TabButtons[name].BackgroundColor3 = name == "Main" and RED_DARK
        or Color3.fromRGB(35, 26, 31)
    TabButtons[name].TextColor3 = name == "Main" and WHITE or MUTED
end

print("================================")
print("       DRAVEX HUB LOADED")
print("================================")

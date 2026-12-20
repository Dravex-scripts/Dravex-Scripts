--========================================--
--             DRAVEX HUB                 --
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
--              GUI SETUP                 --
--========================================--

local GUI = Instance.new("ScreenGui")
GUI.Name = "DRAVEX_HUB"
GUI.ResetOnSpawn = false

pcall(function()
    GUI.Parent = gethui()
end)

if not GUI.Parent then
    GUI.Parent = Player:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 340, 0, 390)
Main.Position = UDim2.new(0.5, -170, 0.5, -195)
Main.BackgroundColor3 = Color3.fromRGB(15, 17, 27)
Main.BorderSizePixel = 0
Main.Parent = GUI

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Color3.fromRGB(115, 75, 255)
Stroke.Thickness = 1.5

--========================================--
--                DRAG                    --
--========================================--

local function MakeDraggable(object, dragArea)
    local dragging = false
    local dragStart
    local startPosition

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
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - dragStart
            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

--========================================--
--               HEADER                   --
--========================================--

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Color3.fromRGB(24, 26, 42)
Header.BorderSizePixel = 0
Header.Parent = Main

Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 14)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -70, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "DRAVEX HUB"
Title.TextColor3 = Color3.fromRGB(180, 145, 255)
Title.TextSize = 21
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 35, 0, 35)
Minimize.Position = UDim2.new(1, -45, 0, 10)
Minimize.Text = "—"
Minimize.TextSize = 20
Minimize.TextColor3 = Color3.new(1, 1, 1)
Minimize.BackgroundColor3 = Color3.fromRGB(65, 50, 120)
Minimize.Parent = Header

Instance.new("UICorner", Minimize).CornerRadius = UDim.new(0, 9)
MakeDraggable(Main, Header)

--========================================--
--          MINIMIZED BUTTON              --
--========================================--

local Mini = Instance.new("TextButton")
Mini.Size = UDim2.new(0, 115, 0, 42)
Mini.Position = UDim2.new(0, 20, 0.5, 0)
Mini.BackgroundColor3 = Color3.fromRGB(25, 20, 45)
Mini.Text = "DRAVEX HUB"
Mini.TextColor3 = Color3.fromRGB(190, 150, 255)
Mini.TextSize = 14
Mini.Font = Enum.Font.GothamBold
Mini.Visible = false
Mini.Parent = GUI

Instance.new("UICorner", Mini).CornerRadius = UDim.new(0, 12)

local MiniStroke = Instance.new("UIStroke", Mini)
MiniStroke.Color = Color3.fromRGB(130, 80, 255)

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
--               TABS                     --
--========================================--

local TabHolder = Instance.new("Frame")
TabHolder.Size = UDim2.new(1, -20, 0, 42)
TabHolder.Position = UDim2.new(0, 10, 0, 65)
TabHolder.BackgroundTransparency = 1
TabHolder.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 5)
TabLayout.Parent = TabHolder

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -20, 1, -125)
Content.Position = UDim2.new(0, 10, 0, 115)
Content.BackgroundColor3 = Color3.fromRGB(21, 23, 35)
Content.BorderSizePixel = 0
Content.Parent = Main

Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 10)

local Tabs = {}
local CurrentTab

local function CreateTab(name)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0, 76, 1, 0)
    Button.BackgroundColor3 = Color3.fromRGB(32, 34, 50)
    Button.Text = name
    Button.TextColor3 = Color3.fromRGB(180, 180, 200)
    Button.TextSize = 12
    Button.Font = Enum.Font.GothamBold
    Button.Parent = TabHolder

    Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 8)

    local Page = Instance.new("ScrollingFrame")
    Page.Size = UDim2.new(1, -10, 1, -10)
    Page.Position = UDim2.new(0, 5, 0, 5)
    Page.BackgroundTransparency = 1
    Page.ScrollBarThickness = 3
    Page.CanvasSize = UDim2.new(0, 0, 0, 0)
    Page.Visible = false
    Page.Parent = Content

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 10)
    Layout.Parent = Page

    Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        Page.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 15)
    end)

    Tabs[name] = Page

    Button.MouseButton1Click:Connect(function()
        for _, page in pairs(Tabs) do
            page.Visible = false
        end

        Page.Visible = true
        CurrentTab = name

        for _, btn in ipairs(TabHolder:GetChildren()) do
            if btn:IsA("TextButton") then
                btn.BackgroundColor3 = Color3.fromRGB(32, 34, 50)
            end
        end

        Button.BackgroundColor3 = Color3.fromRGB(100, 65, 200)
    end)

    return Page
end

local MainTab = CreateTab("Main")
local SlidesTab = CreateTab("Slides")
local UtilityTab = CreateTab("Utility")
local SettingsTab = CreateTab("Settings")

--========================================--
--              COMPONENTS                --
--========================================--

local function CreateToggle(parent, name, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -5, 0, 48)
    Button.BackgroundColor3 = Color3.fromRGB(35, 37, 55)
    Button.Text = ""
    Button.Parent = parent

    Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 9)

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.65, 0, 1, 0)
    Label.Position = UDim2.new(0, 12, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.new(1, 1, 1)
    Label.TextSize = 14
    Label.Font = Enum.Font.GothamBold
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Button

    local Switch = Instance.new("TextLabel")
    Switch.Size = UDim2.new(0, 55, 0, 27)
    Switch.Position = UDim2.new(1, -65, 0.5, -13)
    Switch.BackgroundColor3 = Color3.fromRGB(65, 65, 80)
    Switch.Text = "OFF"
    Switch.TextColor3 = Color3.new(1, 1, 1)
    Switch.TextSize = 11
    Switch.Font = Enum.Font.GothamBold
    Switch.Parent = Button

    Instance.new("UICorner", Switch).CornerRadius = UDim.new(1, 0)

    local state = false

    Button.MouseButton1Click:Connect(function()
        state = not state
        Switch.Text = state and "ON" or "OFF"
        Switch.BackgroundColor3 = state
            and Color3.fromRGB(120, 75, 255)
            or Color3.fromRGB(65, 65, 80)
        callback(state)
    end)

    return function(value)
        state = value
        Switch.Text = state and "ON" or "OFF"
        Switch.BackgroundColor3 = state
            and Color3.fromRGB(120, 75, 255)
            or Color3.fromRGB(65, 65, 80)
    end
end

--========================================--
--                SLIDER                  --
--========================================--

local function CreateSlider(parent, name, default, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -5, 0, 75)
    Frame.BackgroundColor3 = Color3.fromRGB(35, 37, 55)
    Frame.Parent = parent

    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 9)

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.8, 0, 0, 30)
    Label.Position = UDim2.new(0, 12, 0, 3)
    Label.BackgroundTransparency = 1
    Label.Text = name .. " : " .. default .. "%"
    Label.TextColor3 = Color3.new(1, 1, 1)
    Label.TextSize = 13
    Label.Font = Enum.Font.GothamBold
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame

    local Bar = Instance.new("TextButton")
    Bar.Size = UDim2.new(1, -25, 0, 8)
    Bar.Position = UDim2.new(0, 12, 0, 48)
    Bar.BackgroundColor3 = Color3.fromRGB(65, 65, 85)
    Bar.Text = ""
    Bar.AutoButtonColor = false
    Bar.Parent = Frame

    Instance.new("UICorner", Bar).CornerRadius = UDim.new(1, 0)

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new(default / 100, 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(145, 90, 255)
    Fill.BorderSizePixel = 0
    Fill.Parent = Bar

    Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)

    local dragging = false

    local function Update(input)
        local percent = math.clamp(
            (input.Position.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X,
            0, 1
        )

        local value = math.floor(percent * 100)
        Fill.Size = UDim2.new(percent, 0, 1, 0)
        Label.Text = name .. " : " .. value .. "%"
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
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            Update(input)
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

--========================================--
--                 FLY                    --
--========================================--

local FlyConnection
local FlyVelocity
local FlyGyro

local function StopFly()
    Settings.Fly = false

    if FlyConnection then
        FlyConnection:Disconnect()
        FlyConnection = nil
    end

    if FlyVelocity then
        FlyVelocity:Destroy()
        FlyVelocity = nil
    end

    if FlyGyro then
        FlyGyro:Destroy()
        FlyGyro = nil
    end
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
        if not Settings.Fly or not Root.Parent then
            StopFly()
            return
        end

        Camera = workspace.CurrentCamera
        local Direction = Camera.CFrame.LookVector
        FlyVelocity.Velocity = Direction * 65
        FlyGyro.CFrame = CFrame.lookAt(Root.Position, Root.Position + Direction)
    end)
end

local function ToggleFly(state)
    if state then
        StartFly()
    else
        StopFly()
        local Character = Player.Character
        if Character then
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")
            if Humanoid then
                Humanoid.PlatformStand = false
            end
        end
    end
end

Player.CharacterAdded:Connect(function()
    StopFly()
end)

--========================================--
--                CAMLOCK                 --
--========================================--

local CamlockConnection
local CamlockTarget = nil
local CamlockSmoothness = 0.25

local function GetNearestPlayerToScreenCenter()
    Camera = workspace.CurrentCamera
    if not Camera then return nil end

    local Viewport = Camera.ViewportSize
    local ScreenCenter = Vector2.new(Viewport.X / 2, Viewport.Y / 2)
    local NearestPlayer = nil
    local ShortestDistance = math.huge

    for _, Target in ipairs(Players:GetPlayers()) do
        if Target ~= Player then
            local Character = Target.Character
            if Character then
                local Humanoid = Character:FindFirstChildOfClass("Humanoid")
                local Head = Character:FindFirstChild("Head")

                if Humanoid and Head and Humanoid.Health > 0 then
                    local ScreenPosition, OnScreen = Camera:WorldToViewportPoint(Head.Position)
                    if OnScreen and ScreenPosition.Z > 0 then
                        local Distance = (
                            Vector2.new(ScreenPosition.X, ScreenPosition.Y) - ScreenCenter
                        ).Magnitude

                        if Distance < ShortestDistance then
                            ShortestDistance = Distance
                            NearestPlayer = Target
                        end
                    end
                end
            end
        end
    end

    return NearestPlayer
end

local function StopCamlock()
    Settings.Camlock = false
    CamlockTarget = nil

    if CamlockConnection then
        CamlockConnection:Disconnect()
        CamlockConnection = nil
    end
end

local function StartCamlock()
    StopCamlock()
    Settings.Camlock = true

    CamlockConnection = RunService.RenderStepped:Connect(function()
        Camera = workspace.CurrentCamera
        if not Camera then return end

        CamlockTarget = GetNearestPlayerToScreenCenter()
        if not CamlockTarget then return end

        local Character = CamlockTarget.Character
        if not Character then return end

        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        local Head = Character:FindFirstChild("Head")
        if not Humanoid or not Head or Humanoid.Health <= 0 then return end

        local CurrentCFrame = Camera.CFrame
        local TargetCFrame = CFrame.lookAt(CurrentCFrame.Position, Head.Position)
        Camera.CFrame = CurrentCFrame:Lerp(TargetCFrame, CamlockSmoothness)
    end)
end

local function ToggleCamlock(state)
    if state then
        StartCamlock()
    else
        StopCamlock()
    end
end

--========================================--
--              FULL BRIGHT               --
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
--               MAIN TAB                 --
--========================================--

CreateToggle(MainTab, "FLY", function(state)
    ToggleFly(state)
end)

CreateToggle(MainTab, "CAMLOCK", function(state)
    ToggleCamlock(state)
end)

--========================================--
--              SLIDES TAB                --
--========================================--

CreateSlider(SlidesTab, "WalkSpeed", 16, function(value)
    Settings.WalkSpeed = value
    local Character = Player.Character
    if Character then
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        if Humanoid then
            Humanoid.WalkSpeed = value
        end
    end
end)

CreateSlider(SlidesTab, "JumpPower", 50, function(value)
    Settings.JumpPower = value
    local Character = Player.Character
    if Character then
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        if Humanoid then
            Humanoid.UseJumpPower = true
            Humanoid.JumpPower = value
        end
    end
end)

--========================================--
--              UTILITY TAB               --
--========================================--

CreateToggle(UtilityTab, "FULL BRIGHT", function(state)
    FullBright(state)
end)

--========================================--
--              SAVE CONFIG               --
--========================================--

local function SaveConfig()
    if not writefile then
        warn("DRAVEX: File saving is not supported.")
        return
    end

    local Data = {
        WalkSpeed = Settings.WalkSpeed,
        JumpPower = Settings.JumpPower,
        FullBright = Settings.FullBright
    }

    local Success, Error = pcall(function()
        writefile(ConfigFile, HttpService:JSONEncode(Data))
    end)

    if Success then
        print("DRAVEX: Configuration saved!")
    else
        warn("DRAVEX Save Error: " .. tostring(Error))
    end
end

--========================================--
--               LOAD CONFIG              --
--========================================--

local function LoadConfig()
    if not readfile or not isfile then
        warn("DRAVEX: File loading is not supported.")
        return
    end

    if not isfile(ConfigFile) then
        warn("DRAVEX: No saved configuration found!")
        return
    end

    local Success, Data = pcall(function()
        return HttpService:JSONDecode(readfile(ConfigFile))
    end)

    if not Success or type(Data) ~= "table" then
        warn("DRAVEX: Invalid configuration!")
        return
    end

    if type(Data.WalkSpeed) == "number" then
        Settings.WalkSpeed = math.clamp(Data.WalkSpeed, 0, 100)
        local Character = Player.Character
        if Character then
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")
            if Humanoid then
                Humanoid.WalkSpeed = Settings.WalkSpeed
            end
        end
    end

    if type(Data.JumpPower) == "number" then
        Settings.JumpPower = math.clamp(Data.JumpPower, 0, 100)
        local Character = Player.Character
        if Character then
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")
            if Humanoid then
                Humanoid.UseJumpPower = true
                Humanoid.JumpPower = Settings.JumpPower
            end
        end
    end

    if type(Data.FullBright) == "boolean" then
        FullBright(Data.FullBright)
    end

    print("DRAVEX: Configuration loaded!")
end

--========================================--
--              SETTINGS TAB              --
--========================================--

local function CreateAction(parent, name, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -5, 0, 48)
    Button.BackgroundColor3 = Color3.fromRGB(75, 50, 145)
    Button.Text = name
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.TextSize = 14
    Button.Font = Enum.Font.GothamBold
    Button.Parent = parent

    Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 9)
    Button.MouseButton1Click:Connect(callback)
end

CreateAction(SettingsTab, "SAVE CONFIG", SaveConfig)
CreateAction(SettingsTab, "LOAD CONFIG", LoadConfig)

--========================================--
--               DEFAULT TAB              --
--========================================--

for name, page in pairs(Tabs) do
    page.Visible = name == "Main"
end

print("================================")
print("       DRAVEX HUB LOADED")
print("================================")

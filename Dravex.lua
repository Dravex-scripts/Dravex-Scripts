--==================================--
--          DRAVEX HUB              --
--       FLY + INVISIBLE            --
--==================================--

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer

local Flying = false
local Invisible = false
local Speed = 60

local Character
local Humanoid
local Root
local FlyConnection

local OriginalTransparency = {}

local function SetupCharacter()
    Character = Player.Character or Player.CharacterAdded:Wait()
    Humanoid = Character:WaitForChild("Humanoid")
    Root = Character:WaitForChild("HumanoidRootPart")
end

SetupCharacter()

-- GUI

local GUI = Instance.new("ScreenGui")
GUI.Name = "DRAVEX_HUB"
GUI.ResetOnSpawn = false
GUI.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 190, 0, 165)
Main.Position = UDim2.new(0.5, -95, 0.5, -82)
Main.BackgroundColor3 = Color3.fromRGB(18,18,28)
Main.Active = true
Main.Draggable = true
Main.Parent = GUI

Instance.new("UICorner",Main).CornerRadius = UDim.new(0,12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,35)
Title.BackgroundTransparency = 1
Title.Text = "DRAVEX HUB"
Title.TextColor3 = Color3.fromRGB(170,80,255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

-- BUTTON CREATOR

local function CreateButton(name,position)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0.85,0,0,40)
    Button.Position = position
    Button.BackgroundColor3 = Color3.fromRGB(100,40,180)
    Button.TextColor3 = Color3.new(1,1,1)
    Button.TextSize = 15
    Button.Font = Enum.Font.GothamBold
    Button.Text = name
    Button.Parent = Main

    Instance.new("UICorner",Button).CornerRadius = UDim.new(0,8)

    return Button
end

local FlyButton = CreateButton(
    "FLY : OFF",
    UDim2.new(0.075,0,0,45)
)

local InvisibleButton = CreateButton(
    "INVISIBLE : OFF",
    UDim2.new(0.075,0,0,95)
)

-- FLY SYSTEM

local function StopFly()
    Flying = false

    if FlyConnection then
        FlyConnection:Disconnect()
        FlyConnection = nil
    end

    if Root then
        local BV = Root:FindFirstChild("DravexVelocity")
        local BG = Root:FindFirstChild("DravexGyro")

        if BV then BV:Destroy() end
        if BG then BG:Destroy() end
    end

    if Humanoid then
        Humanoid.PlatformStand = false
    end

    FlyButton.Text = "FLY : OFF"
    FlyButton.BackgroundColor3 = Color3.fromRGB(100,40,180)
end

local function StartFly()
    SetupCharacter()

    Flying = true

    FlyButton.Text = "FLY : ON"
    FlyButton.BackgroundColor3 = Color3.fromRGB(30,180,100)

    local BV = Instance.new("BodyVelocity")
    BV.Name = "DravexVelocity"
    BV.MaxForce = Vector3.new(1e9,1e9,1e9)
    BV.Velocity = Vector3.zero
    BV.Parent = Root

    local BG = Instance.new("BodyGyro")
    BG.Name = "DravexGyro"
    BG.MaxTorque = Vector3.new(1e9,1e9,1e9)
    BG.P = 10000
    BG.Parent = Root

    Humanoid.PlatformStand = true

    FlyConnection = RunService.RenderStepped:Connect(function()
        if not Flying or not Root.Parent then
            StopFly()
            return
        end

        local Camera = workspace.CurrentCamera
        local Direction = Humanoid.MoveDirection

        BV.Velocity = Direction * Speed
        BG.CFrame = Camera.CFrame
    end)
end

FlyButton.MouseButton1Click:Connect(function()
    if Flying then
        StopFly()
    else
        StartFly()
    end
end)

-- INVISIBLE SYSTEM

local function SetInvisible(state)
    Invisible = state

    if not Character then return end

    for _,object in ipairs(Character:GetDescendants()) do

        if object:IsA("BasePart") then

            if OriginalTransparency[object] == nil then
                OriginalTransparency[object] = object.LocalTransparencyModifier
            end

            object.LocalTransparencyModifier =
                state and 1 or OriginalTransparency[object]

        elseif object:IsA("Decal") then

            if OriginalTransparency[object] == nil then
                OriginalTransparency[object] = object.Transparency
            end

            object.Transparency =
                state and 1 or OriginalTransparency[object]

        end
    end

    InvisibleButton.Text = state and
        "INVISIBLE : ON" or "INVISIBLE : OFF"

    InvisibleButton.BackgroundColor3 = state and
        Color3.fromRGB(30,180,100) or
        Color3.fromRGB(100,40,180)
end

InvisibleButton.MouseButton1Click:Connect(function()
    SetInvisible(not Invisible)
end)

-- RESPAWN SUPPORT

Player.CharacterAdded:Connect(function()
    StopFly()
    task.wait(1)
    SetupCharacter()
    Invisible = false
    SetInvisible(false)
end)

print("DRAVEX HUB LOADED!")

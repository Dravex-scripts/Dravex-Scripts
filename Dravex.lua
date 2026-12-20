-- DRAVEX FLY
-- Delta Mobile Compatible

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer

local Flying = false
local Speed = 60
local FlyConnection

local Character
local Humanoid
local Root

local function SetupCharacter()
    Character = Player.Character or Player.CharacterAdded:Wait()
    Humanoid = Character:WaitForChild("Humanoid")
    Root = Character:WaitForChild("HumanoidRootPart")
end

SetupCharacter()

Player.CharacterAdded:Connect(function()
    task.wait(1)
    SetupCharacter()
end)

local GUI = Instance.new("ScreenGui")
GUI.Name = "DRAVEX_FLY"
GUI.ResetOnSpawn = false
GUI.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 180, 0, 130)
Main.Position = UDim2.new(0.5, -90, 0.5, -65)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
Main.Active = true
Main.Draggable = true
Main.Parent = GUI

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundTransparency = 1
Title.Text = "DRAVEX | FLY"
Title.TextColor3 = Color3.fromRGB(170, 80, 255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

local FlyButton = Instance.new("TextButton")
FlyButton.Size = UDim2.new(0.85, 0, 0, 40)
FlyButton.Position = UDim2.new(0.075, 0, 0.35, 0)
FlyButton.BackgroundColor3 = Color3.fromRGB(100, 40, 180)
FlyButton.Text = "FLY : OFF"
FlyButton.TextColor3 = Color3.new(1,1,1)
FlyButton.TextSize = 16
FlyButton.Font = Enum.Font.GothamBold
FlyButton.Parent = Main

Instance.new("UICorner", FlyButton).CornerRadius =
    UDim.new(0, 8)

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
        Humanoid:ChangeState(
            Enum.HumanoidStateType.GettingUp
        )
    end

    FlyButton.Text = "FLY : OFF"
    FlyButton.BackgroundColor3 =
        Color3.fromRGB(100, 40, 180)
end

local function StartFly()
    if not Character or not Humanoid or not Root then
        SetupCharacter()
    end

    Flying = true

    FlyButton.Text = "FLY : ON"
    FlyButton.BackgroundColor3 =
        Color3.fromRGB(30, 180, 100)

    local BV = Instance.new("BodyVelocity")
    BV.Name = "DravexVelocity"
    BV.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    BV.Velocity = Vector3.zero
    BV.Parent = Root

    local BG = Instance.new("BodyGyro")
    BG.Name = "DravexGyro"
    BG.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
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

        local Vertical = 0

        if Humanoid.Jump then
            Vertical = 1
        end

        BV.Velocity =
            (Direction * Speed) +
            Vector3.new(0, Vertical * Speed, 0)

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

print("DRAVEX FLY LOADED!")

--================================--
--          DRAVEX SCRIPT         --
--================================--

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer

local GUI = Instance.new("ScreenGui")
GUI.Name = "DRAVEX_SCRIPT"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

local Purple = Color3.fromRGB(155, 70, 255)
local Dark = Color3.fromRGB(15, 12, 25)
local Light = Color3.fromRGB(30, 24, 42)

local AimEnabled = false
local AimStrength = 50

local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function Stroke(obj)
    local s = Instance.new("UIStroke")
    s.Color = Purple
    s.Thickness = 2
    s.Parent = obj
end

-- FLOATING BUTTON

local Float = Instance.new("TextButton")
Float.Size = UDim2.fromOffset(60, 60)
Float.Position = UDim2.new(0, 20, 0.5, 0)
Float.BackgroundColor3 = Dark
Float.Text = "D"
Float.TextColor3 = Purple
Float.TextSize = 28
Float.Font = Enum.Font.GothamBlack
Float.Parent = GUI

Corner(Float, 50)
Stroke(Float)

-- MAIN MENU

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(290, 260)
Main.Position = UDim2.new(0.5, -145, 0.5, -130)
Main.BackgroundColor3 = Dark
Main.Visible = false
Main.Parent = GUI

Corner(Main, 15)
Stroke(Main)

-- HEADER

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 45)
Header.BackgroundColor3 = Light
Header.Parent = Main

Corner(Header, 15)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -80, 1, 0)
Title.Position = UDim2.fromOffset(12, 0)
Title.BackgroundTransparency = 1
Title.Text = "DRAVEX SCRIPT"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 17
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

-- MINIMIZE

local Min = Instance.new("TextButton")
Min.Size = UDim2.fromOffset(30, 30)
Min.Position = UDim2.new(1, -70, 0, 7)
Min.Text = "-"
Min.TextColor3 = Color3.new(1, 1, 1)
Min.BackgroundColor3 = Purple
Min.Parent = Header

Corner(Min, 7)

-- CLOSE

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(30, 30)
Close.Position = UDim2.new(1, -35, 0, 7)
Close.Text = "X"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.BackgroundColor3 = Color3.fromRGB(190, 45, 65)
Close.Parent = Header

Corner(Close, 7)

-- AIMLOCK BUTTON

local AimButton = Instance.new("TextButton")
AimButton.Size = UDim2.new(1, -30, 0, 42)
AimButton.Position = UDim2.fromOffset(15, 65)
AimButton.BackgroundColor3 = Light
AimButton.Text = "AIMLOCK : OFF"
AimButton.TextColor3 = Color3.new(1, 1, 1)
AimButton.Font = Enum.Font.GothamBold
AimButton.TextSize = 14
AimButton.Parent = Main

Corner(AimButton, 8)

-- STRENGTH LABEL

local StrengthLabel = Instance.new("TextLabel")
StrengthLabel.Size = UDim2.new(1, -30, 0, 30)
StrengthLabel.Position = UDim2.fromOffset(15, 120)
StrengthLabel.BackgroundTransparency = 1
StrengthLabel.Text = "AIM STRENGTH: 50%"
StrengthLabel.TextColor3 = Purple
StrengthLabel.Font = Enum.Font.GothamBold
StrengthLabel.TextSize = 13
StrengthLabel.Parent = Main

-- SLIDER BACKGROUND

local Slider = Instance.new("Frame")
Slider.Size = UDim2.new(1, -30, 0, 12)
Slider.Position = UDim2.fromOffset(15, 160)
Slider.BackgroundColor3 = Light
Slider.Parent = Main

Corner(Slider, 10)

local Fill = Instance.new("Frame")
Fill.Size = UDim2.new(0.5, 0, 1, 0)
Fill.BackgroundColor3 = Purple
Fill.Parent = Slider

Corner(Fill, 10)

local Knob = Instance.new("TextButton")
Knob.Size = UDim2.fromOffset(20, 20)
Knob.Position = UDim2.new(0.5, -10, 0.5, -10)
Knob.BackgroundColor3 = Color3.new(1, 1, 1)
Knob.Text = ""
Knob.Parent = Slider

Corner(Knob, 50)

-- SLIDER CONTROL

local function UpdateSlider(input)
    local percent = math.clamp(
        (input.Position.X - Slider.AbsolutePosition.X)
        / Slider.AbsoluteSize.X, 0, 1
    )

    AimStrength = math.floor(percent * 100)

    Fill.Size = UDim2.new(percent, 0, 1, 0)
    Knob.Position = UDim2.new(percent, -10, 0.5, -10)

    StrengthLabel.Text = "AIM STRENGTH: " .. AimStrength .. "%"
end

local Sliding = false

Knob.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        Sliding = true
    end
end)

UIS.InputChanged:Connect(function(input)
    if Sliding and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        UpdateSlider(input)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        Sliding = false
    end
end)

-- AIMLOCK TOGGLE

AimButton.MouseButton1Click:Connect(function()
    AimEnabled = not AimEnabled

    AimButton.Text = AimEnabled
        and "AIMLOCK : ON"
        or "AIMLOCK : OFF"

    AimButton.BackgroundColor3 = AimEnabled
        and Purple
        or Light
end)

-- FLOATING BUTTON

Float.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

Min.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- DRAG SYSTEM

local function MakeDraggable(object, handle)
    local dragging = false
    local startPosition
    local startInput

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then

            dragging = true
            startPosition = object.Position
            startInput = input.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging then
            local delta = input.Position - startInput

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

MakeDraggable(Float, Float)
MakeDraggable(Main, Header)

print("DRAVEX SCRIPT LOADED!")

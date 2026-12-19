--====================================--
--            DRAVEX SCRIPT           --
--====================================--

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer

local GUI = Instance.new("ScreenGui")
GUI.Name = "DRAVEX_SCRIPT"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

-- COLORS
local Purple = Color3.fromRGB(145, 65, 255)
local Dark = Color3.fromRGB(15, 12, 25)
local White = Color3.fromRGB(255,255,255)

-- CREATE CORNER
local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

-- CREATE STROKE
local function Stroke(obj)
    local s = Instance.new("UIStroke")
    s.Color = Purple
    s.Thickness = 2
    s.Parent = obj
end

-- DRAG FUNCTION
local function MakeDraggable(object, dragArea)
    local dragging = false
    local dragStart
    local startPos

    dragArea.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            dragStart = input.Position
            startPos = object.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging then
            local delta = input.Position - dragStart

            object.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- FLOATING BUTTON
local Float = Instance.new("TextButton")
Float.Size = UDim2.new(0, 65, 0, 65)
Float.Position = UDim2.new(0, 20, 0.5, 0)
Float.BackgroundColor3 = Dark
Float.Text = "D"
Float.TextColor3 = White
Float.TextSize = 30
Float.Font = Enum.Font.GothamBlack
Float.Parent = GUI

Corner(Float, 50)
Stroke(Float)

MakeDraggable(Float, Float)

-- MAIN MENU
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 280, 0, 190)
Main.Position = UDim2.new(0.5, -140, 0.5, -95)
Main.BackgroundColor3 = Dark
Main.Visible = false
Main.Parent = GUI

Corner(Main, 15)
Stroke(Main)

-- TITLE BAR
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 45)
Header.BackgroundColor3 = Color3.fromRGB(30, 20, 45)
Header.Parent = Main

Corner(Header, 15)

MakeDraggable(Main, Header)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -90, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "DRAVEX SCRIPT"
Title.TextColor3 = White
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

-- MINIMIZE BUTTON
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 35, 0, 30)
Minimize.Position = UDim2.new(1, -75, 0, 7)
Minimize.BackgroundColor3 = Purple
Minimize.Text = "-"
Minimize.TextColor3 = White
Minimize.TextSize = 22
Minimize.Parent = Header

Corner(Minimize, 8)

-- CLOSE BUTTON
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 35, 0, 30)
Close.Position = UDim2.new(1, -38, 0, 7)
Close.BackgroundColor3 = Color3.fromRGB(190, 45, 65)
Close.Text = "X"
Close.TextColor3 = White
Close.Font = Enum.Font.GothamBold
Close.Parent = Header

Corner(Close, 8)

-- CONTENT
local Content = Instance.new("TextLabel")
Content.Size = UDim2.new(1, -20, 0, 80)
Content.Position = UDim2.new(0, 10, 0, 65)
Content.BackgroundColor3 = Color3.fromRGB(28, 22, 40)
Content.Text = "WELCOME TO DRAVEX\n\nYour script menu is ready!"
Content.TextColor3 = White
Content.TextSize = 14
Content.Font = Enum.Font.GothamMedium
Content.Parent = Main

Corner(Content, 10)

-- OPEN MENU
Float.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- MINIMIZE
Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

-- CLOSE
Close.MouseButton1Click:Connect(function()
    Main.Visible = false
    Float.Visible = false
end)

print("DRAVEX SCRIPT LOADED!")
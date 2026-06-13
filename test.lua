-- Mobile Admin GUI
-- Put in StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MobileHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

-- Main Frame
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 320, 0, 280)
Main.Position = UDim2.new(0.5, -160, 0.5, -140)
Main.BackgroundColor3 = Color3.fromRGB(80, 50, 30)
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = Main

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,40)
Title.BackgroundColor3 = Color3.fromRGB(100,180,90)
Title.Text = "Mobile Utility Hub"
Title.TextScaled = true
Title.TextColor3 = Color3.new(1,1,1)
Title.Parent = Main

-------------------------------------------------
-- SPEED SECTION
-------------------------------------------------

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(1,-20,0,40)
SpeedLabel.Position = UDim2.new(0,10,0,55)
SpeedLabel.Text = "Speed: 16"
SpeedLabel.TextScaled = true
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.TextColor3 = Color3.new(1,1,1)
SpeedLabel.Parent = Main

local SpeedMinus = Instance.new("TextButton")
SpeedMinus.Size = UDim2.new(0,60,0,45)
SpeedMinus.Position = UDim2.new(0,20,0,100)
SpeedMinus.Text = "-"
SpeedMinus.TextScaled = true
SpeedMinus.Parent = Main

local SpeedPlus = Instance.new("TextButton")
SpeedPlus.Size = UDim2.new(0,60,0,45)
SpeedPlus.Position = UDim2.new(1,-80,0,100)
SpeedPlus.Text = "+"
SpeedPlus.TextScaled = true
SpeedPlus.Parent = Main

local speed = 16

local function updateSpeed()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		char.Humanoid.WalkSpeed = speed
	end
	SpeedLabel.Text = "Speed: "..speed
end

SpeedPlus.MouseButton1Click:Connect(function()
	speed += 5
	updateSpeed()
end)

SpeedMinus.MouseButton1Click:Connect(function()
	speed = math.max(0, speed - 5)
	updateSpeed()
end)

-------------------------------------------------
-- JUMP SECTION
-------------------------------------------------

local JumpLabel = Instance.new("TextLabel")
JumpLabel.Size = UDim2.new(1,-20,0,40)
JumpLabel.Position = UDim2.new(0,10,0,150)
JumpLabel.Text = "Jump: 50"
JumpLabel.TextScaled = true
JumpLabel.BackgroundTransparency = 1
JumpLabel.TextColor3 = Color3.new(1,1,1)
JumpLabel.Parent = Main

local JumpMinus = Instance.new("TextButton")
JumpMinus.Size = UDim2.new(0,60,0,45)
JumpMinus.Position = UDim2.new(0,20,0,195)
JumpMinus.Text = "-"
JumpMinus.TextScaled = true
JumpMinus.Parent = Main

local JumpPlus = Instance.new("TextButton")
JumpPlus.Size = UDim2.new(0,60,0,45)
JumpPlus.Position = UDim2.new(1,-80,0,195)
JumpPlus.Text = "+"
JumpPlus.TextScaled = true
JumpPlus.Parent = Main

local jump = 50

local function updateJump()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		char.Humanoid.JumpPower = jump
	end
	JumpLabel.Text = "Jump: "..jump
end

JumpPlus.MouseButton1Click:Connect(function()
	jump += 10
	updateJump()
end)

JumpMinus.MouseButton1Click:Connect(function()
	jump = math.max(0, jump - 10)
	updateJump()
end)

-------------------------------------------------
-- FLING BUTTON
-------------------------------------------------

local FlingButton = Instance.new("TextButton")
FlingButton.Size = UDim2.new(0.8,0,0,45)
FlingButton.Position = UDim2.new(0.1,0,1,-55)
FlingButton.Text = "FLING"
FlingButton.TextScaled = true
FlingButton.BackgroundColor3 = Color3.fromRGB(200,80,80)
FlingButton.Parent = Main

FlingButton.MouseButton1Click:Connect(function()

	local char = player.Character
	if not char then return end

	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	local gyro = Instance.new("BodyAngularVelocity")
	gyro.MaxTorque = Vector3.new(1e9,1e9,1e9)
	gyro.AngularVelocity = Vector3.new(99999,99999,99999)
	gyro.Parent = hrp

	task.wait(2)

	gyro:Destroy()
end)

-------------------------------------------------
-- MOBILE DRAGGING
-------------------------------------------------

local dragging = false
local dragStart
local startPos

Main.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = Main.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.Touch then
		local delta = input.Position - dragStart

		Main.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

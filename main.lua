local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ClickTPGui"
screenGui.Parent = CoreGui

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 150, 0, 50)
button.Position = UDim2.new(0.5, -75, 0.6, 0)
button.BackgroundColor3 = Color3.fromRGB(100, 0, 200)
button.Text = "CLICK TP: OFF"
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.Font = Enum.Font.GothamBold
button.TextSize = 18
button.Parent = screenGui
button.Active = true
button.Draggable = true

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = button

local tpActive = false

button.MouseButton1Click:Connect(function()
	tpActive = not tpActive
	if tpActive then
		button.Text = "CLICK TP: ON"
		button.BackgroundColor3 = Color3.fromRGB(200, 0, 255)
	else
		button.Text = "CLICK TP: OFF"
		button.BackgroundColor3 = Color3.fromRGB(100, 0, 200)
	end
end)

mouse.Button1Down:Connect(function()
	if tpActive then
		local character = player.Character
		if character and character:FindFirstChild("HumanoidRootPart") then
			local targetPos = mouse.Hit.Position + Vector3.new(0, 3, 0)
			character.HumanoidRootPart.CFrame = CFrame.new(targetPos)
		end
	end
end)

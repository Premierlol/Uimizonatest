local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")


local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MizonaUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui


local TextLabel = Instance.new("TextLabel")
TextLabel.Parent = ScreenGui
TextLabel.AnchorPoint = Vector2.new(1, 1)
TextLabel.Position = UDim2.new(1, -20, 1, -20) -- มุมขวาล่าง
TextLabel.Size = UDim2.new(0, 132, 0, 60)
TextLabel.BackgroundTransparency = 1
TextLabel.Text = "Mizona v3"
TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.TextTransparency = 1
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextScaled = true

local Glow = Instance.new("UIStroke")
Glow.Parent = TextLabel
Glow.Thickness = 1.5
Glow.Color = Color3.fromRGB(255, 255, 255)
Glow.Transparency = 1


local fadeIn = TweenService:Create(TextLabel, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0})
local glowIn = TweenService:Create(Glow, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Transparency = 0.3})


local fadeOut = TweenService:Create(TextLabel, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1})
local glowOut = TweenService:Create(Glow, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Transparency = 1})


fadeIn:Play()
glowIn:Play()

fadeIn.Completed:Connect(function()
	task.wait(2) -- อยู่โชว์ 2 วิ
	fadeOut:Play()
	glowOut:Play()
end)

wait(3)
print("MIZONA v3!")

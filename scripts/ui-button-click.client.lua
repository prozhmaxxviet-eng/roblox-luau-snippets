-- Положить как LocalScript внутрь TextButton внутри ScreenGui.
-- Добавляет простой отклик кнопки при нажатии и считает клики.

local TweenService = game:GetService("TweenService")

local button = script.Parent
local clicks = 0

local originalSize = button.Size
local pressedSize = UDim2.new(
	originalSize.X.Scale * 0.94,
	originalSize.X.Offset * 0.94,
	originalSize.Y.Scale * 0.94,
	originalSize.Y.Offset * 0.94
)

local tweenInfo = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

button.Activated:Connect(function()
	clicks += 1
	button.Text = "Нажатий: " .. tostring(clicks)

	TweenService:Create(button, tweenInfo, { Size = pressedSize }):Play()
	task.wait(0.08)
	TweenService:Create(button, tweenInfo, { Size = originalSize }):Play()
end)

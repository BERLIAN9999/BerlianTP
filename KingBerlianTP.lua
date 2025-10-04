-- 👑 KING BERLIAN 👑 TELEPORT LOOP SCRIPT (Puncak Dulu + Efek Kilatan Biru)
-- Buatan khusus untuk teleport otomatis Puncak ⇄ Basecamp

-- // Koordinat lokasi
local baseCamp = Vector3.new(54, 137, 692)
local puncak = Vector3.new(1602, 1153, 3349)

-- // Delay antar teleport (detik)
local delayTime = 2

-- // Status ON/OFF
local aktif = false

-- // Fungsi efek kilatan biru
local function buatEfekKilatan(hrp)
	local effect = Instance.new("ParticleEmitter")
	effect.Parent = hrp
	effect.Texture = "rbxassetid://3016896660" -- tekstur efek cahaya biru
	effect.Color = ColorSequence.new(Color3.fromRGB(0, 170, 255))
	effect.LightEmission = 1
	effect.Rate = 200
	effect.Lifetime = NumberRange.new(0.2)
	effect.Speed = NumberRange.new(15)
	effect.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2), NumberSequenceKeypoint.new(1, 0)})
	effect.Transparency = NumberSequence.new(0.1)
	effect.Rotation = NumberRange.new(0, 360)
	effect.SpreadAngle = Vector2.new(360, 360)

	-- efek cepat hilang
	game:GetService("Debris"):AddItem(effect, 0.3)
end

-- // Fungsi teleport karakter + efek
local function teleportTo(pos)
	local player = game.Players.LocalPlayer
	if player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
		local hrp = player.Character.HumanoidRootPart
		buatEfekKilatan(hrp)
		player.Character:MoveTo(pos)
		task.wait(0.05)
		buatEfekKilatan(hrp)
	end
end

-- // Loop teleport bolak-balik (mulai dari puncak)
task.spawn(function()
	while true do
		if aktif then
			teleportTo(puncak)
			task.wait(delayTime)
			teleportTo(baseCamp)
			task.wait(delayTime)
		else
			task.wait(0.1)
		end
	end
end)

-- // GUI ON/OFF 👑 KING BERLIAN 👑
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local Button = Instance.new("TextButton")
local dragging, dragInput, dragStart, startPos

ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderSizePixel = 0
Frame.Position = UDim2.new(0.3, 0, 0.3, 0)
Frame.Size = UDim2.new(0, 220, 0, 120)
Frame.Active = true

Title.Parent = Frame
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1, 0, 0.4, 0)
Title.Text = "👑 KING BERLIAN 👑"
Title.TextColor3 = Color3.fromRGB(0, 170, 255)
Title.TextStrokeTransparency = 0
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold

Button.Parent = Frame
Button.Size = UDim2.new(0.8, 0, 0.4, 0)
Button.Position = UDim2.new(0.1, 0, 0.5, 0)
Button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Button.Text = "🔴 OFF"
Button.TextColor3 = Color3.new(1, 1, 1)
Button.TextScaled = true
Button.Font = Enum.Font.GothamBold
Button.AutoButtonColor = true

-- // Tombol toggle ON/OFF
Button.MouseButton1Click:Connect(function()
	aktif = not aktif
	if aktif then
		Button.Text = "🟢 ON"
		Button.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
	else
		Button.Text = "🔴 OFF"
		Button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	end
end)

-- // Fungsi geser panel GUI
Frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = Frame.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

Frame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

--  GanzHub x Steal Pet GUI
-- Base by Ganz

local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "GanzHubStealPet"

------------------------------------------------------------
-- BACKGROUND (bulan bergerak)
local moon = Instance.new("ImageLabel")
moon.Size = UDim2.new(2,0,2,0)
moon.Position = UDim2.new(-0.5,0,-0.5,0)
moon.Image = "rbxassetid://9419835485" -- ganti ID gambar bulan sesuai selera
moon.ImageTransparency = 0.2
moon.BackgroundTransparency = 1
moon.ZIndex = 0
moon.Parent = gui

task.spawn(function()
	while true do
		moon.Position = moon.Position + UDim2.new(0.001,0,0,0)
		if moon.Position.X.Scale > 0.5 then
			moon.Position = UDim2.new(-0.5,0,-0.5,0)
		end
		task.wait(0.02)
	end
end)

------------------------------------------------------------
-- FRAME UTAMA
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 420, 0, 320)
frame.Position = UDim2.new(0.5, -210, 0.5, -160)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.BorderSizePixel = 0
frame.ZIndex = 1
frame.Parent = gui

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,50)
title.Text = "🔥 GanzHub x Steal Pet 🔥"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.Parent = frame

-- AVATAR IMAGE
local avatarImg = Instance.new("ImageLabel")
avatarImg.Size = UDim2.new(0,100,0,100)
avatarImg.Position = UDim2.new(0.5,-50,0.15,0)
avatarImg.BackgroundTransparency = 1
avatarImg.Image = ""
avatarImg.ZIndex = 2
avatarImg.Parent = frame

-- INPUT USERNAME
local usernameBox = Instance.new("TextBox")
usernameBox.Size = UDim2.new(0.8, 0, 0, 40)
usernameBox.Position = UDim2.new(0.1, 0, 0.5, 0)
usernameBox.PlaceholderText = "Masukkan Username Target..."
usernameBox.Text = ""
usernameBox.TextScaled = true
usernameBox.BackgroundColor3 = Color3.fromRGB(40,40,40)
usernameBox.TextColor3 = Color3.fromRGB(255,255,255)
usernameBox.Parent = frame

-- BUTTON START
local startBtn = Instance.new("TextButton")
startBtn.Size = UDim2.new(0.5, 0, 0, 40)
startBtn.Position = UDim2.new(0.25, 0, 0.65, 0)
startBtn.Text = "Steal Now"
startBtn.TextScaled = true
startBtn.BackgroundColor3 = Color3.fromRGB(150,0,200)
startBtn.TextColor3 = Color3.fromRGB(255,255,255)
startBtn.Parent = frame

-- LOADING BAR
local barBack = Instance.new("Frame")
barBack.Size = UDim2.new(0.8,0,0,30)
barBack.Position = UDim2.new(0.1,0,0.8,0)
barBack.BackgroundColor3 = Color3.fromRGB(60,60,60)
barBack.Parent = frame

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0,0,1,0)
barFill.BackgroundColor3 = Color3.fromRGB(0,255,100)
barFill.Parent = barBack

local progressTxt = Instance.new("TextLabel")
progressTxt.Size = UDim2.new(1,0,0,30)
progressTxt.Position = UDim2.new(0,0,0.9,0)
progressTxt.Text = ""
progressTxt.TextColor3 = Color3.fromRGB(255,255,255)
progressTxt.BackgroundTransparency = 1
progressTxt.Font = Enum.Font.GothamBold
progressTxt.TextScaled = true
progressTxt.Parent = frame

------------------------------------------------------------
-- SUARA
local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://9118823102" -- efek glitch/beep
sound.Volume = 0.7
sound.Parent = gui

------------------------------------------------------------
-- FUNCTION AMBIL AVATAR
local function showAvatar(username)
	local success, userId = pcall(function()
		return game.Players:GetUserIdFromNameAsync(username)
	end)
	
	if success then
		avatarImg.Image = "https://www.roblox.com/headshot-thumbnail/image?userId="..userId.."&width=150&height=150&format=png"
	else
		avatarImg.Image = ""
		progressTxt.Text = "⚠️ Username tidak ditemukan!"
	end
end

------------------------------------------------------------
-- FUNCTION START STEAL
local function startSteal()
	if usernameBox.Text == "" then
		progressTxt.Text = "⚠️ Masukkan username dulu!"
		return
	end
	
	-- tampilkan avatar
	showAvatar(usernameBox.Text)
	
	progressTxt.Text = "Loading stealing..."
	barFill.Size = UDim2.new(0,0,1,0)
	
	for i = 1,100 do
		barFill.Size = UDim2.new(i/100,0,1,0)
		progressTxt.Text = "Stealing "..i.."%"
		
		-- mainkan suara + glitch animasi
		if i % 10 == 0 then
			sound:Play()
			frame.BackgroundColor3 = Color3.fromRGB(math.random(0,255),math.random(0,255),math.random(0,255))
		end
		
		task.wait(0.05) -- percepat/perlambat loading
	end
	
	frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
	progressTxt.Text = "✅ Sukses mencuri pet dari "..usernameBox.Text.." (FAKE!)"
end

startBtn.MouseButton1Click:Connect(startSteal)

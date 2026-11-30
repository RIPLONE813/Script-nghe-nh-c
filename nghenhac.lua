--// 🎵 MUSIC PLAYER SUPER GOD SAVE VERSION

local songs = {}
local current = 1

local gui = Instance.new("ScreenGui",game.CoreGui)

local f = Instance.new("Frame",gui)
f.Size = UDim2.new(0,420,0,500)
f.Position = UDim2.new(0.3,0,0.15,0)
f.BackgroundColor3 = Color3.fromRGB(25,25,25)
f.Active = true
f.Draggable = true

Instance.new("UICorner",f).CornerRadius = UDim.new(0,16)

-- 🎵 SOUND
local s = Instance.new("Sound",workspace)

-- 📝 SONG NAME
local n = Instance.new("TextBox",f)
n.Size = UDim2.new(0.8,0,0,40)
n.Position = UDim2.new(0.1,0,0.05,0)
n.PlaceholderText = "Tên nhạc"
n.Text = ""

-- 🆔 SONG ID
local i = Instance.new("TextBox",f)
i.Size = UDim2.new(0.8,0,0,40)
i.Position = UDim2.new(0.1,0,0.15,0)
i.PlaceholderText = "ID nhạc"
i.Text = ""

-- ➕ ADD
local add = Instance.new("TextButton",f)
add.Size = UDim2.new(0.8,0,0,45)
add.Position = UDim2.new(0.1,0,0.27,0)
add.Text = "➕ ADD"
add.BackgroundColor3 = Color3.fromRGB(0,170,255)
add.TextColor3 = Color3.new(1,1,1)

-- ▶ PLAY
local play = Instance.new("TextButton",f)
play.Size = UDim2.new(0.25,0,0,45)
play.Position = UDim2.new(0.37,0,0.4,0)
play.Text = "▶"

-- ⏮ PREVIOUS
local prev = Instance.new("TextButton",f)
prev.Size = UDim2.new(0.2,0,0,45)
prev.Position = UDim2.new(0.1,0,0.4,0)
prev.Text = "⏮"

-- ⏭ NEXT
local nextb = Instance.new("TextButton",f)
nextb.Size = UDim2.new(0.2,0,0,45)
nextb.Position = UDim2.new(0.7,0,0.4,0)
nextb.Text = "⏭"

-- 🎶 NOW PLAYING
local now = Instance.new("TextLabel",f)
now.Size = UDim2.new(0.8,0,0,35)
now.Position = UDim2.new(0.1,0,0.52,0)
now.BackgroundTransparency = 1
now.TextColor3 = Color3.new(1,1,1)
now.Text = "🎵 chưa phát"

-- 📜 PLAYLIST
local list = Instance.new("TextLabel",f)
list.Size = UDim2.new(0.8,0,0,120)
list.Position = UDim2.new(0.1,0,0.62,0)
list.BackgroundColor3 = Color3.fromRGB(35,35,35)
list.TextColor3 = Color3.new(1,1,1)
list.TextYAlignment = Enum.TextYAlignment.Top
list.TextWrapped = true
list.Text = "📜 Playlist:\n"

Instance.new("UICorner",list).CornerRadius = UDim.new(0,12)

-- 💾 SAVE
local save = Instance.new("TextButton",f)
save.Size = UDim2.new(0.35,0,0,35)
save.Position = UDim2.new(0.1,0,0.88,0)
save.Text = "💾 SAVE"
save.BackgroundColor3 = Color3.fromRGB(0,170,255)

-- 📂 LOAD
local load = Instance.new("TextButton",f)
load.Size = UDim2.new(0.35,0,0,35)
load.Position = UDim2.new(0.55,0,0.88,0)
load.Text = "📂 LOAD"
load.BackgroundColor3 = Color3.fromRGB(0,255,120)

-- 🎵 ADD SONG
add.MouseButton1Click:Connect(function()

	if i.Text ~= "" and n.Text ~= "" then

		table.insert(songs,{
			name = n.Text,
			id = i.Text
		})

		list.Text =
		list.Text..
		"\n🎵 "..n.Text

		i.Text = ""
		n.Text = ""

	end

end)

-- ▶ PLAY SONG
local function playSong()

	if songs[current] then

		s.SoundId =
		"rbxassetid://"..songs[current].id

		s:Play()

		now.Text =
		"🎶 "..songs[current].name

	end

end

play.MouseButton1Click:Connect(function()

	playSong()

end)

-- ⏭ NEXT
nextb.MouseButton1Click:Connect(function()

	if #songs > 0 then

		current = current + 1

		if current > #songs then
			current = 1
		end

		playSong()

	end

end)

-- ⏮ PREVIOUS
prev.MouseButton1Click:Connect(function()

	if #songs > 0 then

		current = current - 1

		if current < 1 then
			current = #songs
		end

		playSong()

	end

end)

-- 💾 SAVE SYSTEM
local HttpService =
game:GetService("HttpService")

save.MouseButton1Click:Connect(function()

	writefile(
		"MusicPlaylist.txt",
		HttpService:JSONEncode(songs)
	)

	print("playlist saved 😈🔥")

end)

-- 📂 LOAD SYSTEM
load.MouseButton1Click:Connect(function()

	if isfile("MusicPlaylist.txt") then

		songs =
		HttpService:JSONDecode(
			readfile("MusicPlaylist.txt")
		)

		list.Text = "📜 Playlist:\n"

		for _,v in pairs(songs) do

			list.Text =
			list.Text..
			"\n🎵 "..v.name

		end

		print("playlist loaded 😈🔥")

	end

end)

-- 🌈 RAINBOW
task.spawn(function()

	while true do

		for h = 0,1,0.01 do

			f.BackgroundColor3 =
			Color3.fromHSV(h,0.5,1)

			task.wait(0.08)

		end

	end

end)

-- 📏 RESIZE GUI
local resize = Instance.new("Frame",f)
resize.Size = UDim2.new(0,20,0,20)
resize.Position = UDim2.new(1,-20,1,-20)
resize.BackgroundColor3 = Color3.fromRGB(120,120,120)

local dragging = false

resize.InputBegan:Connect(function(input)

	if input.UserInputType ==
	Enum.UserInputType.MouseButton1
	or input.UserInputType ==
	Enum.UserInputType.Touch then

		dragging = true

	end

end)

game:GetService("UserInputService").InputEnded:Connect(function(input)

	if input.UserInputType ==
	Enum.UserInputType.MouseButton1
	or input.UserInputType ==
	Enum.UserInputType.Touch then

		dragging = false

	end

end)

game:GetService("RunService").RenderStepped:Connect(function()

	if dragging then

		local pos =
		game:GetService("UserInputService"):GetMouseLocation()

		f.Size = UDim2.new(
			0,
			math.clamp(
				pos.X - f.AbsolutePosition.X,
				250,
				700
			),

			0,
			math.clamp(
				pos.Y - f.AbsolutePosition.Y,
				300,
				800
			)
		)

	end

end)

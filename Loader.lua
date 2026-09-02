--// 🍌 BANANA HUB | by QuocAnhMenu
--// LocalScript
--// StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

local player = Players.LocalPlayer

--==================================================
-- CONFIG
--==================================================

-- HÀM TẠO KEY THEO NGÀY (BANANA-XXXX-YYYY-ZZZZ)
local function GenerateDailyKey()
    local vnTime = os.time() + (7 * 3600)              -- Giờ Việt Nam UTC+7
    local dateTable = os.date("!*t", vnTime)
    local day, month, year = dateTable.day, dateTable.month, dateTable.year

    local val1 = (day * 1793 + month * 827 + year * 47) % 65535
    local val2 = (day * 5381 + month * 9839 + year * 113) % 65535
    local val3 = (day * 3307 + month * 4019 + year * 257) % 65535

    local hex1 = string.format("%04X", val1)
    local hex2 = string.format("%04X", val2)
    local hex3 = string.format("%04X", val3)

    return "BANANA-" .. hex1 .. "-" .. hex2 .. "-" .. hex3
end

local CORRECT_KEY = GenerateDailyKey()   -- Key tự động theo ngày

-- ==================================================
-- 🔥 LINK GET KEY MỚI NHẤT
-- ==================================================
local GET_KEY_URL = "https://link4m.net/Shnp0v"

-- Loader chính
local LOADER_LINK = "https://raw.githubusercontent.com/aloaloalo322/sssdas/refs/heads/main/cc"

--==================================================
-- GUI
--==================================================

local Gui = Instance.new("ScreenGui")
Gui.Name = "QuocAnhBananaMenu"
Gui.ResetOnSpawn = false
Gui.Parent = player:WaitForChild("PlayerGui")

--==================================================
-- MAIN
--==================================================

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 390, 0, 205)
Main.Position = UDim2.new(0.5, -195, 0.5, -102)
Main.BackgroundColor3 = Color3.fromRGB(18,18,18)
Main.BorderSizePixel = 0
Main.Parent = Gui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0,13)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(255,210,40)
MainStroke.Thickness = 2
MainStroke.Transparency = 0.1
MainStroke.Parent = Main

--==================================================
-- TITLE
--==================================================

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,45)
Title.Position = UDim2.new(0,0,0,8)
Title.BackgroundTransparency = 1
Title.Text = "🍌  BANANA HUB"
Title.TextColor3 = Color3.fromRGB(255,215,40)
Title.TextSize = 29
Title.Font = Enum.Font.GothamBlack
Title.TextXAlignment = Enum.TextXAlignment.Center
Title.Parent = Main

--==================================================
-- BY QUOC ANH MENU
--==================================================

local By = Instance.new("TextLabel")
By.Size = UDim2.new(1,0,0,20)
By.Position = UDim2.new(0,0,0,43)
By.BackgroundTransparency = 1
By.Text = "by QuocAnhMenu"
By.TextColor3 = Color3.fromRGB(145,145,145)
By.TextSize = 11
By.Font = Enum.Font.GothamMedium
By.Parent = Main

--==================================================
-- KEY BOX
--==================================================

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1,-30,0,42)
KeyBox.Position = UDim2.new(0,15,0,72)
KeyBox.BackgroundColor3 = Color3.fromRGB(30,30,30)
KeyBox.BorderSizePixel = 0
KeyBox.PlaceholderText = "🔑  Enter Key..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(100,100,100)
KeyBox.Text = ""
KeyBox.TextColor3 = Color3.fromRGB(255,255,255)
KeyBox.TextSize = 13
KeyBox.Font = Enum.Font.Gotham
KeyBox.ClearTextOnFocus = false
KeyBox.Parent = Main

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0,9)
KeyCorner.Parent = KeyBox

local KeyStroke = Instance.new("UIStroke")
KeyStroke.Color = Color3.fromRGB(55,55,55)
KeyStroke.Thickness = 1
KeyStroke.Parent = KeyBox

--==================================================
-- BUTTON CREATOR
--==================================================

local function createButton(text, x)

	local Button = Instance.new("TextButton")
	Button.Size = UDim2.new(0,175,0,42)
	Button.Position = UDim2.new(0,x,0,125)
	Button.BackgroundColor3 = Color3.fromRGB(255,210,35)
	Button.BorderSizePixel = 0
	Button.Text = text
	Button.TextColor3 = Color3.fromRGB(20,20,20)
	Button.TextSize = 13
	Button.Font = Enum.Font.GothamBold
	Button.AutoButtonColor = false
	Button.Parent = Main

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,9)
	Corner.Parent = Button

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(255,235,110)
	Stroke.Thickness = 1
	Stroke.Parent = Button

	Button.MouseEnter:Connect(function()
		TweenService:Create(
			Button,
			TweenInfo.new(0.12),
			{BackgroundColor3 = Color3.fromRGB(255,225,75)}
		):Play()
	end)

	Button.MouseLeave:Connect(function()
		TweenService:Create(
			Button,
			TweenInfo.new(0.12),
			{BackgroundColor3 = Color3.fromRGB(255,210,35)}
		):Play()
	end)

	return Button
end

-- LEFT
local Verify = createButton("✓  VERIFY KEY",15)

-- RIGHT
local GetKey = createButton("🔑  GET KEY",200)

--==================================================
-- STATUS
--==================================================

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1,-30,0,20)
Status.Position = UDim2.new(0,15,1,-23)
Status.BackgroundTransparency = 1
Status.Text = "● Waiting for key..."
Status.TextColor3 = Color3.fromRGB(120,120,120)
Status.TextSize = 10
Status.Font = Enum.Font.Gotham
Status.Parent = Main

--==================================================
-- VERIFY
--==================================================

Verify.MouseButton1Click:Connect(function()

	if KeyBox.Text == "" then
		Status.Text = "● Please enter a key"
		Status.TextColor3 = Color3.fromRGB(255,180,50)
		return
	end

	Status.Text = "● Verifying..."
	Status.TextColor3 = Color3.fromRGB(255,215,40)

	task.wait(0.6)

	if KeyBox.Text == CORRECT_KEY then
		Status.Text = "● Key Verified ✓"
		Status.TextColor3 = Color3.fromRGB(80,255,120)
		task.wait(0.5)
		Gui:Destroy()
		
		-- ==================================================
		-- 🔥 CHẠY LOADER CỦA BẠN
		-- ==================================================
		loadstring(game:HttpGet(LOADER_LINK))()
	else
		Status.Text = "● Invalid Key ✕"
		Status.TextColor3 = Color3.fromRGB(255,80,80)
		KeyBox.Text = ""
	end
end)

--==================================================
-- GET KEY (COPY LINK VÀO BỘ NHỚ TẠM)
--==================================================

GetKey.MouseButton1Click:Connect(function()
	-- Cập nhật trạng thái
	Status.Text = "● Copying link to clipboard..."
	Status.TextColor3 = Color3.fromRGB(255,215,40)
	
	-- Copy link vào clipboard
	local success = pcall(function()
		setclipboard(GET_KEY_URL)
	end)
	
	if success then
		Status.Text = "✅ Link copied to clipboard!"
		Status.TextColor3 = Color3.fromRGB(80,255,120)
		task.wait(1.5)
		Status.Text = "● Waiting for key..."
		Status.TextColor3 = Color3.fromRGB(120,120,120)
	else
		-- Nếu không copy được, mở link trong trình duyệt (dự phòng)
		Status.Text = "● Cannot copy, opening browser..."
		Status.TextColor3 = Color3.fromRGB(255,180,50)
		pcall(function()
			GuiService:OpenBrowserWindow(GET_KEY_URL)
		end)
		task.wait(1.5)
		Status.Text = "● Waiting for key..."
		Status.TextColor3 = Color3.fromRGB(120,120,120)
	end
end)

--==================================================
-- DRAG
--==================================================

local dragging = false
local dragStart
local startPos

Main.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = Main.Position
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not dragging then return end
	if input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch then
		local delta = input.Position - dragStart
		Main.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

--==================================================
-- OPEN ANIMATION
--==================================================

local finalSize = Main.Size
Main.Size = UDim2.new(0,0,0,205)

TweenService:Create(
	Main,
	TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
	{Size = finalSize}
):Play()

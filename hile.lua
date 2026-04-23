-- [[ GEMINI HUB V1 - ÖZEL EDİSYON ]] --

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local FlyBtn = Instance.new("TextButton")
local SpeedBtn = Instance.new("TextButton")
local Status = Instance.new("TextLabel")
local Corner = Instance.new("UICorner")

-- GUI'yi Roblox Sistemine Bağla
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "GeminiSpecial"

-- Ana Panel Ayarları
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.Position = UDim2.new(0.4, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 220, 0, 280)
MainFrame.Active = true
MainFrame.Draggable = true -- Menüyü mouse ile sürükleyebilirsin

Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = MainFrame

-- Başlık (RGB Renk Değiştiren Kısım)
Title.Name = "Title"
Title.Parent = MainFrame
Title.Size = UDim2.new(0, 220, 0, 50)
Title.Text = "GEMINI HUB V1"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 22
Title.Font = Enum.Font.GothamBold
Title.BackgroundTransparency = 1

-- RGB Döngüsü (Havalı Görünüm)
spawn(function()
    while wait() do
        local hue = tick() % 5 / 5
        Title.TextColor3 = Color3.fromHSV(hue, 1, 1)
    end
end)

-- Hız Butonu (Speed)
SpeedBtn.Name = "SpeedBtn"
SpeedBtn.Parent = MainFrame
SpeedBtn.Position = UDim2.new(0.1, 0, 0.3, 0)
SpeedBtn.Size = UDim2.new(0, 180, 0, 45)
SpeedBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
SpeedBtn.Text = "HIZLI KOŞ (X)"
SpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBtn.Font = Enum.Font.Gotham
SpeedBtn.TextSize = 16

local SpeedCorner = Instance.new("UICorner")
SpeedCorner.CornerRadius = UDim.new(0, 8)
SpeedCorner.Parent = SpeedBtn

-- Uçuş Butonu (Fly)
FlyBtn.Name = "FlyBtn"
FlyBtn.Parent = MainFrame
FlyBtn.Position = UDim2.new(0.1, 0, 0.55, 0)
FlyBtn.Size = UDim2.new(0, 180, 0, 45)
FlyBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
FlyBtn.Text = "UÇUŞ MODU (F)"
FlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyBtn.Font = Enum.Font.Gotham
FlyBtn.TextSize = 16

local FlyCorner = Instance.new("UICorner")
FlyCorner.CornerRadius = UDim.new(0, 8)
FlyCorner.Parent = FlyBtn

-- Alt Durum Yazısı
Status.Name = "Status"
Status.Parent = MainFrame
Status.Position = UDim2.new(0, 0, 0.85, 0)
Status.Size = UDim2.new(0, 220,

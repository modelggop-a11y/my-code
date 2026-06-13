-- [[ ระบบสคริปต์เมนูเปิด-ปิดเช้ามืดแบบสมบูรณ์ โดย AI Collaborator ]] --

-- 1. ลบเมนูเก่าออกก่อน (ป้องกันเมนูขึ้นซ้อนกันเวลาเปิดสคริปต์ซ้ำ)
local oldGui = game:GetService("CoreGui"):FindFirstChild("DawnSystemGUI")
if oldGui then oldGui:Destroy() end

-- 2. สร้างโครงสร้างพื้นฐานของระบบหน้าจอ (GUI)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DawnSystemGUI"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- 3. สร้างปุ่มวงกลมเล็กๆ ไว้สำหรับ "กดเปิด/ปิด เมนูหลัก" (Toggle Button)
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = ScreenGui
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Position = UDim2.new(0.05, 0, 0.4, 0) -- ลอยอยู่ฝั่งซ้ายของหน้าจอ
ToggleButton.BackgroundColor3 = Color3.fromRGB(230, 126, 34) -- สีส้มสว่าง
ToggleButton.Text = "🌅" -- ใช้ไอคอนพระอาทิตย์ขึ้น
ToggleButton.TextSize = 24
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)

-- ทำปุ่มให้เป็นวงกลมมนๆ และมีขอบสวยงาม
local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 25)
ToggleCorner.Parent = ToggleButton

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(255, 255, 255)
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleButton

-- 4. สร้างกล่องเมนูหลัก (Main Menu Frame)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 220, 0, 180)
MainFrame.Position = UDim2.new(0.4, 0, 0.35, 0) -- อยู่ตรงกลางหน้าจอพอดี
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25) -- สีดำเข้มสไตล์มืด (Dark Mode)
MainFrame.Visible = false -- เริ่มต้นเกมจะแอบเมนูนี้ไว้ก่อนจนกว่าจะกดปุ่มวงกลม

local FrameCorner = Instance.new("UICorner")
FrameCorner.CornerRadius = UDim.new(0, 12)
FrameCorner.Parent = MainFrame

-- 5. สร้างข้อความหัวข้อเมนู (Title)
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = MainFrame
TitleLabel.Size = UDim2.new(1, 0, 0, 40)
TitleLabel.Text = "ระบบควบคุมเวลา"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 18
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.BackgroundTransparency = 1

-- 6. สร้างปุ่มที่ 1: เปลี่ยนเป็นเวลา "เช้ามืด"
local DawnButton = Instance.new("TextButton")
DawnButton.Parent = MainFrame
DawnButton.Size = UDim2.new(0, 190, 0, 45)
DawnButton.Position = UDim2.new(0, 15, 0, 55)
DawnButton.Text = "เปิด: ช่วงเช้ามืด"
DawnButton.TextColor3 = Color3.fromRGB(255, 255, 255)
DawnButton.TextSize = 16
DawnButton.Font = Enum.Font.SourceSansBold
DawnButton.BackgroundColor3 = Color3.fromRGB(211, 84, 0) -- สีส้มเข้มคลาสสิก

local DawnCorner = Instance.new("UICorner")
DawnCorner.CornerRadius = UDim.new(0, 8)
DawnCorner.Parent = DawnButton

-- 7. สร้างปุ่มที่ 2: เปลี่ยนเป็นเวลา "กลางวันปกติ"
local DayButton = Instance.new("TextButton")
DayButton.Parent = MainFrame
DayButton.Size = UDim2.new(0, 190, 0, 45)
DayButton.Position = UDim2.new(0, 15, 0, 115)
DayButton.Text = "ปิด: กลับเป็นกลางวัน"
DayButton.TextColor3 = Color3.fromRGB(255, 255, 255)
DayButton.TextSize = 16
DayButton.Font = Enum.Font.SourceSansBold
DayButton.BackgroundColor3 = Color3.fromRGB(39, 174, 96) -- สีเขียวใบไม้

local DayCorner = Instance.new("UICorner")
DayCorner.CornerRadius = UDim.new(0, 8)
DayCorner.Parent = DayButton


-- [[ ระบบคำสั่งควบคุมการทำงาน (Logic Script) ]] --

-- คำสั่งปุ่มวงกลม: กดแล้วสลับเปิด-ปิดเมนูหลัก
ToggleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- คำสั่งปุ่มเช้ามืด: กดแล้วเปลี่ยนเวลาเป็น 05:30 น. (ตีห้าครึ่ง)
DawnButton.MouseButton1Click:Connect(function()
    game:GetService("Lighting").ClockTime = 5.5
end)

-- คำสั่งปุ่มกลางวัน: กดแล้วเปลี่ยนเวลาเป็น 12:00 น. (เที่ยงวัน)
DayButton.MouseButton1Click:Connect(function()
    game:GetService("Lighting").ClockTime = 12
end)

print("สคริปต์ระบบควบคุมเวลาทำงานสำเร็จ!")

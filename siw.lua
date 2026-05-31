local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer

-- [[ 1. รายชื่อ Executor ที่ไม่รองรับ (เพิ่มได้เรื่อยๆ) ]]
local UnsupportedExecutors = {
    "Solara",
}

-- [[ 2. รายชื่อผู้เล่นที่ถูกแบน / ระงับสิทธิ์ (เพิ่มชื่อหรือ ID ได้เรื่อยๆ ตามใจชอบ) ]]
local BlacklistedUsers = {
    "", -- ใส่ชื่อจริงในเกม (Username) ตัวอย่างตามที่คุณแจ้งมา
    -- "ชื่อคนอื่นที่อยากแบน", -- วิธีเพิ่มคนต่อไปในอนาคต ให้ใส่เครื่องหมายคอมม่า (,) ปิดท้ายด้วย
}

-- ฟังก์ชันเช็คชื่อ Executor ปัจจุบัน
local function getExecutorName()
    local executorFunc = identifyexecutor or getexecutorname or function() return "Unknown" end
    return executorFunc()
end

local currentExecutor = getExecutorName()
local isUnsupportedExecutor = false

-- วนลูปเช็ค Executor
for _, name in ipairs(UnsupportedExecutors) do
    if string.find(string.lower(currentExecutor), string.lower(name)) then
        isUnsupportedExecutor = true
        break
    end
end

-- เช็คด่านแรก: หากเจอ Executor ที่ไม่รองรับ
if isUnsupportedExecutor then
    local bindable = Instance.new("BindableFunction")
    bindable.OnInvoke = function(buttonPressed)
        if buttonPressed == "Check Executor Support Here" then
            local setclipboard = setclipboard or toclipboard or function() end
            setclipboard("https://discord.gg/cDnUR7mSnw")
            
            StarterGui:SetCore("SendNotification", {
                Title = "Vereus X Notice",
                Text = "Copy Link Successful",
                Duration = 5
            })
        end
    end

    StarterGui:SetCore("SendNotification", {
        Title = "Sorry " .. LocalPlayer.Name,
        Text = "Executor isn't supported.",
        Duration = 5,
        Button1 = "Check Executor Support Here",
        Callback = bindable
    })
    return -- หยุดสคริปต์ทันที ไม่เปิด Rayfield
end

-- =================================================================
-- [[ 3. ถ้ารันผ่านด่านแรก จะเข้าสู่ระบบโหลด Rayfield เพื่อตรวจสอบตามปกติ ]]
-- =================================================================
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window1 = Rayfield:CreateWindow({
    Name = "Executor Support System Detect",
    LoadingTitle = "Username and executor verification system...",
    LoadingSubtitle = "by tiktok : siw_x1",
    ConfigurationSaving = { Enabled = false }
})

local Tab1 = Window1:CreateTab("System Info", 4483345998)
Tab1:CreateLabel("Username : " .. LocalPlayer.Name)
Tab1:CreateLabel("Executor : " .. currentExecutor)
local LoadingLabel = Tab1:CreateLabel("Loading System...")

-- แอนิเมชันจุดขยับ (...) ตรง Loading ระหว่างตรวจสอบ
task.spawn(function()
    while LoadingLabel do
        for i = 1, 3 do
            if not LoadingLabel then break end
            LoadingLabel:Set("Loading System" .. string.rep(".", i))
            task.wait(0.5)
        end
    end
end)

-- หน้าต่าง Rayfield ค้างไว้แสดงการตรวจสอบเป็นเวลา 2 วินาที
task.wait(2)
Rayfield:Destroy() -- ลบหน้าต่างตรวจสอบออกตามสคริปต์เดิม
task.wait(0.5)

-- =================================================================
-- [[ 4. ด่านตรวจสอบรายชื่อผู้เล่น (Blacklist เช็คหลังจาก Rayfield ตรวจเสร็จ) ]]
-- =================================================================
local isBlacklisted = false

-- วนลูปเช็คว่าชื่อผู้เล่นตรงกับบัญชีดำหรือไม่
for _, user in ipairs(BlacklistedUsers) do
    -- เช็คได้ทั้งจาก ชื่อในเกม (Name) หรือ เช็คจาก UserID (พิมพ์เป็นข้อความในลิสต์ด้านบนได้เช่นกัน)
    if string.lower(LocalPlayer.Name) == string.lower(tostring(user)) or tostring(LocalPlayer.UserId) == tostring(user) then
        isBlacklisted = true
        break
    end
end

-- หากพบว่าเป็นผู้ใช้ที่ถูกแบน (เช่น sunny_roblox2555)
if isBlacklisted then
    -- ส่ง Notification แจ้งเตือนของระบบ Roblox ทันที
    StarterGui:SetCore("SendNotification", {
        Title = "System Notice",
        Text = "Sorry, but your account has been suspended from using the script.",
        Duration = 5 -- เวลาการแสดงผลและจางหายปล่อยให้เป็นไปตามระบบมาตรฐานของ Roblox
    })
    
    return -- บล็อกการทำงานที่เหลือทั้งหมดทันที! โค้ดเมนูหลักด้านล่างจะไม่ทำงาน
end

-- =============================================
-- [[ ต่อจากนี้คือโค้ดเมนูหลักของมึง สามารถวางต่อได้เลย ]] --
-- =============================================
-- (ผู้เล่นปกติที่ไม่โดนแบน และไม่ได้ใช้ Xeno เท่านั้น ถึงจะผ่านมาถึงจุดนี้ได้)

-- [[ LOADING SCREEN - TEXT & SOUND ANIMATION ]] --
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")

-- ลบของเก่ากันบั๊ก
local oldGui = Player:WaitForChild("PlayerGui"):FindFirstChild("VerousLoading")
if oldGui then oldGui:Destroy() end

local LoadingGui = Instance.new("ScreenGui")
LoadingGui.Name = "VerousLoading"
LoadingGui.Parent = Player.PlayerGui
LoadingGui.IgnoreGuiInset = true

local MainFrame = Instance.new("Frame")
MainFrame.Parent = LoadingGui
MainFrame.BackgroundTransparency = 1 -- ไม่มีพื้นหลังดำ
MainFrame.Size = UDim2.new(1, 0, 1, 0)

-- [[ 1. สร้างข้อความ Vereus X แทนรูปภาพ ]]
local TextLabel = Instance.new("TextLabel")
TextLabel.Name = "LogoText"
TextLabel.Parent = MainFrame
TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
TextLabel.BackgroundTransparency = 1
TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0) -- อยู่ตรงกลางจอถาวร
TextLabel.Size = UDim2.new(0, 500, 0, 100) -- ขนาดกรอบข้อความ

-- ปรับแต่งข้อความ
TextLabel.Text = "Vereus X"
TextLabel.Font = Enum.Font.FredokaOne -- ใช้ฟอนต์ Fredoka One ตามสั่ง
TextLabel.TextSize = 65 -- ขนาดข้อความใหญ่กำลังสวย (ปรับเพิ่ม/ลดได้ตรงนี้)
TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255) -- ข้อความสีขาว
TextLabel.TextTransparency = 0 -- เริ่มต้นให้เห็นชัดเจน

-- [[ 2. ระบบเล่นเสียงไอดี (เล่น 1 ครั้ง) ]]
local Sound = Instance.new("Sound")
Sound.SoundId = "rbxassetid://0"
Sound.Volume = 1 -- ความดังของเสียง (ปรับได้ตั้งแต่ 0 ถึง 10)
Sound.Parent = SoundService
Sound:Play()

-- ลบ Sound ทิ้งเมื่อเล่นจบ เพื่อไม่ให้ขยะรกในระบบ
Sound.Ended:Connect(function()
    Sound:Destroy()
end)

-- [[ STEP 1: ค้างข้อความไว้ตรงกลางจอ 1.5 วินาที พร้อมให้เสียงเล่น ]]
task.wait(1.5)

-- [[ STEP 2: ค่อยๆ จางหายไปตามสคริปต์เดิม ]]
local fadeInfo = TweenInfo.new(1, Enum.EasingStyle.Linear)
local fadeTween = TweenService:Create(TextLabel, fadeInfo, {TextTransparency = 1})
fadeTween:Play()
fadeTween.Completed:Wait() -- รอจนกว่าจะจางหายไปจนหมด

-- ลบ GUI ทิ้งเพื่อให้ Fluent ทำงานต่ออย่างสมบูรณ์
LoadingGui:Destroy()

-- =============================================
-- [[ ต่อจากนี้คือสคริปต์หลัก Fluent ของมึง ]] --
-- =============================================

-- ==========================================
-- [[ 1. VEROUS WAVE - INIT ]] --
-- ==========================================
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- [ Setup Click Sound ]
local SoundEnabled = false
local ClickSound = Instance.new("Sound", game:GetService("SoundService"))
ClickSound.SoundId = "rbxassetid://139658322785649"
ClickSound.Volume = 1

local function PlayClick()
if SoundEnabled then
ClickSound:Play()
end

end  

-- ==========================================
-- [[ 2. MAIN SCRIPT SETUP ]] --
-- ==========================================
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

task.wait(1)

local Window = Fluent:CreateWindow({
    Title = "Vereus X | 1.1.5",
    SubTitle = "by siw",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 520),
    Acrylic = false, 
    Theme = "Light",
    MinimizeKey = Enum.KeyCode.RightShift 
})

local Tabs = {
    Main = Window:AddTab({ Title = "Main", Icon = "plus-square" }),
    AutoFarm = Window:AddTab({ Title = "Auto Farm", Icon = "ticket" }),
	TestSystem = Window:AddTab({ Title = "Movement", Icon = "plus" }),
    Visuals = Window:AddTab({ Title = "Visuals", Icon = "image" }),
    Discord = Window:AddTab({ Title = "Credit & Fun", Icon = "share" }),
    Music = Window:AddTab({ Title = "Music", Icon = "music" }),
    Misc = Window:AddTab({ Title = "Misc", Icon = "plus-circle" }),
    Settings = Window:AddTab({ Title = "Settings", Icon = "settings" })
}

local Options = Fluent.Options
local Lighting = game:GetService("Lighting")
local RS = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local Terrain = workspace:FindFirstChildOfClass("Terrain")

-- [[ AUTO MEMORY CLEANER - ทำงานเองทุก 60 วินาที ]]
task.spawn(function()
    while task.wait(60) do
        pcall(function()
            for obj, _ in pairs(TicketESP_Table) do
                if not obj or not obj.Parent then
                    if TicketESP_Table[obj] and TicketESP_Table[obj].Line then
                        TicketESP_Table[obj].Line:Remove()
                    end
                    TicketESP_Table[obj] = nil
                end
            end
            for v, _ in pairs(OriginalPotatoData) do
                if not v or not v.Parent then OriginalPotatoData[v] = nil end
            end
            for v, _ in pairs(BackupStorage.OriginalData) do
                if not v or not v.Parent then BackupStorage.OriginalData[v] = nil end
            end
        end)
    end
end)

-- ==========================================
-- [[ 3. LOGIC & BACKGROUND FUNCTIONS ]] --
-- ==========================================

-- [ Logic: Sky System ]
local OriginalSkyData = {}

local function BackupMapSky()
    if #OriginalSkyData == 0 then
        for _, v in pairs(Lighting:GetChildren()) do
            if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("Clouds") or v:IsA("Skybox") then
                table.insert(OriginalSkyData, v:Clone())
            end
        end
    end
end

local function ChangeSky(skyID)
    -- ลบ Sky เดิมออกแบบรวดเร็ว
    for _, v in ipairs(Lighting:GetChildren()) do
        if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("Clouds") then
            v:Destroy()
        end
    end
    
    if skyID == "Original" then
        for _, v in ipairs(OriginalSkyData) do
            v:Clone().Parent = Lighting
        end
    else
        local NewSky = Instance.new("Sky") -- สร้างก่อนค่อยกำหนด Parent เพื่อ Performance
        NewSky.Name = "VerousSky"
        local id = "rbxassetid://" .. tostring(skyID)
        NewSky.SkyboxBk = id NewSky.SkyboxDn = id NewSky.SkyboxFt = id
        NewSky.SkyboxLf = id NewSky.SkyboxRt = id NewSky.SkyboxUp = id
        NewSky.SunAngularSize = 0
        NewSky.Parent = Lighting
    end
end

BackupMapSky()

-- [ Logic: Anti-AFK ]
local AntiAFKEnabled = false
local VirtualUser = game:GetService("VirtualUser")

Player.Idled:Connect(function()
    if AntiAFKEnabled then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end
end)

-- [ Logic: Downed Surf ]
local SurfEnabled = false
local SurfMaxSpeed = 100
local SurfAccel = 1.2
local CurrentSurfSpeed = 0

task.spawn(function()
    local root, char, isDowned
    RS.Heartbeat:Connect(function() -- ใช้ Heartbeat ประหยัดทรัพยากรกว่า RenderStepped
        if not SurfEnabled then return end
        char = Player.Character
        root = char and char:FindFirstChild("HumanoidRootPart")
        isDowned = Player:GetAttribute("Downed") or (char and char:GetAttribute("Downed"))
        
        if isDowned and root and UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
            CurrentSurfSpeed = math.min(CurrentSurfSpeed + SurfAccel, SurfMaxSpeed)
            local moveDir = Camera.CFrame.LookVector
            root.AssemblyLinearVelocity = Vector3.new(
                moveDir.X * CurrentSurfSpeed,
                root.AssemblyLinearVelocity.Y,
                moveDir.Z * CurrentSurfSpeed
            )
        else
            CurrentSurfSpeed = 0
        end
    end)
end)    

-- [ Logic: Edge Trimp ]
local EdgeActive = false
local EdgePower = 60
local VelocityMin = 1.0

local function CheckBouncePart(part)
    local keywords = {"bounce", "boost", "launch", "jump", "pad", "ramp", "platform"}
    local name = string.lower(part.Name)
    for _, w in pairs(keywords) do if name:find(w) then return true end end
    if part.Parent and (part.Parent:IsA("Model") or part.Parent:IsA("Folder")) then
        local pName = string.lower(part.Parent.Name)
        for _, w in pairs(keywords) do if pName:find(w) then return true end end
    end
    return false
end

task.spawn(function()
    RS.Stepped:Connect(function()
        if not EdgeActive then return end
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if root and hum and hum.Health > 0 then
            if root.AssemblyLinearVelocity.Y < -VelocityMin then
                local touching = root:GetTouchingParts()
                local isEdge, isBounce = false, false
                if #touching > 0 then
                    for _, pt in pairs(touching) do
                        if CheckBouncePart(pt) then isBounce = true break end
                    end
                    if not isBounce then isEdge = true end
                end
                if isEdge then
                    root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z) + Vector3.new(0, EdgePower, 0)
                end
            end
        end
    end)
end)

-- [ Logic: Auto Jump ]
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local Player = Players.LocalPlayer
local AutoJumpEnabled = true

RunService.Heartbeat:Connect(function()
    if not AutoJumpEnabled then return end
    
    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    -- ตรวจสอบเงื่อนไข: มี Humanoid และมีการกด Spacebar ค้างไว้
    if Humanoid and (UserInputService:IsKeyDown(Enum.KeyCode.Space) or Humanoid.Jump) then
        -- ตรวจสอบว่าตัวละครยืนอยู่บนพื้น (FloorMaterial ไม่ใช่ Air)
        if Humanoid.FloorMaterial ~= Enum.Material.Air then
            -- สั่งให้กระโดดทันที
            Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- [ Logic: Auto Bounce - Smooth & Safe Version ]
local BounceEnabled = false
local BouncePower = 60

task.spawn(function()
    while task.wait() do
        if BounceEnabled then
            pcall(function()
                local Character = Player.Character
                local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
                local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
                
                if RootPart and Humanoid and Humanoid.Health > 0 then
                    -- ยิงลำแสงเช็คพื้นใต้เท้าในระยะ 4 studs
                    local raycastParams = RaycastParams.new()
                    raycastParams.FilterDescendantsInstances = {Character}
                    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
                    
                    local ray = workspace:Raycast(RootPart.Position, Vector3.new(0, -4, 0), raycastParams)
                    
                    -- ถ้า "ใกล้จะถึงพื้น" หรือ "แตะพื้นแล้ว" ให้เด้งทันที
                    if ray or Humanoid.FloorMaterial ~= Enum.Material.Air then
                        
                        -- 1. ดีดตัวออกจากพื้นทันที (ป้องกันการติด/ทะลุ)
                        RootPart.CFrame = RootPart.CFrame * CFrame.new(0, 1.5, 0)
                        
                        -- 2. ใส่แรงเด้ง (ใช้ AssemblyLinearVelocity เพื่อความนิ่ง)
                        -- ล้างแรงเก่าแนวตั้งออกก่อนแล้วใส่แรงใหม่เข้าไป
                        RootPart.AssemblyLinearVelocity = Vector3.new(RootPart.AssemblyLinearVelocity.X, BouncePower, RootPart.AssemblyLinearVelocity.Z)
                        
                        -- 3. เล่น Animation กระโดดปลอม (Force Jump State)
                        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                        
                        -- 4. ล็อคท่าลอยตัวไว้ 1 วินาที ให้เหมือนกระโดดค้าง
                        task.spawn(function()
                            local stopTime = tick() + 1
                            while tick() < stopTime and BounceEnabled do
                                Humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
                                task.wait()
                            end
                        end)
                        
                        -- คูลดาวน์สั้นๆ ป้องกันการเด้งรัวจนตัวสั่น
                        task.wait(0.1)
                    end
                end
            end)
        end
    end
end)

-- [ Logic: Mobile Click GUI ]
local ActiveMobileGUIs = {}
local function CreateMobileGUI(name, callback)
    if ActiveMobileGUIs[name] then
        ActiveMobileGUIs[name]:Destroy()
        ActiveMobileGUIs[name] = nil
        callback(false)
        return
    end

    local ScreenGui = Instance.new("ScreenGui", PlayerGui)
    ScreenGui.Name = name .. "MobileGUI"
    ActiveMobileGUIs[name] = ScreenGui

    local MainBtn = Instance.new("TextButton", ScreenGui)
    MainBtn.Size = UDim2.new(0, 115, 0, 45)
    MainBtn.Position = UDim2.new(0.5, -57, 0.5, -22)
    MainBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    MainBtn.BackgroundTransparency = 0.3
    MainBtn.Text = name
    MainBtn.TextColor3 = Color3.new(1, 1, 1)
    MainBtn.Font = Enum.Font.SourceSansBold
    MainBtn.TextSize = 13
    MainBtn.AutoButtonColor = false

    local Stroke = Instance.new("UIStroke", MainBtn)
    Stroke.Thickness = 2
    Stroke.Color = Color3.fromRGB(255, 0, 0)

    local state = false
    MainBtn.MouseButton1Click:Connect(function()
        PlayClick() 
        state = not state
        callback(state)
        Stroke.Color = state and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    end)

    local dragging, dragInput, dragStart, startPos
    MainBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true dragStart = input.Position startPos = MainBtn.Position
        end
    end)
    MainBtn.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            MainBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)
end

-- [ Logic: Custom Map ]
local CurrentMapModel = nil
local MapPosCoords = {X = 0, Y = 0, Z = 0}

local function UpdateMap()
    if CurrentMapModel then
        if CurrentMapModel:IsA("Model") then
            CurrentMapModel:MoveTo(Vector3.new(MapPosCoords.X, MapPosCoords.Y, MapPosCoords.Z))
        elseif CurrentMapModel:IsA("BasePart") then
            CurrentMapModel.Position = Vector3.new(MapPosCoords.X, MapPosCoords.Y, MapPosCoords.Z)
        end
    end
end

-- ==========================================
-- [[ 4. UI SECTIONS - MAIN TAB ]] --
-- ==========================================

local DownedSurfToggle, EdgeToggle, AutoJumpToggle, BounceToggle, AutoFarmToggle
local InvisWallToggleState = false
local InvisibleWallsCache = {}

local function HandleInvisibleWalls(state)
    pcall(function()
        if state then
            InvisibleWallsCache = {}
            for _, v in ipairs(workspace:GetDescendants()) do
                local isWallFolder = (v.Name == "InvisParts" or v.Name == "InvisibleWalls" or v.Name == "Invis")
                local isWallPart = (v:IsA("BasePart") and v.Transparency == 1 and v.CanCollide == true and (v.Name == "Wall" or v.Name == "InvisibleWall" or v.Name == "Clip"))
                
                if isWallFolder then 
                    for _, child in ipairs(v:GetChildren()) do 
                        if child:IsA("BasePart") and child.CanCollide then 
                            table.insert(InvisibleWallsCache, child)
                            child.CanCollide = false
                        end 
                    end
                elseif isWallPart then 
                    if v.Name ~= "Baseplate" and v.Size.Y > 1 then 
                        table.insert(InvisibleWallsCache, v)
                        v.CanCollide = false
                    end 
                end
            end
            Fluent:Notify({ Title = "Verous Wave", Content = "Invisible walls removed!", Duration = 3 })
        else
            for _, part in ipairs(InvisibleWallsCache) do
                if part and part.Parent then
                    part.CanCollide = true
                end
            end
            InvisibleWallsCache = {}
            Fluent:Notify({ Title = "Verous Wave", Content = "Invisible walls restored!", Duration = 3 })
        end
    end)
end

Tabs.Main:AddSection("Toggles & Sliders")

BounceToggle = Tabs.Main:AddToggle("AutoBounce", {Title = "Auto Bounce", Default = false})
BounceToggle:OnChanged(function(Value) PlayClick() BounceEnabled = Value end)

DownedSurfToggle = Tabs.Main:AddToggle("DownedSurf", {Title = "Downed Surf", Default = false})
DownedSurfToggle:OnChanged(function(Value) PlayClick() SurfEnabled = Value end)

EdgeToggle = Tabs.Main:AddToggle("EdgeBoost", {Title = "Easy Edge Trimp", Default = false})
EdgeToggle:OnChanged(function(Value) PlayClick() EdgeActive = Value end)

AutoJumpToggle = Tabs.Main:AddToggle("AutoJump", {Title = "Auto Jump [hold spacebar]", Default = false})
AutoJumpToggle:OnChanged(function(Value) PlayClick() AutoJumpEnabled = Value end)

-- [ Logic: INF JUMP ]
local InfJumpEnabled = false
local heightAdjustment = 0.8 

UIS.JumpRequest:Connect(function()
    if not InfJumpEnabled then return end
    
    local character = Player.Character
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if rootPart and humanoid then
        local power = humanoid.UseJumpPower and humanoid.JumpPower or math.sqrt(2 * workspace.Gravity * humanoid.JumpHeight)
        
        if power <= 0 then
            power = game.StarterPlayer.CharacterJumpPower
        end

        local finalPower = power * heightAdjustment

        rootPart.AssemblyLinearVelocity = Vector3.new(
            rootPart.AssemblyLinearVelocity.X, 
            finalPower, 
            rootPart.AssemblyLinearVelocity.Z
        )
        
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

local InvisToggleMain = Tabs.Main:AddToggle("RemoveInvisWall", {Title = "Remove Invisible Wall", Default = InvisWallToggleState})
InvisToggleMain:OnChanged(function(Value)
    PlayClick()
    InvisWallToggleState = Value
    HandleInvisibleWalls(Value)
end)

-- [ UI: INF JUMP Toggle ]
local InfJumpToggle = Tabs.Main:AddToggle("InfJump", {Title = "INF JUMP", Default = false})
InfJumpToggle:OnChanged(function(Value)
    PlayClick()
    InfJumpEnabled = Value
end)

Tabs.Main:AddSlider("BounceSlider", {Title = "Bounce Power", Default = 80, Min = 10, Max = 1000, Rounding = 1, Callback = function(v) PlayClick() BouncePower = v end})

Tabs.Main:AddSlider("EdgePowerSlider", {Title = "Edge Boost Power", Default = 100, Min = 10, Max = 1000, Rounding = 1, Callback = function(v) PlayClick() EdgePower = v end})

Tabs.Main:AddSlider("SurfSpeedSlider", {Title = "Surf Max Speed", Default = 150, Min = 10, Max = 1000, Rounding = 1, Callback = function(v) PlayClick() SurfMaxSpeed = v end})

Tabs.Main:AddSection("Actions (One-Time Use)")

Tabs.Main:AddButton({
    Title = "Cactus Hitbox",
    Callback = function()
        PlayClick()
        pcall(function()
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj.Name:find("Cactus") then
                    local existing = obj:FindFirstChild("VerousCactusHitbox")
                    if existing then existing:Destroy() end
                    local cf, sz
                    if obj:IsA("Model") then cf, sz = obj:GetBoundingBox()
                    elseif obj:IsA("BasePart") then cf, sz = obj.CFrame, obj.Size end
                    if cf then
                        local hitbox = Instance.new("Part")
                        hitbox.Name = "VerousCactusHitbox"
                        hitbox.Size = Vector3.new(sz.X + 0.5, 0.5, sz.Z + 0.5) 
                        hitbox.CFrame = cf * CFrame.new(0, (sz.Y / 2), 0) 
                        hitbox.Transparency = 1 hitbox.Anchored = true hitbox.CanCollide = true hitbox.Parent = obj
                    end
                end
            end
        end)
    end
})

Tabs.Main:AddSection("Keybinds")
Tabs.Main:AddKeybind("EdgeKeybind", {Title = "Edge Trimp Keybind", Mode = "Toggle", Default = "U", Callback = function(Value) PlayClick() EdgeToggle:SetValue(Value) end})
Tabs.Main:AddKeybind("AutoJumpBind", {Title = "Auto Jump Keybind", Mode = "Toggle", Default = "V", Callback = function(v) PlayClick() AutoJumpToggle:SetValue(v) end})
Tabs.Main:AddKeybind("BounceBind", {Title = "Auto Bounce Keybind", Mode = "Toggle", Default = "B", Callback = function(v) PlayClick() BounceToggle:SetValue(v) end})

Tabs.Main:AddSection("Custom Map")

Tabs.Main:AddInput("MapIDLoader", {
    Title = "Custom Map ID",
    Default = "",
    Numeric = true,
    Finished = true,
    Callback = function(Value)
        PlayClick()
        if Value and Value ~= "" then
            pcall(function()
                if CurrentMapModel then CurrentMapModel:Destroy() end
                local objects = game:GetObjects("rbxassetid://" .. Value)
                if #objects > 0 then
                    CurrentMapModel = objects[1]
                    CurrentMapModel.Parent = workspace
                    CurrentMapModel:MakeJoints()
                    UpdateMap()
                    Fluent:Notify({ Title = "Verous Wave", Content = "Map Loaded!", Duration = 3 })
                end
            end)
        end
    end
})

Tabs.Main:AddSlider("MapX", { Title = "Position X", Default = 0, Min = -5000, Max = 5000, Rounding = 0, Callback = function(v) PlayClick() MapPosCoords.X = v UpdateMap() end})
Tabs.Main:AddSlider("MapY", { Title = "Position Y", Default = 0, Min = -1000, Max = 5000, Rounding = 0, Callback = function(v) PlayClick() MapPosCoords.Y = v UpdateMap() end})
Tabs.Main:AddSlider("MapZ", { Title = "Position Z", Default = 0, Min = -5000, Max = 5000, Rounding = 0, Callback = function(v) PlayClick() MapPosCoords.Z = v UpdateMap() end})

Tabs.Main:AddButton({
    Title = "Remove Custom Map",
    Callback = function()
        PlayClick()
        if CurrentMapModel then CurrentMapModel:Destroy() CurrentMapModel = nil end
    end
})

Tabs.Main:AddButton({
    Title = "Teleport To Custom Map",
    Callback = function()
        PlayClick()
        local Character = Player.Character
        local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        if RootPart then
            if CurrentMapModel then
                RootPart.CFrame = CFrame.new(MapPosCoords.X, MapPosCoords.Y + 500, MapPosCoords.Z)
                Fluent:Notify({ Title = "Verous Wave", Content = "Teleported 500 studs above map", Duration = 3 })
            else
                Fluent:Notify({ Title = "Verous Wave", Content = "Please load a map first!", Duration = 3 })
            end
        end
    end
})

Tabs.Main:AddSection("System Information")

Tabs.Main:AddParagraph({
    Title = "Mobile System Info",
    Content = "Configure the system in the Main category."
})

Tabs.Main:AddSection("Mobile Click GUI")
Tabs.Main:AddButton({Title = "Downed Surf GUI", Callback = function() PlayClick() CreateMobileGUI("Downed Surf", function(v) SurfEnabled = v end) end})
Tabs.Main:AddButton({Title = "Edge Trimp GUI", Callback = function() PlayClick() CreateMobileGUI("Edge Trimp", function(v) EdgeActive = v end) end})
Tabs.Main:AddButton({Title = "Auto Jump GUI", Callback = function() PlayClick() CreateMobileGUI("Auto Jump", function(v) AutoJumpEnabled = v end) end})
Tabs.Main:AddButton({Title = "Auto Bounce GUI", Callback = function() PlayClick() CreateMobileGUI("Auto Bounce", function(v) BounceEnabled = v end) end})

-- ==========================================
-- [[ 5.5 MISC TAB ]] --
-- ==========================================
Tabs.Misc:AddSection("Miscellaneous Tools")

Tabs.Misc:AddButton({
    Title = "Lagswitch [BETA]", -- เปลี่ยนชื่อตรงนี้
    Description = "by siw & g7lvin [maybe have problem but you can use😁]", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Vereus X", 
            Content = "Running Lagswitch [BETA]...", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet("https://raw.githubusercontent.com/adiwpiasopddwa78fasd7as6d1v6a48wa7vsadv/Lagswitch-BETA-/refs/heads/main/main.lua"))()
    end
})

Tabs.Misc:AddButton({
    Title = "Water Dash", -- เปลี่ยนชื่อตรงนี้
    Description = "by siw", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Vereus X", 
            Content = "Running Water Dash...", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet("https://raw.githubusercontent.com/adiwpiasopddwa78fasd7as6d1v6a48wa7vsadv/Water-Map/refs/heads/main/main.lua"))()
    end
})

Tabs.Misc:AddButton({
    Title = "Baseplate Map", -- เปลี่ยนชื่อตรงนี้
    Description = "by siw", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Vereus X", 
            Content = "Running Baseplate Map...", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet("https://raw.githubusercontent.com/adiwpiasopddwa78fasd7as6d1v6a48wa7vsadv/Baseplate-Map/refs/heads/main/main.lua"))()
    end
})

Tabs.Misc:AddButton({
    Title = "TAS Script", -- เปลี่ยนชื่อตรงนี้
    Description = "by siw", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Vereus X", 
            Content = "Running TAS Script...", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet("https://raw.githubusercontent.com/adiwpiasopddwa78fasd7as6d1v6a48wa7vsadv/TAS-Script/refs/heads/main/main.lua"))()
    end
})

Tabs.Misc:AddButton({
    Title = "Freecam [SHIFT+P]", -- เปลี่ยนชื่อตรงนี้
    Description = "by siw", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Vereus X", 
            Content = "Running Freecam [SHIFT+P]...", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet("https://pastebin.com/raw/GX6MytJm"))()
    end
})

Tabs.Misc:AddButton({
    Title = "Aimbot - ESP", -- เปลี่ยนชื่อตรงนี้
    Description = "by siw", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Vereus X", 
            Content = "Running Aimbot - ESP...", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Sun067/ESP-Aimbot-by-siw/refs/heads/main/main.lua'))()
    end
})

Tabs.Misc:AddButton({
    Title = "Pshade Ultimate", -- เปลี่ยนชื่อตรงนี้
    Description = "by YT : @Im_Patrick", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Vereus X", 
            Content = "Running Pshade Ultimate...", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-PShade-Ultimate-not-made-by-me-138315'))()
    end
})

Tabs.Misc:AddButton({
    Title = "Siw Core", -- เปลี่ยนชื่อตรงนี้
    Description = "by siw", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Vereus X", 
            Content = "Running Siw Core..", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet('https://raw.githubusercontent.com/adiwpiasopddwa78fasd7as6d1v6a48wa7vsadv/Siw-Core/refs/heads/main/siw.lua'))()
    end
}) 

Tabs.Misc:AddButton({
    Title = "Avatar Changer", -- เปลี่ยนชื่อตรงนี้
    Description = "by byted", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Vereus X", 
            Content = "Running Avatar Changer..", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet('https://raw.githubusercontent.com/darkdexv2/universalavatarchanger/main/avatarchanger'))()
    end
})

Tabs.Misc:AddButton({
    Title = "Shader Evade", -- เปลี่ยนชื่อตรงนี้
    Description = "by movement ware", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Vereus X", 
            Content = "Running Shader Evade..", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet('https://raw.githubusercontent.com/adiwpiasopddwa78fasd7as6d1v6a48wa7vsadv/test/refs/heads/main/main.lua'))()
    end
})

Tabs.Misc:AddButton({
    Title = "Infinite Yield", -- เปลี่ยนชื่อตรงนี้
    Description = "by  Edge, Moon and Toon", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Vereus X", 
            Content = "Running Infinite Yield...", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end
})

-- ==========================================
-- [[ 5. VISUALS ]] 
-- ==========================================
local Lighting = game:GetService("Lighting")

-- ตารางสำรองข้อมูลที่ถูกแยกออกมาเพื่อความปลอดภัย
local BackupStorage = {
    OriginalData = {},
    IsActive = false
}

local function ApplyEnhancedVisuals(bool)
    -- ป้องกันการรันซ้อนกัน
    if bool == BackupStorage.IsActive then return end
    BackupStorage.IsActive = bool

    if bool then
        -- [ ส่วนการเก็บค่า ]
        for _, v in pairs(workspace:GetDescendants()) do
            -- เช็คว่าเป็นตัวละครหรือไม่ (เพื่อไม่ให้ไปยุ่งกับโมเดลผู้เล่น)
            local isPlayerCharacter = false
            for _, player in pairs(game.Players:GetPlayers()) do
                if player.Character and v:IsDescendantOf(player.Character) then
                    isPlayerCharacter = true
                    break
                end
            end

            if not isPlayerCharacter then
                if v:IsA("BasePart") then
                    -- Backup ข้อมูลเดิมไว้ในตาราง (เฉพาะตอนเปิดครั้งแรก)
                    if not BackupStorage.OriginalData[v] then
                        BackupStorage.OriginalData[v] = {
                            Col = v.Color,
                            Tra = v.Transparency
                        }
                    end
                    
                    -- ตรงนี้คุณสามารถใส่คำสั่งเปลี่ยนค่าอื่นๆ ที่ต้องการในอนาคตได้
                    -- ปัจจุบันถูกลบออกตามคำขอเพื่อให้ระบบคงค่าเดิมไว้
                end
            end
        end -- ปิด loop workspace
    else
        -- [ ส่วนการคืนค่าที่ปลอดภัย (Safe Restore) ]
        for part, data in pairs(BackupStorage.OriginalData) do
            task.spawn(function() 
                pcall(function()
                    if part and part.Parent then
                        part.Color = data.Col
                        part.Transparency = data.Tra
                    end
                end)
            end)
        end

        -- ล้างข้อมูลเพื่อความสะอาดของระบบและป้องกัน Memory Leak
        table.clear(BackupStorage.OriginalData)
        BackupStorage.OriginalData = {}
    end
end

-- วิธีใช้งาน: เรียกใช้ฟังก์ชัน RestoreOriginalSettings() เมื่อปิด Toggle

-- [ UI: Visuals Tab - Character Modifications ]
Tabs.Visuals:AddSection("Character Modifications")

local ModStates = {
    Headless = false,
    Korblox = false
}

local K_MESH_ID = 101851696
local K_OVERLAY_ID = 101851254
local K_COLOR = Color3.fromRGB(38, 65, 68)

local function ApplyHeadless(char)
    if not char then return end
    local head = char:WaitForChild("Head", 5)
    if head then
        task.spawn(function()
            while ModStates.Headless and char and char.Parent and head.Parent do
                head.Transparency = 1
                for _, v in pairs(head:GetChildren()) do
                    if v:IsA("Decal") or v:IsA("Texture") then
                        v.Transparency = 1
                    end
                end
                task.wait(0.5)
            end
        end)
    end
end

local function ApplyKorblox(char)
    if not char then return end
    task.spawn(function()
        while ModStates.Korblox and char and char.Parent do
            local rLeg = char:FindFirstChild("Right Leg")
            if rLeg then
                local rLegMesh = char:FindFirstChild("KorbloxMesh")
                if not rLegMesh then
                    rLegMesh = Instance.new("CharacterMesh")
                    rLegMesh.Name = "KorbloxMesh"
                    rLegMesh.BodyPart = Enum.BodyPart.RightLeg
                    rLegMesh.MeshId = K_MESH_ID
                    rLegMesh.BaseTextureId = 0
                    rLegMesh.OverlayTextureId = K_OVERLAY_ID
                    rLegMesh.Parent = char
                else
                    rLegMesh.MeshId = K_MESH_ID
                end

                for _, v in ipairs(rLeg:GetChildren()) do
                    if v:IsA("SpecialMesh") then v:Destroy() end
                end

                if rLeg.Color ~= K_COLOR then rLeg.Color = K_COLOR end
                if rLeg.Transparency ~= 0 then rLeg.Transparency = 0 end
                if rLeg.Material ~= Enum.Material.Plastic then rLeg.Material = Enum.Material.Plastic end
            end
            task.wait(0.2)
        end
    end)
end

Player.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if ModStates.Headless then ApplyHeadless(char) end
    if ModStates.Korblox then ApplyKorblox(char) end
end)

Tabs.Visuals:AddButton({
    Title = "Headless",
    Description = "Remove Head [support classic head only]",
    Callback = function()
        PlayClick()
        ModStates.Headless = true
        ApplyHeadless(Player.Character)
        Fluent:Notify({ Title = "Verous Wave", Content = "Headless Applied!", Duration = 3 })
    end
})

Tabs.Visuals:AddButton({
    Title = "Korblox",
    Description = "korblox right leg [no support r15]",
    Callback = function()
        PlayClick()
        ModStates.Korblox = true
        ApplyKorblox(Player.Character)
        Fluent:Notify({ Title = "Verous Wave", Content = "Korblox Applied!", Duration = 3 })
    end
})

Tabs.Visuals:AddButton({
    Title = "Reset Character",
    Description = "Repair Avatar",
    Callback = function()
        PlayClick()
        ModStates.Headless = false
        ModStates.Korblox = false
        
        local char = Player.Character
        if char then
            local kMesh = char:FindFirstChild("KorbloxMesh")
            if kMesh then kMesh:Destroy() end
            
            local head = char:FindFirstChild("Head")
            if head then
                head.Transparency = 0
                for _, v in pairs(head:GetChildren()) do
                    if v:IsA("Decal") or v:IsA("Texture") then v.Transparency = 0 end
                end
            end
        end
        Fluent:Notify({ Title = "Verous Wave", Content = "Character Modifications Reset!", Duration = 3 })
    end
})

-- [ UI: Visuals Tab - Skybox Settings ]
Tabs.Visuals:AddSection("Skybox Settings")

Tabs.Visuals:AddDropdown("SelectSkybox", {
    Title = "Select Skybox",
    Description = "Choose a theme for the sky",
    Values = {"Original", "Purple Nebula", "Night Sky", "Sunset", "Blue Sky", "Galaxy"},
    Default = "Original",
    Callback = function(Value)
        PlayClick()
        if Value == "Original" then ChangeSky("Original")
        elseif Value == "Purple Nebula" then ChangeSky(159454299)
        elseif Value == "Night Sky" then ChangeSky(12064107)
        elseif Value == "Sunset" then ChangeSky(600886096)
        elseif Value == "Blue Sky" then ChangeSky(153695415)
        elseif Value == "Galaxy" then ChangeSky(159454271) end
    end
})

Tabs.Visuals:AddButton({
    Title = "Reset Sky",
    Description = "Restore map's default sky",
    Callback = function()
        PlayClick()
        ChangeSky("Original")
        Fluent:Notify({ Title = "Sky Changer", Content = "Restored original sky", Duration = 3 })
    end
})

local CustomSkyConnection
Tabs.Visuals:AddInput("CustomSkyboxID", {
    Title = "Custom Skybox ID",
    Default = "",
    Numeric = true,
    Finished = true,
    Callback = function(Value)
        PlayClick()
        if Value and Value ~= "" then
            pcall(function()
                local textureID = "rbxassetid://" .. Value
                local oldSky = workspace:FindFirstChild("CustomSkybox")
                if oldSky then oldSky:Destroy() end
                local skyBall = Instance.new("Part")
                skyBall.Name = "CustomSkybox"
                skyBall.Size = Vector3.new(1000, 1000, 1000) 
                skyBall.Shape = Enum.PartType.Ball
                skyBall.Transparency = 0
                skyBall.CanCollide = false
                skyBall.CanQuery = false
                skyBall.CastShadow = false
                skyBall.Anchored = true
                skyBall.Parent = workspace

                local mesh = Instance.new("SpecialMesh")
                mesh.MeshType = Enum.MeshType.Sphere
                mesh.Scale = Vector3.new(-1000, -1000, -1000) 
                mesh.TextureId = textureID
                mesh.Parent = skyBall

                if CustomSkyConnection then CustomSkyConnection:Disconnect() end
                CustomSkyConnection = RS.RenderStepped:Connect(function()
                    if skyBall then
                        skyBall.CFrame = CFrame.new(Camera.CFrame.Position)
                    end
                end)

                Lighting.FogEnd = 100000
                if Lighting:FindFirstChildOfClass("Atmosphere") then
                    Lighting:FindFirstChildOfClass("Atmosphere").Parent = nil
                end

                print("Custom Sky: ENABLED")
                Fluent:Notify({ Title = "Verous Wave", Content = "Custom Skybox Loaded!", Duration = 3 })
            end)
        end
    end
})

Tabs.Visuals:AddButton({
    Title = "Reset Custom Skybox",
    Callback = function()
        PlayClick()
        pcall(function()
            local skyBall1 = workspace:FindFirstChild("AlyaPersonalSky")
            if skyBall1 then skyBall1:Destroy() end
            local skyBall2 = workspace:FindFirstChild("CustomSkybox")
            if skyBall2 then skyBall2:Destroy() end

            Lighting.FogEnd = 10000
            Lighting.FogStart = 0

            if not Lighting:FindFirstChildOfClass("Atmosphere") then
                local newAtmosphere = Instance.new("Atmosphere")
                newAtmosphere.Parent = Lighting
            end
            
            if CustomSkyConnection then CustomSkyConnection:Disconnect() end

            print("Custom Skybox: DISABLED")
            Fluent:Notify({ Title = "Verous Wave", Content = "Custom Skybox Disabled!", Duration = 3 })
        end)
    end
})

Tabs.Visuals:AddSection("Visual Bypasses")

local AntiAFKToggle = Tabs.Visuals:AddToggle("AntiAFK", {Title = "Anti-AFK", Default = false})
AntiAFKToggle:OnChanged(function(v) PlayClick() AntiAFKEnabled = v end)

local OriginalLighting_FB = {}
local FullBrightConnection = nil

local FullBrightToggle = Tabs.Visuals:AddToggle("FullBright", {Title = "Full Bright", Default = false})
FullBrightToggle:OnChanged(function(Value)
    PlayClick()
    if Value then
        OriginalLighting_FB.Ambient = Lighting.Ambient
        OriginalLighting_FB.OutdoorAmbient = Lighting.OutdoorAmbient
        OriginalLighting_FB.Brightness = Lighting.Brightness
        OriginalLighting_FB.ClockTime = Lighting.ClockTime
        OriginalLighting_FB.FogEnd = Lighting.FogEnd
        OriginalLighting_FB.GlobalShadows = Lighting.GlobalShadows
        
        local function ForceBright()
            Lighting.Ambient = Color3.fromRGB(255, 255, 255)
            Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.FogEnd = 100000
            Lighting.GlobalShadows = false
        end
        
        ForceBright()
        if FullBrightConnection then FullBrightConnection:Disconnect() end
        FullBrightConnection = Lighting.Changed:Connect(ForceBright)
    else
        if FullBrightConnection then FullBrightConnection:Disconnect() FullBrightConnection = nil end
        if OriginalLighting_FB.Ambient then
            Lighting.Ambient = OriginalLighting_FB.Ambient
            Lighting.OutdoorAmbient = OriginalLighting_FB.OutdoorAmbient
            Lighting.Brightness = OriginalLighting_FB.Brightness
            Lighting.ClockTime = OriginalLighting_FB.ClockTime
            Lighting.FogEnd = OriginalLighting_FB.FogEnd
            Lighting.GlobalShadows = OriginalLighting_FB.GlobalShadows
        end
    end
end)


local OriginalPotatoData, OriginalLightingEffects = {}, {}
local PotatoToggle = Tabs.Visuals:AddToggle("PotatoGraphics", {Title = "Potato Graphics (FPS Boost)", Default = false})
PotatoToggle:OnChanged(function(Value)
    if Value then
        -- บังคับลดระดับกราฟิกของ Engine
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
        -- ปิด PostEffects (Bloom, Blur, etc.)
        for _, v in ipairs(Lighting:GetChildren()) do 
            if v:IsA("PostEffect") then 
                OriginalLightingEffects[v] = v.Enabled 
                v.Enabled = false 
            end 
        end
        -- จัดการ Material และเงา
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and not v:IsDescendantOf(Player.Character) then
                OriginalPotatoData[v] = {Mat = v.Material, Shadow = v.CastShadow}
                v.Material = Enum.Material.SmoothPlastic
                v.CastShadow = false
            elseif v:IsA("Decal") or v:IsA("Texture") then
                OriginalPotatoData[v] = {Tra = v.Transparency}
                v.Transparency = 1
            end
        end
    else
        -- คืนค่าเดิม
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end)
        for v, data in pairs(OriginalPotatoData) do
            if v and v.Parent then
                if v:IsA("BasePart") then v.Material, v.CastShadow = data.Mat, data.Shadow
                elseif v:IsA("Decal") or v:IsA("Texture") then v.Transparency = data.Tra end
            end
        end
        OriginalPotatoData = {}
    end
end)    

-- ==========================================
-- [[ 6. JOIN DISCORD & CREDIT ]] --
-- ==========================================
Tabs.Discord:AddButton({
    Title = "Join Discord",
    Description = "Copy Discord Link to Clipboard",
    Callback = function()
        PlayClick()
        setclipboard("https://discord.gg/3z62fM6wGE")
        Fluent:Notify({ Title = "Verous Wave", Content = "Discord link copied!", Duration = 5 })
    end
})

Tabs.Discord:AddParagraph({ Title = "Owner : siw | More Script : godmomo & g7lvin & gore", Content = "Thanks for using Verous Wave😎" })
Tabs.Discord:AddParagraph({ Title = "Script was created by people from Thailand.", Content = "🇹🇭" })

-- [ STOP ALL SCRIPT BUTTON ]
Tabs.Discord:AddButton({
    Title = "Stop All Script",
    Description = "Stop Script And Restore Game To Normal",
    Callback = function()
        PlayClick()
        pcall(function()
            if DownedSurfToggle then DownedSurfToggle:SetValue(false) end
            if EdgeToggle then EdgeToggle:SetValue(false) end
            if AutoJumpToggle then AutoJumpToggle:SetValue(false) end
            if BounceToggle then BounceToggle:SetValue(false) end
            if AutoFarmToggle then AutoFarmToggle:SetValue(false) end
            
            AntiAFKToggle:SetValue(false)
            EnhancedToggle:SetValue(false)
            FullBrightToggle:SetValue(false)
            PotatoToggle:SetValue(false)
            
            ChangeSky("Original")
            if CurrentMapModel then CurrentMapModel:Destroy() CurrentMapModel = nil end
            
            Fluent:Notify({ Title = "Verous Wave", Content = "All systems stopped and reset!", Duration = 5 })
        end)
    end
})

-- [ SOUND EFFECT CLICKING TOGGLE ]
Tabs.Discord:AddToggle("SoundClicking", {Title = "Soundeffect Clicking", Default = false}):OnChanged(function(Value)
    SoundEnabled = Value
    if SoundEnabled then
        ClickSound:Play() 
    end
end)

Tabs.Discord:AddButton({
    Title = "Troll Carry Evade", -- เปลี่ยนชื่อตรงนี้
    Description = "by siw & gore", -- เปลี่ยนคำอธิบายตรงนี้
    Callback = function()
        PlayClick()
        Fluent:Notify({ 
            Title = "Verous Wave", 
            Content = "Loading Troll Carry Evade...", 
            Duration = 3 
        })
        -- เปลี่ยนลิงก์ URL ในวงเล็บด้านล่างนี้
        loadstring(game:HttpGet("https://raw.githubusercontent.com/adiwpiasopddwa78fasd7as6d1v6a48wa7vsadv/Troll-Carry-Evade/refs/heads/main/main.lua"))()
    end
})

-- [[ Logic สำหรับ Ticket Farm ]]-------------------------------------------------------------------------------------------------------------------------------------------------------
local ticketsFolder = workspace:WaitForChild("Game"):WaitForChild("Effects"):WaitForChild("Tickets")
local TicketState = { ESP = false, AutoFarm = false, SafeZonePos = Vector3.new(0, 5000, 0), IsAtBase = false }
local TicketESP_Table = {}

-- สร้างฐานหลบภัย
local function CreateSafePlatform()
    if workspace:FindFirstChild("TicketSafeZone") then return end
    local part = Instance.new("Part", workspace)
    part.Name = "TicketSafeZone"
    part.Size = Vector3.new(50, 2, 50)
    part.Position = TicketState.SafeZonePos - Vector3.new(0, 4, 0)
    part.Anchored, part.CanCollide = true, true
    part.Transparency, part.Material = 0.5, Enum.Material.Neon
end

-- ระบบ ESP ตั๋ว
local function createTicketESP(obj)
    if TicketESP_Table[obj] then return end
    local h = Instance.new("Highlight", obj)
    h.FillColor = Color3.fromRGB(255, 0, 0)
    local l = Drawing.new("Line")
    l.Visible, l.Color, l.Thickness = false, Color3.fromRGB(255, 0, 0), 1
    TicketESP_Table[obj] = {Line = l, Part = obj}
end

-- วนลูปการทำงาน (Render & Farm)
game:GetService("RunService").RenderStepped:Connect(function()
    if TicketState.ESP then
        local center = Vector2.new(workspace.CurrentCamera.ViewportSize.X/2, workspace.CurrentCamera.ViewportSize.Y/2)
        for obj, d in pairs(TicketESP_Table) do
            if not d.Part or not d.Part.Parent then if d.Line then d.Line:Remove() end TicketESP_Table[obj] = nil continue end
            local pos, onScreen = workspace.CurrentCamera:WorldToViewportPoint(d.Part.Position)
            if onScreen then
                d.Line.Visible, d.Line.From, d.Line.To = true, center, Vector2.new(pos.X, pos.Y)
            else d.Line.Visible = false end
        end
    end
end)

task.spawn(function()
    while task.wait(0.05) do
        if TicketState.AutoFarm then
            local hrp = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local allTickets = {}
                for _, v in ipairs(ticketsFolder:GetDescendants()) do if v:IsA("BasePart") then table.insert(allTickets, v) end end
                if #allTickets > 0 then
                    TicketState.IsAtBase = false
                    hrp.CFrame = allTickets[1].CFrame
                elseif not TicketState.IsAtBase then
                    hrp.CFrame = CFrame.new(TicketState.SafeZonePos + Vector3.new(0, 3, 0))
                    TicketState.IsAtBase = true
                end
            end
        end
    end
end)

-- [[ เพิ่มปุ่มลงในหน้า UI หมวดหมู่ Auto Farm ]]
Tabs.AutoFarm:AddSection("Auto Farm")

Tabs.AutoFarm:AddToggle("TicketFarmToggle", {Title = "Safe Farm Event", Default = false}):OnChanged(function(v)
    PlayClick() -- ใช้ฟังก์ชัน PlayClick เดิมที่มีในสคริปต์ 
    TicketState.AutoFarm = v
    if v then CreateSafePlatform() end
end)

Tabs.AutoFarm:AddToggle("TicketESPToggle", {Title = "Visuals (ESP)", Default = false}):OnChanged(function(v)
    PlayClick()
    TicketState.ESP = v
    if not v then for _, d in pairs(TicketESP_Table) do d.Line.Visible = false end 
    else for _, v in ipairs(ticketsFolder:GetDescendants()) do if v:IsA("BasePart") then createTicketESP(v) end end end
end)

-- [[ TELEPORT TO SPAWN - FIXED VERSION 1.9.64 ]] --
Tabs.AutoFarm:AddSection("Teleport System")

Tabs.AutoFarm:AddButton({
    Title = "Teleport To Spawn",
    Description = "Instant Teleport",
    Callback = function()
        PlayClick() -- เรียกเสียงคลิกจากสคริปต์หลัก
        
        local char = Player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            -- หา SpawnLocation จากทั่วทั้ง Workspace (รวมที่อยู่ใน Folder ด้วย)
            local spawnLocation = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
            
            if spawnLocation then
                -- ล้างค่าความเร็วกันดีดก่อนวาร์ป
                char.HumanoidRootPart.Velocity = Vector3.new(0,0,0)
                
                -- วาร์ปไปที่จุด Spawn (บวกความสูง 5 ตามสคริปต์พี่)
                char:PivotTo(spawnLocation.CFrame + Vector3.new(0, 5, 0))
                
                -- รอแป๊บนึงแล้วล้างค่าความเร็วซ้ำกันบั๊กตกโลก
                task.wait(0.1)
                if char:FindFirstChild("HumanoidRootPart") then
                    char.HumanoidRootPart.Velocity = Vector3.new(0,0,0)
                end

                Fluent:Notify({ 
                    Title = "Teleport", 
                    Content = "Teleported to Spawn safely!", 
                    Duration = 2 
                })
            else
                Fluent:Notify({ Title = "Error", Content = "No SpawnLocation found in this map!", Duration = 3 })
            end
        end
    end
})

-- [[ 4. UI SECTIONS - AUTO FARM TAB ]] --
local Player = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")

-- ตัวแปรสถานะ
local FarmEnabled = false
local FarmPlatform = nil
local OriginalLocation = nil
local TargetLocation = nil
local AntiTPConnection = nil

-- [[ ส่วนของ Toggle หลัก ]]
Tabs.AutoFarm:AddToggle("AutoFarmMoney", {
    Title = "Auto Farm Money",
    Description = "Go Up To Sky | Lock Avatar",
    Default = false
}):OnChanged(function(Value)
    local Character = Player.Character
    local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    
    FarmEnabled = Value
    
    if FarmEnabled then
        if RootPart and Humanoid then
            -- 1. เก็บตำแหน่งเริ่มต้นและตั้งจุดหมายบนฟ้า
            OriginalLocation = RootPart.CFrame
            TargetLocation = OriginalLocation * CFrame.new(0, 1000, 0)
            
            -- 2. วาร์ปไปที่จุดหมายและทำให้ขยับไม่ได้
            RootPart.CFrame = TargetLocation
            Humanoid.WalkSpeed = 0
            Humanoid.JumpPower = 0
            
            -- 3. สร้างฐานกันตก
            FarmPlatform = Instance.new("Part", workspace)
            FarmPlatform.Name = "SafetyPlatform"
            FarmPlatform.Size = Vector3.new(20, 1, 20)
            FarmPlatform.CFrame = TargetLocation * CFrame.new(0, -3.5, 0)
            FarmPlatform.Anchored = true
            FarmPlatform.Transparency = 0.5
            
            -- 4. ระบบ Anti-Teleport / Respawn (เช็คตำแหน่งทุกเฟรม)
            if AntiTPConnection then AntiTPConnection:Disconnect() end
            AntiTPConnection = RunService.Heartbeat:Connect(function()
                local CurrentChar = Player.Character
                local CurrentRoot = CurrentChar and CurrentChar:FindFirstChild("HumanoidRootPart")
                local CurrentHum = CurrentChar and CurrentChar:FindFirstChildOfClass("Humanoid")
                
                if FarmEnabled and CurrentRoot then
                    -- ถ้าตำแหน่งห่างจากจุดฟาร์มเกิน 5 เมตร (โดนวาร์ปหรือเกิดใหม่) ให้ดึงกลับทันที
                    if (CurrentRoot.Position - TargetLocation.Position).Magnitude > 5 then
                        CurrentRoot.CFrame = TargetLocation
                    end
                    
                    -- ล็อคความเร็วซ้ำเผื่อเกิดใหม่แล้วค่ารีเซ็ต
                    if CurrentHum and CurrentHum.WalkSpeed ~= 0 then
                        CurrentHum.WalkSpeed = 0
                        CurrentHum.JumpPower = 0
                    end
                end
            end)
        end
    else
        -- ปิดระบบและล้างค่า
        FarmEnabled = false
        if AntiTPConnection then 
            AntiTPConnection:Disconnect() 
            AntiTPConnection = nil
        end
        
        if FarmPlatform then 
            FarmPlatform:Destroy() 
            FarmPlatform = nil
        end
        
        -- วาร์ปกลับจุดเดิมและคืนค่าการเคลื่อนที่
        local CurrentChar = Player.Character
        local CurrentRoot = CurrentChar and CurrentChar:FindFirstChild("HumanoidRootPart")
        local CurrentHum = CurrentChar and CurrentChar:FindFirstChildOfClass("Humanoid")
        
        if OriginalLocation and CurrentRoot then 
            CurrentRoot.CFrame = OriginalLocation 
        end
        
        if CurrentHum then 
            CurrentHum.WalkSpeed = 16 
            CurrentHum.JumpPower = 50 -- ค่ามาตรฐาน
        end
    end
end)

-- [[ GROUND ONLY AVOIDER - WITH SAFE RETURN ]] --
Tabs.AutoFarm:AddSection("Avoid Nextbot System")

local GroundAvoiderActive = false
local GroundAvoiderConn = nil
local LastSafeCFrame = nil -- เก็บตำแหน่งปลอดภัยล่าสุด

-- ฟังก์ชันเช็กพื้นแบบละเอียด (ยิง Raycast)
local function getValidFloor(pos)
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.FilterDescendantsInstances = {Player.Character, workspace:FindFirstChild("Nextbots")} 
    
    -- ยิงจากจุดที่จะไปลงไป 15 studs เพื่อหาพื้น
    local result = workspace:Raycast(pos + Vector3.new(0, 5, 0), Vector3.new(0, -20, 0), raycastParams)
    
    if result and result.Instance and result.Instance.CanCollide then
        return result.Position + Vector3.new(0, 3, 0)
    end
    return nil
end

Tabs.AutoFarm:AddToggle("GroundOnlyToggle", {
    Title = "Avoid Nextbot [BETA]", 
    Default = false,
    Description = "Espace From Nextbot"
}):OnChanged(function(Value)
    PlayClick()
    GroundAvoiderActive = Value
    
    if GroundAvoiderActive then
        GroundAvoiderConn = game:GetService("RunService").Heartbeat:Connect(function()
            local char = Player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end

            -- บันทึกตำแหน่งปัจจุบันไว้เป็น "จุดปลอดภัยล่าสุด" ถ้าเรายังยืนอยู่บนพื้น
            local currentFloor = getValidFloor(hrp.Position)
            if currentFloor then
                LastSafeCFrame = hrp.CFrame
            end

            local overlapParams = OverlapParams.new()
            overlapParams.FilterType = Enum.RaycastFilterType.Exclude
            overlapParams.FilterDescendantsInstances = {char}

            local partsInRange = workspace:GetPartBoundsInRadius(hrp.Position, 20, overlapParams)
            
            for _, part in pairs(partsInRange) do
                local model = part:FindFirstAncestorOfClass("Model")
                if model and model ~= char and not game.Players:GetPlayerFromCharacter(model) then
                    local targetHRP = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
                    if targetHRP then
                        -- 1. คำนวณจุดที่จะหนี
                        local escapeDir = (hrp.Position - targetHRP.Position).Unit
                        local rawTargetPos = hrp.Position + (escapeDir * 80)
                        
                        -- 2. เช็กว่าจุดที่จะหนีไป "มีพื้นไหม"
                        local safePos = getValidFloor(rawTargetPos)
                        
                        if safePos then
                            -- มีพื้น -> วาร์ปหนีไปจุดใหม่
                            hrp.CFrame = CFrame.new(safePos)
                        else
                            -- ไม่มีพื้น (เหว) -> วาร์ปกลับจุดปลอดภัยล่าสุดแทน เพื่อไม่ให้ตกโลก
                            if LastSafeCFrame then
                                hrp.CFrame = LastSafeCFrame
                            end
                        end
                        break 
                    end
                end
            end
        end)
        Fluent:Notify({ Title = "Survival", Content = "Safe Escape Enabled!", Duration = 2 })
    else
        if GroundAvoiderConn then
            GroundAvoiderConn:Disconnect()
            GroundAvoiderConn = nil
        end
        Fluent:Notify({ Title = "Survival", Content = "Safe Escape Disabled!", Duration = 2 })
    end
end)

-- [[ 🎵 MUSIC SYSTEM SETUP ]] --
local SoundService = game:GetService("SoundService")
local CurrentSound = nil
local LoopConnection = nil
local IsLooping = false

-- ฟังก์ชันสำหรับจัดการเสียง
local function GetOrCreateSound()
    if not CurrentSound or not CurrentSound.Parent then
        CurrentSound = Instance.new("Sound")
        CurrentSound.Name = "CustomMusicPlayer"
        CurrentSound.Parent = SoundService
    end
    return CurrentSound
end

-- [[ 1. ช่องใส่ ID เพลง ]]
local MusicID = ""
Tabs.Music:AddInput("MusicIDInput", {
    Title = "Custom Music ID",
    Default = "",
    Placeholder = "Type Sound ID Here...",
    Numeric = true, -- รับเฉพาะตัวเลข
    Finished = true, -- กด Enter แล้วค่อยจำค่า
    Callback = function(Value)
        MusicID = Value
    end
})

-- [[ 2. ปุ่มเล่นเพลง ]]
Tabs.Music:AddButton({
    Title = "Play Sound",
    Description = "Play Sound ID",
    Callback = function()
        if MusicID == "" then
            Fluent:Notify({Title = "Music", Content = "Please Type Sound ID", Duration = 2})
            return
        end
        
        local s = GetOrCreateSound()
        s.SoundId = "rbxassetid://" .. MusicID
        s:Play()
        
        Fluent:Notify({Title = "Music", Content = "Play Sound ID: " .. MusicID, Duration = 2})
    end
})

-- [[ 3. ปุ่มหยุดเพลง ]]
Tabs.Music:AddButton({
    Title = "Stop Sound",
    Description = "Stop Sound ID",
    Callback = function()
        if CurrentSound then
            CurrentSound:Stop()
            Fluent:Notify({Title = "Music", Content = "Stop Sound", Duration = 2})
        end
    end
})

-- [[ 4. ปุ่ม Loop Sound (แบบเปลี่ยนข้อความได้) ]]
local LoopButton = nil -- สร้างตัวแปรไว้เก็บปุ่ม
LoopButton = Tabs.Music:AddButton({
    Title = "Loop Sound",
    Description = "Loop Sound ID",
    Callback = function()
        IsLooping = not IsLooping
        local s = GetOrCreateSound()
        s.Looped = IsLooping -- เปิด/ปิด ระบบ Loop ของ Roblox
        
        if IsLooping then
            LoopButton:SetTitle("Stop Loop Sound")
            Fluent:Notify({Title = "Music", Content = "Loop Sound | Enable", Duration = 2})
        else
            LoopButton:SetTitle("Loop Sound")
            Fluent:Notify({Title = "Music", Content = "Loop Sound | Disable", Duration = 2})
        end
    end
})

-- [[ 5. ช่องปรับความดัง (Volume) ]]
Tabs.Music:AddInput("VolumeInput", {
    Title = "Set Volume",
    Default = "1",
    Placeholder = "0 - 1000000",
    Numeric = true,
    Callback = function(Value)
        local vol = tonumber(Value)
        if vol then
            local s = GetOrCreateSound()
            s.Volume = vol
            -- อัปเดตแบบ Real-time ตามที่พี่สั่ง
        end
    end
})

-- [[ 🎹 PITCH CONTROL (PLAYBACK SPEED) ]] --

Tabs.Music:AddInput("PitchInput", {
    Title = "Pitch",
    Description = "Speed Song",
    Default = "1",
    Placeholder = "ค่าปกติคือ 1",
    Numeric = true, -- รับเฉพาะตัวเลข
    Callback = function(Value)
        local pitch = tonumber(Value)
        if pitch then
            -- ปรับให้ไม่ต่ำกว่า 0.00001 ตามที่พี่สั่ง
            if pitch < 0.00001 then pitch = 0.00001 end
            if pitch > 10000 then pitch = 10000 end
            
            local s = GetOrCreateSound()
            s.PlaybackSpeed = pitch
            
            -- อัปเดตแบบ Real-time ทันทีที่พิมพ์
        end
    end
})

-- [[ 🎵 PRESET MUSIC LIST (SELECT MUSIC) ]] --

-- 1. ตารางรายชื่อเพลง (พี่สามารถเพิ่มชื่อและ ID เองได้ตรงนี้เลย)
local MusicPresets = {
    ["MONTAGEM VEM NO PIQUE (SLOWED + REVERB)"] = "125338308659055",
    ["MONTAGEM PASSO BEM SOLTO"] = "121389534393150",
    ["MONTAGEM BÊNÇÃO"] = "120504339752285",
    ["MONTAGEM CONSTANTIN OG"] = "126904571015841",
    ["MONTAGEM BATIDÃO!"] = "125464970600618",
    ["Morning"] = "140722099430139",
    ["Gentle"] = "140695633562281",
    ["Chill Zone Here"] = "140683966043041",
    ["Nuuradiin Warsame"] = "140674749977010",
    ["Dreamy Twilight, lofi music"] = "140511755680557",
    ["Late Night Library Focus"] = "140520386514181",
    ["Deadlines"] = "140628387917926",
    ["Falling Into Chill"] = "140628946712823",
    ["Cant"] = "140653878167561",
    ["Santiago de Chile Eco (Chilean Lo-Fi)"] = "140616913130762",
    ["Lofi (Rainy Window Reflections)"] = "140195496777664",
    ["Hello :)"] = "138492140903758",
}

-- ดึงรายชื่อจากตารางมาทำเป็น List ให้เลือก
local PresetNames = {}
for name, _ in pairs(MusicPresets) do
    table.insert(PresetNames, name)
end

-- 2. สร้างช่อง Dropdown สำหรับเลือกเพลง (วางไว้ล่างสุด)
Tabs.Music:AddDropdown("SelectMusicPreset", {
    Title = "Select Music",
    Description = "Set Music",
    Values = PresetNames,
    Multi = false,
    Default = nil,
    Callback = function(Value)
        local SelectedID = MusicPresets[Value]
        if SelectedID then
            -- อัปเดต ID เข้าไปในระบบเดิม
            MusicID = SelectedID
            
            -- สั่งรันระบบเล่นเพลง (ใช้ Logic เดียวกับ Play Sound)
            local s = GetOrCreateSound()
            s.SoundId = "rbxassetid://" .. SelectedID
            s:Play()
            
            -- แจ้งเตือน
            Fluent:Notify({
                Title = "Music Player",
                Content = "Now Playing: " .. Value,
                Duration = 3
            })
        end
    end
})

-- ==========================================
-- [[ 7. SAVEMANAGER INIT ]] --
-- ==========================================

-- [[ 💬 FEEDBACK SYSTEM SETUP ]] --
local HttpService = game:GetService("HttpService")
local WebhookURL = "https://discord.com/api/webhooks/1497858342666633358/eMb3QKh0hSZlgqOLU8iB6NLaQRVOS1CcNojalXgLUq1DurHndWIgfusC5DOfl-NkPaNa" -- <<-- เปลี่ยนตรงนี้!!

-- 1. ช่องสำหรับพิมพ์ข้อความ Feedback
local FeedbackMessage = ""
Tabs.Settings:AddInput("FeedbackInput", {
    Title = "Feedback",
    Description = "Send Any Bug/Glitch Here",
    Default = "",
    Placeholder = "Type Feedback...",
    Numeric = false,
    Finished = false, -- พิมพ์ไปเรื่อยๆ ได้
    Callback = function(Value)
        FeedbackMessage = Value
    end
})

-- 2. ปุ่มกดส่ง Feedback ไปที่ Discord
Tabs.Settings:AddButton({
    Title = "Send Feedback",
    Description = "Send Feedback To Owner",
    Callback = function()
        if FeedbackMessage == "" or #FeedbackMessage < 3 then
            Fluent:Notify({
                Title = "System",
                Content = "Please type at least 3 characters.",
                Duration = 3
            })
            return
        end

        -- เตรียมข้อมูลส่งเข้า Discord
        local Data = {
            ["content"] = "📢 **New Feedback Received!**",
            ["embeds"] = {{
                ["title"] = "📩 ข้อความจากผู้ใช้งาน",
                ["description"] = FeedbackMessage,
                ["color"] = tonumber(0xFF0000), -- สีแดง
                ["fields"] = {
                    {["name"] = "👤 Player Name", ["value"] = game.Players.LocalPlayer.Name, ["inline"] = true},
                    {["name"] = "🆔 UserID", ["value"] = tostring(game.Players.LocalPlayer.UserId), ["inline"] = true},
                    {["name"] = "🎮 Game ID", ["value"] = tostring(game.PlaceId), ["inline"] = true}
                },
                ["footer"] = {["text"] = "Sent from Fluent GUI • " .. os.date("%X")}
            }}
        }

        -- ส่งข้อมูลผ่าน HttpPost
        local Success, Error = pcall(function()
            local json = HttpService:JSONEncode(Data)
            request({ -- ใช้ request function ของ Executor (ส่วนใหญ่รองรับ)
                Url = WebhookURL,
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
                Body = json
            })
        end)

        if Success then
            Fluent:Notify({
                Title = "Success",
                Content = "Feedback Success Sent!",
                Duration = 5
            })
            -- ล้างข้อความในตัวแปร (แต่ในช่อง Input ของ Fluent จะยังค้างอยู่)
            FeedbackMessage = ""
        else
            Fluent:Notify({
                Title = "Error",
                Content = "Feedback Failed",
                Duration = 5
            })
            warn("Webhook Error: " .. tostring(Error))
        end
    end
})

local RainbowAvatarEnabled = false
local RainbowThread = nil
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local originalColors = {}
local characterConnection = nil
local isSavingColors = false

-- แก้ไข: เก็บ reference ของ parts ไว้ล่วงหน้า ไม่ต้อง GetDescendants() ทุก frame
local cachedParts = {}
local cachedMeshes = {}
local cachedDecals = {}
local cachedBodyColors = nil

local function clearCache()
    cachedParts = {}
    cachedMeshes = {}
    cachedDecals = {}
    cachedBodyColors = nil
end

local function buildCache(character)
    clearCache()
    if not character then return end

    for _, obj in ipairs(character:GetDescendants()) do
        if obj:IsA("BasePart") then
            table.insert(cachedParts, obj)
        elseif obj:IsA("SpecialMesh") then
            table.insert(cachedMeshes, obj)
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            table.insert(cachedDecals, obj)
        end
    end

    cachedBodyColors = character:FindFirstChildOfClass("BodyColors")
    if not cachedBodyColors then
        cachedBodyColors = Instance.new("BodyColors")
        cachedBodyColors.Parent = character
    end
end

local function restoreColors()
    local character = LocalPlayer.Character
    if character then
        for _, obj in ipairs(character:GetDescendants()) do
            if obj:IsA("BasePart") and originalColors[obj] then
                obj.Color = originalColors[obj]
            elseif obj:IsA("SpecialMesh") and originalColors[obj] then
                obj.VertexColor = originalColors[obj]
            elseif (obj:IsA("Decal") or obj:IsA("Texture")) and originalColors[obj] then
                obj.Color3 = originalColors[obj]
            end
        end

        local bodyColors = character:FindFirstChildOfClass("BodyColors")
        if bodyColors and originalColors["BodyColors"] then
            local bc = originalColors["BodyColors"]
            bodyColors.HeadColor3     = bc.Head
            bodyColors.TorsoColor3    = bc.Torso
            bodyColors.LeftArmColor3  = bc.LeftArm
            bodyColors.RightArmColor3 = bc.RightArm
            bodyColors.LeftLegColor3  = bc.LeftLeg
            bodyColors.RightLegColor3 = bc.RightLeg
        end
    end
    originalColors = {}
end

local function saveColors()
    originalColors = {}
    local character = LocalPlayer.Character
    if not character then return end

    for _, obj in ipairs(character:GetDescendants()) do
        if obj:IsA("BasePart") then
            originalColors[obj] = obj.Color
        elseif obj:IsA("SpecialMesh") then
            originalColors[obj] = obj.VertexColor
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            originalColors[obj] = obj.Color3
        end
    end

    local bodyColors = character:FindFirstChildOfClass("BodyColors")
    if bodyColors then
        originalColors["BodyColors"] = {
            Head     = bodyColors.HeadColor3,
            Torso    = bodyColors.TorsoColor3,
            LeftArm  = bodyColors.LeftArmColor3,
            RightArm = bodyColors.RightArmColor3,
            LeftLeg  = bodyColors.LeftLegColor3,
            RightLeg = bodyColors.RightLegColor3,
        }
    end
end

-- แก้ไข: ใช้ cached parts แทน GetDescendants() ทุก frame
local function applyRainbowCached(rainbowColor)
    if isSavingColors then return end

    local vx = rainbowColor.R
    local vy = rainbowColor.G
    local vz = rainbowColor.B
    local vec = Vector3.new(vx, vy, vz)

    for i = 1, #cachedParts do
        local p = cachedParts[i]
        if p and p.Parent then
            p.Color = rainbowColor
        end
    end

    for i = 1, #cachedMeshes do
        local m = cachedMeshes[i]
        if m and m.Parent then
            m.VertexColor = vec
        end
    end

    for i = 1, #cachedDecals do
        local d = cachedDecals[i]
        if d and d.Parent then
            d.Color3 = rainbowColor
        end
    end

    if cachedBodyColors and cachedBodyColors.Parent then
        cachedBodyColors.HeadColor3     = rainbowColor
        cachedBodyColors.TorsoColor3    = rainbowColor
        cachedBodyColors.LeftArmColor3  = rainbowColor
        cachedBodyColors.RightArmColor3 = rainbowColor
        cachedBodyColors.LeftLegColor3  = rainbowColor
        cachedBodyColors.RightLegColor3 = rainbowColor
    end
end

Tabs.Discord:AddToggle("RainbowAvatarToggle", {
    Title = "Rainbow Avatar [This Can Make YOUR LOW FPS]",
    Description = "Script In TestSystem Can Have Bug Waring",
    Default = false,
    Callback = function(Value)
        RainbowAvatarEnabled = Value

        if RainbowAvatarEnabled then
            Fluent:Notify({ Title = "System", Content = "Rainbow Avatar Activated!", Duration = 3 })

            if RainbowThread then
                task.cancel(RainbowThread)
                RainbowThread = nil
            end

            if characterConnection then
                characterConnection:Disconnect()
                characterConnection = nil
            end

            saveColors()
            buildCache(LocalPlayer.Character)

            characterConnection = LocalPlayer.CharacterAdded:Connect(function(newCharacter)
                newCharacter:WaitForChild("HumanoidRootPart", 10)

                if RainbowAvatarEnabled then
                    isSavingColors = true
                    clearCache()
                    task.wait(0.5)
                    saveColors()
                    buildCache(newCharacter)
                    isSavingColors = false
                end
            end)

            -- แก้ไข: ใช้ Heartbeat แทน task.spawn + task.wait
            -- Heartbeat sync กับ frame ทำให้ไม่กระตุก และไม่สร้าง thread ใหม่ทุกรอบ
            local hue = 0
            local frameSkip = 0  -- แก้ไข: ข้าม frame เพื่อลด CPU load

            RainbowThread = RunService.Heartbeat:Connect(function()
                if not RainbowAvatarEnabled then return end

                -- แก้ไข: อัปเดตสีทุก 2 frame แทนทุก frame ประหยัด CPU ครึ่งนึง
                frameSkip = frameSkip + 1
                if frameSkip < 2 then return end
                frameSkip = 0

                local character = LocalPlayer.Character
                if character and not isSavingColors then
                    local rainbowColor = Color3.fromHSV(hue, 1, 1)
                    applyRainbowCached(rainbowColor)
                    hue = (hue + 0.003) % 1  -- แก้ไข: ลด hue step ให้ smooth กว่าเดิม
                end
            end)

        else
            RainbowAvatarEnabled = false

            if RainbowThread then
                -- แก้ไข: Disconnect แทน task.cancel เพราะตอนนี้ใช้ Heartbeat
                RainbowThread:Disconnect()
                RainbowThread = nil
            end

            if characterConnection then
                characterConnection:Disconnect()
                characterConnection = nil
            end

            isSavingColors = false
            clearCache()

            task.wait()
            restoreColors()

            Fluent:Notify({ Title = "System", Content = "Rainbow Avatar Deactivated.", Duration = 3 })
        end
    end
})

-- Infinite Slide Script (Unstoppable)
local InfiniteSlideEnabled = false
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local slideThread = nil
local currentSpeed = 0
local MAX_SPEED = 55.5
local ACCELERATION = 0.3
local isCrouchHeld = false

local CROUCH_KEYS = {
    Enum.KeyCode.LeftControl,
    Enum.KeyCode.RightControl,
    Enum.KeyCode.C,
    Enum.KeyCode.LeftShift,
}

local function isCrouchKey(keyCode)
    for _, k in ipairs(CROUCH_KEYS) do
        if keyCode == k then return true end
    end
    return false
end

local keyDownConn = nil
local keyUpConn = nil

Tabs.TestSystem:AddToggle("InfiniteSlideToggle", {
    Title = "Infinite Slide",
    Description = "Script In TestSystem Can Have Bug Waring",
    Default = false,
    Callback = function(Value)
        InfiniteSlideEnabled = Value

        if InfiniteSlideEnabled then
            Fluent:Notify({ Title = "System", Content = "Infinite Slide Activated!", Duration = 3 })

            if slideThread then slideThread:Disconnect(); slideThread = nil end
            if keyDownConn then keyDownConn:Disconnect(); keyDownConn = nil end
            if keyUpConn then keyUpConn:Disconnect(); keyUpConn = nil end

            currentSpeed = 0
            isCrouchHeld = false

            keyDownConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if gameProcessed then return end
                if isCrouchKey(input.KeyCode) then
                    isCrouchHeld = true
                    currentSpeed = 0
                end
            end)

            keyUpConn = UserInputService.InputEnded:Connect(function(input, gameProcessed)
                if isCrouchKey(input.KeyCode) then
                    isCrouchHeld = false
                    currentSpeed = 0
                end
            end)

            slideThread = RunService.Heartbeat:Connect(function()
                if not InfiniteSlideEnabled then return end
                if not isCrouchHeld then return end

                local character = LocalPlayer.Character
                if not character then return end

                local humanoid = character:FindFirstChildOfClass("Humanoid")
                local rootPart = character:FindFirstChild("HumanoidRootPart")
                if not humanoid or not rootPart then return end
                if humanoid:GetState() == Enum.HumanoidStateType.Dead then return end

                currentSpeed = math.min(currentSpeed + ACCELERATION, MAX_SPEED)

                local flatLook = Vector3.new(
                    rootPart.CFrame.LookVector.X,
                    0,
                    rootPart.CFrame.LookVector.Z
                )
                if flatLook.Magnitude < 0.01 then return end
                flatLook = flatLook.Unit

                -- แก้ไข: ใช้ VectorForce / ยัด velocity ทุก frame โดยไม่สนแรงภายนอก
                -- ล็อค velocity X,Z ตรงๆ ทุก Heartbeat ทำให้ชนอะไรก็ถูก override ทันที
                local currentY = rootPart.AssemblyLinearVelocity.Y

                -- แก้ไข: reset velocity ก่อนทุกครั้ง แล้วค่อยใส่ใหม่
                -- ป้องกันแรงชนสะสมดัน velocity ออกทิศอื่น
                rootPart.AssemblyLinearVelocity = Vector3.new(
                    flatLook.X * currentSpeed,
                    currentY,
                    flatLook.Z * currentSpeed
                )

                -- แก้ไข: ป้องกัน Roblox physics หยุดตัวละครหลังชน
                -- โดยการ set NetworkOwnership และ clear external forces
                rootPart:SetNetworkOwner(nil)  -- ให้ client เป็นเจ้าของ physics เสมอ

            end)

        else
            InfiniteSlideEnabled = false
            isCrouchHeld = false
            currentSpeed = 0

            if slideThread then slideThread:Disconnect(); slideThread = nil end
            if keyDownConn then keyDownConn:Disconnect(); keyDownConn = nil end
            if keyUpConn then keyUpConn:Disconnect(); keyUpConn = nil end

            Fluent:Notify({ Title = "System", Content = "Infinite Slide Deactivated.", Duration = 3 })
        end
    end
})

-- Emote Changer (Fluent) - Overhaul + Legacy only

local player = game:GetService("Players").LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Events = ReplicatedStorage:WaitForChild("Events", 10)
local CharacterFolder = Events and Events:WaitForChild("Character", 10)
local EmoteRemote = CharacterFolder and CharacterFolder:WaitForChild("Emote", 10)
local PassCharacterInfo = CharacterFolder and CharacterFolder:WaitForChild("PassCharacterInfo", 10)

-- ตรวจว่าอยู่ใน Legacy หรือ Overhaul
local IS_LEGACY = game.PlaceId == 96537472072550

-- ==============================
-- OVERHAUL SECTION
-- ==============================
Tabs.Visuals:AddParagraph({
    Title = "--------------------------------------------------------------------------------------------\nEmote Changer (Overhaul)",
    Content = ""
})

-- ถ้าเป็น Legacy ให้ล็อค Overhaul ไม่ให้ทำงาน
if IS_LEGACY then
    Tabs.Visuals:AddParagraph({
        Title = "Overhaul Disabled",
        Content = "You are in Legacy Evade\nOverhaul Emote Changer is disabled"
    })
else
    -- ทำงานตามปกติเหมือนต้นฉบับทุกอย่าง
    local remoteSignal = PassCharacterInfo and PassCharacterInfo.OnClientEvent
    local currentTag = nil
    local currentEmotes = table.create(12, "")
    local selectEmotes = table.create(12, "")
    local emoteEnabled = table.create(12, false)
    local currentEmoteInputs = {}
    local selectEmoteInputs = {}
    local pendingSlot = nil

    local function readTagFromFolder(f)
        if not f then return nil end
        local a = f:GetAttribute("Tag")
        if a ~= nil then return a end
        local o = f:FindFirstChild("Tag")
        if o and o:IsA("ValueBase") then return o.Value end
        return nil
    end

    local function onRespawn()
        currentTag = nil
        pendingSlot = nil
        task.spawn(function()
            local startTime = tick()
            while tick() - startTime < 10 do
                if workspace:FindFirstChild("Game") and workspace.Game:FindFirstChild("Players") then
                    local pf = workspace.Game.Players:FindFirstChild(player.Name)
                    if pf then
                        currentTag = readTagFromFolder(pf)
                        if currentTag then
                            local b = tonumber(currentTag)
                            if b and b >= 0 and b <= 255 then break else currentTag = nil end
                        end
                    end
                end
                task.wait(0.5)
            end
        end)
    end

    local function fireSelect(slot)
        if not currentTag then return end
        local b = tonumber(currentTag)
        if not b or b < 0 or b > 255 then return end
        if not selectEmotes[slot] or selectEmotes[slot] == "" then return end
        local buf = buffer.create(2)
        buffer.writeu8(buf, 0, b)
        buffer.writeu8(buf, 1, 17)
        if remoteSignal then
            firesignal(remoteSignal, buf, {selectEmotes[slot]})
        end
    end

    if PassCharacterInfo and EmoteRemote then
        PassCharacterInfo.OnClientEvent:Connect(function(...)
            if not pendingSlot then return end
            local slot = pendingSlot
            pendingSlot = nil
            task.wait(0.1)
            fireSelect(slot)
        end)

        local success, oldNamecall
        success, oldNamecall = pcall(function()
            return hookmetamethod(game, "__namecall", function(self, ...)
                local args = {...}
                local method = getnamecallmethod()
                if not checkcaller()
                    and method == "FireServer"
                    and self == EmoteRemote
                    and type(args[1]) == "string"
                then
                    for i = 1, 12 do
                        if emoteEnabled[i] and currentEmotes[i] ~= "" and args[1] == currentEmotes[i] then
                            pendingSlot = i
                            task.delay(0.1, function()
                                if pendingSlot == i then
                                    pendingSlot = nil
                                    fireSelect(i)
                                end
                            end)
                            return nil
                        end
                    end
                end
                return oldNamecall(self, ...)
            end)
        end)

        if not success then
            Fluent:Notify({
                Title = "Emote Changer",
                Content = "Executor No Supported Namecall hooking",
                Duration = 5
            })
        end

        if player.Character then task.spawn(onRespawn) end
        player.CharacterAdded:Connect(function() task.wait(1); onRespawn() end)
    end

    local emoteOptionValue = 1
    local function updateEmoteNum(character)
        if character then character:SetAttribute("EmoteNum", emoteOptionValue) end
    end

    Tabs.Visuals:AddInput("EmotePossibleOption", {
        Title = "Emote Possible Option",
        Description = "recommend 1-3",
        Placeholder = "1",
        Default = "1",
        Callback = function(v)
            emoteOptionValue = tonumber(v) or 1
            if player.Character then updateEmoteNum(player.Character) end
        end
    })

    player.CharacterAdded:Connect(function(character)
        task.wait(1)
        updateEmoteNum(character)
    end)

    task.spawn(function()
        while true do
            task.wait(2)
            if player.Character and player.Character:GetAttribute("EmoteNum") ~= emoteOptionValue then
                updateEmoteNum(player.Character)
            end
        end
    end)

    for i = 1, 12 do
        currentEmoteInputs[i] = Tabs.Visuals:AddInput("CurrentEmote" .. i, {
            Title = "Current Emote " .. i,
            Placeholder = "Emote U Have",
            Default = "",
            Callback = function(v)
                currentEmotes[i] = v:gsub("%s+", "")
            end
        })
    end

    for i = 1, 12 do
        selectEmoteInputs[i] = Tabs.Visuals:AddInput("SelectEmote" .. i, {
            Title = "Select Emote " .. i,
            Placeholder = "Emote Want Changer",
            Default = "",
            Callback = function(v)
                selectEmotes[i] = v:gsub("%s+", "")
            end
        })
    end

    Tabs.Visuals:AddButton({
        Title = "Apply Emote Changer",
        Description = "Apply After Type Name Emote",
        Callback = function()
            local hasAnyEmote = false
            for i = 1, 12 do
                if currentEmotes[i] ~= "" or selectEmotes[i] ~= "" then
                    hasAnyEmote = true; break
                end
            end

            if not hasAnyEmote then
                Fluent:Notify({ Title = "Emote Changer", Content = "Please Type Emote Name", Duration = 3 })
                return
            end

            local function normalize(name)
                return name:gsub("%s+", ""):lower()
            end

            local function isValidEmote(emoteName)
                if emoteName == "" then return false end
                local normalized = normalize(emoteName)
                local folder = ReplicatedStorage:FindFirstChild("Items")
                if folder then folder = folder:FindFirstChild("Emotes") end
                if folder then
                    for _, mod in ipairs(folder:GetChildren()) do
                        if mod:IsA("ModuleScript") and normalize(mod.Name) == normalized then
                            return true
                        end
                    end
                end
                return false
            end

            for i = 1, 12 do
                local cv = isValidEmote(currentEmotes[i])
                local sv = isValidEmote(selectEmotes[i])
                emoteEnabled[i] = cv and sv and (currentEmotes[i]:lower() ~= selectEmotes[i]:lower())
            end

            Fluent:Notify({ Title = "Emote Changer", Content = "Update Emote Changer", Duration = 5 })
        end
    })

    Tabs.Visuals:AddButton({
        Title = "Reset All Emotes",
        Description = "Emote All Reset",
        Callback = function()
            for i = 1, 12 do
                currentEmotes[i] = ""
                selectEmotes[i] = ""
                emoteEnabled[i] = false
                if currentEmoteInputs[i] and currentEmoteInputs[i].SetValue then
                    currentEmoteInputs[i]:SetValue("")
                end
                if selectEmoteInputs[i] and selectEmoteInputs[i].SetValue then
                    selectEmoteInputs[i]:SetValue("")
                end
            end
            Fluent:Notify({ Title = "Emote Changer", Content = "Reset All Emote", Duration = 3 })
        end
    })
end

-- ==============================
-- LEGACY SECTION
-- ==============================
Tabs.Visuals:AddParagraph({
    Title = "Emote Changer (Legacy)",
    Content = "Working Only Legacy Evade"
})

if IS_LEGACY then
    local pendingEmoteChanges = {}
    local blockRemote = false
    local hookInstalled = false

    local function InstallLegacyHook()
        local Event = ReplicatedStorage:FindFirstChild("Events")
            and ReplicatedStorage.Events:FindFirstChild("Emote")
        if not Event or hookInstalled then return end
        pcall(function()
            local mt = getrawmetatable(game)
            local old = mt.__namecall
            setreadonly(mt, false)
            mt.__namecall = function(self, ...)
                local method = getnamecallmethod()
                local args = {...}
                if method == "FireServer" and self == Event then
                    local emoteNum = tonumber(args[1])
                    if blockRemote and emoteNum and emoteNum >= 1 and emoteNum <= 8 then
                        local tag = player.Character and player.Character:GetAttribute("Tag")
                        local name = pendingEmoteChanges[emoteNum]
                            or player:GetAttribute("Emote" .. emoteNum)
                        if tag and name then
                            firesignal(
                                ReplicatedStorage.Events.Character.Emote.OnClientEvent,
                                tag, name
                            )
                        end
                        return nil
                    end
                end
                return old(self, ...)
            end
            setreadonly(mt, true)
            hookInstalled = true
        end)
    end

    local emoteValues = {}
    local items = ReplicatedStorage:FindFirstChild("Items")
    if items and items:FindFirstChild("Emotes") then
        for _, v in pairs(items.Emotes:GetChildren()) do
            table.insert(emoteValues, v.Name)
        end
    end

    for i = 1, 8 do
        Tabs.Visuals:AddDropdown("LegacyEmoteSlot" .. i, {
            Title = "Emote Slot " .. i,
            Values = emoteValues,
            Multi = false,
            Default = nil,
            Callback = function(v)
                pendingEmoteChanges[i] = v
            end
        })
    end

    Tabs.Visuals:AddButton({
        Title = "Apply All Emotes (Legacy)",
        Description = "Only Legacy Evade",
        Callback = function()
            blockRemote = true
            for i, v in pairs(pendingEmoteChanges) do
                player:SetAttribute("Emote" .. i, v)
            end
            InstallLegacyHook()
            Fluent:Notify({ Title = "Emote Changer", Content = "Applied (Legacy)", Duration = 3 })
        end
    })
else
    Tabs.Visuals:AddParagraph({
        Title = "Didnt In Legacy Evade",
        Content = "PlaceId Not 96537472072550\nLegacy Mode Off System"
    })
end

-- 360 Hop Script (Fluent)
local HopEnabled = false
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local keyConnA = nil
local keyConnD = nil
local rotateThread = nil
local isRotating = false

local ROTATE_TIME = 0.18  -- วินาที (ปรับได้)

local function rotateCharacter(degrees)
    if isRotating then return end

    local character = LocalPlayer.Character
    if not character then return end

    local rootPart = character:FindFirstChild("HumanoidRootPart")
    if not rootPart then return end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    if humanoid:GetState() == Enum.HumanoidStateType.Dead then return end

    isRotating = true

    -- คำนวณแบ่งการหมุนออกเป็น step ย่อยๆ
    local totalRotated = 0
    local targetDegrees = degrees
    local startTime = tick()

    if rotateThread then
        rotateThread:Disconnect()
        rotateThread = nil
    end

    rotateThread = RunService.Heartbeat:Connect(function(dt)
        if not isRotating then
            rotateThread:Disconnect()
            rotateThread = nil
            return
        end

        local character2 = LocalPlayer.Character
        local rootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")
        if not rootPart2 then
            isRotating = false
            rotateThread:Disconnect()
            rotateThread = nil
            return
        end

        local elapsed = tick() - startTime
        local progress = math.min(elapsed / ROTATE_TIME, 1)

        -- easing quad out
        local eased = 1 - (1 - progress) ^ 2

        local totalShouldRotate = targetDegrees * eased
        local delta = totalShouldRotate - totalRotated
        totalRotated = totalShouldRotate

        -- หมุนแค่ Y axis โดยไม่แตะ position เลย
        -- แยก position กับ rotation ออกจากกัน
        local pos = rootPart2.CFrame.Position
        local _, currentY, _ = rootPart2.CFrame:ToEulerAnglesYXZ()

        rootPart2.CFrame = CFrame.new(pos)
            * CFrame.Angles(0, currentY + math.rad(delta), 0)

        if progress >= 1 then
            isRotating = false
            rotateThread:Disconnect()
            rotateThread = nil
        end
    end)
end

Tabs.TestSystem:AddToggle("360HopToggle", {
    Title = "360 Emote Hop",
    Description = "Press A / D To Working",
    Default = false,
    Callback = function(Value)
        HopEnabled = Value

        if HopEnabled then
            Fluent:Notify({ Title = "System", Content = "360 Hop Activated!", Duration = 3 })

            if keyConnA then keyConnA:Disconnect(); keyConnA = nil end
            if keyConnD then keyConnD:Disconnect(); keyConnD = nil end

            keyConnA = UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if gameProcessed then return end
                if not HopEnabled then return end
                if input.KeyCode == Enum.KeyCode.A then
                    rotateCharacter(180)
                end
            end)

            keyConnD = UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if gameProcessed then return end
                if not HopEnabled then return end
                if input.KeyCode == Enum.KeyCode.D then
                    rotateCharacter(180)
                end
            end)

        else
            HopEnabled = false
            isRotating = false

            if rotateThread then
                rotateThread:Disconnect()
                rotateThread = nil
            end
            if keyConnA then keyConnA:Disconnect(); keyConnA = nil end
            if keyConnD then keyConnD:Disconnect(); keyConnD = nil end

            Fluent:Notify({ Title = "System", Content = "360 Hop Deactivated.", Duration = 3 })
        end
    end
})

-- Pixel Surf Script (Fluent)
local PixelSurfEnabled = false
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local surfThread = nil
local isOnWall = false
local jumpHeld = false
local wallNormal = nil
local jumpConn = nil
local jumpReleaseConn = nil

local WALL_CHECK_DIST = 3.5

local function getRootPart()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid()
    local char = LocalPlayer.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function isNearWall(rootPart)
    local rayParams = RaycastParams.new()
    rayParams.FilterDescendantsInstances = { LocalPlayer.Character }
    rayParams.FilterType = Enum.RaycastFilterType.Exclude

    local directions = {
        rootPart.CFrame.LookVector,
        -rootPart.CFrame.LookVector,
        rootPart.CFrame.RightVector,
        -rootPart.CFrame.RightVector,
    }

    for _, dir in ipairs(directions) do
        local result = workspace:Raycast(
            rootPart.Position,
            dir * WALL_CHECK_DIST,
            rayParams
        )
        if result then
            return true, result.Normal
        end
    end

    return false, nil
end

Tabs.TestSystem:AddToggle("PixelSurfToggle", {
    Title = "Pixel Surf",
    Description = "Hold Spacebar And Touch Wall And Walk",
    Default = false,
    Callback = function(Value)
        PixelSurfEnabled = Value

        if PixelSurfEnabled then
            Fluent:Notify({ Title = "System", Content = "Pixel Surf Activated!", Duration = 3 })

            isOnWall = false
            jumpHeld = false
            wallNormal = nil

            jumpConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if gameProcessed then return end
                if input.KeyCode == Enum.KeyCode.Space then
                    jumpHeld = true
                end
            end)

            jumpReleaseConn = UserInputService.InputEnded:Connect(function(input, gameProcessed)
                if input.KeyCode == Enum.KeyCode.Space then
                    jumpHeld = false
                    if isOnWall then
                        isOnWall = false
                        wallNormal = nil
                        local humanoid = getHumanoid()
                        if humanoid then
                            humanoid.PlatformStand = false
                        end
                    end
                end
            end)

            surfThread = RunService.Heartbeat:Connect(function()
                if not PixelSurfEnabled then return end

                local rootPart = getRootPart()
                local humanoid = getHumanoid()
                if not rootPart or not humanoid then return end
                if humanoid:GetState() == Enum.HumanoidStateType.Dead then
                    isOnWall = false
                    return
                end

                local nearWall, normal = isNearWall(rootPart)
                local state = humanoid:GetState()
                local inAir = state == Enum.HumanoidStateType.Freefall
                    or state == Enum.HumanoidStateType.Jumping

                if inAir and nearWall and jumpHeld and not isOnWall then
                    isOnWall = true
                    wallNormal = normal
                end

                if isOnWall then
                    if not nearWall then
                        isOnWall = false
                        wallNormal = nil
                        humanoid.PlatformStand = false
                        return
                    end

                    humanoid.PlatformStand = true

                    local moveDir = humanoid.MoveDirection

                    if moveDir.Magnitude > 0.1 then
                        local surfDir = (moveDir - wallNormal * moveDir:Dot(wallNormal)).Unit
                        -- แก้: ความเร็วไต่ตาม WalkSpeed จริงของตัวละคร ไม่จำกัด
                        rootPart.AssemblyLinearVelocity = surfDir * humanoid.WalkSpeed
                    else
                        rootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    end

                    if normal then
                        wallNormal = normal
                    end
                end
            end)

        else
            PixelSurfEnabled = false
            isOnWall = false
            jumpHeld = false
            wallNormal = nil

            local humanoid = getHumanoid()
            if humanoid then
                humanoid.PlatformStand = false
            end

            if surfThread then surfThread:Disconnect(); surfThread = nil end
            if jumpConn then jumpConn:Disconnect(); jumpConn = nil end
            if jumpReleaseConn then jumpReleaseConn:Disconnect(); jumpReleaseConn = nil end

            Fluent:Notify({ Title = "System", Content = "Pixel Surf Deactivated.", Duration = 3 })
        end
    end
})

local function _turnbind()
    local VIM = game:GetService("VirtualInputManager")
    local UIS = game:GetService("UserInputService")
    local RS  = game:GetService("RunService")
    local LP  = game:GetService("Players").LocalPlayer
    local L   = Enum.KeyCode.Left
    local R   = Enum.KeyCode.Right
    local KA  = Enum.KeyCode.A
    local KD  = Enum.KeyCode.D
    local f,b,f2,b2 = false,false,false,false
    local c,c2 = nil,nil

    local function pr(k,h,on)
        if on and not h then VIM:SendKeyEvent(true,k,false,game) return true end
        if not on and h then VIM:SendKeyEvent(false,k,false,game) return false end
        return h
    end
    local function ok()
        local ch = LP.Character
        if not ch then return false end
        local hm = ch:FindFirstChildOfClass("Humanoid")
        return hm and hm.Health > 0
    end
    local function sN()
        if f then VIM:SendKeyEvent(false,L,false,game) f=false end
        if b then VIM:SendKeyEvent(false,R,false,game) b=false end
        if c then c:Disconnect() c=nil end
    end
    local function sB()
        if f2 then VIM:SendKeyEvent(false,R,false,game) f2=false end
        if b2 then VIM:SendKeyEvent(false,L,false,game) b2=false end
        if c2 then c2:Disconnect() c2=nil end
    end

    Tabs.TestSystem:AddToggle("TurnbindToggle",{
        Title="Turnbind",
        Description="Hold A | D",
        Default=false,
        Callback=function(on)
            if on then
                sB()
                if Toggles and Toggles["BackTurnbindToggle"] then
                    Toggles["BackTurnbindToggle"]:SetValue(false)
                end
                c=RS.Heartbeat:Connect(function()
                    if not ok() then return end
                    f=pr(L,f,UIS:IsKeyDown(KA))
                    b=pr(R,b,UIS:IsKeyDown(KD))
                end)
            else sN() end
        end
    })

    Tabs.TestSystem:AddToggle("BackTurnbindToggle",{
        Title="Backwards Turnbind",
        Description="A = Right | D = Left",
        Default=false,
        Callback=function(on)
            if on then
                sN()
                if Toggles and Toggles["TurnbindToggle"] then
                    Toggles["TurnbindToggle"]:SetValue(false)
                end
                c2=RS.Heartbeat:Connect(function()
                    if not ok() then return end
                    f2=pr(R,f2,UIS:IsKeyDown(KA))
                    b2=pr(L,b2,UIS:IsKeyDown(KD))
                end)
            else sB() end
        end
    })
end
_turnbind()

Tabs.Discord:AddButton({
    Title = "Teleport To Spawn",
    Description = "Teleport To Spawnpoint",
    Callback = function()
        local Players = game:GetService("Players")
        local LocalPlayer = Players.LocalPlayer
        local char = LocalPlayer.Character
        if not char then return end

        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end

        -- หา SpawnLocation
        local spawn = workspace:FindFirstChildOfClass("SpawnLocation")

        -- ถ้าไม่เจอใน workspace ตรงๆ ให้ค้นหาลึกลงไป
        if not spawn then
            for _, v in ipairs(workspace:GetDescendants()) do
                if v:IsA("SpawnLocation") then
                    spawn = v
                    break
                end
            end
        end

        if spawn then
            hrp.CFrame = CFrame.new(
                spawn.Position + Vector3.new(0, 5, 0)
            )
        else
            -- fallback: ไปที่ Vector3.zero ถ้าไม่มี SpawnLocation
            hrp.CFrame = CFrame.new(0, 5, 0)
        end
    end
})

SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)
InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)
Window:SelectTab(1)

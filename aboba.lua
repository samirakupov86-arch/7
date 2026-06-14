-- ULTRA HUB | PHONE VERSION | FIXED FONTS FOR DELTA
local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "UltraHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- КНОПКА МЕНЮ ✅ ВНИЗУ ПО ЦЕНТРУ
local menuBtn = Instance.new("TextButton")
menuBtn.Size = UDim2.new(0, 70, 0, 70)
menuBtn.Position = UDim2.new(0.5, -35, 0.92, -35)
menuBtn.AnchorPoint = Vector2.new(0.5, 0.5)
menuBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
menuBtn.BorderSizePixel = 0
menuBtn.Text = "✅"
menuBtn.TextColor3 = Color3.new(1, 1, 1)
menuBtn.TextSize = 35
menuBtn.Font = Enum.Font.SourceSansBold
menuBtn.ZIndex = 100
menuBtn.Parent = gui

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(1, 0)
btnCorner.Parent = menuBtn

-- ГЛАВНОЕ МЕНЮ
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 340, 0, 440)
mainFrame.Position = UDim2.new(0.5, -170, 0.5, -220)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.ZIndex = 50
mainFrame.Parent = gui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 15)
frameCorner.Parent = mainFrame

-- ЗАГОЛОВОК
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, 0, 0, 45)
header.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
header.Text = "ULTRA HUB | PHONE"
header.TextColor3 = Color3.new(1, 1, 1)
header.TextSize = 22
header.Font = Enum.Font.SourceSansBold
header.Parent = mainFrame

-- КНОПКА ЗАКРЫТИЯ
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 40, 0, 40)
closeBtn.Position = UDim2.new(1, -45, 0, 2)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.TextSize = 22
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.Parent = mainFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 10)
closeCorner.Parent = closeBtn

-- ВКЛАДКИ
local tabBtns = {}
local tabs = {}

local tabNames = {"ПОЛЕТ", "ФЛИНГ", "ESP", "ЦВЕТ"}
for i, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.24, 0, 0, 36)
    btn.Position = UDim2.new(0.005 + (i-1)*0.2475, 0, 0, 47)
    btn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    btn.BackgroundTransparency = 0.5
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextScaled = true
    btn.Font = Enum.Font.SourceSansBold
    btn.Parent = mainFrame
    tabBtns[name] = btn
    
    local frame = Instance.new("ScrollingFrame")
    frame.Size = UDim2.new(1, 0, 1, -90)
    frame.Position = UDim2.new(0, 0, 0, 87)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.ScrollBarThickness = 0
    frame.CanvasSize = UDim2.new(0, 0, 0, 350)
    frame.Visible = (i == 1)
    frame.ZIndex = 55
    frame.Parent = mainFrame
    tabs[name] = frame
end

tabBtns["ПОЛЕТ"].BackgroundTransparency = 0.2

for name, btn in pairs(tabBtns) do
    btn.MouseButton1Click:Connect(function()
        for _, t in pairs(tabs) do t.Visible = false end
        for _, b in pairs(tabBtns) do b.BackgroundTransparency = 0.5 end
        tabs[name].Visible = true
        btn.BackgroundTransparency = 0.2
    end)
end

-- ФУНКЦИИ ЭЛЕМЕНТОВ
local function makeToggle(parent, y, text, callback)
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(0.94, 0, 0, 48)
    bg.Position = UDim2.new(0.03, 0, 0, y)
    bg.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    bg.BorderSizePixel = 0
    bg.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = bg
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.58, 0, 1, 0)
    lbl.Position = UDim2.new(0.04, 0, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.new(1, 1, 1)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextSize = 16
    lbl.Font = Enum.Font.SourceSansBold
    lbl.Parent = bg
    
    local tgl = Instance.new("TextButton")
    tgl.Size = UDim2.new(0, 75, 0, 35)
    tgl.Position = UDim2.new(1, -85, 0, 6)
    tgl.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    tgl.BorderSizePixel = 0
    tgl.Text = "ВЫКЛ"
    tgl.TextColor3 = Color3.new(1, 1, 1)
    tgl.TextSize = 14
    tgl.Font = Enum.Font.SourceSansBold
    tgl.Parent = bg
    
    local tglCorner = Instance.new("UICorner")
    tglCorner.CornerRadius = UDim.new(0, 10)
    tglCorner.Parent = tgl
    
    local state = false
    tgl.MouseButton1Click:Connect(function()
        state = not state
        if state then
            tgl.Text = "ВКЛ"
            tgl.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        else
            tgl.Text = "ВЫКЛ"
            tgl.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        end
        callback(state)
    end)
end

local function makeSlider(parent, y, text, min, max, def, callback)
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(0.94, 0, 0, 65)
    bg.Position = UDim2.new(0.03, 0, 0, y)
    bg.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    bg.BorderSizePixel = 0
    bg.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = bg
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.9, 0, 0, 24)
    lbl.Position = UDim2.new(0.04, 0, 0, 4)
    lbl.BackgroundTransparency = 1
    lbl.Text = text .. ": " .. def
    lbl.TextColor3 = Color3.new(1, 1, 1)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextSize = 15
    lbl.Font = Enum.Font.SourceSansBold
    lbl.Parent = bg
    
    local track = Instance.new("Frame")
    track.Size = UDim2.new(0.92, 0, 0, 22)
    track.Position = UDim2.new(0.04, 0, 0, 35)
    track.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    track.BorderSizePixel = 0
    track.Parent = bg
    
    local trackCorner = Instance.new("UICorner")
    trackCorner.CornerRadius = UDim.new(0, 10)
    trackCorner.Parent = track
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((def-min)/(max-min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    fill.BorderSizePixel = 0
    fill.Parent = track
    
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 10)
    fillCorner.Parent = fill
    
    local val = def
    local function update(input)
        local pct = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        val = math.floor(min + (max - min) * pct)
        fill.Size = UDim2.new(pct, 0, 1, 0)
        lbl.Text = text .. ": " .. val
        callback(val)
    end
    
    track.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            update(i)
        end
    end)
    
    track.InputChanged:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement then
            update(i)
        end
    end)
end

-- ВИРТУАЛЬНЫЙ ДЖОЙСТИК
local joyActive = false
local joyDir = Vector2.new(0, 0)
local joyCenter = nil
local joyRad = 55

local joyBg = Instance.new("ImageButton")
joyBg.Size = UDim2.new(0, 110, 0, 110)
joyBg.Position = UDim2.new(0.08, 0, 0.72, 0)
joyBg.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
joyBg.BackgroundTransparency = 0.65
joyBg.BorderSizePixel = 0
joyBg.Image = ""
joyBg.Visible = false
joyBg.ZIndex = 80
joyBg.Parent = gui

local joyBgCorner = Instance.new("UICorner")
joyBgCorner.CornerRadius = UDim.new(1, 0)
joyBgCorner.Parent = joyBg

local joyKnob = Instance.new("TextButton")
joyKnob.Size = UDim2.new(0, 45, 0, 45)
joyKnob.Position = UDim2.new(0.5, -22, 0.5, -22)
joyKnob.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
joyKnob.BackgroundTransparency = 0.2
joyKnob.BorderSizePixel = 0
joyKnob.Text = ""
joyKnob.ZIndex = 81
joyKnob.Parent = joyBg

local joyKnobCorner = Instance.new("UICorner")
joyKnobCorner.CornerRadius = UDim.new(1, 0)
joyKnobCorner.Parent = joyKnob

joyBg.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        joyActive = true
        joyCenter = Vector2.new(joyBg.AbsolutePosition.X + 55, joyBg.AbsolutePosition.Y + 55)
    end
end)

joyBg.InputChanged:Connect(function(input)
    if joyActive and input.UserInputType == Enum.UserInputType.Touch then
        local delta = Vector2.new(input.Position.X, input.Position.Y) - joyCenter
        local dist = math.min(delta.Magnitude, joyRad)
        local dir = delta.Unit
        joyDir = dir * (dist / joyRad)
        joyKnob.Position = UDim2.new(0.5, joyDir.X * joyRad - 22, 0.5, joyDir.Y * joyRad - 22)
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        joyActive = false
        joyDir = Vector2.new(0, 0)
        joyKnob.Position = UDim2.new(0.5, -22, 0.5, -22)
    end
end)

-- ОСНОВНАЯ ЛОГИКА
local flying = false
local flinging = false
local espOn = false
local flySpeed = 60
local flingPower = 200
local flingRadius = 40

local flyLoop, flingLoop, espLoop, bodyVel, noclipLoop = nil, nil, nil, nil, nil
local espBoxes = {}

local function getChar()
    local c = player.Character
    if not c or not c.Parent then return nil end
    local h = c:FindFirstChild("Humanoid")
    local r = c:FindFirstChild("HumanoidRootPart")
    if not h or not r or h.Health <= 0 then return nil end
    return c, h, r
end

-- НОКЛИП
local function noclip(on)
    if noclipLoop then noclipLoop:Disconnect() end
    if on then
        noclipLoop = game:GetService("RunService").Heartbeat:Connect(function()
            local c = getChar()
            if c then
                for _, p in pairs(c:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end)
    end
end

-- ПОЛЁТ
local function startFly()
    local _, _, rp = getChar()
    if not rp then return end
    if bodyVel then bodyVel:Destroy() end
    bodyVel = Instance.new("BodyVelocity")
    bodyVel.MaxForce = Vector3.new(1e8, 1e8, 1e8)
    bodyVel.Parent = rp
    noclip(true)
end

local function stopFly()
    noclip(false)
    if bodyVel then bodyVel:Destroy(); bodyVel = nil end
    local _, h, _ = getChar()
    if h then
        h.PlatformStand = false
        h:ChangeState(Enum.HumanoidStateType.Landed)
    end
end

local function startFlyLoop()
    if flyLoop then flyLoop:Disconnect() end
    flyLoop = game:GetService("RunService").Heartbeat:Connect(function()
        if not flying then return end
        local _, _, rp = getChar()
        if not rp then stopFly(); flying = false; joyBg.Visible = false; return end
        if (not bodyVel or not bodyVel.Parent) and rp then
            bodyVel = Instance.new("BodyVelocity")
            bodyVel.MaxForce = Vector3.new(1e8, 1e8, 1e8)
            bodyVel.Parent = rp
        end
        local cam = workspace.CurrentCamera
        if cam and rp then
            local move = Vector3.new(joyDir.X * flySpeed, -joyDir.Y * flySpeed, 0)
            local vel = cam.CFrame.RightVector * move.X + cam.CFrame.UpVector * move.Y
            if bodyVel then bodyVel.Velocity = vel end
        end
        if rp then rp.AssemblyAngularVelocity = Vector3.new(0, 0, 0) end
    end)
end

-- ФЛИНГ
local function flingAll()
    local _, _, myRp = getChar()
    if not myRp then return end
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= player then
            local c = p.Character
            if c and c.Parent then
                local rp = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso")
                if rp and (rp.Position - myRp.Position).Magnitude <= flingRadius then
                    pcall(function()
                        local bv = Instance.new("BodyVelocity")
                        bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
                        bv.Velocity = (rp.Position - myRp.Position).Unit * flingPower + Vector3.new(0, flingPower*0.4, 0)
                        bv.Parent = rp
                        task.delay(0.35, function() if bv and bv.Parent then bv:Destroy() end end)
                    end)
                end
            end
        end
    end
end

-- ESP
local function updateEsp()
    local cam = workspace.CurrentCamera
    if not cam then return end
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= player then
            local c = p.Character
            if c and c.Parent then
                local rp = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso")
                if rp then
                    if not espBoxes[p] then
                        local box = Instance.new("BoxHandleAdornment")
                        box.Size = Vector3.new(3, 4.5, 2)
                        box.Color3 = Color3.fromRGB(255, 0, 0)
                        box.Transparency = 0.35
                        box.AlwaysOnTop = true
                        box.Adornee = rp
                        box.Parent = gui
                        espBoxes[p] = box
                    end
                end
            end
        end
    end
end

local function stopEsp()
    for _, box in pairs(espBoxes) do pcall(function() box:Destroy() end) end
    espBoxes = {}
end

-- ЗАПОЛНЯЕМ ВКЛАДКИ
makeToggle(tabs["ПОЛЕТ"], 8, "РЕЖИМ ПОЛЕТА", function(s)
    flying = s
    if s then startFly(); startFlyLoop(); joyBg.Visible = true
    else stopFly(); joyBg.Visible = false end
end)

makeSlider(tabs["ПОЛЕТ"], 65, "СКОРОСТЬ", 25, 180, 60, function(v) flySpeed = v end)

makeToggle(tabs["ФЛИНГ"], 8, "ФЛИНГ ИГРОКОВ", function(s)
    flinging = s
    if s then flingLoop = game:GetService("RunService").Heartbeat:Connect(flingAll)
    else if flingLoop then flingLoop:Disconnect() end end
end)

makeSlider(tabs["ФЛИНГ"], 65, "СИЛА", 80, 400, 200, function(v) flingPower = v end)
makeSlider(tabs["ФЛИНГ"], 140, "РАДИУС", 15, 70, 40, function(v) flingRadius = v end)

makeToggle(tabs["ESP"], 8, "ESP БОКСЫ", function(s)
    espOn = s
    if s then espLoop = game:GetService("RunService").RenderStepped:Connect(updateEsp)
    else if espLoop then espLoop:Disconnect() end; stopEsp() end
end)

-- ВКЛАДКА ЦВЕТ
local colorFrame = tabs["ЦВЕТ"]
local themeLabel = Instance.new("TextLabel")
themeLabel.Size = UDim2.new(0.94, 0, 0, 30)
themeLabel.Position = UDim2.new(0.03, 0, 0, 10)
themeLabel.BackgroundTransparency = 1
themeLabel.Text = "ЦВЕТ МЕНЮ"
themeLabel.TextColor3 = Color3.new(1, 1, 1)
themeLabel.TextXAlignment = Enum.TextXAlignment.Left
themeLabel.TextSize = 18
themeLabel.Font = Enum.Font.SourceSansBold
themeLabel.Parent = colorFrame

local colors = {
    Color3.fromRGB(0, 200, 0),
    Color3.fromRGB(255, 50, 50),
    Color3.fromRGB(0, 130, 255),
    Color3.fromRGB(255, 180, 0),
    Color3.fromRGB(180, 0, 255),
    Color3.fromRGB(255, 255, 255),
}

local colorNames = {"GREEN","RED","BLUE","ORANGE","PURPLE","WHITE"}

for i, clr in ipairs(colors) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 50, 0, 50)
    btn.Position = UDim2.new(0.03 + ((i-1)%3)*0.31, 0, 0, 55 + math.floor((i-1)/3)*60)
    btn.BackgroundColor3 = clr
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.Font = Enum.Font.SourceSansBold
    btn.Parent = colorFrame
    
    local crn = Instance.new("UICorner")
    crn.CornerRadius = UDim.new(0, 12)
    crn.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        menuBtn.BackgroundColor3 = clr
        header.BackgroundColor3 = clr
        for _, b in pairs(tabBtns) do b.BackgroundColor3 = clr end
    end)
end

-- ОТКРЫТИЕ/ЗАКРЫТИЕ МЕНЮ
menuBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
end)

closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
end)

-- ПЕРЕТАСКИВАНИЕ КНОПКИ
local dragOn, dragStart, startPos = false, nil, nil
menuBtn.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch then
        dragOn = true
        dragStart = i.Position
        startPos = menuBtn.Position
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(i)
    if dragOn and i.UserInputType == Enum.UserInputType.Touch then
        local d = i.Position - dragStart
        local nx = math.clamp(startPos.X.Offset + d.X, 10, gui.AbsoluteSize.X - 80)
        local ny = math.clamp(startPos.Y.Offset + d.Y, 60, gui.AbsoluteSize.Y - 80)
        menuBtn.Position = UDim2.new(0, nx, 0, ny)
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch then dragOn = false end
end)

-- РЕСПАВН
player.CharacterAdded:Connect(function()
    task.wait(0.5)
    if flying then startFly(); startFlyLoop(); joyBg.Visible = true end
    if espOn then stopEsp(); espLoop = game:GetService("RunService").RenderStepped:Connect(updateEsp) end
end)

print("ULTRA HUB LOADED")

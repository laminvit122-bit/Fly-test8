--========================================--
--        FLY V1.1 BY DEVSCRIPTS           --
--     ИСПРАВЛЕННАЯ ВЕРСИЯ (РАБОЧАЯ)       --
--========================================--

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local cam = workspace.CurrentCamera
local humanoid = char:WaitForChild("Humanoid")

-- НАСТРОЙКИ
local flyEnabled = false
local speed = 40
local minSpeed = 5
local maxSpeed = 200
local isMinimized = false
local scriptActive = true
local colorMenuOpen = false

-- ===== СОХРАНЕНИЕ ЦВЕТА =====
local savedColor = Color3.fromRGB(10, 10, 30)
if _G.FlyV1_Color then
    savedColor = _G.FlyV1_Color
end

local function saveColor(color)
    _G.FlyV1_Color = color
end

-- Удаляем старый GUI
local oldGui = player.PlayerGui:FindFirstChild("FlyV1_DevScripts")
if oldGui then oldGui:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FlyV1_DevScripts"
screenGui.Parent = player.PlayerGui
screenGui.ResetOnSpawn = false

-- ========================================--
--         ЭКРАН ЗАГРУЗКИ (6 СЕК)          --
-- ========================================--

local loadFrame = Instance.new("Frame")
loadFrame.Size = UDim2.new(0, 280, 0, 160)
loadFrame.Position = UDim2.new(0.5, -140, 0.5, -80)
loadFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 25)
loadFrame.BackgroundTransparency = 0.05
loadFrame.BorderSizePixel = 0
loadFrame.ZIndex = 999
loadFrame.Parent = screenGui

local loadCorner = Instance.new("UICorner")
loadCorner.CornerRadius = UDim.new(0, 18)
loadCorner.Parent = loadFrame

local loadBorder = Instance.new("Frame")
loadBorder.Size = UDim2.new(1, 6, 1, 6)
loadBorder.Position = UDim2.new(0, -3, 0, -3)
loadBorder.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
loadBorder.BackgroundTransparency = 0.85
loadBorder.BorderSizePixel = 0
loadBorder.Parent = loadFrame

local borderCorner = Instance.new("UICorner")
borderCorner.CornerRadius = UDim.new(0, 18)
borderCorner.Parent = loadBorder

local loadIcon = Instance.new("TextLabel")
loadIcon.Size = UDim2.new(0, 40, 0, 40)
loadIcon.Position = UDim2.new(0.5, -20, 0.15, 0)
loadIcon.BackgroundTransparency = 1
loadIcon.Text = "✈️"
loadIcon.TextColor3 = Color3.fromRGB(150, 100, 255)
loadIcon.TextScaled = true
loadIcon.Font = Enum.Font.GothamBold
loadIcon.Parent = loadFrame

local loadText = Instance.new("TextLabel")
loadText.Size = UDim2.new(1, 0, 0, 28)
loadText.Position = UDim2.new(0, 0, 0.35, 0)
loadText.BackgroundTransparency = 1
loadText.Text = "ЗАГРУЗКА"
loadText.TextColor3 = Color3.fromRGB(200, 200, 255)
loadText.TextScaled = true
loadText.Font = Enum.Font.GothamBold
loadText.Parent = loadFrame

local countdownText = Instance.new("TextLabel")
countdownText.Size = UDim2.new(1, 0, 0, 40)
countdownText.Position = UDim2.new(0, 0, 0.55, 0)
countdownText.BackgroundTransparency = 1
countdownText.Text = "6"
countdownText.TextColor3 = Color3.fromRGB(255, 50, 50)
countdownText.TextScaled = true
countdownText.Font = Enum.Font.GothamBold
countdownText.Parent = loadFrame

local progressBg = Instance.new("Frame")
progressBg.Size = UDim2.new(0.7, 0, 0, 6)
progressBg.Position = UDim2.new(0.15, 0, 0.82, 0)
progressBg.BackgroundColor3 = Color3.fromRGB(30, 30, 60)
progressBg.BorderSizePixel = 0
progressBg.Parent = loadFrame
local progCorner = Instance.new("UICorner")
progCorner.CornerRadius = UDim.new(1, 0)
progCorner.Parent = progressBg

local progressFill = Instance.new("Frame")
progressFill.Size = UDim2.new(0, 0, 1, 0)
progressFill.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
progressFill.BorderSizePixel = 0
progressFill.Parent = progressBg
local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(1, 0)
fillCorner.Parent = progressFill

local devText = Instance.new("TextLabel")
devText.Size = UDim2.new(1, 0, 0, 14)
devText.Position = UDim2.new(0, 0, 0.92, 0)
devText.BackgroundTransparency = 1
devText.Text = "by DevScripts"
devText.TextColor3 = Color3.fromRGB(100, 100, 150)
devText.TextScaled = true
devText.Font = Enum.Font.Gotham
devText.TextTransparency = 0.5
devText.Parent = loadFrame

-- ===== АНИМАЦИЯ ЗАГРУЗКИ =====
local totalTime = 6
local startTime = tick()

spawn(function()
    while tick() - startTime < totalTime do
        local elapsed = tick() - startTime
        local progress = elapsed / totalTime
        local remaining = math.ceil(totalTime - elapsed)
        
        if remaining >= 0 then
            countdownText.Text = tostring(remaining)
        end
        
        progressFill.Size = UDim2.new(progress, 0, 1, 0)
        
        -- МЕНЯЕМ ЦВЕТА
        if remaining >= 4 then
            -- КРАСНЫЙ (6-5)
            countdownText.TextColor3 = Color3.fromRGB(255, 50, 50)
            progressFill.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        elseif remaining >= 2 then
            -- ЖЁЛТЫЙ (4-3)
            countdownText.TextColor3 = Color3.fromRGB(255, 200, 50)
            progressFill.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
        else
            -- ЗЕЛЁНЫЙ (2-1)
            countdownText.TextColor3 = Color3.fromRGB(50, 255, 50)
            progressFill.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
        end
        
        wait(0.05)
    end
    
    countdownText.Text = "0"
    progressFill.Size = UDim2.new(1, 0, 1, 0)
    countdownText.TextColor3 = Color3.fromRGB(50, 255, 50)
    progressFill.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
    
    wait(0.3)
    loadFrame:Destroy()
    CreateMainGUI()
end)

-- ========================================--
--         ГЛАВНЫЙ GUI                     --
-- ========================================--

function CreateMainGUI()
    -- ===== ПЕРЕМЕННАЯ ДЛЯ ТЕКУЩЕГО ПЕРСОНАЖА =====
    local currentChar = player.Character
    local currentRoot = currentChar and currentChar:FindFirstChild("HumanoidRootPart")
    local currentHumanoid = currentChar and currentChar:FindFirstChild("Humanoid")
    
    -- Функция обновления персонажа (после смерти)
    local function updateCharacter()
        currentChar = player.Character
        if currentChar then
            currentRoot = currentChar:FindFirstChild("HumanoidRootPart")
            currentHumanoid = currentChar:FindFirstChild("Humanoid")
            if currentRoot then root = currentRoot end
            if currentHumanoid then humanoid = currentHumanoid end
        end
    end
    
    player.CharacterAdded:Connect(function(newChar)
        wait(0.5)
        updateCharacter()
        if flyEnabled then
            -- Если полёт был включён, пересоздаём BodyPosition
            if bodyPosition then bodyPosition:Destroy() end
            bodyPosition = Instance.new("BodyPosition")
            bodyPosition.MaxForce = Vector3.new(1e9, 1e9, 1e9)
            bodyPosition.P = 8000
            bodyPosition.D = 2000
            bodyPosition.Parent = root
            root.Velocity = Vector3.new(0, 0, 0)
        end
    end)

    -- ===== ОСНОВНОЕ ОКНО =====
    local container = Instance.new("Frame")
    container.Size = UDim2.new(0, 200, 0, 210)
    container.Position = UDim2.new(0, 10, 1, -220)
    container.BackgroundColor3 = savedColor
    container.BackgroundTransparency = 0.15
    container.BorderSizePixel = 0
    container.ClipsDescendants = true
    container.Active = true
    container.Draggable = true
    container.Parent = screenGui

    local containerCorner = Instance.new("UICorner")
    containerCorner.CornerRadius = UDim.new(0, 16)
    containerCorner.Parent = container

    local border = Instance.new("Frame")
    border.Size = UDim2.new(1, 6, 1, 6)
    border.Position = UDim2.new(0, -3, 0, -3)
    border.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    border.BackgroundTransparency = 0.9
    border.BorderSizePixel = 0
    border.Parent = container

    local borderCorner2 = Instance.new("UICorner")
    borderCorner2.CornerRadius = UDim.new(0, 16)
    borderCorner2.Parent = border

    -- ===== ЗАГОЛОВОК =====
    local titleBar = Instance.new("Frame")
    titleBar.Size = UDim2.new(1, 0, 0, 32)
    titleBar.Position = UDim2.new(0, 0, 0, 0)
    titleBar.BackgroundTransparency = 1
    titleBar.Parent = container

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(0.5, 0, 1, 0)
    title.Position = UDim2.new(0, 8, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = "FLY V1.1"
    title.TextColor3 = Color3.fromRGB(200, 200, 255)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = titleBar

    -- ===== КНОПКА КИСТОЧКА (цвет меню) =====
    local colorBtn = Instance.new("TextButton")
    colorBtn.Size = UDim2.new(0, 28, 0, 28)
    colorBtn.Position = UDim2.new(0, 8, 0, 2)
    colorBtn.BackgroundColor3 = Color3.fromRGB(200, 150, 50)
    colorBtn.BackgroundTransparency = 0.2
    colorBtn.Text = "🎨"
    colorBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    colorBtn.TextScaled = true
    colorBtn.Font = Enum.Font.GothamBold
    colorBtn.BorderSizePixel = 0
    colorBtn.Parent = titleBar
    local colorCorner = Instance.new("UICorner")
    colorCorner.CornerRadius = UDim.new(0, 6)
    colorCorner.Parent = colorBtn

    -- ===== КРЕСТИК =====
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 28, 0, 28)
    closeBtn.Position = UDim2.new(1, -34, 0, 2)
    closeBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
    closeBtn.BackgroundTransparency = 0.2
    closeBtn.Text = "✕"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.TextScaled = true
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.BorderSizePixel = 0
    closeBtn.Parent = titleBar
    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 6)
    closeCorner.Parent = closeBtn

    -- ===== СВЁРНУТЬ =====
    local minBtn = Instance.new("TextButton")
    minBtn.Size = UDim2.new(0, 28, 0, 28)
    minBtn.Position = UDim2.new(1, -66, 0, 2)
    minBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 100)
    minBtn.BackgroundTransparency = 0.2
    minBtn.Text = "−"
    minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    minBtn.TextScaled = true
    minBtn.Font = Enum.Font.GothamBold
    minBtn.BorderSizePixel = 0
    minBtn.Parent = titleBar
    local minCorner = Instance.new("UICorner")
    minCorner.CornerRadius = UDim.new(0, 6)
    minCorner.Parent = minBtn

    -- ===== ВЫБОР ЦВЕТА (ВЫПАДАЮЩЕЕ МЕНЮ) =====
    local colorMenu = Instance.new("Frame")
    colorMenu.Size = UDim2.new(0, 180, 0, 40)
    colorMenu.Position = UDim2.new(0, 10, 1, -30)
    colorMenu.BackgroundColor3 = Color3.fromRGB(10, 10, 30)
    colorMenu.BackgroundTransparency = 0.15
    colorMenu.BorderSizePixel = 0
    colorMenu.Visible = false
    colorMenu.Parent = screenGui

    local colorMenuCorner = Instance.new("UICorner")
    colorMenuCorner.CornerRadius = UDim.new(0, 12)
    colorMenuCorner.Parent = colorMenu

    -- Пресеты цветов для меню
    local menuColors = {
        Color3.fromRGB(10, 10, 30),   -- тёмно-синий
        Color3.fromRGB(30, 10, 30),   -- тёмно-фиолетовый
        Color3.fromRGB(10, 30, 30),   -- тёмно-зелёный
        Color3.fromRGB(30, 30, 10),   -- тёмно-жёлтый
        Color3.fromRGB(30, 10, 10),   -- тёмно-красный
        Color3.fromRGB(20, 20, 20),   -- чёрный
        Color3.fromRGB(40, 20, 60),   -- сиреневый
        Color3.fromRGB(60, 20, 20),   -- бордовый
    }

    for i, color in ipairs(menuColors) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 20, 0, 20)
        btn.Position = UDim2.new(0.03 + (i-1) * 0.12, 0, 0.25, 0)
        btn.BackgroundColor3 = color
        btn.BackgroundTransparency = 0.2
        btn.Text = ""
        btn.BorderSizePixel = 0
        btn.Parent = colorMenu
        
        local btnCorner2 = Instance.new("UICorner")
        btnCorner2.CornerRadius = UDim.new(1, 0)
        btnCorner2.Parent = btn
        
        btn.MouseButton1Click:Connect(function()
            container.BackgroundColor3 = color
            saveColor(color)
            colorMenu.Visible = false
            colorMenuOpen = false
        end)
    end

    -- ===== КНОПКА ВКЛ/ВЫКЛ =====
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0.8, 0, 0, 36)
    toggleBtn.Position = UDim2.new(0.1, 0, 0.25, 0)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 90)
    toggleBtn.Text = "▶ ВКЛЮЧИТЬ"
    toggleBtn.TextColor3 = Color3.fromRGB(200, 200, 255)
    toggleBtn.TextScaled = true
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.BorderSizePixel = 0
    toggleBtn.Parent = container

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 10)
    btnCorner.Parent = toggleBtn

    -- ===== СКОРОСТЬ =====
    local speedFrame = Instance.new("Frame")
    speedFrame.Size = UDim2.new(0.8, 0, 0, 30)
    speedFrame.Position = UDim2.new(0.1, 0, 0.48, 0)
    speedFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 55)
    speedFrame.BorderSizePixel = 0
    speedFrame.Parent = container
    local speedCorner = Instance.new("UICorner")
    speedCorner.CornerRadius = UDim.new(0, 8)
    speedCorner.Parent = speedFrame

    local speedLabel = Instance.new("TextLabel")
    speedLabel.Size = UDim2.new(0.45, 0, 1, 0)
    speedLabel.Position = UDim2.new(0, 5, 0, 0)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "⚡ Скорость"
    speedLabel.TextColor3 = Color3.fromRGB(180, 180, 230)
    speedLabel.TextScaled = true
    speedLabel.Font = Enum.Font.Gotham
    speedLabel.TextXAlignment = Enum.TextXAlignment.Left
    speedLabel.Parent = speedFrame

    local speedValue = Instance.new("TextBox")
    speedValue.Size = UDim2.new(0.35, 0, 1, 0)
    speedValue.Position = UDim2.new(0.6, 0, 0, 0)
    speedValue.BackgroundColor3 = Color3.fromRGB(15, 15, 45)
    speedValue.TextColor3 = Color3.fromRGB(255, 255, 255)
    speedValue.Text = "40"
    speedValue.TextScaled = true
    speedValue.Font = Enum.Font.GothamBold
    speedValue.BorderSizePixel = 0
    speedValue.ClearTextOnFocus = false
    speedValue.Parent = speedFrame
    local valCorner = Instance.new("UICorner")
    valCorner.CornerRadius = UDim.new(0, 6)
    valCorner.Parent = speedValue

    -- ===== СТАТУС =====
    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 10, 0, 10)
    dot.Position = UDim2.new(0.85, 0, 0.88, 0)
    dot.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    dot.BorderSizePixel = 0
    dot.Parent = container
    local dotCorner = Instance.new("UICorner")
    dotCorner.CornerRadius = UDim.new(1, 0)
    dotCorner.Parent = dot

    local dotGlow = Instance.new("Frame")
    dotGlow.Size = UDim2.new(1, 16, 1, 16)
    dotGlow.Position = UDim2.new(0, -8, 0, -8)
    dotGlow.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    dotGlow.BackgroundTransparency = 0.7
    dotGlow.BorderSizePixel = 0
    dotGlow.Parent = dot
    local glowCorner = Instance.new("UICorner")
    glowCorner.CornerRadius = UDim.new(1, 0)
    glowCorner.Parent = dotGlow

    -- ===== МАЛЕНЬКИЙ КВАДРАТ =====
    local miniBox = Instance.new("Frame")
    miniBox.Size = UDim2.new(0, 50, 0, 50)
    miniBox.Position = UDim2.new(0, 10, 1, -60)
    miniBox.BackgroundColor3 = savedColor
    miniBox.BackgroundTransparency = 0.2
    miniBox.BorderSizePixel = 0
    miniBox.Visible = false
    miniBox.Active = true
    miniBox.Draggable = true
    miniBox.Parent = screenGui

    local miniCorner = Instance.new("UICorner")
    miniCorner.CornerRadius = UDim.new(0, 12)
    miniCorner.Parent = miniBox

    local miniBorder = Instance.new("Frame")
    miniBorder.Size = UDim2.new(1, 4, 1, 4)
    miniBorder.Position = UDim2.new(0, -2, 0, -2)
    miniBorder.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    miniBorder.BackgroundTransparency = 0.85
    miniBorder.BorderSizePixel = 0
    miniBorder.Parent = miniBox
    local miniBorderCorner = Instance.new("UICorner")
    miniBorderCorner.CornerRadius = UDim.new(0, 12)
    miniBorderCorner.Parent = miniBorder

    local miniText = Instance.new("TextLabel")
    miniText.Size = UDim2.new(1, 0, 1, 0)
    miniText.BackgroundTransparency = 1
    miniText.Text = "✈️"
    miniText.TextColor3 = Color3.fromRGB(200, 200, 255)
    miniText.TextScaled = true
    miniText.Font = Enum.Font.GothamBold
    miniText.Parent = miniBox

    -- ===== ЛОГИКА ПОЛЁТА =====
    local bodyPosition = Instance.new("BodyPosition")
    bodyPosition.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    bodyPosition.P = 8000
    bodyPosition.D = 2000

    local isMoving = false

    local function checkMovement()
        if flyEnabled and root and humanoid then
            local vel = root.Velocity
            local spd = math.sqrt(vel.X^2 + vel.Z^2)
            if spd > 2 then
                isMoving = true
            else
                isMoving = false
            end
        end
    end

    local function toggleFly()
        flyEnabled = not flyEnabled
        if flyEnabled then
            -- ОБНОВЛЯЕМ ПЕРСОНАЖА (на случай смерти)
            updateCharacter()
            if root then
                bodyPosition.Parent = root
                root.Velocity = Vector3.new(0, 0, 0)
            else
                flyEnabled = false
                return
            end
            toggleBtn.Text = "⏹ ВЫКЛЮЧИТЬ"
            toggleBtn.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
            dot.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
            dotGlow.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
            miniText.TextColor3 = Color3.fromRGB(100, 255, 100)
        else
            bodyPosition:Destroy()
            toggleBtn.Text = "▶ ВКЛЮЧИТЬ"
            toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 90)
            dot.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
            dotGlow.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
            miniText.TextColor3 = Color3.fromRGB(200, 200, 255)
            isMoving = false
        end
    end

    toggleBtn.MouseButton1Click:Connect(toggleFly)

    game:GetService("UserInputService").InputBegan:Connect(function(input)
        if input.KeyCode == Enum.KeyCode.F then
            toggleFly()
        end
    end)

    speedValue.FocusLost:Connect(function()
        local newSpeed = tonumber(speedValue.Text)
        if newSpeed then
            newSpeed = math.clamp(newSpeed, minSpeed, maxSpeed)
            speed = newSpeed
            speedValue.Text = tostring(speed)
        else
            speedValue.Text = tostring(speed)
        end
    end)

    -- ===== ОТКРЫТИЕ МЕНЮ ЦВЕТА =====
    colorBtn.MouseButton1Click:Connect(function()
        colorMenuOpen = not colorMenuOpen
        colorMenu.Visible = colorMenuOpen
    end)

    -- ===== СВЁРТЫВАНИЕ =====
    local function minimize()
        isMinimized = true
        container.Visible = false
        miniBox.Visible = true
        colorMenu.Visible = false
        colorMenuOpen = false
    end

    local function maximize()
        isMinimized = false
        container.Visible = true
        miniBox.Visible = false
    end

    minBtn.MouseButton1Click:Connect(minimize)
    miniBox.MouseButton1Click:Connect(maximize)

    -- ===== ЗАКРЫТИЕ =====
    closeBtn.MouseButton1Click:Connect(function()
        scriptActive = false
        if flyEnabled then
            bodyPosition:Destroy()
        end
        container:Destroy()
        miniBox:Destroy()
        colorMenu:Destroy()
        screenGui:Destroy()
    end)

    -- ===== ОСНОВНОЙ ЦИКЛ =====
    game:GetService("RunService").Heartbeat:Connect(function()
        if not scriptActive then return end
        if not flyEnabled or not root or bodyPosition.Parent == nil then return end
        
        checkMovement()
        
        if isMoving then
            local camLook = cam.CFrame.LookVector
            local direction = Vector3.new(camLook.X, 0, camLook.Z).Unit
            local targetPos = root.Position + direction * speed * 0.5
            boodyPosition.Position = targetPos
            
            local lookTarget = root.Position + direction * 10
            root.CFrame = CFrame.new(root.Position, lookTarget)
        else
            bodyPosition.Position = root.Position
        end
    end)

    -- ===== ПУЛЬСАЦИЯ =====
    spawn(function()
        while scriptActive and wait(0.5) do
            if not flyEnabled then
                dotGlow.BackgroundTransparency = 0.7 + math.sin(tick() * 3) * 0.2
            else
                dotGlow.BackgroundTransparency = 0.3 + math.sin(tick() * 5) * 0.2
            end
        end
    end)

    -- ===== ПОЯВЛЕНИЕ =====
    container.BackgroundTransparency = 1
for i = 1, 20 do
        container.BackgroundTransparency = 1 - (i / 20) * 0.85
        container.Position = UDim2.new(0, 10, 1, -220 + (20 - i) * 0.5)
        wait(0.015)
    end
    container.BackgroundTransparency = 0.15
    container.Position = UDim2.new(0, 10, 1, -220)

    print("✅ FLY V1.1 ЗАГРУЖЕН")
end

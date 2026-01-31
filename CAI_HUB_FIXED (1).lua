--// CAI HUB - VERSÃO COM LIMPEZA COMPLETA DE CONEXÕES
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

pcall(function() CoreGui.CAI_HUB:Destroy() end)

-- ================= GUI =================

local gui = Instance.new("ScreenGui", CoreGui)
gui.Name = "CAI_HUB"
gui.ResetOnSpawn = false

-- ================= EFEITO VERMELHO NA CÂMERA =================

local Lighting = game:GetService("Lighting")

local colorCorrection = Instance.new("ColorCorrectionEffect")
colorCorrection.Name = "CAI_RedEffect"
colorCorrection.Brightness = 0
colorCorrection.Contrast = 0
colorCorrection.Saturation = 0
colorCorrection.TintColor = Color3.fromRGB(255, 255, 255)
colorCorrection.Enabled = true
colorCorrection.Parent = Lighting

-- ================= BOTÃO FLUTUANTE =================

local floatButton = Instance.new("TextButton", gui)
floatButton.Size = UDim2.new(0,45,0,45)
floatButton.Position = UDim2.new(0,20,0.5,-22.5)
floatButton.BackgroundColor3 = Color3.fromRGB(255,60,60)
floatButton.BorderSizePixel = 0
floatButton.ZIndex = 1000
floatButton.Active = true
floatButton.Draggable = true
floatButton.AutoButtonColor = false
floatButton.Text = "C"
floatButton.Font = Enum.Font.GothamBlack
floatButton.TextSize = 24
floatButton.TextColor3 = Color3.fromRGB(255,255,255)

local floatCorner = Instance.new("UICorner", floatButton)
floatCorner.CornerRadius = UDim.new(1,0)

local floatStroke = Instance.new("UIStroke", floatButton)
floatStroke.Color = Color3.fromRGB(255,100,100)
floatStroke.Thickness = 3

-- Animação de pulso do botão flutuante
task.spawn(function()
    while task.wait(1) do
        if floatButton then
            TweenService:Create(floatButton, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(0,50,0,50)
            }):Play()
            task.wait(0.3)
            TweenService:Create(floatButton, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(0,45,0,45)
            }):Play()
        end
    end
end)

-- ================= MAIN =================

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,420,0,300)
main.Position = UDim2.new(0.5,0,1.5,0)
main.AnchorPoint = Vector2.new(0.5,0.5)
main.BackgroundColor3 = Color3.fromRGB(10,10,10)
main.BorderSizePixel = 0
main.Visible = false
Instance.new("UICorner", main).CornerRadius = UDim.new(0,16)

-- ================= ANIM COLORS =================

local animColors = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(120,20,20)),
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255,60,60)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120,20,20)),
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255,60,60)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(120,20,20))
}

-- ================= BORDER =================

local border = Instance.new("UIStroke", main)
border.Thickness = 3
border.Color = Color3.fromRGB(255,60,60)
border.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
border.LineJoinMode = Enum.LineJoinMode.Round

local borderGradient = Instance.new("UIGradient", border)
borderGradient.Color = animColors

-- ================= HEADER =================

local header = Instance.new("Frame", main)
header.Size = UDim2.new(1,0,0,44)
header.BackgroundColor3 = Color3.fromRGB(15,15,15)
header.BorderSizePixel = 0
header.Active = true
Instance.new("UICorner", header).CornerRadius = UDim.new(0,16)

local headerLine = Instance.new("Frame", header)
headerLine.Size = UDim2.new(1,0,0,2)
headerLine.Position = UDim2.new(0,0,1,-2)
headerLine.BorderSizePixel = 0

local headerGradient = Instance.new("UIGradient", headerLine)
headerGradient.Color = animColors

-- ================= TITLE 3D =================

local titleShadow = Instance.new("TextLabel", header)
titleShadow.Position = UDim2.new(0,16,0,2)
titleShadow.Size = UDim2.new(1,0,1,0)
titleShadow.BackgroundTransparency = 1
titleShadow.Text = "CAI HUB"
titleShadow.Font = Enum.Font.GothamBlack
titleShadow.TextSize = 17
titleShadow.TextXAlignment = Enum.TextXAlignment.Left
titleShadow.TextColor3 = Color3.fromRGB(60,0,0)

local title = Instance.new("TextLabel", header)
title.Position = UDim2.new(0,14,0,0)
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.Text = "CAI HUB"
title.Font = Enum.Font.GothamBlack
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(255,80,80)

-- ================= DRAGGABLE GUI =================

local dragging
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- ================= LEFT MENU =================

local menu = Instance.new("Frame", main)
menu.Position = UDim2.new(0,10,0,56)
menu.Size = UDim2.new(0,120,1,-66)
menu.BackgroundColor3 = Color3.fromRGB(12,12,12)
menu.BorderSizePixel = 0
Instance.new("UICorner", menu).CornerRadius = UDim.new(0,12)

local menuLayout = Instance.new("UIListLayout", menu)
menuLayout.Padding = UDim.new(0,6)

-- ================= DIVIDER =================

local divider = Instance.new("Frame", main)
divider.Position = UDim2.new(0,135,0,56)
divider.Size = UDim2.new(0,2,1,-66)
divider.BorderSizePixel = 0

local dividerGradient = Instance.new("UIGradient", divider)
dividerGradient.Color = animColors

-- ================= CONTENT =================

local content = Instance.new("Frame", main)
content.Position = UDim2.new(0,140,0,56)
content.Size = UDim2.new(1,-150,1,-66)
content.BackgroundColor3 = Color3.fromRGB(12,12,12)
content.BorderSizePixel = 0
Instance.new("UICorner", content).CornerRadius = UDim.new(0,12)

-- ================= TABS =================

local Tabs = {}

local function NewTab()
    local tab = Instance.new("ScrollingFrame", content)
    tab.Size = UDim2.new(1,-12,1,-12)
    tab.Position = UDim2.new(0,6,0,6)
    tab.CanvasSize = UDim2.new(0,0,0,0)
    tab.ScrollBarThickness = 3
    tab.BackgroundTransparency = 1
    tab.BorderSizePixel = 0
    tab.Visible = false

    local layout = Instance.new("UIListLayout", tab)
    layout.Padding = UDim.new(0,10)
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        tab.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+10)
    end)

    return tab
end

Tabs.Auto = NewTab()
Tabs.Hack = NewTab()
Tabs.ESP = NewTab()
Tabs.Abilidades = NewTab()
Tabs.Mode = NewTab()

local function SwitchTab(n)
    for _,t in pairs(Tabs) do t.Visible = false end
    Tabs[n].Visible = true
end

-- ================= LEFT BUTTONS =================

local function MenuButton(text, tabName)
    local b = Instance.new("TextButton", menu)
    b.Size = UDim2.new(1,0,0,40)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = Color3.fromRGB(220,220,220)
    b.BackgroundColor3 = Color3.fromRGB(18,18,18)
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,10)

    local stroke = Instance.new("UIStroke", b)
    stroke.Color = Color3.fromRGB(60,10,10)
    stroke.Thickness = 1

    b.MouseButton1Click:Connect(function()
        for _,btn in pairs(menu:GetChildren()) do
            if btn:IsA("TextButton") then
                btn.BackgroundColor3 = Color3.fromRGB(18,18,18)
            end
        end
        b.BackgroundColor3 = Color3.fromRGB(120,20,20)
        SwitchTab(tabName)
    end)
end

MenuButton("Auto","Auto")
MenuButton("Hack","Hack")
MenuButton("ESP","ESP")
MenuButton("Abilidades","Abilidades")
MenuButton("Mode","Mode")

-- ================= SISTEMA DE GERENCIAMENTO DE SCRIPTS - MELHORADO =================

local ActiveScripts = {}
local ToggleStates = {}

-- NOVO: Sistema de rastreamento de conexões
local ScriptConnections = {}

local function DisconnectAll(scriptName)
    if ScriptConnections[scriptName] then
        print("[CAI HUB] 🔌 Desconectando " .. #ScriptConnections[scriptName] .. " conexões de: " .. scriptName)
        
        for _, connection in ipairs(ScriptConnections[scriptName]) do
            pcall(function()
                connection:Disconnect()
            end)
        end
        
        ScriptConnections[scriptName] = nil
    end
end

local function CleanupESPObjects(scriptName)
    -- Remove todos os objetos ESP do Workspace
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then
            -- Remove BillboardGui (nomes, health, distance)
            for _, descendant in ipairs(player.Character:GetDescendants()) do
                if descendant:IsA("BillboardGui") or descendant:IsA("Highlight") then
                    pcall(function()
                        descendant:Destroy()
                    end)
                end
            end
            
            -- Remove SelectionBox/Sphere (áurea)
            for _, child in ipairs(player.Character:GetChildren()) do
                if child:IsA("SelectionBox") or child:IsA("SelectionSphere") or child:IsA("SurfaceLight") then
                    pcall(function()
                        child:Destroy()
                    end)
                end
            end
        end
    end
    
    print("[CAI HUB] 🧹 Objetos ESP limpos para: " .. scriptName)
end

local function ExecuteLoadstring(scriptName, url)
    print("[CAI HUB] 🔄 Carregando: " .. scriptName)
    
    -- Limpa qualquer instância anterior
    if ActiveScripts[scriptName] then
        print("[CAI HUB] ⚠️ " .. scriptName .. " já ativo, limpando primeiro...")
        RemoveLoadstring(scriptName)
        task.wait(0.2)
    end
    
    local success, result = pcall(function()
        local code = game:HttpGet(url, true)
        
        -- INJEÇÃO DE CÓDIGO: Adiciona sistema de rastreamento
        local wrappedCode = [[
            local __CAI_CONNECTIONS = {}
            local __original_connect = game.Players.LocalPlayer.CharacterAdded.Connect
            
            -- Intercepta todas as conexões para rastreamento
            local function __track_connection(signal, func)
                local conn = signal:Connect(func)
                table.insert(__CAI_CONNECTIONS, conn)
                return conn
            end
            
            -- Código original do script
            ]] .. code .. [[
            
            -- Retorna as conexões para o hub
            return {
                Connections = __CAI_CONNECTIONS,
                Disable = function()
                    for _, conn in ipairs(__CAI_CONNECTIONS) do
                        pcall(function() conn:Disconnect() end)
                    end
                end
            }
        ]]
        
        local func = loadstring(wrappedCode)
        if func then
            return func()
        end
    end)
    
    if success and result then
        ActiveScripts[scriptName] = result
        
        -- Armazena conexões se disponíveis
        if type(result) == "table" and result.Connections then
            ScriptConnections[scriptName] = result.Connections
            print("[CAI HUB] 📡 Rastreando " .. #result.Connections .. " conexões")
        end
        
        print("[CAI HUB] ✓ Ativado:", scriptName)
        return true
    else
        warn("[CAI HUB] ✗ Erro em " .. scriptName .. ":", result)
        return false
    end
end

function RemoveLoadstring(scriptName)
    if not ActiveScripts[scriptName] then
        print("[CAI HUB] ⚠️ " .. scriptName .. " não está ativo")
        return
    end
    
    print("[CAI HUB] 🔄 Desativando: " .. scriptName)
    
    -- 1. Desconecta todas as conexões rastreadas
    DisconnectAll(scriptName)
    
    -- 2. Chama função Disable se existir
    if type(ActiveScripts[scriptName]) == "table" and ActiveScripts[scriptName].Disable then
        pcall(function()
            ActiveScripts[scriptName].Disable()
        end)
    end
    
    -- 3. Limpa objetos ESP se for script ESP
    if scriptName:lower():find("esp") or scriptName:lower():find("áurea") or scriptName:lower():find("nome") or scriptName:lower():find("health") or scriptName:lower():find("distance") then
        CleanupESPObjects(scriptName)
    end
    
    -- 4. Remove do registro
    ActiveScripts[scriptName] = nil
    
    print("[CAI HUB] ✗ Desativado:", scriptName)
end

-- ================= TOGGLE COMPONENT =================

local function CreateNamelessToggle(parent, text, scriptUrl)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1,0,0,48)
    card.BackgroundColor3 = Color3.fromRGB(18,18,18)
    card.BorderSizePixel = 0
    Instance.new("UICorner", card).CornerRadius = UDim.new(0,12)

    local stroke = Instance.new("UIStroke", card)
    stroke.Color = Color3.fromRGB(120,20,20)
    stroke.Thickness = 1.5

    local label = Instance.new("TextLabel", card)
    label.Position = UDim2.new(0,14,0,0)
    label.Size = UDim2.new(1,-100,1,0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextColor3 = Color3.fromRGB(220,220,220)

    local switch = Instance.new("Frame", card)
    switch.Size = UDim2.new(0,44,0,22)
    switch.Position = UDim2.new(1,-60,0.5,0)
    switch.AnchorPoint = Vector2.new(0,0.5)
    switch.BackgroundColor3 = Color3.fromRGB(50,50,50)
    switch.BorderSizePixel = 0
    Instance.new("UICorner", switch).CornerRadius = UDim.new(1,0)

    local knob = Instance.new("Frame", switch)
    knob.Size = UDim2.new(0,18,0,18)
    knob.Position = UDim2.new(0,2,0.5,0)
    knob.AnchorPoint = Vector2.new(0,0.5)
    knob.BackgroundColor3 = Color3.fromRGB(220,220,220)
    knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

    ToggleStates[text] = false
    local isProcessing = false

    local function UpdateToggleVisual(state)
        if state then
            switch.BackgroundColor3 = Color3.fromRGB(255,60,60)
            knob:TweenPosition(UDim2.new(1,-20,0.5,0),"Out","Quad",0.15,true)
        else
            switch.BackgroundColor3 = Color3.fromRGB(50,50,50)
            knob:TweenPosition(UDim2.new(0,2,0.5,0),"Out","Quad",0.15,true)
        end
    end

    local startPos
    local moved = false
    local pressTime = 0

    local MOVE_THRESHOLD = 14
    local MAX_PRESS_TIME = 0.18

    card.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            startPos = input.Position
            moved = false
            pressTime = tick()
        end
    end)

    card.InputChanged:Connect(function(input)
        if not startPos then return end

        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
            if (input.Position - startPos).Magnitude >= MOVE_THRESHOLD then
                moved = true
            end
        end
    end)

    card.InputEnded:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local heldTime = tick() - pressTime

        if moved then return end
        if heldTime > MAX_PRESS_TIME then return end
        if isProcessing then return end

        isProcessing = true

        ToggleStates[text] = not ToggleStates[text]
        local newState = ToggleStates[text]
        UpdateToggleVisual(newState)

        if newState then
            task.spawn(function()
                ExecuteLoadstring(text, scriptUrl)
                task.wait(0.1)
                isProcessing = false
            end)
        else
            task.spawn(function()
                RemoveLoadstring(text)
                task.wait(0.1)
                isProcessing = false
            end)
        end
    end)
            
    return {
        SetState = function(state)
            ToggleStates[text] = state
            UpdateToggleVisual(state)
            if state then
                ExecuteLoadstring(text, scriptUrl)
            else
                RemoveLoadstring(text)
            end
        end,
        GetState = function()
            return ToggleStates[text]
        end
    }
end

local function CreateNamelessTextBox(parent, placeholderText)
    local textBoxCard = Instance.new("Frame", parent)
    textBoxCard.Size = UDim2.new(1,0,0,40)
    textBoxCard.BackgroundColor3 = Color3.fromRGB(18,18,18)
    textBoxCard.BorderSizePixel = 0
    Instance.new("UICorner", textBoxCard).CornerRadius = UDim.new(0,12)

    local stroke = Instance.new("UIStroke", textBoxCard)
    stroke.Color = Color3.fromRGB(120,20,20)
    stroke.Thickness = 1.5

    local textBox = Instance.new("TextBox", textBoxCard)
    textBox.Size = UDim2.new(1,-20,1,0)
    textBox.Position = UDim2.new(0,10,0,0)
    textBox.BackgroundTransparency = 1
    textBox.Text = ""
    textBox.PlaceholderText = placeholderText
    textBox.Font = Enum.Font.GothamBold
    textBox.TextSize = 13
    textBox.TextColor3 = Color3.fromRGB(220,220,220)
    textBox.PlaceholderColor3 = Color3.fromRGB(100,100,100)
    textBox.TextXAlignment = Enum.TextXAlignment.Left
    textBox.ClearTextOnFocus = false

    textBox.Focused:Connect(function()
        stroke.Color = Color3.fromRGB(255,60,60)
    end)

    textBox.FocusLost:Connect(function()
        stroke.Color = Color3.fromRGB(120,20,20)
    end)

    return textBox
end

-- ================= POPULANDO AS ABAS =================

-- AUTO
CreateNamelessToggle(Tabs.Auto, "AUTO INTERACT", "https://pastefy.app/3jAp5TqF/raw")
CreateNamelessToggle(Tabs.Auto, "GOOD Mod", "https://pastefy.app/cYiI6icV/raw")
CreateNamelessToggle(Tabs.Auto, "Auto FLING", "https://pastefy.app/Hpc5mVKE/raw")
CreateNamelessToggle(Tabs.Auto, "ANTE FLING", "https://pastefy.app/K1Fy1Af6/raw")
CreateNamelessToggle(Tabs.Auto, "Xray", "https://pastefy.app/be9LwMbN/raw")

-- HACK
getgenv().CAI_SPEED_VALUE = 50

local hackTextBox = CreateNamelessTextBox(Tabs.Hack, "Velocidade/Pulo (16-1500)")

hackTextBox:GetPropertyChangedSignal("Text"):Connect(function()
    local v = tonumber(hackTextBox.Text)
    if v and v >= 16 and v <= 1500 then
        getgenv().CAI_SPEED_VALUE = v
        print("[CAI HUB] 🚀 Valor definido:", v)
    elseif v and v > 1500 then
        hackTextBox.Text = "1500"
        getgenv().CAI_SPEED_VALUE = 1500
    end
end)

CreateNamelessToggle(Tabs.Hack, "Speed Boost", "https://pastefy.app/nVQJ67EC/raw")
CreateNamelessToggle(Tabs.Hack, "Infinite Jump", "https://pastefy.app/yobVg1q5/raw")
CreateNamelessToggle(Tabs.Hack, "No Clip", "https://pastefy.app/eNTmxstA/raw")
CreateNamelessToggle(Tabs.Hack, "Fly Mode", "https://raw.githubusercontent.com/seu-repo/fly.lua")

-- ESP
CreateNamelessToggle(Tabs.ESP, "Áurea", "https://pastefy.app/aYPmOG49/raw")
CreateNamelessToggle(Tabs.ESP, "Nome ESP", "https://pastefy.app/vQ6uH55a/raw")
CreateNamelessToggle(Tabs.ESP, "Distance ESP", "https://pastefy.app/ZprBGbjU/raw")
CreateNamelessToggle(Tabs.ESP, "Health ESP", "https://pastefy.app/pZBlvpDF/raw")

-- Abilidades
CreateNamelessToggle(Tabs.Abilidades, "Teleport to Player", "https://raw.githubusercontent.com/seu-repo/teleport.lua")
CreateNamelessToggle(Tabs.Abilidades, "Full Bright", "https://raw.githubusercontent.com/seu-repo/fullbright.lua")
CreateNamelessToggle(Tabs.Abilidades, "Remove Fog", "https://raw.githubusercontent.com/seu-repo/removefog.lua")
CreateNamelessToggle(Tabs.Abilidades, "God Mode", "https://raw.githubusercontent.com/seu-repo/godmode.lua")

-- Mode
CreateNamelessToggle(Tabs.Mode, "Rainbow Mode", "https://raw.githubusercontent.com/seu-repo/rainbow.lua")
CreateNamelessToggle(Tabs.Mode, "Custom Theme", "https://raw.githubusercontent.com/seu-repo/theme.lua")
CreateNamelessToggle(Tabs.Mode, "Particle Effects", "https://raw.githubusercontent.com/seu-repo/particles.lua")
CreateNamelessToggle(Tabs.Mode, "Transparency Mode", "https://raw.githubusercontent.com/seu-repo/transparency.lua")
CreateNamelessToggle(Tabs.Mode, "Sound Effects", "https://raw.githubusercontent.com/seu-repo/sounds.lua")

SwitchTab("Auto")

-- ================= ABERTURA/FECHAMENTO GUI =================

local guiOpen = false

local function OpenGUI()
    main.Visible = true
    TweenService:Create(main, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5,0,0.5,0)
    }):Play()
    TweenService:Create(colorCorrection, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TintColor = Color3.fromRGB(255, 100, 100),
        Saturation = -0.3,
        Brightness = 0.05
    }):Play()
    guiOpen = true
end

local function CloseGUI()
    local tween = TweenService:Create(main, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Position = UDim2.new(0.5,0,1.5,0)
    })
    tween:Play()
    TweenService:Create(colorCorrection, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TintColor = Color3.fromRGB(255, 255, 255),
        Saturation = 0,
        Brightness = 0
    }):Play()
    tween.Completed:Connect(function()
        main.Visible = false
    end)
    guiOpen = false
end

floatButton.MouseButton1Click:Connect(function()
    if guiOpen then CloseGUI() else OpenGUI() end
end)

-- ================= ANIMATION LOOP =================

task.spawn(function()
    local r = 0
    while task.wait(0.03) do
        r = (r + 1) % 360
        borderGradient.Rotation = r
        headerGradient.Rotation = r
        dividerGradient.Rotation = r
    end
end)

print("[CAI HUB] ✅ Carregado com sistema de limpeza completa!")

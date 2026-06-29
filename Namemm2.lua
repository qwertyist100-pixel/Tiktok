-- [[ PREMIUM MM2 GUI WITH KEY SYSTEM BY FANTOM ]] --
-- [[ HARDCORE MOBILE FIX FOR DELTA 2026 ]] --

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- БАЗА ДАННЫХ: Ключи
local ValidKeys = {}
for i = 1, 50 do
    local num = tostring(i)
    if i < 10 then num = "0" .. num end 
    ValidKeys["FANTOM-KEY-" .. num] = true
end

local Config = {
    ESP_Murder = false,
    ESP_Sheriff = false,
    ESP_Innocent = false,
    AimBot_Enabled = false,
    Aim_Smoothness = 0.15,
    MenuKey = Enum.KeyCode.F
}

if LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("FantomMM2_Premium") then
    LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("FantomMM2_Premium"):Destroy()
end

local UI = Instance.new("ScreenGui")
UI.Name = "FantomMM2_Premium"
UI.Parent = LocalPlayer:WaitForChild("PlayerGui")
UI.ResetOnSpawn = false

------------------------------------------------------------------------
-- [ ИНТЕРФЕЙС АВТОРИЗАЦИИ ]
------------------------------------------------------------------------
local KeyWindow = Instance.new("Frame")
KeyWindow.Name = "KeyWindow"
KeyWindow.Size = UDim2.new(0, 340, 0, 240)
KeyWindow.Position = UDim2.new(0.5, -170, 0.5, -120)
KeyWindow.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
KeyWindow.BorderSizePixel = 0
KeyWindow.Active = true
KeyWindow.Draggable = true
KeyWindow.Parent = UI

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 12)
KeyCorner.Parent = KeyWindow

local KeyStroke = Instance.new("UIStroke")
KeyStroke.Color = Color3.fromRGB(231, 76, 60)
KeyStroke.Thickness = 2
KeyStroke.Parent = KeyWindow

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "KEY SYSTEM // BY FANTOM"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.TextSize = 15
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.Parent = KeyWindow

local KeySubTitle = Instance.new("TextLabel")
KeySubTitle.Size = UDim2.new(1, 0, 0, 20)
KeySubTitle.Position = UDim2.new(0, 0, 0, 35)
KeySubTitle.BackgroundTransparency = 1
KeySubTitle.Text = "Вставьте ключ (проверит сам или нажмите ниже)"
KeySubTitle.TextColor3 = Color3.fromRGB(150, 150, 160)
KeySubTitle.TextSize = 11
KeySubTitle.Font = Enum.Font.Gotham
KeySubTitle.Parent = KeyWindow

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0, 260, 0, 40)
KeyInput.Position = UDim2.new(0.5, -130, 0, 80)
KeyInput.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
KeyInput.Text = ""
KeyInput.PlaceholderText = "Вставьте ключ сюда..."
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.PlaceholderColor3 = Color3.fromRGB(80, 80, 90)
KeyInput.Font = Enum.Font.Code
KeyInput.TextSize = 14
KeyInput.ClearTextOnFocus = false
KeyInput.Parent = KeyWindow

local KeyInputCorner = Instance.new("UICorner")
KeyInputCorner.CornerRadius = UDim.new(0, 6)
KeyInputCorner.Parent = KeyInput

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, 0, 0, 25)
StatusLabel.Position = UDim2.new(0, 0, 0, 130)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Ожидание ключа..."
StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
StatusLabel.TextSize = 12
StatusLabel.Font = Enum.Font.GothamMedium
StatusLabel.Parent = KeyWindow

local CheckBtn = Instance.new("TextButton")
CheckBtn.Size = UDim2.new(0, 260, 0, 40)
CheckBtn.Position = UDim2.new(0.5, -130, 0, 170)
CheckBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
CheckBtn.Text = "ПРОВЕРИТЬ ПРИНУДИТЕЛЬНО"
CheckBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckBtn.Font = Enum.Font.GothamBold
CheckBtn.TextSize = 12
CheckBtn.Parent = KeyWindow

local CheckCorner = Instance.new("UICorner")
CheckCorner.CornerRadius = UDim.new(0, 6)
CheckCorner.Parent = CheckBtn

------------------------------------------------------------------------
-- [ ГЛАВНОЕ МЕНЮ ЧИТА (СКРЫТО) ]
------------------------------------------------------------------------
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 380, 0, 450)
Main.Position = UDim2.new(0.5, -190, 0.5, -225)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Visible = false
Main.Parent = UI

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(231, 76, 60)
MainStroke.Thickness = 2.5
MainStroke.Parent = Main

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 45)
Header.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, 10)
HeaderFix.Position = UDim2.new(0, 0, 1, -10)
HeaderFix.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
HeaderFix.BorderSizePixel = 0
HeaderFix.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "MURDER MYSTERY 2  //  BY FANTOM"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 140, 0, 30)
ToggleBtn.Position = UDim2.new(0.5, -70, 0, -38)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
ToggleBtn.Text = "Открыть / Скрыть [F]"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 11
ToggleBtn.Visible = false
ToggleBtn.Parent = Main

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 6)
ToggleCorner.Parent = ToggleBtn

local MenuVisible = true
local function ToggleMenu()
    MenuVisible = not MenuVisible
    local targetSize = MenuVisible and UDim2.new(0, 380, 0, 450) or UDim2.new(0, 380, 0, 0)
    TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = targetSize}):Play()
    for _, item in pairs(Main:GetChildren()) do
        if item ~= ToggleBtn and item ~= MainCorner and item ~= MainStroke then
            item.Visible = MenuVisible
        end
    end
end

ToggleBtn.Activated:Connect(ToggleMenu)

local ScrollContainer = Instance.new("ScrollingFrame")
ScrollContainer.Size = UDim2.new(1, -20, 1, -85)
ScrollContainer.Position = UDim2.new(0, 10, 0, 55)
ScrollContainer.BackgroundTransparency = 1
ScrollContainer.CanvasSize = UDim2.new(0, 0, 0, 320)
ScrollContainer.ScrollBarThickness = 4
ScrollContainer.ScrollBarImageColor3 = Color3.fromRGB(231, 76, 60)
ScrollContainer.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 10)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = ScrollContainer

------------------------------------------------------------------------
-- [ ЖЕЛЕЗОБЕТОННЫЙ СКАНЕР АВТОРИЗАЦИИ ]
------------------------------------------------------------------------
local IsUnlocked = false

local function CleanString(str)
    -- Полная очистка от невидимого мусора эмуляторов, пробелов и переносов строк
    return str:gsub("%s+", ""):gsub("[%c%p]", "")
end

local function CheckTheKey()
    if IsUnlocked then return end
    
    local rawText = KeyInput.Text
    local cleanedKey = CleanString(rawText)
    
    -- Ищем совпадение ключа в нашей базе данных
    if ValidKeys[cleanedKey] then
        IsUnlocked = true
        KeyInput:ReleaseFocus()
        
        StatusLabel.TextColor3 = Color3.fromRGB(46, 204, 113)
        StatusLabel.Text = "Ключ принят! Запуск премиум меню..."
        CheckBtn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
        
        task.wait(0.4)
        KeyWindow:Destroy()
        Main.Visible = true
        ToggleBtn.Visible = true
    end
end

-- ФИКС ДЛЯ DELTA: Постоянный фоновый мониторинг текста (работает без задержек)
task.spawn(function()
    while not IsUnlocked and task.wait(0.1) do
        if #KeyInput.Text > 0 then
            CheckTheKey()
        end
    end
end)

-- ДОПОЛНИТЕЛЬНЫЙ КЛИК-ПЕРЕХВАТЧИК (Если Delta намертво вешает TextBox)
UserInputService.InputBegan:Connect(function(input, gpe)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        -- Проверяем, попал ли тап в область кнопки «Проверить принудительно»
        local guiObjects = LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(input.Position.X, input.Position.Y)
        for _, obj in pairs(guiObjects) do
            if obj == CheckBtn then
                CheckTheKey()
                if not IsUnlocked and #KeyInput.Text > 0 then
                    StatusLabel.TextColor3 = Color3.fromRGB(231, 76, 60)
                    StatusLabel.Text = "Неверный формат или чужой ключ!"
                end
            end
        end
    end
end)

------------------------------------------------------------------------
-- [ ФУНКЦИОНАЛ ЧИТА ]
------------------------------------------------------------------------
local function AddToggle(name, infoText, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -6, 0, 55)
    Frame.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    Frame.BorderSizePixel = 0
    Frame.Parent = ScrollContainer
    
    local FrameCorner = Instance.new("UICorner")
    FrameCorner.CornerRadius = UDim.new(0, 8)
    FrameCorner.Parent = Frame
    
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Size = UDim2.new(0.7, 0, 0.5, 0)
    TextLabel.Position = UDim2.new(0, 12, 0, 6)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = name
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextSize = 14
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Parent = Frame

    local SubLabel = Instance.new("TextLabel")
    SubLabel.Size = UDim2.new(0.7, 0, 0.5, 0)
    SubLabel.Position = UDim2.new(0, 12, 0, 26)
    SubLabel.BackgroundTransparency = 1
    SubLabel.Text = infoText
    SubLabel.TextColor3 = Color3.fromRGB(150, 150, 160)
    SubLabel.Font = Enum.Font.Gotham
    SubLabel.TextSize = 11
    SubLabel.TextXAlignment = Enum.TextXAlignment.Left
    SubLabel.Parent = Frame
    
    local Switch = Instance.new("TextButton")
    Switch.Size = UDim2.new(0, 50, 0, 26)
    Switch.Position = UDim2.new(1, -62, 0.5, -13)
    Switch.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    Switch.Text = ""
    Switch.Parent = Frame
    
    local SwitchCorner = Instance.new("UICorner")
    SwitchCorner.CornerRadius = UDim.new(1, 0)
    SwitchCorner.Parent = Switch
    
    local Circle = Instance.new("Frame")
    Circle.Size = UDim2.new(0, 20, 0, 20)
    Circle.Position = UDim2.new(0, 3, 0.5, -10)
    Circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Circle.Parent = Switch
    
    local CircleCorner = Instance.new("UICorner")
    CircleCorner.CornerRadius = UDim.new(1, 0)
    CircleCorner.Parent = Circle
    
    local state = false
    Switch.Activated:Connect(function()
        state = not state
        local targetPos = state and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10)
        local targetColor = state and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(40, 40, 50)
        
        TweenService:Create(Circle, TweenInfo.new(0.2), {Position = targetPos}):Play()
        TweenService:Create(Switch, TweenInfo.new(0.2), {BackgroundColor3 = targetColor}):Play()
        
        callback(state)
    end)
end

AddToggle("Подсветка Убийцы", "Подсвечивает маньяка красным цветом", function(state) Config.ESP_Murder = state end)
AddToggle("Подсветка Шерифа", "Подсвечивает копа синим цветом", function(state) Config.ESP_Sheriff = state end)
AddToggle("Подсветка Мирных", "Подсвечивает обычных граждан белым", function(state) Config.ESP_Innocent = state end)
AddToggle("Шериф Аимбот", "Авто-наведение на Шерифа (только для Убийцы)", function(state) Config.AimBot_Enabled = state end)

local function GetPlayerRole(player)
    if not player or not player:FindFirstChild("Backpack") then return "Innocent" end
    local character = player.Character
    if player.Backpack:FindFirstChild("Knife") or (character and character:FindFirstChild("Knife")) then return "Murder" end
    if player.Backpack:FindFirstChild("Gun") or (character and character:FindFirstChild("Gun")) then return "Sheriff" end
    return "Innocent"
end

local function IsLocalPlayerMurder()
    return GetPlayerRole(LocalPlayer) == "Murder"
end

local function ApplyHighlight(player, color)
    local char = player.Character
    if not char then return end
    local hl = char:FindFirstChild("Fantom_Highlight")
    if not hl then
        hl = Instance.new("Highlight")
        hl.Name = "Fantom_Highlight"
        hl.Parent = char
    end
    hl.FillColor = color
    hl.OutlineColor = Color3.fromRGB(0, 0, 0)
    hl.FillTransparency = 0.4
    hl.OutlineTransparency = 0.1
end

local function CleanHighlight(player)
    if player.Character then
        local hl = player.Character:FindFirstChild("Fantom_Highlight")
        if hl then hl:Destroy() end
    end
end

RunService.RenderStepped:Connect(function()
    if not Main.Visible then return end
    
    local CurrentSheriffPlayer = nil
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            pcall(function()
                if p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") and p.Character:FindFirstChildOfClass("Humanoid").Health > 0 then
                    local role = GetPlayerRole(p)
                    if role == "Murder" then
                        if Config.ESP_Murder then ApplyHighlight(p, Color3.fromRGB(231, 76, 60)) else CleanHighlight(p) end
                    elseif role == "Sheriff" then
                        CurrentSheriffPlayer = p
                        if Config.ESP_Sheriff then ApplyHighlight(p, Color3.fromRGB(52, 152, 219)) else CleanHighlight(p) end
                    elseif role == "Innocent" then
                        if Config.ESP_Innocent then ApplyHighlight(p, Color3.fromRGB(241, 242, 246)) else CleanHighlight(p) end
                    end
                else
                    CleanHighlight(p)
                end
            end)
        end
    end
    
    if Config.AimBot_Enabled and IsLocalPlayerMurder() and CurrentSheriffPlayer then
        local targetChar = CurrentSheriffPlayer.Character
        if targetChar and targetChar:FindFirstChild("Head") then
            local targetHead = targetChar.Head
            local humanoid = targetChar:FindFirstChildOfClass("Humanoid")
            if humanoid and humanoid.Health > 0 then
                local targetCFrame = CFrame.new(Camera.CFrame.Position, targetHead.Position)
                Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, Config.Aim_Smoothness)
            end
        end
    end
end)

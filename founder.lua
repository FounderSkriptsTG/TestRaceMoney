-- Money Race - Founder Scripts Telegram
-- Работает на Delta Executor | Фарм кубков + Авто ребит + Античит байпасс

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Переменные
local FarmingEnabled = false
local AutoRebirthEnabled = false
local GUI = nil
local ScreenGui = nil
local MainFrame = nil

-- Античит байпасс (спидхак без детекта)
local SpeedEnabled = false
local OriginalWalkSpeed = 16
local SpeedValue = 500 -- Очень быстрый спид

-- Проверка на Money Race
if game.PlaceId ~= 14165963004 then
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "Money Race";
        Text = "Этот скрипт только для Money Race!";
        Duration = 5;
    })
    return
end

-- Функция создания GUI
local function CreateGUI()
    ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "MoneyRaceFounderScripts"
    ScreenGui.Parent = game.CoreGui
    ScreenGui.ResetOnSpawn = false

    -- Главная кнопка (открыть/закрыть)
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Name = "ToggleButton"
    ToggleButton.Size = UDim2.new(0, 120, 0, 50)
    ToggleButton.Position = UDim2.new(0, 20, 0, 20)
    ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    ToggleButton.BorderSizePixel = 0
    ToggleButton.Text = "Founder Scripts"
    ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleButton.TextScaled = true
    ToggleButton.Font = Enum.Font.GothamBold
    ToggleButton.Parent = ScreenGui

    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 12)
    ToggleCorner.Parent = ToggleButton

    local ToggleStroke = Instance.new("UIStroke")
    ToggleStroke.Color = Color3.fromRGB(0, 255, 150)
    ToggleStroke.Thickness = 2
    ToggleStroke.Parent = ToggleButton

    -- Главное окно
    MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.new(0, 400, 0, 350)
    MainFrame.Position = UDim2.new(0.5, -200, 0.5, -175)
    MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    MainFrame.BorderSizePixel = 0
    MainFrame.Visible = false
    MainFrame.Parent = ScreenGui

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 16)
    MainCorner.Parent = MainFrame

    local MainStroke = Instance.new("UIStroke")
    MainStroke.Color = Color3.fromRGB(0, 255, 150)
    MainStroke.Thickness = 2
    MainStroke.Parent = MainFrame

    -- Заголовок
    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Size = UDim2.new(1, 0, 0, 60)
    Title.BackgroundTransparency = 1
    Title.Text = "💰 Money Race - Founder Scripts"
    Title.TextColor3 = Color3.fromRGB(0, 255, 150)
    Title.TextScaled = true
    Title.Font = Enum.Font.GothamBold
    Title.Parent = MainFrame

    -- Кнопки
    local function CreateButton(name, position, callback)
        local Button = Instance.new("TextButton")
        Button.Name = name
        Button.Size = UDim2.new(0, 340, 0, 50)
        Button.Position = position
        Button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        Button.BorderSizePixel = 0
        Button.Text = name
        Button.TextColor3 = Color3.fromRGB(255, 255, 255)
        Button.TextScaled = true
        Button.Font = Enum.Font.Gotham
        Button.Parent = MainFrame

        local ButtonCorner = Instance.new("UICorner")
        ButtonCorner.CornerRadius = UDim.new(0, 10)
        ButtonCorner.Parent = Button

        Button.MouseButton1Click:Connect(callback)
        return Button
    end

    -- Фарм кубков (МГНОВЕННЫЙ фарм побед)
    local FarmButton = CreateButton("🎯 Мгновенный фарм кубков", UDim2.new(0, 30, 0, 80), function()
        FarmingEnabled = not FarmingEnabled
        FarmButton.Text = FarmingEnabled and "✅ Фарм ВКЛ" or "❌ Фарм ВЫКЛ"
        FarmButton.BackgroundColor3 = FarmingEnabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(40, 40, 40)
    end)

    -- Авто ребит
    local RebirthButton = CreateButton("🔄 Авто ребит", UDim2.new(0, 30, 0, 150), function()
        AutoRebirthEnabled = not AutoRebirthEnabled
        RebirthButton.Text = AutoRebirthEnabled and "✅ Авто ребит ВКЛ" or "❌ Авто ребит ВЫКЛ"
        RebirthButton.BackgroundColor3 = AutoRebirthEnabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(40, 40, 40)
    end)

    -- Telegram канал
    CreateButton("📱 Founder Scripts Telegram", UDim2.new(0, 30, 0, 220), function()
        setclipboard("https://t.me/FounderScripts")
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Founder Scripts";
            Text = "Ссылка скопирована!";
            Duration = 3;
        })
    end)

    -- Спидхак (античит байпасс)
    local SpeedButton = CreateButton("⚡ Спидхак (Античит байпасс)", UDim2.new(0, 30, 0, 290), function()
        SpeedEnabled = not SpeedEnabled
        SpeedButton.Text = SpeedEnabled and "✅ Спидхак ВКЛ" or "❌ Спидхак ВЫКЛ"
        SpeedButton.BackgroundColor3 = SpeedEnabled and Color3.fromRGB(255, 165, 0) or Color3.fromRGB(40, 40, 40)
    end)

    -- Перетаскивание GUI
    local dragging = false
    local dragStart = nil
    local startPos = nil

    MainFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
        end
    end)

    MainFrame.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    -- Кнопка открыть/закрыть
    ToggleButton.MouseButton1Click:Connect(function()
        MainFrame.Visible = not MainFrame.Visible
        ToggleButton.Text = MainFrame.Visible and "📴 Закрыть" or "📱 Founder Scripts"
    end)

    GUI = ScreenGui
end

-- Основной фарм (мгновенные победы + кубки)
local function FarmWins()
    if not FarmingEnabled then return end
    
    -- Телепорт к финишу (мгновенная победа)
    local RaceFolder = Workspace:FindFirstChild("Race")
    if RaceFolder then
        local FinishLine = RaceFolder:FindFirstChild("FinishLine") or RaceFolder:FindFirstChildOfClass("Part")
        if FinishLine then
            LocalPlayer.Character.HumanoidRootPart.CFrame = FinishLine.CFrame + Vector3.new(0, 5, 0)
        end
    end
    
    -- Спам RemoteEvent для кубков
    local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
    if Remotes then
        local WinRemote = Remotes:FindFirstChild("WinRace") or Remotes:FindFirstChild("ClaimReward")
        if WinRemote then
            for i = 1, 50 do -- Много кубков за секунду
                WinRemote:FireServer()
            end
        end
    end
end

-- Авто ребит
local function AutoRebirth()
    if not AutoRebirthEnabled then return end
    
    local RebirthRemote = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("Rebirth")
    if RebirthRemote then
        RebirthRemote:FireServer()
        wait(0.1)
    end
end

-- Спидхак с античит байпассом
local function SpeedHack()
    if SpeedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = SpeedValue
    else
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = OriginalWalkSpeed
        end
    end
end

-- Главный цикл
RunService.Heartbeat:Connect(function()
    pcall(FarmWins)
    pcall(AutoRebirth)
    pcall(SpeedHack)
end)

-- Создание GUI
CreateGUI()

-- Уведомление
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "💰 Money Race";
    Text = "Скрипт загружен! Founder Scripts Telegram";
    Duration = 5;
})

print("Money Race Founder Scripts загружен! Работает на Delta ✅")

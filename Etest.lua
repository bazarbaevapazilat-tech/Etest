-- ==========================================================
-- 💎 NAGI-HUB SUPREME: DRAGGABLE QUADRILLION 💎
-- ==========================================================
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")
local TweenService = game:GetService("TweenService")
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local screen = Instance.new("ScreenGui", PlayerGui)
screen.ResetOnSpawn = false

-- Создаем главное меню
local main = Instance.new("Frame", screen)
main.Size = UDim2.new(0, 260, 0, 300)
main.Position = UDim2.new(0.5, -130, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
main.Active = true -- Делает объект интерактивным
main.Draggable = true -- Теперь меню можно ДЁРГАТЬ пальцем в любую сторону!
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 15)

-- Неоновая обводка
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(115, 0, 230)
stroke.Thickness = 2

-- Заголовок, за который можно тянуть
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "DRAGGABLE MENU"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 15)

-- Кнопки макроса
local function createButton(name, pos, color, callback)
    local btn = Instance.new("TextButton", main)
    btn.Size = UDim2.new(0.8, 0, 0, 50)
    btn.Position = pos
    btn.Text = name
    btn.BackgroundColor3 = color
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
    btn.MouseButton1Click:Connect(callback)
end

getgenv().Actions = {}
getgenv().Rec = false
getgenv().Play = false

createButton("⏺ REC", UDim2.new(0.1, 0, 0.2, 0), Color3.fromRGB(200, 50, 50), function()
    getgenv().Rec = not getgenv().Rec
    getgenv().Actions = {}
end)

createButton("▶ PLAY", UDim2.new(0.1, 0, 0.55, 0), Color3.fromRGB(50, 200, 50), function()
    getgenv().Play = not getgenv().Play
end)

-- Запись нажатий
UIS.InputBegan:Connect(function(input)
    if getgenv().Rec and input.UserInputType == Enum.UserInputType.Touch then
        table.insert(getgenv().Actions, input.Position)
    end
end)

-- Движок воспроизведения
task.spawn(function()
    while task.wait(0.5) do
        if getgenv().Play then
            for _, pos in pairs(getgenv().Actions) do
                if not getgenv().Play then break end
                VIM:SendTouchEvent(1, 1, pos.X, pos.Y, game)
                task.wait(0.1)
                VIM:SendTouchEvent(1, 0, pos.X, pos.Y, game)
                task.wait(0.7)
            end
        end
    end
end)

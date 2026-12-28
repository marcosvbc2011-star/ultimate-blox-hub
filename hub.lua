
-- ULTIMATE BLOX HUB V2
-- BLACK & GOLD

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("UltimateBloxHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "UltimateBloxHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local gold = Color3.fromRGB(255, 190, 45)
local black = Color3.fromRGB(15, 15, 18)
local gray = Color3.fromRGB(40, 40, 48)

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(300, 370)
main.Position = UDim2.new(0.5, -150, 0.5, -185)
main.BackgroundColor3 = black
main.Active = true
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke", main)
stroke.Color = gold
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "ULTIMATE BLOX HUB V2"
title.TextColor3 = gold
title.TextSize = 17
title.Font = Enum.Font.GothamBold
title.Parent = main

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(10, 48)
status.Size = UDim2.new(1, -20, 0, 35)
status.BackgroundColor3 = gray
status.Text = "Status: Hub carregado"
status.TextColor3 = Color3.new(1, 1, 1)
status.TextSize = 12
status.Font = Enum.Font.Gotham
status.Parent = main

Instance.new("UICorner", status)

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(10, 92)
content.Size = UDim2.new(1, -20, 1, -102)
content.BackgroundTransparency = 1
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.Parent = content

local function createButton(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 35)
    button.BackgroundColor3 = gray
    button.TextColor3 = gold
    button.Text = name
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.Parent = content

    Instance.new("UICorner", button)

    button.Activated:Connect(callback)
end

local function notify(text)
    status.Text = "Status: " .. text
end

createButton("PLAYER INFO", function()
    notify("Jogador: " .. player.Name)
end)

createButton("LEVEL INFO", function()
    local stats = player:FindFirstChild("leaderstats")
    local level = stats and stats:FindFirstChild("Level")

    notify("Level: " .. (level and tostring(level.Value) or "Indisponível"))
end)

createButton("FRUIT FINDER", function()
    notify("Função ainda não implementada")
end)

createButton("AUTO FARM", function()
    notify("Função ainda não implementada")
end)

createButton("QUESTS", function()
    notify("Função ainda não implementada")
end)

createButton("COMBAT", function()
    notify("Função ainda não implementada")
end)

createButton("MINIMIZAR", function()
    content.Visible = not content.Visible
end)

createButton("FECHAR HUB", function()
    gui:Destroy()
end)

print("ULTIMATE BLOX HUB V2 carregado!")


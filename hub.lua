
--[[
    ULTIMATE BLOX HUB V1
    BLACK & GOLD EDITION
    Interface demonstrativa
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("UltimateBloxHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "UltimateBloxHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local GOLD = Color3.fromRGB(255, 190, 45)
local BLACK = Color3.fromRGB(15, 15, 18)
local GRAY = Color3.fromRGB(35, 35, 42)

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(310, 390)
main.Position = UDim2.new(0.5, -155, 0.5, -195)
main.BackgroundColor3 = BLACK
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local border = Instance.new("UIStroke", main)
border.Color = GOLD
border.Thickness = 2

-- Cabeçalho
local header = Instance.new("TextButton")
header.Size = UDim2.new(1, -45, 0, 48)
header.BackgroundTransparency = 1
header.Text = "ULTIMATE BLOX HUB"
header.TextColor3 = GOLD
header.TextSize = 18
header.Font = Enum.Font.GothamBold
header.Parent = main

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 35)
minimize.Position = UDim2.new(1, -40, 0, 6)
minimize.BackgroundColor3 = GRAY
minimize.Text = "-"
minimize.TextColor3 = GOLD
minimize.TextSize = 22
minimize.Parent = main

Instance.new("UICorner", minimize)

-- Conteúdo
local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(10, 55)
content.Size = UDim2.new(1, -20, 1, -65)
content.BackgroundTransparency = 1
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.Parent = content

local function createButton(name, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 42)
    b.BackgroundColor3 = GRAY
    b.TextColor3 = GOLD
    b.Text = name
    b.TextSize = 14
    b.Font = Enum.Font.GothamBold
    b.Parent = content

    Instance.new("UICorner", b).CornerRadius =
        UDim.new(0, 8)

    b.MouseButton1Click:Connect(callback)
end

local function message(text)
    print("[ULTIMATE HUB] " .. text)
end

createButton("PLAYER INFO", function()
    message("Jogador: " .. player.Name)
    message("User ID: " .. player.UserId)
end)

createButton("AUTO FARM", function()
    message("Auto Farm ainda não implementado")
end)

createButton("FRUIT FINDER", function()
    message("Fruit Finder ainda não implementado")
end)

createButton("COMBAT", function()
    message("Combat ainda não implementado")
end)

createButton("QUESTS", function()
    message("Quest ainda não implementado")
end)

createButton("TELEPORT", function()
    message("Teleport ainda não implementado")
end)

createButton("AUTO STATS", function()
    message("Auto Stats ainda não implementado")
end)

createButton("CLOSE HUB", function()
    gui:Destroy()
end)

-- Minimizar
local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized

    main.Size = minimized
        and UDim2.fromOffset(310, 50)
        or UDim2.fromOffset(310, 390)

    minimize.Text = minimized and "+" or "-"
end)

-- Arrastar pelo cabeçalho
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("ULTIMATE BLOX HUB V1 carregado!")

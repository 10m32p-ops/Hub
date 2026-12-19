
-- PELICAN HUB V4
-- Interface de destinos para Roblox Studio

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local destinations = {
    {"FuseMachine", 135.6, 2.6, 383.0},
    {"SpinningWheel", -121.1, 1.7, 393.5},
    {"Sell", 99.2, 2.6, 393.1},
    {"StartArea", 8.4, 1.1, 408.0},
    {"Plot1 Spawn", 10, 2.6, 334},
    {"Plot2 Spawn", -41, 2.6, 334},
    {"Plot3 Spawn", 61, 2.6, 334},
    {"Plot4 Spawn", -92, 2.6, 334},
    {"Plot5 Spawn", 112, 2.6, 334},
    {"Plot6 Spawn", -118, 2.6, 366},
    {"Plot7 Spawn", 138, 2.6, 366},
    {"TeleportZone", 10.2, 13.3, 317.3},
}

local gui = Instance.new("ScreenGui")
gui.Name = "PELICAN_HUB_V4"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 420)
frame.Position = UDim2.new(0.5, -150, 0.5, -210)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "PELICAN HUB V4"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 21
title.Font = Enum.Font.GothamBold
title.Parent = frame

local list = Instance.new("ScrollingFrame")
list.Position = UDim2.fromOffset(10, 55)
list.Size = UDim2.new(1, -20, 1, -65)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 4
list.CanvasSize = UDim2.fromOffset(0, #destinations * 45 + 10)
list.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.Parent = list

local function createButton(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 38)
    button.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = list

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = button

    button.MouseButton1Click:Connect(callback)
end

for _, destination in ipairs(destinations) do
    createButton(destination[1], function()
        print("Destino selecionado:", destination[1],
            destination[2], destination[3], destination[4])
    end)
end

createButton("FECHAR", function()
    gui:Destroy()
end)

gui.Parent = player:WaitForChild("PlayerGui")

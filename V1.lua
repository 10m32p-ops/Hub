
-- PELICAN HUB V4
-- Menu de destinos
-- Compatível com Roblox Studio em experiência própria

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local destinations = {
    {"FuseMachine", 135.6, 2.6, 383},
    {"SpinningWheel", -121.1, 1.7, 393.5},
    {"Sell", 99.2, 2.6, 393.1},
    {"StartArea", 8.4, 1.1, 408},
    {"TeleportZone", 10.2, 13.3, 317.3},

    {"Plot1 Spawn", 10, 2.6, 334},
    {"Plot1 Treadmill", 21, 1.3, 342},
    {"Plot1 Pet Stage 1", 10, 1.3, 301.5},
    {"Plot1 Pet Stage 2", 10, 1.3, 298.8},
    {"Plot1 Pet Stage 3", 10, 1.3, 296.1},
    {"Plot1 Pet Stage 4", 10, 1.3, 293.4},
    {"Plot1 Pet Stage 5", 10, 1.3, 290.7},
    {"Plot1 Pet Stage 6", 10, 1.3, 288},

    {"Plot2 Spawn", -41, 2.6, 334},
    {"Plot2 Treadmill", -30, 1.3, 342},
    {"Plot2 Pet Stage 5", -41, 1.3, 290.7},
    {"Plot2 Pet Stage 6", -41, 1.3, 288},

    {"Plot3 Spawn", 61, 2.6, 334},
    {"Plot3 Pen", 61, 2.6, 334},
    {"Plot3 Treadmill", 72, 1.3, 342},
    {"Plot3 Pet Stage 1", 61, 1.3, 301.5},
    {"Plot3 Pet Stage 2", 61, 1.3, 298.8},

    {"Plot4 Spawn", -92, 2.6, 334},
    {"Plot4 Pen", -92, 2.6, 334},
    {"Plot4 Treadmill", -81, 1.3, 342},
    {"Plot4 Pet Stage 4", -92, 1.3, 293.4},
    {"Plot4 Pet Stage 5", -92, 1.3, 290.7},

    {"Plot5 Spawn", 112, 2.6, 334},
    {"Plot5 Treadmill", 123, 1.3, 342},
    {"Plot5 Pet Stage 1", 112, 1.3, 301.5},

    {"Plot6 Spawn", -118, 2.6, 366},
    {"Plot6 Pen", -118, 2.6, 366},
    {"Plot6 Treadmill", -110, 1.3, 355},
    {"Plot6 Pet Stage 2", -153.2, 1.3, 366},
    {"Plot6 Pet Stage 3", -155.9, 1.3, 366},

    {"Plot7 Spawn", 138, 2.6, 366},
    {"Plot7 Treadmill", 130, 1.3, 377},
    {"Plot7 Pet Stage 1", 170.5, 1.3, 366},
}

local gui = Instance.new("ScreenGui")
gui.Name = "PELICAN_HUB_V4"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(320, 440)
frame.Position = UDim2.new(0.5, -160, 0.5, -220)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 48)
title.BackgroundTransparency = 1
title.Text = "PELICAN HUB V4"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 21
title.Parent = frame

local list = Instance.new("ScrollingFrame")
list.Position = UDim2.fromOffset(10, 55)
list.Size = UDim2.new(1, -20, 1, -65)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 5
list.AutomaticCanvasSize = Enum.AutomaticSize.Y
list.CanvasSize = UDim2.new()
list.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 6)
layout.Parent = list

local function addButton(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 36)
    button.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = list

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
    c.Parent = button

    return button
end

for _, destination in ipairs(destinations) do
    addButton(destination[1]).MouseButton1Click:Connect(function()
        print("Destino selecionado:", destination[1])
    end)
end

addButton("FECHAR").MouseButton1Click:Connect(function()
    gui:Destroy()
end)

gui.Parent = player:WaitForChild("PlayerGui")

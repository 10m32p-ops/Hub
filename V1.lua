
-- PELICAN | HUB V2
-- Drag An Egg

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(270, 320)
frame.Position = UDim2.new(0.5, -135, 0.5, -160)
frame.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "PELICAN | HUB V2"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = frame

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(10, 45)
status.Size = UDim2.new(1, -20, 0, 35)
status.BackgroundTransparency = 1
status.Text = "Escolha um destino"
status.TextColor3 = Color3.fromRGB(100, 220, 150)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.Parent = frame

local function teleport(name, x, y, z)
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if not root then
        status.Text = "Personagem nao encontrado"
        return
    end

    root.CFrame = CFrame.new(x, y + 3, z)
    status.Text = "Destino: " .. name
end

local function makeButton(label, y, callback)
    local b = Instance.new("TextButton")
    b.Position = UDim2.fromOffset(15, y)
    b.Size = UDim2.new(1, -30, 0, 40)
    b.BackgroundColor3 = Color3.fromRGB(65, 65, 95)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = label
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Parent = frame

    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(callback)
end

makeButton("FUSE MACHINE", 90, function()
    teleport("Fuse Machine", 135.6, 2.6, 383)
end)

makeButton("SPINNING WHEEL", 138, function()
    teleport("Spinning Wheel", -121.1, 1.7, 393.5)
end)

makeButton("SELL", 186, function()
    teleport("Sell", 99.2, 2.6, 393.1)
end)

makeButton("START AREA", 234, function()
    teleport("Start Area", 8.4, 1.1, 408)
end)

makeButton("FECHAR HUB", 282, function()
    gui:Destroy()
end)

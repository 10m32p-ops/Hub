
-- PELICAN | HUB V3
-- Drag An Egg | Teleporte e busca de regioes

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local player = Players.LocalPlayer

local old = player.PlayerGui:FindFirstChild("HUB")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(290, 390)
frame.Position = UDim2.new(0.5, -145, 0.5, -195)
frame.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 42)
title.BackgroundTransparency = 1
title.Text = "PELICAN | HUB V3"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = frame

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(8, 42)
status.Size = UDim2.new(1, -16, 0, 30)
status.BackgroundTransparency = 1
status.Text = "Destinos confirmados: 4"
status.TextColor3 = Color3.fromRGB(120,220,160)
status.Font = Enum.Font.Gotham
status.TextSize = 11
status.Parent = frame

local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.fromOffset(10, 78)
scroll.Size = UDim2.new(1, -20, 1, -132)
scroll.BackgroundColor3 = Color3.fromRGB(30,30,43)
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 5
scroll.CanvasSize = UDim2.new(0,0,0,0)
scroll.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0,6)
layout.Parent = scroll

local count = 0
local added = {}

local function addButton(name, position)
    local key = name .. tostring(position)
    if added[key] then return end
    added[key] = true
    count += 1

    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -10, 0, 36)
    b.BackgroundColor3 = Color3.fromRGB(65,65,95)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = name
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Parent = scroll
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,7)

    b.MouseButton1Click:Connect(function()
        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")

        if not root then
            status.Text = "Personagem nao encontrado"
            return
        end

        root.CFrame = CFrame.new(position + Vector3.new(0,4,0))
        status.Text = "Destino selecionado: " .. name
    end)

    scroll.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y + 10)
end

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    scroll.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y + 10)
end)

-- Destinos confirmados no diagnostico
addButton("FUSE MACHINE", Vector3.new(135.6,2.6,383))
addButton("SPINNING WHEEL", Vector3.new(-121.1,1.7,393.5))
addButton("SELL", Vector3.new(99.2,2.6,393.1))
addButton("START AREA", Vector3.new(8.4,1.1,408))

local function scanMap()
    local found = 0

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local n = obj.Name:lower()
            local excluded =
                n:find("plot") or n:find("petarea")
                or n:find("treadmill") or n:find("penspawn")

            local match =
                n:find("portal") or n:find("teleport")
                or n:find("island") or n:find("world")
                or n:find("region") or n:find("zone")
                or n:find("area")

            if match and not excluded then
                addButton(obj.Name, obj.Position)
                found += 1
            end
        end
    end

    status.Text = "Busca concluida: " .. found .. " pontos encontrados"
end

local scan = Instance.new("TextButton")
scan.Position = UDim2.new(0,10,1,-46)
scan.Size = UDim2.new(0.62,-5,0,36)
scan.BackgroundColor3 = Color3.fromRGB(40,120,90)
scan.Text = "BUSCAR REGIOES"
scan.TextColor3 = Color3.new(1,1,1)
scan.Font = Enum.Font.GothamBold
scan.TextSize = 11
scan.Parent = frame
Instance.new("UICorner", scan).CornerRadius = UDim.new(0,7)
scan.MouseButton1Click:Connect(scanMap)

local close = Instance.new("TextButton")
close.Position = UDim2.new(0.62,5,1,-46)
close.Size = UDim2.new(0.38,-15,0,36)
close.BackgroundColor3 = Color3.fromRGB(150,55,55)
close.Text = "FECHAR"
close.TextColor3 = Color3.new(1,1,1)
close.Font = Enum.Font.GothamBold
close.TextSize = 11
close.Parent = frame
Instance.new("UICorner", close).CornerRadius = UDim.new(0,7)
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

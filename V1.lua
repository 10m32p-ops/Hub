-- HUB | Drag An Egg
-- Diagnostico local de areas e pontos de interesse.
-- Nao executa auto-farm, roubo ou alteracoes no servidor.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(260, 190)
frame.Position = UDim2.new(0.5, -130, 0.5, -95)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 42)
title.BackgroundTransparency = 1
title.Text = "HUB | DRAG AN EGG"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = frame

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(12, 48)
status.Size = UDim2.new(1, -24, 0, 55)
status.BackgroundTransparency = 1
status.TextWrapped = true
status.Text = "Pronto para diagnosticar o mapa."
status.TextColor3 = Color3.fromRGB(180, 220, 190)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.Parent = frame

local function button(label, y, callback)
    local b = Instance.new("TextButton")
    b.Position = UDim2.fromOffset(15, y)
    b.Size = UDim2.new(1, -30, 0, 34)
    b.BackgroundColor3 = Color3.fromRGB(65, 65, 90)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = label
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Parent = frame
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(callback)
end

button("DIAGNOSTICAR MAPA", 108, function()
    local found = {}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local n = obj.Name:lower()
            if n:find("portal") or n:find("teleport")
                or n:find("island") or n:find("world")
                or n:find("area") or n:find("spawn") then
                local p = obj.Position
                table.insert(found, string.format(
                    "%s | %.1f, %.1f, %.1f",
                    obj:GetFullName(), p.X, p.Y, p.Z
                ))
            end
        end
    end

    local report = #found > 0 and table.concat(found, "\n")
        or "Nenhum ponto identificado pelos nomes."

    if typeof(setclipboard) == "function" then
        pcall(setclipboard, report)
        status.Text = "Encontrados " .. #found ..
            " pontos. Relatorio copiado."
    else
        status.Text = "Encontrados " .. #found ..
            " pontos. Veja o console."
    end
    print("HUB MAP REPORT\n" .. report)
end)

button("FECHAR", 150, function()
    gui:Destroy()
end)

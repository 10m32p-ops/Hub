-- PELICAN | HUB V4 - Drag An Egg
-- Painel de descoberta e consulta de destinos do mapa.
-- Seguro: apenas leitura do Workspace; nao executa auto-farm,
-- nao dispara RemoteEvents e nao altera o estado do servidor.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("PELICAN_HUB_V4")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "PELICAN_HUB_V4"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local C = {
    panel = Color3.fromRGB(19, 20, 31),
    header = Color3.fromRGB(30, 32, 49),
    item = Color3.fromRGB(48, 50, 73),
    green = Color3.fromRGB(30, 125, 91),
    red = Color3.fromRGB(145, 54, 59),
    white = Color3.fromRGB(245, 245, 250),
    muted = Color3.fromRGB(165, 170, 190)
}

local frame = Instance.new("Frame")
frame.Name = "Main"
frame.Size = UDim2.new(0, 310, 0, 390)
frame.Position = UDim2.new(0.5, -155, 0.5, -195)
frame.BackgroundColor3 = C.panel
frame.BorderSizePixel = 0
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 13)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(83, 86, 125)
stroke.Thickness = 1.3
stroke.Parent = frame

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = C.header
header.BorderSizePixel = 0
header.Parent = frame
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 13)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(14, 0)
title.Size = UDim2.new(1, -58, 1, 0)
title.Font = Enum.Font.GothamBold
title.Text = "PELICAN  |  HUB V4"
title.TextColor3 = C.white
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 30)
close.Position = UDim2.new(1, -42, 0, 9)
close.BackgroundColor3 = C.red
close.Text = "X"
close.TextColor3 = C.white
close.Font = Enum.Font.GothamBold
close.TextSize = 14
close.Parent = header
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(13, 55)
status.Size = UDim2.new(1, -26, 0, 36)
status.BackgroundTransparency = 1
status.Text = "Pronto. Toque em BUSCAR REGIOES para atualizar."
status.TextColor3 = C.muted
status.Font = Enum.Font.Gotham
status.TextSize = 11
status.TextWrapped = true
status.Parent = frame

local scan = Instance.new("TextButton")
scan.Position = UDim2.fromOffset(13, 94)
scan.Size = UDim2.new(1, -26, 0, 36)
scan.BackgroundColor3 = C.green
scan.Text = "BUSCAR REGIOES"
scan.TextColor3 = C.white
scan.Font = Enum.Font.GothamBold
scan.TextSize = 13
scan.Parent = frame
Instance.new("UICorner", scan).CornerRadius = UDim.new(0, 8)

local list = Instance.new("ScrollingFrame")
list.Position = UDim2.fromOffset(13, 139)
list.Size = UDim2.new(1, -26, 1, -194)
list.BackgroundColor3 = Color3.fromRGB(25, 26, 39)
list.BorderSizePixel = 0
list.ScrollBarThickness = 5
list.CanvasSize = UDim2.new()
list.Parent = frame
Instance.new("UICorner", list).CornerRadius = UDim.new(0, 8)

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 6)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 7)
padding.PaddingBottom = UDim.new(0, 7)
padding.PaddingLeft = UDim.new(0, 7)
padding.PaddingRight = UDim.new(0, 7)
padding.Parent = list

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    list.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 14)
end)

local copy = Instance.new("TextButton")
copy.Position = UDim2.new(0, 13, 1, -43)
copy.Size = UDim2.new(1, -26, 0, 31)
copy.BackgroundColor3 = C.item
copy.Text = "COPIAR RELATORIO"
copy.TextColor3 = C.white
copy.Font = Enum.Font.GothamBold
copy.TextSize = 12
copy.Parent = frame
Instance.new("UICorner", copy).CornerRadius = UDim.new(0, 8)

local knownNames = {
    "CooldownZone",
    "TeleportZone",
    "CollectionZone1",
    "CollectionZone2",
    "CollectionZone3",
    "CollectionZone4"
}

local found = {}

local function getPosition(obj)
    if obj:IsA("BasePart") then
        return obj.Position
    elseif obj:IsA("Model") then
        return obj:GetPivot().Position
    end
    local part = obj:FindFirstChildWhichIsA("BasePart", true)
    return part and part.Position or nil
end

local function clearList()
    for _, child in ipairs(list:GetChildren()) do
        if child:IsA("TextLabel") or child:IsA("TextButton") then
            child:Destroy()
        end
    end
end

local function addEntry(name, path, pos)
    local row = Instance.new("TextLabel")
    row.Size = UDim2.new(1, -2, 0, 54)
    row.BackgroundColor3 = C.item
    row.BorderSizePixel = 0
    row.TextColor3 = C.white
    row.Font = Enum.Font.Gotham
    row.TextSize = 11
    row.TextWrapped = true
    row.TextXAlignment = Enum.TextXAlignment.Left
    row.Text = string.format(
        "  %s\n  X: %.1f   Y: %.1f   Z: %.1f",
        name, pos.X, pos.Y, pos.Z
    )
    row.Parent = list
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)
end

local function searchRegions()
    found = {}
    clearList()
    local seen = {}

    for _, obj in ipairs(Workspace:GetDescendants()) do
        local lower = obj.Name:lower()
        local matched = false

        for _, target in ipairs(knownNames) do
            if lower == target:lower() then
                matched = true
                break
            end
        end

        if matched and not seen[obj:GetFullName()] then
            local pos = getPosition(obj)
            if pos then
                seen[obj:GetFullName()] = true
                table.insert(found, {
                    name = obj.Name,
                    path = obj:GetFullName(),
                    position = pos
                })
            end
        end
    end

    table.sort(found, function(a, b)
        return a.name < b.name
    end)

    for _, entry in ipairs(found) do
        addEntry(entry.name, entry.path, entry.position)
    end

    if #found == 0 then
        local empty = Instance.new("TextLabel")
        empty.Size = UDim2.new(1, -2, 0, 45)
        empty.BackgroundTransparency = 1
        empty.Text = "Nenhuma das 6 regioes foi localizada nesta instancia."
        empty.TextColor3 = C.muted
        empty.Font = Enum.Font.Gotham
        empty.TextSize = 11
        empty.TextWrapped = true
        empty.Parent = list
    end

    status.Text = string.format("Busca concluida: %d destino(s) encontrado(s).", #found)
end

scan.MouseButton1Click:Connect(searchRegions)

copy.MouseButton1Click:Connect(function()
    local lines = {"PELICAN HUB V4 - RELATORIO DE REGIOES"}
    for _, entry in ipairs(found) do
        local p = entry.position
        table.insert(lines, string.format(
            "%s | %s | %.2f, %.2f, %.2f",
            entry.name, entry.path, p.X, p.Y, p.Z
        ))
    end
    local report = table.concat(lines, "\n")
    if typeof(setclipboard) == "function" then
        local ok = pcall(setclipboard, report)
        status.Text = ok and "Relatorio copiado!" or "Nao foi possivel copiar. Consulte o console."
    else
        status.Text = "Relatorio enviado ao console."
    end
    print(report)
end)

-- Arrastar o painel pelo cabecalho (mouse ou toque).
local dragging, dragInput, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

searchRegions()

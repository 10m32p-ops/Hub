
-- PELICAN HUB - TELEPORTE
-- LocalScript em experiência própria

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local destinations = {
    ["StartArea"] = Vector3.new(8.4, 1.1, 408),
    ["FuseMachine"] = Vector3.new(135.6, 2.6, 383),
    ["SpinningWheel"] = Vector3.new(-121.1, 1.7, 393.5),
    ["Sell"] = Vector3.new(99.2, 2.6, 393.1),
    ["Plot1"] = Vector3.new(10, 2.6, 334),
    ["Plot2"] = Vector3.new(-41, 2.6, 334),
    ["Plot3"] = Vector3.new(61, 2.6, 334),
    ["Plot4"] = Vector3.new(-92, 2.6, 334),
    ["Plot5"] = Vector3.new(112, 2.6, 334),
    ["Plot6"] = Vector3.new(-118, 2.6, 366),
    ["Plot7"] = Vector3.new(138, 2.6, 366),
    ["TeleportZone"] = Vector3.new(10.2, 13.3, 317.3)
}

local function teleportTo(name)
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if root and destinations[name] then
        root.CFrame = CFrame.new(destinations[name])
    end
end

-- Exemplo de utilização:
teleportTo("Plot1")

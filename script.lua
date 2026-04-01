local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local localPlayer = Players.LocalPlayer

local hitboxSize = 50
local enabled = true
local showHitbox = false

local Window = Rayfield:CreateWindow({
    Name = "Hitbox Expander",
    LoadingTitle = "Hitbox Expander",
    LoadingSubtitle = "by you",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "HitboxExpander",
        FileName = "Config",
    },
})

local Tab = Window:CreateTab("Settings", 4483362458)

RunService.RenderStepped:Connect(function()
    if not enabled then return end
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Character then
            pcall(function()
                local hrp = player.Character.HumanoidRootPart
                hrp.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
                hrp.CanCollide = false
                if showHitbox then
                    hrp.Transparency = 0.7
                    hrp.BrickColor = BrickColor.new("Really blue")
                    hrp.Material = Enum.Material.Neon
                else
                    hrp.Transparency = 1
                end
            end)
        end
    end
end)

Tab:CreateToggle({
    Name = "Enable Hitbox Expander",
    CurrentValue = true,
    Flag = "HitboxToggle",
    Callback = function(Value)
        enabled = Value
        if not enabled then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= localPlayer and player.Character then
                    pcall(function()
                        local hrp = player.Character.HumanoidRootPart
                        hrp.Size = Vector3.new(2, 2, 1)
                        hrp.Transparency = 1
                    end)
                end
            end
        end
    end,
})

Tab:CreateToggle({
    Name = "Show Hitbox",
    CurrentValue = false,
    Flag = "ShowHitbox",
    Callback = function(Value)
        showHitbox = Value
    end,
})

Tab:CreateSlider({
    Name = "Hitbox Size",
    Range = {1, 200},
    Increment = 1,
    Suffix = "studs",
    CurrentValue = hitboxSize,
    Flag = "HitboxSize",
    Callback = function(Value)
        hitboxSize = Value
    end,
})

Rayfield:LoadConfiguration()

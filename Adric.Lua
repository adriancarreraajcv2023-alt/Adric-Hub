
--====================================
--          ADRIC HUB
--       STEAL A BRAINROT
--          BY ADRIC
--====================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer

local Config = {
    Speed = 25,
    Jump = 70,
    InfiniteJump = false,
    ESPPlayers = true
}

-- VELOCIDAD
local function SetSpeed(value)
    local character = Player.Character
    local hum = character and character:FindFirstChildOfClass("Humanoid")

    if hum then
        hum.WalkSpeed = value
    end
end

-- SALTO
local function SetJump(value)
    local character = Player.Character
    local hum = character and character:FindFirstChildOfClass("Humanoid")

    if hum then
        hum.UseJumpPower = true
        hum.JumpPower = value
    end
end

-- RESTABLECER
local function Reset()
    SetSpeed(16)
    SetJump(50)
end

-- SALTO INFINITO
UIS.JumpRequest:Connect(function()
    if Config.InfiniteJump then
        local character = Player.Character
        local hum = character and character:FindFirstChildOfClass("Humanoid")

        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- ESP JUGADORES
local function CreateESP(target)
    if target == Player then return end

    local function Apply(character)
        if not Config.ESPPlayers then return end

        local old = character:FindFirstChild("AdricESP")
        if old then old:Destroy() end

        local highlight = Instance.new("Highlight")
        highlight.Name = "AdricESP"
        highlight.FillColor = Color3.fromRGB(255, 0, 0)
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.FillTransparency = 0.5
        highlight.Parent = character
    end

    if target.Character then
        Apply(target.Character)
    end

    target.CharacterAdded:Connect(Apply)
end

for _, target in ipairs(Players:GetPlayers()) do
    CreateESP(target)
end

Players.PlayerAdded:Connect(CreateESP)

-- TELETRANSPORTE LOCAL A JUGADOR
local function TeleportTo(targetName)
    local target = Players:FindFirstChild(targetName)

    if not target or not target.Character then return end

    local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
    local myCharacter = Player.Character
    local myRoot = myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")

    if targetRoot and myRoot then
        myRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 3)
    end
end

-- PERSONAJE
Player.CharacterAdded:Connect(function()
    task.wait(1)
    SetSpeed(Config.Speed)
    SetJump(Config.Jump)
end)

-- ACTIVAR
SetSpeed(Config.Speed)
SetJump(Config.Jump)

print("================================")
print("       ADRIC HUB ACTIVATED")
print("       Created by Adric")
print("================================")

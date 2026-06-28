-- Вставьте этот скрипт в StarterPlayerScripts
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local flyEnabled = false
local bodyVelocity = nil
local bodyGyro = nil

-- Создаём управляющие части
local function createFly()
    if bodyVelocity then bodyVelocity:Destroy() end
    if bodyGyro then bodyGyro:Destroy() end
    
    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
    bodyVelocity.Velocity = Vector3.new(0, 20, 0)
    bodyVelocity.Parent = humanoid.Parent.HumanoidRootPart
    
    bodyGyro = Instance.new("BodyGyro")
    bodyGyro.MaxTorque = Vector3.new(4000, 4000, 4000)
    bodyGyro.CFrame = humanoid.Parent.HumanoidRootPart.CFrame
    bodyGyro.Parent = humanoid.Parent.HumanoidRootPart
end

-- Управление
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F then  -- Нажмите F для включения/выключения
        flyEnabled = not flyEnabled
        if flyEnabled then
            createFly()
            humanoid.PlatformStand = true
            print("ПОЛЁТ ВКЛЮЧЁН")
        else
            if bodyVelocity then bodyVelocity:Destroy() end
            if bodyGyro then bodyGyro:Destroy() end
            humanoid.PlatformStand = false
            print("ПОЛЁТ ОТКЛЮЧЁН")
        end
    end
end)

-- Обновление направления
game:GetService("RunService").Heartbeat:Connect(function()
    if flyEnabled and bodyGyro and humanoid.Parent then
        local rootPart = humanoid.Parent.HumanoidRootPart
        bodyGyro.CFrame = rootPart.CFrame
    end
end)

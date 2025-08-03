local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local flying = false
local flySpeed = 50
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local rootPart = character:WaitForChild("HumanoidRootPart")
local bodyGyro, bodyVelocity

function startFlying()
    if flying then return end
    flying = true

    bodyGyro = Instance.new("BodyGyro", rootPart)
    bodyGyro.P = 9e4
    bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    bodyGyro.CFrame = rootPart.CFrame

    bodyVelocity = Instance.new("BodyVelocity", rootPart)
    bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    bodyVelocity.Velocity = Vector3.zero

    task.spawn(function()
        while flying do
            local cam = workspace.CurrentCamera
            local dir = Vector3.zero
            local uis = game:GetService("UserInputService")

            if uis:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end

            if dir.Magnitude > 0 then
                bodyVelocity.Velocity = dir.Unit * flySpeed
            else
                bodyVelocity.Velocity = Vector3.zero
            end

            bodyGyro.CFrame = cam.CFrame
            task.wait()
        end
    end)
end

function stopFlying()
    flying = false
    if bodyGyro then bodyGyro:Destroy() end
    if bodyVelocity then bodyVelocity:Destroy() end
end

local Window = Rayfield:CreateWindow({
    Name = "FlyByNio",
    LoadingTitle = "FlyByNio",
    ConfigurationSaving = false
})

local Tab = Window:CreateTab("Fly Controls")

Tab:CreateToggle({
    Name = "Enable Fly",
    CurrentValue = false,
    Callback = function(val)
        if val then startFlying() else stopFlying() end
    end
})

Tab:CreateSlider({
    Name = "Fly Speed",
    Range = {10, 150},
    Increment = 5,
    CurrentValue = 50,
    Callback = function(val)
        flySpeed = val
    end
})

-- Mini icon mở lại menu
local icon = Instance.new("ImageButton")
icon.Image = "rbxassetid://6443474057"
icon.Size = UDim2.new(0, 40, 0, 40)
icon.Position = UDim2.new(0, 10, 1, -60)
icon.BackgroundTransparency = 1
icon.Draggable = true
icon.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

icon.MouseButton1Click:Connect(function()
    Window:Toggle()
end)

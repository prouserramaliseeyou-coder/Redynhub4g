-- Redyn Style Hub (LEGIT)
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")

-- GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "RedynHub"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,350,0,300)
frame.Position = UDim2.new(0.3,0,0.25,0)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Active = true
frame.Draggable = true

local corner = Instance.new("UICorner", frame)
corner.CornerRadius = UDim.new(0,20)

-- Title
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,40)
title.Text = "🔥 REDYN HUB LEGIT"
title.TextColor3 = Color3.fromRGB(0,255,255)
title.BackgroundTransparency = 1
title.TextScaled = true

-- Button creator
local function createButton(text, y, func)
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(0,300,0,35)
    btn.Position = UDim2.new(0,25,0,y)
    btn.Text = text
    btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextScaled = true
    
    local c = Instance.new("UICorner", btn)
    c.CornerRadius = UDim.new(0,12)
    
    btn.MouseButton1Click:Connect(func)
end

-- SPEED
createButton("⚡ Speed Boost", 60, function()
    humanoid.WalkSpeed = 60
end)

-- JUMP
createButton("🦘 Jump Boost", 105, function()
    humanoid.JumpPower = 120
end)

-- RESET
createButton("♻ Reset Stats", 150, function()
    humanoid.WalkSpeed = 16
    humanoid.JumpPower = 50
end)

-- TELEPORT (spawn)
createButton("📍 Teleport Spawn", 195, function()
    char:MoveTo(workspace.SpawnLocation.Position)
end)

-- FLY
local flying = false
createButton("🕊 Fly Toggle", 240, function()
    flying = not flying
    local hrp = char:WaitForChild("HumanoidRootPart")
    
    if flying then
        local bv = Instance.new("BodyVelocity", hrp)
        bv.Name = "FlyVel"
        bv.MaxForce = Vector3.new(1e5,1e5,1e5)
        
        while flying do
            bv.Velocity = Vector3.new(0,50,0)
            task.wait()
        end
        bv:Destroy()
    end
end)

-- OPEN/CLOSE BUTTON
local open = Instance.new("TextButton", gui)
open.Size = UDim2.new(0,100,0,40)
open.Position = UDim2.new(0,10,0.5,0)
open.Text = "OPEN HUB"
open.BackgroundColor3 = Color3.fromRGB(0,255,255)
open.TextScaled = true

local visible = true
open.MouseButton1Click:Connect(function()
    visible = not visible
    frame.Visible = visible
end)

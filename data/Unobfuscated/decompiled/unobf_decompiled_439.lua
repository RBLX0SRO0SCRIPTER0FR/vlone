
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui

local _Frame = Instance.new('Frame')

_Frame.Parent = _ScreenGui
_Frame.Size = UDim2.new(0, 300, 0, 300)
_Frame.Position = UDim2.new(0, 250, 0, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
_Frame.BorderSizePixel = 0
Instance.new('UICorner').Parent = _Frame

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Parent = _Frame
_UIStroke.Color = Color3.fromRGB(255, 255, 255)
_UIStroke.Thickness = 2

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.Position = UDim2.new(0, 0, 0, -34)
_TextLabel.Text = 'Task to unlock'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextScaled = true
Instance.new('UICorner').Parent = _TextLabel

local u5 = {
    {
        text = 'Boxer Glove',
        id = 1223765330375569,
    },
    {
        text = '1000 Slaps',
    },
    {
        text = 'Plague Glove',
        id = 2124819262,
    },
}
local v6, v7, v8 = ipairs(u5)
local v9 = {}
local u10 = {}
local u11 = [[

local intro = Instance.new("ScreenGui")
intro.Parent = game.Players.LocalPlayer.PlayerGui

local textLabel = Instance.new("TextLabel")
textLabel.Parent = intro
textLabel.Text = "Made By Cludehub And Paras"
textLabel.TextSize = 30
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
textLabel.BackgroundTransparency = 1
textLabel.Position = UDim2.new(0.5, -150, 0.5, -25)
textLabel.Size = UDim2.new(0, 300, 0, 50)
wait(2)
textLabel:Destroy()

-- Create the ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game.CoreGui

-- Create the main frame to hold the buttons
local frame = Instance.new("Frame")
frame.Parent = screenGui
frame.Size = UDim2.new(0, 200, 0, 50)
frame.Position = UDim2.new(0.5, -100, 0.5, -25)
frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
frame.BackgroundTransparency = 1
frame.BorderSizePixel = 0

-- Add UICorner for rounded corners
local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 10)
uiCorner.Parent = frame

-- Create the "Die" button (initially green)
local dieButton = Instance.new("TextButton")
dieButton.Parent = frame
dieButton.Size = UDim2.new(0.1, 90, 1, -19)
dieButton.Position = UDim2.new(0, 181, -4, 0)
dieButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
dieButton.Text = "Die"
dieButton.TextColor3 = Color3.fromRGB(0, 0, 0)
dieButton.Font = Enum.Font.SourceSans
dieButton.TextSize = 20

-- Add UICorner to the "Die" button
local dieButtonUICorner = Instance.new("UICorner")
dieButtonUICorner.CornerRadius = UDim.new(0, 5)
dieButtonUICorner.Parent = dieButton

-- Create the "Touchey" button (toggle)
local toucheyButton = Instance.new("TextButton")
toucheyButton.Parent = frame
toucheyButton.Size = UDim2.new(0.1, 90, 1, -19)
toucheyButton.Position = UDim2.new(0, 300, -4, 0)
toucheyButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
toucheyButton.Text = "Touchey"
toucheyButton.TextColor3 = Color3.fromRGB(0, 0, 0)
toucheyButton.Font = Enum.Font.SourceSans
toucheyButton.TextSize = 20

-- Add UICorner to the "Touchey" button
local toucheyButtonUICorner = Instance.new("UICorner")
toucheyButtonUICorner.CornerRadius = UDim.new(0, 5)
toucheyButtonUICorner.Parent = toucheyButton

-- Variables for fling functionality
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local hiddenfling = false
local flingThread
if not ReplicatedStorage:FindFirstChild("juisdfj0i32i0eidsuf0iok") then
    local detection = Instance.new("Decal")
    detection.Name = "juisdfj0i32i0eidsuf0iok"
    detection.Parent = ReplicatedStorage
end

local function fling()
    local lp = Players.LocalPlayer
    local c, hrp, vel, movel = nil, nil, nil, 0.1

    while hiddenfling do
        RunService.Heartbeat:Wait()
        c = lp.Character
        hrp = c and c:FindFirstChild("HumanoidRootPart")

        if hrp then
            vel = hrp.Velocity
            hrp.Velocity = vel * 10000 + Vector3.new(0, 10000, 0)
            RunService.RenderStepped:Wait()
            hrp.Velocity = vel
            RunService.Stepped:Wait()
            hrp.Velocity = vel + Vector3.new(0, movel, 0)
            movel = -movel
        end
    end
end

-- "Die" button functionality
dieButton.MouseButton1Click:Connect(function()
    local player = game.Players.LocalPlayer
    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:WaitForChild("Humanoid")
    
    if dieButton.BackgroundColor3 == Color3.fromRGB(0, 255, 0) then
        dieButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0) 
        dieButton.Text = "Dien't"
       game:GetService("Players").LocalPlayer.Reset:FireServer()
wait(5)
 game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.workspace.Origo.CFrame * CFrame.new(0, -5, 0)
        print("Godmode")
    else
        dieButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0) 
        dieButton.Text = "Die"
        game:GetService("Players").LocalPlayer.Reset:FireServer()
        print("Green")
    end
end)

-- "Touchey" button toggle functionality (starts and stops fling)
local toucheyActive = false

toucheyButton.MouseButton1Click:Connect(function()
    toucheyActive = not toucheyActive
    if toucheyActive then
        toucheyButton.Text = "No Touchey"  -- When active, show "Active" in the button
        toucheyButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)  -- Change button to red
        hiddenfling = true  -- Start the fling
        flingThread = coroutine.create(fling)
        coroutine.resume(flingThread)
    else
        toucheyButton.Text = "Touchey"  -- Reset the text back to "Touchey"
        toucheyButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)  -- Reset button to green
        hiddenfling = false  -- Stop the fling
    end
end)

local Player = game.Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
local ImageButton = Instance.new("ImageButton")
local ScrollingFrame = Instance.new("ScrollingFrame")

-- Buttons
local EdgelordButton = Instance.new("TextButton")
local MinecraftButton = Instance.new("TextButton")
local Soon1Button = Instance.new("TextButton")
local Soon2Button = Instance.new("TextButton")
local Soon3Button = Instance.new("TextButton")

-- UI Corners
local UICornerImageButton = Instance.new("UICorner")
local UICornerEdgelord = Instance.new("UICorner")
local UICornerMinecraft = Instance.new("UICorner")
local UICornerSoon1 = Instance.new("UICorner")
local UICornerSoon2 = Instance.new("UICorner")
local UICornerSoon3 = Instance.new("UICorner")

ScreenGui.Parent = game.CoreGui

-- Image Button
ImageButton.Parent = ScreenGui
ImageButton.Size = UDim2.new(0, 50, 0, 50) 
ImageButton.Position = UDim2.new(0, 28, 0, 238) 
ImageButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ImageButton.Image = "rbxassetid://15315284749"

UICornerImageButton.Parent = ImageButton
UICornerImageButton.CornerRadius = UDim.new(0, 10)

-- Scrolling Frame (Perfect Positioning)
ScrollingFrame.Parent = ScreenGui
ScrollingFrame.Size = UDim2.new(0, 139, 0, 165)  
ScrollingFrame.Position = UDim2.new(0, 97, 0, 122)  -- **Aligns bottom-left with ImageButton but slightly higher**
ScrollingFrame.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.Visible = false  
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 1, 0)  
ScrollingFrame.ScrollBarThickness = 3  
ScrollingFrame.ClipsDescendants = true  

-- Edgelord Button
EdgelordButton.Parent = ScrollingFrame
EdgelordButton.Size = UDim2.new(1, -20, 0, 35)  
EdgelordButton.Position = UDim2.new(0, 10, 0, 10)
EdgelordButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
EdgelordButton.Text = "EDGELORD"
EdgelordButton.TextScaled = true
EdgelordButton.TextColor3 = Color3.fromRGB(255, 255, 255)

UICornerEdgelord.Parent = EdgelordButton
UICornerEdgelord.CornerRadius = UDim.new(0, 10)

-- Minecraft Button
MinecraftButton.Parent = ScrollingFrame
MinecraftButton.Size = UDim2.new(1, -20, 0, 35)  
MinecraftButton.Position = UDim2.new(0, 10, 0, 55)  
MinecraftButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
MinecraftButton.Text = "MINECRAFT"
MinecraftButton.TextScaled = true
MinecraftButton.TextColor3 = Color3.fromRGB(255, 255, 255)

UICornerMinecraft.Parent = MinecraftButton
UICornerMinecraft.CornerRadius = UDim.new(0, 10)

-- "SOON" Buttons (Next to Minecraft)
Soon1Button.Parent = ScrollingFrame
Soon1Button.Size = UDim2.new(1, -20, 0, 35)  
Soon1Button.Position = UDim2.new(0, 10, 0, 100)
Soon1Button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Soon1Button.Text = "King Sbeve"
Soon1Button.TextScaled = true
Soon1Button.TextColor3 = Color3.fromRGB(255, 255, 255)

UICornerSoon1.Parent = Soon1Button
UICornerSoon1.CornerRadius = UDim.new(0, 10)


-- Toggle Frame Visibility
ImageButton.MouseButton1Click:Connect(function()
    ScrollingFrame.Visible = not ScrollingFrame.Visible
end)

--Script for buttons
EdgelordButton.MouseButton1Click:Connect(function()

if settings then
    local function setMaxQuality()
        settings().Rendering.QualityLevel = 21
    end

    setMaxQuality()
    game:GetService("Players").LocalPlayer.CharacterAdded:Connect(setMaxQuality)
end

-- Godmode
game:GetService("Players").LocalPlayer.Reset:FireServer()
wait(5)
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.workspace.Origo.CFrame * CFrame.new(0, -5, 0)
wait(1)
            -- Services and Variables
            local Players = game:GetService("Players")
            local ReplicatedStorage = game:GetService("ReplicatedStorage")
            local RunService = game:GetService("RunService")
            local player = Players.LocalPlayer
            local mouse = player:GetMouse()

            -- Slap Aura Variables
            local slapEnabled = false
            local slapDistance = 50  -- Set range to 45
            local slapCooldown = 1
            local lastSlapTime = 0
            local slapAnimCooldown = 1  
            local lastSlapAnimTime = 0  

            local auraParticles = {}  
            local auraVisible = true  

            local slapSound = Instance.new("Sound")
            slapSound.SoundId = "rbxassetid://858508159"
            slapSound.Volume = 150
            slapSound.Parent = game.Workspace  -- Place the sound in the workspace

            local function setupCharacter(character)
                local humanoid = character:WaitForChild("Humanoid")
                local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

                local idleAnimation = Instance.new("Animation")
                idleAnimation.AnimationId = "rbxassetid://16163355836"

                local walkAnimation = Instance.new("Animation")
                walkAnimation.AnimationId = "rbxassetid://16163350920"

                local slapAnimation = Instance.new("Animation")
                slapAnimation.AnimationId = "rbxassetid://16102717448"

                local idleAnimTrack = humanoid:LoadAnimation(idleAnimation)
                local walkAnimTrack = humanoid:LoadAnimation(walkAnimation)
                local slapAnimTrack = humanoid:LoadAnimation(slapAnimation)

                idleAnimTrack.Looped = true
                walkAnimTrack.Looped = true
                idleAnimTrack:Play()

                local function updateAnimation()
                    if humanoid.MoveDirection.Magnitude > 0 then
                        if not walkAnimTrack.IsPlaying then
                            idleAnimTrack:Stop()
                            walkAnimTrack:Play()
                        end
                    else
                        if not idleAnimTrack.IsPlaying then
                            walkAnimTrack:Stop()
                            idleAnimTrack:Play()
                        end
                    end
                end

                humanoid:GetPropertyChangedSignal("MoveDirection"):Connect(updateAnimation)

                local function createParticles()
                    for _, part in ipairs(character:GetChildren()) do
                        if part:IsA("BasePart") then
                            local auraParticle = Instance.new("ParticleEmitter")
                            auraParticle.Texture = "rbxassetid://833874434"
                            auraParticle.Brightness = 2
                            auraParticle.Color = ColorSequence.new(Color3.fromRGB(0, 0, 0))
                            auraParticle.LightEmission = 0.5
                            auraParticle.Size = NumberSequence.new(1.4)
                            auraParticle.Lifetime = NumberRange.new(0.5)
                            auraParticle.Rate = 130
                            auraParticle.Speed = NumberRange.new(1)
                            auraParticle.Parent = part
                            table.insert(auraParticles, auraParticle)

                            local glitchParticle = Instance.new("ParticleEmitter")
                            glitchParticle.Texture = "rbxassetid://3876444567"
                            glitchParticle.Brightness = 0.7
                            glitchParticle.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 22, 42)),
                                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(21, 42, 148)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 50, 148))
                            })
                            glitchParticle.LightEmission = 0.9
                            glitchParticle.Size = NumberSequence.new(1)
                            glitchParticle.Lifetime = NumberRange.new(0.1)
                            glitchParticle.Rate = 300
                            glitchParticle.Speed = NumberRange.new(2)
                            glitchParticle.Parent = part
                            table.insert(auraParticles, glitchParticle)
                        end
                    end
                end

                createParticles()

                local function activateSlapAura()
                    slapEnabled = true
                    wait(1)
                    slapEnabled = false
                end

                local function playSlapAnimation()
                    if tick() - lastSlapAnimTime < slapAnimCooldown then return end  
                    lastSlapAnimTime = tick()  

                    slapAnimTrack:Play()
                    slapAnimTrack.Looped = false
                end

                local function slapClosestPlayer()
                    if not slapEnabled then return end

                    local closestPlayer = nil
                    local closestDistance = slapDistance

                    for _, otherPlayer in pairs(Players:GetPlayers()) do
                        if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
                            local distance = (character.HumanoidRootPart.Position - otherPlayer.Character.HumanoidRootPart.Position).Magnitude

                            if distance <= closestDistance then
                                closestDistance = distance
                                closestPlayer = otherPlayer
                            end
                        end
                    end

                    if closestPlayer and tick() - lastSlapTime >= slapCooldown then
                        lastSlapTime = tick()
                        local head = closestPlayer.Character:FindFirstChild("Head")
                        if head then
                            -- Play the slap sound and animation when the aura slaps
                            slapSound:Play()  -- Ensure the slap sound plays here
                            
                            -- Fire the slap hit
                            local args = {head}
                            local generalRemote = ReplicatedStorage:FindFirstChild("GeneralHit")
                            if generalRemote then 
                                generalRemote:FireServer(unpack(args)) 
                            end
                        end
                    end
                end

                RunService.RenderStepped:Connect(function()
                    if slapEnabled then
                        slapClosestPlayer()
                    end
                end)

                return activateSlapAura, playSlapAnimation
            end

            local activateSlapAura, playSlapAnimation = setupCharacter(player.Character)

            local function toggleAura()
                auraVisible = not auraVisible
                for _, particle in ipairs(auraParticles) do
                    particle.Enabled = auraVisible
                end
            end

            local auraTool = Instance.new("Tool")
            auraTool.RequiresHandle = false
            auraTool.Name = "Aura"
            auraTool.Parent = player.Backpack

            auraTool.Activated:Connect(toggleAura)

            local slapTool = Instance.new("Tool")
            slapTool.RequiresHandle = false
            slapTool.Name = "Telekinetic"
            slapTool.Parent = player.Backpack

            -- Fixed: This connects the slap aura and animation to the activation of the Telekinetic tool
            slapTool.Activated:Connect(function()
                playSlapAnimation()
                activateSlapAura()  -- Ensure the slap aura is activated properly here
            end)

            local tpTool = Instance.new("Tool")
            tpTool.RequiresHandle = false
            tpTool.Name = "Click TP"
            tpTool.Parent = player.Backpack

            tpTool.Activated:Connect(function()
                local targetPosition = player:GetMouse().Hit.Position
                if targetPosition then
                    local character = player.Character
                    if character and character:FindFirstChild("HumanoidRootPart") then
                        character.HumanoidRootPart.CFrame = CFrame.new(targetPosition)
                    end
                end
            end)

            local function playMusic()
                local char = player.Character or player.CharacterAdded:Wait()
                local Sound = Instance.new("Sound")
                Sound.Parent = char
                Sound.SoundId = "rbxassetid://9133844756"
                Sound.Volume = 1
                Sound.Looped = true
                Sound:Play()

                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.Died:Connect(function()
                        Sound:Destroy()
                    end)
                end
            end

            playMusic()
end)

MinecraftButton.MouseButton1Click:Connect(function()
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local plagueActivated = false
local originalGloveName = "Plague"
local renamedGloveName = "minecraft"
local hasRenamed = false
local lastGlove = nil

-- Function to create GUI
local function createGUI()
    local gui = Instance.new("ScreenGui")
    gui.Parent = playerGui
    gui.Enabled = true  -- GUI is always enabled

    -- ImageButton instead of "E" button
    local imageButton = Instance.new("ImageButton")
    imageButton.Size = UDim2.new(0, 50, 0, 50)
    imageButton.Position = UDim2.new(0, 713, 0, 112)
    imageButton.BackgroundTransparency = 1
    imageButton.Image = "rbxassetid://138285072010165"
    imageButton.Parent = gui
    imageButton.ZIndex = 255 -- Adjust if needed

    local clickSound = Instance.new("Sound")  
    clickSound.SoundId = "rbxassetid://6042053626"  
    clickSound.Volume = 0.3
    clickSound.Parent = imageButton 

    return gui, imageButton, clickSound
end

local gui, imageButton, clickSound = createGUI()

-- Function to modify the Plague glove to use the Minecraft texture
local function modifyGloveAppearance(tool)
    if tool and tool:IsA("Tool") then
        for _, part in pairs(tool:GetDescendants()) do
            if part:IsA("BasePart") then
                for _, child in pairs(part:GetChildren()) do
                    if child:IsA("Texture") or child:IsA("Decal") then
                        child:Destroy() -- Remove old textures
                    end
                end
                local newTexture = Instance.new("Texture")
                newTexture.Texture = "rbxassetid://98743719767369"
                newTexture.Face = Enum.NormalId.Top
                newTexture.Parent = part
            end
        end
    end
end

-- Function to rename Plague glove and change appearance
local function renamePlagueGlove()
    local character = player.Character
    if character then
        local tool = character:FindFirstChild(originalGloveName)
        if tool and not hasRenamed and plagueActivated then
            tool.Name = renamedGloveName
            hasRenamed = true
            modifyGloveAppearance(tool)
            lastGlove = tool
        end
    end
end

-- Function to check if the player is holding the Plague glove
local function isHoldingPlague()
    local character = player.Character
    return character and character:FindFirstChild(renamedGloveName) -- Check for renamed glove
end

-- Function to update GUI visibility
local function updateGUI()
    local holding = isHoldingPlague()
    gui.Enabled = plagueActivated and holding
    imageButton.Active = plagueActivated and holding
end

-- Function to handle switching gloves
local function onGloveChange()
    hasRenamed = false
    plagueActivated = false -- Reset activation when switching gloves
    gui.Enabled = false -- Hide the GUI
    if lastGlove then
        lastGlove.Name = originalGloveName -- Reset name
        lastGlove = nil
    end
end

-- Function to handle respawn (keeps effect)
local function onRespawn()
    gui:Destroy()
    gui, imageButton, clickSound = createGUI()
    updateGUI()
    if plagueActivated then
        renamePlagueGlove()
    end
end

-- Function to activate the Minecraft-themed Plague glove immediately
local function activatePlagueGlove()
    local plagueDetector = workspace:FindFirstChild("Lobby") 
        and workspace.Lobby:FindFirstChild("Plague") 
        and workspace.Lobby.Plague:FindFirstChild("ClickDetector")

    if plagueDetector then
        fireclickdetector(plagueDetector)
        plagueActivated = true
        renamePlagueGlove()
        updateGUI()
    end
end

-- Automatically activate the Minecraft-themed Plague glove when the game starts
activatePlagueGlove()

-- Button function to spawn colored parts
imageButton.MouseButton1Click:Connect(function()
    if isHoldingPlague() and plagueActivated then
        clickSound:Play()  

        local character = player.Character  
        if character and character.PrimaryPart then  
            local colors = {  
                Color3.fromRGB(255, 255, 0),  
                Color3.fromRGB(255, 0, 0),  
                Color3.fromRGB(0, 0, 255),
                Color3.fromRGB(0, 255, 0)  
            }  

            local part = Instance.new("Part")  
            part.Size = Vector3.new(1.7, 0.4, 0.9)  
            part.Position = character.PrimaryPart.Position + (character.PrimaryPart.CFrame.LookVector * 2)  
            part.Color = colors[math.random(1, #colors)]  
            part.Anchored = false  
            part.Parent = game.Workspace  
        end  
    end  
end)

-- Handle glove changes and respawning
player.CharacterRemoving:Connect(onGloveChange)
player.CharacterAdded:Connect(onRespawn)
game:GetService("RunService").Stepped:Connect(updateGUI)
game:GetService("RunService").Stepped:Connect(function()
    if plagueActivated then
        renamePlagueGlove()
    end
end)
end)

Soon1Button.MouseButton1Click:Connect(function()
    local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local snowActivated = false
local originalGloveName = "Snow"
local renamedGloveName = "King Sbeve"
local hasRenamed = false
local lastGlove = nil
local rock = nil
local isRock = false -- Keeps track of rock state
local cooldown = false

-- Function to create GUI
local function createGUI()
    local gui = Instance.new("ScreenGui")
    gui.Parent = playerGui
    gui.Enabled = false

    local imageButton = Instance.new("ImageButton")  
    imageButton.Size = UDim2.new(0, 50, 0, 50)  
    imageButton.Position = UDim2.new(0, 713, 0, 112)  
    imageButton.BackgroundTransparency = 1  
    imageButton.Image = "rbxassetid://138285072010165"  
    imageButton.Parent = gui  
    imageButton.ZIndex = 255  
    imageButton.Active = true  
    
    return gui, imageButton
end

local gui, imageButton = createGUI()

-- Function to modify the Snow glove appearance
local function modifyGloveAppearance(tool)
    if tool and tool:IsA("Tool") then
        for _, part in pairs(tool:GetDescendants()) do
            if part:IsA("BasePart") then
                for _, child in pairs(part:GetChildren()) do
                    if child:IsA("Texture") or child:IsA("Decal") then
                        child:Destroy()
                    end
                end
                -- Remove lightning effects
                local sparkles = part:FindFirstChild("Sparkles")
                if sparkles then
                    sparkles:Destroy()
                end
                part.Color = Color3.fromRGB(60, 60, 60) -- Change to gray color
            end
        end
    end
end

-- Function to rename Snow glove and change appearance
local function renameSnowGlove()
    local character = player.Character
    if character then
        local tool = character:FindFirstChildOfClass("Tool")
        if tool and tool.Name == originalGloveName and not hasRenamed then
            tool.Name = renamedGloveName
            hasRenamed = true
            modifyGloveAppearance(tool)
            lastGlove = tool
        end
    end
end

-- Function to check if the player is holding the Snow glove
local function isHoldingSnow()
    local character = player.Character
    return character and character:FindFirstChildOfClass("Tool") and character:FindFirstChildOfClass("Tool").Name == renamedGloveName
end

-- Function to update GUI visibility
local function updateGUI()
    local holding = isHoldingSnow()
    gui.Enabled = snowActivated and holding
    imageButton.Active = snowActivated and holding
end

-- Function to handle switching gloves
local function onGloveChange()
    hasRenamed = false
    snowActivated = false
    gui.Enabled = false
    if lastGlove then
        lastGlove.Name = originalGloveName
        lastGlove = nil
    end
end

-- Function to handle respawn (keeps effect)
local function onRespawn()
    task.wait(1) -- Ensure character loads fully before modifying
    if snowActivated then
        renameSnowGlove()
        updateGUI()
    end
end

-- Auto-activate Snow glove modification
task.wait(1) -- Give time for character loading
local snowDetector = workspace:FindFirstChild("Lobby") and workspace.Lobby:FindFirstChild("Snow") and workspace.Lobby.Snow:FindFirstChild("ClickDetector")

if snowDetector then
    fireclickdetector(snowDetector)
    snowActivated = true
    renameSnowGlove()
    updateGUI()
end

-- Play animation before transforming into rock
local function playAnimation()
    local char = player.Character or player.CharacterAdded:Wait()
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    local animator = humanoid:FindFirstChildOfClass("Animator")

    if animator then  
        local animation = Instance.new("Animation")  
        animation.AnimationId = "rbxassetid://17332790610"  
        local animationTrack = animator:LoadAnimation(animation)  
        animationTrack:Play()  
        task.wait(1) -- Wait for animation before transforming  
    end
end

-- Transform the player into a rock
local function transformIntoRock()
    local char = player.Character or player.CharacterAdded:Wait()
    local root = char:WaitForChild("HumanoidRootPart")

    -- Create the rock  
    rock = Instance.new("Part")  
    rock.Size = Vector3.new(1, 1, 1)  
    rock.Anchored = false  
    rock.CanCollide = false  
    rock.Material = Enum.Material.Slate  
    rock.Parent = char  

    -- Weld the rock to the character  
    local weld = Instance.new("Weld")  
    weld.Part0 = root  
    weld.Part1 = rock  
    weld.Parent = rock  

    -- Move up while growing  
    local startY = root.Position.Y  
    local targetY = startY + 16  
    local step = (targetY - startY) / 35  

    for i = 1, 35 do  
        rock.Size = Vector3.new(i, i, i)  
        rock.Position = Vector3.new(root.Position.X, startY + (step * i), root.Position.Z)  
        weld.C0 = CFrame.new(0, -rock.Size.Y / 2, 0)  
        task.wait(0.05)  
    end  

    -- Add face decal to rock  
    local face = Instance.new("Decal")  
    face.Texture = "rbxassetid://18489913095"  
    face.Face = Enum.NormalId.Front  
    face.Parent = rock  

    isRock = true
end

-- Revert the player back to normal
local function revertToNormal()
    local char = player.Character
    if rock then
        rock:Destroy()
        rock = nil
    end
    isRock = false

    -- Reset character appearance  
    for _, part in pairs(char:GetChildren()) do  
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then  
            part.Color = Color3.fromRGB(255, 255, 255) -- Reset color  
            part.Material = Enum.Material.SmoothPlastic -- Reset material  
        end  
    end  

    -- Reset clothing and accessories  
    for _, item in pairs(char:GetChildren()) do  
        if item:IsA("Shirt") or item:IsA("Pants") or item:IsA("Accessory") or item:IsA("Hair") then  
            item:Destroy()  
        end  
    end
end

-- Toggle transformation (Stone -> Animation -> Rock)
imageButton.MouseButton1Click:Connect(function()
    -- Ensure no cooldown during the process
    if cooldown then return end
    cooldown = true

    -- Destroy the image button
    imageButton:Destroy()

    -- Check if the player is holding a glove (like "Snow" or "King Sbeve")
    local character = player.Character
    if character then
        local tool = character:FindFirstChildOfClass("Tool")
        if tool and (tool.Name == "Snow" or tool.Name == "King Sbeve") then
            tool:Destroy() -- Remove the tool from the player's hand
        end
    end

    -- If the player is in rock form, revert to normal
    if isRock then  
        revertToNormal()  
    else  
        -- First turn to stone  
        for _, part in pairs(player.Character:GetChildren()) do  
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then  
                part.Color = Color3.fromRGB(128, 128, 128) -- Stone-like color  
                part.Material = Enum.Material.Slate -- Stone material  
            end  
        end  

        task.wait(0.1) -- Wait briefly before playing the animation  
        playAnimation()  
        transformIntoRock()  
    end  

    task.wait(1)  
    cooldown = false
end)

-- Handle glove changes and respawning
player.CharacterRemoving:Connect(onGloveChange)
player.CharacterAdded:Connect(onRespawn)
game:GetService("RunService").Stepped:Connect(updateGUI)
game:GetService("RunService").Stepped:Connect(renameSnowGlove)
end)

local TextChatService = game:GetService("TextChatService")
local Players = game:GetService("Players")

-- Get the LocalPlayer (whoever runs this script)
local LocalPlayer = Players.LocalPlayer  
local StaffTag = "<font color='#FFA500'>[STAFF] </font>" -- Orange color

TextChatService.OnIncomingMessage = function(Message)
    local Player = Players:GetPlayerByUserId(Message.TextSource.UserId)
    if Player and Player == LocalPlayer then
        Message.PrefixText = StaffTag .. Message.PrefixText
    end
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function setupChatListener()
    LocalPlayer.Chatted:Connect(function(msg)
        local args = string.split(msg, " ")
        
        if args[1] == "/e" and args[2] == "setslap" and tonumber(args[3]) then
            local stats = LocalPlayer:FindFirstChild("leaderstats")
            if stats and stats:FindFirstChild("Slaps") then
                stats.Slaps.Value = tonumber(args[3])
            end
        end
    end)
end

setupChatListener()

LocalPlayer.CharacterAdded:Connect(function()
    setupChatListener()
end)
]]

while true do
    local v12

    v8, v12 = v6(v7, v8)

    if v8 == nil then
        break
    end

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Parent = _Frame
    _TextLabel2.Size = UDim2.new(0, 200, 0, 40)
    _TextLabel2.Position = UDim2.new(0, 50, 0, (v8 - 1) * 45 + 3)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = v12.text
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.Font = Enum.Font.SourceSansBold
    _TextLabel2.TextScaled = true
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

    local _Frame2 = Instance.new('Frame')

    _Frame2.Parent = _Frame
    _Frame2.Size = UDim2.new(0, 40, 0, 40)
    _Frame2.Position = UDim2.new(0, 256, 0, (v8 - 1) * 45 + 3)
    _Frame2.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
    _Frame2.BorderSizePixel = 0
    Instance.new('UICorner').Parent = _Frame2

    local _UIStroke2 = Instance.new('UIStroke')

    _UIStroke2.Parent = _Frame2
    _UIStroke2.Color = Color3.fromRGB(255, 255, 255)
    _UIStroke2.Thickness = 2

    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Parent = _Frame2
    _TextLabel3.Size = UDim2.new(0, 40, 0, 40)
    _TextLabel3.Position = UDim2.new(0, 0, 0, 2)
    _TextLabel3.Text = '\u{274c}'
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Font = Enum.Font.SourceSansBold
    _TextLabel3.TextScaled = true
    v9[v8] = _Frame2
    u10[v8] = _TextLabel3
end

local function v19()
    local _leaderstats = game.Players.LocalPlayer:FindFirstChild('leaderstats')

    if _leaderstats then
        local _Slaps = _leaderstats:FindFirstChild('Slaps')

        u10[2].Text = _Slaps and (_Slaps.Value >= 1000 and '\u{2705}' or '\u{274c}') or '\u{274c}'
    end
end

(function()
    local _LocalPlayer = game.Players.LocalPlayer
    local _BadgeService = game:GetService('BadgeService')
    local _id = u5[1].id
    local v23, v24 = pcall(function()
        return _BadgeService:UserHasBadgeAsync(_LocalPlayer.UserId, _id)
    end)

    u10[1].Text = v23 and (v24 and '\u{2705}') or '\u{274c}'
end)()
v19();
(function()
    local _LocalPlayer2 = game.Players.LocalPlayer
    local _BadgeService2 = game:GetService('BadgeService')
    local _id2 = u5[3].id
    local v28, v29 = pcall(function()
        return _BadgeService2:UserHasBadgeAsync(_LocalPlayer2.UserId, _id2)
    end)

    u10[3].Text = v28 and (v29 and '\u{2705}') or '\u{274c}'
end)()

local _leaderstats2 = game.Players.LocalPlayer:FindFirstChild('leaderstats')
local v31 = _leaderstats2 and _leaderstats2:FindFirstChild('Slaps')

if v31 then
    v31:GetPropertyChangedSignal('Value'):Connect(v19)
end

local _TextButton = Instance.new('TextButton')

_TextButton.Parent = _Frame
_TextButton.Size = UDim2.new(0, 100, 0, 40)
_TextButton.Position = UDim2.new(0, 10, 1, -50)
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 102, 255)
_TextButton.Text = 'Complete'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.TextScaled = true
_TextButton.Visible = false
_TextButton.AutoButtonColor = false
Instance.new('UICorner').Parent = _TextButton

local function v33()
    _TextButton.Visible = u10[1].Text == '\u{2705}' and (u10[2].Text == '\u{2705}' and u10[3].Text == '\u{2705}')
end

v33()
u10[1]:GetPropertyChangedSignal('Text'):Connect(v33)
u10[2]:GetPropertyChangedSignal('Text'):Connect(v33)
u10[3]:GetPropertyChangedSignal('Text'):Connect(v33)
_TextButton.MouseButton1Click:Connect(function()
    if _TextButton.Active then
        _TextButton.Active = false
        _TextButton.Text = 'Loading.'

        for _ = 1, 3 do
            wait(0.5)

            _TextButton.Text = _TextButton.Text .. '.'
        end

        wait(8)

        _TextButton.Text = 'Success'
        _TextButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)

        wait(1)
        _ScreenGui:Destroy()
        wait(0.1)

        if game.PlaceId == 6403373529 or game.PlaceId == 9020359053 then
            loadstring(u11)()
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = 'Success',
                Text = 'Thanks for using my Script',
                Duration = 5,
                Icon = 'rbxassetid://116804854776904',
            })
        end
    end
end)

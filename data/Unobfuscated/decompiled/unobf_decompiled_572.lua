
local _CoreGui = game:GetService('CoreGui')
local _Lighting = game:GetService('Lighting')
local _RunService = game:GetService('RunService')

game:GetService('UserInputService')

if _CoreGui:FindFirstChild('EliteOptimizer') then
    _CoreGui.EliteOptimizer:Destroy()
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'EliteOptimizer'
_ScreenGui.Parent = _CoreGui

local _Frame = Instance.new('Frame')

_Frame.Name = 'Main'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
_Frame.Size = UDim2.new(0, 270, 0, 380)
_Frame.Position = UDim2.new(0.5, -135, 0.4, -150)
_Frame.Active = true
_Frame.Draggable = true

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Parent = _Frame
_TextLabel.Size = UDim2.new(1, 0, 0, 50)
_TextLabel.Text = 'Optimizer v0.0.1'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 18
_TextLabel.BackgroundTransparency = 1

local function v14(p8, p9, p10)
    local _TextButton = Instance.new('TextButton')

    _TextButton.Parent = _Frame
    _TextButton.Position = UDim2.new(0.1, 0, 0, 60 + p9 * 52)
    _TextButton.Size = UDim2.new(0.8, 0, 0, 42)
    _TextButton.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    _TextButton.Text = p8
    _TextButton.TextColor3 = Color3.fromRGB(180, 180, 180)
    _TextButton.Font = Enum.Font.GothamMedium
    _TextButton.TextSize = 13

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 8)
    _UICorner2.Parent = _TextButton

    local u13 = false

    _TextButton.MouseButton1Click:Connect(function()
        u13 = not u13
        _TextButton.BackgroundColor3 = u13 and Color3.fromRGB(80, 0, 255) or Color3.fromRGB(30, 30, 35)
        _TextButton.TextColor3 = u13 and Color3.new(1, 1, 1) or Color3.fromRGB(180, 180, 180)

        p10(u13)
    end)
end

v14('Anti LAG', 1, function(p15)
    if p15 then
        settings().Physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.Always
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        _Lighting.GlobalShadows = false
        _Lighting.FogEnd = 9000000000
        _Lighting.Brightness = 2

        local v16 = _Lighting
        local v17, v18, v19 = pairs(v16:GetChildren())

        while true do
            local v20

            v19, v20 = v17(v18, v19)

            if v19 == nil then
                break
            end
            if v20:IsA('PostEffect') or (v20:IsA('BloomEffect') or (v20:IsA('BlurEffect') or (v20:IsA('DepthOfFieldEffect') or v20:IsA('SunRaysEffect')))) then
                v20.Enabled = false
            end
        end

        sethiddenproperty(game.Workspace.Terrain, 'Decoration', false)

        local v21, v22, v23 = pairs(game:GetDescendants())

        while true do
            local v24

            v23, v24 = v21(v22, v23)

            if v23 == nil then
                break
            end
            if v24:IsA('BasePart') and not v24:IsA('MeshPart') then
                v24.Material = Enum.Material.SmoothPlastic
            elseif v24:IsA('Texture') or v24:IsA('Decal') then
                v24.Transparency = 1
            end
        end
    else
        _Lighting.GlobalShadows = true

        sethiddenproperty(game.Workspace.Terrain, 'Decoration', true)
    end
end)
v14('FPS Unlocker', 0, function(p25)
    if p25 then
        setfpscap(9999)
    else
        setfpscap(60)
    end
end)
v14('FPS Booster', 2, function(p26)
    _G.ExtremeBoost = p26

    if p26 then
        local v27, v28, v29 = pairs(game:GetDescendants())

        while true do
            local v30

            v29, v30 = v27(v28, v29)

            if v29 == nil then
                break
            end
            if v30:IsA('ParticleEmitter') or (v30:IsA('Trail') or v30:IsA('Explosion')) then
                v30.Enabled = false
            end
        end
    end
end)
v14('Faster Keybind', 3, function(p31)
    _G.TSBMode = p31

    if p31 then
        _G.InputLink = _RunService.PreSimulation:Connect(function()
            if _G.TSBMode then
                setfpscap(9999)
            end
        end)
        _G.SpeedLink = game.Players.LocalPlayer.CharacterAdded:Connect(function(_)
            settings().Network.IncomingReplicationLag = 0
        end)

        local _LocalPlayer = game.Players.LocalPlayer

        if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid') then
            settings().Physics.AllowSleep = false
        end
    else
        if _G.InputLink then
            _G.InputLink:Disconnect()
        end
        if _G.SpeedLink then
            _G.SpeedLink:Disconnect()
        end

        settings().Physics.AllowSleep = true
    end
end)

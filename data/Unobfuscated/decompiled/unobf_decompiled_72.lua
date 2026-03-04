
local _Players = game:GetService('Players')
local _Lighting = game:GetService('Lighting')
local _StarterGui = game:GetService('StarterGui')
local _RunService = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer = _Players.LocalPlayer
local u7 = 999
local u8 = false
local u9 = false
local u10 = false
local u11 = false

task.spawn(function()
    local v12 = tick()
    local v13 = 0

    while true do
        _RunService.RenderStepped:Wait()

        v13 = v13 + 1

        if tick() - v12 >= 1 then
            v12 = tick()
            v13 = 0
        end

        task.wait(1 / math.clamp(u7, 30, 1000))
    end
end)

local function v14()
    if not u8 then
        u8 = true
        _Lighting.GlobalShadows = false
        _Lighting.EnvironmentDiffuseScale = 0
        _Lighting.EnvironmentSpecularScale = 0
        _Lighting.FogEnd = 10000000000
        _Lighting.Brightness = 1
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

        _StarterGui:SetCore('SendNotification', {
            Title = 'Vulkan Renderer',
            Text = 'Vulkan Renderer Enabled',
            Duration = 5,
        })
    end
end
local function v15()
    u7 = 999

    _StarterGui:SetCore('SendNotification', {
        Title = 'FPS Unlocker',
        Text = 'Unlimited FPS Simulated',
        Duration = 5,
    })
end
local function u17(p16)
    if p16:IsA('Texture') or (p16:IsA('Decal') or p16:IsA('SurfaceAppearance')) then
        p16:Destroy()
    elseif p16:IsA('ParticleEmitter') or (p16:IsA('Trail') or (p16:IsA('Beam') or (p16:IsA('Smoke') or (p16:IsA('Fire') or p16:IsA('Sparkles'))))) then
        p16.Enabled = false
    elseif p16:IsA('SpecialMesh') then
        p16.TextureId = ''
    elseif p16:IsA('BasePart') then
        p16.Material = Enum.Material.SmoothPlastic
        p16.Reflectance = 0
    end
end
local function v29()
    if not u9 then
        u9 = true
        _Lighting.GlobalShadows = false
        _Lighting.Brightness = 0.8
        _Lighting.FogEnd = 10000000000
        _Lighting.OutdoorAmbient = Color3.fromRGB(50, 50, 50)
        _Lighting.EnvironmentDiffuseScale = 0
        _Lighting.EnvironmentSpecularScale = 0

        local v18 = _Workspace
        local v19, v20, v21 = ipairs(v18:GetDescendants())

        while true do
            local v22

            v21, v22 = v19(v20, v21)

            if v21 == nil then
                break
            end

            u17(v22)
        end

        _Workspace.DescendantAdded:Connect(function(p23)
            task.wait()
            u17(p23)
        end)
        _LocalPlayer.CharacterAdded:Connect(function(p24)
            task.wait(1)

            local v25, v26, v27 = ipairs(p24:GetDescendants())

            while true do
                local v28

                v27, v28 = v25(v26, v27)

                if v27 == nil then
                    break
                end

                u17(v28)
            end
        end)
        _StarterGui:SetCore('SendNotification', {
            Title = 'Low Graphics Mode',
            Text = 'Visuals optimized for performance.',
            Duration = 5,
        })
    end
end
local function v36()
    if not u10 then
        u10 = true

        local v30 = _Lighting
        local v31, v32, v33 = ipairs(v30:GetChildren())

        while true do
            local v34

            v33, v34 = v31(v32, v33)

            if v33 == nil then
                break
            end
            if v34:IsA('Sky') then
                v34:Destroy()
            end
        end

        local _Sky = Instance.new('Sky')

        _Sky.Name = 'NoTextureSky'
        _Sky.SkyboxBk = ''
        _Sky.SkyboxDn = ''
        _Sky.SkyboxFt = ''
        _Sky.SkyboxLf = ''
        _Sky.SkyboxRt = ''
        _Sky.SkyboxUp = ''
        _Sky.Parent = _Lighting
        _Lighting.GlobalShadows = false
        _Lighting.Brightness = 1
        _Lighting.FogEnd = 10000000000
        _Lighting.OutdoorAmbient = Color3.new(0, 0, 0)
        _Lighting.EnvironmentDiffuseScale = 0
        _Lighting.EnvironmentSpecularScale = 0

        _StarterGui:SetCore('SendNotification', {
            Title = 'No-Texture Sky',
            Text = 'Sky textures removed.',
            Duration = 5,
        })
    end
end
local function v42()
    if not u11 then
        u11 = true

        local v37 = _Workspace
        local v38, v39, v40 = ipairs(v37:GetDescendants())

        while true do
            local v41

            v40, v41 = v38(v39, v40)

            if v40 == nil then
                break
            end
            if v41:IsA('ParticleEmitter') or (v41:IsA('Trail') or (v41:IsA('Beam') or (v41:IsA('Smoke') or (v41:IsA('Fire') or (v41:IsA('Sparkles') or (v41:IsA('PointLight') or (v41:IsA('SurfaceLight') or v41:IsA('SpotLight')))))))) then
                v41.Enabled = false
            end
        end

        _StarterGui:SetCore('SendNotification', {
            Title = 'Lights & Particles',
            Text = 'Removed for performance',
            Duration = 5,
        })
    end
end
local function v43()
    workspace.Terrain.WaterWaveSize = 0
    workspace.Terrain.WaterWaveSpeed = 0
    workspace.Terrain.WaterReflectance = 0
    workspace.Terrain.WaterTransparency = 0
    _Lighting.EnvironmentDiffuseScale = 0
    _Lighting.EnvironmentSpecularScale = 0

    _StarterGui:SetCore('SendNotification', {
        Title = 'Terrain Optimized',
        Text = 'Water & terrain simplified',
        Duration = 5,
    })
end

local v44 = _LocalPlayer
local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer.WaitForChild(v44, 'PlayerGui'))

_ScreenGui.Name = 'PerformanceBoostGUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 350, 0, 300)
_Frame.Position = UDim2.new(0.3, 0, 0.3, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, -40, 0, 35)
_TextLabel.Position = UDim2.new(0, 10, 0, 0)
_TextLabel.Text = 'Joshzz FPS Booster V3 Panel'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 16
_TextLabel.BackgroundTransparency = 1

local _ImageButton = Instance.new('ImageButton', _Frame)

_ImageButton.Size = UDim2.new(0, 30, 0, 30)
_ImageButton.Position = UDim2.new(1, -35, 0, 5)
_ImageButton.Image = 'rbxassetid://6031094678'
_ImageButton.ImageColor3 = Color3.fromRGB(255, 0, 0)
_ImageButton.BackgroundTransparency = 1

_ImageButton.MouseButton1Click:Connect(function()
    _Frame.Visible = false
end)

local _TextButton = Instance.new('TextButton', _ScreenGui)

_TextButton.Size = UDim2.new(0, 50, 0, 50)
_TextButton.Position = UDim2.new(1, -60, 0, 20)
_TextButton.AnchorPoint = Vector2.new(0, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Text = '( JZ )'
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 18
_TextButton.BorderSizePixel = 0
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 25)

_TextButton.MouseButton1Click:Connect(function()
    _Frame.Visible = not _Frame.Visible
end)

local function v55(p50, p51, p52, p53)
    local _TextButton2 = Instance.new('TextButton', p50)

    _TextButton2.Size = UDim2.new(1, -20, 0, 40)
    _TextButton2.BackgroundColor3 = p53 or Color3.fromRGB(60, 60, 60)
    _TextButton2.Text = p51
    _TextButton2.TextColor3 = Color3.new(1, 1, 1)
    _TextButton2.Font = Enum.Font.GothamBold
    _TextButton2.TextSize = 14
    _TextButton2.BorderSizePixel = 0
    _TextButton2.LayoutOrder = 1
    Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

    _TextButton2.MouseButton1Click:Connect(p52)

    return _TextButton2
end

local _Frame2 = Instance.new('Frame', _Frame)

_Frame2.Size = UDim2.new(1, 0, 1, -40)
_Frame2.Position = UDim2.new(0, 0, 0, 40)
_Frame2.BackgroundTransparency = 1

local _Frame3 = Instance.new('Frame', _Frame)

_Frame3.Size = UDim2.new(1, 0, 1, -40)
_Frame3.Position = UDim2.new(0, 0, 0, 40)
_Frame3.BackgroundTransparency = 1
_Frame3.Visible = false

local _UIListLayout = Instance.new('UIListLayout', _Frame2)

_UIListLayout.Padding = UDim.new(0, 10)
_UIListLayout.FillDirection = Enum.FillDirection.Vertical
_UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

local _UIListLayout2 = Instance.new('UIListLayout', _Frame3)

_UIListLayout2.Padding = UDim.new(0, 10)
_UIListLayout2.FillDirection = Enum.FillDirection.Vertical
_UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
_UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder

v55(_Frame2, 'Vulkan Renderer', v14)
v55(_Frame2, 'FPS Unlock (Unlimited)', v15)
v55(_Frame2, 'Low Graphics (No Texture)', v29)
v55(_Frame2, 'Low-Texture Sky', v36)
v55(_Frame2, '\u{fffd}\u{fffd} Page 2', function()
    _Frame2.Visible = false
    _Frame3.Visible = true
    _Frame.Size = UDim2.new(0, 350, 0, 300)
end, Color3.fromRGB(40, 120, 40))
v55(_Frame3, 'Remove Lights & Particles', v42)
v55(_Frame3, 'Optimize Terrain & Water', v43)

local _TextBox = Instance.new('TextBox', _Frame3)

_TextBox.Size = UDim2.new(1, -20, 0, 40)
_TextBox.PlaceholderText = 'Adjustable Fps...'
_TextBox.Text = ''
_TextBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.Font = Enum.Font.GothamBold
_TextBox.TextSize = 14
_TextBox.LayoutOrder = 10
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 8)

local v61 = _TextBox

_TextBox.GetPropertyChangedSignal(v61, 'Text'):Connect(function()
    local v62 = tonumber(_TextBox.Text)

    if v62 and 0 < v62 then
        u7 = math.clamp(v62, 30, 999)

        _StarterGui:SetCore('SendNotification', {
            Title = 'Adjustable FPS',
            Text = 'FPS set to ' .. u7,
            Duration = 2,
        })
    end
end)
v55(_Frame3, '\u{fffd}\u{fffd} Return to Page 1', function()
    _Frame3.Visible = false
    _Frame2.Visible = true
    _Frame.Size = UDim2.new(0, 350, 0, 300)
end, Color3.fromRGB(40, 180, 40))

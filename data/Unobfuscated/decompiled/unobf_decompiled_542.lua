
local v1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local u4 = v1:CreateWindow({
    Title = 'Ambrion Hub | Rivals V3',
    SubTitle = 'Developed by arayz and blizzy',
    TabWidth = 180,
    Size = UDim2.fromOffset(640, 420),
    Acrylic = true,
    Theme = 'Rose',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v5 = {}
local v6 = u4

v5.Settings = u4.AddTab(v6, {
    Title = 'Settings',
    Icon = 'settings',
})

local v7 = u4

v5.Aimbot = u4.AddTab(v7, {
    Title = 'Aimbot',
    Icon = 'crosshair',
})

local v8 = u4

v5.SilentAim = u4.AddTab(v8, {
    Title = 'Silent Aim',
    Icon = 'target',
})

local v9 = u4

v5.Visuals = u4.AddTab(v9, {
    Title = 'Visuals',
    Icon = 'eye',
})

local v10 = u4

v5.Misc = u4.AddTab(v10, {
    Title = 'Misc',
    Icon = 'archive',
})

v2:SetLibrary(v1)
v3:SetLibrary(v1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('FluentScriptHub')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(v5.Settings)
v2:BuildConfigSection(v5.Settings)

local v11 = u4

u4.SelectTab(v11, 1)
v1:Notify({
    Title = 'Fluent',
    Content = 'The settings tab has been loaded.',
    Duration = 8,
})

local _Players = game:GetService('Players')
local _Workspace = game:GetService('Workspace')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = _Workspace.CurrentCamera
local u18 = false
local u19 = 'Head'
local u20 = false
local u21 = false
local u22 = false
local u23 = 'Closest'

local function u43()
    if u23 == 'None' then
        return nil
    end

    local _Character = _LocalPlayer.Character

    if _Character then
        _Character = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
    end
    if _Character then
        local u25 = nil
        local _huge = math.huge

        local function v32(p27)
            if p27 and (p27:IsA('Model') and (p27:FindFirstChild('Humanoid') and p27:FindFirstChild(u19))) then
                local v28 = p27[u19]
                local _Magnitude = (v28.Position - _Character.Position).Magnitude

                if _Magnitude < _huge then
                    if u21 then
                        local v30 = RaycastParams.new()

                        v30.FilterDescendantsInstances = {
                            _LocalPlayer.Character,
                        }
                        v30.FilterType = Enum.RaycastFilterType.Blacklist

                        local v31 = _Workspace:Raycast(_CurrentCamera.CFrame.Position, (v28.Position - _CurrentCamera.CFrame.Position).Unit * 1000, v30)

                        if v31 and v31.Instance:IsDescendantOf(p27) then
                            _huge = _Magnitude
                            u25 = p27
                        end
                    else
                        _huge = _Magnitude
                        u25 = p27
                    end
                end
            end
        end

        local v33 = _Players
        local v34, v35, v36 = ipairs(v33:GetPlayers())

        while true do
            local v37

            v36, v37 = v34(v35, v36)

            if v36 == nil then
                break
            end
            if v37 ~= _LocalPlayer and (not u20 or v37.Team ~= _LocalPlayer.Team) then
                v32(v37.Character)
            end
        end

        if u22 then
            local v38 = _Workspace
            local v39, v40, v41 = ipairs(v38:GetDescendants())

            while true do
                local v42

                v41, v42 = v39(v40, v41)

                if v41 == nil then
                    break
                end

                v32(v42)
            end
        end

        return u25
    end
end
local function u45(p44)
    if p44 then
        _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, p44)
    end
end

function aimAtTarget()
    local u46 = nil
    local _ = _RunService.RenderStepped:Connect(function()
        if not u18 then
            u46:Disconnect()

            return
        end

        local v47 = u43()

        if v47 and (v47:FindFirstChild(u19) and (v47:FindFirstChild('Humanoid') and v47.Humanoid.Health > 0)) then
            local v48 = v47[u19]

            while u18 and (v47 and (v47:FindFirstChild(u19) and v47.Humanoid.Health > 0)) do
                u45(v48.Position)

                if u21 then
                    local v49 = RaycastParams.new()

                    v49.FilterDescendantsInstances = {
                        _LocalPlayer.Character,
                    }
                    v49.FilterType = Enum.RaycastFilterType.Blacklist

                    local v50 = _Workspace:Raycast(_CurrentCamera.CFrame.Position, (v48.Position - _CurrentCamera.CFrame.Position).Unit * 1000, v49)

                    if not (v50 and v50.Instance:IsDescendantOf(v47)) then
                        break
                    end
                end

                _RunService.RenderStepped:Wait()
            end
        end
    end)
end

local _aimbot_toggle = v5.Aimbot:AddToggle('aimbot_toggle', {
    Title = 'Enable Aimbot',
    Default = false,
})
local v52 = _aimbot_toggle

_aimbot_toggle.OnChanged(v52, function(p53)
    u18 = p53

    if u18 then
        aimAtTarget()
    end
end)
v5.Aimbot:AddParagraph({
    Title = 'Toggle Key',
    Content = 'Press Q to toggle Aimbot',
})
v5.Aimbot:AddDropdown('aim_part', {
    Title = 'Aim Part',
    Values = {
        'Head',
        'HumanoidRootPart',
    },
    Default = 'Head',
}):OnChanged(function(p54)
    u19 = p54
end)
v5.Aimbot:AddToggle('team_check', {
    Title = 'Team Check',
    Default = false,
}):OnChanged(function(p55)
    u20 = p55
end)
v5.Aimbot:AddToggle('wall_check', {
    Title = 'Wall Check',
    Default = false,
}):OnChanged(function(p56)
    u21 = p56
end)
v5.Aimbot:AddToggle('target_npcs', {
    Title = 'Target NPCs',
    Default = false,
}):OnChanged(function(p57)
    u22 = p57
end)
v5.Aimbot:AddDropdown('aim_target', {
    Title = 'Target Mode',
    Values = {
        'Closest',
        'None',
    },
    Default = 'Closest',
}):OnChanged(function(p58)
    u23 = p58
end)

local u59 = false

local function u68()
    local _huge2 = math.huge
    local v61 = _Players
    local v62, v63, v64 = pairs(v61:GetPlayers())
    local v65 = nil

    while true do
        local v66

        v64, v66 = v62(v63, v64)

        if v64 == nil then
            break
        end
        if v66 ~= _LocalPlayer and v66.Character and v66.Character:FindFirstChild('Head') then
            local _Magnitude2 = (v66.Character.HumanoidRootPart.Position - _CurrentCamera.CFrame.Position).Magnitude

            if _Magnitude2 < _huge2 then
                v65 = v66
                _huge2 = _Magnitude2
            end
        end
    end

    if v65 and v65.Character and v65.Character:FindFirstChild('Head') then
        return v65.Character.Head
    else
        return nil
    end
end

_UserInputService.InputBegan:Connect(function(p69, p70)
    if not p70 then
        if p69.KeyCode == Enum.KeyCode.Q then
            u18 = not u18

            _aimbot_toggle:SetValue(u18)

            if u18 then
                aimAtTarget()
            end
        end

        local v71 = p69.UserInputType == Enum.UserInputType.MouseButton1 and (u59 and u68())

        if v71 then
            _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v71.Position)

            local _Attack = game.ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('Attack')

            if _Attack then
                _Attack:FireServer(v71)
            end
        end
    end
end)
v5.SilentAim:AddParagraph({
    Title = 'Silent Aim Instructions',
    Content = '\r\n1. Use the toggle below to enable Silent Aim.\r\n2. When enabled, aim at a target and hold the left mouse button to silent aim.\r\n3. The FOV circle indicates the area where targets can be hit.\r\n',
})
v5.SilentAim:AddToggle('SilentAimToggle', {
    Title = 'Toggle Silent Aim',
    Default = false,
}):OnChanged(function(p73)
    u59 = p73

    if u59 then
        print('Silent Aim is now active.')
    else
        print('Silent Aim has been disabled.')
    end
end)

local u74 = nil
local u75 = 160

(function()
    u74 = Drawing.new('Circle')
    u74.Radius = u75
    u74.Position = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)
    u74.Thickness = 1
    u74.Color = Color3.fromRGB(76, 119, 228)
    u74.Transparency = 1
    u74.Visible = false

    game:GetService('RunService').RenderStepped:Connect(function()
        if u74 then
            u74.Position = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)
        end
    end)
end)()

local u76 = {
    Green = Color3.fromRGB(0, 255, 0),
    Blue = Color3.fromRGB(0, 0, 255),
    Red = Color3.fromRGB(255, 0, 0),
    Yellow = Color3.fromRGB(255, 255, 0),
    Orange = Color3.fromRGB(255, 165, 0),
    Purple = Color3.fromRGB(128, 0, 128),
}
local _Red = u76.Red
local u78 = true

local function u80(p79)
    return _Workspace:FindFirstChild(p79.Name)
end
local function u84(p81)
    local _HumanoidRootPart = p81:FindFirstChild('HumanoidRootPart')
    local v83 = _HumanoidRootPart and _HumanoidRootPart:FindFirstChild('Highlight')

    if v83 then
        v83.FillColor = _Red
    end
end
local function u89(p85, p86)
    if p85 ~= _LocalPlayer then
        local _HumanoidRootPart2 = p86:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart2 and not _HumanoidRootPart2:FindFirstChild('Highlight') then
            local _Highlight = Instance.new('Highlight')

            _Highlight.Name = 'Highlight'
            _Highlight.Adornee = p86
            _Highlight.Parent = _HumanoidRootPart2
            _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            _Highlight.FillColor = _Red
            _Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
            _Highlight.FillTransparency = 0.5
        end
    end
end
local function u93(p90)
    local _HumanoidRootPart3 = p90:FindFirstChild('HumanoidRootPart')
    local v92 = _HumanoidRootPart3 and _HumanoidRootPart3:FindFirstChild('Highlight')

    if v92 then
        v92:Destroy()
    end
end
local function u100()
    local v94 = _Players
    local v95, v96, v97 = pairs(v94:GetPlayers())

    while true do
        local v98

        v97, v98 = v95(v96, v97)

        if v97 == nil then
            break
        end

        local v99 = u80(v98)

        if v99 then
            if u78 then
                u89(v98, v99)
                u84(v99)
            else
                u93(v99)
            end
        end
    end
end

game:GetService('RunService').RenderStepped:Connect(u100)
v5.Visuals:AddToggle('ESPToggle', {
    Title = 'Enable ESP',
    Default = true,
}):OnChanged(function(p101)
    u78 = p101
end)
v5.Visuals:AddDropdown('ESPColour', {
    Title = 'ESP Colour',
    Values = {
        'Green',
        'Blue',
        'Red',
        'Yellow',
        'Orange',
        'Purple',
    },
    Multi = false,
    Default = 'Red',
}):OnChanged(function(p102)
    _Red = u76[p102]

    u100()
end)
v5.Misc:AddToggle('BackTPToggle', {
    Title = 'Enable Back Teleporting (Q)',
    Default = true,
}):OnChanged(function() end)
v1:Notify({
    Title = 'Atlas Client Loaded...!',
    Content = 'Welcome to Atlas Rivals V3',
    Duration = 10,
})
v5.Misc:AddButton({
    Title = 'Fps Booster',
    Description = 'Recommended On Low End Devices Only.',
    Callback = function()
        u4:Dialog({
            Title = 'FPS BOOSTER',
            Content = 'This will Boost your fps by 100 FRAMES and make your game smoother (recommended on low end devices)',
            Buttons = {
                {
                    Title = 'Continue',
                    Callback = function()
                        local function u151()
                            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

                            local function u108(p103)
                                if p103:IsA('Texture') or p103:IsA('Decal') then
                                    p103:Destroy()
                                elseif p103:IsA('BasePart') then
                                    p103.Material = Enum.Material.Plastic
                                    p103.CastShadow = false
                                    p103.Reflectance = 0
                                    p103.Color = Color3.fromRGB(50, 50, 50)
                                elseif p103:IsA('Model') and p103.Name:lower():find('tree') then
                                    p103:Destroy()
                                end

                                local v104, v105, v106 = ipairs(p103:GetChildren())

                                while true do
                                    local v107

                                    v106, v107 = v104(v105, v106)

                                    if v106 == nil then
                                        break
                                    end

                                    u108(v107)
                                end
                            end

                            local v109, v110, v111 = ipairs(game.Workspace:GetDescendants())
                            local v112 = u108

                            while true do
                                local v113

                                v111, v113 = v109(v110, v111)

                                if v111 == nil then
                                    break
                                end

                                v112(v113)
                            end

                            local v114, v115, v116 = ipairs(game:GetService('Players'):GetPlayers())

                            local function u122(p117)
                                if p117.Character and p117.Character:FindFirstChild('Humanoid') then
                                    local v118, v119, v120 = ipairs(p117.Character:GetChildren())

                                    while true do
                                        local v121

                                        v120, v121 = v118(v119, v120)

                                        if v120 == nil then
                                            break
                                        end
                                        if v121:IsA('Accessory') or v121:IsA('Clothing') then
                                            v121:Destroy()
                                        elseif v121:IsA('BasePart') then
                                            v121.Color = Color3.fromRGB(255, 255, 255)
                                            v121.Material = Enum.Material.SmoothPlastic
                                        end
                                    end
                                end
                            end

                            while true do
                                local u123

                                v116, u123 = v114(v115, v116)

                                if v116 == nil then
                                    break
                                end

                                u122(u123)
                                u123.CharacterAdded:Connect(function(_)
                                    u122(u123)
                                end)
                            end

                            game:GetService('Players').PlayerAdded:Connect(function(p124)
                                p124.CharacterAdded:Connect(function(_)
                                    u122(p124)
                                end)
                            end)

                            local _Lighting = game:GetService('Lighting')

                            _Lighting.Bloom.Enabled = false
                            _Lighting.SunRays.Enabled = false
                            _Lighting.ColorCorrection.Enabled = false
                            _Lighting.Blur.Enabled = false
                            _Lighting.Ambient = Color3.fromRGB(10, 10, 10)
                            _Lighting.Brightness = 1
                            _Lighting.OutdoorAmbient = Color3.fromRGB(10, 10, 10)
                            _Lighting.FogEnd = 50
                            _Lighting.FogStart = 0
                            _Lighting.FogColor = Color3.fromRGB(10, 10, 10)
                            _Lighting.ClockTime = 0
                            game:GetService('Workspace').StreamingEnabled = true
                            game:GetService('Workspace').StreamingMinRadius = 32
                            game:GetService('Workspace').StreamingTargetRadius = 64
                            settings().Rendering.AutoFRMLevel = Enum.AutomaticSizing.FramerateBoost
                            settings().Rendering.EnableFRM = true
                            settings().Rendering.EagerBulkAsyncContentLoad = true
                            game:GetService('Lighting').GlobalShadows = false

                            local v126, v127, v128 = ipairs(game.Workspace:GetDescendants())

                            while true do
                                local v129, v130 = v126(v127, v128)

                                if v129 == nil then
                                    break
                                end

                                v128 = v129

                                if v130:IsA('BasePart') and v130.Shape ~= Enum.PartType.Block then
                                    v130.Shape = Enum.PartType.Block
                                end
                            end

                            local v131, v132, v133 = ipairs(game.Workspace:GetDescendants())

                            while true do
                                local v134, v135 = v131(v132, v133)

                                if v134 == nil then
                                    break
                                end

                                v133 = v134

                                if v135:IsA('Decal') then
                                    v135:Destroy()
                                end
                            end

                            local v136, v137, v138 = ipairs(game:GetService('StarterGui'):GetDescendants())

                            while true do
                                local v139, v140 = v136(v137, v138)

                                if v139 == nil then
                                    break
                                end

                                v138 = v139

                                if v140:IsA('GuiObject') then
                                    v140.BackgroundTransparency = 0.4

                                    if v140:IsA('UICorner') then
                                        v140:Destroy()
                                    end
                                end
                            end

                            game:GetService('RunService'):Set3dRenderingEnabled(false)

                            settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level00
                            settings().Rendering.EnableDamageOverlay = false
                            settings().Rendering.EnableShadows = false
                            settings().Rendering.AnisotropicFiltering = false
                            settings().Rendering.RenderFidelity = Enum.RenderFidelity.Performance
                            settings().Rendering.FrameBufferEnabled = false

                            local v141, v142, v143 = ipairs(game:GetService('Players'):GetPlayers())

                            while true do
                                local v144, v145 = v141(v142, v143)

                                if v144 == nil then
                                    break
                                end

                                v143 = v144

                                if v145.Character and v145.Character:FindFirstChild('Humanoid') then
                                    local _Humanoid = v145.Character:FindFirstChild('Humanoid')

                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                                    _Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics, false)
                                end
                            end

                            local v147, v148, v149 = pairs({
                                FFlagDebugDisableTelemetryPoint = 'True',
                                FFlagDebugDisableTelemetryV2Counter = 'True',
                                FFlagDebugDisableTelemetryV2Event = 'True',
                                FFlagDebugDisableTelemetryV2Stat = 'True',
                                FFlagDebugSkyGray = 'true',
                                FFlagDebugDisplayFPS = 'True',
                                FIntFRMMinGrassDistance = 0,
                                FIntFRMMaxGrassDistance = 0,
                                FIntRenderGrassDetailStrands = 0,
                                FintRenderGrassHeightScaler = 0,
                                DFIntMaxFrameBufferSize = '4',
                                DebugGraphicsDisableVulkan = 'True',
                                DebugGraphicsDisableVulkan11 = 'True',
                                DebugGraphicsDisableOpenGL = 'True',
                                DebugGraphicPreferD3D11 = 'True',
                                FIntRobloxGuiBlurIntensity = '0',
                                FIntFullscreenTitleBarTriggerDelayMillis = '3600000',
                                FFlagFastGPULightCulling3 = 'True',
                                FFlagNewLightAttenuation = 'True',
                                FFlagDisablePostFx = 'True',
                                DFIntClientLightingTechnologyChangedTelemetryHundredthsPercent = '0',
                                DFIntClientLightingEnvmapPlacementTelemetryHundredthsPercent = '100',
                                FIntMockClientLightingTechnologyIxpExperimentMode = '0',
                                FIntMockClientLightingTechnologyIxpExperimentQualityLevel = '7',
                            })

                            while true do
                                local v150

                                v149, v150 = v147(v148, v149)

                                if v149 == nil then
                                    break
                                end

                                settings()[v149] = v150
                            end
                        end

                        u151()
                        game:GetService('Players').PlayerAdded:Connect(function(p152)
                            p152.CharacterAdded:Connect(function(_)
                                u151()
                            end)
                        end)
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function() end,
                },
            },
        })
    end,
})
v2:SetLibrary(v1)
v3:SetLibrary(v1)
v3:SetFolder('AimbotScript')
v2:SetFolder('AimbotScript/Settings')
v2:LoadAutoloadConfig()
loadstring(game:HttpGet('https://raw.githubusercontent.com/VisioneducationOfLuaCoding/Adverts/refs/heads/main/Ambrion%20Hub', true))()

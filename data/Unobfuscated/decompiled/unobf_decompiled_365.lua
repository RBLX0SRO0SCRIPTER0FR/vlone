
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/CludeHub/SourceCludeLib/refs/heads/main/NerverLoseLibEdited.lua'))()

loadstring(game:HttpGet('https://raw.githubusercontent.com/CludeHub/SourceCludeLib/refs/heads/main/loader.Function.lua'))():Add(function()
    local _CLUDESHADE = u1:AddWindow('CLUDESHADE', 'RTX Cheat menu', 'original')

    _CLUDESHADE:AddTabLabel('Main')

    local _Graphics = _CLUDESHADE:AddTab('Graphics', 'sun')
    local _Night = _Graphics:AddSection('Night', 'left')
    local _Day = _Graphics:AddSection('Day', 'right')
    local _Main = _Graphics:AddSection('Main', 'left')
    local _Main2 = _Graphics:AddSection('Main', 'right')

    _Graphics:AddSection('Settings', 'right')
    _Graphics:AddSection('Settings', 'left')

    local v8 = _Main

    _Main.Hide(v8)

    local v9 = _Main2

    _Main2.Hide(v9)

    local v10 = _Night

    _Night.AddButton(v10, 'Night RTX', function()
        _Night:Hide()
        _Day:Hide()
        _Main:Show()
    end)

    local v11 = _Day

    _Day.AddButton(v11, 'Day RTX', function()
        _Night:Hide()
        _Day:Hide()
        _Main2:Show()
    end)

    local _Lighting = game:GetService('Lighting')
    local _Players = game:GetService('Players')
    local _RunService = game:GetService('RunService')
    local _UserInputService = game:GetService('UserInputService')
    local _LocalPlayer = _Players.LocalPlayer
    local _CurrentCamera = workspace.CurrentCamera

    local function u23()
        local v18 = _Lighting
        local v19, v20, v21 = ipairs(v18:GetDescendants())

        while true do
            local v22

            v21, v22 = v19(v20, v21)

            if v21 == nil then
                break
            end
            if v22:IsA('Atmosphere') or v22:IsA('Sky') then
                v22:Destroy()
            end
        end
    end
    local function u27()
        local function v26(p24)
            local v25 = Instance.new(p24)

            v25.Name = 'M8roY'
            v25.Parent = _Lighting

            return v25
        end

        v26('ColorCorrectionEffect').Brightness = 0.1

        v26('BloomEffect')
        v26('DepthOfFieldEffect')
        v26('SunRaysEffect')
        v26('Sky')
        v26('Atmosphere')
    end
    local function u32()
        local v28, v29, v30 = ipairs(workspace:GetDescendants())

        while true do
            local v31

            v30, v31 = v28(v29, v30)

            if v30 == nil then
                break
            end
            if v31:IsA('ParticleEmitter') then
                v31.Rate = math.max(v31.Rate, 6)
                v31.LightEmission = 0.6
                v31.LightInfluence = 0.3
            end
        end
    end
    local function u38()
        local v33, v34, v35 = ipairs({
            'P9TC2',
            'vA5C3',
            'DR9ww',
            '0nurp',
            'R94w0',
            'cr0VR',
            '3ow3N',
            's0Gz6',
            '54hV8',
            'xB5jv',
            'E7FH3',
            'a6tIU',
            '78s6s',
            'q4f1X',
            'L8ely',
            '5Jdzo',
            'L1M60',
            'j2Csd',
            'HY59A',
            'OirQj',
            'ud7wD',
            '65fuz',
            '3x2n3',
            'EJ8Na',
            'hljqE',
            '2OXMt',
            'Nc4J9',
            'OdRmQ',
            'KvHse',
            'ypOq6',
            'Dj55d',
            'Y81g4',
            'MU2UJ',
            'q3H32',
            'lAF00',
        })

        while true do
            local v36

            v35, v36 = v33(v34, v35)

            if v35 == nil then
                break
            end

            local _IntValue = Instance.new('IntValue')

            _IntValue.Name = v36
            _IntValue.Parent = _Lighting
        end
    end
    local function u41(p39, p40)
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level21
        _Lighting.ClockTime = p39
        _Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
        _Lighting.GlobalShadows = true
        _Lighting.EnvironmentSpecularScale = 0.255
        _Lighting.Technology = Enum.Technology.Future
        _Lighting.GeographicLatitude = -15.12
        _Lighting.Ambient = Color3.fromRGB(2, 2, 2)
        _Lighting.OutdoorAmbient = Color3.fromRGB(51, 54, 67)
        _Lighting.ExposureCompensation = 0.85
        _Lighting.Brightness = p40
        _Lighting.ColorShift_Top = Color3.fromRGB(255, 247, 237)
        _Lighting.EnvironmentDiffuseScale = 0.203
        _Lighting.FogStart = 0
        _Lighting.FogEnd = 10000000000
        _Lighting.FogColor = Color3.new(1, 1, 1)

        u23()
        u27()
        u32()
        u38()
    end

    local u42 = 0
    local u43 = nil

    local function u51()
        if u43 then
            u43:Disconnect()
        end

        local v44 = workspace:WaitForChild(_LocalPlayer.Name)
        local _Humanoid = v44:WaitForChild('Humanoid')
        local _Head = v44:WaitForChild('Head')

        u43 = _RunService.RenderStepped:Connect(function()
            if _CurrentCamera.CameraType == Enum.CameraType.Custom then
                if _Head then
                    if (_CurrentCamera.CFrame.Position - _Head.Position).Magnitude < 1 then
                        local v47 = tick()

                        if _Humanoid.MoveDirection.Magnitude <= 0 then
                            _Humanoid.CameraOffset = _Humanoid.CameraOffset * 0.75
                        else
                            local v48 = math.cos(v47 * 5) * 0.25
                            local v49 = math.abs(math.sin(v47 * 5)) * 0.25
                            local v50 = Vector3.new(v48, v49, 0)

                            _Humanoid.CameraOffset = _Humanoid.CameraOffset:Lerp(v50, 0.25)
                        end

                        u42 = u42 + _UserInputService:GetMouseDelta().X * 0.05
                        _CurrentCamera.CFrame = _CurrentCamera.CFrame * CFrame.Angles(0, 0, math.rad(math.clamp(u42, -6, 6)))
                    else
                        _Humanoid.CameraOffset = Vector3.zero
                    end
                else
                    return
                end
            else
                return
            end
        end)
    end

    local v52 = _Main

    _Main.AddButton(v52, 'Enable RTX Night', function()
        u41(6, 3.25)
        u51()

        local _Lighting2 = game:GetService('Lighting')

        _Lighting2.FogStart = 0
        _Lighting2.FogEnd = 1000000

        local v54, v55, v56 = pairs(_Lighting2:GetDescendants())

        while true do
            local v57

            v56, v57 = v54(v55, v56)

            if v56 == nil then
                break
            end
            if v57:IsA('Atmosphere') then
                v57:Destroy()
            end
        end

        wait(1)
    end)

    local v58 = _Main2

    _Main2.AddButton(v58, 'Enable RTX Day', function()
        u41(12, 2)
        u51()

        local _Lighting3 = game:GetService('Lighting')

        _Lighting3.FogStart = 0
        _Lighting3.FogEnd = 1000000

        local v60, v61, v62 = pairs(_Lighting3:GetDescendants())

        while true do
            local v63

            v62, v63 = v60(v61, v62)

            if v62 == nil then
                break
            end
            if v63:IsA('Atmosphere') then
                v63:Destroy()
            end
        end

        wait(1)
    end)
end)

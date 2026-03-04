
local v1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = v1:CreateWindow({
    Name = 'Auto Block V6',
    Icon = 0,
    LoadingTitle = 'Auto Block V6',
    LoadingSubtitle = 'by yqantg',
    ShowText = 'Rayfield',
    Theme = 'Default',
    ToggleUIKeybind = 'K',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Big Hub',
    },
    KeySystem = false,
    KeySettings = {
        Title = 'Untitled',
        Subtitle = 'Key System',
        Note = 'No method of obtaining the key is provided',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'Hello',
        },
    },
})

v1:Notify({
    Title = 'Hello',
    Content = 'Welcome To Auto Block V6',
    Duration = 1.5,
    Image = 4483362458,
})

local _LocalPlayer = game:GetService('Players').LocalPlayer
local _RunService = game:GetService('RunService')
local v5, v6, v7 = ipairs({
    '10468665991',
    '10466974800',
    '10471336737',
    '12510170988',
    '12272894215',
    '12296882427',
    '12307656616',
    '101588604872680',
    '105442749844047',
    '109617620932970',
    '131820095363270',
    '135289891173395',
    '125955606488863',
    '12534735382',
    '12502664044',
    '12509505723',
    '12618271998',
    '12684390285',
    '13376869471',
    '13294790250',
    '13376962659',
    '13501296372',
    '13556985475',
    '145162735010',
    '14046756619',
    '14299135500',
    '14351441234',
    '15290930205',
    '15145462680',
    '15295895753',
    '15295336270',
    '16139108718',
    '16515850153',
    '16431491215',
    '16597322398',
    '16597912086',
    '17799224866',
    '17838006839',
    '17857788598',
    '18179181663',
    '113166426814229',
    '116753755471636',
    '116153572280464',
    '114095570398448',
    '77509627104305',
    '113166426814229',
    '116153572280464',
    '77509627104305',
    '71852503410610',
    '91353107056596',
})
local u8 = {}
local u9 = {
    ['10469493270'] = true,
    ['10469630950'] = true,
    ['10469639222'] = true,
    ['10469643643'] = true,
    ['13532562418'] = true,
    ['13532600125'] = true,
    ['13532604085'] = true,
    ['13294471966'] = true,
    ['13491635433'] = true,
    ['13296577783'] = true,
    ['13295919399'] = true,
    ['13295936866'] = true,
    ['13370310513'] = true,
    ['13390230973'] = true,
    ['13378751717'] = true,
    ['13378708199'] = true,
    ['14004222985'] = true,
    ['13997092940'] = true,
    ['14001963401'] = true,
    ['14136436157'] = true,
    ['15271263467'] = true,
    ['15240216931'] = true,
    ['15240176873'] = true,
    ['15162694192'] = true,
    ['16515503507'] = true,
    ['16515520431'] = true,
    ['16515448089'] = true,
    ['16552234590'] = true,
    ['17889458563'] = true,
    ['17889461810'] = true,
    ['17889471098'] = true,
    ['17889290569'] = true,
    ['123005629431309'] = true,
    ['100059874351664'] = true,
    ['104895379416342'] = true,
    ['134775406437626'] = true,
    ['15259161390'] = true,
}
local u10 = {
    ['10479335397'] = true,
    ['13380255751'] = true,
}

while true do
    local v11

    v7, v11 = v5(v6, v7)

    if v7 == nil then
        break
    end

    u8[v11] = true
end

local u12 = nil
local u13 = nil
local u14 = nil
local u15 = {}
local u16 = 15
local u17 = 25
local u18 = 30

local function u23(p19, p20)
    local v21 = {
        {
            Goal = 'KeyPress',
            Key = Enum.KeyCode.F,
        },
    }

    _LocalPlayer.Character:WaitForChild('Communicate'):FireServer(unpack(v21))
    task.wait(p20)

    local v22 = {
        {
            Goal = 'KeyRelease',
            Key = Enum.KeyCode.F,
        },
    }

    _LocalPlayer.Character:WaitForChild('Communicate'):FireServer(unpack(v22))

    if u13 and p19 <= 10 then
        _LocalPlayer.Character.Communicate:FireServer(unpack({
            {
                Goal = 'LeftClick',
                Mobile = true,
            },
        }))
        task.wait(0.3)
        _LocalPlayer.Character.Communicate:FireServer(unpack({
            {
                Goal = 'LeftClickRelease',
                Mobile = true,
            },
        }))
    end
end
local function u24()
    for _ = 1, 5 do
        _LocalPlayer.Character.Communicate:FireServer({
            {
                Goal = 'KeyRelease',
                Key = Enum.KeyCode.F,
            },
        })
        _LocalPlayer.Character.Communicate:FireServer({
            {
                Goal = 'LeftClickRelease',
                Mobile = true,
            },
        })
        task.wait(0.1)
    end
end
local function u28(p25)
    local _Character = _LocalPlayer.Character

    if not (_Character and _Character:FindFirstChild('HumanoidRootPart')) then
        return false
    end

    local _HumanoidRootPart = _Character.HumanoidRootPart

    return _HumanoidRootPart.CFrame.LookVector:Dot((p25 - _HumanoidRootPart.Position).Unit) > 0
end
local function u46()
    u14 = _RunService.Heartbeat:Connect(function()
        local _Character2 = _LocalPlayer.Character

        if not (_Character2 and _Character2:FindFirstChild('HumanoidRootPart')) then
            return
        end

        local _Position = _Character2.HumanoidRootPart.Position
        local _Live = workspace:FindFirstChild('Live')

        if not _Live then
            return
        end

        local v32, v33, v34 = pairs(_Live:GetChildren())

        while true do
            local v35

            v34, v35 = v32(v33, v34)

            if v34 == nil then
                return
            end
            if v35:IsA('Model') and v35 ~= _Character2 then
                local _Humanoid = v35:FindFirstChildOfClass('Humanoid')
                local _HumanoidRootPart2 = v35:FindFirstChild('HumanoidRootPart')

                if _Humanoid and (_HumanoidRootPart2 and _Humanoid:FindFirstChild('Animator')) then
                    local _Magnitude = (_HumanoidRootPart2.Position - _Position).Magnitude

                    if u28(_HumanoidRootPart2.Position) then
                        local v39 = _Humanoid.Animator:GetPlayingAnimationTracks()
                        local v40, v41, v42 = pairs(v39)
                        local v43 = false

                        while true do
                            local v44

                            v42, v44 = v40(v41, v42)

                            if v42 == nil then
                                break
                            end

                            local _d = v44.Animation.AnimationId:match('%d+')

                            if _d then
                                if u9[_d] and _Magnitude <= u16 then
                                    u23(_Magnitude, 0.15)

                                    v43 = true

                                    break
                                end
                                if u10[_d] and _Magnitude <= u17 then
                                    u23(_Magnitude, 0.37)

                                    v43 = true

                                    break
                                end
                                if u8[_d] and _Magnitude <= u18 then
                                    u23(_Magnitude, 1.1)

                                    v43 = true

                                    break
                                end
                            end
                        end

                        if v43 or not u15[v35] then
                            if v43 then
                                u15[v35] = true
                            end
                        else
                            u24()

                            u15[v35] = nil
                        end
                    end
                end
            end
        end
    end)
end
local function u47()
    if u14 then
        u14:Disconnect()

        u14 = nil
    end
end

local _AutoBlock = v2:CreateTab('Auto Block', 4483362458)

_AutoBlock:CreateToggle({
    Name = 'Auto Block',
    CurrentValue = false,
    Flag = 'AutoBlockToggle',
    Callback = function(p49)
        u12 = p49

        if u12 then
            u46()
        else
            u47()
        end
    end,
})
_AutoBlock:CreateToggle({
    Name = 'M1 After Block',
    CurrentValue = false,
    Flag = 'M1AfterBlockToggle',
    Callback = function(p50)
        u13 = p50

        print('M1 After Block:', u13 and 'ON' or 'OFF')
    end,
})

local u53 = _AutoBlock:CreateInput({
    Name = 'M1 Range',
    CurrentValue = tostring(u16),
    PlaceholderText = '15',
    RemoveTextAfterFocusLost = false,
    Flag = 'InputNormal',
    Callback = function(p51)
        local v52 = tonumber(p51)

        if v52 then
            u16 = v52
        end
    end,
})
local u56 = _AutoBlock:CreateInput({
    Name = 'Dash Range',
    CurrentValue = tostring(u17),
    PlaceholderText = '25',
    RemoveTextAfterFocusLost = false,
    Flag = 'InputSpecial',
    Callback = function(p54)
        local v55 = tonumber(p54)

        if v55 then
            u17 = v55
        end
    end,
})
local u59 = _AutoBlock:CreateInput({
    Name = 'Skill Range',
    CurrentValue = tostring(u18),
    PlaceholderText = '30',
    RemoveTextAfterFocusLost = false,
    Flag = 'InputSkill',
    Callback = function(p57)
        local v58 = tonumber(p57)

        if v58 then
            u18 = v58
        end
    end,
})

_AutoBlock:CreateButton({
    Name = 'Reset Range',
    Callback = function()
        u18 = 30
        u17 = 25
        u16 = 15

        u53:Set('15')
        u56:Set('25')
        u59:Set('30')
        print('Range reset v\u{1ec1} m\u{1eb7}c \u{111}\u{1ecb}nh (M1=15, Dash=25, Skill=30)')
    end,
})

local _Camlock = v2:CreateTab('Camlock', 4483362458)
local _Players = game:GetService('Players')
local _RunService2 = game:GetService('RunService')
local _LocalPlayer2 = _Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local u65 = 1000
local _ScreenGui = Instance.new('ScreenGui', game.CoreGui)
local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 150, 0, 60)
_Frame.Position = UDim2.new(0.1, 0, 0.1, 0)
_Frame.BackgroundTransparency = 1
_Frame.Visible = false

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0, 120, 0, 45)
_TextButton.Position = UDim2.new(0, 0, 0, 0)
_TextButton.Text = 'Camlock OFF'
_TextButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 18
_TextButton.Active = true
_TextButton.Draggable = true
_TextButton.AutoButtonColor = false
_TextButton.BorderSizePixel = 0
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 10)

local function u70(p69)
    if p69 then
        _TextButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    elseif camlockEnabled then
        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
    else
        _TextButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    end
end

_TextButton.MouseEnter:Connect(function()
    u70(true)
end)
_TextButton.MouseLeave:Connect(function()
    u70(false)
end)

local u71 = false
local u72 = nil

_TextButton.MouseButton1Click:Connect(function()
    u71 = not u71
    _TextButton.Text = u71 and 'Camlock ON' or 'Camlock OFF'

    if u71 then
        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
    else
        _TextButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        u72 = nil

        local v73 = _CurrentCamera
        local _Character3 = _LocalPlayer2.Character

        if _Character3 then
            _Character3 = _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid')
        end

        v73.CameraSubject = _Character3
    end
end)

local function u98()
    local _Character4 = _LocalPlayer2.Character

    if _Character4 then
        _Character4 = _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')
    end
    if not _Character4 then
        return nil
    end

    local _LookVector = _CurrentCamera.CFrame.LookVector
    local _huge = math.huge
    local v78 = _Players
    local v79, v80, v81 = pairs(v78:GetPlayers())
    local v82 = {}
    local v83 = -1
    local v84 = nil
    local v85 = nil

    while true do
        local v86

        v81, v86 = v79(v80, v81)

        if v81 == nil then
            break
        end
        if v86 ~= _LocalPlayer2 and v86.Character and (v86.Character:FindFirstChild('HumanoidRootPart') and v86.Character.Parent.Name == 'Live') then
            table.insert(v82, v86.Character)
        end
    end

    local v87, v88, v89 = pairs(workspace.Live:GetChildren())

    while true do
        local v90

        v89, v90 = v87(v88, v89)

        if v89 == nil then
            break
        end
        if v90:IsA('Model') and (v90.Name == 'Weakest Dummy' and v90:FindFirstChild('HumanoidRootPart')) then
            table.insert(v82, v90)
        end
    end

    local v91, v92, v93 = pairs(v82)

    while true do
        local v94

        v93, v94 = v91(v92, v93)

        if v93 == nil then
            break
        end

        local _HumanoidRootPart3 = v94.HumanoidRootPart
        local _Magnitude2 = (_Character4.Position - _HumanoidRootPart3.Position).Magnitude

        if _Magnitude2 <= u65 then
            local v97 = (_HumanoidRootPart3.Position - _CurrentCamera.CFrame.Position).Unit:Dot(_LookVector)

            if v97 > 0.5 then
                if v83 < v97 then
                    v84 = v94
                else
                    v97 = v83
                end
            else
                v97 = v83
            end
            if _Magnitude2 < _huge then
                v85 = v94
                _huge = _Magnitude2
                v83 = v97
            else
                v83 = v97
            end
        end
    end

    return v84 or v85
end

_RunService2.Heartbeat:Connect(function()
    if u71 then
        if not (u72 and u72.Parent and u72:FindFirstChild('HumanoidRootPart')) then
            u72 = u98()
        end
        if u72 and u72:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart4 = u72.HumanoidRootPart
            local v100 = _HumanoidRootPart4.Position + _HumanoidRootPart4.Velocity * 0.05

            _CurrentCamera.CFrame = CFrame.lookAt(_CurrentCamera.CFrame.Position, v100)
        end
    end
end)
_Camlock:CreateToggle({
    Name = 'Camlock',
    CurrentValue = false,
    Flag = 'ShowCamlockBtn',
    Callback = function(p101)
        _Frame.Visible = p101
    end,
})

local _Players2 = game:GetService('Players')
local _RunService3 = game:GetService('RunService')
local _LocalPlayer3 = _Players2.LocalPlayer
local _CurrentCamera2 = workspace.CurrentCamera
local _ScreenGui2 = Instance.new('ScreenGui')

_ScreenGui2.Name = 'CamlockGui'
_ScreenGui2.Parent = game:GetService('CoreGui')
_ScreenGui2.Enabled = false

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 140, 0, 40)
_TextButton2.Position = UDim2.new(0.4, 0, 0.9, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.Text = 'Cam + Silent OFF'
_TextButton2.Parent = _ScreenGui2
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.Active = true
_TextButton2.Draggable = true
_TextButton2.TextSize = 18
_TextButton2.TextScaled = true
_TextButton2.AutoButtonColor = true
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 12)

local u108 = false
local u109 = nil
local u110 = 1000

_TextButton2.MouseButton1Click:Connect(function()
    u108 = not u108

    if u108 then
        _TextButton2.Text = 'Cam + Silent ON'
        _TextButton2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    else
        _TextButton2.Text = 'Cam + Silent OFF'
        _TextButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        u109 = nil
    end
end)

local function u121()
    local v111 = nil
    local v112 = u110
    local _Character5 = _LocalPlayer3.Character

    if not (_Character5 and _Character5:FindFirstChild('HumanoidRootPart')) then
        return nil
    end

    local _HumanoidRootPart5 = _Character5.HumanoidRootPart
    local v115, v116, v117 = pairs(workspace:FindFirstChild('Live'):GetChildren())

    while true do
        local v118

        v117, v118 = v115(v116, v117)

        if v117 == nil then
            break
        end
        if v118:IsA('Model') and (v118:FindFirstChild('HumanoidRootPart') and v118 ~= _Character5) then
            local _Humanoid2 = v118:FindFirstChildOfClass('Humanoid')

            if _Humanoid2 and _Humanoid2.Health > 0 and (v118.Name == 'Weakest Dummy' or _Players2:GetPlayerFromCharacter(v118)) then
                local _Magnitude3 = (v118.HumanoidRootPart.Position - _HumanoidRootPart5.Position).Magnitude

                if _Magnitude3 < v112 then
                    v111 = v118
                    v112 = _Magnitude3
                end
            end
        end
    end

    return v111
end

_RunService3.RenderStepped:Connect(function()
    if u108 then
        if not (u109 and u109:FindFirstChild('HumanoidRootPart')) then
            u109 = u121()
        end
        if u109 and u109:FindFirstChild('HumanoidRootPart') then
            local _Character6 = _LocalPlayer3.Character

            if _Character6 and (_Character6:FindFirstChild('HumanoidRootPart') and not _Character6:FindFirstChild('Ragdoll')) then
                local _HumanoidRootPart6 = _Character6.HumanoidRootPart
                local _Position2 = u109.HumanoidRootPart.Position

                _CurrentCamera2.CFrame = CFrame.new(_CurrentCamera2.CFrame.Position, _Position2)

                local v125 = Vector3.new(_Position2.X, _HumanoidRootPart6.Position.Y, _Position2.Z)

                _HumanoidRootPart6.CFrame = CFrame.new(_HumanoidRootPart6.Position, v125)
            end
        end
    end
end)
_Camlock:CreateToggle({
    Name = 'Camlock + Silent aim',
    CurrentValue = false,
    Flag = 'MainCamSilentToggle',
    Callback = function(p126)
        _ScreenGui2.Enabled = p126

        if not p126 then
            u108 = false
            u109 = nil
            _TextButton2.Text = 'Cam + Silent OFF'
            _TextButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        end
    end,
})

local _Misc = v2:CreateTab('Misc', 4483362458)

_Misc:CreateToggle({
    Name = 'No Dash Cooldown',
    CurrentValue = false,
    Flag = 'NoDashCooldownToggle',
    Callback = function(p128)
        if p128 then
            workspace:SetAttribute('VIPServer', tostring(game.Players.LocalPlayer.UserId))
            workspace:SetAttribute('VIPServerOwner', game.Players.LocalPlayer.Name)
            workspace:SetAttribute('NoDashCooldown', true)
        else
            workspace:SetAttribute('NoDashCooldown', false)
        end
    end,
})

local _Players3 = game:GetService('Players')
local _Live2 = game:GetService('Workspace'):WaitForChild('Live')
local u131 = false
local u132 = {}
local _ScreenGui3 = Instance.new('ScreenGui', game.CoreGui)

_ScreenGui3.Name = 'AlertNotify'

local _TextLabel = Instance.new('TextLabel', _ScreenGui3)

_TextLabel.Size = UDim2.new(0.4, 0, 0.08, 0)
_TextLabel.Position = UDim2.new(0.5, 0, 0.03, 0)
_TextLabel.AnchorPoint = Vector2.new(0.5, 0)
_TextLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_TextLabel.BackgroundTransparency = 0.2
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.Gotham
_TextLabel.TextSize = 20
_TextLabel.Text = ''
_TextLabel.Visible = false
_TextLabel.BorderSizePixel = 0
_TextLabel.TextStrokeTransparency = 1
_TextLabel.TextWrapped = true

local function u137(p135, p136)
    if u131 then
        _TextLabel.Text = p135
        _TextLabel.TextColor3 = p136 or Color3.new(1, 1, 1)
        _TextLabel.Visible = true

        task.delay(2.5, function()
            _TextLabel.Visible = false
        end)
    end
end
local function u142(p138, p139)
    if u131 then
        local _AlertHighlight = p138:FindFirstChild('AlertHighlight')

        if _AlertHighlight then
            _AlertHighlight:Destroy()
        end

        local _Highlight = Instance.new('Highlight')

        _Highlight.Name = 'AlertHighlight'
        _Highlight.FillTransparency = 0.25
        _Highlight.OutlineTransparency = 0
        _Highlight.Adornee = p138

        if p139 == 'blue' then
            _Highlight.FillColor = Color3.fromRGB(0, 200, 255)
            _Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        elseif p139 == 'red' then
            _Highlight.FillColor = Color3.fromRGB(255, 0, 0)
            _Highlight.OutlineColor = Color3.fromRGB(0, 0, 0)
        end

        _Highlight.Parent = p138

        if p139 == 'red' then
            task.delay(11, function()
                if _Highlight and _Highlight.Parent then
                    _Highlight:Destroy()
                end
            end)
        end
    end
end
local function u154(p143)
    if u131 and not u132[p143] then
        u132[p143] = true

        local u144 = _Players3:GetPlayerFromCharacter(p143)
        local v145

        if u144 then
            v145 = u144:FindFirstChild('Backpack')
        else
            v145 = u144
        end
        if v145 then
            local v146, v147, v148 = ipairs(v145:GetChildren())

            while true do
                local v149

                v148, v149 = v146(v147, v148)

                if v148 == nil then
                    break
                end
                if v149:IsA('Tool') and v149.Name == 'Death Counter' then
                    u142(p143, 'blue')
                end
            end

            v145.ChildAdded:Connect(function(p150)
                if u131 and (p150:IsA('Tool') and p150.Name == 'Death Counter') then
                    u142(p143, 'blue')
                    u137(u144.Name .. ' Using Ultimate', Color3.fromRGB(0, 200, 255))
                end
            end)
        end

        p143.ChildAdded:Connect(function(p151)
            if u131 and (p151:IsA('Tool') and p151.Name == 'Death Counter') then
                task.defer(function()
                    u142(p143, 'red')
                    u137((u144 and u144.Name or p143.Name) .. ' Death Counter Activated', Color3.fromRGB(255, 80, 80))
                end)
            end
        end)

        local v152 = p143
        local v153 = p143.FindFirstChild(v152, 'Death Counter')

        if v153 and v153:IsA('Tool') then
            u142(p143, 'red')
            u137((u144 and u144.Name or p143.Name) .. ' Death Counter Activated', Color3.fromRGB(255, 80, 80))
        end
    end
end
local function u168(p155)
    u131 = p155
    u132 = {}

    if u131 then
        local v156 = _Live2
        local v157, v158, v159 = ipairs(v156:GetChildren())

        while true do
            local v160

            v159, v160 = v157(v158, v159)

            if v159 == nil then
                break
            end

            u154(v160)
        end

        _Live2.ChildAdded:Connect(function(p161)
            if u131 then
                task.delay(0.1, function()
                    u154(p161)
                end)
            end
        end)
    else
        local v162 = _Live2
        local v163, v164, v165 = ipairs(v162:GetChildren())

        while true do
            local v166

            v165, v166 = v163(v164, v165)

            if v165 == nil then
                break
            end

            local _AlertHighlight2 = v166:FindFirstChild('AlertHighlight')

            if _AlertHighlight2 then
                _AlertHighlight2:Destroy()
            end
        end
    end
end

_Misc:CreateToggle({
    Name = 'Death Counter Indicator',
    CurrentValue = false,
    Flag = 'DeathCounterToggle',
    Callback = function(p169)
        u168(p169)
    end,
})

local _LocalPlayer4 = game:GetService('Players').LocalPlayer

local function u177(p171, p172)
    local v173, v174, v175 = ipairs(p171:GetDescendants())

    while true do
        local v176

        v175, v176 = v173(v174, v175)

        if v175 == nil then
            break
        end
        if v176:IsA('BasePart') then
            v176.CanCollide = p172
        end
    end
end

_Misc:CreateToggle({
    Name = 'No Collision',
    CurrentValue = false,
    Flag = 'Toggle_NoCollision',
    Callback = function(p178)
        if p178 then
            if _LocalPlayer4.Character then
                u177(_LocalPlayer4.Character, false)
            end

            _LocalPlayer4.CharacterAdded:Connect(function(p179)
                p179:WaitForChild('HumanoidRootPart')
                u177(p179, false)
            end)
        else
            if _LocalPlayer4.Character then
                u177(_LocalPlayer4.Character, true)
            end

            _LocalPlayer4.CharacterAdded:Connect(function(p180)
                p180:WaitForChild('HumanoidRootPart')
                u177(p180, true)
            end)
        end
    end,
})

local _Esp = v2:CreateTab('Esp', 4483362458)
local _Players4 = game:GetService('Players')
local _LocalPlayer5 = _Players4.LocalPlayer
local u184 = false
local u185 = {}

local function u190(p186)
    if u184 and p186 ~= _LocalPlayer5 then
        if p186.Character then
            local v187 = p186.Character:FindFirstChild('Head') or p186.Character:FindFirstChild('HumanoidRootPart')

            if v187 then
                if u185[p186] then
                    u185[p186]:Destroy()
                end

                local _BillboardGui = Instance.new('BillboardGui')

                _BillboardGui.Size = UDim2.new(0, 100, 0, 20)
                _BillboardGui.AlwaysOnTop = true
                _BillboardGui.Adornee = v187

                local _TextLabel2 = Instance.new('TextLabel')

                _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
                _TextLabel2.BackgroundTransparency = 1
                _TextLabel2.TextColor3 = Color3.fromHSV(math.random(), 0.7, 1)
                _TextLabel2.TextStrokeTransparency = 0.3
                _TextLabel2.Font = Enum.Font.SourceSansBold
                _TextLabel2.TextScaled = true
                _TextLabel2.Text = p186.DisplayName or p186.Name
                _TextLabel2.Parent = _BillboardGui
                _BillboardGui.Parent = v187
                u185[p186] = _BillboardGui
            end
        else
            return
        end
    else
        return
    end
end
local function u192(p191)
    u190(p191)
    p191.CharacterAdded:Connect(function()
        task.wait(1)
        u190(p191)
    end)
end
local function u194(p193)
    if u185[p193] then
        u185[p193]:Destroy()

        u185[p193] = nil
    end
end

_Esp:CreateToggle({
    Name = 'ESP Players',
    CurrentValue = false,
    Flag = 'ESP_Toggle',
    Callback = function(p195)
        u184 = p195

        if u184 then
            local v196 = _Players4
            local v197, v198, v199 = ipairs(v196:GetPlayers())

            while true do
                local v200

                v199, v200 = v197(v198, v199)

                if v199 == nil then
                    break
                end

                u192(v200)
            end

            _Players4.PlayerAdded:Connect(u192)
            _Players4.PlayerRemoving:Connect(u194)
        else
            local v201, v202, v203 = pairs(u185)

            while true do
                local v204

                v203, v204 = v201(v202, v203)

                if v203 == nil then
                    break
                end

                u194(v203)
            end
        end
    end,
})
v1:SetVisibility(false)

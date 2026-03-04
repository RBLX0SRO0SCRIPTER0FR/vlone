
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = u1
local v3 = {
    Name = 'LX-Stream Anomic',
    Icon = 0,
    LoadingTitle = 'LX-Stream Anomic',
    LoadingSubtitle = 'by l\u{3a3}mon\u{416}',
    ShowText = 'LX-Stream',
    Theme = 'Ocean',
    ToggleUIKeybind = 'K',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = false,
        FolderName = nil,
        FileName = 'Big Hub',
    },
    Discord = {
        Enabled = true,
        Invite = 'MHRzAmyx9e',
        RememberJoins = false,
    },
    KeySystem = true,
    KeySettings = {
        Title = 'Key from discord',
        Subtitle = 'Key System',
        Note = 'Join discord to get key. Invite: discord.gg/MHRzAmyx9e',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'YSNSYBAU',
        },
    },
}
local v4 = u1.CreateWindow(v2, v3)
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _Workspace = game:GetService('Workspace')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')

game:GetService('UserInputService')
game:GetService('RunService')

local _Home = v4:CreateTab('Home \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', nil)
local _Money = v4:CreateTab('Money \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', nil)
local _Movement = v4:CreateTab('Movement \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', nil)

_Home:CreateSection('Main')
_Money:CreateSection('Money')
_Movement:CreateSection('Movement')

local v12 = _Workspace
local u13 = _Workspace.FindFirstChild(v12, 'PlayerVehicles')
local u14 = false
local u15 = {}
local u16 = nil

local function u19(p17)
    if not p17:FindFirstChildOfClass('Highlight') then
        local _Highlight = Instance.new('Highlight')

        _Highlight.FillColor = Color3.fromRGB(255, 0, 0)
        _Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        _Highlight.FillTransparency = 0.4
        _Highlight.OutlineTransparency = 0
        _Highlight.Parent = p17
        u15[p17] = _Highlight
    end
end
local function u22(p20)
    local _Highlight2 = p20:FindFirstChildOfClass('Highlight')

    if _Highlight2 then
        _Highlight2:Destroy()

        u15[p20] = nil
    end
end
local function u29()
    u13 = _Workspace:FindFirstChild('PlayerVehicles')

    if u13 then
        local v23 = u13
        local v24, v25, v26 = ipairs(v23:GetChildren())

        while true do
            local v27

            v26, v27 = v24(v25, v26)

            if v26 == nil then
                break
            end
            if v27:IsA('Model') then
                u19(v27)
            end
        end

        u16 = u13.ChildAdded:Connect(function(p28)
            if u14 and p28:IsA('Model') then
                u19(p28)
            end
        end)
    end
end
local function u34()
    local v30, v31, v32 = pairs(u15)

    while true do
        local v33

        v32, v33 = v30(v31, v32)

        if v32 == nil then
            break
        end
        if v32 and v32.Parent then
            u22(v32)
        end
    end

    u15 = {}

    if u16 then
        u16:Disconnect()

        u16 = nil
    end
end

_Movement:CreateButton({
    Name = 'ESP Cars',
    Callback = function()
        u14 = not u14

        if u14 then
            u29()
            u1:Notify({
                Title = 'Enabled ESP Cars',
                Content = 'Enabled ESP Cars all over map',
                Duration = 6.5,
                Image = nil,
            })
        else
            u34()
            u1:Notify({
                Title = 'Disabled ESP Cars',
                Content = 'Disabled ESP Cars all over map',
                Duration = 6.5,
                Image = nil,
            })
        end
    end,
})

local u35 = nil
local u36 = nil
local u37 = false
local u38 = nil
local u39 = nil

local function u41()
    local _CurrentMayor = _ReplicatedStorage:FindFirstChild('CurrentMayor')

    if _CurrentMayor and _CurrentMayor.Value then
        return _Players:FindFirstChild(_CurrentMayor.Value.Name)
    else
        return nil
    end
end
local function u43()
    u36 = u41()

    if u36 and u36.Character and u36.Character:FindFirstChild('HumanoidRootPart') then
        if not u36.Character:FindFirstChild('MayorHighlight') then
            u35 = Instance.new('Highlight')
            u35.Name = 'MayorHighlight'
            u35.FillColor = Color3.fromRGB(0, 170, 255)
            u35.OutlineColor = Color3.fromRGB(0, 255, 255)
            u35.FillTransparency = 0.3
            u35.OutlineTransparency = 0
            u35.Parent = u36.Character
        end
        if u36.Character:FindFirstChild('Head') and not u36.Character.Head:FindFirstChild('MayorBillboard') then
            u39 = Instance.new('BillboardGui')
            u39.Name = 'MayorBillboard'
            u39.Size = UDim2.new(0, 200, 0, 50)
            u39.StudsOffset = Vector3.new(0, 3, 0)
            u39.AlwaysOnTop = true
            u39.Adornee = u36.Character.Head
            u39.Parent = u36.Character.Head

            local _TextLabel = Instance.new('TextLabel')

            _TextLabel.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.Text = 'MAYOR: ' .. u36.Name
            _TextLabel.TextColor3 = Color3.fromRGB(0, 170, 255)
            _TextLabel.TextStrokeTransparency = 0.2
            _TextLabel.Font = Enum.Font.SourceSansBold
            _TextLabel.TextScaled = true
            _TextLabel.Parent = u39
        end
    end
end
local function u46()
    if u36 and u36.Character then
        local _MayorHighlight = u36.Character:FindFirstChild('MayorHighlight')

        if _MayorHighlight then
            _MayorHighlight:Destroy()
        end

        local v45 = u36.Character:FindFirstChild('Head') and u36.Character.Head:FindFirstChild('MayorBillboard')

        if v45 then
            v45:Destroy()
        end
    end

    u35 = nil
    u39 = nil
end
local function u47()
    u46()
    u43()
end

_Home:CreateButton({
    Name = 'Mayor Highlight',
    Callback = function()
        u37 = not u37

        if u37 then
            u43()

            local _CurrentMayor2 = _ReplicatedStorage:FindFirstChild('CurrentMayor')

            if _CurrentMayor2 then
                if u38 then
                    u38:Disconnect()
                end

                u38 = _CurrentMayor2:GetPropertyChangedSignal('Value'):Connect(function()
                    u47()
                end)
            end
        else
            u46()

            if u38 then
                u38:Disconnect()

                u38 = nil
            end
        end
    end,
})

local u49 = false
local u50 = {}
local u51 = {}
local u52 = nil
local u53 = {}

local function u59(p54)
    if p54 ~= _LocalPlayer then
        local _Character = p54.Character

        if _Character then
            if not u50[p54] and _Character:FindFirstChild('HumanoidRootPart') then
                local _Highlight3 = Instance.new('Highlight')

                _Highlight3.FillColor = Color3.fromRGB(0, 255, 0)
                _Highlight3.OutlineColor = Color3.fromRGB(0, 255, 0)
                _Highlight3.FillTransparency = 0.5
                _Highlight3.OutlineTransparency = 0
                _Highlight3.Parent = _Character
                u50[p54] = _Highlight3
            end
            if not u51[p54] and _Character:FindFirstChild('Head') then
                local _BillboardGui = Instance.new('BillboardGui')

                _BillboardGui.Name = 'ESPName'
                _BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                _BillboardGui.StudsOffset = Vector3.new(0, 2, 0)
                _BillboardGui.AlwaysOnTop = true
                _BillboardGui.Adornee = _Character.Head
                _BillboardGui.Parent = _Character.Head

                local _TextLabel2 = Instance.new('TextLabel')

                _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
                _TextLabel2.BackgroundTransparency = 1
                _TextLabel2.Text = p54.Name
                _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
                _TextLabel2.TextStrokeTransparency = 0
                _TextLabel2.Font = Enum.Font.SourceSansBold
                _TextLabel2.TextScaled = true
                _TextLabel2.Parent = _BillboardGui
                u51[p54] = _BillboardGui
            end
        end
    else
        return
    end
end
local function u61(p60)
    if u50[p60] then
        u50[p60]:Destroy()

        u50[p60] = nil
    end
    if u51[p60] then
        u51[p60]:Destroy()

        u51[p60] = nil
    end
end
local function u63(p62)
    if u53[p62] then
        u53[p62]:Disconnect()
    end

    u53[p62] = p62.CharacterAdded:Connect(function()
        if u49 then
            repeat
                wait()
            until p62.Character and p62.Character:FindFirstChild('HumanoidRootPart')

            u59(p62)
        end
    end)
end
local function u70()
    local v64 = _Players
    local v65, v66, v67 = ipairs(v64:GetPlayers())

    while true do
        local v68

        v67, v68 = v65(v66, v67)

        if v67 == nil then
            break
        end
        if v68 ~= _LocalPlayer then
            u59(v68)
            u63(v68)
        end
    end

    u52 = _Players.PlayerAdded:Connect(function(p69)
        u63(p69)
        p69.CharacterAdded:Wait()

        if u49 then
            u59(p69)
        end
    end)
end
local function u76()
    local v71 = _Players
    local v72, v73, v74 = ipairs(v71:GetPlayers())

    while true do
        local v75

        v74, v75 = v72(v73, v74)

        if v74 == nil then
            break
        end

        u61(v75)

        if u53[v75] then
            u53[v75]:Disconnect()

            u53[v75] = nil
        end
    end

    if u52 then
        u52:Disconnect()

        u52 = nil
    end
end

_Home:CreateButton({
    Name = 'ESP',
    Callback = function()
        u49 = not u49

        if u49 then
            u70()
        else
            u76()
        end
    end,
})

local v77 = _Workspace
local u78 = _Workspace.FindFirstChild(v77, 'Entities')
local u79 = false
local u80 = {}
local u81 = false
local u82 = {}

local function u84(p83)
    return p83.Name == 'Simple Printer' or p83.Name == 'Hotwired Printer'
end
local function u87(p85)
    if not p85:FindFirstChildOfClass('Highlight') then
        local _Highlight4 = Instance.new('Highlight')

        _Highlight4.FillColor = Color3.fromRGB(255, 255, 0)
        _Highlight4.OutlineColor = Color3.fromRGB(255, 255, 0)
        _Highlight4.FillTransparency = 0.5
        _Highlight4.OutlineTransparency = 0
        _Highlight4.Parent = p85
        u80[p85] = _Highlight4
    end
end
local function u90(p88)
    local _Highlight5 = p88:FindFirstChildOfClass('Highlight')

    if _Highlight5 then
        _Highlight5:Destroy()

        u80[p88] = nil
    end
end
local function u96(p91)
    if p91:FindFirstChild('Properties') then
        local _CurrentPrinted = p91.Properties:FindFirstChild('CurrentPrinted')

        if _CurrentPrinted and _CurrentPrinted:IsA('NumberValue') then
            if p91:FindFirstChild('PrinterMoneyBillboard') then
                return
            else
                local v93 = p91:FindFirstChildWhichIsA('BasePart') or (p91.PrimaryPart or p91)

                if v93 then
                    local _BillboardGui2 = Instance.new('BillboardGui')

                    _BillboardGui2.Name = 'PrinterMoneyBillboard'
                    _BillboardGui2.Size = UDim2.new(0, 100, 0, 30)
                    _BillboardGui2.StudsOffset = Vector3.new(0, 3, 0)
                    _BillboardGui2.AlwaysOnTop = true
                    _BillboardGui2.Parent = v93

                    local _TextLabel3 = Instance.new('TextLabel')

                    _TextLabel3.Size = UDim2.new(1, 0, 1, 0)
                    _TextLabel3.BackgroundTransparency = 1
                    _TextLabel3.TextColor3 = Color3.new(1, 1, 0)
                    _TextLabel3.TextStrokeTransparency = 0.3
                    _TextLabel3.Font = Enum.Font.SourceSansBold
                    _TextLabel3.TextScaled = true
                    _TextLabel3.Text = tostring(_CurrentPrinted.Value) .. ' $'
                    _TextLabel3.Parent = _BillboardGui2
                    u82[p91] = {
                        billboard = _BillboardGui2,
                        conn = _CurrentPrinted:GetPropertyChangedSignal('Value'):Connect(function()
                            _TextLabel3.Text = tostring(_CurrentPrinted.Value) .. ' $'
                        end),
                    }
                end
            end
        else
            return
        end
    else
        return
    end
end
local function u98(p97)
    if u82[p97] then
        if u82[p97].conn then
            u82[p97].conn:Disconnect()
        end
        if u82[p97].billboard then
            u82[p97].billboard:Destroy()
        end

        u82[p97] = nil
    end
end
local function u104()
    u78 = _Workspace:FindFirstChild('Entities')

    if u78 then
        local v99 = u78
        local v100, v101, v102 = ipairs(v99:GetChildren())

        while true do
            local v103

            v102, v103 = v100(v101, v102)

            if v102 == nil then
                break
            end
            if v103:IsA('Model') and u84(v103) then
                u87(v103)
            end
        end
    end
end
local function u109()
    local v105, v106, v107 = pairs(u80)

    while true do
        local v108

        v107, v108 = v105(v106, v107)

        if v107 == nil then
            break
        end
        if v107 and v107.Parent then
            u90(v107)
        end
    end

    u80 = {}
end
local function u115()
    u78 = _Workspace:FindFirstChild('Entities')

    if u78 then
        local v110 = u78
        local v111, v112, v113 = ipairs(v110:GetChildren())

        while true do
            local v114

            v113, v114 = v111(v112, v113)

            if v113 == nil then
                break
            end
            if v114:IsA('Model') and u84(v114) then
                u96(v114)
            end
        end
    end
end
local function u120()
    local v116, v117, v118 = pairs(u82)

    while true do
        local v119

        v118, v119 = v116(v117, v118)

        if v118 == nil then
            break
        end

        u98(v118)
    end

    u82 = {}
end

local u121 = nil

local function u124()
    u78 = _Workspace:FindFirstChild('Entities')

    if u78 then
        u121 = u78.ChildAdded:Connect(function(p122)
            if u79 and (p122:IsA('Model') and u84(p122)) then
                u87(p122)
            end
            if u81 and (p122:IsA('Model') and u84(p122)) then
                u96(p122)
            end
        end)

        u78.ChildRemoved:Connect(function(p123)
            if u82[p123] then
                u98(p123)
            end
            if u80[p123] then
                u90(p123)
            end
        end)
    end
end
local function u125()
    if u121 then
        u121:Disconnect()

        u121 = nil
    end
end

_Money:CreateButton({
    Name = 'HighLight Printers (all)',
    Callback = function()
        u79 = not u79

        if u79 then
            u104()
            u124()
        else
            u109()
            u125()
        end
    end,
})

local u126 = 'Normal'

_Money:CreateDropdown({
    Name = 'HighLight Printers (select)',
    Options = {
        'Normal',
        'HotWire',
    },
    CurrentOption = {
        'Normal',
    },
    MultipleOptions = false,
    Flag = 'Dropdown1',
    Callback = function(p127)
        u126 = p127[1]
    end,
})
_Money:CreateButton({
    Name = 'HighLight Selected Printer',
    Callback = function()
        u109()

        u78 = _Workspace:FindFirstChild('Entities')

        if u78 then
            local v128 = u78
            local v129, v130, v131 = ipairs(v128:GetChildren())

            while true do
                local v132

                v131, v132 = v129(v130, v131)

                if v131 == nil then
                    break
                end
                if v132:IsA('Model') and (u126 == 'Normal' and v132.Name == 'Simple Printer' or u126 == 'HotWire' and v132.Name == 'Hotwired Printer') then
                    u87(v132)
                end
            end
        end
    end,
})
_Money:CreateButton({
    Name = 'Show Printer Money',
    Callback = function()
        u81 = not u81

        if u81 then
            u115()
            u124()
        else
            u120()
            u125()
        end
    end,
})

local u133 = false
local u134 = nil

local function u144(p135)
    if p135 then
        u134 = game:GetService('RunService').Stepped:Connect(function()
            if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                local v136, v137, v138 = ipairs(_LocalPlayer.Character:GetDescendants())

                while true do
                    local v139

                    v138, v139 = v136(v137, v138)

                    if v138 == nil then
                        break
                    end
                    if v139:IsA('BasePart') then
                        v139.CanCollide = false
                    end
                end
            end
        end)
    else
        if u134 then
            u134:Disconnect()

            u134 = nil
        end
        if _LocalPlayer.Character then
            local v140, v141, v142 = ipairs(_LocalPlayer.Character:GetDescendants())

            while true do
                local v143

                v142, v143 = v140(v141, v142)

                if v142 == nil then
                    break
                end
                if v143:IsA('BasePart') then
                    v143.CanCollide = true
                end
            end
        end
    end
end

_Movement:CreateButton({
    Name = 'Noclip',
    Callback = function()
        u133 = not u133

        u144(u133)
    end,
})

local u145 = false

_Home:CreateButton({
    Name = 'Turn On sirens in everycar (that have sirens)',
    Callback = function()
        u145 = not u145

        local _PlayerVehicles = _Workspace:FindFirstChild('PlayerVehicles')

        if _PlayerVehicles then
            local v147, v148, v149 = ipairs(_PlayerVehicles:GetChildren())

            while true do
                local v150

                v149, v150 = v147(v148, v149)

                if v149 == nil then
                    break
                end

                local _VehicleSeat = v150:FindFirstChild('VehicleSeat')

                if _VehicleSeat then
                    local _Initiate = _VehicleSeat:FindFirstChild('Initiate')

                    if _Initiate and _Initiate:FindFirstChild('InfoFrame') then
                        local _Extras = _Initiate.InfoFrame:FindFirstChild('Extras')

                        if _Extras then
                            local _SirenEvent = _Extras:FindFirstChild('SirenEvent')

                            if _SirenEvent then
                                if u145 then
                                    if _SirenEvent.ClassName ~= 'BindableEvent' then
                                        if _SirenEvent.ClassName == 'RemoteEvent' then
                                            _SirenEvent:FireServer()
                                        end
                                    else
                                        _SirenEvent:Fire()
                                    end
                                else
                                    local v155 = _Extras:FindFirstChild('TurnOff') or _Extras:FindFirstChild('SirenOffEvent')

                                    if v155 then
                                        if v155.ClassName ~= 'BindableEvent' then
                                            if v155.ClassName == 'RemoteEvent' then
                                                v155:FireServer()
                                            end
                                        else
                                            v155:Fire()
                                        end
                                    elseif _SirenEvent.ClassName ~= 'BindableEvent' then
                                        if _SirenEvent.ClassName == 'RemoteEvent' then
                                            _SirenEvent:FireServer()
                                        end
                                    else
                                        _SirenEvent:Fire()
                                    end
                                end
                            end
                        end
                    end
                end
            end

            if u145 then
                print('W\u{142}\u{105}czono syreny we wszystkich autach!')
            else
                print('Wy\u{142}\u{105}czono syreny we wszystkich autach!')
            end
        else
            warn('error')
        end
    end,
})

local _LocalPlayer2 = game:GetService('Players').LocalPlayer
local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _CurrentCamera = _Workspace.CurrentCamera
local u160 = false
local u161 = 50
local u162 = nil
local u163 = nil
local u164 = nil
local u165 = nil
local u166 = {
    W = false,
    A = false,
    S = false,
    D = false,
    Space = false,
    Shift = false,
}

local function u168()
    local v167 = Vector3.new()

    if u166.W then
        v167 = v167 + Vector3.new(0, 0, -1)
    end
    if u166.S then
        v167 = v167 + Vector3.new(0, 0, 1)
    end
    if u166.A then
        v167 = v167 + Vector3.new(-1, 0, 0)
    end
    if u166.D then
        v167 = v167 + Vector3.new(1, 0, 0)
    end

    return v167
end
local function u169()
    return (u166.Space and 1 or 0) - (u166.Shift and 1 or 0)
end
local function u172(p170, p171)
    if u160 and not p171 then
        if p170.KeyCode ~= Enum.KeyCode.W then
            if p170.KeyCode ~= Enum.KeyCode.S then
                if p170.KeyCode ~= Enum.KeyCode.A then
                    if p170.KeyCode ~= Enum.KeyCode.D then
                        if p170.KeyCode ~= Enum.KeyCode.Space then
                            if p170.KeyCode == Enum.KeyCode.LeftShift or p170.KeyCode == Enum.KeyCode.RightShift then
                                u166.Shift = true
                            end
                        else
                            u166.Space = true
                        end
                    else
                        u166.D = true
                    end
                else
                    u166.A = true
                end
            else
                u166.S = true
            end
        else
            u166.W = true
        end
    end
end
local function u174(p173, _)
    if u160 then
        if p173.KeyCode ~= Enum.KeyCode.W then
            if p173.KeyCode ~= Enum.KeyCode.S then
                if p173.KeyCode ~= Enum.KeyCode.A then
                    if p173.KeyCode ~= Enum.KeyCode.D then
                        if p173.KeyCode ~= Enum.KeyCode.Space then
                            if p173.KeyCode == Enum.KeyCode.LeftShift or p173.KeyCode == Enum.KeyCode.RightShift then
                                u166.Shift = false
                            end
                        else
                            u166.Space = false
                        end
                    else
                        u166.D = false
                    end
                else
                    u166.A = false
                end
            else
                u166.S = false
            end
        else
            u166.W = false
        end
    end
end
local function u181()
    if u162 then
        u162:Disconnect()
    end

    u162 = _RunService.RenderStepped:Connect(function()
        local _Character2 = _LocalPlayer2.Character

        if _Character2 and (_Character2:FindFirstChild('HumanoidRootPart') or (_Character2:FindFirstChild('Torso') or _Character2:FindFirstChild('UpperTorso'))) then
            local v176 = _Character2:FindFirstChild('HumanoidRootPart') or (_Character2:FindFirstChild('Torso') or _Character2:FindFirstChild('UpperTorso'))
            local v177 = u168()
            local v178 = u169()
            local _CFrame = _CurrentCamera.CFrame
            local v180 = Vector3.new()

            if v177.Magnitude > 0 then
                v180 = (_CFrame.LookVector * v177.Z + _CFrame.RightVector * v177.X).Unit
            end

            v176.Velocity = v180 * u161 + Vector3.new(0, v178 * u161, 0)
        end
    end)
end
local function u187()
    if u162 then
        u162:Disconnect()
    end

    u162 = nil

    local _Character3 = _LocalPlayer2.Character

    if _Character3 and (_Character3:FindFirstChild('HumanoidRootPart') or (_Character3:FindFirstChild('Torso') or _Character3:FindFirstChild('UpperTorso'))) then
        (_Character3:FindFirstChild('HumanoidRootPart') or (_Character3:FindFirstChild('Torso') or _Character3:FindFirstChild('UpperTorso'))).Velocity = Vector3.new(0, 0, 0)
    end

    local v183, v184, v185 = pairs(u166)

    while true do
        local v186

        v185, v186 = v183(v184, v185)

        if v185 == nil then
            break
        end

        u166[v185] = false
    end
end

function enableFly()
    if not u160 then
        u160 = true

        if not u163 then
            u163 = _UserInputService.InputBegan:Connect(u172)
        end
        if not u164 then
            u164 = _UserInputService.InputEnded:Connect(u174)
        end

        u181()

        if u165 then
            u165:Disconnect()
        end

        u165 = _LocalPlayer2.CharacterAdded:Connect(function(_)
            u181()
        end)
    end
end
function disableFly()
    if u160 then
        u160 = false

        u187()

        if u163 then
            u163:Disconnect()

            u163 = nil
        end
        if u164 then
            u164:Disconnect()

            u164 = nil
        end
        if u165 then
            u165:Disconnect()

            u165 = nil
        end
    end
end

_Movement:CreateButton({
    Name = 'Fly ',
    Callback = function()
        if u160 then
            disableFly()
        else
            enableFly()
        end
    end,
})
_Movement:CreateSlider({
    Name = 'Fly Speed',
    Range = {10, 200},
    Increment = 1,
    Suffix = 'Speed',
    CurrentValue = u161,
    Flag = 'FlySpeedSlider',
    Callback = function(p188)
        u161 = p188
    end,
})
_Movement:CreateButton({
    Name = 'God',
    Callback = function()
        local _LocalPlayer3 = game.Players.LocalPlayer

        local function u192()
            local _Character4 = _LocalPlayer3.Character
            local u191 = _Character4 and _Character4:FindFirstChildOfClass('Humanoid')

            if u191 then
                u191.Health = math.huge
                u191.MaxHealth = math.huge

                u191.HealthChanged:Connect(function()
                    u191.Health = math.huge
                end)
            end
        end

        u192()
        _LocalPlayer3.CharacterAdded:Connect(function()
            wait(0.5)
            u192()
        end)
        u1:Notify({
            Title = 'God (Broken)',
            Content = 'God has been enabled',
            Duration = 6.5,
            Image = 4483362458,
        })
    end,
})

local u193 = false
local u194 = {}

_Money:CreateButton({
    Name = 'Crates',
    Callback = function()
        u193 = not u193

        local _Entities = _Workspace:FindFirstChild('Entities')

        if _Entities then
            if u193 then
                local v196, v197, v198 = ipairs(_Entities:GetChildren())

                while true do
                    local v199

                    v198, v199 = v196(v197, v198)

                    if v198 == nil then
                        break
                    end
                    if v199:IsA('Model') and (v199.Name == 'Crate' and not v199:FindFirstChildOfClass('Highlight')) then
                        local _Highlight6 = Instance.new('Highlight')

                        _Highlight6.FillColor = Color3.fromRGB(255, 128, 0)
                        _Highlight6.OutlineColor = Color3.fromRGB(255, 255, 0)
                        _Highlight6.FillTransparency = 0.3
                        _Highlight6.OutlineTransparency = 0
                        _Highlight6.Parent = v199
                        u194[v199] = _Highlight6
                    end
                end
            else
                local v201, v202, v203 = pairs(u194)

                while true do
                    local v204

                    v203, v204 = v201(v202, v203)

                    if v203 == nil then
                        break
                    end
                    if v204 and v204.Parent then
                        v204:Destroy()
                    end
                end

                u194 = {}
            end
        else
            warn('Didnt find!')
        end
    end,
})

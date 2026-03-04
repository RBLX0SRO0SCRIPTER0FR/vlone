
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = '\u{fffd}\u{fffd}\u{9c7c}\u{6e05}\u{6c34}LC\u{811a}\u{672c}',
    Text = '\u{fffd}\u{fffd}\u{8f7d}\u{5b8c}\u{6210}',
    Icon = 'rbxassetid://14250466898',
    Duration = 10,
})

local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players.LocalPlayer
local u5 = false
local u6 = false
local u7 = false
local u8 = false
local u9 = false
local u10 = nil
local u11 = nil
local u12 = nil
local u13 = nil
local u14 = {}
local u15 = false
local u16 = nil
local u17 = nil
local u18 = nil
local u19 = nil
local u20 = nil
local u21 = nil
local u22 = nil
local u23 = nil
local u24 = {}
local u25 = 0.58

local function u29(p26)
    local _Character = _LocalPlayer.Character

    if _Character and _Character:FindFirstChild('HumanoidRootPart') then
        local _Character2 = p26.Character

        if _Character2 and _Character2:FindFirstChild('HumanoidRootPart') then
            return (_Character.HumanoidRootPart.Position - _Character2.HumanoidRootPart.Position).Magnitude
        else
            return math.huge
        end
    else
        return math.huge
    end
end
local function u36(p30)
    local _Character3 = p30.Character
    local _Character4 = _LocalPlayer.Character

    if _Character3 and _Character4 then
        local _Torso = _Character3:FindFirstChild('Torso')
        local _Tool = _Character4:FindFirstChildOfClass('Tool')

        if _Torso and _Tool then
            local v35 = {
                buffer.fromstring('-\b\0Humanoid\1\16X\u{63e}\u{fffd}\t\u{fffd}?`>\u{fffd}\u{fffd}\2oQ\u{fffd}A@\u{fffd}L\u{fffd}\b\17\u{fffd}@'),
                {_Torso, _Tool},
            }

            _ReplicatedStorage:WaitForChild('ByteNetReliable'):FireServer(unpack(v35))
        end
    else
        return
    end
end
local function u51()
    if u10 then
        u10:Disconnect()
    end

    u10 = _RunService.Heartbeat:Connect(function()
        local v37 = tick()
        local v38 = _Players
        local v39, v40, v41 = ipairs(v38:GetPlayers())
        local v42 = {}

        while true do
            local v43

            v41, v43 = v39(v40, v41)

            if v41 == nil then
                break
            end
            if v43 ~= _LocalPlayer and v43.Character and (v43.Character:FindFirstChild('Humanoid') and (not _LocalPlayer.Team or v43.Team ~= _LocalPlayer.Team) and (not u24[v43] or u25 <= v37 - u24[v43])) then
                table.insert(v42, v43)
            end
        end

        table.sort(v42, function(p44, p45)
            return u29(p44) < u29(p45)
        end)

        local v46, v47, v48 = ipairs(v42)
        local v49 = 0

        while true do
            local v50

            v48, v50 = v46(v47, v48)

            if v48 == nil then
                break
            end

            u36(v50)

            u24[v50] = v37
            v49 = v49 + 1

            if v49 >= 1 then
                break
            end
        end
    end)
end
local function u52()
    if u10 then
        u10:Disconnect()

        u10 = nil
    end

    u24 = {}
end
local function u54(p53)
    if p53.Team then
        return p53.Team.TeamColor.Color
    else
        return Color3.fromRGB(255, 255, 255)
    end
end
local function u59(p55)
    if p55.Character then
        if u14[p55] then
            if u14[p55].highlight then
                u14[p55].highlight:Destroy()
            end
            if u14[p55].billboard then
                u14[p55].billboard:Destroy()
            end
        end

        local _Highlight = Instance.new('Highlight')

        _Highlight.FillColor = u54(p55)
        _Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        _Highlight.FillTransparency = 0.5
        _Highlight.OutlineTransparency = 0
        _Highlight.Parent = p55.Character

        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Size = UDim2.new(0, 200, 0, 50)
        _BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.Adornee = p55.Character:FindFirstChild('Head') or p55.Character:FindFirstChild('HumanoidRootPart')
        _BillboardGui.Parent = p55.Character

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Text = p55.Name .. (p55.Team and (' (' .. p55.Team.Name .. ')' or '') or '')
        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.TextColor3 = u54(p55)
        _TextLabel.Font = Enum.Font.GothamBold
        _TextLabel.TextSize = 14
        _TextLabel.TextStrokeTransparency = 0.5
        _TextLabel.Parent = _BillboardGui
        u14[p55] = {
            highlight = _Highlight,
            billboard = _BillboardGui,
        }
    end
end
local function u61(p60)
    if u14[p60] then
        if u14[p60].highlight then
            u14[p60].highlight:Destroy()
        end
        if u14[p60].billboard then
            u14[p60].billboard:Destroy()
        end

        u14[p60] = nil
    end
end
local function u68()
    local v62 = _Players
    local v63, v64, v65 = ipairs(v62:GetPlayers())

    while true do
        local u66

        v65, u66 = v63(v64, v65)

        if v65 == nil then
            break
        end
        if u66 ~= _LocalPlayer then
            u66.CharacterAdded:Connect(function()
                task.wait(0.5)

                if u6 then
                    u59(u66)
                end
            end)
            u66.CharacterRemoving:Connect(function()
                u61(u66)
            end)

            if u66.Character then
                u59(u66)
            end
        end
    end

    _Players.PlayerAdded:Connect(function(p67)
        if p67 ~= _LocalPlayer then
            p67.CharacterAdded:Connect(function()
                task.wait(0.5)

                if u6 then
                    u59(p67)
                end
            end)
            p67.CharacterRemoving:Connect(function()
                u61(p67)
            end)
        end
    end)
end
local function u73()
    local v69, v70, v71 = pairs(u14)

    while true do
        local v72

        v71, v72 = v69(v70, v71)

        if v71 == nil then
            break
        end

        u61(v71)
    end
end

local u74 = false
local u75 = false
local u76 = nil
local u77 = nil
local u78 = {
    'Barricade',
    'Stakes',
    'Gabion',
    'Sandbags',
    'Chevaux',
}

local function u84(p79)
    if not p79:IsA('Model') then
        return false
    end
    if not p79.Name:match('^Unbuilt_') then
        return false
    end

    local v80, v81, v82 = ipairs(u78)

    while true do
        local v83

        v82, v83 = v80(v81, v82)

        if v82 == nil then
            break
        end
        if p79.Name:match(v83) then
            return true
        end
    end

    return false
end
local function u90(p85)
    if not p85:IsA('Model') then
        return false
    end
    if p85.Name:match('^Unbuilt_') then
        return false
    end

    local v86, v87, v88 = ipairs(u78)

    while true do
        local v89

        v88, v89 = v86(v87, v88)

        if v88 == nil then
            break
        end
        if p85.Name:match(v89) then
            return true
        end
    end

    return false
end
local function u102(p91)
    local _Character5 = _LocalPlayer.Character

    if not (_Character5 and _Character5:FindFirstChild('HumanoidRootPart')) then
        return nil
    end

    local _Position = _Character5.HumanoidRootPart.Position
    local _huge = math.huge
    local v95, v96, v97 = ipairs(workspace:WaitForChild('BuildingsContainer'):GetChildren())
    local v98 = nil

    while true do
        local v99

        v97, v99 = v95(v96, v97)

        if v97 == nil then
            break
        end
        if p91(v99) then
            local v100 = v99:FindFirstChild('PrimaryPart') or v99:FindFirstChildWhichIsA('BasePart')

            if v100 then
                local _Magnitude = (_Position - v100.Position).Magnitude

                if _Magnitude < _huge then
                    v98 = v99
                    _huge = _Magnitude
                end
            end
        end
    end

    return v98
end
local function u108(p103)
    if p103 then
        local _Character6 = _LocalPlayer.Character

        if _Character6 then
            local _Hammer = _Character6:FindFirstChild('Hammer')

            if not _Hammer then
                _Hammer = _LocalPlayer.Backpack:FindFirstChild('Hammer')

                if not _Hammer then
                    return
                end

                _Hammer.Parent = _Character6
            end

            local v106 = {
                buffer.fromstring('4\1\1\2'),
                {_Hammer, p103},
            }
            local v107 = {
                buffer.fromstring('4\1\1\2'),
                {_Hammer, p103},
            }

            _ReplicatedStorage:WaitForChild('ByteNetReliable'):FireServer(unpack(v106))
            _ReplicatedStorage:WaitForChild('ByteNetReliable'):FireServer(unpack(v107))
        end
    else
        return
    end
end
local function u113(p109)
    if p109 then
        local _Character7 = _LocalPlayer.Character

        if _Character7 then
            local _Hammer2 = _Character7:FindFirstChild('Hammer')

            if not _Hammer2 then
                _Hammer2 = _LocalPlayer.Backpack:FindFirstChild('Hammer')

                if not _Hammer2 then
                    return
                end

                _Hammer2.Parent = _Character7
            end

            local v112 = {
                buffer.fromstring('4\0\1\2'),
                {_Hammer2, p109},
            }

            _ReplicatedStorage:WaitForChild('ByteNetReliable'):FireServer(unpack(v112))
        end
    else
        return
    end
end
local function u115()
    if u76 then
        u76:Disconnect()
    end

    u76 = _RunService.Heartbeat:Connect(function()
        local v114 = u102(u84)

        if v114 then
            u108(v114)
        end
    end)
end
local function u116()
    if u76 then
        u76:Disconnect()

        u76 = nil
    end
end
local function u118()
    if u77 then
        u77:Disconnect()
    end

    u77 = _RunService.Heartbeat:Connect(function()
        local v117 = u102(u90)

        if v117 then
            u113(v117)
        end
    end)
end
local function u119()
    if u77 then
        u77:Disconnect()

        u77 = nil
    end
end
local function u126()
    if u11 then
        u11:Disconnect()
    end

    u11 = _RunService.Heartbeat:Connect(function()
        local _Character8 = _LocalPlayer.Character

        if _Character8 then
            local _Humanoid = _Character8:FindFirstChildOfClass('Humanoid')

            if _Humanoid and _Humanoid:FindFirstChildOfClass('Animator') then
                local v122, v123, v124 = ipairs(_Humanoid:FindFirstChildOfClass('Animator'):GetPlayingAnimationTracks())

                while true do
                    local v125

                    v124, v125 = v122(v123, v124)

                    if v124 == nil then
                        break
                    end
                    if v125.Animation and (v125.Animation.AnimationId:match('84635496345017') or (v125.Animation.AnimationId:match('140462060228789') or (v125.Animation.AnimationId:match('117426255745866') or (v125.Animation.AnimationId:match('90573438379653') or (v125.Animation.AnimationId:match('106898225814095') or (v125.Animation.AnimationId:match('114420973933169') or v125.Animation.AnimationId:match('128809352120581'))))))) then
                        v125:AdjustSpeed(10000)
                    end
                end
            end
        end
    end)
end
local function u127()
    if u11 then
        u11:Disconnect()

        u11 = nil
    end
end
local function u137()
    if u13 then
        u13:Disconnect()
    end

    u13 = _RunService.Heartbeat:Connect(function()
        local _Character9 = _LocalPlayer.Character

        if _Character9 then
            local _Humanoid2 = _Character9:FindFirstChildOfClass('Humanoid')

            if _Humanoid2 and _Humanoid2:FindFirstChildOfClass('Animator') then
                local v130, v131, v132 = ipairs(_Humanoid2:FindFirstChildOfClass('Animator'):GetPlayingAnimationTracks())
                local v133 = false

                while true do
                    local v134

                    v132, v134 = v130(v131, v132)

                    if v132 == nil then
                        break
                    end
                    if v134.Animation and v134.Animation.AnimationId == 'rbxassetid://17334781582' then
                        v133 = true

                        break
                    end
                end

                if not v133 then
                    local _Animation = Instance.new('Animation')

                    _Animation.AnimationId = 'rbxassetid://17334781582'

                    local v136 = _Humanoid2:LoadAnimation(_Animation)

                    v136.Priority = Enum.AnimationPriority.Action4

                    v136:Play()
                end
            end
        end
    end)
end
local function u144()
    if u13 then
        u13:Disconnect()

        u13 = nil
    end

    local _Character10 = _LocalPlayer.Character

    if _Character10 then
        local _Humanoid3 = _Character10:FindFirstChildOfClass('Humanoid')

        if _Humanoid3 and _Humanoid3:FindFirstChildOfClass('Animator') then
            local v140, v141, v142 = ipairs(_Humanoid3:FindFirstChildOfClass('Animator'):GetPlayingAnimationTracks())

            while true do
                local v143

                v142, v143 = v140(v141, v142)

                if v142 == nil then
                    break
                end
                if v143.Animation and v143.Animation.AnimationId == 'rbxassetid://17334781582' then
                    v143:Stop()
                end
            end
        end
    end
end

local _ = nil
local u145 = {
    'Barricade',
    'Stakes',
    'Gabion',
    'Sandbags',
    'Chevaux',
}

local function u151(p146)
    if not p146:IsA('Model') then
        return false
    end
    if not p146.Name:match('^Unbuilt_') then
        return false
    end

    local v147, v148, v149 = ipairs(u145)

    while true do
        local v150

        v149, v150 = v147(v148, v149)

        if v149 == nil then
            break
        end
        if p146.Name:match(v150) then
            return true
        end
    end

    return false
end
local function _()
    local _Character11 = _LocalPlayer.Character

    if not (_Character11 and _Character11:FindFirstChild('HumanoidRootPart')) then
        return nil
    end

    local _Position2 = _Character11.HumanoidRootPart.Position
    local _huge2 = math.huge
    local v155, v156, v157 = ipairs(Workspace:WaitForChild('BuildingsContainer'):GetChildren())
    local v158 = nil

    while true do
        local v159

        v157, v159 = v155(v156, v157)

        if v157 == nil then
            break
        end
        if u151(v159) then
            local v160 = v159:FindFirstChild('PrimaryPart') or v159:FindFirstChildWhichIsA('BasePart')

            if v160 then
                local _Magnitude2 = (_Position2 - v160.Position).Magnitude

                if _Magnitude2 < _huge2 then
                    v158 = v159
                    _huge2 = _Magnitude2
                end
            end
        end
    end

    return v158
end
local function _(p162)
    if p162 then
        local _Character12 = _LocalPlayer.Character

        if _Character12 then
            local _Hammer3 = _Character12:FindFirstChild('Hammer')

            if not _Hammer3 then
                _Hammer3 = _LocalPlayer.Backpack:FindFirstChild('Hammer')

                if not _Hammer3 then
                    return
                end

                _Hammer3.Parent = _Character12
            end

            local v165, v166, v167 = ipairs({
                '4\1\1\2',
                '3\1\1\2',
            })

            while true do
                local v168

                v167, v168 = v165(v166, v167)

                if v167 == nil then
                    break
                end

                local v169 = {
                    buffer.fromstring(v168),
                    {_Hammer3, p162},
                }

                _ReplicatedStorage:WaitForChild('ByteNetReliable'):FireServer(unpack(v169))
            end
        end
    else
        return
    end
end

local u170 = false
local u171 = nil

local function u173(p172)
    if p172:IsA('Model') then
        return p172.Name == 'Large Dirt' or p172.Name == 'Small Dirt'
    else
        return false
    end
end
local function u184()
    local _Character13 = _LocalPlayer.Character

    if not (_Character13 and _Character13:FindFirstChild('HumanoidRootPart')) then
        return nil
    end

    local _Position3 = _Character13.HumanoidRootPart.Position
    local _huge3 = math.huge
    local v177, v178, v179 = ipairs(Workspace:WaitForChild('BuildingsContainer'):GetChildren())
    local v180 = nil

    while true do
        local v181

        v179, v181 = v177(v178, v179)

        if v179 == nil then
            break
        end
        if u173(v181) then
            local v182 = v181:FindFirstChild('PrimaryPart') or v181:FindFirstChildWhichIsA('BasePart')

            if v182 then
                local _Magnitude3 = (_Position3 - v182.Position).Magnitude

                if _Magnitude3 < _huge3 then
                    v180 = v181
                    _huge3 = _Magnitude3
                end
            end
        end
    end

    return v180
end
local function u189(p185)
    if p185 then
        local _Character14 = _LocalPlayer.Character

        if _Character14 then
            local _Shovel = _Character14:FindFirstChild('Shovel')

            if not _Shovel then
                _Shovel = _LocalPlayer.Backpack:FindFirstChild('Shovel')

                if not _Shovel then
                    return
                end

                _Shovel.Parent = _Character14
            end

            local v188 = {
                buffer.fromstring('4\1\1\2'),
                {_Shovel, p185},
            }

            _ReplicatedStorage:WaitForChild('ByteNetReliable'):FireServer(unpack(v188))
        end
    else
        return
    end
end
local function u191()
    if u171 then
        u171:Disconnect()
    end

    u171 = _RunService.Heartbeat:Connect(function()
        local v190 = u184()

        if v190 then
            u189(v190)
        end
    end)
end
local function u192()
    if u171 then
        u171:Disconnect()

        u171 = nil
    end
end
local function u199()
    if u12 then
        u12:Disconnect()
    end

    u12 = _RunService.Heartbeat:Connect(function()
        local _Character15 = _LocalPlayer.Character

        if _Character15 then
            local _Humanoid4 = _Character15:FindFirstChildOfClass('Humanoid')

            if _Humanoid4 and _Humanoid4:FindFirstChildOfClass('Animator') then
                local v195, v196, v197 = ipairs(_Humanoid4:FindFirstChildOfClass('Animator'):GetPlayingAnimationTracks())

                while true do
                    local v198

                    v197, v198 = v195(v196, v197)

                    if v197 == nil then
                        break
                    end
                    if v198.Animation and (v198.Animation.AnimationId:match('84635496345017') or (v198.Animation.AnimationId:match('140462060228789') or (v198.Animation.AnimationId:match('117426255745866') or (v198.Animation.AnimationId:match('90573438379653') or v198.Animation.AnimationId:match('106898225814095'))))) then
                        v198:AdjustSpeed(2)
                    end
                end
            end
        end
    end)
end
local function u200()
    if u12 then
        u12:Disconnect()

        u12 = nil
    end
end
local function u201()
    u5 = false

    u52()

    if u16 then
        u16.Text = '\u{fffd}\u{fffd}\u{622e}\u{5149}\u{73af}\u{ff1a}\u{5173}\u{95ed}'
        u16.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    end

    u6 = false

    u73()

    if u17 then
        u17.Text = '\u{fffd}\u{fffd}\u{89c6}\u{ff1a}\u{5173}\u{95ed}'
        u17.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    end

    u7 = false

    u127()

    if u18 then
        u18.Text = '\u{fffd}\u{fffd}\u{6362}\u{5f39}\u{ff1a}\u{5173}\u{95ed}'
        u18.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    end

    u8 = false

    u200()

    if u19 then
        u19.Text = '\u{fffd}\u{fffd}\u{901f}\u{6362}\u{5f39}\u{ff1a}\u{5173}\u{95ed}'
        u19.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    end

    u74 = false

    u116()

    if u20 then
        u20.Text = '\u{fffd}\u{fffd}\u{52a8}\u{4fee}\u{5efa}\u{ff1a}\u{5173}\u{95ed}'
        u20.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    end

    u75 = false

    u119()

    if u21 then
        u21.Text = '\u{fffd}\u{fffd}\u{52a8}\u{62c6}\u{9664}\u{ff1a}\u{5173}\u{95ed}'
        u21.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    end

    u170 = false

    u192()

    if u22 then
        u22.Text = '\u{fffd}\u{fffd}\u{52a8}\u{586b}\u{571f}:\u{5173}\u{95ed}'
        u22.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    end

    u9 = false

    u144()

    if u23 then
        u23.Text = '\u{fffd}\u{fffd}\u{5b9a}\u{4e49}\u{52a8}\u{753b}\u{ff1a}\u{5173}\u{95ed}'
        u23.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    end
end
local function u209()
    if _LocalPlayer.PlayerGui:FindFirstChild('CustomFrameGUI') then
        _LocalPlayer.PlayerGui.CustomFrameGUI:Destroy()
    end

    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'CustomFrameGUI'
    _ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(0, 200, 0, 325)
    _Frame.Position = UDim2.new(0.4, 0, 0.3, 0)
    _Frame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    _Frame.Active = true
    _Frame.Draggable = true
    _Frame.Parent = _ScreenGui

    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(1, 0, 0, 25)
    _Frame2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _Frame2.Parent = _Frame

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(1, -25, 1, 0)
    _TextLabel2.Position = UDim2.new(0, 5, 0, 0)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = '\u{fffd}\u{fffd}\u{9c7c}\u{6e05}\u{6c34}LC\u{811a}\u{672c}v0.3.4'
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 0)
    _TextLabel2.Font = Enum.Font.SourceSansBold
    _TextLabel2.TextSize = 16
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.Parent = _Frame2

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 25, 1, 0)
    _TextButton.Position = UDim2.new(1, -25, 0, 0)
    _TextButton.Text = 'X'
    _TextButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.Font = Enum.Font.SourceSansBold
    _TextButton.TextSize = 16
    _TextButton.Parent = _Frame2

    _TextButton.MouseButton1Click:Connect(function()
        u15 = true
        _Frame.Visible = false
    end)

    u16 = Instance.new('TextButton')
    u16.Size = UDim2.new(0, 180, 0, 30)
    u16.Position = UDim2.new(0.5, -90, 0, 30)
    u16.Text = '\u{fffd}\u{fffd}\u{622e}\u{5149}\u{73af}\u{ff1a}\u{5173}\u{95ed}'
    u16.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    u16.TextColor3 = Color3.new(1, 1, 1)
    u16.Font = Enum.Font.SourceSansBold
    u16.TextSize = 18
    u16.Parent = _Frame

    u16.MouseButton1Click:Connect(function()
        u5 = not u5

        if u5 then
            u16.Text = '\u{fffd}\u{fffd}\u{622e}\u{5149}\u{73af}\u{ff1a}\u{5f00}\u{542f}'
            u16.BackgroundColor3 = Color3.fromRGB(0, 120, 255)

            u51()
        else
            u16.Text = '\u{fffd}\u{fffd}\u{622e}\u{5149}\u{73af}\u{ff1a}\u{5173}\u{95ed}'
            u16.BackgroundColor3 = Color3.fromRGB(80, 80, 80)

            u52()
        end
    end)

    u17 = Instance.new('TextButton')
    u17.Size = UDim2.new(0, 180, 0, 30)
    u17.Position = UDim2.new(0.5, -90, 0, 65)
    u17.Text = '\u{fffd}\u{fffd}\u{89c6}\u{ff1a}\u{5173}\u{95ed}'
    u17.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    u17.TextColor3 = Color3.new(1, 1, 1)
    u17.Font = Enum.Font.SourceSansBold
    u17.TextSize = 18
    u17.Parent = _Frame

    u17.MouseButton1Click:Connect(function()
        u6 = not u6

        if u6 then
            u17.Text = '\u{fffd}\u{fffd}\u{89c6}\u{ff1a}\u{5f00}\u{542f}'
            u17.BackgroundColor3 = Color3.fromRGB(0, 120, 255)

            u68()
        else
            u17.Text = '\u{fffd}\u{fffd}\u{89c6}\u{ff1a}\u{5173}\u{95ed}'
            u17.BackgroundColor3 = Color3.fromRGB(80, 80, 80)

            u73()
        end
    end)

    u18 = Instance.new('TextButton')
    u18.Size = UDim2.new(0, 180, 0, 30)
    u18.Position = UDim2.new(0.5, -90, 0, 100)
    u18.Text = '\u{fffd}\u{fffd}\u{6362}\u{5f39}\u{ff1a}\u{5173}\u{95ed}'
    u18.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    u18.TextColor3 = Color3.new(1, 1, 1)
    u18.Font = Enum.Font.SourceSansBold
    u18.TextSize = 18
    u18.Parent = _Frame

    u18.MouseButton1Click:Connect(function()
        u7 = not u7

        if u7 then
            u18.Text = '\u{fffd}\u{fffd}\u{6362}\u{5f39}\u{ff1a}\u{5f00}\u{542f}'
            u18.BackgroundColor3 = Color3.fromRGB(0, 120, 255)

            u126()
        else
            u18.Text = '\u{fffd}\u{fffd}\u{6362}\u{5f39}\u{ff1a}\u{5173}\u{95ed}'
            u18.BackgroundColor3 = Color3.fromRGB(80, 80, 80)

            u127()
        end
    end)

    u19 = Instance.new('TextButton')
    u19.Size = UDim2.new(0, 180, 0, 30)
    u19.Position = UDim2.new(0.5, -90, 0, 135)
    u19.Text = '\u{fffd}\u{fffd}\u{901f}\u{6362}\u{5f39}\u{ff1a}\u{5173}\u{95ed}'
    u19.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    u19.TextColor3 = Color3.new(1, 1, 1)
    u19.Font = Enum.Font.SourceSansBold
    u19.TextSize = 18
    u19.Parent = _Frame

    u19.MouseButton1Click:Connect(function()
        u8 = not u8

        if u8 then
            u19.Text = '\u{fffd}\u{fffd}\u{901f}\u{6362}\u{5f39}\u{ff1a}\u{5f00}\u{542f}'
            u19.BackgroundColor3 = Color3.fromRGB(0, 120, 255)

            u199()
        else
            u19.Text = '\u{fffd}\u{fffd}\u{901f}\u{6362}\u{5f39}\u{ff1a}\u{5173}\u{95ed}'
            u19.BackgroundColor3 = Color3.fromRGB(80, 80, 80)

            u200()
        end
    end)

    u20 = Instance.new('TextButton')
    u20.Size = UDim2.new(0, 180, 0, 30)
    u20.Position = UDim2.new(0.5, -90, 0, 170)
    u20.Text = '\u{fffd}\u{fffd}\u{52a8}\u{4fee}\u{5efa}\u{ff1a}\u{5173}\u{95ed}'
    u20.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    u20.TextColor3 = Color3.new(1, 1, 1)
    u20.Font = Enum.Font.SourceSansBold
    u20.TextSize = 18
    u20.Parent = _Frame

    u20.MouseButton1Click:Connect(function()
        u74 = not u74

        if u74 then
            u20.Text = '\u{fffd}\u{fffd}\u{52a8}\u{4fee}\u{5efa}\u{ff1a}\u{5f00}\u{542f}'
            u20.BackgroundColor3 = Color3.fromRGB(0, 120, 255)

            u115()
        else
            u20.Text = '\u{fffd}\u{fffd}\u{52a8}\u{4fee}\u{5efa}\u{ff1a}\u{5173}\u{95ed}'
            u20.BackgroundColor3 = Color3.fromRGB(80, 80, 80)

            u116()
        end
    end)

    u22 = Instance.new('TextButton')
    u22.Size = UDim2.new(0, 180, 0, 30)
    u22.Position = UDim2.new(0.5, -90, 0, 205)
    u22.Text = '\u{fffd}\u{fffd}\u{52a8}\u{586b}\u{571f}\u{ff1a}\u{5173}\u{95ed}'
    u22.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    u22.TextColor3 = Color3.new(1, 1, 1)
    u22.Font = Enum.Font.SourceSansBold
    u22.TextSize = 18
    u22.Parent = _Frame

    u22.MouseButton1Click:Connect(function()
        u170 = not u170

        if u170 then
            u22.Text = '\u{fffd}\u{fffd}\u{52a8}\u{586b}\u{571f}\u{ff1a}\u{5f00}\u{542f}'
            u22.BackgroundColor3 = Color3.fromRGB(0, 120, 255)

            u191()
        else
            u22.Text = '\u{fffd}\u{fffd}\u{52a8}\u{586b}\u{571f}\u{ff1a}\u{5173}\u{95ed}'
            u22.BackgroundColor3 = Color3.fromRGB(80, 80, 80)

            u192()
        end
    end)

    u21 = Instance.new('TextButton')
    u21.Size = UDim2.new(0, 180, 0, 30)
    u21.Position = UDim2.new(0.5, -90, 0, 240)
    u21.Text = '\u{fffd}\u{fffd}\u{52a8}\u{62c6}\u{9664}\u{ff1a}\u{5173}\u{95ed}'
    u21.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    u21.TextColor3 = Color3.new(1, 1, 1)
    u21.Font = Enum.Font.SourceSansBold
    u21.TextSize = 18
    u21.Parent = _Frame

    u21.MouseButton1Click:Connect(function()
        u75 = not u75

        if u75 then
            u21.Text = '\u{fffd}\u{fffd}\u{52a8}\u{62c6}\u{9664}\u{ff1a}\u{5f00}\u{542f}'
            u21.BackgroundColor3 = Color3.fromRGB(0, 120, 255)

            u118()
        else
            u21.Text = '\u{fffd}\u{fffd}\u{52a8}\u{62c6}\u{9664}\u{ff1a}\u{5173}\u{95ed}'
            u21.BackgroundColor3 = Color3.fromRGB(80, 80, 80)

            u119()
        end
    end)

    u23 = Instance.new('TextButton')
    u23.Size = UDim2.new(0, 180, 0, 30)
    u23.Position = UDim2.new(0.5, -90, 0, 275)
    u23.Text = '\u{fffd}\u{fffd}\u{964d}\u{52a8}\u{753b}\u{ff1a}\u{5173}\u{95ed}'
    u23.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    u23.TextColor3 = Color3.new(1, 1, 1)
    u23.Font = Enum.Font.SourceSansBold
    u23.TextSize = 18
    u23.Parent = _Frame

    u23.MouseButton1Click:Connect(function()
        u9 = not u9

        if u9 then
            u23.Text = '\u{fffd}\u{fffd}\u{964d}\u{52a8}\u{753b}\u{ff1a}\u{5f00}\u{542f}'
            u23.BackgroundColor3 = Color3.fromRGB(0, 120, 255)

            u137()
        else
            u23.Text = '\u{fffd}\u{fffd}\u{964d}\u{52a8}\u{753b}\u{ff1a}\u{5173}\u{95ed}'
            u23.BackgroundColor3 = Color3.fromRGB(80, 80, 80)

            u144()
        end
    end)

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(0, 180, 0, 30)
    _TextButton2.Position = UDim2.new(0.5, -90, 0, 310)
    _TextButton2.Text = '\u{fffd}\u{fffd}\u{952e}\u{6295}\u{964d}'
    _TextButton2.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    _TextButton2.TextColor3 = Color3.new(1, 1, 1)
    _TextButton2.Font = Enum.Font.SourceSansBold
    _TextButton2.TextSize = 18
    _TextButton2.Parent = _Frame

    _TextButton2.MouseButton1Click:Connect(function()
        local v208 = {
            buffer.fromstring('\t\1'),
        }

        game:GetService('ReplicatedStorage'):WaitForChild('ByteNetReliable'):FireServer(unpack(v208))
    end)
end

_LocalPlayer.CharacterAdded:Connect(function(p210)
    task.wait(1)
    u201()

    if not u15 then
        u209()
    end

    local _Humanoid5 = p210:FindFirstChildOfClass('Humanoid')

    if _Humanoid5 then
        _Humanoid5.Died:Connect(function()
            u201()
        end)
    end
end)
u209()

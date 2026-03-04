
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = u1
local v3 = u1.CreateWindow(v2, {
    Name = 'Frostware | Dead Rails',
    Icon = 0,
    LoadingTitle = 'Dead Rails',
    LoadingSubtitle = 'by Frostware',
    Theme = 'Default',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Frostware',
    },
    Discord = {
        Enabled = true,
        Invite = 'getfrost',
        RememberJoins = true,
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
            'Frostware',
        },
    },
})
local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local _UserInputService = game:GetService('UserInputService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local u10 = _LocalPlayer
local _Aimbot = v3:CreateTab('Aimbot', 'Crosshair')
local _Items = v3:CreateTab('Items', 'Package')
local _ESP = v3:CreateTab('ESP', 'Eye')
local _Miscellaneous = v3:CreateTab('Miscellaneous', 'User')
local u15 = {}
local u16 = RaycastParams.new()

u16.FilterType = Enum.RaycastFilterType.Blacklist

local _Circle = Drawing.new('Circle')

_Circle.Visible = false
_Circle.Thickness = 1
_Circle.Color = Color3.new(1, 1, 1)
_Circle.Transparency = 1
_Circle.Filled = false

local u18 = 100
local u19 = false
local _MouseButton2 = Enum.UserInputType.MouseButton2
local u21 = {}
local u22 = false
local u23 = false
local u24 = false
local u25 = Color3.fromRGB(255, 0, 0)
local u26 = false
local u27 = false
local u28 = false
local u29 = 15

local function u30()
    _Circle.Radius = u18
    _Circle.Position = _CurrentCamera.ViewportSize / 2
end
local function u33(p31)
    local v32 = p31:IsA('Model') and p31:FindFirstChild('Humanoid') and (p31.Humanoid.Health > 0 and (p31:FindFirstChild('Head') and p31:FindFirstChild('HumanoidRootPart')))

    if v32 then
        v32 = not _Players:GetPlayerFromCharacter(p31)
    end

    return v32
end
local function u43()
    local v34, v35, v36 = ipairs(workspace:GetDescendants())
    local v37 = {}

    while true do
        local v38

        v36, v38 = v34(v35, v36)

        if v36 == nil then
            break
        end
        if u33(v38) then
            v37[v38] = true
        end
    end

    for v39 = #u15, 1, -1 do
        if not v37[u15[v39] ] then
            table.remove(u15, v39)
        end
    end

    local v40, v41, v42 = pairs(v37)

    while true do
        v42 = v40(v41, v42)

        if v42 == nil then
            break
        end
        if not table.find(u15, v42) then
            table.insert(u15, v42)
        end
    end
end

workspace.DescendantAdded:Connect(function(p44)
    if u33(p44) then
        table.insert(u15, p44)
        p44:WaitForChild('Humanoid').Destroying:Connect(function()
            for v45 = #u15, 1, -1 do
                if u15[v45] == p44 then
                    table.remove(u15, v45)

                    break
                end
            end
        end)
    end
end)
workspace.DescendantRemoving:Connect(function(p46)
    if u33(p46) then
        for v47 = #u15, 1, -1 do
            if u15[v47] == p46 then
                table.remove(u15, v47)

                break
            end
        end
    end
end)

local function u53(p48)
    local _HumanoidRootPart = p48:FindFirstChild('HumanoidRootPart')
    local _Head = p48:FindFirstChild('Head')

    if _HumanoidRootPart and _Head then
        local _Velocity = _HumanoidRootPart.Velocity

        return _HumanoidRootPart.Position + _Velocity * 0.02 + (_Head.Position - _HumanoidRootPart.Position)
    end

    local v52 = _Head and _Head.Position

    if v52 then
        _HumanoidRootPart = v52
    elseif _HumanoidRootPart then
        _HumanoidRootPart = _HumanoidRootPart.Position
    end

    return _HumanoidRootPart
end
local function u66()
    local _huge = math.huge
    local v55 = _CurrentCamera.ViewportSize / 2

    u16.FilterDescendantsInstances = {
        _LocalPlayer.Character,
    }

    local v56, v57, v58 = ipairs(u15)
    local v59 = nil

    while true do
        local v60

        v58, v60 = v56(v57, v58)

        if v58 == nil then
            break
        end

        local v61 = u53(v60)
        local v62, v63 = _CurrentCamera:WorldToViewportPoint(v61)

        if v63 and v62.Z > 0 then
            local _Magnitude = (Vector2.new(v62.X, v62.Y) - v55).Magnitude

            if _Magnitude <= u18 then
                local v65 = workspace:Raycast(_CurrentCamera.CFrame.Position, (v61 - _CurrentCamera.CFrame.Position).Unit * 1000, u16)

                if v65 and v65.Instance:IsDescendantOf(v60) then
                    if _Magnitude < _huge then
                        v59 = v60
                        _huge = _Magnitude
                    end
                end
            end
        end
    end

    return v59
end
local function u71(p67)
    local _CFrame = _CurrentCamera.CFrame
    local _Unit = (p67 - _CFrame.Position).Unit
    local v70 = _CFrame.LookVector:Lerp(_Unit, 0.581)

    _CurrentCamera.CFrame = CFrame.new(_CFrame.Position, _CFrame.Position + v70)
end
local function u77(p72, p73)
    if p72 and p72.PrimaryPart then
        if not u21[p72] then
            local _Highlight = Instance.new('Highlight')

            _Highlight.Name = 'ESP_Highlight'
            _Highlight.Adornee = p72
            _Highlight.FillColor = p73
            _Highlight.OutlineColor = p73
            _Highlight.Parent = p72

            local _BillboardGui = Instance.new('BillboardGui')

            _BillboardGui.Name = 'ESP_Billboard'
            _BillboardGui.Adornee = p72.PrimaryPart
            _BillboardGui.Size = UDim2.new(0, 200, 0, 50)
            _BillboardGui.StudsOffset = Vector3.new(0, 5, 0)
            _BillboardGui.AlwaysOnTop = true
            _BillboardGui.Parent = p72

            local _TextLabel = Instance.new('TextLabel')

            _TextLabel.Text = p72.Name
            _TextLabel.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel.TextColor3 = p73
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.TextSize = 7
            _TextLabel.Parent = _BillboardGui
            u21[p72] = {
                Highlight = _Highlight,
                Billboard = _BillboardGui,
                Color = p73,
            }
        end
    else
        return
    end
end
local function u82()
    local v78, v79, v80 = pairs(u21)

    while true do
        local v81

        v80, v81 = v78(v79, v80)

        if v80 == nil then
            break
        end
        if v81.Highlight then
            v81.Highlight:Destroy()
        end
        if v81.Billboard then
            v81.Billboard:Destroy()
        end

        u21[v80] = nil
    end
end
local function u93()
    u82()

    local _RuntimeItems = workspace:FindFirstChild('RuntimeItems')

    if _RuntimeItems then
        local v84, v85, v86 = ipairs(_RuntimeItems:GetDescendants())

        while true do
            local v87

            v86, v87 = v84(v85, v86)

            if v86 == nil then
                break
            end
            if v87:IsA('Model') then
                u77(v87, Color3.new(1, 0, 0))
            end
        end
    end

    local _NightEnemies = workspace:FindFirstChild('NightEnemies')

    if _NightEnemies then
        local v89, v90, v91 = ipairs(_NightEnemies:GetDescendants())

        while true do
            local v92

            v91, v92 = v89(v90, v91)

            if v91 == nil then
                break
            end
            if v92:IsA('Model') then
                u77(v92, Color3.new(0, 0, 1))
            end
        end
    end
end
local function u102(p94)
    if p94.Character and (p94.Character:FindFirstChild('HumanoidRootPart') and p94 ~= _LocalPlayer) then
        local _Character = p94.Character
        local _HumanoidRootPart2 = _Character:WaitForChild('HumanoidRootPart')
        local _Humanoid = _Character:WaitForChild('Humanoid')
        local _BillboardGui2 = Instance.new('BillboardGui')

        _BillboardGui2.Parent = _Character
        _BillboardGui2.Adornee = _HumanoidRootPart2
        _BillboardGui2.Size = UDim2.new(0, 100, 0, 40)
        _BillboardGui2.StudsOffset = Vector3.new(0, 3, 0)
        _BillboardGui2.AlwaysOnTop = true
        _BillboardGui2.Name = 'ESPFrame'

        local _Frame = Instance.new('Frame')

        _Frame.Parent = _BillboardGui2
        _Frame.Size = UDim2.new(1, 0, 1, 0)
        _Frame.BackgroundTransparency = 1

        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Parent = _Frame
        _TextLabel2.Size = UDim2.new(1, 0, 0.3, 0)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel2.TextSize = 10
        _TextLabel2.Text = 'Health: ' .. math.floor(_Humanoid.Health)

        local v101 = _Humanoid

        _Humanoid.GetPropertyChangedSignal(v101, 'Health'):Connect(function()
            _TextLabel2.Text = 'Health: ' .. math.floor(_Humanoid.Health)
        end)
    end
end
local function u109(p103)
    if p103 and p103:FindFirstChild('HumanoidRootPart') then
        local _HumanoidRootPart3 = p103:FindFirstChild('HumanoidRootPart')
        local _Humanoid2 = p103:FindFirstChild('Humanoid')

        if _Humanoid2 then
            local _BillboardGui3 = Instance.new('BillboardGui')

            _BillboardGui3.Parent = p103
            _BillboardGui3.Adornee = _HumanoidRootPart3
            _BillboardGui3.Size = UDim2.new(0, 100, 0, 40)
            _BillboardGui3.StudsOffset = Vector3.new(0, 3, 0)
            _BillboardGui3.AlwaysOnTop = true
            _BillboardGui3.Name = 'ESPFrame'

            local _Frame2 = Instance.new('Frame')

            _Frame2.Parent = _BillboardGui3
            _Frame2.Size = UDim2.new(1, 0, 1, 0)
            _Frame2.BackgroundTransparency = 1

            local _TextLabel3 = Instance.new('TextLabel')

            _TextLabel3.Parent = _Frame2
            _TextLabel3.Size = UDim2.new(1, 0, 0.3, 0)
            _TextLabel3.BackgroundTransparency = 1
            _TextLabel3.TextColor3 = u25
            _TextLabel3.TextSize = 10
            _TextLabel3.Text = 'Health: ' .. math.floor(_Humanoid2.Health)

            _Humanoid2:GetPropertyChangedSignal('Health'):Connect(function()
                _TextLabel3.Text = 'Health: ' .. math.floor(_Humanoid2.Health)
            end)
        end
    else
        return
    end
end
local function u116()
    local v110 = {}
    local _RuntimeItems2 = workspace:FindFirstChild('RuntimeItems')

    if _RuntimeItems2 then
        local v112, v113, v114 = ipairs(_RuntimeItems2:GetDescendants())

        while true do
            local v115

            v114, v115 = v112(v113, v114)

            if v114 == nil then
                break
            end
            if v115:IsA('Model') then
                table.insert(v110, v115.Name)
            end
        end
    end

    return v110
end
local function u121()
    if _LocalPlayer.Character then
        local v117, v118, v119 = ipairs(_LocalPlayer.Character:GetDescendants())

        while true do
            local v120

            v119, v120 = v117(v118, v119)

            if v119 == nil then
                break
            end
            if v120:IsA('BasePart') then
                v120.CanCollide = not u26
            end
        end
    end
end
local function u132()
    local _Character2 = u10.Character

    if _Character2 then
        _Character2 = u10.Character:FindFirstChild('HumanoidRootPart')
    end
    if _Character2 then
        local _huge2 = math.huge
        local v124, v125, v126 = ipairs(workspace:GetDescendants())
        local v127 = nil

        while true do
            local v128

            v126, v128 = v124(v125, v126)

            if v126 == nil then
                break
            end
            if v128:IsA('Model') and (v128:FindFirstChild('HumanoidRootPart') and v128:FindFirstChild('Humanoid')) and not game.Players:GetPlayerFromCharacter(v128) then
                local _HumanoidRootPart4 = v128.HumanoidRootPart
                local _Humanoid3 = v128.Humanoid
                local _Magnitude2 = (_HumanoidRootPart4.Position - _Character2.Position).Magnitude

                if _Humanoid3.Health > 0 and _Magnitude2 < _huge2 then
                    if _Magnitude2 <= u29 then
                        v127 = v128
                        _huge2 = _Magnitude2
                    end
                end
            end
        end

        return v127
    end
end
local function u136(p133)
    if p133 then
        local _Humanoid4 = p133:FindFirstChild('Humanoid')

        if not _Humanoid4 or _Humanoid4.Health > 0 then
            local v135 = _ReplicatedStorage:FindFirstChild('Shared') and _ReplicatedStorage.Shared:FindFirstChild('Remotes')

            if v135 then
                v135 = _ReplicatedStorage.Shared.Remotes:FindFirstChild('RequestStartDrag')
            end
            if v135 then
                v135:FireServer(p133)
                task.wait(0.5)

                if _Humanoid4 and _Humanoid4.Health > 0 then
                    p133:BreakJoints()
                end
            end
        end
    else
        return
    end
end
local function u138()
    while u28 do
        local v137 = u132()

        if v137 then
            u136(v137)
        end

        task.wait(0.2)
    end
end

local u139 = 0
local u140 = 0.4

_RunService.Heartbeat:Connect(function(p141)
    u139 = u139 + p141

    if u140 <= u139 then
        u43()

        u139 = 0
    end

    local v142 = u19 and u66()

    if v142 then
        u71((u53(v142)))
    end
    if u23 then
        local v143 = _Players
        local v144, v145, v146 = pairs(v143:GetPlayers())

        while true do
            local v147

            v146, v147 = v144(v145, v146)

            if v146 == nil then
                break
            end
            if v147 ~= _LocalPlayer and v147.Character and not v147.Character:FindFirstChild('ESPFrame') then
                u102(v147)
            end
        end
    end
    if u24 then
        local v148, v149, v150 = pairs(workspace:GetDescendants())

        while true do
            local v151

            v150, v151 = v148(v149, v150)

            if v150 == nil then
                break
            end
            if v151:IsA('Model') and v151:FindFirstChild('Humanoid') and not (_Players:GetPlayerFromCharacter(v151) or v151:FindFirstChild('ESPFrame')) then
                u109(v151)
            end
        end
    end
end)
_RunService.Stepped:Connect(function()
    if u26 then
        u121()
    end
end)
_UserInputService.InputBegan:Connect(function(p152)
    if p152.UserInputType == _MouseButton2 then
        u19 = true
    end
end)
_UserInputService.InputEnded:Connect(function(p153)
    if p153.UserInputType == _MouseButton2 then
        u19 = false
    end
end)
_Aimbot:CreateToggle({
    Name = 'Enable Aimbot',
    CurrentValue = false,
    Callback = function(p154)
        u19 = p154
        _Circle.Visible = p154

        u1:Notify({
            Title = 'Aimbot',
            Content = p154 and 'Aimbot enabled' or 'Aimbot disabled',
            Duration = 2,
        })
    end,
})
_Aimbot:CreateSlider({
    Name = 'FOV Radius',
    Range = {50, 500},
    Increment = 10,
    CurrentValue = 100,
    Callback = function(p155)
        u18 = p155

        u30()
    end,
})
u30()

local u157 = _Items:CreateDropdown({
    Name = 'Choose Item',
    Options = u116(),
    CurrentOption = 'Select an item',
    Callback = function(p156)
        selectedItem = p156
    end,
})

_Items:CreateButton({
    Name = 'Refresh Items',
    Callback = function()
        local v158 = u116()

        u157:Refresh(v158, 'Select an item')
        u1:Notify({
            Title = 'Items Refreshed',
            Content = 'Dropdown updated with ' .. #v158 .. ' items',
            Duration = 3,
        })
    end,
})
_Items:CreateButton({
    Name = 'Collect Selected',
    Callback = function()
        if selectedItem == 'Select an item' then
            u1:Notify({
                Title = 'Error',
                Content = 'Please select an item first!',
                Duration = 3,
            })

            return
        end

        local _RuntimeItems3 = workspace:FindFirstChild('RuntimeItems')

        if not _RuntimeItems3 then
            return
        end

        local v160, v161, v162 = ipairs(_RuntimeItems3:GetDescendants())
        local v163 = nil

        while true do
            local v164

            v162, v164 = v160(v161, v162)

            if v162 == nil then
                v164 = v163

                break
            end
            if v164:IsA('Model') and v164.Name == selectedItem then
                break
            end
        end

        if v164 and v164.PrimaryPart then
            v164:SetPrimaryPartCFrame((_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame + Vector3.new(0, 1, 0))
            u1:Notify({
                Title = 'Success',
                Content = selectedItem .. ' collected!',
                Duration = 3,
            })
        end
    end,
})
_Items:CreateButton({
    Name = 'Collect All Items',
    Callback = function()
        local _RuntimeItems4 = workspace:FindFirstChild('RuntimeItems')

        if _RuntimeItems4 then
            local _HumanoidRootPart5 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
            local v167, v168, v169 = ipairs(_RuntimeItems4:GetDescendants())

            while true do
                local v170

                v169, v170 = v167(v168, v169)

                if v169 == nil then
                    break
                end
                if v170:IsA('Model') and v170.PrimaryPart then
                    local v171 = _HumanoidRootPart5.CFrame.LookVector * 5

                    v170:SetPrimaryPartCFrame(_HumanoidRootPart5.CFrame + v171)
                end
            end

            u1:Notify({
                Title = 'Success',
                Content = 'All items collected!',
                Duration = 3,
            })
        end
    end,
})
_ESP:CreateToggle({
    Name = 'ESP Items and Mobs',
    CurrentValue = false,
    Callback = function(p172)
        u22 = p172

        if p172 then
            u93()
            spawn(function()
                while u22 do
                    u93()
                    wait(1)
                end
            end)
        else
            u82()
        end

        u1:Notify({
            Title = 'ESP',
            Content = p172 and 'Items and Mobs ESP enabled' or 'Items and Mobs ESP disabled',
            Duration = 2,
        })
    end,
})
_ESP:CreateToggle({
    Name = 'ESP Players',
    CurrentValue = false,
    Callback = function(p173)
        u23 = p173
    end,
})
_ESP:CreateToggle({
    Name = 'ESP Zombies',
    CurrentValue = false,
    Callback = function(p174)
        u24 = p174
    end,
})
_Miscellaneous:CreateToggle({
    Name = 'Infinite Jump',
    CurrentValue = false,
    Callback = function(p175)
        u27 = p175

        if p175 then
            _UserInputService.JumpRequest:Connect(function()
                if _LocalPlayer.Character then
                    _LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
                end
            end)
        end
    end,
})
_Miscellaneous:CreateToggle({
    Name = 'NoClip',
    CurrentValue = false,
    Callback = function(p176)
        u26 = p176
    end,
})
_Miscellaneous:CreateToggle({
    Name = 'Kill Aura',
    CurrentValue = false,
    Callback = function(p177)
        u28 = p177

        u1:Notify({
            Title = 'Kill Aura',
            Content = p177 and 'Kill Aura enabled' or 'Kill Aura disabled',
            Duration = 2,
        })

        if p177 then
            spawn(u138)
        end
    end,
})
_Miscellaneous:CreateSlider({
    Name = 'Kill Aura Range',
    Range = {5, 50},
    Increment = 1,
    CurrentValue = 15,
    Callback = function(p178)
        u29 = p178
    end,
})

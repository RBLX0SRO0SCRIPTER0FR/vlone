
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/SixZensED/Backups/refs/heads/main/Xelora%20Lib%202.lua'))():CreateWindow({
    Title = '99 Nights In The Forest - Script by alrect',
    Icon = 'zap',
})
local v2 = v1:CreateTab({
    Title = 'Info',
})
local v3 = v1:CreateTab({
    Title = 'Player',
})
local v4 = v1:CreateTab({
    Title = 'ESP',
})
local v5 = v1:CreateTab({
    Title = 'Game',
})
local v6 = v1:CreateTab({
    Title = 'Bring Item',
})
local v7 = v1:CreateTab({
    Title = 'Discord',
})
local v8 = v1:CreateTab({
    Title = 'Settings',
})
local v9 = v2:CreateSection({
    Title = 'Script Info',
    Side = 'l',
})
local v10 = v3:CreateSection({
    Title = 'Player Mods',
    Side = 'l',
})
local v11 = v4:CreateSection({
    Title = 'ESP Features',
    Side = 'l',
})
local v12 = v5:CreateSection({
    Title = 'Game Mods',
    Side = 'l',
})
local v13 = v6:CreateSection({
    Title = 'Item Tools',
    Side = 'l',
})
local v14 = v7:CreateSection({
    Title = 'Join Discord',
    Side = 'l',
})
local v15 = v8:CreateSection({
    Title = 'Script Settings',
    Side = 'l',
})

v9:CreateLabel({
    Title = 'About Script',
})
v9:CreateLabel({
    Title = 'WindUI Script GUI\nGame: 99 Nights In The Forest\nAuthor: alipX',
})
print('Script berhasil dijalankan!')

local _LocalPlayer = game:GetService('Players').LocalPlayer
local _UserInputService = game:GetService('UserInputService')
local u18 = false
local u19 = false
local u20 = false
local u21 = 1
local u22 = 16
local u23 = false
local u24 = _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChildOfClass('Humanoid') and (_LocalPlayer.Character.Humanoid.WalkSpeed or 16) or 16
local u25 = false
local u26 = false

v10:CreateToggle({
    Title = 'Noclip',
    value = false,
    callback = function(p27)
        u18 = p27

        task.spawn(function()
            while u18 do
                if _LocalPlayer.Character then
                    local v28, v29, v30 = pairs(_LocalPlayer.Character:GetDescendants())

                    while true do
                        local v31

                        v30, v31 = v28(v29, v30)

                        if v30 == nil then
                            break
                        end
                        if v31:IsA('BasePart') then
                            v31.CanCollide = false
                        end
                    end
                end

                task.wait(0.1)
            end
        end)
    end,
})
v10:CreateSlider({
    Title = 'WalkSpeed',
    min = 0,
    max = 500,
    value = 16,
    callback = function(p32)
        u22 = p32
    end,
})
v10:CreateToggle({
    Title = 'Apply WalkSpeed',
    value = false,
    callback = function(p33)
        u23 = p33

        task.spawn(function()
            while u23 do
                if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
                    _LocalPlayer.Character.Humanoid.WalkSpeed = u22
                end

                task.wait(0.1)
            end

            if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
                _LocalPlayer.Character.Humanoid.WalkSpeed = u24
            end
        end)
    end,
})
v10:CreateToggle({
    Title = 'Infinite Jump',
    value = false,
    callback = function(p34)
        u19 = p34
    end,
})
_UserInputService.JumpRequest:Connect(function()
    if u19 and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
        _LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
    end
end)
v10:CreateSlider({
    Title = 'Fly Speed (1-10)',
    min = 1,
    max = 10,
    value = 1,
    callback = function(p35)
        u21 = p35
    end,
})
v10:CreateToggle({
    Title = 'Fly (Press F)',
    value = false,
    callback = function(p36)
        u20 = p36

        if u20 then
            print('Tekan F untuk arah terbang.')
        end
    end,
})
_UserInputService.InputBegan:Connect(function(p37, p38)
    if not p38 then
        if p37.KeyCode == Enum.KeyCode.F and u20 then
            local _HumanoidRootPart = _LocalPlayer.Character:WaitForChild('HumanoidRootPart')
            local _BodyGyro = Instance.new('BodyGyro', _HumanoidRootPart)
            local _BodyVelocity = Instance.new('BodyVelocity', _HumanoidRootPart)

            _BodyGyro.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
            _BodyVelocity.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)

            while u20 do
                _BodyGyro.CFrame = workspace.CurrentCamera.CFrame
                _BodyVelocity.Velocity = workspace.CurrentCamera.CFrame.LookVector * (u21 * 50)

                task.wait()
            end

            _BodyGyro:Destroy()
            _BodyVelocity:Destroy()
        end
    end
end)
v10:CreateToggle({
    Title = 'Instant Prompt',
    value = false,
    callback = function(p42)
        u25 = p42

        task.spawn(function()
            while u25 do
                local v43, v44, v45 = pairs(workspace:GetDescendants())

                while true do
                    local v46

                    v45, v46 = v43(v44, v45)

                    if v45 == nil then
                        break
                    end
                    if v46:IsA('ProximityPrompt') then
                        v46.HoldDuration = 0
                    end
                end

                task.wait(1)
            end
        end)
    end,
})
v10:CreateToggle({
    Title = 'No Fog',
    value = false,
    callback = function(p47)
        u26 = p47

        task.spawn(function()
            while u26 do
                if workspace:FindFirstChild('Map') and workspace.Map:FindFirstChild('Boundaries') then
                    local v48, v49, v50 = pairs(workspace.Map.Boundaries:GetChildren())

                    while true do
                        local v51

                        v50, v51 = v48(v49, v50)

                        if v50 == nil then
                            break
                        end
                        if v51:IsA('Part') then
                            v51:Destroy()
                        end
                    end
                end

                task.wait(2)
            end
        end)
    end,
})
v10:CreateButton({
    Title = 'Teleport to Campfire',
    callback = function()
        if workspace:FindFirstChild('Map') and workspace.Map:FindFirstChild('Campground') then
            local _HumanoidRootPart2 = _LocalPlayer.Character:WaitForChild('HumanoidRootPart')
            local _MainFire = workspace.Map.Campground:FindFirstChild('MainFire')

            if _MainFire and _MainFire.PrimaryPart then
                _HumanoidRootPart2.CFrame = _MainFire.PrimaryPart.CFrame
            else
                print('Campfire tidak ditemukan.')
            end
        end
    end,
})

local u54 = false
local u55 = false
local u56 = false
local u57 = false
local u58 = false

local function u69(p59, p60, p61, p62, p63)
    if p59 and not p59:FindFirstChild('ESP_Highlight') then
        local _Highlight = Instance.new('Highlight')

        _Highlight.Name = 'ESP_Highlight'
        _Highlight.Adornee = p59
        _Highlight.FillColor = p60
        _Highlight.FillTransparency = 1
        _Highlight.OutlineColor = p60
        _Highlight.OutlineTransparency = 0
        _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        _Highlight.Parent = p59

        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Name = 'ESP'
        _BillboardGui.Size = UDim2.new(0, 100, 0, 25)
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.StudsOffset = Vector3.new(0, p63 or 3, 0)
        _BillboardGui.Adornee = p62
        _BillboardGui.Parent = p62

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Text = p61
        _TextLabel.TextColor3 = p60
        _TextLabel.TextScaled = true
        _TextLabel.Parent = _BillboardGui

        task.spawn(function()
            local _CurrentCamera = workspace.CurrentCamera

            while _BillboardGui and (_BillboardGui.Parent and _Highlight.Parent) do
                if u58 and p62:IsA('BasePart') then
                    local _Magnitude = (_CurrentCamera.CFrame.Position - p62.Position).Magnitude

                    _TextLabel.Text = p61 .. ' (' .. math.floor(_Magnitude) .. 'm)'
                else
                    _TextLabel.Text = p61
                end

                task.wait(0.2)
            end
        end)
    end
end
local function u75(p70)
    if p70:FindFirstChild('ESP_Highlight') then
        p70.ESP_Highlight:Destroy()
    end

    local v71, v72, v73 = pairs(p70:GetDescendants())

    while true do
        local v74

        v73, v74 = v71(v72, v73)

        if v73 == nil then
            break
        end
        if v74:IsA('BillboardGui') and v74.Name == 'ESP' then
            v74:Destroy()
        end
    end
end

v11:CreateToggle({
    Title = 'Items ESP',
    value = false,
    callback = function(p76)
        u54 = p76

        task.spawn(function()
            while u54 do
                local v77, v78, v79 = pairs(workspace.Items:GetChildren())

                while true do
                    local v80

                    v79, v80 = v77(v78, v79)

                    if v79 == nil then
                        break
                    end
                    if v80:IsA('Model') and (v80.PrimaryPart and not v80:FindFirstChild('ESP_Highlight')) then
                        u69(v80, Color3.fromRGB(255, 255, 0), v80.Name, v80.PrimaryPart)
                    end
                end

                task.wait(0.5)
            end

            local v81, v82, v83 = pairs(workspace.Items:GetChildren())

            while true do
                local v84

                v83, v84 = v81(v82, v83)

                if v83 == nil then
                    break
                end

                u75(v84)
            end
        end)
    end,
})
v11:CreateToggle({
    Title = 'Enemy ESP',
    value = false,
    callback = function(p85)
        u55 = p85

        task.spawn(function()
            while u55 do
                local v86, v87, v88 = pairs(workspace.Characters:GetChildren())

                while true do
                    local v89

                    v88, v89 = v86(v87, v88)

                    if v88 == nil then
                        break
                    end
                    if v89:IsA('Model') and (v89.PrimaryPart and v89.Name ~= 'Pelt Trader') and not (v89.Name:match('Lost Child') or v89:FindFirstChild('ESP_Highlight')) then
                        u69(v89, Color3.fromRGB(255, 0, 0), v89.Name, v89.PrimaryPart)
                    end
                end

                task.wait(0.5)
            end

            local v90, v91, v92 = pairs(workspace.Characters:GetChildren())

            while true do
                local v93

                v92, v93 = v90(v91, v92)

                if v92 == nil then
                    break
                end

                u75(v93)
            end
        end)
    end,
})
v11:CreateToggle({
    Title = 'Children ESP',
    value = false,
    callback = function(p94)
        u56 = p94

        task.spawn(function()
            while u56 do
                local v95, v96, v97 = pairs(workspace.Characters:GetChildren())

                while true do
                    local v98

                    v97, v98 = v95(v96, v97)

                    if v97 == nil then
                        break
                    end
                    if v98:IsA('Model') and v98.PrimaryPart and (v98.Name:match('Lost Child') and not v98:FindFirstChild('ESP_Highlight')) then
                        u69(v98, Color3.fromRGB(0, 255, 0), v98.Name, v98.PrimaryPart)
                    end
                end

                task.wait(0.5)
            end

            local v99, v100, v101 = pairs(workspace.Characters:GetChildren())

            while true do
                local v102

                v101, v102 = v99(v100, v101)

                if v101 == nil then
                    break
                end

                u75(v102)
            end
        end)
    end,
})
v11:CreateToggle({
    Title = 'Pelt Trader ESP',
    value = false,
    callback = function(p103)
        u57 = p103

        task.spawn(function()
            while u57 do
                local v104, v105, v106 = pairs(workspace.Characters:GetChildren())

                while true do
                    local v107

                    v106, v107 = v104(v105, v106)

                    if v106 == nil then
                        break
                    end
                    if v107:IsA('Model') and (v107.PrimaryPart and (v107.Name == 'Pelt Trader' and not v107:FindFirstChild('ESP_Highlight'))) then
                        u69(v107, Color3.fromRGB(0, 255, 255), v107.Name, v107.PrimaryPart)
                    end
                end

                task.wait(0.5)
            end

            local v108, v109, v110 = pairs(workspace.Characters:GetChildren())

            while true do
                local v111

                v110, v111 = v108(v109, v110)

                if v110 == nil then
                    break
                end
                if v111.Name == 'Pelt Trader' then
                    u75(v111)
                end
            end
        end)
    end,
})
v11:CreateToggle({
    Title = 'Show Distance',
    value = false,
    callback = function(p112)
        u58 = p112
    end,
})

local u113 = false
local u114 = false
local u115 = false
local u116 = false

v12:CreateToggle({
    Title = 'Godmode',
    value = false,
    callback = function(p117)
        u113 = p117

        task.spawn(function()
            while u113 do
                if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
                    _LocalPlayer.Character.Humanoid.Health = _LocalPlayer.Character.Humanoid.MaxHealth
                end

                task.wait(1)
            end
        end)
    end,
})
v12:CreateToggle({
    Title = 'Kill Aura',
    value = false,
    callback = function(p118)
        u114 = p118

        task.spawn(function()
            while u114 do
                if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                    local _HumanoidRootPart3 = _LocalPlayer.Character.HumanoidRootPart
                    local v120, v121, v122 = pairs(workspace.Characters:GetChildren())

                    while true do
                        local v123

                        v122, v123 = v120(v121, v122)

                        if v122 == nil then
                            break
                        end
                        if v123:IsA('Model') and (v123:FindFirstChild('Humanoid') and (v123:FindFirstChild('HumanoidRootPart') and (_HumanoidRootPart3.Position - v123.HumanoidRootPart.Position).Magnitude < 15)) then
                            v123.Humanoid.Health = 0
                        end
                    end
                end

                task.wait(0.3)
            end
        end)
    end,
})
v12:CreateToggle({
    Title = 'Auto Collect Items',
    value = false,
    callback = function(p124)
        u115 = p124

        task.spawn(function()
            while u115 do
                local v125, v126, v127 = pairs(workspace.Items:GetChildren())

                while true do
                    local v128

                    v127, v128 = v125(v126, v127)

                    if v127 == nil then
                        break
                    end
                    if v128:IsA('Model') and (v128.PrimaryPart and _LocalPlayer.Character) and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                        _LocalPlayer.Character.HumanoidRootPart.CFrame = v128.PrimaryPart.CFrame + Vector3.new(0, 3, 0)

                        task.wait(0.2)
                    end
                end

                task.wait(1)
            end
        end)
    end,
})
v12:CreateToggle({
    Title = 'Auto Farm Enemies',
    value = false,
    callback = function(p129)
        u116 = p129

        task.spawn(function()
            while u116 do
                local v130, v131, v132 = pairs(workspace.Characters:GetChildren())

                while true do
                    local v133

                    v132, v133 = v130(v131, v132)

                    if v132 == nil then
                        break
                    end
                    if v133:IsA('Model') and (v133:FindFirstChild('Humanoid') and (v133:FindFirstChild('HumanoidRootPart') and v133.Humanoid.Health > 0)) then
                        _LocalPlayer.Character:WaitForChild('HumanoidRootPart').CFrame = v133.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
                        v133.Humanoid.Health = 0

                        task.wait(0.5)
                    end
                end

                task.wait(1)
            end
        end)
    end,
})
v13:CreateButton({
    Title = 'Bring All Pelts',
    callback = function()
        local v134, v135, v136 = pairs(workspace.Items:GetChildren())

        while true do
            local v137

            v136, v137 = v134(v135, v136)

            if v136 == nil then
                break
            end
            if v137:IsA('Model') and (v137.Name:lower():match('pelt') and v137.PrimaryPart) then
                v137:SetPrimaryPartCFrame(_LocalPlayer.Character:WaitForChild('HumanoidRootPart').CFrame + Vector3.new(0, 5, 0))
            end
        end

        print('All Pelts dibawa ke kamu!')
    end,
})
v13:CreateButton({
    Title = 'Bring All Children',
    callback = function()
        local v138, v139, v140 = pairs(workspace.Characters:GetChildren())

        while true do
            local v141

            v140, v141 = v138(v139, v140)

            if v140 == nil then
                break
            end
            if v141:IsA('Model') and (v141.Name:match('Lost Child') and v141.PrimaryPart) then
                v141:SetPrimaryPartCFrame(_LocalPlayer.Character:WaitForChild('HumanoidRootPart').CFrame + Vector3.new(0, 5, 0))
            end
        end

        print('Semua Lost Child dibawa ke kamu!')
    end,
})

local u142 = ''

v13:CreateTextBox({
    Title = 'Item Name',
    value = '',
    placeholder = 'Masukkan nama item',
    callback = function(p143)
        u142 = p143
    end,
})
v13:CreateButton({
    Title = 'Bring Item by Name',
    callback = function()
        if u142 ~= '' then
            local v144, v145, v146 = pairs(workspace.Items:GetChildren())
            local v147 = false

            while true do
                local v148

                v146, v148 = v144(v145, v146)

                if v146 == nil then
                    break
                end
                if v148:IsA('Model') and (v148.Name:lower():match(u142:lower()) and v148.PrimaryPart) then
                    v148:SetPrimaryPartCFrame(_LocalPlayer.Character:WaitForChild('HumanoidRootPart').CFrame + Vector3.new(0, 5, 0))

                    v147 = true
                end
            end

            print(v147 and 'Item ' .. u142 .. ' berhasil dibawa!' or 'Item ' .. u142 .. ' tidak ditemukan.')
        else
            print('Isi dulu nama itemnya!')
        end
    end,
})
v14:CreateLabel({
    Title = 'Join WhatsApp',
})
v14:CreateLabel({
    Title = 'Gabung ke channel buat update script & support!',
})
v14:CreateButton({
    Title = 'Copy channel WhatsApp Link',
    callback = function()
        setclipboard('https://whatsapp.com/channel/0029Vb6UTIy5PO13c979il2N')
        print('Link channel WhatsApp berhasil dicopy!')
    end,
})
v15:CreateLabel({
    Title = 'Script Settings',
})
v15:CreateLabel({
    Title = 'Atur tema & transparansi sesuai selera.',
})
v15:CreateDropdown({
    Title = 'Select Theme',
    value = 'Dark',
    list = {
        'Dark',
        'Light',
    },
    multi = false,
    callback = function(p149)
        print('Theme diganti ke ' .. p149)
    end,
})
v15:CreateSlider({
    Title = 'Window Transparency',
    min = 0,
    max = 1,
    value = 0.2,
    callback = function(p150)
        print('Transparency set to ' .. p150)
    end,
})

local u151 = true

v15:CreateToggle({
    Title = 'Enable Dark Mode',
    value = true,
    callback = function(p152)
        if u151 then
            print(p152 and 'Dark' or 'Light')
        end
    end,
})
v15:CreateButton({
    Title = 'Save Config',
    callback = function()
        print('Config berhasil disave (contoh aja)')
    end,
})
v15:CreateButton({
    Title = 'Load Config',
    callback = function()
        print('Config berhasil diload (contoh aja)')
    end,
})

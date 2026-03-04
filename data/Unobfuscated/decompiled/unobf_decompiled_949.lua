
local u1 = loadstring(game:HttpGet('https://cdn.keyguardian.org/library/v1.0.0.lua'))()
local u2 = '5c697649f8964363905bf0dee30cafe0'
local v3 = {
    publicToken = '62f3bdce39a74a11aca5ad20ffb0d27e',
    privateToken = 'c8b9357bd63c4c7e841c3aecf8e35e47',
    trueData = u2,
    falseData = '2f84115039694c5ebd2cafb329bcdee4',
}

u1.Set(v3)

local v4 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local u5 = ''
local v6 = v4:CreateWindow({
    Title = 'Key System',
    SubTitle = 'universal',
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 340),
    Acrylic = false,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v7 = {
    KeySys = v6:AddTab({
        Title = 'Key System',
        Icon = 'key',
    }),
}

v7.KeySys:AddInput('Input', {
    Title = 'Enter Key',
    Description = 'Enter Key Here',
    Default = '',
    Placeholder = 'Enter key\u{2026}',
    Numeric = false,
    Finished = false,
    Callback = function(p8)
        u5 = p8
    end,
})
v7.KeySys:AddButton({
    Title = 'Check Key',
    Description = 'Enter Key before pressing this button',
    Callback = function()
        if u1.validateDefaultKey(u5) ~= u2 then
            print('Key is invalid')
        else
            print('Key is valid')

            local _Players = game:GetService('Players')
            local _Workspace = game:GetService('Workspace')
            local _TweenService = game:GetService('TweenService')
            local _ReplicatedStorage = game:GetService('ReplicatedStorage')
            local _CoreGui = game:GetService('CoreGui')
            local _ScreenGui = Instance.new('ScreenGui')

            _ScreenGui.Name = 'AutoFarmGUI'
            _ScreenGui.ResetOnSpawn = false

            pcall(function()
                _CoreGui:FindFirstChild('AutoFarmGUI'):Destroy()
            end)

            if syn and syn.protect_gui then
                syn.protect_gui(_ScreenGui)

                _ScreenGui.Parent = _CoreGui
            elseif gethui then
                _ScreenGui.Parent = gethui()
            else
                _ScreenGui.Parent = _CoreGui
            end

            local _Frame = Instance.new('Frame')
            local _UICorner = Instance.new('UICorner')
            local _TextLabel = Instance.new('TextLabel')
            local _UICorner2 = Instance.new('UICorner')
            local _TextButton = Instance.new('TextButton')
            local _UICorner3 = Instance.new('UICorner')
            local _TextButton2 = Instance.new('TextButton')
            local _UICorner4 = Instance.new('UICorner')
            local _LocalPlayer = _Players.LocalPlayer
            local _leaderstats = _LocalPlayer:FindFirstChild('leaderstats')

            if _leaderstats then
                _leaderstats = _leaderstats:FindFirstChild('Size')
            end

            local u25 = false
            local u26 = false
            local u27 = {
                '25',
                '17',
                '10',
                '1192',
                '21',
                '23',
                '4',
                '1169',
                '18',
                '14',
                '8',
                '1626',
                '22',
                '1',
                '5',
                '674',
                '3',
                '13',
                '1565',
                '35',
                '1484',
            }

            _Frame.Name = 'MainFrame'
            _Frame.Parent = _ScreenGui
            _Frame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
            _Frame.BorderSizePixel = 0
            _Frame.Position = UDim2.new(0.85, 0, 0.05, 0)
            _Frame.Size = UDim2.new(0, 140, 0, 110)
            _Frame.Active = true
            _Frame.Draggable = true
            _UICorner.Parent = _Frame
            _UICorner.CornerRadius = UDim.new(0, 8)
            _TextLabel.Name = 'Title'
            _TextLabel.Parent = _Frame
            _TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            _TextLabel.BorderSizePixel = 0
            _TextLabel.Size = UDim2.new(1, 0, 0, 25)
            _TextLabel.Font = Enum.Font.GothamBold
            _TextLabel.Text = 'Auto Farm'
            _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel.TextSize = 14
            _UICorner2.Parent = _TextLabel
            _UICorner2.CornerRadius = UDim.new(0, 8)
            _TextButton.Name = 'EaterButton'
            _TextButton.Parent = _Frame
            _TextButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
            _TextButton.Position = UDim2.new(0.1, 0, 0.3, 0)
            _TextButton.Size = UDim2.new(0.8, 0, 0, 30)
            _TextButton.Font = Enum.Font.GothamSemibold
            _TextButton.Text = 'Auto Eat'
            _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton.TextSize = 14
            _UICorner3.Parent = _TextButton
            _UICorner3.CornerRadius = UDim.new(0, 6)
            _TextButton2.Name = 'QuestButton'
            _TextButton2.Parent = _Frame
            _TextButton2.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
            _TextButton2.Position = UDim2.new(0.1, 0, 0.65, 0)
            _TextButton2.Size = UDim2.new(0.8, 0, 0, 30)
            _TextButton2.Font = Enum.Font.GothamSemibold
            _TextButton2.Text = 'Auto Quest'
            _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton2.TextSize = 14
            _UICorner4.Parent = _TextButton2
            _UICorner4.CornerRadius = UDim.new(0, 6)

            local function u38()
                local v28, v29, v30 = pairs({
                    'PlayTime',
                    'Kill',
                    'TotalSize',
                    'BestSize',
                    'Crates',
                })
                local v31 = {
                    'Daily',
                    'Weekly',
                }

                while true do
                    local v32

                    v30, v32 = v28(v29, v30)

                    if v30 == nil then
                        break
                    end

                    local v33, v34, v35 = pairs(v31)

                    while true do
                        local v36

                        v35, v36 = v33(v34, v35)

                        if v35 == nil then
                            break
                        end

                        for v37 = 1, 3 do
                            _ReplicatedStorage.Signal.Quest:InvokeServer('Claim', v36, v32 .. '-' .. v37)
                        end
                    end
                end
            end
            local function u44(p39)
                local _HitPart = p39:FindFirstChild('HitPart')

                if _HitPart and _HitPart:FindFirstChild('Attachment') and _HitPart.Attachment:FindFirstChild('SizeText') then
                    local _Size = _HitPart.Attachment.SizeText:FindFirstChild('Size')

                    if _Size and _Size:IsA('TextLabel') then
                        return tonumber(_Size.Text)
                    end
                end

                local _Attachment = p39:FindFirstChild('Attachment')

                if _Attachment and _Attachment:FindFirstChild('SizeText') then
                    local _Size2 = _Attachment.SizeText:FindFirstChild('Size')

                    if _Size2 and _Size2:IsA('TextLabel') then
                        return tonumber(_Size2.Text)
                    end
                end

                return nil
            end
            local function u53()
                local _Eatable = _Workspace:FindFirstChild('Eatable')

                if not _Eatable then
                    return nil
                end

                local v46, v47, v48 = pairs(_Eatable:GetChildren())
                local v49 = 0
                local v50 = nil

                while true do
                    local v51

                    v48, v51 = v46(v47, v48)

                    if v48 == nil then
                        break
                    end

                    local v52 = u44(v51)

                    if v52 and (_leaderstats and (v52 <= _leaderstats.Value and v49 < v52)) then
                        if not table.find(u27, v51.Name) then
                            v50 = v51
                            v49 = v52
                        end
                    end
                end

                return v50
            end
            local function u61()
                local _Eatable2 = _Workspace:FindFirstChild('Eatable')

                if _Eatable2 then
                    local v55, v56, v57 = pairs(_Eatable2:GetChildren())
                    local v58 = {}

                    while true do
                        local v59

                        v57, v59 = v55(v56, v57)

                        if v57 == nil then
                            break
                        end

                        local v60 = u44(v59)

                        if v60 and (_leaderstats and (v60 <= _leaderstats.Value and not table.find(u27, v59.Name))) then
                            table.insert(v58, v59)
                        end
                    end

                    if #v58 <= 0 then
                        return nil
                    else
                        return v58[math.random(1, #v58)]
                    end
                else
                    return nil
                end
            end
            local function u64()
                if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                    local v62 = u53() or u61()

                    if v62 then
                        local _HitPart2 = v62:FindFirstChild('HitPart')

                        if _HitPart2 then
                            _LocalPlayer.Character:SetPrimaryPartCFrame(_HitPart2.CFrame)
                        else
                            _LocalPlayer.Character:SetPrimaryPartCFrame(v62.CFrame)
                        end
                    end
                end
            end
            local function u68(p65, p66)
                local v67 = p66 and Color3.fromRGB(85, 255, 85) or Color3.fromRGB(255, 85, 85)

                _TweenService:Create(p65, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = v67}):Play()
            end

            _TextButton.MouseButton1Click:Connect(function()
                u25 = not u25

                u68(_TextButton, u25)
            end)
            _TextButton2.MouseButton1Click:Connect(function()
                u26 = not u26

                u68(_TextButton2, u26)
            end)
            spawn(function()
                while true do
                    if u25 then
                        pcall(u64)
                    end

                    wait(0.01)
                end
            end)
            spawn(function()
                while true do
                    if u26 then
                        pcall(u38)
                    end

                    wait(0.2)
                end
            end)
        end
    end,
})
v7.KeySys:AddButton({
    Title = 'Get Key',
    Description = 'Get Key here',
    Callback = function()
        setclipboard(u1.getLink())
    end,
})
v6:SelectTab(1)

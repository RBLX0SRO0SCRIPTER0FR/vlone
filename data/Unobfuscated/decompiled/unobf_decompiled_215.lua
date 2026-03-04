
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextButton = Instance.new('TextButton')
local _Frame2 = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextButton2 = Instance.new('TextButton')
local _TextLabel2 = Instance.new('TextLabel')

_ScreenGui.ResetOnSpawn = false
_ScreenGui.DisplayOrder = 999
_ScreenGui.Name = 'keySystem'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Parent = _ScreenGui
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.5, 0, 0.400000006, 0)
_Frame.Size = UDim2.new(0.300000012, 0, 0.600000024, 0)
_TextButton.Name = 'onClick'
_TextButton.Parent = _Frame
_TextButton.AnchorPoint = Vector2.new(1, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 4)
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(1, 0, 0, 0)
_TextButton.Size = UDim2.new(0.150000006, 0, 0.0599999987, 0)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'X'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
_TextButton.TextSize = 14
_TextButton.TextWrapped = true
_Frame2.Name = 'system'
_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame2.BorderColor3 = Color3.fromRGB(95, 95, 95)
_Frame2.BorderSizePixel = 0
_Frame2.Position = UDim2.new(0, 0, 0.0599999987, 0)
_Frame2.Size = UDim2.new(1, 0, 0.949999988, 0)
_TextLabel.Name = 'title'
_TextLabel.Parent = _Frame2
_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.BorderColor3 = Color3.fromRGB(75, 75, 75)
_TextLabel.Position = UDim2.new(0.5, 0, 0.100000001, 0)
_TextLabel.Size = UDim2.new(1, 0, 0.100000001, 0)
_TextLabel.Font = Enum.Font.SourceSans
_TextLabel.Text = 'paid script by Dev Complete Studios.'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextScaled = true
_TextLabel.TextSize = 14
_TextLabel.TextWrapped = true
_TextButton2.Name = 'show'
_TextButton2.Parent = _Frame2
_TextButton2.AnchorPoint = Vector2.new(0.5, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.5, 0, 0.5, 0)
_TextButton2.Size = UDim2.new(1, 0, 0.100000001, 0)
_TextButton2.Font = Enum.Font.SourceSans
_TextButton2.Text = 'Buyer: false'
_TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.TextScaled = true
_TextButton2.TextSize = 14
_TextButton2.TextWrapped = true
_TextLabel2.Parent = _Frame2
_TextLabel2.AnchorPoint = Vector2.new(0.5, 0)
_TextLabel2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.BorderColor3 = Color3.fromRGB(4, 255, 0)
_TextLabel2.BorderSizePixel = 2
_TextLabel2.Position = UDim2.new(0.5, 0, 0.200000003, 0)
_TextLabel2.Size = UDim2.new(1, 0, 0.100000001, 0)
_TextLabel2.Font = Enum.Font.SourceSans
_TextLabel2.Text = 'Discord: yael_55'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextScaled = true
_TextLabel2.TextSize = 14
_TextLabel2.TextWrapped = true

local function v10()
    local _Parent = Instance.new('LocalScript', _TextButton).Parent
    local _Parent2 = _Parent.Parent.Parent

    _Parent.MouseButton1Click:Connect(function()
        _Parent2:Destroy()
    end)
end

coroutine.wrap(v10)()

local function v160()
    local _LocalScript = Instance.new('LocalScript', _ScreenGui)

    loadstring(game:HttpGet('https://raw.githubusercontent.com/Heisen-Dev/whitelist-dbu/refs/heads/main/whitelist.lua'))()
    _LocalScript.Parent:Destroy();
    (function()
        local _ScreenGui2 = Instance.new('ScreenGui')
        local _Frame3 = Instance.new('Frame')
        local _TextButton3 = Instance.new('TextButton')
        local _Frame4 = Instance.new('Frame')
        local _ScrollingFrame = Instance.new('ScrollingFrame')
        local _Frame5 = Instance.new('Frame')
        local _TextButton4 = Instance.new('TextButton')
        local _UIListLayout = Instance.new('UIListLayout')
        local _Frame6 = Instance.new('Frame')
        local _ScrollingFrame2 = Instance.new('ScrollingFrame')
        local _UIListLayout2 = Instance.new('UIListLayout')
        local _Frame7 = Instance.new('Frame')
        local _Frame8 = Instance.new('Frame')

        _ScreenGui2.ResetOnSpawn = false
        _ScreenGui2.DisplayOrder = 999
        _ScreenGui2.Name = 'devstudios'
        _ScreenGui2.Parent = game.CoreGui
        _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _Frame3.Name = 'side'
        _Frame3.Parent = _ScreenGui2
        _Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame3.BorderSizePixel = 0
        _Frame3.Position = UDim2.new(0.5, 0, 0.200000003, 0)
        _Frame3.Size = UDim2.new(0.5, 0, 0.0500000007, 0)
        _TextButton3.Name = 'onVisible'
        _TextButton3.Parent = _Frame3
        _TextButton3.AnchorPoint = Vector2.new(1, 0.5)
        _TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton3.BorderSizePixel = 0
        _TextButton3.Position = UDim2.new(1, 0, 0.5, 0)
        _TextButton3.Size = UDim2.new(0.0700000003, 0, 1, 0)
        _TextButton3.Font = Enum.Font.SourceSans
        _TextButton3.Text = ''
        _TextButton3.TextColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton3.TextSize = 14
        _Frame4.Parent = _Frame3
        _Frame4.AnchorPoint = Vector2.new(0.5, 0)
        _Frame4.BackgroundColor3 = Color3.fromRGB(20, 0, 86)
        _Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame4.BorderSizePixel = 0
        _Frame4.Position = UDim2.new(0.5, 0, 1, 0)
        _Frame4.Size = UDim2.new(1, 0, 14, 0)
        _ScrollingFrame.Name = 'sideBar'
        _ScrollingFrame.Parent = _Frame4
        _ScrollingFrame.Active = true
        _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
        _ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ScrollingFrame.BorderSizePixel = 0
        _ScrollingFrame.Size = UDim2.new(1, 0, 0.140000001, 0)
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0.100000001, 0)
        _Frame5.Name = 'autoFarm'
        _Frame5.Parent = _ScrollingFrame
        _Frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame5.BorderSizePixel = 0
        _Frame5.Size = UDim2.new(0.200000003, 0, 0.800000012, 0)
        _TextButton4.Name = 'onClick'
        _TextButton4.Parent = _Frame5
        _TextButton4.AnchorPoint = Vector2.new(0.5, 0.5)
        _TextButton4.BackgroundColor3 = Color3.fromRGB(190, 190, 190)
        _TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton4.BorderSizePixel = 0
        _TextButton4.Position = UDim2.new(0.5, 0, 0.5, 0)
        _TextButton4.Size = UDim2.new(0.949999988, 0, 0.899999976, 0)
        _TextButton4.Font = Enum.Font.SourceSans
        _TextButton4.Text = 'Farm'
        _TextButton4.TextColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton4.TextScaled = true
        _TextButton4.TextSize = 14
        _TextButton4.TextWrapped = true
        _UIListLayout.Name = 'order'
        _UIListLayout.Parent = _ScrollingFrame
        _UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        _UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        _UIListLayout.Padding = UDim.new(0.00999999978, 0)
        _Frame6.Name = 'container'
        _Frame6.Parent = _Frame4
        _Frame6.AnchorPoint = Vector2.new(0.5, 1)
        _Frame6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame6.BorderSizePixel = 0
        _Frame6.Position = UDim2.new(0.5, 0, 1, 0)
        _Frame6.Size = UDim2.new(1, 0, 0.860000014, 0)
        _ScrollingFrame2.Name = 'autoFarm'
        _ScrollingFrame2.Parent = _Frame6
        _ScrollingFrame2.Active = true
        _ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _ScrollingFrame2.BackgroundTransparency = 1
        _ScrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ScrollingFrame2.BorderSizePixel = 0
        _ScrollingFrame2.Size = UDim2.new(1, 0, 1, 0)
        _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 1, 0)
        _UIListLayout2.Name = 'order'
        _UIListLayout2.Parent = _ScrollingFrame2
        _UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
        _UIListLayout2.Padding = UDim.new(0.00999999978, 0)
        _Frame7.Name = 'paddingTop'
        _Frame7.Parent = _ScrollingFrame2
        _Frame7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _Frame7.BackgroundTransparency = 1
        _Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame7.BorderSizePixel = 0
        _Frame7.Size = UDim2.new(1, 0, 0.0199999996, 0)
        _Frame8.Name = 'paddingBottom'
        _Frame8.Parent = _ScrollingFrame2
        _Frame8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _Frame8.BackgroundTransparency = 1
        _Frame8.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame8.BorderSizePixel = 0
        _Frame8.LayoutOrder = 999
        _Frame8.Size = UDim2.new(1, 0, 0.0199999996, 0)

        local u25 = {}
        local _HttpService = game:GetService('HttpService')

        u25.fileName = 'devstudios-com.json'
        u25.farm = isfile(u25.fileName) and _HttpService:JSONDecode(readfile(u25.fileName)) or {
            ['Auto Farm'] = true,
            ['Auto Rebirth'] = false,
            ['Multi Planets'] = false,
            ['Auto Transform'] = false,
            ['Priority Quest Gohan'] = false,
            ['Melee Attacks'] = true,
            ['Save log rebirths'] = true,
            ['Multi Quest'] = false,
            ['Complete missions with more than 1 boss'] = true,
        }

        coroutine.wrap(function()
            local _Parent3 = Instance.new('LocalScript', _TextButton3).Parent
            local _Frame9 = _Parent3.Parent.Frame

            _Parent3.Parent.Draggable = true
            _Parent3.Parent.Active = true

            _Parent3.MouseButton1Click:Connect(function()
                _Frame9.Visible = not _Frame9.Visible
            end)
        end)()
        coroutine.wrap(function()
            local _LocalScript2 = Instance.new('LocalScript', _ScrollingFrame)
            local _UIListLayout3 = Instance.new('UIListLayout')

            _UIListLayout3.Name = 'order'
            _UIListLayout3.Parent = _LocalScript2.Parent
            _UIListLayout3.FillDirection = Enum.FillDirection.Horizontal
            _UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
            _UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
            _UIListLayout3.Padding = UDim.new(0.00999999978, 0)
        end)()
        coroutine.wrap(function()
            local _LocalScript3 = Instance.new('LocalScript', _ScrollingFrame2)
            local _farm = u25.farm
            local u33 = UDim2.new(0.5, 0, 0.5, 0)
            local u34 = UDim2.new(0.95, 0, 0.5, 0)
            local u35 = Color3.new(0.847059, 0.847059, 0.847059)
            local u36 = Color3.new(255, 255, 255)
            local u37 = 0.035
            local _HttpService2 = game:GetService('HttpService')

            local function u40()
                local v39 = _HttpService2

                writefile(u25.fileName, v39:JSONEncode(_farm))
            end
            local function u43(p41, p42)
                if _farm[p41] then
                    p42:TweenPosition(u34, Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, u37)

                    p42.ImageColor3 = u36
                else
                    p42:TweenPosition(u33, Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, u37)

                    p42.ImageColor3 = u35
                end
            end
            local function u49(p44)
                local _Name = p44.Name
                local _Switch = p44.Switch
                local _icon = _Switch.img.icon

                u43(_Name, _icon)
                _Switch.MouseButton1Click:Connect(function()
                    _farm[_Name] = not _farm[_Name]

                    local _, v48 = pcall(u40)

                    if v48 then
                        warn('Save config error: ' .. v48)
                    end

                    u43(_Name, _icon)
                end)
            end
            local function u59(p50)
                local _Frame10 = Instance.new('Frame')
                local _TextLabel3 = Instance.new('TextLabel')
                local _ImageButton = Instance.new('ImageButton')
                local _Frame11 = Instance.new('Frame')
                local _Frame12 = Instance.new('Frame')
                local _UICorner = Instance.new('UICorner')
                local _ImageLabel = Instance.new('ImageLabel')
                local _UIAspectRatioConstraint = Instance.new('UIAspectRatioConstraint')

                _Frame10.Name = p50
                _Frame10.Parent = _LocalScript3.Parent
                _Frame10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _Frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _Frame10.BorderSizePixel = 0
                _Frame10.Size = UDim2.new(0.980000019, 0, 0.180000007, 0)
                _TextLabel3.Name = 'title'
                _TextLabel3.Parent = _Frame10
                _TextLabel3.AnchorPoint = Vector2.new(0, 0.5)
                _TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextLabel3.BorderSizePixel = 2
                _TextLabel3.Position = UDim2.new(0, 0, 0.5, 0)
                _TextLabel3.Size = UDim2.new(0.600000024, 0, 0.800000012, 0)
                _TextLabel3.Font = Enum.Font.SourceSans
                _TextLabel3.Text = p50
                _TextLabel3.TextColor3 = Color3.fromRGB(0, 0, 0)
                _TextLabel3.TextScaled = true
                _TextLabel3.TextSize = 14
                _TextLabel3.TextWrapped = true
                _ImageButton.Name = 'Switch'
                _ImageButton.Parent = _Frame10
                _ImageButton.AnchorPoint = Vector2.new(0.5, 0.5)
                _ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _ImageButton.BackgroundTransparency = 1
                _ImageButton.BorderColor3 = Color3.fromRGB(27, 42, 53)
                _ImageButton.BorderSizePixel = 0
                _ImageButton.Position = UDim2.new(0.82, 0, 0.5, 0)
                _ImageButton.Size = UDim2.new(0.12, 0, 1, 0)
                _Frame11.Name = 'img'
                _Frame11.Parent = _ImageButton
                _Frame11.AnchorPoint = Vector2.new(0.5, 0.5)
                _Frame11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _Frame11.BackgroundTransparency = 1
                _Frame11.BorderColor3 = Color3.fromRGB(27, 42, 53)
                _Frame11.BorderSizePixel = 0
                _Frame11.Position = UDim2.new(0.5, 0, 0.5, 0)
                _Frame11.Size = UDim2.new(1, 0, 1, 0)
                _Frame11.ZIndex = 2
                _Frame12.Name = 'Background'
                _Frame12.Parent = _Frame11
                _Frame12.AnchorPoint = Vector2.new(0.5, 0.5)
                _Frame12.BackgroundColor3 = Color3.fromRGB(221, 57, 26)
                _Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _Frame12.BorderSizePixel = 0
                _Frame12.Position = UDim2.new(0.5, 0, 0.5, 0)
                _Frame12.Size = UDim2.new(1, 0, 0.600000024, 0)
                _UICorner.CornerRadius = UDim.new(0.5, 0)
                _UICorner.Parent = _Frame12
                _ImageLabel.Name = 'icon'
                _ImageLabel.Parent = _Frame11
                _ImageLabel.AnchorPoint = Vector2.new(1, 0.5)
                _ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _ImageLabel.BackgroundTransparency = 1
                _ImageLabel.BorderColor3 = Color3.fromRGB(27, 42, 53)
                _ImageLabel.BorderSizePixel = 0
                _ImageLabel.Position = UDim2.new(0.949999988, 0, 0.5, 0)
                _ImageLabel.Size = UDim2.new(0.5, 0, 0.5, 0)
                _ImageLabel.ZIndex = 2
                _ImageLabel.Image = 'rbxassetid://11953889677'
                _UIAspectRatioConstraint.Parent = _ImageLabel
                _UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height

                return _Frame10
            end

            (function()
                local v60, v61, v62 = pairs(_farm)

                while true do
                    local v63

                    v62, v63 = v60(v61, v62)

                    if v62 == nil then
                        break
                    end

                    u49((u59(v62)))
                end
            end)();
            (function()
                local function u64()
                    game:GetService('ReplicatedStorage').Package.Events.TP:InvokeServer('Earth')
                end

                local u65 = nil
                local _, v66 = pcall(function()
                    u65 = game.Workspace.IsDay
                end)

                if v66 then
                    u64()
                end

                local _Value = u65.Value

                local function u69(p68)
                    warn(p68)
                end

                local _LocalPlayer = game:GetService('Players').LocalPlayer
                local _UserId = _LocalPlayer.UserId
                local _ReplicatedStorage = game:GetService('ReplicatedStorage')
                local u73 = 3311165597
                local u74 = game.ReplicatedStorage.Datas[_UserId]
                local _ = _ReplicatedStorage.Package.Events.Qaction
                local _p = _ReplicatedStorage.Package.Events.p
                local _equipskill = _ReplicatedStorage.Package.Events.equipskill
                local _ = _ReplicatedStorage.Package.Events.reb
                local _mel = _ReplicatedStorage.Package.Events.mel
                local u78 = true
                local u79 = 1000000
                local _ = u79 * 1000 * 200
                local u80 = {
                    bills = {
                        {
                            name_quest = 'Vekuta (SSJBUI)',
                            minimo = 5500000000,
                            name_boss = 'Vekuta (SSJBUI)',
                        },
                        {
                            name_quest = 'Wukong Rose',
                            minimo = 5000000000,
                            name_boss = 'Wukong Rose',
                        },
                        {
                            name_quest = 'Vekuta (LBSSJ4)',
                            minimo = 4200000000,
                            name_boss = 'Vekuta (LBSSJ4)',
                        },
                        {
                            name_quest = 'Wukong (LBSSJ4)',
                            minimo = 2700000000,
                            name_boss = 'Wukong (LBSSJ4)',
                        },
                        {
                            name_quest = 'Vegetable (LBSSJ4)',
                            minimo = 1800000000,
                            name_boss = 'Vegetable (LBSSJ4)',
                        },
                        {
                            name_quest = 'Vis (20%)',
                            minimo = 1000000000,
                            name_boss = 'Vis (20%)',
                        },
                        {
                            name_quest = 'Vills (50%)',
                            minimo = 600000000,
                            name_boss = 'Vills (50%)',
                        },
                        {
                            name_quest = 'Wukong (Omen)',
                            minimo = 300000000,
                            name_boss = 'Wukong (Omen)',
                        },
                        {
                            name_quest = 'Vegetable (GoD in-training)',
                            minimo = 100000000,
                            name_boss = 'Vegetable (GoD in-training)',
                        },
                    },
                    earth = {
                        {
                            name_quest = 'Kid Nohag',
                            minimo = 50000,
                            name_boss = 'Kid Nohag',
                        },
                        {
                            name_quest = 'SSJG Kakata',
                            minimo = 120000000,
                            name_boss = 'SSJG Kakata',
                        },
                        {
                            name_quest = 'Broccoli',
                            minimo = 30000000,
                            name_boss = 'Broccoli',
                        },
                        {
                            name_quest = 'SSJB Wukong',
                            minimo = 5000000,
                            name_boss = 'SSJB Wukong',
                        },
                        {
                            name_quest = 'Kai-fist Master',
                            minimo = 4500000,
                            name_boss = 'Kai-fist Master',
                        },
                        {
                            name_quest = 'SSJ2 Wukong',
                            minimo = 4000000,
                            name_boss = 'SSJ2 Wukong',
                        },
                        {
                            name_quest = 'Perfect Atom',
                            minimo = 3000000,
                            name_boss = 'Perfect Atom',
                        },
                        {
                            name_quest = 'Chilly',
                            minimo = 2000000,
                            name_boss = 'Chilly',
                        },
                        {
                            name_quest = 'Super Vegetable',
                            minimo = 550000,
                            name_boss = 'Super Vegetable',
                        },
                        {
                            name_quest = 'Top X Fighter',
                            minimo = 450000,
                            name_boss = 'X Fighter Master',
                        },
                        {
                            name_quest = 'Mapa',
                            minimo = 200000,
                            name_boss = 'Mapa',
                        },
                        {
                            name_quest = 'Radish',
                            minimo = 100000,
                            name_boss = 'Radish',
                        },
                        {
                            name_quest = 'Klirin',
                            minimo = 25000,
                            name_boss = 'Klirin',
                        },
                        {
                            name_quest = 'X Fighter Trainer',
                            minimo = 0,
                            name_boss = 'X Fighter',
                        },
                    },
                }
                local u81 = {
                    {
                        name = 'God Slicer',
                        requerido = u79 * 60,
                    },
                    {
                        name = 'Spirit Barrage',
                        requerido = u79 * 60,
                    },
                    {
                        name = 'Super Dragon Fist',
                        requerido = u79 * 50,
                    },
                    {
                        name = 'Flash Kick',
                        requerido = 500000,
                    },
                    {
                        name = 'Spirit Breaking Cannon',
                        requerido = 200000,
                    },
                    {
                        name = 'Meteor Strike',
                        requerido = 130000,
                    },
                    {
                        name = 'Mach Kick',
                        requerido = 90000,
                    },
                    {
                        name = 'High Power Rush',
                        requerido = 65000,
                    },
                    {
                        name = 'Vanish Strike',
                        requerido = 40000,
                    },
                    {
                        name = 'Meteor Crash',
                        requerido = 28000,
                    },
                    {
                        name = 'Bone Crusher',
                        requerido = 12000,
                    },
                    {
                        name = 'Meteor Charge',
                        requerido = 12000,
                    },
                    {
                        name = 'Uppercut',
                        requerido = 2000,
                    },
                    {
                        name = 'Wolf Fang Fist',
                        requerido = 2000,
                    },
                    {
                        name = 'Sledgehammer',
                        requerido = 1000,
                    },
                    {
                        name = 'Vital Strike',
                        requerido = 500,
                    },
                }
                local u82 = {
                    'Astral Instinct',
                    'Blanco',
                    'Beast',
                    'SSJBUI',
                    'Ultra Ego',
                    'SSJB4',
                    'True God of Creation',
                    'True God of Destruction',
                    'LBSSJ4',
                    'SSJR3',
                    'SSJB3',
                    'Super Broly',
                    'God of Creation',
                    'God of Destruction',
                    'Jiren Ultra Instinct',
                    'Mastered Ultra Instinct',
                    'Godly SSJ2',
                    'Ultra Instinct Omen',
                    'LSSJG',
                    'Evil SSJ',
                    'Blue Evolution',
                    'Dark Rose',
                    'LSSJ4',
                    'Kefla SSJ2',
                    'SSJ Berseker',
                    'SSJG4',
                    'True Rose',
                    'SSJB Kaioken',
                    'LSSJ3',
                    'SSJ Rose',
                    'SSJ Blue',
                    'SSJ5',
                    'Corrupt SSJ',
                    'SSJ Rage',
                    'Mystic Kaioken',
                    'SSJG',
                    'SSJ4',
                    'LSSJ Kaioken',
                    'Mystic',
                    'SSJ2 Kaioken',
                    'LSSJ',
                    'SSJ3',
                    'Spirit SSJ',
                    'SSJ2 Majin',
                    'SSJ2',
                    'SSJ Kaioken',
                    'SSJ',
                    'FSSJ',
                    'Kaioken',
                }

                local function u87()
                    local _Value2 = u74.Strength.Value
                    local _Value3 = u74.Energy.Value
                    local _Value4 = u74.Defense.Value
                    local _Value5 = u74.Speed.Value

                    if _Value3 < _Value2 then
                        _Value2 = _Value3
                    end
                    if _Value4 >= _Value2 then
                        _Value4 = _Value2
                    end
                    if _Value5 >= _Value4 then
                        _Value5 = _Value4
                    end

                    return _Value5
                end
                local function u88()
                    game:GetService('ReplicatedStorage'):WaitForChild('Package'):WaitForChild('Events'):WaitForChild('cha'):InvokeServer(unpack({
                        'Blacknwhite27',
                    }))
                end
                local function v89()
                    while wait() do
                        pcall(u88)
                    end
                end
                local function u90()
                    return game:GetService('ReplicatedStorage').Datas[_UserId].Quest.Value
                end
                local function u92(p91)
                    return p91 ~= 'Kid Nohag' and true or _Value
                end
                local function u93()
                    return game.PlaceId ~= u73 and 'bills' or 'earth'
                end
                local function u99(p94)
                    local v95 = next
                    local v96, v97 = workspace.Living:GetChildren()

                    while true do
                        local v98

                        v97, v98 = v95(v96, v97)

                        if v97 == nil then
                            break
                        end
                        if v98.Name == p94 and (_farm['Auto Farm'] and (v98:FindFirstChild('Humanoid') and (v98:FindFirstChild('HumanoidRootPart') and v98.Humanoid.Health > 0))) then
                            return true
                        end
                    end

                    return nil
                end
                local function u100()
                    if _farm['Auto Rebirth'] then
                        game:GetService('ReplicatedStorage'):WaitForChild('Package'):WaitForChild('Events'):WaitForChild('reb'):InvokeServer()
                    end
                end
                local function u105(p101, p102)
                    local _MaxValue = _LocalPlayer.Character.Stats.Ki.MaxValue
                    local _Value6 = game.Workspace.Living[_LocalPlayer.Name].Stats.Ki.Value

                    return (p101 or 300) <= _Value6 and _MaxValue / (p102 or 10) < _Value6
                end
                local function u106()
                    while _farm['Auto Farm'] and (_farm['Auto Transform'] and (_LocalPlayer.Status.SelectedTransformation.Value ~= _LocalPlayer.Status.Transformation.Value and _LocalPlayer.Status.Transformation.Value ~= 'Astral Instinct')) do
                        if u105(100, 2) then
                            game:GetService('ReplicatedStorage').Package.Events.ta:InvokeServer()
                        end

                        task.wait()
                    end
                end
                local function u111()
                    if _LocalPlayer.Status.Transformation.Value ~= 'Astral Instinct' and (_farm['Auto Farm'] and _farm['Auto Transform']) then
                        local v107, v108, v109 = pairs(u82)

                        repeat
                            local v110

                            v109, v110 = v107(v108, v109)
                        until v109 == nil or _equipskill:InvokeServer(v110)

                        pcall(u106)
                    end
                end
                local function u113(p112)
                    return _farm['Priority Quest Gohan'] and (p112 == 'Kid Nohag' and _Value) and true or not _farm['Multi Quest']
                end
                local function u123()
                    local u114 = u87()
                    local u115 = u93()
                    local u116 = {}
                    local u117 = false

                    while true do
                        local _, v122 = pcall(function()
                            local v118, v119, v120 = ipairs(u80[u115])

                            while true do
                                local v121

                                v120, v121 = v118(v119, v120)

                                if v120 == nil then
                                    break
                                end
                                if _farm['Auto Farm'] and (u92(v121.name_boss) and (u114 >= v121.minimo and u113(v121.name_boss))) then
                                    u116 = {
                                        name = v121.name_boss,
                                        quest = v121.name_quest,
                                    }
                                    u117 = true

                                    break
                                end
                                if _farm['Auto Farm'] and (u114 >= v121.minimo and (_farm['Multi Quest'] and u99(v121.name_boss))) then
                                    u116 = {
                                        name = v121.name_boss,
                                        quest = v121.name_quest,
                                    }
                                    u117 = true

                                    break
                                end
                            end
                        end)

                        if v122 then
                            u69('error in returnQuest: ' .. v122)
                        end

                        task.wait()

                        if u117 then
                            return u116
                        end
                    end
                end
                local function u126(p124)
                    local _CFrame = game.Workspace.Others.NPCs[p124].PrimaryPart.CFrame

                    _LocalPlayer.Character.HumanoidRootPart.CFrame = _CFrame * CFrame.new(0, 0, 2)
                end
                local function u131()
                    local v127 = u123()
                    local _quest = v127.quest
                    local _ = v127.name

                    while u92(_quest) and (_farm['Auto Farm'] and u90() ~= _quest) do
                        u126(_quest)

                        local _, v130 = pcall(function()
                            local v129 = {
                                workspace:WaitForChild('Others'):WaitForChild('NPCs'):WaitForChild(_quest),
                            }

                            game:GetService('ReplicatedStorage'):WaitForChild('Package'):WaitForChild('Events'):WaitForChild('Qaction'):InvokeServer(unpack(v129))
                        end)

                        if v130 then
                            u69('Error en quest: ' .. v130)
                        end

                        task.wait()
                    end

                    return v127
                end
                local function u138(p132)
                    if u78 and _farm['Melee Attacks'] then
                        spawn(function()
                            local u133 = u87()

                            task.wait()

                            if u105() and (u78 and p132) then
                                u78 = false

                                local v134, v135, v136 = pairs(u81)

                                while true do
                                    local u137

                                    v136, u137 = v134(v135, v136)

                                    if v136 == nil then
                                        break
                                    end

                                    spawn(function()
                                        if _farm['Auto Farm'] and (_farm['Melee Attacks'] and (p132 and (u105() and u133 >= u137.requerido))) then
                                            _mel:InvokeServer(u137.name, 'Blacknwhite27')
                                        end
                                    end)
                                end

                                task.wait(0.2)
                            else
                                _p:FireServer('Blacknwhite27', 1)
                            end

                            u78 = true
                        end)
                    end
                end
                local function u140(p139)
                    u78 = true

                    while _farm['Auto Farm'] and (p139:FindFirstChild('Humanoid') and (p139.Humanoid.Health > 0 and (p139:FindFirstChild('HumanoidRootPart') and _LocalPlayer.Character.Humanoid.Health > 0))) do
                        pcall(function()
                            _LocalPlayer.Character.HumanoidRootPart.CFrame = p139.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
                        end)
                        u138(p139.Humanoid.Health > 0)
                        task.wait()
                    end

                    u78 = true
                end
                local function u146(p141)
                    local v142 = next
                    local v143, v144 = workspace.Living:GetChildren()

                    while true do
                        local v145

                        v144, v145 = v142(v143, v144)

                        if v144 == nil then
                            break
                        end
                        if _LocalPlayer.Character.Humanoid.Health > 0 and (v145.Name == p141 and (v145:FindFirstChild('Humanoid') and (v145:FindFirstChild('HumanoidRootPart') and v145.Humanoid.Health > 0))) then
                            u140(v145)

                            break
                        end
                    end
                end
                local function v152()
                    while wait(0.1) do
                        local _, v151 = pcall(function()
                            spawn(u111)

                            if u87() >= u79 * 2 then
                                u100()
                            end
                            if _LocalPlayer.Character.Humanoid.Health >= 0 then
                                local v147 = u131()
                                local _quest2 = v147.quest
                                local _name = v147.name

                                while _farm['Auto Farm'] and (u90() == _quest2 and _LocalPlayer.Character.Humanoid.Health > 0) do
                                    local _, v150 = pcall(function()
                                        u146(_name)
                                    end)

                                    if not _farm['Complete missions with more than 1 boss'] and (_quest2 == 'X Fighter Trainer' or _quest2 == 'Kaio Student') or v150 then
                                        break
                                    end

                                    task.wait()
                                end
                            end
                        end)

                        if v151 then
                            u69('Error en la logica principal del farm: ' .. v151)
                        end
                    end
                end

                u65.Changed:Connect(function(p153)
                    _Value = p153

                    if not p153 and (_farm['Auto Farm'] and _farm['Multi Planets']) then
                        warn('Rejoin xd')
                        pcall(u64)
                    end
                end)
                _LocalPlayer.Idled:Connect(function()
                    game:service('VirtualUser'):CaptureController()
                    game:service('VirtualUser'):ClickButton2(Vector2.new())
                end);
                (function()
                    wait(3)
                    game:GetService('ReplicatedStorage').Package.Events.Start:InvokeServer()

                    _LocalPlayer.Character.Humanoid.Health = 0

                    wait(5)
                end)()
                spawn(v89)
                v152()
            end)()
        end)()
        coroutine.wrap(function()
            local _Parent4 = Instance.new('LocalScript', _Frame6).Parent

            _Parent4:GetDescendants()

            local v155, v156, v157 = pairs(_Parent4:GetDescendants())

            while true do
                local v158

                v157, v158 = v155(v156, v157)

                if v157 == nil then
                    break
                end
                if v158:IsA('ScrollingFrame') then
                    v158.AutomaticCanvasSize = Enum.AutomaticSize.Y

                    local _UIListLayout4 = Instance.new('UIListLayout')

                    _UIListLayout4.Name = 'order'
                    _UIListLayout4.Parent = v158
                    _UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
                    _UIListLayout4.Padding = UDim.new(0.00999999978, 0)
                end
            end
        end)()
    end)()
end

coroutine.wrap(v160)()

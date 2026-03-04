
local u1 = game:GetService('RunService'):IsStudio() and game.ReplicatedStorage.MakoUI or game:GetObjects('rbxassetid://13764298778')[1]
local u2 = Color3.fromRGB(255, 255, 255)
local u4 = setmetatable({}, {
    __index = function(_, p3)
        return game:GetService(p3)
    end,
})
local _LocalPlayer = u4.Players.LocalPlayer
local v6 = _LocalPlayer
local u7 = _LocalPlayer.GetMouse(v6)
local u8 = {}

u8.__index = u8

local u9 = {}

u9.__index = u9

local u10 = {}

u10.__index = u10

function u10.CreateToggle(p11, p12)
    local u13 = nil
    local u14 = u1.Props.Toggle:Clone()

    u14.Title.Text = p12.Title
    u14.Parent = p11.UI.Main

    local v15 = TweenInfo.new(0.25, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, 0, false, 0)
    local u16 = {
        [true] = u4.TweenService:Create(u14.ToggleButton, v15, {BackgroundTransparency = 0}),
        [false] = u4.TweenService:Create(u14.ToggleButton, v15, {BackgroundTransparency = 1}),
    }

    u16[p12.CurrentValue]:Play()

    local function u18(p17)
        if not p17 then
            p12.CurrentValue = not p12.CurrentValue
        end

        u16[p12.CurrentValue]:Play()
        p12.Callback(p12.CurrentValue)
    end

    u14.ToggleButton.MouseButton1Click:Connect(function()
        u18(false)
    end)

    p11.UI.Main.Size = p11.UI.Main.Size + UDim2.new(0, 0, 0, 26)

    if p12.Binding then
        u14.SetKeyButton.Visible = true

        local u19 = false

        u14.SetKeyButton.MouseButton1Click:Connect(function()
            if not u19 then
                u19 = true
                u14.SetKeyButton.Text = 'Waiting..'

                local u20 = nil

                u20 = u4.UserInputService.InputBegan:Connect(function(p21)
                    if p21.UserInputType == Enum.UserInputType.Keyboard then
                        u14.SetKeyButton.Text = p21.KeyCode.Name
                        u19 = false

                        task.spawn(function()
                            task.wait()

                            u13 = p21.KeyCode
                        end)
                        u20:Disconnect()
                    end
                end)
            end
        end)
        u4.UserInputService.InputBegan:Connect(function(p22, p23)
            if not p23 and p22.KeyCode == u13 then
                u18()
            end
        end)
    end

    return {
        Set = function(p24)
            p12.CurrentValue = p24

            u18(true)
        end,
    }
end
function u10.CreateSlider(p25, p26)
    local u27 = p26.Range[1]
    local u28 = p26.Range[2]
    local u29 = false
    local u30 = nil
    local u31 = u1.Props.Slider:Clone()

    u31.Title.Text = p26.Title
    u31.Parent = p25.UI.Main

    local function u33()
        local v32 = (p26.CurrentValue - u27) / (u28 - u27)

        u31.Number.Text = math.round(p26.CurrentValue * 10) / 10
        u31.BG.Bar.Size = UDim2.new(math.clamp(v32, 0, 1), 0, 1, 0)

        p26.Callback(p26.CurrentValue)
    end

    u33()
    u31.BG.InputBegan:Connect(function(p34)
        if p34.UserInputType == Enum.UserInputType.MouseButton1 then
            u29 = true

            local u35 = nil

            u35 = p34.Changed:Connect(function()
                if p34.UserInputState == Enum.UserInputState.End then
                    u29 = false

                    u35:Disconnect()
                end
            end)
        end
    end)
    u31.BG.InputChanged:Connect(function(p36)
        if p36.UserInputType == Enum.UserInputType.MouseMovement or p36.UserInputType == Enum.UserInputType.Touch then
            u30 = p36
        end
    end)
    u4.UserInputService.InputChanged:Connect(function(p37)
        if p37 == u30 and u29 then
            local v38 = u4.UserInputService:GetMouseLocation()
            local _X = v38.X
            local _ = v38.Y
            local _X2 = u31.BG.AbsolutePosition.X
            local v41 = u31.BG.AbsolutePosition.X + u31.BG.AbsoluteSize.X
            local v42 = _X - _X2
            local v43 = v41 - _X2
            local v44 = math.clamp(v42 / v43, 0, 1)

            p26.CurrentValue = u27 + (u28 - u27) * v44

            u33()
        end
    end)
    u31.Number.FocusLost:Connect(function()
        p26.CurrentValue = math.clamp(tonumber(u31.Number.Text) or u27, u27, u28)

        u33()
    end)

    p25.UI.Main.Size = p25.UI.Main.Size + UDim2.new(0, 0, 0, 48)

    return {
        Set = function(p45)
            p26.CurrentValue = p45

            u33()
        end,
    }
end
function u10.CreateDropdown(p46, p47)
    local u48 = u1.Props.Dropdown:Clone()
    local u49 = false

    u48.Title.Text = p47.Title
    u48.Parent = p46.UI.Main

    local u50 = {
        [true] = 'rbxassetid://13582361562',
        [false] = 'rbxassetid://13582137949',
    }

    local function u51()
        u48.Frame.Title.Text = p47.CurrentOption

        p47.Callback(p47.CurrentOption)
    end
    local function u53()
        u48.Frame.Arrow.Image = u50[u49]
        u48.List.Visible = u49

        if u49 then
            local u52 = nil

            u52 = u7.Button1Down:Connect(function()
                u49 = false

                u53()
                u52:Disconnect()
            end)
        end
    end

    u48.Frame.Arrow.MouseButton1Click:Connect(function()
        u49 = not u49

        u53()
    end)
    u51()
    u53()

    p46.UI.Main.Size = p46.UI.Main.Size + UDim2.new(0, 0, 0, 48)

    local v54, v55, v56 = pairs(p47.Options)
    local u57 = u53
    local u58 = u49
    local v59 = u48

    while true do
        local u60

        v56, u60 = v54(v55, v56)

        if v56 == nil then
            break
        end

        local v61 = u1.Props.DropdownButton:Clone()

        v61.Text = u60
        v61.Parent = v59.List
        v59.List.Size = v59.List.Size + UDim2.new(0, 0, 0, 25)

        v61.MouseButton1Click:Connect(function()
            u58 = false
            p47.CurrentOption = u60

            u57()
            u51()
        end)
    end
end
function u10.CreateButton(p62, p63)
    local u64 = nil
    local u65 = u1.Props.Button:Clone()

    u65.Parent = p62.UI.Main
    u65.Title.Text = ' ' .. p63.Title

    local function u71()
        p63.Callback()

        local _Frame = Instance.new('Frame')
        local v67 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, 0, false, 0)
        local _UICorner = Instance.new('UICorner')

        _UICorner.Parent = _Frame
        _UICorner.CornerRadius = UDim.new(1, 0)
        _Frame.BackgroundTransparency = 0
        _Frame.BackgroundColor3 = u2

        local v69 = u4.TweenService:Create(_Frame, v67, {
            Size = UDim2.new(2, 0, 2, 0),
            BackgroundTransparency = 1,
        })
        local v70 = u4.UserInputService:GetMouseLocation() - u65.AbsolutePosition

        _Frame.Parent = u65
        _Frame.Size = UDim2.new(0, 0, 0, 0)
        _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame.Position = UDim2.new(0, v70.X, 0, v70.Y - 37.5)

        v69:Play()
        v69.Completed:Wait()
        _Frame:Destroy()
    end

    u65.MouseButton1Click:Connect(u71)

    p62.UI.Main.Size = p62.UI.Main.Size + UDim2.new(0, 0, 0, 32)

    if p63.Binding then
        u65.SetKeyButton.Visible = true

        local u72 = false

        u65.SetKeyButton.MouseButton1Click:Connect(function()
            if not u72 then
                u72 = true
                u65.SetKeyButton.Text = 'Waiting..'

                local u73 = nil

                u73 = u4.UserInputService.InputBegan:Connect(function(p74)
                    if p74.UserInputType == Enum.UserInputType.Keyboard then
                        u65.SetKeyButton.Text = p74.KeyCode.Name
                        u72 = false

                        task.spawn(function()
                            task.wait()

                            u64 = p74.KeyCode
                        end)
                        u73:Disconnect()
                    end
                end)
            end
        end)
        u4.UserInputService.InputBegan:Connect(function(p75, p76)
            if not p76 and p75.KeyCode == u64 then
                u71()
            end
        end)
    end
end
function u9.CreateSection(p77, p78, p79)
    local v80 = setmetatable({}, u10)
    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(1, 0, 0, 0)
    _Frame2.BackgroundTransparency = 1
    v80.UI = u1.Props.Section:Clone()
    v80.UI.Title.Text = p78
    v80.Frame = _Frame2
    v80.UI.Image.Image = 'rbxassetid://' .. tostring(p79)
    v80.Side = p77.CurrentSide
    v80.Tab = p77
    p77.CurrentSide = p77.CurrentSide == 'Left' and 'Right' or 'Left'
    p77.Sections[#p77.Sections + 1] = v80

    return v80
end
function u9.Show(p82)
    if not p82.Visible then
        local v83 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, 0, false, 0)
        local v84 = u4.TweenService:Create(p82.UI.Dark, v83, {BackgroundTransparency = 1})
        local v85 = u4.TweenService:Create(p82.UI, v83, {
            Size = UDim2.new(0.114, 0, 0, 26),
        })
        local v86 = u4.TweenService:Create(p82.UI.Image, v83, {ImageTransparency = 0})
        local v87 = u4.TweenService:Create(p82.UI.UIStroke, v83, {
            Color = Color3.fromRGB(247, 64, 103),
        })

        v84:Play()
        v85:Play()
        v86:Play()
        v87:Play()

        p82.UI.Title.Visible = true
        p82.Visible = true

        local v88, v89, v90 = pairs(p82.Sections)

        while true do
            local v91

            v90, v91 = v88(v89, v90)

            if v90 == nil then
                break
            end

            v91.UI.Parent = p82.Window.Frame.SectionsBG.Sections[v91.Side]
            v91.Frame.Parent = p82.Window.Frame.SectionsBG.Sections[v91.Side]
            v91.Frame.Size = UDim2.new(1, 0, 0, v91.UI.Main.AbsoluteSize.Y - 10)
        end
    end
end
function u9.Hide(p92)
    if p92.Visible then
        local v93 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, 0, false, 0)
        local v94 = u4.TweenService:Create(p92.UI.Dark, v93, {BackgroundTransparency = 0.75})
        local v95 = u4.TweenService:Create(p92.UI, v93, {
            Size = UDim2.new(0, 26, 0, 26),
        })
        local v96 = u4.TweenService:Create(p92.UI.Image, v93, {ImageTransparency = 0.5})
        local v97 = u4.TweenService:Create(p92.UI.UIStroke, v93, {
            Color = Color3.fromRGB(121, 31, 51),
        })

        v94:Play()
        v95:Play()
        v96:Play()
        v97:Play()

        p92.Visible = false
        p92.UI.Title.Visible = false

        local v98, v99, v100 = pairs(p92.Sections)

        while true do
            local v101

            v100, v101 = v98(v99, v100)

            if v100 == nil then
                break
            end

            v101.UI.Parent = nil
            v101.Frame.Parent = nil
        end
    end
end
function u8.CreateTab(p102, p103, p104)
    local u105 = setmetatable({}, u9)

    u105.UI = u1.Props.Category:Clone()
    u105.UI.Parent = p102.UI.Frame.CategoriesBG.Categories
    u105.UI.Image.Image = 'rbxassetid://' .. tostring(p104)
    u105.UI.Title.Text = p103
    u105.Sections = {}
    u105.Visible = false
    u105.Window = p102.UI
    u105.CurrentSide = 'Left'

    u105.UI.MouseButton1Click:Connect(function()
        if p102.LastTab then
            p102.LastTab:Hide()
        end

        local _Frame3 = Instance.new('Frame')
        local v107 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, 0, false, 0)
        local _UICorner2 = Instance.new('UICorner')

        _UICorner2.Parent = _Frame3
        _UICorner2.CornerRadius = UDim.new(1, 0)
        _Frame3.BackgroundTransparency = 0
        _Frame3.BackgroundColor3 = u2

        local v109 = u4.TweenService:Create(_Frame3, v107, {
            Size = UDim2.new(2, 0, 2, 0),
            BackgroundTransparency = 1,
        })
        local v110 = u4.UserInputService:GetMouseLocation() - u105.UI.AbsolutePosition

        _Frame3.Parent = u105.UI.Dark
        _Frame3.Size = UDim2.new(0, 0, 0, 0)
        _Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame3.Position = UDim2.new(0, v110.X, 0, v110.Y - 37.5)

        v109:Play()
        u105:Show()

        p102.LastTab = u105

        v109.Completed:Wait()
        _Frame3:Destroy()
    end)

    return u105
end
function u8.CreateKeybind(_, p111)
    u4.UserInputService.InputBegan:Connect(function(p112, p113)
        if p111.AllowGameProcessing or not p113 then
            if p112.KeyCode == p111.KeyCode then
                p111.Callback()
            end
        end
    end)
end

({}).CreateWindow = function(_, p114)
    local u115 = setmetatable({}, u8)

    u115.UI = u1.MakoUI:Clone()
    u115.UI.Frame.Topbar.Title.Text = p114.Title
    u115.LastTab = nil

    if syn and syn.protect_gui then
        syn.protect_gui(u115)

        u115.UI.Parent = u4.CoreGui:FindFirstChild('RobloxGui')
    elseif gethui then
        u115.UI.Parent = gethui()
    else
        local v116, _ = pcall(function()
            u115.UI.Parent = u4.CoreGui:FindFirstChild('RobloxGui')
        end)

        if not v116 then
            u115.UI.Parent = _LocalPlayer.PlayerGui
        end
    end

    u115.UI.Frame.Topbar.CloseButton.MouseButton1Click:Connect(function()
        u115.UI.Enabled = false
    end)

    local u117 = nil

    u117 = u4.UserInputService.InputBegan:Connect(function(p118)
        if p118.KeyCode == Enum.KeyCode.RightShift then
            u115.UI.Enabled = true

            u117:Disconnect()
        end
    end)

    local u119 = false

    u115.UI.Frame.Topbar.MinimizeButton.MouseButton1Click:Connect(function()
        if u119 then
            u115.UI.Frame.CategoriesBG.Visible = true
            u115.UI.Frame.DropShadowHolder.Visible = true
            u115.UI.Frame.SectionsBG.Visible = true
            u115.UI.Frame.BackgroundTransparency = 0
        else
            u115.UI.Frame.CategoriesBG.Visible = false
            u115.UI.Frame.DropShadowHolder.Visible = false
            u115.UI.Frame.SectionsBG.Visible = false
            u115.UI.Frame.BackgroundTransparency = 1
        end

        u119 = not u119
    end)

    local _Frame4 = u115.UI.Frame
    local u121 = nil
    local u122 = nil
    local u123 = nil
    local u124 = nil
    local _Position = _Frame4.Position

    local function u128(p126)
        local v127 = p126.Position - u123

        _Position = UDim2.new(u124.X.Scale, u124.X.Offset + v127.X, u124.Y.Scale, u124.Y.Offset + v127.Y)
    end

    _Frame4.Topbar.InputBegan:Connect(function(p129)
        if p129.UserInputType == Enum.UserInputType.MouseButton1 or p129.UserInputType == Enum.UserInputType.Touch then
            u121 = true
            u123 = p129.Position
            u124 = _Frame4.Position

            local u130 = nil

            u130 = p129.Changed:Connect(function()
                if p129.UserInputState == Enum.UserInputState.End then
                    u121 = false

                    u130:Disconnect()
                end
            end)
        end
    end)
    _Frame4.InputChanged:Connect(function(p131)
        if p131.UserInputType == Enum.UserInputType.MouseMovement or p131.UserInputType == Enum.UserInputType.Touch then
            u122 = p131
        end
    end)
    u4.UserInputService.InputChanged:Connect(function(p132)
        if p132 == u122 and u121 then
            u128(p132)
        end
    end)
    task.spawn(function()
        local v133 = TweenInfo.new(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0)

        while true do
            task.wait()
            u4.TweenService:Create(_Frame4, v133, {Position = _Position}):Play()
        end
    end)

    return u115
end

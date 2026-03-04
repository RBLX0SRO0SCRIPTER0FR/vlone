
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'TuxHub'
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Name = 'Main'
_Frame.Position = UDim2.new(0.222892, 0, 0.258264, 0)
_Frame.Size = UDim2.new(0, 440, 0, 234)
_Frame.BackgroundColor3 = Color3.new(0.141176, 0.141176, 0.141176)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'Title'
_TextLabel.Position = UDim2.new(0.154545, 0, 0, 0)
_TextLabel.Size = UDim2.new(0, 271, 0, 50)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Tux Hub/Speed Legends'
_TextLabel.TextColor3 = Color3.new(0.333333, 0.333333, 1)
_TextLabel.TextSize = 14
_TextLabel.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextLabel.TextScaled = true
_TextLabel.TextWrapped = true
_TextLabel.RichText = true
_TextLabel.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Name = 'closebutton'
_TextButton.Position = UDim2.new(0.902273, 0, 0, 0)
_TextButton.Size = UDim2.new(0, 43, 0, 35)
_TextButton.BackgroundColor3 = Color3.new(0.333333, 0, 0)
_TextButton.BackgroundTransparency = 0.7
_TextButton.Text = 'X'
_TextButton.TextColor3 = Color3.new(1, 0, 0)
_TextButton.TextSize = 14
_TextButton.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextButton.TextScaled = true
_TextButton.TextWrapped = true
_TextButton.RichText = true
_TextButton.Parent = _Frame

local _ImageButton = Instance.new('ImageButton')

_ImageButton.Name = 'logo'
_ImageButton.Size = UDim2.new(0, 62, 0, 58)
_ImageButton.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageButton.BorderSizePixel = 0
_ImageButton.Image = 'rbxassetid://138470850696021'
_ImageButton.Parent = _Frame

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Name = 'autoorbbutton'
_TextButton2.Position = UDim2.new(-0.00210842, 0, 0.302395, 0)
_TextButton2.Size = UDim2.new(0, 118, 0, 50)
_TextButton2.BackgroundColor3 = Color3.new(0.333333, 0, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Text = 'OFF Auto Orb'
_TextButton2.TextColor3 = Color3.new(0.666667, 0, 0)
_TextButton2.TextSize = 14
_TextButton2.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Italic)
_TextButton2.TextScaled = true
_TextButton2.TextWrapped = true
_TextButton2.RichText = true
_TextButton2.Parent = _Frame

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Name = 'autogembutton'
_TextButton3.Position = UDim2.new(0.291073, 0, 0.302395, 0)
_TextButton3.Size = UDim2.new(0, 124, 0, 50)
_TextButton3.BackgroundColor3 = Color3.new(0.333333, 0, 0)
_TextButton3.BorderSizePixel = 0
_TextButton3.Text = 'OFF Auto Gem'
_TextButton3.TextColor3 = Color3.new(0.666667, 0, 0)
_TextButton3.TextSize = 14
_TextButton3.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Italic)
_TextButton3.TextScaled = true
_TextButton3.TextWrapped = true
_TextButton3.RichText = true
_TextButton3.Parent = _Frame

local _TextButton4 = Instance.new('TextButton')

_TextButton4.Name = 'rejoinbutton'
_TextButton4.Position = UDim2.new(0.591073, 0, 0.302395, 0)
_TextButton4.Size = UDim2.new(0, 124, 0, 50)
_TextButton4.BackgroundColor3 = Color3.new(0.333333, 0, 0)
_TextButton4.BorderSizePixel = 0
_TextButton4.Text = 'Rejoin'
_TextButton4.TextColor3 = Color3.new(0.666667, 0, 0)
_TextButton4.TextSize = 14
_TextButton4.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Italic)
_TextButton4.TextScaled = true
_TextButton4.TextWrapped = true
_TextButton4.RichText = true
_TextButton4.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'Splash'
_Frame2.Position = UDim2.new(0.221687, 0, 0.311983, 0)
_Frame2.Size = UDim2.new(0, 440, 0, 161)
_Frame2.BackgroundColor3 = Color3.new(0.141176, 0.141176, 0.141176)
_Frame2.BorderSizePixel = 0
_Frame2.Visible = true
_Frame2.Parent = _ScreenGui

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Name = 'SplashLabel'
_TextLabel2.Position = UDim2.new(0.134091, 0, 0.198758, 0)
_TextLabel2.Size = UDim2.new(0, 321, 0, 97)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'TuxHub!'
_TextLabel2.TextColor3 = Color3.new(1, 1, 1)
_TextLabel2.TextSize = 14
_TextLabel2.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Italic)
_TextLabel2.TextScaled = true
_TextLabel2.TextWrapped = true
_TextLabel2.RichText = true
_TextLabel2.Parent = _Frame2

local u11 = false
local u12 = false

local function u14(p13)
    if p13 then
        _TextButton2.Text = 'ON Auto Orb'
        _TextButton2.TextColor3 = Color3.new(0, 1, 0)
        _TextButton2.BackgroundColor3 = Color3.new(0, 0.4, 0)
    else
        _TextButton2.Text = 'OFF Auto Orb'
        _TextButton2.TextColor3 = Color3.new(0.666667, 0, 0)
        _TextButton2.BackgroundColor3 = Color3.new(0.333333, 0, 0)
    end
end
local function u16(p15)
    if p15 then
        _TextButton3.Text = 'ON Auto Gem'
        _TextButton3.TextColor3 = Color3.new(0, 1, 0)
        _TextButton3.BackgroundColor3 = Color3.new(0, 0.4, 0)
    else
        _TextButton3.Text = 'OFF Auto Gem'
        _TextButton3.TextColor3 = Color3.new(0.666667, 0, 0)
        _TextButton3.BackgroundColor3 = Color3.new(0.333333, 0, 0)
    end
end
local function u28()
    while u11 do
        local _orbFolder = workspace:FindFirstChild('orbFolder')

        if _orbFolder then
            local v18, v19, v20 = ipairs(_orbFolder:GetChildren())

            while true do
                local v21

                v20, v21 = v18(v19, v20)

                if v20 == nil then
                    break
                end
                if v21:IsA('Folder') then
                    local v22, v23, v24 = ipairs(v21:GetChildren())

                    while true do
                        local v25

                        v24, v25 = v22(v23, v24)

                        if v24 == nil then
                            break
                        end
                        if v25:IsA('Model') then
                            local _outerOrb = v25:FindFirstChild('outerOrb')

                            if _outerOrb and _outerOrb:IsA('BasePart') then
                                local _Character = game.Players.LocalPlayer.Character

                                if _Character and _Character:FindFirstChild('HumanoidRootPart') then
                                    _Character.HumanoidRootPart.CFrame = _outerOrb.CFrame + Vector3.new(0, 3, 0)

                                    wait(0.2)
                                end
                            end
                        end
                    end
                end
            end
        end

        wait(0.5)
    end
end
local function u40()
    while u12 do
        local _orbFolder2 = workspace:FindFirstChild('orbFolder')

        if _orbFolder2 then
            local v30, v31, v32 = ipairs(_orbFolder2:GetChildren())

            while true do
                local v33

                v32, v33 = v30(v31, v32)

                if v32 == nil then
                    break
                end
                if v33:IsA('Folder') then
                    local v34, v35, v36 = ipairs(v33:GetChildren())

                    while true do
                        local v37

                        v36, v37 = v34(v35, v36)

                        if v36 == nil then
                            break
                        end
                        if v37:IsA('Model') then
                            local _outerGem = v37:FindFirstChild('outerGem')

                            if _outerGem and _outerGem:IsA('BasePart') then
                                local _Character2 = game.Players.LocalPlayer.Character

                                if _Character2 and _Character2:FindFirstChild('HumanoidRootPart') then
                                    _Character2.HumanoidRootPart.CFrame = _outerGem.CFrame + Vector3.new(0, 3, 0)

                                    wait(0.2)
                                end
                            end
                        end
                    end
                end
            end
        end

        wait(0.5)
    end
end

local _TextBox = Instance.new('TextBox')

_TextBox.Name = 'speedbox'
_TextBox.Position = UDim2.new(0, 0, 0.57265, 0)
_TextBox.Size = UDim2.new(0, 117, 0, 50)
_TextBox.BackgroundColor3 = Color3.new(0.333333, 0.333333, 1)
_TextBox.BorderSizePixel = 0
_TextBox.Text = 'SPEED HERE'
_TextBox.TextColor3 = Color3.new(0, 0, 0)
_TextBox.TextSize = 14
_TextBox.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextBox.TextScaled = true
_TextBox.TextWrapped = true
_TextBox.RichText = true
_TextBox.Parent = _Frame

local _TextBox2 = Instance.new('TextBox')

_TextBox2.Name = 'jumpbox'
_TextBox2.Position = UDim2.new(0.290909, 0, 0.57265, 0)
_TextBox2.Size = UDim2.new(0, 117, 0, 50)
_TextBox2.BackgroundColor3 = Color3.new(0.333333, 0.333333, 1)
_TextBox2.BorderSizePixel = 0
_TextBox2.Text = 'JUMP HERE'
_TextBox2.TextColor3 = Color3.new(0, 0, 0)
_TextBox2.TextSize = 14
_TextBox2.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextBox2.TextScaled = true
_TextBox2.TextWrapped = true
_TextBox2.RichText = true
_TextBox2.Parent = _Frame

local _TeleportService = game:GetService('TeleportService')

_TextButton4.MouseButton1Click:Connect(function()
    _TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, game.Players.LocalPlayer)
end)
_TextButton2.MouseButton1Click:Connect(function()
    u11 = not u11

    u14(u11)

    if u11 then
        spawn(u28)
    end
end)
_TextButton3.MouseButton1Click:Connect(function()
    u12 = not u12

    u16(u12)

    if u12 then
        spawn(u40)
    end
end)
_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)
_TextBox.FocusLost:Connect(function(p44)
    local v45 = p44 and tonumber(_TextBox.Text)

    if v45 then
        local _Character3 = game.Players.LocalPlayer.Character

        if _Character3 and _Character3:FindFirstChildOfClass('Humanoid') then
            _Character3:FindFirstChildOfClass('Humanoid').WalkSpeed = v45
        end
    end
end)
_TextBox2.FocusLost:Connect(function(p47)
    local v48 = p47 and tonumber(_TextBox2.Text)

    if v48 then
        local _Character4 = game.Players.LocalPlayer.Character

        if _Character4 and _Character4:FindFirstChildOfClass('Humanoid') then
            _Character4:FindFirstChildOfClass('Humanoid').JumpPower = v48
        end
    end
end)

local _UserInputService = game:GetService('UserInputService')
local u51 = false
local u52 = nil
local u53 = nil

local function u56(p54)
    local v55 = p54.Position - u52

    _Frame.Position = UDim2.new(_Frame.Position.X.Scale, u53.X.Offset + v55.X, _Frame.Position.Y.Scale, u53.Y.Offset + v55.Y)
end

_TextLabel.InputBegan:Connect(function(p57)
    if p57.UserInputType == Enum.UserInputType.MouseButton1 then
        u51 = true
        u52 = p57.Position
        u53 = _Frame.Position

        p57.Changed:Connect(function()
            if p57.UserInputState == Enum.UserInputState.End then
                u51 = false
            end
        end)
    end
end)
_UserInputService.InputChanged:Connect(function(p58)
    if u51 and p58.UserInputType == Enum.UserInputType.MouseMovement then
        u56(p58)
    end
end)

_Frame2.Visible = true
_Frame.Visible = false

spawn(function()
    wait(3)

    _Frame2.Visible = false
    _Frame.Visible = true
end)

local function v62(p59, p60)
    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, p60 or 6)
    _UICorner.Parent = p59
end

v62(_Frame, 8)
v62(_TextButton)
v62(_ImageButton)
v62(_TextButton2)
v62(_TextButton3)
v62(_TextButton4)
v62(_TextBox)
v62(_TextBox2)
v62(_Frame2, 8)

local _TextButton5 = Instance.new('TextButton')

_TextButton5.Name = 'Credits'
_TextButton5.Position = UDim2.new(0.591073, 0, 0.571625, 0)
_TextButton5.Size = UDim2.new(0, 124, 0, 50)
_TextButton5.BackgroundColor3 = Color3.new(0.333333, 0.666667, 0.498039)
_TextButton5.BorderSizePixel = 0
_TextButton5.Text = 'Credits'
_TextButton5.TextColor3 = Color3.new(0, 0.333333, 0)
_TextButton5.TextSize = 14
_TextButton5.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Italic)
_TextButton5.TextScaled = true
_TextButton5.TextWrapped = true
_TextButton5.RichText = true
_TextButton5.Parent = _Frame

local _Frame3 = Instance.new('Frame')

_Frame3.Name = 'Credits'
_Frame3.Position = UDim2.new(0.314427, 0, 0.396694, 0)
_Frame3.Size = UDim2.new(0, 300, 0, 99)
_Frame3.BackgroundColor3 = Color3.new(0.156863, 0.156863, 0.156863)
_Frame3.BorderSizePixel = 0
_Frame3.Visible = false
_Frame3.Parent = _ScreenGui

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Name = 'creditslabel'
_TextLabel3.Size = UDim2.new(0, 300, 0, 99)
_TextLabel3.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.BorderColor3 = Color3.new(1, 1, 1)
_TextLabel3.Text = 'Script  criado por oRee Scripter'
_TextLabel3.TextColor3 = Color3.new(0, 0, 0)
_TextLabel3.TextSize = 14
_TextLabel3.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextLabel3.TextScaled = true
_TextLabel3.TextWrapped = true
_TextLabel3.RichText = true
_TextLabel3.Parent = _Frame3

local _UICorner2 = Instance.new('UICorner')

_UICorner2.Name = 'UICorner'
_UICorner2.Parent = _Frame3

_TextButton5.MouseButton1Click:Connect(function()
    _Frame3.Visible = not _Frame3.Visible
end)

local u67 = false
local u68 = nil
local u69 = nil

local function u72(p70)
    local v71 = p70.Position - u68

    _Frame3.Position = UDim2.new(_Frame3.Position.X.Scale, u69.X.Offset + v71.X, _Frame3.Position.Y.Scale, u69.Y.Offset + v71.Y)
end

_TextLabel3.InputBegan:Connect(function(p73)
    if p73.UserInputType == Enum.UserInputType.MouseButton1 then
        u67 = true
        u68 = p73.Position
        u69 = _Frame3.Position

        p73.Changed:Connect(function()
            if p73.UserInputState == Enum.UserInputState.End then
                u67 = false
            end
        end)
    end
end)
_UserInputService.InputChanged:Connect(function(p74)
    if u67 and p74.UserInputType == Enum.UserInputType.MouseMovement then
        u72(p74)
    end
end)
loadstring(game:HttpGet('https://pastefy.app/7OdzXlr3/raw'))()

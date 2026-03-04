
local _Players = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _LocalPlayer = _Players.LocalPlayer

if not _LocalPlayer then
    _Players.PlayerAdded:Wait()

    _LocalPlayer = _Players.LocalPlayer
end

print('Script started for ' .. _LocalPlayer.Name)

local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui', 10)

if not _PlayerGui then
    error('PlayerGui not found after waiting!')
end

print('PlayerGui loaded successfully')

local u6 = false
local u7 = false
local u8 = {
    'Small Marshmallow Bag',
    'Medium Marshmallow Bag',
    'Large Marshmallow Bag',
}
local u9 = 0.5
local u10 = 'PABLEX999'
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'FASTHUB'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Enabled = true
_ScreenGui.Parent = _PlayerGui

print('Main ScreenGui created and parented to PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Name = 'CodeEntryFrame'
_Frame.Size = UDim2.new(0, 300, 0, 200)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -100)
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 2
_Frame.BorderColor3 = Color3.fromRGB(255, 0, 0)
_Frame.Active = true
_Frame.Parent = _ScreenGui
_Frame.Visible = true

print('Code Entry Frame created and set to visible')

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 0, 0)),
})
_UIGradient.Rotation = 45
_UIGradient.Parent = _Frame

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(0, 280, 0, 30)
_TextLabel.Position = UDim2.new(0, 10, 0, 10)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Text = 'Enter The Key To Unlock FASTHUB'
_TextLabel.TextScaled = true
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.Parent = _Frame

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0, 260, 0, 40)
_TextBox.Position = UDim2.new(0, 20, 0, 50)
_TextBox.BackgroundColor3 = Color3.fromRGB(50, 0, 0)
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.PlaceholderText = 'Enter Key Here\u{2026}'
_TextBox.Text = ''
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 16
_TextBox.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 8)
_UICorner2.Parent = _TextBox

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(0, 280, 0, 30)
_TextLabel2.Position = UDim2.new(0, 10, 0, 150)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.Text = ''
_TextLabel2.TextScaled = true
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 120, 0, 40)
_TextButton.Position = UDim2.new(0, 20, 0, 100)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Text = 'Submit'
_TextButton.Font = Enum.Font.GothamBold
_TextButton.Parent = _Frame

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 8)
_UICorner3.Parent = _TextButton

_TextButton.MouseEnter:Connect(function()
    _TextButton:TweenSize(UDim2.new(0, 122, 0, 42), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
end)
_TextButton.MouseLeave:Connect(function()
    _TextButton:TweenSize(UDim2.new(0, 120, 0, 40), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
end)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 120, 0, 40)
_TextButton2.Position = UDim2.new(0, 160, 0, 100)
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Text = 'Get Key'
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.Parent = _Frame

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 8)
_UICorner4.Parent = _TextButton2

_TextButton2.MouseButton1Click:Connect(function()
    setclipboard('https://direct-link.net/1349990/eIvdDVrUNEGr')

    _TextLabel2.Text = 'Link copied to clipboard!'
    _TextLabel2.TextColor3 = Color3.fromRGB(0, 255, 0)

    print('Link copied to clipboard: https://direct-link.net/1349990/eIvdDVrUNEGr')
end)
_TextButton2.MouseEnter:Connect(function()
    _TextButton2:TweenSize(UDim2.new(0, 122, 0, 42), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton2.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
end)
_TextButton2.MouseLeave:Connect(function()
    _TextButton2:TweenSize(UDim2.new(0, 120, 0, 40), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
end)

local u23 = _LocalPlayer:GetMouse()
local _Tool = Instance.new('Tool')

_Tool.RequiresHandle = false
_Tool.Name = 'Click Delete'
_Tool.Enabled = false
_Tool.Parent = _LocalPlayer:WaitForChild('Backpack', 10)

if _Tool.Parent then
    print('Click Delete Tool created and added to Backpack (disabled)')
else
    warn('Failed to add Click Delete Tool to Backpack')
end

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'MarshmallowFrame'
_Frame2.Size = UDim2.new(0, 300, 0, 250)
_Frame2.Position = UDim2.new(0.5, -150, 0.3, -125)
_Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame2.BorderSizePixel = 2
_Frame2.BorderColor3 = Color3.fromRGB(255, 0, 0)
_Frame2.Active = true
_Frame2.Draggable = true
_Frame2.Parent = _ScreenGui
_Frame2.Visible = false

print('Marshmallow Frame created and set to hidden')

local _UIGradient2 = Instance.new('UIGradient')

_UIGradient2.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 0, 0)),
})
_UIGradient2.Rotation = 45
_UIGradient2.Parent = _Frame2

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 10)
_UICorner5.Parent = _Frame2

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(0, 280, 0, 30)
_TextLabel3.Position = UDim2.new(0, 10, 0, 200)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.Text = 'FASTHUB: Waiting for code...'
_TextLabel3.TextScaled = true
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.Parent = _Frame2

print('Marshmallow TextLabel created')

local _Frame3 = Instance.new('Frame')

_Frame3.Name = 'FASTHUBFrame'
_Frame3.Size = UDim2.new(0, 220, 0, 180)
_Frame3.Position = UDim2.new(0.5, -110, 0.7, -90)
_Frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame3.BorderSizePixel = 2
_Frame3.BorderColor3 = Color3.fromRGB(255, 0, 0)
_Frame3.Active = true
_Frame3.Draggable = true
_Frame3.Parent = _ScreenGui
_Frame3.Visible = false

print('FASTHUB Frame created and set to hidden')

local _UICorner6 = Instance.new('UICorner')

_UICorner6.CornerRadius = UDim.new(0, 10)
_UICorner6.Parent = _Frame3

local _UIGradient3 = Instance.new('UIGradient')

_UIGradient3.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 0, 0)),
})
_UIGradient3.Rotation = 45
_UIGradient3.Parent = _Frame3

local _Frame4 = Instance.new('Frame')

_Frame4.Name = 'TitleContainer'
_Frame4.Size = UDim2.new(1, 0, 0, 40)
_Frame4.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_Frame4.BorderSizePixel = 0
_Frame4.Parent = _Frame3

local _UICorner7 = Instance.new('UICorner')

_UICorner7.CornerRadius = UDim.new(0, 8)
_UICorner7.Parent = _Frame4

local _UIGradient4 = Instance.new('UIGradient')

_UIGradient4.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 0, 0)),
})
_UIGradient4.Rotation = 90
_UIGradient4.Parent = _Frame4

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Name = 'Title'
_TextLabel4.Size = UDim2.new(1, 0, 1, 0)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Text = 'FASTHUB'
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.Font = Enum.Font.GothamBold
_TextLabel4.TextSize = 18
_TextLabel4.Parent = _Frame4

local _Frame5 = Instance.new('Frame')

_Frame5.Name = 'StatusContainer'
_Frame5.Size = UDim2.new(1, -20, 0, 30)
_Frame5.Position = UDim2.new(0, 10, 0, 50)
_Frame5.BackgroundColor3 = Color3.fromRGB(50, 0, 0)
_Frame5.BorderSizePixel = 0
_Frame5.Parent = _Frame3

local _UICorner8 = Instance.new('UICorner')

_UICorner8.CornerRadius = UDim.new(0, 6)
_UICorner8.Parent = _Frame5

local _TextLabel5 = Instance.new('TextLabel')

_TextLabel5.Name = 'StatusIcon'
_TextLabel5.Size = UDim2.new(0, 30, 0, 30)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.Text = '\u{23f1}\u{fe0f}'
_TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.Font = Enum.Font.GothamBold
_TextLabel5.TextSize = 16
_TextLabel5.Parent = _Frame5

local _TextLabel6 = Instance.new('TextLabel')

_TextLabel6.Name = 'Status'
_TextLabel6.Size = UDim2.new(1, -40, 1, 0)
_TextLabel6.Position = UDim2.new(0, 30, 0, 0)
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.Text = 'READY'
_TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel6.Font = Enum.Font.Gotham
_TextLabel6.TextSize = 14
_TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel6.Parent = _Frame5

local _Frame6 = Instance.new('Frame')

_Frame6.Name = 'ProgressBarContainer'
_Frame6.Size = UDim2.new(1, -20, 0, 6)
_Frame6.Position = UDim2.new(0, 10, 0, 85)
_Frame6.BackgroundColor3 = Color3.fromRGB(50, 0, 0)
_Frame6.BorderSizePixel = 0
_Frame6.Parent = _Frame3

local _UICorner9 = Instance.new('UICorner')

_UICorner9.CornerRadius = UDim.new(1, 0)
_UICorner9.Parent = _Frame6

local _Frame7 = Instance.new('Frame')

_Frame7.Name = 'ProgressBarFill'
_Frame7.Size = UDim2.new(0, 0, 1, 0)
_Frame7.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_Frame7.BorderSizePixel = 0
_Frame7.Parent = _Frame6

local _UICorner10 = Instance.new('UICorner')

_UICorner10.CornerRadius = UDim.new(1, 0)
_UICorner10.Parent = _Frame7

local _UIGradient5 = Instance.new('UIGradient')

_UIGradient5.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 0, 0)),
})
_UIGradient5.Parent = _Frame7

local _Frame8 = Instance.new('Frame')

_Frame8.Name = 'CreditsContainer'
_Frame8.Size = UDim2.new(1, -20, 0, 20)
_Frame8.Position = UDim2.new(0, 10, 0, 95)
_Frame8.BackgroundTransparency = 1
_Frame8.Parent = _Frame3

local _TextLabel7 = Instance.new('TextLabel')

_TextLabel7.Name = 'CreditsLabel'
_TextLabel7.Size = UDim2.new(1, 0, 1, 0)
_TextLabel7.BackgroundTransparency = 1
_TextLabel7.Text = 'Made by FASTHUB'
_TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel7.Font = Enum.Font.Gotham
_TextLabel7.TextSize = 12
_TextLabel7.Parent = _Frame8

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Name = 'StartButton'
_TextButton3.Size = UDim2.new(0.5, -15, 0, 36)
_TextButton3.Position = UDim2.new(0, 10, 1, -46)
_TextButton3.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_TextButton3.BorderSizePixel = 0
_TextButton3.Text = '\u{25b6}\u{fe0f} START'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 16
_TextButton3.Parent = _Frame3

local _UICorner11 = Instance.new('UICorner')

_UICorner11.CornerRadius = UDim.new(0, 8)
_UICorner11.Parent = _TextButton3

local _TextButton4 = Instance.new('TextButton')

_TextButton4.Name = 'StopButton'
_TextButton4.Size = UDim2.new(0.5, -15, 0, 36)
_TextButton4.Position = UDim2.new(0.5, 5, 1, -46)
_TextButton4.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
_TextButton4.BorderSizePixel = 0
_TextButton4.Text = '\u{25a0} STOP'
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.Font = Enum.Font.GothamBold
_TextButton4.TextSize = 16
_TextButton4.Parent = _Frame3

local _UICorner12 = Instance.new('UICorner')

_UICorner12.CornerRadius = UDim.new(0, 8)
_UICorner12.Parent = _TextButton4

local function u59(p51)
    local v57, v58 = pcall(function()
        local v52 = workspace:FindFirstChild(_LocalPlayer.Name .. "'s Car")

        if v52 and (v52:IsA('Model') and v52.PrimaryPart) then
            local v53, v54, v55 = pairs(v52:GetDescendants())

            while true do
                local v56

                v55, v56 = v53(v54, v55)

                if v55 == nil then
                    break
                end
                if (v56:IsA('Seat') or v56:IsA('VehicleSeat')) and v56.Occupant and (v56.Occupant:IsA('Humanoid') and game.Players:GetPlayerFromCharacter(v56.Occupant.Parent) == _LocalPlayer) then
                    v52:SetPrimaryPartCFrame(p51)

                    _TextLabel3.Text = 'Teleported to ' .. tostring(p51.Position)

                    print('Teleportation successful to ' .. tostring(p51.Position))

                    break
                end
            end
        else
            _TextLabel3.Text = 'Error: Car not found'

            print('Error: Car not found')
        end
    end)

    if not v57 then
        _TextLabel3.Text = 'Error: Teleportation failed'

        print('Teleportation error: ' .. tostring(v58))
    end
end
local function u69(p60)
    local u61 = _LocalPlayer
    local v62 = u61
    local u63 = u61.FindFirstChild(v62, 'Backpack')
    local v67, v68 = pcall(function()
        if u63 then
            local v64 = u63:FindFirstChild(p60)

            if v64 then
                local _Character = u61.Character

                if _Character then
                    _Character = u61.Character:FindFirstChildOfClass('Humanoid')
                end
                if _Character then
                    _Character:EquipTool(v64)
                    task.wait(0.2)

                    local v66 = game.Workspace:FindFirstChild('NPCs') and (game.Workspace.NPCs:FindFirstChild('Lamont Bell') and game.Workspace.NPCs['Lamont Bell']:FindFirstChild('UpperTorso'))

                    if v66 then
                        v66 = game.Workspace.NPCs['Lamont Bell'].UpperTorso:FindFirstChild('ProximityPrompt')
                    end
                    if v66 then
                        fireproximityprompt(v66)

                        _TextLabel3.Text = 'Sold: ' .. p60

                        print('Sold ' .. p60 .. ' to Lamont Bell')
                    else
                        _TextLabel3.Text = 'Error: Lamont Bell not found'

                        print('Error: Lamont Bell or ProximityPrompt not found')
                    end
                else
                    _TextLabel3.Text = 'Error: Character not loaded'

                    print('Error: Humanoid not found')
                end
            else
                _TextLabel3.Text = 'Error: ' .. p60 .. ' not found'

                print('Error: ' .. p60 .. ' not found in backpack')
            end
        else
            _TextLabel3.Text = 'Error: Backpack not found'

            print('Error: Backpack not found')
        end
    end)

    if not v67 then
        _TextLabel3.Text = 'Error: Failed to sell ' .. p60

        print('Error in equipItem: ' .. tostring(v68))
    end
end
local function u74()
    while u6 do
        local v70, v71, v72 = ipairs(u8)

        while true do
            local v73

            v72, v73 = v70(v71, v72)

            if v72 == nil or not u6 then
                break
            end

            u69(v73)
            task.wait(u9)
        end

        task.wait(0.1)
    end
end
local function v81(p75, p76, p77, p78)
    local _TextButton5 = Instance.new('TextButton')

    _TextButton5.Size = UDim2.new(0, 120, 0, 40)
    _TextButton5.Position = p76
    _TextButton5.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    _TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton5.Text = p77
    _TextButton5.Font = Enum.Font.GothamBold
    _TextButton5.Parent = _Frame2

    _TextButton5.MouseButton1Click:Connect(p78)
    _TextButton5.MouseEnter:Connect(function()
        _TextButton5:TweenSize(UDim2.new(0, 122, 0, 42), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

        _TextButton5.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    end)
    _TextButton5.MouseLeave:Connect(function()
        _TextButton5:TweenSize(UDim2.new(0, 120, 0, 40), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

        _TextButton5.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    end)

    local _UICorner13 = Instance.new('UICorner')

    _UICorner13.CornerRadius = UDim.new(0, 8)
    _UICorner13.Parent = _TextButton5

    print('Button created: ' .. p75)
end

v81('House1', UDim2.new(0, 10, 0, 10), 'House 1', function()
    local _LocalPlayer2 = game:GetService('Players').LocalPlayer
    local v83 = workspace:FindFirstChild(_LocalPlayer2.Name .. "'s Car")

    if v83 and (v83:IsA('Model') and v83.PrimaryPart) then
        local v84, v85, v86 = pairs(v83:GetDescendants())

        while true do
            local v87

            v86, v87 = v84(v85, v86)

            if v86 == nil then
                break
            end
            if (v87:IsA('Seat') or v87:IsA('VehicleSeat')) and v87.Occupant and (v87.Occupant:IsA('Humanoid') and game.Players:GetPlayerFromCharacter(v87.Occupant.Parent) == _LocalPlayer2) then
                v83:SetPrimaryPartCFrame(CFrame.new(1107.583, 5, 400.746))

                _TextLabel3.Text = 'Teleported to House 1'

                print('Teleportation successful to House 1')

                break
            end
        end
    else
        _TextLabel3.Text = 'Error: Car not found'

        print('Error: Car not found')
    end
end)
v81('House2', UDim2.new(0, 160, 0, 10), 'House 2', function()
    local _LocalPlayer3 = game:GetService('Players').LocalPlayer
    local v89 = workspace:FindFirstChild(_LocalPlayer3.Name .. "'s Car")

    if v89 and (v89:IsA('Model') and v89.PrimaryPart) then
        local v90, v91, v92 = pairs(v89:GetDescendants())

        while true do
            local v93

            v92, v93 = v90(v91, v92)

            if v92 == nil then
                break
            end
            if (v93:IsA('Seat') or v93:IsA('VehicleSeat')) and v93.Occupant and (v93.Occupant:IsA('Humanoid') and game.Players:GetPlayerFromCharacter(v93.Occupant.Parent) == _LocalPlayer3) then
                v89:SetPrimaryPartCFrame(CFrame.new(1033.13, 5, 208.062))

                _TextLabel3.Text = 'Teleported to House 2'

                print('Teleportation successful to House 2')

                break
            end
        end
    else
        _TextLabel3.Text = 'Error: Car not found'

        print('Error: Car not found')
    end
end)
v81('MarshmallowSeller', UDim2.new(0, 10, 0, 60), 'Marshmallow Seller', function()
    u59(CFrame.new(510.75, 3.485, 594.75))
end)
v81('SellMarshmallows', UDim2.new(0, 10, 0, 110), 'Sell Marshmallows', function()
    u6 = not u6

    if u6 then
        _TextLabel3.Text = 'Auto-sell enabled'

        print('Auto-sell enabled')
        task.spawn(u74)
    else
        _TextLabel3.Text = 'Auto-sell disabled'

        print('Auto-sell disabled')
    end
end)
v81('SpawnBike', UDim2.new(0, 160, 0, 110), 'Spawn Bike', function()
    local u94 = {
        'Spawn',
        'DirtBike',
    }
    local v95, v96 = pcall(function()
        game:GetService('ReplicatedStorage'):WaitForChild('RemoteEvents'):WaitForChild('Dealershipinteraction'):FireServer(unpack(u94))
    end)

    if v95 then
        _TextLabel3.Text = 'DirtBike spawned!'

        print('DirtBike spawned successfully')
    else
        _TextLabel3.Text = 'Error: Failed to spawn DirtBike'

        print('Error spawning DirtBike: ' .. tostring(v96))
    end
end)
v81('TPtoVehicle', UDim2.new(0, 160, 0, 160), 'TP to Vehicle', function()
    local v100, v101 = pcall(function()
        local v97 = workspace:FindFirstChild(_LocalPlayer.Name .. "'s Car")

        if v97 then
            local _DriveSeat = v97:FindFirstChild('DriveSeat')

            if _DriveSeat and _DriveSeat:IsA('VehicleSeat') then
                local v99 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

                v99:MoveTo(_DriveSeat.Position)
                _DriveSeat:Sit(v99.Humanoid)

                _TextLabel3.Text = 'Teleported to vehicle!'

                print('Teleported to vehicle successfully')
            else
                _TextLabel3.Text = 'Error: DriveSeat not found'

                print('Error: DriveSeat not found')
            end
        else
            _TextLabel3.Text = 'Error: Car not found'

            print('Error: Car not found')

            return
        end
    end)

    if not v100 then
        _TextLabel3.Text = 'Error: Failed to teleport to vehicle'

        print('Error teleporting to vehicle: ' .. tostring(v101))
    end
end)

local _TextButton6 = Instance.new('TextButton')

_TextButton6.Size = UDim2.new(0, 120, 0, 40)
_TextButton6.Position = UDim2.new(0, 10, 0, 160)
_TextButton6.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
_TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton6.Text = 'Close'
_TextButton6.Font = Enum.Font.GothamBold
_TextButton6.Parent = _Frame2

_TextButton6.MouseButton1Click:Connect(function()
    _Frame2.Visible = false
    u6 = false

    print('Marshmallow GUI closed')
end)
_TextButton6.MouseEnter:Connect(function()
    _TextButton6:TweenSize(UDim2.new(0, 122, 0, 42), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton6.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
end)
_TextButton6.MouseLeave:Connect(function()
    _TextButton6:TweenSize(UDim2.new(0, 120, 0, 40), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton6.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
end)

local _UICorner14 = Instance.new('UICorner')

_UICorner14.CornerRadius = UDim.new(0, 8)
_UICorner14.Parent = _TextButton6

print('Marshmallow Close Button created')
_Tool.Activated:Connect(function()
    local _Target = u23.Target

    if _Target and _Target:IsDescendantOf(workspace) then
        local _Model = _Target:FindFirstAncestorOfClass('Model')

        if _Model and _Players:GetPlayerFromCharacter(_Model) then
            warn('Impossible de supprimer un joueur.')

            return
        end

        _Target:Destroy()
        print('Deleted object: ' .. tostring(_Target))
    end
end)

local function u108(p106, p107)
    _TextLabel6.Text = p106

    if p107 then
        _TextLabel5.Text = p107
    end
end
local function u110(p109)
    _Frame7:TweenSize(UDim2.new(p109 / 100, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
end
local function u111()
    if not pcall(function()
        _VirtualInputManager:SendKeyEvent(true, 'E', false, game)
        task.wait(0.1)
        _VirtualInputManager:SendKeyEvent(false, 'E', false, game)
    end) then
        pcall(function()
            keypress(69)
            task.wait(0.1)
            keyrelease(69)
        end)
        pcall(function()
            keypress(69)
            task.wait(0.1)
            keyrelease(69)
        end)
    end
end
local function u115(p112)
    if u6 then
        u108('Error: Stop marshmallow selling first', '\u{26a0}\u{fe0f}')
        print('Error: Marshmallow selling active, cannot farm')

        return false
    end

    u108('EQUIP: ' .. p112, '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')

    local v113 = _LocalPlayer.Backpack:FindFirstChild(p112)

    if not v113 then
        u108('NO ' .. p112, '\u{26a0}\u{fe0f}')
        task.wait(1)

        return false
    end

    local _Humanoid = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):FindFirstChildOfClass('Humanoid')

    if not _Humanoid then
        return false
    end

    _Humanoid:EquipTool(v113)
    task.wait(0.5)

    return true
end
local function u118()
    task.spawn(function()
        while u7 do
            if not u115('Water') then
                u7 = false

                break
            end

            u108('USING WATER', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
            u111()

            for v116 = 25, 1, -1 do
                if not u7 then
                    break
                end

                u108('WAIT: ' .. v116 .. 's', '\u{23f1}\u{fe0f}')
                u110((25 - v116) * 4)
                task.wait(1)
            end

            if not u7 then
                break
            end
            if not u115('Sugar Block Bag') then
                u7 = false

                break
            end

            u108('USING SUGAR', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
            u111()
            task.wait(1)

            if not u7 then
                break
            end
            if not u115('Gelatin') then
                u7 = false

                break
            end

            u108('USING GELATIN', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
            u111()

            for v117 = 50, 1, -1 do
                if not u7 then
                    break
                end

                u108('WAIT: ' .. v117 .. 's', '\u{23f1}\u{fe0f}')
                u110((50 - v117) * 2)
                task.wait(1)
            end

            if not u7 then
                break
            end

            u108('FINISHING', '\u{2728}')
            u111()
            task.wait(1)

            if u115('Empty Bag') then
                u108('USING EMPTY BAG', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
                u111()
                task.wait(1)
            end

            u108('CYCLE DONE', '\u{2705}')
            u110(100)
            task.wait(1)
            u110(0)
        end

        u108('STOPPED', '\u{23f9}\u{fe0f}')
        u110(0)
    end)
end

_TextButton3.MouseEnter:Connect(function()
    _TextButton3:TweenSize(UDim2.new(0.5, -13, 0, 38), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton3.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
end)
_TextButton3.MouseLeave:Connect(function()
    _TextButton3:TweenSize(UDim2.new(0.5, -15, 0, 36), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton3.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
end)
_TextButton4.MouseEnter:Connect(function()
    _TextButton4:TweenSize(UDim2.new(0.5, -13, 0, 38), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton4.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
end)
_TextButton4.MouseLeave:Connect(function()
    _TextButton4:TweenSize(UDim2.new(0.5, -15, 0, 36), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton4.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
end)
_TextButton3.MouseButton1Click:Connect(function()
    if not u7 then
        if u6 then
            u108('Error: Stop marshmallow selling first', '\u{26a0}\u{fe0f}')
            print('Error: Marshmallow selling active, cannot start farming')

            return
        end

        u7 = true

        u108('STARTING...', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
        u118()
    end
end)
_TextButton4.MouseButton1Click:Connect(function()
    u7 = false

    u108('STOPPING...', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
end)
v81('SwitchToFASTHUB', UDim2.new(0, 160, 0, 60), 'FASTHUB Autofarm', function()
    _Frame2.Visible = false
    _Frame3.Visible = true
    u6 = false

    print('Switched to FASTHUB GUI')
end)

local _TextButton7 = Instance.new('TextButton')

_TextButton7.Size = UDim2.new(0.5, -15, 0, 36)
_TextButton7.Position = UDim2.new(0.5, 5, 1, -82)
_TextButton7.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton7.Text = 'Marshmallow GUI'
_TextButton7.Font = Enum.Font.GothamBold
_TextButton7.Parent = _Frame3

local _UICorner15 = Instance.new('UICorner')

_UICorner15.CornerRadius = UDim.new(0, 8)
_UICorner15.Parent = _TextButton7

_TextButton7.MouseButton1Click:Connect(function()
    _Frame3.Visible = false
    _Frame2.Visible = true
    u7 = false

    print('Switched to Marshmallow GUI')
end)
_TextButton7.MouseEnter:Connect(function()
    _TextButton7:TweenSize(UDim2.new(0.5, -13, 0, 38), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton7.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
end)
_TextButton7.MouseLeave:Connect(function()
    _TextButton7:TweenSize(UDim2.new(0.5, -15, 0, 36), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

    _TextButton7.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
end)

local function u122()
    local _Text = _TextBox.Text

    if _Text ~= u10 then
        _TextLabel2.Text = 'Invalid Key. Try again.'
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 0, 0)

        print('Invalid code entered: ' .. _Text)
    else
        _TextLabel2.Text = 'Code accepted! FASTHUB unlocked!'
        _TextLabel2.TextColor3 = Color3.fromRGB(0, 255, 0)

        print('Code accepted: ' .. _Text)

        _Frame.Visible = false
        _Frame2.Visible = true
        _Tool.Enabled = true
        _TextLabel3.Text = 'FASTHUB: Marshmallow GUI loaded'

        print('Marshmallow GUI activated')
    end
end

_TextButton.MouseButton1Click:Connect(u122)
_TextBox.FocusLost:Connect(function(p123)
    if p123 then
        u122()
    end
end)
_UserInputService.InputBegan:Connect(function(p124, p125)
    if not p125 then
        if p124.KeyCode ~= Enum.KeyCode.T then
            if p124.KeyCode == Enum.KeyCode.Y and _Frame3.Visible then
                _Frame3.Visible = not _Frame3.Visible

                if not _Frame3.Visible then
                    u7 = false
                end

                print('FASTHUB GUI toggled: ' .. (_Frame3.Visible and 'Visible' or 'Hidden'))
            end
        elseif _Frame2.Visible then
            _Frame2.Visible = not _Frame2.Visible

            if not _Frame2.Visible then
                u6 = false
            end

            print('Marshmallow GUI toggled: ' .. (_Frame2.Visible and 'Visible' or 'Hidden'))
        end
    end
end)
_LocalPlayer.Idled:Connect(function()
    _VirtualInputManager:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    _VirtualInputManager:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)
print('FASTHUB GUI loaded!')
print('Code Entry GUI Visible: ' .. tostring(_Frame.Visible))
print('Marshmallow GUI Visible: ' .. tostring(_Frame2.Visible))
print('FASTHUB GUI Visible: ' .. tostring(_Frame3.Visible))

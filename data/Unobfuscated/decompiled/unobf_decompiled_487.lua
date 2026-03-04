
if game.PlaceId ~= 10449761463 and (game.placeId ~= 130818724007978 and game.placeId ~= 131048399685555) then
    wait(0.1)
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'Uh oh',
        Text = "Combat gui won't work properly in this game",
        Duration = 2,
    })

    return
end

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')
local _TextButton3 = Instance.new('TextButton')
local _TextButton4 = Instance.new('TextButton')
local _ImageButton = Instance.new('ImageButton')
local _Frame2 = Instance.new('Frame')
local _TextBox = Instance.new('TextBox')
local _TextBox2 = Instance.new('TextBox')
local _TextBox3 = Instance.new('TextBox')
local _UICorner = Instance.new('UICorner')
local _TextLabel2 = Instance.new('TextLabel')
local _TextLabel3 = Instance.new('TextLabel')
local _TextButton5 = Instance.new('TextButton')

task.wait(0.9)
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Note',
    Text = 'Remember to setup the script before using (or default setup)',
    Duration = 3,
})

function Callback(p17)
    if p17 == 'Yes' then
        local _Players = game:GetService('Players')
        local _RunService = game:GetService('RunService')
        local _LocalPlayer = _Players.LocalPlayer

        game.Players.LocalPlayer:GetMouse()

        local u21 = false
        local u22 = 0.16
        local v23 = game:GetService('Players').LocalPlayer:GetMouse()
        local u24 = true

        getgenv().Key = 'c'

        function FindNearestEnemy()
            local _huge = math.huge
            local v26 = Vector2.new(game:GetService('GuiService'):GetScreenResolution().X / 2, game:GetService('GuiService'):GetScreenResolution().Y / 2)
            local v27, v28, v29 = ipairs(game:GetService('Players'):GetPlayers())
            local v30 = nil

            while true do
                local v31

                v29, v31 = v27(v28, v29)

                if v29 == nil then
                    break
                end
                if v31 ~= _LocalPlayer then
                    local _Character = v31.Character

                    if _Character and (_Character:FindFirstChild('HumanoidRootPart') and _Character.Humanoid.Health > 0) then
                        local v33, v34 = game:GetService('Workspace').CurrentCamera:WorldToViewportPoint(_Character.HumanoidRootPart.Position)

                        if v34 then
                            local _Magnitude = (v26 - Vector2.new(v33.X, v33.Y)).Magnitude

                            if _Magnitude < _huge then
                                v30 = _Character.HumanoidRootPart
                                _huge = _Magnitude
                            end
                        end
                    end
                end
            end

            local _Live = game:GetService('Workspace'):FindFirstChild('Live')

            if _Live then
                local _WeakestDummy = _Live:FindFirstChild('Weakest Dummy')

                if _WeakestDummy and _WeakestDummy:FindFirstChild('HumanoidRootPart') then
                    local v38, v39 = game:GetService('Workspace').CurrentCamera:WorldToViewportPoint(_WeakestDummy.HumanoidRootPart.Position)

                    if v39 and (v26 - Vector2.new(v38.X, v38.Y)).Magnitude < _huge then
                        v30 = _WeakestDummy.HumanoidRootPart
                    end
                end
            end

            return v30
        end

        local u40 = nil

        _RunService.Heartbeat:Connect(function()
            if u21 == true and u40 then
                local _CurrentCamera = workspace.CurrentCamera

                _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.p, u40.Position + u40.Velocity * u22)
            end
        end)
        v23.KeyDown:Connect(function(p42)
            if p42 == getgenv().Key then
                u24 = not u24

                if u24 then
                    u40 = FindNearestEnemy()
                    u21 = true
                elseif u40 ~= nil then
                    u40 = nil
                    u21 = false
                end
            end
        end)

        local _ScreenGui2 = Instance.new('ScreenGui')

        _ScreenGui2.Name = 'RandomParentName'
        _ScreenGui2.Parent = game.CoreGui

        local _Frame3 = Instance.new('Frame')
        local _UICorner2 = Instance.new('UICorner')
        local _TextButton6 = Instance.new('TextButton')

        Instance.new('UICorner')

        _Frame3.Parent = _ScreenGui2
        _Frame3.BackgroundColor3 = Color3.fromRGB(43, 43, 43)
        _Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame3.BorderSizePixel = 0
        _Frame3.Position = UDim2.new(0.133798108, 0, 0.20107238, 0)
        _Frame3.Size = UDim2.new(0, 132, 0, 60)
        _Frame3.Active = true
        _Frame3.Draggable = true

        local function v47()
            _Frame3.Position = UDim2.new(0.63, -_Frame3.AbsoluteSize.X / 2, 0.2, -_Frame3.AbsoluteSize.Y / 2)
        end

        v47()

        local v48 = _Frame3

        _Frame3.GetPropertyChangedSignal(v48, 'AbsoluteSize'):Connect(v47)

        _UICorner2.Parent = _Frame3
        _TextButton6.Parent = _Frame3
        _TextButton6.BackgroundColor3 = Color3.fromRGB(43, 43, 43)
        _TextButton6.BackgroundTransparency = 5
        _TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton6.BorderSizePixel = 0
        _TextButton6.Position = UDim2.new(0.13, 0, 0.21971429, 0)
        _TextButton6.Size = UDim2.new(0, 100, 0, 32)
        _TextButton6.Font = Enum.Font.GothamBold
        _TextButton6.Text = 'Press to enable Camlock'
        _TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton6.TextScaled = true
        _TextButton6.TextWrapped = true

        local u49 = true

        _TextButton6.MouseButton1Click:Connect(function()
            u49 = not u49

            if u49 then
                _TextButton6.Text = 'Camlock Disabled'
                u21 = false
                u40 = nil
            else
                _TextButton6.Text = 'Camlock Enabled'
                u21 = true
                u40 = FindNearestEnemy()
            end
        end)
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Made by notpaki',
            Text = 'Thanks for using Combat Gui',
            Duration = 2.6,
        })
    else
        local _ = not (p17 == 'No')
    end
end

local _BindableFunction = Instance.new('BindableFunction')

_BindableFunction.OnInvoke = Callback

game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Hey',
    Text = 'Do you want to execute Camlock script?',
    Duration = 85,
    Button1 = 'Yes',
    Button2 = 'No',
    Callback = _BindableFunction,
})

_ScreenGui.Name = 'AutoBlock'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Name = 'MainFrame'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0, 15, 0, 100)
_Frame.Size = UDim2.new(0, 250, 0, 140)
_Frame.Active = true
_Frame.Draggable = true
_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _Frame
_TextLabel.Name = 'Title'
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
_TextLabel.BorderSizePixel = 0
_TextLabel.Size = UDim2.new(1, 0, 0, 35)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.Text = 'TSB | Combat Gui'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 17
_UICorner:Clone().Parent = _TextLabel
_TextButton.Name = 'OpenCloseButton'
_TextButton.Parent = _TextLabel
_TextButton.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(1, -31.5, 0.005, 0)
_TextButton.Size = UDim2.new(0, 30.6, 0.955, 0)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.Text = '-'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 19
_UICorner:Clone().Parent = _TextButton
_TextLabel2.Name = 'text'
_TextLabel2.Parent = _Frame
_TextLabel2.Text = 'Auto Block'
_TextLabel2.TextSize = 18
_TextLabel2.Position = UDim2.new(0.5, 0, 0.6, -40)
_TextLabel2.TextColor3 = Color3.fromRGB(80, 80, 80)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel3.Name = 'text2'
_TextLabel3.Parent = _Frame
_TextLabel3.Text = 'Counter Notifier'
_TextLabel3.TextSize = 18
_TextLabel3.Position = UDim2.new(0.5, 0, 0.6, 10)
_TextLabel3.TextColor3 = Color3.fromRGB(80, 80, 80)
_TextLabel3.Font = Enum.Font.Gotham
_TextButton2.Name = 'EnableButton'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.14, 0, 0.6, -30)
_TextButton2.Size = UDim2.new(0.7, 0, 0, 33)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.Text = 'Press to enable Auto Block'
_TextButton2.TextColor3 = Color3.fromRGB(250, 250, 250)
_TextButton2.TextScaled = true
_UICorner:Clone().Parent = _TextButton2
_TextButton3.Name = 'EnableButton2'
_TextButton3.Parent = _Frame
_TextButton3.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_TextButton3.BorderSizePixel = 0
_TextButton3.Position = UDim2.new(0.14, 0, 0.6, 20)
_TextButton3.Size = UDim2.new(0.7, 0, 0, 33)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.Text = 'Press to enable Counter Notifier'
_TextButton3.TextColor3 = Color3.fromRGB(250, 250, 250)
_TextButton3.TextScaled = true
_UICorner:Clone().Parent = _TextButton3
_ImageButton.Name = 'SettingsButton'
_ImageButton.Parent = _Frame
_ImageButton.BackgroundTransparency = 1
_ImageButton.Position = UDim2.new(1, -25, 0.8, 0)
_ImageButton.Size = UDim2.new(0, 21, 0, 21)
_ImageButton.Image = 'rbxassetid://10734950309'
_Frame2.Name = 'SettingsFrame'
_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame2.BorderSizePixel = 0
_Frame2.Position = UDim2.new(1, 5, 0, 126)
_Frame2.Size = UDim2.new(0, 0, 0, 0)
_Frame2.Visible = false
_UICorner:Clone().Parent = _Frame2

local _ImageButton2 = Instance.new('ImageButton')

_ImageButton2.Name = 'NewButton'
_ImageButton2.Parent = _Frame
_ImageButton2.BackgroundTransparency = 1
_ImageButton2.Position = UDim2.new(1, -26, 0.6, 0)
_ImageButton2.Size = UDim2.new(0, 21, 0, 21)
_ImageButton2.Image = 'rbxassetid://10734943448'

local _Frame4 = Instance.new('Frame')

_Frame4.Name = 'NewFrame'
_Frame4.Parent = _Frame
_Frame4.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame4.BorderSizePixel = 0
_Frame4.Position = UDim2.new(1, 5, 0, 90)
_Frame4.Size = UDim2.new(0, 0, 0, 0)
_Frame4.Visible = false
_UICorner:Clone().Parent = _Frame4

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Name = 'NL'
_TextLabel4.Parent = _Frame4
_TextLabel4.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel4.BorderSizePixel = 0
_TextLabel4.Position = UDim2.new(0.81, 0, 0.05, 0)
_TextLabel4.Size = UDim2.new(0.01, 0, 0, 1)
_TextLabel4.Font = Enum.Font.Gotham
_TextLabel4.Text = 'Main features'
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.TextSize = 12
_TextLabel4.TextScaled = false

local _ImageButton3 = Instance.new('ImageButton')

_ImageButton3.Name = 'NewButton1'
_ImageButton3.Parent = _Frame
_ImageButton3.BackgroundTransparency = 1
_ImageButton3.Position = UDim2.new(1, -26, 0.4, 0)
_ImageButton3.Size = UDim2.new(0, 21, 0, 21)
_ImageButton3.Image = 'rbxassetid://10709818399'

local _Frame5 = Instance.new('Frame')

_Frame5.Name = 'NewFrame1'
_Frame5.Parent = _Frame
_Frame5.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame5.BorderSizePixel = 0
_Frame5.Position = UDim2.new(1, 5, 0, 62)
_Frame5.Size = UDim2.new(0, 0, 0, 0)
_Frame5.Visible = false
_UICorner:Clone().Parent = _Frame5

local _TextLabel5 = Instance.new('TextLabel')

_TextLabel5.Name = 'NL1'
_TextLabel5.Parent = _Frame5
_TextLabel5.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel5.BorderSizePixel = 0
_TextLabel5.Position = UDim2.new(0.5, 0, 0.08, 0)
_TextLabel5.Size = UDim2.new(0.01, 0, 0, 1)
_TextLabel5.Font = Enum.Font.Gotham
_TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.TextSize = 14
_TextLabel5.TextScaled = false
_TextBox.Name = 'TextBox1'
_TextBox.Parent = _Frame2
_TextBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_TextBox.BorderSizePixel = 0
_TextBox.Position = UDim2.new(0.05, 0, 0.06, 0)
_TextBox.Size = UDim2.new(0.9, 0, 0, 25)
_TextBox.Font = Enum.Font.Gotham
_TextBox.PlaceholderText = 'Auto Block (Close range moves)'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.TextScaled = true
_UICorner:Clone().Parent = _TextBox
_TextBox2.Name = 'TextBox2'
_TextBox2.Parent = _Frame2
_TextBox2.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_TextBox2.BorderSizePixel = 0
_TextBox2.Position = UDim2.new(0.05, 0, 0.31, 0)
_TextBox2.Size = UDim2.new(0.9, 0, 0, 25)
_TextBox2.Font = Enum.Font.Gotham
_TextBox2.PlaceholderText = 'Auto Block (Long range moves)'
_TextBox2.Text = ''
_TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox2.TextScaled = true
_UICorner:Clone().Parent = _TextBox2
_TextBox3.Name = 'TextBox3'
_TextBox3.Parent = _Frame2
_TextBox3.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_TextBox3.BorderSizePixel = 0
_TextBox3.Position = UDim2.new(0.05, 0, 0.56, 0)
_TextBox3.Size = UDim2.new(0.9, 0, 0, 25)
_TextBox3.Font = Enum.Font.Gotham
_TextBox3.PlaceholderText = 'Counter Notifier range'
_TextBox3.Text = ''
_TextBox3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox3.TextScaled = true
_UICorner:Clone().Parent = _TextBox3
_TextButton5.Name = 'sb'
_TextButton5.Parent = _Frame2
_TextButton5.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton5.BorderSizePixel = 0
_TextButton5.Position = UDim2.new(0.237, 0, 0.81, 0)
_TextButton5.Size = UDim2.new(0.5, 0, 0, 25)
_TextButton5.Font = Enum.Font.Gotham
_TextButton5.Text = 'Setup default settings'
_TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton5.TextSize = 14
_TextButton5.TextScaled = true
_UICorner:Clone().Parent = _TextButton5

local _TextButton7 = Instance.new('TextButton')

_TextButton7.Name = 'ToggleButton'
_TextButton7.Parent = _Frame4
_TextButton7.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton7.BorderSizePixel = 0
_TextButton7.Position = UDim2.new(0.12, 0, 0.45, 0)
_TextButton7.Size = UDim2.new(0.075, 0, 0, 23)
_TextButton7.Text = ''
_TextButton7.TextScaled = true
_UICorner:Clone().Parent = _TextButton7

local _TextLabel6 = Instance.new('TextLabel')

_TextLabel6.Name = 'Label'
_TextLabel6.Parent = _Frame4
_TextLabel6.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel6.BorderSizePixel = 0
_TextLabel6.Position = UDim2.new(0.155, 0, 0.38, 0)
_TextLabel6.Size = UDim2.new(0.01, 0, 0, 1)
_TextLabel6.Font = Enum.Font.Gotham
_TextLabel6.Text = 'M1 after blocking'
_TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel6.TextSize = 9

local _TextButton8 = Instance.new('TextButton')

_TextButton8.Name = 'ToggleButton'
_TextButton8.Parent = _Frame4
_TextButton8.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton8.BorderSizePixel = 0
_TextButton8.Position = UDim2.new(0.12, 0, 0.181, 0)
_TextButton8.Size = UDim2.new(0.075, 0, 0, 23)
_TextButton8.Text = ''
_TextButton8.TextScaled = true
_UICorner:Clone().Parent = _TextButton8

local _TextButton9 = Instance.new('TextButton')

_TextButton9.Name = 'LBut'
_TextButton9.Parent = _Frame4
_TextButton9.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton9.BorderSizePixel = 0
_TextButton9.Position = UDim2.new(0.3, 0, 0.181, 0)
_TextButton9.Size = UDim2.new(0.075, 0, 0, 23)
_TextButton9.Text = ''
_TextButton9.TextScaled = true
_UICorner:Clone().Parent = _TextButton9

local _TextBox4 = Instance.new('TextBox')

_TextBox4.Name = 'TextBox4'
_TextBox4.Parent = _Frame4
_TextBox4.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_TextBox4.BorderSizePixel = 0
_TextBox4.Position = UDim2.new(0.42, 0, 0.19, 0)
_TextBox4.Size = UDim2.new(0.25, 0, 0, 19)
_TextBox4.Font = Enum.Font.Gotham
_TextBox4.PlaceholderText = 'Message after baiting'
_TextBox4.Text = 'Simon says counter'
_TextBox4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox4.TextScaled = true
_UICorner:Clone().Parent = _TextBox4

local _TextLabel7 = Instance.new('TextLabel')

_TextLabel7.Name = 'Label'
_TextLabel7.Parent = _Frame4
_TextLabel7.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel7.BorderSizePixel = 0
_TextLabel7.Position = UDim2.new(0.145, 0, 0.115, 0)
_TextLabel7.Size = UDim2.new(0.01, 0, 0, 1)
_TextLabel7.Font = Enum.Font.Gotham
_TextLabel7.Text = 'Counter bait'
_TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel7.TextSize = 10
_TextLabel7.TextScaled = false

local _TextLabel8 = Instance.new('TextLabel')

_TextLabel8.Name = 'L'
_TextLabel8.Parent = _Frame4
_TextLabel8.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel8.BorderSizePixel = 0
_TextLabel8.Position = UDim2.new(0.348, 0, 0.115, 0)
_TextLabel8.Size = UDim2.new(0.01, 0, 0, 1)
_TextLabel8.Font = Enum.Font.Gotham
_TextLabel8.Text = 'L emote'
_TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel8.TextSize = 10
_TextLabel8.TextScaled = false

local _TextButton10 = Instance.new('TextButton')

_TextButton10.Name = 'ToggleButton2'
_TextButton10.Parent = _Frame4
_TextButton10.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
_TextButton10.BorderSizePixel = 0
_TextButton10.Position = UDim2.new(0.12, 0, 0.745, 0)
_TextButton10.Size = UDim2.new(0.075, 0, 0, 23)
_TextButton10.Text = ''
_TextButton10.TextScaled = true
_UICorner:Clone().Parent = _TextButton10

local _TextLabel9 = Instance.new('TextLabel')

_TextLabel9.Name = 'Label'
_TextLabel9.Parent = _Frame4
_TextLabel9.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel9.BorderSizePixel = 0
_TextLabel9.Position = UDim2.new(0.14, 0, 0.66, 0)
_TextLabel9.Size = UDim2.new(0.07, 0, 0, 1)
_TextLabel9.Font = Enum.Font.Gotham
_TextLabel9.Text = 'Death counter notifer'
_TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel9.TextSize = 9
_TextLabel9.TextScaled = false

local _TextLabel10 = Instance.new('TextLabel')

_TextLabel10.Name = 'Label'
_TextLabel10.Parent = _Frame4
_TextLabel10.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel10.BorderSizePixel = 0
_TextLabel10.Position = UDim2.new(0.4, 0, 0.388, 0)
_TextLabel10.Size = UDim2.new(0.07, 0, 0, 1)
_TextLabel10.Font = Enum.Font.Gotham
_TextLabel10.Text = 'Auto Counter M1'
_TextLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel10.TextSize = 9
_TextLabel10.TextScaled = false

local _TextButton11 = Instance.new('TextButton')

_TextButton11.Name = 'AutoCounter'
_TextButton11.Parent = _Frame4
_TextButton11.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton11.BorderSizePixel = 0
_TextButton11.Position = UDim2.new(0.4, 0, 0.45, 0)
_TextButton11.Size = UDim2.new(0.075, 0, 0, 23)
_TextButton11.Text = ''
_TextButton11.TextScaled = true
_UICorner:Clone().Parent = _TextButton11

local _TextButton12 = Instance.new('TextButton')

_TextButton12.Parent = _Frame4
_TextButton12.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton12.BorderSizePixel = 0
_TextButton12.Position = UDim2.new(0.64, 0, 0.45, 0)
_TextButton12.Size = UDim2.new(0.075, 0, 0, 23)
_TextButton12.Text = ''
_UICorner:Clone().Parent = _TextButton12

local _TextLabel11 = Instance.new('TextLabel')

_TextLabel11.Parent = _Frame4
_TextLabel11.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel11.BorderSizePixel = 0
_TextLabel11.Position = UDim2.new(0.64, 0, 0.388, 0)
_TextLabel11.Size = UDim2.new(0.07, 0, 0, 1)
_TextLabel11.Font = Enum.Font.Gotham
_TextLabel11.Text = 'M1 Reach'
_TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel11.TextSize = 9

local _TextButton13 = Instance.new('TextButton')

_TextButton13.Parent = _Frame4
_TextButton13.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton13.BorderSizePixel = 0
_TextButton13.Position = UDim2.new(0.43, 0, 0.745, 0)
_TextButton13.Size = UDim2.new(0.075, 0, 0, 23)
_TextButton13.Text = ''
_UICorner:Clone().Parent = _TextButton13

local _TextLabel12 = Instance.new('TextLabel')

_TextLabel12.Parent = _Frame4
_TextLabel12.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel12.BorderSizePixel = 0
_TextLabel12.Position = UDim2.new(0.44, 0, 0.67, 0)
_TextLabel12.Size = UDim2.new(0.07, 0, 0, 1)
_TextLabel12.Font = Enum.Font.Gotham
_TextLabel12.Text = 'M1 reset [Endlag]'
_TextLabel12.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel12.TextSize = 9
_TextLabel12.TextScaled = false

local _TextButton14 = Instance.new('TextButton')

_TextButton14.Parent = _Frame4
_TextButton14.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton14.BorderSizePixel = 0
_TextButton14.Position = UDim2.new(0.732, 0, 0.745, 0)
_TextButton14.Size = UDim2.new(0.075, 0, 0, 23)
_TextButton14.Text = ''
_UICorner:Clone().Parent = _TextButton14

local _TextLabel13 = Instance.new('TextLabel')

_TextLabel13.Parent = _Frame4
_TextLabel13.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel13.BorderSizePixel = 0
_TextLabel13.Position = UDim2.new(0.75, 0, 0.67, 0)
_TextLabel13.Size = UDim2.new(0.07, 0, 0, 1)
_TextLabel13.Font = Enum.Font.Gotham
_TextLabel13.Text = 'Anti death counter'
_TextLabel13.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel13.TextSize = 9
_TextLabel13.TextScaled = false

local _Frame6 = Instance.new('Frame')

_Frame6.Parent = _Frame5
_Frame6.Size = UDim2.new(0, 1, 0.7, 0)
_Frame6.Position = UDim2.new(0.8, 0, 0.16, 0)
_Frame6.BackgroundColor3 = Color3.fromRGB(250, 250, 250)
_Frame6.BorderSizePixel = 0
_Frame6.BackgroundTransparency = 0.6
_UICorner:Clone().Parent = _Frame6

local _ImageButton4 = Instance.new('ImageButton')

_ImageButton4.Parent = _Frame5
_ImageButton4.BackgroundTransparency = 1
_ImageButton4.Position = UDim2.new(1, -43.1, 0.25, 0)
_ImageButton4.Size = UDim2.new(0, 27, 0, 27)
_ImageButton4.Image = 'rbxassetid://10734886004'

local _ImageButton5 = Instance.new('ImageButton')

_ImageButton5.Parent = _Frame5
_ImageButton5.BackgroundTransparency = 1
_ImageButton5.Position = UDim2.new(1, -43.1, 0.55, 0)
_ImageButton5.Size = UDim2.new(0, 28, 0, 28)
_ImageButton5.Image = 'rbxassetid://10734950020'

local _TextButton15 = Instance.new('TextButton')
local _UICorner3 = Instance.new('UICorner')

_TextButton15.Parent = _Frame5
_TextButton15.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton15.BorderSizePixel = 0
_TextButton15.Position = UDim2.new(0.01, 0, 0.25, 0)
_TextButton15.Size = UDim2.new(0.2, 0, 0, 23)
_TextButton15.Text = 'Mountain'
_TextButton15.TextColor3 = Color3.fromRGB(240, 240, 240)
_TextButton15.TextScaled = true
_UICorner3.Parent = _TextButton15
_UICorner3.CornerRadius = UDim.new(0, 6)

_TextButton15.MouseButton1Click:Connect(function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-59, 653, -381)
end)

local _TextButton16 = Instance.new('TextButton')
local _UICorner4 = Instance.new('UICorner')

_TextButton16.Parent = _Frame5
_TextButton16.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton16.BorderSizePixel = 0
_TextButton16.Position = UDim2.new(0.31, 0, 0.25, 0)
_TextButton16.Size = UDim2.new(0.2, 0, 0, 23)
_TextButton16.Text = 'Death Counter'
_TextButton16.TextColor3 = Color3.fromRGB(240, 240, 240)
_TextButton16.TextScaled = true
_UICorner4.Parent = _TextButton16
_UICorner4.CornerRadius = UDim.new(0, 6)

_TextButton16.MouseButton1Click:Connect(function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-66, 29, 20348)
end)

local _TextButton17 = Instance.new('TextButton')
local _UICorner5 = Instance.new('UICorner')

_TextButton17.Parent = _Frame5
_TextButton17.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton17.BorderSizePixel = 0
_TextButton17.Position = UDim2.new(0.59, 0, 0.25, 0)
_TextButton17.Size = UDim2.new(0.2, 0, 0, 23)
_TextButton17.Text = 'Atomic'
_TextButton17.TextColor3 = Color3.fromRGB(240, 240, 240)
_TextButton17.TextScaled = true
_UICorner5.Parent = _TextButton17
_UICorner5.CornerRadius = UDim.new(0, 6)

_TextButton17.MouseButton1Click:Connect(function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1070, 133, 23006)
end)

local _TextButton18 = Instance.new('TextButton')
local _UICorner6 = Instance.new('UICorner')

_TextButton18.Parent = _Frame5
_TextButton18.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton18.BorderSizePixel = 0
_TextButton18.Position = UDim2.new(0.01, 0, 0.52, 0)
_TextButton18.Size = UDim2.new(0.2, 0, 0, 23)
_TextButton18.Text = 'Baseplate'
_TextButton18.TextColor3 = Color3.fromRGB(240, 240, 240)
_TextButton18.TextScaled = true
_UICorner6.Parent = _TextButton18
_UICorner6.CornerRadius = UDim.new(0, 6)

_TextButton18.MouseButton1Click:Connect(function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(992, 20, 22952)
end)

local _TextButton19 = Instance.new('TextButton')
local _UICorner7 = Instance.new('UICorner')

_TextButton19.Parent = _Frame5
_TextButton19.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton19.BorderSizePixel = 0
_TextButton19.Position = UDim2.new(0.31, 0, 0.52, 0)
_TextButton19.Size = UDim2.new(0.2, 0, 0, 23)
_TextButton19.Text = 'Baseplate 2'
_TextButton19.TextColor3 = Color3.fromRGB(240, 240, 240)
_TextButton19.TextScaled = true
_UICorner7.Parent = _TextButton19
_UICorner7.CornerRadius = UDim.new(0, 6)

_TextButton19.MouseButton1Click:Connect(function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1065, 406, 22992)
end)

local _TextButton20 = Instance.new('TextButton')
local _UICorner8 = Instance.new('UICorner')

_TextButton20.Parent = _Frame5
_TextButton20.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton20.BorderSizePixel = 0
_TextButton20.Position = UDim2.new(0.59, 0, 0.52, 0)
_TextButton20.Size = UDim2.new(0.2, 0, 0, 23)
_TextButton20.Text = 'Middle Map'
_TextButton20.TextColor3 = Color3.fromRGB(240, 240, 240)
_TextButton20.TextScaled = true
_UICorner8.Parent = _TextButton20
_UICorner8.CornerRadius = UDim.new(0, 6)

_TextButton20.MouseButton1Click:Connect(function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(149, 441, 26)
end)

local _TextLabel14 = Instance.new('TextLabel')

_TextLabel14.Name = 'StunL'
_TextLabel14.Parent = _Frame5
_TextLabel14.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel14.BorderSizePixel = 0
_TextLabel14.Position = UDim2.new(0.06, 0, 0.16, 0)
_TextLabel14.Size = UDim2.new(0.07, 0, 0, 1)
_TextLabel14.Font = Enum.Font.Gotham
_TextLabel14.Text = 'No Stun'
_TextLabel14.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel14.TextSize = 10

local _TextButton21 = Instance.new('TextButton')

_TextButton21.Name = 'Stun'
_TextButton21.Parent = _Frame5
_TextButton21.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton21.BorderSizePixel = 0
_TextButton21.Position = UDim2.new(0.05, 0, 0.25, 0)
_TextButton21.Size = UDim2.new(0.075, 0, 0, 23)
_TextButton21.Text = ''
_UICorner:Clone().Parent = _TextButton21

local _TextButton22 = Instance.new('TextButton')

_TextButton22.Name = 'Void'
_TextButton22.Parent = _Frame5
_TextButton22.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton22.BorderSizePixel = 0
_TextButton22.Position = UDim2.new(0.25, 0, 0.25, 0)
_TextButton22.Size = UDim2.new(0.075, 0, 0, 23)
_TextButton22.Text = ''
_UICorner:Clone().Parent = _TextButton22

local _TextLabel15 = Instance.new('TextLabel')

_TextLabel15.Parent = _Frame5
_TextLabel15.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextLabel15.BorderSizePixel = 0
_TextLabel15.Position = UDim2.new(0.25, 0, 0.16, 0)
_TextLabel15.Size = UDim2.new(0.07, 0, 0, 1)
_TextLabel15.Font = Enum.Font.Gotham
_TextLabel15.Text = 'No Fatigue'
_TextLabel15.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel15.TextSize = 10

local _TextButton23 = Instance.new('TextButton')
local _UICorner9 = Instance.new('UICorner')

_TextButton23.Parent = _Frame5
_TextButton23.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton23.BorderSizePixel = 0
_TextButton23.Position = UDim2.new(0.4, 0, 0.25, 0)
_TextButton23.Size = UDim2.new(0.2, 0, 0, 23)
_TextButton23.Text = 'Void Script'
_TextButton23.TextColor3 = Color3.fromRGB(240, 240, 240)
_TextButton23.TextScaled = true
_UICorner9.Parent = _TextButton23
_UICorner9.CornerRadius = UDim.new(0, 6)

_TextButton23.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet('https://pastefy.app/zV3ruT7F/raw'))()
end)

local u95 = nil

_Frame6.Visible = true
_TextButton15.Visible = false
_TextButton16.Visible = false
_TextButton17.Visible = false
_TextButton18.Visible = false
_TextButton19.Visible = false
_TextButton20.Visible = false
_TextButton21.Visible = false
_TextButton22.Visible = false
_TextLabel5.Visible = true
_TextLabel15.Visible = false
_TextButton23.Visible = false
_TextLabel14.Visible = false
_TextLabel5.Text = 'Other features'

_ImageButton4.MouseButton1Click:Connect(function()
    u95 = 1
    _TextButton15.Visible = true
    _TextButton16.Visible = true
    _TextButton17.Visible = true
    _TextButton18.Visible = true
    _TextButton19.Visible = true
    _TextButton20.Visible = true
    _TextButton22.Visible = false
    _TextButton21.Visible = false
    _TextLabel15.Visible = false
    _TextButton23.Visible = false
    _TextLabel14.Visible = false
    _TextLabel5.Text = 'Teleport'
end)
_ImageButton5.MouseButton1Click:Connect(function()
    u95 = 2
    _TextButton15.Visible = false
    _TextButton16.Visible = false
    _TextButton18.Visible = false
    _TextButton17.Visible = false
    _TextButton19.Visible = false
    _TextButton20.Visible = false
    _TextButton21.Visible = true
    _TextButton22.Visible = true
    _TextLabel15.Visible = true
    _TextLabel14.Visible = true
    _TextButton23.Visible = true
    _TextLabel5.Text = 'Misc'
end)

local u96 = true

_TextButton.MouseButton1Click:Connect(function()
    u96 = not u96

    if u96 then
        _Frame:TweenSize(UDim2.new(0, 250, 0, 140), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3, true)
        wait(0.29)

        _TextButton2.Visible = true
        _TextButton3.Visible = true
        _TextButton4.Visible = true
        _ImageButton.Visible = true
        _ImageButton2.Visible = true
        _ImageButton3.Visible = true
        _TextLabel2.Visible = true
        _TextLabel3.Visible = true
    else
        _Frame:TweenSize(UDim2.new(0, 250, 0, 35), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.3, true)
        wait(0.05)

        _TextButton2.Visible = false
        _TextButton3.Visible = false
        _TextButton4.Visible = false
        _ImageButton.Visible = false
        _ImageButton2.Visible = false
        _ImageButton3.Visible = false
        _TextLabel2.Visible = false
        _TextLabel3.Visible = false

        if _Frame2.Visible then
            _TextButton5.Visible = false
            _TextBox.Visible = false
            _TextBox2.Visible = false
            _TextBox3.Visible = false

            _Frame2:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
                _Frame2.Visible = false
            end)
        end
        if _Frame4.Visible then
            _TextLabel6.Visible = false
            _TextLabel7.Visible = false
            _TextLabel10.Visible = false
            _TextLabel4.Visible = false
            _TextLabel9.Visible = false
            _TextLabel8.Visible = false
            _TextButton9.Visible = false
            _TextButton7.Visible = false
            _TextButton8.Visible = false
            _TextLabel11.Visible = false
            _TextButton12.Visible = false
            _TextLabel12.Visible = false
            _TextButton13.Visible = false
            _TextButton14.Visible = false
            _TextLabel13.Visible = false
            _TextButton10.Visible = false
            _TextButton11.Visible = false
            _TextBox4.Visible = false

            _Frame4:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
                _Frame4.Visible = false
            end)
        end
        if _Frame5.Visible then
            _TextLabel5.Visible = false
            _Frame6.Visible = false
            _ImageButton4.Visible = false
            _ImageButton5.Visible = false
            _TextButton15.Visible = false
            _TextButton16.Visible = false
            _TextButton17.Visible = false
            _TextButton18.Visible = false
            _TextButton19.Visible = false
            _TextButton20.Visible = false
            _TextLabel15.Visible = false
            _TextLabel14.Visible = false
            _TextButton22.Visible = false
            _TextButton21.Visible = false
            _TextButton23.Visible = false

            _Frame5:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
                _Frame5.Visible = false
            end)
        end
    end

    _TextButton.Text = u96 and '-' or '+'
end)
_ImageButton.MouseButton1Click:Connect(function()
    if _Frame2.Visible then
        _TextButton5.Visible = false
        _TextBox.Visible = false
        _TextBox2.Visible = false
        _TextBox3.Visible = false

        _Frame2:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
            _Frame2.Visible = false
        end)
    else
        if _Frame4.Visible then
            _TextLabel6.Visible = false
            _TextLabel7.Visible = false
            _TextLabel9.Visible = false
            _TextLabel10.Visible = false
            _TextButton7.Visible = false
            _TextButton8.Visible = false
            _TextButton10.Visible = false
            _TextButton12.Visible = false
            _TextLabel11.Visible = false
            _TextButton14.Visible = false
            _TextLabel13.Visible = false
            _TextLabel12.Visible = false
            _TextButton13.Visible = false
            _TextButton11.Visible = false
            _TextLabel8.Visible = false
            _TextButton9.Visible = false
            _TextBox4.Visible = false
            _TextLabel4.Visible = false

            _Frame4:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
                _Frame4.Visible = false
            end)
        end
        if _Frame5.Visible then
            _TextLabel5.Visible = false
            _Frame6.Visible = false
            _ImageButton4.Visible = false
            _ImageButton5.Visible = false
            _TextButton15.Visible = false
            _TextButton16.Visible = false
            _TextButton17.Visible = false
            _TextButton18.Visible = false
            _TextButton19.Visible = false
            _TextButton20.Visible = false
            _TextButton22.Visible = false
            _TextButton21.Visible = false
            _TextLabel15.Visible = false
            _TextLabel14.Visible = false
            _TextButton23.Visible = false

            _Frame5:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
                _Frame5.Visible = false
            end)
        end

        _Frame2.Visible = true

        _Frame2:TweenSize(UDim2.new(0, 270, 0, 145), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
            _TextButton5.Visible = true
            _TextBox.Visible = true
            _TextBox2.Visible = true
            _TextBox3.Visible = true
        end)
    end
end)
_ImageButton2.MouseButton1Click:Connect(function()
    if _Frame4.Visible then
        _TextLabel6.Visible = false
        _TextLabel7.Visible = false
        _TextLabel9.Visible = false
        _TextLabel10.Visible = false
        _TextButton7.Visible = false
        _TextButton8.Visible = false
        _TextButton10.Visible = false
        _TextButton11.Visible = false
        _TextButton12.Visible = false
        _TextLabel11.Visible = false
        _TextLabel12.Visible = false
        _TextButton14.Visible = false
        _TextLabel13.Visible = false
        _TextButton13.Visible = false
        _TextLabel8.Visible = false
        _TextButton9.Visible = false
        _TextBox4.Visible = false
        _TextLabel4.Visible = false

        _Frame4:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
            _Frame4.Visible = false
        end)
    else
        if _Frame2.Visible then
            _TextButton5.Visible = false
            _TextBox.Visible = false
            _TextBox2.Visible = false
            _TextBox3.Visible = false

            _Frame2:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
                _Frame2.Visible = false
            end)
        end
        if _Frame5.Visible then
            _TextLabel5.Visible = false
            _Frame6.Visible = false
            _ImageButton4.Visible = false
            _ImageButton5.Visible = false
            _TextButton15.Visible = false
            _TextButton16.Visible = false
            _TextButton17.Visible = false
            _TextButton18.Visible = false
            _TextButton19.Visible = false
            _TextButton20.Visible = false
            _TextLabel14.Visible = false
            _TextButton21.Visible = false
            _TextButton22.Visible = false
            _TextLabel15.Visible = false
            _TextButton23.Visible = false

            _Frame5:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
                _Frame5.Visible = false
            end)
        end

        _Frame4.Visible = true

        _Frame4:TweenSize(UDim2.new(0, 300, 0, 140), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function() end)
        task.wait(0.29)

        _TextButton7.Visible = true
        _TextButton8.Visible = true
        _TextButton10.Visible = true
        _TextButton11.Visible = true
        _TextLabel11.Visible = true
        _TextButton12.Visible = true
        _TextLabel8.Visible = true
        _TextButton9.Visible = true
        _TextBox4.Visible = true
        _TextButton14.Visible = true
        _TextLabel13.Visible = true
        _TextLabel12.Visible = true
        _TextButton13.Visible = true
        _TextLabel4.Visible = true
        _TextLabel6.Visible = true
        _TextLabel7.Visible = true
        _TextLabel9.Visible = true
        _TextLabel10.Visible = true
    end
end)
_ImageButton3.MouseButton1Click:Connect(function()
    if _Frame5.Visible then
        _TextLabel5.Visible = false
        _Frame6.Visible = false
        _ImageButton4.Visible = false
        _ImageButton5.Visible = false
        _TextButton15.Visible = false
        _TextButton16.Visible = false
        _TextButton17.Visible = false
        _TextButton18.Visible = false
        _TextButton19.Visible = false
        _TextButton20.Visible = false
        _TextButton22.Visible = false
        _TextLabel15.Visible = false
        _TextButton21.Visible = false
        _TextLabel14.Visible = false
        _TextButton23.Visible = false

        _Frame5:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
            _Frame5.Visible = false
        end)
    else
        if _Frame2.Visible then
            _TextButton5.Visible = false
            _TextBox.Visible = false
            _TextBox2.Visible = false
            _TextBox3.Visible = false

            _Frame2:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
                _Frame2.Visible = false
            end)
        end
        if _Frame4.Visible then
            _TextLabel6.Visible = false
            _TextLabel7.Visible = false
            _TextLabel9.Visible = false
            _TextLabel10.Visible = false
            _TextLabel11.Visible = false
            _TextButton7.Visible = false
            _TextButton8.Visible = false
            _TextButton10.Visible = false
            _TextLabel12.Visible = false
            _TextButton13.Visible = false
            _TextButton12.Visible = false
            _TextButton11.Visible = false
            _TextButton14.Visible = false
            _TextLabel13.Visible = false
            _TextButton9.Visible = false
            _TextLabel8.Visible = false
            _TextBox4.Visible = false
            _TextLabel4.Visible = false

            _Frame4:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function()
                _Frame4.Visible = false
            end)
        end

        _Frame5.Visible = true

        _Frame5:TweenSize(UDim2.new(0, 300, 0, 140), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function() end)
        task.wait(0.29)

        _TextLabel5.Visible = true
        _Frame6.Visible = true
        _ImageButton4.Visible = true
        _ImageButton5.Visible = true

        if u95 == 1 then
            _TextButton15.Visible = true
            _TextButton16.Visible = true
            _TextButton17.Visible = true
            _TextButton18.Visible = true
            _TextButton19.Visible = true
            _TextButton20.Visible = true
        end
        if u95 == 2 then
            _TextButton22.Visible = true
            _TextLabel15.Visible = true
            _TextButton21.Visible = true
            _TextLabel14.Visible = true
            _TextButton23.Visible = true
        end
    end
end)

local u97 = false
local u98 = false

_TextButton2.MouseButton1Click:Connect(function()
    u97 = not u97
    _TextButton2.Text = u97 and 'Auto Block Enabled' or 'Auto Block Disabled'
end)
_TextButton3.MouseButton1Click:Connect(function()
    u98 = not u98
    _TextButton3.Text = u98 and 'Counter Notifier Enabled' or 'Counter Notifier Disabled'
end)
_TextButton5.MouseButton1Click:Connect(function()
    _TextBox.Text = '14'
    _TextBox2.Text = '35'
    _TextBox3.Text = '20'
end)

local u99 = false

_TextButton7.MouseButton1Click:Connect(function()
    u99 = not u99

    if u99 then
        _TextButton7.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
    else
        _TextButton7.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    end
end)

local u100 = true

_TextButton10.MouseButton1Click:Connect(function()
    u100 = not u100

    if u100 then
        _TextButton10.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
    else
        _TextButton10.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    end
end)

local u101 = false

_TextButton8.MouseButton1Click:Connect(function()
    u101 = not u101

    if u101 then
        _TextButton8.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
    else
        _TextButton8.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    end
end)

local u102 = false

_TextButton9.MouseButton1Click:Connect(function()
    u102 = not u102

    if u102 then
        _TextButton9.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
    else
        _TextButton9.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    end
end)

local u103 = false

_TextButton11.MouseButton1Click:Connect(function()
    u103 = not u103

    if u103 then
        _TextButton11.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
    else
        _TextButton11.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    end
end)

local u104 = false
local u105 = false

_TextButton21.MouseButton1Click:Connect(function()
    u104 = not u104

    if u104 then
        _TextButton21.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
    else
        _TextButton21.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    end
end)
_TextButton22.MouseButton1Click:Connect(function()
    u105 = not u105

    if u105 then
        _TextButton22.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
    else
        _TextButton22.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    end
end)
task.spawn(function()
    while true do
        local _Players2 = game:GetService('Players')
        local _Live2 = workspace:FindFirstChild('Live')

        if _Live2 and u104 then
            local v108, v109, v110 = pairs(_Players2:GetPlayers())

            while true do
                local v111

                v110, v111 = v108(v109, v110)

                if v110 == nil then
                    break
                end

                local v112 = _Live2:FindFirstChild(v111.Name)

                if v112 then
                    local v113, v114, v115 = pairs(v112:GetChildren())

                    while true do
                        local v116

                        v115, v116 = v113(v114, v115)

                        if v115 == nil then
                            break
                        end
                        if v116:IsA('Accessory') and (v116.Name == 'Slowed' or v116.Name == 'Freeze') then
                            v116:Destroy()
                        end
                    end
                end
            end
        end

        task.wait(0.1)
    end
end)

local _LocalPlayer2 = game.Players.LocalPlayer

local function v120()
    local _Humanoid = (_LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()):WaitForChild('Humanoid')
    local v119 = _Humanoid

    _Humanoid.GetPropertyChangedSignal(v119, 'JumpPower'):Connect(function()
        if u105 and _Humanoid.JumpPower < 50 then
            _Humanoid.JumpPower = 48.5
        end
    end)
    task.spawn(function()
        while true do
            if u105 and (_Humanoid and _Humanoid.JumpPower < 50) then
                _Humanoid.JumpPower = 48.5
            end

            task.wait(0.1)
        end
    end)
end

v120()
_LocalPlayer2.CharacterAdded:Connect(v120)

local u121 = false

_TextButton12.MouseButton1Click:Connect(function()
    u121 = not u121

    if u121 then
        _TextButton12.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
    else
        _TextButton12.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    end
end)

local u122 = false

_TextButton13.MouseButton1Click:Connect(function()
    u122 = not u122

    if u122 then
        _TextButton13.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
    else
        _TextButton13.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    end
end)

local u123 = false

_TextButton14.MouseButton1Click:Connect(function()
    u123 = not u123

    if u123 then
        _TextButton14.BackgroundColor3 = Color3.fromRGB(192, 192, 192)
    else
        _TextButton14.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    end
end)

local _LocalPlayer3 = game.Players.LocalPlayer;

(_LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()):WaitForChild('Humanoid')

local _RunService2 = game:GetService('RunService')
local u126 = 14
local u127 = 35
local u128 = 20
local u129 = false
local u130 = {
    'rbxassetid://16552234590',
    'rbxassetid://17889290569',
    'rbxassetid://17889461810',
    'rbxassetid://17889458563',
    'rbxassetid://17889471098',
    'rbxassetid://16515448089',
    'rbxassetid://16515520431',
    'rbxassetid://16515503507',
    'rbxassetid://15162694192',
    'rbxassetid://15240176873',
    'rbxassetid://15240216931',
    'rbxassetid://15259161390',
    'rbxassetid://14136436157',
    'rbxassetid://14001963401',
    'rbxassetid://13997092940',
    'rbxassetid://14004222985',
    'rbxassetid://13378708199',
    'rbxassetid://13378751717',
    'rbxassetid://13390230973',
    'rbxassetid://13295936866',
    'rbxassetid://13295919399',
    'rbxassetid://13296577783',
    'rbxassetid://13491635433',
    'rbxassetid://13294471966',
    'rbxassetid://13532604085',
    'rbxassetid://13532600125',
    'rbxassetid://13532562418',
    'rbxassetid://10469643643',
    'rbxassetid://10469630950',
    'rbxassetid://10469639222',
    'rbxassetid://10469493270',
    'rbxassetid://10479335397',
    'rbxassetid://17325537719',
    'rbxassetid://17325522388',
    'rbxassetid://17325510002',
    'rbxassetid://17325513870',
    'rbxassetid://13380255751',
    'rbxassetid://17857788598',
    'rbxassetid://17799224866',
    'rbxassetid://10470104242',
    'rbxassetid://10503381238',
    'rbxassetid://17889290569',
    'rbxassetid://17889471098',
    'rbxassetid://10479335397',
    'rbxassetid://18464351556',
    'rbxassetid://17889461810',
    'rbxassetid://17889458563',
    'rbxassetid://10466974800',
    'rbxassetid://10468665991',
    'rbxassetid://13380255751',
    'rbxassetid://12509505723',
    'rbxassetid://18179181663',
    'rbxassetid://17857880283',
    'rbxassetid://12534735382',
    'rbxassetid://12296882427',
    'rbxassetid://12272894215',
    'rbxassetid://15290930205',
    'rbxassetid://16431491215',
    'rbxassetid://16515850153',
    'rbxassetid://16139402582',
    'rbxassetid://13362587853',
    'rbxassetid://16139108718',
    'rbxassetid://14046756619',
    'rbxassetid://134775406437626',
    'rbxassetid://104895379416342',
    'rbxassetid://100059874351664',
    'rbxassetid://123005629431309',
    'rbxassetid://98542310119798',
    'rbxassetid://77509627104305',
    'rbxassetid://113166426814229',
    'rbxassetid://13376869471',
    'rbxassetid://15295895753',
    'rbxassetid://13370310513',
    'rbxassetid://125955606488863',
}
local u131 = {
    'rbxassetid://10479335397',
    'rbxassetid://10468665991',
    'rbxassetid://12684185971',
    'rbxassetid://12509505723',
    'rbxassetid://12684390285',
    'rbxassetid://17275150809',
    'rbxassetid://131820095363270',
    'rbxassetid://13362587853',
    'rbxassetid://14046756619',
    'rbxassetid://15295895753',
    'rbxassetid://15290930205',
    'rbxassetid://13380255751',
}
local u132 = {
    'rbxassetid://10469493270',
    'rbxassetid://10469630950',
    'rbxassetid://10469639222',
    'rbxassetid://10469643643',
    'rbxassetid://13532562418',
    'rbxassetid://13532600125',
    'rbxassetid://13532604085',
    'rbxassetid://13294471966',
    'rbxassetid://13491635433',
    'rbxassetid://13296577783',
    'rbxassetid://13295919399',
    'rbxassetid://13295936866',
    'rbxassetid://13370310513',
    'rbxassetid://13390230973',
    'rbxassetid://13378751717',
    'rbxassetid://13378708199',
    'rbxassetid://14004222985',
    'rbxassetid://13997092940',
    'rbxassetid://14001963401',
    'rbxassetid://14136436157',
    'rbxassetid://15259161390',
    'rbxassetid://15240216931',
    'rbxassetid://15240176873',
    'rbxassetid://15162694192',
    'rbxassetid://16515503507',
    'rbxassetid://16515520431',
    'rbxassetid://16515448089',
    'rbxassetid://16552234590',
    'rbxassetid://17889458563',
    'rbxassetid://17889461810',
    'rbxassetid://17889471098',
    'rbxassetid://17889290569',
    'rbxassetid://123005629431309',
    'rbxassetid://100059874351664',
    'rbxassetid://104895379416342',
    'rbxassetid://134775406437626',
}

local function u139(p133, p134)
    local v135, v136, v137 = ipairs(p133:GetPlayingAnimationTracks())

    while true do
        local v138

        v137, v138 = v135(v136, v137)

        if v137 == nil then
            break
        end
        if table.find(p134, v138.Animation.AnimationId) then
            return true
        end
    end

    return false
end
local function u141()
    local v140 = {
        {
            Goal = 'KeyPress',
            Key = Enum.KeyCode.F,
        },
    }

    game:GetService('Players').LocalPlayer.Character.Communicate:FireServer(unpack(v140))
end
local function u143()
    local v142 = {
        {
            Goal = 'KeyRelease',
            Key = Enum.KeyCode.F,
        },
    }

    game:GetService('Players').LocalPlayer.Character.Communicate:FireServer(unpack(v142))
end

local u144 = false

local function u146()
    local v145 = {
        {
            Goal = 'LeftClick',
            Mobile = true,
        },
    }

    game:GetService('Players').LocalPlayer.Character.Communicate:FireServer(unpack(v145))
end
local function u148()
    local v147 = {
        {
            Goal = 'LeftClickRelease',
            Mobile = true,
        },
    }

    game:GetService('Players').LocalPlayer.Character.Communicate:FireServer(unpack(v147))
end
local function u153(p149, p150)
    local _s = p149.Text:gsub('%s+', '')
    local v152 = tonumber(_s)

    if v152 then
        return v152
    end

    p149.Text = ''

    return p150
end
local function v154()
    _TextBox.Text = ''
    _TextBox.PlaceholderText = 'Auto Block (Close range moves)'
    _TextBox2.Text = ''
    _TextBox2.PlaceholderText = 'Auto Block (Long range moves)'
    _TextBox3.Text = ''
    _TextBox3.PlaceholderText = 'Counter Notifier (and Bait) range'
end

_TextBox.FocusLost:Connect(function()
    u153(_TextBox, 14)

    if _TextBox.Text == '' then
        _TextBox.Text = tostring(14)
    end
end)
_TextBox2.FocusLost:Connect(function()
    u153(_TextBox2, 35)

    if _TextBox2.Text == '' then
        _TextBox2.Text = tostring(35)
    end
end)
_TextBox3.FocusLost:Connect(function()
    u153(_TextBox3, 20)

    if _TextBox3.Text == '' then
        _TextBox3.Text = tostring(20)
    end
end)
v154()
_RunService2.Heartbeat:Connect(function()
    u126 = u153(_TextBox, 14)
    u127 = u153(_TextBox2, 35)
    u128 = u153(_TextBox3, 20)

    if not u97 then
        if u144 then
            u143()

            u144 = false
        end

        return
    end

    local v155 = game.Players:GetPlayers()
    local _Character2 = _LocalPlayer3.Character
    local _Backpack = _LocalPlayer3:WaitForChild('Backpack')

    game:GetService('VirtualInputManager')

    local v158 = nil
    local _huge2 = math.huge
    local v160 = nil
    local _huge3 = math.huge

    if _Character2 and _Character2:FindFirstChild('HumanoidRootPart') then
        local _Position = _Character2.HumanoidRootPart.Position
        local v163, v164, v165 = ipairs(v155)

        while true do
            local v166

            v165, v166 = v163(v164, v165)

            if v165 == nil then
                break
            end
            if v166 ~= _LocalPlayer3 then
                local _Character3 = v166.Character

                if _Character3 and _Character3:FindFirstChild('HumanoidRootPart') then
                    local _Magnitude2 = (_Position - _Character3.HumanoidRootPart.Position).Magnitude

                    if _Magnitude2 < u126 then
                        if _Magnitude2 < _huge2 then
                            _huge2 = _Magnitude2
                            v158 = v166
                        end
                    end
                    if _Magnitude2 < u127 then
                        if _Magnitude2 < _huge3 then
                            _huge3 = _Magnitude2
                            v160 = v166
                        end
                    end
                end
            end
        end
    end

    local v169, v170, v171 = ipairs(_Backpack:GetChildren())
    local v172 = false

    while true do
        local v173

        v171, v173 = v169(v170, v171)

        if v171 == nil then
            break
        end
        if v173:IsA('Tool') and (v173.Name == "Prey's Peril" or v173.Name == 'Split Second Counter') then
            v172 = true

            break
        end
    end

    if v160 and u139(v160.Character:WaitForChild('Humanoid'), u131) then
        if not u129 then
            u129 = true
            u144 = true

            u141()
        end
    elseif v158 and u139(v158.Character:WaitForChild('Humanoid'), u130) then
        if not u129 then
            if u103 and (u139(v158.Character:WaitForChild('Humanoid'), u132) and v172) then
                local v174 = _Backpack:FindFirstChild("Prey's Peril") or _Backpack:FindFirstChild('Split Second Counter')

                if v174 then
                    _Character2:FindFirstChild('Communicate'):FireServer(unpack({
                        {
                            Tool = v174,
                            Goal = 'Console Move',
                        },
                    }))
                end

                u129 = true
                u144 = true

                u141()
            end

            u129 = true
            u144 = true

            u141()
        end
    elseif u129 then
        u129 = false
        u144 = false

        u143()

        if u99 then
            u146()
            wait(0.11)
            u148()
        end
    end
end)

local _LocalPlayer4 = game.Players.LocalPlayer
local u176 = 0.19
local _RunService3 = game:GetService('RunService')

local function v187(p178)
    local _Animator = p178:WaitForChild('Humanoid'):WaitForChild('Animator')

    _RunService3.Heartbeat:Connect(function()
        if u122 then
            local v180 = _Animator
            local v181, v182, v183 = ipairs(v180:GetPlayingAnimationTracks())

            while true do
                local u184

                v183, u184 = v181(v182, v183)

                if v183 == nil then
                    break
                end

                local _Animation = u184.Animation

                if _Animation then
                    _Animation = u184.Animation.AnimationId
                end
                if _Animation == 'rbxassetid://10480793962' or _Animation == 'rbxassetid://10480796021' then
                    local v186 = u184.Length - u184.TimePosition

                    if u176 < v186 then
                        task.delay(v186 - u176, function()
                            if u184.IsPlaying then
                                u184:Stop()
                            end
                        end)
                    end
                end
            end
        end
    end)
end

if _LocalPlayer4.Character then
    v187(_LocalPlayer4.Character)
end

_LocalPlayer4.CharacterAdded:Connect(v187)
game:GetService('RunService')

local _LocalPlayer5 = game.Players.LocalPlayer
local _TweenService = game:GetService('TweenService')
local u190 = 16
local u191 = {
    'rbxassetid://10469493270',
    'rbxassetid://10469630950',
    'rbxassetid://13532562418',
    'rbxassetid://13532600125',
    'rbxassetid://13491635433',
    'rbxassetid://13296577783',
    'rbxassetid://13370310513',
    'rbxassetid://13390230973',
    'rbxassetid://14004222985',
    'rbxassetid://13997092940',
    'rbxassetid://15259161390',
    'rbxassetid://15240216931',
    'rbxassetid://16515503507',
    'rbxassetid://16515520431',
    'rbxassetid://17889458563',
    'rbxassetid://17889461810',
    'rbxassetid://123005629431309',
    'rbxassetid://100059874351664',
}

local function v211()
    local v192 = _LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()
    local _HumanoidRootPart = v192:WaitForChild('HumanoidRootPart')

    local function u202()
        if not u121 then
            return nil
        end

        local v194 = u190
        local v195, v196, v197 = pairs(game.Players:GetPlayers())
        local v198 = nil

        while true do
            local v199

            v197, v199 = v195(v196, v197)

            if v197 == nil then
                break
            end
            if v199 ~= _LocalPlayer5 and v199.Character then
                local _HumanoidRootPart2 = v199.Character:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart2 then
                    local _magnitude = (_HumanoidRootPart2.Position - _HumanoidRootPart.Position).magnitude

                    if _magnitude <= u190 then
                        if _magnitude < v194 then
                            v198 = _HumanoidRootPart2
                            v194 = _magnitude
                        end
                    end
                end
            end
        end

        return v198
    end
    local function u204(p203)
        _TweenService:Create(_HumanoidRootPart, TweenInfo.new(0.09, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {CFrame = p203}):Play()
    end
    local function v210(p205)
        if u121 then
            local v206 = table.find(u191, p205.Animation.AnimationId) and u202()

            if v206 then
                local _LookVector = v206.CFrame.LookVector
                local v208 = _LookVector:Dot((_HumanoidRootPart.Position - v206.Position).unit)
                local v209 = v206.Position + _LookVector * (0 < v208 and 0.3 or -0.3)

                u204((CFrame.lookAt(v209, v206.Position)))
            end
        end
    end

    v192:WaitForChild('Humanoid').AnimationPlayed:Connect(v210)
end

_LocalPlayer5.CharacterAdded:Connect(v211)
v211()

local _Players3 = game:GetService('Players')
local _RunService4 = game:GetService('RunService')
local _StarterGui = game:GetService('StarterGui')
local u215 = 'rbxassetid://15311685628'
local u216 = 'rbxassetid://12351854556'
local u217 = {}
local u218 = {}

local function u222(p219, p220)
    if not u218[p219] then
        local _Highlight = Instance.new('Highlight')

        _Highlight.FillColor = p220
        _Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        _Highlight.FillTransparency = 0.5
        _Highlight.OutlineTransparency = 0
        _Highlight.Parent = p219
        u218[p219] = _Highlight
    end
end
local function u225(p223)
    local v224 = u218[p223]

    if v224 then
        v224:Destroy()

        u218[p223] = nil
    end
end
local function u229(p226, p227, p228)
    _StarterGui:SetCore('SendNotification', {
        Title = p226,
        Text = p227,
        Duration = p228,
    })
end
local function u235(p230)
    local v231, v232, v233 = pairs(p230:GetPlayingAnimationTracks())

    while true do
        local v234

        v233, v234 = v231(v232, v233)

        if v233 == nil then
            break
        end
        if v234.Animation and (v234.Animation.AnimationId == u215 or v234.Animation.AnimationId == u216) then
            return v234.Animation.AnimationId
        end
    end

    return nil
end
local function u249()
    local _LocalPlayer6 = _Players3.LocalPlayer
    local _Character4 = _LocalPlayer6.Character

    if _Character4 then
        local _HumanoidRootPart3 = _Character4:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart3 then
            local v239 = _Players3
            local v240, v241, v242 = pairs(v239:GetPlayers())

            while true do
                local u243

                v242, u243 = v240(v241, v242)

                if v242 == nil then
                    break
                end
                if u243 ~= _LocalPlayer6 and u243.Character then
                    local _Character5 = u243.Character
                    local _HumanoidRootPart4 = _Character5:FindFirstChild('HumanoidRootPart')
                    local _Humanoid2 = _Character5:FindFirstChild('Humanoid')

                    if _HumanoidRootPart4 and (_Humanoid2 and (_HumanoidRootPart3.Position - _HumanoidRootPart4.Position).Magnitude <= u128) then
                        local v247 = u235(_Humanoid2)

                        if v247 then
                            local v248 = tick()

                            if not u217[u243] or v248 - u217[u243] > 5 then
                                u217[u243] = v248

                                u222(_Character5, v247 == u215 and Color3.fromRGB(240, 240, 240) or Color3.fromRGB(0, 0, 254))
                                u229('Notifier', u243.Name .. ' used a counter move', 1.2)
                                task.delay(17.5, function()
                                    u225(_Character5)
                                    u229('Notifier', u243.Name .. "'s counter move cooldown has ended", 2)
                                end)
                            end
                        end
                    end
                end
            end
        end
    else
        return
    end
end
local function v272()
    local _LocalPlayer7 = _Players3.LocalPlayer
    local v251 = _Players3
    local v252, v253, v254 = ipairs(v251:GetPlayers())

    while true do
        local v255

        v254, v255 = v252(v253, v254)

        if v254 == nil then
            return
        end
        if v255 ~= _LocalPlayer7 and (v255.Character and v255:FindFirstChild('Backpack')) then
            local _Backpack2 = v255.Backpack
            local _DeathCounter = _Backpack2:FindFirstChild('Death Counter')

            if _DeathCounter then
                local _HumanoidRootPart5 = v255.Character:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart5 then
                    local v259 = _Players3
                    local v260, v261, v262 = ipairs(v259:GetPlayers())

                    while true do
                        local v263

                        v262, v263 = v260(v261, v262)

                        if v262 == nil then
                            break
                        end
                        if v263 ~= _LocalPlayer7 and v263.Character then
                            local _HumanoidRootPart6 = v263.Character:FindFirstChild('HumanoidRootPart')
                            local _Humanoid3 = v263.Character:FindFirstChild('Humanoid')

                            if _HumanoidRootPart6 and (_Humanoid3 and (_HumanoidRootPart5.Position - _HumanoidRootPart6.Position).Magnitude <= u128) then
                                while _DeathCounter.Parent == _Backpack2 do
                                    wait(0.1)
                                end

                                wait(0.25)

                                local v266, v267, v268 = ipairs(_Humanoid3:GetPlayingAnimationTracks())
                                local v269 = {
                                    'rbxassetid://12983333733',
                                    'rbxassetid://11365563255',
                                    'rbxassetid://13927612951',
                                }
                                local v270 = false

                                while true do
                                    local v271

                                    v268, v271 = v266(v267, v268)

                                    if v268 == nil then
                                        break
                                    end
                                    if v271.Animation and table.find(v269, v271.Animation.AnimationId) then
                                        v270 = true

                                        break
                                    end
                                end

                                if not v270 then
                                    u222(v255.Character, Color3.fromRGB(255, 0, 0))
                                    u229('Notifier', v255.Name .. ' used Death Counter', 1)
                                    task.wait(10.1)
                                    u225(v255.Character)
                                    u229('Notifier', v255.Name .. "'s Death Counter ended", 2)
                                end

                                return
                            end
                        end
                    end
                end
            end
        end
    end
end

local _Players4 = game:GetService('Players')
local _LocalPlayer8 = _Players4.LocalPlayer
local u275 = nil
local u276 = nil
local u277 = nil

local function u279(p278)
    u275 = p278
    u276 = u275:WaitForChild('HumanoidRootPart')
    u277 = u275:WaitForChild('Humanoid')
end

if _LocalPlayer8.Character then
    u279(_LocalPlayer8.Character)
end

_LocalPlayer8.CharacterAdded:Connect(function(p280)
    u279(p280)
end)

local _LocalPlayer9 = game.Players.LocalPlayer
local v282 = _LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()
local _Animation2 = Instance.new('Animation')

_Animation2.AnimationId = 'rbxassetid://18614546390'

local _Humanoid4 = v282:WaitForChild('Humanoid')
local v285 = _Humanoid4
local u286 = _Humanoid4.FindFirstChildOfClass(v285, 'Animator')
local u287 = {
    'rbxassetid://12351854556',
    'rbxassetid://15311685628',
    'rbxassetid://78521642007560',
}
local u288 = false
local _TextChatService = game:GetService('TextChatService')

local function u307()
    if u101 and (u275 and (u276 and _Humanoid4)) then
        local v290 = _Players4
        local v291, v292, v293 = pairs(v290:GetPlayers())
        local v294 = false

        while true do
            local v295

            v293, v295 = v291(v292, v293)

            if v293 == nil then
                break
            end
            if v295 ~= _LocalPlayer9 and v295.Character and (v295.Character:FindFirstChild('HumanoidRootPart') and (v295.Character:FindFirstChild('Humanoid') and (v295.Character.HumanoidRootPart.Position - u276.Position).Magnitude <= u128)) then
                local v296 = v295.Character.Humanoid:GetPlayingAnimationTracks()
                local v297, v298, v299 = pairs(v296)

                while true do
                    local v300

                    v299, v300 = v297(v298, v299)

                    if v299 == nil then
                        break
                    end
                    if v300.Animation then
                        local v301, v302, v303 = pairs(u287)

                        while true do
                            local v304

                            v303, v304 = v301(v302, v303)

                            if v303 == nil then
                                break
                            end
                            if v300.Animation.AnimationId == v304 then
                                v294 = true

                                break
                            end
                        end
                    end
                    if v294 then
                        break
                    end
                end
            end
            if v294 then
                break
            end
        end

        if v294 and not u288 then
            local _Text = _TextBox4.Text

            _TextChatService.TextChannels.RBXGeneral:SendAsync(_Text)

            u288 = true

            task.wait(0.2)

            if u102 and u286 then
                local v306 = u286:LoadAnimation(_Animation2)

                v306:Play()
                task.wait(1)
                v306:Stop()
            end
        end
        if not v294 then
            u288 = false
        end
    end
end

local _LocalPlayer10 = game:GetService('Players').LocalPlayer

local function v320()
    local u309 = _LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()
    local v310 = u309
    local v311 = u309.WaitForChild(v310, 'Humanoid')
    local v312 = u309
    local u313 = u309.WaitForChild(v312, 'HumanoidRootPart')
    local u314 = 'rbxassetid://11343250001'

    local function u318()
        local _CFrame = u313.CFrame

        task.wait(1.5)
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Combat Gui',
            Text = 'Bypassing Death Counter',
            Duration = 2.5,
        })
        task.wait(2)
        u309:SetPrimaryPartCFrame(CFrame.new(-93435, -490, -4673))

        local _Part = Instance.new('Part')

        _Part.Parent = workspace.Terrain
        _Part.Name = 'Void'
        _Part.Transparency = 1
        _Part.Anchored = true
        _Part.Size = Vector3.new(2048, 1, 2048)
        _Part.Position = Vector3.new(0, workspace.FallenPartsDestroyHeight, 0)
        _Part.Locked = true

        game:GetService('RunService').Heartbeat:Connect(function()
            if u309 and u309:FindFirstChild('HumanoidRootPart') then
                _Part.Position = Vector3.new(u309.HumanoidRootPart.Position.X, workspace.FallenPartsDestroyHeight, u309.HumanoidRootPart.Position.Z)
            end
        end)
        task.wait(3)
        u309:SetPrimaryPartCFrame(_CFrame)

        local v317 = _LocalPlayer10

        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
        workspace.CurrentCamera.CameraSubject = v317.Character:FindFirstChildWhichIsA('Humanoid')
        v317.CameraMinZoomDistance = 0.5
        v317.CameraMaxZoomDistance = 400
        v317.CameraMode = Enum.CameraMode.Classic
        v317.Character.Head.Anchored = false
    end

    v311.AnimationPlayed:Connect(function(p319)
        if u123 and p319.Animation.AnimationId == u314 then
            u318()
        end
    end)
end

v320()
_LocalPlayer10.CharacterAdded:Connect(v320)
_RunService4.Heartbeat:Connect(function()
    if u98 then
        u249()
    end
end)
_RunService4.Heartbeat:Connect(function()
    u307()
end)

while true do
    if u100 then
        v272()
    end

    wait(0.1)
end


local _Workspace = game:GetService('Workspace')
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _Frame2 = Instance.new('Frame')
local _ImageLabel = Instance.new('ImageLabel')
local _TextLabel = Instance.new('TextLabel')
local _ImageButton = Instance.new('ImageButton')
local _ImageLabel2 = Instance.new('ImageLabel')
local _UICorner = Instance.new('UICorner')
local _TextLabel2 = Instance.new('TextLabel')
local _TextLabel3 = Instance.new('TextLabel')
local _TextButton = Instance.new('TextButton')
local _UICorner2 = Instance.new('UICorner')
local _UIAspectRatioConstraint = Instance.new('UIAspectRatioConstraint', _Frame)

_ScreenGui.Name = 'notif'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Parent = _ScreenGui
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(43, 43, 43)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.286993414, 0, 0.344129562, 0)
_Frame.Size = UDim2.new(0.376154542, 0, 0.375303656, 0)
_UIAspectRatioConstraint.Parent = mainframe
_UIAspectRatioConstraint.AspectRatio = 1.849
_Frame2.Parent = _Frame
_Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame2.BorderSizePixel = 0
_Frame2.Position = UDim2.new(0.498803616, 0, 0.0512405783, 0)
_Frame2.Size = UDim2.new(1.00239277, 0, 0.105393745, 0)
_ImageLabel.Parent = _Frame2
_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel.BorderSizePixel = 0
_ImageLabel.Position = UDim2.new(0.0274927337, 0, 0.485594928, 0)
_ImageLabel.Size = UDim2.new(0.0549991988, 0, 0.971189857, 0)
_ImageLabel.Image = 'http://www.roblox.com/asset/?id=6034304908'
_ImageLabel.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel.ScaleType = Enum.ScaleType.Fit
_TextLabel.Parent = _Frame2
_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.BorderSizePixel = 0
_TextLabel.Position = UDim2.new(0.058717749, 0, 0.00518093228, 0)
_TextLabel.Size = UDim2.new(0.857464272, 0, 0.906197011, 0)
_TextLabel.Font = Enum.Font.SourceSans
_TextLabel.Text = 'made by SadeeCake and Converted By @Im_Patrick Using (sammyc motor angle reanimate)'
_TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.TextSize = 14
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.TextScaled = true
_ImageButton.Name = 'close'
_ImageButton.Parent = _Frame2
_ImageButton.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageButton.BackgroundColor3 = Color3.fromRGB(255, 65, 58)
_ImageButton.BackgroundTransparency = 1
_ImageButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton.BorderSizePixel = 0
_ImageButton.Position = UDim2.new(0.963617682, 0, 0.562951624, 0)
_ImageButton.Size = UDim2.new(0.0725037754, 0, 1.0211885, 0)
_ImageButton.Image = 'http://www.roblox.com/asset/?id=6031094678'
_ImageButton.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton.ScaleType = Enum.ScaleType.Fit
_ImageLabel2.Name = 'logo'
_ImageLabel2.Parent = _Frame
_ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel2.BorderSizePixel = 0
_ImageLabel2.Position = UDim2.new(0.17157422, 0, 0.481196553, 0)
_ImageLabel2.Size = UDim2.new(0.237686053, 0, 0.425931334, 0)
_ImageLabel2.Image = 'rbxassetid://11774242795'
_ImageLabel2.ScaleType = Enum.ScaleType.Fit
_ImageLabel2.BackgroundTransparency = 1
_UICorner.CornerRadius = UDim.new(0, 55)
_UICorner.Parent = _ImageLabel2
_TextLabel2.Name = 'title'
_TextLabel2.Parent = _Frame
_TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(0.516161323, 0, 0.350593239, 0)
_TextLabel2.Size = UDim2.new(0.320496231, 0, 0.164724946, 0)
_TextLabel2.Font = Enum.Font.Ubuntu
_TextLabel2.Text = 'Im Patrick'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextSize = 20
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel3.Name = 'headertittle'
_TextLabel3.Parent = _Frame
_TextLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel3.BorderSizePixel = 0
_TextLabel3.Position = UDim2.new(0.59508884, 0, 0.504314899, 0)
_TextLabel3.Size = UDim2.new(0.468328923, 0, 0.116181232, 0)
_TextLabel3.Font = Enum.Font.SourceSans
_TextLabel3.Text = '@Im_Patrick \u{2022} 11,8k subscribers'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.TextSize = 13
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_TextButton.Name = 'sub'
_TextButton.Parent = _Frame
_TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.59383595, 0, 0.717367709, 0)
_TextButton.Size = UDim2.new(0.470834494, 0, 0.229449898, 0)
_TextButton.Font = Enum.Font.ArialBold
_TextButton.Text = 'subscribe'
_TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.TextSize = 18
_UICorner2.CornerRadius = UDim.new(0, 25)
_UICorner2.Parent = _TextButton
IYMouse = game.Players.LocalPlayer:GetMouse()
UserInputService = game:GetService('UserInputService')
TweenService = game:GetService('TweenService')
HttpService = game:GetService('HttpService')

function dragGUI(p15, p16)
    task.spawn(function()
        local u17 = nil
        local u18 = nil
        local u19 = Vector3.new(0, 0, 0)
        local u20 = nil

        local function u24(p21)
            local v22 = p21.Position - u19
            local v23 = UDim2.new(u20.X.Scale, u20.X.Offset + v22.X, u20.Y.Scale, u20.Y.Offset + v22.Y)

            TweenService:Create(p16, TweenInfo.new(0.2), {Position = v23}):Play()
        end

        p15.InputBegan:Connect(function(p25)
            if p25.UserInputType == Enum.UserInputType.MouseButton1 or p25.UserInputType == Enum.UserInputType.Touch then
                u17 = true
                u19 = p25.Position
                u20 = p16.Position

                p25.Changed:Connect(function()
                    if p25.UserInputState == Enum.UserInputState.End then
                        u17 = false
                    end
                end)
            end
        end)
        p15.InputChanged:Connect(function(p26)
            if p26.UserInputType == Enum.UserInputType.MouseMovement or p26.UserInputType == Enum.UserInputType.Touch then
                u18 = p26
            end
        end)
        UserInputService.InputChanged:Connect(function(p27)
            if p27 == u18 and u17 then
                u24(p27)
            end
        end)
    end)
end

dragGUI(_Frame2, _Frame)

local u28 = _Frame2

u28.close.MouseEnter:Connect(function()
    TweenService:Create(u28.close, TweenInfo.new(0.2), {BackgroundTransparency = 0}):Play()
    TweenService:Create(u28.close, TweenInfo.new(0.2), {
        ImageColor3 = Color3.new(255, 255, 255),
    }):Play()
end)
_ImageButton.MouseLeave:Connect(function()
    TweenService:Create(u28.close, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
    TweenService:Create(u28.close, TweenInfo.new(0.2), {
        ImageColor3 = Color3.new(0, 0, 0),
    }):Play()
end)
_ImageButton.MouseButton1Down:Connect(function()
    _ScreenGui:Destroy()
end)
_TextButton.MouseButton1Down:Connect(function()
    _TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextButton.Text = 'Copied to clipboard'
    _TextButton.TextColor3 = Color3.new(255, 255, 255)

    setclipboard('https://youtube.com/@Im_Patrick?si=8IA-wjYBs9gVpX5Z')
end)

local v29, v30, v31 = ipairs(_Frame:GetDescendants())

while true do
    local v32, v33 = v29(v30, v31)

    if v32 == nil then
        break
    end

    v31 = v32

    if v33:IsA('TextLabel') or v33:IsA('TextButton') then
        v33.TextSize = _Workspace.CurrentCamera.ViewportSize.Y / (v33.TextSize + 13)
    end
end

local v34 = 1
local u35 = {
    ['Left Hip'] = 0,
    Neck = 0,
    ['Left Shoulder'] = 0,
    ['Right Hip'] = 0,
    ['Right Shoulder'] = 0,
}
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _RunService = game:GetService('RunService')

game.Players.LocalPlayer.Character.Archivable = true

local u38 = game.Players.LocalPlayer.Character:Clone()

_LocalPlayer.Character:BreakJoints()

_LocalPlayer.Character = nil

local v39 = game

v39:GetService('Players')

local u40 = _LocalPlayer
local _ = u40.Character

u40:GetMouse()
v39:GetService('Workspace')
v39:GetService('CoreGui')
game:GetService('StarterGui')
u40:FindFirstChildOfClass('PlayerGui')

local _RunService2 = v39:GetService('RunService')

v39:GetService('UserInputService')

local _Stepped = _RunService2.Stepped
local _RenderStepped = _RunService2.RenderStepped
local _Heartbeat = _RunService2.Heartbeat
local v45 = getfenv()

if not (v45.sethiddenproperty or (v45.set_hidden_property or v45.sethiddenprop)) then
    local _ = v45.set_hidden_prop
end
if not (v45.setsimulationradius or v45.setsimradius) then
    local _ = v45.set_simulation_radius
end

local _new = Vector3.new

_new(0, 0, 0)

local _ = CFrame.new
local _ = task.wait
local _spawn = task.spawn
local _ = task.delay
local _ = string.char
local _ = math.random
local _ = table.find
local _ = table.insert
local _ = table.remove
local _ = Instance.new

game.Players.LocalPlayer:GetMouse()

local function u55(p48, p49, p50)
    if typeof(p48) == 'Instance' then
        local v51, v52, v53 = pairs(p48:GetChildren())

        while true do
            local v54

            v53, v54 = v51(v52, v53)

            if v53 == nil then
                break
            end
            if v54.Name == p49 and v54:IsA(p50) then
                return v54
            end
        end
    end

    return nil
end

local u56 = true

_spawn(function()
    local v57 = nil
    local v58 = nil
    local v59 = 0.1

    repeat
        _Heartbeat:Wait()
    until u56

    while u56 and not (v57 and (v57.Parent and (v58 and v58.Parent))) do
        _Heartbeat:Wait()

        v57 = u40.Character
        v58 = u55(v57, 'HumanoidRootPart', 'BasePart') or (u55(v57, 'Torso', 'BasePart') or u55(v57, 'UpperTorso', 'BasePart')) or (u55(v57, 'LowerTorso', 'BasePart') or u55(v57, 'Right Arm', 'BasePart') or (u55(v57, 'RightUpperArm', 'BasePart') or u55(v57, 'RightLowerArm', 'BasePart')))
    end

    if not v57 then
        return
    end
    if u56 then
        local _Velocity = v58.Velocity

        v58.Velocity = _Velocity * 100 + _new(0, 100, 0)

        _RenderStepped:Wait()

        if v57 and (v57.Parent and (v58 and v58.Parent)) then
            v58.Velocity = _Velocity
        end

        _Stepped:Wait()

        if v57 and (v57.Parent and (v58 and v58.Parent)) then
            v58.Velocity = _Velocity + _new(0, v59, 0)
            v59 = v59 * -1
        end
    end
end)

plr = game.Players.LocalPlayer
char = u38
script = game:GetObjects('rbxassetid://8076428410')[1]['Animations v3']

local u65 = setmetatable({
    random = function(p61, p62, p63)
        local v64 = p63 or 1

        return math.random(p61 * v64, p62 * v64) / v64
    end,
}, {__index = math})
local v70 = setmetatable({
    Angles = function(p66, p67, p68, p69)
        if p69 then
            return CFrame.Angles(math.rad(p66), math.rad(p67), math.rad(p68))
        else
            return CFrame.Angles(p66, p67, p68)
        end
    end,
}, {__index = CFrame})
local u87 = setmetatable({
    CreateWeld = function(p71, p72, p73, p74)
        local v75 = p73 or CFrame.new(0, 0, 0)
        local v76 = p74 or CFrame.new(0, 0, 0)
        local _Motor6D = Instance.new('Motor6D', p71)

        _Motor6D.Part1 = p72
        _Motor6D.Part0 = p71
        _Motor6D.C1 = v76
        _Motor6D.C0 = v75

        return _Motor6D
    end,
    New = function(p78, p79)
        local u80 = Instance.new(p78)
        local v81, v82, u83 = pairs(p79)

        while true do
            local u84

            u83, u84 = v81(v82, u83)

            if u83 == nil then
                break
            end

            pcall(function()
                u80[u83] = u84
            end)
        end

        return u80
    end,
    Remove = function(p85, p86)
        game:GetService('Debris'):AddItem(p85, p86 or 0)
    end,
}, {__index = Instance})
local _Stepped2 = game:GetService('RunService').Stepped
local _new2 = u87.new
local _new3 = Vector3.new
local _new4 = v70.new
local _Angles = v70.Angles
local _ = u65.rad
local _ = u65.huge
local _cos = u65.cos
local _sin = u65.sin
local _ = u65.tan
local _new5 = Ray.new
local _random = u65.random
local _ = UDim.new
local _ = UDim2.new
local _ = Color3.new
local _ = Color3.fromRGB
local _ = BrickColor.new
local _LocalPlayer2 = game.Players.LocalPlayer
local _ = _LocalPlayer2.PlayerGui
local u98 = u38
local _Head = u98.Head
local _Torso = u98.Torso
local _RightArm = u98['Right Arm']
local _LeftArm = u98['Left Arm']
local _RightLeg = u98['Right Leg']
local _LeftLeg = u98['Left Leg']
local _HumanoidRootPart = u98.HumanoidRootPart
local _Humanoid = u98:FindFirstChildOfClass('Humanoid')
local _Neck = _Torso.Neck
local _RootJoint = _HumanoidRootPart.RootJoint
local _RightShoulder = _Torso['Right Shoulder']
local _LeftShoulder = _Torso['Left Shoulder']
local _RightHip = _Torso['Right Hip']
local _LeftHip = _Torso['Left Hip']
local u113 = 1
local u114 = 0
local u115 = 8
local u116 = 35
local u117 = 1
local u118 = false
local u119 = false
local u120 = false
local u121 = false
local u122 = false
local u123 = false
local u124 = false
local u125 = 'Idle'
local u126 = 'rbxassetid://'
local u127 = {
    2734040079,
    1179830130,
    152675132,
    1467405749,
    411386717,
    3517565766,
    509308446,
}
local v128 = _new4(0, _Torso.Size.Y / 2, 0)

necc1 = _new4(0, -_Head.Size.Y / 2, 0)
necc0 = v128

local v129 = _new4(0, 0, 0)

rutjc1 = _new4(0, 0, 0)
rutjc0 = v129

local v130 = _new4(_Torso.Size.X / 2, _Torso.Size.Y / 4, 0)

rsc1 = _new4(-_RightArm.Size.X / 2, _RightArm.Size.Y / 4, 0)
rsc0 = v130

local v131 = _new4(-_Torso.Size.X / 2, _Torso.Size.Y / 4, 0)

lsc1 = _new4(_LeftArm.Size.X / 2, _LeftArm.Size.Y / 4, 0)
lsc0 = v131

local v132 = _new4(_Torso.Size.X / 4, -_Torso.Size.Y / 2, 0)

rhc1 = _new4(0, _RightLeg.Size.Y / 2, 0)
rhc0 = v132

local v133 = _new4(-_Torso.Size.X / 4, -_Torso.Size.Y / 2, 0)

lhc1 = _new4(0, _LeftLeg.Size.Y / 2, 0)
lhc0 = v133

if u98:FindFirstChild('Animate') then
    u98.Animate:Destroy()
end
if _Humanoid:FindFirstChildOfClass('Animator') then
    _Humanoid.Animator:Destroy()
end

local _Motor6D2 = _new2('Motor6D', _Torso)

_Motor6D2.Name = 'Neck'
_Motor6D2.Part0 = _Torso
_Motor6D2.Part1 = _Head

local _Motor6D3 = _new2('Motor6D', _HumanoidRootPart)

_Motor6D3.Name = 'RootJoint'
_Motor6D3.Part0 = _Torso
_Motor6D3.Part1 = _HumanoidRootPart

local _Motor6D4 = _new2('Motor6D', _Torso)

_Motor6D4.Name = 'Right Shoulder'
_Motor6D4.Part0 = _Torso
_Motor6D4.Part1 = _RightArm

local _Motor6D5 = _new2('Motor6D', _Torso)

_Motor6D5.Name = 'Left Shoulder'
_Motor6D5.Part0 = _Torso
_Motor6D5.Part1 = _LeftArm

local _Motor6D6 = _new2('Motor6D', _Torso)

_Motor6D6.Name = 'Right Hip'
_Motor6D6.Part0 = _Torso
_Motor6D6.Part1 = _RightLeg

local _Motor6D7 = _new2('Motor6D', _Torso)

_Motor6D7.Name = 'Left Hip'
_Motor6D7.Part0 = _Torso
_Motor6D7.Part1 = _LeftLeg
_Neck.Parent = nil
_RootJoint.Parent = nil
_RightShoulder.Parent = nil
_LeftShoulder.Parent = nil
_RightHip.Parent = nil
_LeftHip.Parent = nil
_Motor6D2.C1 = necc1
_Motor6D2.C0 = necc0
_Motor6D4.C1 = rsc1
_Motor6D4.C0 = rsc0
_Motor6D5.C1 = lsc1
_Motor6D5.C0 = lsc0
_Motor6D6.C1 = rhc1
_Motor6D6.C0 = rhc0
_Motor6D7.C1 = lhc1
_Motor6D7.C0 = lhc0
_Motor6D3.C1 = rutjc1
_Motor6D3.C0 = rutjc0

u87.New('RemoteEvent', {
    Name = 'ARemote',
    Parent = u98,
})

local _Sound = u87.New('Sound', {
    Looped = true,
    Volume = 0.5,
    SoundId = u126 .. u127[u117],
    Parent = _Torso,
})
local _Sound2 = u87.New('Sound', {
    Looped = true,
    Volume = 7.5,
    SoundId = u126 .. 2658538628,
    Parent = _Torso,
})

if u118 then
    _Sound:Play()
end

function swait()
    _Stepped2:Wait()
end
function rayc(p142, p143, p144, p145)
    return workspace:FindPartOnRayWithIgnoreList(_new5(p142, p143.Unit * p145), p144, false, false)
end
function tween(p146, p147, p148, p149)
    if p146 and p147 then
        local v150 = p149 or true
        local v151 = p148 or TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0)

        if typeof(v151) == 'table' then
            v151 = TweenInfo.new(unpack(v151))
        end

        local v152 = game:GetService('TweenService'):Create(p146, v151, p147)

        if v150 then
            v152:Play()
        end

        return v152
    end
end

mousechanger = game.Players.LocalPlayer:GetMouse().KeyDown:Connect(function(p153)
    if p153 == 'leftcontrol' then
        u119 = not u119
    elseif p153 == 'n' then
        u118 = not u118
    elseif p153 == 'z' then
        u120 = not u120
        u121 = false
        u122 = false
    elseif p153 == 'x' then
        u120 = false
        u121 = not u121
        u122 = false
    elseif p153 == 'c' then
        u120 = false
        u121 = false
        u122 = not u122
    elseif p153 == 'l' then
        u117 = u117 + 1

        if u117 > #u127 then
            u117 = 1
        end

        _Sound.SoundId = u126 .. u127[u117]

        _Sound:Play()

        _Sound.TimePosition = 0
    elseif p153 == 'm' then
        u124 = not u124
    end
end)

_Stepped2:Connect(function()
    u114 = u114 + u113

    local _MoveDirection = _Humanoid.MoveDirection

    if _MoveDirection.Magnitude == 0 then
        _MoveDirection = _HumanoidRootPart.Velocity / 10
    end

    local _CFrame = _HumanoidRootPart.CFrame
    local v156 = _MoveDirection * _CFrame.LookVector
    local v157 = _MoveDirection * _CFrame.RightVector
    local v158 = v156.X + v156.Z
    local v159 = v157.X + v157.Z
    local v160 = {u98}
    local v161, _, _ = rayc(_HumanoidRootPart.Position, -_HumanoidRootPart.CFrame.UpVector, v160, 4.5)
    local _y = _HumanoidRootPart.Velocity.y
    local _Magnitude = (_HumanoidRootPart.Velocity * _new3(1, 0, 1)).Magnitude

    if _Sound.Parent ~= _Torso then
        u87.Remove(_Sound)

        _Sound = u87.New('Sound', {
            Looped = true,
            Volume = 0.5,
            SoundId = u126 .. u127[u117],
            Parent = _Torso,
        })

        _Sound:Play()
    end
    if _Sound2.Parent ~= _Torso then
        u87.Remove(_Sound2)

        _Sound2 = u87.New('Sound', {
            Looped = true,
            Volume = 7.5,
            SoundId = u126 .. 2658538628,
            Parent = _Torso,
        })
    end

    local v164 = v158 > 1 and 1 or (v158 < -1 and -1 or v158)
    local v165 = v159 > 1 and 1 or (v159 < -1 and -1 or v159)

    if u118 then
        if u119 then
            if not u123 then
                u115 = 6
            end
        else
            u115 = 16
        end

        u116 = 65

        if u124 then
            _Sound:Stop()
        else
            _Sound:Resume()
        end
    else
        if u119 then
            u115 = 38
        else
            u115 = 8
        end

        u116 = 35

        _Sound:Stop()
    end

    _Humanoid.WalkSpeed = u115
    _Humanoid.JumpPower = u116

    local v166 = (_LocalPlayer2.Name ~= 'vlad20020' or _random(0, 1, 50) ~= 0.6) and 0 or _random(5, 10)

    if u125 ~= 'walk' or not v161 then
        if u125 ~= 'run' or not v161 then
            if u125 ~= 'jump' or v161 then
                if u125 ~= 'fall' or v161 then
                    if u125 == 'idle' and v161 then
                        if u118 and not (u120 or (u121 or u122)) then
                            if u118 and not (u120 or (u121 or u122)) then
                                _Motor6D2.C1 = _Motor6D2.C1:Lerp(necc1 * _new4(0, 0, 0) * _Angles(-_cos(u114 / 10) * _sin(u114 / 20) * 45, _sin(u114 / 20) * _cos(u114 / 40) * 30, _sin(u114 / 30) * _cos(u114 / 60) * 20, true), 0.2)
                                _Motor6D3.C1 = _Motor6D3.C1:Lerp(rutjc1 * _new4(0.25 * _sin(u114 / 30) * _cos(u114 / 60), -0.65 + 1 * _sin(u114 / 10) * _cos(u114 / 20), 0) * _Angles(_sin(u114 / 10) * _cos(u114 / 20) * 35, 0, _sin(u114 / 30) * _cos(u114 / 60) * 10, true), 0.2)
                                _Motor6D4.C1 = _Motor6D4.C1:Lerp(rsc1 * _new4(0, 0.25 - 0.25 * _sin(u114 / 20) * _cos(u114 / 10), 0.25 * _sin(u114 / 10) * _cos(u114 / 20)) * _Angles(-105 + _sin(u114 / 20) * _cos(u114 / 10) * 65, _sin(u114 / 20) * _cos(u114 / 60) * 5, _sin(u114 / 10) * _cos(u114 / 20) * 70, true), 0.2)
                                _Motor6D5.C1 = _Motor6D5.C1:Lerp(lsc1 * _new4(0, 0.25 - 0.25 * _sin(u114 / 20) * _cos(u114 / 10), 0.25 * _sin(u114 / 10) * _cos(u114 / 20)) * _Angles(-105 + _sin(u114 / 20) * _cos(u114 / 10) * 65, _sin(u114 / 20) * _cos(u114 / 60) * 5, _sin(u114 / 10) * _cos(u114 / 20) * -70, true), 0.2)
                                _Motor6D6.C1 = _Motor6D6.C1:Lerp(rhc1 * _new4(0, -0.625 + 1 * _sin(u114 / 10) * _cos(u114 / 20), 0.25 - 0.5 * _sin(u114 / 10) * _cos(u114 / 20)) * _Angles(10 + _sin(u114 / 10) * _cos(u114 / 20) * 40, 0, _sin(u114 / 30) * _cos(u114 / 60) * 17.5, true), 0.2)
                                _Motor6D7.C1 = _Motor6D7.C1:Lerp(lhc1 * _new4(0, -0.625 + 1 * _sin(u114 / 10) * _cos(u114 / 20), 0.25 - 0.5 * _sin(u114 / 10) * _cos(u114 / 20)) * _Angles(10 + _sin(u114 / 10) * _cos(u114 / 20) * 40, 0, _sin(u114 / 30) * _cos(u114 / 60) * 17.5, true), 0.2)
                                u123 = false

                                _Sound2:Stop()
                            end
                        else
                            _Motor6D2.C1 = _Motor6D2.C1:Lerp(necc1 * _new4(0, 0, 0) * _Angles(_cos(u114 / 20) * 4, _sin(u114 / 80) * 10, 0, true) * _Angles(_random(-v166, v166), _random(-v166, v166), _random(-v166, v166), true), 0.2)
                            _Motor6D3.C1 = _Motor6D3.C1:Lerp(rutjc1 * _new4(_sin(u114 / 80) / 20, _sin(u114 / 20) / 15, _sin(u114 / 30) / 17.5) * _Angles(_sin(u114 / 20) * 0.9, _sin(u114 / 60) * 2.25, _sin(u114 / 80) * 2.25, true), 0.2)
                            _Motor6D4.C1 = _Motor6D4.C1:Lerp(rsc1 * _new4(0, _sin(u114 / 20) / 15, 0) * _Angles(_cos(u114 / 20) * 4, _sin(u114 / 20) * 1.8, _sin(u114 / 80) * 2.25 + _cos(u114 / 20) * 2.25, true), 0.2)
                            _Motor6D5.C1 = _Motor6D5.C1:Lerp(lsc1 * _new4(0, _sin(u114 / 20) / 15, 0) * _Angles(_cos(u114 / 20) * 4, -_sin(u114 / 20) * 1.8, _sin(u114 / 80) * 2.25 + -_cos(u114 / 20) * 2.25, true), 0.2)
                            _Motor6D6.C1 = _Motor6D6.C1:Lerp(rhc1 * _new4(0, _sin(u114 / 20) / 15 + _sin(u114 / 80) / 25, 0) * _Angles(_sin(u114 / 20) * 1.8 - _sin(u114 / 30) * 2.25 + _sin(u114 / 60) * 1.35, _sin(u114 / 60) * 2.25, _sin(u114 / 80) * 3.25, true), 0.2)
                            _Motor6D7.C1 = _Motor6D7.C1:Lerp(lhc1 * _new4(0, _sin(u114 / 20) / 15 - _sin(u114 / 80) / 25, 0) * _Angles(_sin(u114 / 20) * 1.8 - _sin(u114 / 30) * 2.25 - _sin(u114 / 60) * 1.35, _sin(u114 / 60) * 2.25, _sin(u114 / 80) * 3.25, true), 0.2)
                            u123 = false

                            _Sound2:Stop()
                        end
                    end
                else
                    _Motor6D2.C1 = _Motor6D2.C1:Lerp(necc1 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
                    _Motor6D3.C1 = _Motor6D3.C1:Lerp(rutjc1 * _new4(0, 0, 0) * _Angles(0, 0, 0, true) * _Angles(-v164 / 5, 0, -v165 / 5), 0.2)
                    _Motor6D4.C1 = _Motor6D4.C1:Lerp(rsc1 * _new4(0, 0, 0) * _Angles(_sin(u114 / 10) * 5, _cos(u114 / 10) * 5, 0, true), 0.2)
                    _Motor6D5.C1 = _Motor6D5.C1:Lerp(lsc1 * _new4(0, 0, 0) * _Angles(-_sin(u114 / 10) * 5, -_cos(u114 / 10) * 5, 0, true), 0.2)
                    _Motor6D6.C1 = _Motor6D6.C1:Lerp(rhc1 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
                    _Motor6D7.C1 = _Motor6D7.C1:Lerp(lhc1 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
                end
            else
                _Motor6D2.C1 = _Motor6D2.C1:Lerp(necc1 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
                _Motor6D3.C1 = _Motor6D3.C1:Lerp(rutjc1 * _new4(0, 0, 0) * _Angles(0, 0, 0, true) * _Angles(-v164 / 5, 0, -v165 / 5), 0.2)
                _Motor6D4.C1 = _Motor6D4.C1:Lerp(rsc1 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
                _Motor6D5.C1 = _Motor6D5.C1:Lerp(lsc1 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
                _Motor6D6.C1 = _Motor6D6.C1:Lerp(rhc1 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
                _Motor6D7.C1 = _Motor6D7.C1:Lerp(lhc1 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            end
        elseif u118 then
            _Motor6D2.C1 = _Motor6D2.C1:Lerp(necc1 * _new4(0, 0, 0) * _Angles(0, 0, 0, true) * _Angles(-v164 * 1.5, 0, 0), 0.2)
            _Motor6D3.C1 = _Motor6D3.C1:Lerp(rutjc1 * _new4(0, -u65.abs(v164 * 1.5) + 1 * _sin(u114), 0) * _Angles(_sin(u114) * 25, 0, _cos(u114) * 15, true) * _Angles(-v164 * 1.5, 0, -v165 * 1.5), 0.2)
            _Motor6D4.C1 = _Motor6D4.C1:Lerp(rsc1 * _new4(0, 0, 0) * _Angles(-u114 * 50 * (u115 / 750) * v164, _sin(u114) * 200, u114 * 50 * (u115 / 750) * v165, true), 0.2)
            _Motor6D5.C1 = _Motor6D5.C1:Lerp(lsc1 * _new4(0, 0, 0) * _Angles(-u114 * 50 * (u115 / 750) * v164, _sin(u114) * 200, u114 * 50 * (u115 / 750) * v165, true), 0.2)
            _Motor6D6.C1 = _Motor6D6.C1:Lerp(rhc1 * _new4(0, 0, 1 * _sin(u114 / 5) * 5 * (u115 / 750)) * _Angles(u114 * 50 * (u115 / 750) * v164, 0, u114 * 50 * (u115 / 750) * v165, true), 0.2)
            _Motor6D7.C1 = _Motor6D7.C1:Lerp(lhc1 * _new4(0, 0, -1 * _sin(u114 / 5) * 5 * (u115 / 750)) * _Angles(u114 * 50 * (u115 / 750) * v164, 0, u114 * 50 * (u115 / 750) * v165, true), 0.2)

            _Sound2:Resume()

            if _Sound2.TimePosition > _Sound2.TimeLength - 0.1 then
                _Sound2.TimePosition = 8.5
            end
            if _Sound2.TimePosition < 0.1 then
                u115 = 6
            end
            if _Sound2.TimePosition >= 8.5 then
                u115 = 750
                u123 = true
            else
                u115 = u115 + 0.01
            end
        else
            _Motor6D2.C1 = _Motor6D2.C1:Lerp(necc1 * _new4(0, 0, 0) * _Angles(_cos(u114 / 3) * 7.5, _sin(u114 / 6) * 5, 0, true) * _Angles(-v164 / 10, v165 / 2, 0), 0.2)
            _Motor6D3.C1 = _Motor6D3.C1:Lerp(rutjc1 * _new4(0, 0.4 * _cos(u114 / 3), 0) * _Angles(_sin(u114 / 3) * 4, _sin(u114 / 6) * 7.5, 0, true) * _Angles(-v164 / 5, 0, -v165 / 5), 0.2)
            _Motor6D4.C1 = _Motor6D4.C1:Lerp(rsc1 * _new4(0.1 - 0.1 * _cos(u114 / 3), 0, -0.15 - 0.2 * _cos(u114 / 6) * v164) * _Angles(-15 - _sin(u114 / 6) * 110 * v164, -_sin(u114 / 6) * 25 * v164, -10, true), 0.2)
            _Motor6D5.C1 = _Motor6D5.C1:Lerp(lsc1 * _new4(-0.1 + 0.1 * _cos(u114 / 3), 0, -0.15 + 0.2 * _cos(u114 / 6) * v164) * _Angles(-15 + _sin(u114 / 6) * 110 * v164, -_sin(u114 / 6) * 25 * v164, 10, true), 0.2)
            _Motor6D6.C1 = _Motor6D6.C1:Lerp(rhc1 * _new4(0, 0.5 * _cos(u114 / 6), 0.75 * -_cos(u114 / 6)) * _Angles(7.5 * u65.abs(v164) + _sin(u114 / 6) * 80 * v164, _sin(u114 / 6) * 15, _sin(u114 / 6) * 60 * v165, true), 0.2)
            _Motor6D7.C1 = _Motor6D7.C1:Lerp(lhc1 * _new4(0, 0.5 * -_cos(u114 / 6), 0.75 * _cos(u114 / 6)) * _Angles(7.5 * u65.abs(v164) + -_sin(u114 / 6) * 80 * v164, _sin(u114 / 6) * 15, -_sin(u114 / 6) * 60 * v165, true), 0.2)
            u123 = false

            _Sound2:Stop()
        end
    elseif u118 then
        _Motor6D2.C1 = _Motor6D2.C1:Lerp(necc1 * _new4(0, 0, 0) * _Angles(_sin(u114 / 5) * 15, _sin(u114 / 10) * 20, 0, true) * _Angles(-v164 / 10, v165 / 2, 0), 0.2)
        _Motor6D3.C1 = _Motor6D3.C1:Lerp(rutjc1 * _new4(0, _cos(u114 / 5) * 2.5, 0) * _Angles(0, _sin(u114 / 10) * 20, 0, true) * _Angles(-v164 / 5, 0, -v165 / 5), 0.2)
        _Motor6D4.C1 = _Motor6D4.C1:Lerp(rsc1 * _new4(0, 0, _sin(u114 / 10) * 2.5 * v164) * _Angles(-15 + _sin(-u114 / 10) * 60 * v164, -_sin(u114 / 10) * 20 * v164, 0, true), 0.2)
        _Motor6D5.C1 = _Motor6D5.C1:Lerp(lsc1 * _new4(0, 0, -_sin(u114 / 10) * 2.5 * v164) * _Angles(-15 + _sin(u114 / 10) * 60 * v164, -_sin(u114 / 10) * 20 * v164, 0, true), 0.2)
        _Motor6D6.C1 = _Motor6D6.C1:Lerp(rhc1 * _new4(_sin(u114 / 10) * 2.5 * v165, _cos(u114 / 10) * 2.5, -_sin(u114 / 10) * 2.5 * v164) * _Angles(6.5 - -_sin(u114 / 10) * 35 * v164, _sin(u114 / 10) * 10, _sin(u114 / 10) * 35 * v165, true), 0.2)
        _Motor6D7.C1 = _Motor6D7.C1:Lerp(lhc1 * _new4(-_sin(u114 / 10) * 2.5 * v165, -_cos(u114 / 10) * 2.5, _sin(u114 / 10) * 2.5 * v164) * _Angles(6.5 - _sin(u114 / 10) * 35 * v164, _sin(u114 / 10) * 10, -_sin(u114 / 10) * 35 * v165, true), 0.2)
        u123 = false

        _Sound2:Stop()
    else
        _Motor6D2.C1 = _Motor6D2.C1:Lerp(necc1 * _new4(0, 0, 0) * _Angles(_cos(u114 / 3) * 5, 0, 0, true) * _Angles(-v164 / 15, v165 / 2, 0), 0.2)
        _Motor6D3.C1 = _Motor6D3.C1:Lerp(rutjc1 * _new4(0, 0.2 * _cos(u114 / 3), 0) * _Angles(_sin(u114 / 3) * 2.5, _sin(u114 / 6) * 2.5, 0, true) * _Angles(-v164 / 12.5, 0, -v165 / 8.5), 0.2)
        _Motor6D4.C1 = _Motor6D4.C1:Lerp(rsc1 * _new4(0.05 - 0.05 * _cos(u114 / 3), 0, 0.1 * _cos(u114 / 6) * v164) * _Angles(-10 - _sin(u114 / 6) * 40 * v164, -_sin(u114 / 6) * 25 * v164, 0, true), 0.2)
        _Motor6D5.C1 = _Motor6D5.C1:Lerp(lsc1 * _new4(-0.05 + 0.05 * _cos(u114 / 3), 0, -0.1 * _cos(u114 / 6) * v164) * _Angles(-10 + _sin(u114 / 6) * 40 * v164, -_sin(u114 / 6) * 25 * v164, 0, true), 0.2)
        _Motor6D6.C1 = _Motor6D6.C1:Lerp(rhc1 * _new4(0, 0.2 * _cos(u114 / 6), 0.3 * -_cos(u114 / 6)) * _Angles(7.5 * u65.abs(v164) + _sin(u114 / 6) * 40 * v164, _sin(u114 / 6) * 5, _sin(u114 / 6) * 40 * v165, true), 0.2)
        _Motor6D7.C1 = _Motor6D7.C1:Lerp(lhc1 * _new4(0, -0.2 * _cos(u114 / 6), 0.3 * _cos(u114 / 6)) * _Angles(7.5 * u65.abs(v164) - _sin(u114 / 6) * 40 * v164, _sin(u114 / 6) * 5, -_sin(u114 / 6) * 40 * v165, true), 0.2)
        u123 = false

        _Sound2:Stop()
    end
    if _y > 20 then
        u125 = 'jump'
        u113 = 1
        _Motor6D2.C0 = _Motor6D2.C0:Lerp(necc0 * _new4(0, 0, 0) * _Angles(5, 0, 0, true), 0.2)
        _Motor6D3.C0 = _Motor6D3.C0:Lerp(rutjc0 * _new4(0, 0, 0) * _Angles(-5, 0, 0, true), 0.2)
        _Motor6D4.C0 = _Motor6D4.C0:Lerp(rsc0 * _new4(0, -0.15, -0.25) * _Angles(150, 10, 12.5, true), 0.2)
        _Motor6D5.C0 = _Motor6D5.C0:Lerp(lsc0 * _new4(0, -0.15, -0.25) * _Angles(155, -10, -12.5, true), 0.2)
        _Motor6D6.C0 = _Motor6D6.C0:Lerp(rhc0 * _new4(0, 0.5, -0.35) * _Angles(-12.5, 0, 5, true), 0.2)
        _Motor6D7.C0 = _Motor6D7.C0:Lerp(lhc0 * _new4(0, 0.2, -0.15) * _Angles(-2.5, 0, -5, true), 0.2)
    elseif _y < -20 then
        u125 = 'fall'
        u113 = 1
        _Motor6D2.C0 = _Motor6D2.C0:Lerp(necc0 * _new4(0, 0, 0) * _Angles(-7.5, 0, 0, true), 0.2)
        _Motor6D3.C0 = _Motor6D3.C0:Lerp(rutjc0 * _new4(0, 0, 0) * _Angles(5, 0, 0, true), 0.2)
        _Motor6D4.C0 = _Motor6D4.C0:Lerp(rsc0 * _new4(0.25, -0.25, 0) * _Angles(0, 10, 110, true), 0.2)
        _Motor6D5.C0 = _Motor6D5.C0:Lerp(lsc0 * _new4(-0.25, -0.25, 0) * _Angles(0, -10, -110, true), 0.2)
        _Motor6D6.C0 = _Motor6D6.C0:Lerp(rhc0 * _new4(0, 0.2, -0.15) * _Angles(-2.5, 0, 5, true), 0.2)
        _Motor6D7.C0 = _Motor6D7.C0:Lerp(lhc0 * _new4(0, 0.5, -0.35) * _Angles(-12.5, 0, -5, true), 0.2)
    elseif 5 < _Magnitude and (-20 < _y and _y < 20) then
        if u119 then
            u125 = 'run'

            if u118 then
                u113 = 1
            else
                u113 = 0.9
            end

            _Motor6D2.C0 = _Motor6D2.C0:Lerp(necc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D3.C0 = _Motor6D3.C0:Lerp(rutjc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D4.C0 = _Motor6D4.C0:Lerp(rsc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D5.C0 = _Motor6D5.C0:Lerp(lsc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D6.C0 = _Motor6D6.C0:Lerp(rhc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D7.C0 = _Motor6D7.C0:Lerp(lhc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
        else
            u125 = 'walk'

            if u118 then
                u113 = 1
            else
                u113 = 0.6
            end

            _Motor6D2.C0 = _Motor6D2.C0:Lerp(necc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D3.C0 = _Motor6D3.C0:Lerp(rutjc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D4.C0 = _Motor6D4.C0:Lerp(rsc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D5.C0 = _Motor6D5.C0:Lerp(lsc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D6.C0 = _Motor6D6.C0:Lerp(rhc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D7.C0 = _Motor6D7.C0:Lerp(lhc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
        end
    elseif _Magnitude < 5 and (-20 < _y and _y < 20) then
        u125 = 'idle'
        u113 = 1

        if u120 or (u121 or u122) then
            if u120 and not (u121 or u122) then
                _Motor6D2.C0 = _Motor6D2.C0:Lerp(necc0 * _new4(0, 0, 0) * _Angles(-20, 0, 0, true), 0.2)
                _Motor6D3.C0 = _Motor6D3.C0:Lerp(rutjc0 * _new4(0, 1.75, 0) * _Angles(-15, 0, 0, true), 0.2)
                _Motor6D4.C0 = _Motor6D4.C0:Lerp(rsc0 * _new4(-0.1, -0.5, 0.15) * _Angles(-50, -60, 10, true), 0.2)
                _Motor6D5.C0 = _Motor6D5.C0:Lerp(lsc0 * _new4(0, -0.25, -0.2) * _Angles(60, -60, 60, true) * _Angles(40, 0, 0, true), 0.2)
                _Motor6D6.C0 = _Motor6D6.C0:Lerp(rhc0 * _new4(0, 0, 0) * _Angles(70, 7.5, 5, true), 0.2)
                _Motor6D7.C0 = _Motor6D7.C0:Lerp(lhc0 * _new4(0, 1.25, -0.5) * _Angles(70, -10, -5, true), 0.2)
            elseif u120 or (not u121 or u122) then
                if not u120 and (not u121 and u122) then
                    _Motor6D2.C0 = _Motor6D2.C0:Lerp(necc0 * _new4(0, 0, 0) * _Angles(-80, 0, 0, true), 0.2)
                    _Motor6D3.C0 = _Motor6D3.C0:Lerp(rutjc0 * _new4(0, 1.9, 0) * _Angles(-40, 0, 0, true), 0.2)
                    _Motor6D4.C0 = _Motor6D4.C0:Lerp(rsc0 * _new4(-0.25, -0.475, -0.8) * _Angles(85, 0, -80, true) * _Angles(0, 100, 0, true), 0.2)
                    _Motor6D5.C0 = _Motor6D5.C0:Lerp(lsc0 * _new4(0.25, -0.4, -0.75) * _Angles(80, 0, 85, true) * _Angles(0, -87.5, 0, true), 0.2)
                    _Motor6D6.C0 = _Motor6D6.C0:Lerp(rhc0 * _new4(0, 1.85, -0.75) * _Angles(130, -20, -5, true), 0.2)
                    _Motor6D7.C0 = _Motor6D7.C0:Lerp(lhc0 * _new4(0, 1.85, -0.7) * _Angles(150.5, 10, 5, true), 0.2)
                end
            else
                _Motor6D2.C0 = _Motor6D2.C0:Lerp(necc0 * _new4(0, 0, 0) * _Angles(-35, 0, 0, true), 0.2)
                _Motor6D3.C0 = _Motor6D3.C0:Lerp(rutjc0 * _new4(0, 0, -2.4) * _Angles(-87.5, 0, 0, true), 0.2)
                _Motor6D4.C0 = _Motor6D4.C0:Lerp(rsc0 * _new4(-0.1, 0.75, -0.25) * _Angles(195, 0, -65, true) * _Angles(180, 90, 0, true), 0.2)
                _Motor6D5.C0 = _Motor6D5.C0:Lerp(lsc0 * _new4(0.125, -0.3, -0.05) * _Angles(90, 20, 85, true) * _Angles(-30, 20, 0, true), 0.2)
                _Motor6D6.C0 = _Motor6D6.C0:Lerp(rhc0 * _new4(0, 0.25, -1) * _Angles(25, 20, 7.5, true), 0.2)
                _Motor6D7.C0 = _Motor6D7.C0:Lerp(lhc0 * _new4(0, 0, 0) * _Angles(2, -7.5, 5, true), 0.2)
            end
        elseif u118 then
            _Motor6D2.C0 = _Motor6D2.C0:Lerp(necc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D3.C0 = _Motor6D3.C0:Lerp(rutjc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D4.C0 = _Motor6D4.C0:Lerp(rsc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D5.C0 = _Motor6D5.C0:Lerp(lsc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D6.C0 = _Motor6D6.C0:Lerp(rhc0 * _new4(0, 0, 0) * _Angles(0, 0, 5, true), 0.2)
            _Motor6D7.C0 = _Motor6D7.C0:Lerp(lhc0 * _new4(0, 0, 0) * _Angles(0, 0, -5, true), 0.2)
        else
            _Motor6D2.C0 = _Motor6D2.C0:Lerp(necc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D3.C0 = _Motor6D3.C0:Lerp(rutjc0 * _new4(0, 0, 0) * _Angles(0, 0, 0, true), 0.2)
            _Motor6D4.C0 = _Motor6D4.C0:Lerp(rsc0 * _new4(0, 0, 0) * _Angles(0.5, 0, -0.5, true), 0.2)
            _Motor6D5.C0 = _Motor6D5.C0:Lerp(lsc0 * _new4(0, 0, 0) * _Angles(0.5, 0, 0.5, true), 0.2)
            _Motor6D6.C0 = _Motor6D6.C0:Lerp(rhc0 * _new4(0, 0, 0) * _Angles(0, -2.5, 2, true), 0.2)
            _Motor6D7.C0 = _Motor6D7.C0:Lerp(lhc0 * _new4(0, 0, 0) * _Angles(0, 2.5, -2, true), 0.2)
        end
    end
end)

local u167 = nil

u167 = game.Workspace.DescendantAdded:Connect(function(p168)
    if p168.Name == 'Animate' and p168.Parent == _LocalPlayer.Character then
        p168.Enabled = false

        u167:Disconnect()
    end
end)

repeat
    task.wait()
until game.Players.LocalPlayer.Character

task.wait(0.5)

local _Character = _LocalPlayer.Character

_Character.Archivable = true
u38.Name = 'non'
u38.Parent = workspace

task.spawn(function()
    local v170 = u38
    local v171, v172, v173 = ipairs(v170:GetChildren())

    while true do
        local v174

        v173, v174 = v171(v172, v173)

        if v173 == nil then
            break
        end
        if v174:IsA('LocalScript') then
            v174.Enabled = false

            task.wait(0.1)

            v174.Enabled = false
        end
    end
end)

local v175, v176, v177 = ipairs(u38:GetDescendants())

while true do
    local v178, v179 = v175(v176, v177)

    if v178 == nil then
        break
    end

    v177 = v178

    if v179:IsA('BasePart') then
        v179.Transparency = v34
    end
end

local v180, v181, v182 = ipairs(u38:GetDescendants())

while true do
    local v183, v184 = v180(v181, v182)

    if v183 == nil then
        break
    end

    v182 = v183

    if v184:IsA('Decal') then
        v184.Transparency = v34
    end
end

_LocalPlayer.Character = u38

local function u189()
    if _Character:FindFirstChild('Torso') then
        local v185, v186, v187 = pairs(u35)

        while true do
            local v188

            v187, v188 = v185(v186, v187)

            if v187 == nil then
                break
            end
            if _Character:FindFirstChild('Torso'):FindFirstChild(v187) then
                _Character:FindFirstChild('Torso'):FindFirstChild(v187).CurrentAngle = v188
            end
        end
    end
end
local function u197()
    if u38:FindFirstChild('Torso') then
        local v190, v191, v192 = pairs(u35)

        while true do
            local v193

            v192, v193 = v190(v191, v192)

            if v192 == nil then
                break
            end
            if u38:FindFirstChild('Torso'):FindFirstChild(v192) then
                local v194 = u38:FindFirstChild('Torso'):FindFirstChild(v192)
                local v195, v196, _ = v194.Part1.CFrame:ToObjectSpace(u38:FindFirstChild('Torso').CFrame):ToOrientation()

                if v194.Name == 'Right Shoulder' then
                    u35[v192] = -v195
                end
                if v194.Name == 'Left Shoulder' then
                    u35[v192] = v195
                end
                if v194.Name == 'Right Hip' then
                    u35[v192] = -v195
                end
                if v194.Name == 'Left Hip' then
                    u35[v192] = v195
                end
                if v194.Name == 'Neck' then
                    u35[v192] = -v196
                end
            end
        end
    end
end
local function u208()
    local v198 = _Character
    local v199, v200, v201 = ipairs(v198:GetChildren())

    while true do
        local v202

        v201, v202 = v199(v200, v201)

        if v201 == nil then
            break
        end
        if v202:IsA('BasePart') then
            v202.CanCollide = false
        end
    end

    local v203 = u38
    local v204, v205, v206 = ipairs(v203:GetChildren())

    while true do
        local v207

        v206, v207 = v204(v205, v206)

        if v206 == nil then
            break
        end
        if v207:IsA('BasePart') then
            v207.CanCollide = false
        end
    end
end

_RunService.Heartbeat:Connect(function()
    u197()
    u189()

    _Character.HumanoidRootPart.CFrame = u38.Torso.CFrame
end)
_RunService.PreSimulation:Connect(function()
    u208()
end)

game.Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
game.Workspace.CurrentCamera.CameraSubject = _Character.Head

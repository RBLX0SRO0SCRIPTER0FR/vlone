
local _Part = Instance.new('Part', workspace)

_Part.Position = Vector3.new(-1860.61, -399.9, 927.21)
_Part.Name = 'Vip'
_Part.Size = Vector3.new(0, 0.1, 0)
_Part.Anchored = true
_Part.Transparency = 1

local _Part2 = Instance.new('Part', workspace)

_Part2.Position = Vector3.new(-1920.71, -399.9, 929.66)
_Part2.Name = 'Laaabby'
_Part2.Size = Vector3.new(0, 0.1, 0)
_Part2.Anchored = true
_Part2.Transparency = 1

local _Part3 = Instance.new('Part', workspace)

_Part3.Position = Vector3.new(-0.81, 1, -7.31)
_Part3.Name = 'Game'
_Part3.Size = Vector3.new(0, 0.1, 0)
_Part3.Anchored = true
_Part3.Transparency = 1

local _Players = game:GetService('Players')

game:GetService('ReplicatedStorage')
game:GetService('VirtualUser')

local _ = _Players.LocalPlayer

getgenv().Settings = {
    Win = false,
    Rebirth = false,
}

function getHash()
    local v5, v6, v7 = pairs(game:GetService('Workspace').PlayerTycoons:GetDescendants())

    while true do
        local v8

        v7, v8 = v5(v6, v7)

        if v7 == nil then
            break
        end
        if v8:IsA('ObjectValue') and (v8.Name == 'Owner' and tostring(v8.Value) == game.Players.LocalPlayer.Name) then
            return v8.Parent.Parent.Name
        end
    end
end

({}).Names = false

game:GetService('RunService')
game:GetService('UserInputService')

local _ = game:GetService('Workspace').CurrentCamera

game:GetService('Players').LocalPlayer:GetMouse()

local _Message = Instance.new('Message', workspace)

_Message.Text = '\u{611f}\u{8c22}\u{4f7f}\u{7528}\u{6797}'

wait(1.8)
_Message:Destroy()

local _Message2 = Instance.new('Message', workspace)

_Message2.Text = '\u{4f5c}\u{8005}\u{6e38}\u{620f}\u{540d}\u{5b57}linnbnnb'

wait(1.5)
_Message2:Destroy()

local _Message3 = Instance.new('Message', workspace)

_Message3.Text = '\u{60f3}\u{8ddf}\u{6211}\u{73a9}\u{7684}\u{52a0}\u{6211}\u{597d}\u{53cb}'

wait(1.5)
_Message3:Destroy()

local _Message4 = Instance.new('Message', workspace)

_Message4.Text = '\u{8d76}\u{7d27}\u{52a0}\u{6211}\u{597d}\u{53cb}\u{ff0c}\u{61c2}\u{4e0d}\u{61c2}\u{ff1f}'

wait(1.5)
_Message4:Destroy()

DTNAME = '\u{6797}'

local v13 = DTNAME
local u16 = setmetatable({}, {
    __index = function(_, p14)
        return game.GetService(game, p14)
    end,
    __call = function(_, p15)
        return game.GetService(game, p15)
    end,
})

if u16.CoreGui:FindFirstChild(v13) then
    if run then
        run:Disconnect()

        run = nil
    end
    if full then
        full:Disconnect()

        full = nil
    end

    u16.CoreGui[v13]:Destroy()
end

local _new = UDim.new
local _new2 = UDim2.new
local _fromRGB = Color3.fromRGB
local _new3 = Instance.new

local function u21() end

local u22 = u16.Players.LocalPlayer:GetMouse()

getgenv().library = {
    flags = {
        GetState = function(_, p23)
            return library.flags[p23].State
        end,
    },
    modules = {},
    currentTab = nil,
}

function library.UpdateToggle(_, p24, p25)
    local v26 = p25 or library.flags:GetState(p24)

    if v26 ~= library.flags:GetState(p24) then
        library.flags[p24]:SetState(v26)
    end
end

local u34 = {
    Tween = function(_, p27, p28, p29, p30, p31)
        return u16.TweenService:Create(p28, TweenInfo.new(p29 or 0.25, Enum.EasingStyle[p30 or 'Linear'], Enum.EasingDirection[p31 or 'InOut']), p27)
    end,
    SwitchTab = function(_, p32)
        local _currentTab = library.currentTab

        if _currentTab ~= p32 then
            library.currentTab = p32

            u34:Tween({Transparency = 1}, _currentTab[2].Glow):Play()
            u34:Tween({Transparency = 0}, p32[2].Glow):Play()

            _currentTab[1].Visible = false
            p32[1].Visible = true
        end
    end,
}
local _ScreenGui = _new3('ScreenGui')
local _TextButton = _new3('TextButton')
local _ImageLabel = _new3('ImageLabel')
local _UICorner = _new3('UICorner')
local _TextLabel = _new3('TextLabel')
local _UICorner2 = _new3('UICorner')
local _Frame = _new3('Frame')
local _UICorner3 = _new3('UICorner')
local _ScrollingFrame = _new3('ScrollingFrame')
local _UIListLayout = _new3('UIListLayout')
local _UIPadding = _new3('UIPadding')
local _Frame2 = _new3('Frame')
local _UICorner4 = _new3('UICorner')

_new3('ImageLabel')
_new3('UICorner')

_ScreenGui.Name = v13
_ScreenGui.Parent = u16.CoreGui
_ImageLabel.Name = 'Main'
_ImageLabel.Parent = _ScreenGui
_ImageLabel.BackgroundColor3 = _fromRGB(52, 62, 72)
_ImageLabel.BorderSizePixel = 0
_ImageLabel.Position = _new2(0.5, 0, 0.5, 0)
_ImageLabel.Size = _new2(0, 448, 0, 280)
_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel.Active = true
_ImageLabel.Draggable = true
_ImageLabel.Image = 'rbxassetid://17281420682'
_UICorner.CornerRadius = _new(0, 6)
_UICorner.Name = 'MainCorner'
_UICorner.Parent = _ImageLabel
_TextLabel.Parent = _ImageLabel
_TextLabel.BackgroundColor3 = _fromRGB(25, 25, 25)
_TextLabel.BorderSizePixel = 0
_TextLabel.Position = _new2(0, 6, 0, 6)
_TextLabel.Size = _new2(0, 436, 0, 24)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.Text = '  ' .. v13
_TextLabel.TextColor3 = _fromRGB(255, 255, 255)
_TextLabel.TextSize = 14
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.BackgroundTransparency = 0.75
_TextButton.Name = 'Open'
_TextButton.Parent = _ScreenGui
_TextButton.BackgroundColor3 = _ImageLabel.BackgroundColor3
_TextButton.Position = UDim2.new(0.839879155, 0, -0.0123076923, 0)
_TextButton.BorderSizePixel = 2
_TextButton.BorderColor3 = _TextLabel.BackgroundColor3
_TextButton.Size = UDim2.new(0, 55, 0, 25)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = '\u{9690}\u{85cf}'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 14
_TextButton.Active = true
_TextButton.Draggable = true

_TextButton.MouseButton1Down:connect(function()
    TOGGLE = not TOGGLE
    _ImageLabel.Visible = TOGGLE
    _TextButton.Text = TOGGLE and '\u{9690}\u{85cf}' or '\u{6253}\u{5f00}'
end)

_UICorner2.CornerRadius = _new(0, 6)
_UICorner2.Name = 'TextLabelCorner'
_UICorner2.Parent = _TextLabel
_Frame.Name = 'Sidebar'
_Frame.Parent = _ImageLabel
_Frame.BackgroundColor3 = _fromRGB(58, 69, 80)
_Frame.BorderSizePixel = 0
_Frame.Position = _new2(0, 6, 0, 36)
_Frame.Size = _new2(0, 106, 0, 238)
_Frame.BackgroundTransparency = 0.75
_UICorner3.CornerRadius = _new(0, 6)
_UICorner3.Name = 'SidebarCorner'
_UICorner3.Parent = _Frame
_ScrollingFrame.Name = 'TabButtons'
_ScrollingFrame.Parent = _Frame
_ScrollingFrame.Active = true
_ScrollingFrame.BackgroundColor3 = _fromRGB(255, 255, 255)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.BorderSizePixel = 0
_ScrollingFrame.Size = _new2(0, 106, 0, 238)
_ScrollingFrame.ScrollBarThickness = 0
_UIListLayout.Parent = _ScrollingFrame
_UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout.Padding = _new(0, 5)
_UIPadding.Parent = _ScrollingFrame
_UIPadding.PaddingTop = _new(0, 6)
_Frame2.Name = 'TabHolder'
_Frame2.Parent = _ImageLabel
_Frame2.BackgroundColor3 = _fromRGB(58, 69, 80)
_Frame2.BorderSizePixel = 0
_Frame2.Position = _new2(0, 118, 0, 36)
_Frame2.Size = _new2(0, 324, 0, 238)
_Frame2.BackgroundTransparency = 0.75
_UICorner4.CornerRadius = _new(0, 6)
_UICorner4.Name = 'TabHolderCorner'
_UICorner4.Parent = _Frame2

local v48 = _UIListLayout

_UIListLayout.GetPropertyChangedSignal(v48, 'AbsoluteContentSize'):Connect(function()
    _ScrollingFrame.CanvasSize = _new2(0, 0, 0, _UIListLayout.AbsoluteContentSize.Y + 12)
end)

function createBaseNotifications()
    if game:GetService('Players').LocalPlayer.PlayerGui:FindFirstChild('NotificationHolder') then
        return game:GetService('Players').LocalPlayer.PlayerGui.NotificationHolder
    end

    local _ScreenGui2 = Instance.new('ScreenGui')

    _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local _Frame3 = Instance.new('Frame')

    _Frame3.Name = 'ToggleNotif'
    _Frame3.ZIndex = 5
    _Frame3.AnchorPoint = Vector2.new(1, 1)
    _Frame3.Visible = false
    _Frame3.Size = UDim2.new(0, 291, 0, 56)
    _Frame3.Position = UDim2.new(1, 0, 1, 0)
    _Frame3.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    _Frame3.Parent = _ScreenGui2

    local _UICorner5 = Instance.new('UICorner')

    _UICorner5.Name = 'UiCorner'
    _UICorner5.Parent = _Frame3

    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Name = 'Dropshadow'
    _UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _UIStroke.Transparency = 0.8
    _UIStroke.Thickness = 2
    _UIStroke.Color = Color3.fromRGB(20, 20, 20)
    _UIStroke.Parent = _Frame3

    local _Frame4 = Instance.new('Frame')

    _Frame4.Name = 'SepVertical'
    _Frame4.Size = UDim2.new(0, 2, 0, 56)
    _Frame4.BackgroundTransparency = 0.5
    _Frame4.Position = UDim2.new(0.7423077, 0, 0, 0)
    _Frame4.BorderSizePixel = 0
    _Frame4.BackgroundColor3 = Color3.fromRGB(68, 68, 68)
    _Frame4.Parent = _Frame3

    local _Frame5 = Instance.new('Frame')

    _Frame5.Name = 'SepHorizontal'
    _Frame5.Size = UDim2.new(0, 72, 0, 2)
    _Frame5.BackgroundTransparency = 0.5
    _Frame5.Position = UDim2.new(0.75, 0, 0.4464286, 2)
    _Frame5.BorderSizePixel = 0
    _Frame5.BackgroundColor3 = Color3.fromRGB(68, 68, 68)
    _Frame5.Parent = _Frame3

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Name = 'Title'
    _TextLabel2.Size = UDim2.new(0, 216, 0, 19)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.BorderSizePixel = 0
    _TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.FontSize = Enum.FontSize.Size14
    _TextLabel2.TextSize = 14
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.Font = Enum.Font.SourceSans
    _TextLabel2.Parent = _Frame3

    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Name = 'Paragraph'
    _TextLabel3.Size = UDim2.new(0, 218, 0, 37)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Position = UDim2.new(0, 0, 0.3392857, 0)
    _TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.FontSize = Enum.FontSize.Size14
    _TextLabel3.TextSize = 14
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.Text = ''
    _TextLabel3.TextYAlignment = Enum.TextYAlignment.Top
    _TextLabel3.TextWrapped = true
    _TextLabel3.Font = Enum.Font.SourceSans
    _TextLabel3.TextWrap = true
    _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel3.Parent = _Frame3

    local _UIPadding2 = Instance.new('UIPadding')

    _UIPadding2.PaddingLeft = UDim.new(0, 10)
    _UIPadding2.PaddingRight = UDim.new(0, 5)
    _UIPadding2.Parent = _TextLabel3

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Name = 'True'
    _TextButton2.Size = UDim2.new(0, 72, 0, 27)
    _TextButton2.BackgroundTransparency = 1
    _TextButton2.Position = UDim2.new(0.75, 0, 0, 0)
    _TextButton2.BorderSizePixel = 0
    _TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.FontSize = Enum.FontSize.Size14
    _TextButton2.TextSize = 14
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.Text = 'Yes'
    _TextButton2.Font = Enum.Font.SourceSans
    _TextButton2.Parent = _Frame3

    local _TextButton3 = Instance.new('TextButton')

    _TextButton3.Name = 'False'
    _TextButton3.Size = UDim2.new(0, 72, 0, 27)
    _TextButton3.BackgroundTransparency = 1
    _TextButton3.Position = UDim2.new(0.75, 0, 0.5178571, 0)
    _TextButton3.BorderSizePixel = 0
    _TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton3.FontSize = Enum.FontSize.Size14
    _TextButton3.TextSize = 14
    _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton3.Text = 'No'
    _TextButton3.Font = Enum.Font.SourceSans
    _TextButton3.Parent = _Frame3
    Instance.new('LocalScript').Parent = _ScreenGui2

    local _Frame6 = Instance.new('Frame')

    _Frame6.Name = 'DefaultNotif'
    _Frame6.ZIndex = 5
    _Frame6.AnchorPoint = Vector2.new(1, 1)
    _Frame6.Visible = false
    _Frame6.Size = UDim2.new(0, 291, 0, 56)
    _Frame6.Position = UDim2.new(1, 0, 0.9999999, 0)
    _Frame6.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    _Frame6.Parent = _ScreenGui2

    local _UICorner6 = Instance.new('UICorner')

    _UICorner6.Name = 'UiCorner'
    _UICorner6.Parent = _Frame6

    local _UIStroke2 = Instance.new('UIStroke')

    _UIStroke2.Name = 'Dropshadow'
    _UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _UIStroke2.Transparency = 0.8
    _UIStroke2.Thickness = 2
    _UIStroke2.Color = Color3.fromRGB(20, 20, 20)
    _UIStroke2.Parent = _Frame6

    local _TextLabel4 = Instance.new('TextLabel')

    _TextLabel4.Name = 'Title'
    _TextLabel4.Size = UDim2.new(0, 291, 0, 19)
    _TextLabel4.BackgroundTransparency = 1
    _TextLabel4.BorderSizePixel = 0
    _TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel4.FontSize = Enum.FontSize.Size14
    _TextLabel4.TextSize = 14
    _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel4.Font = Enum.Font.SourceSans
    _TextLabel4.Parent = _Frame6

    local _TextLabel5 = Instance.new('TextLabel')

    _TextLabel5.Name = 'Paragraph'
    _TextLabel5.Size = UDim2.new(0, 291, 0, 37)
    _TextLabel5.BackgroundTransparency = 1
    _TextLabel5.Position = UDim2.new(0, 0, 0.3392857, 0)
    _TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel5.FontSize = Enum.FontSize.Size14
    _TextLabel5.TextSize = 14
    _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel5.Text = ''
    _TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
    _TextLabel5.TextWrapped = true
    _TextLabel5.Font = Enum.Font.SourceSans
    _TextLabel5.TextWrap = true
    _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel5.Parent = _Frame6

    local _UIPadding3 = Instance.new('UIPadding')

    _UIPadding3.PaddingLeft = UDim.new(0, 10)
    _UIPadding3.PaddingRight = UDim.new(0, 5)
    _UIPadding3.Parent = _TextLabel5

    if syn then
        syn.protect_gui(_ScreenGui2)
    end

    _ScreenGui2.Parent = game:GetService('Players').LocalPlayer.PlayerGui

    return _ScreenGui2
end

notificationHolder = createBaseNotifications()
notifAmount = 0
removedPos = nil

function library.SelectNotify(_, p66)
    local u67 = p66 or {}

    u67.TweenSpeed = u67.TweenSpeed or 1
    u67.TweenInSpeed = u67.TweenInSpeed or u67.TweenSpeed
    u67.TweenOutSpeed = u67.TweenOutSpeed or u67.TweenSpeed
    u67.TweenVerticalSpeed = u67.TweenVerticalSpeed or u67.TweenSpeed
    u67.Title = u67.Title or 'Title'
    u67.Text = u67.Text or 'Text'
    u67.TrueText = u67.TrueText or 'Yes'
    u67.FalseText = u67.FalseText or 'No'
    u67.Duration = u67.Duration or 5
    u67.Callback = u67.Callback or function()
        warn('No callback for notif')
    end
    notifAmount = notifAmount + 1

    local u68 = notifAmount
    local u69 = notifAmount
    local u70 = true
    local u71 = notificationHolder.ToggleNotif:Clone()
    local u72 = false

    u71.Parent = notificationHolder
    u71.Visible = true
    u71.Position = UDim2.new(1, 300, 1, -5)
    u71.Transparency = 0.05
    u71.True.Text = u67.TrueText
    u71.False.Text = u67.FalseText

    task.spawn(function()
        task.wait(u67.Duration + u67.TweenInSpeed)

        u70 = false
    end)
    u71.True.MouseButton1Click:Connect(function()
        u70 = false
        u72 = true
        notifAmount = notifAmount - 1
        removedPos = u71.Position.Y.Offset

        pcall(u67.Callback, true)
    end)
    u71.False.MouseButton1Click:Connect(function()
        u70 = false
        u72 = true
        notifAmount = notifAmount - 1
        removedPos = u71.Position.Y.Offset

        pcall(u67.Callback, false)
    end)

    u71.Paragraph.Text = u67.Text
    u71.Title.Text = u67.Title

    local v73 = u71

    u71.TweenPosition(v73, UDim2.new(1, -5, 1, -5), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, u67.TweenInSpeed)
    task.spawn(function()
        local _Position = u71.Position

        while u70 and task.wait() do
            local _Position2 = u71.Position

            if u68 < notifAmount then
                u71:TweenPosition(UDim2.new(1, -5, 1, _Position.Y.Offset - 65 * (notifAmount - u69)), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, u67.TweenVerticalSpeed, true)

                u68 = u68 + 1
            end
            if notifAmount < u68 then
                if removedPos <= _Position2.Y.Offset then
                    u69 = u69 - 1
                else
                    u71:TweenPosition(UDim2.new(1, -5, 1, _Position.Y.Offset - 65 * (notifAmount - u69)), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, u67.TweenVerticalSpeed, true)
                end

                u68 = u68 - 1
            end
        end

        local _Position3 = u71.Position

        if u72 == false then
            notifAmount = notifAmount - 1
            removedPos = u71.Position.Y.Offset
        end

        u71:TweenPosition(UDim2.new(1, 300, 1, _Position3.Y.Offset), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, u67.TweenOutSpeed, true)
        task.wait(u67.TweenOutSpeed)
        u71:Destroy()
    end)
end
function library.Notify(_, p77)
    local u78 = p77 or {}

    u78.TweenSpeed = u78.TweenSpeed or 1
    u78.TweenInSpeed = u78.TweenInSpeed or u78.TweenSpeed
    u78.TweenOutSpeed = u78.TweenOutSpeed or u78.TweenSpeed
    u78.TweenVerticalSpeed = u78.TweenVerticalSpeed or u78.TweenSpeed
    u78.Title = u78.Title or 'Title'
    u78.Text = u78.Text or 'Text'
    u78.Duration = u78.Duration or 5
    notifAmount = notifAmount + 1

    local u79 = notifAmount
    local u80 = notifAmount
    local u81 = false
    local u82 = true
    local u83 = notificationHolder.DefaultNotif:Clone()

    u83.Parent = notificationHolder
    u83.Visible = true
    u83.Position = UDim2.new(1, 300, 1, -5)
    u83.Transparency = 0.05

    u83.InputBegan:Connect(function(p84)
        if p84.UserInputType == Enum.UserInputType.MouseButton1 then
            task.spawn(function()
                local v85 = TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)

                game:GetService('TweenService'):Create(u83, v85, {Transparency = 0.8}):Play()
            end)

            u82 = false
            u81 = true
            notifAmount = notifAmount - 1
            removedPos = u83.Position.Y.Offset
        end
    end)
    task.spawn(function()
        task.wait(u78.Duration + u78.TweenInSpeed)

        u82 = false
    end)

    u83.Paragraph.Text = u78.Text
    u83.Title.Text = u78.Title

    local v86 = u83

    u83.TweenPosition(v86, UDim2.new(1, -5, 1, -5), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, u78.TweenInSpeed)
    task.spawn(function()
        local _Position4 = u83.Position

        while u82 and task.wait() do
            local _Position5 = u83.Position

            if u79 < notifAmount then
                u83:TweenPosition(UDim2.new(1, -5, 1, _Position4.Y.Offset - 65 * (notifAmount - u80)), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, u78.TweenVerticalSpeed, true)

                u79 = u79 + 1
            end
            if notifAmount < u79 then
                if removedPos <= _Position5.Y.Offset then
                    u80 = u80 - 1
                else
                    u83:TweenPosition(UDim2.new(1, -5, 1, _Position4.Y.Offset - 65 * (notifAmount - u80)), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, u78.TweenVerticalSpeed, true)
                end

                u79 = u79 - 1
            end
        end

        local _Position6 = u83.Position

        if u81 == false then
            notifAmount = notifAmount - 1
            removedPos = u83.Position.Y.Offset
        end

        u83:TweenPosition(UDim2.new(1, 300, 1, _Position6.Y.Offset), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, u78.TweenOutSpeed, true)
        task.wait(u78.TweenOutSpeed)
        u83:Destroy()
    end)
end
function library.CreateTab(_, p90)
    local _TextButton4 = _new3('TextButton')
    local _UICorner7 = _new3('UICorner')
    local _Frame7 = _new3('Frame')
    local _UICorner8 = _new3('UICorner')
    local _UIGradient = _new3('UIGradient')
    local _ScrollingFrame2 = _new3('ScrollingFrame')
    local _UIPadding4 = _new3('UIPadding')
    local _UIListLayout2 = _new3('UIListLayout')

    _TextButton4.Name = 'TabButton'
    _TextButton4.Parent = _ScrollingFrame
    _TextButton4.BackgroundColor3 = _fromRGB(52, 62, 72)
    _TextButton4.BorderSizePixel = 0
    _TextButton4.Size = _new2(0, 94, 0, 28)
    _TextButton4.AutoButtonColor = false
    _TextButton4.Font = Enum.Font.GothamSemibold
    _TextButton4.Text = p90
    _TextButton4.TextColor3 = _fromRGB(255, 255, 255)
    _TextButton4.TextSize = 14
    _TextButton4.BackgroundTransparency = 0.75
    _UICorner7.CornerRadius = _new(0, 6)
    _UICorner7.Name = 'TabButtonCorner'
    _UICorner7.Parent = _TextButton4
    _Frame7.Name = 'Glow'
    _Frame7.Parent = _TextButton4
    _Frame7.BackgroundColor3 = _fromRGB(255, 255, 255)
    _Frame7.BorderSizePixel = 0
    _Frame7.Position = _new2(0, 0, 0.928571463, 0)
    _Frame7.Size = _new2(0, 94, 0, 2)
    _Frame7.Transparency = 1
    _UICorner8.CornerRadius = _new(0, 6)
    _UICorner8.Name = 'GlowCorner'
    _UICorner8.Parent = _Frame7
    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, _fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.5, _fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, _fromRGB(255, 255, 255)),
    })
    _UIGradient.Name = 'GlowGradient'
    _UIGradient.Parent = _Frame7
    _ScrollingFrame2.Name = 'Tab'
    _ScrollingFrame2.Parent = _Frame2
    _ScrollingFrame2.Active = true
    _ScrollingFrame2.BackgroundColor3 = _fromRGB(255, 255, 255)
    _ScrollingFrame2.BackgroundTransparency = 1
    _ScrollingFrame2.BorderSizePixel = 0
    _ScrollingFrame2.Size = _new2(0, 324, 0, 238)
    _ScrollingFrame2.ScrollBarThickness = 0
    _ScrollingFrame2.Visible = false

    if library.currentTab == nil then
        library.currentTab = {_ScrollingFrame2, _TextButton4}
        _Frame7.Transparency = 0
        _ScrollingFrame2.Visible = true
    end

    _UIPadding4.Name = 'TabPadding'
    _UIPadding4.Parent = _ScrollingFrame2
    _UIPadding4.PaddingTop = _new(0, 6)
    _UIListLayout2.Name = 'TabLayout'
    _UIListLayout2.Parent = _ScrollingFrame2
    _UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
    _UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout2.Padding = _new(0, 5)

    _UIListLayout2:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
        _ScrollingFrame2.CanvasSize = _new2(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y + 12)
    end)
    _TextButton4.MouseButton1Click:Connect(function()
        u34:SwitchTab({_ScrollingFrame2, _TextButton4})
    end)

    return {
        Separator = function(_)
            local _Frame8 = _new3('Frame')

            _Frame8.Transparency = 1
            _Frame8.Size = _new2(0, 0, 0, 0)
            _Frame8.BorderSizePixel = 0
            _Frame8.Parent = _ScrollingFrame2
        end,
        Button = function(_, p100, p101)
            local v102 = p101 or u21
            local _TextButton5 = _new3('TextButton')
            local _UICorner9 = _new3('UICorner')

            _TextButton5.Name = 'BtnModule'
            _TextButton5.Parent = _ScrollingFrame2
            _TextButton5.BackgroundColor3 = _fromRGB(52, 62, 72)
            _TextButton5.BorderSizePixel = 0
            _TextButton5.Size = _new2(0, 312, 0, 28)
            _TextButton5.AutoButtonColor = false
            _TextButton5.Font = Enum.Font.GothamSemibold
            _TextButton5.Text = '  ' .. p100
            _TextButton5.TextColor3 = _fromRGB(255, 255, 255)
            _TextButton5.TextSize = 14
            _TextButton5.TextXAlignment = Enum.TextXAlignment.Left
            _TextButton5.BackgroundTransparency = 0.75
            _UICorner9.CornerRadius = _new(0, 6)
            _UICorner9.Name = 'BtnModuleCorner'
            _UICorner9.Parent = _TextButton5

            _TextButton5.MouseButton1Click:Connect(v102)
        end,
        Toggle = function(_, p105, p106, p107, p108)
            local v109 = p108 or u21
            local v110 = p107 or false
            local _TextButton6 = _new3('TextButton')
            local _UICorner10 = _new3('UICorner')
            local _Frame9 = _new3('Frame')
            local _UIGradient2 = _new3('UIGradient')
            local _UICorner11 = _new3('UICorner')
            local _Frame10 = _new3('Frame')
            local _UICorner12 = _new3('UICorner')
            local _UIGradient3 = _new3('UIGradient')

            library.flags[p106 or p105] = {
                State = false,
                Callback = v109,
                SetState = function(_, p119)
                    if p119 == nil or not p119 then
                        p119 = not library.flags:GetState(p106)
                    end

                    library.flags[p106].State = p119

                    task.spawn(function()
                        library.flags[p106].Callback(p119)
                    end)
                    u34:Tween({
                        Transparency = p119 and 1 or 0,
                    }, _Frame9):Play()
                    u34:Tween({
                        Transparency = p119 and 0 or 1,
                    }, _Frame10):Play()
                end,
            }
            _TextButton6.Name = 'ToggleModule'
            _TextButton6.Parent = _ScrollingFrame2
            _TextButton6.BackgroundColor3 = _fromRGB(52, 62, 72)
            _TextButton6.BorderSizePixel = 0
            _TextButton6.Size = _new2(0, 312, 0, 28)
            _TextButton6.AutoButtonColor = false
            _TextButton6.Font = Enum.Font.GothamSemibold
            _TextButton6.Text = '  ' .. p105
            _TextButton6.TextColor3 = _fromRGB(255, 255, 255)
            _TextButton6.TextSize = 14
            _TextButton6.TextXAlignment = Enum.TextXAlignment.Left
            _TextButton6.BackgroundTransparency = 0.75
            _UICorner10.CornerRadius = _new(0, 6)
            _UICorner10.Name = 'ToggleModuleCorner'
            _UICorner10.Parent = _TextButton6
            _Frame9.Name = 'OffStatus'
            _Frame9.Parent = _TextButton6
            _Frame9.BackgroundColor3 = _fromRGB(255, 255, 255)
            _Frame9.BorderSizePixel = 0
            _Frame9.Position = _new2(0.878205061, 0, 0.178571433, 0)
            _Frame9.Size = _new2(0, 34, 0, 18)
            _UIGradient2.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, _fromRGB(255, 83, 83)),
                ColorSequenceKeypoint.new(1, _fromRGB(255, 83, 83)),
            })
            _UIGradient2.Rotation = 300
            _UIGradient2.Name = 'OffGrad'
            _UIGradient2.Parent = _Frame9
            _UICorner11.CornerRadius = _new(0, 4)
            _UICorner11.Name = 'OffStatusCorner'
            _UICorner11.Parent = _Frame9
            _Frame10.Name = 'OnStatus'
            _Frame10.Parent = _TextButton6
            _Frame10.BackgroundColor3 = _fromRGB(255, 255, 255)
            _Frame10.BackgroundTransparency = 1
            _Frame10.BorderSizePixel = 0
            _Frame10.Position = _new2(0.878205121, 0, 0.178571433, 0)
            _Frame10.Size = _new2(0, 34, 0, 18)
            _Frame10.Transparency = 1
            _UICorner12.CornerRadius = _new(0, 4)
            _UICorner12.Name = 'OnStatusCorner'
            _UICorner12.Parent = _Frame10
            _UIGradient3.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, _fromRGB(53, 255, 134)),
                ColorSequenceKeypoint.new(1, _fromRGB(53, 255, 134)),
            })
            _UIGradient3.Rotation = 300
            _UIGradient3.Name = 'OnGrad'
            _UIGradient3.Parent = _Frame10

            _TextButton6.MouseButton1Click:Connect(function()
                library.flags[p106 or p105]:SetState()
            end)

            if v110 then
                library.flags[p106 or p105]:SetState(v110)
            end
        end,
        NewBind = function(_, p120, p121, p122)
            local v123 = Enum.KeyCode[p121]
            local u124 = {
                Return = true,
                Space = true,
                Tab = true,
                Backquote = true,
                CapsLock = true,
                Escape = true,
                Unknown = true,
            }
            local u125 = {
                RightControl = 'Right Ctrl',
                LeftControl = 'Left Ctrl',
                LeftShift = 'Left Shift',
                RightShift = 'Right Shift',
                Semicolon = ';',
                Quote = '"',
                LeftBracket = '[',
                RightBracket = ']',
                Equals = '=',
                Minus = '-',
                RightAlt = 'Right Alt',
                LeftAlt = 'Left Alt',
            }
            local u126 = v123
            local u127 = not v123 or u125[v123.Name] or (v123.Name or 'None')
            local _TextButton7 = _new3('TextButton')
            local _UICorner13 = _new3('UICorner')
            local _TextButton8 = _new3('TextButton')
            local _UICorner14 = _new3('UICorner')

            _TextButton7.Name = 'KeybindModule'
            _TextButton7.Parent = _ScrollingFrame2
            _TextButton7.BackgroundColor3 = _fromRGB(52, 62, 72)
            _TextButton7.BorderSizePixel = 0
            _TextButton7.Size = _new2(0, 312, 0, 28)
            _TextButton7.AutoButtonColor = false
            _TextButton7.Font = Enum.Font.GothamSemibold
            _TextButton7.Text = '  ' .. p120
            _TextButton7.TextColor3 = _fromRGB(255, 255, 255)
            _TextButton7.TextSize = 14
            _TextButton7.TextXAlignment = Enum.TextXAlignment.Left
            _UICorner13.CornerRadius = _new(0, 6)
            _UICorner13.Name = 'KeybindModuleCorner'
            _UICorner13.Parent = _TextButton7
            _TextButton8.Name = 'KeybindValue'
            _TextButton8.Parent = _TextButton7
            _TextButton8.BackgroundColor3 = _fromRGB(58, 69, 80)
            _TextButton8.BorderSizePixel = 0
            _TextButton8.Position = _new2(0.75, 0, 0.178571433, 0)
            _TextButton8.Size = _new2(0, 74, 0, 18)
            _TextButton8.AutoButtonColor = false
            _TextButton8.Font = Enum.Font.Gotham
            _TextButton8.Text = u127
            _TextButton8.TextColor3 = _fromRGB(255, 255, 255)
            _TextButton8.TextSize = 12
            _UICorner14.CornerRadius = _new(0, 4)
            _UICorner14.Name = 'KeybindValueCorner'
            _UICorner14.Parent = _TextButton8

            u16.UserInputService.InputBegan:Connect(function(p132, p133)
                if p133 then
                    return
                elseif p132.UserInputType == Enum.UserInputType.Keyboard then
                    if p132.KeyCode == u126 then
                        p122(u126.Name)
                    end
                else
                    return
                end
            end)
            _TextButton8.MouseButton1Click:Connect(function()
                _TextButton8.Text = '...'

                wait()

                local v134, _ = u16.UserInputService.InputEnded:Wait()
                local v135 = tostring(v134.KeyCode.Name)

                if v134.UserInputType == Enum.UserInputType.Keyboard then
                    if u124[v135] then
                        _TextButton8.Text = u127
                    else
                        wait()

                        u126 = Enum.KeyCode[v135]
                        _TextButton8.Text = u125[v135] or v135
                    end
                else
                    _TextButton8.Text = u127

                    return
                end
            end)
        end,
        Slider = function(_, p136, p137, p138, p139, p140, p141, p142)
            local u143 = p138 or p139
            local u144 = p142 or u21
            local _TextButton9 = _new3('TextButton')
            local _UICorner15 = _new3('UICorner')
            local _Frame11 = _new3('Frame')
            local _UICorner16 = _new3('UICorner')
            local _Frame12 = _new3('Frame')
            local _UICorner17 = _new3('UICorner')
            local _TextBox = _new3('TextBox')
            local _UICorner18 = _new3('UICorner')
            local _TextButton10 = _new3('TextButton')
            local _TextButton11 = _new3('TextButton')
            local v159 = {
                State = u143,
                SetValue = function(_, p155)
                    local v156 = (u22.X - _Frame11.AbsolutePosition.X) / _Frame11.AbsoluteSize.X

                    if p155 then
                        v156 = (p155 - p139) / (p140 - p139)
                    end

                    local v157 = math.clamp(v156, 0, 1)
                    local v158

                    if p141 then
                        v158 = p155 or tonumber(string.format('%.1f', tostring(p139 + (p140 - p139) * v157)))
                    else
                        v158 = p155 or math.floor(p139 + (p140 - p139) * v157)
                    end

                    library.flags[p137].State = tonumber(v158)
                    _TextBox.Text = tostring(v158)
                    _Frame12.Size = _new2(v157, 0, 1, 0)

                    u144(tonumber(v158))
                end,
            }

            library.flags[p137] = v159
            _TextButton9.Name = 'SliderModule'
            _TextButton9.Parent = _ScrollingFrame2
            _TextButton9.BackgroundColor3 = _fromRGB(52, 62, 72)
            _TextButton9.BorderSizePixel = 0
            _TextButton9.Position = _new2(0, 0, -0.140425533, 0)
            _TextButton9.Size = _new2(0, 312, 0, 28)
            _TextButton9.AutoButtonColor = false
            _TextButton9.Font = Enum.Font.GothamSemibold
            _TextButton9.Text = '  ' .. p136
            _TextButton9.TextColor3 = _fromRGB(255, 255, 255)
            _TextButton9.TextSize = 14
            _TextButton9.TextXAlignment = Enum.TextXAlignment.Left
            _TextButton9.BackgroundTransparency = 0.75
            _UICorner15.CornerRadius = _new(0, 6)
            _UICorner15.Name = 'SliderModuleCorner'
            _UICorner15.Parent = _TextButton9
            _Frame11.Name = 'SliderBar'
            _Frame11.Parent = _TextButton9
            _Frame11.BackgroundColor3 = _fromRGB(58, 69, 80)
            _Frame11.BackgroundTransparency = 0.75
            _Frame11.BorderSizePixel = 0
            _Frame11.Position = _new2(0.442307681, 0, 0.392857134, 0)
            _Frame11.Size = _new2(0, 108, 0, 6)
            _UICorner16.CornerRadius = _new(0, 2)
            _UICorner16.Name = 'SliderBarCorner'
            _UICorner16.Parent = _Frame11
            _Frame12.Name = 'SliderPart'
            _Frame12.Parent = _Frame11
            _Frame12.BackgroundColor3 = _fromRGB(255, 255, 255)
            _Frame12.BorderSizePixel = 0
            _Frame12.Size = _new2(0, 0, 0, 6)
            _UICorner17.CornerRadius = _new(0, 2)
            _UICorner17.Name = 'SliderPartCorner'
            _UICorner17.Parent = _Frame12
            _TextBox.Name = 'SliderValue'
            _TextBox.Parent = _TextButton9
            _TextBox.BackgroundColor3 = _fromRGB(58, 69, 80)
            _TextBox.BackgroundTransparency = 0.75
            _TextBox.BorderSizePixel = 0
            _TextBox.Position = _new2(0.884615362, 0, 0.178571433, 0)
            _TextBox.Size = _new2(0, 32, 0, 18)
            _TextBox.Font = Enum.Font.Gotham
            _TextBox.Text = u143 or p139
            _TextBox.TextColor3 = _fromRGB(255, 255, 255)
            _TextBox.TextSize = 12
            _UICorner18.CornerRadius = _new(0, 4)
            _UICorner18.Name = 'SliderValueCorner'
            _UICorner18.Parent = _TextBox
            _TextButton10.Name = 'AddSlider'
            _TextButton10.Parent = _TextButton9
            _TextButton10.BackgroundColor3 = _fromRGB(255, 255, 255)
            _TextButton10.BackgroundTransparency = 1
            _TextButton10.BorderSizePixel = 0
            _TextButton10.Position = _new2(0.807692289, 0, 0.178571433, 0)
            _TextButton10.Size = _new2(0, 18, 0, 18)
            _TextButton10.Font = Enum.Font.Gotham
            _TextButton10.Text = '+'
            _TextButton10.TextColor3 = _fromRGB(255, 255, 255)
            _TextButton10.TextSize = 18
            _TextButton11.Name = 'MinusSlider'
            _TextButton11.Parent = _TextButton9
            _TextButton11.BackgroundColor3 = _fromRGB(255, 255, 255)
            _TextButton11.BackgroundTransparency = 1
            _TextButton11.BorderSizePixel = 0
            _TextButton11.Position = _new2(0.365384609, 0, 0.178571433, 0)
            _TextButton11.Size = _new2(0, 18, 0, 18)
            _TextButton11.Font = Enum.Font.Gotham
            _TextButton11.Text = '-'
            _TextButton11.TextColor3 = _fromRGB(255, 255, 255)
            _TextButton11.TextSize = 18

            _TextButton11.MouseButton1Click:Connect(function()
                local v160 = library.flags:GetState(p137)
                local v161 = math.clamp(v160 - 1, p139, p140)

                library.flags[p137]:SetValue(v161)
            end)
            _TextButton10.MouseButton1Click:Connect(function()
                local v162 = library.flags:GetState(p137)
                local v163 = math.clamp(v162 + 1, p139, p140)

                library.flags[p137]:SetValue(v163)
            end)
            library.flags[p137]:SetValue(u143)

            local u164 = false
            local u165 = false
            local u166 = {
                [''] = true,
                ['-'] = true,
            }

            _Frame11.InputBegan:Connect(function(p167)
                if p167.UserInputType == Enum.UserInputType.MouseButton1 or p167.UserInputType == Enum.UserInputType.Touch then
                    library.flags[p137]:SetValue()

                    u164 = true
                end
            end)
            u16.UserInputService.InputEnded:Connect(function(p168)
                if u164 and p168.UserInputType == Enum.UserInputType.MouseButton1 or p168.UserInputType == Enum.UserInputType.Touch then
                    u164 = false
                end
            end)
            u16.UserInputService.InputChanged:Connect(function(_)
                if u164 == true then
                    library.flags[p137]:SetValue()
                end
            end)
            _TextBox.Focused:Connect(function()
                u165 = true
            end)
            _TextBox.FocusLost:Connect(function()
                u165 = false

                if _TextBox.Text == '' then
                    library.flags[p137]:SetValue(u143)
                end
            end)

            local v169 = _TextBox

            _TextBox.GetPropertyChangedSignal(v169, 'Text'):Connect(function()
                if u165 then
                    _TextBox.Text = _TextBox.Text:gsub('%D+', '')

                    local _Text = _TextBox.Text

                    if tonumber(_Text) then
                        if not u166[_Text] then
                            if p140 < tonumber(_Text) then
                                _Text = p140
                                _TextBox.Text = tostring(p140)
                            end

                            library.flags[p137]:SetValue(tonumber(_Text))
                        end
                    else
                        _TextBox.Text = _TextBox.Text:gsub('%D+', '')
                    end
                end
            end)
        end,
        Dropdown = function(_, p171, p172, p173, p174)
            local u175 = p174 or u21

            library.flags[p172] = {
                State = p173[1],
            }

            local _TextButton12 = _new3('TextButton')
            local _UICorner19 = _new3('UICorner')
            local _TextBox2 = _new3('TextBox')
            local _TextButton13 = _new3('TextButton')
            local _TextButton14 = _new3('TextButton')
            local _UICorner20 = _new3('UICorner')
            local _UIListLayout3 = _new3('UIListLayout')
            local _UIPadding5 = _new3('UIPadding')

            _TextButton12.Name = 'DropdownModule'
            _TextButton12.Parent = _ScrollingFrame2
            _TextButton12.BackgroundColor3 = _fromRGB(52, 62, 72)
            _TextButton12.BorderSizePixel = 0
            _TextButton12.Size = _new2(0, 312, 0, 28)
            _TextButton12.AutoButtonColor = false
            _TextButton12.Font = Enum.Font.GothamSemibold
            _TextButton12.Text = ''
            _TextButton12.TextColor3 = _fromRGB(255, 255, 255)
            _TextButton12.TextSize = 14
            _TextButton12.TextXAlignment = Enum.TextXAlignment.Left
            _TextButton12.BackgroundTransparency = 0.75
            _UICorner19.CornerRadius = _new(0, 6)
            _UICorner19.Name = 'DropdownModuleCorner'
            _UICorner19.Parent = _TextButton12
            _TextBox2.Name = 'DropdownText'
            _TextBox2.Parent = _TextButton12
            _TextBox2.BackgroundColor3 = _fromRGB(255, 255, 255)
            _TextBox2.BackgroundTransparency = 1
            _TextBox2.Position = _new2(0.025641026, 0, 0, 0)
            _TextBox2.Size = _new2(0, 192, 0, 28)
            _TextBox2.Font = Enum.Font.GothamSemibold
            _TextBox2.PlaceholderText = p171
            _TextBox2.PlaceholderColor3 = _fromRGB(255, 255, 255)
            _TextBox2.TextColor3 = _fromRGB(255, 255, 255)
            _TextBox2.TextSize = 14
            _TextBox2.TextXAlignment = Enum.TextXAlignment.Left
            _TextBox2.Text = ''
            _TextButton13.Name = 'OpenDropdown'
            _TextButton13.Parent = _TextButton12
            _TextButton13.BackgroundColor3 = _fromRGB(255, 255, 255)
            _TextButton13.BackgroundTransparency = 1
            _TextButton13.BorderSizePixel = 0
            _TextButton13.Position = _new2(0.907051265, 0, 0.178571433, 0)
            _TextButton13.Size = _new2(0, 18, 0, 18)
            _TextButton13.Font = Enum.Font.Gotham
            _TextButton13.Text = '+'
            _TextButton13.TextColor3 = _fromRGB(255, 255, 255)
            _TextButton13.TextSize = 22
            _TextButton14.Name = 'DropdownBottom'
            _TextButton14.Parent = _ScrollingFrame2
            _TextButton14.BackgroundColor3 = _fromRGB(52, 62, 72)
            _TextButton14.BackgroundTransparency = 0.75
            _TextButton14.BorderSizePixel = 0
            _TextButton14.ClipsDescendants = true
            _TextButton14.Position = _new2(0.0185185187, 0, 0.206896558, 0)
            _TextButton14.Size = _new2(0, 312, 0, 0)
            _TextButton14.AutoButtonColor = false
            _TextButton14.Font = Enum.Font.GothamSemibold
            _TextButton14.Text = ''
            _TextButton14.TextColor3 = _fromRGB(255, 255, 255)
            _TextButton14.TextSize = 14
            _TextButton14.TextXAlignment = Enum.TextXAlignment.Left
            _TextButton14.Visible = false
            _UICorner20.CornerRadius = _new(0, 6)
            _UICorner20.Name = 'DropdownBottomCorner'
            _UICorner20.Parent = _TextButton14
            _UIListLayout3.Name = 'DropdownBottomLayout'
            _UIListLayout3.Parent = _TextButton14
            _UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Center
            _UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
            _UIListLayout3.Padding = _new(0, 6)
            _UIPadding5.Name = 'DropdownBottomPadding'
            _UIPadding5.Parent = _TextButton14
            _UIPadding5.PaddingTop = _new(0, 6)

            local u184 = false
            local v185 = _UIListLayout3

            _UIListLayout3.GetPropertyChangedSignal(v185, 'AbsoluteContentSize'):Connect(function()
                if u184 then
                    u34:Tween({
                        Size = _new2(0, 312, 0, _UIListLayout3.AbsoluteContentSize.Y + 12),
                    }, _TextButton14, 0.1):Play()
                end
            end)

            local function u191()
                local _Text2 = _TextBox2.Text
                local v187 = next
                local v188, v189 = _TextButton14:GetChildren()

                while true do
                    local v190

                    v189, v190 = v187(v188, v189)

                    if v189 == nil then
                        break
                    end
                    if v190:IsA('TextButton') then
                        if string.find(v190.Name:lower(), _Text2:lower()) then
                            v190.Visible = true
                        else
                            v190.Visible = false
                        end
                    end
                end
            end
            local function u192()
                u184 = not u184

                if u184 then
                    _TextButton14.Visible = true

                    u191()
                else
                    task.spawn(function()
                        task.wait(0.35)

                        _TextButton14.Visible = false
                    end)
                end

                _TextButton13.Text = u184 and '-' or '+'

                u34:Tween({
                    Size = _new2(0, 312, 0, u184 and _UIListLayout3.AbsoluteContentSize.Y + 12 or 0),
                }, _TextButton14, 0.35):Play()
            end

            _TextButton13.MouseButton1Click:Connect(u192)
            _TextBox2.Focused:Connect(function()
                if not u184 then
                    u192()
                end
            end)

            local v193 = _TextBox2

            _TextBox2.GetPropertyChangedSignal(v193, 'Text'):Connect(function()
                local _Text3 = _TextBox2.Text
                local v195 = next
                local v196, v197 = _TextButton14:GetChildren()

                while true do
                    local v198

                    v197, v198 = v195(v196, v197)

                    if v197 == nil then
                        break
                    end
                    if v198:IsA('TextButton') then
                        if string.find(v198.Name:lower(), _Text3:lower()) then
                            v198.Visible = true
                        else
                            v198.Visible = false
                        end
                    end
                end
            end)

            library.flags[p172].SetOptions = function(_, p199)
                library.flags[p172]:ClearOptions()

                for v200 = 1, #p199 do
                    library.flags[p172]:AddOption(p199[v200])
                end
            end
            library.flags[p172].ClearOptions = function(_)
                local v201 = _TextButton14:GetChildren()

                for v202 = 1, #v201 do
                    local v203 = v201[v202]

                    if v203:IsA('TextButton') then
                        v203:Destroy()
                    end
                end
            end
            library.flags[p172].AddOption = function(_, p204)
                local _TextButton15 = _new3('TextButton')
                local _UICorner21 = _new3('UICorner')

                _TextButton15.Name = p204
                _TextButton15.Parent = _TextButton14
                _TextButton15.BackgroundColor3 = _fromRGB(58, 69, 80)
                _TextButton15.BackgroundTransparency = 0.75
                _TextButton15.BorderSizePixel = 0
                _TextButton15.Size = _new2(0, 300, 0, 28)
                _TextButton15.AutoButtonColor = false
                _TextButton15.Font = Enum.Font.GothamSemibold
                _TextButton15.Text = p204
                _TextButton15.TextColor3 = _fromRGB(255, 255, 255)
                _TextButton15.TextSize = 14
                _UICorner21.CornerRadius = _new(0, 6)
                _UICorner21.Name = 'OptionCorner'
                _UICorner21.Parent = _TextButton15

                _TextButton15.MouseButton1Click:Connect(function()
                    _TextBox2.PlaceholderText = p204
                    _TextBox2.Text = ''
                    library.flags[p172].State = p204

                    task.spawn(u192)
                    u175(p204)
                end)
            end
            library.flags[p172].RemoveOption = function(_, p207)
                _TextButton14:WaitForChild(p207):Destroy()
            end

            library.flags[p172]:SetOptions(p173)
        end,
        Textbox = function(_, p208, p209, p210)
            local u211 = p210 or u21
            local _TextButton16 = _new3('TextButton')
            local _UICorner22 = _new3('UICorner')
            local _TextBox3 = _new3('TextBox')
            local _UICorner23 = _new3('UICorner')

            _TextButton16.Name = 'SliderModule'
            _TextButton16.Parent = _ScrollingFrame2
            _TextButton16.BackgroundColor3 = _fromRGB(52, 62, 72)
            _TextButton16.BackgroundTransparency = 0.75
            _TextButton16.BorderSizePixel = 0
            _TextButton16.Position = _new2(0, 0, -0.140425533, 0)
            _TextButton16.Size = _new2(0, 312, 0, 28)
            _TextButton16.AutoButtonColor = false
            _TextButton16.Font = Enum.Font.GothamSemibold
            _TextButton16.Text = '  ' .. p208
            _TextButton16.TextColor3 = _fromRGB(255, 255, 255)
            _TextButton16.TextSize = 14
            _TextButton16.TextXAlignment = Enum.TextXAlignment.Left
            _UICorner22.CornerRadius = _new(0, 6)
            _UICorner22.Name = 'BoxButtonCorner'
            _UICorner22.Parent = _TextButton16
            _TextBox3.Name = 'Box'
            _TextBox3.Parent = _TextButton16
            _TextBox3.BackgroundColor3 = _fromRGB(58, 69, 80)
            _TextBox3.BackgroundTransparency = 0.75
            _TextBox3.BorderSizePixel = 0
            _TextBox3.Position = _new2(0.774615362, 0, 0.178571433, 0)
            _TextBox3.Size = _new2(0, 65, 0, 18)
            _TextBox3.Font = Enum.Font.Gotham
            _TextBox3.Text = ''
            _TextBox3.PlaceholderText = p209
            _TextBox3.TextColor3 = _fromRGB(255, 255, 255)
            _TextBox3.TextSize = 12
            _UICorner23.CornerRadius = _new(0, 4)
            _UICorner23.Name = 'BoxCorner'
            _UICorner23.Parent = _TextBox3

            _TextBox3.FocusLost:Connect(function(p216)
                if p216 then
                    u211(_TextBox3.Text)

                    if getgenv().ClearTextBoxText then
                        wait(0.1)

                        _TextBox3.Text = ''
                    end
                end
            end)
        end,
    }
end

local v220 = {
    __newindex = function(p217, p218, p219)
        if p218 == 'Name' then
            _TextLabel.Text = '   ' .. p219

            return true
        end

        rawset(p217, p218, p219)
    end,
}

setmetatable(getgenv().library, v220)

local v221 = library:CreateTab('\u{516c}\u{544a}')

v221:Button('\u{6e38}\u{620f}\u{4f5c}\u{8005}\u{540d}\u{5b57}linnbnnb', function() end)
v221:Button('\u{4f5c}\u{8005}QQ:3203808510', function() end)
v221:Button('\u{4e09}\u{7fa4}:794293280', function() end)
v221:Button('\u{5df2}\u{7ecf}\u{65e0}\u{654c}\u{4e86}', function() end)

local v222 = library:CreateTab('\u{901a}\u{7528}')

v222:Button('\u{6797}\u{98de}\u{884c}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/e6e0fc8b93744b698270183d79955980/files/7ed8f928259748d3b9ee223176f5287a/raw'))()
end)
v222:Button('\u{4f20}\u{9001}\u{5230}\u{73a9}\u{5bb6}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnbnnb/b4e94e85f0384b8d9dc49f34036bf8d8/files/b0529be4eb244eb487d7fd317ffb3070/raw'))()
end)
v222:Button('\u{98de}\u{8f66}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/GGDcLKsg'))()
end)
v222:Button('\u{81ea}\u{5b9a}\u{4e49}\u{653b}\u{51fb}\u{8303}\u{56f4}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnbnnb/54c3a46af8274888b644e0f4b27ba0e1/files/f466a33f6a804074b29e04fb28c06c80/raw'))()
end)
v222:Button('\u{81ea}\u{7784}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/0f499932b49d424e81744e7041935989/files/202fd4e033d844bf995c548014288b5e/raw'))()
end)
v222:Button('\u{6797}\u{98de}\u{5929}\u{5927}\u{8098}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/c42a54d80900464da9aa566d5b94c72b/files/6c44015ab1fc41c9937de8146bf4b276/raw'))()
end)
v222:Button('\u{82f1}\u{6587}\u{8098}\u{4eba}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe/main/obf_5wpM7bBcOPspmX7lQ3m75SrYNWqxZ858ai3tJdEAId6jSI05IOUB224FQ0VSAswH.lua.txt', true))()
end)
v222:Button('\u{8f93}\u{540d}\u{5b57}\u{9501}\u{73a9}\u{5bb6}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/KCrLyTz2'))()
end)
v222:Button('\u{5e05}\u{98de}\u{6240}\u{6709}\u{4eba}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/0JjNXtgN'))()
end)
v222:Button('\u{70b9}\u{51fb}\u{4f20}\u{9001}\u{5de5}\u{5177}', function()
    mouse = game.Players.LocalPlayer:GetMouse()
    tool = Instance.new('Tool')
    tool.RequiresHandle = false
    tool.Name = '\u{70b9}\u{51fb}\u{4f20}\u{9001}'

    tool.Activated:connect(function()
        local v223 = mouse.Hit + Vector3.new(0, 2.5, 0)
        local v224 = CFrame.new(v223.X, v223.Y, v223.Z)

        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v224
    end)

    tool.Parent = game.Players.LocalPlayer.Backpack
end)
v222:Button('\u{8e0f}\u{7a7a}\u{884c}\u{8d70}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/Float'))()
end)
v222:Button('\u{6307}\u{4ee4}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source', true))()
end)
v222:Button('\u{666e}\u{901a}\u{653b}\u{51fb}\u{8303}\u{56f4}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/jiNwDbCN'))()
end)
v222:Button('\u{4e2d}\u{7b49}\u{653b}\u{51fb}\u{8303}\u{56f4}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/x13bwrFb'))()
end)
v222:Button('\u{5168}\u{56fe}\u{653b}\u{51fb}\u{8303}\u{56f4}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/KKY9EpZU'))()
end)
v222:Button('\u{7ec8}\u{7ea7}\u{653b}\u{51fb}\u{8303}\u{56f4}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/CAQ9x4A7'))()
end)
v222:Button('\u{5173}\u{95ed}\u{653b}\u{51fb}\u{8303}\u{56f4}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnbnnb/53cbedadc6454bd8881f6d4d0a2bd003/files/4dcf79796dec4a1e9fd8443b3c2b2d89/raw'))()
end)
v222:Button('\u{65e0}\u{9650}\u{8df3}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/V5PQy3y0', true))()
end)
v222:Button('\u{66ff}\u{8eab}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/SkrillexMe/SkrillexLoader/main/SkrillexLoadMain'))()
end)
v222:Button('\u{5149}\u{5f71}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/Bkf0BJb3'))()
end)
v222:Button('\u{7535}\u{8111}\u{952e}\u{76d8}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt', true))()
end)
v222:Button('\u{4eba}\u{7269}\u{900f}\u{89c6}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Lucasfin000/SpaceHub/main/UESP'))()
end)
v222:Button('\u{9f20}\u{6807}\u{811a}\u{672c}', function()
    loadstring(game:HttpGet('https://pastefy.ga/V75mqzaz/raw', true))()
end)
v222:Button('\u{73a9}\u{5bb6}\u{52a8}\u{4f5c}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/Zj4NnKs6'))()
end)
v222:Button('\u{7acb}\u{5373}\u{6b7b}\u{4ea1}', function()
    game.Players.LocalPlayer.Character.Humanoid.Health = 0
end)

local v225 = library:CreateTab('\u{529b}\u{91cf}\u{4f20}\u{5947}')

v225:Button('\u{6797}\u{529b}\u{91cf}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/e79db6ce51c74b039465188b05a11f96/files/d0fbd120ad5f4422bde0310dc84712bd/raw'))()
end)
v225:Button('\u{6797} UI\u{5173}\u{4e0d}\u{6389} \u{5efa}\u{8bae}\u{522b}\u{7528}', function()
    loadstring(game:HttpGet('https://ayangwp.cn/api/v3/file/get/9937/linnblinnbnb?sign=rIarqFej1tTQ5CsSntsdQBM0uloTZW7HDT34zvSeTuM%3D%3A0'))()
end)
v225:Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)
v225:Button('\u{676f}\u{811a}\u{672c}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/zuohongjian/bjb/main/llcq'))()
end)
v225:Button('\u{653b}\u{51fb}\u{8303}\u{56f4}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/KKY9EpZU'))()
end)

local _doors = library:CreateTab('doors')

_doors:Button('\u{6797}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/linnblin/lin/main/lindoors'))()
end)
_doors:Button('\u{6700}\u{5f3a}\u{811a}\u{672c}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/65TwT8ja'))()
end)
_doors:Button('\u{523a}\u{5ba2}', function()
    CK_DOORS = '\u{4f5c}\u{8005}_\u{795e}\u{7f5a}'
    SheFa = '\u{523a}\u{5ba2}\u{7fa4}637340150'

    loadstring(game:HttpGet('https://raw.github.com/WDQi/00SFPro00/main/MS.txt'))()
end)
_doors:Button('nb\u{95e8}', function()
    loadstring(game:HttpGet('https://ayangwp.cn/api/v3/file/get/9076/%E7%A9%B6%E6%9E%81%E7%89%9B%E9%80%BC%E7%9A%84%E9%97%A8.txt?sign=5_VdvW6oAfmir_4PeFT6PTZynRTOo61RQTZmsgA_GD0%3D%3A0'))()
end)
_doors:Button('\u{4e91}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/XiaoYunCN/EntitySpawner/main/doors(orionlib).lua'))()
end)
_doors:Button('\u{9648}', function()
    loadstring('loadstring(game:HttpGet("https://pastebin.com/raw/b0c0DxqU"))()')()
end)
_doors:Button('\u{5341}\u{5b57}\u{67b6}', function()
    loadstring('loadstring(game:HttpGet("https://pastebin.com/raw/aKndLfbz"))()')()
end)
_doors:Button('\u{5341}\u{5b57}\u{67b6}2', function()
    loadstring('loadstring(game:HttpGet("https://pastebin.com/raw/S1m61ac8"))()')()
end)
_doors:Button('\u{5237}\u{602a} \u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/cbhlyy/lyycbh/main/shuaguai'))()
end)
_doors:Button('\u{7cbe}\u{795e}\u{5931}\u{5e38}\u{6a21}\u{5f0f}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/thefigureblack/doors/main/insanemodev5.lua', true))()
end)
_doors:Button('\u{9759}\u{6b62}\u{6a21}\u{5f0f}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Check6969/Utilities/main/Mod/forbidden_mode.lua'))()
end)
_doors:Button('\u{786c}\u{6838}\u{6a21}\u{5f0f}', function()
    loadstring(game:HttpGet('https://glot.io/snippets/gp5pu59o7f/raw'))()
end)

local __2 = library:CreateTab('\u{4f10}\u{6728}\u{5927}\u{4ea8}2')

__2:Button('\u{6797}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/linnblin/lin/main/linfm'))()
end)
__2:Button('\u{7529}\u{4eba}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/c42a54d80900464da9aa566d5b94c72b/files/6c44015ab1fc41c9937de8146bf4b276/raw'))()
end)
__2:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/frencaliber/LuaWareLoader.lw/main/luawareloader.wtf', true))()
end)
__2:Button('\u{82f1}\u{6587}2 \u{5f88}\u{5f3a}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/darkxwin/darkxsourcethinkyoutousedarkx/main/darkx'))()
end)

local _bf = library:CreateTab('bf')

_bf:Button('\u{6797}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/linnblin/lin/main/linbf'))()
end)
_bf:Button('\u{4e91}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/XiaoYunCN/Xiao-Yun-UWU/main/%E6%B5%B7%E8%B4%BC%E7%8E%8Bbf.lua', true))()
end)
_bf:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://gist.githubusercontent.com/lxnnydev/1325a6ec942d0bb837bafe0ee25fcc5c/raw/c9ab9f038142427ba1739f099e78bb0b0588fa40/bf_script.lua'))()
end)
_bf:Button('\u{82f1}\u{6587}2', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/xDepressionx/Free-Script/main/AllScript.lua'))()
end)
_bf:Button('\u{82f1}\u{6587}3', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/xQuartyx/DonateMe/main/OldBf'))()
end)
library:CreateTab('\u{5fcd}\u{8005}\u{4f20}\u{5947}'):Button('\u{6797}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/1nRsCRJD'))()
end)

local v229 = library:CreateTab('\u{6781}\u{901f}\u{4f20}\u{5947}')

v229:Button('\u{81ea}\u{52a8}\u{5361}\u{5ba0}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/uR6azdQQ'))()
end)
v229:Button('\u{81ea}\u{52a8}\u{91cd}\u{751f}\u{548c}\u{5237}\u{7b49}\u{7ea7}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/AyeCYbT6'))()
end)
v229:Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)

local v230 = library:CreateTab('\u{706b}\u{7bad}\u{53d1}\u{5c04}')

v230:Button('\u{53d1}\u{5c04}\u{53f0}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-123.15931701660156, 2.7371432781219482, 3.491959810256958)
end)
v230:Button('\u{767d}\u{4e91}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-76.13252258300781, 170.55825805664063, -60.4516716003418)
end)
v230:Button('\u{6d6e}\u{6f02}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-66.51714324951172, 720.4866333007813, -5.391753196716309)
end)
v230:Button('\u{536b}\u{661f}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-34.2462043762207, 1429.4990234375, 1.3739361763000488)
end)
v230:Button('\u{871c}\u{8702}\u{8ff7}\u{5bab}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(6.5361199378967285, 3131.249267578125, -29.759048461914063)
end)
v230:Button('\u{6708}\u{7403}\u{4eba}\u{6551}\u{63f4}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-7.212917804718018, 5016.341796875, -19.815933227539063)
end)
v230:Button('\u{6697}\u{7269}\u{8d28}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(68.43186950683594, 6851.94091796875, 7.890637397766113)
end)
v230:Button('\u{592a}\u{7a7a}\u{5ca9}\u{77f3}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(49.92888641357422, 8942.955078125, 8.674375534057617)
end)
v230:Button('\u{96f6}\u{53f7}\u{706b}\u{661f}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(54.44503402709961, 11270.0927734375, -1.273137092590332)
end)
v230:Button('\u{592a}\u{7a7a}\u{6c34}\u{6676}\u{5c0f}\u{884c}\u{661f}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-11.579089164733887, 15295.6318359375, -27.54974365234375)
end)
v230:Button('\u{6708}\u{7403}\u{6d46}\u{679c}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-14.601255416870117, 18410.9609375, 0.9418511986732483)
end)
v230:Button('\u{94fa}\u{8def}\u{77f3}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-3.272758960723877, 22539.494140625, 63.283935546875)
end)
v230:Button('\u{6d41}\u{661f}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-45.515689849853516, 27961.560546875, -7.358333110809326)
end)
v230:Button('\u{5347}\u{7ea7}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2.7595248222351074, 33959.98828125, 53.93095397949219)
end)

local v231 = library:CreateTab('\u{4fc4}\u{4ea5}\u{4fc4}\u{5dde}')

v231:Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)
v231:Button('\u{9ca8}', function()
    loadstring(game:HttpGet('https://scripts.visurus.dev/ohio/source'))()
end)
v231:Button('\u{82f1}\u{6587}1', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/rxn-xyz/Ohio./main/Ohio.lua', true))()
end)
v231:Button('\u{82f1}\u{6587}2', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/hkvHeHed', true))()
end)

local v232 = library:CreateTab('\u{5200}\u{5203}\u{7403}')

v232:Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnbnnb/3eb3495bce224d5f8ca9e1ec1dfe07ad/files/f565c1d0defa4808bb54cb652b10d146/raw'))()
end)
v232:Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)
v232:Button('\u{82f1}\u{6587}1', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/BladeBall/main/redz9999'))()
end)
v232:Button('\u{82f1}\u{6587}2', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/3345-c-a-t-s-u-s/-beta-/main/AutoParry.lua'))()
end)

local v233 = library:CreateTab('\u{9ca8}\u{53e3}\u{6c42}\u{751f}')

v233:Button('\u{82f1}\u{6587}1', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/JerrymiahPM/SharkRipper/main/main.lua'))('https://t.me/arceusxscripts')
end)
v233:Button('\u{82f1}\u{6587}2', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/YYVLbzVg', true))()
end)
v233:Button('\u{82f1}\u{6587}3', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Sw1ndlerScripts/RobloxScripts/main/Misc%20Scripts/sharkbite2.lua', true))()
end)
library:CreateTab('\u{6c7d}\u{8f66}\u{7ecf}\u{9500}\u{5546}'):Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/ffa0229d542743428d6d43ab656a7d56/files/bf3d0a4a5a2d4a4abb4b6ba8b2c0de47/raw'))()
end)

local v234 = library:CreateTab('\u{6218}\u{4e89}\u{5927}\u{4ea8}')

v234:Button('\u{81ea}\u{7784}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/0f499932b49d424e81744e7041935989/files/202fd4e033d844bf995c548014288b5e/raw'))()
end)
v234:Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)
v234:Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/4bf264472d4940dca545a06fd486217d/files/379c99286ca644d5a790ab15ce7f60f9/raw'))()
end)

local v235 = library:CreateTab('\u{6218}\u{6597}\u{52c7}\u{58eb}')

v235:Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/3533bb4ab48e43658d3beeaefb401656/files/4af6f6fa659143c397bd67704fec2411/raw'))()
end)
v235:Button('\u{81ea}\u{7784}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/0f499932b49d424e81744e7041935989/files/202fd4e033d844bf995c548014288b5e/raw'))()
end)
v235:Button('\u{65e0}\u{9650}\u{4f53}\u{529b}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/de4e124b1f144c97a4cd931c7a87047b/files/c717c378499c451981708360e0b3978c/raw'))()
end)
library:CreateTab('\u{9020}\u{8239}\u{5bfb}\u{5b9d}'):Button('\u{81ea}\u{52a8}\u{5237}\u{91d1}\u{6761}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/Lyy77rnr', true))()
end)
library:CreateTab('\u{8fdb}\u{51fb}\u{7684}\u{50f5}\u{5c38}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Darkrai-X/main/Games/Zombie%20Attack', true))()
end)

local v236 = library:CreateTab('\u{5175}\u{5de5}\u{5382}')

v236:Button('\u{81ea}\u{7784}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/0f499932b49d424e81744e7041935989/files/202fd4e033d844bf995c548014288b5e/raw'))()
end)
v236:Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)
library:CreateTab('\u{6a21}\u{4eff}\u{8005}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/ttjy9808/THEMIMICNEWMOBILEUINOTBETA/main/README.md'))()
end)

local v237 = library:CreateTab('\u{52a8}\u{611f}\u{661f}\u{671f}\u{4e94}')

v237:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/ShowerHead-FluxTeam/scripts/main/funky-friday-autoplay'))()
end)
v237:Button('\u{82f1}\u{6587}2', function()
    loadstring(game:HttpGet('https://scriptblox.com/raw/XMAS-Event-or-Funky-Friday-Auto-Player-Mobile-6721'))()
end)
v237:Button('\u{82f1}\u{6587}3', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/wally-rblx/funky-friday-autoplay/main/main.lua', true))()
end)
library:CreateTab('\u{638c}\u{6346}\u{6218}\u{6597}'):Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/127871ae7f864d0eaf7869aa23608575/files/b67cad4af8764dae871533090619dc71/raw'))()
end)
library:CreateTab('\u{8702}\u{7fa4}'):Button('\u{5317}\u{7ea6}', function()
    loadstring(game:HttpGet('https://rahttps://rahttps://raw.githubusercontent.com/USA868/USA--/main/.github/%E5%B7%A5%E4%BD%9C%E6%B5%81%E7%A8%8B/1%E6%9D%96%E4%BA%BA%E4%BD%BF%E7%94%A8?token=GHSAT0AAAAAACB6LLQWA5JNQNNWTP47AOWSZCLYRTQ'))()
end)
library:CreateTab('\u{5f69}\u{8679}\u{597d}\u{53cb}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/JNHHGaming/Rainbow-Friends/main/Rainbow%20Friends'))()
end)
library:CreateTab('\u{56fd}\u{738b}\u{9057}\u{4ea7}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Strikehubv2z/StormSKz/main/All_in_one'))()
end)

local v238 = library:CreateTab('\u{63b0}\u{624b}\u{8155}')

v238:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/KrzysztofHub/script/main/loader.lua'))()
end)
v238:Button('\u{82f1}\u{6587}2', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/zicus-scripts/SkullHub/main/Loader.lua'))()
end)
library:CreateTab('\u{5e78}\u{8fd0}\u{65b9}\u{5757}\u{6218}\u{4e89}'):Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)

local v239 = library:CreateTab('\u{76d1}\u{72f1}\u{4eba}\u{751f}')

v239:Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)
v239:Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/2b8f5e144b7d4fa79c90e53e17c197f4/files/3ba9adbb261447989c3e6abfcc9a803d/raw'))()
end)

local v240 = library:CreateTab('\u{8d8a}\u{72f1}')

v240:Button('\u{81ea}\u{7784}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/0f499932b49d424e81744e7041935989/files/202fd4e033d844bf995c548014288b5e/raw'))()
end)
v240:Button('\u{81ea}\u{52a8}\u{62a2}\u{52ab}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Pxsta72/ProjectAuto/main/free'))()
end)

local v241 = library:CreateTab('\u{6700}\u{5f3a}\u{6218}\u{573a}')

v241:Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnbnnb/fb1b6ca53d41467c966245845d93d200/files/9db92b0812704d65a433f71bfb3d2c86/raw'))()
end)
v241:Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)
v241:Button('\u{81ea}\u{7784}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/0f499932b49d424e81744e7041935989/files/202fd4e033d844bf995c548014288b5e/raw'))()
end)

local _Scp = library:CreateTab('Scp\u{89d2}\u{8272}\u{626e}\u{6f14}')

_Scp:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://scriptblox.com/raw/SCP:-Roleplay-SCCP-FREE-9159'))()
end)
_Scp:Button('2', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Nicuse/RobloxScripts/main/SCPRoleplay.lua', true))()
end)
_Scp:Button('3', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/exehubrblx/SCP-Roleplay/main/script', true))()
end)
library:CreateTab('\u{7834}\u{574f}\u{8005}\u{8c1c}\u{56e2}'):Button('\u{6797}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/yiJKDnNG'))()
end)
library:CreateTab('\u{80cc}\u{4e0a}\u{53ea}\u{56e0}\u{5251}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/KidichiHB/Kidachi/main/Scripts/SwordWarrior', true))()
end)
library:CreateTab('\u{6cd5}\u{5b9d}\u{6a21}\u{62df}\u{5668}'):Button('\u{4e0d}\u{77e5}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/zhanghuihuihuil/Script/main/%E6%B3%95%E5%AE%9D%E6%A8%A1%E6%8B%9F%E5%99%A8%E6%B1%89%E5%8C%96'))()
end)
library:CreateTab('\u{6700}\u{5f3a}\u{62f3}\u{51fb}\u{6a21}\u{62df}\u{5668}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Solx69/Shit-Boy-Hub-Main/main/Master.lua'))()
end)

local v243 = library:CreateTab('\u{9003}\u{51fa}\u{5efa}\u{7b51}')

v243:Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)
v243:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/rblxscriptsnet/unfair/main/rblxhub.lua', true))()
end)
library:CreateTab('\u{6740}\u{624b}VS\u{8b66}\u{957f}'):Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)

local v244 = library:CreateTab('\u{4e00}\u{8def}\u{5411}\u{897f}')

v244:Button('\u{6797}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/1Ry6pR1V'))()
end)
v244:Button('\u{5251}\u{5ba2}', function()
    jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
    jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
    jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
end)
library:CreateTab('\u{57fa}\u{672c}\u{662f}\u{6df7}\u{97f3}FNF'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/MariyaFurmanova/Library/main/BasicallyFNF', true))()
end)
library:CreateTab('\u{80fd}\u{529b}\u{6218}\u{4e89}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/castycheat/abilitywars/main/Protected%20(29).lua'))()
end)

local v245 = library:CreateTab('\u{6b7b}\u{4ea1}\u{7403}')

v245:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/FFJ1/Roblox-Exploits/main/scripts/DeathBall.lua'))()
end)
v245:Button('\u{82f1}\u{6587}2', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/Ball1/main/Death'))()
end)
library:CreateTab('\u{8d77}\u{5e8a}\u{6218}\u{4e89}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/7GrandDadPGN/VapeV4ForRoblox/main/NewMainScript.lua', true))()
end)

local v246 = library:CreateTab('\u{611f}\u{67d3}\u{6027}\u{5fae}\u{7b11}')

v246:Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/d3c447259c834d958093231aad2b16ca/files/b3e1c91abdcc471fb7358523abb49855/raw'))()
end)
v246:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://pastebin.com/TqgbdDjF'))()
end)

local _Therake = library:CreateTab('The rake')

_Therake:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/ScriptsLynX/LynX/main/KeySystem/Loader.lua'))()
end)
_Therake:Button('\u{82f1}\u{6587}2', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/RealZzHub/MainV2/main/Main.lua'))()
end)
library:CreateTab('\u{50f5}\u{5c38}\u{8d77}\u{4e49}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/0N1y7RyM'))()
end)
library:CreateTab('\u{65d7}\u{5e1c}\u{6218}\u{4e89}'):Button('\u{65e0}\u{9650}\u{5f39}\u{836f}', function()
    loadstring(game:HttpGet('https://www.textbin.online/paste.php?raw&id=214', true))()
end)
library:CreateTab('\u{5728}\u{62ab}\u{8428}\u{5e97}\u{5de5}\u{4f5c}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/incognitototo/sda/main/dwa.lua', true))()
end)

local v248 = library:CreateTab('\u{5730}\u{72f1}\u{5854}')

v248:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/BbVHjH56'))()
end)
v248:Button('\u{82f1}\u{6587}2', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/TrixAde/Proxima-Hub/main/Main.lua'))()
end)
library:CreateTab('\u{52a8}\u{6f2b}\u{7403}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://scriptblox.com/raw/UPD-Anime-Ball-Anim3-ba11-8757'))()
end)

local _x = library:CreateTab('\u{5ba0}\u{7269}\u{6a21}\u{62df}\u{5668}x')

_x:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/NukeVsCity/TheALLHACKLoader/main/NukeLoader'))()
end)
_x:Button('\u{82f1}\u{6587}2', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/RunDTM/ZeeroxHub/main/Loader.lua'))()
end)

local v250 = library:CreateTab('\u{6cb3}\u{5317}\u{5510}\u{53bf}')

v250:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Sw1ndlerScripts/RobloxScripts/main/Tang%20Country.lua'))()
end)
v250:Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/57f414bf27cf48838a402c739e1ff158/files/0b7a820561854d40a7eaca0cac7baddb/raw'))()
end)
library:CreateTab('\u{602a}\u{517d}\u{5b87}\u{5b99}'):Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/46dc84a51c89448189239906d82381fb/files/b02cb4357a8147c289fc8705b188a42d/raw'))()
end)
library:CreateTab('\u{6c7d}\u{8f66}\u{7834}\u{574f}\u{6a21}\u{62df}\u{5668}'):Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/1f32d6cf7a6445049ea01b498ccf273f/files/d7d19c846e2447f6bf78f09274e3dd67/raw'))()
end)
library:CreateTab('\u{5403}\u{4eba}\u{7684}\u{706b}\u{8f66}\u{7231}\u{5fb7}\u{534e}'):Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/c62b582018264b86a242675ca4879aec/files/e5b1b7c23daf452fa52400105045957e/raw'))()
end)
library:CreateTab('Nextbot \u{5341}\u{5b57}\u{67b6}\u{6d4b}\u{8bd5}'):Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/0ad9342b0686442f93d1e16bcdb9c433/files/7901cbe4d8af4d00a9110ddc03514b05/raw'))()
end)
library:CreateTab('\u{9a7e}\u{9a76}\u{5e1d}\u{56fd}'):Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Marco8642/science/main/drivingempire', true))()
end)

local _SolsRNG = library:CreateTab("Sol's RNG")

_SolsRNG:Button('\u{82f1}\u{6587}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/upd/main/rng'))()
end)
_SolsRNG:Button('\u{82f1}\u{6587}2', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Looser3itx/Hmmmmmmmmmmmmmmmmmmmmmmmmmmmm/main/loader.lua'))()
end)
_SolsRNG:Button('\u{82f1}\u{6587}3', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI'))()
end)
library:CreateTab('\u{7cbe}\u{7ec3}\u{5382}\u{6d1e}\u{7a74}'):Button('\u{6797}', function()
    loadstring(game:HttpGet('https://paste.gg/p/linnblin/9ce2885a0fe84201939d40dd95de3f57/files/663b295f2b4e49e6ba5567c0680649d4/raw'))()
end)

local v252 = library:CreateTab('\u{5185}\u{810f}\u{4e0e}\u{9ed1}\u{706b}\u{836f}')

v252:Button('\u{660e}\u{6708}\u{6e05}\u{98ce}', function()
    loadstring('loadstring(game:HttpGet(("https://freenote.biz/raw/muznherhru"),true))()\n')()
end)
v252:Button('\u{4e0d}\u{77e5}\u{9053}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/sxcsr114514/sxcsr1145141/main/sxcsr134848488.lua', true))()
end)

local v253 = library:CreateTab('')

v253:Button('', function() end)
v253:Button('', function() end)

local v254 = library:CreateTab('')

v254:Button('', function() end)
v254:Button('', function() end)

local v255 = library:CreateTab('')

v255:Button('', function() end)
v255:Button('', function() end)

local v256 = library:CreateTab('')

v256:Button('', function() end)
v256:Button('', function() end)

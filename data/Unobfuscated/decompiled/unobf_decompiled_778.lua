
local _TweenService = game:GetService('TweenService')
local _LocalPlayer = game.Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer:WaitForChild('PlayerGui'))

_ScreenGui.IgnoreGuiInset = true

local _BlurEffect = Instance.new('BlurEffect', game.Lighting)

_BlurEffect.Size = 0

local v5 = _TweenService

_TweenService.Create(v5, _BlurEffect, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {Size = 20}):Play()

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 500, 0, 140)
_Frame.Position = UDim2.new(0.5, -250, -0.2, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame.BorderSizePixel = 2
_Frame.BorderColor3 = Color3.fromRGB(255, 50, 50)
_Frame.BackgroundTransparency = 0.1
_Frame.ClipsDescendants = true
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.ZIndex = 2
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 25)

local _ImageLabel = Instance.new('ImageLabel', _Frame)

_ImageLabel.Size = UDim2.new(1, 40, 1, 40)
_ImageLabel.Position = UDim2.new(0, -20, 0, -20)
_ImageLabel.Image = 'rbxassetid://1316045217'
_ImageLabel.ImageTransparency = 0.5
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.ZIndex = 1

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0.3, 0)
_TextLabel.Text = 'Just Vascal V1'
_TextLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
_TextLabel.TextScaled = true
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.BackgroundTransparency = 1
_TextLabel.ZIndex = 3

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Size = UDim2.new(1, -20, 0.45, 0)
_TextLabel2.Position = UDim2.new(0, 10, 0.3, 0)
_TextLabel2.Text = '@MATSHOODSTAR ON TIKTOK FOR MORE UPDATES JOIN DC!'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextScaled = true
_TextLabel2.Font = Enum.Font.GothamMedium
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.ZIndex = 3

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0.6, 0, 0.25, 0)
_TextButton.Position = UDim2.new(0.2, 0, 0.75, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
_TextButton.Text = 'Dismiss'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
_TextButton.Font = Enum.Font.GothamBold
_TextButton.ZIndex = 3
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 20)

local v11 = _TweenService

_TweenService.Create(v11, _Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    Position = UDim2.new(0.5, 0, 0.35, 0),
}):Play()

local _Sound = Instance.new('Sound', game.SoundService)

_Sound.SoundId = 'rbxassetid://9045766377'
_Sound.Volume = 15
_Sound.Looped = false

local v13 = _Sound

_Sound.Play(v13)

local function u34()
    _TweenService:Create(_BlurEffect, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {Size = 0}):Play()

    local v14 = _TweenService:Create(_Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Position = UDim2.new(0.5, 0, -0.2, 0),
    })

    v14:Play()
    v14.Completed:Wait()
    _Sound:Destroy()
    _ScreenGui:Destroy()
    _BlurEffect:Destroy()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/potatoszki/Wapy-fawkes/refs/heads/main/Wapy-gwapo'))()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Kinlei/Dynissimo/main/Scripts/AkaliNotif.lua'))().Notify({
        Description = 'if someone uses an anti lock on you off the target aim use the camlock',
        Title = 'The resolver only works on camlock',
        Duration = 10,
    })

    mouse = game.Players.LocalPlayer:GetMouse()

    loadstring(game:HttpGet('https://pastebin.com/raw/BqSk0vcg'))()

    local _ = game:GetService('Players').LocalPlayer
    local _UserInputService = game:GetService('UserInputService')
    local _ScreenGui2 = Instance.new('ScreenGui')
    local _Frame2 = Instance.new('Frame')
    local _UICorner = Instance.new('UICorner')
    local _Frame3 = Instance.new('Frame')
    local _UICorner2 = Instance.new('UICorner')
    local _TextButton2 = Instance.new('TextButton')

    _ScreenGui2.Parent = game.CoreGui
    _Frame2.Parent = _ScreenGui2
    _Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame2.Size = UDim2.new(0, 150, 0, 50)
    _Frame2.Position = UDim2.new(0.4, 0, 0.3, 0)
    _Frame2.Active = true
    _Frame2.Draggable = true
    _UICorner.Parent = _Frame2
    _Frame3.Parent = _Frame2
    _Frame3.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    _Frame3.Size = UDim2.new(0.9, 0, 0.8, 0)
    _Frame3.Position = UDim2.new(0.05, 0, 0.1, 0)
    _UICorner2.Parent = _Frame3
    _TextButton2.Parent = _Frame3
    _TextButton2.BackgroundTransparency = 1
    _TextButton2.Size = UDim2.new(1, 0, 1, 0)
    _TextButton2.Font = Enum.Font.SourceSansBold
    _TextButton2.Text = 'Auto buy all'
    _TextButton2.TextColor3 = Color3.fromRGB(255, 69, 0)
    _TextButton2.TextScaled = true

    local u22 = nil
    local u23 = nil
    local u24 = nil
    local u25 = nil

    local function u28(p26)
        local v27 = p26.Position - u24

        _Frame2.Position = UDim2.new(u25.X.Scale, u25.X.Offset + v27.X, u25.Y.Scale, u25.Y.Offset + v27.Y)
    end

    _Frame2.InputBegan:Connect(function(p29)
        if p29.UserInputType == Enum.UserInputType.MouseButton1 then
            u22 = true
            u24 = p29.Position
            u25 = _Frame2.Position

            p29.Changed:Connect(function()
                if p29.UserInputState == Enum.UserInputState.End then
                    u22 = false
                end
            end)
        end
    end)
    _Frame2.InputChanged:Connect(function(p30)
        if p30.UserInputType == Enum.UserInputType.MouseMovement then
            u23 = p30
        end
    end)
    _UserInputService.InputChanged:Connect(function(p31)
        if p31 == u23 and u22 then
            u28(p31)
        end
    end)

    local u32 = false
    local u33 = nil

    _TextButton2.MouseButton1Click:Connect(function()
        u32 = not u32
        _TextButton2.Text = u32 and 'Auto buy all ON' or 'Auto buy all OFF'

        if u32 then
            u33 = task.spawn(function()
                while u32 do
                    fireclickdetector(workspace.MAP.Pads['[Medium Armor]'].ClickDetector)
                    fireclickdetector(workspace.MAP.Pads['[Pizza]'].ClickDetector)
                    fireclickdetector(workspace.MAP.Pads['[USP]'].ClickDetector)
                    fireclickdetector(workspace.MAP.Pads['[Tactical Shotgun]'].ClickDetector)
                    wait(0.5)
                end
            end)
        elseif u33 then
            task.cancel(u33)
        end
    end)
end

task.spawn(function()
    wait(10)
    u34()
end)

local _Players = game:GetService('Players')

game:GetService('StarterGui')

local _ = _Players.LocalPlayer
local u36 = 'nicename719'
local _ScreenGui3 = Instance.new('ScreenGui')
local _Frame4 = Instance.new('Frame')
local _TextLabel3 = Instance.new('TextLabel')
local _TextLabel4 = Instance.new('TextLabel')

_ScreenGui3.Name = 'OwnerNotifier'
_ScreenGui3.Parent = game.CoreGui
_Frame4.Size = UDim2.new(0, 500, 0, 120)
_Frame4.Position = UDim2.new(0.5, 0, -0.2, 0)
_Frame4.AnchorPoint = Vector2.new(0.5, 0)
_Frame4.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame4.BorderSizePixel = 0
_Frame4.Visible = false
_Frame4.ZIndex = 10
_Frame4.Draggable = true
_Frame4.Parent = _ScreenGui3

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 40)
_UICorner3.Parent = _Frame4

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Parent = _Frame4
_UIStroke.Color = Color3.fromRGB(255, 0, 0)
_UIStroke.Thickness = 3
_TextLabel3.Size = UDim2.new(1, -20, 0.4, 0)
_TextLabel3.Position = UDim2.new(0.5, 0, 0.1, 0)
_TextLabel3.AnchorPoint = Vector2.new(0.5, 0)
_TextLabel3.Text = 'ALERT! THE OWNER OF THE SCRIPT JOIN THE GAME'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 0, 0)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.TextSize = 26
_TextLabel3.ZIndex = 11
_TextLabel3.Parent = _Frame4
_TextLabel4.Size = UDim2.new(1, -20, 0.4, 0)
_TextLabel4.Position = UDim2.new(0.5, 0, 0.5, 0)
_TextLabel4.AnchorPoint = Vector2.new(0.5, 0)
_TextLabel4.Text = 'Vascal is the owner of the script. Respect him.'
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Font = Enum.Font.Gotham
_TextLabel4.TextSize = 22
_TextLabel4.ZIndex = 11
_TextLabel4.Parent = _Frame4

local function u43()
    _Frame4.Visible = true

    _Frame4:TweenPosition(UDim2.new(0.5, 0, 0, 20), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.5, true)
end
local function u44()
    _Frame4:TweenPosition(UDim2.new(0.5, 0, -0.2, 0), Enum.EasingDirection.In, Enum.EasingStyle.Quint, 0.5, true)
    wait(0.5)

    _Frame4.Visible = false
end
local function u45()
    u43()
    wait(7)
    u44()
end
local function u47(p46)
    if p46.Name == u36 then
        u45()
    end
end

_Players.PlayerAdded:Connect(function(p48)
    u47(p48)
end)

local v49, v50, v51 = ipairs(_Players:GetPlayers())
local v52 = u47

while true do
    local v53

    v51, v53 = v49(v50, v51)

    if v51 == nil then
        break
    end

    v52(v53)
end

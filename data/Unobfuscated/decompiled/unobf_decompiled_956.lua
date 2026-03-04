
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/laagginq/ui-libraries/main/xaxas-notification/src.lua'))().new({
    NotificationLifetime = 10,
    NotificationPosition = 'Middle',
    TextFont = Enum.Font.Code,
    TextColor = Color3.fromRGB(255, 255, 255),
    TextSize = 30,
    TextStrokeTransparency = 0,
    TextStrokeColor = Color3.fromRGB(0, 0, 0),
})

v1:BuildNotificationUI()
v1:Notify('Key In Discord: discord.gg/WAgwume3kB | Invite Copied To Clipboard\nEnjoy - plottingit\n\nVERY Important Instructions in discord!!')
setclipboard('https://discord.gg/WAgwume3kB')

local _TweenService = game:GetService('TweenService')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 400, 0, 180)
_Frame.Position = UDim2.new(0.5, -200, 0.5, -90)
_Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame.BorderSizePixel = 0
_Frame.BackgroundTransparency = 0.15
_Frame.Parent = _ScreenGui

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Color = Color3.fromRGB(153, 204, 255)
_UIStroke.Thickness = 1.5
_UIStroke.Transparency = 1
_UIStroke.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Enter Key'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 24
_TextLabel.Font = Enum.Font.Roboto
_TextLabel.TextTransparency = 1
_TextLabel.ZIndex = 2
_TextLabel.Parent = _Frame

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0.8, 0, 0, 40)
_TextBox.Position = UDim2.new(0.1, 0, 0.5, -20)
_TextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextBox.BackgroundTransparency = 0.15
_TextBox.Text = ''
_TextBox.PlaceholderText = 'Enter key here...'
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.TextSize = 18
_TextBox.Font = Enum.Font.Roboto
_TextBox.TextTransparency = 1
_TextBox.ZIndex = 2
_TextBox.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0.5, 0, 0, 35)
_TextButton.Position = UDim2.new(0.25, 0, 0.8, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextButton.BackgroundTransparency = 0.15
_TextButton.Text = 'Submit'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 18
_TextButton.Font = Enum.Font.Roboto
_TextButton.TextTransparency = 1
_TextButton.ZIndex = 2
_TextButton.Parent = _Frame

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(0, 120, 0, 120)
_ImageLabel.Position = UDim2.new(0, -30, 1, -90)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://84227715422318'
_ImageLabel.ImageTransparency = 1
_ImageLabel.ScaleType = Enum.ScaleType.Fit
_ImageLabel.ZIndex = 2
_ImageLabel.Parent = _Frame

local function v10()
    _TweenService:Create(_Frame, TweenInfo.new(0.6), {BackgroundTransparency = 0.15}):Play()
    _TweenService:Create(_UIStroke, TweenInfo.new(0.6), {Transparency = 0}):Play()
    _TweenService:Create(_TextLabel, TweenInfo.new(0.6), {TextTransparency = 0}):Play()
    _TweenService:Create(_TextBox, TweenInfo.new(0.6), {
        BackgroundTransparency = 0.15,
        TextTransparency = 0,
    }):Play()
    _TweenService:Create(_TextButton, TweenInfo.new(0.6), {
        BackgroundTransparency = 0.15,
        TextTransparency = 0,
    }):Play()
    _TweenService:Create(_ImageLabel, TweenInfo.new(0.6), {ImageTransparency = 0}):Play()
end
local function u18(p11)
    local v12 = _TweenService:Create(_Frame, TweenInfo.new(0.6), {BackgroundTransparency = 1})
    local v13 = _TweenService:Create(_UIStroke, TweenInfo.new(0.6), {Transparency = 1})
    local v14 = _TweenService:Create(_TextLabel, TweenInfo.new(0.6), {TextTransparency = 1})
    local v15 = _TweenService:Create(_TextBox, TweenInfo.new(0.6), {
        BackgroundTransparency = 1,
        TextTransparency = 1,
    })
    local v16 = _TweenService:Create(_TextButton, TweenInfo.new(0.6), {
        BackgroundTransparency = 1,
        TextTransparency = 1,
    })
    local v17 = _TweenService:Create(_ImageLabel, TweenInfo.new(0.6), {ImageTransparency = 1})

    v12:Play()
    v13:Play()
    v14:Play()
    v15:Play()
    v16:Play()
    v17:Play()
    v12.Completed:Connect(function()
        if p11 then
            p11()
        end
    end)
end

v10()

local u19 = 'ABC456'

_TextButton.MouseButton1Click:Connect(function()
    if _TextBox.Text ~= u19 then
        _TextBox.Text = ''
        _TextBox.PlaceholderText = 'Invalid Key! Check Discord'
    else
        u18(function()
            _ScreenGui:Destroy()
            task.wait(1)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/lelo0002/pc/refs/heads/main/1'))()
        end)
    end
end)

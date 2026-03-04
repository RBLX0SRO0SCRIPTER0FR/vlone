
local _Players = game:GetService('Players')
local _TweenService = game:GetService('TweenService')
local u3 = {
    guiDuration = 3,
    mainText = 'Text',
    loadingText = 'Text Loading',
    loadedText = 'Text Loaded',
    creditsText = 'Credits To sh4k4r6o For Making The Loading Gui.',
    countdownTextEnabled = true,
    countdownTextDuration = 3,
    mainTextDuration = 1,
    loadingTextDuration = 1,
    loadedTextDuration = 1,
    creditsTextDuration = 1,
    font = Enum.Font.Arcade,
}
local _PlayerGui = _Players.LocalPlayer:WaitForChild('PlayerGui')
local _ScreenGui = Instance.new('ScreenGui', _PlayerGui)

_ScreenGui.Name = 'BlurGui'

local _BlurEffect = Instance.new('BlurEffect', game:GetService('Lighting'))

_BlurEffect.Name = 'BlurEffect'
_BlurEffect.Size = 0

local function v14(p7, p8, p9, p10, p11, p12)
    local _TextLabel = Instance.new('TextLabel', _ScreenGui)

    _TextLabel.Name = p7
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Position = p9
    _TextLabel.Size = p10
    _TextLabel.Font = u3.font
    _TextLabel.Text = p8
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextScaled = true
    _TextLabel.TextStrokeTransparency = 0.8
    _TextLabel.TextSize = p11
    _TextLabel.Visible = p12

    return _TextLabel
end

local _TextLabel2 = v14('TextLabel', u3.mainText, UDim2.new(0.5, -200, 0.5, -50), UDim2.new(0, 400, 0, 100), 40, true)
local _CreditsLabel = v14('CreditsLabel', u3.creditsText, UDim2.new(0.5, -200, 0.5, 60), UDim2.new(0, 400, 0, 50), 8, true)
local _CountdownLabel = v14('CountdownLabel', '', UDim2.new(0.5, -200, 0.5, -100), UDim2.new(0, 400, 0, 50), 20, false)

local function v22(p18, p19, p20)
    local _ImageLabel = Instance.new('ImageLabel', _ScreenGui)

    _ImageLabel.Name = p18
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Position = p20
    _ImageLabel.Size = UDim2.new(0, 200, 0, 200)
    _ImageLabel.Image = 'rbxassetid://' .. p19
    _ImageLabel.ScaleType = Enum.ScaleType.Fit
    _ImageLabel.Visible = true
    Instance.new('UICorner', _ImageLabel).CornerRadius = UDim.new(0.1, 0)

    return _ImageLabel
end

v22('LeftImage', 'yourassetid', UDim2.new(0.05, 0, 0.5, -100))
v22('RightImage', 'yourassetid', UDim2.new(0.95, -200, 0.5, -100))

local function v27(p23)
    local _UIStroke = Instance.new('UIStroke', p23)

    _UIStroke.Thickness = 2
    _UIStroke.Transparency = 0.5

    spawn(function()
        local v25 = 0

        while p23 and p23.Parent do
            v25 = (v25 + 1) % 360

            local v26 = Color3.fromHSV(v25 / 360, 1, 1)

            _UIStroke.Color = v26
            p23.TextColor3 = v26

            wait(0.01)
        end
    end)
end

v27(_TextLabel2)
v27(_CreditsLabel)
v27(_CountdownLabel)
_TweenService:Create(_BlurEffect, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Size = 20}):Play()

local function v29()
    if u3.countdownTextEnabled then
        _CountdownLabel.Visible = true

        for v28 = u3.countdownTextDuration, 0, -1 do
            _CountdownLabel.Text = 'Please wait ' .. v28 .. ' seconds'

            wait(1)
        end

        _CountdownLabel.Text = 'Please wait 0 seconds'

        wait(1)

        _CountdownLabel.Visible = false
    end
end
local function v33(p30, p31, p32)
    p30.Text = p31

    wait(p32)
end

v33(_TextLabel2, u3.mainText, u3.mainTextDuration)
v33(_TextLabel2, u3.loadingText, u3.loadingTextDuration)
v29()
v33(_TextLabel2, u3.loadedText, u3.loadedTextDuration)
wait(u3.creditsTextDuration)

local v34 = _ScreenGui

_ScreenGui.Destroy(v34)
_BlurEffect:Destroy()

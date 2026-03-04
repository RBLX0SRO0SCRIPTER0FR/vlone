
local _Players = game:GetService('Players')
local _TweenService = game:GetService('TweenService')
local _RunService = game:GetService('RunService')

game:GetService('ContentProvider'):PreloadAsync({
    'rbxassetid://11106959725',
    'rbxasset://fonts/families/GothamBlack.json',
    'rbxasset://fonts/families/GothamMedium.json',
})

local _PlayerGui = _Players.LocalPlayer:WaitForChild('PlayerGui')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'PartControllerIntro'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.IgnoreGuiInset = true
_ScreenGui.DisplayOrder = 999
_ScreenGui.Parent = _PlayerGui

local _Frame = Instance.new('Frame')

_Frame.Name = 'Background'
_Frame.Size = UDim2.new(1, 0, 1, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
_Frame.BackgroundTransparency = 1
_Frame.Parent = _ScreenGui

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Rotation = 120
_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 10, 40)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 20, 60)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 10, 40)),
})
_UIGradient.Transparency = NumberSequence.new(0.3)
_UIGradient.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'Particles'
_Frame2.Size = UDim2.new(1, 0, 1, 0)
_Frame2.BackgroundTransparency = 1
_Frame2.Parent = _ScreenGui

local _Frame3 = Instance.new('Frame')

_Frame3.Name = 'IntroFrame'
_Frame3.Size = UDim2.new(1, 0, 1, 0)
_Frame3.BackgroundTransparency = 1
_Frame3.Parent = _ScreenGui

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Name = 'TextGlow'
_ImageLabel.Size = UDim2.new(1.2, 0, 1.5, 0)
_ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://11106959725'
_ImageLabel.ImageColor3 = Color3.fromRGB(50, 100, 255)
_ImageLabel.ImageTransparency = 1
_ImageLabel.ScaleType = Enum.ScaleType.Slice
_ImageLabel.SliceCenter = Rect.new(100, 100, 100, 100)
_ImageLabel.ZIndex = 1
_ImageLabel.Parent = _Frame3

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'IntroText'
_TextLabel.Size = UDim2.new(0.8, 0, 0.3, 0)
_TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'PART CONTROLLER'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextScaled = true
_TextLabel.Font = Enum.Font.GothamBlack
_TextLabel.TextStrokeColor3 = Color3.fromRGB(50, 100, 255)
_TextLabel.TextStrokeTransparency = 0.7
_TextLabel.TextTransparency = 1
_TextLabel.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel.TextYAlignment = Enum.TextYAlignment.Center
_TextLabel.ZIndex = 2
_TextLabel.Parent = _Frame3

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Name = 'Subtitle'
_TextLabel2.Size = UDim2.new(0.6, 0, 0.1, 0)
_TextLabel2.Position = UDim2.new(0.5, 0, 0.65, 0)
_TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = ''
_TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 255)
_TextLabel2.TextTransparency = 1
_TextLabel2.TextScaled = true
_TextLabel2.Font = Enum.Font.GothamMedium
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel2.Parent = _Frame3

local _Frame4 = Instance.new('Frame')

_Frame4.Name = 'ProgressBar'
_Frame4.Size = UDim2.new(0.4, 0, 0.01, 0)
_Frame4.Position = UDim2.new(0.5, 0, 0.75, 0)
_Frame4.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame4.BackgroundColor3 = Color3.fromRGB(50, 50, 80)
_Frame4.BackgroundTransparency = 1
_Frame4.BorderSizePixel = 0
_Frame4.ZIndex = 2
_Frame4.Parent = _Frame3

local _Frame5 = Instance.new('Frame')

_Frame5.Name = 'ProgressFill'
_Frame5.Size = UDim2.new(0, 0, 1, 0)
_Frame5.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
_Frame5.BorderSizePixel = 0
_Frame5.Parent = _Frame4

local _ImageLabel2 = Instance.new('ImageLabel')

_ImageLabel2.Name = 'ProgressGlow'
_ImageLabel2.Size = UDim2.new(1, 0, 3, 0)
_ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
_ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.Image = 'rbxassetid://11106959725'
_ImageLabel2.ImageColor3 = Color3.fromRGB(100, 150, 255)
_ImageLabel2.ImageTransparency = 0.8
_ImageLabel2.ScaleType = Enum.ScaleType.Slice
_ImageLabel2.SliceCenter = Rect.new(100, 100, 100, 100)
_ImageLabel2.Parent = _Frame5

local function v39()
    local v16 = os.clock()
    local v17 = 5
    local u18 = 0
    local v20 = _RunService.RenderStepped:Connect(function(p19)
        u18 = (u18 + 10 * p19) % 360
        _UIGradient.Rotation = u18
    end)
    local v21 = _TweenService:Create(_Frame, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {BackgroundTransparency = 0})

    v21:Play()

    _TextLabel.Size = UDim2.new(0, 0, 0, 0)
    _TextLabel.TextTransparency = 1
    _TextLabel.TextStrokeTransparency = 1

    local v22 = _TweenService:Create(_TextLabel, TweenInfo.new(0.8, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0), {
        Size = UDim2.new(0.8, 0, 0.3, 0),
        TextTransparency = 0,
        TextStrokeTransparency = 0.7,
    })
    local v23 = _TweenService:Create(_ImageLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {ImageTransparency = 0.7})
    local u24 = 'Made By hmmm5650'
    local u25 = 0.05

    local function v27()
        _TextLabel2.TextTransparency = 0.2

        for v26 = 1, #u24 do
            _TextLabel2.Text = string.sub(u24, 1, v26)

            wait(u25)
        end
    end

    local v28 = _TweenService:Create(_Frame5, TweenInfo.new(1.5, Enum.EasingStyle.Quad), {
        Size = UDim2.new(1, 0, 1, 0),
    })
    local v29 = _TweenService:Create(_TextLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        TextStrokeTransparency = 0.5,
        TextStrokeColor3 = Color3.fromRGB(80, 120, 255),
    })
    local v30 = _TweenService:Create(_TextLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        TextStrokeTransparency = 0.7,
        TextStrokeColor3 = Color3.fromRGB(50, 100, 255),
    })
    local v31 = _TweenService:Create(_ImageLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {
        ImageTransparency = 0.5,
        ImageColor3 = Color3.fromRGB(80, 120, 255),
    })
    local v32 = _TweenService:Create(_ImageLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {
        ImageTransparency = 0.7,
        ImageColor3 = Color3.fromRGB(50, 100, 255),
    })
    local v33 = _TweenService:Create(_Frame3, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1})
    local v34 = _TweenService:Create(_TextLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        TextTransparency = 1,
        TextStrokeTransparency = 1,
        Size = UDim2.new(0.9, 0, 0.35, 0),
    })
    local v35 = _TweenService:Create(_TextLabel2, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1})
    local v36 = _TweenService:Create(_Frame, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1})
    local v37 = _TweenService:Create(_ImageLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {ImageTransparency = 1})

    v21.Completed:Wait()
    v22:Play()
    v23:Play()
    v22.Completed:Wait()
    spawn(v27)

    _Frame4.BackgroundTransparency = 0.7

    v28:Play()
    wait(#u24 * u25 + 0.2)

    for _ = 1, 2 do
        v29:Play()
        v31:Play()
        v29.Completed:Wait()
        v30:Play()
        v32:Play()
        v30.Completed:Wait()
    end

    local v38 = os.clock() - v16

    if v38 < v17 then
        wait(v17 - v38)
    end

    v33:Play()
    v34:Play()
    v35:Play()
    v36:Play()
    v37:Play()
    v33.Completed:Wait()
    v20:Disconnect()
    _ScreenGui:Destroy()
end

local v40, v41 = pcall(v39)

if not v40 then
    warn('Intro animation failed: ' .. v41)

    if _ScreenGui then
        local v42 = _ScreenGui

        _ScreenGui.Destroy(v42)
    end
end

loadstring(game:HttpGet('https://raw.githubusercontent.com/igfrx/rellortnoCtraP/refs/heads/main/rellortnoCtraP', true))()

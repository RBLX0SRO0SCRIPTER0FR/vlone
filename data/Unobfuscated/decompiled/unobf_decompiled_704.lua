
local u1 = 'Initializing'
local u2 = 7
local u3 = 2
local v4 = Color3.fromRGB(15, 25, 45)
local u5 = Color3.fromRGB(0, 191, 255)
local v6 = Color3.fromRGB(255, 255, 255)
local v7 = Color3.fromRGB(0, 191, 255)
local v8 = Color3.fromRGB(0, 191, 255)
local v9 = UDim2.new(0, 400, 0, 250)
local v10 = 16
local u11 = '\r\n    loadstring(game:HttpGet("https://raw.githubusercontent.com/FryzerHub/Key-system-gui/refs/heads/main/Steal%20a%20brainrot%20dropdown%20menu%20--%20Fryzer%20Hub"))()\r\n'
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _UICorner = Instance.new('UICorner')
local _UIStroke = Instance.new('UIStroke')
local _Frame2 = Instance.new('Frame')
local _UICorner2 = Instance.new('UICorner')
local _UIStroke2 = Instance.new('UIStroke')
local _Frame3 = Instance.new('Frame')
local _UICorner3 = Instance.new('UICorner')
local _UIStroke3 = Instance.new('UIStroke')
local _TextLabel = Instance.new('TextLabel')
local _TextLabel2 = Instance.new('TextLabel')
local _TextLabel3 = Instance.new('TextLabel')
local _TextLabel4 = Instance.new('TextLabel')
local _Frame4 = Instance.new('Frame')
local _UICorner4 = Instance.new('UICorner')
local _UIStroke4 = Instance.new('UIStroke')
local _Frame5 = Instance.new('Frame')
local _UICorner5 = Instance.new('UICorner')
local _UIStroke5 = Instance.new('UIStroke')
local _Frame6 = Instance.new('Frame')
local _UICorner6 = Instance.new('UICorner')
local _UIStroke6 = Instance.new('UIStroke')
local _TextLabel5 = Instance.new('TextLabel')
local u36 = true
local u37 = false

_ScreenGui.Name = 'FryzerHubLoader'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ResetOnSpawn = false
_Frame2.Name = 'BackgroundGlow'
_Frame2.Parent = _ScreenGui
_Frame2.BackgroundColor3 = v4
_Frame2.BorderSizePixel = 0
_Frame2.Position = UDim2.new(0.5, -205, 0.5, -130)
_Frame2.Size = UDim2.new(0, 410, 0, 260)
_Frame2.BackgroundTransparency = 0.3
_UICorner2.CornerRadius = UDim.new(0, v10 + 5)
_UICorner2.Parent = _Frame2
_UIStroke2.Color = v8
_UIStroke2.Thickness = 3
_UIStroke2.Transparency = 0.5
_UIStroke2.Parent = _Frame2
_Frame.Name = 'MainFrame'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = v4
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.5, -200, 0.5, -125)
_Frame.Size = v9
_UICorner.CornerRadius = UDim.new(0, v10)
_UICorner.Parent = _Frame
_UIStroke.Color = u5
_UIStroke.Thickness = 2
_UIStroke.Parent = _Frame
_Frame3.Name = 'LogoFrame'
_Frame3.Parent = _Frame
_Frame3.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
_Frame3.BorderSizePixel = 0
_Frame3.Position = UDim2.new(0.05, 0, 0.08, 0)
_Frame3.Size = UDim2.new(0, 60, 0, 60)
_UICorner3.CornerRadius = UDim.new(0, 12)
_UICorner3.Parent = _Frame3
_UIStroke3.Color = u5
_UIStroke3.Thickness = 1
_UIStroke3.Parent = _Frame3
_TextLabel.Name = 'Logo'
_TextLabel.Parent = _Frame3
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(1, 0, 1, 0)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.Text = 'FH'
_TextLabel.TextColor3 = u5
_TextLabel.TextScaled = true
_TextLabel.TextStrokeTransparency = 0.5
_TextLabel.TextStrokeColor3 = v8
_TextLabel2.Name = 'Title'
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Position = UDim2.new(0.22, 0, 0.08, 0)
_TextLabel2.Size = UDim2.new(0.73, 0, 0.25, 0)
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.Text = 'Fryzer Hub'
_TextLabel2.TextColor3 = u5
_TextLabel2.TextScaled = true
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.TextStrokeTransparency = 0.7
_TextLabel2.TextStrokeColor3 = v8
_TextLabel3.Name = 'Subtitle'
_TextLabel3.Parent = _Frame
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Position = UDim2.new(0.05, 0, 0.38, 0)
_TextLabel3.Size = UDim2.new(0.9, 0, 0.12, 0)
_TextLabel3.Font = Enum.Font.Gotham
_TextLabel3.Text = 'Loading scripts...'
_TextLabel3.TextColor3 = Color3.fromRGB(180, 180, 180)
_TextLabel3.TextScaled = true
_TextLabel4.Name = 'LoadingText'
_TextLabel4.Parent = _Frame
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Position = UDim2.new(0.05, 0, 0.55, 0)
_TextLabel4.Size = UDim2.new(0.7, 0, 0.1, 0)
_TextLabel4.Font = Enum.Font.Gotham
_TextLabel4.Text = u1
_TextLabel4.TextColor3 = v6
_TextLabel4.TextScaled = true
_TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
_Frame6.Name = 'StatusDot'
_Frame6.Parent = _Frame
_Frame6.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
_Frame6.BorderSizePixel = 0
_Frame6.Position = UDim2.new(0.85, 0, 0.57, 0)
_Frame6.Size = UDim2.new(0, 8, 0, 8)
_UICorner6.CornerRadius = UDim.new(0, 4)
_UICorner6.Parent = _Frame6
_UIStroke6.Color = Color3.fromRGB(255, 165, 0)
_UIStroke6.Thickness = 1
_UIStroke6.Transparency = 0.3
_UIStroke6.Parent = _Frame6
_Frame4.Name = 'ProgressFrame'
_Frame4.Parent = _Frame
_Frame4.BackgroundColor3 = Color3.fromRGB(35, 45, 65)
_Frame4.BorderSizePixel = 0
_Frame4.Position = UDim2.new(0.05, 0, 0.72, 0)
_Frame4.Size = UDim2.new(0.9, 0, 0.08, 0)
_UICorner4.CornerRadius = UDim.new(0, 8)
_UICorner4.Parent = _Frame4
_UIStroke4.Color = u5
_UIStroke4.Thickness = 1
_UIStroke4.Transparency = 0.6
_UIStroke4.Parent = _Frame4
_Frame5.Name = 'ProgressBar'
_Frame5.Parent = _Frame4
_Frame5.BackgroundColor3 = v7
_Frame5.BorderSizePixel = 0
_Frame5.Position = UDim2.new(0, 0, 0, 0)
_Frame5.Size = UDim2.new(0, 0, 1, 0)
_UICorner5.CornerRadius = UDim.new(0, 8)
_UICorner5.Parent = _Frame5
_UIStroke5.Color = v8
_UIStroke5.Thickness = 1
_UIStroke5.Transparency = 0.3
_UIStroke5.Parent = _Frame5
_TextLabel5.Name = 'Percentage'
_TextLabel5.Parent = _Frame
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.Position = UDim2.new(0.05, 0, 0.85, 0)
_TextLabel5.Size = UDim2.new(0.9, 0, 0.08, 0)
_TextLabel5.Font = Enum.Font.GothamMedium
_TextLabel5.Text = '0%'
_TextLabel5.TextColor3 = u5
_TextLabel5.TextScaled = true

local function u38()
    u37 = true
    u36 = false

    if _ScreenGui and _ScreenGui.Parent then
        _ScreenGui:Destroy()
        print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Fryzer Hub Loading Screen Destroyed! \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
    end
end
local function v47()
    local u39 = tick()
    local u40 = u2

    spawn(function()
        while u36 and (not u37 and tick() - u39 < u40) do
            local v41 = (tick() - u39) / u40
            local v42 = math.floor(v41 * 100)

            _Frame5.Size = UDim2.new(v41, 0, 1, 0)
            _TextLabel5.Text = v42 .. '%'

            local v43 = math.floor((tick() - u39) * 3) % 4

            _TextLabel4.Text = u1 .. string.rep('.', v43)

            local v44 = 8 + math.sin((tick() - u39) * 10) * 2

            _Frame6.Size = UDim2.new(0, v44, 0, v44)

            if v41 < 0.3 then
                _Frame6.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
            elseif v41 < 0.7 then
                _Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
            else
                _Frame6.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
            end

            wait(0.05)
        end

        if not u37 and u36 then
            _Frame5.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel5.Text = '100%'
            _TextLabel4.Text = 'Complete!'
            _TextLabel4.TextColor3 = u5
            _Frame6.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
            _UIStroke.Color = Color3.fromRGB(0, 255, 0)

            wait(u3)

            local v45, v46 = pcall(function()
                loadstring(u11)()
            end)

            if not v45 then
                warn('Error executing loadstring: ' .. tostring(v46))
            end

            _Frame:TweenPosition(UDim2.new(0.5, -200, -1, 0), Enum.EasingDirection.In, Enum.EasingStyle.Back, 0.5, true)
            _Frame2:TweenPosition(UDim2.new(0.5, -205, -1, 0), Enum.EasingDirection.In, Enum.EasingStyle.Back, 0.5, true)
            wait(0.6)
            u38()
        end
    end)
end

spawn(function()
    while not u37 and (_ScreenGui and _ScreenGui.Parent) do
        local v48 = 0.3 + math.sin(tick() * 2) * 0.2

        if _UIStroke2 then
            _UIStroke2.Transparency = v48
        end
        if _UIStroke then
            _UIStroke.Transparency = v48 * 0.5
        end

        wait(0.1)
    end
end)

_Frame.Position = UDim2.new(0.5, -200, 1.5, 0)
_Frame2.Position = UDim2.new(0.5, -205, 1.5, 0)

local v49 = _Frame

_Frame.TweenPosition(v49, UDim2.new(0.5, -200, 0.5, -125), Enum.EasingDirection.Out, Enum.EasingStyle.Back, 0.8, true)

local v50 = _Frame2

_Frame2.TweenPosition(v50, UDim2.new(0.5, -205, 0.5, -130), Enum.EasingDirection.Out, Enum.EasingStyle.Back, 0.8, true)
wait(0.8)
v47()
print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Fryzer Hub Loading Screen Initialized! \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')

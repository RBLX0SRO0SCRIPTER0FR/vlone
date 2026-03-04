
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Name = 'MainFrame'
_Frame.Size = UDim2.new(0, 180, 0, 120)
_Frame.Position = UDim2.new(0.8, 0, 0.5, -60)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 8)
_UICorner.Parent = _Frame

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(1, 12, 1, 12)
_ImageLabel.Position = UDim2.new(0, -6, 0, -6)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://297774371'
_ImageLabel.ImageTransparency = 0.7
_ImageLabel.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel.ZIndex = 0
_ImageLabel.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 25)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
_TextLabel.BorderSizePixel = 0
_TextLabel.Text = 'JJK Menu'
_TextLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
_TextLabel.TextSize = 14
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 8)
_UICorner2.Parent = _TextLabel

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0.9, 0, 0, 25)
_Frame2.Position = UDim2.new(0.05, 0, 0.3, 0)
_Frame2.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _Frame

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 6)
_UICorner3.Parent = _Frame2

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(1, 0, 1, 0)
_TextButton.BackgroundTransparency = 1
_TextButton.Text = 'Select Ability'
_TextButton.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextButton.TextSize = 12
_TextButton.Font = Enum.Font.Gotham
_TextButton.Parent = _Frame2

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(1, 0, 0, 0)
_Frame3.Position = UDim2.new(1, 5, 0, 0)
_Frame3.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
_Frame3.BorderSizePixel = 0
_Frame3.Visible = false
_Frame3.ClipsDescendants = true
_Frame3.Parent = _Frame2

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 6)
_UICorner4.Parent = _Frame3

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0.9, 0, 0, 25)
_TextButton2.Position = UDim2.new(0.05, 0, 0.7, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(60, 100, 180)
_TextButton2.BorderSizePixel = 0
_TextButton2.Text = 'Execute'
_TextButton2.TextColor3 = Color3.fromRGB(240, 240, 240)
_TextButton2.TextSize = 12
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.Parent = _Frame

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 6)
_UICorner5.Parent = _TextButton2

local u17 = {
    ['Black Flash yuji'] = function()
        local function u14()
            game:GetService('ReplicatedStorage').Knit.Knit.Services.DivergentFistService.RE.Activated:FireServer('false')
        end

        local v15, v16 = pcall(function()
            u14()
            wait(0.32)
            u14()
        end)

        if not v15 then
            print('Error in blackflash: ' .. v16)
        end
    end,
    ['World slash (sukuna) ult'] = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('DismantleService'):WaitForChild('RE'):WaitForChild('Activated'):FireServer(false)
        game:GetService('ReplicatedStorage'):WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('RushService'):WaitForChild('RE'):WaitForChild('Activated'):FireServer(false)
        game:GetService('ReplicatedStorage'):WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('FlameArrowService'):WaitForChild('RE'):WaitForChild('Activated'):FireServer(false)
        wait(0.95)
        game:GetService('ReplicatedStorage'):WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('ItadoriService'):WaitForChild('RE'):WaitForChild('RightActivated'):FireServer()
    end,
    ['BF Gojo ult'] = function()
        game:GetService('ReplicatedStorage').Knit.Knit.Services.ReversalRedMaxService.RE.Activated:FireServer('false')
        game:GetService('ReplicatedStorage').Knit.Knit.Services.GojoService.RE.RightActivated:FireServer()
    end,
    ['BF mahito'] = function()
        game:GetService('ReplicatedStorage').Knit.Knit.Services.FocusStrikeService.RE.Activated:FireServer('false')
        wait(0.32)
        game:GetService('ReplicatedStorage').Knit.Knit.Services.FocusStrikeService.RE.Activated:FireServer('false')
    end,
}
local u18 = nil

local function v26(p19, p20)
    local _TextButton3 = Instance.new('TextButton')

    _TextButton3.Size = UDim2.new(1, 0, 0, 25)
    _TextButton3.Position = p20
    _TextButton3.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    _TextButton3.BorderSizePixel = 0
    _TextButton3.Text = p19
    _TextButton3.TextColor3 = Color3.fromRGB(200, 200, 200)
    _TextButton3.TextSize = 12
    _TextButton3.Font = Enum.Font.Gotham
    _TextButton3.Parent = _Frame3

    local u22 = Color3.fromRGB(60, 100, 180)
    local u23 = Color3.fromRGB(45, 45, 50)

    _TextButton3.MouseEnter:Connect(function()
        local v24 = {BackgroundColor3 = u22}

        game:GetService('TweenService'):Create(_TextButton3, TweenInfo.new(0.2), v24):Play()
    end)
    _TextButton3.MouseLeave:Connect(function()
        local v25 = {BackgroundColor3 = u23}

        game:GetService('TweenService'):Create(_TextButton3, TweenInfo.new(0.2), v25):Play()
    end)
    _TextButton3.MouseButton1Click:Connect(function()
        _TextButton.Text = p19
        u18 = u17[p19]
        _Frame3.Visible = false
    end)

    return _TextButton3
end

local v27, v28, v29 = pairs(u17)
local u30 = u18
local v31 = _TextButton
local u32 = _Frame3
local v33 = 0
local v34 = 25

while true do
    local v35

    v29, v35 = v27(v28, v29)

    if v29 == nil then
        break
    end

    v26(v29, UDim2.new(0, 0, 0, v33))

    v33 = v33 + v34
end

u32.Size = UDim2.new(1, 0, 0, v33)

local u36 = false

v31.MouseButton1Click:Connect(function()
    u36 = not u36
    u32.Visible = u36
end)

local function u37()
    game:GetService('TweenService'):Create(_TextButton2, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(60, 100, 180),
    }):Play()
end

_TextButton2.MouseEnter:Connect(function()
    game:GetService('TweenService'):Create(_TextButton2, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(50, 80, 150),
    }):Play()
end)
_TextButton2.MouseLeave:Connect(u37)
_TextButton2.MouseButton1Click:Connect(function()
    if u30 then
        u30()

        _TextButton2.BackgroundColor3 = Color3.fromRGB(40, 70, 140)

        wait(0.1)
        u37()
    end
end)

local _UserInputService = game:GetService('UserInputService')
local u39 = nil
local u40 = nil
local u41 = nil
local u42 = nil

local function u45(p43)
    local v44 = p43.Position - u41

    _Frame.Position = UDim2.new(u42.X.Scale, u42.X.Offset + v44.X, u42.Y.Scale, u42.Y.Offset + v44.Y)
end

_Frame.InputBegan:Connect(function(p46)
    if p46.UserInputType == Enum.UserInputType.MouseButton1 or p46.UserInputType == Enum.UserInputType.Touch then
        u39 = true
        u41 = p46.Position
        u42 = _Frame.Position

        p46.Changed:Connect(function()
            if p46.UserInputState == Enum.UserInputState.End then
                u39 = false
            end
        end)
    end
end)
_Frame.InputChanged:Connect(function(p47)
    if p47.UserInputType == Enum.UserInputType.MouseMovement or p47.UserInputType == Enum.UserInputType.Touch then
        u40 = p47
    end
end)
_UserInputService.InputChanged:Connect(function(p48)
    if p48 == u40 and u39 then
        u45(p48)
    end
end)


local _TweenService = game:GetService('TweenService')
local _UserInputService = game:GetService('UserInputService')
local _ScreenGui = Instance.new('ScreenGui', game.CoreGui)

_ScreenGui.Name = 'MacShellUI'
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 300, 0, 250)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -125)
_Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame.BorderSizePixel = 0
_Frame.BackgroundTransparency = 0
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 15)

local _Frame2 = Instance.new('Frame', _Frame)

_Frame2.Size = UDim2.new(1, 0, 0, 30)
_Frame2.BackgroundTransparency = 1
_Frame2.Name = 'Header'

local _Frame3 = Instance.new('Frame', _Frame)

_Frame3.Name = 'Body'
_Frame3.BackgroundTransparency = 1
_Frame3.Position = UDim2.new(0, 0, 0, 30)
_Frame3.Size = UDim2.new(1, 0, 1, -30)

local _TextButton = Instance.new('TextButton', _Frame2)

_TextButton.Size = UDim2.new(0, 12, 0, 12)
_TextButton.Position = UDim2.new(0, 12, 0, 10)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 95, 87)
_TextButton.BorderSizePixel = 0
_TextButton.Text = ''
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(1, 0)

_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)

local _TextButton2 = Instance.new('TextButton', _Frame2)

_TextButton2.Size = UDim2.new(0, 12, 0, 12)
_TextButton2.Position = UDim2.new(0, 32, 0, 10)
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 189, 46)
_TextButton2.BorderSizePixel = 0
_TextButton2.Text = ''
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(1, 0)

local _Frame4 = Instance.new('Frame', _Frame2)

_Frame4.Size = UDim2.new(0, 12, 0, 12)
_Frame4.Position = UDim2.new(0, 52, 0, 10)
_Frame4.BackgroundColor3 = Color3.fromRGB(39, 201, 63)
_Frame4.BorderSizePixel = 0
Instance.new('UICorner', _Frame4).CornerRadius = UDim.new(1, 0)

local _TextButton3 = Instance.new('TextButton', _Frame3)

_TextButton3.Size = UDim2.new(0.6, 0, 0, 35)
_TextButton3.Position = UDim2.new(0.2, 0, 0, 20)
_TextButton3.BackgroundColor3 = Color3.fromRGB(0, 122, 255)
_TextButton3.Text = 'Activate'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.Font = Enum.Font.SourceSansSemibold
_TextButton3.TextSize = 18
_TextButton3.BorderSizePixel = 0
Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 8)

local _UIStroke = Instance.new('UIStroke', _TextButton3)

_UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_UIStroke.Thickness = 1.2
_UIStroke.Color = Color3.fromRGB(0, 0, 0)
_UIStroke.Transparency = 0.6

_TextButton3.MouseButton1Click:Connect(function()
    local _GamePassRE = game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Goods'):WaitForChild('GamePassRE')
    local v13, v14, v15 = ipairs({
        {
            'Cashier',
            28,
        },
        {
            'Quick Check-out',
            1,
        },
        {
            'Porter',
            5,
        },
        {
            'Quick Pricing',
            10,
        },
    })

    local function v17(p16, ...)
        p16:FireServer(...)
    end

    while true do
        local v18

        v15, v18 = v13(v14, v15)

        if v15 == nil then
            break
        end

        v17(_GamePassRE, unpack(v18))
    end
end)

local u19 = false
local u20 = UDim2.new(0, 300, 0, 250)
local u21 = UDim2.new(0, 300, 0, 30)

_TextButton2.MouseButton1Click:Connect(function()
    u19 = not u19

    local v22 = u19 and u21 or u20
    local v23 = u19 and 0.15 or 0

    if u19 then
        _Frame3.Visible = false

        local v24 = _Frame3
        local v25, v26, v27 = ipairs(v24:GetDescendants())

        while true do
            local v28

            v27, v28 = v25(v26, v27)

            if v27 == nil then
                break
            end
            if v28:IsA('TextLabel') or v28:IsA('TextButton') then
                _TweenService:Create(v28, TweenInfo.new(0.1), {TextTransparency = 1}):Play()

                if v28:FindFirstChildOfClass('UIStroke') then
                    v28.UIStroke.Transparency = 1
                end
            end
        end
    else
        task.delay(0.25, function()
            _Frame3.Visible = true
        end)

        local v29 = _Frame3
        local v30, v31, v32 = ipairs(v29:GetDescendants())

        while true do
            local v33

            v32, v33 = v30(v31, v32)

            if v32 == nil then
                break
            end
            if v33:IsA('TextLabel') or v33:IsA('TextButton') then
                _TweenService:Create(v33, TweenInfo.new(0.1), {TextTransparency = 0}):Play()

                if v33:FindFirstChildOfClass('UIStroke') then
                    v33.UIStroke.Transparency = 0.6
                end
            end
        end
    end

    _TweenService:Create(_Frame, TweenInfo.new(0.25), {BackgroundTransparency = v23}):Play()
    _TweenService:Create(_Frame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = v22}):Play()
end)

local u34 = false
local u35 = nil
local u36 = nil

_Frame2.InputBegan:Connect(function(p37)
    if p37.UserInputType == Enum.UserInputType.MouseButton1 then
        u34 = true
        u35 = p37.Position
        u36 = _Frame.Position
    end
end)
_Frame2.InputEnded:Connect(function(p38)
    if p38.UserInputType == Enum.UserInputType.MouseButton1 then
        u34 = false
    end
end)
_UserInputService.InputChanged:Connect(function(p39)
    if u34 and p39.UserInputType == Enum.UserInputType.MouseMovement then
        local v40 = p39.Position - u35
        local v41 = _TweenService
        local v42 = {
            Position = UDim2.new(u36.X.Scale, u36.X.Offset + v40.X, u36.Y.Scale, u36.Y.Offset + v40.Y),
        }

        v41:Create(_Frame, TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), v42):Play()
    end
end)

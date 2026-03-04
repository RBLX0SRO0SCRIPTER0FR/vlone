
wait(0.4)

local _TweenService = game:GetService('TweenService')
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextLabel2 = Instance.new('TextLabel')
local _UICorner = Instance.new('UICorner')
local _UIStroke = Instance.new('UIStroke')
local _ImageLabel = Instance.new('ImageLabel')

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ImageLabel.Name = 'Shadow'
_ImageLabel.Parent = _Frame
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://1316045217'
_ImageLabel.Size = UDim2.new(1, 20, 1, 20)
_ImageLabel.Position = UDim2.new(0, -10, 0, -10)
_ImageLabel.ImageColor3 = Color3.new(0, 0, 0)
_ImageLabel.ImageTransparency = 0.6
_ImageLabel.ScaleType = Enum.ScaleType.Slice
_ImageLabel.SliceCenter = Rect.new(10, 10, 118, 118)
_Frame.Parent = _ScreenGui
_Frame.Size = UDim2.new(0, 320, 0, 100)
_Frame.Position = UDim2.new(0.5, -160, 0.5, -100)
_Frame.BackgroundColor3 = Color3.fromRGB(45, 45, 48)
_Frame.BackgroundTransparency = 1
_Frame.Draggable = true
_Frame.Active = true
_UICorner.Parent = _Frame
_UICorner.CornerRadius = UDim.new(0, 10)
_UIStroke.Parent = _Frame
_UIStroke.Color = Color3.fromRGB(80, 80, 80)
_UIStroke.Thickness = 1.5
_TextLabel.Parent = _Frame
_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.Position = UDim2.new(0, 0, 0, 12)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextTransparency = 1
_TextLabel.Text = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name
_TextLabel.TextColor3 = Color3.fromRGB(235, 235, 235)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 20
_TextLabel2.Parent = _Frame
_TextLabel2.Size = UDim2.new(1, 0, 0, 10)
_TextLabel2.Position = UDim2.new(0, 0, 0, 45)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextTransparency = 1
_TextLabel2.Text = 'Made By ExploitFin'
_TextLabel2.TextColor3 = Color3.fromRGB(170, 170, 170)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextSize = 12

local u9 = 35
local u10 = 15
local u11 = 65
local u12 = {}

local function u14(p13)
    p13.MouseEnter:Connect(function()
        _TweenService:Create(p13, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0.85, 0, 0, u9 * 1.1),
        }):Play()
    end)
    p13.MouseLeave:Connect(function()
        _TweenService:Create(p13, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0.85, 0, 0, u9),
        }):Play()
    end)
end
local function v23(p15, p16, p17, p18)
    local _TextButton = Instance.new('TextButton')
    local _UICorner2 = Instance.new('UICorner')
    local u21 = false

    _TextButton.Parent = _Frame
    _TextButton.Size = UDim2.new(0.85, 0, 0, u9)
    _TextButton.BackgroundColor3 = p16 or Color3.fromRGB(34, 150, 243)
    _TextButton.TextTransparency = 1
    _TextButton.Text = p15
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 18
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.AutoButtonColor = true
    _UICorner2.Parent = _TextButton
    _UICorner2.CornerRadius = UDim.new(0, 8)

    table.insert(u12, _TextButton)

    local v22 = #u12

    _TextButton.Position = UDim2.new(0.075, 0, 0, u11 + (u9 + u10) * (v22 - 1))
    _Frame.Size = UDim2.new(_Frame.Size.X.Scale, _Frame.Size.X.Offset, 0, u11 + (u9 + u10) * v22)

    _TextButton.MouseButton1Click:Connect(function()
        u21 = not u21
        _TextButton.BackgroundColor3 = u21 and p17 or p16

        if p18 then
            p18(u21)
        end
    end)
    _TweenService:Create(_TextButton, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {TextTransparency = 0}):Play()
    u14(_TextButton)

    return _TextButton
end

local u24 = false

v23('Auto Kill Titan', Color3.fromRGB(230, 230, 230), Color3.fromRGB(247, 89, 89), function(p25)
    if p25 then
        u24 = true

        coroutine.wrap(function()
            while u24 do
                wait(0.1)
                pcall(function()
                    local v26 = workspace.map.titans:GetChildren()
                    local v27, v28, v29 = pairs(v26)

                    while true do
                        local v30

                        v29, v30 = v27(v28, v29)

                        if v29 == nil then
                            break
                        end

                        local _Nape = v30:FindFirstChild('Nape')

                        if _Nape then
                            local _Position = _Nape.Position

                            game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(CFrame.new(_Position + Vector3.new(0, 5, 0)))
                            wait(0.2)
                            game:GetService('Workspace').GameScript.DamageTitan:FireServer(300, _Nape, 0, 'bakuretsu la~ la~ la~ explosion')
                        end
                    end
                end)
            end
        end)()
    else
        u24 = false
    end
end);
(function()
    local v33 = _TweenService:Create(_Frame, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {BackgroundTransparency = 0})
    local v34 = _TweenService:Create(_TextLabel, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {TextTransparency = 0})
    local v35 = _TweenService:Create(_TextLabel2, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {TextTransparency = 0})

    v33:Play()
    v34:Play()
    v35:Play()
end)()

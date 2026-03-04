
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local v3 = _LocalPlayer
local v4 = _LocalPlayer.WaitForChild(v3, 'PlayerGui')
local _RunService = game:GetService('RunService')
local u6 = false
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'PlayerInfoDisplay'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Parent = v4

local _Frame = Instance.new('Frame')

_Frame.Name = 'MainFrame'
_Frame.Size = UDim2.new(0, 220, 0, 70)
_Frame.Position = UDim2.new(0.5, -110, 0.95, -80)
_Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
_Frame.BackgroundTransparency = 0.2
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 12)
_UICorner.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'BorderGlow'
_Frame2.Size = UDim2.new(1, 2, 1, 2)
_Frame2.Position = UDim2.new(0, -1, 0, -1)
_Frame2.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
_Frame2.BackgroundTransparency = 0.7
_Frame2.BorderSizePixel = 0
_Frame2.ZIndex = 0
_Frame2.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 14)
_UICorner2.Parent = _Frame2

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Name = 'PlayerImage'
_ImageLabel.Size = UDim2.new(0, 50, 0, 50)
_ImageLabel.Position = UDim2.new(0, 10, 0, 10)
_ImageLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
_ImageLabel.BackgroundTransparency = 0.3
_ImageLabel.BorderSizePixel = 0
_ImageLabel.Parent = _Frame

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 8)
_UICorner3.Parent = _ImageLabel

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'PlayerName'
_TextLabel.Size = UDim2.new(0, 140, 0, 25)
_TextLabel.Position = UDim2.new(0, 70, 0, 10)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextColor3 = Color3.fromRGB(220, 220, 240)
_TextLabel.TextSize = 16
_TextLabel.Font = Enum.Font.GothamSemibold
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.Text = 'Player'
_TextLabel.Parent = _Frame

local _Frame3 = Instance.new('Frame')

_Frame3.Name = 'HealthBarBackground'
_Frame3.Size = UDim2.new(0, 140, 0, 8)
_Frame3.Position = UDim2.new(0, 70, 0, 40)
_Frame3.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
_Frame3.BackgroundTransparency = 0.3
_Frame3.BorderSizePixel = 0
_Frame3.Parent = _Frame

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 4)
_UICorner4.Parent = _Frame3

local _Frame4 = Instance.new('Frame')

_Frame4.Name = 'HealthBarFill'
_Frame4.Size = UDim2.new(1, 0, 1, 0)
_Frame4.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
_Frame4.BorderSizePixel = 0
_Frame4.Parent = _Frame3

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 4)
_UICorner5.Parent = _Frame4

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 60, 60)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 40, 40)),
})
_UIGradient.Parent = _Frame4

local u20 = nil
local u21 = 100
local u22 = 0.5

local function u25(p23)
    if p23 then
        local v24 = p23.Health / p23.MaxHealth

        _Frame4:TweenSize(UDim2.new(v24, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)

        if v24 > 0.6 then
            _UIGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 200, 80)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 160, 60)),
            })
        elseif v24 > 0.3 then
            _UIGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(230, 180, 40)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 150, 30)),
            })
        else
            _UIGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(230, 60, 60)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 40, 40)),
            })
        end
    end
end
local function u30(p26)
    if p26 and p26 ~= _LocalPlayer then
        _Frame.Visible = true
        u20 = p26

        local _UserId = p26.UserId
        local _HeadShot = Enum.ThumbnailType.HeadShot
        local _Size150x150 = Enum.ThumbnailSize.Size150x150

        pcall(function()
            _ImageLabel.Image = _Players:GetUserThumbnailAsync(_UserId, _HeadShot, _Size150x150)
        end)

        _TextLabel.Text = p26.Name

        if p26.Character and p26.Character:FindFirstChild('Humanoid') then
            u25(p26.Character.Humanoid)
        else
            _Frame4:TweenSize(UDim2.new(0, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
        end
    else
        _Frame.Visible = false
        u20 = nil
    end
end
local function u37()
    local v31 = _Players
    local v32, v33, v34 = pairs(v31:GetPlayers())
    local v35 = {}

    while true do
        local v36

        v34, v36 = v32(v33, v34)

        if v34 == nil then
            break
        end
        if v36 ~= _LocalPlayer and v36.Character then
            table.insert(v35, v36.Character)
        end
    end

    return v35
end
local function u61()
    local _CurrentCamera = workspace.CurrentCamera

    if not _CurrentCamera then
        return nil
    end

    local _Character = _LocalPlayer.Character

    if not (_Character and _Character:FindFirstChild('Head')) then
        return nil
    end

    local _Position = _CurrentCamera.CFrame.Position
    local _LookVector = _CurrentCamera.CFrame.LookVector
    local v42 = u37()
    local v43 = u21
    local v44, v45, v46 = pairs(v42)
    local v47 = 0.7
    local v48 = nil

    while true do
        local v49

        v46, v49 = v44(v45, v46)

        if v46 == nil then
            break
        end

        local v50 = _Players:GetPlayerFromCharacter(v49)

        if v50 and v50 ~= _LocalPlayer then
            local _Humanoid = v49:FindFirstChild('Humanoid')
            local _Head = v49:FindFirstChild('Head')

            if _Humanoid and _Head then
                local _Unit = (_Head.Position - _Position).Unit
                local _Magnitude = (_Head.Position - _Position).Magnitude
                local v55 = _LookVector:Dot(_Unit)

                if _Magnitude <= v43 and v47 < v55 then
                    local v56, v57, v58 = pairs(v42)
                    local v59 = {_Character}

                    while true do
                        local v60

                        v58, v60 = v56(v57, v58)

                        if v58 == nil then
                            break
                        end

                        table.insert(v59, v60)
                    end

                    v48 = v50
                    v47 = v55
                    v43 = _Magnitude
                end
            end
        end
    end

    return v48
end
local function u66(p62)
    if p62 and p62 ~= _LocalPlayer then
        local _Character2 = p62.Character

        if _Character2 then
            local _Humanoid2 = _Character2:FindFirstChild('Humanoid')

            if _Humanoid2 then
                local u65 = _Humanoid2.HealthChanged:Connect(function()
                    if u20 == p62 then
                        u25(_Humanoid2)
                    end
                end)

                p62.CharacterRemoving:Connect(function()
                    u65:Disconnect()
                end)
            end
        else
            return
        end
    else
        return
    end
end

local u67 = 0
local u68 = nil

local function u70()
    local v69 = u61()

    if v69 then
        u67 = tick()
        u68 = v69

        return v69
    elseif u68 and tick() - u67 < u22 then
        return u68
    else
        return nil
    end
end
local function v72()
    _RunService.Heartbeat:Connect(function()
        if not u6 then
            local v71 = u70()

            if v71 ~= u20 then
                u30(v71)

                if v71 then
                    u66(v71)
                end
            end
        end
    end)
end

_Frame.Visible = false

v72()

local function v73()
    while true do
        while _Frame.Visible do
            _Frame:TweenPosition(UDim2.new(0.5, -110, 0.95, -82), Enum.EasingDirection.InOut, Enum.EasingStyle.Sine, 1.5, true)
            wait(1.5)
            _Frame:TweenPosition(UDim2.new(0.5, -110, 0.95, -80), Enum.EasingDirection.InOut, Enum.EasingStyle.Sine, 1.5, true)
            wait(1.5)
        end

        wait(0.5)
    end
end

coroutine.wrap(v73)()

getgenv().InfoESPDisplay = function(p74)
    if p74 == true then
        u6 = false
        _Frame.Visible = true
    elseif p74 == false then
        u6 = true
        _Frame.Visible = false
    end
end

_LocalPlayer.CharacterAdded:Connect(function()
    u30(nil)

    u68 = nil
    u67 = 0
end)

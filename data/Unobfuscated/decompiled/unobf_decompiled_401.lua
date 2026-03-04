
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _CurrentCamera = workspace.CurrentCamera
local _LocalPlayer = game:GetService('Players').LocalPlayer
local v5 = gethui and gethui() or game:GetService('CoreGui')
local u6 = false
local u7 = nil
local u8 = 'rbxassetid://87672806304040'
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = v5
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local _TextButton = Instance.new('TextButton')

_TextButton.Parent = _ScreenGui
_TextButton.TextWrapped = true
_TextButton.BorderSizePixel = 0
_TextButton.TextSize = 27
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BackgroundTransparency = 0.3
_TextButton.Size = UDim2.new(0, 178, 0, 53)
_TextButton.Position = UDim2.new(0, 362, 0, -12)
_TextButton.Text = 'LOCK OFF'
_TextButton.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextButton.Active = true
_TextButton.Draggable = true

local _UICorner = Instance.new('UICorner')

_UICorner.Parent = _TextButton
_UICorner.CornerRadius = UDim.new(0, 10)

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Parent = _TextButton
_UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_UIStroke.Thickness = 3

local u13 = 0
local u14 = 0

_RunService.RenderStepped:Connect(function(p15)
    u13 = (u13 + p15 * 0.2) % 1

    local v16 = Color3.fromHSV(u13, 1, 1)

    _UIStroke.Color = v16
    _TextButton.TextColor3 = v16
end)

local u17 = {}

local function u21(p18)
    if p18:FindFirstChild('HumanoidRootPart') then
        if p18.HumanoidRootPart:FindFirstChild('TargetImage') then
            p18.HumanoidRootPart.TargetImage:Destroy()
        end

        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Name = 'TargetImage'
        _BillboardGui.Size = UDim2.new(12, 0, 12, 0)
        _BillboardGui.AlwaysOnTop = true

        local _ImageLabel = Instance.new('ImageLabel', _BillboardGui)

        _ImageLabel.Size = UDim2.new(1, 0, 1, 0)
        _ImageLabel.BackgroundTransparency = 1
        _ImageLabel.Image = u8
        _BillboardGui.Parent = p18.HumanoidRootPart
        u17[p18] = _ImageLabel
    end
end
local function u23(p22)
    if p22 and p22:FindFirstChild('HumanoidRootPart') and p22.HumanoidRootPart:FindFirstChild('TargetImage') then
        p22.HumanoidRootPart.TargetImage:Destroy()

        u17[p22] = nil
    end
end

_RunService.RenderStepped:Connect(function(p24)
    if next(u17) then
        u14 = (u14 + p24 * 0.5) % 1

        local v25 = Color3.fromHSV(u14, 1, 1)
        local v26, v27, v28 = pairs(u17)

        while true do
            local v29

            v28, v29 = v26(v27, v28)

            if v28 == nil then
                break
            end

            v29.ImageColor3 = v25
        end
    end
end)

local function u39()
    local v30 = _Players
    local v31, v32, v33 = ipairs(v30:GetPlayers())
    local v34 = 455
    local v35 = nil

    while true do
        local v36

        v33, v36 = v31(v32, v33)

        if v33 == nil then
            break
        end
        if v36 ~= _LocalPlayer and v36.Character and v36.Character:FindFirstChild('HumanoidRootPart') then
            local _unit = (v36.Character.HumanoidRootPart.Position - _CurrentCamera.CFrame.Position).unit
            local v38 = math.deg(math.acos(_CurrentCamera.CFrame.LookVector:Dot(_unit)))

            if v38 < v34 then
                v35 = v36
                v34 = v38
            end
        end
    end

    return v35
end
local function u42(p40)
    p40.CharacterAdded:Connect(function(p41)
        task.wait(0.1)

        if u6 and p40 == u7 then
            u21(p41)
        end
    end)
end

_TextButton.MouseButton1Click:Connect(function()
    u6 = not u6

    if u6 then
        _TextButton.Text = 'LOCK ON'
        u7 = u39()

        if u7 then
            u42(u7)

            if u7.Character then
                u21(u7.Character)
            end
        end
    else
        _TextButton.Text = 'LOCK OFF'

        if u7 and u7.Character then
            u23(u7.Character)
        end

        u7 = nil
    end
end)
_RunService.RenderStepped:Connect(function()
    if u6 and (u7 and u7.Character) and u7.Character:FindFirstChild('HumanoidRootPart') then
        local _HumanoidRootPart = u7.Character.HumanoidRootPart

        _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, _HumanoidRootPart.Position)
    end
end)

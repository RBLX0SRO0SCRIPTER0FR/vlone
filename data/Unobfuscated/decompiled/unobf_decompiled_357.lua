
local _RunService = game:GetService('RunService')
local _LocalPlayer = game.Players.LocalPlayer

game:GetService('CoreGui')

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'OrizonStrafe'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local _Frame = Instance.new('Frame')

_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.5, -55, 0.5, -25)
_Frame.Size = UDim2.new(0, 110, 0, 50)
_Frame.Active = true
_Frame.Draggable = true
Instance.new('UICorner').Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BackgroundTransparency = 0
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0, 5, 0, 5)
_TextButton.Size = UDim2.new(0, 100, 0, 40)
_TextButton.Font = Enum.Font.GothamBlack
_TextButton.Text = 'Toggle Orizon Strafe'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
_TextButton.TextSize = 11
Instance.new('UICorner').Parent = _TextButton

local u6 = 15
local u7 = 10
local u8 = 5
local u9 = false
local u10 = nil
local u11 = false
local u12 = {}
local v13 = {
    TargetStrafe = {
        Enabled = false,
        StrafeSpeed = u6,
        StrafeRadius = u7,
        Height = u8,
    },
}

u12.cframe = v13

local function u22()
    local _huge = math.huge
    local v15, v16, v17 = pairs(game.Players:GetPlayers())
    local v18 = nil

    while true do
        local v19

        v17, v19 = v15(v16, v17)

        if v17 == nil then
            break
        end
        if v19.Character and (v19.Character:FindFirstChild('HumanoidRootPart') and v19 ~= _LocalPlayer) then
            local v20 = workspace.CurrentCamera:WorldToViewportPoint(v19.Character.HumanoidRootPart.Position)

            if v20.Z > 0 then
                local _ = (v19.Character.HumanoidRootPart.Position - _LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                local _Magnitude = (Vector2.new(v20.X, v20.Y) - Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)).Magnitude

                if _Magnitude < _huge then
                    v18 = v19
                    _huge = _Magnitude
                end
            end
        end
    end

    return v18
end
local function u25(p23, p24)
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = p23,
        Text = p24,
        Duration = 3,
    })
end
local function v26()
    u25('Orizon Strafe', 'Commands:\n/strafespeed <value>\n/straferadius <value>\n/strafeheight <value>')
end
local function u30(p27, p28)
    local v29 = tonumber(p28)

    if not v29 or v29 == 0 then
        u25('Error', 'Value must be a number greater than 0.')

        return false
    end
    if p27 == 'strafespeed' then
        u6 = v29
        u12.cframe.TargetStrafe.StrafeSpeed = u6
    elseif p27 == 'straferadius' then
        u7 = v29
        u12.cframe.TargetStrafe.StrafeRadius = u7
    else
        if p27 ~= 'strafeheight' then
            return false
        end

        u8 = v29
        u12.cframe.TargetStrafe.Height = u8
    end

    u25('Success', p27:sub(2, 2):upper() .. p27:sub(3) .. ' set to ' .. v29)

    return true
end

_LocalPlayer.Chatted:Connect(function(p31)
    local v32 = p31:split(' ')
    local v33 = v32[1]:lower()
    local v34 = v32[2]

    if v33 == '/strafespeed' or (v33 == '/straferadius' or v33 == '/strafeheight') then
        u30(v33:sub(2), v34)
    end
end)
_TextButton.MouseButton1Click:Connect(function()
    if u9 then
        u12.cframe.TargetStrafe.Enabled = false

        u25('Orizon Strafe', 'Unstrafed')

        _TextButton.Text = 'Orizon Strafe Off'
        u9 = false
        u11 = false
    else
        u10 = u22()

        if u10 then
            u11 = true
            u12.cframe.TargetStrafe.Enabled = true

            u25('Orizon Strafe', 'Strafing: ' .. u10.Name)

            _TextButton.Text = 'Orizon Strafe On'
            u9 = true
        end
    end
end)
_RunService.Heartbeat:Connect(function()
    if u9 and (u12.cframe.TargetStrafe.Enabled and (u11 and u10)) then
        local _Character = _LocalPlayer.Character

        if _Character then
            _Character = _Character:FindFirstChild('HumanoidRootPart')
        end

        local v36 = u10 and u10.Character

        if v36 then
            v36 = u10.Character:FindFirstChild('HumanoidRootPart')
        end
        if v36 and _Character then
            local v37 = tick() * u12.cframe.TargetStrafe.StrafeSpeed
            local v38 = Vector3.new(math.cos(v37) * u12.cframe.TargetStrafe.StrafeRadius, u12.cframe.TargetStrafe.Height, math.sin(v37) * u12.cframe.TargetStrafe.StrafeRadius)
            local v39 = v36.Position + v38
            local v40 = Vector3.new(v39.X, math.max(v39.Y, v36.Position.Y), v39.Z)
            local v41 = _Character.Position:Lerp(v40, 0.1)

            _Character.CFrame = CFrame.new(v41)
            _Character.CFrame = CFrame.new(v41, Vector3.new(v36.Position.X, v41.Y, v36.Position.Z))
        end
    end
end)
v26()

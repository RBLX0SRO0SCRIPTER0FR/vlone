
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')
local _LocalPlayer = _Players.LocalPlayer
local v5 = _LocalPlayer
local v6 = _LocalPlayer.WaitForChild(v5, 'PlayerGui')
local u7 = {
    'Rainbowrath Sword',
    'Bat',
}
local u8 = 0.05
local u9 = 0.5
local u10 = 4
local u11 = 1.5
local u12 = 'https://discord.gg/s1lenthub'
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'SilentHub_UI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.IgnoreGuiInset = true
_ScreenGui.Parent = v6

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 300, 0, 160)
_Frame.Position = UDim2.new(0.35, 0, 0.35, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 14)

local _UIStroke = Instance.new('UIStroke', _Frame)

_UIStroke.Color = Color3.fromRGB(255, 215, 0)
_UIStroke.Thickness = 2
_UIStroke.Transparency = 0.5

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(1, 0, 0, 38)
_Frame2.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _Frame
Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 12)

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Text = 'SilentHub Distance Hit'
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 18
_TextLabel.TextColor3 = Color3.fromRGB(20, 20, 20)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(1, -50, 1, 0)
_TextLabel.Position = UDim2.new(0, 10, 0, 0)
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.Parent = _Frame2

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 32, 0, 28)
_TextButton.Position = UDim2.new(1, -38, 0.1, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
_TextButton.Text = '\u{2014}'
_TextButton.TextColor3 = Color3.fromRGB(20, 20, 20)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 24
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 6)
_TextButton.Parent = _Frame2

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(1, 0, 1, -38)
_Frame3.Position = UDim2.new(0, 0, 0, 38)
_Frame3.BackgroundTransparency = 1
_Frame3.Parent = _Frame

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 200, 0, 60)
_TextButton2.Position = UDim2.new(0.5, -100, 0.1, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Text = 'Enable'
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 18
_TextButton2.Parent = _Frame3
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 14)

local _UIStroke2 = Instance.new('UIStroke', _TextButton2)

_UIStroke2.Color = Color3.fromRGB(255, 215, 0)
_UIStroke2.Thickness = 2

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 24)
_TextLabel2.Position = UDim2.new(0, 0, 0.55, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextColor3 = Color3.fromRGB(255, 215, 0)
_TextLabel2.Font = Enum.Font.GothamSemibold
_TextLabel2.TextSize = 14
_TextLabel2.Text = ''
_TextLabel2.Parent = _Frame3

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(1, 0, 0, 20)
_TextLabel3.Position = UDim2.new(0, 0, 1, -22)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.TextColor3 = Color3.fromRGB(180, 130, 255)
_TextLabel3.Font = Enum.Font.Gotham
_TextLabel3.TextSize = 12
_TextLabel3.Text = u12
_TextLabel3.Parent = _Frame3

local u24 = false
local u25 = false
local u26 = 0

local function u37()
    local _Character = _LocalPlayer.Character

    if not (_Character and _Character:FindFirstChild('HumanoidRootPart')) then
        return nil
    end

    local _HumanoidRootPart = _Character.HumanoidRootPart
    local v29 = _Players
    local v30, v31, v32 = ipairs(v29:GetPlayers())
    local v33 = nil
    local v34 = nil

    while true do
        local v35

        v32, v35 = v30(v31, v32)

        if v32 == nil then
            break
        end
        if v35 ~= _LocalPlayer and v35.Character and v35.Character:FindFirstChild('HumanoidRootPart') then
            local _Magnitude = (_HumanoidRootPart.Position - v35.Character.HumanoidRootPart.Position).Magnitude

            if not v33 or _Magnitude < v33 then
                v34 = v35
                v33 = _Magnitude
            end
        end
    end

    return v34
end
local function u39(p38)
    if p38 then
        pcall(function()
            p38:SetStateEnabled(Enum.HumanoidStateType.Dead, false)

            if p38.Health <= 0 then
                p38.Health = 1
            end
        end)
    end
end
local function u49()
    if u25 or not u24 then
        return
    elseif tick() - u26 >= u11 then
        u26 = tick()
        u25 = true

        local _Character2 = _LocalPlayer.Character

        if _Character2 then
            local _Humanoid = _Character2:FindFirstChildOfClass('Humanoid')
            local _HumanoidRootPart2 = _Character2:FindFirstChild('HumanoidRootPart')

            if _Humanoid and _HumanoidRootPart2 then
                u39(_Humanoid)

                local u43 = tick()
                local u44 = 0
                local u45 = nil

                u45 = _RunService.Heartbeat:Connect(function()
                    if u9 > tick() - u43 then
                        if u8 <= tick() - u44 then
                            u44 = tick()

                            local v46 = u37()

                            if v46 and v46.Character and v46.Character:FindFirstChild('HumanoidRootPart') then
                                _HumanoidRootPart2.CFrame = v46.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, u10)
                            end
                        end
                    else
                        u45:Disconnect()

                        u25 = false
                    end
                end)

                spawn(function()
                    local v47 = u11

                    while v47 > 0 do
                        _TextLabel2.Text = string.format('Cooldown: %.1fs', v47)

                        task.wait(0.1)

                        local v48 = u11 - (tick() - u26)

                        v47 = v48 < 0 and 0 or v48
                    end

                    _TextLabel2.Text = ''
                end)
            else
                u25 = false
            end
        else
            u25 = false

            return
        end
    else
        return
    end
end
local function u55(p50)
    if p50 and p50.Name then
        local v51, v52, v53 = ipairs(u7)

        while true do
            local v54

            v53, v54 = v51(v52, v53)

            if v53 == nil then
                break
            end
            if p50.Name == v54 and p50:IsA('Tool') then
                p50.Activated:Connect(function()
                    if u24 then
                        u49()
                    end
                end)
            end
        end
    end
end
local function u60()
    local v56, v57, v58 = ipairs(_LocalPlayer.Backpack:GetChildren())

    while true do
        local v59

        v58, v59 = v56(v57, v58)

        if v58 == nil then
            break
        end

        u55(v59)
    end

    _LocalPlayer.Backpack.ChildAdded:Connect(u55)
end

u60()
_LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.8)
    u60()
end)
_TextButton2.MouseButton1Click:Connect(function()
    u24 = not u24

    pcall(function()
        setclipboard(u12)
    end)

    if u24 then
        _TextButton2.Text = 'Disable'

        _TweenService:Create(_TextButton2, TweenInfo.new(0.3), {
            BackgroundColor3 = Color3.fromRGB(255, 245, 0),
            TextColor3 = Color3.fromRGB(0, 0, 0),
        }):Play()
    else
        _TextButton2.Text = 'Enable'

        _TweenService:Create(_TextButton2, TweenInfo.new(0.3), {
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            TextColor3 = Color3.fromRGB(255, 255, 255),
        }):Play()
    end
end)

local u61 = false

_TextButton.MouseButton1Click:Connect(function()
    u61 = not u61

    if u61 then
        _TweenService:Create(_Frame, TweenInfo.new(0.25), {
            Size = UDim2.new(0, 300, 0, 38),
        }):Play()

        local v62 = _Frame3
        local v63, v64, v65 = ipairs(v62:GetChildren())

        while true do
            local v66

            v65, v66 = v63(v64, v65)

            if v65 == nil then
                break
            end

            v66.Visible = false
        end

        _TextButton.Text = '+'
    else
        _TweenService:Create(_Frame, TweenInfo.new(0.25), {
            Size = UDim2.new(0, 300, 0, 160),
        }):Play()
        task.wait(0.25)

        local v67 = _Frame3
        local v68, v69, v70 = ipairs(v67:GetChildren())

        while true do
            local v71

            v70, v71 = v68(v69, v70)

            if v70 == nil then
                break
            end

            v71.Visible = true
        end

        _TextButton.Text = '\u{2014}'
    end
end)

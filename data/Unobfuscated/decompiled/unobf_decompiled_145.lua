
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/jensonhirst/Orion/main/source'))()
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _Workspace = game:GetService('Workspace')
local u7 = 3
local u8 = false

setclipboard('https://discord.gg/uNZBVKdNKU')
v1:MakeNotification({
    Name = 'Discord Invite',
    Content = 'Link copied to clipboard!',
    Image = 'rbxassetid://4483362458',
    Time = 5,
})

local v9 = v1:MakeWindow({
    Name = 'Script/Vault',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'Script/Vault',
    IntroText = 'Loading Script Vault',
    IntroIcon = 'rbxassetid://119953823607017',
})

v1:MakeNotification({
    Name = 'Script Loaded',
    Content = 'Thank you for using Script Vault! Enjoy the features!',
    Image = 'rbxassetid://119953823607017',
    Time = 5,
})

local v10 = v9:MakeTab({
    Name = 'Main',
    Icon = 'rbxassetid://4483362458',
    PremiumOnly = false,
})

v10:AddToggle({
    Name = 'Follow Player',
    Default = false,
    Callback = function(p11)
        u8 = p11
    end,
})

local v12, v13, v14 = ipairs(_Players:GetPlayers())
local u15 = u8
local v16 = {}
local u17 = nil
local u18 = nil
local u19 = nil
local u20 = false
local u21 = 50
local u22 = false
local u23 = false
local u24 = false
local u25 = nil
local u26 = nil
local u27 = 16

while true do
    local v28, v29 = v12(v13, v14)

    if v28 == nil then
        break
    end

    v14 = v28

    if v29 ~= _LocalPlayer then
        table.insert(v16, v29.Name)
    end
end

local u31 = v10:AddDropdown({
    Name = 'Target Player',
    Default = '',
    Options = v16,
    Callback = function(p30)
        if p30 == '' then
            u26 = nil
        else
            u26 = p30
        end
    end,
})

local function v38()
    local v32 = _Players
    local v33, v34, v35 = ipairs(v32:GetPlayers())
    local v36 = {}

    while true do
        local v37

        v35, v37 = v33(v34, v35)

        if v35 == nil then
            break
        end
        if v37 ~= _LocalPlayer then
            table.insert(v36, v37.Name)
        end
    end

    u31:Refresh(v36)
end

_Players.PlayerAdded:Connect(v38)
_Players.PlayerRemoving:Connect(v38)

local function u40()
    local _Character = _LocalPlayer.Character

    if _Character then
        _Character = _Character:FindFirstChild('HumanoidRootPart')
    end

    u19 = _Character
end

_LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.05)
    u40()
end)
u40()
v10:AddSlider({
    Name = 'WalkSpeed',
    Min = 16,
    Max = 200,
    Default = 16,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = 'Speed',
    Callback = function(p41)
        u27 = p41
    end,
})
v10:AddToggle({
    Name = 'Infinity Jump',
    Default = false,
    Callback = function(p42)
        u20 = p42
    end,
})
_UserInputService.JumpRequest:Connect(function()
    if u20 then
        local _Character2 = _LocalPlayer.Character

        if _Character2 then
            _Character2 = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
        end
        if _Character2 then
            _Character2:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)
v10:AddToggle({
    Name = 'Fly',
    Default = false,
    Callback = function(p44)
        u24 = p44

        if u24 then
            local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

            u25 = Instance.new('BodyVelocity')
            u25.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
            u25.Velocity = Vector3.zero
            u25.Parent = _HumanoidRootPart
            u17 = Instance.new('BodyGyro')
            u17.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
            u17.P = 3000
            u17.Parent = _HumanoidRootPart

            if u18 then
                u18:Disconnect()
            end

            u18 = _RunService.RenderStepped:Connect(function()
                local _CurrentCamera = _Workspace.CurrentCamera
                local _zero = Vector3.zero

                if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
                    _zero = _zero + _CurrentCamera.CFrame.LookVector
                end
                if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
                    _zero = _zero - _CurrentCamera.CFrame.LookVector
                end
                if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
                    _zero = _zero - _CurrentCamera.CFrame.RightVector
                end
                if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
                    _zero = _zero + _CurrentCamera.CFrame.RightVector
                end
                if _UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                    _zero = _zero + Vector3.new(0, 1, 0)
                end
                if _UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                    _zero = _zero - Vector3.new(0, 1, 0)
                end

                u25.Velocity = _zero.Magnitude > 0 and _zero.Unit * u21 or Vector3.zero
                u17.CFrame = _CurrentCamera.CFrame
            end)
        else
            if u18 then
                u18:Disconnect()
            end
            if u25 then
                u25:Destroy()
            end
            if u17 then
                u17:Destroy()
            end
        end
    end,
})
v10:AddSlider({
    Name = 'Fly Speed',
    Min = 10,
    Max = 300,
    Default = 50,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = 'Speed',
    Callback = function(p48)
        u21 = p48
    end,
})
v10:AddToggle({
    Name = 'NoClip',
    Default = false,
    Callback = function(p49)
        u22 = p49
    end,
})
_RunService.Stepped:Connect(function()
    if u22 and _LocalPlayer.Character then
        local v50, v51, v52 = pairs(_LocalPlayer.Character:GetDescendants())

        while true do
            local v53

            v52, v53 = v50(v51, v52)

            if v52 == nil then
                break
            end
            if v53:IsA('BasePart') then
                v53.CanCollide = false
            end
        end
    end
end)
v10:AddToggle({
    Name = 'Godmode fake',
    Default = false,
    Callback = function(p54)
        u23 = p54
    end,
})
_RunService.Heartbeat:Connect(function()
    local _Character3 = _LocalPlayer.Character

    if _Character3 then
        _Character3 = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
    end
    if _Character3 then
        if _Character3.WalkSpeed ~= u27 then
            _Character3.WalkSpeed = u27
        end
        if u23 then
            _Character3.Health = _Character3.MaxHealth

            _Character3:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
    end
end)
_RunService.RenderStepped:Connect(function()
    if u15 and u26 then
        local v56 = _Players:FindFirstChild(u26)

        if v56 and v56.Character then
            local _HumanoidRootPart2 = v56.Character:FindFirstChild('HumanoidRootPart')

            u40()

            if _HumanoidRootPart2 and u19 then
                u19.CFrame = _HumanoidRootPart2.CFrame * CFrame.new(0, 0, u7)
            end
        else
            return
        end
    else
        return
    end
end)
v1:Init()

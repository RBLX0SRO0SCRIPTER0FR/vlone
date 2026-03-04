
local v1 = getgenv()
local v2 = {}
local v3 = {
    Prediction = {
        Horizontal = {Amount = 0.14517672797},
        Vertical = {Amount = 0.07},
    },
    Offsets = {
        Fall = -0.28,
        Jump = 0.21,
    },
    Camera = {
        HitPart = 'HumanoidRootPart',
        Smoothness = 0.19,
    },
    Keybinds = {
        AimingKeybind = 'C',
    },
    AutoAir = {
        Enabled = true,
        Delay = 0.2,
    },
}

v2.Aiming = v3
v2.Cframe = {
    Enabled = true,
    Keybind = 'E',
}
v2.Macro = {
    Enabled = true,
    Keybind = 'Q',
}
v2.Resolver = {
    Enabled = true,
    Keybind = 'R',
}
v2.Safety = {AntiGroundShots = true}
v1.Veerve = v2

local _UserInputService = game:GetService('UserInputService')
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')

game:GetService('Workspace')
game:GetService('TweenService')

local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local u9 = false
local u10 = nil
local u11 = nil
local u12 = nil
local u13 = {}
local u14 = false
local u15 = true
local u16 = false

local function u17()
    u16 = not u16
    getgenv().Veerve.Resolver.Enabled = u16

    print('Resolver ' .. (u16 and 'enabled' or 'disabled'))
end
local function u25()
    if u16 then
        local v18 = _Players
        local v19, v20, v21 = pairs(v18:GetPlayers())

        while true do
            local v22

            v21, v22 = v19(v20, v21)

            if v21 == nil then
                break
            end
            if v22 ~= _LocalPlayer and v22.Character then
                local _HumanoidRootPart = v22.Character:FindFirstChild('HumanoidRootPart')
                local _Humanoid = v22.Character:FindFirstChild('Humanoid')

                if _HumanoidRootPart and _Humanoid then
                    _HumanoidRootPart.Velocity = _Humanoid.MoveDirection * 16
                    _HumanoidRootPart.AssemblyLinearVelocity = _Humanoid.MoveDirection * 16
                end
            end
        end
    end
end
local function u29()
    if u15 and (_LocalPlayer.Character and _LocalPlayer.Character.PrimaryPart) then
        local _CFrame = _CurrentCamera.CFrame
        local v27 = _CFrame.Position + _CFrame.LookVector * 100
        local v28 = Vector3.new(v27.x, _LocalPlayer.Character.PrimaryPart.Position.y, v27.z)

        _LocalPlayer.Character:SetPrimaryPartCFrame(CFrame.new(_LocalPlayer.Character.PrimaryPart.Position, v28))
    end
end

_RunService.RenderStepped:Connect(function()
    if getgenv().MacroActivated then
        u29()
    end
end)

getgenv().MacroActivated = false

local function u30()
    getgenv().MacroActivated = not getgenv().MacroActivated

    print('Macro ' .. (getgenv().MacroActivated and 'enabled' or 'disabled'))
end

getgenv().CFrameActivated = false

local function u34()
    if getgenv().CFrameActivated then
        local _Character = _LocalPlayer.Character

        if _Character and (_Character:FindFirstChild('HumanoidRootPart') and _Character:FindFirstChild('Humanoid')) then
            local _HumanoidRootPart2 = _Character.HumanoidRootPart
            local _MoveDirection = _Character.Humanoid.MoveDirection

            if _MoveDirection.Magnitude > 0 then
                _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame + _MoveDirection * 2
            end
        end
    end
end

_RunService.RenderStepped:Connect(function()
    if getgenv().CFrameActivated then
        u34()
    end
end)
_LocalPlayer.CharacterAdded:Connect(function(p35)
    p35:WaitForChild('Humanoid')
end)
_UserInputService.InputBegan:Connect(function(p36, p37)
    if not p37 then
        local v38 = Enum.KeyCode[getgenv().Veerve.Aiming.Keybinds.AimingKeybind]
        local v39 = Enum.KeyCode[getgenv().Veerve.Cframe.Keybind]
        local v40 = Enum.KeyCode[getgenv().Veerve.Macro.Keybind]

        if Enum.KeyCode[getgenv().Veerve.Resolver.Keybind] ~= p36.KeyCode then
            if p36.KeyCode ~= v38 then
                if p36.KeyCode ~= v39 then
                    if p36.KeyCode == v40 then
                        u30()
                    end
                else
                    getgenv().CFrameActivated = not getgenv().CFrameActivated

                    print('CFrame ' .. (getgenv().CFrameActivated and 'enabled' or 'disabled'))
                end
            else
                ToggleCamera()
            end
        else
            u17()
        end
    end
end)

function GetClosestPlayerToCenter()
    local _huge = math.huge
    local v42 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    local v43 = _Players
    local v44, v45, v46 = ipairs(v43:GetPlayers())
    local v47 = nil

    while true do
        local v48

        v46, v48 = v44(v45, v46)

        if v46 == nil then
            break
        end
        if v48 ~= _LocalPlayer and v48.Character and v48.Character:FindFirstChild('HumanoidRootPart') then
            local _Humanoid2 = v48.Character:FindFirstChild('Humanoid')
            local v50 = v48.Character:FindFirstChild(getgenv().Veerve.Aiming.Camera.HitPart)

            if v50 and (_Humanoid2 and _Humanoid2.Health > 0) then
                local v51, v52 = _CurrentCamera:WorldToViewportPoint(v50.Position)

                if v52 then
                    local _Magnitude = (Vector2.new(v51.X, v51.Y) - v42).Magnitude

                    if _Magnitude < _huge then
                        v47 = v48
                        _huge = _Magnitude
                    end
                end
            end
        end
    end

    return v47
end
function ToggleCamera()
    u9 = not u9
    u10 = u9 and GetClosestPlayerToCenter() or nil
end
function calculatePrediction(p54)
    local v55 = p54.Character:FindFirstChild(getgenv().Veerve.Aiming.Camera.HitPart)

    if not v55 then
        return 0, 0
    end

    local _Velocity = v55.Velocity
    local _Magnitude2 = (_CurrentCamera.CFrame.Position - v55.Position).Magnitude

    return getgenv().Veerve.Aiming.Prediction.Horizontal.Auto and getgenv().Veerve.Aiming.Prediction.Horizontal.Amount + _Magnitude2 / 1000 * (Vector3.new(_Velocity.X, 0, _Velocity.Z).Magnitude / 50) or getgenv().Veerve.Aiming.Prediction.Horizontal.Amount, getgenv().Veerve.Aiming.Prediction.Vertical.Auto and getgenv().Veerve.Aiming.Prediction.Vertical.Amount + _Magnitude2 / 1000 * (math.abs(_Velocity.Y) / 30) or getgenv().Veerve.Aiming.Prediction.Vertical.Amount
end
function getHitPart(p58)
    local _Character2 = p58.Character

    if _Character2 then
        _Character2 = p58.Character:FindFirstChild(getgenv().Veerve.Aiming.Camera.HitPart)
    end

    return _Character2
end
function tool_activated()
    local v60 = u9 and (u10 and (u10.Character and (u11 and u10.Character[getgenv().Veerve.Aiming.Camera.HitPart])))

    if v60 then
        local _Position = v60.Position
        local v62 = {
            unpack(u13),
        }
        local v63, v64 = calculatePrediction(u10)
        local v65 = _Position + Vector3.new(v60.Velocity.X * v63, v60.Velocity.Y * v64, v60.Velocity.Z * v63)
        local _Humanoid3 = u10.Character:FindFirstChild('Humanoid')

        if _Humanoid3 then
            local v67 = _Humanoid3:GetState()

            if v67 ~= Enum.HumanoidStateType.Freefall then
                if v67 == Enum.HumanoidStateType.FallingDown then
                    v65 = v65 + Vector3.new(0, getgenv().Veerve.Aiming.Offsets.Fall, 0)
                end
            else
                v65 = v65 + Vector3.new(0, getgenv().Veerve.Aiming.Offsets.Jump, 0)
            end
        end

        local v68 = u12

        if typeof(v62[u12]) ~= 'Vector3' or not v65 then
            v65 = CFrame.new(v65)
        end

        v62[v68] = v65

        u11:FireServer(unpack(v62))
    end
end
function handle_character_added(p69)
    p69.ChildAdded:Connect(function(p70)
        if p70:IsA('Tool') then
            p70.Activated:Connect(tool_activated)
        end
    end)
end

_LocalPlayer.CharacterAdded:Connect(handle_character_added)

if _LocalPlayer.Character then
    handle_character_added(_LocalPlayer.Character)
end

_RunService.RenderStepped:Connect(function()
    local v71 = u9 and (u10 and getHitPart(u10))

    if v71 then
        local v72, v73 = calculatePrediction(u10)
        local v74 = v71.Position + Vector3.new(v71.Velocity.X * v72, v71.Velocity.Y * v73, v71.Velocity.Z * v72)
        local _Humanoid4 = u10.Character:FindFirstChild('Humanoid')

        if _Humanoid4 then
            local v76 = _Humanoid4:GetState()

            if v76 ~= Enum.HumanoidStateType.Freefall then
                if v76 == Enum.HumanoidStateType.FallingDown then
                    v74 = v74 + Vector3.new(0, getgenv().Veerve.Aiming.Offsets.Fall, 0)
                end
            else
                v74 = v74 + Vector3.new(0, getgenv().Veerve.Aiming.Offsets.Jump, 0)
            end
        end

        _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(CFrame.new(_CurrentCamera.CFrame.Position, v74), getgenv().Veerve.Aiming.Camera.Smoothness)
    end
end)
_RunService.Heartbeat:Connect(function()
    if u9 and (u10 and (u10.Character and getgenv().Veerve.Aiming.AutoAir.Enabled)) then
        local _Humanoid5 = u10.Character:FindFirstChild('Humanoid')
        local _Character3 = _LocalPlayer.Character

        if _Character3 then
            _Character3 = _LocalPlayer.Character:FindFirstChildOfClass('Tool')
        end
        if _Humanoid5 and (_Character3 and _Humanoid5:GetState() == Enum.HumanoidStateType.Freefall) then
            if not u14 then
                u14 = true

                task.wait(getgenv().Veerve.Aiming.AutoAir.Delay)
                _Character3:Activate()
            end
        else
            u14 = false
        end
    end
end)
_RunService.Heartbeat:Connect(function()
    if getgenv().Veerve.Safety.AntiGroundShots then
        local _Character4 = _LocalPlayer.Character

        if _Character4 and _Character4:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart3 = _Character4.HumanoidRootPart

            if _HumanoidRootPart3.Velocity.Y == 0 then
                _HumanoidRootPart3.Position = _HumanoidRootPart3.Position + Vector3.new(0, 0.05, 0)

                task.wait(0.05)

                _HumanoidRootPart3.Position = _HumanoidRootPart3.Position - Vector3.new(0, 0.05, 0)
            end
        end
    end
end)
_RunService.Heartbeat:Connect(function()
    if getgenv().Veerve.Resolver.Enabled then
        u25()
    end
end)

local v81 = _LocalPlayer
local v82 = _LocalPlayer.FindFirstChild(v81, 'PlayerGui')
local _CameraUI = v82:FindFirstChild('CameraUI')

if not _CameraUI then
    _CameraUI = Instance.new('ScreenGui')
    _CameraUI.Name = 'CameraUI'
    _CameraUI.ResetOnSpawn = false
    _CameraUI.Parent = v82
end

local function v90(p84, p85, p86, p87)
    if not _CameraUI:FindFirstChild(p84) then
        local _TextButton = Instance.new('TextButton')

        _TextButton.Parent = _CameraUI
        _TextButton.Name = p84
        _TextButton.Size = UDim2.new(0, 120, 0, 40)
        _TextButton.Position = p86
        _TextButton.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
        _TextButton.BackgroundTransparency = 0.2
        _TextButton.Text = p85
        _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.Font = Enum.Font.GothamSemibold
        _TextButton.TextSize = 18
        _TextButton.Draggable = true
        _TextButton.Active = true

        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0, 10)
        _UICorner.Parent = _TextButton

        _TextButton.MouseButton1Click:Connect(p87)
    end
end

local v91 = _CameraUI

if not _CameraUI.FindFirstChild(v91, 'CameraButton') then
    local _ImageButton = Instance.new('ImageButton')

    _ImageButton.Parent = _CameraUI
    _ImageButton.Name = 'CameraButton'
    _ImageButton.Size = UDim2.new(0, 100, 0, 100)
    _ImageButton.Position = UDim2.new(0.5, -50, 0.3, 0)
    _ImageButton.Image = 'rbxassetid://113171124457757'
    _ImageButton.Draggable = true
    _ImageButton.BackgroundTransparency = 1

    _ImageButton.MouseButton1Click:Connect(ToggleCamera)
end

v90('CFrameButton', 'CFrame: OFF', UDim2.new(0.5, -50, 0.5, 0), function()
    getgenv().CFrameActivated = not getgenv().CFrameActivated

    local _CFrameButton = _CameraUI:FindFirstChild('CFrameButton')

    if _CFrameButton then
        _CFrameButton.Text = getgenv().CFrameActivated and 'CFrame: ON' or 'CFrame: OFF'
    end
end)
v90('ResolverButton', 'Resolver: OFF', UDim2.new(0.5, -50, 0.6, 0), function()
    u17()

    local _ResolverButton = _CameraUI:FindFirstChild('ResolverButton')

    if _ResolverButton then
        _ResolverButton.Text = getgenv().Veerve.Resolver.Enabled and 'Resolver: ON' or 'Resolver: OFF'
    end
end)
v90('MacroButton', 'Macro: OFF', UDim2.new(0.5, -50, 0.7, 0), function()
    u30()

    local _MacroButton = _CameraUI:FindFirstChild('MacroButton')

    if _MacroButton then
        _MacroButton.Text = getgenv().MacroActivated and 'Macro: ON' or 'Macro: OFF'
    end
end)

local v96 = getrawmetatable(game)
local ___namecall = v96.__namecall

setreadonly(v96, false)

v96.__namecall = newcclosure(function(p98, ...)
    local v99 = {...}
    local v100 = getnamecallmethod()

    if u9 and (not checkcaller() and v100 == 'FireServer') then
        local v101, v102, v103 = pairs(v99)

        while true do
            local v104

            v103, v104 = v101(v102, v103)

            if v103 == nil then
                break
            end
            if typeof(v104) == 'Vector3' or typeof(v104) == 'CFrame' then
                u11 = p98
                u12 = v103
                u13 = v99
            end
        end
    end

    return ___namecall(p98, ...)
end)

setreadonly(v96, true)

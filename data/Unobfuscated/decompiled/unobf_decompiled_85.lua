
local _ScreenGui = Instance.new('ScreenGui')
local _TextButton = Instance.new('TextButton')
local _UICorner = Instance.new('UICorner')
local _TextButton2 = Instance.new('TextButton')
local _UICorner2 = Instance.new('UICorner')

_ScreenGui.Parent = game.CoreGui
_TextButton.Parent = _ScreenGui
_TextButton.BackgroundColor3 = Color3.fromRGB(208, 210, 255)
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.729714751, 0, 0.0506775081, 0)
_TextButton.Size = UDim2.new(0.0604508184, 0, 0.0995934978, 0)
_TextButton.AutoButtonColor = false
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'Emote dash'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
_TextButton.TextWrapped = true
_TextButton.Draggable = true
_UICorner.Parent = _TextButton
_UICorner.CornerRadius = UDim.new(0, 8)

if getgenv().EmoteDashButton == nil then
    getgenv().EmoteDashButton = true
end

_TextButton.Visible = getgenv().EmoteDashButton
getgenv().Keybind = getgenv().Keybind or 'E'
getgenv().M1ResetMethod = getgenv().M1ResetMethod or 3

local u6 = 140
local u7 = 0.2
local u8 = 0.14
local _LocalPlayer = game.Players.LocalPlayer
local u10 = nil
local u11 = nil
local u12 = nil
local u13 = nil
local u14 = nil

local function v16(p15)
    u10 = p15
    u11 = u10:WaitForChild('Humanoid')
    u12 = u10:WaitForChild('HumanoidRootPart')
    u13 = u11:FindFirstChildOfClass('Animator')
    u14 = u10:WaitForChild('Communicate')
end

v16(_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait())
_LocalPlayer.CharacterAdded:Connect(v16)

local _VirtualInputManager = game:GetService('VirtualInputManager')
local u18 = false

local function u20()
    if not u18 then
        u18 = true

        u14:FireServer(unpack({
            {
                Goal = 'Emote',
                Emote = 'Crush',
            },
        }))
        task.wait(0.1)
        _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
        task.wait(0.3)
        u11:ChangeState(Enum.HumanoidStateType.Jumping)
        task.wait(0.2)

        local v19 = u12.CFrame.LookVector * u6

        u12.AssemblyLinearVelocity = Vector3.new(v19.X, u12.AssemblyLinearVelocity.Y, v19.Z)

        task.wait(0.5)

        u18 = false
    end
end

_TextButton.MouseButton1Click:Connect(u20)
game:GetService('UserInputService').InputBegan:Connect(function(p21, p22)
    if not p22 and p21.KeyCode == Enum.KeyCode[getgenv().Keybind] then
        u20()
    end
end)

_TextButton2.Parent = _ScreenGui
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 102, 102)
_TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.629714751, 0, 0.0506775081, 0)
_TextButton2.Size = UDim2.new(0.0604508184, 0, 0.0995934978, 0)
_TextButton2.AutoButtonColor = false
_TextButton2.Text = 'M1 reset'
_TextButton2.Font = Enum.Font.SourceSans
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextScaled = true
_TextButton2.TextWrapped = true
_TextButton2.Draggable = true
_UICorner2.Parent = _TextButton2
_UICorner2.CornerRadius = UDim.new(0, 8)

local function u29()
    local v23 = u13
    local v24, v25, v26 = ipairs(v23:GetPlayingAnimationTracks())

    while true do
        local u27

        v26, u27 = v24(v25, v26)

        if v26 == nil then
            break
        end
        if u27.Animation.AnimationId == 'rbxassetid://10480793962' or u27.Animation.AnimationId == 'rbxassetid://10480796021' then
            local v28 = u27.Length - u27.TimePosition

            if u7 < v28 then
                task.delay(v28 - u7, function()
                    if u27.IsPlaying then
                        u27:Stop()
                    end
                end)
            end
        end
    end
end
local function u35()
    local _Animation = Instance.new('Animation')

    _Animation.AnimationId = 'rbxassetid://10480793962'

    local u31 = u13:LoadAnimation(_Animation)
    local v32 = u31

    u31.Play(v32)

    local v33 = u12.CFrame.RightVector * 205

    wait(0.1)

    u12.AssemblyLinearVelocity = Vector3.new(v33.X, u12.AssemblyLinearVelocity.Y, v33.Z)

    local v34 = {
        {
            Dash = Enum.KeyCode.D,
            Key = Enum.KeyCode.Q,
            Goal = 'KeyPress',
        },
    }

    u14:FireServer(unpack(v34))
    task.delay(u31.Length, function()
        u31:Stop()
        _Animation:Destroy()
    end)
end

if getgenv().M1ResetMethod ~= 1 then
    if getgenv().M1ResetMethod ~= 2 then
        if getgenv().M1ResetMethod == 3 then
            _TextButton2.Visible = false

            local u36 = nil

            u36 = hookmetamethod(game, '__namecall', newcclosure(function(...)
                local v37 = ...
                local v38 = {
                    select(2, ...),
                }

                if not u10 or u10:FindFirstChild('Ragdoll') then
                    return u36(...)
                end
                if rawequal(v37, u14) and (getnamecallmethod():gsub('^%a', string.upper) == 'FireServer' and (#v38 == 1 and (typeof(v38) == 'table' and (v38[1].Dash and (v38[1].Dash.Name == 'A' or v38[1].Dash.Name == 'D'))))) then
                    task.wait(u8)
                end

                return u36(...)
            end))

            local u39 = cloneref(game:GetService('UserInputService'))

            u39.InputBegan:Connect(function(p40, p41)
                if not p41 then
                    if p40.KeyCode.Name == 'Q' and ((not (u39:IsKeyDown(Enum.KeyCode.W) or (u39:IsKeyDown(Enum.KeyCode.A) or (u39:IsKeyDown(Enum.KeyCode.D) or u39:IsKeyDown(Enum.KeyCode.S)))) or u39:IsKeyDown(Enum.KeyCode.W)) and u14) then
                        u14:FireServer({
                            Dash = Enum.KeyCode.W,
                            Goal = 'KeyPress',
                            Key = Enum.KeyCode.Q,
                        })
                    end
                end
            end)
        end
    else
        _TextButton2.Visible = true

        _TextButton2.MouseButton1Click:Connect(function()
            if u13 and u12 then
                u35()
            end
        end)
    end
else
    _TextButton2.Visible = false

    game:GetService('RunService').Heartbeat:Connect(function()
        if u13 then
            u29()
        end
    end)
end

game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Script Loaded',
    Text = 'Made by Notpaki',
    Duration = 2.5,
})

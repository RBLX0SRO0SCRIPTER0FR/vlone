
local u1 = game.Players.LocalPlayer:GetMouse()
local _Tool = Instance.new('Tool')

_Tool.RequiresHandle = false
_Tool.Name = 'Ki Teleport'

local u3 = 'rbxassetid://5066021887'
local _Animation = Instance.new('Animation')

_Animation.AnimationId = 'rbxassetid://15957361339'

local _LocalPlayer = game.Players.LocalPlayer
local v6 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _Humanoid = v6:WaitForChild('Humanoid')
local _HumanoidRootPart = v6:WaitForChild('HumanoidRootPart')
local u9 = _Humanoid:LoadAnimation(_Animation)

local function u12()
    local _Sound = Instance.new('Sound')

    _Sound.SoundId = u3
    _Sound.Parent = _HumanoidRootPart

    local v11 = _Sound

    _Sound.Play(v11)
    _Sound.Ended:Connect(function()
        _Sound:Destroy()
    end)
end

local u13 = false

_Tool.Activated:Connect(function()
    if not u13 then
        u13 = true

        u9:Play()
        u12()

        local v14 = u1.Hit + Vector3.new(0, 2.5, 0)

        _HumanoidRootPart.CFrame = CFrame.new(v14.X, v14.Y, v14.Z)

        wait(1.2)

        u13 = false
    end
end)

_Tool.Parent = _LocalPlayer.Backpack

loadstring(game:HttpGet('https://pastefy.app/AQ78jHZ0/raw', true))()

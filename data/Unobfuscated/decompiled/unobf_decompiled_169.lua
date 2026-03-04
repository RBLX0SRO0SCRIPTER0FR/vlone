
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Players = game:GetService('Players')
local _TweenService = game:GetService('TweenService')
local _CreateLog = _ReplicatedStorage.GunEngineAssets.KillLogFolder.CreateLog
local _KillFeed = _Players.LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('Kill Feed')
local _List = _KillFeed:WaitForChild('List')
local _Template = _KillFeed:WaitForChild('Template')
local u8 = require(_ReplicatedStorage.KillFeed:WaitForChild('Settings'))

local function u24(p9)
    p9.Position = UDim2.new(1, 0, p9.Position.Y.Scale, p9.Position.Y.Offset)
    p9.BackgroundTransparency = 1

    local v10, v11, v12 = ipairs(p9:GetDescendants())
    local v13 = 0.3
    local v14 = 5

    while true do
        local v15

        v12, v15 = v10(v11, v12)

        if v12 == nil then
            break
        end
        if v15:IsA('TextLabel') then
            v15.TextTransparency = 1
        elseif v15:IsA('ImageLabel') then
            v15.ImageTransparency = 1
        end
    end

    p9.Visible = true

    _TweenService:Create(p9, TweenInfo.new(v13), {
        Position = UDim2.new(0, 0, p9.Position.Y.Scale, p9.Position.Y.Offset),
        BackgroundTransparency = 0,
    }):Play()

    local v16, v17, v18 = ipairs(p9:GetDescendants())

    while true do
        local v19

        v18, v19 = v16(v17, v18)

        if v18 == nil then
            break
        end
        if v19:IsA('TextLabel') then
            _TweenService:Create(v19, TweenInfo.new(v13), {TextTransparency = 0}):Play()
        elseif v19:IsA('ImageLabel') then
            _TweenService:Create(v19, TweenInfo.new(v13), {ImageTransparency = 0}):Play()
        end
    end

    task.wait(v14)

    local v20, v21, v22 = ipairs(p9:GetDescendants())

    while true do
        local v23

        v22, v23 = v20(v21, v22)

        if v22 == nil then
            break
        end
        if v23:IsA('TextLabel') then
            _TweenService:Create(v23, TweenInfo.new(v13), {TextTransparency = 1}):Play()
        elseif v23:IsA('ImageLabel') then
            _TweenService:Create(v23, TweenInfo.new(v13), {ImageTransparency = 1}):Play()
        end
    end

    _TweenService:Create(p9, TweenInfo.new(v13), {BackgroundTransparency = 1}):Play()
    task.wait(v13)
    p9:Destroy()
end

_CreateLog.OnClientEvent:Connect(function(p25, p26, p27)
    local v28 = _Template:Clone()

    v28.Killer.Text = p25
    v28.Target.Text = p26
    v28.Parent = _List
    v28.Killer.TextColor3 = Color3.fromRGB(255, 60, 60)
    v28.Target.TextColor3 = Color3.fromRGB(60, 150, 255)

    local v29 = tostring(p27)

    v28.Weapon.Text = u8.GetWeaponText(v29)
    v28.Weapon.TextColor3 = Color3.fromRGB(255, 255, 255)

    u24(v28)
end)

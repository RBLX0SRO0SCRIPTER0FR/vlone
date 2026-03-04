
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _Ftap = v1:CreateWindow('Ftap')

game:GetService('UserInputService')

local _Workspace = game:GetService('Workspace')
local _Debris = game:GetService('Debris')
local u5 = 'FlingVelocity'
local u6 = true
local u7 = 850

_Ftap:AddToggle({
    text = 'Super Fling',
    flag = 'SuperFling',
    callback = function(p8)
        u6 = p8

        print('Super Fling:', p8)
    end,
})
_Ftap:AddSlider({
    text = 'Fling Strength',
    flag = 'FlingStrength',
    min = 0,
    max = 1000,
    value = u7,
    callback = function(p9)
        u7 = p9

        print('Strength set to:', p9)
    end,
})
_Ftap:AddLabel({
    text = 'Youtube: R Scripter',
    type = 'label',
})
v1:Init()
_Workspace.ChildAdded:Connect(function(p10)
    if p10.Name == 'GrabParts' then
        local v11, v12 = pcall(function()
            return p10:WaitForChild('GrabPart', 2):WaitForChild('WeldConstraint', 2).Part1
        end)

        if not (v11 and v12) then
            return
        end

        local _BodyVelocity = Instance.new('BodyVelocity')

        _BodyVelocity.Name = u5
        _BodyVelocity.Parent = v12

        local u14 = nil

        u14 = p10:GetPropertyChangedSignal('Parent'):Connect(function()
            if p10.Parent == nil then
                if u6 then
                    print('Launched with power:', u7)

                    _BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                    _BodyVelocity.Velocity = workspace.CurrentCamera.CFrame.LookVector * u7

                    _Debris:AddItem(_BodyVelocity, 1)
                else
                    _BodyVelocity.MaxForce = Vector3.new(0, 0, 0)

                    _Debris:AddItem(_BodyVelocity, 1)
                    print('Launch cancelled')
                end
                if u14 then
                    u14:Disconnect()
                end
            end
        end)
    end
end)

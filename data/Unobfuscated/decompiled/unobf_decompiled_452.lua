
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players.LocalPlayer

_LocalPlayer.Archivable = true

local u4 = {
    'HumanoidRootPart',
    'Head',
    'Left Arm',
    'Right Arm',
    'Left Leg',
    'Right Leg',
    'LeftUpperArm',
    'RightUpperArm',
    'LeftLowerArm',
    'RightLowerArm',
    'LeftHand',
    'RightHand',
    'LeftUpperLeg',
    'RightUpperLeg',
    'LeftLowerLeg',
    'RightLowerLeg',
    'LeftFoot',
    'RightFoot',
}

local function u11(p5)
    if p5 then
        local _Part = Instance.new('Part')

        _Part.Name = p5.Name .. '_ServerSim'
        _Part.Size = p5.Size
        _Part.Anchored = true
        _Part.CanCollide = false
        _Part.Transparency = 1
        _Part.CFrame = p5.CFrame
        _Part.Parent = workspace

        local _SelectionBox = Instance.new('SelectionBox')

        _SelectionBox.Adornee = _Part
        _SelectionBox.Color3 = Color3.fromRGB(255, 0, 0)
        _SelectionBox.LineThickness = 0.05
        _SelectionBox.Parent = _Part

        local u8 = {}
        local u9 = nil

        u9 = _RunService.Heartbeat:Connect(function(p10)
            if p5 and p5.Parent then
                table.insert(u8, p5.CFrame)

                if math.floor(0.2 / p10) < #u8 then
                    _Part.CFrame = table.remove(u8, 1)
                end
            else
                _Part:Destroy()

                if u9 then
                    u9:Disconnect()
                end
            end
        end)

        return _Part
    end
end
local function u22()
    local _Character = _LocalPlayer.Character

    if _Character then
        local v13, v14, v15 = ipairs(workspace:GetChildren())

        while true do
            local v16

            v15, v16 = v13(v14, v15)

            if v15 == nil then
                break
            end
            if v16:IsA('Part') and v16.Name:match('_ServerSim$') then
                v16:Destroy()
            end
        end

        local v17, v18, v19 = ipairs(u4)

        while true do
            local v20

            v19, v20 = v17(v18, v19)

            if v19 == nil then
                break
            end

            local v21 = _Character:FindFirstChild(v20)

            if v21 and v21:IsA('BasePart') then
                u11(v21)
            end
        end
    end
end

if _LocalPlayer.Character then
    u22()
end

_LocalPlayer.CharacterAdded:Connect(function()
    _LocalPlayer.Character:WaitForChild('HumanoidRootPart', 3)
    task.wait(0.2)
    u22()
end)

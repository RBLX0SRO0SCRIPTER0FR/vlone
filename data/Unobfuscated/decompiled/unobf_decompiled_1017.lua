
game:GetService('StarterGui'):SetCore('DevConsoleVisible', true)
warn('Exed')

local u1 = {}

local function v6(p2)
    if u1[p2] then
        u1[p2].iteration = u1[p2].iteration + 1

        local _time = u1[p2].time
        local _iteration = u1[p2].iteration
        local _ProfilesdResult016f = string.format('Profile %s %d Result: %0.16f', p2, _iteration, os.clock() - _time)

        print(_ProfilesdResult016f)
    end
end

(function(p7)
    u1[p7] = {
        time = os.clock(),
        iteration = 0,
    }
end)('init')

local _Workspace = game:GetService('Workspace')
local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = _Workspace.CurrentCamera
local _Balls = _Workspace:WaitForChild('Balls')

getgenv().Signal = Signal or {}

function chooseNewFocusedBall()
    local v14 = _Workspace.Balls:GetChildren()
    local v15, v16, v17 = ipairs(v14)

    while true do
        local v18

        v17, v18 = v15(v16, v17)

        if v17 == nil then
            break
        end
        if v18:GetAttribute('realBall') ~= nil and v18:GetAttribute('realBall') == true then
            focusedBall = v18

            break
        end
        if v18:GetAttribute('target') ~= nil then
            focusedBall = v18

            break
        end
    end

    return focusedBall
end
function playerPoints()
    local v19 = _Players
    local v20, v21, v22 = pairs(v19:GetPlayers())
    local v23 = {}

    while true do
        local v24

        v22, v24 = v20(v21, v22)

        if v22 == nil then
            break
        end

        local v25 = tostring(v24.UserId)
        local _Character = v24.Character

        if _Character then
            _Character = v24.Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character and (v24 ~= _LocalPlayer and _Character.Transparency < 1) then
            v23[v25] = _CurrentCamera:WorldToScreenPoint(_Character.Position)
        end
    end

    return v23
end
function parry()
    if _LocalPlayer.Character then
        local _ParryAttempt = game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('ParryAttempt')
        local v28 = _CurrentCamera:WorldToScreenPoint(_LocalPlayer.Character.HumanoidRootPart.Position)
        local v29 = {
            0.5,
            CFrame.new(-283.473907, 85.2907715, 98.7757187, -0.998054981, -0.0613930821, -0.0108252643, 1.8098500499999999e-10, 0.173648283, -0.98480773, 0.0623401701, -0.982892275, -0.173310533) or _Workspace.CurrentCamera.CFrame,
            playerPoints(),
            {
                v28.X,
                v28.Y,
            },
        }

        _ParryAttempt:FireServer(unpack(v29))
    end
end

local u30 = false

function visualizeRange(p31)
    local _Character2 = _LocalPlayer.Character

    if _Character2 then
        _Character2 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
    end
    if _Character2 then
        _Character2:FindFirstChild('VisualPosition')
        _Character2:FindFirstChild('VisualOrientation')

        local _Visualizer = _Character2:FindFirstChild('Visualizer')

        if p31 then
            if not _Visualizer then
                _Visualizer = Instance.new('Part')
                _Visualizer.Name = 'Visualizer'
                _Visualizer.Shape = Enum.PartType.Ball
                _Visualizer.Material = Enum.Material.SmoothPlastic
                _Visualizer.CanCollide = false
                _Visualizer.Color = Color3.new(0, 1, 0)
                _Visualizer.Transparency = 0.99
                _Visualizer.Size = Vector3.new(0, 0, 0)
                _Visualizer.Anchored = true
                _Visualizer.Parent = _Character2
            end

            _Visualizer.Size = Vector3.new(p31, p31, p31)

            return {
                Hide = function()
                    _Visualizer.Transparency = 1
                end,
                Show = function()
                    _Visualizer.Transparency = 0.99
                end,
                Update = function()
                    _Visualizer.Position = _Character2.Position
                end,
            }
        end
    end
end
function isDirected(p34, p35)
    return (p35.Position - p34.Position).Unit:Dot(p34.Velocity.Unit) > 0
end

local u36 = nil
local u37 = nil

function calculate(p38, p39)
    if isDirected(p38, p39) then
        local _Magnitude = (p38.Position - p39.Position).Magnitude
        local v41 = p38.Velocity.Magnitude * 1.025 * 0.5
        local v42 = _Magnitude - v41
        local v43 = visualizeRange(v41 + 25)

        v43:Update()
        v43:Show()

        if v42 <= 5 then
            return true, v43
        end
        if u37 and u37 - os.clock() >= 0.25 then
            u37 = nil

            return true, v43
        end
        if u36 ~= _Magnitude or u37 then
            if u36 ~= _Magnitude then
                u37 = nil
            end
        else
            u37 = os.clock()
        end

        u36 = _Magnitude
    end

    return false
end

local u44 = nil

function foreach(_)
    local u45 = chooseNewFocusedBall()

    if u45 then
        if u44 then
            u44:Disconnect()
        end

        u44 = u45:GetAttributeChangedSignal('target'):Connect(function()
            local _Character3 = _LocalPlayer.Character

            if _Character3 then
                _Character3 = _LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid')
            end

            local _RootPart = _Character3.RootPart
            local u48 = nil

            u48 = _RunService.Stepped:Connect(function()
                if u45 and (u45:GetAttribute('target') == _LocalPlayer.Name and _LocalPlayer.Character.Parent.Name == 'Alive') then
                    if not u30 then
                        local v49, v50 = calculate(u45, _RootPart)

                        if v49 then
                            local v51 = os.clock()

                            parry()

                            u30 = true

                            repeat
                                _RunService.Heartbeat:Wait()
                            until os.clock() - v51 >= 1.25 or not _Character3 or _LocalPlayer.Character:FindFirstChild('ParryHighlight')

                            u30 = false

                            v50:Hide()
                            u48:Disconnect()
                        end
                    end
                else
                    u48:Disconnect()
                end
            end)
        end)
    end
end

parry()

function Init()
    _Balls.ChildAdded:Connect(foreach)

    local v52 = _Balls
    local v53, v54, v55 = pairs(v52:GetChildren())

    while true do
        local v56

        v55, v56 = v53(v54, v55)

        if v55 == nil then
            break
        end

        foreach(v56)
    end
end

Init()
v6('init')

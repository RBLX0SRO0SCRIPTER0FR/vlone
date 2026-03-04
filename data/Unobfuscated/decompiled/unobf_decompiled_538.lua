
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _PeakEvolution = v1:CreateWindow('Peak Evolution')
local v3, v4, v5 = pairs(workspace.Stage:GetDescendants())
local u6 = {}
local u7 = {}

while true do
    local v8

    v5, v8 = v3(v4, v5)

    if v5 == nil then
        break
    end
    if v8.Name == 'monsterHp' and not u6[v8.Parent.Parent.Name] then
        u6[v8.Parent.Parent.Name] = true

        table.insert(u7, v8.Parent.Parent.Name)
    end
end

table.sort(u7)

local u10 = _PeakEvolution:AddList({
    text = 'Select Mob',
    flag = 'mob_list',
    value = '==Select Mob==',
    values = u7,
    callback = function(p9)
        mobsname = p9
    end,
})

_PeakEvolution:AddButton({
    text = 'Update Mobs',
    flag = 'update_mobs_button',
    callback = function()
        u7 = {}
        u6 = {}

        local v11, v12, v13 = pairs(workspace.Stage:GetDescendants())

        while true do
            local v14

            v13, v14 = v11(v12, v13)

            if v13 == nil then
                break
            end
            if v14.Name == 'monsterHp' and not u6[v14.Parent.Parent.Name] then
                u6[v14.Parent.Parent.Name] = true

                table.insert(u7, v14.Parent.Parent.Name)
            end
        end

        table.sort(u7)

        u10.values = u7

        local v15, v16, v17 = pairs(u10.mainHolder:FindFirstChild('ScrollingFrame'):GetChildren())

        while true do
            local v18

            v17, v18 = v15(v16, v17)

            if v17 == nil then
                break
            end
            if v18:IsA('TextLabel') then
                v18:Destroy()
            end
        end

        u10.value = '==Select Mob=='

        local v19, v20, v21 = ipairs(u7)

        while true do
            local v22

            v21, v22 = v19(v20, v21)

            if v21 == nil then
                break
            end

            u10:AddValue(v22)
        end

        u10:SetValue('==Select Mob==')
    end,
})
_PeakEvolution:AddToggle({
    text = 'Auto Mobs (Select)',
    flag = 'toggle',
    state = false,
    callback = function(p23)
        _G.AtMobs = p23

        print('AtMobs: ', p23)

        if p23 then
            AtMobs()
        end
    end,
})

function AtMobs()
    spawn(function()
        _G.AtMobs = true

        while _G.AtMobs do
            wait()
            pcall(function()
                local _LocalPlayer = game:GetService('Players').LocalPlayer

                local function v32()
                    local _huge = math.huge
                    local v26, v27, v28 = pairs(workspace.Stage:GetDescendants())
                    local v29 = nil

                    while true do
                        local v30

                        v28, v30 = v26(v27, v28)

                        if v28 == nil then
                            break
                        end
                        if v30.Name == 'monsterHp' and (v30.Enabled == true and v30.Parent.Parent.Name == mobsname) then
                            local v31 = _LocalPlayer:DistanceFromCharacter(v30.Parent.CFrame.p)

                            if v31 < _huge then
                                v29 = v30
                                _huge = v31
                            end
                        end
                    end

                    return v29
                end

                repeat
                    task.wait()

                    _LocalPlayer.Character:FindFirstChildOfClass('Humanoid').RootPart.CFrame = v32().Parent.CFrame * CFrame.new(0, 5, 0)
                until _G.AtMobs == false

                wait()
            end)
        end
    end)
end

_PeakEvolution:AddToggle({
    text = 'Auto Mobs (Nearest)',
    flag = 'toggle',
    state = false,
    callback = function(p33)
        _G.AtMobs2 = p33

        print('AtMobs2: ', p33)

        if p33 then
            AtMobs2()
        end
    end,
})

function AtMobs2()
    spawn(function()
        _G.AtMobs2 = true

        while _G.AtMobs2 do
            wait()
            pcall(function()
                local _LocalPlayer2 = game:GetService('Players').LocalPlayer

                local function v42()
                    local _huge2 = math.huge
                    local v36, v37, v38 = pairs(workspace.Stage:GetDescendants())
                    local v39 = nil

                    while true do
                        local v40

                        v38, v40 = v36(v37, v38)

                        if v38 == nil then
                            break
                        end
                        if v40.Name == 'monsterHp' and v40.Enabled == true then
                            local v41 = _LocalPlayer2:DistanceFromCharacter(v40.Parent.CFrame.p)

                            if v41 < _huge2 then
                                v39 = v40
                                _huge2 = v41
                            end
                        end
                    end

                    return v39
                end

                repeat
                    task.wait()

                    _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid').RootPart.CFrame = v42().Parent.CFrame * CFrame.new(0, 5, 0)
                until _G.AtMobs2 == false

                wait(0.5)
            end)
        end
    end)
end

_PeakEvolution:AddToggle({
    text = 'Auto Boss',
    flag = 'toggle',
    state = false,
    callback = function(p43)
        _G.Boss = p43

        print('Boss: ', p43)

        if p43 then
            Boss()
        end
    end,
})

function Boss()
    spawn(function()
        _G.Boss = true

        while _G.Boss do
            wait()
            pcall(function()
                task.wait()

                local v44, v45, v46 = pairs(workspace.Stage:GetDescendants())

                if v47.Name == 'HumanoidRootPart' and (not v47:FindFirstChild('monsterHp') and v47.Parent.Parent.Name == 'monster') then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v47.CFrame * CFrame.new(0, 0, 5)
                end

                local v47

                v46, v47 = v44(v45, v46)

                if v46 ~= nil then
                else
                end
                if _G.Boss == false then
                    wait(0.5)

                    return
                end
            end)
        end
    end)
end

_PeakEvolution:AddSlider({
    text = 'Walk Speed',
    flag = 'slider1',
    value = 16,
    min = 16,
    max = 100,
    callback = function(p48)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p48
    end,
})
_PeakEvolution:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()

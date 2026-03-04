
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _StealaBrainrotMOD = v1:CreateWindow('Steal a Brainrot MOD')

getgenv().yourTycoon = nil

local v3 = workspace.Plots:GetDescendants()
local v4, v5, v6 = pairs(v3)

while true do
    local v7

    v6, v7 = v4(v5, v6)

    if v6 == nil then
        break
    end
    if v7.Name == 'YourBase' and v7.Enabled == true then
        getgenv().yourTycoon = v7.Parent.Parent
    end
end

_StealaBrainrotMOD:AddToggle({
    text = 'Steal Best in Server',
    flag = 'toggle',
    state = false,
    callback = function(p8)
        _G.Steal = p8

        print('Steal: ', p8)

        if p8 then
            Steal()
        end
    end,
})

function Steal()
    spawn(function()
        _G.Steal = true

        while _G.Steal do
            wait()
            pcall(function()
                local _LocalPlayer = game:GetService('Players').LocalPlayer
                local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                local v11 = -math.huge
                local v12, v13, v14 = pairs(workspace.Plots:GetDescendants())

                local function v18(p15)
                    local _s = p15:upper():gsub('[$,\u{e0}\u{b8}\u{bf}%s]', '')
                    local v17 = tonumber(_s:match('%d+%.?%d*'))

                    if v17 then
                        if _s:find('K') then
                            return v17 * 1000
                        elseif _s:find('M') then
                            return v17 * 1000000
                        elseif _s:find('B') then
                            return v17 * 1000000000
                        elseif v17 >= 1000 then
                            return v17
                        else
                            return nil
                        end
                    else
                        return nil
                    end
                end

                local v19 = nil
                local v20 = nil

                while true do
                    local u21

                    v14, u21 = v12(v13, v14)

                    if v14 == nil then
                        break
                    end

                    local v22

                    if u21:IsA('TextLabel') and (u21.Name == 'Price' and u21.Parent.Name == 'AnimalOverhead') then
                        local v23, v24 = pcall(function()
                            return u21.Parent.Parent.Parent.Parent.Parent.Parent.Parent.PlotSign.YourBase.Enabled == false
                        end)

                        if v23 and v24 then
                            v22 = v18(u21.Text)

                            if v22 and v11 < v22 then
                                v19 = u21.Parent.Parent.Parent.CFrame
                                v20 = u21.Parent.Parent.Parent:FindFirstChild('PromptAttachment')

                                if v20 then
                                    v20 = u21.Parent.Parent.Parent.PromptAttachment:FindFirstChild('ProximityPrompt')
                                end
                            else
                                v22 = v11
                            end
                        else
                            v22 = v11
                        end
                    else
                        v22 = v11
                    end

                    v11 = v22
                end

                if v19 and v20 then
                    _HumanoidRootPart.CFrame = v19 + Vector3.new(0, 3, 0)

                    task.wait(0.1)
                    fireproximityprompt(v20)
                end

                task.spawn(function()
                    if getgenv().yourTycoon ~= nil then
                        local _yourTycoon = getgenv().yourTycoon
                        local v26, v27, v28 = pairs(_yourTycoon:GetChildren())

                        while true do
                            local v29

                            v28, v29 = v26(v27, v28)

                            if v28 == nil then
                                break
                            end
                            if v29.Name == 'DeliveryHitbox' then
                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v29.Position)
                            end
                        end
                    end
                end)
                wait()
            end)
        end
    end)
end

_StealaBrainrotMOD:AddToggle({
    text = 'Auto Locked',
    flag = 'toggle',
    state = false,
    callback = function(p30)
        _G.Locked = p30

        print('Locked: ', p30)

        if p30 then
            Locked()
        end
    end,
})

function Locked()
    spawn(function()
        _G.Locked = true

        while _G.Locked do
            wait()
            pcall(function()
                getgenv().yourTycoon = nil

                local v31 = workspace.Plots:GetDescendants()
                local v32, v33, v34 = pairs(v31)

                while true do
                    local v35

                    v34, v35 = v32(v33, v34)

                    if v34 == nil then
                        break
                    end
                    if v35.Name == 'YourBase' and v35.Enabled == true then
                        getgenv().yourTycoon = v35.Parent.Parent
                    end
                end

                task.spawn(function()
                    if getgenv().yourTycoon ~= nil then
                        local _PlotBlock = getgenv().yourTycoon.Purchases.PlotBlock
                        local v37, v38, v39 = pairs(_PlotBlock:GetChildren())

                        while true do
                            local v40

                            v39, v40 = v37(v38, v39)

                            if v39 == nil then
                                break
                            end
                            if v40.Name == 'Hitbox' and v40.Parent.Main.BillboardGui.Locked.Visible == false then
                                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v40, 0)
                                wait()
                                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v40, 1)
                            end
                        end
                    end
                end)
                wait()
            end)
        end
    end)
end

_StealaBrainrotMOD:AddToggle({
    text = 'Collect Cash',
    flag = 'toggle',
    state = false,
    callback = function(p41)
        _G.Cash = p41

        print('Cash: ', p41)

        if p41 then
            Cash()
        end
    end,
})

function Cash()
    spawn(function()
        _G.Cash = true

        while _G.Cash do
            wait()
            pcall(function()
                getgenv().yourTycoon = nil

                local v42 = workspace.Plots:GetDescendants()
                local v43, v44, v45 = pairs(v42)

                while true do
                    local v46

                    v45, v46 = v43(v44, v45)

                    if v45 == nil then
                        break
                    end
                    if v46.Name == 'YourBase' and v46.Enabled == true then
                        getgenv().yourTycoon = v46.Parent.Parent
                    end
                end

                task.spawn(function()
                    if getgenv().yourTycoon ~= nil then
                        local _AnimalPodiums = getgenv().yourTycoon.AnimalPodiums
                        local v48, v49, v50 = pairs(_AnimalPodiums:GetDescendants())

                        while true do
                            local v51

                            v50, v51 = v48(v49, v50)

                            if v50 == nil then
                                break
                            end
                            if v51.Name == 'Claim' then
                                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v51.Hitbox, 0)
                                wait(1)
                                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v51.Hitbox, 1)
                            end
                        end
                    end
                end)

                local v52, v53, v54 = pairs(workspace:GetDescendants())

                while true do
                    local v55

                    v54, v55 = v52(v53, v54)

                    if v54 == nil then
                        break
                    end
                    if v55.ClassName == 'ProximityPrompt' then
                        v55.HoldDuration = 0
                    end
                end

                wait(3)
            end)
        end
    end)
end

_StealaBrainrotMOD:AddButton({
    text = 'Remove Walls',
    flag = 'button',
    callback = function()
        local v56, v57, v58 = pairs(workspace.Plots:GetDescendants())

        while true do
            local v59

            v58, v59 = v56(v57, v58)

            if v58 == nil then
                break
            end
            if v59.Name == 'InvisibleWalls' or string.find(v59.Name, 'Side') then
                v59:Destroy()
            end
        end
    end,
})
_StealaBrainrotMOD:AddButton({
    text = 'Inf Jump',
    flag = 'button',
    callback = function()
        game:GetService('UserInputService').JumpRequest:Connect(function()
            game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
        end)
    end,
})
_StealaBrainrotMOD:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
game:GetService('ProximityPromptService').PromptButtonHoldBegan:Connect(function(p60)
    fireproximityprompt(p60)
end)

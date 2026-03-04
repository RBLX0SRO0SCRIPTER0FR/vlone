
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/test', true))()
local _VansWorld20 = v1:CreateWindow('Vans World [2.0]')

_VansWorld20:AddToggle({
    text = 'EXP FARM',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.EXP = p3

        print('EXP: ', p3)

        if p3 then
            EXP()
        end
    end,
})

function EXP()
    spawn(function()
        _G.EXP = true

        while _G.EXP do
            wait()
            pcall(function()
                local v4 = {true, 0, 0}
                local v5 = {
                    {
                        TrickName = 'Ollie',
                        HasbeenReported = true,
                        IsRampTrick = false,
                        Value = 0,
                    },
                    {
                        TrickName = 'Ollie',
                        HasbeenReported = true,
                        IsRampTrick = false,
                        Value = 0,
                    },
                }

                v4[4] = v5

                game:GetService('ReplicatedStorage').Tricks_TrickLanded:FireServer(unpack(v4))
                wait()
            end)
        end
    end)
end

_VansWorld20:AddToggle({
    text = 'Collect Coins',
    flag = 'toggle',
    state = false,
    callback = function(p6)
        _G.Coins = p6

        print('Coins: ', p6)

        if p6 then
            Coins()
        end
    end,
})

function Coins()
    spawn(function()
        _G.Coins = true

        while _G.Coins do
            wait()
            pcall(function()
                local v7, v8, v9 = pairs(workspace.VansNew:GetDescendants())

                while true do
                    local v10

                    v9, v10 = v7(v8, v9)

                    if v9 == nil then
                        break
                    end
                    if v10:IsA('TouchTransmitter') and v10.Parent.Name == 'Coin' then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v10.Parent.Position)

                        break
                    end
                end

                wait()
            end)
        end
    end)
end

_VansWorld20:AddButton({
    text = 'Get ComboScore',
    flag = 'button',
    callback = function()
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'TrickLand',
            'ComboScore',
            '',
            50000,
            true,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'TrickLand',
            'Combo',
            '',
            50000,
            true,
        }))
    end,
})
_VansWorld20:AddButton({
    text = '+10k Trick',
    flag = 'button',
    callback = function()
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'TrickInLocation',
            'TrickInLABowl',
            '',
            10000,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'TrickLand',
            'TrickIndy',
            '',
            10000,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'BalanceDistance',
            'GrindDistance',
            '',
            10000,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'TrickLand',
            'TrickKickflip',
            '',
            10000,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'PlayerAction',
            'PAAirTime',
            '',
            10000,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'TrickLand',
            'TrickAnyGrind',
            '',
            10000,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'PlayerAction',
            'PARideDistance',
            '',
            10000,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'TrickInLocation',
            'TrickInFountain',
            '',
            10000,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'TrickLand',
            'TrickAnyTrick',
            '',
            10000,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'TrickLand',
            'TrickPopShoveIt180',
            '',
            10000,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'TrickLand',
            'TrickHeelflip',
            '',
            10000,
        }))
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'TrickLand',
            'TrickKickflip',
            '',
            10000,
        }))
    end,
})
_VansWorld20:AddButton({
    text = '+10k Manual',
    flag = 'button',
    callback = function()
        game:GetService('ReplicatedStorage').TGSQuest_ReportProgress:FireServer(unpack({
            'BalanceDistance',
            'ManualDistance',
            '',
            10000,
        }))
    end,
})
_VansWorld20:AddButton({
    text = 'Find all Hidden',
    flag = 'button',
    callback = function()
        local v11, v12, v13 = pairs(workspace.HiddenSymbols:GetDescendants())

        while true do
            local v14

            v13, v14 = v11(v12, v13)

            if v13 == nil then
                break
            end
            if v14:IsA('TouchTransmitter') then
                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v14.Parent, 0)
                wait()
                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v14.Parent, 1)
            end
        end
    end,
})
_VansWorld20:AddToggle({
    text = 'Auto Race',
    flag = 'toggle',
    state = false,
    callback = function(p15)
        _G.Race = p15

        print('Race: ', p15)

        if p15 then
            Race()
        end
    end,
})

function Race()
    spawn(function()
        _G.Race = true

        while _G.Race do
            wait()
            pcall(function()
                game:GetService('ReplicatedStorage').TGSTimedCompetitions_SetParticipantRegistration:FireServer(unpack({true}))

                local v16 = {
                    game:GetService('Players').LocalPlayer,
                }

                game:GetService('ReplicatedStorage').VANSCompetition_GetPlayerFinishedRace:InvokeServer(unpack(v16))

                local v17 = {
                    game:GetService('Players').LocalPlayer,
                }

                game:GetService('ReplicatedStorage').VANSCompetition_EndGoalReached:InvokeServer(unpack(v17))
                wait(1)
            end)
        end
    end)
end

_VansWorld20:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()

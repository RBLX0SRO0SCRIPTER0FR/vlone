
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _CrashBots = v1:CreateWindow('Crash Bots')

_CrashBots:AddToggle({
    text = 'Fast Battle',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.Battle = p3

        print('Battle: ', p3)

        if p3 then
            Battle()
        end
    end,
})

function Battle()
    spawn(function()
        _G.Battle = true

        while _G.Battle do
            wait()
            pcall(function()
                game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('_Index'):WaitForChild('leifstout_networker@0.3.0'):WaitForChild('networker'):WaitForChild('_remotes'):WaitForChild('BattleService'):WaitForChild('RemoteFunction'):InvokeServer(unpack({
                    'requestBattle',
                }))
                game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('_Index'):WaitForChild('leifstout_networker@0.3.0'):WaitForChild('networker'):WaitForChild('_remotes'):WaitForChild('BattleService'):WaitForChild('RemoteEvent'):FireServer(unpack({
                    'claimResults',
                }))
                wait()
            end)
        end
    end)
end

_CrashBots:AddToggle({
    text = 'Fast PvP',
    flag = 'toggle',
    state = false,
    callback = function(p4)
        _G.PvP = p4

        print('PvP: ', p4)

        if p4 then
            PvP()
        end
    end,
})

function PvP()
    spawn(function()
        _G.PvP = true

        while _G.PvP do
            wait()
            pcall(function()
                game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('_Index'):WaitForChild('leifstout_networker@0.3.0'):WaitForChild('networker'):WaitForChild('_remotes'):WaitForChild('PvpService'):WaitForChild('RemoteFunction'):InvokeServer(unpack({
                    'attemptMatchmaking',
                }))
                game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('_Index'):WaitForChild('leifstout_networker@0.3.0'):WaitForChild('networker'):WaitForChild('_remotes'):WaitForChild('PvpService'):WaitForChild('RemoteEvent'):FireServer(unpack({
                    'claimMatch',
                }))
                wait()
            end)
        end
    end)
end

_CrashBots:AddButton({
    text = 'Goto Garage',
    flag = 'button',
    callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-238, -66, 83)
    end,
})
_CrashBots:AddButton({
    text = 'Goto Summon',
    flag = 'button',
    callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-41, -51, 277)
    end,
})
_CrashBots:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()

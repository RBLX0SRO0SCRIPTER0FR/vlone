
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _SummonYourTeam = v1:CreateWindow('Summon Your Team')

_SummonYourTeam:AddToggle({
    text = 'Auto Summon (Nearest)',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.Summon = p3

        print('Summon: ', p3)

        if p3 then
            Summon()
        end
    end,
})

function Summon()
    spawn(function()
        _G.Summon = true

        while _G.Summon do
            wait()
            pcall(function()
                local _LocalPlayer = game.Players.LocalPlayer
                local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                local _huge = math.huge
                local v7, v8, v9 = pairs(workspace.Region:GetDescendants())
                local v10 = nil

                while true do
                    local v11

                    v9, v11 = v7(v8, v9)

                    if v9 == nil then
                        break
                    end
                    if v11:IsA('Model') and (v11:GetAttribute('EggId') and v11.PrimaryPart) then
                        local _Magnitude = (_HumanoidRootPart.Position - v11.PrimaryPart.Position).Magnitude

                        if _Magnitude < _huge then
                            v10 = v11
                            _huge = _Magnitude
                        end
                    end
                end

                if v10 then
                    local v13 = {
                        v10:GetAttribute('EggId'),
                        'Perfect',
                    }

                    game:GetService('ReplicatedStorage').Scripts.Plugins.Knit.Knit.Services.RollService.RF.BuyEgg:InvokeServer(unpack(v13))
                end

                wait(2)
            end)
        end
    end)
end

_SummonYourTeam:AddButton({
    text = 'Give Coins ',
    flag = 'button',
    callback = function()
        game:GetService('ReplicatedStorage').Scripts.Plugins.Knit.Knit.Services.ShopService.RF.BuyShopItem:InvokeServer(unpack({
            '23',
            -999,
        }))
        game:GetService('ReplicatedStorage').Scripts.Plugins.Knit.Knit.Services.ShopService.RF.BuyShopItem:InvokeServer(unpack({
            '22',
            -999,
        }))
        game:GetService('ReplicatedStorage').Scripts.Plugins.Knit.Knit.Services.ShopService.RF.BuyShopItem:InvokeServer(unpack({
            '22',
            1,
        }))
        game:GetService('ReplicatedStorage').Scripts.Plugins.Knit.Knit.Services.ShopService.RF.BuyShopItem:InvokeServer(unpack({
            '23',
            1,
        }))
    end,
})
_SummonYourTeam:AddButton({
    text = 'Give Crystals ',
    flag = 'button',
    callback = function()
        game:GetService('ReplicatedStorage').Scripts.Plugins.Knit.Knit.Services.ShopService.RF.BuyShopItem:InvokeServer(unpack({
            '10',
            -9999,
        }))
        game:GetService('ReplicatedStorage').Scripts.Plugins.Knit.Knit.Services.ShopService.RF.BuyShopItem:InvokeServer(unpack({
            '10',
            1,
        }))
    end,
})
_SummonYourTeam:AddSlider({
    text = 'Walk Speed',
    flag = 'slider1',
    value = 16,
    min = 16,
    max = 100,
    callback = function(p14)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p14
    end,
})
_SummonYourTeam:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()

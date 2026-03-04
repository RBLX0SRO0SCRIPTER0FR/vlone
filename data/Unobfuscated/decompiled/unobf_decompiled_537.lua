
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _BoxingBattles = v1:CreateWindow('Boxing Battles')

_BoxingBattles:AddButton({
    text = '+1,000 Strength',
    flag = 'button',
    callback = function()
        game.MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, 3401104082, true)
    end,
})
_BoxingBattles:AddButton({
    text = '+1,0000 Strength',
    flag = 'button',
    callback = function()
        game.MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, 3401104226, true)
    end,
})
_BoxingBattles:AddButton({
    text = '+100,000 Strength',
    flag = 'button',
    callback = function()
        game.MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, 3401104347, true)
    end,
})
_BoxingBattles:AddButton({
    text = '+1,000,000 Strength',
    flag = 'button',
    callback = function()
        game.MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, 3401104590, true)
    end,
})
_BoxingBattles:AddButton({
    text = 'Instant Rebirth',
    flag = 'button',
    callback = function()
        game.MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, 3401108845, true)
    end,
})
_BoxingBattles:AddButton({
    text = 'Scare All',
    flag = 'button',
    callback = function()
        game.MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, 3450911952, true)
    end,
})
_BoxingBattles:AddToggle({
    text = 'Spam Strength',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.Strength = p3

        print('Strength: ', p3)

        if p3 then
            Strength()
        end
    end,
})

function Strength()
    spawn(function()
        _G.Strength = true

        while _G.Strength do
            wait()
            pcall(function()
                game.MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, 3401104590, true)
                wait()
            end)
        end
    end)
end

_BoxingBattles:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()

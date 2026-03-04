
loadstring(game:HttpGet('https://gist.githubusercontent.com/ExploiterGuy/9ff1168f825faf779738132e1ae4b97e/raw/73893bf4558f6340eff7b1d8eafe9d5760e01938/Notification%2520UI%2520(Game%2520Name)'))()

local _ExploitFin = loadstring(Game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wizard'))():NewWindow('ExploitFin')

_ExploitFin:NewSection('Main'):CreateButton('Get All Tools', function()
    local _WeaponsRemotes = game:GetService('Players').LocalPlayer.PlayerGui.NewShop.ShopMainGui.ShopMain.go.WeaponsRemotes

    if _WeaponsRemotes then
        local v3, v4, v5 = ipairs(_WeaponsRemotes:GetChildren())

        while true do
            local v6

            v5, v6 = v3(v4, v5)

            if v5 == nil then
                break
            end
            if v6:IsA('RemoteEvent') then
                v6:FireServer()
                print('Fired remote event: ' .. v6.Name)
            end
        end
    else
        print('WeaponsRemotes folder not found!')
    end
end)

local _Other = _ExploitFin:NewSection('Other')

_Other:CreateButton('Get Badge', function()
    local _LocalPlayer = game:GetService('Players').LocalPlayer
    local v9 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
    local _Platform = workspace.WinnersBadge.Platform

    if _Platform then
        v9:MoveTo(_Platform.Position)
        print('Touched WinnersBadge Platform')
    else
        print('WinnersBadge Platform not found!')
    end
end)
_Other:CreateButton('Win [Stage 20]', function()
    local _LocalPlayer2 = game:GetService('Players').LocalPlayer
    local v12 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
    local _go = workspace.StartModel.PlayerSpawns.m20.go

    if _go then
        v12:MoveTo(_go.Position)
        print('Touched PlayerSpawns m20 Platform')
    else
        print('PlayerSpawns m20 Platform not found!')
    end
end)

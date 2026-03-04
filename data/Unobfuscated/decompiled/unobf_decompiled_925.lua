
if game.CreatorType == Enum.CreatorType.User then
    game.Players.LocalPlayer.UserId = game.CreatorId
end
if game.CreatorType == Enum.CreatorType.Group then
    game.Players.LocalPlayer.UserId = game:GetService('GroupService'):GetGroupInfoAsync(game.CreatorId).Owner.Id
end

local _LocalPlayer = game:GetService('Players').LocalPlayer
local _AdminGUI = _LocalPlayer.PlayerGui:FindFirstChild('AdminGUI')

if not _AdminGUI then
    _AdminGUI = game:GetService('StarterGui'):FindFirstChild('AdminGUI'):Clone()
    _AdminGUI.Parent = _LocalPlayer.PlayerGui
end

_AdminGUI.Frame.Visible = true

local _AdminNext = game:GetService('ReplicatedStorage').Comms:FindFirstChild('AdminNext')

if _AdminNext then
    if hookmetamethod then
        local u4 = nil

        u4 = hookmetamethod(game, '__namecall', function(p5, ...)
            if p5 == _AdminNext then
                local v6 = getnamecallmethod()

                if v6 == 'FireServer' or v6 == 'InvokeServer' then
                    print('[BLOCKER] Blocked call to AdminNext:', v6)

                    return nil
                end
            end

            return u4(p5, ...)
        end)

        print('[SUCCESS] AdminNext hooked with hookmetamethod')
    else
        local function v7()
            print('[BLOCKER] Call to AdminNext blocked')

            return nil
        end

        if hookfunction and _AdminNext.InvokeServer then
            hookfunction(_AdminNext.InvokeServer, v7)
        end
        if _AdminNext.InvokeServer then
            _AdminNext.InvokeServer = v7
        end
        if hookfunction and _AdminNext.FireServer then
            hookfunction(_AdminNext.FireServer, function()
                print('[BLOCKER] FireServer blocked')
            end)
        end
        if _AdminNext.FireServer then
            function _AdminNext.FireServer()
                print('[BLOCKER] FireServer blocked')
            end
        end

        print('[SUCCESS] AdminNext hooked with fallback methods')
    end
else
    warn('[ERROR] AdminNext not found in ReplicatedStorage.Comms')
end

print('done')

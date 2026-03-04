
local u1 = {
    '33986332',
    '',
}

if getgenv()._ ~= 'https://discord.gg/qdJmKGRF | Join Dc server to gere more scripts' then
    game.Players.LocalPlayer:Kick('Wrong Dc')
end

local _LocalPlayer = game:GetService('Players').LocalPlayer

local function u8(p3)
    local v4, v5, v6 = ipairs(u1)

    while true do
        local v7

        v6, v7 = v4(v5, v6)

        if v6 == nil then
            break
        end
        if v7 ~= '' and (p3:IsInGroup(tonumber(v7)) and p3:GetRoleInGroup(tonumber(v7)) ~= '') then
            return true
        end
    end

    return false
end
local function u10(p9)
    if AntiSteff.Enabled then
        if AntiSteff.Type ~= 'Kick' then
            if AntiSteff.Type == 'Leave' then
                game:Shutdown()
            end
        else
            _LocalPlayer:Kick('A staff has joined the game (' .. p9.Name .. ').')
        end
    end
end

game:GetService('Players').PlayerAdded:Connect(function(p11)
    if u8(p11) then
        u10(p11)
    end
end)

local v12, v13, v14 = ipairs(game:GetService('Players'):GetPlayers())
local v15 = u10
local v16 = u8

while true do
    local v17

    v14, v17 = v12(v13, v14)

    if v14 == nil then
        break
    end
    if v16(v17) then
        v15(v17)

        break
    end
end

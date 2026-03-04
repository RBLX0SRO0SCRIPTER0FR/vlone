
local _sampevents = require('samp.events')
local u2 = false
local u3 = nil

function main()
    repeat
        wait(0)
    until isSampAvailable()

    while true do
        wait(0)
    end
end
function toggleFakeParado(p4)
    if p4 == nil then
        p4 = not u2
    end
    if p4 and not u2 then
        local v5, v6, v7 = getCharCoordinates(PLAYER_PED)

        u3 = {
            x = v5,
            y = v6,
            z = v7,
        }
        u2 = true
    elseif not p4 and u2 then
        u2 = false

        clearCharTasksImmediately(PLAYER_PED)
    end
end
function _sampevents.onSendPlayerSync(p8)
    if u2 and u3 then
        p8.position = u3
        p8.moveSpeed.x = 0
        p8.moveSpeed.y = 0
        p8.moveSpeed.z = 0
        p8.animationId = 0
        p8.animationFlags = 0
        p8.specialAction = 0
    end
end
function _sampevents.onApplyPlayerAnimation(p9, p10, p11, _, _, _, _, _, _)
    if p9 == select(2, sampGetPlayerIdByCharHandle(PLAYER_PED)) then
        if p10 == 'BOMBER' and (p11 == 'BOM_Plant_Loop' or p11 == 'BOM_Plant_Crouch_Out') then
            if not u2 then
                toggleFakeParado(true)
            end

            return false
        end
        if u2 then
            toggleFakeParado(false)
        end
    end
end

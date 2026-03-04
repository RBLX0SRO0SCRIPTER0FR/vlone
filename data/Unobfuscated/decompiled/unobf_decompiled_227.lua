
local _libsampevents = require('lib.samp.events')

require('moonloader')

function main()
    while not isSampAvailable() do
        local v2 = os.clock()

        while os.clock() - v2 <= 5 do
            printStringNow('~b~[!2Dfxx Mods] ~w~Fake Mobile ~g~Activated', 1000)
            wait(0)
        end
    end
end
function _libsampevents.onSendClientJoin(p3, p4, p5, p6, _, _, p7)
    return {
        p3,
        p4,
        p5,
        p6,
        '15121F6F18550C00AC4B4F8A167D0379BB0ACA99043',
        '0.3.7',
        p7,
    }
end
function onReceiveRpc(p8, _)
    if p8 == 103 or (p8 == 116 or (p8 == 117 or p8 == 53)) then
        return false
    end
end
function _libsampevents.onSendPlayerSync(p9)
    if p9.keysData == 160 then
        p9.keysData = 0
    end
    if p9.weapon == 44 or (p9.weapon == 45 or p9.weapon == 46) then
        p9.weapon = 0
    end
    if p9.leftRightKeys == 65408 then
        p9.leftRightKeys = math.random(0, -127)
    end
    if p9.leftRightKeys == 128 then
        p9.leftRightKeys = math.random(0, 127)
    end
    if p9.upDownKeys == 65408 then
        p9.upDownKeys = math.random(0, -127)
    end
    if p9.upDownKeys == 128 then
        p9.upDownKeys = math.random(0, 127)
    end
end

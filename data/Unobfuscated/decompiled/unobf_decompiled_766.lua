
script_author('Naito')
script_name('ByPass Cbug')
script_version('1.0')
require('lib.sampfuncs')
require('lib.moonloader')

local _libsampevents = require('lib.samp.events')
local _inicfg = require('inicfg')
local u3 = 'ByPass_Cbug.ini'
local v4 = {
    main = {estado = false},
}
local u5 = _inicfg.load(v4, u3)
local _estado = u5.main.estado

local function u7()
    u5.main.estado = _estado

    _inicfg.save(u5, u3)
end

function main()
    if isSampLoaded() and isSampfuncsLoaded() then
        while not isSampAvailable() do
            wait(1000)
        end

        checkScriptName()
        sampAddChatMessage('{FFFFFF}[ByPass Cbug] Loaded! | Author: Naito', -1)
        sampRegisterChatCommand('.bc', OnOff)

        while true do
            wait(0)
        end
    else
        return
    end
end
function OnOff()
    _estado = not _estado

    if _estado then
        sampAddChatMessage('[ByPass Cbug] {90EE90}On', -1)
    else
        sampAddChatMessage('[ByPass Cbug] {FF6B6B}Off', -1)
    end

    u7()
end
function _libsampevents.onSendPlayerSync(p8)
    if _estado and getCurrentCharWeapon(PLAYER_PED) > 0 then
        p8.keysData = 0
    end
end
function _libsampevents.onSendPacket(p9, _)
    return (not _estado or p9 ~= 206) and true or false
end
function _libsampevents.onApplyActorAnimation(_, _, _, _, _, _, _, _, _)
    if _estado then
        return false
    end
end
function _libsampevents.onApplyPlayerAnimation()
    if _estado then
        return false
    end
end
function _libsampevents.onSetPlayerDrunk()
    if _estado then
        return false
    end
end
function _libsampevents.onTogglePlayerControllable()
    if _estado then
        return false
    end
end
function checkScriptName()
    local v10 = 'ByPass Cbug_Naito.lua'

    if thisScript().filename ~= v10 then
        sampAddChatMessage("Don't change the name of the script | " .. v10, 16711680)
        thisScript():unload()
    end
end

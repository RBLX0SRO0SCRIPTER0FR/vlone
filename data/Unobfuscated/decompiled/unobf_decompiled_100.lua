
script_author("sth ' noth1ng7xis")
script_description('Camera inspirada em Camera de PC')

local _mimgui = require('mimgui')
local _SAMemory = require('SAMemory')

require('ffi')
_SAMemory.require('CCamera')

local u3 = _mimgui.new.bool(true)

function checkScriptName()
    local v4 = 'CameraPCBeta_by.sth.lua'

    if thisScript().filename ~= v4 then
        local _path = thisScript().path
        local v6 = _path:match('(.*/)')

        if not v6 then
            thisScript():unload()

            return
        end

        local v7 = v6 .. v4

        if os.rename(_path, v7) then
            sampAddChatMessage('[CameraPC]Nao Renomeie o mod.', 16711680)
            thisScript():unload()
        else
            local v8 = io.open(_path, 'rb')

            if v8 then
                local _all = v8:read('*all')

                v8:close()

                local v10 = io.open(v7, 'wb')

                if v10 then
                    v10:write(_all)
                    v10:close()
                    os.remove(_path)
                    sampAddChatMessage('[CameraPC]Nao Renomeie o mod. ' .. v4, 16711680)
                    thisScript():unload()
                else
                    thisScript():unload()
                end
            else
                thisScript():unload()
            end
        end
    end
end

local function u16()
    local v11, v12, v13 = ipairs({
        'theCamera',
        'camera',
        'Camera',
        'pCamera',
        'CCamera',
    })

    while true do
        local v14

        v13, v14 = v11(v12, v13)

        if v13 == nil then
            break
        end

        local v15 = _SAMemory[v14]

        if v15 and v15 ~= _SAMemory.nullptr then
            return v15
        end
        if type(v15) == 'table' and (v15[0] and v15[0] ~= _SAMemory.nullptr) then
            return v15[0]
        end
    end

    return nil
end
local function u18(p17)
    if p17 then
        p17.bBehindPlayerDesired = false
        p17.bRotating = false
        p17.fBetaSpeed = 0
        p17.fBetaSpeedOverOneFrame = 0
        p17.bResetStatics = false
        p17.bResetKeyboardStatics = false
        p17.fHorizontalAngle = p17.fHorizontalAngle
    end
end
local function u20()
    local v19 = u16()

    if v19 then
        u18(v19.aCams[0])
        u18(v19.aCams[1])
        u18(v19.aCams[2])
    end
end

function main()
    while true do
        repeat
            wait(0)
            checkScriptName()
        until u3[0]

        u20()
    end
end

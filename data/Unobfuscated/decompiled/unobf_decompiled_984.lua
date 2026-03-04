
script_author('HG')
script_name('Auto Litfoot Mobile')
script_version('TROPA DO HG')
require('lib.samp.events')
require('widgets')

local _SAMemory = require('SAMemory')

_SAMemory.require('CPed')
_SAMemory.require('CPlayerData')

local u2 = MONET_DPI_SCALE
local _BORDER = renderCreateFont('BORDER', 22, 0)
local u4, u5 = getScreenResolution()
local u6 = true
local u7 = false
local u8 = 0
local u9 = 20
local u10 = 0
local u11 = true
local u12 = false
local u13 = 0
local u14 = false

lua_thread.create(function()
    while true do
        repeat
            wait(0)
            setPlayerNeverGetsTired(playerHandle, true)
        until not isCurrentCharWeapon(PLAYER_PED, 34)

        if isWidgetPressed(WIDGET_ATTACK) or isWidgetPressedEx(WIDGET_ATTACK, 0) then
            u14 = true
        elseif u14 then
            u14 = false
            u12 = false

            if u11 and not isCurrentCharWeapon(PLAYER_PED, 0) then
                local v15 = getCurrentCharWeapon(PLAYER_PED)

                if not u12 and v15 ~= 0 then
                    u13 = v15

                    setCurrentCharWeapon(PLAYER_PED, 0)

                    u12 = true

                    wait(u10)
                    lua_thread.create(function()
                        wait(25)
                        setCurrentCharWeapon(PLAYER_PED, u13)
                        wait(45)
                        setCurrentCharWeapon(PLAYER_PED, 0)
                        wait(-500)
                        setCurrentCharWeapon(PLAYER_PED, u13)
                        wait(-500)
                        setCurrentCharWeapon(PLAYER_PED, 0)

                        u12 = false
                    end)
                end
            end
        end
    end
end)
lua_thread.create(function()
    while true do
        local v16 = _SAMemory.player_ped[0]

        if v16 ~= _SAMemory.nullptr then
            local _pPlayerData = v16.pPlayerData

            if _pPlayerData ~= _SAMemory.nullptr then
                _pPlayerData.fSprintEnergy = 8
            end
        end

        wait(0)
    end
end)
lua_thread.create(function()
    while true do
        local v18 = _SAMemory.player_ped[0]

        if v18 ~= _SAMemory.nullptr then
            v18.fHeadingChangeRate = 900
        end

        wait(0)
    end
end)

function renderTextWithBorder(p19, p20, p21, p22, p23, p24)
    renderFontDrawText(p19, p20, p21 - 1 * u2, p22 - 1 * u2, p24, false)
    renderFontDrawText(p19, p20, p21 + 1 * u2, p22 - 1 * u2, p24, false)
    renderFontDrawText(p19, p20, p21 - 1 * u2, p22 + 1 * u2, p24, false)
    renderFontDrawText(p19, p20, p21 + 1 * u2, p22 + 1 * u2, p24, false)
    renderFontDrawText(p19, p20, p21, p22, p23, false)
end
function main()
    while true do
        repeat
            wait(0)
        until isSampAvailable()

        sampRegisterChatCommand('lit', function(p25)
            local v26 = tonumber(p25)

            if v26 and -1 < v26 then
                u10 = v26

                sampAddChatMessage('{0af047} [Auto Litfoot Mobile] {97ff0f} : {ffffff} Atraso ' .. u10 .. ' %', -1)
            end
        end)

        if u6 ~= u7 then
            u7 = u6
            u8 = os.clock()
        end
        if u6 then
            if os.clock() - u8 <= u9 then
                renderTextWithBorder(_BORDER, 'Auto Litfoot Mobile', u4 / 2 - 120 * u2, u5 * 0.85, 4294963360, 4278190080)
                renderTextWithBorder(_BORDER, 'ON', u4 / 2 + 61 * u2, u5 * 0.85, 4278215680, 4278190080)
                renderTextWithBorder(_BORDER, 'TROPA DO HG', u4 / 2 - 75 * u2, u5 * 0.85 + 22 * u2, 4280171103, 4278190080)
                renderTextWithBorder(_BORDER, 'By', u4 / 2 - 105 * u2, u5 * 0.85 + 22 * u2, 4294967295, 4278190080)
            end
        elseif not u6 and os.clock() - u8 <= u9 then
            renderTextWithBorder(_BORDER, 'Auto Litfoot Mobile', u4 / 2 - 120 * u2, u5 * 0.85, 4294963360, 4278190080)
            renderTextWithBorder(_BORDER, 'OFF', u4 / 2 + 61 * u2, u5 * 0.85, 4287299584, 4278190080)
            renderTextWithBorder(_BORDER, 'TROPA DO HG', u4 / 2 - 75 * u2, u5 * 0.85 + 22 * u2, 4280171103, 4278190080)
            renderTextWithBorder(_BORDER, 'By', u4 / 2 - 105 * u2, u5 * 0.85 + 22 * u2, 4294967295, 4278190080)
        end
    end
end

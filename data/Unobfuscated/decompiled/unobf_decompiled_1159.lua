
local _sampevents = require('samp.events')
local u2 = {}
local u3 = 60
local u4 = 18631
local u5 = {}
local u6 = true
local u7 = {
    [0] = '{FFFF66}crash',
    [1] = '{90EE90}saiu',
    [2] = '{FF6666}expulso/banido',
}

function _sampevents.onPlayerQuit(p8, p9)
    local v10, v11 = sampGetCharHandleBySampPlayerId(p8)

    if not v10 then
        return nil
    end

    local v12, v13, v14 = getCharCoordinates(v11)
    local v15, v16, v17 = getCharCoordinates(PLAYER_PED)

    if getDistanceBetweenCoords3d(v12, v13, v14, v15, v16, v17) <= 500 then
        local v18 = sampGetPlayerNickname(p8)
        local _dmYHMS = os.date('%d/%m/%Y %H:%M:%S')
        local v20 = table.concat({
            ('{66CCFF}%s{FFFFFF} {D3D3D3}saiu do jogo'):format(v18, p8),
            u7[p9] or '{808080}Motivo desconhecido',
            ('{FFFFFF}%s'):format(_dmYHMS),
        }, '\n')

        crearNotificacionSalida(v12, v13, v14, v20)
        crearSignoPregunta(v12, v13, v14)
    end
end
function crearSignoPregunta(p21, p22, p23)
    local u24 = createObject(u4, p21, p22, p23 - 0.1)

    u5[u24] = os.clock() + u3

    setObjectCollision(u24, false)
    setObjectScale(u24, 2.5)
    lua_thread.create(function()
        while u5[u24] and os.clock() < u5[u24] do
            wait(0)
            setObjectRotation(u24, 0, 0, os.clock() * 200 % 360)
        end

        eliminarSignoPregunta(u24)
    end)
end
function eliminarSignoPregunta(p25)
    if u5[p25] then
        deleteObject(p25)

        u5[p25] = nil
    end
end
function crearNotificacionSalida(p26, p27, p28, p29)
    local u30 = sampCreate3dText(p29, 2868903935, p26, p27, p28, 5, false, -1, -1)

    u2[u30] = os.clock() + u3

    lua_thread.create(function()
        while u2[u30] and os.clock() < u2[u30] do
            wait(0)
        end

        eliminarNotificacionSalida(u30)
    end)
end
function eliminarNotificacionSalida(p31)
    if u2[p31] == nil then
        return nil
    end
    if sampIs3dTextDefined(p31) then
        sampDestroy3dText(p31)
    end

    u2[p31] = nil
end
function onScriptTerminate(p32, _)
    if p32 == thisScript() then
        local v33, v34, v35 = pairs(u2)

        while true do
            local v36

            v35, v36 = v33(v34, v35)

            if v35 == nil then
                break
            end

            eliminarNotificacionSalida(v35)
        end

        local v37, v38, v39 = pairs(u5)

        while true do
            local v40

            v39, v40 = v37(v38, v39)

            if v39 == nil then
                break
            end

            eliminarSignoPregunta(v39)
        end
    end
end
function toggleQuitChat()
    u6 = not u6

    if u6 then
        sampAddChatMessage('[QuitInfo trad. !2Dfxx] Ativado', 6750054)
    else
        sampAddChatMessage('[QuitInfo trad. !2Dfxx] Desativado', 16737894)
    end
end

sampRegisterChatCommand('quitchat', toggleQuitChat)

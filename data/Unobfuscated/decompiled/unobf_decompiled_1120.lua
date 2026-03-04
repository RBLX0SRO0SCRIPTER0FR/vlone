
script_author('P.E.I.X.E')
script_name('AutoMaterial - Horizonte-RP')
script_description('Usando /autopm ativa e desativa entre na comunidade - discord.gg/ufyqykkKdx')

sampev = require('samp.events')
ATRASO_CLIQUE = 250
ATRASO_ATUALIZAR = 500
ESPERA_INICIAL = 700
MIN_ICONES = 12
COLUNAS = 6
RAIO_AREA = 1

setGxtEntry('TROPADOHG', '~w~Auto-Material \n ~b~By: P.E.I.X.E')
setGxtEntry('AVIAOS', '~w~Sugestoes - discord.gg/ufyqykkKdx')

AREAS = {
    {
        -2157.1687,
        -246.8656,
        36.5156,
    },
    {
        -2160.8374,
        -246.8844,
        36.5156,
    },
    {
        -2164.0463,
        -246.8762,
        36.5156,
    },
    {
        -2167.6752,
        -246.8754,
        36.5156,
    },
    {
        -2171.288,
        -246.882,
        36.5156,
    },
    {
        -2174.7062,
        -246.8775,
        36.5156,
    },
    {
        -2174.6977,
        -249.1468,
        36.5156,
    },
    {
        -2171.4238,
        -249.1145,
        36.5156,
    },
    {
        -2167.7297,
        -249.1439,
        36.5156,
    },
    {
        -2164.4245,
        -249.0486,
        36.5156,
    },
    {
        -2160.8828,
        -249.1286,
        36.5156,
    },
    {
        -2156.8383,
        -249.0854,
        36.5156,
    },
}
icones = nil
alinhando = false
fixos = nil
ativo = false

function dentroArea()
    local v1, v2, v3 = ipairs(AREAS)

    while true do
        local v4

        v3, v4 = v1(v2, v3)

        if v3 == nil then
            break
        end
        if isCharStoppedInAreaOnFoot3d(PLAYER_PED, v4[1] - 1, v4[2] - 1, v4[3] - 1, v4[1] + 1, v4[2] + 1, v4[3] + 1, true) then
            return true
        end
    end

    return false
end
function alternarAuto()
    ativo = not ativo

    if ativo then
        if dentroArea() then
            printBig('AVIAOS', 8000, 1)
            sampAddChatMessage('{00FF00}[AUTO-MATERIAL]{FFFFFF} ON', -1)
            sampSendChat('/produzirmateriais')
        else
            ativo = false

            sampAddChatMessage('{FF0000}[AUTO-MATERIAL]{FFFFFF} Fora da area de producao SF', -1)
        end
    else
        sampAddChatMessage('{FF0000}[AUTO-MATERIAL]{FFFFFF} OFF', -1)
        resetar('desativado')
    end
end
function main()
    repeat
        wait(0)
    until isSampAvailable()

    sampRegisterChatCommand('autopm', alternarAuto)

    while true do
        wait(1)
    end
end
function nomeIcone(p5)
    return not p5 and '' or (p5:match('ld_beat:([%w_%-]+)') or p5)
end
function pegarIcones()
    local v6 = {}

    if not icones then
        return v6
    end

    local v7, v8, v9 = pairs(icones)

    while true do
        local v10

        v9, v10 = v7(v8, v9)

        if v9 == nil then
            break
        end
        if v10 and (not v10.oculto and v10.text) and v10.text:find('ld_beat:') then
            table.insert(v6, v10)
        end
    end

    return v6
end
function separar(p11)
    if #p11 < 2 then
        return {}, {}
    end

    table.sort(p11, function(p12, p13)
        return p12.y < p13.y
    end)

    local v14 = -1
    local v15 = 1

    for v16 = 1, #p11 - 1 do
        local v17 = p11[v16 + 1].y - p11[v16].y

        if v14 < v17 then
            v15 = v16
            v14 = v17
        end
    end

    return {
        unpack(p11, 1, v15),
    }, {
        unpack(p11, v15 + 1),
    }
end
function ordenarX(p18)
    table.sort(p18, function(p19, p20)
        return p19.x < p20.x
    end)
end
function esperarIcones(p21, p22)
    local v23 = 0

    while v23 < (p22 or 3000) do
        local v24 = pegarIcones()

        if #v24 >= (p21 or MIN_ICONES) then
            return v24
        end

        wait(100)

        v23 = v23 + 100
    end

    return pegarIcones()
end
function resetar(p25)
    alinhando = false
    fixos = nil
    icones = nil

    if p25 ~= 'desativado' then
        lua_thread.create(function()
            wait(3000)

            if dentroArea() then
                sampSendChat('/produzirmateriais')
            else
                sampAddChatMessage('{FF0000}[AUTO-MATERIAL]{FFFFFF} OFF', -1)

                ativo = false
            end
        end)
    end
end
function sampev.onShowTextDraw(p26, p27)
    if ativo and (p27 and p27.text ~= '') then
        local v28 = icones or {}

        fixos = fixos or {}
        icones = v28
        icones[p26] = {
            id = p26,
            text = p27.text,
            x = p27.position.x,
            y = p27.position.y,
            oculto = false,
        }

        if p27.text:find(':') and not alinhando then
            alinhando = true

            lua_thread.create(alinhar)
            printBig('TROPADOHG', 4000, 5)
        end
    end
end
function sampev.onTextDrawHide(p29)
    if ativo then
        if icones and icones[p29] then
            icones[p29] = nil
        end
        if alinhando and #pegarIcones() == 0 then
            lua_thread.create(function()
                resetar('sumiu')
            end)
        end
    end
end
function sampev.onTextDrawSetString(p30, p31)
    if ativo and (icones and icones[p30]) then
        icones[p30].text = p31
    end
end
function alinhar()
    wait(ESPERA_INICIAL)

    while true do
        if not ativo then
            return
        end

        local v32 = esperarIcones(MIN_ICONES, 5000)

        if #v32 < MIN_ICONES then
            wait(300)
        end

        local v33, v34 = separar(v32)

        ordenarX(v33)
        ordenarX(v34)

        if #v33 < COLUNAS or #v34 < COLUNAS then
            wait(300)
        else
            local v35 = {}
            local v36 = {}

            for v37 = 1, COLUNAS do
                v35[v37] = nomeIcone(v33[v37].text)
                v36[v37] = nomeIcone(v34[v37].text)
            end

            local v38 = true

            for v39 = 1, COLUNAS do
                if v35[v39] ~= v36[v39] then
                    v38 = false

                    break
                end
            end

            if v38 then
                wait(1000)
                resetar('ok')

                return
            end

            fixos = fixos or {}

            local v40 = false

            for v44 = 1, COLUNAS do
                if not fixos[v44] then
                    if v35[v44] ~= v36[v44] then
                        local v42 = v44

                        for v43 = v44 + 1, COLUNAS do
                            if not fixos[v43] then
                                if v36[v43] == v35[v44] then
                                    sampSendClickTextdraw(v34[v44].id)
                                    wait(ATRASO_CLIQUE)
                                    sampSendClickTextdraw(v34[v43].id)
                                    wait(ATRASO_ATUALIZAR)

                                    v40 = true

                                    break
                                end
                            end
                        end

                        if v40 then
                            break
                        end

                        local v44 = v42
                    else
                        fixos[v44] = true
                    end
                end
            end

            if not v40 then
                for v45 = 1, COLUNAS do
                    if not fixos[v45] then
                        if v35[v45] ~= v36[v45] then
                            sampSendClickTextdraw(v34[v45].id)
                            wait(ATRASO_ATUALIZAR)
                        end
                    end
                end

                wait(300)
            end
        end

        wait(200)
    end
end

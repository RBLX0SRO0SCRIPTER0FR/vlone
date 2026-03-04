
script_name('Auto Mensagens System')
script_author('NgsXraro')
script_version('1.0')
require('lib.moonloader')
require('lib.sampfuncs')

local _mimgui = require('mimgui')
local _encoding = require('encoding')
local _inicfg = require('inicfg')
local _ffi = require('ffi')

_encoding.default = 'CP1251'

local _UTF8 = _encoding.UTF8
local u6 = _mimgui.new.bool(false)
local u7 = {}
local u8 = getWorkingDirectory() .. '\\config\\auto_mensagem'
local u9 = 'auto_mensagem\\config.ini'
local u10 = {
    sistema = {ativo = true},
}
local u11 = {}
local u12 = false
local u13 = 0
local u14 = 0
local u15 = _mimgui.new.char[256]()
local u16 = _mimgui.new.char[1024]()
local u17 = _mimgui.new.int(60)
local u18 = _mimgui.new.bool(true)
local u19 = {}

function verificarCriarPasta()
    if not doesDirectoryExist(u8) then
        createDirectory(u8)
    end
end
function salvarConfig()
    verificarCriarPasta()

    u11.sistema = {
        ativo = u18[0],
    }

    for v20 = 1, 100 do
        u11['msg_' .. tostring(v20)] = nil
    end

    local v21, v22, v23 = ipairs(u7)

    while true do
        local v24

        v23, v24 = v21(v22, v23)

        if v23 == nil then
            break
        end

        u11['msg_' .. tostring(v24.id)] = {
            id = tostring(v24.id),
            prefixo = tostring(v24.prefixo),
            mensagem = tostring(v24.mensagem),
            tempo = tostring(v24.tempo),
            ativo = tostring(v24.ativo),
        }
    end

    return _inicfg.save(u11, u9) and true or false
end
function carregarConfig()
    verificarCriarPasta()

    local v25 = getWorkingDirectory() .. '\\config\\' .. u9

    u11 = doesFileExist(v25) and _inicfg.load(nil, u9)

    if not u11 then
        u11 = u10
        u18[0] = true

        return false
    end
    if u11.sistema then
        if u11.sistema.ativo == true or u11.sistema.ativo == 'true' then
            u18[0] = true
        else
            u18[0] = false
        end
    else
        u18[0] = true
    end

    u7 = {}
    u19 = {}

    local v26, v27, v28 = pairs(u11)

    while true do
        local v29

        v28, v29 = v26(v27, v28)

        if v28 == nil then
            break
        end
        if type(v29) == 'table' and (v28 ~= 'sistema' and (v29.id and v29.mensagem)) then
            local v30 = v29.ativo ~= 'false' and v29.ativo ~= false
            local v31 = {
                id = tonumber(v29.id) or 1,
                prefixo = tostring(v29.prefixo or ''),
                mensagem = tostring(v29.mensagem or ''),
                tempo = tonumber(v29.tempo) or 60,
                ativo = v30,
                ultimo_envio = 0,
            }

            table.insert(u7, v31)

            u19[v31.id] = 0
        end
    end

    return true
end
function gerarNovoID()
    local v32, v33, v34 = ipairs(u7)
    local v35 = 0

    while true do
        local v36

        v34, v36 = v32(v33, v34)

        if v34 == nil then
            break
        end
        if v35 < v36.id then
            v35 = v36.id
        end
    end

    return v35 + 1
end
function adicionarMensagem(p37, p38, p39)
    local v40 = gerarNovoID()
    local v41 = {
        id = v40,
        prefixo = tostring(p37),
        mensagem = tostring(p38),
        tempo = tonumber(p39),
        ativo = true,
        ultimo_envio = 0,
    }

    table.insert(u7, v41)

    u19[v40] = 0

    if salvarConfig() then
        sampAddChatMessage('[Auto Mensagens] Configuracao salva com sucesso!', 65280)
    else
        sampAddChatMessage('[Auto Mensagens] ERRO ao salvar configuracao!', 16711680)
    end
end
function editarMensagem(p42, p43, p44, p45)
    if u7[p42] then
        u7[p42].prefixo = tostring(p43)
        u7[p42].mensagem = tostring(p44)
        u7[p42].tempo = tonumber(p45)

        if salvarConfig() then
            sampAddChatMessage('[Auto Mensagens] Alteracoes salvas com sucesso!', 65280)
        else
            sampAddChatMessage('[Auto Mensagens] ERRO ao salvar alteracoes!', 16711680)
        end
    end
end
function removerMensagem(p46)
    if u7[p46] then
        u19[u7[p46].id] = nil

        table.remove(u7, p46)

        if salvarConfig() then
            sampAddChatMessage('[Auto Mensagens] Mensagem removida e salva!', 16776960)
        else
            sampAddChatMessage('[Auto Mensagens] ERRO ao salvar remocao!', 16711680)
        end
    end
end
function alternarAtivacaoMensagem(p47)
    if u7[p47] then
        u7[p47].ativo = not u7[p47].ativo
        u7[p47].ultimo_envio = 0
        u19[u7[p47].id] = 0

        if salvarConfig() then
            local v48 = u7[p47].ativo and 'ativada' or 'desativada'

            sampAddChatMessage('[Auto Mensagens] Mensagem ' .. v48 .. ' e salva!', 65280)
        else
            sampAddChatMessage('[Auto Mensagens] ERRO ao salvar estado!', 16711680)
        end
    end
end
function enviarMensagemAutomatica(p49)
    if not sampIsLocalPlayerSpawned() then
        return false
    end

    local v50 = tostring(p49.prefixo)
    local v51 = tostring(p49.mensagem)

    if v50 ~= '' and v50 ~= 'nil' then
        v51 = v50 .. ' ' .. v51
    end

    sampSendChat(v51)

    return true
end
function abrirDialogNovaMensagem()
    u13 = 1
    u12 = true

    _ffi.fill(u15, _ffi.sizeof(u15), 0)
    _ffi.fill(u16, _ffi.sizeof(u16), 0)

    u17[0] = 60
end
function abrirDialogEditarMensagem(p52)
    if u7[p52] then
        u13 = 2
        u12 = true
        u14 = p52

        local v53 = tostring(u7[p52].prefixo)
        local v54 = tostring(u7[p52].mensagem)

        _ffi.fill(u15, _ffi.sizeof(u15), 0)
        _ffi.fill(u16, _ffi.sizeof(u16), 0)
        _ffi.copy(u15, v53)
        _ffi.copy(u16, v54)

        u17[0] = u7[p52].tempo
    end
end
function fecharDialog()
    u12 = false
    u13 = 0
    u14 = 0
end
function renderDialogNovaMensagem()
    _mimgui.SetNextWindowPos(_mimgui.ImVec2(500, 300), _mimgui.Cond.FirstUseEver)
    _mimgui.SetNextWindowSize(_mimgui.ImVec2(600, 350), _mimgui.Cond.FirstUseEver)

    if _mimgui.Begin(_UTF8('Nova Mensagem Automatica'), nil, _mimgui.WindowFlags.NoCollapse + _mimgui.WindowFlags.NoResize) then
        _mimgui.Text(_UTF8('Configure sua nova mensagem automatica:'))
        _mimgui.Separator()
        _mimgui.Spacing()
        _mimgui.Text(_UTF8('Prefixo (ex: /an):'))
        _mimgui.PushItemWidth(550)
        _mimgui.InputText(_UTF8('##prefixo_input'), u15, 256)
        _mimgui.PopItemWidth()
        _mimgui.TextWrapped(_UTF8('Deixe vazio para enviar apenas no chat normal'))
        _mimgui.Spacing()
        _mimgui.Spacing()
        _mimgui.Text(_UTF8('Mensagem:'))
        _mimgui.PushItemWidth(550)
        _mimgui.InputTextMultiline(_UTF8('##mensagem_input'), u16, 1024, _mimgui.ImVec2(550, 100))
        _mimgui.PopItemWidth()
        _mimgui.Spacing()
        _mimgui.Spacing()
        _mimgui.Text(_UTF8('Intervalo de tempo (segundos):'))
        _mimgui.PushItemWidth(200)
        _mimgui.InputInt(_UTF8('##tempo_input'), u17, 1, 10)
        _mimgui.PopItemWidth()

        if u17[0] < 1 then
            u17[0] = 1
        end
        if u17[0] > 3600 then
            u17[0] = 3600
        end

        _mimgui.Spacing()
        _mimgui.Spacing()
        _mimgui.Separator()
        _mimgui.Spacing()

        if _mimgui.Button(_UTF8('Criar Mensagem'), _mimgui.ImVec2(270, 40)) then
            local v55 = _ffi.string(u15)
            local v56 = _ffi.string(u16)

            if v56 == '' then
                sampAddChatMessage('[Auto Mensagens] A mensagem nao pode estar vazia!', 16711680)
            else
                adicionarMensagem(v55, v56, u17[0])
                sampAddChatMessage('[Auto Mensagens] Nova mensagem criada com sucesso!', 65280)
                fecharDialog()
            end
        end

        _mimgui.SameLine()

        if _mimgui.Button(_UTF8('Cancelar'), _mimgui.ImVec2(270, 40)) then
            fecharDialog()
        end

        _mimgui.End()
    end
end
function renderDialogEditarMensagem()
    _mimgui.SetNextWindowPos(_mimgui.ImVec2(500, 300), _mimgui.Cond.FirstUseEver)
    _mimgui.SetNextWindowSize(_mimgui.ImVec2(600, 350), _mimgui.Cond.FirstUseEver)

    if _mimgui.Begin(_UTF8('Editar Mensagem Automatica'), nil, _mimgui.WindowFlags.NoCollapse + _mimgui.WindowFlags.NoResize) then
        _mimgui.Text(_UTF8('Modifique sua mensagem automatica:'))
        _mimgui.Separator()
        _mimgui.Spacing()
        _mimgui.Text(_UTF8('Prefixo (ex: /an):'))
        _mimgui.PushItemWidth(550)
        _mimgui.InputText(_UTF8('##prefixo_edit'), u15, 256)
        _mimgui.PopItemWidth()
        _mimgui.TextWrapped(_UTF8('Deixe vazio para enviar apenas no chat normal'))
        _mimgui.Spacing()
        _mimgui.Spacing()
        _mimgui.Text(_UTF8('Mensagem:'))
        _mimgui.PushItemWidth(550)
        _mimgui.InputTextMultiline(_UTF8('##mensagem_edit'), u16, 1024, _mimgui.ImVec2(550, 100))
        _mimgui.PopItemWidth()
        _mimgui.Spacing()
        _mimgui.Spacing()
        _mimgui.Text(_UTF8('Intervalo de tempo (segundos):'))
        _mimgui.PushItemWidth(200)
        _mimgui.InputInt(_UTF8('##tempo_edit'), u17, 1, 10)
        _mimgui.PopItemWidth()

        if u17[0] < 1 then
            u17[0] = 1
        end
        if u17[0] > 3600 then
            u17[0] = 3600
        end

        _mimgui.Spacing()
        _mimgui.Spacing()
        _mimgui.Separator()
        _mimgui.Spacing()

        if _mimgui.Button(_UTF8('Salvar Alteracoes'), _mimgui.ImVec2(270, 40)) then
            local v57 = _ffi.string(u15)
            local v58 = _ffi.string(u16)

            if v58 == '' then
                sampAddChatMessage('[Auto Mensagens] A mensagem nao pode estar vazia!', 16711680)
            else
                editarMensagem(u14, v57, v58, u17[0])
                sampAddChatMessage('[Auto Mensagens] Mensagem editada com sucesso!', 65280)
                fecharDialog()
            end
        end

        _mimgui.SameLine()

        if _mimgui.Button(_UTF8('Cancelar'), _mimgui.ImVec2(270, 40)) then
            fecharDialog()
        end

        _mimgui.End()
    end
end

_mimgui.OnFrame(function()
    return u6[0]
end, function(_)
    _mimgui.SetNextWindowPos(_mimgui.ImVec2(400, 200), _mimgui.Cond.FirstUseEver)
    _mimgui.SetNextWindowSize(_mimgui.ImVec2(900, 600), _mimgui.Cond.FirstUseEver)

    if _mimgui.Begin(_UTF8('Sistema de Auto Mensagens - by NgsXraro'), u6, _mimgui.WindowFlags.NoCollapse) then
        local v59 = u18[0]

        _mimgui.Checkbox(_UTF8('Ativar Sistema de Auto Mensagens'), u18)

        if u18[0] ~= v59 then
            if salvarConfig() then
                if u18[0] then
                    sampAddChatMessage('[Auto Mensagens] Sistema ativado e salvo!', 65280)
                else
                    sampAddChatMessage('[Auto Mensagens] Sistema desativado e salvo!', 16711680)
                end
            else
                sampAddChatMessage('[Auto Mensagens] ERRO ao salvar estado do sistema!', 16711680)
            end
        end

        _mimgui.Separator()
        _mimgui.Spacing()

        if _mimgui.Button(_UTF8('Nova Mensagem Automatica'), _mimgui.ImVec2(250, 40)) then
            abrirDialogNovaMensagem()
        end

        _mimgui.SameLine()

        local v60, v61, v62 = ipairs(u7)
        local v63 = 0

        while true do
            local v64

            v62, v64 = v60(v61, v62)

            if v62 == nil then
                break
            end
            if v64.ativo then
                v63 = v63 + 1
            end
        end

        _mimgui.Text(_UTF8(string.format('Total de mensagens: %d | Ativas: %d', #u7, v63)))
        _mimgui.Spacing()
        _mimgui.Separator()
        _mimgui.Spacing()

        if _mimgui.BeginChild('lista_mensagens', _mimgui.ImVec2(870, 450), true) then
            if #u7 ~= 0 then
                local v65, v66, v67 = ipairs(u7)

                while true do
                    local v68

                    v67, v68 = v65(v66, v67)

                    if v67 == nil then
                        break
                    end

                    local v69 = v68.ativo and _mimgui.ImVec4(0, 1, 0, 1) or _mimgui.ImVec4(1, 0, 0, 1)
                    local v70 = v68.ativo and 'ATIVA' or 'INATIVA'

                    _mimgui.PushStyleColor(_mimgui.Col.Text, v69)
                    _mimgui.Text(_UTF8(string.format('[ID: %d] - %s', v68.id, v70)))
                    _mimgui.PopStyleColor()
                    _mimgui.Separator()

                    local v71 = tostring(v68.prefixo)
                    local v72 = '(sem prefixo)'

                    if v71 == '' then
                        v71 = v72
                    elseif v71 == 'nil' then
                        v71 = v72
                    end

                    _mimgui.Text(_UTF8(string.format('Prefixo: %s', v71)))

                    local v73 = tostring(v68.mensagem)

                    if string.len(v73) > 100 then
                        v73 = string.sub(v73, 1, 100) .. '...'
                    end

                    _mimgui.TextWrapped(_UTF8(string.format('Mensagem: %s', v73)))
                    _mimgui.Text(_UTF8(string.format('Intervalo: %d segundos', v68.tempo)))

                    if v68.ativo and u18[0] then
                        local v74 = v68.tempo - u19[v68.id]
                        local v75 = v74 < 0 and 0 or v74

                        _mimgui.Text(_UTF8(string.format('Proximo envio em: %d segundos', math.floor(v75))))

                        local v76 = u19[v68.id] / v68.tempo
                        local v77 = v76 > 1 and 1 or v76

                        _mimgui.ProgressBar(v77, _mimgui.ImVec2(400, 0), _UTF8(''))
                    end

                    _mimgui.Spacing()

                    local v78 = v68.ativo and _UTF8('Desativar') or _UTF8('Ativar')
                    local v79 = v68.ativo and _mimgui.ImVec4(1, 0.5, 0, 1) or _mimgui.ImVec4(0, 1, 0, 1)

                    _mimgui.PushStyleColor(_mimgui.Col.Button, v79)

                    if _mimgui.Button(v78 .. _UTF8('##ativar' .. v67), _mimgui.ImVec2(120, 30)) then
                        alternarAtivacaoMensagem(v67)
                    end

                    _mimgui.PopStyleColor()
                    _mimgui.SameLine()

                    if _mimgui.Button(_UTF8('Editar##edit' .. v67), _mimgui.ImVec2(120, 30)) then
                        abrirDialogEditarMensagem(v67)
                    end

                    _mimgui.SameLine()
                    _mimgui.PushStyleColor(_mimgui.Col.Button, _mimgui.ImVec4(1, 0, 0, 0.6))

                    if _mimgui.Button(_UTF8('Remover##remove' .. v67), _mimgui.ImVec2(120, 30)) then
                        removerMensagem(v67)
                    end

                    _mimgui.PopStyleColor()
                    _mimgui.SameLine()

                    if _mimgui.Button(_UTF8('Enviar Agora##enviar' .. v67), _mimgui.ImVec2(150, 30)) and enviarMensagemAutomatica(v68) then
                        u19[v68.id] = 0
                        v68.ultimo_envio = os.clock()

                        sampAddChatMessage('[Auto Mensagens] Mensagem enviada manualmente!', 65535)
                    end

                    _mimgui.Spacing()
                    _mimgui.Spacing()
                    _mimgui.Separator()
                    _mimgui.Spacing()
                    _mimgui.Spacing()
                end
            else
                _mimgui.SetCursorPosY(200)
                _mimgui.SetCursorPosX(250)
                _mimgui.Text(_UTF8('Nenhuma mensagem cadastrada ainda'))
                _mimgui.SetCursorPosX(200)
                _mimgui.TextWrapped(_UTF8("Clique em 'Nova Mensagem Automatica' para comecar"))
            end

            _mimgui.EndChild()
        end

        _mimgui.End()
    end
end)
_mimgui.OnFrame(function()
    return u12
end, function(_)
    if u13 ~= 1 then
        if u13 == 2 then
            renderDialogEditarMensagem()
        end
    else
        renderDialogNovaMensagem()
    end
end)

function main()
    if not (isSampfuncsLoaded() and isSampLoaded()) then
        return
    end

    while not isSampAvailable() do
        wait(0)
    end

    verificarCriarPasta()
    carregarConfig()
    sampAddChatMessage('[Auto Mensagens] Sistema carregado! Use /automsg para abrir o menu', 65280)
    sampAddChatMessage('[Auto Mensagens] Arquivo: moonloader/config/auto_mensagem/config.ini', 65535)
    sampRegisterChatCommand('automsg', function()
        u6[0] = not u6[0]
    end)

    while true do
        wait(0)

        if u18[0] and sampIsLocalPlayerSpawned() then
            local v80, v81, v82 = ipairs(u7)

            while true do
                local v83

                v82, v83 = v80(v81, v82)

                if v82 == nil then
                    break
                end
                if v83.ativo then
                    u19[v83.id] = u19[v83.id] + 1

                    if u19[v83.id] >= v83.tempo then
                        if enviarMensagemAutomatica(v83) then
                            v83.ultimo_envio = os.clock()
                            u19[v83.id] = 0

                            wait(100)
                        else
                            u19[v83.id] = v83.tempo - 5
                        end
                    end
                end
            end
        end

        wait(1000)
    end
end

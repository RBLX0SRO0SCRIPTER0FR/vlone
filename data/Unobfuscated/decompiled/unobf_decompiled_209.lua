
local _libsampevents = require('lib.samp.events')
local _encoding = require('encoding')
local _sslhttps = require('ssl.https')
local _fAwesome5 = require('fAwesome5')
local _memory = require('memory')
local _imgui = require('imgui')

require('vkeys')
require('dkjson')

local _ffi = require('ffi')

require('lib.moonloader')
require('lib.sampfuncs')

_encoding.default = 'CP1251'
u8 = _encoding.UTF8

local u8 = false
local u9 = false
local u10 = 0
local u11 = 0
local u12 = _imgui.ImGlyphRanges({
    _fAwesome5.min_range,
    _fAwesome5.max_range,
})
local u13 = 0
local u14 = 0
local u15 = 0.02
local u16 = _imgui.ImBuffer(128)

_imgui.ImBuffer(128)

local u17 = _imgui.ImBool(false)
local u18, u19 = getScreenResolution()
local u20 = {}
local u21 = ''
local u22 = 1
local u23 = 0
local u24 = {}
local u25 = 'moonloader/config/autologin.ini'
local u26 = 'MOD AUTOLOGIN ATUALIZADO CRIADO POR !2Dfxx \r\n\r\nHorizonte RP 1;\r\nLogin1:NOME:SENHA\r\nLogin2:NOME:SENHA\r\nLogin3:NOME:SENHA\r\nLogin4:NOME:SENHA\r\nLogin5:NOME:SENHA\r\nLogin6:NOME:SENHA\r\n\r\nHorizonte RP 2;\r\nLogin1:NOME:SENHA\r\nLogin2:NOME:SENHA\r\nLogin3:NOME:SENHA\r\nLogin4:NOME:SENHA\r\nLogin5:NOME:SENHA\r\nLogin6:NOME:SENHA\r\n\r\nHorizonte RP 3;\r\nLogin1:NOME:SENHA\r\nLogin2:NOME:SENHA\r\nLogin3:NOME:SENHA\r\nLogin4:NOME:SENHA\r\nLogin5:NOME:SENHA\r\nLogin6:NOME:SENHA\r\n\r\nHorizonte RP 4;\r\nLogin1:NOME:SENHA\r\nLogin2:NOME:SENHA\r\nLogin3:NOME:SENHA\r\nLogin4:NOME:SENHA\r\nLogin5:NOME:SENHA\r\nLogin6:NOME:SENHA'
local u27 = 'https://raw.githubusercontent.com/doisdee/teste/refs/heads/main/config.json'
local u28 = nil
local u29 = nil

function _imgui.BeforeDrawFrame()
    if fa_font == nil then
        local v30 = _imgui.ImFontConfig()

        v30.MergeMode = true

        if image_texture == nil then
            image_texture = _imgui.CreateTextureFromFile('moonloader/resource/!2Dfxx/image.png')
        end
        if background_texture == nil then
            background_texture = _imgui.CreateTextureFromFile('moonloader/resource/!2Dfxx/wallpaper.png')
        end

        mainFont = _imgui.GetIO().Fonts:AddFontFromFileTTF('C:\\Windows\\Fonts\\Arial.ttf', 16, v30)
        fa_font = _imgui.GetIO().Fonts:AddFontFromFileTTF('moonloader/resource/fonts/fontawesome-webfont.ttf', 14, v30, u12)
    end
end

if u28 == false then
    sampAddChatMessage('{FF0000}O script foi desativado pelo desenvolvedor!')
    sampAddChatMessage('{FF0000}O script foi desativado pelo desenvolvedor!')
    showErrorAndMinimize('{FF0000}O script foi desativado pelo desenvolvedor!')
else
    function parse_json(p31)
        return {
            status = false,
            discord = '',
            status = p31:match('"status"%s*:%s*(%w+)') == 'true',
            discord = p31:match('"discord"%s*:%s*"([^"]+)"'),
        }
    end
    function showErrorAndMinimize(p32)
        sampAddChatMessage(p32, -1)
        sampAddChatMessage('{00BFFF}Vamos te redirecionar em 5 segundos para adquirir permanente!', -1)
        lua_thread.create(function()
            local v33 = os.clock()

            while os.clock() - v33 < 5 do
                wait(0)
            end

            os.execute('start ' .. u29)
        end)
    end
    function carregarConfiguracoesOnline()
        local v34, v35 = _sslhttps.request(u27)

        if v35 == 200 and v34 then
            local v36 = parse_json(v34)

            if v36 then
                u28 = v36.status
                u29 = v36.discord
            else
                print('Erro ao carregar JSON')
            end
        else
            print('Erro na requisi\u{e7}\u{e3}o HTTPS: ' .. (v35 or 'desconhecido'))
        end
    end
    function initLoginBuffers()
        for v37 = 1, 4 do
            local v38 = 'Horizonte RP ' .. v37 .. ';'

            u20[v38] = {}

            for v39 = 1, 6 do
                u20[v38][v39] = {
                    name = _imgui.ImBuffer(128),
                    pass = _imgui.ImBuffer(128),
                }

                if u24[v38] then
                    if u24[v38][v39] then
                        u20[v38][v39].name.v = u24[v38][v39].name or ''
                        u20[v38][v39].pass.v = u24[v38][v39].pass or ''
                    end
                end
            end
        end
    end
    function loadLoginData()
        u24 = {}

        local v40 = ''
        local v41 = io.open(u25, 'r')

        if v41 then
            local v42, v43, v44 = v41:lines()

            while true do
                v44 = v42(v43, v44)

                if v44 == nil then
                    break
                end

                local _s = v44:gsub('%s+$', '')

                if _s:match('Horizonte RP %d+;') then
                    u24[_s] = {}
                    v40 = _s
                elseif _s:match('Login%d+:') and v40 ~= '' then
                    local v46 = tonumber(_s:match('Login(%d+):'))
                    local _Logind, v48 = _s:match('Login%d+:(.*):(.*)')

                    u24[v40][v46] = {
                        name = _Logind or '',
                        pass = v48 or '',
                    }
                end
            end

            v41:close()
        else
            local v49 = io.open(u25, 'w')

            if v49 then
                v49:write(u26)
                v49:close()
            end
        end
    end
    function saveLoginData()
        local v50 = io.open(u25, 'w')

        if v50 then
            v50:write('MOD AUTOLOGIN ATUALIZADO CRIADO POR !2Dfxx\n\n')

            for v51 = 1, 4 do
                local v52 = 'Horizonte RP ' .. v51 .. ';'

                v50:write(v52 .. '\n')

                if not u24[v52] then
                    u24[v52] = {}
                end

                for v53 = 1, 6 do
                    if not u24[v52][v53] then
                        u24[v52][v53] = {
                            name = '',
                            pass = '',
                        }
                    end

                    v50:write(string.format('Login%d:%s:%s\n', v53, u24[v52][v53].name, u24[v52][v53].pass))
                end
            end

            v50:close()

            u9 = true
            u11 = os.clock() + 1
        end
    end
    function loadLoginData()
        u24 = {}

        local v54 = ''
        local v55 = io.open(u25, 'r')

        if v55 then
            local v56, v57, v58 = v55:lines()

            while true do
                v58 = v56(v57, v58)

                if v58 == nil then
                    break
                end

                local _s2 = v58:gsub('%s+$', '')

                if _s2:match('Horizonte RP %d+;') then
                    u24[_s2] = {}
                    v54 = _s2
                elseif _s2:match('Login%d+:') and v54 ~= '' then
                    local v60 = tonumber(_s2:match('Login(%d+):'))
                    local _Logind2, v62 = _s2:match('Login%d+:(.*):(.*)')

                    u24[v54][v60] = {
                        name = _Logind2 or '',
                        pass = v62 or '',
                    }
                end
            end

            v55:close()
        else
            local v63 = io.open(u25, 'w')

            if v63 then
                v63:write(u26)
                v63:close()
            end
        end
    end

    carregarConfiguracoesOnline()

    function main()
        while not isSampAvailable() do
            wait(100)
        end

        repeat
            wait(0)
        until sampIsLocalPlayerSpawned()

        loadLoginData()
        initLoginBuffers()

        while true do
            wait(0)

            _imgui.Process = u17.v
        end
    end

    sampRegisterChatCommand('autologin', function()
        EnableMainMenu()
    end)
    carregarConfiguracoesOnline()

    local v67 = ((not doesFileExist(u25) or (function(p64)
        local v65 = io.open(p64, 'r')

        if not v65 then
            return nil
        end

        local _line = v65:read('*line')

        v65:close()

        return _line
    end)(u25) ~= 'MOD AUTOLOGIN ATUALIZADO CRIADO POR !2Dfxx') and true or false) and io.open(u25, 'w')

    if v67 then
        v67:write(u26)
        v67:close()
    end

    local u68 = {
        ['149.56.252.173:7777'] = 'Horizonte RP 1;',
        ['51.222.228.151:7777'] = 'Horizonte RP 2;',
        ['54.39.38.150:7777'] = 'Horizonte RP 3;',
        ['149.56.155.127:7777'] = 'Horizonte RP 4;',
    }

    function getServerIP()
        local v69, v70 = sampGetCurrentServerAddress()

        return v69 .. ':' .. v70
    end
    function getSenha()
        local v71 = u68[getServerIP()]

        if not v71 then
            return nil
        end

        local v72 = io.open(u25, 'r')

        if not v72 then
            sampAddChatMessage('{1E90FF}[AutoLogin] {FFFFFF}| Erro ao abrir arquivo de configuracao!')

            return nil
        end

        local v73 = sampGetPlayerNickname(select(2, sampGetPlayerIdByCharHandle(PLAYER_PED)))
        local v74, v75, v76 = v72:lines()
        local v77 = nil
        local v78 = false
        local v79 = false

        while true do
            v76 = v74(v75, v76)

            if v76 == nil then
                break
            end

            local _s3 = v76:gsub('%s+$', '')

            if _s3 == v71 then
                v78 = true
            elseif v78 and _s3:match('^Login%d+:') then
                local _Logind3, v82 = _s3:match('Login%d+:(.*):(.*)')

                if _Logind3 == v73 then
                    v79 = true

                    if v82 then
                        if v82 ~= '' then
                            v77 = v82
                        end
                    end

                    break
                end
            elseif _s3:match('Horizonte RP %d+;') and v78 then
                break
            end
        end

        v72:close()

        if v79 then
            return v77
        end

        sampAddChatMessage('{1E90FF}[AutoLogin] {FFFFFF}| Nao foi encontrado um login registrado para {FF0000}' .. v73 .. '{FFFFFF} neste servidor!')

        return nil
    end
    function salvarSenha()
        local v83 = ({
            'Horizonte RP 1;',
            'Horizonte RP 2;',
            'Horizonte RP 3;',
            'Horizonte RP 4;',
        })[u22]

        if v83 then
            local _v = u16.v
            local v85 = {}
            local v86 = io.open(u25, 'r')

            if v86 then
                local v87, v88, v89 = v86:lines()

                while true do
                    v89 = v87(v88, v89)

                    if v89 == nil then
                        break
                    end

                    table.insert(v85, v89)
                end

                v86:close()
            else
                print('Erro ao abrir o arquivo INI para leitura.')
            end

            local v90 = io.open(u25, 'w')

            if v90 then
                local v91, v92, v93 = ipairs(v85)
                local v94 = false

                while true do
                    local v95

                    v93, v95 = v91(v92, v93)

                    if v93 == nil then
                        break
                    end
                    if v95 == v83 then
                        v90:write(v95 .. '\n')

                        v94 = true
                    elseif v94 and v95:match('^Senha:') then
                        v90:write('Senha:' .. _v .. '\n')

                        v94 = false
                    else
                        v90:write(v95 .. '\n')
                    end
                end

                v90:close()
            else
                print('Erro ao abrir o arquivo INI para escrita.')
            end

            u9 = true
            u11 = os.clock() + 4
        else
            print('Servidor nao encontrado na lista!')
        end
    end

    local u96 = false

    function enableDialog(p97)
        _memory.setint32(sampGetDialogInfoPtr() + 40, p97 and 1 or 0, true)
        sampToggleCursor(true)
    end
    function _libsampevents.onShowDialog(p98, _, _, _, _, _)
        u23 = u23 + 1

        if u23 ~= 1 then
            if u23 == 2 then
                if u28 == false then
                    sampAddChatMessage('{FF0000}O script foi desativado pelo desenvolvedor!')
                    sampAddChatMessage('{FF0000}O script foi desativado pelo desenvolvedor!')
                    showErrorAndMinimize('{FF0000}O script foi desativado pelo desenvolvedor!')
                    os.execute('explorer https://discord.com/invite/XD97CCTUh2')

                    return
                end
                if u96 then
                    return
                end

                local v99 = getSenha()

                if v99 then
                    u96 = true

                    sampSendDialogResponse(p98, 1, 0, v99)
                    lua_thread.create(function()
                        enableDialog(false)
                    end)
                end
            end
        else
            if u28 == false then
                sampAddChatMessage('{FF0000}O script foi desativado pelo desenvolvedor!')
                sampAddChatMessage('{FF0000}O script foi desativado pelo desenvolvedor!')
                showErrorAndMinimize('{FF0000}O script foi desativado pelo desenvolvedor!')

                return
            end

            sampSendDialogResponse(p98, 1, 0, '')
        end

        return true
    end
    function _imgui.OnDrawFrame()
        if u17.v then
            _imgui.SetNextWindowPos(_imgui.ImVec2(u18 / 2, u19 / 2), _imgui.Cond.FirstUseEver, _imgui.ImVec2(0.5, 0.5))
            _imgui.SetNextWindowSize(_imgui.ImVec2(540, 360), _imgui.Cond.FirstUseEver)
            _imgui.Begin('', u17, _imgui.WindowFlags.NoTitleBar + _imgui.WindowFlags.NoMove + _imgui.WindowFlags.NoResize)

            if background_texture then
                _imgui.SetCursorPos(_imgui.ImVec2(0, 0))
                _imgui.Image(background_texture, _imgui.ImVec2(540, 360))
            end

            _imgui.SetCursorPos(_imgui.ImVec2(505, 6))

            if _imgui.Button(_fAwesome5.ICON_FA_TIMES .. '', _imgui.ImVec2(20, 20)) then
                u17.v = not u17.v
            end
            if image_texture then
                _imgui.SetCursorPos(_imgui.ImVec2(245, 6))
                _imgui.Image(image_texture, _imgui.ImVec2(60, 60))
            end

            _imgui.PushStyleColor(_imgui.Col.Button, _imgui.ImVec4(0, 0, 0, 0.9))
            _imgui.PushStyleColor(_imgui.Col.ButtonHovered, _imgui.ImVec4(0, 0, 0, 0.9))
            _imgui.PushStyleColor(_imgui.Col.ButtonActive, _imgui.ImVec4(0, 0, 0, 0.9))
            _imgui.SetCursorPos(_imgui.ImVec2(25, 25))
            _imgui.Button('Horizonte RP', _imgui.ImVec2(190, 37))
            _imgui.PopStyleColor(3)
            _imgui.SetCursorPos(_imgui.ImVec2(170, 28))
            _imgui.Button(tostring(u22), _imgui.ImVec2(30, 30))
            _imgui.SetCursorPos(_imgui.ImVec2(35, 70))
            _imgui.Separator()
            _imgui.SetCursorPos(_imgui.ImVec2(25, 90))
            _imgui.BeginChild('ButtonPanel', _imgui.ImVec2(180, 245), true)

            local v100, v101, v102 = ipairs({
                'Horizonte RP 1',
                'Horizonte RP 2',
                'Horizonte RP 3',
                'Horizonte RP 4',
            })

            while true do
                local v103

                v102, v103 = v100(v101, v102)

                if v102 == nil then
                    break
                end

                _imgui.SetCursorPos(_imgui.ImVec2(15, 10 + (v102 - 1) * 60))

                if _imgui.Button(_fAwesome5.ICON_FA_WIFI .. ' ' .. v103, _imgui.ImVec2(150, 43)) then
                    u21 = v103
                    u8 = true
                    u10 = os.clock() + 1
                    u22 = v102
                end
            end

            _imgui.EndChild()
            _imgui.SetCursorPos(_imgui.ImVec2(240, 90))
            _imgui.BeginChild('LoginGrid', _imgui.ImVec2(260, 180), true)

            local v104 = 'Horizonte RP ' .. u22 .. ';'

            _imgui.Columns(3, '##logincols', true)
            _imgui.SetColumnWidth(0, 60)
            _imgui.SetColumnWidth(1, 100)
            _imgui.SetColumnWidth(2, 100)
            _imgui.Text('Login')
            _imgui.NextColumn()
            _imgui.Text('Nome')
            _imgui.NextColumn()
            _imgui.Text('Senha')
            _imgui.NextColumn()
            _imgui.Separator()

            for v105 = 1, 6 do
                _imgui.Text('Login' .. v105)
                _imgui.NextColumn()
                _imgui.PushID('name' .. v105)
                _imgui.PushItemWidth(-1)
                _imgui.InputText('##name', u20[v104][v105].name)
                _imgui.PopItemWidth()
                _imgui.PopID()
                _imgui.NextColumn()
                _imgui.PushID('pass' .. v105)
                _imgui.PushItemWidth(-1)
                _imgui.InputText('##pass', u20[v104][v105].pass, _imgui.InputTextFlags.Password)
                _imgui.PopItemWidth()
                _imgui.PopID()
                _imgui.NextColumn()
            end

            _imgui.Columns(1)
            _imgui.EndChild()
            _imgui.SetCursorPos(_imgui.ImVec2(450, 320))

            if _imgui.Button(_fAwesome5.ICON_FA_SAVE .. ' Salvar', _imgui.ImVec2(80, 30)) then
                for v106 = 1, 4 do
                    local v107 = 'Horizonte RP ' .. v106 .. ';'

                    if not u24[v107] then
                        u24[v107] = {}
                    end

                    for v108 = 1, 6 do
                        u24[v107][v108] = {
                            name = u20[v107][v108].name.v,
                            pass = u20[v107][v108].pass.v,
                        }
                    end
                end

                saveLoginData()
            end
            if u8 then
                u13 = u10 - os.clock() > 0 and math.min(1, u13 + u15) or math.max(0, u13 - u15)

                if u13 == 0 then
                    u8 = false
                end

                _imgui.PushStyleColor(_imgui.Col.WindowBg, _imgui.ImVec4(0.2, 0.2, 0.2, u13))
                _imgui.PushStyleVar(_imgui.StyleVar.WindowRounding, 10)
                _imgui.SetNextWindowPos(_imgui.ImVec2(u18 / 2, u19 / 2 + 230), _imgui.Cond.Always, _imgui.ImVec2(0.5, 0.5))
                _imgui.SetNextWindowSize(_imgui.ImVec2(210, 50), _imgui.Cond.Always)
                _imgui.Begin('Aviso', nil, _imgui.WindowFlags.NoTitleBar + _imgui.WindowFlags.NoMove + _imgui.WindowFlags.NoResize)
                _imgui.SetCursorPos(_imgui.ImVec2(5, 19))
                _imgui.PushStyleColor(_imgui.Col.Text, _imgui.ImVec4(1, 1, 1, u13))
                _imgui.Text(_fAwesome5.ICON_FA_INFO_CIRCLE .. ' ' .. u21 .. ' Selecionado!')
                _imgui.PopStyleColor()
                _imgui.End()
                _imgui.PopStyleVar()
                _imgui.PopStyleColor()
            end
            if u9 then
                u14 = u11 - os.clock() > 0 and math.min(1, u14 + u15) or math.max(0, u14 - u15)

                if u14 == 0 then
                    u9 = false
                end

                _imgui.PushStyleColor(_imgui.Col.WindowBg, _imgui.ImVec4(0, 0.6, 0, u14))
                _imgui.PushStyleVar(_imgui.StyleVar.WindowRounding, 10)
                _imgui.SetNextWindowPos(_imgui.ImVec2(u18 / 2, u19 / 2 + 230), _imgui.Cond.Always, _imgui.ImVec2(0.5, 0.5))
                _imgui.SetNextWindowSize(_imgui.ImVec2(210, 50), _imgui.Cond.Always)
                _imgui.Begin('Senha Salva', nil, _imgui.WindowFlags.NoTitleBar + _imgui.WindowFlags.NoMove + _imgui.WindowFlags.NoResize)
                _imgui.SetCursorPos(_imgui.ImVec2(10, 19))
                _imgui.PushStyleColor(_imgui.Col.Text, _imgui.ImVec4(1, 1, 1, u14))
                _imgui.Text(_fAwesome5.ICON_FA_CHECK_CIRCLE .. ' Dados salvos com sucesso!')
                _imgui.PopStyleColor()
                _imgui.End()
                _imgui.PopStyleVar()
                _imgui.PopStyleColor()
            end

            _imgui.SetCursorPos(_imgui.ImVec2(270, 290))

            if _imgui.Button(_fAwesome5.ICON_FA_LINK .. u8(' !2Dfxx Mods'), _imgui.ImVec2(150, 43)) then
                os.execute('explorer https://discord.com/invite/XD97CCTUh2')
            end

            _imgui.End()
        end
    end
    function EnableMainMenu()
        u17.v = not u17.v
        _imgui.Process = u17.v
    end
    function Dark()
        local v109 = _imgui.GetStyle()
        local _Colors = v109.Colors
        local _Col = _imgui.Col
        local _ImVec4 = _imgui.ImVec4

        v109.WindowRounding = 0
        v109.WindowTitleAlign = _imgui.ImVec2(0.5, 0.5)
        v109.ChildWindowRounding = 4
        v109.FrameRounding = 6
        v109.ItemSpacing = _imgui.ImVec2(5, 4)
        v109.ScrollbarSize = 15
        v109.ScrollbarRounding = 15
        v109.GrabMinSize = 15
        v109.GrabRounding = 7
        v109.WindowPadding = _imgui.ImVec2(4, 4)
        v109.ChildWindowRounding = 8
        v109.FramePadding = _imgui.ImVec2(3.5, 3.5)
        _Colors[_Col.Text] = _ImVec4(0, 1, 1, 1)
        _Colors[_Col.TextDisabled] = _ImVec4(0, 0.4, 0.41, 1)
        _Colors[_Col.WindowBg] = _ImVec4(0, 0, 0, 0)
        _Colors[_Col.ChildWindowBg] = _ImVec4(0, 0, 0, 0)
        _Colors[_Col.Border] = _ImVec4(0, 1, 1, 0.65)
        _Colors[_Col.BorderShadow] = _ImVec4(0, 0, 0, 0)
        _Colors[_Col.FrameBg] = _ImVec4(0.44, 0.8, 0.8, 0.18)
        _Colors[_Col.FrameBgHovered] = _ImVec4(0.44, 0.8, 0.8, 0.27)
        _Colors[_Col.FrameBgActive] = _ImVec4(0.44, 0.81, 0.86, 0.66)
        _Colors[_Col.TitleBg] = _ImVec4(0.14, 0.18, 0.21, 0.73)
        _Colors[_Col.TitleBgCollapsed] = _ImVec4(0, 0, 0, 0.54)
        _Colors[_Col.TitleBgActive] = _ImVec4(0, 1, 1, 0.27)
        _Colors[_Col.MenuBarBg] = _ImVec4(0, 0, 0, 0.2)
        _Colors[_Col.ScrollbarBg] = _ImVec4(0.22, 0.29, 0.3, 0.71)
        _Colors[_Col.ScrollbarGrab] = _ImVec4(0, 1, 1, 0.44)
        _Colors[_Col.ScrollbarGrabHovered] = _ImVec4(0, 1, 1, 0.74)
        _Colors[_Col.ScrollbarGrabActive] = _ImVec4(0, 1, 1, 1)
        _Colors[_Col.ComboBg] = _ImVec4(0.16, 0.24, 0.22, 0.6)
        _Colors[_Col.CheckMark] = _ImVec4(0, 1, 1, 0.68)
        _Colors[_Col.SliderGrab] = _ImVec4(0, 1, 1, 0.36)
        _Colors[_Col.SliderGrabActive] = _ImVec4(0, 1, 1, 0.76)
        _Colors[_Col.Button] = _ImVec4(0, 0.65, 0.65, 0.46)
        _Colors[_Col.ButtonHovered] = _ImVec4(0.01, 1, 1, 0.43)
        _Colors[_Col.ButtonActive] = _ImVec4(0, 1, 1, 0.62)
        _Colors[_Col.Header] = _ImVec4(0, 1, 1, 0.33)
        _Colors[_Col.HeaderHovered] = _ImVec4(0, 1, 1, 0.42)
        _Colors[_Col.HeaderActive] = _ImVec4(0, 1, 1, 0.54)
        _Colors[_Col.ResizeGrip] = _ImVec4(0, 1, 1, 0.54)
        _Colors[_Col.ResizeGripHovered] = _ImVec4(0, 1, 1, 0.74)
        _Colors[_Col.ResizeGripActive] = _ImVec4(0, 1, 1, 1)
        _Colors[_Col.CloseButton] = _ImVec4(0, 0.78, 0.78, 0.35)
        _Colors[_Col.CloseButtonHovered] = _ImVec4(0, 0.78, 0.78, 0.47)
        _Colors[_Col.CloseButtonActive] = _ImVec4(0, 0.78, 0.78, 1)
        _Colors[_Col.PlotLines] = _ImVec4(0, 1, 1, 1)
        _Colors[_Col.PlotLinesHovered] = _ImVec4(0, 1, 1, 1)
        _Colors[_Col.PlotHistogram] = _ImVec4(0, 1, 1, 1)
        _Colors[_Col.PlotHistogramHovered] = _ImVec4(0, 1, 1, 1)
        _Colors[_Col.TextSelectedBg] = _ImVec4(0, 1, 1, 0.22)
        _Colors[_Col.ModalWindowDarkening] = _ImVec4(0.04, 0.1, 0.09, 0.51)
    end

    Dark()
    _ffi.cdef([[int __stdcall GetVolumeInformationA(
    const char* lpRootPathName,
    char* lpVolumeNameBuffer,
    uint32_t nVolumeNameSize,
    uint32_t* lpVolumeSerialNumber,
    uint32_t* lpMaximumComponentLength,
    uint32_t* lpFileSystemFlags,
    char* lpFileSystemNameBuffer,
    uint32_t nFileSystemNameSize
);
]])

    local _unsignedlong1 = _ffi.new('unsigned long[1]', 0)

    _ffi.C.GetVolumeInformationA(nil, nil, 0, _unsignedlong1, nil, nil, nil, 0)

    local u114 = tostring(_unsignedlong1[0])

    function verify_session()
        local v115, v116, v117 = ipairs(serialverificado)

        while true do
            local v118

            v117, v118 = v115(v116, v117)

            if v117 == nil then
                break
            end
            if string.lower(v118) == string.lower(u114) then
                return true
            end
        end

        return false
    end
    function serialNumberFunction()
        sampAddChatMessage('{00FF00}Seu codigo de acesso: {FF0000}' .. u114)
    end
end

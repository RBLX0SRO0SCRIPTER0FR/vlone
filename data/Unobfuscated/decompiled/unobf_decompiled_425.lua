
require('lib.moonloader')

local _memory = require('memory')
local _inicfg = require('inicfg')
local _imgui = require('imgui')
local _encoding = require('encoding')
local _fAwesome5 = require('fAwesome5')
local u6 = nil
local u7 = _imgui.ImGlyphRanges({
    _fAwesome5.min_range,
    _fAwesome5.max_range,
})

_encoding.default = 'CP1251'
u8 = _encoding.UTF8

local u8 = 'moonloader\\config\\sensfix.ini'
local u9 = _imgui.ImBool(false)

_imgui.ImBuffer(256)

local u10 = _imgui.ImBool(false)

_encoding.default = 'CP1251'
u8 = _encoding.UTF8

function _imgui.BeforeDrawFrame()
    if u6 == nil then
        local v11 = _imgui.ImFontConfig()

        v11.MergeMode = true
        u6 = _imgui.GetIO().Fonts:AddFontFromFileTTF('moonloader/resource/fonts/fa-solid-900.ttf', 13, v11, u7)
    end
end
function _imgui.OnDrawFrame()
    local v12, v13 = getScreenResolution()

    if u9.v then
        _imgui.SetNextWindowPos(_imgui.ImVec2(v12 / 2, v13 / 2), _imgui.Cond.FirstUseEver, _imgui.ImVec2(0.5, 0.5))
        _imgui.SetMouseCursor(-1)

        _imgui.ShowCursor = true

        _imgui.SetNextWindowSize(_imgui.ImVec2(370, 290), _imgui.Cond.FirstUseEver)
        _imgui.Begin(_fAwesome5.ICON_FA_COGS .. u8(' Sensa V2'), u9, _imgui.WindowFlags.NoResize + _imgui.WindowFlags.NoMove + _imgui.WindowFlags.NoCollapse)

        if u10.v then
            _imgui.SetCursorPosX((_imgui.GetWindowSize().x - _imgui.CalcTextSize(u8('Atualizacoes recentes do script:')).x) / 2)
            _imgui.Text(u8('Atualizacoes recentes do script:'))
            _imgui.Separator()
            _imgui.BulletText(u8('Visual Imgui atualizado'))
            _imgui.BulletText(u8('Sensibilidade unificada.'))
            _imgui.Spacing()
            _imgui.BulletText(u8('Grupos de armas com sensibilidade unificadas:'))

            local v14 = _imgui.ImVec2(_imgui.GetWindowWidth() * 0.8, 120)

            _imgui.BeginChild('WeaponGroups', v14, true)
            _imgui.BulletText(u8(' Combat Shotgun, Shotgun e Sawed-Off'))
            _imgui.BulletText(u8(' Silenced, Colt 45, Uzi, Tec 9 e Desert Eagle'))
            _imgui.BulletText(u8(' Sniper e Rifle'))
            _imgui.BulletText(u8(' M4 e AK'))
            _imgui.EndChild()
            _imgui.Separator()
            _imgui.SetCursorPosX((_imgui.GetWindowSize().x - 100) / 2)

            if _imgui.Button(u8('Voltar'), _imgui.ImVec2(100, 25)) then
                u10.v = false
            end
        else
            local v15 = 150
            local _x = _imgui.GetWindowSize().x

            _imgui.SetCursorPosX((_x - v15) / 2)

            if _imgui.Button(_fAwesome5.ICON_FA_INFO_CIRCLE .. u8(' Mostrar Atualizacoes'), _imgui.ImVec2(v15, 20)) then
                u10.v = true
            end

            _imgui.Separator()
            _imgui.PushItemWidth(130)

            global = _imgui.InputFloat(_fAwesome5.ICON_FA_GLOBE .. u8(' Sensibilidade Global'), mainGlobal, 0.1, 10)

            if global then
                mainGlobal.v = LimitInputInt(mainGlobal.v)
            end

            _imgui.Separator()

            AK47 = _imgui.InputFloat(_fAwesome5.ICON_FA_CROSSHAIRS .. u8(' AK47 / M4'), mainAK47, 0.1, 10)

            if AK47 then
                mainAK47.v = LimitInputInt(mainAK47.v)
            end

            sniper = _imgui.InputFloat(_fAwesome5.ICON_FA_CROSSHAIRS .. u8(' Sniper / Rifle'), mainSniper, 0.1, 10)

            if sniper then
                mainSniper.v = LimitInputInt(mainSniper.v)
            end

            deagle = _imgui.InputFloat(_fAwesome5.ICON_FA_CROSSHAIRS .. u8(' Pistolas'), mainDeagle, 0.1, 10)

            if deagle then
                mainDeagle.v = LimitInputInt(mainDeagle.v)
            end

            shotgun = _imgui.InputFloat(_fAwesome5.ICON_FA_CROSSHAIRS .. u8(' Shotguns'), mainShotgun, 0.1, 10)
            mainShotgun.v = LimitInputInt(mainShotgun.v)
            mp5 = _imgui.InputFloat(_fAwesome5.ICON_FA_CROSSHAIRS .. u8(' MP5'), mainMP5, 0.1, 10)
            mainMP5.v = LimitInputInt(mainMP5.v)

            _imgui.Separator()

            if _imgui.Button(_fAwesome5.ICON_FA_SAVE .. u8(' Salvar'), _imgui.ImVec2(130, 20)) then
                savecfg(mainGlobal, mainAK47, mainSniper, mainDeagle, mainShotgun, mainMP5)
                sampAddChatMessage('Sensa: Configuracoes salvas.', 16777215)
                addOneOffSound(0, 0, 0, 1057)
            end
        end

        _imgui.Separator()
        _imgui.SetCursorPosX(_imgui.GetWindowSize().x - _imgui.CalcTextSize(u8('Script Modificado por: !2Dfxx')).x - 105)
        _imgui.TextColored(_imgui.ImVec4(0, 0, 0.5, 1), u8('Script Modificado por: !2Dfxx'))
        _imgui.End()
    end
end
function savecfg(p17, p18, p19, p20, p21, p22)
    prv()

    settings.sensfix.global = p17.v
    settings.sensfix.aiming_ak47 = p18.v
    settings.sensfix.aiming_sniper = p19.v
    settings.sensfix.aiming_deagle = p20.v
    settings.sensfix.aiming_shotgun = p21.v
    settings.sensfix.aiming_mp5 = p22.v

    _inicfg.save(settings, '..\\config\\sensfix.ini')
end
function LimitInputInt(p23)
    return p23 == nil and 0 or (p23 > 100 and 100 or (p23 < 0 and 0 or p23))
end
function prv()
    if not doesDirectoryExist('moonloader\\config') then
        createDirectory('moonloader\\config')
    end

    settings = _inicfg.load(nil, u8)

    if settings == nil or (settings.sensfix.aiming_sniper == nil or (settings.sensfix.aiming_ak47 == nil or (settings.sensfix.global == nil or (settings.sensfix.aiming_deagle == nil or (settings.sensfix.aiming_shotgun == nil or settings.sensfix.aiming_mp5 == nil))))) then
        local v24 = {
            sensfix = {
                aiming_mp5 = 0.00875,
                aiming_sniper = 0.01225,
                aiming_ak47 = 0.00875,
                global = 0.01725,
                aiming_shotgun = 0.00875,
                aiming_deagle = 0.01225,
            },
        }
        local v25 = _inicfg.load(v24, '..\\config\\sensfix.ini')

        _inicfg.save(v25, '..\\config\\sensfix.ini')
        _inicfg.load(nil, u8)
    end
end
function main()
    if isSampfuncsLoaded() and isSampLoaded() then
        repeat
            wait(0)
        until isSampAvailable()

        BiblaDownloding()
        lua_thread.create(function()
            prv()

            mainGlobal = _imgui.ImFloat(settings.sensfix.global)
            mainAK47 = _imgui.ImFloat(settings.sensfix.aiming_ak47)
            mainSniper = _imgui.ImFloat(settings.sensfix.aiming_sniper)
            mainDeagle = _imgui.ImFloat(settings.sensfix.aiming_deagle)
            mainShotgun = _imgui.ImFloat(settings.sensfix.aiming_shotgun)
            mainMP5 = _imgui.ImFloat(settings.sensfix.aiming_mp5)

            sampRegisterChatCommand('sensa', gg)

            while true do
                wait(0)

                weap = getCurrentCharWeapon(PLAYER_PED)

                if isKeyDown(VK_RBUTTON) and (weap == 30 or weap == 31) then
                    sensa(settings.sensfix.aiming_ak47)
                elseif isKeyDown(VK_RBUTTON) and (weap == 33 or weap == 34) then
                    sensa(settings.sensfix.aiming_sniper)
                elseif isKeyDown(VK_RBUTTON) and (weap == 24 or (weap == 23 or (weap == 22 or (weap == 28 or weap == 32)))) then
                    sensa(settings.sensfix.aiming_deagle)
                elseif isKeyDown(VK_RBUTTON) and weap == 29 then
                    sensa(settings.sensfix.aiming_mp5)
                elseif isKeyDown(VK_RBUTTON) and (weap == 25 or (weap == 26 or weap == 27)) then
                    sensa(settings.sensfix.aiming_shotgun)
                else
                    sensa(settings.sensfix.global)
                end

                _imgui.Process = u9.v
            end
        end)
    end
end
function gg()
    u9.v = not u9.v
    _imgui.Process = u9.v
    mainGlobal = _imgui.ImFloat(settings.sensfix.global)
    mainAK47 = _imgui.ImFloat(settings.sensfix.aiming_ak47)
    mainSniper = _imgui.ImFloat(settings.sensfix.aiming_sniper)
    mainDeagle = _imgui.ImFloat(settings.sensfix.aiming_deagle)
    mainShotgun = _imgui.ImFloat(settings.sensfix.aiming_shotgun)
    mainMP5 = _imgui.ImFloat(settings.sensfix.aiming_mp5)
end
function sensa(p26)
    _memory.setfloat(11987996, p26 / 1000, false)
    _memory.setfloat(11987992, p26 / 1000, false)
end
function onScriptLoad(p27)
    if p27 == thisScript() then
        _memory.setuint32(5382798, 11987996)
    end
end
function BiblaDownloding()
    if not doesDirectoryExist('moonloader/resource/fonts') then
        createDirectory('moonloader/resource/fonts')
    end
    if not doesFileExist('moonloader/lib/fAwesome5.lua') then
        downloadUrlToFile('https://drive.google.com/uc?export=download&id=12yp9hvOZIWkyu3wf39cDiJPgMCSVA67l', 'moonloader/lib/fAwesome5.lua')
    end
    if not doesFileExist('moonloader/resource/fonts/fa-solid-900.ttf') then
        downloadUrlToFile('https://drive.google.com/uc?export=download&id=1Xv_-X37Nm0aIn1SHwLbmvfw-gquDQrRH', 'moonloader/resource/fonts/fa-solid-900.ttf')
    end
    if not doesFileExist('moonloader/lib/fontawesome-webfont.ttf') then
        downloadUrlToFile('https://drive.google.com/uc?authuser=0&id=1BPaovp_VrLt-tZ_CqypZmJtMEpg0ve-J&export=download', 'moonloader/lib/fontawesome-webfont.ttf')
    end
end
function apply_custom_style()
    _imgui.SwitchContext()

    local v28 = _imgui.GetStyle()
    local _Colors = v28.Colors
    local _Col = _imgui.Col
    local _ImVec4 = _imgui.ImVec4
    local _ = _imgui.ImVec2

    v28.WindowPadding = _imgui.ImVec2(8, 8)
    v28.WindowRounding = 6
    v28.ChildWindowRounding = 5
    v28.FramePadding = _imgui.ImVec2(5, 3)
    v28.FrameRounding = 3
    v28.ItemSpacing = _imgui.ImVec2(5, 4)
    v28.ItemInnerSpacing = _imgui.ImVec2(4, 4)
    v28.IndentSpacing = 21
    v28.ScrollbarSize = 10
    v28.ScrollbarRounding = 13
    v28.GrabMinSize = 8
    v28.GrabRounding = 1
    v28.WindowTitleAlign = _imgui.ImVec2(0.5, 0.5)
    v28.ButtonTextAlign = _imgui.ImVec2(0.5, 0.5)

    local v32 = _ImVec4(0.05, 0.05, 0.06, 1)
    local v33 = _ImVec4(0.07, 0.07, 0.08, 1)
    local v34 = _ImVec4(0.1, 0.1, 0.12, 1)
    local v35 = _ImVec4(0.12, 0.12, 0.13, 1)
    local v36 = _ImVec4(0, 0, 0.5, 1)
    local v37 = _ImVec4(0, 0, 0.5, 1)
    local v38 = _ImVec4(0, 0, 0.5, 1)

    _Colors[_Col.Text] = _ImVec4(0.9, 0.9, 0.95, 1)
    _Colors[_Col.TextDisabled] = _ImVec4(0.3, 0.3, 0.3, 1)
    _Colors[_Col.WindowBg] = v32
    _Colors[_Col.ChildWindowBg] = v33
    _Colors[_Col.PopupBg] = _ImVec4(0.06, 0.06, 0.07, 0.94)
    _Colors[_Col.Border] = v35
    _Colors[_Col.BorderShadow] = _ImVec4(0, 0, 0, 0)
    _Colors[_Col.FrameBg] = v33
    _Colors[_Col.FrameBgHovered] = v34
    _Colors[_Col.FrameBgActive] = v36
    _Colors[_Col.TitleBg] = v32
    _Colors[_Col.TitleBgActive] = v33
    _Colors[_Col.TitleBgCollapsed] = _ImVec4(0, 0, 0, 0.5)
    _Colors[_Col.MenuBarBg] = v33
    _Colors[_Col.ScrollbarBg] = _ImVec4(0.02, 0.02, 0.03, 0.39)
    _Colors[_Col.ScrollbarGrab] = v36
    _Colors[_Col.ScrollbarGrabHovered] = v37
    _Colors[_Col.ScrollbarGrabActive] = v38
    _Colors[_Col.CheckMark] = v38
    _Colors[_Col.SliderGrab] = v36
    _Colors[_Col.SliderGrabActive] = v38
    _Colors[_Col.Button] = v36
    _Colors[_Col.ButtonHovered] = v37
    _Colors[_Col.ButtonActive] = v38
    _Colors[_Col.Header] = v36
    _Colors[_Col.HeaderHovered] = v37
    _Colors[_Col.HeaderActive] = v38
    _Colors[_Col.ResizeGrip] = v36
    _Colors[_Col.ResizeGripHovered] = v37
    _Colors[_Col.ResizeGripActive] = v38
    _Colors[_Col.CloseButton] = _ImVec4(0.2, 0.2, 0.25, 0.3)
    _Colors[_Col.CloseButtonHovered] = _ImVec4(0.4, 0.4, 0.5, 0.4)
    _Colors[_Col.CloseButtonActive] = _ImVec4(0.5, 0.2, 0.2, 1)
    _Colors[_Col.PlotLines] = _ImVec4(0.6, 0.6, 0.6, 1)
    _Colors[_Col.PlotLinesHovered] = v36
    _Colors[_Col.PlotHistogram] = v36
    _Colors[_Col.PlotHistogramHovered] = v38
    _Colors[_Col.TextSelectedBg] = v36
    _Colors[_Col.ModalWindowDarkening] = _ImVec4(0.2, 0.2, 0.2, 0.6)
end

apply_custom_style()

function onScriptTerminate(p39, _)
    if p39 == thisScript() then
        _memory.setuint32(5382798, 11987992)
    end
end

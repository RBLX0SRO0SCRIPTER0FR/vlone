
require('lib.moonloader')
require('lib.sampfuncs')

local _imgui = require('imgui')
local _memory = require('memory')
local _dkjson = require('dkjson')
local u4 = {
    window = {
        visible = _imgui.ImBool(false),
    },
    vehicle = {
        mass = _imgui.ImFloat(0),
        rotational_mass = _imgui.ImFloat(0),
        drag_multiplier = _imgui.ImFloat(0),
        center_of_mass = _imgui.ImFloat3(0, 0, 0),
        submerged_percent = _imgui.ImInt(0),
        traction_multiplier = _imgui.ImFloat(0),
        traction_loss = _imgui.ImFloat(0),
        traction_bias = _imgui.ImFloat(0),
        collision_damage = _imgui.ImFloat(0),
        seat_offset = _imgui.ImFloat(0),
        drive_type = _imgui.ImInt(0),
        engine_type = _imgui.ImInt(0),
        gears = _imgui.ImInt(0),
        engine_acceleration = _imgui.ImFloat(0),
        engine_inertia = _imgui.ImFloat(0),
        brakes = _imgui.ImFloat(0),
        brake_bias = _imgui.ImFloat(0),
        abs_enabled = _imgui.ImInt(0),
        steering_lock = _imgui.ImFloat(0),
        suspension_force = _imgui.ImFloat(0),
        suspension_damping = _imgui.ImFloat(0),
        suspension_high_speed_damping = _imgui.ImFloat(0),
        suspension_upper_limit = _imgui.ImFloat(0),
        suspension_lower_limit = _imgui.ImFloat(0),
        suspension_bias = _imgui.ImFloat(0),
        suspension_anti_dive = _imgui.ImFloat(0),
    },
}
local u5 = {0, 0, 0}
local u6 = {}
local u7 = 0
local u8 = {}

local function v12()
    local v9 = getWorkingDirectory() .. '\\config\\menuhand.jsonc'

    if doesFileExist(v9) then
        local v10 = io.open(v9, 'r')

        if v10 then
            local _a = v10:read('*a')

            v10:close()

            u8 = _dkjson.decode(_a) or {}
        end
    else
        u8 = {}
    end
end
local function u15()
    local v13 = getWorkingDirectory() .. '\\config\\menuhand.jsonc'

    if not doesDirectoryExist(getWorkingDirectory() .. '\\config') then
        createDirectory(getWorkingDirectory() .. '\\config')
    end

    local v14 = io.open(v13, 'w')

    if v14 then
        v14:write(_dkjson.encode(u8, {indent = true}))
        v14:close()
    end
end

v12()

function main()
    if not (isSampLoaded() and isSampfuncsLoaded()) then
        return
    end

    while not isSampAvailable() do
        wait(100)
    end
    while true do
        repeat
            wait(0)

            _imgui.Process = u4.window.visible.v
        until wasKeyPressed(VK_HOME) and (isCharInAnyCar(playerPed) and not sampIsChatInputActive())

        u4.window.visible.v = not u4.window.visible.v

        if u4.window.visible.v then
            u7 = getCarModel(storeCarCharIsInNoSave(playerPed))

            GetDefaultSettings()
            LoadVehicleSettingsFromJSON()
            GetVehicleSettings()
        end
    end
end
function _imgui.OnDrawFrame()
    if u4.window.visible.v and isCharInAnyCar(playerPed) then
        local v16, v17 = getScreenResolution()

        _imgui.SetNextWindowPos(_imgui.ImVec2(v16 / 2, v17 / 2), _imgui.Cond.FirstUseEver, _imgui.ImVec2(0.5, 0.5))
        _imgui.SetNextWindowSize(_imgui.ImVec2(680, 370), _imgui.Cond.FirstUseEver)
        ApplyMenuStyle()
        _imgui.Begin('Painel de Tunagem de Ve\u{ed}culos', u4.window.visible, _imgui.WindowFlags.NoResize + _imgui.WindowFlags.NoCollapse + _imgui.WindowFlags.NoTitleBar)

        local v18 = storeCarCharIsInNoSave(playerPed)
        local v19 = getCarModel(v18)
        local v20, v21 = getCarColours(v18)

        _imgui.Text(string.format('Modelo: %s', getNameOfVehicleModel(v19)))
        _imgui.Text(string.format('ID: %d', v19))
        _imgui.SameLine()
        _imgui.Text(string.format('Vida: %.2f', getCarHealth(v18)))
        _imgui.SameLine()
        _imgui.Text(string.format('Cor: %d, %d', v20, v21))
        _imgui.Text(string.format('Handling ID: %d', GetVehicleHandlingID()))
        _imgui.Text(string.format('Velocidade Max: %d MPH', _memory.getfloat(GetVehicleHandlingID() * 224 + 12761564 + 132, false) * 100))
        _imgui.NewLine()
        _imgui.PushItemWidth(400)

        if _imgui.CollapsingHeader('Configura\u{e7}\u{f5}es de Curva') then
            _imgui.InputFloat('Massa', u4.vehicle.mass)
            _imgui.InputFloat('Massa de Rota\u{e7}\u{e3}o', u4.vehicle.rotational_mass)
            _imgui.InputFloat('Multiplicador de Arrasto', u4.vehicle.drag_multiplier)

            if _imgui.SliderFloat3('Centro de Massa(X,Y,Z)', u4.vehicle.center_of_mass, -10, 10) then
                u5 = u4.vehicle.center_of_mass.v
            end
            if _imgui.InputFloat3('', u4.vehicle.center_of_mass) then
                u5 = u4.vehicle.center_of_mass.v
            end

            _imgui.InputInt('Porcentagem Submersa', u4.vehicle.submerged_percent)
            _imgui.InputFloat('Multiplicador de Tra\u{e7}\u{e3}o', u4.vehicle.traction_multiplier)
            _imgui.InputFloat('Perda de Tra\u{e7}\u{e3}o', u4.vehicle.traction_loss)
            _imgui.InputFloat('Vi\u{e9}s de Tra\u{e7}\u{e3}o', u4.vehicle.traction_bias)
            _imgui.InputFloat('Multiplicador de Dano por Colis\u{e3}o', u4.vehicle.collision_damage)
            _imgui.InputFloat('Dist\u{e2}ncia do Assento', u4.vehicle.seat_offset)
        end
        if _imgui.CollapsingHeader('Configura\u{e7}\u{f5}es de Arrancada') then
            _imgui.Combo('Tipo de Tra\u{e7}\u{e3}o', u4.vehicle.drive_type, {
                'Traseira',
                'Dianteira',
                'Integral',
            })
            _imgui.Combo('Tipo de Motor', u4.vehicle.engine_type, {
                'Gasolina',
                'Diesel',
                'El\u{e9}trico',
            })
            _imgui.InputInt('N\u{fa}mero de Marchas', u4.vehicle.gears)
            _imgui.InputFloat('Acelera\u{e7}\u{e3}o do Motor', u4.vehicle.engine_acceleration)
            _imgui.InputFloat('In\u{e9}rcia do Motor', u4.vehicle.engine_inertia)
        end
        if _imgui.CollapsingHeader('Configura\u{e7}\u{f5}es de Controle') then
            _imgui.InputFloat('Freio', u4.vehicle.brakes)
            _imgui.InputFloat('Vi\u{e9}s de Freio', u4.vehicle.brake_bias)
            _imgui.Combo('ABS', u4.vehicle.abs_enabled, {
                'Desativado',
                'Ativado',
            })
            _imgui.InputFloat('Bloqueio da Dire\u{e7}\u{e3}o', u4.vehicle.steering_lock)
        end
        if _imgui.CollapsingHeader('Configura\u{e7}\u{f5}es da Suspens\u{e3}o') then
            _imgui.InputFloat('For\u{e7}a da Suspens\u{e3}o', u4.vehicle.suspension_force)
            _imgui.InputFloat('Amortecimento da Suspens\u{e3}o', u4.vehicle.suspension_damping)
            _imgui.InputFloat('Amortecimento em Alta Velocidade', u4.vehicle.suspension_high_speed_damping)
            _imgui.InputFloat('Limite Superior da Suspens\u{e3}o', u4.vehicle.suspension_upper_limit)
            _imgui.InputFloat('Limite Inferior da Suspens\u{e3}o', u4.vehicle.suspension_lower_limit)
            _imgui.InputFloat('Vi\u{e9}s da Suspens\u{e3}o', u4.vehicle.suspension_bias)
            _imgui.InputFloat('Anti-Mergulho', u4.vehicle.suspension_anti_dive)
        end

        _imgui.NewLine()
        _imgui.NewLine()
        _imgui.SetCursorPosX(_imgui.GetWindowWidth() / 2 - 50)

        if _imgui.Button('Aplicar', _imgui.ImVec2(100, 30)) then
            SaveVehicleSettingsToMemory()
            SaveVehicleSettingsToJSON()
        end

        _imgui.SameLine()

        if _imgui.Button('Redefinir', _imgui.ImVec2(100, 30)) then
            ResetToDefaultSettings()
        end

        _imgui.Text('Traduzido por !2Dfxx')
        _imgui.End()
    end
end
function GetVehicleHandlingID()
    local v22 = storeCarCharIsInNoSave(playerPed)
    local v23

    if v22 then
        local v24 = getCarModel(v22)
        local v25 = _memory.getint32(v24 * 4 + 11120840, false)

        v23 = _memory.getint16(v25 + 74, false)
    else
        v23 = 0
    end

    return v23
end
function GetVehicleSettings()
    if isCharInAnyCar(playerPed) and GetVehicleHandlingID() then
        local v26 = GetVehicleHandlingID()

        u4.vehicle.mass.v = _memory.getfloat(v26 * 224 + 12761564 + 4, false)
        u5[1] = _memory.getfloat(v26 * 224 + 12761564 + 20, false)
        u5[2] = _memory.getfloat(v26 * 224 + 12761564 + 24, false)
        u5[3] = _memory.getfloat(v26 * 224 + 12761564 + 28, false)
        u4.vehicle.center_of_mass = _imgui.ImFloat3(u5[1], u5[2], u5[3])
        u4.vehicle.rotational_mass.v = _memory.getfloat(v26 * 224 + 12761564 + 12, false)
        u4.vehicle.drag_multiplier.v = _memory.getfloat(v26 * 224 + 12761564 + 16, false)
        u4.vehicle.submerged_percent.v = _memory.getint8(v26 * 224 + 12761564 + 32, false)
        u4.vehicle.traction_multiplier.v = _memory.getfloat(v26 * 224 + 12761564 + 40, false)

        local v27 = _memory.getint8(v26 * 224 + 12761564 + 117, false)

        if v27 == 80 then
            u4.vehicle.engine_type = _imgui.ImInt(0)
        end
        if v27 == 68 then
            u4.vehicle.engine_type = _imgui.ImInt(1)
        end
        if v27 == 69 then
            u4.vehicle.engine_type = _imgui.ImInt(2)
        end

        u4.vehicle.engine_acceleration.v = _memory.getfloat(v26 * 224 + 12761564 + 124, false) * 12500
        u4.vehicle.engine_inertia.v = _memory.getfloat(v26 * 224 + 12761564 + 128, false)
        u4.vehicle.steering_lock.v = _memory.getfloat(v26 * 224 + 12761564 + 160, false)
        u4.vehicle.traction_loss.v = _memory.getfloat(v26 * 224 + 12761564 + 164, false)
        u4.vehicle.traction_bias.v = _memory.getfloat(v26 * 224 + 12761564 + 168, false)
        u4.vehicle.gears.v = _memory.getint8(v26 * 224 + 12761564 + 118, false)
        u4.vehicle.brakes.v = _memory.getfloat(v26 * 224 + 12761564 + 148, false) * 12500
        u4.vehicle.brake_bias.v = _memory.getfloat(v26 * 224 + 12761564 + 152, false)

        local v28 = _memory.getint8(v26 * 224 + 12761564 + 116, false)

        if v28 == 82 then
            u4.vehicle.drive_type = _imgui.ImInt(0)
        end
        if v28 == 70 then
            u4.vehicle.drive_type = _imgui.ImInt(1)
        end
        if v28 == 52 then
            u4.vehicle.drive_type = _imgui.ImInt(2)
        end
        if _memory.getint8(v26 * 224 + 12761564 + 156, false) < 1 then
            u4.vehicle.abs_enabled = _imgui.ImInt(0)
        else
            u4.vehicle.abs_enabled = _imgui.ImInt(1)
        end

        u4.vehicle.suspension_force.v = _memory.getfloat(v26 * 224 + 12761564 + 172, false)
        u4.vehicle.suspension_damping.v = _memory.getfloat(v26 * 224 + 12761564 + 176, false)
        u4.vehicle.suspension_high_speed_damping.v = _memory.getfloat(v26 * 224 + 12761564 + 180, false)
        u4.vehicle.suspension_upper_limit.v = _memory.getfloat(v26 * 224 + 12761564 + 184, false)
        u4.vehicle.suspension_lower_limit.v = _memory.getfloat(v26 * 224 + 12761564 + 188, false)
        u4.vehicle.suspension_bias.v = _memory.getfloat(v26 * 224 + 12761564 + 192, false)
        u4.vehicle.suspension_anti_dive.v = _memory.getfloat(v26 * 224 + 12761564 + 196, false)
        u4.vehicle.collision_damage.v = _memory.getfloat(v26 * 224 + 12761564 + 200, false)
        u4.vehicle.seat_offset.v = _memory.getfloat(v26 * 224 + 12761564 + 212, false)
    end
end
function SaveVehicleSettingsToMemory()
    local v29 = GetVehicleHandlingID()

    _memory.setfloat(v29 * 224 + 12761564 + 4, u4.vehicle.mass.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 12, u4.vehicle.rotational_mass.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 16, u4.vehicle.drag_multiplier.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 20, u5[1], false)
    _memory.setfloat(v29 * 224 + 12761564 + 24, u5[2], false)
    _memory.setfloat(v29 * 224 + 12761564 + 28, u5[3], false)
    _memory.setint8(v29 * 224 + 12761564 + 32, u4.vehicle.submerged_percent.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 40, u4.vehicle.traction_multiplier.v, false)

    if u4.vehicle.drive_type.v ~= 0 then
        if u4.vehicle.drive_type.v ~= 1 then
            _memory.setint8(v29 * 224 + 12761564 + 116, 52, false)
        else
            _memory.setint8(v29 * 224 + 12761564 + 116, 70, false)
        end
    else
        _memory.setint8(v29 * 224 + 12761564 + 116, 82, false)
    end
    if u4.vehicle.engine_type.v ~= 0 then
        if u4.vehicle.engine_type.v ~= 1 then
            _memory.setint8(v29 * 224 + 12761564 + 117, 69, false)
        else
            _memory.setint8(v29 * 224 + 12761564 + 117, 68, false)
        end
    else
        _memory.setint8(v29 * 224 + 12761564 + 117, 80, false)
    end
    if u4.vehicle.gears.v <= 0 then
        u4.vehicle.gears.v = 1
    end

    _memory.setint8(v29 * 224 + 12761564 + 118, u4.vehicle.gears.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 124, u4.vehicle.engine_acceleration.v / 12500, false)
    _memory.setfloat(v29 * 224 + 12761564 + 128, u4.vehicle.engine_inertia.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 148, u4.vehicle.brakes.v / 12500, false)
    _memory.setfloat(v29 * 224 + 12761564 + 152, u4.vehicle.brake_bias.v, false)

    if u4.vehicle.abs_enabled.v ~= 0 then
        _memory.setint8(v29 * 224 + 12761564 + 156, 1, false)
    else
        _memory.setint8(v29 * 224 + 12761564 + 156, 0, false)
    end

    _memory.setfloat(v29 * 224 + 12761564 + 160, u4.vehicle.steering_lock.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 164, u4.vehicle.traction_loss.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 168, u4.vehicle.traction_bias.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 172, u4.vehicle.suspension_force.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 176, u4.vehicle.suspension_damping.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 180, u4.vehicle.suspension_high_speed_damping.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 184, u4.vehicle.suspension_upper_limit.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 188, u4.vehicle.suspension_lower_limit.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 192, u4.vehicle.suspension_bias.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 196, u4.vehicle.suspension_anti_dive.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 200, u4.vehicle.collision_damage.v, false)
    _memory.setfloat(v29 * 224 + 12761564 + 212, u4.vehicle.seat_offset.v, false)
    GetVehicleSettings()
end
function ApplyMenuStyle()
    local v30 = _imgui.GetStyle()

    v30.WindowRounding = 12
    v30.WindowPadding = _imgui.ImVec2(15, 15)
    v30.FramePadding = _imgui.ImVec2(5, 5)
    v30.FrameRounding = 4
    v30.ItemSpacing = _imgui.ImVec2(12, 8)
    v30.ItemInnerSpacing = _imgui.ImVec2(8, 6)
    v30.IndentSpacing = 25
    v30.ScrollbarRounding = 9
    v30.GrabMinSize = 6
    v30.GrabRounding = 0
    v30.Colors[_imgui.Col.Text] = _imgui.ImVec4(0.8, 0.8, 0.83, 1)
    v30.Colors[_imgui.Col.TextDisabled] = _imgui.ImVec4(0.24, 0.23, 0.29, 0.85)
    v30.Colors[_imgui.Col.WindowBg] = _imgui.ImVec4(0.06, 0.05, 0.07, 0.85)
    v30.Colors[_imgui.Col.ChildWindowBg] = _imgui.ImVec4(0.07, 0.07, 0.09, 0.85)
    v30.Colors[_imgui.Col.PopupBg] = _imgui.ImVec4(0.07, 0.07, 0.09, 0.85)
    v30.Colors[_imgui.Col.Border] = _imgui.ImVec4(0.8, 0.8, 0.83, 0.88)
    v30.Colors[_imgui.Col.BorderShadow] = _imgui.ImVec4(0.92, 0.91, 0.88, 0)
    v30.Colors[_imgui.Col.FrameBg] = _imgui.ImVec4(0.1, 0.09, 0.12, 0.85)
    v30.Colors[_imgui.Col.FrameBgHovered] = _imgui.ImVec4(0.24, 0.23, 0.29, 0.85)
    v30.Colors[_imgui.Col.FrameBgActive] = _imgui.ImVec4(0.56, 0.86, 0.58, 0.85)
    v30.Colors[_imgui.Col.TitleBg] = _imgui.ImVec4(0.1, 0.09, 0.12, 0.85)
    v30.Colors[_imgui.Col.TitleBgCollapsed] = _imgui.ImVec4(1, 0.98, 0.95, 0.75)
    v30.Colors[_imgui.Col.TitleBgActive] = _imgui.ImVec4(0.1, 0.09, 0.12, 0.85)
    v30.Colors[_imgui.Col.MenuBarBg] = _imgui.ImVec4(0.1, 0.09, 0.12, 0.85)
    v30.Colors[_imgui.Col.ScrollbarBg] = _imgui.ImVec4(0.1, 0.09, 0.12, 0.85)
    v30.Colors[_imgui.Col.ScrollbarGrab] = _imgui.ImVec4(0.8, 0.8, 0.83, 0.31)
    v30.Colors[_imgui.Col.ScrollbarGrabHovered] = _imgui.ImVec4(0.56, 0.56, 0.58, 0.85)
    v30.Colors[_imgui.Col.ScrollbarGrabActive] = _imgui.ImVec4(0.56, 0.86, 0.58, 0.85)
    v30.Colors[_imgui.Col.ComboBg] = _imgui.ImVec4(0.19, 0.18, 0.21, 0.85)
    v30.Colors[_imgui.Col.CheckMark] = _imgui.ImVec4(0.8, 0.8, 0.83, 0.31)
    v30.Colors[_imgui.Col.SliderGrab] = _imgui.ImVec4(0.8, 0.8, 0.83, 0.31)
    v30.Colors[_imgui.Col.SliderGrabActive] = _imgui.ImVec4(0.56, 0.86, 0.58, 0.85)
    v30.Colors[_imgui.Col.Button] = _imgui.ImVec4(0.1, 0.09, 0.12, 0.85)
    v30.Colors[_imgui.Col.ButtonHovered] = _imgui.ImVec4(0.24, 0.23, 0.29, 0.85)
    v30.Colors[_imgui.Col.ButtonActive] = _imgui.ImVec4(0.56, 0.86, 0.58, 0.85)
    v30.Colors[_imgui.Col.Header] = _imgui.ImVec4(0.1, 0.09, 0.12, 0.85)
    v30.Colors[_imgui.Col.HeaderHovered] = _imgui.ImVec4(0.56, 0.56, 0.58, 0.85)
    v30.Colors[_imgui.Col.HeaderActive] = _imgui.ImVec4(0.56, 0.86, 0.58, 0.85)
    v30.Colors[_imgui.Col.ResizeGrip] = _imgui.ImVec4(0, 0, 0, 0)
    v30.Colors[_imgui.Col.ResizeGripHovered] = _imgui.ImVec4(0.56, 0.56, 0.58, 0.85)
    v30.Colors[_imgui.Col.ResizeGripActive] = _imgui.ImVec4(0.56, 0.86, 0.58, 0.85)
    v30.Colors[_imgui.Col.CloseButton] = _imgui.ImVec4(0.4, 0.39, 0.38, 0.16)
    v30.Colors[_imgui.Col.CloseButtonHovered] = _imgui.ImVec4(0.4, 0.39, 0.38, 0.39)
    v30.Colors[_imgui.Col.CloseButtonActive] = _imgui.ImVec4(0.56, 0.86, 0.58, 0.85)
    v30.Colors[_imgui.Col.PlotLines] = _imgui.ImVec4(0.4, 0.39, 0.38, 0.63)
    v30.Colors[_imgui.Col.PlotLinesHovered] = _imgui.ImVec4(0.25, 1, 0, 0.85)
    v30.Colors[_imgui.Col.PlotHistogram] = _imgui.ImVec4(0.4, 0.39, 0.38, 0.63)
    v30.Colors[_imgui.Col.PlotHistogramHovered] = _imgui.ImVec4(0.25, 1, 0, 0.85)
    v30.Colors[_imgui.Col.TextSelectedBg] = _imgui.ImVec4(0.25, 1, 0, 0.43)
    v30.Colors[_imgui.Col.ModalWindowDarkening] = _imgui.ImVec4(1, 0.98, 0.95, 0.73)
end
function GetDefaultSettings()
    local v31 = GetVehicleHandlingID()

    if u6[v31] == nil then
        u6[v31] = {
            mass = _memory.getfloat(v31 * 224 + 12761564 + 4, false),
            rotational_mass = _memory.getfloat(v31 * 224 + 12761564 + 12, false),
            drag_multiplier = _memory.getfloat(v31 * 224 + 12761564 + 16, false),
            center_of_mass_x = _memory.getfloat(v31 * 224 + 12761564 + 20, false),
            center_of_mass_y = _memory.getfloat(v31 * 224 + 12761564 + 24, false),
            center_of_mass_z = _memory.getfloat(v31 * 224 + 12761564 + 28, false),
            submerged_percent = _memory.getint8(v31 * 224 + 12761564 + 32, false),
            traction_multiplier = _memory.getfloat(v31 * 224 + 12761564 + 40, false),
            traction_loss = _memory.getfloat(v31 * 224 + 12761564 + 164, false),
            traction_bias = _memory.getfloat(v31 * 224 + 12761564 + 168, false),
            gears = _memory.getint8(v31 * 224 + 12761564 + 118, false),
            engine_acceleration = _memory.getfloat(v31 * 224 + 12761564 + 124, false),
            engine_inertia = _memory.getfloat(v31 * 224 + 12761564 + 128, false),
            drive_type = _memory.getint8(v31 * 224 + 12761564 + 116, false),
            engine_type = _memory.getint8(v31 * 224 + 12761564 + 117, false),
            brakes = _memory.getfloat(v31 * 224 + 12761564 + 148, false),
            brake_bias = _memory.getfloat(v31 * 224 + 12761564 + 152, false),
            abs_enabled = _memory.getint8(v31 * 224 + 12761564 + 156, false),
            steering_lock = _memory.getfloat(v31 * 224 + 12761564 + 160, false),
            suspension_force = _memory.getfloat(v31 * 224 + 12761564 + 172, false),
            suspension_damping = _memory.getfloat(v31 * 224 + 12761564 + 176, false),
            suspension_high_speed_damping = _memory.getfloat(v31 * 224 + 12761564 + 180, false),
            suspension_upper_limit = _memory.getfloat(v31 * 224 + 12761564 + 184, false),
            suspension_lower_limit = _memory.getfloat(v31 * 224 + 12761564 + 188, false),
            suspension_bias = _memory.getfloat(v31 * 224 + 12761564 + 192, false),
            suspension_anti_dive = _memory.getfloat(v31 * 224 + 12761564 + 196, false),
            collision_damage = _memory.getfloat(v31 * 224 + 12761564 + 200, false),
            seat_offset = _memory.getfloat(v31 * 224 + 12761564 + 212, false),
        }
    end
end
function ResetToDefaultSettings()
    local v32 = GetVehicleHandlingID()

    if u6[v32] then
        _memory.setfloat(v32 * 224 + 12761564 + 4, u6[v32].mass, false)
        _memory.setfloat(v32 * 224 + 12761564 + 12, u6[v32].rotational_mass, false)
        _memory.setfloat(v32 * 224 + 12761564 + 16, u6[v32].drag_multiplier, false)
        _memory.setfloat(v32 * 224 + 12761564 + 20, u6[v32].center_of_mass_x, false)
        _memory.setfloat(v32 * 224 + 12761564 + 24, u6[v32].center_of_mass_y, false)
        _memory.setfloat(v32 * 224 + 12761564 + 28, u6[v32].center_of_mass_z, false)
        _memory.setint8(v32 * 224 + 12761564 + 32, u6[v32].submerged_percent, false)
        _memory.setfloat(v32 * 224 + 12761564 + 40, u6[v32].traction_multiplier, false)
        _memory.setfloat(v32 * 224 + 12761564 + 164, u6[v32].traction_loss, false)
        _memory.setfloat(v32 * 224 + 12761564 + 168, u6[v32].traction_bias, false)
        _memory.setint8(v32 * 224 + 12761564 + 118, u6[v32].gears, false)
        _memory.setfloat(v32 * 224 + 12761564 + 124, u6[v32].engine_acceleration, false)
        _memory.setfloat(v32 * 224 + 12761564 + 128, u6[v32].engine_inertia, false)
        _memory.setint8(v32 * 224 + 12761564 + 116, u6[v32].drive_type, false)
        _memory.setint8(v32 * 224 + 12761564 + 117, u6[v32].engine_type, false)
        _memory.setfloat(v32 * 224 + 12761564 + 148, u6[v32].brakes, false)
        _memory.setfloat(v32 * 224 + 12761564 + 152, u6[v32].brake_bias, false)
        _memory.setint8(v32 * 224 + 12761564 + 156, u6[v32].abs_enabled, false)
        _memory.setfloat(v32 * 224 + 12761564 + 160, u6[v32].steering_lock, false)
        _memory.setfloat(v32 * 224 + 12761564 + 172, u6[v32].suspension_force, false)
        _memory.setfloat(v32 * 224 + 12761564 + 176, u6[v32].suspension_damping, false)
        _memory.setfloat(v32 * 224 + 12761564 + 180, u6[v32].suspension_high_speed_damping, false)
        _memory.setfloat(v32 * 224 + 12761564 + 184, u6[v32].suspension_upper_limit, false)
        _memory.setfloat(v32 * 224 + 12761564 + 188, u6[v32].suspension_lower_limit, false)
        _memory.setfloat(v32 * 224 + 12761564 + 192, u6[v32].suspension_bias, false)
        _memory.setfloat(v32 * 224 + 12761564 + 196, u6[v32].suspension_anti_dive, false)
        _memory.setfloat(v32 * 224 + 12761564 + 200, u6[v32].collision_damage, false)
        _memory.setfloat(v32 * 224 + 12761564 + 212, u6[v32].seat_offset, false)
        GetVehicleSettings()
    end
end
function SaveVehicleSettingsToJSON()
    u8[tostring(u7)] = {
        mass = u4.vehicle.mass.v,
        rotational_mass = u4.vehicle.rotational_mass.v,
        drag_multiplier = u4.vehicle.drag_multiplier.v,
        center_of_mass = {
            u5[1],
            u5[2],
            u5[3],
        },
        submerged_percent = u4.vehicle.submerged_percent.v,
        traction_multiplier = u4.vehicle.traction_multiplier.v,
        traction_loss = u4.vehicle.traction_loss.v,
        traction_bias = u4.vehicle.traction_bias.v,
        collision_damage = u4.vehicle.collision_damage.v,
        seat_offset = u4.vehicle.seat_offset.v,
        drive_type = u4.vehicle.drive_type.v,
        engine_type = u4.vehicle.engine_type.v,
        gears = u4.vehicle.gears.v,
        engine_acceleration = u4.vehicle.engine_acceleration.v,
        engine_inertia = u4.vehicle.engine_inertia.v,
        brakes = u4.vehicle.brakes.v,
        brake_bias = u4.vehicle.brake_bias.v,
        abs_enabled = u4.vehicle.abs_enabled.v,
        steering_lock = u4.vehicle.steering_lock.v,
        suspension_force = u4.vehicle.suspension_force.v,
        suspension_damping = u4.vehicle.suspension_damping.v,
        suspension_high_speed_damping = u4.vehicle.suspension_high_speed_damping.v,
        suspension_upper_limit = u4.vehicle.suspension_upper_limit.v,
        suspension_lower_limit = u4.vehicle.suspension_lower_limit.v,
        suspension_bias = u4.vehicle.suspension_bias.v,
        suspension_anti_dive = u4.vehicle.suspension_anti_dive.v,
    }

    u15()
end
function LoadVehicleSettingsFromJSON()
    local v33 = tostring(u7)

    if u8[v33] then
        local v34 = u8[v33]

        if v34 then
            u4.vehicle.mass.v = v34.mass or u4.vehicle.mass.v
            u4.vehicle.rotational_mass.v = v34.rotational_mass or u4.vehicle.rotational_mass.v
            u4.vehicle.drag_multiplier.v = v34.drag_multiplier or u4.vehicle.drag_multiplier.v

            if v34.center_of_mass then
                u5[1] = v34.center_of_mass[1] or u5[1]
                u5[2] = v34.center_of_mass[2] or u5[2]
                u5[3] = v34.center_of_mass[3] or u5[3]
            end

            u4.vehicle.center_of_mass = _imgui.ImFloat3(u5[1], u5[2], u5[3])
            u4.vehicle.submerged_percent.v = v34.submerged_percent or u4.vehicle.submerged_percent.v
            u4.vehicle.traction_multiplier.v = v34.traction_multiplier or u4.vehicle.traction_multiplier.v
            u4.vehicle.traction_loss.v = v34.traction_loss or u4.vehicle.traction_loss.v
            u4.vehicle.traction_bias.v = v34.traction_bias or u4.vehicle.traction_bias.v
            u4.vehicle.collision_damage.v = v34.collision_damage or u4.vehicle.collision_damage.v
            u4.vehicle.seat_offset.v = v34.seat_offset or u4.vehicle.seat_offset.v
            u4.vehicle.drive_type.v = v34.drive_type or u4.vehicle.drive_type.v
            u4.vehicle.engine_type.v = v34.engine_type or u4.vehicle.engine_type.v
            u4.vehicle.gears.v = v34.gears or u4.vehicle.gears.v
            u4.vehicle.engine_acceleration.v = v34.engine_acceleration or u4.vehicle.engine_acceleration.v
            u4.vehicle.engine_inertia.v = v34.engine_inertia or u4.vehicle.engine_inertia.v
            u4.vehicle.brakes.v = v34.brakes or u4.vehicle.brakes.v
            u4.vehicle.brake_bias.v = v34.brake_bias or u4.vehicle.brake_bias.v
            u4.vehicle.abs_enabled.v = v34.abs_enabled or u4.vehicle.abs_enabled.v
            u4.vehicle.steering_lock.v = v34.steering_lock or u4.vehicle.steering_lock.v
            u4.vehicle.suspension_force.v = v34.suspension_force or u4.vehicle.suspension_force.v
            u4.vehicle.suspension_damping.v = v34.suspension_damping or u4.vehicle.suspension_damping.v
            u4.vehicle.suspension_high_speed_damping.v = v34.suspension_high_speed_damping or u4.vehicle.suspension_high_speed_damping.v
            u4.vehicle.suspension_upper_limit.v = v34.suspension_upper_limit or u4.vehicle.suspension_upper_limit.v
            u4.vehicle.suspension_lower_limit.v = v34.suspension_lower_limit or u4.vehicle.suspension_lower_limit.v
            u4.vehicle.suspension_bias.v = v34.suspension_bias or u4.vehicle.suspension_bias.v
            u4.vehicle.suspension_anti_dive.v = v34.suspension_anti_dive or u4.vehicle.suspension_anti_dive.v
        end

        SaveVehicleSettingsToMemory()
    end
end


local _imgui = require('imgui')
local _vkeys = require('vkeys')
local _ffi = require('ffi')
local _fAwesome5 = require('fAwesome5')
local _int__thiscallvoidfloatintbool = _ffi.cast('int (__thiscall*)(void*, float*, int, bool)', 6177408)
local u6 = _imgui.ImBool(false)
local u7 = _imgui.ImInt(1)
local _encoding = require('encoding')

_encoding.default = 'CP1251'

local _UTF8 = _encoding.UTF8

GUI = {
    AtivarAimbot = _imgui.ImBool(false),
    telacarregamento = _imgui.ImBool(false),
    selected_bone = _imgui.ImInt(1),
    bone_names = {
        'CABECA',
        'PEITO',
        'MAO ESQUERDA',
        'MAO DIREITA',
        'PE ESQUERDO',
        'PE DIREITO',
        'OMBRO ESQUERDO',
        'OMBRO DIREITO',
        'JOELHO ESQUERDO',
        'JOELHO DIREITO',
        'PESCOCO',
    },
    bone_ids = {
        8,
        3,
        25,
        35,
        54,
        44,
        22,
        32,
        52,
        42,
        201,
    },
    maxDistAim = _imgui.ImInt(1),
    ignorecolor = _imgui.ImBool(false),
    aimbot_config = _imgui.ImInt(0),
    IgnoreObjectAim = _imgui.ImBool(false),
    espesq = _imgui.ImBool(false),
    aimbot_opcoes = {
        'NINGUEM',
        'IGNORAR VEICULO',
        'IGNORAR AFK',
    },
    aimfovik = _imgui.ImFloat(1),
    AimSmooth = _imgui.ImFloat(1),
    DrawFOV = _imgui.ImBool(false),
    isAimbotLocked = false,
}

function _imgui.CustomRadioButton2(p10, p11, p12, p13)
    local v14 = tonumber(p11.v) == tonumber(p12)
    local v15 = _imgui.GetWindowDrawList()
    local v16 = _imgui.GetCursorScreenPos()

    if v14 then
        local v17 = _imgui.ColorConvertFloat4ToU32(_imgui.ImVec4(0.8, 0, 0, 0.4))
        local v18 = _imgui.ColorConvertFloat4ToU32(_imgui.ImVec4(0.6, 0, 0, 0.8))

        v15:AddRectFilledMultiColor(v16, _imgui.ImVec2(v16.x + p13.x, v16.y + p13.y), v17, v17, v18, v18)
        v15:AddLine(_imgui.ImVec2(v16.x, v16.y + p13.y), _imgui.ImVec2(v16.x + p13.x, v16.y + p13.y), _imgui.ColorConvertFloat4ToU32(_imgui.ImVec4(1, 0, 0, 0.8)), 4)
        _imgui.PushStyleColor(_imgui.Col.Button, _imgui.ImVec4(0, 0, 0, 0))
        _imgui.PushStyleColor(_imgui.Col.ButtonHovered, _imgui.ImVec4(0, 0, 0, 0))
        _imgui.PushStyleColor(_imgui.Col.ButtonActive, _imgui.ImVec4(0, 0, 0, 0))
        _imgui.PushStyleColor(_imgui.Col.Text, _imgui.ImVec4(0.9, 0.9, 0.9, 1))
    else
        local v19 = _imgui.ColorConvertFloat4ToU32(_imgui.ImVec4(0.1, 0.1, 0.1, 0.2))
        local v20 = _imgui.ColorConvertFloat4ToU32(_imgui.ImVec4(0.1, 0.1, 0.1, 0.4))

        v15:AddRectFilledMultiColor(v16, _imgui.ImVec2(v16.x + p13.x, v16.y + p13.y), v19, v19, v20, v20)
        v15:AddRect(v16, _imgui.ImVec2(v16.x + p13.x, v16.y + p13.y), _imgui.ColorConvertFloat4ToU32(_imgui.ImVec4(0.2, 0.2, 0.2, 0.3)))
        _imgui.PushStyleColor(_imgui.Col.Button, _imgui.ImVec4(0, 0, 0, 0))
        _imgui.PushStyleColor(_imgui.Col.ButtonHovered, _imgui.ImVec4(0.8, 0, 0, 0.4))
        _imgui.PushStyleColor(_imgui.Col.ButtonActive, _imgui.ImVec4(0.9, 0, 0, 0.5))
        _imgui.PushStyleColor(_imgui.Col.Text, _imgui.ImVec4(0.6, 0.6, 0.6, 0.8))
    end

    _imgui.PushStyleVar(_imgui.StyleVar.ButtonTextAlign, _imgui.ImVec2(0.5, 0.5))

    local v21 = _imgui.Button(p10, p13)

    _imgui.PopStyleVar()

    if v21 then
        p11.v = tonumber(p12)
    end

    _imgui.PopStyleColor(4)

    return v21
end
function _imgui.OnDrawFrame()
    if u6.v then
        _imgui.SetNextWindowSize(_imgui.ImVec2(600, 400), _imgui.Cond.Always)
        _imgui.SetNextWindowPos(_imgui.ImVec2(400, 200), _imgui.Cond.FirstUseEver)
        _imgui.Begin('##main', u6, _imgui.WindowFlags.NoResize + _imgui.WindowFlags.NoTitleBar)
        _imgui.SetCursorPosY(5)
        _imgui.Spacing()
        _imgui.CustomRadioButton2('AIMBOT', u7, 1, _imgui.ImVec2(150, 40))
        _imgui.SameLine()
        _imgui.CustomRadioButton2('VISUAIS', u7, 2, _imgui.ImVec2(150, 40))
        _imgui.SameLine(155)
        _imgui.SetCursorPosX(422)
        _imgui.SetCursorPosY(_imgui.GetCursorPosY() + 1)
        _imgui.PushFont(fonte2)
        _imgui.TextColored(_imgui.ImVec4(1, 1, 1, 1), 'SCARLLET')
        _imgui.SameLine()
        _imgui.TextColored(_imgui.ImVec4(1, 0, 0, 1), 'PVP')
        _imgui.PopFont()
        _imgui.Dummy(_imgui.ImVec2(0, 5))

        local v22 = _imgui.GetWindowDrawList()
        local v23 = _imgui.GetWindowPos()
        local v24 = _imgui.GetWindowSize()

        _imgui.Dummy(_imgui.ImVec2(0, 15))

        local v25 = v23.y + 75
        local _ = v24.y - 75

        v22:AddRectFilled(_imgui.ImVec2(v23.x, v25), _imgui.ImVec2(v23.x + v24.x, v23.y + v24.y), _imgui.GetColorU32(_imgui.ImVec4(0, 0, 0, 0)))

        if u7.v ~= 1 then
            if u7.v == 2 then
                _imgui.Spacing()
                _imgui.SetCursorPosX(480)
                _imgui.SetCursorPosY(350)
                _imgui.Checkbox(_UTF8('ESP ESQUELETO'), GUI.espesq)
            end
        else
            _imgui.Spacing()
            _imgui.Checkbox(_UTF8('ATIVAR AIMBOT'), GUI.AtivarAimbot)
            _imgui.Checkbox(_UTF8('SOMENTE VISIVEL'), GUI.IgnoreObjectAim)
            _imgui.Checkbox(_UTF8('TIME VISIVEL'), GUI.ignorecolor)
            _imgui.Checkbox(_UTF8('MOSTRAR FOV'), GUI.DrawFOV)
            _imgui.Text('')
            _imgui.CustomSlider3(_UTF8('CAMPO DE VISAO'), GUI.aimfovik, true, 1, 150)
            _imgui.CustomSlider3(_UTF8('SUAVIDADE'), GUI.AimSmooth, true, 0.6, 20)
            _imgui.CustomSlider3(_UTF8('DISTANCIA'), GUI.maxDistAim, true, 1, 500)
            _imgui.PushItemWidth(250)
            _imgui.Combo('CONFIG DE MIRA', GUI.aimbot_config, GUI.aimbot_opcoes)
            _imgui.PushItemWidth(250)
            _imgui.Combo('PARTE DO CORPO', GUI.selected_bone, GUI.bone_names)
        end

        _imgui.End()
    end
end
function main()
    lua_thread.create(SmoothAimBot)

    while true do
        wait(0)
        ApplySyle()

        if wasKeyPressed(_vkeys.VK_2) then
            u6.v = not u6.v
        end

        _imgui.Process = u6.v

        if GUI.espesq.v and isSampAvailable() then
            for v26 = 0, sampGetMaxPlayerId(true)do
                if sampIsPlayerConnected(v26) then
                    local v27, v28 = sampGetCharHandleBySampPlayerId(v26)

                    if v27 then
                        if isCharOnScreen(v28) then
                            local v29 = {
                                GetBodyPartCoordinates(3, PLAYER_PED),
                            }
                            local v30 = {
                                GetBodyPartCoordinates(3, v28),
                            }

                            if isLineOfSightClear(v29[1], v29[2], v29[3], v30[1], v30[2], v30[3], true, true, false, true, true) then
                                color = 4278255360
                            else
                                color = 4294901760
                            end

                            local v31 = {
                                3,
                                4,
                                5,
                                51,
                                52,
                                41,
                                42,
                                31,
                                32,
                                33,
                                21,
                                22,
                                23,
                                2,
                            }

                            for v32 = 1, #v31 do
                                pos1 = {
                                    GetBodyPartCoordinates(v31[v32], v28),
                                }
                                pos2 = {
                                    GetBodyPartCoordinates(v31[v32] + 1, v28),
                                }
                                pos1Screen = {
                                    convert3DCoordsToScreen(pos1[1], pos1[2], pos1[3]),
                                }
                                pos2Screen = {
                                    convert3DCoordsToScreen(pos2[1], pos2[2], pos2[3]),
                                }

                                renderDrawLine(pos1Screen[1], pos1Screen[2], pos2Screen[1], pos2Screen[2], 1, color)
                            end
                            for v33 = 4, 5 do
                                pos2 = {
                                    GetBodyPartCoordinates(v33 * 10 + 1, v28),
                                }
                                pos2Screen = {
                                    convert3DCoordsToScreen(pos2[1], pos2[2], pos2[3]),
                                }

                                renderDrawLine(pos1Screen[1], pos1Screen[2], pos2Screen[1], pos2Screen[2], 1, color)
                            end

                            local v34 = {
                                53,
                                43,
                                24,
                                34,
                                6,
                            }

                            for v35 = 1, #v34 do
                                pos = {
                                    GetBodyPartCoordinates(v34[v35], v28),
                                }
                                pos1Screen = {
                                    convert3DCoordsToScreen(pos[1], pos[2], pos[3]),
                                }
                            end
                        end
                    end
                end
            end
        end
        if GUI.DrawFOV.v and (GUI.AtivarAimbot.v and (isPlayerArmed() and not IgnoreDrawFovArma())) then
            local v36 = nil
            local v37 = (GUI.aimfovik and GUI.aimfovik.v or 0) * 29
            local v38 = math.min(v37, 1150)

            if GUI.isAimbotLocked and (GUI.targetHandle and doesCharExist(GUI.targetHandle)) then
                local v39 = GUI.bone_ids[GUI.selected_bone.v + 1]
                local v40, v41, v42 = GetBodyPartCoordinates(v39, GUI.targetHandle)

                if v40 and (v41 and v42) then
                    if v39 == 8 then
                        v42 = v42 + 0.04
                    elseif v39 == 3 then
                        v42 = v42 + 0.03
                    elseif v39 == 25 or v39 == 35 then
                        v42 = v42 + 0.02
                    elseif v39 == 54 or v39 == 44 then
                        v42 = v42 + 0.01
                    elseif v39 == 22 or v39 == 32 then
                        v42 = v42 + 0.02
                    elseif v39 == 52 or v39 == 42 then
                        v42 = v42 + 0.01
                    elseif v39 == 201 then
                        v42 = v42 + 0.05
                    end

                    v36 = {
                        convert3DCoordsToScreen(v40, v41, v42),
                    }
                end
            end

            local v43 = v36 or {
                convertGameScreenCoordsToWindowScreenCoords(339.1, 179.1),
            }
            local v44 = GUI.isAimbotLocked and 4278255360 or 4294901760

            renderFigure2215215D(v43[1], v43[2], v38, 3, v44)
        end
    end
end
function GetNearestPed(p45)
    local _v = GUI.maxDistAim.v
    local v47 = -1

    for v48 = 0, sampGetMaxPlayerId(true)do
        if sampIsPlayerConnected(v48) then
            local v49, v50 = sampGetCharHandleBySampPlayerId(v48)

            if v49 then
                if isCharOnScreen(v50) then
                    if not isCharDead(v50) then
                        local v51 = {
                            GetBodyPartCoordinates(8, v50),
                        }
                        local v52 = {
                            getActiveCameraCoordinates(),
                        }

                        if v51[1] then
                            if v51[2] then
                                if v51[3] then
                                    local v53 = {
                                        v52[1] - v51[1],
                                        v52[2] - v51[2],
                                        v52[3] - v51[3],
                                    }
                                    local v54 = isWidescreenOnInOptions() and 0.0778 or 0.103
                                    local v55 = {
                                        math.atan2(v53[2], v53[1]) + 0.04253,
                                        math.atan2(math.sqrt(v53[1] ^ 2 + v53[2] ^ 2), v53[3]) - math.pi / 2 - v54,
                                    }
                                    local v56 = {
                                        fix(representIntAsFloat(readMemory(11989592, 4, false))),
                                        fix(representIntAsFloat(readMemory(11989576, 4, false))),
                                    }
                                    local v57 = math.sqrt((v55[1] - v56[1]) ^ 2 + (v55[2] - v56[2]) ^ 2) * 57.2957795131

                                    if v57 <= p45 then
                                        if getDistanceFromPed(v50) < _v then
                                            v47 = v50
                                            p45 = v57
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v47
end
function GetBodyPartCoordinates(p58, p59)
    if doesCharExist(p59) then
        local v60 = getCharPointer(p59)
        local _float3 = _ffi.new('float[3]')

        _int__thiscallvoidfloatintbool(_ffi.cast('void*', v60), _float3, p58, true)

        return _float3[0], _float3[1], _float3[2]
    end
end
function renderFigure2215215D(p62, p63, p64, _, p65)
    local v66 = 100
    local v67 = 2 * math.pi / v66
    local v68 = p62 + p64
    local v69 = p63

    for v70 = 1, v66 + 1 do
        local v71 = v67 * v70
        local v72 = p62 + math.cos(v71) * p64
        local v73 = p63 + math.sin(v71) * p64

        renderDrawLine(v68, v69, v72, v73, 1.9, p65)

        v69 = v73
        v68 = v72
    end
end
function SmoothAimBot()
    while true do
        repeat
            wait(0)

            GUI.isAimbotLocked = false
            GUI.targetHandle = nil

            local v74 = isKeyDown(_vkeys.VK_RBUTTON)
        until GUI.AtivarAimbot.v and (isPlayerArmed() and v74)

        local v75 = GetNearestPed(GUI.aimfovik.v)

        if v75 ~= -1 then
            local v76, v77 = sampGetPlayerIdByCharHandle(v75)
            local v78 = sampGetPlayerIdByCharHandle(PLAYER_PED)

            if GUI.ignorecolor.v and sampGetPlayerColor(v78) == sampGetPlayerColor(v77) then
                return false
            end
            if v76 and not (isTargetAFK(v77) or GUI.friends and GUI.friends[v77]) and (GUI.aimbot_config.v ~= 1 or not isPlayerInVehicle(v75)) then
                local v79, v80, v81 = getCharCoordinates(PLAYER_PED)
                local v82 = GUI.bone_ids[GUI.selected_bone.v + 1]
                local v83, v84, v85 = GetBodyPartCoordinates(v82, v75)

                if v83 and (v84 and v85) then
                    if v82 == 8 then
                        v85 = v85 + 0.04
                    elseif v82 == 3 then
                        v85 = v85 + 0.03
                    elseif v82 == 25 or v82 == 35 then
                        v85 = v85 + 0.02
                    elseif v82 == 54 or v82 == 44 then
                        v85 = v85 + 0.01
                    elseif v82 == 22 or v82 == 32 then
                        v85 = v85 + 0.02
                    elseif v82 == 52 or v82 == 42 then
                        v85 = v85 + 0.01
                    elseif v82 == 201 then
                        v85 = v85 + 0.05
                    end

                    local v86 = {v79, v80, v81}
                    local v87 = {v83, v84, v85}

                    if not GUI.IgnoreObjectAim.v and true or isLineOfSightClear(v86[1], v86[2], v86[3], v87[1], v87[2], v87[3], true, false, false, true, false, false, false) then
                        GUI.isAimbotLocked = true
                        GUI.targetHandle = v75

                        targetAtCoords2(v87[1], v87[2], v87[3])

                        local v88 = {
                            v86[1] - v87[1],
                            v86[2] - v87[2],
                            v86[3] - v87[3],
                        }
                        local v89 = math.sqrt(v88[1] ^ 2 + v88[2] ^ 2 + v88[3] ^ 2)
                        local v90 = isWidescreenOnInOptions() and 0.0778 or 0.103
                        local v91 = math.atan2(v88[2], v88[1]) + 0.04253
                        local v92 = math.atan2(math.sqrt(v88[1] ^ 2 + v88[2] ^ 2), v88[3]) - math.pi / 2 - v90
                        local v93 = {
                            fix(representIntAsFloat(readMemory(11989592, 4, false))),
                            fix(representIntAsFloat(readMemory(11989576, 4, false))),
                        }
                        local v94

                        if SmoothSniper() then
                            v94 = {
                                (v91 - v93[1]) / 60,
                                (v92 - v93[2]) / 60,
                            }
                        else
                            v94 = {
                                (v91 - v93[1]) / math.max(1, GUI.AimSmooth.v),
                                (v92 - v93[2]) / math.max(1, GUI.AimSmooth.v),
                            }
                        end

                        local v95

                        if v82 == 8 then
                            v95 = math.max(0.1, math.min(1.2, 25 / v89))
                        elseif v82 == 25 or v82 == 35 then
                            v95 = math.max(0.05, math.min(0.8, 20 / v89))
                        elseif v82 == 54 or v82 == 44 then
                            v95 = math.max(0.03, math.min(0.5, 15 / v89))
                        elseif v82 == 22 or v82 == 32 then
                            v95 = math.max(0.04, math.min(0.7, 18 / v89))
                        elseif v82 == 52 or v82 == 42 then
                            v95 = math.max(0.02, math.min(0.4, 12 / v89))
                        elseif v82 == 201 then
                            v95 = math.max(0.15, math.min(1.5, 30 / v89))
                        else
                            v95 = math.max(0.05, math.min(0.6, 15 / v89))
                        end

                        local _ = v92 + v95

                        setCameraPositionUnfixed(v93[2] + v94[2], v93[1] + v94[1])

                        if v89 > 30 then
                            local v96 = math.min(0.1, v89 / 100)

                            setCameraPositionUnfixed(v93[2] + v94[2] * v96, v93[1] + v94[1] * v96)
                        end
                    end
                end
            end
        end
    end
end
function isTargetAFK(p97)
    if GUI.aimbot_config.v ~= 3 then
        return false
    else
        return sampIsPlayerPaused(p97)
    end
end
function targetAtCoords2(p98, p99, p100)
    local v101, v102, v103 = getActiveCameraCoordinates()
    local v104 = {
        fX = v101 - p98,
        fY = v102 - p99,
        fZ = v103 - p100,
    }
    local v105 = representIntAsFloat(readMemory(12840868, 4, false))
    local v106 = {
        representIntAsFloat(readMemory(11987984, 4, false)),
        representIntAsFloat(readMemory(11987988, 4, false)),
    }
    local v107 = math.tan(getCameraFov() * 0.5 * 0.017453292)
    local v108 = 3.14159265 - math.atan2(1, v107 * ((0.5 - v106[1]) * (2 / v105)))
    local v109 = 3.14159265 - math.atan2(1, v107 * 2 * (v106[2] - 0.5))
    local v110 = readMemory(11989416, 1, false)

    if v110 ~= 53 and v110 ~= 55 then
        v108 = 1.570796325
        v109 = 1.570796325
    end

    local v111 = math.atan2(v104.fY, -v104.fX) - 1.570796325
    local v112 = math.atan2(math.sqrt(v104.fX * v104.fX + v104.fY * v104.fY), v104.fZ)

    setCameraPositionUnfixed(v112 - v108, v109 - v111)
end
function SmoothSniper()
    local v113 = getCurrentCharWeapon(PLAYER_PED)

    return v113 == 30 or (v113 == 31 or (v113 == 34 or (v113 == 29 or (v113 == 24 or (v113 == 25 or (v113 == 26 or (v113 == 22 or (v113 == 27 or (v113 == 34 or (v113 == 28 or v113 == 32))))))))))
end
function fix(p114)
    if math.pi >= p114 then
        if p114 < -math.pi then
            p114 = p114 + math.pi * 2
        end
    else
        p114 = p114 - math.pi * 2
    end

    return p114
end
function getDistanceFromPed(p115)
    if not doesCharExist(p115) then
        return math.huge
    end

    local v116, v117, v118 = getCharCoordinates(p115)
    local v119, v120, v121 = getActiveCameraCoordinates()

    return math.sqrt((v119 - v116) ^ 2 + (v120 - v117) ^ 2 + (v121 - v118) ^ 2)
end
function isPlayerArmed()
    local v122 = getCurrentCharWeapon(PLAYER_PED)

    return 0 < v122 and v122 ~= 16
end
function IgnoreDrawFovArma()
    return getCurrentCharWeapon(PLAYER_PED) == 34
end

local function u124(p123)
    return math.floor(p123 + 0.5)
end

function _imgui.CustomSlider3(p125, p126, p127, p128, p129, p130)
    assert(p128 ~= nil and p129 ~= nil, '')

    local v131 = p125:gsub('##.+', '')
    local v132 = _imgui.GetWindowDrawList()
    local v133 = _imgui.GetCursorScreenPos()

    UI_CUSTOM_SLIDER = UI_CUSTOM_SLIDER or {}

    local v134 = UI_CUSTOM_SLIDER[p125] or {
        active = false,
        hovered = false,
        start = 0,
    }

    UI_CUSTOM_SLIDER[p125] = v134

    local v135 = _imgui.CalcTextSize(v131)
    local v136 = string.format(p130 or (p127 and '%d' or '%0.3f'), p126.v)
    local v137 = _imgui.CalcTextSize(v136)
    local v138 = 175
    local v139 = 35
    local v140 = v138 + v135.x + v137.x + 30
    local v141 = v133.x + v135.x + 10
    local v142 = v141 + v138

    _imgui.InvisibleButton(p125, _imgui.ImVec2(v140, v139))

    v134.active = _imgui.IsItemActive()

    if v134.hovered ~= _imgui.IsItemHovered() then
        v134.hovered = _imgui.IsItemHovered()
        v134.start = os.clock()
    end

    local v143 = _imgui.GetColorU32(_imgui.ImVec4(0.1, 0.1, 0.1, 1))
    local v144 = _imgui.GetColorU32(_imgui.ImVec4(1, 0.2, 0.2, 1))
    local v145 = _imgui.GetColorU32(_imgui.ImVec4(1, 1, 1, 1))
    local v146 = v134.active and _imgui.GetColorU32(_imgui.ImVec4(1, 1, 1, 1)) or _imgui.GetColorU32(_imgui.ImVec4(0.7, 0.7, 0.7, 1))

    if v134.active then
        local v147 = _imgui.GetMousePos()

        if v141 > v147.x or v147.x > v142 then
        end

        local v148 = (v147.x - v141) / v138
        local v149 = p128 + (p129 - p128) * v148

        if p128 <= v149 and v149 <= p129 then
            local v150 = p127 and u124(v149)

            if v150 then
                v149 = v150
            end
            if v149 then
            end
        end

        v149 = v149 < p128 and p128 and p128 or p129
        p126.v = v149
    end

    local v151 = v141 + v138 / (p129 - p128) * (p126.v - p128)
    local v152 = math.max(math.min(v151, v142), v141)

    v132:AddText(_imgui.ImVec2(v133.x, v133.y + v139 / 2 - v135.y / 2), v146, v131)
    v132:AddRectFilled(_imgui.ImVec2(v141, v133.y + v139 / 2 - 2), _imgui.ImVec2(v142, v133.y + v139 / 2 + 2), v143, 3)
    v132:AddRectFilled(_imgui.ImVec2(v141, v133.y + v139 / 2 - 2), _imgui.ImVec2(v152, v133.y + v139 / 2 + 2), v144, 3)
    v132:AddCircleFilled(_imgui.ImVec2(v152, v133.y + v139 / 2), 7, v145)
    v132:AddText(_imgui.ImVec2(v142 + 10, v133.y + v139 / 2 - v137.y / 2), v146, v136)

    return v134.active
end

local u153 = _imgui.ImGlyphRanges({
    _fAwesome5.min_range,
    _fAwesome5.max_range,
})
local u154 = nil

function _imgui.BeforeDrawFrame()
    if u154 == nil then
        local v155 = _imgui.ImFontConfig()

        v155.MergeMode = true
        u154 = _imgui.GetIO().Fonts:AddFontFromFileTTF('moonloader/resource/fonts/fa-solid-900.ttf', 13, v155, u153)

        local v156 = _imgui.GetIO().Fonts:GetGlyphRangesDefault()

        font1 = _imgui.GetIO().Fonts:AddFontFromFileTTF(getWorkingDirectory() .. '/sproject/fontes/fonte.ttf', 14, nil, v156)
        fonte2 = _imgui.GetIO().Fonts:AddFontFromFileTTF(getWorkingDirectory() .. '/sproject/fontes/fonte2.otf', 27, nil, v156)
    end
end
function ApplySyle()
    _imgui.SwitchContext()

    local v157 = _imgui.GetStyle()
    local _Colors = v157.Colors
    local _Col = _imgui.Col
    local _ImVec4 = _imgui.ImVec4
    local _ = _imgui.ImVec2

    v157.WindowRounding = 15
    v157.WindowTitleAlign = _imgui.ImVec2(0.5, 0.5)
    v157.ChildWindowRounding = 3
    v157.FrameRounding = 2
    v157.ItemSpacing = _imgui.ImVec2(5, 4)
    v157.ScrollbarSize = 1
    v157.GrabMinSize = 8
    v157.GrabRounding = 3
    v157.WindowPadding = _imgui.ImVec2(4, 4)
    v157.FramePadding = _imgui.ImVec2(2.5, 3.5)
    v157.ButtonTextAlign = _imgui.ImVec2(0.02, 0.4)
    _Colors[_Col.Text] = _ImVec4(1, 1, 1, 1)
    _Colors[_Col.TextDisabled] = _ImVec4(0.5, 0.5, 0.5, 1)
    _Colors[_Col.WindowBg] = _ImVec4(0, 0, 0, 1)
    _Colors[_Col.ChildWindowBg] = _ImVec4(0, 0, 0, 1)
    _Colors[_Col.PopupBg] = _ImVec4(0.08, 0.08, 0.08, 0.94)
    _Colors[_Col.ComboBg] = _Colors[_Col.PopupBg]
    _Colors[_Col.Border] = _ImVec4(0.43, 0.43, 0.5, 0.5)
    _Colors[_Col.BorderShadow] = _ImVec4(0, 0, 0, 0)
    _Colors[_Col.FrameBg] = _ImVec4(0.12, 0.12, 0.12, 0.94)
    _Colors[_Col.FrameBgHovered] = _ImVec4(0.45, 0.45, 0.45, 0.85)
    _Colors[_Col.FrameBgActive] = _ImVec4(0.63, 0.63, 0.63, 0.63)
    _Colors[_Col.TitleBg] = _ImVec4(0.13, 0.13, 0.13, 0.99)
    _Colors[_Col.TitleBgActive] = _ImVec4(0.13, 0.13, 0.13, 0.99)
    _Colors[_Col.TitleBgCollapsed] = _ImVec4(0.05, 0.05, 0.05, 0.79)
    _Colors[_Col.MenuBarBg] = _ImVec4(0.14, 0.14, 0.14, 1)
    _Colors[_Col.ScrollbarBg] = _ImVec4(0.13, 0.13, 0.13, 0.99)
    _Colors[_Col.ScrollbarGrab] = _ImVec4(0.31, 0.31, 0.31, 1)
    _Colors[_Col.ScrollbarGrabHovered] = _ImVec4(0.41, 0.41, 0.41, 1)
    _Colors[_Col.ScrollbarGrabActive] = _ImVec4(0.51, 0.51, 0.51, 1)
    _Colors[_Col.CheckMark] = _ImVec4(1, 1, 1, 1)
    _Colors[_Col.SliderGrab] = _ImVec4(0.28, 0.28, 0.28, 1)
    _Colors[_Col.SliderGrabActive] = _ImVec4(0.35, 0.35, 0.35, 1)
    _Colors[_Col.Button] = _ImVec4(0.12, 0.12, 0.12, 0.94)
    _Colors[_Col.ButtonHovered] = _ImVec4(0.34, 0.34, 0.35, 0.89)
    _Colors[_Col.ButtonActive] = _ImVec4(0.21, 0.21, 0.21, 0.81)
    _Colors[_Col.Header] = _ImVec4(0.12, 0.12, 0.12, 0.94)
    _Colors[_Col.HeaderHovered] = _ImVec4(0.34, 0.34, 0.35, 0.89)
    _Colors[_Col.HeaderActive] = _ImVec4(0.12, 0.12, 0.12, 0.94)
    _Colors[_Col.Separator] = _Colors[_Col.Border]
    _Colors[_Col.SeparatorHovered] = _ImVec4(0.26, 0.59, 0.98, 0.78)
    _Colors[_Col.SeparatorActive] = _ImVec4(0.26, 0.59, 0.98, 1)
    _Colors[_Col.ResizeGrip] = _ImVec4(0.26, 0.59, 0.98, 0.25)
    _Colors[_Col.ResizeGripHovered] = _ImVec4(0.26, 0.59, 0.98, 0.67)
    _Colors[_Col.ResizeGripActive] = _ImVec4(0.26, 0.59, 0.98, 0.95)
    _Colors[_Col.CloseButton] = _ImVec4(0.41, 0.41, 0.41, 0.5)
    _Colors[_Col.CloseButtonHovered] = _ImVec4(0.98, 0.39, 0.36, 1)
    _Colors[_Col.CloseButtonActive] = _ImVec4(0.98, 0.39, 0.36, 1)
    _Colors[_Col.PlotLines] = _ImVec4(0.61, 0.61, 0.61, 1)
    _Colors[_Col.PlotLinesHovered] = _ImVec4(1, 0.43, 0.35, 1)
    _Colors[_Col.PlotHistogram] = _ImVec4(0.9, 0.7, 0, 1)
    _Colors[_Col.PlotHistogramHovered] = _ImVec4(1, 0.6, 0, 1)
    _Colors[_Col.TextSelectedBg] = _ImVec4(0.26, 0.59, 0.98, 0.35)
    _Colors[_Col.ModalWindowDarkening] = _ImVec4(0.8, 0.8, 0.8, 0.35)
end

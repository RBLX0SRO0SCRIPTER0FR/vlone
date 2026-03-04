
require('lib.samp.events')

local _imgui = require('imgui')
local _vkeys = require('vkeys')
local _encoding = require('encoding')

_encoding.default = 'CP1251'

local _UTF8 = _encoding.UTF8

renderCreateFont('Arial', 8, 12)

local u5 = _imgui.ImBool(false)
local u6 = _imgui.ImBool(false)
local u7 = {
    givegun = _imgui.ImBool(false),
    resetgun = _imgui.ImBool(false),
    setgun = _imgui.ImBool(false),
}

({}).requestclass = _imgui.ImInt(0)

local u8 = _imgui.ImInt(1)
local u9 = _imgui.ImBuffer(10)
local u10 = {
    [0] = '##',
    [1] = 'Brass Knuckles',
    [2] = 'Golf Club',
    [3] = 'Nightstick',
    [4] = 'Knife',
    [5] = 'Baseball Bat',
    [6] = 'Shovel',
    [7] = 'Pool Cue',
    [8] = 'Katana',
    [9] = 'Chainsaw',
    [10] = 'Purple Dildo',
    [11] = 'Dildo',
    [12] = 'Vibrator',
    [13] = 'Silver Vibrator',
    [14] = 'Flowers',
    [15] = 'Cane',
    [16] = 'Grenade',
    [17] = 'Tear Gas',
    [18] = 'Molotov Cocktail',
    [19] = '##',
    [20] = '##',
    [21] = '##',
    [22] = 'Pistol',
    [23] = 'Silent Pistol',
    [24] = 'Desert Eagle',
    [25] = 'Shotgun',
    [26] = 'Sawnoff Shotgun',
    [27] = 'Combat Shotgun',
    [28] = 'Micro SMG/Uzi',
    [29] = 'MP5',
    [30] = 'AK-47',
    [31] = 'M4',
    [32] = 'Tec-9',
    [33] = 'Contry Rifle',
    [34] = 'Sniper Rifle',
    [35] = 'RPG',
    [36] = 'HS Rocket',
    [37] = 'Flame Thrower',
    [38] = 'Minigun',
    [39] = 'Satchel charge',
    [40] = 'Detonator',
    [41] = 'Spraycan',
    [42] = 'Fire Extinguisher',
    [43] = 'Camera',
    [44] = 'Night Vision Goggles',
    [45] = 'Thermal Goggles',
    [46] = 'Parachute',
}

function _imgui.OnDrawFrame()
    if u5.v then
        local v11, v12 = getScreenResolution()

        _imgui.SetNextWindowPos(_imgui.ImVec2(v11 / 2 - 200, v12 / 2), _imgui.Cond.FirstUseEver)
        _imgui.SetNextWindowSize(_imgui.ImVec2(400, 250), _imgui.Cond.FirstUseEver)
        _imgui.Begin(_UTF8('!2Dfxx Bypass'), u5, _imgui.WindowFlags.NoResize)

        local _x = _imgui.GetWindowSize().x
        local v14 = 385
        local v15 = 40
        local v16 = 120
        local v17 = (_x - (v16 * 2 + 10)) / 2
        local v18 = (_x - (180 * 2 + 20)) / 2

        _imgui.SetCursorPosX(v18)
        _imgui.Checkbox(_UTF8('ResetPlayerWeapons'), u7.resetgun)
        _imgui.SameLine()
        _imgui.Checkbox(_UTF8('Bypass de Armas AC'), u6)
        _imgui.SetCursorPosX(v18 + 100)
        _imgui.Checkbox(_UTF8('GivePlayerWeapon'), u7.givegun)
        _imgui.SameLine()
        _imgui.Checkbox(_UTF8('SetPlayerWeapon'), u7.setgun)
        _imgui.SetCursorPosX(v17)

        if _imgui.Button(_UTF8('Adicionar Arma'), _imgui.ImVec2(v16, 25)) then
            local v19 = tonumber(u9.v) or 1000

            giveGun(u8.v, v19)
        end

        _imgui.SameLine()

        if _imgui.Button(_UTF8('Remover Arma'), _imgui.ImVec2(v16, 25)) then
            removeWeaponFromChar(PLAYER_PED, u8.v)
        end

        _imgui.SetCursorPosY(_imgui.GetCursorPos().y + 10)
        _imgui.SetCursorPosX((_x - v14) / 2)
        _imgui.PushItemWidth(v14)
        _imgui.Combo(_UTF8('Escolha a Arma'), u8, u10)
        _imgui.PopItemWidth()
        _imgui.SetCursorPosY(_imgui.GetCursorPos().y + 10)

        local v20 = (_x - _imgui.CalcTextSize(_UTF8('Qtd Municoes')).x) / 2

        _imgui.SetCursorPosX(v20)
        _imgui.Text(_UTF8('Qtd Municoes'))
        _imgui.SetCursorPosY(_imgui.GetCursorPos().y + 5)
        _imgui.SetCursorPosX((_x - v15) / 2)
        _imgui.PushItemWidth(v15)
        _imgui.InputText(_UTF8('##Municoes'), u9, 4)
        _imgui.PopItemWidth()

        local v21 = 250
        local v22 = (_x - v21) / 2

        _imgui.SetCursorPosX(v22)

        if _imgui.Button(_UTF8('Remover Todas as Armas'), _imgui.ImVec2(v21, 25)) then
            for v23 = 1, 46 do
                removeWeaponFromChar(PLAYER_PED, v23)
            end
        end

        _imgui.End()
    end
end
function main()
    repeat
        wait(0)
    until isSampAvailable()

    while true do
        repeat
            wait(0)

            _imgui.Process = u5.v

            sampRegisterChatCommand('bypass', function()
                u5.v = not u5.v
            end)
        until wasKeyPressed(_vkeys.VK_OEM_5) and not sampIsChatInputActive()

        restoreCameraJumpcut()
        freezeCharPosition(PLAYER_PED, false)
        lockPlayerControl(false)

        local v24 = raknetNewBitStream()

        raknetBitStreamWriteBool(v24, true)
        raknetEmulRpcReceiveBitStream(15, v24)
        raknetDeleteBitStream(v24)
    end
end
function onSendPacket(p25, _, _, _, _)
    if u6.v and p25 == 204 then
        return false
    end
end
function onReceiveRpc(p26, _)
    if u7.givegun.v and p26 == 22 then
        return false
    end
    if u7.resetgun.v and p26 == 21 then
        return false
    end
    if u7.setgun.v and p26 == 67 then
        return false
    end
end
function giveGun(p27, p28)
    local v29 = getWeapontypeModel(p27)

    requestModel(v29)
    loadAllModelsNow()
    giveWeaponToChar(PLAYER_PED, p27, p28)
end
function apply_custom_style()
    _imgui.SwitchContext()

    local v30 = _imgui.GetStyle()
    local _Colors = v30.Colors
    local _Col = _imgui.Col
    local _ImVec4 = _imgui.ImVec4

    v30.WindowRounding = 12
    v30.WindowTitleAlign = _imgui.ImVec2(0.5, 0.5)
    v30.ChildWindowRounding = 8
    v30.FrameRounding = 12
    v30.ItemSpacing = _imgui.ImVec2(10, 8)
    v30.ScrollbarSize = 15
    v30.ScrollbarRounding = 8
    v30.GrabMinSize = 10
    v30.GrabRounding = 12
    _Colors[_Col.FrameBg] = _ImVec4(0.23, 0.06, 0.3, 0.54)
    _Colors[_Col.FrameBgHovered] = _ImVec4(0.45, 0.15, 0.6, 0.4)
    _Colors[_Col.FrameBgActive] = _ImVec4(0.35, 0.1, 0.5, 0.67)
    _Colors[_Col.TitleBg] = _ImVec4(0.04, 0.04, 0.04, 1)
    _Colors[_Col.TitleBgActive] = _ImVec4(0.28, 0.06, 0.52, 1)
    _Colors[_Col.TitleBgCollapsed] = _ImVec4(0, 0, 0, 0.51)
    _Colors[_Col.CheckMark] = _ImVec4(0.8, 0.9, 1, 1)
    _Colors[_Col.SliderGrab] = _ImVec4(0, 0.6, 0.85, 1)
    _Colors[_Col.SliderGrabActive] = _ImVec4(0, 0.75, 0.95, 1)
    _Colors[_Col.Button] = _ImVec4(0.2, 0.1, 0.45, 0.4)
    _Colors[_Col.ButtonHovered] = _ImVec4(0.2, 0.15, 0.6, 1)
    _Colors[_Col.ButtonActive] = _ImVec4(0.15, 0.1, 0.5, 1)
    _Colors[_Col.Header] = _ImVec4(0.25, 0.05, 0.45, 0.31)
    _Colors[_Col.HeaderHovered] = _ImVec4(0.3, 0.1, 0.5, 0.8)
    _Colors[_Col.HeaderActive] = _ImVec4(0.35, 0.1, 0.55, 1)
    _Colors[_Col.Separator] = _Colors[_Col.Border]
    _Colors[_Col.SeparatorHovered] = _ImVec4(0.35, 0.05, 0.5, 0.78)
    _Colors[_Col.SeparatorActive] = _ImVec4(0.4, 0.05, 0.55, 1)
    _Colors[_Col.ResizeGrip] = _ImVec4(0, 0.6, 0.85, 0.25)
    _Colors[_Col.ResizeGripHovered] = _ImVec4(0, 0.75, 0.95, 0.67)
    _Colors[_Col.ResizeGripActive] = _ImVec4(0, 0.75, 0.95, 0.95)
    _Colors[_Col.TextSelectedBg] = _ImVec4(0.2, 0.1, 0.45, 0.35)
    _Colors[_Col.Text] = _ImVec4(0.95, 0.95, 1, 1)
    _Colors[_Col.TextDisabled] = _ImVec4(0.6, 0.6, 0.6, 1)
    _Colors[_Col.WindowBg] = _ImVec4(0.06, 0.06, 0.06, 0.94)
    _Colors[_Col.ChildWindowBg] = _ImVec4(1, 1, 1, 0)
    _Colors[_Col.PopupBg] = _ImVec4(0.08, 0.08, 0.08, 0.94)
    _Colors[_Col.ComboBg] = _Colors[_Col.PopupBg]
    _Colors[_Col.Border] = _ImVec4(0.43, 0.43, 0.5, 0.5)
    _Colors[_Col.BorderShadow] = _ImVec4(0, 0, 0, 0)
    _Colors[_Col.MenuBarBg] = _ImVec4(0.14, 0.14, 0.14, 1)
    _Colors[_Col.ScrollbarBg] = _ImVec4(0.02, 0.02, 0.02, 0.53)
    _Colors[_Col.ScrollbarGrab] = _ImVec4(0.31, 0.31, 0.31, 1)
    _Colors[_Col.ScrollbarGrabHovered] = _ImVec4(0.41, 0.41, 0.41, 1)
    _Colors[_Col.ScrollbarGrabActive] = _ImVec4(0.51, 0.51, 0.51, 1)
    _Colors[_Col.CloseButton] = _ImVec4(0.41, 0.41, 0.41, 0.5)
    _Colors[_Col.CloseButtonHovered] = _ImVec4(0.5, 0, 1, 1)
    _Colors[_Col.CloseButtonActive] = _ImVec4(0.5, 0, 1, 1)
    _Colors[_Col.PlotLines] = _ImVec4(0.61, 0.61, 0.61, 1)
    _Colors[_Col.PlotLinesHovered] = _ImVec4(0, 0.75, 0.95, 1)
    _Colors[_Col.PlotHistogram] = _ImVec4(0.5, 0, 1, 1)
    _Colors[_Col.PlotHistogramHovered] = _ImVec4(0.7, 0, 1, 1)
    _Colors[_Col.ModalWindowDarkening] = _ImVec4(0.8, 0.8, 0.8, 0.35)
end

apply_custom_style()

function samp_create_sync_data(p34, p35)
    local _ffi = require('ffi')
    local _sampfuncs = require('sampfuncs')
    local _sampraknet = require('samp.raknet')
    local v39 = p35 or true
    local u40 = ({
        player = {
            'PlayerSyncData',
            _sampraknet.PACKET.PLAYER_SYNC,
            sampStorePlayerOnfootData,
        },
        vehicle = {
            'VehicleSyncData',
            _sampraknet.PACKET.VEHICLE_SYNC,
            sampStorePlayerIncarData,
        },
        passenger = {
            'PassengerSyncData',
            _sampraknet.PACKET.PASSENGER_SYNC,
            sampStorePlayerPassengerData,
        },
        aim = {
            'AimSyncData',
            _sampraknet.PACKET.AIM_SYNC,
            sampStorePlayerAimData,
        },
        trailer = {
            'TrailerSyncData',
            _sampraknet.PACKET.TRAILER_SYNC,
            sampStorePlayerTrailerData,
        },
        unoccupied = {
            'UnoccupiedSyncData',
            _sampraknet.PACKET.UNOCCUPIED_SYNC,
            nil,
        },
        bullet = {
            'BulletSyncData',
            _sampraknet.PACKET.BULLET_SYNC,
            nil,
        },
        spectator = {
            'SpectatorSyncData',
            _sampraknet.PACKET.SPECTATOR_SYNC,
            nil,
        },
    })[p34]
    local v41 = 'struct ' .. u40[1]
    local u42 = _ffi.new(v41, {})
    local u43 = tonumber(_ffi.cast('uintptr_t', _ffi.new(v41 .. '*', u42)))
    local v44 = v39 and u40[3]

    if v44 then
        local v45

        if v39 == true then
            local v46

            v46, v45 = sampGetPlayerIdByCharHandle(PLAYER_PED)
        else
            v45 = tonumber(v39)
        end

        v44(v45, u43)
    end

    return setmetatable({
        send = function()
            local v47 = raknetNewBitStream()

            raknetBitStreamWriteInt8(v47, u40[2])
            raknetBitStreamWriteBuffer(v47, u43, _ffi.sizeof(u42))
            raknetSendBitStreamEx(v47, _sampfuncs.HIGH_PRIORITY, _sampfuncs.UNRELIABLE_SEQUENCED, 1)
            raknetDeleteBitStream(v47)
        end,
    }, {
        __index = function(_, p48)
            return u42[p48]
        end,
        __newindex = function(_, p49, p50)
            u42[p49] = p50
        end,
    })
end
function emul_rpc(p51, p52)
    local _sampeventsbitstream_io = require('samp.events.bitstream_io')
    local _sampeventshandlers = require('samp.events.handlers')
    local _sampeventsextra_types = require('samp.events.extra_types')
    local v56 = {
        onInitGame = true,
        onCreateObject = true,
        onInitMenu = true,
        onShowTextDraw = true,
        onVehicleStreamIn = true,
        onSetObjectMaterial = true,
        onSetObjectMaterialText = true,
    }
    local v57 = {
        PlayerScorePingMap = true,
        Int32Array3 = true,
    }
    local v58 = ({
        onInitGame = {139},
        onPlayerJoin = {
            'int16',
            'int32',
            'bool8',
            'string8',
            137,
        },
        onPlayerQuit = {
            'int16',
            'int8',
            138,
        },
        onRequestClassResponse = {
            'bool8',
            'int8',
            'int32',
            'int8',
            'vector3d',
            'float',
            'Int32Array3',
            'Int32Array3',
            128,
        },
        onRequestSpawnResponse = {
            'bool8',
            129,
        },
        onSetPlayerName = {
            'int16',
            'string8',
            'bool8',
            11,
        },
        onSetPlayerPos = {
            'vector3d',
            12,
        },
        onSetPlayerPosFindZ = {
            'vector3d',
            13,
        },
        onSetPlayerHealth = {
            'float',
            14,
        },
        onTogglePlayerControllable = {
            'bool8',
            15,
        },
        onPlaySound = {
            'int32',
            'vector3d',
            16,
        },
        onSetWorldBounds = {
            'float',
            'float',
            'float',
            'float',
            17,
        },
        onGivePlayerMoney = {
            'int32',
            18,
        },
        onSetPlayerFacingAngle = {
            'float',
            19,
        },
        onGivePlayerWeapon = {
            'int32',
            'int32',
            22,
        },
        onSetPlayerTime = {
            'int8',
            'int8',
            29,
        },
        onSetToggleClock = {
            'bool8',
            30,
        },
        onPlayerStreamIn = {
            'int16',
            'int8',
            'int32',
            'vector3d',
            'float',
            'int32',
            'int8',
            32,
        },
        onSetShopName = {
            'string256',
            33,
        },
        onSetPlayerSkillLevel = {
            'int16',
            'int32',
            'int16',
            34,
        },
        onSetPlayerDrunk = {
            'int32',
            35,
        },
        onCreate3DText = {
            'int16',
            'int32',
            'vector3d',
            'float',
            'bool8',
            'int16',
            'int16',
            'encodedString4096',
            36,
        },
        onSetRaceCheckpoint = {
            'int8',
            'vector3d',
            'vector3d',
            'float',
            38,
        },
        onPlayAudioStream = {
            'string8',
            'vector3d',
            'float',
            'bool8',
            41,
        },
        onRemoveBuilding = {
            'int32',
            'vector3d',
            'float',
            43,
        },
        onCreateObject = {44},
        onSetObjectPosition = {
            'int16',
            'vector3d',
            45,
        },
        onSetObjectRotation = {
            'int16',
            'vector3d',
            46,
        },
        onDestroyObject = {
            'int16',
            47,
        },
        onPlayerDeathNotification = {
            'int16',
            'int16',
            'int8',
            55,
        },
        onSetMapIcon = {
            'int8',
            'vector3d',
            'int8',
            'int32',
            'int8',
            56,
        },
        onRemoveVehicleComponent = {
            'int16',
            'int16',
            57,
        },
        onRemove3DTextLabel = {
            'int16',
            58,
        },
        onPlayerChatBubble = {
            'int16',
            'int32',
            'float',
            'int32',
            'string8',
            59,
        },
        onUpdateGlobalTimer = {
            'int32',
            60,
        },
        onShowDialog = {
            'int16',
            'int8',
            'string8',
            'string8',
            'string8',
            'encodedString4096',
            61,
        },
        onDestroyPickup = {
            'int32',
            63,
        },
        onLinkVehicleToInterior = {
            'int16',
            'int8',
            65,
        },
        onSetPlayerArmour = {
            'float',
            66,
        },
        onSetPlayerArmedWeapon = {
            'int32',
            67,
        },
        onSetSpawnInfo = {
            'int8',
            'int32',
            'int8',
            'vector3d',
            'float',
            'Int32Array3',
            'Int32Array3',
            68,
        },
        onSetPlayerTeam = {
            'int16',
            'int8',
            69,
        },
        onPutPlayerInVehicle = {
            'int16',
            'int8',
            70,
        },
        onSetPlayerColor = {
            'int16',
            'int32',
            72,
        },
        onDisplayGameText = {
            'int32',
            'int32',
            'string32',
            73,
        },
        onAttachObjectToPlayer = {
            'int16',
            'int16',
            'vector3d',
            'vector3d',
            75,
        },
        onInitMenu = {76},
        onShowMenu = {
            'int8',
            77,
        },
        onHideMenu = {
            'int8',
            78,
        },
        onCreateExplosion = {
            'vector3d',
            'int32',
            'float',
            79,
        },
        onShowPlayerNameTag = {
            'int16',
            'bool8',
            80,
        },
        onAttachCameraToObject = {
            'int16',
            81,
        },
        onInterpolateCamera = {
            'bool',
            'vector3d',
            'vector3d',
            'int32',
            'int8',
            82,
        },
        onGangZoneStopFlash = {
            'int16',
            85,
        },
        onApplyPlayerAnimation = {
            'int16',
            'string8',
            'string8',
            'bool',
            'bool',
            'bool',
            'bool',
            'int32',
            86,
        },
        onClearPlayerAnimation = {
            'int16',
            87,
        },
        onSetPlayerSpecialAction = {
            'int8',
            88,
        },
        onSetPlayerFightingStyle = {
            'int16',
            'int8',
            89,
        },
        onSetPlayerVelocity = {
            'vector3d',
            90,
        },
        onSetVehicleVelocity = {
            'bool8',
            'vector3d',
            91,
        },
        onServerMessage = {
            'int32',
            'string32',
            93,
        },
        onSetWorldTime = {
            'int8',
            94,
        },
        onCreatePickup = {
            'int32',
            'int32',
            'int32',
            'vector3d',
            95,
        },
        onMoveObject = {
            'int16',
            'vector3d',
            'vector3d',
            'float',
            'vector3d',
            99,
        },
        onEnableStuntBonus = {
            'bool',
            104,
        },
        onTextDrawSetString = {
            'int16',
            'string16',
            105,
        },
        onSetCheckpoint = {
            'vector3d',
            'float',
            107,
        },
        onCreateGangZone = {
            'int16',
            'vector2d',
            'vector2d',
            'int32',
            108,
        },
        onPlayCrimeReport = {
            'int16',
            'int32',
            'int32',
            'int32',
            'int32',
            'vector3d',
            112,
        },
        onGangZoneDestroy = {
            'int16',
            120,
        },
        onGangZoneFlash = {
            'int16',
            'int32',
            121,
        },
        onStopObject = {
            'int16',
            122,
        },
        onSetVehicleNumberPlate = {
            'int16',
            'string8',
            123,
        },
        onTogglePlayerSpectating = {
            'bool32',
            124,
        },
        onSpectatePlayer = {
            'int16',
            'int8',
            126,
        },
        onSpectateVehicle = {
            'int16',
            'int8',
            127,
        },
        onShowTextDraw = {134},
        onSetPlayerWantedLevel = {
            'int8',
            133,
        },
        onTextDrawHide = {
            'int16',
            135,
        },
        onRemoveMapIcon = {
            'int8',
            144,
        },
        onSetWeaponAmmo = {
            'int8',
            'int16',
            145,
        },
        onSetGravity = {
            'float',
            146,
        },
        onSetVehicleHealth = {
            'int16',
            'float',
            147,
        },
        onAttachTrailerToVehicle = {
            'int16',
            'int16',
            148,
        },
        onDetachTrailerFromVehicle = {
            'int16',
            149,
        },
        onSetWeather = {
            'int8',
            152,
        },
        onSetPlayerSkin = {
            'int32',
            'int32',
            153,
        },
        onSetInterior = {
            'int8',
            156,
        },
        onSetCameraPosition = {
            'vector3d',
            157,
        },
        onSetCameraLookAt = {
            'vector3d',
            'int8',
            158,
        },
        onSetVehiclePosition = {
            'int16',
            'vector3d',
            159,
        },
        onSetVehicleAngle = {
            'int16',
            'float',
            160,
        },
        onSetVehicleParams = {
            'int16',
            'int16',
            'bool8',
            161,
        },
        onChatMessage = {
            'int16',
            'string8',
            101,
        },
        onConnectionRejected = {
            'int8',
            130,
        },
        onPlayerStreamOut = {
            'int16',
            163,
        },
        onVehicleStreamIn = {164},
        onVehicleStreamOut = {
            'int16',
            165,
        },
        onPlayerDeath = {
            'int16',
            166,
        },
        onPlayerEnterVehicle = {
            'int16',
            'int16',
            'bool8',
            26,
        },
        onUpdateScoresAndPings = {
            'PlayerScorePingMap',
            155,
        },
        onSetObjectMaterial = {84},
        onSetObjectMaterialText = {84},
        onSetVehicleParamsEx = {
            'int16',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            'int8',
            24,
        },
        onSetPlayerAttachedObject = {
            'int16',
            'int32',
            'bool',
            'int32',
            'int32',
            'vector3d',
            'vector3d',
            'vector3d',
            'int32',
            'int32',
            113,
        },
    })[p51]

    if v58 then
        local v59 = raknetNewBitStream()

        if v56[p51] then
            if p51 == 'onInitGame' then
                _sampeventshandlers.on_init_game_writer(v59, p52)
            elseif p51 == 'onCreateObject' then
                _sampeventshandlers.on_create_object_writer(v59, p52)
            elseif p51 == 'onInitMenu' then
                _sampeventshandlers.on_init_menu_writer(v59, p52)
            elseif p51 == 'onShowTextDraw' then
                _sampeventshandlers.on_show_textdraw_writer(v59, p52)
            elseif p51 == 'onVehicleStreamIn' then
                _sampeventshandlers.on_vehicle_stream_in_writer(v59, p52)
            elseif p51 == 'onSetObjectMaterial' then
                _sampeventshandlers.on_set_object_material_writer(v59, p52, 1)
            elseif p51 == 'onSetObjectMaterialText' then
                _sampeventshandlers.on_set_object_material_writer(v59, p52, 2)
            end
        else
            local v60 = #v58 - 1

            if v60 > 0 then
                for v61 = 1, v60 do
                    local v62 = v58[v61]

                    if v57[v62] then
                        _sampeventsextra_types[v62].write(v59, p52[v61])
                    else
                        _sampeventsbitstream_io[v62].write(v59, p52[v61])
                    end
                end
            end
        end

        raknetEmulRpcReceiveBitStream(v58[#v58], v59)
        raknetDeleteBitStream(v59)
    end
end

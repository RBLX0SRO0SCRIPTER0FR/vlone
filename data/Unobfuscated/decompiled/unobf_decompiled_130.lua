
local u1 = false
local u2 = nil

CreateThread(function()
    while not refreshCallback do
        Wait(250)
        TriggerServerEvent('bz_ac:server:webhookCallback')

        if u2 then
            refreshCallback = true
        end
    end
end)
RegisterNetEvent('bz_ac:client:callBack')
AddEventHandler('bz_ac:client:callBack', function(p3)
    u2 = json.decode(p3).steam
end)
CreateThread(function()
    wL = false

    while not wL do
        Wait(1000)

        if u2 then
            local v4, v5, v6 = pairs(ConfigServer.WhitelistPlayer)

            while true do
                local v7

                v6, v7 = v4(v5, v6)

                if v6 == nil then
                    break
                end
                if u2 == v7 then
                    u1 = true

                    Wait(2000)

                    wL = true
                end
            end
        end
    end
end)

function ScreenshotBasic(p8, p9)
    local u10 = GetPlayerServerId(PlayerId())

    exports['screenshot-basic']:requestScreenshotUpload(ConfigWebhook.SendACPhoto, 'files[]', function(p11)
        local _proxy_url = json.decode(p11).attachments[1].proxy_url

        TriggerServerEvent('bz_ac:server:imageWebhook', 'BZ AC', u10, p8, p9, _proxy_url, ConfigWebhook.AC_WEBHOOKLOG)
    end)
end

if ConfigServer.AntiFreeze.Working then
    CreateThread(function()
        while true do
            Wait(ConfigServer.AntiFreeze.Times.Client)
            TriggerServerEvent('bz_ac:server:antifreeze')
        end
    end)
end
if ConfigClient.EXPLOSION then
    CreateThread(function()
        local v13 = PlayerPedId()

        N_0x4757f00bc6323cfe(GetHashKey('WEAPON_EXPLOSION'), 0)

        if not ConfigClient.AntiGodmode then
            SetEntityProofs(v13, false, true, true, false, false, false, false, false)
        end
    end)
end
if ConfigClient.Blacklist_Cars.Working then
    CreateThread(function()
        Wait(2500)

        local v14, v15 = FindFirstVehicle()

        Wait(1)

        if ConfigClient.Blacklist_Cars.Cars[GetEntityModel(v15)] then
            DeleteEntitys(v15)
        end

        local v16

        v16, v15 = FindNextVehicle(v14)

        if v16 then
        else
        end

        EndFindVehicle(v14)
    end)

    function DeleteEntitys(p17)
        if DoesEntityExist(p17) then
            NetworkRequestControlOfEntity(p17)

            while not NetworkHasControlOfEntity(p17) do
                Wait(1)
            end

            DetachEntity(p17, 0, false)
            SetEntityCollision(p17, false, false)
            SetEntityAlpha(p17, 0, true)
            SetEntityAsMissionEntity(p17, true, true)
            SetEntityAsNoLongerNeeded(p17)
            DeleteEntity(p17)
        end
    end
end
if ConfigClient.Blacklist_Weapon.Working then
    CreateThread(function()
        while true do
            repeat
                Wait(1750)
            until not u1

            local v18 = PlayerPedId()
            local v19 = GetSelectedPedWeapon(v18)
            local v20, v21, v22 = pairs(ConfigClient.Blacklist_Weapon.Weapons)

            while true do
                local v23

                v22, v23 = v20(v21, v22)

                if v22 == nil then
                    break
                end
                if v19 == GetHashKey(v23) then
                    ScreenshotBasic('Blacklist Weapon!', v23)
                    SetCurrentPedWeapon(v18, GetHashKey('weapon_unarmed'), true)
                    TriggerServerEvent('bz_ac:server:addBan', 'Blacklist Weapon')
                end
            end
        end
    end)
end
if ConfigClient.CarExplosion then
    CreateThread(function()
        while true do
            Wait(250)

            local v24, v25, v26 = EnumerateVehicles()

            while true do
                v26 = v24(v25, v26)

                if v26 == nil then
                    break
                end
                if GetEntityHealth(v26) == 0 then
                    SetEntityAsMissionEntity(v26, false, false)
                    DeleteEntity(v26)
                end
            end
        end
    end)

    local u28 = {
        __gc = function(p27)
            if p27.destructor and p27.handle then
                p27.destructor(p27.handle)
            end

            p27.destructor = nil
            p27.handle = nil
        end,
    }

    local function u36(p29, p30, p31)
        return coroutine.wrap(function()
            local v32, v33 = p29()

            if v33 and v33 ~= 0 then
                local v34 = {
                    handle = v32,
                    destructor = p31,
                }

                setmetatable(v34, u28)

                repeat
                    coroutine.yield(v33)

                    local v35

                    v35, v33 = p30(v32)
                until not v35

                v34.handle = nil
                v34.destructor = nil

                p31(v32)
            else
                p31(v32)
            end
        end)
    end

    function EnumerateVehicles()
        return u36(FindFirstVehicle, FindNextVehicle, EndFindVehicle)
    end
end
if ConfigClient.AntiGodmode then
    CreateThread(function()
        while true do
            repeat
                Wait(0)
            until not u1

            if GetPlayerInvincible(PlayerId()) or GetPlayerInvincible_2(PlayerId()) then
                TriggerServerEvent('bz_ac:server:addBan', 'God Mode!')
            end

            SetEntityInvincible(PlayerPedId(), false)
            SetEntityProofs(PlayerPedId(), false, true, true, false, false, false, false, false)
        end
    end)
end
if ConfigClient.AntiSemiGodmode then
    AddEventHandler('entityDamaged', function(p37, _, _, _)
        local v38 = PlayerPedId()

        if v38 == p37 then
            if u1 then
                return
            end

            Wait(125)

            if GetEntityHealth(v38) == GetEntityMaxHealth(v38) then
                TriggerServerEvent('bz_ac:server:addBan', 'Semi God Mode!')
            end
        end
    end)
end
if ConfigClient.AntiParticle then
    CreateThread(function()
        while true do
            Wait(0)

            local v39 = GetEntityCoords(PlayerPedId())
            local v40, v41, v42 = table.unpack(v39)

            RemoveParticleFxInRange(v40, v41, v42, 1000)
        end
    end)
end
if ConfigClient.WeaponDamageList.Working then
    CreateThread(function()
        while true do
            repeat
                Wait(1000)
            until not u1

            local v43 = PlayerPedId()
            local v44, v45, v46 = pairs(ConfigClient.WeaponDamageList.Weapons)

            while true do
                local v47

                v46, v47 = v44(v45, v46)

                if v46 == nil then
                    break
                end
                if GetSelectedPedWeapon(v43) == GetHashKey(v47) and GetWeaponDamage(GetHashKey(v47)) > ConfigClient.WeaponDamageList.WeaponMaxDamage then
                    ScreenshotBasic('Weapon Damage Modifier!', v47)
                    Wait(1000)
                    TriggerServerEvent('bz_ac:server:addBan', 'Weapon Damage Modifier!')
                end
            end
        end
    end)
end
if ConfigClient.Blacklist_Keys.Working then
    CreateThread(function()
        while true do
            repeat
                Wait(0)
            until not u1

            GetPlayerServerId(PlayerId())

            local v48, v49, v50 = pairs(ConfigClient.Blacklist_Keys.BKey)

            while true do
                local v51

                v50, v51 = v48(v49, v50)

                if v50 == nil then
                    break
                end
                if IsControlJustPressed(0, v51.number) then
                    if v51.screenshotLog then
                        ScreenshotBasic('Pressed Blacklist Key!', v51.key)
                    end

                    Wait(1000)

                    if v51.kick then
                        TriggerServerEvent('bz_ac:server:playerKick', 'Pressed Blacklist Key!')
                    end
                end
            end
        end
    end)
end
if ConfigClient.Freecam.Working then
    CreateThread(function()
        local _Freecam = ConfigClient.Freecam

        while true do
            repeat
                Wait(1000)
            until not u1

            local v53 = PlayerPedId()
            local v54 = GetPlayerServerId(PlayerId())
            local v55, v56, v57 = pairs(ConfigClient.Freecam.FC)

            while true do
                local v58

                v57, v58 = v55(v56, v57)

                if v57 == nil then
                    break
                end

                local v59 = GetEntityCoords(v53) - GetFinalRenderedCamCoord()

                if (v59.x > v58.xX or (v59.y > v58.xY or (v59.z > v58.xZ or (v59.x < v58.zX or (v59.y < v58.zY or v59.z < v58.zZ))))) and not sendWebhook then
                    sendWebhook = true

                    TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v54, 'Anti Freecam!', 'Freecam', ConfigWebhook.AC_WEBHOOKLOG)

                    if _Freecam.Kick then
                        TriggerServerEvent('bz_ac:server:playerKick', 'Anti Freecam!')
                    end

                    Wait(30000)

                    sendWebhook = false
                end
            end
        end
    end)
end
if ConfigClient.AntiSuperJump then
    CreateThread(function()
        repeat
            Wait(500)
        until not u1 and IsPedJumping(PlayerPedId())

        TriggerServerEvent('bz_ac:superjump')
    end)
end
if ConfigClient.AntiNoclipV1.Working then
    local u60 = 0
    local u61 = false

    CreateThread(function()
        Wait(45000)

        while true do
            repeat
                Wait(ConfigClient.AntiNoclipV1.Configuration.limit * 5000)
            until not u1

            u60 = 0
        end
    end)
    CreateThread(function()
        Wait(45000)

        while true do
            repeat
                Wait(250)
            until not u1

            local v62 = PlayerPedId()

            if not IsPedInAnyVehicle(v62, false) then
                local v63 = GetEntityCoords(v62)

                Wait(3000)

                local v64 = PlayerPedId()
                local v65 = GetEntityCoords(v64)

                if #(vector3(v63) - vector3(v65)) > 200 then
                    u60 = (u60 or 0) + 1

                    if u60 > ConfigClient.AntiNoclipV1.Configuration.limit then
                        u61 = true
                    end
                    if u61 and (not IsPedInParachuteFreeFall(v62) and (not IsEntityDead(v62) and (math.floor(GetEntityHeading(v62)) ~= 0 and v62 == v64))) then
                        if ConfigClient.AntiNoclipV1.Configuration.log then
                            ScreenshotBasic('Anti Noclip V1!', 'pedGravity')
                        end
                        if ConfigClient.AntiNoclipV1.Configuration.ban then
                            return TriggerServerEvent('bz_ac:server:addBan', 'Anti Noclip V1!')
                        end
                        if ConfigClient.AntiNoclipV1.Configuration.kick then
                            TriggerServerEvent('bz_ac:server:playerKick', 'Anti Noclip V1!')
                        end
                    end
                end
            end
        end
    end)
end
if ConfigClient.AntiNoclipV2 then
    CreateThread(function()
        while true do
            Wait(5000)

            if u1 then
                break
            end
            if not IsPedInAnyVehicle(PlayerPedId(), false) and (GetEntityHeightAboveGround(PlayerPedId()) > 4 and not IsPedFalling(PlayerPedId())) then
                TriggerServerEvent('bz_ac:server:addBan', 'Anti Noclip V2!')
            end
        end
    end)
end
if ConfigClient.MENUDETECTION.Working then
    CreateThread(function()
        while ConfigClient.MENUDETECTION.Menus.Eulen do
            Wait(0)

            if not u1 and (IsControlPressed(0, 19) and IsControlPressed(0, 169)) then
                TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', pid, 'Eulen Menu Detected!', 'eulen', ConfigWebhook.AC_WEBHOOKLOG)
                TriggerServerEvent('bz_ac:server:addBan', 'Eulen Menu')

                break
            end
        end
    end)
    CreateThread(function()
        model1 = nil
        model2 = nil
        MENU = ConfigClient.MENUDETECTION.Menus

        while true do
            repeat
                Wait(1000)
            until not u1

            local v66 = GetPlayerServerId(PlayerId())

            if MENU.Menyoo and IsPlayerCamControlDisabled() ~= false then
                TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v66, 'Menyoo Menu Detected!', 'menyoo', ConfigWebhook.AC_WEBHOOKLOG)
                TriggerServerEvent('bz_ac:server:addBan', 'Menyoo Menu')
            end
            if MENU.CheatEngine then
                local v67 = PlayerPedId()
                local v68 = GetVehiclePedIsUsing(v67)
                local v69 = GetEntityModel(v68)

                if IsPedSittingInAnyVehicle(v67) and (v68 == model1 and (v69 ~= model2 and (model2 ~= nil and model2 ~= 0))) then
                    TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v66, 'Cheat Engine Detected!', 'cheatengine_x64', ConfigWebhook.AC_WEBHOOKLOG)
                    DeleteVehicle(v68)
                    TriggerServerEvent('bz_ac:server:addBan', 'Cheat Engine')

                    return
                end

                model1 = v68
                model2 = v69
            end
        end
    end)
end
if ConfigClient.AntiArmorHealth then
    CreateThread(function()
        while true do
            repeat
                Wait(2000)
            until not u1

            local v70 = GetPlayerServerId(PlayerId())
            local v71 = PlayerPedId()
            local v72 = GetPedArmour(v71)
            local v73 = GetEntityHealth(v71)

            if v72 > 101 then
                TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v70, 'Anti Give Armor!', 'antiarmor', ConfigWebhook.AC_WEBHOOKLOG)
            end
            if v73 > 201 then
                TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v70, 'Anti Give Health!', 'antihealth', ConfigWebhook.AC_WEBHOOKLOG)
            end
        end
    end)
end
if ConfigClient.AntiCommandInject then
    CreateThread(function()
        Wait(15000)

        commands = #GetRegisteredCommands()

        while true do
            repeat
                Wait(1500)
            until not u1

            local v74 = GetPlayerServerId(PlayerId())

            newcommands = #GetRegisteredCommands()

            if commands ~= nil and newcommands ~= commands then
                TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v74, 'Anti Register Command Injection!', 'injection', ConfigWebhook.AC_WEBHOOKLOG)
                TriggerServerEvent('bz_ac:server:addBan', 'Anti Command Injection')
            end
        end
    end)
end
if ConfigClient.AntiSpectate then
    CreateThread(function()
        while true do
            repeat
                Wait(2000)
            until not u1

            local v75 = GetPlayerServerId(PlayerId())

            if NetworkIsInSpectatorMode() then
                TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v75, 'Anti Spectate!', 'injection', ConfigWebhook.AC_WEBHOOKLOG)
                TriggerServerEvent('bz_ac:server:addBan', 'Anti Spectate')
            end
        end
    end)
end
if ConfigClient.AntiVDM then
    CreateThread(function()
        while true do
            Wait(250)
            N_0x4757f00bc6323cfe(-1553120962, 0)

            veh = GetGamePool('CVehicle')

            local v76, v77, v78 = pairs(veh)

            while true do
                local v79

                v78, v79 = v76(v77, v78)

                if v78 == nil then
                    break
                end

                SetEntityNoCollisionEntity(v79, PlayerPedId(), true)
            end
        end
    end)
end
if ConfigClient.ANTISPEEDHACK then
    CreateThread(function()
        while true do
            repeat
                Wait(1000)
            until not u1

            local v80 = PlayerPedId()
            local v81 = GetPlayerServerId(PlayerId())

            if not IsPedInAnyVehicle(v80, true) and (GetEntitySpeed(v80) > 10 and not (IsPedFalling(v80) or (IsPedInParachuteFreeFall(v80) or (IsPedJumpingOutOfVehicle(v80) or IsPedRagdoll(v80))))) then
                TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v81, 'Anti Speed Hack!', 'speedhack', ConfigWebhook.AC_WEBHOOKLOG)
                TriggerServerEvent('bz_ac:server:addBan', 'Anti Speed Hack')
            end
        end
    end)
end
if ConfigClient.AntiStopper.Working then
    AddEventHandler('onResourceStop', function(p82)
        if not u1 then
            WLScripts = ConfigClient.AntiStopper.WhitelistScripts

            if WLScripts[p82] then
                return
            end

            local v83 = GetPlayerServerId(PlayerId())

            if p82 ~= GetCurrentResourceName() then
                TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v83, 'Stopped Resource!', p82, ConfigWebhook.AC_WEBHOOKLOG)
                Wait(500)
                TriggerServerEvent('bz_ac:server:addBan', 'Stopped Resource')
                Wait(500)
                CancelEvent()
            else
                TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v83, 'Stopped Anticheat!', 'Anticheat', ConfigWebhook.AC_WEBHOOKLOG)
                Wait(500)
                TriggerServerEvent('bz_ac:server:addBan', 'Stopped Anticheat')
                Wait(500)
                CancelEvent()
            end
        end
    end)
    AddEventHandler('onClientResourceStop', function(p84)
        if not u1 then
            WLScripts = ConfigClient.AntiStopper.WhitelistScripts

            if WLScripts[p84] then
                return
            end

            local v85 = GetPlayerServerId(PlayerId())

            if p84 ~= GetCurrentResourceName() then
                TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v85, 'Stopped Resource!', p84, ConfigWebhook.AC_WEBHOOKLOG)
                Wait(500)
                TriggerServerEvent('bz_ac:server:addBan', 'Stopped Resource')
                Wait(500)
                CancelEvent()
            else
                TriggerServerEvent('bz_ac:server:notImageWebhook', 'BZ AC', v85, 'Stopped Anticheat!', 'Anticheat', ConfigWebhook.AC_WEBHOOKLOG)
                Wait(500)
                TriggerServerEvent('bz_ac:server:addBan', 'Stopped Anticheat')
                Wait(500)
                CancelEvent()
            end
        end
    end)
end
if ConfigClient.AntiVisibility.Working then
    local u86 = 0
    local u87 = false

    CreateThread(function()
        Wait(45000)

        while true do
            repeat
                Wait(ConfigClient.AntiVisibility.Configuration.limit * 5000)
            until not u1

            u86 = 0
        end
    end)
    CreateThread(function()
        Wait(45000)

        while true do
            repeat
                Wait(3000)
            until not u1

            local v88 = PlayerPedId()

            if not IsEntityVisible(v88) then
                u86 = (u86 or 0) + 1

                if u86 > ConfigClient.AntiVisibility.Configuration.limit then
                    u87 = true
                end
                if u87 then
                    if ConfigClient.AntiVisibility.Configuration.log then
                        ScreenshotBasic('Anti Visibility!', 'pedVisibility')
                    end
                    if ConfigClient.AntiVisibility.Configuration.ban then
                        return TriggerServerEvent('bz_ac:server:addBan', 'Anti Visibility!')
                    end
                    if ConfigClient.AntiVisibility.Configuration.kick then
                        TriggerServerEvent('bz_ac:server:playerKick', 'Anti Visibility!')
                    end
                end
            end
        end
    end)
end

CreateThread(function()
    TriggerEvent('chat:addSuggestion', '/unac', 'Banned Players BAN NUMBER', {
        {
            name = 'banid',
            help = 'BANID',
        },
    })
    TriggerEvent('chat:addSuggestion', '/playerscreenshot', 'Player Screenshot', {
        {
            name = 'id',
            help = 'PLAYER ID',
        },
    })
end)

if ConfigClient.AntiStaminaEulen then
    local u89 = 0

    CreateThread(function()
        while true do
            Wait(10000)

            u89 = 0
        end
    end)
    CreateThread(function()
        while true do
            Wait(2000)

            if u1 then
                break
            end

            local v90 = PlayerId()
            local v91 = PlayerPedId()
            local v92 = math.ceil(GetPlayerStamina(v90))
            local v93 = math.ceil(GetPlayerSprintStaminaRemaining(v90))

            if IsPedSprinting(v91) then
                decStamina = math.abs(v92 - v93)

                if decStamina == 99 then
                    u89 = (u89 or 0) + 1
                end
                if u89 >= 2 then
                    TriggerServerEvent('bz_ac:server:addBan', 'Anti Eulen (Stm)!')
                end
            end
        end
    end)
end
if ConfigClient.AntiStaminaStandard then
    CreateThread(function()
        while true do
            Wait(2000)

            if u1 then
                break
            end
            if GetEntitySpeed(PlayerPedId()) > 7 and not (IsPedInAnyVehicle(PlayerPedId(), true) or (IsPedFalling(PlayerPedId()) or (IsPedInParachuteFreeFall(PlayerPedId()) or (IsPedJumpingOutOfVehicle(PlayerPedId()) or IsPedRagdoll(PlayerPedId()))))) then
                local v94 = GetPlayerSprintStaminaRemaining(PlayerId())

                if tonumber(v94) == tonumber(0) then
                    TriggerServerEvent('bz_ac:server:addBan', 'Anti Infinite Stamina!')
                end
            end
        end
    end)
end

local u95 = 0

CreateThread(function()
    while true do
        Wait(60000)

        u95 = 0
    end
end)

if ConfigClient.AntiSoftAim.Working then
    CreateThread(function()
        while true do
            Wait(0)

            if u1 then
                break
            end

            local v96 = PlayerId()
            local v97 = PlayerPedId()

            if not IsPlayerFreeAiming(v96) and (IsPedShooting(v97) and IsControlPressed(0, 25)) then
                local v98 = getEntity(v96)

                if GetEntityType(v98) == 1 then
                    u95 = (u95 or 0) + 1

                    if u95 >= ConfigClient.AntiSoftAim.Configuration.limit then
                        if ConfigClient.AntiSoftAim.Configuration.ban then
                            return TriggerServerEvent('bz_ac:server:addBan', 'Anti SoftAim!')
                        end
                        if ConfigClient.AntiSoftAim.Configuration.kick then
                            TriggerServerEvent('bz_ac:server:playerKick', 'Anti SoftAim!')
                        end
                    end
                end
            end
        end
    end)

    function getEntity(p99)
        local _, v100 = GetEntityPlayerIsFreeAimingAt(p99)

        return v100
    end
end
if ConfigClient.AntiBigHead then
    CreateThread(function()
        while true do
            local _mp_m_freemode_01, v102 = GetModelDimensions('mp_m_freemode_01')

            if _mp_m_freemode_01.y < -0.29 or v102.z > 0.98 then
                if u1 then
                    return
                end

                TriggerServerEvent('bz_ac:server:addBan', 'Anti Big Head!')
            end

            Wait(4000)
        end
    end)
end
if ConfigClient.AntiNightVision then
    CreateThread(function()
        while true do
            Wait(5000)

            if u1 then
                break
            end
            if GetUsingnightvision(true) and not IsPedInAnyHeli(PlayerPedId()) then
                TriggerServerEvent('bz_ac:server:addBan', 'Night Vision!')
            end
        end
    end)
end
if ConfigClient.AntiThermalVision then
    CreateThread(function()
        while true do
            Wait(5000)

            if u1 then
                break
            end
            if GetUsingseethrough(true) and not IsPedInAnyHeli(PlayerPedId()) then
                TriggerServerEvent('bz_ac:server:addBan', 'Thermal Vision!')
            end
        end
    end)
end
if ConfigClient.ChatBannedWords.Working then
    AddEventHandler('chat:addMessage', function(p103)
        local v104, v105, v106 = pairs(ConfigClient.ChatBannedWords.Words)

        while true do
            local v107

            v106, v107 = v104(v105, v106)

            if v106 == nil then
                break
            end
            if string.find(p103.args[2], v107) then
                if u1 then
                    return
                end
                if ConfigClient.ChatBannedWords.Log then
                    ScreenshotBasic('Blacklist Chat Word!', v107)
                end
                if ConfigClient.ChatBannedWords.Ban then
                    return TriggerServerEvent('bz_ac:server:addBan', 'Blacklist Chat Word!')
                end
                if ConfigClient.ChatBannedWords.Kick then
                    TriggerServerEvent('bz_ac:server:playerKick', 'Blacklist Chat Word!')
                end
            end
        end
    end)
end
if ConfigClient.HeadShotDamage then
    CreateThread(function()
        while true do
            Wait(0)
            SetPedSuffersCriticalHits(PlayerPedId(), false)
        end
    end)
end
if ConfigClient.AntiWeaponDamage then
    local u108 = {
        GetHashKey('COMPONENT_COMBATPISTOL_CLIP_01'),
        GetHashKey('COMPONENT_COMBATPISTOL_CLIP_02'),
        GetHashKey('COMPONENT_APPISTOL_CLIP_01'),
        GetHashKey('COMPONENT_APPISTOL_CLIP_02'),
        GetHashKey('COMPONENT_MICROSMG_CLIP_01'),
        GetHashKey('COMPONENT_MICROSMG_CLIP_02'),
        GetHashKey('COMPONENT_SMG_CLIP_01'),
        GetHashKey('COMPONENT_SMG_CLIP_02'),
        GetHashKey('COMPONENT_ASSAULTRIFLE_CLIP_01'),
        GetHashKey('COMPONENT_ASSAULTRIFLE_CLIP_02'),
        GetHashKey('COMPONENT_CARBINERIFLE_CLIP_01'),
        GetHashKey('COMPONENT_CARBINERIFLE_CLIP_02'),
        GetHashKey('COMPONENT_ADVANCEDRIFLE_CLIP_01'),
        GetHashKey('COMPONENT_ADVANCEDRIFLE_CLIP_02'),
        GetHashKey('COMPONENT_MG_CLIP_01'),
        GetHashKey('COMPONENT_MG_CLIP_02'),
        GetHashKey('COMPONENT_COMBATMG_CLIP_01'),
        GetHashKey('COMPONENT_COMBATMG_CLIP_02'),
        GetHashKey('COMPONENT_PUMPSHOTGUN_CLIP_01'),
        GetHashKey('COMPONENT_SAWNOFFSHOTGUN_CLIP_01'),
        GetHashKey('COMPONENT_ASSAULTSHOTGUN_CLIP_01'),
        GetHashKey('COMPONENT_ASSAULTSHOTGUN_CLIP_02'),
        GetHashKey('COMPONENT_PISTOL50_CLIP_01'),
        GetHashKey('COMPONENT_PISTOL50_CLIP_02'),
        GetHashKey('COMPONENT_ASSAULTSMG_CLIP_01'),
        GetHashKey('COMPONENT_ASSAULTSMG_CLIP_02'),
        GetHashKey('COMPONENT_AT_RAILCOVER_01'),
        GetHashKey('COMPONENT_AT_AR_AFGRIP'),
        GetHashKey('COMPONENT_AT_PI_FLSH'),
        GetHashKey('COMPONENT_AT_AR_FLSH'),
        GetHashKey('COMPONENT_AT_SCOPE_MACRO'),
        GetHashKey('COMPONENT_AT_SCOPE_SMALL'),
        GetHashKey('COMPONENT_AT_SCOPE_MEDIUM'),
        GetHashKey('COMPONENT_AT_SCOPE_LARGE'),
        GetHashKey('COMPONENT_AT_SCOPE_MAX'),
        GetHashKey('COMPONENT_AT_PI_SUPP'),
    }

    CreateThread(function()
        while true do
            Wait(10000)

            if u1 then
                break
            end

            for v109 = 1, #u108 do
                local v110 = GetWeaponComponentDamageModifier(u108[v109])
                local v111 = GetWeaponComponentAccuracyModifier(u108[v109])

                if v110 > 1.1 or 1.2 < v111 then
                    TriggerServerEvent('bz_ac:server:addBan', 'Anti Weapon Damage (Mods) DMG1: ' .. v110 .. ' DMG2: ' .. v111)
                end
            end
        end
    end)
end

AddEventHandler('gameEventTriggered', function(p112, p113)
    while IsPlayerSwitchInProgress() do
        Wait(7500)
    end

    if ConfigClient.AntiSuicide and p112 == 'CEventNetworkEntityDamage' then
        if u1 then
            return
        end
        if p113[1] == PlayerPedId() and (p113[2] == -1 and (#p113 == 14 and (p113[3] == 0 and (p113[4] == 0 and (p113[5] == 0 and (p113[6] == 1 and (p113[7] == GetHashKey('WEAPON_FALL') and (p113[8] == 0 and (p113[9] == 0 and (p113[10] == 0 and (p113[11] == 0 and (p113[12] == 0 and p113[13] == 0)))))))))))) then
            TriggerServerEvent('bz_ac:server:addBan', 'Anti Suicide!')
        end
    end
    if ConfigClient.AntiPickupCollect and p112 == 'CEventNetworkPlayerCollectedPickup' then
        if u1 then
            return
        end

        TriggerServerEvent('bz_ac:server:addBan', 'Anti Pickup Collect!')
    end
end)
RegisterNetEvent('bz_ac:client:playerScreenshot', function()
    local u114 = GetPlayerServerId(PlayerId())

    exports['screenshot-basic']:requestScreenshotUpload(ConfigWebhook.SendACPhoto, 'files[]', function(p115)
        local _proxy_url2 = json.decode(p115).attachments[1].proxy_url

        TriggerServerEvent('bz_ac:server:imageWebhook', 'BZ AC', u114, 'Player Screenshot', 'screenshot', _proxy_url2, ConfigWebhook.PLAYER_SCREENSHOT)
    end)
end)

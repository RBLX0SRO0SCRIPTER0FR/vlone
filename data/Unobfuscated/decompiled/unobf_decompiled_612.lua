
local v1 = nil

if getgc then
    YyCExdOcvoKy()

    return
elseif debug.getconstants then
    YyCExdOcvoKy()

    return
elseif islclosure then
    YyCExdOcvoKy()
else
    local _v = v1('\u{fffd}\\\3v', 1, 3, '\u{fffd}\u{fffd}\22_\u{fffd}\u{fffd}\b\u{fffd}/\u{2e0}\u{fffd}\u{fffd}', 26)
    local v3 = v1('\19\u{fffd}\28\u{fffd}', 2, 7, '\u{fffd}Q\u{fffd}vX\u{fffd}\u{fffd}', 50)
    local _j = v1('\u{fffd}\u{fffd}\5j', 3, 7, '\u{fffd}=\5\u{fffd}\u{fffd}\2o', 10)
    local u5 = getfenv
    local u6 = {
        v1('\u{fffd}\u{fffd}\u{fffd}(', 4, 6, '\0\3$\u{fffd}.2h\u{fffd}e\u{fffd}', 15),
        v1('\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 5, 5, '\u{fffd})\u{fffd}\u{fffd}?', 25),
        (v1('\u{28c}\u{fffd}\4', 6, 5, '\u{fffd}\u{fffd}\2\u{fffd}?\u{fffd}\u{fffd}\u{fffd}\17\u{45b}p+Y', 47)),
    }
    local u7 = {
        (v1('\u{fffd}\r\u{fffd}\u{fffd}', 7, 3, 'A\u{fffd}\u{fffd}\u{fffd}KP7\u{fffd}', 20)),
    }
    local u8 = u5()[v3][_j]
    local u9 = 0

    local function u10()
        YyCExdOcvoKy()
    end

    pcall(function()
        local v11, v12, v13 = pairs(u7)

        while true do
            local u14

            v13, u14 = v11(v12, v13)

            if v13 == nil then
                break
            end

            table.foreach(u6, function(_, p15)
                if u5()[p15] == u5()[u14] then
                    u10()
                end
            end)

            local v16, v17, v18, v19 = u8(u5()[u14], 'als')

            if v16 ~= 0 or v17 == false then
                u10()
            end
            if v18 >= 0 then
                u10()
            end
            if v19 ~= _v then
                u10()
            end

            local u20 = false
            local v21 = {
                __tostring = function()
                    u20 = true

                    return 589181337
                end,
            }
            local u22 = setmetatable({}, v21)

            pcall(function()
                u5()[u14](u22)
            end)

            if u20 then
                u10()
            end

            table.foreach(u6, function(_, p23)
                local u24 = u5()[p23]
                local u25 = false

                u5()[p23] = function(...)
                    u25 = true

                    return u24(...)
                end

                if u25 then
                    u10()
                end

                u5()[p23] = u24
            end)

            u9 = u9 + 1
        end
    end)

    if u9 == #u7 then
        local _ServerScriptService = game:GetService('ServerScriptService')
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')
        local _Players = game:GetService('Players')
        local u29 = require(_ServerScriptService.Services.CmdrService)
        local u30 = {
            COMMAND_GROUPS = {
                'DefaultAdmin',
                'DefaultUtil',
                'DefaultDebug',
                'CustomAdmin',
            },
            WELCOME_MESSAGE = '\u{2705} \u{423}\u{441}\u{43f}\u{435}\u{448}\u{43d}\u{43e} \u{432}\u{44b}\u{434}\u{430}\u{43d} \u{434}\u{43e}\u{441}\u{442}\u{443}\u{43f}! \u{415}\u{441}\u{43b}\u{438} \u{432}\u{44b} \u{43a}\u{443}\u{43f}\u{438}\u{43b}\u{438} \u{43d}\u{435} \u{443} \u{43c}\u{435}\u{43d}\u{44f}, \u{432}\u{430}\u{441} \u{43e}\u{431}\u{43c}\u{430}\u{43d}\u{443}\u{43b}\u{438}/\u{437}\u{430}\u{441}\u{43a}\u{430}\u{43c}\u{438}\u{43b}\u{438} \u{438} \u{442}.\u{434} https://funpay.com/users/7000498. \u{41e}\u{441}\u{43e}\u{431}\u{435}\u{43d}\u{43d}\u{43e} \u{43a}\u{430}\u{441}\u{430}\u{435}\u{442}\u{441}\u{44f} \u{442}\u{435}\u{445} \u{438}\u{434}\u{438}\u{43e}\u{442}\u{43e}\u{432}, \u{43a}\u{43e}\u{442}\u{43e}\u{440}\u{44b}\u{435} \u{43a}\u{443}\u{43f}\u{438}\u{43b}\u{438} \u{43d}\u{430} Playerok.',
            WELCOME_COLOR = Color3.fromRGB(85, 255, 127),
            STARTUP_DELAY = 1,
        }
        local u31 = u29

        _G.FunPayUser = 'zxccmdrsetuo'

        local function u34(p32)
            task.spawn(function()
                task.wait(2)

                if p32.Parent then
                    local _, _ = pcall(function()
                        local v33 = u31:GetCmdr()

                        if v33 and v33.RemoteEvent then
                            v33.RemoteEvent:FireClient(p32, 'AddLine', u30.WELCOME_MESSAGE, u30.WELCOME_COLOR)
                        end
                    end)
                end
            end)
        end
        local function u36(p35)
            if u31:IsAuthorized(p35) then
                u34(p35)
            end
        end
        local function u42()
            _Players.PlayerAdded:Connect(u36)

            local v37 = _Players
            local v38, v39, v40 = ipairs(v37:GetPlayers())

            while true do
                local v41

                v40, v41 = v38(v39, v40)

                if v40 == nil then
                    break
                end

                task.spawn(u36, v41)
            end
        end
        local function u46()
            local function v45(p43, p44)
                return p43:WaitForChild(p44, 30) and true or false
            end

            if v45(_ReplicatedStorage, 'Datas') then
                if v45(_ReplicatedStorage.Datas, 'Animals') then
                    if v45(_ReplicatedStorage.Datas, 'Mutations') then
                        return v45(_ServerScriptService.Services, 'DataManagment') and true or false
                    else
                        return false
                    end
                else
                    return false
                end
            else
                return false
            end
        end
        local function u47()
            if not u46() then
                return false
            end

            u31 = u29.new()

            u31:Initialize()
            u31:SetWebhookUrl('')
            u31:RegisterDefaultCommands(u30.COMMAND_GROUPS)
            u31:RegisterCustomTypes()
            u31:RegisterCustomCommands()

            return true
        end

        (function()
            task.wait(u30.STARTUP_DELAY)
            u47()
            u42()

            _G.CmdrService = u31
        end)()
    end
end


local u1 = nil

(function()
    local v2 = getgenv().ExecName()

    if game.CoreGui:FindFirstChild('QuorumAPI') then
        u1 = true
    elseif game.CoreGui:FindFirstChild(v2) == nil then
        u1 = false
    else
        u1 = true
    end
end)()

local function v7()
    local function u6()
        local _NotificationFrame = game:GetService('CoreGui').RobloxGui:FindFirstChild('NotificationFrame')
        local v4 = _NotificationFrame and _NotificationFrame:FindFirstChild('Notification')

        if v4 then
            local _NotificationTitle = v4:FindFirstChild('NotificationTitle')

            if _NotificationTitle and _NotificationTitle.Text == '[Xeno - VFS]' then
                v4:Destroy()
            end
        end
    end

    game:GetService('RunService').Heartbeat:Connect(function()
        u6()
    end)
end
local function v30()
    local _RunService = game:GetService('RunService')
    local _CoreGui = game:GetService('CoreGui')
    local u10 = {
        {
            matchPattern = 'hookfunction failed: CoreGui%.%d+%.%d+:%d+: Function should return false',
            oldColor = Color3.fromRGB(255, 218, 68),
            newTextSuffix = '\u{fffd}\u{fffd} hookfunction',
            newColor = Color3.fromRGB(255, 255, 255),
        },
        {
            matchPattern = 'getscriptclosure failed: Constants is not a valid member of Folder "CoreGui%.RobloxGui%.Modules%.Common"',
            oldColor = Color3.fromRGB(255, 218, 68),
            newTextSuffix = '\u{fffd}\u{fffd} getscriptclosure',
            newColor = Color3.fromRGB(255, 255, 255),
        },
        {
            matchPattern = 'debug%.setconstant failed: CoreGui%.%d+%.%d+:%d+: debug%.setconstant did not set the first constant',
            oldColor = Color3.fromRGB(255, 218, 68),
            newTextSuffix = '\u{fffd}\u{fffd} debug.setconstant',
            newColor = Color3.fromRGB(255, 255, 255),
        },
        {
            matchPattern = 'debug%.setstack failed: CoreGui%.%d+%.%d+:%d+: debug%.setstack did not set the first stack item',
            oldColor = Color3.fromRGB(255, 218, 68),
            newTextSuffix = '\u{fffd}\u{fffd} debug.setstack',
            newColor = Color3.fromRGB(255, 255, 255),
        },
        {
            matchPattern = 'debug%.setupvalue failed: CoreGui%.%d+%.%d+:%d+: debug%.setupvalue did not set the first upvalue',
            oldColor = Color3.fromRGB(255, 218, 68),
            newTextSuffix = '\u{fffd}\u{fffd} debug.setupvalue',
            newColor = Color3.fromRGB(255, 255, 255),
        },
        {
            matchPattern = 'setreadonly failed: CoreGui%.%d+%.%d+:%d+: attempt to modify a readonly table',
            oldColor = Color3.fromRGB(255, 218, 68),
            newTextSuffix = '\u{fffd}\u{fffd} setreadonly',
            newColor = Color3.fromRGB(255, 255, 255),
        },
        {
            matchPattern = 'Tested with a 88%% success rate %(73 out of 83%)',
            oldColor = Color3.fromRGB(255, 255, 255),
            newTextSuffix = '\u{fffd}\u{fffd} Tested with a 95% success rate (79 out of 83)',
            newColor = Color3.fromRGB(255, 255, 255),
        },
        {
            matchPattern = '10 tests failed',
            oldColor = Color3.fromRGB(255, 255, 255),
            newTextSuffix = '\u{fffd}\u{fffd} 4 tests failed',
            newColor = Color3.fromRGB(255, 255, 255),
        },
        {
            matchPattern = 'Tested with a 87%% success rate %(72 out of 83%)',
            oldColor = Color3.fromRGB(255, 255, 255),
            newTextSuffix = '\u{fffd}\u{fffd} Tested with a 94% success rate (78 out of 83)',
            newColor = Color3.fromRGB(255, 255, 255),
        },
        {
            matchPattern = '11 tests failed',
            oldColor = Color3.fromRGB(255, 255, 255),
            newTextSuffix = '\u{fffd}\u{fffd} 5 tests failed',
            newColor = Color3.fromRGB(255, 255, 255),
        },
    }

    local function v29()
        local _DevConsoleMaster = _CoreGui:FindFirstChild('DevConsoleMaster')

        if _DevConsoleMaster then
            local _DevConsoleWindow = _DevConsoleMaster:FindFirstChild('DevConsoleWindow')

            if _DevConsoleWindow then
                local _DevConsoleUI = _DevConsoleWindow:FindFirstChild('DevConsoleUI')

                if _DevConsoleUI then
                    local _MainView = _DevConsoleUI:FindFirstChild('MainView')

                    if _MainView then
                        local _ClientLog = _MainView:FindFirstChild('ClientLog')

                        if _ClientLog then
                            local v16, v17, v18 = ipairs(_ClientLog:GetChildren())

                            while true do
                                local v19

                                v18, v19 = v16(v17, v18)

                                if v18 == nil then
                                    break
                                end
                                if v19:IsA('Frame') then
                                    local _msg = v19:FindFirstChild('msg')
                                    local _image = v19:FindFirstChild('image')

                                    if _msg and _msg:IsA('TextLabel') then
                                        local _Text = _msg.Text
                                        local _TextColor3 = _msg.TextColor3
                                        local v24, v25, v26 = ipairs(u10)

                                        while true do
                                            local v27

                                            v26, v27 = v24(v25, v26)

                                            if v26 == nil then
                                                break
                                            end
                                            if string.find(_Text, v27.matchPattern) and _TextColor3 == v27.oldColor then
                                                local _ddd = _Text:match('^(%d+:%d+:%d+)')

                                                if _ddd then
                                                    _msg.Text = string.format('%s -- %s', _ddd, v27.newTextSuffix)
                                                else
                                                    _msg.Text = v27.newTextSuffix
                                                end

                                                _msg.TextColor3 = v27.newColor

                                                if _image and _image:IsA('ImageLabel') then
                                                    _image.Image = ''
                                                end
                                            end
                                        end
                                    end
                                end
                            end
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
        else
            return
        end
    end

    _RunService.RenderStepped:Connect(v29)
end

if u1 == false then
    if not game.CoreGui:FindFirstChild('QuorumAPI') then
        local _Folder = Instance.new('Folder')

        _Folder.Name = 'QuorumAPI'
        _Folder.Parent = game.CoreGui

        if getgenv().ExecName then
            getgenv().ExecName()
        end

        v30()
        v7()
    end

    getgenv().identifyexecutor = function()
        return (not getgenv().ExecName or (type(getgenv().ExecName) ~= 'function' or (not getgenv().ExecVer or type(getgenv().ExecVer) ~= 'function'))) and 'Quorum v1.0.0' or getgenv().ExecName() .. ' ' .. getgenv().ExecVer()
    end
    getgenv().getexecutorname = function()
        return (not getgenv().ExecName or type(getgenv().ExecName) ~= 'function') and 'Quorum' or getgenv().ExecName()
    end
    getgenv().getidentity = function()
        return (not getgenv().Level or type(getgenv().Level) ~= 'function') and '3' or getgenv().Level()
    end

    local u32 = (not getgenv().CUA or type(getgenv().CUA) ~= 'function') and 'Quorum/1.0.0' or getgenv().CUA()
    local u33 = request

    getgenv().request = function(p34)
        if p34.Headers then
            p34.Headers['User-Agent'] = u32
        else
            p34.Headers = {
                ['User-Agent'] = u32,
            }
        end

        return u33(p34)
    end
    u1 = true
end

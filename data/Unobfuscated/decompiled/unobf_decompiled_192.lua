
if not cloneref then
    return '[Visual] -> Security issue!'
end

local _ = cloneref(game:GetService('Players')).LocalPlayer

cloneref(game:GetService('HttpService'))

local u1 = cloneref(game:GetService('UserInputService'))
local u2 = cloneref(game:GetService('StarterGui'))
local _Notify = loadstring(game:HttpGet('https://raw.githubusercontent.com/VisualBETA/Visual-BETA/refs/heads/main/Notify-UI'))().Notify

local function u7(p4, p5, p6)
    _Notify({
        Title = p4,
        Description = p5,
        Duration = p6,
    })
end

local v8 = {
    3840352284,
    5696406278,
    3956818381,
    18668065416,
    99999183305180,
    92517437168342,
}
local u9 = {
    [v8[1]] = {
        Name = 'Volleyball 4.2',
        ScriptPath = '/Loader/refs/heads/main/Assets/Volleyball.lua',
    },
    [v8[2]] = {
        Name = 'Volleyball 4.2',
        ScriptPath = '/Loader/refs/heads/main/Assets/Volleyball.lua',
    },
    [v8[3]] = {
        Name = '\u{fffd}\u{fffd}Ninja Legends',
        ScriptPath = '/Loader/refs/heads/main/Assets/NinjaLegends.lua',
    },
    [v8[4]] = {
        Name = 'Blue Lock: Rivals',
        ScriptPath = '/Loader/refs/heads/main/Assets/BlueLockRivals.lua',
    },
    [v8[5]] = {
        Name = 'Blue Lock: Rivals',
        ScriptPath = '/Loader/refs/heads/main/Assets/BlueLockRivals.lua',
    },
    [v8[6]] = {
        Name = 'Blue Lock: Rivals',
        ScriptPath = '/Loader/refs/heads/main/Assets/BlueLockRivals.lua',
    },
}
local v10 = {}

v10.__index = v10

local u11 = loadstring or load

function v10.LoadGameScript(_, p12)
    local u13 = u9[p12]

    if u13 then
        if game.PlaceId == p12 then
            if getgenv().SL_Enabled then
                u7('Notification', '\u{fffd}\u{fffd} Loader is already executed!', 3)

                return
            end

            getgenv().SL_Enabled = true

            local v14, v15 = pcall(function()
                u7('Notification', '\u{fffd}\u{fffd} Script for ' .. u13.Name .. ' is being loaded.', 1.95)
                u11(game:HttpGet('https://raw.githubusercontent.com/VisualBETA' .. u13.ScriptPath))()
            end)

            if v14 then
                u7('Notification', '\u{fffd}\u{fffd} Script for ' .. u13.Name .. ' loaded.', 2)
            else
                wait(2)

                getgenv().SL_Enabled = false

                if u1.TouchEnabled then
                    u7('Error', '\u{fffd}\u{fffd} ' .. u13.Name .. ': ' .. tostring(v15), 3)
                else
                    u7('Error', '\u{fffd}\u{fffd} ' .. u13.Name .. ': ' .. tostring(v15), 3)
                    u2:SetCore('DevConsoleVisible', true)

                    local v16 = 'Visual/crashlogs'

                    if not isfolder('Visual') then
                        makefolder('Visual')
                    end
                    if not isfolder(v16) then
                        makefolder(v16)
                    end

                    local v17 = v16 .. '/' .. os.date('%m-%d-%Y-%I-%M-%p') .. '.txt'

                    writefile(v17, 'Error: ' .. tostring(v15))
                    warn(identifyexecutor() .. '/workspace/' .. v17, '@ [Visual] -> An error log was created!')
                end
            end
        end
    else
        u7('Notification', '\u{fffd}\u{fffd} Game configuration not found.', 3)
    end
end

local v18 = setmetatable({}, v10)
local v19, v20, v21 = ipairs(v8)

while true do
    local v22

    v21, v22 = v19(v20, v21)

    if v21 == nil then
        break
    end

    v18:LoadGameScript(v22)
end

local v23, v24, v25 = ipairs(v8)
local v26 = false

while true do
    local v27

    v25, v27 = v23(v24, v25)

    if v25 == nil then
        break
    end
    if game.PlaceId == v27 then
        v26 = true

        break
    end
end

if not v26 then
    u7('Notification', '\u{fffd}\u{fffd} Current game is not supported.', 3)
end

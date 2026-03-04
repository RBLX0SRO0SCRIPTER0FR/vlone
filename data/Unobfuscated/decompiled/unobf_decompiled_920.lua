
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local _Players = game:GetService('Players')

game:GetService('ReplicatedStorage')

local _ = _Players.LocalPlayer

local function u32()
    if not (getreg and (getgc and isfunctionhooked)) then
        return false, 'Missing required functions for bypass (getreg, getgc, isfunctionhooked)'
    end

    local v3, v4, v5 = getreg()
    local u6 = 0
    local v7 = false
    local u8 = 0

    while true do
        local u9

        v5, u9 = v3(v4, v5)

        if v5 == nil then
            break
        end
        if typeof(u9) == 'thread' then
            local v10, v11 = pcall(function()
                return debug.info(u9, 1, 's')
            end)

            if v10 and (v11 and (v11:match('Adonis') or (v11:match('.Core.Anti') or (v11:match('.Plugins.Anti_Cheat') or (v11:match('Anti') or (v11:match('Detection') or (v11:match('Security') or v11:match('Monitor')))))))) then
                pcall(function()
                    coroutine.close(u9)

                    u6 = u6 + 1
                end)

                v7 = true
            end
        end
    end

    if not v7 then
        local v12, v13, v14 = getreg()

        while true do
            local u15

            v14, u15 = v12(v13, v14)

            if v14 == nil then
                break
            end
            if typeof(u15) == 'thread' then
                local v16, v17 = pcall(function()
                    return debug.info(u15, 1, 'n')
                end)

                if v16 and (v17 and (v17:match('check') or (v17:match('detect') or v17:match('anti')))) then
                    pcall(function()
                        coroutine.close(u15)

                        u6 = u6 + 1
                    end)

                    v7 = true
                end
            end
        end
    end

    local v18, v19, v20 = getgc(true)

    while true do
        local v21

        v20, v21 = v18(v19, v20)

        if v20 == nil then
            break
        end
        if typeof(v21) == 'table' then
            local v22

            if typeof(rawget(v21, 'Detected')) ~= 'function' then
                v22 = false
            else
                v22 = rawget(v21, 'RLocked')
            end
            if v22 then
                local v23 = v21
                local v24 = nil
                local v25 = nil

                while true do
                    local u26

                    v25, u26 = v21(v24, v25)

                    if v25 == nil or (typeof(u26) ~= 'function' or isfunctionhooked(u26)) then
                        break
                    end

                    pcall(function()
                        hookfunction(u26, function(_, _, _)
                            coroutine.yield(coroutine.running())

                            return task.wait(9000000000)
                        end)

                        u8 = u8 + 1
                    end)
                end

                v21 = v23
            end
            if type(rawget(v21, 'Check')) == 'function' or type(rawget(v21, 'Scan')) == 'function' then
                local v27, v28, v29 = pairs(v21)

                while true do
                    local u30

                    v29, u30 = v27(v28, v29)

                    if v29 == nil then
                        break
                    end
                    if typeof(u30) == 'function' and (not isfunctionhooked(u30) and (v29:match('Check') or (v29:match('Scan') or v29:match('Detect')))) then
                        pcall(function()
                            hookfunction(u30, function()
                                return task.wait(9000000000)
                            end)

                            u8 = u8 + 1
                        end)
                    end
                end
            end
        end
    end

    local v31 = v7 or (u8 > 0 or u6 > 0)

    return v31, v31 and 'Universal bypass active' or 'No Adonis detected', {
        threads = u6,
        functions = u8,
        detected = v7,
    }
end
local function u42()
    local v33 = {
        getreg = getreg ~= nil,
        getgc = getgc ~= nil,
        hookfunction = hookfunction ~= nil,
        isfunctionhooked = isfunctionhooked ~= nil,
    }
    local v34 = debug

    if v34 then
        v34 = debug.info ~= nil
    end

    v33.debug_info = v34

    local v35 = coroutine

    if v35 then
        v35 = coroutine.close ~= nil
    end

    v33.coroutine_close = v35
    v33.typeof = typeof ~= nil

    local v36 = task

    if v36 then
        v36 = task.wait ~= nil
    end

    v33.task_wait = v36

    local v37, v38, v39 = pairs(v33)
    local v40 = 0

    while true do
        local v41

        v39, v41 = v37(v38, v39)

        if v39 == nil then
            break
        end
        if v41 then
            v40 = v40 + 1
        end
    end

    return v33, v40, 8
end
local function u54()
    if not getreg then
        return false, 'Registry access not available'
    end

    local v43, v44, v45 = getreg()
    local v46 = {
        adonisThreads = 0,
        suspiciousThreads = 0,
        totalThreads = 0,
        detectedComponents = {},
        confidence = 0,
    }

    while true do
        local u47

        v45, u47 = v43(v44, v45)

        if v45 == nil then
            break
        end
        if typeof(u47) == 'thread' then
            v46.totalThreads = v46.totalThreads + 1

            local v48, v49 = pcall(function()
                return debug.info(u47, 1, 's')
            end)

            if v48 and v49 then
                if v49:match('Adonis') then
                    v46.adonisThreads = v46.adonisThreads + 1
                    v46.confidence = v46.confidence + 10

                    table.insert(v46.detectedComponents, 'Adonis Core')
                elseif v49:match('Anti') or (v49:match('Detection') or v49:match('Security')) then
                    v46.suspiciousThreads = v46.suspiciousThreads + 1
                    v46.confidence = v46.confidence + 5

                    table.insert(v46.detectedComponents, 'Anti-cheat Component')
                end
            end
        end
    end

    if getgc then
        local v50, v51, v52 = getgc(true)

        while true do
            local v53

            v52, v53 = v50(v51, v52)

            if v52 == nil then
                break
            end
            if typeof(v53) == 'table' then
                if rawget(v53, 'Detected') and rawget(v53, 'RLocked') then
                    v46.confidence = v46.confidence + 15

                    table.insert(v46.detectedComponents, 'Adonis Detection Table')
                elseif rawget(v53, 'Adonis') then
                    v46.confidence = v46.confidence + 20

                    table.insert(v46.detectedComponents, 'Adonis Main Object')
                end
            end
        end
    end

    return true, v46
end

local v55 = u1
local v56 = {
    Name = 'Universal Adonis Bypass',
    LoadingTitle = 'Universal Bypass Loading',
    LoadingSubtitle = 'by The Best Kebab',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'UniversalAdonissBypass',
        FileName = 'Config',
    },
}
local v57 = u1.CreateWindow(v55, v56)
local _UniversalBypass = v57:CreateTab('Universal Bypass', 4483362458)

_UniversalBypass:CreateSection('Adonis Anti-cheat Bypass')
_UniversalBypass:CreateButton({
    Name = 'Enable Universal Bypass',
    Callback = function()
        local v59, v60, v61 = u32()

        if v59 then
            u1:Notify({
                Title = 'Bypass Successful',
                Content = '\u{2713} Universal Adonis bypass active!\n' .. 'Threads neutralized: ' .. (v61.threads or 0) .. '\n' .. 'Functions hooked: ' .. (v61.functions or 0) .. '\n' .. 'Status: ' .. (v61.detected and 'Detected & Bypassed' or 'Preventive Mode'),
                Duration = 6,
                Image = 4483362458,
            })
        else
            u1:Notify({
                Title = 'Bypass Status',
                Content = '\u{26a0} ' .. (v60 or 'Bypass may not be needed') .. '\nThe game may not use Adonis anti-cheat',
                Duration = 4,
                Image = 4483362458,
            })
        end
    end,
})
_UniversalBypass:CreateButton({
    Name = 'Check Game Compatibility',
    Callback = function()
        local v62, v63, v64 = u42()
        local v65 = math.floor(v63 / v64 * 100)

        u1:Notify({
            Title = 'Compatibility Check',
            Content = 'Rating: ' .. (v65 >= 90 and 'Excellent' or (v65 >= 75 and 'Very Good' or (v65 >= 60 and 'Good' or (v65 >= 40 and 'Fair' or (v65 >= 25 and 'Limited' or 'Incompatible'))))) .. ' (' .. v65 .. '%)\n' .. 'Supported: ' .. v63 .. '/' .. v64 .. ' features\n' .. 'Executor: ' .. (v62.hookfunction and 'Advanced' or 'Basic'),
            Duration = 5,
            Image = 4483362458,
        })
    end,
})

local _Detection = v57:CreateTab('Detection', 4483362458)

_Detection:CreateSection('Advanced Scanning')
_Detection:CreateButton({
    Name = 'Deep System Scan',
    Callback = function()
        local v67, v68 = u54()

        if v67 then
            u1:Notify({
                Title = 'Deep Scan Results',
                Content = 'Status: ' .. (v68.adonisThreads > 0 and 'ADONIS DETECTED' or (v68.confidence > 20 and 'LIKELY DETECTED' or (v68.suspiciousThreads > 0 and 'SUSPICIOUS' or 'CLEAN'))) .. '\n' .. 'Confidence: ' .. v68.confidence .. '%\n' .. 'Adonis threads: ' .. v68.adonisThreads .. '\n' .. 'Suspicious: ' .. v68.suspiciousThreads .. '\n' .. 'Components: ' .. #v68.detectedComponents,
                Duration = 8,
                Image = 4483362458,
            })
        else
            u1:Notify({
                Title = 'Scan Failed',
                Content = v68,
                Duration = 3,
                Image = 4483362458,
            })
        end
    end,
})
_Detection:CreateButton({
    Name = 'Live Monitor',
    Callback = function()
        if getreg then
            local u69 = 0
            local u70 = true

            spawn(function()
                while u70 do
                    u69 = 0

                    local v71, v72, v73 = getreg()

                    while true do
                        local v74

                        v73, v74 = v71(v72, v73)

                        if v73 == nil then
                            break
                        end
                        if typeof(v74) == 'thread' then
                            u69 = u69 + 1
                        end
                    end

                    task.wait(2)
                end
            end)
            u1:Notify({
                Title = 'Live Monitor Active',
                Content = 'Monitoring system threads...\n' .. 'Current active threads: ' .. u69 .. '\nCheck console for updates',
                Duration = 5,
                Image = 4483362458,
            })
        else
            u1:Notify({
                Title = 'Monitor Unavailable',
                Content = 'Registry access required for live monitoring',
                Duration = 3,
                Image = 4483362458,
            })
        end
    end,
})

local _Utilities = v57:CreateTab('Utilities', 4483362458)

_Utilities:CreateButton({
    Name = 'Refresh Bypass',
    Callback = function()
        task.wait(0.5)

        local v76, _, v77 = u32()

        u1:Notify({
            Title = 'Refresh Complete',
            Content = (v76 and '\u{2713} Bypass refreshed successfully' or '\u{26a0} No threats detected') .. '\n' .. 'Threads: ' .. (v77 and (v77.threads or 0) or 0) .. ' | ' .. 'Functions: ' .. (v77 and v77.functions or 0),
            Duration = 4,
            Image = 4483362458,
        })
    end,
})
_Utilities:CreateButton({
    Name = 'Emergency Reset',
    Callback = function()
        pcall(function()
            local v78, v79, v80 = pairs(getconnections(game:GetService('LogService').MessageOut))

            while true do
                local v81

                v80, v81 = v78(v79, v80)

                if v80 == nil then
                    break
                end

                v81:Disable()
            end
        end)
        u1:Notify({
            Title = 'Emergency Reset',
            Content = 'Attempted to disable logging connections\nRecommend rejoining if issues persist',
            Duration = 4,
            Image = 4483362458,
        })
    end,
})

local _Information = v57:CreateTab('Information', 4483362458)

_Information:CreateParagraph({
    Name = 'Universal Bypass',
    Content = 'This script provides universal compatibility with any Roblox game using Adonis anti-cheat. It automatically detects and neutralizes:\n\n\u{2022} Anti-cheat detection threads\n\u{2022} Security monitoring functions\n\u{2022} Exploit detection systems\n\u{2022} Logging mechanisms',
})
_Information:CreateParagraph({
    Name = 'How It Works',
    Content = [[The bypass operates by:

1. Scanning thread registry for Adonis patterns
2. Closing detected anti-cheat threads
3. Hooking detection functions in garbage collection
4. Preventing detection reports from being sent
5. Maintaining stealth through advanced techniques]],
})
_Information:CreateParagraph({
    Name = 'Compatibility',
    Content = 'Supported Systems:\n\u{2022} Adonis Admin (all versions)\n\u{2022} HD Admin with Adonis base\n\u{2022} Custom admin systems using Adonis\n\u{2022} Most thread-based anti-cheat\n\nRequires executor with: getreg, getgc, hookfunction, isfunctionhooked',
})
_Information:CreateParagraph({
    Name = 'Created by The Best Kebab',
    Content = 'Universal Adonis Bypass v2.0\nDesigned for maximum compatibility across all games using Adonis anti-cheat systems.\n\nFor support and updates, this script automatically adapts to new Adonis versions.',
})
spawn(function()
    task.wait(2)

    local _, v83, v84 = u42()

    if v83 < 4 then
        u1:Notify({
            Title = 'Compatibility Warning',
            Content = 'Your executor may not support all features\n' .. 'Some bypass functions may not work properly\n' .. 'Supported: ' .. v83 .. '/' .. v84,
            Duration = 6,
            Image = 4483362458,
        })
    else
        local v85, _, v86 = u32()

        if v85 and v86.detected then
            u1:Notify({
                Title = 'Auto-Bypass Active',
                Content = '\u{2713} Adonis detected and bypassed!\nCreated by The Best Kebab\nUniversal protection enabled',
                Duration = 5,
                Image = 4483362458,
            })
        elseif v85 then
            u1:Notify({
                Title = 'Preventive Mode',
                Content = 'Universal bypass ready\nCreated by The Best Kebab\nStanding by for detection',
                Duration = 4,
                Image = 4483362458,
            })
        else
            u1:Notify({
                Title = 'Ready to Use',
                Content = "Universal Adonis Bypass loaded\nCreated by The Best Kebab\nClick 'Enable Universal Bypass' when needed",
                Duration = 4,
                Image = 4483362458,
            })
        end
    end
end)

local v87 = u1

u1.LoadConfiguration(v87)

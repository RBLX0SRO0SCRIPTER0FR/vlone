
local v1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = v1:CreateWindow({
    Name = 'Void Hub | Universal V1.0',
    Icon = 108293097839939,
    LoadingTitle = 'Void Scripts',
    LoadingSubtitle = 'by BlackVoidVoxel',
    ShowText = 'Void Scripts',
    Theme = 'Default',
    ToggleUIKeybind = 'G',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Void Hub',
    },
    Discord = {
        Enabled = false,
        Invite = 'noinvitelink',
        RememberJoins = true,
    },
    KeySystem = true,
    KeySettings = {
        Title = 'Void Hub Key System',
        Subtitle = 'Get key: linkvertise',
        Note = 'Note: This script is still in BETA so expect bugs',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = true,
        Key = {
            'https://pastebin.com/raw/tYCdpYk5',
        },
    },
})

v1:Notify({
    Title = 'Script Info',
    Content = 'This script is still in beta so expect bugs!',
    Duration = 10,
    Image = nil,
})

getgenv().Window = v2

local v3, v4, v5 = ipairs({
    'https://raw.githubusercontent.com/BlackVoidVoxel-offical/hometab-loader/refs/heads/main/hometab',
    'https://raw.githubusercontent.com/BlackVoidVoxel-offical/movement-loader/refs/heads/main/movement-loader',
    'https://raw.githubusercontent.com/BlackVoidVoxel-offical/player-loader/refs/heads/main/player-loader',
    'https://raw.githubusercontent.com/BlackVoidVoxel-offical/tp-loader/refs/heads/main/tp-loader',
    'https://raw.githubusercontent.com/BlackVoidVoxel-offical/visual-tab/refs/heads/main/visual-tab',
    'https://raw.githubusercontent.com/BlackVoidVoxel-offical/misc-loader/refs/heads/main/misc-loader',
})

while true do
    local u6

    v5, u6 = v3(v4, v5)

    if v5 == nil then
        break
    end

    local v9, v10 = pcall(function()
        local v7 = game:HttpGet(u6)
        local v8 = loadstring(v7)

        if not v8 then
            error('Loadstring failed: ' .. tostring(u6))
        end

        return v8()
    end)

    if v9 then
        if typeof(v10) ~= 'function' then
            v1:Notify({
                Title = '\u{fffd}\u{fffd} Loaded',
                Content = u6:match('[^/]+$'),
                Duration = 4,
            })
        else
            local v11, v12 = pcall(v10, getgenv().Window)

            if v11 then
                v1:Notify({
                    Title = '\u{fffd}\u{fffd} Loaded',
                    Content = u6:match('[^/]+$'),
                    Duration = 4,
                })
            else
                warn('\u{fffd}\u{fffd} Error: ' .. tostring(u6))
                warn(v12)
            end
        end
    else
        warn('\u{fffd}\u{fffd} Error: ' .. tostring(u6))
        warn(v10)
        v1:Notify({
            Title = 'Loading error',
            Content = u6:match('[^/]+$') .. ' Loading Unsucessful',
            Duration = 4,
        })
    end
end

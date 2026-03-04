
game:GetService('Players')

local _HttpService = game:GetService('HttpService')
local u2 = ({
    [6839171747] = {
        isLuarmor = true,
        url = 'https://api.luarmor.net/files/v4/loaders/4c67b6de1991755b3f30e0f1fca2a612.lua',
    },
    [6516141723] = {
        isLuarmor = true,
        url = 'https://api.luarmor.net/files/v4/loaders/4c67b6de1991755b3f30e0f1fca2a612.lua',
    },
    [286090429] = {
        isLuarmor = false,
        url = 'https://raw.githubusercontent.com/DasVelocity/VelocityX/refs/heads/main/arsenal.lua',
    },
    [18687417158] = {
        isLuarmor = false,
        url = 'https://raw.githubusercontent.com/DasVelocity/VelocityX/refs/heads/main/Forsaken.lua',
    },
    [537413528] = {
        isLuarmor = false,
        url = 'https://raw.githubusercontent.com/DasVelocity/VelocityX/refs/heads/main/BAB.lua',
    },
    [109983668079237] = {
        isLuarmor = false,
        url = 'https://raw.githubusercontent.com/DasVelocity/VelocityX/refs/heads/main/Steal%20A%20BrainRot.lua',
    },
    [96342491571673] = {
        isLuarmor = false,
        url = 'https://raw.githubusercontent.com/DasVelocity/VelocityX/refs/heads/main/Steal%20A%20BrainRot.lua',
    },
    [126509999114328] = {
        isLuarmor = false,
        url = 'https://raw.githubusercontent.com/DasVelocity/VelocityX/refs/heads/main/99.lua',
    },
    [142823291] = {
        isLuarmor = false,
        url = 'https://raw.githubusercontent.com/DasVelocity/VelocityX/refs/heads/main/MM2.lua',
    },
})[game.PlaceId]

if u2 then
    local u3 = 'https://discord.gg/ryyzD6a2cm'
    local u4 = 'OstiumFreeDoorsKey'
    local u5 = 'ostium_discord_key.json'
    local u6 = 'ostium_luarmor_key.json'
    local u7 = nil
    local u8 = nil

    if isfile and isfile(u5) then
        local v9 = readfile(u5)
        local v10, v11 = pcall(_HttpService.JSONDecode, _HttpService, v9)

        if v10 and (v11 and v11.key == u4) then
            u7 = v11.key
        end
    end
    if u2.isLuarmor and (isfile and isfile(u6)) then
        local v12 = readfile(u6)
        local v13, v14 = pcall(_HttpService.JSONDecode, _HttpService, v12)

        if v13 and (v14 and (v14.key and v14.timestamp)) then
            if os.time() - v14.timestamp >= 86400 then
                delfile(u6)
            else
                u8 = v14.key
            end
        end
    end

    local function u17()
        if writefile then
            local u15 = {key = u4}

            pcall(function()
                local v16 = _HttpService

                writefile(u5, v16:JSONEncode(u15))
            end)
        end
    end
    local function u21(p18)
        if writefile then
            local u19 = {
                key = p18,
                timestamp = os.time(),
            }

            pcall(function()
                local v20 = _HttpService

                writefile(u6, v20:JSONEncode(u19))
            end)
        end
    end
    local function u25()
        pcall(function()
            Library:Unload()
        end)

        if u2.isLuarmor then
            local _script_keysloadstringgameHttpGets = string.format('script_key = "%s"; loadstring(game:HttpGet("%s"))()', u8 or '', u2.url)

            pcall(loadstring(_script_keysloadstringgameHttpGets))
        else
            local v23, v24 = pcall(game.HttpGet, game, u2.url)

            if v23 and v24 then
                pcall(loadstring(v24))
            end
        end
    end
    local function v40()
        local v26, v27 = pcall(game.HttpGet, game, 'https://raw.githubusercontent.com/DasVelocity/Obsidian/main/VelocityLib.lua')

        if v26 and v27 then
            local v28, u29 = pcall(loadstring(v27))

            if v28 and u29 then
                local _Options = u29.Options

                u29.ForceCheckbox = false
                u29.ShowToggleFrameInKeybinds = true

                local v31 = {
                    Home = u29:CreateWindow({
                        Title = 'Ostium',
                        Footer = 'Ostium | Key System',
                        Icon = 117198211193045,
                        NotifySide = 'Right',
                        ShowCustomCursor = true,
                    }):AddTab('Key', 'house'),
                }
                local _DiscordKey = v31.Home:AddLeftGroupbox('Discord Key')
                local v33 = _DiscordKey

                _DiscordKey.AddInput(v33, 'DiscordKeyInput', {
                    Text = 'Enter Discord Key',
                    Placeholder = 'Enter your Discord key here',
                    Default = '',
                    Numeric = false,
                    Finished = false,
                    ClearTextOnFocus = true,
                })

                local v34 = _DiscordKey
                local v35 = {
                    Text = 'Check Discord Key',
                    Func = function()
                        if _Options.DiscordKeyInput.Value ~= u4 then
                            u29:Notify('Invalid Discord key!')
                        else
                            u17()

                            u7 = u4

                            u29:Notify('Discord key accepted!')

                            if u2.isLuarmor then
                                u29:Notify('Now enter Luarmor key.')

                                _DiscordKey.Visible = false
                                luarmorGroup.Visible = true
                            else
                                u29:Notify('Now loading script...')
                                u25()
                            end
                        end
                    end,
                }

                _DiscordKey.AddButton(v34, v35)

                local v36 = _DiscordKey
                local v37 = {
                    Text = 'Get Discord Key',
                    Func = function()
                        if setclipboard then
                            setclipboard(u3)
                        end

                        u29:Notify('Discord invite copied to clipboard!')
                    end,
                }

                _DiscordKey.AddButton(v36, v37)

                local _LuarmorKey = v31.Home:AddLeftGroupbox('Luarmor Key')

                _LuarmorKey.Visible = false

                _LuarmorKey:AddInput('LuarmorKeyInput', {
                    Text = 'Enter Luarmor Key',
                    Placeholder = 'Enter your Luarmor key here',
                    Default = '',
                    Numeric = false,
                    Finished = false,
                    ClearTextOnFocus = true,
                })
                _LuarmorKey:AddButton({
                    Text = 'Check Luarmor Key',
                    Func = function()
                        local _Value = _Options.LuarmorKeyInput.Value

                        if _Value == '' then
                            u29:Notify('Enter a Luarmor key!')

                            return
                        elseif u7 then
                            u21(_Value)

                            u8 = _Value

                            u29:Notify('Both keys accepted! Loading script...')
                            u25()
                        else
                            u29:Notify('Please verify Discord key first!')
                        end
                    end,
                })
                _LuarmorKey:AddButton({
                    Text = 'Get Luarmor Key',
                    Func = function()
                        if setclipboard then
                            setclipboard('https://ads.luarmor.net/get_key?for=Ostium-uoAWBwfNMNVC')
                        end

                        u29:Notify('KEY LINK COPIED TO CLIPBOARD!', 10)
                    end,
                })

                if u7 then
                    _DiscordKey.Visible = false

                    if u2.isLuarmor then
                        _LuarmorKey.Visible = true

                        if u8 then
                            u29:Notify('Welcome back! Loading your saved key...')
                            u25()
                        end
                    else
                        u29:Notify('Welcome back! Loading script...')
                        u25()
                    end
                end
            end
        else
            return
        end
    end

    pcall(function()
        if type(syn) ~= 'table' or not syn.open_url then
            if setclipboard then
                setclipboard(u3)
            end

            pcall(function()
                game.StarterGui:SetCore('SendNotification', {
                    Title = 'Discord Invite',
                    Text = 'Link copied to clipboard! Paste it to join.',
                    Duration = 5,
                })
            end)
        else
            syn.open_url(u3)
        end
    end)
    v40()
end

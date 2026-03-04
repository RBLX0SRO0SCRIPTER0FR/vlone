
MoonSec_StringsHiddenAttr = true

if __F_aEnkqzXfC == 'Xenon Hub - Join us discord.gg/xenonhub' then
    repeat
        wait()
    until _G.Keys ~= nil and _G.Keys ~= ''

    if not game:IsLoaded() then
        local _Message = Instance.new('Message', workspace)

        _Message.Text = 'XenonV2 is waiting for the game to load'

        game.Loaded:Wait()
        _Message:Destroy()
        wait(5)
    end

    pcall(function()
        local u2 = hookfunction or (hookfunc or replace_closure)
        local u3 = {}

        pcall(function()
            u3[1] = u2(print, function(...)
                if not tostring(...):match('xenon/Whitelist') then
                    return u3[1](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[2] = u2(warn, function(...)
                if not tostring(...):match('xenon/Whitelist') then
                    return u3[2](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[3] = u2(appendfile, function(...)
                if not tostring(...):match('xenon/Whitelist') then
                    return u3[3](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[4] = u2(writefile, function(...)
                if not tostring(...):match('xenon/Whitelist') then
                    return u3[4](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[5] = u2(rsconsoleprint, function(...)
                if not tostring(...):match('xenon/Whitelist') then
                    return u3[4](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[6] = u2(rsconsolewarn, function(...)
                if not tostring(...):match('xenon/Whitelist') then
                    return u3[4](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[7] = u2(setclipboard, function(...)
                if not tostring(...):match('xenon/Whitelist') then
                    return u3[4](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[8] = u2(print, function(...)
                if not tostring(...):match('xenonhub.net') then
                    return u3[1](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[9] = u2(warn, function(...)
                if not tostring(...):match('xenonhub.net') then
                    return u3[2](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[10] = u2(appendfile, function(...)
                if not tostring(...):match('xenonhub.net') then
                    return u3[3](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[11] = u2(writefile, function(...)
                if not tostring(...):match('xenonhub.net') then
                    return u3[4](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[12] = u2(rsconsoleprint, function(...)
                if not tostring(...):match('xenonhub.net') then
                    return u3[4](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[13] = u2(rsconsolewarn, function(...)
                if not tostring(...):match('xenonhub.net') then
                    return u3[4](...)
                end

                wait(9000000000)

                return ''
            end)
            u3[14] = u2(setclipboard, function(...)
                if not tostring(...):match('xenon/Whitelist') then
                    return u3[4](...)
                end

                wait(9000000000)

                return ''
            end)
        end)

        if getgenv().os.time ~= getrenv().os.time then
            wait(9000000000)
        end
        if getgenv().os.date ~= getrenv().os.date then
            wait(9000000000)
        end
    end)

    if not game:IsLoaded() then
        local _Message2 = Instance.new('Message', workspace)

        _Message2.Text = 'Waiting for the game to load.'

        game.Loaded:Wait()
        _Message2:Destroy()
        wait(5)
    end

    function GetHttp(p5)
        local u6 = nil

        pcall(function()
            u6 = game:HttpGet(p5, true)
        end)

        return u6
    end

    got = GetHttp('https://pastebin.com/raw/eNuy6f40')

    if got == nil then
        repeat
            wait(1)

            got = GetHttp('https://pastebin.com/raw/eNuy6f40')
        until got ~= nil
    end
    if got ~= nil then
        local v7 = {}

        table.insert(v7, got)

        _G.KeyForLoadingStuff = 'XenonStonkkk'

        loadstring(game:HttpGet(v7[1]))()
    end
end

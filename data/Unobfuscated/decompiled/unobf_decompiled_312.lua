
loadstring(game:HttpGet('https://raw.githubusercontent.com/sazawaS/scripts/refs/heads/main/libs/yunv2.lua'))()

local u1 = initLibrary():Load({
    name = 'Deadline ESP Only Key',
    sizeX = 425,
    sizeY = 256,
    color = Color3.fromRGB(255, 255, 255),
})
local v2 = u1
local v3 = u1.Tab(v2, 'Key'):Section({
    name = 'key',
    column = 1,
})

v3:Label('Key system for deadline ESP.')
v3:Label('Note: P to toggle esp')

local _NoteOtotoggletracers = v3:Label('Note: O to toggle tracers')
local u5 = ''

local function v12()
    local u6 = ''
    local u7 = 'https://betterkeysystem.sazawa.workers.dev/?key=' .. u5 .. '&hwid=' .. game:GetService('RbxAnalyticsService'):GetClientId() .. '&username=' .. game:GetService('Players').LocalPlayer.Name .. '&type=DEADLINEESP'
    local u8 = 0

    local function u11()
        if u8 >= 4 then
            game:GetService('Players').LocalPlayer:Kick(u6)

            return
        else
            _NoteOtotoggletracers:Set('Checking key... attempt number: ' .. tostring(u8 + 1))

            local v9 = {
                Url = u7,
                Method = 'GET',
            }
            local u10 = request(v9)

            if u10.StatusCode ~= 200 then
                if u10.StatusCode ~= 401 or u10.Body ~= 'HWID changed' then
                    if u10.StatusCode ~= 400 or u10.Body ~= 'Invalid request' then
                        if u10.StatusCode ~= 401 or u10.Body ~= 'Key has expired' then
                            if u10.StatusCode ~= 404 or u10.Body ~= 'Key was invalid' then
                                u6 = 'CRITICAL SERVER ERROR OCCURED. SHARE THIS MESSAGE WITH ME ON DISOCRD (_sazawa): ' .. u10.Body .. ' STATUS CODE: ' .. u10.StatusCode
                            else
                                u6 = 'Key is wrong! Get a key from our discord Fg4zeMTSFX.'
                            end
                        else
                            u6 = 'Key expired! Get a new key from our discord Fg4zeMTSFX.'
                        end
                    else
                        u6 = "You didn't input a key! Get key from discord: Fg4zeMTSFX"
                    end
                else
                    u6 = 'HWID Change detected.'
                end

                task.delay(0.5, u11)

                u8 = u8 + 1
            else
                _NoteOtotoggletracers:Set('Key was correct!')
                task.delay(0.25, function()
                    u1:Destroy()
                    loadstring(u10.Body)()
                end)
            end
        end
    end

    u11()
end
local function v13()
    _NoteOtotoggletracers:Set('Link was copied.')
    setclipboard('https://workink.net/1YfN/m7dsloe7')
end

v3:Box({
    name = '',
    placeholder = '...your key here...',
    callback = function(p14)
        u5 = p14
    end,
})
v3:Button({
    name = 'Submit Key',
    callback = v12,
})
v3:Button({
    name = 'Get Key',
    callback = v13,
})

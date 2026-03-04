
repeat
    task.wait()
until game:IsLoaded()

if isfile and not isfile('NeuronXS/UIUpdater3.lua') then
    if isfile('NeuronXS/UI_P.lua') then
        delfile('NeuronXS/UI_P.lua')
        writefile('NeuronXS/UIUpdater3.lua', 'Verified by SevenSenz7')
    else
        writefile('NeuronXS/UIUpdater3.lua', 'Verified by SevenSenz7')
    end
end

RequestBypasFailed = {}
RequestBypasSuccess = {}

pcall(function()
    local v3, v4 = pcall(function()
        local u1 = nil
        local _ = hookmetamethod(game, '__namecall', function(p2, ...)
            if getnamecallmethod() ~= 'FireServer' or tostring(p2) ~= 'Sender2' and tostring(p2) ~= 'Sender' then
                return u1(p2, ...)
            else
                return wait(9000000000)
            end
        end)
    end)

    if v3 then
        if v3 then
            table.insert(RequestBypasSuccess, 'The Mimic')
        end
    else
        table.insert(RequestBypasFailed, tostring(v4))
    end
end)
pcall(function()
    if isfunctionhooked(clonefunction(request)) then
        while true do end
    else
        return
    end
end)

VerifiedGame = false

pcall(function()
    local _RunService = game:GetService('RunService')
    local u6 = 0
    local u7 = tick()
    local u8 = tick()
    local u9 = nil

    u9 = _RunService.RenderStepped:Connect(function()
        u6 = u6 + 1

        local v10 = tick()
        local v11 = v10 - u8
        local v12 = v10 - u7

        if v11 >= 1 then
            local v13 = u6 / v11

            u6 = 0
            u8 = v10

            if v13 > 40 or 20 < v12 then
                u9:Disconnect()

                u9 = nil
            end
        end
    end)

    repeat
        task.wait()
    until u9 == nil
end)
task.wait()

local u14 = getgenv and getgenv() or (_G or shared)

u14.HttpsSer = game.GetService(game, 'HttpService')

function getfolder(p15)
    return isfolder and (p15 and isfolder(p15) or true) or false
end
function EnCodeJ(p16)
    return u14.HttpsSer:JSONEncode(p16)
end
function DeCodeJ(p17)
    return u14.HttpsSer:JSONDecode(p17)
end

u14.ALLVersion = readfile and (isfile and (isfile('NeuronXSVersion.json') and (readfile('NeuronXSVersion.json') and DeCodeJ(readfile('NeuronXSVersion.json'))))) or {MagicCity = true}

if u14.ALLVersion.MainLoader == nil then
    u14.ALLVersion.MainLoader = tostring(tick())
end

srcName = 'https://raw.githubusercontent.com/Yumiara/CPP/refs/heads/main/API_P.cpp'

if tick() - tonumber(u14.ALLVersion.MainLoader) < 600 then
    if getfolder then
        local v18

        if getfolder('NeuronXS') then
            v18 = u14
        else
            makefolder('NeuronXS')

            v18 = u14
        end

        repeat
            task.wait(0.7)
        until getfolder('NeuronXS')

        if getfolder('NeuronXS') then
            local _NeuronXSAPI_Plua = isfile('NeuronXS/API_P.lua')

            if _NeuronXSAPI_Plua then
                _NeuronXSAPI_Plua = readfile('NeuronXS/API_P.lua')
            end

            APISource = _NeuronXSAPI_Plua

            if APISource and isfile('NeuronXSVersion.json') then
                warn('[Neuron X] : Loaded API_P from device and NOT github')
                loadstring(APISource)()
            elseif writefile then
                SourceXS = game.HttpGet(game, srcName)

                writefile('NeuronXS/API_P.lua', SourceXS)

                v18.ALLVersion.MainLoader = tostring(tick())
                ContentsXSV = EnCodeJ(v18.ALLVersion)

                writefile('NeuronXSVersion.json', ContentsXSV)
                warn('[Neuron X] : Loaded API_P from github')
                loadstring(SourceXS)()
            else
                game.GetService(game, 'Players').LocalPlayer:Kick('writefile failed, try rejoin before report bug')
            end
        else
            game.GetService(game, 'Players').LocalPlayer:Kick('isfolder obj failed, try rejoin before report bug')
        end
    else
        game.GetService(game, 'Players').LocalPlayer:Kick('isfolder failed, try rejoin before report bug')
    end
elseif writefile then
    SourceXS = game.HttpGet(game, srcName)

    writefile('NeuronXS/API_P.lua', SourceXS)

    u14.ALLVersion.MainLoader = tostring(tick())
    ContentsXSV = EnCodeJ(u14.ALLVersion)

    writefile('NeuronXSVersion.json', ContentsXSV)
    warn('[Neuron X] : Loaded API_P from github via auto update')
    loadstring(SourceXS)()
else
    game.GetService(game, 'Players').LocalPlayer:Kick('writefile failed, try rejoin before report bug')
end

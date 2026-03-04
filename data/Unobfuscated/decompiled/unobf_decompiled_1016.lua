
if game:GetService('ReplicatedStorage'):FindFirstChild('Fragmented') then
    firesignal(game:GetService('ReplicatedStorage').EntityInfo.Caption.OnClientEvent, 'Script has already been executed.', true, 3)

    return false
end

local _Part = Instance.new('Part')

_Part.Name = 'Fragmented'
_Part.Parent = game:GetService('ReplicatedStorage')

loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors%20Entity%20Spawner/Source.lua'))()
loadstring(game:HttpGet('https://pastebin.com/raw/6brG9uma'))()

if game.ReplicatedStorage.GameData.LatestRoom.Value >= 1 then
    game.Players.LocalPlayer.Character.Humanoid:TakeDamage(1000)
    firesignal(game.ReplicatedStorage.EntityInfo.DeathHint.OnClientEvent, {
        'You need to execute this script before door 1!',
    }, 'Blue')
end

game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
loadstring(game:HttpGet('https://pastebin.com/raw/xUPRE2iU'))()
loadstring(game:HttpGet('https://pastebin.com/raw/TVi4UQB3'))()
loadstring(game:HttpGet('https://pastebin.com/raw/AqnRKe9D'))()

game.SoundService.AmbientReverb = 'Cave'
game.Lighting.FogEnd = '145'
game.Lighting.FogStart = '3'
game.Lighting.FogColor = Color3.fromRGB(5, 5, 5)

require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption('Credits to Vynixus, Oof, NotChrono, DreamysDead and people who made models. (Also thanks Toasty)', true)
game:GetService('Workspace').Ambience_Dark:Play()
loadstring(game:HttpGet('https://pastebin.com/raw/tLrtSaHh'))()

game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Health.Music.Blue.PlaybackSpeed = 0.8
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Health.Death.SoundId = 'rbxassetid://1079408535'
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Health.Music.Blue.Volume = 5.5

loadstring(game:HttpGet('https://pastebin.com/raw/3MQdLzRN'))()

game.workspace.Ambience_Figure.SoundId = 'rbxassetid://1842842210'
game.workspace.Ambience_Figure.Volume = 0.1
game.workspace.Ambience_FigureEnd.SoundId = 'rbxassetid://1088799556'

local _Sound = Instance.new('Sound', workspace)

_Sound.SoundId = 'rbxassetid://9113731836'

_Sound:Play()

_Sound.Volume = 2.5
_Sound.Looped = true

local u3 = false

coroutine.wrap(function()
    wait(107)

    if workspace.Ambience_Seek.Playing == true or workspace.Ambience_Figure.Playing == true then
        print('Entity will not spawn')
    else
        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        loadstring(game:HttpGet('https://pastebin.com/raw/W8vgi6uQ'))()

        if u3 == false then
            wait(1)

            u3 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'Too Deep',
                Desc = 'At the end of the Depths.',
                Reason = 'Encounter Depth.',
                Image = 'rbxassetid://12644549337',
            })
        end
    end
end)()

local u4 = false

coroutine.wrap(function()
    while true do
        while true do
            wait(800)

            if workspace.Ambience_Seek.Playing ~= true and workspace.Ambience_Figure.Playing ~= true then
                break
            end

            print('Entity will not spawn')
        end

        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        loadstring(game:HttpGet('https://pastebin.com/raw/Fbm8qtgx'))()

        if u4 == false then
            wait(1)

            u4 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'Give Me Your Soul',
                Desc = 'I am hungry.',
                Reason = 'Encounter Hungered.',
                Image = 'rbxassetid://12644525520',
            })
        end
    end
end)()
coroutine.wrap(function()
    game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
        if game.ReplicatedStorage.GameData.LatestRoom.Value == 50 then
            loadstring(game:HttpGet('https://pastebin.com/raw/CSxijQ9d'))()
        end
    end)
end)()

if game.ReplicatedStorage.GameData.LatestRoom.Value == 52 then
    loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
        Title = 'Hard Situation',
        Desc = 'Im just reading a book.',
        Reason = 'Encounter Muddle in The Library.',
        Image = 'rbxassetid://0',
    })
end

local u5 = false

coroutine.wrap(function()
    while true do
        wait(510)

        if workspace.Ambience_Seek.Playing == true or workspace.Ambience_Figure.Playing == true then
            break
        end

        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        loadstring(game:HttpGet('https://pastebin.com/raw/LTsHHmQm'))()

        if u5 == false then
            wait(1)

            u5 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'All Drafted',
                Desc = 'Lets speed this up!',
                Reason = 'Encounter Draft.',
                Image = 'rbxassetid://10969362017',
            })
        end
    end
end)()
coroutine.wrap(function()
    while true do
        while true do
            wait(265)

            if workspace.Ambience_Seek.Playing ~= true and workspace.Ambience_Figure.Playing ~= true then
                break
            end

            print('Entity will not spawn')
        end

        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Potato032/Recreation/main/plssss'))()
    end
end)()

local u6 = false

coroutine.wrap(function()
    wait(150)

    if workspace.Ambience_Seek.Playing == true or workspace.Ambience_Figure.Playing == true then
        print('Entity will not spawn')
    else
        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Potato032/Entt/main/Greedy'))()

        if u6 == false then
            wait(1)

            u6 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'Grediness',
                Desc = 'You need to look at me...',
                Reason = 'Encounter Greed.',
                Image = 'rbxassetid://1',
            })
        end
    end
end)()

local u7 = false

coroutine.wrap(function()
    while true do
        while true do
            wait(370)

            if workspace.Ambience_Seek.Playing ~= true then
                break
            end

            print('Entity will not spawn')
        end

        loadstring(game:HttpGet('https://pastebin.com/raw/3XUYviNG'))()

        if u7 == false then
            wait(1)

            u7 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'Chasing Through Everything',
                Desc = 'You should run or hide..?',
                Reason = 'Encounter Espectro.',
                Image = 'rbxassetid://67585269',
            })
        end
    end
end)()

local u8 = false

coroutine.wrap(function()
    while true do
        while true do
            wait(850)

            if workspace.Ambience_Seek.Playing ~= true and workspace:FindFirstChild('RushMoving') ~= true then
                break
            end

            print('Entity will not spawn')
        end

        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        loadstring(game:HttpGet('https://pastefy.ga/Sdi4xoqG/raw'))()

        if u8 == false then
            wait(1)

            u8 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'Corruption',
                Desc = 'You need to wait more than that...',
                Reason = 'Encounter Insult.',
                Image = 'rbxassetid://2',
            })
        end
    end
end)()

local u9 = false

coroutine.wrap(function()
    wait(20)

    game.SoundService.AmbientReverb = 'City'

    game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
    loadstring(game:HttpGet('https://pastefy.ga/IsN7pl03/raw'))()

    game.SoundService.AmbientReverb = 'Cave'

    if u9 == false then
        wait(1)

        dead = true

        loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
            Title = 'Death Of Night',
            Desc = 'The time has come...',
            Reason = 'Encounter Dread.',
            Image = 'rbxassetid://149307260',
        })
    end
end)()

local u10 = false

coroutine.wrap(function()
    while true do
        while true do
            wait(800)

            if workspace.Ambience_Seek.Playing ~= true and workspace.Ambience_Figure.Playing ~= true then
                break
            end

            print('Entity will not spawn')
        end

        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/check78/Entities/main/blunt.txt'))()

        if u10 == false then
            wait(1)

            u10 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'Dont Blink Your Eyes',
                Desc = 'Red light, green light!',
                Reason = 'Encounter Blink.',
                Image = 'https://github.com/check78/worldcuuuup/blob/main/Blink.png?raw=true',
            })
        end
    end
end)()

local u11 = false

coroutine.wrap(function()
    while true do
        repeat
            wait(math.random(95, 290))
        until workspace:FindFirstChild('SeekMoving') == nil

        loadstring(game:HttpGet('https://pastebin.com/raw/HnGPaGKN'))()

        if u11 == false then
            wait(1)

            u11 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'Call Of The Flame',
                Desc = 'Its cold here.',
                Reason = 'Encounter Blaze.',
                Image = 'rbxassetid://3',
            })
        end
    end
end)()

local u12 = false

coroutine.wrap(function()
    while true do
        while true do
            wait(540)

            if workspace.Ambience_Seek.Playing ~= true and workspace.Ambience_Figure.Playing ~= true then
                break
            end

            print('Entity will not spawn')
        end

        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        loadstring(game:HttpGet('https://pastebin.com/raw/Khcc1a60'))()

        if u12 == false then
            wait(1)

            u12 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'Lack Of Looking',
                Desc = 'Hey! Look at me!',
                Reason = 'Encounter Noise.',
                Image = 'rbxassetid://10969362017',
            })
        end
    end
end)()

local u13 = false

coroutine.wrap(function()
    while true do
        while true do
            wait(182)

            if workspace.Ambience_Seek.Playing ~= true and workspace.Ambience_Figure.Playing ~= true then
                break
            end

            print('Entity will not spawn')
        end

        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        loadstring(game:HttpGet('https://pastebin.com/raw/2jGDebMa'))()

        if u13 == false then
            wait(1)

            u13 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'Unexpected Disaster',
                Desc = 'Hide or you will suffer.',
                Reason = 'Encounter Struggle.',
                Image = 'https://github.com/Potato032/Entt/blob/main/itisreal.png?raw=true',
            })
        end
    end
end)()

local u14 = false

coroutine.wrap(function()
    while true do
        while true do
            wait(772)

            if workspace.Ambience_Seek.Playing ~= true and workspace.Ambience_Figure.Playing ~= true then
                break
            end

            print('Entity will not spawn')
        end

        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        loadstring(game:HttpGet('https://pastebin.com/raw/hkDB3Xk9'))()

        if u14 == false then
            wait(1)

            u14 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'Illusion',
                Desc = 'Now I need glasses.',
                Reason = 'Encounter Delusion.',
                Image = 'rbxassetid://12812986785',
            })
        end
    end
end)()

local u15 = false

coroutine.wrap(function()
    wait(1300)

    if workspace.Ambience_Seek.Playing == true or workspace.Ambience_Figure.Playing == true then
        print('Entity will not spawn')
    else
        loadstring(game:HttpGet('https://pastebin.com/raw/SfuSXLr2'))()

        if u15 == false then
            wait(1)

            u15 = true

            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                Title = 'You Dont Know',
                Desc = 'What is this?',
                Reason = 'Encounter Moron.',
                Image = 'rbxassetid://4',
            })
        end
    end
end)()
loadstring(game:HttpGet('https://pastefy.ga/BUuzQZDP/raw'))()

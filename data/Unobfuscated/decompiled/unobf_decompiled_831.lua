
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/turtle'))()
local v2 = v1:Window('\u{fffd}\u{644}\u{648}\u{627}\u{62c}\u{647}\u{629} \u{648}\u{627}\u{644}\u{633}\u{643}\u{631}\u{628}\u{62a}\u{627}\u{62a}')
local v3 = v1:Window('(\u{62a}\u{62e}\u{631}\u{64a}\u{628}) \u{627}\u{644}\u{627}\u{633}\u{62a}\u{647}\u{62f}\u{627}\u{641}')

v2:Label('\u{fffd}\u{648}\u{627}\u{645}\u{631}', Color3.fromRGB(127, 143, 166))
v2:Toggle('\u{fffd}\u{644}\u{62a}\u{62c}\u{633}\u{633} \u{639}\u{644}\u{649} \u{627}\u{644}\u{631}\u{633}\u{627}\u{626}\u{644}', false, function(p4)
    Config = {
        enabled = p4,
        spyOnMyself = false,
        public = false,
        publicItalics = true,
    }
    PrivateProperties = {
        Color = Color3.fromRGB(0, 255, 255),
        Font = Enum.Font.SourceSansBold,
        TextSize = 20,
    }

    local _StarterGui = game:GetService('StarterGui')
    local _Players = game:GetService('Players')
    local _LocalPlayer = _Players.LocalPlayer
    local _SayMessageRequest = game:GetService('ReplicatedStorage'):WaitForChild('DefaultChatSystemChatEvents'):WaitForChild('SayMessageRequest')
    local _OnMessageDoneFiltering = game:GetService('ReplicatedStorage'):WaitForChild('DefaultChatSystemChatEvents'):WaitForChild('OnMessageDoneFiltering')
    local u10 = (_G.chatSpyInstance or 0) + 1

    _G.chatSpyInstance = u10

    local function u19(p11, p12)
        if _G.chatSpyInstance == u10 then
            if p11 ~= _LocalPlayer or p12:lower():sub(1, 4) ~= '/spy' then
                if Config.enabled and (Config.spyOnMyself == true or p11 ~= _LocalPlayer) then
                    local u13 = p12:gsub('[\n\r]', ''):gsub('\t', ' '):gsub('[ ]+', ' ')
                    local u14 = true
                    local v18 = _OnMessageDoneFiltering.OnClientEvent:Connect(function(p15, p16)
                        if p15.SpeakerUserId == p11.UserId then
                            local v17 = u13

                            if p15.Message == v17:sub(#u13 - #p15.Message + 1) and (p16 == 'All' or p16 == 'Team' and (Config.public == false and _Players[p15.FromSpeaker].Team == _LocalPlayer.Team)) then
                                u14 = false
                            end
                        end
                    end)

                    wait(1)
                    v18:Disconnect()

                    if u14 and Config.enabled then
                        if Config.public then
                            _SayMessageRequest:FireServer((Config.publicItalics and '/me ' or '') .. '{SPY} [' .. p11.Name .. ']: ' .. u13, 'All')
                        else
                            PrivateProperties.Text = '{SPY} [' .. p11.Name .. ']: ' .. u13

                            _StarterGui:SetCore('ChatMakeSystemMessage', PrivateProperties)
                        end
                    end
                end
            else
                Config.enabled = not Config.enabled

                wait(0.3)

                PrivateProperties.Text = '{SPY ' .. (Config.enabled and 'EN' or 'DIS') .. 'ABLED}'

                _StarterGui:SetCore('ChatMakeSystemMessage', PrivateProperties)
            end
        end
    end

    local v20, v21, v22 = ipairs(_Players:GetPlayers())

    while true do
        local u23

        v22, u23 = v20(v21, v22)

        if v22 == nil then
            break
        end

        u23.Chatted:Connect(function(p24)
            u19(u23, p24)
        end)
    end

    _Players.PlayerAdded:Connect(function(p25)
        p25.Chatted:Connect(function(p26)
            u19(p25, p26)
        end)
    end)

    PrivateProperties.Text = '{SPY ' .. (Config.enabled and 'EN' or 'DIS') .. 'ABLED}'

    _StarterGui:SetCore('ChatMakeSystemMessage', PrivateProperties)

    local _Frame = _LocalPlayer.PlayerGui.Chat.Frame

    _Frame.ChatChannelParentFrame.Visible = true
    _Frame.ChatBarParentFrame.Position = _Frame.ChatChannelParentFrame.Position + UDim2.new(UDim.new(), _Frame.ChatChannelParentFrame.Size.Y)
end)
v2:Toggle('\u{fffd}\u{635}\u{648}\u{627}\u{62a} \u{645}\u{632}\u{639}\u{62c}\u{629}', false, function(p28)
    _G.sound = p28
    game:GetService('ReplicatedStorage').HDAdminClient.Audio.Sizzle.Playing = p28
    game:GetService('ReplicatedStorage').HDAdminClient.Audio.Sizzle2.Playing = p28

    local v29 = 0

    while _G.sound do
        v29 = v29 + 1

        task.wait(0)
        warn(v29)

        if v29 >= 200 then
            wait(1)

            v29 = 0
        else
            spawn(function()
                game:GetService('ReplicatedStorage').HDAdminClient.Audio.Oof:Play()
            end)
        end
    end
end)
v2:Toggle('\u{fffd}\u{62a}\u{645} \u{627}\u{644}\u{627}\u{635}\u{648}\u{627}\u{62a} \u{627}\u{644}\u{645}\u{632}\u{639}\u{62c}\u{629}', false, function(p30)
    if p30 then
        game:GetService('ReplicatedStorage').HDAdminClient.Audio.Sizzle.Volume = 0
        game:GetService('ReplicatedStorage').HDAdminClient.Audio.Sizzle2.Volume = 0
        game:GetService('ReplicatedStorage').HDAdminClient.Audio.Oof.Volume = 0
    else
        game:GetService('ReplicatedStorage').HDAdminClient.Audio.Sizzle.Volume = 0.4
        game:GetService('ReplicatedStorage').HDAdminClient.Audio.Sizzle2.Volume = 0.4
        game:GetService('ReplicatedStorage').HDAdminClient.Audio.Oof.Volume = 10
    end
end)
v2:Button('\u{fffd}\u{627}\u{646}\u{629} \u{627}\u{631}\u{633}\u{627}\u{644} \u{627}\u{644}\u{627}\u{648}\u{627}\u{645}\u{631} \u{627}\u{644}\u{62e}\u{641}\u{64a}\u{629}', function()
    if game:GetService('Players').LocalPlayer.PlayerGui.HDAdminGUIs.CmdBar.Visible then
        game:GetService('Players').LocalPlayer.PlayerGui.HDAdminGUIs.CmdBar.Visible = false
    else
        game:GetService('Players').LocalPlayer.PlayerGui.HDAdminGUIs.CmdBar.Visible = true
    end
end)
v2:Button('infinite Yield', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)
v2:Label('\u{fffd}\u{644}\u{62a}\u{646}\u{642}\u{644}\u{627}\u{62a}', Color3.fromRGB(127, 143, 166))

function to(p31)
    game.Players.LocalPlayer.Character.Humanoid.Sit = false

    wait()

    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(p31)
end

v2:Dropdown('\u{fffd}\u{644}\u{627}\u{645}\u{627}\u{643}\u{646}', {
    '\u{fffd}\u{644}\u{62c}\u{628}\u{644}',
    '\u{fffd}\u{644}\u{628}\u{64a}\u{643}',
    '\u{fffd}\u{644}\u{628}\u{64a}\u{62a}',
    '\u{fffd}\u{644}\u{645}\u{644}\u{639}\u{628}',
}, function(p32)
    if p32 == '\u{fffd}\u{644}\u{62c}\u{628}\u{644}' then
        poso = Vector3.new(1289, 105, 18)
    elseif p32 == '\u{fffd}\u{644}\u{628}\u{64a}\u{643}' then
        poso = Vector3.new(1760, 20, 573)
    elseif p32 == '\u{fffd}\u{644}\u{645}\u{644}\u{639}\u{628}' then
        poso = Vector3.new(1355, 24, 548)
    elseif p32 == '\u{fffd}\u{644}\u{628}\u{64a}\u{62a}' then
        poso = Vector3.new(1178, 25, 430)
    end

    wait()
    to(poso)
end)
v2:Box('\u{fffd}\u{644}\u{62a}\u{646}\u{642}\u{644} \u{627}\u{644}\u{649} \u{644}\u{627}\u{639}\u{628}', function(p33, p34)
    if p34 then
        local v35, v36, v37 = ipairs(game.Players:GetPlayers())
        local v38 = nil

        while true do
            local v39

            v37, v39 = v35(v36, v37)

            if v37 == nil then
                v39 = v38

                break
            end
            if v39.Name:lower():sub(1, #p33) == p33:lower() or v39.DisplayName:lower():sub(1, #p33) == p33:lower() then
                break
            end
        end

        to(v39.Character.HumanoidRootPart.Position)
    end
end)
v2:Dropdown('\u{fffd}\u{644}\u{62a}\u{646}\u{642}\u{644} \u{627}\u{644}\u{649} \u{633}\u{64a}\u{627}\u{631}\u{629}', {
    '\u{fffd}\u{627}\u{645}\u{631}\u{64a} \u{642}\u{62f}\u{64a}\u{645}\u{629}',
    '\u{fffd}\u{627}\u{645}\u{631}\u{64a} \u{62c}\u{62f}\u{64a}\u{62f}\u{629}',
    '\u{fffd}\u{641}\u{644}\u{648}\u{646}',
    '\u{fffd}\u{64a}\u{628}',
}, function(p40)
    pcall(function()
        if p40 ~= '\u{fffd}\u{641}\u{644}\u{648}\u{646}' then
            if p40 ~= '\u{fffd}\u{627}\u{645}\u{631}\u{64a} \u{62c}\u{62f}\u{64a}\u{62f}\u{629}' then
                if p40 ~= '\u{fffd}\u{64a}\u{628}' then
                    if p40 == '\u{fffd}\u{627}\u{645}\u{631}\u{64a} \u{642}\u{62f}\u{64a}\u{645}\u{629}' then
                        to(workspace['2008 camry'].DriveSeat.Position)
                    end
                else
                    to(workspace['2018 Jeep'].DriveSeat.Position)
                end
            else
                to(workspace['camry 1'].DriveSeat.Position)
            end
        else
            to(workspace.avalon.DriveSeat.Position)
        end
    end)
end)
v2:Label('\u{fffd}\u{644}\u{627}\u{639}\u{628}', Color3.fromRGB(127, 143, 166))
v2:Toggle('\u{fffd}\u{636}\u{627}\u{62f} \u{62a}\u{62e}\u{631}\u{64a}\u{628} (\u{62a}\u{642}\u{631}\u{64a}\u{628}\u{627})', false, function(p41)
    _G.Saddam = p41

    while _G.Saddam do
        wait()
        pcall(function()
            if game.Players.LocalPlayer.Character.Humanoid.WalkSpeed < 16 or game.Players.LocalPlayer.Character.Humanoid.JumpPower < 50 then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 50
            end

            game.Players.LocalPlayer.Character.Humanoid.Sit = false

            local v42, v43, v44 = ipairs(game.Players.LocalPlayer.Character:GetChildren())

            while true do
                local u45

                v44, u45 = v42(v43, v44)

                if v44 == nil then
                    break
                end

                pcall(function()
                    u45.Anchored = false
                end)
            end
        end)
    end
end)

function play(p46)
    game:GetService('ReplicatedStorage'):WaitForChild('HDAdminClient'):WaitForChild('Signals'):WaitForChild('RequestCommand'):InvokeServer(unpack({p46}))
end

local u47 = 25

local function u57()
    local _LocalPlayer2 = game.Players.LocalPlayer
    local _Character = _LocalPlayer2.Character

    if _Character then
        local _Position = _Character.HumanoidRootPart.Position
        local v51, v52, v53 = pairs(game.Players:GetPlayers())
        local v54 = {}

        while true do
            local v55

            v53, v55 = v51(v52, v53)

            if v53 == nil then
                break
            end
            if v55 ~= _LocalPlayer2 then
                local _Character2 = v55.Character

                if _Character2 and (_Character2:FindFirstChild('HumanoidRootPart') and (_Position - _Character2.HumanoidRootPart.Position).Magnitude <= u47) then
                    table.insert(v54, v55.Name)
                end
            end
        end

        if #v54 > 0 then
            return v54
        end

        print('No players nearby.')
    end
end

v3:Box('\u{fffd}\u{644}\u{627}\u{633}\u{645}', function(p58, p59)
    if p59 then
        local v60, v61, v62 = ipairs(game.Players:GetPlayers())

        while true do
            local v63

            v62, v63 = v60(v61, v62)

            if v62 == nil then
                break
            end
            if v63.Name:lower():sub(1, #p58) == p58:lower() or v63.DisplayName:lower():sub(1, #p58) == p58:lower() then
                getgenv().mann = v63.Name

                break
            end
        end
    end
end)
v3:Button('\u{fffd}\u{639}\u{637}\u{627}\u{621} \u{637}\u{64a}\u{631}\u{627}\u{646}', function()
    play(';fly ' .. getgenv().mann .. ' 25')
end)
v3:Button('\u{fffd}\u{639}\u{627}\u{642}\u{629} \u{627}\u{644}\u{62d}\u{631}\u{643}\u{647}', function()
    play(';fly ' .. getgenv().mann .. ' -1')
end)
v3:Button('\u{fffd}\u{643}\u{646} \u{639}\u{64a}\u{628}', function()
    play(';char ' .. getgenv().mann .. ' i_VR7')
end)
v3:Button('\u{fffd}\u{633}\u{645} \u{645}\u{634}\u{639}', function()
    play(';Neon ' .. getgenv().mann)
end)
v3:Button('\u{fffd}\u{64a}\u{633}\u{64a}\u{62a}', function()
    play(';re ' .. getgenv().mann)
end)
v3:Button('\u{fffd}\u{635}\u{641}\u{64a}\u{631} \u{627}\u{644}\u{633}\u{631}\u{639}\u{629}', function()
    play(';ws ' .. getgenv().mann .. ' -1')
end)
v3:Button('\u{fffd}\u{635}\u{641}\u{64a}\u{631} \u{627}\u{644}\u{642}\u{641}\u{632}', function()
    play(';JumpPower ' .. getgenv().mann .. ' -1')
end)
v3:Button('\u{fffd}\u{641}\u{635}\u{64a}\u{62e}', function()
    play(';ref ' .. getgenv().mann)
end)
v3:Button('\u{fffd}\u{62c}\u{644}\u{64a}\u{633}', function()
    play(';Sit ' .. getgenv().mann)
end)
v3:Button('\u{fffd}\u{636}\u{62e}\u{64a}\u{645}', function()
    play(';fat ' .. getgenv().mann)
end)
v3:Button('\u{fffd}\u{646}\u{62d}\u{64a}\u{641}', function()
    play(';thin ' .. getgenv().mann)
end)
v3:Button('\u{fffd}\u{62c}\u{645} \u{643}\u{628}\u{64a}\u{631}', function()
    play(';Size ' .. getgenv().mann .. ' 3')
end)
v3:Button('\u{fffd}\u{62c}\u{645} \u{635}\u{63a}\u{64a}\u{631}', function()
    play(';Size ' .. getgenv().mann .. ' -1')
end)
v3:Button('\u{fffd}\u{62c}\u{645} \u{637}\u{628}\u{64a}\u{639}\u{64a}', function()
    play(';Size ' .. getgenv().mann .. ' 1')
end)
v3:Dropdown('\u{fffd}\u{648}\u{627}\u{645}\u{631} \u{639}\u{644}\u{649} \u{627}\u{644}\u{642}\u{631}\u{64a}\u{628}\u{64a}\u{646}', {
    '\u{fffd}\u{64a}\u{633}\u{64a}\u{62a}',
    '\u{fffd}\u{643}\u{646} \u{639}\u{64a}\u{628}',
    '\u{fffd}\u{643}\u{628}\u{64a}\u{631}',
    '\u{fffd}\u{639}\u{644}\u{64a}\u{642}',
}, function(p64)
    pcall(function()
        if p64 ~= '\u{fffd}\u{643}\u{646} \u{639}\u{64a}\u{628}' then
            if p64 ~= '\u{fffd}\u{643}\u{628}\u{64a}\u{631}' then
                if p64 ~= '\u{fffd}\u{639}\u{644}\u{64a}\u{642}' then
                    if p64 == '\u{fffd}\u{64a}\u{633}\u{64a}\u{62a}' then
                        local v65, v66, v67 = ipairs(u57())

                        while true do
                            local v68

                            v67, v68 = v65(v66, v67)

                            if v67 == nil then
                                break
                            end

                            task.wait(0.01)
                            play(';re ' .. v68)
                        end
                    end
                else
                    local v69, v70, v71 = ipairs(u57())

                    while true do
                        local v72

                        v71, v72 = v69(v70, v71)

                        if v71 == nil then
                            break
                        end

                        task.wait(0.01)
                        play(';fly ' .. v72 .. ' Nan')
                    end
                end
            else
                local v73, v74, v75 = ipairs(u57())

                while true do
                    local v76

                    v75, v76 = v73(v74, v75)

                    if v75 == nil then
                        break
                    end

                    task.wait(0.01)
                    play(';Size ' .. v76 .. ' 3')
                end
            end
        else
            local v77, v78, v79 = ipairs(u57())

            while true do
                local v80

                v79, v80 = v77(v78, v79)

                if v79 == nil then
                    break
                end

                task.wait(0.01)
                play(';char ' .. v80 .. ' i_VR7')
            end
        end
    end)
end)
v3:Toggle('\u{fffd}\u{62e}\u{631}\u{64a}\u{628}', false, function(p81)
    _G.t5 = p81

    while _G.t5 do
        pcall(function()
            if game.Players[getgenv().mann].Character.Head.Size.X > 0.1 then
                play(';Size ' .. getgenv().mann .. ' -1')
            else
                play(';Size ' .. getgenv().mann .. ' 3')
                play(';Shine ' .. getgenv().mann)
            end

            play(';fly ' .. getgenv().mann .. ' -1')
        end)
        wait(3)
    end
end)
loadstring(game:HttpGet('https://raw.githubusercontent.com/hussain1323232234/My-Scripts/main/test'))()

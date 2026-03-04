
repeat
    wait()
until game:GetService('Players').LocalPlayer:WaitForChild('ReplicatedData'):WaitForChild('inventory')

if getgenv().LoadedUI ~= true then
    getgenv().LoadedUI = true

    task.spawn(function()
        loadstring(game:HttpGet('https://sirius.menu/rayfield'))():CreateWindow({
            Name = 'Jujutsu Infinite - Hub',
            LoadingTitle = 'Loading..',
            LoadingSubtitle = 'Jujutsu Infinite - Hub',
            Theme = 'Default',
            DisableRayfieldPrompts = false,
            DisableBuildWarnings = false,
            ConfigurationSaving = {
                Enabled = true,
                FolderName = nil,
                FileName = 'nil',
            },
            Discord = {
                Enabled = false,
                Invite = 'noinvitelink',
                RememberJoins = true,
            },
            KeySystem = false,
            KeySettings = {
                Title = 'Untitled',
                Subtitle = 'Key System',
                Note = 'No method of obtaining the key is provided',
                FileName = 'Key',
                SaveKey = true,
                GrabKeyFromSite = false,
                Key = {
                    'Hello',
                },
            },
        }):CreateTab('Loading..', 4483362458)
        game.ReplicatedStorage.Remotes.Server.Data.Sell:InvokeServer(unpack({
            'Fortune Gourd',
            1,
        }))
        game.ReplicatedStorage.Remotes.Server.Data.RedeemCode:InvokeServer(unpack({
            'SHUTDOWN_SRRY',
        }))

        local v1 = {
            {
                type = 'Capture',
                set = 'Shijo Town Set',
                rewards = {
                    essence = 2,
                    cash = 538,
                    exp = 15,
                    chestMeter = 55,
                },
                rewardsText = '$538 | 15 EXP | 2 Mission Essence',
                difficulty = 2,
                title = 'Capture',
                level = 1,
                subtitle = 'a point',
                grade = 'Non Sorcerer',
            },
        }

        game.ReplicatedStorage.Remotes.Server.Data.AcceptQuest:InvokeServer(unpack(v1))
        game.ReplicatedStorage.Remotes.Server.Data.CancelQuest:FireServer()
        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Server'):WaitForChild('Combat'):WaitForChild('ChangeWeapon'):FireServer(unpack({
            'Fists',
        }))
        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Server'):WaitForChild('Combat'):WaitForChild('ClearVelocitiesOnServer'):FireServer(unpack({true}))
    end)
end

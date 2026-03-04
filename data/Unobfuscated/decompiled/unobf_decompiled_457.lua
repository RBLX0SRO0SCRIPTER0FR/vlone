
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer

game:GetService('RunService')
game:GetService('HttpService')
game:GetService('UserInputService')

local _ReplicatedStorage = game:GetService('ReplicatedStorage')

game:GetService('Debris')

local _GrabEvents = _ReplicatedStorage:WaitForChild('GrabEvents')

_ReplicatedStorage:WaitForChild('CharacterEvents')
_ReplicatedStorage:WaitForChild('MenuToys')
_GrabEvents:WaitForChild('SetNetworkOwner')
game:GetService('StarterGui')

if not (_Players.LocalPlayer or _Players:GetPropertyChangedSignal('LocalPlayer'):Wait()) then
    local _ = _Players.LocalPlayer
end

_ReplicatedStorage:WaitForChild('CharacterEvents'):FindFirstChild('RagdollRemote')

local _ = workspace.CurrentCamera

if not _LocalPlayer.Character then
    _LocalPlayer.CharacterAdded:Wait()
end

workspace:FindFirstChild(_LocalPlayer.Name .. 'SpawnedInToys')

local _ = _Players.LocalPlayer

game:GetService('UserInputService')
game:GetService('Workspace');

(_G or {}).BlobmanDelay = 5e-8

game:GetService('HttpService')

local u5 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Jeffepicy/OrionGod/refs/heads/main/CosmicOrion', true))()

u5:MakeNotification({
    Name = 'Welcome to Cosmic Hub!',
    Content = 'You\u{2019}re Whitelisted! wink wink',
    Image = 'rbxassetid://4483345998',
    Time = 20,
})

local v6 = u5:MakeWindow({
    Name = 'Cosmic Hub | Key System',
    HidePremium = false,
    SaveConfig = false,
    IntroEnabled = false,
})
local u7 = 'https://raw.githubusercontent.com/Jeffepicy/key/refs/heads/main/keyyyyyy'
local u8 = 'https://raw.githubusercontent.com/lmaolmaowsg/STOP/refs/heads/main/Keeeeeepgoing'
local v9, v10 = pcall(function()
    return game:HttpGet(u7)
end)

if v9 then
    local _S = v10:match('%S+')
    local v12 = v6:MakeTab({
        Name = 'Key System',
        Icon = 'rbxassetid://7734053499',
        PremiumOnly = false,
    })

    v12:AddTextbox({
        Name = 'Enter Key Below',
        Default = '',
        TextDisappear = true,
        Callback = function(p13)
            if p13 ~= _S then
                u5:MakeNotification({
                    Name = 'Wrong Key!',
                    Content = 'The key you entered is invalid!',
                    Image = 'rbxassetid://7733964640',
                    Time = 5,
                })
            else
                u5:MakeNotification({
                    Name = 'Correct Key!',
                    Content = 'Loading CosmicHub...',
                    Image = 'rbxassetid://7734053499',
                    Time = 5,
                })
                task.wait(1)
                u5:Destroy()
                loadstring(game:HttpGet(u8, true))()
            end
        end,
    })
    v12:AddButton({
        Name = 'Discord Server',
        Callback = function()
            setclipboard('https://discord.gg/mzkKQhyNqv')
            u5:MakeNotification({
                Name = 'Copied!',
                Content = 'Discord link has been copied to your clipboard.',
                Image = 'rbxassetid://4483345998',
                Time = 3,
            })
        end,
    })
    v12:AddButton({
        Name = 'Key Link',
        Callback = function()
            setclipboard('https://link-center.net/1409701/QenQqtrX9aPF')
            u5:MakeNotification({
                Name = 'Copied!',
                Content = 'Key link has been copied to your clipboard.',
                Image = 'rbxassetid://4483345998',
                Time = 3,
            })
        end,
    })
    u5:Init()
else
    u5:MakeNotification({
        Name = 'Error!',
        Content = 'Failed to fetch Key. Try again later',
        Image = 'rbxassetid://7733964640',
        Time = 5,
    })
end

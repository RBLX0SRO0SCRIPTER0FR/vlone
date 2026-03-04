
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()
local v2 = u1
local v3 = u1.MakeWindow(v2, {
    Name = 'Tower Defense Rng N-Word hub',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'OrionTest',
})
local v4 = v3:MakeTab({
    Name = 'PLZ',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v4:AddSection({
    Name = 'Join my discord for updates (PLS BRO)',
})
v4:AddButton({
    Name = 'Copy discord invite!',
    Callback = function()
        setclipboard('https://discord.gg/N3KYVvPY9F')
    end,
})

local v5 = u1

u1.MakeNotification(v5, {
    Name = 'Welcome broke boi boi!',
    Content = 'Welcome to N-word hub!made by flopav2_56579!',
    Image = 'rbxassetid://4483345998',
    Time = 20,
})

local v6 = v3:MakeTab({
    Name = 'Main',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v6:AddLabel('Thanks to Lost Star for help')
v6:AddSection({
    Name = 'Main',
})
v6:AddButton({
    Name = 'Farm everything',
    Callback = function()
        local _TweenService = game:GetService('TweenService')

        local function v13(p8, p9)
            local _LocalPlayer = game.Players.LocalPlayer
            local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

            if _HumanoidRootPart then
                local v12 = _TweenService:Create(_HumanoidRootPart, TweenInfo.new(p9, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    CFrame = CFrame.new(p8),
                })

                v12:Play()
                v12.Completed:Wait()
            end
        end

        local v14 = {
            'wooden',
            'Golden',
            'diamond',
            'radioctive',
            'amethyst',
            'coinPotion',
            'luckPotion',
            'ultraLuckPotion',
            'onyx',
            'ruby',
            'cosmicWish',
        }
        local v15, v16, v17 = ipairs(workspace:GetChildren())

        if table.find(v14, v18.Name) and (v18:IsA('Model') and v18.PrimaryPart) then
            v13(v18.PrimaryPart.Position, 0.5)
        end

        local v18

        v17, v18 = v15(v16, v17)

        if v17 ~= nil then
        else
        end

        task.wait(0.3)
    end,
})
v6:AddButton({
    Name = 'Fastroll',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('_NetworkServiceContainer'):WaitForChild('SettingsService'):FireServer(unpack({
            'set',
            'fastRoll',
            true,
        }))
    end,
})

local v19 = v3:MakeTab({
    Name = 'Info',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v19:AddSection({
    Name = 'Info',
})
v19:AddLabel('Version:1.0.1')
v19:AddButton({
    Name = 'Print executor name',
    Callback = function()
        local v20 = identifyexecutor()

        print('', v20)
        u1:MakeNotification({
            Name = 'Your executer name:',
            Content = '' .. v20,
            Image = 'rbxassetid://4483345998',
            Time = 10,
        })
    end,
})
v19:AddButton({
    Name = 'Copy discord invite!',
    Callback = function()
        setclipboard('https://discord.gg/N3KYVvPY9F')
    end,
})
v19:AddLabel('Tested and working on executors:Xeno,Solara,Zorara,Wave,Delta.')
v19:AddLabel('Made by flopav2_56579 Thanks for help to:Lost Star')

local v21 = u1

u1.Init(v21)

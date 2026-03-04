
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/ui/xrer_mstudio45.lua'))()

v1.New({
    ApplicationName = 'NSHUB',
    Name = 'NS HUB KEY SYSTEM',
    Info = 'Tap Get Key and Copy it or Buy Premium',
    DiscordInvite = 'https://discord.gg/ZkptAdmFDg',
})

repeat
    task.wait()
until v1.Finished() or v1.Closed

if v1.Finished() and v1.Closed == false then
    print('Key verified, can load script')

    local u2 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
    local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
    local v4 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
    local v5 = u2
    local v6 = u2.CreateWindow(v5, {
        Title = 'Dungeon Only | NS HUB | Blade Ball',
        SubTitle = '',
        TabWidth = 110,
        Size = UDim2.fromOffset(400, 300),
        Acrylic = true,
        Theme = 'Amethyst',
        MinimizeKey = Enum.KeyCode.LeftControl,
    })
    local v7 = {
        Main = v6:AddTab({
            Title = 'Auto Farm',
            Icon = 'swords',
        }),
        Settings = v6:AddTab({
            Title = 'Settings',
            Icon = 'settings',
        }),
    }
    local _Options = u2.Options
    local v9 = u2

    u2.Notify(v9, {
        Title = 'Notification',
        Content = 'This is a notification',
        SubContent = 'SubContent',
        Duration = 5,
    })

    local _MyToggle = v7.Main:AddToggle('MyToggle', {
        Title = 'Auto Parry + Farm',
        Default = false,
    })

    local function v12()
        while _MyToggle.Value do
            local v11 = {
                CFrame.new(-306.8179626464844, 12.787284851074219, -765.0482177734375, 0.8867174386978149, 0.2847749590873718, -0.3641914129257202, 0, 0.7877614498138428, 0.6159803867340088, 0.4623117446899414, -0.5462005734443665, 0.6985218524932861),
                CFrame.new(-306.6848449707031, 12.692590713500977, -765.0384521484375, -0.07311088591814041, 0.5770319104194641, -0.8134426474571228, 0, 0.8156253695487976, 0.5785803198814392, 0.9973238110542297, 0.0423005186021328, -0.0596310980618),
                false,
            }

            game:GetService('SocialService'):WaitForChild([[







]]):FireServer(unpack(v11))
            print('Toggle changed:', _Options.MyToggle.Value)
            wait()
        end
    end

    local v13 = _MyToggle

    _MyToggle.OnChanged(v13, v12)
    v12()

    local u14 = true
    local u15 = false
    local _RunService = game:GetService('RunService')

    local function u25()
        local _huge = math.huge
        local _Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
        local v19, v20, v21 = pairs(game.Workspace.Alive:GetChildren())
        local v22 = nil

        while true do
            local v23

            v21, v23 = v19(v20, v21)

            if v21 == nil then
                break
            end
            if v23:IsA('Model') and (v23:FindFirstChild('HumanoidRootPart') and v23 ~= game.Players.LocalPlayer.Character) then
                local _magnitude = (v23.HumanoidRootPart.Position - _Position).magnitude

                if _magnitude < _huge then
                    v22 = v23
                    _huge = _magnitude
                end
            end
        end

        return v22
    end
    local function u30(p26)
        if p26 and not p26:IsA('Player') then
            local _HumanoidRootPart = game.Players.LocalPlayer.Character.HumanoidRootPart
            local v28 = Vector3.new(0, 30, 0)
            local v29 = CFrame.Angles(math.rad(-80), 0, 0)

            _HumanoidRootPart.CFrame = CFrame.new(p26.HumanoidRootPart.Position + v28) * v29
        end
    end
    local function u31()
        if u14 and u15 then
            u30((u25()))
        end
    end

    local u32 = _RunService.Heartbeat:Connect(function()
        u31()
    end)

    local function u33()
        if u14 and not u15 then
            u15 = true
            u32 = _RunService.Heartbeat:Connect(function()
                u31()
            end)
        end
    end
    local function u34()
        if not u14 and u15 then
            u15 = false

            u32:Disconnect()
        end
    end

    _RunService.Heartbeat:Connect(function()
        u33()
        u34()
    end)
    v7.Main:AddSection('Auto Stats', {})

    local _MyToggle2 = v7.Main:AddToggle('MyToggle', {
        Title = 'Health',
        Default = false,
    })

    local function v36()
        while _MyToggle2.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('_Index'):WaitForChild('sleitnick_net@0.1.0'):WaitForChild('net'):WaitForChild('RF/Dungeons-UseSkillPoints'):InvokeServer(unpack({
                'Health',
                1,
            }))
            print('Toggle changed:', _Options.MyToggle.Value)
            wait()
        end
    end

    local v37 = _MyToggle2

    _MyToggle2.OnChanged(v37, v36)
    v36()

    local _MyToggle3 = v7.Main:AddToggle('MyToggle', {
        Title = 'Ball Damage',
        Default = false,
    })

    local function v39()
        while _MyToggle3.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('_Index'):WaitForChild('sleitnick_net@0.1.0'):WaitForChild('net'):WaitForChild('RF/Dungeons-UseSkillPoints'):InvokeServer(unpack({
                'Ball Damage',
                1,
            }))
            print('Toggle changed:', _Options.MyToggle.Value)
            wait()
        end
    end

    local v40 = _MyToggle3

    _MyToggle3.OnChanged(v40, v39)
    v39()

    local _MyToggle4 = v7.Main:AddToggle('MyToggle', {
        Title = 'Ability Cooldown',
        Default = false,
    })

    local function v42()
        while _MyToggle4.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('_Index'):WaitForChild('sleitnick_net@0.1.0'):WaitForChild('net'):WaitForChild('RF/Dungeons-UseSkillPoints'):InvokeServer(unpack({
                'Ability Cooldown',
                1,
            }))
            print('Toggle changed:', _Options.MyToggle.Value)
            wait()
        end
    end

    local v43 = _MyToggle4

    _MyToggle4.OnChanged(v43, v42)
    v42()

    local _MyToggle5 = v7.Main:AddToggle('MyToggle', {
        Title = 'Player Speed',
        Default = false,
    })

    local function v45()
        while _MyToggle5.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('_Index'):WaitForChild('sleitnick_net@0.1.0'):WaitForChild('net'):WaitForChild('RF/Dungeons-UseSkillPoints'):InvokeServer(unpack({
                'Player Speed',
                1,
            }))
            print('Toggle changed:', _Options.MyToggle.Value)
            wait()
        end
    end

    local v46 = _MyToggle5

    _MyToggle5.OnChanged(v46, v45)
    v45();
    ({
        Main = v6:AddTab({
            Title = 'Note',
            Icon = 'scroll',
        }),
    }).Main:AddParagraph({
        Title = 'Commision',
        Content = 'Want a Custom Script?\n\nDM namelessscripts in Discord.',
    })

    local v47 = {
        Main = v6:AddTab({
            Title = 'Misc',
            Icon = 'book',
        }),
    }
    local _Keybind = v47.Main:AddKeybind('Keybind', {
        Title = 'KeyBind',
        Mode = 'Toggle',
        Default = 'LeftControl',
        Callback = function(p48)
            print('Keybind clicked!', p48)
        end,
        ChangedCallback = function(p49)
            print('Keybind changed!', p49)
        end,
    })
    local v51 = _Keybind

    _Keybind.OnClick(v51, function()
        local v52 = _Keybind

        print('Keybind clicked:', v52:GetState())
    end)

    local v53 = _Keybind

    _Keybind.OnChanged(v53, function()
        print('Keybind changed:', _Keybind.Value)
    end)
    task.spawn(function()
        while true do
            wait(1)

            if _Keybind:GetState() then
                print('Keybind is being held down')
            end
            if u2.Unloaded then
                return
            end
        end
    end)

    local v54 = _Keybind

    _Keybind.SetValue(v54, 'MB2', 'Toggle')

    local _Input = v47.Main:AddInput('Input', {
        Title = 'Input',
        Default = 'Default',
        Placeholder = 'Placeholder',
        Numeric = false,
        Finished = false,
        Callback = function(p55)
            print('Input changed:', p55)
        end,
    })
    local v57 = _Input

    _Input.OnChanged(v57, function()
        print('Input updated:', _Input.Value)
    end)
    v3:SetLibrary(u2)
    v4:SetLibrary(u2)
    v3:IgnoreThemeSettings()
    v3:SetIgnoreIndexes({})
    v4:SetFolder('FluentScriptHub')
    v3:SetFolder('FluentScriptHub/specific-game')
    v4:BuildInterfaceSection(v7.Settings)
    v3:BuildConfigSection(v7.Settings)
    v6:SelectTab(1)

    local v58 = u2

    u2.Notify(v58, {
        Title = 'Fluent',
        Content = 'The script has been loaded.',
        Duration = 8,
    })
    v3:LoadAutoloadConfig()
else
    print('Player closed the GUI.')
end

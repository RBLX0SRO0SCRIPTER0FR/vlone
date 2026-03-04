
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/useranewrff/roblox/main/%E9%BB%91%E9%87%91.lua'))():MakeWindow({
    Name = '\u{5fcd}\u{8005}\u{4f20}\u{5947}<\u{5bfc}\u{7ba1}>',
    HidePremium = false,
    SaveConfig = true,
    IntroText = '\u{539f}\u{795e}\u{542f}\u{52a8}',
    ConfigFolder = '\u{539f}\u{795e}\u{542f}\u{52a8}',
})

game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = '\u{539f}\u{795e}\u{542f}\u{52a8}',
    Text = '\u{539f}\u{795e}\u{542f}\u{52a8}',
    Duration = 5,
})

local v2 = v1:MakeTab({
    Name = '\u{5927}\u{7389}\u{5bfc}\u{5e08}\u{5236}\u{4f5c}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v2:AddParagraph('\u{652f}\u{6301}fluxus,Delta\u{6ce8}\u{5165}\u{5668},\u{66f4}\u{65b0}\u{65f6}\u{95f4}2024.10.3')
v2:AddParagraph('\u{652f}\u{6301}17\u{4e2a}\u{670d}\u{52a1}\u{5668}', '\u{6781}\u{901f}\u{4f20}\u{5947},\u{529b}\u{91cf}\u{4f20}\u{5947},\u{5fcd}\u{8005}\u{4f20}\u{5947},\u{6218}\u{4e89}\u{5927}\u{4ea8},\u{5f3a}\u{58ee}\u{4f20}\u{5947},\u{8d77}\u{91cd}\u{6a21}\u{62df}\u{5668},\u{5403}\u{6389}\u{4e16}\u{754c},\u{8d85}\u{7ea7}\u{5927}\u{529b}\u{58eb}\u{6a21}\u{62df}\u{5668},\u{77ed}\u{4fe1}\u{6a21}\u{62df}\u{5668},\u{9020}\u{8239}\u{5bfb}\u{5b9d},\u{5728}51\u{533a}\u{751f}\u{5b58},\u{6bcf}\u{79d2}\u{8df3}\u{8dc3}\u{52a0}1,\u{5730}\u{677f}\u{662f}\u{7194}\u{5ca9},\u{96ea}\u{4eba}\u{6a21}\u{62df}\u{5668},\u{6cb3}\u{5317}\u{5510}\u{53bf},\u{9910}\u{5385}\u{5927}\u{4ea8}2,\u{9b3c}\u{706d}\u{5c0f}\u{961f}')
v2:AddParagraph('\u{811a}\u{672c}\u{4e3a}\u{514d}\u{8d39}\u{811a}\u{672c}', '\u{8bf7}\u{52ff}\u{62ff}\u{53bb}\u{5708}\u{94b1},\u{5708}\u{94b1}\u{7684}\u{4eba}\u{6211}\u{64cd}\u{4f60}\u{5988}')
v2:AddParagraph('\u{60a8}\u{7684}\u{6ce8}\u{5165}\u{5668}:', ' ' .. identifyexecutor() .. '')
v2:AddParagraph('\u{60a8}\u{5f53}\u{524d}\u{670d}\u{52a1}\u{5668}\u{7684}ID', ' ' .. game.GameId .. '')
v2:AddParagraph('\u{8fd9}\u{6b21}\u{66f4}\u{65b0}\u{6e38}\u{620f}', '\u{529b}\u{91cf}\u{4f20}\u{5947},\u{9020}\u{8239}\u{5bfb}\u{5b9d},\u{589e}\u{52a0}\u{901a}\u{7528}\u{5feb}\u{901f}\u{4e92}\u{52a8},\u{589e}\u{52a0}\u{6ce8}\u{5165}\u{5668}\u{7f51}\u{5740}')

local v3 = v1:MakeTab({
    Name = '\u{516c}\u{544a}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v3:AddButton({
    Name = '\u{590d}\u{5236}\u{5927}\u{7389}\u{5bfc}\u{5e08}QQ\u{7fa4}',
    Callback = function()
        setclipboard('855219798')
    end,
})
v3:AddButton({
    Name = '\u{5927}\u{7389}\u{5bfc}\u{5e08}\u{5feb}\u{624b}\u{53f7}',
    Callback = function()
        setclipboard('dayundaoshiyyds')
    end,
})
v3:AddButton({
    Name = '\u{5927}\u{7389}\u{5bfc}\u{5e08}\u{54d4}\u{54e9}\u{54d4}\u{54e9}\u{540d}\u{5b57}\u{548c}UID',
    Callback = function()
        setclipboard('\u{4e2d}\u{56fd}\u{7684}kun,UID:3493083681393072')
    end,
})

local v4 = v1:MakeTab({
    Name = 'PC\u{548c}\u{624b}\u{673a}\u{6ce8}\u{5165}\u{5668}\u{7f51}\u{5740}(\u{8fdb}\u{4e0d}\u{53bb}\u{5c31}\u{5f00}vpn)',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v4:AddButton({
    Name = 'solara',
    Callback = function()
        setclipboard('getsolara.dev')
    end,
})
v4:AddButton({
    Name = 'scythex',
    Callback = function()
        setclipboard('https://scythex.lol')
    end,
})
v4:AddButton({
    Name = 'celery',
    Callback = function()
        setclipboard('celery.zip')
    end,
})
v4:AddSection({
    Name = '\u{4ee5}\u{4e0b}\u{662f}\u{624b}\u{673a}\u{6ce8}\u{5165}\u{5668}\u{2193}',
})
v4:AddButton({
    Name = 'fluxus',
    Callback = function()
        setclipboard('https://fluxteam.cc')
    end,
})
v4:AddButton({
    Name = 'vage',
    Callback = function()
        setclipboard('VegaX.gg')
    end,
})
v4:AddButton({
    Name = 'Arceus x(\u{963f}\u{5c14}\u{5b99}\u{65af})',
    Callback = function()
        setclipboard('https://spdmteam.com')
    end,
})
v4:AddButton({
    Name = 'Delta(\u{5fcd}\u{8005})',
    Callback = function()
        setclipboard('https://deltaexector.com/')
    end,
})
v4:AddButton({
    Name = 'codex',
    Callback = function()
        setclipboard('https://codex.lol/')
    end,
})

local v5 = v1:MakeTab({
    Name = '\u{901a}\u{7528}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v5:AddSection({
    Name = '\u{4ee5}\u{4e0b}\u{662f}\u{6263}\u{5b57}\u{5bf9}\u{9a82},\u{8fde}\u{7eed}7\u{6761}\u{6d88}\u{606f}\u{8981}\u{51b7}\u{5374}\u{2193}',
})
v5:AddToggle({
    Name = '\u{4e09}\u{5b57}\u{7ecf}',
    Default = false,
    Callback = function(p6)
        if p6 then
            _G.CollectOrbToggle = true

            spawn(function()
                while _G.CollectOrbToggle do
                    local v7, v8, v9 = ipairs({
                        '\u{884c}\u{4e0d}\u{884c}',
                        '\u{522b}\u{6025}\u{773c}',
                        '\u{505c}\u{4e0b}\u{6765}',
                        '\u{52a8}\u{4e0d}\u{52a8}',
                        '\u{5927}\u{4e0d}\u{5927}',
                        '\u{634f}\u{6765}\u{5b50}',
                        '\u{7c89}\u{9c8d}\u{9c7c}',
                    })

                    while true do
                        local v10

                        v9, v10 = v7(v8, v9)

                        if v9 == nil then
                            break
                        end

                        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(unpack({
                            v10,
                            'All',
                        }))
                        wait(1)
                    end
                end
            end)
        else
            _G.CollectOrbToggle = false
        end
    end,
})
v5:AddToggle({
    Name = '\u{6076}\u{4fd7}',
    Default = false,
    Callback = function(p11)
        if p11 then
            _G.CollectOrbToggle = true

            spawn(function()
                while _G.CollectOrbToggle do
                    local v12, v13, v14 = ipairs({
                        '\u{5149}\u{5b97}\u{8000}\u{7956}',
                        '\u{7b11}\u{5f97}\u{6211}\u{809a}\u{5b50}\u{75db}',
                        '\u{8000}\u{6b66}\u{626c}\u{5a01}',
                        '\u{522b}\u{9017}\u{6211}\u{7b11}',
                        '\u{6293}\u{8033}\u{6320}\u{816e}',
                        '\u{5e95}\u{5c42}\u{5165}',
                        '\u{4e95}\u{5e95}\u{4e4b}\u{86d9}',
                    })

                    while true do
                        local v15

                        v14, v15 = v12(v13, v14)

                        if v14 == nil then
                            break
                        end

                        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(unpack({
                            v15,
                            'All',
                        }))
                        wait(1)
                    end
                end
            end)
        else
            _G.CollectOrbToggle = false
        end
    end,
})
v5:AddSection({
    Name = '\u{4ee5}\u{4e0b}\u{662f}\u{901a}\u{7528}\u{2193}',
})
v5:AddSlider({
    Name = '\u{901f}\u{5ea6}',
    Min = 16,
    Max = 200,
    Default = 16,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = '\u{6570}\u{503c}',
    Callback = function(p16)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p16
    end,
})
v5:AddSlider({
    Name = '\u{8df3}\u{8dc3}\u{9ad8}\u{5ea6}',
    Min = 50,
    Max = 200,
    Default = 50,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = '\u{6570}\u{503c}',
    Callback = function(p17)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p17
    end,
})
v5:AddTextbox({
    Name = '\u{8df3}\u{8dc3}\u{9ad8}\u{5ea6}\u{8bbe}\u{7f6e}',
    Default = '',
    TextDisappear = true,
    Callback = function(p18)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p18
    end,
})
v5:AddTextbox({
    Name = '\u{79fb}\u{52a8}\u{901f}\u{5ea6}\u{8bbe}\u{7f6e}',
    Default = '',
    TextDisappear = true,
    Callback = function(p19)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p19
    end,
})
v5:AddTextbox({
    Name = '\u{91cd}\u{529b}\u{8bbe}\u{7f6e}',
    Default = '',
    TextDisappear = true,
    Callback = function(p20)
        game.Workspace.Gravity = p20
    end,
})
v5:AddToggle({
    Name = '\u{591c}\u{89c6}',
    Default = false,
    Callback = function(p21)
        if p21 then
            game.Lighting.Ambient = Color3.new(1, 1, 1)
        else
            game.Lighting.Ambient = Color3.new(0, 0, 0)
        end
    end,
})
v5:AddToggle({
    Name = '\u{7a7f}\u{5899}',
    Default = false,
    Callback = function(p22)
        if p22 then
            Noclip = true
            Stepped = game.RunService.Stepped:Connect(function()
                if Noclip ~= true then
                    Stepped:Disconnect()
                else
                    local v23, v24, v25 = pairs(game.Workspace:GetChildren())

                    while true do
                        local v26

                        v25, v26 = v23(v24, v25)

                        if v25 == nil then
                            break
                        end
                        if v26.Name == game.Players.LocalPlayer.Name then
                            local v27, v28, v29 = pairs(game.Workspace[game.Players.LocalPlayer.Name]:GetChildren())

                            while true do
                                local v30

                                v29, v30 = v27(v28, v29)

                                if v29 == nil then
                                    break
                                end
                                if v30:IsA('BasePart') then
                                    v30.CanCollide = false
                                end
                            end
                        end
                    end
                end
            end)
        else
            Noclip = false
        end
    end,
})
v5:AddButton({
    Name = '\u{6309}\u{94ae}\u{5feb}\u{901f}\u{4e92}\u{52a8}',
    Callback = function()
        game.ProximityPromptService.PromptButtonHoldBegan:Connect(function(p31)
            p31.HoldDuration = 0
        end)
    end,
})
v5:AddButton({
    Name = '\u{98de}\u{884c}v3',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/GLaG6BGf'))()
    end,
})
v5:AddButton({
    Name = '\u{901a}\u{7528}aimbot',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PawsThePaw/Neutron.lua/main/MainSetUp_V1.0.1.txt'))()
    end,
})
v5:AddButton({
    Name = 'infiniteyield',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source', true))()
    end,
})
v5:AddButton({
    Name = '\u{722c}\u{5899}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/zXk4Rq2r'))()
    end,
})
v5:AddButton({
    Name = '\u{70b9}\u{51fb}\u{590d}\u{5236}\u{73b0}\u{5728}\u{4f4d}\u{7f6e}',
    Callback = function()
        setclipboard('CFrame.new(' .. tostring(game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position) .. ')')
    end,
})
v5:AddButton({
    Name = '\u{70b9}\u{51fb}\u{4f20}\u{9001}\u{5de5}\u{5177}',
    Callback = function()
        mouse = game.Players.LocalPlayer:GetMouse()
        tool = Instance.new('Tool')
        tool.RequiresHandle = false
        tool.Name = '[FE] TELEPORT TOOL'

        tool.Activated:connect(function()
            local v32 = mouse.Hit + Vector3.new(0, 2.5, 0)
            local v33 = CFrame.new(v32.X, v32.Y, v32.Z)

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v33
        end)

        tool.Parent = game.Players.LocalPlayer.Backpack
    end,
})
v5:AddButton({
    Name = '\u{5168}\u{56fe}\u{7529}\u{98de}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/0JjNXtgN'))()
    end,
})
v5:AddButton({
    Name = '\u{8303}\u{56f4}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/w5dTQRqr'))()
    end,
})
v5:AddButton({
    Name = '\u{9632}\u{6b62}\u{6389}\u{7ebf}\u{ff08}\u{53cd}\u{6302}\u{673a}\u{ff09}',
    Callback = function()
        print('Anti Afk On')

        local _VirtualUser = game:GetService('VirtualUser')

        game:GetService('Players').LocalPlayer.Idled:connect(function()
            _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            wait(1)
            _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end)
    end,
})
v5:AddButton({
    Name = '\u{5de5}\u{5177}\u{5305}',
    Callback = function()
        loadstring(game:HttpGet('https://cdn.wearedevs.net/scripts/BTools.txt'))()
    end,
})
v5:AddButton({
    Name = '\u{65e0}\u{9650}\u{8df3}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/V5PQy3y0', true))()
    end,
})
v5:AddButton({
    Name = '\u{98de}\u{8f66}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/useranewrff/roblox/main/%E9%A3%9E%E8%A1%8C%E9%80%9F%E5%BA%A650(%E4%B8%AD%E6%96%87).txt'))()
    end,
})
v5:AddButton({
    Name = '\u{8e0f}\u{7a7a}\u{884c}\u{8d70}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/Float'))()
    end,
})
v5:AddButton({
    Name = '\u{7535}\u{8111}\u{952e}\u{76d8}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt', true))()
    end,
})
v5:AddButton({
    Name = '\u{963f}\u{5c14}\u{5b99}\u{65af}V3.0 UI',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/Arceus%20X%20V3'))()
    end,
})
v5:AddButton({
    Name = '\u{6b7b}\u{4ea1}\u{7b14}\u{8bb0}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/yuihghghg/siwangbook/main/%E6%AD%BB%E4%BA%A1%E7%AC%94%E8%AE%B0(1).txt'))()
    end,
})

local v35 = v1:MakeTab({
    Name = '\u{83b7}\u{53d6}\u{529f}\u{80fd}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v35:AddButton({
    Name = '\u{83b7}\u{5f97}\u{5168}\u{5143}\u{7d20}',
    Callback = function()
        local v36, v37, v38 = ipairs({
            'Inferno',
            'Frost',
            'Electral Chaos',
            'Lightning',
            'Shadow Charge',
            'Masterful Wrath',
            'Eternity Storm',
            'Shadowfire',
            'Blazing Entity',
        })

        while true do
            local v39

            v38, v39 = v36(v37, v38)

            if v38 == nil then
                break
            end

            game:GetService('ReplicatedStorage').rEvents.elementMasteryEvent:FireServer(unpack({v39}))
        end
    end,
})
v35:AddButton({
    Name = '\u{83b7}\u{5f97}\u{5168}\u{5b9d}\u{7bb1}',
    Callback = function()
        local v40, v41, v42 = ipairs({
            'groupRewards',
            'Midnight Shadow Chest',
            'Ancient Chest',
            'Thunder Chest',
            'Sahara Chest',
            'Eternal Chest',
            'Legends Chest',
            'Magma Chest',
            'Enchanted Chest',
            'Golden Chest',
            'Mythical Chest',
        })

        while true do
            local v43

            v42, v43 = v40(v41, v42)

            if v42 == nil then
                break
            end

            local v44 = {v43}

            if v43 == 'groupRewards' then
                game:GetService('ReplicatedStorage').rEvents.groupRemote:InvokeServer(unpack(v44))
            else
                game:GetService('ReplicatedStorage').rEvents.checkChestRemote:InvokeServer(unpack(v44))
            end
        end
    end,
})
v35:AddButton({
    Name = '\u{83b7}\u{53d6}\u{6700}\u{5927}\u{8df3}\u{8dc3}',
    Callback = function()
        game.Players.LocalPlayer.multiJumpCount.Value = '50'
    end,
})
v35:AddButton({
    Name = '\u{89e3}\u{9501}\u{6240}\u{6709}\u{5c9b}',
    Callback = function()
        local v45 = next
        local v46, v47 = game.workspace.islandUnlockParts:GetChildren()

        while true do
            local v48

            v47, v48 = v45(v46, v47)

            if v47 == nil then
                break
            end
            if v48 then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v48.islandSignPart.CFrame - Vector3.new(0, 80, 0)

                wait(1)
            end
        end
    end,
})
v35:AddButton({
    Name = '\u{83b7}\u{53d6}\u{5149}\u{660e}\u{4e1a}\u{62a5}\u{7bb1}\u{5b50}',
    Callback = function()
        game:GetService('ReplicatedStorage').rEvents.checkChestRemote:InvokeServer(unpack({
            'Light Karma Chest',
        }))
    end,
})
v35:AddButton({
    Name = '\u{83b7}\u{53d6}\u{90aa}\u{6076}\u{4e1a}\u{62a5}\u{7bb1}\u{5b50}',
    Callback = function()
        game:GetService('ReplicatedStorage').rEvents.checkChestRemote:InvokeServer(unpack({
            'Evil Karma Chest',
        }))
    end,
})

local v49 = v1:MakeTab({
    Name = 'boss\u{4f20}\u{9001}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v49:AddButton({
    Name = 'robot boss',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(395.99969482421875, 6.625699043273926, 115.01296997070313)
    end,
})
v49:AddButton({
    Name = 'Eternal boss.',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1090.776611328125, 127.11397552490234, -330.22393798828125)
    end,
})
v49:AddButton({
    Name = 'AncientMagma boss',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(267.6714782714844, 128.13229370117188, 1700.748291015625)
    end,
})

local v50 = v1:MakeTab({
    Name = '\u{4f20}\u{9001}\u{8bad}\u{7ec3}\u{573a}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v50:AddSection({
    Name = '\u{4e0b}\u{9762}\u{662f}\u{4f20}\u{9001}\u{5149}\u{660e}\u{8bad}\u{7ec3}\u{573a}\u{2193}',
})
v50:AddButton({
    Name = '\u{5143}\u{7d20}\u{9f99}\u{5377}\u{98ce}(2000)',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(299.75848388671875, 30383.099609375, -90.15422058105469)
    end,
})
v50:AddButton({
    Name = '\u{4f20}\u{5947}\u{4e4b}\u{5251}(1000)',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1834.15966796875, 38.70416259765625, -141.37564086914063)
    end,
})
v50:AddButton({
    Name = '\u{795e}\u{79d8}\u{6c34}\u{57df}(100)',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(347.7488098144531, 8824.5400390625, 114.2710189819336)
    end,
})
v50:AddSection({
    Name = '\u{4e0b}\u{9762}\u{662f}\u{4f20}\u{9001}\u{90aa}\u{6076}\u{8bad}\u{7ec3}\u{573a}\u{2193}',
})
v50:AddButton({
    Name = '\u{9668}\u{843d}\u{65e0}\u{9650}\u{5203}(-5000)',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1862.1993408203125, 38.70450973510742, -6793.6982421875)
    end,
})
v50:AddButton({
    Name = '\u{8fdc}\u{53e4}\u{4e4b}\u{5251}(-2000)',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(648.3656616210938, 38.704505920410156, 2409.72265625)
    end,
})
v50:AddButton({
    Name = '\u{9f99}\u{5377}\u{98ce}(-250)',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(325.64117431640625, 16872.09765625, -9.990643501281738)
    end,
})
v50:AddButton({
    Name = '\u{5ca9}\u{6d46}\u{5751}(-100)',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-116.63148498535156, 12952.5400390625, 271.146240234375)
    end,
})

local v51 = v1:MakeTab({
    Name = '\u{4e3b}\u{8981}\u{529f}\u{80fd}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v51:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{6325}\u{5200}',
    Default = false,
    Callback = function(p52)
        if p52 then
            _G.CollectOrbToggle = true

            spawn(function()
                while _G.CollectOrbToggle do
                    wait(0.5)
                    game:GetService('Players').LocalPlayer.ninjaEvent:FireServer(unpack({
                        'swingKatana',
                    }))
                end
            end)
        else
            _G.CollectOrbToggle = false
        end
    end,
})
v51:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{6240}\u{6709}\u{5c9b}\u{5c7f}\u{7684}\u{5200}',
    Default = false,
    Callback = function(p53)
        if p53 then
            _G.CollectOrbToggle = true

            spawn(function()
                while _G.CollectOrbToggle do
                    wait(10)

                    local v54, v55, v56 = ipairs({
                        'Ground',
                        'Astral Island',
                        'Tundra Island',
                        'Ancient Inferno Island',
                        'Winter Wonder Island',
                        'Mystical Island',
                        'Mythical Souls Island',
                        'Sandstorm',
                        'Skystorm Ultraus Island',
                        'SoulFusion Island',
                        'Space Island',
                        'Thunderstorm',
                        'Dark Elements Island',
                        'Dargon Legend Island',
                        'Enchanted Island',
                        'Eternal Island',
                        'Golden Master Island',
                        'Inner Peace Island',
                        'Midnight Shadow Island',
                    })

                    while true do
                        local v57

                        v56, v57 = v54(v55, v56)

                        if v56 == nil then
                            break
                        end

                        game:GetService('Players').LocalPlayer.ninjaEvent:FireServer(unpack({
                            'buyAllSwords',
                            v57,
                        }))
                    end
                end
            end)
        else
            _G.CollectOrbToggle = false
        end
    end,
})
v51:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{5438}\u{6c14}',
    Default = false,
    Callback = function(p58)
        if p58 then
            _G.CollectOrbToggle = true

            spawn(function()
                while _G.CollectOrbToggle do
                    wait(1)

                    local v59, v60, v61 = pairs(game.Workspace.spawnedCoins.Valley:GetChildren())

                    while true do
                        local v62

                        v61, v62 = v59(v60, v61)

                        if v61 == nil then
                            break
                        end
                        if v62.Name == 'Blue Chi Crate' then
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v62.Position)

                            wait()
                        end
                    end
                end
            end)
        else
            _G.CollectOrbToggle = false
        end
    end,
})
v51:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{6240}\u{6709}\u{9636}\u{7ea7}',
    Default = false,
    Callback = function(p63)
        if p63 then
            _G.CollectOrbToggle = true

            spawn(function()
                while _G.CollectOrbToggle do
                    wait(10)

                    local v64, v65, v66 = ipairs({
                        'Apprentice',
                        'Assassin',
                        'Grasshopper',
                        'Master Ninja',
                        'Master Sensei',
                        'Ninja',
                        'Ninja Legend',
                        'Rookie',
                        'Samurai',
                        'Sensei',
                        'Shadow',
                        'Master Of Shadows',
                        'Immortal Assassin',
                        'Eternity Hunter',
                        'Shadow Legend',
                        'Dragon Warrior',
                        'Dragon Master',
                        'Chaos Sensei',
                        'Chaos Legend',
                        'Master Of Elements',
                        'Elemental Legend',
                        'Ancient Battle Master',
                        'Ancient Battle Legend',
                        'Legendary Shadow Duelist',
                        'Master Legend Assassin',
                        'Mythic Shadowmaster',
                        'Legendary Shadowmaster',
                        'Awakened Scythemaster',
                        'Awakened Scythe Legend',
                        'Master Legend Zephyr',
                        'Golden Sun Shuriken Master',
                        'Golden Sun Shuriken Legend',
                        'Dark Sun Samurai Legend',
                        'Dragon Evolution Form I',
                        'Dragon Evolution Form II',
                        'Dragon Evolution Form III',
                        'Dragon Evolution Form IV',
                        'Dragon Evolution Form V',
                        'Cybernetic Electro Master',
                        'Cybernetic Electro Legend',
                        'Shadow Chaos Assassin',
                        'Shadow Chaos Legend',
                        'Infinity Sensei',
                        'Infinity Legend',
                        'Aether Genesis Master Ninja',
                        'Master Legend Sensei Hunter',
                        'Skystorm Series Samurai Legend',
                        'Master Elemental Hero',
                        'Eclipse Series Soul Master',
                        'Starstrike Master Sensei',
                        'Evolved Series Master Ninja',
                        'Dark Elements Guardian',
                        'Elite Series Master Legend',
                        'Infinity Shadows Master',
                        'Lightning Storm Sensei',
                        'Dark Elements Blademaster',
                        'Rising Shadow Eternal Ninja',
                        'Skyblade Ninja Master',
                        'Shadow Storm Sensei',
                        'Comet Strike Lion',
                        'Cybernetic Azure Sensei',
                        'Ultra Genesis Shadow',
                    })

                    while true do
                        local v67

                        v66, v67 = v64(v65, v66)

                        if v66 == nil then
                            break
                        end

                        game:GetService('Players').LocalPlayer.ninjaEvent:FireServer(unpack({
                            'buyRank',
                            v67,
                        }))
                    end
                end
            end)
        else
            _G.CollectOrbToggle = false
        end
    end,
})
v51:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{6240}\u{6709}\u{5c9b}\u{5c7f}\u{7684}\u{8170}\u{5e26}',
    Default = false,
    Callback = function(p68)
        if p68 then
            _G.CollectOrbToggle = true

            spawn(function()
                while _G.CollectOrbToggle do
                    wait(10)

                    local v69, v70, v71 = ipairs({
                        'Ground',
                        'Astral Island',
                        'Tundra Island',
                        'Ancient Inferno Island',
                        'Winter Wonder Island',
                        'Mystical Island',
                        'Mythical Souls Island',
                        'Sandstorm',
                        'Skystorm Ultraus Island',
                        'SoulFusion Island',
                        'Space Island',
                        'Thunderstorm',
                        'Dark Elements Island',
                        'Dargon Legend Island',
                        'Enchanted Island',
                        'Eternal Island',
                        'Golden Master Island',
                        'Inner Peace Island',
                        'Midnight Shadow Island',
                    })

                    while true do
                        local v72

                        v71, v72 = v69(v70, v71)

                        if v71 == nil then
                            break
                        end

                        game:GetService('Players').LocalPlayer.ninjaEvent:FireServer(unpack({
                            'buyAllBelts',
                            v72,
                        }))
                    end
                end
            end)
        else
            _G.CollectOrbToggle = false
        end
    end,
})
v51:AddToggle({
    Name = '\u{81ea}\u{52a8}35\u{500d}\u{91d1}\u{5e01}\u{51fa}\u{552e}',
    Default = false,
    Callback = function(p73)
        if p73 then
            _G.CollectOrbToggle = true

            spawn(function()
                while _G.CollectOrbToggle do
                    wait(1)

                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(77.56366729736328, 91252.515625, 120.10198974609375)
                end
            end)
        else
            _G.CollectOrbToggle = false
        end
    end,
})
v51:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{6240}\u{6709}\u{5c9b}\u{5c7f}\u{7684}\u{6280}\u{80fd}',
    Default = false,
    Callback = function(p74)
        if p74 then
            _G.CollectOrbToggle = true

            spawn(function()
                while _G.CollectOrbToggle do
                    wait(5)

                    local v75, v76, v77 = ipairs({
                        'Ground',
                        'Astral Island',
                        'Tundra Island',
                        'Ancient Inferno Island',
                        'Winter Wonder Island',
                        'Mystical Island',
                        'Mythical Souls Island',
                        'Sandstorm',
                        'Skystorm Ultraus Island',
                        'SoulFusion Island',
                        'Space Island',
                        'Thunderstorm',
                        'Dark Elements Island',
                        'Dargon Legend Island',
                        'Enchanted Island',
                        'Eternal Island',
                        'Golden Master Island',
                        'Inner Peace Island',
                        'Midnight Shadow Island',
                    })

                    while true do
                        local v78

                        v77, v78 = v75(v76, v77)

                        if v77 == nil then
                            break
                        end

                        game:GetService('Players').LocalPlayer.ninjaEvent:FireServer(unpack({
                            'buyAllSkills',
                            v78,
                        }))
                    end
                end
            end)
        else
            _G.CollectOrbToggle = false
        end
    end,
})
v51:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{6240}\u{6709}\u{5c9b}\u{5c7f}\u{7684}\u{624b}\u{91cc}\u{5251}',
    Default = false,
    Callback = function(p79)
        if p79 then
            _G.CollectOrbToggle = true

            spawn(function()
                while _G.CollectOrbToggle do
                    wait(5)

                    local v80, v81, v82 = ipairs({
                        'Ground',
                        'Astral Island',
                        'Tundra Island',
                        'Ancient Inferno Island',
                        'Winter Wonder Island',
                        'Mystical Island',
                        'Mythical Souls Island',
                        'Sandstorm',
                        'Skystorm Ultraus Island',
                        'SoulFusion Island',
                        'Space Island',
                        'Thunderstorm',
                        'Dark Elements Island',
                        'Dargon Legend Island',
                        'Enchanted Island',
                        'Eternal Island',
                        'Golden Master Island',
                        'Inner Peace Island',
                        'Midnight Shadow Island',
                    })

                    while true do
                        local v83

                        v82, v83 = v80(v81, v82)

                        if v82 == nil then
                            break
                        end

                        game:GetService('Players').LocalPlayer.ninjaEvent:FireServer(unpack({
                            'buyAllShurikens',
                            v83,
                        }))
                    end
                end
            end)
        else
            _G.CollectOrbToggle = false
        end
    end,
})
v51:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{4e00}\u{952e}\u{8df3}\u{73af}',
    Default = false,
    Callback = function(p84)
        if p84 then
            _G.CollectOrbToggle = true

            spawn(function()
                while _G.CollectOrbToggle do
                    wait(10)

                    local v85 = {
                        'useHoop',
                        workspace.Hoops.Hoop,
                    }

                    game:GetService('ReplicatedStorage').rEvents.hoopEvent:FireServer(unpack(v85))
                end
            end)
        else
            _G.CollectOrbToggle = false
        end
    end,
})


local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))():MakeWindow({
    Name = '\u{795e}\u{9752}\u{811a}\u{672c}',
    HidePremium = false,
    IntroText = '\u{795e}\u{9752}\u{811a}\u{672c}',
})
local v2 = v1:MakeTab({
    Name = '\u{516c}\u{544a}',
    Icon = 'rbxassetid://928950173',
    PremiumOnly = false,
})

v2:AddParagraph('\u{514d}\u{8d39}\u{7f1d}\u{5408}\u{811a}\u{672c}\u{ff08}\u{7fa4}:985470501 \u{5feb}\u{624b}:\u{795e}\u{9752}\u{ff09}')
v2:AddParagraph('\u{6301}\u{7eed}\u{4e91}\u{66f4}\u{65b0}\u{ff0c}\u{5982}\u{679c}\u{53d1}\u{73b0}\u{4e0d}\u{53ef}\u{7528}\u{811a}\u{672c}\u{8bf7}\u{5411}\u{4f5c}\u{8005}\u{53cd}\u{9988}\u{ff0c}\u{52a0}\u{7fa4}\u{52a0}\u{901f}\u{66f4}\u{65b0}')
v2:AddParagraph('\u{66f4}\u{65b0}\u{65f6}\u{95f4}:11\u{6708}16\u{65e5}\u{ff0c}\u{66f4}\u{65b0}\u{5185}\u{5bb9}\u{ff1a}\u{5565}\u{4e5f}\u{6ca1}\u{6709}')

local v3 = v1:MakeTab({
    Name = '\u{5feb}\u{6377}\u{590d}\u{5236}',
    Icon = 'rbxassetid://928950173',
    PremiumOnly = false,
})

v3:AddButton({
    Name = '\u{590d}\u{5236}QQ\u{7fa4}',
    Callback = function()
        setclipboard('985470501')
    end,
})
v3:AddButton({
    Name = '\u{590d}\u{5236}\u{5e08}\u{5085}QQ',
    Callback = function()
        setclipboard('3769797457')
    end,
})
v3:AddButton({
    Name = '\u{590d}\u{5236}\u{5feb}\u{624b}',
    Callback = function()
        setclipboard('\u{795e}\u{9752}')
    end,
})

local v4 = v1:MakeTab({
    Name = '\u{901a}\u{7528}\u{529f}\u{80fd}',
    Icon = 'rbxassetid://10527577695',
    PremiumOnly = false,
})

v4:AddButton({
    Name = '\u{5149}\u{5f71}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/arzRCgwS'))()
    end,
})
v4:AddButton({
    Name = '\u{5149}\u{5f71}2',
    Default = false,
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/MZEEN2424/Graphics/main/Graphics.xml'))()
    end,
})
v4:AddButton({
    Name = '\u{5efa}\u{7b51}\u{5de5}\u{5177}',
    Callback = function()
        Hammer = Instance.new('HopperBin')
        Hammer.Name = '\u{9524}\u{5b50}'
        Hammer.BinType = 4
        Hammer.Parent = game.Players.LocalPlayer.Backpack
        Clone = Instance.new('HopperBin')
        Clone.Name = '\u{514b}\u{9686}'
        Clone.BinType = 3
        Clone.Parent = game.Players.LocalPlayer.Backpack
        Grab = Instance.new('HopperBin')
        Grab.Name = '\u{6293}\u{53d6}'
        Grab.BinType = 2
    end,
})
v4:AddButton({
    Name = '\u{753b}\u{8d28}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/jHBfJYmS'))()
    end,
})
v4:AddButton({
    Name = '\u{65cb}\u{8f6c}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/r97d7dS0', true))()
    end,
})
v4:AddToggle({
    Name = '\u{591c}\u{89c6}',
    Default = false,
    Callback = function(p5)
        if p5 then
            game.Lighting.Ambient = Color3.new(1, 1, 1)
        else
            game.Lighting.Ambient = Color3.new(0, 0, 0)
        end
    end,
})
v4:AddButton({
    Name = '\u{98de}\u{8f66}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/MHE1cbWF'))()
    end,
})
v4:AddButton({
    Name = '\u{5de5}\u{5177}\u{6302}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Bebo-Mods/BeboScripts/main/StandAwekening.lua'))()
    end,
})
v4:AddButton({
    Name = '\u{4eba}\u{7269}\u{65e0}\u{654c}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/H3RLCWWZ'))()
    end,
})
v4:AddButton({
    Name = '\u{98de}\u{884c}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/U27yQRxS'))()
    end,
})
v4:AddButton({
    Name = '\u{901f}\u{5ea6}\u{66f4}\u{6539}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/Zuw5T7DP', true))()
    end,
})
v4:AddButton({
    Name = '\u{7529}\u{98de}\u{522b}\u{4eba}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/GnvPVBEi'))()
    end,
})
v4:AddButton({
    Name = '\u{722c}\u{5899}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/zXk4Rq2r'))()
    end,
})
v4:AddButton({
    Name = '\u{52a8}\u{4f5c}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/Zj4NnKs6'))()
    end,
})
v4:AddButton({
    Name = '\u{7535}\u{8111}\u{952e}\u{76d8}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt', true))()
    end,
})
v4:AddButton({
    Name = '\u{94c1}\u{62f3}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe/main/obf_rf6iQURzu1fqrytcnLBAvW34C9N55kS9g9G3CKz086rC47M6632sEd4ZZYB0AYgV.lua.txt'))()
    end,
})
v4:AddButton({
    Name = '\u{65e0}\u{654c}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/H3RLCWWZ'))()
    end,
})
v4:AddButton({
    Name = '\u{98de}\u{8f66}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/G3GnBCyC', true))()
    end,
})
v4:AddButton({
    Name = '\u{8f6c}\u{5708}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/r97d7dS0', true))()
    end,
})
v4:AddButton({
    Name = '\u{98de}\u{8f66}2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/dingding123hhh/vb/main/%E9%A3%9E%E8%BD%A6.lua'))()
    end,
})
v4:AddButton({
    Name = '\u{5438}\u{53d6}\u{5168}\u{90e8}\u{73a9}\u{5bb6}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/hQSBGsw2'))()
    end,
})
v4:AddButton({
    Name = '\u{6b7b}\u{4ea1}\u{7b14}\u{8bb0}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/dingding123hhh/tt/main/%E6%AD%BB%E4%BA%A1%E7%AC%94%E8%AE%B0%20(1).txt'))()
    end,
})
v4:AddButton({
    Name = '\u{7529}\u{4eba}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/zqyDSUWX'))()
    end,
})
v4:AddButton({
    Name = '\u{94c1}\u{62f3}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe/main/obf_rf6iQURzu1fqrytcnLBAvW34C9N55kS9g9G3CKz086rC47M6632sEd4ZZYB0AYgV.lua.txt'))()
    end,
})
v4:AddButton({
    Name = '\u{8e0f}\u{7a7a}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/Float'))()
    end,
})

local v6 = v1:MakeTab({
    Name = '\u{5176}\u{5b83}\u{811a}\u{672c}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v6:AddButton({
    Name = '\u{9e2d}',
    Callback = function()
        loadstring(game:HttpGet(utf8.char((function()
            return table.unpack({
                104,
                116,
                116,
                112,
                115,
                58,
                47,
                47,
                112,
                97,
                115,
                116,
                101,
                98,
                105,
                110,
                46,
                99,
                111,
                109,
                47,
                114,
                97,
                119,
                47,
                81,
                89,
                49,
                113,
                112,
                99,
                115,
                106,
            })
        end)())))()
    end,
})
v6:AddButton({
    Name = '\u{523a}\u{5ba2}',
    Callback = function()
        CK_V2 = '\u{4f5c}\u{8005}_\u{795e}\u{7f5a}'
        SheFa = '\u{523a}\u{5ba2}\u{7fa4}637340150'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/WDQi/SF/main/%E7%9C%8B%E4%BD%A0M.txt'))()
    end,
})
v6:AddButton({
    Name = '\u{5bfc}\u{7ba1}\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring('loadstring(game:HttpGet("https://raw.githubusercontent.com/useranewrff/roblox-/main/%E6%9D%A1%E6%AC%BE%E5%8D%8F%E8%AE%AE"))()\n')()
    end,
})
v6:AddButton({
    Name = '\u{5317}\u{7ea6}\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/USA868/114514-55-646-114514-88-61518-618-840-1018-634-10-4949-3457578401-615/main/Protected-36.lua'))()
    end,
})
v6:AddButton({
    Name = '\u{811a}\u{672c}\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/gemxHwA1'))()
    end,
})
v6:AddButton({
    Name = 'XCS\u{ff08}\u{5361}\u{5bc6}\u{4e0d}\u{77e5}\u{ff09}',
    Callback = function()
        getgenv().XC = '\u{4f5c}\u{8005}XC'

        loadstring(game:HttpGet('https://pastebin.com/raw/PAFzYx0F'))()
    end,
})
v6:AddButton({
    Name = '\u{5c0f}\u{9b54}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/xiaomoNB666/xiaomoNB666/main/666.txt'))()
    end,
})
v6:AddButton({
    Name = '\u{5c0f}\u{661f}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/XhQpcE5m'))()
    end,
})
v6:AddButton({
    Name = '\u{7687}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/PdT7cART'))()
    end,
})
v6:AddButton({
    Name = '\u{9759}\u{65b0}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/jxdjbx/Ghfjfhfjejjfbdbdbefbbd/main/Xgvvdhnxcv%20vbbvbb%20mnknbHB'))()
    end,
})
v6:AddButton({
    Name = '\u{9752}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/kkaaccnnbb/money/main/fix'))()
    end,
})
v6:AddButton({
    Name = '\u{6797}',
    Callback = function()
        lin = '\u{4f5c}\u{8005}\u{6797}'
        lin = '\u{6797}QQ\u{7fa4} 747623342'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/linnblin/lin/main/lin'))()
    end,
})
v6:AddButton({
    Name = '\u{843d}\u{53f6}',
    Callback = function()
        getgenv().LS = '\u{843d}\u{53f6}\u{4e2d}\u{5fc3}'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/krlpl/Deciduous-center-LS/main/%E8%90%BD%E5%8F%B6%E4%B8%AD%E5%BF%83%E6%B7%B7%E6%B7%86.txt'))()
    end,
})
v6:AddButton({
    Name = '\u{9648}(\u{5361}\u{5bc6}\u{4e0d}\u{5916}\u{4f20})',
    Callback = function()
        loadstring('loadstring(game:HttpGet("https://pastebin.com/raw/QxDD9SpW"))()')()
    end,
})
v6:AddButton({
    Name = '\u{7eff}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/Esw6YQKR'))()
    end,
})
v6:AddButton({
    Name = '\u{7396}\u{6076}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://ayangwp.cn/api/v3/file/get/8508/%E7%8E%96%E6%81%B6%E4%B8%AD%E5%BF%83.lua?sign=wt54yWf_f0LDB3gXXyQu0SFQ0oUDUXZBOaWQShwCFGg%3D%3A0'))()
    end,
})
v6:AddButton({
    Name = '\u{79cb}\u{811a}\u{672c}',
    Callback = function()
        _G['.\u{79cb}\u{b7}\u{81ea}\u{5236}\u{811a}\u{672c} \u{9057}\u{5b58}\u{62a2}\u{6551}'] = '2024dncxddtsnchzxtb0112'

        loadstring(game:HttpGet(utf8.char((function()
            return table.unpack({
                104,
                116,
                116,
                112,
                115,
                58,
                47,
                47,
                114,
                97,
                119,
                46,
                103,
                105,
                116,
                104,
                117,
                98,
                117,
                115,
                101,
                114,
                99,
                111,
                110,
                116,
                101,
                110,
                116,
                46,
                99,
                111,
                109,
                47,
                87,
                83,
                98,
                117,
                113,
                47,
                45,
                47,
                109,
                97,
                105,
                110,
                47,
                37,
                69,
                55,
                37,
                65,
                55,
                37,
                56,
                66,
                37,
                67,
                50,
                37,
                66,
                55,
                37,
                69,
                56,
                37,
                56,
                55,
                37,
                65,
                65,
                37,
                69,
                53,
                37,
                56,
                56,
                37,
                66,
                54,
                37,
                69,
                56,
                37,
                56,
                52,
                37,
                57,
                65,
                37,
                69,
                54,
                37,
                57,
                67,
                37,
                65,
                67,
            })
        end)())))()
    end,
})
v6:AddButton({
    Name = '\u{4e4c}\u{4e91}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/dT4ZGge8'))()
    end,
})
v6:AddButton({
    Name = '\u{8001}\u{5927}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://ayangwp.cn/api/v3/file/get/8401/%E8%80%81%E5%A4%A7%E8%84%9A%E6%9C%AC1.0%E7%89%88.txt?sign=XHxQ1ja8djAnEjVEG-eEZFPeZKFHJ0FHeybHpSbtBW4%3D%3A0'))()
    end,
})
v6:AddButton({
    Name = '\u{4e0d}\u{516c}\u{5e73}\u{4e2d}\u{5fc3}(\u{5916}\u{56fd}\u{7f1d}\u{5408})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/rblxscriptsnet/unfair/main/rblxhub.lua', true))()
    end,
})
v6:AddButton({
    Name = '\u{767d}(\u{4ed8}\u{8d39})',
    Callback = function()
        _G['\u{767d}\u{811a}\u{672c}\u{4f5c}\u{8005}\u{4fee}\u{72d7}'] = 'xdjhadgdsrfcyefjhsadcctyseyr6432478rudghfvszhxcaheey'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/wev666666/baijiaobengV2.0beta/main/%E7%99%BD%E8%84%9A%E6%9C%ACbeta', true))()
    end,
})
v6:AddButton({
    Name = '\u{9716}\u{6eba}(\u{4ed8}\u{8d39})',
    Callback = function()
        LINNI__Script = '\u{4f5c}\u{8005}LinNiQQ\u{53f7}1802952013'
        Roblox = '\u{4f5c}\u{8005}LinNiQ\u{7fa4}932613422'

        loadstring(game:HttpGet('https://shz.al/~LINNI_ROBLOX', true))()
    end,
})

local v7 = v1:MakeTab({
    Name = '\u{76d1}\u{72f1}\u{4eba}\u{751f}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v7:AddSection({
    Name = '\u{811a}\u{672c}',
})
v7:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/De4aYHDY'))()
    end,
})
v7:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/dalloc2/Roblox/main/TigerAdmin.lua'))()
    end,
})
v7:AddButton({
    Name = '\u{624b}\u{91cc}\u{5251}\u{79d2}\u{6740}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PSXhuge/1/114514/jian'))()
    end,
})
v7:AddButton({
    Name = '\u{53d8}\u{8f66}\u{6a21}\u{578b}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/zLe3e4BS'))()
    end,
})
v7:AddButton({
    Name = '\u{53d8}\u{94a2}\u{94c1}\u{4fa0}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/7prijqYH'))()
    end,
})
v7:AddButton({
    Name = '\u{6740}\u{6240}\u{6709}\u{4eba}(\u{4e0d}\u{53ef}\u{5173})',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/kXjfpFPh'))()
    end,
})
v7:AddButton({
    Name = '\u{65e0}\u{654c}\u{6a21}\u{5f0f}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/LdTVujTA'))()
    end,
})
v7:AddSection({
    Name = '\u{4f20}\u{9001}',
})
v7:AddButton({
    Name = '\u{8b66}\u{536b}\u{5ba4}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(847.7261352539063, 98.95999908447266, 2267.387451171875)
    end,
})
v7:AddButton({
    Name = '\u{76d1}\u{72f1}\u{5ba4}\u{5185}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(919.2575073242188, 98.95999908447266, 2379.74169921875)
    end,
})
v7:AddButton({
    Name = '\u{7f6a}\u{72af}\u{590d}\u{6d3b}\u{70b9}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-937.5891723632813, 93.09876251220703, 2063.031982421875)
    end,
})
v7:AddButton({
    Name = '\u{76d1}\u{72f1}\u{5ba4}\u{5916}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(760.6033325195313, 96.96992492675781, 2475.405029296875)
    end,
})

local v8 = v1:MakeTab({
    Name = '\u{5fcd}\u{8005}\u{4f20}\u{5947}(\u{5185}\u{7f6e})',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

autoswing = false

function swinging()
    spawn(function()
        while autoswing == true do
            task.wait()
            game:GetService('Players').LocalPlayer.ninjaEvent:FireServer('swingKatana')

            if not autoswing then
                break
            end
        end
    end)
end

autosell = false

function selling()
    spawn(function()
        while autosell == true do
            task.wait(0.01)

            if game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart') then
                game.workspace.sellAreaCircles.sellAreaCircle7.circleInner.CFrame = game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart').CFrame

                wait(0.1)

                game.workspace.sellAreaCircles.sellAreaCircle7.circleInner.CFrame = game.Workspace.Part.CFrame

                if not autosell then
                    break
                end
            end
        end
    end)
end

autosellmax = false

function maxsell()
    spawn(function()
        while autosellmax == true do
            task.wait()

            if game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart') and game.Players.LocalPlayer.PlayerGui.gameGui.maxNinjitsuMenu.Visible == true then
                game.workspace.sellAreaCircles.sellAreaCircle7.circleInner.CFrame = game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart').CFrame

                task.wait()

                game.workspace.sellAreaCircles.sellAreaCircle7.circleInner.CFrame = game.Workspace.Part.CFrame
            end
            if not autosellmax then
                break
            end
        end
    end)
end

autobuyswords = false

function buyswords()
    spawn(function()
        while autobuyswords == true do
            task.wait()

            if game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart') then
                local v9 = {
                    'Ground',
                    'Astral Island',
                    'Space Island',
                    'Tundra Island',
                    'Eternal Island',
                    'Sandstorm',
                    'Thunderstorm',
                    'Ancient Inferno Island',
                    'Midnight Shadow Island',
                    'Mythical Souls Island',
                    'Winter Wonder Island',
                }
                local v10 = 'buyAllSwords'

                for v11 = 1, #v9 do
                    game:GetService('Players').LocalPlayer.ninjaEvent:FireServer(v10, v9[v11])
                end
            end
            if not autobuyswords then
                break
            end
        end
    end)
end

autobuybelts = false

function buybelts()
    spawn(function()
        while autobuybelts == true do
            task.wait()

            if game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart') then
                local v12 = {
                    'Ground',
                    'Astral Island',
                    'Space Island',
                    'Tundra Island',
                    'Eternal Island',
                    'Sandstorm',
                    'Thunderstorm',
                    'Ancient Inferno Island',
                    'Midnight Shadow Island',
                    'Mythical Souls Island',
                    'Winter Wonder Island',
                }
                local v13 = 'buyAllBelts'

                for v14 = 1, #v12 do
                    game:GetService('Players').LocalPlayer.ninjaEvent:FireServer(v13, v12[v14])
                end
            end
            if not autobuybelts then
                break
            end
        end
    end)
end

autobuyranks = false

function buyranks()
    spawn(function()
        while autobuyranks == true do
            task.wait()

            if game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart') then
                local v15 = game:GetService('ReplicatedStorage').Ranks.Ground:GetChildren()
                local v16 = 'buyRank'

                for v17 = 1, #v15 do
                    game:GetService('Players').LocalPlayer.ninjaEvent:FireServer(v16, v15[v17].Name)
                end
            end
            if not autobuyranks then
                break
            end
        end
    end)
end

autobuyskill = false

function buyskill()
    spawn(function()
        while autobuyskill == true do
            task.wait()

            if game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart') then
                local v18 = {
                    'Ground',
                    'Astral Island',
                    'Space Island',
                    'Tundra Island',
                    'Eternal Island',
                    'Sandstorm',
                    'Thunderstorm',
                    'Ancient Inferno Island',
                    'Midnight Shadow Island',
                    'Mythical Souls Island',
                    'Winter Wonder Island',
                }
                local v19 = 'buyAllSkills'

                for v20 = 1, #v18 do
                    game:GetService('Players').LocalPlayer.ninjaEvent:FireServer(v19, v18[v20])
                end
            end
            if not autobuyskill then
                break
            end
        end
    end)
end

autobuyshurikens = false

function buyshurikens()
    spawn(function()
        while autobuyshurikens == true do
            task.wait()

            if game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart') then
                local v21 = {
                    'Ground',
                    'Astral Island',
                    'Space Island',
                    'Tundra Island',
                    'Eternal Island',
                    'Sandstorm',
                    'Thunderstorm',
                    'Ancient Inferno Island',
                    'Midnight Shadow Island',
                    'Mythical Souls Island',
                    'Winter Wonder Island',
                }
                local v22 = 'buyAllShurikens'

                for v23 = 1, #v21 do
                    game:GetService('Players').LocalPlayer.ninjaEvent:FireServer(v22, v21[v23])
                end
            end
            if not autobuyshurikens then
                break
            end
        end
    end)
end

v8:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{6325}\u{821e}',
    Default = false,
    Callback = function(p24)
        autoswing = p24

        if autoswing then
            swinging()
        end
    end,
})
v8:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{552e}\u{5356}',
    Default = false,
    Callback = function(p25)
        autosell = p25

        if autosell then
            selling()
        end
    end,
})
v8:AddToggle({
    Name = '\u{5b58}\u{6ee1}\u{4e86}\u{81ea}\u{52a8}\u{552e}\u{5356}',
    Default = false,
    Callback = function(p26)
        autosellmax = p26

        if autosellmax then
            maxsell()
        end
    end,
})
v8:AddSection({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{529f}\u{80fd}',
})
v8:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{5251}',
    Default = false,
    Callback = function(p27)
        autobuyswords = p27

        if autobuyswords then
            buyswords()
        end
    end,
})
v8:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{8170}\u{5e26}',
    Default = false,
    Callback = function(p28)
        autobuybelts = p28

        if autobuybelts then
            buybelts()
        end
    end,
})
v8:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{79f0}\u{53f7}\u{ff08}\u{7b49}\u{7ea7}\u{ff09}',
    Default = false,
    Callback = function(p29)
        autobuyranks = p29

        if autobuyranks then
            buyranks()
        end
    end,
})
v8:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{5fcd}\u{672f}',
    Default = false,
    Callback = function(p30)
        autobuyskill = p30

        if autobuyskill then
            buyskill()
        end
    end,
})
v8:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{ff08}\u{5168}\u{90e8}\u{6253}\u{5f00}\u{ff09}',
    Default = false,
    Callback = function(p31)
        autobuyshurikens = p31

        if autobuyshurikens then
            buyshurikens()
        end
    end,
})
v8:AddButton({
    Name = '\u{89e3}\u{9501}\u{6240}\u{6709}\u{5c9b}',
    Callback = function()
        local v32 = next
        local v33, v34 = game.workspace.islandUnlockParts:GetChildren()

        while true do
            local v35

            v34, v35 = v32(v33, v34)

            if v34 == nil then
                break
            end
            if v35 then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v35.islandSignPart.CFrame

                wait(0.5)
            end
        end
    end,
})

local v36 = v1:MakeTab({
    Name = '\u{5fcd}\u{8005}\u{4f20}\u{5947}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v36:AddButton({
    Name = '\u{8d85}\u{5f3a}(\u{4f7f}\u{7528}\u{6559}\u{7a0b}\u{53ef}\u{4ee5}\u{770b}\u{6211}b\u{7ad9}[\u{516c}\u{544a}])',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/XRoLLu/Rolly_Hub/main/open-source-trash-loader.exe.yeah'))()
    end,
})
v36:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AliCode14/scripts/main/ScriptHub.lua'))()
    end,
})

local v37 = v1:MakeTab({
    Name = 'doors',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v37:AddButton({
    Name = '\u{5730}\u{5438}\u{5236}\u{4f5c}',
    Callback = function()
        pcall(function()
            gui_data = game:HttpGet('https://github.com/DocYogurt/script/raw/main/info.json', true)
            gui_data = game:GetService('HttpService'):JSONDecode(gui_data)
        end)

        version = gui_data.ver

        loadstring(game:HttpGet('https://github.com/DocYogurt/F/raw/main/NB.lua'))()
    end,
})
v37:AddButton({
    Name = '\u{6c49}\u{5316}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/65TwT8ja'))()
    end,
})
v37:AddButton({
    Name = '\u{7a7f}\u{5899}',
    Callback = function()
        loadstring(game:HttpGet('https://github.com/DXuwu/OK/raw/main/clip'))()
    end,
})
v37:AddButton({
    Name = '\u{8d85}\u{7ea7}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Darkrai-X/main/Games/Doors'))()
    end,
})
v37:AddButton({
    Name = '5',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/VaniaPerets/FolderGui-FolderHub/main/loader.lua', true))()
    end,
})
v37:AddButton({
    Name = 'MS',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/mstudio45/MSDOORS/main/MSHUB_Loader.lua', true))()
    end,
})
v37:AddButton({
    Name = 'XD',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/DXuwu/test-lol/main/YO.lua'))()
    end,
})
v37:AddButton({
    Name = '\u{65e0}\u{5361}\u{5bc6}\u{9648}',
    Callback = function()
        loadstring('loadstring(game:HttpGet("https://raw.githubusercontent.com/YSlon/RAW-..a-script/main/%E9%99%88DOORS2.0MOON%E6%B7%B7%E6%B7%86"))()')()
    end,
})
v37:AddSection({
    Name = '\u{529f}\u{80fd}',
})
v37:AddButton({
    Name = '\u{5341}\u{5b57}\u{67b6}',
    Callback = function()
        _G.Uses = 99999999999
        _G.Range = 999
        _G.OnAnything = true
        _G.Fail = false

        loadstring(game:HttpGet('https://raw.githubusercontent.com/PenguinManiack/Crucifix/main/Crucifix.lua'))()
    end,
})
v37:AddButton({
    Name = '\u{7d2b}\u{8272}\u{624b}\u{7535}\u{7b52}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/K0t1n/Public/main/Purple%20Flashlight%20Script.lua'))()
    end,
})
v37:AddButton({
    Name = '\u{526a}\u{5200}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/v2yEJYmu'))()
    end,
})
v37:AddButton({
    Name = '\u{795e}\u{5723}\u{70b8}\u{5f39}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/u5B1UjGv'))()
    end,
})

local v38 = v1:MakeTab({
    Name = '\u{4f10}\u{6728}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v38:AddButton({
    Name = '\u{767d}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/CloudX-ScriptsWane/ScriptsDache/main/%E4%BC%90%E6%9C%A8%E5%A4%A7%E4%BA%A822.lua', true))()
    end,
})
v38:AddButton({
    Name = '\u{8d85}\u{5f3a}(\u{4f7f}\u{7528}\u{6559}\u{7a0b}\u{53ef}\u{4ee5}\u{770b}\u{6211}b\u{7ad9}[\u{516c}\u{544a}])',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/darkxwin/darkxsourcethinkyoutousedarkx/main/darkx'))()
    end,
})
v38:AddSection({
    Name = '\u{4f20}\u{9001}\u{5730}\u{70b9}',
})
v38:AddButton({
    Name = '\u{706b}\u{6728}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1615.8934326171875, 622.9998779296875, 1086.1234130859375)
    end,
})
v38:AddButton({
    Name = '\u{753b}\u{5ba4}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(5241.55810546875, -166.00003051757813, 709.5656127929688)
    end,
})
v38:AddButton({
    Name = '\u{5e7b}\u{5f71}\u{6728}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-56.28166198730469, -213.13137817382813, -1357.8018798828125)
    end,
})
v38:AddButton({
    Name = '\u{6728}\u{6750}\u{53cd}\u{6597}\u{57ce}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(252.31906127929688, 2.9999992847442627, 56.9854850769043)
    end,
})
v38:AddButton({
    Name = '\u{51b0}\u{6728}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1522.8817138671875, 412.3657531738281, 3277.71826171875)
    end,
})
v38:AddButton({
    Name = '\u{6930}\u{5b50}\u{6728}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(2615.709228515625, -5.899986743927002, -21.30138397216797)
    end,
})

local v39 = v1:MakeTab({
    Name = '\u{529b}\u{91cf}\u{4f20}\u{5947}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v39:AddButton({
    Name = '\u{8303}\u{56f4}\u{589e}\u{52a0}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/KKY9EpZU'))()
    end,
})
v39:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/noobhosting/noobscript/main/MuscleLegends.lua'))()
    end,
})
v39:AddButton({
    Name = '3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/harisiskandar178/Roblox-Script/main/Muscle%20Legend'))()
    end,
})
v39:AddSection({
    Name = '\u{4f20}\u{9001}',
})
v39:AddButton({
    Name = '\u{4f20}\u{9001}\u{5230}\u{51fa}\u{751f}\u{70b9}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(7, 3, 108)
    end,
})
v39:AddButton({
    Name = '\u{4f20}\u{9001}\u{5230}\u{51b0}\u{971c}\u{5065}\u{8eab}\u{623f}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2543, 13, -410)
    end,
})
v39:AddButton({
    Name = '\u{4f20}\u{9001}\u{5230}\u{795e}\u{8bdd}\u{5065}\u{8eab}\u{623f}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(2177, 13, 1070)
    end,
})
v39:AddButton({
    Name = '\u{4f20}\u{9001}\u{5230}\u{6c38}\u{6052}\u{5065}\u{8eab}\u{623f}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-6686, 13, -1284)
    end,
})
v39:AddButton({
    Name = '\u{4f20}\u{9001}\u{5230}\u{4f20}\u{8bf4}\u{5065}\u{8eab}\u{623f}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(4676, 997, -3915)
    end,
})
v39:AddButton({
    Name = '\u{4f20}\u{9001}\u{5230}\u{808c}\u{8089}\u{4e4b}\u{738b}\u{5065}\u{8eab}\u{623f}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-8554, 22, -5642)
    end,
})
v39:AddButton({
    Name = '\u{4f20}\u{9001}\u{5230}\u{5b89}\u{5168}\u{5c9b}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-39, 10, 1838)
    end,
})
v39:AddButton({
    Name = '\u{4f20}\u{9001}\u{5230}\u{5e78}\u{8fd0}\u{62bd}\u{5956}\u{533a}\u{57df}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2606, -2, 5753)
    end,
})

local v40 = v1:MakeTab({
    Name = '\u{6781}\u{901f}\u{4f20}\u{5947}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v40:AddSection({
    Name = '\u{811a}\u{672c}',
})
v40:AddButton({
    Name = '\u{8d85}\u{5f3a}(\u{4f7f}\u{7528}\u{6559}\u{7a0b}\u{53ef}\u{4ee5}\u{770b}\u{6211}b\u{7ad9}[\u{516c}\u{544a}])',
    Callback = function()
        loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ahmadsgamer2/Script--Game/main/Script%20Game'))()
    end,
})
v40:AddSection({
    Name = '\u{529f}\u{80fd}',
})
v40:AddButton({
    Name = '\u{5f00}\u{542f}\u{5361}\u{5ba0}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/uR6azdQQ'))()
    end,
})
v40:AddButton({
    Name = '\u{81ea}\u{52a8}\u{91cd}\u{751f}\u{548c}\u{81ea}\u{52a8}\u{5237}\u{7b49}\u{7ea7}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/T9wTL150'))()
    end,
})
v40:AddSection({
    Name = '\u{4f20}\u{9001}\u{5c9b}\u{5c7f}',
})
v40:AddButton({
    Name = '\u{8fd4}\u{8fd8}\u{51fa}\u{751f}\u{5c9b}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-9682.98828125, 58.87917709350586, 3099.033935546875)
    end,
})
v40:AddButton({
    Name = '\u{767d}\u{96ea}\u{57ce}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-9676.138671875, 58.87917709350586, 3782.69384765625)
    end,
})
v40:AddButton({
    Name = '\u{7194}\u{5ca9}\u{57ce}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-11054.96875, 216.83917236328125, 4898.62841796875)
    end,
})
v40:AddButton({
    Name = '\u{4f20}\u{5947}\u{516c}\u{8def}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-13098.87109375, 216.83917236328125, 5907.6279296875)
    end,
})

local v41 = v1:MakeTab({
    Name = 'BF',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v41:AddButton({
    Name = '\u{9752}',
    Callback = function()
        loadstring(game:HttpGet('https://rentry.co/ct293/raw'))()
    end,
})
v41:AddButton({
    Name = '2(hoho)',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI'))()
    end,
})
v41:AddButton({
    Name = '3(\u{5f3a})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/BloxFruits/main/redz9999'))()
    end,
})
v41:AddButton({
    Name = '4',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Basicallyy/Basicallyy/main/MinGamingV4.lua'))()
    end,
})
v41:AddButton({
    Name = '5(\u{5f3a})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Minhtriettt/Free-Script/main/MTriet-Hub.lua'))()
    end,
})
v41:AddButton({
    Name = '6(\u{5f3a})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ahmadsgamer2/Speed-Hub-X/main/SpeedHubX'))()
    end,
})
v41:AddButton({
    Name = '7',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/scriptpastebin/raw/main/MaxFast'))()
    end,
})

local v42 = v1:MakeTab({
    Name = '\u{6700}\u{5f3a}\u{6218}\u{573a}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v42:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/REPoaFWC/raw', true))()
    end,
})
v42:AddButton({
    Name = '2(\u{9700}\u{5361}\u{5bc6})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Nicuse/RobloxScripts/main/SaitamaBattlegrounds.lua'))()
    end,
})
v42:AddButton({
    Name = '3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/sandwichk/RobloxScripts/main/Scripts/BadWare/Hub/Load.lua', true))()
    end,
})
v42:AddButton({
    Name = '\u{2193}\u{6709}\u{5361}\u{5bc6}\u{2193}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/Strongest/main/Battlegrounds77'))()
    end,
})
v42:AddButton({
    Name = '\u{2191}\u{70b9}\u{51fb}\u{590d}\u{5236}\u{5361}\u{5bc6}\u{2191}',
    Callback = function()
        setclipboard('BestTheStrongest5412Roblox')
    end,
})

local v43 = v1:MakeTab({
    Name = 'CW',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v43:AddButton({
    Name = '\u{65e0}\u{9650}\u{4f53}\u{529b}',
    Callback = function()
        loadstring(game:HttpGet('https://shz.al/~KSK'))()
    end,
})
v43:AddButton({
    Name = '\u{9501}\u{5934}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/6RQGbFqD'))()
    end,
})
v43:AddButton({
    Name = '3',
    Callback = function()
        loadstring(game:HttpGet('https://paste.gg/p/anonymous/697fc3cad5f743508318cb7399e89432/files/b5923e52edab4e5c91e46b74563d0ae8/raw'))()
    end,
})

local v44 = v1:MakeTab({
    Name = '\u{81ea}\u{7136}\u{707e}\u{5bb3}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v44:AddButton({
    Name = '\u{6307}\u{4ee4}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source', true))()
    end,
})
v44:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/2dgeneralspam1/scripts-and-stuff/master/scripts/LoadstringUjHI6RQpz2o8', true))()
    end,
})
v44:AddButton({
    Name = '3',
    Callback = function()
        loadstring(game:HttpGet('https://gist.githubusercontent.com/TurkOyuncu99/7c75386107937fa006304efd24543ad4/raw/8d759dfcd95d39949c692735cfdf62baec0bf835/cafwetweg', true))()
    end,
})

local v45 = v1:MakeTab({
    Name = '\u{4e00}\u{8def}\u{5411}\u{897f}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v45:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Drifter0507/scripts/main/westbound', true))()
    end,
})
v45:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:GetObjects('rbxassetid://773377961010144323913')[1].Source)()
    end,
})

local v46 = v1:MakeTab({
    Name = '\u{9020}\u{8239}\u{5bfb}\u{5b9d}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v46:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/urmomjklol69/GoldFarmBabft/main/GoldFarm.lua', true))()
    end,
})
v46:AddButton({
    Name = '\u{590d}\u{5236}\u{522b}\u{4eba}\u{7684}\u{8239}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/max2007killer/auto-build-not-limit/main/autobuild.txt'))()
    end,
})

local v47 = v1:MakeTab({
    Name = '\u{8702}\u{7fa4}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v47:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Historia00012/HISTORIAHUB/main/BSS%20FREE'))()
    end,
})
v47:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:GetObjects('rbxassetid://77337796104384103988')[1].Source)('Pepsi Swarm')
    end,
})
v47:AddButton({
    Name = '3',
    Callback = function()
        loadstring(game:HttpGet('https://scriptblox.com/raw/Bee-Swarm-Simulator-Cloud-hub-bss-script-source-5818'))()
    end,
})
v47:AddButton({
    Name = '4',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/3A61hnGA', true))()
    end,
})

local v48 = v1:MakeTab({
    Name = '\u{6218}\u{4e89}\u{5927}\u{4ea8}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v48:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraIsMe/ToraIsMe/main/0wartycoon', true))()
    end,
})
v48:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Nivex123456/War-Tycoon/main/Script'))()
    end,
})

local v49 = v1:MakeTab({
    Name = '\u{5200}\u{5203}\u{7403}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v49:AddButton({
    Name = '1(\u{9700}\u{5361}\u{5bc6})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/3345-c-a-t-s-u-s/New-C4-Remote.lua/main/BetaTest/Bladeball15m.html'))()
    end,
})
v49:AddButton({
    Name = '2(\u{9700}\u{5361}\u{5bc6})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/nqxlOfc/Loaders/main/Blade_Ball.lua'))()
    end,
})
v49:AddButton({
    Name = '3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/3345-c-a-t-s-u-s/-beta-/main/AutoParry.lua'))()
    end,
})
v49:AddButton({
    Name = '4',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/HKLua/Balls/main/DawnLoader.lua'))()
    end,
})
v49:AddButton({
    Name = '5',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Unknownkellymc1/Unknownscripts/main/slap-battles'))()
    end,
})
v1:MakeTab({
    Name = '\u{8d85}\u{7ea7}\u{5927}\u{529b}\u{58eb}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/Strongman'))()
    end,
})
v1:MakeTab({
    Name = '\u{5e78}\u{8fd0}\u{65b9}\u{5757}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PlanetHubX/Lucky-Blocks/main/source', true))()
    end,
})
v1:MakeTab({
    Name = 'EVADE',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Darkrai-X/main/Games/Evade'))()
    end,
})
v1:MakeTab({
    Name = 'Break in 2',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/Break/main/In'))()
    end,
})

local v50 = v1:MakeTab({
    Name = '\u{5175}\u{5de5}\u{5382}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v50:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/1201for/V.G-Hub/main/V.Ghub'))()
    end,
})
v50:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RandomAdamYT/DarkHub/master/Init', true))()
    end,
})

local v51 = v1:MakeTab({
    Name = '\u{7d22}\u{5c14}\u{7684}RNG',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v51:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Looser3itx/Hmmmmmmmmmmmmmmmmmmmmmmmmmmmm/main/loader.lua'))()
    end,
})
v51:AddButton({
    Name = 'hoho(\u{9700}\u{5361}\u{5bc6})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI'))()
    end,
})
v51:AddButton({
    Name = '3(\u{9700}\u{5361}\u{5bc6})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/upd/main/rng'))()
    end,
})

local v52 = v1:MakeTab({
    Name = '\u{5df4}\u{638c}\u{5927}\u{6218}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v52:AddButton({
    Name = '1(\u{63a8}\u{8350})',
    Callback = function()
        loadstring(game:HttpGet('https://scriptblox.com/raw/Slap-Battles-UI-v1-12403'))()
    end,
})
v52:AddButton({
    Name = '2(\u{9700}\u{5361}\u{5bc6})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/haxhell/roblox-scripts/main/slap-battles.lua', true))()
    end,
})
v52:AddButton({
    Name = '\u{81ea}\u{52a8}\u{5237}\u{5df4}\u{638c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ionlyusegithubformcmods/1-Line-Scripts/main/Slap%20Farm'))()
    end,
})

local v53 = v1:MakeTab({
    Name = '\u{9ca8}\u{53e3}\u{6c42}\u{751f}2',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v53:AddDropdown({
    Name = '\u{514d}\u{8d39}\u{8239}\u{53ea}',
    Default = '1',
    Options = {
        'DuckyBoatBeta',
        'DuckyBoat',
        'BlueCanopyMotorboat',
        'BlueWoodenMotorboat',
        'UnicornBoat',
        'Jetski',
        'RedMarlin',
        'Sloop',
        'TugBoat',
        'SmallDinghyMotorboat',
        'JetskiDonut',
        'Marlin',
        'TubeBoat',
        'FishingBoat',
        'VikingShip',
        'SmallWoodenSailboat',
        'RedCanopyMotorboat',
        'Catamaran',
        'CombatBoat',
        'TourBoat',
        'Duckmarine',
        'PartyBoat',
        'MilitarySubmarine',
        'GingerbreadSteamBoat',
        'Sleigh2022',
        'Snowmobile',
        'CruiseShip',
    },
    Callback = function(p54)
        game:GetService('ReplicatedStorage').EventsFolder.BoatSelection.UpdateHostBoat:FireServer(p54)
    end,
})
v53:AddButton({
    Name = '\u{6740}\u{9ca8}\u{9c7c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Sw1ndlerScripts/RobloxScripts/main/Misc%20Scripts/sharkbite2.lua', true))()
    end,
})
v1:MakeTab({
    Name = '\u{706b}\u{7bad}\u{53d1}\u{5c04}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = 'QB',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/xinhaoxian2/QB/main/QB%E7%81%AB%E7%AE%AD%E5%8F%91%E5%B0%84%E6%A8%A1%E6%8B%9F%E5%99%A8.lua'))()
    end,
})

local v55 = v1:MakeTab({
    Name = '\u{8fdb}\u{51fb}\u{7684}\u{50f5}\u{5c38}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v55:AddButton({
    Name = '\u{81ea}\u{7784}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/1Gp9c57U'))()
    end,
})
v55:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Darkrai-X/main/Games/Zombie%20Attack', true))()
    end,
})

local v56 = v1:MakeTab({
    Name = '\u{52a8}\u{611f}\u{661f}\u{671f}\u{4e94}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v56:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ShowerHead-FluxTeam/scripts/main/funky-friday-autoplay'))()
    end,
})
v56:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/wally-rblx/funky-friday-autoplay/main/main.lua', true))()
    end,
})
v1:MakeTab({
    Name = '\u{6a21}\u{4eff}\u{8005}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ttjy9808/THEMIMICNEWMOBILEUINOTBETA/main/README.md'))()
    end,
})
v1:MakeTab({
    Name = '\u{5f69}\u{8679}\u{670b}\u{53cb}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/JNHHGaming/Rainbow-Friends/main/Rainbow%20Friends'))()
    end,
})

local v57 = v1:MakeTab({
    Name = '\u{624b}\u{81c2}\u{6454}\u{8de4}\u{6a21}\u{62df}\u{5668}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v57:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/KrzysztofHub/script/main/loader.lua'))()
    end,
})
v57:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/zicus-scripts/SkullHub/main/Loader.lua'))()
    end,
})

local v58 = v1:MakeTab({
    Name = '\u{8d8a}\u{72f1}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v58:AddButton({
    Name = '\u{81ea}\u{7784}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/1Gp9c57U'))()
    end,
})
v58:AddButton({
    Name = '\u{9752}',
    Callback = function()
        loadstring(game:HttpGet('https://rentry.co/ct293/raw'))()
    end,
})
v58:AddButton({
    Name = '\u{81ea}\u{52a8}\u{62a2}\u{52ab}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Pxsta72/ProjectAuto/main/free'))()
    end,
})
v1:MakeTab({
    Name = '\u{80cc}\u{4e0a}\u{53ea}\u{56e0}\u{5251}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraIsMe/ToraIsMe/main/0SwordWarriors'))()
    end,
})

local v59 = v1:MakeTab({
    Name = '\u{4fc4}\u{4ea5}\u{4fc4}\u{5dde}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v59:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/ohio/main/Roblox232'))()
    end,
})
v59:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://scripts.visurus.dev/ohio/source'))()
    end,
})
v59:AddButton({
    Name = '3',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/1QCwNAXx'))()
    end,
})
v1:MakeTab({
    Name = '\u{6cd5}\u{5b9d}\u{6a21}\u{62df}\u{5668}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/loader_1038'))()
    end,
})

local v60 = v1:MakeTab({
    Name = '\u{5185}\u{810f}\u{4e0e}\u{9ed1}\u{706b}\u{836f}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v60:AddButton({
    Name = '\u{8317}\u{6708}\u{6e05}\u{98ce}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/sxcsr114514/sxcsr1145141/main/sxcsr134848488.lua', true))()
    end,
})
v60:AddButton({
    Name = '2',
    Callback = function()
        loadstring('loadstring(game:HttpGet(("https://freenote.biz/raw/muznherhru"),true))()\n')()
    end,
})

local v61 = v1:MakeTab({
    Name = '\u{6cb3}\u{5317}\u{5510}\u{53bf}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v61:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/s20nni0h/raw'))()
    end,
})
v61:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Sw1ndlerScripts/RobloxScripts/main/Tang%20Country.lua'))()
    end,
})

local v62 = v1:MakeTab({
    Name = '\u{6b7b}\u{4ea1}\u{7403}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v62:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/Ball1/main/Death'))()
    end,
})
v62:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://github.com/Hosvile/InfiniX/releases/latest/download/main.lua', true))()
    end,
})
v1:MakeTab({
    Name = '\u{6740}\u{624b}\u{4e0e}\u{8b66}\u{957f}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/yadbPQUm', true))()
    end,
})
v1:MakeTab({
    Name = '51\u{533a}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Saktk-In-Area51/main/Area51', true))()
    end,
})
v1:MakeTab({
    Name = '\u{514b}\u{9686}\u{5927}\u{4ea8}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/HELLLO1073/RobloxStuff/main/CT-Destroyer'))()
    end,
})

local v63 = v1:MakeTab({
    Name = '\u{7834}\u{574f}\u{8005}\u{8c1c}\u{56e2}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v63:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Ethanoj1/EclipseMM2/master/Script', true))()
    end,
})
v63:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Ihaveash0rtnamefordiscord/Releases/main/MurderMystery2HighlightESP'))(' Watermelon ?')
    end,
})

local v64 = v1:MakeTab({
    Name = 'nico\u{4e0b}\u{4e00}\u{4e2a}\u{673a}\u{5668}\u{4eba}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v64:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/elonof/nicosbots-script/main/main.lua', true))()
    end,
})
v64:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/fartbutt69/Nico-s-Nextbot-Killer/main/script.lua', true))()
    end,
})
v1:MakeTab({
    Name = '\u{5c0f}\u{5077}\u{6a21}\u{62df}\u{5668}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/adrician/Thief-Simulator---GUI/main/Thief%20sim.lua', true))()
    end,
})
v1:MakeTab({
    Name = '\u{602a}\u{517d}\u{5b87}\u{5b99}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/oRWEIEcJ/raw'))()
    end,
})

local v65 = v1:MakeTab({
    Name = '\u{6c7d}\u{8f66}\u{7ecf}\u{9500}\u{5927}\u{4ea8}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v65:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/5o594Q0i/raw'))()
    end,
})
v65:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/03sAlt/BlueLockSeason2/main/README.md'))()
    end,
})
v65:AddButton({
    Name = '3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/IExpIoit/Script/main/Car%20Dealership%20Tycoon.lua'))()
    end,
})

local v66 = v1:MakeTab({
    Name = '\u{62f3}\u{51fb}\u{6a21}\u{62df}\u{5668}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v66:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/T4O1SA3q/raw'))()
    end,
})
v66:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Solx69/Shit-Boy-Hub-Main/main/Master.lua'))()
    end,
})
v1:MakeTab({
    Name = '\u{6050}\u{6016}\u{5976}\u{5976}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/o688Jvmn/raw'))()
    end,
})
v1:MakeTab({
    Name = '\u{6211}\u{7684}\u{9910}\u{5385}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/5R1Ch6kk/raw'))()
    end,
})

local v67 = v1:MakeTab({
    Name = '\u{9493}\u{9c7c}\u{6a21}\u{62df}\u{5668}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v67:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/reddythedev/Reddy-Hub/main/_Loader'))()
    end,
})
v67:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/bebedi15/SRM-Scripts/main/Bebedi9960/SRMHub'))()
    end,
})

local v68 = v1:MakeTab({
    Name = '\u{65d7}\u{5e1c}\u{6218}\u{4e89}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v68:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Infinity2346/Tect-Menu/main/Flag%20Wars.txt'))()
    end,
})
v68:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/otEg6PJV/raw'))()
    end,
})

local v69 = v1:MakeTab({
    Name = '\u{8d77}\u{5e8a}\u{6218}\u{4e89}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v69:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Alan0947383/Demonic-HUB-V2/main/S-C-R-I-P-T.lua', true))()
    end,
})
v69:AddButton({
    Name = '2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/7GrandDadPGN/VapeV4ForRoblox/main/NewMainScript.lua', true))()
    end,
})
v1:MakeTab({
    Name = '\u{6d3b}\u{8fc7}\u{6740}\u{624b}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Milan08Studio/ChairWare/main/main.lua'))()
    end,
})
v1:MakeTab({
    Name = '\u{57fa}\u{672c}\u{90fd}\u{662f}\u{6df7}\u{97f3}FNF',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/MariyaFurmanova/Library/main/BasicallyFNF', true))()
    end,
})
v1:MakeTab({
    Name = '\u{7d22}\u{7eb3}\u{91cc}\u{4e9a}\u{4e16}\u{754c}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Mangnex/Creature-of-Sonaria-Mobile/main/Temporal.lua'))()
    end,
})
v1:MakeTab({
    Name = '\u{5065}\u{8eab}\u{8054}\u{76df}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/GymLeague', true))()
    end,
})
v1:MakeTab({
    Name = '\u{9f99}\u{4e4b}\u{5192}\u{9669}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
}):AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Mangnex/Creature-of-Sonaria-Mobile/main/Temporal.lua'))()
    end,
})

local v70 = v1:MakeTab({
    Name = '\u{4fc4}\u{4ea5}\u{4fc4}\u{5dde}',
    Icon = 'rbxassetid://7733779610',
    PremiumOnly = false,
})

v70:AddButton({
    Name = '\u{5c0f}\u{5409}\u{7965}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/rbxluau/Roblox/main/ScriptHub.lua'))()
    end,
})
v70:AddButton({
    Name = 'fd',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Night5449791/LUA-SCRIPT/main/Protected_3946246775852348.txt'))()
    end,
})

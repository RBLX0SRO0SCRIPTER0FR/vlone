
getgenv().SecureMode = true

local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Rayfield/main/source'))()
local v2 = u1
local v3 = {
    Name = 'Kakah Menu Acesso',
    LoadingTitle = 'Inicializador Kakah Menu',
    LoadingSubtitle = 'by Kakah Menu',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Big Hub',
    },
    KeySystem = true,
    KeySettings = {
        Title = 'Inicializador Kakah Menu',
        Subtitle = 'Sistema de Chaves',
        Note = 'N\u{e3}o compartilhe sua Chave ou perder\u{e1} o Acesso!',
        FileName = 'KakahMenuKey',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = '202498423pyU',
    },
}
local v4 = u1.CreateWindow(v2, v3)
local _Universal = v4:CreateTab('Universal', 4483362458)

_Universal:CreateSection('LocalPlayer')
_Universal:CreateSlider({
    Name = 'Velocidade',
    Range = {16, 2000},
    Increment = 10,
    Suffix = 'Velocidade',
    CurrentValue = 10,
    Flag = 'Slider1',
    Callback = function(p6)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p6
    end,
})
_Universal:CreateSlider({
    Name = 'Altura do Pulo',
    Range = {50, 2000},
    Increment = 10,
    Suffix = 'Altura',
    CurrentValue = 10,
    Flag = 'Slider2',
    Callback = function(_)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = jp
    end,
})

local v7 = u1
local _Notify = u1.Notify
local v9 = {
    Title = 'Aviso',
    Content = 'Todas fun\u{e7}\u{f5}es acima tem ByPass e voc\u{ea}s n\u{e3}o ser\u{e3}o detectados!',
    Duration = 6.5,
    Image = 4483362458,
}
local v10 = {
    Ignore = {
        Name = 'Okay!',
        Callback = function()
            print('The user tapped Okay!')
        end,
    },
}

v9.Actions = v10

_Notify(v7, v9)

local _TodosKakahMenu = v4:CreateTab('Todos Kakah Menu', 4483362458)

_TodosKakahMenu:CreateSection('Kakah Menus')
_TodosKakahMenu:CreateDropdown({
    Name = 'Selecione uma op\u{e7}\u{e3}o',
    Options = {
        'Kakah Menu V3',
        'Kakah Menu V4',
        'Kakah Menu V6',
    },
    CurrentOption = 'Kakah Menu V6',
    Flag = 'Dropdown1',
    Callback = function(_)
        print(loading)
    end,
})
_TodosKakahMenu:CreateButton({
    Name = 'Kakah Menu V3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/KAKAZ1T/RoleplayV3/main/v3.txt'))()
    end,
})
_TodosKakahMenu:CreateButton({
    Name = 'Kakah Menu V4',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/KAKAZ1T/RoleplayV3/main/V4.txt'))()
    end,
})
_TodosKakahMenu:CreateButton({
    Name = 'Kakah Menu V6',
    Callback = function()
        local u12 = {}

        function getGun()
            local v13, v14, v15 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())
            local v16, v17 = v13(v14, v15)

            if v16 ~= nil then
                v17:IsA('ModuleScript')

                return 'ACS Normal'
            end
        end

        local v18 = getGun()

        print(tostring(v18))

        if v18 == 'ACS Normal' then
            local v19, v20, v21 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

            while true do
                local v22, v23 = v19(v20, v21)

                if v22 == nil then
                    break
                end

                v21 = v22

                if v23.Name == 'ACS_Animations' and (v23.Parent.Name ~= 'Knife' and (v23.Parent.Name ~= 'M67' and v23.Parent.Name ~= 'Flashbang')) then
                    table.insert(u12, v23.Parent.Name)
                end
            end
        elseif v18 == 'Possible ACS Guns' then
            game.StarterGui:SetCore('SendNotification', {
                Title = 'Aviso!',
                Text = 'N\u{c3}\u{a3}o foi detectado um sistema ACS neste jogo.',
                Icon = 'rbxassetid://10455493610',
                Duration = 5,
            })
        end

        function getACSVersion()
            local v24, v25, v26 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v27

                v26, v27 = v24(v25, v26)

                if v26 == nil then
                    break
                end
                if v27:IsA('Configuration') and v27.Name ~= 'Framework' then
                    return v27:FindFirstChild('GameRules') and 'ACS 2.0.1' or (v27:FindFirstChild('Config') and 'ACS 1.7 Sequence' or 'VERSION NOT SUPPORTED')
                end
            end
        end

        local v28 = getACSVersion()

        print(tostring(v28))

        function getConfig()
            local v29 = next
            local v30, v31 = game:GetService('ReplicatedStorage').ACS_Engine:GetDescendants()

            while true do
                local v32

                v31, v32 = v29(v30, v31)

                if v31 == nil then
                    break
                end
                if v32:IsA('ModuleScript') and v32.Name == 'Config' then
                    return v32
                end
            end
        end
        function getV()
            local v33, v34, v35 = pairs(game.ReplicatedStorage:GetDescendants())

            while true do
                local v36

                v35, v36 = v33(v34, v35)

                if v35 == nil then
                    break
                end
                if v36:IsA('Configuration') and v36.Name ~= 'Framework' then
                    return v36
                end
            end
        end

        local u37 = getV()
        local v38 = getConfig()

        print(tostring(u37))

        local _VirtualUser = game:GetService('VirtualUser')

        game:GetService('Players').LocalPlayer.Idled:connect(function()
            _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            wait(1)
            _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end)

        local u40 = {
            Enabled = false,
            ClassName = '-',
            ToggleKey = 'K',
            TeamCheck = false,
            VisibleCheck = false,
            TargetPart = 'Head',
            SilentAimMethod = 'Raycast',
            FOVRadius = 360,
            FOVVisible = false,
            ShowSilentAimTarget = false,
            MouseHitPrediction = false,
            MouseHitPredictionAmount = 1,
            HitChance = 100,
        }

        getgenv().SilentAimSettings = Settings

        local v41 = 'KakahMenuSilent'
        local _CurrentCamera = workspace.CurrentCamera
        local _Players = game:GetService('Players')
        local _RunService = game:GetService('RunService')
        local _GuiService = game:GetService('GuiService')
        local _UserInputService = game:GetService('UserInputService')

        game:GetService('HttpService')

        local _LocalPlayer = _Players.LocalPlayer

        _LocalPlayer:GetMouse()

        local _ = game.GetChildren
        local _GetPlayers = _Players.GetPlayers
        local _WorldToScreenPoint = _CurrentCamera.WorldToScreenPoint
        local _WorldToViewportPoint = _CurrentCamera.WorldToViewportPoint
        local _GetPartsObscuringTarget = _CurrentCamera.GetPartsObscuringTarget
        local _FindFirstChild = game.FindFirstChild
        local _RenderStepped = _RunService.RenderStepped
        local _ = _GuiService.GetGuiInset
        local _GetMouseLocation = _UserInputService.GetMouseLocation
        local _resume = coroutine.resume
        local _create = coroutine.create
        local u57 = {
            'Head',
            'HumanoidRootPart',
        }
        local _Square = Drawing.new('Square')

        _Square.Visible = false
        _Square.ZIndex = 999
        _Square.Color = Color3.fromRGB(54, 57, 241)
        _Square.Thickness = 20
        _Square.Size = Vector2.new(20, 20)
        _Square.Filled = true

        local _Circle = Drawing.new('Circle')

        _Circle.Thickness = 1
        _Circle.NumSides = 100
        _Circle.Radius = 180
        _Circle.Filled = false
        _Circle.Visible = false
        _Circle.ZIndex = 999
        _Circle.Transparency = 1
        _Circle.Color = Color3.fromRGB(54, 57, 241)

        function CalculateChance(p60)
            local v61 = math.floor(p60)

            return math.floor(Random.new().NextNumber(Random.new(), 0, 1) * 100) / 100 <= v61 / 100
        end

        if not isfolder(v41) then
            makefolder(v41)
        end
        if not isfolder(string.format('%s/%s', v41, tostring(game.PlaceId))) then
            makefolder(string.format('%s/%s', v41, tostring(game.PlaceId)))
        end

        local _ = listfiles(string.format('%s/%s', 'KakahMenuSilent', tostring(game.PlaceId)))

        local function u65(p62)
            local v63, v64 = _WorldToScreenPoint(_CurrentCamera, p62)

            return Vector2.new(v63.X, v63.Y), v64
        end
        local function u66()
            return _GetMouseLocation(_UserInputService)
        end
        local function u73(p67)
            local _Character = p67.Character
            local _Character2 = _LocalPlayer.Character

            if _Character or _Character2 then
                local v70 = _FindFirstChild(_Character, Options.TargetPart.Value) or _FindFirstChild(_Character, 'HumanoidRootPart')

                if v70 then
                    local v71 = #_GetPartsObscuringTarget(_CurrentCamera, {
                        v70.Position,
                        _Character2,
                        _Character,
                    }, {_Character2, _Character})
                    local v72 = v71 == 0 and true

                    if not v72 then
                        local _ = 0 < v71

                        v72 = false
                    end

                    return v72
                end
            end
        end
        local function u86()
            if Options.TargetPart.Value then
                local v74 = next
                local v75, v76 = _GetPlayers(_Players)
                local v77 = nil
                local v78 = nil

                while true do
                    local v79

                    v76, v79 = v74(v75, v76)

                    if v76 == nil then
                        break
                    end
                    if v79 ~= _LocalPlayer and (not Toggles.TeamCheck.Value or v79.Team ~= _LocalPlayer.Team) then
                        local _Character3 = v79.Character

                        if _Character3 and (not Toggles.VisibleCheck.Value or u73(v79)) then
                            local v81 = _FindFirstChild(_Character3, 'HumanoidRootPart')
                            local v82 = _FindFirstChild(_Character3, 'Humanoid')

                            if v81 and (v82 and (not v82 or v82.Health > 0)) then
                                local v83, v84 = u65(v81.Position)

                                if v84 then
                                    local _Magnitude = (u66() - v83).Magnitude

                                    if _Magnitude <= (v77 or (Options.Radius.Value or 2000)) then
                                        v78 = Options.TargetPart.Value == 'Random' and _Character3[u57[math.random(1, #u57)] ] or _Character3[Options.TargetPart.Value]
                                        v77 = _Magnitude
                                    end
                                end
                            end
                        end
                    end
                end

                return v78
            end
        end

        loadstring(game:HttpGet('https://raw.githubusercontent.com/Jxereas/UI-Libraries/main/notification_gui_library.lua', true))()

        local v87 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))():MakeWindow({
            Name = 'Kakah Menu Roleplay',
            HidePremium = true,
        })
        local v88 = v87:MakeTab({
            Name = 'Combat',
            PremiumOnly = false,
        })
        local v89 = v88:AddSection({
            Name = 'Op\u{e7}\u{f5}es do Silent',
        })

        v89:AddToggle({
            Name = 'Equipe Check',
            Default = u40.TeamCheck,
            Callback = function(p90)
                u40.TeamCheck = p90
            end,
        })
        v89:AddToggle({
            Name = 'Visible Check',
            Default = u40.VisibleCheck,
            Callback = function(p91)
                u40.VisibleCheck = p91
            end,
        })
        v89:AddDropdown({
            Name = 'Target',
            Default = u40.TargetPart,
            Options = {
                'Head',
                'HumanoidRootPart',
                'Random',
            },
            Callback = function(p92)
                u40.TargetPart = p92
            end,
        })
        v89:AddSlider({
            Name = 'Hit chance',
            Min = 0,
            Max = 100,
            Default = 100,
            Color = Color3.fromRGB(255, 255, 255),
            Callback = function(p93)
                u40.HitChance = p93
            end,
        })

        local v94 = v88:AddSection({
            Name = 'FOV',
        })

        v94:AddToggle({
            Name = 'Show FOV Circle',
            Callback = function(p95)
                _Circle.Visible = p95
                u40.FOVVisible = p95
            end,
        })
        v94:AddSlider({
            Name = 'FOV Radius',
            Min = 0,
            Max = 360,
            Default = 130,
            Callback = function(p96)
                _Circle.Radius = p96
                u40.FOVRadius = p96
            end,
        })
        v94:AddToggle({
            Name = 'Aim Target',
            Default = false,
            Callback = function(p97)
                _Square.Visible = p97
                u40.ShowSilentAimTarget = p97
            end,
        })

        local v98 = v87:MakeTab({
            Name = 'Guns Editor',
            PremiumOnly = false,
        })
        local v99 = v87:MakeTab({
            Name = 'Visuals',
            PremiumOnly = false,
        })
        local v100 = v87:MakeTab({
            Name = 'Player',
            PremiumOnly = false,
        })
        local v101 = v87:MakeTab({
            Name = 'Troll',
            PremiumOnly = false,
        })
        local v102 = v87:MakeTab({
            Name = 'Settings',
            PremiumOnly = false,
        })
        local v103 = v98:AddSection({
            Name = 'Gun Modifications',
        })

        v103:AddLabel('Only ACS - 2.0.1')
        v103:AddButton({
            Name = 'Inf Ammo',
            Callback = function()
                local v104, v105, v106 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

                while true do
                    local v107

                    v106, v107 = v104(v105, v106)

                    if v106 == nil then
                        break
                    end
                    if v107.Name == 'ACS_Animations' and (v107.Parent.Name ~= 'Knife' and (v107.Parent.Name ~= 'M67' and v107.Parent.Name ~= 'Flashbang')) then
                        if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                            MOD = v107.Parent.TGIRoleplay_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.Ammo = math.huge
                            SCRIPTMOD.AmmoInGun = math.huge
                            SCRIPTMOD.StoredAmmo = math.huge
                            SCRIPTMOD.MaxStoredAmmo = math.huge
                        else
                            MOD = v107.Parent.ACS_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.Ammo = math.huge
                            SCRIPTMOD.AmmoInGun = math.huge
                            SCRIPTMOD.StoredAmmo = math.huge
                            SCRIPTMOD.MaxStoredAmmo = math.huge
                        end
                    end
                end
            end,
        })
        v103:AddButton({
            Name = 'No Spread',
            Callback = function()
                local v108, v109, v110 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

                while true do
                    local v111

                    v110, v111 = v108(v109, v110)

                    if v110 == nil then
                        break
                    end
                    if v111.Name == 'ACS_Animations' and (v111.Parent.Name ~= 'Knife' and (v111.Parent.Name ~= 'M67' and v111.Parent.Name ~= 'Flashbang')) then
                        if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                            MOD = v111.Parent.TGIRoleplay_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.MinSpread = 0.00001
                            SCRIPTMOD.MaxSpread = 0.00002
                        else
                            MOD = v111.Parent.ACS_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.MinSpread = 0.00001
                            SCRIPTMOD.MaxSpread = 0.00002
                        end
                    end
                end
            end,
        })
        v103:AddButton({
            Name = 'No Recoil',
            Callback = function()
                local v112, v113, v114 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

                while true do
                    local v115

                    v114, v115 = v112(v113, v114)

                    if v114 == nil then
                        break
                    end
                    if v115.Name == 'ACS_Animations' and (v115.Parent.Name ~= 'Knife' and (v115.Parent.Name ~= 'M67' and v115.Parent.Name ~= 'Flashbang')) then
                        if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                            MOD = v115.Parent.TGIRoleplay_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.camRecoil.camRecoilUp = {0, 0}
                            SCRIPTMOD.camRecoil.camRecoilTilt = {0, 0}
                            SCRIPTMOD.camRecoil.camRecoilLeft = {0, 0}
                            SCRIPTMOD.camRecoil.camRecoilRight = {0, 0}
                            SCRIPTMOD.gunRecoil.gunRecoilUp = {0, 0}
                            SCRIPTMOD.gunRecoil.gunRecoilTilt = {0, 0}
                            SCRIPTMOD.gunRecoil.gunRecoilLeft = {0, 0}
                            SCRIPTMOD.gunRecoil.gunRecoilRight = {0, 0}
                        else
                            MOD = v115.Parent.ACS_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.camRecoil.camRecoilUp = {0, 0}
                            SCRIPTMOD.camRecoil.camRecoilTilt = {0, 0}
                            SCRIPTMOD.camRecoil.camRecoilLeft = {0, 0}
                            SCRIPTMOD.camRecoil.camRecoilRight = {0, 0}
                            SCRIPTMOD.gunRecoil.gunRecoilUp = {0, 0}
                            SCRIPTMOD.gunRecoil.gunRecoilTilt = {0, 0}
                            SCRIPTMOD.gunRecoil.gunRecoilLeft = {0, 0}
                            SCRIPTMOD.gunRecoil.gunRecoilRight = {0, 0}
                        end
                    end
                end
            end,
        })
        v103:AddButton({
            Name = 'No Bullet Drop',
            Callback = function()
                local v116, v117, v118 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

                while true do
                    local v119

                    v118, v119 = v116(v117, v118)

                    if v118 == nil then
                        break
                    end
                    if v119.Name == 'ACS_Animations' and (v119.Parent.Name ~= 'Knife' and (v119.Parent.Name ~= 'M67' and v119.Parent.Name ~= 'Flashbang')) then
                        if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                            MOD = v119.Parent.TGIRoleplay_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.BulletDrop = 0
                        else
                            MOD = v119.Parent.ACS_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.BulletDrop = 0
                        end
                    end
                end
            end,
        })
        v103:AddToggle({
            Name = 'AntiBreak',
            Default = false,
            Callback = function(p120)
                local v121, v122, v123 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

                while true do
                    local v124

                    v123, v124 = v121(v122, v123)

                    if v123 == nil then
                        break
                    end
                    if v124.Name == 'ACS_Animations' and (v124.Parent.Name ~= 'Knife' and (v124.Parent.Name ~= 'M67' and v124.Parent.Name ~= 'Flashbang')) then
                        if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                            MOD = v124.Parent.TGIRoleplay_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.CanBreak = p120
                        else
                            MOD = v124.Parent.ACS_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.CanBreak = p120
                        end
                    end
                end
            end,
        })
        v103:AddSlider({
            Name = 'Change Damage',
            Min = 5,
            Max = 500,
            Default = 5,
            Callback = function(p125)
                local v126, v127, v128 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

                while true do
                    local v129

                    v128, v129 = v126(v127, v128)

                    if v128 == nil then
                        break
                    end
                    if v129.Name == 'ACS_Animations' and (v129.Parent.Name ~= 'Knife' and (v129.Parent.Name ~= 'M67' and v129.Parent.Name ~= 'Flashbang')) then
                        if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                            MOD = v129.Parent.TGIRoleplay_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.MinDamage = p125
                        else
                            MOD = v129.Parent.ACS_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.MinDamage = p125
                        end
                    end
                end
            end,
        })
        v103:AddDropdown({
            Name = 'FireModeDrop',
            Default = 1,
            Options = {
                'Auto',
                'Burst',
                'Semi',
            },
            Callback = function(p130)
                if p130 == 'Auto' then
                    local v131, v132, v133 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

                    while true do
                        local v134

                        v133, v134 = v131(v132, v133)

                        if v133 == nil then
                            break
                        end
                        if v134.Name == 'ACS_Animations' and (v134.Parent.Name ~= 'Knife' and (v134.Parent.Name ~= 'M67' and v134.Parent.Name ~= 'Flashbang')) then
                            if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                                MOD = v134.Parent.TGIRoleplay_Settings
                                SCRIPTMOD = require(MOD)
                                SCRIPTMOD.ShootType = 3
                            else
                                MOD = v134.Parent.ACS_Settings
                                SCRIPTMOD = require(MOD)
                                SCRIPTMOD.ShootType = 3
                            end
                        end
                    end
                elseif p130 == 'Burst' then
                    local v135, v136, v137 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

                    while true do
                        local v138

                        v137, v138 = v135(v136, v137)

                        if v137 == nil then
                            break
                        end
                        if v138.Name == 'ACS_Animations' and (v138.Parent.Name ~= 'Knife' and (v138.Parent.Name ~= 'M67' and v138.Parent.Name ~= 'Flashbang')) then
                            if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                                MOD = v138.Parent.TGIRoleplay_Settings
                                SCRIPTMOD = require(MOD)
                                SCRIPTMOD.ShootType = 2
                            else
                                MOD = v138.Parent.ACS_Settings
                                SCRIPTMOD = require(MOD)
                                SCRIPTMOD.ShootType = 2
                            end
                        end
                    end
                elseif p130 == 'Semi' then
                    local v139, v140, v141 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

                    while true do
                        local v142

                        v141, v142 = v139(v140, v141)

                        if v141 == nil then
                            break
                        end
                        if v142.Name == 'ACS_Animations' and (v142.Parent.Name ~= 'Knife' and (v142.Parent.Name ~= 'M67' and v142.Parent.Name ~= 'Flashbang')) then
                            if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                                MOD = v142.Parent.TGIRoleplay_Settings
                                SCRIPTMOD = require(MOD)
                                SCRIPTMOD.ShootType = 1
                            else
                                MOD = v142.Parent.ACS_Settings
                                SCRIPTMOD = require(MOD)
                                SCRIPTMOD.ShootType = 1
                            end
                        end
                    end
                end
            end,
        })
        v103:AddTextbox({
            Name = 'BurstFireModeAmount',
            Default = '3',
            TextDisappear = false,
            Callback = function(_)
                local v143, v144, v145 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

                while true do
                    local v146

                    v145, v146 = v143(v144, v145)

                    if v145 == nil then
                        break
                    end
                    if v146.Name == 'ACS_Animations' and (v146.Parent.Name ~= 'Knife' and (v146.Parent.Name ~= 'M67' and v146.Parent.Name ~= 'Flashbang')) then
                        if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                            MOD = v146.Parent.TGIRoleplay_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.BurstShot = Options.BurstFireModeAmount.Value
                        else
                            MOD = v146.Parent.ACS_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.BurstShot = Options.BurstFireModeAmount.Value
                        end
                    end
                end
            end,
        })

        local v147 = v98:AddSection({
            Name = 'Gun Customize',
        })

        v147:AddDropdown({
            Name = 'SelectGunDrop',
            Default = 1,
            Options = u12,
            Callback = function(p148)
                MOD = game:GetService('Players').LocalPlayer.Backpack[p148].TGIRoleplay_Settings
            end,
        })
        v147:AddDropdown({
            Name = 'AttachScopeDrop',
            Default = 1,
            Options = {
                'Acog',
                'TA33 Acog',
                'PM II',
            },
            Callback = function(p149)
                if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                    MOD = game:GetService('Players').LocalPlayer.Backpack[Options.SelectGunDrop.Value].TGIRoleplay_Settings
                else
                    MOD = game:GetService('Players').LocalPlayer.Backpack[Options.SelectGunDrop.Value].ACS_Settings
                end

                SCRIPTMOD = require(MOD)
                SCRIPTMOD.SightAtt = ''
                SCRIPTMOD.SightAtt = p149
            end,
        })
        v147:AddDropdown({
            Name = 'AttachBarrelDrop',
            Default = 1,
            Options = {
                'Suppressor',
                'Flash Hider',
            },
            Callback = function(p150)
                if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                    MOD = game:GetService('Players').LocalPlayer.Backpack[u12].TGIRoleplay_Settings
                else
                    MOD = game:GetService('Players').LocalPlayer.Backpack[u12].ACS_Settings
                end

                SCRIPTMOD = require(MOD)
                SCRIPTMOD.SightAtt = ''
                SCRIPTMOD.SightAtt = p150
            end,
        })
        v147:AddDropdown({
            Name = 'AttachOthersUtiliesDrop',
            Default = 1,
            Options = {
                'Laser',
                'Bipod',
                'AN PEQ',
            },
            Callback = function(p151)
                if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                    MOD = game:GetService('Players').LocalPlayer.Backpack[u12].TGIRoleplay_Settings
                else
                    MOD = game:GetService('Players').LocalPlayer.Backpack[u12].ACS_Settings
                end

                SCRIPTMOD = require(MOD)
                SCRIPTMOD.SightAtt = ''
                SCRIPTMOD.SightAtt = p151
            end,
        })
        v147:AddButton({
            Name = 'Unequip all utilities',
            Callback = function()
                local _ = game.PlaceId == 9483667454

                MOD = game:GetService('Players').LocalPlayer.Backpack[u12].TGIRoleplay_Settings
                SCRIPTMOD = require(MOD)
                SCRIPTMOD.SightAtt = ''
                SCRIPTMOD.BarrelAtt = ''
                SCRIPTMOD.OtherAtt = ''
            end,
        })

        local v152 = v100:AddSection({
            Name = 'Character',
        })
        local v153 = v99:AddSection({
            Name = 'ESP',
        })
        local v154 = v99:AddSection({
            Name = 'Combat Visuals',
        })

        v99:AddSection({
            Name = 'Menu Visuals',
        })

        local v155 = v99:AddSection({
            Name = 'CrossHair',
        })
        local v156 = v101:AddSection({
            Name = 'Server',
        })

        v101:AddSection({
            Name = 'Players',
        })

        local v157 = v102:AddSection({
            Name = 'Menu Settings',
        })
        local v158 = v102:AddSection({
            Name = 'Misc',
        })
        local u159 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Sirius/request/library/esp/esp.lua'))()

        u159.whitelist = {}
        u159.blacklist = {}

        v153:AddToggle({
            Name = 'TeamESPtoggle',
            Default = false,
            Callback = function(p160)
                u159.options.teamCheck = p160
            end,
        })
        v153:AddToggle({
            Name = 'TeamColorEsp',
            Default = false,
            Callback = function(p161)
                u159.options.teamColor = p161
            end,
        })
        v153:AddLabel('ESP Color')
        v153:AddColorpicker({
            Name = 'ESPColorPicker',
            Default = Color3.fromRGB(37, 98, 255),
            Callback = function(p162)
                u159.options.whitelistColor = p162
                u159.options.outOfViewArrowsColor = p162
                u159.options.outOfViewArrowsOutlineColor = p162
                u159.options.nameColor = p162
                u159.options.boxesColor = p162
                u159.options.boxFillColor = p162
                u159.options.healthBarsColor = p162
                u159.options.healthTextColor = p162
                u159.options.distanceColor = p162
                u159.options.tracerColor = p162
                u159.options.chamsFillColor = p162
            end,
        })
        v153:AddToggle({
            Name = 'AtivarEsp',
            Default = false,
            Callback = function(p163)
                u159.options.visible = p163
            end,
        })
        v153:AddToggle({
            Name = 'Nome Players esp',
            Default = false,
            Callback = function(p164)
                u159.options.names = p164
            end,
        })
        v153:AddToggle({
            Name = 'outOfViewArrowsESPtoggle',
            Default = false,
            Callback = function(p165)
                u159.options.outOfViewArrows = p165
                u159.options.outOfViewArrowsFilled = p165
                u159.options.outOfViewArrowsOutline = p165
            end,
        })
        v153:AddToggle({
            Name = 'DistanciaEsp',
            Default = false,
            Callback = function(p166)
                u159.options.distance = p166
            end,
        })
        v153:AddToggle({
            Name = 'HealthBar',
            Default = false,
            Callback = function(p167)
                u159.options.healthBars = p167
            end,
        })
        v153:AddToggle({
            Name = 'Texto da Vida esp',
            Default = false,
            Callback = function(p168)
                u159.options.healthText = p168
            end,
        })
        v153:AddToggle({
            Name = 'BoxESP',
            Default = false,
            Callback = function(p169)
                u159.options.boxes = p169
            end,
        })
        v153:AddDropdown({
            Name = 'tracerOriginDrop',
            Default = 1,
            Options = {
                'Bottom',
                'Top',
                'Mouse',
            },
            Callback = function(p170)
                u159.options.tracerOrigin = p170
            end,
        })
        v153:AddToggle({
            Name = 'TracerESP',
            Default = false,
            Callback = function(p171)
                u159.options.tracers = p171
            end,
        })
        v153:AddToggle({
            Name = 'ESPToggle',
            Default = false,
            Callback = function(p172)
                u159.options.enabled = p172
                u159.options.visibleOnly = p172

                print(u159.options.enabled)
                print(u159.options.visibleOnly)
            end,
        })
        v154:AddToggle({
            Name = 'WeaponModel',
            Default = false,
            Callback = function(p173)
                g = p173

                if g == true then
                    local v174, v175, v176 = pairs(game:GetService('ReplicatedStorage').ACS_Engine.GunModels:GetDescendants())

                    while true do
                        local v177

                        v176, v177 = v174(v175, v176)

                        if v176 == nil then
                            break
                        end
                        if v177.ClassName == 'Part' or v177.ClassName == 'UnionOperation' then
                            v177.Color = p173

                            wait()
                        end
                    end
                end
            end,
        })
        v154:AddDropdown({
            Name = 'WeaponMaterialDrop',
            Default = 1,
            Options = {
                'SmoothPlastic',
                'Wood',
                'Slate',
                'Concrete',
                'CorrodedMetal',
                'DiamondPlate',
                'Foil',
                'Grass',
                'Ice',
                'Marble',
                'Granite',
                'Brick',
                'Pebble',
                'Sand',
                'Fabric',
                'Plastic',
                'Metal',
                'WoodPlanks',
                'Cobblestone',
                'Air',
                'Water',
                'Rock',
                'Glacier',
                'Snow',
                'Sandstone',
                'Mud',
                'Basalt',
                'Ground',
                'CrackedLava',
                'Neon',
                'Glass',
                'Asphalt',
                'LeafyGrass',
                'Salt',
                'Limestone',
                'Pavement',
                'ForceField',
            },
            Callback = function(p178)
                if true == true then
                    local v179, v180, v181 = pairs(game:GetService('ReplicatedStorage').ACS_Engine.GunModels:GetDescendants())

                    while true do
                        local v182

                        v181, v182 = v179(v180, v181)

                        if v181 == nil then
                            break
                        end
                        if v182.ClassName == 'Part' or v182.ClassName == 'UnionOperation' then
                            v182.Material = p178

                            wait()
                        end
                    end
                end
            end,
        })
        v155:AddToggle({
            Name = 'HabilitarCrossair',
            Default = false,
            Callback = function(p183)
                local v184, v185, v186 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetDescendants())

                while true do
                    local v187

                    v186, v187 = v184(v185, v186)

                    if v186 == nil then
                        break
                    end
                    if v187.Name == 'ACS_Animations' and (v187.Parent.Name ~= 'Knife' and (v187.Parent.Name ~= 'M67' and v187.Parent.Name ~= 'Flashbang')) then
                        if game.PlaceId == 9483667454 or game.PlaceId == 6911111094 then
                            MOD = v187.Parent.TGIRoleplay_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.CrossHair = p183
                            SCRIPTMOD.CenterDot = p183
                        else
                            MOD = v187.Parent.ACS_Settings
                            SCRIPTMOD = require(MOD)
                            SCRIPTMOD.CrossHair = p183
                            SCRIPTMOD.CenterDot = p183
                        end
                    end
                end
            end,
        })

        local u188 = require(v38)

        v152:AddSlider({
            Name = 'Change WalkSpeed',
            Default = 24,
            Min = 0,
            Max = 500,
            Callback = function(p189)
                u188.RunWalkSpeed = p189
            end,
        })
        v152:AddSlider({
            Name = 'Alterar Tempo WalkSpeed',
            Default = 24,
            Min = 0,
            Max = 500,
            Callback = function(p190)
                u188.CrouchWalkSpeed = p190
            end,
        })
        v152:AddSlider({
            Name = 'Alterar JumpPower',
            Default = 50,
            Min = 0,
            Max = 500,
            Callback = function(p191)
                game.Players.LocalPlayer.Character.Humanoid.JumpPower = p191
            end,
        })
        v152:AddSlider({
            Name = 'Alterar Campo de Vis\u{e3}o',
            Default = 70,
            Min = 70,
            Max = 120,
            Callback = function(p192)
                game.Workspace.Camera.FieldOfView = p192
            end,
        })
        v152:AddSlider({
            Name = 'Alterar Gravidade',
            Default = 192,
            Min = 0,
            Max = 1000,
            Callback = function(p193)
                game.Workspace.Gravity = p193
            end,
        })
        v152:AddSlider({
            Name = 'Alterar Hora Mundial',
            Default = 12,
            Min = 0,
            Max = 23,
            Callback = function(p194)
                game.Lighting.ClockTime = p194
            end,
        })
        v152:AddToggle({
            Name = 'InfStaminaToggle',
            Default = false,
            Callback = function()
                if u188.EnableStamina ~= true then
                    u188.EnableStamina = true
                else
                    u188.EnableStamina = false
                end
            end,
        })
        v152:AddToggle({
            Name = 'Remove JumpCooldown',
            Default = false,
            Callback = function()
                local _JumpCoolDown = u188.JumpCoolDown

                if u188.JumpCoolDown == 0 then
                    u188.JumpCoolDown = _JumpCoolDown
                else
                    u188.JumpCoolDown = 0
                end
            end,
        })
        v152:AddToggle({
            Name = 'Remove FallDamage',
            Default = false,
            Callback = function()
                if u188.EnableFallDamage ~= true then
                    u188.EnableFallDamage = true
                else
                    u188.EnableFallDamage = false
                end
            end,
        })
        v152:AddToggle({
            Name = 'Anti Drown',
            Default = false,
            Callback = function()
                if u188.CanDrown ~= true then
                    u188.CanDrown = true
                else
                    u188.CanDrown = false
                end
            end,
        })
        v152:AddToggle({
            Name = 'BunnyHob',
            Default = false,
            Callback = function()
                if u188.AntiBunnyHop ~= true then
                    u188.AntiBunnyHop = true
                else
                    u188.AntiBunnyHop = false
                end
            end,
        })
        v156:AddButton({
            Name = 'Crash Server',
            Callback = function()
                while true do
                    for _ = 1, 10 do
                        u37.Events.ServerBullet:FireServer(Vector3.new(0 / 0 / 0), Vector3.new(0 / 0 / 0))
                    end

                    task.wait()
                end
            end,
        })
        v156:AddButton({
            Name = 'Lag Server',
            Callback = function()
                u37.Events.ServerBullet:FireServer(Vector3.new(0 / 0 / 0), Vector3.new(0 / 0 / 0))
            end,
        })
        v156:AddToggle({
            Name = 'Loop Whizz Server',
            Default = false,
            Callback = function(p196)
                while p196 == true do
                    task.wait(0.1)

                    local v197, v198, v199 = pairs(game.Players:GetPlayers())

                    while true do
                        local v200

                        v199, v200 = v197(v198, v199)

                        if v199 == nil then
                            break
                        end

                        u37.Events.Whizz:FireServer(v200)
                    end
                end
            end,
        })
        v156:AddToggle({
            Name = 'Loop Supress Server',
            Default = false,
            Callback = function(p201)
                while p201 == true do
                    task.wait(0.1)

                    local v202, v203, v204 = pairs(game.Players:GetPlayers())

                    while true do
                        local v205

                        v204, v205 = v202(v203, v204)

                        if v204 == nil then
                            break
                        end

                        u37.Events.Suppression:FireServer(v205, 1)
                    end
                end
            end,
        })
        v157:AddButton({
            Name = 'Unload',
            Callback = function()
                OrionLib:Destroy()
            end,
        })
        v158:AddLabel('Username: ' .. game.Players.LocalPlayer.Name)
        v158:AddLabel('UserID: ' .. game.Players.LocalPlayer.UserId)
        v158:AddLabel('Exploit: ' .. identifyexecutor())
        v158:AddLabel('PlaceID: ' .. game.PlaceId)
        v158:AddButton({
            Name = 'Rejoin',
            Callback = function()
                game:GetService('TeleportService'):Teleport(game.PlaceId, game.Players.LocalPlayer)
            end,
        })
        _resume(_create(function()
            _RenderStepped:Connect(function()
                if Toggles.MousePosition.Value and Toggles.aim_Enabled.Value then
                    if u86() then
                        local v206, v207 = _WorldToViewportPoint(_CurrentCamera, (u86().Parent.PrimaryPart or u86()).Position)

                        _Square.Visible = v207
                        _Square.Position = Vector2.new(v206.X, v206.Y)
                    else
                        _Square.Visible = false
                        _Square.Position = Vector2.new()
                    end
                end
                if Toggles.Visible.Value then
                    _Circle.Visible = Toggles.Visible.Value
                    _Circle.Color = Options.Color.Value
                    _Circle.Position = workspace.CurrentCamera.ViewportSize / 2
                end
            end)
        end))
        OrionLib:Init()
    end,
})

local v208 = u1
local _Notify2 = u1.Notify
local v210 = {
    Title = 'Importante',
    Content = 'Seu HWID foi registrado no nosso Banco de Dados, caso voc\u{ea} mude de Dispositivo avise-n\u{f3}s: kakazit.com.br',
    Duration = 6.5,
    Image = 4483362458,
}
local v211 = {
    Ignore = {
        Name = 'Okay!',
        Callback = function()
            print('The user tapped Okay!')
        end,
    },
}

v210.Actions = v211

_Notify2(v208, v210)
_TodosKakahMenu:CreateSection('Outras')
_TodosKakahMenu:CreateButton({
    Name = 'Infinite Yield',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source', true))()
    end,
})
_TodosKakahMenu:CreateButton({
    Name = 'CMD-X',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/CMD-X/CMD-X/master/Source', true))()
    end,
})
_TodosKakahMenu:CreateButton({
    Name = 'Domain X',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/DomainX/main/source', true))()
    end,
})
_TodosKakahMenu:CreateButton({
    Name = 'ESP Universal',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ic3w0lf22/Unnamed-ESP/master/UnnamedESP.lua', true))()
    end,
})

local _Visuals = v4:CreateTab('Visuals', 4483362458)

_Visuals:CreateSection('Visuals')
_Visuals:CreateToggle({
    Name = 'Full Brilho',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/06iG6YkU', true))()
    end,
})
_Visuals:CreateToggle({
    Name = 'NoFog',
    CurrentValue = false,
    Flag = 'Toggle2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cavera165/scpts/main/NoFog', true))()
    end,
})

local _Configuraes = v4:CreateTab('Configura\u{e7}\u{f5}es', 4483362458)

_Configuraes:CreateSection('Configura\u{e7}\u{f5}es')
_Configuraes:CreateKeybind({
    Name = 'Encerrar o Inicializador KakahMenu',
    CurrentKeybind = 'RightCtrl',
    HoldToInteract = false,
    Flag = 'Keybind1',
    Callback = function(_)
        u1:Destroy()
    end,
})

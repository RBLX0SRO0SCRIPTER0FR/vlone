
local v1 = loadstring
local v2 = game
local v3 = getgenv
local _ = setclipboard

if not v3().Aimbot then
    v1(v2:HttpGet('https://raw.githubusercontent.com/Exunys/Aimbot-V2/main/Resources/Scripts/Raw%20Main.lua'))()

    local _Aimbot = v3().Aimbot
    local _Settings = _Aimbot.Settings
    local _FOVSettings = _Aimbot.FOVSettings
    local _Functions = _Aimbot.Functions
    local u8 = v1(v2:GetObjects('rbxassetid://7657867786')[1].Source)()
    local v9 = {
        'Head',
        'HumanoidRootPart',
        'Torso',
        'Left Arm',
        'Right Arm',
        'Left Leg',
        'Right Leg',
        'LeftHand',
        'RightHand',
        'LeftLowerArm',
        'RightLowerArm',
        'LeftUpperArm',
        'RightUpperArm',
        'LeftFoot',
        'LeftLowerLeg',
        'UpperTorso',
        'LeftUpperLeg',
        'RightFoot',
        'RightLowerLeg',
        'LowerTorso',
        'RightUpperLeg',
    }

    u8.UnloadCallback = _Functions.Exit

    local v10 = u8
    local v11 = u8.CreateWindow(v10, {
        Name = ':D\u{30fb} Aimbot Neptune Script',
        Themeable = {
            Image = '7059346386',
            Info = " by Pepsi's Exunys UI Library (interface)",
            Credit = false,
        },
        Background = '',
        Theme = [[{"__Designer.Colors.section":"ADC7FF","__Designer.Colors.topGradient":"1B242F","__Designer.Settings.ShowHideKey":"Enum.KeyCode.RightShift","__Designer.Colors.otherElementText":"54637D","__Designer.Colors.hoveredOptionBottom":"38667D","__Designer.Background.ImageAssetID":"","__Designer.Colors.unhoveredOptionTop":"407495","__Designer.Colors.innerBorder":"2C4168","__Designer.Colors.unselectedOption":"4E6EA0","__Designer.Background.UseBackgroundImage":true,"__Designer.Files.WorkspaceFile":"Aimbot V2","__Designer.Colors.main":"23A0FF","__Designer.Colors.outerBorder":"162943","__Designer.Background.ImageColor":"FFFFFF","__Designer.Colors.tabText":"C9DFF1","__Designer.Colors.elementBorder":"111D26","__Designer.Colors.sectionBackground":"0E141C","__Designer.Colors.selectedOption":"558AC2","__Designer.Colors.background":"11182A","__Designer.Colors.bottomGradient":"202B42","__Designer.Background.ImageTransparency":95,"__Designer.Colors.hoveredOptionTop":"4885A0","__Designer.Colors.elementText":"7692B8","__Designer.Colors.unhoveredOptionBottom":"5471C4"}]],
    })
    local v12 = v11:CreateTab({
        Name = '\u{fffd}\u{fffd} Param\u{e8}tre ',
    })
    local v13 = v11:CreateTab({
        Name = '\u{fffd}\u{fffd} FOV Settings',
    })
    local v14 = v11:CreateTab({
        Name = '\u{fffd}\u{fffd} Fonctions',
    })
    local v15 = v12:CreateSection({
        Name = '\u{fffd}\u{fffd} Aimbot Settings',
    })
    local v16 = v12:CreateSection({
        Name = '\u{fffd}\u{fffd} All Checks',
    })
    local v17 = v12:CreateSection({
        Name = '\u{fffd}\u{fffd} Cam\u{e9}ra',
    })
    local v18 = v13:CreateSection({
        Name = '\u{fffd}\u{fffd} Valeur',
    })
    local v19 = v13:CreateSection({
        Name = '\u{fffd}\u{fffd} Apparence',
    })
    local v20 = v14:CreateSection({
        Name = '\u{fffd}\u{fffd} Fonctions',
    })

    v15:AddToggle({
        Name = 'Activ\u{e9}',
        Value = _Settings.Enabled,
        Callback = function(p21, _)
            _Settings.Enabled = p21
        end,
    }).Default = _Settings.Enabled
    v15:AddToggle({
        Name = 'Basculation',
        Value = _Settings.Toggle,
        Callback = function(p22, _)
            _Settings.Toggle = p22
        end,
    }).Default = _Settings.Toggle
    _Settings.LockPart = v9[1]
    v15:AddDropdown({
        Name = 'Lock Partie Du Corp',
        Value = v9[1],
        Callback = function(p23, _)
            _Settings.LockPart = p23
        end,
        List = v9,
        Nothing = 'Head',
    }).Default = v9[1]
    v15:AddTextbox({
        Name = 'Hotkey',
        Value = _Settings.TriggerKey,
        Callback = function(p24, _)
            _Settings.TriggerKey = p24
        end,
    }).Default = _Settings.TriggerKey
    v15:AddSlider({
        Name = 'Sensibilit\u{e9}',
        Value = _Settings.Sensitivity,
        Callback = function(p25, _)
            _Settings.Sensitivity = p25
        end,
        Min = 0,
        Max = 1,
        Decimals = 2,
    }).Default = _Settings.Sensitivity
    v16:AddToggle({
        Name = 'Team Check',
        Value = _Settings.TeamCheck,
        Callback = function(p26, _)
            _Settings.TeamCheck = p26
        end,
    }).Default = _Settings.TeamCheck
    v16:AddToggle({
        Name = 'Wall Check',
        Value = _Settings.WallCheck,
        Callback = function(p27, _)
            _Settings.WallCheck = p27
        end,
    }).Default = _Settings.WallCheck
    v16:AddToggle({
        Name = 'Alive Check',
        Value = _Settings.AliveCheck,
        Callback = function(p28, _)
            _Settings.AliveCheck = p28
        end,
    }).Default = _Settings.AliveCheck
    v17:AddToggle({
        Name = 'Activ\u{e9} 3 \u{e8}me Personne',
        Value = _Settings.ThirdPerson,
        Callback = function(p29, _)
            _Settings.ThirdPerson = p29
        end,
    }).Default = _Settings.ThirdPerson
    v17:AddSlider({
        Name = 'Sensibilit\u{e9}',
        Value = _Settings.ThirdPersonSensitivity,
        Callback = function(p30, _)
            _Settings.ThirdPersonSensitivity = p30
        end,
        Min = 0.1,
        Max = 5,
        Decimals = 1,
    }).Default = _Settings.ThirdPersonSensitivity
    v18:AddToggle({
        Name = 'Activ\u{e9}',
        Value = _FOVSettings.Enabled,
        Callback = function(p31, _)
            _FOVSettings.Enabled = p31
        end,
    }).Default = _FOVSettings.Enabled
    v18:AddToggle({
        Name = 'Visible',
        Value = _FOVSettings.Visible,
        Callback = function(p32, _)
            _FOVSettings.Visible = p32
        end,
    }).Default = _FOVSettings.Visible
    v18:AddSlider({
        Name = 'Combien',
        Value = _FOVSettings.Amount,
        Callback = function(p33, _)
            _FOVSettings.Amount = p33
        end,
        Min = 10,
        Max = 300,
    }).Default = _FOVSettings.Amount
    v19:AddToggle({
        Name = 'Filled',
        Value = _FOVSettings.Filled,
        Callback = function(p34, _)
            _FOVSettings.Filled = p34
        end,
    }).Default = _FOVSettings.Filled
    v19:AddSlider({
        Name = 'Transparence',
        Value = _FOVSettings.Transparency,
        Callback = function(p35, _)
            _FOVSettings.Transparency = p35
        end,
        Min = 0,
        Max = 1,
        Decimal = 1,
    }).Default = _FOVSettings.Transparency
    v19:AddSlider({
        Name = 'Sides',
        Value = _FOVSettings.Sides,
        Callback = function(p36, _)
            _FOVSettings.Sides = p36
        end,
        Min = 3,
        Max = 60,
    }).Default = _FOVSettings.Sides
    v19:AddSlider({
        Name = 'Thickness',
        Value = _FOVSettings.Thickness,
        Callback = function(p37, _)
            _FOVSettings.Thickness = p37
        end,
        Min = 1,
        Max = 50,
    }).Default = _FOVSettings.Thickness
    v19:AddColorpicker({
        Name = 'Coleur',
        Value = _FOVSettings.Color,
        Callback = function(p38, _)
            _FOVSettings.Color = p38
        end,
    }).Default = _FOVSettings.Color
    v19:AddColorpicker({
        Name = 'Locked Coleurr',
        Value = _FOVSettings.LockedColor,
        Callback = function(p39, _)
            _FOVSettings.LockedColor = p39
        end,
    }).Default = _FOVSettings.LockedColor

    v20:AddButton({
        Name = 'R\u{e9}initialiser Param\u{e8}tre',
        Callback = function()
            _Functions.ResetSettings()
            u8.ResetAll()
        end,
    })
    v20:AddButton({
        Name = 'Red\u{e9}marrer',
        Callback = _Functions.Restart,
    })
    v20:AddButton({
        Name = 'Quitter',
        Callback = function()
            _Functions:Exit()
            u8.Unload()
        end,
    })
end

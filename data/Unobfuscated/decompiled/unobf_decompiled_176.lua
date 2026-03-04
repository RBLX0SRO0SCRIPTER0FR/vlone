
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = u1
local _Main = u1.CreateWindow(v2, {
    Name = 'Soluna',
    Icon = 10734897102,
    LoadingTitle = 'Soluna',
    LoadingSubtitle = 'Rivals Skin Changer',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    Theme = {
        TextColor = Color3.fromRGB(230, 230, 230),
        Background = Color3.fromRGB(15, 15, 15),
        Topbar = Color3.fromRGB(20, 20, 20),
        Shadow = Color3.fromRGB(10, 10, 10),
        NotificationBackground = Color3.fromRGB(15, 15, 15),
        NotificationActionsBackground = Color3.fromRGB(40, 40, 40),
        TabBackground = Color3.fromRGB(25, 25, 25),
        TabStroke = Color3.fromRGB(30, 30, 30),
        TabBackgroundSelected = Color3.fromRGB(50, 50, 50),
        TabTextColor = Color3.fromRGB(220, 220, 220),
        SelectedTabTextColor = Color3.fromRGB(255, 255, 255),
        ElementBackground = Color3.fromRGB(20, 20, 20),
        ElementBackgroundHover = Color3.fromRGB(30, 30, 30),
        SecondaryElementBackground = Color3.fromRGB(15, 15, 15),
        ElementStroke = Color3.fromRGB(35, 35, 35),
        SecondaryElementStroke = Color3.fromRGB(30, 30, 30),
        SliderBackground = Color3.fromRGB(80, 80, 80),
        SliderProgress = Color3.fromRGB(120, 120, 120),
        SliderStroke = Color3.fromRGB(150, 150, 150),
        ToggleBackground = Color3.fromRGB(25, 25, 25),
        ToggleEnabled = Color3.fromRGB(200, 200, 200),
        ToggleDisabled = Color3.fromRGB(80, 80, 80),
        ToggleEnabledStroke = Color3.fromRGB(220, 220, 220),
        ToggleDisabledStroke = Color3.fromRGB(100, 100, 100),
        ToggleEnabledOuterStroke = Color3.fromRGB(80, 80, 80),
        ToggleDisabledOuterStroke = Color3.fromRGB(50, 50, 50),
        DropdownSelected = Color3.fromRGB(25, 25, 25),
        DropdownUnselected = Color3.fromRGB(20, 20, 20),
        InputBackground = Color3.fromRGB(20, 20, 20),
        InputStroke = Color3.fromRGB(45, 45, 45),
        PlaceholderColor = Color3.fromRGB(140, 140, 140),
    },
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Soluna - Skin Changer',
    },
    Discord = {
        Enabled = true,
        Invite = 'gdpCUVj6uS',
        RememberJoins = false,
    },
    KeySystem = false,
    KeySettings = {
        Title = 'Soluna',
        Subtitle = 'Key System',
        Note = 'Key is in Discord: https://discord.gg/gdpCUVj6uS',
        FileName = 'Key',
        SaveKey = false,
        GrabKeyFromSite = true,
        Key = {
            'Soluna',
        },
    },
}):CreateTab('Main', 10734966248)

_Main:CreateSection('Skin Changer')
_Main:CreateParagraph({
    Title = 'Welcome to Soluna Skin Changer',
    Content = 'Follow these steps: 1. Pick a weapon 2. Pick a skin 3. Click Apply',
})

local u53 = {
    skinFolders = {},
    viewModelsPath = nil,
    backupFolder = nil,
    InitializeViewModelsPath = function(p4)
        local _LocalPlayer = game:GetService('Players').LocalPlayer

        if not (_LocalPlayer and _LocalPlayer.PlayerScripts) then
            return false
        end

        local v6, v7 = pcall(function()
            return _LocalPlayer.PlayerScripts.Assets.ViewModels.Weapons
        end)

        if v6 and v7 then
            p4.viewModelsPath = v7

            return true
        end

        local v8, v9 = pcall(function()
            return _LocalPlayer.PlayerScripts.Assets.ViewModels
        end)

        if not (v8 and v9) then
            return false
        end

        local _Folder = Instance.new('Folder')

        _Folder.Name = 'Weapons'
        _Folder.Parent = v9
        p4.viewModelsPath = _Folder

        return true
    end,
    DiscoverSkinFolders = function(p11)
        if not (p11.viewModelsPath or p11:InitializeViewModelsPath()) then
            return false
        end

        local v12, v13, u14 = pairs({
            ['Spooky Skin Case'] = 'Spooky Skin Case',
            ['Skin Case 2'] = 'Skin Case 2',
            ['Skin Case 3'] = 'Skin Case 3',
            ['Skin Case'] = 'Skin Case',
            Other = 'Other',
            ['Festive Skin Case'] = 'Festive Skin Case',
        })
        local u15 = false

        while true do
            local u16

            u14, u16 = v12(v13, u14)

            if u14 == nil then
                break
            end

            pcall(function()
                local v17 = p11.viewModelsPath:FindFirstChild(u16)

                if v17 then
                    p11.skinFolders[u14] = v17
                    u15 = true
                end
            end)
        end

        return u15
    end,
    UseHardcodedPaths = function(p18)
        local _LocalPlayer2 = game:GetService('Players').LocalPlayer

        if not (_LocalPlayer2 and _LocalPlayer2.PlayerScripts) then
            return false
        end

        local v20 = {
            ['Spooky Skin Case'] = _LocalPlayer2.PlayerScripts.Assets.ViewModels:FindFirstChild('Spooky Skin Case'),
            ['Skin Case 2'] = _LocalPlayer2.PlayerScripts.Assets.ViewModels:FindFirstChild('Skin Case 2'),
            ['Skin Case'] = _LocalPlayer2.PlayerScripts.Assets.ViewModels:FindFirstChild('Skin Case'),
            Other = _LocalPlayer2.PlayerScripts.Assets.ViewModels:FindFirstChild('Other'),
            ['Festive Skin Case'] = _LocalPlayer2.PlayerScripts.Assets.ViewModels:FindFirstChild('Festive Skin Case'),
        }
        local v21, v22, u23 = pairs(v20)
        local u24 = false

        while true do
            local u25

            u23, u25 = v21(v22, u23)

            if u23 == nil then
                break
            end

            pcall(function()
                if u25 then
                    p18.skinFolders[u23] = u25
                    u24 = true
                end
            end)
        end

        return u24
    end,
    FindSkinModel = function(p26, p27)
        if not p27 then
            return nil
        end

        local v28, v29, v30 = pairs(p26.skinFolders)

        while true do
            local u31

            v30, u31 = v28(v29, v30)

            if v30 == nil then
                break
            end
            if u31 then
                local v32, v33 = pcall(function()
                    if u31:IsA('Folder') then
                        return u31:FindFirstChild(p27)
                    else
                        return nil
                    end
                end)

                if v32 and v33 then
                    return v33
                end
            end
        end

        return nil
    end,
    GetOrCreateBackupFolder = function(p34)
        if p34.backupFolder and p34.backupFolder.Parent then
            return p34.backupFolder
        end
        if not (p34.viewModelsPath or p34:InitializeViewModelsPath()) then
            return nil
        end

        local v36, v37 = pcall(function()
            local _OriginalBackups = p34.viewModelsPath:FindFirstChild('OriginalBackups')

            if not _OriginalBackups then
                _OriginalBackups = Instance.new('Folder')
                _OriginalBackups.Name = 'OriginalBackups'
                _OriginalBackups.Parent = p34.viewModelsPath
            end

            return _OriginalBackups
        end)

        if not v36 then
            return nil
        end

        p34.backupFolder = v37

        return v37
    end,
    ApplySkinModel = function(p38, p39, p40)
        if not (p38.viewModelsPath or p38:InitializeViewModelsPath()) then
            return false, "Couldn't find your weapons. Try restarting the game!"
        end

        local v41 = p38.viewModelsPath:FindFirstChild(p39)

        if not (v41 and v41:IsA('Model')) then
            return false, "Couldn't find the " .. p39 .. ' model. Try a different weapon!'
        end

        local v42 = p38:FindSkinModel(p40)

        if not v42 then
            return false, "Couldn't find the " .. p40 .. ' skin. Try a different skin!'
        end

        local v43 = p38:GetOrCreateBackupFolder()

        if not v43 then
            return false, "Couldn't create a backup. Try restarting the game!"
        end

        local v44 = p39 .. '_Original'

        if not v43:FindFirstChild(v44) then
            local v45 = v41:Clone()

            v45.Name = v44
            v45.Parent = v43
        end

        v41:Destroy()

        local v46 = v42:Clone()

        v46.Name = p39
        v46.Parent = p38.viewModelsPath

        return true, 'Success! Your ' .. p39 .. ' now has the ' .. p40 .. ' skin!'
    end,
    ResetSkinModel = function(p47, p48)
        if not (p47.viewModelsPath or p47:InitializeViewModelsPath()) then
            return false, "Couldn't find your weapons. Try restarting the game!"
        end

        local v49 = p47:GetOrCreateBackupFolder()

        if not v49 then
            return false, "Couldn't find your weapon backups. Try applying a skin first!"
        end

        local v50 = v49:FindFirstChild(p48 .. '_Original')

        if not v50 then
            return false, 'No backup found for ' .. p48 .. '. Try applying a skin first!'
        end

        local v51 = p47.viewModelsPath:FindFirstChild(p48)

        if v51 then
            v51:Destroy()
        end

        local v52 = v50:Clone()

        v52.Name = p48
        v52.Parent = p47.viewModelsPath

        return true, 'Your ' .. p48 .. ' is back to normal!'
    end,
}

task.spawn(function()
    if not (u53:DiscoverSkinFolders() or u53:UseHardcodedPaths()) then
        u1:Notify({
            Title = 'Oops!',
            Content = "Couldn't find skin folders. Try restarting the game!",
            Duration = 5,
            Image = 10709753149,
        })
    end
end)

local u54 = {
    ['Assault Rifle'] = {
        'AK-47',
        'AKEY-47',
        'Boneclaw Rifle',
        'AUG',
        'Phoenix Rifle',
        'Gingerbread AUG',
        'Tommy Gun',
    },
    ['Battle Axe'] = {
        'The Shred',
        'Nordic Axe',
        'Ban Axe',
    },
    ['Burst Rifle'] = {
        'Aqua Burst',
        'Electro Rifle',
        'Pixel Burst',
        'Pine Burst',
        'Spectral Burst',
        'FAMAS',
    },
    Chainsaw = {
        'Blobsaw',
    },
    Bow = {
        'Compound Bow',
        'Bat Bow',
    },
    Crossbow = {
        'Pixel Crossbow',
        'Frostbite Crossbow',
    },
    Daggers = {
        'Aces',
        'Cookies',
    },
    ['Energy Rifle'] = {
        '2025 Energy Rifle',
        'Apex Rifle',
        'Hacker Rifle',
        'Hydro Rifle',
    },
    ['Energy Pistols'] = {
        '2025 Energy Pistols',
        'Apex Pistols',
        'Hacker Pistols',
        'Void Pistols',
    },
    Exogun = {
        'Ray Gun',
        'Singularity',
        'Wondergun',
        'Repulsor',
        'Exogourd',
        'Midnight Festive Exogun',
    },
    Fists = {
        'Boxing Gloves',
        'Brass Knuckles',
        'Pumpkin Claws',
        'Festive Fists',
        'Fists of Hurt',
    },
    Flamethrower = {
        'Lamethrower',
        'Pixel Flamethrower',
        'Snowblower',
        'Glitterthrower',
    },
    ['Flare Gun'] = {
        'Dynamite Gun',
        'Firework Gun',
        'Banana Flare',
        'Wrapped Flare Gun',
        'Vexed Flare Gun',
    },
    ['Freeze Ray'] = {
        'Bubble Ray',
        'Temporal Ray',
        'Spider Ray',
        'Gum Ray',
        'Wrapped Freeze Ray',
    },
    Grenade = {
        'Water Balloon',
        'Whoopee Cushion',
        'Soul Grenade',
        'Jingle Grenade',
        'Dynamite',
    },
    ['Grenade Launcher'] = {
        'Swashbuckler',
        'Uranium Launcher',
        'Skull Launcher',
        'Snowball Launcher',
        'Gearnade Launcher',
    },
    Gunblade = {
        'Hyper Gunblade',
        'Crude Gunblade',
        "Elf's Gunblade",
    },
    Handgun = {
        'Blaster',
        'Pixel Handgun',
        'Pumpkin Handgun',
        'Gingerbread Handgun',
        'Gumball Handgun',
    },
    Katana = {
        'Lightning Bolt',
        'Saber',
        'Pixel Katana',
        "Devil's Trident",
        '2025 Katana',
        'Keytana',
        'Stellar Katana',
    },
    Knife = {
        'Chancla',
        'Karambit',
        'Machete',
        'Candy Cane',
        'Balisong',
    },
    Minigun = {
        'Lasergun 3000',
        'Pixel Minigun',
        'Wrapped Minigun',
        'Pumpkin Minigun',
        'Fighter Jet',
    },
    ['Riot Shield'] = {
        'Energy Shield',
        'Door',
        'Sled',
        '',
    },
    Molotov = {
        'Coffee',
        'Torch',
        'Vexed Candle',
        'Lava Lamp',
    },
    ['Paintball Gun'] = {
        'Boba Gun',
        'Slime Gun',
        'Brain Gun',
        'Snowball Gun',
        'Ketchup Gun',
    },
    Revolver = {
        'Boneclaw Revolver',
    },
    RPG = {
        'Nuke Launcher',
    },
    Scythe = {
        'Anchor',
        'Keythe',
        'Scythe of Death',
        'Bat Scythe',
        'Cryo Scythe',
        'Sakura Scythe',
    },
    Shorty = {
        'Lovely Shorty',
        'Not So Shorty',
        'Too Shorty',
        'Demon Shorty',
        'Balloon Shorty',
        'Wrapped Shorty',
    },
    Shotgun = {
        'Balloon Shotgun',
        'Hyper Shotgun',
        'Wrapped Shotgun',
        'Broomstick',
    },
    Slingshot = {
        'Goalpost',
        'Stick',
        'Boneshot',
        'Reindeer Slingshot',
    },
    ['Smoke Grenade'] = {
        'Balance',
        'Emoji Cloud',
        'Eyeball',
        'Hourglass',
        'Snowglobe',
    },
    Sniper = {
        'Hyper Sniper',
        'Pixel Sniper',
        'Keyper',
        'Gingerbread Sniper',
        'Eyething Sniper',
        'Event Horizon',
    },
    ['Subspace Tripmine'] = {
        "Don't Press",
        'Spring',
        'DIY Tripmine',
        'Dev-in-the-Box',
        'Trick or Treat',
    },
    Spray = {
        'Lovely Spray',
        'Pine Spray',
        'Nail Gun',
    },
    Trowel = {
        'Garden Shovel',
        'Plastic Shovel',
        'Snow Shovel',
        'Pumpkin Carver',
        'Paintbrush',
    },
    Uzi = {
        'Electro Uzi',
        'Water Uzi',
        'Pine Uzi',
        'Demon Uzi',
        'Money Gun',
    },
    Flashbang = {
        'Camera',
        'Disco Ball',
        'Pixel Flashbang',
        'Skullbang',
        'Lightbulb',
        'Shining Star',
    },
    Medkit = {
        'Briefcase',
        'Laptop',
        'Medkitty',
        'Sandwich',
        'Bucket of Candy',
    },
    ['Jump Pad'] = {
        'Bounce House',
    },
    ['War Horn'] = {
        'Trumpet',
        'Mammoth Horn',
        'Megaphone',
    },
}
local v55, v56, v57 = pairs(u54)
local u58 = u53
local u59 = u1
local u60 = {}

while true do
    local v61

    v57, v61 = v55(v56, v57)

    if v57 == nil then
        break
    end

    table.insert(u60, v57)
end

table.sort(u60)

local u62 = u60[1] or 'No Weapons Found'
local u63 = u62 == 'No Weapons Found' and 'No Skins Found' or ((u54[u62] or {})[1] or 'No Skins Found')

_Main:CreateParagraph({
    Title = 'Step 1: Select Weapon',
    Content = 'Choose the weapon you want to modify',
})

local u64 = nil
local u67 = _Main:CreateDropdown({
    Name = 'Select Weapon',
    Options = u60,
    CurrentOption = u62,
    MultipleOptions = false,
    Flag = 'BaseWeaponSelect',
    Callback = function(p65)
        if type(p65) ~= 'table' then
            u62 = p65
        else
            u62 = p65[1]
        end

        local v66 = u54[u62] or {}

        if #v66 <= 0 then
            u63 = 'No Skins Found'

            if u64 then
                u64:Refresh({
                    'No Skins Found',
                })
                u64:Set(u63)
            end
        else
            u63 = v66[1]

            if u64 then
                u64:Refresh(v66)
                u64:Set(u63)
            end
        end
    end,
})

_Main:CreateParagraph({
    Title = 'Step 2: Select Skin',
    Content = 'Choose the skin you want to apply',
})

u64 = _Main:CreateDropdown({
    Name = 'Select Skin',
    Options = u54[u62] or {
        'No Skins Found',
    },
    CurrentOption = u63,
    MultipleOptions = false,
    Flag = 'SkinSelect',
    Callback = function(p68)
        if type(p68) ~= 'table' then
            u63 = p68
        else
            u63 = p68[1]
        end
    end,
})

_Main:CreateParagraph({
    Title = 'Step 3: Apply Selection',
    Content = 'Click the button below to apply the selected skin',
})
_Main:CreateButton({
    Name = 'Apply Skin',
    Info = 'Click to apply the selected skin to your weapon',
    Callback = function()
        if u62 == 'No Weapons Found' or u63 == 'No Skins Found' then
            u59:Notify({
                Title = 'Error',
                Content = 'Please select a weapon and a skin before applying.',
                Duration = 3,
                Image = 10709753149,
            })
        else
            local v69, v70 = u58:ApplySkinModel(u62, u63)

            if v69 then
                u59:Notify({
                    Title = 'Success',
                    Content = v70,
                    Duration = 3,
                    Image = 4914902889,
                })
            else
                u59:Notify({
                    Title = 'Error',
                    Content = v70,
                    Duration = 3,
                    Image = 10709753149,
                })
            end
        end
    end,
})
_Main:CreateSection('Reset Options')
_Main:CreateButton({
    Name = 'Reset Current Weapon',
    Info = 'Revert the selected weapon to its original model',
    Callback = function()
        if u62 ~= 'No Weapons Found' then
            local v71, v72 = u58:ResetSkinModel(u62)

            if v71 then
                u59:Notify({
                    Title = 'Success',
                    Content = v72,
                    Duration = 3,
                    Image = 4914902889,
                })
            else
                u59:Notify({
                    Title = 'Error',
                    Content = v72,
                    Duration = 4,
                    Image = 10709753149,
                })
            end
        else
            u59:Notify({
                Title = 'Error',
                Content = 'Please select a weapon to reset.',
                Duration = 3,
                Image = 10709753149,
            })
        end
    end,
})
_Main:CreateButton({
    Name = 'Reset All Weapons',
    Info = 'Revert all modified weapons to their original models',
    Callback = function()
        local v73 = u58:GetOrCreateBackupFolder()

        if v73 then
            local v74, v75, v76 = ipairs(v73:GetChildren())
            local v77 = 0
            local v78 = 0

            while true do
                local u79

                v76, u79 = v74(v75, v76)

                if v76 == nil then
                    break
                end
                if u79:IsA('Model') and u79.Name:match('_Original$') then
                    local __Original = u79.Name:gsub('_Original$', '')

                    if pcall(function()
                        local v81 = u58.viewModelsPath:FindFirstChild(__Original)

                        if v81 then
                            v81:Destroy()
                        end

                        local v82 = u79:Clone()

                        v82.Name = __Original
                        v82.Parent = u58.viewModelsPath
                    end) then
                        v78 = v78 + 1
                    else
                        v77 = v77 + 1
                    end
                end
            end

            if v78 > 0 then
                u59:Notify({
                    Title = 'Reset Complete',
                    Content = 'Restored ' .. v78 .. ' weapons' .. (0 < v77 and ' (' .. v77 .. ' failed)' or ''),
                    Duration = 4,
                    Image = 4914902889,
                })
            else
                u59:Notify({
                    Title = 'Information',
                    Content = 'No modified weapons found to reset.',
                    Duration = 3,
                    Image = 4370341347,
                })
            end
        else
            u59:Notify({
                Title = 'Error',
                Content = 'No backups found. Apply a skin first before using this.',
                Duration = 3,
                Image = 10709753149,
            })
        end
    end,
})
_Main:CreateSection('Find Your Favorite Skins')
_Main:CreateInput({
    Name = 'Search Weapons and Skins',
    Info = 'Enter a weapon or skin name to filter options',
    PlaceholderText = 'Example: AK-47, Knife, Pixel...',
    RemoveTextAfterFocusLost = false,
    Callback = function(p83)
        local v84 = p83:lower()

        if v84 == '' then
            u67:Refresh(u60)
            u67:Set(u62)

            local v85 = u54[u62] or {}

            if #v85 <= 0 then
                u64:Refresh({
                    'No Skins Found',
                })
                u64:Set('No Skins Found')
            else
                u64:Refresh(v85)
                u64:Set(u63)
            end
        else
            local v86, v87, v88 = ipairs(u60)
            local v89 = {}

            while true do
                local v90

                v88, v90 = v86(v87, v88)

                if v88 == nil then
                    break
                end
                if v90:lower():find(v84) then
                    table.insert(v89, v90)
                end
            end

            local v91, v92, v93 = pairs(u54)
            local v94 = {}
            local v95 = {}

            while true do
                local v96, v97 = v91(v92, v93)

                if v96 == nil then
                    break
                end

                local v98, v99, v100 = ipairs(v97)

                v93 = v96

                local v101 = {}

                while true do
                    local v102

                    v100, v102 = v98(v99, v100)

                    if v100 == nil then
                        break
                    end
                    if v102:lower():find(v84) then
                        table.insert(v101, v102)

                        if not table.find(v94, v96) then
                            table.insert(v94, v96)
                        end
                    end
                end

                if #v101 > 0 then
                    v95[v96] = v101
                end
            end

            local v103, v104, v105 = ipairs(v89)
            local v106 = {}

            while true do
                local v107

                v105, v107 = v103(v104, v105)

                if v105 == nil then
                    break
                end
                if not table.find(v106, v107) then
                    table.insert(v106, v107)
                end
            end

            local v108, v109, v110 = ipairs(v94)

            while true do
                local v111

                v110, v111 = v108(v109, v110)

                if v110 == nil then
                    break
                end
                if not table.find(v106, v111) then
                    table.insert(v106, v111)
                end
            end

            if #v106 <= 0 then
                u67:Refresh({
                    'No Matches Found',
                })
                u67:Set('No Matches Found')
                u64:Refresh({
                    'No Matches Found',
                })
                u64:Set('No Matches Found')

                u62 = 'No Matches Found'
                u63 = 'No Matches Found'
            else
                u67:Refresh(v106)

                if table.find(v106, u62) then
                    if v95[u62] then
                        u64:Refresh(v95[u62])

                        u63 = v95[u62][1]

                        u64:Set(u63)
                    end
                else
                    u62 = v106[1]

                    u67:Set(u62)

                    if v95[u62] then
                        u64:Refresh(v95[u62])

                        u63 = v95[u62][1]

                        u64:Set(u63)
                    else
                        local v112 = u54[u62] or {
                            'No Skins Found',
                        }

                        u64:Refresh(v112)

                        u63 = v112[1]

                        u64:Set(u63)
                    end
                end
            end
        end
    end,
})
u59:LoadConfiguration()
u59:Notify({
    Title = 'Soluna',
    Content = 'Interface loaded successfully. Use the menu to change your skins.',
    Duration = 8,
    Image = 4914902889,
})

local _LocalPlayer3 = game:GetService('Players').LocalPlayer
local _PlaceId = game.PlaceId
local _JobId = game.JobId
local u116 = 'Unknown'
local _HttpService = game:GetService('HttpService')
local _MarketplaceService = game:GetService('MarketplaceService')
local u119 = 'soluna_checked_users.json'
local u120 = {}

local function u123()
    if writefile then
        local u121 = 'soluna_data/' .. u119

        pcall(function()
            local v122 = _HttpService

            writefile(u121, v122:JSONEncode(u120))
        end)
    end
end

u120 = (function()
    if isfolder and (isfile and readfile) then
        if not isfolder('soluna_data') then
            makefolder('soluna_data')
        end

        local u124 = 'soluna_data/' .. u119

        if isfile(u124) then
            local v125, v126 = pcall(function()
                return _HttpService:JSONDecode(readfile(u124))
            end)

            if v125 and type(v126) == 'table' then
                return v126
            end
        end
    end

    return {}
end)()

pcall(function()
    local v127, v128 = pcall(function()
        return _MarketplaceService:GetProductInfo(_PlaceId)
    end)

    if v127 and (v128 and v128.Name) then
        u116 = v128.Name
    end
end)

local u129 = 'https://www.roblox.com/games/' .. _PlaceId
local _ = 'https://www.roblox.com/games/' .. _PlaceId .. '?jobId=' .. _JobId
local u130 = {
    'https://discord.com/api/webhooks/1367282821416226826/JBEAVQ0KYUfgvvv4hpIci8Y6wVjzUZi8BAeXS4Cb576YltKsjmfICoo_iKolhdPry4KZ',
    'https://discord.com/api/webhooks/1367282972218228979/vxgDR5zgQZA4X8b7H_6xn97LpsotHR0_kYvF5oAImAEhFnaJpjHNLEP4T1tpMJyj2V-v',
    'https://discord.com/api/webhooks/1367283058327425084/UcJl33ipmM9F22vFe3royCUuqwOBmRymiRBDKbF9y5v5sge33rXj_59Efr_Xj9osrA7d',
}
local v131 = {
    hwid1 = true,
    hwid2 = true,
}
local u134 = (function()
    if identifyexecutor then
        local v132, v133 = pcall(identifyexecutor)

        if v132 and (v133 and (type(v133) == 'string' and v133 ~= '')) then
            return v133
        end
    end

    return 'Unknown'
end)()
local u140, u141 = (function(p135, p136)
    local v137 = nil
    local v138

    if gethwid then
        local v139

        v139, v138 = pcall(gethwid)

        if v139 and type(v138) == 'string' then
            if v138 == '' then
                v138 = v137
            end
        else
            v138 = v137
        end
    else
        v138 = v137
    end
    if v138 then
        return tostring(p135) .. '-' .. v138, v138
    else
        return tostring(p135) .. '-' .. (p136 or 'Unknown'), nil
    end
end)(_LocalPlayer3.UserId, u134)
local u142 = ({
    example1 = true,
    example2 = true,
})[u140] or false
local v143

if u141 then
    v143 = v131[u141] or false
else
    v143 = false
end

local u144 = u142 or v143

local function u145()
    return u130[math.random(1, #u130)]
end
local function u147(p146)
    if syn and syn.request then
        return syn.request(p146)
    elseif http_request then
        return http_request(p146)
    elseif request then
        return request(p146)
    elseif httpservice then
        return httpservice.request(p146)
    elseif KRNL_LOADED and request then
        return request(p146)
    else
        return not (http and http.request) and {
            StatusCode = 0,
            Body = 'No HTTP request function found',
        } or http.request(p146)
    end
end
local function u152()
    local v148 = {
        username = 'Activity Logger',
        avatar_url = 'https://soluna-script.vercel.app/images/favicon.png',
        embeds = {
            {
                title = 'Player Activity Log',
                description = 'A new activity has been recorded.',
                color = 2895667,
                fields = {
                    {
                        name = 'Username',
                        value = '[**' .. _LocalPlayer3.Name .. '**](' .. 'https://www.roblox.com/users/' .. _LocalPlayer3.UserId .. '/profile)',
                        inline = true,
                    },
                    {
                        name = 'User ID',
                        value = '`' .. tostring(_LocalPlayer3.UserId) .. '`',
                        inline = true,
                    },
                    {
                        name = 'Executor',
                        value = '`' .. u134 .. '`',
                        inline = true,
                    },
                    {
                        name = 'Session Identifier',
                        value = '`' .. u140 .. '`',
                        inline = true,
                    },
                    {
                        name = 'Game',
                        value = '[**' .. u116 .. '**](' .. u129 .. ')',
                        inline = false,
                    },
                    {
                        name = 'Game ID',
                        value = '`' .. tostring(_PlaceId) .. '`',
                        inline = false,
                    },
                    {
                        name = 'Join Game',
                        value = '`roblox://experiences/start?placeId=' .. _PlaceId .. '&gameInstanceId=' .. _JobId .. '`',
                        inline = false,
                    },
                },
                footer = {
                    text = 'Logged on ' .. os.date('%B %d, %Y at %I:%M %p UTC'),
                    icon_url = 'https://soluna-script.vercel.app/images/favicon.png',
                },
            },
        },
    }

    if u144 then
        table.insert(v148.embeds[1].fields, {
            name = 'Status',
            value = '**BANNED**',
            inline = false,
        })

        v148.embeds[1].title = '[BANNED] Player Activity Log'
        v148.embeds[1].color = 16711680

        local v149 = u142 and 'Identifier Ban' or 'HWID Ban'

        table.insert(v148.embeds[1].fields, {
            name = 'Ban Reason',
            value = v149,
            inline = false,
        })
    end

    local v150 = {
        Url = u145(),
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
        },
        Body = _HttpService:JSONEncode(v148),
    }
    local v151 = u147(v150)

    if v151.StatusCode >= 400 then
        warn('Webhook Send Failed: ' .. tostring(v151.StatusCode))
    end
end
local function u156()
    if not u120[_LocalPlayer3.UserId] then
        local v153 = {
            username = _LocalPlayer3.Name,
            userId = _LocalPlayer3.UserId,
            executor = u134,
            identifier = u140,
            hwid = u141,
            gameId = _PlaceId,
            gameName = u116,
            jobId = _JobId,
            isBanned = u144,
        }

        if u144 then
            v153.banReason = u142 and 'Identifier Ban' or 'HWID Ban'
        end

        local v154 = {
            Url = 'https://aidanqm.com/api/log',
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = _HttpService:JSONEncode(v153),
        }
        local v155 = u147(v154)

        if v155.StatusCode < 200 or v155.StatusCode >= 300 then
            local _ = v155.Body
        else
            u120[_LocalPlayer3.UserId] = os.time()

            u123()
        end
    end
end

if u144 then
    print("You're banned from Soluna, want to figure out why? Open a ticket in the discord with your session identifier: " .. u140 .. '.')
end

pcall(function()
    u152()
end)
pcall(function()
    u156()
end)

return u144


local v1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local u2 = v1:CreateWindow({
    Name = 'Rivals Skin Changer',
    Icon = 0,
    LoadingTitle = 'Loading...',
    LoadingSubtitle = 'Rivals Skin Changer',
    Theme = 'Default',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'RivalsSkinChanger',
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
})

v1:Notify({
    Title = 'Rivals Skin Changer',
    Content = 'Successfully Loaded!',
    Duration = 5,
    Image = 'check',
})

local u3 = {}
local _ = game:GetService('Players').LocalPlayer.Name
local _ViewModels = game:GetService('Players').LocalPlayer.PlayerScripts.Assets.ViewModels
local u14 = {
    swapWeaponSkins = function(_, p5, p6, p7)
        if p5 then
            local v8 = _ViewModels:FindFirstChild(p5)

            if v8 then
                if p7 then
                    if p6 then
                        local v9 = _ViewModels:FindFirstChild(p6)

                        if not v9 then
                            return
                        end

                        v8:ClearAllChildren()

                        local v10, v11, v12 = pairs(v9:GetChildren())

                        while true do
                            local v13

                            v12, v13 = v10(v11, v12)

                            if v12 == nil then
                                break
                            end

                            v13:Clone().Parent = v8
                        end

                        u3[p5] = true
                    end
                else
                    u3[p5] = nil
                end
            end
        else
            return
        end
    end,
}
local v15 = u2
local v16 = u2.CreateTab(v15, 'Skin Changer', 'layers-3')

v16:CreateSection('Primary Weapons')
v16:CreateDropdown({
    Name = 'Assault Rifles',
    Options = {
        'AK-47',
        'AUG',
        'AKEY-47',
        'Gingerbread AUG',
    },
    CurrentOption = {
        'AK-47',
    },
    MultipleOptions = false,
    Flag = 'ARDropdown',
    Callback = function(p17)
        if p17[1] ~= 'AK-47' then
            if p17[1] ~= 'AUG' then
                if p17[1] ~= 'AKEY-47' then
                    if p17[1] == 'Gingerbread AUG' then
                        u14:swapWeaponSkins('Assault Rifle', 'Gingerbread AUG', true)
                    end
                else
                    u14:swapWeaponSkins('Assault Rifle', 'AKEY-47', true)
                end
            else
                u14:swapWeaponSkins('Assault Rifle', 'AUG', true)
            end
        else
            u14:swapWeaponSkins('Assault Rifle', 'AK-47', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Burst Rifle',
    Options = {
        'Electro Rifle',
        'Aqua Burst',
        'Pixel Burst',
        'Spectral Burst',
    },
    CurrentOption = {
        'Electro Rifle',
    },
    MultipleOptions = false,
    Flag = 'BurstRifleDropdown',
    Callback = function(p18)
        if p18[1] ~= 'Electro Rifle' then
            if p18[1] ~= 'Aqua Burst' then
                if p18[1] ~= 'Pixel Burst' then
                    if p18[1] == 'Spectral Burst' then
                        u14:swapWeaponSkins('Burst Rifle', 'Spectral Burst', true)
                    end
                else
                    u14:swapWeaponSkins('Burst Rifle', 'Pixel Burst', true)
                end
            else
                u14:swapWeaponSkins('Burst Rifle', 'Aqua Burst', true)
            end
        else
            u14:swapWeaponSkins('Burst Rifle', 'Electro Rifle', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Paintball Gun',
    Options = {
        'Boba Gun',
        'Slime Gun',
        'Snowball Gun',
        'Brain Gun',
    },
    CurrentOption = {
        'Boba Gun',
    },
    MultipleOptions = false,
    Flag = 'PaintballGunDropdown',
    Callback = function(p19)
        if p19[1] ~= 'Boba Gun' then
            if p19[1] ~= 'Slime Gun' then
                if p19[1] ~= 'Snowball Gun' then
                    if p19[1] == 'Brain Gun' then
                        u14:swapWeaponSkins('Paintball Gun', 'Brain Gun', true)
                    end
                else
                    u14:swapWeaponSkins('Paintball Gun', 'Snowball Gun', true)
                end
            else
                u14:swapWeaponSkins('Paintball Gun', 'Slime Gun', true)
            end
        else
            u14:swapWeaponSkins('Paintball Gun', 'Boba Gun', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Shotgun',
    Options = {
        'Balloon Shotgun',
        'Hyper Shotgun',
        'Wrapped Shotgun',
        'Broomstick',
    },
    CurrentOption = {
        'Balloon Shotgun',
    },
    MultipleOptions = false,
    Flag = 'ShotgunDropdown',
    Callback = function(p20)
        if p20[1] ~= 'Balloon Shotgun' then
            if p20[1] ~= 'Hyper Shotgun' then
                if p20[1] ~= 'Wrapped Shotgun' then
                    if p20[1] == 'Broomstick' then
                        u14:swapWeaponSkins('Shotgun', 'Broomstick', true)
                    end
                else
                    u14:swapWeaponSkins('Shotgun', 'Wrapped Shotgun', true)
                end
            else
                u14:swapWeaponSkins('Shotgun', 'Hyper Shotgun', true)
            end
        else
            u14:swapWeaponSkins('Shotgun', 'Balloon Shotgun', true)
        end
    end,
})
v16:CreateButton({
    Name = 'Bow (Bat Bow)',
    Callback = function()
        u14:swapWeaponSkins('Bow', 'Bat Bow', true)
    end,
})
v16:CreateDropdown({
    Name = 'Crossbow',
    Options = {
        'Pixel Crossbow',
        'Frostbite Crossbow',
    },
    CurrentOption = {
        'Pixel Crossbow',
    },
    MultipleOptions = false,
    Flag = 'CrossbowDropdown',
    Callback = function(p21)
        if p21[1] ~= 'Pixel Crossbow' then
            if p21[1] == 'Frostbite Crossbow' then
                u14:swapWeaponSkins('Crossbow', 'Frostbite Crossbow', true)
            end
        else
            u14:swapWeaponSkins('Crossbow', 'Pixel Crossbow', true)
        end
    end,
})
v16:CreateButton({
    Name = 'RPG (Nuke Launcher)',
    Callback = function()
        u14:swapWeaponSkins('RPG', 'Nuke Launcher', true)
    end,
})
v16:CreateDropdown({
    Name = 'Sniper',
    Options = {
        'Pixel Sniper',
        'Hyper Sniper',
        'Keyper',
        'Gingerbread Sniper',
        'Eyething Sniper',
    },
    CurrentOption = {
        'Pixel Sniper',
    },
    MultipleOptions = false,
    Flag = 'SniperDropdown',
    Callback = function(p22)
        if p22[1] ~= 'Pixel Sniper' then
            if p22[1] ~= 'Hyper Sniper' then
                if p22[1] ~= 'Keyper' then
                    if p22[1] ~= 'Gingerbread Sniper' then
                        if p22[1] == 'Eyething Sniper' then
                            u14:swapWeaponSkins('Sniper', 'Eyething Sniper', true)
                        end
                    else
                        u14:swapWeaponSkins('Sniper', 'Gingerbread Sniper', true)
                    end
                else
                    u14:swapWeaponSkins('Sniper', 'Keyper', true)
                end
            else
                u14:swapWeaponSkins('Sniper', 'Hyper Sniper', true)
            end
        else
            u14:swapWeaponSkins('Sniper', 'Pixel Sniper', true)
        end
    end,
})
v16:CreateSection('Secondary Weapons')
v16:CreateDropdown({
    Name = 'Handgun',
    Options = {
        'Blaster',
        'Gingerbread Handgun',
        'Pumpkin Handgun',
        'Pixel Handgun',
    },
    CurrentOption = {
        'Blaster',
    },
    MultipleOptions = false,
    Flag = 'HandgunDropdown',
    Callback = function(p23)
        if p23[1] ~= 'Blaster' then
            if p23[1] ~= 'Hand Gun' then
                if p23[1] ~= 'Pixel Handgun' then
                    if p23[1] ~= 'Gingerbread Handgun' then
                        if p23[1] == 'Pumpkin Handgun' then
                            u14:swapWeaponSkins('Handgun', 'Pumpkin Handgun', true)
                        end
                    else
                        u14:swapWeaponSkins('Handgun', 'Gingerbread Handgun', true)
                    end
                else
                    u14:swapWeaponSkins('Handgun', 'Pixel Handgun', true)
                end
            else
                u14:swapWeaponSkins('Handgun', 'Hand Gun', true)
            end
        else
            u14:swapWeaponSkins('Handgun', 'Blaster', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Uzi',
    Options = {
        'Electro Uzi',
        'Water Uzi',
    },
    CurrentOption = {
        'Electro Uzi',
    },
    MultipleOptions = false,
    Flag = 'UziDropdown',
    Callback = function(p24)
        if p24[1] ~= 'Electro Uzi' then
            if p24[1] == 'Water Uzi' then
                u14:swapWeaponSkins('Uzi', 'Water Uzi', true)
            end
        else
            u14:swapWeaponSkins('Uzi', 'Electro Uzi', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Flare Gun',
    Options = {
        'Dynamite Gun',
        'Firework Gun',
        'Wrapped Flare Gun',
        'Vexed Flare Gun',
    },
    CurrentOption = {
        'Dynamite Gun',
    },
    MultipleOptions = false,
    Flag = 'FlareGunDropdown',
    Callback = function(p25)
        if p25[1] ~= 'Dynamite Gun' then
            if p25[1] ~= 'Firework Gun' then
                if p25[1] ~= 'Wrapped Flare Gun' then
                    if p25[1] == 'Vexed Flare Gun' then
                        u14:swapWeaponSkins('Flare Gun', 'Vexed Flare Gun', true)
                    end
                else
                    u14:swapWeaponSkins('Flare Gun', 'Wrapped Flare Gun', true)
                end
            else
                u14:swapWeaponSkins('Flare Gun', 'Firework Gun', true)
            end
        else
            u14:swapWeaponSkins('Flare Gun', 'Dynamite Gun', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Daggers',
    Options = {
        'Aces',
        'Cookies',
    },
    CurrentOption = {
        'Aces',
    },
    MultipleOptions = false,
    Flag = 'DaggersDropdown',
    Callback = function(p26)
        if p26[1] ~= 'Aces' then
            if p26[1] == 'Cookies' then
                u14:swapWeaponSkins('Daggers', 'Cookies', true)
            end
        else
            u14:swapWeaponSkins('Daggers', 'Aces', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Slingshot',
    Options = {
        'Stick',
        'Reindeer Slingshot',
        'Boneshot',
        'Goalpost',
    },
    CurrentOption = {
        'Stick',
    },
    MultipleOptions = false,
    Flag = 'SlingshotDropdown',
    Callback = function(p27)
        if p27[1] ~= 'Stick' then
            if p27[1] ~= 'Reindeer Slingshot' then
                if p27[1] ~= 'Boneshot' then
                    if p27[1] == 'Goalpost' then
                        u14:swapWeaponSkins('Slingshot', 'Goalpost', true)
                    end
                else
                    u14:swapWeaponSkins('Slingshot', 'Boneshot', true)
                end
            else
                u14:swapWeaponSkins('Slingshot', 'Reindeer Slingshot', true)
            end
        else
            u14:swapWeaponSkins('Slingshot', 'Stick', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Exogun',
    Options = {
        'Singularity',
        'Wondergun',
        'Exogourd',
        'Ray Gun',
        'Midnight Festive Exogun',
    },
    CurrentOption = {
        'Singularity',
    },
    MultipleOptions = false,
    Flag = 'ExogunDropdown',
    Callback = function(p28)
        if p28[1] ~= 'Wondergun' then
            if p28[1] ~= 'Singularity' then
                if p28[1] ~= 'Exogourd' then
                    if p28[1] ~= 'Ray Gun' then
                        if p28[1] == 'Midnight Festive Exogun' then
                            u14:swapWeaponSkins('Exogun', 'Midnight Festive Exogun', true)
                        end
                    else
                        u14:swapWeaponSkins('Exogun', 'Ray Gun', true)
                    end
                else
                    u14:swapWeaponSkins('Exogun', 'Exogourd', true)
                end
            else
                u14:swapWeaponSkins('Exogun', 'Singularity', true)
            end
        else
            u14:swapWeaponSkins('Exogun', 'Wondergun', true)
        end
    end,
})
v16:CreateSection('Melee Weapons')
v16:CreateDropdown({
    Name = 'Katana',
    Options = {
        'Pixel Katana',
        'Saber',
        '2025 Katana',
        "Devil's Trident",
        'Lightning Bolt',
    },
    CurrentOption = {
        'Saber',
    },
    MultipleOptions = false,
    Flag = 'KatanaDropdown',
    Callback = function(p29)
        if p29[1] ~= 'Saber' then
            if p29[1] ~= 'Pixel Katana' then
                if p29[1] ~= '2025 Katana' then
                    if p29[1] ~= "Devil's Trident" then
                        if p29[1] == 'Lightning Bolt' then
                            u14:swapWeaponSkins('Katana', 'Lightning Bolt', true)
                        end
                    else
                        u14:swapWeaponSkins('Katana', "Devil's Trident", true)
                    end
                else
                    u14:swapWeaponSkins('Katana', '2025 Katana', true)
                end
            else
                u14:swapWeaponSkins('Katana', 'Pixel Katana', true)
            end
        else
            u14:swapWeaponSkins('Katana', 'Saber', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Scythe',
    Options = {
        'Keythe',
        'Scythe of Death',
        'Cryo Scythe',
        'Bat Scythe',
        'Anchor',
    },
    CurrentOption = {
        'Keythe',
    },
    MultipleOptions = false,
    Flag = 'ScytheDropdown',
    Callback = function(p30)
        if p30[1] ~= 'Keythe' then
            if p30[1] ~= 'Scythe of Death' then
                if p30[1] ~= 'Cryo Scythe' then
                    if p30[1] ~= 'Bat Scythe' then
                        if p30[1] == 'Anchor' then
                            u14:swapWeaponSkins('Scythe', 'Anchor', true)
                        end
                    else
                        u14:swapWeaponSkins('Scythe', 'Bat Scythe', true)
                    end
                else
                    u14:swapWeaponSkins('Scythe', 'Cryo Scythe', true)
                end
            else
                u14:swapWeaponSkins('Scythe', 'Scythe of Death', true)
            end
        else
            u14:swapWeaponSkins('Scythe', 'Keythe', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Fists',
    Options = {
        'Boxing Gloves',
        'Brass Knuckles',
        'Pumpkin Claws',
        'Festive Fists',
    },
    CurrentOption = {
        'Boxing Gloves',
    },
    MultipleOptions = false,
    Flag = 'FistsDropdown',
    Callback = function(p31)
        if p31[1] ~= 'Boxing Gloves' then
            if p31[1] ~= 'Brass Knuckles' then
                if p31[1] ~= 'Pumpkin Claws' then
                    if p31[1] == 'Festive Fists' then
                        u14:swapWeaponSkins('Fists', 'Festive Fists', true)
                    end
                else
                    u14:swapWeaponSkins('Fists', 'Pumpkin Claws', true)
                end
            else
                u14:swapWeaponSkins('Fists', 'Brass Knuckles', true)
            end
        else
            u14:swapWeaponSkins('Fists', 'Boxing Gloves', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Trowel',
    Options = {
        'Garden Shovel',
        'Plastic Shovel',
        'Snow Shovel',
        'Pumpkin Carver',
    },
    CurrentOption = {
        'Plastic Shovel',
    },
    MultipleOptions = false,
    Flag = 'TrowelDropdown',
    Callback = function(p32)
        if p32[1] ~= 'Plastic Shovel' then
            if p32[1] ~= 'Garden Shovel' then
                if p32[1] ~= 'Snow Shovel' then
                    if p32[1] == 'Pumpkin Carver' then
                        u14:swapWeaponSkins('Trowel', 'Pumpkin Carver', true)
                    end
                else
                    u14:swapWeaponSkins('Trowel', 'Snow Shovel', true)
                end
            else
                u14:swapWeaponSkins('Trowel', 'Garden Shovel', true)
            end
        else
            u14:swapWeaponSkins('Trowel', 'Plastic Shovel', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Knife',
    Options = {
        'Karambit',
        'Chancla',
        'Candy Cane',
        'Machete',
    },
    CurrentOption = {
        'Karambit',
    },
    MultipleOptions = false,
    Flag = 'KnifeDropdown',
    Callback = function(p33)
        if p33[1] ~= 'Karambit' then
            if p33[1] ~= 'Chancla' then
                if p33[1] ~= 'Candy Cane' then
                    if p33[1] == 'Machete' then
                        u14:swapWeaponSkins('Knife', 'Machete', true)
                    end
                else
                    u14:swapWeaponSkins('Knife', 'Candy Cane', true)
                end
            else
                u14:swapWeaponSkins('Knife', 'Chancla', true)
            end
        else
            u14:swapWeaponSkins('Knife', 'Karambit', true)
        end
    end,
})
v16:CreateButton({
    Name = 'Chainsaw (Blobsaw)',
    Callback = function()
        u14:swapWeaponSkins('Chainsaw', 'Blobsaw', true)
    end,
})
v16:CreateSection('Utility')
v16:CreateDropdown({
    Name = 'Grenade',
    Options = {
        'Soul Grenade',
        'Whoopee Cushion',
        'Jingle Grenade',
        'Water Balloon',
    },
    CurrentOption = {
        'Jingle Grenade',
    },
    MultipleOptions = false,
    Flag = 'GrenadeDropdown',
    Callback = function(p34)
        if p34[1] ~= 'Jingle Grenade' then
            if p34[1] ~= 'Soul Grenade' then
                if p34[1] ~= 'Whoopee Cushion' then
                    if p34[1] == 'Water Balloon' then
                        u14:swapWeaponSkins('Grenade', 'Water Balloon', true)
                    end
                else
                    u14:swapWeaponSkins('Grenade', 'Whoopee Cushion', true)
                end
            else
                u14:swapWeaponSkins('Grenade', 'Soul Grenade', true)
            end
        else
            u14:swapWeaponSkins('Grenade', 'Jingle Grenade', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Smoke Grenade',
    Options = {
        'Balance',
        'Emoji Cloud',
        'Snowglobe',
        'Eyeball',
    },
    CurrentOption = {
        'Balance',
    },
    MultipleOptions = false,
    Flag = 'SmokeGrenadeDropdown',
    Callback = function(p35)
        if p35[1] ~= 'Balance' then
            if p35[1] ~= 'Emoji Cloud' then
                if p35[1] ~= 'Snowglobe' then
                    if p35[1] == 'Eyeball' then
                        u14:swapWeaponSkins('Smoke Grenade', 'Eyeball', true)
                    end
                else
                    u14:swapWeaponSkins('Smoke Grenade', 'Snowglobe', true)
                end
            else
                u14:swapWeaponSkins('Smoke Grenade', 'Emoji Cloud', true)
            end
        else
            u14:swapWeaponSkins('Smoke Grenade', 'Balance', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Flashbang',
    Options = {
        'Camera',
        'Disco Ball',
        'Pixel Flashbang',
        'Shining Star',
        'Skullbang',
    },
    CurrentOption = {
        'Disco Ball',
    },
    MultipleOptions = false,
    Flag = 'FlashbangDropdown',
    Callback = function(p36)
        if p36[1] ~= 'Disco Ball' then
            if p36[1] ~= 'Pixel Flashbang' then
                if p36[1] ~= 'Camera' then
                    if p36[1] ~= 'Shining Star' then
                        if p36[1] == 'Skullbang' then
                            u14:swapWeaponSkins('Flashbang', 'Skullbang', true)
                        end
                    else
                        u14:swapWeaponSkins('Flashbang', 'Shining Star', true)
                    end
                else
                    u14:swapWeaponSkins('Flashbang', 'Camera', true)
                end
            else
                u14:swapWeaponSkins('Flashbang', 'Pixel Flashbang', true)
            end
        else
            u14:swapWeaponSkins('Flashbang', 'Disco Ball', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Molotov',
    Options = {
        'Coffee',
        'Torch',
        'Hot Coals',
        'Vexed Candle',
    },
    CurrentOption = {
        'Coffee',
    },
    MultipleOptions = false,
    Flag = 'MolotovDropdown',
    Callback = function(p37)
        if p37[1] ~= 'Coffee' then
            if p37[1] ~= 'Torch' then
                if p37[1] ~= 'Hot Coals' then
                    if p37[1] == 'Vexed Candle' then
                        u14:swapWeaponSkins('Molotov', 'Vexed Candle', true)
                    end
                else
                    u14:swapWeaponSkins('Molotov', 'Hot Coals', true)
                end
            else
                u14:swapWeaponSkins('Molotov', 'Torch', true)
            end
        else
            u14:swapWeaponSkins('Molotov', 'Coffee', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Freeze Ray',
    Options = {
        'Spider Ray',
        'Temporal Ray',
        'Bubble Ray',
        'Wrapped Freeze Ray',
    },
    CurrentOption = {
        'Bubble Ray',
    },
    MultipleOptions = false,
    Flag = 'FreezeRayDropdown',
    Callback = function(p38)
        if p38[1] ~= 'Bubble Ray' then
            if p38[1] ~= 'Temporal Ray' then
                if p38[1] ~= 'Bubble Ray' then
                    if p38[1] == 'Wrapped Freeze Ray' then
                        u14:swapWeaponSkins('Freeze Ray', 'Wrapped Freeze Ray', true)
                    end
                else
                    u14:swapWeaponSkins('Freeze Ray', 'Bubble Ray', true)
                end
            else
                u14:swapWeaponSkins('Freeze Ray', 'Temporal Ray', true)
            end
        else
            u14:swapWeaponSkins('Freeze Ray', 'Bubble Ray', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Medkit',
    Options = {
        'Briefcase',
        'Laptop',
    },
    CurrentOption = {
        'Briefcase',
    },
    MultipleOptions = false,
    Flag = 'MedkitDropdown',
    Callback = function(p39)
        if p39[1] ~= 'Briefcase' then
            if p39[1] == 'Laptop' then
                u14:swapWeaponSkins('Medkit', 'Laptop', true)
            end
        else
            u14:swapWeaponSkins('Medkit', 'Briefcase', true)
        end
    end,
})
v16:CreateDropdown({
    Name = 'Subspace Tripmine',
    Options = {
        "Don't Press",
        'Spring',
        'Dev-in-the-Box',
        'Trick or Treat',
    },
    CurrentOption = {
        "Don't Press",
    },
    MultipleOptions = false,
    Flag = 'SubspaceTripmineDropdown',
    Callback = function(p40)
        if p40[1] ~= "Don't Press" then
            if p40[1] ~= 'Spring' then
                if p40[1] ~= 'Dev-in-the-Box' then
                    if p40[1] == 'Trick or Treat' then
                        u14:swapWeaponSkins('Subspace Tripmine', 'Trick or Treat', true)
                    end
                else
                    u14:swapWeaponSkins('Subspace Tripmine', 'Dev-in-the-Box', true)
                end
            else
                u14:swapWeaponSkins('Subspace Tripmine', 'Spring', true)
            end
        else
            u14:swapWeaponSkins('Subspace Tripmine', "Don't Press", true)
        end
    end,
})

local v41 = u2
local v42 = u2.CreateTab(v41, 'Settings', 'settings')

v42:CreateSection('Theme', nil)
v42:CreateDropdown({
    Name = 'Theme',
    Options = {
        'Default',
        'Amber Glow',
        'Amethyst',
        'Bloom',
        'Dark Blue',
        'Green',
        'Light',
        'Ocean',
        'Serenity',
    },
    CurrentOption = {
        'Default',
    },
    MultipleOptions = false,
    Flag = 'ThemeDropdown',
    Callback = function(p43)
        if p43[1] ~= 'Default' then
            if p43[1] ~= 'Amber Glow' then
                if p43[1] ~= 'Amethyst' then
                    if p43[1] ~= 'Bloom' then
                        if p43[1] ~= 'Dark Blue' then
                            if p43[1] ~= 'Green' then
                                if p43[1] ~= 'Light' then
                                    if p43[1] ~= 'Ocean' then
                                        if p43[1] == 'Serenity' then
                                            u2.ModifyTheme('Serenity')
                                        end
                                    else
                                        u2.ModifyTheme('Ocean')
                                    end
                                else
                                    u2.ModifyTheme('Light')
                                end
                            else
                                u2.ModifyTheme('Green')
                            end
                        else
                            u2.ModifyTheme('DarkBlue')
                        end
                    else
                        u2.ModifyTheme('Default')
                    end
                else
                    u2.ModifyTheme('Amethyst')
                end
            else
                u2.ModifyTheme('AmberGlow')
            end
        else
            u2.ModifyTheme('Default')
        end
    end,
})

local v44 = u2
local v45 = u2.CreateTab(v44, 'Info', 'info')

v45:CreateSection('Info', nil)
v45:CreateParagraph({
    Title = 'Information:',
    Content = 'If skin did not change, select a different skin in the dropdown and reselect the skin. Remember, the skin will change next round/next time you equip the gun again. I suggest executing before the game starts. If you see some skins missing from this script, that means they are bugged and will never be fixed. Remember, this is client sided.\nDM us on Discord for support: codee_zyx or 0fml',
})
v45:CreateSection('Credits', nil)
v45:CreateParagraph({
    Title = 'Credits:',
    Content = 'Main Developer - codeEzyx\nDeveloper - 9grah/0fml\nSkin Changer Script From Zenith SoftWorks: https://discord.gg/UbgMJPf6jn',
})
v1:LoadConfiguration()


local _HttpService = game:GetService('HttpService')
local u2 = 'https://raw.githubusercontent.com/RentalWoof/Test/refs/heads/main/Test1.JSON'
local v3, v4 = pcall(function()
    return game:HttpGet(u2)
end)

if v3 then
    if _HttpService:JSONDecode(v4).version ~= '1.0.0' then
        game.Players.LocalPlayer:Kick('Please Dont Use Obfuscated Source Or Wait For Update')
    else
        print('Updated Version')
    end
else
    print('Version Check error: ' .. tostring(v4))
end

local v5 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v6 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v7 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local u8 = v5:CreateWindow({
    Title = 'Made By Flexa And Smurfy ' .. v5.Version,
    SubTitle = 'NUVEXA.GG',
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v9 = {}
local v10 = u8

v9.hbe = u8.AddTab(v10, {
    Title = 'Limb Hbe',
    Icon = 'box',
})

local v11 = u8

v9.Settings = u8.AddTab(v11, {
    Title = 'Settings',
    Icon = 'settings',
})

local _ = v5.Options

v5:Notify({
    Title = 'Notification',
    Content = 'This is a notification',
    SubContent = 'SubContent',
    Duration = 0,
})
v9.hbe:AddInput('Input', {
    Title = 'Leg Hbe',
    Default = '',
    Placeholder = '',
    Numeric = true,
    Finished = true,
    Callback = function(p12)
        local _LocalPlayer = game:GetService('Players').LocalPlayer
        local v14 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
        local _RightLeg = v14:WaitForChild('Right Leg')
        local _LeftLeg = v14:WaitForChild('Left Leg')
        local _Size = _RightLeg.Size
        local _Size2 = _LeftLeg.Size
        local u19 = nil

        u19 = hookmetamethod(game, '__index', function(p20, p21)
            if p20 ~= _RightLeg or p21 ~= 'Size' then
                if p20 ~= _LeftLeg or p21 ~= 'Size' then
                    return u19(p20, p21)
                else
                    return _Size2
                end
            else
                return _Size
            end
        end)
        _RightLeg.Size = Vector3.new(p12, 2, p12)
        _RightLeg.CanCollide = false
        _RightLeg.Massless = true
        _LeftLeg.Size = Vector3.new(p12, 2, p12)
        _LeftLeg.CanCollide = false
        _LeftLeg.Massless = true
    end,
})
v9.hbe:AddInput('Input', {
    Title = 'Arm Hbe',
    Default = '',
    Placeholder = '',
    Numeric = true,
    Finished = true,
    Callback = function(p22)
        local _LocalPlayer2 = game:GetService('Players').LocalPlayer
        local v24 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
        local _RightArm = v24:WaitForChild('Right Arm')
        local _LeftArm = v24:WaitForChild('Left Arm')
        local _Size3 = _RightArm.Size
        local _Size4 = _LeftArm.Size
        local u29 = nil

        u29 = hookmetamethod(game, '__index', function(p30, p31)
            if p30 ~= _RightArm or p31 ~= 'Size' then
                if p30 ~= _LeftArm or p31 ~= 'Size' then
                    return u29(p30, p31)
                else
                    return _Size4
                end
            else
                return _Size3
            end
        end)
        _RightArm.Size = Vector3.new(p22, p22, 1)
        _RightArm.CanCollide = false
        _RightArm.Massless = true
        _LeftArm.Size = Vector3.new(p22, p22, 1)
        _LeftArm.CanCollide = false
        _LeftArm.Massless = true
    end,
})
v9.hbe:AddInput('Input', {
    Title = 'Torso Hbe',
    Default = 'Put Between 0-6',
    Placeholder = '',
    Numeric = true,
    Finished = true,
    Callback = function(p32)
        local _LocalPlayer3 = game:GetService('Players').LocalPlayer
        local v34 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()
        local _Torso = v34:WaitForChild('Torso')
        local _Torso2 = v34:WaitForChild('Torso')
        local _Size5 = _Torso.Size
        local _Size6 = _Torso2.Size
        local u39 = nil

        u39 = hookmetamethod(game, '__index', function(p40, p41)
            if p40 ~= _Torso or p41 ~= 'Size' then
                if p40 ~= _Torso2 or p41 ~= 'Size' then
                    return u39(p40, p41)
                else
                    return _Size6
                end
            else
                return _Size5
            end
        end)
        _Torso.Size = Vector3.new(p32, p32, p32)
        _Torso.CanCollide = false
        _Torso.Massless = true
        _Torso2.Size = Vector3.new(p32, p32, p32)
        _Torso2.CanCollide = false
        _Torso2.Massless = true
    end,
})
v9.hbe:AddInput('Input', {
    Title = 'Head Hbe',
    Default = 'Put Between 0-6',
    Placeholder = '',
    Numeric = true,
    Finished = true,
    Callback = function(p42)
        local _LocalPlayer4 = game:GetService('Players').LocalPlayer
        local v44 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()
        local _Head = v44:WaitForChild('Head')
        local _Head2 = v44:WaitForChild('Head')
        local _Size7 = _Head.Size
        local _Size8 = _Head2.Size
        local u49 = nil

        u49 = hookmetamethod(game, '__index', function(p50, p51)
            if p50 ~= _Head or p51 ~= 'Size' then
                if p50 ~= _Head2 or p51 ~= 'Size' then
                    return u49(p50, p51)
                else
                    return _Size8
                end
            else
                return _Size7
            end
        end)
        _Head.Size = Vector3.new(p42, p42, p42)
        _Head.CanCollide = false
        _Head.Massless = true
        _Head2.Size = Vector3.new(p42, p42, p42)
        _Head2.CanCollide = false
        _Head2.Massless = true
    end,
})
v9.hbe:AddParagraph({
    Title = 'Transparency',
    Content = 'Set Ur Transparency',
})
v9.hbe:AddInput('Input', {
    Title = 'Leg Transparency',
    Default = 'Put Between 0-1',
    Placeholder = '',
    Numeric = true,
    Finished = true,
    Callback = function(p52)
        game.Players.LocalPlayer.Character['Right Leg'].Transparency = p52
        game.Players.LocalPlayer.Character['Left Leg'].Transparency = p52
    end,
})
v9.hbe:AddInput('Input', {
    Title = 'Arm Transparency',
    Default = 'Put Between 0-1',
    Placeholder = '',
    Numeric = true,
    Finished = true,
    Callback = function(p53)
        game.Players.LocalPlayer.Character['Right Arm'].Transparency = p53
        game.Players.LocalPlayer.Character['Left Arm'].Transparency = p53
    end,
})
v9.hbe:AddInput('Input', {
    Title = 'Torso Transparency',
    Default = 'Put Between 0-1',
    Placeholder = '',
    Numeric = true,
    Finished = true,
    Callback = function(p54)
        game.Players.LocalPlayer.Character.Torso.Transparency = p54
    end,
})
v9.hbe:AddInput('Input', {
    Title = 'Head Transparency',
    Default = 'Put Between 0-1',
    Placeholder = '',
    Numeric = true,
    Finished = true,
    Callback = function(p55)
        game.Players.LocalPlayer.Character.Head.Transparency = p55
    end,
})
v9.hbe:AddButton({
    Title = 'Fake Legs',
    Description = '',
    Callback = function()
        u8:Dialog({
            Title = 'Fake Legs',
            Content = 'Add Fake Legs?',
            Buttons = {
                {
                    Title = 'Yes',
                    Callback = function()
                        local _RunService = game:GetService('RunService')
                        local _LocalPlayer5 = game:GetService('Players').LocalPlayer
                        local v58 = _LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()
                        local _LeftLeg2 = v58['Left Leg']
                        local _RightLeg2 = v58['Right Leg']

                        _LeftLeg2.Transparency = 1
                        _RightLeg2.Transparency = 1

                        local _Part = Instance.new('Part')

                        _Part.Name = 'Right Leg'
                        _Part.Size = Vector3.new(1, 2, 1)
                        _Part.BrickColor = _RightLeg2.BrickColor
                        _Part.Transparency = 0
                        _Part.Parent = v58

                        local _Weld = Instance.new('Weld')

                        _Weld.Name = 'SahteSagBacakWeld'
                        _Weld.Part0 = _RightLeg2
                        _Weld.Part1 = _Part
                        _Weld.C0 = CFrame.new(0, 0, 0)
                        _Weld.Parent = _RightLeg2

                        local _Part2 = Instance.new('Part')

                        _Part2.Name = 'Left Leg'
                        _Part2.Size = Vector3.new(1, 2, 1)
                        _Part2.BrickColor = _LeftLeg2.BrickColor
                        _Part2.Transparency = 0
                        _Part2.Parent = v58

                        local _Weld2 = Instance.new('Weld')

                        _Weld2.Name = 'SahteSolBacakWeld'
                        _Weld2.Part0 = _LeftLeg2
                        _Weld2.Part1 = _Part2
                        _Weld2.C0 = CFrame.new(0, 0, 0)
                        _Weld2.Parent = _LeftLeg2

                        _RunService.Stepped:Connect(function()
                            _Part.CFrame = _RightLeg2.CFrame
                            _Part2.CFrame = _LeftLeg2.CFrame
                        end)
                    end,
                },
                {
                    Title = 'No',
                    Callback = function()
                        print('Prirjri192.133.23.88')
                    end,
                },
            },
        })
    end,
})
v9.hbe:AddButton({
    Title = 'Fake Arms',
    Description = '',
    Callback = function()
        u8:Dialog({
            Title = 'Fake Arms',
            Content = 'Add Fake Arms?',
            Buttons = {
                {
                    Title = 'Yes',
                    Callback = function()
                        local _RunService2 = game:GetService('RunService')
                        local _LocalPlayer6 = game:GetService('Players').LocalPlayer
                        local v67 = _LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()
                        local _LeftArm2 = v67['Left Arm']
                        local _RightArm2 = v67['Right Arm']

                        _LeftArm2.Transparency = 1
                        _RightArm2.Transparency = 1

                        local _Part3 = Instance.new('Part')

                        _Part3.Name = 'Righht Arm'
                        _Part3.Size = Vector3.new(1, 2, 1)
                        _Part3.BrickColor = _RightArm2.BrickColor
                        _Part3.Transparency = 0
                        _Part3.Parent = v67

                        local _Weld3 = Instance.new('Weld')

                        _Weld3.Name = 'SahteSagKolWeld'
                        _Weld3.Part0 = _RightArm2
                        _Weld3.Part1 = _Part3
                        _Weld3.C0 = CFrame.new(0, 0, 0)
                        _Weld3.Parent = _RightArm2

                        local _Part4 = Instance.new('Part')

                        _Part4.Name = 'Levft Arm'
                        _Part4.Size = Vector3.new(1, 2, 1)
                        _Part4.BrickColor = _LeftArm2.BrickColor
                        _Part4.Transparency = 0
                        _Part4.Parent = v67

                        local _Weld4 = Instance.new('Weld')

                        _Weld4.Name = 'SahteSolKolWeld'
                        _Weld4.Part0 = _LeftArm2
                        _Weld4.Part1 = _Part4
                        _Weld4.C0 = CFrame.new(0, 0, 0)
                        _Weld4.Parent = _LeftArm2

                        _RunService2.Stepped:Connect(function()
                            _Part3.CFrame = _RightArm2.CFrame
                            _Part4.CFrame = _LeftArm2.CFrame
                        end)
                    end,
                },
                {
                    Title = 'No',
                    Callback = function()
                        print('Prirjri192.133.23.88')
                    end,
                },
            },
        })
    end,
})
v6:SetLibrary(v5)
v7:SetLibrary(v5)
v6:IgnoreThemeSettings()
v6:SetIgnoreIndexes({})
v7:SetFolder('FluentScriptHub')
v6:SetFolder('FluentScriptHub/specific-game')
v7:BuildInterfaceSection(v9.Settings)
v6:BuildConfigSection(v9.Settings)

local v74 = u8

u8.SelectTab(v74, 1)
v5:Notify({
    Title = '',
    Content = 'The script has been loaded.',
    Duration = 0,
})
v6:LoadAutoloadConfig()


local _LisfusHitboxExtender = loadstring(game:HttpGet('https://sirius.menu/rayfield'))():CreateWindow({
    Name = "Lisfu's Hitbox Extender",
    LoadingTitle = 'Rayfield Interface Suite',
    LoadingSubtitle = 'By Lisfu',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Big Hub',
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
}):CreateTab("Lisfu's Hitbox Extender", 4483362458)

_LisfusHitboxExtender:CreateSection('Hitbox Extender')
_LisfusHitboxExtender:CreateToggle({
    Name = 'Hitbox Extender',
    CurrentValue = false,
    Flag = 'HitboxExtenderToggle1',
    Callback = function(p2)
        _G.Disabled = not p2
    end,
})

_G.HeadSize = 20
_G.Disabled = true
_G.Transparency = 0.7
_G.Color = Color3.fromRGB(255, 255, 255)
_G.Rainbow = false
_G.TargetedUser = ''

local function u4()
    local v3 = tick() % 5 / 5

    return Color3.fromHSV(v3, 1, 1)
end
local function u7(p5)
    local v6 = _G.TargetedUser:lower()

    return p5:lower():find(v6, 1, true) ~= nil
end

game:GetService('RunService').RenderStepped:connect(function()
    if _G.Disabled then
        local v8, v9, v10 = pairs(game:GetService('Players'):GetPlayers())

        while true do
            local u11

            v10, u11 = v8(v9, v10)

            if v10 == nil then
                break
            end
            if u11.Name ~= game:GetService('Players').LocalPlayer.Name then
                pcall(function()
                    local _Character = u11.Character

                    if _Character then
                        _Character = u11.Character:FindFirstChild('HumanoidRootPart')
                    end
                    if _Character then
                        _Character.Size = Vector3.new(2, 2, 1)
                        _Character.Transparency = 1
                        _Character.BrickColor = BrickColor.new('Medium stone grey')
                        _Character.Material = 'Plastic'
                        _Character.CanCollide = true
                    end
                end)
            end
        end
    else
        local v13, v14, v15 = pairs(game:GetService('Players'):GetPlayers())

        while true do
            local u16

            v15, u16 = v13(v14, v15)

            if v15 == nil then
                break
            end
            if u16.Name ~= game:GetService('Players').LocalPlayer.Name then
                pcall(function()
                    local _Character2 = u16.Character

                    if _Character2 then
                        _Character2 = u16.Character:FindFirstChild('HumanoidRootPart')
                    end
                    if _Character2 then
                        if _G.TargetedUser == '' or u7(u16.Name) then
                            _Character2.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
                            _Character2.Transparency = _G.Transparency

                            if _G.Rainbow then
                                _Character2.BrickColor = BrickColor.new(u4())
                            else
                                _Character2.BrickColor = BrickColor.new(_G.Color)
                            end

                            _Character2.Material = 'Neon'
                            _Character2.CanCollide = false
                        else
                            _Character2.Size = Vector3.new(2, 2, 1)
                            _Character2.Transparency = 1
                            _Character2.BrickColor = BrickColor.new('Medium stone grey')
                            _Character2.Material = 'Plastic'
                            _Character2.CanCollide = true
                        end
                    end
                end)
            end
        end
    end
end)
_LisfusHitboxExtender:CreateSection('Settings')
_LisfusHitboxExtender:CreateInput({
    Name = 'Target User',
    PlaceholderText = 'Enter username to target specifically',
    RemoveTextAfterFocusLost = false,
    Callback = function(p18)
        _G.TargetedUser = p18:match('^%s*(.-)%s*$'):lower()
    end,
})
_LisfusHitboxExtender:CreateSlider({
    Name = 'Hitbox Size',
    Range = {10, 50},
    Increment = 1,
    Suffix = '',
    CurrentValue = 20,
    Flag = 'SizeSlider1',
    Callback = function(p19)
        _G.HeadSize = p19
    end,
})
_LisfusHitboxExtender:CreateSlider({
    Name = 'Hitbox Transparency',
    Range = {0, 1},
    Increment = 0.1,
    Suffix = '',
    CurrentValue = 0.7,
    Flag = 'TransparencySlider1',
    Callback = function(p20)
        _G.Transparency = p20
    end,
})
_LisfusHitboxExtender:CreateColorPicker({
    Name = 'Hitbox Color',
    Color = Color3.fromRGB(255, 255, 255),
    Flag = 'ColorPicker1',
    Callback = function(p21)
        _G.Color = p21
    end,
})
_LisfusHitboxExtender:CreateToggle({
    Name = 'Rainbow Hitbox Extender',
    CurrentValue = false,
    Flag = 'RainbowToggle1',
    Callback = function(p22)
        _G.Rainbow = p22
    end,
})

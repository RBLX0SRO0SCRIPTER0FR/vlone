
local u1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local v4 = u1
local v5 = u1.CreateWindow(v4, {
    Title = 'BlueRed Hub V21 | ' .. u1.Version,
    SubTitle = 'By Shife',
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v6 = {
    Mm2 = v5:AddTab({
        Title = 'MurderMystery Scripts',
        Icon = '',
    }),
    Nat = v5:AddTab({
        Title = 'Natural Disaster Scripts',
        Icon = '',
    }),
    Leg = v5:AddTab({
        Title = 'Legends Of Speed Scripts',
        Icon = '',
    }),
    Bla = v5:AddTab({
        Title = 'Blade Ball Scripts',
        Icon = '',
    }),
    Dah = v5:AddTab({
        Title = 'Brookhaven Scripts',
        Icon = '',
    }),
    Jai = v5:AddTab({
        Title = 'Jailbreak Scripts',
        Icon = '',
    }),
    Ars = v5:AddTab({
        Title = 'Arsenal Scripts',
        Icon = '',
    }),
    Dor = v5:AddTab({
        Title = 'Doors Scripts',
        Icon = '',
    }),
    Main = v5:AddTab({
        Title = 'Main',
        Icon = '',
    }),
    Settings = v5:AddTab({
        Title = 'Settings',
        Icon = 'settings',
    }),
}
local _Options = u1.Options
local v8 = u1

u1.Notify(v8, {
    Title = 'Notification',
    Content = 'This is a notification',
    SubContent = 'SubContent',
    Duration = 5,
})
v6.Mm2:AddButton({
    Title = 'Murder Mystery Script 1',
    Description = 'Script 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraIsMe/ToraIsMe/main/0Murder'))()
    end,
})
v6.Mm2:AddButton({
    Title = 'Murder Mystery Script 2',
    Description = 'Script 2',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/xqzqxUYq'))()
    end,
})
v6.Mm2:AddButton({
    Title = 'Murder Mystery Script 3',
    Description = 'Script 3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Gregory909/FolderGui-FolderHub/main/loader.lua', true))()
    end,
})
v6.Mm2:AddButton({
    Title = 'Murder Mystery Script 4',
    Description = 'Script 4',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Au0yX/Community/main/XhubMM2'))()
    end,
})
v6.Mm2:AddButton({
    Title = 'Murder Mystery Script 5',
    Description = 'Script 5',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dekos-lgbty/imp/main/mm2'))()
    end,
})
v6.Mm2:AddButton({
    Title = 'Murder Mystery Script 6',
    Description = 'Script 6',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dekos-lgbty/r3th/main/script'))()
    end,
})
v6.Nat:AddButton({
    Title = 'NaturalDisaster Script 1',
    Description = 'Script 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ySixxNz/Natural-Desastre/SIX-MENU/SIX-HUB-NATURAL-DESASTRE'))()
    end,
})
v6.Nat:AddButton({
    Title = 'NaturalDisaster Script 2',
    Description = 'Script 2',
    Callback = function()
        loadstring(game:HttpGet('https://weinzspace.com/cata/hub.lua'))()
    end,
})
v6.Nat:AddButton({
    Title = 'NaturalDisaster Script 4',
    Description = 'Script 4',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubNaturalDisasterSurvival'))()
    end,
})
v6.Nat:AddButton({
    Title = 'NaturalDisaster Script 5',
    Description = 'Script 5',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/stuffman0001/CanHub/main/Code'))()
    end,
})
v6.Leg:AddButton({
    Title = 'Legends Of Speed Script 1',
    Description = 'Script 1',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/yPF7xktN'))()
    end,
})
v6.Leg:AddButton({
    Title = 'Legends Of Speed Script 2',
    Description = 'Script 2',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/xa2vDTCc'))()
    end,
})
v6.Leg:AddButton({
    Title = 'Legends Of Speed Script 3',
    Description = 'Script 3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHublegendsofspeed'))()
    end,
})
v6.Leg:AddButton({
    Title = 'Legends Of Speed Script 4',
    Description = 'Script 4',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Vynixius/main/Legends%20Of%20Speed/Script.lua', true))()
    end,
})
v6.Leg:AddButton({
    Title = 'Legends Of Speed Script 5',
    Description = 'Script 5',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PhoenixxxTS/Scripts/main/LegendsOfSpeed'))()
    end,
})
v6.Leg:AddButton({
    Title = 'Legends Of Speed Script 6',
    Description = 'Script 6',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Legends-Of-Speed-Speeeeed-Farm-Open-Source-old-code-lel-1785'))()
    end,
})
v6.Bla:AddButton({
    Title = 'Blade Ball Script 1',
    Description = 'Script 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/SoyAdriYT/PitbullHubX/refs/heads/main/PitbullHubX.lua', true))()
    end,
})
v6.Bla:AddButton({
    Title = 'Blade Ball Script 2',
    Description = 'Script 2',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/dBGjm0Lv'))()
    end,
})
v6.Bla:AddButton({
    Title = 'Blade Ball Script 3',
    Description = 'Script 3',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/FL71vYPT'))()
    end,
})
v6.Bla:AddButton({
    Title = 'Blade Ball Script 4',
    Description = 'Script 4',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/E07Wyg7L'))()
    end,
})
v6.Bla:AddButton({
    Title = 'Blade Ball Script 5',
    Description = 'Script 5',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/5iREx/script/main/Blade%20Ball'))()
    end,
})
v6.Bla:AddButton({
    Title = 'Blade Ball Script 6',
    Description = 'Script 6',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ZzzScript/SpectacularHubScript/main/BladeBall'))()
    end,
})
v6.Dah:AddButton({
    Title = 'Brookhaven Script 1',
    Description = 'Sandex X Hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/kigredns/SanderXV4.2.2/refs/heads/main/New.lua'))()
    end,
})
v6.Dah:AddButton({
    Title = 'Brookhaven Script 2',
    Description = 'Astro X Hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AstroXTeam/AstroXHubNeta/refs/heads/main/Testtt'))()
    end,
})
v6.Dah:AddButton({
    Title = 'Brookhaven Script 3',
    Description = 'Mango Hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/rogelioajax/lua/main/MangoHub', true))()
    end,
})
v6.Dah:AddButton({
    Title = 'Brookhaven Script 4',
    Description = 'Rochis Universal',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Brookhaven-RP-Rochips-Universal-21865'))()
    end,
})
v6.Dah:AddButton({
    Title = 'Brookhaven Script 5',
    Description = 'ZekRom Hub',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Brookhaven-RP-ZEKROM-HUB-Zkm-23568'))()
    end,
})
v6.Jai:AddButton({
    Title = 'Jailbreak Script 1',
    Description = 'Script 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Pxsta72/ProjectAuto/main/paid2'))()
    end,
})
v6.Jai:AddButton({
    Title = 'Jailbreak Script 2',
    Description = 'Script 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/KuriWasTaken/MonkeyScripts/main/JailMonkey.lua'))()
    end,
})
v6.Jai:AddButton({
    Title = 'Jailbreak Script 3',
    Description = 'Script 3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/BlitzIsKing/UniversalFarm/main/Loader/Regular'))(ScriptRobloxMK)
    end,
})
v6.Ars:AddButton({
    Title = 'Arsenal Script 1',
    Description = 'Script 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Infinity2346/Tect-Menu/main/Arsenalscript.txt'))()
    end,
})
v6.Ars:AddButton({
    Title = 'Arsenal Script 2',
    Description = 'Script 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubArsenal'))()
    end,
})
v6.Ars:AddButton({
    Title = 'Arsenal Script 3',
    Description = 'Script 3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubArsenal'))()
    end,
})
v6.Ars:AddButton({
    Title = 'Arsenal Script 4',
    Description = 'Script 4',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/D8rkX/D8rk-Hub/main/Arsenal%20Scripts/Hubs-Extras/Melee%20Hub%20V1.lua', true))()
    end,
})
v6.Ars:AddButton({
    Title = 'Arsenal Script 5',
    Description = 'Script 5',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/G6Ubkkuv'))()
    end,
})
v6.Ars:AddButton({
    Title = 'Arsenal Script 6',
    Description = 'Script 6',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/ArsenalTbaoHubNew'))()
    end,
})
v6.Dor:AddButton({
    Title = 'Doors Script 1',
    Description = 'Script 1',
    Callback = function()
        loadstring(game:HttpGet('https://pst.innomi.net/paste/dw8uteaxwdb4ga9kyuf9hcga/raw'))()
    end,
})
v6.Dor:AddButton({
    Title = 'Doors Script 2',
    Description = 'Script 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/VaniaPerets/FolderGui-FolderHub/main/loader.lua', true))()
    end,
})
v6.Dor:AddButton({
    Title = 'Doors Script 3',
    Description = 'Script 3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ltseverydayyou/endless-doors/main/endless%20madness%20buster', true))()
    end,
})
v6.Dor:AddButton({
    Title = 'Doors Script 4',
    Description = 'Script 4',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/VaniaPerets/FolderGui-FolderHub/main/loader.lua', true))()
    end,
})
v6.Main:AddToggle('MyToggle', {
    Title = 'Toggle',
    Default = false,
}):OnChanged(function()
    print('Toggle changed:', _Options.MyToggle.Value)
end)
_Options.MyToggle:SetValue(false)

local _Slider = v6.Main:AddSlider('Slider', {
    Title = 'Slider',
    Description = 'This is a slider',
    Default = 2,
    Min = 0,
    Max = 5,
    Rounding = 1,
    Callback = function(p9)
        print('Slider was changed:', p9)
    end,
})

_Slider:OnChanged(function(p11)
    print('Slider changed:', p11)
end)
_Slider:SetValue(3)

local _Dropdown = v6.Main:AddDropdown('Dropdown', {
    Title = 'Dropdown',
    Values = {
        'one',
        'two',
        'three',
        'four',
        'five',
        'six',
        'seven',
        'eight',
        'nine',
        'ten',
        'eleven',
        'twelve',
        'thirteen',
        'fourteen',
    },
    Multi = false,
    Default = 1,
})

_Dropdown:SetValue('four')
_Dropdown:OnChanged(function(p13)
    print('Dropdown changed:', p13)
end)

local _MultiDropdown = v6.Main:AddDropdown('MultiDropdown', {
    Title = 'Dropdown',
    Description = 'You can select multiple values.',
    Values = {
        'one',
        'two',
        'three',
        'four',
        'five',
        'six',
        'seven',
        'eight',
        'nine',
        'ten',
        'eleven',
        'twelve',
        'thirteen',
        'fourteen',
    },
    Multi = true,
    Default = {
        'seven',
        'twelve',
    },
})

_MultiDropdown:SetValue({
    three = true,
    five = true,
    seven = false,
})
_MultiDropdown:OnChanged(function(p15)
    local v16 = next
    local v17 = nil
    local v18 = {}

    while true do
        local v19

        v17, v19 = v16(p15, v17)

        if v17 == nil then
            break
        end

        table.insert(v18, v17)
    end

    print('Mutlidropdown changed:', table.concat(v18, ', '))
end)

local _Colorpicker = v6.Main:AddColorpicker('Colorpicker', {
    Title = 'Colorpicker',
    Default = Color3.fromRGB(96, 205, 255),
})
local v21 = _Colorpicker

_Colorpicker.OnChanged(v21, function()
    print('Colorpicker changed:', _Colorpicker.Value)
end)

local v22 = _Colorpicker

_Colorpicker.SetValueRGB(v22, Color3.fromRGB(0, 255, 140))

local _TransparencyColorpicker = v6.Main:AddColorpicker('TransparencyColorpicker', {
    Title = 'Colorpicker',
    Description = 'but you can change the transparency.',
    Transparency = 0,
    Default = Color3.fromRGB(96, 205, 255),
})
local v24 = _TransparencyColorpicker

_TransparencyColorpicker.OnChanged(v24, function()
    print('TColorpicker changed:', _TransparencyColorpicker.Value, 'Transparency:', _TransparencyColorpicker.Transparency)
end)

local _Keybind = v6.Main:AddKeybind('Keybind', {
    Title = 'KeyBind',
    Mode = 'Toggle',
    Default = 'LeftControl',
    Callback = function(p25)
        print('Keybind clicked!', p25)
    end,
    ChangedCallback = function(p26)
        print('Keybind changed!', p26)
    end,
})
local v28 = _Keybind

_Keybind.OnClick(v28, function()
    local v29 = _Keybind

    print('Keybind clicked:', v29:GetState())
end)

local v30 = _Keybind

_Keybind.OnChanged(v30, function()
    print('Keybind changed:', _Keybind.Value)
end)
task.spawn(function()
    while true do
        wait(1)

        if _Keybind:GetState() then
            print('Keybind is being held down')
        end
        if u1.Unloaded then
            return
        end
    end
end)

local v31 = _Keybind

_Keybind.SetValue(v31, 'MB2', 'Toggle')

local _Input = v6.Main:AddInput('Input', {
    Title = 'Input',
    Default = 'Default',
    Placeholder = 'Placeholder',
    Numeric = false,
    Finished = false,
    Callback = function(p32)
        print('Input changed:', p32)
    end,
})
local v34 = _Input

_Input.OnChanged(v34, function()
    print('Input updated:', _Input.Value)
end)
v2:SetLibrary(u1)
v3:SetLibrary(u1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('FluentScriptHub')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(v6.Settings)
v2:BuildConfigSection(v6.Settings)
v5:SelectTab(1)

local v35 = u1

u1.Notify(v35, {
    Title = 'Fluent',
    Content = 'The script has been loaded.',
    Duration = 8,
})
v2:LoadAutoloadConfig()

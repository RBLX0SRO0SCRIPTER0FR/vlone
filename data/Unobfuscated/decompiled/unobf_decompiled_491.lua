
local _ScreenGui = Instance.new('ScreenGui')
local _ImageButton = Instance.new('ImageButton')
local _UICorner = Instance.new('UICorner')

_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ImageButton.Parent = _ScreenGui
_ImageButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton.BorderSizePixel = 0
_ImageButton.Position = UDim2.new(0.10615778, 0, 0.16217947, 0)
_ImageButton.Size = UDim2.new(0, 40, 0, 40)
_ImageButton.Draggable = true
_ImageButton.Image = 'http://www.roblox.com/asset/?id=100663458322564'
_UICorner.CornerRadius = UDim.new(1, 10)
_UICorner.Parent = _ImageButton

_ImageButton.MouseButton1Down:Connect(function()
    game:GetService('VirtualInputManager'):SendKeyEvent(true, Enum.KeyCode.End, false, game)
end)

local v4 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()

repeat
    wait()
until game:IsLoaded()

local v5 = v4:CreateWindow({
    Title = 'GiaHuy | Grow A Garden',
    SubTitle = 'Tham Gia Discord | https://discord.gg/kGTxhFdG ',
    TabWidth = 157,
    Size = UDim2.fromOffset(550, 400),
    Acrylic = true,
    Theme = 'light',
    MinimizeKey = Enum.KeyCode.End,
})
local v6 = {
    Main0 = v5:AddTab({
        Title = 'K\u{ea}nh Tui N\u{1edd}',
    }),
    Main1 = v5:AddTab({
        Title = 'GiaHuy Script',
    }),
    Main2 = v5:AddTab({
        Title = 'GiaHuy Fix Lag',
    }),
}

v6.Main0:AddButton({
    Title = 'Discord',
    Description = 'Team',
    Callback = function()
        setclipboard('https://discord.gg/5K5kWCgd')
    end,
})
v6.Main0:AddButton({
    Title = 'Youtobe',
    Description = 'Team',
    Callback = function()
        setclipboard('https://www.youtube.com/@huygiasword')
    end,
})
v6.Main0:AddButton({
    Title = 'TikTok',
    Description = 'Team',
    Callback = function()
        setclipboard('tiktok.com/@giahuyswod')
    end,
})
v6.Main1:AddButton({
    Title = 'Pet Free',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/namnnni2/Nam/refs/heads/main/Dupemanypet'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Vxeze',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dex-Bear/Vxezehub/refs/heads/main/VxezeHubMain'))()
    end,
})
v6.Main1:AddButton({
    Title = 'M\u{e1} Pet X\u{e1}n',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/gun-ns/scripts/main/script.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Fake Egg',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/turkeyjhonny/GROW-A-GARDEN-HACKS/refs/heads/main/Salsalako'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Random Tr\u{c3}\u{a1}i',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/mervsbsvsb/Grow-A-Garden/refs/heads/main/Script.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Speed Hub',
    Description = 'Nh\u{c3}\u{a2}n B\u{e1}\u{ba}\u{a3}n Tr\u{c3}\u{a1}i',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/BestScripters/GrowAGarden/refs/heads/main/Script'))()
    end,
})
v6.Main2:AddButton({
    Title = 'Fix Lag',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/TurboLite/Script/main/FixLag.lua'))()
    end,
})

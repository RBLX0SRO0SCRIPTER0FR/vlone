
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()
local v2 = v1:MakeWindow({
    Name = '@jnbf made this',
    HidePremium = false,
    SaveConfig = false,
    ConfigFolder = 'nice',
}):MakeTab({
    Name = 'meow.lua',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v2:AddSection({
    Name = 'Cash',
})
v2:AddButton({
    Name = 'Get ur money no cookie logger',
    Callback = function()
        game.ReplicatedStorage.fewjnfejwb3:FireServer(9999999999)
        print('haha u got cookie logged')
    end,
})
v1:Init()

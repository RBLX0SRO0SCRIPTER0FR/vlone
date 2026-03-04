
if game.CoreGui:FindFirstChild('Melon Hub || Flex Your Ping And FPS! \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f}') then
    game.CoreGui:FindFirstChild('Melon Hub || Flex Your Ping And FPS! \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f}'):Destroy()
end

local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Stefanuk12/Venyx-UI-Library/main/source2.lua'))().new({
    title = 'Melon Hub || Flex Your Ping And FPS! \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f}',
})

_G.FPS_Enabled = true
_G.Text = ''

function ChangeText(p2)
    game:GetService('ReplicatedStorage').FPSUpdateEventIKnowYouReCheater:FireServer(unpack({p2}))
end

local v3 = u1
local v4 = u1.addPage(v3, {
    title = 'Main',
    icon = 5012544693,
}):addSection({
    title = 'Change',
})

v4:addToggle({
    title = 'Real FPS Enabled',
    toggled = true,
    callback = function(p5)
        _G.FPS_Enabled = p5
    end,
})
v4:addTextbox({
    title = 'Change FPS Text',
    default = 'Text Here',
    callback = function(p6)
        _G.Text = p6
    end,
})
spawn(function()
    while wait() do
        if not _G.FPS_Enabled then
            ChangeText(_G.Text)
            print('changing')
        end
    end
end)

local v7 = u1

u1.addPage(v7, {
    title = 'Credits',
    icon = 5012544693,
}):addSection({
    title = 'Discord',
}):addButton({
    title = 'https://discord.gg/gVntdWVVjm',
    callback = function()
        u1:Notify({
            title = 'Alert',
            text = 'Copied Discord to Clipboard',
        })
        setclipboard('https://discord.gg/gVntdWVVjm')
    end,
})
warn('Loaded Melon Hub!')
warn('Join our Discord! https://discord.gg/gVntdWVVjm')

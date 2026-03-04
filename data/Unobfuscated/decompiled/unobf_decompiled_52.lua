
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/ui/xrer_mstudio45.lua'))()

v1.New({
    ApplicationName = 'ExteraHub',
    Name = 'ExteraHub',
    Info = 'Get Key For ExteraHub',
    DiscordInvite = 'https://discord.gg/St9BgR9j6u',
})

repeat
    task.wait()
until v1.Finished() or v1.Closed

if v1.Finished() and v1.Closed == false then
    print('Key verified, can load script')
    loadstring(game:HttpGet('https://pastecode.dev/raw/KMVml9tR/paste1.txt', true))()
else
    print('Player closed the GUI.')
end

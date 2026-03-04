
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/ui/xrer_mstudio45.lua'))()

v1.New({
    ApplicationName = 'RBLXHub',
    Name = 'Best Hub',
    Info = 'Better Hub for Roblox',
    DiscordInvite = '',
})

repeat
    task.wait()
until v1.Finished() or v1.Closed

if v1.Finished() and v1.Closed == false then
    print('Key verified, can load script')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/dakiiuem/BladeBall/main/DakiiBladeBall', true))()
else
    print('Player closed the GUI.')
end

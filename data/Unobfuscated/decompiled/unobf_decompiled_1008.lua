
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/ui/xrer_mstudio45.lua'))()

v1.New({
    ApplicationName = 'Aestal',
    Name = 'Animal Simulator Script Hub',
    Info = 'Get Key For Script',
    DiscordInvite = '',
    AuthType = 'clientid',
})

repeat
    task.wait()
until v1.Finished() or v1.Closed

if v1.Finished() and v1.Closed == false then
    print('Key verified, can load script')
    loadstring(game:HttpGet('https://bmacaveli.link/newhub'))()
else
    print('Player closed the GUI.')
end

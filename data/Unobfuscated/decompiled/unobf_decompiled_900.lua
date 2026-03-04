
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/ui/xrer_mstudio45.lua'))()

v1.New({
    ApplicationName = 'LuresHub',
    Name = 'LuresHub',
    Info = 'Get Key For LuresHub',
    DiscordInvite = '',
    AuthType = 'clientid',
})

repeat
    task.wait()
until v1.Finished() or v1.Closed

if v1.Finished() and v1.Closed == false then
    print('Key verified, can load script')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/SecretUnknownRise/nuuuuu/refs/heads/main/Protected_5549023839646273%20(1).txt'))()
else
    print('Player closed the GUI.')
end

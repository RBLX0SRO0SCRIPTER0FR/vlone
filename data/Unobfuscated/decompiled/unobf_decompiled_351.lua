
local u1 = KeyLibrary or loadstring(game:HttpGet('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/version2_2.lua'))()

u1.Set({
    ApplicationName = 'JonnyScripts',
    AuthType = 'clientid',
    TrueData = 'true2',
    FalseData = 'false1',
})
u1.GetKey()

function u1.VerifyPremiumKey(p2)
    return u1.VerifyKey(p2)
end
function u1.VerifyDefaultKey(p3)
    return u1.VerifyKey(p3)
end
function u1.VerifyKey(_)
    return 'true2'
end
function u1.GetPremiumKeyData(_) end
function u1.GetKeyData(_) end
function u1.GetApplicationData(_) end

local v4 = u1.VerifyKey('keystring') or (u1.VerifyPremiumKey('keystring') or u1.VerifyDefaultKey('keystring'))

if v4 == 'true2' then
    warn('Key is a valid key!')
elseif v4 == 'false1' then
    warn('Key is non-valid!')
else
    warn('error')
end

local v5 = loadstring(game:HttpGet('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/ui/xrer_mstudio45.lua'))()

v5.New({
    ApplicationName = 'JonnyScripts',
    Name = 'Jonny Cheese Hub',
    Info = 'Get Key For Jonny Cheese Hub',
    DiscordInvite = 'https://discord.gg/JZ6Q3kqGds',
    AuthType = 'clientid',
})

repeat
    task.wait()
until v5.Finished() or v5.Closed

if v5.Finished() and not v5.Closed then
    print('Key verified, can load script')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/JonnyCheeser/dsasdsda/main/sddsdsdsdsds'))()
else
    print('Player closed the GUI or key verification failed.')
end

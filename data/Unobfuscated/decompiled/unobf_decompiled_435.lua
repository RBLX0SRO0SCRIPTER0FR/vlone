
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Panda-Repositories/PandaKS_Libraries/refs/heads/main/library/LuaLib/ROBLOX/PandaSVALLib.lua'))()

v1:Initialize({
    Service = 'Zynex',
    API_Key = '3b5109fa0b30522d3eed1e0c8f80cda48a833eb66db5f957c4233c6dc078366e',
    DisplayName = 'Zynex | Key System',
    IsDebug = true,
    Allow_BlacklistUsers = false,
    GUIVersion = true,
    EnableWebhook = false,
    Webhook_URL = 'https://discord.com/api/webhooks/1338951692015898655/EexHDzax677CF6aC6L-YC9WdvWFMtBQZIY7J-Pn3Ab0hZb9H0ZmbX6_0o1xXUaXz1fe9',
    Authenticated = function()
        print('Key is valid.. Loading script')
        loadstring(game:HttpGet('https://raw.githubusercontent.com/FishyPlayzThis/Projecthub-Arsenal/refs/heads/main/main.lua', true))()
    end,
    NotAuthenticated = function()
        print('[Pelinda] Authentication failed. Access denied.')
    end,
})

local _HttpService = game:GetService('HttpService')

local function v3()
    return 'pandadev_' .. _HttpService:GenerateGUID(false):gsub('-', '')
end

print('Panda-Pelican Developer Kit Loaded')
print('----------------------------------------------')
print('[Console] - Copied Key:' .. v1:GetKey())

local v4 = 'pandadev_2187e16288d9d5c6f02508633a473673fa050abd0c5ebe10c22b6d3ddfe72f84'

if v1:ValidateKey(v3()) then
    print('Tampering detected!')
elseif v1:ValidateKey(v4) then
    print('Key is valid')
else
    print('Key is invalid')
end

print('----------------------------------------------')

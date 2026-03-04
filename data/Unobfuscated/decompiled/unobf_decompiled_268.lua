
local v1 = {}

getgenv().AllowLibNotification = true
getgenv().CustomLogo = '14317130710'
getgenv().DebugMode = false
getgenv().CompatibleMode = false

local u2 = cloneref(game:GetService('HttpService'))
local u3 = cloneref(game:GetService('RbxAnalyticsService'))
local u4 = cloneref(game:GetService('StarterGui'))
local u5 = cloneref(game:GetService('Players'))
local u6 = 'https://auth.pandadevelopment.net'
local u7 = u6 .. '/validate'

function DebugText(p8)
    if getgenv().DebugMode then
        print('[ DEBUG ] - ' .. p8)
    end
end

local u9 = clonefunction(tostring)

local function u13(p10)
    local v11 = u2:JSONDecode(game:HttpGet(u6 .. '/serviceapi?service=' .. p10 .. '&command=getconfig', true))
    local v12 = u3:GetClientId()

    if v11.AuthMode ~= 'playerid' then
        if v11.AuthMode ~= 'hwidplayer' then
            if v11.AuthMode ~= 'hwidonly' then
                if v11.AuthMode ~= 'iponly' then
                    return v12
                else
                    return v11.IPToken
                end
            else
                return v12
            end
        else
            return u9(game:HttpGet(u6 .. '/serviceapi?service=' .. p10 .. '&command=Hashed&param=' .. u5.LocalPlayer.UserId .. v12, true))
        end
    else
        return u9(u5.LocalPlayer.UserId) .. '_MOBILE'
    end
end
local function u14(_)
    if AllowLibNotification then
        u4:SetCore('SendNotification', {
            Title = 'Key System ',
            Text = user_link,
            Duration = 6,
            Icon = 'rbxassetid://' .. CustomLogo,
        })
    end
end

function v1.GetLink(_, p15)
    local v16 = u6 .. '/getkey?service=' .. p15 .. '&hwid=' .. u13(p15)

    u14(v16)
    DebugText('Get Key: ' .. v16)

    return v16
end

local function u19(p17, p18)
    DebugText('[+] Command Hashing: ' .. p18)

    return game:HttpGet(u6 .. '/serviceapi?service=' .. p17 .. '&command=hashed&param=' .. p18)
end
local function u22(p20, p21)
    DebugText('[+] Premium Key: ' .. p21)

    if p21 ~= string.upper(u19(p20, 'the key is premium')) then
        DebugText('[+] Authentication Token is mismatched')

        return false
    else
        DebugText('[+] Authentication Token is matched')

        return true
    end
end

function v1.ValidateKey(_, p23, p24)
    local v25 = u7 .. '?service=' .. p23 .. '&key=' .. p24 .. '&hwid=' .. u13(p23)
    local v26 = game:HttpGet(v25)

    DebugText('Encrypted Data: ' .. v26)

    local v27 = game:HttpGet(u6 .. '/serviceapi?service=' .. p23 .. '&command=decrypt&param=' .. v26)

    DebugText('Decrypted Data: ' .. v27)

    local v28 = u2:JSONDecode(v27)
    local v29 = string.upper(u19(p23, 'authenticated'))
    local v30 = string.upper(u19(p23, u13(p23)))

    DebugText('-----------------------------------------------------')
    DebugText('---------------- [ Debug Summaries ] ----------------')
    DebugText('-----------------------------------------------------')
    DebugText('[ Server Status: ' .. v28.STATUS)
    DebugText('[ Client Status: ' .. v29)
    DebugText('-----------------------------------------------------')
    DebugText('------------- [ Hardware ID Summaries ] -------------')
    DebugText('-----------------------------------------------------')
    DebugText('(Server) Info: ' .. v28.DEV_ID)
    DebugText('(Client) Info: ' .. v30)
    DebugText('-----------------------------------------------------')

    if v28.STATUS ~= v29 or v28.DEV_ID ~= v30 then
        DebugText('Key is Not Authenticated')
        u14('Unable to Validate the Key, See for Developer Console')

        if getgenv().CompatibleMode then
            return false
        else
            return false, 'not_authenticated'
        end
    else
        DebugText('Key is Authenticated')

        if getgenv().CompatibleMode then
            return true
        else
            return true, 'authenticated'
        end
    end
end
function v1.ValidatePremiumKey(_, p31, p32)
    local v33 = u7 .. '?service=' .. p31 .. '&key=' .. p32 .. '&hwid=' .. u13(p31)
    local v34 = game:HttpGet(v33)

    DebugText('Encrypted Data: ' .. v34)

    local v35 = game:HttpGet(u6 .. '/serviceapi?service=' .. p31 .. '&command=decrypt&param=' .. v34)

    DebugText('Decrypted Data: ' .. v35)

    local v36 = u2:JSONDecode(v35)
    local v37 = string.upper(u19(p31, 'authenticated'))
    local v38 = string.upper(u19(p31, u13(p31)))

    DebugText('-----------------------------------------------------')
    DebugText('---------------- [ Debug Summaries ] ----------------')
    DebugText('-----------------------------------------------------')
    DebugText('[ Server Status: ' .. v36.STATUS)
    DebugText('[ Client Status: ' .. v37)
    DebugText('-----------------------------------------------------')
    DebugText('------------- [ Hardware ID Summaries ] -------------')
    DebugText('-----------------------------------------------------')
    DebugText('(Server) Info: ' .. v36.DEV_ID)
    DebugText('(Client) Info: ' .. v38)
    DebugText('-----------------------------------------------------')

    local v39 = u22(p31, v36.ISPREMIUM)

    DebugText(v36.ISPREMIUM)
    DebugText(v39)

    if v39 == nil then
        return false
    else
        return v39
    end
end
function v1.ValidateNormalKey(_, p40, p41)
    local v42 = u7 .. '?service=' .. p40 .. '&key=' .. p41 .. '&hwid=' .. u13(p40)
    local v43 = game:HttpGet(v42)

    DebugText('Encrypted Data: ' .. v43)

    local v44 = game:HttpGet(u6 .. '/serviceapi?service=' .. p40 .. '&command=decrypt&param=' .. v43)

    DebugText('Decrypted Data: ' .. v44)

    local v45 = u2:JSONDecode(v44)
    local v46 = string.upper(u19(p40, 'authenticated'))
    local v47 = string.upper(u19(p40, u13(p40)))

    DebugText('-----------------------------------------------------')
    DebugText('---------------- [ Debug Summaries ] ----------------')
    DebugText('-----------------------------------------------------')
    DebugText('[ Server Status: ' .. v45.STATUS)
    DebugText('[ Client Status: ' .. v46)
    DebugText('-----------------------------------------------------')
    DebugText('------------- [ Hardware ID Summaries ] -------------')
    DebugText('-----------------------------------------------------')
    DebugText('(Server) Info: ' .. v45.DEV_ID)
    DebugText('(Client) Info: ' .. v47)
    DebugText('-----------------------------------------------------')

    local v48 = u22(p40, v45.ISPREMIUM)

    DebugText(v45.ISPREMIUM)
    DebugText(v48)

    return v48 == false and (v45.STATUS == v46 and v45.DEV_ID == v47)
end

return v1

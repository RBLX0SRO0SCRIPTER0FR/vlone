
loadstring(game:HttpGet('https://pastebin.com/raw/JbM8hX4K'))()

local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
local u2 = nil
local u3 = nil

local function u6()
    local _LemonHubGUI = _PlayerGui:FindFirstChild('LemonHubGUI')
    local v5 = _LemonHubGUI and _LemonHubGUI:FindFirstChild('Frame')

    if v5 then
        v5:Destroy()

        if u2 then
            u2:Disconnect()
        end
        if u3 then
            u3:Disconnect()
        end

        print('Luther HUB Success.')
    end
end

u6()

u2 = _PlayerGui.ChildAdded:Connect(function(p7)
    if p7.Name == 'LemonHubGUI' then
        u6()
    end
end)
u3 = _PlayerGui.DescendantAdded:Connect(function(p8)
    if p8.Name == 'Frame' and (p8.Parent and p8.Parent.Name == 'LemonHubGUI') then
        u6()
    end
end)

local _CoreGui = game:GetService('CoreGui');

(function()
    local _LENNON_TWEEN_PLUS_V3_GOLDEN = _CoreGui:FindFirstChild('LENNON_TWEEN_PLUS_V3_GOLDEN', true)

    if _LENNON_TWEEN_PLUS_V3_GOLDEN then
        _LENNON_TWEEN_PLUS_V3_GOLDEN:Destroy()
    end
end)()
_CoreGui.DescendantAdded:Connect(function(p11)
    if p11.Name == 'LENNON_TWEEN_PLUS_V3_GOLDEN' then
        p11:Destroy()
    end
end)
_CoreGui.ChildAdded:Connect(function(p12)
    if p12.Name == 'LENNON_TWEEN_PLUS_V3_GOLDEN' then
        p12:Destroy()
    end
end)

local v13 = 'MirandaTweenPlus'
local v14 = v13 .. '/config.json'

if isfolder(v13) then
    if isfile(v14) then
        delfile(v14)
        print(v14 .. ' ha sido eliminado correctamente.')
    else
        print('No existe el archivo: ' .. v14)
    end
else
    print('La carpeta ' .. v13 .. ' no existe.')
end

loadstring(game:HttpGet('https://pastefy.app/MJw2J4T6/raw'))()
loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/c4281c3937ebd537cb9e860182e41141.lua'))()

local v15 = 'LutherHub_Save.json'
local v16

if isfile(v15) then
    local v17 = readfile(v15)

    v16 = game:GetService('HttpService'):JSONDecode(v17)
else
    v16 = {}
end

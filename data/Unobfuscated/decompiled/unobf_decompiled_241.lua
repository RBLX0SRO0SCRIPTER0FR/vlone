
task.spawn(function()
    loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/0e08efc5390446f12bb3f48e59cc6766.lua'))()
end)

local v1 = getgenv()

repeat
    task.wait()
until v1.Spawner and v1.Spawner.Load

return v1.Spawner

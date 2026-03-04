
repeat
    task.wait()
until game:IsLoaded()

if Plutyexecuted then
    print('script already executed. This may take some time, please wait')
else
    Plutyexecuted = true

    local _TouchEnabled = game:GetService('UserInputService').TouchEnabled

    getgenv().Device = _TouchEnabled and 'Mobile' or 'PC'

    if getgenv().Device ~= 'Mobile' then
        warn('PC SUPPORT')
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ScriptsForMM2RewHub/RewHub/refs/heads/main/WatchDemoHub.lua'))()
    else
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ScriptsForMM2RewHub/RewHub/refs/heads/main/WatchDemoMobileHub.lua'))()
    end
end

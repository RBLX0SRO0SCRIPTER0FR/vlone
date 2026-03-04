
print('\n\r\n   _____       _          _       __              \r\n  / ___/____  (_)___  ___| |     / /___ _________ \r\n  \\__ \\/ __ \\/ / __ \\/ _ \\ | /| / / __ `/ ___/ _ \\\r\n ___/ / /_/ / / / / /  __/ |/ |/ / /_/ / /  /  __/\r\n/____/ .___/_/_/ /_/\\___/|__/|__/\\__,_/_/   \\___/ \r\n    /_/\r\n\r\nMade by Spinezik & hacker\r\nLoading Script...\r\nPlease join our discord!\r\nhttps://discord.gg/Pk7VQqZvZr\r\n')

if _G.IsLoadedSpineWare then
    local _StarterGui = game:GetService('StarterGui')
    local _BindableFunction = Instance.new('BindableFunction')

    function _BindableFunction.OnInvoke(p3)
        if p3 == 'Yes' then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/SpineZik/spsps/refs/heads/main/damnshit'))()
        end
    end

    _StarterGui:SetCore('SendNotification', {
        Title = 'SpineWare Already Loaded',
        Text = 'Load?',
        Duration = 5,
        Callback = _BindableFunction,
        Button1 = 'Yes',
        Button2 = 'No',
    })
else
    _G.IsLoadedSpineWare = true

    loadstring(game:HttpGet('https://raw.githubusercontent.com/SpineZik/spsps/refs/heads/main/damnshit'))()
end

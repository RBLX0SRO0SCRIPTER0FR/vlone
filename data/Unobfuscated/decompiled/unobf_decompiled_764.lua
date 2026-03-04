
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = u1
local v3 = {
    Name = 'THABRONX Key System',
    LoadingTitle = 'THABRONX Key System',
    LoadingSubtitle = 'by Vermin',
    ConfigurationSaving = {Enabled = false},
}
local _KeySystem = u1.CreateWindow(v2, v3):CreateTab('Key System', 4483362458)

_KeySystem:CreateSection('Enter Key')

local u5 = nil

_KeySystem:CreateInput({
    Name = 'Enter Key',
    PlaceholderText = 'Enter your key here...',
    RemoveTextAfterFocusLost = false,
    Callback = function(p6)
        u5 = p6
    end,
})
_KeySystem:CreateButton({
    Name = 'Get Key',
    Callback = function()
        setclipboard('https://work.ink/1Zdz/q317cxkz')
        u1:Notify({
            Title = 'Success',
            Content = 'Key link copied to clipboard!',
            Duration = 3,
            Image = 4483362458,
        })
    end,
})
_KeySystem:CreateButton({
    Name = 'Submit Key',
    Callback = function()
        if u5 then
            local v7, v8 = pcall(function()
                return game:HttpGet('https://raw.githubusercontent.com/vermingov/srpv3-script/refs/heads/main/unknown.dat')
            end)

            if v7 and v8 == u5 then
                u1:Destroy()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/89hbuy2f3bh872d/34rt245yhwerthgertg/refs/heads/main/THABRONX'))()

                return
            end

            local v9, v10 = pcall(function()
                return game:HttpGet('https://work.ink/_api/v2/token/isValid/' .. u5)
            end)

            if v9 then
                local v11 = game:GetService('HttpService'):JSONDecode(v10)

                if v11 and (v11.valid == true and (v11.deleted == false and v11.info)) then
                    if v11.info.token and (v11.info.createdAt and (v11.info.byIp and (v11.info.linkId and (v11.info.expiresAfter and v11.info.linkId == 806383)))) then
                        u1:Destroy()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/89hbuy2f3bh872d/34rt245yhwerthgertg/refs/heads/main/THABRONX'))()

                        return
                    end

                    u1:Notify({
                        Title = 'Invalid Key',
                        Content = 'The key structure is invalid. Get your key at https://work.ink/1Zdz/q317cxkz',
                        Duration = 6.5,
                        Image = 4483362458,
                    })
                else
                    u1:Notify({
                        Title = 'Invalid Key',
                        Content = 'The key you entered is invalid. Get your key at https://work.ink/1Zdz/q317cxkz',
                        Duration = 6.5,
                        Image = 4483362458,
                    })
                end
            else
                u1:Notify({
                    Title = 'Error',
                    Content = 'Failed to verify key. Please try again.',
                    Duration = 6.5,
                    Image = 4483362458,
                })
            end
        end
    end,
})
_KeySystem:CreateLabel("Vermin Scripts's [Premium Scripts Always]")

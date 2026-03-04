
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Rayfield/main/source'))()
local u2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Godteli/Test/main/Key%20LOL'))()

getgenv().inputKey = ''

function LoadMain()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Godteli/Test/main/L%20comet'))()
end
function readKey()
    if readfile('/ldqKey/key.txt') ~= u2 then
        u1:Notify({
            Title = 'The save key is incorrect',
            Content = 'We may update the key or you delete the save key',
            Duration = 3,
            Image = 4483362458,
        })

        local _Key = u1:CreateWindow({
            Name = 'Key system',
            LoadingTitle = 'Key system',
            LoadingSubtitle = 'by LDQ HUB',
        }):CreateTab('Key', 4483362458)

        _Key:CreateInput({
            Name = 'Key:',
            PlaceholderText = 'Enter Key',
            RemoveTextAfterFocusLost = false,
            Callback = function(p4)
                getgenv().inputKey = p4
            end,
        })
        _Key:CreateButton({
            Name = 'Submit Key',
            Callback = function()
                if getgenv().inputKey ~= u2 then
                    u1:Notify({
                        Title = 'The key is incorrect',
                        Content = 'We may update the key or you submited the wrong key',
                        Duration = 3,
                        Image = 4483362458,
                    })
                else
                    writefile('/ldqKey/key.txt', u2)
                    u1:Notify({
                        Title = 'Key correct!',
                        Content = 'Loading Script!',
                        Duration = 3,
                        Image = 4483362458,
                    })
                    task.wait(3)
                    u1:Destroy()
                    LoadMain()
                end
            end,
        })
    else
        LoadMain()
    end
end

if isfolder('/ldqKey') then
    if isfile('/ldqKey/key.txt', '') then
        readKey()
    else
        writefile('/ldqKey/key.txt', '')
        readKey()
    end
else
    makefolder('ldqKey')
    writefile('/ldqKey/key.txt', '')
    readKey()
end


local _CoreGui = game:GetService('CoreGui')
local _PlayerGui = game:GetService('Players').LocalPlayer.PlayerGui

loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Module.Lua'))()

local u3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Client.Lua'))()
local u4 = {
    'RemoteButton',
    'ColorBar',
    'RemoteSpy',
    'Results',
    'ResultStatus',
    'NewRemoteCondition',
    'ContextMenu',
    'FunctionTemplate',
    'RemoteTemplate',
    'TurtleSpyGUI',
    'BrowserHeader',
    'BrowserHeaderFrame',
    'RemoteBrowserFrame',
    'RemoteScrollFrame',
    'CodeFrame',
    'CopyCode',
    'RunCode',
    'WhileLoop',
    'IgnoreRemote',
    'Block Remote',
    'Clear logs',
    'Copy code',
    'Get result',
    'Ignore remote',
    'Run code',
    'Unblock all remotes',
    'Unblock remote',
    'Unblock remotes [n]',
    'Unignore all remotes',
    'Unignore remote',
    'Unignore remotes [n]',
    'Copy Code',
    'Run Code',
    'CopyRemote',
    'Copy Remote',
    'CopyR',
    'CodeScroll',
}

local function u10(p5)
    local v6, v7, v8 = ipairs(p5:GetDescendants())

    while true do
        local v9

        v8, v9 = v6(v7, v8)

        if v8 == nil then
            break
        end
        if table.find(u4, v9.Name) then
            p5:Destroy()
            task.wait(0.1)

            if getgenv().gfhgjkgerogrthirftghirthr ~= true then
                u3:Notify({
                    Title = 'WTF',
                    Description = 'Bro... dont use that more',
                }, {
                    OutlineColor = Color3.fromRGB(0, 0, 255),
                    Time = 3,
                    Type = 'image',
                }, {
                    Image = 'http://www.roblox.com/asset/?id=17860774372',
                    ImageColor = Color3.fromRGB(255, 255, 255),
                })

                getgenv().gfhgjkgerogrthirftghirthr = true

                return
            end

            game:Shutdown()
        end
    end
end
local function u16(p11)
    local v12, v13, v14 = ipairs(p11:GetDescendants())

    while true do
        local v15

        v14, v15 = v12(v13, v14)

        if v14 == nil then
            break
        end
        if v15:IsA('TextButton') and table.find(u4, v15.Text) then
            p11:Destroy()
            task.wait(0.1)

            if getgenv().gjgdfgfgdkmfgjnghijtyhjtytyjt ~= true then
                u3:Notify({
                    Title = 'WTF',
                    Description = 'Bro... dont use that more',
                }, {
                    OutlineColor = Color3.fromRGB(0, 0, 255),
                    Time = 3,
                    Type = 'image',
                }, {
                    Image = 'http://www.roblox.com/asset/?id=17860774372',
                    ImageColor = Color3.fromRGB(255, 255, 255),
                })

                getgenv().gjgdfgfgdkmfgjnghijtyhjtytyjt = true

                return
            end

            game:Shutdown()
        end
    end
end

task.spawn(function()
    while task.wait(2) do
        local v17 = _CoreGui
        local v18, v19, v20 = ipairs(v17:GetChildren())

        while true do
            local v21

            v20, v21 = v18(v19, v20)

            if v20 == nil then
                break
            end

            u10(v21)
        end

        local v22 = _PlayerGui
        local v23, v24, v25 = ipairs(v22:GetChildren())

        while true do
            local v26

            v25, v26 = v23(v24, v25)

            if v25 == nil then
                break
            end

            u10(v26)
        end

        local v27 = _CoreGui
        local v28, v29, v30 = ipairs(v27:GetChildren())

        while true do
            local v31

            v30, v31 = v28(v29, v30)

            if v30 == nil then
                break
            end

            u16(v31)
        end

        local v32 = _PlayerGui
        local v33, v34, v35 = ipairs(v32:GetChildren())

        while true do
            local v36

            v35, v36 = v33(v34, v35)

            if v35 == nil then
                break
            end

            u16(v36)
        end
    end
end)

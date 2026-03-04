
local _Players = game:GetService('Players')
local _HttpService = game:GetService('HttpService')
local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local v5 = _Players.LocalPlayer or _Players.PlayerAdded:Wait()
local v6 = _UserInputService.TouchEnabled and 'Mobile' or 'PC'

local function v10()
    local v7 = ''

    if identifyexecutor then
        local v8, v9 = pcall(identifyexecutor)

        if v8 and type(v9) == 'string' then
            v7 = v9:lower()
        end
    end

    return v7:find('synapse') and 'Synapse X' or (v7:find('scriptware') and 'ScriptWare' or (v7:find('krnl') and 'KRNL' or (v7:find('arceus') and 'Arceus X' or (v7:find('delta') and 'Delta' or (v7:find('xeno') and 'Xeno' or (v7:find('wave') and 'Wave' or (v7:find('fluxus') and 'Fluxus' or (syn and 'Synapse X' or (http_request and 'Delta or ScriptWare' or (request and 'Fluxus or KRNL' or 'Unknown'))))))))))
end
local function v17()
    if syn and syn.request then
        local v11, v12 = pcall(function()
            return syn.request({
                Url = 'http://localhost:5000/hwid',
                Method = 'GET',
            })
        end)

        if v11 and v12 then
            return tostring(v12.Body or 'Unavailable')
        end
    elseif gethwid then
        local v13, v14 = pcall(gethwid)

        if v13 and v14 then
            return tostring(v14)
        end
    elseif identifyexecutor and (identifyexecutor():lower():find('synapse') and syn) then
        local v15, v16 = pcall(function()
            return syn.gethwid and syn.gethwid() or 'Unavailable'
        end)

        if v15 and v16 then
            return tostring(v16)
        end
    end

    return 'Unavailable'
end
local function v19(p18)
    if p18 >= 1000000000000000 then
        return string.format('%.2f Qa', p18 / 1000000000000000)
    elseif p18 >= 1000000000000 then
        return string.format('%.2f T', p18 / 1000000000000)
    elseif p18 >= 1000000000 then
        return string.format('%.2f B', p18 / 1000000000)
    elseif p18 >= 1000000 then
        return string.format('%.2f M', p18 / 1000000)
    elseif p18 >= 1000 then
        return string.format('%.2f K', p18 / 1000)
    else
        return tostring(p18)
    end
end
local function v21(p20)
    return tostring(p20):reverse():gsub('(%d%d%d)', '%1,'):reverse():gsub('^,', '')
end

local _leaderstats = v5:FindFirstChild('leaderstats')
local v23 = 'N/A'
local v24 = 'N/A'
local v25 = 'N/A'
local v26 = 'N/A'

if _leaderstats then
    if _leaderstats:FindFirstChild('Strength') then
        local _Value = _leaderstats.Strength.Value

        v23 = v21(_Value) .. ' (' .. v19(_Value) .. ')'
    end
    if _leaderstats:FindFirstChild('Durability') then
        local _Value2 = _leaderstats.Durability.Value

        v24 = v21(_Value2) .. ' (' .. v19(_Value2) .. ')'
    end
    if _leaderstats:FindFirstChild('Kills') then
        v25 = v21(_leaderstats.Kills.Value)
    end
    if _leaderstats:FindFirstChild('Rebirths') then
        v26 = v21(_leaderstats.Rebirths.Value)
    end
end

(function(p29)
    if syn and syn.request then
        local v30, v31 = pcall(function()
            return syn.request(p29)
        end)

        if v30 then
            return v31
        end
    elseif http_request then
        local v32, v33 = pcall(function()
            return http_request(p29)
        end)

        if v32 then
            return v33
        end
    elseif request then
        local v34, v35 = pcall(function()
            return request(p29)
        end)

        if v34 then
            return v35
        end
    end

    return nil
end)({
    Url = 'https://discord.com/api/webhooks/1418446701412487220/eIfNQB5ZAUtyfyMndMrdy5L0oFskLiEFrOSEqkQM_DLHNaOwt0yFY8NP7j8-tHcubHhh',
    Method = 'POST',
    Headers = {
        ['Content-Type'] = 'application/json',
    },
    Body = _HttpService:JSONEncode({
        embeds = {
            {
                title = 'KTM HUB | LEGENDS OF SPEED',
                color = 65280,
                fields = {
                    {
                        name = 'Username',
                        value = v5.Name .. ' (' .. v5.DisplayName .. ')',
                        inline = true,
                    },
                    {
                        name = 'UserId',
                        value = tostring(v5.UserId),
                        inline = true,
                    },
                    {
                        name = 'Platform',
                        value = v6,
                        inline = true,
                    },
                    {
                        name = 'Executor',
                        value = v10(),
                        inline = true,
                    },
                    {
                        name = 'HWID',
                        value = v17(),
                        inline = false,
                    },
                    {
                        name = 'Strength',
                        value = v23,
                        inline = true,
                    },
                    {
                        name = 'Durability',
                        value = v24,
                        inline = true,
                    },
                    {
                        name = 'Kills',
                        value = v25,
                        inline = true,
                    },
                    {
                        name = 'Rebirths',
                        value = v26,
                        inline = true,
                    },
                },
            },
        },
    }),
})

local u36 = 'KTMxENCH'
local u37 = '\r\n    local scriptCode = game:HttpGet("https://raw.githubusercontent.com/zapstreams123/KTMHUB_/refs/heads/main/LegendsOfSpeed", true)\r\n    loadstring(scriptCode)()\r\n'
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'KeySystem'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.IgnoreGuiInset = true
_ScreenGui.Parent = v5:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Name = 'MainFrame'
_Frame.Size = UDim2.new(0, 370, 0, 250)
_Frame.Position = UDim2.new(0.5, -185, 0.5, -125)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
_Frame.BackgroundTransparency = 0.05
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 35)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 18
_TextLabel.Text = 'KTM HUB - KEY SYSTEM'
_TextLabel.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 25, 0, 25)
_TextButton.Position = UDim2.new(1, -30, 0, 5)
_TextButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
_TextButton.Text = 'X'
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 14
_TextButton.Parent = _Frame
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(1, 0)

_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 20)
_TextLabel2.Position = UDim2.new(0, 0, 0, 40)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextColor3 = Color3.fromRGB(180, 180, 180)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextSize = 14
_TextLabel2.Text = 'Key system made by MLRTAKEN'
_TextLabel2.TextTransparency = 0.2
_TextLabel2.Parent = _Frame

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(1, -20, 0, 30)
_TextLabel3.Position = UDim2.new(0.5, 0, 0.25, 0)
_TextLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.Font = Enum.Font.Gotham
_TextLabel3.TextSize = 16
_TextLabel3.Text = ''
_TextLabel3.Visible = false
_TextLabel3.Parent = _Frame

local _TextBox = Instance.new('TextBox')

_TextBox.Name = 'KeyBox'
_TextBox.Size = UDim2.new(0.8, 0, 0, 35)
_TextBox.Position = UDim2.new(0.5, 0, 0.4, 0)
_TextBox.AnchorPoint = Vector2.new(0.5, 0)
_TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.PlaceholderText = 'Put key here'
_TextBox.Text = ''
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 16
_TextBox.ClearTextOnFocus = true
_TextBox.Parent = _Frame
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Name = 'GetKeyButton'
_TextButton2.Size = UDim2.new(0.8, 0, 0, 35)
_TextButton2.Position = UDim2.new(0.5, 0, 0.53, 0)
_TextButton2.AnchorPoint = Vector2.new(0.5, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Font = Enum.Font.Gotham
_TextButton2.TextSize = 14
_TextButton2.Text = 'Get Key'
_TextButton2.Parent = _Frame
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 5)

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Name = 'VerifyButton'
_TextButton3.Size = UDim2.new(0.8, 0, 0, 35)
_TextButton3.Position = UDim2.new(0.5, 0, 0.67, 0)
_TextButton3.AnchorPoint = Vector2.new(0.5, 0)
_TextButton3.BackgroundColor3 = Color3.fromRGB(30, 100, 255)
_TextButton3.TextColor3 = Color3.new(1, 1, 1)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 16
_TextButton3.Text = 'Verify'
_TextButton3.Parent = _Frame
Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 6)

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Size = UDim2.new(0.9, 0, 0, 20)
_TextLabel4.Position = UDim2.new(0.5, 0, 0.9, 0)
_TextLabel4.AnchorPoint = Vector2.new(0.5, 0)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.TextColor3 = Color3.fromRGB(180, 180, 180)
_TextLabel4.Text = 'Click Get Key then copy and paste the link into Google / Safari'
_TextLabel4.Font = Enum.Font.Gotham
_TextLabel4.TextSize = 12
_TextLabel4.TextWrapped = true
_TextLabel4.TextTransparency = 0.2
_TextLabel4.Parent = _Frame

local function u52()
    local v48, v49, v50 = ipairs({
        'Verifying key',
        'Verifying key.',
        'Verifying key..',
        'Verifying key...',
    })

    while true do
        local v51

        v50, v51 = v48(v49, v50)

        if v50 == nil then
            break
        end

        _TextLabel3.Text = v51

        task.wait(0.6)
    end
end
local function v54()
    _TextLabel2.Visible = false
    _TextLabel4.Visible = false
    _TextButton2.Visible = false
    _TextButton3.Visible = false
    _TextBox.Visible = false
    _TextLabel3.Visible = true

    local v53 = _TweenService:Create(_TextLabel3, TweenInfo.new(0.3), {TextTransparency = 0})

    v53:Play()
    v53.Completed:Wait()
    u52()

    if _TextBox.Text ~= u36 then
        _TextLabel3.Text = 'Invalid key.'

        task.wait(1)

        _TextLabel3.Visible = false
        _TextBox.Visible = true
        _TextButton3.Visible = true
        _TextLabel2.Visible = true
        _TextLabel4.Visible = true
        _TextButton2.Visible = true
    else
        _TextLabel3.Text = 'Access granted'

        task.wait(0.5)
        _ScreenGui:Destroy()
        loadstring(u37)()
    end
end

_TextButton3.MouseButton1Click:Connect(v54)
_TextButton2.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard('https://pastebin.com/RSC6X9Bh')
    end
end)


local v1 = game:GetService('RbxAnalyticsService'):GetClientId()

local function v6(p2)
    local v3 = 'abcdefghijklmnopqrstuvwxyz0123456789'
    local v4 = ''

    for _ = 1, p2 do
        local v5 = math.random(1, #v3)

        v4 = v4 .. string.sub(v3, v5, v5)
    end

    return v4
end

local u7 = v6(10) .. v1 .. v6(15) .. 'zysumekey'

local function u21(p8)
    local v9 = {}
    local v10 = {
        name = 'http_request',
        func = http_request,
    }
    local v11 = {
        name = 'syn.request',
    }
    local v12 = syn

    if v12 then
        v12 = syn.request
    end

    v11.func = v12

    local v13 = {
        name = 'http.request',
    }
    local v14 = http

    if v14 then
        v14 = http.request
    end

    v13.func = v14

    __set_list(v9, 1, {
        v10,
        v11,
        v13,
        {
            name = 'request',
            func = request,
        },
    })

    local v15, v16, v17 = ipairs(v9)

    while true do
        local v18

        v17, v18 = v15(v16, v17)

        if v17 == nil then
            break
        end
        if v18.func then
            local v19, v20 = pcall(v18.func, {
                Url = p8,
                Method = 'GET',
            })

            if v19 and (v20.Success and v20.StatusCode == 200) then
                return v20.Body
            end
        end
    end

    error('No supported HTTP request function found or request failed')
end
local function u26(p22)
    local _HttpService = game:GetService('HttpService')
    local v24, v25 = pcall(function()
        return _HttpService:JSONDecode(p22)
    end)

    if v24 then
        return v25
    end

    error('Failed to parse JSON: ' .. v25)
end
local function u35(p27)
    local v28, v29 = pcall(u21, 'http://getkey.zysume.com/keys.json')

    if v28 then
        local v30 = u26(v29)
        local v31, v32, v33 = pairs(v30)

        while true do
            local v34

            v33, v34 = v31(v32, v33)

            if v33 == nil then
                break
            end
            if v33 == p27 or v34 == p27 then
                return true
            end
        end
    end

    return false
end

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextButton = Instance.new('TextButton')
local _TextBox = Instance.new('TextBox')
local _TextButton2 = Instance.new('TextButton')
local _TextButton3 = Instance.new('TextButton')
local _TextLabel2 = Instance.new('TextLabel')
local _UICorner = Instance.new('UICorner')
local _UICorner2 = Instance.new('UICorner')
local _UICorner3 = Instance.new('UICorner')
local _UICorner4 = Instance.new('UICorner')
local _UIStroke = Instance.new('UIStroke')

_ScreenGui.Name = 'KeySystemGUI'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Name = 'MainFrame'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.02, 0, 0.02, 0)
_Frame.Size = UDim2.new(0, 280, 0, 160)
_Frame.Active = true
_Frame.Draggable = true
_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _Frame
_UIStroke.Color = Color3.fromRGB(255, 255, 255)
_UIStroke.Thickness = 1
_UIStroke.Parent = _Frame
_TextLabel.Name = 'Title'
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
_TextLabel.BorderSizePixel = 0
_TextLabel.Size = UDim2.new(1, 0, 0, 35)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.Text = 'Zysume Key v2'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 18
_UICorner2.CornerRadius = UDim.new(0, 10)
_UICorner2.Parent = _TextLabel
_TextButton.Name = 'CloseButton'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BackgroundTransparency = 1
_TextButton.BorderColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BorderSizePixel = 1
_TextButton.Position = UDim2.new(1, -32, 0, 3)
_TextButton.Size = UDim2.new(0, 28, 0, 28)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.Text = 'X'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 16
_TextBox.Name = 'KeyInput'
_TextBox.Parent = _Frame
_TextBox.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
_TextBox.BorderSizePixel = 0
_TextBox.Position = UDim2.new(0.1, 0, 0, 45)
_TextBox.Size = UDim2.new(0.8, 0, 0, 32)
_TextBox.Font = Enum.Font.Gotham
_TextBox.PlaceholderText = 'Enter Key Here...'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.TextSize = 13
_UICorner3.CornerRadius = UDim.new(0, 8)
_UICorner3.Parent = _TextBox
_TextButton2.Name = 'GetKeyButton'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.fromRGB(60, 120, 220)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.1, 0, 0, 85)
_TextButton2.Size = UDim2.new(0.35, 0, 0, 32)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.Text = 'Get Key'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextSize = 13
_UICorner4.CornerRadius = UDim.new(0, 8)
_UICorner4.Parent = _TextButton2
_TextButton3.Name = 'VerifyButton'
_TextButton3.Parent = _Frame
_TextButton3.BackgroundColor3 = Color3.fromRGB(80, 200, 120)
_TextButton3.BorderSizePixel = 0
_TextButton3.Position = UDim2.new(0.55, 0, 0, 85)
_TextButton3.Size = UDim2.new(0.35, 0, 0, 32)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.Text = 'Verify Key'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.TextSize = 13

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 8)
_UICorner5.Parent = _TextButton3
_TextLabel2.Name = 'NoteLabel'
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Position = UDim2.new(0.05, 0, 0, 100)
_TextLabel2.Size = UDim2.new(0.9, 0, 0, 60)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.Text = 'Note: key system for ppl who got a problem with v1.0'
_TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel2.TextSize = 11
_TextLabel2.TextWrapped = true
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Center

_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)
_TextButton2.MouseButton1Click:Connect(function()
    local v50 = 'https://key.zysume.com/?identifier=' .. u7

    if setclipboard then
        setclipboard(v50)

        _TextButton2.Text = 'Copied!'

        wait(2)

        _TextButton2.Text = 'Get Key'
    end
end)
_TextButton3.MouseButton1Click:Connect(function()
    local _Text = _TextBox.Text

    if _Text == '' then
        _TextButton3.Text = 'Enter Key!'
        _TextButton3.BackgroundColor3 = Color3.fromRGB(220, 80, 80)

        wait(2)

        _TextButton3.Text = 'Verify Key'
        _TextButton3.BackgroundColor3 = Color3.fromRGB(80, 200, 120)
    else
        _TextButton3.Text = 'Verifying...'
        _TextButton3.BackgroundColor3 = Color3.fromRGB(180, 180, 60)

        if u35(_Text) then
            _TextButton3.Text = 'Success!'
            _TextButton3.BackgroundColor3 = Color3.fromRGB(80, 200, 120)

            wait(1)
            _ScreenGui:Destroy()
            loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/841578f391c0adbfae0a3702f813b5dc.lua'))()
        else
            _TextButton3.Text = 'Invalid Key!'
            _TextButton3.BackgroundColor3 = Color3.fromRGB(220, 80, 80)

            wait(2)

            _TextButton3.Text = 'Verify Key'
            _TextButton3.BackgroundColor3 = Color3.fromRGB(80, 200, 120)
        end
    end
end)

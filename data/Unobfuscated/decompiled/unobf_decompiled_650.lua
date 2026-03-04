
local _HttpService = game:GetService('HttpService')
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u3 = 5815
local u4 = 'da57bb19-f9cb-4ba4-9978-038bfcc9e7af'
local u5 = true
local u6 = 'PartyRivalsSavedKey.json'
local v7 = {SavedKey = nil}
local u8

if isfile and (isfile(u6) and readfile) then
    local v9

    v9, u8 = pcall(function()
        return _HttpService:JSONDecode(readfile(u6))
    end)

    if not v9 then
        u8 = v7
    end
else
    u8 = v7
end

local function u11()
    if writefile then
        local v10 = _HttpService

        writefile(u6, v10:JSONEncode(u8))
    end
end

local u12 = {
    MainFrame = Color3.fromRGB(20, 20, 25),
    TopBar = Color3.fromRGB(25, 25, 30),
    Sidebar = Color3.fromRGB(30, 30, 35),
    ContentFrame = Color3.fromRGB(40, 40, 45),
    Button = Color3.fromRGB(50, 50, 55),
    ButtonHover = Color3.fromRGB(70, 70, 75),
    ButtonText = Color3.fromRGB(220, 220, 220),
    TitleText = Color3.fromRGB(255, 255, 255),
    CloseButton = Color3.fromRGB(180, 40, 40),
    ToggleOn = Color3.fromRGB(100, 180, 100),
    ToggleOff = Color3.fromRGB(220, 100, 100),
    ToggleCircle = Color3.fromRGB(255, 255, 255),
    Selected = Color3.fromRGB(0, 170, 255),
}

local function u14(p13)
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'Notification',
        Text = p13,
        Duration = 3,
    })
end

repeat
    task.wait(1)
until game:IsLoaded() or _LocalPlayer

local u15 = 'https://raw.githubusercontent.com/PartyStarter240/Rivals/refs/heads/main/InitialUI.lua'
local u16 = false
local u17 = setclipboard or toclipboard
local u18 = request or http_request
local _char = string.char
local u20 = tostring
local _sub = string.sub
local _time = os.time
local _random = math.random
local _floor = math.floor
local u25 = gethwid or function()
    return _LocalPlayer.UserId
end
local u26 = ''
local u27 = 0

function lEncode(p28)
    return _HttpService:JSONEncode(p28)
end
function lDecode(p29)
    return _HttpService:JSONDecode(p29)
end

local function u39(p30)
    local v31 = tostring(p30)
    local v32 = {}

    for v33 = 1, #v31 do
        table.insert(v32, string.byte(v31, v33))
    end

    local v34, v35, v36 = ipairs(v32)
    local v37 = ''

    while true do
        local v38

        v36, v38 = v34(v35, v36)

        if v36 == nil then
            break
        end

        v37 = v37 .. string.format('%02x', v38)
    end

    return v37
end

local v40 = 'https://api.platoboost.com'
local v41 = u18({
    Url = v40 .. '/public/connectivity',
    Method = 'GET',
})
local u42 = (v41.StatusCode ~= 200 or v41.StatusCode ~= 429) and 'https://api.platoboost.net' or v40

function cacheLink()
    if u27 + 600 >= _time() then
        return true, u26
    else
        local v43 = u18
        local v44 = {
            Url = u42 .. '/public/start',
            Method = 'POST',
            Body = lEncode({
                service = u3,
                identifier = u39(u25()),
            }),
            Headers = {
                ['Content-Type'] = 'application/json',
            },
        }
        local v45 = v43(v44)

        if v45.StatusCode ~= 200 then
            if v45.StatusCode ~= 429 then
                local v46 = 'Failed to cache link.'

                u14(v46)

                return false, v46
            else
                local v47 = 'you are being rate limited, please wait 20 seconds and try again.'

                u14(v47)

                return false, v47
            end
        else
            local v48 = lDecode(v45.Body)

            if v48.success ~= true then
                u14(v48.message)

                return false, v48.message
            end

            u26 = v48.data.url
            u27 = _time()

            return true, u26
        end
    end
end

cacheLink()

local u49 = u42

local function u51()
    local v50 = ''

    for _ = 1, 16 do
        v50 = v50 .. _char(_floor(_random() * 26) + 97)
    end

    return v50
end

for _ = 1, 5 do
    local v52 = u51()

    task.wait(0.2)

    if u51() == v52 then
        local v53 = 'platoboost nonce error.'

        u14(v53)
        error(v53)
    end
end

local function u56()
    local v54, v55 = cacheLink()

    if v54 then
        print('SetClipBoard')
        u17(v55)
    end
end
local function u65(p57)
    local v58 = u51()
    local v59 = u49 .. '/public/redeem/' .. u20(u3)
    local v60 = {
        identifier = u39(u25()),
        key = p57,
    }

    if u5 then
        v60.nonce = v58
    end

    local v61 = u18
    local v62 = {
        Url = v59,
        Method = 'POST',
        Body = lEncode(v60),
        Headers = {
            ['Content-Type'] = 'application/json',
        },
    }
    local v63 = v61(v62)

    if v63.StatusCode ~= 200 then
        if v63.StatusCode ~= 429 then
            u14('server returned an invalid status code, please try again later.')

            return false
        else
            u14('you are being rate limited, please wait 20 seconds and try again.')

            return false
        end
    else
        local v64 = lDecode(v63.Body)

        if v64.success ~= true then
            if _sub(v64.message, 1, 27) ~= 'unique constraint violation' then
                u14(v64.message)

                return false
            else
                u14('you already have an active key, please wait for it to expire before redeeming it.')

                return false
            end
        else
            if v64.data.valid ~= true then
                u14('key is invalid.')

                return false
            end
            if not u5 then
                return true
            end
            if v64.data.hash == u39('true' .. '-' .. v58 .. '-' .. u4) then
                return true
            end

            u14('failed to verify integrity.')

            return false
        end
    end
end
local function u71(p66)
    if u16 ~= true then
        u16 = true

        local v67 = u51()
        local v68 = u49 .. '/public/whitelist/' .. u20(u3) .. '?identifier=' .. u39(u25()) .. '&key=' .. p66

        if u5 then
            v68 = v68 .. '&nonce=' .. v67
        end

        local v69 = u18({
            Url = v68,
            Method = 'GET',
        })

        u16 = false

        if v69.StatusCode ~= 200 then
            if v69.StatusCode ~= 429 then
                u14('server returned an invalid status code, please try again later.')

                return false
            else
                u14('you are being rate limited, please wait 20 seconds and try again.')

                return false
            end
        else
            local v70 = lDecode(v69.Body)

            if v70.success ~= true then
                u14(v70.message)

                return false
            end
            if v70.data.valid == true then
                return u5 and true or true
            end
            if _sub(p66, 1, 4) == 'FREE_' then
                return u65(p66)
            end

            u14('key is invalid.')

            return false
        end
    else
        u14('a request is already being sent, please slow down.')

        return false
    end
end

task.spawn(function()
    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _UICorner = Instance.new('UICorner')
    local _Frame2 = Instance.new('Frame')
    local _TextButton = Instance.new('TextButton')
    local _TextLabel = Instance.new('TextLabel')
    local _Frame3 = Instance.new('Frame')

    _ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Frame.Parent = _ScreenGui
    _Frame.BackgroundColor3 = u12.MainFrame
    _Frame.Size = UDim2.new(0, 400, 0, 250)
    _Frame.Position = UDim2.new(0.3, 0, 0.3, 0)
    _Frame.BorderSizePixel = 0
    _UICorner.CornerRadius = UDim.new(0, 8)
    _UICorner.Parent = _Frame
    _Frame2.Parent = _Frame
    _Frame2.BackgroundColor3 = u12.TopBar
    _Frame2.Size = UDim2.new(1, 0, 0, 30)
    _Frame2.BorderSizePixel = 0
    _TextLabel.Parent = _Frame2
    _TextLabel.Text = "Party's Rivals Mod Key System"
    _TextLabel.TextColor3 = u12.TitleText
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextSize = 16
    _TextLabel.Position = UDim2.new(0, 10, 0, 0)
    _TextLabel.Size = UDim2.new(0.7, 0, 1, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _TextButton.Parent = _Frame2
    _TextButton.Text = 'X'
    _TextButton.BackgroundColor3 = u12.CloseButton
    _TextButton.Size = UDim2.new(0, 30, 0, 22)
    _TextButton.Position = UDim2.new(1, -35, 0.1, 0)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextColor3 = u12.TitleText
    _TextButton.TextSize = 14
    _TextButton.BorderSizePixel = 0
    _Frame3.Parent = _Frame
    _Frame3.BackgroundColor3 = u12.ContentFrame
    _Frame3.Size = UDim2.new(1, -20, 1, -50)
    _Frame3.Position = UDim2.new(0, 10, 0, 40)
    _Frame3.BorderSizePixel = 0

    local _TextBox = Instance.new('TextBox')

    _TextBox.Parent = _Frame3
    _TextBox.PlaceholderText = 'Enter your key...'
    _TextBox.BackgroundColor3 = u12.Sidebar
    _TextBox.Text = ''
    _TextBox.Size = UDim2.new(1, -20, 0, 40)
    _TextBox.Position = UDim2.new(0, 10, 0, 10)
    _TextBox.TextColor3 = u12.TitleText
    _TextBox.Font = Enum.Font.Gotham
    _TextBox.TextSize = 14
    _TextBox.ClearTextOnFocus = false
    Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)

    local function v90(p80, p81, p82, p83, p84)
        local v85 = p83 or 5
        local _Frame4 = Instance.new('Frame')

        _Frame4.Name = p80 .. '_Container'
        _Frame4.Parent = _Frame3
        _Frame4.BackgroundTransparency = 1
        _Frame4.Size = UDim2.new(0.45, 0, 0, 35 + v85 * 2)

        if p84 then
            local _X = _Frame3.AbsoluteSize.X
            local v88 = _X * 0.45

            _Frame4.Position = UDim2.new(0, (_X - v88) / 2, 0, p82 - v85)
        else
            _Frame4.Position = UDim2.new(p80 == 'GetKey' and 0.05 or 0.5, 0, 0, p82 - v85)
        end

        local _TextButton2 = Instance.new('TextButton')

        _TextButton2.Name = p80
        _TextButton2.Parent = _Frame4
        _TextButton2.Text = p81
        _TextButton2.BackgroundColor3 = u12.Button
        _TextButton2.Size = UDim2.new(1, -v85 * 2, 1, -v85 * 2)
        _TextButton2.Position = UDim2.new(0, v85, 0, v85)
        _TextButton2.TextColor3 = u12.ButtonText
        _TextButton2.Font = Enum.Font.GothamBold
        _TextButton2.TextSize = 14
        _TextButton2.BorderSizePixel = 0
        Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 6)

        _TextButton2.MouseEnter:Connect(function()
            _TextButton2.BackgroundColor3 = u12.ButtonHover
        end)
        _TextButton2.MouseLeave:Connect(function()
            _TextButton2.BackgroundColor3 = u12.Button
        end)

        return _TextButton2
    end

    local _GetKey = v90('GetKey', 'Get Key', 70, 16, false)

    v90('CheckKey', 'Check Key', 70, 16, false).MouseButton1Click:Connect(function()
        if _TextBox.Text ~= '' then
            if u71(_TextBox.Text) then
                u8.SavedKey = _TextBox.Text

                u11()
                u14('Your key is valid!')
                u14('Loading...')
                loadstring(game:HttpGet(u15))(_TextBox.Text)
                _ScreenGui:Destroy()
            else
                u14('Your key is invalid!')
            end
        end
    end)
    _GetKey.MouseButton1Click:Connect(u56)
    v90('UseSavedKey', 'Use Saved Key', 130, 16, true).MouseButton1Click:Connect(function()
        local _SavedKey = u8.SavedKey

        if _SavedKey then
            if u71(_SavedKey) then
                u14('Your saved key is valid!')
                u14('Loading...')
                loadstring(game:HttpGet(u15))(_SavedKey)
                _ScreenGui:Destroy()
            else
                u14('Saved key is invalid or expired.')

                u8.SavedKey = nil

                u11()
            end
        else
            u14('No saved key found.')
        end
    end)
    _TextButton.MouseButton1Click:Connect(function()
        _ScreenGui:Destroy()
    end)

    local u93 = nil
    local u94 = nil
    local u95 = nil

    _Frame2.InputBegan:Connect(function(p96)
        if p96.UserInputType == Enum.UserInputType.MouseButton1 then
            u93 = true
            u94 = p96.Position
            u95 = _Frame.Position

            p96.Changed:Connect(function()
                if p96.UserInputState == Enum.UserInputState.End then
                    u93 = false
                end
            end)
        end
    end)
    _Frame2.InputChanged:Connect(function(p97)
        if u93 and p97.UserInputType == Enum.UserInputType.MouseMovement then
            local v98 = p97.Position - u94

            _Frame.Position = UDim2.new(u95.X.Scale, u95.X.Offset + v98.X, u95.Y.Scale, u95.Y.Offset + v98.Y)
        end
    end)
end)


local _HttpService = game:GetService('HttpService')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'KeySystemUI'
_ScreenGui.Parent = game:GetService('CoreGui')
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 300, 0, 180)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -90)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame.BorderSizePixel = 0
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 30, 0, 30)
_TextButton.Position = UDim2.new(1, -35, 0, 5)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
_TextButton.Text = 'X'
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 18
_TextButton.Parent = _Frame
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 6)

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0, 260, 0, 40)
_TextBox.Position = UDim2.new(0, 20, 0, 50)
_TextBox.PlaceholderText = 'Enter your key...'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 16
_TextBox.Parent = _Frame
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 120, 0, 35)
_TextButton2.Position = UDim2.new(0, 20, 0, 110)
_TextButton2.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
_TextButton2.Text = 'Get Key'
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 16
_TextButton2.Parent = _Frame
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 6)

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Size = UDim2.new(0, 120, 0, 35)
_TextButton3.Position = UDim2.new(1, -140, 0, 110)
_TextButton3.BackgroundColor3 = Color3.fromRGB(60, 179, 113)
_TextButton3.Text = 'Enter'
_TextButton3.TextColor3 = Color3.new(1, 1, 1)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 16
_TextButton3.Parent = _Frame
Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 6)

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(0, 180, 0, 30)
_TextLabel.Position = UDim2.new(0.5, -90, 1, 10)
_TextLabel.BackgroundColor3 = Color3.fromRGB(20, 180, 90)
_TextLabel.Text = 'Copied to clipboard!'
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.Font = Enum.Font.Gotham
_TextLabel.TextSize = 14
_TextLabel.Visible = false
_TextLabel.Parent = _Frame
Instance.new('UICorner', _TextLabel).CornerRadius = UDim.new(0, 6)

_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)
_TextButton2.MouseButton1Click:Connect(function()
    setclipboard('https://lockr.so/40Jt4ZLAS')

    _TextLabel.Text = 'Copied to clipboard!'
    _TextLabel.BackgroundColor3 = Color3.fromRGB(20, 180, 90)
    _TextLabel.Visible = true

    task.delay(2, function()
        _TextLabel.Visible = false
    end)
end)
_TextButton3.MouseButton1Click:Connect(function()
    local _Text = _TextBox.Text

    if _Text == '' then
        return
    else
        local u10 = syn and syn.request or http and http.request or (request or http_request)

        if u10 then
            local v13, v14 = pcall(function()
                local v11 = u10
                local v12 = {
                    Url = 'https://bstlar.com/keys/validate/' .. _Text,
                    Method = 'GET',
                    Headers = {
                        bstk = 'vLEJWtzNGc7b895pz4J2ye3M5BdOdZlhrF3F',
                    },
                }

                return v11(v12)
            end)

            if v13 and (v14 and v14.Body) then
                local _Body = v14.Body
                local u16 = nil

                pcall(function()
                    u16 = _HttpService:JSONDecode(_Body)
                end)

                if u16 and u16.valid == true then
                    _ScreenGui:Destroy()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/showsix/deadrails/refs/heads/main/script'))()
                else
                    _TextLabel.Text = 'Invalid key'
                    _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
                    _TextLabel.Visible = true

                    task.delay(2, function()
                        _TextLabel.Visible = false
                        _TextLabel.Text = 'Copied to clipboard!'
                        _TextLabel.BackgroundColor3 = Color3.fromRGB(20, 180, 90)
                    end)
                end
            else
                _TextLabel.Text = 'HTTP Request failed'
                _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
                _TextLabel.Visible = true

                task.delay(2, function()
                    _TextLabel.Visible = false
                end)
            end
        else
            warn('Your executor does not support HTTP requests.')

            _TextLabel.Text = 'Unsupported executor'
            _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
            _TextLabel.Visible = true

            task.delay(2, function()
                _TextLabel.Visible = false
            end)

            return
        end
    end
end)

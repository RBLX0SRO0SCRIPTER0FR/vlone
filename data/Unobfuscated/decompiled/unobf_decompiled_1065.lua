
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextBox = Instance.new('TextBox')
local _TextButton = Instance.new('TextButton')
local _TextLabel = Instance.new('TextLabel')

_ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Parent = _ScreenGui
_Frame.Size = UDim2.new(0, 300, 0, 200)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -100)
_Frame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
_Frame.BackgroundTransparency = 0.3
_Frame.Active = true
_Frame.Draggable = true
_TextBox.Parent = _Frame
_TextBox.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextBox.Position = UDim2.new(0.1, 0, 0.4, 0)
_TextBox.Text = 'Enter your key...'
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.PlaceholderText = 'Enter your key...'
_TextBox.BackgroundTransparency = 0.9
_TextButton.Parent = _Frame
_TextButton.Size = UDim2.new(0.5, 0, 0.2, 0)
_TextButton.Position = UDim2.new(0.25, 0, 0.7, 0)
_TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton.Text = 'Submit'
_TextButton.TextColor3 = Color3.new(1, 1, 1)

local u6 = 'https://raw.githubusercontent.com/ValentinDev-Xp/Game-Cheats/main/Protected_9153020588122356.lua.txt'
local _httpsrawgithubusercontentcomLyncyCheatsHostedKeysmainKeyslua = game:HttpGet('https://raw.githubusercontent.com/LyncyCheats/HostedKeys/main/Keys.lua')
local v8 = loadstring(_httpsrawgithubusercontentcomLyncyCheatsHostedKeysmainKeyslua)()
local _keyExpiration = v8.keyExpiration
local _whitelistedKeys = v8.whitelistedKeys
local u11 = {}

local function u14(p12)
    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Parent = _Frame
    _TextLabel2.Size = UDim2.new(1, 0, 0, 20)
    _TextLabel2.Position = UDim2.new(0, 0, 0.9, 0)
    _TextLabel2.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
    _TextLabel2.Text = p12
    _TextLabel2.Font = Enum.Font.SourceSans
    _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel2.BackgroundTransparency = 0.7
    _TextLabel2.TextSize = 14

    wait(3)
    _TextLabel2:Destroy()
end

_TextButton.MouseButton1Click:Connect(function()
    local _Text = _TextBox.Text
    local v16 = os.time()
    local v17, v18, v19 = ipairs(_whitelistedKeys)
    local v20 = nil

    while true do
        local v21

        v19, v21 = v17(v18, v19)

        if v19 == nil then
            v21 = v20

            break
        end
        if _Text == v21.key then
            break
        end
    end

    if v21 then
        if (u11[_Text] or 0) < v21.maxUses then
            if v16 > _keyExpiration then
                u14('Chave expirada.')
                wait(3)
                print('Chave expirada.')
            else
                u11[_Text] = (u11[_Text] or 0) + 1

                u14('Chave v\u{e1}lida. A\u{e7}\u{e3}o ativada!')
                wait(3)
                loadstring(game:HttpGet(u6))()
                wait(5)
                _ScreenGui:Destroy()
                print('Chave v\u{e1}lida. A\u{e7}\u{e3}o ativada!')
            end
        else
            u14('Chave excedeu o limite de uso.')
            wait(3)
        end
    else
        u14('Chave inv\u{e1}lida.')
        wait(3)

        return
    end
end)

_TextLabel.Name = 'Title'
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.new(0, 0, 0)
_TextLabel.BackgroundTransparency = 0.5
_TextLabel.Position = UDim2.new(0.5, -75, 0, 10)
_TextLabel.Size = UDim2.new(0, 150, 0, 20)
_TextLabel.Text = 'Project Vision'
_TextLabel.TextColor3 = Color3.new(1, 0, 0)
_TextLabel.Font = Enum.Font.Fondamento
_TextLabel.TextSize = 24

(function()
    while true do
        wait(0.5)

        _TextLabel.TextColor3 = Color3.new(1, 0, 0)

        wait(0.5)

        _TextLabel.TextColor3 = Color3.new(1, 1, 1)
    end
end)()

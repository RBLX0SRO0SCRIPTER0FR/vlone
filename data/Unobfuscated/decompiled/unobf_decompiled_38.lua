
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Jxereas/UI-Libraries/main/notification_gui_library.lua', true))()
local _ScreenGui = Instance.new('ScreenGui')

function bn9ksmsnMSLOS012S(p3, p4)
    if p3 == 'bHSHsmd019sksasd' then
        bnHsdMDsnKsnaMDSsjddsposksadbyr = p4
        bnHsdMDsnKsnaMDSsjddsposks = 'no'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/treeofplant/461d-4682-97/main/asa58700f.lua', true))()

        if bnHsdMDsnKsnaMDSsjddsposks ~= 'trueogt15STjAlPT1IG6gw' then
            no1 = u1.new('error', 'Error', 'Incorrect key.')

            no1:deleteTimeout(2)
        else
            yes1 = u1.new('success', 'Success', 'Correct key.')

            _ScreenGui:Destroy()
            delfile('Thundy.txt')
            writefile('Thundy.txt', p4)
            yes1:deleteTimeout(2)

            local _ScreenGui2 = Instance.new('ScreenGui')
            local _Frame = Instance.new('Frame')
            local _UICorner = Instance.new('UICorner')
            local _TextLabel = Instance.new('TextLabel')
            local _Frame2 = Instance.new('Frame')
            local _ImageLabel = Instance.new('ImageLabel')
            local _ImageButton = Instance.new('ImageButton')
            local _TextButton = Instance.new('TextButton')
            local _UICorner2 = Instance.new('UICorner')

            _ScreenGui2.Name = 'GAMEGUIGUI'
            _ScreenGui2.Parent = game.CoreGui
            _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            _Frame.Name = 'TaxiBoss'
            _Frame.Parent = _ScreenGui2
            _Frame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
            _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _Frame.BorderSizePixel = 0
            _Frame.Position = UDim2.new(0.366710007, 0, 0.455555558, 0)
            _Frame.Size = UDim2.new(0, 410, 0, 61)
            _Frame.Active = true
            _Frame.Draggable = true
            _UICorner.Parent = _Frame
            _TextLabel.Parent = _Frame
            _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _TextLabel.BorderSizePixel = 0
            _TextLabel.Position = UDim2.new(0.0292612966, 0, 0.112912036, 0)
            _TextLabel.Size = UDim2.new(0, 116, 0, 21)
            _TextLabel.Font = Enum.Font.FredokaOne
            _TextLabel.Text = 'Thundy'
            _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel.TextSize = 18
            _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
            _TextLabel.TextYAlignment = Enum.TextYAlignment.Top
            _Frame2.Name = 'DropShadowHolder'
            _Frame2.Parent = _Frame
            _Frame2.BackgroundTransparency = 1
            _Frame2.BorderSizePixel = 0
            _Frame2.Size = UDim2.new(1, 0, 1, 0)
            _Frame2.ZIndex = 0
            _ImageLabel.Name = 'DropShadow'
            _ImageLabel.Parent = _Frame2
            _ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            _ImageLabel.BackgroundTransparency = 1
            _ImageLabel.BorderSizePixel = 0
            _ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
            _ImageLabel.Size = UDim2.new(1, 47, 1, 47)
            _ImageLabel.ZIndex = 0
            _ImageLabel.Image = 'rbxassetid://6015897843'
            _ImageLabel.ImageColor3 = Color3.fromRGB(0, 0, 0)
            _ImageLabel.ImageTransparency = 0.5
            _ImageLabel.ScaleType = Enum.ScaleType.Slice
            _ImageLabel.SliceCenter = Rect.new(49, 49, 450, 450)
            _ImageButton.Name = 'Close'
            _ImageButton.Parent = _Frame
            _ImageButton.Active = false
            _ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _ImageButton.BackgroundTransparency = 1
            _ImageButton.Position = UDim2.new(0.917369246, 0, 0.109070823, 0)
            _ImageButton.Selectable = false
            _ImageButton.Size = UDim2.new(0, 21, 0, 21)
            _ImageButton.Image = 'http://www.roblox.com/asset/?id=12707060750'
            _TextButton.Name = 'Infintiymoney'
            _TextButton.Parent = _Frame
            _TextButton.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
            _TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _TextButton.BorderSizePixel = 0
            _TextButton.Position = UDim2.new(0.0536585376, 0, 0.469859213, 0)
            _TextButton.Size = UDim2.new(0, 365, 0, 21)
            _TextButton.Font = Enum.Font.FredokaOne
            _TextButton.Text = 'Infinite Money'
            _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton.TextSize = 14
            _UICorner2.Parent = _TextButton

            local function v14()
                Instance.new('LocalScript', _ImageButton).Parent.MouseButton1Down:connect(function()
                    _ScreenGui2:Destroy()
                    _ScreenGui2:deleteTimeout(2)
                end)
            end

            coroutine.wrap(v14)()

            local function v23()
                Instance.new('LocalScript', _TextButton).Parent.MouseButton1Down:connect(function()
                    local u15 = 'https://raw.githubusercontent.com/iz037/Zeld-Hub/main/Script/'

                    local function v19(p16)
                        pcall(function()
                            t = 0

                            while true do
                                local v17, u18 = pcall(function()
                                    loadstring(game:HttpGet(u15 .. p16))()
                                end)

                                if not v17 then
                                    spawn(function()
                                        error(u18)
                                    end)
                                end

                                t = t + 1

                                wait(1)

                                if getgenv().Executed or t >= 1 then
                                    return
                                end
                            end
                        end)
                    end

                    local _PlaceId = game.PlaceId
                    local _GameId = game.GameId
                    local v22 = {
                        RG = {914010731},
                        PTMEBGE = {3411100258},
                        TRSE = {14795754298, 14872686205},
                        Chaos = {6441847031},
                        BaldeBall = {14732610803, 13772394625},
                        FTZ = {4954096313, 5096191125, 5941839954},
                        RT2 = {6299805723},
                        TB2 = {7305309231},
                    }

                    if table.find(v22.TRSE, _GameId) then
                        v19('The%20Russian%20Sleep%20Experiment.lua')
                    elseif table.find(v22.RG, _PlaceId) then
                        v19('RoGhoul.lua')
                    elseif table.find(v22.BaldeBall, _PlaceId) then
                        v19('Blade%20Ball.lua')
                    elseif table.find(v22.Chaos, _PlaceId) then
                        v19('Chaos.lua')
                    elseif table.find(v22.FTZ, _PlaceId) then
                        v19('Field%20Trip%20Z.lua')
                    elseif table.find(v22.PTMEBGE, _PlaceId) then
                        v19('prtty%20much%20evry%20bordr%20gam%20evr.lua')
                    elseif table.find(v22.RT2, _PlaceId) then
                        v19('Restaurant%20Tycoon%202.lua')
                    elseif table.find(v22.TB2, _PlaceId) then
                        v19('Taxi%20Boss.lua')
                    end
                end)
            end

            coroutine.wrap(v23)()
            print('cor')
        end
    end
end

if not pcall(function()
    savedkey121 = readfile('Thundy.txt')
end) then
    writefile('Thundy.txt', 'start')
end

bn9ksmsnMSLOS012S('bHSHsmd019sksasd', readfile('Thundy.txt'))

local _Frame3 = Instance.new('Frame')
local _UICorner3 = Instance.new('UICorner')
local _TextLabel2 = Instance.new('TextLabel')
local _Frame4 = Instance.new('Frame')
local _ImageLabel2 = Instance.new('ImageLabel')
local _ImageButton2 = Instance.new('ImageButton')
local _TextButton2 = Instance.new('TextButton')
local _UICorner4 = Instance.new('UICorner')
local _TextButton3 = Instance.new('TextButton')
local _UICorner5 = Instance.new('UICorner')
local _TextLabel3 = Instance.new('TextLabel')
local _Frame5 = Instance.new('Frame')
local _TextBox = Instance.new('TextBox')
local _TextButton4 = Instance.new('TextButton')
local _UICorner6 = Instance.new('UICorner')

_ScreenGui.Name = 'KeySystem123'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame3.Name = 'KeySys'
_Frame3.Parent = _ScreenGui
_Frame3.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
_Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame3.BorderSizePixel = 0
_Frame3.Position = UDim2.new(0.386866063, 0, 0.412345678, 0)
_Frame3.Size = UDim2.new(0, 347, 0, 142)
_UICorner3.Parent = _Frame3
_TextLabel2.Parent = _Frame3
_TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(0.031700287, 0, 0.0492957756, 0)
_TextLabel2.Size = UDim2.new(0, 116, 0, 21)
_TextLabel2.Font = Enum.Font.Unknown
_TextLabel2.Text = 'Key System'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextSize = 18
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.TextYAlignment = Enum.TextYAlignment.Top
_Frame4.Name = 'DropShadowHolder'
_Frame4.Parent = _Frame3
_Frame4.BackgroundTransparency = 1
_Frame4.BorderSizePixel = 0
_Frame4.Size = UDim2.new(1, 0, 1, 0)
_Frame4.ZIndex = 0
_ImageLabel2.Name = 'DropShadow'
_ImageLabel2.Parent = _Frame4
_ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.BorderSizePixel = 0
_ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
_ImageLabel2.Size = UDim2.new(1, 47, 1, 47)
_ImageLabel2.ZIndex = 0
_ImageLabel2.Image = 'rbxassetid://6015897843'
_ImageLabel2.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel2.ImageTransparency = 0.5
_ImageLabel2.ScaleType = Enum.ScaleType.Slice
_ImageLabel2.SliceCenter = Rect.new(49, 49, 450, 450)
_ImageButton2.Name = 'Close'
_ImageButton2.Parent = _Frame3
_ImageButton2.Active = false
_ImageButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton2.BackgroundTransparency = 1
_ImageButton2.Position = UDim2.new(0.939320505, 0, 0, 0)
_ImageButton2.Selectable = false
_ImageButton2.Size = UDim2.new(0, 21, 0, 21)
_ImageButton2.Image = 'http://www.roblox.com/asset/?id=12707060750'
_TextButton2.Name = 'JoinDiscord'
_TextButton2.Parent = _Frame3
_TextButton2.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
_TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.031315431, 0, 0.81201601, 0)
_TextButton2.Size = UDim2.new(0, 71, 0, 19)
_TextButton2.Font = Enum.Font.SourceSansSemibold
_TextButton2.Text = 'Get Key'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextSize = 12
_UICorner4.CornerRadius = UDim.new(0, 6)
_UICorner4.Parent = _TextButton2
_TextButton3.Name = 'CopyDiscord'
_TextButton3.Parent = _Frame3
_TextButton3.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
_TextButton3.BorderColor3 = Color3.fromRGB(85, 0, 0)
_TextButton3.BorderSizePixel = 2
_TextButton3.Position = UDim2.new(0.258726269, 0, 0.81201601, 0)
_TextButton3.Size = UDim2.new(0, 71, 0, 19)
_TextButton3.Font = Enum.Font.SourceSansSemibold
_TextButton3.Text = 'Copy Discord'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.TextSize = 12
_UICorner5.CornerRadius = UDim.new(0, 6)
_UICorner5.Parent = _TextButton3
_TextLabel3.Parent = _Frame3
_TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Position = UDim2.new(0.493662894, 0, 0.808494866, 0)
_TextLabel3.Size = UDim2.new(0, 175, 0, 19)
_TextLabel3.Font = Enum.Font.SourceSansSemibold
_TextLabel3.Text = 'Keys are in the discord Copy or Join'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.TextSize = 12
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_Frame5.Name = 'TextBox'
_Frame5.Parent = _Frame3
_Frame5.Active = true
_Frame5.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
_Frame5.BorderColor3 = Color3.fromRGB(255, 255, 255)
_Frame5.BorderSizePixel = 2
_Frame5.Position = UDim2.new(0.0706382543, 0, 0.296774, 0)
_Frame5.Selectable = true
_Frame5.Size = UDim2.new(0, 296, 0, 23)
_TextBox.Name = 'KeyInput'
_TextBox.Parent = _Frame5
_TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.BackgroundTransparency = 1
_TextBox.ClipsDescendants = true
_TextBox.Position = UDim2.new(0.0214441754, 0, 0, 0)
_TextBox.Size = UDim2.new(0, 290, 0, 23)
_TextBox.Font = Enum.Font.SourceSansSemibold
_TextBox.PlaceholderText = 'Paste Key'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.TextSize = 13
_TextButton4.Name = 'Check Key'
_TextButton4.Parent = _Frame3
_TextButton4.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
_TextButton4.BorderColor3 = Color3.fromRGB(85, 0, 0)
_TextButton4.BorderSizePixel = 2
_TextButton4.Position = UDim2.new(0.392941535, 0, 0.518604994, 0)
_TextButton4.Size = UDim2.new(0, 71, 0, 19)
_TextButton4.Font = Enum.Font.SourceSansSemibold
_TextButton4.Text = 'Check Key'
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.TextSize = 12
_UICorner6.CornerRadius = UDim.new(0, 6)
_UICorner6.Parent = _TextButton4

local function v39()
    Instance.new('LocalScript', _ImageButton2).Parent.MouseButton1Down:connect(function()
        _ScreenGui:Destroy()
        _ScreenGui:deleteTimeout(2)
    end)
end

coroutine.wrap(v39)()

local function v45()
    Instance.new('LocalScript', _TextButton2)
    _TextButton2.MouseButton1Down:Connect(function()
        mhm131313 = u1.new('success', 'Joining Discord', 'Opened Discord')

        mhm131313:deleteTimeout(2)

        local v40 = syn and syn.request or (http and http.request or http_request)

        if v40 then
            local v41 = {
                Url = 'http://127.0.0.1:6463/rpc?v=1',
                Method = 'POST',
                Headers = {
                    ['Content-Type'] = 'application/json',
                    Origin = 'https://discord.com',
                },
            }
            local _HttpService = game:GetService('HttpService')
            local _JSONEncode = _HttpService.JSONEncode
            local v44 = {
                cmd = 'INVITE_BROWSER',
                args = {
                    code = 'rHyGXB63kr',
                },
                nonce = game:GetService('HttpService'):GenerateGUID(false),
            }

            v41.Body = _JSONEncode(_HttpService, v44)

            v40(v41)
        end
    end)
end

coroutine.wrap(v45)()

local function v46()
    Instance.new('LocalScript', _TextButton3)
    _TextButton3.MouseButton1Down:Connect(function()
        setclipboard('https://discord.gg/rHyGXB63kr')

        mhm131313 = u1.new('success', 'Copied', 'Copied in your clipboard')

        mhm131313:deleteTimeout(2)
    end)
end

coroutine.wrap(v46)()

local function v47()
    Instance.new('LocalScript', _TextButton4)
    _TextButton4.MouseButton1Click:Connect(function()
        bn9ksmsnMSLOS012S('bHSHsmd019sksasd', _TextBox.Text)
    end)
end

coroutine.wrap(v47)()

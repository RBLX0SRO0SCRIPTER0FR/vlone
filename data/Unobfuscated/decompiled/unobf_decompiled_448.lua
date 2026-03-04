
game:GetService('TweenService')
game:GetService('UserInputService')

local _Players = game:GetService('Players')
local _HttpService = game:GetService('HttpService')
local u3 = 'TYFORUSING11'
local u4 = 'https://rekonise.com/key-sbxjb'
local _UserId = _Players.LocalPlayer.UserId

local function u9(p6, p7)
    local v8 = _HttpService

    writefile('key_data.json', v8:JSONEncode({
        key = p6,
        id = p7,
    }))
end
local function _()
    if not isfile('key_data.json') then
        return nil, nil
    end

    local v10 = _HttpService:JSONDecode(readfile('key_data.json'))

    return v10.key, v10.id
end
local function u12(p11)
    return p11 == u3
end
local function u14(p13)
    setclipboard(p13)
    print('Link copied to clipboard: ' .. p13)
end

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextBox = Instance.new('TextBox')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')

_ScreenGui.Parent = game.CoreGui
_ScreenGui.Enabled = false
_Frame.Parent = _ScreenGui
_Frame.Size = UDim2.new(0, 400, 0, 250)
_Frame.Position = UDim2.new(0.5, -200, 0.5, -125)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame.BorderSizePixel = 0
_Frame.BackgroundTransparency = 0.1
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 50)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'DD HUB Key System'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 24
_TextLabel.Font = Enum.Font.GothamBold
_TextBox.Parent = _Frame
_TextBox.Size = UDim2.new(0, 300, 0, 50)
_TextBox.Position = UDim2.new(0.5, -150, 0.5, -75)
_TextBox.PlaceholderText = 'Enter your key'
_TextBox.Text = ''
_TextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 18
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 8)
_TextButton.Parent = _Frame
_TextButton.Size = UDim2.new(0, 140, 0, 50)
_TextButton.Position = UDim2.new(0.5, -150, 0.8, -25)
_TextButton.Text = 'Submit'
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 18
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)
_TextButton2.Parent = _Frame
_TextButton2.Size = UDim2.new(0, 140, 0, 50)
_TextButton2.Position = UDim2.new(0.5, 10, 0.8, -25)
_TextButton2.Text = 'Get Key'
_TextButton2.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 18
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

_TextButton.MouseButton1Click:Connect(function()
    local _Text = _TextBox.Text

    if u12(_Text) then
        print('Key is valid!')
        u9(_Text, _UserId)

        _ScreenGui.Enabled = false

        executeMainScript()
    else
        print('Invalid key. Please try again.')
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    u14(u4)
end)
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'DD',
    Text = 'Inf Stamin on & Fixed Script Subscribe DD!!',
    Icon = 'rbxassetid://136857382556661',
    Duration = 60,
})

local v22, v23, v24 = pairs(getgc(true))

while true do
    local v25

    v24, v25 = v22(v23, v24)

    if v24 == nil then
        break
    end
    if typeof(v25) == 'table' and rawget(v25, 'getIsMaxed') then
        function v25.getIsMaxed()
            return false
        end
        function v25.getFlags()
            return 1
        end
        function v25.addFlags(p26, _)
            p26:setFlags(0)
        end
    end
    if typeof(v25) == 'table' and rawget(v25, 'spawnCharacter') then
        local _ = v25.spawnCharacter

        function v25.SpawnCharacter(_)
            local v27, v28, v29 = pairs(getgc(true))

            while true do
                local v30

                v29, v30 = v27(v28, v29)

                if v29 == nil then
                    break
                end
                if typeof(v30) == 'table' and rawget(v30, 'getIsMaxed') then
                    function v30.getIsMaxed()
                        return false
                    end
                    function v30.getFlags()
                        return 1
                    end
                    function v30.addFlags(p31, _)
                        p31:setFlags(0)
                    end
                end
            end
        end
    end
    if typeof(v25) == 'table' and rawget(v25, 'getCanJump') then
        function v25.getCanJump()
            return true
        end
    end
    if typeof(v25) == 'table' and rawget(v25, 'JUMP_DELAY_ADD') then
        v25.JUMP_DELAY_ADD = 0.5
    end
    if typeof(v25) == 'table' and rawget(v25, '_setStamina') then
        function v25._setStamina(p32, _)
            p32._stamina = math.huge

            p32._staminaChangedSignal:Fire(99)
        end
    end
end

local v33 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Giangplay/Script/main/Orion_Library_PE_V2.lua'))()
local v34 = v33:MakeWindow({
    Name = 'CW-DD',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'OrionTest',
})
local v35 = v34:MakeTab({
    Name = 'Hitbox',
})
local v36 = v34:MakeTab({
    Name = 'Parry',
})
local v37 = v34:MakeTab({
    Name = 'Dash',
})
local v38 = v34:MakeTab({
    Name = 'ESP',
})
local v39 = v34:MakeTab({
    Name = 'Misc',
})

v35:AddButton({
    Name = 'HitBox',
    Callback = function()
        _G.HeadSize = 25
        _G.Disabled = true
        _G.Disabled = not _G.Disabled

        game:GetService('RunService').RenderStepped:Connect(function()
            if not _G.Disabled then
                local v40 = next
                local v41, v42 = game:GetService('Players'):GetPlayers()

                while true do
                    local u43

                    v42, u43 = v40(v41, v42)

                    if v42 == nil then
                        break
                    end
                    if u43.Name ~= game:GetService('Players').LocalPlayer.Name then
                        pcall(function()
                            u43.Character.Head.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
                            u43.Character.Head.Transparency = 1
                            u43.Character.Head.BrickColor = BrickColor.new('Red')
                            u43.Character.Head.Material = 'Neon'
                            u43.Character.Head.CanCollide = false
                            u43.Character.Head.Massless = true
                        end)
                    end
                end
            end
        end)
    end,
})
v36:AddToggle({
    Name = 'Auto Parry',
    Default = false,
    Callback = function(p44)
        if p44 then
            local _LocalPlayer = game.Players.LocalPlayer
            local u46 = {}
            local u47 = {
                'Slash',
                'Swing',
                'Sword',
            }

            function getInfo(p48)
                local v49, v50 = pcall(function()
                    return game:GetService('MarketplaceService'):GetProductInfo(p48)
                end)

                return not v49 and {
                    Name = '',
                } or v50
            end
            function block()
                _LocalPlayer.Character.Humanoid:Move(Vector3.new(0, 0, 0))
                keypress(70)
                wait()
                keyrelease(70)
            end
            function playerAdded(p51)
                local function v60(p52)
                    local _Humanoid = p52:WaitForChild('Humanoid', 5)

                    if _Humanoid then
                        _Humanoid.AnimationPlayed:Connect(function(p54)
                            local v55 = u46[p54.Animation.AnimationId]

                            if not v55 then
                                v55 = getInfo(tonumber(p54.Animation.AnimationId:match('%d+')))
                                u46[p54.Animation.AnimationId] = v55
                            end
                            if _LocalPlayer.Character and (_LocalPlayer.Character:FindFirstChild('Head') and (p51.Character:FindFirstChild('Head') and (p51.Character.Head.Position - _LocalPlayer.Character.Head.Position).Magnitude < 15)) then
                                local v56, v57, v58 = pairs(u47)

                                while true do
                                    local v59

                                    v58, v59 = v56(v57, v58)

                                    if v58 == nil then
                                        break
                                    end
                                    if v55.Name:match(v59) then
                                        pcall(block)
                                    end
                                end
                            end
                        end)
                    end
                end

                if p51.Character then
                    v60(p51.Character)
                end

                p51.CharacterAdded:Connect(v60)
            end

            local v61, v62, v63 = pairs(game.Players:GetPlayers())
            local v64 = _LocalPlayer

            while true do
                local v65

                v63, v65 = v61(v62, v63)

                if v63 == nil then
                    break
                end
                if v65 ~= v64 then
                    playerAdded(v65)
                end
            end

            game.Players.PlayerAdded:Connect(playerAdded)
        end
    end,
})
v36:AddToggle({
    Name = 'Inf Parry',
    Default = false,
    Callback = function(p66)
        _G.InfParryEnabled = p66

        local v67, v68, v69 = pairs(getgc(true))

        while true do
            local v70

            v69, v70 = v67(v68, v69)

            if v69 == nil then
                break
            end
            if type(v70) == 'table' and (rawget(v70, 'PARRY_COOLDOWN_IN_SECONDS') and rawget(v70, 'PARRY_COOLDOWN_IN_SECONDS_AFTER_SUCCESSFUL_PARRY')) then
                if _G.InfParryEnabled then
                    v70.PARRY_COOLDOWN_IN_SECONDS = 0
                    v70.PARRY_COOLDOWN_IN_SECONDS_AFTER_SUCCESSFUL_PARRY = 0
                else
                    v70.PARRY_COOLDOWN_IN_SECONDS = 3
                    v70.PARRY_COOLDOWN_IN_SECONDS_AFTER_SUCCESSFUL_PARRY = 0.33
                end
            end
        end
    end,
})
v37:AddToggle({
    Name = 'Inf Dash',
    Default = false,
    Callback = function(p71)
        _G.InfDashEnabled = p71

        local v72, v73, v74 = pairs(getgc(true))

        while true do
            local v75

            v74, v75 = v72(v73, v74)

            if v74 == nil then
                break
            end
            if typeof(v75) == 'table' and rawget(v75, 'DASH_COOLDOWN') then
                if _G.InfDashEnabled then
                    v75.DASH_COOLDOWN = 0
                else
                    v75.DASH_COOLDOWN = 3
                end
            end
        end
    end,
})

local function u79(p76)
    if p76.Character and not p76.Character:FindFirstChild('ESP') then
        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Name = 'ESP'
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.Size = UDim2.new(0, 150, 0, 40)
        _BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)
        _BillboardGui.Adornee = p76.Character:FindFirstChild('HumanoidRootPart')

        local _TextLabel2 = Instance.new('TextLabel', _BillboardGui)

        _TextLabel2.Text = p76.Name
        _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 0, 255)
        _TextLabel2.TextStrokeTransparency = 0
        _TextLabel2.TextStrokeColor3 = Color3.fromRGB(0, 255, 255)
        _TextLabel2.Font = Enum.Font.Fantasy
        _TextLabel2.TextScaled = true
        _BillboardGui.Parent = p76.Character
    end
end

local u80 = false

v38:AddToggle({
    Name = 'ESP',
    Default = false,
    Callback = function(p81)
        u80 = p81

        if u80 then
            while u80 do
                local v82, v83, v84 = pairs(game.Players:GetPlayers())

                while true do
                    local v85

                    v84, v85 = v82(v83, v84)

                    if v84 == nil then
                        break
                    end

                    u79(v85)
                end

                wait(0.1)
            end
        else
            local v86, v87, v88 = pairs(game.Players:GetPlayers())

            while true do
                local v89

                v88, v89 = v86(v87, v88)

                if v88 == nil then
                    break
                end
                if v89.Character and v89.Character:FindFirstChild('ESP') then
                    v89.Character.ESP:Destroy()
                end
            end
        end
    end,
})
game.Players.PlayerAdded:Connect(function(p90)
    p90.CharacterAdded:Connect(function()
        if u80 then
            u79(p90)
        end
    end)
end)

local _Players2 = game:GetService('Players')

game:GetService('CollectionService')

local u92 = false
local u93 = false
local u94 = false

v39:AddToggle({
    Name = 'Noclip',
    Default = false,
    Save = true,
    Flag = 'Noclip',
    Callback = function(p95)
        u92 = p95

        task.spawn(function()
            while u92 do
                local v96, v97, v98 = pairs(_Players2.LocalPlayer.Character:GetDescendants())

                while true do
                    local v99

                    v98, v99 = v96(v97, v98)

                    if v98 == nil then
                        break
                    end
                    if v99:IsA('BasePart') then
                        v99.CanCollide = false
                    end
                end

                wait(0.1)
            end
        end)
    end,
})
v39:AddToggle({
    Name = 'No Spread',
    Default = false,
    Save = true,
    Flag = 'NoSpread',
    Callback = function(p100)
        u93 = p100
    end,
})
v39:AddToggle({
    Name = 'Wallbang',
    Default = false,
    Save = true,
    Flag = 'Wallbang',
    Callback = function(p101)
        u94 = p101

        if u94 then
            game.CollectionService:AddTag(game:GetService('Workspace').Map, 'RANGED_CASTER_IGNORE_LIST')
        else
            game.CollectionService:RemoveTag(game:GetService('Workspace').Map, 'RANGED_CASTER_IGNORE_LIST')
        end
    end,
})

local _LocalPlayer2 = game:GetService('Players').LocalPlayer
local _RunService = game:GetService('RunService')

getgenv().MovementSettings = {
    Enabled = false,
    Speed = 65,
}

local function v107()
    if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
        local _HumanoidRootPart = _LocalPlayer2.Character.HumanoidRootPart
        local _Humanoid2 = _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid')

        if _Humanoid2 then
            _RunService.Stepped:Connect(function()
                if getgenv().MovementSettings.Enabled then
                    local _MoveDirection = _Humanoid2.MoveDirection

                    _HumanoidRootPart.Velocity = Vector3.new(_MoveDirection.X * getgenv().MovementSettings.Speed, _HumanoidRootPart.Velocity.Y, _MoveDirection.Z * getgenv().MovementSettings.Speed)
                end
            end)
        end
    else
        return
    end
end

v39:AddToggle({
    Name = 'Speed (use alt becouse it\u{2019}s 70% can get u banned',
    Default = false,
    Callback = function(p108)
        getgenv().MovementSettings.Enabled = p108

        if p108 then
            print('Speed toggled on')
        else
            print('Speed toggled off')
        end
    end,
})
v107()
v33:Init()

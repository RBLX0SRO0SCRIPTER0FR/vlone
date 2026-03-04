
function randomstring()
    local v1 = {}

    for _ = 1, math.random(140, 180)do
        table.insert(v1, #v1 + 1, utf8.char(math.random(1111, 1112)))
    end

    return table.concat(v1)
end

getgenv().uiconnections = getgenv().uiconnections or {}

local function u6()
    local v2, v3, v4 = pairs(getgenv().uiconnections)

    while true do
        local v5

        v4, v5 = v2(v3, v4)

        if v4 == nil then
            break
        end
        if typeof(v5) == 'RBXScriptConnection' then
            warn('\nDUPLICATE FOUND!\nDisconnected! ' .. v4)
            v5:Disconnect()
        end
    end
end

(function()
    if getgenv().uiconnections then
        u6()
    else
        getgenv().uiconnections = {}
    end
end)()

getgenv().uiconnections = nil
getgenv().uiconnections = getgenv().uiconnections or {}

local function u10(p7, p8)
    local v9 = randomstring()

    warn('CONNECTION ADDED! ' .. p8 .. '\nUNIQUE CONNECTION ID: ' .. v9)

    if getgenv().uiconnections then
        getgenv().uiconnections[p8 .. v9 or #getgenv().uiconnections + 1] = p7

        return p7
    end
end

local v11 = game.Players.LocalPlayer:GetMouse()
local _LocalPlayer = game.Players.LocalPlayer
local _ = _LocalPlayer.Character.HumanoidRootPart
local _PlayerGui = _LocalPlayer.PlayerGui
local _Buttons = _PlayerGui.TabUi.Frame.Buttons
local _SetClass = game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('SetClass')
local _TopBar = _PlayerGui.AttackGui.TopBar

makefolder('PHIGHTING')

local u17 = nil
local v18, _ = pcall(function()
    u17 = readfile('PHIGHTING/NOTIF.lua')
end)

if not v18 then
    writefile('PHIGHTING/NOTIF.lua', game:HttpGet('https://raw.githubusercontent.com/IceMinisterq/Notification-Library/Main/Library.lua'))
end

local u19 = loadstring(readfile('PHIGHTING/NOTIF.lua'))()
local u20 = nil
local v21, _ = pcall(function()
    u20 = readfile('PHIGHTING/LIB.lua')
end)

if not v21 then
    writefile('PHIGHTING/LIB.lua', game:HttpGet('https://raw.githubusercontent.com/deividcomsono/Obsidian/refs/heads/main/Library.lua'))
end

local u22 = loadstring(readfile('PHIGHTING/LIB.lua'))()

function info(p23, p24, p25)
    u19:SendNotification(p23, p24, p25)
end
function GET(p26, p27, p28)
    local u29 = nil
    local v30, _ = pcall(function()
        u29 = readfile(p26 .. '/' .. p27 .. p28)
    end)

    if not v30 then
        info('Info', 'Downloading ' .. p27 .. p28, 5)

        local v31 = game:HttpGet('https://raw.githubusercontent.com/Reapvitalized/AllAssetsForRecent/refs/heads/main/' .. p27 .. p28)

        writefile(p26 .. '/' .. p27 .. p28, v31)
    end
end
function c(p32)
    return Instance.new(p32)
end

pcall(function()
    _Buttons['Mal-Ware']:Destroy()
end)
pcall(function()
    _TopBar.Another:Destroy()
end)

local u33 = _Buttons.Equip:Clone()

u33.Name = 'Mal-Ware'
u33.Parent = _Buttons
u33.Text = 'MAL-WARE'
u33.Position = UDim2.new(0, 0, 0.6, 0)
u33.TextTransparency = 1
u33.TextStrokeTransparency = 1

local v34 = u33

u33.WaitForChild(v34, 'UIStroke'):Destroy()

local _ImageLabel = c('ImageLabel')

_ImageLabel.Parent = u33
_ImageLabel.Image = 'rbxassetid://95208576329952'
_ImageLabel.Size = UDim2.new(0.25, 0, 2.5, 0)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Position = UDim2.new(0.37, 0, -0.7, 0)

_ImageLabel.MouseEnter:connect(function()
    _ImageLabel.ImageColor3 = Color3.new(0.7, 0.7, 0.7)
end)
_ImageLabel.MouseLeave:connect(function()
    _ImageLabel.ImageColor3 = Color3.new(1, 1, 1)
end)
_ImageLabel.Parent.MouseButton1Down:connect(function()
    u22:Toggle()
end)

local _ImageLabel2 = c('ImageLabel')

_ImageLabel2.Parent = u33
_ImageLabel2.Image = 'rbxassetid://6673021984'
_ImageLabel2.Size = UDim2.new(0.1, 0, 2, 0)
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.Position = UDim2.new(0.41, 0, -0.7, 0)
_ImageLabel2.ZIndex = -2
_ImageLabel2.ImageColor3 = Color3.new(0, 0.8, 1)

local _ImageLabel3 = c('ImageLabel')

_ImageLabel3.Parent = u33
_ImageLabel3.Image = 'rbxassetid://6673021984'
_ImageLabel3.Size = UDim2.new(0.4, 0, 3.4, 0)
_ImageLabel3.BackgroundTransparency = 1
_ImageLabel3.Position = UDim2.new(0.3, 0, -0.9, 0)
_ImageLabel3.ZIndex = -1
_ImageLabel3.ImageColor3 = Color3.new(0, 0.5, 1)

_ImageLabel.MouseEnter:connect(function()
    _ImageLabel3.ImageColor3 = Color3.new(0, 0.3, 0.5)
end)
_ImageLabel.MouseLeave:connect(function()
    _ImageLabel3.ImageColor3 = Color3.new(0, 0.5, 1)
end)

local _ImageLabel4 = c('ImageLabel')

_ImageLabel4.Parent = u33
_ImageLabel4.Image = 'rbxassetid://6673021984'
_ImageLabel4.Size = UDim2.new(0.4, 0, 6, 0)
_ImageLabel4.BackgroundTransparency = 1
_ImageLabel4.Position = UDim2.new(0.28, 0, -2.4, 0)
_ImageLabel4.ZIndex = -2
_ImageLabel4.ImageColor3 = Color3.new(0, 0.5, 1)

_ImageLabel.MouseEnter:connect(function()
    _ImageLabel4.ImageColor3 = Color3.new(0, 0.3, 0.5)
end)
_ImageLabel.MouseLeave:connect(function()
    _ImageLabel4.ImageColor3 = Color3.new(0, 0.5, 1)
end)
task.spawn(function()
    for _ = 1, 9999 do
        if u33.Parent ~= _Buttons then
            break
        end

        task.spawn(function()
            local _ImageLabel5 = c('ImageLabel')

            _ImageLabel5.Parent = u33
            _ImageLabel5.Image = 'rbxassetid://6673021984'
            _ImageLabel5.Size = UDim2.new(0.1, 0, 2, 0)
            _ImageLabel5.BackgroundTransparency = 1
            _ImageLabel5.Position = UDim2.new(0.44, 0, -0.4, 0)
            _ImageLabel5.ZIndex = -2
            _ImageLabel5.ImageTransparency = 1
            _ImageLabel5.ImageColor3 = Color3.new(0, 0.5, 1)

            _ImageLabel.MouseEnter:connect(function()
                _ImageLabel5.ImageColor3 = Color3.new(0, 0.3, 0.5)
            end)
            _ImageLabel.MouseLeave:connect(function()
                _ImageLabel5.ImageColor3 = Color3.new(0, 0.5, 1)
            end)

            local v40 = game:GetService('TweenService'):Create(_ImageLabel5, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = _ImageLabel5.Position + UDim2.new(0, math.random(-25, 25), 0, math.random(-25, 25)),
                ImageTransparency = 0.8,
            })

            v40:Play()
            v40.Completed:Wait()

            local v41 = game:GetService('TweenService'):Create(_ImageLabel5, TweenInfo.new(1), {
                Position = _ImageLabel5.Position + UDim2.new(0, math.random(-25, 25) * 2.7, 0, math.random(-25, 25) * 1.8),
                ImageTransparency = 1,
            })

            v41:Play()
            v41.Completed:Wait()

            local v42 = _ImageLabel5

            _ImageLabel5.Destroy(v42)
        end)
        task.wait(0.3)
    end
end)

local _ImageLabel6 = c('ImageLabel')

_ImageLabel6.Parent = u33
_ImageLabel6.Image = 'rbxassetid://127287046437787'
_ImageLabel6.Size = UDim2.new(0.13, 0, 2.6, 0)
_ImageLabel6.BackgroundTransparency = 1
_ImageLabel6.Position = UDim2.new(0.42, 0, -0.7, 0)
_ImageLabel6.ZIndex = -1

_ImageLabel.MouseEnter:connect(function()
    _ImageLabel6.ImageColor3 = Color3.new(0.7, 0.7, 0.7)
end)
_ImageLabel.MouseLeave:connect(function()
    _ImageLabel6.ImageColor3 = Color3.new(1, 1, 1)
end)

local u44 = _TopBar.Emotes:Clone()

u44.Parent = _TopBar
u44.Name = 'Another'
u44.TextLabel.Text = 'Z'
u44.Image = 'rbxassetid://127287046437787'

local u45 = nil

u44.MouseEnter:connect(function()
    u45 = true
    u44.ImageColor3 = Color3.new(0.7, 0.7, 0.7)
end)
u44.MouseLeave:connect(function()
    u45 = false
    u44.ImageColor3 = Color3.new(1, 1, 1)
end)

local u46 = _TopBar.Chat:Clone()

u46.Parent = u44
u46.Name = 'Another'
u46.Image = 'rbxassetid://86220375436813'

u46.MouseEnter:connect(function()
    u46.ImageColor3 = Color3.new(0.7, 0.7, 0.7)
end)
u46.MouseLeave:connect(function()
    u46.ImageColor3 = Color3.new(1, 1, 1)
end)

u46.Position = UDim2.new(0.5, 0, 0.5, 0)

local u47 = u22
local u48 = u45
local v49 = u46

for _ = 1, 3 do
    local _ImageLabel7 = c('ImageLabel')

    _ImageLabel7.Parent = v49
    _ImageLabel7.Image = 'rbxassetid://6673021984'
    _ImageLabel7.Size = UDim2.new(2.5, 0, 2, 0)
    _ImageLabel7.BackgroundTransparency = 1
    _ImageLabel7.Position = UDim2.new(-0.73, 0, -0.5, 0)
    _ImageLabel7.ZIndex = -2
    _ImageLabel7.ImageColor3 = Color3.new(0, 0.5, 1)

    _ImageLabel7.MouseEnter:connect(function()
        repeat
            wait()
        until u48 == true

        _ImageLabel7.ImageColor3 = Color3.new(0, 0.3, 0.5)
    end)
    _ImageLabel7.MouseLeave:connect(function()
        _ImageLabel7.ImageColor3 = Color3.new(0, 0.5, 1)
    end)
end

function chr()
    return game.Players.LocalPlayer.Character
end
function hr()
    return chr().HumanoidRootPart
end
function class()
    return _LocalPlayer:GetAttribute('LastClass')
end

local u51 = {
    INSTANT_RESPAWN = false,
    NO_COOLDOWN = false,
    WALKSPEED = false,
    INF_AMMO = false,
    HITBOX_EXTEND = false,
    EXTRA_DAMAGE = false,
    NO_COOLDOWN2 = false,
    INF_ULT = false,
    NO_DB = false,
}
local _Blatant = u47:CreateWindow({
    Title = 'Mal-Ware',
    Footer = 'v1.0.1 (UI UPDATE)',
    ToggleKeybind = Enum.KeyCode.RightControl,
    Center = false,
    AutoShow = false,
    Icon = 'rbxassetid://86220375436813',
}):AddTab('Main', 'rbxassetid://127287046437787'):AddLeftGroupbox('Blatant')

_Blatant:AddButton('Main', {
    Text = 'Kill',
    Func = function()
        u47:Unload()
    end,
})
_Blatant:AddSlider('Main', {
    Text = 'Walkspeed',
    Default = 0,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p53)
        u51.WALKSPEED = p53
    end,
})
_Blatant:AddToggle('Main', {
    Text = 'Extra Damage',
    Default = false,
    Callback = function(p54)
        u51.EXTRA_DAMAGE = p54
    end,
})
_Blatant:AddToggle('Main', {
    Text = 'Instant Respawn',
    Default = false,
    Callback = function(p55)
        u51.INSTANT_RESPAWN = p55
    end,
})
_Blatant:AddToggle('Main', {
    Text = 'Infinite Ultimate',
    Default = false,
    Callback = function(p56)
        u51.INF_ULT = p56
    end,
})
_Blatant:AddToggle('Main', {
    Text = 'No Debounce',
    Default = false,
    Callback = function(p57)
        u51.NO_DB = p57
    end,
})
_Blatant:AddToggle('Main', {
    Text = 'No Cooldown (Respawn Method)',
    Default = false,
    Callback = function(p58)
        u51.NO_COOLDOWN = p58
    end,
    DoubleClick = true,
})
_Blatant:AddToggle('Main', {
    Text = 'No Cooldown (Value Method)',
    Default = false,
    Callback = function(p59)
        u51.NO_COOLDOWN2 = p59
    end,
    DoubleClick = true,
})
u10(v11.KeyDown:Connect(function(p60)
    if p60 == 'z' then
        u47:Toggle()
    end
end), 'KEYBIND HANDLER')
task.spawn(function()
    workspace.Camera.UiMenu:Destroy()
    info('Info', 'SKIPPING INTRO.', 7)

    for _ = 1, 2 do
        pcall(function()
            game:GetService('Players').LocalPlayer.PlayerGui.MenuGui:Destroy()
        end)
    end

    game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('SetClass'):FireServer(unpack({
        'Scythe',
        'Original',
    }))
end)
u10(_LocalPlayer.Ult:GetPropertyChangedSignal('Value'):Connect(function(p61)
    if p61 ~= 500 and u51.INF_ULT == true then
        _LocalPlayer.Ult.Value = 500
    end
end), 'INF ULT')
task.spawn(function()
    _G.gay = true

    task.wait(0.2)

    _G.gay = false

    task.spawn(function()
        local v62 = require(_LocalPlayer.PlayerGui.AttackGui.Handler)

        while true do
            if u51.NO_COOLDOWN2 == true then
                if _G.gay == true then
                    return
                end
                if v62.rmbDuration ~= 0.1 or (v62.eDuration ~= 0.1 or v62.qDuration ~= 0.1) then
                    v62.rmbDuration = 0.1
                    v62.eDuration = 0.1
                    v62.qDuration = 0.1
                end
            end

            task.wait(0.01)
        end
    end)
end)
task.spawn(function()
    for _ = 1, 99999 do
        repeat
            wait()
        until u51.EXTRA_DAMAGE == true

        print('FIRE.')

        local _Players = game:GetService('Players')
        local _LocalPlayer2 = _Players.LocalPlayer

        if not _LocalPlayer2 then
            _Players:GetPropertyChangedSignal('LocalPlayer'):Wait()

            _LocalPlayer2 = _Players.LocalPlayer
        end

        local _SendAbility = _LocalPlayer2:WaitForChild('SendAbility')
        local u66 = getnamecallmethod or get_namecall_method

        if not u66 then
            return
        end

        local u67 = nil

        u67 = hookmetamethod(game, '__namecall', function(p68, ...)
            local u69 = {...}

            if checkcaller and checkcaller() then
                return u67(p68, table.unpack(u69))
            end

            pcall(function()
                if u66() == 'FireServer' and (typeof(p68) == 'Instance' and p68 == _SendAbility) then
                    task.delay(0.02, function()
                        local _, _ = pcall(function()
                            _SendAbility:FireServer(table.unpack(u69))
                        end)
                    end)
                end
            end)

            local v70, v71 = pcall(function()
                return table.pack(u67(p68, table.unpack(u69)))
            end)

            if v70 then
                return table.unpack(v71, 1, v71.n)
            end

            warn('Original namecall failed:', v71)

            return nil
        end)

        local function v72()
            pcall(function()
                hookmetamethod(game, '__namecall', u67)
            end)
        end

        if task and task.delay then
            task.delay(5, v72)
        else
            delay(5, v72)
        end

        task.wait(5.3)
    end
end)

function WALKSPEED_CHECK()
    task.spawn(function()
        repeat
            wait()
        until u51.WALKSPEED ~= false

        chr().Humanoid.WalkSpeed = u51.WALKSPEED

        u10(chr().Humanoid:GetPropertyChangedSignal('WalkSpeed'):Connect(function(_)
            chr().Humanoid.WalkSpeed = u51.WALKSPEED
        end), 'WALKSPEED MODIFIER')
    end)
end
function RESPAWN_CHECK()
    task.spawn(function()
        repeat
            wait()
        until u51.INSTANT_RESPAWN == true

        local v73 = class()

        while true do
            repeat
                wait()
            until chr():WaitForChild('Humanoid').Health == 0 or _LocalPlayer.Character.Parent ~= workspace and (class() ~= 'Sword' and u51.INSTANT_RESPAWN == true)

            local _CFrame = hr().CFrame

            _SetClass:FireServer(unpack({
                'Sword',
                'Niko',
            }))
            task.wait()
            _SetClass:FireServer(unpack({
                v73,
                'Original',
            }))
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('SpawnJump'):FireServer()

            hr().CFrame = _CFrame
        end
    end)
end

task.spawn(function()
    local function u77()
        local v75 = class()
        local _CFrame2 = hr().CFrame

        _SetClass:FireServer(unpack({
            'Sword',
            'Niko',
        }))
        task.wait()
        _SetClass:FireServer(unpack({
            v75,
            'Original',
        }))
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('SpawnJump'):FireServer()

        hr().CFrame = _CFrame2

        task.wait(0.3)
    end

    _G.gay = true
    u51 = {
        INSTANT_RESPAWN = false,
        NO_COOLDOWN = false,
        WALKSPEED = false,
        INF_AMMO = false,
        HITBOX_EXTEND = false,
        EXTRA_DAMAGE = false,
    }

    local u78 = require(_LocalPlayer.PlayerGui.AttackGui.Handler)

    task.wait(0.2)

    _G.gay = false

    task.spawn(function()
        while true do
            if u51.NO_COOLDOWN == true then
                if _G.gay == true then
                    return
                end
                if u78.rmbDuration ~= nil and u78.rmbDuration >= 0.1 then
                    u78.rmbDuration = 0.3

                    task.wait(0.3)
                    u77()
                end
                if u78.eDuration ~= nil and u78.eDuration >= 0.1 then
                    u78.eDuration = 0.3

                    task.wait(0.3)
                    u77()
                end
                if u78.qDuration ~= nil and u78.qDuration >= 0.1 then
                    u78.qDuration = 0.3

                    task.wait(0.3)
                    u77()
                end
            end

            task.wait(0.01)
        end
    end)
end)
pcall(function()
    local _AttackScript = _LocalPlayer.PlayerScripts:WaitForChild('AttackScript', 9999)
    local v80 = _AttackScript

    _AttackScript.GetAttributeChangedSignal(v80, 'CanAttack'):Connect(function()
        if _AttackScript:GetAttribute('CanAttack') == false and u51.NO_DB == true then
            _AttackScript:SetAttribute('CanAttack', true)
        end
    end)
end)
WALKSPEED_CHECK()
RESPAWN_CHECK()
u10(_LocalPlayer.CharacterAdded:Connect(function()
    repeat
        task.wait()
    until game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid')

    WALKSPEED_CHECK()
end), 'RESPAWN_CHECK')
u47:Notify({
    Title = 'MAL-WARE',
    Description = '+ LOADED SUCCESFULLY',
    Time = 5,
    SoundId = 6979579362,
})

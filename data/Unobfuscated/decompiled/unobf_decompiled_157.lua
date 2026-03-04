
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Ghub UI v11',
    Text = 'SUBSCRIBE TO MY CHANNEL',
})

local u1 = loadstring(game:HttpGet('https://pastebin.com/raw/vff1bQ9F'))()
local u2 = {
    SchemeColor = Color3.fromRGB(255, 0, 0),
    Background = Color3.fromRGB(0, 0, 0),
    Header = Color3.fromRGB(0, 0, 0),
    TextColor = Color3.fromRGB(255, 255, 255),
    ElementColor = Color3.fromRGB(20, 20, 20),
}
local _Ghubv11 = u1.CreateLib('Ghub v11', u2)
local _ScreenGui = Instance.new('ScreenGui')
local _TextButton = Instance.new('TextButton')

_ScreenGui.Name = 'ToggleGui_HE'
_ScreenGui.Parent = game.CoreGui
_TextButton.Name = 'Toggle'
_TextButton.Parent = _ScreenGui
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_TextButton.BackgroundTransparency = 0.1
_TextButton.Position = UDim2.new(0, 0, 0.454706937, 0)
_TextButton.Size = UDim2.new(0.0650164187, 0, 0.0888099447, 0)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'GHUB'
_TextButton.TextScaled = true
_TextButton.TextColor3 = Color3.fromRGB(40, 40, 40)
_TextButton.TextSize = 50
_TextButton.TextXAlignment = Enum.TextXAlignment.Left
_TextButton.Active = true
_TextButton.Draggable = true

_TextButton.MouseButton1Click:connect(function()
    u1:ToggleUI()
end)

local _UPDATE = _Ghubv11:NewTab('UPDATE')

_UPDATE:NewSection('UPDATE')
_UPDATE:NewSection('NEW PLAYER SETTINGS UPDATE')
_UPDATE:NewSection('ADDED+3 HUBS')
_UPDATE:NewSection('ADDED+11 SCRIPTS')
_UPDATE:NewSection('NEW TOGGLE UI MOVEABLE FIXED')
_UPDATE:NewSection('NEW ANIMATION CHANGER')
_UPDATE:NewSection('ADDED+1 ADMIN SCRIPT ')
_UPDATE:NewSection('ADDED+3 GAMES SCRIPT')
_UPDATE:NewSection('NEW TELEPORT PLAYER SETTINGS')
_UPDATE:NewSection('NEW UI SETTINGS COLORPICKER'):NewButton('ITS_FIRE YOUTUBE', 'SUBSCRIBE', function()
    setclipboard('https://youtube.com/@ItsFire_1')
end)
_UPDATE:NewSection('COLORPICKER: BY ITS_FIRE')

local _Player = _Ghubv11:NewTab('Player')

_Player:NewSection('Player')

local _SETWALKSPEED = _Player:NewSection('SET WALKSPEED')

_SETWALKSPEED:NewTextBox('Set WalkSpeed', 'WalkSpeed', function(p9)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p9
end)
_SETWALKSPEED:NewToggle('WalkSpeed Auto 500', ':)', function(p10)
    if p10 then
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 500

        starterGui:SetCore('SendNotification', {
            Title = 'Message',
            Text = 'WalkSpeed On',
        })
    else
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16

        starterGui:SetCore('SendNotification', {
            Title = 'Message',
            Text = 'WalkSpeed Off',
        })
    end
end)

local _SETJUMPPOWER = _Player:NewSection('SET JUMP POWER')

_SETJUMPPOWER:NewTextBox('Set JumpPower', 'JumpPower', function(p12)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = p12
end)
_SETJUMPPOWER:NewToggle('JumpPower Auto 500', ':)', function(p13)
    if p13 then
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = 500

        starterGui:SetCore('SendNotification', {
            Title = 'Message',
            Text = 'JumpPower On',
        })
    else
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = 50

        starterGui:SetCore('SendNotification', {
            Title = 'Message',
            Text = 'JumpPower Off',
        })
    end
end)

local _SETGRAVITY = _Player:NewSection('SET GRAVITY')

_SETGRAVITY:NewTextBox('Set Gravity', 'Gravity', function(p15)
    game:GetService('Workspace').Gravity = p15
end)
_SETGRAVITY:NewToggle('Gravity Auto 999', ':)', function(p16)
    if p16 then
        game:GetService('Workspace').Gravity = 999

        starterGui:SetCore('SendNotification', {
            Title = 'Message',
            Text = 'JumpPower On',
        })
    else
        game:GetService('Workspace').Gravity = 196.2

        starterGui:SetCore('SendNotification', {
            Title = 'Message',
            Text = 'JumpPower Off',
        })
    end
end)
_SETGRAVITY:NewToggle('Gravity Auto -999', ':)', function(p17)
    if p17 then
        game:GetService('Workspace').Gravity = -999

        starterGui:SetCore('SendNotification', {
            Title = 'Message',
            Text = 'JumpPower On',
        })
    else
        game:GetService('Workspace').Gravity = 196.2

        starterGui:SetCore('SendNotification', {
            Title = 'Message',
            Text = 'JumpPower Off',
        })
    end
end)

local _SETFOV = _Player:NewSection('SET FOV')

_SETFOV:NewTextBox('Set FOV', 'FOV', function(p19)
    game:GetService('Workspace').Camera.FieldOfView = p19
end)
_SETFOV:NewToggle('FOV Auto 300', ':)', function(p20)
    if p20 then
        game:GetService('Workspace').Camera.FieldOfView = 300

        starterGui:SetCore('SendNotification', {
            Title = 'Message',
            Text = 'JumpPower On',
        })
    else
        game:GetService('Workspace').Camera.FieldOfView = 70

        starterGui:SetCore('SendNotification', {
            Title = 'Message',
            Text = 'JumpPower Off',
        })
    end
end)

local _ResetWalkSpeedJumpowergravityFov = _Player:NewSection('Reset WalkSpeed/Jumpower/gravity/Fov')

_ResetWalkSpeedJumpowergravityFov:NewButton('Reset WalkSpeed', '', function()
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16

    starterGui:SetCore('SendNotification', {
        Title = 'Message',
        Text = 'Successfully Executed',
    })
end)
_ResetWalkSpeedJumpowergravityFov:NewButton('Reset JumpPower', '', function()
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = 50

    starterGui:SetCore('SendNotification', {
        Title = 'Message',
        Text = 'Successfully Executed',
    })
end)
_ResetWalkSpeedJumpowergravityFov:NewButton('Reset Gravity', '', function()
    game:GetService('Workspace').Gravity = 196.2

    starterGui:SetCore('SendNotification', {
        Title = 'Message',
        Text = 'Successfully Executed',
    })
end)
_ResetWalkSpeedJumpowergravityFov:NewButton('Reset FOV', '', function()
    game:GetService('Workspace').Camera.FieldOfView = 70

    starterGui:SetCore('SendNotification', {
        Title = 'Message',
        Text = 'Successfully Executed',
    })
end)
_ResetWalkSpeedJumpowergravityFov:NewButton('RESET ALL', '', function()
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = 50
    game:GetService('Workspace').Gravity = 196.2
    game:GetService('Workspace').Camera.FieldOfView = 70
end)

local _TPTOPLAYER = _Player:NewSection('TP TO PLAYER')

_TPTOPLAYER:NewTextBox('TP TO PLAYER TEXT', 'Go to a player.', function(p23)
    local _Character = game.Players.LocalPlayer.Character
    local v25 = game.Workspace:FindFirstChild(p23)

    _Character.HumanoidRootPart.CFrame = v25.HumanoidRootPart.CFrame * CFrame.new(0, 2, 0)
end)

players = {}

local v26, v27, v28 = pairs(game:GetService('Players'):GetChildren())
local v29 = {
    'SchemeColor',
    'Background',
    'Header',
    'TextColor',
    'ElementColor',
}

while true do
    local v30

    v28, v30 = v26(v27, v28)

    if v28 == nil then
        break
    end

    table.insert(players, v30.Name)
end

_TPTOPLAYER:NewDropdown('Select Player', ' ', players, function(p31)
    Select = p31
end)
_TPTOPLAYER:NewButton('Refresh', ' ', function()
    table.clear(players)

    local v32, v33, v34 = pairs(game:GetService('Players'):GetChildren())

    while true do
        local v35

        v34, v35 = v32(v33, v34)

        if v34 == nil then
            break
        end

        table.insert(players, v35.Name)
    end
end)
_TPTOPLAYER:NewButton('Teleport', ' ', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players[Select].Character.HumanoidRootPart.CFrame
end)

local _MoreSettings = _Player:NewSection('More Settings')

_MoreSettings:NewButton('Fly gui v3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt'))()
end)
_MoreSettings:NewButton('Keyboard script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt', true))()
end)
_Player:NewSection('Anti AFK'):NewButton('AntiAFK', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Proxylol/OtherScripts/main/AntiAfk.lua', true))()
end)

local _ANIMATIONEMOTES = _Player:NewSection('ANIMATION/EMOTES')

_ANIMATIONEMOTES:NewButton('Astronaut', 'Animation', function()
    local _Animate = game.Players.LocalPlayer.Character.Animate

    _Animate.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=891621366'
    _Animate.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=891633237'
    _Animate.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=891667138'
    _Animate.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=891636393'
    _Animate.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=891627522'
    _Animate.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=891609353'
    _Animate.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=891617961'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Bubbly', 'Animation', function()
    local _Animate2 = game.Players.LocalPlayer.Character.Animate

    _Animate2.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=910004836'
    _Animate2.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=910009958'
    _Animate2.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=910034870'
    _Animate2.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=910025107'
    _Animate2.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=910016857'
    _Animate2.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=910001910'
    _Animate2.swimidle.SwimIdle.AnimationId = 'http://www.roblox.com/asset/?id=910030921'
    _Animate2.swim.Swim.AnimationId = 'http://www.roblox.com/asset/?id=910028158'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Cartoony', 'Animation', function()
    local _Animate3 = game.Players.LocalPlayer.Character.Animate

    _Animate3.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=742637544'
    _Animate3.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=742638445'
    _Animate3.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=742640026'
    _Animate3.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=742638842'
    _Animate3.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=742637942'
    _Animate3.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=742636889'
    _Animate3.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=742637151'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Elder', 'Animation', function()
    local _Animate4 = game.Players.LocalPlayer.Character.Animate

    _Animate4.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=845397899'
    _Animate4.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=845400520'
    _Animate4.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=845403856'
    _Animate4.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=845386501'
    _Animate4.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=845398858'
    _Animate4.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=845392038'
    _Animate4.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=845396048'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Knight', 'Animation', function()
    local _Animate5 = game.Players.LocalPlayer.Character.Animate

    _Animate5.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=657595757'
    _Animate5.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=657568135'
    _Animate5.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=657552124'
    _Animate5.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=657564596'
    _Animate5.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=658409194'
    _Animate5.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=658360781'
    _Animate5.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=657600338'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Levitation', 'Animation', function()
    local _Animate6 = game.Players.LocalPlayer.Character.Animate

    _Animate6.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=616006778'
    _Animate6.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=616008087'
    _Animate6.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=616013216'
    _Animate6.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=616010382'
    _Animate6.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=616008936'
    _Animate6.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=616003713'
    _Animate6.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=616005863'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Mage', 'Animation', function()
    local _Animate7 = game.Players.LocalPlayer.Character.Animate

    _Animate7.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=707742142'
    _Animate7.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=707855907'
    _Animate7.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=707897309'
    _Animate7.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=707861613'
    _Animate7.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=707853694'
    _Animate7.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=707826056'
    _Animate7.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=707829716'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Ninja', 'Animation', function()
    local _Animate8 = game.Players.LocalPlayer.Character.Animate

    _Animate8.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=656117400'
    _Animate8.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=656118341'
    _Animate8.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=656121766'
    _Animate8.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=656118852'
    _Animate8.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=656117878'
    _Animate8.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=656114359'
    _Animate8.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=656115606'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Pirate', 'Animation', function()
    local _Animate9 = game.Players.LocalPlayer.Character.Animate

    _Animate9.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=750781874'
    _Animate9.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=750782770'
    _Animate9.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=750785693'
    _Animate9.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=750783738'
    _Animate9.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=750782230'
    _Animate9.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=750779899'
    _Animate9.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=750780242'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Robot', 'Animation', function()
    local _Animate10 = game.Players.LocalPlayer.Character.Animate

    _Animate10.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=616088211'
    _Animate10.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=616089559'
    _Animate10.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=616095330'
    _Animate10.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=616091570'
    _Animate10.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=616090535'
    _Animate10.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=616086039'
    _Animate10.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=616087089'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Stylish', 'Animation', function()
    local _Animate11 = game.Players.LocalPlayer.Character.Animate

    _Animate11.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=616136790'
    _Animate11.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=616138447'
    _Animate11.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=616146177'
    _Animate11.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=616140816'
    _Animate11.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=616139451'
    _Animate11.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=616133594'
    _Animate11.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=616134815'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Superhero', 'Animation', function()
    local _Animate12 = game.Players.LocalPlayer.Character.Animate

    _Animate12.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=616111295'
    _Animate12.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=616113536'
    _Animate12.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=616122287'
    _Animate12.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=616117076'
    _Animate12.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=616115533'
    _Animate12.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=616104706'
    _Animate12.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=616108001'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Toy', 'Animation', function()
    local _Animate13 = game.Players.LocalPlayer.Character.Animate

    _Animate13.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=782841498'
    _Animate13.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=782845736'
    _Animate13.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=782843345'
    _Animate13.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=782842708'
    _Animate13.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=782847020'
    _Animate13.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=782843869'
    _Animate13.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=782846423'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Vampire', 'Animation', function()
    local _Animate14 = game.Players.LocalPlayer.Character.Animate

    _Animate14.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=1083445855'
    _Animate14.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=1083450166'
    _Animate14.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083473930'
    _Animate14.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083462077'
    _Animate14.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083455352'
    _Animate14.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083439238'
    _Animate14.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083443587'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Werewolf', 'Animation', function()
    local _Animate15 = game.Players.LocalPlayer.Character.Animate

    _Animate15.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=1083195517'
    _Animate15.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=1083214717'
    _Animate15.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083178339'
    _Animate15.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083216690'
    _Animate15.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083218792'
    _Animate15.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083182000'
    _Animate15.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083189019'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_ANIMATIONEMOTES:NewButton('Zombie', 'Animation', function()
    local _Animate16 = game.Players.LocalPlayer.Character.Animate

    _Animate16.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=616158929'
    _Animate16.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=616160636'
    _Animate16.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=616168032'
    _Animate16.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=616163682'
    _Animate16.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=616161997'
    _Animate16.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=616156119'
    _Animate16.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=616157476'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)

local _SPECIALANIMATION = _Player:NewSection('SPECIAL ANIMATION')

_SPECIALANIMATION:NewButton('Patrol', 'Animation', function()
    local _Animate17 = game.Players.LocalPlayer.Character.Animate

    _Animate17.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=1149612882'
    _Animate17.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=1150842221'
    _Animate17.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=1151231493'
    _Animate17.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=1150967949'
    _Animate17.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=1148811837'
    _Animate17.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=1148811837'
    _Animate17.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=1148863382'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_SPECIALANIMATION:NewButton('Confident', 'Animation', function()
    local _Animate18 = game.Players.LocalPlayer.Character.Animate

    _Animate18.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=1069977950'
    _Animate18.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=1069987858'
    _Animate18.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=1070017263'
    _Animate18.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=1070001516'
    _Animate18.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=1069984524'
    _Animate18.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=1069946257'
    _Animate18.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=1069973677'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_SPECIALANIMATION:NewButton('Popstar', 'Animation', function()
    local _Animate19 = game.Players.LocalPlayer.Character.Animate

    _Animate19.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=1212900985'
    _Animate19.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=1150842221'
    _Animate19.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=1212980338'
    _Animate19.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=1212980348'
    _Animate19.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=1212954642'
    _Animate19.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=1213044953'
    _Animate19.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=1212900995'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_SPECIALANIMATION:NewButton('Cowboy', 'Animation', function()
    local _Animate20 = game.Players.LocalPlayer.Character.Animate

    _Animate20.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=1014390418'
    _Animate20.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=1014398616'
    _Animate20.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=1014421541'
    _Animate20.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=1014401683'
    _Animate20.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=1014394726'
    _Animate20.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=1014380606'
    _Animate20.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=1014384571'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_SPECIALANIMATION:NewButton('Ghost', 'Animation', function()
    local _Animate21 = game.Players.LocalPlayer.Character.Animate

    _Animate21.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=616006778'
    _Animate21.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=616008087'
    _Animate21.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=616013216'
    _Animate21.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=616013216'
    _Animate21.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=616008936'
    _Animate21.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=616005863'
    _Animate21.swimidle.SwimIdle.AnimationId = 'http://www.roblox.com/asset/?id=616012453'
    _Animate21.swim.Swim.AnimationId = 'http://www.roblox.com/asset/?id=616011509'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_SPECIALANIMATION:NewButton('Princess', 'Animation', function()
    local _Animate22 = game.Players.LocalPlayer.Character.Animate

    _Animate22.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=941003647'
    _Animate22.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=941013098'
    _Animate22.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=941028902'
    _Animate22.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=941015281'
    _Animate22.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=941008832'
    _Animate22.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=940996062'
    _Animate22.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=941000007'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_SPECIALANIMATION:NewButton('Sneaky', 'Animation', function()
    local _Animate23 = game.Players.LocalPlayer.Character.Animate

    _Animate23.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=1132473842'
    _Animate23.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=1132477671'
    _Animate23.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=1132510133'
    _Animate23.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=1132494274'
    _Animate23.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=1132489853'
    _Animate23.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=1132461372'
    _Animate23.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=1132469004'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_SPECIALANIMATION:NewButton('Normal Animation Anthro (Default)', 'Animation', function()
    local _Animate24 = game.Players.LocalPlayer.Character.Animate

    _Animate24.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=2510196951'
    _Animate24.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=2510197257'
    _Animate24.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=2510202577'
    _Animate24.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=2510198475'
    _Animate24.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=2510197830'
    _Animate24.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=2510192778'
    _Animate24.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=2510195892'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_SPECIALANIMATION:NewButton('No animation', 'Animation', function()
    local _Animate25 = game.Players.LocalPlayer.Character.Animate

    _Animate25.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=0'
    _Animate25.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=0'
    _Animate25.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=0'
    _Animate25.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=0'
    _Animate25.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=0'
    _Animate25.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=0'
    _Animate25.swimidle.SwimIdle.AnimationId = 'http://www.roblox.com/asset/?id=0'
    _Animate25.swim.Swim.AnimationId = 'http://www.roblox.com/asset/?id=0'
    game.Players.LocalPlayer.Character.Humanoid.Jump = true
end)
_Player:NewSection('EMOTES'):NewButton('FE free emotes', 'executor', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/eCpipCTH'))()
end)

local _FREEKORBLOXHEADLESS = _Player:NewSection('FREE KORBLOX/HEADLESS')

_FREEKORBLOXHEADLESS:NewButton('Free korblox/headless', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/H5yx10Jq'))()
end)
_FREEKORBLOXHEADLESS:NewButton('Free korblox/headless gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/scripthubekitten/fakelimitedsv2/main/fakelimitedsv2', true))()
end)

local _FPSboostercounter = _Player:NewSection('FPS booster/counter')

_FPSboostercounter:NewButton('FPS booster', 'executor', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/Nv1waujd'))()
end)
_FPSboostercounter:NewButton('FPS Counter', 'Show FPS', function()
    repeat
        wait()
    until game:IsLoaded()

    wait(2)

    local _ScreenGui2 = Instance.new('ScreenGui')
    local _TextLabel = Instance.new('TextLabel')
    local _TextLabel2 = Instance.new('TextLabel')

    _ScreenGui2.Parent = game.CoreGui
    _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _TextLabel.Name = 'Fps'
    _TextLabel.Parent = _ScreenGui2
    _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Position = UDim2.new(0.786138654, 0, 0, 0)
    _TextLabel.Size = UDim2.new(0, 125, 0, 25)
    _TextLabel.Font = Enum.Font.SourceSans
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextScaled = true
    _TextLabel.TextSize = 14
    _TextLabel.TextWrapped = true
    _TextLabel2.Name = 'Ping'
    _TextLabel2.Parent = _ScreenGui2
    _TextLabel2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel2.Position = UDim2.new(0.700000048, 0, 0, 0)
    _TextLabel2.Size = UDim2.new(0, 125, 0, 25)
    _TextLabel2.Font = Enum.Font.SourceSans
    _TextLabel2.TextColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel2.TextScaled = true
    _TextLabel2.TextSize = 14
    _TextLabel2.TextWrapped = true

    local _LocalScript = Instance.new('LocalScript', _TextLabel)

    game:GetService('RunService').RenderStepped:Connect(function(p70)
        _LocalScript.Parent.Text = 'FPS: ' .. math.round(1 / p70)
    end)

    local _LocalScript2 = Instance.new('LocalScript', _TextLabel2)

    game:GetService('RunService').RenderStepped:Connect(function(p72)
        _LocalScript2.Parent.Text = 'Ping: ' .. game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValueString(math.round(2 / p72))
    end)
end)

local _Script = _Ghubv11:NewTab('Script'):NewSection('Script')

_Script:NewButton('FE bring gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/9QTXaxsB', true))()
end)
_Script:NewButton('inf jump gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/u9EuU3FE', true))()
end)
_Script:NewButton('noclip gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/B5xRxTnk', true))()
end)
_Script:NewButton('FE deadnote gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastefy.app/GoKxYBkU/raw', true))()
end)
_Script:NewButton('Vereus Script', 'Need keyboard', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/wC64LrAJ'))()
end)
_Script:NewButton('teleport gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Infinity2346/Tect-Menu/main/Teleport%20Gui.lua'))()
end)
_Script:NewButton('Reverse script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe./main/L'))()
end)
_Script:NewButton('super fling gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe./main/Fling%20GUI'))()
end)
_Script:NewButton('Goku ssj script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/FwKgrMVR'))()
end)
_Script:NewButton('hyperlaser gun', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/9imumVD3'))()
end)
_Script:NewButton('FE invisible gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/Invisible%20Gui'))()
end)
_Script:NewButton('UFO kiddnap gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/7scRrYKM'))()
end)
_Script:NewButton('Antifling script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/GxdesRQx', true))()
end)
_Script:NewButton('Ban Hammer', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/WnN9iwdG', true))()
end)
_Script:NewButton('Btools', 'ButtonInfo', function()
    loadstring(game:GetObjects('rbxassetid://6695644299')[1].Source)()
end)
_Script:NewButton('God mode toggle ', 'For lasers', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/zephyr10101/ignore-touchinterests/main/main', true))()
end)
_Script:NewButton('FE orbit victim gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe./main/Orbit%20GUI'))()
end)
_Script:NewButton('Giant universal huge', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/HDmrKZfm', true))()
end)
_Script:NewButton('Front/backflip Script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/yjxXnxbS'))()
end)
_Script:NewButton('FE Chat Hax script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/YH3TDza1'))()
end)
_Script:NewButton('FE zombie animation fling script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastefy.app/w7KnPY70/raw', true))()
end)
_Script:NewButton('FE trolling gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastefy.app/ic5m4aJG/raw', true))()
end)
_Script:NewButton('Anti fall script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/zephyr10101/AntiFall/main/Script'))()
end)
_Script:NewButton('FE releastic cam script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/kuK0XYAg', true))()
end)
_Script:NewButton('FE cctv camera script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/CCTV%20Camera'))()
end)
_Script:NewButton('FE chat baypasser', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/ChatBypasser-AZY/main/Chat%20Bypass%20-%20ChatSplitter(Source).lua'))()
end)
_Script:NewButton('FE Spider man gui script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/2X0hKUgq', true))()
end)

local _AdminScript = _Ghubv11:NewTab('Admin Script'):NewSection('Admin Script')

_AdminScript:NewButton('Nameless Admin', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source'))()
end)
_AdminScript:NewButton('Infinite yield', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source', true))()
end)
_AdminScript:NewButton('Reviz Admin', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/Caniwq2N', true))()
end)
_AdminScript:NewButton('Admin tools', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastefy.app/VYIAk3o1/raw', true))()
end)
_AdminScript:NewButton('Leg Admin', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/leg1337/legadmv2/main/legadminv2.lua'))()
end)

local _HUBS = _Ghubv11:NewTab('HUBS'):NewSection('HUBS')

_HUBS:NewButton('Chiezzy HUB', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/zAuR0JUT'))()
end)
_HUBS:NewButton('Ghost HUB', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/GhostHub'))()
end)
_HUBS:NewButton('ExtremeX HUB v2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/gclich/Evv2/main/Protected_3951169998210840.lua.txt'))()
end)
_HUBS:NewButton('Shakars HUB', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/shakar60/USH.P/main/rotected', true))()
end)
_HUBS:NewButton('British HUB', 'ButtonInfo', function()
    loadstring(game:HttpGetAsync('https://github.com/AnAvaragelilmemer/scripts/blob/main/BritishHubV14?raw=true'))()
end)
_HUBS:NewButton('BidoSkins HUB v1.8', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/BidoSkinsYT/BidoSkinsYT/main/Bido%20Skins%20V1.8'))()
end)
_HUBS:NewButton('OrangeX HUB v5', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/ImJosh66/Ab2rW/main/ORANGEX%20V5%20RELEASED%20ORANGEX%20ON%20TOP%20.txt'))()
end)
_HUBS:NewButton('GigaChad HUB v5.5', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/OWJBWKQLAISH/GigaChad-Hub/main/Protected_3038811338432694.lua.txt'))()
end)
_HUBS:NewButton('C00lgui revival HUB v2.0', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/theawesomari0/c00lgui/main/c00lgui', true))()
end)
_HUBS:NewButton('MOON UI v13', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/IlikeyocutgHAH/MoonUI-v13-102-SCRIPTS/main/MoonUI%20v13!'))()
end)
_HUBS:NewButton('GameHub v4', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GamerScripter/Game-Hub/main/loader'))()
end)
_HUBS:NewButton('Astrolynx HUB v0.4', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://freenote.biz/raw/vBfN3NeVYN', true))()
end)
_HUBS:NewButton('Game HUB v3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GamerScripter/Game-Hub/main/loader'))()
end)
_HUBS:NewButton('OrangeX Hub v3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/ImJosh66/OrangeX-Hub-V3-Rel/main/OrangeX%20V3%20Milvan.txt'))()
end)
_HUBS:NewButton('Plenum HUB', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GamerScripter/Plenum-Hub/main/loader'))()
end)
_HUBS:NewButton('C00lgui Reborn rc7', 'ButtonInfo', function()
    loadstring(game:GetObjects('rbxassetid://8127297852')[1].Source)()
end)

local _Games = _Ghubv11:NewTab('Games')

_Games:NewSection('Games')

local _BloxFruitScript = _Games:NewSection('Blox Fruit Script')

_BloxFruitScript:NewButton('Blox Fruit Script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Augustzyzx/UraniumMobile/main/UraniumKak.lua'))()
end)
_BloxFruitScript:NewButton('Blox Fruit Script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/REWzaKunGz1/premium/main/PadoHub'))()
end)
_BloxFruitScript:NewButton('Blox Fruit Script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/PNguyen0199/Script/main/Fai-Fao.lua'))()
end)

local _PrisonlifeScript = _Games:NewSection('Prison life Script')

_PrisonlifeScript:NewButton('Prison life Script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Denverrz/scripts/master/PRISONWARE_v1.3.txt'))()
end)
_PrisonlifeScript:NewButton('Prison life Script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/H17S32/Tiger_Admin/main/Script'))()
end)
_PrisonlifeScript:NewButton('Prison life Script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GwnStefano/NexusHub/main/Main', true))()
end)

local _PetSimXScript = _Games:NewSection('PetSimX Script')

_PetSimXScript:NewButton('PetSimX Script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Jopsc/MainOp_script/main/Pet_scriptPetboi'))()
end)
_PetSimXScript:NewButton('PetSimX Script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/fc715fb43902af268c335a5c7269be5e.lua'))()
end)
_PetSimXScript:NewButton('PetSimX Script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Jopsc/PSX_SPBIT-/main/Script'))()
end)

local _BrookhavenScript = _Games:NewSection('Brookhaven Script')

_BrookhavenScript:NewButton('Brookhaven Script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/IceMael7/NewIceHub/main/Brookhaven'))()
end)
_BrookhavenScript:NewButton('Brookhaven Script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/ChillSoftworks/Houseg/main/Housegui'))()
end)
_BrookhavenScript:NewButton('Brookhaven Script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://gist.githubusercontent.com/TurkOyuncu99/60832e7d04766a6381194d7502fbb1e8/raw/fbecd900a62e1fa054998f02084475b6c4ed8f18/woah', true))()
end)

local _TowerofHellScript = _Games:NewSection('Tower of Hell Script')

_TowerofHellScript:NewButton('Tower of Hell Script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://gist.githubusercontent.com/BloxiYT/85f97364b6367baac677e109488c9905/raw/c2972a2b892c4193509ddb2fe1ba3061435e1a8a/gistfile1.txt'))()
end)
_TowerofHellScript:NewButton('Tower of Hell Script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/2dgeneralspam1/scripts-and-stuff/master/scripts/garfield%20hub', true))()
end)
_TowerofHellScript:NewButton('Tower of Hell Script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/TrixAde/Proxima-Hub/main/Main.lua'))()
end)

local _Naturaldisasterscript = _Games:NewSection('Natural disaster script')

_Naturaldisasterscript:NewButton('Natural Disaster Survival Script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/2dgeneralspam1/scripts-and-stuff/master/scripts/LoadstringUjHI6RQpz2o8', true))()
end)
_Naturaldisasterscript:NewButton('Natural Disaster Survival Script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/9NLK7/93qjoadnlaknwldk/main/main'))()
end)
_Naturaldisasterscript:NewButton('Natural Disaster Survival Script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/SmartModBoy/VortexAblity/main/SV'))()
end)

local _Arsenalscript = _Games:NewSection('Arsenal script')

_Arsenalscript:NewButton('Arsenal script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/YellowGreg/Loadstring/main/arsenal4.lua'))()
end)
_Arsenalscript:NewButton('Arsenal script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/HonestlyDex/DexHub/main/V3.lua'))()
end)
_Arsenalscript:NewButton('Arsenal script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/CriShoux/OwlHub/master/OwlHub.txt'))()
end)

local _MurderMystery2script = _Games:NewSection('Murder Mystery 2 script')

_MurderMystery2script:NewButton('MM2 Script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraIsMe/ToraIsMe/main/0mm'))()
end)
_MurderMystery2script:NewButton('MM2 Script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Doggo-cryto/EclipseMM2/master/Script', true))()
end)
_MurderMystery2script:NewButton('MM2 Script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/KidichiHB/Kidachi/main/Scripts/MM2_V2'))()
end)

local _Bedwarsscript = _Games:NewSection('Bedwars script')

_Bedwarsscript:NewButton('Bed Wars Script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/OWJBWKQLAISH/Inferno-X/main/inferno%20X%20V2'))()
end)
_Bedwarsscript:NewButton('Bed Wars Script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/SuperGamingBros4/Roblox-HAX/main/Updated_Totally_Original_Script_Hub.Lua'))()
end)
_Bedwarsscript:NewButton('Bed Wars Script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/7GrandDadPGN/VapeV4ForRoblox/main/NewMainScript.lua', true))()
end)

local _Survivethekillerscript = _Games:NewSection('Survive the killer script')

_Survivethekillerscript:NewButton('Survive the killer Script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/FOXTROXHACKS/ElToro/main/Hub.lua'))()
end)
_Survivethekillerscript:NewButton('Survive the killer Script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Milan08Studio/ChairWare/main/main.lua'))()
end)
_Survivethekillerscript:NewButton('Survive the killer Script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/NickelHUBB/SonicTuru/main/SonicHub'))()
end)

local _Piggyscript = _Games:NewSection('Piggy script')

_Piggyscript:NewButton('Piggy Script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/lolpoppyus/Roblox-Lua/master/Piggy', true))()
end)
_Piggyscript:NewButton('Piggy Script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Vynixius/main/Piggy/Piggy'))()
end)
_Piggyscript:NewButton('Piggy Script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/PMuAYhks', true))()
end)

local _BladeBallscript = _Games:NewSection('BladeBall script')

_BladeBallscript:NewButton('BladeBall Script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://shz.al/~LUYHUB'))()
end)
_BladeBallscript:NewButton('BladeBall Script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://paste.gg/p/anonymous/42c468c6f0d94d6a86fc90caf7f0e897/files/9d3a059ff4064dc0b9efe621c774d175/raw'))()
end)
_BladeBallscript:NewButton('BladeBall Script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/OfficialHi/AstroHub/main/Loader/Main.lua'))()
end)

local _Dahoodscript = _Games:NewSection('Da hood script')

_Dahoodscript:NewButton('Da hood script 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/lerkermer/lua-projects/master/SwagModeV002'))()
end)
_Dahoodscript:NewButton('Da hood script 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/SpaceYes/Lua/Main/DaHood.Lua'))()
end)
_Dahoodscript:NewButton('Da hood script 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/lerkermer/lua-projects/master/SwagModeV002'))()
end)

local _Buildaboatscript = _Games:NewSection('Build a boat script')

_Buildaboatscript:NewButton('Build a boat treasure 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/1201for/littlegui/main/Build-A-Boat'))()
end)
_Buildaboatscript:NewButton('Build a boat treasure 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/max2007killer/auto-build-not-limit/main/autobuild.txt'))()
end)
_Buildaboatscript:NewButton('Build a boat treasure 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/XRoLLu/UWU/main/BUILD%20A%20BOAT%20FOR%20TREASURE.lua'))()
end)

local _UIsettings = _Ghubv11:NewTab('UI settings')

_UIsettings:NewSection('UI settings')

local _ColorPickersUIColorChanger = _UIsettings:NewSection('ColorPickers UI Color Changer')
local v93, v94, v95 = ipairs(v29)

while true do
    local u96

    v95, u96 = v93(v94, v95)

    if v95 == nil then
        break
    end

    _ColorPickersUIColorChanger:NewColorPicker(u96, 'Change your ' .. u96, u2[u96], function(p97)
        u2[u96] = p97
    end)
end

local _Executors = _Ghubv11:NewTab('Executors')

_Executors:NewSection('Executors')
_Executors:NewSection('Normal Script Executor'):NewTextBox('Script Executor', 'Execute Scripts', function(p99)
    loadstring(p99)()
end)
_Executors:NewSection('Require executor')
_Executors:NewSection('Only works on backdoor serverside games'):NewButton('Require Executor', 'executor', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/iK4oS/backdoor.exe/master/source.lua', true))()
end)

local _SHOWCASER = _Ghubv11:NewTab('SHOWCASER')
local _SHOWCASER2 = _SHOWCASER:NewSection('SHOWCASER')

_SHOWCASER2:NewButton('Abrahamvideogames YOUTUBE', 'VISIT', function()
    setclipboard('https://youtube.com/@AbrSvL')
end)
_SHOWCASER2:NewButton('JNHH Gaming YOUTUBE', 'VISIT', function()
    setclipboard('https://youtube.com/@JNHHGaming')
end)

local _ScriptCreatorShowcaser = _SHOWCASER:NewSection('Script Creator Showcaser')

_ScriptCreatorShowcaser:NewButton('GamerScripter YOUTUBE', 'VISIT', function()
    setclipboard('https://youtube.com/@GamerScripter')
end)
_ScriptCreatorShowcaser:NewButton('Bidoskinsyt YOUTUBE', 'VISIT', function()
    setclipboard('https://youtube.com/@bidoskins6908')
end)

local _Credits = _Ghubv11:NewTab('Credits')

_Credits:NewSection('Subscribe to my channel (Click to copy)'):NewButton('GHACKS SCRIPT YOUTUBE', 'SUBSCRIBE', function()
    setclipboard('https://www.youtube.com/@Ghacks_script')
end)
_Credits:NewSection('join my Discord (Click to copy)'):NewButton('GHACKS SCRIPT DISCORD', 'JOIN', function()
    setclipboard('https://discord.com/invite/ESEVvTDw')
end)

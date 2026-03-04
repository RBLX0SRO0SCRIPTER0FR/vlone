
local v1 = {
    SchemeColor = Color3.fromRGB(255, 255, 0),
    Background = Color3.fromRGB(0, 0, 0),
    Header = Color3.fromRGB(0, 0, 0),
    TextColor = Color3.fromRGB(255, 0, 0),
    ElementColor = Color3.fromRGB(20, 20, 20),
}
local u2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua'))()
local _MalayhubV2 = u2.CreateLib('Malay hub V2', v1)
local _PlaceId = game.PlaceId
local _Name = game:GetService('MarketplaceService'):GetProductInfo(_PlaceId).Name
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _Name2 = _LocalPlayer.Name
local _UserId = _LocalPlayer.UserId
local _ = _LocalPlayer.Character
local _AccountAge = _LocalPlayer.AccountAge
local _ = #_Players:GetPlayers()
local _Home = _MalayhubV2:NewTab('Home')

_Home:NewSection('Welcome: ' .. _Name2 .. ' To: Malay hub')
_Home:NewSection('Game Name: ' .. _Name)
_Home:NewSection('Game Id: ' .. _PlaceId)
_Home:NewSection('Name: ' .. _Name2)
_Home:NewSection('Display Name: ' .. _LocalPlayer.DisplayName)
_Home:NewSection('Player Id: ' .. _UserId)
_Home:NewSection('Account Age: ' .. _AccountAge)

local _UsefulStuff = _MalayhubV2:NewTab('Player Things'):NewSection('Useful Stuff')

_UsefulStuff:NewButton('Universal Fly', 'ButtonInfo', function()
    loadstring("loadstring(game:HttpGet(('https://gist.githubusercontent.com/meozoneYT/bf037dff9f0a70017304ddd67fdcd370/raw/e14e74f425b060df523343cf30b787074eb3c5d2/arceus%2520x%2520fly%25202%2520obflucator'),true))()\n\n")()
    print('Clicked')
end)
_UsefulStuff:NewButton('Keyboard', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt'))()
    print('Clicked')
end)
_UsefulStuff:NewButton('Infinite Jumps', 'ButtonInfo', function()
    local u13 = true

    game:GetService('UserInputService').JumpRequest:Connect(function()
        if u13 then
            game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
        end
    end)
    print('Clicked')
end)
_UsefulStuff:NewSlider('Walkspeed', 'Changes how fast you walk.', 250, 16, function(p14)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p14
end)
_UsefulStuff:NewSlider('JumpPower', 'Changes how fast you jump.', 250, 16, function(p15)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = p15
end)
_UsefulStuff:NewToggle('Fov', 'Changes The Fov', function(p16)
    if p16 then
        game.Workspace.CurrentCamera.FieldOfView = 120
    else
        game.Workspace.CurrentCamera.FieldOfView = 80
    end
end)
_UsefulStuff:NewButton('ESP', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Guest-max/idk/main/code?token=GHSAT0AAAAAACETJWRGYEVCEX2WT3WSSICIZFTZWAQ'))()
    print('Clicked')
end)
_UsefulStuff:NewButton('Universal AimBot', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/1Gp9c57U'))()
    print('Clicked')
end)
_UsefulStuff:NewButton('ShiftLock for mobile', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/WQ9NPeDS'))()
    print('Clicked')
end)
_UsefulStuff:NewButton('Esp [OP]', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://rentry.co/projektembuspandang/raw'))()
    print('Clicked')
end)

local _Fescripts = _MalayhubV2:NewTab('Fe scripts'):NewSection('Fe scripts')

_Fescripts:NewButton('Crawl script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe/main/obf_vZDX8j5ggfAf58QhdJ59BVEmF6nmZgq4Mcjt2l8wn16CiStIW2P6EkNc605qv9K4.lua.txt'))()
    print('Clicked')
end)
_Fescripts:NewButton('Fe Animation-Hub', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Animation-Hub/main/Animation%20Gui', true))()
    print('Clicked')
end)
_Fescripts:NewButton('Fe Zombie script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastefy.app/w7KnPY70/raw', true))()
    print('Clicked')
end)
_Fescripts:NewButton('Fe Fps counter', 'ButtonInfo', function()
    local _ScreenGui = Instance.new('ScreenGui', getParent)
    local _TextLabel = Instance.new('TextLabel', getParent)
    local _ = game.Players.LocalPlayer

    _ScreenGui.Name = 'LBLG'
    _ScreenGui.Parent = game.CoreGui
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _ScreenGui.Enabled = true
    _TextLabel.Name = 'LBL'
    _TextLabel.Parent = _ScreenGui
    _TextLabel.BackgroundColor3 = Color3.new(1, 1, 1)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.BorderColor3 = Color3.new(0, 0, 0)
    _TextLabel.Position = UDim2.new(0.894944727, 0, 0.952606618, 0)
    _TextLabel.Size = UDim2.new(0, 133, 0, 30)
    _TextLabel.Font = Enum.Font.GothamSemibold
    _TextLabel.Text = 'TextLabel'
    _TextLabel.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel.TextScaled = true
    _TextLabel.TextSize = 14
    _TextLabel.TextWrapped = true
    _TextLabel.Visible = true

    local u20 = _TextLabel
    local _Heartbeat = game:GetService('RunService').Heartbeat
    local u22 = nil
    local u23 = nil
    local u24 = {}

    local function v27()
        u22 = tick()

        for v25 = #u24, 1, -1 do
            u24[v25 + 1] = u24[v25] >= u22 - 1 and u24[v25] or nil
        end

        u24[1] = u22

        local v26 = tick() - u23 >= 1 and #u24 or #u24 / (tick() - u23)

        u20.Text = '' .. v26 - v26 % 1 .. ' FPS'
    end

    u23 = tick()

    _Heartbeat:Connect(v27)
    print('Clicked')
end)
_Fescripts:NewButton('Fe Spider script', 'ButtonInfo', function()
    setsimulationradius(math.huge, math.huge)

    local u28 = game.Players.LocalPlayer:GetMouse()

    game.Players.LocalPlayer.Character.Archivable = true
    game.Players.LocalPlayer.Character.Animate.Disabled = true

    local u29 = game.Players.LocalPlayer.Character:Clone()

    u29.Parent = workspace
    u29.Name = 'POOCLONE'
    u29.Humanoid.HipHeight = -1.2
    game.Players.LocalPlayer.Character = u29
    u29.Animate.Disabled = false
    workspace.Camera.CameraSubject = u29.Humanoid
    game.Players.LocalPlayer.Character = workspace[game.Players.LocalPlayer.Name]
    game.Players.LocalPlayer.Character.Animate.Disabled = true

    game.Players.LocalPlayer.Character.Humanoid.Animator:Destroy()
    spawn(function()
        while true do
            if game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
                u29.Humanoid.Jump = game.Players.LocalPlayer.Character.Humanoid.Jump

                local v30 = workspace.Camera.CFrame:VectorToObjectSpace(game.Players.LocalPlayer.Character.Humanoid.MoveDirection)

                u29.Humanoid:Move(v30, true)
            end

            wait()
        end
    end)

    local v31 = u29
    local v32, v33, v34 = pairs(u29.GetDescendants(v31))
    local u35 = u29

    while true do
        local v36

        v34, v36 = v32(v33, v34)

        if v34 == nil then
            break
        end
        if v36:IsA('Part') then
            v36.Transparency = 1
        end
    end

    local _BodyVelocity = Instance.new('BodyVelocity', game.Players.LocalPlayer.Character.HumanoidRootPart)

    _BodyVelocity.MaxForce = Vector3.new(9.9999999805064e18, 999999986991100, 999999986991100)
    _BodyVelocity.Velocity = Vector3.new(0, 0, 0)

    game:GetService('RunService').Stepped:connect(function()
        game.Players.LocalPlayer.Character.Torso.CanCollide = false
        game.Players.LocalPlayer.Character.Head.CanCollide = false
        game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = false
        game.Players.LocalPlayer.Character.Humanoid.PlatformStand = true
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = u35.HumanoidRootPart.CFrame * CFrame.Angles(math.rad(-90), 0, 0) * CFrame.new(0, 0, -1)
        game.Players.LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
        game.Players.LocalPlayer.Character.HumanoidRootPart.RotVelocity = Vector3.new(0, 0, 0)
    end)

    local _Folder = Instance.new('Folder')
    local _Part = Instance.new('Part')
    local _Part2 = Instance.new('Part')

    _Folder.Name = 'segments'
    _Folder.Parent = workspace
    _Part.Anchored = true
    _Part.CanCollide = false
    _Part.Transparency = 1
    _Part.Size = Vector3.new(1, 1, 2)
    _Part.BottomSurface = Enum.SurfaceType.Smooth
    _Part.BrickColor = BrickColor.new('Alder')
    _Part.TopSurface = Enum.SurfaceType.Smooth
    _Part.Color = Color3.new(0.666667, 0.333333, 1)
    _Part.Parent = _Folder
    _Part.Name = 'seg1'
    _Part.CFrame = CFrame.new(-4.1, 2.1, -37.5)
    _Part2.Anchored = true
    _Part2.CanCollide = false
    _Part2.Size = Vector3.new(1, 1, 2)
    _Part2.BottomSurface = Enum.SurfaceType.Smooth
    _Part2.BrickColor = BrickColor.new('Cool yellow')
    _Part2.TopSurface = Enum.SurfaceType.Smooth
    _Part2.Color = Color3.new(0.992157, 0.917647, 0.552941)
    _Part2.Parent = _Folder
    _Part2.CFrame = CFrame.new(-4.1, 2.1, -37.5)
    _Part2.Name = 'seg2'
    _Part2.Transparency = 1

    local _Folder2 = Instance.new('Folder')
    local _Part3 = Instance.new('Part')
    local _Part4 = Instance.new('Part')

    _Folder2.Name = 'segments2'
    _Folder2.Parent = workspace
    _Part3.Anchored = true
    _Part3.CanCollide = false
    _Part3.Size = Vector3.new(1, 1, 2)
    _Part3.BottomSurface = Enum.SurfaceType.Smooth
    _Part3.BrickColor = BrickColor.new('Alder')
    _Part3.TopSurface = Enum.SurfaceType.Smooth
    _Part3.Name = 'seg1'
    _Part3.Color = Color3.new(0.666667, 0.333333, 1)
    _Part3.Parent = _Folder2
    _Part3.CFrame = CFrame.new(-4.1, 2.1, -37.5)
    _Part4.Anchored = true
    _Part4.CanCollide = false
    _Part4.Size = Vector3.new(1, 1, 2)
    _Part4.BottomSurface = Enum.SurfaceType.Smooth
    _Part4.BrickColor = BrickColor.new('Alder')
    _Part4.TopSurface = Enum.SurfaceType.Smooth
    _Part4.Color = Color3.new(0.666667, 0.333333, 1)
    _Part4.Parent = _Folder2
    _Part4.CFrame = CFrame.new(-4.1, 2.1, -37.5)
    _Part4.Name = 'seg2'
    _Part4.Transparency = 1
    _Part3.Transparency = 1

    local _Part5 = Instance.new('Part')

    _Part5.Anchored = true
    _Part5.Size = Vector3.new(0.5, 0.2, 0.5)
    _Part5.BottomSurface = Enum.SurfaceType.Smooth
    _Part5.Color = Color3.new(0, 1, 0)
    _Part5.BrickColor = BrickColor.new('New Yeller')
    _Part5.TopSurface = Enum.SurfaceType.Smooth
    _Part5.Name = 'leg1'
    _Part5.Parent = workspace
    _Part5.CFrame = CFrame.new(-31.15, 0.1, 8.65)
    _Part5.CanCollide = false
    _Part5.Transparency = 1

    local u45 = workspace.leg1:Clone()

    u45.Parent = workspace

    local u46 = workspace.leg1:Clone()

    u46.Parent = workspace

    local _LocalPlayer2 = game.Players.LocalPlayer
    local _Head = game.Players.LocalPlayer.Character.Head

    function coffset(p49, p50, p51)
        return (_Head.CFrame * CFrame.new(p49, p50, p51)).Position
    end

    u28.KeyDown:connect(function(p52)
        if p52 == 'z' then
            u45.Position = u28.Hit.Position
        elseif p52 == 'x' then
            u46.Position = u28.Hit.Position
        end
    end)
    spawn(function()
        while true do
            if game.Players.LocalPlayer.Character.Humanoid.MoveDirection.Magnitude > 0.1 then
                wait(1.6 / _LocalPlayer2.Character.Humanoid.WalkSpeed)

                local v53 = Ray.new(coffset(3, -0, -0), Vector3.new(-0, -10, -0))
                local _, v54 = workspace:FindPartOnRayWithIgnoreList(v53, {
                    u45,
                    u46,
                    _LocalPlayer2.Character,
                })

                if v54 then
                    u45.Position = v54
                end

                wait(1.6 / _LocalPlayer2.Character.Humanoid.WalkSpeed)

                local v55 = Ray.new(coffset(-3, -0, -0), Vector3.new(-0, -10, -0))
                local _, v56 = workspace:FindPartOnRayWithIgnoreList(v55, {
                    u45,
                    u46,
                    _LocalPlayer2.Character,
                })

                if v56 then
                    u46.Position = v56
                end
            end

            game:GetService('RunService').RenderStepped:wait()
        end
    end)
    spawn(function()
        game.Players.LocalPlayer:GetMouse()
        Vector3.new(1, -3, 0)

        local v57 = Vector3.new(1, -1, 0)
        local _ = game.Players.LocalPlayer.Character.Head.Position + Vector3.new(0, -2.5, 0)
        local v58, v59, v60 = pairs(workspace.segments:GetChildren())
        local v61 = {}
        local v62 = 2

        while true do
            local v63

            v60, v63 = v58(v59, v60)

            if v60 == nil then
                break
            end

            table.insert(v61, v63)
        end

        function vectorabsy(p64)
            return Vector3.new(p64.X, math.abs(p64.Y), p64.Z)
        end

        local v65 = #v61

        while true do
            for _ = 1, 5 do
                for v66 = 1, v65 do
                    if v66 == 1 then
                        local v67 = v61[v66]
                        local v68 = v61[v66].Position - v61[v66].CFrame.LookVector * (v62 / 2)
                        local _Position = u45.Position
                        local _Unit = (_Position - v68).Unit

                        v67.CFrame = CFrame.new(_Position - _Unit * (v62 / 2), _Position)
                    else
                        local v71 = v61[v66]
                        local v72 = v61[v66].Position - v61[v66].CFrame.LookVector * (v62 / 2)
                        local v73 = v61[v66 - 1].Position - v61[v66 - 1].CFrame.LookVector * (v62 / 2)
                        local _Unit2 = (v73 - v72).Unit

                        v71.CFrame = CFrame.new(v73 - _Unit2 * (v62 / 2), v73)
                    end
                end
                for v75 = 1, v65 do
                    local v76 = v65 - v75 + 1

                    if v76 == v65 then
                        local v77 = v61[v76]
                        local v78 = v61[v76].Position + v61[v76].CFrame.LookVector * (v62 / 2)
                        local _Position2 = (game.Players.LocalPlayer.Character.Head.CFrame * CFrame.new(v57)).Position
                        local _Unit3 = (_Position2 - v78).Unit

                        if _Unit3.Y > 0 then
                            _Unit3 = Vector3.new(_Unit3.X, _Unit3.Y - 0.01, _Unit3.Z)
                        end

                        v77.CFrame = CFrame.new(_Position2 - _Unit3 * (v62 / 2), _Position2) * CFrame.Angles(0, math.rad(-180), 0)
                    else
                        local v81 = v61[v76]
                        local v82 = v61[v76].Position + v61[v76].CFrame.LookVector * (v62 / 2)
                        local v83 = v61[v76 + 1].Position + v61[v76 + 1].CFrame.LookVector * (v62 / 2)
                        local _Unit4 = (v83 - v82).Unit

                        v81.CFrame = CFrame.new(v83 - _Unit4 * (v62 / 2), v83) * CFrame.Angles(0, math.rad(-180), 0)
                    end
                end
            end

            game:GetService('RunService').Heartbeat:wait()
        end
    end)
    spawn(function()
        game.Players.LocalPlayer:GetMouse()

        local v85 = Vector3.new(-1, -1, 0)
        local _ = game.Players.LocalPlayer.Character.Head.Position + Vector3.new(0, -2.5, 0)
        local v86, v87, v88 = pairs(workspace.segments2:GetChildren())
        local v89 = {}
        local v90 = 2

        while true do
            local v91

            v88, v91 = v86(v87, v88)

            if v88 == nil then
                break
            end

            table.insert(v89, v91)
        end

        function vectorabsy(p92)
            return Vector3.new(p92.X, math.abs(p92.Y), p92.Z)
        end

        local v93 = #v89

        while true do
            for _ = 1, 5 do
                for v94 = 1, v93 do
                    if v94 == 1 then
                        local v95 = v89[v94]
                        local v96 = v89[v94].Position - v89[v94].CFrame.LookVector * (v90 / 2)
                        local _Position3 = u46.Position
                        local _Unit5 = (_Position3 - v96).Unit

                        v95.CFrame = CFrame.new(_Position3 - _Unit5 * (v90 / 2), _Position3)
                    else
                        local v99 = v89[v94]
                        local v100 = v89[v94].Position - v89[v94].CFrame.LookVector * (v90 / 2)
                        local v101 = v89[v94 - 1].Position - v89[v94 - 1].CFrame.LookVector * (v90 / 2)
                        local _Unit6 = (v101 - v100).Unit

                        v99.CFrame = CFrame.new(v101 - _Unit6 * (v90 / 2), v101)
                    end
                end
                for v103 = 1, v93 do
                    local v104 = v93 - v103 + 1

                    if v104 == v93 then
                        local v105 = v89[v104]
                        local v106 = v89[v104].Position + v89[v104].CFrame.LookVector * (v90 / 2)
                        local _Position4 = (game.Players.LocalPlayer.Character.Head.CFrame * CFrame.new(v85)).Position
                        local _Unit7 = (_Position4 - v106).Unit

                        if _Unit7.Y > 0 then
                            _Unit7 = Vector3.new(_Unit7.X, _Unit7.Y - 0.01, _Unit7.Z)
                        end

                        v105.CFrame = CFrame.new(_Position4 - _Unit7 * (v90 / 2), _Position4) * CFrame.Angles(0, math.rad(-180), 0)
                    else
                        local v109 = v89[v104]
                        local v110 = v89[v104].Position + v89[v104].CFrame.LookVector * (v90 / 2)
                        local v111 = v89[v104 + 1].Position + v89[v104 + 1].CFrame.LookVector * (v90 / 2)
                        local _Unit8 = (v111 - v110).Unit

                        v109.CFrame = CFrame.new(v111 - _Unit8 * (v90 / 2), v111) * CFrame.Angles(0, math.rad(-180), 0)
                    end
                end
            end

            game:GetService('RunService').Heartbeat:wait()
        end
    end)
    game.Players.LocalPlayer.Character.Torso['Right Shoulder']:Destroy()
    game.Players.LocalPlayer.Character.Torso['Left Shoulder']:Destroy()
    game.Players.LocalPlayer.Character.Torso['Right Hip']:Destroy()
    game.Players.LocalPlayer.Character.Torso['Left Hip']:Destroy()

    local _BodyVelocity2 = Instance.new('BodyVelocity', game.Players.LocalPlayer.Character['Right Arm'])

    _BodyVelocity2.MaxForce = Vector3.new(9.9999999805064e18, 999999986991100, 999999986991100)
    _BodyVelocity2.Velocity = Vector3.new(0, 200, 0)

    local _BodyVelocity3 = Instance.new('BodyVelocity', game.Players.LocalPlayer.Character['Left Arm'])

    _BodyVelocity3.MaxForce = Vector3.new(9.9999999805064e18, 999999986991100, 999999986991100)
    _BodyVelocity3.Velocity = Vector3.new(0, 200, 0)

    local _BodyVelocity4 = Instance.new('BodyVelocity', game.Players.LocalPlayer.Character['Left Leg'])

    _BodyVelocity4.MaxForce = Vector3.new(9.9999999805064e18, 999999986991100, 999999986991100)
    _BodyVelocity4.Velocity = Vector3.new(0, 200, 0)

    local _BodyVelocity5 = Instance.new('BodyVelocity', game.Players.LocalPlayer.Character['Right Leg'])

    _BodyVelocity5.MaxForce = Vector3.new(9.9999999805064e18, 999999986991100, 999999986991100)
    _BodyVelocity5.Velocity = Vector3.new(0, 200, 0)

    spawn(function()
        game.Players.LocalPlayer.Character.Humanoid.Died:connect(function()
            _Folder:Destroy()
            _Folder2:Destroy()
        end)
        game:GetService('RunService').Stepped:connect(function()
            game.Players.LocalPlayer.Character['Right Arm'].CanCollide = false
            game.Players.LocalPlayer.Character['Left Arm'].CanCollide = false
            game.Players.LocalPlayer.Character['Right Leg'].CanCollide = false
            game.Players.LocalPlayer.Character['Left Leg'].CanCollide = false
        end)

        repeat
            game:GetService('RunService').Heartbeat:wait()

            game.Players.LocalPlayer.Character['Right Arm'].CFrame = _Folder.seg1.CFrame * CFrame.Angles(math.rad(90), 0, 0)
            game.Players.LocalPlayer.Character['Left Arm'].CFrame = _Folder.seg2.CFrame * CFrame.Angles(math.rad(90), 0, 0)
            game.Players.LocalPlayer.Character['Right Leg'].CFrame = _Folder2.seg1.CFrame * CFrame.Angles(math.rad(90), 0, 0)
            game.Players.LocalPlayer.Character['Left Leg'].CFrame = _Folder2.seg2.CFrame * CFrame.Angles(math.rad(90), 0, 0)
        until game.Players.LocalPlayer.Character.Humanoid.Health < 1
    end)
    print('Clicked')
end)
_Fescripts:NewButton('Fe Nameless admin', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source'))()
    print('Clicked')
end)
_Fescripts:NewButton('Headless and korblox [client sited]', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/H5yx10Jq'))()
    print('Clicked')
end)

local _Hubs = _MalayhubV2:NewTab('script hubs'):NewSection('Hubs')

_Hubs:NewButton('hub 1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Davicoderliner/davigui/main/Daviguiv2loader.lua', true))()
    print('Clicked')
end)
_Hubs:NewButton('hub 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/mDxvKtZe'))()
    print('Clicked')
end)
_Hubs:NewButton('hub 3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/IlikeyocutgHAH/MoonUI-v13-102-SCRIPTS/main/MoonUI%20v13!'))()
    print('Clicked')
end)

local _Adminscripts = _MalayhubV2:NewTab('Admin Scripts'):NewSection('Admin scripts')

_Adminscripts:NewButton('infinite yield', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    print('Clicked')
end)
_Adminscripts:NewButton(' Nameless admin', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source'))()
    print('Clicked')
end)
_Adminscripts:NewButton("Fate's admin", 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/fatesc/fates-admin/main/main.lua'))()
    print('Clicked')
end)
_Adminscripts:NewButton('CMD-X admin', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/CMD-X/CMD-X/master/Source', true))()
    print('Clicked')
end)
_Adminscripts:NewButton('Leg admin', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/leg1337/legadmv2/main/legadminv2.lua'))()
    print('Clicked')
end)

local _executor = _MalayhubV2:NewTab('executor')
local _NeedhelpContactREYVINGS = _executor:NewSection('Need help? Contact @REYVINGS')

_NeedhelpContactREYVINGS:NewButton('Krnl remake', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/wtfplayer/redemption/main/krnlnoui.lua'))()
    print('Clicked')
end)
_NeedhelpContactREYVINGS:NewButton("Nathan's Executor", 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Makeruwu/Scfipg/main/Executor2%2C3'))()
    print('Clicked')
end)
_NeedhelpContactREYVINGS:NewButton('Arecus x V3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/Arceus%20X%20V3'))()
    print('Clicked')
end)
_NeedhelpContactREYVINGS:NewButton('Synapse X', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/tWGxhNq0'))()
    print('Clicked')
end)
_NeedhelpContactREYVINGS:NewButton('Delta', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/hGw25z4b'))()
    print('Clicked')
end)
_NeedhelpContactREYVINGS:NewButton('Fluxus', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://scriptblox.com/raw/Universal-Script-Fluxus-Coral-Remake-7112'))()
    print('Clicked')
end)
_NeedhelpContactREYVINGS:NewButton('FireX', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/TKWaG51N'))()
    print('Clicked')
end)
_NeedhelpContactREYVINGS:NewButton('InternalUI', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/qFGjVeV2'))()
    print('Clicked')
end)
_NeedhelpContactREYVINGS:NewButton('Chat exe', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/zephyr10101/chat-executor/main/chat-executor', true))()
    print('Clicked')
end)
_NeedhelpContactREYVINGS:NewButton('Random Executor', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe/main/obf_vcF6Up06l3XNi03R03cs485X2258584Y7q00OfB2Ug69E69Qk4pYYyIN309f1402.lua.txt', true))()
    print('Clicked')
end)
_NeedhelpContactREYVINGS:NewButton('Synapse V2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/Chillz-s-scripts/main/Synapse-X-Remake.lua'))()
    print('Clicked')
end)
_NeedhelpContactREYVINGS:NewButton('Backdoor executor', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/iK4oS/backdoor.exe/master/source.lua', true))()
    print('Clicked')
end)

local _Randomscripts = _executor:NewSection('Random scripts')

_Randomscripts:NewButton('Fe minic script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe./8fb5ed20fb168d1ae3044ede45b90f67e3fb37a2/file', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fe freeze script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/creepstu/fuzzy-octo-giggle/main/Source'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Time stop NOT FE!', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/djAd7g2W'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Alysse hub', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/NathTheDev/AlysseAndroid/main/loader.lua'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Invisible tool', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/uUtRsAX5'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Inf yield', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fe bypass', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Enes5858/Enes5858/main/SKIDDDDD.txt'))()
    print('Clicked')
end)
_Randomscripts:NewButton('First person', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/kid5Ncr5'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Moblie keyboard', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GGH52lan/GGH52lan/main/keyboard.txt'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Rtx shaders', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/uqD7VqQU'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Blade ball script OP', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://shz.al/~LUYHUB'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Verus script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/wC64LrAJ'))()
    print('Clicked')
end)
_Randomscripts:NewButton('1x1x1x1 script gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/CYye6uA4'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Script searcher', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/ScriptSearcher'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Animation changer', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Animation-Hub/main/Animation%20Gui', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Speed changer', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/MrScripterrFr/Speed-Changer/main/Speed%20Changer'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Jumpspeed changer', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/b6EaD89h'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Emote hub', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/XNEOFF/FEmotesGui/main/FEmotesGui.lua', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Kick script Not FE! ', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/B0gRJ2RS'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fe touch fling', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe./main/Fling%20GUI'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fps booster', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/zJztwUg1'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fake Headless/Korblox', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/H5yx10Jq'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fly Gui V3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://scriptblox.com/raw/Universal-Script-I-Fly-gui-V3-I-6627'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Climb walls fe', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe/main/obf_E872F3ky4888TSVdj6Adgi1hSLtM038AyxVpTVw07QA3QUDcI3sxmuD869hYR4id.lua.txt'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Zombie lab script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/sinret/rbxscript.com-scripts-reuploads-/main/zlab', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Ice hub', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/IceMael7/NewIceHub/main/Brookhaven'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Executor Hub V1', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/kiYNE0sp'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fe lag switch', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe/main/Protected%20-%202023-05-28T225112.055.lua.txt', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fe fake lag', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/VM3b0Thg'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Mouse cursor', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastefy.app/58d8d52G/raw', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fe rewind script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/cgWLwdN9', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Esp script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/AFGfwLgQ'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Btools script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/FBKJTUyw'))()
    print('Clicked')
end)
_Randomscripts:NewButton('R6 Converter FE!!', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Imagnir/r6_anims_for_r15/main/r6_anims.lua', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Cctv camera script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/CCTV%20Camera'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Total drama script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/kureu/Roblox-T.R.D-Camp-Script/main/Roblox%20T.R.D%20Camp%20Script'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Prison life admin cmds', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/iZ64yzjE'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Avatar stealer', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/iiJybvAa'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Script searcher but better', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://sirius.menu/script'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Op play any roblox song script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/g97RafnE', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Mega easy obby script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/Nv89Cn5d'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Speed run 4 script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/9ur98wh8fjkerbngo12ikontgg/fortnite/main/speed%20run%204%2023iuhjnfwefe%20wyufwyufg%20weuyfgweuyfgweyufwefyugwefyugweuyfgweyufu89wgh3984r%20f0b72%203', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Game Hub V6', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GamerScripter/Game-Hub/main/loader'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fe Hub', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/kXQpndwP'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Junko universal hub', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/d5BS5qiX'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Auto-clicker', 'ButtonInfo', function()
    getgenv().key = 'Hostile'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/The-telligence/main/MC%20KSystem%202'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Rtx shaders 2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/P1NgA165', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Ghub V14', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/gclich/GHUBV14XZ/main/Ghub_Main_Loader.txt'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fe bring gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/iThJgCAS', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Size gui script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/vgz5yrhx'))()
    print('Clicked')
end)
_Randomscripts:NewButton('exe ui remover', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/shehajeez/shomo-roblox/main/androidexecutoruiremover.lua'))()
    print('Clicked')
end)
_Randomscripts:NewButton('fly gui modded', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/GDvMG4Ve'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Executor Hub V2', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/ZcxV5emk'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Tp tool script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/E0mTN6L6'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Rejoin button script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/rouxhaver/scripts-2/main/rejoin%20button%20for%20kick%20message.lua', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Fe invisible script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/Invisible%20Gui'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Ghost Hub', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/GhostHub'))()
    print('Clicked')
end)
_Randomscripts:NewButton('FE exploit share', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/VIPFirstTime/UploadFile/main/ExShareV2/Unpatched.lua'))()
    print('Clicked')
end)
_Randomscripts:NewButton('FE Climb walls', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/zXk4Rq2r'))()
    print('Clicked')
end)
_Randomscripts:NewButton('All Typhoon script V3', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://freenote.biz/raw/SkG1nrBqE8', true))()
    print('Clicked')
end)
_Randomscripts:NewButton('Vfly script', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/MHE1cbWF'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Perm shiftlock', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://scriptblox.com/raw/Baseplate-Universal-Script-Permanent-Shift-Lock-6924'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Teleport gui', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Infinity2346/Tect-Menu/main/Teleport%20Gui.lua'))()
    print('Clicked')
end)
_Randomscripts:NewButton('Nameless admin', 'ButtonInfo', function()
    loadstring(game:HttpGet('https://gist.github.com/inuk84/ca841931f45f242c945405298b26bd71/raw/af364e5d4ea5b0d2eac404a5376d83c84a23cbe4/na.lua'))()
    print('Clicked')
end)

local _Support = _MalayhubV2:NewTab('Support')

_Support:NewSection('@REYVINGS')
_Support:NewSection('Discord name:scriptx')
_Support:NewSection('Hope you enjoy \u{f0}\u{178}\u{2dc}\u{160}')
_Support:NewSection('And no one help me to do (>\u{fe3f}<\u{ff61})')
game.StarterGui:SetCore('SendNotification', {
    Title = 'Script Executed',
    Text = 'Malay hub Exceuted',
    Duration = 30,
})
wait(1)
game.StarterGui:SetCore('SendNotification', {
    Title = 'Enjoy \u{f0}\u{178}\u{2dc}\u{160}',
    Text = 'Have a Great Day ^_^',
    Duration = 30,
})
print('Clicked')

local _ScreenGui2 = Instance.new('ScreenGui')
local _TextButton = Instance.new('TextButton')
local _UICorner = Instance.new('UICorner')

_ScreenGui2.Name = 'Toggle Gui'
_ScreenGui2.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui2.ResetOnSpawn = false
_UICorner.Parent = _TextButton
_TextButton.Name = 'Toggle'
_TextButton.Parent = _ScreenGui2
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.Position = UDim2.new(0, 0, 0.454706937, 0)
_TextButton.Size = UDim2.new(0, 85, 0, 39)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'Malay hub'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 19
_TextButton.Draggable = true

_TextButton.MouseButton1Click:connect(function()
    u2:ToggleUI()
end)

local _ScreenGui3 = Instance.new('ScreenGui')
local _TextLabel2 = Instance.new('TextLabel')
local _UIGradient = Instance.new('UIGradient')
local _TextLabel3 = Instance.new('TextLabel')
local _UIGradient2 = Instance.new('UIGradient')
local _UITextSizeConstraint = Instance.new('UITextSizeConstraint')
local _UITextSizeConstraint2 = Instance.new('UITextSizeConstraint')

_ScreenGui3.Name = 'Malay hub V2'
_ScreenGui3.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui3.ResetOnSpawn = false
_TextLabel2.Parent = _ScreenGui3
_TextLabel2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(-0.000772226602, 0, 0.0343558267, 0)
_TextLabel2.Size = UDim2.new(0.170134634, 0, 0.0700389072, 0)
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.Text = 'Malay hub'
_TextLabel2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.TextScaled = true
_TextLabel2.TextSize = 31
_TextLabel2.TextWrapped = true
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

_TextLabel2.MouseButton1Down:Connect(function()
    print('Made by REYVINGS')
end)

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
    ColorSequenceKeypoint.new(0.16, Color3.fromHSV(30, 1, 1)),
    ColorSequenceKeypoint.new(0.33, Color3.fromHSV(60, 1, 1)),
    ColorSequenceKeypoint.new(0.5, Color3.fromHSV(120, 1, 1)),
    ColorSequenceKeypoint.new(0.66, Color3.fromHSV(240, 1, 1)),
    ColorSequenceKeypoint.new(0.83, Color3.fromHSV(270, 1, 1)),
    ColorSequenceKeypoint.new(1, Color3.fromHSV(300, 1, 1)),
})
_UIGradient.Parent = _TextLabel2
_TextLabel3.Parent = _TextLabel2
_TextLabel3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.BorderSizePixel = 0
_TextLabel3.Position = UDim2.new(-0.000772226602, 0, 0.67410934, 0)
_TextLabel3.Size = UDim2.new(1, 0, 1, 0)
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.Text = 'V2'
_TextLabel3.TextColor3 = Color3.fromRGB(0, 270, 0)
_TextLabel3.TextScaled = true
_TextLabel3.TextSize = 24
_TextLabel3.TextWrapped = true
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_UIGradient2.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
    ColorSequenceKeypoint.new(0.16, Color3.fromHSV(30, 1, 1)),
    ColorSequenceKeypoint.new(0.33, Color3.fromHSV(60, 1, 1)),
    ColorSequenceKeypoint.new(0.5, Color3.fromHSV(120, 1, 1)),
    ColorSequenceKeypoint.new(0.66, Color3.fromHSV(240, 1, 1)),
    ColorSequenceKeypoint.new(0.83, Color3.fromHSV(270, 1, 1)),
    ColorSequenceKeypoint.new(1, Color3.fromHSV(300, 1, 1)),
})
_UIGradient2.Parent = _TextLabel3
_UITextSizeConstraint.Parent = _TextLabel3
_UITextSizeConstraint.MaxTextSize = 24
_UITextSizeConstraint2.Parent = _TextLabel2
_UITextSizeConstraint2.MaxTextSize = 27

local _VirtualUser = game:GetService('VirtualUser')

game:GetService('Players').LocalPlayer.Idled:Connect(function()
    _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    wait(1)
    _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)

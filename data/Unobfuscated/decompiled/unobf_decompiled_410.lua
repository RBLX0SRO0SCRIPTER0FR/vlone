
repeat
    task.wait(0.1)
until game:IsLoaded() and game:GetService('Players').LocalPlayer.Character

local v1 = tick()
local _PepsisUILibrary = loadstring(game:GetObjects('rbxassetid://7657867786')[1].Source)("Pepsi's UI Library")
local _ = _PepsisUILibrary.flags
local _ = _PepsisUILibrary.subs.Wait
local v3 = 'https://raw.githubusercontent.com/wally-rblx/LinoriaLib/main/'
local v4 = loadstring(game:HttpGet(v3 .. 'Library.lua'))()

loadstring(game:HttpGet(v3 .. 'addons/ThemeManager.lua'))()
loadstring(game:HttpGet(v3 .. 'addons/SaveManager.lua'))()

local _LocalPlayer = game.Players.LocalPlayer
local _Notify = loadstring(game:HttpGet('https://raw.githubusercontent.com/divinemanix/voidless/main/nofiticationlib'))().Notify
local v7 = '1.02.1'

print('Library loaded')

players = game:GetService('Players')
speaker = game:GetService('Players').LocalPlayer
char = speaker.Character
Mouse = speaker:GetMouse()
UIS = game:GetService('UserInputService')
workspace = game:GetService('Workspace')
Camera = workspace.CurrentCamera
Lighting = game:GetService('Lighting')

local u17 = {
    RenderStepTable = {},
    StepTable = {},
    HeartTable = {},
    BindToRenderStep = function(_, p8, _, p9)
        if u17.RenderStepTable[p8] == nil then
            u17.RenderStepTable[p8] = game:GetService('RunService').RenderStepped:Connect(p9)
        end
    end,
    UnbindFromRenderStep = function(_, p10)
        if u17.RenderStepTable[p10] then
            u17.RenderStepTable[p10]:Disconnect()

            u17.RenderStepTable[p10] = nil
        end
    end,
    BindToStepped = function(_, p11, _, p12)
        if u17.StepTable[p11] == nil then
            u17.StepTable[p11] = game:GetService('RunService').Stepped:Connect(p12)
        end
    end,
    UnbindFromStepped = function(_, p13)
        if u17.StepTable[p13] then
            u17.StepTable[p13]:Disconnect()

            u17.StepTable[p13] = nil
        end
    end,
    BindToHeartbeat = function(_, p14, _, p15)
        if u17.HeartTable[p14] == nil then
            u17.HeartTable[p14] = game:GetService('RunService').Heartbeat:Connect(p15)
        end
    end,
    UnbindFromHeartbeat = function(_, p16)
        if u17.HeartTable[p16] then
            u17.HeartTable[p16]:Disconnect()

            u17.HeartTable[p16] = nil
        end
    end,
}

_G.TimeGoingOn = true

function getRoot(p18)
    return p18:FindFirstChild('HumanoidRootPart') or (p18:FindFirstChild('Torso') or p18:FindFirstChild('UpperTorso'))
end
function respawn(p19)
    if invisRunning then
        TurnVisible()
    end

    local _Character = p19.Character

    if _Character:FindFirstChildOfClass('Humanoid') then
        _Character:FindFirstChildOfClass('Humanoid'):ChangeState(15)
    end

    _Character:ClearAllChildren()

    local _Model = Instance.new('Model')

    _Model.Parent = workspace
    p19.Character = _Model

    wait()

    p19.Character = _Character

    _Model:Destroy()
end

local u22 = false

function refresh(p23)
    u22 = true

    local _Character2 = p23.Character

    if _Character2 then
        _Character2 = p23.Character:FindFirstChildOfClass('Humanoid', true)
    end

    local u25 = _Character2 and _Character2.RootPart

    if u25 then
        u25 = _Character2.RootPart.CFrame
    end

    local _CFrame = workspace.CurrentCamera.CFrame

    respawn(p23)
    task.spawn(function()
        local _RootPart = p23.CharacterAdded:Wait():WaitForChild('Humanoid').RootPart
        local _CurrentCamera = workspace.CurrentCamera
        local v29 = u25
        local v30 = wait()

        if v30 then
            v30 = _CFrame
        end

        _CurrentCamera.CFrame = v30
        _RootPart.CFrame = v29
        u22 = false
    end)
end

addons1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Iratethisname10/Iy-plus/main/main/addons/add%201.lua'))()

local v31 = _PepsisUILibrary:CreateWindow({
    Name = 'pandora.cc | Universal',
    Themeable = {
        Info = 'Discord Server: VzYTJ7Y',
    },
    DefaultTheme = shared.themename or [[{"__Designer.Colors.topGradient":"000000","__Designer.Settings.ShowHideKey":"Enum.KeyCode.RightShift","__Designer.Colors.section":"B43BB4","__Designer.Colors.hoveredOptionBottom":"2D2D2D","__Designer.Background.ImageAssetID":"rbxassetid://4427304036","__Designer.Colors.selectedOption":"373737","__Designer.Colors.unselectedOption":"282828","__Designer.Files.WorkspaceFile":"pandora.cc _ Universal","__Designer.Colors.unhoveredOptionTop":"323232","__Designer.Colors.outerBorder":"530C70","__Designer.Background.ImageColor":"FFFFFF","__Designer.Colors.tabText":"9884F5","__Designer.Colors.elementBorder":"141414","__Designer.Colors.background":"080000","__Designer.Background.ImageTransparency":95,"__Designer.Colors.sectionBackground":"090817","__Designer.Colors.bottomGradient":"1D0640","__Designer.Colors.innerBorder":"000000","__Designer.Colors.main":"BF40BF","__Designer.Colors.otherElementText":"B42FB4","__Designer.Colors.hoveredOptionTop":"414141","__Designer.Colors.elementText":"CD25CD","__Designer.Colors.unhoveredOptionBottom":"232323","__Designer.Background.UseBackgroundImage":false}]],
})

_PepsisUILibrary.Notify({
    Text = 'logged in as ' .. _LocalPlayer.Name .. '.',
    Duration = 2,
})

PlayerTab = v31:CreateTab({
    Name = 'Player',
})
VisualsTab = v31:CreateTab({
    Name = 'Visuals',
})
FETab = v31:CreateTab({
    Name = 'FE',
})
MiscTab = v31:CreateTab({
    Name = 'Misc',
})
AimingTab = v31:CreateTab({
    Name = 'Aiming',
})
CreditsTab = v31:CreateTab({
    Name = 'Credits',
})
Player1 = PlayerTab:CreateSection({
    Name = 'Modification Player',
    Side = 'Left',
})
Player2 = PlayerTab:CreateSection({
    Name = 'Player Exploits',
    Side = 'Left',
})
Player3 = PlayerTab:CreateSection({
    Name = 'Others',
    Side = 'Left',
})
Visuals1 = VisualsTab:CreateSection({
    Name = 'World (client)',
    Side = 'Left',
})
Visuals2 = VisualsTab:CreateSection({
    Name = 'ESP Customization',
    Side = 'Right',
})
Aiming1 = AimingTab:CreateSection({
    Name = 'Aimbot Customization',
    Side = 'Left',
})
Credits1 = CreditsTab:CreateSection({
    Name = 'Developers',
    Side = 'Left',
})
Credits2 = CreditsTab:CreateSection({
    Name = 'Cool people!',
    Side = 'Left',
})
Credits3 = CreditsTab:CreateSection({
    Name = 'Other Info',
    Side = 'Right',
})
gaem = Player1:CreateLabel({
    Text = 'Game: ' .. game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name,
})
walkspeed = Player1:AddSlider({
    Name = 'Modify Walkspeed',
    Flag = 'bvfghnc',
    Value = 15,
    Min = 15,
    Max = 300,
    Decimals = 1,
    llegalInput = false,
    Callback = function(p32)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p32
    end,
})
jamppawer = Player1:AddSlider({
    Name = 'Modify Jumppower',
    Flag = 'y48938sldier',
    Value = 50,
    Min = 50,
    Max = 300,
    Decimals = 1,
    llegalInput = false,
    Callback = function(p33)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p33
    end,
})
fovthing = Player1:AddSlider({
    Name = 'Modify FOV',
    Flag = 'gvbcfnhj',
    Value = 70,
    Min = 20,
    Max = 200,
    Decimals = 1,
    llegalInput = false,
    Callback = function(p34)
        oldfov = workspace.CurrentCamera.FieldOfView

        wait()

        workspace.CurrentCamera.FieldOfView = p34
    end,
})
fovthing = Player1:AddSlider({
    Name = 'Modify Gravity',
    Flag = 'y48938sldier',
    Value = 169,
    Min = 20,
    Max = 200,
    Decimals = 1,
    llegalInput = false,
    Callback = function(p35)
        workspace.Gravity = p35
    end,
})
hintforgravity = Player1:CreateLabel({
    Text = 'Lower the gravity to make your',
})
hintforgravity2 = Player1:CreateLabel({
    Text = 'gravity be like in space.',
})
lineseprater = Player1:CreateLabel({
    Text = '-------   Origns  ------------',
})
modification1 = Player1:CreateLabel({
    Name = 'Orignal Walkspeed: ' .. speaker.Character:FindFirstChildOfClass('Humanoid').WalkSpeed,
})
modification2 = Player1:CreateLabel({
    Name = 'Orignal Jumppower: ' .. speaker.Character:FindFirstChildOfClass('Humanoid').JumpPower,
})
modification3 = Player1:CreateLabel({
    Name = 'Orignal Gravity: ' .. math.floor(game:GetService('Workspace').Gravity),
})
modification2 = Player1:CreateLabel({
    Name = 'Orignal FOV: ' .. math.floor(game:GetService('Workspace').CurrentCamera.FieldOfView),
})
noclip = Player2:AddToggle({
    Name = 'Noclip',
    Value = false,
    Flag = 'a48shti5iri9',
    Locked = false,
    Keybind = {
        Flag = 'noclip',
        Mode = 'Toggle',
    },
    Callback = function(p36)
        if p36 then
            u17:BindToStepped('Noclip', 1, function()
                local v37, v38, v39 = pairs(speaker.Character:GetChildren())

                while true do
                    local v40

                    v39, v40 = v37(v38, v39)

                    if v39 == nil then
                        break
                    end
                    if v40:IsA('BasePart') then
                        v40.CanCollide = false
                    end
                end
            end)
        else
            u17:UnbindFromStepped('Noclip')
        end
    end,
})
Ctrlclicktp = Player2:AddToggle({
    Name = 'CTRL + Click TP',
    Value = false,
    Flag = 'daddyshitteleport',
    Locked = false,
    Keybind = {
        Flag = 'ctrlclacktp',
        Mode = 'Toggle',
    },
    Callback = function(p41)
        if p41 then
            clickTp = true

            UIS.InputBegan:Connect(function(p42)
                if p42.UserInputType == Enum.UserInputType.MouseButton1 and (UIS:IsKeyDown(Enum.KeyCode.LeftControl) and (clickTp == true and speaker.Character)) then
                    speaker.Character:MoveTo(Mouse.Hit.p)
                end
            end)
        else
            clickTp = false
        end
    end,
})
injamp = Player2:AddToggle({
    Name = 'Inf Jump',
    Value = false,
    Flag = 'infjumper1',
    Locked = false,
    Keybind = {
        Flag = 'againwow2821',
        Mode = 'Toggle',
    },
    Callback = function(p43)
        if p43 then
            infjump = true

            function Action(p44, p45)
                if p44 ~= nil then
                    p45(p44)
                end
            end

            UIS.InputBegan:connect(function(p46)
                if p46.UserInputType == Enum.UserInputType.Keyboard and (p46.KeyCode == Enum.KeyCode.Space and infjump == true) then
                    Action(speaker.Character.Humanoid, function(p47)
                        if p47:GetState() == Enum.HumanoidStateType.Jumping or p47:GetState() == Enum.HumanoidStateType.Freefall then
                            Action(p47.Parent.HumanoidRootPart, function(p48)
                                p48.Velocity = Vector3.new(0, 50, 0)
                            end)
                        end
                    end)
                end
            end)
        else
            infjump = false
        end
    end,
})
Players = game:GetService('Players')
FLYING = false
QEfly = true
iyflyspeed = 1
vehicleflyspeed = 1

function sFLY(p49)
    repeat
        wait()
    until speaker and (speaker.Character and getRoot(speaker.Character)) and speaker.Character:FindFirstChildOfClass('Humanoid')
    repeat
        wait()
    until Mouse

    if flyKeyDown or flyKeyUp then
        flyKeyDown:Disconnect()
        flyKeyUp:Disconnect()
    end

    local u50 = getRoot(speaker.Character)
    local u51 = {
        F = 0,
        B = 0,
        L = 0,
        R = 0,
        Q = 0,
        E = 0,
    }
    local u52 = {
        F = 0,
        B = 0,
        L = 0,
        R = 0,
        Q = 0,
        E = 0,
    }
    local u53 = 0

    local function v56()
        FLYING = true

        local _BodyGyro = Instance.new('BodyGyro')
        local _BodyVelocity = Instance.new('BodyVelocity')

        _BodyGyro.P = 90000
        _BodyGyro.Parent = u50
        _BodyVelocity.Parent = u50
        _BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
        _BodyGyro.cframe = u50.CFrame
        _BodyVelocity.velocity = Vector3.new(0, 0, 0)
        _BodyVelocity.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)

        task.spawn(function()
            while true do
                wait()

                if not p49 and speaker.Character:FindFirstChildOfClass('Humanoid') then
                    speaker.Character:FindFirstChildOfClass('Humanoid').PlatformStand = true
                end
                if u51.L + u51.R ~= 0 or (u51.F + u51.B ~= 0 or u51.Q + u51.E ~= 0) then
                    u53 = 50
                elseif u51.L + u51.R == 0 and (u51.F + u51.B == 0 and (u51.Q + u51.E == 0 and u53 ~= 0)) then
                    u53 = 0
                end
                if u51.L + u51.R ~= 0 or (u51.F + u51.B ~= 0 or u51.Q + u51.E ~= 0) then
                    _BodyVelocity.velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (u51.F + u51.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(u51.L + u51.R, (u51.F + u51.B + u51.Q + u51.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * u53
                    u52 = {
                        F = u51.F,
                        B = u51.B,
                        L = u51.L,
                        R = u51.R,
                    }
                elseif u51.L + u51.R ~= 0 or (u51.F + u51.B ~= 0 or (u51.Q + u51.E ~= 0 or u53 == 0)) then
                    _BodyVelocity.velocity = Vector3.new(0, 0, 0)
                else
                    _BodyVelocity.velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (u52.F + u52.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(u52.L + u52.R, (u52.F + u52.B + u51.Q + u51.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * u53
                end

                _BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame

                if not FLYING then
                    u51 = {
                        F = 0,
                        B = 0,
                        L = 0,
                        R = 0,
                        Q = 0,
                        E = 0,
                    }
                    u52 = {
                        F = 0,
                        B = 0,
                        L = 0,
                        R = 0,
                        Q = 0,
                        E = 0,
                    }
                    u53 = 0

                    _BodyGyro:Destroy()
                    _BodyVelocity:Destroy()

                    if speaker.Character:FindFirstChildOfClass('Humanoid') then
                        speaker.Character:FindFirstChildOfClass('Humanoid').PlatformStand = false
                    end

                    return
                end
            end
        end)
    end

    flyKeyDown = Mouse.KeyDown:Connect(function(p57)
        if p57:lower() ~= 'w' then
            if p57:lower() ~= 's' then
                if p57:lower() ~= 'a' then
                    if p57:lower() ~= 'd' then
                        if QEfly and p57:lower() == 'e' then
                            u51.Q = (p49 and vehicleflyspeed or iyflyspeed) * 2
                        elseif QEfly and p57:lower() == 'q' then
                            u51.E = -(p49 and vehicleflyspeed or iyflyspeed) * 2
                        end
                    else
                        u51.R = p49 and vehicleflyspeed or iyflyspeed
                    end
                else
                    u51.L = -(p49 and vehicleflyspeed or iyflyspeed)
                end
            else
                u51.B = -(p49 and vehicleflyspeed or iyflyspeed)
            end
        else
            u51.F = p49 and vehicleflyspeed or iyflyspeed
        end

        pcall(function()
            workspace.CurrentCamera.CameraType = Enum.CameraType.Track
        end)
    end)
    flyKeyDown = Mouse.KeyDown:Connect(function(p58)
        if p58:lower() ~= 'w' then
            if p58:lower() ~= 's' then
                if p58:lower() ~= 'a' then
                    if p58:lower() ~= 'd' then
                        if QEfly and p58:lower() == 'e' then
                            u51.Q = (p49 and vehicleflyspeed or iyflyspeed) * 2
                        elseif QEfly and p58:lower() == 'q' then
                            u51.E = -(p49 and vehicleflyspeed or iyflyspeed) * 2
                        end
                    else
                        u51.R = p49 and vehicleflyspeed or iyflyspeed
                    end
                else
                    u51.L = -(p49 and vehicleflyspeed or iyflyspeed)
                end
            else
                u51.B = -(p49 and vehicleflyspeed or iyflyspeed)
            end
        else
            u51.F = p49 and vehicleflyspeed or iyflyspeed
        end

        pcall(function()
            workspace.CurrentCamera.CameraType = Enum.CameraType.Track
        end)
    end)
    flyKeyUp = Mouse.KeyUp:Connect(function(p59)
        if p59:lower() ~= 'w' then
            if p59:lower() ~= 's' then
                if p59:lower() ~= 'a' then
                    if p59:lower() ~= 'd' then
                        if p59:lower() ~= 'e' then
                            if p59:lower() == 'q' then
                                u51.E = 0
                            end
                        else
                            u51.Q = 0
                        end
                    else
                        u51.R = 0
                    end
                else
                    u51.L = 0
                end
            else
                u51.B = 0
            end
        else
            u51.F = 0
        end
    end)

    v56()
end
function NOFLY()
    FLYING = false

    if flyKeyDown or flyKeyUp then
        flyKeyDown:Disconnect()
        flyKeyUp:Disconnect()
    end
    if speaker.Character:FindFirstChildOfClass('Humanoid') then
        speaker.Character:FindFirstChildOfClass('Humanoid').PlatformStand = false
    end

    pcall(function()
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end)
end

Player2:AddToggle({
    Name = 'Classic Fly',
    Value = false,
    Flag = '54trfth',
    Locked = false,
    Keybind = {
        Flag = 'cfthgrf',
        Mode = 'Toggle',
    },
    Callback = function(p60)
        if p60 then
            NOFLY()
            task.wait()
            sFLY()
        else
            NOFLY()
        end
    end,
})
Player2:AddToggle({
    Name = 'Vehicle Fly',
    Value = false,
    Flag = '54trfgfgr',
    Locked = false,
    Keybind = {
        Flag = 'cfe2aoter',
        Mode = 'Toggle',
    },
    Callback = function(p61)
        if p61 then
            NOFLY()
            task.wait()
            sFLY(true)
        else
            NOFLY()
        end
    end,
})

classicflyspeed = Player2:AddSlider({
    Name = 'Classic Fly Speed',
    Flag = 'sredfcgx',
    Value = 1,
    Min = 1,
    Max = 300,
    llegalInput = true,
    Textbox = true,
    Callback = function(p62)
        iyflyspeed = p62
    end,
})
vehicleflyspeedreal = Player2:AddSlider({
    Name = 'Vehicle Fly Speed',
    Flag = 'sredfcge',
    Value = 1,
    Min = 1,
    Max = 300,
    llegalInput = true,
    Textbox = true,
    Callback = function(p63)
        vehicleflyspeed = p63
    end,
})
invisreal = Player3:AddToggle({
    Name = 'Invisible',
    Flag = 'Invisible3rees',
    Keybind = {
        Flag = 'niInvisiblefvce',
        Mode = 'Toggle',
    },
    Callback = function(p64)
        if p64 then
            addons1:Invisible(true)
            _Notify({
                Title = 'Invisible!',
                Description = 'Now your invisible to others',
                Duration = 2,
            })
        else
            addons1:Invisible(false)
        end
    end,
})
reset = Player3:AddButton({
    Name = 'Reset',
    Callback = function()
        speaker.Character:BreakJoints()
    end,
})
firstperson = Visuals1:AddToggle({
    Name = 'First Person Locked',
    Flag = 'uireyhhee',
    Locked = false,
    Keybind = {
        Flag = 'jhufghrtu',
        Mode = 'Toggle',
    },
    Callback = function(p65)
        if p65 then
            speaker.CameraMode = 'LockFirstPerson'

            _Notify({
                Title = 'Locked in First Person',
                Description = 'Now your locked in First person.',
                Duration = 2,
            })
        else
            speaker.CameraMode = 'Classic'
        end
    end,
})
aa = Visuals1:CreateLabel({
    Text = 'Stuff Coming soon!',
})
lightingtext = Visuals1:CreateLabel({
    Text = 'Lighting',
})

Visuals1:AddButton({
    Name = 'Full Bright',
    Callback = function()
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
        Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
    end,
})

noglobashadow = Visuals1:AddToggle({
    Name = 'No Global Shadows',
    Value = false,
    Flag = 'hjdfjcxu',
    Locked = false,
    Callback = function(p66)
        Lighting.GlobalShadows = p66
    end,
})

Visuals1:AddButton({
    Name = 'No Fog',
    Callback = function()
        game.Lighting.FogEnd = 100000
        game.Lighting.FogStart = 0
        game.Lighting.ClockTime = 14
        game.Lighting.Brightness = 2
        game.Lighting.GlobalShadows = false
    end,
})

getgenv().AirHub = {}

loadstring(game:HttpGet('https://raw.githubusercontent.com/Iratethisname10/Iy-plus/main/NewEspLibrary.lua'))()

local _ = getgenv().AirHub.Aimbot
local _WallHack = getgenv().AirHub.WallHack
local v68 = {
    'UI',
    'System',
    'Plex',
    'Monospace',
}
local u69 = {
    'Bottom',
    'Center',
    'Mouse',
}

mainserrky = Visuals2:CreateLabel({
    Text = 'Main Settings',
})
Visuals2:AddToggle({
    Name = 'Team Check',
    Value = _WallHack.Settings.TeamCheck,
    Callback = function(p70, _)
        _WallHack.Settings.TeamCheck = p70
    end,
}).Default = _WallHack.Settings.TeamCheck
Visuals2:AddToggle({
    Name = 'Alive Check',
    Value = _WallHack.Settings.AliveCheck,
    Callback = function(p71, _)
        _WallHack.Settings.AliveCheck = p71
    end,
}).Default = _WallHack.Settings.AliveCheck
heatecxtniggd = Visuals2:CreateLabel({
    Text = 'Head Esp Settings',
})
Visuals2:AddToggle({
    Name = 'Enabled',
    Value = _WallHack.Visuals.ESPSettings.Enabled,
    Callback = function(p72, _)
        _WallHack.Visuals.ESPSettings.Enabled = p72
    end,
}).Default = _WallHack.Visuals.ESPSettings.Enabled
Visuals2:AddToggle({
    Name = 'Outline',
    Value = _WallHack.Visuals.ESPSettings.Outline,
    Callback = function(p73, _)
        _WallHack.Visuals.ESPSettings.Outline = p73
    end,
}).Default = _WallHack.Visuals.ESPSettings.Outline
Visuals2:AddToggle({
    Name = 'Display Distance',
    Value = _WallHack.Visuals.ESPSettings.DisplayDistance,
    Callback = function(p74, _)
        _WallHack.Visuals.ESPSettings.DisplayDistance = p74
    end,
}).Default = _WallHack.Visuals.ESPSettings.DisplayDistance
Visuals2:AddToggle({
    Name = 'Display Health',
    Value = _WallHack.Visuals.ESPSettings.DisplayHealth,
    Callback = function(p75, _)
        _WallHack.Visuals.ESPSettings.DisplayHealth = p75
    end,
}).Default = _WallHack.Visuals.ESPSettings.DisplayHealth
Visuals2:AddToggle({
    Name = 'Display Name',
    Value = _WallHack.Visuals.ESPSettings.DisplayName,
    Callback = function(p76, _)
        _WallHack.Visuals.ESPSettings.DisplayName = p76
    end,
}).Default = _WallHack.Visuals.ESPSettings.DisplayName
Visuals2:AddSlider({
    Name = 'Offset',
    Value = _WallHack.Visuals.ESPSettings.Offset,
    Callback = function(p77, _)
        _WallHack.Visuals.ESPSettings.Offset = p77
    end,
    Min = -30,
    Max = 30,
}).Default = _WallHack.Visuals.ESPSettings.Offset
Visuals2:AddColorpicker({
    Name = 'Text Color',
    Value = _WallHack.Visuals.ESPSettings.TextColor,
    Callback = function(p78, _)
        _WallHack.Visuals.ESPSettings.TextColor = p78
    end,
}).Default = _WallHack.Visuals.ESPSettings.TextColor
Visuals2:AddColorpicker({
    Name = 'Outline Color',
    Value = _WallHack.Visuals.ESPSettings.OutlineColor,
    Callback = function(p79, _)
        _WallHack.Visuals.ESPSettings.OutlineColor = p79
    end,
}).Default = _WallHack.Visuals.ESPSettings.OutlineColor
Visuals2:AddSlider({
    Name = 'Text Transparency',
    Value = _WallHack.Visuals.ESPSettings.TextTransparency,
    Callback = function(p80, _)
        _WallHack.Visuals.ESPSettings.TextTransparency = p80
    end,
    Min = 0,
    Max = 1,
    Decimals = 2,
}).Default = _WallHack.Visuals.ESPSettings.TextTransparency
Visuals2:AddSlider({
    Name = 'Text Size',
    Value = _WallHack.Visuals.ESPSettings.TextSize,
    Callback = function(p81, _)
        _WallHack.Visuals.ESPSettings.TextSize = p81
    end,
    Min = 8,
    Max = 24,
}).Default = _WallHack.Visuals.ESPSettings.TextSize
Visuals2:AddDropdown({
    Name = 'Text Font',
    Value = v68[_WallHack.Visuals.ESPSettings.TextFont + 1],
    Callback = function(p82, _)
        _WallHack.Visuals.ESPSettings.TextFont = Drawing.Fonts[p82]
    end,
    List = v68,
    Nothing = 'UI',
}).Default = v68[_WallHack.Visuals.ESPSettings.TextFont + 1]
heatecxtniggd2 = Visuals2:CreateLabel({
    Text = 'Box Esp Settings',
})
Visuals2:AddToggle({
    Name = 'Enabled',
    Value = _WallHack.Visuals.BoxSettings.Enabled,
    Callback = function(p83, _)
        _WallHack.Visuals.BoxSettings.Enabled = p83
    end,
}).Default = _WallHack.Visuals.BoxSettings.Enabled
Visuals2:AddSlider({
    Name = 'Transparency',
    Value = _WallHack.Visuals.BoxSettings.Transparency,
    Callback = function(p84, _)
        _WallHack.Visuals.BoxSettings.Transparency = p84
    end,
    Min = 0,
    Max = 1,
    Decimals = 2,
}).Default = _WallHack.Visuals.BoxSettings.Transparency
Visuals2:AddSlider({
    Name = 'Thickness',
    Value = _WallHack.Visuals.BoxSettings.Thickness,
    Callback = function(p85, _)
        _WallHack.Visuals.BoxSettings.Thickness = p85
    end,
    Min = 1,
    Max = 5,
}).Default = _WallHack.Visuals.BoxSettings.Thickness
Visuals2:AddSlider({
    Name = 'Scale Increase (For 3D)',
    Value = _WallHack.Visuals.BoxSettings.Increase,
    Callback = function(p86, _)
        _WallHack.Visuals.BoxSettings.Increase = p86
    end,
    Min = 1,
    Max = 5,
}).Default = _WallHack.Visuals.BoxSettings.Increase
Visuals2:AddColorpicker({
    Name = 'Color',
    Value = _WallHack.Visuals.BoxSettings.Color,
    Callback = function(p87, _)
        _WallHack.Visuals.BoxSettings.Color = p87
    end,
}).Default = _WallHack.Visuals.BoxSettings.Color
Visuals2:AddDropdown({
    Name = 'Type',
    Value = _WallHack.Visuals.BoxSettings.Type == 1 and '3D' or '2D',
    Callback = function(p88, _)
        _WallHack.Visuals.BoxSettings.Type = p88 == '3D' and 1 or 2
    end,
    List = {
        '3D',
        '2D',
    },
    Nothing = '3D',
}).Default = _WallHack.Visuals.BoxSettings.Type == 1 and '3D' or '2D'
Visuals2:AddToggle({
    Name = 'Filled (2D Square)',
    Value = _WallHack.Visuals.BoxSettings.Filled,
    Callback = function(p89, _)
        _WallHack.Visuals.BoxSettings.Filled = p89
    end,
}).Default = _WallHack.Visuals.BoxSettings.Filled
heatecxtniggd2324 = Visuals2:CreateLabel({
    Text = 'Chams Settings',
})
Visuals2:AddToggle({
    Name = 'Enabled',
    Value = _WallHack.Visuals.ChamsSettings.Enabled,
    Callback = function(p90, _)
        _WallHack.Visuals.ChamsSettings.Enabled = p90
    end,
}).Default = _WallHack.Visuals.ChamsSettings.Enabled
Visuals2:AddToggle({
    Name = 'Filled',
    Value = _WallHack.Visuals.ChamsSettings.Filled,
    Callback = function(p91, _)
        _WallHack.Visuals.ChamsSettings.Filled = p91
    end,
}).Default = _WallHack.Visuals.ChamsSettings.Filled
Visuals2:AddToggle({
    Name = 'Entire Body (For R15 Rigs)',
    Value = _WallHack.Visuals.ChamsSettings.EntireBody,
    Callback = function(p92, _)
        _WallHack.Visuals.ChamsSettings.EntireBody = p92
    end,
}).Default = _WallHack.Visuals.ChamsSettings.EntireBody
Visuals2:AddSlider({
    Name = 'Transparency',
    Value = _WallHack.Visuals.ChamsSettings.Transparency,
    Callback = function(p93, _)
        _WallHack.Visuals.ChamsSettings.Transparency = p93
    end,
    Min = 0,
    Max = 1,
    Decimals = 2,
}).Default = _WallHack.Visuals.ChamsSettings.Transparency
Visuals2:AddSlider({
    Name = 'Thickness',
    Value = _WallHack.Visuals.ChamsSettings.Thickness,
    Callback = function(p94, _)
        _WallHack.Visuals.ChamsSettings.Thickness = p94
    end,
    Min = 0,
    Max = 3,
}).Default = _WallHack.Visuals.ChamsSettings.Thickness
Visuals2:AddColorpicker({
    Name = 'Color',
    Value = _WallHack.Visuals.ChamsSettings.Color,
    Callback = function(p95, _)
        _WallHack.Visuals.ChamsSettings.Color = p95
    end,
}).Default = _WallHack.Visuals.ChamsSettings.Color
heatecdsh72324 = Visuals2:CreateLabel({
    Text = 'Tracer Settings',
})
Visuals2:AddToggle({
    Name = 'Enabled',
    Value = _WallHack.Visuals.TracersSettings.Enabled,
    Callback = function(p96, _)
        _WallHack.Visuals.TracersSettings.Enabled = p96
    end,
}).Default = _WallHack.Visuals.TracersSettings.Enabled
Visuals2:AddSlider({
    Name = 'Transparency',
    Value = _WallHack.Visuals.TracersSettings.Transparency,
    Callback = function(p97, _)
        _WallHack.Visuals.TracersSettings.Transparency = p97
    end,
    Min = 0,
    Max = 1,
    Decimals = 2,
}).Default = _WallHack.Visuals.TracersSettings.Transparency
Visuals2:AddSlider({
    Name = 'Thickness',
    Value = _WallHack.Visuals.TracersSettings.Thickness,
    Callback = function(p98, _)
        _WallHack.Visuals.TracersSettings.Thickness = p98
    end,
    Min = 1,
    Max = 5,
}).Default = _WallHack.Visuals.TracersSettings.Thickness
Visuals2:AddColorpicker({
    Name = 'Color',
    Value = _WallHack.Visuals.TracersSettings.Color,
    Callback = function(p99, _)
        _WallHack.Visuals.TracersSettings.Color = p99
    end,
}).Default = _WallHack.Visuals.TracersSettings.Color
Visuals2:AddDropdown({
    Name = 'Start Point',
    Value = u69[_WallHack.Visuals.TracersSettings.Type],
    Callback = function(p100, _)
        _WallHack.Visuals.TracersSettings.Type = table.find(u69, p100)
    end,
    List = u69,
    Nothing = 'Bottom',
}).Default = v68[_WallHack.Visuals.TracersSettings.Type + 1]
hea3224 = Visuals2:CreateLabel({
    Text = 'Head Dot Settings',
})
Visuals2:AddToggle({
    Name = 'Enabled',
    Value = _WallHack.Visuals.HeadDotSettings.Enabled,
    Callback = function(p101, _)
        _WallHack.Visuals.HeadDotSettings.Enabled = p101
    end,
}).Default = _WallHack.Visuals.HeadDotSettings.Enabled
Visuals2:AddToggle({
    Name = 'Filled',
    Value = _WallHack.Visuals.HeadDotSettings.Filled,
    Callback = function(p102, _)
        _WallHack.Visuals.HeadDotSettings.Filled = p102
    end,
}).Default = _WallHack.Visuals.HeadDotSettings.Filled
Visuals2:AddSlider({
    Name = 'Transparency',
    Value = _WallHack.Visuals.HeadDotSettings.Transparency,
    Callback = function(p103, _)
        _WallHack.Visuals.HeadDotSettings.Transparency = p103
    end,
    Min = 0,
    Max = 1,
    Decimals = 2,
}).Default = _WallHack.Visuals.HeadDotSettings.Transparency
Visuals2:AddSlider({
    Name = 'Thickness',
    Value = _WallHack.Visuals.HeadDotSettings.Thickness,
    Callback = function(p104, _)
        _WallHack.Visuals.HeadDotSettings.Thickness = p104
    end,
    Min = 1,
    Max = 5,
}).Default = _WallHack.Visuals.HeadDotSettings.Thickness
Visuals2:AddSlider({
    Name = 'Sides',
    Value = _WallHack.Visuals.HeadDotSettings.Sides,
    Callback = function(p105, _)
        _WallHack.Visuals.HeadDotSettings.Sides = p105
    end,
    Min = 3,
    Max = 60,
}).Default = _WallHack.Visuals.HeadDotSettings.Sides
Visuals2:AddColorpicker({
    Name = 'Color',
    Value = _WallHack.Visuals.HeadDotSettings.Color,
    Callback = function(p106, _)
        _WallHack.Visuals.HeadDotSettings.Color = p106
    end,
}).Default = _WallHack.Visuals.HeadDotSettings.Color
heatlsbar = Visuals2:CreateLabel({
    Text = 'Health Bar Settings',
})
Visuals2:AddToggle({
    Name = 'Enabled',
    Value = _WallHack.Visuals.HealthBarSettings.Enabled,
    Callback = function(p107, _)
        _WallHack.Visuals.HealthBarSettings.Enabled = p107
    end,
}).Default = _WallHack.Visuals.HealthBarSettings.Enabled
Visuals2:AddDropdown({
    Name = 'Position',
    Value = _WallHack.Visuals.HealthBarSettings.Type == 1 and 'Top' or _WallHack.Visuals.HealthBarSettings.Type == 2 and 'Bottom' or (_WallHack.Visuals.HealthBarSettings.Type == 3 and 'Left' or 'Right'),
    Callback = function(p108, _)
        _WallHack.Visuals.HealthBarSettings.Type = p108 == 'Top' and 1 or (p108 == 'Bottom' and 2 or (p108 == 'Left' and 3 or 4))
    end,
    List = {
        'Top',
        'Bottom',
        'Left',
        'Right',
    },
    Nothing = 'Left',
}).Default = _WallHack.Visuals.HealthBarSettings.Type == 1 and 'Top' or _WallHack.Visuals.HealthBarSettings.Type == 2 and 'Bottom' or (_WallHack.Visuals.HealthBarSettings.Type == 3 and 'Left' or 'Right')
Visuals2:AddSlider({
    Name = 'Transparency',
    Value = _WallHack.Visuals.HealthBarSettings.Transparency,
    Callback = function(p109, _)
        _WallHack.Visuals.HealthBarSettings.Transparency = p109
    end,
    Min = 0,
    Max = 1,
    Decimals = 2,
}).Default = _WallHack.Visuals.HealthBarSettings.Transparency
Visuals2:AddSlider({
    Name = 'Size',
    Value = _WallHack.Visuals.HealthBarSettings.Size,
    Callback = function(p110, _)
        _WallHack.Visuals.HealthBarSettings.Size = p110
    end,
    Min = 2,
    Max = 10,
}).Default = _WallHack.Visuals.HealthBarSettings.Size
Visuals2:AddSlider({
    Name = 'Blue',
    Value = _WallHack.Visuals.HealthBarSettings.Blue,
    Callback = function(p111, _)
        _WallHack.Visuals.HealthBarSettings.Blue = p111
    end,
    Min = 0,
    Max = 255,
}).Default = _WallHack.Visuals.HealthBarSettings.Blue
Visuals2:AddSlider({
    Name = 'Offset',
    Value = _WallHack.Visuals.HealthBarSettings.Offset,
    Callback = function(p112, _)
        _WallHack.Visuals.HealthBarSettings.Offset = p112
    end,
    Min = -30,
    Max = 30,
}).Default = _WallHack.Visuals.HealthBarSettings.Offset
Visuals2:AddColorpicker({
    Name = 'Outline Color',
    Value = _WallHack.Visuals.HealthBarSettings.OutlineColor,
    Callback = function(p113, _)
        _WallHack.Visuals.HealthBarSettings.OutlineColor = p113
    end,
}).Default = _WallHack.Visuals.HealthBarSettings.OutlineColor

loadstring(game:HttpGet('https://raw.githubusercontent.com/Iratethisname10/Iy-plus/main/aimbotLibrary.lua'))()

local _Aimbot = getgenv().Aimbot
local _Settings = _Aimbot.Settings
local _FOVSettings = _Aimbot.FOVSettings
local _ = _Aimbot.Functions
local v117 = {
    'Head',
    'HumanoidRootPart',
    'Torso',
    'Left Arm',
    'Right Arm',
    'Left Leg',
    'Right Leg',
    'LeftHand',
    'RightHand',
    'LeftLowerArm',
    'RightLowerArm',
    'LeftUpperArm',
    'RightUpperArm',
    'LeftFoot',
    'LeftLowerLeg',
    'UpperTorso',
    'LeftUpperLeg',
    'RightFoot',
    'RightLowerLeg',
    'LowerTorso',
    'RightUpperLeg',
}

Aiming1:AddToggle({
    Name = 'Enabled',
    Value = _Settings.Disabled,
    Keybind = {
        Flag = 'aimbotyesyteys',
        Mode = 'Toggle',
    },
    Callback = function(p118, _)
        _Settings.Enabled = p118
    end,
}).Default = _Settings.Disabled
aimbotdevudera = Aiming1:CreateLabel({
    Text = 'Aim Settings',
})
Aiming1:AddToggle({
    Name = 'Toggle mode',
    Value = _Settings.Toggle,
    Callback = function(p119, _)
        _Settings.Toggle = p119
    end,
}).Default = _Settings.Toggle
_Settings.LockPart = v117[1]
Aiming1:AddDropdown({
    Name = 'Lock Part',
    Value = v117[1],
    Callback = function(p120, _)
        _Settings.LockPart = p120
    end,
    List = v117,
    Nothing = 'Head',
}).Default = v117[1]
Aiming1:AddTextbox({
    Name = 'Aim Key',
    Value = _Settings.TriggerKey,
    Callback = function(p121, _)
        _Settings.TriggerKey = p121
    end,
}).Default = _Settings.TriggerKey
Aiming1:AddSlider({
    Name = 'Smoothness',
    Value = _Settings.Sensitivity,
    Callback = function(p122, _)
        _Settings.Sensitivity = p122
    end,
    Min = 0,
    Max = 1,
    Decimals = 2,
}).Default = _Settings.Sensitivity
Aiming1:AddToggle({
    Name = 'Team Check',
    Value = _Settings.TeamCheck,
    Callback = function(p123, _)
        _Settings.TeamCheck = p123
    end,
}).Default = _Settings.TeamCheck
Aiming1:AddToggle({
    Name = 'Wall Check',
    Value = _Settings.WallCheck,
    Callback = function(p124, _)
        _Settings.WallCheck = p124
    end,
}).Default = _Settings.WallCheck
Aiming1:AddToggle({
    Name = 'Alive Check',
    Value = _Settings.AliveCheck,
    Callback = function(p125, _)
        _Settings.AliveCheck = p125
    end,
}).Default = _Settings.AliveCheck
aimbotdevuder2 = Aiming1:CreateLabel({
    Text = 'Misc',
})
Aiming1:AddToggle({
    Name = 'Third Person Mode',
    Value = _Settings.ThirdPerson,
    Callback = function(p126, _)
        _Settings.ThirdPerson = p126
    end,
}).Default = _Settings.ThirdPerson
Aiming1:AddSlider({
    Name = 'Sensitivity',
    Value = _Settings.ThirdPersonSensitivity,
    Callback = function(p127, _)
        _Settings.ThirdPersonSensitivity = p127
    end,
    Min = 0.1,
    Max = 1.5,
    Decimals = 2,
}).Default = _Settings.ThirdPersonSensitivity
fovcircleyes = Aiming1:CreateLabel({
    Text = 'FOV Circle Settings',
})
Aiming1:AddToggle({
    Name = 'Fov Circle',
    Value = _FOVSettings.Enabled,
    Callback = function(p128, _)
        _FOVSettings.Enabled = p128
    end,
}).Default = _FOVSettings.Enabled
Aiming1:AddToggle({
    Name = 'Visible',
    Value = _FOVSettings.Visible,
    Callback = function(p129, _)
        _FOVSettings.Visible = p129
    end,
}).Default = _FOVSettings.Visible
Aiming1:AddSlider({
    Name = 'Size',
    Value = _FOVSettings.Amount,
    Callback = function(p130, _)
        _FOVSettings.Amount = p130
    end,
    Min = 10,
    Max = 300,
}).Default = _FOVSettings.Amount
Aiming1:AddToggle({
    Name = 'Filled',
    Value = _FOVSettings.Filled,
    Callback = function(p131, _)
        _FOVSettings.Filled = p131
    end,
}).Default = _FOVSettings.Filled
Aiming1:AddSlider({
    Name = 'Transparency',
    Value = _FOVSettings.Transparency,
    Callback = function(p132, _)
        _FOVSettings.Transparency = p132
    end,
    Min = 0,
    Max = 1,
    Decimal = 1,
}).Default = _FOVSettings.Transparency
Aiming1:AddSlider({
    Name = 'Sides',
    Value = _FOVSettings.Sides,
    Callback = function(p133, _)
        _FOVSettings.Sides = p133
    end,
    Min = 3,
    Max = 60,
}).Default = _FOVSettings.Sides
Aiming1:AddSlider({
    Name = 'Thickness',
    Value = _FOVSettings.Thickness,
    Callback = function(p134, _)
        _FOVSettings.Thickness = p134
    end,
    Min = 1,
    Max = 50,
}).Default = _FOVSettings.Thickness
Aiming1:AddColorPicker({
    Name = 'Color',
    Value = _FOVSettings.Color,
    Callback = function(p135, _)
        _FOVSettings.Color = p135
    end,
}).Default = _FOVSettings.Color
Aiming1:AddColorPicker({
    Name = 'Locked Color',
    Value = _FOVSettings.LockedColor,
    Callback = function(p136, _)
        _FOVSettings.LockedColor = p136
    end,
}).Default = _FOVSettings.LockedColor
owner = Credits1:CreateLabel({
    Text = 'al3x#7777 / Creator of Pandora',
})
vo = Credits1:CreateLabel({
    Text = 'Vo#1092 / BIG Helper.',
})
gunna = Credits1:CreateLabel({
    Text = 'gunna#5096 / Bug Fixer.',
})
unknown = Credits2:CreateLabel({
    Text = 'pussyking#0001',
})
versionshit = Credits3:CreateLabel({
    Text = 'Script Version: ' .. v7,
})
yourfuckingexecutor = Credits3:CreateLabel({
    Text = 'Your Executor: ' .. identifyexecutor(),
})

v4:SetWatermarkVisibility(true)
v4:SetWatermark('Pandora.cc')
_Notify({
    Title = 'Pandora.cc   |   v' .. v7,
    Description = 'loaded in ' .. tick() - v1 .. ' seconds',
    Duration = 4,
})

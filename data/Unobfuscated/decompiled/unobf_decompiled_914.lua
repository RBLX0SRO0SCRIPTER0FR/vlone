
local _ReplicatedStorage = game:GetService('ReplicatedStorage')

game:GetService('ReplicatedFirst')

local _Players = game:GetService('Players')

game:GetService('Debris')
game:GetService('TweenService')
game:GetService('UserInputService')

local u3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BlizTBr/scripts/main/Orion%20X'))()
local _RunService = game:GetService('RunService')

if not (syn and syn.request or (http and http.request or (http_request or fluxus and fluxus.request))) then
    local _ = request
end

local _Workspace = game:GetService('Workspace')
local _CurrentCamera = workspace.CurrentCamera
local u7 = Vector3.new(0, -1, 0)
local u8 = nil

tick()

local u9 = RaycastParams.new()
local u10 = Vector3.new(nil, nil, nil)
local u11 = nil
local u12 = nil
local _CharacterEvents = _ReplicatedStorage:WaitForChild('CharacterEvents')
local _LocalPlayer = _Players.LocalPlayer
local _Character = _LocalPlayer.Character
local v16 = _Character
local u17 = _Character.WaitForChild(v16, 'HumanoidRootPart')
local _Name = _LocalPlayer.Name
local _ = workspace:WaitForChild(_Name .. 'SpawnedInToys')
local v19 = _LocalPlayer

_LocalPlayer.GetMouse(v19)

local v20 = _Character
local u21 = _Character.WaitForChild(v20, 'Humanoid')
local _ = _ReplicatedStorage:WaitForChild('MenuToys'):WaitForChild('SpawnToyRemoteFunction')
local _ = _ReplicatedStorage:WaitForChild('MenuToys'):WaitForChild('DestroyToy')

_ReplicatedStorage:WaitForChild('GrabEvents'):WaitForChild('CreateGrabLine')
_ReplicatedStorage:WaitForChild('GrabEvents'):WaitForChild('DestroyGrabLine')
_ReplicatedStorage:WaitForChild('GrabEvents'):WaitForChild('SetNetworkOwner')
_ReplicatedStorage:WaitForChild('GrabEvents'):WaitForChild('ExtendGrabLine')

local _Struggle = _CharacterEvents:WaitForChild('Struggle')

_G.SuperStrength = nil
_G.AntiGrab = nil
_G.AntiExplosion = nil
_G.AntiBurn = nil
_G.KickAttacker = nil
_G.AutoAttacker = nil
_G.KillAttacker = nil
_G.Poison_Grab = nil
_G.KickGrab = nil
_G.PaintGrab = nil
_G.MasslessGrab = nil
_G.BlobmanSpeed = nil
_G.BlobAntiE = nil
_G.Burn_Grab = nil
_G.Radioactive_Grab = nil
_G.Kill_Grab = nil
_G.WalkSpeed = nil
_G.InfiniteJump = nil
_G.Teleport = nil
_G.KickAura = nil
_G.FlingAura = nil
_G.BurnAura = nil
_G.AttractionAura = nil
_G.KillAura = nil
_G.PaintAura = nil
_G.WalkspeedAura = nil
_G.PoisionAura = nil

local u23 = nil
local u24 = nil
local u25 = 30

getgenv().Multiplier = 0.5
_G.Strength = nil
_G.WalkA = nil
_G.Jpower = nil
_G.BSpeed = nil

(function()
    local _ExtinguishPart = _Workspace.Map.Hole.PoisonBigHole.ExtinguishPart

    _ExtinguishPart.Size = Vector3.new(0.5, 0.5, 0.5)
    _ExtinguishPart.Transparency = 1
    _ExtinguishPart.Tex.Transparency = 1

    local function v53()
        local u27 = {
            'Head',
            'Torso',
            'Left Leg',
            'Right Leg',
        }

        local function u39()
            local _huge = math.huge
            local v29 = _Players
            local v30, v31, v32 = pairs(v29:GetPlayers())
            local v33 = nil

            while true do
                local v34

                v32, v34 = v30(v31, v32)

                if v32 == nil then
                    break
                end
                if v34.Name ~= _LocalPlayer.Name and (v34.Character and (_LocalPlayer and (_LocalPlayer.Character and _LocalPlayer.Character.HumanoidRootPart))) then
                    local _Position = _LocalPlayer.Character.HumanoidRootPart.Position
                    local _HumanoidRootPart = v34.Character:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart then
                        local _, v37 = _CurrentCamera:WorldToScreenPoint(_HumanoidRootPart.Position)

                        if v37 then
                            local _magnitude = (_Position - _HumanoidRootPart.Position).magnitude

                            if _magnitude < _huge then
                                v33 = v34
                                _huge = _magnitude
                            end
                        end
                    end
                end
            end

            return v33
        end

        local u40 = nil
        local u41 = nil
        local u42 = nil
        local u43 = nil

        _RunService.RenderStepped:Connect(function()
            u40 = u39()
        end)

        local function u47(p44, p45, p46)
            return (p45 - p44).Unit * p46
        end

        local u48 = nil

        u48 = hookmetamethod(game, '__namecall', function(...)
            local v49 = {...}
            local v50 = v49[1]
            local v51 = getnamecallmethod()

            if v50 == workspace and (not checkcaller() and (v51 == 'Raycast' and (u40 and (u40.Character and (u40.Character.HumanoidRootPart and (_LocalPlayer.Character.HumanoidRootPart and (u40.Character.Humanoid and (u40.Character.Humanoid.Health > 0 and (not u40.InPlot.Value and u24))))))))) then
                local _magnitude2 = (_LocalPlayer.Character.HumanoidRootPart.Position - u40.Character.HumanoidRootPart.Position).magnitude

                u41 = math.random(1, #u27)
                u42 = u27[u41]
                u43 = u40.Character[u42]

                if _magnitude2 <= u25 and u43 then
                    v49[3] = u47(v49[2], u40.Character[u42].Position, 1000)
                    v49[4] = RaycastParams.new()
                    v49[4].FilterDescendantsInstances = {
                        u40.Character,
                    }
                    v49[4].FilterType = Enum.RaycastFilterType.Include
                    u41 = nil
                    u42 = nil
                    u43 = nil
                end
            end

            return u48(unpack(v49))
        end)
    end

    local v54 = u3:MakeWindow({
        Name = 'locker nigger',
        HidePremium = false,
        SaveConfig = true,
        IntroEnabled = true,
        IntroText = 'Get a bitch and touch grass dumbass',
        IntroIcon = 'rbxassetid://120127108614511',
        ConfigFolder = 'LockerFolder',
    })
    local v55 = v54:MakeTab({
        Name = 'Aim',
        PremiumOnly = false,
    })

    v55:AddSlider({
        Name = 'Reach Silent Aim',
        Min = 0,
        Max = 50,
        Default = 30,
        Callback = function(p56)
            u25 = p56
        end,
    })
    v55:AddToggle({
        Name = 'Silent Aim',
        Default = false,
        Callback = function(p57)
            u24 = p57
        end,
    })
    v53()
    v54:MakeTab({
        Name = 'Autos',
        PremiumOnly = false,
    }):AddToggle({
        Name = 'Auto Clutch',
        Default = false,
        Callback = function(p58)
            u23 = p58
        end,
    })
    u3:Init()
end)()


game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()

local _Value = game:GetService('ReplicatedStorage').GameData.LatestRoom.Value
local v2 = _Value - 1
local v3 = v2 - 1
local v4 = v3 - 1
local v5 = v4 - 1

firesignal(game.ReplicatedStorage.EntityInfo.UseEventModule.OnClientEvent, 'shatter', workspace.CurrentRooms[_Value])
firesignal(game.ReplicatedStorage.EntityInfo.UseEventModule.OnClientEvent, 'shatter', workspace.CurrentRooms[v2])
firesignal(game.ReplicatedStorage.EntityInfo.UseEventModule.OnClientEvent, 'shatter', workspace.CurrentRooms[v3])
firesignal(game.ReplicatedStorage.EntityInfo.UseEventModule.OnClientEvent, 'shatter', workspace.CurrentRooms[v4])
firesignal(game.ReplicatedStorage.EntityInfo.UseEventModule.OnClientEvent, 'shatter', workspace.CurrentRooms[v5])

local _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue = ({
    Functions = loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua'))(),
}).Functions.LoadCustomInstance('https://github.com/PABMAXICHAC/doors-monsters-models/blob/main/Silence_v2.rbxm?raw=true')
local _LocalPlayer = game.Players.LocalPlayer;

(_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')

if typeof(_httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue) == 'Instance' and _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue.ClassName == 'Model' then
    _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue.PrimaryPart = _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue.PrimaryPart or _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue:FindFirstChildWhichIsA('BasePart')

    if _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue.PrimaryPart then
        _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue.PrimaryPart.Position = game:GetService('Workspace').CurrentRooms[_Value].Parts.Floor.Position
        _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue.PrimaryPart.Position = _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue.PrimaryPart.Position + Vector3.new(0, 14, 0)
        _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue.Parent = game.Workspace
        _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue.PrimaryPart.Anchored = true

        if _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue.Name then
            _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue.Name = 'Silence'
        end

        _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue:SetAttribute('IsCustomEntity', true)
        _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainSilence_v2rbxmrawtrue:SetAttribute('NoAI', false)
    end
end

local _LocalPlayer2 = game.Players.LocalPlayer
local _Humanoid = (_LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()):WaitForChild('Humanoid')

local function v10()
    return _Humanoid.WalkSpeed == 15
end

local _Value2 = game.ReplicatedStorage.GameData.LatestRoom.Value

while true do
    if true then
        if game:GetService('Workspace').Silence.Silence_Model then
            break
        end
    end
    if v10() then
        if game.Players.LocalPlayer.Character:FindFirstChild('Crucifix') then
            local _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue = ({
                DefaultConfig = loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors%20Entity%20Spawner/DefaultConfig.lua'))(),
                Functions = loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua'))(),
            }).Functions.LoadCustomInstance('https://github.com/PABMAXICHAC/doors-monsters-models/blob/main/pentafix.rbxm?raw=true')

            _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue.Parent = game.Workspace

            if typeof(_httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue) == 'Instance' and _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue.ClassName == 'Model' then
                _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue:MoveTo(game.workspace.Silence.Silence_Model.CFrame.Position - Vector3.new(0, 13, 0))

                local v13 = next
                local v14, v15 = _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue:GetDescendants()

                while true do
                    local v16

                    v15, v16 = v13(v14, v15)

                    if v15 == nil then
                        break
                    end
                    if v16.Name == 'BeamChain' and v16.ClassName == 'Beam' then
                        v16:Destroy()
                    end
                end

                local v17 = game.Players.LocalPlayer.Character.Crucifix.Handle:Clone()

                v17.Name = 'cruxy1'
                v17.Parent = game.Workspace
                v17.Anchored = true
                v17.Material = Enum.Material.Neon
                v17.Color = Color3.fromRGB(119, 255, 238)

                game.Players.LocalPlayer.Character.Crucifix:Destroy()
                wait(1)

                local _TweenService = game:GetService('TweenService')

                coroutine.wrap(function()
                    local _TweenService2 = game:GetService('TweenService')
                    local u20 = 1.2
                    local v21 = TweenInfo.new(u20, Enum.EasingStyle.Linear)
                    local u22 = _TweenService2:Create(game.Workspace.Pentagram.RingAddon, v21, {
                        CFrame = game.Workspace.Pentagram.RingAddon.CFrame * CFrame.Angles(0, math.rad(120), 0),
                    })
                    local u23 = _TweenService2:Create(game.Workspace.Pentagram.Circle, v21, {
                        CFrame = game.Workspace.Pentagram.Circle.CFrame * CFrame.Angles(0, math.rad(120), 0),
                    })
                    local u24 = _TweenService2:Create(game.Workspace.Pentagram.RingAddon, v21, {
                        CFrame = game.Workspace.Pentagram.RingAddon.CFrame * CFrame.Angles(0, math.rad(240), 0),
                    })
                    local u25 = _TweenService2:Create(game.Workspace.Pentagram.Circle, v21, {
                        CFrame = game.Workspace.Pentagram.Circle.CFrame * CFrame.Angles(0, math.rad(240), 0),
                    })
                    local u26 = _TweenService2:Create(game.Workspace.Pentagram.RingAddon, v21, {
                        CFrame = game.Workspace.Pentagram.RingAddon.CFrame * CFrame.Angles(0, math.rad(360), 0),
                    })
                    local u27 = _TweenService2:Create(game.Workspace.Pentagram.Circle, v21, {
                        CFrame = game.Workspace.Pentagram.Circle.CFrame * CFrame.Angles(0, math.rad(360), 0),
                    })

                    wait(3)

                    local v28 = u22

                    u22.Play(v28)

                    local v29 = u23

                    u23.Play(v29)
                    u22.Completed:Connect(function()
                        u20 = 0.1

                        u24:Play()
                    end)
                    u24.Completed:Connect(function()
                        u26:Play()
                    end)
                    u26.Completed:Connect(function()
                        u22:Play()
                    end)
                    u23.Completed:Connect(function()
                        u25:Play()
                    end)
                    u25.Completed:Connect(function()
                        u27:Play()
                    end)
                    u27.Completed:Connect(function()
                        u23:Play()
                    end)
                end)()

                local _Silence_Model = game.Workspace.Silence.Silence_Model
                local v31 = {
                    Position = game.workspace.Silence.Silence_Model.CFrame.Position - Vector3.new(0, 14, 0),
                }

                ({}).Volume = 0

                TweenInfo.new(2)

                local v32 = {
                    Position = _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue.Entity.Position,
                    Anchored = true,
                }

                game.Workspace.Silence.Silence_Model.Scream.Volume = 1

                _TweenService:Create(v17, TweenInfo.new(5), v32)

                local v33 = _TweenService:Create(game.Workspace.Silence.Silence_Model.Scream, TweenInfo.new(3.1), {Volume = 0})

                game.Workspace.Silence.Silence_Model.Scream.SoundId = 'rbxassetid://9114572377'
                game.Workspace.Silence.Silence_Model.Scream.PlaybackSpeed = 0.3

                game.Workspace.Silence.Silence_Model.Scream:Play()
                wait(2.5)
                v33:Play()
                _TweenService:Create(_Silence_Model, TweenInfo.new(0.2), v31):Play()
                wait(0.15)

                game.Workspace.Silence.Silence_Model.Footsteps.SoundId = 'rbxassetid://5579533230'
                game.Workspace.Silence.Silence_Model.Footsteps.Volume = 1
                game.Workspace.Silence.Silence_Model.Footsteps.PlaybackSpeed = 0.3

                game.Workspace.Silence.Silence_Model.Footsteps:Play();

                ({}).Transparency = 1

                wait(2)
                game.Workspace.Silence.Silence_Model.Footsteps:Stop()
                wait(1)

                game.Workspace.Silence.Silence_Model.Attachment.ParticleEmitter.Enabled = false

                wait(0.3)
                game.Workspace.Silence:Destroy()
                _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue:Destroy()
                v17:Destroy()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                    Title = 'You shush',
                    Desc = 'Shut the hell up.',
                    Reason = 'Used Crucifix on Silence.',
                    Image = 'rbxassetid://11830081802',
                })

                break
            end
        end

        require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption('I must crouch.', true)

        game.Players.LocalPlayer.Character.Humanoid.Health = game.Players.LocalPlayer.Character.Humanoid.Health - 10
    end
    if _Value2 ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
        game:GetService('Workspace').Silence:Destroy()

        break
    end

    wait(1)
end

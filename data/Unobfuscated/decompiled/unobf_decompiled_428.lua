
loadstring(game:HttpGet('https://raw.githubusercontent.com/7GrandDadPGN/VapeV4ForRoblox/main/CustomModules/6872274481.lua'))()

local _GuiLibrary = shared.GuiLibrary
local _Players = game:GetService('Players')

game:GetService('TextService')
game:GetService('ReplicatedStorage')

local _LocalPlayer = _Players.LocalPlayer
local _Workspace = game:GetService('Workspace')

game:GetService('Lighting')

local _ = _Workspace.CurrentCamera
local _ = shared.VapeTargetInfo

game:GetService('UserInputService')
_LocalPlayer:GetMouse()
game:GetService('CollectionService')

local _ = shared.vapeentity
local _ = shared.vapewhitelist

if not (syn and syn.queue_on_teleport) then
    local _ = queue_on_teleport or fluxus and fluxus.queue_on_teleport
end

local _ = syn and syn.request or http and http.request or (http_request or fluxus and fluxus.request or (request or function(p5)
    if p5.Method ~= 'GET' then
        return {
            Body = 'bad exploit',
            Headers = {},
            StatusCode = 404,
        }
    end

    local v6 = {
        Body = game:HttpGet(p5.Url, true),
        Headers = {},
        StatusCode = 200,
    }

    return v6
end))
local _ = getsynasset or getcustomasset

tick()

local _ = isnetworkowner
local u16 = {
    RenderStepTable = {},
    StepTable = {},
    HeartTable = {},
    BindToRenderStep = function(_, p7, _, p8)
        if u16.RenderStepTable[p7] == nil then
            u16.RenderStepTable[p7] = game:GetService('RunService').RenderStepped:Connect(p8)
        end
    end,
    UnbindFromRenderStep = function(_, p9)
        if u16.RenderStepTable[p9] then
            u16.RenderStepTable[p9]:Disconnect()

            u16.RenderStepTable[p9] = nil
        end
    end,
    BindToStepped = function(_, p10, _, p11)
        if u16.StepTable[p10] == nil then
            u16.StepTable[p10] = game:GetService('RunService').Stepped:Connect(p11)
        end
    end,
    UnbindFromStepped = function(_, p12)
        if u16.StepTable[p12] then
            u16.StepTable[p12]:Disconnect()

            u16.StepTable[p12] = nil
        end
    end,
    BindToHeartbeat = function(_, p13, _, p14)
        if u16.HeartTable[p13] == nil then
            u16.HeartTable[p13] = game:GetService('RunService').Heartbeat:Connect(p14)
        end
    end,
    UnbindFromHeartbeat = function(_, p15)
        if u16.HeartTable[p15] then
            u16.HeartTable[p15]:Disconnect()

            u16.HeartTable[p15] = nil
        end
    end,
}

local function v18(p17)
    p17()
end
local function u25(p19, p20, p21)
    local v24, v24 = pcall(function()
        local v22 = _GuiLibrary.CreateNotification(p19, p20, p21, 'assets/WarningNotification.png')

        v22.Frame.Frame.ImageColor3 = Color3.fromRGB(236, 129, 44)

        return v22
    end)

    return v24
end

u25('KoolAid', 'Loaded!', 6)
v18(function()
    local u26 = false
    local u27 = {Value = 0.01}
    local u28 = {Value = 1}
    local u29 = {Enabled = true}

    ({}).Enabled = false

    local v31 = {
        Name = 'Flashing Head',
        HoverText = 'fixed by \u{4e43}34#0001, originally made by stavexploitz',
        Function = function(p30)
            u26 = p30

            if u26 then
                task.spawn(function()
                    repeat
                        game.Players.LocalPlayer.Character.Head.Transparency = 0

                        wait(u27.Value)

                        game.Players.LocalPlayer.Character.Head.Transparency = u28.Value

                        wait(u27.Value)
                    until not u26
                end)
            else
                u25('Vape', 'Finished flashing head show!', 2)

                game.Players.LocalPlayer.Character.Head.Transparency = 0

                if u29.Enabled then
                    game.Players.LocalPlayer.Character.Head.Transparency = 1
                end
            end
        end,
    }
    local v32 = _GuiLibrary.ObjectsThatCanBeSaved.WorldWindow.Api.CreateOptionsButton(v31)

    u27 = v32.CreateSlider({
        Name = 'Timer',
        Min = 0.01,
        Max = 1,
        Function = function(_) end,
        Default = 0.01,
    })
    u28 = v32.CreateSlider({
        Name = 'Transparency',
        Min = 0,
        Max = 1,
        Function = function(_) end,
        Default = 1,
    })
    u29 = v32.CreateToggle({
        Name = 'Headless',
        Function = function() end,
    })
end)
v18(function()
    local u33 = false
    local u34 = {Value = 1}

    ({}).Value = 0

    local u35 = {Enabled = false}
    local v37 = {
        Name = 'BetterFlight',
        HoverText = 'credits to \u{4e43}34#0001 for making this better',
        Function = function(p36)
            u33 = p36

            if u33 then
                _Workspace.Gravity = 0.1

                task.wait(u34.Value)
                u35.ToggleButton(false)
            else
                _Workspace.Gravity = 192.6
            end
        end,
    }

    u35 = _GuiLibrary.ObjectsThatCanBeSaved.BlatantWindow.Api.CreateOptionsButton(v37)
    u34 = u35.CreateSlider({
        Name = 'Fly Duration',
        Min = 1,
        Max = 1,
        Function = function(_) end,
        Default = 0.4,
    })
end)
v18(function()
    local u38 = {Value = 360}

    ({}).Enabled = false

    local v40 = {
        Name = 'FPS unlock',
        HoverText = 'unlocks fps',
        Function = function(p39)
            if p39 then
                setfpscap(u38.Value)
            else
                setfpscap(60)
            end
        end,
    }

    u38 = _GuiLibrary.ObjectsThatCanBeSaved.WorldWindow.Api.CreateOptionsButton(v40).CreateSlider({
        Name = 'FPS',
        Min = 0,
        Max = 360,
        Function = function(_) end,
        Default = 0,
    })
end)
v18(function()
    local u41 = {Value = 9000000000}

    ({}).Enabled = false

    local v43 = {
        Name = 'InfiniteCamera',
        HoverText = 'cool camera zoom',
        Function = function(p42)
            if p42 then
                _LocalPlayer.CameraMaxZoomDistance = u41.Value
            else
                _LocalPlayer.CameraMaxZoomDistance = 13
            end
        end,
    }

    u41 = _GuiLibrary.ObjectsThatCanBeSaved.WorldWindow.Api.CreateOptionsButton(v43).CreateSlider({
        Name = 'Zoom',
        Min = 0,
        Max = 9000000000,
        Function = function(_) end,
        Default = 9000000000,
    })
end)
v18(function()
    local u44 = {Value = 500}

    ({}).Enabled = false

    local v46 = {
        Name = 'ChatAngle',
        HoverText = 'Changes the chat angle',
        Function = function(p45)
            if p45 then
                game:GetService('StarterGui'):SetCore('ChatWindowPosition', UDim2.new(0, 0, 0, u44.Value))
            else
                game:GetService('StarterGui'):SetCore('ChatWindowPosition', UDim2.new(0, 0, 0, 0))
            end
        end,
    }

    u44 = _GuiLibrary.ObjectsThatCanBeSaved.UtilityWindow.Api.CreateOptionsButton(v46).CreateSlider({
        Name = 'Angle',
        Min = 0,
        Max = 500,
        Function = function(_) end,
        Default = 500,
    })
end)
v18(function()
    local u47 = {Value = 500}

    ({}).Enabled = false

    local v49 = {
        Name = 'SpeedFall',
        HoverText = 'Makes you fall faster & its customizable',
        Function = function(p48)
            if p48 then
                _Workspace.Gravity = u47.Value
            else
                _Workspace.Gravity = 196.2
            end
        end,
    }

    u47 = _GuiLibrary.ObjectsThatCanBeSaved.UtilityWindow.Api.CreateOptionsButton(v49).CreateSlider({
        Name = 'Gravity',
        Min = 200,
        Max = 1000,
        Function = function(_) end,
        Default = 500,
    })
end)
v18(function()
    local u50 = {Value = 5}
    local u51 = {Value = 3}
    local u52 = {Value = 5}
    local u53 = {Enabled = false}
    local v55 = {
        Name = 'KoolAid LongVamp',
        HoverText = "Don't spam or else you'll lagback! - Made by StavExploitz",
        Function = function(p54)
            if p54 then
                _Workspace.Gravity = u50.Value

                _LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)

                _LocalPlayer.Character.HumanoidRootPart.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, u51, 0)

                wait(u52.Value)
                u53.ToggleButton(false)
            else
                _Workspace.Gravity = 196.2
            end
        end,
    }

    u53 = _GuiLibrary.ObjectsThatCanBeSaved.UtilityWindow.Api.CreateOptionsButton(v55)
    u50 = u53.CreateSlider({
        Name = 'Gravity',
        Min = 0,
        Max = 5,
        Function = function(_) end,
        Default = 3,
    })
    u51 = u53.CreateSlider({
        Name = 'Distance',
        Min = 0,
        Max = 10,
        Function = function(_) end,
        Default = 5,
    })
    u52 = u53.CreateSlider({
        Name = 'Delay',
        Min = 0,
        Max = 5,
        Function = function(_) end,
        Default = 3,
    })
end)
v18(function()
    local u56 = {Value = 20}
    local u57 = {Value = 360}
    local u58 = {Value = 1}
    local u59 = {Enabled = false}
    local v61 = {
        Name = 'LagExploit',
        HoverText = 'literally lags you',
        Function = function(p60)
            if p60 then
                task.spawn(function()
                    repeat
                        setfpscap(u57.Value)
                        task.wait(u58.Value)
                        setfpscap(u56.Value)
                        task.wait(u58.Value)
                        setfpscap(u57.Value)
                    until not u59.Enabled
                end)
            else
                setfpscap(60)
            end
        end,
    }

    u59 = _GuiLibrary.ObjectsThatCanBeSaved.WorldWindow.Api.CreateOptionsButton(v61)
    u58 = u59.CreateSlider({
        Name = 'Delay',
        Min = 0.01,
        Max = 0.5,
        Function = function(_) end,
        Default = 0.05,
    })
    u56 = u59.CreateSlider({
        Name = 'FPSLag',
        Min = 5,
        Max = 30,
        Function = function(_) end,
        Default = 23,
    })
    u57 = u59.CreateSlider({
        Name = 'HighFPS',
        Min = 60,
        Max = 360,
        Function = function(_) end,
        Default = 360,
    })
end)
v18(function()
    local u62 = {Enabled = false}
    local u63 = {Value = 32}
    local u64 = {Value = 23}
    local u65 = {Value = 3}
    local u66 = {Value = 5}
    local v68 = {
        Name = 'Heatseeker',
        HoverText = 'turn off vape speed/better heatseeker',
        Function = function(p67)
            if p67 then
                task.spawn(function()
                    u25('Vape', 'heatseeker ig', 2)

                    repeat
                        _LocalPlayer.Character.Humanoid.WalkSpeed = u63.Value

                        wait(u65.Value)

                        _LocalPlayer.Character.Humanoid.WalkSpeed = u64.Value

                        wait(u66.Value)
                    until not u62.Enabled

                    _LocalPlayer.Character.Humanoid.Walkspeed = 16
                end)
            else
                _LocalPlayer.Character.Humanoid.Walkspeed = 16
            end
        end,
    }

    u62 = _GuiLibrary.ObjectsThatCanBeSaved.BlatantWindow.Api.CreateOptionsButton(v68)
    u63 = u62.CreateSlider({
        Name = 'Speed',
        Min = 32,
        Max = 100,
        Function = function(_) end,
        Default = 80,
    })
    u64 = u62.CreateSlider({
        Name = 'Cooldown Speed',
        Min = 16,
        Max = 23,
        Function = function(_) end,
        Default = 23,
    })
    u65 = u62.CreateSlider({
        Name = 'Delay',
        Min = 0.01,
        Max = 0.5,
        Function = function(_) end,
        Default = 0.05,
    })
    u66 = u62.CreateSlider({
        Name = 'After boost wait',
        Min = 1,
        Max = 5,
        Function = function(_) end,
        Default = 1,
    })
end)
v18(function()
    local u69 = {Enabled = false}
    local u70 = {Value = 3}
    local v72 = {
        Name = 'FunneGravityFlie',
        HoverText = 'cool gravityflie',
        Function = function(p71)
            if p71 then
                u25('Vape', 'Max 2.5 secs', 2.5)

                _Workspace.Gravity = u70.Value

                wait(2.5)
                u69.ToggleButton(false)
            else
                _Workspace.Gravity = 196.2
            end
        end,
    }

    u69 = _GuiLibrary.ObjectsThatCanBeSaved.BlatantWindow.Api.CreateOptionsButton(v72)
    u70 = u69.CreateSlider({
        Name = 'Gravity',
        Min = 0.1,
        Max = 5,
        Function = function(_) end,
        Default = 0.05,
    })
end)
v18(function()
    ({}).Enabled = false

    local u73 = {Value = 24}
    local v75 = {
        Name = 'Time Changer',
        HoverText = 'Changes the time',
        Function = function(p74)
            if p74 then
                game:GetService('Lighting').TimeOfDay = u73.Value
            else
                game:GetService('Lighting').TimeOfDay = '14:00:00'
            end
        end,
    }

    u73 = _GuiLibrary.ObjectsThatCanBeSaved.UtilityWindow.Api.CreateOptionsButton(v75).CreateSlider({
        Name = 'Time',
        Min = 0,
        Max = 24,
        Function = function(_) end,
        Default = 0,
    })
end)

local _ScreenGui = Instance.new('ScreenGui')
local _TextLabel = Instance.new('TextLabel')

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_TextLabel.Parent = _ScreenGui
_TextLabel.BackgroundColor3 = Color3.new(1, 0, 0.0156863)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Position = UDim2.new(0.0263378676, 0, 0.147911891, 0)
_TextLabel.Size = UDim2.new(0, 426, 0, 68)
_TextLabel.Font = Enum.Font.Gotham
_TextLabel.Text = 'KoolAid 2.0'
_TextLabel.TextColor3 = Color3.new(1, 0, 0.0156863)
_TextLabel.TextScaled = true
_TextLabel.TextSize = 14
_TextLabel.TextWrapped = true

local _ScreenGui2 = Instance.new('ScreenGui')
local _TextLabel2 = Instance.new('TextLabel')
local _UICorner = Instance.new('UICorner')

_ScreenGui2.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_TextLabel2.Parent = _ScreenGui2
_TextLabel2.BackgroundColor3 = Color3.new(0.207843, 0.207843, 0.207843)
_TextLabel2.Position = UDim2.new(0.00415365631, 0, 0.956408501, 0)
_TextLabel2.Size = UDim2.new(0, 389, 0, 29)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.Text = 'KoolAid by StavExploitz on YT!'
_TextLabel2.TextColor3 = Color3.new(1, 1, 1)
_TextLabel2.TextScaled = true
_TextLabel2.TextSize = 14
_TextLabel2.TextWrapped = true
_UICorner.Parent = _TextLabel2

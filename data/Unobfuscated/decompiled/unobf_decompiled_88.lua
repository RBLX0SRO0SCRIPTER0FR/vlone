
local u1 = 'https://gist.githubusercontent.com/idkwhatusernametodo/46e9f389546d07718a6824ced1397a8d/raw/7e27a39a14bd8d2f3576d3a9ff99e7bda9b25d5e/Main.lua'
local u2 = '\r\n    local Players = game:GetService("Players")\r\n    local RunService = game:GetService("RunService")\r\n    local UserInputService = game:GetService("UserInputService")\r\n    local Vim = game:GetService("VirtualInputManager")\r\n\r\n    local LocalPlayer = Players.LocalPlayer\r\n    local Camera = workspace.CurrentCamera\r\n\r\n    local triggerbotEnabled = true\r\n    local TOGGLE_KEY = Enum.KeyCode.J\r\n\r\n    print("Working Triggerbot Loaded. Press \'J\' to toggle. Currently: ENABLED")\r\n\r\n    UserInputService.InputBegan:Connect(function(input, gameProcessed)\r\n        if gameProcessed then return end\r\n        \r\n        if input.KeyCode == TOGGLE_KEY then\r\n            triggerbotEnabled = not triggerbotEnabled\r\n            if triggerbotEnabled then\r\n                print("Triggerbot ENABLED")\r\n            else\r\n                print("Triggerbot DISABLED")\r\n            end\r\n        end\r\n    end)\r\n\r\n    task.spawn(function()\r\n        while true do\r\n            task.wait()\r\n\r\n            if not triggerbotEnabled or UserInputService:GetFocusedTextBox() then\r\n                continue\r\n            end\r\n\r\n            local raycastParams = RaycastParams.new()\r\n            raycastParams.FilterType = Enum.RaycastFilterType.Exclude\r\n            raycastParams.FilterDescendantsInstances = {LocalPlayer.Character, Camera}\r\n            \r\n            local rayOrigin = Camera.CFrame.Position\r\n            local rayDirection = Camera.CFrame.LookVector * 1000\r\n            \r\n            local raycastResult = workspace:Raycast(rayOrigin, rayDirection, raycastParams)\r\n\r\n            if raycastResult and raycastResult.Instance then\r\n                local hitPart = raycastResult.Instance\r\n                local hitModel = hitPart:FindFirstAncestorOfClass("Model")\r\n\r\n                if hitModel then\r\n                    local targetPlayer = Players:GetPlayerFromCharacter(hitModel)\r\n                    \r\n                    if targetPlayer and targetPlayer ~= LocalPlayer then\r\n                        local myTeam = LocalPlayer.Team\r\n                        local theirTeam = targetPlayer.Team\r\n\r\n                        local isFFA = (not myTeam)\r\n                        local isTeamEnemy = (myTeam and theirTeam and myTeam.TeamColor ~= theirTeam.TeamColor)\r\n\r\n                        if isFFA or isTeamEnemy then\r\n                            if not targetPlayer.Character:FindFirstChildOfClass("ForceField") then\r\n                                Vim:SendMouseButtonEvent(0, 0, 0, true, game, 1)\r\n                                task.wait(0.01)\r\n                                Vim:SendMouseButtonEvent(0, 0, 0, false, game, 1)\r\n                            end\r\n                        end\r\n                    end\r\n                end\r\n            end\r\n        end\r\n    end)\r\n'

local function u11(p3, p4, p5)
    pcall(function()
        local _CoreGui = game:GetService('CoreGui')
        local _AldoAimLoaderNotification = _CoreGui:FindFirstChild('AldoAimLoaderNotification')

        if _AldoAimLoaderNotification then
            _AldoAimLoaderNotification:Destroy()
        end

        local _ScreenGui = Instance.new('ScreenGui', _CoreGui)

        _ScreenGui.Name = 'AldoAimLoaderNotification'
        _ScreenGui.ResetOnSpawn = false
        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global

        local _Frame = Instance.new('Frame', _ScreenGui)

        _Frame.Size = UDim2.new(0.2, 0, 0, 50)
        _Frame.MinSize = Vector2.new(300, 50)
        _Frame.Position = UDim2.new(0.5, 0, -0.1, 0)
        _Frame.AnchorPoint = Vector2.new(0.5, 0)
        _Frame.BackgroundColor3 = p5 or Color3.fromRGB(31, 31, 31)
        _Frame.BorderSizePixel = 0
        Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 6)
        Instance.new('UIStroke', _Frame).Color = Color3.new(0, 0, 0)

        local _TextLabel = Instance.new('TextLabel', _Frame)

        _TextLabel.Size = UDim2.fromScale(1, 1)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Font = Enum.Font.GothamSemibold
        _TextLabel.Text = p3
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.TextSize = 16

        game:GetService('TweenService'):Create(_Frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 0, 0.05, 0),
        }):Play()
        task.delay(p4 or 3, function()
            if _Frame.Parent then
                game:GetService('TweenService'):Create(_Frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Position = UDim2.new(0.5, 0, -0.1, 0),
                }):Play()
                task.wait(0.3)
                _Frame:Destroy()
            end
        end)
    end)
end
local function v19()
    if not game:IsLoaded() then
        u11('Waiting for game to load...', 2)
        game.Loaded:Wait()
    end

    u11('Fetching latest version...', 2)

    local v12, v13 = pcall(function()
        return game:HttpGet(u1, true)
    end)

    if v12 and v13 then
        local v14 = getfenv(0)
        local v15, v16 = loadstring(v13)

        if v15 then
            setfenv(v15, v14)

            local v17, v18 = loadstring(u2)

            if v17 then
                setfenv(v17, v14)
                task.spawn(v15)
                task.spawn(v17)
                u11('AldoAimV4 Loaded Successfully!', 3, Color3.fromRGB(50, 200, 50))
                print('Launcher: Latest version executed successfully.')
            else
                warn('Loader Error: Failed to compile Script 2. Error:', v18)
                u11('Error: Local script part failed to load.', 5, Color3.fromRGB(200, 50, 50))
            end
        else
            warn('Loader Error: Failed to compile Script 1. Error:', v16)
            u11('Error: Downloaded script is corrupted.', 5, Color3.fromRGB(200, 50, 50))

            return
        end
    else
        warn('Loader Error: Failed to download main script. Error:', v13)
        u11('Error: Could not fetch update.', 5, Color3.fromRGB(200, 50, 50))

        return
    end
end

pcall(v19)


local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))():MakeWindow({
    Name = 'DEATH BALL',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'OrionTest',
}):MakeTab({
    Name = 'AUTO PARRY',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v1:AddButton({
    Name = 'Auto parry!',
    Callback = function()
        local v2, v3, v4 = ipairs(getconnections(game:GetService('ScriptContext').Error))

        while true do
            local v5

            v4, v5 = v2(v3, v4)

            if v4 == nil then
                break
            end

            v5:Disable()
        end

        _G.Range = 33.1

        local _F1 = Enum.KeyCode.F1

        _G.toggle_on = true

        local _RunService = game:GetService('RunService')
        local _VirtualInputManager = game:service('VirtualInputManager')

        local function u10(p9)
            _VirtualInputManager:SendKeyEvent(true, p9, false, nil)
            task.wait(0.005)
            _VirtualInputManager:SendKeyEvent(false, p9, false, nil)
        end

        function onKeyPress(p11, p12)
            if not p12 then
                if p11.KeyCode == _F1 then
                    _G.toggle_on = not _G.toggle_on

                    if _G.toggle_on then
                        game.StarterGui:SetCore('SendNotification', {
                            Title = 'Auto-Parry: ON',
                            Duration = 1,
                            Text = '',
                        })
                    else
                        game.StarterGui:SetCore('SendNotification', {
                            Title = 'Auto-Parry: OFF',
                            Duration = 1,
                            Text = '',
                        })
                    end
                end
            end
        end

        game:GetService('UserInputService').InputBegan:connect(onKeyPress)

        local u13 = nil
        local u14 = nil

        _RunService.Stepped:Connect(function()
            if _G.toggle_on then
                warn(u13)

                if u13 then
                    if u13.Parent ~= workspace then
                        u13 = nil
                    end
                else
                    u14 = nil

                    if workspace:FindFirstChild('Part') and (workspace:FindFirstChild('Part'):FindFirstChild('Highlight') and workspace:FindFirstChild('Part'):FindFirstChild('Trail')) then
                        u13 = workspace:FindFirstChild('Part')
                        u14 = Instance.new('Sound')
                        u14.Looped = true
                        u14.Playing = true
                        u14.SoundId = 'rbxasset://sounds/uuhhh.mp3'
                        u14.RollOffMaxDistance = _G.Range
                        u14.Volume = 250
                        u14.PlaybackSpeed = 10
                        u14.Parent = u13
                    end
                end
                if not u14 then
                    u14 = Instance.new('Sound')
                    u14.Looped = true
                    u14.Playing = true
                    u14.SoundId = 'rbxasset://sounds/uuhhh.mp3'
                    u14.RollOffMaxDistance = _G.Range
                    u14.Volume = 250
                    u14.PlaybackSpeed = 10
                    u14.Parent = u13
                end
                if game.Players.LocalPlayer.Character ~= nil and u14.PlaybackLoudness > 0 then
                    local v15 = time()

                    repeat
                        task.wait()
                    until time() - v15 > 0.025 or u14.PlaybackLoudness == 0

                    warn('cancel')
                    warn(time() - v15)

                    if time() - v15 > 0.025 then
                        warn('PARRY')

                        if game.Players.LocalPlayer.Character:FindFirstChild('Highlight') and game.Players.LocalPlayer.Character:FindFirstChild('Highlight').FillTransparency ~= 1 then
                            u10(Enum.KeyCode.F)
                        end
                    end
                end
            end
        end)
    end,
})
v1:AddParagraph('USE FIRST PERSON MODE', 'USE FIRST PERSON WHILE USING AUTO PARRY')

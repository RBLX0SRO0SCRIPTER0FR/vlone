
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _ = game.CoreGui

if game.PlaceId == 95508886069297 then
    local u2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/miroeramaa/TurtleLib/main/TurtleUiLib.lua'))()
    local v3 = u2
    local v4 = u2.Window(v3, 'Trolling Gui')

    local function u5()
        return _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
    end

    local u6 = CFrame.fromMatrix(Vector3.new(38.7524338, 174.74013, 86.301331), Vector3.new(0.999504428, -2.9215920300000002e-8, -0.0314833224):Cross(Vector3.new(3.22803473e-8, 1, 9.68266747e-8)), Vector3.new(3.22803473e-8, 1, 9.68266747e-8))
    local _Gudock = workspace:FindFirstChild('Gudock')
    local u8 = false

    v4:Toggle('Spam All', false, function(p9)
        SpamActive = p9

        if SpamActive then
            task.spawn(function()
                while true do
                    local v10 = SpamActive and u5():FindFirstChild('HumanoidRootPart')

                    if not v10 then
                        break
                    end

                    local v11, v12, v13 = ipairs(workspace:GetDescendants())

                    while true do
                        local v14

                        v13, v14 = v11(v12, v13)

                        if v13 == nil then
                            break
                        end
                        if v14:IsA('BasePart') and v14.Name == '\u{fffd}\u{fffd}\u{b77c}\u{c9c0}\u{b294} \u{d30c}\u{d2b8}' then
                            firetouchinterest(v10, v14, 0)
                            firetouchinterest(v10, v14, 1)
                        end
                    end

                    if _Gudock and _Gudock:IsA('BasePart') then
                        firetouchinterest(v10, _Gudock, 0)
                        firetouchinterest(v10, _Gudock, 1)
                    end

                    task.wait(0.1)
                end
            end)
        end
    end)
    v4:Toggle('Troll Pads Spam', false, function(p15)
        TrollPadsActive = p15

        if TrollPadsActive then
            task.spawn(function()
                while true do
                    local v16 = TrollPadsActive and u5():FindFirstChild('HumanoidRootPart')

                    if not v16 then
                        break
                    end

                    local v17, v18, v19 = ipairs(workspace:GetDescendants())

                    while true do
                        local v20

                        v19, v20 = v17(v18, v19)

                        if v19 == nil then
                            break
                        end
                        if v20:IsA('BasePart') and v20.Name == '\u{fffd}\u{fffd}\u{b77c}\u{c9c0}\u{b294} \u{d30c}\u{d2b8}' then
                            firetouchinterest(v16, v20, 0)
                            firetouchinterest(v16, v20, 1)
                        end
                    end

                    task.wait(0.1)
                end
            end)
        end
    end)
    v4:Toggle('Button Spam', false, function(p21)
        ButtonSpamming = p21

        if ButtonSpamming then
            task.spawn(function()
                while ButtonSpamming do
                    local _HumanoidRootPart = u5():FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart and _Gudock and _Gudock:IsA('BasePart') then
                        firetouchinterest(_HumanoidRootPart, _Gudock, 0)
                        firetouchinterest(_HumanoidRootPart, _Gudock, 1)
                    end

                    task.wait(0.1)
                end
            end)
        end
    end)
    v4:Button('Click The Button', function()
        local _HumanoidRootPart2 = u5():FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart2 and _Gudock and _Gudock:IsA('BasePart') then
            firetouchinterest(_HumanoidRootPart2, _Gudock, 0)
            firetouchinterest(_HumanoidRootPart2, _Gudock, 1)
        end
    end)
    v4:Button('Touch The Troll Pads', function()
        local _HumanoidRootPart3 = u5():FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart3 then
            local v25, v26, v27 = ipairs(workspace:GetDescendants())

            while true do
                local v28

                v27, v28 = v25(v26, v27)

                if v27 == nil then
                    break
                end
                if v28:IsA('BasePart') and v28.Name == '\u{fffd}\u{fffd}\u{b77c}\u{c9c0}\u{b294} \u{d30c}\u{d2b8}' then
                    firetouchinterest(_HumanoidRootPart3, v28, 0)
                    firetouchinterest(_HumanoidRootPart3, v28, 1)
                end
            end
        end
    end)
    v4:Button("Get All Slap (If don't have)", function()
        if u8 then
            u2:Notification('Error', 'You Already Got All Slap Gloves')

            return
        else
            u8 = true

            local v29 = u5()

            if v29 then
                v29 = v29:FindFirstChild('HumanoidRootPart')
            end
            if v29 then
                local v30 = Vector3.new(-21.2642021, -3.94245768, 19.8420391)
                local v31 = Vector3.new(0.0892161205, 9.20766041e-8, 0.99601227)
                local v32 = Vector3.new(-1.2332201e-8, 1, -9.134061679999999e-8)

                v29.CFrame = CFrame.fromMatrix(v30, v31:Cross(v32), v32)

                task.wait(0.6)

                local v33 = Vector3.new(-11.6329842, -3.39227438, 107.925926)
                local v34 = Vector3.new(0.149412885, -6.113086930000001e-8, 0.988774896)
                local v35 = Vector3.new(6.35208224e-8, 1, 5.22262837e-8)

                v29.CFrame = CFrame.fromMatrix(v33, v34:Cross(v35), v35)

                task.wait(0.6)

                local v36 = Vector3.new(-184.577942, 780.303284, 39.99)
                local v37 = Vector3.new(-0.117230855, 0, -0.993104696)
                local v38 = Vector3.new(0, 1, 0)

                v29.CFrame = CFrame.fromMatrix(v36, v37:Cross(v38), v38)

                task.wait(0.6)
                task.wait(0.3)

                v29.CFrame = u6
            end
        end
    end)
    v4:Button('Teleport To The Button', function()
        local _HumanoidRootPart4 = u5():FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart4 then
            _HumanoidRootPart4.CFrame = u6
        end
    end)
    v4:Button('Join Discord Server', function()
        local v40 = 'https://discord.gg/d37YjMMwCq'

        if setclipboard then
            setclipboard(v40)
            game.StarterGui:SetCore('SendNotification', {
                Title = 'Notification',
                Text = 'Discord Link Copied',
                Duration = 6,
            })
        else
            warn('Clipboard function not supported.')
        end
    end)
    v4:Label('Made By @botreal1 on tiktok', Color3.fromRGB(148, 148, 158));
    (function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Info',
            Text = "What's better than this script?",
            Icon = 'rbxassetid://112082878863231',
            Duration = 10,
        })
    end)();
    (function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = ' Warning',
            Text = 'If you encounter bugs pls report it in my discord immediately.',
            Icon = 'rbxassetid://117107314745025',
            Duration = 13,
        })
    end)()
else
    _LocalPlayer:Kick('This script is only supported Slap Tower.')
end

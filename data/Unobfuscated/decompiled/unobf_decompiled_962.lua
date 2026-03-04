
local _Players = game:GetService('Players')

game:GetService('UserInputService')

local _RunService = game:GetService('RunService')
local _TextChatService = game:GetService('TextChatService')

game:GetService('ReplicatedStorage')

local u4 = false
local u5 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

setclipboard('https://discord.com/evargehub')

local v6 = u5:CreateWindow({
    Name = 'Evarge Control Panel',
    LoadingTitle = 'Evarge Studios',
    LoadingSubtitle = 'by Evarge',
    Theme = 'Default',
    KeySystem = true,
    KeySettings = {
        Title = 'Get key!',
        Subtitle = 'Key System',
        Note = 'Join our Discord https://discord.gg/evargehub for key. It has been copied to your clipboard.',
        FileName = 'Evarge123skibidikey',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'evarge501',
        },
    },
})
local _Main = v6:CreateTab('Main')
local _Credits = v6:CreateTab('Credits')
local _Functions = v6:CreateTab('Functions')

_Main:CreateSection('Controller')

local _LocalPlayer = _Players.LocalPlayer
local u11 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v12 = u11
local u13 = u11.FindFirstChildOfClass(v12, 'Humanoid')
local v14 = u11
local u15 = u11.FindFirstChild(v14, 'HumanoidRootPart')

_LocalPlayer.CharacterAdded:Connect(function(p16)
    u11 = p16
    u13 = p16:WaitForChild('Humanoid')
    u15 = p16:WaitForChild('HumanoidRootPart')
end)

local u17 = {}

local function u19(p18)
    return u17[p18.UserId] == true
end

local u20 = false
local u21 = nil
local u22 = false
local u23 = 0
local u24 = false
local u25 = 0
local u26 = false
local u27 = 0
local u28 = nil
local u29 = 0
local u30 = false
local u31 = nil
local u32 = 5
local u33 = 5
local u34 = 5
local u35 = 0
local u36 = false
local u37 = false
local u38 = nil
local u39 = false
local u40 = nil
local u41 = false
local u42 = nil
local u43 = false
local u44 = nil
local u45 = false
local u46 = 360
local u47 = 0
local u48 = false
local u49 = nil
local u50 = nil
local u51 = nil
local u52 = false
local u53 = false
local u54 = nil

_Main:CreateInput({
    Name = 'Controller: ',
    CurrentValue = '',
    PlaceholderText = 'Name or display name',
    RemoveTextAfterFocusLost = false,
    Flag = 'Input1',
    Callback = function(p55)
        if u4 then
            u5:Notify({
                Title = 'Error',
                Content = 'Controller can not be used while stand is on',
                Duration = 4.5,
                Image = 'rewind',
            })

            u52 = true
        else
            local v56 = p55:lower()
            local v57 = _Players
            local v58, v59, v60 = pairs(v57:GetPlayers())

            while true do
                local v61

                v60, v61 = v58(v59, v60)

                if v60 == nil then
                    break
                end
                if v61.Name:lower():find(v56) or v61.DisplayName:lower():find(v56) then
                    u51 = v61

                    u5:Notify({
                        Title = 'Set successfully',
                        Content = 'Successfully set controller',
                        Duration = 4.5,
                        Image = 'rewind',
                    })

                    return
                end
            end

            u5:Notify({
                Title = 'Couldnt set',
                Content = 'Couldnt set controller',
                Duration = 4.5,
                Image = 'rewind',
            })
        end
    end,
})
_Main:CreateToggle({
    Name = 'Stand',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p62)
        u4 = p62

        if u4 then
            local _Players2 = game:GetService('Players')
            local _RunService2 = game:GetService('RunService')
            local _UserInputService = game:GetService('UserInputService')
            local _LocalPlayer2 = _Players2.LocalPlayer
            local v67 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
            local _HumanoidRootPart = v67:WaitForChild('HumanoidRootPart')

            v67:WaitForChild('Humanoid')

            local u69 = nil
            local _Position = _HumanoidRootPart.Position
            local u71 = false
            local u72 = 'right'
            local u73 = 3
            local u74 = 3
            local u75 = 1
            local u76 = 2
            local u77 = 0
            local _ScreenGui = Instance.new('ScreenGui')

            _ScreenGui.Parent = _LocalPlayer2:WaitForChild('PlayerGui')
            _ScreenGui.ResetOnSpawn = false

            local _Frame = Instance.new('Frame')

            _Frame.Size = UDim2.new(0, 300, 0, 280)
            _Frame.Position = UDim2.new(0.5, -150, 0.25, 0)
            _Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
            _Frame.BackgroundTransparency = 0.2
            _Frame.BorderSizePixel = 0
            _Frame.Parent = _ScreenGui

            local _UICorner = Instance.new('UICorner')

            _UICorner.CornerRadius = UDim.new(0, 12)
            _UICorner.Parent = _Frame

            local u81 = nil
            local u82 = nil
            local u83 = nil
            local u84 = nil

            local function u86(p85)
                u81 = true
                u83 = p85.Position
                u84 = _Frame.Position

                p85.Changed:Connect(function()
                    if p85.UserInputState == Enum.UserInputState.End then
                        u81 = false
                    end
                end)
            end

            _Frame.InputBegan:Connect(function(p87)
                if p87.UserInputType == Enum.UserInputType.MouseButton1 then
                    u86(p87)
                end
            end)
            _UserInputService.InputChanged:Connect(function(p88)
                if u81 and p88 == u82 then
                    local v89 = p88.Position - u83

                    _Frame.Position = UDim2.new(u84.X.Scale, u84.X.Offset + v89.X, u84.Y.Scale, u84.Y.Offset + v89.Y)
                end
            end)
            _Frame.InputChanged:Connect(function(p90)
                if p90.UserInputType == Enum.UserInputType.MouseMovement then
                    u82 = p90
                end
            end)

            local _TextLabel = Instance.new('TextLabel')

            _TextLabel.Size = UDim2.new(1, 0, 0, 40)
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.Text = 'Evarge Stand'
            _TextLabel.Font = Enum.Font.GothamBold
            _TextLabel.TextSize = 20
            _TextLabel.TextColor3 = Color3.new(1, 1, 1)
            _TextLabel.Parent = _Frame

            local _TextBox = Instance.new('TextBox')

            _TextBox.Size = UDim2.new(0.85, 0, 0, 35)
            _TextBox.Position = UDim2.new(0.075, 0, 0.2, 0)
            _TextBox.PlaceholderText = 'Enter Username/Display Name'
            _TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            _TextBox.TextColor3 = Color3.new(1, 1, 1)
            _TextBox.Font = Enum.Font.Gotham
            _TextBox.TextSize = 14
            _TextBox.Parent = _Frame
            Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 8)

            local function v97(p93, p94, p95)
                local _TextButton = Instance.new('TextButton')

                _TextButton.Size = UDim2.new(0.85, 0, 0, 35)
                _TextButton.Position = UDim2.new(0.075, 0, p94, 0)
                _TextButton.Text = p93
                _TextButton.BackgroundColor3 = p95 or Color3.fromRGB(50, 50, 50)
                _TextButton.TextColor3 = Color3.new(1, 1, 1)
                _TextButton.Font = Enum.Font.GothamBold
                _TextButton.TextSize = 16
                _TextButton.Parent = _Frame
                Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)

                return _TextButton
            end

            local _FollowonLeft = v97('Follow on Left', 0.4)
            local _FollowonRight = v97('Follow on Right', 0.58)
            local _StopStand = v97('Stop Stand', 0.76, Color3.fromRGB(140, 40, 40))

            local function u109()
                local v101 = _TextBox.Text:lower()

                u69 = nil

                if #v101 < 3 then
                    return
                end

                local v102 = _Players2
                local v103, v104, v105 = pairs(v102:GetPlayers())

                while true do
                    local v106

                    v105, v106 = v103(v104, v105)

                    if v105 == nil then
                        break
                    end

                    local v107 = v106.Name:lower()
                    local v108 = v106.DisplayName:lower()

                    if v107:find(v101) or v108:find(v101) then
                        u69 = v106

                        break
                    end
                end
            end

            _FollowonLeft.MouseButton1Click:Connect(function()
                u109()

                if u69 then
                    u71 = true
                    u72 = 'left'
                end
            end)
            _FollowonRight.MouseButton1Click:Connect(function()
                u109()

                if u69 then
                    u71 = true
                    u72 = 'right'
                end
            end)
            _StopStand.MouseButton1Click:Connect(function()
                u71 = false
                _HumanoidRootPart.Anchored = false
                _HumanoidRootPart.CFrame = CFrame.new(_Position)
            end)
            _RunService2.RenderStepped:Connect(function(p110)
                u77 = u77 + p110

                local v111 = math.sin(u77 * u76) * u75

                if u71 and (u69 and u69.Character) and u69.Character:FindFirstChild('HumanoidRootPart') then
                    _HumanoidRootPart.Anchored = true

                    local _HumanoidRootPart2 = u69.Character.HumanoidRootPart
                    local v113 = u72 == 'right' and 1.5 or -1.5
                    local v114 = _HumanoidRootPart2.Position - _HumanoidRootPart2.CFrame.LookVector * u74 + _HumanoidRootPart2.CFrame.RightVector * v113 + Vector3.new(0, u73 + v111, 0)

                    _HumanoidRootPart.CFrame = CFrame.new(v114, v114 + _HumanoidRootPart2.CFrame.LookVector)
                else
                    _HumanoidRootPart.Anchored = false
                end
            end)
        else
            game:GetService('Players').LocalPlayer.PlayerGui:FindFirstChild('ScreenGui'):Destroy()
        end
    end,
})
_Functions:CreateParagraph({
    Title = 'Functions: ',
    Content = '\r\n;jump\r\n;bring\r\n;align <distance>\r\n;follow [user]\r\n;unfollow\r\n;spin [speed]\r\n;unspin\r\n;orbit [target] [height] [distance] [speed]\r\n;stick <user> [speed]\r\n;unstick / ;unorbit\r\n;tour\r\n;untour\r\n;drive [speed]\r\n;undrive\r\n;bang <user> [speed]\r\n;unbang\r\n;float\r\n;unfloat\r\n;sit\r\n;unsit\r\n;locate <user>\r\n;tp/goto/teleport <user>\r\n;stareat <user>\r\n;unstareat\r\n;annoy <user>\r\n;unannoy\r\n;helicopter [speed]\r\n;unhelicopter\r\n;guard <user> left/right\r\n;unguard\r\n;backflip\r\n;frontflip\r\n;headstand <user>\r\n;unheadstand\r\n;playdead\r\n;unplaydead\r\n;ally <user>\r\n;unally <user>\r\n;reset / ;respawn\r\n;ajump / ;autojump\r\n;unajump / ;unautojump\r\n',
})
_Credits:CreateParagraph({
    Title = 'Credits: ',
    Content = '\r\nOwner - Evarge\r\nScripter - Roro\r\nKey - Henrick\r\n',
})

local function u125(p115)
    if u51 and u51.Character then
        local _ScreenGui2 = Instance.new('ScreenGui')
        local _Frame2 = Instance.new('Frame')
        local _TextLabel2 = Instance.new('TextLabel')

        _ScreenGui2.Name = 'DistanceDisplay'
        _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _ScreenGui2.Parent = game:GetService('CoreGui')
        _Frame2.Size = UDim2.new(0, 200, 0, 40)
        _Frame2.Position = UDim2.new(1, -210, 1, -50)
        _Frame2.BackgroundColor3 = Color3.new(0, 0, 0)
        _Frame2.BackgroundTransparency = 0.5
        _Frame2.Parent = _ScreenGui2
        _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel2.Font = Enum.Font.GothamBold
        _TextLabel2.TextSize = 14
        _TextLabel2.Text = 'Calculating...'
        _TextLabel2.Parent = _Frame2

        local u119 = os.time()
        local u120 = 0
        local u121 = nil

        u121 = _RunService.Heartbeat:Connect(function()
            if u51.Character and p115.Character then
                local _HumanoidRootPart3 = u51.Character:FindFirstChild('HumanoidRootPart')
                local _HumanoidRootPart4 = p115.Character:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart3 and _HumanoidRootPart4 then
                    local u124 = math.floor((_HumanoidRootPart3.Position - _HumanoidRootPart4.Position).Magnitude)

                    _TextLabel2.Text = 'Studs: ' .. tostring(u124)

                    if os.time() - u120 >= 1 then
                        pcall(function()
                            _TextChatService.TextChannels.RBXGeneral:SendAsync('Studs: ' .. u124)
                        end)

                        u120 = os.time()
                    end
                end
                if os.time() - u119 >= 3 then
                    u121:Disconnect()
                    _ScreenGui2:Destroy()
                end
            else
                u121:Disconnect()
                _ScreenGui2:Destroy()
            end
        end)
    end
end
local function u231(p126, p127)
    if p126 == u51 then
        local v128 = p127:split(' ')

        if v128[1] ~= ';jump' then
            if v128[1] ~= ';bring' then
                if v128[1] ~= ';align' then
                    if v128[1] ~= ';follow' then
                        if v128[1] ~= ';unfollow' then
                            if v128[1] ~= ';spin' then
                                if v128[1] ~= ';unspin' then
                                    if v128[1] ~= ';orbit' or not v128[2] then
                                        if v128[1] ~= ';stick' or not v128[2] then
                                            if v128[1] == ';unstick' or v128[1] == ';unorbit' then
                                                u30 = false
                                                u31 = nil
                                            elseif v128[1] ~= ';tour' then
                                                if v128[1] ~= ';untour' then
                                                    if v128[1] ~= ';drive' then
                                                        if v128[1] ~= ';undrive' then
                                                            if v128[1] ~= ';bang' or not v128[2] then
                                                                if v128[1] ~= ';unbang' then
                                                                    if v128[1] ~= ';float' then
                                                                        if v128[1] ~= ';unfloat' then
                                                                            if v128[1] ~= ';sit' then
                                                                                if v128[1] == ';rj' or v128[1] == ';rejoin' then
                                                                                    local _PlaceId = game.PlaceId
                                                                                    local _ = _LocalPlayer.Name

                                                                                    game:GetService('TeleportService'):Teleport(_PlaceId, _LocalPlayer)
                                                                                elseif v128[1] ~= ';unsit' then
                                                                                    if v128[1] ~= ';locate' or not v128[2] then
                                                                                        if (v128[1] == ';tp' or (v128[1] == ';goto' or v128[1] == ';teleport')) and v128[2] then
                                                                                            local v130 = table.concat(v128, ' ', 2):lower()
                                                                                            local v131 = _Players
                                                                                            local v132, v133, v134 = pairs(v131:GetPlayers())
                                                                                            local v135 = nil

                                                                                            while true do
                                                                                                local v136

                                                                                                v134, v136 = v132(v133, v134)

                                                                                                if v134 == nil then
                                                                                                    v136 = v135

                                                                                                    break
                                                                                                end
                                                                                                if v136.Name:lower():find(v130) or v136.DisplayName:lower():find(v130) then
                                                                                                    if u19(v136) then
                                                                                                        u5:Notify({
                                                                                                            Title = 'Ally Found',
                                                                                                            Content = 'User is allied, skipping command',
                                                                                                            Duration = 3,
                                                                                                        })

                                                                                                        return
                                                                                                    end

                                                                                                    break
                                                                                                end
                                                                                            end

                                                                                            if v136 and v136.Character and v136.Character:FindFirstChild('HumanoidRootPart') then
                                                                                                u15.CFrame = v136.Character.HumanoidRootPart.CFrame

                                                                                                u5:Notify({
                                                                                                    Title = 'Teleported',
                                                                                                    Content = 'Teleported to ' .. v136.DisplayName,
                                                                                                    Duration = 2,
                                                                                                    Image = 'rbxassetid://0',
                                                                                                })
                                                                                            else
                                                                                                u5:Notify({
                                                                                                    Title = 'Teleport Failed',
                                                                                                    Content = 'Player not found',
                                                                                                    Duration = 3,
                                                                                                    Image = 'rbxassetid://0',
                                                                                                })
                                                                                            end
                                                                                        elseif v128[1] ~= ';stareat' or not v128[2] then
                                                                                            if v128[1] ~= ';unstareat' then
                                                                                                if v128[1] ~= ';annoy' or not v128[2] then
                                                                                                    if v128[1] ~= ';unannoy' then
                                                                                                        if v128[1] ~= ';helicopter' then
                                                                                                            if v128[1] ~= ';unhelicopter' then
                                                                                                                if v128[1] ~= ';guard' or not (v128[2] and v128[3]) then
                                                                                                                    if v128[1] ~= ';unguard' then
                                                                                                                        if v128[1] ~= ';backflip' then
                                                                                                                            if v128[1] ~= ';frontflip' then
                                                                                                                                if v128[1] ~= ';headstand' or not v128[2] then
                                                                                                                                    if v128[1] ~= ';unheadstand' then
                                                                                                                                        if v128[1] ~= ';playdead' then
                                                                                                                                            if v128[1] ~= ';unplaydead' then
                                                                                                                                                if v128[1] ~= ';ally' or not v128[2] then
                                                                                                                                                    if v128[1] ~= ';unally' or not v128[2] then
                                                                                                                                                        if v128[1] == ';reset' or v128[1] == ';respawn' then
                                                                                                                                                            u20 = false
                                                                                                                                                            u22 = false
                                                                                                                                                            u24 = false
                                                                                                                                                            u26 = false
                                                                                                                                                            u30 = false
                                                                                                                                                            u36 = false
                                                                                                                                                            u37 = false
                                                                                                                                                            u39 = false
                                                                                                                                                            u41 = false
                                                                                                                                                            u43 = false
                                                                                                                                                            u45 = false
                                                                                                                                                            u48 = false
                                                                                                                                                            u49 = nil
                                                                                                                                                            u50 = nil
                                                                                                                                                            u23 = 0
                                                                                                                                                            u25 = 0
                                                                                                                                                            u35 = 0
                                                                                                                                                            u31 = nil
                                                                                                                                                            u38 = nil
                                                                                                                                                            u28 = nil
                                                                                                                                                            u42 = nil
                                                                                                                                                            u44 = nil
                                                                                                                                                            u53 = false
                                                                                                                                                            u54 = nil

                                                                                                                                                            if u11 then
                                                                                                                                                                u11:BreakJoints()
                                                                                                                                                            end
                                                                                                                                                        elseif v128[1] == ';ajump' or v128[1] == ';autojump' then
                                                                                                                                                            u36 = true
                                                                                                                                                        elseif v128[1] == ';unajump' or v128[1] == ';unautojump' then
                                                                                                                                                            u36 = false
                                                                                                                                                        end
                                                                                                                                                    else
                                                                                                                                                        local v137 = table.concat(v128, ' ', 2):lower()
                                                                                                                                                        local v138 = _Players
                                                                                                                                                        local v139, v140, v141 = pairs(v138:GetPlayers())

                                                                                                                                                        while true do
                                                                                                                                                            local v142

                                                                                                                                                            v141, v142 = v139(v140, v141)

                                                                                                                                                            if v141 == nil then
                                                                                                                                                                break
                                                                                                                                                            end
                                                                                                                                                            if v142.Name:lower():find(v137) or v142.DisplayName:lower():find(v137) then
                                                                                                                                                                u17[v142.UserId] = nil

                                                                                                                                                                u5:Notify({
                                                                                                                                                                    Title = 'Unallied',
                                                                                                                                                                    Content = v142.DisplayName .. ' is no longer allied',
                                                                                                                                                                    Duration = 3,
                                                                                                                                                                })

                                                                                                                                                                return
                                                                                                                                                            end
                                                                                                                                                        end

                                                                                                                                                        u5:Notify({
                                                                                                                                                            Title = 'Unally Failed',
                                                                                                                                                            Content = 'User not found',
                                                                                                                                                            Duration = 3,
                                                                                                                                                        })
                                                                                                                                                    end
                                                                                                                                                else
                                                                                                                                                    local v143 = table.concat(v128, ' ', 2):lower()
                                                                                                                                                    local v144 = _Players
                                                                                                                                                    local v145, v146, v147 = pairs(v144:GetPlayers())

                                                                                                                                                    while true do
                                                                                                                                                        local v148

                                                                                                                                                        v147, v148 = v145(v146, v147)

                                                                                                                                                        if v147 == nil then
                                                                                                                                                            break
                                                                                                                                                        end
                                                                                                                                                        if v148.Name:lower():find(v143) or v148.DisplayName:lower():find(v143) then
                                                                                                                                                            u17[v148.UserId] = true

                                                                                                                                                            u5:Notify({
                                                                                                                                                                Title = 'Allied',
                                                                                                                                                                Content = v148.DisplayName .. ' is now allied',
                                                                                                                                                                Duration = 3,
                                                                                                                                                            })

                                                                                                                                                            return
                                                                                                                                                        end
                                                                                                                                                    end

                                                                                                                                                    u5:Notify({
                                                                                                                                                        Title = 'Ally Failed',
                                                                                                                                                        Content = 'User not found',
                                                                                                                                                        Duration = 3,
                                                                                                                                                    })
                                                                                                                                                end
                                                                                                                                            elseif u13 then
                                                                                                                                                u13.PlatformStand = false

                                                                                                                                                u13:ChangeState(Enum.HumanoidStateType.GettingUp)
                                                                                                                                            end
                                                                                                                                        elseif u13 then
                                                                                                                                            u13.PlatformStand = true

                                                                                                                                            if u15 then
                                                                                                                                                u15.CFrame = u15.CFrame * CFrame.Angles(math.rad(90), 0, 0)
                                                                                                                                            end
                                                                                                                                        end
                                                                                                                                    else
                                                                                                                                        u53 = false
                                                                                                                                        u54 = nil

                                                                                                                                        u5:Notify({
                                                                                                                                            Title = 'Headstand',
                                                                                                                                            Content = 'Stopped headstanding',
                                                                                                                                            Duration = 3,
                                                                                                                                        })
                                                                                                                                    end
                                                                                                                                else
                                                                                                                                    local v149 = v128[2]:lower()
                                                                                                                                    local v150 = _Players
                                                                                                                                    local v151, v152, v153 = pairs(v150:GetPlayers())

                                                                                                                                    while true do
                                                                                                                                        local v154

                                                                                                                                        v153, v154 = v151(v152, v153)

                                                                                                                                        if v153 == nil then
                                                                                                                                            break
                                                                                                                                        end
                                                                                                                                        if v154.Name:lower():find(v149) or v154.DisplayName:lower():find(v149) then
                                                                                                                                            if u19(v154) then
                                                                                                                                                u5:Notify({
                                                                                                                                                    Title = 'Ally Found',
                                                                                                                                                    Content = 'User is allied, skipping headstand',
                                                                                                                                                    Duration = 3,
                                                                                                                                                })

                                                                                                                                                return
                                                                                                                                            end

                                                                                                                                            u53 = true
                                                                                                                                            u54 = v154

                                                                                                                                            u5:Notify({
                                                                                                                                                Title = 'Headstand',
                                                                                                                                                Content = 'Standing on ' .. v154.DisplayName .. "'s head!",
                                                                                                                                                Duration = 3,
                                                                                                                                            })

                                                                                                                                            break
                                                                                                                                        end
                                                                                                                                    end
                                                                                                                                end
                                                                                                                            else
                                                                                                                                local _Character = _LocalPlayer.Character

                                                                                                                                if _Character and _Character:FindFirstChild('Humanoid') then
                                                                                                                                    _Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                                                                                                                                    wait(0.2)

                                                                                                                                    local _HumanoidRootPart5 = _Character:FindFirstChild('HumanoidRootPart')

                                                                                                                                    if _HumanoidRootPart5 then
                                                                                                                                        _HumanoidRootPart5.CFrame = _HumanoidRootPart5.CFrame * CFrame.Angles(math.rad(180), 0, 0)

                                                                                                                                        wait(0.5)
                                                                                                                                    end
                                                                                                                                end
                                                                                                                            end
                                                                                                                        else
                                                                                                                            local _Character2 = _LocalPlayer.Character

                                                                                                                            if _Character2 and _Character2:FindFirstChild('Humanoid') then
                                                                                                                                _Character2.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                                                                                                                                wait(0.2)

                                                                                                                                local _HumanoidRootPart6 = _Character2:FindFirstChild('HumanoidRootPart')

                                                                                                                                if _HumanoidRootPart6 then
                                                                                                                                    _HumanoidRootPart6.CFrame = _HumanoidRootPart6.CFrame * CFrame.Angles(math.rad(-180), 0, 0)

                                                                                                                                    wait(0.5)
                                                                                                                                end
                                                                                                                            end
                                                                                                                        end
                                                                                                                    else
                                                                                                                        u48 = false
                                                                                                                        u49 = nil
                                                                                                                        u50 = nil
                                                                                                                    end
                                                                                                                else
                                                                                                                    local v159 = v128[2]:lower()
                                                                                                                    local v160 = v128[3]:lower()
                                                                                                                    local v161 = _Players
                                                                                                                    local v162, v163, v164 = pairs(v161:GetPlayers())

                                                                                                                    while true do
                                                                                                                        local v165

                                                                                                                        v164, v165 = v162(v163, v164)

                                                                                                                        if v164 == nil then
                                                                                                                            break
                                                                                                                        end
                                                                                                                        if v165.Name:lower():find(v159) or v165.DisplayName:lower():find(v159) then
                                                                                                                            u48 = true
                                                                                                                            u49 = v160

                                                                                                                            local _Character3 = v165.Character

                                                                                                                            if _Character3 then
                                                                                                                                _Character3 = v165.Character:FindFirstChild('HumanoidRootPart')
                                                                                                                            end

                                                                                                                            u50 = _Character3

                                                                                                                            u5:Notify({
                                                                                                                                Title = 'Guard',
                                                                                                                                Content = 'Guarding ' .. v165.DisplayName .. ' on side: ' .. v160,
                                                                                                                                Duration = 3,
                                                                                                                            })

                                                                                                                            break
                                                                                                                        end
                                                                                                                    end
                                                                                                                end
                                                                                                            else
                                                                                                                u45 = false
                                                                                                                u46 = 360
                                                                                                            end
                                                                                                        else
                                                                                                            u20 = false
                                                                                                            u22 = false
                                                                                                            u24 = false
                                                                                                            u26 = false
                                                                                                            u30 = false
                                                                                                            u37 = false
                                                                                                            u41 = false
                                                                                                            u43 = false
                                                                                                            u39 = false
                                                                                                            u45 = true
                                                                                                            u47 = 0
                                                                                                            u46 = tonumber(v128[2]) or 360
                                                                                                        end
                                                                                                    else
                                                                                                        u43 = false
                                                                                                        u44 = nil
                                                                                                    end
                                                                                                else
                                                                                                    local v167 = v128[2]:lower()
                                                                                                    local v168 = _Players
                                                                                                    local v169, v170, v171 = pairs(v168:GetPlayers())

                                                                                                    while true do
                                                                                                        local v172

                                                                                                        v171, v172 = v169(v170, v171)

                                                                                                        if v171 == nil then
                                                                                                            break
                                                                                                        end
                                                                                                        if v172.Name:lower():find(v167) or v172.DisplayName:lower():find(v167) then
                                                                                                            if u19(v172) then
                                                                                                                u5:Notify({
                                                                                                                    Title = 'Ally Found',
                                                                                                                    Content = 'User is allied, skipping command',
                                                                                                                    Duration = 3,
                                                                                                                })

                                                                                                                return
                                                                                                            end

                                                                                                            u43 = true

                                                                                                            local _Character4 = v172.Character

                                                                                                            if _Character4 then
                                                                                                                _Character4 = v172.Character:FindFirstChild('HumanoidRootPart')
                                                                                                            end

                                                                                                            u44 = _Character4

                                                                                                            break
                                                                                                        end
                                                                                                    end
                                                                                                end
                                                                                            else
                                                                                                u41 = false
                                                                                                u42 = nil
                                                                                            end
                                                                                        else
                                                                                            local v174 = v128[2]:lower()
                                                                                            local v175 = _Players
                                                                                            local v176, v177, v178 = pairs(v175:GetPlayers())

                                                                                            while true do
                                                                                                local v179

                                                                                                v178, v179 = v176(v177, v178)

                                                                                                if v178 == nil then
                                                                                                    break
                                                                                                end
                                                                                                if v179.Name:lower():find(v174) or v179.DisplayName:lower():find(v174) then
                                                                                                    if u19(v179) then
                                                                                                        u5:Notify({
                                                                                                            Title = 'Ally Found',
                                                                                                            Content = 'User is allied, skipping command',
                                                                                                            Duration = 3,
                                                                                                        })

                                                                                                        return
                                                                                                    end

                                                                                                    u41 = true

                                                                                                    local _Character5 = v179.Character

                                                                                                    if _Character5 then
                                                                                                        _Character5 = v179.Character:FindFirstChild('HumanoidRootPart')
                                                                                                    end

                                                                                                    u42 = _Character5

                                                                                                    break
                                                                                                end
                                                                                            end
                                                                                        end
                                                                                    else
                                                                                        local v181 = table.concat(v128, ' ', 2):lower()
                                                                                        local v182 = _Players
                                                                                        local v183, v184, v185 = pairs(v182:GetPlayers())
                                                                                        local v186 = nil

                                                                                        while true do
                                                                                            local v187

                                                                                            v185, v187 = v183(v184, v185)

                                                                                            if v185 == nil then
                                                                                                v187 = v186

                                                                                                break
                                                                                            end
                                                                                            if v187.Name:lower():find(v181) or v187.DisplayName:lower():find(v181) then
                                                                                                if u19(v187) then
                                                                                                    u5:Notify({
                                                                                                        Title = 'Ally Found',
                                                                                                        Content = 'User is allied, skipping command',
                                                                                                        Duration = 3,
                                                                                                    })

                                                                                                    return
                                                                                                end

                                                                                                break
                                                                                            end
                                                                                        end

                                                                                        if v187 then
                                                                                            u125(v187)
                                                                                        else
                                                                                            u5:Notify({
                                                                                                Title = 'Locate Failed',
                                                                                                Content = 'Player not found',
                                                                                                Duration = 3,
                                                                                                Image = 'rbxassetid://0',
                                                                                            })
                                                                                        end
                                                                                    end
                                                                                elseif u13 then
                                                                                    u13.Sit = false
                                                                                end
                                                                            elseif u13 then
                                                                                u13.Sit = true
                                                                            end
                                                                        else
                                                                            u39 = false
                                                                        end
                                                                    else
                                                                        u39 = true
                                                                        u40 = u15.Position.Y
                                                                    end
                                                                else
                                                                    u26 = false
                                                                    u28 = nil
                                                                end
                                                            else
                                                                local v188 = v128[2]:lower()
                                                                local v189 = tonumber(v128[3]) or 5

                                                                if v189 then
                                                                    local v190 = _Players
                                                                    local v191, v192, v193 = pairs(v190:GetPlayers())

                                                                    while true do
                                                                        local v194

                                                                        v193, v194 = v191(v192, v193)

                                                                        if v193 == nil then
                                                                            break
                                                                        end
                                                                        if v194.Name:lower():find(v188) or v194.DisplayName:lower():find(v188) then
                                                                            if u19(v194) then
                                                                                u5:Notify({
                                                                                    Title = 'Ally Found',
                                                                                    Content = 'User is allied, skipping command',
                                                                                    Duration = 3,
                                                                                })

                                                                                return
                                                                            end

                                                                            u26 = true
                                                                            u27 = v189

                                                                            local _Character6 = v194.Character

                                                                            if _Character6 then
                                                                                _Character6 = v194.Character:FindFirstChild('HumanoidRootPart')
                                                                            end

                                                                            u28 = _Character6
                                                                            u29 = 0

                                                                            break
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        else
                                                            u24 = false
                                                            u25 = 0
                                                        end
                                                    else
                                                        local v196 = tonumber(v128[2]) or 25

                                                        u24 = true
                                                        u25 = v196
                                                    end
                                                else
                                                    u37 = false

                                                    if u51 and u51.Character and u51.Character:FindFirstChild('HumanoidRootPart') then
                                                        u15.CFrame = u51.Character.HumanoidRootPart.CFrame
                                                    else
                                                        u15.CFrame = u38 or u15.CFrame
                                                    end
                                                end
                                            else
                                                u37 = true
                                                u38 = u15.CFrame

                                                spawn(function()
                                                    while u37 do
                                                        local v197 = _Players
                                                        local v198, v199, v200 = pairs(v197:GetPlayers())

                                                        while true do
                                                            local v201

                                                            v200, v201 = v198(v199, v200)

                                                            if v200 == nil or not u37 then
                                                                break
                                                            end
                                                            if v201 ~= _LocalPlayer and v201.Character and v201.Character:FindFirstChild('HumanoidRootPart') then
                                                                u15.CFrame = v201.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)

                                                                wait(0.01)
                                                            end
                                                        end
                                                    end
                                                end)
                                            end
                                        else
                                            local v202 = v128[2]:lower()
                                            local v203 = tonumber(v128[3]) or 20
                                            local v204 = _Players
                                            local v205, v206, v207 = pairs(v204:GetPlayers())

                                            while true do
                                                local v208

                                                v207, v208 = v205(v206, v207)

                                                if v207 == nil then
                                                    break
                                                end
                                                if v208.Name:lower():find(v202) or v208.DisplayName:lower():find(v202) then
                                                    if u19(v208) then
                                                        u5:Notify({
                                                            Title = 'Ally Found',
                                                            Content = 'User is allied, skipping command',
                                                            Duration = 3,
                                                        })

                                                        return
                                                    end

                                                    u30 = true

                                                    local _Character7 = v208.Character

                                                    if _Character7 then
                                                        _Character7 = v208.Character:FindFirstChild('HumanoidRootPart')
                                                    end

                                                    u31 = _Character7
                                                    u32 = 1
                                                    u33 = 0
                                                    u34 = v203
                                                    u35 = 0

                                                    break
                                                end
                                            end
                                        end
                                    else
                                        local v210 = v128[2]:lower()
                                        local v211 = tonumber(v128[3]) or 5
                                        local v212 = tonumber(v128[4]) or 5
                                        local v213 = tonumber(v128[5]) or 5
                                        local v214 = _Players
                                        local v215, v216, v217 = pairs(v214:GetPlayers())

                                        while true do
                                            local v218

                                            v217, v218 = v215(v216, v217)

                                            if v217 == nil then
                                                break
                                            end
                                            if v218.Name:lower():find(v210) or v218.DisplayName:lower():find(v210) then
                                                if u19(v218) then
                                                    u5:Notify({
                                                        Title = 'Ally Found',
                                                        Content = 'User is allied, skipping command',
                                                        Duration = 3,
                                                    })
                                                else
                                                    u30 = true

                                                    local _Character8 = v218.Character

                                                    if _Character8 then
                                                        _Character8 = v218.Character:FindFirstChild('HumanoidRootPart')
                                                    end

                                                    u31 = _Character8
                                                    u32 = v211
                                                    u33 = v212
                                                    u34 = v213
                                                    u35 = 0
                                                end
                                            end
                                        end
                                    end
                                else
                                    u22 = false
                                    u23 = 0
                                end
                            else
                                local v220 = tonumber(v128[2]) or 30

                                u22 = true
                                u23 = v220
                            end
                        else
                            u20 = false
                            u21 = nil
                        end
                    else
                        if v128[2] then
                            local v221 = v128[2]:lower()
                            local v222 = _Players
                            local v223, v224, v225 = pairs(v222:GetPlayers())

                            while true do
                                local v226

                                v225, v226 = v223(v224, v225)

                                if v225 == nil then
                                    break
                                end
                                if v226.Name:lower():find(v221) or v226.DisplayName:lower():find(v221) then
                                    if u19(v226) then
                                        u5:Notify({
                                            Title = 'Ally Found',
                                            Content = 'User is allied, skipping command',
                                            Duration = 3,
                                        })

                                        return
                                    end

                                    local _Character9 = v226.Character

                                    if _Character9 then
                                        _Character9 = v226.Character:FindFirstChild('HumanoidRootPart')
                                    end

                                    u21 = _Character9

                                    break
                                end
                            end
                        else
                            local v228 = u51 and u51.Character

                            if v228 then
                                v228 = u51.Character:FindFirstChild('HumanoidRootPart')
                            end

                            u21 = v228
                        end
                        if u21 then
                            u20 = true
                        end
                    end
                else
                    local v229 = tonumber(v128[2]) or 3
                    local v230 = u51 and u51.Character and u51.Character:FindFirstChild('HumanoidRootPart')

                    if v230 then
                        u15.CFrame = v230.CFrame * CFrame.new(-v229, 0, 0)
                    end
                end
            elseif u51 and u51.Character then
                u15.CFrame = u51.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
            end
        else
            u13:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end

local v232, v233, v234 = pairs(_Players:GetPlayers())
local u235 = u45
local u236 = u41
local u237 = u39
local u238 = u28
local u239 = u26
local u240 = u49
local u241 = u43
local u242 = u40
local u243 = u27
local u244 = u29
local u245 = u36
local u246 = u20
local u247 = u35
local u248 = u53
local u249 = u50
local u250 = u46
local u251 = u30
local u252 = u23
local u253 = u22
local u254 = u24
local u255 = u13
local u256 = u33
local u257 = u54
local u258 = u48
local u259 = u44
local u260 = u42
local u261 = u25
local u262 = u32
local u263 = u34
local u264 = u21
local u265 = u31
local u266 = u15
local u267 = u47
local u268 = u52

while true do
    local u269

    v234, u269 = v232(v233, v234)

    if v234 == nil then
        break
    end

    u269.Chatted:Connect(function(p270)
        if u4 then
            if not u268 then
                u5:Notify({
                    Title = 'Error',
                    Content = 'The controller cannot run while stand is on!',
                    Duration = 2,
                    Image = 4483362458,
                })

                u268 = true
            end
        else
            u231(u269, p270)
        end
    end)
end

_Players.PlayerAdded:Connect(function(p271)
    p271.Chatted:Connect(function(p272)
        if u4 then
            if not u268 then
                u5:Notify({
                    Title = 'Error',
                    Content = 'The controller cannot run while stand is on!',
                    Duration = 2,
                    Image = 4483362458,
                })

                u268 = true
            end
        else
            u231(p271, p272)
        end
    end)
end)
_RunService.Heartbeat:Connect(function(p273)
    if u246 and u264 then
        u266.CFrame = u266.CFrame:Lerp(CFrame.new(u264.Position) * CFrame.new(0, 0, 3), 0.1)
    end
    if u253 then
        local v274 = u252 * 3 * p273

        u266.CFrame = u266.CFrame * CFrame.Angles(0, math.rad(v274), 0)
    end
    if u251 and u265 then
        u247 = u247 + math.rad(u263 * p273)

        local v275 = Vector3.new(math.cos(u247) * u256, u262, math.sin(u247) * u256)

        u266.CFrame = u265.CFrame + v275
    end
    if u245 and u255 then
        u255:ChangeState(Enum.HumanoidStateType.Jumping)
    end
    if u254 then
        u266.CFrame = u266.CFrame * CFrame.new(0, 0, -u261 * p273)
    end
    if u239 and u238 then
        u244 = u244 + p273

        local v276 = math.sin(u244 * u243) * 2
        local v277 = u238.Position - u238.CFrame.LookVector * (4 + v276)

        u266.CFrame = CFrame.new(v277)
    end
    if u237 then
        local _Position2 = u266.Position

        u266.CFrame = CFrame.new(_Position2.X, u242 + 5, _Position2.Z)
    end
    if u236 and u260 then
        local v279 = u260.Position - u266.Position
        local _Unit = Vector3.new(v279.X, 0, v279.Z).Unit

        u266.CFrame = CFrame.lookAt(u266.Position, u266.Position + _Unit)
    end
    if u241 and u259 then
        local v281 = Vector3.new(math.random(-4, 4), 0, math.random(-4, 4))

        u266.CFrame = CFrame.new(u259.Position + v281)
    end
    if u235 then
        u267 = u267 + p273

        local v282 = math.sin(u267 * 5) * 1.5

        u266.CFrame = u266.CFrame * CFrame.Angles(0, math.rad(u250 * p273), 0)
        u266.CFrame = u266.CFrame + Vector3.new(0, v282, 0)
    end
    if u258 and u249 then
        local v283 = Vector3.new(2, 3, 0)

        if u240 ~= 'right' then
            if u240 == 'left' then
                v283 = Vector3.new(2, 3, 0)
            end
        else
            v283 = Vector3.new(-2, 3, 0)
        end

        local v284 = u249.CFrame * CFrame.new(v283)

        u266.CFrame = u266.CFrame:Lerp(v284, 0.2)
    end
    if u248 and u257 then
        local _Character10 = u257.Character

        if _Character10 and _Character10:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart7 = _Character10.HumanoidRootPart

            u266.CFrame = CFrame.new(_HumanoidRootPart7.Position + Vector3.new(0, 3, 0))
        end
    end
end)


local u1 = {
    ['1'] = Instance.new('ScreenGui', game.CoreGui),
}

u1['1'].Name = 'AFKFARM_NOOBHUB'
u1['1'].ZIndexBehavior = Enum.ZIndexBehavior.Sibling

function dragify(p2)
    dragToggle = nil
    dragSpeed = 0.25
    dragInput = nil
    dragStart = nil
    dragPos = nil

    function updateInput(p3)
        Delta = p3.Position - dragStart
        Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + Delta.X, startPos.Y.Scale, startPos.Y.Offset + Delta.Y)

        game:GetService('TweenService'):Create(p2, TweenInfo.new(0.25), {Position = Position}):Play()
    end

    p2.InputBegan:Connect(function(p4)
        if p4.UserInputType == Enum.UserInputType.MouseButton1 or p4.UserInputType == Enum.UserInputType.Touch then
            dragToggle = true
            dragStart = p4.Position
            startPos = p2.Position

            p4.Changed:Connect(function()
                if p4.UserInputState == Enum.UserInputState.End then
                    dragToggle = false
                end
            end)
        end
    end)
    p2.InputChanged:Connect(function(p5)
        if p5.UserInputType == Enum.UserInputType.MouseMovement or p5.UserInputType == Enum.UserInputType.Touch then
            dragInput = p5
        end
    end)
    game:GetService('UserInputService').InputChanged:Connect(function(p6)
        if p6 == dragInput and dragToggle then
            updateInput(p6)
        end
    end)
end

u1['2'] = Instance.new('Frame', u1['1'])
u1['2'].BorderSizePixel = 0
u1['2'].BackgroundColor3 = Color3.fromRGB(67, 67, 67)
u1['2'].Size = UDim2.new(0, 349, 0, 236)
u1['2'].Position = UDim2.new(0.33083, 0, 0.2782, 0)
u1['2'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2'].Name = 'BG_MAIN'
u1['2'].BackgroundTransparency = 0.2

dragify(u1['2'])

u1['3'] = Instance.new('UICorner', u1['2'])
u1['3'].CornerRadius = UDim.new(0, 10)
u1['4'] = Instance.new('UIStroke', u1['2'])
u1['4'].Thickness = 2
u1['4'].Color = Color3.fromRGB(255, 255, 255)
u1['5'] = Instance.new('TextLabel', u1['2'])
u1['5'].TextWrapped = true
u1['5'].BorderSizePixel = 0
u1['5'].TextSize = 14
u1['5'].TextScaled = true
u1['5'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['5'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['5'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['5'].BackgroundTransparency = 1
u1['5'].Size = UDim2.new(0, 241, 0, 38)
u1['5'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['5'].Text = 'AFK Dupe MONEY'
u1['5'].Name = 'Title'
u1['5'].Position = UDim2.new(0.16905, 0, 0.06356, 0)
u1['6'] = Instance.new('UIGradient', u1['5'])
u1['6'].Rotation = 90
u1['6'].Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.555, Color3.fromRGB(157, 213, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(2, 146, 255)),
})
u1['7'] = Instance.new('Frame', u1['2'])
u1['7'].BorderSizePixel = 0
u1['7'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['7'].ClipsDescendants = true
u1['7'].Size = UDim2.new(0, 349, 0, 167)
u1['7'].Position = UDim2.new(0, 0, 0.25424, 0)
u1['7'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['7'].Name = 'Stats'
u1['7'].BackgroundTransparency = 1
u1['8'] = Instance.new('UIListLayout', u1['7'])
u1['8'].Padding = UDim.new(0, 5)
u1['8'].SortOrder = Enum.SortOrder.LayoutOrder
u1['9'] = Instance.new('TextLabel', u1['7'])
u1['9'].TextWrapped = true
u1['9'].BorderSizePixel = 0
u1['9'].TextSize = 14
u1['9'].TextScaled = true
u1['9'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['9'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['9'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['9'].BackgroundTransparency = 1
u1['9'].Size = UDim2.new(0, 349, 0, 23)
u1['9'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['9'].Text = 'Bag : 0/0'
u1['9'].Name = 'Bag_Label'
u1.a = Instance.new('TextLabel', u1['7'])
u1.a.TextWrapped = true
u1.a.BorderSizePixel = 0
u1.a.TextSize = 14
u1.a.TextScaled = true
u1.a.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.a.FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1.a.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.a.BackgroundTransparency = 1
u1.a.Size = UDim2.new(0, 349, 0, 23)
u1.a.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.a.Text = 'Earnings : N/A'
u1.a.Name = 'Earnings_Label'
u1.a.Position = UDim2.new(0, 0, 0.16766, 0)
u1.b = Instance.new('TextLabel', u1['7'])
u1.b.TextWrapped = true
u1.b.BorderSizePixel = 0
u1.b.TextSize = 14
u1.b.TextScaled = true
u1.b.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.b.FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1.b.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.b.BackgroundTransparency = 1
u1.b.Size = UDim2.new(0, 349, 0, 23)
u1.b.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.b.Text = 'Webhook : False'
u1.b.Name = 'Webhook_Label'
u1.b.Position = UDim2.new(0, 0, 0.33533, 0)
u1.c = Instance.new('TextLabel', u1['7'])
u1.c.TextWrapped = true
u1.c.BorderSizePixel = 0
u1.c.TextSize = 14
u1.c.TextScaled = true
u1.c.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.c.FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1.c.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.c.BackgroundTransparency = 1
u1.c.Size = UDim2.new(0, 349, 0, 23)
u1.c.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.c.Text = 'Rob Safe : False'
u1.c.Name = 'Rob Safe_Label'
u1.c.Position = UDim2.new(0, 0, 0.50299, 0)
u1.d = Instance.new('TextLabel', u1['7'])
u1.d.TextWrapped = true
u1.d.BorderSizePixel = 0
u1.d.TextSize = 14
u1.d.TextScaled = true
u1.d.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.d.FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1.d.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.d.BackgroundTransparency = 1
u1.d.Size = UDim2.new(0, 349, 0, 23)
u1.d.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.d.Text = 'Rob CashRegister : False'
u1.d.Name = 'Rob CashRegister_Label'
u1.d.Position = UDim2.new(0, 0, 0.67066, 0)
u1.e = Instance.new('TextLabel', u1['7'])
u1.e.TextWrapped = true
u1.e.BorderSizePixel = 0
u1.e.TextSize = 14
u1.e.TextScaled = true
u1.e.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.e.FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1.e.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.e.BackgroundTransparency = 1
u1.e.Size = UDim2.new(0, 349, 0, 23)
u1.e.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.e.Text = 'Delay : ' .. tostring(Delay)
u1.e.Name = 'Delay_Label'
u1.e.Position = UDim2.new(0, 0, 0.83832, 0)
u1.f = Instance.new('ImageButton', u1['2'])
u1.f.Active = false
u1.f.BorderSizePixel = 0
u1.f.BackgroundTransparency = 1
u1.f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.f.Selectable = false
u1.f.AnchorPoint = Vector2.new(0.5, 0.5)
u1.f.Size = UDim2.new(0.1796, 0, 0.13708, 0)
u1.f.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.f.Name = 'Exit_Button'
u1.f.Position = UDim2.new(0.94838, 0, -0.00922, 0)

u1.f.MouseButton1Click:Connect(function()
    u1['1']:Destroy()
end)

u1['10'] = Instance.new('Frame', u1.f)
u1['10'].BorderSizePixel = 0
u1['10'].BackgroundColor3 = Color3.fromRGB(205, 22, 77)
u1['10'].AnchorPoint = Vector2.new(0.5, 0.5)
u1['10'].Size = UDim2.new(1, 0, 0.92405, 0)
u1['10'].Position = UDim2.new(0.5, 0, 0.46203, 0)
u1['10'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['10'].Name = 'Main'
u1['11'] = Instance.new('UICorner', u1['10'])
u1['11'].CornerRadius = UDim.new(0.3, 0)
u1['12'] = Instance.new('TextLabel', u1['10'])
u1['12'].TextWrapped = true
u1['12'].BorderSizePixel = 0
u1['12'].TextSize = 20
u1['12'].TextScaled = true
u1['12'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['12'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['12'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['12'].BackgroundTransparency = 1
u1['12'].AnchorPoint = Vector2.new(0.5, 0.5)
u1['12'].Size = UDim2.new(0.99248, 0, 0.78082, 0)
u1['12'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['12'].Text = 'Exit'
u1['12'].Position = UDim2.new(0.49624, 0, 0.5, 0)
u1['13'] = Instance.new('ImageLabel', u1['10'])
u1['13'].BorderSizePixel = 0
u1['13'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['13'].AnchorPoint = Vector2.new(0.5, 0.5)
u1['13'].Image = 'rbxassetid://18197429643'
u1['13'].Size = UDim2.new(1.01195, 0, 0.94214, 0)
u1['13'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['13'].BackgroundTransparency = 1
u1['13'].Name = 'Glow'
u1['13'].Position = UDim2.new(0.48636, 0, 0.47107, 0)
u1['14'] = Instance.new('UICorner', u1['13'])
u1['14'].CornerRadius = UDim.new(0.3, 0)

local function u8(p7)
    return tostring(p7):reverse():gsub('(%d%d%d)', '%1,'):reverse():gsub('^,', '')
end

if WhiteScreen then
    local _UserInputService = game:GetService('UserInputService')
    local _RunService = game:GetService('RunService')

    _UserInputService.WindowFocusReleased:Connect(_RunService:Set3dRenderingEnabled(false))
    _UserInputService.WindowFocused:Connect(_RunService:Set3dRenderingEnabled(false))
end

spawn(function()
    while task.wait() do
        pcall(function()
            local v11, v12, v13 = pairs(game:GetService('Players').LocalPlayer.PlayerGui:GetChildren())

            while true do
                local v14

                v13, v14 = v11(v12, v13)

                if v13 == nil then
                    break
                end
                if v14:IsA('ScreenGui') and v14.Name == 'WorldMap' then
                    game:GetService('ReplicatedStorage').GeneralEvents.Spawn:FireServer('FortCassidy', true, false)
                end
            end
        end)
    end
end)
wait(5)

local _Players = game:GetService('Players')
local _Workspace = game:GetService('Workspace')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _VirtualUser = game:GetService('VirtualUser')
local _LocalPlayer = _Players.LocalPlayer
local v20 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _Humanoid = v20:FindFirstChildWhichIsA('Humanoid')
local _HumanoidRootPart = v20:FindFirstChild('HumanoidRootPart')
local _Bag = _LocalPlayer:WaitForChild('States'):WaitForChild('Bag')
local _CurrentAmount = _LocalPlayer:WaitForChild('Stats'):WaitForChild('BagSizeLevel'):WaitForChild('CurrentAmount')
local _Rob = _ReplicatedStorage:WaitForChild('GeneralEvents'):WaitForChild('Rob')
local u26 = CFrame.new(1691.53345, 104.424576, -1899.05176)

spawn(function()
    while task.wait(SendWebhookDelay or 10) do
        if OpenWebhook then
            pcall(function()
                loadstring(game:HttpGet('https://pastebin.com/raw/PrTDY9b7', true))()
            end)
        end
    end
end)

if _Humanoid then
    local v27 = _Humanoid:Clone()

    v27.Parent = v20
    _LocalPlayer.Character = nil

    v27:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
    v27:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
    v27:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
    _Humanoid:Destroy()

    _LocalPlayer.Character = v20

    local _CurrentCamera = _Workspace.CurrentCamera

    _CurrentCamera.CameraSubject = v27
    _CurrentCamera.CFrame = _CurrentCamera.CFrame
    v27.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

    local _Animate = v20:FindFirstChild('Animate')

    if _Animate then
        _Animate.Disabled = true

        task.wait(0.07)

        _Animate.Disabled = false
    end

    v27.Health = v27.MaxHealth
    _HumanoidRootPart = v20:FindFirstChild('HumanoidRootPart')
end

_LocalPlayer.Idled:Connect(function()
    _VirtualUser:CaptureController()
    _VirtualUser:ClickButton2(Vector2.new())
end)
spawn(function()
    while task.wait(Delay) do
        if CashRegister then
            pcall(function()
                local v30 = _Workspace
                local v31, v32, v33 = pairs(v30:GetChildren())

                while true do
                    local v34

                    v33, v34 = v31(v32, v33)

                    if v33 == nil then
                        break
                    end
                    if _Bag.Value >= _CurrentAmount.Value then
                        _HumanoidRootPart.CFrame = u26

                        return
                    end
                    if v34:IsA('Model') and v34.Name == 'CashRegister' then
                        local _Open = v34:FindFirstChild('Open')

                        _HumanoidRootPart.CFrame = _Open.CFrame

                        _Rob:FireServer('Register', {
                            Part = v34:FindFirstChild('Union'),
                            OpenPart = _Open,
                            ActiveValue = v34:FindFirstChild('Active'),
                            Active = true,
                        })
                    end
                end
            end)
        end
    end
end)
spawn(function()
    while task.wait(Delay) do
        if SafeFarm then
            pcall(function()
                local v36 = _Workspace
                local v37, v38, v39 = pairs(v36:GetChildren())

                while true do
                    local v40

                    v39, v40 = v37(v38, v39)

                    if v39 == nil then
                        break
                    end
                    if _Bag.Value >= _CurrentAmount.Value then
                        _HumanoidRootPart.CFrame = u26

                        return
                    end
                    if v40:IsA('Model') and (v40.Name == 'Safe' and (v40:FindFirstChild('Amount') and v40.Amount.Value > 0)) then
                        _HumanoidRootPart.CFrame = v40:FindFirstChild('Safe').CFrame

                        local _Open2 = v40:FindFirstChild('Open')

                        if _Open2 and _Open2.Value then
                            _Rob:FireServer('Safe', v40)
                        else
                            local _OpenSafe = v40:FindFirstChild('OpenSafe')

                            if _OpenSafe then
                                _OpenSafe:FireServer('Completed')
                            end

                            _Rob:FireServer('Safe', v40)
                        end
                    end
                end
            end)
        end
    end
end)

local u43 = _LocalPlayer:WaitForChild('leaderstats'):WaitForChild('$$')
local _Value = u43.Value

spawn(function()
    while task.wait(0.5) do
        pcall(function()
            local v45 = u43.Value - _Value

            u1.a.Text = 'Earnings : ' .. u8(v45)
        end)
    end
end)
spawn(function()
    while task.wait(0.5) do
        pcall(function()
            u1['9'].Text = string.format('Bag: %d/%d', _Bag.Value, _CurrentAmount.Value)
        end)
    end
end)
spawn(function()
    while task.wait(0.5) do
        pcall(function()
            u1.c.Text = 'Rob Safe : ' .. tostring(SafeFarm)
            u1.d.Text = 'Rob CashRegister : ' .. tostring(CashRegister)
            u1.b.Text = 'Webhook : ' .. tostring(OpenWebhook)
        end)
    end
end)

local function u59()
    local _huge = math.huge
    local u47 = 'https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'
    local u48 = nil
    local u49 = nil

    if not _G.FailedServerID then
        _G.FailedServerID = {}
    end

    local function u54()
        u49 = game:GetService('HttpService'):JSONDecode(game:HttpGetAsync(u47))

        local v50, v51, v52 = pairs(u49.data)

        while true do
            local u53

            v52, u53 = v50(v51, v52)

            if v52 == nil then
                break
            end

            pcall(function()
                if type(u53) == 'table' and (u53.id and (u53.playing and (tonumber(_huge) > tonumber(u53.playing) and not table.find(_G.FailedServerID, u53.id)))) then
                    _huge = u53.playing
                    u48 = u53.id
                end
            end)
        end
    end

    function getservers()
        pcall(u54)

        local v55, v56, v57 = pairs(u49)

        while true do
            local v58

            v57, v58 = v55(v56, v57)

            if v57 == nil then
                break
            end
            if v57 == 'nextPageCursor' then
                if u47:find('&cursor=') then
                    u47 = u47:gsub(u47:sub((u47:find('&cursor='))), '')
                end

                u47 = u47 .. '&cursor=' .. v58

                pcall(getservers)
            end
        end
    end

    pcall(getservers)
    wait()

    if u48 ~= game.JobId then
        local _ = _huge ~= #game:GetService('Players'):GetChildren() - 1
    end

    table.insert(_G.FailedServerID, u48)
    game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, u48)
end

spawn(function()
    while wait(HOPEDelay) do
        pcall(function()
            u59()
        end)
    end
end)

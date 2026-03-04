
local v1 = getgenv and getgenv() or _G

if v1.__XD_SPAM_PANEL__ then
    return
else
    v1.__XD_SPAM_PANEL__ = true

    repeat
        task.wait()
    until game and game.IsLoaded and game:IsLoaded()

    local _Players = game:GetService('Players')
    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local _StarterGui = game:GetService('StarterGui')
    local _CoreGui = game:GetService('CoreGui')
    local _LocalPlayer = _Players.LocalPlayer
    local u7 = false
    local u8 = {
        'rocket',
        'balloon',
        'inverse',
        'tiny',
    }

    local function u12(p9, p10, p11)
        if u7 then
            pcall(function()
                _StarterGui:SetCore('SendNotification', {
                    Title = p9,
                    Text = p10,
                    Duration = p11 or 3,
                })
            end)
        end
    end

    local u20 = (function(p13)
        local v14 = os.clock()
        local _Packages = _ReplicatedStorage:FindFirstChild('Packages')
        local v16 = p13 or 6

        while not _Packages do
            if v16 < os.clock() - v14 then
                return nil
            end

            task.wait(0.1)

            _Packages = _ReplicatedStorage:FindFirstChild('Packages')
        end

        local _Net = _Packages:FindFirstChild('Net')

        while not _Net do
            if v16 < os.clock() - v14 then
                return nil
            end

            task.wait(0.1)

            _Net = _Packages:FindFirstChild('Net')
        end

        local _REAdminPanelServiceExecuteCommand = _Net:FindFirstChild('RE/AdminPanelService/ExecuteCommand')
        local v19 = v14 + v16

        while not _REAdminPanelServiceExecuteCommand and os.clock() < v19 do
            task.wait(0.1)

            _REAdminPanelServiceExecuteCommand = _Packages:FindFirstChild('Net')

            if _REAdminPanelServiceExecuteCommand then
                _REAdminPanelServiceExecuteCommand = _Packages.Net:FindFirstChild('RE/AdminPanelService/ExecuteCommand')
            end
        end

        return _REAdminPanelServiceExecuteCommand
    end)(6)

    if u20 and u20:IsA('RemoteEvent') then
        local function u23(p21)
            local v22 = p21.DisplayName or ''

            if v22 == '' or v22 == p21.Name then
                return '@' .. p21.Name
            else
                return string.format('%s  (@%s)', v22, p21.Name)
            end
        end

        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Name = 'xd_spam_gui'
        _ScreenGui.ResetOnSpawn = false
        _ScreenGui.IgnoreGuiInset = true
        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _ScreenGui.Parent = _CoreGui:FindFirstChildOfClass('ScreenGui') and _CoreGui and _CoreGui or (_LocalPlayer:FindFirstChildOfClass('PlayerGui') or _CoreGui)

        local _Frame = Instance.new('Frame')

        _Frame.Name = 'Root'
        _Frame.Size = UDim2.fromOffset(300, 380)
        _Frame.Position = UDim2.fromOffset(40, 120)
        _Frame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
        _Frame.BorderSizePixel = 0
        _Frame.BackgroundTransparency = 0.08
        _Frame.Parent = _ScreenGui

        local _UIStroke = Instance.new('UIStroke')

        _UIStroke.Thickness = 1
        _UIStroke.Color = Color3.fromRGB(255, 70, 85)
        _UIStroke.Transparency = 0.25
        _UIStroke.Parent = _Frame

        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0, 12)
        _UICorner.Parent = _Frame

        local _Frame2 = Instance.new('Frame')

        _Frame2.Name = 'TopBar'
        _Frame2.Size = UDim2.new(1, 0, 0, 36)
        _Frame2.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
        _Frame2.BorderSizePixel = 0
        _Frame2.Parent = _Frame

        local _UICorner2 = Instance.new('UICorner')

        _UICorner2.CornerRadius = UDim.new(0, 12)
        _UICorner2.Parent = _Frame2

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Name = 'Title'
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Size = UDim2.new(1, -90, 1, 0)
        _TextLabel.Position = UDim2.fromOffset(12, 0)
        _TextLabel.Font = Enum.Font.GothamBold
        _TextLabel.TextSize = 16
        _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel.TextColor3 = Color3.fromRGB(235, 235, 235)
        _TextLabel.Text = 'xd spam'
        _TextLabel.Parent = _Frame2

        local _TextButton = Instance.new('TextButton')

        _TextButton.Text = 'Refresh'
        _TextButton.AutoButtonColor = true
        _TextButton.Font = Enum.Font.Gotham
        _TextButton.TextSize = 14
        _TextButton.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
        _TextButton.TextColor3 = Color3.fromRGB(235, 235, 235)
        _TextButton.Size = UDim2.fromOffset(80, 26)
        _TextButton.Position = UDim2.new(1, -86, 0, 5)
        _TextButton.Parent = _Frame2

        local _UICorner3 = Instance.new('UICorner')

        _UICorner3.CornerRadius = UDim.new(0, 8)
        _UICorner3.Parent = _TextButton

        local _Frame3 = Instance.new('Frame')

        _Frame3.Name = 'Holder'
        _Frame3.BackgroundTransparency = 1
        _Frame3.Size = UDim2.new(1, -16, 1, -52)
        _Frame3.Position = UDim2.fromOffset(8, 44)
        _Frame3.Parent = _Frame

        local _ScrollingFrame = Instance.new('ScrollingFrame')

        _ScrollingFrame.Name = 'List'
        _ScrollingFrame.Active = true
        _ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
        _ScrollingFrame.ScrollBarThickness = 6
        _ScrollingFrame.BackgroundTransparency = 1
        _ScrollingFrame.BorderSizePixel = 0
        _ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
        _ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0)
        _ScrollingFrame.Parent = _Frame3

        local _UIListLayout = Instance.new('UIListLayout')

        _UIListLayout.Padding = UDim.new(0, 6)
        _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        _UIListLayout.Parent = _ScrollingFrame

        local _UIPadding = Instance.new('UIPadding')

        _UIPadding.PaddingTop = UDim.new(0, 4)
        _UIPadding.PaddingLeft = UDim.new(0, 2)
        _UIPadding.PaddingRight = UDim.new(0, 2)
        _UIPadding.PaddingBottom = UDim.new(0, 8)
        _UIPadding.Parent = _ScrollingFrame

        local u37 = false
        local u38 = nil
        local u39 = nil

        local function u42(p40)
            local v41 = p40.Position - u38

            _Frame.Position = UDim2.fromOffset(u39.X.Offset + v41.X, u39.Y.Offset + v41.Y)
        end

        _Frame2.InputBegan:Connect(function(p43)
            if p43.UserInputType == Enum.UserInputType.MouseButton1 then
                u37 = true
                u38 = p43.Position
                u39 = _Frame.Position

                p43.Changed:Connect(function()
                    if p43.UserInputState == Enum.UserInputState.End then
                        u37 = false
                    end
                end)
            end
        end)
        _Frame2.InputChanged:Connect(function(p44)
            if p44.UserInputType == Enum.UserInputType.MouseMovement and u37 then
                u42(p44)
            end
        end)

        local function u50(p45)
            if p45 and p45.Parent == _Players then
                task.spawn(function()
                    local v46, v47, v48 = ipairs(u8)

                    while true do
                        local u49

                        v48, u49 = v46(v47, v48)

                        if v48 == nil then
                            break
                        end

                        pcall(function()
                            u20:FireServer(p45, u49)
                        end)
                    end

                    u12('Sent', string.format('\u{fffd}\u{fffd} %s (%d cmds)', p45.Name, #u8), 2)
                end)
            end
        end
        local function u54(p51)
            local _TextButton2 = Instance.new('TextButton')

            _TextButton2.Name = 'P_' .. p51.UserId
            _TextButton2.Size = UDim2.new(1, -6, 0, 34)
            _TextButton2.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
            _TextButton2.TextColor3 = Color3.fromRGB(235, 235, 235)
            _TextButton2.Font = Enum.Font.Gotham
            _TextButton2.TextSize = 14
            _TextButton2.AutoButtonColor = true
            _TextButton2.TextXAlignment = Enum.TextXAlignment.Left
            _TextButton2.Text = '  ' .. u23(p51)

            local _UICorner4 = Instance.new('UICorner')

            _UICorner4.CornerRadius = UDim.new(0, 8)
            _UICorner4.Parent = _TextButton2

            _TextButton2.MouseEnter:Connect(function()
                _TextButton2.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
            end)
            _TextButton2.MouseLeave:Connect(function()
                _TextButton2.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
            end)
            _TextButton2.Activated:Connect(function()
                u50(p51)
            end)

            return _TextButton2
        end
        local function v73()
            local v55 = _ScrollingFrame
            local v56, v57, v58 = ipairs(v55:GetChildren())

            while true do
                local v59

                v58, v59 = v56(v57, v58)

                if v58 == nil then
                    break
                end
                if v59:IsA('TextButton') then
                    v59:Destroy()
                end
            end

            local v60 = _Players
            local v61, v62, v63 = ipairs(v60:GetPlayers())
            local v64 = {}

            while true do
                local v65

                v63, v65 = v61(v62, v63)

                if v63 == nil then
                    break
                end
                if v65 ~= _LocalPlayer then
                    table.insert(v64, v65)
                end
            end

            table.sort(v64, function(p66, p67)
                return p66.Name:lower() < p67.Name:lower()
            end)

            local v68, v69, v70 = ipairs(v64)

            while true do
                local v71

                v70, v71 = v68(v69, v70)

                if v70 == nil then
                    break
                end

                u54(v71).Parent = _ScrollingFrame
            end

            task.defer(function()
                local _AbsoluteContentSize = _UIListLayout.AbsoluteContentSize

                _ScrollingFrame.CanvasSize = UDim2.fromOffset(0, _AbsoluteContentSize.Y + 16)
            end)
        end

        local v74 = _UIListLayout

        _UIListLayout.GetPropertyChangedSignal(v74, 'AbsoluteContentSize'):Connect(function()
            local _AbsoluteContentSize2 = _UIListLayout.AbsoluteContentSize

            _ScrollingFrame.CanvasSize = UDim2.fromOffset(0, _AbsoluteContentSize2.Y + 16)
        end)
        _TextButton.MouseButton1Click:Connect(v73)
        _Players.PlayerAdded:Connect(v73)
        _Players.PlayerRemoving:Connect(v73)
        v73()
        u12('xd spam ready', 'Click a player to run instant rocket/balloon/inverse/tiny', 4)
    else
        u12('Missing Remote', 'RE/AdminPanelService/ExecuteCommand not found', 5)
    end
end

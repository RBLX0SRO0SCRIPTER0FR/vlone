
local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local _CoreGui = game:GetService('CoreGui')

if getgenv().RobloxCore then
    getgenv().RobloxCore:Destroy()
end

local u7 = {}

getgenv().RobloxCore = u7
u7.Settings = {
    DistanceInFront = 25,
    BuildDelay = 0.01,
    BuildOffset = Vector3.new(0, 0, 0),
    BuildRotation = 0,
}
u7.State = {
    isBuilding = false,
    isPaused = false,
    stopRequested = false,
    currentSourceModel = nil,
    builtParts = {},
    guiVisible = true,
}

local _LocalPlayer = _Players.LocalPlayer

local function u10()
    local v9 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

    if v9 then
        v9 = v9:FindFirstChild('HumanoidRootPart')
    end

    return v9
end

local u11 = nil
local u12 = nil

pcall(function()
    u11 = _ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('BuildEvent')
    u12 = workspace:WaitForChild('Map'):WaitForChild('Destructible'):WaitForChild('Buildable')
end)

function u7.waitForNewPart(_, p13)
    local v14 = p13 or 2
    local u15 = nil
    local v17 = u12.DescendantAdded:Connect(function(p16)
        if p16:IsA('BasePart') and not table.find(u7.State.builtParts, p16) then
            u15 = p16
        end
    end)
    local v18 = tick()

    while not u15 and tick() - v18 < v14 do
        _RunService.Heartbeat:Wait()
    end

    v17:Disconnect()

    return u15
end
function u7.LoadAsset(_, p19)
    if u7.State.currentSourceModel then
        u7.State.currentSourceModel:Destroy()
    end

    u7.State.currentSourceModel = nil
    u7.GUI.InfoLabel.Text = 'Loading model...'

    local v20, v21 = pcall(game.GetObjects, game, 'rbxassetid://' .. p19)

    if v20 and (v21 and #v21 > 0) then
        local v22 = v21[1]
        local v23

        if v22:IsA('Model') then
            v23 = v22
        else
            v23 = Instance.new('Model')
            v23.Name = v22.Name
            v22.Parent = v23
        end

        local v24, v25, v26 = ipairs(v23:GetDescendants())
        local v27 = {}

        while true do
            local v28

            v26, v28 = v24(v25, v26)

            if v26 == nil then
                break
            end
            if not (v28:IsA('BasePart') or (v28:IsA('Model') or v28:IsA('Folder'))) then
                table.insert(v27, v28)
            end
        end

        local v29 = #v27
        local v30, v31, v32 = ipairs(v27)

        while true do
            local u33

            v32, u33 = v30(v31, v32)

            if v32 == nil then
                break
            end

            pcall(function()
                u33:Destroy()
            end)
        end

        v23.Parent = _CoreGui
        v23.Name = 'RBXCORE_SourceModel'

        if not v23:GetPivot() then
            v23:PivotTo(v23:GetExtentsSize())
        end

        u7.State.currentSourceModel = v23

        local v34 = 'Model Loaded: ' .. v23.Name:sub(1, 20)

        if v29 > 0 then
            v34 = v34 .. string.format(' (%d Ready To Build)', v29)
        end

        u7.GUI.InfoLabel.Text = v34

        u7:UpdateInfoTab()
    else
        u7.GUI.InfoLabel.Text = 'Error: Failed to load asset.'
    end

    u7:UpdateGUIState()
end
function u7.DestroyLastBuild(_)
    if #u7.State.builtParts ~= 0 then
        u11:FireServer('Delete', u7.State.builtParts)
        table.clear(u7.State.builtParts)

        u7.GUI.InfoLabel.Text = 'Last build destroyed.'
    else
        u7.GUI.InfoLabel.Text = 'Nothing to destroy.'
    end
end
function u7.BuildModel(_)
    if u7.State.isBuilding or not (u7.State.currentSourceModel and u11) then
        return
    end

    local _State = u7.State

    u7.State.stopRequested = false
    _State.isBuilding = true

    u7:UpdateGUIState()

    local v36 = u10()
    local v37, v38, v39 = ipairs(u7.State.currentSourceModel:GetDescendants())
    local v40 = {}

    while true do
        local v41

        v39, v41 = v37(v38, v39)

        if v39 == nil then
            break
        end
        if v41:IsA('BasePart') then
            table.insert(v40, v41)
        end
    end

    if not v36 or #v40 == 0 then
        u7.State.isBuilding = false

        u7:UpdateGUIState()

        u7.GUI.InfoLabel.Text = #v40 == 0 and 'Model has no parts to build.' or 'Player root not found.'

        return
    end

    local v42 = CFrame.Angles(0, math.rad(u7.Settings.BuildRotation), 0)
    local v43 = CFrame.new(u7.Settings.BuildOffset.X, u7.Settings.BuildOffset.Y, u7.Settings.BuildOffset.Z - u7.Settings.DistanceInFront)
    local v44 = v36.CFrame * v43 * v42
    local v45 = u7.State.currentSourceModel:GetPivot()

    table.clear(u7.State.builtParts)

    local v46 = #v40
    local v47, v48, v49 = ipairs(v40)

    while true do
        local v50

        v49, v50 = v47(v48, v49)

        if v49 == nil or u7.State.stopRequested then
            break
        end

        local v51 = v49

        while u7.State.isPaused do
            u7.GUI.StatusLabel.Text = 'Paused'

            task.wait(0.1)

            if u7.State.stopRequested then
                break
            end
        end

        if u7.State.stopRequested then
            break
        end

        u7.GUI.StatusLabel.Text = string.format('Building (%d/%d)', v51, v46)

        u7.GUI.ProgressBar:TweenSize(UDim2.new(v51 / v46, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true)

        local v52 = v44 * v45:ToObjectSpace(v50.CFrame)

        u11:FireServer('Create', v50:IsA('WedgePart') and 'Wedge' or (v50:IsA('TrussPart') and 'Truss' or 'Part'), v52.Position)

        local v53 = u7:waitForNewPart(2)

        if v53 then
            u11:FireServer('Move', {
                {
                    v53,
                    v52,
                    v50.Size,
                },
            })
            u11:FireServer('Color', {v53}, v50.Color)
            u11:FireServer('Material', {v53}, v50.Material.Name)
            u11:FireServer('Transparency', {v53}, tostring(v50.Transparency))
            table.insert(u7.State.builtParts, v53)
        else
            warn('[JJS] Timed out waiting for new part from server Skipping this part')
        end

        task.wait(u7.Settings.BuildDelay)
    end

    local v54 = u7.State.stopRequested and 'Build complete' or 'Build complete'

    if v54 == 'Build complete' and u7.State.currentSourceModel then
        u7.State.currentSourceModel:Destroy()

        u7.State.currentSourceModel = nil
        u7.GUI.InfoLabel.Text = 'Build complete'
        v54 = 'Build complete'
    end

    u7.GUI.StatusLabel.Text = v54

    local _State2 = u7.State

    u7.State.isPaused = false
    _State2.isBuilding = false

    u7.GUI.ProgressBar:TweenSize(UDim2.new(0, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    u7:UpdateInfoTab()
    u7:UpdateGUIState()
end
function u7.CreateGUI(_)
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'RobloxCore'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    u7.GUI = {Parent = _ScreenGui}

    local _Frame = Instance.new('Frame')

    _Frame.Name = 'MainFrame'
    _Frame.Size = UDim2.new(0, 0, 0, 0)
    _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame.BackgroundColor3 = Color3.fromRGB(28, 29, 33)
    _Frame.BorderSizePixel = 0
    _Frame.ClipsDescendants = true
    _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame.Parent = _ScreenGui
    _Frame.Draggable = true
    _Frame.Active = false
    u7.GUI.MainFrame = _Frame
    Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)
    Instance.new('UIStroke', _Frame).Color = Color3.fromRGB(60, 60, 60)

    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(1, 0, 0, 40)
    _Frame2.BackgroundColor3 = Color3.fromRGB(20, 20, 22)
    _Frame2.BorderSizePixel = 0
    _Frame2.Parent = _Frame

    _Frame2.MouseEnter:Connect(function()
        _Frame.Active = true
    end)
    _Frame2.MouseLeave:Connect(function()
        _Frame.Active = false
    end)

    local _UIGradient = Instance.new('UIGradient', _Frame2)

    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 0, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 180, 255)),
    })
    _UIGradient.Rotation = 45

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, -10, 1, 0)
    _TextLabel.Position = UDim2.fromScale(0.02, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.Text = 'JJS Auto Builder'
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextSize = 18
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel.Parent = _Frame2

    local _Frame3 = Instance.new('Frame', _Frame)

    _Frame3.Size = UDim2.new(1, 0, 0, 35)
    _Frame3.Position = UDim2.new(0, 0, 0, 40)
    _Frame3.BackgroundTransparency = 1

    local u62 = {}
    local u63 = {}

    local function v68(p64, p65)
        local _TextButton = Instance.new('TextButton', _Frame3)

        _TextButton.Size = UDim2.new(0.333, 0, 1, 0)
        _TextButton.Position = UDim2.new(p65, 0, 0, 0)
        _TextButton.BackgroundColor3 = Color3.fromRGB(40, 42, 48)
        _TextButton.TextColor3 = Color3.fromRGB(180, 180, 180)
        _TextButton.Text = p64:upper()
        _TextButton.Font = Enum.Font.GothamSemibold
        _TextButton.TextSize = 14
        _TextButton.BorderSizePixel = 0
        u62[p64] = _TextButton

        local _Frame4 = Instance.new('Frame', _Frame)

        _Frame4.Size = UDim2.new(1, 0, 1, -75)
        _Frame4.Position = UDim2.new(0, 0, 0, 75)
        _Frame4.BackgroundTransparency = 1
        _Frame4.Visible = false
        u63[p64] = _Frame4
    end

    v68('Build', 0)
    v68('Options', 0.333)
    v68('Info', 0.666)

    local u69 = 'Build'

    u63[u69].Visible = true
    u62[u69].TextColor3 = Color3.fromRGB(255, 255, 255)
    u62[u69].BackgroundColor3 = Color3.fromRGB(28, 29, 33)

    local v70, v71, u72 = pairs(u62)
    local v73 = _Frame
    local u74 = u63
    local u75 = u62

    while true do
        local v76

        u72, v76 = v70(v71, u72)

        if u72 == nil then
            break
        end

        v76.MouseButton1Click:Connect(function()
            if u72 ~= u69 then
                u75[u69].TextColor3 = Color3.fromRGB(180, 180, 180)
                u75[u69].BackgroundColor3 = Color3.fromRGB(40, 42, 48)
                u74[u69].Visible = false
                u69 = u72
                u75[u72].TextColor3 = Color3.fromRGB(255, 255, 255)
                u75[u72].BackgroundColor3 = Color3.fromRGB(28, 29, 33)
                u74[u72].Visible = true
            end
        end)
    end

    u7.GUI.InfoLabel = Instance.new('TextLabel', v73)
    u7.GUI.InfoLabel.Size = UDim2.new(1, -20, 0, 20)
    u7.GUI.InfoLabel.Position = UDim2.new(0, 10, 1, -30)
    u7.GUI.InfoLabel.BackgroundTransparency = 1
    u7.GUI.InfoLabel.Font = Enum.Font.Gotham
    u7.GUI.InfoLabel.TextSize = 14
    u7.GUI.InfoLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
    u7.GUI.InfoLabel.Text = 'Get Asset from: create.roblox.com/store/models'

    local _Build = u74.Build
    local _TextBox = Instance.new('TextBox', _Build)

    _TextBox.Size = UDim2.new(1, -120, 0, 40)
    _TextBox.Position = UDim2.new(0, 10, 0, 15)
    _TextBox.BackgroundColor3 = Color3.fromRGB(40, 42, 48)
    _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox.PlaceholderText = 'Roblox Asset ID...'
    _TextBox.Font = Enum.Font.Gotham
    _TextBox.TextSize = 16
    Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)
    u7.GUI.AssetIdBox = _TextBox

    local _TextButton2 = Instance.new('TextButton', _Build)

    _TextButton2.Size = UDim2.new(0, 100, 0, 40)
    _TextButton2.Position = UDim2.new(1, -110, 0, 15)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(0, 119, 255)
    _TextButton2.Text = 'Load'
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.Font = Enum.Font.GothamBold
    _TextButton2.TextSize = 16
    Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 6)
    u7.GUI.LoadButton = _TextButton2

    local _Frame5 = Instance.new('Frame', _Build)

    _Frame5.Size = UDim2.new(1, -20, 0, 30)
    _Frame5.Position = UDim2.new(0, 10, 0, 70)
    _Frame5.BackgroundColor3 = Color3.fromRGB(40, 42, 48)
    Instance.new('UICorner', _Frame5).CornerRadius = UDim.new(0, 8)

    local _Frame6 = Instance.new('Frame', _Frame5)

    _Frame6.Size = UDim2.new(0, 0, 1, 0)
    _Frame6.BackgroundColor3 = Color3.fromRGB(0, 255, 127)
    Instance.new('UICorner', _Frame6).CornerRadius = UDim.new(0, 8)
    Instance.new('UIGradient', _Frame6).Rotation = 90
    u7.GUI.ProgressBar = _Frame6
    u7.GUI.StatusLabel = Instance.new('TextLabel', _Frame5)
    u7.GUI.StatusLabel.Size = UDim2.fromScale(1, 1)
    u7.GUI.StatusLabel.BackgroundTransparency = 1
    u7.GUI.StatusLabel.Font = Enum.Font.GothamBold
    u7.GUI.StatusLabel.Text = 'Idle'
    u7.GUI.StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    u7.GUI.StatusLabel.TextSize = 14

    local _TextButton3 = Instance.new('TextButton', _Build)

    _TextButton3.Size = UDim2.new(1, -20, 0, 50)
    _TextButton3.Position = UDim2.new(0, 10, 1, -140)
    _TextButton3.BackgroundColor3 = Color3.fromRGB(0, 191, 110)
    _TextButton3.Text = 'Build'
    _TextButton3.Font = Enum.Font.GothamBlack
    _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton3.TextSize = 24
    Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 8)
    u7.GUI.BuildButton = _TextButton3

    local _Frame7 = Instance.new('Frame', _Build)

    _Frame7.Size = UDim2.new(1, -20, 0, 40)
    _Frame7.Position = UDim2.new(0, 10, 1, -80)
    _Frame7.BackgroundTransparency = 1

    local _TextButton4 = Instance.new('TextButton', _Frame7)

    _TextButton4.Size = UDim2.new(0.333, -5, 1, 0)
    _TextButton4.BackgroundColor3 = Color3.fromRGB(255, 180, 0)
    _TextButton4.Text = 'Pause'
    _TextButton4.Font = Enum.Font.GothamBold
    _TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton4.TextSize = 14
    Instance.new('UICorner', _TextButton4).CornerRadius = UDim.new(0, 6)
    u7.GUI.PauseButton = _TextButton4

    local _TextButton5 = Instance.new('TextButton', _Frame7)

    _TextButton5.Size = UDim2.new(0.333, -5, 1, 0)
    _TextButton5.Position = UDim2.fromScale(0.333, 0)
    _TextButton5.BackgroundColor3 = Color3.fromRGB(230, 60, 60)
    _TextButton5.Text = 'Stop'
    _TextButton5.Font = Enum.Font.GothamBold
    _TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton5.TextSize = 14
    Instance.new('UICorner', _TextButton5).CornerRadius = UDim.new(0, 6)
    u7.GUI.StopButton = _TextButton5

    local _TextButton6 = Instance.new('TextButton', _Frame7)

    _TextButton6.Size = UDim2.new(0.333, -5, 1, 0)
    _TextButton6.Position = UDim2.fromScale(0.666, 0)
    _TextButton6.BackgroundColor3 = Color3.fromRGB(180, 40, 180)
    _TextButton6.Text = 'Destroy'
    _TextButton6.Font = Enum.Font.GothamBold
    _TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton6.TextSize = 14
    Instance.new('UICorner', _TextButton6).CornerRadius = UDim.new(0, 6)
    u7.GUI.DestroyButton = _TextButton6

    local _Options = u74.Options

    local function v109(p88, p89, p90, p91, p92, p93)
        local _Frame8 = Instance.new('Frame', p88)

        _Frame8.BackgroundTransparency = 1
        _Frame8.Size = UDim2.new(1, -20, 0, 50)

        local _TextLabel2 = Instance.new('TextLabel', _Frame8)

        _TextLabel2.Size = UDim2.new(0.5, 0, 0, 20)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.Font = Enum.Font.Gotham
        _TextLabel2.Text = p89
        _TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
        _TextLabel2.TextSize = 14
        _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

        local _TextLabel3 = Instance.new('TextLabel', _Frame8)

        _TextLabel3.Size = UDim2.new(0.5, 0, 0, 20)
        _TextLabel3.Position = UDim2.fromScale(0.5, 0)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Font = Enum.Font.GothamBold
        _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel3.TextSize = 14
        _TextLabel3.TextXAlignment = Enum.TextXAlignment.Right

        local _Frame9 = Instance.new('Frame', _Frame8)

        _Frame9.Size = UDim2.new(1, 0, 0, 8)
        _Frame9.Position = UDim2.new(0, 0, 0, 25)
        _Frame9.BackgroundColor3 = Color3.fromRGB(40, 42, 48)
        Instance.new('UICorner', _Frame9).CornerRadius = UDim.new(1, 0)

        local _Frame10 = Instance.new('Frame', _Frame9)

        _Frame10.BackgroundColor3 = Color3.fromRGB(0, 180, 255)
        Instance.new('UICorner', _Frame10).CornerRadius = UDim.new(1, 0)

        local _Frame11 = Instance.new('Frame', _Frame9)

        _Frame11.Size = UDim2.new(0, 16, 0, 16)
        _Frame11.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame11.Position = UDim2.fromScale(0, 0.5)
        _Frame11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Instance.new('UICorner', _Frame11).CornerRadius = UDim.new(1, 0)

        local u100 = false

        local function u104(p101)
            local v102 = math.clamp((p101.X - _Frame9.AbsolutePosition.X) / _Frame9.AbsoluteSize.X, 0, 1)
            local v103 = p90 + (p91 - p90) * v102

            _Frame10.Size = UDim2.new(v102, 0, 1, 0)
            _Frame11.Position = UDim2.fromScale(v102, 0.5)
            _TextLabel3.Text = string.format('%.2f', v103)

            if p93 then
                p93(v103)
            end
        end

        _Frame9.InputBegan:Connect(function(p105)
            if p105.UserInputType == Enum.UserInputType.MouseButton1 then
                u100 = true

                u104(p105.Position)
            end
        end)
        _UserInputService.InputEnded:Connect(function(p106)
            if p106.UserInputType == Enum.UserInputType.MouseButton1 then
                u100 = false
            end
        end)
        _UserInputService.InputChanged:Connect(function(p107)
            if u100 and p107.UserInputType == Enum.UserInputType.MouseMovement then
                u104(p107.Position)
            end
        end)

        local v108 = (p92 - p90) / (p91 - p90)

        _Frame10.Size = UDim2.new(v108, 0, 1, 0)
        _Frame11.Position = UDim2.fromScale(v108, 0.5)
        _TextLabel3.Text = string.format('%.2f', p92)

        return _Frame8
    end

    v109(_Options, 'Build Delay (ms)', 0.1, 200, u7.Settings.BuildDelay * 1000, function(p110)
        u7.Settings.BuildDelay = p110 / 1000
    end).Position = UDim2.new(0, 10, 0, 10)
    v109(_Options, 'Rotation (Y-Axis)', -180, 180, u7.Settings.BuildRotation, function(p111)
        u7.Settings.BuildRotation = p111
    end).Position = UDim2.new(0, 10, 0, 60)
    v109(_Options, 'Offset X', -50, 50, u7.Settings.BuildOffset.X, function(p112)
        u7.Settings.BuildOffset = Vector3.new(p112, u7.Settings.BuildOffset.Y, u7.Settings.BuildOffset.Z)
    end).Position = UDim2.new(0, 10, 0, 110)
    v109(_Options, 'Offset Y', -50, 50, u7.Settings.BuildOffset.Y, function(p113)
        u7.Settings.BuildOffset = Vector3.new(u7.Settings.BuildOffset.X, p113, u7.Settings.BuildOffset.Z)
    end).Position = UDim2.new(0, 10, 0, 160)
    v109(_Options, 'Offset Z (Forward)', -50, 50, u7.Settings.BuildOffset.Z, function(p114)
        u7.Settings.BuildOffset = Vector3.new(u7.Settings.BuildOffset.X, u7.Settings.BuildOffset.Y, p114)
    end).Position = UDim2.new(0, 10, 0, 210)

    local _Info = u74.Info

    local function v121(p116, p117)
        local _Frame12 = Instance.new('Frame', p116)

        _Frame12.Size = UDim2.new(1, 0, 0, 25)
        _Frame12.BackgroundTransparency = 1

        local _TextLabel4 = Instance.new('TextLabel', _Frame12)

        _TextLabel4.Size = UDim2.new(0.5, 0, 1, 0)
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.Font = Enum.Font.Gotham
        _TextLabel4.TextColor3 = Color3.fromRGB(180, 180, 180)
        _TextLabel4.Text = p117 .. ':'
        _TextLabel4.TextSize = 14
        _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left

        local _TextLabel5 = Instance.new('TextLabel', _Frame12)

        _TextLabel5.Size = UDim2.new(0.5, -10, 1, 0)
        _TextLabel5.Position = UDim2.fromScale(0.5, 0)
        _TextLabel5.BackgroundTransparency = 1
        _TextLabel5.Font = Enum.Font.GothamBold
        _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel5.Text = 'N/A'
        _TextLabel5.TextSize = 14
        _TextLabel5.TextXAlignment = Enum.TextXAlignment.Right

        return _Frame12, _TextLabel5
    end

    local v122, v123 = v121(_Info, 'Model Name')

    v122.Position = UDim2.new(0, 10, 0, 15)

    local v124, v125 = v121(_Info, 'Part Count')

    v124.Position = UDim2.new(0, 10, 0, 45)

    local v126, v127 = v121(_Info, 'Script Count')

    v126.Position = UDim2.new(0, 10, 0, 75)
    u7.GUI.ModelName = v123
    u7.GUI.PartCount = v125
    u7.GUI.ScriptCount = v127

    local _TextLabel6 = Instance.new('TextLabel', _Info)

    _TextLabel6.Size = UDim2.new(1, -20, 0, 50)
    _TextLabel6.Position = UDim2.new(0, 10, 1, -60)
    _TextLabel6.BackgroundTransparency = 1
    _TextLabel6.Font = Enum.Font.Gotham
    _TextLabel6.TextColor3 = Color3.fromRGB(150, 150, 150)
    _TextLabel6.Text = 'JJS Auto Builder\nRelease v1.0.0'
    _TextLabel6.TextSize = 14
    _TextLabel6.TextWrapped = true
    _ScreenGui.Parent = _CoreGui

    _TweenService:Create(v73, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 340, 0, 420),
    }):Play()
    u7:UpdateGUIState()
end
function u7.UpdateGUIState(_)
    local _GUI = u7.GUI
    local _State3 = u7.State
    local v131 = _State3.currentSourceModel ~= nil
    local _BuildButton = _GUI.BuildButton
    local v133

    if v131 then
        v133 = not _State3.isBuilding
    else
        v133 = v131
    end

    _BuildButton.Selectable = v133
    _GUI.BuildButton.BackgroundColor3 = v131 and not _State3.isBuilding and Color3.fromRGB(0, 191, 110) or Color3.fromRGB(50, 80, 70)
    _GUI.PauseButton.Selectable = _State3.isBuilding
    _GUI.PauseButton.BackgroundColor3 = _State3.isBuilding and (_State3.isPaused and Color3.fromRGB(0, 180, 100) or Color3.fromRGB(255, 180, 0)) or Color3.fromRGB(120, 90, 0)
    _GUI.PauseButton.Text = _State3.isPaused and 'Resume' or 'Pause'
    _GUI.StopButton.Selectable = _State3.isBuilding
    _GUI.StopButton.BackgroundColor3 = _State3.isBuilding and Color3.fromRGB(230, 60, 60) or Color3.fromRGB(110, 30, 30)
    _GUI.DestroyButton.Selectable = not _State3.isBuilding
    _GUI.DestroyButton.BackgroundColor3 = not _State3.isBuilding and Color3.fromRGB(180, 40, 180) or Color3.fromRGB(90, 20, 90)
    _GUI.LoadButton.Selectable = not _State3.isBuilding
end
function u7.UpdateInfoTab(_)
    local _currentSourceModel = u7.State.currentSourceModel

    if _currentSourceModel then
        local v135, v136, v137 = ipairs(_currentSourceModel:GetDescendants())
        local v138 = 0
        local v139 = 0

        while true do
            local v140

            v137, v140 = v135(v136, v137)

            if v137 == nil then
                break
            end
            if v140:IsA('BasePart') then
                v139 = v139 + 1
            end
            if v140:IsA('Script') or v140:IsA('LocalScript') then
                v138 = v138 + 1
            end
        end

        u7.GUI.ModelName.Text = _currentSourceModel.Name
        u7.GUI.PartCount.Text = tostring(v139)
        u7.GUI.ScriptCount.Text = tostring(v138)
    else
        local _ModelName = u7.GUI.ModelName
        local _PartCount = u7.GUI.PartCount

        u7.GUI.ScriptCount.Text = 'N/A'
        _PartCount.Text = 'N/A'
        _ModelName.Text = 'N/A'
    end
end
function u7.ConnectEvents(_)
    local _GUI2 = u7.GUI

    _GUI2.LoadButton.MouseButton1Click:Connect(function()
        u7:LoadAsset(_GUI2.AssetIdBox.Text)
    end)
    _GUI2.BuildButton.MouseButton1Click:Connect(function()
        task.spawn(function()
            u7:BuildModel()
        end)
    end)
    _GUI2.DestroyButton.MouseButton1Click:Connect(function()
        u7:DestroyLastBuild()
    end)
    _GUI2.PauseButton.MouseButton1Click:Connect(function()
        if u7.State.isBuilding then
            u7.State.isPaused = not u7.State.isPaused

            u7:UpdateGUIState()
        end
    end)
    _GUI2.StopButton.MouseButton1Click:Connect(function()
        if u7.State.isBuilding then
            u7.State.stopRequested = true
        end
    end)
    _UserInputService.InputBegan:Connect(function(p144, p145)
        if not p145 then
            if p144.KeyCode == Enum.KeyCode.RightControl then
                u7.State.guiVisible = not u7.State.guiVisible
                u7.GUI.MainFrame.Visible = u7.State.guiVisible
            end
        end
    end)
end
function u7.Destroy(_)
    if u7.State.currentSourceModel then
        u7.State.currentSourceModel:Destroy()
    end
    if u7.GUI and u7.GUI.Parent then
        u7.GUI.Parent:Destroy()
    end

    getgenv().RobloxCore = nil
end

local v146 = u7

u7.CreateGUI(v146)

local v147 = u7

u7.ConnectEvents(v147)
warn('JJS Auto Builder, Toggle GUI with Right-Control')

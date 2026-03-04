
if game.Players.LocalPlayer.Name == 'KA#)%(VJ%#V)(J#%VOI@JM(I)JKAESJI(OSGOIPJ%GIOKMP%#GL' then
    getgenv().a = 'c'

    repeat
        task.wait()
    until game:IsLoaded()

    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _UIGradient = Instance.new('UIGradient')
    local _TextLabel = Instance.new('TextLabel')
    local _UIGradient2 = Instance.new('UIGradient')
    local _TextLabel2 = Instance.new('TextLabel')
    local _TextLabel3 = Instance.new('TextLabel')
    local _UIGradient3 = Instance.new('UIGradient')
    local _TextLabel4 = Instance.new('TextLabel')
    local _UIGradient4 = Instance.new('UIGradient')
    local _TextLabel5 = Instance.new('TextLabel')
    local _UIGradient5 = Instance.new('UIGradient')

    if game.CoreGui:FindFirstChild('HsB Wm') == nil then
        _ScreenGui.Name = 'HsB Wm'
        _ScreenGui.DisplayOrder = 5
        _ScreenGui.Parent = game.CoreGui
        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _Frame.Name = 'MainFrame'
        _Frame.Parent = _ScreenGui
        _Frame.BackgroundColor3 = Color3.fromRGB(255, 243, 178)
        _Frame.ClipsDescendants = true
        _Frame.Position = UDim2.new(-0.127921283, 0, -0.324189425, 0)
        _Frame.Size = UDim2.new(2.40100002, 0, 1.33500004, 0)
        _UIGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient.Rotation = 90
        _UIGradient.Parent = _Frame
        _TextLabel.Name = 'ScriptName'
        _TextLabel.Parent = _Frame
        _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Position = UDim2.new(0.209173337, 0, 0.582129657, 0)
        _TextLabel.Size = UDim2.new(0, 404, 0, 75)
        _TextLabel.Font = Enum.Font.GothamBold
        _TextLabel.Text = "HSB'S YBA SCRIPTS"
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.TextScaled = true
        _TextLabel.TextSize = 14
        _TextLabel.TextWrapped = true
        _UIGradient2.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(181, 109, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient2.Parent = _TextLabel
        _TextLabel2.Name = 'Credits'
        _TextLabel2.Parent = _Frame
        _TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.Position = UDim2.new(0.21847102, 0, 0.635998964, 0)
        _TextLabel2.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel2.Font = Enum.Font.JosefinSans
        _TextLabel2.Text = 'developed by senS & shinazo'
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel2.TextScaled = true
        _TextLabel2.TextSize = 14
        _TextLabel2.TextWrapped = true
        _TextLabel3.Name = 'Nuvreau'
        _TextLabel3.Parent = _Frame
        _TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Position = UDim2.new(0.18518874, 0, 0.951531887, 0)
        _TextLabel3.Size = UDim2.new(0, 595, 0, 26)
        _TextLabel3.Font = Enum.Font.Kalam
        _TextLabel3.Text = 'discord.gg/hsb'
        _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel3.TextScaled = true
        _TextLabel3.TextSize = 14
        _TextLabel3.TextWrapped = true
        _UIGradient3.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient3.Parent = _TextLabel3
        _UIGradient3.Archivable = false
        _TextLabel4.Name = 'Buci'
        _TextLabel4.Parent = _Frame
        _TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.Position = UDim2.new(0.061248038, 0, 0.951297641, 0)
        _TextLabel4.Size = UDim2.new(0, 318, 0, 27)
        _TextLabel4.Font = Enum.Font.Gotham
        _TextLabel4.Text = 'This script should only be executed on a specific Place/Game'
        _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel4.TextScaled = true
        _TextLabel4.TextSize = 14
        _TextLabel4.TextWrapped = true
        _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
        _UIGradient4.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient4.Parent = _TextLabel4
        _UIGradient4.Archivable = false
        _TextLabel5.Name = 'Bucu'
        _TextLabel5.Parent = _Frame
        _TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel5.BackgroundTransparency = 1
        _TextLabel5.Position = UDim2.new(0.218645513, 0, 0.576580942, 0)
        _TextLabel5.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel5.Font = Enum.Font.JosefinSans
        _TextLabel5.Text = 'join the discord server to keep updated!'
        _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel5.TextScaled = true
        _TextLabel5.TextSize = 14
        _TextLabel5.TextWrapped = true
        _UIGradient5.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient5.Parent = _TextLabel5
        _UIGradient5.Archivable = false
    end
end
if game.Players.LocalPlayer.Name == 'KA#)%(VJ%#V)(J#%VOI@JM(I)JKAESJI(OSGOIPJ%GIOKMP%#GL' then
    getgenv().a = 'c'

    repeat
        task.wait()
    until game:IsLoaded()

    local _ScreenGui2 = Instance.new('ScreenGui')
    local _Frame2 = Instance.new('Frame')
    local _UIGradient6 = Instance.new('UIGradient')
    local _TextLabel6 = Instance.new('TextLabel')
    local _UIGradient7 = Instance.new('UIGradient')
    local _TextLabel7 = Instance.new('TextLabel')
    local _TextLabel8 = Instance.new('TextLabel')
    local _UIGradient8 = Instance.new('UIGradient')
    local _TextLabel9 = Instance.new('TextLabel')
    local _UIGradient9 = Instance.new('UIGradient')
    local _TextLabel10 = Instance.new('TextLabel')
    local _UIGradient10 = Instance.new('UIGradient')

    if game.CoreGui:FindFirstChild('HsB Wm') == nil then
        _ScreenGui2.Name = 'HsB Wm'
        _ScreenGui2.DisplayOrder = 5
        _ScreenGui2.Parent = game.CoreGui
        _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _Frame2.Name = 'MainFrame'
        _Frame2.Parent = _ScreenGui2
        _Frame2.BackgroundColor3 = Color3.fromRGB(255, 243, 178)
        _Frame2.ClipsDescendants = true
        _Frame2.Position = UDim2.new(-0.127921283, 0, -0.324189425, 0)
        _Frame2.Size = UDim2.new(2.40100002, 0, 1.33500004, 0)
        _UIGradient6.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient6.Rotation = 90
        _UIGradient6.Parent = _Frame2
        _TextLabel6.Name = 'ScriptName'
        _TextLabel6.Parent = _Frame2
        _TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel6.BackgroundTransparency = 1
        _TextLabel6.Position = UDim2.new(0.209173337, 0, 0.582129657, 0)
        _TextLabel6.Size = UDim2.new(0, 404, 0, 75)
        _TextLabel6.Font = Enum.Font.GothamBold
        _TextLabel6.Text = "HSB'S YBA SCRIPTS"
        _TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel6.TextScaled = true
        _TextLabel6.TextSize = 14
        _TextLabel6.TextWrapped = true
        _UIGradient7.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(181, 109, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient7.Parent = _TextLabel6
        _TextLabel7.Name = 'Credits'
        _TextLabel7.Parent = _Frame2
        _TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel7.BackgroundTransparency = 1
        _TextLabel7.Position = UDim2.new(0.21847102, 0, 0.635998964, 0)
        _TextLabel7.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel7.Font = Enum.Font.JosefinSans
        _TextLabel7.Text = 'developed by senS & shinazo'
        _TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel7.TextScaled = true
        _TextLabel7.TextSize = 14
        _TextLabel7.TextWrapped = true
        _TextLabel8.Name = 'Nuvreau'
        _TextLabel8.Parent = _Frame2
        _TextLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel8.BackgroundTransparency = 1
        _TextLabel8.Position = UDim2.new(0.18518874, 0, 0.951531887, 0)
        _TextLabel8.Size = UDim2.new(0, 595, 0, 26)
        _TextLabel8.Font = Enum.Font.Kalam
        _TextLabel8.Text = 'discord.gg/hsb'
        _TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel8.TextScaled = true
        _TextLabel8.TextSize = 14
        _TextLabel8.TextWrapped = true
        _UIGradient8.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient8.Parent = _TextLabel8
        _UIGradient8.Archivable = false
        _TextLabel9.Name = 'Buci'
        _TextLabel9.Parent = _Frame2
        _TextLabel9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel9.BackgroundTransparency = 1
        _TextLabel9.Position = UDim2.new(0.061248038, 0, 0.951297641, 0)
        _TextLabel9.Size = UDim2.new(0, 318, 0, 27)
        _TextLabel9.Font = Enum.Font.Gotham
        _TextLabel9.Text = 'This script should only be executed on a specific Place/Game'
        _TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel9.TextScaled = true
        _TextLabel9.TextSize = 14
        _TextLabel9.TextWrapped = true
        _TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
        _UIGradient9.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient9.Parent = _TextLabel9
        _UIGradient9.Archivable = false
        _TextLabel10.Name = 'Bucu'
        _TextLabel10.Parent = _Frame2
        _TextLabel10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel10.BackgroundTransparency = 1
        _TextLabel10.Position = UDim2.new(0.218645513, 0, 0.576580942, 0)
        _TextLabel10.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel10.Font = Enum.Font.JosefinSans
        _TextLabel10.Text = 'join the discord server to keep updated!'
        _TextLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel10.TextScaled = true
        _TextLabel10.TextSize = 14
        _TextLabel10.TextWrapped = true
        _UIGradient10.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient10.Parent = _TextLabel10
        _UIGradient10.Archivable = false
    end
end
if game.Players.LocalPlayer.Name == 'KA#)%(VJ%#V)(J#%VOI@JM(I)JKAESJI(OSGOIPJ%GIOKMP%#GL' then
    getgenv().a = 'c'

    repeat
        task.wait()
    until game:IsLoaded()

    local _ScreenGui3 = Instance.new('ScreenGui')
    local _Frame3 = Instance.new('Frame')
    local _UIGradient11 = Instance.new('UIGradient')
    local _TextLabel11 = Instance.new('TextLabel')
    local _UIGradient12 = Instance.new('UIGradient')
    local _TextLabel12 = Instance.new('TextLabel')
    local _TextLabel13 = Instance.new('TextLabel')
    local _UIGradient13 = Instance.new('UIGradient')
    local _TextLabel14 = Instance.new('TextLabel')
    local _UIGradient14 = Instance.new('UIGradient')
    local _TextLabel15 = Instance.new('TextLabel')
    local _UIGradient15 = Instance.new('UIGradient')

    if game.CoreGui:FindFirstChild('HsB Wm') == nil then
        _ScreenGui3.Name = 'HsB Wm'
        _ScreenGui3.DisplayOrder = 5
        _ScreenGui3.Parent = game.CoreGui
        _ScreenGui3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _Frame3.Name = 'MainFrame'
        _Frame3.Parent = _ScreenGui3
        _Frame3.BackgroundColor3 = Color3.fromRGB(255, 243, 178)
        _Frame3.ClipsDescendants = true
        _Frame3.Position = UDim2.new(-0.127921283, 0, -0.324189425, 0)
        _Frame3.Size = UDim2.new(2.40100002, 0, 1.33500004, 0)
        _UIGradient11.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient11.Rotation = 90
        _UIGradient11.Parent = _Frame3
        _TextLabel11.Name = 'ScriptName'
        _TextLabel11.Parent = _Frame3
        _TextLabel11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel11.BackgroundTransparency = 1
        _TextLabel11.Position = UDim2.new(0.209173337, 0, 0.582129657, 0)
        _TextLabel11.Size = UDim2.new(0, 404, 0, 75)
        _TextLabel11.Font = Enum.Font.GothamBold
        _TextLabel11.Text = "HSB'S YBA SCRIPTS"
        _TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel11.TextScaled = true
        _TextLabel11.TextSize = 14
        _TextLabel11.TextWrapped = true
        _UIGradient12.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(181, 109, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient12.Parent = _TextLabel11
        _TextLabel12.Name = 'Credits'
        _TextLabel12.Parent = _Frame3
        _TextLabel12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel12.BackgroundTransparency = 1
        _TextLabel12.Position = UDim2.new(0.21847102, 0, 0.635998964, 0)
        _TextLabel12.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel12.Font = Enum.Font.JosefinSans
        _TextLabel12.Text = 'developed by senS & shinazo'
        _TextLabel12.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel12.TextScaled = true
        _TextLabel12.TextSize = 14
        _TextLabel12.TextWrapped = true
        _TextLabel13.Name = 'Nuvreau'
        _TextLabel13.Parent = _Frame3
        _TextLabel13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel13.BackgroundTransparency = 1
        _TextLabel13.Position = UDim2.new(0.18518874, 0, 0.951531887, 0)
        _TextLabel13.Size = UDim2.new(0, 595, 0, 26)
        _TextLabel13.Font = Enum.Font.Kalam
        _TextLabel13.Text = 'discord.gg/hsb'
        _TextLabel13.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel13.TextScaled = true
        _TextLabel13.TextSize = 14
        _TextLabel13.TextWrapped = true
        _UIGradient13.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient13.Parent = _TextLabel13
        _UIGradient13.Archivable = false
        _TextLabel14.Name = 'Buci'
        _TextLabel14.Parent = _Frame3
        _TextLabel14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel14.BackgroundTransparency = 1
        _TextLabel14.Position = UDim2.new(0.061248038, 0, 0.951297641, 0)
        _TextLabel14.Size = UDim2.new(0, 318, 0, 27)
        _TextLabel14.Font = Enum.Font.Gotham
        _TextLabel14.Text = 'This script should only be executed on a specific Place/Game'
        _TextLabel14.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel14.TextScaled = true
        _TextLabel14.TextSize = 14
        _TextLabel14.TextWrapped = true
        _TextLabel14.TextXAlignment = Enum.TextXAlignment.Left
        _UIGradient14.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient14.Parent = _TextLabel14
        _UIGradient14.Archivable = false
        _TextLabel15.Name = 'Bucu'
        _TextLabel15.Parent = _Frame3
        _TextLabel15.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel15.BackgroundTransparency = 1
        _TextLabel15.Position = UDim2.new(0.218645513, 0, 0.576580942, 0)
        _TextLabel15.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel15.Font = Enum.Font.JosefinSans
        _TextLabel15.Text = 'join the discord server to keep updated!'
        _TextLabel15.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel15.TextScaled = true
        _TextLabel15.TextSize = 14
        _TextLabel15.TextWrapped = true
        _UIGradient15.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient15.Parent = _TextLabel15
        _UIGradient15.Archivable = false
    end
end
if game.Players.LocalPlayer.Name == 'KA#)%(VJ%#V)(J#%VOI@JM(I)JKAESJI(OSGOIPJ%GIOKMP%#GL' then
    getgenv().a = 'c'

    repeat
        task.wait()
    until game:IsLoaded()

    local _ScreenGui4 = Instance.new('ScreenGui')
    local _Frame4 = Instance.new('Frame')
    local _UIGradient16 = Instance.new('UIGradient')
    local _TextLabel16 = Instance.new('TextLabel')
    local _UIGradient17 = Instance.new('UIGradient')
    local _TextLabel17 = Instance.new('TextLabel')
    local _TextLabel18 = Instance.new('TextLabel')
    local _UIGradient18 = Instance.new('UIGradient')
    local _TextLabel19 = Instance.new('TextLabel')
    local _UIGradient19 = Instance.new('UIGradient')
    local _TextLabel20 = Instance.new('TextLabel')
    local _UIGradient20 = Instance.new('UIGradient')

    if game.CoreGui:FindFirstChild('HsB Wm') == nil then
        _ScreenGui4.Name = 'HsB Wm'
        _ScreenGui4.DisplayOrder = 5
        _ScreenGui4.Parent = game.CoreGui
        _ScreenGui4.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _Frame4.Name = 'MainFrame'
        _Frame4.Parent = _ScreenGui4
        _Frame4.BackgroundColor3 = Color3.fromRGB(255, 243, 178)
        _Frame4.ClipsDescendants = true
        _Frame4.Position = UDim2.new(-0.127921283, 0, -0.324189425, 0)
        _Frame4.Size = UDim2.new(2.40100002, 0, 1.33500004, 0)
        _UIGradient16.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient16.Rotation = 90
        _UIGradient16.Parent = _Frame4
        _TextLabel16.Name = 'ScriptName'
        _TextLabel16.Parent = _Frame4
        _TextLabel16.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel16.BackgroundTransparency = 1
        _TextLabel16.Position = UDim2.new(0.209173337, 0, 0.582129657, 0)
        _TextLabel16.Size = UDim2.new(0, 404, 0, 75)
        _TextLabel16.Font = Enum.Font.GothamBold
        _TextLabel16.Text = "HSB'S YBA SCRIPTS"
        _TextLabel16.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel16.TextScaled = true
        _TextLabel16.TextSize = 14
        _TextLabel16.TextWrapped = true
        _UIGradient17.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(181, 109, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient17.Parent = _TextLabel16
        _TextLabel17.Name = 'Credits'
        _TextLabel17.Parent = _Frame4
        _TextLabel17.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel17.BackgroundTransparency = 1
        _TextLabel17.Position = UDim2.new(0.21847102, 0, 0.635998964, 0)
        _TextLabel17.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel17.Font = Enum.Font.JosefinSans
        _TextLabel17.Text = 'developed by senS & shinazo'
        _TextLabel17.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel17.TextScaled = true
        _TextLabel17.TextSize = 14
        _TextLabel17.TextWrapped = true
        _TextLabel18.Name = 'Nuvreau'
        _TextLabel18.Parent = _Frame4
        _TextLabel18.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel18.BackgroundTransparency = 1
        _TextLabel18.Position = UDim2.new(0.18518874, 0, 0.951531887, 0)
        _TextLabel18.Size = UDim2.new(0, 595, 0, 26)
        _TextLabel18.Font = Enum.Font.Kalam
        _TextLabel18.Text = 'discord.gg/hsb'
        _TextLabel18.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel18.TextScaled = true
        _TextLabel18.TextSize = 14
        _TextLabel18.TextWrapped = true
        _UIGradient18.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient18.Parent = _TextLabel18
        _UIGradient18.Archivable = false
        _TextLabel19.Name = 'Buci'
        _TextLabel19.Parent = _Frame4
        _TextLabel19.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel19.BackgroundTransparency = 1
        _TextLabel19.Position = UDim2.new(0.061248038, 0, 0.951297641, 0)
        _TextLabel19.Size = UDim2.new(0, 318, 0, 27)
        _TextLabel19.Font = Enum.Font.Gotham
        _TextLabel19.Text = 'This script should only be executed on a specific Place/Game'
        _TextLabel19.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel19.TextScaled = true
        _TextLabel19.TextSize = 14
        _TextLabel19.TextWrapped = true
        _TextLabel19.TextXAlignment = Enum.TextXAlignment.Left
        _UIGradient19.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient19.Parent = _TextLabel19
        _UIGradient19.Archivable = false
        _TextLabel20.Name = 'Bucu'
        _TextLabel20.Parent = _Frame4
        _TextLabel20.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel20.BackgroundTransparency = 1
        _TextLabel20.Position = UDim2.new(0.218645513, 0, 0.576580942, 0)
        _TextLabel20.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel20.Font = Enum.Font.JosefinSans
        _TextLabel20.Text = 'join the discord server to keep updated!'
        _TextLabel20.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel20.TextScaled = true
        _TextLabel20.TextSize = 14
        _TextLabel20.TextWrapped = true
        _UIGradient20.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient20.Parent = _TextLabel20
        _UIGradient20.Archivable = false
    end
end
if game.Players.LocalPlayer.Name == 'KA#)%(VJ%#V)(J#%VOI@JM(I)JKAESJI(OSGOIPJ%GIOKMP%#GL' then
    getgenv().a = 'c'

    repeat
        task.wait()
    until game:IsLoaded()

    local _ScreenGui5 = Instance.new('ScreenGui')
    local _Frame5 = Instance.new('Frame')
    local _UIGradient21 = Instance.new('UIGradient')
    local _TextLabel21 = Instance.new('TextLabel')
    local _UIGradient22 = Instance.new('UIGradient')
    local _TextLabel22 = Instance.new('TextLabel')
    local _TextLabel23 = Instance.new('TextLabel')
    local _UIGradient23 = Instance.new('UIGradient')
    local _TextLabel24 = Instance.new('TextLabel')
    local _UIGradient24 = Instance.new('UIGradient')
    local _TextLabel25 = Instance.new('TextLabel')
    local _UIGradient25 = Instance.new('UIGradient')

    if game.CoreGui:FindFirstChild('HsB Wm') == nil then
        _ScreenGui5.Name = 'HsB Wm'
        _ScreenGui5.DisplayOrder = 5
        _ScreenGui5.Parent = game.CoreGui
        _ScreenGui5.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _Frame5.Name = 'MainFrame'
        _Frame5.Parent = _ScreenGui5
        _Frame5.BackgroundColor3 = Color3.fromRGB(255, 243, 178)
        _Frame5.ClipsDescendants = true
        _Frame5.Position = UDim2.new(-0.127921283, 0, -0.324189425, 0)
        _Frame5.Size = UDim2.new(2.40100002, 0, 1.33500004, 0)
        _UIGradient21.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient21.Rotation = 90
        _UIGradient21.Parent = _Frame5
        _TextLabel21.Name = 'ScriptName'
        _TextLabel21.Parent = _Frame5
        _TextLabel21.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel21.BackgroundTransparency = 1
        _TextLabel21.Position = UDim2.new(0.209173337, 0, 0.582129657, 0)
        _TextLabel21.Size = UDim2.new(0, 404, 0, 75)
        _TextLabel21.Font = Enum.Font.GothamBold
        _TextLabel21.Text = "HSB'S YBA SCRIPTS"
        _TextLabel21.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel21.TextScaled = true
        _TextLabel21.TextSize = 14
        _TextLabel21.TextWrapped = true
        _UIGradient22.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(181, 109, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient22.Parent = _TextLabel21
        _TextLabel22.Name = 'Credits'
        _TextLabel22.Parent = _Frame5
        _TextLabel22.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel22.BackgroundTransparency = 1
        _TextLabel22.Position = UDim2.new(0.21847102, 0, 0.635998964, 0)
        _TextLabel22.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel22.Font = Enum.Font.JosefinSans
        _TextLabel22.Text = 'developed by senS & shinazo'
        _TextLabel22.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel22.TextScaled = true
        _TextLabel22.TextSize = 14
        _TextLabel22.TextWrapped = true
        _TextLabel23.Name = 'Nuvreau'
        _TextLabel23.Parent = _Frame5
        _TextLabel23.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel23.BackgroundTransparency = 1
        _TextLabel23.Position = UDim2.new(0.18518874, 0, 0.951531887, 0)
        _TextLabel23.Size = UDim2.new(0, 595, 0, 26)
        _TextLabel23.Font = Enum.Font.Kalam
        _TextLabel23.Text = 'discord.gg/hsb'
        _TextLabel23.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel23.TextScaled = true
        _TextLabel23.TextSize = 14
        _TextLabel23.TextWrapped = true
        _UIGradient23.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient23.Parent = _TextLabel23
        _UIGradient23.Archivable = false
        _TextLabel24.Name = 'Buci'
        _TextLabel24.Parent = _Frame5
        _TextLabel24.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel24.BackgroundTransparency = 1
        _TextLabel24.Position = UDim2.new(0.061248038, 0, 0.951297641, 0)
        _TextLabel24.Size = UDim2.new(0, 318, 0, 27)
        _TextLabel24.Font = Enum.Font.Gotham
        _TextLabel24.Text = 'This script should only be executed on a specific Place/Game'
        _TextLabel24.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel24.TextScaled = true
        _TextLabel24.TextSize = 14
        _TextLabel24.TextWrapped = true
        _TextLabel24.TextXAlignment = Enum.TextXAlignment.Left
        _UIGradient24.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient24.Parent = _TextLabel24
        _UIGradient24.Archivable = false
        _TextLabel25.Name = 'Bucu'
        _TextLabel25.Parent = _Frame5
        _TextLabel25.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel25.BackgroundTransparency = 1
        _TextLabel25.Position = UDim2.new(0.218645513, 0, 0.576580942, 0)
        _TextLabel25.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel25.Font = Enum.Font.JosefinSans
        _TextLabel25.Text = 'join the discord server to keep updated!'
        _TextLabel25.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel25.TextScaled = true
        _TextLabel25.TextSize = 14
        _TextLabel25.TextWrapped = true
        _UIGradient25.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient25.Parent = _TextLabel25
        _UIGradient25.Archivable = false
    end
end
if game.Players.LocalPlayer.Name == 'KA#)%(VJ%#V)(J#%VOI@JM(I)JKAESJI(OSGOIPJ%GIOKMP%#GL' then
    getgenv().a = 'c'

    repeat
        task.wait()
    until game:IsLoaded()

    local _ScreenGui6 = Instance.new('ScreenGui')
    local _Frame6 = Instance.new('Frame')
    local _UIGradient26 = Instance.new('UIGradient')
    local _TextLabel26 = Instance.new('TextLabel')
    local _UIGradient27 = Instance.new('UIGradient')
    local _TextLabel27 = Instance.new('TextLabel')
    local _TextLabel28 = Instance.new('TextLabel')
    local _UIGradient28 = Instance.new('UIGradient')
    local _TextLabel29 = Instance.new('TextLabel')
    local _UIGradient29 = Instance.new('UIGradient')
    local _TextLabel30 = Instance.new('TextLabel')
    local _UIGradient30 = Instance.new('UIGradient')

    if game.CoreGui:FindFirstChild('HsB Wm') == nil then
        _ScreenGui6.Name = 'HsB Wm'
        _ScreenGui6.DisplayOrder = 5
        _ScreenGui6.Parent = game.CoreGui
        _ScreenGui6.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _Frame6.Name = 'MainFrame'
        _Frame6.Parent = _ScreenGui6
        _Frame6.BackgroundColor3 = Color3.fromRGB(255, 243, 178)
        _Frame6.ClipsDescendants = true
        _Frame6.Position = UDim2.new(-0.127921283, 0, -0.324189425, 0)
        _Frame6.Size = UDim2.new(2.40100002, 0, 1.33500004, 0)
        _UIGradient26.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient26.Rotation = 90
        _UIGradient26.Parent = _Frame6
        _TextLabel26.Name = 'ScriptName'
        _TextLabel26.Parent = _Frame6
        _TextLabel26.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel26.BackgroundTransparency = 1
        _TextLabel26.Position = UDim2.new(0.209173337, 0, 0.582129657, 0)
        _TextLabel26.Size = UDim2.new(0, 404, 0, 75)
        _TextLabel26.Font = Enum.Font.GothamBold
        _TextLabel26.Text = "HSB'S YBA SCRIPTS"
        _TextLabel26.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel26.TextScaled = true
        _TextLabel26.TextSize = 14
        _TextLabel26.TextWrapped = true
        _UIGradient27.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(181, 109, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient27.Parent = _TextLabel26
        _TextLabel27.Name = 'Credits'
        _TextLabel27.Parent = _Frame6
        _TextLabel27.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel27.BackgroundTransparency = 1
        _TextLabel27.Position = UDim2.new(0.21847102, 0, 0.635998964, 0)
        _TextLabel27.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel27.Font = Enum.Font.JosefinSans
        _TextLabel27.Text = 'developed by senS & shinazo'
        _TextLabel27.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel27.TextScaled = true
        _TextLabel27.TextSize = 14
        _TextLabel27.TextWrapped = true
        _TextLabel28.Name = 'Nuvreau'
        _TextLabel28.Parent = _Frame6
        _TextLabel28.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel28.BackgroundTransparency = 1
        _TextLabel28.Position = UDim2.new(0.18518874, 0, 0.951531887, 0)
        _TextLabel28.Size = UDim2.new(0, 595, 0, 26)
        _TextLabel28.Font = Enum.Font.Kalam
        _TextLabel28.Text = 'discord.gg/hsb'
        _TextLabel28.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel28.TextScaled = true
        _TextLabel28.TextSize = 14
        _TextLabel28.TextWrapped = true
        _UIGradient28.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient28.Parent = _TextLabel28
        _UIGradient28.Archivable = false
        _TextLabel29.Name = 'Buci'
        _TextLabel29.Parent = _Frame6
        _TextLabel29.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel29.BackgroundTransparency = 1
        _TextLabel29.Position = UDim2.new(0.061248038, 0, 0.951297641, 0)
        _TextLabel29.Size = UDim2.new(0, 318, 0, 27)
        _TextLabel29.Font = Enum.Font.Gotham
        _TextLabel29.Text = 'This script should only be executed on a specific Place/Game'
        _TextLabel29.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel29.TextScaled = true
        _TextLabel29.TextSize = 14
        _TextLabel29.TextWrapped = true
        _TextLabel29.TextXAlignment = Enum.TextXAlignment.Left
        _UIGradient29.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient29.Parent = _TextLabel29
        _UIGradient29.Archivable = false
        _TextLabel30.Name = 'Bucu'
        _TextLabel30.Parent = _Frame6
        _TextLabel30.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel30.BackgroundTransparency = 1
        _TextLabel30.Position = UDim2.new(0.218645513, 0, 0.576580942, 0)
        _TextLabel30.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel30.Font = Enum.Font.JosefinSans
        _TextLabel30.Text = 'join the discord server to keep updated!'
        _TextLabel30.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel30.TextScaled = true
        _TextLabel30.TextSize = 14
        _TextLabel30.TextWrapped = true
        _UIGradient30.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient30.Parent = _TextLabel30
        _UIGradient30.Archivable = false
    end
end
if game.Players.LocalPlayer.Name == 'KA#)%(VJ%#V)(J#%VOI@JM(I)JKAESJI(OSGOIPJ%GIOKMP%#GL' then
    getgenv().a = 'c'

    repeat
        task.wait()
    until game:IsLoaded()

    local _ScreenGui7 = Instance.new('ScreenGui')
    local _Frame7 = Instance.new('Frame')
    local _UIGradient31 = Instance.new('UIGradient')
    local _TextLabel31 = Instance.new('TextLabel')
    local _UIGradient32 = Instance.new('UIGradient')
    local _TextLabel32 = Instance.new('TextLabel')
    local _TextLabel33 = Instance.new('TextLabel')
    local _UIGradient33 = Instance.new('UIGradient')
    local _TextLabel34 = Instance.new('TextLabel')
    local _UIGradient34 = Instance.new('UIGradient')
    local _TextLabel35 = Instance.new('TextLabel')
    local _UIGradient35 = Instance.new('UIGradient')

    if game.CoreGui:FindFirstChild('HsB Wm') == nil then
        _ScreenGui7.Name = 'HsB Wm'
        _ScreenGui7.DisplayOrder = 5
        _ScreenGui7.Parent = game.CoreGui
        _ScreenGui7.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _Frame7.Name = 'MainFrame'
        _Frame7.Parent = _ScreenGui7
        _Frame7.BackgroundColor3 = Color3.fromRGB(255, 243, 178)
        _Frame7.ClipsDescendants = true
        _Frame7.Position = UDim2.new(-0.127921283, 0, -0.324189425, 0)
        _Frame7.Size = UDim2.new(2.40100002, 0, 1.33500004, 0)
        _UIGradient31.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient31.Rotation = 90
        _UIGradient31.Parent = _Frame7
        _TextLabel31.Name = 'ScriptName'
        _TextLabel31.Parent = _Frame7
        _TextLabel31.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel31.BackgroundTransparency = 1
        _TextLabel31.Position = UDim2.new(0.209173337, 0, 0.582129657, 0)
        _TextLabel31.Size = UDim2.new(0, 404, 0, 75)
        _TextLabel31.Font = Enum.Font.GothamBold
        _TextLabel31.Text = "HSB'S YBA SCRIPTS"
        _TextLabel31.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel31.TextScaled = true
        _TextLabel31.TextSize = 14
        _TextLabel31.TextWrapped = true
        _UIGradient32.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(181, 109, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient32.Parent = _TextLabel31
        _TextLabel32.Name = 'Credits'
        _TextLabel32.Parent = _Frame7
        _TextLabel32.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel32.BackgroundTransparency = 1
        _TextLabel32.Position = UDim2.new(0.21847102, 0, 0.635998964, 0)
        _TextLabel32.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel32.Font = Enum.Font.JosefinSans
        _TextLabel32.Text = 'developed by senS & shinazo'
        _TextLabel32.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel32.TextScaled = true
        _TextLabel32.TextSize = 14
        _TextLabel32.TextWrapped = true
        _TextLabel33.Name = 'Nuvreau'
        _TextLabel33.Parent = _Frame7
        _TextLabel33.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel33.BackgroundTransparency = 1
        _TextLabel33.Position = UDim2.new(0.18518874, 0, 0.951531887, 0)
        _TextLabel33.Size = UDim2.new(0, 595, 0, 26)
        _TextLabel33.Font = Enum.Font.Kalam
        _TextLabel33.Text = 'discord.gg/hsb'
        _TextLabel33.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel33.TextScaled = true
        _TextLabel33.TextSize = 14
        _TextLabel33.TextWrapped = true
        _UIGradient33.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient33.Parent = _TextLabel33
        _UIGradient33.Archivable = false
        _TextLabel34.Name = 'Buci'
        _TextLabel34.Parent = _Frame7
        _TextLabel34.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel34.BackgroundTransparency = 1
        _TextLabel34.Position = UDim2.new(0.061248038, 0, 0.951297641, 0)
        _TextLabel34.Size = UDim2.new(0, 318, 0, 27)
        _TextLabel34.Font = Enum.Font.Gotham
        _TextLabel34.Text = 'This script should only be executed on a specific Place/Game'
        _TextLabel34.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel34.TextScaled = true
        _TextLabel34.TextSize = 14
        _TextLabel34.TextWrapped = true
        _TextLabel34.TextXAlignment = Enum.TextXAlignment.Left
        _UIGradient34.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient34.Parent = _TextLabel34
        _UIGradient34.Archivable = false
        _TextLabel35.Name = 'Bucu'
        _TextLabel35.Parent = _Frame7
        _TextLabel35.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel35.BackgroundTransparency = 1
        _TextLabel35.Position = UDim2.new(0.218645513, 0, 0.576580942, 0)
        _TextLabel35.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel35.Font = Enum.Font.JosefinSans
        _TextLabel35.Text = 'join the discord server to keep updated!'
        _TextLabel35.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel35.TextScaled = true
        _TextLabel35.TextSize = 14
        _TextLabel35.TextWrapped = true
        _UIGradient35.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient35.Parent = _TextLabel35
        _UIGradient35.Archivable = false
    end
end
if game.Players.LocalPlayer.Name == 'KA#)%(VJ%#V)(J#%VOI@JM(I)JKAESJI(OSGOIPJ%GIOKMP%#GL' then
    getgenv().a = 'c'

    repeat
        task.wait()
    until game:IsLoaded()

    local _ScreenGui8 = Instance.new('ScreenGui')
    local _Frame8 = Instance.new('Frame')
    local _UIGradient36 = Instance.new('UIGradient')
    local _TextLabel36 = Instance.new('TextLabel')
    local _UIGradient37 = Instance.new('UIGradient')
    local _TextLabel37 = Instance.new('TextLabel')
    local _TextLabel38 = Instance.new('TextLabel')
    local _UIGradient38 = Instance.new('UIGradient')
    local _TextLabel39 = Instance.new('TextLabel')
    local _UIGradient39 = Instance.new('UIGradient')
    local _TextLabel40 = Instance.new('TextLabel')
    local _UIGradient40 = Instance.new('UIGradient')

    if game.CoreGui:FindFirstChild('HsB Wm') == nil then
        _ScreenGui8.Name = 'HsB Wm'
        _ScreenGui8.DisplayOrder = 5
        _ScreenGui8.Parent = game.CoreGui
        _ScreenGui8.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _Frame8.Name = 'MainFrame'
        _Frame8.Parent = _ScreenGui8
        _Frame8.BackgroundColor3 = Color3.fromRGB(255, 243, 178)
        _Frame8.ClipsDescendants = true
        _Frame8.Position = UDim2.new(-0.127921283, 0, -0.324189425, 0)
        _Frame8.Size = UDim2.new(2.40100002, 0, 1.33500004, 0)
        _UIGradient36.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient36.Rotation = 90
        _UIGradient36.Parent = _Frame8
        _TextLabel36.Name = 'ScriptName'
        _TextLabel36.Parent = _Frame8
        _TextLabel36.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel36.BackgroundTransparency = 1
        _TextLabel36.Position = UDim2.new(0.209173337, 0, 0.582129657, 0)
        _TextLabel36.Size = UDim2.new(0, 404, 0, 75)
        _TextLabel36.Font = Enum.Font.GothamBold
        _TextLabel36.Text = "HSB'S YBA SCRIPTS"
        _TextLabel36.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel36.TextScaled = true
        _TextLabel36.TextSize = 14
        _TextLabel36.TextWrapped = true
        _UIGradient37.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(181, 109, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient37.Parent = _TextLabel36
        _TextLabel37.Name = 'Credits'
        _TextLabel37.Parent = _Frame8
        _TextLabel37.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel37.BackgroundTransparency = 1
        _TextLabel37.Position = UDim2.new(0.21847102, 0, 0.635998964, 0)
        _TextLabel37.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel37.Font = Enum.Font.JosefinSans
        _TextLabel37.Text = 'developed by senS & shinazo'
        _TextLabel37.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel37.TextScaled = true
        _TextLabel37.TextSize = 14
        _TextLabel37.TextWrapped = true
        _TextLabel38.Name = 'Nuvreau'
        _TextLabel38.Parent = _Frame8
        _TextLabel38.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel38.BackgroundTransparency = 1
        _TextLabel38.Position = UDim2.new(0.18518874, 0, 0.951531887, 0)
        _TextLabel38.Size = UDim2.new(0, 595, 0, 26)
        _TextLabel38.Font = Enum.Font.Kalam
        _TextLabel38.Text = 'discord.gg/hsb'
        _TextLabel38.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel38.TextScaled = true
        _TextLabel38.TextSize = 14
        _TextLabel38.TextWrapped = true
        _UIGradient38.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient38.Parent = _TextLabel38
        _UIGradient38.Archivable = false
        _TextLabel39.Name = 'Buci'
        _TextLabel39.Parent = _Frame8
        _TextLabel39.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel39.BackgroundTransparency = 1
        _TextLabel39.Position = UDim2.new(0.061248038, 0, 0.951297641, 0)
        _TextLabel39.Size = UDim2.new(0, 318, 0, 27)
        _TextLabel39.Font = Enum.Font.Gotham
        _TextLabel39.Text = 'This script should only be executed on a specific Place/Game'
        _TextLabel39.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel39.TextScaled = true
        _TextLabel39.TextSize = 14
        _TextLabel39.TextWrapped = true
        _TextLabel39.TextXAlignment = Enum.TextXAlignment.Left
        _UIGradient39.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient39.Parent = _TextLabel39
        _UIGradient39.Archivable = false
        _TextLabel40.Name = 'Bucu'
        _TextLabel40.Parent = _Frame8
        _TextLabel40.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel40.BackgroundTransparency = 1
        _TextLabel40.Position = UDim2.new(0.218645513, 0, 0.576580942, 0)
        _TextLabel40.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel40.Font = Enum.Font.JosefinSans
        _TextLabel40.Text = 'join the discord server to keep updated!'
        _TextLabel40.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel40.TextScaled = true
        _TextLabel40.TextSize = 14
        _TextLabel40.TextWrapped = true
        _UIGradient40.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient40.Parent = _TextLabel40
        _UIGradient40.Archivable = false
    end
end
if game.Players.LocalPlayer.Name == 'KA#)%(VJ%#V)(J#%VOI@JM(I)JKAESJI(OSGOIPJ%GIOKMP%#GL' then
    getgenv().a = 'c'

    repeat
        task.wait()
    until game:IsLoaded()

    local _ScreenGui9 = Instance.new('ScreenGui')
    local _Frame9 = Instance.new('Frame')
    local _UIGradient41 = Instance.new('UIGradient')
    local _TextLabel41 = Instance.new('TextLabel')
    local _UIGradient42 = Instance.new('UIGradient')
    local _TextLabel42 = Instance.new('TextLabel')
    local _TextLabel43 = Instance.new('TextLabel')
    local _UIGradient43 = Instance.new('UIGradient')
    local _TextLabel44 = Instance.new('TextLabel')
    local _UIGradient44 = Instance.new('UIGradient')
    local _TextLabel45 = Instance.new('TextLabel')
    local _UIGradient45 = Instance.new('UIGradient')

    if game.CoreGui:FindFirstChild('HsB Wm') == nil then
        _ScreenGui9.Name = 'HsB Wm'
        _ScreenGui9.DisplayOrder = 5
        _ScreenGui9.Parent = game.CoreGui
        _ScreenGui9.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _Frame9.Name = 'MainFrame'
        _Frame9.Parent = _ScreenGui9
        _Frame9.BackgroundColor3 = Color3.fromRGB(255, 243, 178)
        _Frame9.ClipsDescendants = true
        _Frame9.Position = UDim2.new(-0.127921283, 0, -0.324189425, 0)
        _Frame9.Size = UDim2.new(2.40100002, 0, 1.33500004, 0)
        _UIGradient41.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient41.Rotation = 90
        _UIGradient41.Parent = _Frame9
        _TextLabel41.Name = 'ScriptName'
        _TextLabel41.Parent = _Frame9
        _TextLabel41.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel41.BackgroundTransparency = 1
        _TextLabel41.Position = UDim2.new(0.209173337, 0, 0.582129657, 0)
        _TextLabel41.Size = UDim2.new(0, 404, 0, 75)
        _TextLabel41.Font = Enum.Font.GothamBold
        _TextLabel41.Text = "HSB'S YBA SCRIPTS"
        _TextLabel41.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel41.TextScaled = true
        _TextLabel41.TextSize = 14
        _TextLabel41.TextWrapped = true
        _UIGradient42.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(181, 109, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient42.Parent = _TextLabel41
        _TextLabel42.Name = 'Credits'
        _TextLabel42.Parent = _Frame9
        _TextLabel42.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel42.BackgroundTransparency = 1
        _TextLabel42.Position = UDim2.new(0.21847102, 0, 0.635998964, 0)
        _TextLabel42.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel42.Font = Enum.Font.JosefinSans
        _TextLabel42.Text = 'developed by senS & shinazo'
        _TextLabel42.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel42.TextScaled = true
        _TextLabel42.TextSize = 14
        _TextLabel42.TextWrapped = true
        _TextLabel43.Name = 'Nuvreau'
        _TextLabel43.Parent = _Frame9
        _TextLabel43.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel43.BackgroundTransparency = 1
        _TextLabel43.Position = UDim2.new(0.18518874, 0, 0.951531887, 0)
        _TextLabel43.Size = UDim2.new(0, 595, 0, 26)
        _TextLabel43.Font = Enum.Font.Kalam
        _TextLabel43.Text = 'discord.gg/hsb'
        _TextLabel43.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel43.TextScaled = true
        _TextLabel43.TextSize = 14
        _TextLabel43.TextWrapped = true
        _UIGradient43.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient43.Parent = _TextLabel43
        _UIGradient43.Archivable = false
        _TextLabel44.Name = 'Buci'
        _TextLabel44.Parent = _Frame9
        _TextLabel44.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel44.BackgroundTransparency = 1
        _TextLabel44.Position = UDim2.new(0.061248038, 0, 0.951297641, 0)
        _TextLabel44.Size = UDim2.new(0, 318, 0, 27)
        _TextLabel44.Font = Enum.Font.Gotham
        _TextLabel44.Text = 'This script should only be executed on a specific Place/Game'
        _TextLabel44.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel44.TextScaled = true
        _TextLabel44.TextSize = 14
        _TextLabel44.TextWrapped = true
        _TextLabel44.TextXAlignment = Enum.TextXAlignment.Left
        _UIGradient44.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient44.Parent = _TextLabel44
        _UIGradient44.Archivable = false
        _TextLabel45.Name = 'Bucu'
        _TextLabel45.Parent = _Frame9
        _TextLabel45.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel45.BackgroundTransparency = 1
        _TextLabel45.Position = UDim2.new(0.218645513, 0, 0.576580942, 0)
        _TextLabel45.Size = UDim2.new(0, 333, 0, 16)
        _TextLabel45.Font = Enum.Font.JosefinSans
        _TextLabel45.Text = 'join the discord server to keep updated!'
        _TextLabel45.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel45.TextScaled = true
        _TextLabel45.TextSize = 14
        _TextLabel45.TextWrapped = true
        _UIGradient45.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 183, 0)),
        })
        _UIGradient45.Parent = _TextLabel45
        _UIGradient45.Archivable = false
    end
end

return 'CAND_MA_IA_FLAMA'

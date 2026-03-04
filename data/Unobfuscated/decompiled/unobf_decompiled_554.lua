
local _Part = Instance.new('Part')

_Part.BrickColor = BrickColor.Blue()
_Part.Transparency = 0.3
_Part.Anchored = true
_Part.CanCollide = false
_Part.Size = Vector3.new(0.5, 0.5, 0.5)
_Part.BottomSurface = Enum.SurfaceType.Smooth
_Part.TopSurface = Enum.SurfaceType.Smooth
_Part.Material = Enum.Material.ForceField

local _Part2 = Instance.new('Part')

_Part2.Color = Color3.fromRGB(255, 255, 255)
_Part2.Transparency = 1
_Part2.Anchored = true
_Part2.CanCollide = false
_Part2.Size = Vector3.new(4, 0.05, 4)
_Part2.BottomSurface = Enum.SurfaceType.Smooth
_Part2.TopSurface = Enum.SurfaceType.Smooth

local _SelectionBox = Instance.new('SelectionBox')

_SelectionBox.Parent = _Part2
_SelectionBox.Adornee = _Part2
_SelectionBox.Color3 = Color3.fromRGB(255, 255, 255)
_SelectionBox.SurfaceColor3 = Color3.fromRGB(255, 255, 255)
_SelectionBox.Transparency = 0
_SelectionBox.SurfaceTransparency = 0.9
_SelectionBox.Visible = true

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextLabel2 = Instance.new('TextLabel')
local _TextLabel3 = Instance.new('TextLabel')
local _TextLabel4 = Instance.new('TextLabel')
local _TextLabel5 = Instance.new('TextLabel')
local _TextLabel6 = Instance.new('TextLabel')
local _TextLabel7 = Instance.new('TextLabel')
local _TextLabel8 = Instance.new('TextLabel')
local _TextLabel9 = Instance.new('TextLabel')
local _TextLabel10 = Instance.new('TextLabel')
local _Frame2 = Instance.new('Frame')
local _TextBox = Instance.new('TextBox')
local _TextButton = Instance.new('TextButton')
local _TextLabel11 = Instance.new('TextLabel')
local _TextLabel12 = Instance.new('TextLabel')
local _TextLabel13 = Instance.new('TextLabel')
local _TextLabel14 = Instance.new('TextLabel')

_ScreenGui.Name = 'Project SFF'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Name = 'main'
_Frame.Parent = _ScreenGui
_Frame.Active = true
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BackgroundTransparency = 0.2
_Frame.Draggable = true
_Frame.Position = UDim2.new(0.346640825, -52, 0.354844391, -78)
_Frame.Size = UDim2.new(0, 519, 0, 312)
_Frame.Visible = false
_TextLabel.Name = 'Title'
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.BorderSizePixel = 0
_TextLabel.Size = UDim2.new(0, 519, 0, 50)
_TextLabel.Font = Enum.Font.SciFi
_TextLabel.Text = "Sheep's Sword Reach GUI"
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 50
_TextLabel2.Name = 'Line'
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(0, 0, 0.160256416, 0)
_TextLabel2.Size = UDim2.new(0, 519, 0, 7)
_TextLabel2.Font = Enum.Font.SciFi
_TextLabel2.Text = '\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextSize = 50
_TextLabel3.Name = 'E '
_TextLabel3.Parent = _Frame
_TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.BorderSizePixel = 0
_TextLabel3.Position = UDim2.new(0, 0, 0.205128208, 0)
_TextLabel3.Size = UDim2.new(0, 53, 0, 50)
_TextLabel3.Font = Enum.Font.SciFi
_TextLabel3.Text = 'E'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.TextSize = 50
_TextLabel4.Name = 'E text'
_TextLabel4.Parent = _Frame
_TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.BorderSizePixel = 0
_TextLabel4.Position = UDim2.new(0.294797689, 0, 0.205128208, 0)
_TextLabel4.Size = UDim2.new(0, 210, 0, 50)
_TextLabel4.Font = Enum.Font.SciFi
_TextLabel4.Text = 'Activate reach'
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.TextSize = 25
_TextLabel5.Name = 'Q'
_TextLabel5.Parent = _Frame
_TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.BorderSizePixel = 0
_TextLabel5.Position = UDim2.new(0, 0, 0.365384638, 0)
_TextLabel5.Size = UDim2.new(0, 53, 0, 50)
_TextLabel5.Font = Enum.Font.SciFi
_TextLabel5.Text = 'Q'
_TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.TextSize = 50
_TextLabel6.Name = 'Q text'
_TextLabel6.Parent = _Frame
_TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.BorderSizePixel = 0
_TextLabel6.Position = UDim2.new(0.321772635, 0, 0.365384638, 0)
_TextLabel6.Size = UDim2.new(0, 210, 0, 50)
_TextLabel6.Font = Enum.Font.SciFi
_TextLabel6.Text = 'Deactivate reach'
_TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel6.TextSize = 25
_TextLabel7.Name = 'R'
_TextLabel7.Parent = _Frame
_TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel7.BackgroundTransparency = 1
_TextLabel7.BorderSizePixel = 0
_TextLabel7.Position = UDim2.new(0, 0, 0.525641084, 0)
_TextLabel7.Size = UDim2.new(0, 53, 0, 50)
_TextLabel7.Font = Enum.Font.SciFi
_TextLabel7.Text = 'R'
_TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel7.TextSize = 50
_TextLabel8.Name = 'R text'
_TextLabel8.Parent = _Frame
_TextLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel8.BackgroundTransparency = 1
_TextLabel8.BorderSizePixel = 0
_TextLabel8.Position = UDim2.new(0.296724468, 0, 0.525641084, 0)
_TextLabel8.Size = UDim2.new(0, 210, 0, 50)
_TextLabel8.Font = Enum.Font.SciFi
_TextLabel8.Text = 'Increase range (+0.5)'
_TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel8.TextSize = 25
_TextLabel9.Name = 'T'
_TextLabel9.Parent = _Frame
_TextLabel9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel9.BackgroundTransparency = 1
_TextLabel9.BorderSizePixel = 0
_TextLabel9.Position = UDim2.new(0, 0, 0.68589747, 0)
_TextLabel9.Size = UDim2.new(0, 53, 0, 50)
_TextLabel9.Font = Enum.Font.SciFi
_TextLabel9.Text = 'T'
_TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel9.TextSize = 50
_TextLabel10.Name = 'T text'
_TextLabel10.Parent = _Frame
_TextLabel10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel10.BackgroundTransparency = 1
_TextLabel10.BorderSizePixel = 0
_TextLabel10.Position = UDim2.new(0.296724468, 0, 0.68589747, 0)
_TextLabel10.Size = UDim2.new(0, 210, 0, 50)
_TextLabel10.Font = Enum.Font.SciFi
_TextLabel10.Text = 'Decrease range (-0.5)'
_TextLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel10.TextSize = 25
_Frame2.Name = 'main2'
_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.fromRGB(37, 36, 40)
_Frame2.BackgroundTransparency = 0.2
_Frame2.Position = UDim2.new(-0.000179930226, 0, 0.999075055, 0)
_Frame2.Size = UDim2.new(0, 519, 0, 65)
_TextBox.Parent = _Frame2
_TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.BackgroundTransparency = 0.5
_TextBox.Position = UDim2.new(0.308003008, 0, 0.127493978, 0)
_TextBox.Size = UDim2.new(0, 200, 0, 42)
_TextBox.Font = Enum.Font.SciFi
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox.TextSize = 25
_TextButton.Parent = _Frame2
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BackgroundTransparency = 0.7
_TextButton.Position = UDim2.new(0.715201735, 0, 0.127205133, 0)
_TextButton.Size = UDim2.new(0, 47, 0, 42)
_TextButton.Font = Enum.Font.SciFi
_TextButton.Text = 'Apply'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 18
_TextLabel11.Name = 'Custom'
_TextLabel11.Parent = _Frame2
_TextLabel11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel11.BackgroundTransparency = 1
_TextLabel11.BorderSizePixel = 0
_TextLabel11.Position = UDim2.new(0.0327553004, 0, 0.11474359, 0)
_TextLabel11.Size = UDim2.new(0, 125, 0, 50)
_TextLabel11.Font = Enum.Font.SciFi
_TextLabel11.Text = 'Custom Range'
_TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel11.TextSize = 25
_TextLabel12.Name = 'F'
_TextLabel12.Parent = _Frame
_TextLabel12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel12.BackgroundTransparency = 1
_TextLabel12.BorderSizePixel = 0
_TextLabel12.Position = UDim2.new(0, 0, 0.836538494, 0)
_TextLabel12.Size = UDim2.new(0, 53, 0, 50)
_TextLabel12.Font = Enum.Font.SciFi
_TextLabel12.Text = 'F'
_TextLabel12.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel12.TextSize = 50
_TextLabel13.Name = 'F text'
_TextLabel13.Parent = _Frame
_TextLabel13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel13.BackgroundTransparency = 1
_TextLabel13.BorderSizePixel = 0
_TextLabel13.Position = UDim2.new(0.296724468, 0, 0.836538494, 0)
_TextLabel13.Size = UDim2.new(0, 210, 0, 50)
_TextLabel13.Font = Enum.Font.SciFi
_TextLabel13.Text = 'Hide/Show hitboxes'
_TextLabel13.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel13.TextSize = 25
_TextLabel14.Name = 'Line2'
_TextLabel14.Parent = _Frame
_TextLabel14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel14.BackgroundTransparency = 1
_TextLabel14.BorderSizePixel = 0
_TextLabel14.Position = UDim2.new(-0.00385356462, 0, 0.974359035, 0)
_TextLabel14.Size = UDim2.new(0, 519, 0, 7)
_TextLabel14.Font = Enum.Font.SciFi
_TextLabel14.Text = '\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}\u{2014}'
_TextLabel14.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel14.TextSize = 50

local u23 = 'Sphere'
local u24 = true
local u25 = false
local u26 = 3.2
local u27 = true
local u28 = true

repeat
    wait()
until game.Players.LocalPlayer

game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = "Sheep's Reach GUI Loaded!",
    Text = 'Press M to view controls',
    Icon = '',
    Duration = 8,
})

local v29 = game.Players.LocalPlayer:GetMouse()

bindx = 'm'

v29.KeyDown:connect(function(p30)
    if p30 == bindx then
        if _Frame.Visible ~= false then
            if _Frame.Visible == true then
                _Frame.Visible = false
            end
        else
            _Frame.Visible = true
        end
    end
end)

binde = 'e'

v29.KeyDown:connect(function(p31)
    if p31 == binde then
        u24 = true
        u25 = true
    end
end)

bindq = 'q'

v29.KeyDown:connect(function(p32)
    if p32 == bindq then
        u24 = false
        u25 = false
    end
end)

bindf = 'f'

v29.KeyDown:connect(function(p33)
    if p33 == bindf then
        u25 = not u25
    end
end)

local _LocalPlayer = game.Players.LocalPlayer

local function u42(p35, p36)
    local _Humanoid = p35.Parent:FindFirstChildOfClass('Humanoid')

    if _Humanoid and _Humanoid.Parent.Name ~= game.Players.LocalPlayer.Name then
        if u24 then
            local v38, v39, v40 = pairs(p35.Parent:GetChildren())

            while true do
                local v41

                v40, v41 = v38(v39, v40)

                if v40 == nil then
                    break
                end
                if v41:IsA('Part') then
                    firetouchinterest(v41, p36, 0)
                    firetouchinterest(v41, p36, 1)
                end
            end
        else
            firetouchinterest(p35, p36, 0)
            firetouchinterest(p35, p36, 1)
        end
    end
end

_TextButton.MouseButton1Down:connect(function()
    u26 = _TextBox.Text
end)

bindr = 'r'

v29.KeyDown:connect(function(p43)
    if p43 == bindr then
        u26 = u26 + 0.5
    end
end)

bindt = 't'

v29.KeyDown:connect(function(p44)
    if p44 == bindt then
        u26 = u26 - 0.5
    end
end)

local u45 = false

game:GetService('RunService').RenderStepped:connect(function()
    if u27 and u28 then
        local _Character = _LocalPlayer.Character

        if _Character then
            _Character = _LocalPlayer.Character:FindFirstChildOfClass('Tool')
        end
        if not _Character then
            _Part.Parent = nil
            _Part2.Parent = nil
        end

        local v47 = _Character and (_Character:FindFirstChild('Handle') or _Character:FindFirstChildOfClass('Part'))

        if v47 then
            if u25 then
                _Part.Parent = workspace
                _Part2.Parent = workspace
            else
                _Part.Parent = nil
                _Part2.Parent = nil
            end
            if u26 and u23 == 'Sphere' then
                _Part2.Size = Vector3.new(u26 * 2, 0.05, u26 * 2)
                _Part.CFrame = v47.CFrame
                _Part2.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, -2.95, 0)

                local v48, v49, v50 = pairs(game.Players:GetPlayers())

                while true do
                    local v51

                    v50, v51 = v48(v49, v50)

                    if v50 == nil then
                        break
                    end

                    local _Character2 = v51.Character

                    if _Character2 then
                        _Character2 = v51.Character:FindFirstChild('HumanoidRootPart')
                    end
                    if _Character2 and v47 then
                        local _magnitude = (_Character2.Position - v47.Position).magnitude

                        if tonumber(_magnitude) <= tonumber(u26) and u45 == false then
                            u45 = true

                            u42(_Character2, v47)
                            wait(0.1)

                            u45 = false
                        end
                    end
                end
            end
        end
    end
end)

local v54 = 0

while wait() do
    if v54 >= 0.99 then
        v54 = 0
    elseif v54 < 1 then
        v54 = v54 + 0.009
    end

    local v55 = tonumber(v54)
    local v56 = Color3.fromHSV(v55, 1, 0.8)

    _Part.Color = v56
    _SelectionBox.Color3 = v56
    _SelectionBox.SurfaceColor3 = v56
end

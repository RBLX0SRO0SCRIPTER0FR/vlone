
local u1 = '3.1'
local v2 = game:GetService('HttpService'):JSONDecode(game:HttpGet('https://raw.githubusercontent.com/Allvideo1/My-script-/refs/heads/main/Version.json'))
local _LocalPlayer = game:GetService('Players').LocalPlayer

game:GetService('StarterGui')

if game.PlaceId ~= 10959918411 then
    return _LocalPlayer:Kick('please be on studio lite')
end
if v2.Version ~= u1 then
    return _LocalPlayer:Kick('Wrong Version Copied Discord Server')
end

game:GetService('MarketplaceService')

function GetAnchoredPath()
    local v4 = next
    local v5, v6 = game.Players.LocalPlayer.PlayerGui.StudioGui.PropertiesPanel.List:GetDescendants()

    while true do
        local v7

        v6, v7 = v4(v5, v6)

        if v6 == nil then
            break
        end
        if v7:IsA('Frame') and v7.Name == 'name' then
            local _locked = v7:FindFirstChild('locked')

            if _locked and (_locked:IsA('TextLabel') and _locked.Text == 'Anchored') then
                print('Found Anchored frame:', v7.Name)

                return v7.Parent:FindFirstChild('edit').check
            end
        end
    end
end

loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Module.Lua'))()

local v9 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Client.Lua'))()

v9:Notify({
    Title = 'NukerHub',
    Description = 'Successfully loaded.',
}, {
    OutlineColor = Color3.fromRGB(80, 80, 80),
    Time = 5,
    Type = 'default',
})
wait(0.5)
v9:Notify({
    Title = 'Discord Server',
    Description = 'copy',
}, {
    OutlineColor = Color3.fromRGB(80, 80, 80),
    Time = 5,
    Type = 'option',
}, {
    Image = 'http://www.roblox.com/asset/?id=6023426923',
    ImageColor = Color3.fromRGB(255, 84, 84),
    Callback = function(p10)
        if p10 then
            setclipboard('https://discord.gg/nDzJC7bWmm')
        end
    end,
})

local function u12(p11)
    return _LocalPlayer.Character and (_LocalPlayer.Backpack:FindFirstChild(p11) or _LocalPlayer.Character:FindFirstChild(p11)) and true or false
end
local function u14(p13)
    if u12(p13) and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid') then
        if _LocalPlayer.Backpack:FindFirstChild(p13) then
            _LocalPlayer.Character.Humanoid:EquipTool(_LocalPlayer.Backpack:FindFirstChild(p13))
        elseif _LocalPlayer.Character:FindFirstChildWhichIsA('Tool') then
            _LocalPlayer.Character.Humanoid:UnequipTools()
        end
    end
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'Model Inserter'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame')

_Frame.Name = 'Frame'
_Frame.Size = UDim2.new(0, 200, 0, 200)
_Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.new(0.11372549086809158, 0.11372549086809158, 0.11372549086809158)
_Frame.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.2078431397676468)
_Frame.BorderSizePixel = 1
_Frame.ZIndex = 1
_Frame.Parent = _ScreenGui
Instance.new('UICorner').Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'TextLabel'
_TextLabel.Size = UDim2.new(0, 200, 0, 50)
_TextLabel.Position = UDim2.new(0, 0, 0.6, 0)
_TextLabel.BackgroundColor3 = Color3.new(0.6392157077789307, 0.6352941393852234, 0.6470588445663452)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'i will add more stuff later here.'
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.TextSize = 10
_TextLabel.Font = Enum.Font.FredokaOne
_TextLabel.ZIndex = 1
_TextLabel.Parent = _Frame

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Thickness = 1
_UIStroke.Parent = _TextLabel

local _TextBox = Instance.new('TextBox')

_TextBox.Name = 'TextBox'
_TextBox.Size = UDim2.new(0, 150, 0, 20)
_TextBox.Position = UDim2.new(0.1, 0, 0.2, 0)
_TextBox.BackgroundColor3 = Color3.new(0.30588236451148987, 0.30588236451148987, 0.30588236451148987)
_TextBox.Text = '115182995329665'
_TextBox.TextColor3 = Color3.new(255, 255, 255)
_TextBox.TextSize = 8
_TextBox.Font = Enum.Font.ArialBold
_TextBox.ZIndex = 1
_TextBox.Parent = _Frame
Instance.new('UICorner').Parent = _TextBox

local _UIStroke2 = Instance.new('UIStroke')

_UIStroke2.Thickness = 0.5
_UIStroke2.Parent = _TextBox

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Name = 'Line'
_TextLabel2.Size = UDim2.new(0, 200, 0, 1)
_TextLabel2.Position = UDim2.new(0, 0, 0.15, 0)
_TextLabel2.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel2.Text = ''
_TextLabel2.TextColor3 = Color3.new(0.10588236153125763, 0.16470588743686676, 0.20784315466880798)
_TextLabel2.TextSize = 8
_TextLabel2.Font = Enum.Font.Legacy
_TextLabel2.ZIndex = 1
_TextLabel2.Parent = _Frame

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Rotation = 0
_UIGradient.Parent = _TextLabel2
_UIGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(1, 1),
})

local _TextButton = Instance.new('TextButton')

_TextButton.Name = 'TextButton'
_TextButton.Size = UDim2.new(0, 150, 0, 30)
_TextButton.Position = UDim2.new(0.1, 0, 0.349, 0)
_TextButton.BackgroundColor3 = Color3.new(0.6392157077789307, 0.6352941393852234, 0.6470588445663452)
_TextButton.Text = ''
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.TextSize = 8
_TextButton.Font = Enum.Font.Legacy
_TextButton.ZIndex = 1
_TextButton.Parent = _Frame
Instance.new('UICorner').Parent = _TextButton

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Name = 'TextLabel'
_TextLabel3.Size = UDim2.new(0, 150, 0, 30)
_TextLabel3.Position = UDim2.new(0, 0, 0, 0)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Text = 'Insert'
_TextLabel3.TextColor3 = Color3.new(1, 1, 1)
_TextLabel3.TextSize = 8
_TextLabel3.Font = Enum.Font.ArialBold
_TextLabel3.ZIndex = 1
_TextLabel3.Parent = _TextButton

local _UIStroke3 = Instance.new('UIStroke')

_UIStroke3.Thickness = 1
_UIStroke3.Parent = _TextLabel3

local _UIGradient2 = Instance.new('UIGradient')

_UIGradient2.Rotation = -90
_UIGradient2.Parent = _TextButton

local _UIStroke4 = Instance.new('UIStroke')

_UIStroke4.Thickness = 1
_UIStroke4.Parent = _TextButton

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Name = 'Name'
_TextLabel4.Size = UDim2.new(0, 200, 0, 50)
_TextLabel4.Position = UDim2.new(0, 0, -0.05, 0)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Text = "Allvideo's Model Inserter"
_TextLabel4.TextColor3 = Color3.new(1, 1, 1)
_TextLabel4.TextSize = 15
_TextLabel4.Font = Enum.Font.SourceSansBold
_TextLabel4.ZIndex = 1
_TextLabel4.Parent = _Frame

function HasProperty(p29, p30)
    local v31, _ = pcall(function()
        p29[p30] = p29[p30]
    end)

    return v31
end
function MakeScript(p32, p33)
    local v34, v35 = pcall(function()
        return p33.Parent
    end)
    local v36 = v34 and v35 and v35 or workspace
    local v37 = game:GetService('ReplicatedStorage').StudioLiteFolder.RigEditScriptFolder.DanceScript.SL_CodeTextBox:Clone()

    v37.Text = "--// Generated by Allvideo's Model Inserter " .. u1 .. '\n\n' .. p33.Source

    local v38 = Instance.new(p32, v36)

    v38.Name = p33.Name

    local v39 = next
    local v40, v41 = p33:GetChildren()

    while true do
        local v42

        v41, v42 = v39(v40, v41)

        if v41 == nil then
            break
        end

        v42.Parent = v38
    end

    v37.Parent = v38

    pcall(function()
        p33.Parent = _LocalPlayer

        p33:Destroy()
    end)
end

_TextButton.MouseButton1Click:Connect(function()
    local u43 = tonumber(_TextBox.Text)

    if u43 then
        local v44, v45 = pcall(function()
            return game:GetObjects('rbxassetid://' .. u43)
        end)

        if v44 then
            if v45 and (#v45 > 0 and v45[1]) then
                local v46 = v45[1]
                local v47 = next
                local v48, v49 = v46:GetDescendants()

                while true do
                    local v50

                    v49, v50 = v47(v48, v49)

                    if v49 == nil then
                        break
                    end
                    if HasProperty(v50, 'Anchored') then
                        v50:SetAttribute('SL_Anchored', v50.Anchored)

                        v50.Anchored = true

                        if HasProperty(v50, 'CanCollide') then
                            v50:SetAttribute('SL_CanCollide', v50.CanCollide)
                        end
                        if HasProperty(v50, 'AssemblyAngularVelocity') then
                            v50:SetAttribute('SL_AssemblyAngularVelocity', v50.AssemblyAngularVelocity)
                        end
                    elseif v50.ClassName ~= 'Script' then
                        if v50.ClassName ~= 'LocalScript' then
                            if v50:IsA('ModuleScript') then
                                MakeScript('ModuleScript', v50)
                            end
                        else
                            MakeScript('LocalScript', v50)
                        end
                    else
                        MakeScript('Script', v50)
                    end
                end

                if v46.ClassName ~= 'Script' then
                    if v46.ClassName ~= 'LocalScript' then
                        if v46:IsA('ModuleScript') then
                            MakeScript('ModuleScript', v46)
                        end
                    else
                        MakeScript('LocalScript', v46)
                    end
                else
                    MakeScript('Script', v46)
                end
                if v46:IsA('Sky') then
                    v46.Parent = game:GetService('Lighting')
                else
                    v46.Parent = workspace
                end

                local _CFrame = workspace.FlyCameraFocus.CFrame

                if v46:IsA('Model') then
                    v46:MoveTo(_CFrame.Position)
                elseif v46:IsA('Folder') then
                    local _Parent = v46.Parent
                    local _Model = Instance.new('Model', _Parent)

                    v46.Parent = _Model

                    _Model:MoveTo(_CFrame.Position)

                    v46.Parent = _Parent

                    _Model:Destroy()
                end

                _TextBox.Text = 'Successfully Inserted'
            else
                _TextBox.TextColor3 = Color3.fromRGB(255, 0, 0)
                _TextBox.Text = 'Error! Model seems to not exist.'

                task.wait(2)

                _TextBox.Text = ''
            end
        else
            _TextBox.TextColor3 = Color3.fromRGB(255, 0, 0)
            _TextBox.Text = 'Error! Invalid Model ID or Model not found.'

            task.wait(2)

            _TextBox.Text = ''
        end
    else
        _TextBox.TextColor3 = Color3.fromRGB(255, 0, 0)
        _TextBox.Text = 'Invalid Model ID'

        task.wait(2)

        _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextBox.Text = ''
    end
end)

local _ScreenGui2 = Instance.new('ScreenGui', game.CoreGui)
local _UICorner = Instance.new('UICorner')
local _ImageLabel = Instance.new('ImageLabel')
local v57 = _LocalPlayer.PlayerGui.StudioGui.MainBar.toolbox:Clone()
local _LocalScript = v57:FindFirstChildOfClass('LocalScript')

if _LocalScript then
    _LocalScript:Destroy()
end

_ScreenGui2.Name = 'ModelToggler'

if v57:FindFirstChild('toolbox') then
    v57.toolbox.Image = 'rbxassetid://17329820770'
    v57.toolbox.ImageColor3 = Color3.fromRGB(255, 255, 255)
    _UICorner.CornerRadius = UDim.new(0, 6)
    _UICorner.Parent = v57.toolbox
    _UICorner.Name = 'Rounding'
    _ImageLabel.Parent = v57.toolbox
    v57.toolbox.Name = 'ImageToggle'
end

v57.Position = UDim2.new(0, 357, 0, 3)
v57.Parent = _LocalPlayer.PlayerGui.StudioGui.MainBar
v57.Name = 'Model Inserter Toggle'
v57.Text = 'Model Inserter'
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://9098469826'
_ImageLabel.ImageColor3 = Color3.fromRGB(24, 24, 24)
_ImageLabel.Position = UDim2.new(0, -12, 0, -12)
_ImageLabel.ScaleType = 'Slice'
_ImageLabel.Size = UDim2.new(1, 24, 1, 24)
_ImageLabel.SliceCenter = Rect.new(20, 20, 492, 492)

v57.MouseButton1Click:Connect(function()
    _Frame.Visible = not _Frame.Visible
end)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Name = 'TextButton'
_TextButton2.Size = UDim2.new(0, 30, 0, 30)
_TextButton2.Position = UDim2.new(0, 0, 0.85, 0)
_TextButton2.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton2.Text = 'F3X'
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.TextSize = 8
_TextButton2.Font = Enum.Font.Legacy
_TextButton2.ZIndex = 1
_TextButton2.Parent = _Frame

Instance.new('UICorner', _TextButton2)
_TextButton2.MouseButton1Click:connect(function()
    if u12('F3X') then
        u14('F3X')
    else
        local v60 = game:GetObjects('rbxassetid://9797801917')[1]

        v60.CanBeDropped = false
        v60.Name = 'F3X'
        v60.Parent = game:GetService('Players').LocalPlayer.Backpack;

        (function(p61)
            local u62 = {}
            local u63 = {}
            local u64 = {}

            local function u66(p65)
                if typeof(p65) == 'Instance' then
                    if u63[p65] then
                        return u63[p65]
                    elseif u62[p65] then
                        u63[p65] = u62[p65]()

                        return u63[p65]
                    else
                        warn('Real requiring: ' .. p65:GetFullName())

                        return require(p65)
                    end
                else
                    warn('Unable to require: ' .. tostring(p65))

                    return
                end
            end
            local function u74(p67, p68, p69)
                if not p68 then
                    warn('SYNTAX ERROR (' .. p67:GetFullName() .. '): ' .. (p69 or 'Unknown'))
                end

                local v73 = {
                    __index = function(_, p70)
                        if p70 == 'require' then
                            return u66
                        else
                            return p70 == 'getfenv' and function(p71)
                                local v72

                                if type(p71) ~= 'number' then
                                    v72 = getfenv(p71)
                                else
                                    v72 = getfenv(p71 == 0 and 2 or p71 + 1)
                                end
                                if v72.script == nil then
                                    error('Tried to get main envirionment')
                                end

                                return v72
                            end or getfenv()[p70]
                        end
                    end,
                }

                return setfenv(p68, setmetatable({script = p67}, v73))
            end
            local function u81(p75)
                if p75:IsA('Script') or p75.ClassName == 'ModuleScript' then
                    local v76 = u74(p75, loadstring(p75.Source, '=' .. p75:GetFullName()))

                    if p75.ClassName == 'Script' or p75.ClassName == 'LocalScript' then
                        u64[p75] = v76
                    elseif p75.ClassName == 'ModuleScript' then
                        u62[p75] = v76
                    end
                end

                local v77, v78, v79 = pairs(p75:GetChildren())

                while true do
                    local v80

                    v79, v80 = v77(v78, v79)

                    if v79 == nil then
                        break
                    end

                    u81(v80)
                end
            end

            u81(p61)

            local v82, v83, v84 = pairs(u64)

            while true do
                local v85

                v84, v85 = v82(v83, v84)

                if v84 == nil then
                    break
                end

                task.spawn(v85)
            end
        end)(v60)
        u14('F3X')
    end
end)

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Name = 'TextButton'
_TextButton3.Size = UDim2.new(0, 30, 0, 30)
_TextButton3.Position = UDim2.new(0.15, 0, 0.85, 0)
_TextButton3.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton3.Text = 'Scale'
_TextButton3.TextColor3 = Color3.new(1, 1, 1)
_TextButton3.TextSize = 8
_TextButton3.Font = Enum.Font.Legacy
_TextButton3.ZIndex = 1
_TextButton3.Parent = _Frame

Instance.new('UICorner', _TextButton3)

function GiveScaleGui()
    if game.CoreGui:FindFirstChild('Delete if no need (Scale Gui)') then
        return game.CoreGui['Delete if no need (Scale Gui)']:Destroy()
    end

    local _ScreenGui3 = Instance.new('ScreenGui')

    _ScreenGui3.Parent = game.CoreGui
    _ScreenGui3.Name = 'Delete if no need (Scale Gui)'

    local _Frame2 = Instance.new('Frame')

    _Frame2.Parent = _ScreenGui3
    _Frame2.Size = UDim2.new(0.3, 0, 0.25, 0)
    _Frame2.Position = UDim2.new(0, 0, 0, 0)
    _Frame2.BackgroundColor3 = Color3.fromRGB(50, 75, 120)
    _Frame2.BorderSizePixel = 0
    _Frame2.Draggable = true
    _Frame2.Active = true
    _Frame2.BackgroundTransparency = 0.1

    local _TextLabel5 = Instance.new('TextLabel')

    _TextLabel5.Parent = _Frame2
    _TextLabel5.Size = UDim2.new(1, 0, 0.3, 0)
    _TextLabel5.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel5.BackgroundTransparency = 1
    _TextLabel5.Text = tostring(_Frame2.Position)
    _TextLabel5.Font = Enum.Font.GothamBold
    _TextLabel5.TextSize = 20
    _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel5.TextStrokeTransparency = 0.5
    _TextLabel5.TextXAlignment = Enum.TextXAlignment.Center
    _TextLabel5.TextYAlignment = Enum.TextYAlignment.Center

    local _TextButton4 = Instance.new('TextButton')

    _TextButton4.Parent = _Frame2
    _TextButton4.Size = UDim2.new(0.8, 0, 0.3, 0)
    _TextButton4.Position = UDim2.new(0.1, 0, 0.6, 0)
    _TextButton4.BackgroundColor3 = Color3.fromRGB(80, 120, 180)
    _TextButton4.Text = 'Copy'
    _TextButton4.Font = Enum.Font.GothamBold
    _TextButton4.TextSize = 18
    _TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton4.TextStrokeTransparency = 0.5
    _TextButton4.AutoButtonColor = true

    local v91 = _Frame2

    _Frame2.GetPropertyChangedSignal(v91, 'Position'):Connect(function()
        local v92 = _Frame2
        local _ViewportSize = workspace.CurrentCamera.ViewportSize

        _TextLabel5.Text = '{' .. math.round(v92.AbsolutePosition.X / _ViewportSize.X * 1000) / 1000 .. ',0,' .. math.round(v92.AbsolutePosition.Y / _ViewportSize.Y * 1000) / 1000 .. ',0}'
    end)
    _TextButton4.MouseButton1Click:Connect(function()
        local v94 = _Frame2
        local _ViewportSize2 = workspace.CurrentCamera.ViewportSize
        local v96 = math.round(v94.AbsolutePosition.X / _ViewportSize2.X * 1000) / 1000
        local v97 = math.round(v94.AbsolutePosition.Y / _ViewportSize2.Y * 1000) / 1000

        setclipboard('{' .. v96 .. ',0,' .. v97 .. ',0}')
    end)
end

_TextButton3.MouseButton1Click:connect(GiveScaleGui)

local _TextButton5 = Instance.new('TextButton')

_TextButton5.Name = 'Anchor'
_TextButton5.Size = UDim2.new(0, 30, 0, 30)
_TextButton5.Position = UDim2.new(0.3, 0, 0.85, 0)
_TextButton5.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton5.Text = 'Anchor'
_TextButton5.TextColor3 = Color3.new(1, 1, 1)
_TextButton5.TextSize = 8
_TextButton5.Font = Enum.Font.Legacy
_TextButton5.ZIndex = 1
_TextButton5.Parent = _Frame

Instance.new('UICorner', _TextButton5)
_TextButton5.MouseButton1Click:Connect(function()
    local _SelectionBox = _LocalPlayer.PlayerGui.StudioGui.SelectionBox

    if _SelectionBox.Adornee ~= nil then
        if _SelectionBox.Adornee == workspace or _SelectionBox.Adornee == game.ReplicatedStorage then
            print('You cannot select workspace or ReplicatedStorage')
        else
            local v100 = next
            local v101, v102 = _SelectionBox.Adornee:GetDescendants()
            local v103 = 0
            local v104 = false

            while true do
                local v105

                v102, v105 = v100(v101, v102)

                if v102 == nil then
                    break
                end
                if v105:IsA('BasePart') and v105:GetAttribute('SL_Anchored') ~= nil then
                    v105:SetAttribute('SL_Anchored', not v105:GetAttribute('SL_Anchored'))

                    v104 = v105:GetAttribute('SL_Anchored')
                    v103 = v103 + 1
                end
            end

            if v103 > 0 then
                if v104 then
                    print('Anchored ' .. v103 .. ' Part(s)')
                else
                    print('UnAnchored ' .. v103 .. ' Part(s)')
                end
            else
                print('No part(s) found')
            end
        end
    else
        print('Select Something First (BasePart or model)')

        return
    end
end)

local _TextButton6 = Instance.new('TextButton')

_TextButton6.Name = 'Collide'
_TextButton6.Size = UDim2.new(0, 30, 0, 30)
_TextButton6.Position = UDim2.new(0.45, 0, 0.85, 0)
_TextButton6.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton6.Text = 'Collide'
_TextButton6.TextColor3 = Color3.new(1, 1, 1)
_TextButton6.TextSize = 8
_TextButton6.Font = Enum.Font.Legacy
_TextButton6.ZIndex = 1
_TextButton6.Parent = _Frame

Instance.new('UICorner', _TextButton6)
_TextButton6.MouseButton1Click:Connect(function()
    local _SelectionBox2 = _LocalPlayer.PlayerGui.StudioGui.SelectionBox

    if _SelectionBox2.Adornee ~= nil then
        if _SelectionBox2.Adornee == workspace or _SelectionBox2.Adornee == game.ReplicatedStorage then
            print('You cannot select workspace or ReplicatedStorage')
        else
            local v108 = next
            local v109, v110 = _SelectionBox2.Adornee:GetDescendants()
            local v111 = 0
            local v112 = false

            while true do
                local v113

                v110, v113 = v108(v109, v110)

                if v110 == nil then
                    break
                end
                if v113:IsA('BasePart') and v113:GetAttribute('SL_CanCollide') ~= nil then
                    v113:SetAttribute('SL_CanCollide', not v113:GetAttribute('SL_CanCollide'))

                    v112 = v113:GetAttribute('SL_CanCollide')
                    v111 = v111 + 1
                end
            end

            if v111 > 0 then
                if v112 then
                    print('Collided ' .. v111 .. ' Part(s)')
                else
                    print('NonCollided ' .. v111 .. ' Part(s)')
                end
            else
                print('No part(s) found')
            end
        end
    else
        print('Select Something First (BasePart or model)')

        return
    end
end)

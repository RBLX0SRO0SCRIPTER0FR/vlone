
if _G.SimpleSpyExecuted and type(_G.SimpleSpyShutdown) == 'function' then
    print(pcall(_G.SimpleSpyShutdown))
end

local _Players = game:GetService('Players')
local _CoreGui = game:GetService('CoreGui')
local u3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/SLH-Seth/Savt15spyw6t/refs/heads/main/1hsy36'))()
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _Frame2 = Instance.new('Frame')
local _ScrollingFrame = Instance.new('ScrollingFrame')
local _UIListLayout = Instance.new('UIListLayout')
local _Frame3 = Instance.new('Frame')
local _Frame4 = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextButton = Instance.new('TextButton')
local _Frame5 = Instance.new('Frame')
local _Frame6 = Instance.new('Frame')
local _ScrollingFrame2 = Instance.new('ScrollingFrame')
local _UIGridLayout = Instance.new('UIGridLayout')
local _Frame7 = Instance.new('Frame')
local _Frame8 = Instance.new('Frame')
local _TextLabel2 = Instance.new('TextLabel')
local _TextButton2 = Instance.new('TextButton')
local _Frame9 = Instance.new('Frame')
local _TextButton3 = Instance.new('TextButton')
local _TextButton4 = Instance.new('TextButton')
local _ImageLabel = Instance.new('ImageLabel')
local _TextButton5 = Instance.new('TextButton')
local _ImageLabel2 = Instance.new('ImageLabel')
local _TextButton6 = Instance.new('TextButton')
local _ImageLabel3 = Instance.new('ImageLabel')
local _Frame10 = Instance.new('Frame')
local _TextLabel3 = Instance.new('TextLabel')
local _ScreenGui2 = Instance.new('ScreenGui', _Frame)
local _ImageButton = Instance.new('ImageButton', _ScreenGui2)

Instance.new('UICorner', _ImageButton)

_ScreenGui.Name = 'SimpleSpy2'
_ScreenGui.ResetOnSpawn = false

local v33 = _CoreGui:FindFirstChild(_ScreenGui.Name)

if v33 and v33 ~= _ScreenGui then
    v33:Destroy()
end

_Frame.Name = 'Background'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame.BackgroundTransparency = 1
_Frame.Position = UDim2.new(0, 160, 0, 100)
_Frame.Size = UDim2.new(0, 450, 0, 268)
_Frame.Active = true
_Frame.Draggable = true
_ImageButton.Position = UDim2.new(0, 100, 0, 60)
_ImageButton.Size = UDim2.new(0, 40, 0, 40)
_ImageButton.BackgroundColor3 = Color3.fromRGB(53, 52, 55)
_ImageButton.Image = 'rbxassetid://7072720870'
_ImageButton.Active = true
_ImageButton.Draggable = true

_ImageButton.MouseButton1Down:connect(function()
    _ImageButton.Image = _Frame.Visible and 'rbxassetid://7072720870' or 'rbxassetid://7072719338'
    _Frame.Visible = not _Frame.Visible
end)

_Frame2.Name = 'LeftPanel'
_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.fromRGB(53, 52, 55)
_Frame2.BorderSizePixel = 0
_Frame2.Position = UDim2.new(0, 0, 0, 19)
_Frame2.Size = UDim2.new(0, 131, 0, 249)
_ScrollingFrame.Name = 'LogList'
_ScrollingFrame.Parent = _Frame2
_ScrollingFrame.Active = true
_ScrollingFrame.BackgroundColor3 = Color3.new(1, 1, 1)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.BorderSizePixel = 0
_ScrollingFrame.Position = UDim2.new(0, 0, 0, 9)
_ScrollingFrame.Size = UDim2.new(0, 131, 0, 232)
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.ScrollBarThickness = 4
_UIListLayout.Parent = _ScrollingFrame
_UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
_Frame3.Name = 'RemoteTemplate'
_Frame3.Parent = _ScrollingFrame
_Frame3.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame3.BackgroundTransparency = 1
_Frame3.Size = UDim2.new(0, 117, 0, 27)
_Frame4.Name = 'ColorBar'
_Frame4.Parent = _Frame3
_Frame4.BackgroundColor3 = Color3.fromRGB(255, 242, 0)
_Frame4.BorderSizePixel = 0
_Frame4.Position = UDim2.new(0, 0, 0, 1)
_Frame4.Size = UDim2.new(0, 7, 0, 18)
_Frame4.ZIndex = 2
_TextLabel.Name = 'Text'
_TextLabel.Parent = _Frame3
_TextLabel.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Position = UDim2.new(0, 12, 0, 1)
_TextLabel.Size = UDim2.new(0, 105, 0, 18)
_TextLabel.ZIndex = 2
_TextLabel.Font = Enum.Font.SourceSans
_TextLabel.Text = 'TEXT'
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.TextSize = 14
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.TextWrapped = true
_TextButton.Name = 'Button'
_TextButton.Parent = _Frame3
_TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton.BackgroundTransparency = 0.75
_TextButton.BorderColor3 = Color3.new(1, 1, 1)
_TextButton.Position = UDim2.new(0, 0, 0, 1)
_TextButton.Size = UDim2.new(0, 117, 0, 18)
_TextButton.AutoButtonColor = false
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = ''
_TextButton.TextColor3 = Color3.new(0, 0, 0)
_TextButton.TextSize = 14
_Frame5.Name = 'RightPanel'
_Frame5.Parent = _Frame
_Frame5.BackgroundColor3 = Color3.fromRGB(37, 36, 38)
_Frame5.BorderSizePixel = 0
_Frame5.Position = UDim2.new(0, 131, 0, 19)
_Frame5.Size = UDim2.new(0, 319, 0, 249)
_Frame6.Name = 'CodeBox'
_Frame6.Parent = _Frame5
_Frame6.BackgroundColor3 = Color3.new(0.0823529, 0.0745098, 0.0784314)
_Frame6.BorderSizePixel = 0
_Frame6.Size = UDim2.new(0, 319, 0, 119)
_ScrollingFrame2.Parent = _Frame5
_ScrollingFrame2.Active = true
_ScrollingFrame2.BackgroundColor3 = Color3.new(1, 1, 1)
_ScrollingFrame2.BackgroundTransparency = 1
_ScrollingFrame2.Position = UDim2.new(0, 0, 0.5, 0)
_ScrollingFrame2.Size = UDim2.new(1, 0, 0.5, -9)
_ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame2.ScrollBarThickness = 4
_UIGridLayout.Parent = _ScrollingFrame2
_UIGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
_UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
_UIGridLayout.CellPadding = UDim2.new(0, 0, 0, 0)
_UIGridLayout.CellSize = UDim2.new(0, 94, 0, 27)
_Frame7.Name = 'FunctionTemplate'
_Frame7.Parent = _ScrollingFrame2
_Frame7.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame7.BackgroundTransparency = 1
_Frame7.Size = UDim2.new(0, 117, 0, 23)
_Frame8.Name = 'ColorBar'
_Frame8.Parent = _Frame7
_Frame8.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame8.BorderSizePixel = 0
_Frame8.Position = UDim2.new(0, 7, 0, 10)
_Frame8.Size = UDim2.new(0, 7, 0, 18)
_Frame8.ZIndex = 3
_TextLabel2.Name = 'Text'
_TextLabel2.Parent = _Frame7
_TextLabel2.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Position = UDim2.new(0, 19, 0, 10)
_TextLabel2.Size = UDim2.new(0, 69, 0, 18)
_TextLabel2.ZIndex = 2
_TextLabel2.Font = Enum.Font.SourceSans
_TextLabel2.Text = 'TEXT'
_TextLabel2.TextColor3 = Color3.new(1, 1, 1)
_TextLabel2.TextSize = 14
_TextLabel2.TextStrokeColor3 = Color3.new(0.145098, 0.141176, 0.14902)
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.TextWrapped = true
_TextButton2.Name = 'Button'
_TextButton2.Parent = _Frame7
_TextButton2.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton2.BackgroundTransparency = 0.69999998807907
_TextButton2.BorderColor3 = Color3.new(1, 1, 1)
_TextButton2.Position = UDim2.new(0, 7, 0, 10)
_TextButton2.Size = UDim2.new(0, 80, 0, 18)
_TextButton2.AutoButtonColor = false
_TextButton2.Font = Enum.Font.SourceSans
_TextButton2.Text = ''
_TextButton2.TextColor3 = Color3.new(0, 0, 0)
_TextButton2.TextSize = 14
_Frame9.Name = 'TopBar'
_Frame9.Parent = _Frame
_Frame9.BackgroundColor3 = Color3.fromRGB(37, 35, 38)
_Frame9.BorderSizePixel = 0
_Frame9.Size = UDim2.new(0, 450, 0, 19)
_TextButton3.Name = 'Simple'
_TextButton3.Parent = _Frame9
_TextButton3.BackgroundColor3 = Color3.new(1, 1, 1)
_TextButton3.AutoButtonColor = false
_TextButton3.BackgroundTransparency = 1
_TextButton3.Position = UDim2.new(0, 5, 0, 0)
_TextButton3.Size = UDim2.new(0, 57, 0, 18)
_TextButton3.Font = Enum.Font.SourceSansBold
_TextButton3.Text = 'SimpleSpy For Mobile'
_TextButton3.TextColor3 = Color3.new(0, 0, 1)
_TextButton3.TextSize = 14
_TextButton3.TextXAlignment = Enum.TextXAlignment.Left
_TextButton4.Name = 'CloseButton'
_TextButton4.Parent = _Frame9
_TextButton4.BackgroundColor3 = Color3.new(0.145098, 0.141176, 0.14902)
_TextButton4.BorderSizePixel = 0
_TextButton4.Position = UDim2.new(1, -19, 0, 0)
_TextButton4.Size = UDim2.new(0, 19, 0, 19)
_TextButton4.Font = Enum.Font.SourceSans
_TextButton4.Text = ''
_TextButton4.TextColor3 = Color3.new(0, 0, 0)
_TextButton4.TextSize = 14
_ImageLabel.Parent = _TextButton4
_ImageLabel.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Position = UDim2.new(0, 5, 0, 5)
_ImageLabel.Size = UDim2.new(0, 9, 0, 9)
_ImageLabel.Image = 'http://www.roblox.com/asset/?id=5597086202'
_TextButton5.Name = 'MaximizeButton'
_TextButton5.Parent = _Frame9
_TextButton5.BackgroundColor3 = Color3.new(0.145098, 0.141176, 0.14902)
_TextButton5.BorderSizePixel = 0
_TextButton5.Position = UDim2.new(1, -38, 0, 0)
_TextButton5.Size = UDim2.new(0, 19, 0, 19)
_TextButton5.Font = Enum.Font.SourceSans
_TextButton5.Text = ''
_TextButton5.TextColor3 = Color3.new(0, 0, 0)
_TextButton5.TextSize = 14
_ImageLabel2.Parent = _TextButton5
_ImageLabel2.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.Position = UDim2.new(0, 5, 0, 5)
_ImageLabel2.Size = UDim2.new(0, 9, 0, 9)
_ImageLabel2.Image = 'http://www.roblox.com/asset/?id=5597108117'
_TextButton6.Name = 'MinimizeButton'
_TextButton6.Parent = _Frame9
_TextButton6.BackgroundColor3 = Color3.new(0.145098, 0.141176, 0.14902)
_TextButton6.BorderSizePixel = 0
_TextButton6.Position = UDim2.new(1, -57, 0, 0)
_TextButton6.Size = UDim2.new(0, 19, 0, 19)
_TextButton6.Font = Enum.Font.SourceSans
_TextButton6.Text = ''
_TextButton6.TextColor3 = Color3.new(0, 0, 0)
_TextButton6.TextSize = 14
_ImageLabel3.Parent = _TextButton6
_ImageLabel3.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel3.BackgroundTransparency = 1
_ImageLabel3.Position = UDim2.new(0, 5, 0, 5)
_ImageLabel3.Size = UDim2.new(0, 9, 0, 9)
_ImageLabel3.Image = 'http://www.roblox.com/asset/?id=5597105827'
_Frame10.Name = 'ToolTip'
_Frame10.Parent = _ScreenGui
_Frame10.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
_Frame10.BackgroundTransparency = 0.1
_Frame10.BorderColor3 = Color3.new(1, 1, 1)
_Frame10.Size = UDim2.new(0, 200, 0, 50)
_Frame10.ZIndex = 3
_Frame10.Visible = false
_TextLabel3.Parent = _Frame10
_TextLabel3.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Position = UDim2.new(0, 2, 0, 2)
_TextLabel3.Size = UDim2.new(0, 196, 0, 46)
_TextLabel3.ZIndex = 3
_TextLabel3.Font = Enum.Font.SourceSans
_TextLabel3.Text = 'This is some slightly longer text.'
_TextLabel3.TextColor3 = Color3.new(1, 1, 1)
_TextLabel3.TextSize = 14
_TextLabel3.TextWrapped = true
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel3.TextYAlignment = Enum.TextYAlignment.Top

local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local _ContentProvider = game:GetService('ContentProvider')
local _TextService = game:GetService('TextService')
local u39 = nil

Color3.new(0.321569, 0.333333, 1)
Color3.new(0.8, 0.8, 0.8)

local u40 = 999999999
local u41 = false
local u42 = false
local u43 = false
local u44 = false
local u45 = false
local u46 = {}
local u47 = nil
local u48 = {}
local u49 = {}
local u50 = false
local u51 = nil
local u52 = nil
local u53 = {}
local u54 = {}
local _RemoteEvent = Instance.new('RemoteEvent')
local _RemoteFunction = Instance.new('RemoteFunction')
local _FireServer = _RemoteEvent.FireServer
local _InvokeServer = _RemoteFunction.InvokeServer

_G.SIMPLESPYCONFIG_MaxRemotes = 500

local u59 = 4
local u60 = {}
local u61 = nil
local u62 = {}
local u63 = ''
local u64 = ''
local u65 = nil
local u66 = nil
local u67 = nil
local u68 = nil
local u69 = false
local u70 = false
local u71 = {}
local u72 = {}
local u73 = true
local u74 = {}
local u75 = {}
local u76 = nil
local u77 = {}
local u78 = false
local u79 = false
local u80 = false

function u62.ArgsToString(_, p81, p82)
    assert(typeof(p81) == 'string', 'string expected, got ' .. typeof(p81))
    assert(typeof(p82) == 'table', 'table expected, got ' .. typeof(p82))

    return v2v({args = p82}) .. '\n\n' .. p81 .. '(unpack(args))'
end
function u62.TableToVars(_, p83)
    assert(typeof(p83) == 'table', 'table expected, got ' .. typeof(p83))

    return v2v(p83)
end
function u62.ValueToVar(_, p84, p85)
    assert(p85 == nil or typeof(p85) == 'string', 'string expected, got ' .. typeof(p85))

    return v2v({
        [p85 or 1] = p84,
    })
end
function u62.ValueToString(_, p86)
    return v2s(p86)
end
function u62.GetFunctionInfo(_, p87)
    assert(typeof(p87) == 'function', 'Instance expected, got ' .. typeof(p87))
    warn('Function info currently unavailable due to crashing in Synapse X')

    return v2v({
        functionInfo = {
            info = debug.getinfo(p87),
            constants = debug.getconstants(p87),
        },
    })
end
function u62.GetRemoteFiredSignal(_, p88)
    assert(typeof(p88) == 'Instance', 'Instance expected, got ' .. typeof(p88))

    if not u74[p88] then
        u74[p88] = newSignal()
    end

    return u74[p88]
end
function u62.HookRemote(_, p89, p90)
    assert(typeof(p89) == 'Instance', 'Instance expected, got ' .. typeof(p89))
    assert(typeof(p90) == 'function', 'function expected, got ' .. typeof(p90))

    u75[p89] = p90
end
function u62.BlockRemote(_, p91)
    assert(typeof(p91) == 'Instance' or typeof(p91) == 'string', 'Instance | string expected, got ' .. typeof(p91))

    u49[p91] = true
end
function u62.ExcludeRemote(_, p92)
    assert(typeof(p92) == 'Instance' or typeof(p92) == 'string', 'Instance | string expected, got ' .. typeof(p92))

    u48[p92] = true
end
function newSignal()
    local u93 = {}

    return {
        Connect = function(_, p94)
            assert(u93, 'Signal is closed')

            u93[tostring(p94)] = p94

            return {
                Connected = true,
                Disconnect = function(p95)
                    if not u93 then
                        warn('Signal is already closed')
                    end

                    p95.Connected = false
                    u93[tostring(p94)] = nil
                end,
            }
        end,
        Wait = function(p96)
            local u97 = coroutine.running()
            local u98 = nil

            u98 = p96:Connect(function()
                u98:Disconnect()

                if coroutine.status(u97) == 'suspended' then
                    coroutine.resume(u97)
                end
            end)

            coroutine.yield()
        end,
        Fire = function(_, ...)
            local v99, v100, v101 = pairs(u93)

            while true do
                local v102

                v101, v102 = v99(v100, v101)

                if v101 == nil then
                    break
                end

                coroutine.wrap(v102)(...)
            end
        end,
    }
end
function clean()
    local _SIMPLESPYCONFIG_MaxRemotes = _G.SIMPLESPYCONFIG_MaxRemotes

    if (not typeof(_SIMPLESPYCONFIG_MaxRemotes) == 'number' and math.floor(_SIMPLESPYCONFIG_MaxRemotes) ~= _SIMPLESPYCONFIG_MaxRemotes and 500 or _SIMPLESPYCONFIG_MaxRemotes) < #u54 then
        for v104 = 100, #u54 do
            local v105 = u54[v104]

            if typeof(v105[1]) == 'RBXScriptConnection' then
                v105[1]:Disconnect()
            end
            if typeof(v105[2]) == 'Instance' then
                v105[2]:Destroy()
            end
        end

        local v106 = {}

        for v107 = 1, 100 do
            table.insert(v106, u54[v107])
        end

        u54 = v106
    end
end
function scaleToolTip()
    local v108 = _TextService:GetTextSize(_TextLabel3.Text, _TextLabel3.TextSize, _TextLabel3.Font, Vector2.new(196, math.huge))

    _TextLabel3.Size = UDim2.new(0, v108.X, 0, v108.Y)
    _Frame10.Size = UDim2.new(0, v108.X + 4, 0, v108.Y + 4)
end
function onToggleButtonHover()
    if u50 then
        _TweenService:Create(_TextButton3, TweenInfo.new(0.5), {
            TextColor3 = Color3.fromRGB(68, 206, 91),
        }):Play()
    else
        _TweenService:Create(_TextButton3, TweenInfo.new(0.5), {
            TextColor3 = Color3.fromRGB(252, 51, 51),
        }):Play()
    end
end
function onToggleButtonUnhover()
    _TweenService:Create(_TextButton3, TweenInfo.new(0.5), {
        TextColor3 = Color3.fromRGB(255, 255, 255),
    }):Play()
end
function onXButtonHover()
    _TweenService:Create(_TextButton4, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(255, 60, 60),
    }):Play()
end
function onXButtonUnhover()
    _TweenService:Create(_TextButton4, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(37, 36, 38),
    }):Play()
end
function onToggleButtonClick()
    if u50 then
        _TweenService:Create(_TextButton3, TweenInfo.new(0.5), {
            TextColor3 = Color3.fromRGB(252, 51, 51),
        }):Play()
    else
        _TweenService:Create(_TextButton3, TweenInfo.new(0.5), {
            TextColor3 = Color3.fromRGB(68, 206, 91),
        }):Play()
    end

    toggleSpyMethod()
end
function connectResize()
    local u109 = workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'):Connect(bringBackOnResize)

    workspace:GetPropertyChangedSignal('CurrentCamera'):Connect(function()
        u109:Disconnect()

        if workspace.CurrentCamera then
            u109 = workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'):Connect(bringBackOnResize)
        end
    end)
end
function bringBackOnResize()
    validateSize()

    if u44 then
        minimizeSize()
    else
        maximizeSize()
    end

    local _X = _Frame.AbsolutePosition.X
    local _Y = _Frame.AbsolutePosition.Y
    local _ViewportSize = workspace.CurrentCamera.ViewportSize

    if _X < 0 or _ViewportSize.X - (u44 and 131 or _Frame.AbsoluteSize.X) < _X then
        _X = _X < 0 and 0 or _ViewportSize.X - (u44 and 131 or _Frame.AbsoluteSize.X)
    end
    if _Y < 0 or _ViewportSize.Y - (u42 and 19 or _Frame.AbsoluteSize.Y) - 36 < _Y then
        _Y = _Y < 0 and 0 or _ViewportSize.Y - (u42 and 19 or _Frame.AbsoluteSize.Y) - 36
    end

    _TweenService:Create(_Frame, TweenInfo.new(0.1), {
        Position = UDim2.new(0, _X, 0, _Y),
    }):Play()
end
function onBarInput(p113)
    if p113.UserInputType == Enum.UserInputType.MouseButton1 then
        local u114 = _UserInputService:GetMouseLocation()
        local u115 = _Frame.AbsolutePosition - u114
        local u116 = u115 + u114

        _RunService:BindToRenderStep('drag', 1, function()
            local v117 = _UserInputService:GetMouseLocation()

            if v117 ~= u114 then
                local _X2 = (u115 + v117).X
                local _Y2 = (u115 + v117).Y
                local _ViewportSize2 = workspace.CurrentCamera.ViewportSize

                if _X2 < 0 and _X2 < u116.X or _ViewportSize2.X - (u44 and 131 or _Frame9.AbsoluteSize.X) < _X2 and u116.X < _X2 then
                    _X2 = _X2 < 0 and 0 or _ViewportSize2.X - (u44 and 131 or _Frame9.AbsoluteSize.X)
                end
                if _Y2 < 0 and _Y2 < u116.Y or _ViewportSize2.Y - (u42 and 19 or _Frame.AbsoluteSize.Y) - 36 < _Y2 and u116.Y < _Y2 then
                    _Y2 = _Y2 < 0 and 0 or _ViewportSize2.Y - (u42 and 19 or _Frame.AbsoluteSize.Y) - 36
                end

                u116 = Vector2.new(_X2, _Y2)
                u114 = v117

                _TweenService:Create(_Frame, TweenInfo.new(0.1), {
                    Position = UDim2.new(0, u116.X, 0, u116.Y),
                }):Play()
            end
        end)
        table.insert(u77, _UserInputService.InputEnded:Connect(function(p121)
            if p113 == p121 then
                _RunService:UnbindFromRenderStep('drag')
            end
        end))
    end
end
function fadeOut(p122)
    local v123, v124, v125 = pairs(p122)
    local u126 = {}

    while true do
        local u127

        v125, u127 = v123(v124, v125)

        if v125 == nil then
            break
        end
        if typeof(u127) == 'Instance' and (u127:IsA('GuiObject') and u127.Visible) then
            coroutine.wrap(function()
                u126[u127] = {
                    BackgroundTransparency = u127.BackgroundTransparency,
                }

                _TweenService:Create(u127, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()

                if u127:IsA('TextBox') or (u127:IsA('TextButton') or u127:IsA('TextLabel')) then
                    u126[u127].TextTransparency = u127.TextTransparency

                    _TweenService:Create(u127, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
                elseif u127:IsA('ImageButton') or u127:IsA('ImageLabel') then
                    u126[u127].ImageTransparency = u127.ImageTransparency

                    _TweenService:Create(u127, TweenInfo.new(0.5), {ImageTransparency = 1}):Play()
                end

                wait(0.5)

                u127.Visible = false

                local v128, v129, v130 = pairs(u126[u127])

                while true do
                    local v131

                    v130, v131 = v128(v129, v130)

                    if v130 == nil then
                        break
                    end

                    u127[v130] = v131
                end

                u126[u127] = true
            end)()
        end
    end

    return function()
        local v132, v133, u134 = pairs(u126)

        while true do
            local v135

            u134, v135 = v132(v133, u134)

            if u134 == nil then
                break
            end

            coroutine.wrap(function()
                local v136 = {
                    BackgroundTransparency = u134.BackgroundTransparency,
                }

                u134.BackgroundTransparency = 1

                _TweenService:Create(u134, TweenInfo.new(0.5), {
                    BackgroundTransparency = v136.BackgroundTransparency,
                }):Play()

                if u134:IsA('TextBox') or (u134:IsA('TextButton') or u134:IsA('TextLabel')) then
                    v136.TextTransparency = u134.TextTransparency
                    u134.TextTransparency = 1

                    _TweenService:Create(u134, TweenInfo.new(0.5), {
                        TextTransparency = v136.TextTransparency,
                    }):Play()
                elseif u134:IsA('ImageButton') or u134:IsA('ImageLabel') then
                    v136.ImageTransparency = u134.ImageTransparency
                    u134.ImageTransparency = 1

                    _TweenService:Create(u134, TweenInfo.new(0.5), {
                        ImageTransparency = v136.ImageTransparency,
                    }):Play()
                end

                u134.Visible = true
            end)()
        end
    end
end
function toggleMinimize(p137)
    if (not u41 or p137) and not u45 then
        u41 = true
        u42 = not u42

        if u42 then
            if not u44 then
                toggleSideTray(true)
            end

            _Frame2.Visible = true

            _TweenService:Create(_Frame2, TweenInfo.new(0.5), {
                Size = UDim2.new(0, 131, 0, 0),
            }):Play()
            wait(0.5)

            local v138 = _Frame2

            u65 = fadeOut(v138:GetDescendants())

            wait(0.5)
        else
            _TweenService:Create(_Frame2, TweenInfo.new(0.5), {
                Size = UDim2.new(0, 131, 0, 249),
            }):Play()
            wait(0.5)

            if u65 then
                u65()

                u65 = nil
            end

            bringBackOnResize()
        end

        u41 = false
    end
end
function toggleSideTray(p139)
    if (not u43 or p139) and not u45 then
        u43 = true
        u44 = not u44

        if u44 then
            local v140 = _Frame5

            u66 = fadeOut(v140:GetDescendants())

            wait(0.5)
            minimizeSize(0.5)
            wait(0.5)

            _Frame5.Visible = false
        else
            if u42 then
                toggleMinimize(true)
            end

            _Frame5.Visible = true

            maximizeSize(0.5)
            wait(0.5)

            if u66 then
                u66()
            end

            bringBackOnResize()
        end

        u43 = false
    end
end
function toggleMaximize()
    if not (u44 or u45) then
        u45 = true

        local _TextButton7 = Instance.new('TextButton')
        local u142 = UDim2.new(0, _Frame6.AbsoluteSize.X, 0, _Frame6.AbsoluteSize.Y)
        local u143 = UDim2.new(0, _Frame6.AbsolutePosition.X, 0, _Frame6.AbsolutePosition.Y)

        _TextButton7.Size = UDim2.new(1, 0, 1, 0)
        _TextButton7.BackgroundColor3 = Color3.new()
        _TextButton7.BorderSizePixel = 0
        _TextButton7.Text = 0
        _TextButton7.ZIndex = 3
        _TextButton7.BackgroundTransparency = 1
        _TextButton7.AutoButtonColor = false
        _Frame6.ZIndex = 4
        _Frame6.Position = u143
        _Frame6.Size = u142

        _TweenService:Create(_Frame6, TweenInfo.new(0.5), {
            Size = UDim2.new(0.5, 0, 0.5, 0),
            Position = UDim2.new(0.25, 0, 0.25, 0),
        }):Play()
        _TweenService:Create(_TextButton7, TweenInfo.new(0.5), {BackgroundTransparency = 0.5}):Play()
        _TextButton7.MouseButton1Click:Connect(function()
            if _UserInputService:GetMouseLocation().Y + 36 < _Frame6.AbsolutePosition.Y or (_UserInputService:GetMouseLocation().Y + 36 > _Frame6.AbsolutePosition.Y + _Frame6.AbsoluteSize.Y or (_UserInputService:GetMouseLocation().X < _Frame6.AbsolutePosition.X or _UserInputService:GetMouseLocation().X > _Frame6.AbsolutePosition.X + _Frame6.AbsoluteSize.X)) then
                local v144 = {
                    Size = u142,
                    Position = u143,
                }

                _TweenService:Create(_Frame6, TweenInfo.new(0.5), v144):Play()
                _TweenService:Create(_TextButton7, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()

                u45 = false

                wait(0.5)
                _TextButton7:Destroy()

                _Frame6.Size = UDim2.new(1, 0, 0.5, 0)
                _Frame6.Position = UDim2.new(0, 0, 0, 0)
                _Frame6.ZIndex = 0
            end
        end)
    end
end
function maximizeSize(p145)
    local v146 = p145 or 0.05

    _TweenService:Create(_Frame2, TweenInfo.new(v146), {
        Size = UDim2.fromOffset(_Frame2.AbsoluteSize.X, _Frame.AbsoluteSize.Y - _Frame9.AbsoluteSize.Y),
    }):Play()
    _TweenService:Create(_Frame5, TweenInfo.new(v146), {
        Size = UDim2.fromOffset(_Frame.AbsoluteSize.X - _Frame2.AbsoluteSize.X, _Frame.AbsoluteSize.Y - _Frame9.AbsoluteSize.Y),
    }):Play()
    _TweenService:Create(_Frame9, TweenInfo.new(v146), {
        Size = UDim2.fromOffset(_Frame.AbsoluteSize.X, _Frame9.AbsoluteSize.Y),
    }):Play()
    _TweenService:Create(_ScrollingFrame2, TweenInfo.new(v146), {
        Size = UDim2.fromOffset(_Frame.AbsoluteSize.X - _Frame2.AbsoluteSize.X, 110),
        Position = UDim2.fromOffset(0, _Frame.AbsoluteSize.Y - 119 - _Frame9.AbsoluteSize.Y),
    }):Play()
    _TweenService:Create(_Frame6, TweenInfo.new(v146), {
        Size = UDim2.fromOffset(_Frame.AbsoluteSize.X - _Frame2.AbsoluteSize.X, _Frame.AbsoluteSize.Y - 119 - _Frame9.AbsoluteSize.Y),
    }):Play()
    _TweenService:Create(_ScrollingFrame, TweenInfo.new(v146), {
        Size = UDim2.fromOffset(_ScrollingFrame.AbsoluteSize.X, _Frame.AbsoluteSize.Y - _Frame9.AbsoluteSize.Y - 18),
    }):Play()
end
function minimizeSize(p147)
    local v148 = p147 or 0.05

    _TweenService:Create(_Frame2, TweenInfo.new(v148), {
        Size = UDim2.fromOffset(_Frame2.AbsoluteSize.X, _Frame.AbsoluteSize.Y - _Frame9.AbsoluteSize.Y),
    }):Play()
    _TweenService:Create(_Frame5, TweenInfo.new(v148), {
        Size = UDim2.fromOffset(0, _Frame.AbsoluteSize.Y - _Frame9.AbsoluteSize.Y),
    }):Play()
    _TweenService:Create(_Frame9, TweenInfo.new(v148), {
        Size = UDim2.fromOffset(_Frame2.AbsoluteSize.X, _Frame9.AbsoluteSize.Y),
    }):Play()
    _TweenService:Create(_ScrollingFrame2, TweenInfo.new(v148), {
        Size = UDim2.fromOffset(0, 119),
        Position = UDim2.fromOffset(0, _Frame.AbsoluteSize.Y - 119 - _Frame9.AbsoluteSize.Y),
    }):Play()
    _TweenService:Create(_Frame6, TweenInfo.new(v148), {
        Size = UDim2.fromOffset(0, _Frame.AbsoluteSize.Y - 119 - _Frame9.AbsoluteSize.Y),
    }):Play()
    _TweenService:Create(_ScrollingFrame, TweenInfo.new(v148), {
        Size = UDim2.fromOffset(_ScrollingFrame.AbsoluteSize.X, _Frame.AbsoluteSize.Y - _Frame9.AbsoluteSize.Y - 18),
    }):Play()
end
function validateSize()
    local _X3 = _Frame.AbsoluteSize.X
    local _Y3 = _Frame.AbsoluteSize.Y
    local _ViewportSize3 = workspace.CurrentCamera.ViewportSize

    if _X3 + _Frame.AbsolutePosition.X <= _ViewportSize3.X then
        if _Y3 + _Frame.AbsolutePosition.Y > _ViewportSize3.Y then
            if _ViewportSize3.X - _Frame.AbsolutePosition.Y < 268 then
                _Y3 = 268
            else
                _Y3 = _ViewportSize3.Y - _Frame.AbsolutePosition.Y
            end
        end
    elseif _ViewportSize3.X - _Frame.AbsolutePosition.X < 450 then
        _X3 = 450
    else
        _X3 = _ViewportSize3.X - _Frame.AbsolutePosition.X
    end

    _Frame.Size = UDim2.fromOffset(_X3, _Y3)
end
function getPlayerFromInstance(p152)
    local v153 = _Players
    local v154, v155, v156 = pairs(v153:GetPlayers())

    while true do
        local v157

        v156, v157 = v154(v155, v156)

        if v156 == nil then
            break
        end
        if v157.Character and (p152:IsDescendantOf(v157.Character) or p152 == v157.Character) then
            return v157
        end
    end
end
function eventSelect(p158)
    if u47 and (u47.Log and u47.Log.Button) then
        _TweenService:Create(u47.Log.Button, TweenInfo.new(0.5), {
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        }):Play()

        u47 = nil
    end

    local v159, v160, v161 = pairs(u46)

    while true do
        local v162

        v161, v162 = v159(v160, v161)

        if v161 == nil then
            break
        end
        if p158 == v162.Log then
            u47 = v162
        end
    end

    if u47 and u47.Log then
        _TweenService:Create(p158.Button, TweenInfo.new(0.5), {
            BackgroundColor3 = Color3.fromRGB(92, 126, 229),
        }):Play()
        u67:setRaw(u47.GenScript)
    end
    if u44 then
        toggleSideTray()
    end
end
function updateFunctionCanvas()
    _ScrollingFrame2.CanvasSize = UDim2.fromOffset(_UIGridLayout.AbsoluteContentSize.X, _UIGridLayout.AbsoluteContentSize.Y)
end
function updateRemoteCanvas()
    _ScrollingFrame.CanvasSize = UDim2.fromOffset(_UIListLayout.AbsoluteContentSize.X, _UIListLayout.AbsoluteContentSize.Y)
end
function makeToolTip(p163, p164)
    if p163 then
        if _Frame10.Visible then
            _Frame10.Visible = false

            _RunService:UnbindFromRenderStep('ToolTip')
        end

        local u165 = true

        _RunService:BindToRenderStep('ToolTip', 1, function()
            local v166 = Vector2.new(u39.X + 20, u39.Y + 20)
            local v167 = v166 + _Frame10.AbsoluteSize

            if v166.X >= 0 then
                if v167.X > workspace.CurrentCamera.ViewportSize.X then
                    v166 = Vector2.new(workspace.CurrentCamera.ViewportSize.X - _Frame10.AbsoluteSize.X, v166.Y)
                end
            else
                v166 = Vector2.new(0, v166.Y)
            end
            if v166.Y >= 0 then
                if v167.Y > workspace.CurrentCamera.ViewportSize.Y - 35 then
                    v166 = Vector2.new(v166.X, workspace.CurrentCamera.ViewportSize.Y - _Frame10.AbsoluteSize.Y - 35)
                end
            else
                v166 = Vector2.new(v166.X, 0)
            end
            if v166.X <= u39.X and v166.Y <= u39.Y then
                v166 = Vector2.new(u39.X - _Frame10.AbsoluteSize.X - 2, u39.Y - _Frame10.AbsoluteSize.Y - 2)
            end
            if u165 then
                _Frame10.Position = UDim2.fromOffset(v166.X, v166.Y)
                u165 = false
            else
                _Frame10:TweenPosition(UDim2.fromOffset(v166.X, v166.Y), 'Out', 'Linear', 0.1)
            end
        end)

        _TextLabel3.Text = p164
        _Frame10.Visible = true
    elseif _Frame10.Visible then
        _Frame10.Visible = false

        _RunService:UnbindFromRenderStep('ToolTip')
    end
end
function newButton(p168, p169, p170)
    local u171 = _Frame7:Clone()

    u171.Text.Text = p168

    u171.Button.MouseEnter:Connect(function()
        makeToolTip(true, p169())
    end)
    u171.Button.MouseLeave:Connect(function()
        makeToolTip(false)
    end)
    u171.AncestryChanged:Connect(function()
        makeToolTip(false)
    end)
    u171.Button.MouseButton1Click:Connect(function(...)
        p170(u171, ...)
    end)

    u171.Parent = _ScrollingFrame2

    updateFunctionCanvas()
end
function newRemote(p172, p173, p174, p175, p176, p177, p178, p179)
    local u180 = _Frame3:Clone()

    u180.Text.Text = string.sub(p173, 1, 50)
    u180.ColorBar.BackgroundColor3 = p172 == 'event' and Color3.new(255, 242, 0) or Color3.fromRGB(99, 86, 245)

    local _IntValue = Instance.new('IntValue')

    _IntValue.Name = 'ID'
    _IntValue.Value = #u46 + 1
    _IntValue.Parent = u180

    local u182 = {
        Name = p173,
        Function = p176,
        Remote = setmetatable({remote = p175}, {
            __mode = 'v',
        }),
        Log = u180,
        Blocked = p177,
        Source = p178,
        GenScript = '-- Generating, please wait... (click to reload)\n-- (If this message persists, the remote args are likely extremely long)',
        ReturnValue = p179,
    }

    u46[#u46 + 1] = u182

    schedule(function()
        u182.GenScript = genScript(p175, p174)

        if p177 then
            u46[#u46].GenScript = '-- THIS REMOTE WAS PREVENTED FROM FIRING THE SERVER BY SIMPLESPY\n\n' .. u46[#u46].GenScript
        end
    end)

    local v183 = u180.Button.MouseButton1Click:Connect(function()
        eventSelect(u180)
    end)

    if u40 < 1 then
        u40 = 999999999
    end

    u180.LayoutOrder = u40
    u40 = u40 - 1
    u180.Parent = _ScrollingFrame

    table.insert(u54, 1, {v183, u180})
    clean()
    updateRemoteCanvas()
end
function genScript(p184, p185)
    u53 = {}

    local u186 = ''

    if #p185 <= 0 then
        if p184:IsA('RemoteEvent') then
            u186 = u186 .. v2s(p184) .. ':FireServer()'
        elseif p184:IsA('RemoteFunction') then
            u186 = u186 .. v2s(p184) .. ':InvokeServer()'
        end
    else
        local u187

        if not pcall(function()
            local v188 = {args = p185}

            u186 = v2v(v188) .. '\n'
        end) then
            u187 = u186 .. '-- TableToString failure! Reverting to legacy functionality (results may vary)\nlocal args = {'

            if pcall(function()
                local v189, v190, v191 = pairs(p185)

                while true do
                    local v192

                    v191, v192 = v189(v190, v191)

                    if v191 == nil then
                        break
                    end
                    if type(v191) == 'Instance' or type(v191) == 'userdata' then
                        if type(v191) ~= 'string' then
                            if type(v191) ~= 'userdata' or typeof(v191) == 'Instance' then
                                if type(v191) == 'userdata' then
                                    u187 = u187 .. '\n    [game.' .. v191:GetFullName() .. ')] = '
                                end
                            else
                                u187 = u187 .. '\n    [' .. string.format('nil --[[%s]]', typeof(v192)) .. ')] = '
                            end
                        else
                            u187 = u187 .. '\n    ["' .. v191 .. '"] = '
                        end
                    else
                        u187 = u187 .. '\n    [object] = '
                    end
                    if type(v192) == 'Instance' or type(v192) == 'userdata' then
                        if type(v192) ~= 'string' then
                            if type(v192) ~= 'userdata' or typeof(v192) == 'Instance' then
                                if type(v192) == 'userdata' then
                                    u187 = u187 .. 'game.' .. v192:GetFullName()
                                end
                            else
                                u187 = u187 .. string.format('nil --[[%s]]', typeof(v192))
                            end
                        else
                            u187 = u187 .. '"' .. v192 .. '"'
                        end
                    else
                        u187 = u187 .. 'object'
                    end
                end

                u187 = u187 .. '\n}\n\n'
            end) then
                u186 = u187
            else
                u187 = u187 .. '}\n-- Legacy tableToString failure! Unable to decompile.'
                u186 = u187
            end
        end
        if not (p184:IsDescendantOf(game) or u69) then
            u187 = 'function getNil(name,class) for _,v in pairs(getnilinstances())do if v.ClassName==class and v.Name==name then return v;end end end\n\n' .. u186
            u186 = u187
        end
        if p184:IsA('RemoteEvent') then
            u187 = u186 .. v2s(p184) .. ':FireServer(unpack(args))'
            u186 = u187
        elseif p184:IsA('RemoteFunction') then
            u187 = u186 .. v2s(p184) .. ':InvokeServer(unpack(args))'
            u186 = u187
        end
    end

    u53 = {}

    return u186
end
function v2s(p193, p194, p195, p196, p197, p198, p199, p200, p201, p202)
    if p202 then
        p202[1] = p202[1] + 1
    else
        p202 = {0}
    end
    if typeof(p193) ~= 'number' then
        if typeof(p193) ~= 'boolean' then
            if typeof(p193) ~= 'string' then
                if typeof(p193) ~= 'function' then
                    if typeof(p193) ~= 'table' then
                        if typeof(p193) ~= 'Instance' then
                            if typeof(p193) ~= 'userdata' then
                                if type(p193) ~= 'userdata' then
                                    if type(p193) ~= 'vector' then
                                        return 'nil --[[' .. typeof(p193) .. ']]'
                                    else
                                        return string.format('Vector3.new(%s, %s, %s)', v2s(p193.X), v2s(p193.Y), v2s(p193.Z))
                                    end
                                else
                                    return u2s(p193)
                                end
                            else
                                return 'newproxy(true)'
                            end
                        else
                            return i2p(p193)
                        end
                    else
                        return t2s(p193, p194, p195, p196, p197, p198, p199, p200, p201, p202)
                    end
                else
                    return f2s(p193)
                end
            else
                return formatstr(p193, p194)
            end
        else
            return tostring(p193)
        end
    else
        return p193 == math.huge and 'math.huge' or (tostring(p193):match('nan') and '0/0 --[[NaN]]' or tostring(p193))
    end
end
function v2v(p203)
    u63 = ''
    u64 = ''
    u69 = false

    local v204, v205, v206 = pairs(p203)
    local v207 = ''
    local v208 = 1

    while true do
        local v209

        v206, v209 = v204(v205, v206)

        if v206 == nil then
            break
        end
        if type(v206) ~= 'string' or not v206:match('^[%a_]+[%w_]*$') then
            if tostring(v206):match('^[%a_]+[%w_]*$') then
                v207 = v207 .. 'local ' .. tostring(v206):lower() .. '_' .. tostring(v208) .. ' = ' .. v2s(v209, nil, nil, tostring(v206):lower() .. '_' .. tostring(v208), true) .. '\n'
            else
                v207 = v207 .. 'local ' .. type(v209) .. '_' .. tostring(v208) .. ' = ' .. v2s(v209, nil, nil, type(v209) .. '_' .. tostring(v208), true) .. '\n'
            end
        else
            v207 = v207 .. 'local ' .. v206 .. ' = ' .. v2s(v209, nil, nil, v206, true) .. '\n'
        end

        v208 = v208 + 1
    end

    if u69 then
        u63 = 'function getNil(name,class) for _,v in pairs(getnilinstances())do if v.ClassName==class and v.Name==name then return v;end end end\n' .. u63
    end
    if #u63 > 0 then
        v207 = u63 .. '\n' .. v207
    end
    if #u64 > 0 then
        v207 = v207 .. u64
    end

    return v207
end
function t2s(p210, p211, p212, p213, p214, _, _, p215, p216, p217)
    local v218 = table.find(getgenv(), p210)

    if type(v218) == 'string' then
        return v218
    end

    local v219 = p217 or {0}
    local v220 = p215 or ''

    if not p211 then
        p216 = {}
        p211 = 0
    end

    local v221, v222, v223 = pairs(p216)
    local v224 = p212 or p210

    while true do
        local v225

        v223, v225 = v221(v222, v223)

        if v223 == nil then
            break
        end
        if p213 and rawequal(v225, p210) then
            u64 = u64 .. '\n' .. tostring(p213) .. tostring(v220) .. ' = ' .. tostring(p213) .. tostring(({
                v2p(v225, v224),
            })[2])

            return '{} --[[DUPLICATE]]'
        end
    end

    table.insert(p216, p210)

    local v226 = p211 + u59
    local v227, v228, v229 = pairs(p210)
    local v230 = 0
    local v231 = '{'

    while true do
        local v232

        v229, v232 = v227(v228, v229)

        if v229 == nil then
            break
        end

        local u233 = false

        local function v234()
            u233 = true
        end

        v230 = v230 + 1

        if (_G.SimpleSpyMaxTableSize or 1000) < v230 then
            v231 = v231 .. '\n' .. string.rep(' ', v226) .. "-- MAXIMUM TABLE SIZE REACHED, CHANGE '_G.SimpleSpyMaxTableSize' TO ADJUST MAXIMUM SIZE "

            v234()
        end
        if rawequal(v229, p210) then
            u64 = u64 .. '\n' .. tostring(p213) .. tostring(v220) .. '[' .. tostring(p213) .. tostring(v220) .. ']' .. ' = ' .. (rawequal(v232, v229) and tostring(p213) .. tostring(v220) or v2s(v232, v226, v224, p213, p214, v229, p210, v220 .. '[' .. tostring(p213) .. tostring(v220) .. ']', p216))
            v230 = v230 - 1
        else
            local v235 = ''
            local v236

            if type(v229) ~= 'string' or not v229:match('^[%a_]+[%w_]*$') then
                v236 = '[' .. k2s(v229, v226, v224, p213, p214, v229, p210, v220 .. v235, p216, v219) .. ']'
            else
                v236 = '.' .. v229
            end
            if v230 % 100 == 0 then
                scheduleWait()
            end

            v231 = v231 .. '\n' .. string.rep(' ', v226) .. '[' .. k2s(v229, v226, v224, p213, p214, v229, p210, v220 .. v236, p216, v219) .. '] = ' .. v2s(v232, v226, v224, p213, p214, v229, p210, v220 .. v236, p216, v219) .. ','
        end
        if u233 then
            break
        end
    end

    if #v231 > 1 then
        v231 = v231:sub(1, #v231 - 1)
    end
    if v230 > 0 then
        v231 = v231 .. '\n' .. string.rep(' ', v226 - u59)
    end

    return v231 .. '}'
end
function k2s(p237, ...)
    if u79 then
        if typeof(p237) == 'userdata' and getrawmetatable(p237) then
            return string.format('"<void> (%s)" --[[Potentially hidden data (tostring in SimpleSpy:HookRemote/GetRemoteFiredSignal at your own risk)]]', safetostring(p237))
        end
        if typeof(p237) == 'userdata' then
            return string.format('"<void> (%s)"', safetostring(p237))
        end
        if type(p237) == 'userdata' and typeof(p237) ~= 'Instance' then
            return string.format('"<%s> (%s)"', typeof(p237), tostring(p237))
        end
        if type(p237) == 'function' then
            return string.format('"<Function> (%s)"', tostring(p237))
        end
    end

    return v2s(p237, ...)
end
function f2s(p238)
    local v239, v240, v241 = pairs(getgenv())

    while true do
        local v242

        v241, v242 = v239(v240, v241)

        if v241 == nil then
            break
        end

        local v243 = nil
        local v244 = nil

        if rawequal(v242, p238) then
            v243 = true
            v244 = ''
        elseif type(v242) == 'table' then
            v243, v244 = v2p(p238, v242)
        end
        if v243 and type(v241) ~= 'function' then
            if type(v241) ~= 'string' or not v241:match('^[%a_]+[%w_]*$') then
                return 'getgenv()[' .. v2s(v241) .. ']' .. v244
            else
                return v241 .. v244
            end
        end
    end

    if u73 and debug.getinfo(p238).name:match('^[%a_]+[%w_]*$') then
        return 'function()end --[[' .. debug.getinfo(p238).name .. ']]'
    else
        return 'function()end --[[' .. tostring(p238) .. ']]'
    end
end
function i2p(p245)
    local v246 = getplayer(p245)
    local v247 = ''

    if p245 == nil then
        return 'nil'
    elseif v246 then
        while not p245 or p245 ~= v246.Character do
            if p245.Name:match('[%a_]+[%w+]*') == p245.Name then
                v247 = '.' .. p245.Name .. v247
            else
                v247 = ':FindFirstChild(' .. formatstr(p245.Name) .. ')' .. v247
            end

            p245 = p245.Parent
        end

        if v246 ~= _Players.LocalPlayer then
            return i2p(v246) .. '.Character' .. v247
        else
            return 'game:GetService("Players").LocalPlayer.Character' .. v247
        end
    elseif p245 == game then
        return 'game'
    else
        while not p245 or p245.Parent ~= game do
            if p245.Parent == nil then
                u69 = true

                return 'getNil(' .. formatstr(p245.Name) .. ', "' .. p245.ClassName .. '")' .. v247
            end
            if p245 ~= _Players.LocalPlayer then
                if p245.Name:match('[%a_]+[%w_]*') == p245.Name then
                    v247 = '.' .. p245.Name .. v247
                else
                    v247 = ':FindFirstChild(' .. formatstr(p245.Name) .. ')' .. v247
                end
            else
                v247 = '.LocalPlayer' .. v247
            end

            p245 = p245.Parent
        end

        local v248 = game:FindService(p245.ClassName)

        if v248 then
            if p245.ClassName ~= 'Workspace' then
                return 'game:GetService("' .. v248.ClassName .. '")' .. v247
            else
                return 'workspace' .. v247
            end
        elseif p245.Name:match('[%a_]+[%w_]*') then
            return 'game.' .. p245.Name .. v247
        else
            return 'game:FindFirstChild(' .. formatstr(p245.Name) .. ')' .. v247
        end
    end
end
function u2s(p249)
    if typeof(p249) ~= 'TweenInfo' then
        if typeof(p249) ~= 'Ray' then
            if typeof(p249) ~= 'NumberSequence' then
                if typeof(p249) ~= 'DockWidgetPluginGuiInfo' then
                    if typeof(p249) ~= 'ColorSequence' then
                        if typeof(p249) ~= 'BrickColor' then
                            if typeof(p249) ~= 'NumberRange' then
                                if typeof(p249) ~= 'Region3' then
                                    if typeof(p249) ~= 'Faces' then
                                        if typeof(p249) ~= 'EnumItem' then
                                            if typeof(p249) ~= 'Enums' then
                                                if typeof(p249) ~= 'Enum' then
                                                    if typeof(p249) ~= 'RBXScriptSignal' then
                                                        if typeof(p249) ~= 'Vector3' then
                                                            if typeof(p249) ~= 'CFrame' then
                                                                if typeof(p249) ~= 'DockWidgetPluginGuiInfo' then
                                                                    if typeof(p249) ~= 'PathWaypoint' then
                                                                        if typeof(p249) ~= 'UDim' then
                                                                            if typeof(p249) ~= 'UDim2' then
                                                                                if typeof(p249) ~= 'Rect' then
                                                                                    return string.format('nil --[[%s]]', typeof(p249))
                                                                                else
                                                                                    return string.format('Rect.new(%s, %s)', v2s(p249.Min), v2s(p249.Max))
                                                                                end
                                                                            else
                                                                                return string.format('UDim2.new(%s, %s, %s, %s)', v2s(p249.X.Scale), v2s(p249.X.Offset), v2s(p249.Y.Scale), v2s(p249.Y.Offset))
                                                                            end
                                                                        else
                                                                            return string.format('UDim.new(%s, %s)', v2s(p249.Scale), v2s(p249.Offset))
                                                                        end
                                                                    else
                                                                        return string.format('PathWaypoint.new(%s, %s)', v2s(p249.Position), v2s(p249.Action))
                                                                    end
                                                                else
                                                                    return string.format('DockWidgetPluginGuiInfo(%s, %s, %s, %s, %s, %s, %s)', 'Enum.InitialDockState.Right', v2s(p249.InitialEnabled), v2s(p249.InitialEnabledShouldOverrideRestore), v2s(p249.FloatingXSize), v2s(p249.FloatingYSize), v2s(p249.MinWidth), v2s(p249.MinHeight))
                                                                end
                                                            else
                                                                local v250, v251, v252 = p249:ToEulerAnglesXYZ()

                                                                return string.format('CFrame.new(%s, %s, %s) * CFrame.Angles(%s, %s, %s)', v2s(p249.X), v2s(p249.Y), v2s(p249.Z), v2s(v250), v2s(v251), v2s(v252))
                                                            end
                                                        else
                                                            return string.format('Vector3.new(%s, %s, %s)', v2s(p249.X), v2s(p249.Y), v2s(p249.Z))
                                                        end
                                                    else
                                                        return 'nil --[[RBXScriptSignal]]'
                                                    end
                                                else
                                                    return 'Enum.' .. tostring(p249)
                                                end
                                            else
                                                return 'Enum'
                                            end
                                        else
                                            return tostring(p249)
                                        end
                                    else
                                        local v253 = {}

                                        if p249.Top then
                                            table.insert(v253, 'Enum.NormalId.Top')
                                        end
                                        if p249.Bottom then
                                            table.insert(v253, 'Enum.NormalId.Bottom')
                                        end
                                        if p249.Left then
                                            table.insert(v253, 'Enum.NormalId.Left')
                                        end
                                        if p249.Right then
                                            table.insert(v253, 'Enum.NormalId.Right')
                                        end
                                        if p249.Back then
                                            table.insert(v253, 'Enum.NormalId.Back')
                                        end
                                        if p249.Front then
                                            table.insert(v253, 'Enum.NormalId.Front')
                                        end

                                        return 'Faces.new(' .. table.concat(v253, ', ') .. ')'
                                    end
                                else
                                    local _Position = p249.CFrame.Position
                                    local _Size = p249.CFrame.Size
                                    local v256 = _Position - _Size / 2
                                    local v257 = _Position + _Size / 2

                                    return 'Region3.new(' .. u2s(v256) .. ', ' .. u2s(v257) .. ')'
                                end
                            else
                                return 'NumberRange.new(' .. tostring(p249.Min) .. ', ' .. tostring(p249.Max) .. ')'
                            end
                        else
                            return 'BrickColor.new(' .. tostring(p249.Number) .. ')'
                        end
                    else
                        local v258, v259, v260 = pairs(p249.KeyPoints)
                        local v261 = 'ColorSequence.new('

                        while true do
                            local v262

                            v260, v262 = v258(v259, v260)

                            if v260 == nil then
                                break
                            end

                            v261 = v261 .. 'Color3.new(' .. tostring(v262) .. ')'

                            if v260 < #p249.Keypoints then
                                v261 = v261 .. ', '
                            end
                        end

                        return v261 .. ')'
                    end
                else
                    return 'DockWidgetPluginGuiInfo.new(Enum.InitialDockState' .. tostring(p249) .. ')'
                end
            else
                local v263, v264, v265 = pairs(p249.KeyPoints)
                local v266 = 'NumberSequence.new('

                while true do
                    local v267

                    v265, v267 = v263(v264, v265)

                    if v265 == nil then
                        break
                    end

                    v266 = v266 .. tostring(v267)

                    if v265 < #p249.Keypoints then
                        v266 = v266 .. ', '
                    end
                end

                return v266 .. ')'
            end
        else
            return 'Ray.new(' .. u2s(p249.Origin) .. ', ' .. u2s(p249.Direction) .. ')'
        end
    else
        return 'TweenInfo.new(' .. tostring(p249.Time) .. ', Enum.EasingStyle.' .. tostring(p249.EasingStyle) .. ', Enum.EasingDirection.' .. tostring(p249.EasingDirection) .. ', ' .. tostring(p249.RepeatCount) .. ', ' .. tostring(p249.Reverses) .. ', ' .. tostring(p249.DelayTime) .. ')'
    end
end
function getplayer(p268)
    local v269 = _Players
    local v270, v271, v272 = pairs(v269:GetPlayers())

    while true do
        local v273

        v272, v273 = v270(v271, v272)

        if v272 == nil then
            break
        end
        if v273.Character and (p268:IsDescendantOf(v273.Character) or p268 == v273.Character) then
            return v273
        end
    end
end
function v2p(p274, p275, p276, p277)
    local v278 = p276 or ''
    local v279 = p277 or {}

    if rawequal(p274, p275) then
        return true, ''
    end

    local v280, v281, v282 = pairs(p275)

    while true do
        local v283

        v282, v283 = v280(v281, v282)

        if v282 == nil then
            break
        end
        if rawequal(v283, p274) then
            if type(v282) ~= 'string' or not v282:match('^[%a_]+[%w_]*$') then
                return true, v278 .. '[' .. v2s(v282) .. ']'
            else
                return true, v278 .. '.' .. v282
            end
        end
        if type(v283) == 'table' then
            local v284, v285, v286 = pairs(v279)
            local v287 = v282
            local v288 = false

            while true do
                local v289

                v286, v289 = v284(v285, v286)

                if v286 == nil then
                    break
                end
                if rawequal(v289, v283) then
                    v288 = true
                end
            end

            if not v288 then
                table.insert(v279, p275)

                local v290, v291 = v2p(p274, v283, v278, v279)

                u68 = v291

                if v290 then
                    if type(v287) ~= 'string' or not v287:match('^[%a_]+[%w_]*$') then
                        return true, '[' .. v2s(v287) .. ']' .. u68
                    else
                        return true, '.' .. v287 .. u68
                    end
                end
            end
        end
    end

    return false, ''
end
function formatstr(p292, p293)
    local v294, v295 = handlespecials(p292, p293 or 0)

    return '"' .. v294 .. '"' .. (v295 and " --[[ MAXIMUM STRING SIZE REACHED, CHANGE '_G.SimpleSpyMaxStringSize' TO ADJUST MAXIMUM SIZE ]]" or '')
end
function handlespecials(p296, p297)
    local v298 = 1
    local v299 = string.sub(p296, v298, v298)
    local v300 = {}
    local v301 = nil

    while v299 ~= '' do
        if v299 == '"' then
            v300[v298] = '\\"'
        elseif v299 == '\\' then
            v300[v298] = '\\\\'
        elseif v299 == '\n' then
            v300[v298] = '\\n'
        elseif v299 == '\t' then
            v300[v298] = '\\t'
        elseif string.byte(v299) > 126 or string.byte(v299) < 32 then
            v300[v298] = string.format('\\%d', string.byte(v299))
        else
            v300[v298] = v299
        end

        v298 = v298 + 1
        v299 = string.sub(p296, v298, v298)

        if v298 % 200 == 0 then
            v301 = v301 or string.rep(' ', p297 + u59)

            table.move({
                '"\n',
                v301,
                '... "',
            }, 1, 3, v298, v300)

            v298 = v298 + 3
        end
    end

    return table.concat(v300)
end
function safetostring(p302)
    if typeof(p302) == 'userdata' or type(p302) == 'table' then
        local v303 = getrawmetatable(p302)
        local v304

        if v303 then
            v304 = rawget(v303, '__tostring')
        else
            v304 = v303
        end
        if v303 and v304 then
            rawset(v303, '__tostring', nil)

            local v305 = tostring(p302)

            rawset(v303, '__tostring', v304)

            return v305
        end
    end

    return tostring(p302)
end
function getScriptFromSrc(p306)
    local v307 = nil
    local v308 = nil
    local v309 = false
    local v310, v311

    if p306:sub(1, 1) ~= '=' then
        local v312 = p306:sub(2, v307 and v307 - 1 or -1)
        local v313, v314, v315 = pairs(getnilinstances())

        while true do
            v315, v310 = v313(v314, v315)

            if v315 == nil then
                v310 = v308

                break
            end
            if v310.Name == v312 then
                break
            end
        end

        v311 = #v312 + 1
    else
        v310 = game
        v311 = 2
    end
    if v310 then
        local v316 = p306:sub(v311, -1):find('%.')
        local v317 = 0

        while true do
            if true then
                v317 = v317 + 1

                if v316 then
                    v310 = v310:FindFirstChild((p306:sub(v311, v316)))

                    if v310 then
                        v311 = v316 + 2

                        local v318 = p306:sub(v316 + 2, -1):find('%.')

                        if v318 then
                            v316 = v318 + v316 or v318
                        else
                            v316 = v318
                        end
                    else
                        local v319 = p306:sub(v316 + 2, -1):find('%.')

                        if v319 then
                            v316 = v319 + v316

                            if not v316 then
                                v316 = v319
                            end
                        else
                            v316 = v319
                        end
                    end
                else
                    v310 = v310:FindFirstChild((p306:sub(v311, -1))) or v310
                    v309 = true
                end
            end
            if v309 or 50 <= v317 then
            end
        end
    else
        return v310
    end
end
function schedule(p320, ...)
    table.insert(u60, {p320, ...})
end
function scheduleWait()
    local u321 = coroutine.running()

    schedule(function()
        coroutine.resume(u321)
    end)
    coroutine.yield()
end
function taskscheduler()
    if u50 then
        if #u60 > 1000 then
            table.remove(u60, #u60)
        end
        if #u60 > 0 then
            local v322 = u60[1]

            table.remove(u60, 1)

            if type(v322) == 'table' and type(v322[1]) == 'function' then
                pcall(unpack(v322))
            end
        end
    else
        u60 = {}
    end
end
function remoteHandler(_, p323, p324, p325, p326, p327, p328)
    local v329, v330 = pcall(function()
        return p324:IsA('RemoteEvent') or p324:IsA('RemoteFunction')
    end)

    if v329 and v330 then
        local _func = p326.func

        if not p327 then
            local v332

            v332, p327 = pcall(getScriptFromSrc, p326.source)
            _ = v332
        end

        coroutine.wrap(function()
            if u74[p324] then
                u74[p324]:Fire(p325)
            end
        end)()

        if u70 then
            if u72[p324] then
                return
            end
            if not u71[p324] then
                u71[p324] = {
                    badOccurances = 0,
                    lastCall = tick(),
                }
            end
            if tick() - u71[p324].lastCall < 1 then
                u71[p324].badOccurances = u71[p324].badOccurances + 1

                return
            end

            u71[p324].badOccurances = 0

            if u71[p324].badOccurances > 3 then
                u72[p324] = true

                return
            end

            u71[p324].lastCall = tick()
        end

        local u333 = nil
        local u334 = nil

        if _func and islclosure(_func) then
            local u335 = {info = p326}

            pcall(function()
                u335.constants = debug.getconstants(_func)
            end)
            pcall(function()
                local v336 = {functionInfo = u335}

                u333 = v2v(v336)
            end)
            pcall(function()
                if type(p327) == 'userdata' then
                    u334 = p327
                end
            end)
        end
        if p323:lower() ~= 'fireserver' then
            if p323:lower() == 'invokeserver' then
                newRemote('function', p324.Name, p325, p324, u333, u49[p324] or u49[p324.Name], u334, p328)
            end
        else
            newRemote('event', p324.Name, p325, p324, u333, u49[p324] or u49[p324.Name], u334)
        end
    end
end
function hookRemote(p337, p338, ...)
    if typeof(p338) == 'Instance' then
        local v339 = {...}
        local v340, u341 = pcall(function()
            return p338.Name
        end)

        if v340 and not (u48[p338] or u48[u341]) then
            local u342 = {}
            local u343

            if u73 then
                u342 = debug.getinfo(4) or u342
                u343 = u78 and getcallingscript()

                if not u343 then
                    u343 = nil
                end
            else
                u343 = nil
            end
            if u80 and p337 == 'RemoteFunction' then
                local u344 = coroutine.running()
                local u345 = {...}

                task.defer(function()
                    local v346

                    if u75[p338] then
                        u345 = {
                            u75[p338](unpack(u345)),
                        }
                        v346 = _InvokeServer(p338, unpack(u345))
                    else
                        v346 = _InvokeServer(p338, unpack(u345))
                    end

                    schedule(remoteHandler, true, p337 == 'RemoteEvent' and 'fireserver' or 'invokeserver', p338, u345, u342, u343, v346)

                    if u49[p338] or u49[u341] then
                        coroutine.resume(u344)
                    else
                        coroutine.resume(u344, unpack(v346))
                    end
                end)
            else
                schedule(remoteHandler, true, p337 == 'RemoteEvent' and 'fireserver' or 'invokeserver', p338, v339, u342, u343)

                if u49[p338] or u49[u341] then
                    return
                end
            end
        end
    end
    if u80 and p337 == 'RemoteFunction' then
        return coroutine.yield()
    elseif p337 == 'RemoteEvent' then
        if u75[p338] then
            return _FireServer(p338, u75[p338](...))
        else
            return _FireServer(p338, ...)
        end
    elseif u75[p338] then
        return _InvokeServer(p338, u75[p338](...))
    else
        return _InvokeServer(p338, ...)
    end
end

local u357 = newcclosure(function(p347, ...)
    if typeof(p347) ~= 'Instance' then
        return u52(p347, ...)
    else
        local u348 = {...}
        local u349 = getnamecallmethod()
        local v350, v351 = pcall(function()
            return p347.Name
        end)

        if v350 and (u349 == 'FireServer' or (u349 == 'fireServer' or (u349 == 'InvokeServer' or u349 == 'invokeServer'))) and not (u48[p347] or u48[v351]) then
            local u352 = {}
            local u353

            if u73 then
                u352 = debug.getinfo(3) or u352
                u353 = u78 and getcallingscript()

                if not u353 then
                    u353 = nil
                end
            else
                u353 = nil
            end
            if u80 and (u349 == 'InvokeServer' or u349 == 'invokeServer') then
                local u354 = coroutine.running()
                local u355 = {...}

                task.defer(function()
                    setnamecallmethod(u349)

                    local u356

                    if u75[p347] then
                        u355 = {
                            u75[p347](unpack(u355)),
                        }
                        u356 = {
                            u52(p347, unpack(u355)),
                        }
                    else
                        u356 = {
                            u52(p347, unpack(u355)),
                        }
                    end

                    coroutine.resume(u354, unpack(u356))
                    coroutine.wrap(function()
                        schedule(remoteHandler, false, u349, p347, u355, u352, u353, u356)
                    end)()
                end)
            else
                coroutine.wrap(function()
                    schedule(remoteHandler, false, u349, p347, u348, u352, u353)
                end)()
            end
        end
        if u80 and (u349 == 'InvokeServer' or u349 == 'invokeServer') then
            return coroutine.yield()
        elseif v350 and (u349 == 'FireServer' or (u349 == 'fireServer' or (u349 == 'InvokeServer' or u349 == 'invokeServer'))) and (u49[p347] or u49[v351]) then
            return nil
        elseif u80 and (u349 == 'InvokeServer' and u349 == 'invokeServer') or (not v350 or u349 ~= 'FireServer' and (u349 ~= 'fireServer' and (u349 ~= 'InvokeServer' and u349 ~= 'invokeServer')) or not u75[p347]) then
            return u52(p347, ...)
        else
            return u52(p347, u75[p347](...))
        end
    end
end, u52)
local u358 = newcclosure(function(...)
    return hookRemote('RemoteEvent', ...)
end, _FireServer)
local u359 = newcclosure(function(...)
    return hookRemote('RemoteFunction', ...)
end, _InvokeServer)

function toggleSpy()
    if u50 then
        if hookmetamethod then
            if u52 then
                hookmetamethod(game, '__namecall', u52)
            end
        else
            u51 = u51 or getrawmetatable(game)

            setreadonly(u51, false)

            u51.__namecall = u52

            setreadonly(u51, true)
        end

        hookfunction(_RemoteEvent.FireServer, _FireServer)
        hookfunction(_RemoteFunction.InvokeServer, _InvokeServer)
    else
        if hookmetamethod then
            local u360 = hookmetamethod(game, '__namecall', u357)

            u52 = u52 or function(...)
                return u360(...)
            end
            _G.OriginalNamecall = u52
        else
            u51 = u51 or getrawmetatable(game)
            u52 = u52 or function(...)
                return u51.__namecall(...)
            end

            setreadonly(u51, false)

            if not u52 then
                warn('SimpleSpy: namecall method not found!')
                onToggleButtonClick()

                return
            end

            u51.__namecall = u357

            setreadonly(u51, true)
        end

        _FireServer = hookfunction(_RemoteEvent.FireServer, u358)
        _InvokeServer = hookfunction(_RemoteFunction.InvokeServer, u359)
    end
end
function toggleSpyMethod()
    toggleSpy()

    u50 = not u50
end
function shutdown()
    if u61 then
        u61:Disconnect()
    end

    local v361, v362, v363 = pairs(u77)

    while true do
        local u364

        v363, u364 = v361(v362, v363)

        if v363 == nil then
            break
        end

        coroutine.wrap(function()
            u364:Disconnect()
        end)()
    end

    _ScreenGui:Destroy()
    hookfunction(_RemoteEvent.FireServer, _FireServer)
    hookfunction(_RemoteFunction.InvokeServer, _InvokeServer)

    if hookmetamethod then
        if u52 then
            hookmetamethod(game, '__namecall', u52)
        end
    else
        u51 = u51 or getrawmetatable(game)

        setreadonly(u51, false)

        u51.__namecall = u52

        setreadonly(u51, true)
    end

    _G.SimpleSpyExecuted = false
end

if _G.SimpleSpyExecuted then
    _ScreenGui:Destroy()

    return
else
    local v372, v373 = pcall(function()
        if not _RunService:IsClient() then
            error('SimpleSpy cannot run on the server!')
        end
        if not hookfunction or (not getrawmetatable or getrawmetatable and not getrawmetatable(game).__namecall) or not setreadonly then
            local v365 = {}

            if not hookfunction then
                table.insert(v365, 'hookfunction')
            end
            if not getrawmetatable then
                table.insert(v365, 'getrawmetatable')
            end
            if getrawmetatable and not getrawmetatable(game).__namecall then
                table.insert(v365, 'getrawmetatable(game).__namecall')
            end
            if not setreadonly then
                table.insert(v365, 'setreadonly')
            end

            shutdown()
            error('This environment does not support method hooks!\n(Your exploit is not capable of running SimpleSpy)\nMissing: ' .. table.concat(v365, ', '))
        end

        _G.SimpleSpyShutdown = shutdown

        _ContentProvider:PreloadAsync({
            'rbxassetid://6065821980',
            'rbxassetid://6065774948',
            'rbxassetid://6065821086',
            'rbxassetid://6065821596',
            _ImageLabel,
            _ImageLabel2,
            _ImageLabel3,
        })
        onToggleButtonClick()

        _Frame3.Parent = nil
        _Frame7.Parent = nil
        u67 = u3.new(_Frame6)

        u67:setRaw('')

        getgenv().SimpleSpy = u62
        getgenv().getNil = function(p366, p367)
            local v368, v369, v370 = pairs(getnilinstances())

            while true do
                local v371

                v370, v371 = v368(v369, v370)

                if v370 == nil then
                    break
                end
                if v371.ClassName == p367 and v371.Name == p366 then
                    return v371
                end
            end
        end

        _TextLabel3:GetPropertyChangedSignal('Text'):Connect(scaleToolTip)
        _TextButton6.MouseButton1Click:Connect(toggleMinimize)
        _TextButton5.MouseButton1Click:Connect(toggleSideTray)
        _TextButton3.MouseButton1Click:Connect(onToggleButtonClick)
        _TextButton4.MouseEnter:Connect(onXButtonHover)
        _TextButton4.MouseLeave:Connect(onXButtonUnhover)
        _TextButton3.MouseEnter:Connect(onToggleButtonHover)
        _TextButton3.MouseLeave:Connect(onToggleButtonUnhover)
        _TextButton4.MouseButton1Click:Connect(shutdown)
        table.insert(u77, _UserInputService.InputBegan:Connect(backgroundUserInput))
        connectResize()

        _ScreenGui.Enabled = true

        coroutine.wrap(function()
            wait(1)
            onToggleButtonUnhover()
        end)()

        u61 = _RunService.Heartbeat:Connect(taskscheduler)

        if syn and syn.protect_gui then
            pcall(syn.protect_gui, _ScreenGui)
        end

        bringBackOnResize()

        _ScreenGui.Parent = _CoreGui
        _G.SimpleSpyExecuted = true

        if not _Players.LocalPlayer then
            _Players:GetPropertyChangedSignal('LocalPlayer'):Wait()
        end

        u39 = _Players.LocalPlayer:GetMouse()
        u76 = u39.Icon

        table.insert(u77, u39.Move:Connect(mouseMoved))
    end)

    if v372 then
        newButton('Copy Code', function()
            return 'Click to copy code'
        end, function()
            local v374 = u67

            setclipboard(v374:getString())

            _TextLabel3.Text = 'Copied successfully!'
        end)
        newButton('Copy Remote', function()
            return 'Click to copy the path of the remote'
        end, function()
            if u47 then
                setclipboard(v2s(u47.Remote.remote))

                _TextLabel3.Text = 'Copied!'
            end
        end)
        newButton('Run Code', function()
            return 'Click to execute code'
        end, function()
            _TextLabel3.Text = 'Executing...'

            if pcall(function()
                local v375 = u67

                return loadstring(v375:getString())()
            end) then
                _TextLabel3.Text = 'Executed successfully!'
            else
                _TextLabel3.Text = 'Execution error!'
            end
        end)
        newButton('Get Script', function()
            return 'Click to copy calling script to clipboard\nWARNING: Not super reliable, nil == could not find'
        end, function()
            if u47 then
                local v376 = u62

                setclipboard(v376:ValueToString(u47.Source))

                _TextLabel3.Text = 'Done!'
            end
        end)
        newButton('Function Info', function()
            return 'Click to view calling function information'
        end, function()
            if u47 then
                if u47.Function then
                    u67:setRaw('-- Calling function info\n-- Generated by the SimpleSpy serializer\n\n' .. tostring(u47.Function))
                end

                _TextLabel3.Text = 'Done! Function info generated by the SimpleSpy Serializer.'
            end
        end)
        newButton('Clr Logs', function()
            return 'Click to clear logs'
        end, function()
            _TextLabel3.Text = 'Clearing...'
            u46 = {}

            local v377 = _ScrollingFrame
            local v378, v379, v380 = pairs(v377:GetChildren())

            while true do
                local v381

                v380, v381 = v378(v379, v380)

                if v380 == nil then
                    break
                end
                if not v381:IsA('UIListLayout') then
                    v381:Destroy()
                end
            end

            u67:setRaw('')

            u47 = nil
            _TextLabel3.Text = 'Logs cleared!'
        end)
        newButton('Exclude (i)', function()
            return 'Click to exclude this Remote.\nExcluding a remote makes SimpleSpy ignore it, but it will continue to be usable.'
        end, function()
            if u47 then
                u48[u47.Remote.remote] = true
                _TextLabel3.Text = 'Excluded!'
            end
        end)
        newButton('Exclude (n)', function()
            return 'Click to exclude all remotes with this name.\nExcluding a remote makes SimpleSpy ignore it, but it will continue to be usable.'
        end, function()
            if u47 then
                u48[u47.Name] = true
                _TextLabel3.Text = 'Excluded!'
            end
        end)
        newButton('Clr Blacklist', function()
            return 'Click to clear the blacklist.\nExcluding a remote makes SimpleSpy ignore it, but it will continue to be usable.'
        end, function()
            u48 = {}
            _TextLabel3.Text = 'Blacklist cleared!'
        end)
        newButton('Block (i)', function()
            return "Click to stop this remote from firing.\nBlocking a remote won't remove it from SimpleSpy logs, but it will not continue to fire the server."
        end, function()
            if u47 then
                if u47.Remote.remote then
                    u49[u47.Remote.remote] = true
                    _TextLabel3.Text = 'Excluded!'
                else
                    _TextLabel3.Text = 'Error! Instance may no longer exist, try using Block (n).'
                end
            end
        end)
        newButton('Block (n)', function()
            return "Click to stop remotes with this name from firing.\nBlocking a remote won't remove it from SimpleSpy logs, but it will not continue to fire the server."
        end, function()
            if u47 then
                u49[u47.Name] = true
                _TextLabel3.Text = 'Excluded!'
            end
        end)
        newButton('Clr Blocklist', function()
            return "Click to stop blocking remotes.\nBlocking a remote won't remove it from SimpleSpy logs, but it will not continue to fire the server."
        end, function()
            u49 = {}
            _TextLabel3.Text = 'Blocklist cleared!'
        end)
        newButton('Decompile', function()
            return 'Attempts to decompile source script\nWARNING: Not super reliable, nil == could not find'
        end, function()
            if u47 then
                if u47.Source then
                    u67:setRaw(decompile(u47.Source))

                    _TextLabel3.Text = 'Done!'
                else
                    _TextLabel3.Text = 'Source not found!'
                end
            end
        end)
        newButton('Disable Info', function()
            return string.format('[%s] Toggle function info (because it can cause lag in some games)', u73 and 'ENABLED' or 'DISABLED')
        end, function()
            u73 = not u73
            _TextLabel3.Text = string.format('[%s] Toggle function info (because it can cause lag in some games)', u73 and 'ENABLED' or 'DISABLED')
        end)
        newButton('Autoblock', function()
            return string.format('[%s] [BETA] Intelligently detects and excludes spammy remote calls from logs', u70 and 'ENABLED' or 'DISABLED')
        end, function()
            u70 = not u70
            _TextLabel3.Text = string.format('[%s] [BETA] Intelligently detects and excludes spammy remote calls from logs', u70 and 'ENABLED' or 'DISABLED')
            u71 = {}
            u72 = {}
        end)
        newButton('CallingScript', function()
            return string.format("[%s] [UNSAFE] Uses 'getcallingscript' to get calling script for Decompile and GetScript. Much more reliable, but opens up SimpleSpy to detection and/or instability.", u78 and 'ENABLED' or 'DISABLED')
        end, function()
            u78 = not u78
            _TextLabel3.Text = string.format("[%s] [UNSAFE] Uses 'getcallingscript' to get calling script for Decompile and GetScript. Much more reliable, but opens up SimpleSpy to detection and/or instability.", u78 and 'ENABLED' or 'DISABLED')
        end)
        newButton('KeyToString', function()
            return string.format("[%s] [BETA] Uses an experimental new function to replicate Roblox's behavior when a non-primitive type is used as a key in a table. Still in development and may not properly reflect tostringed (empty) userdata.", u79 and 'ENABLED' or 'DISABLED')
        end, function()
            u79 = not u79
            _TextLabel3.Text = string.format("[%s] [BETA] Uses an experimental new function to replicate Roblox's behavior when a non-primitive type is used as a key in a table. Still in development and may not properly reflect tostringed (empty) userdata.", u79 and 'ENABLED' or 'DISABLED')
        end)
        newButton('ToggleReturnValues', function()
            return string.format("[%s] [EXPERIMENTAL] Enables recording of return values for 'GetReturnValue'\n\nUse this method at your own risk, as it could be detectable.", u80 and 'ENABLED' or 'DISABLED')
        end, function()
            u80 = not u80
            _TextLabel3.Text = string.format("[%s] [EXPERIMENTAL] Enables recording of return values for 'GetReturnValue'\n\nUse this method at your own risk, as it could be detectable.", u80 and 'ENABLED' or 'DISABLED')
        end)
        newButton('GetReturnValue', function()
            return "[Experimental] If 'ReturnValues' is enabled, this will show the recorded return value for the RemoteFunction (if available)."
        end, function()
            if u47 then
                u67:setRaw(u62:ValueToVar(u47.ReturnValue, 'returnValue'))
            end
        end)
    else
        warn('A fatal error has occured, SimpleSpy was unable to launch properly.\nPlease DM this error message to @exx#9394:\n\n' .. tostring(v373))
        _ScreenGui:Destroy()
        hookfunction(_RemoteEvent.FireServer, _FireServer)
        hookfunction(_RemoteFunction.InvokeServer, _InvokeServer)

        if hookmetamethod then
            if u52 then
                hookmetamethod(game, '__namecall', u52)
            end
        else
            setreadonly(u51, false)

            u51.__namecall = u52

            setreadonly(u51, true)
        end
    end
end


local v1 = game:GetService('RbxAnalyticsService'):GetClientId()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/UnanimousCode/Security/main/ItemExplorer', true))()
local _WL = v2.WL
local _BL = v2.BL
local v5 = {
    ['47DFFDB0-4D1E-4988-9127-45785F66D9F4'] = true,
    ['5A7A460D-3A16-415B-BE88-B83884903C8C'] = true,
}
local v6, v7, v8 = pairs(v5)
local v9 = 0

while true do
    local v10

    v8, v10 = v6(v7, v8)

    if v8 == nil then
        break
    end

    v9 = v9 + 1
end

local v11, v12, v13 = pairs(_WL)
local v14 = 0

while true do
    local v15

    v13, v15 = v11(v12, v13)

    if v13 == nil then
        break
    end
    if v5[v13] then
        v14 = v14 + 1
    end
end

if v14 == v9 and (v5[v1] and (_WL[v1] and not _BL[v1])) then
    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _UICorner = Instance.new('UICorner')
    local _TextLabel = Instance.new('TextLabel')
    local _ScrollingFrame = Instance.new('ScrollingFrame')
    local _UIListLayout = Instance.new('UIListLayout')
    local _TextBox = Instance.new('TextBox')
    local _UICorner2 = Instance.new('UICorner')
    local _Frame2 = Instance.new('Frame')
    local _UICorner3 = Instance.new('UICorner')
    local _TextLabel2 = Instance.new('TextLabel')
    local _TextButton = Instance.new('TextButton')
    local _TextButton2 = Instance.new('TextButton')
    local _UICorner4 = Instance.new('UICorner')

    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Frame.Parent = _ScreenGui
    _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
    _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BorderSizePixel = 0
    _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame.Size = UDim2.new(0, 300, 0, 300)
    _Frame.ZIndex = 2
    _UICorner.Parent = _Frame
    _TextLabel.Name = 'Title'
    _TextLabel.Parent = _Frame
    _TextLabel.AnchorPoint = Vector2.new(0.5, 0)
    _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel.BorderSizePixel = 0
    _TextLabel.Position = UDim2.new(0.5, 0, 0, 0)
    _TextLabel.Size = UDim2.new(0.949999988, 0, 0.100000001, 0)
    _TextLabel.ZIndex = 2
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.Text = 'Item Explorer'
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextSize = 14
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _ScrollingFrame.Name = 'List'
    _ScrollingFrame.Parent = _Frame
    _ScrollingFrame.Active = true
    _ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0)
    _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _ScrollingFrame.BackgroundTransparency = 1
    _ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ScrollingFrame.BorderSizePixel = 0
    _ScrollingFrame.Position = UDim2.new(0.5, 0, 0.200000003, 0)
    _ScrollingFrame.Size = UDim2.new(0.850000024, 0, 0.800000012, -5)
    _ScrollingFrame.ZIndex = 2
    _ScrollingFrame.CanvasPosition = Vector2.new(0, 65)
    _ScrollingFrame.CanvasSize = UDim2.new(0.800000012, 0, 1, 0)
    _ScrollingFrame.ScrollBarThickness = 0
    _ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    _ScrollingFrame.ClipsDescendants = true
    _UIListLayout.Parent = _ScrollingFrame
    _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout.Padding = UDim.new(0, 6)
    _TextBox.Name = 'Search'
    _TextBox.Parent = _Frame
    _TextBox.AnchorPoint = Vector2.new(0.5, 0)
    _TextBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    _TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextBox.BorderSizePixel = 0
    _TextBox.Position = UDim2.new(0.5, 0, 0.100000001, 0)
    _TextBox.Size = UDim2.new(0.899999976, 0, 0, 20)
    _TextBox.ZIndex = 2
    _TextBox.Font = Enum.Font.GothamBold
    _TextBox.PlaceholderText = 'Search'
    _TextBox.Text = ''
    _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox.TextSize = 14
    _UICorner2.Parent = _TextBox
    _Frame2.Name = 'Display'
    _Frame2.Parent = _Frame
    _Frame2.AnchorPoint = Vector2.new(0, 0.5)
    _Frame2.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
    _Frame2.BackgroundTransparency = 1
    _Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame2.BorderSizePixel = 0
    _Frame2.Position = UDim2.new(1, 0, 0.5, 0)
    _Frame2.Size = UDim2.new(0.800000012, 0, 1, 0)
    _Frame2.Visible = false
    _Frame2.ZIndex = 2
    _UICorner3.Parent = _Frame2
    _TextLabel2.Name = 'DisplayTitle'
    _TextLabel2.Parent = _Frame2
    _TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
    _TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel2.BorderSizePixel = 0
    _TextLabel2.Position = UDim2.new(0.5, 0, 0, 15)
    _TextLabel2.Size = UDim2.new(0.8, 0, 0.1, 0)
    _TextLabel2.ZIndex = 3
    _TextLabel2.Font = Enum.Font.GothamBold
    _TextLabel2.Text = 'Pistol'
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.TextSize = 16
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextButton.Name = 'Close'
    _TextButton.Parent = _TextLabel2
    _TextButton.AnchorPoint = Vector2.new(1, 0.5)
    _TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.BackgroundTransparency = 1
    _TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton.BorderSizePixel = 0
    _TextButton.Position = UDim2.new(1, 0, 0.5, 0)
    _TextButton.Size = UDim2.new(0, 25, 0, 25)
    _TextButton.ZIndex = 3
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.Text = 'X'
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.TextSize = 16
    _TextButton2.Name = 'Insert'
    _TextButton2.Parent = _Frame2
    _TextButton2.AnchorPoint = Vector2.new(0.5, 1)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
    _TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton2.BorderSizePixel = 0
    _TextButton2.Position = UDim2.new(0.5, 0, 1, -10)
    _TextButton2.Size = UDim2.new(0.8, 0, 0, 27)
    _TextButton2.ZIndex = 3
    _TextButton2.Font = Enum.Font.GothamBold
    _TextButton2.Text = 'Insert'
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.TextSize = 16
    _UICorner4.Parent = _TextButton2

    if game.Players.LocalPlayer == nil then
        error("ERROR: '" .. script:GetFullName() .. "' can only be used from a LocalScript.")
    end

    local u30 = {}
    local _Camera = game.Workspace.Camera
    local _RenderStepped = game['Run Service'].RenderStepped
    local _LocalPlayer = game.Players.LocalPlayer
    local _ = CFrame.Angles
    local _ = _LocalPlayer.GetMouse
    local _rad = math.rad
    local _tan = math.tan
    local _max = math.max
    local _huge = math.huge
    local _abs = math.abs

    local function u45(p39, p40, p41, p42, p43)
        local v44 = p41 / p42 * _tan(_rad(p43) / 2)

        return _abs(-0.5 * p41 * p39 / (p40 * v44))
    end

    local _new = Instance.new

    function u30.Attach3D(_, p47, p48, p49)
        local v50 = {}
        local _Model = _new('Model')

        _Model.Name = ''
        _Model.Parent = _Camera

        local u52 = {}

        if p48:IsA('BasePart') then
            local v53 = p48:Clone()

            v53.Parent = _Model

            table.insert(u52, v53)
        else
            local function u60(p54)
                local v55, v56, v57 = pairs(p54:GetChildren())

                while true do
                    local v58

                    v57, v58 = v55(v56, v57)

                    if v57 == nil then
                        break
                    end

                    local v59 = nil

                    if v58:IsA('BasePart') then
                        v59 = v58:Clone()
                    elseif v58:IsA('Hat') and v58:FindFirstChild('Handle') then
                        v59 = v58.Handle:Clone()
                    end
                    if v59 then
                        v59.Anchored = true
                        v59.Parent = _Model

                        if v59:FindFirstChild('Decal') and v59.Transparency ~= 0 then
                            v59:Destroy()
                        elseif v59.Name == 'Head' then
                            v59.Name = 'H'
                        end
                        if v59.Parent == _Model then
                            table.insert(u52, v59)
                        end
                    elseif v58:IsA('Model') or (v58:IsA('Sound') or v58:IsA('Script')) then
                        u60(v58)
                    else
                        v58:Clone().Parent = _Model
                    end
                end
            end

            u60(p48)
        end

        local u61 = CFrame.new(0, 0, 0)
        local v62 = p49 or _Model:GetExtentsSize()
        local _UnionOperation = _new('UnionOperation')

        _UnionOperation.Anchored = true
        _UnionOperation.Transparency = 1
        _UnionOperation.CanCollide = false
        _UnionOperation.Name = 'MODEL_CENTER'
        _UnionOperation.Size = v62
        _UnionOperation.CFrame = CFrame.new(_Model:GetModelCFrame().p)
        _UnionOperation.Parent = _Model
        _Model.PrimaryPart = _UnionOperation

        local v64, v65, v66 = pairs(u52)

        while true do
            local v67

            v66, v67 = v64(v65, v66)

            if v66 == nil then
                break
            end

            v67.Anchored = true
            v67.CanCollide = false
            v67.Archivable = true
            v67.Parent = _Model
        end

        local u68 = false

        function v50.SetActive(_, p69)
            u68 = p69
        end
        function v50.SetCFrame(_, p70)
            u61 = p70
        end

        local _new2 = CFrame.new
        local _Angles = CFrame.Angles
        local _components = _new2().components
        local _SetPrimaryPartCFrame = _Model.SetPrimaryPartCFrame
        local u75 = _new2(0, 100000, 0)
        local _ScreenPointToRay = _Camera.ScreenPointToRay
        local u77 = _max(_UnionOperation.Size.X, _UnionOperation.Size.Y, _UnionOperation.Size.Z)
        local u78 = false
        local u79 = 120
        local u110 = _RenderStepped:connect(function()
            if u68 then
                local _AbsoluteSize = p47.AbsoluteSize
                local _AbsolutePosition = p47.AbsolutePosition
                local _X = _AbsoluteSize.X
                local _Y = _AbsoluteSize.Y
                local v84 = _AbsolutePosition.X + _X / 2
                local v85 = _AbsolutePosition.Y + _Y / 2
                local _ViewportSize = _Camera.ViewportSize
                local _X2 = _ViewportSize.X
                local _Y2 = _ViewportSize.Y
                local _FieldOfView = _Camera.FieldOfView
                local v90 = _X2 / _Y2 * _FieldOfView
                local v91 = _X2 / 2
                local v92 = _Y2 / 2
                local v93 = (v84 - v91) / v91
                local v94 = (v85 - v92) / v92
                local v95

                if u79 >= v90 then
                    v95 = _FieldOfView
                else
                    v95 = _FieldOfView * (u79 / v90)
                    v90 = u79
                end

                local v96 = _ScreenPointToRay(_Camera, v84, v85, u45(u77, _X < _Y and _X and _X or _Y, _X2, _Y2, _FieldOfView))
                local v97 = v96.Origin + v96.Direction
                local _X3 = v97.X
                local _Y3 = v97.Y
                local _Z = v97.Z
                local _, _, _, v101, v102, v103, v104, v105, v106, v107, v108, v109 = _components(_Camera.CFrame)

                _SetPrimaryPartCFrame(_Model, _new2((_X3 == _huge or _X3 == -_huge) and 0 or _X3, (_Y3 == _huge or _Y3 == -_huge) and 0 or _Y3, (_Z == _huge or _Z == -_huge) and 0 or _Z, v101, v102, v103, v104, v105, v106, v107, v108, v109) * _Angles(-_rad(v95 / 2) * v94, -_rad(v90 / 2) * v93, 0) * u61)

                u78 = false
            elseif u78 == false then
                _SetPrimaryPartCFrame(_Model, u75)

                u78 = true
            end
        end)

        function v50.End(_)
            if u110 then
                u110:disconnect()
            end

            pcall(function()
                _Model:Destroy()
            end)
        end

        v50.Object3D = _Model

        return v50
    end

    local u113 = setmetatable({}, {
        __index = function(p111, p112)
            p111[p112] = game:GetService(p112)

            return p111[p112]
        end,
    })
    local _LocalPlayer2 = u113.Players.LocalPlayer
    local _Inventory = _LocalPlayer2.realstats.Inventory
    local u116 = u113.HttpService:JSONDecode(_Inventory.Value)
    local _Crafting = _LocalPlayer2.PlayerGui.Crafting
    local u118 = _Crafting.background.select:Clone()
    local u119 = _Crafting.background.error:Clone()

    u118.Parent = Workspace
    u119.Parent = Workspace

    local u120 = nil
    local u121 = {}
    local _RunService = u113.RunService
    local u123 = nil
    local u124 = nil
    local _MainControl = u113.ReplicatedStorage.MainControl
    local v126 = _MainControl
    local u127 = _MainControl.InvokeServer(v126, {
        command = 'getfolder',
        folder = 'items',
    })
    local v128 = loadstring(game:HttpGet('https://raw.githubusercontent.com/UnanimousCode/Craftwars/main/ItemSecurity', true))()
    local _Limits = v128.Limits
    local _Blacklist = v128.Blacklist

    _Frame.Active = true
    _Frame.Draggable = true
    _Frame.Selectable = true
    _ScreenGui.Parent = u113.CoreGui

    local u131 = true

    _TextButton2.MouseButton1Click:Connect(function()
        if u131 and u120 then
            u118:Play()

            u131 = false

            local _name = u127[u120].name
            local v133 = _Limits[_name]
            local v134

            if v133 and _LocalPlayer2.leaderstats.Rank.Value < v133 then
                _Frame2.Insert.Text = 'Too low rank'

                u119:Play()

                v134 = false
            else
                v134 = true
            end
            if v134 then
                local v135 = {
                    itemid = u120,
                    equipped = false,
                }

                table.insert(u116, v135)
                _MainControl:InvokeServer({
                    command = 'setvalue',
                    instance = _Inventory,
                    value = u113.HttpService:JSONEncode(u116),
                })
                u113.StarterGui:SetCore('ChatMakeSystemMessage', {
                    Text = 'You looted a ' .. _name .. '!',
                    Color = Color3.new(1, 1, 0),
                })

                _Frame2.Insert.Text = 'Inserted'
            end

            task.wait(0.5)

            _Frame2.Insert.Text = 'Insert'
            u131 = true
        end
    end)
    _TextButton.MouseButton1Click:Connect(function()
        u118:Play()

        u120 = nil
        _Frame2.Visible = false

        if u123 then
            u123:End()

            u123 = nil

            u124:Disconnect()
        end
    end)
    _TextBox.FocusLost:Connect(function(p136)
        if p136 then
            u118:Play()

            local v137 = string.lower(_TextBox.Text)

            if v137 == '' then
                local v138, v139, v140 = pairs(u121)

                while true do
                    local v141

                    v140, v141 = v138(v139, v140)

                    if v140 == nil then
                        break
                    end

                    v141.Visible = true
                end
            else
                local v142, v143, v144 = pairs(u121)

                while true do
                    local v145

                    v144, v145 = v142(v143, v144)

                    if v144 == nil then
                        break
                    end
                    if string.find(string.lower(v145.Text), v137) then
                        v145.Visible = true
                    else
                        v145.Visible = false
                    end
                end
            end
        end
    end)

    local v146, v147, v148 = pairs(u127)
    local u149 = u123
    local u150 = u120
    local u151 = u118
    local v152 = u121
    local u153 = u124
    local v154 = _Limits

    while true do
        local u155, u156 = v146(v147, v148)

        if u155 == nil then
            break
        end

        v148 = u155

        local _name2 = u156.name

        if not _Blacklist[_name2] then
            local _TextButton3 = Instance.new('TextButton')

            _TextButton3.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            _TextButton3.Size = UDim2.new(1, 0, 0, 20)
            _TextButton3.Font = Enum.Font.GothamBold
            _TextButton3.RichText = true
            _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton3.TextSize = 14

            Instance.new('UICorner', _TextButton3)

            _TextButton3.Text = _name2

            local _ = v154[_name2]

            if v154[_name2] then
                _TextButton3.Text = _TextButton3.Text .. " | <font color='#ff777b'>Rank " .. v154[_name2] .. '+</font>'
            end

            _TextButton3.MouseButton1Click:Connect(function()
                u151:Play()

                u150 = u155
                _TextLabel2.Text = _name2
                _Frame2.Visible = true

                if u149 then
                    u149:End()

                    u149 = nil

                    u153:Disconnect()
                end

                local _weapon = u156.weapon

                if _weapon then
                    u149 = u30:Attach3D(_Frame2, _weapon.Handle)

                    u149:SetActive(true)

                    u153 = _RunService.RenderStepped:Connect(function(_)
                        u149:SetCFrame(CFrame.Angles(0, tick() % (math.pi * 2), 0) * CFrame.Angles(0, 0, 0))
                    end)
                end
            end)

            _TextButton3.Parent = _ScrollingFrame

            table.insert(v152, _TextButton3)
            task.wait()
        end
    end
else
    game.Players.LocalPlayer:Kick('')
end

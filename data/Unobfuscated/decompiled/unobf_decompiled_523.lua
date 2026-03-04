
local v1

if game.IsLoaded(game) then
    v1 = true
else
    v1 = false

    repeat
        task.wait()
    until game.IsLoaded(game)
end

local v2 = ({...})[1] or {}
local v3 = tick()
local u5 = setmetatable({}, {
    __index = function(_, p4)
        return game.GetService(game, p4)
    end,
})
local _ = decompile or disassemble

local function u7(p6)
    if setclipboard then
        setclipboard('' .. tostring(p6))
    else
        print("Couldn't setclipboard.")
    end
end

if not (syn and syn.set_thread_identity or setidentity) then
    local _ = setthreadcontext
end

local u8 = syn

if u8 then
    u8 = syn.toast_notification ~= nil
end

local _LocalPlayer = u5.Players.LocalPlayer
local u10 = _LocalPlayer:GetMouse()
local u11 = {
    VERSION = 'Made by UtopiaTM',
    Connections = {},
    guiConnections = {},
    instances = {},
    blocked = {},
    ignored = {},
    currentTableDepth = 0,
    saveCalls = v2.saveCalls or true,
    saveOnlyLastCall = v2.saveOnlyLastCall or false,
    maxTableDepth = v2.maxTableDepth or 100,
    maxCallsSaved = v2.maxCallsSaved or 1000,
    minimizeBind = v2.minimizeBind or Enum.KeyCode.RightAlt,
    newFunctionMethod = v2.newFunctionMethod or true,
    assets = {
        RemoteEvent = 'http://www.roblox.com/asset/?id=413369506',
        RemoteFunction = 'http://www.roblox.com/asset/?id=413369623',
    },
    event = Instance.new('BindableEvent'),
    blacklistedNames = v2.blacklistedNames or {},
}

shared.UtopiaSpy = u11

if getgenv then
    getgenv().UtopiaSpy = u11
end

local u12 = nil
local u13 = false

function u11.newInstance(_, p14, p15)
    local v16 = Instance.new(p14)
    local v17 = next
    local v18 = nil

    while true do
        local v19

        v18, v19 = v17(p15, v18)

        if v18 == nil then
            break
        end

        v16[v18] = v19
    end

    u11.instances[v16.Name] = v16

    return v16
end

u11.createInstance = u11.newInstance

function u11.Destroy(_)
    local v20 = next
    local _instances = u11.instances
    local v22 = nil

    while true do
        local v23

        v22, v23 = v20(_instances, v22)

        if v22 == nil then
            break
        end

        v23:Destroy()

        u11.Connections[v22] = nil
    end

    local v24 = next
    local _guiConnections = u11.guiConnections
    local v26 = nil

    while true do
        local v27

        v26, v27 = v24(_guiConnections, v26)

        if v26 == nil then
            break
        end

        v27:Disconnect()

        u11.guiConnections[v26] = nil
    end

    u11.unhook()

    u11 = nil
end

local function u34(p28)
    local v29, v30, v31 = utf8.codes(p28)
    local v32 = 'utf8.char('

    while true do
        local v33

        v31, v33 = v29(v30, v31)

        if v31 == nil then
            break
        end

        v32 = v32 .. v33 .. ', '
    end

    return v32:sub(1, -3) .. ')'
end
local function u36(p35)
    return p35:gsub('\0', '\\0'):gsub('\n', '\\n'):gsub('\r', '\\r'):gsub('\t', '\\t'):gsub('\v', '\\v'):gsub('\b', '\\b'):gsub('\f', '\\f')
end

function u11.get_path(p37)
    local _Name = p37.Name
    local v39 = #_Name <= 0 and "['']" or ('.' .. _Name or "['']")

    if not p37.Parent and p37 ~= game then
        return v39 .. ' --[[ Parented to nil ]]'
    end
    if p37 == game then
        return 'game'
    end
    if p37 == workspace then
        return 'workspace'
    end

    local v40, v41 = pcall(game.GetService, game, p37.ClassName)

    if v40 and v41 then
        v39 = ':GetService("' .. p37.ClassName .. '")'
    elseif p37 ~= _LocalPlayer then
        local _w_ = _Name:gsub('[%w_]', '')
        local _sp = _w_:gsub('[%s%p]', '')

        if tonumber(_Name:sub(1, 1)) or #_w_ ~= 0 and #_sp == 0 then
            v39 = '["' .. _Name:gsub('"', '\\"'):gsub('\\', '\\\\') .. '"]'
        elseif #_w_ ~= 0 and #_sp > 0 then
            v39 = '[' .. u34(_Name) .. ']'
        end
    else
        v39 = '.LocalPlayer'
    end

    return u11.get_path(p37.Parent) .. v39
end
function u11.table_to_string(p44)
    u11.currentTableDepth = u11.currentTableDepth + 1

    if u11.currentTableDepth > u11.maxTableDepth + 1 then
        u11.currentTableDepth = u11.currentTableDepth - 1

        return 'table_over_maxTableDepth (..' .. tostring(p44) .. ')'
    end

    local v45 = next
    local v46 = nil
    local v47 = '{'

    while true do
        local v48

        v46, v48 = v45(p44, v46)

        if v46 == nil then
            break
        end

        v47 = v47 .. '\n' .. ('    '):rep(u11.currentTableDepth) .. '[' .. u11.get_real_value(v46) .. '] = ' .. u11.get_real_value(v48) .. ','
    end

    if v47:sub(-2) == ', ' then
        v47 = v47:sub(1, -3)
    end

    u11.currentTableDepth = u11.currentTableDepth - 1

    return v47 .. '\n' .. ('    '):rep(u11.currentTableDepth) .. '}'
end
function u11.bettergetinfo(p49)
    local v50 = debug.getinfo(p49)

    v50.func = nil

    return v50
end
function u11.get_real_value(p51)
    local v52 = typeof(p51)

    if v52 == 'Instance' then
        return u11.get_path(p51)
    elseif v52 == 'string' then
        return '"' .. u36(p51) .. '"'
    elseif v52 == 'table' then
        return u11.table_to_string(p51)
    elseif v52 == 'function' then
        return not islclosure(p51) and 'newcclosure(function() end)' or (not u11.newFunctionMethod and 'function() end' or '--[[function -->]] ' .. u11.table_to_string({
            upvalues = debug.getupvalues(p51),
            constants = debug.getconstants(p51),
            protos = debug.getprotos(p51),
            info = u11.bettergetinfo(p51),
        }))
    elseif v52 == 'UDim2' or (v52 == 'UDim' or (v52 == 'Vector3' or (v52 == 'Vector2' or (v52 == 'CFrame' or (v52 == 'Vector2int16' or (v52 == 'Vector3int16' or (v52 == 'BrickColor' or v52 == 'Color3'))))))) then
        if v52 == 'BrickColor' then
            p51 = "'" .. tostring(p51) .. "'" or p51
        end

        return v52 .. '.new(' .. tostring(p51) .. ')'
    elseif v52 == 'TweenInfo' then
        return 'TweenInfo.new(' .. u11.get_real_value(p51.Time) .. ', ' .. u11.get_real_value(p51.EasingStyle) .. ', ' .. u11.get_real_value(p51.EasingDirection) .. ', ' .. u11.get_real_value(p51.RepeatCount) .. ', ' .. u11.get_real_value(p51.Reverses) .. ', ' .. u11.get_real_value(p51.DelayTime) .. ')'
    elseif v52 == 'Enums' then
        return 'Enum'
    elseif v52 == 'Enum' then
        return 'Enum.' .. tostring(p51)
    elseif v52 == 'Axes' or v52 == 'Faces' then
        local v53 = v52 .. '.new('
        local v54 = Enum.NormalId:GetEnumItems()
        local v55 = next
        local v56 = nil

        while true do
            local v57

            v56, v57 = v55(v54, v56)

            if v56 == nil then
                break
            end
            if p51[v57.Name] then
                v53 = v53 .. u11.get_real_value(v57) .. ', '
            end
        end

        return v53:sub(1, -3) .. ')'
    elseif v52 == 'ColorSequence' then
        local _Keypoints = p51.Keypoints
        local v59 = next
        local v60 = nil
        local v61 = 'ColorSequence.new{'

        while true do
            local v62

            v60, v62 = v59(_Keypoints, v60)

            if v60 == nil then
                break
            end

            v61 = v61 .. u11.get_real_value(v62) .. ', '
        end

        return v61:sub(1, -3) .. '}'
    elseif v52 == 'ColorSequenceKeypoint' then
        return 'ColorSequenceKeypoint.new(' .. tostring(p51.Time) .. ', ' .. u11.get_real_value(p51.Value) .. ')'
    elseif v52 == 'DockWidgetPluginGuiInfo' then
        local v63 = tostring(p51):split(':')
        local v64 = next
        local v65 = nil
        local v66 = ''

        while true do
            local v67

            v65, v67 = v64(v63, v65)

            if v65 == nil then
                break
            end

            v66 = v66 .. v67 .. ' '
        end

        local v68 = v66:split(' ')
        local v69 = next
        local v70 = nil
        local v71 = 0
        local v72 = ''

        while true do
            local v73

            v70, v73 = v69(v68, v70)

            if v70 == nil then
                break
            end
            if math.floor(v70 / 2) == v70 / 2 and v73 ~= ' ' then
                v71 = v71 + 1

                if v71 == 1 then
                    v73 = 'Enum.InitialDockState.' .. v73
                end

                v72 = v72 .. v73 .. ', '
            end
        end

        return 'DockWidgetPluginGuiInfo.new(' .. v72:sub(1, -3) .. ')'
    elseif v52 == 'DateTime' then
        return p51.UnixTimestampMillis == DateTime.now().UnixTimestampMillis and 'DateTime.now()' or 'DateTime.fromUnixTimestampMillis(' .. p51.UnixTimestampMillis .. ')'
    elseif v52 == 'FloatCurveKey' then
        return 'FloatCurveKey.new(' .. u11.get_real_value(p51.Time) .. ', ' .. u11.get_real_value(p51.Value) .. ', ' .. u11.get_real_value(p51.Interpolation) .. ')'
    elseif v52 == 'NumberRange' then
        return 'NumberRange.new(' .. u11.get_real_value(p51.Min) .. ', ' .. u11.get_real_value(p51.Max) .. ')'
    elseif v52 == 'NumberSequence' then
        local _Keypoints2 = p51.Keypoints
        local v75 = next
        local v76 = nil
        local v77 = 'NumberSequence.new{'

        while true do
            local v78

            v76, v78 = v75(_Keypoints2, v76)

            if v76 == nil then
                break
            end

            v77 = v77 .. u11.get_real_value(v78) .. ', '
        end

        return v77:sub(1, -3) .. '}'
    elseif v52 == 'NumberSequenceKeypoint' then
        return 'NumberSequenceKeypoint.new(' .. tostring(p51.Time) .. ', ' .. u11.get_real_value(p51.Value) .. (p51.Envelope and ', ' .. p51.Envelope or '') .. ')'
    elseif v52 == 'PathWaypoint' then
        return 'PathWaypoint.new(' .. u11.get_real_value(p51.Position) .. ', ' .. u11.get_real_value(p51.Action) .. ')'
    elseif v52 == 'PhysicalProperties' then
        return 'PhysicalProperties.new(' .. u11.get_real_value(p51.Density) .. ', ' .. u11.get_real_value(p51.Friction) .. ', ' .. u11.get_real_value(p51.Elasticity) .. ', ' .. u11.get_real_value(p51.FrictionWeight) .. ', ' .. u11.get_real_value(p51.ElasticityWeight) .. ')'
    elseif v52 == 'Random' then
        return 'Random.new()'
    elseif v52 == 'Ray' then
        return 'Ray.new(' .. u11.get_real_value(p51.Origin) .. ', ' .. u11.get_real_value(p51.Direction) .. ')'
    elseif v52 == 'RaycastParams' then
        return '--[[typeof: RaycastParams ->]] {FilterDescendantsInstances = ' .. u11.get_real_value(p51.FilterDescendantsInstances) .. ', FilterType = ' .. u11.get_real_value(p51.FilterType) .. ', IgnoreWater = ' .. u11.get_real_value(p51.IgnoreWater) .. ", CollisionGroup = '" .. u11.get_real_value(p51.CollisionGroup) .. "'}"
    elseif v52 == 'RaycastResult' then
        return '--[[typeof: RaycastResult ->]] {Distance = ' .. u11.get_real_value(p51.Distance) .. ', Instance = ' .. u11.get_real_value(p51.Instance) .. ', Material = ' .. u11.get_real_value(p51.Material) .. ', Position = ' .. u11.get_real_value(p51.Position) .. ', Normal = ' .. u11.get_real_value(p51.Normal) .. '}'
    elseif v52 == 'RBXScriptConnection' then
        return '--[[typeof: RBXScriptConnection ->]] {Connected = ' .. u11.get_real_value(p51.Connected) .. '}'
    elseif v52 == 'RBXScriptSignal' then
        return 'RBXScriptSignal'
    elseif v52 == 'Rect' then
        return 'Rect.new(' .. u11.get_real_value(p51.Min) .. ', ' .. u11.get_real_value(p51.Max) .. ')'
    elseif v52 == 'Region3' then
        local _CFrame = p51.CFrame
        local _Size = p51.Size

        return 'Region3.new(' .. u11.get_real_value((_CFrame * CFrame.new(-_Size.X / 2, -_Size.Y / 2, -_Size.Z / 2)).p) .. ', ' .. u11.get_real_value((_CFrame * CFrame.new(_Size.X / 2, _Size.Y / 2, _Size.Z / 2)).p) .. ')'
    elseif v52 == 'Region3int16' then
        return 'Region3int16.new(' .. u11.get_real_value(p51.Min) .. ', ' .. u11.get_real_value(p51.Max) .. ')'
    elseif v52 == 'CatalogSearchParams' then
        return '--[[typeof: CatalogSearchParams ->]] {SearchKeyword = ' .. u11.get_real_value(p51.SearchKeyword) .. ', MinPrice = ' .. u11.get_real_value(p51.MinPrice) .. ', MaxPrice = ' .. u11.get_real_value(p51.MaxPrice) .. ', SortType = ' .. u11.get_real_value(p51.SortType) .. ', CategoryFilter = ' .. u11.get_real_value(p51.CategoryFilter) .. ', AssetTypes = ' .. u11.get_real_value(p51.AssetTypes) .. '}'
    elseif v52 == 'OverlapParams' then
        return '--[[typeof: OverlapParams ->]] {FilterDescendantsInstances = ' .. u11.get_real_value(p51.FilterDescendantsInstances) .. ', FilterType = ' .. u11.get_real_value(p51.FilterType) .. ', MaxParts =' .. u11.get_real_value(p51.MaxParts) .. ', CollisionGroup = ' .. u11.get_real_value(p51.CollisionGroup) .. '}'
    else
        return v52 == 'userdata' and 'newproxy(true)' or (p51 == nil and 'nil' or tostring(p51))
    end
end
function u11.convert_to_code(p81, p82, p83)
    local v84 = u11.get_real_value(p81)

    if #p82 ~= 0 then
        if #p82 ~= 1 then
            return ((v84 .. ':' .. p83 .. '(table.unpack(') .. u11.get_real_value(p82)) .. '))'
        else
            return v84 .. ':' .. p83 .. '(' .. u11.get_real_value(p82[1]) .. ')'
        end
    else
        return v84 .. ':' .. p83 .. '()'
    end
end
function u11.convert_to_code_client(p85, p86, p87)
    local v88 = u11.get_real_value(p85)
    local v89

    if #p86 <= 0 then
        v89 = ''
    elseif #p86 ~= 1 then
        v89 = 'table.unpack(' .. u11.get_real_value(p86) .. ')'
    else
        v89 = u11.get_real_value(p86[1])
    end

    local v90 = #p86 <= 0 and '' or (', ' .. v89 or '')

    if string.lower(p87) ~= 'fireclient' then
        if string.lower(p87) ~= 'invokeclient' then
            return '-- Unknown ncm for client: ' .. p87
        else
            return 'local Remote = ' .. v88 .. '\nlocal callback = getcallbackmember(Remote, "OnClientInvoke")\ncallback(' .. v89 .. ')'
        end
    else
        return 'local Remote = ' .. v88 .. '\nfiresignal(Remote.OnClientEvent' .. v90 .. ')'
    end
end

local function u104(p91, p92)
    spawn(function()
        local u93 = nil
        local u94 = nil
        local u95 = Vector3.new(0, 0, 0)
        local u96 = nil

        local function u100(p97)
            local v98 = p97.Position - u95
            local v99 = UDim2.new(u96.X.Scale, u96.X.Offset + v98.X, u96.Y.Scale, u96.Y.Offset + v98.Y)

            u5.TweenService:Create(p91, TweenInfo.new(0.2), {Position = v99}):Play()
        end

        p92.InputBegan:Connect(function(p101)
            if p101.UserInputType == Enum.UserInputType.MouseButton1 or p101.UserInputType == Enum.UserInputType.Touch and u93 == false then
                u95 = p101.Position

                if (p101.Position - u95).Y <= 30 then
                    u96 = p91.Position

                    p101.Changed:Connect(function()
                        if p101.UserInputState == Enum.UserInputState.End then
                            u93 = false
                        end
                    end)
                end
            end
        end)
        p92.InputChanged:Connect(function(p102)
            if p102.UserInputType == Enum.UserInputType.MouseMovement or p102.UserInputType == Enum.UserInputType.Touch then
                u94 = p102
            end
        end)
        u5.UserInputService.InputChanged:Connect(function(p103)
            if p103 == u94 and u93 then
                u100(p103)
            end
        end)
    end)
end

function u11.createUILibrary()
    local u105 = {}
    local u106 = {}

    u105.objects = u106
    u11.MainGui = u11:createInstance('ScreenGui', {
        Name = 'UtopiaSpy ' .. tostring(u11.VERSION),
    })

    function u11.Minimize()
        local _Visible = u105.Main.Visible
        local v108 = next
        local v109, v110 = u11.MainGui:GetChildren()

        while true do
            local v111

            v110, v111 = v108(v109, v110)

            if v110 == nil then
                break
            end
            if v111 ~= u105.Icon then
                if v111 ~= u105.Main then
                    v111.Visible = false
                else
                    v111.Visible = not _Visible
                end
            else
                v111.Visible = _Visible
            end
        end
    end

    u11.guiConnections[#u11.guiConnections + 1] = u5.UserInputService.InputBegan:Connect(function(p112)
        if p112.KeyCode == u11.minimizeBind then
            u11.Minimize()
        end
    end)

    if syn then
        syn.protect_gui(u11.MainGui)
    end

    u11.MainGui.Parent = gethui and gethui() or u5.CoreGui
    u105.Main = u11:createInstance('Frame', {
        Name = 'Main',
        Parent = u11.MainGui,
        BackgroundColor3 = Color3.fromRGB(38, 38, 38),
        Position = UDim2.new(0.326838464, 0, 0.313684225, 0),
        Size = UDim2.new(0, 637, 0, 394),
        Draggable = true,
        Active = true,
    })
    u105.CopiedMessage = u11:createInstance('TextLabel', {
        Name = 'CopiedMessage',
        Parent = u105.Main,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -10, 1, -10),
        Size = UDim2.new(0, 180, 0, 30),
        BackgroundColor3 = Color3.fromRGB(66, 165, 76),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = 'Discord Link Copied!',
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
        TextTransparency = 1,
        Visible = false,
        ZIndex = 100,
    })

    u11:createInstance('UICorner', {
        Parent = u105.CopiedMessage,
        CornerRadius = UDim.new(0, 6),
    })

    u105.Topbar = u11:createInstance('Frame', {
        Name = 'Topbar',
        Parent = u105.Main,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        Position = UDim2.new(0.230337083, 0, 0, 0),
        Size = UDim2.new(0, 411, 0, 46),
    })
    u105.Sidebar = u11:createInstance('Frame', {
        Name = 'Sidebar',
        Parent = u105.Main,
        BackgroundColor3 = Color3.fromRGB(24, 24, 24),
        BorderSizePixel = 0,
        Size = UDim2.new(0, 124, 1, 0),
    })
    u105.Title = u11:createInstance('TextLabel', {
        Name = 'Title',
        Parent = u105.Sidebar,
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        Position = UDim2.new(0.492128909, 0, 0.00581395347, 5),
        Size = UDim2.new(0, 84, 0, 30),
        Font = Enum.Font.GothamBold,
        Text = 'UtopiaSpy',
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 24,
    })
    u105.ButtonContainer = u11:createInstance('Frame', {
        Name = 'ButtonContainer',
        Parent = u105.Sidebar,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 45),
        Size = UDim2.new(0, 124, 1, 0),
    })
    u105.UIListLayout = u11:createInstance('UIListLayout', {
        Name = 'UIListLayout',
        Parent = u105.ButtonContainer,
        SortOrder = Enum.SortOrder.LayoutOrder,
    })
    u105.DiscordButton = u11:createInstance('TextButton', {
        Name = 'DiscordButton',
        Parent = u105.Sidebar,
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Color3.fromRGB(88, 101, 242),
        BorderSizePixel = 0,
        Position = UDim2.new(0.5, 0, 0.99, -50),
        Size = UDim2.new(0, 100, 0, 25),
        Font = Enum.Font.GothamBold,
        Text = 'Join Discord',
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
    })

    u11:createInstance('UICorner', {
        Parent = u105.DiscordButton,
        CornerRadius = UDim.new(0, 6),
    })

    u105.Version = u11:createInstance('TextLabel', {
        Name = 'Version',
        Parent = u105.Sidebar,
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 0.99000001, -20),
        Size = UDim2.new(0, 31, 0, 18),
        Font = Enum.Font.Gotham,
        Text = tostring(u11.VERSION),
        TextColor3 = Color3.fromRGB(190, 190, 190),
        TextSize = 15,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Center,
    })
    u105.UICorner = u11:createInstance('UICorner', {
        Parent = u105.Main,
        CornerRadius = UDim.new(0, 6),
    })
    u105.Close = u11:createInstance('TextButton', {
        Name = 'Close',
        Parent = u105.Main,
        BackgroundColor3 = Color3.fromRGB(222, 48, 48),
        BorderSizePixel = 0,
        Position = UDim2.new(0.974882185, -18, 0, 0),
        Size = UDim2.new(0, 26, 0, 7),
        Text = '',
    })
    u105.UICorner2 = u11:createInstance('UICorner', {
        Parent = u105.Close,
        CornerRadius = UDim.new(0, 6),
    })
    u105.Minimize = u11:createInstance('TextButton', {
        Name = 'Minimize',
        Parent = u105.Main,
        BackgroundColor3 = Color3.fromRGB(253, 229, 119),
        BorderSizePixel = 0,
        Position = UDim2.new(0.919937134, -18, 0, 0),
        Size = UDim2.new(0, 26, 0, 7),
        Text = '',
    })
    u105.UICorner3 = u11:createInstance('UICorner', {
        Parent = u105.Minimize,
        CornerRadius = UDim.new(0, 6),
    })
    u105.Icon = u11:createInstance('ImageButton', {
        Parent = u11.MainGui,
        BackgroundColor3 = Color3.fromRGB(24, 24, 24),
        Position = UDim2.new(0.957393527, 0, 0.603157878, 0),
        Size = UDim2.new(0, 44, 0, 44),
        Visible = false,
        AutoButtonColor = false,
    })
    u105.IconImage = u11:createInstance('ImageLabel', {
        Name = 'ULogo',
        Parent = u105.Icon,
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0.699999988, 0, 0.699999988, 0),
        Image = 'rbxassetid://86404778975804',
    })
    u105.UICorner4 = u11:createInstance('UICorner', {
        Parent = u105.Icon,
        CornerRadius = UDim.new(0, 2147483647),
    })

    u105.Icon.MouseButton1Click:Connect(u11.Minimize)

    function u105.createCallContainer(p113)
        local u114 = {
            Name = p113,
            FullName = p113 .. 'CallContainer',
            Type = 'CallContainer',
            Calls = {},
            Button = u11:createInstance('TextButton', {
                Name = p113,
                Parent = u105.ButtonContainer,
                Size = UDim2.new(0, 124, 0, 25),
                BackgroundTransparency = 1,
                BackgroundColor3 = Color3.fromRGB(38, 38, 38),
                BorderSizePixel = 0,
                Font = Enum.Font.Gotham,
                Text = p113,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 14,
            }),
            Background = u11:createInstance('Frame', {
                Name = 'CallContainerBack',
                Parent = u105.Main,
                ClipsDescendants = true,
                BackgroundColor3 = Color3.fromRGB(23, 23, 23),
                BorderSizePixel = 0,
                Position = UDim2.new(-0.0152793899, 140, 0.0169999953, 0),
                Size = UDim2.new(0.784279406, 0, 0.967999995, 0),
                Visible = false,
            }),
        }

        u114.SearchBox = u11:createInstance('TextBox', {
            Name = 'SearchBox',
            Parent = u114.Background,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 5),
            Size = UDim2.new(0.98, 0, 0, 30),
            BackgroundColor3 = Color3.fromRGB(38, 38, 38),
            Font = Enum.Font.Gotham,
            PlaceholderText = 'Search by name...',
            PlaceholderColor3 = Color3.fromRGB(150, 150, 150),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextSize = 14,
            ClearTextOnFocus = false,
        })

        u11:createInstance('UICorner', {
            Parent = u114.SearchBox,
            CornerRadius = UDim.new(0, 6),
        })
        u11:createInstance('UIPadding', {
            Parent = u114.SearchBox,
            PaddingLeft = UDim.new(0, 10),
        })

        u114.Container = u11:createInstance('ScrollingFrame', {
            Name = u114.FullName,
            Parent = u114.Background,
            ClipsDescendants = true,
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = Color3.fromRGB(24, 24, 24),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0.5, 0, 0, 40),
            Size = UDim2.new(0.98, 0, 1, -45),
            ScrollBarThickness = 0,
            VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left,
        })
        u114.UIListLayout = u11:createInstance('UIListLayout', {
            Parent = u114.Container,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 3),
        })
        u114.UICorner = u11:createInstance('UICorner', {
            Parent = u114.Background,
        })
        u11.guiConnections[#u11.guiConnections + 1] = u114.UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
            u114.Container.CanvasSize = UDim2.new(0, 0, 0, u114.UIListLayout.AbsoluteContentSize.Y)
        end)

        function u114.open()
            local v115 = next
            local v116 = u106
            local v117 = nil

            while true do
                local v118

                v117, v118 = v115(v116, v117)

                if v117 == nil then
                    break
                end
                if v118.Type ~= 'CallContainer' or v118 == u114 then
                    if v118 == u114 then
                        v118.Background.Visible = true
                        v118.Button.BackgroundTransparency = 0

                        if v118.SearchBox.Text ~= '' then
                            v118.SearchBox.Text = ''
                        end
                    end
                else
                    v118.Background.Visible = false
                    v118.Button.BackgroundTransparency = 1
                end
            end

            local v119 = next
            local v120 = u106
            local v121 = nil

            while true do
                local v122

                v121, v122 = v119(v120, v121)

                if v121 == nil then
                    break
                end

                local v123 = next
                local _Calls = v122.Calls
                local v125 = nil

                while true do
                    local v126

                    v125, v126 = v123(_Calls, v125)

                    if v125 == nil then
                        break
                    end

                    v126.OptionsContainer.Visible = false

                    local v127 = next
                    local _Calls2 = v126.Calls
                    local v129 = nil

                    while true do
                        local v130

                        v129, v130 = v127(_Calls2, v129)

                        if v129 == nil then
                            break
                        end
                        if v130.OptionsContainer then
                            v130.OptionsContainer.Visible = false
                        end
                    end
                end
            end
        end

        u114.Button.MouseButton1Click:Connect(u114.open)

        function u114.Filter(p131)
            local v132 = p131:lower()
            local v133, v134, v135 = pairs(u114.Calls)

            while true do
                local v136

                v135, v136 = v133(v134, v135)

                if v135 == nil then
                    break
                end

                local v137 = v135:lower():find(v132, 1, true)

                v136.Call.Visible = v137

                if not v137 then
                    v136.ChildrenContainer.Visible = false
                end
            end
        end

        u11.guiConnections[#u11.guiConnections + 1] = u114.SearchBox:GetPropertyChangedSignal('Text'):Connect(function()
            u114.Filter(u114.SearchBox.Text)
        end)

        function u114.createCall(p138, p139)
            if u114.Calls[p138.Name] then
                u114.Calls[p138.Name].updateCall(p139)

                return u114.Calls[p138.Name]
            end

            local u176 = {
                Remote = p138,
                Calls = {},
                totalCallCount = 0,
                updateCall = function(p140)
                    u176.totalCallCount = u176.totalCallCount + 1
                    u176.CallAmount.Text = 'x' .. tostring(u176.totalCallCount)

                    u176.addNewCall(p140, u176.totalCallCount)
                end,
                addNewCall = function(p141, p142)
                    local u143 = {Code = p141}

                    if u11.saveCalls or u11.saveOnlyLastCall then
                        if u11.saveOnlyLastCall and #u176.Calls > 0 then
                            local v144 = u176.Calls[1]

                            v144.CodeLabel.Text = p141:gsub('\n', ' ')
                            v144.Code = p141
                            v144.CallNum.Text = '#' .. tostring(p142)

                            return
                        end

                        u143.Call = u11:createInstance('TextButton', {
                            Name = 'RemoteCall',
                            Parent = u176.ChildrenContainer,
                            LayoutOrder = -p142,
                            AutoButtonColor = false,
                            AnchorPoint = Vector2.new(0.5, 0),
                            BackgroundColor3 = Color3.fromRGB(38, 38, 38),
                            Position = UDim2.new(-0.00993345678, 0, -0.0887730792, 0),
                            Size = UDim2.new(0.995000005, 0, 0, 36),
                        })
                        u143.UICorner = u11:createInstance('UICorner', {
                            CornerRadius = UDim.new(0, 6),
                            Parent = u143.Call,
                        })
                        u143.CallNum = u11:createInstance('TextLabel', {
                            Name = 'CallNum',
                            Parent = u143.Call,
                            AnchorPoint = Vector2.new(0, 0.5),
                            BackgroundTransparency = 1,
                            Position = UDim2.new(0, 12, 0.50000006, 0),
                            Size = UDim2.new(0, 37, 0, 24),
                            Font = Enum.Font.Gotham,
                            Text = '#' .. tostring(p142),
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            TextSize = 14,
                            TextWrapped = true,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        })
                        u143.CodeContainer = u11:createInstance('ScrollingFrame', {
                            Name = 'CodeContainer',
                            Parent = u143.Call,
                            ScrollBarImageTransparency = 0.75,
                            ScrollingDirection = Enum.ScrollingDirection.XY,
                            Active = true,
                            AnchorPoint = Vector2.new(0, 0.5),
                            BackgroundColor3 = Color3.fromRGB(23, 23, 23),
                            BorderSizePixel = 0,
                            Position = UDim2.new(0.079, 0, 0.5, 0),
                            Size = UDim2.new(0, 416, 0, 26),
                            HorizontalScrollBarInset = Enum.ScrollBarInset.Always,
                            ScrollBarThickness = 2.5,
                            VerticalScrollBarInset = Enum.ScrollBarInset.Always,
                        })
                        u143.CodeLabel = u11:createInstance('TextLabel', {
                            Name = 'CodeLabel',
                            Parent = u143.CodeContainer,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            BackgroundTransparency = 1,
                            Position = UDim2.new(0, 10, 0, 0),
                            Size = UDim2.new(0, 771, 0, 25),
                            Font = Enum.Font.Gotham,
                            Text = p141:gsub('\n', ' '),
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            TextSize = 12,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        })
                        u143.CodeContainer.CanvasSize = UDim2.new(0, u143.CodeLabel.AbsoluteSize.X + 18, 0, 0)
                        u11.guiConnections[#u11.guiConnections + 1] = u143.CodeLabel:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()
                            u143.CodeContainer.CanvasSize = UDim2.new(0, u143.CodeLabel.AbsoluteSize.X + 18, 0, 0)
                        end)

                        function u143.copy()
                            u7(p141)
                        end
                        function u143.replay()
                            if loadstring and p141 then
                                local v145, v146 = loadstring(p141)

                                if v145 then
                                    pcall(v145)
                                else
                                    warn('[UtopiaSpy] Replay Error: ' .. tostring(v146))
                                end
                            end
                        end
                        function u143.openDetail()
                            local _Frame = u11:createInstance('Frame', {
                                Name = 'DetailFrame',
                                Parent = u11.MainGui,
                                BackgroundColor3 = Color3.fromRGB(23, 23, 23),
                                Position = UDim2.new(0.5, -200, 0.5, -150),
                                Size = UDim2.new(0, 400, 0, 300),
                                ZIndex = 20,
                            })

                            u11:createInstance('UICorner', {
                                Parent = _Frame,
                                CornerRadius = UDim.new(0, 6),
                            })

                            local _TextButton = u11:createInstance('TextButton', {
                                Parent = _Frame,
                                BackgroundColor3 = Color3.fromRGB(222, 48, 48),
                                Text = 'Close',
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Position = UDim2.new(1, -80, 0, 5),
                                Size = UDim2.new(0, 70, 0, 20),
                                ZIndex = 21,
                            })

                            u11:createInstance('UICorner', {
                                Parent = _TextButton,
                                CornerRadius = UDim.new(0, 4),
                            })
                            _TextButton.MouseButton1Click:Connect(function()
                                _Frame:Destroy()
                            end)

                            local _ScrollingFrame = u11:createInstance('ScrollingFrame', {
                                Parent = _Frame,
                                BackgroundColor3 = Color3.fromRGB(38, 38, 38),
                                Position = UDim2.new(0, 10, 0, 35),
                                Size = UDim2.new(1, -20, 1, -85),
                                ScrollBarThickness = 6,
                                ZIndex = 21,
                            })

                            u11:createInstance('UICorner', {
                                Parent = _ScrollingFrame,
                                CornerRadius = UDim.new(0, 4),
                            })

                            local _TextBox = u11:createInstance('TextBox', {
                                Parent = _ScrollingFrame,
                                Text = u143.Code,
                                MultiLine = true,
                                ClearTextOnFocus = false,
                                TextEditable = true,
                                TextWrapped = true,
                                BackgroundTransparency = 1,
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                TextSize = 12,
                                Font = Enum.Font.Code,
                                Position = UDim2.new(0, 0, 0, 0),
                                Size = UDim2.new(1, -6, 0, 0),
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextYAlignment = Enum.TextYAlignment.Top,
                                ZIndex = 22,
                            })

                            local function v153()
                                local v151 = _ScrollingFrame.AbsoluteSize.X - 6
                                local v152 = u5.TextService:GetTextSize(_TextBox.Text, _TextBox.TextSize, _TextBox.Font, Vector2.new(v151, math.huge))

                                _TextBox.Size = UDim2.new(1, -6, 0, v152.Y)
                                _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, v152.Y)
                            end

                            v153()

                            local v154 = _TextBox

                            u11.guiConnections[#u11.guiConnections + 1] = _TextBox.GetPropertyChangedSignal(v154, 'Text'):Connect(v153)

                            local v155 = _ScrollingFrame

                            u11.guiConnections[#u11.guiConnections + 1] = _ScrollingFrame.GetPropertyChangedSignal(v155, 'AbsoluteSize'):Connect(v153)

                            local _Frame2 = u11:createInstance('Frame', {
                                Parent = _Frame,
                                Position = UDim2.new(0, 10, 1, -40),
                                Size = UDim2.new(1, -20, 0, 30),
                                BackgroundTransparency = 1,
                                ZIndex = 21,
                            })
                            local _TextButton2 = u11:createInstance('TextButton', {
                                Parent = _Frame2,
                                Text = 'Copy',
                                BackgroundColor3 = Color3.fromRGB(38, 38, 38),
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Size = UDim2.new(0.25, -5, 1, 0),
                                ZIndex = 22,
                            })

                            u11:createInstance('UICorner', {
                                Parent = _TextButton2,
                                CornerRadius = UDim.new(0, 4),
                            })
                            _TextButton2.MouseButton1Click:Connect(function()
                                u7(_TextBox.Text)
                            end)

                            local _TextButton3 = u11:createInstance('TextButton', {
                                Parent = _Frame2,
                                Text = 'Replay',
                                BackgroundColor3 = Color3.fromRGB(38, 38, 38),
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Position = UDim2.new(0.25, 0, 0, 0),
                                Size = UDim2.new(0.25, -5, 1, 0),
                                ZIndex = 22,
                            })

                            u11:createInstance('UICorner', {
                                Parent = _TextButton3,
                                CornerRadius = UDim.new(0, 4),
                            })
                            _TextButton3.MouseButton1Click:Connect(function()
                                local _Text = _TextBox.Text
                                local v160, v161 = loadstring(_Text)

                                if v160 then
                                    pcall(v160)
                                else
                                    warn('[UtopiaSpy] Replay Error: ' .. tostring(v161))
                                end
                            end)

                            local _TextButton4 = u11:createInstance('TextButton', {
                                Parent = _Frame2,
                                Text = 'Get Return',
                                BackgroundColor3 = Color3.fromRGB(38, 38, 38),
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Position = UDim2.new(0.5, 0, 0, 0),
                                Size = UDim2.new(0.25, -5, 1, 0),
                                ZIndex = 22,
                            })

                            u11:createInstance('UICorner', {
                                Parent = _TextButton4,
                                CornerRadius = UDim.new(0, 4),
                            })

                            local _TextButton5 = u11:createInstance('TextButton', {
                                Parent = _Frame2,
                                Text = 'Ignore',
                                BackgroundColor3 = Color3.fromRGB(38, 38, 38),
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Position = UDim2.new(0.75, 0, 0, 0),
                                Size = UDim2.new(0.25, -5, 1, 0),
                                ZIndex = 22,
                            })

                            u11:createInstance('UICorner', {
                                Parent = _TextButton5,
                                CornerRadius = UDim.new(0, 4),
                            })
                            _TextButton5.MouseButton1Click:Connect(function()
                                if table.find(u11.ignored, u176.Remote) then
                                    table.remove(u11.ignored, table.find(u11.ignored, u176.Remote))
                                else
                                    table.insert(u11.ignored, u176.Remote)
                                end

                                _Frame:Destroy()
                            end)

                            local _TextLabel = u11:createInstance('TextLabel', {
                                Parent = _Frame,
                                Position = UDim2.new(0, 10, 1, -70),
                                Size = UDim2.new(1, -20, 0, 30),
                                BackgroundTransparency = 1,
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Text = '',
                                TextWrapped = true,
                                ZIndex = 22,
                                TextSize = 12,
                                Font = Enum.Font.Code,
                            })

                            _TextButton4.MouseButton1Click:Connect(function()
                                local _Text2 = _TextBox.Text
                                local v166, v167 = loadstring(_Text2)

                                if v166 then
                                    local v168 = {
                                        pcall(v166),
                                    }

                                    if v168[1] then
                                        table.remove(v168, 1)

                                        local v169, v170, v171 = ipairs(v168)
                                        local v172 = ''

                                        while true do
                                            local v173

                                            v171, v173 = v169(v170, v171)

                                            if v171 == nil then
                                                break
                                            end

                                            v172 = v172 .. u11.get_real_value(v173) .. ', '
                                        end

                                        _TextLabel.Text = 'Return: ' .. v172:sub(1, -3)
                                    else
                                        local v174 = v168[1]

                                        _TextLabel.Text = 'Error: ' .. tostring(v174)
                                    end
                                else
                                    _TextLabel.Text = 'Compile Error: ' .. tostring(v167)
                                end
                            end)
                            u104(_Frame, _Frame)
                        end

                        u143.Call.MouseButton1Click:Connect(u143.openDetail)
                    end

                    table.insert(u176.Calls, 1, u143)

                    if #u176.Calls > 10 then
                        local v175 = table.remove(u176.Calls)

                        if v175.Call and v175.Call.Parent then
                            v175.Call:Destroy()
                        end
                    end
                end,
                Call = u11:createInstance('TextButton', {
                    Name = 'RemoteCall',
                    Text = '',
                    ClipsDescendants = false,
                    AutoButtonColor = false,
                    Parent = u114.Container,
                    AnchorPoint = Vector2.new(0.5, 0),
                    BackgroundColor3 = Color3.fromRGB(38, 38, 38),
                    Position = UDim2.new(0.000436, 0, 0, 0),
                    Size = UDim2.new(0.995000005, 0, 0, 36),
                }),
            }

            u176.UICorner = u11:createInstance('UICorner', {
                Parent = u176.Call,
                CornerRadius = UDim.new(0, 6),
            })
            u176.Icon = u11:createInstance('ImageLabel', {
                Name = 'Icon',
                Parent = u176.Call,
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 4, 0.5, 0),
                Size = UDim2.new(0, 23, 0, 22),
                Image = u11.assets[p138.ClassName],
            })
            u176.Name = u11:createInstance('TextLabel', {
                Name = 'Name',
                Parent = u176.Call,
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundTransparency = 1,
                Position = UDim2.new(0.0737449452, 0, 0.500000238, 0),
                Size = UDim2.new(0, 328, 0, 24),
                Font = Enum.Font.Gotham,
                Text = p138.Name,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 14,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
            })
            u176.SettingsButton = u11:createInstance('ImageButton', {
                Name = 'SettingsButton',
                Parent = u176.Call,
                ClipsDescendants = true,
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundTransparency = 1,
                Position = UDim2.new(0.939999998, 0, 0.5, 0),
                Size = UDim2.new(0, 26, 0, 26),
                Image = 'rbxassetid://2717396089',
                ImageColor3 = Color3.fromRGB(122, 122, 122),
                ScaleType = Enum.ScaleType.Fit,
            })
            u176.CallAmount = u11:createInstance('TextLabel', {
                Name = 'CallAmount',
                Parent = u176.Call,
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundTransparency = 1,
                Position = UDim2.new(0.768197536, 0, 0.500000238, 0),
                Size = UDim2.new(0, 78, 0, 24),
                Font = Enum.Font.Gotham,
                Text = 'x0',
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 14,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Right,
            })
            u176.OptionsContainer = u11:createInstance('Frame', {
                Name = 'OptionsContainer',
                Parent = u11.MainGui,
                ZIndex = 10,
                BackgroundColor3 = Color3.fromRGB(23, 23, 23),
                BorderSizePixel = 1,
                BorderColor3 = Color3.fromRGB(38, 38, 38),
                Position = UDim2.fromOffset(7, 15),
                Size = UDim2.new(0, 113, 0, 136),
                Visible = false,
            })
            u176.OptionsButtonContainer = u11:createInstance('Frame', {
                Name = 'OptionsButtonContainer',
                Parent = u176.OptionsContainer,
                ZIndex = 10,
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0.959999979, 0, 0, 0),
            })
            u176.OptionsUIListLayout = u11:createInstance('UIListLayout', {
                Parent = u176.OptionsButtonContainer,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            })
            u176.CopyButton = u11:createInstance('TextButton', {
                Name = 'CopyLast',
                Parent = u176.OptionsButtonContainer,
                ZIndex = 10,
                BackgroundColor3 = Color3.fromRGB(23, 23, 23),
                BorderSizePixel = 0,
                Position = UDim2.new(0.0967741907, 0, 0, 0),
                Size = UDim2.new(1, 0, 0, 25),
                Font = Enum.Font.Gotham,
                Text = 'Copy last call',
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 14,
                TextWrapped = true,
            })
            u176.Copy10Button = u11:createInstance('TextButton', {
                Name = 'Copy10',
                Parent = u176.OptionsButtonContainer,
                ZIndex = 10,
                BackgroundColor3 = Color3.fromRGB(23, 23, 23),
                BorderSizePixel = 0,
                Position = UDim2.new(0.0967741907, 0, 0, 0),
                Size = UDim2.new(1, 0, 0, 25),
                Font = Enum.Font.Gotham,
                Text = 'Copy last x10',
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 14,
                TextWrapped = true,
            })
            u176.CopyAllButton = u11:createInstance('TextButton', {
                Name = 'Copy10',
                Parent = u176.OptionsButtonContainer,
                ZIndex = 10,
                BackgroundColor3 = Color3.fromRGB(23, 23, 23),
                BorderSizePixel = 0,
                Position = UDim2.new(0.0967741907, 0, 0, 0),
                Size = UDim2.new(1, 0, 0, 25),
                Font = Enum.Font.Gotham,
                Text = 'Copy all',
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 14,
                TextWrapped = true,
            })
            u176.ReplayButton = u11:createInstance('TextButton', {
                Name = 'Replay',
                Parent = u176.OptionsButtonContainer,
                ZIndex = 10,
                BackgroundColor3 = Color3.fromRGB(23, 23, 23),
                BorderSizePixel = 0,
                Position = UDim2.new(0.0967741907, 0, 0, 0),
                Size = UDim2.new(1, 0, 0, 25),
                Font = Enum.Font.Gotham,
                Text = 'Replay',
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 14,
                TextWrapped = true,
            })
            u176.IgnoreButton = u11:createInstance('TextButton', {
                Name = 'Ignore',
                Parent = u176.OptionsButtonContainer,
                ZIndex = 10,
                BackgroundColor3 = Color3.fromRGB(23, 23, 23),
                BorderSizePixel = 0,
                Position = UDim2.new(0.0967741907, 0, 0, 0),
                Size = UDim2.new(1, 0, 0, 25),
                Font = Enum.Font.Gotham,
                Text = 'Ignore',
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 14,
                TextWrapped = true,
            })
            u176.BlockButton = u11:createInstance('TextButton', {
                Name = 'Block',
                Parent = u176.OptionsButtonContainer,
                ZIndex = 10,
                BackgroundColor3 = Color3.fromRGB(23, 23, 23),
                BorderSizePixel = 0,
                Position = UDim2.new(0.0967741907, 0, 0, 0),
                Size = UDim2.new(1, 0, 0, 25),
                Font = Enum.Font.Gotham,
                Text = 'Block',
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 14,
                TextWrapped = true,
            })
            u176.UICorner2 = u11:createInstance('UICorner', {
                Parent = u176.OptionsButtonContainer,
            })
            u176.ChildrenContainer = u11:createInstance('Frame', {
                Name = 'CallChildren',
                Parent = u114.Container,
                AutomaticSize = Enum.AutomaticSize.Y,
                Visible = false,
                AnchorPoint = Vector2.new(0.5, 0),
                BackgroundColor3 = Color3.fromRGB(38, 38, 38),
                BackgroundTransparency = 1,
                Position = UDim2.new(0.00436409656, 0, 0, 0),
                Size = UDim2.new(1, 0, -0.00600000005, 36),
            })
            u176.ChildrenUIListLayout = u11:createInstance('UIListLayout', {
                Parent = u176.ChildrenContainer,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 3),
            })
            u176.OptionsButtonContainer.Size = UDim2.new(0.959999979, 0, 0, u176.OptionsUIListLayout.AbsoluteContentSize.Y)

            function u176.openSettings()
                local v177 = next
                local v178 = u106
                local v179 = nil

                while true do
                    local v180

                    v179, v180 = v177(v178, v179)

                    if v179 == nil then
                        break
                    end

                    local v181 = next
                    local _Calls3 = v180.Calls
                    local v183 = nil

                    while true do
                        local v184

                        v183, v184 = v181(_Calls3, v183)

                        if v183 == nil then
                            break
                        end
                        if v184.OptionsContainer ~= u176.OptionsContainer and v184.OptionsContainer then
                            v184.OptionsContainer.Visible = false
                        end

                        local v185 = next
                        local _Calls4 = v184.Calls
                        local v187 = nil

                        while true do
                            local v188

                            v187, v188 = v185(_Calls4, v187)

                            if v187 == nil then
                                break
                            end
                            if v188.OptionsContainer ~= u176.OptionsContainer and v188.OptionsContainer then
                                v188.OptionsContainer.Visible = false
                            end
                        end
                    end
                end

                if not u176.OptionsContainer.Visible then
                    u176.OptionsContainer.Position = UDim2.new(0, u10.X, 0, u10.Y)
                end

                u176.OptionsContainer.Visible = not u176.OptionsContainer.Visible
            end
            function u176.copyLast()
                u176.OptionsContainer.Visible = false

                if u7 and u176.Calls[1] ~= nil then
                    u7(u176.Calls[1].Code)
                end
            end
            function u176.copyLast10()
                u176.OptionsContainer.Visible = false

                if u7 then
                    local v189 = next
                    local _Calls5 = u176.Calls
                    local v191 = nil
                    local v192 = ''

                    while true do
                        local v193

                        v191, v193 = v189(_Calls5, v191)

                        if v191 == nil then
                            break
                        end

                        v192 = v192 .. '\n--Call #' .. tostring(v191) .. ':\n' .. v193.Code .. '\n'
                    end

                    u7(v192)
                end
            end
            function u176.copyAll()
                u176.OptionsContainer.Visible = false

                if u7 then
                    local v194 = next
                    local _Calls6 = u176.Calls
                    local v196 = nil
                    local v197 = ''

                    while true do
                        local v198

                        v196, v198 = v194(_Calls6, v196)

                        if v196 == nil then
                            break
                        end

                        v197 = v197 .. '\n--Call #' .. tostring(v196) .. ':\n' .. v198.Code .. '\n'
                    end

                    u7(v197)
                end
            end
            function u176.replayLast()
                u176.OptionsContainer.Visible = false

                if loadstring and u176.Calls[1] ~= nil then
                    local _Code = u176.Calls[1].Code
                    local v200, v201 = loadstring(_Code)

                    if v200 then
                        pcall(v200)
                    else
                        warn('UtopiaSpy Replay Error: ' .. tostring(v201))
                    end
                end
            end
            function u176.Block()
                u176.OptionsContainer.Visible = false

                if table.find(u11.blocked, p138) then
                    table.remove(u11.blocked, table.find(u11.blocked, p138))

                    u176.BlockButton.Text = 'Block'
                else
                    u176.BlockButton.Text = 'Unblock'

                    table.insert(u11.blocked, p138)
                end
            end
            function u176.Ignore()
                u176.OptionsContainer.Visible = false

                if table.find(u11.ignored, p138) then
                    table.remove(u11.ignored, table.find(u11.ignored, p138))

                    u176.IgnoreButton.Text = 'Ignore'
                else
                    u176.IgnoreButton.Text = 'Unignore'

                    table.insert(u11.ignored, p138)
                end
            end
            function u176.Expand()
                if u11.saveCalls or u11.saveOnlyLastCall then
                    if u176.ChildrenContainer.Visible then
                        local v202 = next
                        local _Calls7 = u176.Calls
                        local v204 = nil

                        while true do
                            local v205

                            v204, v205 = v202(_Calls7, v204)

                            if v204 == nil then
                                break
                            end
                            if v205.OptionsContainer and v205.OptionsContainer.Visible then
                                v205.OptionsContainer.Visible = false
                            end
                        end
                    end

                    u176.ChildrenContainer.Visible = not u176.ChildrenContainer.Visible
                end
            end

            u176.Call.MouseButton2Click:Connect(u176.openSettings)
            u176.SettingsButton.MouseButton1Click:Connect(u176.openSettings)
            u176.CopyButton.MouseButton1Click:Connect(u176.copyLast)
            u176.Copy10Button.MouseButton1Click:Connect(u176.copyLast10)
            u176.CopyAllButton.MouseButton1Click:Connect(u176.copyAll)
            u176.ReplayButton.MouseButton1Click:Connect(u176.replayLast)
            u176.BlockButton.MouseButton1Click:Connect(u176.Block)
            u176.IgnoreButton.MouseButton1Click:Connect(u176.Ignore)
            u176.Call.MouseButton1Click:Connect(u176.Expand)

            u114.Calls[p138.Name] = u176

            u176.updateCall(p139)
            u114.Filter(u114.SearchBox.Text)

            return u176
        end

        u106[p113 .. 'CallContainer'] = u114

        return u114
    end

    local u206 = false

    u105.DiscordButton.MouseButton1Click:Connect(function()
        if not u206 then
            u7('https://discord.gg/ynuC57McxU')

            u206 = true
            u105.CopiedMessage.Visible = true

            local v207 = TweenInfo.new(0.3, Enum.EasingStyle.Linear)
            local v208 = u5.TweenService:Create(u105.CopiedMessage, v207, {TextTransparency = 0})
            local v209 = u5.TweenService:Create(u105.CopiedMessage, v207, {BackgroundTransparency = 0.2})

            v208:Play()
            v209:Play()
            v209.Completed:Wait()
            task.wait(2)

            local v210 = TweenInfo.new(0.5, Enum.EasingStyle.Linear)
            local v211 = u5.TweenService:Create(u105.CopiedMessage, v210, {TextTransparency = 1})
            local v212 = u5.TweenService:Create(u105.CopiedMessage, v210, {BackgroundTransparency = 1})

            v211:Play()
            v212:Play()
            v212.Completed:Wait()

            u105.CopiedMessage.Visible = false
            u206 = false
        end
    end)
    u105.Close.MouseButton1Click:Connect(u11.Destroy)
    u105.Minimize.MouseButton1Click:Connect(u11.Minimize)

    return u105
end

u11.UILibrary = u11:createUILibrary()

local u213 = {
    Outgoing = u11.UILibrary.createCallContainer('Outgoing'),
    Incoming = u11.UILibrary.createCallContainer('Incoming'),
}

if not v1 then
    u11.Minimize()
end

function u11.onEventFired(p214, p215, p216)
    local v217 = u11.convert_to_code(p214, p215, p216)

    u213.Outgoing.createCall(p214, v217)
end
function u11.onClientEventFired(p218, p219, p220)
    local v221 = u11.convert_to_code_client(p218, p219, p220)

    u213.Incoming.createCall(p218, v221)
end
function u11.hook()
    u13 = true
    u12 = hookmetamethod(game, '__namecall', newcclosure(function(p222, ...)
        local v223 = {...}
        local v224 = getnamecallmethod()

        getcallingscript()

        if u13 == true and (string.lower(v224) == 'invokeserver' or string.lower(v224) == 'fireserver') and ((string.find(p222.ClassName, 'Event') or string.find(p222.ClassName, 'Function')) and (p222 ~= u11.event and not (table.find(u11.ignored, p222) or table.find(u11.blacklistedNames, p222.Name)))) then
            if not checkcaller() and table.find(u11.blocked, p222) then
                return
            end

            u11.event.Fire(u11.event, p222, v223, v224, false)
        end

        return u12(p222, ...)
    end))

    local u225 = nil

    u225 = hookfunction(Instance.new('RemoteEvent').FireServer, function(p226, ...)
        local v227 = {...}

        if u13 and not table.find(u11.ignored, p226) then
            if not checkcaller() and table.find(u11.blocked, p226) then
                return
            end

            u11.event.Fire(u11.event, p226, v227, 'FireServer', false)
        end

        return u225(p226, ...)
    end)

    local u228 = nil

    u228 = hookfunction(Instance.new('RemoteFunction').InvokeServer, function(p229, ...)
        local v230 = {...}

        if u13 and not table.find(u11.ignored, p229) then
            if not checkcaller() and table.find(u11.blocked, p229) then
                return
            end

            u11.event.Fire(u11.event, p229, v230, 'InvokeServer', false)
        end

        return u228(p229, ...)
    end)

    local v231 = next
    local v232, v233 = game:GetDescendants()

    while true do
        local u234

        v233, u234 = v231(v232, v233)

        if v233 == nil then
            break
        end

        local _ClassName = u234.ClassName

        if _ClassName == 'RemoteEvent' then
            u11.Connections[#u11.Connections + 1] = u234.OnClientEvent:Connect(function(...)
                u11.event:Fire(u234, {...}, 'FireClient', true)
            end)
        end
        if u8 and _ClassName == 'RemoteFunction' then
            local v236 = getcallbackmember(u234, 'OnClientInvoke')
            local u237 = nil

            u237 = hookfunction(v236, newcclosure(function(...)
                if u13 then
                    u11.event:Fire(u234, {...}, 'InvokeClient', true)
                end

                return u237(...)
            end))

            u234:GetPropertyChangedSignal('OnClientInvoke'):Connect(function()
                local v238 = getcallbackmember(u234, 'OnClientInvoke')
                local u239 = nil

                u239 = hookfunction(v238, newcclosure(function(...)
                    if u13 then
                        u11.event:Fire(u234, {...}, 'InvokeClient', true)
                    end

                    return u239(...)
                end))
            end)
        end
    end

    u11.Connections[#u11.Connections + 1] = game.DescendantAdded:Connect(function(p240)
        local _ClassName2 = p240.ClassName

        if _ClassName2 == 'RemoteEvent' then
            u11.Connections[#u11.Connections + 1] = p240.OnClientEvent:Connect(function(...)
                u11.event:Fire(p240, {...}, 'FireClient', true)
            end)
        end
        if u8 and _ClassName2 == 'RemoteFunction' then
            local v242 = getcallbackmember(p240, 'OnClientInvoke')
            local u243 = nil

            u243 = hookfunction(v242, newcclosure(function(...)
                if u13 then
                    u11.event:Fire(p240, {...}, 'InvokeClient', true)
                end

                return u243(...)
            end))

            p240:GetPropertyChangedSignal('OnClientInvoke'):Connect(function()
                local v244 = getcallbackmember(p240, 'OnClientInvoke')
                local u245 = nil

                u245 = hookfunction(v244, newcclosure(function(...)
                    if u13 then
                        u11.event:Fire(p240, {...}, 'InvokeClient', true)
                    end

                    return u245(...)
                end))
            end)
        end
    end)

    u11.event.Event:Connect(function(p246, p247, p248, p249)
        if p249 then
            u11.onClientEventFired(p246, p247, p248)
        else
            u11.onEventFired(p246, p247, p248)
        end
    end)
end
function u11.unhook()
    u13 = false

    local v250 = next
    local _Connections = u11.Connections
    local v252 = nil

    while true do
        local v253

        v252, v253 = v250(_Connections, v252)

        if v252 == nil then
            break
        end

        v253:Disconnect()

        u11.Connections[v252] = nil
    end
end

u11.hook()
print('Started UtopiaSpy in', tostring(tick() - v3) .. 's')

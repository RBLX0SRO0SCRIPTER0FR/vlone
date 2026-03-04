
if getgenv().Mainloop then
    if game.CoreGui:FindFirstChild('Farm') then
        game.CoreGui.Farm:Destroy()
    end

    getgenv().Mainloop = false

    wait(0.8)
end

getupvalues = getupvalues or debug.getupvalues
setupvalue = setupvalue or debug.setupvalue

if not (getrawmetatable and (getupvalues and (setupvalue and (request and (getreg or debug.getregistry))))) then
    workspace.MessageService.Dialog.Dialog:Fire('Error', "Your Exploit Doesn't Support This Script", 'Ok', 'Bruh', true, true)
    wait(5)
    h:Destroy()

    return
end

workspace.MessageService.Dialog.Dialog:Fire('Note', 'Auto Collect cash payout is patched,\nPlease use autoclicker instead', 'Ok', 'Stfu', true, true)

local u1 = {
    refill_at = 30,
    refill_end = 90,
    stay_in_kitchen = true,
}
local u2 = true
local u3 = true
local u4 = true
local u5 = true
local u6 = true

if readfile then
    pcall(function()
        local v7 = game:GetService('HttpService'):JSONDecode(readfile('PizzaFarm.txt'))
        local v8, v9, v10 = pairs(v7)
        local v11 = false

        while true do
            local v12

            v10, v12 = v8(v9, v10)

            if v10 == nil then
                break
            end
            if u1[v10] == nil then
                v7[v10] = nil
                v11 = true
            end
        end

        local v13, v14, v15 = pairs(u1)

        while true do
            local v16

            v15, v16 = v13(v14, v15)

            if v15 == nil then
                break
            end
            if v7[v15] == nil then
                v7[v15] = v16
                v11 = true
            end
        end

        if v11 then
            warn('Settings overwritten')
            writefile('PizzaFarm.txt', game:GetService('HttpService'):JSONEncode(v7))
        end

        u1 = v7
    end)
end
if getconnections then
    local v17 = next
    local v18, v19 = getconnections(game:GetService('ScriptContext').Error)

    while true do
        local v20

        v19, v20 = v17(v18, v19)

        if v19 == nil then
            break
        end

        v20:Disable()
    end
end

local _LocalPlayer = cloneref(game:GetService('Players')).LocalPlayer
local _FindFirstChild = game.FindFirstChild
local u23 = Random.new()
local v24 = (getreg or debug.getregistry)()
local u25 = nil
local u26 = nil
local u27 = nil

for v28 = 1, #v24 do
    local v29 = v24[v28]

    if type(v29) ~= 'function' or tostring(getfenv(v29).script) ~= 'Paycheck' then
        if type(v29) == 'table' then
            if rawget(v29, 'FireServer') then
                if rawget(v29, 'BindEvents') then
                    u27 = v29
                end
            end
        end
    else
        local v30 = next
        local v31, v32 = getupvalues(v29)

        while true do
            local v33

            v32, v33 = v30(v31, v32)

            if v32 == nil then
                break
            end
            if tostring(v33) == 'CashOut' then
                setupvalue(v29, v32, {
                    MouseButton1Click = {
                        wait = function() end,
                        Wait = function() end,
                    },
                })

                break
            end
        end
    end
end

local v34 = getrawmetatable(game)

if setreadonly then
    setreadonly(v34, false)
elseif make_writeable then
    make_writeable(v34)
end

local ___newindex = v34.__newindex

if newcclosure then
    v34.__newindex = newcclosure(function(p36, _, _)
        local _ = p36 ~= workspace.CurrentCamera or tostring(getfenv(2).script) ~= 'LocalMain'
    end)
else
    function v34.__newindex(p37, _, _)
        local _ = p37 ~= workspace.CurrentCamera or tostring(getfenv(2).script) ~= 'LocalMain'
    end
end

workspace.Main.RealignCamera.RealignCamera:Destroy()

Instance.new('BindableEvent', workspace.Main.RealignCamera).Name = 'RealignCamera'

assert(u27, 'failed to find network')

function Create(p38, p39, p40)
    local v41 = Instance.new(p38)
    local v42 = next
    local v43 = nil

    while true do
        local v44

        v43, v44 = v42(p40, v43)

        if v43 == nil then
            break
        end

        v41[v43] = v44
    end

    v41.Parent = p39

    return v41
end

gui = Create('ScreenGui', game.CoreGui, {
    Name = 'Farm',
    ZIndexBehavior = 'Sibling',
})
main = Create('Frame', gui, {
    Name = 'main',
    Draggable = true,
    Active = true,
    Size = UDim2.new(0, 350, 0, 100),
    Position = UDim2.new(0.335, 0, 0.02, 0),
    BackgroundColor3 = Color3.new(0.098, 0.098, 0.098),
})
topbar = Create('Frame', main, {
    Name = 'topbar',
    Size = UDim2.new(1, 0, 0.15, 0),
    BackgroundColor3 = Color3.new(0.255, 0.255, 0.255),
})
closeBtn = Create('TextButton', topbar, {
    Name = 'closeBtn',
    TextWrapped = true,
    Size = UDim2.new(0.03, 0, 1, 0),
    TextColor3 = Color3.new(1, 1, 1),
    Text = 'X',
    BackgroundTransparency = 1,
    Font = 'GothamSemibold',
    Position = UDim2.new(0.96, 0, 0, 0),
    TextSize = 14,
    TextScaled = true,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
titleLbl = Create('TextLabel', topbar, {
    Name = 'titleLbl',
    TextWrapped = true,
    Size = UDim2.new(0.5, 0, 1, 0),
    Text = 'Pizza Factory',
    TextSize = 14,
    Font = 'GothamSemibold',
    BackgroundTransparency = 1,
    Position = UDim2.new(0.25, 0, 0, 0),
    TextColor3 = Color3.new(1, 1, 1),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
saveBtn = Create('ImageButton', topbar, {
    Name = 'saveBtn',
    Image = 'rbxassetid://55687833',
    Size = UDim2.new(0.05, 0, 1, 0),
    Position = UDim2.new(0.01, 0, 0, 0),
    BackgroundTransparency = 1,
    BackgroundColor3 = Color3.new(),
    Visible = writefile ~= nil,
})
settings_1 = Create('Frame', main, {
    Name = 'settings',
    BackgroundTransparency = 1,
    Size = UDim2.new(0.97, 0, 0.75, 0),
    Position = UDim2.new(0.025, 0, 0.2, 0),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
Layout = Create('UIGridLayout', settings_1, {
    VerticalAlignment = 'Center',
    SortOrder = 'LayoutOrder',
    HorizontalAlignment = 'Center',
    CellPadding = UDim2.new(0.01, 0, 0.1, 0),
    CellSize = UDim2.new(0.325, 0, 0.26, 0),
})
cashier = Create('Frame', settings_1, {
    Name = 'cashier',
    LayoutOrder = 4,
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 100, 0, 100),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
Label = Create('TextLabel', cashier, {
    TextWrapped = true,
    Size = UDim2.new(0.6, 0, 1, 0),
    Text = 'Cashier',
    TextSize = 14,
    TextXAlignment = 'Left',
    Font = 'SourceSans',
    BackgroundTransparency = 1,
    Position = UDim2.new(0.4, 0, 0, 0),
    TextColor3 = Color3.new(1, 1, 1),
    TextScaled = true,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
cashierBtn = Create('ImageButton', cashier, {
    Name = 'cashierBtn',
    ImageTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.new(0.38, 0, 1, 0),
    BackgroundColor3 = Color3.new(0.392, 0.392, 0.392),
})
cashierSlider = Create('Frame', cashierBtn, {
    Name = 'slider',
    Size = UDim2.new(0.5, -4, 1, -4),
    Position = UDim2.new(u2 and 0.5 or 0, 2, 0, 2),
    BorderSizePixel = 0,
    BackgroundColor3 = Color3.new(0.784, 0.784, 0.784),
})
kitchen = Create('Frame', settings_1, {
    Name = 'kitchen',
    LayoutOrder = 9,
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 100, 0, 100),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
Label_2 = Create('TextLabel', kitchen, {
    TextWrapped = true,
    Size = UDim2.new(0.6, 0, 1, 0),
    Text = 'Anti Idle:',
    TextSize = 14,
    TextXAlignment = 'Right',
    Font = 'SourceSans',
    BackgroundTransparency = 1,
    TextColor3 = Color3.new(1, 1, 1),
    TextScaled = true,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
kitchenBtn = Create('TextButton', kitchen, {
    Name = 'kitchenBtn',
    TextWrapped = true,
    Size = UDim2.new(0.25, 0, 1, 0),
    TextColor3 = Color3.new(),
    Text = u1.stay_in_kitchen and 'X' or '',
    Font = 'GothamBold',
    Position = UDim2.new(0.62, 0, 0, 0),
    TextSize = 35,
    TextScaled = true,
    BackgroundColor3 = Color3.new(0.784, 0.784, 0.784),
})
refillEnd = Create('Frame', settings_1, {
    Name = 'refillEnd',
    LayoutOrder = 8,
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 100, 0, 100),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
refillEndBox = Create('TextBox', refillEnd, {
    Name = 'refillEndBox',
    TextWrapped = true,
    Size = UDim2.new(0.25, 0, 1, 0),
    Text = tostring(u1.refill_end),
    TextSize = 50,
    TextColor3 = Color3.new(),
    Font = 'Code',
    Position = UDim2.new(0.62, 0, 0, 0),
    TextScaled = true,
    BackgroundColor3 = Color3.new(0.784, 0.784, 0.784),
})
Label_3 = Create('TextLabel', refillEnd, {
    TextWrapped = true,
    Size = UDim2.new(0.6, 0, 1, 0),
    Text = 'Refill End:',
    TextSize = 14,
    TextXAlignment = 'Right',
    Font = 'SourceSans',
    BackgroundTransparency = 1,
    TextColor3 = Color3.new(1, 1, 1),
    TextScaled = true,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
refillAt = Create('Frame', settings_1, {
    Name = 'refillAt',
    LayoutOrder = 7,
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 100, 0, 100),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
Label_4 = Create('TextLabel', refillAt, {
    TextWrapped = true,
    Size = UDim2.new(0.5, 0, 1, 0),
    Text = 'Refill At:',
    TextSize = 14,
    TextXAlignment = 'Right',
    Font = 'SourceSans',
    BackgroundTransparency = 1,
    TextColor3 = Color3.new(1, 1, 1),
    TextScaled = true,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
refillAtBox = Create('TextBox', refillAt, {
    Name = 'refillAtBox',
    TextWrapped = true,
    Size = UDim2.new(0.25, 0, 1, 0),
    Text = tostring(u1.refill_at),
    TextSize = 50,
    TextColor3 = Color3.new(),
    Font = 'Code',
    Position = UDim2.new(0.52, 0, 0, 0),
    TextScaled = true,
    BackgroundColor3 = Color3.new(0.784, 0.784, 0.784),
})
supplier = Create('Frame', settings_1, {
    Name = 'supplier',
    LayoutOrder = 6,
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 100, 0, 100),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
Label_5 = Create('TextLabel', supplier, {
    TextWrapped = true,
    Size = UDim2.new(0.6, 0, 1, 0),
    Text = 'Supplier',
    TextSize = 14,
    TextXAlignment = 'Left',
    Font = 'SourceSans',
    BackgroundTransparency = 1,
    Position = UDim2.new(0.4, 0, 0, 0),
    TextColor3 = Color3.new(1, 1, 1),
    TextScaled = true,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
supplierBtn = Create('ImageButton', supplier, {
    Name = 'supplierBtn',
    ImageTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.new(0.38, 0, 1, 0),
    BackgroundColor3 = Color3.new(0.392, 0.392, 0.392),
})
supplierSlider = Create('Frame', supplierBtn, {
    Name = 'slider',
    Size = UDim2.new(0.5, -4, 1, -4),
    Position = UDim2.new(u5 and 0.5 or 0, 2, 0, 2),
    BorderSizePixel = 0,
    BackgroundColor3 = Color3.new(0.784, 0.784, 0.784),
})
delivery = Create('Frame', settings_1, {
    Name = 'delivery',
    LayoutOrder = 5,
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 100, 0, 100),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
Label_6 = Create('TextLabel', delivery, {
    TextWrapped = true,
    Size = UDim2.new(0.6, 0, 1, 0),
    Text = 'Delivery',
    TextSize = 14,
    TextXAlignment = 'Left',
    Font = 'SourceSans',
    BackgroundTransparency = 1,
    Position = UDim2.new(0.4, 0, 0, 0),
    TextColor3 = Color3.new(1, 1, 1),
    TextScaled = true,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
deliveryBtn = Create('ImageButton', delivery, {
    Name = 'deliveryBtn',
    ImageTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.new(0.38, 0, 1, 0),
    BackgroundColor3 = Color3.new(0.392, 0.392, 0.392),
})
deliverySlider = Create('Frame', deliveryBtn, {
    Name = 'slider',
    Size = UDim2.new(0.5, -4, 1, -4),
    Position = UDim2.new(u6 and 0.5 or 0, 2, 0, 2),
    BorderSizePixel = 0,
    BackgroundColor3 = Color3.new(0.784, 0.784, 0.784),
})
boxer = Create('Frame', settings_1, {
    Name = 'boxer',
    LayoutOrder = 2,
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 100, 0, 100),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
boxerLbl = Create('TextLabel', boxer, {
    TextWrapped = true,
    Size = UDim2.new(0.6, 0, 1, 0),
    Text = 'Boxer',
    TextSize = 14,
    TextXAlignment = 'Left',
    Font = 'SourceSans',
    BackgroundTransparency = 1,
    Position = UDim2.new(0.4, 0, 0, 0),
    TextColor3 = Color3.new(1, 1, 1),
    TextScaled = true,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
boxerBtn = Create('ImageButton', boxer, {
    Name = 'boxerBtn',
    ImageTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.new(0.38, 0, 1, 0),
    BackgroundColor3 = Color3.new(0.392, 0.392, 0.392),
})
boxerSlider = Create('Frame', boxerBtn, {
    Name = 'slider',
    Size = UDim2.new(0.5, -4, 1, -4),
    Position = UDim2.new(u3 and 0.5 or 0, 2, 0, 2),
    BorderSizePixel = 0,
    BackgroundColor3 = Color3.new(0.784, 0.784, 0.784),
})
cook = Create('Frame', settings_1, {
    Name = 'cook',
    LayoutOrder = 3,
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 100, 0, 100),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
cookLbl = Create('TextLabel', cook, {
    TextWrapped = true,
    Size = UDim2.new(0.6, 0, 1, 0),
    Text = 'Cook',
    TextSize = 14,
    TextXAlignment = 'Left',
    Font = 'SourceSans',
    BackgroundTransparency = 1,
    Position = UDim2.new(0.4, 0, 0, 0),
    TextColor3 = Color3.new(1, 1, 1),
    TextScaled = true,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
cookBtn = Create('ImageButton', cook, {
    Name = 'cookBtn',
    ImageTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.new(0.38, 0, 1, 0),
    BackgroundColor3 = Color3.new(0.392, 0.392, 0.392),
})
cookSlider = Create('Frame', cookBtn, {
    Name = 'slider',
    Size = UDim2.new(0.5, -4, 1, -4),
    Position = UDim2.new(u4 and 0.5 or 0, 2, 0, 2),
    BorderSizePixel = 0,
    BackgroundColor3 = Color3.new(0.784, 0.784, 0.784),
})
toggleAll = Create('Frame', settings_1, {
    Name = 'toggleAll',
    LayoutOrder = 1,
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 100, 0, 100),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
switch = Create('Frame', toggleAll, {
    Name = 'switch',
    BackgroundTransparency = 1,
    Size = UDim2.new(0.75, 0, 1, 0),
    BackgroundColor3 = Color3.new(1, 1, 1),
})
allOffBtn = Create('ImageButton', switch, {
    Name = 'allOffBtn',
    ImageTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.new(0.5, 0, 1, 0),
    BackgroundColor3 = Color3.new(0.235, 0.235, 0.235),
})
allOnBtn = Create('ImageButton', switch, {
    Name = 'allOnBtn',
    ImageTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.new(0.5, 0, 1, 0),
    Position = UDim2.new(0.5, 0, 0, 0),
    BackgroundColor3 = Color3.new(0.333, 0.333, 0.333),
})
toggleAllSlider = Create('Frame', switch, {
    Name = 'slider',
    Size = UDim2.new(0.1, 0, 1, 4),
    Position = UDim2.new(0.45, 0, 0, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = Color3.new(0.784, 0.784, 0.784),
})
messageLbl = Create('TextLabel', topbar, {
    Name = 'messageLbl',
    Size = UDim2.new(0.5, 0, 1, 0),
    Text = 'Saved.',
    TextSize = 14,
    Font = 'GothamSemibold',
    BackgroundTransparency = 1,
    Position = UDim2.new(0.07, 0, 0, 0),
    TextColor3 = Color3.new(1, 1, 1),
    Visible = false,
    TextXAlignment = 'Left',
})
camframe = Create('Frame', gui, {
    Name = 'camframe',
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 120, 0, 40),
    Position = UDim2.new(0.5, -320, 0, -38),
    BackgroundColor3 = Color3.new(0.118, 0.118, 0.118),
})
rightCamBtn = Create('ImageButton', camframe, {
    Name = 'rightCamBtn',
    Image = 'rbxassetid://7733911731',
    Size = UDim2.new(0.333, 0, 1, 0),
    Rotation = 180,
    Position = UDim2.new(0.666, 0, 0, 0),
    BackgroundTransparency = 1,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
leftCamBtn = Create('ImageButton', camframe, {
    Name = 'leftCamBtn',
    Image = 'rbxassetid://7733911731',
    Size = UDim2.new(0.333, 0, 1, 0),
    BackgroundTransparency = 1,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
centerCamBtn = Create('ImageButton', camframe, {
    Name = 'centerCamBtn',
    Image = 'rbxassetid://7733708692',
    Size = UDim2.new(0.333, 0, 1, 0),
    Position = UDim2.new(0.333, 0, 0, 0),
    BackgroundTransparency = 1,
    BackgroundColor3 = Color3.new(1, 1, 1),
})
creditLbl = Create('TextLabel', main, {
    Position = UDim2.new(0, 0, 1, 5),
    Size = UDim2.new(0, 100, 0, 15),
    BackgroundTransparency = 1,
    TextColor3 = Color3.new(1, 1, 1),
    Text = 'Edited By 7sone',
    TextScaled = true,
    TextStrokeTransparency = 0.8,
})

game.StarterGui:SetCore('SendNotification', {
    Title = 'Welcome',
    Text = 'By: Sirekilla\nFixed By: 7sone',
    Duration = 10,
    Button1 = 'Thanks',
    Button2 = 'Fuck You',
    Icon = 'rbxassetid://18744349204',
})

local u45 = cloneref(game:GetService('VirtualUser'))

game.Players.LocalPlayer.Idled:Connect(function()
    if stay_in_kitchen then
        u45:CaptureController()
        u45:ClickButton2(Vector2.new())
    end
end)

local function u47(p46)
    if p46 == nil then
        u2 = not u2
    else
        u2 = p46
    end

    cashierSlider:TweenPosition(UDim2.new(u2 and 0.5 or 0, 2, 0, 2), nil, 'Sine', 0.1, true)
end
local function u49(p48)
    if p48 == nil then
        u4 = not u4
    else
        u4 = p48
    end

    cookSlider:TweenPosition(UDim2.new(u4 and 0.5 or 0, 2, 0, 2), nil, 'Sine', 0.1, true)
end
local function u51(p50)
    if p50 == nil then
        u3 = not u3
    else
        u3 = p50
    end

    boxerSlider:TweenPosition(UDim2.new(u3 and 0.5 or 0, 2, 0, 2), nil, 'Sine', 0.1, true)
end
local function u53(p52)
    if p52 == nil then
        u6 = not u6
    else
        u6 = p52
    end

    deliverySlider:TweenPosition(UDim2.new(u6 and 0.5 or 0, 2, 0, 2), nil, 'Sine', 0.1, true)
end
local function u55(p54)
    if p54 == nil then
        u5 = not u5
    else
        u5 = p54
    end

    supplierSlider:TweenPosition(UDim2.new(u5 and 0.5 or 0, 2, 0, 2), nil, 'Sine', 0.1, true)
end

cashierBtn.MouseButton1Click:Connect(u47)
cookBtn.MouseButton1Click:Connect(u49)
boxerBtn.MouseButton1Click:Connect(u51)
deliveryBtn.MouseButton1Click:Connect(u53)
supplierBtn.MouseButton1Click:Connect(u55)
allOffBtn.InputBegan:Connect(function()
    if game:GetService('UserInputService'):IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
        u47(false)
        u49(false)
        u51(false)
        u53(false)
        u55(false)
        toggleAllSlider:TweenPosition(UDim2.new(0, 0, 0, -2), nil, 'Sine', 0.1, true)
        wait(1)

        if toggleAllSlider.Position.X.Scale < 0.01 then
            toggleAllSlider:TweenPosition(UDim2.new(0.45, 0, 0, -2), nil, 'Sine', 0.1, true)
        end
    end
end)
allOnBtn.InputBegan:Connect(function()
    if game:GetService('UserInputService'):IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
        u47(true)
        u49(true)
        u51(true)
        u53(true)
        u55(true)
        toggleAllSlider:TweenPosition(UDim2.new(0.9, 0, 0, -2), nil, 'Sine', 0.1, true)
        wait(1)

        if toggleAllSlider.Position.X.Scale > 0.88 then
            toggleAllSlider:TweenPosition(UDim2.new(0.45, 0, 0, -2), nil, 'Sine', 0.1, true)
        end
    end
end)
kitchenBtn.MouseButton1Click:Connect(function()
    u1.stay_in_kitchen = not u1.stay_in_kitchen
    kitchenBtn.Text = u1.stay_in_kitchen and 'X' or ''
end)

local _Text = refillAtBox.Text

refillAtBox:GetPropertyChangedSignal('Text'):Connect(function()
    if #refillAtBox.Text > 2 or refillAtBox.Text:match('%D') then
        refillAtBox.Text = _Text
    end

    _Text = refillAtBox.Text
end)
refillAtBox.FocusLost:Connect(function()
    if tonumber(refillAtBox.Text) then
        u1.refill_at = tonumber(refillAtBox.Text)
    end

    refillAtBox.Text = tostring(u1.refill_at)
end)

local _Text2 = refillEndBox.Text

refillEndBox:GetPropertyChangedSignal('Text'):Connect(function()
    if #refillEndBox.Text > 2 or refillEndBox.Text:match('%D') then
        refillEndBox.Text = _Text2
    end

    _Text2 = refillEndBox.Text
end)
refillEndBox.FocusLost:Connect(function()
    if tonumber(refillEndBox.Text) then
        u1.refill_end = tonumber(refillEndBox.Text)
    end

    refillEndBox.Text = tostring(u1.refill_end)
end)
closeBtn.MouseButton1Click:Connect(function()
    gui:Destroy()

    getgenv().Mainloop = false
end)
closeBtn.MouseEnter:Connect(function()
    closeBtn.TextColor3 = Color3.new(0.9, 0, 0)
end)
closeBtn.MouseLeave:Connect(function()
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
end)
saveBtn.MouseButton1Click:Connect(function()
    if writefile and messageLbl.Visible == false then
        writefile('PizzaFarm.txt', game:GetService('HttpService'):JSONEncode(u1))

        messageLbl.Visible = true

        wait(2)

        messageLbl.Visible = false
    end
end)

local u58 = {
    CFrame.new(23, 14, 65, 0.629, 0.386, -0.674, 0, 0.867, 0.497, 0.777, -0.313, 0.545),
    CFrame.new(39, 15, 83, -0.571, 0.392, -0.72, 0, 0.878, 0.478, 0.82, 0.273, -0.502),
    CFrame.new(40, 20, -38, -0.801, -0.229, 0.552, 0, 0.923, 0.384, -0.598, 0.307, -0.739),
    CFrame.new(51, 15, -25, -0.707, 0.338, -0.62, 0, 0.878, 0.478, 0.707, 0.338, -0.62),
    CFrame.new(47, 12, 21, 0.026, 0.323, -0.945, 0, 0.946, 0.323, 0.999, -0.008, 0.024),
}
local u59 = 0

centerCamBtn.MouseButton1Click:Connect(function()
    u59 = 0
    workspace.CurrentCamera.CameraType = 'Custom'
end)
leftCamBtn.MouseButton1Click:Connect(function()
    u59 = u59 - 1

    if u59 < 0 then
        u59 = #u58
    end
    if u59 ~= 0 then
        local v60 = u58[u59]

        workspace.CurrentCamera.CameraType = 'Scriptable'

        workspace.CurrentCamera:Interpolate(v60, v60 + v60.lookVector * 10, 0.5)
    else
        workspace.CurrentCamera.CameraType = 'Custom'
    end
end)
rightCamBtn.MouseButton1Click:Connect(function()
    u59 = u59 + 1

    if u59 <= #u58 then
        local v61 = u58[u59]

        workspace.CurrentCamera.CameraType = 'Scriptable'

        workspace.CurrentCamera:Interpolate(v61, v61 + v61.lookVector * 10, 0.5)
    else
        u59 = 0
        workspace.CurrentCamera.CameraType = 'Custom'
    end
end)

local u62 = {
    TomatoSauce = 99,
    Cheese = 99,
    Sausage = 99,
    Pepperoni = 99,
    Dough = 99,
    Box = 99,
    Dew = 99,
}
local v63, v64, v65 = pairs(u62)

while true do
    local u66 = v63(v64, v65)

    if u66 == nil then
        break
    end

    v65 = u66

    local _Counter = workspace.SupplyCounters.Model[u66 == 'Dew' and 'CounterMountainDew' or 'Counter' .. u66].a.SG.Counter

    u62[u66] = tonumber(_Counter.Text)

    _Counter.Changed:Connect(function()
        u62[u66] = tonumber(_Counter.Text)
    end)
end

local function v71()
    local v68 = workspace.Customers:GetChildren()

    for v69 = 1, #v68 do
        local v70 = v68[v69]

        if _FindFirstChild(v70, 'Head') then
            if _FindFirstChild(v70, 'Humanoid') then
                if v70.Head.CFrame.Z < 102 then
                    if _FindFirstChild(v70.Head, 'Dialog') then
                        if _FindFirstChild(v70.Head.Dialog, 'Correct') then
                            if v70.Humanoid.SeatPart and v70.Humanoid.SeatPart.Anchored then
                                return v70
                            end
                            if v70.Humanoid.SeatPart == nil then
                                if (v70.Head.Velocity.Z ^ 2) ^ 0.5 < 0.0001 then
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end

local v72 = 0
local v73 = 0

local function v80()
    local v74 = workspace.AllBox:GetChildren()
    local v75 = nil
    local v76 = nil
    local v77 = nil

    for v78 = 1, #v74 do
        local v79 = v74[v78]

        if _FindFirstChild(v79, 'HasPizzaInside') or _FindFirstChild(v79, 'Pizza') then
            if v75 == nil and (v79.Name == 'BoxClosed' and (v79.Anchored == false and not v79.HasPizzaInside.Value)) then
                v75 = v79
                v79 = v77
            elseif v76 == nil and (v79.Name == 'BoxOpen' and (v79.Anchored == false and not v79.Pizza.Value)) then
                v76 = v79
                v79 = v77
            elseif (v77 ~= nil or (v79.Name ~= 'BoxOpen' or not v79.Pizza.Value)) and (v79.Name ~= 'BoxClosed' or not v79.HasPizzaInside.Value) then
                v79 = v77
            end
            if v75 then
                if v76 then
                    if v79 then
                        return v75, v76, v79
                    end

                    v77 = v79
                else
                    v77 = v79
                end
            else
                v77 = v79
            end
        end
    end

    return v75, v76, v77
end
local function v86()
    local v81 = workspace.BoxingRoom:GetChildren()
    local v82 = nil
    local v83 = nil

    for v84 = 1, #v81 do
        local v85 = v81[v84]

        if not v85.Anchored then
            if v82 == nil and v85.Name == 'Pizza' then
                v82 = v85
                v85 = v83
            elseif v83 == nil then
                if v85.Name ~= 'Dew' then
                    v85 = v83
                end
            else
                v85 = v83
            end
            if v82 then
                if v85 then
                    return v82, v85
                end

                v83 = v85
            else
                v83 = v85
            end
        end
    end

    return v82, v83
end

local u87 = {
    ['3540529228'] = 'Cheese',
    ['3540530535'] = 'Sausage',
    ['3540529917'] = 'Pepperoni',
    ['2512571151'] = 'Dew',
    ['2512441325'] = 'Dew',
}
local u88 = {
    Cheese = 0,
    Sausage = 0,
    Pepperoni = 0,
    Dew = 0,
}

local function v98()
    local v89, v90, v91 = pairs(u88)
    local v92 = {}
    local v93 = {}

    while true do
        local v94

        v91, v94 = v89(v90, v91)

        if v91 == nil then
            break
        end

        v92[v91] = v94
    end

    local v95 = workspace.Orders:GetChildren()

    for v96 = 1, #v95 do
        local v97 = u87[v95[v96].SG.ImageLabel.Image:match('%d+$')]

        if v97 then
            if v92[v97] <= 0 then
                if v97 == 'Dew' and #workspace.AllMountainDew:GetChildren() > 0 then
                    v93[#v93 + 1] = v97
                elseif u62[v97] > 0 then
                    if u62.TomatoSauce > 0 then
                        if u62.Cheese > 0 then
                        end
                    end
                end
            else
                v92[v97] = v92[v97] - 1
            end
        end
    end

    return v93
end

local v99, v100, v101 = ipairs(workspace.SupplyButtons:GetChildren())
local u102 = u88
local u103 = {}
local u104 = {
    ['Dark orange'] = 'Sausage',
    ['Bright blue'] = 'Pepperoni',
    ['Bright yellow'] = 'Cheese',
    ['Bright red'] = 'TomatoSauce',
    ['Dark green'] = 'Dew',
    ['Brick yellow'] = 'Dough',
    ['Light stone grey'] = 'Box',
    ['Really black'] = 'Dew',
}
local v105 = 0

local function v109(p106)
    local v107 = workspace.AllDough:GetChildren()

    for v108 = 1, #v107 do
        if (v107[v108].Position - p106).magnitude < 1.5 then
            return v107[v108]
        end
    end
end
local function v111(p110)
    return p110.IsOpen.Value == true and (p110.Door.Meter.RotVelocity.Z ^ 2) ^ 0.5 < 0.0001
end
local function v123(p112)
    local v113 = workspace.AllDough:GetChildren()
    local v114 = nil
    local v115 = nil
    local v116 = nil
    local v117 = nil

    for v118 = #v113, 2, -1 do
        local v119 = u23:NextInteger(1, v118)
        local v120 = v113[v118]

        v113[v118] = v113[v119]
        v113[v119] = v120
    end
    for v121 = 1, #v113 do
        local v122 = v113[v121]

        if v122.Anchored == false then
            if #v122:GetChildren() > 9 then
                if v122.IsBurned.Value or (v122.HasBugs.Value or (v122.Cold.Value or v122.BrickColor.Name == 'Bright orange' and _FindFirstChild(v122, 'XBillboard'))) then
                    if v114 == nil then
                        if v122.Position.Y <= 0 then
                            v122 = v114
                        end
                    else
                        v122 = v114
                    end
                elseif v116 == nil and v122.BrickColor.Name == 'Bright orange' then
                    v116 = v122
                    v122 = v114
                elseif v115 == nil and (v122.Position.X < 55 and v122.BrickColor.Name == 'Brick yellow') and (p112 and not _FindFirstChild(v122.SG.Frame, p112) or p112 == nil and (_FindFirstChild(v122.SG.Frame, 'Sausage') == nil and _FindFirstChild(v122.SG.Frame, 'Pepperoni') == nil)) then
                    if v122.Mesh.Scale.Y >= 1.1 then
                        v117 = v122
                        v122 = v114
                    else
                        v115 = v122
                        v122 = v114
                    end
                else
                    v122 = v114
                end
                if v115 then
                    if v116 then
                        if v122 then
                            return v115, v116, v122
                        end

                        v114 = v122
                    else
                        v114 = v122
                    end
                else
                    v114 = v122
                end
            end
        end
    end

    return v115 or v117, v116, v114
end

local v124 = 0

local function v128(p125)
    local v126 = workspace.Ovens:GetChildren()

    for v127 = 1, #v126 do
        if (v126[v127].Bottom.Position - p125).magnitude < 1.5 then
            return v126[v127]
        end
    end
end
local function v135()
    local v129, v130, v131 = ipairs(workspace.AllMountainDew:GetChildren())

    while true do
        local v132

        v131, v132 = v129(v130, v131)

        if v131 == nil then
            break
        end
        if v132.BrickColor.Name == 'Really black' then
            u27:FireServer('UpdateProperty', v132, 'CFrame', CFrame.new(0, -100, 0))
        end
    end

    local v133 = workspace.AllMountainDew:GetChildren()

    for v134 = 1, #v133 do
        if not v133[v134].Anchored then
            if v133[v134].BrickColor.Name ~= 'Really black' then
                return v133[v134]
            end
        end
    end
end

while true do
    local v136

    v101, v136 = v99(v100, v101)

    if v101 == nil then
        break
    end

    u103[v101] = v136.Unpressed
end

table.sort(u103, function(p137, p138)
    return p137.Position.X < p138.Position.X
end)

local u139 = nil

local function v144()
    local v140 = workspace:GetChildren()
    local v141 = nil

    for v142 = 1, #v140 do
        local v143 = v140[v142]

        if v143.ClassName == 'Tool' then
            if v143.Name:match('^%u%d$') then
                if _FindFirstChild(v143, 'House') then
                    if _FindFirstChild(v143, 'Handle') then
                        if _FindFirstChild(v143, 'Order') then
                            if v143.Order.Value:match('%a') then
                                if _FindFirstChild(v143.Handle, 'X10') then
                                    return v143
                                end

                                v141 = v143
                            end
                        end
                    end
                end
            end
        end
    end

    return v141
end
local function v149(p145)
    local v146 = workspace.Houses:GetChildren()

    for v147 = 1, #v146 do
        local v148 = v146[v147]

        if _FindFirstChild(v148, 'Address') then
            if v148.Address.Value == p145 then
                if _FindFirstChild(v148, 'GivePizza', true) then
                    return _FindFirstChild(v148, 'GivePizza', true)
                end
            end
        end
    end
end

local u150 = false

local function v151()
    if u139 then
        if u139.Parent == _LocalPlayer.Backpack then
            u139.Parent = u25
        end
        if u139.Parent == u25 then
            wait(0.1)

            u139.Parent = workspace

            wait(0.1)
        end
    end

    u139 = nil
    u150 = false

    if _FindFirstChild(u25, 'RightHand') and _FindFirstChild(u25.RightHand, 'RightGrip') then
        u25.RightHand.RightGrip:Destroy()
    end
end
local function v153(p152)
    if p152 then
        u25 = p152
        u26 = u25:WaitForChild('HumanoidRootPart')
        humanoid = u25:WaitForChild('Humanoid')

        humanoid:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
            if u139 then
                u25.Humanoid.WalkSpeed = 16
            end
        end)
        humanoid:SetStateEnabled('FallingDown', false)
        humanoid:SetStateEnabled('Seated', false)
    end
end

v153(_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait())
_LocalPlayer.CharacterAdded:Connect(v153)

getgenv().Mainloop = true

local v154 = u139
local v155 = u150

local function v160()
    local v156, v157, v158 = ipairs(u103)

    while true do
        local v159

        v158, v159 = v156(v157, v158)

        if v158 == nil then
            break
        end
        if u62[u104[v159.BrickColor.Name] ] < u1.refill_end then
            task.wait(0.05)
            print('do')

            return true
        end
    end

    return false
end
local function u162(p161)
    pcall(function()
        if game.Players.LocalPlayer.Character.Humanoid.Sit then
            game.Players.LocalPlayer.Character.Humanoid.Sit = false
        end

        require(cloneref(game:GetService('ReplicatedStorage').LibraryFolder.Utilities.Utility)).TeleportHumanoid(nil, game.Players.LocalPlayer.Character.Humanoid, p161)
    end)
end

while true do
    if true then
        if not getgenv().Mainloop then
            humanoid:SetStateEnabled('Seated', true)
            wait(0.5)

            humanoid.Jump = true

            return
        end

        wait(0.3)

        if humanoid.Sit and humanoid.SeatPart then
            humanoid.Jump = true
        end

        local v163 = u2 and v71()

        if v163 then
            local v164 = v163.Head.Dialog.Correct.ResponseDialog or ''
            local v165

            if (u26.Position - Vector3.new(46.34, 3.8, 82.02)).magnitude <= 9 then
                v165 = false
            else
                u162(Vector3.new(46.34, 3.8, 82.02))
                wait(0.1)

                v165 = true
            end

            local v166 = 'MountainDew'

            if v164:sub(-8) == 'instead.' then
                v164 = v164:sub(-30)
            end

            u27:FireServer('OrderComplete', v163, v164:find('pepperoni', 1, true) and 'PepperoniPizza' or (v164:find('sausage', 1, true) and 'SausagePizza' or (v164:find('cheese', 1, true) and 'CheesePizza' or v166)), workspace.Register3)

            if v165 then
                wait(0.1)
            end
        end
        if u4 then
        end
    else
        local u167 = v98()[1]
        local v168

        if u167 == 'Pepperoni' or u167 == 'Sausage' then
            v168 = u167
        else
            v168 = nil
        end

        local v169 = v135()
        local u170, v171, v172

        if v168 then
            u170, v171, v172 = v123(v168 == 'Pepperoni' and 'Sausage' or 'Pepperoni')
        else
            u170, v171, v172 = v123()
        end

        local v173 = workspace.Ovens:GetChildren()
        local v174 = false

        for v175 = #v173, 2, -1 do
            local v176 = u23:NextInteger(1, v175)
            local v177 = v173[v175]

            v173[v175] = v173[v176]
            v173[v176] = v177
        end

        if v171 and tick() - v105 > 0.8 then
            local v178 = v128(v171.Position)

            if v178 == nil or v178.IsOpen.Value then
                v105 = tick()

                if (u26.Position - Vector3.new(44.63, 6.6, 45.2)).magnitude > 9 then
                    u162(Vector3.new(44.63, 6.6, 45.2))
                    wait(0.1)

                    v174 = true
                end

                u27:FireServer('UpdateProperty', v171, 'CFrame', CFrame.new(56, 4.1, 38))
            end
        end
        if u167 then
            if u167 ~= 'Dew' or (not v169 or tick() - v124 <= 0.8) then
                if u167 ~= 'Dew' and (u170 and (u170.Parent and (u62[u167] > 0 and (u62.TomatoSauce > 0 and u62.Cheese > 0)))) then
                    if u170.Mesh.Scale.Y <= 1.5 then
                        local v179, v180, v181 = ipairs(v173)
                        local v182 = nil

                        while true do
                            local v183

                            v181, v183 = v179(v180, v181)

                            if v181 == nil then
                                v183 = v182
                            end
                            if v111(v183) then
                                local v184 = v109(v183.Bottom.Position)

                                if v184 == nil or (v184.BrickColor.Name ~= 'Bright orange' or not (_FindFirstChild(v184.SG.Frame, 'TomatoSauce') and _FindFirstChild(v184.SG.Frame, 'MeltedCheese'))) then
                                    if v184 then
                                        if (u26.Position - Vector3.new(44.63, 6.6, 45.2)).magnitude > 9 then
                                            u162(Vector3.new(44.63, 6.6, 45.2))
                                            wait(0.1)

                                            v174 = true
                                        end

                                        u27:FireServer('UpdateProperty', v184, 'CFrame', CFrame.new(u23:NextNumber(29.6, 44.6), 3.7, u23:NextNumber(42.5, 48.5)))
                                        wait()
                                    end
                                end
                            end
                        end

                        if v183 and u170.Parent == workspace.AllDough then
                            if (u26.Position - Vector3.new(44.63, 6.6, 45.2)).magnitude > 9 then
                                u162(Vector3.new(44.63, 6.6, 45.2))
                                wait(0.1)

                                v174 = true
                            end

                            u27:FireServer('AddIngredientToPizza', u170, 'TomatoSauce')
                            u27:FireServer('AddIngredientToPizza', u170, 'Cheese')
                            u27:FireServer('AddIngredientToPizza', u170, v168)
                            u27:FireServer('UpdateProperty', u170, 'CFrame', v183.Bottom.CFrame + Vector3.new(0, 0.7, 0))
                            v183.Door.ClickDetector.Detector:FireServer()

                            u102[u167] = u102[u167] + 1

                            local u185 = false

                            spawn(function()
                                u170.AncestryChanged:Wait()

                                if not u185 then
                                    u102[u167] = u102[u167] - 1
                                    u185 = true
                                end
                            end)
                            delay(40, function()
                                if not u185 then
                                    u102[u167] = u102[u167] - 1
                                    u185 = true
                                end
                            end)
                        end
                    else
                        if (u26.Position - Vector3.new(44.63, 6.6, 45.2)).magnitude > 9 then
                            u162(Vector3.new(44.63, 6.6, 45.2))
                            wait(0.1)

                            v174 = true
                        end

                        u27:FireServer('UpdateProperty', u170, 'CFrame', CFrame.new(u23:NextNumber(29.6, 44.6), 3.7, u23:NextNumber(42.5, 48.5)))
                        wait()
                        u27:FireServer('SquishDough', u170)
                    end
                end
            else
                v124 = tick()

                if (u26.Position - Vector3.new(44.63, 6.6, 45.2)).magnitude > 9 then
                    u162(Vector3.new(44.63, 6.6, 45.2))
                    wait(0.1)

                    v174 = true
                end

                u27:FireServer('UpdateProperty', v169, 'CFrame', CFrame.new(53, 4.68, 36.5))
            end
        end

        local v186, v187, v188 = ipairs(v173)

        while true do
            local v189

            v188, v189 = v186(v187, v188)

            if v188 == nil then
                break
            end

            local _Bar = v189.Door.Meter.SurfaceGui.ProgressBar.Bar

            if v189.IsOpen.Value == false and (v189.IsCooking.Value == false or (Vector3.new(_Bar.ImageColor3.r, _Bar.ImageColor3.g, _Bar.ImageColor3.b) - Vector3.new(0.871, 0.518, 0.224)).magnitude > 0.1) then
                if (u26.Position - Vector3.new(44.63, 6.6, 45.2)).magnitude > 9 then
                    u162(Vector3.new(44.63, 6.6, 45.2))
                    wait(0.1)

                    v174 = true
                end

                v189.Door.ClickDetector.Detector:FireServer()

                break
            end
        end

        if v172 and (v172.IsBurned.Value == false or (v128(v172.Position) == nil or v128(v172.Position).IsOpen.Value)) then
            if (u26.Position - Vector3.new(44.63, 6.6, 45.2)).magnitude > 9 then
                u162(Vector3.new(44.63, 6.6, 45.2))
                wait(0.1)

                v174 = true
            end

            u27:FireServer('UpdateProperty', v172, 'CFrame', CFrame.new(0, -100, 0))
        end
        if v174 then
            wait(0.1)
        end
    end
    if u3 then
        local v191, v192 = v86()
        local v193, v194, v195 = v80()
        local v196 = false

        if v192 and tick() - v73 > 0.8 then
            v73 = tick()

            if (u26.Position - Vector3.new(54.09, 3.8, 23.15)).magnitude > 9 then
                u162(Vector3.new(54.09, 3.8, 23.15))
                wait(0.1)

                v196 = true
            end

            u27:FireServer('UpdateProperty', v192, 'CFrame', CFrame.new(63, 4.9, -1, -1, 0, 0, 0, 1, 0, 0, 0, -1))
        end
        if v195 then
            if v195.Name ~= 'BoxOpen' then
                if tick() - v72 > 0.8 then
                    if (u26.Position - Vector3.new(54.09, 3.8, 23.15)).magnitude > 9 then
                        u162(Vector3.new(54.09, 3.8, 23.15))
                        wait(0.1)

                        v196 = true
                    end

                    u27:FireServer('UpdateProperty', v195, 'CFrame', CFrame.new(68.2, 4.4, -1, -1, 0, 0, 0, 1, 0, 0, 0, -1))

                    v72 = tick()
                end
            else
                if (u26.Position - Vector3.new(54.09, 3.8, 23.15)).magnitude > 9 then
                    u162(Vector3.new(54.09, 3.8, 23.15))
                    wait(0.1)

                    v196 = true
                end

                u27:FireServer('CloseBox', v195)
            end
        end
        if v193 and not v194 then
            if (u26.Position - Vector3.new(54.09, 3.8, 23.15)).magnitude > 9 then
                u162(Vector3.new(54.09, 3.8, 23.15))
                wait(0.1)

                v196 = true
            end

            u27:FireServer('UpdateProperty', v193, 'CFrame', CFrame.new(u23:NextNumber(62.5, 70.5), 3.5, u23:NextNumber(11, 25)))
            wait()
            u27:FireServer('OpenBox', v193)
        end
        if v194 and v191 then
            if (u26.Position - Vector3.new(54.09, 3.8, 23.15)).magnitude > 9 then
                u162(Vector3.new(54.09, 3.8, 23.15))
                wait(0.1)

                v196 = true
            end

            u27:FireServer('UpdateProperty', v191, 'Anchored', true)
            u27:FireServer('UpdateProperty', v194, 'Anchored', true)
            wait()
            u27:FireServer('UpdateProperty', v191, 'CFrame', v194.CFrame + Vector3.new(0, -2, 0))
            wait()
            u27:FireServer('AssignPizzaToBox', v194, v191)
        end
        if v196 then
            wait(0.1)
        end
    end
    if u5 then
        getgenv().StartRefil = false

        local v197, v198, v199 = pairs(u62)

        while true do
            local v200, v201 = v197(v198, v199)

            if v200 == nil then
                break
            end

            v199 = v200

            if v201 <= u1.refill_at then
                getgenv().StartRefil = true
            end
        end

        local v202

        if getgenv().StartRefil then
            pcall(function()
                local v203, v204, v205 = ipairs(workspace.AllSupplyBoxes:GetChildren())

                while true do
                    local v206

                    v205, v206 = v203(v204, v205)

                    if v205 == nil then
                        break
                    end
                    if v206:IsA('Part') and v206.Position.Y > -100 then
                        u162(v206.Position)
                        task.wait()

                        local v207, v208, v209 = ipairs(workspace.AllSupplyBoxes:GetChildren())

                        while true do
                            local v210

                            v209, v210 = v207(v208, v209)

                            if v209 == nil then
                                break
                            end

                            u27:FireServer('UpdateProperty', v210, 'CFrame', CFrame.new(0, -1000, 0))
                        end
                    end
                end
            end)

            v202 = 0
        else
            v202 = 0
        end

        while getgenv().StartRefil and u5 do
            task.wait()

            local v211, v212, v213 = ipairs(u103)

            while true do
                local v214, v215 = v211(v212, v213)

                if v214 == nil then
                    break
                end

                v213 = v214

                if u62[u104[v215.BrickColor.Name] ] < u1.refill_end then
                    task.wait(0.05)
                    u162(v215.Position)

                    local v216, v217, v218 = ipairs(workspace.AllSupplyBoxes:GetChildren())

                    while true do
                        local v219, v220 = v216(v217, v218)

                        if v219 == nil then
                            break
                        end

                        v218 = v219

                        if v220.BrickColor.Name == v215.BrickColor.Name then
                            v202 = v202 + 1

                            u27:FireServer('UpdateProperty', v220, 'CFrame', CFrame.new(38 - 4.3 * math.floor(math.random(1, 15) / 2), 5, -7 - 5 * (math.random(1, 15) % 2)))

                            if v202 >= 30 then
                                u162(Vector3.new(21, 9, -20))

                                local v221, v222, v223 = ipairs(workspace.AllSupplyBoxes:GetChildren())
                                local v224 = 0

                                while true do
                                    local v225

                                    v223, v225 = v221(v222, v223)

                                    if v223 == nil then
                                        break
                                    end

                                    v224 = v224 + 1

                                    u27:FireServer('UpdateProperty', v220, 'CFrame', CFrame.new(38 - 4.3 * math.floor(v224 / 2), 5, -7 - 5 * (v224 % 2)))
                                end

                                v202 = 0
                            end
                        end
                    end
                end
            end

            if not v160() then
                getgenv().StartRefil = false
            end
        end
    end
    if u6 then
        local v226 = v144()

        if v154 ~= nil or not v226 then
            if v154 and (v154.Parent == u25 and v155 == false) then
                local v227 = v149(v154.Name)

                if v227 then
                    u150 = true

                    u162(v227.Position + Vector3.new(0, 2, 0))
                    wait(0.1)
                    firetouchinterest(v227, game.Players.LocalPlayer.Character.HumanoidRootPart, 0)
                    firetouchinterest(v227, game.Players.LocalPlayer.Character.HumanoidRootPart, 1)
                    wait(0.2)

                    v155 = u150
                end
            end
        else
            u139 = v226

            if (u26.Position - u139.Handle.Position).magnitude > 19 then
                u162(u139.Handle.Position + Vector3.new(0, 1, -15))
            end

            u139.Handle.CanCollide = false
            u139.Handle.CFrame = u26.CFrame

            wait(0.9)
            delay(6, v151)

            v154 = u139
        end
    end
end

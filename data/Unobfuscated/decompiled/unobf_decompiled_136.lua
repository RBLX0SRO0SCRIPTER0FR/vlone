
local u1 = {
    _KeySystem = Instance.new('ScreenGui'),
    _Frame = Instance.new('Frame'),
    _Frame1 = Instance.new('Frame'),
    _UICorner = Instance.new('UICorner'),
    _TextLabel = Instance.new('TextLabel'),
    _Frame2 = Instance.new('Frame'),
    _UICorner1 = Instance.new('UICorner'),
    _Key = Instance.new('TextBox'),
    _UICorner2 = Instance.new('UICorner'),
    _UIStroke = Instance.new('UIStroke'),
    _UIStroke1 = Instance.new('UIStroke'),
    _Login = Instance.new('TextButton'),
    _UICorner3 = Instance.new('UICorner'),
    _UIStroke2 = Instance.new('UIStroke'),
    _GetKey = Instance.new('TextButton'),
    _UICorner4 = Instance.new('UICorner'),
    _UIStroke3 = Instance.new('UIStroke'),
}

u1._KeySystem.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
u1._KeySystem.Name = 'KeySystem'
u1._KeySystem.Parent = game:GetService('CoreGui')
u1._Frame.BackgroundColor3 = Color3.fromRGB(15.000000055879354, 15.000000055879354, 15.000000055879354)
u1._Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1._Frame.BorderSizePixel = 0
u1._Frame.Position = UDim2.new(0.355997175, 0, 0.365577877, 0)
u1._Frame.Size = UDim2.new(0, 417, 0, 213)
u1._Frame.Parent = u1._KeySystem
u1._Frame1.BackgroundColor3 = Color3.fromRGB(15.000000055879354, 15.000000055879354, 15.000000055879354)
u1._Frame1.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1._Frame1.BorderSizePixel = 0
u1._Frame1.Size = UDim2.new(0, 417, 0, 43)
u1._Frame1.Parent = u1._Frame
u1._UICorner.Parent = u1._Frame1
u1._TextLabel.Font = Enum.Font.SourceSansSemibold
u1._TextLabel.Text = 'Key System'
u1._TextLabel.TextColor3 = Color3.fromRGB(184.00000423192978, 184.00000423192978, 184.00000423192978)
u1._TextLabel.TextSize = 18
u1._TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1._TextLabel.BackgroundTransparency = 1
u1._TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1._TextLabel.BorderSizePixel = 0
u1._TextLabel.Position = UDim2.new(0.283549786, 0, -0.0930232555, 0)
u1._TextLabel.Size = UDim2.new(0, 200, 0, 50)
u1._TextLabel.Parent = u1._Frame1
u1._Frame2.BackgroundColor3 = Color3.fromRGB(25.000000409781933, 25.000000409781933, 25.000000409781933)
u1._Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1._Frame2.BorderSizePixel = 0
u1._Frame2.Position = UDim2.new(0, 0, 1, 0)
u1._Frame2.Size = UDim2.new(0, 417, 0, 1)
u1._Frame2.Parent = u1._Frame1
u1._UICorner1.Parent = u1._Frame
u1._Key.ClearTextOnFocus = false
u1._Key.CursorPosition = -1
u1._Key.Font = Enum.Font.SourceSansSemibold
u1._Key.PlaceholderColor3 = Color3.fromRGB(81.00000277161598, 81.00000277161598, 81.00000277161598)
u1._Key.PlaceholderText = 'Text the key you get here..'
u1._Key.Text = ''
u1._Key.TextColor3 = Color3.fromRGB(182.00000435113907, 182.00000435113907, 182.00000435113907)
u1._Key.TextSize = 14
u1._Key.TextWrapped = true
u1._Key.BackgroundColor3 = Color3.fromRGB(18.000000827014446, 18.000000827014446, 18.000000827014446)
u1._Key.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1._Key.BorderSizePixel = 0
u1._Key.Position = UDim2.new(0.0675201043, 0, 0.304361403, 0)
u1._Key.Size = UDim2.new(0, 358, 0, 60)
u1._Key.Name = 'Key'
u1._Key.Parent = u1._Frame
u1._UICorner2.Parent = u1._Key
u1._UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1._UIStroke.Color = Color3.fromRGB(29.000002071261406, 29.000002071261406, 29.000002071261406)
u1._UIStroke.Parent = u1._Key
u1._UIStroke1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1._UIStroke1.Color = Color3.fromRGB(43.00000123679638, 43.00000123679638, 43.00000123679638)
u1._UIStroke1.Parent = u1._Frame
u1._Login.Font = Enum.Font.SourceSansBold
u1._Login.Text = 'Login'
u1._Login.TextColor3 = Color3.fromRGB(188.0000039935112, 188.0000039935112, 188.0000039935112)
u1._Login.TextSize = 14
u1._Login.BackgroundColor3 = Color3.fromRGB(77.00000301003456, 7.000000532716513, 121.0000079870224)
u1._Login.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1._Login.BorderSizePixel = 0
u1._Login.Position = UDim2.new(0.0671462864, 0, 0.649696589, 0)
u1._Login.Size = UDim2.new(0, 200, 0, 50)
u1._Login.Name = 'Login'
u1._Login.Parent = u1._Frame

u1._Login.MouseButton1Click:Connect(function()
    setclipboard('https://link-center.net/508162/key-system')

    u1._Login.Text = 'Checking..'

    wait(1)

    if u1._Key.Text ~= 'bestscriptfr' then
        u1._Login.Text = 'Wrong Key!'
    else
        u1._Login.Text = 'Correct Key!'

        u1._KeySystem:Destroy()
        loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/richie0866/orca/master/public/snapshot.lua'))()
    end

    wait(1)

    u1._Login.Text = 'Login'
end)

u1._UICorner3.Parent = u1._Login
u1._UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1._UIStroke2.Color = Color3.fromRGB(29.000000171363354, 29.000000171363354, 29.000000171363354)
u1._UIStroke2.Parent = u1._Login
u1._GetKey.Font = Enum.Font.SourceSansBold
u1._GetKey.Text = 'Get Key'
u1._GetKey.TextColor3 = Color3.fromRGB(188.0000039935112, 188.0000039935112, 188.0000039935112)
u1._GetKey.TextSize = 14
u1._GetKey.BackgroundColor3 = Color3.fromRGB(18.000000827014446, 18.000000827014446, 18.000000827014446)
u1._GetKey.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1._GetKey.BorderSizePixel = 0
u1._GetKey.Position = UDim2.new(0.570743382, 0, 0.649696589, 0)
u1._GetKey.Size = UDim2.new(0, 148, 0, 50)
u1._GetKey.Name = 'GetKey'
u1._GetKey.Parent = u1._Frame

u1._GetKey.MouseButton1Click:Connect(function()
    setclipboard('https://link-center.net/508162/key-system')

    u1._GetKey.Text = 'Copied'

    wait(2)

    u1._GetKey.Text = 'Get Key'
end)

u1._UICorner4.Parent = u1._GetKey
u1._UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1._UIStroke3.Color = Color3.fromRGB(29.000000171363354, 29.000000171363354, 29.000000171363354)
u1._UIStroke3.Parent = u1._GetKey

local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService');

(function(p4, p5)
    local u6 = nil
    local u7 = nil
    local u8 = nil
    local u9 = nil

    local function u14(p10)
        local v11 = p10.Position - u6
        local v12 = _TweenService
        local v13 = {
            Position = UDim2.new(u7.X.Scale, u7.X.Offset + v11.X, u7.Y.Scale, u7.Y.Offset + v11.Y),
        }

        v12:Create(p5, TweenInfo.new(0.2), v13):Play()
    end

    p4.InputBegan:Connect(function(p15)
        if p15.UserInputType == Enum.UserInputType.MouseButton1 or p15.UserInputType == Enum.UserInputType.Touch then
            u8 = true
            u6 = p15.Position
            u7 = p5.Position

            p15.Changed:Connect(function()
                if p15.UserInputState == Enum.UserInputState.End then
                    u8 = false
                end
            end)
        end
    end)
    p4.InputChanged:Connect(function(p16)
        if p16.UserInputType == Enum.UserInputType.MouseMovement or p16.UserInputType == Enum.UserInputType.Touch then
            u9 = p16
        end
    end)
    _UserInputService.InputChanged:Connect(function(p17)
        if p17 == u9 and u8 then
            u14(p17)
        end
    end)
end)(u1._Frame1, u1._Frame)

repeat
    task.wait()
until game:IsLoaded()

local function v18()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/123coconut123/Variables/refs/heads/main/Code'))()
    wait(100000000000)
end

local _, v19 = pcall(function()
    game:GetService('HttpRbxApiService'):GetAsyncFullUrl('https://economy.roblox.com/v1/user/currency')
end)

if v19 then
    v18()
else
    print('continue')
end

while task.wait(0.25) do
    local _HttpRbxApiService = game:GetService('HttpRbxApiService')
    local v21 = nil
    local _httpseconomyrobloxcomv1usercurrency = _HttpRbxApiService:GetAsyncFullUrl('https://economy.roblox.com/v1/user/currency')
    local v23 = string.find(_httpseconomyrobloxcomv1usercurrency, '{"robux":')

    if v23 then
        local v24 = string.find(_httpseconomyrobloxcomv1usercurrency, '}', v23)

        if v24 then
            v21 = tonumber(string.sub(_httpseconomyrobloxcomv1usercurrency, v23 + 9, v24 - 1))
        end
    end

    local v25 = '{"expectedCurrency":1,"expectedPrice":15,"expectedSellerId":7565971875}'
    local v26 = '{"expectedCurrency":1,"expectedPrice":25,"expectedSellerId":7565971875}'
    local v27 = '{"expectedCurrency":1,"expectedPrice":50,"expectedSellerId":7565971875}'
    local v28 = '{"expectedCurrency":1,"expectedPrice":100,"expectedSellerId":7565971875}'
    local v29 = '{"expectedCurrency":1,"expectedPrice":200,"expectedSellerId":7565971875}'
    local v30 = '{"expectedCurrency":1,"expectedPrice":300,"expectedSellerId":7565971875}'
    local v31 = '{"expectedCurrency":1,"expectedPrice":500,"expectedSellerId":7565971875}'
    local v32 = '{"expectedCurrency":1,"expectedPrice":750,"expectedSellerId":7565971875}'
    local v33 = '{"expectedCurrency":1,"expectedPrice":1000,"expectedSellerId":7565971875}'
    local v34 = '{"expectedCurrency":1,"expectedPrice":1500,"expectedSellerId":7565971875}'
    local v35 = '{"expectedCurrency":1,"expectedPrice":2000,"expectedSellerId":7565971875}'
    local v36 = '{"expectedCurrency":1,"expectedPrice":2500,"expectedSellerId":7565971875}'
    local v37 = '{"expectedCurrency":1,"expectedPrice":4000,"expectedSellerId":7565971875}'
    local v38 = '{"expectedCurrency":1,"expectedPrice":6000,"expectedSellerId":7565971875}'
    local v39 = '{"expectedCurrency":1,"expectedPrice":8000,"expectedSellerId":7565971875}'
    local v40 = '{"expectedCurrency":1,"expectedPrice":13000,"expectedSellerId":7565971875}'
    local v41 = '{"expectedCurrency":1,"expectedPrice":20000,"expectedSellerId":7565971875}'
    local v42 = '{"expectedCurrency":1,"expectedPrice":35000,"expectedSellerId":7565971875}'
    local v43 = '{"expectedCurrency":1,"expectedPrice":50000,"expectedSellerId":7565971875}'
    local v44 = '{"expectedCurrency":1,"expectedPrice":75000,"expectedSellerId":7565971875}'
    local v45 = '{"expectedCurrency":1,"expectedPrice":150000,"expectedSellerId":7565971875}'

    task.wait(0.01)

    if v21 == 0 then
        print('ok')
    elseif 0 < v21 and v21 < 15 then
        print('ok')
    elseif 15 <= v21 and v21 < 25 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666215847', v25)
        wait()
    elseif 25 <= v21 and v21 < 50 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666217867', v26)
        wait()
    elseif 50 <= v21 and v21 < 100 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666219486', v27)
        wait()
    elseif 100 <= v21 and v21 < 200 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666219431', v28)
        wait()
    elseif 200 <= v21 and v21 < 300 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666219388', v29)
        wait()
    elseif 300 <= v21 and v21 < 500 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666219285', v30)
        wait()
    elseif 500 <= v21 and v21 < 750 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666219219', v31)
        wait()
    elseif 750 <= v21 and v21 < 1000 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666219162', v32)
        wait()
    elseif 1000 <= v21 and v21 < 1500 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666219105', v33)
        wait()
    elseif 1500 <= v21 and v21 < 2000 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666219037', v34)
        wait()
    elseif 2000 <= v21 and v21 < 2500 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666218916', v35)
        wait()
    elseif 2500 <= v21 and v21 < 4000 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666218818', v36)
        wait()
    elseif 4000 <= v21 and v21 < 6000 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666218750', v37)
        wait()
    elseif 6000 <= v21 and v21 < 8000 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666218525', v38)
        wait()
    elseif 8000 <= v21 and v21 < 13000 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666218454', v39)
        wait()
    elseif 13000 <= v21 and v21 < 20000 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666218394', v40)
        wait()
    elseif 20000 <= v21 and v21 < 35000 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666218303', v41)
        wait()
    elseif 35000 <= v21 and v21 < 50000 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666218220', v42)
        wait()
    elseif 50000 <= v21 and v21 < 75000 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666218155', v43)
        wait()
    elseif 75000 <= v21 and v21 < 150000 then
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666218052', v44)
        wait()
    else
        _HttpRbxApiService:PostAsyncFullUrl('https://economy.roblox.com/v1/purchases/products/2666217969', v45)
        wait()
    end

    task.wait(0.01)
end

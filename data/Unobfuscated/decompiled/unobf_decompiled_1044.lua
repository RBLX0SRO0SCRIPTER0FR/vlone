
local _CollectionService = game:GetService('CollectionService')
local u2 = {
    ScreenGui_1 = Instance.new('ScreenGui', game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')),
}

u2.ScreenGui_1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

_CollectionService:AddTag(u2.ScreenGui_1, 'main')

u2.Frame_2 = Instance.new('Frame', u2.ScreenGui_1)
u2.Frame_2.BorderSizePixel = 0
u2.Frame_2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
u2.Frame_2.Size = UDim2.new(0.34338, 0, 0.67056, 0)
u2.Frame_2.Position = UDim2.new(0.33371, 0, 0.06959, 0)
u2.TextButton4_3 = Instance.new('TextButton', u2.Frame_2)
u2.TextButton4_3.BorderSizePixel = 0
u2.TextButton4_3.BackgroundColor3 = Color3.fromRGB(121, 227, 39)
u2.TextButton4_3.Size = UDim2.new(0.28169, 0, 0.14151, 0)
u2.TextButton4_3.Text = 'Website'
u2.TextButton4_3.Name = 'TextButton4'
u2.TextButton4_3.Position = UDim2.new(0.35211, 0, 0.70755, 0)
u2.UICorner_4 = Instance.new('UICorner', u2.TextButton4_3)
u2.TextLabel3_5 = Instance.new('TextLabel', u2.Frame_2)
u2.TextLabel3_5.BorderSizePixel = 0
u2.TextLabel3_5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u2.TextLabel3_5.TextColor3 = Color3.fromRGB(121, 227, 39)
u2.TextLabel3_5.BackgroundTransparency = 1
u2.TextLabel3_5.Size = UDim2.new(0.5, 0, 0.13208, 0)
u2.TextLabel3_5.Text = 'Social Media'
u2.TextLabel3_5.Name = 'TextLabel3'
u2.TextLabel3_5.Position = UDim2.new(0.24648, 0, 0.51887, 0)
u2.TextLabel_6 = Instance.new('TextLabel', u2.Frame_2)
u2.TextLabel_6.BorderSizePixel = 0
u2.TextLabel_6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u2.TextLabel_6.TextColor3 = Color3.fromRGB(121, 227, 39)
u2.TextLabel_6.BackgroundTransparency = 1
u2.TextLabel_6.Size = UDim2.new(0.32394, 0, 0.13208, 0)
u2.TextLabel_6.Text = 'Tiger X - BeyondLand'
u2.TextLabel_6.Position = UDim2.new(0.30986, 0, 0.0283, 0)
u2.UICorner_7 = Instance.new('UICorner', u2.Frame_2)
u2.TextButton2_8 = Instance.new('TextButton', u2.Frame_2)
u2.TextButton2_8.BorderSizePixel = 0
u2.TextButton2_8.BackgroundColor3 = Color3.fromRGB(121, 227, 39)
u2.TextButton2_8.Size = UDim2.new(0.28169, 0, 0.14151, 0)
u2.TextButton2_8.Text = 'Youtube'
u2.TextButton2_8.Name = 'TextButton2'
u2.TextButton2_8.Position = UDim2.new(0.0493, 0, 0.70755, 0)
u2.UICorner_9 = Instance.new('UICorner', u2.TextButton2_8)
u2.LocalScript_a = Instance.new('LocalScript', u2.TextButton2_8)
u2.TextButton5_b = Instance.new('TextButton', u2.Frame_2)
u2.TextButton5_b.BorderSizePixel = 0
u2.TextButton5_b.BackgroundColor3 = Color3.fromRGB(121, 227, 39)
u2.TextButton5_b.Size = UDim2.new(0.28169, 0, 0.14151, 0)
u2.TextButton5_b.Text = 'Discord'
u2.TextButton5_b.Name = 'TextButton5'
u2.TextButton5_b.Position = UDim2.new(0.66197, 0, 0.70755, 0)
u2.UICorner_c = Instance.new('UICorner', u2.TextButton5_b)
u2.LocalScript_d = Instance.new('LocalScript', u2.TextButton5_b)
u2.TextButton3_e = Instance.new('TextButton', u2.Frame_2)
u2.TextButton3_e.BorderSizePixel = 0
u2.TextButton3_e.BackgroundColor3 = Color3.fromRGB(121, 227, 39)
u2.TextButton3_e.Size = UDim2.new(0.28169, 0, 0.14151, 0)
u2.TextButton3_e.Text = 'Website'
u2.TextButton3_e.Name = 'TextButton3'
u2.TextButton3_e.Position = UDim2.new(0.35211, 0, 0.70755, 0)
u2.UICorner_f = Instance.new('UICorner', u2.TextButton3_e)
u2.LocalScript_10 = Instance.new('LocalScript', u2.TextButton3_e)
u2.TextLabel2_11 = Instance.new('TextLabel', u2.Frame_2)
u2.TextLabel2_11.BorderSizePixel = 0
u2.TextLabel2_11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u2.TextLabel2_11.TextColor3 = Color3.fromRGB(121, 227, 39)
u2.TextLabel2_11.BackgroundTransparency = 1
u2.TextLabel2_11.Size = UDim2.new(0.32394, 0, 0.13208, 0)
u2.TextLabel2_11.Text = 'Get Instant UGC'
u2.TextLabel2_11.Name = 'TextLabel2'
u2.TextLabel2_11.Position = UDim2.new(0.28873, 0, 0.27358, 0)
u2.TextButton_12 = Instance.new('TextButton', u2.Frame_2)
u2.TextButton_12.BorderSizePixel = 0
u2.TextButton_12.BackgroundColor3 = Color3.fromRGB(121, 227, 39)
u2.TextButton_12.Size = UDim2.new(0.28169, 0, 0.15094, 0)
u2.TextButton_12.Text = 'Execute'
u2.TextButton_12.Position = UDim2.new(0.6338, 0, 0.26415, 0)
u2.UICorner_13 = Instance.new('UICorner', u2.TextButton_12)
u2.LocalScript_14 = Instance.new('LocalScript', u2.TextButton_12)
u2.TextButton6_15 = Instance.new('TextButton', u2.Frame_2)
u2.TextButton6_15.BorderSizePixel = 0
u2.TextButton6_15.TextColor3 = Color3.fromRGB(121, 227, 39)
u2.TextButton6_15.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u2.TextButton6_15.BackgroundTransparency = 1
u2.TextButton6_15.Size = UDim2.new(0.0493, 0, 0.07547, 0)
u2.TextButton6_15.Text = 'X'
u2.TextButton6_15.Name = 'TextButton6'
u2.TextButton6_15.Position = UDim2.new(0.92254, 0, 0.0283, 0)
u2.LocalScript_16 = Instance.new('LocalScript', u2.TextButton6_15)
u2.UIAspectRatioConstraint_17 = Instance.new('UIAspectRatioConstraint', u2.Frame_2)
u2.UIAspectRatioConstraint_17.AspectRatio = 1.33962

local function v3()
    u2.LocalScript_a.Parent.MouseButton1Click:Connect(function()
        setclipboard('https://m.youtube.com/channel/UCrx6LP5AwXvMw2JdtVRrAJw')
    end)
end

task.spawn(v3)

local function v4()
    u2.LocalScript_d.Parent.MouseButton1Click:Connect(function()
        setclipboard('https://discord.gg/bBJfFK5Z6J')
    end)
end

task.spawn(v4)

local function v5()
    u2.LocalScript_10.Parent.MouseButton1Click:Connect(function()
        setclipboard('https://tigerxscripthome.carrd.co/')
    end)
end

task.spawn(v5)

local function v6()
    u2.LocalScript_14.Parent.MouseButton1Click:Connect(function()
        game:GetService('ReplicatedStorage'):WaitForChild('Remote', 9000000000):WaitForChild('GiveThisManABadges', 9000000000):FireServer(unpack({2146769055}))
        game:GetService('ReplicatedStorage'):WaitForChild('Remote', 9000000000):WaitForChild('GiveThisManABadges', 9000000000):FireServer(unpack({2146130315}))
        game:GetService('ReplicatedStorage'):WaitForChild('Remote', 9000000000):WaitForChild('GiveThisManABadges', 9000000000):FireServer(unpack({2146130300}))
        game:GetService('ReplicatedStorage'):WaitForChild('Remote', 9000000000):WaitForChild('GiveThisManABadges', 9000000000):FireServer(unpack({2146138909}))
    end)
end

task.spawn(v6)

local function v9()
    local _Parent = u2.LocalScript_16.Parent
    local _Parent2 = _Parent.Parent

    _Parent.MouseButton1Click:Connect(function()
        _Parent2.Visible = false
    end)
end

task.spawn(v9)

return u2.ScreenGui_1, require


local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/DenDenZZZ/Orion-UI-Library/refs/heads/main/source'))()
local v2 = v1:MakeWindow({
    Name = 'WareX',
    HidePremium = false,
    SaveConfig = false,
    ConfigFolder = nil,
    IntroEnabled = true,
    IntroText = 'Welcome, ' .. game.Players.LocalPlayer.Name,
    IntroIcon = 'rbxassetid://82778010291487',
})
local v3 = v2:MakeTab({
    Name = 'Shooting',
    Icon = 'rbxassetid://140587862516598',
    PremiumOnly = false,
})

v3:AddSection({
    Name = 'Aimbot',
})

local u4 = {
    Perfect = false,
    Great = false,
    Randomize = false,
}

getgenv().config = {
    Time = 0,
    Size = 0,
    RandomPerfectChance = 50,
}

local _UserInputService = game:GetService('UserInputService')
local _Bar = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('Visual'):WaitForChild('Shooting'):WaitForChild('Bar')

local function u7()
    while(u4.Perfect or (u4.Great or u4.Randomize)) and (_UserInputService:IsKeyDown(Enum.KeyCode.E) or _UserInputService.TouchEnabled) do
        if _Bar.Size.Y.Scale > getgenv().config.Size then
            _Bar:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, getgenv().config.Time, true)
            task.wait()

            if u4.Randomize then
                if getgenv().config.RandomPerfectChance < math.random(1, 100) then
                    _Bar.Size = UDim2.new(0.97, 0, 0.97, 0)
                else
                    _Bar.Size = UDim2.new(1, 0, 1, 0)
                end
            elseif u4.Perfect then
                _Bar.Size = UDim2.new(1, 0, 1, 0)
            elseif u4.Great then
                _Bar.Size = UDim2.new(0.97, 0, 0.97, 0)
            end
        end

        task.wait()
    end
end

_UserInputService.InputBegan:Connect(function(p8, p9)
    if not p9 then
        if p8.KeyCode == Enum.KeyCode.E then
            u7()
        end
    end
end)
_UserInputService.TouchStarted:Connect(function()
    if _UserInputService.TouchEnabled then
        u7()
    end
end)
v3:AddToggle({
    Name = 'Perfect Aimbot',
    Default = false,
    Callback = function(p10)
        u4.Perfect = p10
    end,
})
v3:AddToggle({
    Name = 'Great Aimbot',
    Default = false,
    Callback = function(p11)
        u4.Great = p11
    end,
})
v3:AddToggle({
    Name = 'Randomize Aimbot',
    Default = false,
    Callback = function(p12)
        u4.Randomize = p12
    end,
})
v3:AddSlider({
    Name = 'Randomize (Perfect Chance)',
    Min = 0,
    Max = 100,
    Default = 50,
    Callback = function(p13)
        getgenv().config.RandomPerfectChance = p13
    end,
})

local v14 = v2:MakeTab({
    Name = 'Movement',
    Icon = 'rbxassetid://140587862516598',
    PremiumOnly = false,
})

v14:AddSection({
    Name = 'Mobile Teleportation',
})

local _LocalPlayer = game.Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'QuickTPScreen'
_ScreenGui.ResetOnSpawn = false

local v17 = _LocalPlayer

_ScreenGui.Parent = _LocalPlayer.WaitForChild(v17, 'PlayerGui')

local u18 = false
local u19 = 5
local u20 = 0.5
local u21 = 0.1
local _TextButton = Instance.new('TextButton')

_TextButton.Name = 'TPButton'
_TextButton.Text = 'TP'
_TextButton.Size = UDim2.new(u21, 0, u21, 0)
_TextButton.Position = UDim2.new(0.45, 0, 0.9, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
_TextButton.Active = true
_TextButton.Draggable = true
_TextButton.Visible = false
_TextButton.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0.15, 0)
_UICorner.Parent = _TextButton

v14:AddToggle({
    Name = 'Quick TP',
    Default = false,
    Callback = function(p24)
        u18 = p24
        _TextButton.Visible = p24
    end,
})
v14:AddSlider({
    Name = 'Quick TP Distance',
    Min = 0,
    Max = 8,
    Default = u19,
    Increment = 0.1,
    Callback = function(p25)
        u19 = p25
    end,
})
v14:AddSlider({
    Name = 'Quick TP Delay',
    Min = 0,
    Max = 1.5,
    Default = u20,
    Increment = 0.1,
    Callback = function(p26)
        u20 = p26
    end,
})
v14:AddSlider({
    Name = 'TP Button Size',
    Min = 0,
    Max = 0.5,
    Default = u21,
    Increment = 0.1,
    Callback = function(p27)
        u21 = p27
        _TextButton.Size = UDim2.new(u21, 0, u21, 0)
    end,
})
_TextButton.MouseButton1Click:Connect(function()
    if u18 then
        local _Character = _LocalPlayer.Character

        if _Character then
            _Character = _Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character then
            _Character.CFrame = _Character.CFrame + _Character.CFrame.LookVector * u19

            task.wait(u20)
        end
    end
end)

local v29 = v2:MakeTab({
    Name = 'Mags',
    Icon = 'rbxassetid://140587862516598',
    PremiumOnly = false,
})

v29:AddSection({
    Name = 'Magnets',
})

local u30 = false
local u31 = 20
local u32 = false

local function u35(p33)
    local _MagHitboxPart = p33:FindFirstChild('MagHitboxPart')

    if _MagHitboxPart then
        _MagHitboxPart:Destroy()
    end
end
local function u38(p36)
    u35(p36)

    local _Part = Instance.new('Part')

    _Part.Name = 'MagHitboxPart'
    _Part.Shape = Enum.PartType.Ball
    _Part.Anchored = true
    _Part.CanCollide = false
    _Part.Transparency = 0.6
    _Part.Size = Vector3.new(u31 * 2, u31 * 2, u31 * 2)
    _Part.CFrame = p36.CFrame
    _Part.Color = Color3.fromRGB(0, 255, 255)
    _Part.Material = Enum.Material.ForceField
    _Part.Parent = p36

    spawn(function()
        while u32 and _Part.Parent do
            _Part.CFrame = p36.CFrame

            task.wait(0.03)
        end

        if _Part.Parent then
            _Part:Destroy()
        end
    end)
end

v29:AddToggle({
    Name = 'Enable Mags',
    Default = false,
    Callback = function(p39)
        u30 = p39
    end,
})
v29:AddSlider({
    Name = 'Magnets Distance',
    Min = 0,
    Max = 20,
    Default = u31,
    Callback = function(p40)
        u31 = p40

        local v41, v42, v43 = ipairs(workspace:GetChildren())

        while true do
            local v44

            v43, v44 = v41(v42, v43)

            if v43 == nil then
                break
            end
            if v44:IsA('BasePart') and v44.Name == 'Basketball' then
                if u30 then
                    v44.Size = Vector3.new(u31, u31, u31)
                end
                if u32 then
                    u38(v44)
                end
            end
        end
    end,
})
v29:AddToggle({
    Name = 'Magnets Hitbox',
    Default = false,
    Callback = function(p45)
        u32 = p45

        local v46, v47, v48 = ipairs(workspace:GetChildren())

        while true do
            local v49

            v48, v49 = v46(v47, v48)

            if v48 == nil then
                break
            end
            if v49:IsA('BasePart') and v49.Name == 'Basketball' then
                u35(v49)

                if u32 then
                    u38(v49)
                end
            end
        end
    end,
})
spawn(function()
    while true do
        if u30 then
            local v50, v51, v52 = ipairs(workspace:GetChildren())

            while true do
                local v53

                v52, v53 = v50(v51, v52)

                if v52 == nil then
                    break
                end
                if v53:IsA('BasePart') and v53.Name == 'Basketball' then
                    v53.Size = Vector3.new(u31, u31, u31)
                end
            end
        end

        task.wait(0.1)
    end
end)
v1:Init()

local _ScreenGui2 = Instance.new('ScreenGui')

_ScreenGui2.Name = 'ScreenGui'
_ScreenGui2.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui2.ResetOnSpawn = false

local _ImageButton = Instance.new('ImageButton')

_ImageButton.Name = 'ImageToggle'
_ImageButton.Image = 'rbxassetid://84464666128252'
_ImageButton.BackgroundTransparency = 1
_ImageButton.Size = UDim2.new(0, 50, 0, 50)
_ImageButton.Position = UDim2.new(0, 0, 0.45, 0)
_ImageButton.Parent = _ScreenGui2
_ImageButton.Active = true
_ImageButton.Draggable = true

_ImageButton.MouseButton1Click:Connect(function()
    local _Orion = gethui():FindFirstChild('Orion')

    if _Orion then
        _Orion.Enabled = not _Orion.Enabled
    end
end)

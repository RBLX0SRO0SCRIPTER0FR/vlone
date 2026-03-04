
print('Axe Hub: Loaded Successfuly')
print('Thank you for using Axe Hub! Join our Discord Server for future updates.')

local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = u1
local v3 = {
    Name = 'Axe Hub for Natural Disaster Survival',
    Icon = 14916455401,
    LoadingTitle = 'Loading Axe Hub',
    LoadingSubtitle = 'Made by zeroidxx on Discord',
    Theme = 'Bloom',
    DisableRayfieldPrompts = true,
    DisableBuildWarnings = true,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Big Hub',
    },
    Discord = {
        Enabled = true,
        Invite = 'ppcNTDNs',
        RememberJoins = true,
    },
    KeySystem = false,
    KeySettings = {
        Title = 'Axe Hub',
        Subtitle = 'Key System',
        Note = 'Join my Discord Server for key drops!',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'keytest233',
        },
    },
}
local v4 = u1.CreateWindow(v2, v3)
local v5 = u1

u1.Notify(v5, {
    Title = 'Welcome to Axe Hub!',
    Content = "Made by zeroidxx and zeroidxx team. Remember to use zeroidxx's script hub!",
    Duration = 5.5,
    Image = 0,
})

local _MainInfo = v4:CreateTab('Main Info.', 7733749837)

_MainInfo:CreateSection('! This is BETA ! Expect bugs and low amount of content. This is not a complete version of the script')
_MainInfo:CreateSection('Report bugs and suggest stuff that you want to see in future updates')
_MainInfo:CreateButton({
    Name = 'Click to copy Discord Server link',
    Callback = function()
        setclipboard('https://discord.gg/ppcNTDNs')
    end,
})
_MainInfo:CreateSection('Subscribe to my Youtube channel for scripts, keys, executors and much more!')
_MainInfo:CreateButton({
    Name = 'Click to copy Youtube Channel link',
    Callback = function()
        setclipboard('https://www.youtube.com/@zerroidxx')
    end,
})

local _Universal = v4:CreateTab('Universal', 7733954611)

_Universal:CreateSection('Admin Commands')
_Universal:CreateButton({
    Name = 'Infinite Yield',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end,
})
_Universal:CreateButton({
    Name = 'Nameless Admin',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source'))()
    end,
})
_Universal:CreateSection('Universal Scripts')
_Universal:CreateButton({
    Name = 'RTX Shaders',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/uqD7VqQU'))()
    end,
})
_Universal:CreateButton({
    Name = 'FE Invisible',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/3Rnd9rHf'))()
    end,
})
_Universal:CreateButton({
    Name = 'FPS Unlocker',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/HoodieGaM3r/FPS-UNLOCKER/main/V2'))()
    end,
})
_Universal:CreateButton({
    Name = 'Fling Sniper',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/MavaaQ/tichoucko/refs/heads/main/fl.lua'))()
    end,
})
_Universal:CreateButton({
    Name = 'Equip All Tools (If you have any)',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/IKblkV2x/raw'))()
    end,
})
_Universal:CreateButton({
    Name = 'Fake Lag (R6 & R15)',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-FAKE-LAG-22520'))()
    end,
})
_Universal:CreateButton({
    Name = 'Sex Gui',
    Callback = function()
        local _LocalPlayer = game.Players.LocalPlayer
        local u9 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):FindFirstChild('Torso') ~= nil

        local function v15(p10)
            local _ScreenGui = Instance.new('ScreenGui')

            _ScreenGui.Name = 'NotificationGui'
            _ScreenGui.Parent = game.CoreGui

            local _Frame = Instance.new('Frame')

            _Frame.Size = UDim2.new(0, 300, 0, 50)
            _Frame.Position = UDim2.new(0.5, -150, 1, -60)
            _Frame.AnchorPoint = Vector2.new(0.5, 1)
            _Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            _Frame.BorderSizePixel = 0
            _Frame.Parent = _ScreenGui

            local _UICorner = Instance.new('UICorner')

            _UICorner.CornerRadius = UDim.new(0, 10)
            _UICorner.Parent = _Frame

            local _TextLabel = Instance.new('TextLabel')

            _TextLabel.Size = UDim2.new(1, -20, 1, 0)
            _TextLabel.Position = UDim2.new(0, 10, 0, 0)
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.Text = p10 .. ' | by pyst'
            _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel.Font = Enum.Font.SourceSansSemibold
            _TextLabel.TextSize = 18
            _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
            _TextLabel.Parent = _Frame
            _Frame.BackgroundTransparency = 1
            _TextLabel.TextTransparency = 1

            game:GetService('TweenService'):Create(_Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
            game:GetService('TweenService'):Create(_TextLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
            task.delay(5, function()
                game:GetService('TweenService'):Create(_Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
                game:GetService('TweenService'):Create(_TextLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
                task.delay(0.5, function()
                    _ScreenGui:Destroy()
                end)
            end)
        end

        if u9 then
            v15('R6 detected')
        else
            v15('R15 detected')
        end

        local _ScreenGui2 = Instance.new('ScreenGui')

        _ScreenGui2.Name = 'BangGui'
        _ScreenGui2.Parent = game.CoreGui

        local _Frame2 = Instance.new('Frame')

        _Frame2.Size = UDim2.new(0, 300, 0, 300)
        _Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
        _Frame2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        _Frame2.BorderSizePixel = 0
        _Frame2.Parent = _ScreenGui2

        local _UICorner2 = Instance.new('UICorner')

        _UICorner2.CornerRadius = UDim.new(0, 20)
        _UICorner2.Parent = _Frame2

        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Size = UDim2.new(1, -60, 0, 30)
        _TextLabel2.Position = UDim2.new(0, 10, 0, 0)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.Text = 'Choose'
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel2.Font = Enum.Font.SourceSansSemibold
        _TextLabel2.TextSize = 24
        _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel2.Parent = _Frame2

        local _TextButton = Instance.new('TextButton')

        _TextButton.Size = UDim2.new(0, 30, 0, 30)
        _TextButton.Position = UDim2.new(1, -40, 0, 0)
        _TextButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        _TextButton.Text = 'X'
        _TextButton.Font = Enum.Font.SourceSansBold
        _TextButton.TextSize = 20
        _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.Parent = _Frame2

        local _UICorner3 = Instance.new('UICorner')

        _UICorner3.CornerRadius = UDim.new(0, 10)
        _UICorner3.Parent = _TextButton

        _TextButton.MouseButton1Click:Connect(function()
            _ScreenGui2:Destroy()
        end)

        local _TextButton2 = Instance.new('TextButton')

        _TextButton2.Size = UDim2.new(0, 30, 0, 30)
        _TextButton2.Position = UDim2.new(1, -80, 0, 0)
        _TextButton2.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
        _TextButton2.Text = '-'
        _TextButton2.Font = Enum.Font.SourceSansBold
        _TextButton2.TextSize = 20
        _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton2.Parent = _Frame2

        local _UICorner4 = Instance.new('UICorner')

        _UICorner4.CornerRadius = UDim.new(0, 10)
        _UICorner4.Parent = _TextButton2

        local u24 = false

        _TextButton2.MouseButton1Click:Connect(function()
            u24 = not u24

            if u24 then
                _Frame2:TweenSize(UDim2.new(0, 300, 0, 30), Enum.EasingDirection.In, Enum.EasingStyle.Quint, 0.5)
            else
                _Frame2:TweenSize(UDim2.new(0, 300, 0, 300), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.5)
            end
        end)

        local u25 = nil
        local u26 = nil
        local u27 = nil

        _Frame2.InputBegan:Connect(function(p28)
            if p28.UserInputType == Enum.UserInputType.MouseButton1 or p28.UserInputType == Enum.UserInputType.Touch then
                u25 = true
                u26 = p28.Position
                u27 = _Frame2.Position
            end
        end)
        _Frame2.InputChanged:Connect(function(p29)
            if u25 and (p29.UserInputType == Enum.UserInputType.MouseMovement or p29.UserInputType == Enum.UserInputType.Touch) then
                local v30 = p29.Position - u26

                _Frame2.Position = UDim2.new(u27.X.Scale, u27.X.Offset + v30.X, u27.Y.Scale, u27.Y.Offset + v30.Y)
            end
        end)
        _Frame2.InputEnded:Connect(function(p31)
            if p31.UserInputType == Enum.UserInputType.MouseButton1 or p31.UserInputType == Enum.UserInputType.Touch then
                u25 = false
            end
        end)

        local _ScrollingFrame = Instance.new('ScrollingFrame')

        _ScrollingFrame.Size = UDim2.new(1, -20, 1, -50)
        _ScrollingFrame.Position = UDim2.new(0, 10, 0, 40)
        _ScrollingFrame.BackgroundTransparency = 1
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 300)
        _ScrollingFrame.ScrollBarThickness = 6
        _ScrollingFrame.Parent = _Frame2

        local _UIListLayout = Instance.new('UIListLayout')

        _UIListLayout.Padding = UDim.new(0, 10)
        _UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        _UIListLayout.Parent = _ScrollingFrame

        local v34, v35, v36 = pairs({
            {
                name = 'Bang V2',
                r6 = 'https://pastebin.com/raw/aPSHMV6K',
                r15 = 'https://pastebin.com/raw/1ePMTt9n',
            },
            {
                name = 'Get Banged',
                r6 = 'https://pastebin.com/raw/zHbw7ND1',
                r15 = 'https://pastebin.com/raw/7hvcjDnW',
            },
            {
                name = 'Suck',
                r6 = 'https://pastebin.com/raw/SymCfnAW',
                r15 = 'https://pastebin.com/raw/p8yxRfr4',
            },
            {
                name = 'Face Bang',
                r6 = 'https://pastebin.com/raw/FPu4e2Qh',
                r15 = 'https://pastebin.com/raw/DyPP2tAF',
            },
            {
                name = 'Jerk Off',
                r6 = 'https://pastefy.app/wa3v2Vgm/raw',
                r15 = 'https://pastefy.app/YZoglOyJ/raw',
            },
        })

        while true do
            local u37

            v36, u37 = v34(v35, v36)

            if v36 == nil then
                break
            end

            local _TextButton3 = Instance.new('TextButton')

            _TextButton3.Size = UDim2.new(0.8, 0, 0, 40)
            _TextButton3.BackgroundColor3 = Color3.fromRGB(50, 150, 255)
            _TextButton3.Text = u37.name
            _TextButton3.Font = Enum.Font.SourceSansBold
            _TextButton3.TextSize = 20
            _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton3.Parent = _ScrollingFrame

            local _UICorner5 = Instance.new('UICorner')

            _UICorner5.CornerRadius = UDim.new(0, 10)
            _UICorner5.Parent = _TextButton3

            _TextButton3.MouseButton1Click:Connect(function()
                if u9 then
                    loadstring(game:HttpGet(u37.r6))()
                else
                    loadstring(game:HttpGet(u37.r15))()
                end
            end)
        end
    end,
})

local _Scripts = v4:CreateTab('Scripts', 7733799901)

_Scripts:CreateSection('Use these scripts to troll or impress people in game')
_Scripts:CreateButton({
    Name = 'Super Ring V6',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/h9qremx6'))()
    end,
})
_Scripts:CreateButton({
    Name = 'Fly GUI',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt'))()
    end,
})
_Scripts:CreateButton({
    Name = 'Tool Giver',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub-Backup/main/gametoolgiver.lua'))()
    end,
})
_Scripts:CreateButton({
    Name = 'Touch Fling',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe/main/obf_rf6iQURzu1fqrytcnLBAvW34C9N55kS9g9G3CKz086rC47M6632sEd4ZZYB0AYgV.lua.txt'))()
    end,
})
_Scripts:CreateButton({
    Name = 'BlackHole',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/iirrwzSM'))()
    end,
})

local _ScriptHubs = v4:CreateTab('Script Hubs', 7743866778)

_ScriptHubs:CreateSection('Other script hubs')
_ScriptHubs:CreateButton({
    Name = 'Unixe Hub (Key System)',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/unixetp/explosion/refs/heads/main/keysystem.lua'))()
    end,
})
_ScriptHubs:CreateButton({
    Name = 'NullFire Hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Thebestofhack123/2.0/refs/heads/main/NDS'))()
    end,
})
_ScriptHubs:CreateButton({
    Name = 'CH Hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RobloxHackingProject/CHHub/main/CHHub.lua'))()
    end,
})
_ScriptHubs:CreateButton({
    Name = 'Kater Hub',
    Callback = function()
        loadstring(game:HttpGet('https://katerhub-inc.github.io/scripts/game/KH-NDS.lua'))()
    end,
})
_ScriptHubs:CreateButton({
    Name = 'Tbao Hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubNaturalDisasterSurvival'))()
    end,
})
_ScriptHubs:CreateButton({
    Name = 'Kron Hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/DevKron/Kron_Hub/refs/heads/main/version_1.0'))('')
    end,
})

local _Other = v4:CreateTab('Other', 7733920117)

_Other:CreateSection('My script hub with over 50 games! (No key needed, completely free)')
_Other:CreateButton({
    Name = "zeroidxx's Script Hub",
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/21-xxzerd02/sources/refs/heads/main/scripthub'))()
    end,
})
_Other:CreateSection('Player Settings')
_Other:CreateSlider({
    Name = 'WalkSpeed',
    Range = {16, 1000},
    Increment = 10,
    Suffix = 'Power',
    CurrentValue = 16,
    Flag = 'Slider1',
    Callback = function(p43)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p43
    end,
})
_Other:CreateSlider({
    Name = 'JumpPower',
    Range = {50, 1000},
    Increment = 10,
    Suffix = 'Power',
    CurrentValue = 50,
    Flag = 'Slider1',
    Callback = function(p44)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p44
    end,
})
_Other:CreateButton({
    Name = 'Enable Zero Gravity',
    Callback = function()
        game.Workspace.Gravity = 1
    end,
})
_Other:CreateToggle({
    Name = 'Toggle Infinite Jump',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(_)
        local u45 = true

        game:GetService('UserInputService').JumpRequest:connect(function()
            if u45 then
                game:GetService('Players').LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
            end
        end)

        local _InfiniteJumpOn = CreateButton('Infinite Jump: On', StuffFrame)

        _InfiniteJumpOn.Position = UDim2.new(0, 10, 0, 130)
        _InfiniteJumpOn.Size = UDim2.new(0, 150, 0, 30)

        _InfiniteJumpOn.MouseButton1Click:connect(function()
            local v47 = _InfiniteJumpOn.Text:sub(string.len('Infinite Jump: ') + 1)
            local v48 = v47 == 'Off' and 'On' or (v47 == 'On' and 'Off' or false)

            u45 = v48 == 'On'
            _InfiniteJumpOn.Text = 'Infinite Jump: ' .. v48
        end)
    end,
})
_Other:CreateButton({
    Name = 'TP to Spawn',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-251.645035, 190.999954, 312.64502, -0.707134247, 0, 0.707079291, 0, 1, 0, -0.707079291, 0, -0.707134247)
    end,
})
_Other:CreateButton({
    Name = 'TP to Island',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-111.5, 44.2000008, 29, -1, 0, 0, 0, 1, 0, 0, 0, -1)
    end,
})

local _MiscSettings = v4:CreateTab('Misc./Settings', 8997386997)

_MiscSettings:CreateSection('Click to destroy Axe Hub')
_MiscSettings:CreateButton({
    Name = 'Destroy GUI',
    Callback = function()
        u1:Destroy()
    end,
})

local v50 = gethui()

local function v52(p51)
    if p51.Name == 'Rayfield' then
        p51.Loading.Banner.ImageTransparency = 1
    end
end

v50.ChildAdded:Connect(v52)

local v53 = nil
local v54 = nil

while true do
    local v55

    v54, v55 = v50(v53, v54)

    if v54 == nil then
        break
    end

    v52(v55)
end

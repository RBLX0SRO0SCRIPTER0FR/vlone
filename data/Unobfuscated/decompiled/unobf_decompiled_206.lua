
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/useranewrff/roblox/main/%E9%BB%91%E9%87%91.lua'))()
local _ScreenGui = Instance.new('ScreenGui', getParent)
local _TextLabel = Instance.new('TextLabel', getParent)
local _ = game.Players.LocalPlayer

_ScreenGui.Name = 'LBLG'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Enabled = true
_TextLabel.Name = 'LBL'
_TextLabel.Parent = _ScreenGui
_TextLabel.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel.BackgroundTransparency = 1
_TextLabel.BorderColor3 = Color3.new(0, 0, 0)
_TextLabel.Position = UDim2.new(0.75, 0, 0.01, 0)
_TextLabel.Size = UDim2.new(0, 133, 0, 30)
_TextLabel.Font = Enum.Font.GothamSemibold
_TextLabel.Text = 'TextLabel'
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.TextScaled = true
_TextLabel.TextSize = 14
_TextLabel.TextWrapped = true
_TextLabel.Visible = true

local u4 = _TextLabel
local _Heartbeat = game:GetService('RunService').Heartbeat
local u6 = nil
local u7 = nil
local u8 = {}

local function v11()
    u6 = tick()

    for v9 = #u8, 1, -1 do
        u8[v9 + 1] = u8[v9] >= u6 - 1 and u8[v9] or nil
    end

    u8[1] = u6

    local v10 = tick() - u7 >= 1 and #u8 or #u8 / (tick() - u7)
    local _ = v10 - v10 % 1

    u4.Text = '\u{5317}\u{4eac}\u{65f6}\u{95f4}:' .. os.date('%H') .. '\u{65f6}' .. os.date('%M') .. '\u{5206}' .. os.date('%S')
end

u7 = tick()

_Heartbeat:Connect(v11)

local v12 = v1:MakeWindow({
    Name = '\u{5bfc}\u{7ba1}\u{4e2d}\u{5fc3}',
    HidePremium = false,
    SaveConfig = true,
    IntroText = '\u{539f}\u{795e}\u{542f}\u{52a8}',
    ConfigFolder = '\u{539f}\u{795e}\u{542f}\u{52a8}',
})

game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = '\u{539f}\u{795e}\u{542f}\u{52a8}',
    Text = '\u{539f}\u{795e}\u{542f}\u{52a8}',
    Duration = 5,
})

local v13 = v12:MakeTab({
    Name = '\u{5927}\u{7389}\u{5bfc}\u{5e08}\u{5236}\u{4f5c}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v13:AddParagraph('\u{811a}\u{672c}\u{4e3a}\u{514d}\u{8d39}\u{811a}\u{672c},\u{8bf7}\u{52ff}\u{62ff}\u{53bb}\u{5708}\u{94b1},\u{5708}\u{94b1}\u{7684}\u{4eba}\u{6211}\u{64cd}\u{4f60}\u{5988}')
v13:AddParagraph('\u{5df2}\u{7ecf}\u{5236}\u{4f5c}12\u{4e2a}\u{6708}')
v13:AddParagraph('\u{66f4}\u{65b0}\u{6240}\u{6709}\u{811a}\u{672c}')
v13:AddParagraph('\u{60a8}\u{7684}\u{6ce8}\u{5165}\u{5668}:', ' ' .. identifyexecutor() .. '')
v13:AddParagraph('\u{60a8}\u{5f53}\u{524d}\u{670d}\u{52a1}\u{5668}\u{7684}ID', ' ' .. game.GameId .. '')

local v14 = v12:MakeTab({
    Name = '\u{516c}\u{544a}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v14:AddButton({
    Name = '\u{590d}\u{5236}\u{5927}\u{7389}\u{5bfc}\u{5e08}QQ\u{7fa4}',
    Callback = function()
        setclipboard('855219798')
    end,
})
v14:AddButton({
    Name = '\u{5927}\u{7389}\u{5bfc}\u{5e08}\u{5feb}\u{624b}\u{53f7}',
    Callback = function()
        setclipboard('dayundaoshiyyds')
    end,
})
v14:AddButton({
    Name = '\u{5927}\u{7389}\u{5bfc}\u{5e08}\u{54d4}\u{54e9}\u{54d4}\u{54e9}\u{540d}\u{5b57}\u{548c}UID',
    Callback = function()
        setclipboard('\u{4e2d}\u{56fd}\u{7684}kun,UID:3493083681393072')
    end,
})
v1:MakeNotification({
    Name = '\u{4e50}\u{5b50}\u{811a}\u{672c}',
    Content = '\u{6b22}\u{8fce}\u{4f7f}\u{7528}\u{5bfc}\u{7ba1}\u{4e2d}\u{5fc3}',
    Image = 'rbxassetid://13519683179',
    Time = 2,
})

local v15 = v12:MakeTab({
    Name = '\u{5bfc}\u{7ba1}\u{4e13}\u{533a}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v15:AddButton({
    Name = '\u{5bfc}\u{5e08}\u{4e00}\u{8def}\u{5411}\u{897f}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/xuVCj65y'))()
    end,
})
v15:AddButton({
    Name = 'Nice,nextbots\u{5bfc}\u{7ba1}\u{6c49}\u{5316}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/C87iVu0z'))()
    end,
})
v15:AddButton({
    Name = '\u{5bfc}\u{7ba1}\u{9910}\u{5385}\u{5927}\u{4ea8}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/5r9bpxnR'))()
    end,
})
v15:AddSection({
    Name = '\u{2193}\u{4ee5}\u{4e0b}\u{662f}\u{529f}\u{80fd}\u{4ecb}\u{7ecd}\u{2193}',
})
v15:AddSection({
    Name = '\u{4e00}\u{952e}\u{6536}\u{94b1}',
})
v15:AddSection({
    Name = '\u{73a9}\u{5bb6}\u{5feb}\u{901f}\u{70f9}\u{996a}',
})
v15:AddSection({
    Name = 'NPC\u{81ea}\u{52a8}\u{70f9}\u{996a}',
})

local v16 = v12:MakeTab({
    Name = '\u{73a9}\u{5bb6}-\u{901a}\u{7528}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v16:AddSection({
    Name = '\u{6b22}\u{8fce}',
})
v16:AddSlider({
    Name = '\u{901f}\u{5ea6}',
    Min = 16,
    Max = 200,
    Default = 16,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = '\u{6570}\u{503c}',
    Callback = function(p17)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p17
    end,
})
v16:AddSlider({
    Name = '\u{8df3}\u{8dc3}\u{9ad8}\u{5ea6}',
    Min = 50,
    Max = 200,
    Default = 50,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = '\u{6570}\u{503c}',
    Callback = function(p18)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p18
    end,
})
v16:AddTextbox({
    Name = '\u{8df3}\u{8dc3}\u{9ad8}\u{5ea6}\u{8bbe}\u{7f6e}',
    Default = '',
    TextDisappear = true,
    Callback = function(p19)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p19
    end,
})
v16:AddTextbox({
    Name = '\u{79fb}\u{52a8}\u{901f}\u{5ea6}\u{8bbe}\u{7f6e}',
    Default = '',
    TextDisappear = true,
    Callback = function(p20)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p20
    end,
})
v16:AddTextbox({
    Name = '\u{91cd}\u{529b}\u{8bbe}\u{7f6e}',
    Default = '',
    TextDisappear = true,
    Callback = function(p21)
        game.Workspace.Gravity = p21
    end,
})
v16:AddTextbox({
    Name = '\u{6700}\u{5927}\u{8840}\u{91cf}',
    Default = '',
    TextDisappear = true,
    Callback = function(p22)
        game.Players.LocalPlayer.Character.Humanoid.MaxHealth = p22
    end,
})
v16:AddTextbox({
    Name = '\u{5f53}\u{524d}\u{8840}\u{91cf}',
    Default = '',
    TextDisappear = true,
    Callback = function(p23)
        game.Players.LocalPlayer.Character.Humanoid.Health = p23
    end,
})
v16:AddToggle({
    Name = '\u{591c}\u{89c6}',
    Default = false,
    Callback = function(p24)
        if p24 then
            game.Lighting.Ambient = Color3.new(1, 1, 1)
        else
            game.Lighting.Ambient = Color3.new(0, 0, 0)
        end
    end,
})
v16:AddToggle({
    Name = '\u{7a7f}\u{5899}',
    Default = false,
    Callback = function(p25)
        if p25 then
            Noclip = true
            Stepped = game.RunService.Stepped:Connect(function()
                if Noclip ~= true then
                    Stepped:Disconnect()
                else
                    local v26, v27, v28 = pairs(game.Workspace:GetChildren())

                    while true do
                        local v29

                        v28, v29 = v26(v27, v28)

                        if v28 == nil then
                            break
                        end
                        if v29.Name == game.Players.LocalPlayer.Name then
                            local v30, v31, v32 = pairs(game.Workspace[game.Players.LocalPlayer.Name]:GetChildren())

                            while true do
                                local v33

                                v32, v33 = v30(v31, v32)

                                if v32 == nil then
                                    break
                                end
                                if v33:IsA('BasePart') then
                                    v33.CanCollide = false
                                end
                            end
                        end
                    end
                end
            end)
        else
            Noclip = false
        end
    end,
})
v16:AddButton({
    Name = '\u{98de}\u{884c}v3',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/GLaG6BGf'))()
    end,
})
v16:AddButton({
    Name = '\u{5f00}\u{53d1}\u{5de5}\u{5177}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/U27yQRxS'))()
    end,
})
v16:AddButton({
    Name = '\u{65cb}\u{8f6c}\u{78b0}\u{5230}\u{522b}\u{4eba},\u{522b}\u{4eba}\u{4f1a}\u{560e}\u{5c41}(\u{5bfc}\u{7ba1}\u{5236}\u{4f5c})',
    Callback = function()
        local _ScreenGui2 = Instance.new('ScreenGui')
        local _Frame = Instance.new('Frame')
        local _TextLabel2 = Instance.new('TextLabel')
        local _TextButton = Instance.new('TextButton')

        _ScreenGui2.Parent = game.CoreGui
        _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _Frame.Parent = _ScreenGui2
        _Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _Frame.Position = UDim2.new(0.5, -100, 0.5, -50)
        _Frame.Size = UDim2.new(0, 200, 0, 100)
        _Frame.Active = true
        _Frame.Draggable = true
        _TextLabel2.Parent = _Frame
        _TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel2.Size = UDim2.new(1, 0, 0.5, 0)
        _TextLabel2.Font = Enum.Font.SourceSans
        _TextLabel2.Text = '\u{65cb}\u{8f6c}\u{7529}\u{98de}\u{6a21}\u{5f0f}'
        _TextLabel2.TextColor3 = Color3.fromRGB(0, 0, 0)
        _TextLabel2.TextSize = 14
        _TextButton.Parent = _Frame
        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        _TextButton.Position = UDim2.new(0.25, 0, 0.5, 0)
        _TextButton.Size = UDim2.new(0.5, 0, 0.5, 0)
        _TextButton.Font = Enum.Font.SourceSans
        _TextButton.Text = '\u{5f00}\u{542f}'
        _TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton.TextSize = 14

        local u38 = false

        local function v39()
            u38 = not u38

            if u38 then
                _TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                _TextButton.Text = '\u{5173}\u{95ed}'
            else
                _TextButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                _TextButton.Text = '\u{5f00}\u{542f}'
            end
        end

        _TextButton.MouseButton1Click:Connect(v39)

        local _LocalPlayer = game.Players.LocalPlayer
        local u41 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
        local v42 = u41
        local u43 = u41.WaitForChild(v42, 'Humanoid')
        local u44 = 360
        local u45 = 0

        local function v46()
            if u38 then
                u45 = u45 + u44 * 0.016666666666666666
                u41.HumanoidRootPart.CFrame = u41.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(u44 * 0.016666666666666666), 0)
            end
        end
        local function v50(p47)
            if u38 and p47.Parent and p47.Parent:FindFirstChild('Humanoid') then
                local _Humanoid = p47.Parent.Humanoid

                if _Humanoid ~= u43 then
                    local v49 = (p47.Position - u41.HumanoidRootPart.Position).Unit * u45 * 10

                    _Humanoid:TakeDamage(10)

                    _Humanoid.Sit = true
                    _Humanoid.PlatformStand = true
                    _Humanoid.RootPart.Velocity = v49
                end
            end
        end

        game:GetService('RunService').RenderStepped:Connect(v46)

        local v51 = u41
        local v52, v53, v54 = pairs(u41.GetDescendants(v51))

        while true do
            local v55

            v54, v55 = v52(v53, v54)

            if v54 == nil then
                break
            end
            if v55:IsA('BasePart') then
                v55.Touched:Connect(v50)
            end
        end
    end,
})
v16:AddButton({
    Name = '\u{539f}\u{795e}\u{542f}\u{52a8}-\u{8c28}\u{614e}\u{4f7f}\u{7528}(\u{5bfc}\u{7ba1}\u{5236}\u{4f5c})',
    Callback = function()
        local _ScreenGui3 = Instance.new('ScreenGui')

        _ScreenGui3.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

        local _TextButton2 = Instance.new('TextButton')

        _TextButton2.Parent = _ScreenGui3
        _TextButton2.Size = UDim2.new(0.2, 0, 0.1, 0)
        _TextButton2.Position = UDim2.new(0.4, 0, 0.45, 0)
        _TextButton2.Text = '\u{539f}\u{795e}\u{542f}\u{52a8}'
        _TextButton2.TextColor3 = Color3.new(1, 1, 1)
        _TextButton2.BackgroundColor3 = Color3.new(0, 0, 0)

        _TextButton2.MouseButton1Click:Connect(function()
            game.Players.LocalPlayer:Kick('op\u{76f4}\u{63a5}\u{7ed9}\u{6211}\u{5750}\u{4e0b}')
        end)
    end,
})
v16:AddButton({
    Name = '\u{6b7b}\u{4ea1}\u{7b14}\u{8bb0}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/yuihghghg/siwangbook/main/%E6%AD%BB%E4%BA%A1%E7%AC%94%E8%AE%B0(1).txt'))()
    end,
})
v16:AddButton({
    Name = '\u{901a}\u{7528}aimbot',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/useranewrff/roblox/main/aimbot.lua'))()
    end,
})
v16:AddButton({
    Name = 'infiniteyield',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source', true))()
    end,
})
v16:AddButton({
    Name = '\u{66ff}\u{8eab}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/SkrillexMe/SkrillexLoader/main/SkrillexLoadMain'))()
    end,
})
v16:AddButton({
    Name = '\u{8f6c}\u{5708}fling GUI',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/r97d7dS0', true))()
    end,
})
v16:AddButton({
    Name = '\u{9501}\u{5b9a}fling',
    Callback = function()
        loadstring(game:HttpGet('https://scriptblox.com/raw/Universal-Script-Best-Target-Fling-10816'))()
    end,
})
v16:AddButton({
    Name = '\u{722c}\u{5899}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/zXk4Rq2r'))()
    end,
})
v16:AddButton({
    Name = '\u{70b9}\u{51fb}\u{4f20}\u{9001}\u{5de5}\u{5177}',
    Callback = function()
        mouse = game.Players.LocalPlayer:GetMouse()
        tool = Instance.new('Tool')
        tool.RequiresHandle = false
        tool.Name = '[FE] TELEPORT TOOL'

        tool.Activated:connect(function()
            local v58 = mouse.Hit + Vector3.new(0, 2.5, 0)
            local v59 = CFrame.new(v58.X, v58.Y, v58.Z)

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v59
        end)

        tool.Parent = game.Players.LocalPlayer.Backpack
    end,
})
v16:AddButton({
    Name = '\u{65e0}\u{654c}',
    Callback = function()
        local _LocalPlayer2 = game:GetService('Players').LocalPlayer

        if _LocalPlayer2.Character:FindFirstChild('Head') then
            local _Character = _LocalPlayer2.Character

            _Character.Archivable = true

            local v62 = _Character:Clone()

            v62.Parent = workspace
            _LocalPlayer2.Character = v62

            wait(2)

            local _Humanoid2 = _Character:FindFirstChildWhichIsA('Humanoid')
            local v64 = _Humanoid2
            local u65 = _Humanoid2.Clone(v64)

            u65.Parent = _Character
            u65.RequiresNeck = false
            _Humanoid2.Parent = nil

            wait(2)

            _LocalPlayer2.Character = _Character

            v62:Destroy()
            wait(1)

            local v66 = u65

            u65.GetPropertyChangedSignal(v66, 'Health'):Connect(function()
                if u65.Health <= 0 then
                    _Humanoid2.Parent = _LocalPlayer2.Character

                    wait(1)
                    _Humanoid2:Destroy()
                end
            end)

            workspace.CurrentCamera.CameraSubject = _Character

            if _Character:FindFirstChild('Animate') then
                _Character.Animate.Disabled = true

                wait(0.1)

                _Character.Animate.Disabled = false
            end

            _LocalPlayer2.Character:FindFirstChild('Head'):Destroy()
        end
    end,
})
v16:AddButton({
    Name = '\u{7529}\u{98de}\u{522b}\u{4eba}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/GnvPVBEi'))()
    end,
})
v16:AddButton({
    Name = '\u{5168}\u{56fe}\u{7529}\u{98de}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/0JjNXtgN'))()
    end,
})
v16:AddButton({
    Name = '\u{8303}\u{56f4}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/w5dTQRqr'))()
    end,
})
v16:AddButton({
    Name = '\u{9632}\u{6b62}\u{6389}\u{7ebf}\u{ff08}\u{53cd}\u{6302}\u{673a}\u{ff09}',
    Callback = function()
        print('Anti Afk On')

        local _VirtualUser = game:GetService('VirtualUser')

        game:GetService('Players').LocalPlayer.Idled:connect(function()
            _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            wait(1)
            _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end)
    end,
})
v16:AddButton({
    Name = '\u{5de5}\u{5177}\u{5305}',
    Callback = function()
        loadstring(game:HttpGet('https://cdn.wearedevs.net/scripts/BTools.txt'))()
    end,
})
v16:AddButton({
    Name = '\u{900f}\u{89c6}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/MA8jhPWT'))()
    end,
})
v16:AddButton({
    Name = '\u{98de}\u{8f66}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/MHE1cbWF'))()
    end,
})
v16:AddButton({
    Name = '\u{7529}\u{98de}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/GnvPVBEi'))()
    end,
})
v16:AddButton({
    Name = '\u{65e0}\u{9650}\u{8df3}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/V5PQy3y0', true))()
    end,
})
v16:AddButton({
    Name = '\u{4eba}\u{7269}\u{65e0}\u{654c}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/H3RLCWWZ'))()
    end,
})
v16:AddButton({
    Name = '\u{9690}\u{8eab}(E)',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/nwGEvkez'))()
    end,
})
v16:AddButton({
    Name = '\u{7535}\u{8111}\u{952e}\u{76d8}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt', true))()
    end,
})
v16:AddButton({
    Name = '\u{98de}\u{884c}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/U27yQRxS'))()
    end,
})
v16:AddButton({
    Name = '\u{4f2a}\u{540d}\u{8bf4}\u{8bdd}',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.ga/zCFEwaYq/raw', true))()
    end,
})
v16:AddButton({
    Name = '\u{8e0f}\u{7a7a}\u{884c}\u{8d70}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/Float'))()
    end,
})
v16:AddButton({
    Name = '\u{900f}\u{89c6}',
    Callback = function()
        loadstring(game:GetObjects('rbxassetid://10092697033')[1].Source)()
    end,
})
v16:AddButton({
    Name = '\u{963f}\u{5c14}\u{5b99}\u{65af}V3.0 UI',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/Arceus%20X%20V3'))()
    end,
})
v16:AddButton({
    Name = '\u{8f6c}\u{8d77}\u{6765}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/r97d7dS0', true))()
    end,
})
v16:AddButton({
    Name = '\u{7acb}\u{5373}\u{6b7b}\u{4ea1}',
    Callback = function()
        game.Players.LocalPlayer.Character.Humanoid.Health = 0
    end,
})
v16:AddButton({
    Name = 'c00l\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/BirthScripts/Scripts/main/c00l.lua'))()
    end,
})
v16:AddButton({
    Name = 'Dex',
    Callback = function()
        getgenv().Key = 'Bash'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/MC%3AIY%20Dex', true))()
    end,
})
v16:AddButton({
    Name = 'backdoor',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/iK4oS/backdoor.exe/master/source.lua', true))()
    end,
})
v16:AddButton({
    Name = '\u{56de}\u{6ee1}\u{8840}-\u{865a}\u{5047}\u{6548}\u{679c}',
    Callback = function()
        game.Players.LocalPlayer.Character.Humanoid.Health = 10000
    end,
})
v16:AddButton({
    Name = '\u{73a9}\u{5bb6}\u{52a8}\u{4f5c}',
    Callback = function()
        getgenv().she = '\u{4f5c}\u{8005}\u{5c0f}\u{76db}\u{84dd}\u{514d}\u{8d39}\u{8bf7}\u{52ff}\u{5012}\u{5356}'

        loadstring(game:HttpGet('https://pastebin.com/raw/Zj4NnKs6'))()
    end,
})

local v68 = v12:MakeTab({
    Name = 'doors',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v68:AddButton({
    Name = '\u{76ee}\u{524d}\u{6700}\u{5f3a}ms hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/mstudio45/MSDOORS/main/MSHUB_Loader.lua', true))()
    end,
})
v68:AddButton({
    Name = 'bobhub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/KINGHUB01/BlackKing-obf/main/Doors%20Blackking%20And%20BobHub'))()
    end,
})
v68:AddButton({
    Name = 'darkrai',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Darkrai-X/main/Games/Doors'))()
    end,
})
v68:AddButton({
    Name = '\u{9648}\u{811a}\u{672c}\u{7684}\u{95e8}2.0',
    Callback = function()
        loadstring('loadstring(game:HttpGet("https://pastebin.com/raw/b0c0DxqU"))()')()
    end,
})
v68:AddButton({
    Name = 'eyes\u{5341}\u{5b57}\u{67b6}-\u{6e29}\u{8fea}\u{63d0}\u{4f9b}',
    Callback = function()
        loadstring('loadstring(game:HttpGet("https://pastebin.com/raw/S1m61ac8"))()')()
    end,
})
v68:AddButton({
    Name = '\u{79d1}\u{6280}\u{5341}\u{5b57}\u{67b6}-\u{6e29}\u{8fea}\u{63d0}\u{4f9b}',
    Callback = function()
        loadstring('loadstring(game:HttpGet("https://pastebin.com/raw/aKndLfbz"))()')()
    end,
})
v68:AddButton({
    Name = '\u{8d85}\u{7ea7}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Fazedrab/EntitySpawner/main/doors(orionlib).lua'))()
    end,
})
v68:AddButton({
    Name = '\u{8d85}\u{7ea7}\u{811a}\u{672c}\u{5c0f}\u{4e91}\u{6c49}\u{5316}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/XiaoYunCN/EntitySpawner/main/doors(orionlib).lua'))()
    end,
})
v68:AddButton({
    Name = '\u{4fee}\u{6539}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/sponguss/Doors-Entity-Replicator/main/source.lua'))()
    end,
})
v68:AddButton({
    Name = '\u{5fae}\u{5c71}doors',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/uHHp8fzS'))()
    end,
})
v68:AddButton({
    Name = '\u{4e91}doors',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/XiaoYunCN/EntitySpawner/main/doors(orionlib).lua'))()
    end,
})
v68:AddButton({
    Name = 'kING_HUB',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/R8QMbhzv'))()
    end,
})
v68:AddButton({
    Name = '\u{767d}',
    Callback = function()
        _G['\u{767d}\u{811a}\u{672c}\u{4f5c}\u{8005}\u{4fee}\u{72d7}'] = 'xdjhadgdsrfcyefjhsadcctyseyr6432478rudghfvszhxcaheey'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/wev666666/baijiaobengV2.0beta/main/%E7%99%BD%E8%84%9A%E6%9C%ACbeta', true))()
    end,
})
v68:AddButton({
    Name = '\u{4e0d}\u{53ef}\u{80fd}\u{6a21}\u{5f0f}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Ukazix/impossible-mode/main/Protected_79.lua.txt'))()
    end,
})
v68:AddButton({
    Name = 'Endless\u{6a21}\u{5f0f}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/check78/worldcuuuup/main/Script.lua'))()
    end,
})
v68:AddButton({
    Name = '\u{7269}\u{54c1}\u{590d}\u{5236}\u{67aa}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/MrNeRD0/Doors-Hack/main/EverythingGunByNeRD.lua'))()
    end,
})
v68:AddButton({
    Name = '\u{63a7}\u{5236}\u{7269}\u{54c1}\u{5927}\u{5c0f}\u{67aa}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/MrNeRD0/Doors-Hack/main/SizeChangerByNerd.lua'))()
    end,
})
v68:AddButton({
    Name = '\u{9999}\u{8549}\u{67aa}(\u{53ef}\u{5728}\u{56f0}\u{96be}\u{6a21}\u{5f0f}\u{53d1}\u{5c04}\u{9999}\u{8549})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/MrNeRD0/Doors-Hack/main/BananaGunByNerd.lua'))()
    end,
})
v68:AddButton({
    Name = '\u{624b}\u{6301}\u{81ed}\u{732b}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/K0t1n/Public/main/Maxwell%20Plushie'))()
    end,
})
v68:AddButton({
    Name = '\u{78c1}\u{94c1}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/MrNeRD0/Doors-Hack/main/MagnetByNerd.lua'))()
    end,
})
v68:AddButton({
    Name = '\u{5237}\u{602a}\u{83dc}\u{5355}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cbhlyy/lyycbh/main/shuaguai'))()
    end,
})
v68:AddButton({
    Name = 'DOORS\u{53d8}\u{8eab}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ChronoAccelerator/Public-Scripts/main/Morphing/MorphScript.lua'))()
    end,
})
v68:AddButton({
    Name = '\u{8036}\u{7a23}\u{5341}\u{5b57}\u{67b6}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cbhlyy/lyycbh/main/shizi2'))()
    end,
})
v68:AddButton({
    Name = '\u{7d2b}\u{5149}\u{5341}\u{5b57}\u{67b6}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cbhlyy/lyycbh/main/shizi3'))()
    end,
})
v68:AddButton({
    Name = '\u{4e07}\u{5723}\u{8282}\u{5341}\u{5b57}\u{67b6}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cbhlyy/lyycbh/main/shizi4'))()
    end,
})
v68:AddButton({
    Name = '\u{666e}\u{901a}\u{5341}\u{5b57}\u{67b6}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cbhlyy/lyycbh/main/shizizhen'))()
    end,
})
v12:MakeTab({
    Name = '\u{538b}\u{529b}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cracklua/cracks/m/WTpressure'))()
    end,
})
v12:MakeTab({
    Name = '\u{514b}\u{9686}\u{5927}\u{4ea8}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/G1btpCxx'))()
    end,
})
v12:MakeTab({
    Name = '\u{5143}\u{7d20}\u{5927}\u{4ea8}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraIsMe/ToraIsMe/main/0ultra', true))()
    end,
})
v12:MakeTab({
    Name = '\u{5728}\u{62ab}\u{8428}\u{5e97}\u{5de5}\u{4f5c}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/xQTtE6D9'))()
    end,
})

local v69 = v12:MakeTab({
    Name = '\u{5730}\u{72f1}\u{5854}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v69:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/BbVHjH56'))()
    end,
})
v69:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/TrixAde/Proxima-Hub/main/Main.lua'))()
    end,
})

local v70 = v12:MakeTab({
    Name = '3008',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v70:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ttuws/New/main/tom3008new.txt'))()
    end,
})
v70:AddButton({
    Name = 'script 2',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/Wp3vYHQZ'))()
    end,
})
v12:MakeTab({
    Name = '\u{5927}\u{529b}\u{58eb}\u{6a21}\u{62df}\u{5668}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/Strongman'))()
    end,
})
v12:MakeTab({
    Name = '\u{52a8}\u{6f2b}\u{7403}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        getgenv().visualizer = true

        loadstring(game:HttpGet('https://raw.githubusercontent.com/1f0yt/community/main/RedCircleBlock'))()
    end,
})
v12:MakeTab({
    Name = '\u{5854}\u{9632}\u{6a21}\u{62df}\u{5668}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Alan0947383/Demonic-HUB-V2/main/S-C-R-I-P-T.lua', true))()
    end,
})
v12:MakeTab({
    Name = '\u{5395}\u{6240}\u{5854}\u{9632}\u{6a21}\u{62df}\u{5668}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/MasterTownship/Script-Roblox/main/Fr2.lua'))()
    end,
})

local v71 = v12:MakeTab({
    Name = '\u{5fcd}\u{8005}\u{4f20}\u{5947}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v71:AddButton({
    Name = 'venture hub',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/KG8AvF9h'))()
    end,
})
v71:AddButton({
    Name = 'sky hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/arlists/Sky-Hub/main/Main', true))()
    end,
})
v71:AddButton({
    Name = 'proxima hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/TrixAde/Proxima-Hub/main/Main.lua'))()
    end,
})
v71:AddButton({
    Name = 'BT',
    Callback = function()
        loadstring(game:HttpGet('https://btteam.net/scripts-auth/', true))()
    end,
})
v71:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{6325}\u{821e}',
    Default = false,
    Callback = function(p72)
        autoswing = p72

        if autoswing then
            swinging()
        end
    end,
})
v71:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{552e}\u{5356}',
    Default = false,
    Callback = function(p73)
        autosell = p73

        if autosell then
            selling()
        end
    end,
})
v71:AddToggle({
    Name = '\u{5b58}\u{6ee1}\u{4e86}\u{81ea}\u{52a8}\u{552e}\u{5356}',
    Default = false,
    Callback = function(p74)
        autosellmax = p74

        if autosellmax then
            maxsell()
        end
    end,
})
v71:AddSection({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{529f}\u{80fd}',
})
v71:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{5251}',
    Default = false,
    Callback = function(p75)
        autobuyswords = p75

        if autobuyswords then
            buyswords()
        end
    end,
})
v71:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{8170}\u{5e26}',
    Default = false,
    Callback = function(p76)
        autobuybelts = p76

        if autobuybelts then
            buybelts()
        end
    end,
})
v71:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{79f0}\u{53f7}\u{ff08}\u{7b49}\u{7ea7}\u{ff09}',
    Default = false,
    Callback = function(p77)
        autobuyranks = p77

        if autobuyranks then
            buyranks()
        end
    end,
})
v71:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{5fcd}\u{672f}',
    Default = false,
    Callback = function(p78)
        autobuyskill = p78

        if autobuyskill then
            buyskill()
        end
    end,
})
v71:AddToggle({
    Name = '\u{81ea}\u{52a8}\u{8d2d}\u{4e70}\u{ff08}\u{5168}\u{90e8}\u{6253}\u{5f00}\u{5c31}\u{884c}\u{ff09}',
    Default = false,
    Callback = function(p79)
        autobuyshurikens = p79

        if autobuyshurikens then
            buyshurikens()
        end
    end,
})
v71:AddButton({
    Name = '\u{89e3}\u{9501}\u{6240}\u{6709}\u{5c9b}',
    Callback = function()
        local v80 = next
        local v81, v82 = game.workspace.islandUnlockParts:GetChildren()

        while true do
            local v83

            v82, v83 = v80(v81, v82)

            if v82 == nil then
                break
            end
            if v83 then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v83.islandSignPart.CFrame

                wait(0.5)
            end
        end
    end,
})

local v84 = v12:MakeTab({
    Name = '\u{6781}\u{901f}\u{4f20}\u{5947}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v84:AddButton({
    Name = '\u{9752}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/kkaaccnnbb/money/main/fix'))()
    end,
})
v84:AddButton({
    Name = 'scpits2',
    Callback = function()
        loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/lux933/Arch/main/Utilities/loader.lua'))()
    end,
})
v84:AddButton({
    Name = '\u{811a}\u{672c}\u{4e09}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/TrixAde/Proxima-Hub/main/Main.lua'))()
    end,
})
v84:AddButton({
    Name = '\u{5251}\u{5ba2}v4\u{2014}roblox\u{52a0}\u{5165}\u{7fa4}\u{4e3b}\u{5251}\u{5ba2}\u{624d}\u{53ef}\u{7528}',
    Callback = function()
        jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
        jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
        jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
    end,
})
v84:AddButton({
    Name = '\u{5f00}\u{542f}\u{5361}\u{5ba0}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/uR6azdQQ'))()
    end,
})
v84:AddButton({
    Name = '\u{81ea}\u{52a8}\u{91cd}\u{751f}\u{548c}\u{81ea}\u{52a8}\u{5237}\u{7b49}\u{7ea7}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/AyeCYbT6'))()
    end,
})
v84:AddSection({
    Name = '\u{4f20}\u{9001}\u{5c9b}\u{5c7f}',
})
v84:AddButton({
    Name = '\u{8fd4}\u{8fd8}\u{51fa}\u{751f}\u{5c9b}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-9682.98828125, 58.87917709350586, 3099.033935546875)
    end,
})
v84:AddButton({
    Name = '\u{767d}\u{96ea}\u{57ce}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-9676.138671875, 58.87917709350586, 3782.69384765625)
    end,
})
v84:AddButton({
    Name = '\u{7194}\u{5ca9}\u{57ce}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-11054.96875, 216.83917236328125, 4898.62841796875)
    end,
})
v84:AddButton({
    Name = '\u{4f20}\u{5947}\u{516c}\u{8def}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-13098.87109375, 216.83917236328125, 5907.6279296875)
    end,
})

local v85 = v12:MakeTab({
    Name = '\u{9ca8}\u{53e3}\u{6c42}\u{751f}2',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v85:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Luces245434/script/main/sharkbite2'))()
    end,
})
v85:AddDropdown({
    Name = '\u{514d}\u{8d39}\u{8239}\u{53ea}',
    Default = '1',
    [u4] = {
        'DuckyBoatBeta',
        'DuckyBoat',
        'BlueCanopyMotorboat',
        'BlueWoodenMotorboat',
        'UnicornBoat',
        'Jetski',
        'RedMarlin',
        'Sloop',
        'TugBoat',
        'SmallDinghyMotorboat',
        'JetskiDonut',
        'Marlin',
        'TubeBoat',
        'FishingBoat',
        'VikingShip',
        'SmallWoodenSailboat',
        'RedCanopyMotorboat',
        'Catamaran',
        'CombatBoat',
        'TourBoat',
        'Duckmarine',
        'PartyBoat',
        'MilitarySubmarine',
        'GingerbreadSteamBoat',
        'Sleigh2022',
        'Snowmobile',
        'CruiseShip',
    },
    Callback = function(p86)
        game:GetService('ReplicatedStorage').EventsFolder.BoatSelection.UpdateHostBoat:FireServer(p86)
    end,
})
v85:AddButton({
    Name = '\u{81ea}\u{52a8}\u{6740}\u{9ca8}\u{9c7c}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}--\u{6709}bug',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Sw1ndlerScripts/RobloxScripts/main/Misc%20Scripts/sharkbite2.lua', true))()
    end,
})

local v87 = v12:MakeTab({
    Name = "Sol's RNG",
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v87:AddButton({
    Name = 'script 1',
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ThacG/EruditeHub/main/Sol's%20RNG/V2"))()
    end,
})
v87:AddButton({
    Name = 'hoho',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI'))()
    end,
})

local v88 = v12:MakeTab({
    Name = '\u{6c7d}\u{8f66}\u{7ecf}\u{9500}\u{5927}\u{4ea8}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v88:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Marco8642/science/main/car%20dealer', true))()
    end,
})
v88:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/F347-FB/Roblox/main/Loader'))()
    end,
})

local v89 = v12:MakeTab({
    Name = '\u{9a7e}\u{9a76}\u{5e1d}\u{56fd}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v89:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Qrto1/working/main/pc'))()
    end,
})
v89:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cool83birdcarfly02six/Lightux/main/README.md', true))()
    end,
})
v89:AddButton({
    Name = 'scpits 3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Qrto1/working/main/pc'))()
    end,
})
v12:MakeTab({
    Name = '\u{5c18}\u{571f}\u{98de}\u{626c}\u{7684}\u{65c5}\u{884c}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/artemy133563/Utilities/main/ADustyTrip'))()
    end,
})

local v90 = v12:MakeTab({
    Name = '\u{4e3b}\u{9898}\u{516c}\u{56ed}\u{5927}\u{4ea8}\u{4e8c}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v90:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Valenity/ParadiseHub-Open-Source/main/FuckCheater.Fun!'))()
    end,
})
v90:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/MaxproGlitcher/Script-Theme-Park-Tycoon-2/main/by%20MaxTheme-Park-Tycoon-2'))()
    end,
})

local v91 = v12:MakeTab({
    Name = 'FE\u{811a}\u{672c}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v91:AddButton({
    Name = 'C00lgui',
    Callback = function()
        loadstring(game:GetObjects('rbxassetid://8127297852')[1].Source)()
    end,
})
v91:AddButton({
    Name = '1x1x1x1',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/JipYNCht', true))()
    end,
})
v91:AddButton({
    Name = '\u{52a8}\u{753b}\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Animation-Hub/main/Animation%20Gui', true))()
    end,
})
v91:AddButton({
    Name = '\u{5e7d}\u{7075}\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/GhostHub'))()
    end,
})
v91:AddButton({
    Name = '\u{8718}\u{86db}\u{4fa0}\u{722c}\u{5899}\u{914d}\u{5408}\u{952e}\u{76d8}\u{811a}\u{672c}\u{6309}c',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/2X0hKUgq', true))()
    end,
})
v91:AddButton({
    Name = '\u{94c1}\u{62f3}\u{6253}\u{6b7b}\u{4f60}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe/main/obf_rf6iQURzu1fqrytcnLBAvW34C9N55kS9g9G3CKz086rC47M6632sEd4ZZYB0AYgV.lua.txt', true))()
    end,
})
v91:AddButton({
    Name = '\u{58f0}\u{97f3}\u{64ad}\u{653e}\u{5668}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/GEianeKX'))()
    end,
})
v91:AddButton({
    Name = 'NA\u{7ba1}\u{7406}\u{5458}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source'))()
    end,
})
v91:AddSection({
    Name = '\u{4e0b}\u{9762}\u{662f}\u{53d8}\u{8eab}fe',
})
v91:AddButton({
    Name = 'reaper',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/5rVDct9n'))()
    end,
})
v91:AddButton({
    Name = 'snas',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/i0yEjAry'))()
    end,
})
v91:AddButton({
    Name = 'FE\u{6b7b}\u{4f8d}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/NVvdEySK'))()
    end,
})
v91:AddButton({
    Name = 'FE Knife',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/uAnpMVZR'))()
    end,
})
v91:AddButton({
    Name = 'Void BOSS',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/uP0MV6As'))()
    end,
})
v91:AddButton({
    Name = '\u{53d8}\u{5927}\u{53d8}\u{5c0f}\u{771f}\u{7684}\u{5947}\u{5999}\u{ff5e}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/yRyNgpGE'))()
    end,
})
v91:AddButton({
    Name = 'FE PUNCH',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/gBrRFj8K'))()
    end,
})
v91:AddButton({
    Name = 'FE DEATH',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/sUcgGXkC'))()
    end,
})
v91:AddButton({
    Name = '\u{70b8}\u{670d}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/eU2wngHG'))()
    end,
})
v91:AddButton({
    Name = 'FE Giant AXE',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.ga/lrjtanrp/raw', true))()
    end,
})
v91:AddButton({
    Name = 'FE Saitama',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/HgbE1e6E'))()
    end,
})
v91:AddButton({
    Name = 'FE giant eye',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/nXEnZrdH'))()
    end,
})
v91:AddButton({
    Name = 'FE\u{5e05}\u{6c14}\u{5c0f}\u{5200}\u{5200}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/PTQQGkYG'))()
    end,
})
v91:AddButton({
    Name = 'FE\u{6708}\u{4eae}\u{4e4b}\u{5203}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/rTSxZGSQ'))()
    end,
})
v91:AddButton({
    Name = 'Among us\u{ff08}\u{9006}\u{5929}\u{ff09}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/f1LTmTPZ'))()
    end,
})

local v92 = v12:MakeTab({
    Name = '\u{5ba0}\u{7269}\u{6a21}\u{62df}\u{5668}99',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v92:AddButton({
    Name = 'redz-hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/PetSimulator99/main/redz9999.lua'))()
    end,
})
v92:AddButton({
    Name = 'zaphub',
    Callback = function()
        loadstring(game:HttpGet('https://zaphub.xyz/Exec'))()
    end,
})
v92:AddButton({
    Name = 'hoho',
    Callback = function()
        _G.HohoVersion = 'v3'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI'))()
    end,
})

local v93 = v12:MakeTab({
    Name = 'gunfight arean',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v93:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubGunfightArena'))()
    end,
})
v93:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/FL5mxhtj/raw', true))()
    end,
})

local v94 = v12:MakeTab({
    Name = 'BREAK IN 2',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v94:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RScriptz/RobloxScripts/main/BreakIn2.lua'))()
    end,
})
v94:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet('https://freenote.biz/raw/80jXm2Q0a7', true))()
    end,
})

local v95 = v12:MakeTab({
    Name = 'By\u{624b}\u{8155}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v95:AddButton({
    Name = 'LOS HUB',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/limaspeedy/limaspeedy/main/HubLDS'))()
    end,
})
v95:AddButton({
    Name = 'project',
    Callback = function()
        loadstring(game:HttpGet('https://btteam.net/scripts-auth/', true))()
    end,
})
v95:AddButton({
    Name = 'Flame',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/limaspeedy/limaspeedy/main/HubLDS'))()
    end,
})
v95:AddButton({
    Name = 'script 4',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ThisIsTuff/Main/main/TuffMain.lua'))()
    end,
})

local v96 = v12:MakeTab({
    Name = '\u{529b}\u{91cf}\u{4f20}\u{5947}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v96:AddButton({
    Name = '\u{5251}\u{5ba2}v4-\u{52a0}\u{5165}roblox\u{5251}\u{5ba2}\u{7fa4}\u{7ec4}\u{624d}\u{53ef}\u{7528}',
    Callback = function()
        jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
        jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
        jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
    end,
})
v96:AddButton({
    Name = ' speed HUB x',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ahmadsgamer2/Script--Game/main/Muscle-Legends', true))()
    end,
})
v96:AddButton({
    Name = '\u{4fee}\u{6539}\u{529b}\u{91cf}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GamerScripter/Game-Hub/main/loader'))()
    end,
})
v96:AddButton({
    Name = '\u{529b}\u{91cf}\u{4f20}\u{5947}',
    Callback = function()
        loadstring(game:GetObjects('rbxassetid://10048914323')[1].Source)()
    end,
})
v96:AddButton({
    Name = '\u{5251}\u{5ba2}v4\u{2014}\u{2014}roblox\u{52a0}\u{5165}\u{7fa4}\u{7ec4}\u{5251}\u{5ba2}\u{624d}\u{53ef}\u{7528}',
    Callback = function()
        jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
        jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
        jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
    end,
})

local v97 = v12:MakeTab({
    Name = '\u{5f69}\u{8679}\u{670b}\u{53cb}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v97:AddButton({
    Name = '\u{5f69}\u{8679}\u{670b}\u{53cb}\u{7b2c}1\u{7ae0}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Ihaveash0rtnamefordiscord/BorkWare/main/Scripts/' .. game.GameId .. '.lua'))(' Watermelon ? ')
    end,
})
v97:AddButton({
    Name = '\u{5f69}\u{8679}\u{670b}\u{53cb}\u{7b2c}2\u{7ae0}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraIsMe/ToraIsMe/main/0rainbow'))()
    end,
})
v12:MakeTab({
    Name = '\u{6b66}\u{5668}\u{5e93}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'aimbot',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/useranewrff/roblox/main/aimbot.lua'))()
    end,
})
v12:MakeTab({
    Name = '\u{5403}\u{6389}\u{4e16}\u{754c}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AyoReaper/Reaper-Hub/main/loader.lua'))()
    end,
})
v12:MakeTab({
    Name = '\u{5165}\u{4fb5}\u{8005}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = '\u{5165}\u{4fb5}\u{8005}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ttjy9808/THEMIMICNEWMOBILEUINOTBETA/main/README.md'))()
    end,
})

local v98 = v12:MakeTab({
    Name = '\u{6302}\u{5de5}\u{5382}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v98:AddButton({
    Name = '\u{5251}\u{5ba2}v4\u{2014}\u{2014}roblox\u{52a0}\u{5165}\u{7fa4}\u{7ec4}\u{5251}\u{5ba2}\u{624d}\u{53ef}\u{7528}',
    Callback = function()
        jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
        jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
        jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
    end,
})
v98:AddButton({
    Name = '\u{57fa}\u{7840}\u{529f}\u{80fd}[\u{5361}]',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Infinity2346/Tect-Menu/main/Arsenalscript.txt'))()
    end,
})
v98:AddButton({
    Name = 'Tbao hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubArsenal'))('https://t.me/KrutoySuslik')
    end,
})

local v99 = v12:MakeTab({
    Name = '51\u{533a}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v99:AddButton({
    Name = '\u{4f1a}\u{8986}\u{76d6}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/castycheat/abilitywars/main/Protected%20(29).lua'))()
    end,
})
v99:AddButton({
    Name = 'darkrai-x',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Saktk-In-Area51/main/Area51', true))()
    end,
})
v99:AddButton({
    Name = 'script 3',
    Callback = function()
        _G.RedGUI = true
        _G.Theme = 'Dark'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/CasperFlyModz/discord.gg-rips/main/SurviveandKilltheKillersinArea51.lua'))()
    end,
})

local v100 = v12:MakeTab({
    Name = 'piggy',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v100:AddButton({
    Name = 'script 1[pc]',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Vynixius/main/Piggy/Loader.lua'))()
    end,
})
v100:AddButton({
    Name = 'scpits 2[mobile]',
    Callback = function()
        loadstring(Game:HttpGet('https://pastebin.com/raw/xRHcjXVs', true))()
    end,
})
v12:MakeTab({
    Name = '\u{5f3a}\u{58ee}\u{4f20}\u{5947}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'script 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/1337xyz/robloxscripts/master/ThickLegends.lua'))()
    end,
})
v12:MakeTab({
    Name = 'SCP: Roleplay',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'script 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Infinity2346/Tect-Menu/main/Scp%20roleplay%201.txt'))()
    end,
})

local v101 = v12:MakeTab({
    Name = '\u{50f5}\u{5c38}\u{8d77}\u{4e49}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v101:AddButton({
    Name = 'script 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Unknownproooolucky/Unknown-Hub-X-Universal-Games/main/Games/Zombie-Uprising'))()
    end,
})
v101:AddButton({
    Name = '\u{6700}\u{5f3a}\u{6700}\u{9006}\u{5929}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/XploitSDS/Xploit-Scripts-Warehouse/main/ZAP.lua'))()
    end,
})

local v102 = v12:MakeTab({
    Name = '\u{5065}\u{8eab}\u{8054}\u{76df}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v102:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cool83birdcarfly02six/Lightux/main/README.md'))()
    end,
})
v102:AddButton({
    Name = 'seppd hub x',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AhmadV99/Script-Games/main/Gym%20League.lua'))()
    end,
})

local v103 = v12:MakeTab({
    Name = 'the rake',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v103:AddButton({
    Name = 'Realzzhub(pc)',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RealZzHub/MainV2/main/Main.lua'))()
    end,
})
v103:AddButton({
    Name = 'Lynx',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ScriptsLynX/LynX/main/KeySystem/Loader.lua'))()
    end,
})
v103:AddButton({
    Name = 'Zeeroxhub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RunDTM/ZeeroxHub/main/Loader.lua'))()
    end,
})

local v104 = v12:MakeTab({
    Name = '\u{611f}\u{67d3}\u{6027}\u{5fae}\u{7b11}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v104:AddButton({
    Name = 'script 1',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/TqgbdDjF'))()
    end,
})
v104:AddButton({
    Name = 'script 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Nicuse/RobloxScripts/main/InfectiousSmile.lua', true))()
    end,
})
v12:MakeTab({
    Name = '\u{4e00}\u{8def}\u{5411}\u{897f}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = '\u{5251}\u{5ba2}\u{4e00}\u{8def}\u{5411}\u{897f}',
    Callback = function()
        jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
        jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
        jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
    end,
})
v12:MakeTab({
    Name = '\u{6218}\u{6597}\u{52c7}\u{58eb}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'MAXHUB',
    Callback = function()
        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/1d4db6a1b04aaeccf046f7c63fbad31a.lua'))()
    end,
})

local v105 = v12:MakeTab({
    Name = '\u{5927}\u{95f9}\u{76d1}\u{72f1}\u{ff08}\u{76d1}\u{72f1}\u{4eba}\u{751f}\u{ff09}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v105:AddButton({
    Name = '\u{6307}\u{4ee4}\u{7ba1}\u{7406}\u{5458}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/dalloc2/Roblox/main/TigerAdmin.lua'))()
    end,
})
v105:AddButton({
    Name = '\u{5251}\u{5ba2}v4',
    Callback = function()
        jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
        jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
        jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
    end,
})
v105:AddButton({
    Name = '\u{65b0}\u{83dc}\u{5355}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LiverMods/xRawnder/main/HubMoblie'))()
    end,
})
v105:AddButton({
    Name = 'v1.3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Denverrz/scripts/master/PRISONWARE_v1.3.txt'))()
    end,
})
v105:AddButton({
    Name = '\u{624b}\u{91cc}\u{5251}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PSXhuge/1/114514/jian'))()
    end,
})
v105:AddButton({
    Name = '\u{6740}\u{6b7b}\u{5168}\u{90e8}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PSXhuge/1/114514/shasi'))()
    end,
})
v105:AddButton({
    Name = '\u{65e0}\u{654c}\u{6a21}\u{5f0f}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PSXhuge/1/114514/wudi'))()
    end,
})
v105:AddButton({
    Name = '\u{53d8}\u{94a2}\u{94c1}\u{4fa0}\u{ff08}\u{522b}\u{4eba}\u{53ef}\u{89c1}\u{ff09}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PSXhuge/1/114514/sb2'))()
    end,
})
v105:AddButton({
    Name = '\u{53d8}\u{6b7b}\u{795e}\u{ff08}\u{4ec5}\u{81ea}\u{5df1}\u{53ef}\u{89c1}\u{ff09}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PSXhuge/1/114514/sb'))()
    end,
})
v105:AddButton({
    Name = '\u{53d8}\u{8f66}\u{6a21}\u{578b}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PSXhuge/1/114514/bianche'))()
    end,
})

local v106 = v12:MakeTab({
    Name = '\u{6218}\u{4e89}\u{5927}\u{4ea8}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v106:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/MariyaFurmanova/Library/main/WarTycoon', true))()
    end,
})
v106:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/scriptware2/scriptware/main/obfa'))()
    end,
})
v106:AddButton({
    Name = '\u{5251}\u{5ba2}v4\u{2014}roblox\u{52a0}\u{5165}\u{7fa4}\u{7ec4}\u{5251}\u{5ba2}\u{624d}\u{53ef}\u{7528}',
    Callback = function()
        jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
        jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
        jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
    end,
})
v12:MakeTab({
    Name = '\u{80fd}\u{529b}\u{6218}\u{4e89}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpit 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/TORVELIS/Ability-Wars1/main/Ability%20Wars2.lua'))()
    end,
})

local v107 = v12:MakeTab({
    Name = '\u{81ea}\u{7136}\u{707e}\u{5bb3}\u{6a21}\u{62df}\u{5668}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v107:AddButton({
    Name = 'scpits 1',
    Callback = function()
        _G.RedGUI = true
        _G.Theme = 'Dark'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/CasperFlyModz/discord.gg-rips/main/NaturalDisasterSurvival.lua'))()
    end,
})
v107:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/2dgeneralspam1/scripts-and-stuff/master/scripts/LoadstringUjHI6RQpz2o8', true))()
    end,
})
v107:AddButton({
    Name = 'scpits3',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/9NLK7/93qjoadnlaknwldk/main/main'))()
    end,
})

local v108 = v12:MakeTab({
    Name = '\u{4f10}\u{6728}\u{5927}\u{4ea8}2',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v108:AddButton({
    Name = '\u{6700}\u{4f73}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/frencaliber/LuaWareLoader.lw/main/luawareloader.wtf'))()
    end,
})
v108:AddButton({
    Name = '\u{9752}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/kkaaccnnbb/money/main/fix'))()
    end,
})
v108:AddButton({
    Name = '\u{514d}\u{8d39}\u{767d}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/CloudX-ScriptsWane/ScriptsDache/main/%E4%BC%90%E6%9C%A8%E5%A4%A7%E4%BA%A822.lua', true))()
    end,
})
v108:AddButton({
    Name = '\u{5148}\u{70b9}\u{952e}\u{76d8}\u{ff0c}\u{518d}\u{70b9}\u{8fd9}\u{4e2a}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Butterisgood/butter-hub/main/Butterhub.txt'))()
    end,
})

local v109 = v12:MakeTab({
    Name = '\u{52a8}\u{611f}\u{661f}\u{671f}\u{4e94}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v109:AddButton({
    Name = 'script 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ShowerHead-FluxTeam/scripts/main/funky-friday-autoplay'))()
    end,
})
v109:AddButton({
    Name = 'mobile',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Nadir3709/RandomScript/main/FunkyFridayMobile'))()
    end,
})
v12:MakeTab({
    Name = '\u{96f6}\u{552e}\u{5927}\u{4ea8}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GarganSploits/Garganscript/main/retailtycoonscript'))()
    end,
})
v12:MakeTab({
    Name = '\u{7d22}\u{7eb3}\u{5c3c}\u{4e9a}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'Lycan-X-HUB',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Mangnex/Lycan-X-Hub/main/Creature%20of%20Sonaria%20Mobile'))()
    end,
})

local v110 = v12:MakeTab({
    Name = '\u{8fc8}\u{514b}\u{5c14}\u{50f5}\u{5c38}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v110:AddButton({
    Name = '1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Bebo-Mods/BeboScripts/main/MichaelZombies.lua'))()
    end,
})
v110:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/SlamminPig/rblxgames/main/Michael's%20Zombies/MichaelsZombiesGUI"))()
    end,
})

local v111 = v12:MakeTab({
    Name = 'bf',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v111:AddButton({
    Name = 'W-azure',
    Callback = function()
        getgenv().Team = 'Pirates'

        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/3b2169cf53bc6104dabe8e19562e5cc2.lua'))()
    end,
})
v111:AddButton({
    Name = 'MTriet',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Minhtriettt/Free-Script/main/MTriet-Hub.lua'))()
    end,
})
v111:AddButton({
    Name = 'hoho_v3\u{9700}\u{8981}key',
    Callback = function()
        _G.HohoVersion = 'v3'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI'))()
    end,
})
v111:AddButton({
    Name = 'NEVAHUB',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/VEZ2/NEVAHUB/main/2'))()
    end,
})
v111:AddButton({
    Name = 'redz',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/BloxFruits/main/redz9999'))()
    end,
})
v12:MakeTab({
    Name = '\u{811a}\u{672c}\u{641c}\u{7d22}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = '\u{811a}\u{672c}\u{641c}\u{7d22}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/ScriptSearcher'))()
    end,
})

local v112 = v12:MakeTab({
    Name = '\u{5404}\u{5927}\u{811a}\u{672c}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v112:AddButton({
    Name = '\u{811a}\u{672c}\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/gemxHwA1'))()
    end,
})
v112:AddButton({
    Name = '\u{5fcd}\u{811a}\u{672c}\u{91cd}\u{7f6e}\u{7248}',
    Callback = function()
        loadstring(game:HttpGet(utf8.char((function()
            return table.unpack({
                104,
                116,
                116,
                112,
                115,
                58,
                47,
                47,
                114,
                97,
                119,
                46,
                103,
                105,
                116,
                104,
                117,
                98,
                117,
                115,
                101,
                114,
                99,
                111,
                110,
                116,
                101,
                110,
                116,
                46,
                99,
                111,
                109,
                47,
                114,
                101,
                110,
                108,
                117,
                97,
                47,
                115,
                104,
                97,
                108,
                108,
                111,
                119,
                47,
                109,
                97,
                105,
                110,
                47,
                83,
                99,
                114,
                105,
                112,
                116,
                95,
                72,
                117,
                98,
                46,
                108,
                117,
                97,
            })
        end)())))()
    end,
})
v112:AddButton({
    Name = '\u{9759}\u{65b0}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/jxdjbx/jkkkk/main/dhbddbb'))()
    end,
})
v112:AddButton({
    Name = 'xc-\u{5361}\u{5bc6}:a',
    Callback = function()
        getgenv().XC = '\u{4f5c}\u{8005}XC'

        loadstring(game:HttpGet('https://pastebin.com/raw/PAFzYx0F'))()
    end,
})
v112:AddButton({
    Name = '\u{2601}\u{811a}\u{672c}',
    Callback = function()
        AL = '\u{4e91}\u{811a}\u{672c}\u{7834}\u{89e3}\u{7248}_\u{7834}\u{89e3}\u{56e2}\u{961f} Advanced Logic\u{ff08}AL\u{ff09}'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/longshu886/longscript/main/ALpojie'))()
    end,
})
v112:AddButton({
    Name = '\u{9f99}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://shz.al/~longshu/\u{9f99}\u{811a}\u{672c}'))()
    end,
})
v112:AddButton({
    Name = '\u{9752}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/kkaaccnnbb/money/main/fix'))()
    end,
})
v112:AddButton({
    Name = 'SF-V7',
    Callback = function()
        SF_V7 = '\u{4f5c}\u{8005}_\u{795e}\u{7f5a}'
        SheFa = 'QQ\u{7fa4}637340150'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/WDQi/SF/main/%E7%9C%8B%E4%BD%A0M.txt'))()
    end,
})
v112:AddButton({
    Name = '\u{79cb}\u{811a}\u{672c}',
    Callback = function()
        _G['.\u{79cb}\u{b7}\u{81ea}\u{5236}\u{811a}\u{672c} \u{9057}\u{5b58}\u{62a2}\u{6551}'] = '2024dncxddtsnchzxtb0112'

        loadstring(game:HttpGet(utf8.char((function()
            return table.unpack({
                104,
                116,
                116,
                112,
                115,
                58,
                47,
                47,
                114,
                97,
                119,
                46,
                103,
                105,
                116,
                104,
                117,
                98,
                117,
                115,
                101,
                114,
                99,
                111,
                110,
                116,
                101,
                110,
                116,
                46,
                99,
                111,
                109,
                47,
                87,
                83,
                98,
                117,
                113,
                47,
                45,
                47,
                109,
                97,
                105,
                110,
                47,
                37,
                69,
                55,
                37,
                65,
                55,
                37,
                56,
                66,
                37,
                67,
                50,
                37,
                66,
                55,
                37,
                69,
                56,
                37,
                56,
                55,
                37,
                65,
                65,
                37,
                69,
                53,
                37,
                56,
                56,
                37,
                66,
                54,
                37,
                69,
                56,
                37,
                56,
                52,
                37,
                57,
                65,
                37,
                69,
                54,
                37,
                57,
                67,
                37,
                65,
                67,
            })
        end)())))()
    end,
})
v112:AddButton({
    Name = '\u{767d}\u{811a}\u{672c}',
    Callback = function()
        _G['\u{767d}\u{811a}\u{672c}\u{4f5c}\u{8005}\u{4fee}\u{72d7}'] = 'xdjhadgdsrfcyefjhsadcctyseyr6432478rudghfvszhxcaheey'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/wev666666/baijiaobengV2.0beta/main/%E7%99%BD%E8%84%9A%E6%9C%ACbeta', true))()
    end,
})
v112:AddButton({
    Name = '\u{5251}\u{5ba2}v4_roblox\u{52a0}\u{5165}\u{7fa4}\u{7ec4}\u{5251}\u{5ba2}\u{624d}\u{53ef}\u{7528}',
    Callback = function()
        jianke_V4 = '\u{4f5c}\u{8005}_\u{521d}\u{590f}'
        jianke__V4 = '\u{4f5c}\u{8005}QQ1412152634'
        jianke___V4 = '\u{5251}\u{5ba2}QQ\u{7fa4}347724155'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/JianKeCX/JianKeV4/main/ChuXia'))()
    end,
})
v112:AddButton({
    Name = '\u{9ca8}\u{811a}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/sharksharksharkshark/shark-shark-shark-shark-shark/main/shark-scriptlollol.txt', true))()
    end,
})
v112:AddButton({
    Name = '\u{9e2d}hub',
    Callback = function()
        loadstring(game:HttpGet(utf8.char((function()
            return table.unpack({
                104,
                116,
                116,
                112,
                115,
                58,
                47,
                47,
                112,
                97,
                115,
                116,
                101,
                98,
                105,
                110,
                46,
                99,
                111,
                109,
                47,
                114,
                97,
                119,
                47,
                81,
                89,
                49,
                113,
                112,
                99,
                115,
                106,
            })
        end)())))()
    end,
})
v112:AddButton({
    Name = 'vexhub(200+)',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/V31nc/On-Discord/Created/VexHub'))()
    end,
})
v112:AddButton({
    Name = 'EZ Hub 150+',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/debug420/Ez-Industries-Launcher-Data/master/Launcher.lua', true))()
    end,
})
v112:AddButton({
    Name = '\u{5ba2}\u{6237}\u{7aef}\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ObviouslyOrchi/Moonlight_Client.lua/main/Universal', true))()
    end,
})
v112:AddButton({
    Name = '\u{4f5c}\u{5f0a}\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/mrgunz/UnnamedCheat/main/Loader'))()
    end,
})
v112:AddButton({
    Name = '\u{963f}\u{65af}\u{987f}\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/rblxscriptsnet/unfair/main/rblxhub.lua', true))()
    end,
})
v112:AddButton({
    Name = '\u{811a}\u{672c}\u{4e2d}\u{5fc3}3\u{5361}\u{5bc6}\u{2014}released',
    Callback = function() end,
})
v112:AddButton({
    Name = '\u{811a}\u{672c}\u{4e2d}\u{5fc3}\u{5916}\u{7f51}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/TakeModzz/Games-Hub-Script/main/Games%20Hub%20(Always%20updated)'))()
    end,
})
v112:AddButton({
    Name = 'Every day\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/KATERGaming/Roblox/main/KaterHub.Lua'))()
    end,
})
v112:AddButton({
    Name = '\u{79fb}\u{52a8}\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring(game:HttpGetAsync('https://shz.al/~mobile-hub-v2'))()
    end,
})
v112:AddButton({
    Name = '\u{811a}\u{672c}\u{4e2d}\u{5fc3}\u{53e6}\u{4e00}\u{7248}\u{672c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/fgasfga/SCRIPT-HUB/main/Hello.lua', true))()
    end,
})
v112:AddButton({
    Name = '140+\u{4e2d}\u{5fc3}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/1201for/V.G-Hub/main/V.Ghub'))()
    end,
})

local v113 = v12:MakeTab({
    Name = '\u{6350}\u{732e}\u{6a21}\u{62df}\u{5668}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v113:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tuba8890/tubhub/main/DNY8oDv9ey/loader.lua'))()
    end,
})
v113:AddButton({
    Name = 'script 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/CF-Trail/tzechco-PlsDonateAutofarmBackup/main/old.lua'))()
    end,
})
v113:AddButton({
    Name = '\u{81ea}\u{52a8}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/CF-Trail/tzechco-PlsDonateAutofarmBackup/main/autofarm'))()
    end,
})
v12:MakeTab({
    Name = '\u{6700}\u{5f3a}\u{6218}\u{573a}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/REPoaFWC/raw', true))()
    end,
})
v12:MakeTab({
    Name = '\u{8fdb}\u{51fb}\u{7684}\u{50f5}\u{5c38}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'darkrai-x',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Darkrai-X/main/Games/Zombie%20Attack', true))()
    end,
})

local v114 = v12:MakeTab({
    Name = '\u{8d77}\u{5e8a}\u{6218}\u{4e89}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v114:AddButton({
    Name = 'vape/v4',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/7GrandDadPGN/VapeV4ForRoblox/main/NewMainScript.lua', true))()
    end,
})
v114:AddButton({
    Name = '\u{5c0f}\u{9e1f}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AlSploit/GodSploit/main/LoadString', true))()
    end,
})

local v115 = v12:MakeTab({
    Name = '\u{5200}\u{5203}\u{7403}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v115:AddButton({
    Name = 'BEDOL HUB',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/3345-c-a-t-s-u-s/-beta-/main/AutoParry.lua'))()
    end,
})
v115:AddButton({
    Name = 'REDz',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/BladeBall/main/eng'))()
    end,
})
v115:AddButton({
    Name = 'ffjv2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/FFJ1/Roblox-Exploits/main/scripts/autoparry.lua'))()
    end,
})

local v116 = v12:MakeTab({
    Name = '\u{6c34}\u{679c}\u{6218}\u{573a}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v116:AddButton({
    Name = 'sprit 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/Battle12/main/Fruit54'))()
    end,
})
v116:AddButton({
    Name = '\u{70b9}\u{51fb}\u{8d1f}\u{5b57}\u{5361}\u{5bc6}',
    Callback = function()
        setclipboard('BestFruit_RobloxNew!!BG')
    end,
})
v116:AddButton({
    Name = 'sprit 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PrimeExoHub/PrimeExo-Hub-Fruit-Battlegrounds-V1/main/script'))()
    end,
})
v12:MakeTab({
    Name = 'one fruit',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'sprit 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/CrazyHub123/NexusHubMain/main/Main.lua'))()
    end,
})
v12:MakeTab({
    Name = 'Brookhave',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'redz',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/REDzHUB/main/REDzHUB'))()
    end,
})
v12:MakeTab({
    Name = '\u{6d77}\u{6218}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'script 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubNavalWarfare'))()
    end,
})
v12:MakeTab({
    Name = '\u{524d}\u{7ebf}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'script 1',
    Callback = function()
        loadstring(game:HttpGet('https://github.com/celexh/front-lines/blob/main/script1'))()
    end,
})
v12:MakeTab({
    Name = '\u{6b7b}\u{4ea1}\u{7403}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits1-\u{4f1a}\u{88ab}ban',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/sirapobsriumang/Death-Bal/main/Op-Script-by-me'))()
    end,
})
v12:MakeTab({
    Name = '\u{9003}\u{51fa}\u{5efa}\u{7b51}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = '\u{70b9}\u{51fb}\u{4f7f}\u{7528}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/rblxscriptsnet/unfair/main/rblxhub.lua', true))()
    end,
})

local v117 = v12:MakeTab({
    Name = 'STEEP STEPS',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v117:AddButton({
    Name = '\u{70b9}\u{51fb}\u{4f20}\u{9001}',
    Callback = function()
        mouse = game.Players.LocalPlayer:GetMouse()
        tool = Instance.new('Tool')
        tool.RequiresHandle = false
        tool.Name = '[FE] TELEPORT TOOL'

        tool.Activated:connect(function()
            local v118 = mouse.Hit + Vector3.new(0, 2.5, 0)
            local v119 = CFrame.new(v118.X, v118.Y, v118.Z)

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v119
        end)

        tool.Parent = game.Players.LocalPlayer.Backpack
    end,
})
v117:AddSection({
    Name = '\u{7b2c}1\u{7ef4}\u{5ea6}',
})
v117:AddButton({
    Name = '100m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-64.00015258789063, 377.9997863769531, -495)
    end,
})
v117:AddButton({
    Name = '200m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-449.999755859375, 716.005126953125, -317.0000305175781)
    end,
})
v117:AddButton({
    Name = '300m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-523, 1071.004638671875, -125)
    end,
})
v117:AddButton({
    Name = '400m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-485.36199951171875, 1428.4996337890625, -412.2453308105469)
    end,
})
v117:AddButton({
    Name = '500m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-790.0836181640625, 1806.4996337890625, -721.1473388671875)
    end,
})
v117:AddButton({
    Name = '600m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-706.7542724609375, 2147, -584.2627563476563)
    end,
})
v117:AddButton({
    Name = '700m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1404.5, 2859.5693359375, -1326.5)
    end,
})
v117:AddButton({
    Name = '800m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1111.5, 3215.467041015625, -1655.5)
    end,
})
v117:AddButton({
    Name = '1000m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1007.5, 3552.466552734375, -999.5)
    end,
})
v117:AddSection({
    Name = '\u{7b2c}2\u{7ef4}\u{5ea6}',
})
v117:AddButton({
    Name = '100m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(446.9700012207031, 364.9999084472656, -496.38238525390625)
    end,
})
v117:AddButton({
    Name = '200m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(429.0002746582031, 716.005126953125, -1182.0001220703125)
    end,
})
v117:AddButton({
    Name = '300m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(308.000244140625, 1122.0048828125, -1624)
    end,
})
v117:AddButton({
    Name = '400m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(815.0003051757813, 1429.0048828125, -2095)
    end,
})
v117:AddButton({
    Name = '500m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1026.000244140625, 1786.005126953125, -2831)
    end,
})
v117:AddButton({
    Name = '600m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(894.2503051757813, 2143.5048828125, -3628)
    end,
})
v117:AddButton({
    Name = '700m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-39.999820709228516, 2502.204833984375, -3415)
    end,
})
v117:AddButton({
    Name = '800m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-941.499755859375, 2863.5048828125, -3219.50048828125)
    end,
})
v117:AddButton({
    Name = '900m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1512.5001220703125, 3214.5048828125, -2700.00048828125)
    end,
})
v117:AddButton({
    Name = '1000m',
    Callback = function()
        game.Players.localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2278.95556640625, 3574.524658203125, -2679.694091796875)
    end,
})

local v120 = v12:MakeTab({
    Name = '\u{65b0}\u{7684}\u{7f57}\u{5e03}\u{62c9}\u{7a00}\u{754c}\u{9762}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v120:AddButton({
    Name = 'moom',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Empire4946/Mightix/main/loader.lua', true))()
    end,
})
v120:AddButton({
    Name = 'red\u{754c}\u{9762}',
    Callback = function()
        loadstring(game:HttpGet('https://eternityhub.xyz/BetterRoblox/Loader'))()
    end,
})

local v121 = v12:MakeTab({
    Name = '\u{65d7}\u{5e1c}\u{5927}\u{6218}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v121:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Infinity2346/Tect-Menu/main/Flag%20Wars.txt'))()
    end,
})
v121:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Infinity2346/Tect-Menu/main/Flag%20Wars.txt'))()
    end,
})

local v122 = v12:MakeTab({
    Name = '\u{519b}\u{4e8b}\u{5927}\u{4ea8}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v122:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/q94czk7E', true))()
    end,
})
v122:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Awakenchan/Misc-Release/main/WarTycoon'))()
    end,
})
v12:MakeTab({
    Name = '\u{5e78}\u{8fd0}\u{6218}\u{573a}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = '\u{5251}\u{5ba2}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/jiankeQWQ/jiankeV3/main/xingyunfangkuai'))()
    end,
})

local v123 = v12:MakeTab({
    Name = 'ninja.tyoon',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v123:AddButton({
    Name = 'ninja.tyoon\u{9700}\u{8981}key',
    Callback = function()
        loadstring(Game:HttpGet('https://thedragonslayer2.github.io'))()
    end,
})
v123:AddButton({
    Name = '\u{4e0d}\u{9700}\u{8981}key',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AliCode14/scripts/main/ninjatycoon.lua'))()
    end,
})
v12:MakeTab({
    Name = '\u{5df4}\u{638c}\u{5927}\u{4f5c}\u{6218}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Giangplay/Slap_Battles/main/Slap_Battles.lua'))()
    end,
})

local v124 = v12:MakeTab({
    Name = '\u{5ba0}\u{7269}\u{6a21}\u{62df}\u{5668}X',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v124:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/NukeVsCity/TheALLHACKLoader/main/NukeLoader'))()
    end,
})
v124:AddButton({
    Name = 'scpits 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RunDTM/ZeeroxHub/main/Loader.lua'))()
    end,
})

local v125 = v12:MakeTab({
    Name = '\u{8702}\u{7fa4}\u{6a21}\u{62df}\u{5668}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v125:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/BaconBossScript/BeeSwarmSim/main/BeeSwarmSim'))()
    end,
})
v125:AddButton({
    Name = 'script 2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/FamilyClub124/Loader/main/Family'))()
    end,
})

local v126 = v12:MakeTab({
    Name = 'Evade',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v126:AddButton({
    Name = 'Tbao hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubEvade'))()
    end,
})
v126:AddButton({
    Name = 'Evade',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Babyhamsta/RBLX_Scripts/main/Evade/main.lua'))()
    end,
})
v126:AddButton({
    Name = 'evade,\u{811a}\u{672c}2',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Darkrai-X/main/Games/Evade'))()
    end,
})

local v127 = v12:MakeTab({
    Name = '\u{5149}\u{5f71}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v127:AddButton({
    Name = 'HUA \u{5149}\u{5f71}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/arzRCgwS'))()
    end,
})
v127:AddButton({
    Name = '\u{5149}\u{5f71}_2',
    Default = false,
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/MZEEN2424/Graphics/main/Graphics.xml'))()
    end,
})
v127:AddButton({
    Name = 'RTX\u{5149}\u{5f71}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/Bkf0BJb3'))()
    end,
})
v127:AddButton({
    Name = '\u{7f8e}\u{4e3d}\u{5929}\u{7a7a}',
    Callback = function()
        local _Lighting = game.Lighting
        local v129, v130, v131 = pairs(_Lighting:GetChildren())

        while true do
            local v132

            v131, v132 = v129(v130, v131)

            if v131 == nil then
                break
            end

            v132:Destroy()
        end

        local _ = workspace.Terrain

        Instance.new('ColorCorrectionEffect')
        Instance.new('BloomEffect')
        Instance.new('SunRaysEffect')

        local _ = Inst
    end,
})
v127:AddButton({
    Name = '\u{8d85}\u{9ad8}\u{753b}\u{8d28}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/jHBfJYmS'))()
    end,
})

local v133 = v12:MakeTab({
    Name = '\u{9020}\u{8239}\u{5bfb}\u{5b9d}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v133:AddButton({
    Name = 'script 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/max2007killer/auto-build-not-limit/main/autobuild.txt'))()
    end,
})
v133:AddButton({
    Name = '\u{81ea}\u{52a8}\u{5237}\u{91d1}\u{6761}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/Lyy77rnr', true))()
    end,
})
v133:AddButton({
    Name = '\u{5de5}\u{5177}\u{5305}',
    Callback = function()
        loadstring(game:HttpGet('https://cdn.wearedevs.net/scripts/BTools.txt'))()
    end,
})
v133:AddButton({
    Name = '\u{9632}\u{6b62}\u{6389}\u{7ebf}\u{ff08}\u{53cd}\u{6302}\u{673a}\u{ff09}',
    Callback = function()
        print('Anti Afk On')

        local _VirtualUser2 = game:GetService('VirtualUser')

        game:GetService('Players').LocalPlayer.Idled:connect(function()
            _VirtualUser2:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            wait(1)
            _VirtualUser2:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end)
    end,
})

local v135 = v12:MakeTab({
    Name = '\u{4fc4}\u{4ea5}\u{4fc4}\u{5dde}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v135:AddButton({
    Name = 'script 1',
    Callback = function()
        loadstring(game:HttpGet('https://scripts.visurus.dev/ohio/source'))()
    end,
})
v135:AddButton({
    Name = '\u{5251}\u{5ba2}-\u{52a0}\u{5165}roblox\u{7fa4}\u{7ec4}\u{5251}\u{5ba2}\u{624d}\u{53ef}\u{7528}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/jiankeQWQ/jiankeV3/main/ehaiezhou'))()
    end,
})
v135:AddButton({
    Name = '\u{6307}\u{4ee4}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/longshulol/long/main/longshu/Ohio'))()
    end,
})
v135:AddSection({
    Name = '\u{2191}\u{4ee5}\u{4e0a}\u{662f}\u{811a}\u{672c}\u{2191}',
})
v135:AddSection({
    Name = '\u{2193}\u{4ee5}\u{4e0b}\u{662f}\u{529f}\u{80fd}\u{4ecb}\u{7ecd}\u{2193}',
})
v135:AddSection({
    Name = '\u{900f}\u{5f00} ---\u{900f}\u{89c6},\u{900f}\u{5173}',
})
v135:AddSection({
    Name = '\u{8ffd}\u{8e2a}\u{5f00} ---\u{5b50}\u{5f39}\u{8ffd}\u{8e2a},\u{8ffd}\u{8e2a}\u{5173}',
})
v135:AddSection({
    Name = '\u{6536}\u{94b1}\u{5f00} ---\u{6536}\u{96c6}\u{94b1}\u{5305},\u{6536}\u{94b1}\u{5173}',
})
v135:AddSection({
    Name = '\u{6536}\u{7269}\u{5f00} ---\u{6536}\u{96c6}\u{7269}\u{54c1},\u{6536}\u{7269}\u{5173}',
})
v135:AddSection({
    Name = '\u{62a2}\u{53d6}\u{6b3e}\u{673a}\u{5f00} ---\u{62a2}ATM\u{673a}\u{62a2}\u{53d6},\u{6b3e}\u{673a}\u{5173}',
})
v135:AddSection({
    Name = '\u{62a2}\u{94f6}\u{884c}\u{5f00} ---\u{62a2}\u{94f6}\u{884c}\u{ff08}\u{94f6}\u{884c}\u{6709}\u{94b1}\u{81ea}\u{52a8}\u{62a2},\u{62a2}\u{94f6}\u{884c}\u{5173}',
})
v135:AddSection({
    Name = '\u{7a7f}\u{5899}\u{5f00} ---\u{7a7f}\u{5899},\u{7a7f}\u{5899}\u{5173}',
})
v135:AddSection({
    Name = '\u{62f3}\u{51fb}\u{5149}\u{73af}\u{5f00} ---\u{62f3}\u{5934}\u{5149}\u{73af},\u{62f3}\u{51fb}\u{5149}\u{73af}\u{5173}',
})
v135:AddSection({
    Name = '\u{4ee5}\u{4e0a}\u{6307}\u{4ee4}\u{804a}\u{5929}\u{6846}\u{53d1}\u{9001}\u{5373}\u{53ef}',
})
v12:MakeTab({
    Name = '\u{5e78}\u{8fd0}\u{65b9}\u{5757}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
}):AddButton({
    Name = '\u{5251}\u{5ba2}-\u{52a0}\u{5165}roblox\u{7fa4}\u{7ec4}\u{5251}\u{5ba2}\u{624d}\u{53ef}\u{7528}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/jiankeQWQ/jiankeV3/main/xingyunfangkuai'))()
    end,
})

local v136 = v12:MakeTab({
    Name = '\u{8c0b}\u{6740}\u{4e4b}\u{8c1c}\u{4e8c}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v136:AddButton({
    Name = 'scpits 1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ThatSick/HighlightMM2/main/Main'))()
    end,
})
v136:AddButton({
    Name = 'Tao hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubMurderMystery2'))()
    end,
})

local v137 = v12:MakeTab({
    Name = '\u{56fd}\u{738b}\u{9057}\u{4ea7}',
    Icon = 'rbxassetid://13519683179',
    PremiumOnly = false,
})

v137:AddButton({
    Name = 'WINNABLE HUB',
    Callback = function()
        Loadstring(game:HttpGet('https://raw.githubusercontent.com/xlostpexz/dasdokasdias/Fps/Loading.lua'))()
    end,
})
v137:AddButton({
    Name = 'Hyper hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/DookDekDEE/Hyper/main/script.lua'))()
    end,
})
v137:AddButton({
    Name = 'project',
    Callback = function()
        loadstring(game:HttpGet('https://btteam.net/scripts-auth/', true))()
    end,
})


local u1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()

loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
setclipboard('https://discord.gg/gM9cfjNS8U')
u1:Notify({
    Title = 'Script is running',
    Content = 'By Magoscripts & Kazinn',
    SubContent = 'wait pls',
    Duration = 3,
})
wait(3)
u1:Notify({
    Title = 'Sucess',
    Content = 'By Magoscripts & Kazinn',
    SubContent = 'discord link has been copied to your clipboard',
    Duration = 4,
})

local u2 = u1:CreateWindow({
    Title = 'Makzinn Hub' .. 1.1,
    SubTitle = 'by MagoScripts & Kazinn',
    TabWidth = 160,
    Size = UDim2.fromOffset(450, 250),
    Acrylic = false,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _ImageLabel = Instance.new('ImageLabel')
local _TextButton = Instance.new('TextButton')
local _UICorner = Instance.new('UICorner')
local _UICorner2 = Instance.new('UICorner')

if game.CoreGui:FindFirstChild('ClickButton') then
    game.CoreGui:FindFirstChild('ClickButton'):Destroy()
end

_ScreenGui.Name = 'ClickButton'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Name = 'MainFrame'
_Frame.Parent = _ScreenGui
_Frame.Active = true
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame.BorderColor3 = Color3.new(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Transparency = 1
_Frame.Position = UDim2.new(0.187441245, 0, 0.476932675, 0)
_Frame.Size = UDim2.new(0, 45, 0, 45)
_UICorner.CornerRadius = UDim.new(0, 100)
_UICorner.Parent = _Frame
_UICorner2.CornerRadius = UDim.new(0, 100)
_UICorner2.Parent = _ImageLabel
_ImageLabel.Parent = _Frame
_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel.BackgroundColor3 = Color3.new(0, 0, 0)
_ImageLabel.BorderColor3 = Color3.new(0, 0, 0)
_ImageLabel.BorderSizePixel = 0
_ImageLabel.Position = UDim2.new(0.48888889, 0, 0.48888889, 0)
_ImageLabel.Size = UDim2.new(0, 45, 0, 45)
_ImageLabel.Image = 'rbxassetid://17421470416'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.new(1, 1, 1)
_TextButton.BackgroundTransparency = 1
_TextButton.BorderColor3 = Color3.new(0, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(3.3908421000000004e-7, 0, 0, 0)
_TextButton.Size = UDim2.new(0, 45, 0, 45)
_TextButton.AutoButtonColor = false
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = ''
_TextButton.TextColor3 = Color3.new(255, 255, 255)
_TextButton.TextSize = 15

_TextButton.MouseButton1Click:Connect(function()
    game:GetService('VirtualInputManager'):SendKeyEvent(true, 'LeftControl', false, game)
    game:GetService('VirtualInputManager'):SendKeyEvent(false, 'LeftControl', false, game)
end)

local v9 = {
    Main = u2:AddTab({
        Title = 'Main',
        Icon = 'settings',
    }),
    Player = u2:AddTab({
        Title = 'Player',
        Icon = 'settings',
    }),
    Shop = u2:AddTab({
        Title = 'Shop',
        Icon = 'settings',
    }),
    Misc = u2:AddTab({
        Title = 'Misc',
        Icon = 'settings',
    }),
    info = u2:AddTab({
        Title = 'Info',
        Icon = 'settings',
    }),
}

v9.Main:AddButton({
    Title = 'Auto Parry v1',
    Description = 'legit function',
    Callback = function()
        u2:Dialog({
            Title = 'Auto Parry',
            Content = 'active',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/1f0yt/community/main/RedCircleBlock'))()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/1f0yt/community/main/Circle'))()
                        u1:Notify({
                            Title = 'Sucess',
                            Content = 'By Magoscripts & Kazinn',
                            SubContent = 'Auto parry active',
                            Duration = 3,
                        })
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Main:AddButton({
    Title = 'Spamm Parry',
    Description = 'Manual Spamm Parry',
    Callback = function()
        u2:Dialog({
            Title = 'Manual Spamm Parry',
            Content = 'accept to open Manual Spamm Parry',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/MagoKazinn/Makzinn_hub/main/teste.lua'))()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Main:AddButton({
    Title = 'Auto win',
    Description = 'Cheat function',
    Callback = function()
        u2:Dialog({
            Title = 'Auto Win',
            Content = 'accept',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/magoscripts/MagoHub/main/Auto%20win'))()
                        u1:Notify({
                            Title = 'Sucess',
                            Content = 'By Magoscripts & Kazinn',
                            SubContent = 'Auto win active',
                            Duration = 3,
                        })
                    end,
                },
                {
                    Title = 'Close',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Main:AddToggle('Freeze', {
    Title = 'Auto Freeze',
    Default = false,
}):OnChanged(function()
    game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Freeze'):FireServer()
end)
v9.Player:AddButton({
    Title = 'fly menu',
    Description = 'open fly menu',
    Callback = function()
        u2:Dialog({
            Title = 'fly menuy',
            Content = 'accept to open fly menu',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Pro69Yes/sussy-Script/main/SecuredFlyGuiv3.lua'))()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Player:AddInput('speed', {
    Title = 'speed',
    Default = 'WK',
    Placeholder = 'Placeholder',
    Numeric = false,
    Finished = false,
    Callback = function(p10)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p10
    end,
})
v9.Player:AddInput('speed', {
    Title = 'Jump Power',
    Default = 'JP',
    Placeholder = 'Placeholder',
    Numeric = true,
    Finished = false,
    Callback = function(p11)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p11
    end,
})
v9.Shop:AddButton({
    Title = 'sword box',
    Description = 'open sword box',
    Callback = function()
        u2:Dialog({
            Title = 'sword box',
            Content = 'accept',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestOpenSwordBox'):InvokeServer()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddButton({
    Title = 'Explosion box',
    Description = 'explosion box ',
    Callback = function()
        u2:Dialog({
            Title = 'Caixa de espadas',
            Content = 'Tem certeza que deseja comrar uma caixa de espadas?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestOpenExplosionBox'):InvokeServer()
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddParagraph({
    Title = 'Habilidades',
    Content = '',
})
v9.Shop:AddButton({
    Title = 'Super Jump',
    Description = 'buy this hability',
    Callback = function()
        u2:Dialog({
            Title = 'buy hability',
            Content = 'Are you sure you want to buy this skill?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestBuyAbility'):InvokeServer(unpack({
                            'Super Jump',
                        }))
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddButton({
    Title = 'Plataform',
    Description = 'buy this hability',
    Callback = function()
        u2:Dialog({
            Title = 'buy hability',
            Content = 'Are you sure you want to buy this skill?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestBuyAbility'):InvokeServer(unpack({
                            'Plataform',
                        }))
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddButton({
    Title = 'invisibility',
    Description = 'buy this hability',
    Callback = function()
        u2:Dialog({
            Title = 'buy this hability',
            Content = 'Are you sure you want to buy this skill?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestBuyAbility'):InvokeServer(unpack({
                            'invisibility',
                        }))
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddButton({
    Title = 'Thunder dash',
    Description = 'buy this hability',
    Callback = function()
        u2:Dialog({
            Title = 'buy hability',
            Content = 'Are you sure you want to buy this skill?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestBuyAbility'):InvokeServer(unpack({
                            'Thunder Dash',
                        }))
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddButton({
    Title = 'Show Step',
    Description = 'buy this hability',
    Callback = function()
        u2:Dialog({
            Title = 'buy hability',
            Content = 'Are you sure you want to buy this skill?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestBuyAbility'):InvokeServer(unpack({
                            'Shadow Step',
                        }))
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddButton({
    Title = 'Wind Cloak',
    Description = 'buy This ability',
    Callback = function()
        u2:Dialog({
            Title = 'buy hability',
            Content = 'Are you sure you want to buy this skill?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestBuyAbility'):InvokeServer(unpack({
                            'Wind Cloak',
                        }))
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddButton({
    Title = 'Frezze',
    Description = 'buy this hability',
    Callback = function()
        u2:Dialog({
            Title = 'buy hability',
            Content = 'Are you sure you want to buy this skill?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestBuyAbility'):InvokeServer(unpack({
                            'Frezze',
                        }))
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddButton({
    Title = 'ForceField',
    Description = 'buy this hability',
    Callback = function()
        u2:Dialog({
            Title = 'buy hability',
            Content = 'Are you sure you want to buy this skill?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestBuyAbility'):InvokeServer(unpack({
                            'Forcefield',
                        }))
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddButton({
    Title = 'Raging Deflection',
    Description = 'buy this hability',
    Callback = function()
        u2:Dialog({
            Title = 'buy hability',
            Content = 'Are you sure you want to buy this skill?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestBuyAbility'):InvokeServer(unpack({
                            'Raging Deflection',
                        }))
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddButton({
    Title = 'telekinesis',
    Description = 'buy this hability',
    Callback = function()
        u2:Dialog({
            Title = 'buy hability',
            Content = 'Are you sure you want to buy this skill?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestBuyAbility'):InvokeServer(unpack({
                            'Telekinesis',
                        }))
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Shop:AddButton({
    Title = 'Pull',
    Description = 'buy this hability',
    Callback = function()
        u2:Dialog({
            Title = 'buy hability',
            Content = 'Are you sure you want to buy this skill?',
            Buttons = {
                {
                    Title = 'accept',
                    Callback = function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Store'):WaitForChild('RequestBuyAbility'):InvokeServer(unpack({
                            'Pull',
                        }))
                    end,
                },
                {
                    Title = 'cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v9.Misc:AddToggle('MyToggle', {
    Title = 'No Clip',
    Default = false,
}):OnChanged(function(p12)
    _G.No_clip = p12
end)
spawn(function()
    pcall(function()
        game:GetService('RunService').Stepped:Connect(function()
            if _G.No_clip then
                local v13, v14, v15 = pairs(game.Players.LocalPlayer.Character:GetDescendants())

                while true do
                    local v16

                    v15, v16 = v13(v14, v15)

                    if v15 == nil then
                        break
                    end
                    if v16:IsA('BasePart') then
                        v16.CanCollide = false
                    end
                end
            end
        end)
    end)
end)
v9.Misc:AddToggle('MyToggle', {
    Title = 'increase fps',
    Default = false,
}):OnChanged(function(_)
    setfpscap(100)
end)
v9.info:AddParagraph({
    Title = 'Info',
    Content = 'The script was developed by Magoscripts and Kazinn join the script server to stay up to date',
})
v9.info:AddButton({
    Title = 'Join discord',
    Description = 'Copy link discord',
    Callback = function()
        u2:Dialog({
            Title = 'Join discord',
            Content = 'Copy link discord',
            Buttons = {
                {
                    Title = 'copy',
                    Callback = function()
                        setclipboard('https://discord.gg/gM9cfjNS8U')
                        u1:Notify({
                            Title = 'Sucess',
                            Content = 'By Magoscripts & Kazinn',
                            SubContent = 'the link has been copied to your clipboard',
                            Duration = 4,
                        })
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})

local _Folder = Instance.new('Folder', game.CoreGui)

_Folder.Name = 'ESP'

local _BoxHandleAdornment = Instance.new('BoxHandleAdornment')

_BoxHandleAdornment.Name = 'nilBox'
_BoxHandleAdornment.Size = Vector3.new(1, 2, 1)
_BoxHandleAdornment.Color3 = Color3.new(0.39215686274509803, 0.39215686274509803, 0.39215686274509803)
_BoxHandleAdornment.Transparency = 0.7
_BoxHandleAdornment.ZIndex = 0
_BoxHandleAdornment.AlwaysOnTop = false
_BoxHandleAdornment.Visible = false

local _BillboardGui = Instance.new('BillboardGui')

_BillboardGui.Name = 'nilNameTag'
_BillboardGui.Enabled = false
_BillboardGui.Size = UDim2.new(0, 200, 0, 50)
_BillboardGui.AlwaysOnTop = true
_BillboardGui.StudsOffset = Vector3.new(0, 1.8, 0)

local _TextLabel = Instance.new('TextLabel', _BillboardGui)

_TextLabel.Name = 'Tag'
_TextLabel.BackgroundTransparency = 1
_TextLabel.Position = UDim2.new(0, -50, 0, 0)
_TextLabel.Size = UDim2.new(0, 300, 0, 20)
_TextLabel.TextSize = 15
_TextLabel.TextColor3 = Color3.new(0.39215686274509803, 0.39215686274509803, 0.39215686274509803)
_TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
_TextLabel.TextStrokeTransparency = 0.4
_TextLabel.Text = 'nil'
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextScaled = false

local function u27(p21)
    repeat
        wait()
    until p21.Character ~= nil

    p21.Character:WaitForChild('Humanoid')

    local v22 = _Folder:FindFirstChild(p21.Name)

    v22:ClearAllChildren()

    local v23 = _BoxHandleAdornment:Clone()

    v23.Name = p21.Name .. 'Box'
    v23.Adornee = p21.Character
    v23.Parent = v22

    local v24 = _BillboardGui:Clone()

    v24.Name = p21.Name .. 'NameTag'
    v24.Enabled = true
    v24.Parent = v22
    v24.Adornee = p21.Character:WaitForChild('Head', 5)

    if not v24.Adornee then
        return UnloadCharacter(p21)
    end

    v24.Tag.Text = p21.Name
    v23.Color3 = Color3.new(p21.TeamColor.r, p21.TeamColor.g, p21.TeamColor.b)
    v24.Tag.TextColor3 = Color3.new(p21.TeamColor.r, p21.TeamColor.g, p21.TeamColor.b)

    local u25 = nil

    local function v26()
        if not pcall(function()
            p21.Character.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

            math.floor(p21.Character.Humanoid.MaxHealth)
            math.floor(p21.Character.Humanoid.Health)
        end) then
            u25:Disconnect()
        end
    end

    v26()

    u25 = p21.Character.Humanoid.Changed:Connect(v26)
end
local function u30(p28)
    local v29 = _Folder:FindFirstChild(p28.Name)

    if v29 and (v29:FindFirstChild(p28.Name .. 'Box') ~= nil or v29:FindFirstChild(p28.Name .. 'NameTag') ~= nil) then
        v29:ClearAllChildren()
    end
end
local function u33(p31)
    Instance.new('Folder', _Folder).Name = p31.Name

    p31.CharacterAdded:Connect(function()
        pcall(u27, p31)
    end)
    p31.CharacterRemoving:Connect(function()
        pcall(u30, p31)
    end)
    p31.Changed:Connect(function(p32)
        if p32 == 'TeamColor' then
            u30(p31)
            wait()
            u27(p31)
        end
    end)
    u27(p31)
end
local function u36(p34)
    u30(p34)

    local v35 = _Folder:FindFirstChild(p34.Name)

    if v35 then
        v35:Destroy()
    end
end

local v37, v38, v39 = pairs(game:GetService('Players'):GetPlayers())

while true do
    local u40

    v39, u40 = v37(v38, v39)

    if v39 == nil then
        break
    end

    spawn(function()
        pcall(u33, u40)
    end)
end

game:GetService('Players').PlayerAdded:Connect(function(p41)
    pcall(u33, p41)
end)
game:GetService('Players').PlayerRemoving:Connect(function(p42)
    pcall(u36, p42)
end)

game:GetService('Players').LocalPlayer.NameDisplayDistance = 0

if not _G.Reantheajfdfjdgs then
    _G.Reantheajfdfjdgs = ':suifayhgvsdghfsfkajewfrhk321rk213kjrgkhj432rj34f67df'

    local _Players = game:GetService('Players')
    local _LocalPlayer = _Players.LocalPlayer

    function esp(p45, p46)
        if p45.Character then
            if p45.Character:FindFirstChild('GetReal') then
                p45.Character.GetReal.FillColor = p46
            else
                local _Highlight = Instance.new('Highlight')

                _Highlight.RobloxLocked = true
                _Highlight.Name = 'GetReal'
                _Highlight.Adornee = p45.Character
                _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                _Highlight.FillColor = p46
                _Highlight.Parent = p45.Character
            end
        end
    end

    while task.wait() do
        local v48, v49, v50 = pairs(_Players:GetPlayers())

        while true do
            local v51, v52 = v48(v49, v50)

            if v51 == nil then
                break
            end

            v50 = v51

            if v52 ~= _LocalPlayer then
                esp(v52, _G.UseTeamColor and v52.TeamColor.Color or (_LocalPlayer.TeamColor == v52.TeamColor and _G.FriendColor or _G.EnemyColor))
            end
        end
    end
end

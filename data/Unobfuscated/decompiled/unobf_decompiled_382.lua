
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/x2zu/OPEN-SOURCE-UI-ROBLOX/refs/heads/main/X2ZU%20UI%20ROBLOX%20OPEN%20SOURCE/DummyUi-leak-by-x2zu/fetching-main/Tools/Framework.luau'))():Window({
    Title = '\u{5c0f}\u{6708}\u{811a}\u{672c}',
    Desc = '\u{68ee}\u{6797}99\u{591c}',
    Icon = 105059922903197,
    Theme = 'Dark',
    Config = {
        Keybind = Enum.KeyCode.K,
        Size = UDim2.new(0, 500, 0, 400),
    },
    CloseUIButton = {
        Enabled = true,
        Text = '\u{5c0f}\u{6708}',
    },
})
local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Workspace = game:GetService('Workspace')

game:GetService('UserInputService')

local _LocalPlayer = _Players.LocalPlayer
local u6 = false
local u7 = {
    DISTANCE = 50,
    DAMAGE = 999,
    DELAY = 0.05,
}
local v8 = u1
local v9 = u1.Tab(v8, {
    Title = '\u{529f}\u{80fd}\u{4fe1}\u{606f}',
    Icon = 'refresh-cw',
})

v9:Section({
    Title = '\u{4fe1}\u{606f}',
})
v9:Code({
    Title = '\u{5185}\u{5bb9}',
    Code = '1. \u{4ea4}\u{4e92}\u{65e0}\u{51b7}\u{5374}\n2. \u{653b}\u{51fb}\u{5149}\u{73af}\u{529f}\u{80fd}\n3. \u{4f20}\u{9001}\u{529f}\u{80fd}\n4. \u{4f5c}\u{8005}QQ1462317224',
})

local v10 = u1

u1.Line(v10)

local v11 = u1
local v12 = u1.Tab(v11, {
    Title = '\u{73a9}\u{5bb6}',
    Icon = 'user',
})

v12:Section({
    Title = '\u{73a9}\u{5bb6}\u{529f}\u{80fd}',
})
v12:Code({
    Title = '\u{4f7f}\u{7528}\u{6307}\u{5357}',
    Code = '1.\u{5982}\u{6709}\u{95ee}\u{9898}\u{8bf7}\u{8054}\u{7cfb}\u{4f5c}\u{8005}',
})
v12:Toggle({
    Title = '\u{5f00}\u{542f}\u{65e0}\u{51b7}\u{5374}\u{4ea4}\u{4e92}',
    Desc = '\u{4f7f}\u{6240}\u{6709}\u{4ea4}\u{4e92}\u{65e0}\u{9700}\u{51b7}\u{5374}\u{65f6}\u{95f4}',
    Value = false,
    Callback = function(p13)
        local v14, v15, v16 = pairs(workspace:GetDescendants())

        while true do
            local u17

            v16, u17 = v14(v15, v16)

            if v16 == nil then
                break
            end
            if u17:IsA('ProximityPrompt') then
                if p13 then
                    pcall(function()
                        u17.CooldownDuration = 0
                    end)
                    pcall(function()
                        u17.HoldDuration = 0
                    end)
                else
                    pcall(function()
                        u17.CooldownDuration = 1
                    end)
                    pcall(function()
                        u17.HoldDuration = 0.5
                    end)
                end
            end
        end
    end,
})

local v18 = u1

u1.Line(v18)

local v19 = u1
local v20 = u1.Tab(v19, {
    Title = '\u{653b}\u{51fb}',
    Icon = 'crosshair',
})

v20:Section({
    Title = '\u{653b}\u{51fb}\u{529f}\u{80fd}',
})
v20:Code({
    Title = '\u{4f7f}\u{7528}\u{6307}\u{5357}',
    Code = '1. \u{624b}\u{6301}\u{6b66}\u{5668}(\u{65a7}\u{5934}\u{6216}\u{7535}\u{952f})\n2. \u{5f00}\u{542f}\u{529f}\u{80fd}\n3. \u{8c03}\u{6574}\u{653b}\u{51fb}\u{8ddd}\u{79bb}\n4. \u{811a}\u{672c}\u{4f1a}\u{81ea}\u{52a8}\u{8ba9}\u{4f60}\u{653b}\u{51fb}\u{654c}\u{4eba}',
})

local function u29()
    spawn(function()
        while u6 do
            local _Character = _LocalPlayer.Character

            if _Character and _Character:FindFirstChild('HumanoidRootPart') then
                local _HumanoidRootPart = _Character.HumanoidRootPart
                local u23 = _LocalPlayer.Inventory:FindFirstChild('Old Axe') or _LocalPlayer.Inventory:FindFirstChild('Good Axe') or (_LocalPlayer.Inventory:FindFirstChild('Strong Axe') or _LocalPlayer.Inventory:FindFirstChild('Chainsaw'))

                if u23 then
                    local v24, v25, v26 = pairs(_Workspace.Characters:GetChildren())
                    local v27 = 0

                    while true do
                        local u28

                        v26, u28 = v24(v25, v26)

                        if v26 == nil then
                            break
                        end
                        if u28:IsA('Model') and (u28.PrimaryPart and u28 ~= _Character) and (not u28.Name:find('Lost Child') and (u28.Name ~= 'Pelt Trader' and (u28.PrimaryPart.Position - _HumanoidRootPart.Position).Magnitude <= u7.DISTANCE)) then
                            pcall(function()
                                _ReplicatedStorage.RemoteEvents.ToolDamageObject:InvokeServer(u28, u23, u7.DAMAGE, _HumanoidRootPart.CFrame)
                            end)

                            v27 = v27 + 1
                        end
                    end
                elseif u6 then
                    u1:Notify({
                        Title = '\u{26a0}\u{fe0f} \u{6ca1}\u{6709}\u{6b66}\u{5668}',
                        Desc = '\u{8bf7}\u{624b}\u{6301}\u{6b66}\u{5668}(\u{65a7}\u{5934}\u{6216}\u{7535}\u{952f})!',
                        Time = 3,
                    })

                    u6 = false
                end
            end

            wait(u7.DELAY)
        end
    end)
end

v20:Toggle({
    Title = '\u{653b}\u{51fb}\u{5149}\u{73af}',
    Desc = '\u{5f00}\u{542f}\u{540e}\u{4f1a}\u{6709}\u{8303}\u{56f4}\u{653b}\u{51fb}',
    Value = false,
    Callback = function(p30)
        u6 = p30

        if p30 then
            local v31 = _LocalPlayer.Inventory:FindFirstChild('Old Axe') or _LocalPlayer.Inventory:FindFirstChild('Good Axe') or (_LocalPlayer.Inventory:FindFirstChild('Strong Axe') or _LocalPlayer.Inventory:FindFirstChild('Chainsaw'))

            if not v31 then
                u1:Notify({
                    Title = '\u{672a}\u{627e}\u{5230}\u{6b66}\u{5668}',
                    Desc = '\u{8bf7}\u{5148}\u{624b}\u{6301}\u{6b66}\u{5668}\u{518d}\u{5f00}\u{542f}\u{529f}\u{80fd}',
                    Time = 3,
                })

                u6 = false

                return
            end

            u1:Notify({
                Title = '\u{5f00}\u{542f}\u{529f}\u{80fd}',
                Desc = '\u{8ddd}\u{79bb}: ' .. u7.DISTANCE .. ' | \u{6b66}\u{5668}: ' .. v31.Name,
                Time = 2,
            })
            u29()
        else
            u1:Notify({
                Title = '\u{5173}\u{95ed}\u{529f}\u{80fd}',
                Desc = '\u{5df2}\u{5173}\u{95ed}',
                Time = 2,
            })
        end
    end,
})
v20:Slider({
    Title = '\u{653b}\u{51fb}\u{8ddd}\u{79bb}',
    Desc = '\u{8bbe}\u{7f6e}\u{653b}\u{51fb}\u{7684}\u{8ddd}\u{79bb}\u{8303}\u{56f4}',
    Min = 10,
    Max = 500,
    Rounding = 5,
    Value = u7.DISTANCE,
    Callback = function(p32)
        u7.DISTANCE = p32

        if u6 then
            u1:Notify({
                Title = '\u{8ddd}\u{79bb}\u{5df2}\u{66f4}\u{6539}',
                Desc = '\u{65b0}\u{8ddd}\u{79bb}: ' .. p32 .. ' \u{5355}\u{4f4d}',
                Time = 1,
            })
        end
    end,
})
v20:Slider({
    Title = '\u{653b}\u{51fb}\u{901f}\u{5ea6}',
    Desc = '\u{8bbe}\u{7f6e}\u{653b}\u{51fb}\u{95f4}\u{9694}\u{65f6}\u{95f4}',
    Min = 5,
    Max = 100,
    Rounding = 5,
    Value = u7.DELAY * 100,
    Callback = function(p33)
        u7.DELAY = p33 / 100
    end,
})
v20:Button({
    Title = '\u{6d4b}\u{8bd5}\u{5f53}\u{524d}\u{6b66}\u{5668}',
    Desc = '\u{68c0}\u{67e5}\u{5f53}\u{524d}\u{6301}\u{6709}\u{7684}\u{6b66}\u{5668}',
    Callback = function()
        local v34 = _LocalPlayer.Inventory:FindFirstChild('Old Axe') or _LocalPlayer.Inventory:FindFirstChild('Good Axe') or (_LocalPlayer.Inventory:FindFirstChild('Strong Axe') or _LocalPlayer.Inventory:FindFirstChild('Chainsaw'))

        if v34 then
            u1:Notify({
                Title = '\u{627e}\u{5230}\u{6b66}\u{5668}',
                Desc = '\u{5f53}\u{524d}\u{6b66}\u{5668}: ' .. v34.Name,
                Time = 2,
            })
        else
            u1:Notify({
                Title = '\u{6ca1}\u{6709}\u{6b66}\u{5668}',
                Desc = '\u{672a}\u{5728}\u{80cc}\u{5305}\u{4e2d}\u{627e}\u{5230}\u{6b66}\u{5668}',
                Time = 3,
            })
        end
    end,
})

local v35 = u1

u1.Line(v35)

local v36 = u1
local v37 = u1.Tab(v36, {
    Title = '\u{4f20}\u{9001}\u{5230}\u{7269}\u{54c1}',
    Icon = 'package',
})

v37:Section({
    Title = '\u{7269}\u{54c1}\u{4f20}\u{9001}',
})
v37:Code({
    Title = '\u{4f7f}\u{7528}\u{6307}\u{5357}',
    Code = '1. \u{8bf7}\u{5148}\u{9009}\u{62e9}\u{7269}\u{54c1}\u{518d}\u{4f20}\u{9001}',
})

local u38 = nil

local function u41(p39)
    if p39:IsA('BasePart') then
        return p39.CFrame
    else
        local v40 = p39:IsA('Model') and (p39.PrimaryPart or p39:FindFirstChildWhichIsA('BasePart'))

        if v40 then
            return v40.CFrame
        else
            return nil
        end
    end
end

local v49 = (function()
    local _Items = workspace:FindFirstChild('Items')
    local v43 = {}
    local v44 = {}

    if _Items then
        local v45, v46, v47 = ipairs(_Items:GetChildren())

        while true do
            local v48

            v47, v48 = v45(v46, v47)

            if v47 == nil then
                break
            end
            if not v43[v48.Name] then
                v43[v48.Name] = true

                table.insert(v44, v48.Name)
            end
        end
    end

    return v44
end)()

v37:Dropdown({
    Title = '\u{9009}\u{62e9}\u{7269}\u{54c1}',
    Desc = '\u{9009}\u{62e9}\u{8981}\u{4f20}\u{9001}\u{5230}\u{7684}\u{7269}\u{54c1}',
    List = v49,
    Value = v49[1] or '',
    Callback = function(p50)
        u38 = p50
    end,
})
v37:Button({
    Title = '\u{4f20}\u{9001}\u{5230}\u{7269}\u{54c1}',
    Desc = '\u{4f20}\u{9001}\u{5230}\u{9009}\u{4e2d}\u{7684}\u{7269}\u{54c1}\u{4f4d}\u{7f6e}',
    Callback = function()
        if u38 then
            local _Items2 = workspace:FindFirstChild('Items')

            if _Items2 then
                local v52, v53, v54 = ipairs(_Items2:GetChildren())
                local v55 = {}

                while true do
                    local v56

                    v54, v56 = v52(v53, v54)

                    if v54 == nil then
                        break
                    end
                    if v56.Name == u38 then
                        table.insert(v55, v56)
                    end
                end

                if #v55 ~= 0 then
                    local v57 = u41(v55[math.random(1, #v55)])

                    if v57 then
                        local _HumanoidRootPart2 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

                        if _HumanoidRootPart2 then
                            _HumanoidRootPart2.CFrame = v57 + Vector3.new(0, 5, 0)

                            u1:Notify({
                                Title = '\u{6210}\u{529f}',
                                Desc = '\u{5df2}\u{4f20}\u{9001}\u{5230} ' .. u38,
                                Time = 2,
                            })
                        else
                            u1:Notify({
                                Title = '\u{8b66}\u{544a}',
                                Desc = '\u{672a}\u{627e}\u{5230}\u{73a9}\u{5bb6}\u{89d2}\u{8272}',
                                Time = 3,
                            })
                        end
                    else
                        u1:Notify({
                            Title = '\u{9519}\u{8bef}',
                            Desc = '\u{65e0}\u{6cd5}\u{83b7}\u{53d6}\u{7269}\u{54c1}\u{4f4d}\u{7f6e}',
                            Time = 3,
                        })
                    end
                else
                    u1:Notify({
                        Title = '\u{9519}\u{8bef}',
                        Desc = '\u{672a}\u{627e}\u{5230}\u{5339}\u{914d}\u{7684}\u{7269}\u{54c1}: ' .. u38,
                        Time = 3,
                    })

                    return
                end
            else
                u1:Notify({
                    Title = '\u{9519}\u{8bef}',
                    Desc = '\u{672a}\u{627e}\u{5230}\u{7269}\u{54c1}\u{6587}\u{4ef6}\u{5939}',
                    Time = 3,
                })

                return
            end
        else
            u1:Notify({
                Title = '\u{8b66}\u{544a}',
                Desc = '\u{8bf7}\u{5148}\u{9009}\u{62e9}\u{7269}\u{54c1}',
                Time = 3,
            })

            return
        end
    end,
})

local v59 = u1

u1.Line(v59)

local v60 = u1
local v61 = u1.Tab(v60, {
    Title = '\u{4f20}\u{9001}\u{5230}\u{5c0f}\u{5b69}',
    Icon = 'baby',
})

v61:Section({
    Title = '\u{5c0f}\u{5b69}\u{4f20}\u{9001}',
})
v61:Code({
    Title = '\u{4f7f}\u{7528}\u{6307}\u{5357}',
    Code = '1. \u{8bf7}\u{5148}\u{9009}\u{62e9}\u{5c0f}\u{5b69}\u{518d}\u{4f20}\u{9001}',
})

local u62 = nil
local v70 = (function()
    local v63 = workspace:WaitForChild('Characters'):GetChildren()
    local v64, v65, v66 = pairs(v63)
    local v67 = {}
    local v68 = {}

    while true do
        local v69

        v66, v69 = v64(v65, v66)

        if v66 == nil then
            break
        end
        if v69:IsA('Model') and (string.match(v69.Name, '^Lost Child') and not v67[v69.Name]) then
            table.insert(v68, v69.Name)

            v67[v69.Name] = true
        end
    end

    return v68
end)()

v61:Dropdown({
    Title = '\u{9009}\u{62e9}\u{5c0f}\u{5b69}',
    Desc = '\u{9009}\u{62e9}\u{8981}\u{4f20}\u{9001}\u{5230}\u{7684}\u{5c0f}\u{5b69}',
    List = v70,
    Value = v70[1] or '',
    Callback = function(p71)
        u62 = p71
    end,
})
v61:Button({
    Title = '\u{4f20}\u{9001}\u{5230}\u{5c0f}\u{5b69}',
    Desc = '\u{4f20}\u{9001}\u{5230}\u{9009}\u{4e2d}\u{7684}\u{5c0f}\u{5b69}\u{4f4d}\u{7f6e}',
    Callback = function()
        if u62 then
            local v72 = workspace:FindFirstChild('Characters'):FindFirstChild(u62)
            local _LocalPlayer2 = game.Players.LocalPlayer

            if v72 and _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer2.Character.HumanoidRootPart.CFrame = v72:GetModelCFrame()

                u1:Notify({
                    Title = '\u{6210}\u{529f}',
                    Desc = '\u{5df2}\u{4f20}\u{9001}\u{5230} ' .. u62,
                    Time = 2,
                })
            else
                u1:Notify({
                    Title = '\u{9519}\u{8bef}',
                    Desc = '\u{672a}\u{627e}\u{5230}\u{76ee}\u{6807}\u{6216}\u{73a9}\u{5bb6}',
                    Time = 3,
                })
            end
        else
            u1:Notify({
                Title = '\u{8b66}\u{544a}',
                Desc = '\u{8bf7}\u{5148}\u{9009}\u{62e9}\u{5c0f}\u{5b69}',
                Time = 3,
            })
        end
    end,
})

local v74 = u1

u1.Line(v74)

local v75 = u1
local v76 = u1.Tab(v75, {
    Title = '\u{4f20}\u{9001}\u{5230}\u{5730}\u{70b9}',
    Icon = 'map-pin',
})

v76:Section({
    Title = '\u{5730}\u{70b9}\u{4f20}\u{9001}',
})
v76:Code({
    Title = '\u{4f7f}\u{7528}\u{6307}\u{5357}',
    Code = '1. \u{5982}\u{679c}\u{4f20}\u{9001}\u{540e}\u{6ca1}\u{6709}\u{53cd}\u{5e94}\u{ff0c}\u{8868}\u{793a}\u{8be5}\u{5730}\u{70b9}\u{5c1a}\u{672a}\u{751f}\u{6210}',
})
v76:Button({
    Title = '\u{4f20}\u{9001}\u{81f3}\u{7bdd}\u{706b}',
    Desc = '\u{4f20}\u{9001}\u{5230}\u{4e3b}\u{7bdd}\u{706b}\u{4f4d}\u{7f6e}',
    Callback = function()
        local _LocalPlayer3 = game.Players.LocalPlayer
        local _HumanoidRootPart3 = (_LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local _MainFire = workspace:WaitForChild('Map'):WaitForChild('Campground'):WaitForChild('MainFire')

        if _MainFire and (_MainFire:IsA('Model') and _MainFire.PrimaryPart) then
            _HumanoidRootPart3.CFrame = _MainFire.PrimaryPart.CFrame + Vector3.new(0, 5, 0)

            u1:Notify({
                Title = '\u{6210}\u{529f}',
                Desc = '\u{5df2}\u{4f20}\u{9001}\u{5230}\u{7bdd}\u{706b}',
                Time = 2,
            })
        else
            u1:Notify({
                Title = '\u{9519}\u{8bef}',
                Desc = '\u{672a}\u{627e}\u{5230}\u{7bdd}\u{706b}',
                Time = 3,
            })
        end
    end,
})
v76:Button({
    Title = '\u{4f20}\u{9001}\u{81f3}\u{6559}\u{5f92}\u{636e}\u{70b9}',
    Desc = '\u{4f20}\u{9001}\u{5230}\u{94bb}\u{77f3}\u{5b9d}\u{7bb1}\u{4f4d}\u{7f6e}',
    Callback = function()
        local _LocalPlayer4 = game.Players.LocalPlayer
        local _HumanoidRootPart4 = (_LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local _StrongholdDiamondChest = workspace:WaitForChild('Items'):WaitForChild('Stronghold Diamond Chest')

        if _StrongholdDiamondChest and (_StrongholdDiamondChest:IsA('Model') and _StrongholdDiamondChest.PrimaryPart) then
            _HumanoidRootPart4.CFrame = _StrongholdDiamondChest.PrimaryPart.CFrame + Vector3.new(0, 5, 0)

            u1:Notify({
                Title = '\u{6210}\u{529f}',
                Desc = '\u{5df2}\u{4f20}\u{9001}\u{5230}\u{94bb}\u{77f3}\u{57fa}\u{5730}',
                Time = 2,
            })
        else
            u1:Notify({
                Title = '\u{9519}\u{8bef}',
                Desc = '\u{672a}\u{627e}\u{5230}\u{94bb}\u{77f3}\u{5b9d}\u{7bb1}',
                Time = 3,
            })
        end
    end,
})
v76:Button({
    Title = '\u{4f20}\u{9001}\u{81f3}\u{5916}\u{661f}\u{4eba}\u{57fa}\u{5730}',
    Desc = '\u{4f20}\u{9001}\u{5230}\u{5916}\u{661f}\u{4eba}\u{5b9d}\u{7bb1}\u{4f4d}\u{7f6e}',
    Callback = function()
        local _LocalPlayer5 = game.Players.LocalPlayer
        local _HumanoidRootPart5 = (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local _AlienChest = workspace:WaitForChild('Items'):WaitForChild('Alien Chest')

        if _AlienChest and (_AlienChest:IsA('Model') and _AlienChest.PrimaryPart) then
            _HumanoidRootPart5.CFrame = _AlienChest.PrimaryPart.CFrame + Vector3.new(0, 5, 0)

            u1:Notify({
                Title = '\u{6210}\u{529f}',
                Desc = '\u{5df2}\u{4f20}\u{9001}\u{5230}\u{5916}\u{661f}\u{4eba}\u{57fa}\u{5730}',
                Time = 2,
            })
        else
            u1:Notify({
                Title = '\u{9519}\u{8bef}',
                Desc = '\u{672a}\u{627e}\u{5230}\u{5916}\u{661f}\u{4eba}\u{5b9d}\u{7bb1}',
                Time = 3,
            })
        end
    end,
})
spawn(function()
    while true do
        repeat
            wait(5)
        until u6 and not (_LocalPlayer.Inventory:FindFirstChild('Old Axe') or _LocalPlayer.Inventory:FindFirstChild('Good Axe') or (_LocalPlayer.Inventory:FindFirstChild('Strong Axe') or _LocalPlayer.Inventory:FindFirstChild('Chainsaw')))

        u6 = false

        u1:Notify({
            Title = '\u{5931}\u{53bb}\u{6b66}\u{5668}',
            Desc = '\u{5149}\u{73af}\u{529f}\u{80fd}\u{5df2}\u{5173}\u{95ed}\u{ff0c}\u{56e0}\u{4e3a}\u{672a}\u{627e}\u{5230}\u{6b66}\u{5668}',
            Time = 3,
        })
    end
end)

local v86 = u1

u1.Notify(v86, {
    Title = '\u{5c0f}\u{6708}\u{811a}\u{672c}\u{5df2}\u{52a0}\u{8f7d}',
    Desc = '\u{795d}\u{60a8}\u{4f7f}\u{7528}\u{6109}\u{5feb}\u{ff0c}\u{5982}\u{6709}\u{95ee}\u{9898}\u{8bf7}\u{8054}\u{7cfb}\u{6211}',
    Time = 4,
})
print('\u{5c0f}\u{6708}\u{811a}\u{672c}\u{5df2}\u{52a0}\u{8f7d}!')

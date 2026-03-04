
local _syn = getgenv().syn

getgenv().syn = false

local v2 = loadstring(game:HttpGet('https://pastebin.com/raw/AnN9uUxa'))()

getgenv().syn = _syn

local v3 = v2:MakeWindow({
    Name = "Dandy's World",
    IntroText = 'Welcome!',
    IntroIcon = 'rbxassetid://72299946998070',
})
local v4 = v3:MakeTab({
    Name = 'Main',
    Icon = 'rbxassetid://101170905357603',
})
local v5 = v3:MakeTab({
    Name = 'Teleports',
    Icon = 'rbxassetid://129997161088994',
})
local v6 = v3:MakeTab({
    Name = 'Credits',
    Icon = 'rbxassetid://123383921109662',
})
local _Players = game.Players
local _LocalPlayer = game.Players.LocalPlayer
local _RunService = game:GetService('RunService')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _Lighting = game:GetService('Lighting')
local u12 = nil

getgenv().settings = {
    monsters = false,
    generators = false,
    players = false,
    items = false,
    speed = false,
    aura = false,
    skillcheck = false,
}

local function u19()
    local v13 = _Players
    local v14, v15, v16 = pairs(v13:GetPlayers())
    local v17 = {}

    while true do
        local v18

        v16, v18 = v14(v15, v16)

        if v16 == nil then
            break
        end
        if v18 ~= _LocalPlayer then
            table.insert(v17, v18.Name)
        end
    end

    return v17
end
local function u22(p20)
    local v21 = _Players:FindFirstChild(p20)

    if v21 and v21.Character and v21.Character:FindFirstChild('HumanoidRootPart') then
        _LocalPlayer.Character:MoveTo(v21.Character.HumanoidRootPart.Position)
    end
end

v4:AddToggle({
    Name = 'Speedhack',
    Default = false,
    Callback = function(p23)
        getgenv().settings.speed = p23

        while getgenv().settings.speed do
            local v24 = _RunService.Heartbeat:Wait()

            if _LocalPlayer.Character.Humanoid.MoveDirection.Magnitude > 0 then
                _LocalPlayer.Character:TranslateBy(_LocalPlayer.Character.Humanoid.MoveDirection * 2 * v24 * 10)
            end
        end
    end,
})

if game.PlaceId ~= 16552821455 then
    if game.PlaceId == 16116270224 then
        local v25, v26, v27 = pairs(game:GetService('ReplicatedStorage').TowerData:GetChildren())
        local u28 = _LocalPlayer
        local v29 = {}

        while true do
            local v30

            v27, v30 = v25(v26, v27)

            if v27 == nil then
                break
            end

            table.insert(v29, v30.Name)
        end

        local v31, v32, v33 = pairs(game:GetService('ReplicatedStorage').TrinketData:GetChildren())
        local v34 = {}

        while true do
            local v35

            v33, v35 = v31(v32, v33)

            if v33 == nil then
                break
            end

            table.insert(v34, v35.Name)
        end

        v4:AddDropdown({
            Name = 'Buy Towers',
            Default = '',
            Options = v29,
            Callback = function(p36)
                game:GetService('ReplicatedStorage'):WaitForChild('BuyTower'):InvokeServer(p36)
            end,
        })
        v4:AddDropdown({
            Name = 'Buy Trinkets',
            Default = '',
            Options = v34,
            Callback = function(p37)
                game:GetService('ReplicatedStorage'):WaitForChild('BuyTrinket'):InvokeServer(p37)
            end,
        })
        v5:AddDropdown({
            Name = 'Elevators',
            Default = '',
            Options = {
                'Elevator #1',
                'Elevator #2',
                'Elevator #3',
            },
            Callback = function(p38)
                if p38 == 'Elevator #1' then
                    u28.Character.HumanoidRootPart.CFrame = CFrame.new(-33, 23, -93)
                elseif p38 == 'Elevator #2' then
                    u28.Character.HumanoidRootPart.CFrame = CFrame.new(14, 23, -141)
                elseif p38 == 'Elevator #3' then
                    u28.Character.HumanoidRootPart.CFrame = CFrame.new(63, 23, -92)
                end
            end,
        })
        v5:AddButton({
            Name = 'Shop',
            Callback = function()
                u28.Character.HumanoidRootPart.CFrame = CFrame.new(-0, 20, 21)
            end,
        })

        u12 = v5:AddDropdown({
            Name = 'Players',
            Default = '',
            Options = u19(),
            Callback = function(p39)
                u22(p39)
            end,
        })
    end
else
    local function u43(p40, p41)
        local _Highlight = Instance.new('Highlight')

        _Highlight.Name = 'ESP'
        _Highlight.Parent = p40
        _Highlight.FillColor = p41
    end
    local function u75()
        pcall(function()
            local v44, v45, v46 = pairs(game.Workspace:WaitForChild('CurrentRoom'):GetChildren())

            while true do
                local v47

                v46, v47 = v44(v45, v46)

                if v46 == nil then
                    break
                end
                if v47:IsA('Model') then
                    local function v61(p48, p49, p50, p51)
                        local v52 = p51 and p51:FindFirstChild(p48) or game.Workspace:FindFirstChild(p48)

                        if getgenv().settings[p50] then
                            local v53, v54, v55 = pairs(v52:GetChildren())

                            while true do
                                local v56

                                v55, v56 = v53(v54, v55)

                                if v55 == nil then
                                    break
                                end
                                if not v56:FindFirstChild('ESP') then
                                    u43(v56, p49)
                                end
                            end
                        else
                            local v57, v58, v59 = pairs(v52:GetDescendants())

                            while true do
                                local v60

                                v59, v60 = v57(v58, v59)

                                if v59 == nil then
                                    break
                                end
                                if v60.Name == 'ESP' and v60:IsA('Highlight') then
                                    v60:Destroy()
                                end
                            end
                        end
                    end

                    v61('InGamePlayers', Color3.new(0.235294, 0.247059, 1), 'players')
                    v61('Monsters', Color3.new(1, 0, 0), 'monsters', v47)

                    if getgenv().settings.generators then
                        local v62, v63, v64 = pairs(v47:WaitForChild('Generators'):GetChildren())

                        while true do
                            local v65

                            v64, v65 = v62(v63, v64)

                            if v64 == nil then
                                break
                            end
                            if not v65:FindFirstChild('ESP') then
                                u43(v65, Color3.new(0.643137, 0.643137, 0.643137))
                            end

                            local v66, v67, v68 = pairs(v65:GetDescendants())

                            while true do
                                local v69

                                v68, v69 = v66(v67, v68)

                                if v68 == nil then
                                    break
                                end
                                if v69.Name == 'Completed' and (v69:IsA('BoolValue') and v69.Value) then
                                    local _ESP = v65:FindFirstChild('ESP')

                                    if _ESP then
                                        _ESP.FillColor = Color3.new(0, 1, 0)
                                    end
                                end
                            end
                        end
                    else
                        local v71, v72, v73 = pairs(v47:WaitForChild('Generators'):GetDescendants())

                        while true do
                            local v74

                            v73, v74 = v71(v72, v73)

                            if v73 == nil then
                                break
                            end
                            if v74.Name == 'ESP' and v74:IsA('Highlight') then
                                v74:Destroy()
                            end
                        end
                    end

                    v61('Items', Color3.new(0, 1, 0.133333), 'items', v47)
                end
            end
        end)
    end
    local function u88()
        if getgenv().settings.aura then
            pcall(function()
                local v76, v77, v78 = pairs(game.Workspace:WaitForChild('CurrentRoom'):GetChildren())

                while true do
                    local v79

                    v78, v79 = v76(v77, v78)

                    if v78 == nil then
                        break
                    end

                    local v80, v81, v82 = pairs(v79:WaitForChild('Items'):GetChildren())

                    while true do
                        local v83

                        v82, v83 = v80(v81, v82)

                        if v82 == nil then
                            break
                        end

                        local v84, v85, v86 = pairs(v83:GetDescendants())

                        while true do
                            local v87

                            v86, v87 = v84(v85, v86)

                            if v86 == nil then
                                break
                            end
                            if v87.Name == 'ProximityPrompt' and (_LocalPlayer.Character.HumanoidRootPart.Position - v87.Parent.Position).Magnitude <= 6 then
                                fireproximityprompt(v87, 6)
                            end
                        end
                    end
                end
            end)
        end
    end

    local _SkillCheckFrame = _LocalPlayer.PlayerGui.ScreenGui:WaitForChild('Menu'):FindFirstChild('SkillCheckFrame')
    local v90 = _SkillCheckFrame
    local u91 = _SkillCheckFrame.FindFirstChild(v90, 'GoldArea')
    local v92 = _SkillCheckFrame
    local u93 = _SkillCheckFrame.FindFirstChild(v92, 'Marker')

    v4:AddToggle({
        Name = 'Item Aura',
        Default = false,
        Callback = function(p94)
            getgenv().settings.aura = p94

            u88()
        end,
    })

    local u95 = nil

    v4:AddButton({
        Name = 'Pickup All Capsules',
        Callback = function()
            pcall(function()
                u95 = _LocalPlayer.Character.HumanoidRootPart.CFrame

                local v96, v97, v98 = pairs(game.Workspace:WaitForChild('CurrentRoom'):GetChildren())

                while true do
                    local v99

                    v98, v99 = v96(v97, v98)

                    if v98 == nil then
                        break
                    end

                    local v100, v101, v102 = pairs(v99:WaitForChild('Items'):GetChildren())

                    while true do
                        local v103

                        v102, v103 = v100(v101, v102)

                        if v102 == nil then
                            break
                        end
                        if v103.Name == 'ResearchCapsule' then
                            _LocalPlayer.Character.HumanoidRootPart.CFrame = v103:FindFirstChild('Prompt').CFrame

                            wait(0.2)
                            fireproximityprompt(v103:FindFirstChild('Prompt'):FindFirstChild('ProximityPrompt'), 6)
                            wait(0.2)
                        end
                    end
                end

                wait(0.2)

                _LocalPlayer.Character.HumanoidRootPart.CFrame = u95
            end)
        end,
    })
    v4:AddToggle({
        Name = 'Auto Skillcheck',
        Default = false,
        Callback = function(p104)
            getgenv().settings.skillcheck = p104

            while getgenv().settings.skillcheck do
                pcall(function()
                    if _SkillCheckFrame.Visible == true and u93.AbsolutePosition.Magnitude >= u91.AbsolutePosition.Magnitude then
                        _VirtualInputManager:SendKeyEvent(true, 'Space', false, game)
                        _VirtualInputManager:SendKeyEvent(false, 'Space', false, game)
                    end

                    task.wait()
                end)
            end
        end,
    })
    v4:AddButton({
        Name = 'FullBright',
        Callback = function()
            _Lighting.Brightness = 2
            _Lighting.ClockTime = 14
            _Lighting.FogEnd = 100000
            _Lighting.GlobalShadows = false
            _Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
        end,
    })
    v4:AddSection({
        Name = 'ESP',
    })

    local v105, v106, v107 = ipairs({
        'Monsters',
        'Generators',
        'Items',
        'Players',
    })
    local u108 = u88
    local v109 = _RunService
    local u110 = _LocalPlayer

    while true do
        local u111

        v107, u111 = v105(v106, v107)

        if v107 == nil then
            break
        end

        v4:AddToggle({
            Name = u111,
            Default = false,
            Callback = function(p112)
                getgenv().settings[string.lower(u111)] = p112

                u75()
            end,
        })
    end

    v5:AddButton({
        Name = 'Generator',
        Callback = function()
            pcall(function()
                local v113, v114, v115 = pairs(game.Workspace:WaitForChild('CurrentRoom'):GetChildren())

                while true do
                    local v116

                    v115, v116 = v113(v114, v115)

                    if v115 == nil then
                        break
                    end

                    local v117, v118, v119 = pairs(v116:WaitForChild('Generators'):GetChildren())

                    while true do
                        local v120

                        v119, v120 = v117(v118, v119)

                        if v119 == nil then
                            break
                        end
                        if v120.Stats.Completed.Value ~= true then
                            local _Prompt = v120:FindFirstChild('Prompt')

                            if _Prompt and _Prompt:IsA('BasePart') then
                                u110.Character.HumanoidRootPart.CFrame = _Prompt.CFrame
                            end
                        end
                    end
                end
            end)
        end,
    })
    v5:AddButton({
        Name = 'Elevator',
        Callback = function()
            local _Elevators = workspace:FindFirstChild('Elevators')
            local v123 = _Elevators and _Elevators.Elevator:FindFirstChild('ForceZone')

            if v123 then
                u110.Character.HumanoidRootPart.CFrame = v123.CFrame
            end
        end,
    })

    u12 = v5:AddDropdown({
        Name = 'Players',
        Default = '',
        Options = u19(),
        Callback = function(p124)
            u22(p124)
        end,
    })

    v109.RenderStepped:Connect(function()
        u75()
        u108()
    end)
end

v6:AddLabel('Made by @Bac0nH1ckOff')
v6:AddLabel('For the telegram channel @arceusxscripts')
v6:AddButton({
    Name = 'Telegram Channel',
    Callback = function()
        setclipboard('https://t.me/arceusxscripts')
    end,
})

local function v125()
    u12:Refresh(u19(), true)
end

_Players.PlayerAdded:Connect(v125)
_Players.PlayerRemoving:Connect(v125)
v2:Init()

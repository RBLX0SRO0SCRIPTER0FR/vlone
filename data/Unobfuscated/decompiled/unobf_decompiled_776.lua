
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/jensonhirst/Orion/main/source'))()
local _LocalPlayer = game.Players.LocalPlayer
local _ReplicatedStorage = game.ReplicatedStorage
local _ATMGui = game.Players.LocalPlayer.PlayerGui.ATMGui
local u5 = game.ReplicatedStorage.Tools.PurchaseTools:GetChildren()
local _TimeInput = _ATMGui.ATMFrame.TimeInput
local _ = _ATMGui.ATMFrame.AllButton
local _ = _ATMGui.ATMFrame.DepositButton
local _ = _ReplicatedStorage.Remote.RemoteEvents.Bank.Deposit
local _Withdraw = _ReplicatedStorage.Remote.RemoteEvents.Bank.Withdraw
local v8 = v1:MakeWindow({
    Name = 'DRAX ON TOP, ' .. _LocalPlayer.Name,
    IntroText = 'Welcome, ' .. _LocalPlayer.Name,
})
local v9 = v8:MakeTab({
    Name = 'Information',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v9:AddLabel('Made By yousef0_03')
v9:AddLabel('Age, ' .. _LocalPlayer.AccountAge)
v9:AddLabel('Name, ' .. _LocalPlayer.Name)
v9:AddLabel('DisplayName, ' .. _LocalPlayer.DisplayName)

local v10 = v8:MakeTab({
    Name = 'Reach',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v10:AddSection({
    Name = 'Reach',
})
v10:AddButton({
    Name = 'Reach(Normal)',
    Callback = function()
        local v11, v12, v13 = pairs(game:GetService('Players').LocalPlayer.Character:GetChildren())

        while true do
            local v14

            v13, v14 = v11(v12, v13)

            if v13 == nil then
                break
            end
            if v14:isA('Tool') then
                local _SelectionBox = Instance.new('SelectionBox', v14.Handle)

                v14.Handle.Massless = true
                v14.Handle.Transparency = 0
                _SelectionBox.Adornee = v14.Handle
                v14.Handle.Size = Vector3.new(30, 30, 30)

                local _SelectionBox2 = Instance.new('SelectionBox', v14.Handle)

                _SelectionBox2.Adornee = v14.Handle
                _SelectionBox2.Color3 = Color3.new(0, 0.313725, 0.47451)
            end
        end
    end,
})
v10:AddButton({
    Name = 'Reach(Insane)',
    Callback = function()
        local v17, v18, v19 = pairs(game:GetService('Players').LocalPlayer.Character:GetChildren())

        while true do
            local v20

            v19, v20 = v17(v18, v19)

            if v19 == nil then
                break
            end
            if v20:isA('Tool') then
                local _SelectionBox3 = Instance.new('SelectionBox', v20.Handle)

                v20.Handle.Massless = true
                v20.Handle.Transparency = 0
                _SelectionBox3.Adornee = v20.Handle
                v20.Handle.Size = Vector3.new(999999, 99999, 999999)

                local _SelectionBox4 = Instance.new('SelectionBox', v20.Handle)

                _SelectionBox4.Adornee = v20.Handle
                _SelectionBox4.Color3 = Color3.new(0, 0.313725, 0.47451)
            end
        end
    end,
})

local v23 = v8:MakeTab({
    Name = 'AutoFarmCoins',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})
local u24 = false

v23:AddToggle({
    Name = 'AutoFarmCoin',
    Default = false,
    Callback = function(p25)
        u24 = p25

        if u24 then
            task.spawn(function()
                while u24 do
                    local _Character = _LocalPlayer.Character

                    if _Character and _Character:FindFirstChild('HumanoidRootPart') then
                        local _HumanoidRootPart = _Character.HumanoidRootPart
                        local _EventCoin = game.Workspace:FindFirstChild('EventCoin')

                        if _EventCoin then
                            _HumanoidRootPart.CFrame = _EventCoin.CFrame

                            wait(0.2)

                            _HumanoidRootPart.CFrame = CFrame.new(-3.46370196, 3.88659811, 3.39958572, 0.998434365, 7.12334813e-9, 0.0559355468, -6.99788227e-9, 1, -2.43891241e-9, -0.0559355468, 2.04366368e-9, 0.998434365)
                        else
                            print('\u{fffd}\u{645} \u{64a}\u{62a}\u{645} \u{631}\u{633}\u{628}\u{646}\u{647} \u{639}\u{645}\u{644}\u{647}')
                        end
                    end

                    wait(0.5)
                end
            end)
        end
    end,
})

local v29 = v8:MakeTab({
    Name = 'Bank & ATM',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v29:AddButton({
    Name = 'Open ATM',
    Callback = function()
        _ATMGui.Enabled = true
    end,
})
v29:AddTextbox({
    Name = 'Set Amount Of Time ( From Bank )',
    Default = '',
    TextDisappear = true,
    Callback = function(p30)
        local v31 = tonumber(p30)

        if v31 and _Withdraw then
            _TimeInput.Text = tostring(v31)

            wait(0.1)
            _Withdraw:FireServer(v31)
        end
    end,
})

local v32 = v8:MakeTab({
    Name = 'Misc',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v32:AddButton({
    Name = 'Get All Swords & Potion (Fake) Potion(Real) (NOT FE)',
    Callback = function()
        local v33, v34, v35 = pairs(u5)

        while true do
            local v36

            v35, v36 = v33(v34, v35)

            if v35 == nil then
                break
            end

            v36.Parent = _LocalPlayer.Backpack
        end
    end,
})
v32:AddButton({
    Name = 'Dex',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/dyyll/Dex-V5-leak/refs/heads/main/Dex%20V5.lua'))()
    end,
})
v32:AddButton({
    Name = 'Infinite Yield',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end,
})
v32:AddButton({
    Name = 'TP Tool',
    Callback = function()
        mouse = game.Players.LocalPlayer:GetMouse()
        tool = Instance.new('Tool')
        tool.RequiresHandle = false
        tool.Name = 'Tp tool(Equip to Click TP)'

        tool.Activated:connect(function()
            local v37 = mouse.Hit + Vector3.new(0, 2.5, 0)
            local v38 = CFrame.new(v37.X, v37.Y, v37.Z)

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v38
        end)

        tool.Parent = game.Players.LocalPlayer.Backpack
    end,
})

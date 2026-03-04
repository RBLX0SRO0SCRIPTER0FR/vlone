
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/test', true))()
local _UltaverseStoreTycoon = v1:CreateWindow('Ultaverse Store Tycoon')

_UltaverseStoreTycoon:AddToggle({
    text = 'Auto Tycoon',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.Tycoon = p3

        print('Tycoon: ', p3)

        if p3 then
            Tycoon()
        end
    end,
})

function Tycoon()
    spawn(function()
        _G.Tycoon = true

        while _G.Tycoon do
            wait()
            pcall(function()
                local v4, v5, v6 = pairs(game:GetService('Workspace'):GetChildren())

                while true do
                    local v7

                    v6, v7 = v4(v5, v6)

                    if v6 == nil then
                        if game:GetService('Players').LocalPlayer.PlayerGui.ReactTree.App.TycoonUI.ElementStylePicker.Visible == true then
                            local _VirtualInputManager = game:GetService('VirtualInputManager')
                            local _UseButton = game:GetService('Players').LocalPlayer.PlayerGui:WaitForChild('ReactTree'):WaitForChild('App'):WaitForChild('TycoonUI'):WaitForChild('ElementStylePicker'):WaitForChild('ElementStylePreview'):WaitForChild('UseButton')

                            if _UseButton then
                                local v10 = _UseButton.AbsolutePosition + _UseButton.AbsoluteSize / 2
                                local v11 = Vector2.new(v10.X, v10.Y + 30)

                                _VirtualInputManager:SendMouseButtonEvent(v11.X, v11.Y, 0, true, game, 0)
                                _VirtualInputManager:SendMouseButtonEvent(v11.X, v11.Y, 0, false, game, 0)
                            end
                        end

                        wait(1)

                        return
                    end
                    if string.split(v7.Name, '_Tycoon')[1] == game.Players.LocalPlayer.Name then
                        local v12, v13, v14 = pairs(v7:GetDescendants())

                        while true do
                            local v15

                            v14, v15 = v12(v13, v14)

                            if v14 == nil then
                                break
                            end
                            if v15.Name == 'ProximityPrompt' and v15.Enabled == true then
                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v7.MainItems.Cashier.Bank.Pad.Position)

                                wait(0.2)

                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v15.Parent.Position)

                                wait(0.2)
                                fireproximityprompt(v15)

                                break
                            end
                        end
                    end
                end
            end)
        end
    end)
end

_UltaverseStoreTycoon:AddToggle({
    text = 'Find Boxes',
    flag = 'toggle',
    state = false,
    callback = function(p16)
        _G.Boxes = p16

        print('Boxes: ', p16)

        if p16 then
            Boxes()
        end
    end,
})

function Boxes()
    spawn(function()
        _G.Boxes = true

        while _G.Boxes do
            wait()
            pcall(function()
                local v17, v18, v19 = pairs(workspace.Plots.PickupTime.groups:GetDescendants())

                while true do
                    local v20

                    v19, v20 = v17(v18, v19)

                    if v19 == nil then
                        break
                    end
                    if string.find(v20.Name, 'SpawnedBox_') and v20.Enabled == true then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v20.Parent.Box.Position)

                        wait(0.2)
                        fireproximityprompt(v20)

                        break
                    end
                end

                wait(1)

                if game:GetService('Players').LocalPlayer.PlayerGui.ReactTree.App.OrderPrompt.mainFrame.Visible == true then
                    local _VirtualInputManager2 = game:GetService('VirtualInputManager')
                    local _mainFrame = game:GetService('Players').LocalPlayer.PlayerGui.ReactTree.App.OrderPrompt.mainFrame

                    if _mainFrame then
                        local v23 = _mainFrame.AbsolutePosition + _mainFrame.AbsoluteSize / 2
                        local v24 = Vector2.new(v23.X, v23.Y + 30)

                        for _ = 1, 5 do
                            _VirtualInputManager2:SendMouseButtonEvent(v24.X, v24.Y, 0, true, game, 0)
                            _VirtualInputManager2:SendMouseButtonEvent(v24.X, v24.Y, 0, false, game, 0)
                            wait(0.1)
                        end
                    end
                end

                wait(0.2)

                if game:GetService('Players').LocalPlayer.PlayerGui.ReactTree.App.BoxOpener.Visible == true then
                    local _VirtualInputManager3 = game:GetService('VirtualInputManager')
                    local _BoxOpener = game:GetService('Players').LocalPlayer.PlayerGui.ReactTree.App.BoxOpener

                    if _BoxOpener then
                        local v27 = _BoxOpener.AbsolutePosition + _BoxOpener.AbsoluteSize / 2
                        local v28 = Vector2.new(v27.X, v27.Y + 30)

                        for _ = 1, 2 do
                            _VirtualInputManager3:SendMouseButtonEvent(v28.X, v28.Y, 0, true, game, 0)
                            _VirtualInputManager3:SendMouseButtonEvent(v28.X, v28.Y, 0, false, game, 0)
                            wait(0.1)
                        end
                    end
                end

                game:GetService('ReplicatedStorage').OrdersMinigameEvents.claimOrdersUiButton:FireServer()
                wait(2)
            end)
        end
    end)
end

_UltaverseStoreTycoon:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()

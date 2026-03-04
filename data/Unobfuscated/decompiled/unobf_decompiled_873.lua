
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'ZUO STUDIO',
    Text = 'QQ\u{7fa4}\u{ff1a}612540146\n  \u{4f5c}\u{8005}\u{ff1a}zuohongjian',
    Duration = 10,
})
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'ZUO STUDIO',
    Text = '\u{811a}\u{672c}\u{514d}\u{8d39}\u{968f}\u{610f}\u{5012}\u{5356}\u{54c8}\u{54c8}',
    Duration = 3,
})

local function u20()
    game.Players.LocalPlayer.PlayerFolder.Inventory.NormalKeyCard:Destroy()

    local _NumberValue = Instance.new('NumberValue')

    _NumberValue.Name = 'NormalKeyCard'
    _NumberValue.Parent = game.Players.LocalPlayer.PlayerFolder.Inventory

    local _Players = game:GetService('Players')
    local _Workspace = game:GetService('Workspace')
    local u4 = {}

    bang = _Workspace.DescendantAdded:Connect(function(p5)
        if p5.Name ~= 'Root' or p5.Parent.Parent.Name ~= 'Entrances' then
            if p5.Name == 'RoomDoorBlock' then
                p5:Destroy()
            end
        elseif p5:IsDescendantOf(game.Workspace.Rooms) then
            local _Position = p5.Position

            _Players.LocalPlayer.Character:SetPrimaryPartCFrame(CFrame.new(_Position + Vector3.new(0, 2, 0), _Position))
            table.insert(u4, p5)
        end
    end)

    local _Character = game.Players.LocalPlayer.Character

    workspace.ChildAdded:Connect(function(p8)
        local v9, v10, v11 = ipairs(game.ReplicatedStorage.DeathFolder:GetDescendants())
        local v12 = {}

        while true do
            local v13

            v11, v13 = v9(v10, v11)

            if v11 == nil then
                break
            end

            table.insert(v12, v13.Name)
        end

        if table.find(v12, p8.Name) then
            local _CurrentCamera = game.Workspace.CurrentCamera

            _CurrentCamera.CameraType = Enum.CameraType.Fixed

            local _CFrame = game.Players.LocalPlayer.Character.PrimaryPart.CFrame

            bang:Disconnect()

            local v16 = game:GetService('RunService').Heartbeat:Connect(function()
                _Character:SetPrimaryPartCFrame(CFrame.new(0, 10000, 0))
            end)

            p8.Destroying:Wait()
            v16:Disconnect()

            for _ = 1, 10 do
                _Character:SetPrimaryPartCFrame(_CFrame)
                wait(0.1)
            end

            bang = _Workspace.DescendantAdded:Connect(function(p17)
                if p17.Name ~= 'Root' or p17.Parent.Parent.Name ~= 'Entrances' then
                    if p17.Name == 'RoomDoorBlock' then
                        p17:Destroy()
                    end
                elseif p17:IsDescendantOf(game.Workspace.Rooms) then
                    local _Position2 = p17.Position

                    _Players.LocalPlayer.Character:SetPrimaryPartCFrame(CFrame.new(_Position2 + Vector3.new(0, 2, 0), _Position2))
                    table.insert(u4, p17)
                end
            end)
            _CurrentCamera.CameraType = Enum.CameraType.Follow
        end
    end)
    workspace.DescendantAdded:Connect(function(p19)
        if p19.Name == 'Eyefestation' then
            task.wait(0.1)
            p19:Destroy()
        end
        if p19.Name == 'SearchlightsEncounter' then
            task.wait(0.1)
            p19:Destroy()
        end
        if p19:IsA('ProximityPrompt') then
            task.wait(0.1)

            p19.HoldDuration = 0
        end
        if p19.Name == 'Steams' then
            task.wait(0.1)
            p19:Destroy()
        end
        if p19.Name == 'MonsterLocker' then
            task.wait(0.1)
            p19:Destroy()
        end
        if p19.Name == 'TricksterRoom' then
            task.wait(0.1)
            p19:Destroy()
        end
    end)
end

local _Character2 = game.Players.LocalPlayer.Character
local u22 = nil

local function v24(p23)
    if p23.Name == 'NormalKeyCard' then
        u20()
        u22:Disconnect()
    end
end

u22 = _Character2.ChildAdded:Connect(v24)

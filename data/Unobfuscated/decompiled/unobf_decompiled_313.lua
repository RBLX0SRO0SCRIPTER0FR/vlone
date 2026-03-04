
local v1 = game:GetObjects('rbxassetid://13160145365&version=1')[1]

v1.Parent = game:GetService('CoreGui')

local _Frame = v1:WaitForChild('Frame')
local _Troll = v1:WaitForChild('Troll')
local _HouseFrame = _Frame:WaitForChild('HouseFrame')
local _MallFrame = _Frame:WaitForChild('MallFrame')
local _MineFrame = _Frame:WaitForChild('MineFrame')
local _House = _Frame:WaitForChild('House')
local _Mall = _Frame:WaitForChild('Mall')
local _Mineshaft = _Frame:WaitForChild('Mineshaft')

print("found gui's")

_Troll.Active = true
_Troll.Visible = true
_Troll.Draggable = true
_Troll.Selectable = true
_Frame.Active = true
_Frame.Visible = true
_Frame.Draggable = true
_Frame.Selectable = true

local _LocalPlayer = game:GetService('Players').LocalPlayer
local _RunService = game:GetService('RunService')
local _ = _RunService.stepped
local _ = _RunService.RenderStepped
local u12 = {}
local u13 = nil
local _Highlight = Instance.new('Highlight')

_Highlight.Name = 'light'

print('loaded locals')
print('loading buttons')

local v15 = _HouseFrame
local v16 = _HouseFrame.WaitForChild(v15, 'BreakEnt', math.huge)
local v17 = _HouseFrame
local v18 = _HouseFrame.WaitForChild(v17, 'BreakAnx')
local v19 = _HouseFrame
local v20 = _HouseFrame.WaitForChild(v19, 'BreakAware')
local v21 = _HouseFrame
local v22 = _HouseFrame.WaitForChild(v21, 'BreakAll')
local v23 = _HouseFrame
local v24 = _HouseFrame.WaitForChild(v23, 'KillAll')
local v25 = _HouseFrame
local v26 = _HouseFrame.WaitForChild(v25, 'Troll')
local v27 = _HouseFrame
local v28 = _HouseFrame.WaitForChild(v27, 'MakeN')
local v29 = _MallFrame
local v30 = _MallFrame.WaitForChild(v29, 'BreakEnt')
local v31 = _MallFrame
local v32 = _MallFrame.WaitForChild(v31, 'BreakAnx')
local v33 = _MallFrame
local v34 = _MallFrame.WaitForChild(v33, 'BreakAware')
local v35 = _MallFrame
local v36 = _MallFrame.WaitForChild(v35, 'BreakAll')
local v37 = _MallFrame
local v38 = _MallFrame.WaitForChild(v37, 'KillAll')
local v39 = _MallFrame
local v40 = _MallFrame.WaitForChild(v39, 'MakeN')
local v41 = _MallFrame
local v42 = _MallFrame.WaitForChild(v41, 'BreakAlarm')
local v43 = _MallFrame
local v44 = _MallFrame.WaitForChild(v43, 'BreakTime')
local v45 = _MallFrame
local v46 = _MallFrame.WaitForChild(v45, 'WinGame')
local v47 = _MineFrame
local v48 = _MineFrame.WaitForChild(v47, 'FixGen')
local v49 = _MineFrame
local v50 = _MineFrame.WaitForChild(v49, 'BreakLock')
local v51 = _MineFrame
local v52 = _MineFrame.WaitForChild(v51, 'EntESP')
local v53 = _MineFrame
local v54 = _MineFrame.WaitForChild(v53, 'WinGame')
local v55 = _MineFrame
local v56 = _MineFrame.WaitForChild(v55, 'MakeN')
local v57 = _MineFrame
local v58 = _MineFrame.WaitForChild(v57, 'EntFF')
local v59 = _MineFrame
local v60 = _MineFrame.WaitForChild(v59, 'BreakEnt')
local _Select = _Troll:WaitForChild('Select')
local _Kill = _Troll:WaitForChild('Kill')
local _Shrink = _Troll:WaitForChild('Shrink')
local _LOL = _Troll:WaitForChild('LOL')
local _Update = _Troll:WaitForChild('Update')

print('loaded buttons')

local u66 = {}

game.Lighting:ClearAllChildren()

local function u67()
    _MallFrame.Visible = false
    _MallFrame.Active = false
    _MineFrame.Visible = false
    _MineFrame.Active = false
    _HouseFrame.Active = true
    _HouseFrame.Visible = true
    _Mall.BackgroundTransparency = 0.5
    _Mineshaft.BackgroundTransparency = 0.5
    _House.BackgroundTransparency = 0
end
local function u68()
    _HouseFrame.Visible = false
    _HouseFrame.Active = false
    _MineFrame.Visible = false
    _MineFrame.Active = false
    _MallFrame.Active = true
    _MallFrame.Visible = true
    _Mall.BackgroundTransparency = 0
    _Mineshaft.BackgroundTransparency = 0.5
    _House.BackgroundTransparency = 0.5
end
local function u69()
    _MallFrame.Visible = false
    _MallFrame.Active = false
    _HouseFrame.Visible = false
    _HouseFrame.Active = false
    _MineFrame.Active = true
    _MineFrame.Visible = true
    _Mall.BackgroundTransparency = 0.5
    _Mineshaft.BackgroundTransparency = 0
    _House.BackgroundTransparency = 0.5
end
local function u76(p70)
    if p70 then
        local v71, v72, v73 = ipairs(game:GetService('Players'):GetPlayers())
        local v74 = {}

        while true do
            local v75

            v73, v75 = v71(v72, v73)

            if v73 == nil then
                break
            end
            if string.lower(v75.Name):match(string.lower(p70)) or string.lower(v75.DisplayName):match(string.lower(p70)) then
                table.insert(v74, v75)
            end
        end

        if #v74 > 0 then
            return v74[1]
        end
        if #v74 < 1 then
            return nil
        end
    end
end
local function u77()
    pcall(function()
        game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Values.intruderPos, 0 / 0)
        warn('Broke the Entity')
    end)
end

pcall(function()
    game:GetService('Workspace').Values.isInRoom.Changed:Connect(function()
        game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Values.isInRoom, false)
    end)
end)

local function u78()
    pcall(function()
        game:GetService('Workspace').Events.AnxietyAmount.Changed:Connect(function()
            game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Events.AnxietyAmount, 0)
        end)
        game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Events.Anxiety, -696969696969)
        game:GetService('Workspace').Events.Anxiety.Changed:Connect(function()
            game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Events.Anxiety, 0)
            game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Events.Anxiety, -696969696969)
        end)
        warn('Broke Anx')
    end)
end
local function u79()
    pcall(function()
        game:GetService('Workspace').Events.IntruderAwareness.Changed:Connect(function()
            game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Events.IntruderAwareness, 0)
        end)
        warn('Broke Awareness')
    end)
end
local function u80()
    pcall(function()
        game:GetService('Workspace').Values.alarmOn.Changed:Connect(function()
            game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Values.alarmOn, false)
        end)

        game:GetService('Workspace').Sounds.IntruderAlert1.Playing = false

        game:GetService('Workspace').Sounds.IntruderAlert1.Changed:Connect(function()
            game:GetService('Workspace').Sounds.IntruderAlert1.Playing = false
        end)
        warn('alarm gone')
    end)
end
local function u81()
    pcall(function()
        game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Values.TimeValue, 0 / 0)
        warn('funny time')
    end)
end
local function u82()
    pcall(function()
        game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Values.winGame, true)
        warn('you win')
    end)
end
local function u83()
    pcall(function()
        game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Events.IntruderAwareness, 100)
        warn('we all die')
    end)
end
local function u84()
    pcall(function()
        game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Values.isEasyMode, false)
        game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Values.isNightmareMode, true)
        warn('now nightmare mode')
    end)
end
local function u90()
    u66.NotWin = false

    task.wait()
    pcall(function()
        game:GetService('ReplicatedStorage').changeValue:FireServer(game:GetService('Workspace').Values.complete, 100)

        local v85, v86, v87 = pairs(_LocalPlayer.Character:GetDescendants())

        while true do
            local v88

            v87, v88 = v85(v86, v87)

            if v87 == nil then
                break
            end
            if v88:IsA('BasePart') or v88:IsA('Part') then
                v88.CanTouch = true
                v88.CanQuery = true
            end
        end

        local v89 = game:GetService('Workspace').Lift:GetPivot()

        _LocalPlayer.Character:PivotTo(v89)
    end)
end
local function u95()
    pcall(function()
        local v91, v92, v93 = pairs(game:GetService('Workspace').Lockers:GetChildren())

        while true do
            local v94

            v93, v94 = v91(v92, v93)

            if v93 == nil then
                break
            end
            if v94:IsA('Model') then
                game:GetService('ReplicatedStorage').changeValue:FireServer(v94.inUse, true)
            end
        end
    end)
end
local function u100()
    pcall(function()
        local v96, v97, v98 = pairs(game:GetService('Workspace').Generators:GetChildren())

        while true do
            local v99

            v98, v99 = v96(v97, v98)

            if v98 == nil then
                break
            end
            if v99:IsA('MeshPart') then
                game:GetService('ReplicatedStorage').changeValue:FireServer(v99.health, 100)
            end
        end
    end)
end
local function u105()
    for _ = 1, 50 do
        local v101, v102, v103 = pairs(Workspace.Sounds:GetChildren())

        while true do
            local v104

            v103, v104 = v101(v102, v103)

            if v103 == nil then
                break
            end

            game:GetService('ReplicatedStorage').StartSound:FireServer(v104, true)
        end

        task.wait()
    end
end
local function u108()
    pcall(function()
        local _Intruder = game:GetService('Workspace').Intruder
        local v107 = _Highlight:Clone()

        v107.Adornee = _Intruder
        v107.Parent = _Intruder
        v107.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        v107.Name = 'light'
    end)
end
local function u117()
    pcall(function()
        local _Intruder2 = game:GetService('Workspace').Intruder
        local v110, v111, v112 = pairs(_Intruder2:GetDescendants())

        while true do
            local v113

            v112, v113 = v110(v111, v112)

            if v112 == nil then
                break
            end
            if v113:IsA('BasePart') or v113:IsA('Part') then
                v113.CanTouch = false
                v113.CanQuery = false
            end
        end

        game:GetService('ReplicatedStorage').changeValue:FireServer(_LocalPlayer.Character.isDead, false)
        _LocalPlayer.Character.isDead.Changed:Connect(function()
            game:GetService('ReplicatedStorage').changeValue:FireServer(_LocalPlayer.Character.isDead, false)
        end)
        game:GetService('ReplicatedStorage').changeValue:FireServer(_LocalPlayer.PlayerGui.Death.canExecute, false)

        u66.NotWin = true

        local _Character = game.Players.LocalPlayer.Character
        local _Humanoid = _Character.Humanoid
        local _CFrame = _Character.PrimaryPart.CFrame

        while u66.NotWin do
            if (_Character.PrimaryPart.Position - _CFrame.Position).Magnitude <= 1 then
                _CFrame = _Character.PrimaryPart.CFrame
            else
                print(':No')
                _Character:SetPrimaryPartCFrame(_CFrame)
                _Humanoid:ChangeState(2)
            end

            task.wait()

            if u66.NotWin ~= false then
                break
            end
        end
    end)
end
local function u123(p118)
    if p118 ~= nil then
        pcall(function()
            local v119, v120, v121 = pairs(p118.Character.Humanoid:GetChildren())

            while true do
                local v122

                v121, v122 = v119(v120, v121)

                if v121 == nil then
                    break
                end
                if v122:IsA('NumberValue') then
                    game:GetService('ReplicatedStorage').changeValue:FireServer(v122, 9000000000)
                end
            end
        end)
    end
end
local function u132()
    pcall(function()
        local v124, v125, v126 = pairs(game:GetService('Workspace').Intruder.Humanoid:GetChildren())

        while true do
            local v127

            v126, v127 = v124(v125, v126)

            if v126 == nil then
                break
            end
            if v127:IsA('NumberValue') then
                game:GetService('ReplicatedStorage').changeValue:FireServer(v127, 10)
            end
        end

        task.wait(0.5)

        local v128, v129, v130 = pairs(game:GetService('Workspace').Intruder.Humanoid:GetChildren())

        while true do
            local v131

            v130, v131 = v128(v129, v130)

            if v130 == nil then
                break
            end
            if v131:IsA('NumberValue') then
                game:GetService('ReplicatedStorage').changeValue:FireServer(v131, 0)
            end
        end
    end)
end
local function u138(p133)
    if p133 ~= nil then
        pcall(function()
            local v134, v135, v136 = pairs(p133.Character.Humanoid:GetChildren())

            while true do
                local v137

                v136, v137 = v134(v135, v136)

                if v136 == nil then
                    break
                end
                if v137:IsA('NumberValue') then
                    game:GetService('ReplicatedStorage').changeValue:FireServer(v137, 0 / 0)
                end
            end
        end)
    end
end
local function u144(p139)
    if p139 ~= nil then
        pcall(function()
            local v140, v141, v142 = pairs(p139.Character.Humanoid:GetChildren())

            while true do
                local v143

                v142, v143 = v140(v141, v142)

                if v142 == nil then
                    break
                end
                if v143:IsA('NumberValue') then
                    game:GetService('ReplicatedStorage').changeValue:FireServer(v143, 0)
                end
            end
        end)
    end
end
local function u145()
    if u13 == nil then
        _Update.BackgroundColor3 = Color3.new(255, 0, 0)
        _Update.Text = 'No Player Selected'
    else
        _Update.BackgroundColor3 = Color3.new(0, 255, 0)
        _Update.Text = u13.DisplayName .. ' Has Been Selected '
    end
end

print('loaded functions')
_House.MouseButton1Click:Connect(function()
    u12.Mall = false
    u12.Mine = false
    u12.House = true

    u67()
    print('housegui')
end)
_Mall.MouseButton1Click:Connect(function()
    u12.Mine = false
    u12.House = false
    u12.Mall = true

    u68()
    print('mall')
end)
_Mineshaft.MouseButton1Click:Connect(function()
    u12.Mall = false
    u12.House = false
    u12.Mine = true

    u69()
    print('mine')
end)
v16.MouseButton1Click:Connect(function()
    if u12.House then
        u77()
    end
end)
v18.MouseButton1Click:Connect(function()
    if u12.House then
        u78()
    end
end)
v20.MouseButton1Click:Connect(function()
    if u12.House then
        u79()
    end
end)
v22.MouseButton1Click:Connect(function()
    if u12.House then
        u77()
        u78()
        u79()
    end
end)
v24.MouseButton1Click:Connect(function()
    if u12.House then
        u83()
    end
end)
v26.MouseButton1Click:Connect(function()
    if u12.House then
        u105()
    end
end)
v28.MouseButton1Click:Connect(function()
    if u12.House then
        u84()
    end
end)
v30.MouseButton1Click:Connect(function()
    if u12.Mall then
        u77()
    end
end)
v32.MouseButton1Click:Connect(function()
    if u12.Mall then
        u78()
    end
end)
v34.MouseButton1Click:Connect(function()
    if u12.Mall then
        u79()
    end
end)
v36.MouseButton1Click:Connect(function()
    if u12.Mall then
        u77()
        u78()
        u79()
        u80()
        u81()
    end
end)
v38.MouseButton1Click:Connect(function()
    if u12.Mall then
        u83()
    end
end)
v44.MouseButton1Click:Connect(function()
    if u12.Mall then
        u81()
    end
end)
v42.MouseButton1Click:Connect(function()
    if u12.Mall then
        u80()
    end
end)
v40.MouseButton1Click:Connect(function()
    if u12.Mall then
        u84()
    end
end)
v46.MouseButton1Click:Connect(function()
    if u12.Mall then
        u82()
    end
end)
v48.MouseButton1Click:Connect(function()
    if u12.Mine then
        u100()
    end
end)
v50.MouseButton1Click:Connect(function()
    if u12.Mine then
        u95()
    end
end)
v60.MouseButton1Click:Connect(function()
    if u12.Mine then
        u132()
    end
end)
v52.MouseButton1Click:Connect(function()
    if u12.Mine then
        u108()
    end
end)
v54.MouseButton1Click:Connect(function()
    if u12.Mine then
        u90()
    end
end)
v56.MouseButton1Click:Connect(function()
    if u12.Mine then
        u84()
    end
end)
v58.MouseButton1Click:Connect(function()
    if u12.Mine then
        u117()
    end
end)
_Kill.MouseButton1Click:Connect(function()
    if u13 ~= nil then
        u123(u13)
    end
end)
_LOL.MouseButton1Click:Connect(function()
    if u13 ~= nil then
        u138(u13)
    end
end)
_Shrink.MouseButton1Click:Connect(function()
    if u13 ~= nil then
        u144(u13)
    end
end)
_Select.Changed:Connect(function()
    if _Select.Text == nil or (_Select.Text == '' or _Select.Text == ' ') then
        u13 = nil

        u145()
    else
        u13 = u76(_Select.Text)

        u145()
    end
end)
print('loaded connections')
print('loaded!')

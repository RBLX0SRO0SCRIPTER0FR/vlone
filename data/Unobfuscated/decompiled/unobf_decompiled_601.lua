
local _RunService = game:GetService('RunService')
local _LavaStable = game.Workspace.Arenas.Arena3.Map.LavaStable
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local u5 = nil
local v6 = "jengu's scripts"
local v7 = v6 .. '/timebomb_duels'
local u8 = v7 .. '/settings.json'
local v9 = {
    Combat = {
        Reach = {
            Enabled = false,
            Range = 10,
        },
    },
    Character = {
        SpeedBoost = {
            Enabled = false,
            Value = 18,
        },
    },
    Misc = {
        AutoReady = false,
        DisableLava = false,
    },
}
local u10 = {}

local function u11()
    if writefile then
        writefile(u8, game:GetService('HttpService'):JSONEncode(u10))
    else
        error('writefile function is not available')
    end
end
local function u23(p12, p13)
    local v14, v15, v16 = pairs(p13)

    while true do
        local v17, v18 = v14(v15, v16)

        if v17 == nil then
            break
        end
        if typeof(v18) ~= 'table' then
            p12[v17] = v18
            v16 = v17
        else
            if typeof(p12[v17]) ~= 'table' then
                p12[v17] = {}
            end

            local v19, v20, v21 = pairs(v18)

            v16 = v17

            while true do
                local v22

                v21, v22 = v19(v20, v21)

                if v21 == nil then
                    break
                end

                p12[v17][v21] = v22
            end
        end
    end
end
local function v24()
    if isfile(u8) and readfile then
        u23(u10, (game:GetService('HttpService'):JSONDecode(readfile(u8))))
    else
        error('readfile or isfile function is not available or file does not exist')
    end
end

local u25

if makefolder and (writefile and (isfolder and (isfile and readfile))) then
    if not isfolder(v6) then
        makefolder(v6)
    end
    if not isfolder(v7) then
        makefolder(v7)
    end
    if isfile(u8) then
        u10 = v9

        v24()

        u25 = u10
    else
        u10 = v9

        u11()

        u25 = u10
    end
else
    error('File operations are not supported in this environment.')

    u25 = u10
end

local v26 = tonumber(os.date('%H', os.time()))
local v27 = 0 <= v26 and v26 < 12 and 'Good morning' or (12 <= v26 and v26 < 18 and 'Good afternoon' or 'Good evening')
local v28 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Pstrw/Reuploaded-Librarys/main/Venyx/source.lua'))().new(v27 .. ', ' .. _LocalPlayer.Name, 5013109572)

getgenv().RanScript = true

local v29, v30, v31 = ipairs(game:GetService('CoreGui'):GetChildren())

local function u38(p32)
    local _ViewportSize = game:GetService('Workspace').CurrentCamera.ViewportSize
    local v34 = 0.26614583333333336 * _ViewportSize.X
    local v35 = 0.3962962962962963 * _ViewportSize.Y
    local v36 = math.clamp(v34, 400, 700)
    local v37 = math.clamp(v35, 350, 600)

    p32.Size = UDim2.new(0, v36, 0, v37)
end
local function u41(p39)
    local v40 = _Players:FindFirstChild(p39)

    return v40 and v40.Character and v40.Character:FindFirstChild('TeamIndicator') and true or false
end

while true do
    local v42

    v31, v42 = v29(v30, v31)

    if v31 == nil then
        break
    end
    if v42.Name:sub(1, 4) == 'Good' and v42:FindFirstChild('Main') then
        local _Main = v42:WaitForChild('Main')

        if _Main:IsA('GuiObject') then
            _Main.Position = UDim2.new(0.5, -_Main.Size.X.Offset / 2, 0.5, -_Main.Size.Y.Offset / 2)

            u38(_Main)
            game.Workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'):Connect(function()
                u38(_Main)
            end)
        end
    end
end

local v44 = {
    Combat = v28:addPage('Combat', 7485051715),
    Character = v28:addPage('Character', 13285102351),
    Misc = v28:addPage('Misc', 6594776225),
}
local v45 = {
    Reach = v44.Combat:addSection('Reach'),
    SpeedBoost = v44.Character:addSection('Speed Boost'),
    MapModifications = v44.Misc:addSection('Map Modifications'),
    QuickJoin = v44.Misc:addSection('Quick Joins'),
}

v45.Reach:addToggle('Reach', u25.Combat.Reach.Enabled, function(p46)
    u25.Combat.Reach.Enabled = p46

    u11()
end)
v45.Reach:addSlider('Detection Radius', u25.Combat.Reach.Range, 5, 10, function(p47)
    u25.Combat.Reach.Range = p47

    u11()
end)
v45.SpeedBoost:addToggle('Speed Boost', u25.Character.SpeedBoost.Enabled, function(p48)
    u25.Character.SpeedBoost.Enabled = p48

    u11()
end)
v45.SpeedBoost:addSlider('Value', u25.Character.SpeedBoost.Value, 18, 25, function(p49)
    u25.Character.SpeedBoost.Value = p49

    u11()
end)
v45.MapModifications:addToggle('Disable lava', u25.Misc.DisableLava, function(p50)
    u25.Misc.DisableLava = p50

    u11()

    if p50 then
        _LavaStable.CanCollide = true
        _LavaStable.CanTouch = false
    else
        _LavaStable.CanCollide = false
        _LavaStable.CanTouch = true
    end
end)
v45.QuickJoin:addToggle('Auto Ready', u25.Misc.AutoReady, function(p51)
    u25.Misc.AutoReady = p51

    u11()
end)
v45.QuickJoin:addButton('Join FFA', function()
    game:GetService('ReplicatedStorage').Remotes.Arena.JoinFFA:FireServer(game.Workspace.Arenas.FFA)
end)
v28:SelectPage(v28.pages[1], true)
_RunService.Heartbeat:Connect(function()
    u5 = _LocalPlayer.Character

    local v52 = u5

    if v52 then
        v52 = u5:FindFirstChild('Bomb')
    end

    local v53 = u5

    if v53 then
        v53 = u5:FindFirstChild('Humanoid')
    end
    if u5 and (v53 and v53.Health > 0) then
        local v54 = _Players
        local v55, v56, v57 = ipairs(v54:GetPlayers())

        while true do
            local v58

            v57, v58 = v55(v56, v57)

            if v57 == nil then
                break
            end
            if v58 ~= _LocalPlayer and (not u41(v58) and v52) then
                local _Character = v58.Character

                if _Character then
                    _Character = v58.Character:FindFirstChild('HumanoidRootPart')
                end

                local _HumanoidRootPart = u5:FindFirstChild('HumanoidRootPart')

                if _Character and (_HumanoidRootPart and ((_HumanoidRootPart.Position - _Character.Position).Magnitude <= u25.Combat.Reach.Range and u25.Combat.Reach.Enabled)) then
                    v52:BreakJoints()

                    v52.BombHandle.CFrame = _Character.CFrame
                end
            end
        end

        if u25.Character.SpeedBoost.Enabled then
            _LocalPlayer.Data:SetAttribute('ExpectedWalkSpeed', u25.Character.SpeedBoost.Value)
        elseif not v52 then
            _LocalPlayer.Data:SetAttribute('ExpectedWalkSpeed', 16)
        end
    end
end)

local v61, v62, v63 = ipairs(game.Workspace:GetDescendants())

while true do
    local v64, v65 = v61(v62, v63)

    if v64 == nil then
        break
    end

    v63 = v64

    if v65.Name == 'Hull' and v65:IsA('BasePart') then
        v65.Touched:Connect(function(p66)
            if p66.Parent == u5 and u25.Misc.AutoReady then
                task.wait(0.2)
                game:GetService('ReplicatedStorage').Remotes.Arena.Ready:FireServer(true)
            end
        end)
    end
end

if u25.Misc.DisableLava then
    _LavaStable.CanCollide = true
    _LavaStable.CanTouch = false
else
    _LavaStable.CanCollide = false
    _LavaStable.CanTouch = true
end

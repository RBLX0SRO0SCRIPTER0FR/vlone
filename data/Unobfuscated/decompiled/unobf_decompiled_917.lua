
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _SquidGameX = v1:CreateWindow('Squid Game X')

_SquidGameX:AddToggle({
    text = 'RedLight GreenLight',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.RLGL = p3

        print('RLGL: ', p3)

        if p3 then
            RLGL()
        end
    end,
})

function RLGL()
    spawn(function()
        _G.RLGL = true

        while _G.RLGL do
            wait()
            pcall(function()
                local _LocalPlayer = game:GetService('Players').LocalPlayer
                local _Character = _LocalPlayer.Character

                if _Character then
                    _Character = _LocalPlayer.Character:FindFirstChild('Humanoid')
                end

                local _RedLightGreenLightGui = _LocalPlayer.PlayerGui:FindFirstChild('RedLightGreenLightGui')

                if _Character and _RedLightGreenLightGui then
                    local _TextLabel = _RedLightGreenLightGui.Light.TextLabel

                    if _TextLabel.Text ~= 'Green Light' then
                        if _TextLabel.Text == 'Red Light' then
                            _Character:MoveTo(_LocalPlayer.Character.HumanoidRootPart.Position)
                        end
                    else
                        _Character:MoveTo(workspace.Map.RedLightGreenLight.Map.EndingWall.Position)
                    end
                end

                wait()
            end)
        end
    end)
end

_SquidGameX:AddButton({
    text = 'Remove Rope',
    flag = 'button',
    callback = function()
        workspace.Map.JumpRope.Rope:Destroy()
    end,
})
_SquidGameX:AddToggle({
    text = 'Tug of War',
    flag = 'toggle',
    state = false,
    callback = function(p8)
        _G.Tug = p8

        print('Tug: ', p8)

        if p8 then
            Tug()
        end
    end,
})

function Tug()
    spawn(function()
        _G.Tug = true

        while _G.Tug do
            wait()
            pcall(function()
                workspace:WaitForChild('Map'):WaitForChild('TugOfWar'):WaitForChild('Remotes'):WaitForChild(game.Players.LocalPlayer.Name):FireServer()
                wait()
            end)
        end
    end)
end

_SquidGameX:AddToggle({
    text = 'Squid Game (Anti Hit)',
    flag = 'toggle',
    state = false,
    callback = function(p9)
        _G.Squid = p9

        print('Squid: ', p9)

        if p9 then
            local _Players = game:GetService('Players')
            local _LocalPlayer2 = _Players.LocalPlayer
            local _HumanoidRootPart = (_LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

            local function u22()
                local _huge = math.huge
                local v14 = _Players
                local v15, v16, v17 = pairs(v14:GetPlayers())
                local v18 = nil

                while true do
                    local v19

                    v17, v19 = v15(v16, v17)

                    if v17 == nil then
                        break
                    end
                    if v19 ~= _LocalPlayer2 and v19.Character and v19.Character:FindFirstChild('HumanoidRootPart') then
                        local _HumanoidRootPart2 = v19.Character.HumanoidRootPart
                        local _Magnitude = (_HumanoidRootPart.Position - _HumanoidRootPart2.Position).Magnitude

                        if _Magnitude < _huge then
                            v18 = v19
                            _huge = _Magnitude
                        end
                    end
                end

                return v18
            end
            local function u25()
                local v23 = u22()

                if v23 and v23.Character and v23.Character:FindFirstChild('HumanoidRootPart') then
                    local _Unit = (v23.Character.HumanoidRootPart.Position - _HumanoidRootPart.Position).Unit

                    _HumanoidRootPart.CFrame = CFrame.lookAt(_HumanoidRootPart.Position, _HumanoidRootPart.Position + _Unit)
                end
            end

            game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
            _G.Squid = true

            while _G.Squid do
                wait()
                pcall(function()
                    while true do
                        task.wait()

                        local _Character2 = game.Players.LocalPlayer.Character
                        local _TranslateBy = _Character2.TranslateBy
                        local _Character3 = game.Players.LocalPlayer.Character

                        if _Character3 then
                            _Character3 = game.Players.LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid').MoveDirection * tonumber(2) * 0.2 * 1
                        end

                        _TranslateBy(_Character2, _Character3)
                        u25()

                        if _G.Squid == false then
                            wait(1)

                            return
                        end
                    end
                end)
            end
        else
            _G.Squid = false

            wait(0.2)

            game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
        end
    end,
})
_SquidGameX:AddToggle({
    text = 'Walk Speed',
    flag = 'toggle',
    state = false,
    callback = function(p29)
        _G.Speed = p29

        print('Speed: ', p29)

        if p29 then
            Speed()
        end
    end,
})

function Speed()
    spawn(function()
        _G.Speed = true

        while _G.Speed do
            wait()
            pcall(function()
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 50

                wait()
            end)
        end
    end)
end

local u30 = nil
local u31 = nil

function noclip()
    u31 = false

    local function v36()
        if u31 == false and game.Players.LocalPlayer.Character ~= nil then
            local v32, v33, v34 = pairs(game.Players.LocalPlayer.Character:GetDescendants())

            while true do
                local v35

                v34, v35 = v32(v33, v34)

                if v34 == nil then
                    break
                end
                if v35:IsA('BasePart') and (v35.CanCollide and v35.Name ~= floatName) then
                    v35.CanCollide = false
                end
            end
        end

        wait()
    end

    u30 = game:GetService('RunService').Stepped:Connect(v36)
end
function clip()
    if u30 then
        u30:Disconnect()
    end

    u31 = true
end

_SquidGameX:AddToggle({
    text = 'Noclip',
    flag = 'toggle',
    state = false,
    callback = function(p37)
        if p37 then
            noclip()
        else
            clip()
        end
    end,
})
_SquidGameX:AddButton({
    text = 'Glass Marker',
    flag = 'button',
    callback = function()
        local v38, v39, v40 = pairs(workspace.Map.Glass.Glasses:GetDescendants())

        while true do
            local v41

            v40, v41 = v38(v39, v40)

            if v40 == nil then
                break
            end
            if v41.Name == 'TouchInterest' and v41.Parent.CanCollide == false then
                v41.Parent.Color = Color3.fromRGB(255, 0, 0)
            end
        end
    end,
})
_SquidGameX:AddButton({
    text = 'Player ESP',
    flag = 'button',
    callback = function()
        _G.FriendColor = Color3.fromRGB(0, 255, 0)
        _G.EnemyColor = Color3.fromRGB(255, 0, 0)

        local _Folder = Instance.new('Folder', game.CoreGui)

        _Folder.Name = 'ESP'

        local function u46(p43)
            repeat
                wait()
            until p43.Character ~= nil

            p43.Character:WaitForChild('Humanoid')

            local v44 = _Folder:FindFirstChild(p43.Name)

            if not v44 then
                v44 = Instance.new('Folder', _Folder)
                v44.Name = p43.Name
            end

            v44:ClearAllChildren()

            local _BoxHandleAdornment = Instance.new('BoxHandleAdornment')

            _BoxHandleAdornment.Size = Vector3.new(0.5, 3, 0.5)
            _BoxHandleAdornment.Color3 = p43.TeamColor.Color == Color3.fromRGB(0, 255, 0) and _G.FriendColor or _G.EnemyColor
            _BoxHandleAdornment.Transparency = 0.3
            _BoxHandleAdornment.AlwaysOnTop = true
            _BoxHandleAdornment.ZIndex = 0
            _BoxHandleAdornment.Adornee = p43.Character:WaitForChild('HumanoidRootPart')
            _BoxHandleAdornment.Parent = v44
        end
        local function u49(p47)
            local v48 = _Folder:FindFirstChild(p47.Name)

            if v48 then
                v48:ClearAllChildren()
            end
        end
        local function u52(p50)
            Instance.new('Folder', _Folder).Name = p50.Name

            p50.CharacterAdded:Connect(function()
                pcall(u46, p50)
            end)
            p50.CharacterRemoving:Connect(function()
                pcall(u49, p50)
            end)
            p50.Changed:Connect(function(p51)
                if p51 == 'TeamColor' then
                    u49(p50)
                    wait()
                    u46(p50)
                end
            end)
            u46(p50)
        end
        local function u55(p53)
            u49(p53)

            local v54 = _Folder:FindFirstChild(p53.Name)

            if v54 then
                v54:Destroy()
            end
        end

        local v56, v57, v58 = pairs(game:GetService('Players'):GetPlayers())
        local v59 = u46

        while true do
            local u60

            v58, u60 = v56(v57, v58)

            if v58 == nil then
                break
            end

            spawn(function()
                pcall(u52, u60)
            end)
        end

        game:GetService('Players').PlayerAdded:Connect(function(p61)
            pcall(u52, p61)
        end)
        game:GetService('Players').PlayerRemoving:Connect(function(p62)
            pcall(u55, p62)
        end)

        local _Players2 = game:GetService('Players')
        local _LocalPlayer3 = _Players2.LocalPlayer

        while task.wait() do
            local v65, v66, v67 = pairs(_Players2:GetPlayers())

            while true do
                local v68, v69 = v65(v66, v67)

                if v68 == nil then
                    break
                end

                v67 = v68

                if v69 ~= _LocalPlayer3 then
                    v59(v69)
                end
            end
        end
    end,
})
_SquidGameX:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()

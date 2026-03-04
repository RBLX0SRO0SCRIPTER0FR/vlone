
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local _httpsrawscriptsnetrawStealaBrainrotAntiKickBypass41960 = game:HttpGet('https://rawscripts.net/raw/Steal-a-Brainrot-Anti-Kick-Bypass-41960')

loadstring(_httpsrawscriptsnetrawStealaBrainrotAntiKickBypass41960)()

local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _StealaBrainrot = v2:CreateWindow('Steal a Brainrot')
local _TweenService = game:GetService('TweenService')
local _LocalPlayer = game:GetService('Players').LocalPlayer

_StealaBrainrot:AddButton({
    text = 'Instant Steals',
    flag = 'button',
    callback = function()
        local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')
        local _LoadingBarGui = _PlayerGui:FindFirstChild('LoadingBarGui')

        if not _LoadingBarGui then
            _LoadingBarGui = Instance.new('ScreenGui')
            _LoadingBarGui.Name = 'LoadingBarGui'
            _LoadingBarGui.ResetOnSpawn = false
            _LoadingBarGui.Parent = _PlayerGui

            local _Frame = Instance.new('Frame', _LoadingBarGui)

            _Frame.Name = 'MainFrame'
            _Frame.Size = UDim2.new(0, 300, 0, 30)
            _Frame.Position = UDim2.new(0.5, -150, 0.8, 0)
            _Frame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            _Frame.BorderSizePixel = 0
            _Frame.Visible = false
            Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

            local _Frame2 = Instance.new('Frame', _Frame)

            _Frame2.Name = 'Bar'
            _Frame2.Size = UDim2.new(0, 0, 1, 0)
            _Frame2.Position = UDim2.new(0, 0, 0, 0)
            _Frame2.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
            _Frame2.BorderSizePixel = 0
            Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 10)

            local _TextLabel = Instance.new('TextLabel', _Frame)

            _TextLabel.Name = 'Label'
            _TextLabel.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel.Position = UDim2.new(0, 0, 0, 0)
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.Text = 'Wait...'
            _TextLabel.TextColor3 = Color3.new(1, 1, 1)
            _TextLabel.TextScaled = true
            _TextLabel.Font = Enum.Font.GothamBold
        end

        local _MainFrame = _LoadingBarGui.MainFrame
        local _Bar = _MainFrame.Bar

        _MainFrame.Visible = true
        _Bar.Size = UDim2.new(0, 0, 1, 0)

        local v13 = _TweenService:Create(_Bar, TweenInfo.new(3, Enum.EasingStyle.Linear), {
            Size = UDim2.new(1, 0, 1, 0),
        })

        v13:Play()
        v13.Completed:Wait()

        _MainFrame.Visible = false

        local v14, v15, v16 = pairs(workspace.Plots:GetDescendants())

        while true do
            local v17

            v16, v17 = v14(v15, v16)

            if v16 == nil then
                break
            end
            if v17.Name == 'DeliveryHitbox' then
                firetouchinterest(_LocalPlayer.Character.HumanoidRootPart, v17, 0)
                wait()
                firetouchinterest(_LocalPlayer.Character.HumanoidRootPart, v17, 1)
            end
        end
    end,
})
_StealaBrainrot:AddToggle({
    text = 'HipHeight',
    flag = 'toggle',
    state = false,
    callback = function(p18)
        _G.Height = p18

        print('Height: ', p18)

        if p18 then
            _G.Height = true

            while _G.Height do
                wait()
                pcall(function()
                    repeat
                        task.wait()

                        game.Players.LocalPlayer.Character.Humanoid.HipHeight = 19
                    until _G.Height == false

                    wait(1)
                end)
            end
        else
            _G.Height = false

            wait()

            game.Players.LocalPlayer.Character.Humanoid.HipHeight = 2
        end
    end,
})
game:GetService('RunService')

local u19 = {}

local function u26(p20, p21)
    local _BillboardGui = Instance.new('BillboardGui')

    _BillboardGui.Name = 'CustomESP'
    _BillboardGui.Size = UDim2.new(0, 120, 0, 50)

    local v23 = p20:IsA('BasePart') and p20 and p20 or p20:FindFirstChildWhichIsA('BasePart')

    if v23 then
        local _Part = Instance.new('Part')

        _Part.Anchored = true
        _Part.CanCollide = false
        _Part.Transparency = 1
        _Part.Size = Vector3.new(1, 1, 1)
        _Part.CFrame = v23.CFrame * CFrame.new(0, 20, 0)
        _Part.Parent = workspace
        _BillboardGui.Adornee = _Part
    else
        _BillboardGui.Adornee = nil
    end

    _BillboardGui.AlwaysOnTop = true
    _BillboardGui.Parent = p20

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.TextColor3 = Color3.new(1, 0, 0)
    _TextLabel2.TextStrokeTransparency = 0
    _TextLabel2.Font = Enum.Font.SourceSansBold
    _TextLabel2.TextScaled = true
    _TextLabel2.Text = p21
    _TextLabel2.Parent = _BillboardGui

    return _BillboardGui, _TextLabel2
end

_StealaBrainrot:AddToggle({
    text = 'Locked ESP',
    flag = 'toggle',
    state = false,
    callback = function(p27)
        _G.Locked = p27

        print('Locked: ', p27)

        if p27 then
            task.spawn(function()
                if not _G.Locked then
                    local v28, v29, v30 = pairs(u19)

                    while true do
                        local v31

                        v30, v31 = v28(v29, v30)

                        if v30 == nil then
                            break
                        end
                        if v31.billboard and v31.billboard.Parent then
                            v31.billboard:Destroy()
                        end
                        if v31.adorneePartClone and v31.adorneePartClone.Parent then
                            v31.adorneePartClone:Destroy()
                        end
                    end

                    u19 = {}

                    return
                end

                local v32, v33, v34 = pairs(workspace.Plots:GetChildren())

                while true do
                    local v35

                    v34, v35 = v32(v33, v34)

                    if v34 == nil then
                        break
                    end

                    local _Purchases = v35:FindFirstChild('Purchases')

                    if _Purchases then
                        _Purchases = _Purchases:FindFirstChild('PlotBlock')
                    end
                    if _Purchases then
                        _Purchases = _Purchases:FindFirstChild('Main')
                    end
                    if _Purchases then
                        _Purchases = _Purchases:FindFirstChild('BillboardGui')
                    end
                    if _Purchases then
                        local v37, v38, v39 = pairs(_Purchases:GetDescendants())

                        while true do
                            local v40

                            v39, v40 = v37(v38, v39)

                            if v39 == nil then
                                break
                            end
                            if v40.Name == 'Locked' and v40.Visible == true then
                                local _Parent = v40.Parent.Parent.Parent.Parent.Parent
                                local v42 = 'Locked: ' .. (v40.Parent:FindFirstChild('RemainingTime') and v40.Parent.RemainingTime.Text or 'No Time')

                                if u19[_Parent] then
                                    u19[_Parent].label.Text = v42

                                    if u19[_Parent].adorneePartClone and _Parent:IsA('BasePart') then
                                        u19[_Parent].adorneePartClone.CFrame = _Parent.CFrame * CFrame.new(0, 20, 0)
                                    end
                                else
                                    local v43, v44 = u26(_Parent, v42)

                                    u19[_Parent] = {
                                        billboard = v43,
                                        label = v44,
                                        adorneePartClone = v43.Adornee,
                                    }
                                end
                            end
                        end
                    end
                end

                local v45, v46, v47 = pairs(u19)
                local v48, v49, v50 = pairs(workspace.Plots:GetChildren())
                local v51 = v47
                local v52 = false

                while true do
                    local v53

                    v50, v53 = v48(v49, v50)

                    if v50 == nil then
                        break
                    end

                    local _Purchases2 = v53:FindFirstChild('Purchases')

                    if _Purchases2 then
                        _Purchases2 = _Purchases2:FindFirstChild('PlotBlock')
                    end
                    if _Purchases2 then
                        _Purchases2 = _Purchases2:FindFirstChild('Main')
                    end
                    if _Purchases2 then
                        _Purchases2 = _Purchases2:FindFirstChild('BillboardGui')
                    end
                    if _Purchases2 then
                        local v55, v56, v57 = pairs(_Purchases2:GetDescendants())

                        while true do
                            local v58

                            v57, v58 = v55(v56, v57)

                            if v57 == nil then
                                break
                            end
                            if v58.Name == 'Locked' and (v58.Visible == true and v58.Parent.Parent.Parent.Parent.Parent == v51) then
                                v52 = true

                                break
                            end
                        end
                    end
                    if v52 then
                    end
                end

                if not v52 then
                    if v59.billboard and v59.billboard.Parent then
                        v59.billboard:Destroy()
                    end
                    if v59.adorneePartClone and v59.adorneePartClone.Parent then
                        v59.adorneePartClone:Destroy()
                    end

                    u19[v51] = nil
                end

                local v59

                v47, v59 = v45(v46, v47)

                if v47 ~= nil then
                else
                end

                task.wait(1)
            end)
        else
            local v60, v61, v62 = pairs(u19)

            while true do
                local v63

                v62, v63 = v60(v61, v62)

                if v62 == nil then
                    break
                end
                if v63.billboard and v63.billboard.Parent then
                    v63.billboard:Destroy()
                end
                if v63.adorneePartClone and v63.adorneePartClone.Parent then
                    v63.adorneePartClone:Destroy()
                end
            end

            u19 = {}
        end
    end,
})

local _Players = game:GetService('Players')

game:GetService('RunService')

local _LocalPlayer2 = _Players.LocalPlayer
local u66 = false
local u67 = {}

local function u74(p68)
    if not u67[p68] then
        u67[p68] = {}

        local v69, v70, v71 = ipairs(p68:GetChildren())

        while true do
            local v72

            v71, v72 = v69(v70, v71)

            if v71 == nil then
                break
            end
            if v72:IsA('BasePart') and v72.Name ~= 'HumanoidRootPart' then
                local _BoxHandleAdornment = Instance.new('BoxHandleAdornment')

                _BoxHandleAdornment.Size = v72.Size
                _BoxHandleAdornment.Adornee = v72
                _BoxHandleAdornment.AlwaysOnTop = true
                _BoxHandleAdornment.ZIndex = 5
                _BoxHandleAdornment.Color3 = Color3.fromRGB(255, 0, 0)
                _BoxHandleAdornment.Transparency = 0.5
                _BoxHandleAdornment.Name = 'ESPPart'
                _BoxHandleAdornment.Parent = v72

                table.insert(u67[p68], _BoxHandleAdornment)
            end
        end
    end
end
local function u83()
    local v75, v76, v77 = pairs(u67)

    while true do
        local v78

        v77, v78 = v75(v76, v77)

        if v77 == nil then
            break
        end

        local v79, v80, v81 = ipairs(v78)

        while true do
            local v82

            v81, v82 = v79(v80, v81)

            if v81 == nil then
                break
            end
            if v82 and v82.Parent then
                v82:Destroy()
            end
        end
    end

    u67 = {}
end

task.spawn(function()
    while true do
        if u66 then
            u83()

            local v84 = _Players
            local v85, v86, v87 = pairs(v84:GetPlayers())

            while true do
                local v88

                v87, v88 = v85(v86, v87)

                if v87 == nil then
                    break
                end
                if v88 ~= _LocalPlayer2 and v88.Character and v88.Character:FindFirstChild('Humanoid') then
                    u74(v88.Character)
                end
            end
        end

        task.wait(2)
    end
end)
_StealaBrainrot:AddToggle({
    text = 'Player ESP',
    flag = 'esp_boxes',
    state = false,
    callback = function(p89)
        u66 = p89

        if not p89 then
            u83()
        end
    end,
})
_StealaBrainrot:AddToggle({
    text = 'Instant Press',
    flag = 'toggle',
    state = false,
    callback = function(p90)
        _G.Press = p90

        print('Press: ', p90)

        if p90 then
            Press()
        end
    end,
})

function Press()
    spawn(function()
        _G.Press = true

        while _G.Press do
            wait()
            pcall(function()
                game:GetService('ProximityPromptService').PromptButtonHoldBegan:Connect(function(p91)
                    fireproximityprompt(p91)
                end)
                wait(0.2)
            end)
        end
    end)
end

_StealaBrainrot:AddButton({
    text = 'Expand area',
    flag = 'button',
    callback = function()
        local v92, v93, v94 = pairs(workspace.Map:GetChildren())

        while true do
            local v95

            v94, v95 = v92(v93, v94)

            if v94 == nil then
                break
            end
            if v95.Name == 'Part' and v95.Size.Z == 4 then
                v95.Size = Vector3.new(v95.Size.X, v95.Size.Y, 20)
            end
        end

        local v96, v97, v98 = pairs(workspace.Map:GetChildren())

        while true do
            local v99

            v98, v99 = v96(v97, v98)

            if v98 == nil then
                break
            end
            if v99.Name == 'Part' and v99.Size.X == 4 then
                v99.Size = Vector3.new(20, v99.Size.Y, v99.Size.Z)
            end
        end

        local v100, v101, v102 = pairs(workspace.Plots:GetDescendants())

        while true do
            local v103

            v102, v103 = v100(v101, v102)

            if v102 == nil then
                break
            end
            if v103.Name == 'structure base home' and (v103.Size.X == 53 and v103.CFrame.Position.Y < 10) then
                v103.Size = Vector3.new(v103.Size.X, 70, v103.Size.Z)
            end
        end
    end,
})
_StealaBrainrot:AddButton({
    text = 'Reset',
    flag = 'button',
    callback = function()
        game.Players.LocalPlayer.Character.Humanoid.Health = 0
    end,
})
_StealaBrainrot:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v2:Init()

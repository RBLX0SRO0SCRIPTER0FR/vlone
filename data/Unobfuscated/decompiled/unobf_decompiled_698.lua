
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players.LocalPlayer

game:GetService('UserInputService')

local _VirtualInputManager = game:GetService('VirtualInputManager')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'DED Scripts GUI'
_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 400, 0, 250)
_Frame.Position = UDim2.new(0, 50, 0, 50)
_Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame.BorderSizePixel = 2
_Frame.BorderColor3 = Color3.fromRGB(255, 255, 255)
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 8)
_UICorner.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 30, 0, 25)
_TextButton.Position = UDim2.new(1, -35, 0, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 16
_TextButton.Text = '-'
_TextButton.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, -40, 0, 25)
_TextLabel.Position = UDim2.new(0, 5, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'DED SCRIPTS'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 18
_TextLabel.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0, 80, 1, -25)
_Frame2.Position = UDim2.new(0, 0, 0, 25)
_Frame2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame2.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 8)
_UICorner2.Parent = _Frame2

local function v16(p12, p13)
    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(1, -10, 0, 35)
    _TextButton2.Position = UDim2.new(0, 5, 0, p13)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.Font = Enum.Font.GothamBold
    _TextButton2.TextSize = 12
    _TextButton2.Text = p12
    _TextButton2.Parent = _Frame2

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 6)
    _UICorner3.Parent = _TextButton2

    return _TextButton2
end

local _AutoFarm = v16('Auto Farm', 10)
local _Animations = v16('Animations', 50)
local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(1, -80, 1, -25)
_Frame3.Position = UDim2.new(0, 80, 0, 25)
_Frame3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame3.Parent = _Frame

local function u25()
    local v20 = _Frame3
    local v21, v22, v23 = ipairs(v20:GetChildren())

    while true do
        local v24

        v23, v24 = v21(v22, v23)

        if v23 == nil then
            break
        end
        if not v24:IsA('UICorner') then
            v24:Destroy()
        end
    end
end
local function v79()
    u25()

    local function v31(p26, p27, p28)
        local _TextButton3 = Instance.new('TextButton')

        _TextButton3.Size = UDim2.new(0, 180, 0, 30)
        _TextButton3.Position = UDim2.new(0.5, -90, 0, p27)
        _TextButton3.BackgroundColor3 = p28
        _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton3.Font = Enum.Font.GothamBold
        _TextButton3.TextSize = 12
        _TextButton3.Text = p26
        _TextButton3.Parent = _Frame3

        local _UICorner4 = Instance.new('UICorner')

        _UICorner4.CornerRadius = UDim.new(0, 6)
        _UICorner4.Parent = _TextButton3

        return _TextButton3
    end

    local _TPtoPlayer = v31('TP to Player', 15, Color3.fromRGB(0, 150, 0))
    local _AutoFarm2 = v31('Auto Farm', 50, Color3.fromRGB(0, 100, 200))
    local _AutoBlock = v31('Auto Block', 85, Color3.fromRGB(200, 100, 0))
    local _SelectPlayer = v31('Select Player', 155, Color3.fromRGB(0, 150, 0))
    local _ScrollingFrame = Instance.new('ScrollingFrame')

    _ScrollingFrame.Size = UDim2.new(0, 180, 0, 100)
    _ScrollingFrame.Position = UDim2.new(0.5, -90, 0, 190)
    _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _ScrollingFrame.Visible = false
    _ScrollingFrame.Parent = _Frame3

    local _UICorner5 = Instance.new('UICorner')

    _UICorner5.CornerRadius = UDim.new(0, 6)
    _UICorner5.Parent = _ScrollingFrame

    local u38 = nil
    local u39 = false

    local function u53()
        local v40 = _ScrollingFrame
        local v41, v42, v43 = ipairs(v40:GetChildren())

        while true do
            local v44

            v43, v44 = v41(v42, v43)

            if v43 == nil then
                break
            end
            if v44:IsA('TextButton') then
                v44:Destroy()
            end
        end

        local v45 = _Players
        local v46, v47, v48 = ipairs(v45:GetPlayers())
        local v49 = 5

        while true do
            local u50

            v48, u50 = v46(v47, v48)

            if v48 == nil then
                break
            end
            if u50 ~= _LocalPlayer then
                local _TextButton4 = Instance.new('TextButton')

                _TextButton4.Size = UDim2.new(1, -10, 0, 20)
                _TextButton4.Position = UDim2.new(0, 5, 0, v49)
                _TextButton4.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                _TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton4.Font = Enum.Font.GothamBold
                _TextButton4.TextSize = 12
                _TextButton4.Text = u50.DisplayName
                _TextButton4.Parent = _ScrollingFrame

                local _UICorner6 = Instance.new('UICorner')

                _UICorner6.CornerRadius = UDim.new(0, 4)
                _UICorner6.Parent = _TextButton4

                _TextButton4.MouseButton1Click:Connect(function()
                    u38 = u50
                    _SelectPlayer.Text = 'Selected: ' .. u50.DisplayName
                    _ScrollingFrame.Visible = false
                    _TPtoPlayer.Text = 'TP to ' .. u50.DisplayName
                end)

                v49 = v49 + 25
            end
        end
    end

    _SelectPlayer.MouseButton1Click:Connect(function()
        _ScrollingFrame.Visible = not _ScrollingFrame.Visible

        if _ScrollingFrame.Visible then
            u53()
        end
    end)
    _Players.PlayerAdded:Connect(u53)
    _Players.PlayerRemoving:Connect(u53)
    _TPtoPlayer.MouseButton1Click:Connect(function()
        if u38 and u38.Character and u38.Character:FindFirstChild('HumanoidRootPart') then
            u39 = not u39
            _TPtoPlayer.Text = u39 and 'Stop TP' or 'TP to ' .. u38.DisplayName

            if u39 then
                coroutine.wrap(function()
                    while u39 and (u38 and u38.Character) and u38.Character:FindFirstChild('HumanoidRootPart') do
                        local _HumanoidRootPart = u38.Character.HumanoidRootPart
                        local _Character = _LocalPlayer.Character

                        if _Character then
                            _Character = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
                        end
                        if _Character then
                            local v56 = _HumanoidRootPart.CFrame.LookVector * -3
                            local v57 = _HumanoidRootPart.Position + v56

                            _Character.CFrame = CFrame.lookAt(v57, _HumanoidRootPart.Position)
                        end

                        _RunService.Heartbeat:Wait()
                    end
                end)()
            end
        else
            u39 = false
            _TPtoPlayer.Text = 'TP to ' .. (u38 and u38.DisplayName or 'Player')
        end
    end)

    local u58 = false

    _AutoFarm2.MouseButton1Click:Connect(function()
        u58 = not u58
        _AutoFarm2.Text = u58 and 'Stop Farm' or 'Auto Farm'

        if u58 then
            coroutine.wrap(function()
                local v59 = tick()

                while u58 do
                    local v60, v61, v62 = ipairs({
                        Enum.KeyCode.One,
                        Enum.KeyCode.Two,
                        Enum.KeyCode.Three,
                        Enum.KeyCode.Four,
                    })

                    while true do
                        local v63

                        v62, v63 = v60(v61, v62)

                        if v62 == nil then
                            break
                        end

                        _VirtualInputManager:SendKeyEvent(true, v63, false, game)
                        task.wait(0.05)
                        _VirtualInputManager:SendKeyEvent(false, v63, false, game)
                    end

                    _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                    task.wait(0.01)
                    _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)

                    if tick() - v59 >= 5 then
                        _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.G, false, game)
                        task.wait(0.05)
                        _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.G, false, game)

                        v59 = tick()
                    end

                    task.wait(0.05)
                end
            end)()
        end
    end)

    local _FarmKill = v31('Farm Kill', 120, Color3.fromRGB(200, 0, 0))
    local u65 = false
    local u66 = nil

    local function u73()
        local v67 = _Players
        local v68, v69, v70 = ipairs(v67:GetPlayers())
        local v71 = {}

        while true do
            local v72

            v70, v72 = v68(v69, v70)

            if v70 == nil then
                break
            end
            if v72 ~= _LocalPlayer and v72.Character and (v72.Character:FindFirstChild('Humanoid') and v72.Character.Humanoid.Health > 0) then
                table.insert(v71, v72)
            end
        end

        if #v71 <= 0 then
            return nil
        else
            return v71[math.random(1, #v71)]
        end
    end

    _FarmKill.MouseButton1Click:Connect(function()
        u65 = not u65
        _FarmKill.Text = u65 and 'Stop Farm Kill' or 'Farm Kill'

        if u65 then
            coroutine.wrap(function()
                while u65 do
                    u66 = u73()

                    if not u66 then
                        _FarmKill.Text = 'No Alive Players'

                        break
                    end

                    _FarmKill.Text = 'Farming: ' .. u66.DisplayName

                    while u65 and (u66 and u66.Character) and (u66.Character:FindFirstChild('HumanoidRootPart') and u66.Character.Humanoid.Health > 0) do
                        local _HumanoidRootPart2 = u66.Character.HumanoidRootPart
                        local _Character2 = _LocalPlayer.Character

                        if _Character2 then
                            _Character2 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
                        end
                        if _Character2 then
                            local v76 = _HumanoidRootPart2.CFrame.LookVector * -3
                            local v77 = _HumanoidRootPart2.Position + v76

                            _Character2.CFrame = CFrame.lookAt(v77, _HumanoidRootPart2.Position)
                        end

                        _RunService.Heartbeat:Wait()
                    end
                end
            end)()
        else
            u66 = nil
            _FarmKill.Text = 'Farm Kill'
        end
    end)

    local u78 = false

    _AutoBlock.MouseButton1Click:Connect(function()
        u78 = not u78
        _AutoBlock.Text = u78 and 'Stop Blocking' or 'Auto Block'

        while u78 do
            _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
            task.wait(0.3)
            _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
            task.wait(0.1)
        end
    end)
end
local function v96()
    u25()

    local _ScrollingFrame2 = Instance.new('ScrollingFrame')

    _ScrollingFrame2.Size = UDim2.new(1, -10, 1, -50)
    _ScrollingFrame2.Position = UDim2.new(0, 5, 0, 5)
    _ScrollingFrame2.BackgroundTransparency = 1
    _ScrollingFrame2.ScrollBarThickness = 5
    _ScrollingFrame2.Parent = _Frame3

    local u81 = nil

    local function u85(p82)
        if p82 then
            local _Character3 = _LocalPlayer.Character

            if _Character3 then
                _Character3 = _LocalPlayer.Character:FindFirstChild('Humanoid')
            end
            if _Character3 then
                if u81 then
                    u81:Stop()

                    u81 = nil
                end

                local _Animation = Instance.new('Animation')

                _Animation.AnimationId = 'rbxassetid://' .. p82
                u81 = _Character3:LoadAnimation(_Animation)

                u81:Play()
            end
        else
            warn('Animation ID is missing for this animation.')
        end
    end
    local function u86()
        if u81 then
            u81:Stop()

            u81 = nil
        end
    end

    local v87, v88, v89 = ipairs({
        {
            Name = 'Sitting in the Air',
            ID = 84303828924826,
        },
        {
            Name = 'Gotta Go',
            ID = 17861837529,
        },
        {
            Name = 'Sit 1',
            ID = 99277885325374,
        },
        {
            Name = 'Sit and Eat Air',
            ID = 17268468485,
        },
        {
            Name = 'Taking a Rest',
            ID = 17108971736,
        },
        {
            Name = 'Walking Weirdly',
            ID = 138819926694160,
        },
        {
            Name = 'Sit 2',
            ID = 15099893403,
        },
        {
            Name = 'Patting',
            ID = 15099900787,
        },
        {
            Name = 'Going Crazy',
            ID = 113991685821848,
        },
        {
            Name = 'Dance 1',
            ID = 17861870429,
        },
        {
            Name = 'Dance 2',
            ID = 17861873461,
        },
        {
            Name = 'Superman Fly',
            ID = nil,
        },
        {
            Name = 'Shoot Someone',
            ID = 16746824621,
        },
        {
            Name = 'Magic Carpet',
            ID = 17268716692,
        },
        {
            Name = 'Bouncy',
            ID = 14659143045,
        },
        {
            Name = 'Do a Flip',
            ID = 17292855624,
        },
        {
            Name = 'Rating',
            ID = 14678167232,
        },
        {
            Name = 'Disconnect',
            ID = 17086423985,
        },
        {
            Name = 'Speedy Legs',
            ID = 17863047324,
        },
        {
            Name = 'What U Say',
            ID = 17266193826,
        },
        {
            Name = 'Anything to Look Cool',
            ID = 82694531595019,
        },
        {
            Name = 'Sharp Shooter',
            ID = 17861840167,
        },
        {
            Name = 'Infinite Daps',
            ID = 17121290432,
        },
        {
            Name = 'Sleep',
            ID = 17108973561,
        },
        {
            Name = 'Sway',
            ID = 17268390209,
        },
        {
            Name = '360',
            ID = 16002726844,
        },
        {
            Name = 'Boxing',
            ID = 15090141089,
        },
        {
            Name = 'Air Spin',
            ID = 17863063827,
        },
        {
            Name = 'Penguin',
            ID = 13735821189,
        },
        {
            Name = 'All Around',
            ID = 17097820306,
        },
        {
            Name = 'No Limit',
            ID = 17097820306,
        },
        {
            Name = 'Pretty Please',
            ID = 16584277208,
        },
        {
            Name = 'Silly Walk',
            ID = 16585974532,
        },
        {
            Name = 'Energized',
            ID = 15099686953,
        },
        {
            Name = 'One Hand Pushup',
            ID = 17086698204,
        },
        {
            Name = 'Dance',
            ID = 17096828632,
        },
        {
            Name = 'Exercise 2',
            ID = 18897643802,
        },
        {
            Name = 'Point Forward',
            ID = 17097146599,
        },
        {
            Name = 'T Stand',
            ID = 15503004900,
        },
        {
            Name = 'Jiggy',
            ID = 18450480375,
        },
        {
            Name = 'Pushup',
            ID = 15673865087,
        },
        {
            Name = 'Slick Back',
            ID = 16746808371,
        },
        {
            Name = 'Tornado',
            ID = 18459285150,
        },
        {
            Name = 'Compass',
            ID = 80768814436661,
        },
        {
            Name = 'Laughable',
            ID = 18897661505,
        },
        {
            Name = 'Eye Pop',
            ID = 17097409396,
        },
        {
            Name = 'Shiver',
            ID = 17097114800,
        },
        {
            Name = 'Kneel',
            ID = 13721154327,
        },
        {
            Name = 'Cmere',
            ID = 16746746641,
        },
        {
            Name = 'Bodyguard Stand',
            ID = 120789866363939,
        },
        {
            Name = 'Cool walk',
            ID = 15962443652,
        },
        {
            Name = 'Eyes On Me',
            ID = 17266385960,
        },
        {
            Name = 'Ramen Sit',
            ID = 15503201875,
        },
        {
            Name = 'Puzzled',
            ID = 17862419034,
        },
        {
            Name = 'Robot',
            ID = 17086754292,
        },
        {
            Name = 'Jello',
            ID = 18459402335,
        },
        {
            Name = 'Spin',
            ID = 17120734491,
        },
        {
            Name = 'Calculated',
            ID = 16002681909,
        },
        {
            Name = 'Bottle Flip',
            ID = 17863045150,
        },
        {
            Name = 'Sneak',
            ID = 16746892678,
        },
        {
            Name = 'Stylish Flip',
            ID = 17086569715,
        },
        {
            Name = 'Night Child',
            ID = 73949048256257,
        },
    })
    local v90 = 5

    while true do
        local u91

        v89, u91 = v87(v88, v89)

        if v89 == nil then
            break
        end

        local _TextButton5 = Instance.new('TextButton')

        _TextButton5.Size = UDim2.new(1, -10, 0, 25)
        _TextButton5.Position = UDim2.new(0, 5, 0, v90)
        _TextButton5.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
        _TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton5.Font = Enum.Font.GothamBold
        _TextButton5.TextSize = 12
        _TextButton5.Text = u91.Name
        _TextButton5.Parent = _ScrollingFrame2

        local _UICorner7 = Instance.new('UICorner')

        _UICorner7.CornerRadius = UDim.new(0, 6)
        _UICorner7.Parent = _TextButton5

        _TextButton5.MouseButton1Click:Connect(function()
            u85(u91.ID)
        end)

        v90 = v90 + 30
    end

    _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, v90)

    local _TextButton6 = Instance.new('TextButton')

    _TextButton6.Size = UDim2.new(1, -10, 0, 30)
    _TextButton6.Position = UDim2.new(0, 5, 1, -40)
    _TextButton6.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    _TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton6.Font = Enum.Font.GothamBold
    _TextButton6.TextSize = 14
    _TextButton6.Text = 'Stop Animation'
    _TextButton6.Parent = _Frame3

    local _UICorner8 = Instance.new('UICorner')

    _UICorner8.CornerRadius = UDim.new(0, 6)
    _UICorner8.Parent = _TextButton6

    _TextButton6.MouseButton1Click:Connect(function()
        u86()
    end)
end

_Animations.MouseButton1Click:Connect(v96)

local function v108()
    u25()

    local function u100(p97)
        if p97 then
            local _Character4 = _LocalPlayer.Character

            if _Character4 then
                _Character4 = _LocalPlayer.Character:FindFirstChild('Humanoid')
            end
            if _Character4 then
                local _Animation2 = Instance.new('Animation')

                _Animation2.AnimationId = 'rbxassetid://' .. p97

                _Character4:LoadAnimation(_Animation2):Play()
            end
        else
            warn('Animation ID is missing for this animation.')
        end
    end

    local v101, v102, v103 = ipairs({
        {
            Name = 'Sitting in the Air',
            ID = 84303828924826,
        },
        {
            Name = 'Gotta Go',
            ID = 17861837529,
        },
        {
            Name = 'Sit 1',
            ID = 99277885325374,
        },
        {
            Name = 'Sit and Eat Air',
            ID = 17268468485,
        },
        {
            Name = 'Taking a Rest',
            ID = 17108971736,
        },
        {
            Name = 'Walking Weirdly',
            ID = 138819926694160,
        },
        {
            Name = 'Sit 2',
            ID = 15099893403,
        },
        {
            Name = 'Patting',
            ID = 15099900787,
        },
        {
            Name = 'Going Crazy',
            ID = 113991685821848,
        },
        {
            Name = 'Dance 1',
            ID = 17861870429,
        },
        {
            Name = 'Dance 2',
            ID = 17861873461,
        },
        {
            Name = 'Superman Fly',
            ID = nil,
        },
        {
            Name = 'Shoot Someone',
            ID = 16746824621,
        },
        {
            Name = 'Magic Carpet',
            ID = 17268716692,
        },
        {
            Name = 'Bouncy',
            ID = 14659143045,
        },
        {
            Name = 'Do a Flip',
            ID = 17292855624,
        },
        {
            Name = 'Rating',
            ID = 14678167232,
        },
        {
            Name = 'Disconnect',
            ID = 17086423985,
        },
        {
            Name = 'Speedy Legs',
            ID = 17863047324,
        },
        {
            Name = 'What U Say',
            ID = 17266193826,
        },
        {
            Name = 'Anything to Look Cool',
            ID = 82694531595019,
        },
        {
            Name = 'Sharp Shooter',
            ID = 17861840167,
        },
        {
            Name = 'Infinite Daps',
            ID = 17121290432,
        },
        {
            Name = 'Sleep',
            ID = 17108973561,
        },
        {
            Name = 'Sway',
            ID = 17268390209,
        },
        {
            Name = '360',
            ID = 16002726844,
        },
        {
            Name = 'Boxing',
            ID = 15090141089,
        },
        {
            Name = 'Air Spin',
            ID = 17863063827,
        },
        {
            Name = 'Penguin',
            ID = 13735821189,
        },
        {
            Name = 'All Around',
            ID = 17097820306,
        },
        {
            Name = 'No Limit',
            ID = 17097820306,
        },
        {
            Name = 'Pretty Please',
            ID = 16584277208,
        },
        {
            Name = 'Silly Walk',
            ID = 16585974532,
        },
        {
            Name = 'Energized',
            ID = 15099686953,
        },
        {
            Name = 'One Hand Pushup',
            ID = 17086698204,
        },
        {
            Name = 'Dance',
            ID = 17096828632,
        },
        {
            Name = 'Exercise 2',
            ID = 18897643802,
        },
        {
            Name = 'Point Forward',
            ID = 17097146599,
        },
        {
            Name = 'T Stand',
            ID = 15503004900,
        },
        {
            Name = 'Jiggy',
            ID = 18450480375,
        },
        {
            Name = 'Pushup',
            ID = 15673865087,
        },
        {
            Name = 'Slick Back',
            ID = 16746808371,
        },
        {
            Name = 'Tornado',
            ID = 18459285150,
        },
        {
            Name = 'Compass',
            ID = 80768814436661,
        },
        {
            Name = 'Laughable',
            ID = 18897661505,
        },
        {
            Name = 'Eye Pop',
            ID = 17097409396,
        },
        {
            Name = 'Shiver',
            ID = 17097114800,
        },
        {
            Name = 'Kneel',
            ID = 13721154327,
        },
        {
            Name = 'Cmere',
            ID = 16746746641,
        },
        {
            Name = 'Bodyguard Stand',
            ID = 120789866363939,
        },
        {
            Name = 'Cool walk',
            ID = 15962443652,
        },
        {
            Name = 'Eyes On Me',
            ID = 17266385960,
        },
        {
            Name = 'Ramen Sit',
            ID = 15503201875,
        },
        {
            Name = 'Puzzled',
            ID = 17862419034,
        },
        {
            Name = 'Robot',
            ID = 17086754292,
        },
        {
            Name = 'Jello',
            ID = 18459402335,
        },
        {
            Name = 'Spin',
            ID = 17120734491,
        },
        {
            Name = 'Calculated',
            ID = 16002681909,
        },
        {
            Name = 'Bottle Flip',
            ID = 17863045150,
        },
        {
            Name = 'Sneak',
            ID = 16746892678,
        },
        {
            Name = 'Stylish Flip',
            ID = 17086569715,
        },
        {
            Name = 'Night Child',
            ID = 73949048256257,
        },
    })
    local v104 = 10

    while true do
        local u105

        v103, u105 = v101(v102, v103)

        if v103 == nil then
            break
        end

        local _TextButton7 = Instance.new('TextButton')

        _TextButton7.Size = UDim2.new(0, 180, 0, 30)
        _TextButton7.Position = UDim2.new(0.5, -90, 0, v104)
        _TextButton7.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
        _TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton7.Font = Enum.Font.GothamBold
        _TextButton7.TextSize = 12
        _TextButton7.Text = u105.Name
        _TextButton7.Parent = _Frame3

        local _UICorner9 = Instance.new('UICorner')

        _UICorner9.CornerRadius = UDim.new(0, 6)
        _UICorner9.Parent = _TextButton7

        _TextButton7.MouseButton1Click:Connect(function()
            u100(u105.ID)
        end)

        v104 = v104 + 35
    end
end

_Animations.MouseButton1Click:Connect(v108)
_TextButton.MouseButton1Click:Connect(function()
    _Frame.Visible = false
end)
_AutoFarm.MouseButton1Click:Connect(v79)
_Animations.MouseButton1Click:Connect(function()
    u25()

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(1, 0, 0, 30)
    _TextLabel2.Text = 'Animations Section (Add Features Here)'
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.Font = Enum.Font.GothamBold
    _TextLabel2.TextSize = 14
    _TextLabel2.Parent = _Frame3
end)
v79()

local _Frame4 = Instance.new('Frame')

_Frame4.Size = UDim2.new(0, 80, 0, 30)
_Frame4.Position = UDim2.new(0, 50, 0, 50)
_Frame4.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame4.BorderSizePixel = 2
_Frame4.BorderColor3 = Color3.fromRGB(255, 255, 255)
_Frame4.Active = true
_Frame4.Draggable = true
_Frame4.Visible = false
_Frame4.Parent = _ScreenGui

local _UICorner10 = Instance.new('UICorner')

_UICorner10.CornerRadius = UDim.new(0, 8)
_UICorner10.Parent = _Frame4

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(1, 0, 1, 0)
_TextLabel3.Text = 'DED'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.TextSize = 14
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Parent = _Frame4

_TextButton.MouseButton1Click:Connect(function()
    _Frame.Visible = false
    _Frame4.Visible = true
end)
_Frame4.InputBegan:Connect(function(p113)
    if p113.UserInputType == Enum.UserInputType.MouseButton1 then
        _Frame.Visible = true
        _Frame4.Visible = false
    end
end)

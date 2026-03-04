
local function u4(p1)
    local _LocalPlayer = game.Players.LocalPlayer
    local v3 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

    game:GetService('Chat'):Chat(v3:FindFirstChild('Head'), p1, Enum.ChatColor.Blue)
end

local _TextLabel = Instance.new('TextLabel')
local _LocalPlayer2 = game.Players.LocalPlayer

_TextLabel.Parent = _LocalPlayer2:WaitForChild('PlayerGui'):FindFirstChild('ScreenGui') or Instance.new('ScreenGui', _LocalPlayer2.PlayerGui)
_TextLabel.Text = 'this script is made by aeryalex!!!, YT: @AeryAlex'
_TextLabel.Font = Enum.Font.Arcade
_TextLabel.TextSize = 35
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.TextStrokeTransparency = 0
_TextLabel.TextWrapped = true
_TextLabel.TextScaled = false
_TextLabel.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel.TextYAlignment = Enum.TextYAlignment.Center
_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 0.75
_TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.BorderSizePixel = 5
_TextLabel.Position = UDim2.new(0, 950, 0, 50)
_TextLabel.Size = UDim2.new(0, 2000, 0, 50)
_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel.Visible = true
_TextLabel.ZIndex = 500
_TextLabel.Active = true
_TextLabel.Selectable = true
_TextLabel.Draggable = false

local _TextLabel2 = Instance.new('TextLabel')
local _LocalPlayer3 = game.Players.LocalPlayer

_TextLabel2.Parent = _LocalPlayer3:WaitForChild('PlayerGui'):FindFirstChild('ScreenGui') or Instance.new('ScreenGui', _LocalPlayer3.PlayerGui)
_TextLabel2.Text = 'Ticker: Off'
_TextLabel2.Font = Enum.Font.Arcade
_TextLabel2.TextSize = 35
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.TextStrokeTransparency = 0
_TextLabel2.TextWrapped = true
_TextLabel2.TextScaled = false
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel2.TextYAlignment = Enum.TextYAlignment.Center
_TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.BackgroundTransparency = 0.75
_TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.BorderSizePixel = 5
_TextLabel2.Position = UDim2.new(0, 950, 0, 100)
_TextLabel2.Size = UDim2.new(0, 2000, 0, 50)
_TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel2.Visible = true
_TextLabel2.ZIndex = 500
_TextLabel2.Active = true
_TextLabel2.Selectable = true
_TextLabel2.Draggable = false

local _, _ = pcall(function()
    _TextLabel.Modal = true
end)

_TextLabel.Name = 'CustomTextLabel'

local _Hotbar = game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar')
local _Base = _Hotbar:FindFirstChild('1').Base

_Base.ToolName.Text = 'Fatal Body Breaker'

local _Base2 = _Hotbar:FindFirstChild('2').Base

_Base2.ToolName.Text = 'Foolish Barrage'

local _Base3 = _Hotbar:FindFirstChild('3').Base

_Base3.ToolName.Text = 'Intense Speed Crash'

local _Base4 = _Hotbar:FindFirstChild('4').Base

_Base4.ToolName.Text = 'Head Ups'

local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui');

(function()
    local _ScreenGui = _PlayerGui:FindFirstChild('ScreenGui')
    local v16 = _ScreenGui and _ScreenGui:FindFirstChild('MagicHealth')

    if v16 then
        local _TextLabel3 = v16:FindFirstChild('TextLabel')
        local _Bar = v16.Health:FindFirstChild('Bar').Bar

        if _TextLabel3 and _Bar then
            _TextLabel3.Text = 'Was There A Lore Behind My Name?'
            _Bar.ImageColor3 = Color3.fromRGB(125, 0, 25)
        end
    end
end)()

local _HumanoidRootPart = game.Players.LocalPlayer.Character.HumanoidRootPart
local _Attachment = Instance.new('Attachment')

_Attachment.Parent = _HumanoidRootPart
_Attachment.Name = 'ForSomething'
_Attachment.CFrame = CFrame.new(0, -2.9, 0)

local u21 = false
local u22 = 10469639222
local _LocalPlayer4 = game.Players.LocalPlayer
local u24 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()
local v25 = u24
local v26 = u24.WaitForChild(v25, 'Humanoid')

local function v53(p27)
    if p27.Animation.AnimationId == 'rbxassetid://' .. u22 then
        game.Players.LocalPlayer.Character:WaitForChild('Humanoid')

        if u21 == false then
            return
        end
        if u21 == true and u24 and u24:FindFirstChild('HumanoidRootPart') then
            u21 = false
            _TextLabel2.Text = 'Ticker: Off'

            local _HumanoidRootPart2 = u24.HumanoidRootPart
            local _Head = u24.Head
            local _Humanoid = game.Players.LocalPlayer.Character.Humanoid
            local _Animation = Instance.new('Animation')

            _Animation.AnimationId = 'rbxassetid://10491993682'

            local u32 = _Humanoid:LoadAnimation(_Animation)
            local v33 = u32

            u32.Play(v33)

            local v34 = u32

            u32.AdjustSpeed(v34, 1.9)

            u32.TimePosition = 0.1

            task.delay(0.6, function()
                u32:Stop()
            end)
            task.wait(0.1)

            local v35 = game:GetService('ReplicatedStorage').Resources.KJEffects['fine...Emit'].EmitBatch2:Clone()
            local _LocalPlayer5 = game.Players.LocalPlayer

            v35.Parent = (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

            local v37, v38, v39 = ipairs(v35:GetChildren())

            while true do
                local v40

                v39, v40 = v37(v38, v39)

                if v39 == nil then
                    break
                end
                if v40:IsA('ParticleEmitter') then
                    v40:Emit(1)
                end
            end

            for _ = 1, 2 do
                _Head:WaitForChild('Sound'):Destroy()
            end

            task.wait(0.1)
            game:GetService('ReplicatedStorage')

            local _LocalPlayer6 = game.Players.LocalPlayer
            local _ForSomething = (_LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart').ForSomething
            local _Start_Effects = game.ReplicatedStorage.Resources.NinjaUlt.Start_Effects
            local v44, v45, v46 = ipairs(_Start_Effects:GetDescendants())

            while true do
                local v47

                v46, v47 = v44(v45, v46)

                if v46 == nil then
                    break
                end
                if v47:IsA('ParticleEmitter') then
                    local u48 = v47:Clone()

                    u48.Parent = _ForSomething

                    local v49 = u48

                    u48.Emit(v49, 3)
                    task.delay(3, function()
                        u48:Destroy()
                    end)
                end
            end

            local _Sound = Instance.new('Sound')

            _Sound.SoundId = 'rbxassetid://13498704954'
            _Sound.Parent = game.Players.LocalPlayer.Character.Torso

            _Sound:Play()

            _Sound.Volume = 7
            _Sound.TimePosition = 0

            local v51 = -_HumanoidRootPart2.CFrame.LookVector * 25
            local v52 = _HumanoidRootPart2.Position + v51

            _HumanoidRootPart2.CFrame = CFrame.new(v52, _HumanoidRootPart2.Position + _HumanoidRootPart2.CFrame.LookVector)
        end
    end
end

v26.AnimationPlayed:Connect(v53)

local u54 = 10468665991
local _LocalPlayer7 = game.Players.LocalPlayer;

(_LocalPlayer7.Character or _LocalPlayer7.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p56)
    if p56.Animation.AnimationId == 'rbxassetid://' .. u54 then
        local _Humanoid2 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v58, v59, v60 = pairs(_Humanoid2:GetPlayingAnimationTracks())

        while true do
            local v61

            v60, v61 = v58(v59, v60)

            if v60 == nil then
                break
            end

            v61:Stop()
        end

        local _Humanoid3 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local _Animation2 = Instance.new('Animation')

        _Animation2.AnimationId = 'rbxassetid://79761806706382'

        local v64 = _Humanoid3:LoadAnimation(_Animation2)

        v64:Play()

        v64.TimePosition = 2

        v64:AdjustSpeed(1.7)

        local v65 = {
            'Useless As You Always Were',
            'get heavy smacked',
            'Just DIE already',
        }

        u4(v65[math.random(1, #v65)])
    end
end)

local u66 = 10466974800
local _LocalPlayer8 = game.Players.LocalPlayer;

(_LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p68)
    if p68.Animation.AnimationId == 'rbxassetid://' .. u66 then
        local _Humanoid4 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v70, v71, v72 = pairs(_Humanoid4:GetPlayingAnimationTracks())

        while true do
            local v73

            v72, v73 = v70(v71, v72)

            if v72 == nil then
                break
            end

            v73:Stop()
        end

        local _Animation3 = Instance.new('Animation')

        _Animation3.AnimationId = 'rbxassetid://12273188754'

        local v75 = _Humanoid4:LoadAnimation(_Animation3)

        v75:Play()
        v75:AdjustSpeed(0)

        v75.TimePosition = 0

        v75:AdjustSpeed(1)
    end
end)

local u76 = 10471336737
local _LocalPlayer9 = game.Players.LocalPlayer;

(_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p78)
    if p78.Animation.AnimationId == 'rbxassetid://' .. u76 then
        local _Humanoid5 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v80, v81, v82 = pairs(_Humanoid5:GetPlayingAnimationTracks())

        while true do
            local v83

            v82, v83 = v80(v81, v82)

            if v82 == nil then
                break
            end

            v83:Stop()
        end

        local _Animation4 = Instance.new('Animation')

        _Animation4.AnimationId = 'rbxassetid://76530443909428'

        local v85 = _Humanoid5:LoadAnimation(_Animation4)

        v85:Play()

        v85.TimePosition = 3.5

        v85:AdjustSpeed(1.5)
        task.wait(0.7)
        v85:Stop()
        game:GetService('ReplicatedStorage')

        local _LocalPlayer10 = game.Players.LocalPlayer
        local v87 = _LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()
        local _ForSomething2 = v87:FindFirstChild('HumanoidRootPart').ForSomething
        local _Start_Effects2 = game.ReplicatedStorage.Resources.NinjaUlt.Start_Effects
        local v90, v91, v92 = ipairs(_Start_Effects2:GetDescendants())

        while true do
            local v93

            v92, v93 = v90(v91, v92)

            if v92 == nil then
                break
            end
            if v93:IsA('ParticleEmitter') then
                local u94 = v93:Clone()

                u94.Size = NumberSequence.new(10)
                u94.Parent = _ForSomething2

                local v95 = u94

                u94.Emit(v95, 3)
                task.delay(3, function()
                    u94:Destroy()
                end)
            end
        end

        task.wait(0.07)

        if v87 and v87:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart3 = v87.HumanoidRootPart
            local v97 = _HumanoidRootPart3.CFrame.LookVector * 45
            local v98 = _HumanoidRootPart3.Position + v97

            _HumanoidRootPart3.CFrame = CFrame.new(v98, _HumanoidRootPart3.Position + _HumanoidRootPart3.CFrame.LookVector)
        end
    end
end)

local u99 = 12510170988
local _LocalPlayer11 = game.Players.LocalPlayer
local u101 = _LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()
local v102 = u101
local v103 = u101.WaitForChild(v102, 'Humanoid')

local function v126(p104)
    if p104.Animation.AnimationId == 'rbxassetid://' .. u99 then
        local _Humanoid6 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v106, v107, v108 = pairs(_Humanoid6:GetPlayingAnimationTracks())

        while true do
            local v109

            v108, v109 = v106(v107, v108)

            if v108 == nil then
                break
            end

            v109:Stop()
        end

        local _Animation5 = Instance.new('Animation')

        _Animation5.AnimationId = 'rbxassetid://18464372850'

        local v111 = _Humanoid6:LoadAnimation(_Animation5)

        v111:Play()

        v111.TimePosition = 2

        v111:AdjustSpeed(1)
        task.wait(0.8)

        local _Animation6 = Instance.new('Animation')

        _Animation6.AnimationId = 'rbxassetid://119169968232874'

        local v113 = _Humanoid6:LoadAnimation(_Animation6)

        v113:Play()

        v113.TimePosition = 0.4

        v113:AdjustSpeed(1.5)

        if u101 and u101:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart4 = u101.HumanoidRootPart
            local v115 = _HumanoidRootPart4.CFrame.LookVector * 48
            local v116 = _HumanoidRootPart4.Position + v115

            _HumanoidRootPart4.CFrame = CFrame.new(v116, _HumanoidRootPart4.Position + _HumanoidRootPart4.CFrame.LookVector)
        end

        task.wait(1)
        game:GetService('ReplicatedStorage')

        local _LocalPlayer12 = game.Players.LocalPlayer
        local _ForSomething3 = (_LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart').ForSomething
        local _Start_Effects3 = game.ReplicatedStorage.Resources.NinjaUlt.Start_Effects
        local v120, v121, v122 = ipairs(_Start_Effects3:GetDescendants())

        while true do
            local v123

            v122, v123 = v120(v121, v122)

            if v122 == nil then
                break
            end
            if v123:IsA('ParticleEmitter') then
                local u124 = v123:Clone()

                u124.Size = NumberSequence.new(5)
                u124.Color = ColorSequence.new(Color3.fromRGB(0, 200, 225))
                u124.Parent = _ForSomething3

                local v125 = u124

                u124.Emit(v125, 15)
                task.delay(3, function()
                    u124:Destroy()
                end)
            end
        end
    end
end

v103.AnimationPlayed:Connect(v126)

local u127 = 12447707844
local _LocalPlayer13 = game.Players.LocalPlayer;

(_LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p129)
    if p129.Animation.AnimationId == 'rbxassetid://' .. u127 then
        local _Humanoid7 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v131, v132, v133 = pairs(_Humanoid7:GetPlayingAnimationTracks())

        while true do
            local v134

            v133, v134 = v131(v132, v133)

            if v133 == nil then
                break
            end

            v134:Stop()
        end

        local _Animation7 = Instance.new('Animation')

        _Animation7.AnimationId = 'rbxassetid://18435303746'

        local v136 = _Humanoid7:LoadAnimation(_Animation7)

        v136:Play()
        v136:AdjustSpeed(0)

        v136.TimePosition = 0

        v136:AdjustSpeed(1)
        task.wait(1.1)

        _Base.ToolName.Text = '???'
        _Base2.ToolName.Text = "I'm Forver The Strongest."
        _Base3.ToolName.Text = '???'
        _Base4.ToolName.Text = '???'
    end
end)

local u137 = 11365563255
local _LocalPlayer14 = game.Players.LocalPlayer;

(_LocalPlayer14.Character or _LocalPlayer14.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p139)
    if p139.Animation.AnimationId == 'rbxassetid://' .. u137 then
        local _Humanoid8 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v141, v142, v143 = pairs(_Humanoid8:GetPlayingAnimationTracks())

        while true do
            local v144

            v143, v144 = v141(v142, v143)

            if v143 == nil then
                break
            end

            v144:Stop()
        end

        task.spawn(function()
            while true do
                _Humanoid8.AutoRotate = true

                task.wait(0)
            end
        end)

        local _Animation8 = Instance.new('Animation')

        _Animation8.AnimationId = 'rbxassetid://116753755471636'

        local v146 = _Humanoid8:LoadAnimation(_Animation8)

        v146:Play()
        v146:AdjustSpeed(0.5)
        task.wait(3)
        v146:Stop()

        local _Animation9 = Instance.new('Animation')

        _Animation9.AnimationId = 'rbxassetid://116153572280464'

        local v148 = _Humanoid8:LoadAnimation(_Animation9)

        v148:Play()
        v148:AdjustSpeed(0.7)
        task.wait(3)
        v148:Stop()

        local _Animation10 = Instance.new('Animation')

        _Animation10.AnimationId = 'rbxassetid://114095570398448'

        local v150 = _Humanoid8:LoadAnimation(_Animation10)

        v150:Play()
        v150:AdjustSpeed(1)
        task.wait(1)

        _Base.ToolName.Text = 'Fatal Body Breaker'
        _Base2.ToolName.Text = 'Foolish Barrage'
        _Base3.ToolName.Text = 'Intense Speed Crash'
        _Base4.ToolName.Text = 'Heads Up'
    end
end)

local _LocalPlayer15 = game.Players.LocalPlayer
local u152 = _LocalPlayer15.Character or _LocalPlayer15.CharacterAdded:Wait()
local _HumanoidRootPart5 = u152:WaitForChild('HumanoidRootPart')

local function u155(p154)
    if p154:IsA('BodyVelocity') then
        p154.Velocity = Vector3.new(p154.Velocity.X, 0, p154.Velocity.Z)
    end
end

u152.DescendantAdded:Connect(u155)

local v156, v157, v158 = pairs(u152:GetDescendants())

while true do
    local v159

    v158, v159 = v156(v157, v158)

    if v158 == nil then
        break
    end

    u155(v159)
end

_LocalPlayer15.CharacterAdded:Connect(function(p160)
    u152 = p160
    _HumanoidRootPart5 = u152:WaitForChild('HumanoidRootPart')

    u152.DescendantAdded:Connect(u155)

    local v161 = u152
    local v162, v163, v164 = pairs(v161:GetDescendants())

    while true do
        local v165

        v164, v165 = v162(v163, v164)

        if v164 == nil then
            break
        end

        u155(v165)
    end
end)

local _Tool = Instance.new('Tool')

_Tool.Name = 'Ticker'
_Tool.Parent = _LocalPlayer15.Backpack
_Tool.RequiresHandle = false

_Tool.Activated:Connect(function()
    if u21 ~= false then
        u21 = false
        _TextLabel2.Text = 'Ticker: Off'
    else
        u21 = true
        _TextLabel2.Text = 'Ticker: On'
    end
end)

local _LocalPlayer16 = game.Players.LocalPlayer
local u168 = _LocalPlayer16.Character or _LocalPlayer16.CharacterAdded:Wait()
local _Humanoid9 = u168:WaitForChild('Humanoid')
local _HumanoidRootPart6 = u168:WaitForChild('HumanoidRootPart')
local _Tool2 = Instance.new('Tool')

_Tool2.Name = 'No Limit Speed'
_Tool2.RequiresHandle = false
_Tool2.Parent = _LocalPlayer16.Backpack

local _Workspace = game:GetService('Workspace')
local _Folder = Instance.new('Folder')

if not _Workspace:FindFirstChild('PART OF THE SCRIPT') then
    _Folder.Parent = workspace
    _Folder.Name = 'PART OF THE SCRIPT'
end

local _Animation11 = Instance.new('Animation')

_Animation11.AnimationId = 'rbxassetid://18897115785'

local u175 = nil
local u176 = nil
local u177 = 24
local u178 = 180
local u179 = nil

local function u181()
    local _LookVector = workspace.CurrentCamera.CFrame.LookVector

    _HumanoidRootPart6.Velocity = Vector3.new(_LookVector.X, 0, _LookVector.Z).Unit * u178
end
local function v308()
    _Humanoid9.WalkSpeed = u178

    local _Players = game:GetService('Players')
    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local _Workspace2 = game:GetService('Workspace')
    local _LocalPlayer17 = _Players.LocalPlayer
    local _HumanoidRootPart7 = (_LocalPlayer17.Character or _LocalPlayer17.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local u187 = _ReplicatedStorage:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlinesandstuff'):Clone()

    u187.Parent = _Workspace2:FindFirstChild('PART OF THE SCRIPT')
    u187.Parent = _Workspace2:FindFirstChild('PART OF THE SCRIPT')
    u187.Parent = _Workspace2:FindFirstChild('PART OF THE SCRIPT')

    local u188 = Vector3.new(0, 0, -9)

    local function v189()
        while true do
            u187.CFrame = _HumanoidRootPart7.CFrame * CFrame.new(u188)

            wait(0.1)
        end
    end

    local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
    local _Workspace3 = game:GetService('Workspace')
    local v192 = _Workspace3

    _Workspace3.FindFirstChild(v192, 'PART OF THE SCRIPT')

    local function u201(p193, p194)
        local v195 = p193:FindFirstChild(p194)

        if v195 then
            return v195
        end

        local v196, v197, v198 = ipairs(p193:GetChildren())

        while true do
            local v199

            v198, v199 = v196(v197, v198)

            if v198 == nil then
                break
            end

            local v200 = u201(v199, p194)

            if v200 then
                return v200
            end
        end

        return nil
    end

    (function()
        local v202 = u201(_ReplicatedStorage2:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlinesandstuff'), 'thespeedthingunderultik')

        if v202 then
            local u203 = v202:Clone()

            u203.Parent = _Workspace3:FindFirstChild('PART OF THE SCRIPT')

            local function v208()
                local _Character = game.Players.LocalPlayer.Character

                if _Character then
                    local _HumanoidRootPart8 = _Character:FindFirstChild('HumanoidRootPart')
                    local _Humanoid10 = _Character:FindFirstChildOfClass('Humanoid')
                    local v207 = _HumanoidRootPart8 and (_Humanoid10 and _HumanoidRootPart8:FindFirstChild('LowerTorso'))

                    if v207 then
                        u203.CFrame = v207.CFrame
                        u203.CFrame = u203.CFrame * CFrame.new(0, -_Humanoid10.HipHeight / 2, 0)
                        u203.CFrame = u203.CFrame * CFrame.Angles(0, math.rad(180), 0)
                    end
                end
            end

            game:GetService('RunService').RenderStepped:Connect(v208)
        else
            warn('Part thespeedthingunderultik not found inside speedlinesandstuff.')
        end
    end)()
    spawn(v189)

    local _ReplicatedStorage3 = game:GetService('ReplicatedStorage')
    local _Workspace4 = game:GetService('Workspace')

    local function u219(p211, p212)
        local v213 = p211:FindFirstChild(p212)

        if v213 then
            return v213
        end

        local v214, v215, v216 = ipairs(p211:GetChildren())

        while true do
            local v217

            v216, v217 = v214(v215, v216)

            if v216 == nil then
                break
            end

            local v218 = u219(v217, p212)

            if v218 then
                return v218
            end
        end

        return nil
    end
    local function v225()
        local v220 = u219(_ReplicatedStorage3:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlinesandstuff'), 'thespeedthingunderultik')

        if v220 then
            local u221 = v220:Clone()

            u221.Parent = _Workspace4:FindFirstChild('PART OF THE SCRIPT')

            local function v224()
                local _Character2 = game.Players.LocalPlayer.Character
                local v223 = _Character2 and _Character2:WaitForChild('HumanoidRootPart')

                if v223 then
                    u221.CFrame = v223.CFrame
                    u221.CFrame = u221.CFrame * CFrame.new(0, -0.3, -2)
                    u221.CFrame = u221.CFrame * CFrame.Angles(0, math.rad(180), 0)
                end
            end

            game:GetService('RunService').RenderStepped:Connect(v224)
        else
            warn('Part thespeedthingunderultik not found inside speedlinesandstuff.')
        end
    end

    v225()
    v225()

    local _Players2 = game:GetService('Players')
    local _ReplicatedStorage4 = game:GetService('ReplicatedStorage')
    local _Workspace5 = game:GetService('Workspace')
    local _LocalPlayer18 = _Players2.LocalPlayer
    local _ = (_LocalPlayer18.Character or _LocalPlayer18.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v230 = _ReplicatedStorage4:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v230.Parent = _Workspace5:FindFirstChild('PART OF THE SCRIPT')

    local _Players3 = game:GetService('Players')
    local _ReplicatedStorage5 = game:GetService('ReplicatedStorage')
    local _Workspace6 = game:GetService('Workspace')
    local _LocalPlayer19 = _Players3.LocalPlayer
    local _ = (_LocalPlayer19.Character or _LocalPlayer19.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v235 = _ReplicatedStorage5:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v235.Parent = _Workspace6:FindFirstChild('PART OF THE SCRIPT')

    local _Players4 = game:GetService('Players')
    local _ReplicatedStorage6 = game:GetService('ReplicatedStorage')
    local _Workspace7 = game:GetService('Workspace')
    local _LocalPlayer20 = _Players4.LocalPlayer
    local _ = (_LocalPlayer20.Character or _LocalPlayer20.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v240 = _ReplicatedStorage6:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v240.Parent = _Workspace7:FindFirstChild('PART OF THE SCRIPT')

    local _Players5 = game:GetService('Players')
    local _ReplicatedStorage7 = game:GetService('ReplicatedStorage')
    local _Workspace8 = game:GetService('Workspace')
    local _LocalPlayer21 = _Players5.LocalPlayer
    local _ = (_LocalPlayer21.Character or _LocalPlayer21.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v245 = _ReplicatedStorage7:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v245.Parent = _Workspace8:FindFirstChild('PART OF THE SCRIPT')

    local _Players6 = game:GetService('Players')
    local _ReplicatedStorage8 = game:GetService('ReplicatedStorage')
    local _Workspace9 = game:GetService('Workspace')
    local _LocalPlayer22 = _Players6.LocalPlayer
    local _ = (_LocalPlayer22.Character or _LocalPlayer22.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v250 = _ReplicatedStorage8:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v250.Parent = _Workspace9:FindFirstChild('PART OF THE SCRIPT')

    local _Players7 = game:GetService('Players')
    local _ReplicatedStorage9 = game:GetService('ReplicatedStorage')
    local _Workspace10 = game:GetService('Workspace')
    local _LocalPlayer23 = _Players7.LocalPlayer
    local _ = (_LocalPlayer23.Character or _LocalPlayer23.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v255 = _ReplicatedStorage9:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v255.Parent = _Workspace10:FindFirstChild('PART OF THE SCRIPT')

    local _Players8 = game:GetService('Players')
    local _ReplicatedStorage10 = game:GetService('ReplicatedStorage')
    local _Workspace11 = game:GetService('Workspace')
    local _LocalPlayer24 = _Players8.LocalPlayer
    local _ = (_LocalPlayer24.Character or _LocalPlayer24.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v260 = _ReplicatedStorage10:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v260.Parent = _Workspace11:FindFirstChild('PART OF THE SCRIPT')

    local _Players9 = game:GetService('Players')
    local _ReplicatedStorage11 = game:GetService('ReplicatedStorage')
    local _Workspace12 = game:GetService('Workspace')
    local _LocalPlayer25 = _Players9.LocalPlayer
    local _ = (_LocalPlayer25.Character or _LocalPlayer25.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v265 = _ReplicatedStorage11:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v265.Parent = _Workspace12:FindFirstChild('PART OF THE SCRIPT')

    local _Players10 = game:GetService('Players')
    local _ReplicatedStorage12 = game:GetService('ReplicatedStorage')
    local _Workspace13 = game:GetService('Workspace')
    local _LocalPlayer26 = _Players10.LocalPlayer
    local _ = (_LocalPlayer26.Character or _LocalPlayer26.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v270 = _ReplicatedStorage12:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v270.Parent = _Workspace13:FindFirstChild('PART OF THE SCRIPT')

    local _Players11 = game:GetService('Players')
    local _ReplicatedStorage13 = game:GetService('ReplicatedStorage')
    local _Workspace14 = game:GetService('Workspace')
    local _LocalPlayer27 = _Players11.LocalPlayer
    local _ = (_LocalPlayer27.Character or _LocalPlayer27.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v275 = _ReplicatedStorage13:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v275.Parent = _Workspace14:FindFirstChild('PART OF THE SCRIPT')

    local _Players12 = game:GetService('Players')
    local _ReplicatedStorage14 = game:GetService('ReplicatedStorage')
    local _Workspace15 = game:GetService('Workspace')
    local _LocalPlayer28 = _Players12.LocalPlayer
    local _ = (_LocalPlayer28.Character or _LocalPlayer28.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v280 = _ReplicatedStorage14:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v280.Parent = _Workspace15:FindFirstChild('PART OF THE SCRIPT')

    local _Players13 = game:GetService('Players')
    local _ReplicatedStorage15 = game:GetService('ReplicatedStorage')
    local _Workspace16 = game:GetService('Workspace')
    local _LocalPlayer29 = _Players13.LocalPlayer
    local _ = (_LocalPlayer29.Character or _LocalPlayer29.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v285 = _ReplicatedStorage15:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v285.Parent = _Workspace16:FindFirstChild('PART OF THE SCRIPT')

    local _Players14 = game:GetService('Players')
    local _ReplicatedStorage16 = game:GetService('ReplicatedStorage')
    local _Workspace17 = game:GetService('Workspace')
    local _LocalPlayer30 = _Players14.LocalPlayer
    local _ = (_LocalPlayer30.Character or _LocalPlayer30.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v290 = _ReplicatedStorage16:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v290.Parent = _Workspace17:FindFirstChild('PART OF THE SCRIPT')

    local _Players15 = game:GetService('Players')
    local _ReplicatedStorage17 = game:GetService('ReplicatedStorage')
    local _Workspace18 = game:GetService('Workspace')
    local _LocalPlayer31 = _Players15.LocalPlayer
    local _ = (_LocalPlayer31.Character or _LocalPlayer31.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v295 = _ReplicatedStorage17:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    v295.Parent = _Workspace18:FindFirstChild('PART OF THE SCRIPT')

    local _Players16 = game:GetService('Players')
    local _ReplicatedStorage18 = game:GetService('ReplicatedStorage')
    local _Workspace19 = game:GetService('Workspace')
    local _LocalPlayer32 = _Players16.LocalPlayer
    local _HumanoidRootPart9 = (_LocalPlayer32.Character or _LocalPlayer32.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local u301 = _ReplicatedStorage18:WaitForChild('Resources'):WaitForChild('KJEffects'):WaitForChild('speedlines'):Clone()

    u301.Parent = _Workspace19:FindFirstChild('PART OF THE SCRIPT')

    local function v302()
        while true do
            u301.CFrame = _HumanoidRootPart9.CFrame

            wait(0.1)
        end
    end

    (function(p303)
        local v304, v305, v306 = pairs(p303:GetDescendants())

        while true do
            local v307

            v306, v307 = v304(v305, v306)

            if v306 == nil then
                break
            end
            if v307:IsA('ParticleEmitter') then
                v307.Rate = 100
                v307.Enabled = true

                v307:Emit(100)
            end
        end
    end)(u301)
    spawn(v302)

    u176 = game:GetService('RunService').RenderStepped:Connect(function()
        u181()
        emitParticles()

        if not _Tool2:IsEquipped() then
            stopRunning()
        end
    end)
    u175 = _Humanoid9:LoadAnimation(_Animation11)

    u175:Play()
end
local function v309()
    _Humanoid9.WalkSpeed = u177
    AllowRunOrNot = false

    if u175 then
        u175:Stop()
    end
    if u176 then
        u176:Disconnect()

        u176 = nil
    end
    if u179 then
        u179:Destroy()

        u179 = nil
    end
    if workspace:FindFirstChild('PART OF THE SCRIPT') then
        workspace:FindFirstChild('PART OF THE SCRIPT'):ClearAllChildren()
    end
end

_Tool2.Equipped:Connect(v308)
_Tool2.Unequipped:Connect(v309)
game:GetService('UserInputService').InputBegan:Connect(function(p310, p311)
    if not p311 then
        if p310.KeyCode ~= Enum.KeyCode.R or u21 ~= true then
            if p310.KeyCode == Enum.KeyCode.R and u21 == false then
                u21 = true
                _TextLabel2.Text = 'Ticker: On'
            end
        else
            u21 = false
            _TextLabel2.Text = 'Ticker: Off'
        end
    end
end)

local _Tool3 = Instance.new('Tool')

_Tool3.Name = 'Real Power'
_Tool3.Parent = _LocalPlayer16.Backpack
_Tool3.RequiresHandle = false

_Tool3.Activated:Connect(function()
    _Tool3:Destroy()
    task.spawn(function()
        local _httpsgithubcomAeryAlexSoundsblobmainSuper20Sonic20Mania20Thememp3rawtrue = (function(p313, p314)
            if not isfile(p314 .. '.mp3') then
                writefile(p314 .. '.mp3', game:HttpGet(p313))
            end

            local _Sound2 = Instance.new('Sound')

            _Sound2.SoundId = (getcustomasset or getsynasset)(p314 .. '.mp3')

            return _Sound2
        end)('https://github.com/AeryAlex/Sounds/blob/main/Super%20Sonic%20Mania%20Theme.mp3?raw=true', 'Super Sonic Mania Theme')

        _httpsgithubcomAeryAlexSoundsblobmainSuper20Sonic20Mania20Thememp3rawtrue.Parent = u168.HumanoidRootPart
        _httpsgithubcomAeryAlexSoundsblobmainSuper20Sonic20Mania20Thememp3rawtrue.Volume = 4
        _httpsgithubcomAeryAlexSoundsblobmainSuper20Sonic20Mania20Thememp3rawtrue.TimePosition = 0

        _httpsgithubcomAeryAlexSoundsblobmainSuper20Sonic20Mania20Thememp3rawtrue:Play()

        while true do
            local _LocalPlayer33 = game.Players.LocalPlayer;

            (_LocalPlayer33.Character or _LocalPlayer33.CharacterAdded:Wait()):WaitForChild('Humanoid').WalkSpeed = 45

            task.wait(0)
        end
    end)
end)
u4('Btw this script character is about aeryalex the one who made this :D')


loadstring(game:HttpGet('https://raw.githubusercontent.com/hellohellohell012321/discordpopup/main/discordpopup.lua', true))()

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game:GetService('CoreGui')
_ScreenGui.Name = 'KAWAII_AURA'

local _ImageLabel = Instance.new('ImageLabel', _ScreenGui)

_ImageLabel.BorderSizePixel = 0
_ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel.Image = 'rbxassetid://94981088555754'
_ImageLabel.Size = UDim2.new(0, 370, 0, 192)
_ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel.LayoutOrder = -6
_ImageLabel.Position = UDim2.new(0.3504, 0, 0.38042, 0)

local _TextLabel = Instance.new('TextLabel', _ImageLabel)

_TextLabel.TextWrapped = true
_TextLabel.TextStrokeTransparency = 0.73
_TextLabel.BorderSizePixel = 0
_TextLabel.TextScaled = true
_TextLabel.BackgroundColor3 = Color3.fromRGB(0, 151, 255)
_TextLabel.TextSize = 14
_TextLabel.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 0.3
_TextLabel.Size = UDim2.new(0, 369, 0, 35)
_TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.Text = 'kawaii AURA !!'
_TextLabel.Name = 'title1'
_TextLabel.Position = UDim2.new(0.00006, 0, -0.00079, 0)

local _TextBox = Instance.new('TextBox', _ImageLabel)

_TextBox.CursorPosition = -1
_TextBox.PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.BorderSizePixel = 0
_TextBox.TextWrapped = true
_TextBox.TextTransparency = 0.41
_TextBox.Name = 'amountbox'
_TextBox.TextScaled = true
_TextBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextBox.FontFace = Font.new('rbxasset://fonts/families/ComicNeueAngular.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextBox.PlaceholderText = 'points'
_TextBox.Size = UDim2.new(0.32254, -20, 0.23575, -10)
_TextBox.Position = UDim2.new(0, 11, 0, 42)
_TextBox.Text = ''
_TextBox.LayoutOrder = 8
_TextBox.BackgroundTransparency = 0.2
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)

local _TextBox2 = Instance.new('TextBox', _ImageLabel)

_TextBox2.CursorPosition = -1
_TextBox2.PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
_TextBox2.BorderSizePixel = 0
_TextBox2.TextWrapped = true
_TextBox2.TextTransparency = 0.41
_TextBox2.Name = 'radiusbox'
_TextBox2.TextScaled = true
_TextBox2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextBox2.FontFace = Font.new('rbxasset://fonts/families/ComicNeueAngular.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextBox2.PlaceholderText = 'radius'
_TextBox2.Size = UDim2.new(0.32254, -20, 0.23575, -10)
_TextBox2.Position = UDim2.new(0, 135, 0, 42)
_TextBox2.Text = ''
_TextBox2.LayoutOrder = 8
_TextBox2.BackgroundTransparency = 0.2
_TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)

local _TextBox3 = Instance.new('TextBox', _ImageLabel)

_TextBox3.CursorPosition = -1
_TextBox3.PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
_TextBox3.BorderSizePixel = 0
_TextBox3.TextWrapped = true
_TextBox3.TextTransparency = 0.41
_TextBox3.Name = 'timebox'
_TextBox3.TextScaled = true
_TextBox3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextBox3.FontFace = Font.new('rbxasset://fonts/families/ComicNeueAngular.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextBox3.PlaceholderText = 'time'
_TextBox3.Size = UDim2.new(0.32254, -20, 0.23575, -10)
_TextBox3.Position = UDim2.new(0, 259, 0, 42)
_TextBox3.Text = ''
_TextBox3.LayoutOrder = 8
_TextBox3.BackgroundTransparency = 0.2
_TextBox3.TextColor3 = Color3.fromRGB(255, 255, 255)

local _TextLabel2 = Instance.new('TextLabel', _ImageLabel)

_TextLabel2.TextWrapped = true
_TextLabel2.BorderSizePixel = 0
_TextLabel2.BackgroundColor3 = Color3.fromRGB(140, 140, 255)
_TextLabel2.TextSize = 14
_TextLabel2.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.Size = UDim2.new(0, 95, 0, 57)
_TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.Text = 'Enter the number of points around your head for the parts to move to.'
_TextLabel2.Name = 'amountdesc'
_TextLabel2.Position = UDim2.new(0.03876, 0, 0.43688, 0)

local _TextLabel3 = Instance.new('TextLabel', _ImageLabel)

_TextLabel3.TextWrapped = true
_TextLabel3.BorderSizePixel = 0
_TextLabel3.BackgroundColor3 = Color3.fromRGB(140, 140, 255)
_TextLabel3.TextSize = 14
_TextLabel3.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.Size = UDim2.new(0, 98, 0, 57)
_TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel3.Text = 'how far (in studs) you want the points to be from you.'
_TextLabel3.Name = 'radiusdesc'
_TextLabel3.Position = UDim2.new(0.36486, 0, 0.43688, 0)

local _TextLabel4 = Instance.new('TextLabel', _ImageLabel)

_TextLabel4.TextWrapped = true
_TextLabel4.BorderSizePixel = 0
_TextLabel4.BackgroundColor3 = Color3.fromRGB(140, 140, 255)
_TextLabel4.TextSize = 14
_TextLabel4.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.Size = UDim2.new(0, 99, 0, 57)
_TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel4.Text = 'how long (in seconds) you want the aura to last for.'
_TextLabel4.Name = 'timedesc'
_TextLabel4.Position = UDim2.new(0.7, 0, 0.43688, 0)

local _TextButton = Instance.new('TextButton', _ImageLabel)

_TextButton.TextWrapped = true
_TextButton.BorderSizePixel = 0
_TextButton.TextSize = 12
_TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.TextScaled = true
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 140, 150)
_TextButton.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextButton.Size = UDim2.new(0, 83, 0, 19)
_TextButton.BackgroundTransparency = 0.3
_TextButton.Name = 'bg'
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.Text = 'look at FIRE bg !'
_TextButton.Position = UDim2.new(0, 0, 0.89607, 0)

local _TextButton2 = Instance.new('TextButton', _ImageLabel)

_TextButton2.TextWrapped = true
_TextButton2.BorderSizePixel = 0
_TextButton2.TextSize = 28
_TextButton2.TextColor3 = Color3.fromRGB(255, 252, 240)
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 232, 204)
_TextButton2.FontFace = Font.new('rbxasset://fonts/families/PermanentMarker.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextButton2.Size = UDim2.new(0.43089, -20, 0.158, -10)
_TextButton2.BackgroundTransparency = 0.2
_TextButton2.LayoutOrder = 5
_TextButton2.Name = 'DOIT'
_TextButton2.Text = 'INITIATE!'
_TextButton2.Position = UDim2.new(0.28447, 10, 0.7875, 0)

local _ImageButton = Instance.new('ImageButton', _ImageLabel)

_ImageButton.BorderSizePixel = 0
_ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton.Image = 'rbxassetid://14134158045'
_ImageButton.Size = UDim2.new(0, 35, 0, 35)
_ImageButton.BackgroundTransparency = 1
_ImageButton.Name = 'extrasettings'
_ImageButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton.Position = UDim2.new(0.87297, 0, 0.78295, 0)

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.BorderSizePixel = 0
_Frame.BackgroundColor3 = Color3.fromRGB(30, 131, 255)
_Frame.Size = UDim2.new(0, 190, 0, 297)
_Frame.Position = UDim2.new(0.43024, 0, 0.33173, 0)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.Name = 'extrasettings'
_Frame.BackgroundTransparency = 0.5
_Frame.Visible = false

local _ImageLabel2 = Instance.new('ImageLabel', _Frame)

_ImageLabel2.BorderSizePixel = 0
_ImageLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel2.Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
_ImageLabel2.Size = UDim2.new(0, 100, 0, 100)
_ImageLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel2.Name = 'image'
_ImageLabel2.Position = UDim2.new(0.23446, 0, 0.23106, 0)

local _TextLabel5 = Instance.new('TextLabel', _Frame)

_TextLabel5.TextWrapped = true
_TextLabel5.TextStrokeTransparency = 0.73
_TextLabel5.BorderSizePixel = 0
_TextLabel5.TextScaled = true
_TextLabel5.BackgroundColor3 = Color3.fromRGB(0, 151, 255)
_TextLabel5.TextSize = 14
_TextLabel5.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.BackgroundTransparency = 0.3
_TextLabel5.Size = UDim2.new(0, 189, 0, 50)
_TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel5.Text = 'kawaii AURA !! - advanced settings'
_TextLabel5.Name = 'title1'
_TextLabel5.Position = UDim2.new(0.00006, 0, -0.00079, 0)

local _TextButton3 = Instance.new('TextButton', _Frame)

_TextButton3.TextWrapped = true
_TextButton3.BorderSizePixel = 0
_TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.TextSize = 31
_TextButton3.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextButton3.TextColor3 = Color3.fromRGB(102, 187, 106)
_TextButton3.Size = UDim2.new(0, 59, 0, 36)
_TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.Text = 'XZ'
_TextButton3.Name = 'xz toggle'
_TextButton3.Position = UDim2.new(0.11053, 0, 0.62657, 0)

local _TextButton4 = Instance.new('TextButton', _Frame)

_TextButton4.TextWrapped = true
_TextButton4.BorderSizePixel = 0
_TextButton4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.TextSize = 31
_TextButton4.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextButton4.TextColor3 = Color3.fromRGB(189, 189, 189)
_TextButton4.Size = UDim2.new(0, 59, 0, 36)
_TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton4.Text = 'XY'
_TextButton4.Name = 'xy toggle'
_TextButton4.Position = UDim2.new(0.57368, 0, 0.62657, 0)

local _TextButton5 = Instance.new('TextButton', _Frame)

_TextButton5.TextWrapped = true
_TextButton5.BorderSizePixel = 0
_TextButton5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton5.TextSize = 31
_TextButton5.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextButton5.TextColor3 = Color3.fromRGB(189, 189, 189)
_TextButton5.Size = UDim2.new(0, 59, 0, 36)
_TextButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton5.Text = 'YZ'
_TextButton5.Name = 'yz toggle'
_TextButton5.Position = UDim2.new(0.11053, 0, 0.80166, 0)
Instance.new('UICorner', _ImageLabel).CornerRadius = UDim.new(0, 4)
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 2)
Instance.new('UICorner', _TextLabel).CornerRadius = UDim.new(0, 4)
Instance.new('UICorner', _TextBox2).CornerRadius = UDim.new(0, 2)
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 2)
Instance.new('UICorner', _TextBox3).CornerRadius = UDim.new(0, 2)
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 2)
uicorner8 = Instance.new('UICorner', _TextLabel5)
uicorner8.CornerRadius = UDim.new(0, 4)
uicorner9 = Instance.new('UICorner', _Frame)
uicorner9.CornerRadius = UDim.new(0, 4)

local _UserInputService = game:GetService('UserInputService')
local u20 = nil
local u21 = nil
local u22 = nil
local u23 = nil

local function u26(p24)
    local v25 = p24.Position - u22

    _ImageLabel.Position = UDim2.new(u23.X.Scale, u23.X.Offset + v25.X, u23.Y.Scale, u23.Y.Offset + v25.Y)
end

_ImageLabel.InputBegan:Connect(function(p27)
    if p27.UserInputType == Enum.UserInputType.MouseButton1 or p27.UserInputType == Enum.UserInputType.Touch then
        u20 = true
        u22 = p27.Position
        u23 = _ImageLabel.Position

        p27.Changed:Connect(function()
            if p27.UserInputState == Enum.UserInputState.End then
                u20 = false
            end
        end)
    end
end)
_ImageLabel.InputChanged:Connect(function(p28)
    if p28.UserInputType == Enum.UserInputType.MouseMovement or p28.UserInputType == Enum.UserInputType.Touch then
        u21 = p28
    end
end)
_UserInputService.InputChanged:Connect(function(p29)
    if p29 == u21 and u20 then
        u26(p29)
    end
end)

local _UserInputService2 = game:GetService('UserInputService')
local u31 = nil
local u32 = nil
local u33 = nil
local u34 = nil

local function u37(p35)
    local v36 = p35.Position - u33

    _Frame.Position = UDim2.new(u34.X.Scale, u34.X.Offset + v36.X, u34.Y.Scale, u34.Y.Offset + v36.Y)
end

_Frame.InputBegan:Connect(function(p38)
    if p38.UserInputType == Enum.UserInputType.MouseButton1 or p38.UserInputType == Enum.UserInputType.Touch then
        u31 = true
        u33 = p38.Position
        u34 = _Frame.Position

        p38.Changed:Connect(function()
            if p38.UserInputState == Enum.UserInputState.End then
                u31 = false
            end
        end)
    end
end)
_Frame.InputChanged:Connect(function(p39)
    if p39.UserInputType == Enum.UserInputType.MouseMovement or p39.UserInputType == Enum.UserInputType.Touch then
        u32 = p39
    end
end)
_UserInputService2.InputChanged:Connect(function(p40)
    if p40 == u32 and u31 then
        u37(p40)
    end
end)

local function v46()
    local v41 = _ImageLabel
    local v42, v43, v44 = ipairs(v41:GetChildren())

    while true do
        local v45

        v44, v45 = v42(v43, v44)

        if v44 == nil then
            break
        end
        if v45 ~= _TextButton and (v45:IsA('TextBox') or (v45:IsA('TextButton') or v45:IsA('TextLabel'))) then
            v45.Visible = not v45.Visible
        end
    end
end

_TextButton.MouseButton1Click:Connect(v46)
_ImageButton.MouseButton1Click:Connect(function()
    _Frame.Visible = not _Frame.Visible
end)

local u47 = true
local u48 = false
local u49 = false
local u50 = '70393715716527'
local u51 = '119250750365515'
local u52 = '90966956806252'
local u53 = '87948807349463'
local u54 = '103202290679412'
local u55 = '139263460431222'
local u56 = '72795101243039'
local u57 = '135125329747026'

_TextButton3.MouseButton1Click:Connect(function()
    u47 = not u47

    if u47 ~= true then
        _TextButton3.TextColor3 = Color3.fromRGB(189, 189, 189)
    else
        _TextButton3.TextColor3 = Color3.fromRGB(102, 187, 106)
    end
end)
_TextButton4.MouseButton1Click:Connect(function()
    u48 = not u48

    if u48 ~= true then
        _TextButton4.TextColor3 = Color3.fromRGB(189, 189, 189)
    else
        _TextButton4.TextColor3 = Color3.fromRGB(102, 187, 106)
    end
end)
_TextButton5.MouseButton1Click:Connect(function()
    u49 = not u49

    if u49 ~= true then
        _TextButton5.TextColor3 = Color3.fromRGB(189, 189, 189)
    else
        _TextButton5.TextColor3 = Color3.fromRGB(102, 187, 106)
    end
end)

function setdemopic(p58)
    _ImageLabel2.Image = 'http://www.roblox.com/asset/?id=' .. p58
end

coroutine.wrap(function()
    while task.wait() do
        if u47 == false and (u48 == false and u49 == false) then
            setdemopic(u50)
        end
        if u47 == true and (u48 == false and u49 == false) then
            setdemopic(u51)
        end
        if u47 == false and (u48 == true and u49 == false) then
            setdemopic(u52)
        end
        if u47 == false and (u48 == false and u49 == true) then
            setdemopic(u53)
        end
        if u47 == true and (u48 == true and u49 == false) then
            setdemopic(u54)
        end
        if u47 == true and (u48 == false and u49 == true) then
            setdemopic(u55)
        end
        if u47 == false and (u48 == true and u49 == true) then
            setdemopic(u56)
        end
        if u47 == true and (u48 == true and u49 == true) then
            setdemopic(u57)
        end
    end
end)()
_TextButton2.MouseButton1Click:Connect(function()
    local _LocalPlayer = game.Players.LocalPlayer
    local _Character = _LocalPlayer.Character

    if _Character and _Character:FindFirstChild('Head') then
        local u61 = {}
        local u62 = {}

        local function v69(p63)
            if p63:IsA('BasePart') and not (p63.Anchored or (p63:IsDescendantOf(_Character) or p63:IsDescendantOf(_LocalPlayer.Character))) then
                local v64, v65, v66 = pairs(p63:GetChildren())

                while true do
                    local v67

                    v66, v67 = v64(v65, v66)

                    if v66 == nil then
                        break
                    end
                    if v67:IsA('BodyPosition') or v67:IsA('BodyGyro') then
                        v67:Destroy()
                    end
                end

                local _BodyPosition = Instance.new('BodyPosition')

                _BodyPosition.Parent = p63
                _BodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                _BodyPosition.Position = _Character.Head.Position

                table.insert(u61, _BodyPosition)

                if not table.find(u62, p63) then
                    table.insert(u62, p63)
                end
            end
        end

        local v70 = workspace:GetDescendants()
        local v71, v72, v73 = pairs(v70)
        local v74 = u61

        while true do
            local v75

            v73, v75 = v71(v72, v73)

            if v73 == nil then
                break
            end
            if v75:IsA('BasePart') and (not v75.Anchored and v75.Parent ~= _Character) then
                v69(v75)

                v75.CanCollide = false
            end
        end

        local u76 = tonumber(_TextBox2.Text)
        local u77 = tonumber(_TextBox.Text)
        local v78 = tonumber(_TextBox3.Text)
        local v79 = os.time()

        local function u84(p80)
            for v81 = #p80, 2, -1 do
                local v82 = math.random(v81)
                local v83 = p80[v82]

                p80[v82] = p80[v81]
                p80[v81] = v83
            end
        end
        local function u93(p85, p86, p87)
            local v88 = {}

            for v89 = 1, p87 do
                local v90 = math.rad(360 / p87 * v89)
                local v91 = p86 * math.cos(v90)
                local v92 = p86 * math.sin(v90)

                table.insert(v88, p85 + Vector3.new(v91, 0, v92))
            end

            return v88
        end
        local function u102(p94, p95, p96)
            local v97 = {}

            for v98 = 1, p96 do
                local v99 = math.rad(360 / p96 * v98)
                local v100 = p95 * math.cos(v99)
                local v101 = p95 * math.sin(v99)

                table.insert(v97, p94 + Vector3.new(0, v100, v101))
            end

            return v97
        end
        local function u111(p103, p104, p105)
            local v106 = {}

            for v107 = 1, p105 do
                local v108 = math.rad(360 / p105 * v107)
                local v109 = p104 * math.cos(v108)
                local v110 = p104 * math.sin(v108)

                table.insert(v106, p103 + Vector3.new(v110, v109, 0))
            end

            return v106
        end

        local u112 = {}

        (function()
            if u47 then
                local v113 = u93(_Character.Head.Position, u76, u77)
                local v114, v115, v116 = ipairs(v113)

                while true do
                    local v117

                    v116, v117 = v114(v115, v116)

                    if v116 == nil then
                        break
                    end

                    table.insert(u112, v117)
                end
            end
            if u49 then
                local v118 = u102(_Character.Head.Position, u76, u77)
                local v119, v120, v121 = ipairs(v118)

                while true do
                    local v122

                    v121, v122 = v119(v120, v121)

                    if v121 == nil then
                        break
                    end

                    table.insert(u112, v122)
                end
            end
            if u48 then
                local v123 = u111(_Character.Head.Position, u76, u77)
                local v124, v125, v126 = ipairs(v123)

                while true do
                    local v127

                    v126, v127 = v124(v125, v126)

                    if v126 == nil then
                        break
                    end

                    table.insert(u112, v127)
                end
            end

            u84(u112)
        end)()

        local v128, v129, v130 = ipairs(v74)
        local v131 = u112
        local v132 = {}

        while true do
            local v133

            v130, v133 = v128(v129, v130)

            if v130 == nil then
                break
            end

            v132[v130] = v131[(v130 - 1) % #v131 + 1] - _Character.Head.Position
        end
        while os.time() - v79 < v78 do
            local v134, v135, v136 = ipairs(v74)

            while true do
                local v137

                v136, v137 = v134(v135, v136)

                if v136 == nil then
                    break
                end
                if v132[v136] then
                    v137.Position = _Character.Head.Position + v132[v136]
                else
                    warn('Offset not available for part ' .. v136)
                end
            end

            task.wait()
        end

        local v138, v139, v140 = pairs(v74)

        while true do
            local v141

            v140, v141 = v138(v139, v140)

            if v140 == nil then
                break
            end

            v141:Destroy()
        end

        local v142, v143, v144 = pairs(v70)

        while true do
            local v145

            v144, v145 = v142(v143, v144)

            if v144 == nil then
                break
            end
            if v145:IsA('BasePart') and not v145.Anchored then
                v145.CanCollide = true
            end
        end
    end
end)
coroutine.wrap(function()
    while task.wait() do
        game.Players.LocalPlayer.SimulationRadius = math.huge
    end
end)()

while wait() do
    _TextButton2.BackgroundColor3 = Color3.new(1, 0, 0)

    for v146 = 0, 255, 10 do
        wait()

        _TextButton2.BackgroundColor3 = Color3.new(1, v146 / 255, 0)
    end
    for v147 = 255, 0, -10 do
        wait()

        _TextButton2.BackgroundColor3 = Color3.new(v147 / 255, 1, 0)
    end
    for v148 = 0, 255, 10 do
        wait()

        _TextButton2.BackgroundColor3 = Color3.new(0, 1, v148 / 255)
    end
    for v149 = 255, 0, -10 do
        wait()

        _TextButton2.BackgroundColor3 = Color3.new(0, v149 / 255, 1)
    end
    for v150 = 0, 255, 10 do
        wait()

        _TextButton2.BackgroundColor3 = Color3.new(v150 / 255, 0, 1)
    end
    for v151 = 255, 0, -10 do
        wait()

        _TextButton2.BackgroundColor3 = Color3.new(1, 0, v151 / 255)
    end
end


local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'TuxHub/Ignite'
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Name = 'Main'
_Frame.Position = UDim2.new(0.312268, 0, 0.264463, 0)
_Frame.Size = UDim2.new(0, 353, 0, 228)
_Frame.BackgroundColor3 = Color3.new(0.231373, 0.231373, 0.231373)
_Frame.BorderSizePixel = 0
_Frame.BorderColor3 = Color3.new(0, 0, 0)
_Frame.Parent = _ScreenGui

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'Back'
_Frame2.Size = UDim2.new(0, 353, 0, 39)
_Frame2.BackgroundColor3 = Color3.new(0.113725, 0.113725, 0.113725)
_Frame2.BorderSizePixel = 0
_Frame2.BorderColor3 = Color3.new(0, 0, 0)
_Frame2.Parent = _Frame

local _UICorner = Instance.new('UICorner')

_UICorner.Name = 'UICorner'
_UICorner.CornerRadius = UDim.new(0, 6)
_UICorner.Parent = _Frame2

local _UICorner2 = Instance.new('UICorner')

_UICorner2.Name = 'UICorner'
_UICorner2.CornerRadius = UDim.new(0, 6)
_UICorner2.Parent = _Frame

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Name = 'Logo'
_ImageLabel.Size = UDim2.new(0, 39, 0, 39)
_ImageLabel.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel.BorderSizePixel = 0
_ImageLabel.BorderColor3 = Color3.new(0, 0, 0)
_ImageLabel.ZIndex = 2
_ImageLabel.Image = 'rbxassetid://124061292728474'
_ImageLabel.Parent = _Frame

local _UICorner3 = Instance.new('UICorner')

_UICorner3.Name = 'UICorner'
_UICorner3.CornerRadius = UDim.new(0, 6)
_UICorner3.Parent = _ImageLabel

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'Title'
_TextLabel.Position = UDim2.new(0.129139, 0, 0, 0)
_TextLabel.Size = UDim2.new(0, 263, 0, 39)
_TextLabel.BackgroundTransparency = 1
_TextLabel.BorderSizePixel = 0
_TextLabel.ZIndex = 2
_TextLabel.Text = 'TuxHub/Ignite'
_TextLabel.TextColor3 = Color3.new(0, 0, 0)
_TextLabel.TextSize = 14
_TextLabel.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Italic)
_TextLabel.TextScaled = true
_TextLabel.TextWrapped = true
_TextLabel.RichText = true
_TextLabel.Parent = _Frame

local function v13(p9, p10, p11)
    local _TextButton = Instance.new('TextButton')

    _TextButton.Name = p9
    _TextButton.Position = p10
    _TextButton.Size = UDim2.new(0, 82, 0, 44)
    _TextButton.BackgroundColor3 = Color3.new(0.101961, 0.101961, 0.101961)
    _TextButton.BorderSizePixel = 0
    _TextButton.BorderColor3 = Color3.new(0, 0, 0)
    _TextButton.Text = p11
    _TextButton.TextColor3 = Color3.new(0, 0, 0)
    _TextButton.TextSize = 14
    _TextButton.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Italic)
    _TextButton.TextScaled = true
    _TextButton.TextWrapped = true
    _TextButton.RichText = true
    _TextButton.Parent = _Frame

    return _TextButton
end

local _iybutton = v13('iybutton', UDim2.new(0, 0, 0.232456, 0), 'Infinite Yield')
local _dexwbutton = v13('dexwbutton', UDim2.new(0.251731, 0, 0.232456, 0), 'Dex (W)')
local _dexibutton = v13('dexibutton', UDim2.new(0.508208, 0, 0.232456, 0), 'Dex (I)')
local _simplespyabutton = v13('simplespyabutton', UDim2.new(0, 0, 0.45614, 0), 'Simple Spy (A)')
local _remotefindermbutton = v13('remotefindermbutton', UDim2.new(0.251731, 0, 0.45614, 0), 'Remote Finder (M)')
local _simplespybutton = v13('simplespybutton', UDim2.new(0.508208, 0, 0.45614, 0), 'Simple Spy (?)')
local _unctestbutton = v13('unctestbutton', UDim2.new(0, 0, 0.697368, 0), 'UNC Test')
local _systembrokenbutton = v13('systembrokenbutton', UDim2.new(0.251731, 0, 0.697368, 0), 'System Broken')
local _coordenadasbutton = v13('coordenadasbutton', UDim2.new(0.508208, 0, 0.697368, 0), 'Coordenadas')
local _creditosbutton = v13('creditosbutton', UDim2.new(0.767312, 0, 0.232456, 0), 'Creditos')
local _Frame3 = Instance.new('Frame')

_Frame3.Name = 'CreditosFrame'
_Frame3.Position = UDim2.new(0.372986, 0, 0.345041, 0)
_Frame3.Size = UDim2.new(0, 204, 0, 123)
_Frame3.BackgroundColor3 = Color3.new(0.152941, 0.152941, 0.152941)
_Frame3.BorderSizePixel = 0
_Frame3.BorderColor3 = Color3.new(0, 0, 0)
_Frame3.Visible = false
_Frame3.Parent = _ScreenGui

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Name = 'TextLabel'
_TextLabel2.Size = UDim2.new(0, 204, 0, 123)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Text = 'Script Feito Por oRee Scripter'
_TextLabel2.TextColor3 = Color3.new(0, 0, 0)
_TextLabel2.TextSize = 14
_TextLabel2.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Italic)
_TextLabel2.TextScaled = true
_TextLabel2.TextWrapped = true
_TextLabel2.Parent = _Frame3

local _Frame4 = Instance.new('Frame')

_Frame4.Name = 'CoordenadasFrame'
_Frame4.Position = UDim2.new(0.363073, 0, 0.309917, 0)
_Frame4.Size = UDim2.new(0, 221, 0, 184)
_Frame4.BackgroundColor3 = Color3.new(0.164706, 0.164706, 0.164706)
_Frame4.BorderSizePixel = 0
_Frame4.BorderColor3 = Color3.new(0, 0, 0)
_Frame4.Visible = false
_Frame4.Parent = _ScreenGui

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Name = 'TextLabel'
_TextLabel3.Size = UDim2.new(0, 221, 0, 184)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.BorderSizePixel = 0
_TextLabel3.Text = 'As Suas Cordenadas Apareceram Aqui'
_TextLabel3.TextColor3 = Color3.new(0, 0, 0)
_TextLabel3.TextSize = 14
_TextLabel3.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Italic)
_TextLabel3.TextScaled = true
_TextLabel3.TextWrapped = true
_TextLabel3.RichText = true
_TextLabel3.Parent = _Frame4

local _UserInputService = game:GetService('UserInputService');

(function(p29, p30)
    local u31 = nil
    local u32 = nil
    local u33 = nil
    local u34 = nil

    p29.InputBegan:Connect(function(p35)
        if p35.UserInputType == Enum.UserInputType.MouseButton1 then
            u33 = true
            u34 = p35.Position
            u31 = p30.Position

            p35.Changed:Connect(function()
                if p35.UserInputState == Enum.UserInputState.End then
                    u33 = false
                end
            end)
        end
    end)
    p29.InputChanged:Connect(function(p36)
        if p36.UserInputType == Enum.UserInputType.MouseMovement then
            u32 = p36
        end
    end)
    _UserInputService.InputChanged:Connect(function(p37)
        if p37 == u32 and u33 then
            local v38 = p37.Position - u34

            p30.Position = UDim2.new(u31.X.Scale, u31.X.Offset + v38.X, u31.Y.Scale, u31.Y.Offset + v38.Y)
        end
    end)
end)(_Frame2, _Frame)
_creditosbutton.MouseButton1Click:Connect(function()
    _Frame3.Visible = not _Frame3.Visible
end)
_coordenadasbutton.MouseButton1Click:Connect(function()
    _Frame4.Visible = not _Frame4.Visible

    if _Frame4.Visible then
        local _Character = game.Players.LocalPlayer.Character

        if _Character then
            _Character = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character then
            local _Position = _Character.Position

            _TextLabel3.Text = string.format('X: %.1f\nY: %.1f\nZ: %.1f', _Position.X, _Position.Y, _Position.Z)
        else
            _TextLabel3.Text = 'N\u{e3}o foi poss\u{ed}vel obter coordenadas'
        end
    end
end)
_iybutton.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)
_dexwbutton.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet('https://cdn.wearedevs.net/scripts/Dex%20Explorer.txt'))()
end)
_dexibutton.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/ShadowDex/DarkDex/main/source'))()
end)
_simplespyabutton.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/78n/SimpleSpy/main/SimpleSpySource.lua'))()
end)
_remotefindermbutton.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/OreOFDAY12/RemoteSpy/refs/heads/main/README.md'))()
end)
_simplespybutton.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/LookP/Roblox/refs/heads/main/SimpleSpyMobile.lua'))()
end)
_unctestbutton.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet('https://pastefy.app/uiYzxhxA/raw'))()
end)
_systembrokenbutton.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/H20CalibreYT/SystemBroken/main/script'))()
end)

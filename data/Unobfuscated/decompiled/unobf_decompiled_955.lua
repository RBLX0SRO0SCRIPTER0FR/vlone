
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _ImageLabel = Instance.new('ImageLabel')
local _TextLabel = Instance.new('TextLabel')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')
local _TextButton3 = Instance.new('TextButton')
local _TextButton4 = Instance.new('TextButton')
local _TextButton5 = Instance.new('TextButton')
local _TextButton6 = Instance.new('TextButton')
local _TextButton7 = Instance.new('TextButton')
local _TextButton8 = Instance.new('TextButton')
local _TextButton9 = Instance.new('TextButton')
local _TextButton10 = Instance.new('TextButton')
local _TextButton11 = Instance.new('TextButton')
local _TextButton12 = Instance.new('TextButton')
local _TextButton13 = Instance.new('TextButton')
local _Lighting = game.Lighting
local v19, v20, v21 = pairs(_Lighting:GetChildren())

while true do
    local v22

    v21, v22 = v19(v20, v21)

    if v21 == nil then
        break
    end

    v22:Destroy()
end

Instance.new('Sky', _Lighting)

_ScreenGui.Name = 'skybox'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.ResetOnSpawn = false
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.143703699, 0, 0.417892158, 0)
_Frame.Size = UDim2.new(0, 518, 0, 250)
_Frame.Transparency = 1
_ImageLabel.Parent = _Frame
_ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel.BorderSizePixel = 0
_ImageLabel.Size = UDim2.new(0, 518, 0, 250)
_ImageLabel.Image = 'http://www.roblox.com/asset/?id=2674896959'
_ImageLabel.Active = true
_ImageLabel.Draggable = true
_TextLabel.Parent = _ImageLabel
_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.BorderSizePixel = 0
_TextLabel.Size = UDim2.new(0, 518, 0, 31)
_TextLabel.Font = Enum.Font.Creepster
_TextLabel.Text = 'SKYBOX CHANGER - GLIDE'
_TextLabel.TextColor3 = Color3.fromRGB(125, 32, 255)
_TextLabel.TextScaled = true
_TextLabel.TextSize = 14
_TextLabel.TextWrapped = true
_TextButton.Name = 'Galaxy'
_TextButton.Parent = _ImageLabel
_TextButton.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.0521235503, 0, 0.167999998, 0)
_TextButton.Size = UDim2.new(0, 61, 0, 50)
_TextButton.Font = Enum.Font.FredokaOne
_TextButton.Text = 'Galaxy'
_TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.TextScaled = true
_TextButton.TextSize = 14
_TextButton.TextWrapped = true

_TextButton.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = 'rbxasset://sky/moon.jpg'
    game.Lighting.Sky.SkyboxBk = 'http://www.roblox.com/asset/?id=8281967337'
    game.Lighting.Sky.SkyboxDn = 'http://www.roblox.com/asset/?id=8281965272'
    game.Lighting.Sky.SkyboxFt = 'http://www.roblox.com/asset/?id=8281970368'
    game.Lighting.Sky.SkyboxLf = 'http://www.roblox.com/asset/?id=8281960984'
    game.Lighting.Sky.SkyboxRt = 'http://www.roblox.com/asset/?id=8281969769'
    game.Lighting.Sky.SkyboxUp = 'http://www.roblox.com/asset/?id=8281961896'
    game.Lighting.Sky.StarCount = 3000
    game.Lighting.Sky.SunAngularSize = 21
    game.Lighting.Sky.SunTextureId = 'rbxasset://sky/sun.jpg'
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton2.Name = 'CatGirl'
_TextButton2.Parent = _ImageLabel
_TextButton2.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.206563711, 0, 0.167999998, 0)
_TextButton2.Size = UDim2.new(0, 61, 0, 50)
_TextButton2.Font = Enum.Font.FredokaOne
_TextButton2.Text = 'Cat'
_TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.TextScaled = true
_TextButton2.TextSize = 14
_TextButton2.TextWrapped = true

_TextButton2.MouseButton1Down:connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = 'rbxasset://sky/moon.jpg'
    game.Lighting.Sky.SkyboxBk = 'rbxassetid://10924319027'
    game.Lighting.Sky.SkyboxDn = 'rbxassetid://10924319027'
    game.Lighting.Sky.SkyboxFt = 'rbxassetid://10924319027'
    game.Lighting.Sky.SkyboxLf = 'rbxassetid://10924319027'
    game.Lighting.Sky.SkyboxRt = 'rbxassetid://10924319027'
    game.Lighting.Sky.SkyboxUp = 'rbxassetid://10924319027'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 21
    game.Lighting.Sky.SunTextureId = 'rbxasset://sky/sun.jpg'
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton3.Name = 'Pink'
_TextButton3.Parent = _ImageLabel
_TextButton3.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.BorderSizePixel = 0
_TextButton3.Position = UDim2.new(0.359073371, 0, 0.167999998, 0)
_TextButton3.Size = UDim2.new(0, 61, 0, 50)
_TextButton3.Font = Enum.Font.FredokaOne
_TextButton3.Text = 'Pink'
_TextButton3.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.TextScaled = true
_TextButton3.TextSize = 14
_TextButton3.TextWrapped = true

_TextButton3.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = 'rbxasset://sky/moon.jpg'
    game.Lighting.Sky.SkyboxBk = 'http://www.roblox.com/asset/?id=271042516'
    game.Lighting.Sky.SkyboxDn = 'http://www.roblox.com/asset/?id=271077243'
    game.Lighting.Sky.SkyboxFt = 'http://www.roblox.com/asset/?id=271042556'
    game.Lighting.Sky.SkyboxLf = 'http://www.roblox.com/asset/?id=271042310'
    game.Lighting.Sky.SkyboxRt = 'http://www.roblox.com/asset/?id=271042467'
    game.Lighting.Sky.SkyboxUp = 'http://www.roblox.com/asset/?id=271077958'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 21
    game.Lighting.Sky.SunTextureId = 'rbxasset://sky/sun.jpg'
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton4.Name = 'Blue'
_TextButton4.Parent = _ImageLabel
_TextButton4.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton4.BorderSizePixel = 0
_TextButton4.Position = UDim2.new(0.359073371, 0, 0.483999997, 0)
_TextButton4.Size = UDim2.new(0, 61, 0, 50)
_TextButton4.Font = Enum.Font.FredokaOne
_TextButton4.Text = 'Blue'
_TextButton4.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton4.TextScaled = true
_TextButton4.TextSize = 14
_TextButton4.TextWrapped = true

_TextButton4.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = ''
    game.Lighting.Sky.SkyboxBk = 'rbxassetid://8293685676'
    game.Lighting.Sky.SkyboxDn = 'rbxassetid://8293685676'
    game.Lighting.Sky.SkyboxFt = 'rbxassetid://8293685676'
    game.Lighting.Sky.SkyboxLf = 'rbxassetid://8293685676'
    game.Lighting.Sky.SkyboxRt = 'rbxassetid://8293685676'
    game.Lighting.Sky.SkyboxUp = 'rbxassetid://8293685676'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 21
    game.Lighting.Sky.SunTextureId = ''
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton5.Name = 'Clody emo'
_TextButton5.Parent = _ImageLabel
_TextButton5.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton5.BorderSizePixel = 0
_TextButton5.Position = UDim2.new(0.523166001, 0, 0.167999998, 0)
_TextButton5.Size = UDim2.new(0, 61, 0, 50)
_TextButton5.Font = Enum.Font.FredokaOne
_TextButton5.Text = 'Cloudy Emo'
_TextButton5.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton5.TextScaled = true
_TextButton5.TextSize = 14
_TextButton5.TextWrapped = true

_TextButton5.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = ''
    game.Lighting.Sky.SkyboxBk = 'http://www.roblox.com/asset/?id=4495864450'
    game.Lighting.Sky.SkyboxDn = 'http://www.roblox.com/asset/?id=4495864887'
    game.Lighting.Sky.SkyboxFt = 'http://www.roblox.com/asset/?id=4495865458'
    game.Lighting.Sky.SkyboxLf = 'http://www.roblox.com/asset/?id=4495866035'
    game.Lighting.Sky.SkyboxRt = 'http://www.roblox.com/asset/?id=4495866584'
    game.Lighting.Sky.SkyboxUp = 'http://www.roblox.com/asset/?id=4495867486'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 1
    game.Lighting.Sky.SunTextureId = ''
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton6.Name = 'Purple'
_TextButton6.Parent = _ImageLabel
_TextButton6.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton6.BorderSizePixel = 0
_TextButton6.Position = UDim2.new(0.0521235503, 0, 0.483999997, 0)
_TextButton6.Size = UDim2.new(0, 61, 0, 50)
_TextButton6.Font = Enum.Font.FredokaOne
_TextButton6.Text = 'Purple'
_TextButton6.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton6.TextScaled = true
_TextButton6.TextSize = 14
_TextButton6.TextWrapped = true

_TextButton6.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = ''
    game.Lighting.Sky.SkyboxBk = 'http://www.roblox.com/asset/?id=163143622'
    game.Lighting.Sky.SkyboxDn = 'http://www.roblox.com/asset/?id=163143622'
    game.Lighting.Sky.SkyboxFt = 'http://www.roblox.com/asset/?id=163143622'
    game.Lighting.Sky.SkyboxLf = 'http://www.roblox.com/asset/?id=163143622'
    game.Lighting.Sky.SkyboxRt = 'http://www.roblox.com/asset/?id=163143622'
    game.Lighting.Sky.SkyboxUp = 'http://www.roblox.com/asset/?id=163143622'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 20
    game.Lighting.Sky.SunTextureId = ''
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton7.Name = 'Spongebob'
_TextButton7.Parent = _ImageLabel
_TextButton7.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton7.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton7.BorderSizePixel = 0
_TextButton7.Position = UDim2.new(0.681467175, 0, 0.167999998, 0)
_TextButton7.Size = UDim2.new(0, 61, 0, 50)
_TextButton7.Font = Enum.Font.FredokaOne
_TextButton7.Text = 'Sponge Bob'
_TextButton7.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton7.TextScaled = true
_TextButton7.TextSize = 10
_TextButton7.TextWrapped = true

_TextButton7.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = ''
    game.Lighting.Sky.SkyboxBk = 'http://www.roblox.com/asset/?id=7633178166'
    game.Lighting.Sky.SkyboxDn = 'http://www.roblox.com/asset/?id=7633178166'
    game.Lighting.Sky.SkyboxFt = 'http://www.roblox.com/asset/?id=7633178166'
    game.Lighting.Sky.SkyboxLf = 'http://www.roblox.com/asset/?id=7633178166'
    game.Lighting.Sky.SkyboxRt = 'http://www.roblox.com/asset/?id=7633178166'
    game.Lighting.Sky.SkyboxUp = 'http://www.roblox.com/asset/?id=7633178166'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 20
    game.Lighting.Sky.SunTextureId = ''
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton8.Name = 'Red'
_TextButton8.Parent = _ImageLabel
_TextButton8.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton8.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton8.BorderSizePixel = 0
_TextButton8.Position = UDim2.new(0.206563711, 0, 0.483999997, 0)
_TextButton8.Size = UDim2.new(0, 61, 0, 50)
_TextButton8.Font = Enum.Font.FredokaOne
_TextButton8.Text = 'Red'
_TextButton8.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton8.TextScaled = true
_TextButton8.TextSize = 14
_TextButton8.TextWrapped = true

_TextButton8.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = ''
    game.Lighting.Sky.SkyboxBk = 'rbxassetid://879897574'
    game.Lighting.Sky.SkyboxDn = 'rbxassetid://879897574'
    game.Lighting.Sky.SkyboxFt = 'rbxassetid://879897574'
    game.Lighting.Sky.SkyboxLf = 'rbxassetid://879897574'
    game.Lighting.Sky.SkyboxRt = 'rbxassetid://879897574'
    game.Lighting.Sky.SkyboxUp = 'rbxassetid://879897574'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 20
    game.Lighting.Sky.SunTextureId = ''
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton9.Name = 'baby'
_TextButton9.Parent = _ImageLabel
_TextButton9.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton9.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton9.BorderSizePixel = 0
_TextButton9.Position = UDim2.new(0.521235526, 0, 0.167999998, 0)
_TextButton9.Size = UDim2.new(0, 61, 0, 50)
_TextButton9.Font = Enum.Font.FredokaOne
_TextButton9.Text = 'Black Baby'
_TextButton9.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton9.TextScaled = true
_TextButton9.TextSize = 14
_TextButton9.TextWrapped = true

_TextButton9.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = ''
    game.Lighting.Sky.SkyboxBk = 'http://www.roblox.com/asset/?id=14371573'
    game.Lighting.Sky.SkyboxDn = 'http://www.roblox.com/asset/?id=14371573'
    game.Lighting.Sky.SkyboxFt = 'http://www.roblox.com/asset/?id=14371573'
    game.Lighting.Sky.SkyboxLf = 'http://www.roblox.com/asset/?id=14371573'
    game.Lighting.Sky.SkyboxRt = 'http://www.roblox.com/asset/?id=14371573'
    game.Lighting.Sky.SkyboxUp = 'http://www.roblox.com/asset/?id=14371573'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 20
    game.Lighting.Sky.SunTextureId = ''
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton10.Name = 'Money'
_TextButton10.Parent = _ImageLabel
_TextButton10.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton10.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton10.BorderSizePixel = 0
_TextButton10.Position = UDim2.new(0.84362936, 0, 0.167999998, 0)
_TextButton10.Size = UDim2.new(0, 61, 0, 50)
_TextButton10.Font = Enum.Font.FredokaOne
_TextButton10.Text = 'Planet'
_TextButton10.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton10.TextScaled = true
_TextButton10.TextSize = 14
_TextButton10.TextWrapped = true

_TextButton10.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = ''
    game.Lighting.Sky.SkyboxBk = 'http://www.roblox.com/asset/?id=166509999'
    game.Lighting.Sky.SkyboxDn = 'http://www.roblox.com/asset/?id=166510057'
    game.Lighting.Sky.SkyboxFt = 'http://www.roblox.com/asset/?id=166510116'
    game.Lighting.Sky.SkyboxLf = 'http://www.roblox.com/asset/?id=166510092'
    game.Lighting.Sky.SkyboxRt = 'http://www.roblox.com/asset/?id=166510131'
    game.Lighting.Sky.SkyboxUp = 'http://www.roblox.com/asset/?id=166510114'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 20
    game.Lighting.Sky.SunTextureId = ''
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton11.Name = 'Rainbow'
_TextButton11.Parent = _ImageLabel
_TextButton11.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton11.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton11.BorderSizePixel = 0
_TextButton11.Position = UDim2.new(0.521235526, 0, 0.483999997, 0)
_TextButton11.Size = UDim2.new(0, 61, 0, 50)
_TextButton11.Font = Enum.Font.FredokaOne
_TextButton11.Text = 'Rainbow'
_TextButton11.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton11.TextScaled = true
_TextButton11.TextSize = 14
_TextButton11.TextWrapped = true

_TextButton11.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = ''
    game.Lighting.Sky.SkyboxBk = 'rbxassetid://12877085497'
    game.Lighting.Sky.SkyboxDn = 'rbxassetid://12877086914'
    game.Lighting.Sky.SkyboxFt = 'rbxassetid://12877085497'
    game.Lighting.Sky.SkyboxLf = 'rbxassetid://12877085497'
    game.Lighting.Sky.SkyboxRt = 'rbxassetid://12877085497'
    game.Lighting.Sky.SkyboxUp = 'rbxassetid://12877083856'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 20
    game.Lighting.Sky.SunTextureId = ''
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton12.Name = 'x'
_TextButton12.Parent = _ImageLabel
_TextButton12.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton12.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton12.BorderSizePixel = 0
_TextButton12.Position = UDim2.new(0.681467175, 0, 0.483999997, 0)
_TextButton12.Size = UDim2.new(0, 61, 0, 50)
_TextButton12.Font = Enum.Font.FredokaOne
_TextButton12.Text = 'Hamster'
_TextButton12.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton12.TextScaled = true
_TextButton12.TextSize = 10
_TextButton12.TextWrapped = true

_TextButton12.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = ''
    game.Lighting.Sky.SkyboxBk = 'http://www.roblox.com/asset/?id=6427557098'
    game.Lighting.Sky.SkyboxDn = 'http://www.roblox.com/asset/?id=6427557098'
    game.Lighting.Sky.SkyboxFt = 'http://www.roblox.com/asset/?id=6427557098'
    game.Lighting.Sky.SkyboxLf = 'http://www.roblox.com/asset/?id=6427557098'
    game.Lighting.Sky.SkyboxRt = 'http://www.roblox.com/asset/?id=6427557098'
    game.Lighting.Sky.SkyboxUp = 'http://www.roblox.com/asset/?id=6427557098'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 20
    game.Lighting.Sky.SunTextureId = ''
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

_TextButton13.Name = 'realistic'
_TextButton13.Parent = _ImageLabel
_TextButton13.BackgroundColor3 = Color3.fromRGB(107, 51, 172)
_TextButton13.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton13.BorderSizePixel = 0
_TextButton13.Position = UDim2.new(0.84362936, 0, 0.483999997, 0)
_TextButton13.Size = UDim2.new(0, 61, 0, 50)
_TextButton13.Font = Enum.Font.FredokaOne
_TextButton13.Text = 'realistic'
_TextButton13.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton13.TextScaled = true
_TextButton13.TextSize = 14
_TextButton13.TextWrapped = true

_TextButton13.MouseButton1Down:Connect(function()
    game.Lighting.Sky.CelestialBodiesShown = false
    game.Lighting.Sky.MoonAngularSize = 11
    game.Lighting.Sky.MoonTextureId = ''
    game.Lighting.Sky.SkyboxBk = 'https://assetgame.roblox.com/asset/?id=13820707896&assetName=nx'
    game.Lighting.Sky.SkyboxDn = 'https://assetgame.roblox.com/asset/?id=13820697955&assetName=ny'
    game.Lighting.Sky.SkyboxFt = 'https://assetgame.roblox.com/asset/?id=13820655529&assetName=px'
    game.Lighting.Sky.SkyboxLf = 'https://assetgame.roblox.com/asset/?id=13820688120&assetName=nz'
    game.Lighting.Sky.SkyboxRt = 'https://assetgame.roblox.com/asset/?id=13820662976&assetName=pz'
    game.Lighting.Sky.SkyboxUp = 'https://assetgame.roblox.com/asset/?id=13820678104&assetName=py'
    game.Lighting.Sky.StarCount = 0
    game.Lighting.Sky.SunAngularSize = 20
    game.Lighting.Sky.SunTextureId = ''
    game.Lighting.Sky.Archivable = true
    game.Lighting.Sky.Name = 'Sky'
    game.Lighting.Sky.Parent = 'Lighting'
end)

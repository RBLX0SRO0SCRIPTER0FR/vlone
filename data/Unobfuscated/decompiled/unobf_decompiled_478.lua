
print('Index lock button for mobile by sh4k4r6o')

local _PlayerGui = game.Players.LocalPlayer:WaitForChild('PlayerGui')
local u2 = nil

local function v5()
    local _ScreenGui = _PlayerGui:FindFirstChild('ScreenGui')

    if not _ScreenGui then
        _ScreenGui = Instance.new('ScreenGui')
        _ScreenGui.Name = 'ScreenGui'
        _ScreenGui.ResetOnSpawn = false
        _ScreenGui.Parent = _PlayerGui
    end
    if not _ScreenGui:FindFirstChild('Indexlol') then
        local _ImageButton = Instance.new('ImageButton')

        _ImageButton.Name = 'Indexlol'
        _ImageButton.Size = getgenv().Indexlol.Size
        _ImageButton.Position = u2 or UDim2.new(0.25, -50, 0.25, -25)
        _ImageButton.BackgroundTransparency = 1
        _ImageButton.Image = getgenv().Indexlol.Image
        _ImageButton.Active = true
        _ImageButton.Draggable = true
        _ImageButton.Parent = _ScreenGui

        _ImageButton.MouseButton1Click:Connect(function()
            game:GetService('VirtualInputManager'):SendKeyEvent(true, getgenv().Indexlol.KeyCode, false, game)
        end)
    end
end

(function()
    local _ScreenGui2 = _PlayerGui:FindFirstChild('ScreenGui')
    local v7 = _ScreenGui2 and _ScreenGui2:FindFirstChild('Indexlol')

    if v7 then
        u2 = v7.Position
    end
end)()
v5()

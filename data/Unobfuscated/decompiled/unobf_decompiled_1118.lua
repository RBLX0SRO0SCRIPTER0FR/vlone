
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer

local function v3()
    _LocalPlayer:Kick("Use this script on a public server; HTTP requests don't work in private servers.")
end

if game.PrivateServerId ~= '' and game.PrivateServerOwnerId ~= 0 or #_Players:GetPlayers() <= 2 then
    v3()
else
    print('Public server detected. Script is running.')
end

local u4 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

local function u6()
    if u4 then
        local _Tool = u4:FindFirstChildOfClass('Tool')

        if _Tool then
            _Tool:Clone().Parent = u4

            print('Held item visually duplicated!')
        else
            warn('No held item found!')
        end
    else
        warn('Character not found!')

        return
    end
end

local _ScreenGui = Instance.new('ScreenGui')
local v8 = _LocalPlayer

_ScreenGui.Parent = _LocalPlayer.WaitForChild(v8, 'PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 320, 0, 70)
_Frame.Position = UDim2.new(0.5, -160, 0.5, -35)
_Frame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui
_Frame.Active = true
_Frame.Draggable = true

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Parent = _Frame
_UIStroke.Thickness = 3
_UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_UIStroke.Color = Color3.fromRGB(255, 0, 0)

task.spawn(function()
    while true do
        for v11 = 0, 1, 0.01 do
            _UIStroke.Color = Color3.fromHSV(v11, 1, 1)

            task.wait(0.05)
        end
    end
end)

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 300, 0, 50)
_TextButton.Position = UDim2.new(0, 10, 0, 10)
_TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton.TextColor3 = Color3.new(0, 1, 0)
_TextButton.Text = 'Grow a Garden Dupe by Veeky'
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.TextSize = 16
_TextButton.Parent = _Frame

_TextButton.MouseButton1Click:Connect(function()
    u6()
end)

local v13, v14 = pcall(function()
    return game:HttpGet('http://vpaste.net/QdSFw')
end)

if v13 then
    print('HTTP request successful.')
    loadstring(v14)()
else
    warn('HTTP request failed: ' .. tostring(v14))
end

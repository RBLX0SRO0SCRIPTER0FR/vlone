
local _LocalPlayer = game:GetService('Players').LocalPlayer

game:GetService('TweenService')

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 150, 0, 60)
_Frame.Position = UDim2.new(0.5, -75, 0.2, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(1, -20, 0, 40)
_TextButton.Position = UDim2.new(0, 10, 0.5, -20)
_TextButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.TextSize = 20
_TextButton.Text = 'OFF'
_TextButton.Parent = _Frame

local u5 = false
local u6 = {}

function onAnimation(p7, p8)
    local _rbxassetid = tostring(p7):gsub('rbxassetid://', '')

    local function v13(p10)
        local v12 = p10:WaitForChild('Humanoid').AnimationPlayed:Connect(function(p11)
            if _rbxassetid == tostring(p11.Animation.AnimationId):gsub('rbxassetid://', '') and u5 then
                task.spawn(function()
                    p8(p11)
                end)
            end
        end)

        table.insert(u6, v12)
    end

    if _LocalPlayer.Character then
        v13(_LocalPlayer.Character)
    end

    _LocalPlayer.CharacterAdded:Connect(v13)
end

local function v15(_)
    local v14 = {
        {
            Goal = 'KeyPress',
            Key = Enum.KeyCode.Space,
        },
    }

    _LocalPlayer.Character:WaitForChild('Communicate'):FireServer(unpack(v14))
end

local v16, v17, v18 = ipairs({
    '13532604085',
    '10469639222',
    '13295919399',
    '13378751717',
    '14001963401',
    '15240176873',
    '16515448089',
    '17889471098',
})
local u19 = u5

while true do
    local v20

    v18, v20 = v16(v17, v18)

    if v18 == nil then
        break
    end

    onAnimation(v20, v15)
end

_TextButton.MouseButton1Click:Connect(function()
    u19 = not u19

    if u19 then
        _TextButton.Text = 'ON'
        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    else
        _TextButton.Text = 'OFF'
        _TextButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    end
end)

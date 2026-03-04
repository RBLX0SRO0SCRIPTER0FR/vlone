
local u1 = {
    Image = '',
    Mode = 'Randomize',
    IsDrawing = false,
    Size = 1,
    Brush = 'Normal',
}
local _Players = game:GetService('Players')
local _HttpService = game:GetService('HttpService')
local _StarterGui = game:GetService('StarterGui')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _MainGui = _Players.LocalPlayer.PlayerGui.MainGui
local u7 = identifyexecutor()
local u8 = {
    'Normal',
    'Star',
    'Circle',
    'Diamond',
    'Moon',
    'Asterisk',
    'Stripes',
    'Plus',
    'Triangle',
    'Water',
    'Chain',
    'Heart',
    'Checkerboard',
    'Hexagon',
    'Spray Paint',
    'Sticker',
    'Random',
}

function GetGrid()
    return _MainGui:FindFirstChild('PaintFrame'):FindFirstChild('Grid') or _MainGui:FindFirstChild('PaintFrame'):FindFirstChild('GridHolder'):FindFirstChild('Grid')
end
function SendNotify(p9, p10)
    _StarterGui:SetCore('SendNotification', {
        Title = p9,
        Text = p10,
    })
end

local u11 = GetGrid()

function Fetch(p12)
    local v13, v14 = pcall(function()
        return game:HttpGet(string.format('https://esohasl.onrender.com/?url=%s&executor=%s', p12, string.gsub(u7, '%s+', '')))
    end)

    if v13 then
        return _HttpService:JSONDecode(v14)
    end
    if string.find(v14, '422') then
        SendNotify('Invalid URL', 'Image url must begin with https. Join discord.gg/HjKDVu2rAH to get help.')
    elseif string.find(v14, '400') then
        SendNotify('Error.', 'An error occurred while processing the image. Report to discord.gg/HjKDVu2rAH')
    end

    return false
end
function Import(p15)
    if u1.IsDrawing then
        return
    else
        local v16 = Fetch(p15)

        if v16 then
            if not u11 then
                u11 = GetGrid()
            end

            u1.IsDrawing = true

            local v17 = {}

            for v18 = 1, #v16 do
                local v19

                if u1.Mode ~= 'Randomize' then
                    v19 = v18
                else
                    v19 = math.random(#v16)

                    while v17[v19] do
                        v19 = math.random(#v16)
                    end

                    v17[v19] = true
                end

                local v20 = v16[v19]
                local v21 = v20[1]
                local v22 = v20[2]
                local v23 = v20[3]

                if u1.Brush ~= 'Normal' then
                    local v24

                    if u1.Brush ~= 'Random' then
                        v24 = _ReplicatedStorage.Brushes[u1.Brush]:Clone()
                    else
                        v24 = _ReplicatedStorage.Brushes[u8[math.random(2, 16)] ]:Clone()
                    end

                    v24.ImageColor3 = Color3.fromRGB(v21, v22, v23)
                    v24.Size = UDim2.new(u1.Size, 0, u1.Size, 0)
                    v24.Parent = u11[tostring(v19)]
                else
                    u11[tostring(v19)].BackgroundColor3 = Color3.fromRGB(v21, v22, v23)
                end

                task.wait(0.375)
            end

            u1.IsDrawing = false
        end
    end
end

local _StarvingArts = loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wally2', true))():CreateWindow('Starving Arts')

_StarvingArts:Section('esohasl.vercel.app')
_StarvingArts:Button('Draw', function()
    task.spawn(function()
        Import(u1.Image)
    end)
end)
_StarvingArts:Box('Image URL', {}, function(p26)
    task.spawn(function()
        u1.Image = p26
    end)
end)
_StarvingArts:Dropdown('Draw Mode', {
    list = {
        'Randomize',
        'By Step',
    },
}, function(p27)
    task.spawn(function()
        u1.Mode = p27
    end)
end)
_StarvingArts:Dropdown('Brushes', {list = u8}, function(p28)
    task.spawn(function()
        u1.Brush = p28
    end)
end)
_StarvingArts:Slider('Brush Size', {
    min = 1,
    max = 5,
}, function(p29)
    task.spawn(function()
        u1.Size = p29
    end)
end)
_StarvingArts:Section('Wait few min before submit')
_StarvingArts:Button('YouTube: EsohaSL', function()
    task.spawn(function()
        if setclipboard then
            setclipboard('https://www.youtube.com/@esohasl')
        end
    end)
end)

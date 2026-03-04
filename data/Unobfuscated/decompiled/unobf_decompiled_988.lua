
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'WARNING DONT PUT NSFW',
    Text = 'IF U PUT NSFW = POISON BANNED (you cant play roblox)',
})
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'REQUIRED',
    Text = 'Must have scaling and painting tools',
})
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Credits',
    Text = 'ORGINAL LOADER BY PEZ ON V3RMILLION (i made it into a gui)',
})
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'WARNING DONT PUT NSFW',
    Text = 'IF U PUT NSFW = POISON BANNED (you cant play roblox)',
})
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'REQUIRED',
    Text = 'Must have scaling and painting tools',
})
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Credits',
    Text = 'ORGINAL LOADER BY PEZ ON V3RMILLION (i made it into a gui)',
})
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'WARNING DONT PUT NSFW',
    Text = 'IF U PUT NSFW = POISON BANNED (you cant play roblox)',
})
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'REQUIRED',
    Text = 'Must have scaling and painting tools',
})
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Credits',
    Text = 'ORGINAL LOADER BY PEZ ON V3RMILLION (i made it into a gui)',
})

local _ImageLoader = loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wall%20v3'))():CreateWindow('P|ayer Hub BABFT'):CreateFolder('Image Loader')

_ImageLoader:Label('Works with PNGs only and 30% of the time', {
    TextSize = 12,
    TextColor = Color3.fromRGB(255, 255, 255),
    BgColor = Color3.fromRGB(69, 69, 69),
})
_ImageLoader:Label('You should lag for a few seconds', {
    TextSize = 12,
    TextColor = Color3.fromRGB(255, 255, 255),
    BgColor = Color3.fromRGB(69, 69, 69),
})

local u2 = nil

_ImageLoader:Box('Image Link', 'string', function(p3)
    u2 = p3
end)

local u4 = 9

_ImageLoader:Slider('Scaled down rate', {
    min = 1,
    max = 25,
    precise = true,
}, function(p5)
    u4 = p5
end)

local u6 = 0

_ImageLoader:Slider('Speed of placements', {
    min = 0,
    max = 1,
    precise = true,
}, function(p7)
    u6 = p7
end)

local u8 = 'Task Wait'

_ImageLoader:Dropdown('Build Speed Type', {
    'Wait',
    'Task Wait',
    'Render Step',
    'Heart Beat',
    'None',
}, true, function(p9)
    u8 = p9
end)
_ImageLoader:Label('put PlasticBlock as a default', {
    TextSize = 12,
    TextColor = Color3.fromRGB(255, 255, 255),
    BgColor = Color3.fromRGB(69, 69, 69),
})

local u10 = 'PlasticBlock'

_ImageLoader:Dropdown('Block To Use', {
    'PlasticBlock',
    'GoldBlock',
    'WoodBlock',
    'GlassBlock',
    'BouncyBlock',
    'FabricBlock',
    'ConcreteBlock',
    'CoalBlock',
    'CaneBlock',
    'BrickBlock',
    'SmoothWoodBlock',
    'GrassBlock',
    'IceBlock',
    'MarbleBlock',
    'MetalBlock',
    'NeonBlock',
    'ObsidianBlock',
    'ToyBlock',
    'RustedBlock',
    'SandBlock',
    'StoneBlock',
    'TitaniumBlock',
}, true, function(p11)
    u10 = p11
end)
_ImageLoader:Button('Print', function()
    local v12 = u2
    local v13 = u4
    local u14 = u10

    _G.Generating = true

    local u15 = Color3.new(1, 0, 0)

    function colorPart(p16, _, _)
        if _G.Generating == true then
            local v17 = {}
            local v18 = {
                {p16, u15},
            }

            v17[1] = v18

            game:GetService('Players'):WaitForChild(game.Players.LocalPlayer.Name):WaitForChild('Backpack'):WaitForChild('PaintingTool'):WaitForChild('RF'):InvokeServer(unpack(v17))

            local v19 = {
                p16,
                Vector3.new(0.5, 0.5, 0.5),
                p16.PPart.CFrame,
            }

            game:GetService('Players'):WaitForChild(game.Players.LocalPlayer.Name):WaitForChild('Backpack'):FindFirstChild('ScalingTool'):WaitForChild('RF'):InvokeServer(unpack(v19))
        end
    end

    workspace:WaitForChild('ClearAllPlayersBoatParts'):FireServer()

    local u20 = tonumber(game:GetService('Players').LocalPlayer.PlayerGui.BuildGui.InventoryFrame.ScrollingFrame.BlocksFrame[u14].AmountText.Text)

    function createPart(p21)
        local v22 = {
            u14,
            u20,
            nil,
            p21,
            true,
            1,
            p21,
            false,
        }

        game:GetService('Players').LocalPlayer.Backpack.BuildingTool.RF:InvokeServer(unpack(v22))

        if u8 ~= 'Task Wait' then
            if u8 ~= 'Wait' then
                if u8 ~= 'None' then
                    if u8 ~= 'Render Step' then
                        if u8 == 'Heart Beat' then
                            game:GetService('RunService').Heartbeat:Wait(u6)
                        end
                    else
                        game:GetService('RunService').RenderStepped:Wait(u6)
                    end
                end
            else
                wait(u6)
            end
        else
            task.wait(u6)
        end
    end

    game.Workspace.ChildAdded:Connect(function(p23)
        if p23.Name == u14 and tostring(p23:WaitForChild('Tag').Value) == game.Players.LocalPlayer.Name then
            colorPart(p23, u15)
        end
    end)

    local v24 = loadstring(game:HttpGet('https://raw.githubusercontent.com/JustAP1ayer/BABFTPLAYERHUB/main/racism.lua', true))()
    local _LocalPlayer = game.Players.LocalPlayer
    local _RunService = game:GetService('RunService')
    local _Folder = Instance.new('Folder', workspace)

    _Folder.Name = math.random(-500, 500)

    local v28 = _LocalPlayer.Character.PrimaryPart.Position + Vector3.new(0, 0, 0)
    local v38, v39, v40 = pairs((function(p29, p30, p31)
        if p31 then
            p30 = Vector2.new(p29.size.X / p31, p29.size.Y / p31)
        end

        local v32 = Vector2.new(p29.size.X / p30.X, p29.size.Y / p30.Y)
        local v33 = {}

        for v34 = 1, p30.X do
            local v35 = v34

            for v36 = 1, p30.Y do
                local v37 = p29.image[tostring(Vector2.new(math.floor(v35 * v32.X + 0.5), math.floor(v36 * v32.Y + 0.5)))]

                v37.x = v35
                v37.y = v36
                v33[#v33 + 1] = v37
            end
        end

        return v33
    end)(v24(v12, file), nil, v13))
    local v41 = 0
    local v42 = {}

    while true do
        local v43

        v40, v43 = v38(v39, v40)

        if v40 == nil then
            break
        end
        if v41 >= 3000 then
            _RunService.Heartbeat:Wait()

            v41 = 0
        end

        v41 = v41 + 1

        local _Part = Instance.new('Part')

        _Part.Position = v28 + Vector3.new(v43.x / 3, v40 * 0.0001, v43.y / 3)
        _Part.Color = Color3.new(v43.r, v43.g, v43.b)
        _Part.Parent = workspace
        _Part.Anchored = true
        _Part.Size = Vector3.new(0.5, 0.5, 0.5)
        u15 = _Part.Color

        createPart(_Part.CFrame)

        _Part.Parent = _Folder
        _Part.Transparency = 1
        v42[#v42 + 1] = _Part
    end

    _G.Generating = false
end)
_ImageLoader:Button('Copy Tutorial', function()
    setclipboard([[https://www.youtube.com/watch?v=MbyO9AXAr60

Player Image Loader

Instructions:

Find the desired image in PNG format on Google.
Copy the image address.
Paste the image link in the provided text box.
Adjust the settings as desired.
Click the "Print" button.
Make sure you are in a location where you can place blocks.
The image size is based on the image resolution.
Scaling down the image divides the resolution.
The best scale ratio is between 1-10. A scale ratio of 10 or higher will usually result in a tiny image that cannot be built, as said it is based on image resolution, I personally recommend to make it divided till its outcome is a 50x50 resolution.
To abort the process, equip a building tool.
This tool only works on PC.]])
end)

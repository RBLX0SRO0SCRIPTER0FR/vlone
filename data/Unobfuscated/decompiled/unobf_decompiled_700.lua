
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Workspace = game:GetService('Workspace')
local v5 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local u6 = v5:CreateWindow({
    Name = 'Blind Shot',
    Icon = 0,
    LoadingTitle = 'Blind Shot script',
    LoadingSubtitle = 'by Casper',
    ShowText = 'Blind Shot',
    Theme = 'Default',
    ToggleUIKeybind = 'K',
})
local _Folder = Instance.new('Folder')

_Folder.Name = 'BlindShotESP'
_Folder.Parent = _Workspace.CurrentCamera

local u8 = {}
local u9 = CFrame.new(0, -9999, 0)
local u10 = {
    LaserLength = 70,
    LaserWidth = 0.25,
    LaserColor = Color3.fromRGB(255, 0, 0),
    HeadBoxColor = Color3.fromRGB(255, 204, 204),
    RevealColor = Color3.fromRGB(255, 255, 255),
    BoxTransparency = 0,
}

local function u15()
    local _Attachment = Instance.new('Attachment', _Folder)
    local _Attachment2 = Instance.new('Attachment', _Folder)
    local _Beam = Instance.new('Beam')

    _Beam.Attachment0 = _Attachment
    _Beam.Attachment1 = _Attachment2
    _Beam.Width0 = u10.LaserWidth
    _Beam.Width1 = u10.LaserWidth
    _Beam.Color = ColorSequence.new(u10.LaserColor)
    _Beam.LightEmission = 0.75
    _Beam.FaceCamera = true
    _Beam.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(1, 1),
    })
    _Beam.Enabled = false
    _Beam.Parent = _Folder

    local _Part = Instance.new('Part')

    _Part.Anchored = true
    _Part.CanCollide = false
    _Part.CastShadow = false
    _Part.Size = Vector3.new(1.3, 1.3, 1.3)
    _Part.Material = Enum.Material.Neon
    _Part.Color = u10.HeadBoxColor
    _Part.Transparency = u10.BoxTransparency
    _Part.CFrame = u9
    _Part.Parent = _Folder

    return {
        Beam = _Beam,
        Att0 = _Attachment,
        Att1 = _Attachment2,
        Box = _Part,
    }
end
local function u17()
    local _invisivel = _ReplicatedStorage:FindFirstChild('invisivel')

    if _invisivel then
        _invisivel:FireServer(false)
    end
end

u17()
_RunService.RenderStepped:Connect(function()
    local v18 = _Players
    local v19, v20, v21 = ipairs(v18:GetPlayers())

    while true do
        local v22

        v21, v22 = v19(v20, v21)

        if v21 == nil then
            break
        end
        if v22 ~= _Players.LocalPlayer then
            local _Character = v22.Character
            local v24

            if _Character then
                v24 = _Character:FindFirstChild('Head')
            else
                v24 = _Character
            end
            if not u8[v22] then
                u8[v22] = u15()
            end

            local v25 = u8[v22]

            if v24 then
                if u6.HeadLaserEnabled then
                    v25.Att0.WorldPosition = v24.Position
                    v25.Att1.WorldPosition = v24.Position + v24.CFrame.LookVector * u10.LaserLength
                    v25.Beam.Enabled = true
                else
                    v25.Beam.Enabled = false
                end
                if u6.HeadBoxEnabled then
                    v25.Box.CFrame = v24.CFrame
                else
                    v25.Box.CFrame = u9
                end
                if u6.PlayerESPEnabled then
                    local v26, v27, v28 = ipairs(_Character:GetDescendants())

                    while true do
                        local v29

                        v28, v29 = v26(v27, v28)

                        if v28 == nil then
                            break
                        end
                        if v29:IsA('BasePart') and v29.Transparency > 0.5 then
                            v29.Transparency = 0
                            v29.Material = Enum.Material.ForceField
                            v29.Color = u10.RevealColor
                        end
                    end
                end
            else
                v25.Beam.Enabled = false
                v25.Box.CFrame = u9
            end
        end
    end
end)
_Players.PlayerRemoving:Connect(function(p30)
    local v31 = u8[p30]

    if v31 then
        local v32, v33, v34 = pairs(v31)

        while true do
            local v35

            v34, v35 = v32(v33, v34)

            if v34 == nil then
                break
            end
            if v35 and v35.Destroy then
                v35:Destroy()
            end
        end

        u8[p30] = nil
    end
end)

local v36 = u6
local v37 = u6.CreateTab(v36, 'ESP', 'scan-eye')

u6.HeadLaserEnabled = false
u6.HeadBoxEnabled = false
u6.PlayerESPEnabled = false

v37:CreateToggle({
    Name = 'Head Laser',
    CurrentValue = false,
    Flag = 'HeadLaserToggle',
    Callback = function(p38)
        u6.HeadLaserEnabled = p38

        if p38 then
            u17()
        end
    end,
})
v37:CreateToggle({
    Name = 'Head Box',
    CurrentValue = false,
    Flag = 'HeadBoxToggle',
    Callback = function(p39)
        u6.HeadBoxEnabled = p39
    end,
})
v37:CreateToggle({
    Name = 'Player ESP',
    CurrentValue = false,
    Flag = 'PlayerESPToggle',
    Callback = function(p40)
        u6.PlayerESPEnabled = p40

        if p40 then
            u17()
        end
    end,
})
v5:LoadConfiguration()

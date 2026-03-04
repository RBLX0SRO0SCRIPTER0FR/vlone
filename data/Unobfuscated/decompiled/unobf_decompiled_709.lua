
local v1 = loadstring(game:HttpGet(string.char(104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 102, 50, 48, 105, 51, 48, 115, 52, 48, 104, 47, 76, 105, 98, 114, 97, 114, 121, 47, 109, 97, 105, 110, 47, 78, 101, 119, 86, 97, 112, 101)))():Window('\u{843d}\u{53f6}', '\u{843d}\u{53f6}--\u{706b}\u{7bad}\u{53d1}\u{5c04}\u{6a21}\u{62df}', Color3.fromRGB(255, 192, 203), '')
local v2 = v1:Tab('\u{516c}\u{544a}')
local v3 = v1:Tab('\u{4e3b}\u{8981}')
local v4 = v1:Tab('\u{5176}\u{4ed6}')
local v5 = v1:Tab('\u{4f20}\u{9001}\u{4f4d}\u{7f6e}')

v2:Label('\u{575a}\u{6301}\u{514d}\u{8d39}')
v2:Label('\u{8bf7}\u{52ff}\u{5012}\u{5356}')
v2:Label('\u{534a}\u{81ea}\u{5236}')

local _RunService = game:GetService('RunService')
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u8 = false
local u9 = {}

local function u14()
    if u8 then
        local v10, v11, v12 = pairs(_LocalPlayer.Character:GetChildren())

        while true do
            local v13

            v12, v13 = v10(v11, v12)

            if v12 == nil then
                break
            end
            if v13:IsA('Tool') and (v13.Name == 'FuelScoop' and not u9[v13]) then
                v13:Activate()

                u9[v13] = true
            end
        end
    end
end

v3:Toggle('\u{81ea}\u{52a8}\u{6536}\u{96c6}\u{71c3}\u{6599}', false, function(p15)
    u8 = p15

    if not u8 then
        local v16, v17, v18 = pairs(u9)

        while true do
            local v19

            v18, v19 = v16(v17, v18)

            if v18 == nil then
                break
            end
            if v18.Parent then
                v18:Deactivate()
            end
        end

        u9 = {}
    end
end)
_RunService.Heartbeat:Connect(function()
    if u8 then
        u14()
    end
end)
v4:Button('\u{767b}\u{4e0a}\u{706b}\u{7bad}', function()
    game:GetService('ReplicatedStorage').BoardRocket:FireServer()
end)
v4:Button('\u{4f20}\u{9001}\u{5230}\u{53d1}\u{5c04}\u{53f0}', function()
    game:GetService('ReplicatedStorage').Teleport:FireServer()
end)
v4:Button('\u{5c06}\u{73a9}\u{5bb6}\u{4ece}\u{6240}\u{6709}\u{5ea7}\u{4f4d}\u{79fb}\u{51fa}', function()
    game:GetService('ReplicatedStorage').RemovePlayer:FireServer()
end)
v5:Button('\u{767d}\u{4e91}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-76.13252258300781, 170.55825805664063, -60.4516716003418)
end)
v5:Button('\u{6d6e}\u{6f02}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-66.51714324951172, 720.4866333007813, -5.391753196716309)
end)
v5:Button('\u{536b}\u{661f}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-34.2462043762207, 1429.4990234375, 1.3739361763000488)
end)
v5:Button('\u{871c}\u{8702}\u{8ff7}\u{5bab}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(6.5361199378967285, 3131.249267578125, -29.759048461914063)
end)
v5:Button('\u{6708}\u{7403}\u{4eba}\u{6551}\u{63f4}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-7.212917804718018, 5016.341796875, -19.815933227539063)
end)
v5:Button('\u{6697}\u{7269}\u{8d28}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(68.43186950683594, 6851.94091796875, 7.890637397766113)
end)
v5:Button('\u{592a}\u{7a7a}\u{5ca9}\u{77f3}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(49.92888641357422, 8942.955078125, 8.674375534057617)
end)
v5:Button('\u{96f6}\u{53f7}\u{706b}\u{661f}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(54.44503402709961, 11270.0927734375, -1.273137092590332)
end)
v5:Button('\u{592a}\u{7a7a}\u{6c34}\u{6676}\u{5c0f}\u{884c}\u{661f}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-11.579089164733887, 15295.6318359375, -27.54974365234375)
end)
v5:Button('\u{6708}\u{7403}\u{6d46}\u{679c}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-14.601255416870117, 18410.9609375, 0.9418511986732483)
end)
v5:Button('\u{94fa}\u{8def}\u{77f3}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-3.272758960723877, 22539.494140625, 63.283935546875)
end)
v5:Button('\u{6d41}\u{661f}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-45.515689849853516, 27961.560546875, -7.358333110809326)
end)
v5:Button('\u{5347}\u{7ea7}\u{5c9b}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2.7595248222351074, 33959.98828125, 53.93095397949219)
end)


local u1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()
local v2 = u1
local v3 = u1.CreateWindow(v2, {
    Folder = 'Crusty Hub',
    Title = 'Crusty Hub | Pls Donate',
    Icon = 'star',
    Author = 'by platin',
    Theme = 'Dark',
    Size = UDim2.fromOffset(600, 500),
    Transparent = false,
    HasOutline = true,
})

v3:EditOpenButton({
    Title = 'Open Crusty Hub',
    Icon = 'pointer',
    CornerRadius = UDim.new(0, 6),
    StrokeThickness = 2,
    Color = ColorSequence.new(Color3.fromRGB(200, 0, 255), Color3.fromRGB(0, 200, 255)),
    Draggable = true,
})

local v4 = {
    Main = v3:Tab({
        Title = 'Main',
        Icon = 'star',
    }),
}

local function u7(p5, p6)
    u1:Notify({
        Title = p5,
        Content = p6,
        Duration = 3,
    })
end

v4.Main:Section({
    Title = 'Crusty Hub',
})

local u8 = false

v4.Main:Toggle({
    Title = 'Toggle ESP Booths',
    Desc = 'Show ESP labels on all booths',
    Value = false,
    Callback = function(p9)
        u8 = p9

        u7('ESP', p9 and 'ESP is now ON' or 'ESP is now OFF')
    end,
})
spawn(function()
    while true do
        if u8 then
            local v10, v11, v12 = pairs(workspace:WaitForChild('BoothModels'):GetChildren())

            while true do
                local v13

                v12, v13 = v10(v11, v12)

                if v12 == nil then
                    break
                end
                if v13:IsA('Model') and v13:FindFirstChild('PrimaryPart') and not v13.PrimaryPart:FindFirstChild('ESPLabel') then
                    local _BillboardGui = Instance.new('BillboardGui', v13.PrimaryPart)

                    _BillboardGui.Name = 'ESPLabel'
                    _BillboardGui.Size = UDim2.new(0, 120, 0, 50)
                    _BillboardGui.Adornee = v13.PrimaryPart

                    local _TextLabel = Instance.new('TextLabel', _BillboardGui)

                    _TextLabel.Size = UDim2.fromScale(1, 1)
                    _TextLabel.BackgroundTransparency = 1
                    _TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                    _TextLabel.Text = v13.Name
                    _TextLabel.TextScaled = true
                end
            end
        else
            local v16, v17, v18 = pairs(workspace:WaitForChild('BoothModels'):GetChildren())

            while true do
                local v19

                v18, v19 = v16(v17, v18)

                if v18 == nil then
                    break
                end
                if v19.PrimaryPart and v19.PrimaryPart:FindFirstChild('ESPLabel') then
                    v19.PrimaryPart.ESPLabel:Destroy()
                end
            end
        end

        wait(1)
    end
end)
v4.Main:Button({
    Title = 'Go to My Booth',
    Desc = 'Teleporting you to your booth...',
    Callback = function()
        local _LocalPlayer = game.Players.LocalPlayer
        local v21, v22, v23 = pairs(workspace:WaitForChild('BoothModels'):GetChildren())
        local v24 = false

        while true do
            local v25

            v23, v25 = v21(v22, v23)

            if v23 == nil then
                break
            end
            if v25:IsA('Model') and (v25:GetAttribute('OwnerId') == _LocalPlayer.UserId and v25.PrimaryPart) then
                _LocalPlayer.Character:SetPrimaryPartCFrame(v25.PrimaryPart.CFrame + Vector3.new(0, 5, 0))
                u7('Teleport', "Here you go! You're at your booth now.")

                v24 = true

                break
            end
        end

        if not v24 then
            u7('Teleport', "You don't have a booth yet, get one first!")
        end
    end,
})
v4.Main:Button({
    Title = 'Go To Spawn',
    Desc = 'Teleporting to the spawn area...',
    Callback = function()
        local _DollarSign = workspace:WaitForChild('Map'):WaitForChild('Decoration'):WaitForChild('Middle'):WaitForChild('DollarSign')

        if _DollarSign and game.Players.LocalPlayer.Character then
            game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(_DollarSign.CFrame + Vector3.new(0, 5, 0))
            u7('Spawn Teleport', "You're now at the spawn!")
        end
    end,
})

local u27 = false
local u28 = 0.5

v4.Main:Toggle({
    Title = 'Auto Jump',
    Desc = 'Your character will jump automatically',
    Value = false,
    Callback = function(p29)
        u27 = p29

        u7('Auto Jump', p29 and 'Enabled' or 'Disabled')
    end,
})
v4.Main:Input({
    Title = 'Jump Delay (seconds)',
    Callback = function(p30)
        local v31 = tonumber(p30)

        if v31 and 0 < v31 then
            u28 = v31
        end
    end,
})
spawn(function()
    while true do
        if u27 and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid.Jump = true
        end

        wait(u28)
    end
end)
v4.Main:Input({
    Title = 'Walk Speed',
    Callback = function(p32)
        local v33 = tonumber(p32)

        if v33 and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = v33
        end
    end,
})
v4.Main:Input({
    Title = 'Jump Power',
    Callback = function(p34)
        local v35 = tonumber(p34)

        if v35 and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid.JumpPower = v35
        end
    end,
})

local u36 = false
local u37 = nil
local u38 = false
local u39 = 0

v4.Main:Toggle({
    Title = 'Donate To Jump',
    Desc = 'Jump when someone donates',
    Value = false,
    Callback = function(p40)
        u36 = p40

        if p40 and u27 then
            u27 = false

            u7('Donate To Jump', 'Auto Jump has been disabled for this mode')
        end
    end,
})
v4.Main:Input({
    Title = 'Thank You Message (optional)',
    Callback = function(p41)
        u37 = p41
    end,
})
v4.Main:Toggle({
    Title = 'Auto Thank You Message',
    Desc = 'Send a thank you when someone donates',
    Value = false,
    Callback = function(p42)
        u38 = p42

        u7('Auto Thank You', p42 and 'Enabled' or 'Disabled')
    end,
})
spawn(function()
    while true do
        if u36 and game.Players.LocalPlayer:FindFirstChild('leaderstats') then
            local _Donated = game.Players.LocalPlayer.leaderstats:FindFirstChild('Donated')

            if _Donated and u39 < _Donated.Value then
                if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
                    game.Players.LocalPlayer.Character.Humanoid.Jump = true
                end
                if u38 then
                    local v44 = u37 and (u37 ~= '' and u37 or 'Thanks for donating me - Crusty Hub') or 'Thanks for donating me - Crusty Hub'

                    game.ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(v44, 'All')
                end

                u7('Donation Received', 'Someone just donated!')

                u39 = _Donated.Value
            end
        end

        wait(1)
    end
end)

local u45 = ''
local u46 = 15
local u47 = false

v4.Main:Input({
    Title = 'Auto Send Message',
    Callback = function(p48)
        u45 = p48
    end,
})
v4.Main:Input({
    Title = 'Message Interval (seconds)',
    Callback = function(p49)
        local v50 = tonumber(p49)

        if v50 and 15 <= v50 then
            u46 = v50
        else
            u7('Warning', 'Intervals under 15s may get you banned!')

            u46 = math.max(v50 or 15, 15)
        end
    end,
})
v4.Main:Toggle({
    Title = 'Start Auto Messaging',
    Desc = 'Send messages at set intervals',
    Value = false,
    Callback = function(p51)
        u47 = p51

        u7('Auto Messaging', p51 and 'Started' or 'Stopped')
    end,
})
spawn(function()
    while true do
        if u47 and u45 ~= '' then
            game.ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(u45, 'All')
        end

        wait(u46)
    end
end)
v4.Main:Button({
    Title = 'Redeem All Codes',
    Desc = 'Automatically redeems all codes (5s delay each)',
    Callback = function()
        local v52, v53, v54 = ipairs({
            'hazem',
            'Eagle_15',
            'plsdonate2',
            'lazarbeam',
            'pixel',
            'quataun',
        })

        while true do
            local v55

            v54, v55 = v52(v53, v54)

            if v54 == nil then
                break
            end

            local u56 = {v55}
            local v57, _ = pcall(function()
                game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('+hEet2wbYhQxcBpGWPrWxHcLeK8='):FireServer(unpack(u56))
            end)

            if v57 then
                u7('Code Redeemed', v55 .. ' redeemed successfully!')
            else
                u7('Code Failed', v55 .. ' could not be redeemed!')
            end

            wait(5)
        end
    end,
})

local u58 = ''

v4.Main:Input({
    Title = 'Offline Username',
    Callback = function(p59)
        u58 = p59
    end,
})
v4.Main:Button({
    Title = 'Donate to User',
    Desc = 'Send donation to specified username',
    Callback = function()
        if u58 == '' then
            u7('Offline Donate', 'Please enter a username first!')

            return
        end

        local v60, v61, v62 = pairs(game.Players:GetPlayers())
        local v63 = nil

        while true do
            local v64

            v62, v64 = v60(v61, v62)

            if v62 == nil then
                v64 = v63

                break
            end

            local v65 = u58

            if v64.Name:lower() == v65:lower() then
                break
            end
        end

        if v64 then
            local u66 = {
                v64.UserId,
            }
            local v67, _ = pcall(function()
                game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('j/k36mK2dKpWHnW16px6tlo3GmI='):InvokeServer(unpack(u66))
            end)

            if v67 then
                u7('Offline Donate', 'Successfully donated to ' .. u58 .. '!')
            else
                u7('Offline Donate', 'Failed to donate to ' .. u58 .. '!')
            end
        else
            u7('Offline Donate', 'Username not found!')
        end
    end,
})

local u68 = ''
local u69 = true

v4.Main:Input({
    Title = 'New Booth Text (Required)',
    Callback = function(p70)
        u68 = p70
    end,
})
v4.Main:Toggle({
    Title = 'Enable Rich Text',
    Desc = 'Toggle rich text for booth text',
    Value = true,
    Callback = function(p71)
        u69 = p71
    end,
})
v4.Main:Button({
    Title = 'Update Booth Text',
    Desc = 'Sends new text to your booth',
    Callback = function()
        if u68 ~= '' then
            local v72 = {
                {
                    textFont = Enum.Font.GothamBlack,
                    richText = u69,
                    buttonTextFont = Enum.Font.GothamBlack,
                    strokeColor = Color3.new(0, 0, 0),
                    text = u68,
                    buttonStrokeColor = Color3.new(0, 0, 0),
                    buttonTextColor = Color3.new(0, 0, 0),
                    buttonColor = Color3.new(0, 1, 0.0667),
                    buttonHoverColor = Color3.new(0, 1, 0.0667),
                    textColor = Color3.new(1, 1, 1),
                    strokeOpacity = 0.5,
                },
                'booth',
            }

            game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('ESbOV1Ew3NkY2rySIAeCUAcCGks='):FireServer(unpack(v72))
            u7('Booth Text', 'Booth text updated successfully!')
        else
            u7('Booth Text', 'Please enter a text!')
        end
    end,
})
u7('Script Loaded', 'Crusty Hub | Pls Donate has been loaded successfully!')

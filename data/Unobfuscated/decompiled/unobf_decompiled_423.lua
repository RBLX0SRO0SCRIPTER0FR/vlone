
local v1 = 'https://raw.githubusercontent.com/17kShotsss/UI-LIBRARY/main/'
local v2 = loadstring(game:HttpGet(v1 .. 'Library.lua'))()
local v3 = loadstring(game:HttpGet(v1 .. 'addons/ThemeManager.lua'))()
local v4 = loadstring(game:HttpGet(v1 .. 'addons/SaveManager.lua'))()
local _Players = game:GetService('Players')

game:GetService('StarterGui')

local v6 = syn and syn.set_clipboard or setclipboard
local _LocalPlayer = _Players.LocalPlayer
local u8 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v9 = u8
local u10 = u8.WaitForChild(v9, 'Humanoid')
local v11 = u8
local u12 = u8.WaitForChild(v11, 'HumanoidRootPart')
local _Tycoons = workspace:WaitForChild('Tycoon'):WaitForChild('Tycoons')
local _SoundsFolder = workspace:WaitForChild('Tycoon'):WaitForChild('SoundsFolder')
local v15 = _SoundsFolder
local u16 = _SoundsFolder.FindFirstChild(v15, 'ErrorPurchaseSound')
local u17 = false
local v18 = v2:CreateWindow({
    Title = 'femboy tycoon',
    Center = true,
    AutoShow = true,
})
local v19 = {
    autofarm = v18:AddTab('autofarm'),
    ['ui settings'] = v18:AddTab('ui settings'),
}
local _server = v19.autofarm:AddLeftGroupbox('server')
local _autofarm = v19.autofarm:AddLeftTabbox():AddTab('autofarm')
local _menu = v19['ui settings']:AddLeftGroupbox('menu')
local u23 = false
local u24 = false
local u25 = false
local u26 = false

local function u28(p27)
    pcall(function()
        fireclickdetector(p27)
    end)
end
local function u30(p29)
    pcall(function()
        fireproximityprompt(p29, 0)
    end)
end
local function u33(p31, p32)
    pcall(function()
        firetouchinterest(p31, p32, 0)
        firetouchinterest(p31, p32, 1)
    end)
end
local function u35()
    local _Team = _LocalPlayer.Team

    if _Team then
        _Team = _LocalPlayer.Team.Name
    end
    if _Team then
        _Team = _Tycoons:FindFirstChild(_Team)
    end

    return _Team
end
local function u42()
    local v36 = _Tycoons
    local v37, v38, v39 = ipairs(v36:GetChildren())

    while true do
        local v40

        v39, v40 = v37(v38, v39)

        if v39 == nil then
            break
        end

        local _PurchasedObjects = v40:FindFirstChild('PurchasedObjects')

        if _PurchasedObjects then
            _PurchasedObjects = v40.PurchasedObjects:FindFirstChild('ClickDropper')
        end
        if _PurchasedObjects then
            _PurchasedObjects = _PurchasedObjects:FindFirstChild('ClickPart')
        end
        if _PurchasedObjects then
            _PurchasedObjects = _PurchasedObjects:FindFirstChildOfClass('ClickDetector')
        end
        if _PurchasedObjects then
            u28(_PurchasedObjects)
        end
    end
end
local function u45()
    local v43 = u35()

    if v43 then
        local _PurchasedObjects2 = v43:FindFirstChild('PurchasedObjects')

        if _PurchasedObjects2 then
            _PurchasedObjects2 = v43.PurchasedObjects:FindFirstChild('ClickDropper')
        end
        if _PurchasedObjects2 then
            _PurchasedObjects2 = _PurchasedObjects2:FindFirstChild('ClickPart')
        end
        if _PurchasedObjects2 then
            _PurchasedObjects2 = _PurchasedObjects2:FindFirstChildOfClass('ClickDetector')
        end
        if _PurchasedObjects2 then
            u28(_PurchasedObjects2)
        end
    end
end

local u46 = false

local function u50()
    if u46 then
        return
    else
        local v47 = u35()

        if v47 then
            local _Essentials = v47:FindFirstChild('Essentials')

            if _Essentials then
                _Essentials = v47.Essentials:FindFirstChild('CurrencyCollector')
            end

            local v49 = _Essentials and _Essentials:FindFirstChild('MultiplierDisplayPart')

            if v49 then
                v49 = _Essentials.MultiplierDisplayPart:FindFirstChildOfClass('ProximityPrompt')
            end
            if v49 then
                if u12 then
                    if (u12.Position - v49.Parent.Position).Magnitude <= 10 then
                        u46 = true

                        u30(v49)
                        task.delay(0.15, function()
                            u46 = false
                        end)
                    end
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    end
end
local function u59()
    local v51 = u35()

    if v51 then
        local _Buttons = v51:FindFirstChild('Buttons')

        if _Buttons then
            if u12 then
                local v53, v54, v55 = ipairs(_Buttons:GetChildren())

                while true do
                    local v56

                    v55, v56 = v53(v54, v55)

                    if v55 == nil then
                        break
                    end

                    local v57 = v56:FindFirstChild('Head') or v56:FindFirstChildWhichIsA('BasePart')

                    if v57 then
                        local _ProximityPrompt = v57:FindFirstChildOfClass('ProximityPrompt')

                        if _ProximityPrompt then
                            u30(_ProximityPrompt)
                        elseif v57:FindFirstChildWhichIsA('TouchTransmitter') or v57:FindFirstChild('TouchInterest') then
                            u33(v57, u12)
                        end
                    end
                end
            end
        else
            return
        end
    else
        return
    end
end

_server:AddToggle('serverautoclick', {
    Text = 'autoclick dropper',
    Default = false,
}):OnChanged(function()
    u23 = Toggles.serverautoclick.Value
end)
_autofarm:AddToggle('localautoclick', {
    Text = 'autoclick dropper',
    Default = false,
}):OnChanged(function()
    u24 = Toggles.localautoclick.Value
end)
_autofarm:AddToggle('localautocollect', {
    Text = 'autocollect cash',
    Default = false,
}):OnChanged(function()
    u25 = Toggles.localautocollect.Value
end)
_autofarm:AddToggle('localautobuy', {
    Text = 'autobuy buttons',
    Default = false,
}):OnChanged(function()
    u26 = Toggles.localautobuy.Value

    if u26 then
        if u16 and u16.Parent then
            u16.Parent = nil
            u17 = true
        end
    elseif u17 and (u16 and not u16.Parent) then
        u16.Parent = _SoundsFolder
        u17 = false
    end
end)
_menu:AddToggle('menutoggle', {
    Text = 'menu toggle',
    Default = true,
}):AddKeyPicker('menukeybind', {
    Default = 'End',
    Mode = 'Toggle',
    Text = 'menu keybind',
})

v2.ToggleKeybind = Toggles.menukeybind

v3:SetLibrary(v2)
v4:SetLibrary(v2)
v4:IgnoreThemeSettings()
v4:SetIgnoreIndexes({
    'menukeybind',
})
v3:SetFolder('femboy tycoon')
v4:SetFolder('femboy tycoon')
v4:BuildConfigSection(v19['ui settings'])
v3:ApplyToTab(v19['ui settings'])
_LocalPlayer.CharacterAdded:Connect(function(p60)
    u8 = p60
    u10 = p60:WaitForChild('Humanoid')
    u12 = p60:WaitForChild('HumanoidRootPart')
end)
task.spawn(function()
    while true do
        task.wait(0.1)

        if u23 then
            u42()
        end
        if u24 then
            u45()
        end
        if u25 then
            u50()
        end
        if u26 then
            u59()
        end
    end
end)

local v61 = 'https://discord.gg/QX7NankpRn'

if v6 then
    v6(v61)
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'DiscordInviteGui'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 420, 0, 140)
_Frame.Position = UDim2.new(0.5, -210, 0.4, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 12)
_UICorner.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, -20, 0, 90)
_TextLabel.Position = UDim2.new(0, 10, 0, 20)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Discord invite link copied!\nJoin the server for more awesome scripts.'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 22
_TextLabel.TextWrapped = true
_TextLabel.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 100, 0, 36)
_TextButton.Position = UDim2.new(0.5, -50, 1, -50)
_TextButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
_TextButton.Text = 'Close'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.Gotham
_TextButton.TextSize = 22
_TextButton.AnchorPoint = Vector2.new(0.5, 0)
_TextButton.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 10)
_UICorner2.Parent = _TextButton

_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)
delay(15, function()
    if _ScreenGui.Parent then
        _ScreenGui:Destroy()
    end
end)

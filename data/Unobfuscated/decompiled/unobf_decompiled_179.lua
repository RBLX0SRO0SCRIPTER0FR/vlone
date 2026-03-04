
local _ScreenGui = Instance.new('ScreenGui', game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui'))

_ScreenGui.Name = 'KeyBindList'
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.ZIndex = 3
_Frame.BorderSizePixel = 0
_Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame.Size = UDim2.new(0.11064, 0, 0.01, 0)
_Frame.Position = UDim2.new(0.01784, 0, 0.32623, 0)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.Visible = false

local _ImageLabel = Instance.new('ImageLabel', _Frame)

_ImageLabel.BorderSizePixel = 0
_ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 11, 11)
_ImageLabel.Image = 'http://www.roblox.com/asset/?id=70715662942457'
_ImageLabel.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Name = 'Image'
Instance.new('UICorner', _ImageLabel).CornerRadius = UDim.new(0, 5000)

local _UIStroke = Instance.new('UIStroke', _Frame)

_UIStroke.Thickness = 0.75
_UIStroke.Color = Color3.fromRGB(177, 177, 177)
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 5000)

local _Folder = Instance.new('Folder', _Frame)

_Folder.Name = 'Keys'

local _TextLabel = Instance.new('TextLabel', _ScreenGui)

_TextLabel.TextWrapped = true
_TextLabel.TextStrokeTransparency = 0.75
_TextLabel.BorderSizePixel = 0
_TextLabel.TextScaled = true
_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 14
_TextLabel.FontFace = Font.new('rbxasset://fonts/families/ComicNeueAngular.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(0, 155, 0, 13)
_TextLabel.Text = 'Keybinds'
_TextLabel.Name = 'Title'
_TextLabel.Position = UDim2.new(0.01384, 0, 0.30617, 0)
_TextLabel.Visible = false

local u24 = {
    Keybinds = {},
    AimbotToggle = false,
    AimbotBind = 'Unknown',
    AimbotActive = false,
    InventoryCheckerToggle = false,
    InventoryCheckerBind = 'Unknown',
    InventoryCheckerActive = false,
    SpeedHackToggle = false,
    SpeedHackBind = 'Unknown',
    SpeedHackActive = false,
    BunnyHopToggle = false,
    BunnyHopBind = 'Unknown',
    BunnyHopActive = false,
    AntiAimToggle = false,
    AntiAimBind = 'Unknown',
    AntiAimActive = false,
    KnifeBotToggle = false,
    KnifeBotBind = 'Unknown',
    KnifeBotActive = false,
    ZoomToggle = false,
    ZoomBind = 'Unknown',
    ZoomActive = false,
    XrayToggle = false,
    XrayBind = 'Unknown',
    XrayActive = false,
    KeyBindIndicator = false,
    CreateKeybindLabel = function(p7)
        local v8, v9, v10 = ipairs(u24.Keybinds)

        while true do
            local v11

            v10, v11 = v8(v9, v10)

            if v10 == nil then
                break
            end
            if v11.Name == p7 then
                v11.Text = p7 .. ' - ' .. (u24[p7 .. 'Bind'] or 'Unknown') .. ' | ' .. (u24[p7 .. 'Active'] and 'Active' or 'Inactive')
                v11.TextColor3 = u24[p7 .. 'Active'] and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)

                return
            end
        end

        local _TextLabel2 = Instance.new('TextLabel', _Folder)

        _TextLabel2.Name = p7
        _TextLabel2.TextWrapped = true
        _TextLabel2.TextStrokeTransparency = 0.95
        _TextLabel2.BorderSizePixel = 0
        _TextLabel2.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel2.TextScaled = true
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.Size = UDim2.new(0, 155, 0, 14)
        _TextLabel2.Text = p7 .. ' - ' .. (u24[p7 .. 'Bind'] or 'Unknown') .. ' | ' .. (u24[p7 .. 'Active'] and 'Active' or 'Inactive')
        _TextLabel2.TextColor3 = u24[p7 .. 'Active'] and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)

        table.insert(u24.Keybinds, _TextLabel2)
        u24.RepositionLabels()
    end,
    RemoveKeybindLabel = function(p13)
        for v14 = #u24.Keybinds, 1, -1 do
            if u24.Keybinds[v14].Text:match(p13) then
                u24.Keybinds[v14]:Destroy()
                table.remove(u24.Keybinds, v14)
            end
        end

        u24.RepositionLabels()
    end,
    RepositionLabels = function()
        local v15, v16, v17 = ipairs(u24.Keybinds)

        while true do
            local v18

            v17, v18 = v15(v16, v17)

            if v17 == nil then
                break
            end

            v18.Position = UDim2.new(0, 0, v17 * 2.94, 0)
        end
    end,
    UpdateKeybinds = function()
        if u24.KeyBindIndicator then
            _Frame.Visible = true
            _TextLabel.Visible = true

            local v19, v20, v21 = pairs(u24)

            while true do
                local v22

                v21, v22 = v19(v20, v21)

                if v21 == nil then
                    break
                end

                local _Toggle = v21:match('^(.*)Toggle$')

                if _Toggle then
                    if v22 then
                        u24.CreateKeybindLabel(_Toggle)
                    else
                        u24.RemoveKeybindLabel(_Toggle)
                    end
                end
            end
        else
            _Frame.Visible = false
            _TextLabel.Visible = false
        end
    end,
}

return u24

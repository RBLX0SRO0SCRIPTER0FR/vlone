
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _VirtualInputManager = game:GetService('VirtualInputManager')
local v3 = 'https://raw.githubusercontent.com/0xCiel/Obsidian/main/'
local u4 = loadstring(game:HttpGet(v3 .. 'Library.lua'))()
local v5 = loadstring(game:HttpGet(v3 .. 'addons/ThemeManager.lua'))()
local v6 = loadstring(game:HttpGet(v3 .. 'addons/SaveManager.lua'))()
local _Options = u4.Options
local _ = u4.Toggles
local v8 = u4
local v9 = u4.CreateWindow(v8, {
    Title = 'CIEL',
    Footer = 'discord.gg/cielbasement',
    Icon = 17693908010,
    NotifySide = 'Right',
    ShowCustomCursor = false,
    IconSize = UDim2.fromOffset(50, 50),
})
local v10 = {
    Main = v9:AddTab('Main', 'code'),
    ['UI Settings'] = v9:AddTab('UI Settings', 'settings'),
}
local _Main = v10.Main:AddLeftGroupbox('Main', 'user')

_Main:AddToggle('AutoSolver', {
    Text = 'Auto',
    Default = false,
    Tooltip = 'Auto',
    Callback = function(p12)
        if p12 then
            local u13 = false
            local u14 = false
            local u15 = 0

            local function u18()
                while true do
                    local v16, v17 = pcall(function()
                        return _LocalPlayer.PlayerGui.GameUI.Container.GameSpace.DefaultUI.GameContainer.DesktopContainer.InfoFrameContainer.InfoFrame.Title
                    end)

                    if v16 and v17 then
                        break
                    end

                    task.wait(1)
                end

                return v17
            end
            local function u21()
                local v19, v20 = pcall(function()
                    return _LocalPlayer.PlayerGui.GameUI.Container.GameSpace.DefaultUI.GameContainer.DesktopContainer.InfoFrameContainer.InfoFrame.TextFrame
                end)

                return v19 and v20 and v20 or nil
            end
            local function u24()
                local v22, v23 = pcall(function()
                    return _LocalPlayer.PlayerGui.GameUI.Container.GameSpace.DefaultUI.GameContainer.DesktopContainer.InfoFrameContainer.InfoFrame.Title
                end)

                return v22 and v23 and v23 or nil
            end
            local function u68()
                local u25 = u21()

                if not u25 then
                    return false
                end

                local u26 = {}
                local v36, _ = pcall(function()
                    local v27 = u25
                    local v28, v29, v30 = ipairs(v27:GetChildren())

                    while true do
                        local v31

                        v30, v31 = v28(v29, v30)

                        if v30 == nil then
                            break
                        end
                        if v31:IsA('Frame') and (v31.Name == 'LetterFrame' and v31.Visible) then
                            local _TextLabel = v31:FindFirstChild('Letter'):FindFirstChildWhichIsA('TextLabel')

                            if _TextLabel and _TextLabel.Text ~= '' then
                                local _insert = table.insert
                                local v34 = u26
                                local v35 = {
                                    x = v31.AbsolutePosition.X,
                                    letter = _TextLabel.Text:upper(),
                                }

                                _insert(v34, v35)
                            end
                        end
                    end
                end)

                if not v36 then
                    return false
                end
                if #u26 == 0 then
                    return false
                end

                table.sort(u26, function(p37, p38)
                    return p37.x < p38.x
                end)

                local v39, v40, v41 = ipairs(u26)
                local v42 = {}

                while true do
                    local v43

                    v41, v43 = v39(v40, v41)

                    if v41 == nil then
                        break
                    end

                    table.insert(v42, v43.letter)
                end

                local v44 = table.concat(v42)
                local v45 = {}
                local v46, v47 = pcall(function()
                    return request({
                        Url = 'https://raw.githubusercontent.com/first20hours/google-10000-english/master/20k.txt',
                        Method = 'GET',
                    })
                end)

                if v46 and v47 then
                    local v48 = string.split(v47.Body, '\n')
                    local v49, v50, v51 = ipairs(v48)

                    while true do
                        local v52

                        v51, v52 = v49(v50, v51)

                        if v51 == nil then
                            break
                        end

                        local v53 = v52:upper()

                        if string.find(v53, v44, 1, true) then
                            table.insert(v45, v52)
                        end
                    end
                end

                local v54, v55 = pcall(function()
                    return request({
                        Url = 'https://raw.githubusercontent.com/dolph/dictionary/master/enable1.txt',
                        Method = 'GET',
                    })
                end)

                if v54 and v55 then
                    local v56 = string.split(v55.Body, '\n')
                    local v57, v58, v59 = ipairs(v56)

                    while true do
                        local v60

                        v59, v60 = v57(v58, v59)

                        if v59 == nil then
                            break
                        end

                        local v61 = v60:upper()

                        if string.find(v61, v44, 1, true) then
                            table.insert(v45, v60)
                        end
                    end
                end
                if #v45 == 0 then
                    return false
                end

                local u62 = v45[math.random(1, #v45)]
                local v67, _ = pcall(function()
                    for v63 = 1, #u62 do
                        local u64 = u62:sub(v63, v63):upper()

                        if u64 ~= ' ' then
                            local v65, v66 = pcall(function()
                                return Enum.KeyCode[u64]
                            end)

                            if v65 and v66 then
                                _VirtualInputManager:SendKeyEvent(true, v66, false, game)
                                task.wait(math.random(u4.Options.MinTypeDelay.Value, u4.Options.MaxTypeDelay.Value) / 1000)
                                _VirtualInputManager:SendKeyEvent(false, v66, false, game)
                                task.wait(math.random(u4.Options.MinTypeDelay.Value, u4.Options.MaxTypeDelay.Value) / 1000)
                            end
                        end
                    end

                    task.wait(0.1)
                    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                    task.wait(0.05)
                    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
                end)

                return v67
            end

            (function()
                if not u13 then
                    u13 = true

                    u18()

                    local u69 = 'Quick! Type an English word containing:'

                    local function u72()
                        local v70 = u24()

                        if v70 then
                            if not u14 and v70.Text:find(u69, 1, true) then
                                u14 = true
                                u15 = tick()

                                task.wait(0.1)

                                if u68() then
                                    task.wait(1)

                                    local v71 = u24()

                                    if v71 and (v71.Text:find(u69, 1, true) and tick() - u15 > u4.Options.RetryCooldown.Value) then
                                        u14 = false
                                    end
                                else
                                    u14 = false
                                end
                            end
                        else
                            u14 = false
                        end
                    end

                    local u73 = nil

                    local function u75()
                        local v74 = u24()

                        if v74 and not u73 then
                            u73 = v74:GetPropertyChangedSignal('Text'):Connect(u72)
                        end
                    end

                    u75()
                    spawn(function()
                        while u13 and u4.Toggles.AutoSolver.Value do
                            local v76 = u24()

                            if v76 then
                                u72()

                                if not v76.Text:find(u69, 1, true) then
                                    u14 = false
                                end
                                if u14 and (v76.Text:find(u69, 1, true) and tick() - u15 > u4.Options.RetryCooldown.Value) then
                                    u14 = false
                                end
                            else
                                if u73 then
                                    u73:Disconnect()

                                    u73 = nil
                                end

                                u14 = false

                                u18()
                                u75()
                            end

                            task.wait(0.5)
                        end

                        if u73 then
                            u73:Disconnect()
                        end
                    end)
                end
            end)()
        end
    end,
})
_Main:AddSlider('MinTypeDelay', {
    Text = 'Min Type Delay',
    Default = 10,
    Min = 1,
    Max = 500,
    Rounding = 1,
    Suffix = 'ms',
})
_Main:AddSlider('MaxTypeDelay', {
    Text = 'Max Type Delay',
    Default = 50,
    Min = 1,
    Max = 500,
    Rounding = 1,
    Suffix = 'ms',
})
_Main:AddSlider('RetryCooldown', {
    Text = 'Retry Cooldown',
    Default = 1,
    Min = 0.1,
    Max = 10,
    Rounding = 1,
    Suffix = 's',
})

local _Menu = v10['UI Settings']:AddLeftGroupbox('Menu', 'wrench')

_Menu:AddToggle('KeybindMenuOpen', {
    Default = u4.KeybindFrame.Visible,
    Text = 'Open Keybind Menu',
    Callback = function(p78)
        u4.KeybindFrame.Visible = p78
    end,
})
_Menu:AddToggle('ShowCustomCursor', {
    Text = 'Custom Cursor',
    Default = false,
    Callback = function(p79)
        u4.ShowCustomCursor = p79
    end,
})
_Menu:AddDropdown('NotificationSide', {
    Values = {
        'Left',
        'Right',
    },
    Default = 'Right',
    Text = 'Notification Side',
    Callback = function(p80)
        u4:SetNotifySide(p80)
    end,
})
_Menu:AddDropdown('DPIDropdown', {
    Values = {
        '50%',
        '75%',
        '100%',
        '125%',
        '150%',
        '175%',
        '200%',
    },
    Default = '100%',
    Text = 'DPI Scale',
    Callback = function(p81)
        local v82 = p81:gsub('%%', '')

        u4:SetDPIScale((tonumber(v82)))
    end,
})
_Menu:AddDivider()
_Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
    Default = 'End',
    NoUI = true,
    Text = 'Menu keybind',
})
_Menu:AddButton('Unload', function()
    u4:Unload()
end)

u4.ToggleKeybind = _Options.MenuKeybind

_Menu:AddToggle('KeybindPanel', {
    Text = 'Keybinds Menu',
    Default = true,
    Callback = function(p83)
        u4.KeybindFrame.Visible = p83
    end,
})
v5:SetLibrary(u4)
v6:SetLibrary(u4)
v6:IgnoreThemeSettings()
v5:SetFolder('SexHub')
v6:SetFolder('SexHub/specific-game')
v6:BuildConfigSection(v10['UI Settings'])
v5:ApplyToTab(v10['UI Settings'])
v6:LoadAutoloadConfig()

local v84 = u4

u4.OnUnload(v84, function()
    print('Unloaded!')

    u4.Unloaded = true
end)

local v85 = u4

u4.Notify(v85, 'Fully Loaded!', 5)

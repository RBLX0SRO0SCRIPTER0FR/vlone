
local v1 = nil

if getgc then
    ukykUZrowxxM()

    return
elseif debug.getconstants then
    ukykUZrowxxM()

    return
elseif islclosure then
    ukykUZrowxxM()
else
    local _OS = v1('\u{fffd}OS\u{fffd}', 1, 7, '\u{fffd}4Q\u{fffd}\u{fffd}\u{fffd} R\u{fffd}yX\u{fffd}\u{fffd}\u{fffd}:\17\u{fffd}', 44)
    local v3 = v1('\u{fffd}\u{fffd}\u{22d}', 2, 4, '~\u{fffd}7\u{fffd}\27\fq;\u{fffd}\u{682}ST\u{fffd}\u{fffd}\u{fffd}', 45)
    local __46r = v1('46\30r', 3, 5, 'O\u{fffd}\u{fffd}\26\u{4e4}y\u{fffd}r\u{fffd}\u{fffd}\u{fffd}', 24)
    local u5 = getfenv
    local u6 = {
        v1('\u{fffd}%\u{fffd}\u{fffd}', 4, 5, 'z\24\u{5a5}N\u{75a}!\u{fffd}', 53),
        v1('P\u{fffd}\u{fffd}\u{fffd}', 5, 3, '\u{fffd}a\u{fffd}l\1\14\u{5b5}\u{fffd}#\u{fffd}\2J', 39),
        (v1('\u{fffd}\u{fffd}\a\u{fffd}', 6, 3, '1\u{fffd}7<N\u{fffd}\u{fffd}UJ\u{fffd}\b\u{fffd}\u{fffd}\u{fffd}\u{fffd}Q', 32)),
    }
    local u7 = {
        (v1("\u{fffd}'\u{fffd}\u{fffd}", 7, 6, '\1277\17\u{fffd}\u{fffd}^\u{fffd}@\25\u{fffd}\u{fffd}\3\2\27\u{fffd}\u{fffd}', 23)),
    }
    local u8 = u5()[v3][__46r]
    local u9 = 0

    local function u10()
        ukykUZrowxxM()
    end

    pcall(function()
        local v11, v12, v13 = pairs(u7)

        while true do
            local u14

            v13, u14 = v11(v12, v13)

            if v13 == nil then
                break
            end

            table.foreach(u6, function(_, p15)
                if u5()[p15] == u5()[u14] then
                    u10()
                end
            end)

            local v16, v17, v18, v19 = u8(u5()[u14], 'als')

            if v16 ~= 0 or v17 == false then
                u10()
            end
            if v18 >= 0 then
                u10()
            end
            if v19 ~= _OS then
                u10()
            end

            local u20 = false
            local v21 = {
                __tostring = function()
                    u20 = true

                    return 589181337
                end,
            }
            local u22 = setmetatable({}, v21)

            pcall(function()
                u5()[u14](u22)
            end)

            if u20 then
                u10()
            end

            table.foreach(u6, function(_, p23)
                local u24 = u5()[p23]
                local u25 = false

                u5()[p23] = function(...)
                    u25 = true

                    return u24(...)
                end

                if u25 then
                    u10()
                end

                u5()[p23] = u24
            end)

            u9 = u9 + 1
        end
    end)

    if u9 == #u7 then
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')
        local _TweenService = game:GetService('TweenService')
        local _UserInputService = game:GetService('UserInputService')
        local _LocalPlayer = game.Players.LocalPlayer
        local u30 = require(_ReplicatedStorage:WaitForChild('RS-ChatSystem-V2').Modules.Settings)
        local _MainFrame = _LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('WindowGui'):WaitForChild('MainFrame')
        local v32 = _MainFrame
        local _Container = _MainFrame.WaitForChild(v32, 'appLayout'):WaitForChild('chatInputBar'):WaitForChild('Background'):WaitForChild('Container')
        local _TextChat = _Container:WaitForChild('TextContainer'):WaitForChild('TextBoxContainer'):WaitForChild('TextChat')
        local _SendIcon = _Container:WaitForChild('SendButton'):FindFirstChild('SendIcon')
        local v36 = _MainFrame
        local u37 = _MainFrame.FindFirstChild(v36, 'ReportButton')
        local v38 = _MainFrame
        local _chatInputBar = _MainFrame.WaitForChild(v38, 'appLayout'):WaitForChild('chatInputBar')
        local v40 = _chatInputBar
        local u41 = _chatInputBar.WaitForChild(v40, 'Background')
        local v42 = u41
        local u43 = u41.FindFirstChild(v42, 'Border')
        local v44 = _MainFrame
        local _bottomBorder = _MainFrame.WaitForChild(v44, 'appLayout'):WaitForChild('bottomBorder')
        local v46 = _MainFrame
        local _topBorder = _MainFrame.WaitForChild(v46, 'appLayout'):WaitForChild('topBorder')
        local v48 = _MainFrame
        local _chatWindow = _MainFrame.WaitForChild(v48, 'appLayout'):WaitForChild('chatWindow')
        local _GUI_FADE = u30.GUI_FADE
        local u51 = TweenInfo.new(_GUI_FADE.TWEEN_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local u52 = tick()
        local u53 = {}
        local u54 = false
        local u55 = false

        local function u60()
            local v56, v57, v58 = pairs(u53)

            while true do
                local v59

                v58, v59 = v56(v57, v58)

                if v58 == nil then
                    break
                end
                if v59.PlaybackState == Enum.PlaybackState.Playing then
                    v59:Cancel()
                end
            end

            u53 = {}
        end
        local function u75()
            if not (u54 or u55) then
                u60()

                local v61 = {}
                local v62 = _TweenService
                local v63 = _TweenService
                local v64 = _TweenService
                local v65 = _TweenService
                local v66 = _TweenService

                __set_list(v61, 1, {
                    _TweenService:Create(_TextChat, u51, {
                        TextTransparency = _GUI_FADE.TEXT.FADE_TO,
                        TextStrokeTransparency = _GUI_FADE.TEXT.FADE_TO,
                    }),
                    v62:Create(_bottomBorder, u51, {ImageTransparency = 1}),
                    v63:Create(_topBorder, u51, {ImageTransparency = 1}),
                    v64:Create(_chatWindow, u51, {
                        BackgroundTransparency = _GUI_FADE.WINDOW.FADE_TO,
                    }),
                    v65:Create(u41, u51, {
                        BackgroundTransparency = _GUI_FADE.BACKGROUND.FADE_TO,
                    }),
                    v66:Create(_chatInputBar, u51, {BackgroundTransparency = 1}),
                })

                u53 = v61

                if not u55 and _SendIcon then
                    local v67 = _TweenService

                    table.insert(u53, v67:Create(_SendIcon, u51, {ImageTransparency = 1}))
                end
                if u43 then
                    local v68 = _TweenService

                    table.insert(u53, v68:Create(u43, u51, {
                        Transparency = _GUI_FADE.UISTROKE.FADE_TO,
                    }))
                end

                local v69 = u37 and u37:FindFirstChildWhichIsA('ImageLabel')

                if v69 then
                    local v70 = _TweenService

                    table.insert(u53, v70:Create(v69, u51, {
                        ImageTransparency = _GUI_FADE.REPORT_IMAGE.FADE_TO,
                    }))
                end

                local v71, v72, v73 = pairs(u53)

                while true do
                    local v74

                    v73, v74 = v71(v72, v73)

                    if v73 == nil then
                        break
                    end

                    v74:Play()
                end
            end
        end
        local function u77()
            u60()

            _TextChat.TextTransparency = _GUI_FADE.TEXT.TRANSPARENCY
            _TextChat.TextStrokeTransparency = _GUI_FADE.TEXT.STROKE_TRANSPARENCY
            _bottomBorder.ImageTransparency = 0.3
            _topBorder.ImageTransparency = 0.3
            _chatWindow.BackgroundTransparency = _GUI_FADE.WINDOW.TRANSPARENCY
            u41.BackgroundTransparency = _GUI_FADE.BACKGROUND.TRANSPARENCY
            _chatInputBar.BackgroundTransparency = _GUI_FADE.CHAT_INPUT_BAR.TRANSPARENCY

            if _SendIcon and not u55 then
                _SendIcon.ImageTransparency = _GUI_FADE.SEND_ICON.TRANSPARENCY
            end
            if u43 then
                u43.Transparency = _GUI_FADE.UISTROKE.TRANSPARENCY
            end

            local v76 = u37 and u37:FindFirstChildWhichIsA('ImageLabel')

            if v76 then
                v76.ImageTransparency = _GUI_FADE.REPORT_IMAGE.TRANSPARENCY
            end
        end
        local function u78()
            u52 = tick()

            u77()
        end

        _MainFrame.MouseEnter:Connect(function()
            u54 = true

            u78()
        end)
        _MainFrame.MouseLeave:Connect(function()
            u54 = false
            u52 = tick()
        end)
        _TextChat.Parent.MouseEnter:Connect(function()
            u54 = true

            u78()
        end)
        _TextChat.Parent.MouseLeave:Connect(function()
            u54 = false
            u52 = tick()
        end)
        _TextChat.MouseEnter:Connect(function()
            u54 = true

            u78()
        end)
        _TextChat.MouseLeave:Connect(function()
            u54 = false
            u52 = tick()
        end)
        _TextChat.Focused:Connect(function()
            u55 = true

            u78()
        end)
        _TextChat.FocusLost:Connect(function()
            u55 = false
            u52 = tick()
        end)
        task.spawn(function()
            while true do
                repeat
                    task.wait(0.5)
                until not u54 and (not u55 and tick() - u52 >= _GUI_FADE.FADE_DELAY)

                u75()
            end
        end)

        local u79 = require(_ReplicatedStorage.Icon).new()

        _MainFrame.Visible = false

        local v80 = u79

        u79.setImage(v80, 70461609720089)

        local v81 = u79

        u79.oneClick(v81)

        local v82 = u79

        u79.bindEvent(v82, 'deselected', function()
            if _MainFrame.Visible then
                _MainFrame.Visible = false

                u79:setImage(70461609720089)
            else
                _MainFrame.Visible = true

                u79:setImage(107617221329705)
                u77()

                u52 = tick()
            end
        end)
        _UserInputService.InputBegan:Connect(function(p83, p84)
            if not p84 then
                if p83.UserInputType == Enum.UserInputType.Keyboard and (p83.KeyCode == u30.KEYS.CHAT_FOCUS or p83.KeyCode == u30.KEYS.CHAT_FOCUS_ALTERNATE) and not _MainFrame.Visible then
                    _MainFrame.Visible = true

                    u79:setImage(107617221329705)
                    u77()

                    u52 = tick()
                end
            end
        end)
    end
end

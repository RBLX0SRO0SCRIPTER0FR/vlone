
local v1 = 'https://youtu.be/-Djq3QihTyA?si=6Dn-1It60SR_AD_T'
local v2 = nil
local _HttpService = game:GetService('HttpService')
local _ = game:GetService('Players').LocalPlayer
local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')
local _StarterGui = game:GetService('StarterGui')
local u8 = not (syn and syn.request or http_request) and (not request and http)

if u8 then
    u8 = http.request
end
if not u8 then
    error('No supported request function found! This script requires syn.request, http_request, or similar.')
end

local u9 = 'YTPlayerLibrary.json'

local function u11(p10)
    return p10:gsub('[\\/:*?"<>|]', '_')
end
local function u14(p12)
    local v13 = typeof(p12) == 'string' and p12:find('^https?://')

    if v13 then
        v13 = p12:find('%.mp4') or p12:find('googlevideo%.com')
    end

    return v13
end
local function u16(p15)
    return p15:match('youtu%.be/([%w-_]+)') or (p15:match('v=([%w-_]+)') or p15:match('shorts/([%w-_]+)'))
end
local function u20(p17)
    local v18 = u8({
        Url = 'https://ytdlp.online/stream?command=' .. _HttpService:UrlEncode(p17 .. ' --get-title'),
        Method = 'GET',
    })

    if v18 and v18.Body then
        local _datas = v18.Body:match('data:%s*(.-)\n')

        if _datas and #_datas > 0 then
            return u11(_datas) .. '.mp4'
        end
    end

    return 'YouTubeVideo.mp4'
end

local u21 = {
    ['360p'] = '18',
    ['480p'] = '135+140/best[height<=480][ext=mp4]',
    ['720p'] = '22',
    ['1080p'] = '137+140/best[height<=1080][ext=mp4]',
}
local u22 = '360p'

local function u31(p23)
    local v24 = {
        p23 .. ' -f "' .. (u21[u22] or '18') .. '" --get-url',
        p23 .. ' -f "best[ext=mp4][vcodec=h264]" --get-url',
    }
    local v25, v26, v27 = ipairs(v24)

    while true do
        local v28

        v27, v28 = v25(v26, v27)

        if v27 == nil then
            break
        end

        local v29 = u8({
            Url = 'https://ytdlp.online/stream?command=' .. _HttpService:UrlEncode(v28),
            Method = 'GET',
        })

        if v29 and v29.Body then
            local _datashttps = v29.Body:match('data:%s*(https://[^\n]+)')

            if _datashttps and u14(_datashttps) then
                return _datashttps
            end
        end
    end

    return nil, 'Cannot get direct mp4 link.'
end
local function u34(p32)
    local v33 = isfile

    if v33 then
        v33 = isfile(p32)
    end

    return v33
end
local function u40(p35, p36, p37)
    if p37 then
        p37('Downloading video...')
    end

    local v38 = {
        Url = p35,
        Method = 'GET',
        Headers = {
            ['User-Agent'] = 'Mozilla/5.0',
        },
    }
    local v39 = u8(v38)

    if not v39 or (not v39.Body or #v39.Body < 1000) then
        return nil, 'Download failed!'
    end
    if isfile and isfile(p36) then
        delfile(p36)
    end

    writefile(p36, v39.Body)

    return true
end
local function u43(p41)
    local v42 = u16(p41)

    if v42 then
        return 'https://img.youtube.com/vi/' .. v42 .. '/hqdefault.jpg'
    else
        return nil
    end
end
local function u47(p44, p45)
    local v46 = u8({
        Url = p44,
        Method = 'GET',
    })

    if not v46 or (not v46.Body or #v46.Body <= 200) then
        return nil
    end
    if isfile and isfile(p45) then
        delfile(p45)
    end

    writefile(p45, v46.Body)

    return getcustomasset(p45)
end

local u48 = {}
local u49 = 100

local function u61()
    if not listfiles then
        return {}
    end

    local v50 = listfiles('')
    local v51, v52, v53 = ipairs(v50)
    local v54 = {}

    while true do
        local v55

        v53, v55 = v51(v52, v53)

        if v53 == nil then
            break
        end
        if v55:match('YT_.*%.mp4$') then
            local _YT_w__ = v55:match('YT_([%w-_]+)_')

            if _YT_w__ then
                local v57 = 'ytthumb_' .. _YT_w__ .. '.jpg'
                local v58 = isfile

                if v58 then
                    v58 = isfile(v57)
                end

                table.insert(v54, {
                    title = v55:match('([^/\\]+)%.mp4$'),
                    url = 'https://youtu.be/' .. _YT_w__,
                    filename = v55,
                    isLocal = false,
                    thumbPath = v58 and v57 and v57 or nil,
                })
            end
        elseif v55:match('%.mp4$') and not v55:match('^YT_') then
            local v59 = v55 .. '.thumb.png'
            local v60 = isfile

            if v60 then
                v60 = isfile(v59)
            end

            table.insert(v54, {
                title = v55:match('([^/\\]+)%.mp4$'),
                url = nil,
                filename = v55,
                isLocal = true,
                thumbPath = v60 and v59 and v59 or nil,
            })
        end
    end

    return v54
end
local function v64()
    if u34(u9) then
        local v62, v63 = pcall(function()
            return _HttpService:JSONDecode((readfile(u9)))
        end)

        if v62 and type(v63) == 'table' then
            u48 = v63

            print('Loaded library with ' .. #u48 .. ' items')
        else
            print('Failed to load library, scanning for videos...')

            u48 = u61()
        end
    else
        print('No saved library found, scanning for videos...')

        u48 = u61()
    end
end
local function u68()
    local v66, v67 = pcall(function()
        local v65 = _HttpService:JSONEncode(u48)

        writefile(u9, v65)

        return true
    end)

    if v66 then
        print('Library saved with ' .. #u48 .. ' items')
    else
        warn('Failed to save library: ' .. tostring(v67))
    end
end
local function u74(p69)
    if p69.thumbPath and (isfile and isfile(p69.thumbPath)) then
        return getcustomasset(p69.thumbPath)
    elseif p69.isLocal then
        local v70 = p69.filename .. '.thumb.png'

        if not (isfile and isfile(v70)) then
            return 'rbxassetid://6031071050'
        end

        p69.thumbPath = v70

        return getcustomasset(v70)
    else
        if p69.thumb then
            return p69.thumb
        end

        local v71 = u43(p69.url)

        if v71 then
            local v72 = 'ytthumb_' .. (u16(p69.url) or '') .. '.jpg'
            local v73 = u47(v71, v72)

            if v73 then
                p69.thumb = v73
                p69.thumbPath = v72

                return v73
            end
        end

        return 'rbxassetid://6031071050'
    end
end
local function u76()
    local _CurrentCamera = workspace.CurrentCamera

    return not _CurrentCamera and 1 or _CurrentCamera.ViewportSize.Y / 1080
end
local function u79(p77)
    local v78 = u76()

    return UDim2.new(p77.X.Scale, math.floor(p77.X.Offset * v78 + 0.5), p77.Y.Scale, math.floor(p77.Y.Offset * v78 + 0.5))
end
local function u85(p80)
    if p80:IsA('GuiObject') then
        p80.Size = u79(p80.Size)

        if p80.Position then
            p80.Position = u79(p80.Position)
        end
    end

    local v81, v82, v83 = ipairs(p80:GetChildren())

    while true do
        local v84

        v83, v84 = v81(v82, v83)

        if v83 == nil then
            break
        end

        u85(v84)
    end
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'YouTubePlayerUI'
_ScreenGui.Parent = game:GetService('CoreGui')
_ScreenGui.IgnoreGuiInset = true

pcall(function()
    _StarterGui:SetCore('DevConsoleVisible', false)
end)

local _Frame = Instance.new('Frame')

_Frame.Name = 'MainFrame'
_Frame.Parent = _ScreenGui
_Frame.Size = u79(UDim2.new(0, 1100, 0, 450))
_Frame.Position = u79(UDim2.new(0.5, -550, 0.45, -225))
_Frame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
_Frame.BackgroundTransparency = 0.2
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = false

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 18)
_UICorner.Parent = _Frame

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Name = 'BackgroundImage'
_ImageLabel.Parent = _Frame
_ImageLabel.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel.Position = UDim2.new(0, 0, 0, 0)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://15151969069'
_ImageLabel.ScaleType = Enum.ScaleType.Crop
_ImageLabel.ZIndex = 1
_ImageLabel.ImageTransparency = 0.2

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 18)
_UICorner2.Parent = _ImageLabel

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'BlurOverlay'
_Frame2.Parent = _Frame
_Frame2.Size = UDim2.new(1, 0, 1, 0)
_Frame2.Position = UDim2.new(0, 0, 0, 0)
_Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame2.BackgroundTransparency = 0.3
_Frame2.ZIndex = 1

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 18)
_UICorner3.Parent = _Frame2

local _VideoFrame = Instance.new('VideoFrame')

_VideoFrame.Parent = _Frame
_VideoFrame.Size = u79(UDim2.new(0, 670, 0, 378))
_VideoFrame.Position = u79(UDim2.new(0, 18, 0, 18))
_VideoFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_VideoFrame.Looped = true
_VideoFrame.Volume = 1
_VideoFrame.ZIndex = 2

local _UIAspectRatioConstraint = Instance.new('UIAspectRatioConstraint')

_UIAspectRatioConstraint.Parent = _VideoFrame
_UIAspectRatioConstraint.AspectType = Enum.AspectType.FitWithinMaxSize
_UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Width
_UIAspectRatioConstraint.AspectRatio = 1.7777777777777777

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 14)
_UICorner4.Parent = _VideoFrame

local u96 = false
local u97 = nil

local function u98()
    if _VideoFrame.Video and #tostring(_VideoFrame.Video) ~= 0 then
        if u97 then
            _ImageLabel.Image = u97
        end

        _ImageLabel.Visible = true
        u96 = true
    else
        _ImageLabel.Image = 'rbxassetid://15151969069'
    end
end

local v99 = _VideoFrame

_VideoFrame.GetPropertyChangedSignal(v99, 'IsLoaded'):Connect(function()
    if _VideoFrame.IsLoaded then
        u98()
    end
end)

local u100 = false
local u101 = false
local _Frame3 = Instance.new('Frame')

_Frame3.Parent = _Frame
_Frame3.Size = UDim2.new(1, 0, 1, 0)
_Frame3.Position = UDim2.new(0, 0, 0, 0)
_Frame3.BackgroundColor3 = Color3.new(0, 0, 0)
_Frame3.BackgroundTransparency = 0.45
_Frame3.Visible = false
_Frame3.ZIndex = 20
_Frame3.ClipsDescendants = true

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 18)
_UICorner5.Parent = _Frame3

local function u104()
    _Frame3.Visible = true
    u101 = true
    _Frame3.BackgroundTransparency = 1
    _Frame3.Size = UDim2.new(0, 0, 1, 0)

    _TweenService:Create(_Frame3, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 0.45,
    }):Play()
end
local function u106()
    local v105 = _TweenService:Create(_Frame3, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundTransparency = 1,
    })

    v105:Play()
    v105.Completed:Connect(function()
        _Frame3.Visible = false
        u101 = false
    end)
end

local _TextBox = Instance.new('TextBox')

_TextBox.Parent = _Frame3
_TextBox.Size = u79(UDim2.new(0, 520, 0, 52))
_TextBox.Position = u79(UDim2.new(0.5, -260, 0.5, -30))
_TextBox.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.PlaceholderText = 'Enter YouTube URL or local .mp4 path'
_TextBox.Text = ''
_TextBox.ZIndex = 22
_TextBox.ClearTextOnFocus = false
_TextBox.Font = Enum.Font.Arcade
_TextBox.TextSize = 20
_TextBox.ClipsDescendants = true
_TextBox.TextWrapped = false
_TextBox.TextXAlignment = Enum.TextXAlignment.Left
_TextBox.TextTruncate = Enum.TextTruncate.AtEnd
_TextBox.TextEditable = true

local _UICorner6 = Instance.new('UICorner')

_UICorner6.CornerRadius = UDim.new(0, 12)
_UICorner6.Parent = _TextBox

local _Frame4 = Instance.new('Frame')

_Frame4.Parent = _Frame3
_Frame4.Size = u79(UDim2.new(0, 200, 0, 48))
_Frame4.Position = u79(UDim2.new(0.5, 270, 0.5, -90))
_Frame4.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
_Frame4.Visible = true
_Frame4.ZIndex = 22

local _UICorner7 = Instance.new('UICorner')

_UICorner7.CornerRadius = UDim.new(0, 10)
_UICorner7.Parent = _Frame4

local _TextButton = Instance.new('TextButton')

_TextButton.Parent = _Frame4
_TextButton.Size = UDim2.new(1, 0, 1, 0)
_TextButton.Position = UDim2.new(0, 0, 0, 0)
_TextButton.BackgroundTransparency = 1
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Text = 'Quality: ' .. u22
_TextButton.TextSize = 20
_TextButton.Font = Enum.Font.Arcade
_TextButton.ZIndex = 23

local _Frame5 = Instance.new('Frame')

_Frame5.Parent = _Frame3
_Frame5.Size = u79(UDim2.new(0, 200, 0, 168))
_Frame5.Position = u79(UDim2.new(0.5, 270, 0.5, -42))
_Frame5.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
_Frame5.Visible = false
_Frame5.ZIndex = 24

local _UICorner8 = Instance.new('UICorner')

_UICorner8.CornerRadius = UDim.new(0, 10)
_UICorner8.Parent = _Frame5

local v114 = {
    '360p',
    '480p',
    '720p',
    '1080p',
}
local u115 = _Frame3
local u116 = u16
local u117 = u34
local u118 = u21
local u119 = u96
local u120 = u48
local u121 = u85
local u122 = u76
local u123 = u79
local u124 = u101
local u125 = _VideoFrame
local u126 = _ImageLabel
local u127 = u47
local u128 = u97
local u129 = u22
local v130 = {}

for v131 = 1, #v114 do
    local v132 = v131
    local u133 = v114[v132]
    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Parent = _Frame5
    _TextButton2.Size = UDim2.new(1, 0, 0, 32)
    _TextButton2.Position = UDim2.new(0, 0, 0, (v132 - 1) * 32)
    _TextButton2.BackgroundTransparency = 1
    _TextButton2.TextColor3 = Color3.new(1, 1, 1)
    _TextButton2.Text = u133
    _TextButton2.TextSize = 18
    _TextButton2.Font = Enum.Font.Arcade
    _TextButton2.ZIndex = 25

    _TextButton2.MouseButton1Click:Connect(function()
        if not u100 then
            u129 = u133
            _TextButton.Text = 'Quality: ' .. u133
            _Frame5.Visible = false
        end
    end)

    v130[u133] = _TextButton2
end

_TextButton.MouseButton1Click:Connect(function()
    if not u100 then
        _Frame5.Visible = not _Frame5.Visible
    end
end)

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Parent = u115
_TextButton3.Size = u123(UDim2.new(0, 110, 0, 48))
_TextButton3.Position = u123(UDim2.new(0.5, 270, 0.5, -30))
_TextButton3.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
_TextButton3.TextColor3 = Color3.new(1, 1, 1)
_TextButton3.Text = 'OK'
_TextButton3.ZIndex = 22
_TextButton3.Font = Enum.Font.Arcade
_TextButton3.TextSize = 20

local _UICorner9 = Instance.new('UICorner')

_UICorner9.CornerRadius = UDim.new(0, 10)
_UICorner9.Parent = _TextButton3

local _TextButton4 = Instance.new('TextButton')

_TextButton4.Parent = u115
_TextButton4.Size = u123(UDim2.new(0, 110, 0, 48))
_TextButton4.Position = u123(UDim2.new(0.5, 390, 0.5, -30))
_TextButton4.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
_TextButton4.TextColor3 = Color3.new(1, 1, 1)
_TextButton4.Text = 'Cancel'
_TextButton4.ZIndex = 22
_TextButton4.Font = Enum.Font.Arcade
_TextButton4.TextSize = 20

local _UICorner10 = Instance.new('UICorner')

_UICorner10.CornerRadius = UDim.new(0, 10)
_UICorner10.Parent = _TextButton4

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Parent = u115
_TextLabel.Size = u123(UDim2.new(0, 600, 0, 50))
_TextLabel.Position = u123(UDim2.new(0.5, -300, 0.5, 40))
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = ''
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
_TextLabel.TextScaled = true
_TextLabel.ZIndex = 23
_TextLabel.Font = Enum.Font.Arcade

local _ImageLabel2 = Instance.new('ImageLabel')

_ImageLabel2.Parent = u115
_ImageLabel2.Size = u123(UDim2.new(0, 54, 0, 54))
_ImageLabel2.Position = u123(UDim2.new(0.5, -27, 0.5, -120))
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.Image = 'rbxassetid://7733960981'
_ImageLabel2.ZIndex = 25
_ImageLabel2.Visible = false

local u141 = false

local function u143(p142)
    _ImageLabel2.Visible = p142
    u141 = p142
end

spawn(function()
    while true do
        if u141 then
            _ImageLabel2.Rotation = tick() * 180 % 360
        end

        wait(0.03)
    end
end)

local function u145(p144)
    u143(false)
    setInputVisible(true)
    showQualityVisible(true)

    _TextLabel.Text = 'Error: ' .. p144
    _TextLabel.TextColor3 = Color3.fromRGB(255, 40, 40)
    u100 = false
end
local function u147(p146)
    u143(true)

    _TextLabel.Text = p146
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
end

function setInputVisible(p148)
    _TextBox.Visible = p148
    _TextButton3.Visible = p148
    _TextButton4.Visible = p148
end
function showQualityVisible(p149)
    _Frame4.Visible = p149
    _TextButton.Visible = p149
end

local _Frame6 = Instance.new('Frame')

_Frame6.Parent = _Frame
_Frame6.Size = u123(UDim2.new(0, 350, 0, 420))
_Frame6.Position = u123(UDim2.new(0, 730, 0, 15))
_Frame6.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
_Frame6.BackgroundTransparency = 0.1
_Frame6.BorderSizePixel = 0
_Frame6.Visible = true
_Frame6.ZIndex = 3

local _UICorner11 = Instance.new('UICorner')

_UICorner11.CornerRadius = UDim.new(0, 18)
_UICorner11.Parent = _Frame6

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Parent = _Frame6
_ScrollingFrame.Size = UDim2.new(1, -10, 1, -10)
_ScrollingFrame.Position = UDim2.new(0, 5, 0, 5)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.BorderSizePixel = 0
_ScrollingFrame.ScrollBarThickness = 6
_ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(200, 200, 200)
_ScrollingFrame.ZIndex = 4
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)

local _UIGridLayout = Instance.new('UIGridLayout')

_UIGridLayout.Parent = _ScrollingFrame
_UIGridLayout.FillDirection = Enum.FillDirection.Horizontal
_UIGridLayout.CellSize = u123(UDim2.new(0, 78, 0, 56))
_UIGridLayout.CellPadding = u123(UDim2.new(0, 10, 0, 10))
_UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function u159()
    local v154 = _ScrollingFrame
    local v155, v156, v157 = pairs(v154:GetChildren())

    while true do
        local v158

        v157, v158 = v155(v156, v157)

        if v157 == nil then
            break
        end
        if v158:IsA('ImageButton') or v158:IsA('ImageLabel') then
            v158:Destroy()
        end
    end
end

function updateLibraryUI()
    u159()

    local v160, v161, v162 = ipairs(u120)

    while true do
        local u163

        v162, u163 = v160(v161, v162)

        if v162 == nil then
            break
        end

        local _ImageButton = Instance.new('ImageButton')

        _ImageButton.Parent = _ScrollingFrame
        _ImageButton.Size = u123(UDim2.new(0, 78, 0, 56))
        _ImageButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        _ImageButton.BorderSizePixel = 0
        _ImageButton.Image = u74(u163)
        _ImageButton.ZIndex = 12
        _ImageButton.AutoButtonColor = true
        _ImageButton.ImageTransparency = 0

        local _UICorner12 = Instance.new('UICorner')

        _UICorner12.CornerRadius = UDim.new(0, 11)
        _UICorner12.Parent = _ImageButton

        _ImageButton.MouseButton1Click:Connect(function()
            if not (u100 or u124) then
                u115.Visible = false
                _TextLabel.Text = ''

                loadVideoFrom(u163.url or u163.filename, u163.title, true)
            end
        end)
    end

    local v166 = #u120
    local v167 = math.floor(_ScrollingFrame.AbsoluteSize.X / (_UIGridLayout.CellSize.X.Offset + _UIGridLayout.CellPadding.X.Offset))
    local v168 = v167 < 1 and 1 or v167
    local v169 = math.ceil(v166 / v168) * (_UIGridLayout.CellSize.Y.Offset + _UIGridLayout.CellPadding.Y.Offset) + _UIGridLayout.CellPadding.Y.Offset

    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, v169)
end

local function u180(p170, p171, p172, p173)
    local v174, v175, v176 = ipairs(u120)

    while true do
        local v177

        v176, v177 = v174(v175, v176)

        if v176 == nil then
            break
        end
        if not p173 and u116(v177.url) == u116(p171) or p173 and v177.filename == p172 then
            table.remove(u120, v176)

            break
        end
    end

    local v178 = nil

    if p173 then
        if p173 then
            v178 = p172 .. '.thumb.png'
        end
    else
        local v179 = u116(p171)

        if v179 then
            v178 = 'ytthumb_' .. v179 .. '.jpg'
        end
    end

    table.insert(u120, 1, {
        title = p170,
        url = p171,
        filename = p172,
        isLocal = p173,
        thumbPath = v178,
    })

    if u49 < #u120 then
        table.remove(u120)
    end

    updateLibraryUI()
    u68()
end
local function u182(p181)
    if p181 then
        u126.Image = p181
        u128 = p181
    end

    u126.Visible = true
end

function loadBackgroundImage(p183)
    if p183:find('youtube') or p183:find('youtu.be') then
        local v184 = u116(p183)
        local v185 = v184 and u127('https://img.youtube.com/vi/' .. v184 .. '/maxresdefault.jpg', 'ytthumb_bg_' .. v184 .. '.jpg')

        if v185 then
            u126.Image = v185
            u128 = v185

            return v185
        end
    end

    u126.Image = 'rbxassetid://15151969069'

    return nil
end
function loadVideoFrom(p186, p187, p188)
    u100 = true
    u125.Playing = false
    u115.Visible = true
    u124 = true

    setInputVisible(false)
    showQualityVisible(false)

    _Frame5.Visible = false

    u147('Loading video...')

    local v189 = loadBackgroundImage(p186)
    local _mp4 = p186:find('%.mp4$')

    if _mp4 then
        _mp4 = not p186:find('^https?://')
    end
    if _mp4 then
        if u117(p186) then
            local v191 = p187 or p186

            u143(false)
            setInputVisible(true)
            showQualityVisible(true)

            _TextLabel.Text = ''
            u125.Video = getcustomasset(p186)
            u125.TimePosition = 0
            u119 = true

            u182(v189)

            u125.Playing = true

            wait(0.1)
            u106()

            u100 = false

            if not p188 then
                u180(v191, p186, p186, true)
            end
        else
            setInputVisible(true)
            showQualityVisible(true)
            u145("Local file '" .. p186 .. "' not found!")

            u115.Visible = true
            u100 = false
        end
    else
        local v192 = u116(p186)

        if v192 then
            local v193 = 'YT_' .. v192 .. '_' .. (u118[u129] or '18') .. '.mp4'

            if u117(v193) then
                u143(false)
                setInputVisible(true)
                showQualityVisible(true)

                _TextLabel.Text = ''
                u125.Video = getcustomasset(v193)
                u125.TimePosition = 0
                u119 = true

                u182(v189)

                u125.Playing = true

                wait(0.1)
                u106()

                u100 = false

                if not p188 then
                    u180(p187 or v193, p186, v193, false)
                end

                return
            else
                local v194 = u20(p186)

                if not v194 or v194 == '' then
                    v194 = v193
                end

                u147('Getting mp4 link...')

                local v195, v196 = u31(p186)

                if v195 then
                    u147('Downloading video...')

                    local v197, v198 = u40(v195, v193, u147)

                    if v197 then
                        u143(false)
                        setInputVisible(true)
                        showQualityVisible(true)

                        _TextLabel.Text = ''
                        u125.Video = getcustomasset(v193)
                        u125.TimePosition = 0
                        u119 = true

                        u182(v189)

                        u125.Playing = true

                        wait(0.1)
                        u106()

                        u100 = false

                        if not p188 then
                            u180(v194, p186, v193, false)
                        end
                    else
                        setInputVisible(true)
                        showQualityVisible(true)
                        u145(v198 or 'Download error')

                        u115.Visible = true
                        u100 = false
                    end
                else
                    setInputVisible(true)
                    showQualityVisible(true)
                    u145(v196 or 'Unknown error getting mp4 link')

                    u115.Visible = true
                    u100 = false

                    return
                end
            end
        else
            setInputVisible(true)
            showQualityVisible(true)
            u145('Could not extract YouTube ID from URL.')

            u115.Visible = true
            u100 = false

            return
        end
    end
end

local _Frame7 = Instance.new('Frame')

_Frame7.Parent = _Frame
_Frame7.Size = u123(UDim2.new(0, 670, 0, 38))
_Frame7.Position = u123(UDim2.new(0, 18, 0, 400))
_Frame7.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame7.BorderSizePixel = 0
_Frame7.ZIndex = 2

local _UICorner13 = Instance.new('UICorner')

_UICorner13.CornerRadius = UDim.new(0, 10)
_UICorner13.Parent = _Frame7

local _TextButton5 = Instance.new('TextButton')

_TextButton5.Parent = _Frame7
_TextButton5.Size = u123(UDim2.new(0, 60, 0, 30))
_TextButton5.Position = u123(UDim2.new(0, 10, 0, 4))
_TextButton5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton5.Text = '\u{2023}'
_TextButton5.TextSize = 16
_TextButton5.Font = Enum.Font.Arcade
_TextButton5.AutoButtonColor = false
_TextButton5.ZIndex = 3

local _UICorner14 = Instance.new('UICorner')

_UICorner14.CornerRadius = UDim.new(0, 8)
_UICorner14.Parent = _TextButton5

_TextButton5.MouseButton1Click:Connect(function()
    if not (u100 or u124) then
        u125.Playing = not u125.Playing
        _TextButton5.Text = u125.Playing and 'II' or '\u{2023}'
    end
end)

local _TextButton6 = Instance.new('TextButton')

_TextButton6.Parent = _Frame7
_TextButton6.Size = u123(UDim2.new(0, 32, 0, 30))
_TextButton6.Position = u123(UDim2.new(0, 80, 0, 4))
_TextButton6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton6.Text = '<'
_TextButton6.TextSize = 20
_TextButton6.Font = Enum.Font.Arcade
_TextButton6.ZIndex = 3

local _UICorner15 = Instance.new('UICorner')

_UICorner15.CornerRadius = UDim.new(0, 8)
_UICorner15.Parent = _TextButton6

_TextButton6.MouseButton1Click:Connect(function()
    if not (u100 or u124) then
        if u125.TimeLength > 0 then
            u125.TimePosition = math.max(0, u125.TimePosition - 5)
        end
    end
end)

local _TextButton7 = Instance.new('TextButton')

_TextButton7.Parent = _Frame7
_TextButton7.Size = u123(UDim2.new(0, 32, 0, 30))
_TextButton7.Position = u123(UDim2.new(0, 116, 0, 4))
_TextButton7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton7.Text = '>'
_TextButton7.TextSize = 20
_TextButton7.Font = Enum.Font.Arcade
_TextButton7.ZIndex = 3

local _UICorner16 = Instance.new('UICorner')

_UICorner16.CornerRadius = UDim.new(0, 8)
_UICorner16.Parent = _TextButton7

_TextButton7.MouseButton1Click:Connect(function()
    if not (u100 or u124) then
        if u125.TimeLength > 0 then
            u125.TimePosition = math.min(u125.TimeLength, u125.TimePosition + 5)
        end
    end
end)

local _TextButton8 = Instance.new('TextButton')

_TextButton8.Parent = _Frame7
_TextButton8.Size = u123(UDim2.new(0, 110, 0, 30))
_TextButton8.Position = u123(UDim2.new(0, 160, 0, 4))
_TextButton8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton8.TextColor3 = Color3.new(1, 1, 1)
_TextButton8.Text = 'Add+'
_TextButton8.TextSize = 16
_TextButton8.Font = Enum.Font.Arcade
_TextButton8.AutoButtonColor = false
_TextButton8.ZIndex = 3

local _UICorner17 = Instance.new('UICorner')

_UICorner17.CornerRadius = UDim.new(0, 8)
_UICorner17.Parent = _TextButton8

local _Frame8 = Instance.new('Frame')

_Frame8.Parent = _Frame7
_Frame8.Size = u123(UDim2.new(0, 280, 0, 8))
_Frame8.Position = u123(UDim2.new(0, 280, 0, 15))
_Frame8.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_Frame8.BorderSizePixel = 0
_Frame8.ZIndex = 3

local _UICorner18 = Instance.new('UICorner')

_UICorner18.CornerRadius = UDim.new(1, 0)
_UICorner18.Parent = _Frame8

local _Frame9 = Instance.new('Frame')

_Frame9.Parent = _Frame8
_Frame9.Size = u123(UDim2.new(0, 18, 1, 0))
_Frame9.Position = u123(UDim2.new(0, 0, 0, 0))
_Frame9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame9.BackgroundTransparency = 0.16
_Frame9.ZIndex = 4

local _UICorner19 = Instance.new('UICorner')

_UICorner19.CornerRadius = UDim.new(1, 0)
_UICorner19.Parent = _Frame9

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Parent = _Frame7
_TextLabel2.Size = u123(UDim2.new(0, 90, 0, 24))
_TextLabel2.Position = u123(UDim2.new(0, 580, 0, 7))
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.Text = '0:00/0:00'
_TextLabel2.TextScaled = true
_TextLabel2.ZIndex = 20
_TextLabel2.Font = Enum.Font.Arcade

local function u218(p214)
    local v215 = math.floor(p214 or 0)
    local v216 = math.floor(v215 / 60)
    local v217 = v215 % 60

    return string.format('%d:%02d', v216, v217)
end

local u219 = false

_G._sliderDragging = false

_Frame9.InputBegan:Connect(function(p220)
    if not (u100 or u124) then
        if p220.UserInputType == Enum.UserInputType.MouseButton1 or p220.UserInputType == Enum.UserInputType.Touch then
            u219 = true
            _G._sliderDragging = true
        end
    end
end)
_Frame9.InputEnded:Connect(function(p221)
    if p221.UserInputType == Enum.UserInputType.MouseButton1 or p221.UserInputType == Enum.UserInputType.Touch then
        u219 = false
        _G._sliderDragging = false
    end
end)
_UserInputService.InputChanged:Connect(function(p222)
    if u219 and (p222.UserInputType == Enum.UserInputType.MouseMovement or p222.UserInputType == Enum.UserInputType.Touch) then
        if u124 then
            u219 = false
            _G._sliderDragging = false

            return
        end

        local v223 = p222.Position.X - _Frame8.AbsolutePosition.X
        local v224 = math.clamp(v223 / _Frame8.AbsoluteSize.X, 0, 1)

        _Frame9.Position = UDim2.new(v224, 0, 0, 0)

        if u125.TimeLength > 0 then
            u125.TimePosition = v224 * u125.TimeLength
        end
    end
end)
_RunService.RenderStepped:Connect(function()
    if u125.Playing and (u125.TimeLength > 0 and not u219) then
        local v225 = u125.TimePosition / u125.TimeLength

        _Frame9.Position = UDim2.new(v225, 0, 0, 0)
    end
    if u125.TimeLength <= 0 then
        _TextLabel2.Text = u218(0) .. '/' .. u218(0)
    else
        _TextLabel2.Text = u218(u125.TimePosition) .. '/' .. u218(u125.TimeLength)
    end

    _TextButton5.Text = u125.Playing and 'II' or '\u{2023}'
end)
_TextButton8.MouseButton1Click:Connect(function()
    if not (u100 or u124) then
        u104()
        setInputVisible(true)
        showQualityVisible(true)

        _Frame5.Visible = false
        _TextBox.Text = ''

        _TextBox:CaptureFocus()
        u147('')
    end
end)
_TextButton4.MouseButton1Click:Connect(function()
    if not u100 then
        u106()
        setInputVisible(true)
        showQualityVisible(true)

        _Frame5.Visible = false

        u147('')
    end
end)
_TextButton3.MouseButton1Click:Connect(function()
    if not u100 then
        local _Text = _TextBox.Text

        if _Text and #_Text > 3 then
            setInputVisible(false)
            showQualityVisible(false)

            _Frame5.Visible = false

            loadVideoFrom(_Text)
        else
            u145('You did not enter a URL or path')
        end
    end
end)
_TextBox.FocusLost:Connect(function(p227)
    if not u100 then
        if p227 then
            local _Text2 = _TextBox.Text

            if _Text2 and #_Text2 > 3 then
                setInputVisible(false)
                showQualityVisible(false)

                _Frame5.Visible = false

                loadVideoFrom(_Text2)
            else
                u145('You did not enter a URL or path')
            end
        end
    end
end)

local u229 = u122()

_RunService.RenderStepped:Connect(function()
    local v230 = u122()

    if math.abs(v230 - u229) > 0.01 then
        u121(_Frame)

        u229 = v230
    end
end)
v64()
updateLibraryUI()

if #u120 <= 0 then
    if v2 and #v2 > 0 then
        loadVideoFrom(v2)
    else
        loadVideoFrom(v1)
    end
else
    loadVideoFrom(u120[1].url or u120[1].filename, u120[1].title, true)
end

local _TextButton9 = Instance.new('TextButton')

_TextButton9.Name = 'YT_ToggleBtn'
_TextButton9.Parent = _ScreenGui
_TextButton9.Size = UDim2.new(0, 110, 0, 38)
_TextButton9.AnchorPoint = Vector2.new(0, 1)
_TextButton9.Position = UDim2.new(0, 8, 1, -8)
_TextButton9.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton9.TextColor3 = Color3.new(1, 1, 1)
_TextButton9.Text = 'HIDE'
_TextButton9.TextSize = 20
_TextButton9.Font = Enum.Font.Arcade
_TextButton9.AutoButtonColor = true
_TextButton9.Visible = true
_TextButton9.ZIndex = 100

local _UICorner20 = Instance.new('UICorner')

_UICorner20.CornerRadius = UDim.new(0, 12)
_UICorner20.Parent = _TextButton9

local u233 = true

_TextButton9.MouseButton1Click:Connect(function()
    u233 = not u233
    _Frame.Visible = u233
    _TextButton9.Text = u233 and 'HIDE' or 'SHOW'
end)

_Frame.Visible = true
_TextButton9.Text = 'HIDE'

print('Script by linhmc_new')

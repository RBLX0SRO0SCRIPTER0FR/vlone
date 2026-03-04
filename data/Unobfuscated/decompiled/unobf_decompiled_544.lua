
local _Players = game:GetService('Players')
local _TweenService = game:GetService('TweenService')
local _UserInputService = game:GetService('UserInputService')
local _ = _Players.LocalPlayer
local u4 = {}
local u5 = {}
local u6 = {}
local u7 = {
    3614090360,
    3905402710,
    606105819,
    3250441966,
    4118548399,
    1200080426,
    2821735955,
    4249261313,
    1770035416,
    2336552879,
    4294925233,
    2304563134,
    1804603682,
    4254626195,
    2792965006,
    1236535329,
    4129170786,
    3225465664,
    643717713,
    3921069994,
    3593408605,
    38016083,
    3634488961,
    3889429448,
    568446438,
    3275163606,
    4107603335,
    1163531501,
    2850285829,
    4243563512,
    1735328473,
    2368359562,
    4294588738,
    2272392833,
    1839030562,
    4259657740,
    2763975236,
    1272893353,
    4139469664,
    3200236656,
    681279174,
    3936430074,
    3572445317,
    76029189,
    3654602809,
    3873151461,
    530742520,
    3299628645,
    4096336452,
    1126891415,
    2878612391,
    4237533241,
    1700485571,
    2399980690,
    4293915773,
    2240044497,
    1873313359,
    4264355552,
    2734768916,
    1309151649,
    4149444226,
    3174756917,
    718787259,
    3951481745,
}

local function u12(p8, p9)
    local v10 = bit32.band(p8, 65535) + bit32.band(p9, 65535)
    local v11 = bit32.rshift(p8, 16) + bit32.rshift(p9, 16) + bit32.rshift(v10, 16)

    return bit32.bor(bit32.lshift(v11, 16), bit32.band(v10, 65535))
end
local function u15(p13, p14)
    return bit32.bor(bit32.lshift(p13, p14), bit32.rshift(p13, 32 - p14))
end
local function u19(p16, p17, p18)
    return bit32.bor(bit32.band(p16, p17), bit32.band(bit32.bnot(p16), p18))
end
local function u23(p20, p21, p22)
    return bit32.bor(bit32.band(p20, p22), bit32.band(p21, bit32.bnot(p22)))
end
local function u27(p24, p25, p26)
    return bit32.bxor(p24, bit32.bxor(p25, p26))
end
local function u31(p28, p29, p30)
    return bit32.bxor(p29, bit32.bor(p28, bit32.bnot(p30)))
end

function u4.sum(p32)
    local v33 = #p32
    local v34 = p32 .. '\u{fffd}'
    local v35 = 1732584193
    local v36 = 4023233417
    local v37 = 2562383102
    local v38 = 271733878

    while#v34 % 64 ~= 56 do
        v34 = v34 .. '\0'
    end

    local v39 = v33 * 8
    local v40 = ''

    for v41 = 0, 7 do
        v40 = v40 .. string.char(bit32.band(bit32.rshift(v39, v41 * 8), 255))
    end

    local v42 = v34 .. v40

    for v43 = 1, #v42, 64 do
        local v44 = v42:sub(v43, v43 + 63)
        local v45 = {}

        for v46 = 0, 15 do
            local v47, v48, v49, v50 = v44:byte(v46 * 4 + 1, v46 * 4 + 4)

            v45[v46] = bit32.bor(v47, bit32.lshift(v48, 8), bit32.lshift(v49, 16), bit32.lshift(v50, 24))
        end

        local v51 = v37
        local v52 = v36
        local v53 = v35
        local v54 = v38
        local v55 = {
            7,
            12,
            17,
            22,
            5,
            9,
            14,
            20,
            4,
            11,
            16,
            23,
            6,
            10,
            15,
            21,
        }

        for v56 = 0, 63 do
            local v57, v58, v59

            if v56 < 16 then
                v57 = u19(v36, v37, v38)
                v58 = v56 % 4
                v59 = v56
            elseif v56 < 32 then
                v57 = u23(v36, v37, v38)
                v59 = (1 + 5 * v56) % 16
                v58 = 4 + v56 % 4
            elseif v56 < 48 then
                v57 = u27(v36, v37, v38)
                v59 = (5 + 3 * v56) % 16
                v58 = 8 + v56 % 4
            else
                v57 = u31(v36, v37, v38)
                v59 = 7 * v56 % 16
                v58 = 12 + v56 % 4
            end

            local v60 = u12(v36, (u15(u12(u12(u12(v35, v57), v45[v59]), u7[v56 + 1]), v55[v58 + 1])))

            v35 = v38
            v38 = v37
            v37 = v36
            v36 = v60
        end

        v35 = u12(v35, v53)
        v36 = u12(v36, v52)
        v37 = u12(v37, v51)
        v38 = u12(v38, v54)
    end

    local function v64(p61)
        local v62 = ''

        for v63 = 0, 3 do
            v62 = v62 .. string.char(bit32.band(bit32.rshift(p61, v63 * 8), 255))
        end

        return v62
    end

    return v64(v35) .. v64(v36) .. v64(v37) .. v64(v38)
end
function u5.new(p65, p66, p67)
    if #p65 > 64 then
        p65 = p67(p65)
    end

    local v68 = ''
    local v69 = ''

    for v70 = 1, 64 do
        local v71 = v70 > #p65 and 0 or (string.byte(p65, v70) or 0)

        v68 = v68 .. string.char(bit32.bxor(v71, 92))
        v69 = v69 .. string.char(bit32.bxor(v71, 54))
    end

    return p67(v68 .. p67(v69 .. p66))
end

local u72 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'

function u6.encode(p73)
    return (p73:gsub('.', function(p74)
        local v75 = p74:byte()
        local v76 = ''

        for v77 = 8, 1, -1 do
            v76 = v76 .. (v75 % 2 ^ v77 - v75 % 2 ^ (v77 - 1) > 0 and '1' or '0')
        end

        return v76
    end) .. '0000'):gsub('%d%d%d?%d?%d?%d?', function(p78)
        if #p78 < 6 then
            return ''
        end

        local v79 = 0

        for v80 = 1, 6 do
            v79 = v79 + (p78:sub(v80, v80) == '1' and 2 ^ (6 - v80) or 0)
        end

        return u72:sub(v79 + 1, v79 + 1)
    end) .. ({
        '',
        '==',
        '=',
    })[#p73 % 3 + 1]
end

local function u94(p81)
    local v82 = {}

    for v83 = 1, 16 do
        v82[v83] = math.random(0, 255)
    end

    v82[7] = bit32.bor(bit32.band(v82[7], 15), 64)
    v82[9] = bit32.bor(bit32.band(v82[9], 63), 128)

    local v84 = ''

    for v85 = 1, 16 do
        v84 = v84 .. string.char(v82[v85])
    end

    local __02x02x02x02x02x02x02x02x02x02x02x02x02x02x02x02x = string.format('%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x', table.unpack(v82))
    local v87 = ''

    for _ = 1, 8 do
        v87 = v87 .. string.char(p81 % 256)
        p81 = math.floor(p81 / 256)
    end

    local v88 = v84 .. v87
    local v89 = u5.new('e4Yn8ckbCJtw2sv7qmbg', v88, u4.sum) .. v88
    local v90 = u6.encode(v89):gsub('+', '-'):gsub('/', '_')
    local u91 = 0
    local v92, v93 = v90:gsub('=', function()
        u91 = u91 + 1

        return ''
    end)

    _ = v93

    return v92 .. tostring(u91), __02x02x02x02x02x02x02x02x02x02x02x02x02x02x02x02x
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'ScriXatHub (Private Server)'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 320, 0, 180)
_Frame.Position = UDim2.new(0.5, -160, 0.5, -90)
_Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 14)
_UICorner.Parent = _Frame

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Color = Color3.fromRGB(255, 170, 0)
_UIStroke.Thickness = 2
_UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_UIStroke.Parent = _Frame

local u99 = nil
local u100 = nil
local u101 = nil
local u102 = nil

local function u105(p103)
    local v104 = p103.Position - u101

    _Frame.Position = UDim2.new(u102.X.Scale, u102.X.Offset + v104.X, u102.Y.Scale, u102.Y.Offset + v104.Y)
end

_Frame.InputBegan:Connect(function(p106)
    if p106.UserInputType == Enum.UserInputType.MouseButton1 or p106.UserInputType == Enum.UserInputType.Touch then
        u99 = true
        u101 = p106.Position
        u102 = _Frame.Position

        p106.Changed:Connect(function()
            if p106.UserInputState == Enum.UserInputState.End then
                u99 = false
            end
        end)
    end
end)
_Frame.InputChanged:Connect(function(p107)
    if p107.UserInputType == Enum.UserInputType.MouseMovement or p107.UserInputType == Enum.UserInputType.Touch then
        u100 = p107
    end
end)
_UserInputService.InputChanged:Connect(function(p108)
    if p108 == u100 and u99 then
        u105(p108)
    end
end)
_TweenService:Create(_Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    Position = _Frame.Position,
}):Play()

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(0, 80, 0, 80)
_ImageLabel.Position = UDim2.new(0.05, 0, 0.15, 0)
_ImageLabel.Image = 'rbxassetid://128313490796499'
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(0, 200, 0, 35)
_TextLabel.Position = UDim2.new(0.35, 0, 0.2, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'ScriXat Hub'
_TextLabel.TextColor3 = Color3.fromRGB(255, 170, 0)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 24
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.Parent = _Frame

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(0, 200, 0, 25)
_TextLabel2.Position = UDim2.new(0.35, 0, 0.42, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'Private Server'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 200, 0)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextSize = 16
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0.75, 0, 0, 16)
_Frame2.Position = UDim2.new(0.5, 0, 0.8, 0)
_Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 8)
_UICorner2.Parent = _Frame2

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(0, 0, 1, 0)
_Frame3.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
_Frame3.BorderSizePixel = 0
_Frame3.Parent = _Frame2

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 8)
_UICorner3.Parent = _Frame3

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(1, 0, 0, 20)
_TextLabel3.Position = UDim2.new(0.5, 0, -1, 0)
_TextLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Text = '0%'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 200, 0)
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.TextSize = 16
_TextLabel3.Parent = _Frame2

local function v119()
    local v117 = {
        '',
        '.',
        '..',
        '...',
    }
    local v118 = 1

    while true do
        _TextLabel2.Text = 'Private Server' .. v117[v118]
        v118 = v118 % #v117 + 1

        task.wait(0.4)
    end
end
local function v125()
    local v120 = nil
    local v121 = nil

    for v122 = 0, 100, 2 do
        _Frame3.Size = UDim2.new(v122 / 100, 0, 1, 0)
        _TextLabel3.Text = v122 .. '%'

        if v122 == 96 then
            local v123

            v121, v123 = u94(game.PlaceId)
            _ = v123
            v120 = game.PlaceId

            local _localaccesscodeslocalplaceidsgameRobloxReplicatedStorageContactListIrisInviteTeleportFireServerplaceidaccesscode = string.format('local accesscode = "%s"\nlocal placeid = "%s"\ngame.RobloxReplicatedStorage.ContactListIrisInviteTeleport:FireServer(placeid, "", accesscode)', v121, v120)

            setclipboard(_localaccesscodeslocalplaceidsgameRobloxReplicatedStorageContactListIrisInviteTeleportFireServerplaceidaccesscode)
        end

        task.wait(0.05)
    end

    _TextLabel3.Text = '100%'
    _Frame3.Size = UDim2.new(1, 0, 1, 0)

    game.RobloxReplicatedStorage.ContactListIrisInviteTeleport:FireServer(v120, '', v121)
end

coroutine.wrap(v119)()
coroutine.wrap(v125)()

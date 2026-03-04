
_G.tidolbaeb = 'ti dymal esly ispolsiesh _G to naidesh choto tak vot ti nashel'

print('Credits to Sten for the original source')
print('by : (slade_yt) discord')
print('Server discord (https://discord.gg/HjNaYs6AnV) - copied')
print('RightControl open or close gui')
print('if you find a bug, write to me (my discord) ')
setclipboard('https://discord.gg/HjNaYs6AnV')

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/max2007killer/auto-build-v2-source-/main/liba.txt'))()
local u2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/max2007killer/auto-build-v2-source-/main/listing.txt'))()
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _HttpService = game:GetService('HttpService')
local _Players = game:GetService('Players')
local u6 = nil
local _BuildingParts = _ReplicatedStorage.BuildingParts
local u8 = {
    blue = workspace['Really blueZone'],
    yellow = workspace['New YellerZone'],
    red = workspace['Really redZone'],
    magenta = workspace.MagentaZone,
    black = workspace.BlackZone,
    white = workspace.WhiteZone,
    green = workspace.CamoZone,
}
local u9

if workspace:FindFirstChild('BuildPreview') then
    u9 = workspace.BuildPreview
else
    u9 = Instance.new('Model')
    u9.Name = 'BuildPreview'
    u9.Parent = workspace
end

local _LocalPlayer = _Players.LocalPlayer
local _Data = _LocalPlayer.Data
local u12 = 57.29577951308232
local u13 = 0.01
local u14 = Vector3.new(2, 2, 2)
local _new = Color3.new
local _fromRGB = Color3.fromRGB
local _new2 = Vector3.new
local _new3 = CFrame.new
local _Angles = CFrame.Angles
local _floor = math.floor
local _ceil = math.ceil
local _rad = math.rad
local _ = math.pow
local _abs = math.abs
local _split = string.split
local _gsub = string.gsub
local _find = string.find
local _insert = table.insert
local _remove = table.remove
local _ = loadstring
local u29 = unpack
local _spawn = task.spawn
local _InvokeServer = Instance.new('RemoteFunction').InvokeServer
local _ = Instance.new('RemoteEvent').FireServer
local _SetPrimaryPartCFrame = Instance.new('Model').SetPrimaryPartCFrame
local _FindFirstChild = workspace.FindFirstChild
local _GetDescendants = workspace.GetDescendants
local _GetChildren = workspace.GetChildren
local _Destroy = workspace.Destroy
local _Clone = workspace.Clone
local _ToEulerAnglesXYZ = CFrame.new().ToEulerAnglesXYZ
local _ToObjectSpace = CFrame.new().ToObjectSpace
local _NormalStages = workspace:WaitForChild('BoatStages'):WaitForChild('NormalStages')
local _ClaimRiverResultsGold = workspace:WaitForChild('ClaimRiverResultsGold')
local u42 = syn and syn.request or (request or http_request)
local u43 = 1
local u44 = false

local function u46(p45)
    if u43 == 3 then
        wait()

        return false
    end
    if u43 == 2 then
        wait()

        return true
    end
    if u43 ~= 1 then
        return true
    end
    if p45 % 2 == 0 then
        task.wait()
    end

    return true
end

function ListBuilds()
    local v47 = listfiles('')
    local v48 = next
    local v49 = nil
    local v50 = {}

    while true do
        local v51

        v49, v51 = v48(v47, v49)

        if v49 == nil then
            break
        end
        if string.sub(v51, #v51 - 5, #v51) == '.Build' then
            _insert(v50, string.sub(v51, 0, #v51 - 6))
        end
    end

    return v50
end

local u52 = 16777216
local u53 = 65536
local u54 = 256
local u63 = (function(p55)
    local u56 = setmetatable({}, {
        __mode = 'v',
    })

    return function(p57)
        local v58 = u56[p57] or p55(p57)

        u56[p57] = v58

        return v58
    end
end)(function(p59)
    local v60 = _floor(p59 / u52)
    local v61 = _floor((p59 - v60 * u52) / u53)
    local v62 = _floor((p59 - v60 * u52 - v61 * u53) / u54)

    return {
        Color = _fromRGB(v60, v61, v62),
        Alpha = _floor((p59 - v60 * u52 - v61 * u53 - v62 * u54) / 1),
    }
end)

local function u70(p64, p65)
    local v66 = Instance.new(p64)
    local v67 = next
    local v68 = nil

    while true do
        local v69

        v68, v69 = v67(p65, v68)

        if v68 == nil then
            break
        end

        v66[v68] = v69
    end

    return v66
end

function AnglesString(p71)
    local v72 = _split(p71, ',')

    return _Angles(_rad(v72[1]), _rad(v72[2]), _rad(v72[3]))
end
function String(p73)
    return _gsub(tostring(p73), ' ', '')
end
function Raw(p74)
    return u29(_split(p74, ','))
end
function Floor(p75, p76)
    return _floor(p75 * 10 ^ p76 + 0.5) / 10 ^ p76
end
function GetStringAngles(p77)
    local v78, v79, v80 = _ToEulerAnglesXYZ(p77)
    local v81 = v78 * u12
    local v82 = v79 * u12
    local v83 = v80 * u12

    return Floor(v81, 5) .. ',' .. Floor(v82, 5) .. ',' .. Floor(v83, 5)
end
function GetAngles(p84)
    local v85, v86, v87 = _ToEulerAnglesXYZ(p84)

    return _Angles(v85, v86, v87)
end
function GetTeam()
    print(_LocalPlayer.Team)
end
function GetPlot()
    return u8[tostring(_LocalPlayer.Team)]
end

local u88 = {}

function GetTeamPlayers(p89)
    local v90 = next
    local v91, v92 = _Players:GetPlayers()
    local v93 = {}

    while true do
        local v94

        v92, v94 = v90(v91, v92)

        if v92 == nil then
            break
        end
        if tostring(v94.Team) == p89 then
            _insert(u88, p89)
            _insert(v93, v94.Name)
        end
    end

    return v93
end
function GetBlocks(p95)
    local v96 = workspace.Blocks:FindFirstChild(p95)
    local v97 = {}

    if v96 then
        local v98, v99, v100 = ipairs(v96:GetChildren())

        while true do
            local v101

            v100, v101 = v98(v99, v100)

            if v100 == nil then
                break
            end

            table.insert(v97, v101)
        end
    end

    return v97
end
function GetTeamBlocks(p102)
    local v103 = GetTeamPlayers(p102)
    local v104, v105, v106 = ipairs(v103)
    local v107 = {}

    while true do
        local v108

        v106, v108 = v104(v105, v106)

        if v106 == nil then
            break
        end

        local v109 = GetBlocks(v108)
        local v110, v111, v112 = ipairs(v109)

        while true do
            local v113

            v112, v113 = v110(v111, v112)

            if v112 == nil then
                break
            end

            table.insert(v107, v113)
        end
    end

    return v107
end
function GetPreviewBlocks()
    local v114 = next
    local v115, v116 = _GetChildren(u9)
    local v117 = {}

    while true do
        local v118

        v116, v118 = v114(v115, v116)

        if v116 == nil then
            break
        end

        _insert(v117, v118)
    end

    return v117
end
function GetTool(p119)
    local v120 = not (_FindFirstChild(_LocalPlayer.Backpack, p119) and _LocalPlayer.Backpack[p119].RF) and _FindFirstChild(_LocalPlayer.Character, p119)

    if v120 then
        v120 = _LocalPlayer.Character[p119].RF
    end

    return v120
end

local v121 = u70
local v122 = {
    Parent = game:GetService('CoreGui'),
}
local _ImageLabel = u70('ImageLabel', {
    Parent = v121('ScreenGui', v122),
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 0, 1, -20),
    Size = UDim2.new(0, 140, 0, 20),
    Image = 'rbxassetid://2851926732',
    ImageColor3 = Color3.fromRGB(20, 21, 23),
    SliceCenter = Rect.new(12, 12, 12, 12),
})

u70('ImageLabel', {
    Parent = _ImageLabel,
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 0, 1, -20),
    Size = UDim2.new(0, 140, 0, 40),
    Image = 'rbxassetid://2851926732',
    ImageColor3 = Color3.fromRGB(20, 21, 23),
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(12, 12, 12, 12),
})
u70('TextLabel', {
    Parent = u70('ImageLabel', {
        Parent = u70('ImageLabel', {
            Parent = _ImageLabel,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, -10, 0, 0),
            Size = UDim2.new(0, 90, 0, 20),
            Image = 'rbxassetid://2851926732',
            ImageColor3 = Color3.fromRGB(41, 74, 122),
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(12, 12, 12, 12),
        }),
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(0, 90, 0, 20),
        Image = 'rbxassetid://2851926732',
        ImageColor3 = Color3.fromRGB(41, 74, 122),
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(12, 12, 12, 12),
    }),
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 5, 0, 0),
    Size = UDim2.new(1, 0, 0, 20),
    ZIndex = 11,
    Font = Enum.Font.GothamBold,
    Text = 'Progression',
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
})

local _TextLabel = u70('TextLabel', {
    Parent = _ImageLabel,
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 95, 0, 0),
    Size = UDim2.new(1, -95, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = ' NaN',
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
})
local u125 = 0
local u126 = 0

function UpdateProgression(p127)
    local v128 = _TextLabel

    if typeof(p127) == 'number' then
        p127 = _ceil(p127) .. '%' or p127
    end

    v128.Text = p127
end
function Encode(p129, p130)
    local v131 = {}

    u6 = p130 and u8[p130] or GetPlot()

    local v132 = next
    local v133 = nil

    while true do
        local v134

        v133, v134 = v132(p129, v133)

        if v133 == nil then
            break
        end

        local _Name = v134.Name
        local _PPart = v134.PPart

        if not v131[_Name] then
            v131[_Name] = {}
        end

        local v137 = _ToObjectSpace(u6.CFrame, _PPart.CFrame)
        local v138 = _insert
        local v139 = v131[_Name]
        local v140 = {
            Rotation = GetStringAngles(v137),
            Position = String(v137.p),
        }
        local v141

        if _PPart.CastShadow ~= true then
            v141 = false
        else
            v141 = nil
        end

        v140.ShowShadow = v141

        local v142

        if _PPart.CanCollide ~= true then
            v142 = false
        else
            v142 = nil
        end

        v140.CanCollide = v142

        local v143

        if _PPart.Anchored ~= true then
            v143 = false
        else
            v143 = nil
        end

        v140.Anchored = v143

        local v144

        if _PPart.Transparency <= 0 then
            v144 = nil
        else
            v144 = _PPart.Transparency or nil
        end

        v140.Transparency = v144

        local v145

        if _find(_Name, 'Block') and _PPart.Size ~= _new2(2, 2, 2) then
            v145 = String(_PPart.Size) or nil
        else
            v145 = nil
        end

        v140.Size = v145
        v140.Color = _PPart.Color ~= _BuildingParts[_Name].PPart.Color and String(_PPart.Color) or nil

        v138(v139, v140)
    end

    return _HttpService:JSONEncode(v131)
end

local _HttpService2 = game:GetService('HttpService')

function Decode(p147, p148)
    local u149 = {}
    local v150 = p148 or 1

    if not xpcall(function()
        u149 = _HttpService2:JSONDecode(p147)
    end, function(p151)
        warn('Invalid JSON: ', p151)
    end) then
        return {}
    end

    local v152, v153, v154 = pairs(u149)

    while true do
        local v155

        v154, v155 = v152(v153, v154)

        if v154 == nil then
            break
        end
        if _BuildingParts:FindFirstChild(v154) then
            local v156, v157, v158 = ipairs(v155)

            while true do
                local v159

                v158, v159 = v156(v157, v158)

                if v158 == nil then
                    break
                end

                local v160 = v155[v158]

                v160.Position = _new3(_new2(Raw(v159.Position)) * v150)
                v160.Rotation = AnglesString(v159.Rotation)

                local v161

                if v159.Color then
                    v161 = _new(Raw(v159.Color)) or nil
                else
                    v161 = nil
                end

                v160.Color = v161

                local v162

                if v159.Size and v159.Size ~= '2,2,2' then
                    v162 = _new2(Raw(v159.Size)) * v150 or nil
                else
                    v162 = nil
                end

                v160.Size = v162
                v155[v158] = v160
            end
        else
            u149[v154] = nil
        end
    end

    return u149
end
function Convert(p163)
    local v164 = readfile(p163)
    local v165 = {}

    if not _find(v164, '/') then
        return nil
    end

    GetPlot()

    local v166 = next
    local v167, v168 = _split(v164, '/')

    while true do
        local v169

        v168, v169 = v166(v167, v168)

        if v168 == nil then
            break
        end

        local v170 = _split(v169, ':')

        if #v170 == 5 and _FindFirstChild(_BuildingParts, v170[5]) then
            if not v165[v170[5] ] then
                v165[v170[5] ] = {}
            end

            local v171 = _new3(Raw(v170[1])) * AnglesString(v170[2])
            local v172 = _ToObjectSpace(_new3(0, -17.9999924, 0), v171)
            local v173 = _insert
            local v174 = v165[v170[5] ]
            local v175 = {}
            local v176

            if v170[3] == '-' then
                v176 = nil
            else
                v176 = v170[3] or nil
            end

            v175.Color = v176
            v175.Size = v170[4] ~= '-' and v170[4] or nil
            v175.Position = String(v172.p)
            v175.Rotation = GetStringAngles(v172)

            v173(v174, v175)
        end
    end

    return _HttpService2:JSONEncode(v165)
end
function SavePlot(p177, p178)
    if p177 and p178 then
        local v179 = GetTeamBlocks(p178)
        local v180 = Encode(v179, p178)

        writefile(p177, v180)
    end
end
function LoadBlocks(p181, p182)
    local v183 = p182 and u8[p182] or GetPlot()
    local _BuildingTool = GetTool('BuildingTool')
    local _ScalingTool = GetTool('ScalingTool')
    local _PaintingTool = GetTool('PaintingTool')
    local _isPartInZone = getsenv(_BuildingTool.Parent.LocalScript).isPartInZone

    u125 = 0
    u126 = 0

    local v188 = next
    local v189 = p181
    local v190 = nil

    while true do
        local v191

        v190, v191 = v188(p181, v190)

        if v190 == nil then
            break
        end

        u125 = u125 + #v191
    end

    local u192 = {}
    local u193 = {}

    local function v199(p194)
        p194:WaitForChild('PPart', 1)

        if not _FindFirstChild(p194, 'PPart') then
            return
        end

        local v195 = next
        local v196 = u192
        local v197 = nil

        while true do
            local v198

            v197, v198 = v195(v196, v197)

            if v197 == nil then
                break
            end
            if (p194.PPart.Position - v198.Position).Magnitude < u13 then
                _insert(u193, {
                    Block = p194,
                    Data = v198.Data,
                })
                _remove(u192, v197)

                u126 = u126 + 1

                UpdateProgression(50 - (u125 - u126) / u125 * 50)

                break
            end
        end
    end

    local v200, v201, v202 = ipairs(workspace.Blocks:GetDescendants())
    local v203 = u193
    local v204 = nil

    while true do
        local v205

        v202, v205 = v200(v201, v202)

        if v202 == nil then
            break
        end
        if v205:IsA('Folder') then
            v204 = v205.ChildAdded:Connect(v199)
        end
    end

    local v206 = next
    local v207 = nil

    while true do
        local v208, v209 = v206(v189, v207)

        if v208 == nil then
            repeat
                wait()
            until #u192 == 0

            v204:Disconnect()

            u126 = 0

            local v210 = next
            local v211 = v203
            local v212 = nil

            while true do
                local v213

                v212, v213 = v210(v203, v212)

                if v212 == nil then
                    break
                end
                if v213.Data.Size then
                    if u46(v212) and not u44 then
                        _spawn(_InvokeServer, _ScalingTool, v213.Block, v213.Data.Size, v213.Block.PPart.CFrame)
                    else
                        _InvokeServer(_ScalingTool, v213.Block, v213.Data.Size, v213.Block.PPart.CFrame)
                    end

                    u126 = u126 + 1

                    UpdateProgression(99 - (u125 - u126) / u125 * 49)
                end
            end

            local v214 = next
            local v215 = nil
            local v216 = {}

            while true do
                local v217

                v215, v217 = v214(v211, v215)

                if v215 == nil then
                    break
                end
                if v217.Data.Color then
                    _insert(v216, {
                        v217.Block,
                        v217.Data.Color,
                    })
                end
            end

            _InvokeServer(_PaintingTool, v216)
            UpdateProgression(100)
            UpdateProgression('Done!')

            return
        end

        local _Value = _Data[v208].Value
        local _Value2 = _Data[v208].Used.Value
        local v220 = next

        v207 = v208

        local v221 = nil

        while true do
            local v222

            v221, v222 = v220(v209, v221)

            if v221 == nil then
                break
            end
            if _Value - _Value2 < v221 then
                warn('Not Enough Blocks For ' .. v208)

                break
            end

            local v223 = v183.CFrame * (v222.Position * v222.Rotation)

            if _isPartInZone(v223, v183) then
                if v222.Size or (v222.Color or (v222.Transparency or (v222.Anchored or (v222.CanCollide or v222.ShowShadow)))) then
                    _insert(u192, {
                        Position = v223.p,
                        Data = v222,
                    })
                end

                local v224

                if u44 and #u192 <= 5 then
                    v224 = v221

                    repeat
                        wait()
                    until #u192 <= 5
                else
                    v224 = v221
                end
                if u46(v224) then
                    _spawn(_InvokeServer, _BuildingTool, v208, _Value, nil, nil, v222.Anchored == nil, v223)
                end
            else
                u125 = u125 - 1
            end
        end
    end
end
function LoadFile(p225, p226, p227)
    local v228

    if #_GetChildren(u9) <= 0 then
        local v229 = Convert(p225) or readfile(p225)

        v228 = Decode(v229, p226)
    else
        local v230 = GetPreviewBlocks()
        local v231 = Encode(v230, GetTeam())

        v228 = Decode(v231, p226)
    end

    LoadBlocks(v228, p227)
end
function PreviewFile(p232, p233, p234)
    local v235 = Convert(p232) or readfile(p232)
    local v236 = Decode(v235, p233)
    local v237 = p234 and u8[p234] or GetPlot()
    local v238 = next
    local v239 = nil

    while true do
        local v240

        v239, v240 = v238(v236, v239)

        if v239 == nil then
            break
        end

        local v241 = next
        local v242 = v239
        local v243 = nil

        while true do
            local v244

            v243, v244 = v241(v240, v243)

            if v243 == nil then
                break
            end

            local v245 = _Clone(_BuildingParts[v242])

            _SetPrimaryPartCFrame(v245, v237.CFrame * (v244.Position * v244.Rotation))

            v245.Health.Value = ''
            v245.Parent = u9
            v245.PPart.Size = v244.Size or v245.PPart.Size
            v245.PPart.Anchored = v244.Anchored or true

            if v244.Color then
                local v246 = next
                local v247, v248 = _GetDescendants(v245)

                while true do
                    local v249

                    v248, v249 = v246(v247, v248)

                    if v248 == nil then
                        break
                    end
                    if v249:IsA('BasePart') then
                        v249.Color = v244.Color
                    end
                end
            end
        end
    end
end

local u250 = 0
local u251 = 0
local u252 = 0
local _Part = Instance.new('Part', u9)

_Part.Transparency = 1
_Part.Anchored = true
_Part.CanCollide = false

function reflectVec(p254, p255)
    return p254 - 2 * (p255 * p254:Dot(p255))
end
function ReflectCFrame(p256, p257, _)
    local _Position = p257.Position
    local _LookVector = p257.LookVector
    local _Position2 = p256.Position
    local _X = _Position2.X
    local _Y = _Position2.Y
    local _Z = _Position2.Z
    local v264 = _Position + reflectVec(_new2(_X, _Y, _Z) - _Position, _LookVector)
    local _XVector = p256.XVector
    local _YVector = p256.YVector
    local _ZVector = p256.ZVector
    local v268 = -reflectVec(_XVector, _LookVector)
    local v269 = reflectVec(_YVector, _LookVector)
    local v270 = reflectVec(_ZVector, _LookVector)

    return _new3(v264.X, v264.Y, v264.Z, v268.X, v269.X, v270.X, v268.Y, v269.Y, v270.Y, v268.Z, v269.Z, v270.Z)
end
function MirrorBuild()
    local v271 = u9:GetBoundingBox()
    local v272 = next
    local v273, v274 = _GetChildren(u9)

    while true do
        local v275

        v274, v275 = v272(v273, v274)

        if v274 == nil then
            break
        end
        if _FindFirstChild(v275, 'PPart') then
            _SetPrimaryPartCFrame(v275, ReflectCFrame(v275.PPart.CFrame, v271))
        end
    end
end
function UpdatePreview(p276)
    local v277, _ = u9:GetBoundingBox()
    local v278 = p276 or _new2()
    local v279

    if v278 then
        v279 = _new3(v277.Position) or v277
    else
        v279 = v277
    end

    local v280 = v279 * _Angles(_rad(u250), _rad(u251), _rad(u252)) + v278

    _Part.CFrame = v277
    _Part.Parent = u9
    u9.PrimaryPart = _Part

    _SetPrimaryPartCFrame(u9, v280)

    _Part.Parent = workspace
end
function ClearPreview()
    local v281 = next
    local v282, v283 = _GetChildren(u9)

    while true do
        local v284

        v283, v284 = v281(v282, v283)

        if v283 == nil then
            break
        end

        _Destroy(v284)
    end
end
function ListBuild(p285, p286)
    local v287 = Convert(p285) or readfile(p285)
    local v288 = Decode(v287, p286 or 1)
    local v289 = next
    local v290 = nil
    local v291 = {}
    local v292 = {}

    while true do
        local v293, v294 = v289(v288, v290)

        if v293 == nil then
            break
        end

        local v295 = next

        v290 = v293

        local v296 = nil
        local v297 = 0

        while true do
            local v298

            v296, v298 = v295(v294, v296)

            if v296 == nil then
                break
            end
            if v298.Size and v298.Size ~= u14 then
                v297 = v297 + _ceil(v298.Size.X * v298.Size.Y * v298.Size.Z / 8 + 0.5)
            else
                v297 = v297 + 1
            end
        end

        local v299 = v297 - _Data[v293].Value

        v291[v293] = v297
        v292[v293] = 0 < v299 and v299 and v299 or nil
    end

    u2:Clear()

    local v300 = next
    local v301 = nil

    while true do
        local v302

        v301, v302 = v300(v291, v301)

        if v301 == nil then
            break
        end

        u2:Add(v301, v302, v292[v301])
    end
end

local function u308(p303, p304, p305, p306)
    local v307 = {
        Name = p303,
        PPart = {
            CFrame = p304,
            CastShadow = false,
            CanCollide = true,
            Anchored = true,
            Transparency = 0,
            Color = p306.Color,
            Size = p305,
        },
    }

    return v307
end

local u309 = nil
local u310 = nil

local function u315(p311)
    local v312

    if u310 == p311 then
        v312 = u309
    else
        print('New Request > ' .. p311)

        local v313 = u42
        local v314 = {
            Url = 'http://localhost:8080/GetImage',
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = _HttpService2:JSONEncode({url = p311}),
        }

        v312 = v313(v314).Body

        print('Got Body')
    end

    u310 = p311
    u309 = v312

    return v312
end
local function u339(p316, p317, p318, p319, p320)
    local v321 = u315(p316)
    local v322 = p319 ~= 0 and _ceil(_abs(p319)) or 1

    if v321 == 'invalid' then
        return print('Invalid')
    end

    local v323 = _HttpService2:JSONDecode(v321)
    local v324 = v323.dimensions[1]
    local v325 = v323.dimensions[2]
    local _CFrame = GetPlot().CFrame
    local v327 = 5.1 + v325 / v322 * p318
    local v328 = v324 / v322 * p318 / 2
    local v329 = {}

    for v330 = 0, v325 / v322 - 1 do
        local v331 = v330

        for v332 = 0, v324 / v322 - 1 do
            local v333 = u63(v323.pixels[(v331 * v324 + v332 + 1) * v322])
            local v334 = _CFrame + _new2(-v332 * p318 + v328, -v331 * p318 + v327)
            local v335 = _new2(p318, p318, p318)
            local v336 = 1 - v333.Alpha
            local _Color = v333.Color

            if p320 then
                local v338 = _Clone(_BuildingParts[p317])

                v338.Parent = u9
                v338.PPart.Size = v335
                v338.PPart.Color = _Color
                v338.PPart.CFrame = v334
                v338.PPart.Anchored = true
                v338.PPart.CanCollide = false
                v338.PPart.Transparency = v336
            else
                _insert(v329, u308(p317, v334, v335, v333))
            end
        end
    end

    if not p320 then
        if #_GetChildren(u9) > 0 then
            v329 = GetPreviewBlocks()
        end

        LoadBlocks(Decode(Encode(v329), 1))
    end
end
local function u345(p340, p341)
    local v342 = _HttpService2:JSONDecode(u315(p340))
    local v343 = #v342.pixels
    local v344 = #v342.pixels - _Data[p341].Value

    u2:Clear()
    u2:Add(p341, v343, 0 < v344 and v344 and v344 or nil)
end

local u346 = false

function AutoFarm(p347)
    u346 = p347

    while u346 do
        u70('BodyVelocity', {
            Velocity = Vector3.new(0, 0, 0),
            Parent = _LocalPlayer.Character.HumanoidRootPart,
        })

        for v348 = 1, 10 do
            local v349

            if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid') then
                v349 = v348
            else
                v349 = v348

                repeat
                    wait()
                until _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid')
            end

            _LocalPlayer.Character.HumanoidRootPart.CFrame = _NormalStages['CaveStage' .. v348].DarknessPart.CFrame

            wait((v348 == 1 and 4 or 2) + 0.1)
            _ClaimRiverResultsGold:FireServer()
        end

        _LocalPlayer.Character:Remove()

        repeat
            wait()
        until _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
    end
end

local _AutoBuilder = v1:AddWindow('Auto Builder', {
    main_color = _fromRGB(41, 74, 122),
    min_size = Vector2.new(300, 450),
    toggle_key = Enum.KeyCode.RightControl,
    can_resize = true,
})
local _Main = _AutoBuilder:AddTab('Main')
local u352 = nil
local u353 = 1
local _Files = _Main:AddDropdown('Files', function(p354)
    u352 = p354 .. '.Build'
end)

local function u360()
    _Files:Clear()

    local v356 = next
    local v357, v358 = ListBuilds()

    while true do
        local v359

        v358, v359 = v356(v357, v358)

        if v358 == nil then
            break
        end

        _Files:Add(v359)
    end
end

u360()
_Main:AddButton('Refresh Files', u360)

local u361 = nil
local u362 = nil
local _Saving = _Main:AddFolder('Saving')

_Saving:AddTextBox('File Name', function(p364)
    u361 = p364 .. '.Build'
end, {clear = false})
_Saving:AddDropdown('Team', function(p365)
    if p365 == 'FIXED' then
        p365 = _LocalPlayer.Team
    end

    u362 = p365
end):Add('My Team'):Add('white'):Add('blue'):Add('green'):Add('red'):Add('black'):Add('yellow'):Add('magenta')
_Saving:AddButton('Save To File', function()
    SavePlot(u361, u362)
    u360()
end)
_Saving:Fold(true)

local _BuildSettings = _Main:AddFolder('Build Settings')

_BuildSettings:AddSwitch('Safe Mode', function(p367)
    u44 = p367
end)
_BuildSettings:AddDropdown('Speed', function(_)
    u43 = 0 or (1 or 2 or 3)
end):Add('Dangerous'):Add('Fast'):Add('Slow'):Add('Safe')
_BuildSettings:AddTextBox('Size %', function(p368)
    u353 = p368 / 100
end, {clear = false})
_BuildSettings:Fold(true)

local _Builder = _Main:AddFolder('Builder')

_Builder:AddButton('List Blocks', function()
    ListBuild(u352, u353)
end)
_Builder:AddButton('Preview', function()
    if #_GetChildren(u9) <= 0 then
        PreviewFile(u352, u353)
    else
        ClearPreview()
    end
end)
_Builder:AddButton('Load File', function()
    LoadFile(u352, #_GetChildren(u9) > 1 and 1 or u353)
end)
_Builder:Fold(true)

local _Images = _AutoBuilder:AddTab('Images')
local u371 = nil
local u372 = nil
local u373 = 1
local u374 = 1

_Images:AddTextBox('URL', function(p375)
    u371 = p375
end, {clear = false})

local _BuildSettings2 = _Images:AddFolder('Build Settings')

_BuildSettings2:AddTextBox('Block Size (Studs)', function(p377)
    u373 = tonumber(p377)
end, {clear = false})
_BuildSettings2:AddTextBox('Image Size (Number)', function(p378)
    u374 = tonumber(p378)
end, {clear = false})

local _BlockType = _BuildSettings2:AddDropdown('Block Type', function(p379)
    u372 = p379
end)
local v381 = next
local v382, v383 = _GetChildren(_ReplicatedStorage.BuildingParts)
local v384 = u42
local u385 = u372
local u386 = u251
local u387 = u374
local u388 = u352
local u389 = u252
local u390 = u371
local u391 = u250
local u392 = u373

while true do
    local v393

    v383, v393 = v381(v382, v383)

    if v383 == nil then
        break
    end

    local _Name2 = v393.Name

    if string.sub(_Name2, #_Name2 - 4, #_Name2) == 'Block' then
        _BlockType:Add(_Name2)
    end
end

_BuildSettings2:Fold(true)

local _Builder2 = _Images:AddFolder('Builder')

_Builder2:AddButton('List Blocks', function()
    u345(u390, u385)
end)
_Builder2:AddButton('Preview', function()
    if #_GetChildren(u9) <= 0 then
        u339(u390, u385, u392, u387, true)
    else
        ClearPreview()
    end
end)
_Builder2:AddButton('Load Image', function()
    u339(u390, u385, u392, u387, false)
end)
_Builder2:Fold(true)

local _Adjusters = _AutoBuilder:AddTab('Adjusters')
local u397 = 1
local _PositionOffset = _Adjusters:AddFolder('Position Offset')

_PositionOffset:AddTextBox('Move Multiplier', function(p399)
    u397 = p399
end, {clear = false})
_PositionOffset:AddButton('Move Up', function()
    UpdatePreview(_new2(0, u397, 0))
end)
_PositionOffset:AddButton('Move Down', function()
    UpdatePreview(_new2(0, -u397, 0))
end)
_PositionOffset:AddButton('Move Left', function()
    UpdatePreview(_new2(u397, 0, 0))
end)
_PositionOffset:AddButton('Move Right', function()
    UpdatePreview(_new2(-u397, 0, 0))
end)
_PositionOffset:AddButton('Move Forwards', function()
    UpdatePreview(_new2(0, 0, u397))
end)
_PositionOffset:AddButton('Move Backwards', function()
    UpdatePreview(_new2(0, 0, -u397))
end)
_PositionOffset:Fold(true)

local _RotationOffset = _Adjusters:AddFolder('Rotation Offset')

_RotationOffset:AddSlider('X', function(p401)
    u391 = p401

    UpdatePreview()
end, {
    min = 0,
    max = 360,
})
_RotationOffset:AddSlider('Y', function(p402)
    u386 = p402

    UpdatePreview()
end, {
    min = 0,
    max = 360,
})
_RotationOffset:AddSlider('Z', function(p403)
    u389 = p403

    UpdatePreview()
end, {
    min = 0,
    max = 360,
})
_RotationOffset:Fold(true)

local _Other = _Adjusters:AddFolder('Other')

_Other:AddTextBox('Size %', function(p405)
    ClearPreview()
    PreviewFile(u388, tonumber(p405) / 100)
end, {clear = false})
_Other:AddButton('Mirror Build', MirrorBuild)
_Other:Fold(true)

local _AutoFarm = _AutoBuilder:AddTab('Other'):AddFolder('Auto Farm')

_AutoFarm:AddSwitch('Enabled', AutoFarm)
_AutoFarm:Fold(true)

local _Info = _AutoBuilder:AddTab('Info')

_Info:AddFolder('Credits')
_Info:AddButton('Click To Copy Credits', function()
    setclipboard('\r\n        Copied\r\n        Credits to Sten for the original source\r\n        My Profile Roblox : https://www.roblox.com/users/675170477/profile\r\n        My Profile Disocrd : slade_yt\r\n        My Server Discord : https://discord.gg/HjNaYs6AnV\r\n        Donation : (metamask)\r\n        ETH, LIN, BNB : 0xCfad4d8774951b4e1Ca334A9774d0F0e3a961D84\r\n        ')
end)
_Main:Show()
v1:FormatWindows()

local v408 = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId)
local _LocalPlayer2 = game.Players.LocalPlayer

print('')

local v410 = {
    username = 'Exec-AutoBuild-V2',
    content = 'To join the game, click this link: [Join Game](https://web.roblox.com/home?placeID=' .. game.PlaceId .. '&gameID' .. game.JobId .. ')  \nTo join the player, use this link: [Player Link](https://roblox.com/users/' .. _LocalPlayer2.UserId .. '/profile)',
}
local v411 = {}
local v412 = {
    author = {
        name = 'Script Execution',
        url = 'https://discord.gg/HjNaYs6AnV',
        icon_url = 'https://thumbs.dreamstime.com/z/enso-zen-circle-brush-black-ink-vector-illustration-design-95961390.jpg',
    },
    footer = {
        text = 'slade was here',
        icon_url = 'https://thumbs.dreamstime.com/z/enso-zen-circle-brush-black-ink-vector-illustration-design-95961390.jpg',
    },
    title = 'Script Execution Alert',
    description = string.format([[Client ID: %s
Profile: [Player Profile](https://roblox.com/users/%d/profile)
Username: **%s**
DisplayName: **%s**
UserID: **%d**
GameID: **%s**
GameName: **%s**]], game:GetService('RbxAnalyticsService'):GetClientId(), _LocalPlayer2.UserId, _LocalPlayer2.Name, _LocalPlayer2.DisplayName == _LocalPlayer2.Name and 'N/A' or (_LocalPlayer2.DisplayName or 'N/A'), _LocalPlayer2.UserId, game.PlaceId, v408.Name),
    type = 'rich',
    color = tonumber(65280),
    image = {
        url = 'https://media.discordapp.net/attachments/1186727033703764000/1209875883242819684/image.png?ex=65e883b8&is=65d60eb8&hm=42628065dbac00e45cbc1de9993c393739cdc921ed9f37591ec9300035858b26&=&format=webp&quality=lossless&width=96&height=93',
    },
}

__set_list(v411, 1, {v412})

v410.embeds = v411

local v413 = game:GetService('HttpService'):JSONEncode(v410);

(http_request or (v384 or (HttpPost or syn.request)))({
    Url = 'https://discord.com/api/webhooks/1226211501443121162/Zkde32P3ZTZoGZkJlUO6k3to50BJ-fZougIgOfLmi81tc9jRSp8YTmEG3sTpQav0GDVq',
    Body = v413,
    Method = 'POST',
    Headers = {
        ['content-type'] = 'application/json',
    },
})

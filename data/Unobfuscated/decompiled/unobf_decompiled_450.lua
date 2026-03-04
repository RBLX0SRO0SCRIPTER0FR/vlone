
if not game:IsLoaded() then
    game.Loaded:Wait()
end

local _PlaceId = game.PlaceId
local _Players = game:GetService('Players')
local _HttpService = game:GetService('HttpService')
local _Workspace = game:GetService('Workspace')
local _Teams = game:GetService('Teams')
local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _CurrentCamera = _Workspace.CurrentCamera
local _WorldToViewportPoint = _CurrentCamera.WorldToViewportPoint
local _GetPartsObscuringTarget = _CurrentCamera.GetPartsObscuringTarget
local _Y = game:GetService('GuiService'):GetGuiInset().Y
local _FindFirstChild = game.FindFirstChild
local _FindFirstChildWhichIsA = game.FindFirstChildWhichIsA
local _IsA = game.IsA
local _new = Vector2.new
local _new2 = Vector3.new
local _new3 = CFrame.new
local _new4 = Color3.new
local _find = table.find
local _create = table.create
local _format = string.format
local _floor = math.floor
local _gsub = string.gsub
local _sub = string.sub
local _ = string.lower
local _upper = string.upper
local _random = math.random
local u27 = {
    Esp = {
        NamesEnabled = true,
        DisplayNamesEnabled = false,
        DistanceEnabled = true,
        HealthEnabled = true,
        TracersEnabled = false,
        BoxEsp = false,
        TeamColors = true,
        Thickness = 1.5,
        TracerThickness = 1.6,
        Transparency = 0.9,
        TracerTrancparency = 0.7,
        Size = 16,
        RenderDistance = 9000000000,
        Color = Color3.fromRGB(19, 130, 226),
        OutlineColor = _new4(),
        TracerTo = 'Head',
        BlacklistedTeams = {},
    },
    Aimbot = {
        Enabled = false,
        SilentAim = false,
        Wallbang = false,
        ShowFov = false,
        Snaplines = true,
        ThirdPerson = false,
        FirstPerson = false,
        ClosestCharacter = false,
        ClosestCursor = true,
        Smoothness = 1,
        SilentAimHitChance = 100,
        FovThickness = 1,
        FovTransparency = 1,
        FovSize = 150,
        FovColor = _new4(1, 1, 1),
        Aimlock = 'Head',
        SilentAimRedirect = 'Head',
        BlacklistedTeams = {},
    },
    WindowPosition = UDim2.new(0.5, -200, 0.5, -139),
    Version = 1.2,
}

local function u35(p28, p29, p30)
    if type(p28) == 'table' then
        local v31 = next
        local v32 = nil
        local v33 = {}

        while true do
            local v34

            v32, v34 = v31(p28, v32)

            if v32 == nil then
                break
            end

            v33[v32] = v34

            if type(v34) == 'table' then
                v33[v32] = u35(v34, p29, p30)
            end
            if p29(v32, v34) then
                v33[v32] = p30(v32, v34)
            end
        end

        return v33
    end
end
local function u42(p36)
    return u35(p36, function(_, p37)
        local v38

        if type(p37) ~= 'table' then
            v38 = false
        else
            v38 = p37.HSVColor or p37.Position
        end

        return v38
    end, function(_, p39)
        local _HSVColor = p39.HSVColor
        local _Position = p39.Position

        if _HSVColor then
            return Color3.fromHSV(_HSVColor.H, _HSVColor.S, _HSVColor.V)
        elseif _Position and (_Position.Y and _Position.X) then
            return UDim2.new(UDim.new(_Position.X.Scale, _Position.X.Offset), UDim.new(_Position.Y.Scale, _Position.Y.Offset))
        else
            return u27.WindowPosition
        end
    end)
end
local function u52(p43)
    local _ToHSV = _new4().ToHSV

    return u35(p43, function(_, p45)
        return typeof(p45) == 'Color3' or typeof(p45) == 'UDim2'
    end, function(_, p46)
        local v47 = typeof(p46) == 'Color3'
        local v48 = typeof(p46) == 'UDim2'

        if v47 then
            local v49, v50, v51 = _ToHSV(p46)

            return {
                HSVColor = {
                    H = v49,
                    S = v50,
                    V = v51,
                },
            }
        end
        if v48 then
            return {
                Position = {
                    X = {
                        Scale = p46.X.Scale,
                        Offset = p46.X.Offset,
                    },
                    Y = {
                        Scale = p46.Y.Scale,
                        Offset = p46.Y.Offset,
                    },
                },
            }
        end
    end)
end

local u60 = (function()
    local v53, v54 = pcall(readfile, 'fates-esp.json')
    local v55, v56 = pcall(_HttpService.JSONDecode, _HttpService, v54)

    if not (v53 and v55) then
        local v57 = _HttpService:JSONEncode(u52(u27))

        writefile('fates-esp.json', v57)

        return u27
    end

    local v58 = u42(v56)

    if v58.Version == u27.Version then
        return v58
    end

    local v59 = _HttpService:JSONEncode(u52(u27))

    writefile('fates-esp.json', v59)

    return u27
end)()
local _LocalPlayer = _Players.LocalPlayer
local u62 = _LocalPlayer:GetMouse()
local u63 = _new(u62.X, u62.Y)
local u64 = {}
local v65 = {
    function()
        return {}
    end,
}
local u66

if v65[_PlaceId] then
    u66 = v65[_PlaceId]()
else
    u66 = nil
end

local function u68(p67)
    if u66 then
        return u66.GetCharacter(p67)
    else
        return p67.Character
    end
end
local function u71(p69, p70)
    if not u66 then
        p69.CharacterAdded:Connect(p70)
    end
end
local function u74(p72, p73)
    if not u66 then
        p72.CharacterRemoving:Connect(p73)
    end
end
local function u76(p75)
    if u66 then
        return u66.GetTeam(p75)
    else
        return p75.Team
    end
end

local u77 = {}
local _Aimbot = u60.Aimbot
local _Esp = u60.Esp
local _Circle = Drawing.new('Circle')

_Circle.Color = _Aimbot.FovColor
_Circle.Thickness = _Aimbot.FovThickness
_Circle.Transparency = _Aimbot.FovTransparency
_Circle.Filled = false
_Circle.Radius = _Aimbot.FovSize

local _Line = Drawing.new('Line')

_Line.Color = _Aimbot.FovColor
_Line.Thickness = 0.1
_Line.Transparency = 1
_Line.Visible = _Aimbot.Snaplines

table.insert(u77, _Circle)
table.insert(u77, _Line)

local function u89(p82)
    local v83 = u68(p82)

    if v83 then
        u64[p82] = v83
    end

    u71(p82, function(p84)
        u64[p82] = p84
    end)
    u74(p82, function(_)
        u64[p82] = nil

        local v85 = u77[p82]

        if v85 then
            v85.Text.Visible = false
            v85.Box.Visible = false
            v85.Tracer.Visible = false
        end
    end)

    if p82 ~= _LocalPlayer then
        local _Text = Drawing.new('Text')

        _Text.Color = _Esp.Color
        _Text.OutlineColor = _Esp.OutlineColor
        _Text.Size = _Esp.Size
        _Text.Transparency = _Esp.Transparency
        _Text.Center = true
        _Text.Outline = true

        local _Line2 = Drawing.new('Line')

        _Line2.Color = _Esp.Color
        _Line2.From = _new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y)
        _Line2.Thickness = _Esp.TracerThickness
        _Line2.Transparency = _Esp.TracerTrancparency

        local _Quad = Drawing.new('Quad')

        _Quad.Thickness = _Esp.Thickness
        _Quad.Transparency = _Esp.Transparency
        _Quad.Filled = false
        _Quad.Color = _Esp.Color
        u77[p82] = {
            Text = _Text,
            Tracer = _Line2,
            Box = _Quad,
        }
    end
end

local v90, v91, v92 = pairs(_Players:GetPlayers())
local u93 = _Esp
local u94 = u77
local u95 = _new4

while true do
    local v96

    v92, v96 = v90(v91, v92)

    if v92 == nil then
        break
    end

    u89(v96)
end

_Players.PlayerAdded:Connect(function(p97)
    u89(p97)
end)
_Players.PlayerRemoving:Connect(function(p98)
    u64[p98] = nil

    local v99 = u94[p98]
    local v100, v101, v102 = pairs(v99 or {})

    while true do
        local v103

        v102, v103 = v100(v101, v102)

        if v102 == nil then
            break
        end

        v103.Visible = false
    end

    u94[p98] = nil
end)

local function u121(p104)
    local v105, v106, v107 = pairs(u94)

    while true do
        local v108

        v107, v108 = v105(v106, v107)

        if v107 == nil then
            break
        end
        if type(v107) ~= 'number' then
            local v109, v110, v111 = pairs(p104.Tracer or {})

            while true do
                local v112

                v111, v112 = v109(v110, v111)

                if v111 == nil then
                    break
                end

                v108.Tracer[v111] = v112
            end

            local v113, v114, v115 = pairs(p104.Text or {})

            while true do
                local v116

                v115, v116 = v113(v114, v115)

                if v115 == nil then
                    break
                end

                v108.Text[v115] = v116
            end

            local v117, v118, v119 = pairs(p104.Box or {})

            while true do
                local v120

                v119, v120 = v117(v118, v119)

                if v119 == nil then
                    break
                end

                v108.Box[v119] = v120
            end
        end
    end
end
local function u176()
    u63 = _new(u62.X, u62.Y + _Y)

    local v122 = _create(4)
    local _huge = math.huge
    local _huge2 = math.huge
    local _ = math.huge

    if _Aimbot.ShowFov then
        _Circle.Position = u63
        _Circle.Visible = true
        _Line.Visible = false
    else
        _Circle.Visible = false
    end

    local v125 = u64[_LocalPlayer]

    if v125 then
        v125 = _FindFirstChild(u64[_LocalPlayer], 'HumanoidRootPart')
    end

    local v126, v127, v128 = pairs(u64)

    while true do
        local v129

        v128, v129 = v126(v127, v128)

        if v128 == nil then
            break
        end
        if v128 ~= _LocalPlayer then
            local v130 = u94[v128]
            local v131 = _FindFirstChild(v129, 'HumanoidRootPart')
            local v132 = u76(v128)

            if v131 then
                local v133 = _FindFirstChild(v129, _Aimbot.Aimlock)

                if v133 then
                    local _Position2 = v133.Position
                    local v135, v136 = _WorldToViewportPoint(_CurrentCamera, _Position2)
                    local v137 = _new(v135.X, v135.Y)
                    local _Magnitude = (u63 - v137).Magnitude
                    local v139 = v125 and (_Position2 - v125.Position).Magnitude or math.huge
                    local v140 = v139 <= u93.RenderDistance

                    if _find(_Aimbot.BlacklistedTeams, v132) or _Magnitude > _Circle.Radius then
                        _Magnitude = _huge
                    else
                        if v136 and (_Magnitude <= _huge and _Aimbot.ClosestCursor) then
                            v122 = {
                                v129,
                                v137,
                                v128,
                                v133,
                            }

                            if _Aimbot.Snaplines and _Aimbot.ShowFov then
                                _Line.Visible = true
                                _Line.From = u63
                                _Line.To = v137
                            else
                                _Line.Visible = false
                            end
                        else
                            _Magnitude = _huge
                        end
                        if v136 and (v139 <= _huge2 and u60.ClosestPlayer) then
                            _huge2 = v139
                            v122 = {
                                v129,
                                v137,
                                v128,
                                v133,
                            }
                        end
                    end
                    if v140 and (v136 and not _find(u93.BlacklistedTeams, v132)) then
                        local v141 = _FindFirstChildWhichIsA(v129, 'Humanoid') or {
                            Health = 0,
                            MaxHealth = 0,
                        }

                        v130.Text.Text = _format('%s\n%s%s', u93.NamesEnabled and v128.Name or '', u93.DistanceEnabled and _format('[%s]', _floor(v139)) or '', u93.HealthEnabled and _format(' [%s/%s]', _floor(v141.Health), _floor(v141.MaxHealth)) or '')
                        v130.Text.Position = _new(v135.X, v135.Y - 40)

                        if u93.TracersEnabled then
                            v130.Tracer.To = v137
                        end
                        if u93.BoxEsp then
                            local v142, v143, v144 = pairs(v129:GetChildren())
                            local v145 = {}

                            while true do
                                local v146

                                v144, v146 = v142(v143, v144)

                                if v144 == nil then
                                    break
                                end
                                if _IsA(v146, 'BasePart') then
                                    local v147 = _WorldToViewportPoint(_CurrentCamera, v146.Position)

                                    v145[v146] = _new(v147.X, v147.Y)
                                end
                            end

                            local _huge3 = math.huge
                            local v149 = next
                            local v150 = v145
                            local v151 = nil
                            local v152 = nil

                            while true do
                                local v153

                                v151, v153 = v149(v145, v151)

                                if v151 == nil then
                                    break
                                end

                                local _Magnitude2 = (v153 - _new(v135.X, 0)).Magnitude

                                if _Magnitude2 <= _huge3 then
                                    v152 = v153
                                    _huge3 = _Magnitude2
                                end
                            end

                            local _huge4 = math.huge
                            local v156 = next
                            local v157 = v150
                            local v158 = nil
                            local v159 = nil

                            while true do
                                local v160

                                v158, v160 = v156(v150, v158)

                                if v158 == nil then
                                    break
                                end

                                local _Magnitude3 = (v160 - _new(v135.X, _CurrentCamera.ViewportSize.Y)).Magnitude

                                if _Magnitude3 <= _huge4 then
                                    v159 = v160
                                    _huge4 = _Magnitude3
                                end
                            end

                            local _huge5 = math.huge
                            local v163 = next
                            local v164 = v157
                            local v165 = nil
                            local v166 = nil

                            while true do
                                local v167

                                v165, v167 = v163(v157, v165)

                                if v165 == nil then
                                    break
                                end

                                local _Magnitude4 = (v167 - _new(0, v135.Y)).Magnitude

                                if _Magnitude4 <= _huge5 then
                                    v166 = v167
                                    _huge5 = _Magnitude4
                                end
                            end

                            local _huge6 = math.huge
                            local v170 = next
                            local v171 = nil
                            local v172 = nil

                            while true do
                                local v173

                                v171, v173 = v170(v164, v171)

                                if v171 == nil then
                                    break
                                end

                                local _Magnitude5 = (v173 - _new(_CurrentCamera.ViewportSize.X, v135.Y)).Magnitude

                                if _Magnitude5 <= _huge6 then
                                    v172 = v173
                                    _huge6 = _Magnitude5
                                end
                            end

                            local _ = math.huge

                            v130.Box.PointA = _new(v172.X, v152.Y)
                            v130.Box.PointB = _new(v166.X, v152.Y)
                            v130.Box.PointC = _new(v166.X, v159.Y)
                            v130.Box.PointD = _new(v172.X, v159.Y)
                        end
                        if u93.TeamColors then
                            local v175

                            if v132 then
                                v175 = v132.TeamColor.Color
                            else
                                v175 = u95(0.639216, 0.635294, 0.647059)
                            end

                            v130.Text.Color = v175
                            v130.Box.Color = v175
                            v130.Tracer.Color = v175
                        end

                        v130.Text.Visible = true
                        v130.Box.Visible = u93.BoxEsp
                        v130.Tracer.Visible = u93.TracersEnabled
                        _huge = _Magnitude
                    else
                        v130.Text.Visible = false
                        v130.Box.Visible = false
                        v130.Tracer.Visible = false
                        _huge = _Magnitude
                    end
                else
                    v130.Text.Visible = false
                    v130.Box.Visible = false
                    v130.Tracer.Visible = false
                end
            else
                v130.Text.Visible = false
                v130.Box.Visible = false
                v130.Tracer.Visible = false
            end
        end
    end

    return unpack(v122)
end

local u177 = false
local u178 = false

_UserInputService.InputBegan:Connect(function(p179)
    if _Aimbot.Enabled and p179.UserInputType == Enum.UserInputType.MouseButton2 then
        u177 = true

        if _Aimbot.FirstPerson and _LocalPlayer.CameraMode ~= Enum.CameraMode.LockFirstPerson then
            _LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
            u178 = true
        end
    end
end)
_UserInputService.InputEnded:Connect(function(p180)
    if _Aimbot.Enabled and p180.UserInputType == Enum.UserInputType.MouseButton2 then
        u177 = false

        if u178 then
            _LocalPlayer.CameraMode = Enum.CameraMode.Classic
        end
    end
end)

local u181 = nil
local u182 = nil
local u183 = nil
local u184 = nil

_RunService.RenderStepped:Connect(function()
    local v185, v186, v187, v188 = u176()

    u184 = v188
    u183 = v187
    u182 = v186
    u181 = v185

    if u177 and (_Aimbot.Enabled and u181) then
        if _Aimbot.FirstPerson then
            if syn then
                _CurrentCamera.CoordinateFrame = _new3(_CurrentCamera.CoordinateFrame.p, u184.Position)
            else
                mousemoverel((u182.X - u63.X) / _Aimbot.Smoothness, (u182.Y - u63.Y) / _Aimbot.Smoothness)
            end
        elseif _Aimbot.ThirdPerson then
            mousemoveabs(u182.X, u182.Y)
        end
    end
end)

local v189 = {
    HookedFunctions = {},
    OldMetaMethods = {},
    MetaMethodHooks = {},
    HookedSignals = {},
}

({}).children = 'GetChildren'

local _HookedFunctions = v189.HookedFunctions
local _MetaMethodHooks = v189.MetaMethodHooks
local _OldMetaMethods = v189.OldMetaMethods
local u193 = _random(1, 10)
local u194 = _new2(_random(1, 10), _random(1, 10), _random(1, 10))

u62.Move:Connect(function()
    u193 = _random(1, 10)
    u194 = _new2(_random(1, 10), _random(1, 10), _random(1, 10))
end)
setmetatable({}, {
    __index = function(...)
        print('index', ...)
    end,
    __add = function(...)
        print('add', ...)
    end,
    __sub = function(...)
        print('sub', ...)
    end,
    __mul = function(...)
        print('mul', ...)
    end,
})

function _MetaMethodHooks.Index(...)
    local ___index = _OldMetaMethods.__index

    if u183 and (u184 and (... == u62 and not checkcaller())) then
        if getfenv(2).script.Name == 'CallingScript' then
            return ___index(...)
        end

        local _, v196 = ...

        if type(v196) == 'string' then
            v196 = _gsub(_sub(v196, 0, 100), '%z.*', '')
        end
        if _random(1, 100) < _Aimbot.SilentAimHitChance and _Aimbot.SilentAim then
            local v197 = _GetPartsObscuringTarget(_CurrentCamera, {
                _CurrentCamera.CFrame.Position,
                u184.Position,
            }, {
                _LocalPlayer.Character,
                u181,
            })
            local v198 = string.gsub(v196, '^%l', _upper)

            if #v197 ~= 0 and not _Aimbot.Wallbang then
                return ___index(...)
            end
            if v198 == 'Target' then
                return u184
            end
            if v198 == 'Hit' then
                local v199 = ___index(...)
                local v200 = u184.Position + u194 / 10

                return _new3(v200.X, v200.Y, v200.Z, unpack({
                    v199:components(),
                }, 4))
            end
            if v198 == 'X' then
                return u182.X + u193 / 10
            end
            if v198 == 'Y' then
                return u182.Y + u193 / 10
            end
        end
    end

    return ___index(...)
end
function _MetaMethodHooks.Namecall(...)
    local ___namecall = _OldMetaMethods.__namecall
    local v202 = _HookedFunctions[_gsub(getnamecallmethod() or '', '^%l', _upper)]

    if v202 and ... == v202[1] then
        return v202[3](...)
    else
        return ___namecall(...)
    end
end

local v203, v204, v205 = pairs(_MetaMethodHooks)
local u206 = u181
local u207 = u184
local u208 = u183
local u209 = _HookedFunctions

while true do
    local v210

    v205, v210 = v203(v204, v205)

    if v205 == nil then
        break
    end

    local ___s = string.format('__%s', string.lower(v205))

    v189.OldMetaMethods[___s] = hookmetamethod(game, ___s, v210)
end

u209.FindPartOnRay = {
    _Workspace,
    _Workspace.FindPartOnRay,
    function(...)
        local v212 = u209.FindPartOnRay[4]

        if _Aimbot.SilentAim and (u208 and (u207 and not checkcaller())) and (u206 and (_random(1, 100) < _Aimbot.SilentAimHitChance and (#_GetPartsObscuringTarget(_CurrentCamera, {
            _CurrentCamera.CFrame.Position,
            u207.Position,
        }, {
            _LocalPlayer.Character,
            u206,
        }) == 0 or _Aimbot.Wallbang))) then
            return u207, u207.Position + _new2(_random(1, 10), _random(1, 10), _random(1, 10)) / 10, _new2(0, 1, 0), u207.Material
        else
            return v212(...)
        end
    end,
}
u209.FindPartOnRayWithIgnoreList = {
    _Workspace,
    _Workspace.FindPartOnRayWithIgnoreList,
    function(...)
        local v213 = u209.FindPartOnRayWithIgnoreList[4]

        if u208 and (u207 and not checkcaller()) then
            local v214 = getcallingscript()
            local v215 = _random(1, 100) < _Aimbot.SilentAimHitChance

            if v214.Name ~= 'ControlModule' and (u206 and (v215 and (#_GetPartsObscuringTarget(_CurrentCamera, {
                _CurrentCamera.CFrame.Position,
                u207.Position,
            }, {
                _LocalPlayer.Character,
                u206,
            }) == 0 or _Aimbot.Wallbang))) then
                return u207, u207.Position + _new2(_random(1, 10), _random(1, 10), _random(1, 10)) / 10, _new2(0, 1, 0), u207.Material
            end
        end

        return v213(...)
    end,
}

local v216, v217, v218 = pairs(u209)

while true do
    local v219

    v218, v219 = v216(v217, v218)

    if v218 == nil then
        break
    end

    v219[4] = hookfunction(v219[2], v219[3])
end

local v220 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()
local v221 = v220:MakeWindow({
    IntroText = 'by thaibao7444',
    Name = 'Tbao Hub | Arsenal',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = '',
})

Tab = v221:MakeTab({
    Name = 'Main',
    Icon = 'rbxassetid://15862513462',
    PremiumOnly = false,
})

v220:MakeNotification({
    Name = 'Tbao Hub',
    Content = 'New script arsenal 31/3/2024',
    Image = 'rbxassetid://15862513462',
    Time = 10,
})
Tab:AddSection({
    Name = 'Main',
})
Tab:AddButton({
    Name = 'Inf ammon',
    Callback = function()
        while wait() do
            game:GetService('Players').LocalPlayer.PlayerGui.GUI.Client.Variables.ammocount.Value = 999
            game:GetService('Players').LocalPlayer.PlayerGui.GUI.Client.Variables.ammocount2.Value = 999
        end
    end,
})
Tab:AddButton({
    Name = 'Silent aim',
    Callback = function()
        function getplrsname()
            local v222, v223, v224 = pairs(game:GetChildren())

            while true do
                local v225

                v224, v225 = v222(v223, v224)

                if v224 == nil then
                    break
                end
                if v225.ClassName == 'Players' then
                    return v225.Name
                end
            end
        end

        local u226 = getplrsname()
        local _LocalPlayer2 = game[u226].LocalPlayer

        coroutine.resume(coroutine.create(function()
            while wait(1) do
                coroutine.resume(coroutine.create(function()
                    local v228, v229, v230 = pairs(game[u226]:GetPlayers())

                    while true do
                        local v231

                        v230, v231 = v228(v229, v230)

                        if v230 == nil then
                            break
                        end
                        if v231.Name ~= _LocalPlayer2.Name and v231.Character then
                            v231.Character.RightUpperLeg.CanCollide = false
                            v231.Character.RightUpperLeg.Transparency = 75
                            v231.Character.RightUpperLeg.Size = Vector3.new(21, 21, 21)
                            v231.Character.LeftUpperLeg.CanCollide = false
                            v231.Character.LeftUpperLeg.Transparency = 75
                            v231.Character.LeftUpperLeg.Size = Vector3.new(21, 21, 21)
                            v231.Character.HeadHB.CanCollide = false
                            v231.Character.HeadHB.Transparency = 75
                            v231.Character.HeadHB.Size = Vector3.new(21, 21, 21)
                            v231.Character.HumanoidRootPart.CanCollide = false
                            v231.Character.HumanoidRootPart.Transparency = 75
                            v231.Character.HumanoidRootPart.Size = Vector3.new(21, 21, 21)
                        end
                    end
                end))
            end
        end))
    end,
})

local u232 = false

Tab:AddToggle({
    Name = 'Aimbot',
    Callback = function(p233)
        u232 = p233
    end,
})
Tab:AddSection({
    Name = 'Fov',
})
Tab:AddToggle({
    Name = 'Show fov',
    Callback = function(p234)
        _Aimbot.ShowFov = p234
        _Circle.Visible = p234
    end,
})
Tab:AddSlider({
    Name = 'Fov',
    Min = 10,
    Max = 800,
    Default = 110,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = '',
    Callback = function(p235)
        _Aimbot.FovSize = p235
        _Circle.Radius = p235
    end,
})
Tab:AddColorpicker({
    Name = 'Colorpicker',
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(p236)
        _Aimbot.FovColor = p236
        _Circle.Color = p236
        _Line.Color = p236
    end,
})
Tab:AddButton({
    Name = 'Walk bang',
    Callback = function()
        local _CurrentCamera2 = workspace.CurrentCamera
        local u238 = game.GetService(game, 'Players')
        local _LocalPlayer3 = u238.LocalPlayer
        local v240 = _LocalPlayer3
        local u241 = _LocalPlayer3.GetMouse(v240)

        function ClosestPlayer()
            local _huge7 = math.huge
            local v243, v244, v245 = pairs(u238:GetPlayers())
            local v246 = nil

            while true do
                local v247

                v245, v247 = v243(v244, v245)

                if v245 == nil then
                    break
                end
                if v247 ~= _LocalPlayer3 and (v247.Team ~= _LocalPlayer3 and v247.Character) then
                    local v248 = v247.Character.FindFirstChild(v247.Character, 'Head')

                    if v248 then
                        local v249, v250 = _CurrentCamera2:WorldToScreenPoint(v248.Position)

                        if v250 then
                            local v251 = Vector2.new(u241.X, u241.Y)
                            local _Magnitude6 = (Vector2.new(v249.X, v249.Y) - v251).Magnitude

                            if _Magnitude6 < _huge7 then
                                v246 = v247
                                _huge7 = _Magnitude6
                            end
                        end
                    end
                end
            end

            return v246
        end

        local v253 = getrawmetatable(game)
        local ___namecall2 = v253.__namecall
        local ___index2 = v253.__index

        setreadonly(v253, false)

        v253.__namecall = newcclosure(function(p256, ...)
            local v257 = {...}

            if getnamecallmethod() == 'FindPartOnRayWithIgnoreList' and not checkcaller() then
                local v258 = ClosestPlayer()

                if v258 and (v258.Character and v258.Character.FindFirstChild(v258.Character, 'Head')) then
                    v257[1] = Ray.new(_CurrentCamera2.CFrame.Position, (v258.Character.Head.Position - _CurrentCamera2.CFrame.Position).Unit * 1000)

                    return ___namecall2(p256, unpack(v257))
                end
            end

            return ___namecall2(p256, ...)
        end)
        v253.__index = newcclosure(function(p259, p260)
            if p260 == 'Clips' then
                return workspace.Map
            else
                return ___index2(p259, p260)
            end
        end)

        setreadonly(v253, true)
    end,
})

Tab = v221:MakeTab({
    Name = 'Player',
    Icon = 'rbxassetid://15862513462',
    PremiumOnly = false,
})

Tab:AddSection({
    Name = 'Player',
})
Tab:AddButton({
    Name = 'No clip',
    Callback = function()
        local u261 = nil
        local u262 = nil

        function noclip()
            u262 = false

            local function v267()
                if u262 == false and game.Players.LocalPlayer.Character ~= nil then
                    local v263, v264, v265 = pairs(game.Players.LocalPlayer.Character:GetDescendants())

                    while true do
                        local v266

                        v265, v266 = v263(v264, v265)

                        if v265 == nil then
                            break
                        end
                        if v266:IsA('BasePart') and (v266.CanCollide and v266.Name ~= floatName) then
                            v266.CanCollide = false
                        end
                    end
                end

                wait(0.21)
            end

            u261 = game:GetService('RunService').Stepped:Connect(v267)
        end
        function clip()
            if u261 then
                u261:Disconnect()
            end

            u262 = true
        end

        noclip()
    end,
})
Tab:AddButton({
    Name = 'Day',
    Callback = function()
        game.Lighting.ClockTime = 10
    end,
})
Tab:AddButton({
    Name = 'Night',
    Callback = function()
        game.Lighting.ClockTime = 20
    end,
})
Tab:AddSection({
    Name = 'Inf',
})
Tab:AddToggle({
    Name = 'Inf jump',
    Callback = function(p268)
        local u269 = p268

        game:GetService('UserInputService').JumpRequest:connect(function()
            if u269 then
                game:GetService('Players').LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
            end
        end)
    end,
})
Tab:AddButton({
    Name = 'Full bright',
    Callback = function(p270)
        dofullbright(p270)
    end,
})

local _Lighting = game:GetService('Lighting')

function dofullbright()
    _Lighting.Ambient = Color3.new(1, 1, 1)
    _Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
    _Lighting.ColorShift_Top = Color3.new(1, 1, 1)
    game.Lighting.FogEnd = 100000
    game.Lighting.FogStart = 0
    game.Lighting.ClockTime = 14
    game.Lighting.Brightness = 2
    game.Lighting.GlobalShadows = false
end

Tab = v221:MakeTab({
    Name = 'Walk',
    Icon = 'rbxassetid://15862513462',
    PremiumOnly = false,
})

Tab:AddSection({
    Name = 'Walk',
})
game:GetService('Players')

getgenv().TPSpeed = 3
getgenv().TPWalk = false

local function u273(p272)
    if tonumber(p272) ~= nil or p272 == 'inf' then
        return true
    end
end

Tab:AddTextbox({
    Name = 'Speed',
    Default = '',
    TextDisappear = false,
    Callback = function(p274)
        getgenv().TPSpeed = p274
    end,
})
Tab:AddToggle({
    Name = 'Loop speed',
    Callback = function(p275)
        getgenv().TPWalk = p275

        local _Heartbeat = game:GetService('RunService').Heartbeat
        local _Character = game:GetService('Players').LocalPlayer.Character
        local v278

        if _Character then
            v278 = _Character:FindFirstChildWhichIsA('Humanoid')
        else
            v278 = _Character
        end

        while getgenv().TPWalk and (_Heartbeat:Wait() and (_Character and (v278 and v278.Parent))) do
            if v278.MoveDirection.Magnitude > 0 then
                if getgenv().TPSpeed and u273(getgenv().TPSpeed) then
                    _Character:TranslateBy(v278.MoveDirection * tonumber(getgenv().TPSpeed))
                else
                    _Character:TranslateBy(v278.MoveDirection)
                end
            end
        end
    end,
})
Tab:AddTextbox({
    Name = 'Jump',
    Default = '',
    TextDisappear = false,
    Callback = function(p279)
        local u280 = p279
        local _LocalPlayer4 = game:GetService('Players').LocalPlayer
        local _Humanoid = _LocalPlayer4.Character:WaitForChild('Humanoid')

        _Humanoid.UseJumpPower = false

        _Humanoid.Jumping:Connect(function(p283)
            if p283 then
                _LocalPlayer4.Character.HumanoidRootPart.Velocity = _LocalPlayer4.Character.HumanoidRootPart.Velocity * Vector3.new(1, 0, 1) + Vector3.new(0, u280, 0)
            end
        end)
    end,
})
Tab:AddSection({
    Name = 'Hitbox',
})
Tab:AddTextbox({
    Name = 'Hitbox',
    Default = '',
    TextDisappear = false,
    Callback = function(p284)
        _G.HeadSize = p284
        _G.Disabled = true

        game:GetService('RunService').RenderStepped:connect(function()
            if _G.Disabled then
                local v285 = next
                local v286, v287 = game:GetService('Players'):GetPlayers()

                while true do
                    local u288

                    v287, u288 = v285(v286, v287)

                    if v287 == nil then
                        break
                    end
                    if u288.Name ~= game:GetService('Players').LocalPlayer.Name then
                        pcall(function()
                            u288.Character.HumanoidRootPart.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
                            u288.Character.HumanoidRootPart.Transparency = 0.7
                            u288.Character.HumanoidRootPart.BrickColor = BrickColor.new('Really blue')
                            u288.Character.HumanoidRootPart.Material = 'Neon'
                            u288.Character.HumanoidRootPart.CanCollide = false
                        end)
                    end
                end
            end
        end)
    end,
})
Tab:AddButton({
    Name = 'Hitbox big',
    Callback = function()
        function getplrsname()
            local v289, v290, v291 = pairs(game:GetChildren())

            while true do
                local v292

                v291, v292 = v289(v290, v291)

                if v291 == nil then
                    break
                end
                if v292.ClassName == 'Players' then
                    return v292.Name
                end
            end
        end

        local u293 = getplrsname()
        local _LocalPlayer5 = game[u293].LocalPlayer

        coroutine.resume(coroutine.create(function()
            while wait(1) do
                coroutine.resume(coroutine.create(function()
                    local v295, v296, v297 = pairs(game[u293]:GetPlayers())

                    while true do
                        local v298

                        v297, v298 = v295(v296, v297)

                        if v297 == nil then
                            break
                        end
                        if v298.Name ~= _LocalPlayer5.Name and v298.Character then
                            v298.Character.LowerTorso.CanCollide = false
                            v298.Character.LowerTorso.Material = 'Neon'
                            v298.Character.LowerTorso.Size = Vector3.new(10, 10, 10)
                            v298.Character.HumanoidRootPart.Size = Vector3.new(10, 10, 10)
                        end
                    end
                end))
            end
        end))
    end,
})

Tab = v221:MakeTab({
    Name = 'Esp',
    Icon = 'rbxassetid://15862513462',
    PremiumOnly = false,
})

local u299 = false
local u300 = {}

Tab:AddToggle({
    Name = 'Esp color',
    Callback = function(p301)
        u299 = p301

        if not p301 then
            local v302, v303, v304 = pairs(u300)

            while true do
                local v305

                v304, v305 = v302(v303, v304)

                if v304 == nil then
                    break
                end

                v305:Remove()
            end

            u300 = {}
        end
    end,
})
game:GetService('RunService').RenderStepped:Connect(function()
    if u299 then
        local v306, v307, v308 = pairs(game:GetService('Players'):GetPlayers())

        while true do
            local v309

            v308, v309 = v306(v307, v308)

            if v308 == nil then
                break
            end
            if v309 ~= game.Players.LocalPlayer and (v309.Team ~= game.Players.LocalPlayer.Team and v309.Character) and v309.Character:FindFirstChild('HumanoidRootPart') then
                local _HumanoidRootPart = v309.Character:FindFirstChild('HumanoidRootPart')
                local v311 = u300[v309]

                if v311 then
                    v311.Size = _HumanoidRootPart.Size + Vector3.new(5, 5, 5)
                    v311.Adornee = _HumanoidRootPart
                else
                    local _BoxHandleAdornment = Instance.new('BoxHandleAdornment', _HumanoidRootPart)

                    u300[v309] = _BoxHandleAdornment
                    _BoxHandleAdornment.Size = _HumanoidRootPart.Size + Vector3.new(5, 5, 5)
                    _BoxHandleAdornment.AlwaysOnTop = true
                    _BoxHandleAdornment.ZIndex = 10
                    _BoxHandleAdornment.Transparency = 0.5
                    _BoxHandleAdornment.Color3 = Color3.new(0, 0, 1)
                end
            end
        end

        local v313, v314, v315 = pairs(u300)

        while true do
            local v316

            v315, v316 = v313(v314, v315)

            if v315 == nil then
                break
            end
            if v315.Team == game.Players.LocalPlayer.Team or not v315.Character or not v315.Character:FindFirstChild('HumanoidRootPart') then
                v316:Remove()

                u300[v315] = nil
            end
        end
    end
    if u232 then
        local _Head = getClosestPlayerToCursor('Head')

        if _Head and _Head.Character and (_Head.Character:FindFirstChild('HumanoidRootPart') and _Head.Team ~= game.Players.LocalPlayer.Team) then
            lookAt(workspace.CurrentCamera.CFrame.p, _Head.Character:FindFirstChild('Head').Position)
        end
    end
end)

function lookAt(p318, p319)
    workspace.CurrentCamera.CFrame = CFrame.new(p318, p319)
end
function getClosestPlayerToCursor(p320)
    local _huge8 = math.huge
    local v322, v323, v324 = pairs(game:GetService('Players'):GetPlayers())
    local v325 = nil

    while true do
        local v326

        v324, v326 = v322(v323, v324)

        if v324 == nil then
            break
        end
        if v326 ~= game.Players.LocalPlayer and (v326.Team ~= game.Players.LocalPlayer.Team and (game.Players.LocalPlayer.Character and v326.Character)) and (v326.Character:FindFirstChild(p320) and game.Players.LocalPlayer.Character:FindFirstChild(p320)) then
            local v327, v328 = workspace.CurrentCamera:WorldToViewportPoint(v326.Character[p320].Position)
            local _magnitude = (Vector2.new(v327.x, v327.y) - Vector2.new(workspace.CurrentCamera.ViewportSize.x / 2, workspace.CurrentCamera.ViewportSize.y / 2)).magnitude

            if _magnitude < _huge8 and v328 then
                if _magnitude < 400 then
                    v325 = v326
                    _huge8 = _magnitude
                end
            end
        end
    end

    return v325
end

Tab:AddToggle({
    Name = 'Esp name',
    Default = false,
    Callback = function(p330)
        u93.NamesEnabled = p330
    end,
})
Tab:AddToggle({
    Name = 'Esp heath',
    Default = false,
    Callback = function(p331)
        u93.HealthEnabled = p331
    end,
})
Tab:AddToggle({
    Name = 'Esp box',
    Default = false,
    Callback = function(p332)
        u93.BoxEsp = p332

        local v333 = {
            Box = {Visible = p332},
        }

        u121(v333)
    end,
})
Tab:AddToggle({
    Name = 'Esp distance',
    Default = false,
    Callback = function(p334)
        u93.DistanceEnabled = p334
    end,
})
Tab:AddDropdown({
    Name = 'Esp team',
    Default = 'Enemies',
    Options = {
        'Enemies',
        'All',
        'Allies',
    },
    Callback = function(p335)
        table.clear(u93.BlacklistedTeams)

        if p335 == 'Enemies' then
            table.insert(u93.BlacklistedTeams, _LocalPlayer.Team)
        end
        if p335 == 'Allies' then
            local v336 = _Teams:GetTeams()

            table.remove(v336, table.find(v336, _LocalPlayer.Team))

            u93.BlacklistedTeams = v336
        end
    end,
})
Tab:AddColorpicker({
    Name = 'Colorpicker',
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(p337)
        u93.TeamColors = false
        u93.Color = p337

        local v338 = {
            Box = {Color = p337},
            Text = {Color = p337},
            Tracer = {Color = p337},
        }

        u121(v338)
    end,
})

Tab = v221:MakeTab({
    Name = 'Gun',
    Icon = 'rbxassetid://15862513462',
    PremiumOnly = false,
})

Tab:AddSection({
    Name = 'Gun mod',
})

local _ReplicatedStorage = game.ReplicatedStorage

Tab:AddButton({
    Name = 'Rambow gun',
    Callback = function(_)
        local u340 = 1

        function zigzag(p341)
            return math.acos(math.cos(p341 * math.pi)) / math.pi
        end

        game:GetService('RunService').RenderStepped:Connect(function()
            if game.Workspace.Camera:FindFirstChild('Arms') then
                local v342, v343, v344 = pairs(game.Workspace.Camera.Arms:GetDescendants())

                while true do
                    local v345

                    v344, v345 = v342(v343, v344)

                    if v344 == nil then
                        break
                    end
                    if v345.ClassName == 'MeshPart' then
                        v345.Color = Color3.fromHSV(zigzag(u340), 1, 1)
                        u340 = u340 + 0.0001
                    end
                end
            end
        end)

        net = true
        notify = true
    end,
})
Tab:AddButton({
    Name = 'Fire rate',
    Callback = function()
        local v346, v347, v348 = pairs(_ReplicatedStorage.Weapons:GetDescendants())

        while true do
            local v349

            v348, v349 = v346(v347, v348)

            if v348 == nil then
                break
            end
            if v349.Name == 'FireRate' then
                v349.Value = 0.05
            end
        end
    end,
})
Tab:AddSection({
    Name = 'Gun',
})
Tab:AddButton({
    Name = 'Recoil control',
    Callback = function()
        local v350, v351, v352 = pairs(_ReplicatedStorage.Weapons:GetDescendants())

        while true do
            local v353

            v352, v353 = v350(v351, v352)

            if v352 == nil then
                break
            end
            if v353.Name == 'RecoilControl' then
                v353.Value = 0
            end
        end
    end,
})
Tab:AddButton({
    Name = 'Reload time',
    Callback = function()
        local v354, v355, v356 = pairs(_ReplicatedStorage.Weapons:GetDescendants())

        while true do
            local v357

            v356, v357 = v354(v355, v356)

            if v356 == nil then
                break
            end
            if v357.Name == 'ReloadTime' then
                v357.Value = 0.1
            end
        end
    end,
})
Tab:AddButton({
    Name = 'Max spread',
    Callback = function()
        local v358, v359, v360 = pairs(_ReplicatedStorage.Weapons:GetDescendants())

        while true do
            local v361

            v360, v361 = v358(v359, v360)

            if v360 == nil then
                break
            end
            if v361.Name == 'MaxSpread' then
                v361.Value = 0
            end
        end
    end,
})

Tab = v221:MakeTab({
    Name = 'Misc',
    Icon = 'rbxassetid://15862513462',
    PremiumOnly = false,
})

Tab:AddSection({
    Name = 'Chat',
})

function SpamChat()
    while autochat == true do
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer('Tbao Hub On Top', 'All')
        wait(1)
    end
end

Tab:AddToggle({
    Name = 'Chat spam',
    Callback = function(p362)
        autochat = p362

        SpamChat()
    end,
})
Tab:AddSection({
    Name = 'Sever',
})
Tab:AddButton({
    Name = 'Rejoin',
    Callback = function()
        local _TeleportService = game:GetService('TeleportService')
        local _LocalPlayer6 = game:GetService('Players').LocalPlayer

        _TeleportService:Teleport(game.PlaceId, _LocalPlayer6)
    end,
})
Tab:AddButton({
    Name = 'Server hop',
    Callback = function()
        local _HttpService2 = game:GetService('HttpService')
        local _TeleportService2 = game:GetService('TeleportService')
        local _PlaceId2 = game.PlaceId
        local u368 = 'https://games.roblox.com/v1/games/' .. _PlaceId2 .. '/servers/Public?sortOrder=Asc&limit=100'

        function ListServers(p369)
            return _HttpService2:JSONDecode((game:HttpGet(u368 .. (p369 and '&cursor=' .. p369 or ''))))
        end

        local v370 = nil

        repeat
            local v371 = ListServers(v370)
            local v372 = v371.data[1]

            v370 = v371.nextPageCursor
        until v372

        _TeleportService2:TeleportToPlaceInstance(_PlaceId2, v372.id, game.Players.LocalPlayer)
    end,
})
Tab:AddSection({
    Name = 'Fps',
})
Tab:AddButton({
    Name = 'Fps cap',
    Callback = function()
        ({}).FullBright = false

        local v373 = next
        local v374, v375 = game:GetDescendants()
        local v376 = {
            Textures = false,
            VisualEffects = true,
            Parts = true,
            Particles = true,
            Sky = true,
        }
        local v377 = {}

        while true do
            local v378

            v375, v378 = v373(v374, v375)

            if v375 == nil then
                break
            end
            if v376.Parts and (v378:IsA('Part') or (v378:IsA('Union') or v378:IsA('BasePart'))) then
                v378.Material = Enum.Material.SmoothPlastic

                table.insert(v377, 1, v378)
            end
            if v376.Particles and (v378:IsA('ParticleEmitter') or (v378:IsA('Smoke') or (v378:IsA('Explosion') or (v378:IsA('Sparkles') or v378:IsA('Fire'))))) then
                v378.Enabled = false

                table.insert(v377, 1, v378)
            end
            if v376.VisualEffects and (v378:IsA('BloomEffect') or (v378:IsA('BlurEffect') or (v378:IsA('DepthOfFieldEffect') or v378:IsA('SunRaysEffect')))) then
                v378.Enabled = false

                table.insert(v377, 1, v378)
            end
            if v376.Textures and (v378:IsA('Decal') or v378:IsA('Texture')) then
                v378.Texture = ''

                table.insert(v377, 1, v378)
            end
            if v376.Sky and v378:IsA('Sky') then
                v378.Parent = nil

                table.insert(v377, 1, v378)
            end
        end
    end,
})

Tab = v221:MakeTab({
    Name = 'Info',
    Icon = 'rbxassetid://15862513462',
    PremiumOnly = false,
})

Tab:AddSection({
    Name = 'By thaibao7444',
})
Tab:AddSection({
    Name = 'YBT Tbao',
})

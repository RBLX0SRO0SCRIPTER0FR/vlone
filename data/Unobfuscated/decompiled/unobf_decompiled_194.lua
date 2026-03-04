
local u1 = {}
local v2 = {
    camera = workspace.CurrentCamera,
    runservice = game:GetService('RunService'),
    userinput = game:GetService('UserInputService'),
    lighting = game:GetService('Lighting'),
    localchar = workspace.Ignore.LocalCharacter,
}

u1.varis = v2
u1.aim = {
    enabled = false,
    smooth = 1,
    fov = 0,
    realfov = 0,
    dynamic = false,
    autocalc = false,
    teamcheck = false,
    aicheck = false,
}
u1.hitbox = {
    enabled = false,
    width = 6,
    height = 6,
    tpe = 'Head',
    teamcheck = false,
    aicheck = false,
}
u1.exploits = {
    enabled = false,
    longneck = false,
    jumpshoot = false,
    omnisprint = false,
}
u1.esp = {
    enabled = false,
    box = false,
    name = false,
    weapon = false,
    healtbar = false,
    sleep = false,
    aicheck = false,
    maxdist = 1500,
    boxtype = 'corner',
    fonts = {},
}
u1.target = nil
u1.holding = false
u1.aiming = false

local _Circle = Drawing.new('Circle')

_Circle.Position = Vector2.new(u1.varis.camera.ViewportSize.X / 2, u1.varis.camera.ViewportSize.Y / 2)
_Circle.Radius = 1.5
_Circle.Color = Color3.fromRGB(255, 255, 255)
_Circle.Visible = false

local v4, v5, v6 = pairs(game:GetService('ReplicatedStorage').HandModels:GetChildren())

while true do
    local v7

    v6, v7 = v4(v5, v6)

    if v6 == nil then
        break
    end

    v7:SetAttribute('name', v7.Name)
end

function u1.esp.registerfont(_, p8, p9, p10, p11)
    if not isfile(p11.Id) then
        writefile(p11.Id, p11.Font)
    end
    if isfile(p8 .. '.font') then
        delfile(p8 .. '.font')
    end

    local v12 = {
        name = p8,
        faces = {
            {
                name = 'Regular',
                weight = p9,
                style = p10,
                assetId = getcustomasset(p11.Id),
            },
        },
    }

    writefile(p8 .. '.font', game:GetService('HttpService'):JSONEncode(v12))

    return getcustomasset(p8 .. '.font')
end

local _fonts = u1.esp.fonts
local _new = Font.new
local _esp = u1.esp
local v16 = _esp
local _registerfont = _esp.registerfont
local v18 = {
    Id = 'smallest_pixel-7.ttf',
    Font = crypt.base64.decode(game:HttpGet('https://efial.wtf/Main/SmallestPixel')),
}

_fonts.smallestpixel7 = _new(_registerfont(v16, 'smallestpixel7', 200, 'normal', v18))

if not isfolder('frag') then
    makefolder('frag')
end
if not isfolder('frag/configs') then
    makefolder('frag/configs')
end
if not isfolder('frag/configs/trident') then
    makefolder('frag/configs/trident')
end

function u1.sleepcheck(_, p19)
    local _AnimationController = p19:FindFirstChild('AnimationController')

    if _AnimationController then
        _AnimationController = p19.AnimationController:GetPlayingAnimationTracks()
    end

    local v21, v22, v23 = pairs(_AnimationController)

    while true do
        local v24

        v23, v24 = v21(v22, v23)

        if v23 == nil then
            break
        end
        if v24.IsPlaying and v24.Animation.AnimationId == 'rbxassetid://13280887764' then
            return true
        end
    end

    return false
end
function u1.AICheck(_, p25, p26)
    return u1.aim.aicheck and (p26 == 'aim' and (p25:FindFirstChild('Head') and (p25.Head.CollisionGroup == 'NPC' or p25.Head.CollisionGroup == 'GroundItems'))) and true or (u1.hitbox.aicheck and (p26 == 'hitbox' and (p25:FindFirstChild('Head') and (p25.Head.CollisionGroup == 'NPC' or p25.Head.CollisionGroup == 'GroundItems'))) and true or (u1.esp.aicheck and (p26 == 'esp' and (p25:FindFirstChild('Head') and (p25.Head.CollisionGroup == 'NPC' or p25.Head.CollisionGroup == 'GroundItems'))) and true or false))
end
function u1.TeamCheck(_, p27, p28)
    return u1.aim.teamcheck and (p28 == 'aim' and (p27:FindFirstChild('Head') and p27.Head.Dot.Enabled)) and true or (u1.hitbox.teamcheck and (p28 == 'hitbox' and (p27:FindFirstChild('Head') and p27.Head.Dot.Enabled)) and true or false)
end
function u1.getplayer(_)
    local _huge = math.huge
    local v30 = u1.varis.camera.ViewportSize / 2
    local v31, v32, v33 = pairs(workspace:GetChildren())
    local v34 = nil

    while true do
        local v35

        v33, v35 = v31(v32, v33)

        if v33 == nil then
            break
        end
        if v35:FindFirstChild('HumanoidRootPart') and not (u1:sleepcheck(v35) or (u1:AICheck(v35, 'aim') or u1:TeamCheck(v35, 'aim'))) then
            local v36, v37 = u1.varis.camera.WorldToViewportPoint(u1.varis.camera, v35:GetPivot().Position)
            local _magnitude = (Vector2.new(v36.X, v36.Y) - v30).magnitude

            if _magnitude < _Circle.Radius and _magnitude < _huge then
                if v37 then
                    v34 = v35
                    _huge = _magnitude
                end
            end
        end
    end

    return v34
end

u1.varis.userinput.InputBegan:Connect(function(_, p39)
    if not p39 then
        if u1.holding and not (u1.target or u1.aiming) then
            u1.aiming = true

            repeat
                task.wait()
            until u1:getplayer() ~= nil and u1.aiming

            if u1.aiming and u1:getplayer() ~= nil then
                u1.target = u1:getplayer()
            end
        end
    end
end)
u1.varis.userinput.InputEnded:Connect(function(_, p40)
    if not p40 then
        if not u1.holding and u1.aiming then
            u1.target = nil
            u1.aiming = false
        end
    end
end)

local u41 = Vector3.new(0, 0, 0)
local u42 = Vector3.new(0, 0, 0)

function u1.CalculateVelocity(_, p43, p44, p45, p46)
    return p45:Lerp((p43.Position - p44) / p46 * 0.18, 0.1), p43.Position
end

local u47 = {
    AR15 = {
        Speed = 1300,
        Drop = 3,
    },
    Blunderbuss = {
        Speed = 600,
        Drop = 3.5,
    },
    Bow = {
        Speed = 300,
        Drop = 3,
    },
    C9 = {
        Speed = 600,
        Drop = 3,
    },
    Crossbow = {
        Speed = 450,
        Drop = 3,
    },
    EnergyRifle = {
        Speed = 2000,
        Drop = 1.1,
    },
    GaussRifle = {
        Speed = 3000,
        Drop = 2,
    },
    HMAR = {
        Speed = 1000,
        Drop = 3.5,
    },
    LeverActionRifle = {
        Speed = 1200,
        Drop = 1.5,
    },
    M4A1 = {
        Speed = 1300,
        Drop = 4,
    },
    PipePistol = {
        Speed = 500,
        Drop = 3,
    },
    PipeSMG = {
        Speed = 600,
        Drop = 3,
    },
    PumpShotgun = {
        Speed = 600,
        Drop = 2,
    },
    SCAR = {
        Speed = 1300,
        Drop = 4,
    },
    SVD = {
        Speed = 1400,
        Drop = 2,
    },
    USP9 = {
        Speed = 600,
        Drop = 3,
    },
    UZI = {
        Speed = 600,
        Drop = 3,
    },
    None = {
        Speed = 3000,
        Drop = 1,
    },
}

function u1.GetHoldingWeapon(_)
    if workspace.Ignore:FindFirstChild('FPSArms') and workspace.Ignore.FPSArms:FindFirstChild('HandModel') then
        local _HandModel = workspace.Ignore.FPSArms.HandModel

        if _HandModel and _HandModel:GetAttribute('name') then
            return tostring(_HandModel:GetAttribute('name'))
        end
    end

    return 'None'
end
function u1.GetProjectileInfo(_)
    local v49 = u1:GetHoldingWeapon()

    if not v49 then
        return 0, 0
    end

    local v50 = u47[v49]

    return v50.Speed, v50.Drop
end
function u1.GetPrediction(_, p51)
    local v52, v53 = u1:GetProjectileInfo()

    if v52 and (v53 and u1.target ~= nil) then
        local _Magnitude = (u1.varis.camera.CFrame.Position - u1.target.Head.Position).Magnitude
        local v55 = _Magnitude / v52
        local v56 = Vector3.new(p51.X, 0, p51.Z)
        local v57 = v53 ^ ((v55 + _Magnitude / (v52 * v55 * v52 ^ 2)) * v53) - 1

        if v57 == v57 then
            local v58 = (u1.target.Head.Position - u1.varis.camera.CFrame.Position).Magnitude / v52

            return u1.target.Head.Position + v56 * v58 * 7.5 + Vector3.new(0, v57, 0)
        end
    end

    return Vector3.new(0, 0, 0)
end

local function u64(p59, p60)
    if typeof(p59) == 'string' then
        p59 = Instance.new(p59) or p59
    end

    local v61 = next
    local v62 = nil

    while true do
        local v63

        v62, v63 = v61(p60, v62)

        if v62 == nil then
            break
        end

        p59[v62] = v63
    end

    return p59
end

local v65 = u64
local v66 = {
    Parent = game:GetService('CoreGui'),
    Name = 'ESPHolder',
}
local _ScreenGui = v65('ScreenGui', v66)

local function u69(p68)
    return math.floor((p68.Position - u1.varis.camera.CFrame.Position).Magnitude)
end
local function u100(p70)
    local _Frame = u64('Frame', {
        Parent = _ScreenGui,
        Name = 'Player',
    })
    local _UIStroke = u64('UIStroke', {
        Parent = _Frame,
        Name = 'MainFrameStroke',
    })
    local _UIStroke2 = u64('UIStroke', {
        Parent = u64('Frame', {
            Parent = _Frame,
            Name = 'Player',
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
        }),
        Name = 'MainFrameStroke',
    })
    local _TextLabel = u64('TextLabel', {
        Parent = _ScreenGui,
        Name = 'Name',
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 100, 0, 20),
        FontFace = u1.esp.fonts.smallestpixel7,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0, -11),
        TextSize = 11,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeTransparency = 0,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        RichText = true,
    })
    local _TextLabel2 = u64('TextLabel', {
        Parent = _ScreenGui,
        Name = 'Weapon',
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 100, 0, 20),
        FontFace = u1.esp.fonts.smallestpixel7,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 1, 0),
        TextSize = 11,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeTransparency = 0,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        RichText = true,
    })
    local _Frame2 = u64('Frame', {
        Name = 'LeftTop',
        ZIndex = 1,
        Parent = _ScreenGui,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.new(0, 0, 0, 0),
    })
    local _Frame3 = u64('Frame', {
        Name = 'LeftSide',
        ZIndex = 0,
        Parent = _ScreenGui,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.new(0, 0, 0, 0),
    })
    local _Frame4 = u64('Frame', {
        Name = 'RightTop',
        ZIndex = 1,
        Parent = _ScreenGui,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.new(0, 0, 0, 0),
    })
    local _Frame5 = u64('Frame', {
        Name = 'RightSide',
        ZIndex = 0,
        Parent = _ScreenGui,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.new(0, 0, 0, 0),
    })
    local _Frame6 = u64('Frame', {
        Name = 'BottomSide',
        ZIndex = 1,
        Parent = _ScreenGui,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.new(0, 0, 0, 0),
    })
    local _Frame7 = u64('Frame', {
        Name = 'BottomDown',
        ZIndex = 0,
        Parent = _ScreenGui,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.new(0, 0, 0, 0),
    })
    local _Frame8 = u64('Frame', {
        Name = 'BottomRightSide',
        ZIndex = 1,
        Parent = _ScreenGui,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.new(0, 0, 0, 0),
    })
    local _Frame9 = u64('Frame', {
        Name = 'BottomRightDown',
        ZIndex = 0,
        Parent = _ScreenGui,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.new(0, 0, 0, 0),
    })

    u64('Frame', {
        Parent = _Frame9,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    })
    u64('Frame', {
        Parent = _Frame5,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    })
    u64('Frame', {
        Parent = _Frame3,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    })
    u64('Frame', {
        Parent = _Frame7,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    })

    local _Frame10 = u64('Frame', {
        Parent = _ScreenGui,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0,
    })
    local _Frame11 = u64('Frame', {
        Parent = _ScreenGui,
        ZIndex = -1,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0,
    })

    u64('UIGradient', {
        Parent = _Frame10,
        Enabled = true,
        Rotation = -90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 140, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 255, 0)),
        }),
    })

    local function u86()
        _Frame.Visible = false
        _TextLabel.Visible = false
        _TextLabel2.Visible = false
        _Frame10.Visible = false
        _Frame11.Visible = false
        _Frame2.Visible = false
        _Frame3.Visible = false
        _Frame4.Visible = false
        _Frame5.Visible = false
        _Frame6.Visible = false
        _Frame7.Visible = false
        _Frame8.Visible = false
        _Frame9.Visible = false
    end
    local function u88(p87)
        if p87 and p87:GetAttribute('name') then
            return tostring(p87:GetAttribute('name'))
        else
            return nil
        end
    end

    local u89 = nil

    u89 = u1.varis.runservice.Heartbeat:Connect(function()
        if p70 and p70:FindFirstChild('HumanoidRootPart') then
            local v90, v91 = u1.varis.camera:WorldToScreenPoint(p70.HumanoidRootPart.Position)
            local v92 = 15 / (v90.Z * math.tan(math.rad(workspace.CurrentCamera.FieldOfView * 0.5)) * 2) * 100
            local v93 = u69(p70.HumanoidRootPart)
            local v94 = 2.4 * v92
            local v95 = 3.79 * v92
            local v96 = 3.9 * v92
            local v97 = u1.esp.boxtype == 'corner'

            if v91 and u1.esp.enabled then
                if u1.esp.sleep and u1:sleepcheck(p70) then
                    u86()

                    return
                end
                if u1.esp.aicheck and (u1:AICheck(p70, 'esp') and p70.Head.Nametag.tag.Text == 'Shylou2644') then
                    u86()

                    return
                end
                if u1.esp.box then
                    if u1.esp.boxtype ~= 'corner' then
                        if u1.esp.boxtype == 'box' then
                            _Frame.Position = UDim2.new(0, v90.X - 3 * v92 / 2, 0, v90.Y - 4.5 * v92 / 2.25)
                            _Frame.Size = UDim2.new(0, 3 * v92, 0, 4.5 * v92)
                            _Frame.Visible = not v97
                            _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                            _Frame.BackgroundTransparency = 1
                            _Frame.BorderSizePixel = 1
                            _UIStroke.Color = Color3.fromRGB(0, 0, 0)
                            _UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
                            _UIStroke.Thickness = 2.25
                            _UIStroke2.Color = Color3.fromRGB(255, 255, 255)
                            _UIStroke2.LineJoinMode = Enum.LineJoinMode.Miter
                        end
                    else
                        _Frame2.Visible = v97
                        _Frame2.Position = UDim2.new(0, v90.X - v94 / 2, 0, v90.Y - v95 / 2.5)
                        _Frame2.Size = UDim2.new(0, v94 / 5, 0, 1)
                        _Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame3.Visible = v97
                        _Frame3.Position = UDim2.new(0, v90.X - v94 / 2, 0, v90.Y - v95 / 2.5)
                        _Frame3.Size = UDim2.new(0, 1, 0, v95 / 5)
                        _Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame6.Visible = v97
                        _Frame6.Position = UDim2.new(0, v90.X - v94 / 2, 0, v90.Y + v95 / 1.6)
                        _Frame6.Size = UDim2.new(0, 1, 0, v95 / 5)
                        _Frame6.AnchorPoint = Vector2.new(0, 5)
                        _Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame7.Visible = v97
                        _Frame7.Position = UDim2.new(0, v90.X - v94 / 2, 0, v90.Y + v95 / 1.6)
                        _Frame7.Size = UDim2.new(0, v94 / 5, 0, 1)
                        _Frame7.AnchorPoint = Vector2.new(0, 1)
                        _Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame4.Visible = v97
                        _Frame4.Position = UDim2.new(0, v90.X + v94 / 2, 0, v90.Y - v95 / 2.5)
                        _Frame4.Size = UDim2.new(0, v94 / 5, 0, 1)
                        _Frame4.AnchorPoint = Vector2.new(1, 0)
                        _Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame5.Visible = v97
                        _Frame5.Position = UDim2.new(0, v90.X + v94 / 2 - 1, 0, v90.Y - v95 / 2.5)
                        _Frame5.Size = UDim2.new(0, 1, 0, v95 / 5)
                        _Frame5.AnchorPoint = Vector2.new(0, 0)
                        _Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame8.Visible = v97
                        _Frame8.Position = UDim2.new(0, v90.X + v94 / 2, 0, v90.Y + v95 / 1.6)
                        _Frame8.Size = UDim2.new(0, 1, 0, v95 / 5)
                        _Frame8.AnchorPoint = Vector2.new(1, 1)
                        _Frame8.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame9.Visible = v97
                        _Frame9.Position = UDim2.new(0, v90.X + v94 / 2, 0, v90.Y + v95 / 1.6)
                        _Frame9.Size = UDim2.new(0, v94 / 5, 0, 1)
                        _Frame9.AnchorPoint = Vector2.new(1, 1)
                        _Frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    end
                else
                    _Frame.Visible = false
                    _Frame2.Visible = false
                    _Frame3.Visible = false
                    _Frame4.Visible = false
                    _Frame5.Visible = false
                    _Frame6.Visible = false
                    _Frame7.Visible = false
                    _Frame8.Visible = false
                    _Frame9.Visible = false
                end
                if u1.esp.healthbar then
                    local v98 = math.clamp(1, 0, 100)

                    _Frame10.Visible = true
                    _Frame10.Position = UDim2.new(0, _Frame2.Position.X.Offset - 8, 0, v90.Y - v95 / 2.5 + v95 * (1 - v98))
                    _Frame10.Size = UDim2.new(0, 4, 0, v96 * v98)
                    _Frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame11.Visible = true
                    _Frame11.Position = UDim2.new(0, _Frame2.Position.X.Offset - 8, 0, v90.Y - v95 / 2.5)
                    _Frame11.Size = UDim2.new(0, 4, 0, v96)
                    _Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
                else
                    _Frame10.Visible = false
                    _Frame11.Visible = false
                end
                if u1.esp.name then
                    if p70.Head.Nametag.tag.Text == '' or p70.Head.Nametag.tag.Text == nil then
                        _TextLabel.Text = 'Player [' .. math.floor(v93) .. ']'
                    elseif p70.Head.CollisionGroup == 'NPC' or p70.Head.CollisionGroup == 'GroundItems' then
                        _TextLabel.Text = 'AI [' .. math.floor(v93) .. ']'
                    elseif p70.Head.Nametag.tag.Text ~= 'Shylou2644' then
                        _TextLabel.Text = p70.Head.Nametag.tag.Text .. ' [' .. math.floor(v93) .. ']'
                    end

                    _TextLabel.Visible = true
                    _TextLabel.Position = UDim2.new(0, v90.X, 0, v90.Y - 3 * v92 / 2 - 7)
                else
                    _TextLabel.Visible = false
                end
                if u1.esp.weapon then
                    if p70:FindFirstChild('HandModel') and u88(p70:FindFirstChild('HandModel')) ~= nil then
                        local v99 = p70

                        _TextLabel2.Text = tostring(u88(v99:FindFirstChild('HandModel')))
                    else
                        _TextLabel2.Text = 'None'
                    end

                    _TextLabel2.Position = UDim2.new(0, v90.X, 0, v90.Y + v95 / 1.62 + 7)
                    _TextLabel2.Visible = true
                else
                    _TextLabel2.Visible = false
                end
            else
                u86()
            end
        else
            u86()
        end
        if not (p70 and p70.Parent) then
            _Frame:Destroy()
            _TextLabel:Destroy()
            _TextLabel2:Destroy()
            _Frame10:Destroy()
            _Frame11:Destroy()
            _Frame2:Destroy()
            _Frame3:Destroy()
            _Frame4:Destroy()
            _Frame5:Destroy()
            _Frame6:Destroy()
            _Frame7:Destroy()
            _Frame8:Destroy()
            _Frame9:Destroy()
            u89:Disconnect()
        end
    end)
end

local v101, v102, v103 = pairs(game:GetService('Workspace'):GetChildren())

while true do
    local v104

    v103, v104 = v101(v102, v103)

    if v103 == nil then
        break
    end
    if v104:FindFirstChild('HumanoidRootPart') then
        coroutine.wrap(u100)(v104)
    end
end

game:GetService('Workspace').ChildAdded:Connect(function(p105)
    task.delay(1.5, function()
        if p105:FindFirstChild('HumanoidRootPart') then
            coroutine.wrap(u100)(p105)
        end
    end)
end)

function u1.UpdateHitbox(_)
    local v106, v107, v108 = pairs(workspace:GetChildren())

    while true do
        local v109

        v108, v109 = v106(v107, v108)

        if v108 == nil then
            break
        end
        if u1.hitbox.enabled and (v109:FindFirstChild('Head') and v109:FindFirstChild('Torso')) and not (u1:sleepcheck(v109) or (u1:AICheck(v109, 'hitbox') or u1:TeamCheck(v109, 'hitbox'))) then
            if u1.hitbox.tpe ~= 'Head' then
                if u1.hitbox.tpe == 'Torso' then
                    v109.Head.Size = Vector3.new(1.672248125076294, 0.835624098777771, 0.835624098777771)
                    v109.Head.Transparency = 0
                    v109.Head.CanCollide = true
                    v109.Torso.Size = Vector3.new(u1.hitbox.width, u1.hitbox.height, u1.hitbox.width)

                    local _Torso = v109.Torso

                    v109.Torso.CanCollide = false
                    _Torso.Transparency = 0.3
                end
            else
                v109.Torso.Size = Vector3.new(0.6530659198760986, 2.220424175262451, 1.4367451667785645)
                v109.Torso.Transparency = 0
                v109.Torso.CanCollide = true
                v109.Head.Size = Vector3.new(u1.hitbox.width, u1.hitbox.height, u1.hitbox.width)

                local _Head = v109.Head

                v109.Head.CanCollide = false
                _Head.Transparency = 0.3
            end
        elseif v109:FindFirstChild('Head') and v109:FindFirstChild('Torso') then
            local _Head2 = v109.Head
            local _Torso2 = v109.Torso
            local v114 = Vector3.new(1.672248125076294, 0.835624098777771, 0.835624098777771)

            _Torso2.Size = Vector3.new(0.6530659198760986, 2.220424175262451, 1.4367451667785645)
            _Head2.Size = v114

            local _Head3 = v109.Head

            v109.Torso.Transparency = 0
            _Head3.Transparency = 0

            local _Head4 = v109.Head

            v109.Torso.CanCollide = true
            _Head4.CanCollide = true
        end
    end
end

workspace.ChildAdded:Connect(function(p117)
    if p117:FindFirstChild('Head') then
        u1:UpdateHitbox()
    end
end)

function u1.xray(_, p118)
    local v119, v120, v121 = pairs(game:GetService('Workspace'):GetChildren())
    local v122 = {
        'Hitbox',
        'Prim',
        'Meshes/triangle',
        'Enclosure',
    }
    local v123 = {
        'RightWall',
        'LeftWall',
        'Frame',
        'Union',
        'Door',
        'Hinge',
        'Wall',
        'RightHinge',
        'LeftHinge',
        'RightHandle',
        'LeftHandle',
        'Handle',
    }

    while true do
        local v124

        v121, v124 = v119(v120, v121)

        if v121 == nil then
            break
        end

        local v125, v126, v127 = ipairs(v122)

        while true do
            local v128

            v127, v128 = v125(v126, v127)

            if v127 == nil then
                break
            end

            local v129 = v124:FindFirstChild(v128)

            if v129 then
                v129.Transparency = p118 or 0
            end
        end

        local v130, v131, v132 = ipairs(v123)

        while true do
            local v133

            v132, v133 = v130(v131, v132)

            if v132 == nil then
                break
            end

            local v134 = v124:FindFirstChild(v133)

            if v134 then
                v134.Transparency = p118 or 0
            end
        end
    end
end

local u135 = false
local u136 = loadstring(game:HttpGet('https://wow-bams.vercel.app/UIRewrite.lua', true))()
local v137 = u136
local v138 = u136.Create(v137, {
    title = 'frag<font color="rgb(177, 255, 218)">.pub</font>',
})
local v139 = {
    Combat = v138:Tab('combat'),
    Visuals = v138:Tab('visuals'),
    Settings = v138:Tab('settings'),
}
local _aimbot = v139.Combat:Section('aimbot', 'left')

_aimbot:Toggle({
    title = 'enabled',
    default = false,
    callback = function(p141)
        u1.aim.enabled = p141
    end,
}):Keybind({
    title = 'aimbot',
    keybindlist = true,
    mode = 'Hold',
    keybindname = 'aimbot',
    key = 'MB2',
    callback = function(p142)
        u1.holding = p142
    end,
})
_aimbot:Toggle({
    title = 'visualize fov',
    default = false,
    callback = function(p143)
        _Circle.Visible = p143
    end,
})
_aimbot:Toggle({
    title = 'auto calculate smooth',
    default = false,
    callback = function(p144)
        u1.aim.autocalc = p144
    end,
})
_aimbot:Toggle({
    title = 'dynamic fov',
    default = false,
    callback = function(p145)
        u1.aim.dynamic = p145
    end,
})
_aimbot:Slider({
    title = 'fov radius',
    suffix = '',
    min = 1,
    max = 500,
    default = 50,
    float = 0.1,
    callback = function(p146)
        u1.aim.realfov = p146
    end,
})
_aimbot:Slider({
    title = 'smoothness',
    suffix = '',
    min = 1,
    max = 100,
    default = 50,
    float = 0.1,
    callback = function(p147)
        u1.aim.smooth = 1 / (p147 / 1)
    end,
})
_aimbot:Toggle({
    title = 'ai check',
    default = false,
    callback = function(p148)
        u1.aim.aicheck = p148
    end,
})
_aimbot:Toggle({
    title = 'team check',
    default = false,
    callback = function(p149)
        u1.aim.teamcheck = p149
    end,
})

local _exploits = v139.Combat:Section('exploits', 'left')

_exploits:Toggle({
    title = 'enabled',
    default = false,
    callback = function(p151)
        u1.exploits.enabled = p151
    end,
})
_exploits:Toggle({
    title = 'jump-shoot',
    default = false,
    callback = function(p152)
        u1.exploits.jumpshoot = p152
    end,
})
_exploits:Toggle({
    title = 'omni-sprint',
    default = false,
    callback = function(p153)
        u1.exploits.omnisprint = p153
    end,
})
_exploits:Toggle({
    title = 'long-neck',
    default = false,
    callback = function(p154)
        u1.exploits.longneck = p154
    end,
}):Keybind({
    title = 'long neck',
    keybindlist = true,
    mode = 'Toggle',
    keybindname = 'long neck',
    callback = function(p155)
        if u1.exploits.longneck and p155 then
            u1.varis.localchar.Bottom.PrismaticConstraint.UpperLimit = 6
            u1.varis.localchar.Bottom.PrismaticConstraint.LowerLimit = 6
        else
            u1.varis.localchar.Bottom.PrismaticConstraint.UpperLimit = 3
            u1.varis.localchar.Bottom.PrismaticConstraint.LowerLimit = 1.65
        end
    end,
})

local _hitbox = v139.Combat:Section('hitbox', 'right')

_hitbox:Toggle({
    title = 'enabled',
    default = false,
    callback = function(p157)
        u1.hitbox.enabled = p157

        u1:UpdateHitbox()
    end,
})
_hitbox:Slider({
    title = 'width',
    suffix = '',
    min = 1,
    max = 11,
    default = 6,
    float = 0.1,
    callback = function(p158)
        u1.hitbox.width = p158

        u1:UpdateHitbox()
    end,
})
_hitbox:Slider({
    title = 'height',
    suffix = '',
    min = 1,
    max = 11,
    default = 6,
    float = 0.1,
    callback = function(p159)
        u1.hitbox.height = p159

        u1:UpdateHitbox()
    end,
})
_hitbox:Dropdown({
    title = 'type',
    values = {
        'Head',
        'Torso',
    },
    default = 'Head',
    multi = false,
    callback = function(p160)
        u1.hitbox.tpe = p160

        u1:UpdateHitbox()
    end,
})
_hitbox:Toggle({
    title = 'ai check',
    default = false,
    callback = function(p161)
        u1.hitbox.aicheck = p161

        u1:UpdateHitbox()
    end,
})
_hitbox:Toggle({
    title = 'team check',
    default = false,
    callback = function(p162)
        u1.hitbox.teamcheck = p162

        u1:UpdateHitbox()
    end,
})

local _xray = v139.Combat:Section('xray', 'right')
local u164 = false
local u165 = 0

_xray:Toggle({
    title = 'xray',
    default = false,
    callback = function(p166)
        u164 = p166
    end,
}):Keybind({
    title = 'xray',
    keybindlist = true,
    mode = 'Toggle',
    keybindname = 'xray',
    callback = function(p167)
        u1:xray(u164 and (p167 and u165) or 0)
    end,
})
_xray:Slider({
    title = 'transparency',
    suffix = '',
    min = 0,
    max = 1,
    default = 0.5,
    float = 0.1,
    callback = function(p168)
        u165 = p168
    end,
})

local _player = v139.Visuals:Section('player', 'left')

_player:Toggle({
    title = 'enabled',
    default = false,
    callback = function(p170)
        u1.esp.enabled = p170
    end,
})
_player:Toggle({
    title = 'boxes',
    default = false,
    callback = function(p171)
        u1.esp.box = p171
    end,
})
_player:Toggle({
    title = 'name',
    default = false,
    callback = function(p172)
        u1.esp.name = p172
    end,
})
_player:Toggle({
    title = 'weapon',
    default = false,
    callback = function(p173)
        u1.esp.weapon = p173
    end,
})
_player:Toggle({
    title = 'healthbar',
    default = false,
    callback = function(p174)
        u1.esp.healthbar = p174
    end,
})
_player:Toggle({
    title = 'sleep check',
    default = false,
    callback = function(p175)
        u1.esp.sleep = p175
    end,
})
_player:Toggle({
    title = 'ai check',
    default = false,
    callback = function(p176)
        u1.esp.aicheck = p176
    end,
})
v139.Visuals:Section('world', 'right'):Toggle({
    title = 'fake gamma',
    default = false,
    risky = true,
    callback = function(p177)
        u135 = p177
    end,
})

local v178 = u136

u136.KeybindsList(v178)

local u185 = {
    path = 'frag/configs/trident/',
    file = '',
    config_name = '',
    get_list = function(_)
        local v179 = {}

        if #listfiles('frag/configs/trident') <= 0 then
            v179 = {}
        else
            local v180 = next
            local _fragconfigstrident, v182 = listfiles('frag/configs/trident')

            while true do
                local v183

                v182, v183 = v180(_fragconfigstrident, v182)

                if v182 == nil then
                    break
                end

                local v184 = '.' .. v183:split('.')[#v183:split('.')]

                if v184 == '.txt' then
                    table.insert(v179, v183:split('\\')[#v183:split('\\')]:sub(1, -#v184 - 1))
                end
            end
        end

        return v179
    end,
}
local _configuration = v139.Settings:Section('configuration', 'left')

_configuration:TextBox({
    title = 'NO TITLE',
    default = '',
    placeholder = 'config name',
    ClearTextOnFocus = true,
    callback = function(p187)
        u185.config_name = p187
    end,
})

local _Dropdown = _configuration.Dropdown
local v189 = {
    title = 'configs',
}
local v190 = u185

v189.values = u185.get_list(v190)
v189.default = '--'
v189.multi = false

function v189.callback(p191)
    u185.file = p191
end

local _, u192 = _Dropdown(_configuration, v189)

_configuration:Button({
    title = 'load config',
    callback = function()
        if u185.file ~= nil then
            local v193 = u185.path .. u185.file

            if v193 then
                print('Tried to load', v193)
                print(readfile(v193 .. '.txt'))
                u136:LoadConfig(readfile(v193 .. '.txt'))
            end

            u192:Refresh(u185:get_list())
        else
            print('Config file nil')
        end
    end,
})
_configuration:Button({
    title = 'save config',
    callback = function()
        if u185.config_name ~= '' then
            local v194 = u136

            writefile(u185.path .. u185.config_name .. '.txt', v194:GetConfig())
            u192:Refresh(u185:get_list())
        end
    end,
})
_configuration:Button({
    title = 'delete config',
    callback = function()
        local _file = u185.file

        if _file then
            delfile(u185.path .. _file .. '.txt')
        end

        u192:Refresh(u185:get_list())
    end,
})
_configuration:Button({
    title = 'refresh list',
    callback = function()
        u192:Refresh(u185:get_list())
    end,
})
_configuration:Toggle({
    title = 'keybinds',
    default = true,
    callback = function(p196)
        if game:GetService('CoreGui'):FindFirstChild('intellectmen') and game:GetService('CoreGui').intellectmen:FindFirstChild('KeybindsList') then
            game:GetService('CoreGui').intellectmen:FindFirstChild('KeybindsList').Visible = p196
        end
    end,
})

local _Part = Instance.new('Part', workspace)

_Part.Name = 'JumpShoot'
_Part.Size = Vector3.new(0.1, 0.2, 0.1)
_Part.Anchored = true
_Part.Transparency = 1
_Part.Color = Color3.fromRGB(255, 255, 255)

game:GetService('RunService').Heartbeat:Connect(function(p198)
    if u1.aim.enabled and u1.target ~= nil and u1.target:FindFirstChild('Head') then
        local v199, v200 = u1:CalculateVelocity(u1.target.Head, u41, u42, p198)

        u41 = v200
        u42 = v199

        local v201, v202 = u1.varis.camera:WorldToViewportPoint(u1:GetPrediction(u42))

        if v202 then
            local v203 = u1.varis.userinput:GetMouseLocation()
            local _smooth = u1.aim.smooth
            local _smooth2 = u1.aim.smooth
            local v206 = 1.5 / UserSettings().GameSettings.MouseSensitivity

            if u1.aim.autocalc then
                _smooth = 0.1 * v206
                _smooth2 = 0.1 * v206
            end

            mousemoverel((v201.X - v203.X) * _smooth, (v201.Y - v203.Y) * _smooth2)
        end
    else
        u42 = Vector3.new(0, 0, 0)
    end

    local v207 = u1.aim.realfov / math.tan(math.rad(u1.varis.camera.FieldOfView / 2))

    u1.aim.fov = v207
    _Circle.Radius = u1.aim.dynamic and u1.aim.fov or u1.aim.realfov
    _Part.Position = u1.exploits.enabled and (u1.exploits.jumpshoot and u1.varis.localchar.Middle.Position - Vector3.new(0, 3.7, 0)) or Vector3.new(0, 0, 0)

    if u1.exploits.omnisprint then
        local _LookVector = u1.varis.camera.CFrame.LookVector
        local _Unit = u1.varis.camera.CFrame.LookVector:Cross(Vector3.new(0, 1, 0)).Unit
        local _zero = Vector3.zero
        local v211, v212, v213 = pairs({
            [Enum.KeyCode.W] = _LookVector,
            [Enum.KeyCode.S] = -_LookVector,
            [Enum.KeyCode.A] = -_Unit,
            [Enum.KeyCode.D] = _Unit,
        })

        while true do
            local v214

            v213, v214 = v211(v212, v213)

            if v213 == nil then
                break
            end
            if u1.varis.userinput:IsKeyDown(v213) then
                _zero = _zero + v214
            end
        end

        if _zero.Magnitude > 0 then
            u1.varis.localchar.Middle.AssemblyLinearVelocity = Vector3.new(_zero.Unit.X * 19, u1.varis.localchar.Middle.AssemblyLinearVelocity.Y, _zero.Unit.Z * 19)
        end
    end
    if u135 then
        if u1.varis.lighting:FindFirstChild('StimEffect') then
            sethiddenproperty(u1.varis.lighting.StimEffect, 'Brightness', 0.1)
            sethiddenproperty(u1.varis.lighting.StimEffect, 'Contrast', 0)
            sethiddenproperty(u1.varis.lighting.StimEffect, 'Enabled', true)
            sethiddenproperty(u1.varis.lighting.StimEffect, 'Saturation', 2)
        end
    else
        sethiddenproperty(u1.varis.lighting.StimEffect, 'Brightness', 0.2)
        sethiddenproperty(u1.varis.lighting.StimEffect, 'Contrast', 0.8)
        sethiddenproperty(u1.varis.lighting.StimEffect, 'Enabled', false)
        sethiddenproperty(u1.varis.lighting.StimEffect, 'Saturation', 1)
    end
end)

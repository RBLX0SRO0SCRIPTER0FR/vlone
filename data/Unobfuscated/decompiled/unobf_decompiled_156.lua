
getgenv().silentaim_settings = {
    fov = 180,
    hitbox = 'Head',
    fovcircle = true,
}

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players.LocalPlayer
local v4 = _LocalPlayer
local u5 = _LocalPlayer.GetMouse(v4)
local _CurrentCamera = workspace.CurrentCamera

local function u18(p7)
    local v8 = p7 or math.huge
    local v9 = _Players
    local v10, v11, v12 = pairs(v9:GetPlayers())
    local v13 = nil

    while true do
        local v14

        v12, v14 = v10(v11, v12)

        if v12 == nil then
            break
        end
        if v14.Character and v14 ~= _LocalPlayer and v14.Character:FindFirstChild(getgenv().silentaim_settings.hitbox) then
            local v15, v16 = _CurrentCamera:WorldToScreenPoint(v14.Character[getgenv().silentaim_settings.hitbox].Position)
            local _Magnitude = (Vector2.new(v15.X, v15.Y) - Vector2.new(u5.X, u5.Y)).Magnitude

            if _Magnitude < v8 then
                if v16 then
                    v13 = v14
                    v8 = _Magnitude
                end
            end
        end
    end

    return v13
end

local u19 = nil
local _Circle = Drawing.new('Circle')
local _Circle2 = Drawing.new('Circle')

_RunService.Stepped:Connect(function()
    _Circle.Radius = getgenv().silentaim_settings.fov
    _Circle.Thickness = 2
    _Circle.Position = Vector2.new(u5.X, u5.Y + 36)
    _Circle.Transparency = 1
    _Circle.Color = Color3.fromRGB(255, 255, 255)
    _Circle.Visible = getgenv().silentaim_settings.fovcircle
    _Circle.ZIndex = 2
    _Circle2.Radius = getgenv().silentaim_settings.fov
    _Circle2.Thickness = 4
    _Circle2.Position = Vector2.new(u5.X, u5.Y + 36)
    _Circle2.Transparency = 1
    _Circle2.Color = Color3.new()
    _Circle2.Visible = getgenv().silentaim_settings.fovcircle
    u19 = u18(getgenv().silentaim_settings.fov)
end)

local u22 = nil

u22 = hookmetamethod(game, '__namecall', function(p23, ...)
    local v24 = {...}

    if not checkcaller() and (getnamecallmethod() == 'FindPartOnRayWithIgnoreList' and (table.find(v24[2], workspace.WorldIgnore.Ignore) and (u19 and u19.Character))) then
        local _Origin = v24[1].Origin

        v24[1] = Ray.new(_Origin, u19.Character[getgenv().silentaim_settings.hitbox].Position - _Origin)
    end

    return u22(p23, unpack(v24))
end)

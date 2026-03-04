
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Edaruph/My-Scripts/main/RF24/wl'))()
local v2 = game:GetService('RbxAnalyticsService'):GetClientId()
local v3, v4, v5 = pairs(v1)

while true do
    local v6

    v5, v6 = v3(v4, v5)

    if v5 == nil then
        break
    end
    if v6 == v2 then
        if Santo.Key ~= game:HttpGet('https://raw.githubusercontent.com/Edaruph/My-Scripts/main/RF24/key'):match('^%s*(.-)%s*$') then
            game.Players.LocalPlayer:Kick('Key changed discord.gg/UKeKwX46AR')
        else
            local u7 = nil

            u7 = hookfunction(Instance.new('RemoteEvent').FireServer, newcclosure(function(...)
                if ({
                    select(2, ...),
                })[2] ~= 'kick' then
                    return u7(...)
                else
                    return coroutine.yield()
                end
            end))

            local _Character = game:GetService('Players').LocalPlayer.Character
            local _RightBoot = _Character.RightBoot
            local _LeftBoot = _Character.LeftBoot
            local _RightHand = _Character.RightHand
            local _LeftHand = _Character.LeftHand
            local _Torso = _Character.Torso
            local _Head = _Character.Head
            local _Enabled = Santo.Player.Enabled
            local _Studs = Santo.Player.Studs
            local _Transparency = Santo.Player.Transparency
            local _Leg = Santo.Player.Leg
            local _Enabled2 = Santo.GK.Enabled
            local _Studs2 = Santo.GK.Studs
            local _Transparency2 = Santo.GK.Transparency
            local _Hand = Santo.GK.Hand
            local _Enabled3 = Santo.Others.Torso.Enabled
            local _Studs3 = Santo.Others.Torso.Studs
            local _Transparency3 = Santo.Others.Torso.Transparency
            local _Enabled4 = Santo.Others.Head.Enabled
            local _Studs4 = Santo.Others.Head.Studs
            local _Transparency4 = Santo.Others.Head.Transparency

            if _Enabled then
                if _Leg == 'Both' then
                    _RightBoot.Size = Vector3.new(_Studs, 2, _Studs)
                    _LeftBoot.Size = Vector3.new(_Studs, 2, _Studs)
                    _RightBoot.Transparency = _Transparency
                    _LeftBoot.Transparency = _Transparency
                    _RightBoot.Massless = true
                    _LeftBoot.Massless = true
                    _RightBoot.CanCollide = false
                    _LeftBoot.CanCollide = false
                elseif _Leg == 'Right' then
                    _RightBoot.Size = Vector3.new(_Studs, 2, _Studs)
                    _RightBoot.Transparency = _Transparency
                    _RightBoot.Massless = true
                    _RightBoot.CanCollide = false
                elseif _Leg == 'Left' then
                    _LeftBoot.Size = Vector3.new(_Studs, 2, _Studs)
                    _LeftBoot.Transparency = _Transparency
                    _LeftBoot.Massless = true
                    _LeftBoot.CanCollide = false
                end
            end
            if _Enabled2 then
                if _Hand == 'Both' then
                    _RightHand.Size = Vector3.new(_Studs2, 0.3, _Studs2)
                    _RightHand.Transparency = _Transparency2
                    _RightHand.Massless = true
                    _RightHand.CanCollide = false
                    _LeftHand.Size = Vector3.new(_Studs2, 0.3, _Studs2)
                    _LeftHand.Transparency = _Transparency2
                    _LeftHand.Massless = true
                    _LeftHand.CanCollide = false
                elseif _Hand == 'Right' then
                    _RightHand.Size = Vector3.new(_Studs2, 0.3, _Studs2)
                    _RightHand.Transparency = _Transparency2
                    _RightHand.Massless = true
                    _RightHand.CanCollide = false
                elseif _Hand == 'Left' then
                    _LeftHand.Size = Vector3.new(_Studs2, 0.3, _Studs2)
                    _LeftHand.Transparency = _Transparency2
                    _LeftHand.Massless = true
                    _LeftHand.CanCollide = false
                end
            end
            if _Enabled3 then
                _Torso.Size = Vector3.new(_Studs3, _Studs3, _Studs3)
                _Torso.Transparency = _Transparency3
                _Torso.Massless = true
                _Torso.CanCollide = false
            end
            if _Enabled4 then
                _Head.Size = Vector3.new(_Studs4, _Studs4, _Studs4)
                _Head.Transparency = _Transparency4
                _Head.Massless = true
                _Head.CanCollide = false
            end
            if Santo.Watermark then
                local _Text = Drawing.new('Text')

                _Text.Visible = true
                _Text.Position = Vector2.new(camx / 2, 30)
                _Text.Center = true
                _Text.Size = 24
                _Text.Text = 'Santo(discord.gg/UKeKwX46AR)'
                _Text.ZIndex = 99999999
                _Text.Outline = true
                _Text.Color = Color3.new(255, 255, 255)
            end
        end
    end
end

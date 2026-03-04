
script_key = script_key or ''

if (function(p1, p2)
    local v3 = game:GetService('RbxAnalyticsService'):GetClientId()

    if not (v3 and p1) then
        return false
    end

    local v4 = {
        action = 'checkAndSetHwid',
        productName = p1,
        key = p2,
        hwid = v3,
    }
    local v5 = not (http_request or request) and (not (http and http.request) and syn)

    if v5 then
        v5 = syn.request
    end

    local v6 = v5({
        Url = 'https://servicemain.vercel.app/api/whitelist',
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
        },
        Body = game:GetService('HttpService'):JSONEncode(v4),
    })

    if v6.StatusCode ~= 200 then
        if game:GetService('HttpService'):JSONDecode(v6.Body).Success then
            return true
        end
    elseif game:GetService('HttpService'):JSONDecode(v6.Body).status == 'success' then
        return true
    end

    local v7 = game:GetService('HttpService'):JSONDecode(v6.Body)

    game.Players.LocalPlayer:Kick(v7.message or 'Error: Unknown issue')

    return false
end)('blatant.cc', script_key) or false then
    local _blatantcc = loadstring(game:HttpGet('https://pastebin.com/raw/6HMp1NDn'))():CreateWindow('blatant.cc', Vector2.new(435, 315), Enum.KeyCode.P)
    local _Rage = _blatantcc:CreateTab('Rage')
    local _Camlocks = _Rage:CreateSector('  Camlocks', 'left')

    _Camlocks:AddButton('Blatant.cc cam 1', function(_)
        loadstring(game:HttpGet('https://pastefy.app/G4HT0DNA/raw'))()
    end)
    _Camlocks:AddButton('blatant.cc cam 2', function(_)
        loadstring(game:HttpGet('https://pastefy.app/viTrv4gm/raw'))()
    end)
    _Camlocks:AddButton('Blatant.cc cam 3', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/Twi3zC1p'))()
    end)
    _Camlocks:AddButton('Blatant.cc cam 4', function(_)
        loadstring(game:HttpGet('https://pastefy.app/rDiFyn2c/raw', true))()
    end)
    _Camlocks:AddButton('Blatant.cc cam 5', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/eUXA4zV5', true))()
    end)
    _Camlocks:AddButton('blatant.cc cam 6', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/GyJSSyCC'))()
    end)
    _Camlocks:AddButton('blatant.cc cam 7', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/a0y6Pp26'))()
    end)
    _Camlocks:AddButton('blatant.cc cam 8', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/naCrLdcR'))()
    end)
    _Camlocks:AddButton('blatant.cc cam 9 (q)', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/8JJgRuQ0'))()
    end)
    _Camlocks:AddButton('blatant.cc cam 10', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/22uqDpTh'))()
    end)
    _Camlocks:AddButton('blatant.cc cam 11', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/DwR8nMaz'))()
    end)

    local _Special = _Rage:CreateSector(' Special ', 'right')

    _Special:AddButton('8nzrqs bullet tp', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/ULZrjCTV'))()
    end)
    _Special:AddButton('Bullet tp 2', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/v7VSgzxt'))()
    end)
    _Special:AddButton('Bullet tp with auto shoot', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/QGx57eQ5'))()
    end)
    _Special:AddButton('360 by 8nzrq', function(_)
        loadstring(game:HttpGet('https://pastefy.app/Z5NcOtlb/raw'))()
    end)
    _Special:AddButton(' cam w target', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/6D8zNntA'))()
    end)
    _Special:AddButton('target lock', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/3Tj3Uck6'))()
    end)
    _Special:AddButton('Trigger/auto air/camlock', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/nvBBAmMr'))()
    end)

    local _silentaim = _Rage:CreateSector('  silent aim ', 'right')

    _silentaim:AddButton('8nzrq silent', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/7ds679x5'))()
    end)
    _silentaim:AddButton('silent with cam', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/tNsPDXMW'))()
    end)
    _silentaim:AddButton('silent with circle', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/FBLkZT3X'))()
    end)
    _silentaim:AddButton('silent without circle', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/Wkhfr263'))()
    end)

    local _Legit = _blatantcc:CreateTab('Legit')
    local _silentaim2 = _Legit:CreateSector(' silent aim ', 'left')

    _silentaim2:AddButton('8nzrq silent', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/7ds679x5'))()
    end)
    _silentaim2:AddButton('silent with cam', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/tNsPDXMW'))()
    end)
    _silentaim2:AddButton('silent with circle', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/FBLkZT3X'))()
    end)
    _silentaim2:AddButton('silent without circle', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/Wkhfr263'))()
    end)

    local _camlocks = _Legit:CreateSector(' camlocks ', 'right')

    _camlocks:AddButton('blatant.cc cam 1', function(_)
        loadstring(game:HttpGet('https://pastefy.app/G4HT0DNA/raw'))()
    end)
    _camlocks:AddButton('blatant.cc cam 2', function(_)
        loadstring(game:HttpGet('https://pastefy.app/viTrv4gm/raw'))()
    end)
    _camlocks:AddButton('blatant.cc cam 3', function(_)
        loadstring(game:HttpGet('https://pastefy.app/rDiFyn2c/raw'))()
    end)
    _camlocks:AddButton('blatant.cc cam 4', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/Twi3zC1p', true))()
    end)
    _camlocks:AddButton('blatant.cc cam 5', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/eUXA4zV5', true))()
    end)
    _camlocks:AddButton('blatant.cc cam 6', function(_)
        loadstring(game:HttpGet('https://pastefy.app/jZTwJGcG/raw', true))()
    end)
    _camlocks:AddButton('blatant.cc cam 7', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/a0y6Pp26'))()
    end)
    _camlocks:AddButton('blatant.cc cam 8', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/naCrLdcR'))()
    end)
    _camlocks:AddButton('blatant.cc cam 9 (q)', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/8JJgRuQ0'))()
    end)
    _camlocks:AddButton('blatant.cc cam 10', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/sJxCLAAw'))()
    end)
    _camlocks:AddButton('blatant.cc cam 11', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/DwR8nMaz'))()
    end)

    local _Tools3rdmisc = _blatantcc:CreateTab('Tools/3rd misc')
    local _Tools = _Tools3rdmisc:CreateSector(' Tools', 'right')

    _Tools:AddButton('q tool', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/scripthubekitten/qtoolv3/main/qtoolv3', true))()
    end)
    _Tools:AddButton('c tool', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/feCi3YHa'))()
    end)
    _Tools:AddButton('e tool', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/scripthubekitten/e-tool/main/e-tool', true))()
    end)
    _Tools:AddButton('K tool', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/scripthubekitten/k-tool/main/k-tool', true))()
    end)
    _Tools:AddButton('P tool', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/scripthubekitten/P-TOOL/main/P-tool', true))()
    end)
    _Tools:AddButton('A tool', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/scripthubekitten/a-tool/main/a-tool', true))()
    end)
    _Tools:AddButton('V tool', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/scripthubekitten/vtool/main/vtool', true))()
    end)

    local _BESTMISCS = _Tools3rdmisc:CreateSector(' BEST MISCS ', 'left')

    _BESTMISCS:AddButton('auto reload', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/acsun124/pluh-s-properties/main/Protected_3489994584822399.txt'))()
    end)
    _BESTMISCS:AddButton('anti lock', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/wenny69420/KirbswareScripts/main/MobileV3'))()
    end)
    _BESTMISCS:AddButton('Desync', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/baAQ8PTv', true))()
    end)
    _BESTMISCS:AddButton('Fake Lag', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/shakar60/scripts/refs/heads/main/fake%20lag', true))()
    end)
    _BESTMISCS:AddButton('Auto Shoot', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/shakar60/scripts/refs/heads/main/auto%20shoot', true))()
    end)
    _BESTMISCS:AddButton('Macro shift', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Unknownproootest/Permanent-Shift-Lock-Alt/alt/PermShiftlockAlt'))()
    end)
    _BESTMISCS:AddButton('Resolver', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/FeliciaXxxTop/FuckRoblox/main/ResolverV1.lua'))()
    end)
    _BESTMISCS:AddButton('Anti Vf Mods', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Jeunaisalive/antimodvf/main/beta-v0'))()
    end)
    _BESTMISCS:AddButton("Desync's gui", function(_)
        loadstring(game:HttpGet('https://floopie.uk/projects/scripts/DaHood/DesyncsLITE.lua'))()
    end)
    _BESTMISCS:AddButton('anti strafe', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/hi999999-max/TargetStrafeBreaker/refs/heads/main/OPDesync', true))()
    end)
    _BESTMISCS:AddButton('Auto buy armour da strike', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/y2pyJTs1'))()
    end)
    _BESTMISCS:AddButton('instant buy pizza da strike', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/fRrRnMKw'))()
    end)
    _BESTMISCS:AddButton('Music Player', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/shakar60/songs/refs/heads/main/music%20player', true))()
    end)

    local _misc = _blatantcc:CreateTab('misc')
    local _Usefulstuff2 = _misc:CreateSector(' Useful stuff (2)', 'right')

    _Usefulstuff2:AddButton('Macro shift', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Unknownproootest/Permanent-Shift-Lock-Alt/alt/PermShiftlockAlt'))()
    end)
    _Usefulstuff2:AddButton('Trash talk (q tool)', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/Ux74dpcY', true))()
    end)
    _Usefulstuff2:AddButton('Trash talk (button)', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/P6QpvB5F', true))()
    end)
    _Usefulstuff2:AddButton('Anti AimViewer', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/cU7BkKFu', true))()
    end)
    _Usefulstuff2:AddButton('Network desync (q tool)', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/dpNe2w1g', true))()
    end)
    _Usefulstuff2:AddButton(' headless and korblox ', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/ue2VfT6Z'))()
    end)
    _Usefulstuff2:AddButton('Motion Blur', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/brJYAqCS', true))()
    end)
    _Usefulstuff2:AddButton('Resolver', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/FeliciaXxxTop/FuckRoblox/main/ResolverV1.lua'))()
    end)
    _Usefulstuff2:AddButton('Anti Vf Mods', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Jeunaisalive/antimodvf/main/beta-v0'))()
    end)
    _Usefulstuff2:AddButton("Desync's gui", function(_)
        loadstring(game:HttpGet('https://floopie.uk/projects/scripts/DaHood/DesyncsLITE.lua'))()
    end)
    _Usefulstuff2:AddButton('infinite jumps', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/9w4qUCYe', true))()
    end)
    _Usefulstuff2:AddButton('farm stomps (vf only)', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/plah911/whitelister/main/farmstompslikeamonkey'))()
    end)
    _Usefulstuff2:AddButton('Fe Emotes', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/eCpipCTH'))()
    end)
    _Usefulstuff2:AddButton('auto reload', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/acsun124/pluh-s-properties/main/Protected_3489994584822399.txt'))()
    end)

    local _Usefulstuff = _misc:CreateSector('  Useful stuff ', 'Left')

    _Usefulstuff:AddButton('rightclick', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/DHBCommunity/DHBOfficialScript/main/RightClick'))()
    end)
    _Usefulstuff:AddButton('Keyboard', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt', true))()
    end)
    _Usefulstuff:AddButton('fly', function(_)
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-fly-gui-v3-22133'))()
    end)
    _Usefulstuff:AddButton('Auto buy armour da strike', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/y2pyJTs1'))()
    end)
    _Usefulstuff:AddButton('instant buy pizza da strike', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/y2pyJTs1'))()
    end)
    _Usefulstuff:AddButton('aimviewer (vfs games)', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/plah911/phyx/refs/heads/main/VFS-AIMVIEW'))()
    end)
    _Usefulstuff:AddButton('adonis anti', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua', true))()
    end)
    _Usefulstuff:AddButton('macro', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/DHBCommunity/DHBOfficialScript/main/macromobbyballigusapo'))()
    end)
    _Usefulstuff:AddButton('zombie animation', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/brosula123/Zombie-scary/main/Bl%C3%B8xzScripts'))()
    end)
    _Usefulstuff:AddButton('tpwalk', function(_)
        loadstring(Game:HttpGet('https://raw.githubusercontent.com/TheRealXORA/Roblox/Scripts/Tpwalk%20V4%20%5B%20REVAMP%20%5D.lua', true))()
    end)
    _Usefulstuff:AddButton('anti strafe', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/hi999999-max/TargetStrafeBreaker/refs/heads/main/OPDesync', true))()
    end)
    _Usefulstuff:AddButton('stretch res', function(_)
        loadstring(game:HttpGet('https://pastefy.app/wZ2S5oxr/raw'))()
    end)
    _Usefulstuff:AddButton('anti lock', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/wenny69420/KirbswareScripts/main/MobileV3'))()
    end)
    _Usefulstuff:AddButton('anti lock u need z tool', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AvianProjects/Dahood/main/AntilockerV2', true))()
    end)
    _Usefulstuff:AddButton('fps boost', function(_)
        local v22 = tick()

        if not game:IsLoaded() then
            game.Loaded:Wait()
        end

        wait(0.1)
        sethiddenproperty(game.Lighting, 'Technology', 2)
        sethiddenproperty(workspace:FindFirstChildOfClass('Terrain'), 'Decoration', false)

        settings().Rendering.QualityLevel = 1

        setsimulationradius(0, 0)

        game.Lighting.GlobalShadows = false
        game.Lighting.FogEnd = 9000000000
        workspace:FindFirstChildOfClass('Terrain').Elasticity = 0

        local v23, v24, v25 = pairs(game:GetDescendants())

        while true do
            local u26

            v25, u26 = v23(v24, v25)

            if v25 == nil then
                break
            end

            task.spawn(function()
                wait()

                if u26:IsA('DataModelMesh') then
                    sethiddenproperty(u26, 'LODX', Enum.LevelOfDetailSetting.Low)
                    sethiddenproperty(u26, 'LODY', Enum.LevelOfDetailSetting.Low)

                    u26.CollisionFidelity = 'Hull'
                elseif u26:IsA('UnionOperation') then
                    u26.CollisionFidelity = 'Hull'
                elseif u26:IsA('Model') then
                    sethiddenproperty(u26, 'LevelOfDetail', 1)
                elseif u26:IsA('BasePart') then
                    u26.Reflectance = 0
                    u26.CastShadow = false
                end
            end)
        end

        local v27, v28, v29 = pairs(game.Lighting:GetChildren())

        while true do
            local v30

            v29, v30 = v27(v28, v29)

            if v29 == nil then
                break
            end
            if v30:IsA('PostEffect') then
                v30.Enabled = false
            end
        end

        warn('Low graphics loaded! (' .. math.floor(tick() - v22) .. 's)')
    end)

    local _Visuals = _blatantcc:CreateTab('Visuals')
    local _esphighlights = _Visuals:CreateSector(' esp (highlights)  ', 'right')

    _esphighlights:AddButton('blue', function(_)
        loadstring(game:HttpGet('https://pastefy.app/zR4mstRg/raw'))()
    end)
    _esphighlights:AddButton('red', function(_)
        loadstring(game:HttpGet('https://pastefy.app/7ThBsq0u/raw'))()
    end)
    _esphighlights:AddButton('purple', function(_)
        loadstring(game:HttpGet('https://pastefy.app/JvYOfK0E/raw'))()
    end)
    _esphighlights:AddButton('green', function(_)
        loadstring(game:HttpGet('https://pastefy.app/tCUXKTRS/raw'))()
    end)
    _esphighlights:AddButton('orange', function(_)
        loadstring(game:HttpGet('https://pastefy.app/yR2uccqR/raw'))()
    end)
    _esphighlights:AddButton('pink', function(_)
        loadstring(game:HttpGet('https://pastefy.app/5nBQdsr5/raw'))()
    end)
    _esphighlights:AddButton('dark blue (has box)', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/8zJmRtsM'))()
    end)
    _esphighlights:AddButton('rainbow', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/gr3jqUsj'))()
    end)

    local _espboxes = _Visuals:CreateSector(' esp (boxes)  ', 'left')

    _espboxes:AddButton('black', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/g216nQ7d'))()
    end)
    _espboxes:AddButton('blue', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/X84Vv4sW'))()
    end)
    _espboxes:AddButton('white', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/8zJmRtsM'))()
    end)
    _espboxes:AddButton('Special', function(_)
        loadstring(game:HttpGet('https://pastebin.com/raw/vY7HRrKM'))()
    end)

    local _Credits = _blatantcc:CreateTab('Credits')

    _Credits:CreateSector('8nzrq (Main Developer)', 'left')
    _Credits:CreateSector('ZenBladi (Co Developer)', 'right')

    local u35 = loadstring(game:HttpGet('https://raw.githubusercontent.com/xHeptc/NotificationGUI/main/source.lua'))()

    u35.Show({
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Text = 'BLATANT.CC',
        Description = 'DO YOU LIKE THIS SCRIPT?',
        MessageBoxIcon = 'Question',
        MessageBoxButtons = 'YesNo',
        Result = function(p36)
            if p36 == 'Yes' then
                u35.Show({
                    MessageBoxButtons = 'OK',
                    Description = 'V2 Is on its way!',
                    Text = ': )',
                })
            elseif p36 == 'No' then
                u35.Show({
                    MessageBoxButtons = 'OK',
                    Description = 'you a bitch kys',
                    Text = 'pussy ass bitch',
                })
            end
        end,
    })

    getgenv().d = 'Made by Scar'

    local _d = getgenv().d

    if _d:lower():find(('racs'):reverse()) then
        local _ = setmetatable({}, {
            __index = function(_, p38)
                return _d:lower():find(('racs'):reverse()) and game:GetService(p38) or (function()
                    while true do end
                end)()
            end,
        }).Workspace
        local _CurrentCamera = Workspace.CurrentCamera

        function CrearDanone(p40)
            task.spawn(function()
                p40 = p40 or {}

                if _d:lower() ~= 'made by scar' then
                    return 'you made me mad so code wont load ^u^'
                end

                local v41 = {
                    Text = p40.Text or 'Danones patrocina este espacio',
                    Color = p40.Color or Color3.fromRGB(255, 0, 0),
                    Duration = p40.Duration or 3,
                    Center = p40.Center or true,
                    Outline = p40.Outline or true,
                    Speed = p40.Speed or 0.5,
                }
                local _Text = Drawing.new('Text')

                _Text.Visible = true
                _Text.Font = 2
                _Text.Center = v41.Center
                _Text.Size = 20
                _Text.Outline = v41.Outline
                _Text.Transparency = 1
                _Text.Color = v41.Color
                _Text.Text = v41.Text
                _Text.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y)

                for v43 = 0, 10, v41.Speed do
                    task.wait()

                    _Text.Position = Vector2.new(_Text.Position.X, math.clamp(_Text.Position.Y - v41.Speed * 10 * v43, _CurrentCamera.ViewportSize.Y / 2, math.huge))
                    _Text.Transparency = (v43 - v41.Speed) / 10

                    if _Text.Position.Y == _CurrentCamera.ViewportSize.Y / 2 then
                        _Text.Transparency = 1

                        break
                    end
                end

                task.wait(v41.Duration)

                for _ = 1, 100 do
                    task.wait()

                    _Text.Transparency = _Text.Transparency - 0.01
                end

                _Text:Remove()

                return _d:find(('ac'):reverse()) and (_d:sub(9, 10) == 'Sc' and (_d == 'Made by Scar' and 'Er Danone fue vendido')) or (function()
                    while true do end
                end)()
            end)
        end

        (function()
            return 'N...?'
        end)()
        CrearDanone({
            Speed = 0.1,
            Text = '8nzrq is the best coder',
            Duration = 7,
            Center = true,
            Outline = true,
        })
    end
else
    return
end

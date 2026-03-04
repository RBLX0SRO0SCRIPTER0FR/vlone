
local u1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()
local u2 = false

u1:Popup({
    Title = 'Welcome to Aether Hub !',
    Icon = 'info',
    Content = 'Join our ' .. (function(p3, p4, p5)
        local v6 = #p3
        local v7 = ''

        for v8 = 1, v6 do
            local v9 = (v8 - 1) / math.max(v6 - 1, 1)
            local v10 = math.floor((p4.R + (p5.R - p4.R) * v9) * 255)
            local v11 = math.floor((p4.G + (p5.G - p4.G) * v9) * 255)
            local v12 = math.floor((p4.B + (p5.B - p4.B) * v9) * 255)
            local v13 = p3:sub(v8, v8)

            v7 = v7 .. string.format('<font color="rgb(%d, %d, %d)">%s</font>', v10, v11, v12, v13)
        end

        return v7
    end)('Discord', Color3.fromHex('#a259ff'), Color3.fromHex('#6a00f4')) .. ' for more scripts and updates!',
    Buttons = {
        {
            Title = 'Cancel',
            Callback = function() end,
            Variant = 'Secondary',
        },
        {
            Title = 'Continue',
            Icon = 'arrow-right',
            Callback = function()
                u2 = true
            end,
            Variant = 'Primary',
        },
    },
})

repeat
    task.wait()
until u2

local v14 = u1:CreateWindow({
    Title = 'Aether Hub | Arsenal',
    Icon = 'github',
    Author = 'discord.gg/uyM5Jd8knb',
    Folder = 'CloudHub',
    Size = UDim2.fromOffset(580, 460),
    Transparent = true,
    Theme = 'Dark',
    User = {
        Enabled = true,
        Callback = function()
            print('clicked')
        end,
        Anonymous = true,
    },
    SideBarWidth = 200,
    HasOutline = true,
})
local v15 = {
    DiscordTab = v14:Tab({
        Title = 'Discord',
        Icon = 'link',
    }),
    PlayerTab = v14:Tab({
        Title = 'Player',
        Icon = 'user',
    }),
    VisualTab = v14:Tab({
        Title = 'Visuals',
        Icon = 'eye',
    }),
    AimbotTab = v14:Tab({
        Title = 'Aimbot',
        Icon = 'crosshair',
    }),
    RageTab = v14:Tab({
        Title = 'RAGE',
        Icon = 'skull',
    }),
    MiscTab = v14:Tab({
        Title = 'Misc',
        Icon = 'settings',
    }),
    divider1 = v14:Divider(),
}

v14:SelectTab(1)
v15.DiscordTab:Paragraph({
    Title = 'Want more Scripts?',
    Desc = 'All our scripts are listed in the Discord Server.',
})
v15.DiscordTab:Button({
    Title = 'Copy Discord Invite',
    Icon = 'copy',
    Callback = function()
        setclipboard('discord.gg/uyM5Jd8knb')
        u1:Notify({
            Title = 'Copied!',
            Content = 'Discord invite link copied to clipboard.',
            Icon = 'check',
        })
    end,
})
v15.DiscordTab:Paragraph({
    Title = 'Credits: ',
    Desc = 'The Development team consists of only two people, so please be patient with us!\r\n\r\nContributers: \r\nZyxer - Developer\r\nKyoka - Developer\r\n\r\nAether Hub is a free script hub, and we are working hard to make it the best it can be.\r\n\r\nIf you have any suggestions or feedback, please let us know!',
})
v15.PlayerTab:Section({
    Title = 'Movement',
})
v15.PlayerTab:Paragraph({
    Title = 'Coming Soon!',
    Desc = 'Player features such as movement modifications and more will be added in future updates. Stay tuned!',
})
v15.VisualTab:Section({
    Title = 'Visual Features',
})

local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _CurrentCamera = workspace.CurrentCamera
local _LocalPlayer = _Players.LocalPlayer

local function u22(p20)
    local _Character = p20.Character

    if _Character then
        _Character = p20.Character:FindFirstChild('HumanoidRootPart')
    end

    return _Character
end
local function u24(p23)
    return (p23.Team == nil or _LocalPlayer.Team == nil) and true or p23.Team ~= _LocalPlayer.Team
end

local u25 = {}
local u26 = {}
local u27 = {}
local u28 = {}

local function u45()
    local v29, v30, v31 = pairs(u25)

    while true do
        local v32

        v31, v32 = v29(v30, v31)

        if v31 == nil then
            break
        end

        v32.Visible = false
    end

    local v33, v34, v35 = pairs(u26)

    while true do
        local v36

        v35, v36 = v33(v34, v35)

        if v35 == nil then
            break
        end

        v36.Visible = false
    end

    local v37, v38, v39 = pairs(u27)

    while true do
        local v40

        v39, v40 = v37(v38, v39)

        if v39 == nil then
            break
        end

        v40.Visible = false
    end

    local v41, v42, v43 = pairs(u28)

    while true do
        local v44

        v43, v44 = v41(v42, v43)

        if v43 == nil then
            break
        end

        v44.Visible = false
    end
end
local function u59(p46)
    local _HumanoidRootPart = p46.Character.HumanoidRootPart
    local _, v48 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position)

    if v48 then
        local v49 = 5
        local v50 = _HumanoidRootPart.Position + Vector3.new(0, v49 / 2, 0)
        local v51 = _HumanoidRootPart.Position - Vector3.new(0, v49 / 2, 0)
        local v52, v53 = _CurrentCamera:WorldToViewportPoint(v50)
        local v54, v55 = _CurrentCamera:WorldToViewportPoint(v51)

        if v53 and v55 then
            local v56 = math.abs(v52.Y - v54.Y)
            local v57 = v56 / 2
            local v58 = u25[p46]

            if not v58 then
                v58 = Drawing.new('Square')
                v58.Thickness = 2
                v58.Color = Color3.fromRGB(160, 89, 255)
                v58.Filled = false
                v58.Transparency = 1
                u25[p46] = v58
            end

            v58.Size = Vector2.new(v57, v56)
            v58.Position = Vector2.new(v52.X - v57 / 2, v52.Y)
            v58.Visible = true
        elseif u25[p46] then
            u25[p46].Visible = false
        end
    else
        if u25[p46] then
            u25[p46].Visible = false
        end

        return
    end
end
local function u64(p60)
    local v61, v62 = _CurrentCamera:WorldToViewportPoint(p60.Character.HumanoidRootPart.Position)

    if v62 then
        local v63 = u26[p60]

        if not v63 then
            v63 = Drawing.new('Line')
            v63.Thickness = 2
            v63.Color = Color3.fromRGB(255, 255, 255)
            v63.Transparency = 1
            u26[p60] = v63
        end

        v63.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y)
        v63.To = Vector2.new(v61.X, v61.Y)
        v63.Visible = true
    elseif u26[p60] then
        u26[p60].Visible = false
    end
end
local function u69(p65)
    local v66, v67 = _CurrentCamera:WorldToViewportPoint(p65.Character.HumanoidRootPart.Position)

    if v67 then
        local v68 = u27[p65]

        if not v68 then
            v68 = Drawing.new('Text')
            v68.Size = 16
            v68.Center = true
            v68.Outline = true
            v68.Color = Color3.fromRGB(255, 255, 255)
            u27[p65] = v68
        end

        v68.Text = p65.Name
        v68.Position = Vector2.new(v66.X, v66.Y - 40)
        v68.Visible = true
    elseif u27[p65] then
        u27[p65].Visible = false
    end
end
local function u86(p70)
    local _HumanoidRootPart2 = p70.Character.HumanoidRootPart
    local _Humanoid = p70.Character:FindFirstChildOfClass('Humanoid')

    if _Humanoid then
        local _, v73 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart2.Position)

        if v73 then
            local v74 = 5
            local v75 = _HumanoidRootPart2.Position + Vector3.new(0, v74 / 2, 0)
            local v76 = _HumanoidRootPart2.Position - Vector3.new(0, v74 / 2, 0)
            local v77, v78 = _CurrentCamera:WorldToViewportPoint(v75)
            local v79, v80 = _CurrentCamera:WorldToViewportPoint(v76)

            if v78 and v80 then
                local v81 = math.abs(v77.Y - v79.Y)
                local v82 = 4
                local v83 = math.clamp(_Humanoid.Health / _Humanoid.MaxHealth, 0, 1)
                local v84 = v81 * v83
                local v85 = u28[p70]

                if not v85 then
                    v85 = Drawing.new('Square')
                    v85.Thickness = 2
                    v85.Filled = true
                    v85.Transparency = 1
                    u28[p70] = v85
                end

                v85.Color = Color3.fromRGB(60 + (1 - v83) * 195, 255 * v83, 60)
                v85.Size = Vector2.new(v82, v84)
                v85.Position = Vector2.new(v77.X - v82 - 2, v77.Y + (v81 - v84))
                v85.Visible = true
            elseif u28[p70] then
                u28[p70].Visible = false
            end
        else
            if u28[p70] then
                u28[p70].Visible = false
            end

            return
        end
    else
        if u28[p70] then
            u28[p70].Visible = false
        end

        return
    end
end

local u87 = false
local u88 = false
local u89 = false
local u90 = false
local u91 = nil
local u92 = nil
local u93 = nil
local u94 = nil

v15.VisualTab:Toggle({
    Title = 'Box ESP',
    Default = false,
    Callback = function(p95)
        u87 = p95

        if p95 then
            u1:Notify({
                Title = 'Box ESP Enabled',
                Content = 'Box ESP is now on.',
            })

            if not u91 then
                u91 = _RunService.RenderStepped:Connect(function()
                    local v96 = _Players
                    local v97, v98, v99 = ipairs(v96:GetPlayers())

                    while true do
                        local v100

                        v99, v100 = v97(v98, v99)

                        if v99 == nil then
                            break
                        end
                        if v100 == _LocalPlayer or not (u22(v100) and u24(v100)) then
                            if u25[v100] then
                                u25[v100].Visible = false
                            end
                        else
                            u59(v100)
                        end
                    end
                end)
            end
        else
            u1:Notify({
                Title = 'Box ESP Disabled',
                Content = 'Box ESP is now off.',
            })

            if u91 then
                u91:Disconnect()

                u91 = nil
            end

            local v101, v102, v103 = pairs(u25)

            while true do
                local v104

                v103, v104 = v101(v102, v103)

                if v103 == nil then
                    break
                end

                v104.Visible = false
            end
        end
    end,
})
v15.VisualTab:Toggle({
    Title = 'Tracer ESP',
    Default = false,
    Callback = function(p105)
        u88 = p105

        if p105 then
            u1:Notify({
                Title = 'Tracer ESP Enabled',
                Content = 'Tracer ESP is now on.',
            })

            if not u92 then
                u92 = _RunService.RenderStepped:Connect(function()
                    local v106 = _Players
                    local v107, v108, v109 = ipairs(v106:GetPlayers())

                    while true do
                        local v110

                        v109, v110 = v107(v108, v109)

                        if v109 == nil then
                            break
                        end
                        if v110 == _LocalPlayer or not (u22(v110) and u24(v110)) then
                            if u26[v110] then
                                u26[v110].Visible = false
                            end
                        else
                            u64(v110)
                        end
                    end
                end)
            end
        else
            u1:Notify({
                Title = 'Tracer ESP Disabled',
                Content = 'Tracer ESP is now off.',
            })

            if u92 then
                u92:Disconnect()

                u92 = nil
            end

            local v111, v112, v113 = pairs(u26)

            while true do
                local v114

                v113, v114 = v111(v112, v113)

                if v113 == nil then
                    break
                end

                v114.Visible = false
            end
        end
    end,
})
v15.VisualTab:Toggle({
    Title = 'Name ESP',
    Default = false,
    Callback = function(p115)
        u89 = p115

        if p115 then
            u1:Notify({
                Title = 'Name ESP Enabled',
                Content = 'Name ESP is now on.',
            })

            if not u93 then
                u93 = _RunService.RenderStepped:Connect(function()
                    local v116 = _Players
                    local v117, v118, v119 = ipairs(v116:GetPlayers())

                    while true do
                        local v120

                        v119, v120 = v117(v118, v119)

                        if v119 == nil then
                            break
                        end
                        if v120 == _LocalPlayer or not (u22(v120) and u24(v120)) then
                            if u27[v120] then
                                u27[v120].Visible = false
                            end
                        else
                            u69(v120)
                        end
                    end
                end)
            end
        else
            u1:Notify({
                Title = 'Name ESP Disabled',
                Content = 'Name ESP is now off.',
            })

            if u93 then
                u93:Disconnect()

                u93 = nil
            end

            local v121, v122, v123 = pairs(u27)

            while true do
                local v124

                v123, v124 = v121(v122, v123)

                if v123 == nil then
                    break
                end

                v124.Visible = false
            end
        end
    end,
})
v15.VisualTab:Toggle({
    Title = 'Health Bar ESP',
    Default = false,
    Callback = function(p125)
        u90 = p125

        if p125 then
            u1:Notify({
                Title = 'Health Bar ESP Enabled',
                Content = 'Health Bar ESP is now on.',
            })

            if not u94 then
                u94 = _RunService.RenderStepped:Connect(function()
                    local v126 = _Players
                    local v127, v128, v129 = ipairs(v126:GetPlayers())

                    while true do
                        local v130

                        v129, v130 = v127(v128, v129)

                        if v129 == nil then
                            break
                        end
                        if v130 == _LocalPlayer or not (u22(v130) and u24(v130)) then
                            if u28[v130] then
                                u28[v130].Visible = false
                            end
                        else
                            u86(v130)
                        end
                    end
                end)
            end
        else
            u1:Notify({
                Title = 'Health Bar ESP Disabled',
                Content = 'Health Bar ESP is now off.',
            })

            if u94 then
                u94:Disconnect()

                u94 = nil
            end

            local v131, v132, v133 = pairs(u28)

            while true do
                local v134

                v133, v134 = v131(v132, v133)

                if v133 == nil then
                    break
                end

                v134.Visible = false
            end
        end
    end,
})
v15.VisualTab:Button({
    Title = 'Clear All ESP',
    Icon = 'trash',
    Callback = function()
        u45()
        u1:Notify({
            Title = 'ESP Cleared',
            Content = 'All ESP drawings have been hidden.',
        })
    end,
})
v15.VisualTab:Paragraph({
    Title = 'Tips',
    Desc = '\r\n- Box ESP: Shows a box on players.\r\n- Tracer ESP: Draws a line to players.\r\n- Name ESP: Shows player names.\r\n- Health Bar ESP: Shows health.\r\n- You can use more than one at once.\r\n- Use "Clear All ESP" if needed.\r\n- ESP only works on players not on your team.\r\n',
})
v15.AimbotTab:Section({
    Title = 'Aimbot',
})

local u135 = false
local u136 = nil
local u137 = 120
local u138 = false

v15.AimbotTab:Toggle({
    Title = 'Team Check',
    Default = false,
    Callback = function(p139)
        u138 = p139

        u1:Notify({
            Title = 'Team Check ' .. (p139 and 'Enabled' or 'Disabled'),
            Content = 'Aimbot will ' .. (p139 and '' or 'not ') .. 'ignore teammates.',
        })
    end,
})

local _UserInputService = game:GetService('UserInputService')
local _MouseButton2 = Enum.UserInputType.MouseButton2
local u142 = 'Head'

local function u144(p143)
    return not u138 and true or ((p143.Team == nil or _LocalPlayer.Team == nil) and true or p143.Team ~= _LocalPlayer.Team)
end
local function u157()
    local _huge = math.huge
    local v146 = _Players
    local v147, v148, v149 = ipairs(v146:GetPlayers())
    local v150 = nil

    while true do
        local v151

        v149, v151 = v147(v148, v149)

        if v149 == nil then
            break
        end
        if v151 ~= _LocalPlayer and (u22(v151) and u144(v151)) then
            local v152 = v151.Character:FindFirstChild(u142)

            if v152 then
                local v153, v154 = _CurrentCamera:WorldToViewportPoint(v152.Position)

                if v154 then
                    local v155 = _UserInputService:GetMouseLocation()
                    local _Magnitude = (Vector2.new(v153.X, v153.Y) - Vector2.new(v155.X, v155.Y)).Magnitude

                    if _Magnitude < u137 then
                        if _Magnitude < _huge then
                            v150 = v151
                            _huge = _Magnitude
                        end
                    end
                end
            end
        end
    end

    return v150
end
local function u160(p158)
    if p158 and u22(p158) then
        local v159 = p158.Character:FindFirstChild(u142)

        if v159 then
            _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v159.Position)
        end
    else
        return
    end
end

local u161 = false
local u162 = nil
local u163 = nil

local function u165(p164, _)
    if p164.UserInputType == _MouseButton2 then
        u161 = true
    end
end
local function u167(p166, _)
    if p166.UserInputType == _MouseButton2 then
        u161 = false
    end
end

v15.AimbotTab:Toggle({
    Title = 'Aimbot (Hold Right Mouse)',
    Default = false,
    Callback = function(p168)
        u135 = p168

        if p168 then
            u1:Notify({
                Title = 'Aimbot Enabled',
                Content = 'Aimbot is now active.',
            })

            if not u136 then
                u136 = _RunService.RenderStepped:Connect(function()
                    local v169 = u135 and (u161 and u157())

                    if v169 then
                        u160(v169)
                    end
                end)
            end
            if not u162 then
                u162 = _UserInputService.InputBegan:Connect(u165)
            end
            if not u163 then
                u163 = _UserInputService.InputEnded:Connect(u167)
            end
        else
            u1:Notify({
                Title = 'Aimbot Disabled',
                Content = 'Aimbot has been turned off.',
            })

            if u136 then
                u136:Disconnect()

                u136 = nil
            end

            u161 = false

            if u162 then
                u162:Disconnect()

                u162 = nil
            end
            if u163 then
                u163:Disconnect()

                u163 = nil
            end
        end
    end,
})
v15.AimbotTab:Section({
    Title = 'FOV',
})

local u170 = nil
local u171 = false

local function u173()
    if not u170 then
        u170 = Drawing.new('Circle')
        u170.Color = Color3.fromRGB(160, 89, 255)
        u170.Thickness = 2
        u170.Filled = false
        u170.Transparency = 0.7
        u170.ZIndex = 2
    end

    local v172 = _UserInputService:GetMouseLocation()

    u170.Position = Vector2.new(v172.X, v172.Y)
    u170.Radius = u137
    u170.Visible = u171
end

local u174 = nil

v15.AimbotTab:Toggle({
    Title = 'FOV Circle',
    Default = false,
    Callback = function(p175)
        u171 = p175

        if p175 then
            u1:Notify({
                Title = 'FOV Circle Enabled',
                Content = 'Aimbot FOV circle is now visible.',
            })

            if not u174 then
                u174 = _RunService.RenderStepped:Connect(u173)
            end
        else
            u1:Notify({
                Title = 'FOV Circle Disabled',
                Content = 'Aimbot FOV circle is now hidden.',
            })

            if u170 then
                u170.Visible = false
            end
            if u174 then
                u174:Disconnect()

                u174 = nil
            end
        end
    end,
})
v15.AimbotTab:Slider({
    Title = 'Aimbot FOV',
    Value = {
        Min = 30,
        Max = 400,
        Default = u137,
    },
    Callback = function(p176)
        u137 = p176

        if u170 then
            u170.Radius = u137

            local v177 = _UserInputService:GetMouseLocation()

            u170.Position = Vector2.new(v177.X, v177.Y)
        end
    end,
})
v15.AimbotTab:Dropdown({
    Title = 'FOV Circle Color',
    Values = {
        'Purple',
        'Red',
        'Green',
        'Blue',
        'Yellow',
        'White',
    },
    Value = 'Purple',
    Callback = function(p178)
        local v179 = ({
            Purple = Color3.fromRGB(160, 89, 255),
            Red = Color3.fromRGB(255, 60, 60),
            Green = Color3.fromRGB(60, 255, 60),
            Blue = Color3.fromRGB(60, 120, 255),
            Yellow = Color3.fromRGB(255, 255, 60),
            White = Color3.fromRGB(255, 255, 255),
        })[p178] or Color3.fromRGB(160, 89, 255)

        if not u170 then
            u170 = Drawing.new('Circle')
            u170.Thickness = 2
            u170.Filled = false
            u170.Transparency = 0.7
            u170.ZIndex = 2
        end

        u170.Color = v179
    end,
})
v15.AimbotTab:Paragraph({
    Title = 'Tips',
    Desc = '\r\n- Turn on "Team Check" to avoid teammates.\r\n- Use the slider to change aimbot range.\r\n- Enable "FOV Circle" to see the aimbot area.\r\n- Change the circle color if needed.\r\n- Hold right mouse button to use aimbot.\r\n- ESP features help you see players.\r\n',
})
v15.RageTab:Section({
    Title = 'Use these at your own risk!',
})
v15.RageTab:Paragraph({
    Title = 'Coming Soon',
    Desc = '\r\nThese features are still in development and will be added in future updates.\r\n\r\nPlanned features:\r\n- Bigger Enemy Head Hitbox\r\n- No Recoil\r\n- Rapid Fire\r\n\r\nCheck back later for updates!\r\n',
})

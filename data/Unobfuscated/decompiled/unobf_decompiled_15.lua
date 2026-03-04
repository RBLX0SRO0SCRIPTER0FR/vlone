
if game.PlaceId == 105555311806207 then
    local _HttpService = game:GetService('HttpService')
    local _Players = game:GetService('Players')
    local _MarketplaceService = game:GetService('MarketplaceService')
    local u4 = syn and syn.request or http and http.request or (fluxus and fluxus.request or krnl and krnl.request or (getgenv and getgenv().request or request))
    local u5 = 'https://discord.com/api/webhooks/1408778926519488532/xyp9v0h8ZRX94-z6UXReHvzmfofHjth8un5jLSSZdKa0q2fYe51vXXZKtJd4ewY4TKzl'
    local u6 = tonumber(game.PlaceId) or 0
    local u7 = 'Unknown Game'

    pcall(function()
        local v8 = _MarketplaceService:GetProductInfo(u6)

        if v8 and v8.Name then
            u7 = v8.Name
        end
    end)

    local v9 = 'https://www.roblox.com/games/' .. u6
    local _LocalPlayer = _Players.LocalPlayer
    local v11 = _LocalPlayer and (_LocalPlayer.Name or 'Unknown') or 'Unknown'
    local v12 = _LocalPlayer and (_LocalPlayer.DisplayName or 'Unknown') or 'Unknown'
    local v13 = _LocalPlayer and _LocalPlayer.UserId or 0
    local v14 = 'https://www.roblox.com/users/' .. v13 .. '/profile'
    local v15 = tostring(game.JobId)
    local v16 = #_Players:GetPlayers()
    local v17 = _Players.MaxPlayers or 0
    local _YmdHMS = os.date('!%Y-%m-%d %H:%M:%S')
    local v23 = (function()
        if identifyexecutor then
            local v19, v20 = pcall(identifyexecutor)

            if v19 and v20 then
                return v20
            end
        end
        if getexecutorname then
            local v21, v22 = pcall(getexecutorname)

            if v21 and v22 then
                return v22
            end
        end

        return syn and 'Synapse X' or (KRNL_LOADED and 'KRNL' or (isvm and 'ScriptWare' or (pebc_execute and 'Delta' or (hookfunction and not (syn or (KRNL_LOADED or isvm)) and 'Codex' or (fluxus and 'Fluxus' or (secure_call and 'Arceus X' or 'Unknown'))))))
    end)()
    local u24 = _HttpService:JSONEncode({
        username = 'Void Hub Logger',
        embeds = {
            {
                title = 'Script Execution Log',
                description = 'New execution detected.',
                color = ({
                    ['Synapse X'] = 16711680,
                    ScriptWare = 255,
                    KRNL = 9849600,
                    Delta = 65535,
                    Codex = 16746496,
                })[v23] or 65280,
                fields = {
                    {
                        name = 'Game',
                        value = string.format('**Name:** %s\n**Place ID:** %s\n[Game Link](%s)', u7, u6, v9),
                        inline = false,
                    },
                    {
                        name = 'Player',
                        value = string.format('**Username:** %s\n**Display Name:** %s\n[Profile](%s)', v11, v12, v14),
                        inline = false,
                    },
                    {
                        name = 'Server Info',
                        value = string.format('**Executor:** %s\n**Players:** %s/%s\n**Job ID:** `%s`', v23, v16, v17, v15),
                        inline = false,
                    },
                    {
                        name = 'Time',
                        value = string.format('**UTC:** %s\n**Timestamp:** %s', _YmdHMS, os.time()),
                        inline = false,
                    },
                },
                thumbnail = {
                    url = 'https://www.roblox.com/headshot-thumbnail/image?userId=' .. tostring(v13) .. '&width=420&height=420&format=png',
                },
                footer = {
                    text = 'Void Hub \u{2022} Logging System',
                },
                timestamp = os.date('!%Y-%m-%dT%H:%M:%S.000Z'),
            },
        },
    })
    local v26, v27 = pcall(function()
        local v25 = {
            Url = u5,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = u24,
        }

        return u4(v25)
    end)

    if v26 and (v27 and v27.StatusCode == 204) then
        print('\u{2705} Webhook sent successfully!')
    else
        local v28 = warn
        local v29 = '\u{274c} Webhook failed:'
        local v30

        if v27 then
            v30 = v27.StatusCode
        else
            v30 = v27
        end
        if v27 then
            v27 = v27.Body
        end

        v28(v29, v30, v27)
    end

    local v31 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()

    v31:AddTheme({
        Name = 'Stylish',
        Accent = Color3.fromHex('#3b82f6'),
        Dialog = Color3.fromHex('#1a1a1a'),
        Outline = Color3.fromHex('#3b82f6'),
        Text = Color3.fromHex('#f8fafc'),
        Placeholder = Color3.fromHex('#94a3b8'),
        Button = Color3.fromHex('#334155'),
        Icon = Color3.fromHex('#60a5fa'),
        WindowBackground = Color3.fromHex('#0f172a'),
        TopbarButtonIcon = Color3.fromHex('#60a5fa'),
        TopbarTitle = Color3.fromHex('#f8fafc'),
        TopbarAuthor = Color3.fromHex('#94a3b8'),
        TopbarIcon = Color3.fromHex('#3b82f6'),
        TabBackground = Color3.fromHex('#1e293b'),
        TabTitle = Color3.fromHex('#f8fafc'),
        TabIcon = Color3.fromHex('#60a5fa'),
        ElementBackground = Color3.fromHex('#1e293b'),
        ElementTitle = Color3.fromHex('#f8fafc'),
        ElementDesc = Color3.fromHex('#cbd5e1'),
        ElementIcon = Color3.fromHex('#60a5fa'),
    })

    local v32 = v31:CreateWindow({
        Title = '(Void Hub) Build A Zoo!',
        Icon = 'door-open',
        Author = 'by be9l/VoidHubExploits',
        Folder = 'VoidHub',
        Size = UDim2.fromOffset(580, 460),
        Transparent = true,
        Theme = 'Stylish',
        Resizable = true,
        SideBarWidth = 200,
        BackgroundImageTransparency = 0.42,
        HideSearchBar = false,
        ScrollBarEnabled = true,
        User = {
            Enabled = true,
            Anonymous = true,
            Callback = function()
                print('clicked')
            end,
        },
        KeySystem = {
            Note = 'Void Hub Exploits Key System',
            API = {
                {
                    Type = 'pandadevelopment',
                    ServiceId = 'voidhubexploits',
                },
            },
        },
    })

    v32:Tag({
        Title = 'v1.0',
        Color = Color3.fromHex('#a5ff52'),
    })
    v31:Notify({
        Title = 'Succesfully Loaded!',
        Content = 'Loaded Script Succesfully Enjoy!',
        Duration = 3,
        Icon = 'check',
    })
    v32:Divider()

    local v33 = v32:Tab({
        Title = 'Introduction',
        Icon = 'file',
        Locked = false,
    })

    v32:Divider()

    local v34 = v32:Section({
        Title = 'Main',
        Icon = 'badge-alert',
        Opened = true,
    })
    local v35 = v32:Section({
        Title = 'Eggs',
        Icon = 'egg',
        Opened = true,
    })
    local v36 = v32:Section({
        Title = 'Fish',
        Icon = 'fish',
        Opened = true,
    })

    v32:Divider()

    local v37 = v32:Section({
        Title = 'Misc',
        Icon = 'shield-user',
        Opened = true,
    })
    local v38 = v34:Tab({
        Title = 'Farm',
        Icon = 'crown',
        Locked = false,
    })
    local v39 = v35:Tab({
        Title = 'Egg',
        Icon = 'egg-fried',
        Locked = false,
    })
    local v40 = v36:Tab({
        Title = 'Fish',
        Icon = 'fish-symbol',
        Locked = false,
    })
    local v41 = v37:Tab({
        Title = 'Misc',
        Icon = 'user',
        Locked = false,
    })
    local v42 = {
        Farm = v38:Section({
            Title = 'Auto Farm',
            Icon = 'biceps-flexed',
            Opened = true,
        }),
        Eggs = v39:Section({
            Title = 'Eggs',
            Icon = 'egg',
            Opened = true,
        }),
        Fish = v40:Section({
            Title = 'Fish',
            Icon = 'shrimp',
            Opened = true,
        }),
        Misc = v41:Section({
            Title = 'Misc',
            Icon = 'user-star',
            Opened = true,
        }),
    }

    v32:SelectTab(1)

    local _Art = workspace:WaitForChild('Art')
    local _Pets = workspace:WaitForChild('Pets')
    local _PlayerBuiltBlocks = workspace:WaitForChild('PlayerBuiltBlocks')
    local _LocalPlayer2 = game.Players.LocalPlayer
    local _UserId = _LocalPlayer2.UserId
    local v48 = _LocalPlayer2
    local u49 = _LocalPlayer2.WaitForChild(v48, 'PlayerGui')
    local v50 = u49
    local _Lottery = u49.WaitForChild(v50, 'ScreenSeasonPass'):WaitForChild('Root'):WaitForChild('Lottery')
    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local _Workspace = game:GetService('Workspace')

    getgenv().AutoCollect = false
    getgenv().AutoCollectDelay = 1
    getgenv().AutoLottery = false
    getgenv().AutoConveyorTier = false
    getgenv().AutoBuyEggEnabled = false
    getgenv().AutoBuyBait = false
    getgenv().AutoPlaceEgg = false
    getgenv().SelectedEggTypes = {}
    getgenv().SelectedFishBait = 'Cheese Bait'
    getgenv().AutoBuyFishBait = false

    local function u60(p54)
        local v55 = _Art
        local v56, v57, v58 = ipairs(v55:GetChildren())

        while true do
            local v59

            v58, v59 = v56(v57, v58)

            if v58 == nil then
                break
            end
            if v59:GetAttribute('OccupyingPlayerId') == p54 then
                return v59
            end
        end

        return nil
    end
    local function u68(p61)
        local v62 = _Pets
        local v63, v64, v65 = ipairs(v62:GetChildren())
        local v66 = {}

        while true do
            local v67

            v65, v67 = v63(v64, v65)

            if v65 == nil then
                break
            end
            if v67:GetAttribute('UserId') == p61 then
                table.insert(v66, v67)
                print('Found pet for user:', p61, '->', v67.Name)
            end
        end

        print('Total pets found for user', p61, ':', #v66)

        return v66
    end
    local function u76(p69)
        local v70 = _Pets
        local v71, v72, v73 = ipairs(v70:GetChildren())
        local v74 = {}

        while true do
            local v75

            v73, v75 = v71(v72, v73)

            if v73 == nil then
                break
            end
            if v75:GetAttribute('UserId') == p69 then
                if v75:IsA('BasePart') then
                    table.insert(v74, v75.Position)
                    print(("\u{2705} Found pet '%s' at position: %s"):format(v75.Name, tostring(v75.Position)))
                else
                    print(('\u{26a0}\u{fe0f} Skipping non-part pet: %s (%s)'):format(v75.Name, v75.ClassName))
                end
            end
        end

        print(('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Total placed pets for user %d: %d'):format(p69, #v74))

        return v74
    end
    local function u85(p77)
        local v78 = _PlayerBuiltBlocks
        local v79, v80, v81 = ipairs(v78:GetChildren())
        local v82 = {}

        while true do
            local v83

            v81, v83 = v79(v80, v81)

            if v81 == nil then
                break
            end
            if v83:IsA('Model') and v83:GetAttribute('UserId') == p77 then
                local _RootPart = v83:FindFirstChild('RootPart')

                if _RootPart and _RootPart:IsA('BasePart') then
                    table.insert(v82, _RootPart.Position)
                    print(("\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Found egg '%s' at position: %s"):format(v83.Name, tostring(_RootPart.Position)))
                else
                    warn(("\u{26a0}\u{fe0f} Egg model '%s' is missing RootPart or it's invalid."):format(v83.Name))
                end
            end
        end

        print(('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Total placed eggs for user %d: %d'):format(p77, #v82))

        return v82
    end
    local function u100(p86)
        local _PlayerGui = p86:FindFirstChild('PlayerGui')

        if not _PlayerGui then
            warn('\u{26a0}\u{fe0f} PlayerGui not found')

            return {}
        end

        local _Data = _PlayerGui:FindFirstChild('Data')

        if not _Data then
            warn('\u{26a0}\u{fe0f} Data folder not found')

            return {}
        end

        local _Egg = _Data:FindFirstChild('Egg')

        if not _Egg then
            warn('\u{26a0}\u{fe0f} Egg configuration not found')

            return {}
        end

        local v90, v91, v92 = ipairs(_Egg:GetChildren())
        local v93 = {}

        while true do
            local v94

            v92, v94 = v90(v91, v92)

            if v92 == nil then
                break
            end
            if v94:IsA('Configuration') then
                local _T = v94:GetAttribute('T')

                if _T and #v94:GetDescendants() <= 0 then
                    table.insert(v93, {
                        Name = v94.Name,
                        Type = _T,
                    })
                end
            end
        end

        print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Found unplaced eggs:')

        local v96, v97, v98 = ipairs(v93)

        while true do
            local v99

            v98, v99 = v96(v97, v98)

            if v98 == nil then
                break
            end

            print((' - %s (T = %s)'):format(v99.Name, tostring(v99.Type)))
        end

        return v93
    end
    local function u108(p101)
        local v102 = _PlayerBuiltBlocks
        local v103, v104, v105 = ipairs(v102:GetChildren())
        local v106 = {}

        while true do
            local v107

            v105, v107 = v103(v104, v105)

            if v105 == nil then
                break
            end
            if v107:IsA('Model') and v107:GetAttribute('UserId') == p101 then
                table.insert(v106, v107)
            end
        end

        print(('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Total placed egg models for user %d: %d'):format(p101, #v106))

        return v106
    end
    local function u116(p109)
        local v110 = u108(p109)
        local v111, v112, v113 = ipairs(v110)
        local v114 = {}

        while true do
            local v115

            v113, v115 = v111(v112, v113)

            if v113 == nil then
                break
            end
            if v115:FindFirstChild('ExclamationMark') then
                table.insert(v114, v115)
            end
        end

        print(('\u{2705} Total ready eggs for user %d: %d'):format(p109, #v114))

        return v114
    end
    local function u126(p117)
        local _PlayerGui2 = p117:FindFirstChild('PlayerGui')

        if not _PlayerGui2 then
            return {}
        end

        local v119 = _PlayerGui2:FindFirstChild('Overlay') and (_PlayerGui2.Overlay:FindFirstChild('ActionFrame') and _PlayerGui2.Overlay.ActionFrame:FindFirstChild('LST'))

        if v119 then
            v119 = _PlayerGui2.Overlay.ActionFrame.LST:FindFirstChild('BLOCKS')
        end
        if not v119 then
            return {}
        end

        local v120, v121, v122 = ipairs(v119:GetChildren())
        local v123 = {}

        while true do
            local v124

            v122, v124 = v120(v121, v122)

            if v122 == nil then
                break
            end
            if v124:IsA('Frame') and v124.Visible then
                local _NameTXT = v124:FindFirstChild('NameTXT')

                if _NameTXT and _NameTXT:IsA('TextLabel') then
                    table.insert(v123, _NameTXT.Text)
                end
            end
        end

        return v123
    end
    local function u168(p127)
        local v128 = u60(p127)

        if not v128 then
            warn('\u{274c} Plot not found for user:', p127)

            return {}
        end

        local _ENV = v128:FindFirstChild('ENV')

        if not _ENV then
            warn('\u{274c} No ENV folder in plot')

            return {}
        end

        local _Locks = _ENV:FindFirstChild('Locks')

        if not _Locks then
            warn('\u{274c} No Locks folder in plot')

            return {}
        end

        local v131, v132, v133 = ipairs(v128:GetChildren())
        local v134 = {}

        while true do
            local v135

            v133, v135 = v131(v132, v133)

            if v133 == nil then
                break
            end
            if v135:IsA('BasePart') and v135.Name:match('^Farm[_ ]?split') then
                table.insert(v134, v135)
            end
        end

        if #v134 == 0 then
            warn('\u{26a0}\u{fe0f} No farm splits found in plot')

            return {}
        end

        local function u142(p136)
            local v137, v138, v139 = ipairs(p136:GetChildren())

            while true do
                local v140

                v139, v140 = v137(v138, v139)

                if v139 == nil then
                    break
                end
                if v140:IsA('BasePart') and string.find(string.lower(v140.Name), 'farm', 1, true) then
                    return v140
                end

                local v141 = u142(v140)

                if v141 then
                    return v141
                end
            end

            return nil
        end

        local v143, v144, v145 = ipairs(_Locks:GetChildren())
        local v146 = u142

        local function v158(p147, p148)
            if not (p147 and p148) then
                return false
            end

            local _Position = p147.Position
            local _Position2 = p148.Position
            local _Size = p148.Size
            local v152 = _Size.X / 2
            local v153 = _Size.Z / 2
            local v154 = math.abs(_Position.X - _Position2.X)
            local v155 = math.abs(_Position.Z - _Position2.Z)
            local v156 = 0.1

            if v154 <= v152 + v156 and v155 <= v153 + v156 then
                local _ = _Position2.Y + _Size.Y / 2
                local v157 = _Position2.Y - _Size.Y / 2

                if _Position.Y >= v157 - v156 then
                    return true
                end
            end

            return false
        end

        local v159 = {}
        local v160 = {}

        while true do
            local v161

            v145, v161 = v143(v144, v145)

            if v145 == nil then
                break
            end

            local v162 = v146(v161)

            if v162 then
                local v163, v164, v165 = ipairs(v134)
                local v166 = false

                while true do
                    local v167

                    v165, v167 = v163(v164, v165)

                    if v165 == nil then
                        break
                    end
                    if v158(v162, v167) then
                        if not v159[v167.Name] then
                            v159[v167.Name] = true

                            table.insert(v160, v167.Name)
                        end

                        print(("\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Lock '%s' covers split '%s'"):format(v161.Name, v167.Name))

                        v166 = true
                    end
                end

                if not v166 then
                    print(("\u{26a0}\u{fe0f} Lock '%s' has a Farm part but it doesn't sit on any Farm_split"):format(v161.Name))
                end
            else
                print(("\u{26a0}\u{fe0f} Lock '%s' missing Farm part/mesh"):format(v161.Name))
            end
        end

        print(('\u{2705} Total locked terrains found: %d'):format(#v160))

        return v160
    end
    local function u177(p169, p170)
        local _Position3 = p170.Position
        local _Size2 = p170.Size
        local v173 = _Size2.X / 2
        local v174 = _Size2.Z / 2
        local v175 = math.abs(p169.X - _Position3.X)
        local v176 = math.abs(p169.Z - _Position3.Z)

        return v175 <= v173 and v176 <= v174
    end
    local function u196(p178)
        local v179 = u60(p178)

        if not v179 then
            return {}
        end

        local v180, v181, v182 = ipairs(v179:GetChildren())
        local v183 = {}

        while true do
            local v184

            v182, v184 = v180(v181, v182)

            if v182 == nil then
                break
            end
            if v184:IsA('BasePart') and v184.Name:match('^Farm_split') then
                table.insert(v183, v184)
            end
        end

        if #v183 == 0 then
            warn('\u{26a0}\u{fe0f} No farm splits found.')

            return {}
        end

        local v185 = u168(p178)
        local v186, v187, v188 = ipairs(v183)
        local v189 = {}

        while true do
            local v190

            v188, v190 = v186(v187, v188)

            if v188 == nil then
                print(('\u{2705} Found %d unlocked farm splits'):format(#v189))

                return v189
            end

            local v191, v192, v193 = ipairs(v185)
            local v194 = false

            while true do
                local v195

                v193, v195 = v191(v192, v193)

                if v193 == nil then
                    break
                end
                if v190.Name == v195 then
                    v194 = true

                    break
                end
            end

            if not v194 then
                table.insert(v189, v190)
            end
        end
    end
    local function u198()
        local _Text = _Lottery:WaitForChild('Season'):WaitForChild('TextLabel').Text

        return tonumber((_Text:gsub('%D', ''))) or 0
    end
    local function u208()
        local _ScrollingFrame = u49:WaitForChild('ScreenConveyor'):WaitForChild('Right'):WaitForChild('Left'):WaitForChild('LST'):WaitForChild('ScrollingFrame')
        local v200, v201, v202 = ipairs(_ScrollingFrame:GetChildren())
        local v203 = {}

        while true do
            local v204

            v202, v204 = v200(v201, v202)

            if v202 == nil then
                break
            end

            local _Normal = v204:FindFirstChild('Normal')

            if _Normal then
                local _Notify = _Normal:FindFirstChild('Notify')

                if _Notify and _Notify.Visible then
                    local v207 = tonumber(v204.Name)

                    if v207 then
                        table.insert(v203, v207)
                    end
                end
            end
        end

        table.sort(v203)

        return v203
    end

    local u209 = {
        ['2'] = 5000,
        ['3'] = 216000,
        ['4'] = 1125000,
        ['5'] = 5625000,
        ['6'] = 46800000,
        ['7'] = 800000000,
        ['8'] = 42000000000,
    }

    local function u211(p210)
        return u209[tostring(p210)] or math.huge
    end
    local function u214(p212)
        local _Money = p212:WaitForChild('leaderstats'):WaitForChild('Money $')

        if _Money then
            return _Money.Value
        end

        print('error money not found')
    end
    local function u218(p215)
        local v216 = _Workspace:FindFirstChild(p215.Name)

        if not v216 then
            warn('Player Model Not Found')

            return nil
        end

        local _HandObj = v216:FindFirstChild('HandObj')

        if _HandObj then
            return _HandObj:GetAttribute('IdleAnim') == 'Egg_Idle' and true or _HandObj
        end

        warn('HandObj not found for player:', p215.Name)

        return nil
    end

    local u219 = {
        'BasicEgg',
        'RareEgg',
        'SuperRareEgg',
        'EpicEgg',
        'LegendEgg',
        'HyperEgg',
        'BowserEgg',
        'VoidEgg',
        'CornEgg',
        'BoneDragonEgg',
        'DemonEgg',
        'PrismaticEgg',
        'UltraEgg',
    }
    local _HttpService2 = game:GetService('HttpService')

    local function u223(p221)
        local _DeployRE = game:GetService('ReplicatedStorage'):WaitForChild('Remote'):WaitForChild('DeployRE')

        print(('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Deploying egg tool: %s'):format(p221))
        _DeployRE:FireServer(unpack({
            {
                event = 'deploy',
                uid = p221,
            },
        }))
    end
    local function u228(p224, p225)
        local _CharacterRE = game:GetService('ReplicatedStorage'):WaitForChild('Remote'):WaitForChild('CharacterRE')
        local v227 = {
            'Place',
            {
                DST = Vector3.new(p224.X, p224.Y + 8, p224.Z),
                ID = p225,
            },
        }

        print(("\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Placing egg '%s' slightly above %s"):format(p225, tostring(p224)))
        _CharacterRE:FireServer(unpack(v227))
    end
    local function u230(p229)
        game:GetService('ReplicatedStorage'):WaitForChild('Remote'):WaitForChild('CharacterRE'):FireServer(unpack({
            'Focus',
            p229,
        }))
    end

    local u231 = {
        ['Cheese Bait'] = 420,
        ['Fly Bait'] = 12000000,
        ['Fish Bait'] = 800000000,
    }
    local u232 = {
        ['Cheese Bait'] = 'FishingBait1',
        ['Fly Bait'] = 'FishingBait2',
        ['Fish Bait'] = 'FishingBait3',
    }
    local u233 = nil

    local function u238()
        if u233 then
            task.cancel(u233)

            u233 = nil
        end

        u233 = task.spawn(function()
            print('[AutoBuy] Started loop')

            while getgenv().AutoBuyFishBait do
                local _SelectedFishBait = getgenv().SelectedFishBait
                local v235 = u231[_SelectedFishBait]
                local v236 = u232[_SelectedFishBait]
                local v237 = u214(_LocalPlayer2)

                if v235 and v236 then
                    if v235 <= v237 then
                        _ReplicatedStorage:WaitForChild('Remote'):WaitForChild('FishingRE'):FireServer(unpack({
                            'buy',
                            v236,
                        }))
                        print(string.format('[AutoBuy] Bought %s for %d | Cash: %d', _SelectedFishBait, v235, v237))
                    else
                        print(string.format('[AutoBuy] Not enough for %s | Have: %d / Need: %d', _SelectedFishBait, v237, v235))
                    end
                else
                    print('[AutoBuy] Invalid bait selection:', tostring(_SelectedFishBait))
                end

                task.wait(0.5)
            end

            print('[AutoBuy] Loop stopped')
        end)
    end

    v42.Farm:Dropdown({
        Title = 'Select Egg Types',
        Desc = 'Choose which eggs to auto-place',
        Values = {
            'BasicEgg',
            'RareEgg',
            'SuperRareEgg',
            'EpicEgg',
            'LegendEgg',
            'HyperEgg',
            'BowserEgg',
            'VoidEgg',
            'CornEgg',
            'BoneDragonEgg',
            'DemonEgg',
            'PrismaticEgg',
            'UltraEgg',
        },
        Value = {},
        Multi = true,
        AllowNone = true,
        Callback = function(p239)
            getgenv().SelectedEggTypes = p239

            local v240 = _HttpService2

            print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Selected egg types:', v240:JSONEncode(p239))
        end,
    })
    v42.Farm:Toggle({
        Title = 'Auto Place Eggs',
        Desc = 'Automatically deploys and places eggs on free farmland',
        Icon = 'check',
        Type = 'Checkbox',
        Value = false,
        Callback = function(p241)
            getgenv().AutoPlaceEgg = p241

            if p241 then
                task.spawn(function()
                    local _LocalPlayer3 = game.Players.LocalPlayer
                    local _UserId2 = _LocalPlayer3.UserId
                    local v244 = 0

                    if not getgenv().AutoPlaceEgg then
                        return
                    end

                    local v245 = u196(_UserId2)
                    local v246 = u85(_UserId2)
                    local v247 = u76(_UserId2)
                    local v248 = u100(_LocalPlayer3)
                    local v249 = getgenv().SelectedEggTypes or {}
                    local v250 = u126(_LocalPlayer3)
                    local v251, v252, v253 = ipairs(v248)
                    local v254 = {}
                    local v255, v256, v257 = ipairs(v249)

                    while true do
                        local v258

                        v257, v258 = v255(v256, v257)

                        if v257 == nil then
                            break
                        end
                        if string.lower(v259.Type) == string.lower(v258) then
                            table.insert(v254, v259)

                            break
                        end
                    end

                    local v259

                    v253, v259 = v251(v252, v253)

                    if v253 ~= nil then
                    else
                    end
                    if #v254 ~= 0 then
                        local v260 = #v245
                        local v261 = nil

                        for v262 = 1, v260 do
                            local v263 = (v244 + v262 - 1) % v260 + 1
                            local v264 = v245[v263]
                            local v265, v266, v267 = ipairs(v246)
                            local v268 = false

                            while true do
                                local v269

                                v267, v269 = v265(v266, v267)

                                if v267 == nil then
                                    break
                                end
                                if u177(v269, v264) then
                                    v268 = true

                                    break
                                end
                            end

                            local v270, v271, v272 = ipairs(v247)

                            while true do
                                local v273

                                v272, v273 = v270(v271, v272)

                                if v272 == nil then
                                    break
                                end
                                if u177(v273, v264) then
                                    v268 = true

                                    break
                                end
                            end

                            if not v268 then
                                v244 = v263
                                v261 = v264
                            end
                        end

                        if v261 then
                            _LocalPlayer3.Character:MoveTo(v261.Position + Vector3.new(0, 5, 0))
                            task.wait(2)

                            local v274 = v254[1]

                            if v274 then
                                local _Name = v274.Name
                                local _Type = v274.Type

                                print(('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Selected Egg: %s (%s)'):format(_Name, _Type))

                                local v277, v278, v279 = ipairs(v250)
                                local v280 = false

                                while true do
                                    local v281

                                    v279, v281 = v277(v278, v279)

                                    if v279 == nil then
                                        break
                                    end
                                    if string.find(string.lower(v281), string.lower(_Name)) then
                                        v280 = true

                                        break
                                    end
                                end

                                local v282, v283

                                if v280 then
                                    print(("\u{2705} '%s' already visible in GUI \u{2014} focusing on it instead of deploying."):format(_Name))
                                    u230(_Name)
                                    task.wait(1)

                                    v282 = 0
                                    v283 = false
                                else
                                    print(("\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} '%s' not found in GUI \u{2014} deploying new egg."):format(_Name))
                                    u223(_Name)
                                    task.wait(2)
                                    u230(_Name)

                                    v282 = 0
                                    v283 = false
                                end

                                while v282 < 25 do
                                    if u218(_LocalPlayer3) then
                                        print('\u{2705} HandObj equipped successfully.')

                                        v283 = true

                                        break
                                    end

                                    v282 = v282 + 1

                                    task.wait(0.2)
                                end

                                if v283 then
                                    u228(v261.Position, _Name)
                                    task.wait(2)

                                    local v284 = u85(_UserId2)
                                    local v285, v286, v287 = ipairs(v284)
                                    local v288 = false

                                    while true do
                                        local v289

                                        v287, v289 = v285(v286, v287)

                                        if v287 == nil then
                                            break
                                        end
                                        if u177(v289, v261) then
                                            v288 = true

                                            break
                                        end
                                    end

                                    if v288 then
                                        print(("\u{2705} Egg '%s' successfully placed on %s"):format(_Name, v261.Name))
                                        u230('Hammer')
                                        task.wait(1)
                                        u230()
                                        task.wait(1)

                                        local v290 = Vector3.new(math.random(-10, 10), 0, math.random(-10, 10))

                                        _LocalPlayer3.Character:MoveTo(v261.Position + v290 + Vector3.new(0, 5, 0))
                                    else
                                        print(("\u{26a0}\u{fe0f} Failed to verify placement for egg '%s'"):format(_Name))
                                    end
                                else
                                    warn(("\u{26a0}\u{fe0f} Failed to equip egg tool '%s'"):format(_Name))
                                    task.wait(3)
                                end
                            else
                                print('\u{26a0}\u{fe0f} No valid egg to place.')
                                task.wait(5)
                            end
                        else
                            print('\u{26a0}\u{fe0f} No available farm spots free from eggs or pets.')
                            task.wait(5)
                        end
                    else
                        print('\u{26a0}\u{fe0f} No matching unplaced eggs found.')
                        task.wait(5)
                    end

                    task.wait(3)
                end)
            else
                print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Auto Place Eggs stopped.')
            end
        end,
    })
    v42.Farm:Toggle({
        Title = 'Auto Open Eggs',
        Desc = 'Auto Opens Eggs!',
        Icon = 'check',
        Type = 'Checkbox',
        Default = false,
        Callback = function(p291)
            getgenv().AutoCollectEggs = p291

            print('[AutoCollectEggs] Toggled:', p291)

            while getgenv().AutoCollectEggs do
                print('\n[AutoCollectEggs] --- New Cycle ---')

                local v292, v293, v294 = ipairs(u116(_UserId))

                while true do
                    local v295

                    v294, v295 = v292(v293, v294)

                    if v294 == nil then
                        break
                    end

                    print('[AutoCollectEggs] Found ready egg:', v295.Name)

                    local _RootPart2 = v295:FindFirstChild('RootPart')

                    if _RootPart2 then
                        local _ProximityPrompt = _RootPart2:FindFirstChildOfClass('ProximityPrompt')

                        if _ProximityPrompt then
                            _ProximityPrompt.MaxActivationDistance = 1000

                            local u298 = _ProximityPrompt.HoldDuration or 0

                            print('[AutoCollectEggs] Egg:', v295.Name, '| HoldDuration:', u298)

                            if typeof(fireproximityprompt) ~= 'function' then
                                if pcall(function()
                                    _ProximityPrompt:InputHoldBegin()
                                    task.wait(u298 > 0 and u298 or 0.15)
                                    _ProximityPrompt:InputHoldEnd()
                                end) then
                                    print('[AutoCollectEggs] >> Claimed egg via InputHold:', v295.Name)
                                else
                                    print('[AutoCollectEggs] Failed to interact with egg:', v295.Name)
                                end
                            else
                                if not pcall(function()
                                    fireproximityprompt(_ProximityPrompt, u298)
                                end) then
                                    pcall(function()
                                        fireproximityprompt(_ProximityPrompt)
                                    end)
                                end

                                print('[AutoCollectEggs] >> Claimed egg via fireproximityprompt:', v295.Name)
                            end
                        else
                            print('[AutoCollectEggs] No ProximityPrompt found in egg:', v295.Name)
                        end
                    else
                        print('[AutoCollectEggs] No RootPart for egg:', v295.Name)
                    end
                end

                print('[AutoCollectEggs] --- Cycle End ---\n')
                task.wait(getgenv().AutoEggDelay or 1)
            end

            print('[AutoCollectEggs] Stopped')
        end,
    })
    v42.Farm:Toggle({
        Title = 'Auto Buy Next Conveyor',
        Desc = 'Auto Buys Next Conveyor Tier For you!',
        Icon = 'check',
        Type = 'Checkbox',
        Default = false,
        Callback = function(p299)
            getgenv().AutoConveyorTier = p299

            print('Auto Buy Conveyor Tier toggled:', p299)

            while getgenv().AutoConveyorTier do
                local v300 = u208()

                if #v300 <= 0 then
                    print('[AutoConveyor] No next conveyor tiers available.')
                else
                    local v301 = v300[1]

                    print('[AutoConveyor] Next available tier:', v301)

                    local v302 = u211(v301)

                    print('[AutoConveyor] Price for tier', v301, '=', tostring(v302))

                    local v303 = u214(_LocalPlayer2)

                    print('[AutoConveyor] Player cash =', tostring(v303))

                    if v302 <= v303 then
                        print('[AutoConveyor] Buying tier', v301, 'for', tostring(v302))
                        game:GetService('ReplicatedStorage'):WaitForChild('Remote'):WaitForChild('ConveyorRE'):FireServer(unpack({
                            'Upgrade',
                            v301,
                        }))
                        print('[AutoConveyor] >> Purchase fired for tier', v301)
                    else
                        print('[AutoConveyor] Not enough money for tier', v301, '(Need:', tostring(v302), '| Have:', tostring(v303), ')')
                    end
                end

                task.wait(1)
            end

            print('[AutoConveyor] Stopped')
        end,
    })
    v42.Farm:Toggle({
        Title = 'Auto Collect Money',
        Desc = 'Auto Collects Money For you!',
        Icon = 'check',
        Type = 'Checkbox',
        Default = false,
        Callback = function(p304)
            getgenv().AutoCollect = p304

            print('AutoCollect toggled:', p304)

            if p304 then
                task.spawn(function()
                    while getgenv().AutoCollect do
                        local _UserId3 = game.Players.LocalPlayer.UserId
                        local v306, v307, v308 = ipairs(u68(_UserId3))

                        while true do
                            local v309

                            v308, v309 = v306(v307, v308)

                            if v308 == nil then
                                break
                            end

                            local v310 = v309['GUI/IdleGUI'] and v309['GUI/IdleGUI'].CashF

                            if v310 then
                                v310 = v309['GUI/IdleGUI'].CashF:FindFirstChild('TXT')
                            end
                            if v310 then
                                local _Text2 = v310.Text
                                local v312 = tonumber((_Text2:gsub('%D', '')))

                                if v312 and 0 < v312 then
                                    workspace:WaitForChild('Pets'):WaitForChild(v309.Name):WaitForChild('RE'):FireServer(unpack({
                                        'Claim',
                                    }))
                                    print(('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Claimed %s cash from %s'):format(v312, v309.Name))
                                end
                            end
                        end

                        task.wait(2.5)
                    end

                    print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} AutoCollect stopped')
                end)
            end
        end,
    })
    v42.Farm:Toggle({
        Title = 'Auto Spin Lottery',
        Desc = 'Auto Spins lotter For you!',
        Icon = 'check',
        Type = 'Checkbox',
        Default = false,
        Callback = function(p313)
            getgenv().AutoLottery = p313

            print('AutoLottery toggled:', p313)

            while getgenv().AutoLottery do
                if u198() >= 0 then
                    game:GetService('ReplicatedStorage'):WaitForChild('Remote'):WaitForChild('LotteryRE'):FireServer(unpack({
                        {
                            event = 'lottery',
                            count = 1,
                        },
                    }))
                end

                task.wait(1)
            end

            print('AutoSell stopped')
        end,
    })

    local v314, v315, v316 = ipairs(u219)
    local u317 = u233
    local u318 = _ReplicatedStorage
    local u319 = _Workspace
    local u320 = {}

    while true do
        local v321

        v316, v321 = v314(v315, v316)

        if v316 == nil then
            break
        end

        u320[v321] = false
    end

    local function u329(p322)
        local _RootPart3 = p322:FindFirstChild('RootPart')

        if _RootPart3 then
            _RootPart3 = _RootPart3:GetAttribute('Type') or _RootPart3:GetAttribute('EggType')
        end

        local v324 = _RootPart3 or (p322:GetAttribute('Type') or p322:GetAttribute('EggType'))

        if not v324 then
            local v325, v326, v327 = ipairs(p322:GetChildren())

            while true do
                local v328

                v327, v328 = v325(v326, v327)

                if v327 == nil then
                    break
                end
                if v328:IsA('StringValue') and (v328.Name == 'Type' or v328.Name == 'EggType') then
                    v324 = v328.Value

                    break
                end
            end
        end

        return v324
    end

    v42.Eggs:Dropdown({
        Title = 'Select Eggs',
        Values = u219,
        Multi = true,
        Callback = function(p330)
            local v331, v332, v333 = ipairs(u219)

            while true do
                local v334

                v333, v334 = v331(v332, v333)

                if v333 == nil then
                    break
                end

                u320[v334] = false
            end

            local v335, v336, v337 = ipairs(p330)

            while true do
                local v338

                v337, v338 = v335(v336, v337)

                if v337 == nil then
                    break
                end

                u320[v338] = true
            end
        end,
    })
    v42.Eggs:Toggle({
        Title = 'Auto Buy Eggs',
        Desc = 'Auto Buy Eggs!',
        Icon = 'check',
        Type = 'Checkbox',
        Default = false,
        Callback = function(p339)
            getgenv().AutoBuyEggEnabled = p339

            if p339 then
                spawn(function()
                    while true do
                        if not getgenv().AutoBuyEggEnabled then
                            return
                        end

                        task.wait(0.15 + math.random(0, 300) / 1000)

                        local v340, v341, v342 = pairs(u320)
                        local v343 = false

                        while true do
                            local v344

                            v342, v344 = v340(v341, v342)

                            if v342 == nil then
                                break
                            end
                            if v344 then
                                v343 = true

                                break
                            end
                        end

                        if v343 then
                            local _Art2 = u319:FindFirstChild('Art')

                            if _Art2 then
                                local v346, u347 = pcall(function()
                                    return u318:WaitForChild('Remote', 9000000000):WaitForChild('CharacterRE', 9000000000)
                                end)

                                if v346 and u347 then
                                    local v348, v349, v350 = ipairs(_Art2:GetChildren())

                                    while true do
                                        local v351

                                        v350, v351 = v348(v349, v350)

                                        if v350 == nil then
                                            break
                                        end
                                        if v351.Name:match('^Island_%d+$') then
                                            local _ENV2 = v351:FindFirstChild('ENV')

                                            if _ENV2 then
                                                local _Conveyor = _ENV2:FindFirstChild('Conveyor')

                                                if _Conveyor then
                                                    local v354, v355, v356 = ipairs(_Conveyor:GetChildren())

                                                    while true do
                                                        local v357

                                                        v356, v357 = v354(v355, v356)

                                                        if v356 == nil then
                                                            break
                                                        end
                                                        if v357.Name:match('^Conveyor%d+$') then
                                                            local _Belt = v357:FindFirstChild('Belt')

                                                            if _Belt then
                                                                local v359, v360, v361 = ipairs(_Belt:GetChildren())
                                                                local v362 = 50
                                                                local v363 = 0

                                                                while true do
                                                                    local v364

                                                                    v361, v364 = v359(v360, v361)

                                                                    if v361 == nil or v362 <= v363 then
                                                                        break
                                                                    end

                                                                    local v365 = u329(v364)

                                                                    if v365 and u320[v365] then
                                                                        local _RootPart4 = v364:FindFirstChild('RootPart')
                                                                        local u367 = _RootPart4 and _RootPart4:GetAttribute('UID') or (v364:GetAttribute('UID') or tostring(v364.Name))

                                                                        pcall(function()
                                                                            u347:FireServer('BuyEgg', u367)
                                                                        end)
                                                                    end

                                                                    v363 = v363 + 1
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                else
                                    task.wait(1)
                                end
                            else
                                task.wait(1)
                            end
                        else
                            task.wait(1)
                        end
                    end
                end)
            end
        end,
    })
    v42.Fish:Dropdown({
        Title = 'Select Fish Bait',
        Desc = 'Select the fish bait you want to buy',
        Values = {
            'Cheese Bait',
            'Fly Bait',
            'Fish Bait',
        },
        Value = 'Cheese Bait',
        Multi = false,
        AllowNone = false,
        Callback = function(p368)
            getgenv().SelectedFishBait = p368

            print('[AutoBuy] Selected bait:', p368)

            if getgenv().AutoBuyFishBait then
                u238()
            end
        end,
    })
    v42.Fish:Toggle({
        Title = 'Auto Buy Fish Bait',
        Desc = 'Auto buys fishbait if you have enough money',
        Icon = 'check',
        Type = 'Checkbox',
        Value = false,
        Callback = function(p369)
            getgenv().AutoBuyFishBait = p369

            print('[AutoBuy] Auto-buy toggled:', p369)

            if p369 then
                u238()
            else
                if u317 then
                    task.cancel(u317)

                    u317 = nil
                end

                print('[AutoBuy] Stopped auto-buy loop')
            end
        end,
    })
    v42.Misc:Slider({
        Title = 'WalkSpeed',
        Desc = 'Adjust your walking speed',
        Step = 1,
        Value = {
            Min = 16,
            Max = 200,
            Default = 16,
        },
        Callback = function(p370)
            local _Character = LocalPlayer.Character

            if _Character and _Character:FindFirstChildOfClass('Humanoid') then
                _Character:FindFirstChildOfClass('Humanoid').WalkSpeed = p370

                print('[Misc] WalkSpeed set to:', p370)
            end
        end,
    })
    v42.Misc:Slider({
        Title = 'Jump Power',
        Desc = 'Adjust your jump power',
        Step = 1,
        Value = {
            Min = 50,
            Max = 500,
            Default = 50,
        },
        Callback = function(p372)
            local _Character2 = LocalPlayer.Character

            if _Character2 and _Character2:FindFirstChildOfClass('Humanoid') then
                _Character2:FindFirstChildOfClass('Humanoid').JumpPower = p372

                print('[Misc] JumpPower set to:', p372)
            end
        end,
    })
    v42.Misc:Toggle({
        Title = 'NoClip',
        Desc = 'No Clip makes you like a ghost',
        Icon = 'ghost',
        Type = 'Checkbox',
        Value = false,
        Callback = function(p374)
            getgenv().NoClipEnabled = p374

            print('[Misc] NoClip:', p374)

            if p374 then
                task.spawn(function()
                    while getgenv().NoClipEnabled do
                        local _Character3 = LocalPlayer.Character

                        if _Character3 then
                            local v376, v377, v378 = ipairs(_Character3:GetDescendants())

                            while true do
                                local v379

                                v378, v379 = v376(v377, v378)

                                if v378 == nil then
                                    break
                                end
                                if v379:IsA('BasePart') and v379.CanCollide then
                                    v379.CanCollide = false
                                end
                            end
                        end

                        task.wait(0.1)
                    end
                end)
            else
                local _Character4 = LocalPlayer.Character

                if _Character4 then
                    local v381, v382, v383 = ipairs(_Character4:GetDescendants())

                    while true do
                        local v384

                        v383, v384 = v381(v382, v383)

                        if v383 == nil then
                            break
                        end
                        if v384:IsA('BasePart') then
                            v384.CanCollide = true
                        end
                    end
                end
            end
        end,
    })
    v42.Misc:Slider({
        Title = 'Fly Speed',
        Desc = 'Adjust fly movement speed',
        Step = 1,
        Value = {
            Min = 10,
            Max = 300,
            Default = 50,
        },
        Callback = function(p385)
            getgenv().FlySpeed = p385

            print('[Misc] Fly speed set to:', p385)
        end,
    })
    v42.Misc:Toggle({
        Title = 'Fly',
        Desc = 'Enable or disable fly mode (WASD + Space/LCtrl)',
        Icon = 'feather',
        Type = 'Checkbox',
        Value = false,
        Callback = function(p386)
            getgenv().FlyEnabled = p386

            print('[Misc] Fly:', p386)

            local u387 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
            local _HumanoidRootPart = u387:WaitForChild('HumanoidRootPart')

            if p386 then
                local _BodyGyro = Instance.new('BodyGyro')

                _BodyGyro.P = 90000
                _BodyGyro.MaxTorque = Vector3.new(90000, 90000, 90000)
                _BodyGyro.CFrame = _HumanoidRootPart.CFrame
                _BodyGyro.Parent = _HumanoidRootPart

                local _BodyVelocity = Instance.new('BodyVelocity')

                _BodyVelocity.Velocity = Vector3.zero
                _BodyVelocity.MaxForce = Vector3.new(90000, 90000, 90000)
                _BodyVelocity.Parent = _HumanoidRootPart

                local u391 = nil
                local u392 = false
                local u393 = false
                local u394, u395, u396

                if UserInputService.TouchEnabled then
                    u394 = UserInputService.TouchStarted:Connect(function(p397)
                        if p397.UserInputType == Enum.UserInputType.Touch then
                            u391 = p397.Position
                        end
                    end)
                    u395 = UserInputService.TouchEnded:Connect(function(p398)
                        if p398.UserInputType == Enum.UserInputType.Touch then
                            u391 = nil
                            u392 = false
                            u393 = false
                        end
                    end)
                    u396 = UserInputService.TouchMoved:Connect(function(p399)
                        if p399.UserInputType == Enum.UserInputType.Touch and u391 then
                            local _ = p399.Position - u391
                        end
                    end)

                    local _ScreenGui = Instance.new('ScreenGui')

                    _ScreenGui.Name = 'FlyMobileControls'
                    _ScreenGui.Parent = LocalPlayer:WaitForChild('PlayerGui')

                    local _TextButton = Instance.new('TextButton')

                    _TextButton.Size = UDim2.new(0, 80, 0, 80)
                    _TextButton.Position = UDim2.new(1, -100, 1, -180)
                    _TextButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
                    _TextButton.Text = '\u{2191}'
                    _TextButton.TextSize = 20
                    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextButton.Parent = _ScreenGui

                    _TextButton.MouseButton1Down:Connect(function()
                        u392 = true
                    end)
                    _TextButton.MouseButton1Up:Connect(function()
                        u392 = false
                    end)
                    _TextButton.MouseLeave:Connect(function()
                        u392 = false
                    end)

                    local _TextButton2 = Instance.new('TextButton')

                    _TextButton2.Size = UDim2.new(0, 80, 0, 80)
                    _TextButton2.Position = UDim2.new(1, -100, 1, -90)
                    _TextButton2.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
                    _TextButton2.Text = '\u{2193}'
                    _TextButton2.TextSize = 20
                    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextButton2.Parent = _ScreenGui

                    _TextButton2.MouseButton1Down:Connect(function()
                        u393 = true
                    end)
                    _TextButton2.MouseButton1Up:Connect(function()
                        u393 = false
                    end)
                    _TextButton2.MouseLeave:Connect(function()
                        u393 = false
                    end)

                    getgenv().FlyMobileUI = _ScreenGui
                else
                    u395 = nil
                    u396 = nil
                    u394 = nil
                end

                task.spawn(function()
                    while getgenv().FlyEnabled and (u387 and _HumanoidRootPart) do
                        local _zero = Vector3.zero

                        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                            _zero = _zero + workspace.CurrentCamera.CFrame.LookVector
                        end
                        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                            _zero = _zero - workspace.CurrentCamera.CFrame.LookVector
                        end
                        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                            _zero = _zero - workspace.CurrentCamera.CFrame.RightVector
                        end
                        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                            _zero = _zero + workspace.CurrentCamera.CFrame.RightVector
                        end
                        if UserInputService:IsKeyDown(Enum.KeyCode.Space) or u392 then
                            _zero = _zero + Vector3.new(0, 1, 0)
                        end
                        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or u393 then
                            _zero = _zero - Vector3.new(0, 1, 0)
                        end
                        if u391 then
                            local v404 = UserInputService:GetMouseLocation() - u391

                            if v404.Magnitude > 20 then
                                local _CurrentCamera = workspace.CurrentCamera
                                local _RightVector = _CurrentCamera.CFrame.RightVector
                                local _LookVector = _CurrentCamera.CFrame.LookVector
                                local v408 = v404 / v404.Magnitude
                                local _X = v408.X
                                local _Y = v408.Y

                                _zero = _zero + _RightVector * _X * 0.5 + _LookVector * _Y * 0.5
                            end
                        end
                        if _zero.Magnitude > 0 then
                            _zero = _zero.Unit
                        end

                        _BodyGyro.CFrame = workspace.CurrentCamera.CFrame
                        _BodyVelocity.Velocity = _zero * getgenv().FlySpeed

                        task.wait(0.016)
                    end

                    if _BodyGyro then
                        _BodyGyro:Destroy()
                    end
                    if _BodyVelocity then
                        _BodyVelocity:Destroy()
                    end
                    if u394 then
                        u394:Disconnect()
                    end
                    if u395 then
                        u395:Disconnect()
                    end
                    if u396 then
                        u396:Disconnect()
                    end
                    if getgenv().FlyMobileUI then
                        getgenv().FlyMobileUI:Destroy()

                        getgenv().FlyMobileUI = nil
                    end
                end)
            else
                local _BodyGyro2 = _HumanoidRootPart:FindFirstChildOfClass('BodyGyro')
                local _BodyVelocity2 = _HumanoidRootPart:FindFirstChildOfClass('BodyVelocity')

                if _BodyGyro2 then
                    _BodyGyro2:Destroy()
                end
                if _BodyVelocity2 then
                    _BodyVelocity2:Destroy()
                end
                if getgenv().FlyMobileUI then
                    getgenv().FlyMobileUI:Destroy()

                    getgenv().FlyMobileUI = nil
                end
            end
        end,
    })

    local u413 = 'MFg2Tu7NB9'
    local v414 = 'https://discord.com/api/v10/invites/' .. u413 .. '?with_counts=true&with_expiration=true'
    local v415 = game:GetService('HttpService'):JSONDecode(v31.Creator.Request({
        Url = v414,
        Method = 'GET',
        Headers = {
            ['User-Agent'] = 'WindUI/Example',
            Accept = 'application/json',
        },
    }).Body)

    if v415 and v415.guild then
        v33:Section({
            Title = 'Join our Discord server!',
            TextSize = 20,
        })
        v33:Paragraph({
            Title = tostring(v415.guild.name),
            Desc = tostring(v415.guild.description),
            Image = 'https://cdn.discordapp.com/icons/' .. v415.guild.id .. '/' .. v415.guild.icon .. '.png?size=1024',
            Thumbnail = 'https://cdn.discordapp.com/banners/1300692552005189632/35981388401406a4b7dffd6f447a64c4.png?size=512',
            ImageSize = 48,
            Buttons = {
                {
                    Title = 'Copy link',
                    Icon = 'link',
                    Callback = function()
                        setclipboard('https://discord.gg/' .. u413)
                    end,
                },
            },
        })
    end
end

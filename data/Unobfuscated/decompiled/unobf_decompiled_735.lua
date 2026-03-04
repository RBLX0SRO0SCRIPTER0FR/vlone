
if game.PlaceId == 18645473062 then
    wait(1)

    local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local v2 = u1:CreateWindow({
        Name = 'Cultivation Simulator Script V1.5',
        LoadingTitle = 'Rayfield Interface Suite',
        LoadingSubtitle = 'By NTH',
        ConfigurationSaving = {
            Enabled = true,
            FolderName = nil,
            FileName = 'NTH Hub',
        },
    })
    local _WalkSpeed = game:GetService('Players').LocalPlayer.Character.Humanoid.WalkSpeed
    local v4, v5, v6 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.GUI:GetDescendants())
    local u7 = nil
    local u8 = 50
    local u9 = 0
    local u10 = nil
    local u11 = nil
    local u12 = 1
    local u13 = nil
    local u14 = 50
    local u15 = 10
    local u16 = nil
    local u17 = nil
    local u18 = nil
    local u19 = 2.5
    local u20 = nil
    local u21 = nil
    local u22 = 1
    local u23 = nil
    local u24 = 0
    local u25 = nil
    local u26 = nil
    local u27 = nil
    local u28 = 1
    local u29 = 10
    local u30 = 1
    local u31 = nil

    while true do
        local v32, v33 = v4(v5, v6)

        if v32 == nil then
            break
        end

        v6 = v32

        if v33.Name == '\u{fffd}\u{fffd}\u{5361}\u{4fe1}\u{606f}' then
            u16 = v33
        end
    end

    local v34, v35, v36 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

    while true do
        local v37, v38 = v34(v35, v36)

        if v37 == nil then
            break
        end

        v36 = v37

        if v38.Name == '\u{fffd}\u{fffd}\u{5361}' then
            local v39, v40, v41 = pairs(v38:GetDescendants())

            while true do
                local v42

                v41, v42 = v39(v40, v41)

                if v41 == nil then
                    break
                end
                if v42.Name == '\u{fffd}\u{fffd}\u{5165}\u{4e16}\u{754c}\u{5173}\u{5361}' then
                    u25 = v42
                end
            end
        end
    end

    local v43, v44, v45 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())
    local u46 = nil
    local u47 = nil

    while true do
        local v48, v49 = v43(v44, v45)

        if v48 == nil then
            break
        end

        v45 = v48

        if v49.Name == '\u{fffd}\u{fffd}\u{5907}' then
            local v50, v51, v52 = pairs(v49:GetDescendants())

            while true do
                local v53

                v52, v53 = v50(v51, v52)

                if v52 == nil then
                    break
                end
                if v53.Name == '\u{fffd}\u{fffd}\u{91cf}\u{51fa}\u{552e}\u{88c5}\u{5907}' then
                    local v54, v55, v56 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.GUI:GetDescendants())

                    while true do
                        local v57

                        v56, v57 = v54(v55, v56)

                        if v56 == nil then
                            break
                        end
                        if v57.Name == '\u{fffd}\u{fffd}\u{5907}' then
                            local v58, v59, v60 = pairs(v57:GetDescendants())

                            while true do
                                local v61

                                v60, v61 = v58(v59, v60)

                                if v60 == nil then
                                    break
                                end
                                if v61.Name == '\u{fffd}\u{fffd}\u{672c}' then
                                    local _ = v61.Text
                                    local v62, v63, v64 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

                                    while true do
                                        local v65

                                        v64, v65 = v62(v63, v64)

                                        if v64 == nil then
                                            break
                                        end
                                        if v65.Name == '\u{fffd}\u{fffd}\u{5668}' then
                                            local v66, v67, v68 = pairs(v65:GetDescendants())

                                            while true do
                                                local v69

                                                v68, v69 = v66(v67, v68)

                                                if v68 == nil then
                                                    break
                                                end
                                                if v69.Name == '\u{fffd}\u{fffd}\u{4f5c}' then
                                                    u47 = v69
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end

                    u46 = v53
                end
            end
        end
    end

    local v70, v71, v72 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.GUI:GetDescendants())
    local u73 = nil

    while true do
        local v74

        v72, v74 = v70(v71, v72)

        if v72 == nil then
            break
        end
        if v74.Name == '\u{fffd}\u{fffd}\u{54c1}\u{8be6}\u{60c5}' then
            u73 = v74
        end
    end

    local v75, v76, v77 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())
    local u78 = nil

    while true do
        local v79

        v77, v79 = v75(v76, v77)

        if v77 == nil then
            break
        end
        if v79.Name == '\u{fffd}\u{fffd}\u{4e39}' then
            local v80, v81, v82 = pairs(v79:GetDescendants())

            while true do
                local v83

                v82, v83 = v80(v81, v82)

                if v82 == nil then
                    break
                end
                if v83.Name == '\u{fffd}\u{fffd}\u{4f5c}' then
                    u78 = v83
                end
            end
        end
    end

    local v84, v85, v86 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())
    local u87 = nil

    while true do
        local v88

        v86, v88 = v84(v85, v86)

        if v86 == nil then
            break
        end
        if v88.Name == '\u{fffd}\u{fffd}\u{6536}\u{5168}\u{90e8}' then
            u87 = v88
        end
    end

    local _FarmI = v2:CreateTab('Farm I', 7733661326)
    local _FarmII = v2:CreateTab('Farm II', 7733661326)
    local _FarmIII = v2:CreateTab('Farm III', 7733661326)
    local _GUI = v2:CreateTab('GUI', 7733661326)
    local _Other = v2:CreateTab('Other', 7743876054)
    local _UpdateLog = v2:CreateTab('Update Log', 7743878358)

    _UpdateLog:CreateLabel('Update V1.5')
    _UpdateLog:CreateLabel('New Lib!')
    _FarmI:CreateLabel('Setting Kill Aura Farm')
    _FarmI:CreateSlider({
        Name = 'World Farm',
        Range = {1, 20},
        Increment = 1,
        Suffix = 'Worlds',
        CurrentValue = 1,
        Callback = function(p95)
            u30 = p95
        end,
    })
    _FarmI:CreateSlider({
        Name = 'Speed Kill Aura',
        Range = {1, 50},
        Increment = 1,
        Suffix = 'Speeds',
        CurrentValue = 10,
        Callback = function(p96)
            u15 = p96
        end,
    })
    _FarmI:CreateSlider({
        Name = 'Height Kill Aura',
        Range = {0, 250},
        Increment = 1,
        Suffix = 'Meters',
        CurrentValue = 50,
        Callback = function(p97)
            u8 = p97
        end,
    })
    _FarmI:CreateDropdown({
        Name = 'World Mode',
        Options = {
            'Easy',
            'Normal',
            'Hard',
        },
        CurrentOption = {
            'Easy',
        },
        MultipleOptions = false,
        Callback = function(p98)
            if p98[1] == 'Easy' then
                u9 = 0
            end
            if p98[1] == 'Normal' then
                u9 = 20
            end
            if p98[1] == 'Hard' then
                u9 = 40
            end
        end,
    })
    _FarmI:CreateButton({
        Name = 'Join World',
        Callback = function()
            local v99, v100, v101 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v102

                v101, v102 = v99(v100, v101)

                if v101 == nil then
                    break
                end
                if v102.Name == '\u{fffd}\u{fffd}\u{5361}' then
                    local v103, v104, v105 = pairs(v102:GetDescendants())

                    while true do
                        local v106

                        v105, v106 = v103(v104, v105)

                        if v105 == nil then
                            break
                        end
                        if v106.Name == '\u{fffd}\u{fffd}\u{5165}\u{4e16}\u{754c}\u{5173}\u{5361}' then
                            v106:FireServer(u30 + u9)
                        end
                    end
                end
            end
        end,
    })
    _FarmI:CreateLabel('Farm')
    _FarmI:CreateToggle({
        Name = 'Kill Aura',
        CurrentValue = false,
        Callback = function(p107)
            local v108, v109, v110 = pairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v111

                v110, v111 = v108(v109, v110)

                if v110 == nil then
                    break
                end
                if v111.Name == '\u{fffd}\u{fffd}\u{754c}' .. u30 then
                    local v112, v113, v114 = pairs(v111:GetDescendants())

                    while true do
                        local v115

                        v114, v115 = v112(v113, v114)

                        if v114 == nil then
                            break
                        end
                        if v115.Name == '\u{fffd}\u{fffd}\u{9762}' then
                            u31 = v115
                        end
                    end
                end
            end

            u20 = p107
        end,
    })
    _FarmI:CreateToggle({
        Name = 'Infinite Magnet',
        CurrentValue = false,
        Callback = function(p116)
            local v117, v118, v119 = pairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v120

                v119, v120 = v117(v118, v119)

                if v119 == nil then
                    break
                end
                if v120.Name ~= '\u{fffd}\u{fffd}\u{52b1}\u{90e8}\u{4ef6}' then
                    if v120.Name == '\u{fffd}\u{fffd}\u{77f3}' then
                        u17 = v120
                    end
                else
                    u21 = v120
                end
            end

            u18 = p116
        end,
    })
    _FarmI:CreateToggle({
        Name = 'Auto World',
        CurrentValue = false,
        Callback = function(p121)
            u13 = p121
        end,
    })
    _FarmII:CreateLabel('Setting Auto')
    _FarmII:CreateSlider({
        Name = 'Delay Auto (For V1)',
        Range = {0.1, 10},
        Increment = 5,
        Suffix = 'Seconds',
        CurrentValue = 0.1,
        Callback = function(p122)
            u19 = p122
        end,
    })
    _FarmII:CreateSlider({
        Name = 'Repeat Until (For V1)',
        Range = {1, 500},
        Increment = 1,
        Suffix = 'Times',
        CurrentValue = 10,
        Callback = function(p123)
            u29 = p123
        end,
    })
    _FarmII:CreateSlider({
        Name = 'Limits Auto (For Auto Craft V2)',
        Range = {1, 250},
        Increment = 1,
        Suffix = 'Limits',
        CurrentValue = 50,
        Callback = function(p124)
            u14 = p124
        end,
    })
    _FarmII:CreateSlider({
        Name = 'Auto Craft Per Times (For Auto Craft)',
        Range = {1, 4},
        Increment = 1,
        Suffix = 'Times',
        CurrentValue = 1,
        Callback = function(p125)
            u22 = p125
        end,
    })
    _FarmII:CreateLabel('Farm V1')
    _FarmII:CreateButton({
        Name = 'Auto Craft',
        Callback = function()
            local v126, v127, v128 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v129

                v128, v129 = v126(v127, v128)

                if v128 == nil then
                    break
                end
                if v129.Name == '\u{fffd}\u{fffd}\u{5907}' then
                    local v130, v131, v132 = pairs(v129:GetDescendants())

                    while true do
                        local v133

                        v132, v133 = v130(v131, v132)

                        if v132 == nil then
                            break
                        end
                        if v133.Name == '\u{fffd}\u{fffd}\u{91cf}\u{51fa}\u{552e}\u{88c5}\u{5907}' then
                            local v134, v135, v136 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

                            while true do
                                local v137

                                v136, v137 = v134(v135, v136)

                                if v136 == nil then
                                    break
                                end
                                if v137.Name == '\u{fffd}\u{fffd}\u{5668}' then
                                    local v138, v139, v140 = pairs(v137:GetDescendants())

                                    while true do
                                        local v141

                                        v140, v141 = v138(v139, v140)

                                        if v140 == nil then
                                            break
                                        end
                                        if v141.Name == '\u{fffd}\u{fffd}\u{4f5c}' then
                                            for _ = 1, u29 do
                                                v141:FireServer(u22)

                                                if u10 == true then
                                                    v133:FireServer()
                                                end

                                                wait(u19)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end,
    })
    _FarmII:CreateButton({
        Name = 'Auto Elixir Furnace',
        Callback = function()
            local v142, v143, v144 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v145

                v144, v145 = v142(v143, v144)

                if v144 == nil then
                    break
                end
                if v145.Name == '\u{fffd}\u{fffd}\u{4e39}' then
                    local v146, v147, v148 = pairs(v145:GetDescendants())

                    while true do
                        local v149

                        v148, v149 = v146(v147, v148)

                        if v148 == nil then
                            break
                        end
                        if v149.Name == '\u{fffd}\u{fffd}\u{4f5c}' then
                            for _ = 1, u29 do
                                v149:FireServer()
                                wait(u19)
                            end
                        end
                    end
                end
            end
        end,
    })
    _FarmII:CreateButton({
        Name = 'Auto Harvest',
        Callback = function()
            local v150, v151, v152 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v153

                v152, v153 = v150(v151, v152)

                if v152 == nil then
                    break
                end
                if v153.Name == '\u{fffd}\u{fffd}\u{7530}' then
                    local v154, v155, v156 = pairs(v153:GetDescendants())

                    while true do
                        local v157

                        v156, v157 = v154(v155, v156)

                        if v156 == nil then
                            break
                        end
                        if v157.Name == '\u{fffd}\u{fffd}\u{96c6}' then
                            v157:FireServer(1)
                            v157:FireServer(2)
                            v157:FireServer(3)
                            v157:FireServer(4)
                            v157:FireServer(5)
                        end
                    end
                end
            end
        end,
    })
    _FarmII:CreateLabel('Farm V2')
    _FarmII:CreateToggle({
        Name = 'Auto Craft',
        CurrentValue = false,
        Callback = function(p158)
            u7 = p158
        end,
    })
    _FarmII:CreateToggle({
        Name = 'Auto Elixir Furnace',
        CurrentValue = false,
        Callback = function(p159)
            u23 = p159
        end,
    })
    _FarmII:CreateLabel('Other')
    _FarmII:CreateToggle({
        Name = 'Auto Hide Complete Craft GUI',
        CurrentValue = false,
        Callback = function(p160)
            u26 = p160
        end,
    })
    _FarmII:CreateToggle({
        Name = 'Auto Sell All(Setup Sell All In Game)(Run Per Craft)',
        CurrentValue = false,
        Callback = function(p161)
            u10 = p161
        end,
    })
    _FarmII:CreateToggle({
        Name = 'Auto Absorb Elixir',
        CurrentValue = false,
        Callback = function(p162)
            atael = p162
        end,
    })
    _FarmIII:CreateLabel('Kill Aura Event')
    _FarmIII:CreateToggle({
        Name = 'Kill Aura',
        CurrentValue = false,
        Callback = function(p163)
            local v164, v165, v166 = pairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v167

                v166, v167 = v164(v165, v166)

                if v166 == nil then
                    break
                end
                if v167.Name == '\u{fffd}\u{fffd}\u{5723}\u{8282}\u{526f}\u{672c}' then
                    local v168, v169, v170 = pairs(v167:GetDescendants())

                    while true do
                        local v171

                        v170, v171 = v168(v169, v170)

                        if v170 == nil then
                            break
                        end
                        if v171.Name == '\u{fffd}\u{fffd}\u{9762}' then
                            u27 = v171
                        end
                    end
                end
            end

            u11 = p163
        end,
    })
    _GUI:CreateLabel('Setting Resources')
    _GUI:CreateButton({
        Name = 'Show All Resources',
        Callback = function()
            local v172, v173, v174 = pairs(game:GetService('Players').LocalPlayer.PlayerGui:GetDescendants())

            while true do
                local v175

                v174, v175 = v172(v173, v174)

                if v174 == nil then
                    break
                end
                if v175.Name ~= '\u{fffd}\u{fffd}\u{77f3}' then
                    if v175.Name ~= '\u{fffd}\u{fffd}\u{7ea7}' then
                        if v175.Name ~= '\u{fffd}\u{fffd}\u{52a8}\u{7269}\u{54c1}' then
                            if v175.Name ~= '\u{fffd}\u{fffd}\u{5e01}' then
                                if v175.Name ~= '\u{fffd}\u{fffd}\u{77f3}\u{7c89}\u{672b}' then
                                    if v175.Name ~= '\u{fffd}\u{fffd}\u{5b9d}\u{62bd}\u{5956}\u{5238}' then
                                        if v175.Name ~= '\u{fffd}\u{fffd}\u{80fd}\u{62bd}\u{5956}\u{5238}' then
                                            if v175.Name ~= '\u{fffd}\u{fffd}\u{77f3}' then
                                                if v175.Name == '\u{fffd}\u{fffd}\u{836f}' then
                                                    v175.Visible = true
                                                end
                                            else
                                                v175.Visible = true
                                            end
                                        else
                                            v175.Visible = true
                                        end
                                    else
                                        v175.Visible = true
                                    end
                                else
                                    v175.Visible = true
                                end
                            else
                                v175.Visible = true
                            end
                        else
                            v175.Visible = true
                        end
                    else
                        v175.Visible = true
                    end
                else
                    v175.Visible = true
                end
            end
        end,
    })
    _GUI:CreateButton({
        Name = 'Hide All Resources',
        Callback = function()
            local v176, v177, v178 = pairs(game:GetService('Players').LocalPlayer.PlayerGui:GetDescendants())

            while true do
                local v179

                v178, v179 = v176(v177, v178)

                if v178 == nil then
                    break
                end
                if v179.Name ~= '\u{fffd}\u{fffd}\u{77f3}' then
                    if v179.Name ~= '\u{fffd}\u{fffd}\u{7ea7}' then
                        if v179.Name ~= '\u{fffd}\u{fffd}\u{52a8}\u{7269}\u{54c1}' then
                            if v179.Name ~= '\u{fffd}\u{fffd}\u{5e01}' then
                                if v179.Name ~= '\u{fffd}\u{fffd}\u{77f3}\u{7c89}\u{672b}' then
                                    if v179.Name ~= '\u{fffd}\u{fffd}\u{5b9d}\u{62bd}\u{5956}\u{5238}' then
                                        if v179.Name ~= '\u{fffd}\u{fffd}\u{80fd}\u{62bd}\u{5956}\u{5238}' then
                                            if v179.Name ~= '\u{fffd}\u{fffd}\u{77f3}' then
                                                if v179.Name == '\u{fffd}\u{fffd}\u{836f}' then
                                                    v179.Visible = false
                                                end
                                            else
                                                v179.Visible = false
                                            end
                                        else
                                            v179.Visible = false
                                        end
                                    else
                                        v179.Visible = false
                                    end
                                else
                                    v179.Visible = false
                                end
                            else
                                v179.Visible = true
                            end
                        else
                            v179.Visible = false
                        end
                    else
                        v179.Visible = true
                    end
                else
                    v179.Visible = true
                end
            end
        end,
    })
    _GUI:CreateLabel('Setting Other GUI')
    _GUI:CreateButton({
        Name = 'Update GUI',
        Callback = function()
            local v180, v181, v182 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v183

                v182, v183 = v180(v181, v182)

                if v182 == nil then
                    break
                end
                if v183.Name == '\u{fffd}\u{fffd}\u{5f00}\u{7248}\u{672c}\u{4ecb}\u{7ecd}' then
                    v183:Fire()
                end
            end
        end,
    })
    _GUI:CreateButton({
        Name = 'World Map GUI',
        Callback = function()
            local v184, v185, v186 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v187

                v186, v187 = v184(v185, v186)

                if v186 == nil then
                    break
                end
                if v187.Name == '\u{fffd}\u{fffd}\u{5f00}\u{5173}\u{5361}\u{9009}\u{62e9}' then
                    v187:Fire()
                end
            end
        end,
    })
    _GUI:CreateButton({
        Name = 'Shop GUI',
        Callback = function()
            local v188, v189, v190 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v191

                v190, v191 = v188(v189, v190)

                if v190 == nil then
                    break
                end
                if v191.Name == '\u{fffd}\u{fffd}\u{5f00}\u{5546}\u{5e97}' then
                    v191:Fire()
                end
            end
        end,
    })
    _GUI:CreateButton({
        Name = 'MailBox GUI',
        Callback = function()
            local v192, v193, v194 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v195

                v194, v195 = v192(v193, v194)

                if v194 == nil then
                    break
                end
                if v195.Name == '\u{fffd}\u{fffd}\u{5f00}\u{90ae}\u{4ef6}' then
                    v195:Fire()
                end
            end
        end,
    })
    _GUI:CreateButton({
        Name = 'Lucky Wheel GUI',
        Callback = function()
            local v196, v197, v198 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v199

                v198, v199 = v196(v197, v198)

                if v198 == nil then
                    break
                end
                if v199.Name == '\u{fffd}\u{fffd}\u{5f00}\u{8f6c}\u{76d8}' then
                    v199:Fire()
                end
            end
        end,
    })
    _GUI:CreateButton({
        Name = 'Quest GUI',
        Callback = function()
            local v200, v201, v202 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v203

                v202, v203 = v200(v201, v202)

                if v202 == nil then
                    break
                end
                if v203.Name == '\u{fffd}\u{fffd}\u{5f00}\u{6bcf}\u{65e5}\u{4efb}\u{52a1}' then
                    v203:Fire()
                end
            end
        end,
    })
    _GUI:CreateButton({
        Name = 'Elixir Furnace GUI',
        Callback = function()
            local v204, v205, v206 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v207

                v206, v207 = v204(v205, v206)

                if v206 == nil then
                    break
                end
                if v207.Name == '\u{fffd}\u{fffd}\u{5f00}\u{70bc}\u{4e39}\u{7089}' then
                    v207:Fire()
                end
            end
        end,
    })
    _GUI:CreateButton({
        Name = 'Craftor Area GUI',
        Callback = function()
            local v208, v209, v210 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v211

                v210, v211 = v208(v209, v210)

                if v210 == nil then
                    break
                end
                if v211.Name == '\u{fffd}\u{fffd}\u{5f00}\u{70bc}\u{5668}\u{53f0}' then
                    v211:Fire()
                end
            end
        end,
    })
    _GUI:CreateButton({
        Name = 'Circle Rune Area GUI',
        Callback = function()
            local v212, v213, v214 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v215

                v214, v215 = v212(v213, v214)

                if v214 == nil then
                    break
                end
                if v215.Name == '\u{fffd}\u{fffd}\u{5f00}\u{9635}\u{6cd5}' then
                    v215:Fire()
                end
            end
        end,
    })
    _GUI:CreateLabel('Farm Area GUI')
    _GUI:CreateSlider({
        Name = 'Order Farm Area GUI',
        Range = {1, 5},
        Increment = 1,
        Suffix = 'Farms',
        CurrentValue = 1,
        Callback = function(p216)
            u12 = p216
        end,
    })
    _GUI:CreateButton({
        Name = 'Farm Area GUI',
        Callback = function()
            local v217, v218, v219 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v220

                v219, v220 = v217(v218, v219)

                if v219 == nil then
                    break
                end
                if v220.Name == '\u{fffd}\u{fffd}\u{5f00}\u{519c}\u{7530}' then
                    v220:Fire(u12)
                end
            end
        end,
    })
    _GUI:CreateLabel('Auto Craft GUI')
    _GUI:CreateDropdown({
        Name = 'Auto Craft GUI Mode',
        Options = {
            'Craftor',
            'Elixir Furnace',
        },
        CurrentOption = 'Craftor',
        MultipleOptions = false,
        Callback = function(p221)
            if p221[1] == 'Craftor' then
                u28 = 1
            end
            if p221[1] == 'Elixir Furnace' then
                u28 = 2
            end
        end,
    })
    _GUI:CreateButton({
        Name = 'Auto Craft GUI',
        Callback = function()
            local v222, v223, v224 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

            while true do
                local v225

                v224, v225 = v222(v223, v224)

                if v224 == nil then
                    break
                end
                if v225.Name == '\u{fffd}\u{fffd}\u{5f00}\u{81ea}\u{52a8}\u{51fa}\u{552e}\u{5f39}\u{51fa}\u{6846}' then
                    v225:Fire(u28)
                end
            end
        end,
    })
    _Other:CreateLabel('Setting Player')
    _Other:CreateButton({
        Name = 'Rejoin Map',
        Callback = function()
            local _TeleportService = game:GetService('TeleportService')
            local _LocalPlayer = game:GetService('Players').LocalPlayer

            _TeleportService:Teleport(game.PlaceId, _LocalPlayer)
        end,
    })
    _Other:CreateButton({
        Name = 'Dex Explorer',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/MariyaFurmanova/Library/main/dex2.0', true))()
        end,
    })
    _Other:CreateButton({
        Name = 'No Clip',
        Callback = function()
            _G.noclip = not _G.noclip

            print(_G.noclip)

            if game:GetService('Players').LocalPlayer.Character:FindFirstChild('LowerTorso') then
                if _G.InitNC ~= true then
                    function _G.NCFunc(p228)
                        local _Y = game:GetService('Players').LocalPlayer.Character.LowerTorso.Position.Y

                        if _G.noclip and _Y < p228.Position.Y then
                            p228.CanCollide = false
                        end
                    end

                    _G.InitNC = true
                end

                game:GetService('Players').LocalPlayer.Character.Humanoid.Touched:connect(_G.NCFunc)
            else
                while _G.noclip do
                    game:GetService('RunService').Stepped:wait()

                    game.Players.LocalPlayer.Character.Head.CanCollide = false
                    game.Players.LocalPlayer.Character.Torso.CanCollide = false
                end
            end
        end,
    })
    _Other:CreateSlider({
        Name = 'Speed Hack',
        Range = {1, 500},
        Increment = 1,
        Suffix = 'Speeds',
        CurrentValue = game:GetService('Players').LocalPlayer.Character.Humanoid.WalkSpeed,
        Callback = function(p230)
            _WalkSpeed = p230
            game:GetService('Players').LocalPlayer.Character.Humanoid.WalkSpeed = _WalkSpeed
        end,
    })
    _Other:CreateLabel('Rayfield Setting')
    _Other:CreateButton({
        Name = 'Rayfield Destroy',
        Callback = function()
            u1:Destroy()
        end,
    })
    _Other:CreateLabel('Credit : N\u{1edd} T\u{1edd} H\u{1edd} Hub')
    game:GetService('RunService').Heartbeat:Connect(function()
        if u18 == true then
            u21.CFrame = game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame
            u17.CFrame = game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame
        end
    end)
    game:GetService('RunService').Heartbeat:Connect(function()
        if u20 == true then
            game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame = u31.CFrame + Vector3.new(math.cos(u24) * 50, u8, math.sin(u24) * 50)
            u24 = u24 + u15
        end
    end)
    game:GetService('RunService').Heartbeat:Connect(function()
        if u11 == true then
            game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame = u27.CFrame + Vector3.new(math.cos(u24) * 50, u8, math.sin(u24) * 50)
            u24 = u24 + u15
        end
    end)
    game:GetService('RunService').Heartbeat:Connect(function()
        if u26 == true then
            u73.Visible = false
        end
    end)
    game:GetService('RunService').Heartbeat:Connect(function()
        if u7 == true and hamgioihan ~= u14 .. '/50' then
            u47:FireServer(u22)

            if u10 == true then
                u46:FireServer()
            end
        end
    end)
    game:GetService('RunService').Heartbeat:Connect(function()
        if u23 == true then
            u78:FireServer()
            wait(u19)
        end
    end)
    game:GetService('RunService').Heartbeat:Connect(function()
        if u13 == true and u16.Visible == false then
            u25:FireServer(u30 + u9)
        end
    end)
    game:GetService('RunService').Heartbeat:Connect(function()
        if atael == true then
            u87:FireServer()
            wait(u19)
        end
    end)
end

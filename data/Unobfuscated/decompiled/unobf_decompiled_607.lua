
local v1, v2 = pcall(function()
    return loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()
end)

if v1 then
    local _Workspace = game:GetService('Workspace')
    local _RunService = game:GetService('RunService')
    local _SoundService = game:GetService('SoundService')
    local u6 = {
        espEnabled = false,
        espDoors = false,
        espKeys = false,
        espLever = false,
        espWardrobe = false,
        espNormalDoor = false,
        espDupeDoor = false,
        espLockedChest = false,
        espChest = false,
        espSmoothie = false,
        espDeerGod = false,
        espRipper = false,
        espRebound = false,
        espRush = false,
        espSilence = false,
        espCease = false,
        espAmbush = false,
        espA60Hardcore = false,
        espBrightness = 0.7,
        espUpdateInterval = 0.05,
        lastEspUpdate = 0,
        outlineBrightness = 0.7,
    }
    local u7 = {}
    local u8 = {}
    local u9 = {}
    local u10 = {}
    local u11 = {}
    local u12 = {}

    local function u14()
        local _Sound = Instance.new('Sound')

        _Sound.SoundId = 'rbxassetid://122926057446151'
        _Sound.Volume = 0.5
        _Sound.Parent = _SoundService

        _Sound:Play()
        game.Debris:AddItem(_Sound, 2)
    end
    local function u78()
        u6.espDoors = false
        u6.espKeys = false
        u6.espLever = false
        u6.espWardrobe = false
        u6.espNormalDoor = false
        u6.espDupeDoor = false
        u6.espLockedChest = false
        u6.espChest = false
        u6.espSmoothie = false
        u6.espDeerGod = false
        u6.espRipper = false
        u6.espRebound = false
        u6.espRush = false
        u6.espSilence = false
        u6.espCease = false
        u6.espAmbush = false
        u6.espA60Hardcore = false

        local v15, v16, v17 = pairs(doorHighlights)

        while true do
            local v18

            v17, v18 = v15(v16, v17)

            if v17 == nil then
                break
            end

            v18:Destroy()
        end

        local v19, v20, v21 = pairs(keyHighlights)

        while true do
            local v22

            v21, v22 = v19(v20, v21)

            if v21 == nil then
                break
            end

            v22:Destroy()
        end

        local v23, v24, v25 = pairs(leverHighlights)

        while true do
            local v26

            v25, v26 = v23(v24, v25)

            if v25 == nil then
                break
            end

            v26:Destroy()
        end

        local v27, v28, v29 = pairs(wardrobeHighlights)

        while true do
            local v30

            v29, v30 = v27(v28, v29)

            if v29 == nil then
                break
            end

            v30:Destroy()
        end

        local v31, v32, v33 = pairs(normalDoorHighlights)

        while true do
            local v34

            v33, v34 = v31(v32, v33)

            if v33 == nil then
                break
            end

            v34:Destroy()
        end

        local v35, v36, v37 = pairs(dupeDoorHighlights)

        while true do
            local v38

            v37, v38 = v35(v36, v37)

            if v37 == nil then
                break
            end

            v38:Destroy()
        end

        local v39, v40, v41 = pairs(lockedChestHighlights)

        while true do
            local v42

            v41, v42 = v39(v40, v41)

            if v41 == nil then
                break
            end

            v42:Destroy()
        end

        local v43, v44, v45 = pairs(chestHighlights)

        while true do
            local v46

            v45, v46 = v43(v44, v45)

            if v45 == nil then
                break
            end

            v46:Destroy()
        end

        local v47, v48, v49 = pairs(smoothieHighlights)

        while true do
            local v50

            v49, v50 = v47(v48, v49)

            if v49 == nil then
                break
            end

            v50:Destroy()
        end

        local v51, v52, v53 = pairs(u7)

        while true do
            local v54

            v53, v54 = v51(v52, v53)

            if v53 == nil then
                break
            end

            v54:Destroy()
        end

        local v55, v56, v57 = pairs(u8)

        while true do
            local v58

            v57, v58 = v55(v56, v57)

            if v57 == nil then
                break
            end

            v58:Destroy()
        end

        local v59, v60, v61 = pairs(u9)

        while true do
            local v62

            v61, v62 = v59(v60, v61)

            if v61 == nil then
                break
            end

            v62:Destroy()
        end

        local v63, v64, v65 = pairs(u10)

        while true do
            local v66

            v65, v66 = v63(v64, v65)

            if v65 == nil then
                break
            end

            v66:Destroy()
        end

        local v67, v68, v69 = pairs(u11)

        while true do
            local v70

            v69, v70 = v67(v68, v69)

            if v69 == nil then
                break
            end

            v70:Destroy()
        end

        local v71, v72, v73 = pairs(u12)

        while true do
            local v74

            v73, v74 = v71(v72, v73)

            if v73 == nil then
                break
            end

            v74:Destroy()
        end

        table.clear(doorHighlights)
        table.clear(keyHighlights)
        table.clear(leverHighlights)
        table.clear(wardrobeHighlights)
        table.clear(normalDoorHighlights)
        table.clear(dupeDoorHighlights)
        table.clear(lockedChestHighlights)
        table.clear(chestHighlights)
        table.clear(smoothieHighlights)
        table.clear(u7)
        table.clear(u8)
        table.clear(u9)
        table.clear(u10)
        table.clear(u11)
        table.clear(u12)

        local v75, v76, v77 = pairs(entityLabels)

        while true do
            v77 = v75(v76, v77)

            if v77 == nil then
                break
            end

            entityLabels[v77]:Destroy()
        end

        table.clear(entityLabels)
    end

    local v79 = v2:CreateWindow({
        Title = 'Doors ESP GUI',
        Size = UDim2.new(0, 400, 0, 500),
        Position = UDim2.new(0.5, -200, 0.5, -250),
        Blur = true,
        Transparent = true,
        Theme = 'Dark',
    })

    if v79 then
        local v80 = v79:Tab({
            Title = 'ESP',
            Icon = 'eye',
        })

        v80:Section({
            Title = 'ESP Settings',
        })
        v80:Toggle({
            Title = 'Enable ESP',
            Value = false,
            Callback = function(p81)
                u14()

                u6.espEnabled = p81

                if not p81 then
                    u78()
                end
            end,
        })
        v80:Slider({
            Title = 'Outline Brightness',
            Value = {
                Min = 0,
                Max = 100,
                Default = 70,
            },
            Callback = function(p82)
                u14()

                u6.outlineBrightness = p82 / 100

                local v83, v84, v85 = pairs(doorHighlights)

                while true do
                    local v86

                    v85, v86 = v83(v84, v85)

                    if v85 == nil then
                        break
                    end

                    v86.OutlineTransparency = 1 - u6.outlineBrightness
                end

                local v87, v88, v89 = pairs(keyHighlights)

                while true do
                    local v90

                    v89, v90 = v87(v88, v89)

                    if v89 == nil then
                        break
                    end

                    v90.OutlineTransparency = 1 - u6.outlineBrightness
                end

                local v91, v92, v93 = pairs(leverHighlights)

                while true do
                    local v94

                    v93, v94 = v91(v92, v93)

                    if v93 == nil then
                        break
                    end

                    v94.OutlineTransparency = 1 - u6.outlineBrightness
                end

                local v95, v96, v97 = pairs(wardrobeHighlights)

                while true do
                    local v98

                    v97, v98 = v95(v96, v97)

                    if v97 == nil then
                        break
                    end

                    v98.OutlineTransparency = 1 - u6.outlineBrightness
                end

                local v99, v100, v101 = pairs(normalDoorHighlights)

                while true do
                    local v102

                    v101, v102 = v99(v100, v101)

                    if v101 == nil then
                        break
                    end

                    v102.OutlineTransparency = 1 - u6.outlineBrightness
                end

                local v103, v104, v105 = pairs(dupeDoorHighlights)

                while true do
                    local v106

                    v105, v106 = v103(v104, v105)

                    if v105 == nil then
                        break
                    end

                    v106.OutlineTransparency = 1 - u6.outlineBrightness
                end

                local v107, v108, v109 = pairs(lockedChestHighlights)

                while true do
                    local v110

                    v109, v110 = v107(v108, v109)

                    if v109 == nil then
                        break
                    end

                    v110.OutlineTransparency = 1 - u6.outlineBrightness
                end

                local v111, v112, v113 = pairs(chestHighlights)

                while true do
                    local v114

                    v113, v114 = v111(v112, v113)

                    if v113 == nil then
                        break
                    end

                    v114.OutlineTransparency = 1 - u6.outlineBrightness
                end

                local v115, v116, v117 = pairs(smoothieHighlights)

                while true do
                    local v118

                    v117, v118 = v115(v116, v117)

                    if v117 == nil then
                        break
                    end

                    v118.OutlineTransparency = 1 - u6.outlineBrightness
                end
            end,
        })
        v80:Section({
            Title = 'ESP Features',
        })

        local u119 = {}

        v80:Toggle({
            Title = 'Doors',
            Value = false,
            Callback = function(p120)
                u14()

                u6.espDoors = p120

                if p120 then
                    u6.espEnabled = true
                end
                if not p120 then
                    local v121, v122, v123 = pairs(u119)

                    while true do
                        local v124

                        v123, v124 = v121(v122, v123)

                        if v123 == nil then
                            break
                        end

                        v124:Destroy()
                    end

                    local v125, v126, v127 = pairs(u7)

                    while true do
                        local v128

                        v127, v128 = v125(v126, v127)

                        if v127 == nil then
                            break
                        end

                        v128:Destroy()
                    end

                    local v129, v130, v131 = pairs(u10)

                    while true do
                        local v132

                        v131, v132 = v129(v130, v131)

                        if v131 == nil then
                            break
                        end

                        v132:Destroy()
                    end

                    table.clear(u119)
                    table.clear(u7)
                    table.clear(u10)
                end
            end,
        })

        local u133 = {}

        v80:Toggle({
            Title = 'Keys',
            Value = false,
            Callback = function(p134)
                u14()

                u6.espKeys = p134

                if p134 then
                    u6.espEnabled = true
                end
                if not p134 then
                    local v135, v136, v137 = pairs(u133)

                    while true do
                        local v138

                        v137, v138 = v135(v136, v137)

                        if v137 == nil then
                            break
                        end

                        v138:Destroy()
                    end

                    local v139, v140, v141 = pairs(u8)

                    while true do
                        local v142

                        v141, v142 = v139(v140, v141)

                        if v141 == nil then
                            break
                        end

                        v142:Destroy()
                    end

                    local v143, v144, v145 = pairs(u11)

                    while true do
                        local v146

                        v145, v146 = v143(v144, v145)

                        if v145 == nil then
                            break
                        end

                        v146:Destroy()
                    end

                    table.clear(u133)
                    table.clear(u8)
                    table.clear(u11)
                end
            end,
        })

        local u147 = {}

        v80:Toggle({
            Title = 'Lever',
            Value = false,
            Callback = function(p148)
                u14()

                u6.espLever = p148

                if p148 then
                    u6.espEnabled = true
                end
                if not p148 then
                    local v149, v150, v151 = pairs(u147)

                    while true do
                        local v152

                        v151, v152 = v149(v150, v151)

                        if v151 == nil then
                            break
                        end

                        v152:Destroy()
                    end

                    table.clear(u147)
                end
            end,
        })

        local u153 = {}

        v80:Toggle({
            Title = 'Wardrobe',
            Value = false,
            Callback = function(p154)
                u14()

                u6.espWardrobe = p154

                if p154 then
                    u6.espEnabled = true
                end
                if not p154 then
                    local v155, v156, v157 = pairs(u153)

                    while true do
                        local v158

                        v157, v158 = v155(v156, v157)

                        if v157 == nil then
                            break
                        end

                        v158:Destroy()
                    end

                    table.clear(u153)
                end
            end,
        })

        local u159 = {}

        v80:Toggle({
            Title = 'Normal Doors',
            Value = false,
            Callback = function(p160)
                u14()

                u6.espNormalDoor = p160

                if p160 then
                    u6.espEnabled = true
                end
                if not p160 then
                    local v161, v162, v163 = pairs(u159)

                    while true do
                        local v164

                        v163, v164 = v161(v162, v163)

                        if v163 == nil then
                            break
                        end

                        v164:Destroy()
                    end

                    table.clear(u159)
                end
            end,
        })

        local u165 = {}

        v80:Toggle({
            Title = 'Dupe Doors',
            Value = false,
            Callback = function(p166)
                u14()

                u6.espDupeDoor = p166

                if p166 then
                    u6.espEnabled = true
                end
                if not p166 then
                    local v167, v168, v169 = pairs(u165)

                    while true do
                        local v170

                        v169, v170 = v167(v168, v169)

                        if v169 == nil then
                            break
                        end

                        v170:Destroy()
                    end

                    local v171, v172, v173 = pairs(u9)

                    while true do
                        local v174

                        v173, v174 = v171(v172, v173)

                        if v173 == nil then
                            break
                        end

                        v174:Destroy()
                    end

                    table.clear(u165)
                    table.clear(u9)
                end
            end,
        })

        local u175 = {}

        v80:Toggle({
            Title = 'Locked Chest',
            Value = false,
            Callback = function(p176)
                u14()

                u6.espLockedChest = p176

                if p176 then
                    u6.espEnabled = true
                end
                if not p176 then
                    local v177, v178, v179 = pairs(u175)

                    while true do
                        local v180

                        v179, v180 = v177(v178, v179)

                        if v179 == nil then
                            break
                        end

                        v180:Destroy()
                    end

                    table.clear(u175)
                end
            end,
        })

        local u181 = {}

        v80:Toggle({
            Title = 'Chest',
            Value = false,
            Callback = function(p182)
                u14()

                u6.espChest = p182

                if p182 then
                    u6.espEnabled = true
                end
                if not p182 then
                    local v183, v184, v185 = pairs(u181)

                    while true do
                        local v186

                        v185, v186 = v183(v184, v185)

                        if v185 == nil then
                            break
                        end

                        v186:Destroy()
                    end

                    table.clear(u181)
                end
            end,
        })

        local u187 = {}

        v80:Toggle({
            Title = 'Smoothie',
            Value = false,
            Callback = function(p188)
                u14()

                u6.espSmoothie = p188

                if p188 then
                    u6.espEnabled = true
                end
                if not p188 then
                    local v189, v190, v191 = pairs(u187)

                    while true do
                        local v192

                        v191, v192 = v189(v190, v191)

                        if v191 == nil then
                            break
                        end

                        v192:Destroy()
                    end

                    local v193, v194, v195 = pairs(u12)

                    while true do
                        local v196

                        v195, v196 = v193(v194, v195)

                        if v195 == nil then
                            break
                        end

                        v196:Destroy()
                    end

                    table.clear(u187)
                    table.clear(u12)
                end
            end,
        })
        v80:Section({
            Title = 'ESP Entity',
        })

        local u197 = {}

        v80:Toggle({
            Title = 'Deer God ESP',
            Value = false,
            Callback = function(p198)
                u14()

                u6.espDeerGod = p198

                if p198 then
                    u6.espEnabled = true
                end
                if not p198 then
                    local v199 = u197
                    local _DeerGod = _Workspace:FindFirstChild('Deer God')

                    if _DeerGod then
                        _DeerGod = _Workspace['Deer God']:FindFirstChild('RushNew')
                    end
                    if v199[_DeerGod] then
                        local v201 = u197
                        local _DeerGod2 = _Workspace:FindFirstChild('Deer God')

                        if _DeerGod2 then
                            _DeerGod2 = _Workspace['Deer God']:FindFirstChild('RushNew')
                        end

                        v201[_DeerGod2]:Destroy()

                        local v203 = u197
                        local _DeerGod3 = _Workspace:FindFirstChild('Deer God')

                        if _DeerGod3 then
                            _DeerGod3 = _Workspace['Deer God']:FindFirstChild('RushNew')
                        end

                        v203[_DeerGod3] = nil
                    end
                end
            end,
        })
        v80:Toggle({
            Title = 'Ripper ESP',
            Value = false,
            Callback = function(p205)
                u14()

                u6.espRipper = p205

                if p205 then
                    u6.espEnabled = true
                end
                if not p205 then
                    local v206 = u197
                    local _Death = _Workspace:FindFirstChild('Death')

                    if _Death then
                        _Death = _Workspace.Death:FindFirstChild('Ripe')
                    end
                    if v206[_Death] then
                        local v208 = u197
                        local _Death2 = _Workspace:FindFirstChild('Death')

                        if _Death2 then
                            _Death2 = _Workspace.Death:FindFirstChild('Ripe')
                        end

                        v208[_Death2]:Destroy()

                        local v210 = u197
                        local _Death3 = _Workspace:FindFirstChild('Death')

                        if _Death3 then
                            _Death3 = _Workspace.Death:FindFirstChild('Ripe')
                        end

                        v210[_Death3] = nil
                    end
                end
            end,
        })
        v80:Toggle({
            Title = 'Rebound ESP',
            Value = false,
            Callback = function(p212)
                u14()

                u6.espRebound = p212

                if p212 then
                    u6.espEnabled = true
                end
                if not p212 then
                    local v213 = u197
                    local _ReboundMoving = _Workspace:FindFirstChild('ReboundMoving')

                    if _ReboundMoving then
                        _ReboundMoving = _Workspace.ReboundMoving:FindFirstChild('Rebound')
                    end
                    if v213[_ReboundMoving] then
                        local v215 = u197
                        local _ReboundMoving2 = _Workspace:FindFirstChild('ReboundMoving')

                        if _ReboundMoving2 then
                            _ReboundMoving2 = _Workspace.ReboundMoving:FindFirstChild('Rebound')
                        end

                        v215[_ReboundMoving2]:Destroy()

                        local v217 = u197
                        local _ReboundMoving3 = _Workspace:FindFirstChild('ReboundMoving')

                        if _ReboundMoving3 then
                            _ReboundMoving3 = _Workspace.ReboundMoving:FindFirstChild('Rebound')
                        end

                        v217[_ReboundMoving3] = nil
                    end
                end
            end,
        })
        v80:Toggle({
            Title = 'Rush ESP',
            Value = false,
            Callback = function(p219)
                u14()

                u6.espRush = p219

                if p219 then
                    u6.espEnabled = true
                end
                if not p219 then
                    local v220 = u197
                    local _RushMoving = _Workspace:FindFirstChild('RushMoving')

                    if _RushMoving then
                        _RushMoving = _Workspace.RushMoving:FindFirstChild('RushNew')
                    end
                    if v220[_RushMoving] then
                        local v222 = u197
                        local _RushMoving2 = _Workspace:FindFirstChild('RushMoving')

                        if _RushMoving2 then
                            _RushMoving2 = _Workspace.RushMoving:FindFirstChild('RushNew')
                        end

                        v222[_RushMoving2]:Destroy()

                        local v224 = u197
                        local _RushMoving3 = _Workspace:FindFirstChild('RushMoving')

                        if _RushMoving3 then
                            _RushMoving3 = _Workspace.RushMoving:FindFirstChild('RushNew')
                        end

                        v224[_RushMoving3] = nil
                    end
                end
            end,
        })
        v80:Toggle({
            Title = 'Silence ESP',
            Value = false,
            Callback = function(p226)
                u14()

                u6.espSilence = p226

                if p226 then
                    u6.espEnabled = true
                end
                if not p226 then
                    local v227 = u197
                    local _Silence = _Workspace:FindFirstChild('Silence')

                    if _Silence then
                        _Silence = _Workspace.Silence:FindFirstChild('RushNew')
                    end
                    if v227[_Silence] then
                        local v229 = u197
                        local _Silence2 = _Workspace:FindFirstChild('Silence')

                        if _Silence2 then
                            _Silence2 = _Workspace.Silence:FindFirstChild('RushNew')
                        end

                        v229[_Silence2]:Destroy()

                        local v231 = u197
                        local _Silence3 = _Workspace:FindFirstChild('Silence')

                        if _Silence3 then
                            _Silence3 = _Workspace.Silence:FindFirstChild('RushNew')
                        end

                        v231[_Silence3] = nil
                    end
                end
            end,
        })
        v80:Toggle({
            Title = 'Cease ESP',
            Value = false,
            Callback = function(p233)
                u14()

                u6.espCease = p233

                if p233 then
                    u6.espEnabled = true
                end
                if not p233 then
                    local v234 = u197
                    local _RushCounterpart = _Workspace:FindFirstChild('RushCounterpart')

                    if _RushCounterpart then
                        _RushCounterpart = _Workspace.RushCounterpart:FindFirstChild('HSUR')
                    end
                    if v234[_RushCounterpart] then
                        local v236 = u197
                        local _RushCounterpart2 = _Workspace:FindFirstChild('RushCounterpart')

                        if _RushCounterpart2 then
                            _RushCounterpart2 = _Workspace.RushCounterpart:FindFirstChild('HSUR')
                        end

                        v236[_RushCounterpart2]:Destroy()

                        local v238 = u197
                        local _RushCounterpart3 = _Workspace:FindFirstChild('RushCounterpart')

                        if _RushCounterpart3 then
                            _RushCounterpart3 = _Workspace.RushCounterpart:FindFirstChild('HSUR')
                        end

                        v238[_RushCounterpart3] = nil
                    end
                end
            end,
        })
        v80:Toggle({
            Title = 'Ambush ESP',
            Value = false,
            Callback = function(p240)
                u14()

                u6.espAmbush = p240

                if p240 then
                    u6.espEnabled = true
                end
                if not p240 then
                    local v241 = u197
                    local _AmbushMoving = _Workspace:FindFirstChild('AmbushMoving')

                    if _AmbushMoving then
                        _AmbushMoving = _Workspace.AmbushMoving:FindFirstChild('RushNew')
                    end
                    if v241[_AmbushMoving] then
                        local v243 = u197
                        local _AmbushMoving2 = _Workspace:FindFirstChild('AmbushMoving')

                        if _AmbushMoving2 then
                            _AmbushMoving2 = _Workspace.AmbushMoving:FindFirstChild('RushNew')
                        end

                        v243[_AmbushMoving2]:Destroy()

                        local v245 = u197
                        local _AmbushMoving3 = _Workspace:FindFirstChild('AmbushMoving')

                        if _AmbushMoving3 then
                            _AmbushMoving3 = _Workspace.AmbushMoving:FindFirstChild('RushNew')
                        end

                        v245[_AmbushMoving3] = nil
                    end
                end
            end,
        })
        v80:Toggle({
            Title = 'A60 Hardcore ESP',
            Value = false,
            Callback = function(p247)
                u14()

                u6.espA60Hardcore = p247

                if p247 then
                    u6.espEnabled = true
                end
                if not p247 then
                    local v248 = u197
                    local _A60 = _Workspace:FindFirstChild('A-60')

                    if _A60 then
                        _A60 = _Workspace['A-60']:FindFirstChild('RushNew')
                    end
                    if v248[_A60] then
                        local v250 = u197
                        local _A602 = _Workspace:FindFirstChild('A-60')

                        if _A602 then
                            _A602 = _Workspace['A-60']:FindFirstChild('RushNew')
                        end

                        v250[_A602]:Destroy()

                        local v252 = u197
                        local _A603 = _Workspace:FindFirstChild('A-60')

                        if _A603 then
                            _A603 = _Workspace['A-60']:FindFirstChild('RushNew')
                        end

                        v252[_A603] = nil
                    end
                end
            end,
        })

        local u254 = 0

        local function u449()
            local v255 = tick()

            if v255 - u6.lastEspUpdate < u6.espUpdateInterval then
                return
            end

            u6.lastEspUpdate = v255

            local v256 = _Workspace.CurrentRooms:FindFirstChild(tostring(u254))

            if not v256 then
                u254 = (u254 + 1) % 101

                return
            end
            if u6.espDoors then
                local _Door = v256:FindFirstChild('Door')

                if _Door then
                    local _Door2 = _Door:FindFirstChild('Door')

                    if _Door2 and not u119[_Door2] then
                        local _Highlight = Instance.new('Highlight')

                        _Highlight.FillColor = Color3.fromRGB(255, 255, 0)
                        _Highlight.FillTransparency = u6.espBrightness
                        _Highlight.OutlineColor = Color3.fromRGB(255, 255, 0)
                        _Highlight.OutlineTransparency = 1 - u6.outlineBrightness
                        _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        _Highlight.Adornee = _Door2
                        _Highlight.Parent = _Door2
                        u119[_Door2] = _Highlight

                        local _PointLight = Instance.new('PointLight')

                        _PointLight.Color = Color3.fromRGB(255, 255, 0)
                        _PointLight.Brightness = 2
                        _PointLight.Range = 10
                        _PointLight.Parent = _Door2
                        u7[_Door2] = _PointLight

                        local _BillboardGui = Instance.new('BillboardGui')

                        _BillboardGui.Size = UDim2.new(0, 50, 0, 25)
                        _BillboardGui.StudsOffset = Vector3.new(0, 5, 0)
                        _BillboardGui.AlwaysOnTop = true
                        _BillboardGui.Adornee = _Door2
                        _BillboardGui.Parent = _Door2

                        local _TextLabel = Instance.new('TextLabel')

                        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
                        _TextLabel.BackgroundTransparency = 1
                        _TextLabel.Text = tostring(u254 + 1)
                        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _TextLabel.TextStrokeTransparency = 0
                        _TextLabel.TextScaled = true
                        _TextLabel.Parent = _BillboardGui
                        u10[_Door2] = _BillboardGui
                    elseif _Door2 and u119[_Door2] then
                        u119[_Door2].OutlineTransparency = 1 - u6.outlineBrightness
                    end
                end
            elseif u6.espDoors then
                local v263, v264, v265 = pairs(u119)

                while true do
                    local v266

                    v265, v266 = v263(v264, v265)

                    if v265 == nil then
                        break
                    end
                    if not (v256:FindFirstChild('Door') and v256.Door:FindFirstChild('Door')) then
                        v266:Destroy()

                        if u7[v265] then
                            u7[v265]:Destroy()
                        end
                        if u10[v265] then
                            u10[v265]:Destroy()
                        end

                        u119[v265] = nil
                        u7[v265] = nil
                        u10[v265] = nil
                    end
                end
            end
            if u6.espKeys then
                for v267 = 0, 100 do
                    local v268 = _Workspace.CurrentRooms:FindFirstChild(tostring(v267))

                    if v268 then
                        local _Assets = v268:FindFirstChild('Assets')

                        if _Assets then
                            local _KeyObtain = _Assets:FindFirstChild('KeyObtain')

                            if _KeyObtain then
                                local _Hitbox = _KeyObtain:FindFirstChild('Hitbox')

                                if _Hitbox then
                                    local v272 = _Hitbox:FindFirstChild('Key') or _Hitbox:FindFirstChild('KeyHitbox')

                                    if v272 and not u133[v272] then
                                        local _Highlight2 = Instance.new('Highlight')

                                        _Highlight2.FillColor = Color3.fromRGB(255, 255, 255)
                                        _Highlight2.FillTransparency = u6.espBrightness
                                        _Highlight2.OutlineColor = Color3.fromRGB(255, 255, 255)
                                        _Highlight2.OutlineTransparency = 1 - u6.outlineBrightness
                                        _Highlight2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                                        _Highlight2.Adornee = v272
                                        _Highlight2.Parent = v272
                                        u133[v272] = _Highlight2

                                        local _PointLight2 = Instance.new('PointLight')

                                        _PointLight2.Color = Color3.fromRGB(255, 255, 255)
                                        _PointLight2.Brightness = 2
                                        _PointLight2.Range = 8
                                        _PointLight2.Parent = v272
                                        u8[v272] = _PointLight2

                                        local _BillboardGui2 = Instance.new('BillboardGui')

                                        _BillboardGui2.Size = UDim2.new(0, 50, 0, 25)
                                        _BillboardGui2.StudsOffset = Vector3.new(0, 2, 0)
                                        _BillboardGui2.AlwaysOnTop = true
                                        _BillboardGui2.Adornee = v272
                                        _BillboardGui2.Parent = v272

                                        local _TextLabel2 = Instance.new('TextLabel')

                                        _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
                                        _TextLabel2.BackgroundTransparency = 1
                                        _TextLabel2.Text = 'Key'
                                        _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
                                        _TextLabel2.TextStrokeTransparency = 0
                                        _TextLabel2.TextScaled = true
                                        _TextLabel2.Parent = _BillboardGui2
                                        u11[v272] = _BillboardGui2
                                    elseif v272 then
                                        if u133[v272] then
                                            u133[v272].OutlineTransparency = 1 - u6.outlineBrightness
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            elseif u6.espKeys then
                local v277, v278, v279 = pairs(u133)

                while true do
                    local v280

                    v279, v280 = v277(v278, v279)

                    if v279 == nil then
                        break
                    end

                    local v281 = v279
                    local v282 = false

                    for v283 = 0, 100 do
                        local v284 = _Workspace.CurrentRooms:FindFirstChild(tostring(v283))

                        if v284 then
                            local _Assets2 = v284:FindFirstChild('Assets')

                            if _Assets2 then
                                local _KeyObtain2 = _Assets2:FindFirstChild('KeyObtain')

                                if _KeyObtain2 then
                                    local _Hitbox2 = _KeyObtain2:FindFirstChild('Hitbox')

                                    if _Hitbox2 then
                                        if _Hitbox2:FindFirstChild('Key') == v281 or _Hitbox2:FindFirstChild('KeyHitbox') == v281 then
                                            v282 = true

                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end

                    if not v282 then
                        v280:Destroy()

                        if u8[v281] then
                            u8[v281]:Destroy()
                        end
                        if u11[v281] then
                            u11[v281]:Destroy()
                        end

                        u133[v281] = nil
                        u8[v281] = nil
                        u11[v281] = nil
                    end
                end
            end
            if u6.espLever then
                local _Assets3 = v256:FindFirstChild('Assets')

                if _Assets3 then
                    local v289, v290, v291 = pairs(_Assets3:GetChildren())

                    while true do
                        local v292

                        v291, v292 = v289(v290, v291)

                        if v291 == nil then
                            break
                        end
                        if v292.Name ~= 'LeverForGate' or u147[v292] then
                            if v292.Name == 'LeverForGate' and u147[v292] then
                                u147[v292].OutlineTransparency = 1 - u6.outlineBrightness
                            end
                        else
                            local _Highlight3 = Instance.new('Highlight')

                            _Highlight3.FillColor = Color3.fromRGB(139, 69, 19)
                            _Highlight3.FillTransparency = u6.espBrightness
                            _Highlight3.OutlineColor = Color3.fromRGB(139, 69, 19)
                            _Highlight3.OutlineTransparency = 1 - u6.outlineBrightness
                            _Highlight3.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            _Highlight3.Adornee = v292
                            _Highlight3.Parent = v292
                            u147[v292] = _Highlight3
                        end
                    end
                end
            elseif u6.espLever then
                local v294, v295, v296 = pairs(u147)

                while true do
                    local v297, v298 = v294(v295, v296)

                    if v297 == nil then
                        break
                    end

                    local v299 = false
                    local _Assets4 = v256:FindFirstChild('Assets')

                    if _Assets4 then
                        local v301, v302, v303 = pairs(_Assets4:GetChildren())

                        v296 = v297

                        while true do
                            local v304

                            v303, v304 = v301(v302, v303)

                            if v303 == nil then
                                break
                            end
                            if v304 == v297 and v304.Name == 'LeverForGate' then
                                v299 = true

                                break
                            end
                        end
                    else
                        v296 = v297
                    end
                    if not v299 then
                        v298:Destroy()

                        u147[v297] = nil
                    end
                end
            end
            if u6.espWardrobe then
                local _Assets5 = v256:FindFirstChild('Assets')
                local _Sideroom = v256:FindFirstChild('Sideroom')

                if _Sideroom then
                    _Sideroom = _Sideroom:FindFirstChild('Assets')
                end
                if _Assets5 then
                    local v307, v308, v309 = pairs(_Assets5:GetDescendants())

                    while true do
                        local v310

                        v309, v310 = v307(v308, v309)

                        if v309 == nil then
                            break
                        end
                        if v310.Name ~= 'Wardrobe' or u153[v310] then
                            if v310.Name == 'Wardrobe' and u153[v310] then
                                u153[v310].OutlineTransparency = 1 - u6.outlineBrightness
                            end
                        else
                            local _Highlight4 = Instance.new('Highlight')

                            _Highlight4.FillColor = Color3.fromRGB(255, 255, 0)
                            _Highlight4.FillTransparency = u6.espBrightness
                            _Highlight4.OutlineColor = Color3.fromRGB(255, 255, 0)
                            _Highlight4.OutlineTransparency = 1 - u6.outlineBrightness
                            _Highlight4.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            _Highlight4.Adornee = v310
                            _Highlight4.Parent = v310
                            u153[v310] = _Highlight4
                        end
                    end
                end
                if _Sideroom then
                    local v312, v313, v314 = pairs(_Sideroom:GetDescendants())

                    while true do
                        local v315

                        v314, v315 = v312(v313, v314)

                        if v314 == nil then
                            break
                        end
                        if v315.Name ~= 'Wardrobe' or u153[v315] then
                            if v315.Name == 'Wardrobe' and u153[v315] then
                                u153[v315].OutlineTransparency = 1 - u6.outlineBrightness
                            end
                        else
                            local _Highlight5 = Instance.new('Highlight')

                            _Highlight5.FillColor = Color3.fromRGB(255, 255, 0)
                            _Highlight5.FillTransparency = u6.espBrightness
                            _Highlight5.OutlineColor = Color3.fromRGB(255, 255, 0)
                            _Highlight5.OutlineTransparency = 1 - u6.outlineBrightness
                            _Highlight5.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            _Highlight5.Adornee = v315
                            _Highlight5.Parent = v315
                            u153[v315] = _Highlight5
                        end
                    end
                end
            elseif u6.espWardrobe then
                local v317, v318, v319 = pairs(u153)

                while true do
                    local v320, v321 = v317(v318, v319)

                    if v320 == nil then
                        break
                    end

                    local v322 = false
                    local _Assets6 = v256:FindFirstChild('Assets')
                    local _Sideroom2 = v256:FindFirstChild('Sideroom')

                    if _Sideroom2 then
                        _Sideroom2 = _Sideroom2:FindFirstChild('Assets')
                    end
                    if _Assets6 then
                        local v325, v326, v327 = pairs(_Assets6:GetDescendants())

                        v319 = v320

                        while true do
                            local v328

                            v327, v328 = v325(v326, v327)

                            if v327 == nil then
                                break
                            end
                            if v328 == v320 and v328.Name == 'Wardrobe' then
                                v322 = true

                                break
                            end
                        end
                    else
                        v319 = v320
                    end
                    if _Sideroom2 then
                        local v329, v330, v331 = pairs(_Sideroom2:GetDescendants())

                        while true do
                            local v332

                            v331, v332 = v329(v330, v331)

                            if v331 == nil then
                                break
                            end
                            if v332 == v320 and v332.Name == 'Wardrobe' then
                                v322 = true

                                break
                            end
                        end
                    end
                    if not v322 then
                        v321:Destroy()

                        u153[v320] = nil
                    end
                end
            end
            if u6.espNormalDoor then
                local v333, v334, v335 = pairs(v256:GetDescendants())

                while true do
                    local v336

                    v335, v336 = v333(v334, v335)

                    if v335 == nil then
                        break
                    end
                    if v336.Name == 'DoorNormal' then
                        local _Door3 = v336:FindFirstChild('Door')

                        if _Door3 and not u159[_Door3] then
                            local _Highlight6 = Instance.new('Highlight')

                            _Highlight6.FillColor = Color3.fromRGB(255, 165, 0)
                            _Highlight6.FillTransparency = u6.espBrightness
                            _Highlight6.OutlineColor = Color3.fromRGB(255, 165, 0)
                            _Highlight6.OutlineTransparency = 1 - u6.outlineBrightness
                            _Highlight6.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            _Highlight6.Adornee = _Door3
                            _Highlight6.Parent = _Door3
                            u159[_Door3] = _Highlight6
                        elseif _Door3 and u159[_Door3] then
                            u159[_Door3].OutlineTransparency = 1 - u6.outlineBrightness
                        end
                    end
                end

                local _Sideroom3 = v256:FindFirstChild('Sideroom')

                if _Sideroom3 then
                    local _DoorNormal_To_Sideroom = _Sideroom3:FindFirstChild('DoorNormal_To_Sideroom')

                    if _DoorNormal_To_Sideroom then
                        local _Door4 = _DoorNormal_To_Sideroom:FindFirstChild('Door')

                        if _Door4 and not u159[_Door4] then
                            local _Highlight7 = Instance.new('Highlight')

                            _Highlight7.FillColor = Color3.fromRGB(255, 165, 0)
                            _Highlight7.FillTransparency = u6.espBrightness
                            _Highlight7.OutlineColor = Color3.fromRGB(255, 165, 0)
                            _Highlight7.OutlineTransparency = 1 - u6.outlineBrightness
                            _Highlight7.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            _Highlight7.Adornee = _Door4
                            _Highlight7.Parent = _Door4
                            u159[_Door4] = _Highlight7
                        elseif _Door4 and u159[_Door4] then
                            u159[_Door4].OutlineTransparency = 1 - u6.outlineBrightness
                        end
                    end
                end
            elseif u6.espNormalDoor then
                local v343, v344, v345 = pairs(u159)

                while true do
                    local v346, v347 = v343(v344, v345)

                    if v346 == nil then
                        break
                    end

                    local v348, v349, v350 = pairs(v256:GetDescendants())

                    v345 = v346

                    local v351 = false

                    while true do
                        local v352

                        v350, v352 = v348(v349, v350)

                        if v350 == nil then
                            break
                        end
                        if v352.Name == 'DoorNormal' and v352:FindFirstChild('Door') == v346 then
                            v351 = true

                            break
                        end
                    end

                    local _Sideroom4 = v256:FindFirstChild('Sideroom')

                    if _Sideroom4 then
                        local _DoorNormal_To_Sideroom2 = _Sideroom4:FindFirstChild('DoorNormal_To_Sideroom')

                        if _DoorNormal_To_Sideroom2 and _DoorNormal_To_Sideroom2:FindFirstChild('Door') == v346 then
                            break
                        end
                    end
                    if not v351 then
                        v347:Destroy()

                        u159[v346] = nil
                    end
                end
            end
            if u6.espDupeDoor then
                local v355, v356, v357 = pairs(v256:GetDescendants())

                while true do
                    local v358

                    v357, v358 = v355(v356, v357)

                    if v357 == nil then
                        break
                    end
                    if v358.Name == 'DoorNormal_To_SideroomDupe' then
                        local _Door5 = v358:FindFirstChild('Door')

                        if _Door5 and not u165[_Door5] then
                            local _Highlight8 = Instance.new('Highlight')

                            _Highlight8.FillColor = Color3.fromRGB(255, 0, 0)
                            _Highlight8.FillTransparency = u6.espBrightness
                            _Highlight8.OutlineColor = Color3.fromRGB(255, 0, 0)
                            _Highlight8.OutlineTransparency = 1 - u6.outlineBrightness
                            _Highlight8.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            _Highlight8.Adornee = _Door5
                            _Highlight8.Parent = _Door5
                            u165[_Door5] = _Highlight8

                            local _PointLight3 = Instance.new('PointLight')

                            _PointLight3.Color = Color3.fromRGB(255, 0, 0)
                            _PointLight3.Brightness = 2
                            _PointLight3.Range = 10
                            _PointLight3.Parent = _Door5
                            u9[_Door5] = _PointLight3
                        elseif _Door5 and u165[_Door5] then
                            u165[_Door5].OutlineTransparency = 1 - u6.outlineBrightness
                        end
                    end
                end
            elseif u6.espDupeDoor then
                local v362, v363, v364 = pairs(u165)

                while true do
                    local v365, v366 = v362(v363, v364)

                    if v365 == nil then
                        break
                    end

                    local v367, v368, v369 = pairs(v256:GetDescendants())

                    v364 = v365

                    local v370 = false

                    while true do
                        local v371

                        v369, v371 = v367(v368, v369)

                        if v369 == nil then
                            break
                        end
                        if v371.Name == 'DoorNormal_To_SideroomDupe' and v371:FindFirstChild('Door') == v365 then
                            v370 = true

                            break
                        end
                    end

                    if not v370 then
                        v366:Destroy()

                        if u9[v365] then
                            u9[v365]:Destroy()
                        end

                        u165[v365] = nil
                        u9[v365] = nil
                    end
                end
            end
            if u6.espLockedChest then
                local _Sideroom5 = v256:FindFirstChild('Sideroom')

                if _Sideroom5 then
                    local _Assets7 = _Sideroom5:FindFirstChild('Assets')
                    local v374 = _Assets7 and _Assets7:FindFirstChild('ChestBoxLocked')

                    if v374 then
                        local _Lid = v374:FindFirstChild('Lid')
                        local _Main = v374:FindFirstChild('Main')

                        if _Lid and not u175[_Lid] then
                            local _Highlight9 = Instance.new('Highlight')

                            _Highlight9.FillColor = Color3.fromRGB(139, 69, 19)
                            _Highlight9.FillTransparency = u6.espBrightness
                            _Highlight9.OutlineColor = Color3.fromRGB(139, 69, 19)
                            _Highlight9.OutlineTransparency = 1 - u6.outlineBrightness
                            _Highlight9.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            _Highlight9.Adornee = _Lid
                            _Highlight9.Parent = _Lid
                            u175[_Lid] = _Highlight9
                        elseif _Lid and u175[_Lid] then
                            u175[_Lid].OutlineTransparency = 1 - u6.outlineBrightness
                        end
                        if _Main and not u175[_Main] then
                            local _Highlight10 = Instance.new('Highlight')

                            _Highlight10.FillColor = Color3.fromRGB(139, 69, 19)
                            _Highlight10.FillTransparency = u6.espBrightness
                            _Highlight10.OutlineColor = Color3.fromRGB(139, 69, 19)
                            _Highlight10.OutlineTransparency = 1 - u6.outlineBrightness
                            _Highlight10.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            _Highlight10.Adornee = _Main
                            _Highlight10.Parent = _Main
                            u175[_Main] = _Highlight10
                        elseif _Main and u175[_Main] then
                            u175[_Main].OutlineTransparency = 1 - u6.outlineBrightness
                        end
                    end
                end
            elseif u6.espLockedChest then
                local v379, v380, v381 = pairs(u175)

                while true do
                    local v382

                    v381, v382 = v379(v380, v381)

                    if v381 == nil then
                        break
                    end

                    local v383 = false
                    local _Sideroom6 = v256:FindFirstChild('Sideroom')
                    local v385 = _Sideroom6 and _Sideroom6:FindFirstChild('Assets')

                    if v385 then
                        local _ChestBoxLocked = v385:FindFirstChild('ChestBoxLocked')

                        if _ChestBoxLocked and (_ChestBoxLocked:FindFirstChild('Lid') == v381 or _ChestBoxLocked:FindFirstChild('Main') == v381) then
                            break
                        end
                    end
                    if not v383 then
                        v382:Destroy()

                        u175[v381] = nil
                    end
                end
            end
            if u6.espChest then
                for v387 = 0, 100 do
                    local v388 = _Workspace.CurrentRooms:FindFirstChild(tostring(v387))

                    if v388 then
                        local _Sideroom7 = v388:FindFirstChild('Sideroom')

                        if _Sideroom7 then
                            local _Assets8 = _Sideroom7:FindFirstChild('Assets')

                            if _Assets8 then
                                local _ChestBox = _Assets8:FindFirstChild('ChestBox')

                                if _ChestBox then
                                    local _Lid2 = _ChestBox:FindFirstChild('Lid')
                                    local _Main2 = _ChestBox:FindFirstChild('Main')

                                    if _Lid2 and not u181[_Lid2] then
                                        local _Highlight11 = Instance.new('Highlight')

                                        _Highlight11.FillColor = Color3.fromRGB(255, 255, 0)
                                        _Highlight11.FillTransparency = u6.espBrightness
                                        _Highlight11.OutlineColor = Color3.fromRGB(255, 69, 19)
                                        _Highlight11.OutlineTransparency = 1 - u6.outlineBrightness
                                        _Highlight11.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                                        _Highlight11.Adornee = _Lid2
                                        _Highlight11.Parent = _Lid2
                                        u181[_Lid2] = _Highlight11
                                    elseif _Lid2 and u181[_Lid2] then
                                        u181[_Lid2].OutlineTransparency = 1 - u6.outlineBrightness
                                    end
                                    if _Main2 and not u181[_Main2] then
                                        local _Highlight12 = Instance.new('Highlight')

                                        _Highlight12.FillColor = Color3.fromRGB(255, 255, 0)
                                        _Highlight12.FillTransparency = u6.espBrightness
                                        _Highlight12.OutlineColor = Color3.fromRGB(255, 69, 19)
                                        _Highlight12.OutlineTransparency = 1 - u6.outlineBrightness
                                        _Highlight12.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                                        _Highlight12.Adornee = _Main2
                                        _Highlight12.Parent = _Main2
                                        u181[_Main2] = _Highlight12
                                    elseif _Main2 then
                                        if u181[_Main2] then
                                            u181[_Main2].OutlineTransparency = 1 - u6.outlineBrightness
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            elseif u6.espChest then
                local v396, v397, v398 = pairs(u181)

                while true do
                    local v399, v400 = v396(v397, v398)

                    if v399 == nil then
                        break
                    end

                    v398 = v399

                    local v401 = false

                    for v402 = 0, 100 do
                        local v403 = _Workspace.CurrentRooms:FindFirstChild(tostring(v402))

                        if v403 then
                            local _Sideroom8 = v403:FindFirstChild('Sideroom')

                            if _Sideroom8 then
                                local _Assets9 = _Sideroom8:FindFirstChild('Assets')

                                if _Assets9 then
                                    local _ChestBox2 = _Assets9:FindFirstChild('ChestBox')

                                    if _ChestBox2 then
                                        if _ChestBox2:FindFirstChild('Lid') == v399 or _ChestBox2:FindFirstChild('Main') == v399 then
                                            v401 = true

                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end

                    if not v401 then
                        v400:Destroy()

                        u181[v399] = nil
                    end
                end
            end
            if u6.espSmoothie then
                for v407 = 0, 100 do
                    local v408 = _Workspace.CurrentRooms:FindFirstChild(tostring(v407))

                    if v408 then
                        local _Assets10 = v408:FindFirstChild('Assets')

                        if _Assets10 then
                            local _SmoothieSpawner = _Assets10:FindFirstChild('SmoothieSpawner')

                            if _SmoothieSpawner then
                                local _Holder = _SmoothieSpawner:FindFirstChild('Holder')

                                if _Holder and not u187[_Holder] then
                                    local _Highlight13 = Instance.new('Highlight')

                                    _Highlight13.FillColor = Color3.fromRGB(0, 255, 0)
                                    _Highlight13.FillTransparency = u6.espBrightness
                                    _Highlight13.OutlineColor = Color3.fromRGB(0, 255, 0)
                                    _Highlight13.OutlineTransparency = 1 - u6.outlineBrightness
                                    _Highlight13.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                                    _Highlight13.Adornee = _Holder
                                    _Highlight13.Parent = _Holder
                                    u187[_Holder] = _Highlight13

                                    local _BillboardGui3 = Instance.new('BillboardGui')

                                    _BillboardGui3.Size = UDim2.new(0, 100, 0, 25)
                                    _BillboardGui3.StudsOffset = Vector3.new(0, 2, 0)
                                    _BillboardGui3.AlwaysOnTop = true
                                    _BillboardGui3.Adornee = _Holder
                                    _BillboardGui3.Parent = _Holder

                                    local _TextLabel3 = Instance.new('TextLabel')

                                    _TextLabel3.Size = UDim2.new(1, 0, 1, 0)
                                    _TextLabel3.BackgroundTransparency = 1
                                    _TextLabel3.Text = 'Smoothie'
                                    _TextLabel3.TextColor3 = Color3.fromRGB(0, 255, 0)
                                    _TextLabel3.TextStrokeTransparency = 0
                                    _TextLabel3.TextScaled = true
                                    _TextLabel3.Parent = _BillboardGui3
                                    u12[_Holder] = _BillboardGui3
                                elseif _Holder then
                                    if u187[_Holder] then
                                        u187[_Holder].OutlineTransparency = 1 - u6.outlineBrightness
                                    end
                                end
                            end
                        end
                    end
                end
            elseif u6.espSmoothie then
                local v415, v416, v417 = pairs(u187)

                while true do
                    local v418, v419 = v415(v416, v417)

                    if v418 == nil then
                        break
                    end

                    v417 = v418

                    local v420 = false

                    for v421 = 0, 100 do
                        local v422 = _Workspace.CurrentRooms:FindFirstChild(tostring(v421))

                        if v422 then
                            local _Assets11 = v422:FindFirstChild('Assets')

                            if _Assets11 then
                                local _SmoothieSpawner2 = _Assets11:FindFirstChild('SmoothieSpawner')

                                if _SmoothieSpawner2 then
                                    if _SmoothieSpawner2:FindFirstChild('Holder') == v418 then
                                        v420 = true

                                        break
                                    end
                                end
                            end
                        end
                    end

                    if not v420 then
                        v419:Destroy()

                        if u12[v418] then
                            u12[v418]:Destroy()
                        end

                        u187[v418] = nil
                        u12[v418] = nil
                    end
                end
            end
            if u6.espDeerGod or (u6.espRipper or (u6.espRebound or (u6.espRush or (u6.espSilence or (u6.espCease or (u6.espAmbush or u6.espA60Hardcore)))))) then
                local v425 = {}
                local v426 = {
                    name = 'Deer God',
                }
                local _DeerGod4 = _Workspace:FindFirstChild('Deer God')

                if _DeerGod4 then
                    _DeerGod4 = _Workspace['Deer God']:FindFirstChild('RushNew')
                end

                v426.object = _DeerGod4
                v426.color = Color3.fromRGB(138, 43, 226)
                v426.flag = u6.espDeerGod

                local v428 = {
                    name = 'Ripper',
                }
                local _Death4 = _Workspace:FindFirstChild('Death')

                if _Death4 then
                    _Death4 = _Workspace.Death:FindFirstChild('Ripe')
                end

                v428.object = _Death4
                v428.color = Color3.fromRGB(255, 0, 0)
                v428.flag = u6.espRipper

                local v430 = {
                    name = 'Rebound',
                }
                local _ReboundMoving4 = _Workspace:FindFirstChild('ReboundMoving')

                if _ReboundMoving4 then
                    _ReboundMoving4 = _Workspace.ReboundMoving:FindFirstChild('Rebound')
                end

                v430.object = _ReboundMoving4
                v430.color = Color3.fromRGB(0, 191, 255)
                v430.flag = u6.espRebound

                local v432 = {
                    name = 'Rush',
                }
                local _RushMoving4 = _Workspace:FindFirstChild('RushMoving')

                if _RushMoving4 then
                    _RushMoving4 = _Workspace.RushMoving:FindFirstChild('RushNew')
                end

                v432.object = _RushMoving4
                v432.color = Color3.fromRGB(128, 128, 128)
                v432.flag = u6.espRush

                local v434 = {
                    name = 'Silence',
                }
                local _Silence4 = _Workspace:FindFirstChild('Silence')

                if _Silence4 then
                    _Silence4 = _Workspace.Silence:FindFirstChild('RushNew')
                end

                v434.object = _Silence4
                v434.color = Color3.fromRGB(255, 255, 255)
                v434.flag = u6.espSilence

                local v436 = {
                    name = 'Cease',
                }
                local _RushCounterpart4 = _Workspace:FindFirstChild('RushCounterpart')

                if _RushCounterpart4 then
                    _RushCounterpart4 = _Workspace.RushCounterpart:FindFirstChild('HSUR')
                end

                v436.object = _RushCounterpart4
                v436.color = Color3.fromRGB(0, 0, 255)
                v436.flag = u6.espCease

                local v438 = {
                    name = 'Ambush',
                }
                local _AmbushMoving4 = _Workspace:FindFirstChild('AmbushMoving')

                if _AmbushMoving4 then
                    _AmbushMoving4 = _Workspace.AmbushMoving:FindFirstChild('RushNew')
                end

                v438.object = _AmbushMoving4
                v438.color = Color3.fromRGB(0, 255, 0)
                v438.flag = u6.espAmbush

                local v440 = {
                    name = 'A60 Hardcore',
                }
                local _A604 = _Workspace:FindFirstChild('A-60')

                if _A604 then
                    _A604 = _Workspace['A-60']:FindFirstChild('RushNew')
                end

                v440.object = _A604
                v440.color = Color3.fromRGB(255, 0, 0)
                v440.flag = u6.espA60Hardcore

                __set_list(v425, 1, {
                    v426,
                    v428,
                    v430,
                    v432,
                    v434,
                    v436,
                    v438,
                    v440,
                })

                local v442, v443, v444 = pairs(v425)

                while true do
                    local v445

                    v444, v445 = v442(v443, v444)

                    if v444 == nil then
                        break
                    end
                    if v445.object and v445.flag then
                        local v446 = u197[v445.object]

                        if v446 then
                            v446.TextLabel.Text = v445.name .. '\n\u{25cf}'
                        else
                            local _BillboardGui4 = Instance.new('BillboardGui')

                            _BillboardGui4.Size = UDim2.new(0, 100, 0, 50)
                            _BillboardGui4.StudsOffset = Vector3.new(0, 2, 0)
                            _BillboardGui4.AlwaysOnTop = true
                            _BillboardGui4.Adornee = v445.object
                            _BillboardGui4.Parent = game.Workspace

                            local _TextLabel4 = Instance.new('TextLabel')

                            _TextLabel4.Size = UDim2.new(1, 0, 1, 0)
                            _TextLabel4.BackgroundTransparency = 1
                            _TextLabel4.Text = v445.name .. '\n\u{25cf}'
                            _TextLabel4.TextColor3 = v445.color
                            _TextLabel4.TextStrokeTransparency = 0
                            _TextLabel4.TextScaled = true
                            _TextLabel4.Parent = _BillboardGui4
                            u197[v445.object] = _BillboardGui4
                        end
                    elseif u197[v445.object] then
                        u197[v445.object]:Destroy()

                        u197[v445.object] = nil
                    end
                end
            end

            u254 = (u254 + 1) % 101
        end

        _RunService.Heartbeat:Connect(function()
            if u6.espEnabled then
                u449()
            end
        end)
    end
else
    return
end

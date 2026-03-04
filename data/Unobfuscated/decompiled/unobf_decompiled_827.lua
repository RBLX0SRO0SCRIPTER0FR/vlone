
return (function(...)
    local u1 = {
        'W6zsIikNa0EVWLGKa7I=',
        'a7Zv696/mhzpjo==',
        'EiHc67Nh+yEYcqb3E69=',
        '',
        'aFGrx9G1X9ge',
        'VLNMxwv=',
        'x0v=',
        'jLQ5m0O=',
        'HFYrj2zV+JVFhDIwWn==',
        '3eUzVC5K3U==',
        'H7goI7c4',
        'cqzAEzEiVXFrWFHpcbU=',
        'IizqVn==',
        '2Je3oU==',
        'mf6qx76qIJEZILNz',
        '6SpQmS6rvFEzHS6yHS69vn==',
        'mScZxSo=',
        'j2EqmFHzHO==',
        'mL6QxwVz',
        'dwAUxU==',
        'HSGdH7beVJv=',
        'IfZZmU==',
        'H0cYHwp/H95oIJczWO==',
        'XFqn',
        'mLpdVSGQ',
        'JbGQVJEZHSpexSX=',
        'xSGZV2cqmLzdVo==',
        '3U==',
        'VwcbIU==',
        'x7pqWO==',
        'ILzq+Dv=',
        'HSpexSX=',
        'VfpQVn==',
        'HSGDH2sKxLm=',
        'cq66cDZD+yHbciEK',
        'k5Hp9HK2',
        'W9gL36VWEFQExqGL',
        'j9gXmiE072VwcScn7Ll=',
        'm9pAa76N6S9DhJOD',
        'JbGKxLEzaO==',
        '2D4Y3O==',
        'JbGRV7Y=',
        'JbGiIo==',
        'VaYiy8RR9Ol=',
        'X7prnfzgWipc7zpPhL+=',
        'H0VX6XZ669cX3XRY7Xm=',
        'nyZiV7ckW9VZWwX=',
        'ILzq',
        'kXxXmP7s4BQOMk4zESYtgDvvvs+vogjhh/Bvx/wZR5+=',
        'EDXocisKm7Kwn9Q9+U==',
        'mwErW7gi',
        '+CBe343J',
        'IfGdIfpq',
        'xS6d',
        'VfbZHSc5',
        'x0F=',
        'VJsrxwv=',
    }

    local function u3(p2)
        return u1[p2 + 3107]
    end

    local v4, v5, v6 = ipairs({
        {1, 57},
        {1, 50},
        {51, 57},
    })
    local v7 = u1

    while true do
        local v8

        v6, v8 = v4(v5, v6)

        if v6 == nil then
            break
        end

        while v8[1] < v8[2] do
            local v9 = v8[1]
            local v10 = v8[2]
            local v11 = v7[v8[2] ]
            local v12 = v7[v8[1] ]
            local v13 = v8[1] + 1

            v8[2] = v8[2] - 1
            v8[1] = v13
            v7[v10] = v12
            v7[v9] = v11
        end
    end

    local _insert = table.insert
    local _len = string.len
    local _floor = math.floor
    local v17 = type
    local _sub = string.sub
    local _char = string.char
    local _concat = table.concat
    local v21 = {
        D = 51,
        ['5'] = 40,
        t = 62,
        V = 25,
        ['2'] = 7,
        Q = 45,
        G = 61,
        k = 1,
        r = 50,
        T = 31,
        ['7'] = 22,
        y = 35,
        B = 15,
        ['0'] = 3,
        j = 18,
        H = 29,
        v = 8,
        W = 26,
        N = 49,
        Y = 56,
        Z = 33,
        A = 10,
        S = 6,
        J = 23,
        ['9'] = 36,
        l = 60,
        O = 0,
        ['/'] = 58,
        K = 41,
        g = 57,
        U = 32,
        M = 47,
        ['1'] = 11,
        I = 24,
        s = 9,
        w = 55,
        ['4'] = 43,
        ['6'] = 21,
        u = 59,
        n = 16,
        R = 44,
        ['+'] = 12,
        o = 48,
        p = 5,
        e = 34,
        ['3'] = 14,
        F = 4,
        b = 53,
        z = 37,
        L = 38,
        m = 28,
        f = 54,
        c = 13,
        a = 30,
        q = 52,
        C = 2,
        ['8'] = 63,
        X = 20,
        d = 46,
        x = 27,
        h = 19,
        i = 39,
        P = 42,
        E = 17,
    }

    for v32 = 1, #v7 do
        local v23 = v7[v32]

        if v17(v23) == 'string' then
            local v24 = _len(v23)
            local v25 = v32
            local v26 = 1
            local v27 = {}
            local v28 = 0
            local v29 = 0

            while v26 <= v24 do
                local v30 = _sub(v23, v26, v26)
                local v31 = v21[v30]

                if v31 then
                    v28 = v28 + v31 * 64 ^ (3 - v29)
                    v29 = v29 + 1

                    if v29 == 4 then
                        _insert(v27, _char(_floor(v28 / 65536), _floor(v28 % 65536 / 256), v28 % 256))

                        v28 = 0
                        v29 = 0
                    end
                elseif v30 == '=' then
                    _insert(v27, _char(_floor(v28 / 65536)))

                    if v24 <= v26 or _sub(v23, v26 + 1, v26 + 1) ~= '=' then
                        _insert(v27, _char(_floor(v28 % 65536 / 256)))
                    end

                    break
                end

                v26 = v26 + 1
            end

            v7[v32] = _concat(v27)

            local v32 = v25
        end
    end

    return (function(p33, p34, p35, p36, p37, _, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, _, p51)
        local function v52()
            p43 = p43 + 1
            p40[p43] = 1

            return p43
        end
        local function v55(p53)
            p40[p53] = p40[p53] - 1

            if p40[p53] == 0 then
                local v54 = p40

                p47[p53] = nil
                v54[p53] = nil
            end
        end
        local function v59(p56, p57)
            local u58 = p39(p57)

            return function(...)
                return p49(p56, {...}, p57, u58)
            end
        end
        local function v67(p60)
            for v61 = 1, #p60 do
                p40[p60[v61] ] = p40[p60[v61] ] + 1
            end

            if not p35 then
                return p36({}, {
                    [u3(-3071)] = p51,
                    [u3(-3074)] = p60,
                    [u3(-3072)] = function()
                        return 455094
                    end,
                })
            end

            local v62 = p35(true)
            local v63 = p37(v62)
            local v64 = u3(-3074)
            local v65 = u3(-3071)
            local v66 = p51

            v63[u3(-3072)] = function()
                return 455094
            end
            v63[v65] = v66
            v63[v64] = p60

            return v62
        end
        local function v76(p68, p69)
            local u70 = p39(p69)

            return function(p71, p72, p73, p74, p75)
                return p49(p68, {
                    p71,
                    p72,
                    p73,
                    p74,
                    p75,
                }, p69, u70)
            end
        end
        local function v80(p77, p78)
            local u79 = p39(p78)

            return function()
                return p49(p77, {}, p78, u79)
            end
        end
        local function v85(p81, p82)
            local u83 = p39(p82)

            return function(p84)
                return p49(p81, {p84}, p82, u83)
            end
        end
        local function v239(p86, p87, p88, p89)
            local v90 = nil
            local v91 = nil
            local v92 = nil
            local v93 = nil
            local v94 = nil
            local v95 = nil
            local v96 = nil
            local v97 = nil
            local v98 = nil
            local v99 = nil
            local v100 = nil
            local v101 = nil
            local v102 = nil
            local v103 = nil
            local v104 = nil
            local v105 = nil
            local v106 = nil
            local v107 = nil
            local v108 = nil
            local v109 = nil
            local v110 = nil
            local v111 = nil
            local v112 = nil
            local v113 = nil
            local v114 = nil
            local v115 = nil
            local v116 = nil
            local v117 = nil
            local v118 = nil

            while p86 do
                if p86 < 9881935 then
                    if p86 < 5451670 then
                        if p86 < 2802604 then
                            if p86 < 1372430 then
                                if p86 < 646969 then
                                    if p86 < 570682 then
                                        if p86 < 389771 then
                                            v92 = u3(-3058)

                                            local v119 = p33[u3(-3080)]

                                            v113 = p33[v92]
                                            v96 = v119(v113)
                                            p33[u3(-3050)] = v96
                                            p86 = 8190553
                                        else
                                            p86 = 14740139
                                        end
                                    else
                                        v103 = 101

                                        local v120 = (p47[p88[2] ] * v103 + 8108167958207) % 35184372088832

                                        v104 = 1
                                        p47[p88[2] ] = v120
                                        v101 = p47[p88[3] ]
                                        v93 = v101 ~= v104
                                        p86 = 4404899
                                    end
                                elseif p86 < 881887 then
                                    v105 = u3(-3103)
                                    v93 = p33[v105]
                                    v116 = v93
                                    p86 = 7732504
                                else
                                    p47[v104] = v93
                                    p86 = 15832020
                                end
                            elseif p86 < 1529716 then
                                if p86 < 1472189 then
                                    if p86 < 1465367 then
                                        v104 = p87[2]
                                        v103 = p47[p88[1] ]
                                        v101 = p87[1]
                                        p86 = v103[v104] and 4731989 or 14924604
                                    else
                                        local v121 = p47[p88[3] ] % 32
                                        local v122 = p47[p88[4] ]
                                        local v123 = p47[p88[2] ]

                                        v115 = p47[p88[3] ] - v121
                                        v98 = 32
                                        v97 = v115 / v98

                                        local v124 = v122(v123 / 2 ^ (13 - v97)) % 4294967296 / 2 ^ v121

                                        v106 = 256

                                        local v125 = p47[p88[4] ](v124 % 1 * 4294967296) + p47[p88[4] ](v124)
                                        local v126 = v125 % 65536
                                        local v127 = (v125 - v126) / 65536
                                        local v128 = v126 % 256
                                        local v129 = (v126 - v128) / 256
                                        local v130 = v127 % 256

                                        v105 = {
                                            v128,
                                            v129,
                                            v130,
                                            (v127 - v130) / v106,
                                        }
                                        p47[p88[1] ] = v105
                                        v90 = nil
                                        v91 = nil
                                        v99 = nil
                                        v101 = nil
                                        v103 = nil
                                        v104 = nil
                                        v112 = nil
                                        v116 = nil
                                        p86 = 12540208
                                        v117 = nil
                                    end
                                else
                                    p86 = p33[u3(-3056)]
                                    v93 = {}
                                end
                            elseif p86 < 1659128 then
                                local v131 = p33[u3(-3093)]
                                local v132 = u3(-3097)
                                local v133 = p47[p88[4] ]
                                local v134 = p33[u3(-3080)]

                                v116 = p45(10597749, {})
                                v99 = {
                                    p33[v132](v116),
                                }
                                v112 = {
                                    p34(v99),
                                }
                                v91 = 2
                                v90 = v112[v91]
                                v117 = v134(v90)
                                v103 = u3(-3104)
                                v101 = v131(p34({
                                    v133(v117, v103)(),
                                }))
                                v93 = p47[p88[5] ]
                                v104 = v93
                                p86 = v93 and 8457553 or 9554402
                            else
                                v117 = p47[p88[9] ]
                                v104 = 1
                                v90 = 1
                                v112 = v90 < 0
                                v103 = v104 - v90
                                v101 = {}
                                p86 = 12750116
                            end
                        elseif p86 < 4585627 then
                            if p86 < 4375072 then
                                if p86 < 3656694 then
                                    if p86 < 3415222 then
                                        v116 = 255
                                        v99 = 0
                                        v91 = p47[p88[1] ](v99, v116)
                                        v101[v103] = v91
                                        v104 = nil
                                        p86 = 12750116
                                    else
                                        v107 = v111[1]
                                        v114 = v107
                                        p86 = 4618156
                                    end
                                else
                                    v107 = p47[v104]
                                    v114 = v107
                                    p86 = v107 and 3504072 or 4618156
                                end
                            elseif p86 < 4476289 then
                                v103 = 220
                                v101 = p47[p88[3] ] * v103
                                v104 = 257
                                v93 = v101 % v104
                                p47[p88[3] ] = v93
                                p86 = 16390436
                            else
                                v95 = v106 == v97
                                v102 = v95
                                p86 = 5671705
                            end
                        elseif p86 < 5293815 then
                            if p86 < 4831284 then
                                if p86 < 4694333 then
                                    p47[v104] = v107
                                    v106 = (v106 + v111[p47[v109] + 1]) % 256
                                    v97 = (v97 + p47[v108]) % 256
                                    v114 = v97
                                    p86 = 15832020
                                else
                                    p86 = 15410355
                                end
                            else
                                v104 = u3(-3055)
                                v103 = 5122922
                                v101 = 16769596 - v104 ^ v103
                                v93 = {
                                    u3(-3067) / v101,
                                }
                                p86 = p33[u3(-3091)]
                            end
                        elseif p86 < 5435056 then
                            v115[v94] = v94
                            v108 = v94
                            v98 = nil
                            p86 = 7640037
                        else
                            local v135 = p33[u3(-3050)]

                            v113 = u3(-3058)
                            p33[v113] = v135
                            p86 = 8190553
                        end
                    elseif p86 < 7673512 then
                        if p86 < 7000039 then
                            if p86 < 5704899 then
                                if p86 < 5665496 then
                                    if p86 < 5454721 then
                                        local v136 = p46()

                                        p47[v136] = {}
                                        v118 = u3(-3074)

                                        local v137 = p46()

                                        v108 = {}

                                        local v138 = p41(7531312, {
                                            v136,
                                            v116,
                                            v105,
                                            v90,
                                        })

                                        p48(v90)

                                        p47[v137] = v138
                                        v111 = u3(-3088)

                                        local v139 = u3(-3099)
                                        local v140 = p46()

                                        p47[v140] = {}

                                        local v141 = u3(-3100)
                                        local v142 = p33[v139]

                                        v110 = p47[v140]
                                        v109 = {
                                            [v118] = v110,
                                            [v111] = nil,
                                        }
                                        v100 = v142(v108, v109)

                                        local v143 = u3(-3063)

                                        v103 = p44(1465093, {
                                            v140,
                                            v136,
                                            v97,
                                            v116,
                                            v105,
                                            v137,
                                        })

                                        p48(v105)

                                        local v144 = p33[v143]

                                        p48(v116)

                                        v98 = p48(v137)
                                        v94 = p48(v136)
                                        v97 = p48(v97)
                                        v92 = p48(v140)

                                        local v145 = v100[v103(v141, 20472551843133)]
                                        local v146 = u3(-3063)
                                        local v147 = u3(-3094)
                                        local v148 = v144[v145]

                                        v106 = 16530657598993
                                        v90 = p46()
                                        p47[v90] = v148

                                        local v149 = p33[v146][v100[v103(v147, 394669752503)] ]

                                        v112 = p46()

                                        local v150 = u3(-3063)
                                        local v151 = u3(-3090)

                                        p47[v112] = v149

                                        local v152 = p33[v150]
                                        local v153 = v103(v151, v106)

                                        v105 = u3(-3083)

                                        local v154 = v152[v100[v153] ]

                                        v91 = p46()
                                        p47[v91] = v154
                                        v116 = p33[v105]
                                        v117 = v116
                                        v113 = v103
                                        v104 = v100
                                        v99 = p86
                                        v115 = nil
                                        p86 = v116 and 8692341 or 11629774
                                    else
                                        p47[p88[1] ] = true
                                        p86 = p33[u3(-3076)]
                                        v93 = {}
                                    end
                                else
                                    p47[v104] = v95
                                    p86 = p47[v104] and 8504438 or 458120
                                end
                            elseif p86 < 6487280 then
                                v112 = (p33[u3(-3063)][u3(-3101)](v101, v105) + p47[p88[6] ]() + v112) % 256
                                v94 = v103[v104]
                                v96 = 1
                                v102 = v112 + v96
                                v95 = v117[v102]
                                v98 = v94 .. v95
                                v103[v104] = v98
                                v115 = v112
                                v99 = nil
                                p86 = 13012778
                            else
                                p86 = p47[p88[7] ] and 11338875 or 2167633
                            end
                        elseif p86 < 7443795 then
                            if p86 < 7362513 then
                                if p86 < 7231566 then
                                    p86 = 15392177
                                else
                                    local v155 = u3(-3058)
                                    local v156 = p33[u3(-3050)]

                                    v93 = p33[v155]
                                    p33[u3(-3058)] = v156
                                    p33[u3(-3050)] = v93
                                    v101 = p47[p88[1] ]
                                    v104 = v101()
                                    p86 = 15392177
                                end
                            else
                                local v157 = p47[p88[1] ]

                                v116 = p47[p88[2] ]

                                local v158 = p47[p88[3] ]

                                v94 = p47[p88[4] ](p34({
                                    p47[p88[5] ](v101, v117, v117 + 1),
                                }))
                                v98 = p47[p88[4] ]
                                v102 = p47[p88[5] ]
                                v113 = 1 + v117 % #v104
                                v118 = #v104
                                v109 = v117 % v118
                                v100 = 1 + v109
                                v108 = 1
                                v92 = v100 + v108
                                v96 = {
                                    v102(v104, v113, v92),
                                }
                                v95 = {
                                    v98(p34(v96)),
                                }
                                v115 = v158(v94, p34(v95))
                                v97 = 256
                                v106 = v115 % v97
                                v105 = {
                                    v116(v106),
                                }
                                v93 = v157(v103, p34(v105))
                                v99 = nil
                                p86 = 13370919
                            end
                        elseif p86 < 7531982 then
                            v93 = #p47[p88[1] ]
                            v101 = 0
                            p86 = v93 == v101 and 579807 or 12540208
                        else
                            v94 = v94 + v92

                            local v159 = v94 <= v113
                            local v160 = not v100

                            if not v160 then
                                v159 = v160
                            end

                            local v161 = v113 <= v94

                            if not v100 then
                                v161 = v100
                            end

                            local v162 = v161 or v159

                            v108 = 5377839

                            if v162 then
                                v162 = v108
                            end

                            v98 = 15770451
                            p86 = v162 or v98
                        end
                    elseif p86 < 8497301 then
                        if p86 < 7999401 then
                            if p86 < 7908280 then
                                if p86 < 7711430 then
                                    p86 = 12505172 or 14740139
                                else
                                    v116 = p46()

                                    local v163 = p50(5241026, {})

                                    p47[v116] = v93

                                    local v164 = u3(-3097)
                                    local v165 = p47[v91](3, 65)

                                    v105 = p46()
                                    p47[v105] = v165

                                    local v166 = {
                                        p33[v164](v163),
                                    }
                                    local v167 = u3(-3080)

                                    v115 = {
                                        p34(v166),
                                    }
                                    v98 = v115[2]

                                    local v168 = p33[u3(-3093)](p34({
                                        p47[v103](p33[v167](v98), (u3(-3104)))(),
                                    }))

                                    v94 = p46()
                                    p47[v94] = v168
                                    v93 = 1
                                    v102 = p47[v105]
                                    v96 = 1
                                    v113 = v96 < 0
                                    v95 = v93 - v96
                                    v97 = 0
                                    v106 = 0
                                    p86 = 13127080
                                end
                            else
                                v93 = v116
                                p86 = v116 and 7732504 or 719136
                            end
                        elseif p86 < 8400743 then
                            p86 = 14296588
                        else
                            v103 = p47[p88[6] ]
                            v93 = v103 == v101
                            v104 = v93
                            p86 = 9554402
                        end
                    elseif p86 < 9097695 then
                        if p86 < 8556439 then
                            p86 = 15957032
                        else
                            local v169 = v117[v104[v103(u3(-3073), 19297183638297)] ]
                            local v170 = p46()

                            p47[v170] = v169

                            local v171 = u3(-3082)
                            local v172 = u3(-3078)
                            local v173 = p33[v171]
                            local v174 = v103(v172, 10120359039592)
                            local v175 = u3(-3062)
                            local v176 = v173[v104[v174] ]
                            local v177 = u3(-3082)
                            local v178 = p46()

                            p47[v178] = v176

                            local v179 = p33[v177]
                            local v180 = v104[v103(v175, 7738962742803)]
                            local v181 = u3(-3087)
                            local v182 = v179[v180]
                            local v183 = u3(-3081)
                            local v184 = p46()

                            p47[v184] = v182

                            local v185 = p42(14457444, {
                                v184,
                                v90,
                                v170,
                                v112,
                                v91,
                                v178,
                            })
                            local v186 = p33[v181]

                            v91 = p48(v91)

                            local v187 = u3(-3065)

                            v106 = p48(v184)
                            v98 = p33[v183]

                            local v188 = v103(v187, 29558846813636)

                            v112 = p48(v112)
                            v118 = u3(-3070)
                            v110 = 17469196771270
                            v116 = p48(v170)

                            local v189 = v104[v188]

                            v109 = v103(v118, v110)
                            v105 = p48(v178)
                            v108 = v104[v109]
                            v113 = {
                                v185(v189, v108),
                            }
                            v92 = v98[u3(-3096)]
                            v90 = p48(v90)
                            v94 = {
                                v92(v98, p34(v113)),
                            }
                            v115 = v186(p34(v94))
                            v97 = v115()
                            p86 = p33[u3(-3077)]
                            v93 = {}
                            v99 = nil
                            v103 = nil
                            v104 = nil
                            v117 = nil
                        end
                    elseif p86 < 9210718 then
                        p86 = v93 and 1600624 or 6883803
                    else
                        p47[p88[5] ] = v93
                        v101 = nil
                        p86 = 6883803
                    end
                elseif p86 < 13841956 then
                    if p86 < 12510338 then
                        if p86 < 11353536 then
                            if p86 < 10537527 then
                                if p86 < 10469807 then
                                    if p86 < 10151793 then
                                        v91 = nil
                                        v112 = nil
                                        p86 = 15410355
                                        v117 = nil
                                    else
                                        v92 = p46()

                                        local v190 = u3(-3084)

                                        p47[v92] = v95

                                        local v191 = p33[v190][u3(-3089)](1, 100)

                                        v100 = p46()
                                        p47[v100] = v191

                                        local v192 = p47[v91]
                                        local v193 = u3(-3080)
                                        local v194 = v192(0, 255)

                                        v108 = p46()
                                        p47[v108] = v194

                                        local v195 = p47[v91](1, p47[v100])

                                        v109 = p46()
                                        p47[v109] = v195

                                        local v196 = p47[v91](1, 2) == 1
                                        local v197 = u3(-3086)
                                        local v198 = u3(-3104)

                                        v118 = p46()
                                        p47[v118] = v196

                                        local v199 = p33[v193]
                                        local v200 = {
                                            p47[v91](0, 10000),
                                        }
                                        local v201 = u3(-3085)
                                        local v202 = v199(p34(v200))

                                        v114 = u3(-3086)

                                        local v203 = v98[v201](v98, v198, v197 .. v202 .. v114)
                                        local v204 = u3(-3097)

                                        v110 = p46()
                                        v107 = p42(11380626, {
                                            v91,
                                            v92,
                                            v105,
                                            v103,
                                            v104,
                                            v94,
                                            v118,
                                            v110,
                                            v100,
                                            v109,
                                            v108,
                                            v116,
                                        })
                                        p47[v110] = v203
                                        v93 = p33[v204]
                                        v111 = {
                                            p34({
                                                v93(v107),
                                            }),
                                        }
                                        p86 = p47[v118] and 10491486 or 4061497
                                    end
                                else
                                    v93 = p47[v104]
                                    v107 = v93
                                    p86 = v93 and 13750853 or 1167379
                                end
                            elseif p86 < 11121773 then
                                v104 = u3(-3052)
                                v103 = 4470024
                                v101 = 12127681 - v104 ^ v103
                                v93 = {
                                    u3(-3106) / v101,
                                }
                                p86 = p33[u3(-3075)]
                            else
                                local v205 = p33[u3(-3057)]

                                v104 = p47[p88[8] ]
                                v103 = 0
                                v101 = v205(v104, v103)
                                p86 = 2167633
                            end
                        elseif p86 < 12033700 then
                            if p86 < 11641754 then
                                if p86 < 11403774 then
                                    v117 = 1
                                    v90 = 2
                                    v103 = p47[p88[1] ](v117, v90)
                                    v104 = 1
                                    v93 = v103 == v104
                                    v101 = v93
                                    p86 = v93 and 9149920 or 16103042
                                else
                                    v105 = u3(-3066)
                                    v116 = p33[v105]
                                    v117 = v116
                                    p86 = 8692341
                                end
                            else
                                v93 = v107
                                p86 = 1167379
                            end
                        elseif p86 < 12492235 then
                            local v206 = v112(v115, (v117(1, #v115)))

                            v113 = p47[v97]
                            v108 = 1
                            v100 = v206 - v108
                            v92 = v91(v100)
                            v113[v206] = v92
                            v94 = nil
                            v98 = nil
                            p86 = 12889219
                        else
                            p86 = 14296588
                        end
                    elseif p86 < 13106766 then
                        if p86 < 12931434 then
                            if p86 < 12844389 then
                                if p86 < 12689388 then
                                    p86 = p33[u3(-3079)]
                                    v101 = p33[u3(-3082)][u3(-3095)]
                                    v103 = p47[p88[1] ]
                                    v104 = {
                                        v101(v103),
                                    }
                                    v93 = {
                                        p34(v104),
                                    }
                                else
                                    v103 = v103 + v90

                                    local v207 = v103 <= v117
                                    local v208 = not v112

                                    if not v208 then
                                        v207 = v208
                                    end

                                    local v209 = v117 <= v103

                                    if not v112 then
                                        v209 = v112
                                    end

                                    local v210 = v209 or v207

                                    v91 = 2832732

                                    if v210 then
                                        v210 = v91
                                    end

                                    v104 = 15560324
                                    p86 = v210 or v104
                                end
                            else
                                v94 = #v115
                                v113 = 0
                                v98 = v94 == v113
                                p86 = v98 and 5451705 or 12130766
                            end
                        elseif p86 < 12949472 then
                            v107 = v111[2] == p47[v110]
                            p86 = 11708035
                        else
                            local v211 = not v97

                            v105 = v105 + v106

                            local v212 = v105 <= v116

                            if not v211 then
                                v212 = v211
                            end

                            local v213 = v116 <= v105

                            if not v97 then
                                v213 = v97
                            end

                            local v214 = v213 or v212

                            v115 = 5787424

                            if v214 then
                                v214 = v115
                            end

                            v99 = 10109829
                            p86 = v214 or v99
                        end
                    elseif p86 < 13443048 then
                        if p86 < 13329050 then
                            if p86 < 13198917 then
                                v95 = v95 + v96

                                local v215 = v95 <= v102
                                local v216 = not v113

                                if not v216 then
                                    v215 = v216
                                end

                                local v217 = v102 <= v95

                                if not v113 then
                                    v217 = v113
                                end

                                local v218 = v217 or v215

                                v92 = 10268607

                                if v218 then
                                    v218 = v92
                                end

                                v93 = 16351247
                                p86 = v218 or v93
                            else
                                local v219 = p33[u3(-3057)]

                                v101 = u3(-3098)

                                v219(v101)

                                p86 = p33[u3(-3105)]
                                v93 = {}
                            end
                        else
                            v117 = v117 + v112

                            local v220 = v117 <= v90
                            local v221 = not v91

                            if not v221 then
                                v220 = v221
                            end

                            local v222 = v90 <= v117

                            if not v91 then
                                v222 = v91
                            end

                            local v223 = v222 or v220

                            v99 = 7401254

                            if v223 then
                                v223 = v99
                            end

                            v93 = 15586769
                            p86 = v223 or v93
                        end
                    elseif p86 < 13709629 then
                        v93 = p47[v90]
                        v112 = v93
                        p86 = 16058157
                    else
                        v107 = v111[1] == false
                        v114 = p86
                        p86 = v107 and 12937820 or 11708035
                    end
                elseif p86 < 15793306 then
                    if p86 < 15131500 then
                        if p86 < 14692274 then
                            if p86 < 14430547 then
                                if p86 < 14228526 then
                                    v104 = p46()
                                    v117 = p46()

                                    local v224 = u3(-3063)

                                    p47[v104] = true

                                    local v225 = p33[v224][u3(-3059)]

                                    v103 = p46()
                                    p47[v103] = v225
                                    p47[v117] = p50(13217580, {})

                                    local v226 = u3(-3097)

                                    v90 = p46()
                                    p47[v90] = false
                                    v112 = p33[v226]
                                    v99 = p45(5637265, {v90})
                                    v91 = v112(v99)
                                    v101 = p87
                                    v93 = v91
                                    p86 = v91 and 13515920 or 16058157
                                else
                                    p86 = 15810628 or 15793653
                                end
                            else
                                v104 = p87[2]
                                v93 = 1
                                v101 = p87[1]
                                v90 = #v101
                                v112 = 1
                                v91 = v112 < 0
                                v117 = v93 - v112
                                v103 = {}
                                p86 = 13370919
                            end
                        elseif p86 < 14886150 then
                            v102 = {
                                p50(7014637, {v117})(),
                            }
                            p86 = p33[u3(-3069)]
                            v93 = {
                                p34(v102),
                            }
                        else
                            local v227 = u3(-3063)

                            v106 = 1
                            p47[p88[2] ] = {}
                            v117 = p47[p88[3] ]
                            v93 = v104 % 35184372088832
                            p47[p88[4] ] = v93
                            v90 = v104 % 255 + 2
                            p47[p88[5] ] = v90
                            v91 = p33[v227][u3(-3060)](v101)
                            v103[v104] = u3(-3053)
                            v99 = 1
                            v97 = v106 < 0
                            v105 = v99 - v106
                            v116 = v91
                            v112 = 73
                            p86 = 13012778
                        end
                    elseif p86 < 15570091 then
                        if p86 < 15490574 then
                            if p86 < 15404491 then
                                p86 = 7349037 or 1473040
                            else
                                p86 = p33[u3(-3068)]
                                v93 = {v104}
                            end
                        else
                            v101[p47[p88[10] ] ] = p47[p88[11] ]
                            v104 = {
                                p47[p88[12] ](v101),
                            }
                            v93 = {
                                p34(v104),
                            }
                            p86 = p33[u3(-3102)]
                        end
                    elseif p86 < 15705435 then
                        local v228 = {
                            p47[p88[6] ](v103),
                        }

                        p86 = p33[u3(-3054)]
                        v93 = {
                            p34(v228),
                        }
                    else
                        v94 = #v115
                        v113 = 0
                        v98 = v94 == v113
                        p86 = 12130766
                    end
                elseif p86 < 16041178 then
                    if p86 < 15832957 then
                        if p86 < 15827602 then
                            if p86 < 15794271 then
                                p86 = p33[u3(-3064)]
                                v93 = {}
                            else
                                v102 = p47[v91](1, 6)

                                local v229 = u3(-3050)
                                local v230 = u3(-3050)

                                p33[v229] = v102
                                v96 = p33[v230]
                                v113 = 2
                                p86 = v113 < v96 and 195009 or 5451601
                            end
                        else
                            v108 = p48(v108)
                            v92 = p48(v92)
                            v109 = p48(v109)
                            v118 = p48(v118)
                            v110 = p48(v110)
                            v100 = p48(v100)
                            v111 = nil
                            p86 = 13127080
                        end
                    elseif p86 < 15977830 then
                        p48(v105)
                        p48(v90)
                        p48(v91)
                        p48(v116)
                        p48(v103)
                        p48(v104)

                        v105 = p46()

                        p48(v117)

                        local v231 = u3(-3063)
                        local v232 = u3(-3084)

                        p48(v94)

                        local v233 = p33[u3(-3084)]
                        local v234 = u3(-3051)
                        local v235 = u3(-3082)
                        local v236 = v233[v234]

                        v90 = p46()
                        v98 = 1
                        p47[v90] = v236
                        v117 = p33[v232][u3(-3089)]
                        v112 = p33[v235][u3(-3095)]
                        v91 = p33[v231][u3(-3092)]
                        v116 = p46()
                        p47[v116] = 0
                        v97 = p46()
                        p47[v105] = 2
                        p47[v97] = {}
                        v92 = 1
                        v100 = v92 < 0
                        v94 = v98 - v92
                        v99 = {}
                        v103 = nil
                        v104 = nil
                        v106 = 0
                        v113 = 256
                        v115 = {}
                        p86 = 7640037
                    else
                        v97 = p33[u3(-3082)]
                        v115 = u3(-3103)
                        v106 = v97[v115]
                        v116 = v106
                        p86 = 7915440
                    end
                elseif p86 < 16275842 then
                    if p86 < 16071652 then
                        local v237 = p33[u3(-3084)][u3(-3089)]

                        v91 = p46()
                        p47[v91] = v237

                        local v238 = p33[u3(-3082)]

                        v99 = v238[u3(-3061)]
                        v97 = u3(-3082)
                        v106 = p33[v97]
                        v116 = v106
                        v112 = v93
                        v93 = v238
                        v105 = v99
                        p86 = v106 and 16004217 or 7915440
                    else
                        v104 = p47[p88[2] ]
                        v103 = p47[p88[3] ]
                        v93 = v104 == v103
                        v101 = v93
                        p86 = 9149920
                    end
                elseif p86 < 16357041 then
                    v95 = p47[v104]
                    v102 = v95
                    p86 = v95 and 4485221 or 5671705
                else
                    v104 = p47[p88[3] ]
                    v103 = 1
                    v101 = v104 ~= v103
                    p86 = v101 and 1466454 or 4404899
                end
            end

            local _ = #p89

            return p34(v93)
        end
        local function _(p240)
            local v241 = p240[1]
            local v242 = 1

            while v241 do
                local v243 = p40
                local v244 = p40[v241] - 1

                v242 = v242 + 1
                v243[v241] = v244

                if p40[v241] == 0 then
                    local v245 = p40

                    p47[v241] = nil
                    v245[v241] = nil
                end

                v241 = p240[v242]
            end
        end
        local function _(p246, p247)
            local u248 = p39(p247)

            return function(p249, p250, p251, p252, p253, p254, p255)
                return p49(p246, {
                    p249,
                    p250,
                    p251,
                    p252,
                    p253,
                    p254,
                    p255,
                }, p247, u248)
            end
        end
        local function _(p256, p257)
            local u258 = p39(p257)

            return function(p259, p260, p261)
                return p49(p256, {p259, p260, p261}, p257, u258)
            end
        end

        local _ = {}
        local _ = v239
        local _ = v85
        local _ = v80
        local _ = {}
        local _ = v76
        local _ = 0
        local _ = v67
        local _ = v55
        local _ = v52

        return v59(14026846, {})(p34(p38))
    end)(getfenv and getfenv() or _ENV, unpack or table[u3(-3103)], newproxy, setmetatable, getmetatable, select, {...})
end)(...)

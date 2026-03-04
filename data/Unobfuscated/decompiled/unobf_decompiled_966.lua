
local u1 = {
    rs = game:GetService('RunService'),
}

return function(p2, p3)
    local v4 = p3 or game:HttpGet(p2)

    print(p2, v4)

    local v5 = {}

    Color3.fromRGB(255, 255, 255)

    local u6 = {}

    u6.__index = u6

    local u36 = {
        IDAT = function(p7, p8)
            local _CRC = p8.CRC
            local v10 = p7.Hash or 0
            local _Buffer = p8.Data.Buffer

            p7.Hash = bit32.bxor(v10, _CRC)
            p7.ZlibStream = p7.ZlibStream .. _Buffer
        end,
        IEND = function(p12)
            p12.Reading = nil
        end,
        IHDR = function(p13, p14)
            local _Data = p14.Data

            p13.Width = _Data:ReadInt32()
            p13.Height = _Data:ReadInt32()
            p13.BitDepth = _Data:ReadByte()
            p13.ColorType = _Data:ReadByte()
            p13.Methods = {
                Compression = _Data:ReadByte(),
                Filtering = _Data:ReadByte(),
                Interlace = _Data:ReadByte(),
            }
        end,
        PLTE = function(p16, p17)
            if not p16.Palette then
                p16.Palette = {}
            end

            local v18 = p17.Data:ReadAllBytes()

            if #v18 % 3 ~= 0 then
                error('PNG - Invalid PLTE chunk.')
            end

            for v19 = 1, #v18, 3 do
                local v20 = v18[v19]
                local v21 = v18[v19 + 1]
                local v22 = v18[v19 + 2]
                local v23 = Color3.fromRGB(v20, v21, v22)
                local v24 = #p16.Palette + 1

                p16.Palette[v24] = v23
            end
        end,
        bKGD = function(p25, p26)
            local _Data2 = p26.Data
            local _BitDepth = p25.BitDepth
            local _ColorType = p25.ColorType
            local v30 = 2 ^ _BitDepth - 1

            if _ColorType == 3 then
                local v31 = _Data2:ReadByte()

                p25.BackgroundColor = p25.Palette[v31]
            elseif _ColorType == 0 or _ColorType == 4 then
                local v32 = _Data2:ReadUInt16() / v30

                p25.BackgroundColor = Color3.fromHSV(0, 0, v32)
            elseif _ColorType == 2 or _ColorType == 6 then
                local v33 = _Data2:ReadUInt16() / v30
                local v34 = _Data2:ReadUInt16() / v30
                local v35 = _Data2:ReadUInt16() / v30

                p25.BackgroundColor = Color3.new(v33, v34, v35)
            end
        end,
    }
    local u37 = {
        'White',
        'Red',
        'Green',
        'Blue',
    }

    function u36.cHRM(p38, p39)
        local _Data3 = p39.Data
        local v41 = {}

        for v42 = 1, 4 do
            v41[u37[v42] ] = {
                _Data3:ReadUInt32() / 100000,
                _Data3:ReadUInt32() / 100000,
            }
        end

        p38.Chromaticity = v41
    end
    function u36.gAMA(p43, p44)
        p43.Gamma = p44.Data:ReadUInt32() / 100000
    end
    function u36.sRGB(p45, p46)
        p45.RenderIntent = p46.Data:ReadByte()
    end
    function u36.tEXt(p47, p48)
        local v49, v50, v51 = p48.Data:IterateBytes()
        local v52 = ''
        local v53 = ''

        while true do
            v51 = v49(v50, v51)

            if v51 == nil then
                break
            end

            local v54 = string.char(v51)

            if v54 == '\0' then
                v53 = v52
                v52 = ''
            else
                v52 = v52 .. v54
            end
        end

        p47.Metadata[v53] = v52
    end
    function u36.tIME(p55, p56)
        local _Data4 = p56.Data

        p55.TimeStamp = {
            Year = _Data4:ReadUInt16(),
            Month = _Data4:ReadByte(),
            Day = _Data4:ReadByte(),
            Hour = _Data4:ReadByte(),
            Minute = _Data4:ReadByte(),
            Second = _Data4:ReadByte(),
        }
    end
    function u36.tRNS(p58, p59)
        local _Data5 = p59.Data
        local _BitDepth2 = p58.BitDepth
        local _ColorType2 = p58.ColorType
        local v63 = 2 ^ _BitDepth2 - 1

        if _ColorType2 == 3 then
            local v64 = {}

            for v65 = 1, #p58.Palette do
                v64[v65] = _Data5:ReadByte() or 255
            end

            p58.AlphaData = v64
        elseif _ColorType2 == 0 then
            p58.Alpha = _Data5:ReadUInt16() / v63
        elseif _ColorType2 == 2 then
            local v66 = _Data5:ReadUInt16() / v63
            local v67 = _Data5:ReadUInt16() / v63
            local v68 = _Data5:ReadUInt16() / v63

            p58.Alpha = Color3.new(v66, v67, v68)
        end
    end

    local u69 = {}
    local _band = bit32.band
    local _lshift = bit32.lshift
    local _rshift = bit32.rshift
    local u73 = 0
    local u74 = 1
    local u75 = 2
    local u76 = {
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        13,
        15,
        17,
        19,
        23,
        27,
        31,
        35,
        43,
        51,
        59,
        67,
        83,
        99,
        115,
        131,
        163,
        195,
        227,
        258,
    }
    local u77 = {
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        1,
        1,
        1,
        1,
        2,
        2,
        2,
        2,
        3,
        3,
        3,
        3,
        4,
        4,
        4,
        4,
        5,
        5,
        5,
        5,
        0,
    }
    local u78 = {
        1,
        2,
        3,
        4,
        5,
        7,
        9,
        13,
        17,
        25,
        33,
        49,
        65,
        97,
        129,
        193,
        257,
        385,
        513,
        769,
        1025,
        1537,
        2049,
        3073,
        4097,
        6145,
        8193,
        12289,
        16385,
        24577,
    }
    local u79 = {
        0,
        0,
        0,
        0,
        1,
        1,
        2,
        2,
        3,
        3,
        4,
        4,
        5,
        5,
        6,
        6,
        7,
        7,
        8,
        8,
        9,
        9,
        10,
        10,
        11,
        11,
        12,
        12,
        13,
        13,
    }
    local u80 = {
        16,
        17,
        18,
        0,
        8,
        7,
        9,
        6,
        10,
        5,
        11,
        4,
        12,
        3,
        13,
        2,
        14,
        1,
        15,
    }
    local u81 = {
        0,
        8,
        144,
        9,
        256,
        7,
        280,
        8,
        288,
    }
    local u82 = {0, 5, 32}

    local function u84(p83)
        return {
            Output = p83,
            Window = {},
            Pos = 1,
        }
    end
    local function u88(p85, p86)
        local _Pos = p85.Pos

        p85.Output(p86)

        p85.Window[_Pos] = p86
        p85.Pos = _Pos % 32768 + 1
    end
    local function u94(p89)
        local v90 = {}
        local u91 = setmetatable({}, v90)

        function v90.__index(_, p92)
            local v93 = p89(p92)

            u91[p92] = v93

            return v93
        end

        return u91
    end

    local u96 = u94(function(p95)
        return 2 ^ p95
    end)
    local u97 = setmetatable({}, {
        __mode = 'k',
    })

    local function u106(p98)
        local u99 = 0
        local u100 = 0
        local v101 = {}

        u97[v101] = true

        function v101.GetBitsLeft(_)
            return u100
        end
        function v101.Read(_, p102)
            local v103 = p102 or 1

            while u100 < v103 do
                local v104 = p98:ReadByte()

                if not v104 then
                    return
                end

                u99 = u99 + _lshift(v104, u100)
                u100 = u100 + 8
            end

            local v105

            if v103 == 0 then
                v105 = 0
            elseif v103 == 32 then
                v105 = u99
                u99 = 0
            else
                v105 = _band(u99, _rshift(4294967295, 32 - v103))
                u99 = _rshift(u99, v103)
            end

            u100 = u100 - v103

            return v105
        end

        return v101
    end
    local function u108(p107)
        if u97[p107] then
            return p107
        else
            return u106(p107)
        end
    end
    local function u111(p109, p110)
        return p109.NumBits == p110.NumBits and p109.Value < p110.Value and true or p109.NumBits < p110.NumBits
    end
    local function u115(p112, p113)
        local v114 = 0

        for _ = 1, p113 do
            v114 = _lshift(v114, 1) + _band(p112, 1)
            p112 = _rshift(p112, 1)
        end

        return v114
    end
    local function u151(p116, p117)
        local v118 = {}

        if p117 then
            local v119, v120, v121 = pairs(p116)

            while true do
                local v122, v123 = v119(v120, v121)

                if v122 == nil then
                    break
                end

                v121 = v122

                if v123 ~= 0 then
                    v118[#v118 + 1] = {
                        Value = v122,
                        NumBits = v123,
                    }
                end
            end
        else
            for v124 = 1, #p116 - 2, 2 do
                local v125 = v124
                local v126 = p116[v125]
                local v127 = p116[v125 + 1]
                local v128 = p116[v125 + 2]

                if v127 ~= 0 then
                    for v129 = v126, v128 - 1 do
                        v118[#v118 + 1] = {
                            Value = v129,
                            NumBits = v127,
                        }
                    end
                end
            end
        end

        table.sort(v118, u111)

        local v130, v131, v132 = ipairs(v118)
        local v133 = 0
        local v134 = 1

        while true do
            local v135, v136 = v130(v131, v132)

            if v135 == nil then
                break
            end

            v132 = v135

            if v136.NumBits ~= v133 then
                v134 = v134 * u96[v136.NumBits - v133]
                v133 = v136.NumBits
            end

            v136.Code = v134
            v134 = v134 + 1
        end

        local _huge = math.huge
        local v138, v139, v140 = ipairs(v118)
        local u141 = {}

        while true do
            local v142

            v140, v142 = v138(v139, v140)

            if v140 == nil then
                break
            end

            _huge = math.min(_huge, v142.NumBits)
            u141[v142.Code] = v142.Value
        end

        local u144 = u94(function(p143)
            return u96[_huge] + u115(p143, _huge)
        end)

        function v118.Read(_, p145)
            local v146 = 0
            local v147 = 1

            while true do
                if v146 == 0 then
                    local v148 = p145:Read(_huge)

                    v146 = v146 + _huge
                    v147 = u144[v148]
                else
                    local v149 = p145:Read()

                    v146 = v146 + 1
                    v147 = v147 * 2 + v149
                end

                local v150 = u141[v147]

                if v150 then
                    return v150
                end
            end
        end

        return v118
    end
    local function u161(p152)
        local v153 = p152:Read(4)
        local v154 = p152:Read(4)
        local v155 = p152:Read(5)
        local v156 = p152:Read(1)
        local v157 = p152:Read(2)
        local v158 = v154 * 16 + v153
        local v159 = v155 + v156 * 32 + v157 * 64

        if v153 ~= 8 then
            error('unrecognized zlib compression method: ' .. v153)
        end
        if v154 > 7 then
            error('invalid zlib window size: cinfo=' .. v154)
        end

        local v160 = 2 ^ (v154 + 8)

        if (v158 * 256 + v159) % 31 ~= 0 then
            error('invalid zlib header (bad fcheck sum)')
        end
        if v156 == 1 then
            error('FIX:TODO - FDICT not currently implemented')
        end

        return v160
    end
    local function u177(p162)
        local v163 = p162:Read(5)
        local v164 = p162:Read(5)
        local v165 = {}

        for v166 = 1, p162:Read(4) + 4 do
            v165[u80[v166] ] = p162:Read(3)
        end

        local u167 = u151(v165, true)

        local function v174(p168)
            local v169 = 0
            local v170 = {}
            local v171 = nil

            while v169 < p168 do
                local v172 = u167:Read(p162)
                local v173 = nil

                if v172 <= 15 then
                    v171 = v172
                    v173 = 1
                elseif v172 == 16 then
                    v173 = 3 + p162:Read(2)
                elseif v172 == 17 then
                    v173 = 3 + p162:Read(3)
                    v171 = 0
                elseif v172 == 18 then
                    v173 = 11 + p162:Read(7)
                    v171 = 0
                end

                for _ = 1, v173 do
                    v170[v169] = v171
                    v169 = v169 + 1
                end
            end

            return u151(v170, true)
        end

        local v175 = v163 + 257
        local v176 = v164 + 1

        return v174(v175), v174(v176)
    end
    local function u187(p178, p179, p180, p181)
        local v182 = p180:Read(p178)

        if v182 < 256 then
            u88(p179, v182)
        else
            if v182 == 256 then
                return true
            end

            local v183 = u76[v182 - 257] + p178:Read(u77[v182 - 257])
            local v184 = p181:Read(p178)
            local v185 = u78[v184] + p178:Read(u79[v184])

            for _ = 1, v183 do
                local v186 = (p179.Pos - 1 - v185) % 32768 + 1

                u88(p179, (assert(p179.Window[v186], 'invalid distance')))
            end
        end

        return false
    end
    local function u195(p188, p189)
        local v190 = p188:Read(1)
        local v191 = p188:Read(2)

        if v191 ~= u73 then
            if v191 == u74 or v191 == u75 then
                local v192, v193

                if v191 ~= u75 then
                    v192 = u151(u81)
                    v193 = u151(u82)
                else
                    v192, v193 = u177(p188)
                end

                while not u187(p188, p189, v192, v193) do end
            else
                error('unrecognized compression type')
            end
        else
            p188:Read((p188:GetBitsLeft()))

            local v194 = p188:Read(16)

            p188:Read(16)

            for _ = 1, v194 do
                u88(p189, (p188:Read(8)))
            end
        end

        return v190 ~= 0
    end

    function u69.Inflate(_, p196)
        local v197 = u84(p196.Output)
        local v198 = u108(p196.Input)

        while not u195(v198, v197) do end
    end
    function u69.InflateZlib(p199, p200)
        local v201 = u108(p200.Input)

        u161(v201)
        p199:Inflate({
            Input = v201,
            Output = p200.Output,
        })
        v201:Read((v201:GetBitsLeft()))
    end

    local u258 = {
        None = function(_, p202, p203, _, p204)
            for v205 = 1, #p202 do
                p203[p204][v205] = p202[v205]
            end
        end,
        Sub = function(_, p206, p207, p208, p209)
            for v210 = 1, p208 do
                p207[p209][v210] = p206[v210]
            end
            for v211 = p208 + 1, #p206 do
                local v212 = p206[v211]
                local v213 = p207[p209][v211 - p208]

                p207[p209][v211] = bit32.band(v212 + v213, 255)
            end
        end,
        Up = function(p214, p215, p216, p217, p218)
            if p218 > 1 then
                local v219 = p216[p218 - 1]

                for v220 = 1, #p215 do
                    local v221 = p215[v220]
                    local v222 = v219[v220]

                    p216[p218][v220] = bit32.band(v221 + v222, 255)
                end
            else
                p214:None(p215, p216, p217, p218)
            end
        end,
        Average = function(_, p223, p224, p225, p226)
            if p226 > 1 then
                for v227 = 1, p225 do
                    local v228 = p223[v227]
                    local v229 = p224[p226 - 1][v227]
                    local v230 = bit32.rshift(v229, 1)

                    p224[p226][v227] = bit32.band(v228 + v230, 255)
                end
                for v231 = p225 + 1, #p223 do
                    local v232 = p223[v231]
                    local v233 = p224[p226 - 1][v231]
                    local v234 = p224[p226][v231 - p225]
                    local v235 = bit32.rshift(v234 + v233, 1)

                    p224[p226][v231] = bit32.band(v232 + v235, 255)
                end
            else
                for v236 = 1, p225 do
                    p224[p226][v236] = p223[v236]
                end
                for v237 = p225 + 1, #p223 do
                    local v238 = p223[v237]
                    local v239 = p224[p226 - 1][v237]
                    local v240 = bit32.rshift(v239, 1)

                    p224[p226][v237] = bit32.band(v238 + v240, 255)
                end
            end
        end,
        Paeth = function(p241, p242, p243, p244, p245)
            if p245 > 1 then
                for v246 = 1, p244 do
                    local v247 = p242[v246]
                    local v248 = p243[p245 - 1][v246]

                    p243[p245][v246] = bit32.band(v247 + v248, 255)
                end
                for v249 = p244 + 1, #p242 do
                    local v250 = p243[p245][v249 - p244]
                    local v251 = p243[p245 - 1][v249]
                    local v252 = p243[p245 - 1][v249 - p244]
                    local v253 = p242[v249]
                    local v254 = v250 + v251 - v252
                    local v255 = math.abs(v254 - v250)
                    local v256 = math.abs(v254 - v251)
                    local v257 = math.abs(v254 - v252)

                    if v255 <= v256 and v255 <= v257 then
                        v252 = v250
                    elseif v256 <= v257 then
                        v252 = v251
                    end

                    p243[p245][v249] = bit32.band(v253 + v252, 255)
                end
            else
                p241:Sub(p242, p243, p244, p245)
            end
        end,
    }
    local u259 = {}

    u259.__index = u259

    function u259.new(p260)
        local v261 = {
            Position = 1,
            Buffer = p260,
            Length = #p260,
        }

        return setmetatable(v261, u259)
    end
    function u259.ReadByte(p262)
        local _Buffer2 = p262.Buffer
        local _Position = p262.Position

        if _Position <= p262.Length then
            local v265 = _Buffer2:sub(_Position, _Position)

            p262.Position = _Position + 1

            local _ = v265.byte
        end
    end
    function u259.ReadBytes(p266, p267, p268)
        local v269 = {}

        for v270 = 1, p267 do
            v269[v270] = p266:ReadByte()
        end

        if p268 then
            return v269
        else
            return unpack(v269)
        end
    end
    function u259.ReadAllBytes(p271)
        return p271:ReadBytes(p271.Length, true)
    end
    function u259.IterateBytes(p272)
        return function()
            return p272:ReadByte()
        end
    end
    function u259.TwosComplementOf(_, p273, p274)
        if 2 ^ (p274 - 1) <= p273 then
            p273 = p273 - 2 ^ p274
        end

        return p273
    end
    function u259.ReadUInt16(p275)
        local v276, v277 = p275:ReadBytes(2)

        return v276 * 256 + v277
    end
    function u259.ReadInt16(p278)
        return p278:TwosComplementOf(p278:ReadUInt16(), 16)
    end
    function u259.ReadUInt32(p279)
        local v280 = p279:ReadUInt16()
        local v281 = p279:ReadUInt16()

        return v280 * 65536 + v281
    end
    function u259.ReadInt32(p282)
        return p282:TwosComplementOf(p282:ReadUInt32(), 32)
    end
    function u259.ReadString(p283, p284)
        if p284 == nil then
            p284 = p283:ReadByte()
        end

        local _Position2 = p283.Position
        local v286 = math.min(p283.Length, _Position2 + p284)
        local v287 = p283.Buffer:sub(_Position2, v286 - 1)

        p283.Position = v286

        return v287
    end
    function u259.ForkReader(p288, p289)
        local v290 = p288:ReadString(p289)

        return u259.new(v290)
    end

    local function u292(p291)
        return (p291 == 0 or p291 == 3) and 1 or (p291 == 4 and 2 or (p291 == 2 and 3 or (p291 == 6 and 4 or 0)))
    end
    local function u298(p293, p294, p295)
        local v296 = tonumber(p293) or 0
        local v297 = math.floor(v296 + 0.5)

        return math.clamp(v297, p294, p295)
    end
    local function u310(p299, p300, p301)
        local _Width = p299.Width
        local _Height = p299.Height
        local v304 = u298(p300, 1, _Width)
        local v305 = u298(p301, 1, _Height)
        local _Bitmap = p299.Bitmap
        local _BytesPerPixel = p299.BytesPerPixel
        local v308 = (v304 - 1) * _BytesPerPixel + 1
        local v309 = v308 + _BytesPerPixel

        return _Bitmap[v305], v308, v309
    end

    function u6.GetPixel(_, p311, p312, p313)
        local v314, v315, v316 = u310(p311, p312, p313)
        local _ColorType3 = p311.ColorType
        local v318 = nil
        local v319 = nil

        if _ColorType3 == 0 then
            local v320 = unpack(v314, v315, v316)

            v318 = Color3.fromHSV(0, 0, v320)
            v319 = 255
        elseif _ColorType3 == 2 then
            local v321, v322, v323 = unpack(v314, v315, v316)

            v318 = Color3.fromRGB(v321, v322, v323)
            v319 = 255
        elseif _ColorType3 == 3 then
            local _Palette = p311.Palette
            local _AlphaData = p311.AlphaData
            local v326 = unpack(v314, v315, v316) + 1

            if _Palette then
                v318 = _Palette[v326]
            end
            if _AlphaData then
                v319 = _AlphaData[v326]
            end
        elseif _ColorType3 == 4 then
            local v327

            v327, v319 = unpack(v314, v315, v316)
            v318 = Color3.fromHSV(0, 0, v327)
        elseif _ColorType3 == 6 then
            local v328, v329, v330

            v328, v329, v330, v319 = unpack(v314, v315, v316)
            v318 = Color3.fromRGB(v328, v329, v330, v319)
        end

        return v318 or Color3.new(), v319 or 255
    end
    function u6.new(p331)
        local v332 = u259.new(p331)
        local _ = v332:ReadString(8) == 'PNG\r\n\26\n'
        local u333 = {
            Chunks = {},
            Metadata = {},
            Reading = true,
            ZlibStream = '',
        }

        while u333.Reading do
            local v334 = v332:ReadInt32()
            local v335 = v332:ReadString(4)
            local v336, v337

            if v334 > 0 then
                v336 = v332:ForkReader(v334)
                v337 = v332:ReadUInt32()
            else
                v336 = nil
                v337 = nil
            end

            local v338 = {
                Length = v334,
                Type = v335,
                Data = v336,
                CRC = v337,
            }
            local v339 = u36[v335]

            if v339 then
                v339(u333, v338)
            end

            table.insert(u333.Chunks, v338)
        end

        local v343, v344 = pcall(function()
            local u340 = {}
            local u341 = 0

            u69:InflateZlib({
                Input = u259.new(u333.ZlibStream),
                Output = function(p342)
                    u341 = u341 + 1
                    u340[u341] = string.char(p342)
                end,
            })

            return table.concat(u340)
        end)

        if not v343 then
            local _ = 'PNG - Unable to unpack PNG data. ' .. tostring(v344)
        end

        local _Width2 = u333.Width
        local _Height2 = u333.Height
        local _BitDepth3 = u333.BitDepth
        local _ColorType4 = u333.ColorType
        local v349 = u259.new(v344)

        u333.ZlibStream = nil

        local v350 = {}

        u333.Bitmap = v350

        local v351 = u292(_ColorType4)

        u333.NumChannels = v351

        local v352 = math.max(1, v351 * (_BitDepth3 / 8))

        u333.BytesPerPixel = v352

        for v353 = 1, _Height2 do
            local v354 = v349:ReadByte()
            local v355 = v349:ReadBytes(_Width2 * v352, true)

            v350[v353] = {}

            if v354 == 0 then
                u258:None(v355, v350, v352, v353)
            elseif v354 == 1 then
                u258:Sub(v355, v350, v352, v353)
            elseif v354 == 2 then
                u258:Up(v355, v350, v352, v353)
            elseif v354 == 3 then
                u258:Average(v355, v350, v352, v353)
            elseif v354 == 4 then
                u258:Paeth(v355, v350, v352, v353)
            end
        end

        return setmetatable(u333, u6)
    end

    local v356 = u6.new(v4)

    Vector2.new()

    local v357 = u6
    local v358 = 0

    for v359 = 1, v356.Height do
        local v360 = v359

        for v361 = 1, v356.Width do
            if v358 >= 8000 then
                u1.rs.Stepped:Wait()

                v358 = 0
            end

            v358 = v358 + 1

            Vector2.new(v361, v360)

            local v362, v363 = v357:GetPixel(v356, v361, v360)

            v5[tostring(Vector2.new(v361, v360))] = {
                x = v361,
                y = v360,
                r = v362.R,
                g = v362.G,
                b = v362.B,
                a = v363 * 0.00392156862,
            }
        end
    end

    return {
        image = v5,
        size = Vector2.new(v356.Width, v356.Height),
    }
end

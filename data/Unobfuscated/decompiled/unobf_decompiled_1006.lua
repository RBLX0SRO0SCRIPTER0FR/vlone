
local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'SentraReverser_ConstantDumper'
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 700, 0, 420)
_Frame.Position = UDim2.new(0.5, -350, 0.5, -210)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
_Frame.BorderSizePixel = 2
_Frame.BorderColor3 = Color3.fromRGB(60, 60, 80)

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 36)
_TextLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
_TextLabel.Text = 'SentraReverser \u{2014} Constant Dumper'
_TextLabel.TextColor3 = Color3.fromRGB(220, 220, 255)
_TextLabel.Font = Enum.Font.Code
_TextLabel.TextSize = 20
_TextLabel.BorderSizePixel = 0

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 22)
_TextLabel2.Position = UDim2.new(0, 0, 0, 36)
_TextLabel2.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
_TextLabel2.TextColor3 = Color3.fromRGB(200, 255, 200)
_TextLabel2.Font = Enum.Font.Code
_TextLabel2.TextSize = 14
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Text = 'Status: Ready'

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Size = UDim2.new(1, -20, 0, 270)
_ScrollingFrame.Position = UDim2.new(0, 10, 0, 60)
_ScrollingFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
_ScrollingFrame.BorderColor3 = Color3.fromRGB(80, 80, 100)
_ScrollingFrame.BorderSizePixel = 1
_ScrollingFrame.ScrollBarThickness = 8

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(1, -8, 1, -8)
_TextBox.Position = UDim2.new(0, 4, 0, 4)
_TextBox.BackgroundTransparency = 1
_TextBox.TextColor3 = Color3.fromRGB(200, 220, 255)
_TextBox.Font = Enum.Font.Code
_TextBox.TextSize = 14
_TextBox.MultiLine = true
_TextBox.ClearTextOnFocus = false
_TextBox.TextWrapped = false
_TextBox.TextXAlignment = Enum.TextXAlignment.Left
_TextBox.TextYAlignment = Enum.TextYAlignment.Top
_TextBox.Text = '-- Paste script to analyze here --'
_TextBox.Parent = _ScrollingFrame

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(0, 130, 0, 20)
_TextLabel3.Position = UDim2.new(0, 10, 0, 338)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Text = 'Output filename:'
_TextLabel3.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel3.Font = Enum.Font.Code
_TextLabel3.TextSize = 14
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left

local _TextBox2 = Instance.new('TextBox')

_TextBox2.Size = UDim2.new(0, 240, 0, 22)
_TextBox2.Position = UDim2.new(0, 140, 0, 336)
_TextBox2.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
_TextBox2.TextColor3 = Color3.fromRGB(220, 220, 220)
_TextBox2.Font = Enum.Font.Code
_TextBox2.TextSize = 14
_TextBox2.ClearTextOnFocus = false
_TextBox2.Text = 'constants_dump.txt'

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Size = UDim2.new(0, 120, 0, 20)
_TextLabel4.Position = UDim2.new(0, 10, 0, 306)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Text = 'Load filename:'
_TextLabel4.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel4.Font = Enum.Font.Code
_TextLabel4.TextSize = 14
_TextLabel4.TextXAlignment = Enum.TextXAlignment.Left

local _TextBox3 = Instance.new('TextBox')

_TextBox3.Size = UDim2.new(0, 240, 0, 22)
_TextBox3.Position = UDim2.new(0, 140, 0, 304)
_TextBox3.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
_TextBox3.TextColor3 = Color3.fromRGB(220, 220, 220)
_TextBox3.Font = Enum.Font.Code
_TextBox3.TextSize = 14
_TextBox3.ClearTextOnFocus = false
_TextBox3.Text = 'script_to_analyze.lua'

local _TextLabel5 = Instance.new('TextLabel')

_TextLabel5.Size = UDim2.new(0, 80, 0, 18)
_TextLabel5.Position = UDim2.new(1, -360, 0, 336)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.Text = 'Use loadfile'
_TextLabel5.Font = Enum.Font.Code
_TextLabel5.TextSize = 14
_TextLabel5.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel5.TextXAlignment = Enum.TextXAlignment.Left

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 20, 0, 20)
_TextButton.Position = UDim2.new(1, -360, 0, 356)
_TextButton.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
_TextButton.BorderSizePixel = 1
_TextButton.Text = ''

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 170, 0, 30)
_TextButton2.Position = UDim2.new(1, -180, 0, 336)
_TextButton2.BackgroundColor3 = Color3.fromRGB(120, 80, 100)
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Font = Enum.Font.Code
_TextButton2.TextSize = 16
_TextButton2.Text = 'DUMP TO FILE'

local _TextLabel6 = Instance.new('TextLabel')

_TextLabel6.Size = UDim2.new(1, -20, 0, 20)
_TextLabel6.Position = UDim2.new(0, 10, 0, 372)
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.TextColor3 = Color3.fromRGB(170, 170, 170)
_TextLabel6.Font = Enum.Font.Code
_TextLabel6.TextSize = 13
_TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel6.Text = 'Static analysis only \u{2014} no execution.'
_TextLabel.Parent = _Frame
_TextLabel2.Parent = _Frame
_ScrollingFrame.Parent = _Frame
_TextLabel3.Parent = _Frame
_TextBox2.Parent = _Frame
_TextButton2.Parent = _Frame
_TextLabel6.Parent = _Frame
_TextLabel4.Parent = _Frame
_TextBox3.Parent = _Frame
_TextLabel5.Parent = _Frame
_TextButton.Parent = _Frame
_Frame.Parent = _ScreenGui
_ScreenGui.Parent = _PlayerGui

local function u100(p16)
    local u17 = {}
    local u18 = {}

    local function v24(p19, p20, p21, p22)
        local v23 = p19 .. '|' .. tostring(p21)

        if not u18[v23] then
            u18[v23] = true
            u17[#u17 + 1] = {
                t = p19,
                v = p20,
                r = p21,
                m = p22,
            }
        end
    end

    local v25 = p16:gsub('%-%-%[%[.-%]%]', ''):gsub('%-%-.-\n', '\n')
    local __1, v27, v28 = v25:gmatch('(["\'])(.-)%1')
    local v29 = u17

    while true do
        local v30

        v28, v30 = __1(v27, v28)

        if v28 == nil then
            break
        end
        if #v30 > 0 then
            v24('string', v30, v28 .. v30 .. v28, {
                len = #v30,
            })
        end
    end

    local v31, v32, v33 = v25:gmatch('%[%[(.-)%]%]')

    while true do
        v33 = v31(v32, v33)

        if v33 == nil then
            break
        end
        if #v33 > 0 then
            v24('string_long', v33, '[[' .. v33 .. ']]', {
                len = #v33,
            })
        end
    end

    local v34, v35, v36 = v25:gmatch('`(.-)`')

    while true do
        v36 = v34(v35, v36)

        if v36 == nil then
            break
        end
        if #v36 > 0 then
            v24('string_luau', v36, '`' .. v36 .. '`', {
                len = #v36,
            })
        end
    end

    local _stringchars, v38, v39 = v25:gmatch('string%.char%s*%(([^%)]+)%)')

    while true do
        v39 = _stringchars(v38, v39)

        if v39 == nil then
            break
        end

        local _d, v41, v42 = v39:gmatch('%d+')
        local v43 = v39
        local v44 = {}

        while true do
            v42 = _d(v41, v42)

            if v42 == nil then
                break
            end

            local v45 = tonumber(v42)

            if v45 and (0 <= v45 and v45 <= 255) then
                v44[#v44 + 1] = string.char(v45)
            end
        end

        if #v44 > 0 then
            v24('string_char', table.concat(v44), 'string.char(' .. v43 .. ')', {
                bytes = #v44,
            })
        end
    end

    local __0xdafAF, v47, v48 = v25:gmatch('0x[%da-fA-F]+')

    while true do
        v48 = __0xdafAF(v47, v48)

        if v48 == nil then
            break
        end

        local v49 = tonumber(v48)

        if v49 then
            v24('hex', v48, tostring(v49))
        end
    end

    local __0b01, v51, v52 = v25:gmatch('0b[01]+')

    while true do
        v52 = __0b01(v51, v52)

        if v52 == nil then
            break
        end

        local v53 = tonumber(v52:sub(3), 2)

        if v53 then
            v24('binary', v52, tostring(v53))
        end
    end

    local __0o07, v55, v56 = v25:gmatch('0o[0-7]+')

    while true do
        v56 = __0o07(v55, v56)

        if v56 == nil then
            break
        end

        local v57 = tonumber(v56:sub(3), 8)

        if v57 then
            v24('octal', v56, tostring(v57))
        end
    end

    local _ddeEd, v59, v60 = v25:gmatch('[-+]?%d+%.?%d*[eE][-+]?%d+')

    while true do
        v60 = _ddeEd(v59, v60)

        if v60 == nil then
            break
        end

        local v61 = tonumber(v60)

        if v61 then
            v24('scientific', v60, tostring(v61))
        end
    end

    local _dd, v63, v64 = v25:gmatch('[-+]?%d+%.?%d*')

    while true do
        v64 = _dd(v63, v64)

        if v64 == nil then
            break
        end

        local v65 = tonumber(v64)

        if v65 and math.abs(v65) > 1 then
            v24('number', v64, tostring(v65))
        end
    end

    local _AZaz09AZaz09AZaz09AZaz09, v67, v68 = v25:gmatch('[A-Za-z0-9+/=][A-Za-z0-9+/=][A-Za-z0-9+/=][A-Za-z0-9+/=]+')

    while true do
        v68 = _AZaz09AZaz09AZaz09AZaz09(v67, v68)

        if v68 == nil then
            break
        end
        if #v68 > 24 and #v68 % 4 == 0 then
            v24('base64_blob', v68, v68, {
                len = #v68,
            })
        end
    end

    local _sd, v70, v71 = v25:gmatch('{[%s%d,]+}')

    while true do
        v71 = _sd(v70, v71)

        if v71 == nil then
            break
        end

        local _d2, v73, v74 = v71:gmatch('%d+')
        local v75 = v71
        local v76 = {}

        while true do
            v74 = _d2(v73, v74)

            if v74 == nil then
                break
            end

            local v77 = tonumber(v74)

            if v77 and (0 <= v77 and v77 <= 255) then
                v76[#v76 + 1] = string.char(v77)
            end
        end

        if #v76 >= 6 then
            v24('vm_string_table', table.concat(v76), v75, {
                bytes = #v76,
            })
        end
    end

    local _bit32bxors, v79, v80 = v25:gmatch('bit32%.bxor%s*%(([^%)]+)%)')

    while true do
        v80 = _bit32bxors(v79, v80)

        if v80 == nil then
            break
        end

        v24('vm_xor_pattern', v80, 'bit32.bxor(' .. v80 .. ')')
    end

    local _localsw_ss, v82, v83 = v25:gmatch('local%s+[%w_]+%s*=%s*{(.-)}')

    while true do
        v83 = _localsw_ss(v82, v83)

        if v83 == nil then
            break
        end

        local _d3, v85, v86 = v83:gmatch('%d+')
        local v87 = v83
        local v88 = {}

        while true do
            v86 = _d3(v85, v86)

            if v86 == nil then
                break
            end

            local v89 = tonumber(v86)

            if v89 and (0 <= v89 and v89 <= 255) then
                v88[#v88 + 1] = string.char(v89)
            end
        end

        if #v88 > 8 then
            v24('vm_table_blob', table.concat(v88), '{' .. v87 .. '}', {
                bytes = #v88,
            })
        end
    end

    local _functions, v91, v92 = v25:gmatch('function%s*%((.-)%)')

    while true do
        v92 = _functions(v91, v92)

        if v92 == nil then
            break
        end

        v24('vm_function_proto', v92, 'function(' .. v92 .. ')')
    end

    table.sort(v29, function(p93, p94)
        if p93.t ~= p94.t then
            return p93.t < p94.t
        else
            return tostring(p93.r) < tostring(p94.r)
        end
    end)

    local v95 = {
        [#v95 + 1] = '=== SENTRA REVERSER :: HEAVY CONSTANT DUMP ===',
        [#v95 + 1] = 'Total unique constants: ' .. #v29,
        [#v95 + 1] = '',
    }
    local v96, v97, v98 = ipairs(v29)

    while true do
        local v99

        v98, v99 = v96(v97, v98)

        if v98 == nil then
            break
        end

        v95[#v95 + 1] = string.format('[%04d] %-22s | %-40s | %s', v98, v99.t:upper(), tostring(v99.v), tostring(v99.r))
    end

    v95[#v95 + 1] = '=========================================='

    return table.concat(v95, '\n')
end

local u101 = false

_TextButton.MouseButton1Click:Connect(function()
    u101 = not u101

    if u101 then
        _TextLabel5.TextColor3 = Color3.fromRGB(0, 200, 0)
        _TextButton.BackgroundColor3 = Color3.fromRGB(50, 120, 60)
    else
        _TextLabel5.TextColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    local u102 = _TextBox.Text or ''

    if u101 then
        local u103 = tostring(_TextBox3.Text or '')

        if u103 == '' then
            _TextLabel2.Text = 'Status: Nama file load kosong.'

            return
        end

        _TextLabel2.Text = 'Status: Loading file for analysis...'

        local v104 = nil
        local v105, v106 = pcall(function()
            if type(readfile) == 'function' then
                return readfile(u103)
            end

            error('no_readfile')
        end)

        if not v105 or (type(v106) ~= 'string' or #v106 <= 0) then
            if type(loadfile) ~= 'function' then
                v106 = v104
            else
                local v107, u108 = pcall(loadfile, u103)

                if v107 and type(u108) == 'function' then
                    local u109 = nil

                    if debug and debug.getinfo then
                        pcall(function()
                            u109 = debug.getinfo(u108)
                        end)
                    end
                    if u109 and u109.source and tostring(u109.source):sub(1, 1) == '@' then
                        local u110 = tostring(u109.source):sub(2)
                        local v111

                        v111, v106 = pcall(function()
                            if type(readfile) == 'function' then
                                return readfile(u110)
                            end

                            error('no_readfile')
                        end)

                        if not v111 or (type(v106) ~= 'string' or #v106 <= 0) then
                            v106 = v104
                        end
                    else
                        v106 = v104
                    end
                else
                    v106 = v104
                end
            end
        end
        if v106 then
            u102 = v106
        else
            _TextLabel2.Text = 'Status: Gagal baca file \u{2014} fallback ke textbox.'
        end
    end
    if #u102 >= 4 then
        _TextLabel2.Text = 'Status: Analyzing constants...'

        local v112, u113 = pcall(function()
            return u100(u102)
        end)

        if v112 and u113 then
            local u114 = _TextBox2.Text ~= '' and _TextBox2.Text or 'constants_dump.txt'
            local u115 = false

            pcall(function()
                if type(writefile) ~= 'function' then
                    if type(write_file) == 'function' then
                        write_file(u114, u113)

                        u115 = true
                    end
                else
                    writefile(u114, u113)

                    u115 = true
                end
            end)

            if u115 then
                _TextLabel2.Text = 'Status: Saved to file: ' .. u114
            elseif pcall(function()
                if type(setclipboard) ~= 'function' then
                    if type(toClipboard) ~= 'function' then
                        error('clipboard')
                    else
                        toClipboard(u113)
                    end
                else
                    setclipboard(u113)
                end
            end) then
                _TextLabel2.Text = 'Status: Copied to clipboard.'
            else
                _TextLabel2.Text = 'Status: No output method available.'
            end
            if u101 and type(loadfile) == 'function' then
                local v116 = tostring(_TextBox3.Text or '')

                if v116 ~= '' then
                    local v117, v118 = pcall(loadfile, v116)

                    if v117 and type(v118) == 'function' then
                        local v119, _ = pcall(v118)

                        if v119 then
                            _TextLabel2.Text = 'Status: Executed loaded file successfully.'
                        else
                            _TextLabel2.Text = 'Status: Loaded file executed with error.'
                        end
                    end
                end
            end
        else
            _TextLabel2.Text = 'Status: Analysis failed.'
        end
    else
        _TextLabel2.Text = 'Status: Input terlalu pendek.'

        return
    end
end)

_TextLabel2.Text = 'Status: Ready (Constant Dumper)'

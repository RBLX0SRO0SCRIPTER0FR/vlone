
local PlayerName = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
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
_ScreenGui.Parent = PlayerName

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

    local BinaryLiteral, BinaryString, BinaryDigits = v25:gmatch('0b[01]+')

    while true do
        BinaryDigits = BinaryLiteral(BinaryString, BinaryDigits)

        if BinaryDigits == nil then
            break
        end

        local BinaryValue = tonumber(BinaryDigits:sub(3), 2)

        if BinaryValue then
            v24('binary', BinaryDigits, tostring(BinaryValue))
        end
    end

    local OctalLiteral, OctalString, OctalDigits = v25:gmatch('0o[0-7]+')

    while true do
        OctalDigits = OctalLiteral(OctalString, OctalDigits)

        if OctalDigits == nil then
            break
        end

        local OctalValue = tonumber(OctalDigits:sub(3), 8)

        if OctalValue then
            v24('octal', OctalDigits, tostring(OctalValue))
        end
    end

    local ScientificNotationString, ScientificNotationMatch, ScientificNotationValueString = v25:gmatch('[-+]?%d+%.?%d*[eE][-+]?%d+')

    while true do
        ScientificNotationValueString = ScientificNotationString(ScientificNotationMatch, ScientificNotationValueString)

        if ScientificNotationValueString == nil then
            break
        end

        local ScientificNumber = tonumber(ScientificNotationValueString)

        if ScientificNumber then
            v24('scientific', ScientificNotationValueString, tostring(ScientificNumber))
        end
    end

    local DecimalString, DecimalMatch, DecimalValueString = v25:gmatch('[-+]?%d+%.?%d*')

    while true do
        DecimalValueString = DecimalString(DecimalMatch, DecimalValueString)

        if DecimalValueString == nil then
            break
        end

        local DecimalNumber = tonumber(DecimalValueString)

        if DecimalNumber and math.abs(DecimalNumber) > 1 then
            v24('number', DecimalValueString, tostring(DecimalNumber))
        end
    end

    local Base64Chunk, Base64Match, Base64String = v25:gmatch('[A-Za-z0-9+/=][A-Za-z0-9+/=][A-Za-z0-9+/=][A-Za-z0-9+/=]+')

    while true do
        Base64String = Base64Chunk(Base64Match, Base64String)

        if Base64String == nil then
            break
        end
        if #Base64String > 24 and #Base64String % 4 == 0 then
            v24('base64_blob', Base64String, Base64String, {
                len = #Base64String,
            })
        end
    end

    local SetDefinitionString, SetString, SetContent = v25:gmatch('{[%s%d,]+}')

    while true do
        SetContent = SetDefinitionString(SetString, SetContent)

        if SetContent == nil then
            break
        end

        local SetNumberString, SetNumber, SetNumberValue = SetContent:gmatch('%d+')
        local SetMatch = v71
        local TableAccumulator = {}

        while true do
            SetNumberValue = SetNumberString(SetNumber, SetNumberValue)

            if SetNumberValue == nil then
                break
            end

            local SetNumberNumeric = tonumber(SetNumberValue)

            if SetNumberNumeric and (0 <= SetNumberNumeric and SetNumberNumeric <= 255) then
                TableAccumulator[#TableAccumulator + 1] = string.char(SetNumberNumeric)
            end
        end

        if #TableAccumulator >= 6 then
            v24('vm_string_table', table.concat(TableAccumulator), SetMatch, {
                bytes = #TableAccumulator,
            })
        end
    end

    local Bit32BxorExpression, BxorExpressionString, BxorArgumentsString = v25:gmatch('bit32%.bxor%s*%(([^%)]+)%)')

    while true do
        BxorArgumentsString = Bit32BxorExpression(BxorExpressionString, BxorArgumentsString)

        if BxorArgumentsString == nil then
            break
        end

        v24('vm_xor_pattern', BxorArgumentsString, 'bit32.bxor(' .. BxorArgumentsString .. ')')
    end

    local LocalTableString, LocalTableMatch, LocalTableContent = v25:gmatch('local%s+[%w_]+%s*=%s*{(.-)}')

    while true do
        LocalTableContent = LocalTableString(LocalTableMatch, LocalTableContent)

        if LocalTableContent == nil then
            break
        end

        local LocalTableNumberString, LocalTableNumber, LocalTableNumber2 = LocalTableContent:gmatch('%d+')
        local LocalTableFullMatch = v83
        local AnotherTable = {}

        while true do
            LocalTableNumber2 = LocalTableNumberString(LocalTableNumber, LocalTableNumber2)

            if LocalTableNumber2 == nil then
                break
            end

            local LocalTableNumberNumeric = tonumber(LocalTableNumber2)

            if LocalTableNumberNumeric and (0 <= LocalTableNumberNumeric and LocalTableNumberNumeric <= 255) then
                AnotherTable[#AnotherTable + 1] = string.char(LocalTableNumberNumeric)
            end
        end

        if #AnotherTable > 8 then
            v24('vm_table_blob', table.concat(AnotherTable), '{' .. LocalTableFullMatch .. '}', {
                bytes = #AnotherTable,
            })
        end
    end

    local FunctionSignature, FunctionParamsString, FunctionParams = v25:gmatch('function%s*%((.-)%)')

    while true do
        FunctionParams = FunctionSignature(FunctionParamsString, FunctionParams)

        if FunctionParams == nil then
            break
        end

        v24('vm_function_proto', FunctionParams, 'function(' .. FunctionParams .. ')')
    end

    table.sort(v29, function(Param1, Param2)
        if Param1.t ~= Param2.t then
            return Param1.t < Param2.t
        else
            return tostring(Param1.r) < tostring(Param2.r)
        end
    end)

    local OutputLines = {
        [#v95 + 1] = '=== SENTRA REVERSER :: HEAVY CONSTANT DUMP ===',
        [#v95 + 1] = 'Total unique constants: ' .. #v29,
        [#v95 + 1] = '',
    }
    local Index, Value, Item = ipairs(v29)

    while true do
        local Result

        Item, Result = Index(Value, Item)

        if Item == nil then
            break
        end

        OutputLines[#OutputLines + 1] = string.format('[%04d] %-22s | %-40s | %s', Item, Result.t:upper(), tostring(Result.v), tostring(Result.r))
    end

    OutputLines[#OutputLines + 1] = '=========================================='

    return table.concat(OutputLines, '\n')
end

local IsEnabled = false

_TextButton.MouseButton1Click:Connect(function()
    IsEnabled = not IsEnabled

    if IsEnabled then
        _TextLabel5.TextColor3 = Color3.fromRGB(0, 200, 0)
        _TextButton.BackgroundColor3 = Color3.fromRGB(50, 120, 60)
    else
        _TextLabel5.TextColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    local InputText = _TextBox.Text or ''

    if IsEnabled then
        local FilePath = tostring(_TextBox3.Text or '')

        if FilePath == '' then
            _TextLabel2.Text = 'Status: Nama file load kosong.'

            return
        end

        _TextLabel2.Text = 'Status: Loading file for analysis...'

        local Result = nil
        local ReadSuccess, FileData = pcall(function()
            if type(readfile) == 'function' then
                return readfile(FilePath)
            end

            error('no_readfile')
        end)

        if not ReadSuccess or (type(FileData) ~= 'string' or #FileData <= 0) then
            if type(loadfile) ~= 'function' then
                FileData = Result
            else
                local LoadSuccess, LoadedChunk = pcall(loadfile, FilePath)

                if LoadSuccess and type(LoadedChunk) == 'function' then
                    local ScriptInstance = nil

                    if debug and debug.getinfo then
                        pcall(function()
                            ScriptInstance = debug.getinfo(LoadedChunk)
                        end)
                    end
                    if ScriptInstance and ScriptInstance.source and tostring(ScriptInstance.source):sub(1, 1) == '@' then
                        local ScriptSource = tostring(ScriptInstance.source):sub(2)
                        local DumpResult

                        DumpResult, FileData = pcall(function()
                            if type(readfile) == 'function' then
                                return readfile(ScriptSource)
                            end

                            error('no_readfile')
                        end)

                        if not DumpResult or (type(FileData) ~= 'string' or #FileData <= 0) then
                            FileData = Result
                        end
                    else
                        FileData = Result
                    end
                else
                    FileData = Result
                end
            end
        end
        if FileData then
            InputText = FileData
        else
            _TextLabel2.Text = 'Status: Gagal baca file \u{2014} fallback ke textbox.'
        end
    end
    if #InputText >= 4 then
        _TextLabel2.Text = 'Status: Analyzing constants...'

        local DumpSuccess, DumpData = pcall(function()
            return u100(InputText)
        end)

        if DumpSuccess and DumpData then
            local OutputFileName = _TextBox2.Text ~= '' and _TextBox2.Text or 'constants_dump.txt'
            local IsVerbose = false

            pcall(function()
                if type(writefile) ~= 'function' then
                    if type(write_file) == 'function' then
                        write_file(OutputFileName, DumpData)

                        IsVerbose = true
                    end
                else
                    writefile(OutputFileName, DumpData)

                    IsVerbose = true
                end
            end)

            if IsVerbose then
                _TextLabel2.Text = 'Status: Saved to file: ' .. OutputFileName
            elseif pcall(function()
                if type(setclipboard) ~= 'function' then
                    if type(toClipboard) ~= 'function' then
                        error('clipboard')
                    else
                        toClipboard(DumpData)
                    end
                else
                    setclipboard(DumpData)
                end
            end) then
                _TextLabel2.Text = 'Status: Copied to clipboard.'
            else
                _TextLabel2.Text = 'Status: No output method available.'
            end
            if IsEnabled and type(loadfile) == 'function' then
                local ScriptPath = tostring(_TextBox3.Text or '')

                if ScriptPath ~= '' then
                    local LoadSuccess2, LoadedChunk2 = pcall(loadfile, ScriptPath)

                    if LoadSuccess2 and type(LoadedChunk2) == 'function' then
                        local ExecuteSuccess, IgnoredResult = pcall(LoadedChunk2)

                        if ExecuteSuccess then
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

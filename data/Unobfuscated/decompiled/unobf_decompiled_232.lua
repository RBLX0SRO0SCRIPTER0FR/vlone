
local u1 = 0
local u2 = 0
local u3 = 0
local u4 = 0

local function u8(p5)
    local v6 = getfenv(0)

    while v6 ~= nil and p5 ~= '' do
        local v7

        v7, p5 = string.match(p5, '^([^.]+)%.?(.*)$')
        v6 = v6[v7]
    end

    return v6
end
local function v19(p9, p10, p11)
    u4 = u4 + 1

    task.spawn(function()
        if p11 then
            if u8(p9) then
                local v12, v13 = pcall(p11)

                if v12 then
                    u1 = u1 + 1

                    print('\u{fffd}\u{fffd} ' .. p9 .. (v13 and ' \u{2022} ' .. v13 or ''))
                else
                    u2 = u2 + 1

                    warn('\u{fffd}\u{fffd} ' .. p9 .. ' failed: ' .. v13)
                end
            else
                u2 = u2 + 1

                warn('\u{fffd}\u{fffd} ' .. p9)
            end
        else
            print('\u{fffd}\u{fffd}\u{fe0f} ' .. p9)
        end

        local v14, v15, v16 = ipairs(p10)
        local v17 = {}

        while true do
            local v18

            v16, v18 = v14(v15, v16)

            if v16 == nil then
                break
            end
            if u8(v18) == nil then
                table.insert(v17, v18)
            end
        end

        if #v17 > 0 then
            u3 = u3 + 1

            warn('\u{fffd}\u{fffd}\u{fe0f} ' .. table.concat(v17, ', '))
        end

        u4 = u4 - 1
    end)
end

print('\n')
print('UNC Environment Check')
print('\u{fffd}\u{fffd} - Pass, \u{26d4} - Fail, \u{23fa}\u{fe0f} - No test, \u{26a0}\u{fe0f} - Missing aliases\n')
task.defer(function()
    repeat
        task.wait()
    until u4 == 0

    local v20 = math.round(u1 / (u1 + u2) * 100)
    local v21 = u1 .. ' out of ' .. u1 + u2

    print('\n')
    print('UNC Summary')
    print('\u{fffd}\u{fffd} UNC OUT OF ' .. v20 .. '% success rate (' .. v21 .. ') , bro synapse z is good....')
    print('\u{fffd}\u{fffd} ' .. u2 .. ' Tests fail')
    print('Skids are bitches orginal by lasnuh')
    print('\u{fffd}\u{fffd}\u{fe0f} ' .. u3 .. ' globals are missing aliases')
end)
v19('cache.invalidate', {}, function()
    local _Folder = Instance.new('Folder')
    local _Part = Instance.new('Part', _Folder)

    cache.invalidate(_Folder:FindFirstChild('Part'))
    assert(_Part ~= _Folder:FindFirstChild('Part'), 'Reference `part` could not be invalidated')
end)
v19('cache.iscached', {}, function()
    local _Part2 = Instance.new('Part')

    assert(cache.iscached(_Part2), 'Part should be cached')
    cache.invalidate(_Part2)
    assert(not cache.iscached(_Part2), 'Part should not be cached')
end)
v19('cache.replace', {}, function()
    local _Part3 = Instance.new('Part')
    local _Fire = Instance.new('Fire')

    cache.replace(_Part3, _Fire)
    assert(_Part3 ~= _Fire, 'Part was not replaced with Fire')
end)
v19('cloneref', {}, function()
    local _Part4 = Instance.new('Part')
    local v28 = cloneref(_Part4)

    assert(_Part4 ~= v28, 'Clone should not be equal to original')

    v28.Name = 'Test'

    assert(_Part4.Name == 'Test', 'Clone should have updated the original')
end)
v19('compareinstances', {}, function()
    local _Part5 = Instance.new('Part')
    local v30 = cloneref(_Part5)

    assert(_Part5 ~= v30, 'Clone should not be equal to original')
    assert(compareinstances(_Part5, v30), 'Clone should be equal to original when using compareinstances()')
end)

local function u42(p31, p32)
    if p31 == p32 then
        return true
    end

    local v33, v34, v35 = pairs(p31)
    local v36 = {
        ['function'] = true,
        table = true,
        userdata = true,
        thread = true,
    }

    while true do
        local v37

        v35, v37 = v33(v34, v35)

        if v35 == nil then
            break
        end
        if v36[type(v37)] then
            if type(p32[v35]) ~= type(v37) then
                return false
            end
        elseif p32[v35] ~= v37 then
            return false
        end
    end

    local v38, v39, v40 = pairs(p32)

    while true do
        local v41

        v40, v41 = v38(v39, v40)

        if v40 == nil then
            break
        end
        if v36[type(v41)] then
            if type(p32[v40]) ~= type(v41) then
                return false
            end
        elseif p31[v40] ~= v41 then
            return false
        end
    end

    return true
end

v19('checkcaller', {}, function()
    assert(checkcaller(), 'Main scope should return true')
end)
v19('clonefunction', {}, function()
    local function v43()
        return 'success'
    end

    local v44 = clonefunction(v43)

    assert(v43() == v44(), 'The clone should return the same value as the original')
    assert(v43 ~= v44, 'The clone should not be equal to the original')
end)
v19('getcallingscript', {})
v19('getscriptclosure', {
    'getscriptfunction',
}, function()
    local _Constants = game:GetService('CoreGui').RobloxGui.Modules.Common.Constants
    local v46 = getrenv().require(_Constants)
    local v47 = getscriptclosure(_Constants)()

    assert(v46 ~= v47, 'Generated module should not match the original')
    assert(u42(v46, v47), 'Generated constant table should be shallow equal to the original')
end)
v19('hookfunction', {
    'replaceclosure',
}, function()
    local function v48()
        return true
    end

    local v49 = hookfunction(v48, function()
        return false
    end)

    assert(v48() == false, 'Function should return false')
    assert(v49() == true, 'Original function should return true')
    assert(v48 ~= v49, 'Original function should not be same as the reference')
end)
v19('iscclosure', {}, function()
    assert(iscclosure(print) == true, "Function 'print' should be a C closure")
    assert(iscclosure(function() end) == false, 'Executor function should not be a C closure')
end)
v19('islclosure', {}, function()
    assert(islclosure(print) == false, "Function 'print' should not be a Lua closure")
    assert(islclosure(function() end) == true, 'Executor function should be a Lua closure')
end)
v19('isexecutorclosure', {
    'checkclosure',
    'isourclosure',
}, function()
    assert(isexecutorclosure(isexecutorclosure) == true, 'Did not return true for an executor global')
    assert(isexecutorclosure(newcclosure(function() end)) == true, 'Did not return true for an executor C closure')
    assert(isexecutorclosure(function() end) == true, 'Did not return true for an executor Luau closure')
    assert(isexecutorclosure(print) == false, 'Did not return false for a Roblox global')
end)
v19('loadstring', {}, function()
    local _Animate = game:GetService('Players').LocalPlayer.Character.Animate
    local v51 = getscriptbytecode(_Animate)
    local v52 = loadstring(v51)

    assert(type(v52) ~= 'function', 'Luau bytecode should not be loadable!')
    assert(assert(loadstring('return ... + 1'))(1) == 2, 'Failed to do simple math')
    assert(type(select(2, loadstring('f'))) == 'string', 'Loadstring did not return anything for a compiler error')
end)
v19('newcclosure', {}, function()
    local function v53()
        return true
    end

    local v54 = newcclosure(v53)

    assert(v53() == v54(), 'New C closure should return the same value as the original')
    assert(v53 ~= v54, 'New C closure should not be same as the original')
    assert(iscclosure(v54), 'New C closure should be a C closure')
end)
v19('rconsoleclear', {
    'consoleclear',
})
v19('rconsolecreate', {
    'consolecreate',
})
v19('rconsoledestroy', {
    'consoledestroy',
})
v19('rconsoleinput', {
    'consoleinput',
})
v19('rconsoleprint', {
    'consoleprint',
})
v19('rconsolesettitle', {
    'rconsolename',
    'consolesettitle',
})
v19('crypt.base64encode', {
    'crypt.base64.encode',
    'crypt.base64_encode',
    'base64.encode',
    'base64_encode',
}, function()
    assert(crypt.base64encode('test') == 'dGVzdA==', 'Base64 encoding failed')
end)
v19('crypt.base64decode', {
    'crypt.base64.decode',
    'crypt.base64_decode',
    'base64.decode',
    'base64_decode',
}, function()
    assert(crypt.base64decode('dGVzdA==') == 'test', 'Base64 decoding failed')
end)
v19('crypt.encrypt', {}, function()
    local v55 = crypt.generatekey()
    local _test, v57 = crypt.encrypt('test', v55, nil, 'CBC')

    assert(v57, 'crypt.encrypt should return an IV')

    local v58 = crypt.decrypt(_test, v55, v57, 'CBC')

    assert(v58 == 'test', 'Failed to decrypt raw string from encrypted data')
end)
v19('crypt.decrypt', {}, function()
    local v59 = crypt.generatekey()
    local v60 = crypt.generatekey()
    local _test2 = crypt.encrypt('test', v59, v60, 'CBC')
    local v62 = crypt.decrypt(_test2, v59, v60, 'CBC')

    assert(v62 == 'test', 'Failed to decrypt raw string from encrypted data')
end)
v19('crypt.generatebytes', {}, function()
    local v63 = math.random(10, 100)
    local v64 = crypt.generatebytes(v63)

    assert(#crypt.base64decode(v64) == v63, 'The decoded result should be ' .. v63 .. ' bytes long (got ' .. #crypt.base64decode(v64) .. ' decoded, ' .. #v64 .. ' raw)')
end)
v19('crypt.generatekey', {}, function()
    local v65 = crypt.generatekey()

    assert(#crypt.base64decode(v65) == 32, 'Generated key should be 32 bytes long when decoded')
end)
v19('crypt.hash', {}, function()
    local v66, v67, v68 = ipairs({
        'sha1',
        'sha384',
        'sha512',
        'md5',
        'sha256',
        'sha3-224',
        'sha3-256',
        'sha3-512',
    })

    while true do
        local v69

        v68, v69 = v66(v67, v68)

        if v68 == nil then
            break
        end

        local _test3 = crypt.hash('test', v69)

        assert(_test3, "crypt.hash on algorithm '" .. v69 .. "' should return a hash")
    end
end)
v19('debug.getconstant', {}, function()
    local function v71()
        print('Hello, world!')
    end

    assert(debug.getconstant(v71, 1) == 'print', 'First constant must be print')
    assert(debug.getconstant(v71, 2) == nil, 'Second constant must be nil')
    assert(debug.getconstant(v71, 3) == 'Hello, world!', "Third constant must be 'Hello, world!'")
end)
v19('debug.getconstants', {}, function()
    local v73 = debug.getconstants(function()
        local v72 = 5000 .. 50000

        print('Hello, world!', v72, warn)
    end)

    assert(v73[1] == 50000, 'First constant must be 50000')
    assert(v73[2] == 'print', 'Second constant must be print')
    assert(v73[3] == nil, 'Third constant must be nil')
    assert(v73[4] == 'Hello, world!', "Fourth constant must be 'Hello, world!'")
    assert(v73[5] == 'warn', 'Fifth constant must be warn')
end)
v19('debug.getinfo', {}, function()
    local v74 = debug.getinfo(function(...)
        print(...)
    end)
    local v75, v76, v77 = pairs({
        source = 'string',
        short_src = 'string',
        func = 'function',
        what = 'string',
        currentline = 'number',
        name = 'string',
        nups = 'number',
        numparams = 'number',
        is_vararg = 'number',
    })

    while true do
        local v78

        v77, v78 = v75(v76, v77)

        if v77 == nil then
            break
        end

        assert(v74[v77] ~= nil, "Did not return a table with a '" .. v77 .. "' field")
        assert(type(v74[v77]) == v78, 'Did not return a table with ' .. v77 .. ' as a ' .. v78 .. ' (got ' .. type(v74[v77]) .. ')')
    end
end)
v19('debug.getproto', {}, function()
    local function v79() end

    local v80 = debug.getproto(v79, 1, true)[1]
    local v81 = debug.getproto(v79, 1)

    assert(v80, 'Failed to get the inner function')
    assert(v80() == true, 'The inner function did not return anything')

    if not v81() then
        return 'Proto return values are disabled on this executor'
    end
end)
v19('debug.getprotos', {}, function()
    local function v82() end

    local v83, v84, v85 = ipairs(debug.getprotos(v82))

    while true do
        v85 = v83(v84, v85)

        if v85 == nil then
            break
        end

        local v86 = debug.getproto(v82, v85, true)[1]
        local v87 = debug.getproto(v82, v85)

        assert(v86(), 'Failed to get inner function ' .. v85)

        if not v87() then
            return 'Proto return values are disabled on this executor'
        end
    end
end)
v19('debug.getstack', {}, function()
    assert(debug.getstack(1, 1) == 'ab', "The first item in the stack should be 'ab'")
    assert(debug.getstack(1)[1] == 'ab', "The first item in the stack table should be 'ab'")
end)
v19('debug.getupvalue', {}, function()
    local function u88() end
    local function v89()
        print(u88)
    end

    assert(debug.getupvalue(v89, 1) == u88, 'Unexpected value returned from debug.getupvalue')
end)
v19('debug.getupvalues', {}, function()
    local function u90() end
    local function v91()
        print(u90)
    end

    local v92 = debug.getupvalues(v91)

    assert(v92[1] == u90, 'Unexpected value returned from debug.getupvalues')
end)
v19('debug.setconstant', {}, function()
    local function v93()
        return 'fail'
    end

    debug.setconstant(v93, 1, 'success')
    assert(v93() == 'success', 'debug.setconstant did not set the first constant')
end)
v19('debug.setstack', {}, function()
    assert((function()
        return 'fail', debug.setstack(1, 1, 'success')
    end)() == 'success', 'debug.setstack did not set the first stack item')
end)
v19('debug.setupvalue', {}, function()
    local function u94()
        return 'fail'
    end
    local function v95()
        return u94()
    end

    debug.setupvalue(v95, 1, function()
        return 'success'
    end)
    assert(v95() == 'success', 'debug.setupvalue did not set the first upvalue')
end)

if isfolder and (makefolder and delfolder) then
    if isfolder('.tests') then
        delfolder('.tests')
    end

    makefolder('.tests')
end

v19('readfile', {}, function()
    writefile('.tests/readfile.txt', 'success')
    assert(readfile('.tests/readfile.txt') == 'success', 'Did not return the contents of the file')
end)
v19('listfiles', {}, function()
    makefolder('.tests/listfiles')
    writefile('.tests/listfiles/test_1.txt', 'success')
    writefile('.tests/listfiles/test_2.txt', 'success')

    local _testslistfiles = listfiles('.tests/listfiles')

    assert(#_testslistfiles == 2, 'Did not return the correct number of files')
    assert(isfile(_testslistfiles[1]), 'Did not return a file path')
    assert(readfile(_testslistfiles[1]) == 'success', 'Did not return the correct files')
    makefolder('.tests/listfiles_2')
    makefolder('.tests/listfiles_2/test_1')
    makefolder('.tests/listfiles_2/test_2')

    local _testslistfiles_2 = listfiles('.tests/listfiles_2')

    assert(#_testslistfiles_2 == 2, 'Did not return the correct number of folders')
    assert(isfolder(_testslistfiles_2[1]), 'Did not return a folder path')
end)
v19('writefile', {}, function()
    writefile('.tests/writefile.txt', 'success')
    assert(readfile('.tests/writefile.txt') == 'success', 'Did not write the file')

    if not pcall(function()
        writefile('.tests/writefile', 'success')
        assert(isfile('.tests/writefile.txt'))
    end) then
        return 'This executor requires a file extension in writefile'
    end
end)
v19('makefolder', {}, function()
    makefolder('.tests/makefolder')
    assert(isfolder('.tests/makefolder'), 'Did not create the folder')
end)
v19('appendfile', {}, function()
    writefile('.tests/appendfile.txt', 'su')
    appendfile('.tests/appendfile.txt', 'cce')
    appendfile('.tests/appendfile.txt', 'ss')
    assert(readfile('.tests/appendfile.txt') == 'success', 'Did not append the file')
end)
v19('isfile', {}, function()
    writefile('.tests/isfile.txt', 'success')
    assert(isfile('.tests/isfile.txt') == true, 'Did not return true for a file')
    assert(isfile('.tests') == false, 'Did not return false for a folder')
    assert(isfile('.tests/doesnotexist.exe') == false, 'Did not return false for a nonexistent path (got ' .. tostring(isfile('.tests/doesnotexist.exe')) .. ')')
end)
v19('isfolder', {}, function()
    assert(isfolder('.tests') == true, 'Did not return false for a folder')
    assert(isfolder('.tests/doesnotexist.exe') == false, 'Did not return false for a nonexistent path (got ' .. tostring(isfolder('.tests/doesnotexist.exe')) .. ')')
end)
v19('delfolder', {}, function()
    makefolder('.tests/delfolder')
    delfolder('.tests/delfolder')
    assert(isfolder('.tests/delfolder') == false, 'Failed to delete folder (isfolder = ' .. tostring(isfolder('.tests/delfolder')) .. ')')
end)
v19('delfile', {}, function()
    writefile('.tests/delfile.txt', 'Hello, world!')
    delfile('.tests/delfile.txt')
    assert(isfile('.tests/delfile.txt') == false, 'Failed to delete file (isfile = ' .. tostring(isfile('.tests/delfile.txt')) .. ')')
end)
v19('loadfile', {}, function()
    writefile('.tests/loadfile.txt', 'return ... + 1')
    assert(assert(loadfile('.tests/loadfile.txt'))(1) == 2, 'Failed to load a file with arguments')
    writefile('.tests/loadfile.txt', 'f')

    local _testsloadfiletxt, v99 = loadfile('.tests/loadfile.txt')
    local v100 = assert

    if v99 then
        v99 = not _testsloadfiletxt
    end

    v100(v99, 'Did not return an error message for a compiler error')
end)
v19('dofile', {})
v19('isrbxactive', {
    'isgameactive',
}, function()
    assert(type(isrbxactive()) == 'boolean', 'Did not return a boolean value')
end)
v19('mouse1click', {})
v19('mouse1press', {})
v19('mouse1release', {})
v19('mouse2click', {})
v19('mouse2press', {})
v19('mouse2release', {})
v19('mousemoveabs', {})
v19('mousemoverel', {})
v19('mousescroll', {})
v19('fireclickdetector', {}, function()
    local _ClickDetector = Instance.new('ClickDetector')

    fireclickdetector(_ClickDetector, 50, 'MouseHoverEnter')
end)
v19('getcallbackvalue', {}, function()
    local _BindableFunction = Instance.new('BindableFunction')

    local function v103() end

    _BindableFunction.OnInvoke = v103

    assert(getcallbackvalue(_BindableFunction, 'OnInvoke') == v103, 'Did not return the correct value')
end)
v19('getconnections', {}, function()
    local _BindableEvent = Instance.new('BindableEvent')

    _BindableEvent.Event:Connect(function() end)

    local v105 = getconnections(_BindableEvent.Event)[1]
    local v106, v107, v108 = pairs({
        Enabled = 'boolean',
        ForeignState = 'boolean',
        LuaConnection = 'boolean',
        Function = 'function',
        Thread = 'thread',
        Fire = 'function',
        Defer = 'function',
        Disconnect = 'function',
        Disable = 'function',
        Enable = 'function',
    })

    while true do
        local v109

        v108, v109 = v106(v107, v108)

        if v108 == nil then
            break
        end

        assert(v105[v108] ~= nil, "Did not return a table with a '" .. v108 .. "' field")
        assert(type(v105[v108]) == v109, 'Did not return a table with ' .. v108 .. ' as a ' .. v109 .. ' (got ' .. type(v105[v108]) .. ')')
    end
end)
v19('getcustomasset', {}, function()
    writefile('.tests/getcustomasset.txt', 'success')

    local _testsgetcustomassettxt = getcustomasset('.tests/getcustomasset.txt')

    assert(type(_testsgetcustomassettxt) == 'string', 'Did not return a string')
    assert(#_testsgetcustomassettxt > 0, 'Returned an empty string')
    assert(string.match(_testsgetcustomassettxt, 'rbxasset://') == 'rbxasset://', 'Did not return an rbxasset url')
end)
v19('gethiddenproperty', {}, function()
    local _Fire2 = Instance.new('Fire')
    local v112, v113 = gethiddenproperty(_Fire2, 'size_xml')

    assert(v112 == 5, 'Did not return the correct value')
    assert(v113 == true, 'Did not return whether the property was hidden')
end)
v19('sethiddenproperty', {}, function()
    local _Fire3 = Instance.new('Fire')
    local v115 = sethiddenproperty(_Fire3, 'size_xml', 10)

    assert(v115, 'Did not return true for the hidden property')
    assert(gethiddenproperty(_Fire3, 'size_xml') == 10, 'Did not set the hidden property')
end)
v19('gethui', {}, function()
    assert(typeof(gethui()) == 'Instance', 'Did not return an Instance')
end)
v19('getinstances', {}, function()
    assert(getinstances()[1]:IsA('Instance'), 'The first value is not an Instance')
end)
v19('getnilinstances', {}, function()
    assert(getnilinstances()[1]:IsA('Instance'), 'The first value is not an Instance')
    assert(getnilinstances()[1].Parent == nil, 'The first value is not parented to nil')
end)
v19('isscriptable', {}, function()
    local _Fire4 = Instance.new('Fire')

    assert(isscriptable(_Fire4, 'size_xml') == false, 'Did not return false for a non-scriptable property (size_xml)')
    assert(isscriptable(_Fire4, 'Size') == true, 'Did not return true for a scriptable property (Size)')
end)
v19('setscriptable', {}, function()
    local _Fire5 = Instance.new('Fire')
    local v118 = setscriptable(_Fire5, 'size_xml', true)

    assert(v118 == false, 'Did not return false for a non-scriptable property (size_xml)')
    assert(isscriptable(_Fire5, 'size_xml') == true, 'Did not set the scriptable property')

    local _Fire6 = Instance.new('Fire')

    assert(isscriptable(_Fire6, 'size_xml') == false, '\u{fffd}\u{fffd}\u{fe0f}\u{26a0}\u{fe0f} setscriptable persists between unique instances \u{26a0}\u{fe0f}\u{26a0}\u{fe0f}')
end)
v19('setrbxclipboard', {})
v19('getrawmetatable', {}, function()
    local v120 = {
        __metatable = 'Locked!',
    }
    local v121 = setmetatable({}, v120)

    assert(getrawmetatable(v121) == v120, 'Did not return the metatable')
end)
v19('hookmetamethod', {}, function()
    local v122 = setmetatable({}, {
        __index = newcclosure(function()
            return false
        end),
        __metatable = 'Locked!',
    })
    local v123 = hookmetamethod(v122, '__index', function()
        return true
    end)

    assert(v122.test == true, 'Failed to hook a metamethod and change the return value')
    assert(v123() == false, 'Did not return the original function')
end)
v19('getnamecallmethod', {}, function()
    local u124 = nil
    local u125 = nil
    local _ = hookmetamethod(game, '__namecall', function(...)
        if not u124 then
            u124 = getnamecallmethod()
        end

        return u125(...)
    end)

    game:GetService('Lighting')
    assert(u124 == 'GetService', 'Did not get the correct method (GetService)')
end)
v19('isreadonly', {}, function()
    local v126 = {}

    table.freeze(v126)
    assert(isreadonly(v126), 'Did not return true for a read-only table')
end)
v19('setrawmetatable', {}, function()
    local v127 = setmetatable({}, {
        __index = function()
            return false
        end,
        __metatable = 'Locked!',
    })
    local v128 = setrawmetatable(v127, {
        __index = function()
            return true
        end,
    })

    assert(v127, 'Did not return the original object')
    assert(v127.test == true, 'Failed to change the metatable')

    if v128 then
        return v128 == v127 and 'Returned the original object' or 'Did not return the original object'
    end
end)
v19('setreadonly', {}, function()
    local v129 = {success = false}

    table.freeze(v129)
    setreadonly(v129, false)

    v129.success = true

    assert(v129.success, 'Did not allow the table to be modified')
end)
v19('identifyexecutor', {
    'getexecutorname',
}, function()
    local v130, v131 = identifyexecutor()

    assert(type(v130) == 'string', 'Did not return a string for the name')

    return type(v131) == 'string' and 'Returns version as a string' or 'Does not return version'
end)
v19('lz4compress', {}, function()
    local v132 = 'Hello, world!'
    local v133 = lz4compress(v132)

    assert(type(v133) == 'string', 'Compression did not return a string')
    assert(lz4decompress(v133, #v132) == v132, 'Decompression did not return the original string')
end)
v19('lz4decompress', {}, function()
    local v134 = 'Hello, world!'
    local v135 = lz4compress(v134)

    assert(type(v135) == 'string', 'Compression did not return a string')
    assert(lz4decompress(v135, #v134) == v134, 'Decompression did not return the original string')
end)
v19('messagebox', {})
v19('queue_on_teleport', {
    'queueonteleport',
})
v19('request', {
    'http.request',
    'http_request',
}, function()
    local v136 = request({
        Url = 'https://httpbin.org/user-agent',
        Method = 'GET',
    })

    assert(type(v136) == 'table', 'Response must be a table')
    assert(v136.StatusCode == 200, 'Did not return a 200 status code')

    local v137 = game:GetService('HttpService'):JSONDecode(v136.Body)

    assert(type(v137) == 'table' and type(v137['user-agent']) == 'string', 'Did not return a table with a user-agent key')

    return 'User-Agent: ' .. v137['user-agent']
end)
v19('setclipboard', {
    'toclipboard',
})
v19('setfpscap', {}, function()
    local _RenderStepped = game:GetService('RunService').RenderStepped

    local function v140()
        _RenderStepped:Wait()

        local v139 = 0

        for _ = 1, 5 do
            v139 = v139 + 1 / _RenderStepped:Wait()
        end

        return math.round(v139 / 5)
    end

    setfpscap(60)

    local v141 = v140()

    setfpscap(0)

    return v141 .. 'fps @60 \u{2022} ' .. v140() .. 'fps @0'
end)
v19('getgc', {}, function()
    local v142 = getgc()

    assert(type(v142) == 'table', 'Did not return a table')
    assert(#v142 > 0, 'Did not return a table with any values')
end)
v19('getgenv', {}, function()
    getgenv().__TEST_GLOBAL = true

    assert(__TEST_GLOBAL, 'Failed to set a global variable')

    getgenv().__TEST_GLOBAL = nil
end)
v19('getloadedmodules', {}, function()
    local v143 = getloadedmodules()

    assert(type(v143) == 'table', 'Did not return a table')
    assert(#v143 > 0, 'Did not return a table with any values')
    assert(typeof(v143[1]) == 'Instance', 'First value is not an Instance')
    assert(v143[1]:IsA('ModuleScript'), 'First value is not a ModuleScript')
end)
v19('getrenv', {}, function()
    assert(_G ~= getrenv()._G, 'The variable _G in the executor is identical to _G in the game')
end)
v19('getrunningscripts', {}, function()
    local v144 = getrunningscripts()

    assert(type(v144) == 'table', 'Did not return a table')
    assert(#v144 > 0, 'Did not return a table with any values')
    assert(typeof(v144[1]) == 'Instance', 'First value is not an Instance')
    assert(v144[1]:IsA('ModuleScript') or v144[1]:IsA('LocalScript'), 'First value is not a ModuleScript or LocalScript')
end)
v19('getscriptbytecode', {
    'dumpstring',
}, function()
    local _Animate2 = game:GetService('Players').LocalPlayer.Character.Animate
    local v146 = getscriptbytecode(_Animate2)

    assert(type(v146) == 'string', 'Did not return a string for Character.Animate (a ' .. _Animate2.ClassName .. ')')
end)
v19('getscripthash', {}, function()
    local u147 = game:GetService('Players').LocalPlayer.Character.Animate:Clone()
    local v148 = getscripthash(u147)
    local _Source = u147.Source

    u147.Source = "print('Hello, world!')"

    task.defer(function()
        u147.Source = _Source
    end)

    local v150 = getscripthash(u147)

    assert(v148 ~= v150, 'Did not return a different hash for a modified script')
    assert(v150 == getscripthash(u147), 'Did not return the same hash for a script with the same source')
end)
v19('getscripts', {}, function()
    local v151 = getscripts()

    assert(type(v151) == 'table', 'Did not return a table')
    assert(#v151 > 0, 'Did not return a table with any values')
    assert(typeof(v151[1]) == 'Instance', 'First value is not an Instance')
    assert(v151[1]:IsA('ModuleScript') or v151[1]:IsA('LocalScript'), 'First value is not a ModuleScript or LocalScript')
end)
v19('getsenv', {}, function()
    local _Animate3 = game:GetService('Players').LocalPlayer.Character.Animate
    local v153 = getsenv(_Animate3)

    assert(type(v153) == 'table', 'Did not return a table for Character.Animate (a ' .. _Animate3.ClassName .. ')')
    assert(v153.script == _Animate3, 'The script global is not identical to Character.Animate')
end)
v19('getthreadidentity', {
    'getidentity',
    'getthreadcontext',
}, function()
    assert(type(getthreadidentity()) == 'number', 'Did not return a number')
end)
v19('setthreadidentity', {
    'setidentity',
    'setthreadcontext',
}, function()
    setthreadidentity(3)
    assert(getthreadidentity() == 3, 'Did not set the thread identity')
end)
v19('Drawing', {})
v19('Drawing.new', {}, function()
    local _Square = Drawing.new('Square')

    _Square.Visible = false

    local v155 = pcall(function()
        _Square:Destroy()
    end)

    assert(v155, 'Drawing:Destroy() should not throw an error')
end)
v19('Drawing.Fonts', {}, function()
    assert(Drawing.Fonts.UI == 0, 'Did not return the correct id for UI')
    assert(Drawing.Fonts.System == 1, 'Did not return the correct id for System')
    assert(Drawing.Fonts.Plex == 2, 'Did not return the correct id for Plex')
    assert(Drawing.Fonts.Monospace == 3, 'Did not return the correct id for Monospace')
end)
v19('isrenderobj', {}, function()
    local _Image = Drawing.new('Image')

    _Image.Visible = true

    assert(isrenderobj(_Image) == true, 'Did not return true for an Image')
    assert(isrenderobj(newproxy()) == false, 'Did not return false for a blank table')
end)
v19('getrenderproperty', {}, function()
    local _Image2 = Drawing.new('Image')

    _Image2.Visible = true

    assert(type(getrenderproperty(_Image2, 'Visible')) == 'boolean', 'Did not return a boolean value for Image.Visible')

    local v158, v159 = pcall(function()
        return getrenderproperty(_Image2, 'Color')
    end)

    if not (v158 and v159) then
        return 'Image.Color is not supported'
    end
end)
v19('setrenderproperty', {}, function()
    local _Square2 = Drawing.new('Square')

    _Square2.Visible = true

    setrenderproperty(_Square2, 'Visible', false)
    assert(_Square2.Visible == false, 'Did not set the value for Square.Visible')
end)
v19('cleardrawcache', {}, function()
    cleardrawcache()
end)
v19('WebSocket', {})
v19('WebSocket.connect', {}, function()
    local _wsechowebsocketevents = WebSocket.connect('ws://echo.websocket.events')

    assert(type(_wsechowebsocketevents) == 'table' or type(_wsechowebsocketevents) == 'userdata', 'Did not return a table or userdata')

    local v162, v163, v164 = pairs({
        Send = 'function',
        Close = 'function',
        OnMessage = {
            'table',
            'userdata',
        },
        OnClose = {
            'table',
            'userdata',
        },
    })

    while true do
        local v165

        v164, v165 = v162(v163, v164)

        if v164 == nil then
            break
        end
        if type(v165) ~= 'table' then
            assert(type(_wsechowebsocketevents[v164]) == v165, 'Did not return a ' .. v165 .. ' for ' .. v164 .. ' (a ' .. type(_wsechowebsocketevents[v164]) .. ')')
        else
            assert(table.find(v165, type(_wsechowebsocketevents[v164])), 'Did not return a ' .. table.concat(v165, ', ') .. ' for ' .. v164 .. ' (a ' .. type(_wsechowebsocketevents[v164]) .. ')')
        end
    end

    _wsechowebsocketevents:Close()
end)

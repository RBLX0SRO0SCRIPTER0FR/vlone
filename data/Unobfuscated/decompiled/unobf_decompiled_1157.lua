
local u1 = 'Starfall'
local u2 = 'https://raw.githubusercontent.com/' .. 'Severitysvc' .. '/' .. u1 .. '/main/'

local function v11(p3, p4)
    if getgenv and getgenv().StarfallOwner then
        local v5 = u1 .. '/' .. p3 .. (p4 or '.lua')

        if isfile(v5) then
            return loadfile(v5)()
        end

        error('StarfallOwner detected but file not found: ' .. v5)
    end

    local u6 = u2 .. p3 .. (p4 or '.lua')
    local v7, v8 = pcall(function()
        return game:HttpGet(u6)
    end)

    if v7 then
        local v9, v10 = loadstring(v8)

        if v9 then
            return v9()
        end

        error(('Failed to load script at %s: %s'):format(u6, v10))
    else
        error(('Failed to fetch script at %s: %s'):format(u6, v8))
    end
end

local _utilStructure = v11('util/Structure')

assert(_utilStructure, 'No structure found')

local _librarykeysysSource = v11('library/keysys/Source')

assert(_librarykeysysSource, 'No keysystem found')

local v14 = _utilStructure:GetSupportedTable()

shared.Util = _utilStructure
shared.LoadRawScript = v11

if getgenv and getgenv().CustomProfile then
    _librarykeysysSource('profiles/customs/' .. getgenv().CustomProfile .. '', '', 'PJ7c7tU4Jd')
else
    local v15, v16, v17 = pairs(v14)

    while true do
        local v18

        v17, v18 = v15(v16, v17)

        if v17 == nil then
            break
        end
        if v18.CreatorId and (v18.CreatorId == game.CreatorId and v18.Source) then
            print('Loaded: ' .. v17 .. ' Succesfully :3')

            shared.StarfallKey = true

            _librarykeysysSource(v18.Source, v18.Job, 'PJ7c7tU4Jd')

            return
        end
    end
end

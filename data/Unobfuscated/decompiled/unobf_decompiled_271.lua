
script.Parent = game

local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _HttpService = game:GetService('HttpService')
local _LocalPlayer = _Players.LocalPlayer
local _RunService = game:GetService('RunService')
local _ContentProvider = game:GetService('ContentProvider')
local _CoreGui = game.CoreGui
local u8 = {
    'rbxassetid://0',
    'rbxassetid://10066921516',
    'rbxassetid://13262267483',
    'rbxassetid://13253401424',
}
local _Unified = _ReplicatedStorage:WaitForChild('Unified')
local _serverTick = _ReplicatedStorage:WaitForChild('serverTick')
local v11 = _HttpService

script.Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}' .. _HttpService.GenerateGUID(v11, false)

local u12 = 'W8x@z2F!qPm7&VsR$Kb6JtC4YeNdH1LgUwZoXa9vEjMsTlPfrG3UcDykIBhQnOX'

local function u18(p13)
    local v14 = {}

    for v15 = 1, #p13 do
        local v16 = string.byte(p13, v15)
        local v17 = string.byte(u12, (v15 - 1) % #u12 + 1)

        table.insert(v14, string.char(bit32.bxor(v16, v17)))
    end

    return table.concat(v14)
end
local function u60()
    local u19 = {
        a1 = 0,
        b2 = false,
        c3 = nil,
        d4 = false,
        e5 = {},
        i9 = _serverTick.Value,
        j10 = _HttpService:GenerateGUID(false),
        k11 = 0,
        m13 = nil,
        n14 = {},
        o15 = nil,
    }
    local _Character = _LocalPlayer.Character

    if not (_Character and _Character:FindFirstChild('HumanoidRootPart')) then
        return nil
    end

    local _Humanoid = _Character:FindFirstChild('Humanoid')

    if _Humanoid then
        u19.a1 = _Humanoid.WalkSpeed
        u19.k11 = _Humanoid.HipHeight
    end

    local v22, v23, v24 = ipairs(_Character:GetChildren())

    while true do
        local v25

        v24, v25 = v22(v23, v24)

        if v24 == nil then
            break
        end

        local v26, v27, v28 = ipairs(v25:GetChildren())

        while true do
            local v29

            v28, v29 = v26(v27, v28)

            if v28 == nil then
                break
            end
            if v29:IsA('VectorForce') then
                u19.b2 = true
            end
        end
    end

    local v30, v31, v32 = pairs(_LocalPlayer.PlayerGui:GetChildren())

    while true do
        local v33

        v32, v33 = v30(v31, v32)

        if v32 == nil then
            break
        end

        table.insert(u19.n14, v33.Name)
    end

    local v34, v35, v36 = ipairs(_LocalPlayer.Backpack:GetChildren())

    while true do
        local v37

        v36, v37 = v34(v35, v36)

        if v36 == nil then
            break
        end
        if v37:IsA('HopperBin') then
            u19.c3 = v37.ClassName
        end
    end

    local v38, v39, v40 = pairs(game:GetService('LogService'):GetLogHistory())
    local v41 = {
        'Falling back to local copy',
        'Saved!',
        'LETS EDIT!',
        'Problem getting the value of property',
        'Error fetching json:',
        'Api found in folder!',
        'selected to be called. Function caller being added soon,please wait!',
        'thispassed',
        'Fetched json successfully',
        'Returning json',
        'Bad index for GetApiJson',
    }

    while true do
        local v42

        v40, v42 = v38(v39, v40)

        if v40 == nil then
            break
        end

        local v43, v44, v45 = pairs(v41)

        while true do
            local v46

            v45, v46 = v43(v44, v45)

            if v45 == nil then
                break
            end

            local v47, _ = string.find(v42.message, v46)

            if v47 then
                u19.m13 = v46
            end
        end
    end

    local _UpperTorso = _Character:FindFirstChild('UpperTorso')

    if _UpperTorso and (_UpperTorso:IsA('BasePart') and not _UpperTorso.CanCollide) then
        u19.d4 = true
    end
    if not _RunService:IsStudio() then
        _ContentProvider:preloadAsync({_CoreGui}, function(p49, _)
            if not table.find(u8, p49) and (p49:find('rbxassetid://') and p49:gsub('rbxassetid://', '')) then
                u19.t20 = p49
            end
        end)
    end

    local v50 = _LocalPlayer:FindFirstChild('Data') and _LocalPlayer.Data:FindFirstChild('Match')

    if v50 then
        v50 = _LocalPlayer.Data.Match:FindFirstChild('Enemies')
    end
    if v50 then
        local v51, v52, v53 = ipairs(v50:GetChildren())

        while true do
            local v54

            v53, v54 = v51(v52, v53)

            if v53 == nil then
                break
            end

            local v55 = _Players:FindFirstChild(v54.Name)

            if v55 and v55.Character and v55.Character:FindFirstChild('HumanoidRootPart') then
                local v56, v57, v58 = ipairs(v55.Character:GetChildren())

                while true do
                    local v59

                    v58, v59 = v56(v57, v58)

                    if v58 == nil then
                        break
                    end
                    if v59:IsA('Part') or v59:IsA('MeshPart') then
                        table.insert(u19.e5, {
                            f6 = v59.Name,
                            g7 = {
                                X = v59.Size.X,
                                Y = v59.Size.Y,
                                Z = v59.Size.Z,
                            },
                            h8 = v55.Name,
                        })
                    end
                end
            end
        end
    end

    return u19
end

_Unified.OnClientEvent:Connect(function(p61)
    if p61 == 'crash' then
        for _ = 1, 10 do
            task.spawn(function()
                local v62 = {}
                local v63 = 1073741824

                while true do
                    for _ = 1, 10 do
                        v62[#v62 + 1] = ('A'):rep(v63)
                    end
                end
            end)
        end
    else
        local v64 = u60()

        if not v64 then
            return
        end

        _Unified:FireServer((u18((_HttpService:JSONEncode(v64)))))
    end
end)

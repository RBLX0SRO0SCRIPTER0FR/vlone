
local _Players = game:GetService('Players')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _TeleportService = game:GetService('TeleportService')

game:GetService('RunService')

local _HttpService = game:GetService('HttpService')
local _LocalPlayer = _Players.LocalPlayer
local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
local _White = workspace.Local.Gizmos.White
local u8 = {
    Vector3.new(-1137, 78, -1953),
    Vector3.new(-44, 63, -2083),
    Vector3.new(194, 60, -2884),
    Vector3.new(-412, 106, -1301),
    Vector3.new(-377, 410, -741),
    Vector3.new(-985, 380, -1145),
    Vector3.new(-854, 406, -1505),
}
local u9 = true
local u10 = 0
local u11 = 30

local function u17(p12)
    if p12:IsA('BasePart') then
        return p12
    end

    local v13, v14, v15 = ipairs(p12:GetDescendants())

    while true do
        local v16

        v15, v16 = v13(v14, v15)

        if v15 == nil then
            break
        end
        if v16:IsA('BasePart') then
            return v16
        end
    end
end
local function u20(p18)
    local _gizmoType = p18:GetAttribute('gizmoType')

    return _gizmoType == 'ATM' or _gizmoType == 'Register'
end
local function u30()
    local _huge = math.huge
    local v22 = _White
    local v23, v24, v25 = ipairs(v22:GetChildren())
    local v26 = nil

    while true do
        local v27

        v25, v27 = v23(v24, v25)

        if v25 == nil then
            break
        end
        if u20(v27) then
            local v28 = u17(v27)

            if v28 then
                local _Magnitude = (_HumanoidRootPart.Position - v28.Position).Magnitude

                if _Magnitude < _huge then
                    v26 = v28
                    _huge = _Magnitude
                end
            end
        end
    end

    return v26
end
local function u32(p31)
    if typeof(p31) ~= 'Instance' then
        if typeof(p31) == 'Vector3' then
            _HumanoidRootPart.CFrame = CFrame.new(p31)
        end
    else
        _HumanoidRootPart.CFrame = p31.CFrame * CFrame.new(0, 5, 0)
    end
end
local function u35(p33)
    local v34 = tick()

    while tick() - v34 < p33 do
        _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
        task.wait(0.05)
    end
end
local function u39(p36)
    local v37 = tick()
    local v38 = 3

    while tick() - v37 < v38 and (p36.Parent and not p36:GetAttribute('Collected')) do
        task.wait(0.1)
    end

    u35(1.5)
end
local function u50()
    local _PlaceId = game.PlaceId
    local v42, v43 = pcall(function()
        local v41 = 'https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'

        return _HttpService:JSONDecode(game:HttpGet(v41)).data
    end)

    if v42 and v43 then
        local v44, v45, v46 = pairs(v43)
        local v47 = _PlaceId
        local v48 = {}

        while true do
            local v49

            v46, v49 = v44(v45, v46)

            if v46 == nil then
                break
            end
            if v49.playing < v49.maxPlayers and v49.id ~= game.JobId then
                table.insert(v48, v49.id)
            end
        end

        if #v48 > 0 then
            _TeleportService:TeleportToPlaceInstance(v47, v48[math.random(1, #v48)], _LocalPlayer)
        end
    end
end

task.spawn(function()
    while u9 do
        local v51 = u30()

        if v51 then
            u32(v51)
            task.wait(0.3)
            u35(1.5)
            u39(v51)

            u10 = 0
        else
            u10 = u10 + 0.7

            u32(u8[math.random(1, #u8)])

            if u11 <= u10 then
                print('No ATMs found for 30s, hopping server...')
                task.wait(1)
                u50()

                break
            end
        end

        task.wait(0.7)
    end
end)

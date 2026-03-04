
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _Humanoid = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')
local u3 = {
    'rbxassetid://103661896146234',
    'rbxassetid://123467781413827',
    'rbxassetid://81293956936185',
    'rbxassetid://92878431977076',
    'rbxassetid://73680041416077',
}
local v4, v5, v6 = ipairs(u3)
local u7 = {}
local u8 = {
    ['rbxassetid://15428596914'] = true,
    ['rbxassetid://15428598126'] = true,
    ['rbxassetid://15428599352'] = true,
    ['rbxassetid://17052435815'] = true,
    ['rbxassetid://17052538064'] = true,
    ['rbxassetid://17052734846'] = true,
    ['rbxassetid://17052798330'] = true,
}
local u9 = nil

while true do
    local v10

    v6, v10 = v4(v5, v6)

    if v6 == nil then
        break
    end

    local _Animation = Instance.new('Animation')

    _Animation.AnimationId = v10

    local v12 = _Humanoid:LoadAnimation(_Animation)

    v12.Priority = Enum.AnimationPriority.Action
    u7[v10] = v12
end

_Humanoid.AnimationPlayed:Connect(function(p13)
    if u8[p13.Animation.AnimationId] then
        task.defer(function()
            p13:Stop()
        end)

        local v14, v15, v16 = ipairs(u3)
        local v17 = {}

        while true do
            local v18

            v16, v18 = v14(v15, v16)

            if v16 == nil then
                break
            end
            if v18 ~= u9 then
                table.insert(v17, v18)
            end
        end

        if #v17 == 0 then
            v17 = u3
        end

        local v19 = v17[math.random(1, #v17)]

        u9 = v19

        local v20, v21, v22 = pairs(u7)

        while true do
            local v23

            v22, v23 = v20(v21, v22)

            if v22 == nil then
                break
            end
            if v23.IsPlaying then
                v23:Stop()
            end
        end

        u7[v19]:Play()
    end
end)

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer2 = _Players.LocalPlayer
local u27 = {
    ['rbxassetid://15428596914'] = true,
    ['rbxassetid://15428598126'] = true,
    ['rbxassetid://15428599352'] = true,
    ['rbxassetid://17052435815'] = true,
    ['rbxassetid://17052538064'] = true,
    ['rbxassetid://17052734846'] = true,
    ['rbxassetid://17052798330'] = true,
    ['rbxassetid://9579763957'] = true,
}

local function v35()
    local _Character = _LocalPlayer2.Character

    if _Character then
        local _Humanoid2 = _Character:FindFirstChildOfClass('Humanoid')

        if _Humanoid2 then
            local v30, v31, v32 = ipairs(_Humanoid2:GetPlayingAnimationTracks())

            while true do
                local v33

                v32, v33 = v30(v31, v32)

                if v32 == nil then
                    break
                end

                local _Animation2 = v33.Animation

                if _Animation2 and u27[_Animation2.AnimationId] then
                    v33:Stop()
                    _Animation2:Destroy()
                end
            end
        end
    else
        return
    end
end

_RunService.RenderStepped:Connect(v35)
print('see the magic')

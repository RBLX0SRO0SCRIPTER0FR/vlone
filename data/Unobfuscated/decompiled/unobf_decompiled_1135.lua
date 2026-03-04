
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer = _Players.LocalPlayer

math.randomseed(tick())

local function u8()
    local v5 = {
        'I',
        'l',
        '1',
        'i',
        '|',
    }
    local v6 = {}

    for v7 = 1, math.random(12, 20)do
        v6[v7] = v5[math.random(1, #v5)]
    end

    return table.concat(v6)
end

local u9 = {}
local u10 = {
    Attackers = Color3.fromRGB(255, 140, 140),
    Defenders = Color3.fromRGB(140, 140, 255),
    Unknown = Color3.fromRGB(200, 200, 200),
}
local u11 = {}
local u12 = {
    Attackers = nil,
    Defenders = nil,
}
local u13 = nil
local _Folder = Instance.new('Folder')

_Folder.Name = u8()
_Folder.Parent = game:GetService('CoreGui')

local function u20()
    local v15 = _Workspace
    local v16, v17, v18 = pairs(v15:GetChildren())

    while true do
        local v19

        v18, v19 = v16(v17, v18)

        if v18 == nil then
            break
        end
        if v19:IsA('Model') and string.match(v19.Name, '[Il_]+') then
            return v19
        end
    end
end
local function u24(p21)
    local _Shirt = p21:FindFirstChildOfClass('Shirt')

    if _Shirt then
        local _ShirtTemplate = _Shirt.ShirtTemplate

        if _ShirtTemplate == 'rbxassetid://71322661859196' then
            return 'Attackers'
        end
        if _ShirtTemplate == 'rbxassetid://82267040223924' then
            return 'Defenders'
        end
    end
end
local function u39()
    u13 = u20()

    if not u13 then
        return
    end

    local v25 = u13
    local v26, v27, v28 = pairs(v25:GetChildren())

    while true do
        local v29

        v28, v29 = v26(v27, v28)

        if v28 == nil then
            return
        end
        if v29:IsA('Model') then
            local v30, v31, v32 = pairs(v29:GetChildren())

            while true do
                local v33

                v32, v33 = v30(v31, v32)

                if v32 == nil then
                    break
                end
                if v33:IsA('Model') then
                    local v34 = u24(v33)

                    if v34 then
                        if v34 == 'Attackers' then
                            u12.Attackers = v29
                        else
                            u12.Defenders = v29
                        end

                        local v35, v36, v37 = pairs(v29:GetChildren())

                        while true do
                            local v38

                            v37, v38 = v35(v36, v37)

                            if v37 == nil then
                                break
                            end
                            if v38:IsA('Model') then
                                u11[v38.Name] = v34
                            end
                        end

                        break
                    end
                end
            end
        end
    end
end
local function u55(p40)
    if u11[p40] then
        return u11[p40]
    end
    if u13 then
        local v41 = u13
        local v42, v43, v44 = pairs(v41:GetChildren())

        while true do
            local v45

            v44, v45 = v42(v43, v44)

            if v44 == nil then
                break
            end
            if v45:IsA('Model') then
                local v46, v47, v48 = pairs(v45:GetChildren())

                while true do
                    local v49

                    v48, v49 = v46(v47, v48)

                    if v48 == nil then
                        break
                    end
                    if v49:IsA('Model') and v49.Name == p40 then
                        local v50

                        if v45 ~= u12.Attackers then
                            if v45 ~= u12.Defenders then
                                v50 = u24(v49)

                                if not v50 then
                                    local v51, v52, v53 = pairs(v45:GetChildren())

                                    while true do
                                        local v54

                                        v53, v54 = v51(v52, v53)

                                        if v53 == nil then
                                            break
                                        end
                                        if v54:IsA('Model') and v54.Name ~= p40 then
                                            v50 = u24(v54)

                                            if v50 then
                                                break
                                            end
                                        end
                                    end
                                end
                            else
                                v50 = 'Defenders'
                            end
                        else
                            v50 = 'Attackers'
                        end
                        if v50 then
                            u11[p40] = v50

                            return v50
                        end
                    end
                end
            end
        end
    end

    return 'Unknown'
end
local function u58(p56)
    local _Humanoid = p56:FindFirstChildOfClass('Humanoid')

    if _Humanoid then
        _Humanoid = _Humanoid.Health > 0
    end

    return _Humanoid
end
local function u63(p59, p60)
    local _Highlight = Instance.new('Highlight')

    _Highlight.Name = u8()
    _Highlight.Adornee = p59
    _Highlight.FillTransparency = 0.55
    _Highlight.OutlineTransparency = 0.2
    _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

    local v62 = u10[p60] or u10.Unknown

    _Highlight.FillColor = v62
    _Highlight.OutlineColor = v62
    _Highlight.Parent = _Folder

    return _Highlight
end
local function u65(p64)
    if u9[p64] then
        u9[p64]:Destroy()

        u9[p64] = nil
    end
end
local function u71(p66, p67)
    local _HumanoidRootPart = p66:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart and ((_HumanoidRootPart.Position - _LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 1000 and u58(p66)) then
        local v69 = u9[p66.Name]

        if not v69 then
            v69 = u63(p66, p67)
            u9[p66.Name] = v69
        end

        local v70 = u10[p67] or u10.Unknown

        v69.FillColor = v70
        v69.OutlineColor = v70
        v69.Adornee = p66
        v69.Enabled = true
    else
        u65(p66.Name)
    end
end
local function v77()
    local v72 = _Players
    local v73, v74, v75 = pairs(v72:GetPlayers())

    while true do
        local v76

        v75, v76 = v73(v74, v75)

        if v75 == nil then
            break
        end
        if v76 ~= _LocalPlayer and v76.Character then
            u71(v76.Character, u55(v76.Name))
        end
    end
end

_Players.PlayerAdded:Connect(function(p78)
    p78.CharacterAdded:Connect(function(p79)
        task.wait(0.5)
        u71(p79, u55(p78.Name))
    end)
    p78.CharacterRemoving:Connect(function()
        u65(p78.Name)
    end)
end)
_Players.PlayerRemoving:Connect(function(p80)
    u65(p80.Name)
end)
u39()
_RunService.Heartbeat:Connect(v77)
spawn(function()
    while task.wait(5) do
        u39()
    end
end)
_LocalPlayer.AncestryChanged:Connect(function()
    local v81, v82, v83 = pairs(u9)

    while true do
        local v84

        v83, v84 = v81(v82, v83)

        if v83 == nil then
            break
        end
        if v84 then
            v84:Destroy()
        end
    end

    if _Folder then
        _Folder:Destroy()
    end
end)

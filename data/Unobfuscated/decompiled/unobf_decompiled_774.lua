
local _Players = game:GetService('Players')

game:GetService('TweenService')
game:GetService('RunService')

local _LocalPlayer = _Players.LocalPlayer
local v3 = workspace
local _Map = v3:WaitForChild('Map')
local _Vehicles = v3:WaitForChild('Vehicles')
local u6 = false

local function u10(p7, p8)
    local v9 = tick()

    while not p7() do
        if p8 and p8 <= tick() - v9 then
            return false
        end

        task.wait(0.03)
    end

    return true
end
local function u13()
    local u11 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

    u10(function()
        local v12 = u11

        if v12 then
            v12 = u11:FindFirstChildOfClass('Humanoid')
        end

        return v12
    end, 5)

    return u11
end
local function u19()
    local v14 = _Vehicles
    local v15, v16, v17 = pairs(v14:GetChildren())

    while true do
        local v18

        v17, v18 = v15(v16, v17)

        if v17 == nil then
            break
        end
        if v18:GetAttribute('Owner') == _LocalPlayer.Name then
            return v18
        end
    end

    return nil
end
local function u27(p20, p21)
    local v22, v23, v24 = pairs(p20:GetDescendants())
    local v25 = {}

    while true do
        local u26

        v24, u26 = v22(v23, v24)

        if v24 == nil then
            break
        end
        if u26:IsA('BasePart') then
            v25[u26] = u26.Anchored

            pcall(function()
                u26.Anchored = p21
            end)
        end
    end

    return v25
end
local function u34(p28)
    local v29, v30, v31 = pairs(p28)

    while true do
        local u32, u33 = v29(v30, v31)

        if u32 == nil then
            break
        end

        v31 = u32

        if u32 and u32.Parent then
            pcall(function()
                u32.Anchored = u33
            end)
        end
    end
end
local function u41(p35, p36, p37)
    local v38 = p35:GetPivot()
    local v39 = tick()
    local v40 = p37 or 0.6

    while tick() - v39 < v40 do
        p35:PivotTo((v38:Lerp(p36, (math.clamp((tick() - v39) / v40, 0, 1)))))
        task.wait()
    end

    p35:PivotTo(p36)
end
local function u49(p42, p43, p44)
    if not (p42 and p42.Parent) then
        return false
    end

    local u45 = not (p42.PrimaryPart and p42.PrimaryPart.Parent) and p42:FindFirstChildWhichIsA('BasePart')

    if u45 then
        pcall(function()
            p42.PrimaryPart = u45
        end)
    end

    local v46 = u27(p42, true)
    local v47, v48 = pcall(function()
        u41(p42, p43, p44)
    end)

    u34(v46)

    if v47 then
        return true
    end

    warn('moveModelTo error:', v48)

    return false
end
local function u58(p50)
    local u51 = u13()

    if not (u51 and u51.PrimaryPart) then
        return false
    end

    local v52, v53, v54 = pairs(u51:GetDescendants())

    while true do
        local u55

        v54, u55 = v52(v53, v54)

        if v54 == nil then
            break
        end
        if u55:IsA('BodyVelocity') or u55:IsA('BodyAngularVelocity') then
            pcall(function()
                u55:Destroy()
            end)
        end
    end

    local _PrimaryPart = u51.PrimaryPart
    local _BodyVelocity = Instance.new('BodyVelocity')

    _BodyVelocity.Velocity = Vector3.new(0, 0, 0)
    _BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    _BodyVelocity.P = math.huge
    _BodyVelocity.Parent = _PrimaryPart

    pcall(function()
        u51:SetPrimaryPartCFrame(p50)
    end)
    task.wait(0.3)
    pcall(function()
        _BodyVelocity:Destroy()
    end)

    return true
end
local function u60(p59)
    if p59 then
        if type(fireproximityprompt) ~= 'function' then
            pcall(function()
                if typeof(p59) == 'Instance' and p59:IsA('ProximityPrompt') then
                    if p59.HoldDuration and p59.HoldDuration > 0 then
                        p59:InputHoldBegin()
                        task.wait(math.min(0.1, p59.HoldDuration))
                        p59:InputHoldEnd()
                    else
                        p59:InputHoldBegin()
                        task.wait(0.05)
                        p59:InputHoldEnd()
                    end
                end
            end)

            return true
        else
            pcall(fireproximityprompt, p59)

            return true
        end
    else
        return false
    end
end
local function u66()
    local _PlayerGui = _LocalPlayer:FindFirstChild('PlayerGui')

    if not _PlayerGui then
        return false
    end

    local _HUD = _PlayerGui:FindFirstChild('HUD')

    if not _HUD then
        return false
    end

    local _Frames = _HUD:FindFirstChild('Frames')

    if not _Frames then
        return false
    end

    local _Confirmation = _Frames:FindFirstChild('Confirmation')

    if not _Confirmation then
        return false
    end

    local _Confirm = _Confirmation:FindFirstChild('Confirm')

    if _Confirm then
        pcall(function()
            if firesignal then
                firesignal(_Confirm.Activated)
            end
        end)
        pcall(function()
            if _Confirm.Activate then
                _Confirm:Activate()
            end
        end)
        pcall(function()
            if _Confirm.MouseButton1Click then
                _Confirm.MouseButton1Click:Fire()
            end
        end)
    end

    u10(function()
        return not _Confirmation and true or not _Confirmation.Visible
    end, 6)

    return not _Confirmation and true or not _Confirmation.Visible
end
local function u79(p67, p68)
    local v69 = p68 or {}

    if u6 then
        return false, 'busy'
    end

    u6 = true

    if not (p67 and p67.Parent) then
        u6 = false

        return false, 'invalid_car'
    end

    local _SellCar = _Map:FindFirstChild('SellCar')

    if not _SellCar then
        u6 = false

        return false, 'no_sell_part'
    end

    local u71 = _SellCar:GetPivot() * CFrame.new(0, 3, 0)

    u58(u71 * CFrame.new(4, 0, 0))
    task.wait(0.5)

    if not u49(p67, u71, v69.moveDuration or 0.8) then
        warn('Failed to move car cleanly; attempting instant pivot')
        pcall(function()
            p67:PivotTo(u71)
        end)
    end

    task.wait(0.5)

    repeat
        task.wait()
    until _LocalPlayer.GameplayPaused == false

    task.wait(0.3)

    local v72 = _SellCar:FindFirstChild('Prompt') or _SellCar
    local u73

    if v72 then
        u73 = v72:FindFirstChildWhichIsA('ProximityPrompt') or (v72:IsA('ProximityPrompt') and v72 and v72 or nil)
    else
        u73 = nil
    end

    local v74 = tick()
    local v75 = v69.promptTimeout or 10
    local v76 = false

    while tick() - v74 < v75 do
        if u73 then
            pcall(function()
                u60(u73)
            end)
        end

        local _PlayerGui2 = _LocalPlayer:FindFirstChild('PlayerGui')
        local v78 = _PlayerGui2 and _PlayerGui2:FindFirstChild('HUD') and (_PlayerGui2.HUD:FindFirstChild('Frames') and _PlayerGui2.HUD.Frames:FindFirstChild('Confirmation'))

        if v78 then
            v78 = _PlayerGui2.HUD.Frames.Confirmation.Visible
        end
        if v78 then
            v76 = true

            break
        end

        task.wait(0.5)
    end

    if v76 then
        v76 = u66()

        if v76 then
            print('Car sale confirmed')
        else
            warn('Car sale confirmation failed')
        end
    else
        warn('Car sale timed out - no confirmation UI appeared')
    end

    u6 = false

    return v76
end

task.defer(function()
    task.wait(2)

    local v80 = u19()

    if v80 then
        u79(v80)
    else
        warn('No owned car found to sell')
    end
end)

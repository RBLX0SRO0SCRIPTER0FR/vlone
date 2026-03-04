
local _Reach = loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wizard'))():NewWindow('Free spectra'):NewSection('Reach')

game:GetService('UserInputService')

local _LocalPlayer = game:GetService('Players').LocalPlayer
local u3 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v4 = u3
local u5 = u3.WaitForChild(v4, 'Humanoid')
local v6 = u3
local u7 = u3.WaitForChild(v6, 'HumanoidRootPart')
local u8 = false
local u9 = 0
local u10 = true
local u11 = {
    ['117829516218399'] = true,
    ['83578493514526'] = true,
    ['77306423446452'] = true,
    ['123260862625053'] = true,
    ['117934585869502'] = true,
    ['112346845935950'] = true,
    ['117934585869502'] = true,
    ['122490707675711'] = true,
    ['105055262376297'] = true,
    ['89023034587662'] = true,
    ['112029472856697'] = true,
    ['91503852034056'] = true,
    ['123323006677155'] = true,
    ['72784456405114'] = true,
}

_LocalPlayer.CharacterAdded:Connect(function(p12)
    u3 = p12
    u5 = u3:WaitForChild('Humanoid')
    u7 = u3:WaitForChild('HumanoidRootPart')

    setupAnimationListener()
end)

local function u21()
    local _game = workspace:FindFirstChild('game')

    if not _game then
        return nil
    end

    local _huge = math.huge
    local v15, v16, v17 = ipairs(_game:GetDescendants())
    local v18 = nil

    while true do
        local v19

        v17, v19 = v15(v16, v17)

        if v17 == nil then
            break
        end
        if v19:IsA('BasePart') and (v19:GetAttribute('networkOwner') or v19:GetAttribute('lastTouch')) then
            local _Magnitude = (v19.Position - u7.Position).Magnitude

            if _Magnitude < _huge then
                if _Magnitude <= u9 then
                    v18 = v19
                    _huge = _Magnitude
                end
            end
        end
    end

    return v18, _huge
end

function setupAnimationListener()
    if u5 then
        u5.AnimationPlayed:Connect(function(p22)
            if u8 then
                if u11[p22.Animation.AnimationId:match('%d+')] and u10 then
                    u10 = false

                    local v23, v24 = u21()

                    if v23 then
                        local _CFrame = v23.CFrame

                        v23.CFrame = u7.CFrame

                        task.wait()

                        local v26, v27 = u21()

                        if v26 and (v26 ~= v23 and v27 < v24) then
                            v26.CFrame = u7.CFrame

                            task.wait()
                        end

                        v23.CFrame = _CFrame
                    end

                    task.delay(0, function()
                        u10 = true
                    end)
                end
            end
        end)
    end
end

setupAnimationListener()
_Reach:CreateToggle('Enable Reach', function(p28)
    u8 = p28
end)
_Reach:CreateTextbox('Reach Distance', function(p29)
    local v30 = tonumber(p29)

    if v30 then
        u9 = v30
    end
end, {
    default = '0',
})

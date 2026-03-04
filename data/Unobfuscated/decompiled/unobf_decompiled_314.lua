
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _CoreGui = game:GetService('CoreGui')
local u3 = getgenv and getgenv() or _G

local function u6()
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'AntiRemoteSpyUI'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.IgnoreGuiInset = true
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    if not pcall(function()
        _ScreenGui.Parent = _CoreGui
    end) then
        _ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')
    end

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel.Text = ' Tentando Crackear? KKKKKKKKK\n AIN luscaa Lolyta'
    _TextLabel.TextScaled = true
    _TextLabel.Font = Enum.Font.GothamBlack
    _TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.TextStrokeTransparency = 0
    _TextLabel.ZIndex = 1000000
    _TextLabel.Parent = _ScreenGui
end
local function u7(_)
    u6()
    task.wait(2)

    while true do end
end

local u8 = {
    'hookfunction',
    'getrawmetatable',
    'setrawmetatable',
    'hookmetamethod',
    'debug.getupvalue',
    'debug.setupvalue',
    'debug.getinfo',
    'debug.getlocal',
    'debug.setlocal',
    'debug.gethook',
    'debug.sethook',
    'checkcaller',
    'getgc',
    'getreg',
    'getconstants',
    'getupvalues',
    'iscclosure',
}

local function u16()
    local v9, v10, v11 = pairs(u8)

    while true do
        local u12

        v11, u12 = v9(v10, v11)

        if v11 == nil then
            break
        end

        local v14, v15 = pcall(function()
            local v13 = not u3[u12] and debug

            if v13 then
                v13 = debug[u12]
            end

            return v13
        end)

        if v14 and type(v15) == 'function' then
            pcall(function()
                if u3[u12] then
                    u3[u12] = function()
                        u7(u12)

                        return nil
                    end
                elseif debug and debug[u12] then
                    debug[u12] = function()
                        u7(u12)

                        return nil
                    end
                end
            end)
        end
    end
end

task.spawn(function()
    while task.wait(1) do
        pcall(u16)
    end
end)

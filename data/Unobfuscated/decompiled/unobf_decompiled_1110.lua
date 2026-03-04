
local _GuiService = game:GetService('GuiService')
local _Players = game:GetService('Players')
local u3 = os.time()
local u4 = false

_GuiService.ErrorMessageChanged:Connect(function()
    local v5, v6 = pcall(function()
        return _GuiService:GetErrorCode().Value
    end)

    if v5 and Enum.ConnectionError.DisconnectErrors.Value <= v6 then
        u4 = true
    end
end)

local v7 = u4

repeat
    task.wait()
until game.JobId

local function v11(p8)
    local u9 = _Players.LocalPlayer and _Players.LocalPlayer.Name or 'Unknown'
    local v10, _ = pcall(function()
        writefile('executor_check_' .. u9 .. '.txt', p8 .. ':' .. tostring(u3))
    end)

    if not v10 then
        warn('An Error Occurred While Writing File: https://discord.gg/FcEGmkNDDe')
    end
end

v11('working')

local v12 = os.time()

while task.wait(1) do
    if not v7 and _Players.LocalPlayer and _Players.LocalPlayer:FindFirstChild('PlayerScripts') then
        local v13 = os.time()

        if v13 - v12 >= 10 then
            v11('working')

            v12 = v13
        end
    end
end

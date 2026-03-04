
local _LocalPlayer = game:GetService('Players').LocalPlayer
local v2 = _LocalPlayer
local u3 = _LocalPlayer.GetMouse(v2)

game:GetService('RunService').RenderStepped:Connect(function()
    if u3.Target.Parent:FindFirstChild('Humanoid') and u3.Target.Parent.Name ~= _LocalPlayer.Name then
        mouse1press()
        wait()
        mouse1release()
    end
end)

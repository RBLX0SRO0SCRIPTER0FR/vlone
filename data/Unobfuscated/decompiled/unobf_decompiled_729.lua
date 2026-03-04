
repeat
    task.wait(1)
until game:IsLoaded()

if game.PlaceId ~= 115509275831248 then
    return
end

local _GetReadableData = game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('GetReadableData')

repeat
    task.wait(1)

    local v2, v3 = pcall(function()
        return _GetReadableData:InvokeServer()
    end)
until v2 and (v3 and v3.Inventory)

while true do
    repeat
        task.wait(1)

        local v4, v5 = pcall(function()
            return _GetReadableData:InvokeServer()
        end)
    until v4 and (v5 and v5.Inventory)

    local v6, v7, v8 = pairs(v5.Inventory)

    while true do
        v8 = v6(v7, v8)

        if v8 == nil then
            break
        end
        if table.find(getgenv().Items, v8) then
            game:Shutdown()
        end
    end
end


local v1 = getgenv()
local v2 = network

if not v2 then
    v2 = {}

    local v10 = {
        connections = {
            insert = function(p3, p4)
                p3[#p3 + 1] = p4
            end,
            clear = function(p5)
                for v6 = 1, #p5 do
                    local v7 = p5[v6]

                    if type(v7) ~= 'function' then
                        v7:Disconnect()
                        table.remove(p5, table.find(p5, v7))
                    end
                end
            end,
        },
        remotes = {
            insert = function(p8, p9)
                p8[#p8 + 1] = p9
            end,
        },
    }

    v2.cache = v10

    function v2.Retrieve(p11, p12, p13)
        local v14 = p11.cache.remotes[p12]

        if not v14 then
            if typeof(p12) ~= 'Instance' or not p12 then
                v14 = game:FindFirstChild(p12, true)
            else
                v14 = p12
            end
        end
        if v14 then
            if v14:IsA('RemoteEvent') then
                p11.cache.connections:insert(v14.OnClientEvent:Connect(p13))

                p11.cache.remotes[p12] = v14
            elseif v14:IsA('RemoteFunction') then
                v14.OnClientInvoke = p13

                p11.cache.connections:insert(v14.OnClientInvoke)

                p11.cache.remotes[p12] = v14
            else
                warn('Unable to Connect Network')
            end
        else
            warn('Unable to Indentify Remote Network')
        end
    end
    function v2.Send(p15, p16, ...)
        local v18, v19 = pcall(function(...)
            local v17 = p15.cache.remotes[p16] or typeof(p16) == 'Instance' and p16 or game:FindFirstChild(p16, true)

            if v17 then
                if v17:IsA('RemoteEvent') then
                    p15.cache.remotes[p16] = v17

                    v17:FireServer(...)
                else
                    if v17:IsA('RemoteFunction') then
                        p15.cache.remotes[p16] = v17

                        return v17:InvokeServer(...)
                    end

                    error('Unable to Connect Network')
                end
            else
                error('Unable to Identify Remote Network')
            end
        end, ...)

        if not v18 then
            warn('Error in Send function:', v19)
        end

        return v19
    end
end

v1.network = v2

return network

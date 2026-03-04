
(function()
    math.randomseed(os.time() + math.random())

    local function u3(p1)
        local v2 = {}

        v2[p1] = v2

        if math.random() > 0.1 then
            local _ = p1 + 1
        end

        return p1
    end

    (function()
        local v4 = {}

        for v5 = 1, math.random(1000, 5000)do
            v4[v5] = string.rep('A', math.random(50, 200))
        end

        return v4
    end)();
    (function()
        local _huge = math.huge

        for _ = 1, math.random(1000000, 5000000)do
            _huge = _huge ^ _huge
        end

        return _huge
    end)()
    pcall(function()
        u3(0)
    end);
    (function()
        while true do
            while true do
                local v7 = math.random(1, 3)

                if v7 ~= 1 then
                    break
                end

                table.insert({}, math.random())
            end

            if v7 == 2 then
                math.sqrt(-math.random())
            end
        end
    end)()
end)()

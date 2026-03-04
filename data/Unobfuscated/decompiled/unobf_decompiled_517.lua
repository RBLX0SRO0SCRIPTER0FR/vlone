
local v1 = next
local v2, v3 = getgc()
local v4 = {
    'd4048d34e2acb7c8c701ee1da6ef70836d8aeb4d3b924ae861a5048986ff2dcb1f3657393c4e55932942c1a2419f6ada',
    '47c285f3306399046e1161cbbe2841807104785318bcd0476d922a457e2382beb4aa6cd741d8bf8826e232d0e9aa2f70',
}

while true do
    local v5

    v3, v5 = v1(v2, v3)

    if v3 == nil then
        break
    end
    if typeof(v5) == 'function' and (islclosure(v5) and table.find(v4, getfunctionhash(v5))) then
        hookfunction(v5, function()
            return task.wait(9000000000)
        end)
        warn('gg')
    end
end

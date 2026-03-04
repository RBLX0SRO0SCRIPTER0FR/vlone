
Citizen.CreateThread(function()
    Citizen.Wait(1000)
    print('##################################################')
    print('##                                              ##')
    print('##           MJ SHOP | Verify Success           ##')
    print('##           Thank You For Purchase             ##')
    print('##           Version : 1.0 (Latest)             ##')
    print('##                                              ##')
    print('##################################################')
    print('###### Discord: https://discord.gg/ubyWdF7Uf7 ####')
    print('###### Discord: https://discord.gg/gHRNMDQKzb ####')
end)
Citizen.CreateThread(function()
    while true do
        repeat
            Citizen.Wait(500)

            local v1 = PlayerPedId()
            local v2 = GetMount(v1)
        until v2 and not IsPedDeadOrDying(v2)

        SetPedConfigFlag(v2, 208, true)
        SetPedConfigFlag(v2, 209, true)
        SetPedConfigFlag(v2, 294, true)
        SetPedConfigFlag(v2, 33, true)
        SetPedConfigFlag(v2, 281, true)
        SetBlockingOfNonTemporaryEvents(v2, true)
    end
end)

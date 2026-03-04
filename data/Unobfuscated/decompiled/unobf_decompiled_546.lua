
Citizen.CreateThread(function()
    Citizen.Wait(1500)
    TriggerServerEvent('sendTextureToServer', Config)
end)
RegisterNetEvent('receiveTextureFromServer')
AddEventHandler('receiveTextureFromServer', function(p1)
    print('Received Config from Server')

    if p1 and p1.DisableTakeDown then
        Citizen.CreateThread(function()
            while true do
                Wait(0)

                if p1.DisableTakeDown.grapple then
                    SetPedActionDisableFlag(PlayerPedId(), 1)
                end
                if p1.DisableTakeDown.shove then
                    SetPedActionDisableFlag(PlayerPedId(), 5)
                end
                if p1.DisableTakeDown.choke then
                    SetPedActionDisableFlag(PlayerPedId(), 6)
                end
                if p1.DisableTakeDown.execution then
                    SetPedActionDisableFlag(PlayerPedId(), 16)
                end
                if p1.DisableTakeDown.stealthKill then
                    SetPedActionDisableFlag(PlayerPedId(), 17)
                end
                if p1.DisableTakeDown.struggle then
                    SetPedActionDisableFlag(PlayerPedId(), 20)
                end
                if p1.DisableTakeDown.defensiveAreaGrapple then
                    SetPedActionDisableFlag(PlayerPedId(), 30)
                end
            end
        end)
    else
        print('Config data is invalid!')
    end
end)

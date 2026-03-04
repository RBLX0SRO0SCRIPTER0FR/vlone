
script_author('HG')
script_name('Cbug Mobile')
script_version('Alyn - SCH - Monetloader 3.6.0-Os')

local u1 = {
    frente = nil,
    direita = nil,
    esquerda = nil,
    atras = nil,
}

function criarOuAtualizarVeiculo(p2, p3, p4, p5, p6)
    if u1[p2] and doesVehicleExist(u1[p2]) then
        setCarCoordinates(u1[p2], p4, p5, p6)
    else
        requestModel(p3)

        while not hasModelLoaded(p3) do
            wait(0)
        end

        u1[p2] = createCar(p3, p4, p5, p6)

        setCarProofs(u1[p2], true, true, true, true, true)
        setCarCollision(u1[p2], false)
        setCarVisible(u1[p2], false)
    end
end
function deletarTodosVeiculos()
    local v7, v8, v9 = pairs(u1)

    while true do
        local v10

        v9, v10 = v7(v8, v9)

        if v9 == nil then
            break
        end
        if v10 and doesVehicleExist(v10) then
            deleteCar(v10)
        end

        u1[v9] = nil
    end
end
function main()
    while true do
        while true do
            wait(0)

            if isCharOnFoot(PLAYER_PED) and getCurrentCharWeapon(PLAYER_PED) == 24 then
                break
            end

            deletarTodosVeiculos()
        end

        local v11, v12, v13 = getCharCoordinates(PLAYER_PED)
        local v14 = math.rad(getCharHeading(PLAYER_PED))

        criarOuAtualizarVeiculo('frente', 594, v11 + math.cos(v14) * 5, v12 + math.sin(v14) * 5, v13)
        criarOuAtualizarVeiculo('direita', 594, v11 + math.sin(v14) * 5, v12 - math.cos(v14) * 5, v13)
        criarOuAtualizarVeiculo('esquerda', 594, v11 - math.sin(v14) * 5, v12 + math.cos(v14) * 5, v13)
        criarOuAtualizarVeiculo('atras', 594, v11 - math.cos(v14) * 5, v12 - math.sin(v14) * 5, v13)
    end
end

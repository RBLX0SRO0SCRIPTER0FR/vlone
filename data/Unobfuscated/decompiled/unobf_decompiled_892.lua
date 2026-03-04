
local _LocalPlayer = game.Players.LocalPlayer

if ({
    Ferro2573 = true,
    Kronica333 = true,
    Mac10_Scripts = true,
    Zinac_pato10 = true,
    pedrogui3010 = true,
    Davi1901lucas = true,
    kauxz016 = true,
    Goduser573 = true,
    NOEL_A21S = true,
    Usuario_X1x1x1 = true,
    Myst_gamemy34 = true,
    ferfernado91 = true,
    yNoahrx = true,
    Lusquinha_067 = true,
})[_LocalPlayer.Name] then
    local v2, v3 = pcall(function()
        loadstring(game:HttpGet('https://gist.githubusercontent.com/Shnmaxscripts357/f142fe768c9ea115edfe2f439ba4745a/raw/86099a82109f2f8600453352cb6a9c2541e8543b/Kamui'))()
    end)

    if not v2 then
        warn('Erro no primeiro script: ' .. v3)
    end

    wait(0.5)

    local v4, v5 = pcall(function()
        loadstring(game:HttpGet('https://gist.githubusercontent.com/Shnmaxscripts357/f5c029289eb2c1bf8a11e128a2504be3/raw/3d2cba8de080ec9f51229a13b77482ffab383249/Som'))()
    end)

    if not v4 then
        warn('Erro no segundo script: ' .. v5)
    end

    wait(0.5)

    local v6, v7 = pcall(function()
        loadstring(game:HttpGet('https://gist.githubusercontent.com/Shnmaxscripts357/2f589a9f13ace73b84bf18ccdefb4974/raw/0dd55fa8cfb45ba5aebc6296a7b238fe9e94d158/shnmaxhub'))()
    end)

    if not v6 then
        warn('Erro no terceiro script: ' .. v7)
    end

    wait(0.5)

    local v8, v9 = pcall(function()
        loadstring(game:HttpGet('https://gist.githubusercontent.com/Shnmaxscripts357/57ad6c08f1677292ee470362db574ef1/raw/488d1113ea115f2ec2fe1892580c719aafd513ff/Name'))()
    end)

    if not v8 then
        warn('Erro no quarto script: ' .. v9)
    end

    wait(0.5)

    local v10, v11 = pcall(function()
        loadstring(game:HttpGet('https://gist.githubusercontent.com/Shnmaxscripts357/7261f0f9608e5e1bd365fa43b6c13b56/raw/2c10df08b78a3474b8a109443886c3376a61ce9c/Sharingan'))()
    end)

    if not v10 then
        warn('Erro no quinto script: ' .. v11)
    end

    wait(0.5)

    local v12, v13 = pcall(function()
        loadstring(game:HttpGet('https://gist.githubusercontent.com/Shnmaxscripts357/e0b640752988fdafc5c38d8bb1e51b8b/raw/edd49ce03cab9c56db3ec11f2f7b83d868396cce/gistfile1.txt'))()
    end)

    if not v12 then
        warn('Erro no sexto script: ' .. v13)
    end
else
    _LocalPlayer:Kick('SHNMAXHUB ALERT \26 Voc\u{ea} n\u{e3}o foi colocado(a) na whitelist ou n\u{e3}o \u{e9} permitido(a) para usar o Hub.')
end

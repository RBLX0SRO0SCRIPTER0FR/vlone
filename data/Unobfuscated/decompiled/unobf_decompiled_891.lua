
local v1, v2, v3 = ipairs({
    'https://pastebin.com/raw/YQP89scp',
    'https://pastebin.com/raw/VVYHsUhJ',
    'https://gist.githubusercontent.com/Imperador950/977d1e87ac01c57bddc1dbdef99e38a0/raw/39d728afae9fddcd3b3ab84d0418417b4e926998/Island',
    'https://gist.githubusercontent.com/Imperador950/01f11ef3e096b4c04c7cf5ba054a27ff/raw/1d0a04648e1062c4ee524b50cc1eed20cd68b94e/Fly',
    'https://gist.githubusercontent.com/Imperador950/1bbe196a13014630c5b62d4f6697830e/raw/5eefecec88540d1eab89bf01411242ad68661d7f/DarkBlade',
    'https://gist.githubusercontent.com/Imperador950/10058cea024a4104c0e80a1ef64cf1d2/raw/0452cd28b4b2d693210983bb715f5e8fc5180d26/Island',
    'https://gist.githubusercontent.com/Imperador950/b831341738b84e792d26c320f97981a1/raw/f0ea292d2e854f8ef44f1c7c0ed37e7d3e933b17/shnmaxhub',
    'https://pastebin.com/raw/PN7Rxy2z',
})

while true do
    local u4, u5 = v1(v2, v3)

    if u4 == nil then
        break
    end

    v3 = u4

    local v7, v8 = pcall(function()
        local v6 = game:HttpGet(u5)

        if v6 and #v6 > 0 then
            loadstring(v6)()
            print('[SHNMAX] Script ' .. u4 .. ' carregado com sucesso.')
        else
            warn('[SHNMAX] Script ' .. u4 .. ' vazio ou mal carregado.')
        end
    end)

    if not v7 then
        warn('[SHNMAX] Erro ao carregar script ' .. u4 .. ': ' .. tostring(v8))
    end

    wait(0.5)
end

print('[SHNMAX] Todos os m\u{f3}dulos executados.')

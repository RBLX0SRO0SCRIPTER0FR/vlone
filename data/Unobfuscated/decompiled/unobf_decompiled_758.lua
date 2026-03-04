
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local u2 = 'https://pastebin.com/raw/ZWFwRjBJ'
local v3, v4 = pcall(function()
    return game:HttpGet(u2)
end)
local u5 = v3 and v4 and v4 or 'default_key'
local u6 = {
    {
        question = 'What is 5 + 3?',
        answer = '8',
    },
    {
        question = "Spell 'cat' backwards.",
        answer = 'tac',
    },
    {
        question = 'What is 2 x 6?',
        answer = '12',
    },
}
local u7 = {}
local u8 = false

local function u11()
    local v9, v10 = pcall(function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/checkurasshole/Script/refs/heads/main/Prov4'))()
    end)

    if not v9 then
        warn('Error loading script: ' .. v10)
    end
end
local function u13(p12)
    game.Players.LocalPlayer:Kick(({
        key = 'Wrong key, you absolute **brain-dead** moron. \n\nYou can\u{2019}t even copy-paste correctly? Your existence is a glitch in the matrix. \n\nGo drool somewhere else, you waste of carbon. \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
        iq = "Congrats on failing the most basic IQ test, you **oxygen-stealing** clown \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}. \n\nCouldn't answer 'What is 5 + 3?'\u{2014}now you're a **breathing disappointment**. Every time you think, a brain cell commits suicide out of embarrassment. \n\nNASA just confirmed: you\u{2019}re the reason aliens refuse to visit Earth.  \n\nYou proved why birth control exists. \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Now get the fuck out. \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}",
    })[p12] or 'Get lost, loser.')
end

local v14 = u1:CreateWindow({
    Name = 'ComboChronicle Vault | IQ Test Loader',
    LoadingTitle = 'Loading ComboChronicle Vault \u{2756}',
    LoadingSubtitle = 'By COMBO_WICK | Bang.E.Line',
    Theme = 'Ocean',
})

v14:CreateTab('Key Verification', 4483362458):CreateInput({
    Name = 'Enter Key',
    PlaceholderText = 'Paste the key here...',
    RemoveTextAfterFocusLost = false,
    Callback = function(p15)
        if p15 ~= u5 then
            u1:Notify({
                Title = '\u{fffd}\u{fffd} Invalid Key',
                Content = 'Wrong key, dipshit. Try again or get lost.',
                Duration = 5,
                Image = 4483362458,
            })
            wait(5)
            u13('key')
        else
            u8 = true

            u1:Notify({
                Title = '\u{fffd}\u{fffd} Key Accepted',
                Content = 'Key verified! Proceed to the IQ test.',
                Duration = 3,
                Image = 4483362458,
            })
        end
    end,
})

local _IQTest = v14:CreateTab('IQ Test', 4483362458)

local function u21()
    if u8 then
        local v17, v18, v19 = ipairs(u6)

        while true do
            local v20

            v19, v20 = v17(v18, v19)

            if v19 == nil then
                break
            end
            if u7[v19] ~= v20.answer then
                u1:Notify({
                    Title = '\u{fffd}\u{fffd} Incorrect Answer',
                    Content = 'Are you seriously failing this? Get ready faggot.',
                    Duration = 5,
                    Image = 4483362458,
                })
                wait(5)
                u13('iq')

                return
            end
        end

        u1:Destroy()
        print('Correct answers! Loading the script...')
        u11()
    else
        u1:Notify({
            Title = '\u{fffd}\u{fffd} Access Denied',
            Content = 'Enter the correct key first, you illiterate fuck.',
            Duration = 5,
            Image = 4483362458,
        })
    end
end

local v22, v23, u24 = ipairs(u6)
local u25 = u6
local u26 = u7

while true do
    local v27

    u24, v27 = v22(v23, u24)

    if u24 == nil then
        break
    end

    _IQTest:CreateInput({
        Name = v27.question,
        PlaceholderText = 'Type your answer here...',
        RemoveTextAfterFocusLost = false,
        Callback = function(p28)
            u26[u24] = p28

            if #u26 == #u25 then
                u21()
            end
        end,
    })
end


local u1 = http_request or request or (HttpPost or syn.request);

({}).WebHookKaiTanSend = function(_, p2)
    function GetFightingStyle(p3)
        ReturnText = ''

        local v4, v5, v6 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

        while true do
            local v7

            v6, v7 = v4(v5, v6)

            if v6 == nil then
                break
            end
            if v7:IsA('Tool') and v7.ToolTip == p3 then
                ReturnText = v7.Name
            end
        end

        local v8, v9, v10 = pairs(game.Players.LocalPlayer.Character:GetChildren())

        while true do
            local v11

            v10, v11 = v8(v9, v10)

            if v10 == nil then
                break
            end
            if v11:IsA('Tool') and v11.ToolTip == p3 then
                ReturnText = v11.Name
            end
        end

        return ReturnText == '' and 'Not Have' or ReturnText
    end
    function GetAwaken()
        ReturnText = ''
        Awakened_Z = ':x:'
        Awakened_X = ':x:'
        Awakened_C = ':x:'
        Awakened_V = ':x:'
        Awakened_F = ':x:'

        local v12, v13, v14 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

        while true do
            local v15

            v14, v15 = v12(v13, v14)

            if v14 == nil then
                break
            end
            if v15:IsA('Tool') and v15.ToolTip == 'Blox Fruit' then
                if v15:FindFirstChild('AwakenedMoves') then
                    if v15.AwakenedMoves:FindFirstChild('Z') then
                        Awakened_Z = ':white_check_mark:'
                    end
                    if v15.AwakenedMoves:FindFirstChild('X') then
                        Awakened_X = ':white_check_mark:'
                    end
                    if v15.AwakenedMoves:FindFirstChild('C') then
                        Awakened_C = ':white_check_mark:'
                    end
                    if v15.AwakenedMoves:FindFirstChild('V') then
                        Awakened_V = ':white_check_mark:'
                    end
                    if v15.AwakenedMoves:FindFirstChild('F') then
                        Awakened_F = ':white_check_mark:'
                    end

                    ReturnText = ':regional_indicator_z:' .. Awakened_Z .. '\n' .. ':regional_indicator_x:' .. Awakened_X .. '\n' .. ':regional_indicator_c:' .. Awakened_C .. '\n' .. ':regional_indicator_v:' .. Awakened_V .. '\n' .. ':regional_indicator_f:' .. Awakened_F
                else
                    ReturnText = "This Fruit Can't Awakened"
                end
            end
        end

        local v16, v17, v18 = pairs(game.Players.LocalPlayer.Character:GetChildren())

        while true do
            local v19

            v18, v19 = v16(v17, v18)

            if v18 == nil then
                break
            end
            if v19:IsA('Tool') and v19.ToolTip == 'Blox Fruit' then
                if v19:FindFirstChild('AwakenedMoves') then
                    if v19.AwakenedMoves:FindFirstChild('Z') then
                        Awakened_Z = ':white_check_mark:'
                    end
                    if v19.AwakenedMoves:FindFirstChild('X') then
                        Awakened_X = ':white_check_mark:'
                    end
                    if v19.AwakenedMoves:FindFirstChild('C') then
                        Awakened_C = ':white_check_mark:'
                    end
                    if v19.AwakenedMoves:FindFirstChild('V') then
                        Awakened_V = ':white_check_mark:'
                    end
                    if v19.AwakenedMoves:FindFirstChild('F') then
                        Awakened_F = ':white_check_mark:'
                    end

                    ReturnText = ':regional_indicator_z:' .. Awakened_Z .. '\n' .. ':regional_indicator_x:' .. Awakened_X .. '\n' .. ':regional_indicator_c:' .. Awakened_C .. '\n' .. ':regional_indicator_v:' .. Awakened_V .. '\n' .. ':regional_indicator_f:' .. Awakened_F
                else
                    ReturnText = "This Fruit Can't Awakened"
                end
            end
        end

        return ReturnText == '' and 'Not Have' or ReturnText
    end
    function GetWeapon(p20)
        if p20 == 'Common' then
            RareNumber = 0
        elseif p20 == 'Uncommon' then
            RareNumber = 1
        elseif p20 == 'Rare' then
            RareNumber = 2
        elseif p20 == 'Legendary' then
            RareNumber = 3
        else
            if p20 ~= 'Mythical' then
                return 'Worng InPut'
            end

            RareNumber = 4
        end

        local v21, v22, v23 = pairs(game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('getInventoryWeapons'))
        local v24 = ''

        while true do
            local v25

            v23, v25 = v21(v22, v23)

            if v23 == nil then
                break
            end
            if type(v25) == 'table' and (v25.Rarity and tonumber(v25.Rarity) == RareNumber) then
                v24 = v24 .. v25.Name .. '\n'
            end
        end

        return v24 == '' and 'Not Have' or v24
    end
    function GetFruitInU()
        local v26, v27, v28 = pairs(game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('getInventoryFruits'))
        local v29 = ''

        while true do
            local v30

            v28, v30 = v26(v27, v28)

            if v28 == nil then
                break
            end
            if type(v30) == 'table' and v30 ~= nil then
                v29 = v29 .. v30.Name .. ' : ' .. v30.Price .. '\n'
            end
        end

        return v29 == '' and 'Not Have' or v29
    end
    function GetAllMelee()
        BuyDragonTalon = tonumber(game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyDragonTalon', true))

        if BuyDragonTalon and BuyDragonTalon == 1 then
            TalComplete = true
        end

        BuySuperhuman = tonumber(game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuySuperhuman', true))

        if BuySuperhuman and BuySuperhuman == 1 then
            SupComplete = true
        end

        BuySharkmanKarate = tonumber(game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuySharkmanKarate', true))

        if BuySharkmanKarate and BuySharkmanKarate == 1 then
            SharkComplete = true
        end

        BuyDeathStep = tonumber(game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyDeathStep', true))

        if BuyDeathStep and BuyDeathStep == 1 then
            DeathComplete = true
        end

        BuyElectricClaw = tonumber(game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyElectricClaw', true))

        if BuyElectricClaw and BuyElectricClaw == 1 then
            EClawComplete = true
        end

        BuyGod = tonumber(game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyGodhuman', true))

        if BuyGod and BuyGod == 1 then
            GodComplete = true
        end

        ReturnText = {}

        if SupComplete == true then
            table.insert(ReturnText, 'SuperHuman')
        end
        if EClawComplete == true then
            table.insert(ReturnText, 'Electric Claw')
        end
        if TalComplete == true then
            table.insert(ReturnText, 'Dragon Talon')
        end
        if SharkComplete == true then
            table.insert(ReturnText, 'Sharkman Karate')
        end
        if DeathComplete == true then
            table.insert(ReturnText, 'Death Step')
        end
        if GodComplete == true then
            table.insert(ReturnText, 'God Human')
        end

        return #ReturnText == 0 and 'Not Have' or table.concat(ReturnText, ',')
    end

    local v31 = {}
    local v32 = {
        title = '**C\u{1eaf}t Tai hub Webhooks Notify**',
        color = tonumber(16777215),
    }
    local v33 = {}
    local v34 = {
        name = 'User Name',
        value = '||' .. tostring(game.Players.LocalPlayer.Name) .. '||',
        inline = true,
    }
    local v35 = {
        name = 'Level',
        value = tostring(game:GetService('Players').LocalPlayer.Data:FindFirstChild('Level').Value),
        inline = true,
    }
    local v36 = {
        name = 'Fragments',
        value = tostring(game:GetService('Players').LocalPlayer.Data:FindFirstChild('Fragments').Value),
        inline = true,
    }
    local v37 = {
        name = 'Bounty/Honor',
        value = tostring(game:GetService('Players').LocalPlayer.leaderstats['Bounty/Honor'].Value),
        inline = true,
    }
    local v38 = {
        name = 'Beli',
        value = tostring(game:GetService('Players').LocalPlayer.Data:FindFirstChild('Beli').Value),
        inline = true,
    }
    local v39 = {
        name = 'Fighting Style',
        value = GetFightingStyle('Melee'),
        inline = true,
    }
    local v40 = {
        name = 'Sword',
        value = GetFightingStyle('Sword'),
        inline = true,
    }
    local v41 = {
        name = 'Devil Fruit',
        value = GetFightingStyle('Blox Fruit'),
        inline = true,
    }
    local v42 = {
        name = 'Gun',
        value = GetFightingStyle('Gun'),
        inline = true,
    }
    local v43 = {
        name = 'Accessory',
        value = GetFightingStyle('Wear'),
        inline = true,
    }
    local v44 = {
        name = 'Race',
        value = tostring(game:GetService('Players').LocalPlayer.Data:FindFirstChild('Race').Value),
        inline = true,
    }
    local v45 = {
        name = 'Awakened',
        value = tostring(GetAwaken()),
        inline = true,
    }
    local v46 = {
        name = 'Status',
        value = '```sml\n' .. tostring('Melee : ' .. game:GetService('Players').LocalPlayer.Data.Stats.Melee:WaitForChild('Level').Value .. '\nDefense : ' .. game:GetService('Players').LocalPlayer.Data.Stats.Defense:WaitForChild('Level').Value .. '\nSword : ' .. game:GetService('Players').LocalPlayer.Data.Stats.Sword:WaitForChild('Level').Value .. '\nGun : ' .. game:GetService('Players').LocalPlayer.Data.Stats.Gun:WaitForChild('Level').Value .. '\nDevil Fruit : ' .. game:GetService('Players').LocalPlayer.Data.Stats['Demon Fruit']:WaitForChild('Level').Value) .. '```',
        inline = true,
    }

    __set_list(v33, 1, {
        v34,
        v35,
        v36,
        v37,
        v38,
        v39,
        v40,
        v41,
        v42,
        v43,
        v44,
        v45,
        v46,
        {
            name = 'Common :brown_circle:',
            value = '```sml\n' .. tostring(GetWeapon('Common')) .. '```',
            inline = true,
        },
        {
            name = 'Uncommon :green_circle:',
            value = '```sml\n' .. tostring(GetWeapon('Uncommon')) .. '```',
            inline = true,
        },
        {
            name = 'Rare :blue_circle:',
            value = '```sml\n' .. tostring(GetWeapon('Rare')) .. '```',
            inline = true,
        },
        {
            name = 'Legendary :purple_circle:',
            value = '```sml\n' .. tostring(GetWeapon('Legendary')) .. '```',
            inline = true,
        },
        {
            name = 'Mythical :red_circle:',
            value = '```sml\n' .. tostring(GetWeapon('Mythical')) .. '```',
            inline = true,
        },
        {
            name = 'Devil Fruits Inventory',
            value = '```sml\n' .. tostring(GetFruitInU()) .. '```',
            inline = true,
        },
        {
            name = 'All Fighting Style',
            value = '```sml\n' .. tostring(GetAllMelee()) .. '```',
            inline = true,
        },
    })

    v32.fields = v33
    v32.footer = {
        text = 'Made by Catdzs1vn#0' .. '\nTime' .. ' : ' .. os.date('%c') .. ' (' .. os.date('%X') .. ')',
        icon_url = 'https://cdn.discordapp.com/attachments/1051111446479093770/1051111446781091860/PicsArt_12-11-01.46.10.png',
    }

    __set_list(v31, 1, {v32})

    local v47 = u1
    local v48 = {
        Url = p2,
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
        },
        Body = game:GetService('HttpService'):JSONEncode(Message),
    }

    v47(v48)

    return DataCallBack
end

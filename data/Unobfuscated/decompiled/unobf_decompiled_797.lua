
local _HttpService = game:GetService('HttpService')
local _Players = game:GetService('Players')
local _TextChatService = game:GetService('TextChatService')
local _PathfindingService = game:GetService('PathfindingService')
local u5 = 'vcZpWe2ETQN3JWjzrtxMZaSMhJtHexZ0'
local u6 = 4
local u7 = 250
local u8 = 0.3
local _LocalPlayer = _Players.LocalPlayer
local u10 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v11 = u10
local u12 = u10.WaitForChild(v11, 'Humanoid')
local v13 = u10
local u14 = u10.WaitForChild(v13, 'HumanoidRootPart')
local _RBXGeneral = _TextChatService:WaitForChild('TextChannels'):WaitForChild('RBXGeneral')
local u16 = {}
local u17 = {
    'Seat',
    'VehicleSeat',
    'Tool',
}

local function u29(p18)
    local _TuesuneIArapideetagressiveTonbuttraquerlaciblelaplusprochesauftonmatreTapositionsINFOSCiblesJoueursObjetssChatrcentsMISSION1Choisislaciblelaplusprocheoulaplusintressante2OptionnelEnvoieunmessagetrscourtmax150cpercutantetarrogantRpondsenJSONExempletarget_nameNomCiblechat_messageTroplent = string.format('\nTu es une IA rapide et agressive. Ton but : traquer la cible la plus proche (sauf ton ma\u{ee}tre).\n- Ta position : %s.\n\n--- INFOS ---\n- Cibles (Joueurs/Objets) :\n%s\n- Chat r\u{e9}cent :\n%s\n---\nMISSION :\n1.  Choisis la cible la plus proche ou la plus int\u{e9}ressante.\n2.  Optionnel : Envoie un message tr\u{e8}s court (max 150c), percutant et arrogant.\n\nR\u{e9}ponds en JSON. Exemple : {"target_name": "NomCible", "chat_message": "Trop lent."}\n', p18.playerPosition, p18.targets, p18.chat)
    local v23, v24 = pcall(function()
        local v20 = _HttpService
        local _RequestAsync = v20.RequestAsync
        local v22 = {
            Url = 'https://api.mistral.ai/v1/chat/completions',
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
                Authorization = 'Bearer ' .. u5,
            },
            Body = _HttpService:JSONEncode({
                model = 'mistral-tiny',
                messages = {
                    {
                        role = 'user',
                        content = _TuesuneIArapideetagressiveTonbuttraquerlaciblelaplusprochesauftonmatreTapositionsINFOSCiblesJoueursObjetssChatrcentsMISSION1Choisislaciblelaplusprocheoulaplusintressante2OptionnelEnvoieunmessagetrscourtmax150cpercutantetarrogantRpondsenJSONExempletarget_nameNomCiblechat_messageTroplent,
                    },
                },
                response_format = {
                    type = 'json_object',
                },
                max_tokens = 150,
            }),
        }

        return _RequestAsync(v20, v22)
    end)

    if not (v23 and v24.Success) then
        warn('\u{26a0}\u{fe0f} IA plant\u{e9}e. Raison : ', v24 and v24.Body or 'Inconnue')

        return nil
    end

    local v25 = _HttpService:JSONDecode(v24.Body)

    if not v25 or (not v25.choices or #v25.choices <= 0) then
        warn('R\u{e9}ponse IA vide.')

        return nil
    end

    local _content = v25.choices[1].message.content
    local v27, v28 = pcall(_HttpService.JSONDecode, _HttpService, _content)

    if v27 then
        return v28
    end

    warn('R\u{e9}ponse JSON invalide.')

    return nil
end
local function u53()
    local _Position = u14.Position
    local v31 = _Players
    local v32, v33, v34 = ipairs(v31:GetPlayers())
    local v35 = {}

    while true do
        local v36

        v34, v36 = v32(v33, v34)

        if v34 == nil then
            break
        end
        if v36 ~= _LocalPlayer and v36.Character and v36.Character:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart = v36.Character.HumanoidRootPart
            local _Magnitude = (_Position - _HumanoidRootPart.Position).Magnitude

            if _Magnitude <= u7 then
                table.insert(v35, {
                    name = v36.Name,
                    type = 'Joueur',
                    position = _HumanoidRootPart.Position,
                    distance = _Magnitude,
                })
            end
        end
    end

    local v39, v40, v41 = ipairs(u17)

    while true do
        local v42

        v41, v42 = v39(v40, v41)

        if v41 == nil then
            break
        end

        local v43, v44, v45 = ipairs(workspace:GetDescendants())

        while true do
            local v46

            v45, v46 = v43(v44, v45)

            if v45 == nil then
                break
            end
            if v46:IsA(v42) and not v46:IsDescendantOf(u10) then
                local _Magnitude2 = (_Position - v46.Position).Magnitude

                if _Magnitude2 <= u7 then
                    table.insert(v35, {
                        name = v46.Name,
                        type = 'Objet',
                        position = v46.Position,
                        distance = _Magnitude2,
                    })

                    if #v35 > 20 then
                        break
                    end
                end
            end
        end

        if #v35 > 20 then
            break
        end
    end

    table.sort(v35, function(p48, p49)
        return p48.distance < p49.distance
    end)

    local v50 = {}

    for v51 = 1, math.min(#v35, 10)do
        local v52 = v35[v51]

        table.insert(v50, string.format('- %s (%s) dist: %.0f', v52.name, v52.type, v52.distance))
    end

    return v50, v35
end

_TextChatService.MessageReceived:Connect(function(p54)
    if p54.TextSource then
        table.insert(u16, 1, string.format("%s: '%s'", p54.TextSource.Name, p54.Text))

        if #u16 > 3 then
            table.remove(u16)
        end
    end
end)

local function u62(p55)
    local v56 = _PathfindingService:CreatePath()

    v56:ComputeAsync(u14.Position, p55)

    if v56.Status ~= Enum.PathStatus.Success then
        u12:MoveTo(p55)
    else
        local v57 = v56:GetWaypoints()
        local v58, v59, v60 = ipairs(v57)

        while true do
            local v61

            v60, v61 = v58(v59, v60)

            if v60 == nil then
                break
            end
            if v60 > 1 then
                u12:MoveTo(v61.Position)

                if v61.Action == Enum.PathWaypointAction.Jump then
                    u12.Jump = true
                end
            end
        end
    end
end
local function v72()
    while task.wait(u6) and (u10 and (u12 and u12.Health > 0)) do
        coroutine.wrap(function()
            print("\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} L'IA scanne...")

            local _Position2 = u14.Position
            local v64, v65 = u53()
            local v66 = u29({
                playerPosition = string.format('%.0f,%.0f,%.0f', _Position2.X, _Position2.Y, _Position2.Z),
                targets = #v64 > 0 and table.concat(v64, '\n') or 'Aucune cible.',
                chat = #u16 > 0 and table.concat(u16, '\n') or '...',
            })

            if v66 and v66.target_name then
                if v66.chat_message and (v66.chat_message ~= '' and math.random() < u8) then
                    _RBXGeneral:SendAsync(v66.chat_message)
                end

                local v67, v68, v69 = ipairs(v65)
                local v70 = nil

                while true do
                    local v71

                    v69, v71 = v67(v68, v69)

                    if v69 == nil then
                        v71 = v70

                        break
                    end
                    if v71.name == v66.target_name then
                        break
                    end
                end

                if v71 then
                    print('\u{26a1} Cible verrouill\u{e9}e : ' .. v71.name)
                    u62(v71.position)
                end
            end
        end)()
    end
end

print("\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Script Fulgurant V7 d'Omega activ\u{e9} ! Cachez-vous. \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}")
v72()

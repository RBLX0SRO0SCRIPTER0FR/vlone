
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/test', true))()
local _WonderWoman = v1:CreateWindow('Wonder Woman')

NFTs = {}

local v3, v4, v5 = pairs(workspace.NPCs.StoreNPCs:GetDescendants())

while true do
    local v6

    v5, v6 = v3(v4, v5)

    if v5 == nil then
        break
    end
    if v6.Name == 'OuterInteractionZone' then
        table.insert(NFTs, v6.Parent.Parent.Name)
    end
end

_WonderWoman:AddList({
    text = 'UGCs SHOP',
    flag = 'list',
    value = '==Select Shop==',
    values = NFTs,
    callback = function(p7)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.NPCs.StoreNPCs[p7].InteractionZone.OuterInteractionZone.CFrame * CFrame.new(0, 0, 10)
    end,
})
_WonderWoman:AddButton({
    text = 'Pearl Quest',
    flag = 'button',
    callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.NPCs.QuestNPCs.Acantha.InteractionZone.OuterInteractionZone.CFrame
    end,
})
_WonderWoman:AddToggle({
    text = 'Collect Pearl',
    flag = 'toggle',
    state = false,
    callback = function(p8)
        _G.Pearl = p8

        print('Pearl: ', p8)

        if p8 then
            Pearl()
        end
    end,
})

function Pearl()
    spawn(function()
        _G.Pearl = true

        while _G.Pearl do
            wait()
            pcall(function()
                local _LocalPlayer = game:GetService('Players').LocalPlayer

                local function v17()
                    local _huge = math.huge
                    local v11, v12, v13 = pairs(workspace.Spawners:GetDescendants())
                    local v14 = nil

                    while true do
                        local v15

                        v13, v15 = v11(v12, v13)

                        if v13 == nil then
                            break
                        end
                        if v15.name == 'TriggerPart' and v15.Parent.Name == 'PearlOfAtlantis' then
                            local v16 = _LocalPlayer:DistanceFromCharacter(v15.CFrame.p)

                            if v16 < _huge then
                                v14 = v15
                                _huge = v16
                            end
                        end
                    end

                    return v14
                end

                local v18 = CFrame.new(v17().Position)

                game:GetService('TweenService'):Create(game.Players.LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(0.5), {CFrame = v18}):Play()
                wait()
            end)
        end
    end)
end

_WonderWoman:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()

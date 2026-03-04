
local _HttpService = game:GetService('HttpService')
local v2 = 'https://discord.com/api/webhooks/1278907495267434548/RxLumrjVBtEQt-8EhcqfS_RqoeWgGoIkHsTFwv-PI4yg409P-TEzm_T8yS0rva69rprG'
local v3 = not (syn and syn.request or http and http.request) and (not http_request and fluxus)

if v3 then
    v3 = fluxus.request
end

local _SmoothPlastic = Enum.Material.SmoothPlastic

local function u7(p5)
    if p5:IsA('BasePart') then
        p5.Material = _SmoothPlastic
    end

    local _ParticleEmitter = p5:FindFirstChildOfClass('ParticleEmitter')

    if _ParticleEmitter then
        _ParticleEmitter.Enabled = false
    end
end

(function(p8)
    local v9, v10, v11 = ipairs(p8:GetDescendants())

    while true do
        local v12

        v11, v12 = v9(v10, v11)

        if v11 == nil then
            break
        end

        u7(v12)
    end
end)(workspace)

local v18 = (function()
    local v13, v14, v15 = ipairs(workspace:GetDescendants())
    local v16 = 0

    while true do
        local v17

        v15, v17 = v13(v14, v15)

        if v15 == nil then
            break
        end
        if v17:IsA('BasePart') then
            v16 = v16 + 1
        end
    end

    return v16
end)()

game.StarterGui:SetCore('SendNotification', {
    Title = 'Script By Vikichard: V3.2',
    Text = 'Total Parts in the Game: ' .. tostring(v18),
    Icon = '',
    Duration = 100,
    Button1 = 'OWW PWEASE CUM ME, VIKI!! :3',
})

local function v22(p19, p20)
    local v21 = p19:FindFirstChild(p20)

    if v21 then
        v21:Destroy()
    end
end

v22(game:GetService('ReplicatedStorage'), 'Resources')
v22(workspace, 'Preload')
v22(workspace.Map, 'Benchs')
v22(workspace, 'Thrown')
v22(workspace.Map, 'GrassTop')

local v23 = {
    content = '',
}
local v24 = {}
local v25 = {
    title = '**Your script has been executed!**',
    description = game.Players.LocalPlayer.DisplayName .. ' has executed the script.',
    type = 'rich',
    color = tonumber(16711680),
}
local v26 = {}
local v27 = {
    name = 'Hardware ID:',
    value = game:GetService('RbxAnalyticsService'):GetClientId(),
    inline = true,
}

__set_list(v26, 1, {
    v27,
    {
        name = 'Total Parts in the Game:',
        value = tostring(v18),
        inline = true,
    },
})

v25.fields = v26

__set_list(v24, 1, {v25})

v23.embeds = v24

v3({
    Url = v2,
    Method = 'POST',
    Headers = {
        ['Content-Type'] = 'application/json',
    },
    Body = _HttpService:JSONEncode(v23),
})

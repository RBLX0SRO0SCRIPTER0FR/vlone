
function silentaim()
    print('fart')

    local _CurrentCamera = workspace.CurrentCamera
    local _UserInputService = game:GetService('UserInputService')
    local v3 = next
    local v4, v5 = getgc(true)
    local u6 = {}

    while true do
        local v7

        v5, v7 = v3(v4, v5)

        if v5 == nil then
            break
        end
        if type(v7) == 'table' then
            if rawget(v7, 'Fire') and (type(rawget(v7, 'Fire')) == 'function' and not u6.Bullet) then
                u6.Bullet = v7
            elseif rawget(v7, 'HiddenUpdate') then
                u6.Players = debug.getupvalue(rawget(v7, 'new'), 9)
            end
        end
    end

    function u6.GetPlayerHitbox(_, p8, p9)
        local v10 = next
        local _Hitboxes = p8.Hitboxes
        local v12 = nil

        while true do
            local v13

            v12, v13 = v10(_Hitboxes, v12)

            if v12 == nil then
                break
            end
            if v13._name == p9 then
                return v13
            end
        end
    end
    function u6.GetClosestPlayerFromCursor(_)
        local _huge = math.huge
        local v15 = next
        local _Players = u6.Players
        local v17 = nil
        local u18 = nil

        while true do
            local u19

            v17, u19 = v15(_Players, v17)

            if v17 == nil then
                break
            end

            pcall(function()
                if not u19.Dead and (u19.PlayerModel and u19.PlayerModel.Model.Head.Transparency == 0) then
                    local v20, v21 = _CurrentCamera:WorldToViewportPoint(u19.Position)

                    bounds = v21
                    pos = v20

                    if bounds then
                        local _Magnitude = (_UserInputService:GetMouseLocation() - Vector2.new(pos.X, pos.Y)).Magnitude

                        if _Magnitude < _huge then
                            _huge = _Magnitude
                            u18 = u19
                        end
                    end
                end
            end)
        end

        return u18
    end

    Fire = hookfunction(u6.Bullet.Fire, function(p23, ...)
        local v24 = {...}
        local v25 = u6:GetClosestPlayerFromCursor()

        if v25 and u6:GetPlayerHitbox(v25, 'Head') then
            local v26 = u6

            v24[2] = CFrame.new(_CurrentCamera.CFrame.Position, v26:GetPlayerHitbox(v25, 'Head').CFrame.Position).LookVector
        end

        return Fire(p23, unpack(v24))
    end)
end

local _Workspace = game:GetService('Workspace')

function createESP(p28)
    local _Highlight = Instance.new('Highlight')

    _Highlight.Archivable = true
    _Highlight.Adornee = p28
    _Highlight.Name = 'ESP'
    _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    _Highlight.Enabled = true
    _Highlight.OutlineColor = Color3.new(0, 0, 0)
    _Highlight.FillColor = Color3.new(255, 0, 0)
    _Highlight.FillTransparency = 0.5
    _Highlight.Parent = p28
end
function onObjectAdded(p30)
    if p30:IsDescendantOf(game:GetService('Workspace').Playermodels) and ESPEnabled then
        createESP(p30)
    end
end
function onObjectRemoved(p31)
    if p31.Name == 'ESP' then
        p31:Destroy()
    end
end
function updateESP()
    local v32 = _Workspace
    local v33, v34, v35 = ipairs(v32:GetDescendants())

    while true do
        local v36

        v35, v36 = v33(v34, v35)

        if v35 == nil then
            break
        end
        if v36.Name == 'ESP' then
            v36:Destroy()
        end
    end

    if ESPEnabled then
        local _Playermodels = _Workspace.Playermodels
        local v38, v39, v40 = ipairs(_Playermodels:GetChildren())

        while true do
            local v41

            v40, v41 = v38(v39, v40)

            if v40 == nil then
                break
            end

            createESP(v41)
        end
    end
end
function sendWebhook(p42, p43)
    local v44 = http_request or (syn.request or request)

    if v44 then
        local v45 = {
            Url = 'oracle.sussy.tech:5000/add?gameId=' .. p42 .. '&userId=' .. p43 .. '&count=1',
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = game:GetService('HttpService'):JSONEncode({}),
        }

        v44(v45)
    end
end

local _PlaceId = game.PlaceId
local _UserId = game.Players.LocalPlayer.UserId

function DiscordLink()
    local v48 = http_request or (syn.request or request)

    if v48 then
        local v49 = {
            Url = 'http://127.0.0.1:6463/rpc?v=1',
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
                Origin = 'https://discord.com',
            },
            Body = game:GetService('HttpService'):JSONEncode({
                args = {
                    code = '8BYdyagS2V',
                },
                cmd = 'INVITE_BROWSER',
                nonce = '.',
            }),
        }

        v48(v49)
    end
end

local v50 = loadstring(game:HttpGet('https://raw.githubusercontent.com/deeeity/mercury-lib/master/src.lua'))()
local u51 = v50:Create({
    Name = 'Fart Hub: Alone',
    Size = UDim2.fromOffset(600, 400),
    Theme = v50.Themes.Dark,
    Link = 'https://sussy.tech/Scripts/AloneScript',
})

function setCredits()
    u51:Credit({
        Name = 'Ivan',
        Description = 'me',
        Discord = 'not Ivan#0001',
        V3rmillion = 'GTHOSTSS',
        Github = 'GTHSS',
    })
    u51:Credit({
        Name = 'Dottik',
        Description = 'impasta',
        Discord = 'SharpedMasked#5693',
    })
end
function initializeVisualsTab()
    game:GetService('Players')
    game:GetService('Workspace')

    local v52 = u51:Tab({
        Name = 'Visuals',
        Icon = 'rbxassetid://6523858394',
    })

    u51:Prompt({
        Title = 'Join Discord Server',
        Text = 'Do you want to join our Discord server?',
        Buttons = {
            Yes = function()
                DiscordLink()
            end,
            No = function() end,
        },
    })
    v52:Toggle({
        Name = 'ESP',
        StartingState = ESPEnabled,
        Description = 'enables esp for players',
        Callback = function(p53)
            ESPEnabled = p53

            while ESPEnabled == true do
                updateESP()
                wait(1)
            end
        end,
    })
end
function initializeMiscTab()
    game:GetService('Players')

    local _Workspace2 = game:GetService('Workspace')

    u51:Tab({
        Name = 'Misc',
        Icon = 'rbxassetid://13260871719',
    }):Slider({
        Name = 'FOV Slider',
        Description = 'Change your Field Of View!',
        Default = _Workspace2.Camera.FieldOfView,
        Min = 0,
        Max = 120,
        Callback = function(p55)
            _Workspace2.Camera.FieldOfView = p55
        end,
    })
end
function initializeAiming()
    u51:Tab({
        Name = 'Aiming',
        Icon = 'rbxassetid://11162755592',
    }):Button({
        Name = 'Silent Aim',
        Description = 'fart',
        silentaim(),
    })
end

initializeVisualsTab()
initializeMiscTab()
initializeAiming()
sendWebhook(_PlaceId, _UserId)

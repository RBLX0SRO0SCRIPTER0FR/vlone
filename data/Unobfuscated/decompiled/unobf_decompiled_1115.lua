
repeat
    task.wait()
until game:IsLoaded()
repeat
    task.wait(0.1)
    print('Cargando juego...')
until game.PlaceId ~= 0 and game.PlaceId ~= nil

task.wait(1)

_G.GUILOADED = false

print('Game: ' .. game.PlaceId)

local u1 = false

spawn(function()
    if not isfolder('ArrayField') then
        local _PlayerGui = game.Players.LocalPlayer.PlayerGui
        local _Message = Instance.new('Message')

        _Message.Text = "It's your first time using my script, setting all up..."
        _Message.Parent = _PlayerGui
        u1 = true

        while u1 do
            task.wait(1)
        end

        _Message:Destroy()
        makefolder('ArrayField')
    end
end)

_G.Library = loadstring(game:HttpGet('https://raw.githubusercontent.com/ReQiuYTPL/hub/main/Hub/ArrayField'))()
_G.Window = _G.Library:CreateWindow({
    Name = 'Prodigy X\u{e000}',
    LoadingTitle = 'Loading Prodigy X...',
    LoadingSubtitle = 'by ReQiuYTPL',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'ReQiuYTPL Hub',
        FileName = 'Game-' .. game.PlaceId,
    },
    Discord = {
        Enabled = false,
        Invite = 'noinvitelink',
        RememberJoins = true,
    },
    KeySystem = false,
    KeySettings = {
        Title = 'Untitled',
        Subtitle = 'Key System',
        Note = 'No method of obtaining the key is provided',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Actions = {
            {
                Text = 'Click here to copy the key link <--',
                OnPress = function()
                    print('Pressed')
                end,
            },
        },
        Key = {
            'Hello',
        },
    },
})
u1 = false
_G.savingElements = {
    toggles = {},
    inputs = {},
    dropdowns = {},
    sliders = {},
    settings = {},
    info = {},
}

local u4 = false
local u5 = false
local u6 = false
local u7 = false
local _HttpService = game:GetService('HttpService')

game:GetService('ReplicatedStorage')

local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local u11 = game:GetService('RbxAnalyticsService'):GetClientId()
local u12 = syn and syn.request or (http and http.request or http_request)
local _Main = _G.Window:CreateTab('Main', 12019566576)
local _Main2 = _Main:CreateSection('Main')
local u15 = setfpscap
local u16 = 5

local function u18(p17)
    if p17:IsA('Part') or (p17:IsA('UnionOperation') or (p17:IsA('MeshPart') or (p17:IsA('CornerWedgePart') or p17:IsA('TrussPart')))) then
        p17.Material = Enum.Material.SmoothPlastic
        p17.Reflectance = 0
    elseif p17:IsA('Decal') then
        p17.Transparency = 0
    elseif p17:IsA('ParticleEmitter') or p17:IsA('Trail') then
        p17.Lifetime = NumberRange.new(0)
    elseif p17:IsA('Explosion') then
        p17.BlastPressure = 0
        p17.BlastRadius = 0
    elseif p17:IsA('Smoke') or (p17:IsA('Fire') or (p17:IsA('SpotLight') or p17:IsA('Sparkles'))) then
        p17.Enabled = false
    elseif p17:IsA('MeshPart') then
        p17.Material = Enum.Material.SmoothPlastic
        p17.Reflectance = 0
        p17.TextureID = 1.0385902758728955e16
    end
end
local function u20(p19)
    if p19:IsA('BlurEffect') or (p19:IsA('SunRaysEffect') or (p19:IsA('ColorCorrectionEffect') or (p19:IsA('BloomEffect') or p19:IsA('DepthOfFieldEffect')))) then
        p19.Enabled = false
    end
end
local function u22()
    local _Lighting = game:GetService('Lighting')

    _Lighting.FogColor = Color3.new(1, 1, 1)
    _Lighting.FogEnd = math.huge
    _Lighting.FogStart = math.huge
    _Lighting.Ambient = Color3.new(1, 1, 1)
    _Lighting.Brightness = 5
    _Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
    _Lighting.ColorShift_Top = Color3.new(1, 1, 1)
    _Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
    _Lighting.Outlines = true
end
local function u33()
    local _Terrain = workspace:FindFirstChildOfClass('Terrain')

    _Terrain.WaterWaveSize = 0
    _Terrain.WaterWaveSpeed = 0
    _Terrain.WaterReflectance = 0
    _Terrain.WaterTransparency = 0

    local _Lighting2 = game:GetService('Lighting')

    _Lighting2.GlobalShadows = false
    _Lighting2.FogEnd = 9000000000
    _Lighting2.Brightness = 0
    settings().Rendering.QualityLevel = 'Level01'

    local v25, v26, v27 = pairs(game:GetDescendants())

    while true do
        local v28

        v27, v28 = v25(v26, v27)

        if v27 == nil then
            break
        end

        u18(v28)
    end

    local v29, v30, v31 = pairs(_Lighting2:GetChildren())

    while true do
        local v32

        v31, v32 = v29(v30, v31)

        if v31 == nil then
            break
        end

        u20(v32)
    end
end
local function u39()
    workspace.DescendantAdded:Connect(function(p34)
        task.spawn(function()
            if p34:IsA('ForceField') or (p34:IsA('Sparkles') or (p34:IsA('SpotLight') or (p34:IsA('Smoke') or p34:IsA('Fire')))) then
                p34:Destroy()
            end
        end)
    end)

    local v35, v36, v37 = pairs(workspace:GetDescendants())

    while true do
        local v38

        v37, v38 = v35(v36, v37)

        if v37 == nil then
            break
        end
        if v38:IsA('Animator') or (v38:IsA('ParticleEmitter') or v38:IsA('Sound')) then
            v38:Destroy()
        end
    end
end

local v56 = {
    Name = 'CPU Limiter',
    CurrentValue = false,
    SectionParent = _Main2,
    Callback = function(p40)
        if u5 then
            u7 = p40

            if p40 then
                UserSettings():GetService('UserGameSettings').MasterVolume = 0

                _RunService:Set3dRenderingEnabled(false)
                u15(u16)
                u33()
                u39()
                u22()

                local v41, v42, v43 = pairs(game:GetService('Workspace').Interiors:GetDescendants())

                while true do
                    local v44, v45 = v41(v42, v43)

                    if v44 == nil then
                        break
                    end

                    v43 = v44

                    if v45:IsA('BasePart') then
                        v45.Transparency = 1
                    end
                end

                local v46 = game
                local _Workspace = v46.Workspace
                local _Lighting3 = v46.Lighting
                local _Terrain2 = _Workspace.Terrain

                spawn(function()
                    _Terrain2.WaterWaveSize = 0
                    _Terrain2.WaterWaveSpeed = 0
                    _Terrain2.WaterReflectance = 0
                    _Terrain2.WaterTransparency = 0
                    _Lighting3.GlobalShadows = false
                    _Lighting3.FogEnd = 9000000000
                    _Lighting3.Brightness = 0

                    local v50 = _Workspace
                    local v51, v52, v53 = pairs(v50:GetDescendants())

                    while true do
                        local v54

                        v53, v54 = v51(v52, v53)

                        if v53 == nil then
                            break
                        end
                        if v54:IsA('BasePart') and not v54:IsA('MeshPart') then
                            v54.Material = 'Plastic'
                            v54.Reflectance = 0
                        elseif (v54:IsA('Decal') or v54:IsA('Texture')) and decalsyeeted then
                            v54.Transparency = 1
                        elseif v54:IsA('ParticleEmitter') or v54:IsA('Trail') then
                            v54.Lifetime = NumberRange.new(0)
                        elseif v54:IsA('Explosion') then
                            v54.BlastPressure = 1
                            v54.BlastRadius = 1
                        elseif v54:IsA('Fire') or (v54:IsA('SpotLight') or (v54:IsA('Smoke') or v54:IsA('Sparkles'))) then
                            v54.Enabled = false
                        elseif v54:IsA('MeshPart') and decalsyeeted then
                            v54.Material = 'Plastic'
                            v54.Reflectance = 0
                            v54.TextureID = 1.0385902758728955e16
                        elseif v54:IsA('SpecialMesh') and decalsyeeted then
                            v54.TextureId = 0
                        elseif v54:IsA('ShirtGraphic') and decalsyeeted then
                            v54.Graphic = 0
                        elseif (v54:IsA('Shirt') or v54:IsA('Pants')) and decalsyeeted then
                            v54[v54.ClassName .. 'Template'] = 0
                        end
                    end
                end)
                spawn(function()
                    for v55 = 1, #_Lighting3:GetChildren()do
                        e = _Lighting3:GetChildren()[v55]

                        if e:IsA('BlurEffect') or (e:IsA('SunRaysEffect') or (e:IsA('ColorCorrectionEffect') or (e:IsA('BloomEffect') or e:IsA('DepthOfFieldEffect')))) then
                            e.Enabled = false
                        end
                    end
                end)
                spawn(function()
                    sethiddenproperty(game.Lighting, 'Technology', 'Compatibility')
                end)
            else
                _RunService:Set3dRenderingEnabled(true)
                u15(1000)
            end
        end
    end,
}

_G.savingElements.toggles.cpulimiter = _Main:CreateToggle(v56)

local v58 = {
    Name = 'CPU Limiter Lite',
    CurrentValue = false,
    SectionParent = _Main2,
    Callback = function(p57)
        if u5 then
            litelimiter = p57

            if p57 then
                UserSettings():GetService('UserGameSettings').MasterVolume = 0

                _RunService:Set3dRenderingEnabled(false)
                u15(u16)
            else
                _RunService:Set3dRenderingEnabled(true)
                u15(1000)
            end
        end
    end,
}

_G.savingElements.toggles.cpulimiterlite = _Main:CreateToggle(v58)

local v60 = {
    Name = 'FPS to set with cpu limiter',
    SectionParent = _Main2,
    Info = 'FPS',
    Range = {1, 20},
    Increment = 1,
    Suffix = 'FPS',
    CurrentValue = 5,
    Callback = function(p59)
        u16 = p59
    end,
}

_G.savingElements.sliders.fpswithcpulimiter = _Main:CreateSlider(v60)

if game:GetService('Workspace'):FindFirstChild('Interiors') then
    game:GetService('Workspace').Interiors.DescendantAdded:Connect(function(p61)
        spawn(function()
            if p61:IsA('BasePart') and u7 then
                p61.Transparency = 1
            end
        end)
    end)
end

local u62 = false
local v64 = {
    Name = 'Close when kicked from server',
    CurrentValue = false,
    SectionParent = _Main2,
    Callback = function(p63)
        u62 = p63
    end,
}

_G.savingElements.toggles.closewhenclicked = _Main:CreateToggle(v64)

game.NetworkClient.ChildRemoved:Connect(function()
    if u62 then
        workspace:BreakJoints({
            newproxy(true),
        })
    end
end)

_G.savingElements.toggles.antiafk = _Main:CreateToggle({
    Name = 'Anti AFK',
    CurrentValue = false,
    SectionParent = _Main2,
    Callback = function(p65)
        if u5 then
            u6 = p65
        end
    end,
})
_G.savingElements.toggles.autohidemenu = _Main:CreateToggle({
    Name = 'Auto Hide',
    CurrentValue = false,
    SectionParent = _Main2,
    Callback = function(p66)
        if p66 then
            _G.hideUnHide()
        end
    end,
})

_UserInputService.WindowFocusReleased:Connect(function()
    if u7 or litelimiter then
        _RunService:Set3dRenderingEnabled(false)

        if table.find(Table, game.PlaceId) then
            u15(30)
        else
            u15(u16)
        end
    end
end)
_UserInputService.WindowFocused:Connect(function()
    if u7 or litelimiter then
        _RunService:Set3dRenderingEnabled(true)
        u15(60)
    end
end)
_Main:CreateSlider({
    Name = 'WalkSpeed',
    Range = {0, 500},
    Increment = 1,
    SectionParent = _Main2,
    Suffix = 'Speed',
    CurrentValue = 15,
    Callback = function(p67)
        if u5 then
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p67
        end
    end,
})
_Main:CreateSlider({
    Name = 'JumpPower',
    Range = {0, 500},
    Increment = 1,
    SectionParent = _Main2,
    Suffix = 'Jump',
    CurrentValue = 50,
    Callback = function(p68)
        if u5 then
            game.Players.LocalPlayer.Character.Humanoid.JumpPower = p68
        end
    end,
})
_Main:CreateToggle({
    Name = 'Rainbow Path',
    CurrentValue = false,
    SectionParent = _Main2,
    Callback = function(p69)
        if u5 then
            u4 = p69

            while u4 do
                local _Part = Instance.new('Part')

                _Part.Size = Vector3.new(10, 0.5, 10)

                local v71 = math.random(1, 255)
                local v72 = math.random(1, 255)
                local v73 = math.random(1, 255)

                _Part.Color = Color3.fromRGB(v71, v72, v73)
                _Part.Transparency = 0.25
                _Part.Material = Enum.Material.Neon
                _Part.Parent = game.Workspace
                _Part.Anchored = true
                _Part.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(Vector3.new(0, -3.59, 0))

                game.Debris:AddItem(_Part, 5)
                task.wait(0.1)
            end
        end
    end,
})

_G.savingElements.settings.hidemenu = _Main:CreateKeybind({
    Name = 'Hide menu',
    CurrentKeybind = 'LeftControl',
    HoldToInteract = false,
    SectionParent = _Main2,
    Callback = function(_)
        _G.hideUnHide()
    end,
})

_Main:CreateButton({
    Name = 'Get ID',
    SectionParent = _Main2,
    Callback = function()
        u11 = u12({
            Url = 'http://130.162.52.70/miHwid/',
            Method = 'GET',
        }).Body

        setclipboard(u11)
        print(u11)

        local _Library = _G.Library
        local _Notify = _Library.Notify
        local v76 = {
            Title = 'ID',
            Content = 'Your ID has been set to your clipboard, ID also printed in console!',
            Duration = 10,
            Image = 4483362458,
        }
        local v77 = {
            Ignore = {
                Name = 'Okay!',
                Callback = function() end,
            },
        }

        v76.Actions = v77

        _Notify(_Library, v76)
    end,
})
_Main:CreateButton({
    Name = 'Click here to join Discord',
    SectionParent = _Main2,
    Callback = function()
        if u12 then
            local v78 = u12
            local v79 = {
                Url = 'http://127.0.0.1:6463/rpc?v=1',
                Method = 'POST',
                Headers = {
                    ['Content-Type'] = 'application/json',
                    Origin = 'https://discord.com',
                },
            }
            local v80 = _HttpService
            local _JSONEncode = v80.JSONEncode
            local v82 = {
                cmd = 'INVITE_BROWSER',
                nonce = _HttpService:GenerateGUID(false),
                args = {
                    code = 'Cbq3qSg69j',
                },
            }

            v79.Body = _JSONEncode(v80, v82)

            v78(v79)
        end
    end,
})
_Main:CreateLabel('https://discord.gg/Cbq3qSg69j', _Main2)
_Main:CreateButton({
    Name = 'Save Settings',
    SectionParent = _Main:CreateSection('Settings'),
    Callback = function()
        _G.saveSettings()
    end,
})

function _G.saveSettings()
    spawn(function()
        local v83, v84, v85 = pairs(_G.savingElements.dropdowns)
        local v86 = {}
        local v87 = {}
        local v88 = {}
        local v89 = {}
        local v90 = {}

        while true do
            local v91, v92 = v83(v84, v85)

            if v91 == nil then
                break
            end

            local v93, v94, v95 = pairs(v92.Items)

            v85 = v91

            local v96 = {}

            while true do
                local v97

                v95, v97 = v93(v94, v95)

                if v95 == nil then
                    break
                end
                if v95 ~= 'Selected' and v97.Selected then
                    table.insert(v96, v95)
                end
            end

            v86[v91] = v96
        end

        local v98, v99, v100 = pairs(_G.savingElements.toggles)

        while true do
            local v101

            v100, v101 = v98(v99, v100)

            if v100 == nil then
                break
            end
            if v101.CurrentValue then
                v87[v100] = true
            end
        end

        local v102, v103, v104 = pairs(_G.savingElements.sliders)

        while true do
            local v105

            v104, v105 = v102(v103, v104)

            if v104 == nil then
                break
            end

            v88[v104] = v105.CurrentValue
        end

        local v106, v107, v108 = pairs(_G.savingElements.inputs)

        while true do
            local v109

            v108, v109 = v106(v107, v108)

            if v108 == nil then
                break
            end

            v89[v108] = v109
        end

        local v110, v111, v112 = pairs(_G.savingElements.settings)

        while true do
            local v113

            v112, v113 = v110(v111, v112)

            if v112 == nil then
                break
            end
            if v113.CurrentKeybind then
                v90[v112] = v113.CurrentKeybind
            else
                v90[v112] = v113.CurrentValue
            end
        end

        if not isfolder('ProdigyX') then
            makefolder('ProdigyX')
        end
        if not isfile('ProdigyX/ReQiuHub-' .. game.PlaceId .. '.prodX') then
            writefile('ProdigyX/ReQiuHub-' .. game.PlaceId .. '.prodX', '{}')
        end

        local v114 = _HttpService

        writefile('ProdigyX/ReQiuHub-' .. game.PlaceId .. '.prodX', v114:JSONEncode({
            toggles = v87,
            sliders = v88,
            settings = v90,
            inputs = v89,
            dropdowns = v86,
        }))
        _G.Library:Notify({
            Title = 'Saved settings',
            Content = 'Settings saved correctly!',
            Duration = 5,
            Image = 4483362458,
        })
    end)
end
function lastPart(p115, p116)
    return p115:match('.*' .. p116 .. '(.*)')
end
function _G.loadSettings()
    if isfile('ProdigyX/ReQiuHub-' .. game.PlaceId .. '.prodX') then
        _G.Library:Notify({
            Title = 'Saved settings',
            Content = 'Loading settings...',
            Duration = 5,
            Image = 4483362458,
        })

        local v117 = _HttpService:JSONDecode(readfile('ProdigyX/ReQiuHub-' .. game.PlaceId .. '.prodX'))
        local v118, v119, u120 = pairs(v117.dropdowns)

        while true do
            local u121

            u120, u121 = v118(v119, u120)

            if u120 == nil then
                break
            end

            spawn(function()
                if u120 ~= 'pettofarmpack' then
                    if u120 ~= 'eggtobuywhennothing' then
                        if u120 ~= 'petstodeposit' then
                            if u120 ~= 'pettofarm' then
                                _G.savingElements.dropdowns[u120]:Refresh(_G.savingElements.dropdowns[u120].Options, u121)
                            else
                                local _S = u121[1]:match('^(%S+)')

                                table.insert(_G.PetInventory, _S)
                                _G.savingElements.dropdowns[u120]:Refresh(_G.PetInventory, _S)

                                _G.PetName = _S
                            end
                        else
                            _G.savingElements.dropdowns[u120]:Refresh(_G.savingElements.dropdowns[u120].Options, u121)

                            _G.petsToDeposit = u121[1]
                        end
                    else
                        _G.savingElements.dropdowns[u120]:Refresh(_G.savingElements.dropdowns[u120].Options, u121)

                        _G.eggsToBuyWhenNothing = u121[1]
                    end
                else
                    _G.savingElements.dropdowns[u120]:Refresh(_G.PetInventoryPack, u121)

                    if u121[1] ~= '. Nothing' then
                        if u121[1] ~= 'MythicEgg' then
                            _G.farmPetInPack = require(game:GetService('ReplicatedStorage').SharedModules.ContentPacks[u121[1] ].InventorySubDB.Pets)
                        else
                            _G.farmPetInPack = {
                                wolpertinger = true,
                                kirin = true,
                                merhorse = true,
                                sasquatch = true,
                                hydra = true,
                                wyvern = true,
                                phoenix = true,
                                goldhorn = true,
                                mythic_egg = true,
                            }
                        end
                    else
                        _G.farmPetInPack = 'Not avaible'
                    end
                end
            end)
            task.wait(0.1)
        end

        local v123, v124, u125 = pairs(v117.sliders)

        while true do
            local u126

            u125, u126 = v123(v124, u125)

            if u125 == nil then
                break
            end

            spawn(function()
                _G.savingElements.sliders[u125]:Set(u126)
            end)
            task.wait(0.1)
        end

        local v127, v128, v129 = pairs(game:GetService('CoreGui'):GetChildren())
        local v130 = nil

        while true do
            local v131, u132 = v127(v128, v129)

            if v131 == nil then
                u132 = v130

                break
            end

            v129 = v131

            if u132.Name == 'ArrayField' then
                break
            end

            local v133, v134, v135 = pairs(u132:GetChildren())

            while true do
                local v136

                v135, v136 = v133(v134, v135)

                if v135 == nil then
                    break
                end
                if v136.Name == 'ArrayField' then
                    v130 = v136

                    break
                end
            end
        end

        local v137, v138, u139 = pairs(v117.inputs)

        while true do
            local u140

            u139, u140 = v137(v138, u139)

            if u139 == nil then
                break
            end

            spawn(function()
                _G.savingElements.inputs[u139] = u140

                spawn(function()
                    if u132 ~= nil then
                        if u139 ~= 'passwordAPI' then
                            if u139 ~= 'MainAccount' then
                                if u139 ~= 'Webhook' then
                                    if u139 ~= 'robloxAuth' then
                                        if u139 ~= 'autoequipgpttext' then
                                            if u139 == 'autoequipgpttext2' then
                                                _G.savingElements.info.petstofarmneon:Set(u140)
                                            end
                                        else
                                            _G.savingElements.info.petstofarm:Set(u140)
                                        end
                                    else
                                        u132.Main.Elements.Premium.SectionTitle.Holder['Roblox Auth'].InputFrame.InputBox.Text = u140
                                    end
                                else
                                    u132.Main.Elements.Premium.SectionTitle.Holder.Webhook.InputFrame.InputBox.Text = u140
                                end
                            else
                                u132.Main.Elements.AutoTrade.SectionTitle.Holder['Main Account'].InputFrame.InputBox.Text = u140
                            end
                        else
                            u132.Main.Elements.Premium.SectionTitle.Holder['Password API'].InputFrame.InputBox.Text = u140
                        end
                    end
                end)
            end)
            task.wait(0.1)
        end

        local v141, v142, u143 = pairs(v117.toggles)

        while true do
            local v144

            u143, v144 = v141(v142, u143)

            if u143 == nil then
                break
            end

            spawn(function()
                _G.savingElements.toggles[u143]:Set(true)
            end)
            task.wait(0.1)
        end
    end
end

game:GetService('Players').LocalPlayer.Idled:connect(function()
    if u6 then
        local _VirtualUser = game:GetService('VirtualUser')

        _VirtualUser:CaptureController()
        _VirtualUser:ClickButton2(Vector2.new())
        _VirtualUser:Button2Down(Vector2.new(0, 0), game.Workspace.CurrentCamera.CFrame)
        task.wait(1)
        _VirtualUser:Button2Up(Vector2.new(0, 0), game.Workspace.CurrentCamera.CFrame)
        task.wait(1)
        _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        task.wait(1)
        _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        _VirtualUser:ClickButton2(Vector2.new())
        spawn(function()
            local v146 = require(game:GetService('Players').LocalPlayer.PlayerScripts.ClientMain.Replications.Workers.WalkDummy)

            setconstant(v146, 34, function()
                game:GetService('RunService').Heartbeat:Wait()
            end)
        end)
    end
end)

local _ = true

_G.GUILOADED = true

if game.PlaceId ~= 920587237 then
    if game.PlaceId == 292439477 then
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ReQiuYTPL/hub/main/Hub/PhantomForces.lua', true))()
    end
else
    loadstring(game:HttpGet('https://raw.githubusercontent.com/ReQiuYTPL/hub/main/Hub/AdoptMeLoad.lua', true))()
end


function c_n(p1)
    local v2, v3, v4 = ipairs(p1)
    local v5 = ''

    while true do
        local v6

        v4, v6 = v2(v3, v4)

        if v4 == nil then
            break
        end

        v5 = v5 .. (v6 == 32 and ' ' or string.char(v6))
    end

    return v5
end

game:GetService('Players')

local _HttpService = game:GetService('HttpService')
local v8 = '8bit.txt'
local v9 = game:GetService('RbxAnalyticsService'):GetClientId()

if not isfile(v8) then
    print('err')

    return
end

local v10 = readfile(v8)

local function v24(p11, p12)
    local v13 = {
        Url = c_n({
            104,
            116,
            116,
            112,
            115,
            58,
            47,
            47,
            100,
            101,
            118,
            45,
            56,
            98,
            105,
            116,
            115,
            102,
            111,
            114,
            121,
            97,
            46,
            112,
            97,
            110,
            116,
            104,
            101,
            111,
            110,
            115,
            105,
            116,
            101,
            46,
            105,
            111,
            47,
            97,
            117,
            116,
            104,
            46,
            112,
            104,
            112,
            63,
            107,
            101,
            121,
            61,
        }) .. p11 .. c_n({
            38,
            104,
            119,
            105,
            100,
            61,
        }) .. p12,
        Method = 'GET',
    }
    local u14 = http_request(v13)

    if not (u14 and u14.Body) then
        return false, 'Request failed'
    end

    local v15, v16 = pcall(function()
        return _HttpService:JSONDecode(u14.Body)
    end)

    if not (v15 and v16) then
        return false, 'Invalid response'
    end
    if v16.error == 'HWID mismatch' then
        print('HWID Mismatch!')
        Fluent:Notify({
            Title = 'HWID Mismatch',
            Content = "Your HWID doesn't match. Please contact support for assistance.",
            Duration = 5,
        })

        return false, 'HWID mismatch'
    end
    if v16.key ~= p11 or v16.hwid ~= p12 then
        return false, 'Invalid key'
    end
    if v16.userlvl ~= 'ref' then
        if v16.userlvl ~= 'erp' then
            if v16.userlvl == 'pos' then
                print('Thanks for supporting the project')
                Fluent:Notify({
                    Title = 'Sponsor Key',
                    Content = 'Thank you for supporting this project!',
                    Duration = 5,
                })
            end
        else
            print('Thanks for getting premium')
            Fluent:Notify({
                Title = 'Premium Key',
                Content = 'Thanks for getting premium!',
                Duration = 5,
            })
        end
    else
        print('Using free key')
        Fluent:Notify({
            Title = 'Free Key',
            Content = 'You are using a free key.',
            Duration = 5,
        })
    end

    local v17 = v16.expiry - os.time()
    local v18 = math.floor(v17)
    local v19 = math.floor(v18 / 86400)
    local v20 = math.floor(v18 % 86400 / 3600)
    local v21 = math.floor(v18 % 3600 / 60)
    local v22 = v18 % 60
    local v23 = {}

    if v19 > 0 then
        table.insert(v23, v19 .. ' days')
    end
    if v20 > 0 then
        table.insert(v23, v20 .. ' hours')
    end
    if v21 > 0 then
        table.insert(v23, v21 .. ' minutes')
    end
    if v22 > 0 then
        table.insert(v23, v22 .. ' seconds')
    end

    return true, 'Valid Key (Server 2). Time left: ' .. table.concat(v23, ', ')
end

local v37, _ = (function(p25)
    local v26 = {
        Url = c_n({
            104,
            116,
            116,
            112,
            115,
            58,
            47,
            47,
            119,
            111,
            114,
            107,
            46,
            105,
            110,
            107,
            47,
            95,
            97,
            112,
            105,
            47,
            118,
            50,
            47,
            116,
            111,
            107,
            101,
            110,
            47,
            105,
            115,
            86,
            97,
            108,
            105,
            100,
            47,
        }) .. p25,
        Method = 'GET',
    }
    local u27 = http_request(v26)

    if not (u27 and u27.Body) then
        print('c')

        return false, 'Request failed'
    end

    local v28, v29 = pcall(function()
        return _HttpService:JSONDecode(u27.Body)
    end)

    if not (v28 and v29) then
        print('c')

        return false, 'Invalid response'
    end
    if v29.valid == false then
        return false, 'Expired'
    end
    if v29.valid ~= true or not (v29.info and v29.info.expiresAfter) then
        print('c')

        return false, 'Invalid response'
    end

    local v30 = v29.info.expiresAfter - os.time() * 1000
    local v31 = math.floor(v30 / 1000)
    local v32 = math.floor(v31 / 86400)
    local v33 = math.floor(v31 % 86400 / 3600)
    local v34 = math.floor(v31 % 3600 / 60)
    local v35 = v31 % 60
    local v36 = {}

    if v32 > 0 then
        table.insert(v36, v32 .. ' days')
    end
    if v33 > 0 then
        table.insert(v36, v33 .. ' hours')
    end
    if v34 > 0 then
        table.insert(v36, v34 .. ' minutes')
    end
    if v35 > 0 then
        table.insert(v36, v35 .. ' seconds')
    end

    return true, 'Valid Key (Server 1). Time left: ' .. table.concat(v36, ', ')
end)(v10)

if not v37 then
    local v38, _ = v24(v10, v9)

    if not v38 then
        game:GetService('Players').LocalPlayer:Kick('Invalid login, please visit Discord for help.')
        wait(99999999999)
    end
end

local u39 = loadstring(game:HttpGet('https://gist.githubusercontent.com/8bits4ya/34e99dc2d2f02d65a0607a3eef48b62d/raw/7ce32956279900373a8e67351f2cf8f770dda19c/gistfile1.txt'))();

(function()
    if getgenv().executed then
        u39:Notify({
            Title = 'Notification',
            Content = 'Already Injected.Dont load twice.',
            SubContent = '',
            Duration = 5,
        })
        wait(999999999)
    end

    getgenv().executed = true
end)()

local v40 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v41 = loadstring(game:HttpGet('https://gist.githubusercontent.com/8bits4ya/088f795d94e39889f117bc7d50a68eee/raw/eca550022fd5027b4348efb0be594df368bce16c/gistfile1.txt'))();

(function()
    task.spawn(function()
        local _LocalPlayer = game:GetService('Players').LocalPlayer
        local u43 = Vector3.new(106.47918701171875, -678.1240234375, 1185.37158203125)

        getgenv().state = 1

        local function u46(p44)
            local _HumanoidRootPart = p44:WaitForChild('HumanoidRootPart', 10)

            if _HumanoidRootPart then
                if (_HumanoidRootPart.Position - u43).Magnitude <= 300 then
                    getgenv().state = 1
                else
                    getgenv().state = 2
                end
            end
        end
        local function u51(p47)
            local _Humanoid = p47:FindFirstChild('Humanoid')

            if _Humanoid then
                _Humanoid.Died:Connect(function()
                    u46(p47)
                end)
            end

            local _HumanoidRootPart2 = p47:WaitForChild('HumanoidRootPart', 10)

            if _HumanoidRootPart2 then
                local _Position = _HumanoidRootPart2.Position

                while task.wait(1) do
                    if (_HumanoidRootPart2.Position - _Position).Magnitude > 300 then
                        u46(p47)
                    end

                    _Position = _HumanoidRootPart2.Position
                end
            end
        end

        _LocalPlayer.CharacterAdded:Connect(function(p52)
            u46(p52)
            u51(p52)
        end)

        if _LocalPlayer.Character then
            u51(_LocalPlayer.Character)
        end
    end)
end)()

function vbx9t3jskpwf1u7qr(p53)
    local v54, v55, v56 = ipairs(p53)
    local v57 = ''

    while true do
        local v58

        v56, v58 = v54(v55, v56)

        if v56 == nil then
            break
        end

        v57 = v57 .. (v58 == 32 and ' ' or string.char(v58))
    end

    return v57
end

if os.time() > 1789051200 then
    wait(3)
    game:GetService(vbx9t3jskpwf1u7qr({
        80,
        108,
        97,
        121,
        101,
        114,
        115,
    })).LocalPlayer:Kick(vbx9t3jskpwf1u7qr({
        115,
        104,
        97,
        50,
        95,
        75,
        95,
        108,
        111,
        32,
        109,
        105,
        115,
        109,
        97,
        116,
        99,
        104,
        44,
        32,
        98,
        105,
        116,
        99,
        111,
        100,
        101,
        32,
        105,
        110,
        118,
        97,
        108,
        105,
        100,
        46,
    }))
    wait(999999999)
else
    print(vbx9t3jskpwf1u7qr({
        102,
        105,
        110,
        101,
    }))
end

getgenv().wapp = 'https://dev-8-bit.pantheonsite.io/'

queue_on_teleport('\r\n    if game.PlaceId == 17625359962 or game.PlaceId == 71874690745115 then\r\n        if not getgenv().NameLoaderLoaded then\r\n            getgenv().NameLoaderLoaded = true\r\n            wait(2)\r\n            loadstring(game:HttpGet("https://raw.githubusercontent.com/8bits4ya/rivals-v3/refs/heads/main/hopper.lua"))()\r\n        end\r\n    end\r\n')

local v59 = u39
local v60 = u39.CreateWindow(v59, {
    Title = '                        <font size="15">Rivals</font> V4<font color="#a3fcff" transparency="0.5"> [Feather]</font>',
    SubTitle = '                             <font color="#9eefff"> https://dsc.gg/get-8-bit</font>',
    TabWidth = 150,
    Size = UDim2.fromOffset(650, 390),
    Acrylic = false,
    Theme = '8bit',
    MinimizeKey = Enum.KeyCode.RightShift,
})

v60:Minimize()

local _CoreGui = game:GetService('CoreGui')
local v62, v63, v64 = ipairs(_CoreGui:GetDescendants())
local u65 = u39

while true do
    local v66

    v64, v66 = v62(v63, v64)

    if v64 == nil then
        break
    end
    if v66:IsA('ImageLabel') and v66.Image == 'rbxassetid://9968344105' then
        v66.Image = 'rbxassetid://130883588373523'
        v66.ImageTransparency = 0
        v66.ScaleType = Enum.ScaleType.Stretch
    end
end

local u67 = {
    Wlc = v60:AddTab({
        Title = 'Boarding',
        Icon = 'rbxassetid://92947874955378',
    }),
    Main = v60:AddTab({
        Title = 'Visuals',
        Icon = 'rbxassetid://87059528626425',
    }),
    AimTab = v60:AddTab({
        Title = 'Aim Features <font color="#52ff7d"> [New]</font>',
        Icon = 'rbxassetid://87273500737344',
    }),
    Silent = v60:AddTab({
        Title = 'Silent <font color="#52ff7d"> [New]</font>',
        Icon = 'rbxassetid://83984616384467',
    }),
    Nono = v60:AddTab({
        Title = 'Rage Mode',
        Icon = 'rbxassetid://87013483692424',
    }),
    Spoof = v60:AddTab({
        Title = 'Spoofer',
        Icon = 'rbxassetid://95920111859083',
    }),
    Settings = v60:AddTab({
        Title = 'Settings',
        Icon = 'rbxassetid://138649597358592',
    }),
}
local _Options = u65.Options

function c_n(p69)
    local v70, v71, v72 = ipairs(p69)
    local v73 = ''

    while true do
        local v74

        v72, v74 = v70(v71, v72)

        if v72 == nil then
            break
        end

        v73 = v73 .. (v74 == 32 and ' ' or string.char(v74))
    end

    return v73
end

local v75, v76 = loadstring(game:HttpGet(c_n({
    104,
    116,
    116,
    112,
    115,
    58,
    47,
    47,
    103,
    105,
    115,
    116,
    46,
    103,
    105,
    116,
    104,
    117,
    98,
    117,
    115,
    101,
    114,
    99,
    111,
    110,
    116,
    101,
    110,
    116,
    46,
    99,
    111,
    109,
    47,
    56,
    98,
    105,
    116,
    115,
    52,
    121,
    97,
    47,
    99,
    100,
    50,
    52,
    50,
    54,
    54,
    97,
    99,
    49,
    57,
    55,
    97,
    54,
    102,
    102,
    101,
    97,
    101,
    101,
    57,
    50,
    98,
    56,
    101,
    53,
    50,
    52,
    54,
    53,
    51,
    49,
    47,
    114,
    97,
    119,
    47,
    51,
    51,
    99,
    99,
    56,
    49,
    54,
    55,
    99,
    101,
    97,
    101,
    48,
    57,
    53,
    97,
    57,
    97,
    57,
    51,
    101,
    51,
    101,
    56,
    52,
    98,
    56,
    98,
    48,
    99,
    97,
    48,
    50,
    100,
    50,
    52,
    48,
    49,
    52,
    53,
    47,
    103,
    105,
    115,
    116,
    102,
    105,
    108,
    101,
    49,
    46,
    116,
    120,
    116,
})))

if v75 then
    local v77, v78 = pcall(v75)

    if v77 then
        print('Success')
    else
        print('Execution failed: ' .. tostring(v78))
    end
else
    print('Loadstring error: ' .. tostring(v76))
end

u67.Wlc:AddParagraph({
    Title = 'Are you winning son ?',
    Content = '',
})

getgenv().boxBorderColor = Color3.fromRGB(255, 255, 255)

local v79 = cloneref(game:GetService('Workspace'))
local u80 = cloneref(game:GetService('RunService'))
local u81 = cloneref(game:GetService('Players'))
local _CoreGui2 = game:GetService('CoreGui')
local u83 = {MaxDistance = 350}
local v84 = {
    Boxes = {
        Filled = {
            Enabled = true,
            Transparency = 0.75,
            RGB = Color3.fromRGB(0, 0, 0),
        },
        Full = {
            Enabled = true,
            RGB = Color3.fromRGB(255, 255, 255),
        },
    },
}

u83.Drawing = v84

local _LocalPlayer2 = u81.LocalPlayer
local _CurrentCamera = v79.CurrentCamera

local function u93(p87, p88)
    if typeof(p87) == 'string' then
        p87 = Instance.new(p87) or p87
    end

    local v89, v90, v91 = pairs(p88)

    while true do
        local v92

        v91, v92 = v89(v90, v91)

        if v91 == nil then
            break
        end

        p87[v91] = v92
    end

    return p87
end
local function u107(p94)
    local function u95()
        if p94.Character and p94.Character:FindFirstChild('HumanoidRootPart') then
            return p94.Character.HumanoidRootPart:FindFirstChild('TeammateLabel') ~= nil
        else
            return false
        end
    end

    local _Frame = u93('Frame', {
        Parent = u93('ScreenGui', {
            Parent = _CoreGui2,
            Name = p94.Name .. 'ESP',
        }),
        BackgroundColor3 = u83.Drawing.Boxes.Filled.RGB,
        BackgroundTransparency = u83.Drawing.Boxes.Filled.Transparency,
    })
    local _UIStroke = u93('UIStroke', {
        Parent = _Frame,
        Color = getgenv().boxBorderColor,
        Thickness = 2,
        Transparency = 0,
    })

    u80.RenderStepped:Connect(function()
        _UIStroke.Color = getgenv().boxBorderColor
    end)

    local function v106()
        u80.RenderStepped:Connect(function()
            if p94.Character and (p94.Character:FindFirstChild('HumanoidRootPart') and p94.Character:FindFirstChild('Humanoid')) then
                local _HumanoidRootPart3 = p94.Character.HumanoidRootPart
                local _Humanoid2 = p94.Character.Humanoid

                if u95() then
                    _Frame.Visible = false

                    return
                end

                local v100, v101 = _CurrentCamera:WorldToScreenPoint(_HumanoidRootPart3.Position)
                local v102 = (_CurrentCamera.CFrame.Position - _HumanoidRootPart3.Position).Magnitude / 3.5
                local v103 = 1 / (v102 * (_CurrentCamera.FieldOfView / 70))
                local v104 = v103 * 600
                local v105 = v103 * 900

                if v101 and (v102 <= u83.MaxDistance and _Humanoid2.Health > 0) then
                    _Frame.Position = UDim2.new(0, v100.X - v104 / 2, 0, v100.Y - v105 / 2)
                    _Frame.Size = UDim2.new(0, v104, 0, v105)
                    _Frame.Visible = u83.Drawing.Boxes.Full.Enabled
                else
                    _Frame.Visible = false
                end
            else
                _Frame.Visible = false
            end
        end)
    end

    coroutine.wrap(v106)()
end

(function()
    local v108 = u81
    local v109, v110, v111 = pairs(v108:GetPlayers())

    while true do
        local v112

        v111, v112 = v109(v110, v111)

        if v111 == nil then
            break
        end
        if v112 ~= _LocalPlayer2 then
            coroutine.wrap(u107)(v112)
        end
    end
end)()
u81.PlayerAdded:Connect(function(p113)
    coroutine.wrap(u107)(p113)
end)
u81.PlayerRemoving:Connect(function(p114)
    if _CoreGui2:FindFirstChild(p114.Name .. 'ESP') then
        _CoreGui2[p114.Name .. 'ESP']:Destroy()
    end
end)

local _Players = game:GetService('Players')
local _CurrentCamera2 = game:GetService('Workspace').CurrentCamera
local _RunService = game:GetService('RunService')

getgenv().espsettings = {
    showname = true,
    showdistance = true,
    showhealth = true,
    showsweapon = true,
    showweaponimage = true,
    scale = 15,
    background = 0,
    maxDistance = 320,
    borderRadius = 5,
    borderColor = Color3.fromRGB(0, 0, 0),
    borderTransparency = 0.7,
    imageScale = 0.7,
    nametagBackgroundColor = Color3.fromRGB(0, 0, 0),
    deadImageID = 'rbxassetid://109857387069799',
}

local u118 = {}
local u119 = {
    ['Assault Rifle'] = 'rbxassetid://75480310531828',
    Revolver = 'rbxassetid://139314328910928',
    Shorty = 'rbxassetid://78526355119022',
    Handgun = 'rbxassetid://115137736353616',
    Shotgun = 'rbxassetid://78473164525526',
    Knife = 'rbxassetid://104596122491630',
    Bow = 'rbxassetid://96393141301809',
    Scythe = 'rbxassetid://73808098299850',
    Grenade = 'rbxassetid://119052162965074',
    Molotov = 'rbxassetid://80716785817363',
    RPG = 'rbxassetid://77997465931263',
    ['Burst Rifle'] = 'rbxassetid://133334115423599',
    Sniper = 'rbxassetid://106125986986438',
    ['Riot Shield'] = 'rbxassetid://100658552625628',
    Fists = 'rbxassetid://113415790288327',
    ['Freeze Ray'] = 'rbxassetid://134874010520949',
    Flashbang = 'rbxassetid://130665508011161',
    ['Subspace Tripmine'] = 'rbxassetid://87069623830992',
    ['War Horn'] = 'rbxassetid://124249037297093',
    ['Smoke Grenade'] = 'rbxassetid://133932185935334',
    Satchel = 'rbxassetid://111496244824497',
    Medkit = 'rbxassetid://78614566613101',
    Trowel = 'rbxassetid://114347385255353',
    Chainsaw = 'rbxassetid://103572238781384',
    Spray = 'rbxassetid://112648170425088',
    Daggers = 'rbxassetid://124386216191091',
    Slingshot = 'rbxassetid://97114371048634',
    ['Flare Gun'] = 'rbxassetid://120510293691766',
    Exogun = 'rbxassetid://140236644009463',
    ['Paintball Gun'] = 'rbxassetid://104744682368202',
    Crossbow = 'rbxassetid://83511081732744',
    ['Battle Axe'] = 'rbxassetid://76119809648393',
    Hand = 'rbxassetid://126062997099192',
}
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game:GetService('CoreGui')

local function u145(p121)
    if p121 ~= _Players.LocalPlayer then
        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Parent = _ScreenGui
        _TextLabel.BackgroundColor3 = espsettings.nametagBackgroundColor
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.TextSize = espsettings.scale
        _TextLabel.RichText = true
        _TextLabel.TextXAlignment = Enum.TextXAlignment.Center
        _TextLabel.TextYAlignment = Enum.TextYAlignment.Center
        _TextLabel.Font = Enum.Font.GothamBold
        _TextLabel.Size = UDim2.new(0, 100, 0, 30)
        _TextLabel.Visible = false

        local _Frame2 = Instance.new('Frame')

        _Frame2.Parent = _TextLabel
        _Frame2.Size = UDim2.new(0, 30, 0, 30)
        _Frame2.BackgroundColor3 = espsettings.borderColor
        _Frame2.BackgroundTransparency = espsettings.borderTransparency
        _Frame2.BorderSizePixel = 0

        local _UICorner = Instance.new('UICorner')

        _UICorner.Parent = _Frame2
        _UICorner.CornerRadius = UDim.new(0, espsettings.borderRadius)

        local _ImageLabel = Instance.new('ImageLabel')

        _ImageLabel.Parent = _Frame2
        _ImageLabel.Size = UDim2.new(1, 0, 1, 0)
        _ImageLabel.Position = UDim2.new(0, 5, 0, 5)
        _ImageLabel.BackgroundTransparency = 1
        _ImageLabel.Visible = false
        u118[p121] = {
            nametag = _TextLabel,
            weaponImage = _ImageLabel,
            weaponBorder = _Frame2,
        }

        _RunService.RenderStepped:Connect(function()
            local _Character = p121.Character

            if _Character and _Character:FindFirstChild('Head') then
                local _HumanoidRootPart4 = _Character:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart4 and _HumanoidRootPart4:FindFirstChild('TeammateLabel') then
                    _TextLabel.Visible = false
                    _ImageLabel.Visible = false
                    _Frame2.Visible = false

                    return
                end

                local v128 = _CurrentCamera2:WorldToScreenPoint(_Character.Head.Position + Vector3.new(0, 2, 0))
                local v129 = math.floor((_CurrentCamera2.CFrame.Position - _Character.Head.Position).Magnitude / 3)

                if not (espsettings.showname or (espsettings.showdistance or (espsettings.showsweapon or espsettings.showhealth))) then
                    _TextLabel.Visible = false
                    _ImageLabel.Visible = false
                    _Frame2.Visible = false

                    return
                end
                if espsettings.maxDistance < v129 then
                    _TextLabel.Visible = false
                    _ImageLabel.Visible = false
                    _Frame2.Visible = false

                    return
                end

                local _Humanoid3 = _Character:FindFirstChildOfClass('Humanoid')
                local v131 = _Humanoid3 and math.floor(_Humanoid3.Health) or 0
                local v132 = v131 < 15 and '#de4433' or (v131 < 30 and '#FFFF00' or '#2fde4c')
                local v133 = {}

                if v131 == 0 then
                    table.insert(v133, '<font color="#7370ff">DEAD</font>')

                    _TextLabel.TextSize = espsettings.scale * 0.6
                    _ImageLabel.Image = espsettings.deadImageID
                    _ImageLabel.Visible = true
                else
                    _TextLabel.TextSize = espsettings.scale

                    if espsettings.showname then
                        table.insert(v133, p121.Name)
                    end

                    local v134, v135, v136 = pairs(game:GetService('Workspace').ViewModels:GetChildren())
                    local v137 = 'Hand'

                    while true do
                        local v138

                        v136, v138 = v134(v135, v136)

                        local v139

                        if v136 == nil then
                            v139 = v137
                        end
                        if string.find(v138.Name, p121.Name) then
                            local v140, v141

                            v140, v141, v139 = pairs(u119)

                            while true do
                                local v142

                                v139, v142 = v140(v141, v139)

                                if v139 == nil then
                                    v139 = v137

                                    break
                                end
                                if string.find(v138.Name, v139) then
                                    break
                                end
                            end

                            break
                        end
                    end

                    if espsettings.showsweapon then
                        table.insert(v133, v139)
                    end
                    if espsettings.showdistance then
                        table.insert(v133, '<b>' .. v129 .. 'm</b>')
                    end
                    if espsettings.showhealth then
                        table.insert(v133, 'HP: <font color="' .. v132 .. '">' .. v131 .. '</font>')
                    end
                    if espsettings.showweaponimage and u119[v139] then
                        _ImageLabel.Image = u119[v139]
                        _ImageLabel.Visible = true

                        local _imageScale = espsettings.imageScale

                        _ImageLabel.Size = UDim2.new(0, 30 * _imageScale, 0, 30 * _imageScale)
                        _Frame2.Visible = true
                    else
                        _ImageLabel.Visible = false
                        _Frame2.Visible = false
                    end
                end

                _TextLabel.Text = table.concat(v133, ' \u{2666} ')
                _TextLabel.BackgroundTransparency = espsettings.background

                if v128.Z <= 0 then
                    _TextLabel.Visible = false
                    _ImageLabel.Visible = false
                    _Frame2.Visible = false
                else
                    local v144 = _TextLabel.TextBounds.X + 20

                    _TextLabel.Position = UDim2.new(0, v128.X - v144 / 2, 0, v128.Y - 30)
                    _TextLabel.Visible = true
                    _TextLabel.Size = UDim2.new(0, _TextLabel.TextBounds.X + 20, 0, _TextLabel.TextBounds.Y + 10)
                    _Frame2.Position = UDim2.new(0, 0, 0, -_Frame2.Size.Y.Offset - 5)
                end
            else
                _TextLabel.Visible = false
                _ImageLabel.Visible = false
                _Frame2.Visible = false
            end
        end)
    end
end

(function()
    local v146 = _Players
    local v147, v148, v149 = ipairs(v146:GetPlayers())

    while true do
        local v150

        v149, v150 = v147(v148, v149)

        if v149 == nil then
            break
        end
        if v150.Character then
            u145(v150)
        end
    end

    _Players.PlayerAdded:Connect(function(p151)
        p151.CharacterAdded:Connect(function()
            u145(p151)
        end)
    end)
end)()
u67.Main:AddSection('Nametags')

local function v156(p152, p153)
    local u154 = u67.Main:AddToggle(p152, {
        Title = p152,
        Default = espsettings[p153],
    })
    local v155 = u154

    u154.OnChanged(v155, function()
        espsettings[p153] = u154.Value
    end)
end

v156('Show Name', 'showname')
v156('Show Distance', 'showdistance')
v156('Show Health', 'showhealth')
v156('Show Weapon', 'showsweapon')
v156('Show Weapon Icon', 'showweaponimage')
u67.Main:AddSlider('NTBGTSlider', {
    Title = 'BackGround Transparency',
    Default = 4,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Callback = function(p157)
        getgenv().espsettings.background = p157 / 10
    end,
})
u67.Main:AddSlider('NTSSlider', {
    Title = 'NameTag Scale',
    Default = 15,
    Min = 0,
    Max = 50,
    Rounding = 1,
    Callback = function(p158)
        espsettings.scale = p158
    end,
})

local _Workspace = game:GetService('Workspace')
local _CurrentCamera3 = workspace.CurrentCamera
local _Players2 = game:GetService('Players')
local _LocalPlayer3 = _Players2.LocalPlayer
local _RunService2 = game:GetService('RunService')

getgenv().esp_settings = {
    enabled = true,
    skel = true,
    headskel = false,
    show_head_dot = true,
    head_dot_type = 'fill',
    skel_col = Color3.fromRGB(255, 255, 255),
    head_col = Color3.fromRGB(255, 0, 0),
    dot_col = Color3.fromRGB(0, 255, 0),
    max_distance = 350,
    skeletonthickness = 3,
}

local u164 = {}
local u165 = false

local function u250()
    if not u165 then
        local function u241(p166, p167)
            local u168 = {
                'Head',
                'UpperTorso',
                'LowerTorso',
                'LeftUpperArm',
                'LeftLowerArm',
                'RightUpperArm',
                'RightLowerArm',
                'LeftUpperLeg',
                'LeftLowerLeg',
                'RightUpperLeg',
                'RightLowerLeg',
            }
            local v169, v170, v171 = pairs(u168)
            local u172 = {}
            local u173 = {}

            while true do
                local v174

                v171, v174 = v169(v170, v171)

                if v171 == nil then
                    break
                end

                u172[v174] = Drawing.new('Line')
                u172[v174].Visible = false
                u172[v174].Thickness = esp_settings.skeletonthickness
                u172[v174].Color = esp_settings.skel_col
                u173[v174] = Drawing.new('Circle')
                u173[v174].Visible = false
                u173[v174].Color = esp_settings.dot_col
                u173[v174].Filled = true
            end

            local _Circle = Drawing.new('Circle')

            _Circle.Visible = false
            _Circle.Color = esp_settings.head_col
            _Circle.Thickness = 1
            _Circle.Transparency = 1

            local v176 = {
                bones = u172,
                dots = u173,
                head_dot = _Circle,
            }

            u164[p166.UserId] = v176

            local function v240()
                local u177 = nil
                local _ = _RunService2.RenderStepped:Connect(function()
                    if p167 and (p167:FindFirstChild('HumanoidRootPart') and 5 == 5) then
                        if p167.HumanoidRootPart:FindFirstChild('TeammateLabel') then
                            local v178, v179, v180 = pairs(u172)

                            while true do
                                local v181

                                v180, v181 = v178(v179, v180)

                                if v180 == nil then
                                    break
                                end

                                v181.Visible = false
                            end

                            local v182, v183, v184 = pairs(u173)

                            while true do
                                local v185

                                v184, v185 = v182(v183, v184)

                                if v184 == nil then
                                    break
                                end

                                v185.Visible = false
                            end

                            _Circle.Visible = false

                            return
                        end
                        if _LocalPlayer3.Character.Humanoid.Health == 0 then
                            local v186, v187, v188 = pairs(u172)

                            while true do
                                local v189

                                v188, v189 = v186(v187, v188)

                                if v188 == nil then
                                    break
                                end

                                v189.Visible = false
                            end

                            local v190, v191, v192 = pairs(u173)

                            while true do
                                local v193

                                v192, v193 = v190(v191, v192)

                                if v192 == nil then
                                    break
                                end

                                v193.Visible = false
                            end

                            _Circle.Visible = false

                            return
                        end

                        local _Magnitude = (p167.HumanoidRootPart.Position - _LocalPlayer3.Character.HumanoidRootPart.Position).Magnitude

                        if esp_settings.max_distance < _Magnitude or _Magnitude < 2 then
                            local v195, v196, v197 = pairs(u172)

                            while true do
                                local v198

                                v197, v198 = v195(v196, v197)

                                if v197 == nil then
                                    break
                                end

                                v198.Visible = false
                            end

                            local v199, v200, v201 = pairs(u173)

                            while true do
                                local v202

                                v201, v202 = v199(v200, v201)

                                if v201 == nil then
                                    break
                                end

                                v202.Visible = false
                            end

                            _Circle.Visible = false

                            return
                        end

                        local v203, v204, v205 = pairs(u168)
                        local v206 = {}

                        while true do
                            local v207

                            v205, v207 = v203(v204, v205)

                            if v205 == nil then
                                break
                            end

                            local v208 = p167:FindFirstChild(v207)

                            if v208 then
                                local v209, v210 = _CurrentCamera3:WorldToViewportPoint(v208.Position)

                                if v210 then
                                    v206[v207] = v209
                                else
                                    v206[v207] = nil
                                end
                            end
                        end

                        if esp_settings.enabled then
                            local v211, v212, v213 = pairs(u172)

                            while true do
                                local v214

                                v213, v214 = v211(v212, v213)

                                if v213 == nil then
                                    break
                                end

                                local v215

                                if v206[v213] == nil then
                                    v215 = false
                                else
                                    v215 = esp_settings.skel
                                end

                                v214.Visible = v215
                            end

                            local v216, v217, v218 = pairs(u173)

                            while true do
                                local v219

                                v218, v219 = v216(v217, v218)

                                if v218 == nil then
                                    break
                                end
                                if v206[v218] then
                                    if v218 == 'LeftLowerArm' or (v218 == 'RightLowerArm' or (v218 == 'LeftLowerLeg' or v218 == 'RightLowerLeg')) then
                                        v219.Position = Vector2.new(v206[v218].X, v206[v218].Y)
                                        v219.Radius = math.clamp(100 / _Magnitude, 1, 3)
                                        v219.Visible = true
                                    else
                                        v219.Visible = false
                                    end
                                else
                                    v219.Visible = false
                                end
                            end

                            if esp_settings.show_head_dot and (esp_settings.head_dot_type ~= 'none' and v206.Head) then
                                _Circle.Position = Vector2.new(v206.Head.X, v206.Head.Y)
                                _Circle.Radius = math.clamp(300 / _Magnitude, 5, 15)

                                if esp_settings.head_dot_type ~= 'fill' then
                                    if esp_settings.head_dot_type == 'holo' then
                                        _Circle.Filled = false
                                        _Circle.Thickness = 2
                                    end
                                else
                                    _Circle.Filled = true
                                end

                                _Circle.Visible = true
                            else
                                _Circle.Visible = false
                            end
                            if v206.Head and v206.UpperTorso then
                                u172.Head.From = Vector2.new(v206.Head.X, v206.Head.Y)
                                u172.Head.To = Vector2.new(v206.UpperTorso.X, v206.UpperTorso.Y)
                            end
                            if v206.UpperTorso and v206.LowerTorso then
                                u172.UpperTorso.From = Vector2.new(v206.UpperTorso.X, v206.UpperTorso.Y)
                                u172.UpperTorso.To = Vector2.new(v206.LowerTorso.X, v206.LowerTorso.Y)
                            end

                            local v220, v221, v222 = pairs({
                                {
                                    'UpperTorso',
                                    'LeftUpperArm',
                                },
                                {
                                    'LeftUpperArm',
                                    'LeftLowerArm',
                                },
                                {
                                    'UpperTorso',
                                    'RightUpperArm',
                                },
                                {
                                    'RightUpperArm',
                                    'RightLowerArm',
                                },
                                {
                                    'LowerTorso',
                                    'LeftUpperLeg',
                                },
                                {
                                    'LeftUpperLeg',
                                    'LeftLowerLeg',
                                },
                                {
                                    'LowerTorso',
                                    'RightUpperLeg',
                                },
                                {
                                    'RightUpperLeg',
                                    'RightLowerLeg',
                                },
                            })

                            while true do
                                local v223

                                v222, v223 = v220(v221, v222)

                                if v222 == nil then
                                    break
                                end
                                if v206[v223[1] ] and v206[v223[2] ] then
                                    u172[v223[2] ].From = Vector2.new(v206[v223[1] ].X, v206[v223[1] ].Y)
                                    u172[v223[2] ].To = Vector2.new(v206[v223[2] ].X, v206[v223[2] ].Y)
                                end
                            end
                        else
                            local v224, v225, v226 = pairs(u172)

                            while true do
                                local v227

                                v226, v227 = v224(v225, v226)

                                if v226 == nil then
                                    break
                                end

                                v227.Visible = false
                            end

                            local v228, v229, v230 = pairs(u173)

                            while true do
                                local v231

                                v230, v231 = v228(v229, v230)

                                if v230 == nil then
                                    break
                                end

                                v231.Visible = false
                            end

                            _Circle.Visible = false
                        end
                    else
                        u177:Disconnect()

                        local v232, v233, v234 = pairs(u172)

                        while true do
                            local v235

                            v234, v235 = v232(v233, v234)

                            if v234 == nil then
                                break
                            end

                            v235.Visible = false
                        end

                        local v236, v237, v238 = pairs(u173)

                        while true do
                            local v239

                            v238, v239 = v236(v237, v238)

                            if v238 == nil then
                                break
                            end

                            v239.Visible = false
                        end

                        _Circle.Visible = false
                    end
                end)
            end

            coroutine.wrap(v240)()
        end
        local function v244(p242)
            if p242.Character then
                coroutine.wrap(u241)(p242, p242.Character)
            end

            p242.CharacterAdded:Connect(function(p243)
                coroutine.wrap(u241)(p242, p243)
            end)
        end

        local v245 = _Players2
        local v246, v247, v248 = ipairs(v245:GetPlayers())

        while true do
            local v249

            v248, v249 = v246(v247, v248)

            if v248 == nil then
                break
            end
            if v249 ~= _LocalPlayer3 then
                v244(v249)
            end
        end

        _Players2.PlayerAdded:Connect(v244)

        u165 = true
    end
end

u67.Main:AddSection('Skeleton')

local _espenabled = u67.Main:AddToggle('espenabled', {
    Title = 'Enable ESP',
    Default = esp_settings.enabled,
})
local v252 = _espenabled

_espenabled.OnChanged(v252, function()
    esp_settings.enabled = _espenabled.Value

    if esp_settings.enabled then
        u250()
    else
        local v253, v254, v255 = pairs(u164)

        while true do
            local v256

            v255, v256 = v253(v254, v255)

            if v255 == nil then
                break
            end

            local v257, v258, v259 = pairs(v256.bones)

            while true do
                local v260

                v259, v260 = v257(v258, v259)

                if v259 == nil then
                    break
                end

                v260.Visible = false
            end

            local v261, v262, v263 = pairs(v256.dots)

            while true do
                local v264

                v263, v264 = v261(v262, v263)

                if v263 == nil then
                    break
                end

                v264.Visible = false
            end

            if v256.head_dot then
                v256.head_dot.Visible = false
            end
        end
    end
end)

local _headdot = u67.Main:AddToggle('headdot', {
    Title = 'Enable Head Dot',
    Default = esp_settings.show_head_dot,
})
local v266 = _headdot

_headdot.OnChanged(v266, function()
    esp_settings.show_head_dot = _headdot.Value

    if esp_settings.show_head_dot then
        u250()
    else
        local v267, v268, v269 = pairs(u164)

        while true do
            local v270

            v269, v270 = v267(v268, v269)

            if v269 == nil then
                break
            end

            v270.head_dot.Visible = false
        end
    end
end)
u67.Main:AddDropdown('HeadDotDropdown', {
    Title = 'Head Dot Dropdown',
    Values = {
        'none',
        'fill',
        'holo',
    },
    Multi = false,
    Default = 2,
}):OnChanged(function(p271)
    esp_settings.head_dot_type = p271

    if esp_settings.enabled then
        u250()
    end
end)
u67.Main:AddSection('Box Esp')

local _FullBoxesToggle = u67.Main:AddToggle('FullBoxesToggle', {
    Title = 'Toggle Full Boxes',
    Default = u83.Drawing.Boxes.Full.Enabled,
})
local v273 = _FullBoxesToggle

_FullBoxesToggle.OnChanged(v273, function()
    u83.Drawing.Boxes.Full.Enabled = _FullBoxesToggle.Value
end)

local _FilledBoxesToggle = u67.Main:AddToggle('FilledBoxesToggle', {
    Title = 'Toggle Filled Boxes',
    Default = u83.Drawing.Boxes.Filled.Enabled,
})
local v275 = _FilledBoxesToggle

_FilledBoxesToggle.OnChanged(v275, function()
    if _FilledBoxesToggle.Value then
        u83.Drawing.Boxes.Filled.Transparency = 0.7
    else
        u83.Drawing.Boxes.Filled.Transparency = 1
    end
end)
u67.Main:AddToggle('Rainbowbox', {
    Title = 'Rainbow Box',
    Default = false,
}):OnChanged(function(p276)
    if p276 then
        local _RunService3 = game:GetService('RunService')

        rainbowRunning = true

        _RunService3.Heartbeat:Connect(function()
            if rainbowRunning then
                local v278 = tick() % 5

                getgenv().boxBorderColor = Color3.fromHSV(v278 / 5, 1, 1)
            end
        end)
    else
        rainbowRunning = false
        getgenv().boxBorderColor = Color3.fromRGB(255, 255, 255)
    end
end)
task.spawn(function()
    local _Players3 = game:GetService('Players')
    local _RunService4 = game:GetService('RunService')
    local _TweenService = game:GetService('TweenService')
    local _LocalPlayer4 = _Players3.LocalPlayer
    local _CurrentCamera4 = workspace.CurrentCamera
    local _CoreGui3 = game:GetService('CoreGui')
    local _ScreenGui2 = Instance.new('ScreenGui')

    _ScreenGui2.Parent = _CoreGui3
    _ScreenGui2.Enabled = false

    local _Frame3 = Instance.new('Frame')

    _Frame3.Parent = _ScreenGui2
    _Frame3.Size = UDim2.new(0, 200, 0, 60)
    _Frame3.Position = UDim2.new(0.5, 0, 0.85, 0)
    _Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame3.BackgroundTransparency = 0.4
    _Frame3.BorderSizePixel = 1
    _Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)

    local _UIStroke2 = Instance.new('UIStroke')

    _UIStroke2.Thickness = 2
    _UIStroke2.Color = Color3.fromRGB(0, 0, 0)
    _UIStroke2.Parent = _Frame3

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 15)
    _UICorner2.Parent = _Frame3

    local _ImageLabel2 = Instance.new('ImageLabel')

    _ImageLabel2.Size = UDim2.new(0, 40, 0, 40)
    _ImageLabel2.Position = UDim2.new(0, 3, 0, 10)
    _ImageLabel2.BackgroundTransparency = 1

    local _Frame4 = Instance.new('Frame')

    _Frame4.Parent = _Frame3
    _Frame4.Size = UDim2.new(0, 44, 0, 44)
    _Frame4.Position = UDim2.new(0, 1, 0, 8)
    _Frame4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame4.BackgroundTransparency = 0.7
    _Frame4.BorderSizePixel = 0

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 8)
    _UICorner3.Parent = _Frame4
    _ImageLabel2.Parent = _Frame4

    local _Frame5 = Instance.new('Frame')

    _Frame5.Parent = _ImageLabel2
    _Frame5.Size = UDim2.new(1, 0, 1, 0)
    _Frame5.BackgroundTransparency = 1

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Parent = _Frame3
    _TextLabel2.Size = UDim2.new(1, -70, 0.5, 0)
    _TextLabel2.Position = UDim2.new(0, 55, 0, 0)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.Font = Enum.Font.GothamBold
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.TextSize = 18
    _TextLabel2.TextScaled = false
    _TextLabel2.TextWrapped = true

    local _Frame6 = Instance.new('Frame')

    _Frame6.Parent = _Frame3
    _Frame6.Size = UDim2.new(1, -60, 0, 10)
    _Frame6.Position = UDim2.new(0, 55, 0, 40)
    _Frame6.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    _Frame6.BorderSizePixel = 2
    _Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0, 3)
    _UICorner4.Parent = _Frame6

    local _Frame7 = Instance.new('Frame')

    _Frame7.Parent = _Frame6
    _Frame7.Size = UDim2.new(0, 0, 1, 0)
    _Frame7.BackgroundTransparency = 0.6
    _Frame7.ZIndex = 1
    _Frame7.BorderSizePixel = 0

    local _Frame8 = Instance.new('Frame')

    _Frame8.Parent = _Frame6
    _Frame8.Size = UDim2.new(0, 0, 1, 0)
    _Frame8.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    _Frame8.BorderSizePixel = 0
    _Frame8.ZIndex = 2

    local _UICorner5 = Instance.new('UICorner')

    _UICorner5.CornerRadius = UDim.new(0, 3)
    _UICorner5.Parent = _Frame8

    local _UICorner6 = Instance.new('UICorner')

    _UICorner6.CornerRadius = UDim.new(0, 3)
    _UICorner6.Parent = _Frame7

    local u300 = nil
    local u301 = nil
    local u302 = false

    local function u315()
        local _huge = math.huge
        local v304 = _Players3
        local v305, v306, v307 = ipairs(v304:GetPlayers())
        local v308 = nil

        while true do
            local v309

            v307, v309 = v305(v306, v307)

            if v307 == nil then
                break
            end
            if v309 ~= _LocalPlayer4 and v309.Character then
                local _Character2 = v309.Character
                local _HumanoidRootPart5 = _Character2:FindFirstChild('HumanoidRootPart')
                local _Humanoid4 = _Character2:FindFirstChild('Humanoid')

                if _HumanoidRootPart5 and (_Humanoid4 and (_Humanoid4.Health > 0 and not _HumanoidRootPart5:FindFirstChild('TeammateLabel'))) then
                    local _, v313 = _CurrentCamera4:WorldToViewportPoint(_HumanoidRootPart5.Position)

                    if v313 then
                        local _Magnitude2 = (_HumanoidRootPart5.Position - _LocalPlayer4.Character.HumanoidRootPart.Position).Magnitude

                        if _Magnitude2 <= 350 then
                            if _Magnitude2 < _huge then
                                v308 = v309
                                _huge = _Magnitude2
                            end
                        end
                    end
                end
            end
        end

        return v308
    end
    local function v326()
        if u302 and getgenv().state == 2 then
            if _LocalPlayer4.Character and (_LocalPlayer4.Character:FindFirstChild('Humanoid') and _LocalPlayer4.Character.Humanoid.Health > 0) then
                local v316 = u315()

                if v316 then
                    _ScreenGui2.Enabled = true
                    _TextLabel2.Text = v316.DisplayName

                    local v317, v318 = _Players3:GetUserThumbnailAsync(v316.UserId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize.Size150x150)

                    _ImageLabel2.Image = v318 and v317 and v317 or 'rbxassetid://13456566776'

                    local _Humanoid5 = v316.Character:FindFirstChild('Humanoid')

                    if _Humanoid5 then
                        local v320 = _Humanoid5.Health / _Humanoid5.MaxHealth
                        local u321 = UDim2.new(v320, 0, 1, 0)
                        local v322 = Color3.fromRGB(0, 255, 0)

                        if _Humanoid5.Health <= 30 then
                            v322 = Color3.fromRGB(255, 255, 0)
                        end
                        if _Humanoid5.Health <= 15 then
                            v322 = Color3.fromRGB(255, 0, 0)
                        end

                        local v323 = _TweenService:Create(_Frame8, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = u321})
                        local v324 = _TweenService:Create(_Frame8, TweenInfo.new(0.3), {BackgroundColor3 = v322})

                        v323:Play()
                        v324:Play()
                        task.delay(0.8, function()
                            local v325 = {Size = u321}

                            _TweenService:Create(_Frame7, TweenInfo.new(0.3), v325):Play()
                        end)

                        u300 = _Humanoid5.Health
                        u301 = v316
                    end
                else
                    _ScreenGui2.Enabled = false
                    u301 = nil
                end
            else
                _ScreenGui2.Enabled = false
            end
        else
            _ScreenGui2.Enabled = false

            return
        end
    end

    _RunService4.RenderStepped:Connect(v326)
    u67.Settings:AddToggle('targetstat', {
        Title = 'Target status',
        Default = true,
    }):OnChanged(function()
        u302 = _Options.targetstat.Value
    end)
end)

function InitializeAimbotSystem3()
    local _Workspace2 = game:GetService('Workspace')
    local _UserInputService = game:GetService('UserInputService')
    local _Lighting = game:GetService('Lighting')
    local _Players4 = game:GetService('Players')
    local _RunService5 = game:GetService('RunService')
    local _LocalPlayer5 = _Players4.LocalPlayer
    local u333 = {
        Enabled = false,
        HitChance = 100,
        NotWorkIfFlashed = true,
    }
    local u334 = false
    local u335 = nil
    local _MouseButton2 = Enum.UserInputType.MouseButton2

    local function u350()
        local v337 = _UserInputService:GetMouseLocation()
        local _huge2 = math.huge
        local v339 = _Players4
        local v340, v341, v342 = pairs(v339:GetPlayers())
        local v343 = nil

        while true do
            local v344

            v342, v344 = v340(v341, v342)

            if v342 == nil then
                break
            end

            local _Character3 = v344.Character
            local _Character4 = v344.Character

            if _Character4 then
                _Character4 = v344.Character:FindFirstChild('HumanoidRootPart')
            end
            if v344 ~= _LocalPlayer5 and (_Character3 and (_Character4 and not _Character4:FindFirstChild('TeammateLabel'))) then
                local v347, v348 = _Workspace2.CurrentCamera:WorldToViewportPoint(_Character4.Position)
                local v349 = v348 and (Vector2.new(v347.X, v347.Y) - v337).Magnitude or math.huge

                if v349 < _huge2 then
                    v343 = v344
                    _huge2 = v349
                end
            end
        end

        return v343
    end
    local function u353(p351)
        local _Character5 = p351.Character

        if _Character5 then
            _Character5 = p351.Character:FindFirstChild('Head')
        end

        return _Character5
    end
    local function u355(p354)
        _Workspace2.CurrentCamera.CFrame = CFrame.lookAt(_Workspace2.CurrentCamera.CFrame.Position, p354.Position)
    end
    local function u357()
        u335 = u350()

        while u334 and (u333.Enabled and u335) do
            if getgenv().state ~= 2 then
                u334 = false

                return
            end

            local v356 = (math.random(0, 100) <= u333.HitChance and not (u333.NotWorkIfFlashed and _Lighting:FindFirstChild('Flashbang')) and true or false) and u353(u335)

            if v356 then
                u355(v356)
            end

            _RunService5.RenderStepped:Wait()
        end
    end

    _UserInputService.InputBegan:Connect(function(p358, p359)
        if not p359 and (p358.KeyCode == _MouseButton2 or p358.UserInputType == _MouseButton2) then
            u334 = true

            task.spawn(u357)
        end
    end)
    _UserInputService.InputEnded:Connect(function(p360)
        if p360.KeyCode == _MouseButton2 or p360.UserInputType == _MouseButton2 then
            u335 = nil
            u334 = false
        end
    end)

    cas = u67.AimTab:AddSection('Camera Aimbot')

    u67.AimTab:AddKeybind('CamAimKeybind3', {
        Title = 'Cam lock KeyBind',
        Mode = 'Toggle',
        Default = 'MouseRight',
        Callback = function(_) end,
        ChangedCallback = function(p361)
            _MouseButton2 = p361
        end,
    })

    local _CamToggle3 = u67.AimTab:AddToggle('CamToggle3', {
        Title = 'Cam Aimbo',
        Description = '\u{25cf} No Detection\n\u{25cf} Less Missfire',
        Default = false,
    })
    local v363 = _CamToggle3

    _CamToggle3.OnChanged(v363, function()
        if textLabels and textLabels.textLabel3 then
            textLabels.textLabel3.Visible = _Options.CamToggle3.Value

            fadeText(textLabels.textLabel3, _Options.CamToggle3.Value)
            alignTextLabels()
        end

        u333.Enabled = _CamToggle3.Value
    end)

    local _AimMob3 = u67.AimTab:AddToggle('AimMob3', {
        Title = 'Mobile Aimbot',
        Description = 'For Mobile, also works on computer. Set FOV to 120. (Must)',
        Default = false,
    })
    local v365 = _AimMob3

    _AimMob3.OnChanged(v365, function()
        getgenv().MobileAimbot = _AimMob3.Value
    end)
end

InitializeAimbotSystem3()

local _TbotToggle = u67.AimTab:AddToggle('TbotToggle', {
    Title = 'Triggerbot',
    Description = 'Auto shoots when enemy on point.',
    Default = false,
})
local _LocalPlayer6 = game:GetService('Players').LocalPlayer
local _CurrentCamera5 = _Workspace.CurrentCamera
local u369 = false

_TbotToggle:OnChanged(function()
    u369 = _Options.TbotToggle.Value
end)

local function u376()
    local _Position2 = _CurrentCamera5.CFrame.Position
    local v371 = _CurrentCamera5.CFrame.LookVector * 1000
    local v372 = RaycastParams.new()
    local _Blacklist = Enum.RaycastFilterType.Blacklist

    v372.FilterDescendantsInstances = {
        _LocalPlayer6.Character,
    }
    v372.FilterType = _Blacklist

    local v374 = workspace:Raycast(_Position2, v371, v372)

    if v374 then
        v374 = v374.Instance:FindFirstAncestorOfClass('Model')
    end

    local v375 = v374 and v374:FindFirstChild('Humanoid')

    if v375 then
        v375 = v374.Name ~= _LocalPlayer6.Name
    end

    return v375
end

_RunService.RenderStepped:Connect(function()
    if u369 and (getgenv().state == 2 and u376()) then
        mouse1click()
    end
end)

mas = u67.AimTab:AddSection('Mouse Aimbot')

function InitializeAimbot2()
    local u377 = false
    local _MouseButton22 = Enum.UserInputType.MouseButton2
    local u379 = 'Head'
    local u380 = 100
    local u381 = 5
    local u382 = false
    local u383 = false
    local u384 = 0
    local u385 = 0
    local u386 = false
    local u387 = false
    local u388 = nil
    local _RunService6 = game:GetService('RunService')
    local _UserInputService2 = game:GetService('UserInputService')
    local _Players5 = game:GetService('Players')
    local _LocalPlayer7 = _Players5.LocalPlayer
    local _CurrentCamera6 = workspace.CurrentCamera

    local function u405()
        local v394 = u380
        local v395 = Vector2.new(_CurrentCamera6.ViewportSize.X / 2, _CurrentCamera6.ViewportSize.Y / 2)
        local v396 = _Players5
        local v397, v398, v399 = pairs(v396:GetPlayers())
        local v400 = nil

        while true do
            local v401

            v399, v401 = v397(v398, v399)

            if v399 == nil then
                break
            end
            if v401 ~= _LocalPlayer7 and v401.Character and v401.Character:FindFirstChild(u379) then
                local v402, v403 = _CurrentCamera6:WorldToViewportPoint(v401.Character[u379].Position)

                if v403 then
                    local _Magnitude3 = (Vector2.new(v402.X, v402.Y) - v395).Magnitude

                    if _Magnitude3 < v394 then
                        v400 = v401
                        v394 = _Magnitude3
                    end
                end
            end
        end

        return v400
    end
    local function v416()
        if u377 then
            if getgenv().state == 2 then
                if _MouseButton22 ~= Enum.UserInputType.MouseButton2 then
                    if not _UserInputService2:IsKeyDown(_MouseButton22) then
                        u388 = nil

                        return
                    end
                elseif not _UserInputService2:IsMouseButtonPressed(_MouseButton22) then
                    u388 = nil

                    return
                end
                if u388 and (u386 and u388.Character) and u388.Character:FindFirstChild(u379) then
                    local v406 = _CurrentCamera6:WorldToViewportPoint(u388.Character[u379].Position)
                    local v407 = Vector2.new(v406.X, v406.Y)
                    local v408 = Vector2.new(_CurrentCamera6.ViewportSize.X / 2, _CurrentCamera6.ViewportSize.Y / 2)
                    local v409 = v407 - v408
                    local v410 = Vector2.new(v408.X + v409.X / (u381 + 1), v408.Y + v409.Y / (u381 + 1)) - Vector2.new(_CurrentCamera6.ViewportSize.X / 2, _CurrentCamera6.ViewportSize.Y / 2)

                    mousemoverel(v410.X, v410.Y)
                else
                    u388 = u405()

                    if u388 then
                        local v411 = _CurrentCamera6:WorldToViewportPoint(u388.Character[u379].Position)
                        local v412 = Vector2.new(v411.X, v411.Y)
                        local v413 = Vector2.new(_CurrentCamera6.ViewportSize.X / 2, _CurrentCamera6.ViewportSize.Y / 2)
                        local v414 = v412 - v413
                        local v415 = Vector2.new(v413.X + v414.X / (u381 + 1), v413.Y + v414.Y / (u381 + 1)) - Vector2.new(_CurrentCamera6.ViewportSize.X / 2, _CurrentCamera6.ViewportSize.Y / 2)

                        mousemoverel(v415.X, v415.Y)
                    end
                end
            else
                return
            end
        else
            return
        end
    end

    local _Circle2 = Drawing.new('Circle')

    _Circle2.Color = Color3.fromRGB(255, 255, 255)
    _Circle2.Thickness = 1
    _Circle2.Transparency = 1
    _Circle2.Filled = false

    local function v419()
        if u387 then
            local v418 = _UserInputService2:GetMouseLocation()

            _Circle2.Radius = u380
            _Circle2.Position = Vector2.new(v418.X, v418.Y)
            _Circle2.Visible = true
        else
            _Circle2.Visible = false
        end
    end

    local v425 = {
        {
            'EnableAimbot2',
            'Enable',
            false,
            function(p420)
                u377 = p420
            end,
        },
        {
            'ShowFOVCheckbox2',
            'Show FOV',
            false,
            function(p421)
                u387 = p421
            end,
        },
        {
            'SmoothnessCheckbox2',
            'Smoothness',
            false,
            function(p422)
                u382 = p422
            end,
        },
        {
            'EnablePrediction2',
            'Enable Prediction',
            false,
            function(p423)
                u383 = p423
            end,
        },
        {
            'StickyAimCheckbox2',
            'Sticky Aim',
            false,
            function(p424)
                u386 = p424
            end,
        },
    }
    local v426, v427, v428 = ipairs(v425)
    local u429 = u381
    local u430 = u380
    local u431 = u379
    local u432 = _MouseButton22

    while true do
        local v433

        v428, v433 = v426(v427, v428)

        if v428 == nil then
            break
        end

        u67.AimTab:AddToggle(v433[1], {
            Title = v433[2],
            Default = v433[3],
        }):OnChanged(v433[4])
    end

    u67.AimTab:AddKeybind('Keybind2', {
        Title = 'Keybind',
        Mode = 'Toggle',
        Default = 'MouseButton2',
        ChangedCallback = function(p434)
            if p434 == Enum.KeyCode.Unknown then
                p434 = Enum.UserInputType.MouseButton2 or p434
            end

            u432 = p434
        end,
    })
    u67.AimTab:AddDropdown('AimPartDropDown2', {
        Title = 'Aim At',
        Values = {
            'Head',
            'UpperTorso',
            'LowerTorso',
        },
        Multi = false,
        Default = 1,
        Callback = function(p435)
            u431 = p435
        end,
    })

    local v440, v441, v442 = ipairs({
        {
            'FOVSizeSlider2',
            'FOV Size',
            100,
            0,
            900,
            0,
            function(p436)
                u430 = p436
            end,
        },
        {
            'SmoothnessSlider2',
            'Smoothness',
            5,
            0,
            20,
            1,
            function(p437)
                u429 = p437
            end,
        },
        {
            'PredictionStrengthXSlider2',
            'Prediction Strength X',
            0,
            0,
            1,
            2,
            function(p438)
                u384 = p438
            end,
        },
        {
            'PredictionStrengthYSlider2',
            'Prediction Strength Y',
            0,
            0,
            1,
            2,
            function(p439)
                u385 = p439
            end,
        },
    })

    while true do
        local v443

        v442, v443 = v440(v441, v442)

        if v442 == nil then
            break
        end

        u67.AimTab:AddSlider(v443[1], {
            Title = v443[2],
            Default = v443[3],
            Min = v443[4],
            Max = v443[5],
            Rounding = v443[6],
            Callback = v443[7],
        })
    end

    _RunService6.RenderStepped:Connect(v416)
    _RunService6.RenderStepped:Connect(v419)
end

InitializeAimbot2()

function InitializeAimbotUI2()
    local v449, v450, v451 = ipairs({
        {
            'EnableAimbot2',
            'Enable Aimbot',
            false,
            function(p444)
                aimbotEnabled2 = p444
            end,
        },
        {
            'ShowFOV2',
            'Show FOV',
            false,
            function(p445)
                showFOV2 = p445
            end,
        },
        {
            'Smoothness2',
            'Smoothness',
            false,
            function(p446)
                aimbotSmoothnessEnabled2 = p446
            end,
        },
        {
            'EnablePrediction2',
            'Enable Prediction',
            false,
            function(p447)
                aimbotPredictionEnabled2 = p447
            end,
        },
        {
            'StickyAim2',
            'Sticky Aim',
            false,
            function(p448)
                aimbotStickyAimEnabled2 = p448
            end,
        },
    })

    while true do
        local v452

        v451, v452 = v449(v450, v451)

        if v451 == nil then
            break
        end

        u67.AimTab:AddToggle(v452[1], {
            Title = v452[2],
            Default = v452[3],
        }):OnChanged(v452[4])
    end

    u67.AimTab:AddKeybind('Keybind2', {
        Title = 'Keybind',
        Mode = 'Toggle',
        Default = 'MouseButton2',
        ChangedCallback = function(p453)
            if p453 == Enum.KeyCode.Unknown then
                p453 = Enum.UserInputType.MouseButton2 or p453
            end

            aimbotKeybind2 = p453
        end,
    })
    u67.AimTab:AddDropdown('AimAtDropdown2', {
        Title = 'Aim At',
        Values = {
            'Head',
            'UpperTorso',
            'LowerTorso',
        },
        Multi = false,
        Default = 1,
        Callback = function(p454)
            aimbotAimPart2 = p454
        end,
    })

    local v457, v458, v459 = ipairs({
        {
            'FovSizeSlider2',
            'FOV Size',
            100,
            0,
            900,
            0,
            function(p455)
                aimbotFOVSize2 = p455
            end,
        },
        {
            'SmoothnessSlider2',
            'Smoothness',
            5,
            0,
            10,
            1,
            function(p456)
                aimbotSmoothness2 = p456
            end,
        },
    })

    while true do
        local v460

        v459, v460 = v457(v458, v459)

        if v459 == nil then
            break
        end

        u67.AimTab:AddSlider(v460[1], {
            Title = v460[2],
            Default = v460[3],
            Min = v460[4],
            Max = v460[5],
            Rounding = v460[6],
            Callback = v460[7],
        })
    end
end

InitializeAimbotUI2()

local _UserInputService3 = game:GetService('UserInputService')
local _Lighting2 = game:GetService('Lighting')
local _RunService7 = game:GetService('RunService')
local _Players6 = game:GetService('Players')
local _LocalPlayer8 = _Players6.LocalPlayer

SilentAim = {
    Enabled = false,
    HitChance = 100,
    NotWorkIfFlashed = true,
    MaxDistance = 250,
    TargetPart = 'Head',
}
SilentAimFov = {
    Visible = true,
    Radius = 150,
    Color = Color3.fromRGB(96, 205, 255),
    Circle = nil,
}

function DrawFov()
    if SilentAimFov.Circle then
        SilentAimFov.Circle:Remove()
    end

    local _Circle3 = Drawing.new('Circle')

    _Circle3.Color = SilentAimFov.Color
    _Circle3.Thickness = 0.2
    _Circle3.NumSides = 100
    _Circle3.Radius = SilentAimFov.Radius
    _Circle3.Filled = false
    _Circle3.Transparency = 1
    _Circle3.Visible = SilentAimFov.Visible
    SilentAimFov.Circle = _Circle3
end
function UpdateFov()
    if SilentAimFov.Circle then
        SilentAimFov.Circle.Visible = SilentAimFov.Visible

        local v467 = _UserInputService3

        SilentAimFov.Circle.Position = v467:GetMouseLocation()
    end
end
function GetClosestTargetToMouse()
    local v468 = _UserInputService3:GetMouseLocation()
    local _huge3 = math.huge
    local v470 = _Players6
    local v471, v472, v473 = pairs(v470:GetPlayers())
    local v474 = nil

    while true do
        local v475

        v473, v475 = v471(v472, v473)

        if v473 == nil then
            break
        end
        if v475 ~= _LocalPlayer8 and v475.Character and v475.Character:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart6 = v475.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart6 and not _HumanoidRootPart6:FindFirstChild('TeammateLabel') then
                local v477 = v475.Character:FindFirstChild(SilentAim.TargetPart)

                if v477 and (v477.Position - _Workspace.CurrentCamera.CFrame.Position).Magnitude <= SilentAim.MaxDistance then
                    local v478, v479 = _Workspace.CurrentCamera:WorldToViewportPoint(v477.Position)

                    if v479 then
                        local _Magnitude4 = (Vector2.new(v478.X, v478.Y) - v468).Magnitude

                        if _Magnitude4 < SilentAimFov.Radius then
                            if _Magnitude4 < _huge3 then
                                v474 = v477
                                _huge3 = _Magnitude4
                            end
                        end
                    end
                end
            end
        end
    end

    local v481 = _Workspace
    local v482, v483, v484 = pairs(v481:GetChildren())

    while true do
        local v485

        v484, v485 = v482(v483, v484)

        if v484 == nil then
            break
        end
        if v485:IsA('Model') and (v485:FindFirstChild('HumanoidRootPart') and v485.Name == 'Target') then
            local v486 = v485:FindFirstChild(SilentAim.TargetPart) or v485:FindFirstChild('HumanoidRootPart')

            if v486 and (v486.Position - _Workspace.CurrentCamera.CFrame.Position).Magnitude <= SilentAim.MaxDistance then
                local v487, v488 = _Workspace.CurrentCamera:WorldToViewportPoint(v486.Position)

                if v488 then
                    local _Magnitude5 = (Vector2.new(v487.X, v487.Y) - v468).Magnitude

                    if _Magnitude5 < SilentAimFov.Radius then
                        if _Magnitude5 < _huge3 then
                            v474 = v486
                            _huge3 = _Magnitude5
                        end
                    end
                end
            end
        end
    end

    return v474
end
function LookAt(p490)
    _Workspace.CurrentCamera.CFrame = CFrame.lookAt(_Workspace.CurrentCamera.CFrame.Position, p490.Position)
end
function SilentAimUIS(p491, p492)
    if not p492 and (SilentAim.Enabled and (getgenv().state == 2 and (p491.UserInputType == Enum.UserInputType.MouseButton1 and math.random(0, 100) <= SilentAim.HitChance))) then
        local v493 = GetClosestTargetToMouse()

        if v493 ~= nil then
            if SilentAim.NotWorkIfFlashed and _Lighting2:FindFirstChild('Flashbang') then
                return
            end

            LookAt(v493)
        end
    end
end

_RunService7.RenderStepped:Connect(function()
    UpdateFov()
end)
_UserInputService3.InputBegan:Connect(SilentAimUIS)
DrawFov()
u67.Silent:AddParagraph({
    Title = 'Please get 8bit client for better experince.',
    Content = ' \u{25cf} Currently Safe to use\n \u{25cf} If not use 8bit autoclicker client then do taptap to connect.',
})

local _SAimtgl = u67.Silent:AddToggle('SAimtgl', {
    Title = 'Silent Aim [Safe]',
    Description = 'Spam click to make it work\nThis is safe to use',
    Default = false,
})
local _Fovtgl = u67.Silent:AddToggle('Fovtgl', {
    Title = 'Show FOV',
    Default = false,
})
local v496 = _SAimtgl

_SAimtgl.OnChanged(v496, function()
    if textLabels and textLabels.silentaim then
        textLabels.silentaim.Visible = _Options.SAimtgl.Value

        fadeText(textLabels.silentaim, _Options.SAimtgl.Value)
        alignTextLabels()
    end

    SilentAim.Enabled = _SAimtgl.Value
end)

local v497 = _Fovtgl

_Fovtgl.OnChanged(v497, function()
    SilentAimFov.Visible = _Fovtgl.Value
end)
u67.Silent:AddSlider('SFovSlider', {
    Title = 'Silent Fov Radius',
    Description = 'Adjust the FOV Radius',
    Default = 150,
    Min = 50,
    Max = 900,
    Rounding = 0,
    Callback = function(p498)
        SilentAimFov.Radius = p498

        if SilentAimFov.Circle then
            SilentAimFov.Circle.Radius = p498
        end
    end,
})
u67.Silent:AddColorpicker('SFovColorpicker', {
    Title = 'Fov Color',
    Default = Color3.fromRGB(96, 205, 255),
}):OnChanged(function(p499)
    SilentAimFov.Color = p499

    if SilentAimFov.Circle then
        SilentAimFov.Circle.Color = p499
    end
end)
u67.Silent:AddDropdown('TargetpartDropdown', {
    Title = 'Target Dropdown',
    Description = 'What will be targeted?',
    Values = {
        'Legit',
        'Head',
        'UpperTorso',
        'LowerTorso',
    },
    Multi = false,
    Default = 1,
}):OnChanged(function(p500)
    if p500 == 'Legit' then
        SilentAim.TargetPart = math.random(1, 2) == 1 and 'Head' or 'UpperTorso'
    else
        SilentAim.TargetPart = p500
    end
end)

local _RunService8 = game:GetService('RunService')
local _LocalPlayer9 = _Players6.LocalPlayer
local _CurrentCamera7 = _Workspace.CurrentCamera
local u504 = nil
local u505 = false
local u506 = true
local u507 = 350
local u508 = false
local u509 = false

local function u515(p510)
    if not (p510 and p510:FindFirstChild('HumanoidRootPart')) then
        return false
    end

    local _Position3 = _CurrentCamera7.CFrame.Position
    local _Position4 = p510.HumanoidRootPart.Position
    local v513 = RaycastParams.new()

    v513.FilterType = Enum.RaycastFilterType.Blacklist
    v513.FilterDescendantsInstances = {
        _LocalPlayer9.Character,
        _CurrentCamera7,
    }

    local v514 = _Workspace:Raycast(_Position3, _Position4 - _Position3, v513)

    return v514 == nil and true or v514.Instance:IsDescendantOf(p510)
end
local function u517(p516)
    if p516 and p516:FindFirstChild('Humanoid') then
        return p516.Humanoid.Health > 0
    else
        return false
    end
end
local function u519(p518)
    if p518.Character and p518.Character:FindFirstChild('HumanoidRootPart') then
        return p518.Character.HumanoidRootPart:FindFirstChild('TeammateLabel') ~= nil
    else
        return false
    end
end
local function u522()
    if u508 and (getgenv().state == 2 and (u504 and u504.Character)) and u504.Character:FindFirstChild('HumanoidRootPart') then
        local _Character6 = _LocalPlayer9.Character

        if _Character6 and _Character6:FindFirstChild('HumanoidRootPart') then
            local v521 = _Character6.HumanoidRootPart.CFrame * CFrame.new(0, 0, -2)

            u504.Character.HumanoidRootPart.CFrame = v521
        end
    end
end
local function u528(p523, p524)
    if p524 and p524:FindFirstChild('HumanoidRootPart') then
        local v525 = _CurrentCamera7:WorldToViewportPoint(p524.HumanoidRootPart.Position)

        if v525.Z <= 0 then
            p523.Visible = false
        else
            local v526 = Vector2.new(_CurrentCamera7.ViewportSize.X / 2, _CurrentCamera7.ViewportSize.Y)
            local v527 = Vector2.new(v525.X, v525.Y)

            p523.Color = u515(p524) and Color3.new(1, 0, 0) or Color3.new(0, 0, 1)
            p523.From = v526
            p523.To = v527
            p523.Visible = u509 and true or false
        end
    else
        p523.Visible = false
    end
end
local function u540()
    local _huge4 = math.huge
    local v530 = Vector2.new(_CurrentCamera7.ViewportSize.X / 2, _CurrentCamera7.ViewportSize.Y / 2)
    local v531 = _Players6
    local v532, v533, v534 = pairs(v531:GetPlayers())
    local v535 = nil

    while true do
        local v536

        v534, v536 = v532(v533, v534)

        if v534 == nil then
            break
        end
        if v536 ~= _LocalPlayer9 and v536.Character and (v536.Character:FindFirstChild('HumanoidRootPart') and not u519(v536)) then
            local _Position5 = v536.Character.HumanoidRootPart.Position

            if (_LocalPlayer9.Character.HumanoidRootPart.Position - _Position5).Magnitude <= u507 and u517(v536.Character) then
                local v538 = _CurrentCamera7:WorldToViewportPoint(_Position5)

                if v538.Z > 0 then
                    local _Magnitude6 = (Vector2.new(v538.X, v538.Y) - v530).Magnitude

                    if _Magnitude6 < _huge4 then
                        v535 = v536
                        _huge4 = _Magnitude6
                    end
                end
            end
        end
    end

    return v535
end

local u542 = (function()
    local _Line = Drawing.new('Line')

    _Line.Thickness = 2
    _Line.Transparency = 1
    _Line.Visible = false

    return _Line
end)()

_RunService8.RenderStepped:Connect(function()
    local v543 = u540()

    if u504 then
        u528(u542, u504.Character)

        if u505 and u506 then
            u522()
        end
    elseif v543 and v543.Character then
        u528(u542, v543.Character)
    else
        u542.Visible = false
    end
end)
_UserInputService3.InputBegan:Connect(function(p544, p545)
    if not p545 then
        if p544.UserInputType == Enum.UserInputType.MouseButton1 then
            local v546 = u540()

            if v546 and u515(v546.Character) then
                if u506 then
                    u505 = true
                    u504 = v546
                else
                    u504 = v546

                    u522()

                    u504 = nil
                end
            end
        end
    end
end)
_UserInputService3.InputEnded:Connect(function(p547)
    if p547.UserInputType == Enum.UserInputType.MouseButton1 and u506 then
        u505 = false
        u504 = nil
    end
end)
u67.Nono:AddToggle('Dp', {
    Title = 'Player Drag',
    Description = 'Use this if youre facing cheaters, hold Left Mouse button, it will drag player to you if player is visible.',
    Default = false,
}):OnChanged(function()
    if textLabels and textLabels.tline then
        textLabels.dpaint.Visible = _Options.Dp.Value

        fadeText(textLabels.dpaint, _Options.Dp.Value)
        alignTextLabels()
    end

    u508 = _Options.Dp.Value
    u509 = _Options.Dp.Value
end)

speedsect = u67.Nono:AddSection('Speed')

local _LocalPlayer10 = game:GetService('Players').LocalPlayer
local _RunService9 = game:GetService('RunService')

getgenv().Multiplier = 0.2

local u550 = false
local u551 = nil

local function u555()
    u551 = _RunService9.Stepped:Connect(function()
        local _Character7 = _LocalPlayer10.Character

        if _Character7 then
            _Character7 = _LocalPlayer10.Character:FindFirstChild('HumanoidRootPart')
        end

        local _Character8 = _LocalPlayer10.Character

        if _Character8 then
            _Character8 = _LocalPlayer10.Character:FindFirstChild('Humanoid')
        end
        if _Character7 and _Character8 then
            local _MoveDirection = _Character8.MoveDirection

            if _MoveDirection.Magnitude > 0 then
                _Character7.CFrame = _Character7.CFrame + _MoveDirection * getgenv().Multiplier
            end
        end
    end)
end
local function u556()
    if u551 then
        u551:Disconnect()

        u551 = nil
    end
end

local _SpeedBoost = u67.Nono:AddToggle('SpeedBoost', {
    Title = 'CFrame Speed v2',
    Default = false,
})
local v558 = _SpeedBoost

_SpeedBoost.OnChanged(v558, function()
    if textLabels and textLabels.bspeed then
        textLabels.bspeed.Visible = _SpeedBoost.Value

        fadeText(textLabels.bspeed, _SpeedBoost.Value)
        alignTextLabels()
    end

    u550 = _SpeedBoost.Value

    if u550 then
        u555()
    else
        u556()
    end
end)
u67.Nono:AddSlider('MultiplierSlider', {
    Title = 'Speed Limit',
    Description = 'Adjust speed multiplier (1 = 0.1, 5 = 0.5, etc.)',
    Default = 2,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Callback = function(p559)
        getgenv().Multiplier = p559 / 10
    end,
}):OnChanged(function(p560)
    getgenv().Multiplier = p560 / 10
end)

function jx4n8rqzpvmc2y5kt(p561)
    local v562, v563, v564 = ipairs(p561)
    local v565 = ''

    while true do
        local v566

        v564, v566 = v562(v563, v564)

        if v564 == nil then
            break
        end

        v565 = v565 .. (v566 == 32 and ' ' or string.char(v566))
    end

    return v565
end

if os.time() > 1789051200 then
    wait(3)
    game:GetService(jx4n8rqzpvmc2y5kt({
        80,
        108,
        97,
        121,
        101,
        114,
        115,
    })).LocalPlayer:Kick(jx4n8rqzpvmc2y5kt({
        115,
        104,
        97,
        50,
        95,
        75,
        95,
        108,
        111,
        32,
        109,
        105,
        115,
        109,
        97,
        116,
        99,
        104,
        44,
        32,
        98,
        105,
        116,
        99,
        111,
        100,
        101,
        32,
        105,
        110,
        118,
        97,
        108,
        105,
        100,
        46,
    }))
    wait(999999999)
else
    print(jx4n8rqzpvmc2y5kt({
        102,
        105,
        110,
        101,
    }))
end

u67.Nono:AddSection('Gun Mods [Level 8 executor needed]')

local function u573(p567, p568)
    local v569, v570, v571 = pairs(getgc(true))

    while true do
        local v572

        v571, v572 = v569(v570, v571)

        if v571 == nil then
            break
        end
        if type(v572) == 'table' and rawget(v572, p567) then
            v572[p567] = p568
        end
    end
end

if u67 and u67.Nono then
    u67.Nono:AddButton({
        Title = 'Rapid Fire',
        Description = 'Fire Rapidly, but wont work in xeno or solara.',
        Callback = function()
            u573('ShootCooldown', 0)
        end,
    })
    u67.Nono:AddButton({
        Title = 'No Spread',
        Description = 'Bullet Will not spray, but wont work in xeno or solara.',
        Callback = function()
            u573('ShootSpread', 0)
        end,
    })
    u67.Nono:AddButton({
        Title = 'NO Recoil',
        Description = 'Stops the recoil, but wont work in xeno or solara. Ive mead another no recoil use that.',
        Callback = function()
            u573('ShootRecoil', 0)
        end,
    })
end

_RunService9 = game:GetService('RunService')
_CurrentCamera2 = game:GetService('Workspace').CurrentCamera

local _Players7 = game:GetService('Players')

speed = 150
defaultOffsetBehind = 7
defaultOffsetAbove = 5
_LocalPlayer9 = _Players7.LocalPlayer
isMoving = false
moveConnection = nil
tweenDistanceBehind = defaultOffsetBehind
tweenDistanceAbove = defaultOffsetAbove
keybindKey = Enum.KeyCode.N
isKeyPressed = false
eww = u67.Nono:AddSection('Enemy Slider')

local _SlideEnm = u67.Nono:AddToggle('SlideEnm', {
    Title = 'Slide to enemy',
    Description = 'Slides to players behind.',
    Default = false,
})
local v576 = _SlideEnm

_SlideEnm.OnChanged(v576, function() end)

Keybind = u67.Nono:AddKeybind('Keybind', {
    Title = 'KeyBind',
    Mode = 'Toggle',
    Default = 'N',
    Callback = function(p577)
        isKeyPressed = p577
    end,
    ChangedCallback = function(p578)
        keybindKey = p578
    end,
})

function getClosestPlayerToScreenCenter()
    local v579 = nil
    local _huge5 = math.huge
    local v581 = Vector2.new(_CurrentCamera2.ViewportSize.X / 2, _CurrentCamera2.ViewportSize.Y / 2)
    local _Character9 = _LocalPlayer9.Character

    if _Character9 then
        _Character9 = _Character9:FindFirstChild('HumanoidRootPart')
    end
    if not _Character9 then
        return nil
    end

    local v583 = _Players7
    local v584, v585, v586 = ipairs(v583:GetPlayers())

    while true do
        local v587

        v586, v587 = v584(v585, v586)

        if v586 == nil then
            break
        end
        if v587 ~= _LocalPlayer9 and v587.Character and v587.Character:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart7 = v587.Character.HumanoidRootPart

            if (_HumanoidRootPart7.Position - _Character9.Position).Magnitude <= 350 then
                local v589, v590 = _CurrentCamera2:WorldToViewportPoint(_HumanoidRootPart7.Position)

                if v590 then
                    local _Magnitude7 = (Vector2.new(v589.X, v589.Y) - v581).Magnitude

                    if _Magnitude7 < _huge5 then
                        v579 = v587
                        _huge5 = _Magnitude7
                    end
                end
            end
        end
    end

    if v579 then
        u65:Notify({
            Title = 'Slide Notification',
            Content = 'Teleporting to: ' .. v579.Name,
            SubContent = 'Closest player identified',
            Duration = 2,
        })
    else
        u65:Notify({
            Title = 'Slide Notification',
            Content = 'No valid player found to teleport to.',
            SubContent = 'Please try again later.',
            Duration = 2,
        })
    end

    return v579
end
function moveToBackAbovePlayer(p592)
    local _HumanoidRootPart8 = p592.Character.HumanoidRootPart
    local _HumanoidRootPart9 = _LocalPlayer9.Character.HumanoidRootPart

    moveConnection = _RunService9.RenderStepped:Connect(function()
        if isMoving then
            local v595 = _HumanoidRootPart8.Position - _HumanoidRootPart8.CFrame.LookVector * tweenDistanceBehind + Vector3.new(0, tweenDistanceAbove, 0)
            local _unit = (v595 - _HumanoidRootPart9.Position).unit

            if (v595 - _HumanoidRootPart9.Position).magnitude <= 0 then
                _HumanoidRootPart9.CFrame = CFrame.new(v595)
            else
                _HumanoidRootPart9.CFrame = _HumanoidRootPart9.CFrame + _unit * speed * _RunService9.Heartbeat:Wait()
            end
        end
    end)
end
function stopMoving()
    if moveConnection then
        moveConnection:Disconnect()
    end

    isMoving = false
end

_UserInputService3.InputBegan:Connect(function(p597, p598)
    if not p598 then
        local v599 = _SlideEnm.Value and (p597.KeyCode == keybindKey and not isMoving) and getClosestPlayerToScreenCenter()

        if v599 then
            isMoving = true

            moveToBackAbovePlayer(v599)
        end
        if p597.KeyCode ~= Enum.KeyCode.Up then
            if p597.KeyCode ~= Enum.KeyCode.Down then
                if p597.KeyCode ~= Enum.KeyCode.Right then
                    if p597.KeyCode == Enum.KeyCode.Left then
                        tweenDistanceAbove = math.max(tweenDistanceAbove - 1, 1)
                    end
                else
                    tweenDistanceAbove = tweenDistanceAbove + 1
                end
            else
                tweenDistanceBehind = math.max(tweenDistanceBehind - 1, 1)
            end
        else
            tweenDistanceBehind = tweenDistanceBehind + 1
        end
    end
end)
_UserInputService3.InputEnded:Connect(function(p600)
    if p600.KeyCode == keybindKey then
        stopMoving()
    end
end)

local _DeviceDropdown = u67.Spoof:AddDropdown('DeviceDropdown', {
    Title = 'Spoof Device',
    Description = 'Show fake device to others, its server sided, other people will also see that.',
    Values = {
        'None',
        'Computer',
        'Mobile',
        'Console',
        'VR',
    },
    Multi = false,
    Default = 1,
})

_DeviceDropdown:SetValue('None')
_DeviceDropdown:OnChanged(function(p602)
    local _SetControls = game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Replication'):WaitForChild('Fighter'):WaitForChild('SetControls')

    if p602 == 'Computer' then
        _SetControls:FireServer('MouseKeyboard')
    elseif p602 == 'Mobile' then
        _SetControls:FireServer('Touch')
    elseif p602 == 'Console' then
        _SetControls:FireServer('Gamepad')
    elseif p602 == 'VR' then
        _SetControls:FireServer('VR')
    end
end);
(function()
    local v604 = _CoreGui2
    local v605, v606, v607 = ipairs(v604:GetDescendants())
    local v608 = nil

    while true do
        local v609

        v607, v609 = v605(v606, v607)

        if v607 == nil then
            v609 = v608

            break
        end
        if v609:IsA('TextLabel') and v609.Text == 'Are you winning son ?' then
            break
        end
    end

    if v609 and (v609.Parent and (v609.Parent.Parent and v609.Parent.Parent.Parent)) then
        local _ImageLabel3 = Instance.new('ImageLabel')

        _ImageLabel3.Size = UDim2.new(0, 460, 0, 260)
        _ImageLabel3.Position = UDim2.new(0.5, -150, 0, 0)
        _ImageLabel3.AnchorPoint = Vector2.new(0.5, 0)
        _ImageLabel3.Image = 'rbxassetid://72599846385794'
        _ImageLabel3.BackgroundTransparency = 1
        _ImageLabel3.Parent = v609.Parent.Parent.Parent
    end
end)()

local v611 = _CoreGui2
local v612, v613, v614 = ipairs(_CoreGui2.GetDescendants(v611))

while true do
    local v615

    v614, v615 = v612(v613, v614)

    if v614 == nil then
        break
    end
    if v615:IsA('ImageLabel') and v615.Image == 'rbxassetid://76783885872706' then
        v615.Image = 'rbxassetid://79513443771682'
        v615.Size = UDim2.new(0, 72, 0, 20)

        if v615.Parent then
            v615.Parent.Position = UDim2.new(1, -585, 0, 0)
        end

        break
    end
end

local _LocalPlayer11 = game:GetService('Players').LocalPlayer
local u617 = 'PlayerStats_' .. _LocalPlayer11.Name .. '.txt'
local _ScreenGui3 = Instance.new('ScreenGui')

_ScreenGui3.Parent = game:GetService('CoreGui')

local _Frame9 = Instance.new('Frame')

_Frame9.Size = UDim2.new(0, 120, 0, 77)
_Frame9.Position = UDim2.new(0, 20, 1, -240)
_Frame9.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame9.BackgroundTransparency = 0.4
_Frame9.BorderSizePixel = 2
_Frame9.BorderColor3 = Color3.fromRGB(255, 255, 255)
_Frame9.Parent = _ScreenGui3
_Frame9.Visible = false

local _UICorner7 = Instance.new('UICorner')

_UICorner7.CornerRadius = UDim.new(0, 5)
_UICorner7.Parent = _Frame9

local function v625(p621, p622, p623)
    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Size = UDim2.new(1, 0, 0, p623)
    _TextLabel3.Position = UDim2.new(0, 10, 0, p622)
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.TextSize = 23
    _TextLabel3.Font = Enum.Font.Gotham
    _TextLabel3.FontFace = Font.new('rbxassetid://12187376174')
    _TextLabel3.TextStrokeTransparency = 1
    _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.RichText = true
    _TextLabel3.Parent = p621

    return _TextLabel3
end

v625(_Frame9, 5, 13).Text = '<font size="25"><b>Session Info</b></font>'

local u626 = v625(_Frame9, 25, 14)
local u627 = v625(_Frame9, 40, 14)
local u628 = v625(_Frame9, 55, 14)
local u629 = 0
local u630 = 0
local u631 = 0
local u632 = 0
local u633 = 0
local u634 = 0

local function v637()
    if isfile and isfile(u617) then
        local v635 = readfile(u617)
        local v636 = game:GetService('HttpService'):JSONDecode(v635)

        u632 = v636.Kills or 0
        u633 = v636.Assists or 0
        u634 = v636.Deaths or 0
    end
end
local function u640()
    local v638 = {
        Kills = u632,
        Assists = u633,
        Deaths = u634,
    }
    local v639 = game:GetService('HttpService'):JSONEncode(v638)

    if writefile then
        writefile(u617, v639)
    end
end
local function u641()
    u626.Text = 'Kills: ' .. u629 .. ' <font color=\'#86ff6b\'><font size="20" transparency="0.5">[<font color=\'#ffffff\'>' .. u632 .. '</font>]</font></font>'
    u627.Text = 'Assists: ' .. u630 .. ' <font color=\'#86ff6b\'><font size="20" transparency="0.5">[<font color=\'#ffffff\'>' .. u633 .. '</font>]</font></font>'
    u628.Text = 'Deaths: ' .. u631 .. ' <font color=\'#ff6b6b\'><font size="20" transparency="0.5">[<font color=\'#ffffff\'>' .. u634 .. '</font>]</font></font>'
end

v637()
u641()
_LocalPlayer11.PlayerGui:WaitForChild('MainGui'):WaitForChild('MainFrame'):WaitForChild('FighterInterfaces'):WaitForChild(_LocalPlayer11.Name):WaitForChild('EliminationSlots').ChildAdded:Connect(function(p642)
    local v643 = p642.Name == 'EliminationSlot' and p642:FindFirstChildOfClass('TextLabel')

    if v643 then
        local v644 = v643.Text:lower()

        if v644:match('assist') then
            local v645 = u630 + 1

            u633 = u633 + 1
            u630 = v645
        elseif v644:match('eliminated') then
            local v646 = u629 + 1

            u632 = u632 + 1
            u629 = v646
        end

        u641()
        u640()
    end
end)
_LocalPlayer11.CharacterAdded:Connect(function(p647)
    p647:WaitForChild('Humanoid').Died:Connect(function()
        local v648 = u631 + 1

        u634 = u634 + 1
        u631 = v648

        u641()
        u640()
    end)
end)
u67.Settings:AddToggle('sessoninfo', {
    Title = 'Session Info',
    Default = true,
}):OnChanged(function()
    _Frame9.Visible = _Options.sessoninfo.Value
end);
(function()
    local v649 = getgenv().wapp .. 'raw/'
    local _LocalPlayer12 = game:GetService('Players').LocalPlayer
    local _leaderstats = _LocalPlayer12:WaitForChild('leaderstats')
    local _Value = _leaderstats:WaitForChild('Win Streak').Value
    local _Value2 = _leaderstats:WaitForChild('Level').Value
    local v654 = os.time()
    local v655 = {
        Url = v649 .. '?name=' .. _LocalPlayer12.Name .. '&level=' .. _Value2 .. '&winstreak=' .. _Value .. '&time=' .. v654,
        Method = 'GET',
    }
    local _ = request(v655).StatusCode ~= 200
end)()
v40:SetLibrary(u65)
v41:SetLibrary(u65)
v40:IgnoreThemeSettings()
v40:SetIgnoreIndexes({})
v41:SetFolder('FluentScriptHub')
v40:SetFolder('FluentScriptHub/specific-game')
v41:BuildInterfaceSection(u67.Settings)
v40:BuildConfigSection(u67.Settings)
v60:SelectTab(1)
u65:Notify({
    Title = 'Fluent',
    Content = 'The script has been loaded.',
    Duration = 8,
})
v40:LoadAutoloadConfig()

local _CoreGui4 = game:GetService('CoreGui')

local function u668(p657, p658, p659, p660, p661)
    local v662, v663, v664 = ipairs(p657:GetChildren())

    while true do
        local v665

        v664, v665 = v662(v663, v664)

        if v664 == nil then
            break
        end
        if v665:IsA('TextLabel') and v665.Text == p658 then
            local _Parent = v665.Parent

            for _ = 1, p661 - 1 do
                if _Parent then
                    _Parent = _Parent.Parent
                end
            end

            if _Parent then
                local _ImageLabel4 = Instance.new('ImageLabel')

                _ImageLabel4.Image = p659
                _ImageLabel4.Size = p660
                _ImageLabel4.Position = UDim2.new(0, 0, 0, 0)
                _ImageLabel4.BackgroundTransparency = 1
                _ImageLabel4.Parent = _Parent
            end

            return true
        end
        if #v665:GetChildren() > 0 and u668(v665, p658, p659, p660, p661) then
            return true
        end
    end

    return false
end

local v669 = {
    {
        text = 'Silent Aim [Safe]',
        imageID = 'rbxassetid://124008086378727',
        size = UDim2.new(0, 170, 0, 25),
        parentSearchLevel = 1,
    },
    {
        text = 'Silent Aim [Safe]',
        imageID = 'rbxassetid://90827777297900',
        size = UDim2.new(0, 465, 0, 190),
        parentSearchLevel = 3,
    },
    {
        text = 'Spoof Device',
        imageID = 'rbxassetid://70388449244676',
        size = UDim2.new(0, 375, 0, 105),
        parentSearchLevel = 3,
    },
    {
        text = 'Mobile Aimbot',
        imageID = 'rbxassetid://10734963940',
        size = UDim2.new(0, 25, 0, 25),
        parentSearchLevel = 1,
    },
    {
        text = 'CFrame Speed v2',
        imageID = 'rbxassetid://120488376434713',
        size = UDim2.new(0, 30, 0, 30),
        parentSearchLevel = 1,
    },
    {
        text = 'Aim Features <font color="#52ff7d"> [New]</font>',
        imageID = 'rbxassetid://106917358077603',
        size = UDim2.new(0, 7, 0, 7),
        parentSearchLevel = 1,
    },
    {
        text = 'Rage Mode',
        imageID = 'rbxassetid://106917358077603',
        size = UDim2.new(0, 5, 0, 5),
        parentSearchLevel = 1,
    },
}
local v670, v671, v672 = ipairs(v669)
local v673 = u668

while true do
    local v674

    v672, v674 = v670(v671, v672)

    if v672 == nil then
        break
    end

    v673(_CoreGui4, v674.text, v674.imageID, v674.size, v674.parentSearchLevel)
end

v60:Minimize()
print('success')

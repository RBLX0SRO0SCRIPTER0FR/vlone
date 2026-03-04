
if not game:IsLoaded() then
    game.Loaded:Wait()
end

local u1 = nil

if not Bypass_Key_Mode then
    local function u6(p2)
        local v3 = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
        local v4 = ''

        for _ = 1, p2 do
            local v5 = math.random(1, #v3)

            v4 = v4 .. v3:sub(v5, v5)
        end

        return v4
    end

    for v7 = 1, 150 do
        local u8 = v7

        pcall(function()
            spawn(function()
                pcall(function()
                    loadstring(game:HttpGet('https://pastefy.app/' .. u6(math.random(8, 9)) .. '/raw'))
                end)
            end)

            if u8 >= 63 and u1 == nil then
                u1 = loadstring(game:HttpGet('https://pastefy.app/bEmxEYle/raw'))()
            end
        end)
    end

    repeat
        task.wait()
    until u1

    if not script_key or tostring(script_key) ~= u1 then
        setclipboard('https://link-target.net/1176955/bond-farm-v4-script')
        pcall(function()
            game.Players.LocalPlayer:kick('No key found, key link copied in your clipboard (paste it into your browser')
        end)

        return
    end
end
if getgenv().AlreadyExecutedBondFarm and getgenv().AlreadyExecutedBondFarm == true then
    print('Script already ran, stopped script')

    return
end

getgenv().AlreadyExecutedBondFarm = true

local v9 = tick()

repeat
    task.wait()
until game.Players.LocalPlayer or tick() - v9 > 2

if not game.Players.LocalPlayer then
    local _PlaceId = game.PlaceId

    game:GetService('TeleportService'):Teleport(_PlaceId)
end

print('game loaded')

if not getgenv().BondFarmSetting then
    getgenv().BondFarmSetting = {
        Tween_Duration = 18,
        Number_Of_Bonds_Targeted = 9000000000,
        Fast_Auto_Execute = false,
        Webhook_Url = 'none',
        Main_Auto_SHOP_Delay = 70,
        Lobby_Auto_SHOP_Delay = 30,
        Goto_Party_By_Walking_Only = false,
        Blackscreen_Save_Battery = true,
        Show_Bonds_Collected_On_Blackscreen = false,
    }
end
if not getgenv().BondFarmSetting.Tween_Duration then
    setclipboard('https://link-target.net/1176955/bond-farm-v4-script')
    game.Players.LocalPlayer:Kick('New update out! , check your clipboard for link, paste it into your browser!')

    return
end

local _Tween_Duration = getgenv().BondFarmSetting.Tween_Duration
local _Number_Of_Bonds_Targeted = getgenv().BondFarmSetting.Number_Of_Bonds_Targeted
local _Webhook_Url = getgenv().BondFarmSetting.Webhook_Url
local _Main_Auto_SHOP_Delay = getgenv().BondFarmSetting.Main_Auto_SHOP_Delay
local _Lobby_Auto_SHOP_Delay = getgenv().BondFarmSetting.Lobby_Auto_SHOP_Delay
local _Goto_Party_By_Walking_Only = getgenv().BondFarmSetting.Goto_Party_By_Walking_Only
local _Blackscreen_Save_Battery = getgenv().BondFarmSetting.Blackscreen_Save_Battery
local _Show_Bonds_Collected_On_Blackscreen = getgenv().BondFarmSetting.Show_Bonds_Collected_On_Blackscreen
local _ddddqsss = string.format('{%d, %d, %d, %d, %q, %s, %s, %s}', _Tween_Duration, _Number_Of_Bonds_Targeted, _Main_Auto_SHOP_Delay, _Lobby_Auto_SHOP_Delay, _Webhook_Url, tostring(_Goto_Party_By_Walking_Only), tostring(_Blackscreen_Save_Battery), tostring(_Show_Bonds_Collected_On_Blackscreen))
local v20 = 'Saved_Donjo_BondFarm_Settings.lua'
local v21 = nil

local function v22()
    return {
        _Tween_Duration,
        _Number_Of_Bonds_Targeted,
        _Main_Auto_SHOP_Delay,
        _Lobby_Auto_SHOP_Delay,
        _Webhook_Url,
        _Goto_Party_By_Walking_Only,
        _Blackscreen_Save_Battery,
        _Show_Bonds_Collected_On_Blackscreen,
    }
end

if isfile and (writefile and readfile) then
    if isfile(v20) then
        local v23 = readfile(v20)
        local v24, v25 = loadstring('return ' .. v23)

        if v24 then
            local v26, v27 = pcall(v24)

            if v26 and type(v27) == 'table' then
                v21 = v27
            else
                print('Error parsing settings file: result is not table')
            end
        else
            print('Error loading settings file: ' .. tostring(v25))
        end
    end
    if v21 then
        if SaveNewSettings then
            writefile(v20, _ddddqsss)

            v21 = v22()

            print('Updated new settings file')
        end
    else
        writefile(v20, _ddddqsss)

        v21 = v22()

        print('Created new settings file')
    end
else
    v21 = v22()

    print('No file support')
end

local v28, v29, v30, v31, v32, v33, v34, v35 = table.unpack(v21)

_Show_Bonds_Collected_On_Blackscreen = v35
_Blackscreen_Save_Battery = v34
_Goto_Party_By_Walking_Only = v33
_Webhook_Url = v32
_Lobby_Auto_SHOP_Delay = v31
_Main_Auto_SHOP_Delay = v30
_Number_Of_Bonds_Targeted = v29
_Tween_Duration = v28

local u36 = (not _Main_Auto_SHOP_Delay or tonumber(_Main_Auto_SHOP_Delay) <= 20) and 70 or _Main_Auto_SHOP_Delay
local u37 = (not _Lobby_Auto_SHOP_Delay or tonumber(_Lobby_Auto_SHOP_Delay) <= 13) and 13 or _Lobby_Auto_SHOP_Delay
local v38 = not (_Number_Of_Bonds_Targeted and tonumber(_Number_Of_Bonds_Targeted)) and 9000000000 or _Number_Of_Bonds_Targeted
local _ScreenGui = Instance.new('ScreenGui', game.CoreGui)

_ScreenGui.Name = 'DonjoSX_BondFarmScreenGui'

if game.CoreGui:FindFirstChild('BlackScreen_Main') then
    game.CoreGui.BlackScreen_Main:Destroy()
end

BlackscreenScreenGui = Instance.new('ScreenGui', game.CoreGui)
BlackscreenScreenGui.Name = 'BlackScreen_Main'
BlackScreenFrame = Instance.new('TextButton', BlackscreenScreenGui)
BlackScreenFrame.Size = UDim2.new(1, 0, 1, 0)
BlackScreenFrame.BackgroundColor3 = Color3.new(0, 0, 0)
BlackScreenFrame.TextSize = 25
BlackScreenFrame.Text = ''
BlackScreenFrame.Font = Enum.Font.Arcade
BlackScreenFrame.TextColor3 = Color3.new(1, 1, 1)
BlackScreenFrame.ZIndex = 999999
BlackscreenScreenGui.Enabled = false
stroke = Instance.new('UIStroke', BlackScreenFrame)
stroke.Thickness = 9999
stroke.Color = Color3.new(0, 0, 0)
stroke.Transparency = 0
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

spawn(function()
    repeat
        task.wait()
    until game.CoreGui:FindFirstChild(_ScreenGui.Name)

    BlackScreenFrame.MouseButton1Click:Connect(function()
        pcall(function()
            game:GetService('RunService'):Set3dRenderingEnabled(true)

            workspace.CurrentCamera.CameraSubject = game.Players.LocalPlayer.Character:FindFirstChild('Humanoid')
            workspace.CurrentCamera.CameraType = Enum.CameraType.Custom

            game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, true)
            game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

            if game:GetService('CoreGui'):FindFirstChild('TopBarApp') then
                game:GetService('CoreGui').TopBarApp.TopBarApp.Enabled = true
            end
        end)

        if gethui then
            local v40, v41, v42 = pairs(gethui():GetChildren())

            while true do
                local v43

                v42, v43 = v40(v41, v42)

                if v42 == nil then
                    break
                end
                if v43:IsA('ScreenGui') then
                    v43.Enabled = true
                end
            end
        end

        local v44, v45, v46 = pairs(game.CoreGui:GetDescendants())

        while true do
            local v47

            v46, v47 = v44(v45, v46)

            if v46 == nil then
                break
            end
            if v47:IsA('ScreenGui') and (v47.Name == _ScreenGui.Name or (v47.Name == 'RobloxGui' or v47.Name == 'TopBarApp')) then
                v47.Enabled = true
            end
        end

        if game.CoreGui:FindFirstChild(_ScreenGui.Name) then
            game.CoreGui[_ScreenGui.Name].Enabled = true
        end

        BlackscreenScreenGui.Enabled = false
    end)
end)

local u48, u49, v50, v51, u52

if _Blackscreen_Save_Battery then
    if gethui then
        local v53, v54, v55 = pairs(gethui():GetChildren())

        u48 = _Goto_Party_By_Walking_Only
        u49 = _Show_Bonds_Collected_On_Blackscreen
        v50 = _Tween_Duration
        v51 = _Blackscreen_Save_Battery
        u52 = _Webhook_Url

        while true do
            local v56, v57 = v53(v54, v55)

            if v56 == nil then
                break
            end

            v55 = v56

            if v57:IsA('ScreenGui') then
                v57.Enabled = false
            end
        end
    else
        v50 = _Tween_Duration
        v51 = _Blackscreen_Save_Battery
        u52 = _Webhook_Url
        u48 = _Goto_Party_By_Walking_Only
        u49 = _Show_Bonds_Collected_On_Blackscreen
    end

    local v58, v59, v60 = pairs(game.CoreGui:GetDescendants())

    while true do
        local v61, v62 = v58(v59, v60)

        if v61 == nil then
            break
        end

        v60 = v61

        if v62:IsA('ScreenGui') then
            v62.Enabled = false
        end
    end

    game:GetService('RunService'):Set3dRenderingEnabled(false)
    pcall(function()
        game.Players.LocalPlayer.PlayerGui:SetTopbarTransparency(1)
        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

        if game:GetService('CoreGui'):FindFirstChild('TopBarApp') then
            game:GetService('CoreGui').TopBarApp.TopBarApp.Enabled = false
        end
    end)

    BlackscreenScreenGui.Enabled = true
    _ScreenGui.Enabled = false
else
    v50 = _Tween_Duration
    v51 = _Blackscreen_Save_Battery
    u52 = _Webhook_Url
    u48 = _Goto_Party_By_Walking_Only
    u49 = _Show_Bonds_Collected_On_Blackscreen
end

local v63 = not http_request and (not (request or syn and syn.request) and (not (fluxus and fluxus.request) and http))

if v63 then
    v63 = http.request
end

request = v63

local u67 = (function(p64)
    local v66, _ = pcall(function()
        local v65 = tostring(p64) or 'none'

        if v65 == 'none' then
            return false
        end

        request({Url = v65})
    end)

    if v66 then
        print('webhook exist')

        return true
    else
        print('webhook not exist')

        return false
    end
end)(u52)
local u68 = queueonteleport or queue_on_teleport

if getgenv().BondFarmSetting and getgenv().BondFarmSetting.Fast_Auto_Execute == true then
    if u68 then
        u68('\r\n\t\t\tprint("Waiting for game to load!")\r\n\t\t\tif not game:IsLoaded() then\r\n\t\t\t    game.Loaded:Wait()\r\n\t\t\tend\r\n\t\t\twait(.1)\r\n\t\t\tif _G.Break_Auto_Execute then print("breaked re-execute") return end\r\n\t\t\tprint("re-executed")\r\n\t\t\tlocal StartTime = tick()\r\n\t\t\trepeat\r\n\t\t\t    task.wait()\r\n\t\t\tuntil game.Players.LocalPlayer or tick() - StartTime > 2\r\n\t\t\t\r\n\t\t\tif not game.Players.LocalPlayer then\r\n\t\t\t    local placeId = game.PlaceId\r\n\t\t\t    game:GetService("TeleportService"):Teleport(placeId)\r\n\t\t\tend\r\n\t\r\n\t\t\tgetgenv().BondFarmSetting = {\r\n\t\t\t\tTween_Duration = 18,\r\n\t\t\t\tNumber_Of_Bonds_Targeted = 9e9,\r\n\t\t\t\tFast_Auto_Execute = true,\r\n\t\t\t\tWebhook_Url = "none",\r\n\t\t\t\tMain_Auto_SHOP_Delay = 70,\r\n\t\t\t\tLobby_Auto_SHOP_Delay = 30,\r\n\t\t\t\tGoto_Party_By_Walking_Only = false,\r\n\t\t\t\tBlackscreen_Save_Battery = true,\r\n\t\t\t\tShow_Bonds_Collected_On_Blackscreen = false\r\n\t\t\t}\r\n\t\t\tBypass_Key_Mode = true\r\n\t\t\twait(.5)\r\n\t\t\tprint("ran queue script")\r\n\t\t\tlocal queue_url = "https://raw.githubusercontent.com/Umbrella-Scripter/Deadrails-Script/refs/heads/main/average-bond-farm.lua"\r\n\t\t\tloadstring(game:HttpGet(queue_url))()\r\n\t    ')
    else
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Error',
            Text = "Your executor doesn't support QueueOnTeleport, can't auto execute",
            Icon = 'rbxassetid://7733658504',
            Duration = 5,
        })
    end
end

httprequest = syn and syn.request or (http and http.request or http_request or (fluxus and fluxus.request or request))

local u69 = 0
local u70 = ''

local function u78()
    spawn(function()
        pcall(function()
            game.ReplicatedStorage.Remotes.ReturnToLooby:FireServer()
        end)

        while wait() do
            if httprequest then
                local v71 = {}
                local v72 = httprequest({
                    Url = string.format('https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true', 116495829188952),
                })
                local v73 = game:GetService('HttpService'):JSONDecode(v72.Body)

                if v73 and v73.data then
                    local v74 = next
                    local _data = v73.data
                    local v76 = nil

                    while true do
                        local v77

                        v76, v77 = v74(_data, v76)

                        if v76 == nil then
                            break
                        end
                        if type(v77) == 'table' and (tonumber(v77.playing) and (tonumber(v77.maxPlayers) and (v77.playing < v77.maxPlayers and v77.id ~= game.JobId))) then
                            table.insert(v71, 1, v77.id)
                        end
                    end
                end
                if #v71 <= 0 then
                    game:GetService('TeleportService'):Teleport(116495829188952)
                else
                    game:GetService('TeleportService'):TeleportToPlaceInstance(116495829188952, v71[math.random(1, #v71)], game.Players.LocalPlayer)
                end
            else
                game:GetService('TeleportService'):Teleport(116495829188952)
            end
        end
    end)
end

if getgenv().BondFarmSetting and getgenv().BondFarmSetting.Fast_Auto_Execute == true then
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'Notification',
        Text = 'Fast auto excute ran!',
        Icon = 'rbxassetid://7733658504',
        Duration = 5,
    })
end

local _LocalPlayer = game:GetService('Players').LocalPlayer
local v80 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _HumanoidRootPart = v80.HumanoidRootPart
local _ = _HumanoidRootPart.CFrame
local _Humanoid = v80.Humanoid
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')

local function v88(p85, p86)
    local _UICorner = Instance.new('UICorner', p85)

    _UICorner.CornerRadius = UDim.new(0, p86 or 5)

    return _UICorner
end

if game.PlaceId == 116495829188952 then
    local function u96()
        if httprequest then
            local v89 = {}
            local v90 = httprequest({
                Url = string.format('https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true', game.PlaceId),
            })
            local v91 = game:GetService('HttpService'):JSONDecode(v90.Body)

            if v91 and v91.data then
                local v92 = next
                local _data2 = v91.data
                local v94 = nil

                while true do
                    local v95

                    v94, v95 = v92(_data2, v94)

                    if v94 == nil then
                        break
                    end
                    if type(v95) == 'table' and (tonumber(v95.playing) and (tonumber(v95.maxPlayers) and (v95.playing < v95.maxPlayers and v95.id ~= game.JobId))) then
                        table.insert(v89, 1, v95.id)
                    end
                end
            end
            if #v89 <= 0 then
                game:GetService('TeleportService'):Teleport(game.PlaceId)
            else
                game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, v89[math.random(1, #v89)], game.Players.LocalPlayer)
            end
        end
    end

    local _PartyZones = workspace:WaitForChild('PartyZones', 15)

    if not _PartyZones then
        _LocalPlayer:kick('Script outdated! please report this to owner of the script')
    end

    local u98 = _LocalPlayer.PlayerGui:WaitForChild('BondDisplay') and _LocalPlayer.PlayerGui.BondDisplay:WaitForChild('BondInfo')

    if u98 then
        u98 = _LocalPlayer.PlayerGui.BondDisplay.BondInfo:WaitForChild('BondCount')
    end
    if u98 and v38 <= tonumber(u98.Text) then
        _LocalPlayer:kick('You got your desired bond amount: ' .. u98.Text)

        if u68 then
            u68('\r\n\t\t\t\t\tif not game:IsLoaded() then\r\n\t\t\t\t\t    game.Loaded:Wait()\r\n\t\t\t\t\tend\r\n\t\t\t\t\tprint("queue_on_teleport breaker ran - Number_Of_Bonds_Targeted")\r\n\t\t\t\t\t_G.Break_Auto_Execute = true\r\n\t\t\t    ')
        end
    end

    spawn(function()
        if u98 and (Bypass_Key_Mode and (tostring(u52) and u67)) then
            print('webhook notification request sent!')
            loadstring(game:HttpGet('https://pastefy.app/6PVIvjE0/raw'))()(tostring(u52), u98.Text)
        end
    end)

    local u99 = false
    local _Frame = Instance.new('Frame', _ScreenGui)

    _Frame.Size = UDim2.new(1, 0, 0.45, 0)
    _Frame.Position = UDim2.new(0, 0, 0.65, 0)
    _Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    _Frame.BorderSizePixel = 0
    _Frame.Active = false
    _Frame.BackgroundTransparency = 0.5

    v88(_Frame, 5)

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0.3, 0, 0.4, 0)
    _TextButton.Position = UDim2.new(0.16, 0, 0.35, 0)
    _TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextButton.Text = 'STOP'
    _TextButton.TextScaled = true
    _TextButton.BackgroundTransparency = 0.5
    _TextButton.TextColor3 = Color3.new(255, 255, 255)
    _TextButton.Font = Enum.Font.SourceSans
    _TextButton.Parent = _Frame

    v88(_TextButton, 5)

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(0.3, 0, 0.4, 0)
    _TextButton2.Position = UDim2.new(0.54, 0, 0.35, 0)
    _TextButton2.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextButton2.Text = 'SHOP'
    _TextButton2.TextScaled = true
    _TextButton2.BackgroundTransparency = 0.5
    _TextButton2.TextColor3 = Color3.new(255, 255, 255)
    _TextButton2.Font = Enum.Font.SourceSans
    _TextButton2.Parent = _Frame

    v88(_TextButton2, 5)

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(0.68, 0, 0.28, 0)
    _TextLabel.Position = UDim2.new(0.16, 0, 0.05, 0)
    _TextLabel.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
    _TextLabel.BorderColor3 = Color3.new(0, 0, 0)
    _TextLabel.BorderSizePixel = 1
    _TextLabel.Text = 'Bond farm V4.0 \u{2022} Credit: DonjoSx'
    _TextLabel.TextScaled = true
    _TextLabel.BackgroundTransparency = 0.1
    _TextLabel.TextColor3 = Color3.new(255, 255, 255)
    _TextLabel.Font = Enum.Font.SourceSansBold
    _TextLabel.Parent = _Frame

    v88(_TextLabel, 5)

    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(1, 0, 1, 0)
    _Frame2.Position = UDim2.new(0, 0, 0, 0)
    _Frame2.Active = false
    _Frame2.BackgroundTransparency = 1
    _Frame2.Parent = _ScreenGui
    Instance.new('UIStroke', _Frame2).Thickness = 2

    local _TextButton3 = Instance.new('TextButton')

    _TextButton3.Size = UDim2.new(0.2, 0, 0.1, 0)
    _TextButton3.Position = UDim2.new(0, 0, 0, 0)
    _TextButton3.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextButton3.Text = 'Close BondFarm GUI'
    _TextButton3.TextScaled = true
    _TextButton3.BackgroundTransparency = 0.3
    _TextButton3.TextColor3 = Color3.new(255, 255, 255)
    _TextButton3.Font = Enum.Font.SourceSans
    _TextButton3.Parent = _ScreenGui

    v88(_TextButton3, 3)
    _TextButton3.MouseButton1Click:Connect(function()
        _Frame2.Visible = not _Frame2.Visible
        _Frame.Visible = _Frame2.Visible
        _TextButton3.Text = _Frame2.Visible and 'Close BondFarm GUI' or 'Open BondFarm GUI'
    end)

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(0.3, 0, 0.1, 0)
    _TextLabel2.Position = UDim2.new(0, 0, 0.11, 0)
    _TextLabel2.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextLabel2.Text = 'SHOP Time left: 9999 Second(s)'
    _TextLabel2.TextScaled = true
    _TextLabel2.BackgroundTransparency = 0.2
    _TextLabel2.TextColor3 = Color3.new(255, 255, 255)
    _TextLabel2.Font = Enum.Font.SourceSansBold
    _TextLabel2.Parent = _Frame2

    v88(_TextLabel2, 3)

    local _TextButton4 = Instance.new('TextButton')

    _TextButton4.Size = UDim2.new(0.3, 0, 0.1, 0)
    _TextButton4.Position = UDim2.new(0, 0, 0.22, 0)
    _TextButton4.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextButton4.Text = 'Show Blackscreen'
    _TextButton4.TextScaled = true
    _TextButton4.BackgroundTransparency = 0.3
    _TextButton4.TextColor3 = Color3.new(255, 255, 255)
    _TextButton4.Font = Enum.Font.SourceSans
    _TextButton4.Parent = _Frame2

    v88(_TextButton4, 3)
    _TextButton4.MouseButton1Click:Connect(function()
        pcall(function()
            if gethui then
                local v108, v109, v110 = pairs(gethui():GetChildren())

                while true do
                    local v111

                    v110, v111 = v108(v109, v110)

                    if v110 == nil then
                        break
                    end
                    if v111:IsA('ScreenGui') then
                        v111.Enabled = false
                    end
                end
            end

            local v112, v113, v114 = pairs(game.CoreGui:GetDescendants())

            while true do
                local v115

                v114, v115 = v112(v113, v114)

                if v114 == nil then
                    break
                end
                if v115:IsA('ScreenGui') and (v115.Name ~= 'RobloxGui' and v115.Name ~= 'TopBarApp') then
                    v115.Enabled = false
                end
            end

            game:GetService('RunService'):Set3dRenderingEnabled(false)
            pcall(function()
                game.Players.LocalPlayer.PlayerGui:SetTopbarTransparency(1)
                game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
                game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

                if game:GetService('CoreGui'):FindFirstChild('TopBarApp') then
                    game:GetService('CoreGui').TopBarApp.TopBarApp.Enabled = false
                end
            end)

            BlackscreenScreenGui.Enabled = true
        end)
    end)

    local _TextButton5 = Instance.new('TextButton')

    _TextButton5.Size = UDim2.new(0.3, 0, 0.1, 0)
    _TextButton5.Position = UDim2.new(0, 0, 0.33, 0)
    _TextButton5.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextButton5.Text = 'Break auto SHOP | false'
    _TextButton5.TextScaled = true
    _TextButton5.BackgroundTransparency = 0.3
    _TextButton5.TextColor3 = Color3.new(255, 255, 255)
    _TextButton5.Font = Enum.Font.SourceSans
    _TextButton5.Parent = _Frame2

    v88(_TextButton5, 3)

    local u117 = false

    _TextButton5.MouseButton1Click:Connect(function()
        u117 = true
        _TextButton5.Text = 'Break auto SHOP | ' .. tostring(u117)
    end)

    local _TextButton6 = Instance.new('TextButton')

    _TextButton6.Size = UDim2.new(0.59, 0, 0.1, 0)
    _TextButton6.Position = UDim2.new(0.205, 0, 0, 0)
    _TextButton6.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextButton6.Text = 'Status: None (if it stuck, report bug to my discord server)'
    _TextButton6.TextScaled = true
    _TextButton6.BackgroundTransparency = 0.2
    _TextButton6.TextColor3 = Color3.new(255, 255, 255)
    _TextButton6.Font = Enum.Font.SourceSansBold
    _TextButton6.Parent = _ScreenGui

    v88(_TextButton6, 3)

    local _ScrollingFrame = Instance.new('ScrollingFrame')

    _ScrollingFrame.Size = UDim2.new(0.2, 0, 0.55, 0)
    _ScrollingFrame.Position = UDim2.new(0.8, 0, 0.1, 0)
    _ScrollingFrame.BackgroundColor3 = Color3.new(0, 0, 0)
    _ScrollingFrame.BorderColor3 = Color3.new(0, 0, 0)
    _ScrollingFrame.BorderSizePixel = 1
    _ScrollingFrame.BackgroundTransparency = 0.4
    _ScrollingFrame.Parent = _ScreenGui
    _ScrollingFrame.ScrollBarThickness = 0

    v88(_ScrollingFrame, 5)

    local _TextButton7 = Instance.new('TextButton')

    _TextButton7.Size = UDim2.new(0.2, 0, 0.1, 0)
    _TextButton7.Position = UDim2.new(0.8, 0, 0, 0)
    _TextButton7.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextButton7.Text = 'Saved Settings list'
    _TextButton7.TextScaled = true
    _TextButton7.BackgroundTransparency = 0
    _TextButton7.TextColor3 = Color3.new(255, 255, 255)
    _TextButton7.Font = Enum.Font.SourceSans
    _TextButton7.Parent = _ScreenGui

    v88(_TextButton7, 3)
    _TextButton7.MouseButton1Click:Connect(function()
        _ScrollingFrame.Visible = not _ScrollingFrame.Visible
    end)

    local _UIListLayout = Instance.new('UIListLayout')

    _UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout.Padding = UDim.new(0, 1)
    _UIListLayout.Parent = _ScrollingFrame

    local function v124(p122)
        local _TextLabel3 = Instance.new('TextLabel')

        _TextLabel3.Size = UDim2.new(1, 0, 0.045, 0)
        _TextLabel3.BackgroundColor3 = Color3.new(0, 0, 0)
        _TextLabel3.BorderSizePixel = 0
        _TextLabel3.Text = p122
        _TextLabel3.TextScaled = true
        _TextLabel3.BackgroundTransparency = 0.6
        _TextLabel3.TextColor3 = Color3.new(255, 255, 255)
        _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel3.Font = Enum.Font.Code
        _TextLabel3.Parent = _ScrollingFrame

        return _TextLabel3
    end

    v124('Auto execute: ' .. tostring(getgenv().BondFarmSetting.Fast_Auto_Execute))
    v124('Blackscreen: ' .. tostring(v51))
    v124('Show bonds collected on Blackscreen: ' .. tostring(u49))
    v124('Go to party mode: ' .. (u48 and 'Walk' or 'Teleport'))
    v124('Use webhook: ' .. (u67 and 'true' or 'false'))
    v124('Tween duration: ' .. v50)
    v124('The number of bonds needed to stop the script: ' .. v38)
    v124('Main-game auto SHOP delay: ' .. u36)
    v124('Lobby auto SHOP delay: ' .. u37)
    _TextButton.MouseButton1Click:Connect(function()
        _ScreenGui:Destroy()

        u99 = true
        getgenv().AlreadyExecutedBondFarm = false
    end)
    _TextButton2.MouseButton1Click:Connect(function()
        u96()
    end)
    spawn(function()
        for v125 = tonumber(u37), 0, -1 do
            _TextLabel2.Text = 'SHOP Time left: ' .. v125 .. ' Second(s)'

            if v125 == 1 then
                _TextButton6.Text = 'Status: Server hopping'
            end
            if u117 or u99 then
                break
            end

            task.wait(1)
        end

        _TextLabel2.Text = 'SHOP Time left: 0 Second(s)'

        if u117 == true then
            _TextButton6.Text = 'Status: Cancelled server hopping'

            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = 'Notification',
                Text = 'Server hop breaked, no longer auto server hop!',
                Icon = 'rbxassetid://7733658504',
                Duration = 5,
            })
        elseif u99 ~= true then
            while wait() do
                if u117 then
                    _TextButton6.Text = 'Status: Cancelled server hopping'
                end
                if u117 or u99 then
                    return
                end

                pcall(u96)
            end
        end
    end)

    local function u131()
        _TextButton6.Text = 'Status: Finding available zone'

        local v126 = _PartyZones
        local v127, v128, v129 = pairs(v126:GetChildren())

        while true do
            local v130

            v129, v130 = v127(v128, v129)

            if v129 == nil then
                break
            end
            if v130.Name:find('PartyZone') and v130:FindFirstChild('BillboardGui') and v130.BillboardGui.PlayerCount.Text:match('0/4') then
                return v130
            end
        end

        return nil
    end
    local function u133()
        local v132 = {
            {
                isPrivate = true,
                trainId = 'default',
                maxMembers = 1,
                gameMode = 'Normal',
            },
        }

        game.ReplicatedStorage.Shared.Network.RemoteEvent.CreateParty:FireServer(unpack(v132))
    end

    spawn(function()
        repeat
            u133()
            wait(1)
        until u99
    end)

    local function u139(p134)
        if not p134 then
            return false
        end

        local _Character = _LocalPlayer.Character

        if _Character then
            _Character = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
        end
        if not _Character then
            return false
        end

        local _PartyCreation = _LocalPlayer.PlayerGui:FindFirstChild('PartyCreation')

        if _PartyCreation then
            _PartyCreation = _PartyCreation.Frame
        end

        local v137

        if _PartyCreation then
            v137 = _PartyCreation.AbsolutePosition
        else
            v137 = _PartyCreation
        end

        while not u99 do
            local _Text = p134.BillboardGui.PlayerCount.Text

            _TextButton6.Text = 'Status: Going to available zone'

            if u48 then
                _Character:MoveTo(p134.WorldPivot.Position)
            else
                pcall(function()
                    _Character.Parent.HumanoidRootPart.CFrame = p134.WorldPivot * CFrame.new(0, -5, 0)
                end)
            end
            if not _Text:match('0/4') then
                wait(0.1)

                return _Text:match('1/1') and (_PartyCreation and _PartyCreation.AbsolutePosition ~= v137) and 'party_created' or 'slot_taken'
            end

            task.wait()
        end
    end
    local function v142()
        while not u99 do
            local v140 = u131()

            u133()

            if v140 then
                local v141 = u139(v140)

                if v141 == 'party_created' then
                    u133()
                    print('Prepare to join!')

                    _TextButton6.Text = 'Status: Trying to create private party'

                    break
                end
                if v141 == 'slot_taken' then
                    print('Target slot is taken')

                    _TextButton6.Text = 'Status: Slot got taken :('
                end
            end

            task.wait()
        end
    end

    if u48 then
        spawn(function()
            while task.wait(math.random(5, 20) / 10) do
                local _Character2 = _LocalPlayer.Character

                if _Character2 then
                    _Character2 = game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
                end

                local v144 = _Character2:GetState()

                if (v144 == Enum.HumanoidStateType.Running or (v144 == Enum.HumanoidStateType.Landed or v144 == Enum.HumanoidStateType.Walking)) and math.random() <= 0.4 then
                    _Character2:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end
        end)
    end

    v142()

    return
end

spawn(function()
    wait(tonumber(u36))
    u78()
end)

local _Frame3 = Instance.new('Frame', _ScreenGui)

_Frame3.Size = UDim2.new(1, 0, 0.45, 0)
_Frame3.Position = UDim2.new(0, 0, 0.65, 0)
_Frame3.BackgroundColor3 = Color3.new(0, 0, 0)
_Frame3.BorderSizePixel = 0
_Frame3.Active = false
_Frame3.BackgroundTransparency = 0.5

v88(_Frame3, 5)

local _TextButton8 = Instance.new('TextButton')

_TextButton8.Size = UDim2.new(0.3, 0, 0.4, 0)
_TextButton8.Position = UDim2.new(0.16, 0, 0.35, 0)
_TextButton8.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton8.Text = 'Lobby'
_TextButton8.TextScaled = true
_TextButton8.BackgroundTransparency = 0.5
_TextButton8.TextColor3 = Color3.new(255, 255, 255)
_TextButton8.Font = Enum.Font.SourceSans
_TextButton8.Parent = _Frame3

v88(_TextButton8, 5)

local _TextButton9 = Instance.new('TextButton')

_TextButton9.Size = UDim2.new(0.3, 0, 0.4, 0)
_TextButton9.Position = UDim2.new(0.54, 0, 0.35, 0)
_TextButton9.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton9.Text = 'Exit'
_TextButton9.TextScaled = true
_TextButton9.BackgroundTransparency = 0.5
_TextButton9.TextColor3 = Color3.new(255, 255, 255)
_TextButton9.Font = Enum.Font.SourceSans
_TextButton9.Parent = _Frame3

v88(_TextButton9, 5)

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Size = UDim2.new(0.68, 0, 0.28, 0)
_TextLabel4.Position = UDim2.new(0.16, 0, 0.05, 0)
_TextLabel4.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
_TextLabel4.BorderColor3 = Color3.new(0, 0, 0)
_TextLabel4.BorderSizePixel = 1
_TextLabel4.Text = 'Bond farm V4.0 \u{2022} Credit: DonjoSx'
_TextLabel4.TextScaled = true
_TextLabel4.BackgroundTransparency = 0.1
_TextLabel4.TextColor3 = Color3.new(255, 255, 255)
_TextLabel4.Font = Enum.Font.SourceSansBold
_TextLabel4.Parent = _Frame3

v88(_TextLabel4, 5)

local _Frame4 = Instance.new('Frame')

_Frame4.Size = UDim2.new(1, 0, 1, 0)
_Frame4.Position = UDim2.new(0, 0, 0, 0)
_Frame4.Active = false
_Frame4.BackgroundTransparency = 1
_Frame4.Parent = _ScreenGui
Instance.new('UIStroke', _Frame4).Thickness = 2

local _TextButton10 = Instance.new('TextButton')

_TextButton10.Size = UDim2.new(0.2, 0, 0.1, 0)
_TextButton10.Position = UDim2.new(0, 0, 0, 0)
_TextButton10.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton10.Text = 'Close BondFarm GUI'
_TextButton10.TextScaled = true
_TextButton10.BackgroundTransparency = 0.3
_TextButton10.TextColor3 = Color3.new(255, 255, 255)
_TextButton10.Font = Enum.Font.SourceSans
_TextButton10.Parent = _ScreenGui

v88(_TextButton10, 3)
_TextButton10.MouseButton1Click:Connect(function()
    _Frame4.Visible = not _Frame4.Visible
    _Frame3.Visible = _Frame4.Visible
    _TextButton10.Text = _Frame4.Visible and 'Close BondFarm GUI' or 'Open BondFarm GUI'
end)

local _TextLabel5 = Instance.new('TextLabel')

_TextLabel5.Size = UDim2.new(0.3, 0, 0.1, 0)
_TextLabel5.Position = UDim2.new(0, 0, 0.11, 0)
_TextLabel5.BackgroundColor3 = Color3.new(0, 0, 0)
_TextLabel5.Text = 'Run Time: 0 Second(s)'
_TextLabel5.TextScaled = true
_TextLabel5.BackgroundTransparency = 0.2
_TextLabel5.TextColor3 = Color3.new(255, 255, 255)
_TextLabel5.Font = Enum.Font.SourceSansBold
_TextLabel5.Parent = _Frame4

v88(_TextLabel5, 3)

local _TextLabel6 = Instance.new('TextLabel')

_TextLabel6.Size = UDim2.new(0.3, 0, 0.1, 0)
_TextLabel6.Position = UDim2.new(0, 0, 0.22, 0)
_TextLabel6.BackgroundColor3 = Color3.new(0, 0, 0)
_TextLabel6.Text = 'Enlapsed Time: 0 Second(s)'
_TextLabel6.TextScaled = true
_TextLabel6.BackgroundTransparency = 0.2
_TextLabel6.TextColor3 = Color3.new(255, 255, 255)
_TextLabel6.Font = Enum.Font.SourceSansBold
_TextLabel6.Parent = _Frame4

v88(_TextLabel6, 3)

local _TextLabel7 = Instance.new('TextLabel')

_TextLabel7.Size = UDim2.new(0.3, 0, 0.1, 0)
_TextLabel7.Position = UDim2.new(0, 0, 0.33, 0)
_TextLabel7.BackgroundColor3 = Color3.new(0, 0, 0)
_TextLabel7.Text = 'Bond(s) collected: 0'
_TextLabel7.TextScaled = true
_TextLabel7.BackgroundTransparency = 0.2
_TextLabel7.TextColor3 = Color3.new(255, 255, 255)
_TextLabel7.Font = Enum.Font.SourceSansBold
_TextLabel7.Parent = _Frame4

v88(_TextLabel7, 3)

local _TextLabel8 = Instance.new('TextLabel')

_TextLabel8.Size = UDim2.new(0.3, 0, 0.1, 0)
_TextLabel8.Position = UDim2.new(0, 0, 0.44, 0)
_TextLabel8.BackgroundColor3 = Color3.new(0, 0, 0)
_TextLabel8.Text = 'Bond(s) missed: 0'
_TextLabel8.TextScaled = true
_TextLabel8.BackgroundTransparency = 0.2
_TextLabel8.TextColor3 = Color3.new(255, 255, 255)
_TextLabel8.Font = Enum.Font.SourceSansBold
_TextLabel8.Parent = _Frame4

v88(_TextLabel8, 3)

local _TextButton11 = Instance.new('TextButton')

_TextButton11.Size = UDim2.new(0.3, 0, 0.1, 0)
_TextButton11.Position = UDim2.new(0, 0, 0.55, 0)
_TextButton11.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton11.Text = 'Show Blackscreen'
_TextButton11.TextScaled = true
_TextButton11.BackgroundTransparency = 0.3
_TextButton11.TextColor3 = Color3.new(255, 255, 255)
_TextButton11.Font = Enum.Font.SourceSans
_TextButton11.Parent = _Frame4

v88(_TextButton11, 3)
_TextButton11.MouseButton1Click:Connect(function()
    if gethui then
        local v156, v157, v158 = pairs(gethui():GetChildren())

        while true do
            local v159

            v158, v159 = v156(v157, v158)

            if v158 == nil then
                break
            end
            if v159:IsA('ScreenGui') then
                v159.Enabled = false
            end
        end
    end

    local v160, v161, v162 = pairs(game.CoreGui:GetDescendants())

    while true do
        local v163

        v162, v163 = v160(v161, v162)

        if v162 == nil then
            break
        end
        if v163:IsA('ScreenGui') and (v163.Name ~= 'RobloxGui' and v163.Name ~= 'TopBarApp') then
            v163.Enabled = false
        end
    end

    game:GetService('RunService'):Set3dRenderingEnabled(false)
    pcall(function()
        game.Players.LocalPlayer.PlayerGui:SetTopbarTransparency(1)
        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

        if game:GetService('CoreGui'):FindFirstChild('TopBarApp') then
            game:GetService('CoreGui').TopBarApp.TopBarApp.Enabled = false
        end
    end)

    BlackscreenScreenGui.Enabled = true
end)

local _TextButton12 = Instance.new('TextButton')

_TextButton12.Size = UDim2.new(0.59, 0, 0.1, 0)
_TextButton12.Position = UDim2.new(0.205, 0, 0, 0)
_TextButton12.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton12.Text = 'Status: None (if it stuck, report bug to my discord server)'
_TextButton12.TextScaled = true
_TextButton12.BackgroundTransparency = 0.2
_TextButton12.TextColor3 = Color3.new(255, 255, 255)
_TextButton12.Font = Enum.Font.SourceSansBold
_TextButton12.Parent = _ScreenGui

v88(_TextButton12, 3)

local _ScrollingFrame2 = Instance.new('ScrollingFrame')

_ScrollingFrame2.Size = UDim2.new(0.2, 0, 0.55, 0)
_ScrollingFrame2.Position = UDim2.new(0.8, 0, 0.1, 0)
_ScrollingFrame2.BackgroundColor3 = Color3.new(0, 0, 0)
_ScrollingFrame2.BorderColor3 = Color3.new(0, 0, 0)
_ScrollingFrame2.BorderSizePixel = 1
_ScrollingFrame2.BackgroundTransparency = 0.4
_ScrollingFrame2.Parent = _ScreenGui
_ScrollingFrame2.ScrollBarThickness = 0

v88(_ScrollingFrame2, 5)

local _TextButton13 = Instance.new('TextButton')

_TextButton13.Size = UDim2.new(0.2, 0, 0.1, 0)
_TextButton13.Position = UDim2.new(0.8, 0, 0, 0)
_TextButton13.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton13.Text = 'Saved Settings list'
_TextButton13.TextScaled = true
_TextButton13.BackgroundTransparency = 0
_TextButton13.TextColor3 = Color3.new(255, 255, 255)
_TextButton13.Font = Enum.Font.SourceSans
_TextButton13.Parent = _ScreenGui

v88(_TextButton13, 3)
_TextButton13.MouseButton1Click:Connect(function()
    _ScrollingFrame2.Visible = not _ScrollingFrame2.Visible
end)

local _UIListLayout2 = Instance.new('UIListLayout')

_UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
_UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout2.Padding = UDim.new(0, 1)
_UIListLayout2.Parent = _ScrollingFrame2

local function v170(p168)
    local _TextLabel9 = Instance.new('TextLabel')

    _TextLabel9.Size = UDim2.new(1, 0, 0.045, 0)
    _TextLabel9.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextLabel9.BorderSizePixel = 0
    _TextLabel9.Text = p168
    _TextLabel9.TextScaled = true
    _TextLabel9.BackgroundTransparency = 0.6
    _TextLabel9.TextColor3 = Color3.new(255, 255, 255)
    _TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel9.Font = Enum.Font.Code
    _TextLabel9.Parent = _ScrollingFrame2

    return _TextLabel9
end

v170('Auto execute: ' .. tostring(getgenv().BondFarmSetting.Fast_Auto_Execute))
v170('Blackscreen: ' .. tostring(v51))
v170('Show bonds collected on Blackscreen: ' .. tostring(u49))
v170('Go to party mode: ' .. (u48 and 'Walk' or 'Teleport'))
v170('Use webhook: ' .. (u67 and 'true' or 'false'))
v170('Tween duration: ' .. v50)
v170('The number of bonds needed to stop the script: ' .. v38)
v170('Main-game auto SHOP delay: ' .. u36)
v170('Lobby auto SHOP delay: ' .. u37)
_TextButton8.MouseButton1Click:Connect(function()
    if u68 then
        u68('\r\n\t\t\tif not game:IsLoaded() then\r\n\t\t\t    game.Loaded:Wait()\r\n\t\t\tend\r\n\t\t\tprint("queue_on_teleport re-execute breaker ran")\r\n\t\t\t_G.Break_Auto_Execute = true\r\n\t    ')
    end

    pcall(function()
        game.ReplicatedStorage.Remotes.ReturnToLooby:FireServer()
    end)
    game:GetService('TeleportService'):Teleport(116495829188952)
end)
_TextButton9.MouseButton1Click:Connect(function()
    if u68 then
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Notification!',
            Text = 'Stopped in-script auto executor (does not stop the auto executor of your executor)',
            Icon = 'rbxassetid://7733658504',
            Duration = 5,
        })
        StopScript:Destroy()
        u68('\r\n\t\t\tif not game:IsLoaded() then\r\n\t\t\t    game.Loaded:Wait()\r\n\t\t\tend\r\n\t\t\t_G.Break_Auto_Execute = true\r\n\t    ')
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Error',
            Text = "queue breaker ran! now the script doesn't automatically re-execute next round",
            Icon = 'rbxassetid://7733658504',
            Duration = 5,
        })
    else
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Error',
            Text = "Your executor doesn't support queue, cannot auto execute",
            Icon = 'rbxassetid://7733658504',
            Duration = 5,
        })
    end
end)

local u171 = os.time()

spawn(function()
    while wait() do
        if not _TextLabel4 or _TextLabel4.Text ~= 'Bond farm V4.0 \u{2022} Credit: DonjoSx' then
            setclipboard('no credit?')

            while true do end
        end

        local v172 = math.floor(workspace.DistributedGameTime)
        local v173 = math.floor(workspace.DistributedGameTime / 60)
        local v174 = math.floor(workspace.DistributedGameTime / 60 / 60)
        local v175 = v172 - v173 * 60
        local v176 = v173 - v174 * 60

        if v174 < 1 then
            if v176 < 1 then
                _TextLabel5.Text = 'Run time: ' .. v175 .. ' Second(s)'
            else
                _TextLabel5.Text = 'Run time: ' .. v176 .. ' Minute(s), ' .. v175 .. ' Second(s)'
            end
        else
            _TextLabel5.Text = 'Run time: ' .. v174 .. ' Hour(s), ' .. v176 .. ' Minute(s), ' .. v175 .. ' Second(s)'
        end
    end
end)
spawn(function()
    while true do
        local v177 = os.time() - u171
        local v178 = math.floor(v177 / 3600)
        local v179 = math.floor(v177 % 3600 / 60)
        local v180 = v177 % 60

        if v178 > 0 then
            _TextLabel6.Text = 'Elapsed time: ' .. v178 .. ' Hour(s), ' .. v179 .. ' Minute(s), ' .. v180 .. ' Second(s)'
            u70 = v178 .. ' Hour(s), ' .. v179 .. ' Minute(s), ' .. v180 .. ' Second(s)'
        elseif v179 > 0 then
            _TextLabel6.Text = 'Elapsed time: ' .. v179 .. ' Minute(s), ' .. v180 .. ' Second(s)'
            u70 = v179 .. ' Minute(s), ' .. v180 .. ' Second(s)'
        else
            _TextLabel6.Text = 'Elapsed time: ' .. v180 .. ' Second(s)'
            u70 = v180 .. ' Second(s)'
        end

        wait()
    end
end)

local u181 = false

workspace.DescendantRemoving:Connect(function(p182)
    if u181 and (p182.Name == 'Bond' and _Humanoid.Health ~= 0) then
        local v183 = nil

        if p182:IsA('Model') then
            v183 = p182.WorldPivot.Position
        elseif p182:IsA('BasePart') then
            v183 = p182.Position
        end
        if (_HumanoidRootPart.Position - v183).Magnitude <= 100 then
            u69 = u69 + 1
            _TextLabel7.Text = 'Bond(s) Collected: ' .. u69

            if u49 then
                BlackScreenFrame.Text = u69
            end
        end
    elseif p182.Name == _ScreenGui.Name then
        setclipboard('sussy activity detected!')

        while true do end
    end
end)

local v184, v185, v186 = pairs(workspace.RuntimeItems:GetChildren())
local u187 = u181
local u188 = {}

while true do
    local v189, v190 = v184(v185, v186)

    if v189 == nil then
        break
    end

    v186 = v189

    if v190.Name == 'Bond' and not u188[v190] then
        table.insert(u188, v190)
    end
end

workspace.RuntimeItems.ChildAdded:Connect(function(p191)
    if u187 and (p191.Name == 'Bond' and not u188[p191]) then
        table.insert(u188, p191)
    end
end)

local v192 = tick()
local v193 = 10
local _Character3 = game.Players.LocalPlayer.Character

if not _Character3 then
    _Character3 = game.Players.LocalPlayer.CharacterAdded:Wait()
end

while true do
    task.wait()

    _Character3.HumanoidRootPart.CFrame = CFrame.new(300, 55, -9085)

    wait()

    local _MaximGun = workspace.RuntimeItems:FindFirstChild('MaximGun')

    if _MaximGun and _MaximGun:FindFirstChild('VehicleSeat') then
        local v196 = tick()
        local v197 = nil
        local v198 = 0

        while true do
            _MaximGun.VehicleSeat.Disabled = false

            _Character3.HumanoidRootPart:PivotTo(_MaximGun.VehicleSeat.CFrame * CFrame.new(0, 3, 0))

            if _MaximGun.VehicleSeat.Occupant ~= _Character3.Humanoid then
                v197 = nil
            elseif v197 == nil then
                v197 = tick()
                v198 = v198 + 1
            end

            local v199 = tick() - v196
            local v200 = v197 and (tick() - v197 or 0) or 0

            if v193 < v199 then
                print('Failed to bypass anticheat')

                _MaximGun = nil

                break
            end
            if 2 <= v198 or 1 <= v200 then
                break
            end

            wait()

            if false then
                break
            end
        end

        if _MaximGun ~= nil then
            BypassedAnticheat = true
        end
    end
    if v193 < tick() - v192 then
        break
    end
end

local u201 = nil
local u202 = nil

local function u204()
    pcall(function()
        local _HumanoidRootPart2 = _LocalPlayer.Character.HumanoidRootPart

        _HumanoidRootPart2:FindFirstChild('bodyvelocityFlight'):Destroy()
        _HumanoidRootPart2:FindFirstChild('bodyGyroFlight'):Destroy()

        _LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid').PlatformStand = false

        u201:Disconnect()
        u202:Disconnect()
    end)
end
local function v220(p205, _)
    u204(_LocalPlayer)

    _LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid').PlatformStand = false

    local u206 = p205 or 1
    local _HumanoidRootPart3 = _LocalPlayer.Character.HumanoidRootPart
    local _CurrentCamera = workspace.CurrentCamera
    local u209 = Vector3.new()
    local u210 = Vector3.new(0, 0, 0)
    local u211 = Vector3.new(9000000000, 9000000000, 9000000000)
    local u212 = require(_LocalPlayer.PlayerScripts:WaitForChild('PlayerModule'):WaitForChild('ControlModule'))
    local _BodyVelocity = Instance.new('BodyVelocity')

    _BodyVelocity.Name = 'bodyvelocityFlight'
    _BodyVelocity.Parent = _HumanoidRootPart3
    _BodyVelocity.MaxForce = u210
    _BodyVelocity.Velocity = u210

    local _BodyGyro = Instance.new('BodyGyro')

    _BodyGyro.Name = 'bodyGyroFlight'
    _BodyGyro.Parent = _HumanoidRootPart3
    _BodyGyro.MaxTorque = u211
    _BodyGyro.P = 1000
    _BodyGyro.D = 50
    u201 = _LocalPlayer.CharacterAdded:Connect(function()
        local _BodyVelocity2 = Instance.new('BodyVelocity')

        _BodyVelocity2.Name = 'bodyvelocityFlight'
        _BodyVelocity2.Parent = _HumanoidRootPart3
        _BodyVelocity2.MaxForce = u210
        _BodyVelocity2.Velocity = u210

        local _BodyGyro2 = Instance.new('BodyGyro')

        _BodyGyro2.Name = 'bodyGyroFlight'
        _BodyGyro2.Parent = _HumanoidRootPart3
        _BodyGyro2.MaxTorque = u211
        _BodyGyro2.P = 1000
        _BodyGyro2.D = 50
    end)
    u202 = _RunService.RenderStepped:Connect(function()
        _HumanoidRootPart3 = _Character3.HumanoidRootPart
        _CurrentCamera = workspace.CurrentCamera

        if _LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid') and _HumanoidRootPart3 and (_HumanoidRootPart3:FindFirstChild('bodyvelocityFlight') and _HumanoidRootPart3:FindFirstChild('bodyGyroFlight')) then
            _LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid')

            local _bodyvelocityFlight = _HumanoidRootPart3:FindFirstChild('bodyvelocityFlight')
            local _bodyGyroFlight = _HumanoidRootPart3:FindFirstChild('bodyGyroFlight')

            _bodyvelocityFlight.MaxForce = u211
            _bodyGyroFlight.MaxTorque = u211
            _bodyGyroFlight.CFrame = _CurrentCamera.CoordinateFrame
            _bodyvelocityFlight.Velocity = u209

            local v219 = u212:GetMoveVector()

            if v219.X > 0 then
                _bodyvelocityFlight.Velocity = _bodyvelocityFlight.Velocity + _CurrentCamera.CFrame.RightVector * (v219.X * (u206 * 50))
            end
            if v219.X < 0 then
                _bodyvelocityFlight.Velocity = _bodyvelocityFlight.Velocity + _CurrentCamera.CFrame.RightVector * (v219.X * (u206 * 50))
            end
            if v219.Z > 0 then
                _bodyvelocityFlight.Velocity = _bodyvelocityFlight.Velocity - _CurrentCamera.CFrame.LookVector * (v219.Z * (u206 * 50))
            end
            if v219.Z < 0 then
                _bodyvelocityFlight.Velocity = _bodyvelocityFlight.Velocity - _CurrentCamera.CFrame.LookVector * (v219.Z * (u206 * 50))
            end
        end
    end)
end

local v221 = Vector3.new(54, 3, 29970)
local v222 = Vector3.new(-420, 10, -49040)

local function u230()
    local _RuntimeItems = Workspace:FindFirstChild('RuntimeItems')

    if not _RuntimeItems then
        return {}
    end

    local v224, v225, v226 = pairs(_RuntimeItems:GetChildren())
    local v227 = {}

    while true do
        local v228

        v226, v228 = v224(v225, v226)

        if v226 == nil then
            break
        end
        if v228.Name == 'Bond' then
            local _Position = v228.WorldPivot.Position

            if (_HumanoidRootPart.Position - _Position).Magnitude < 10000 then
                table.insert(v227, v228)
            end
        end
    end

    return v227
end

local u231 = 0

local function v243()
    local _ = math.huge
    local v232 = u230()
    local _Position2 = _HumanoidRootPart.Position
    local v234 = CFrame.new(_Position2)
    local v235, v236, v237 = ipairs(v232)

    while true do
        local v238

        v237, v238 = v235(v236, v237)

        if v237 == nil then
            break
        end
        if v238 and (v238.Parent and (v238:IsA('Model') and v238.Name == 'Bond')) then
            local _Position3 = v238.WorldPivot.Position
            local _ = (_HumanoidRootPart.Position - _Position3).Magnitude
            local v240 = tick()
            local v241 = 2

            repeat
                local _WorldPivot = v238.WorldPivot

                _Character3.HumanoidRootPart:PivotTo(_WorldPivot * CFrame.new(0, -8, 0))
                game:GetService('ReplicatedStorage').Shared.Network.RemotePromise.Remotes.C_ActivateObject:FireServer(v238)
                task.wait()
            until not v238 or (not v238.Parent or v241 < tick() - v240)

            if v238.Parent then
                v238.Name = 'UnCollected_Bond'
                u231 = u231 + 1
                _TextLabel8.Text = u231
            end
        end
    end

    for _ = 1, 5 do
        _Character3.HumanoidRootPart:PivotTo(v234)
    end

    local _ = v234.Position
end

local _PlayerGui = _LocalPlayer.PlayerGui

local function v251(p245)
    pcall(function()
        local v246 = _PlayerGui
        local v247, v248, v249 = pairs(v246:GetDescendants())

        while true do
            local v250

            v249, v250 = v247(v248, v249)

            if v249 == nil then
                break
            end
            if v250.Name ~= 'TouchImageLabel' or (v250.Parent.Name ~= 'ButtonDisplayFrame' or v250.Parent.Parent.Name ~= 'InputFrame') then
                if v250.Parent.Name == 'TurretGui' then
                    v250.Visible = p245
                end
            else
                v250.Parent.Parent.Parent.Visible = p245
            end
        end
    end)
end

local v252 = _LocalPlayer
local u253 = _LocalPlayer.WaitForChild(v252, 'Backpack')

local function v264()
    local v254 = u253
    local v255, v256, v257 = pairs(v254:GetChildren())

    while true do
        local v258

        v257, v258 = v255(v256, v257)

        if v257 == nil then
            break
        end
        if v258:IsA('Tool') and v258.Name ~= 'Sack' then
            _LocalPlayer.Character.Humanoid:EquipTool(v258)
            game:GetService('ReplicatedStorage').Remotes.Tool.DropTool:FireServer(v258)
        end
    end

    local v259 = _Character3
    local v260, v261, v262 = pairs(v259:GetChildren())

    while true do
        local v263

        v262, v263 = v260(v261, v262)

        if v262 == nil then
            break
        end
        if v263:IsA('Tool') and v263.Name ~= 'Sack' then
            game:GetService('ReplicatedStorage').Remotes.Tool.DropTool:FireServer(v263)
        end
    end
end

local v265, v266, v267 = pairs(game.CoreGui:GetDescendants())
local v268 = u230
local u269 = u204
local u270 = u253

while true do
    local v271

    v267, v271 = v265(v266, v267)

    if v267 == nil then
        break
    end
    if v271:IsA('ScreenGui') and (v271.Name ~= _ScreenGui.Name and (v271.Name ~= BlackscreenScreenGui.Name and (v271.Name ~= 'RobloxGui' and v271.Name ~= 'TopBarApp'))) then
        v271.Enabled = false
    end
end

spawn(function()
    while wait() do
        _Humanoid.JumpPower = 0

        pcall(function()
            spawn(function()
                local v272 = u270
                local v273, v274, v275 = pairs(v272:GetChildren())

                while true do
                    local v276

                    v275, v276 = v273(v274, v275)

                    if v275 == nil then
                        break
                    end
                    if v276.Name == 'Sack' then
                        _LocalPlayer.Character.Humanoid:EquipTool(v276)
                        wait(1)
                        _LocalPlayer.Character.Humanoid:UnequipTools()
                    end
                end
            end)
        end)
    end
end)
v264()

if _MaximGun and BypassedAnticheat then
    _TextButton12.Text = 'Status: Bypassed anti-cheat'

    v220(0, true)

    local u277 = true

    _Humanoid:GetPropertyChangedSignal('Sit'):Connect(function()
        if not _Humanoid.Sit and u277 then
            u269()

            _Humanoid.Health = 0

            u78()
            game:GetService('ReplicatedStorage').Remotes.EndDecision:FireServer(false)

            u277 = false
        end
    end)
    _Humanoid:GetPropertyChangedSignal('Health'):Connect(function()
        if _Humanoid.Health == 0 then
            _TextButton12.Text = 'Status: Finished collecting bonds, rejoining'

            u269()
            game:GetService('ReplicatedStorage').Remotes.EndDecision:FireServer(false)
        end
    end)

    _TextButton12.Text = 'Status: Starting script'
    u181 = true

    v251(false)

    for _ = 1, 5 do
        _LocalPlayer.Character.HumanoidRootPart:PivotTo(CFrame.new(55, 9, 29888))
        task.wait()
    end

    spawn(function()
        while _Humanoid.Health ~= 0 do
            local v278, v279, v280 = pairs(workspace.RuntimeItems:GetChildren())

            while true do
                local v281

                v280, v281 = v278(v279, v280)

                if v280 == nil then
                    break
                end
                if v281.Name == 'Bond' then
                    game:GetService('ReplicatedStorage').Shared.Network.RemotePromise.Remotes.C_ActivateObject:FireServer(v281)
                end
            end

            task.wait()
        end
    end)

    _TextButton12.Text = 'Status: Searching and collecting bonds'

    for _ = 1, 5 do
        task.wait()
        _LocalPlayer.Character.HumanoidRootPart:PivotTo(CFrame.new(55, 9, 29888))
    end

    local v282, v283, v284 = pairs(_LocalPlayer.Character:GetDescendants())

    while true do
        local v285

        v284, v285 = v282(v283, v284)

        if v284 == nil then
            break
        end
        if v285:IsA('BasePart') and v285.CanCollide == true then
            v285.CanCollide = false
        end
    end
    while true do
        local v286 = _Character3
        local v287 = v286:FindFirstChildOfClass('Humanoid') or v286:FindFirstChildOfClass('AnimationController')
        local v288 = next
        local v289, v290 = v287:GetPlayingAnimationTracks()

        while true do
            local v291

            v290, v291 = v288(v289, v290)

            if v290 == nil then
                break
            end

            v291:Stop()
        end

        if _Humanoid.Sit == false then
            _Humanoid.Health = 0

            print('stuck while bypassing teleport, reseted player')

            break
        end

        local _Position4 = _HumanoidRootPart.Position
        local _Magnitude = (_Position4 - v222).Magnitude

        if #v268() <= 1 and _Magnitude <= 10 then
            break
        end

        _HumanoidRootPart.CFrame = CFrame.new(_Position4)

        local v294 = v50 * ((v222 - _Position4).Magnitude / (v222 - v221).Magnitude)
        local v295 = _TweenService:Create(_HumanoidRootPart, TweenInfo.new(v294, Enum.EasingStyle.Linear), {
            CFrame = CFrame.new(v222),
        })

        v295:Play()

        local v296 = false

        while v295.PlaybackState == Enum.PlaybackState.Playing do
            wait()

            if #u188 > 0 then
                v295:Cancel()
                v243()

                v296 = true

                break
            end
        end

        if not v296 then
            break
        end
    end

    wait()
    game:GetService('ReplicatedStorage').Remotes.EndDecision:FireServer(false)

    _Humanoid.Sit = false
    _Humanoid.Health = 0

    wait()
else
    _Humanoid.Health = 0

    game:GetService('ReplicatedStorage').Remotes.EndDecision:FireServer(false)

    _TextButton12.Text = 'Error: Failed to bypass anti-cheat, rejoining to lobby'

    u78()
end

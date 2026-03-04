
local _BidoSkinsV12 = loadstring(game:HttpGet('https://pastebin.com/raw/vff1bQ9F'))().CreateLib('Bido Skins V1.2', 'BloodTheme')
local _Main = _BidoSkinsV12:NewTab('Main'):NewSection('Main')

_Main:NewButton('Universal Fly', 'make you fly', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/gaz0U0XX'))()
end)
_Main:NewButton('Universal Hitbox', 'Kill ppl easy', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Vcsk/RobloxScripts/main/HitboxExpander.lua'))()
end)
_Main:NewButton('Fly Gui V3', 'make you fly', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/BidoSkinsYT/BidoSkinsYT/main/Fly%20Gui%20V3'))()
end)
_Main:NewButton('Hitbox', 'kill ppl easy', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/BidoSkinsYT/BidoSkinsYT/main/Hitbox%20script'))()
end)
_Main:NewButton('Anti-Fling', 'Cant get flinged again', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/BidoSkinsYT/BidoSkinsYT/main/Anti%20fling'))()
end)
_Main:NewButton('Anti lag chat', 'no any lag chat again', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AnthonyIsntHere/anthonysrepository/main/scripts/AntiChatLag.lua'))()
end)
_Main:NewButton('Rejoin button when disconnected', 'join your server if disconnected', function()
    gui = game.CoreGui.RobloxPromptGui.promptOverlay:WaitForChild('ErrorPrompt')
    gui.Size = UDim2.new(0, 400, 0, 230)
    leave = gui.MessageArea.ErrorFrame.ButtonArea.LeaveButton
    gui.MessageArea.MessageAreaPadding.PaddingTop = UDim.new(0, -20)
    gui.MessageArea.ErrorFrame.ErrorFrameLayout.Padding = UDim.new(0, 5)
    gui.MessageArea.ErrorFrame.ButtonArea.ButtonLayout.CellPadding = UDim2.new(0, 0, 0, 5)
    rejoin = leave:Clone()
    rejoin.Parent = leave.Parent
    rejoin.ButtonText.Text = 'Rejoin'
    Players = game:GetService('Players')
    TeleportService = game:GetService('TeleportService')

    rejoin.MouseButton1Up:Connect(function()
        if #Players:GetPlayers() > 1 then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, Players.LocalPlayer)
        else
            TeleportService:Teleport(game.PlaceId, Players.LocalPlayer)
        end
    end)
end)
_BidoSkinsV12:NewTab('Hubs'):NewSection('Hubs'):NewButton('Vhub V1.41', 'Hub has Scripts', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/V31nc/2642/Created/VHub'))()
end)

local _FeScripts = _BidoSkinsV12:NewTab('Fe Scripts'):NewSection('Fe Scripts')

_FeScripts:NewButton('Fe Freeze', 'Freeze yourself', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/creepstu/fuzzy-octo-giggle/main/Source'))()
end)
_FeScripts:NewButton('Fe Oribit Tools', 'oribit tools', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe./main/Tool'))()
end)
_FeScripts:NewButton('Fe chat translater hub', 'translate chat', function()
    pcall(function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PivotEngine/cool_scripts/main/Pedro.exe', true))()
    end)
end)
_FeScripts:NewButton('Fe Free Emotes Gui', 'free emotes', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/eCpipCTH'))()
end)
_FeScripts:NewButton('Fe Invisible Tools', 'gives you Invisible tools', function()
    loadstring(game:HttpGet('https://pastefy.ga/VYIAk3o1/raw', true))()
end)
_FeScripts:NewButton('Fe Btools V3', 'move your chapter like wall', function()
    local _Players = game:GetService('Players')
    local _RunService = game:GetService('RunService')
    local _LocalPlayer = _Players.LocalPlayer

    if not getgenv().Network then
        getgenv().Network = {
            BaseParts = {},
            FakeConnections = {},
            Connections = {},
            Output = {
                Enabled = true,
                Prefix = '[NETWORK] ',
                Send = function(p7, p8, p9)
                    if typeof(p7) ~= 'function' or p7 ~= print and (p7 ~= warn and p7 ~= error) or (typeof(p8) ~= 'string' or typeof(p9) ~= 'nil' and typeof(p9) ~= 'boolean') then
                        if Network.Output.Enabled == true then
                            error(Network.Output.Prefix .. 'Output Send Error : Invalid syntax.')
                        end
                    elseif Network.Output.Enabled == true or p9 == true then
                        p7(Network.Output.Prefix .. p8)
                    end
                end,
            },
            CharacterRelative = false,
        }

        Network.Output.Send(print, ': Loading.')

        Network.Velocity = Vector3.new(14.46262424, 14.46262424, 14.46262424)

        function Network.RetainPart(p10, p11)
            local v12 = assert
            local v13 = typeof(p10) == 'Instance' and p10:IsA('BasePart')

            if v13 then
                v13 = p10:IsDescendantOf(workspace)
            end

            v12(v13, Network.Output.Prefix .. 'RetainPart Error : Invalid syntax: Arg1 (Part) must be a BasePart which is a descendant of workspace.')
            assert(typeof(p11) == 'boolean' or typeof(p11) == 'nil', Network.Output.Prefix .. 'RetainPart Error : Invalid syntax: Arg2 (ReturnFakePart) must be a boolean or nil.')

            if table.find(Network.BaseParts, p10) then
                Network.Output.Send(warn, 'RetainPart Warning : PartOwnership not applied to BasePart ' .. p10:GetFullName() .. ', as it already active.')

                return false
            end
            if Network.CharacterRelative == true then
                local _Character = _LocalPlayer.Character

                if not (_Character and _Character.PrimaryPart) then
                    Network.Output.Send(warn, 'RetainPart Warning : PartOwnership not applied to BasePart ' .. p10:GetFullName() .. ", as the LocalPlayer Character's PrimaryPart does not exist.")

                    return false
                end
                if (_Character.PrimaryPart.Position - p10.Position).Magnitude > 1000 then
                    Network.Output.Send(warn, 'RetainPart Warning : PartOwnership not applied to BasePart ' .. p10:GetFullName() .. ', as it is more than ' .. gethiddenproperty(_LocalPlayer, 'MaximumSimulationRadius') .. ' studs away.')

                    return false
                end
            end

            table.insert(Network.BaseParts, p10)

            p10.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)

            Network.Output.Send(print, 'PartOwnership Output : PartOwnership applied to BasePart ' .. p10:GetFullName() .. '.')

            if p11 == true then
                return FakePart
            end
        end
        function Network.RemovePart(p15)
            local v16 = assert
            local v17

            if typeof(p15) ~= 'Instance' then
                v17 = false
            else
                v17 = p15:IsA('BasePart')
            end

            v16(v17, Network.Output.Prefix .. 'RemovePart Error : Invalid syntax: Arg1 (Part) must be a BasePart.')

            local v18 = table.find(Network.BaseParts, p15)

            if v18 then
                table.remove(Network.BaseParts, v18)
                Network.Output.Send(print, 'RemovePart Output: PartOwnership removed from BasePart ' .. p15:GetFullName() .. '.')
            else
                Network.Output.Send(warn, 'RemovePart Warning : BasePart ' .. p15:GetFullName() .. ' not found in BaseParts table.')
            end
        end

        Network.SuperStepper = Instance.new('BindableEvent')

        local v19, v20, v21 = pairs({
            _RunService.Stepped,
            _RunService.Heartbeat,
        })

        while true do
            local v22

            v21, v22 = v19(v20, v21)

            if v21 == nil then
                break
            end

            v22:Connect(function()
                return Network.SuperStepper:Fire(Network.SuperStepper, tick())
            end)
        end

        Network.PartOwnership = {}
        Network.PartOwnership.PreMethodSettings = {}
        Network.PartOwnership.Enabled = false
        Network.PartOwnership.Enable = coroutine.create(function()
            if Network.PartOwnership.Enabled ~= false then
                Network.Output.Send(warn, 'PartOwnership Output : PartOwnership already enabled.')
            else
                Network.PartOwnership.Enabled = true
                Network.PartOwnership.PreMethodSettings.ReplicationFocus = _LocalPlayer.ReplicationFocus
                _LocalPlayer.ReplicationFocus = workspace
                Network.PartOwnership.PreMethodSettings.SimulationRadius = gethiddenproperty(_LocalPlayer, 'SimulationRadius')
                Network.PartOwnership.Connection = Network.SuperStepper.Event:Connect(function()
                    sethiddenproperty(_LocalPlayer, 'SimulationRadius', 1 / 0)

                    local v23, v24, v25 = pairs(Network.BaseParts)

                    while true do
                        local u26

                        v25, u26 = v23(v24, v25)

                        if v25 == nil then
                            break
                        end

                        coroutine.wrap(function()
                            if u26:IsDescendantOf(workspace) then
                                if Network.CharacterRelative == true then
                                    local _Character2 = _LocalPlayer.Character

                                    if _Character2 and _Character2.PrimaryPart then
                                        if (_Character2.PrimaryPart.Position - u26.Position).Magnitude > 1000 then
                                            local v28 = u26

                                            Network.Output.Send(warn, 'PartOwnership Warning : PartOwnership not applied to BasePart ' .. v28:GetFullName() .. ', as it is more than ' .. gethiddenproperty(_LocalPlayer, 'MaximumSimulationRadius') .. ' studs away.')

                                            Lost = true

                                            Network.RemovePart(u26)
                                        end
                                    else
                                        local v29 = u26

                                        Network.Output.Send(warn, 'PartOwnership Warning : PartOwnership not applied to BasePart ' .. v29:GetFullName() .. ", as the LocalPlayer Character's PrimaryPart does not exist.")
                                    end
                                end

                                u26.Velocity = Network.Velocity + Vector3.new(0, math.cos(tick() * 10) / 100, 0)
                            else
                                Network.RemovePart(u26)
                            end
                        end)()
                    end
                end)

                Network.Output.Send(print, 'PartOwnership Output : PartOwnership enabled.')
            end
        end)
        Network.PartOwnership.Disable = coroutine.create(function()
            if Network.PartOwnership.Connection then
                Network.PartOwnership.Connection:Disconnect()

                _LocalPlayer.ReplicationFocus = Network.PartOwnership.PreMethodSettings.ReplicationFocus

                sethiddenproperty(_LocalPlayer, 'SimulationRadius', Network.PartOwnership.PreMethodSettings.SimulationRadius)

                Network.PartOwnership.PreMethodSettings = {}

                local v30, v31, v32 = pairs(Network.BaseParts)

                while true do
                    local v33

                    v32, v33 = v30(v31, v32)

                    if v32 == nil then
                        break
                    end

                    Network.RemovePart(v33)
                end

                Network.PartOwnership.Enabled = false

                Network.Output.Send(print, 'PartOwnership Output : PartOwnership disabled.')
            else
                Network.Output.Send(warn, 'PartOwnership Output : PartOwnership already disabled.')
            end
        end)

        Network.Output.Send(print, ': Loaded.')
    end

    coroutine.resume(Network.PartOwnership.Enable)

    player = game:GetService('Players').LocalPlayer
    Gui = player.PlayerGui
    Backpack = player.Backpack
    Mouse = player:GetMouse()
    Parts_Folder = Instance.new('Folder', workspace)

    local v34, v35, v36 = pairs(player.Character:GetChildren())

    while true do
        local v37

        v36, v37 = v34(v35, v36)

        if v36 == nil then
            break
        end
        if v37:IsA('Accessory') then
            local _Part = Instance.new('Part', Parts_Folder)

            _Part.Name = v37.Name
            _Part.Anchored = true
            _Part.Size = v37.Handle.Size
            _Part.Position = player.Character.Head.Position + Vector3.new(math.random(-5, 5), math.random(-1, 1), math.random(-5, 5))

            _Part:SetAttribute('Moveable', true)

            _Part.Material = Enum.Material.SmoothPlastic
            _Part.CanCollide = false
            _Part.Color = Color3.new(1, 0, 0)
        end
    end

    Move_Tool = Instance.new('Tool', Backpack)
    Rotate_Tool = Instance.new('Tool', Backpack)
    MHandle = Instance.new('Part', Move_Tool)
    RHandle = Instance.new('Part', Rotate_Tool)
    Mgrabs = Instance.new('Handles', Gui)
    Rgrabs = Instance.new('ArcHandles', Gui)
    Outline = Instance.new('Highlight')
    Move_Tool.Name = 'Move'
    Move_Tool.CanBeDropped = false
    Rotate_Tool.Name = 'Rotate'
    Rotate_Tool.CanBeDropped = false
    MHandle.Name = 'Handle'
    MHandle.Transparency = 1
    RHandle.Name = 'Handle'
    RHandle.Transparency = 1
    Mgrabs.Visible = false
    Mgrabs.Color3 = Color3.fromRGB(248, 236, 0)
    Mgrabs.Style = 'Movement'
    Rgrabs.Visible = false
    Outline.FillTransparency = 1
    Outline.OutlineTransparency = 0
    Active_Part = nil

    Move_Tool.Equipped:Connect(function()
        if Active_Part ~= nil then
            Mgrabs.Visible = true
            Mgrabs.Adornee = Active_Part
        end
    end)
    Move_Tool.Unequipped:Connect(function()
        Mgrabs.Visible = false
        Mgrabs.Adornee = nil
    end)
    Move_Tool.Activated:Connect(function()
        if Mouse.Target:GetAttribute('Moveable') then
            Active_Part = Mouse.Target
            Mgrabs.Visible = true
            Mgrabs.Adornee = Active_Part
            Outline.Parent = Active_Part
        end
    end)
    Rotate_Tool.Equipped:Connect(function()
        if Active_Part ~= nil then
            Rgrabs.Visible = true
            Rgrabs.Adornee = Active_Part
        end
    end)
    Rotate_Tool.Unequipped:Connect(function()
        Rgrabs.Visible = false
        Rgrabs.Adornee = nil
    end)
    Rotate_Tool.Activated:Connect(function()
        if Mouse.Target:GetAttribute('Moveable') then
            Active_Part = Mouse.Target
            Rgrabs.Visible = true
            Rgrabs.Adornee = Active_Part
            Outline.Parent = Active_Part
        end
    end)

    MOGCFrame = CFrame.new()

    Mgrabs.MouseButton1Down:Connect(function()
        MOGCFrame = Active_Part.CFrame
    end)
    Mgrabs.MouseDrag:Connect(function(p39, p40)
        if p39 == Enum.NormalId.Front then
            Active_Part.CFrame = MOGCFrame + MOGCFrame.LookVector * p40
        end
        if p39 == Enum.NormalId.Back then
            Active_Part.CFrame = MOGCFrame + MOGCFrame.LookVector * -p40
        end
        if p39 == Enum.NormalId.Top then
            Active_Part.CFrame = MOGCFrame + MOGCFrame.UpVector * p40
        end
        if p39 == Enum.NormalId.Bottom then
            Active_Part.CFrame = MOGCFrame + MOGCFrame.UpVector * -p40
        end
        if p39 == Enum.NormalId.Left then
            Active_Part.CFrame = MOGCFrame + MOGCFrame.RightVector * -p40
        end
        if p39 == Enum.NormalId.Right then
            Active_Part.CFrame = MOGCFrame + MOGCFrame.RightVector * p40
        end
    end)

    ROGCFrame = CFrame.new()

    Rgrabs.MouseButton1Down:Connect(function()
        ROGCFrame = Active_Part.CFrame
    end)
    Rgrabs.MouseDrag:Connect(function(p41, p42)
        if p41 == Enum.Axis.Y then
            Active_Part.CFrame = ROGCFrame * CFrame.Angles(0, p42, 0)
        end
        if p41 == Enum.Axis.X then
            Active_Part.CFrame = ROGCFrame * CFrame.Angles(p42, 0, 0)
        end
        if p41 == Enum.Axis.Z then
            Active_Part.CFrame = ROGCFrame * CFrame.Angles(0, 0, p42)
        end
    end)
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'FE BTools V3 Loaded',
        Text = 'Made by rouxhaver',
        Icon = 'rbxassetid://12561999923',
    })
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'Network Credit:',
        Text = 'thanks to 4eyes for network stuff',
        Icon = 'rbxassetid://12562053596',
    })

    HRP = player.Character.HumanoidRootPart

    local v43, v44, v45 = pairs(Parts_Folder:GetChildren())

    while true do
        local u46

        v45, u46 = v43(v44, v45)

        if v45 == nil then
            break
        end

        local _Handle = player.Character[u46.Name].Handle

        _Handle.AccessoryWeld:Destroy()
        Network.RetainPart(_Handle)

        local u48 = false

        coroutine.wrap(function()
            while task.wait() and u48 ~= true do
                _Handle.CFrame = u46.CFrame
            end
        end)()

        local v49 = _Handle

        _Handle.FindFirstChildWhichIsA(v49, 'SpecialMesh'):Destroy()
    end

    player.Character.Humanoid:GetPropertyChangedSignal('Health'):Connect(function()
        Parts_Folder:Destroy()
    end)
end)
_FeScripts:NewButton('Fe Oribit Player gui', 'oribit players', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe./main/Orbit%20GUI'))()
end)
_FeScripts:NewButton('Fe pose', 'Wear hats poses', function()
    loadstring(game:HttpGet('https://pastefy.ga/KdzVDQFp/raw', true))()
end)
_FeScripts:NewButton('Fe Chat lag', 'lag chat', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AnthonyIsntHere/anthonysrepository/main/scripts/ChatLag.lua'))()
end)
_FeScripts:NewButton('Fe UNANDCHORED GUI', 'unanchored parts', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/BidoSkinsYT/BidoSkinsYT/main/FE%20UNANDCHORED%20GUI'))()
end)
_FeScripts:NewButton('Fe Annoy Gui', 'Annoying player', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/ZME5dX7w'))()
end)
_FeScripts:NewButton('Fe Chat Art', 'chating with art', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/omegachadgaming/mongus/main/main.lua', true))()
end)

local _Gui = _BidoSkinsV12:NewTab('Gui'):NewSection('Gui')

_Gui:NewButton('RTX GUI V4.5', 'Rtx', function()
    loadstring(game:HttpGet('https://pastefy.ga/xXkUxA0P/raw', true))()
end)
_Gui:NewButton('Searcher scripts Gui', 'Search scripts', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/ScriptSearcher'))()
end)
_Gui:NewButton('Fling Gui r6 and r15', 'Fling players', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/Ud1cg5pR'))()
end)
_Gui:NewButton('Kidnap Gui', 'Kidnap players', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe./main/Kidnap%20again'))()
end)
_Gui:NewButton('lag chat Gui', 'lag chat player when open the chat', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/BidoSkinsYT/BidoSkinsYT/main/Fe%20lag%20chat%20Gui'))()
end)

local _FeScriptsFling = _BidoSkinsV12:NewTab('Fe Scripts Fling'):NewSection('Fe Scripts Fling')

_FeScriptsFling:NewButton('Fe Animation man need hats', 'Fling', function()
    loadstring(game:HttpGet('https://pastefy.ga/YRnMdd5V/raw', true))()
end)
_FeScriptsFling:NewButton('Fe Fling with no collision', 'Fling Players', function()
    loadstring(game:HttpGet('https://gist.githubusercontent.com/1BlueCat/544f7efbe88235666b5b7add65b7344d/raw/f20804bb85542dcc3bc938982e1f05b7ff05cded/FE%2520Hat%2520Fling'))()
end)
_FeScriptsFling:NewButton('Fe Sakura Blade need hats', 'Fling', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/zsvqh0VE'))()
end)
_FeScriptsFling:NewButton('Fe punish tool', 'Fling Players', function()
    loadstring(game:HttpGet('https://pastefy.ga/GvnHVjT5/raw', true))()
end)
_FeScriptsFling:NewButton('Fe surfboard need hats', 'Fling', function()
    loadstring(game:HttpGet('https://gist.githubusercontent.com/MoonDevRed/328253b738041e0503dd581ac108b705/raw/1d593587f8e2a895275e37530eb499920b2f2902/Fe%2520Surfboard%2520By%2520Red%2520Moon'))()
end)

local _Admin = _BidoSkinsV12:NewTab('Admin'):NewSection('Admin')

_Admin:NewButton('Infinite Yield', 'Admin commands', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)
_Admin:NewButton("ANARKY's Admin V3", 'Admin commands', function()
    loadstring(game:HttpGet('https://pastefy.ga/Wg1ZZG0T/raw', true))()
end)
_Admin:NewButton('Nameless Admin', 'Admin commands', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source'))()
end)
_Admin:NewButton('IV Admin', 'Admin commands', function()
    loadstring("loadstring(game:HttpGet(('https://pastefy.ga/f3rRCbGz/raw'),true))()\n")()
end)
_Admin:NewButton('Admin script', 'Admin commands', function()
    loadstring("loadstring(game:HttpGet(('https://pastefy.ga/fGYa4i7t/raw'),true))()\n")()
end)

local _Games = _BidoSkinsV12:NewTab('Games')

_Games:NewSection('Games')
_Games:NewSection('Brookhaven'):NewButton('Brookhaven', 'has scripts', function()
    loadstring(game:HttpGet('https://icehub.cf/IceHubLoader'))()
end)
_Games:NewSection('Fencing'):NewButton('Fencing', 'has scripts', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/hwNz1yVW'))()
end)

local _Lumbertycoon2 = _Games:NewSection('Lumber tycoon 2')

_Lumbertycoon2:NewButton('Lumber tycoon TOADS Hub', 'has scripts', function()
    loadstring(game:HttpGet('https://bit.ly/3x90l99'))('TOADS')
end)
_Lumbertycoon2:NewButton('Lumber tycoon Butter Hub', 'has scripts', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Butterisgood/butter-hub/main/butters%20recode-obfuscated.lua'))('Apple is cute')
end)
_Lumbertycoon2:NewButton('Lumber tycoon fe Kill players need vehicle 400$', 'kill players', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GreyCaat/LT2KillPlayers/main/LT2KillPlayers.lua', true))()
end)
_Games:NewSection('Build a boat for Treasure'):NewButton('Build a boat for Treasure', 'has scripts', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/XRoLLu/UWU/main/BUILD%20A%20BOAT%20FOR%20TREASURE.lua'))()
end)
_Games:NewSection('more Games soon')
_BidoSkinsV12:NewTab('Scripts not fe'):NewSection('scripts not fe'):NewButton('UnDetected Btools', 'Btools Good', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/BidoSkinsYT/BidoSkinsYT/main/UnDetected%20Btools'))()
end)

local _Updates = _BidoSkinsV12:NewTab('Updates')

_Updates:NewSection('Updates')
_Updates:NewSection('Added Anti fling script')
_Updates:NewSection('Added Anti lag chat script')
_Updates:NewSection('Added Fe Unanchored Gui Script')
_Updates:NewSection('Added Fe chat lag script')
_Updates:NewSection('Added UnDetected Btools Script not fe')
_Updates:NewSection('Added Fe lag chat Gui Script')
_Updates:NewSection('Added more scripts')
_Updates:NewSection('Added more games')
_BidoSkinsV12:NewTab('Credits'):NewSection('made by Bido Skins')

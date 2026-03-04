
if game.PlaceId == 13772394625 or game.PlaceId == 16331600459 then
    place = 'Blade Ball'
end
if game.PlaceId == 3956818381 then
    place = 'Ninja Legends'
end
if game.PlaceId == 155615604 then
    place = 'Prison Life'
end
if game.PlaceId == 7305309231 then
    place = 'Taxi Boss'
end
if game.PlaceId == 2788229376 then
    place = 'Da Hood'
end
if game.PlaceId == 13827198708 then
    place = 'Pull a Sword'
end
if game.PlaceId == 3101667897 then
    place = 'Legends Of Speed'
end
if game.PlaceId == 6766156863 then
    place = 'Strongman Simulator'
end
if game.PlaceId == 14433762945 then
    place = 'Anime Champions Simulator'
end
if game.PlaceId == 10449761463 then
    place = 'The Strongest Battlegrounds'
end
if game.PlaceId == 5712833750 then
    place = 'Animal Simulator'
end
if game.PlaceId == 13127800756 then
    place = 'Arm Wrestle Simulator'
end
if game.PlaceId == 4924922222 then
    place = 'Brookhaven'
end
if game.PlaceId == 8737899170 then
    place = 'Pet Simulator 99'
end
if game.PlaceId == 2753915549 then
    place = 'Blox Fruits'
end
if game.PlaceId == 4442272183 then
    place = 'Blox Fruits'
end
if game.PlaceId == 7449423635 then
    place = 'Blox Fruits'
end
if game.PlaceId == 286090429 then
    place = 'Arsenal'
end
if game.PlaceId == 4353458311 then
    place = 'Copyrighted Artists'
end
if game.PlaceId == 14561998168 then
    place = 'Heaven Stand'
end
if game.PlaceId == 142823291 then
    place = 'Murder Mystery 2'
end
if game.PlaceId == 537413528 then
    place = 'Build A Boat For Tresure'
end
if game.PlaceId == 13775256536 then
    place = 'Toilet Tower Defense'
end
if game.PlaceId == 662417684 then
    place = 'Lucky Blocks Battlegrounds'
end
if game.PlaceId == 920587237 then
    place = 'Adopt Me'
end
if game.PlaceId == 9872472334 then
    place = 'Evade'
end

local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/RedzLibV5/main/Source.Lua'))()

loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Module.Lua'))()

local u2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Client.Lua'))()
local v3 = u1
local v4 = u1.MakeWindow(v3, {
    Title = 'Free Hub : ' .. place,
    SubTitle = 'by freeSquad',
    SaveFolder = 'Free Hub W',
})
local v5 = v4:MakeTab({
    'Games',
    'database',
})
local v6 = v4:MakeTab({
    'Misc',
    'apple',
})
local v7 = v4:MakeTab({
    'Info',
    'user',
})
local v8 = v4:MakeTab({
    'Settings',
    'settings',
})

v8:AddButton({
    'Dark Theme',
    function()
        u1:SetTheme('Dark')
    end,
})
v8:AddButton({
    'Darker Theme',
    function()
        u1:SetTheme('Darker')
    end,
})
v8:AddButton({
    'Dark Purple',
    function()
        u1:SetTheme('Purple')
    end,
})
v4:SelectTab(v5)
v5:AddSection({
    'Find your favourite script!',
})

if place == 'Blox Fruits' then
    v5:AddButton({
        'Redz Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/BloxFruits/main/redz9999'))()
        end,
    })
    v5:AddButton({
        'Speed Hub X Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/ahmadsgamer2/Dragon-Hub/main/Script-Execute.lua'))()
        end,
    })
    v5:AddButton({
        'OMG Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Omgshit/Scripts/main/MainLoader.lua'))()
        end,
    })
    v5:AddButton({
        'Domadic Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Domadicoof/Domadicoof/main/Domadichub/NottoGay/Start.ranscript'))()
        end,
    })
    v5:AddButton({
        'Wolf Hub',
        function(_)
            loadstring(game:HttpGet('https://link.trwxz.com/LS-Wolf-Hub'))()
        end,
    })
    v5:AddButton({
        'Hydro Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/FRX397/Hydrohub/main/Hydro_hub', true))()
        end,
    })
    v5:AddButton({
        'Annie Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Anniecuti/Free-Scr/main/Annie-Hub.lua'))()
        end,
    })
    v5:AddButton({
        'Fai Fao Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/PNguyen0199/Script/main/Fai-Fao.lua'))()
        end,
    })
    v5:AddButton({
        'Script Blox Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Script-Blox/Script/main/Script-Blox'))()
        end,
    })
    v5:AddButton({
        'Mango Hub',
        function(_)
            getgenv().WaterMark = true

            loadstring(game:HttpGet('https://gitlab.com/L1ZOT/mango-hub/-/raw/main/Mango-Bloxf-Fruits-Beta'))()
        end,
    })
    v5:AddButton({
        'Uranium Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Augustzyzx/UraniumMobile/main/UraniumKak.lua'))()
        end,
    })
    v5:AddButton({
        'AnSit Hub',
        function(_)
            getgenv().WaterMark = true

            loadstring(game:HttpGet('https://gitlab.com/L1ZOT/mango-hub/-/raw/main/Mango-Bloxf-Fruits-Beta'))()
        end,
    })
end
if place == 'Blade Ball' then
    v5:AddButton({
        'No Hax Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/r4mpage4/NoHaxV3/main/BladeBallNoHax%20V3'))()
        end,
    })
    v5:AddButton({
        'CPS Neon',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Mrpopcatfrombupge/Cpsneon/main/CPS%20NEON%20HUB'))()
        end,
    })
    v5:AddButton({
        'Lua X Cracked',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/OopssSorry/luax-crack/main/loader.lua'))()
        end,
    })
    v5:AddButton({
        'FFJ Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/FFJ1/Roblox-Exploits/main/scripts/autoparryEvent.lua'))()
        end,
    })
    v5:AddButton({
        'Gamming Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/HairBaconGamming/Blade-Ball/main/Main.lua'))()
        end,
    })
    v5:AddButton({
        'Lumin Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/No6No6No7yt/Lumin-Hub/main/BladeV2.lua'))()
        end,
    })
    v5:AddButton({
        'Genesis Z',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/SyrTop/GenZ/main/GenesisLoader/GenesisZ_Loader.txt', true))()
        end,
    })
    v5:AddButton({
        'Freenium',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/sercaz/Blade-Ball/main/Freenium.lua'))()
        end,
    })
    v5:AddButton({
        'Bedol Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/nqxlOfc/Loaders/main/Blade_Ball.lua'))()
        end,
    })
    v5:AddButton({
        'Berserk Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/samirayt/Op-Hub-X-Berserk-Hub/main/Op%20Hub%20X%20Berserk%20Hub'))()
        end,
    })
end
if place == 'Da Hood' then
    v5:AddButton({
        "<font color='rgb(88, 101, 242)'>PLUTO</font>",
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Scrvpter/Pluto/Lua/Loader.Lua', true))()
        end,
    })
    v5:AddButton({
        'Swagmode',
        function(_)
            loadstring(game:HttpGet('https://pastebin.com/raw/CZcw7FEj', true))()
        end,
    })
    v5:AddButton({
        'Universal Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/scripthubekitten/SCRIPTHUBV2/main/SCRIPTHUBV2', true))()
        end,
    })
end
if place == 'Taxi Boss' then
    v5:AddButton({
        'OP Hub',
        function(_)
            loadstring(game:HttpGet('https://pastebin.com/raw/5ScA4pR9'))()
        end,
    })
    v5:AddButton({
        'Auto Farm',
        function(_)
            loadstring(game:HttpGet('https://rawscripts.net/raw/Taxi-Boss-OP-Autofarm-4606'))()
        end,
    })
    v5:AddButton({
        'Auto Farm Trophies',
        function(_)
            getgenv().AmountOfLaps = 1

            loadstring(game:HttpGet('https://rawscripts.net/raw/Taxi-Boss-Time-Trial-Autofarm-4722'))()
        end,
    })
end
if place == 'Toilet Tower Defense' then
    v5:AddButton({
        'Legend Handles Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/toilet3/main/Tower5'))()
        end,
    })
    v5:AddButton({
        'xQuartyx Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/xQuartyx/DonateMe/main/ScriptLoader'))()
        end,
    })
end
if place == 'Heaven Stand' then
    v5:AddButton({
        'Aboba Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/HackerMan33106/Loader-M/main/Loader.lua'))()
        end,
    })
end
if place == 'Strongman Simulator' then
    v5:AddButton({
        'Tora Is Me Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/JuninhoOGado/ScriptsSite/main/Script232'))()
        end,
    })
end
if place == 'Evade' then
    v5:AddButton({
        'Darkrai X',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Darkrai-X/main/Games/Evade'))()
        end,
    })
end
if place == 'Murder Mystery 2' then
    v5:AddButton({
        'Era Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Eblan19/875578/main/dolbaeb9867'))()
        end,
    })
    v5:AddButton({
        'Lunar Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/vwSaraa/LunarHub/main/mm2'))()
        end,
    })
    v5:AddButton({
        'Vynixu Hub',
        function(_)
            loadstring(game:HttpGet('https://pastebin.com/raw/Q99xvMvs', true))()
        end,
    })
end
if place == 'Pull a Sword' then
    v5:AddButton({
        'ToraIsMe Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/PullaSword', true))()
        end,
    })
end
if place == 'Build A Boat For Tresure' then
    v5:AddButton({
        'StupidProAArsenal Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/StupidProAArsenal/main/main/ueiq', true))()
        end,
    })
    v5:AddButton({
        'Vynixu Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Vynixius/main/Build%20A%20Boat%20For%20Treasure/Script.lua'))()
        end,
    })
end
if place == 'Lucky Blocks Battlegrounds' then
    v5:AddButton({
        'Free Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/FreeeScripts/FREEHub/main/Script', true))()
        end,
    })
    v5:AddButton({
        'Vanya Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/vanya6583/FreeScript-s/main/LUCKY%20BLOCKS%20Battlegrounds'))()
        end,
    })
end
if place == 'Prison Life' then
    v5:AddButton({
        'Nexus Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/GwnStefano/NexusHub/main/Main', true))()
        end,
    })
end
if place == 'The Strongest Battlegrounds' then
    v5:AddButton({
        'Nicuse Hub',
        function(_)
            loadstring(game:HttpGet('https://nicuse.xyz/SaitamaBattlegrounds.lua'))()
        end,
    })
end
if place == 'Copyrighted Artists' then
    v5:AddButton({
        'xvo Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/AmericanDisgrace/xvo/master/scripts/Copyrighted%20Artists.lua'))()
        end,
    })
end
if place == 'Arm Wrestle Simulator' then
    v5:AddButton({
        'RaCc0oN Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/RaCc0oN1/RobloxObf/main/MainHub'))()
        end,
    })
    v5:AddButton({
        'Elmer Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Elmerhub/script/main/Protected_8668858472136156.lua.txt'))()
        end,
    })
    v5:AddButton({
        'FireServiceScripter Hub',
        function(_)
            loadstring(game:HttpGet('https://pastebin.com/raw/xEcbF8XQ', true))()
        end,
    })
end
if place == 'Animal Simulator' then
    v5:AddButton({
        'Rip Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/CasperFlyModz/discord.gg-rips/main/AnimalSimulator.lua'))()
        end,
    })
end
if place == 'Anime Champions Simulator' then
    v5:AddButton({
        'Miojo Hub',
        function(_)
            loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/sumidassz/miojoHub/main/hub.lua', true))()
        end,
    })
end
if place == 'Ninja Legends' then
    v5:AddButton({
        'Madd Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/maddjester/MaddHub/main/MaddHub.lua', true))()
        end,
    })
end
if place == 'Pet Simulator 99' then
    v5:AddButton({
        'Redz Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/Sim99/main/Pet'))()
        end,
    })
    v5:AddButton({
        'Sky Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/SKOIXLL/RIVERHUB-SKYHUB/main/WL.lua'))()
        end,
    })
    v5:AddButton({
        'Ganja Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Krnow1/Ganjahub/main/Ganjahubontop'))()
        end,
    })
    v5:AddButton({
        'Nicuse Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Nicuse/RobloxScripts/main/PetSimulator99.lua'))()
        end,
    })
    v5:AddButton({
        'Remove Egg Animation',
        function(_)
            local _EggOpeningFrontend = game.Players.LocalPlayer.PlayerScripts.Scripts.Game['Egg Opening Frontend']

            getsenv(_EggOpeningFrontend).PlayEggAnimation = function() end
        end,
    })
end
if place == 'Adopt Me' then
    v5:AddButton({
        'Speed Hub X',
        function(_)
            loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ahmadsgamer2/Script--Game/main/Script%20Game'))()
        end,
    })
    v5:AddButton({
        'Eclipse Hub',
        function(_)
            getgenv().mainKey = 'nil'

            local v10 = loadstring
            local v11 = not (request or http_request) and (not (http and http.request) and syn)

            if v11 then
                v11 = syn.request
            end

            local v12 = assert
            local v13 = tostring
            local v14 = 'https://api.eclipsehub.xyz/auth'
            local v15

            if v10 then
                v15 = v11
            else
                v15 = v10
            end

            v12(v15, 'Executor not Supported')
            v10(v11({
                Url = v14 .. '?key=' .. v13(mainKey),
                Headers = {
                    ['User-Agent'] = 'Eclipse',
                },
            }).Body)()
        end,
    })
    v5:AddButton({
        'Diamond Hub',
        function(_)
            print('KEY IS DH_26commingsoon')
            setclipboard('DH_26commingsoon')
            loadstring(game:HttpGet('https://raw.githubusercontent.com/BloxiYT/Diamond/main/AdoptMe'))()
            u2:Notify({
                Title = 'ATTENTION',
                Description = 'Key was copied to your clipboard',
            }, {
                OutlineColor = Color3.fromRGB(80, 80, 80),
                Time = 25,
                Type = 'option',
            }, {
                Image = 'http://www.roblox.com/asset/?id=6023426923',
                ImageColor = Color3.fromRGB(255, 84, 84),
                Callback = function(p16)
                    print(tostring(p16))
                end,
            })
        end,
    })
end
if place == 'Arsenal' then
    v5:AddButton({
        'LT Hub',
        function(_)
            loadstring(game:HttpGet('http://bin.shortbin.eu:8080/raw/XBkUJpZcPi', true))()
        end,
    })
    v5:AddButton({
        'Tbao Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/ArsenalTbaoHubNew'))()
        end,
    })
    v5:AddButton({
        'Server Script',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/MariyaFurmanova/Library/main/Arsenal', true))()
        end,
    })
end
if place == 'Brookhaven' then
    v5:AddButton({
        'Ice Hub',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/IceMael7/NewIceHub/main/Brookhaven'))()
        end,
    })
    v5:AddButton({
        'Juanko Mods',
        function(_)
            loadstring(game:HttpGet('https://pastefy.app/tIiioko4/raw'))()
        end,
    })
    v5:AddButton({
        'Antares Hub (not recommend)',
        function(_)
            loadstring(game:HttpGet('https://raw.githubusercontent.com/BorisLua/AntaresHubSuaMaeNaMinhaCama/main/AntaresHub.lua'))()
        end,
    })
end

v4:SelectTab(v6)
v6:AddSection({
    'Some basic scripts',
})
v6:AddSlider({
    Name = 'Walkspeed Slider',
    Min = 1,
    Max = 100,
    Increase = 1,
    Default = 16,
    Callback = function(p17)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p17
    end,
}):Callback(function(p18)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p18
end)
v6:AddSlider({
    Name = 'Jump Power Slider',
    Min = 1,
    Max = 100,
    Increase = 1,
    Default = 50,
    Callback = function(p19)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p19
    end,
}):Callback(function(p20)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = p20
end)
v6:AddButton({
    Name = 'Reset Character',
    Description = 'Reset your character (suicide)',
    Callback = function()
        local _Character = game.Players.LocalPlayer.Character

        if _Character then
            _Character.Humanoid:TakeDamage(9999)

            local _RespawnPoint = game.Workspace:FindFirstChild('RespawnPoint')

            if _RespawnPoint then
                _Character:SetPrimaryPartCFrame(_RespawnPoint.CFrame)
            end

            print('Character reset successfully!')
        else
            print('No character found.')
        end
    end,
})
v6:AddButton({
    Name = 'Character Invisibility',
    Description = 'Make your character invisible to others',
    Callback = function(_)
        local _LocalPlayer = game.Players.LocalPlayer

        position = _LocalPlayer.Character.HumanoidRootPart.Position

        wait(0.1)
        _LocalPlayer.Character:MoveTo(position + Vector3.new(0, 1000000, 0))
        wait(0.1)

        humanoidrootpart = _LocalPlayer.Character.HumanoidRootPart:clone()

        wait(0.1)
        _LocalPlayer.Character.HumanoidRootPart:Destroy()

        humanoidrootpart.Parent = _LocalPlayer.Character

        _LocalPlayer.Character:MoveTo(position)
        wait()

        game.Players.LocalPlayer.Character.Torso.Transparency = 1
        game.Players.LocalPlayer.Character.Head.Transparency = 1
        game.Players.LocalPlayer.Character['Left Arm'].Transparency = 1
        game.Players.LocalPlayer.Character['Right Arm'].Transparency = 1
        game.Players.LocalPlayer.Character['Left Leg'].Transparency = 1
        game.Players.LocalPlayer.Character['Right Leg'].Transparency = 1

        game.Players.LocalPlayer.Character.Humanoid:RemoveAccessories()
        game.Players.LocalPlayer.Character.Head.face:Remove()
    end,
})
v6:AddButton({
    Name = 'Infinite Yield',
    Description = 'Powerful Admin Commands Script',
    Callback = function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end,
})
v4:SelectTab(v7)
v7:AddSection({
    'How to contact us?',
})
v7:AddDiscordInvite({
    Name = 'free Hub',
    Logo = 'rbxassetid://17050852070',
    Invite = 'https://t.me/freehubroblox',
})
v7:AddDiscordInvite({
    Name = 'free Hub',
    Logo = 'rbxassetid://17050852070',
    Invite = 'https://discord.gg/WWqUhNvHDt',
})


local v1 = game.Workspace:GetServerTimeNow()
local v2 = 'https://raw.githubusercontent.com/decryp1/Obsidian/main/'
local u3 = loadstring(game:HttpGet(v2 .. 'Library.lua'))()
local v4 = loadstring(game:HttpGet(v2 .. 'addons/ThemeManager.lua'))()
local v5 = loadstring(game:HttpGet(v2 .. 'addons/SaveManager.lua'))()
local v6 = u3:CreateWindow({
    Title = 'Herkle Hub',
    Footer = '[' .. game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name .. '](FREE)',
    CornerRadius = 10,
    EnableSidebarResize = true,
    SidebarMinWidth = 160,
    SidebarCompactWidth = 54,
    SidebarCollapseThreshold = 0.7,
    Icon = 92738315967681,
    Center = true,
    AutoShow = true,
    Resizable = true,
    ShowCustomCursor = false,
})
local v7 = {
    main = v6:AddTab('Home', 'house'),
    gametab = v6:AddTab('Game', 'gamepad-2'),
    extra = v6:AddTab('Extra', 'plus'),
    uisettings = v6:AddTab('UI settings', 'settings'),
}
local _RunService = game:GetService('RunService')
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _HttpService = game:GetService('HttpService')
local _LocalizationService = game:GetService('LocalizationService')
local _MarketplaceService = game:GetService('MarketplaceService')
local _Events = game:GetService('ReplicatedStorage').Events
local _TextChatService = game:GetService('TextChatService')
local _PlayerText = _ReplicatedStorage.Events.PlayerText
local _UpdateMonitorText = _ReplicatedStorage.Events.UpdateMonitorText
local u18 = nil
local u19 = 'None'
local u20 = false
local u21 = false
local u22 = 0
local u23 = 0
local u24 = false
local u25 = nil
local u26 = os.time()
local v27 = _LocalizationService.RobloxLocaleId or 'Unknown'
local v28 = _LocalizationService.SystemLocaleId or 'Unknown'
local u29 = 0
local u30 = not (syn and syn.queue_on_teleport) and (not queue_on_teleport and fluxus)

if u30 then
    u30 = fluxus.queue_on_teleport
end

local u31 = 5
local u32 = 0
local u33 = nil
local u34 = nil
local _TextBox = _LocalPlayer.PlayerGui:FindFirstChild('Type'):FindFirstChild('TextBox')
local u36

if getconnections then
    u36 = getconnections
else
    u36 = getconnections or get_connections or (getallconnections or getconns or (get_all_connections or nil))
end

local u37 = {
    Floss = '94114907962580',
    Breakdance = '99985453629217',
    Shimmy = '89962140794128',
    Griddy = '77563857457394',
    ['Take the L'] = '91607646939136',
    ['Irish Jig'] = '3333432454',
    Unknown2 = '4555808220',
    Country = '4049037604',
    Zombie = '4555782893',
    ['Breakdance 2'] = '10214311282',
    ['Wacky Legs'] = '10714010337',
    ['Around Town'] = '10713981723',
    Unknown8 = '10714372526',
    ['The Robot'] = '10714392151',
    Cutesy = '11444443576',
}
local v38, v39, v40 = pairs(u37)
local v41 = {}
local u42 = {
    ['rbxassetid://9112758500'] = true,
    ['rbxassetid://17682310784'] = true,
    ['rbxassetid://2979857617'] = true,
    ['rbxassetid://1840313516'] = true,
    ['rbxassetid://7172607676'] = true,
    ['rbxassetid://17619822633'] = true,
    ['rbxassetid://95612104164800'] = true,
    ['rbxassetid://17628141406'] = true,
    ['rbxassetid://17619877976'] = true,
    ['rbxassetid://17628228607'] = true,
    ['rbxassetid://17619555286'] = true,
    ['rbxassetid://94474124409510'] = true,
    ['rbxassetid://17628156770'] = true,
    ['rbxassetid://410814187'] = true,
    ['rbxassetid://358280695'] = true,
    ['rbxassetid://147982968'] = true,
    ['rbxassetid://88442833509532'] = true,
    ['rbxassetid://12222253'] = true,
    ['rbxassetid://5852470908'] = true,
    ['rbxassetid://8646410774'] = true,
    ['rbxassetid://128916795597030'] = true,
    ['rbxassetid://1842241530'] = true,
}

while true do
    v40 = v38(v39, v40)

    if v40 == nil then
        break
    end

    table.insert(v41, v40)
end

table.sort(v41)

local u43 = {
    reg453267 = true,
    PIZZAROCKSDJ = true,
    Coller8772 = true,
    NexonalsPlays = true,
    tocool12B = true,
    jasmom2 = true,
    XCHRONICLEZ = true,
    Deafflipss = true,
    olizur = true,
    ninjazakyt10 = true,
    CheeseBallz62 = true,
    RobloxJollycong6 = true,
    ipadpro55778 = true,
    zattacksa2 = true,
    DoctorAnt13 = true,
    Flamingopyxl = true,
    wmk902 = true,
    JonersBean = true,
    voig = true,
    Subseptity = true,
    dsvsvvssvbs = true,
    lachymelon = true,
    seanisbrill = true,
    JGames2050 = true,
    wishforafredfrogvr = true,
    helicoptercvb = true,
    Silverleaf180 = true,
    Juler05 = true,
    rzahra2 = true,
    kqluex = true,
    qasdfffffffff = true,
    EvelinaLukas = true,
    Pul2 = true,
    zackcharp1 = true,
    altaccountsAlt = true,
    L1ght1sHope = true,
    Ac3PaL = true,
    ValidDeveIoper = true,
    mercuryonrblx = true,
    starrryluna = true,
    crazyslitheriodude = true,
    zylinxProduction = true,
    bandokenny = true,
    ['4p1la'] = true,
    heyajohndoe = true,
    Phroaguz = true,
    ilovediaura = true,
    PANIK2763 = true,
    envisent = true,
    BrookeThe4th = true,
    kamilatt44 = true,
    Angnatjmz = true,
    JiafeiStanPwr = true,
    skullpinkle = true,
    nightimekiller200 = true,
    MichaelForChrist = true,
    Crewmatejayy = true,
    Rsvaltacc = true,
    jeffyjeenie = true,
    Dudejustcool21 = true,
    freezereyss = true,
    juniirz = true,
    Quibble1we = true,
    IIIlIlIIIllIIIIIIl = true,
    PunyAz09090909 = true,
    Bloxwatchcorpp = true,
    nftbillionare = true,
    Mercimillefois = true,
    MyFingersDied = true,
    BloxyRoboxGuy = true,
    Mrslufa = true,
    PingVPS = true,
    littled16 = true,
    allexdev = true,
    crpyre = true,
    sammmyo2 = true,
    BeanpyxI = true,
    datkillinggamer = true,
    Northkey4827 = true,
    THomastANK609 = true,
    ejdontgetabj = true,
    EJLester = true,
    Merina2094 = true,
    ErringBird2748 = true,
    AGirlNamedLaky = true,
    RealPixelRider = true,
    ARinne = true,
    ASHlovesherbed = true,
    weatherkaard = true,
    parisonaI = true,
    misucoa = true,
    to6ox = true,
    Cryotastic = true,
    OddJas = true,
    celebwi = true,
    Skelsz = true,
    mapyuu = true,
    wnterish = true,
    SponkerBonker124 = true,
    WeDoNotFail = true,
    ardorv = true,
    Beanpyxl = true,
}
local u44 = {
    'exploit',
    'exploiter',
    'cheat',
    'cheater',
    'hack',
    'hacker',
    'hacks',
    'exploits',
    'cheats',
    'report',
    'herkle',
    'preppy',
    'auto',
    'autotype',
    'logger',
    'reported',
    'recording',
    'clipping',
    'clipped',
    'recorded',
    'ban',
    'banned',
    'kick',
    'kicked',
    'hub',
}
local u45 = loadstring(game:HttpGet('https://raw.githubusercontent.com/decryp1/Spelling-Bee-Script/refs/heads/main/wordlist'))()
local u46 = {
    a = 65,
    b = 66,
    c = 67,
    d = 68,
    e = 69,
    f = 70,
    g = 71,
    h = 72,
    i = 73,
    j = 74,
    k = 75,
    l = 76,
    m = 77,
    n = 78,
    o = 79,
    p = 80,
    q = 81,
    r = 82,
    s = 83,
    t = 84,
    u = 85,
    v = 86,
    w = 87,
    x = 88,
    y = 89,
    z = 90,
    backspace = 8,
    enter = 13,
}
local u47 = {
    a = {
        's',
        'q',
        'w',
        'z',
    },
    b = {
        'v',
        'g',
        'h',
        'n',
    },
    c = {
        'x',
        'd',
        'f',
        'v',
    },
    d = {
        's',
        'e',
        'r',
        'f',
        'c',
        'x',
    },
    e = {
        'w',
        's',
        'd',
        'r',
    },
    f = {
        'd',
        'r',
        't',
        'g',
        'v',
        'c',
    },
    g = {
        'f',
        't',
        'y',
        'h',
        'b',
        'v',
    },
    h = {
        'g',
        'y',
        'u',
        'j',
        'n',
        'b',
    },
    i = {
        'u',
        'j',
        'k',
        'o',
    },
    j = {
        'h',
        'u',
        'i',
        'k',
        'm',
        'n',
    },
    k = {
        'j',
        'i',
        'o',
        'l',
        'm',
    },
    l = {
        'k',
        'o',
        'p',
    },
    m = {
        'n',
        'j',
        'k',
    },
    n = {
        'b',
        'h',
        'j',
        'm',
    },
    o = {
        'i',
        'k',
        'l',
        'p',
    },
    p = {
        'o',
        'l',
    },
    q = {
        'w',
        'a',
    },
    r = {
        'e',
        'd',
        'f',
        't',
    },
    s = {
        'a',
        'w',
        'e',
        'd',
        'x',
        'z',
    },
    t = {
        'r',
        'f',
        'g',
        'y',
    },
    u = {
        'y',
        'h',
        'j',
        'i',
    },
    v = {
        'c',
        'f',
        'g',
        'b',
    },
    w = {
        'q',
        'a',
        's',
        'e',
    },
    x = {
        'z',
        's',
        'd',
        'c',
    },
    y = {
        't',
        'g',
        'h',
        'u',
    },
    z = {
        'a',
        's',
        'x',
    },
}
local _Options = u3.Options
local _Toggles = u3.Toggles
local _welcome = v7.main:AddLeftGroupbox('welcome', 'heart')

_welcome:AddLabel('hey chat')
_welcome:AddLabel('enjoy the script \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
_welcome:AddLabel('thanks for using my scripts')
_welcome:AddLabel('i hope ur having a good day')
_welcome:AddLabel('send some feedback when ur done')
_welcome:AddLabel('oh yeah and join the discord!')
_welcome:AddLabel('dsc.gg/herkle')

local _gameandplayerstuff = v7.main:AddRightGroupbox('game and player stuff', 'info')

_gameandplayerstuff:AddLabel('Welcome ' .. _LocalPlayer.Name .. ', Enjoy!')
_gameandplayerstuff:AddLabel('Account Age: ' .. _LocalPlayer.AccountAge .. ' days')

local _GameNameLoading = _gameandplayerstuff:AddLabel('Game Name: Loading...')

_gameandplayerstuff:AddLabel('Place ID: ' .. game.PlaceId)
_gameandplayerstuff:AddLabel('Max Players: ' .. game.Players.MaxPlayers)

local u53 = _gameandplayerstuff:AddLabel('Current Time: ' .. os.date('%X'))
local _Runtime000000 = _gameandplayerstuff:AddLabel('Runtime: 00:00:00')
local _PlayersLoading = _gameandplayerstuff:AddLabel('Players: Loading...')

_gameandplayerstuff:AddLabel('Client Location: ' .. v27)
_gameandplayerstuff:AddLabel('Server Location: ' .. v28)
_gameandplayerstuff:AddButton('Copy Jobid', function()
    setclipboard(game.JobId)
end):AddButton('Copy HWID', function()
    setclipboard(game:GetService('RbxAnalyticsService'):GetClientId())
end)
_gameandplayerstuff:AddButton('Copy SID', function()
    setclipboard(game:GetService('RbxAnalyticsService'):GetSessionId())
end)

local _AutoType = v7.gametab:AddLeftGroupbox('Auto Type', 'spell-check')

_AutoType:AddLabel('Words Supported: 704 / 690')

local _CurrentWordNone = _AutoType:AddLabel('Current Word: None')
local _TypedWord0 = _AutoType:AddLabel('Typed Word: 0')
local _CharactersLeftUND = _AutoType:AddLabel('Characters Left: UND')
local _AverageWPM0 = _AutoType:AddLabel('Average WPM: 0')

_AutoType:AddButton('Copy Current Word', function()
    setclipboard(u19)
    u3:Notify('copied: ' .. u19, 3)
end)
_AutoType:AddButton('Say Current Word', function()
    _TextChatService.TextChannels.RBXGeneral:SendAsync(u19)
    u3:Notify('said: ' .. u19, 3)
end)
_AutoType:AddButton('Paste Current Word', function()
    if u24 and (_LocalPlayer.PlayerGui:FindFirstChild('Type') and _LocalPlayer.PlayerGui.Type:FindFirstChild('TextBox')) then
        local _TextBox2 = _LocalPlayer.PlayerGui.Type.TextBox

        if _TextBox2.Text ~= u19 then
            _TextBox2.Text = ''

            repeat
                _TextBox2.Text = u19

                task.wait()
                _TextBox2:CaptureFocus()
            until _TextBox2.Text == u19 or (_TextBox2.Text == string.lower(u19) or _TextBox2.Text == '')

            _TextBox2:CaptureFocus()
            u3:Notify('pasted: ' .. u19, 3)
        end
    end
end)
_AutoType:AddToggle('autosayword', {
    Text = 'Auto Say Word',
    Tooltip = 'automatically says the word in chat when it changes',
    Default = false,
}):AddKeyPicker('autosaywordkey', {
    Default = '',
    Text = 'auto say word',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AutoType:AddToggle('autopasteword', {
    Text = 'Auto Paste Word',
    Tooltip = 'automatically pastes the word in the box when it changes',
    Default = false,
}):AddKeyPicker('autopastewordkey', {
    Default = '',
    Text = 'auto paste word',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AutoType:AddSlider('sayworddelay', {
    Text = 'Say Word Delay',
    Tooltip = 'wait time before saying the word in chat',
    Default = 0.5,
    Min = 0,
    Max = 5,
    Rounding = 2,
    Suffix = 's',
})
_AutoType:AddSlider('pasteworddelay', {
    Text = 'Paste Word Delay',
    Tooltip = 'wait time before pasting the word in the box',
    Default = 1,
    Min = 0,
    Max = 5,
    Rounding = 2,
    Suffix = 's',
})
_AutoType:AddDivider()
_AutoType:AddToggle('autotype', {
    Text = 'Auto Type',
    Tooltip = 'automatically types each word for you, with your selected speed and method!',
    Default = false,
}):AddKeyPicker('autotypekey', {
    Default = '',
    Text = 'auto type',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AutoType:AddDropdown('typingmethod', {
    Text = 'Typing Method',
    Tooltip = 'choose how the auto type presses each key!',
    Values = {
        'Keypress',
        'Remote',
        'VIM (best)',
    },
    Default = 'VIM (best)',
})
_AutoType:AddDivider()
_AutoType:AddDropdown('typingmode', {
    Text = 'Typing Mode',
    Tooltip = 'choose the speed of each key being typed, static for blatant, random for legit!',
    Values = {
        'Static',
        'Random',
    },
    Default = 'Static',
})
_AutoType:AddDropdown('typingrange', {
    Text = 'Typing Speed Range',
    Tooltip = 'auto type chooses a random time between the range below',
    Values = {
        'Custom',
        '0.01 ~ 0.1',
        '0.01 ~ 0.2',
        '0.01 ~ 0.3 (best)',
        '0.1 ~ 0.2',
        '0.1 ~ 0.3',
        '0.2 ~ 0.4',
        '0.1 ~ 0.5',
    },
    Default = '0.01 ~ 0.3',
    Visible = false,
})
_AutoType:AddSlider('custommin', {
    Text = 'Custom Min Speed',
    Tooltip = 'FASTEST time between key presses',
    Default = 0.1,
    Min = 0.01,
    Max = 1,
    Rounding = 2,
    Suffix = 's',
    Visible = false,
})
_AutoType:AddSlider('custommax', {
    Text = 'Custom Max Speed',
    Tooltip = 'SLOWEST time between key presses',
    Default = 0.3,
    Min = 0.01,
    Max = 1,
    Rounding = 2,
    Suffix = 's',
    Visible = false,
})
_AutoType:AddSlider('typingspeed', {
    Text = 'Static Typing Speed',
    Tooltip = 'how long to wait between each key',
    Default = 0.1,
    Min = 0.01,
    Max = 0.3,
    Rounding = 2,
    Suffix = 's',
})
_AutoType:AddDivider()
_AutoType:AddToggle('randompretypedelay', {
    Text = 'Random Pretype Delay',
    Tooltip = 'enables random delay before typing starts',
    Default = false,
}):AddKeyPicker('randompretypedelaykey', {
    Default = '',
    Text = 'random pretype delay',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AutoType:AddSlider('maxpretypedelay', {
    Text = 'Max Pretype Delay',
    Tooltip = 'maximum random wait time before typing',
    Default = 1,
    Min = 0,
    Max = 5,
    Rounding = 2,
    Suffix = 's',
    Visible = false,
})
_AutoType:AddSlider('minpretypedelay', {
    Text = 'Min Pretype Delay',
    Tooltip = 'minimum random wait time before typing',
    Default = 1,
    Min = 0,
    Max = 5,
    Rounding = 2,
    Suffix = 's',
    Visible = false,
})
_AutoType:AddSlider('pretypewait', {
    Text = 'Seconds Before Typing',
    Tooltip = 'wait time before starting to type',
    Default = 1,
    Min = 0,
    Max = 2,
    Rounding = 2,
    Suffix = 's',
})
_AutoType:AddDivider()
_AutoType:AddToggle('randomsubmitdelay', {
    Text = 'Random Submit Delay',
    Tooltip = 'enables random delay before submitting',
    Default = false,
}):AddKeyPicker('randomsubmitdelaykey', {
    Default = '',
    Text = 'random submit delay',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AutoType:AddSlider('maxsubmitdelay', {
    Text = 'Max Submit Delay',
    Tooltip = 'maximum random wait time before submitting',
    Default = 0.5,
    Min = 0,
    Max = 5,
    Rounding = 2,
    Suffix = 's',
    Visible = false,
})
_AutoType:AddSlider('minsubmitdelay', {
    Text = 'Min Submit Delay',
    Tooltip = 'minimum random wait time before submitting',
    Default = 0.1,
    Min = 0,
    Max = 5,
    Rounding = 2,
    Suffix = 's',
    Visible = false,
})
_AutoType:AddSlider('enterdelay', {
    Text = 'Seconds Before Submitting',
    Tooltip = 'wait time before pressing enter',
    Min = 0,
    Max = 5,
    Default = 0.2,
    Rounding = 1,
})
_AutoType:AddToggle('dontenterword', {
    Text = 'Dont Enter Word',
    Tooltip = 'prevents auto type from pressing enter to submit the word',
    Default = false,
    Risky = true,
}):AddKeyPicker('dontenterwordkey', {
    Default = '',
    Text = 'dont enter word',
    Mode = 'Toggle',
    SyncToggleState = true,
})

local _AutoTypo = v7.gametab:AddRightGroupbox('Auto Typo', 'spell-check-2')
local _TotalTypedWords0 = _AutoTypo:AddLabel('Total Typed Words: 0')

_AutoTypo:AddToggle('autotypo', {
    Text = 'Auto Typo',
    Tooltip = 'presses an incorrect letter randomly',
    Default = false,
}):AddKeyPicker('autotypokey', {
    Default = '',
    Text = 'auto typo',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AutoTypo:AddToggle('notypoinfirst', {
    Text = 'No Early Typos',
    Tooltip = 'prevents typos in the first 20% of a word',
    Default = true,
}):AddKeyPicker('notypoinfirstkey', {
    Default = '',
    Text = 'no early typos',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AutoTypo:AddDropdown('typomethod', {
    Text = 'Typo Method',
    Tooltip = 'type of typo auto typo creates',
    Values = {
        'Correct Letter + Typo',
        'Incorrect Letter',
    },
    Default = 'Correct Letter + Typo',
})
_AutoTypo:AddSlider('typoamount', {
    Text = 'Max Typos per Word',
    Tooltip = 'maximum number of typos allowed per word',
    Default = 1,
    Min = 1,
    Max = 100,
    Rounding = 0,
})
_AutoTypo:AddSlider('typoprob', {
    Text = 'Typo Chance (%)',
    Tooltip = 'chance a typo will occur on each letter',
    Default = 20,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Suffix = '%',
})
_AutoTypo:AddSlider('typobackspacedelay', {
    Text = 'Typo Backspace Delay',
    Tooltip = 'wait time before backspacing the typo',
    Default = 0.4,
    Min = 0.1,
    Max = 1,
    Rounding = 2,
    Suffix = 's',
})
_AutoTypo:AddSlider('typoresumedelay', {
    Text = 'Typo Resume Delay',
    Tooltip = 'wait time after backspacing a typo before resuming typing',
    Default = 0.2,
    Min = 0,
    Max = 2,
    Rounding = 2,
    Suffix = 's',
})
_AutoTypo:AddDivider()
_AutoTypo:AddToggle('continueaftertypo', {
    Text = 'Continue After Typo',
    Tooltip = 'continues typing a few letters after a typo before backspacing',
    Default = false,
}):AddKeyPicker('continueaftertypokey', {
    Default = '',
    Text = 'continue after typo',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AutoTypo:AddSlider('maxlettersaftertypo', {
    Text = 'Max Letters After Typo',
    Tooltip = 'max letters to type after a typo before backspacing',
    Default = '1',
    Min = 1,
    Max = 50,
})
_AutoTypo:AddDivider()
_AutoTypo:AddToggle('fullwordtoggle', {
    Text = 'Delete Full Word',
    Tooltip = 'allows auto typo to delete the full word if chance is met',
    Default = false,
}):AddKeyPicker('fullwordtogglekey', {
    Default = '',
    Text = 'delete full word',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AutoTypo:AddSlider('fullwordchance', {
    Text = 'Delete Full Word Chance',
    Tooltip = 'chance that auto typo deletes the entire word instead of just one letter',
    Default = 25,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Suffix = '%',
})
_AutoTypo:AddDivider()
_AutoTypo:AddToggle('forcewrong', {
    Text = 'Lose After X Words',
    Tooltip = 'forces you to lose after a certain amount of words have been typed',
    Default = false,
    Risky = true,
}):AddKeyPicker('forcewrongkey', {
    Default = '',
    Text = 'lose after x words',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AutoTypo:AddSlider('roundlimit', {
    Text = 'Max Words Before Lose',
    Tooltip = 'after this many words are typed, the next word will be typed wrong',
    Default = 15,
    Min = 0,
    Max = 200,
    Rounding = 0,
})
_AutoTypo:AddDropdown('failmethod', {
    Text = 'Lose Method',
    Tooltip = 'how to force a loss when Lose After X Words is enabled',
    Values = {
        'Enter Early',
        'Typo',
    },
    Default = 'Enter Early',
})

local _TypingModifications = v7.gametab:AddLeftGroupbox('Typing Modifications', 'heart-plus')

_TypingModifications:AddToggle('alwayscorrectletter', {
    Text = 'Always Correct Letter',
    Default = false,
}):AddKeyPicker('alwayscorrectletterkey', {
    Default = '',
    Text = 'Always Correct Letter',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_TypingModifications:AddToggle('removetextboxrestrictions', {
    Text = 'No Textbox Restrictions',
    Tooltip = '(BLATANT) removes wpm checks, Ctrl + V checks, monitor text syncing, typing sounds, forced letter cases, and more (BLATANT)',
    Default = false,
    Risky = true,
}):AddKeyPicker('removetextboxrestrictionskey', {
    Default = '',
    Text = 'remove textbox restrictions',
    Mode = 'Toggle',
    SyncToggleState = true,
})

local _FreeEmotes = v7.extra:AddLeftGroupbox('Free Emotes', 'person-standing')

_FreeEmotes:AddDropdown('emotedropdown', {
    Text = 'Select Emote',
    Tooltip = 'select the emote to play',
    Values = v41,
    Default = 'Floss',
})
_FreeEmotes:AddToggle('playemote', {
    Text = 'Play Emote',
    Tooltip = 'plays the selected emote',
    Default = false,
}):AddKeyPicker('playemotekey', {
    Default = '',
    Text = 'play emote',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_FreeEmotes:AddSlider('emotespeed', {
    Text = 'Emote Speed',
    Tooltip = 'adjusts the playback speed of the selected emote',
    Default = 1,
    Min = 0,
    Max = 10,
    Rounding = 2,
    Suffix = 'x',
})
_FreeEmotes:AddLabel('everyone can see these!')

local _Miscellaneous = v7.extra:AddLeftGroupbox('Miscellaneous', 'ellipsis')

_Miscellaneous:AddToggle('autoducks', {
    Text = 'Auto Click Ducks',
    Tooltip = 'automatically collects ducks from the map',
    Default = false,
}):AddKeyPicker('autoduckskey', {
    Default = '',
    Text = 'auto click ducks',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_Miscellaneous:AddToggle('adminui', {
    Text = 'Show Admin Panel',
    Default = false,
    Tooltip = 'makes the admin panel visible for you',
}):AddKeyPicker('adminuikey', {
    Default = '',
    Text = 'show admin panel',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_Miscellaneous:AddButton('Infinite Yield', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)

local _AntiMod = v7.extra:AddLeftGroupbox('Anti Mod', 'shield-ban')

_AntiMod:AddToggle('antimod', {
    Text = 'Mod Detector',
    Default = true,
}):AddKeyPicker('antimodkey', {
    Default = '',
    Text = 'mod detector',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AntiMod:AddToggle('serverhoponmod', {
    Text = 'Serverhop if Mod Detected',
    Tooltip = 'serverhops if a mod is detected',
    Default = false,
    Risky = true,
}):AddKeyPicker('serverhoponmodkey', {
    Default = '',
    Text = 'serverhop if mod detected',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AntiMod:AddDivider()
_AntiMod:AddToggle('chatwatch', {
    Text = 'Chat Detector',
    Tooltip = 'detects if anyone says trigger words like cheater, hacks, etc',
    Default = true,
}):AddKeyPicker('chatwatchkey', {
    Default = '',
    Text = 'chat detector',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AntiMod:AddToggle('serverhoponchat', {
    Text = 'Serverhop if Chat Detected',
    Tooltip = 'serverhops if trigger words are said',
    Default = false,
    Risky = true,
}):AddKeyPicker('serverhoponchatkey', {
    Default = '',
    Text = 'serverhop if chat detected',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_AntiMod:AddToggle('panicmode', {
    Text = 'Panic Mode',
    Tooltip = 'disables all toggles if trigger words detected are in chat',
    Default = false,
    Risky = true,
}):AddKeyPicker('panicmodekey', {
    Default = '',
    Text = 'panic mode',
    Mode = 'Toggle',
    SyncToggleState = true,
})

local _WordLogger = v7.extra:AddRightGroupbox('Word Logger', 'volume-2')

_WordLogger:AddToggle('logwords', {
    Text = 'Auto Log Words',
    Tooltip = 'logs all words and puts them in the dropdown below!',
    Default = true,
}):AddKeyPicker('logwordskey', {
    Default = '',
    Text = 'auto log words',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_WordLogger:AddDropdown('wordhistory', {
    Text = 'Word History',
    Values = {},
})
_WordLogger:AddButton('Clear History', function()
    _Options.wordhistory:SetValues({})
    u3:Notify('successfully cleared word history!', 3)
end)
_WordLogger:AddButton('Copy History', function()
    local v69, v70, v71 = ipairs(_Options.wordhistory.Values)
    local v72 = ''

    while true do
        local v73

        v71, v73 = v69(v70, v71)

        if v71 == nil then
            break
        end

        local _rbxassetidd = v73:match('rbxassetid://%d+')
        local _s = v73:match('^(.-)%s%[')

        if _rbxassetidd and _s then
            v72 = v72 .. ('["%s"] = "%s",\n'):format(_rbxassetidd, _s)
        end
    end

    setclipboard(v72)
    u3:Notify('Copied ' .. #_Options.wordhistory.Values .. ' words/soundids.', 3)
end)
_WordLogger:AddButton('Export History', function()
    local v76, v77, v78 = ipairs(_Options.wordhistory.Values)
    local v79 = ''

    while true do
        local v80

        v78, v80 = v76(v77, v78)

        if v78 == nil then
            break
        end

        local _rbxassetidd2 = v80:match('rbxassetid://%d+')
        local _s2 = v80:match('^(.-)%s%[')

        if _rbxassetidd2 and _s2 then
            v79 = v79 .. ('["%s"] = "%s",\n'):format(_rbxassetidd2, _s2)
        end
    end

    writefile('wordlog.txt', v79)
    u3:Notify('exported word history to wordlog.txt', 3)
end)
_WordLogger:AddButton('Copy Word', function()
    local _Value = _Options.wordhistory.Value

    if _Value and _Value ~= '' then
        local _s3 = _Value:match('^(.-)%s%[')

        if _s3 and _s3 ~= '' then
            setclipboard(_s3)
            u3:Notify('copied: ' .. _s3, 3)
        else
            u3:Notify('No word part.', 3)
        end
    else
        u3:Notify('Nothing selected.', 3)

        return
    end
end)
_WordLogger:AddButton('Copy SoundId', function()
    local _Value2 = _Options.wordhistory.Value

    if _Value2 and _Value2 ~= '' then
        local _rbxassetidd3 = _Value2:match('rbxassetid://%d+')

        if _rbxassetidd3 then
            setclipboard(_rbxassetidd3)
            u3:Notify('copied SoundId: ' .. _rbxassetidd3, 3)
        else
            u3:Notify('No SoundId found.', 3)
        end
    else
        u3:Notify('Nothing selected.', 3)

        return
    end
end)
_WordLogger:AddButton('Play Sound', function()
    local _Value3 = _Options.wordhistory.Value

    if _Value3 and _Value3 ~= '' then
        local _rbxassetidd4 = _Value3:match('rbxassetid://%d+')

        if _rbxassetidd4 then
            local _Sound = Instance.new('Sound')

            _Sound.SoundId = _rbxassetidd4
            _Sound.Volume = 3
            _Sound.Parent = workspace

            local v90 = _Sound

            _Sound.Play(v90)
            task.delay(5, function()
                if _Sound and _Sound:IsDescendantOf(workspace) then
                    _Sound:Stop()
                    _Sound:Destroy()
                end
            end)
            u3:Notify('playing ' .. _rbxassetidd4, 3)
        else
            u3:Notify('No SoundId found.', 3)
        end
    else
        u3:Notify('Nothing selected.', 3)

        return
    end
end)
_WordLogger:AddInput('soundidinput', {
    Text = 'play soundid',
    Default = '',
    Placeholder = 'enter soundid here',
    Numeric = false,
})
_WordLogger:AddButton('play soundid', function()
    local _Value4 = _Options.soundidinput.Value

    if _Value4 and _Value4 ~= '' then
        local _Sound2 = Instance.new('Sound')

        _Sound2.SoundId = _Value4
        _Sound2.Volume = 3
        _Sound2.Name = 'soundeffect'
        _Sound2.Parent = workspace

        local v93 = _Sound2

        _Sound2.Play(v93)
        task.delay(5, function()
            if _Sound2 and _Sound2:IsDescendantOf(workspace) then
                _Sound2:Stop()
                _Sound2:Destroy()
            end
        end)
        u3:Notify('playing soundid: ' .. _Value4, 3)
    else
        u3:Notify('please enter a soundid', 3)
    end
end)
_Toggles.autotype:OnChanged(function(p94)
    if not p94 then
        u20 = false
    end
end)
_Toggles.randompretypedelay:OnChanged(function(p95)
    _Options.pretypewait:SetVisible(not p95)
    _Options.maxpretypedelay:SetVisible(p95)
    _Options.minpretypedelay:SetVisible(p95)
end)
_Toggles.randomsubmitdelay:OnChanged(function(p96)
    _Options.enterdelay:SetVisible(not p96)
    _Options.maxsubmitdelay:SetVisible(p96)
    _Options.minsubmitdelay:SetVisible(p96)
end)
_Options.typingmode:OnChanged(function(p97)
    local v98 = p97 == 'Random'

    _Options.typingrange:SetVisible(v98)
    _Options.typingspeed:SetVisible(not v98)

    local v99 = _Options.typingrange.Value == 'Custom'
    local _custommin = _Options.custommin
    local _SetVisible = _custommin.SetVisible
    local v102

    if v98 then
        v102 = v99
    else
        v102 = v98
    end

    _SetVisible(_custommin, v102)

    local _custommax = _Options.custommax
    local _SetVisible2 = _custommax.SetVisible

    if not v98 then
        v99 = v98
    end

    _SetVisible2(_custommax, v99)
end)
_Options.typingrange:OnChanged(function(p105)
    local v106 = p105 == 'Custom'

    _Options.custommin:SetVisible(v106)
    _Options.custommax:SetVisible(v106)
end)
_Toggles.playemote:OnChanged(function(p107)
    if u25 then
        u25:Stop()
        u25:Destroy()

        u25 = nil
    end
    if p107 then
        local v108 = u37[_Options.emotedropdown.Value]

        if v108 then
            local _Character = _LocalPlayer.Character

            if _Character then
                _Character = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
            end
            if _Character then
                local _Animation = Instance.new('Animation')

                _Animation.AnimationId = 'rbxassetid://' .. v108
                u25 = _Character:LoadAnimation(_Animation)
                u25.Looped = true

                u25:Play()
                u25:AdjustSpeed(_Options.emotespeed.Value)
            else
                u3:Notify('no humanoid', 3)
            end
        else
            u3:Notify('invalid emote', 3)

            return
        end
    else
        return
    end
end)

local u111 = nil

_Toggles.autoducks:OnChanged(function(p112)
    if u111 then
        task.cancel(u111)

        u111 = nil
    end
    if p112 then
        u111 = task.spawn(function()
            while _Toggles.autoducks.Value do
                local v113, v114, v115 = pairs(workspace:WaitForChild('Map'):GetDescendants())

                while true do
                    local v116

                    v115, v116 = v113(v114, v115)

                    if v115 == nil then
                        break
                    end
                    if v116:IsA('ClickDetector') then
                        fireclickdetector(v116)
                        u3:Notify('Collected a Duck!', 5)
                        task.wait(0.1)
                    end
                end

                task.wait(1)
            end
        end)
    end
end)
_Toggles.adminui:OnChanged(function(p117)
    local _AdminUI = _LocalPlayer:WaitForChild('PlayerGui'):FindFirstChild('AdminUI')

    if _AdminUI and _LocalPlayer then
        _AdminUI.Enabled = p117
    end
end)

local function u124(p119)
    local v120 = math.floor(p119 / 60)
    local v121 = math.floor(v120 / 60)
    local v122 = p119 % 60
    local v123 = v120 % 60

    return string.format('%02d:%02d:%02d', v121, v123, v122)
end
local function u127(p125)
    if p125 and p125 ~= '' then
        if _Options.typingmethod and _Options.typingmethod.Value then
            if _Options.typingmethod.Value ~= 'Remote' then
                local v126 = u46[p125:lower()]

                if v126 then
                    keypress(v126)
                    keyrelease(v126)
                end
            else
                return
            end
        else
            return
        end
    else
        return
    end
end
local function u130(p128, p129)
    if _Toggles.autotypo.Value then
        if _Toggles.notypoinfirst.Value and p128 <= math.floor(p129 * 0.2) then
            return false
        else
            return math.random() < _Options.typoprob.Value / 100
        end
    else
        return false
    end
end
local function u132()
    local _Value5 = _Toggles.fullwordtoggle.Value

    if _Value5 then
        _Value5 = math.random(0, 100) <= _Options.fullwordchance.Value
    end

    return _Value5
end
local function u135(p133)
    local v134 = u47[p133:lower()]

    if v134 and #v134 > 0 then
        return v134[math.random(1, #v134)]
    else
        return string.char(math.random(97, 122))
    end
end
local function u201(p136)
    u32 = u32 + 1

    local u137 = u32

    local function u139()
        local v138

        if u137 ~= u32 or u19 ~= p136 then
            v138 = false
        else
            v138 = _Toggles.autotype.Value
        end

        return v138
    end
    local function v140()
        while not u24 do
            if not u139() then
                return false
            end

            task.wait(0.02)
        end

        return u139()
    end
    local function u144()
        if not _Toggles.randompretypedelay.Value then
            return _Options.pretypewait.Value or 1.2
        end

        local v141 = _Options.minpretypedelay.Value or 1.15
        local v142 = _Options.maxpretypedelay.Value or 2

        if v142 < v141 then
            local v143 = v142

            v142 = v141
            v141 = v143
        end

        return math.random(math.floor(v141 * 100), math.floor(v142 * 100)) / 100
    end
    local function v148()
        local v145 = u144()
        local v146 = os.clock() + v145

        while os.clock() < v146 do
            if not (u139() and u24) then
                return false
            end

            task.wait(0.02)
        end

        local v147 = u139()

        if v147 then
            v147 = u24
        end

        return v147
    end
    local function v152()
        if _Toggles.randomsubmitdelay.Value then
            local v149 = _Options.minsubmitdelay.Value or 0.1
            local v150 = _Options.maxsubmitdelay.Value or 0.5

            if v150 < v149 then
                local v151 = v150

                v150 = v149
                v149 = v151
            end

            task.wait(math.random(math.floor(v149 * 100), math.floor(v150 * 100)) / 100)
        else
            task.wait(_Options.enterdelay.Value or 0)
        end
    end
    local function v159(p153)
        if p153 == 'Static' then
            task.wait(_Options.typingspeed.Value)
        else
            local v154, v155

            if _Options.typingrange.Value ~= 'Custom' then
                local _dd, v157 = _Options.typingrange.Value:match('([%d%.]+) %~ ([%d%.]+)')

                v154 = tonumber(_dd) or 0.01
                v155 = tonumber(v157) or 0.3
            else
                v154 = _Options.custommin.Value
                v155 = _Options.custommax.Value
            end
            if v155 >= v154 then
                local v158 = v154

                v154 = v155
                v155 = v158
            end

            task.wait(math.random(math.floor(v155 * 100), math.floor(v154 * 100)) / 100)
        end
    end

    if not v140() then
        return
    end
    if not v148() then
        return
    end
    if u21 then
        return
    end

    u21 = true

    local v160 = _Options.typingmode.Value or 'Static'
    local v161 = _Options.typomethod.Value or 'Correct Letter + Typo'
    local v162 = _Options.typoamount.Value or 1
    local v163 = _Options.typingmethod.Value or 'VIM (best)'
    local v164 = 0
    local v165 = _Options.failmethod.Value or 'Enter Early'
    local _Value6 = _Toggles.forcewrong.Value

    if _Value6 then
        _Value6 = u23 + 1 >= _Options.roundlimit.Value
    end

    local v167 = tonumber(_Options.maxlettersaftertypo.Value) or 1

    u23 = u23 + 1

    if v163 == 'VIM (best)' then
        local _TextBox3 = _LocalPlayer.PlayerGui:WaitForChild('Type'):WaitForChild('TextBox')

        _TextBox3.Text = ''

        task.wait(0.05)

        local v169 = u139
        local v170 = 1
        local v171 = ''

        while v170 <= #p136 and (v169() and u24) do
            local v172 = p136
            local v173 = p136.sub(v172, v170, v170)

            if not v173 or v173 == '' then
                break
            end

            local v174 = v164 < v162 and _Toggles.autotypo.Value

            if v174 then
                v174 = u130(v170, #p136)
            end
            if v174 then
                v164 = v164 + 1

                if u132() then
                    _TextBox3.Text = ''

                    task.wait(_Options.typoresumedelay.Value or 0.2)

                    v170 = 1
                    v171 = ''
                else
                    local v175 = u135(v173)
                    local v176

                    if v161 == 'Correct Letter + Typo' then
                        v176 = v171 .. v173 .. v175
                        _TextBox3.Text = v176
                    else
                        v176 = v171 .. v175
                        _TextBox3.Text = v176
                    end
                    if _Toggles.continueaftertypo.Value and v170 + v167 <= #p136 then
                        for v177 = 1, v167 do
                            v176 = v176 .. p136:sub(v170 + v177, v170 + v177)
                            _TextBox3.Text = v176

                            v159(v160)
                        end

                        task.wait(_Options.typobackspacedelay.Value)

                        v171 = v176:sub(1, #v176 - v167 - (v161 == 'Correct Letter + Typo' and 2 or 1))
                        _TextBox3.Text = v171

                        if v161 ~= 'Correct Letter + Typo' then
                            v171 = v171 .. v173
                            _TextBox3.Text = v171
                        end

                        task.wait(_Options.typoresumedelay.Value or 0.2)
                    else
                        task.wait(_Options.typobackspacedelay.Value)

                        v171 = v176:sub(1, #v176 - (v161 == 'Correct Letter + Typo' and 2 or 1))
                        _TextBox3.Text = v171

                        if v161 ~= 'Correct Letter + Typo' then
                            v171 = v171 .. v173
                            _TextBox3.Text = v171
                        end

                        task.wait(_Options.typoresumedelay.Value or 0.2)
                    end
                end
            else
                v171 = v171 .. v173
                _TextBox3.Text = v171
            end

            v159(v160)

            v170 = v170 + 1
        end

        if v169() then
            if not _Toggles.dontenterword.Value then
                v152()

                if _Value6 then
                    if v165 == 'Enter Early' then
                        local v178 = p136:sub(1, math.max(1, math.floor(#p136 * 0.6)))

                        _Events.PlayerText:FireServer(v178, workspace:GetServerTimeNow(), true)
                    else
                        _Events.PlayerText:FireServer(p136 .. u135(p136:sub(-1, -1)), workspace:GetServerTimeNow(), true)
                    end
                else
                    _Events.PlayerText:FireServer(p136, workspace:GetServerTimeNow(), true)
                end
            end

            u21 = false
        else
            u21 = false
        end
    elseif v163 == 'Remote' then
        local v179 = u139
        local v180 = 1
        local v181 = ''

        while v180 <= #p136 and (v179() and u24) do
            local v182 = p136
            local v183 = p136.sub(v182, v180, v180)

            if not v183 or v183 == '' then
                break
            end

            local v184 = v164 < v162 and _Toggles.autotypo.Value

            if v184 then
                v184 = u130(v180, #p136)
            end
            if v184 then
                v164 = v164 + 1

                if u132() then
                    v181 = ''

                    _Events.PlayerText:FireServer(v181, workspace:GetServerTimeNow(), false)
                    _Events.UpdateMonitorText:FireServer(v181)
                    task.wait(_Options.typoresumedelay.Value or 0.2)

                    v180 = 1
                else
                    local v185 = u135(v183)
                    local v186

                    if v161 == 'Correct Letter + Typo' then
                        v186 = v181 .. v183 .. v185

                        _Events.PlayerText:FireServer(v186, workspace:GetServerTimeNow(), false)
                        _Events.UpdateMonitorText:FireServer(v186)
                    else
                        v186 = v181 .. v185

                        _Events.PlayerText:FireServer(v186, workspace:GetServerTimeNow(), false)
                        _Events.UpdateMonitorText:FireServer(v186)
                    end
                    if _Toggles.continueaftertypo.Value and v180 + v167 <= #p136 then
                        for v187 = 1, v167 do
                            v186 = v186 .. p136:sub(v180 + v187, v180 + v187)

                            _Events.PlayerText:FireServer(v186, workspace:GetServerTimeNow(), false)
                            _Events.UpdateMonitorText:FireServer(v186)
                            v159(v160)
                        end

                        task.wait(_Options.typobackspacedelay.Value)

                        v181 = v186:sub(1, #v186 - v167 - (v161 == 'Correct Letter + Typo' and 2 or 1))

                        _Events.PlayerText:FireServer(v181, workspace:GetServerTimeNow(), false)
                        _Events.UpdateMonitorText:FireServer(v181)

                        if v161 ~= 'Correct Letter + Typo' then
                            v181 = v181 .. v183

                            _Events.PlayerText:FireServer(v181, workspace:GetServerTimeNow(), false)
                            _Events.UpdateMonitorText:FireServer(v181)
                        end

                        task.wait(_Options.typoresumedelay.Value or 0.2)
                    else
                        task.wait(_Options.typobackspacedelay.Value)

                        v181 = v186:sub(1, #v186 - (v161 == 'Correct Letter + Typo' and 2 or 1))

                        _Events.PlayerText:FireServer(v181, workspace:GetServerTimeNow(), false)
                        _Events.UpdateMonitorText:FireServer(v181)

                        if v161 ~= 'Correct Letter + Typo' then
                            v181 = v181 .. v183

                            _Events.PlayerText:FireServer(v181, workspace:GetServerTimeNow(), false)
                            _Events.UpdateMonitorText:FireServer(v181)
                        end

                        task.wait(_Options.typoresumedelay.Value or 0.2)
                    end
                end
            else
                v181 = v181 .. v183

                _Events.PlayerText:FireServer(v181, workspace:GetServerTimeNow(), false)
                _Events.UpdateMonitorText:FireServer(v181)
            end

            v159(v160)

            v180 = v180 + 1
        end

        if v179() then
            if not _Toggles.dontenterword.Value then
                v152()

                if _Value6 then
                    if v165 == 'Enter Early' then
                        local v188 = p136:sub(1, math.max(1, math.floor(#p136 * 0.6)))

                        _Events.PlayerText:FireServer(v188, workspace:GetServerTimeNow(), true)
                        _Events.UpdateMonitorText:FireServer(v188)
                    else
                        local v189 = p136 .. u135(p136:sub(-1, -1))

                        _Events.PlayerText:FireServer(v189, workspace:GetServerTimeNow(), true)
                        _Events.UpdateMonitorText:FireServer(v189)
                    end
                else
                    _Events.PlayerText:FireServer(p136, workspace:GetServerTimeNow(), true)
                    _Events.UpdateMonitorText:FireServer(p136)
                end
            end

            u21 = false
        else
            u21 = false
        end
    else
        local v190 = u139
        local v191 = 0
        local v192 = ''

        while v191 < #p136 and (v190() and u24) do
            v191 = v191 + 1

            local v193 = p136
            local v194 = p136.sub(v193, v191, v191)

            if not v194 or v194 == '' then
                break
            end

            local v195 = v164 < v162 and _Toggles.autotypo.Value

            if v195 then
                v195 = u130(v191, #p136)
            end
            if v195 then
                v164 = v164 + 1

                if u132() then
                    for _ = 1, #v192 do
                        u127('backspace')
                        task.wait(_Options.typobackspacedelay.Value / 2)
                    end

                    task.wait(_Options.typoresumedelay.Value or 0.2)

                    v191 = 0
                    v192 = ''
                elseif v161 == 'Correct Letter + Typo' then
                    u127(v194)
                    u127(u135(v194))

                    if _Toggles.continueaftertypo.Value and v191 + v167 <= #p136 then
                        for v196 = 1, v167 do
                            u127(p136:sub(v191 + v196, v191 + v196))
                            v159(v160)
                        end

                        task.wait(_Options.typobackspacedelay.Value)

                        for _ = 1, v167 + 2 do
                            u127('backspace')
                            task.wait(_Options.typobackspacedelay.Value / 2)
                        end

                        v192 = v192 .. v194

                        task.wait(_Options.typoresumedelay.Value or 0.2)
                    else
                        task.wait(_Options.typobackspacedelay.Value)
                        u127('backspace')

                        v192 = v192 .. v194

                        task.wait(_Options.typoresumedelay.Value or 0.2)
                    end
                else
                    u127(u135(v194))

                    if _Toggles.continueaftertypo.Value and v191 + v167 <= #p136 then
                        for v197 = 1, v167 do
                            u127(p136:sub(v191 + v197, v191 + v197))
                            v159(v160)
                        end

                        task.wait(_Options.typobackspacedelay.Value)

                        for _ = 1, v167 + 1 do
                            u127('backspace')
                            task.wait(_Options.typobackspacedelay.Value / 2)
                        end

                        u127(v194)

                        v192 = v192 .. v194

                        task.wait(_Options.typoresumedelay.Value or 0.2)
                    else
                        task.wait(_Options.typobackspacedelay.Value)
                        u127('backspace')
                        u127(v194)

                        v192 = v192 .. v194

                        task.wait(_Options.typoresumedelay.Value or 0.2)
                    end
                end
            else
                u127(v194)

                v192 = v192 .. v194
            end

            v159(v160)
        end

        if v190() and u24 then
            if not _Toggles.dontenterword.Value then
                v152()

                if _Value6 then
                    if v165 == 'Enter Early' then
                        local v198 = p136:sub(1, math.max(1, math.floor(#p136 * 0.6)))

                        for v199 = 1, #v198 do
                            u127(v198:sub(v199, v199))
                            v159(v160)
                        end

                        u127('enter')
                    else
                        for v200 = 1, #p136 do
                            u127(p136:sub(v200, v200))
                            v159(v160)
                        end

                        u127(u135(p136:sub(-1, -1)))
                        u127('enter')
                    end
                else
                    u127('enter')
                end
            end

            u21 = false
        end

        return
    end
end
local function u204(p202)
    if u19 ~= p202 then
        u19 = p202

        _CurrentWordNone:SetText('Current Word: ' .. p202)

        if _Toggles.autosayword.Value then
            task.spawn(function()
                local v203 = p202

                task.wait(_Options.sayworddelay.Value)

                if u19 == v203 and _Toggles.autosayword.Value then
                    _TextChatService.TextChannels.RBXGeneral:SendAsync(v203)
                    u3:Notify('said: ' .. v203, 3)
                end
            end)
        end
        if _Toggles.autopasteword.Value then
            task.spawn(function()
                task.wait(_Options.pasteworddelay.Value)

                if _LocalPlayer.PlayerGui:FindFirstChild('Type'):FindFirstChild('TextBox').Text ~= u19 then
                    _LocalPlayer.PlayerGui:FindFirstChild('Type'):FindFirstChild('TextBox').Text = ''

                    repeat
                        _LocalPlayer.PlayerGui:FindFirstChild('Type'):FindFirstChild('TextBox').Text = u19

                        task.wait()
                        _LocalPlayer.PlayerGui:FindFirstChild('Type'):FindFirstChild('TextBox'):CaptureFocus()
                    until _LocalPlayer.PlayerGui:FindFirstChild('Type'):FindFirstChild('TextBox').Text == u19 or (_LocalPlayer.PlayerGui:FindFirstChild('Type'):FindFirstChild('TextBox').Text == string.lower(u19) or _LocalPlayer.PlayerGui:FindFirstChild('Type'):FindFirstChild('TextBox').Text == '')

                    _LocalPlayer.PlayerGui:FindFirstChild('Type'):FindFirstChild('TextBox'):CaptureFocus()
                    u3:Notify('pasted: ' .. u19, 3)
                end
            end)
        end
        if _Toggles.autotype.Value then
            u201(p202)
        end
    end
end
local function u209()
    if _Toggles.panicmode.Value and tick() - u29 > 5 then
        u29 = tick()

        local v205, v206, v207 = pairs(u3.Toggles)

        while true do
            local v208

            v207, v208 = v205(v206, v207)

            if v207 == nil then
                break
            end

            v208:SetValue(false)
        end
    end
end
local function u218(p210)
    u3:Notify(p210, 3)
    u209()

    if toggles.serverhoponpanic.Value then
        local v212, v213 = pcall(function()
            local v211 = ('https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100'):format(game.PlaceId)

            return _HttpService:JSONDecode((game:HttpGet(v211)))
        end)

        if v212 and (v213 and v213.data) then
            local v214, v215, v216 = ipairs(v213.data)

            while true do
                local u217

                v216, u217 = v214(v215, v216)

                if v216 == nil then
                    break
                end
                if u217.playing < u217.maxPlayers and u217.id ~= game.JobId then
                    if u30 then
                        u30('loadstring(game:HttpGet("https://raw.githubusercontent.com/decryp1/Spelling-Bee-Script/refs/heads/main/spelling%20bee%20script"))()')
                    end

                    for _ = 1, u31 do
                        if pcall(function()
                            game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, u217.id, _LocalPlayer)
                        end) then
                            return
                        end

                        task.wait(1)
                    end

                    u3:Notify('teleport failed multiple times.', 3)

                    return
                end
            end
        end
        if u30 then
            u30('loadstring(game:HttpGet("https://raw.githubusercontent.com/decryp1/Spelling-Bee-Script/refs/heads/main/spelling%20bee%20script"))()')
        end

        game:GetService('TeleportService'):Teleport(game.PlaceId)
    end
end
local function u222(p219)
    local _Name = p219.Name
    local v221 = _Name:lower()

    if (u43[_Name] or (v221:match('bean') or (v221:match('pyxl') or v221:match('pixel')))) and (_Toggles.antimod.Value and _Name ~= game.Players.LocalPlayer.Name) then
        u218('mod detected: ' .. _Name)
    end
end
local function u230(p223, p224)
    if not _Toggles.chatwatch.Value then
        return
    end

    local v225 = p224:lower()
    local v226, v227, v228 = ipairs(u44)

    while true do
        local v229

        v228, v229 = v226(v227, v228)

        if v228 == nil then
            break
        end
        if v225:find(v229) then
            u3:Notify(p223.Name .. ' said: ' .. p224 .. ' | trigger: ' .. v229, 3)

            if _Toggles.serverhoponchat.Value then
                u218('trigger word from ' .. p223.Name)
            else
                u209()
            end

            break
        end
    end
end
local function u237(p231)
    local _Values = _Options.wordhistory.Values
    local v233, v234, v235 = ipairs(_Values)

    while true do
        local v236

        v235, v236 = v233(v234, v235)

        if v235 == nil then
            break
        end
        if v236 == p231 then
            return
        end
    end

    table.insert(_Values, 1, p231)
    _Options.wordhistory:SetValues(_Values)
end
local function u240(p238)
    if u34 then
        u34:Disconnect()
    end

    u33 = p238
    u34 = _Events.UpdateMonitorText.OnClientEvent:Connect(function(p239)
        if _Toggles.logwords.Value and u33 then
            if p239 and p239 ~= '' then
                u237(('%s [%s]'):format(p239, u33))

                u33 = nil

                if u34 then
                    u34:Disconnect()

                    u34 = nil
                end
            end
        else
            return
        end
    end)

    task.delay(5, function()
        if u33 == p238 then
            u33 = nil

            if u34 then
                u34:Disconnect()

                u34 = nil
            end
        end
    end)
end

_Events:WaitForChild('IsPlayerTurn').OnClientEvent:Connect(function(p241)
    u24 = p241

    if p241 then
        u22 = u22 + 1

        _TotalTypedWords0:SetText('Total Typed Words: ' .. tostring(u22))
    end
end)

local u242 = nil
local u243 = ''
local u244 = 0
local u245 = workspace.Map:FindFirstChild('Parts') and workspace.Map.Parts:FindFirstChild('Monitor') and (workspace.Map.Parts.Monitor:FindFirstChild('Main') and workspace.Map.Parts.Monitor.Main:FindFirstChild('SurfaceGui'))

if u245 then
    u245 = workspace.Map.Parts.Monitor.Main.SurfaceGui:FindFirstChild('BottomText')
end

_LocalPlayer.PlayerGui.DescendantAdded:Connect(function(p246)
    if p246.Name == 'TextBox' and p246:FindFirstAncestor('Type') then
        _TextBox = p246

        if _Toggles.removetextboxrestrictions.Value and u36 then
            local v247 = _TextBox
            local v248, v249, v250 = pairs(u36(v247:GetPropertyChangedSignal('Text')))

            while true do
                local v251

                v250, v251 = v248(v249, v250)

                if v250 == nil then
                    break
                end

                v251:Disable()
                v251:Disconnect()
            end
        end
    end
end)
_LocalPlayer.PlayerGui.DescendantRemoving:Connect(function(p252)
    if p252.Name == 'TextBox' then
        local _Type = _LocalPlayer.PlayerGui:FindFirstChild('Type')

        if _Type then
            _Type = _LocalPlayer.PlayerGui.Type:FindFirstChild('TextBox')
        end

        _TextBox = _Type

        if _Toggles.removetextboxrestrictions.Value and u36 then
            local v254 = _TextBox
            local v255, v256, v257 = pairs(u36(v254:GetPropertyChangedSignal('Text')))

            while true do
                local v258

                v257, v258 = v255(v256, v257)

                if v257 == nil then
                    break
                end

                v258:Disable()
                v258:Disconnect()
            end
        end
    end
end)
workspace.ChildAdded:Connect(function(p259)
    if p259.Name == 'Map' then
        local v260 = p259:FindFirstChild('Parts') and p259.Parts:FindFirstChild('Monitor') and (p259.Parts.Monitor:FindFirstChild('Main') and p259.Parts.Monitor.Main:FindFirstChild('SurfaceGui'))

        if v260 then
            v260 = p259.Parts.Monitor.Main.SurfaceGui:FindFirstChild('BottomText')
        end

        u245 = v260
    end
end)
workspace.ChildRemoved:Connect(function(p261)
    if p261.Name == 'Map' then
        local v262 = workspace:FindFirstChild('Map') and (workspace.Map:FindFirstChild('Parts') and workspace.Map.Parts:FindFirstChild('Monitor') and (workspace.Map.Parts.Monitor:FindFirstChild('Main') and workspace.Map.Parts.Monitor.Main:FindFirstChild('SurfaceGui')))

        if v262 then
            v262 = workspace.Map.Parts.Monitor.Main.SurfaceGui:FindFirstChild('BottomText')
        end

        u245 = v262
    end
end)

local u263 = {}
local u264 = 10
local u265 = 0
local u266 = 0
local u267 = 0

spawn(function()
    while game:GetService('RunService').PreRender:Wait() do
        if not (_TextBox and _TextBox.Parent) then
            local _Type2 = _LocalPlayer.PlayerGui:FindFirstChild('Type')

            if _Type2 then
                _Type2 = _LocalPlayer.PlayerGui.Type:FindFirstChild('TextBox')
            end

            _TextBox = _Type2
        end
        if _TextBox and (_TextBox.Text and _TextBox.Text ~= '') then
            local _Text = _TextBox.Text
            local v270 = u19 or _Text
            local v271 = #v270
            local v272 = #_Text
            local v273 = v270:sub(1, v272):upper()
            local v274 = _Text:upper()

            _TypedWord0:SetText('Typed Word: ' .. (v272 <= v271 and v274 == v273 and '<font color="rgb(0, 255, 0)">' .. _Text .. '</font>' or '<font color="rgb(255, 0, 0)">' .. _Text .. '</font>'))
            _CharactersLeftUND:SetText('Characters Left: ' .. tostring(v271 - v272))

            local v275 = tick()
            local v276 = 0

            if u265 < v272 then
                table.insert(u263, v275)

                u265 = v272

                if u264 < #u263 then
                    table.remove(u263, 1)
                end
            end
            if #u263 > 1 then
                local v277 = v275 - u263[1]

                if v277 > 0 then
                    local v278 = v272 / 5 / (v277 / 60)

                    v276 = v278 > 400 and 400 or v278
                    u266 = v276
                end
            end

            _AverageWPM0:SetText('Average WPM: ' .. string.format('%.0f', v276))
        else
            local v279 = tick()

            if u267 == 0 and u266 > 0 then
                u267 = v279 + 3
            end
            if v279 >= u267 then
                _AverageWPM0:SetText('Average WPM: 0')

                u267 = 0
                u266 = 0
                u263 = {}
                u265 = 0
            else
                _AverageWPM0:SetText('Average WPM: ' .. string.format('%.0f', u266))
            end

            _TypedWord0:SetText('Typed Word: N/A')
            _CharactersLeftUND:SetText('Characters Left: N/A')
        end
    end
end)

local v280 = getgc
local v281 = debug.getinfo or getinfo

if not (debug.getupvalue or getupvalue) then
    local _ = getupval
end

local v282 = debug.getconstants or (getconstants or getconsts)
local v283 = is_synapse_function or issentinelclosure or (is_protosmasher_closure or is_sirhurt_closure or (istempleclosure or checkclosure))
local v284 = islclosure or is_l_closure

if not v284 then
    local v285 = iscclosure

    v284 = v285 and function(p286)
        return not iscclosure(p286)
    end or v285
end

local v287 = hookmetamethod
local v288 = hookfunction
local u289 = rawequal or (raw_equal or rawequals)
local u290 = getnamecallmethod or get_name_call_method or (getnamecall or getNamecallMethod)

if v280 and (u289 and (v281 and (v282 and (v283 and (v284 and (v287 and v288)))))) then
    u3:Notify('All executor requirements have been met!', 5)
else
    u3:Notify('Your executor may not support this script.', 5)
end
if v287 and (v288 and u289) then
    local _ = hookmetamethod(game, '__namecall', function(p291, ...)
        local v292 = u290()

        if (u289(p291, _PlayerText) or u289(p291, _UpdateMonitorText)) and (v292 == 'FireServer' and (_Toggles.alwayscorrectletter.Value and u24)) then
            local v293 = {...}
            local v294 = v293[1]
            local _ = v293[2]
            local v295 = v293[3]
            local v296 = u19 or (_LocalPlayer.PlayerGui.Type and (_LocalPlayer.PlayerGui.Type.TextBox and _LocalPlayer.PlayerGui.Type.TextBox.Text) or '')

            if not v296 or v296 == '' then
                return u242(p291, ...)
            end

            local v297 = v296:upper()
            local v298 = tostring(v294):upper()
            local v299 = v297:sub(1, math.clamp(#v298, 1, #v297))

            if v298 == '' and (not v295 and tick() - u244 < 0.3) then
                return
            end
            if u289(p291, _UpdateMonitorText) then
                if u245 and _TextBox then
                    v293[1] = v299

                    local v300 = v299:sub(1, 1) .. v299:sub(2):lower()

                    u245.Text = v300
                    _TextBox.Text = v300
                end

                return u242(p291, unpack(v293))
            end
            if u289(p291, _PlayerText) then
                if u245 and _TextBox then
                    if #v298 > #v297 then
                        v293[1] = v297
                        v293[3] = true

                        _UpdateMonitorText:FireServer(v297)

                        u243 = ''
                        u244 = tick()
                    else
                        v293[1] = v297:sub(1, #v298)

                        _UpdateMonitorText:FireServer(v293[1])

                        u243 = v293[1]
                    end
                    if v295 and v293[1] ~= v297 then
                        v293[3] = false
                    end

                    local v301 = u243 ~= '' and u243:sub(1, 1) .. u243:sub(2):lower() or v297:sub(1, 1) .. v297:sub(2):lower()

                    u245.Text = v301
                    _TextBox.Text = v301

                    table.insert(u263, tick())

                    if u264 < #u263 then
                        table.remove(u263, 1)
                    end
                end

                return u242(p291, unpack(v293))
            end
        end

        return u242(p291, ...)
    end)
end

game.Players.PlayerAdded:Connect(function(p302)
    u222(p302)
    p302.Chatted:Connect(function(p303)
        if toggles.checkmessages.Value then
            u230(p302, p303)
        end
    end)
end)

local v304, v305, v306 = ipairs(game:GetChildren())
local u307 = _Toggles
local u308 = u237
local u309 = _TotalTypedWords0

while true do
    local v310

    v306, v310 = v304(v305, v306)

    if v306 == nil then
        break
    end

    local v311, v312, v313 = ipairs(v310:GetDescendants())

    while true do
        local v314

        v313, v314 = v311(v312, v313)

        if v313 == nil then
            break
        end
        if v314:IsA('Sound') and v314.Playing then
            local v315 = tostring(v314.SoundId)

            if v315 == 'rbxassetid://12222253' then
                local v316 = 0

                u309:SetText('Total Typed Words: 0')

                u22 = v316
            end
            if u45[v315] and v315 ~= u18 then
                u204(u45[v315])

                u18 = v315
            end
        end
    end
end

local v317, v318, v319 = ipairs(game:GetChildren())

while true do
    local v320

    v319, v320 = v317(v318, v319)

    if v319 == nil then
        break
    end

    v320.DescendantAdded:Connect(function(p321)
        if p321:IsA('Sound') then
            p321:GetPropertyChangedSignal('Playing'):Connect(function()
                if p321.Playing then
                    local v322 = tostring(p321.SoundId)

                    if v322 == 'rbxassetid://12222253' then
                        u22 = 0

                        u309:SetText('Total Typed Words: ' .. tostring(u22))
                    end
                    if u307.logwords.Value and not u42[v322] then
                        local v323 = u45[v322]

                        if v323 then
                            u308(('%s [%s]'):format(v323, v322))

                            u33 = nil

                            if u34 then
                                u34:Disconnect()

                                u34 = nil
                            end
                        else
                            u33 = v322

                            u240(v322)
                            u308(('Unknown [%s]'):format(v322))
                        end
                    end
                    if u45[v322] and v322 ~= u18 then
                        u18 = v322

                        u204(u45[v322])
                    end
                end
            end)
        end
    end)
end

task.spawn(function()
    while task.wait(1) do
        u53:SetText('Current Time: ' .. os.date('%X', os.time()))
        _Runtime000000:SetText('Runtime: ' .. u124(os.time() - u26))
        _PlayersLoading:SetText('Players: ' .. tostring(#game:GetService('Players'):GetPlayers()))
    end
end)

local v324, v325 = pcall(function()
    return _MarketplaceService:GetProductInfo(game.PlaceId)
end)

if v324 then
    _GameNameLoading:SetText('Game Name: ' .. v325.Name)
else
    _GameNameLoading:SetText('Game Name: Unknown')
end

local u326 = _RunService.RenderStepped:Connect(function()
    u3:SetWatermark(('Current Word: %s'):format(u19 or 'None'))
end)
local _Menu = v7.uisettings:AddLeftGroupbox('Menu', 'menu')

_Menu:AddButton('Unload', function()
    local v328, v329, v330 = pairs(u3.Toggles)

    while true do
        local v331

        v330, v331 = v328(v329, v330)

        if v330 == nil then
            break
        end

        v331:SetValue(false)
    end

    u3:SetWatermarkVisibility(false)
    u326:Disconnect()

    u326 = nil

    u3:Unload()
end)
_Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
    Default = 'End',
    NoUI = true,
    Text = 'Menu keybind',
})
_Menu:AddDropdown('DPIScale', {
    Text = 'DPI Scale',
    Values = {
        '25',
        '50',
        '75',
        '80',
        '85',
        '90',
        '95',
        '100',
        '125',
        '150',
        '175',
        '200',
    },
    Default = '100',
    Callback = function(p332)
        u3:SetDPIScale(tonumber(p332))
    end,
})
_Menu:AddToggle('CustomCursor', {
    Text = 'Custom Cursor',
    Default = false,
    Callback = function(p333)
        u3.ShowCustomCursor = p333
    end,
}):AddKeyPicker('CustomCursorkey', {
    Default = '',
    Text = 'custom cursor',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_Menu:AddToggle('KeybindPanel', {
    Text = 'Keybind Menu',
    Default = false,
    Callback = function(p334)
        u3.KeybindFrame.Visible = p334
    end,
}):AddKeyPicker('KeybindPanelkey', {
    Default = '',
    Text = 'keybind menu',
    Mode = 'Toggle',
    SyncToggleState = true,
})
_Menu:AddToggle('minimode', {
    Text = 'Mini Mode',
    Tooltip = 'lets you see the current word in a miniature menu, rather than the big ui!',
    Default = false,
    Callback = function(p335)
        u3:SetWatermarkVisibility(p335)
    end,
}):AddKeyPicker('minimodekey', {
    Default = '',
    Text = 'mini mode',
    Mode = 'Toggle',
    SyncToggleState = true,
})

u3.ToggleKeybind = u3.Options.MenuKeybind

v4:SetLibrary(u3)
v5:SetLibrary(u3)
v5:IgnoreThemeSettings()
v5:SetIgnoreIndexes({
    'MenuKeybind',
})
v4:SetFolder('herklespellingbee')
v5:SetFolder('herklespellingbee')
v5:BuildConfigSection(v7.uisettings)
v4:ApplyToTab(v7.uisettings)
v5:LoadAutoloadConfig()
u3:Notify('Herkle Hub FREE Successfully Loaded. Thanks For Executing, ' .. _LocalPlayer.Name .. '!', 10)

local v336 = game.Workspace:GetServerTimeNow() - v1

firesignal(game:GetService('ReplicatedStorage').Events.ChatMessage.OnClientEvent, string.format('<font color="rgb(75,55,125)">[Herkle Hub] </font>Loaded Successfully In %.2f Seconds!', v336))

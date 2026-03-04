
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local u2 = 'https://api.cbv2.workers.dev/'
local v3 = u1
local u4 = u1.CreateWindow(v3, {
    Name = 'SaturnBypasser v1.21',
    Icon = 'orbit',
    LoadingTitle = 'Limits? pfft',
    LoadingSubtitle = 'by Sentinelity and .0X002.',
    Theme = 'Default',
    DisableRayfieldPrompts = true,
    DisableBuildWarnings = true,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'chatbypasser',
    },
    Discord = {
        Enabled = false,
        Invite = 'chatbypasser',
        RememberJoins = false,
    },
    KeySystem = true,
    KeySettings = {
        Title = 'SaturnBypasser',
        Subtitle = 'Key System',
        Note = 'Join discord.gg/ZRJXQ7FZSS for key',
        FileName = 'Key',
        SaveKey = false,
        GrabKeyFromSite = false,
        Key = {
            'scateater',
        },
    },
})
local u5 = {
    Toxic = {
        {
            name = 'ez, get shit on',
            message = 'ez,\4get\4sh\u{131}\u{307}t\4on',
        },
        {
            name = 'you fucking suck at thi\u{307}s game',
            message = 'you\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4suc\u{307}k\4at\4th\u{131}\u{307}s\4game',
        },
        {
            name = 'say that shit irl',
            message = 'say\4that\4sh\u{131}\u{307}t\004\u{131}\u{307}r\u{307}l',
        },
        {
            name = "i'd fucking destroy you",
            message = "\u{131}\u{307}'d\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4destr\u{307}oy\4you",
        },
        {
            name = "say that shit again, i'll fucking clap you",
            message = "say\4that\4sh\u{131}\u{307}t\4aga\u{131}\u{307}n,\004\u{131}\u{307}'ll\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4c\u{307}lap\4you",
        },
        {
            name = "'rematch' cries the unskilled fag",
            message = "'r\u{307}ematc\u{307}h'\4c\u{307}r\u{307}\u{131}\u{307}es\4the\4unsk\u{131}\u{307}lled\4f\u{307}ag",
        },
        {
            name = 'you saying that shit as if you wi\u{307}ll do somethi\u{307}ng',
            message = 'you\4say\u{131}\u{307}ng\4that\4sh\u{131}\u{307}t\4as\004\u{131}\u{307}f\u{307}\4you\4w\u{131}\u{307}ll\4do\4someth\u{131}\u{307}ng',
        },
        {
            name = 'keep talki\u{307}ng shit, see what happens',
            message = 'keep\4talk\u{131}\u{307}ng\4sh\u{131}\u{307}t,\4see\4what\4happens',
        },
        {
            name = 'nah this bitch sucks ass',
            message = 'nah\4th\u{131}\u{307}s\4b\u{131}\u{307}tc\u{307}h\4suc\u{307}ks\4ass',
        },
        {
            name = 'you suck so fucking bad omg',
            message = 'you\4suc\u{307}k\4so\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4bad\4omg',
        },
        {
            name = 'im gonna clap your cheeks',
            message = '\u{131}\u{307}m\4gonna\4c\u{307}lap\4your\u{307}\4c\u{307}heeks',
        },
        {
            name = "you're actually so fucking ass at thi\u{307}s game",
            message = "you'r\u{307}e\4ac\u{307}tually\4so\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4ass\4at\4th\u{131}\u{307}s\4game",
        },
        {
            name = 'holy shit you suck so bad',
            message = 'holy\4sh\u{131}\u{307}t\4you\4suc\u{307}k\4so\4bad',
        },
        {
            name = 'what kind of shitty ai\u{307}m i\u{307}s thi\u{307}s',
            message = 'what\4k\u{131}\u{307}nd\4of\u{307}\4sh\u{131}\u{307}tty\4a\u{131}\u{307}m\004\u{131}\u{307}s\4th\u{131}\u{307}s',
        },
        {
            name = 'bitch really has fake korblox',
            message = 'b\u{131}\u{307}tc\u{307}h\4r\u{307}eally\4has\4f\u{307}ake\4kor\u{307}blox',
        },
        {
            name = 'bitch really has fake headless',
            message = 'b\u{131}\u{307}tc\u{307}h\4r\u{307}eally\4has\4f\u{307}ake\4headless',
        },
        {
            name = 'whoopity doo bitch! you fi\u{307}nally ki\u{307}lled me!',
            message = 'whoop\u{131}\u{307}ty\4doo\4b\u{131}\u{307}tc\u{307}h!\4you\4f\u{307}\u{131}\u{307}nally\4k\u{131}\u{307}lled\4me!',
        },
        {
            name = 'the dick ri\u{307}di\u{307}ng ri\u{307}ght now',
            message = 'the\4d\u{131}\u{307}c\u{307}k\4r\u{307}\u{131}\u{307}d\u{131}\u{307}ng\4r\u{307}\u{131}\u{307}ght\4now',
        },
        {
            name = 'oh shit! someones angry!',
            message = 'oh\4sh\u{131}\u{307}t!\4someones\4angr\u{307}y!',
        },
        {
            name = 'grr! looks li\u{307}ke i\u{307} hi\u{307}t a fucking nerve',
            message = 'gr\u{307}r\u{307}!\4looks\4l\u{131}\u{307}ke\004\u{131}\u{307}\4h\u{131}\u{307}t\4a\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4ner\u{307}ve',
        },
        {
            name = "'ez' cri\u{307}es the dickri\u{307}der after fi\u{307}nally getti\u{307}ng a ki\u{307}ll",
            message = "'ez'\4c\u{307}r\u{307}\u{131}\u{307}es\4the\4d\u{131}\u{307}c\u{307}kr\u{307}\u{131}\u{307}der\u{307}\4af\u{307}ter\u{307}\4f\u{307}\u{131}\u{307}nally\4gett\u{131}\u{307}ng\4a\4k\u{131}\u{307}ll",
        },
        {
            name = 'fucking loser',
            message = 'f\u{307}uc\u{307}k\u{131}\u{307}ng\4loser\u{307}',
        },
        {
            name = 'stomp on a bitch for getti\u{307}ng loud',
            message = 'stomp\4on\4a\4b\u{131}\u{307}tc\u{307}h\4f\u{307}or\u{307}\4gett\u{131}\u{307}ng\4loud',
        },
        {
            name = 'now bitch i\u{307}s maki\u{307}ng excuses',
            message = 'now\4b\u{131}\u{307}tc\u{307}h\004\u{131}\u{307}s\4mak\u{131}\u{307}ng\4exc\u{307}uses',
        },
        {
            name = 'yeah, back your 9 year old eki\u{307}tten, fucking pedophile',
            message = 'yeah,\4bac\u{307}k\4your\u{307}\0049\4year\u{307}\4old\4ek\u{131}\u{307}tten,\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4pedoph\u{131}\u{307}le',
        },
        {
            name = 'who gave thi\u{307}s bitch access to gi\u{307}thub',
            message = 'who\4gave\4th\u{131}\u{307}s\4b\u{131}\u{307}tc\u{307}h\4ac\u{307}c\u{307}ess\4to\4g\u{131}\u{307}thub',
        },
        {
            name = 'ai\u{307}mbot i\u{307}s for fucking degens li\u{307}ke you',
            message = 'a\u{131}\u{307}mbot\004\u{131}\u{307}s\4f\u{307}or\u{307}\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4degens\4l\u{131}\u{307}ke\4you',
        },
        {
            name = 'atleast i\u{307} dont fucking cheat i\u{307}n a chi\u{307}lds game',
            message = 'atleast\004\u{131}\u{307}\4dont\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4c\u{307}heat\004\u{131}\u{307}n\4a\4c\u{307}h\u{131}\u{307}lds\4game',
        },
        {
            name = 'careful, thi\u{307}s bitch wi\u{307}ll hurt you',
            message = 'c\u{307}ar\u{307}ef\u{307}ul,\4th\u{131}\u{307}s\4b\u{131}\u{307}tc\u{307}h\4w\u{131}\u{307}ll\4hur\u{307}t\4you',
        },
        {
            name = 'get yo money up bitchass loser',
            message = 'get\4yo\4money\4up\4b\u{131}\u{307}tc\u{307}hass\4loser\u{307}',
        },
        {
            name = 'get shit on dawg',
            message = 'get\4sh\u{131}\u{307}t\4on\4dawg',
        },
        {
            name = "you can't be talki\u{307}ng shit when you suck dick more than mia khalifa",
            message = "you\4c\u{307}an't\4be\4talk\u{131}\u{307}ng\4sh\u{131}\u{307}t\4when\4you\4suc\u{307}k\4d\u{131}\u{307}c\u{307}k\4mor\u{307}e\4than\4m\u{131}\u{307}a\4khal\u{131}\u{307}f\u{307}a",
        },
        {
            name = 'when can thi\u{307}s fucking degenerate leave',
            message = 'when\4c\u{307}an\4th\u{131}\u{307}s\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4degener\u{307}ate\4leave',
        },
        {
            name = "only reason you code i\u{307}s for 'Fi\u{307}ndFi\u{307}rstChi\u{307}ld' you fucking predator",
            message = "only\4r\u{307}eason\4you\4c\u{307}ode\004\u{131}\u{307}s\4f\u{307}or\u{307}\4'F\u{307}\u{131}\u{307}ndF\u{307}\u{131}\u{307}r\u{307}stC\u{307}h\u{131}\u{307}ld'\4you\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4pr\u{307}edator\u{307}",
        },
    },
    Drugs = {
        {
            name = 'smoking weed all day every day',
            message = 'smoking\4w\u{307}eed\4all\4day\4every\4day',
        },
        {
            name = 'fuck yeah weed is the best',
            message = 'f\u{307}uck\4yeah\4w\u{307}eed\4is\4the\4best',
        },
        {
            name = 'just popped a pill and feeling lit',
            message = 'just\4popped\4a\4pill\4and\4feeling\4lit',
        },
        {
            name = 'high as fuck off this blunt',
            message = 'h\u{131}\u{307}gh\4as\4f\u{307}uck\4off\4th\u{131}\u{307}s\4blunt',
        },
        {
            name = 'weed is my fucking medicine',
            message = 'w\u{307}eed\004\u{131}\u{307}s\4my\4f\u{307}ucking\4med\u{131}c\u{131}\u{307}ne',
        },
        {
            name = "rolling joints like it's my job",
            message = "roll\u{131}\u{307}ng\4jo\u{131}\u{307}nts\4l\u{131}\u{307}ke\004\u{131}t's\4my\4job",
        },
        {
            name = "fuck it let's smoke another joint",
            message = "f\u{307}uck\004\u{131}t\4let's\4smoke\4another\4jo\u{131}\u{307}nt",
        },
        {
            name = 'stoned as hell off this shit',
            message = 's\u{307}toned\4as\4hell\4off\4th\u{131}\u{307}s\4sh\u{131}\u{307}t',
        },
        {
            name = "popped some molly and it's hitting",
            message = "popped\4some\4molly\4and\004\u{131}\u{307}t's\4h\u{131}\u{307}tt\u{131}\u{307}ng",
        },
        {
            name = "got so high I can't feel shit",
            message = "got\4so\4h\u{131}\u{307}gh\4I\4can't\4feel\4sh\u{131}\u{307}t",
        },
        {
            name = 'weed got me fucking buzzing',
            message = 'w\u{307}eed\4got\4me\4f\u{307}ucking\4buzz\u{131}\u{307}ng',
        },
        {
            name = 'this blunt got me fucked up',
            message = 'th\u{131}\u{307}s\4blunt\4got\4me\4f\u{307}ucked\4up',
        },
        {
            name = 'smoking weed and never looking back',
            message = 'smoking\4w\u{307}eed\4and\4never\4look\u{131}\u{307}ng\4back',
        },
        {
            name = 'just took a fat hit of weed',
            message = 'just\4took\4a\4fat\4h\u{131}\u{307}t\4of\4w\u{307}eed',
        },
        {
            name = 'fucking love smoking weed with my crew',
            message = 'f\u{307}ucking\4love\4smok\u{131}\u{307}ng\4w\u{307}eed\4w\u{131}\u{307}th\4my\4crew',
        },
        {
            name = 'popped a pill and feeling crazy',
            message = 'popped\4a\4p\u{131}ll\4and\4feel\u{131}\u{307}ng\4crazy',
        },
        {
            name = "snorted a line, now I'm wired",
            message = "snorted\4a\4l\u{131}\u{307}ne,\4now\4I'm\4w\u{131}\u{307}red",
        },
        {
            name = 'molly makes everything better',
            message = 'molly\4makes\4everyth\u{131}\u{307}ng\4better',
        },
        {
            name = 'just dropped acid, tripping balls',
            message = 'just\4dropped\4ac\u{131}\u{307}d,\4tr\u{131}\u{307}pp\u{131}\u{307}ng\4balls',
        },
        {
            name = 'this bong rip is hitting right',
            message = 'th\u{131}\u{307}s\4b\u{307}ong\4r\u{131}p\004\u{131}\u{307}s\4h\u{131}\u{307}tt\u{131}\u{307}ng\4r\u{131}\u{307}ght',
        },
        {
            name = 'chasing highs till the morning comes',
            message = 'chas\u{131}\u{307}ng\4h\u{131}\u{307}ghs\4t\u{131}ll\4the\4morn\u{131}\u{307}ng\4comes',
        },
        {
            name = 'just bought some pills to relax',
            message = 'just\4bought\4some\4p\u{131}lls\4to\4relax',
        },
        {
            name = 'feeling so fucked up right now',
            message = 'f\u{307}eel\u{131}\u{307}ng\4so\4f\u{307}ucked\4up\4r\u{131}\u{307}ght\4now',
        },
        {
            name = 'smoking meth and loving it',
            message = 'smok\u{131}\u{307}ng\4m\u{307}eth\4and\4lov\u{131}\u{307}ng\004\u{131}t',
        },
        {
            name = 'popped a tab and seeing colors',
            message = 'popped\4a\4tab\4and\4see\u{131}\u{307}ng\4colors',
        },
        {
            name = 'injecting heroin and feeling alive',
            message = '\u{131}\u{307}nject\u{131}\u{307}ng\4hero\u{131}\u{307}n\4and\4feel\u{131}\u{307}ng\4al\u{131}\u{307}ve',
        },
        {
            name = 'rolling molly, the night is ours',
            message = 'roll\u{131}\u{307}ng\4molly,\4the\4n\u{131}\u{307}ght\004\u{131}\u{307}s\4ours',
        },
        {
            name = "high on coke, let's party all night",
            message = "h\u{131}\u{307}gh\4on\4coke,\4let's\4party\4all\4n\u{131}\u{307}ght",
        },
        {
            name = 'doing lines and losing my mind',
            message = 'do\u{131}\u{307}ng\4l\u{131}\u{307}nes\4and\4los\u{131}\u{307}ng\4my\4m\u{131}nd',
        },
        {
            name = 'popped some xanax, feeling numb',
            message = 'popped\4some\4x\u{307}anax,\4feel\u{131}\u{307}ng\4numb',
        },
        {
            name = 'this vape hits better than sex',
            message = 'th\u{131}\u{307}s\4v\u{307}ape\4h\u{131}\u{307}ts\4better\4than\4s\u{307}ex',
        },
        {
            name = "just took a hit and now I'm floating",
            message = "just\4took\4a\4h\u{131}\u{307}t\4and\4now\4I'm\4float\u{131}\u{307}ng",
        },
        {
            name = 'popping pills till my heart races',
            message = 'popp\u{131}\u{307}ng\4p\u{131}lls\4t\u{131}ll\4my\4heart\4races',
        },
        {
            name = 'smoking crack for the first time',
            message = 'smok\u{131}\u{307}ng\4crack\4for\4the\4f\u{131}rst\4t\u{131}\u{307}me',
        },
        {
            name = 'tripping on shrooms and seeing stars',
            message = 'tr\u{131}\u{307}pp\u{131}\u{307}ng\4on\4shrooms\4and\4see\u{131}\u{307}ng\4stars',
        },
    },
    Furry = {
        {
            name = 'Im going to cut your fucking tail off, then skin you.',
            message = 'I\u{307}m\4go\u{131}\u{307}ng\4to\4c\u{307}ut\4your\u{307}\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4ta\u{131}\u{307}l\4of\u{307}f\u{307},\4then\4sk\u{131}\u{307}n\4you.',
        },
        {
            name = 'Fi\u{307}nna set that fucking sui\u{307}t on fi\u{307}re!',
            message = 'F\u{307}\u{131}\u{307}nna\4set\4that\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4su\u{131}\u{307}t\4on\4f\u{307}\u{131}\u{307}r\u{307}e!',
        },
        {
            name = 'you furry piece of shit',
            message = 'you\4f\u{307}urry\4p\u{131}\u{307}ece\4of\4sh\u{131}\u{307}t',
        },
        {
            name = 'furries are fucking weird',
            message = 'f\u{307}urries\4are\4f\u{307}ucking\4weird',
        },
        {
            name = 'you belong in a zoo, furry',
            message = 'you\4belong\4in\4a\4zoo,\4f\u{307}urry',
        },
        {
            name = 'furries are just freaks in costumes',
            message = 'f\u{307}urries\4are\4just\4freaks\4in\4costumes',
        },
        {
            name = 'you\u{2019}re not a real animal, just a weird fetishist',
            message = 'you\u{2019}re\4not\4a\4real\4animal,\4just\4a\4weird\4f\u{307}etish\u{131}\u{307}st',
        },
        {
            name = 'furries are mentally ill',
            message = 'f\u{307}urries\4are\4mentally\004\u{131}\u{307}ll',
        },
        {
            name = 'no one cares about your furry fetish',
            message = 'no\4one\4cares\4about\4your\4f\u{307}urry\4f\u{307}etish',
        },
        {
            name = 'you\u{2019}re a pervert for dressing up like that',
            message = 'you\u{2019}re\4a\4pervert\4for\4dressing\4up\4like\4that',
        },
        {
            name = 'stop trying to make furry shit normal',
            message = 's\u{307}top\4try\u{131}\u{307}ng\4to\4make\4f\u{307}urry\4sh\u{131}\u{307}t\4normal',
        },
        {
            name = 'you\u{2019}re just a fucking furfag',
            message = 'you\u{2019}re\4just\4a\4f\u{307}ucking\4f\u{307}urfag',
        },
        {
            name = 'furry shit belongs on a fetish site',
            message = 'f\u{307}urry\4sh\u{131}\u{307}t\4belongs\4on\4a\4f\u{307}et\u{131}\u{307}sh\4s\u{131}\u{307}te',
        },
        {
            name = "you're nothing but a fursuiter clown",
            message = "you're\4nothing\4but\4a\4fursu\u{131}\u{307}ter\4clown",
        },
        {
            name = 'your fursona is fucking ugly',
            message = 'your\4f\u{307}ursona\004\u{131}\u{307}s\4f\u{307}uck\u{131}\u{307}ng\4ugly',
        },
        {
            name = 'furry fandom is a cult',
            message = 'f\u{307}urry\4fandom\4is\4a\4cult',
        },
        {
            name = 'you\u{2019}re just a sick pervert in a fursuit',
            message = 'you\u{2019}re\4just\4a\4s\u{131}\u{307}ck\4per\u{307}vert\004\u{131}n\4a\4f\u{307}ursu\u{131}\u{307}t',
        },
        {
            name = 'furry art is disgusting and gross',
            message = 'f\u{307}urry\4art\4is\4d\u{131}sgust\u{131}\u{307}ng\4and\4gross',
        },
        {
            name = 'furries are just attention whores',
            message = 'f\u{307}urries\4are\4just\4attent\u{131}\u{307}on\4w\u{307}hores',
        },
        {
            name = 'you\u{2019}re a pervert for thinking you\u{2019}re an animal',
            message = 'you\u{2019}re\4a\4pervert\4for\4th\u{131}\u{307}nk\u{131}\u{307}ng\4you\u{2019}re\4an\4animal',
        },
        {
            name = 'furry suits are just glorified costumes for sickos',
            message = 'f\u{307}urry\4su\u{131}\u{307}ts\4are\4just\4glor\u{131}\u{307}f\u{131}\u{307}ed\4costumes\4for\4s\u{131}\u{307}ckos',
        },
        {
            name = 'furry art is disgusting and gross',
            message = 'f\u{307}urry\4art\4is\4d\u{131}sgust\u{131}\u{307}ng\4and\4gross',
        },
        {
            name = 'furry fandom is just a giant sex cult',
            message = 'f\u{307}urry\4fandom\004\u{131}\u{307}s\4just\4a\4g\u{131}ant\4s\u{307}ex\4cult',
        },
    },
}
local v6 = {}
local v7 = {
    name = "your gay ass doesn't belong here",
    message = "your\4gay\4ass\4doesn't\4belong\4here",
}

__set_list(v6, 1, {
    {
        name = 'fuck you and your gay shit',
        message = 'f\u{307}uck\4you\4and\4your\4gay\4s\u{307}h\u{131}\u{307}t',
    },
    {
        name = 'stop acting like a gay ass',
        message = 's\u{307}top\4acting\4like\4a\4gay\u{307}\4ass',
    },
    {
        name = 'go suck a dick, fucking queer',
        message = 'go\4s\u{307}uck\4a\4d\u{131}\u{307}ck,\4f\u{307}ucking\4queer',
    },
    {
        name = 'gay fuckers ruin everything',
        message = 'gay\4f\u{307}uckers\4ruin\4everything',
    },
    {
        name = 'fuck all you homos',
        message = 'f\u{307}uck\4all\4you\4homos',
    },
    {
        name = "queers don't belong here",
        message = "queers\4don't\4belong\4here",
    },
    {
        name = 'no one wants your gay ass around',
        message = 'no\4one\4wants\4your\4gay\4ass\4around',
    },
    {
        name = 'get your queer shit out of here',
        message = 'get\4your\4queer\4s\u{307}h\u{131}\u{307}t\4out\4of\4here',
    },
    {
        name = 'nobody likes a fucking homo',
        message = 'nobody\4l\u{131}\u{307}kes\4a\4f\u{307}ucking\4homo',
    },
    {
        name = 'fuck off with that gay shit',
        message = 'f\u{307}uck\4off\4w\u{131}\u{307}th\4that\4gay\4s\u{307}h\u{131}\u{307}t',
    },
    {
        name = 'stop being a fucking faggot',
        message = 's\u{307}top\4be\u{131}\u{307}ng\4a\4f\u{307}ucking\4f\u{307}aggot',
    },
    {
        name = 'nobody cares about your gay ass',
        message = 'nobody\4cares\4about\4your\4gay\u{307}\4ass',
    },
    {
        name = 'fucking hate all you queers',
        message = 'f\u{307}ucking\4hate\4all\4you\4queers',
    },
    {
        name = 'shut the fuck up, homo',
        message = 's\u{307}hut\4the\4f\u{307}uck\4up,\4homo',
    },
    {
        name = 'you queer fucks are disgusting',
        message = 'you\4queer\4f\u{307}ucks\4are\4d\u{131}s\u{307}gust\u{131}\u{307}ng',
    },
    {
        name = 'gay shit is ruining everything',
        message = 'gay\4s\u{307}h\u{131}\u{307}t\004\u{131}\u{307}s\4ru\u{131}\u{307}n\u{131}\u{307}ng\4everyth\u{131}\u{307}ng',
    },
    {
        name = 'fuck off, you disgusting faggot',
        message = 'f\u{307}uck\4off,\4you\4d\u{131}s\u{307}gust\u{131}\u{307}ng\4f\u{307}aggot',
    },
    v7,
    {
        name = 'get lost, you fucking queer',
        message = 'get\4lost,\4you\4f\u{307}ucking\4queer',
    },
    {
        name = 'nobody wants to see your gay shit',
        message = 'nobody\4wants\4to\4see\4your\4gay\4s\u{307}h\u{131}\u{307}t',
    },
    {
        name = 'fucking hate all your homo bullshit',
        message = 'f\u{307}ucking\4hate\4all\4your\4homo\4bulls\u{307}h\u{131}\u{307}t',
    },
    {
        name = 'take your queer ass somewhere else',
        message = 'take\4your\4queer\4ass\4somewhere\4else',
    },
    {
        name = 'nobody cares about your fucking gay shit',
        message = 'nobody\4cares\4about\4your\4f\u{307}ucking\4gay\4s\u{307}h\u{131}\u{307}t',
    },
    {
        name = 'shut up and stop being a faggot',
        message = 's\u{307}hut\4up\4and\4s\u{307}top\4be\u{131}\u{307}ng\4a\4f\u{307}aggot',
    },
    {
        name = 'fuck you and your gay bullshit',
        message = 'f\u{307}uck\4you\4and\4your\4gay\4bulls\u{307}h\u{131}\u{307}t',
    },
})

u5[v7] = v6
u5.Racist = {
    {
        name = 'Someone shut this filthy coon up!',
        message = 'Someone\4shut\4th\u{131}\u{307}s\4f\u{307}\u{131}\u{307}lthy\4c\u{307}oon\4up!',
    },
    {
        name = 'Oi, shut the fuck up and go eat some chi\u{307}cken.',
        message = 'O\u{131}\u{307},\4shut\4the\4f\u{307}uc\u{307}k\4up\4and\4go\4eat\4some\4c\u{307}h\u{131}\u{307}c\u{307}ken.',
    },
    {
        name = 'Dirty black monkeys li\u{307}ke you love watermelon.',
        message = 'D\u{131}\u{307}r\u{307}ty\4blac\u{307}k\4monkeys\4l\u{131}\u{307}ke\4you\4love\4water\u{307}melon.',
    },
    {
        name = "Only water you've ever had is watermelon you coon!",
        message = "Only\4water\u{307}\4you've\4ever\u{307}\4had\004\u{131}\u{307}s\4water\u{307}melon\4you\4c\u{307}oon!",
    },
    {
        name = 'Thi\u{307}s fi\u{307}lty fucking coon.',
        message = 'Th\u{131}\u{307}s\4f\u{307}\u{131}\u{307}lty\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4c\u{307}oon.',
    },
    {
        name = 'Stupid chicken-munching coon.',
        message = 'Stup\u{131}\u{307}d\4c\u{307}h\u{131}\u{307}c\u{307}ken-munc\u{307}h\u{131}\u{307}ng\4c\u{307}oon.',
    },
    {
        name = 'Shut the fuck up nigger!',
        message = 'Shut\4the\4f\u{307}uc\u{307}k\4up\4n\u{131}\u{307}gger\u{307}!',
    },
    {
        name = 'Who asked you to speak coon?',
        message = 'Who\4asked\4you\4to\4speak\4c\u{307}oon?',
    },
    {
        name = 'Get back to work you silly nigga',
        message = 'Get\4bac\u{307}k\4to\4wor\u{307}k\4you\4s\u{131}\u{307}lly\4n\u{131}\u{307}gger\u{307}',
    },
    {
        name = 'Only cat you got, i\u{307}s a fucking hellcat!',
        message = 'Only\4c\u{307}at\4you\4got,\004\u{131}\u{307}s\4a\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4hellc\u{307}at!',
    },
    {
        name = 'yeah yeah, fuck you nigga.',
        message = 'yeah\4yeah,\4f\u{307}uc\u{307}k\4you\4n\u{131}\u{307}gger\u{307}.',
    },
    {
        name = 'Go munch a banana si\u{307}lly nigga.',
        message = 'Go\4munc\u{307}h\4a\4banana\4s\u{131}\u{307}lly\4n\u{131}\u{307}gger\u{307}.',
    },
    {
        name = 'YOO Whats good Xi\u{307}ao Chink Cat-Eater!',
        message = 'YOO\4Whats\4good\4X\u{131}\u{307}ao\4C\u{307}h\u{131}\u{307}nk\4C\u{307}at-Eater\u{307}!',
    },
    {
        name = 'Careful! Thi\u{307}s chink wi\u{307}ll eat your kitty!',
        message = 'C\u{307}ar\u{307}ef\u{307}ul!\4Th\u{131}\u{307}s\4c\u{307}h\u{131}\u{307}nk\4w\u{131}\u{307}ll\4eat\4your\u{307}\4k\u{131}\u{307}tty!',
    },
    {
        name = 'Fucking curry munchi\u{307}ng nigger.',
        message = 'F\u{307}uc\u{307}k\u{131}\u{307}ng\4c\u{307}ur\u{307}r\u{307}y\4munc\u{307}h\u{131}\u{307}ng\4n\u{131}\u{307}gger\u{307}.',
    },
    {
        name = "'i\u{307}'m not chi\u{307}nese' cri\u{307}es the chink!",
        message = "'\u{131}\u{307}'m\4not\4c\u{307}h\u{131}\u{307}nese'\4c\u{307}r\u{307}\u{131}\u{307}es\4the\4c\u{307}h\u{131}\u{307}nk!",
    },
    {
        name = 'Bring back slavery! Fuck all niggers!',
        message = 'Br\u{307}\u{131}\u{307}ng\4bac\u{307}k\4s\u{596}\u{596}la\u{596}\u{596}ve\u{596}\u{596}r\u{307}y\u{596}\u{596}!\4F\u{307}uc\u{307}k\4all\4n\u{131}\u{307}gger\u{307}s!',
    },
    {
        name = 'Lets all just rape thi\u{307}s nigger',
        message = 'Lets\4all\4just\4r\u{307}\u{5a6}\u{5a6}a\u{5a6}p\u{5a6}\u{5a6}e\4th\u{131}\u{307}s\4n\u{131}\u{307}gger\u{307}',
    },
    {
        name = 'Another word for chicken, i\u{307}s cock. You hungry?',
        message = 'Another\u{307}\4wor\u{307}d\4f\u{307}or\u{307}\4c\u{307}h\u{131}\u{307}c\u{307}ken,\004\u{131}\u{307}s\4c\u{307}\u{5ad}o\u{5ad}\u{5ad}c\u{307}\u{5ad}k.\4You\4hungr\u{307}y?',
    },
    {
        name = "Who's a good nigger? YOU ARE!",
        message = "Who's\4a\4good\4n\u{131}\u{307}gger\u{307}?\4YOU\4AR\u{307}E!",
    },
    {
        name = 'yeah yeah whatever you say nigga.',
        message = 'yeah\4yeah\4whatever\u{307}\4you\4say\4n\u{131}\u{307}gger\u{307}.',
    },
    {
        name = 'all indi\u{307}ans are stinky niggers!',
        message = 'all\004\u{131}\u{307}nd\u{131}\u{307}ans\4ar\u{307}e\4st\u{131}\u{307}nky\4n\u{131}\u{307}gger\u{307}s!',
    },
    {
        name = 'cut your wrist wi\u{307}th the bumber of your hellcat nigger!',
        message = 'c\u{307}ut\4your\u{307}\4wr\u{307}\u{131}\u{307}st\4w\u{131}\u{307}th\4the\4bumber\u{307}\4of\u{307}\4your\u{307}\4hellc\u{307}at\4n\u{131}\u{307}gger\u{307}!',
    },
    {
        name = 'Thi\u{307}s monkey nigger jumpi\u{307}ng tree to tree.',
        message = 'Th\u{131}\u{307}s\4monkey\4n\u{131}\u{307}gger\u{307}\4jump\u{131}\u{307}ng\4tr\u{307}ee\4to\4tr\u{307}ee.',
    },
    {
        name = 'This nigger cant be talki\u{307}ng. Qui\u{307}ck, whip hi\u{307}m!',
        message = 'Th\u{131}\u{307}s\4n\u{131}\u{307}gger\u{307}\4c\u{307}ant\4be\4talk\u{131}\u{307}ng.\4Qu\u{131}\u{307}c\u{307}k,\4wh\u{131}\u{307}p\4h\u{131}\u{307}m!',
    },
    {
        name = 'Stupid nigger nigga fucking nigger fag, kill yourself',
        message = 'Stup\u{131}\u{307}d\4n\u{131}\u{307}gger\u{307}\4n\u{131}\u{307}gga\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4n\u{131}\u{307}gger\u{307}\4f\u{307}ag,\4k\u{131}\u{307}ll\4your\u{307}self\u{307}',
    },
    {
        name = 'Just gas the fucking jews already.',
        message = 'Just\4gas\4the\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4jews\4alr\u{307}eady.',
    },
    {
        name = 'What di\u{307}d hitler do wrong.',
        message = 'What\4d\u{131}\u{307}d\4h\u{131}\u{307}tler\u{307}\4do\4wr\u{307}ong.',
    },
    {
        name = 'Heil Hitler!',
        message = 'He\u{131}\u{307}l\4H\u{131}\u{307}tler\u{307}!',
    },
    {
        name = 'Hitler was always i\u{307}n the right!',
        message = 'H\u{131}\u{307}tler\u{307}\4was\4always\004\u{131}\u{307}n\4the\4r\u{307}\u{131}\u{307}ght!',
    },
    {
        name = 'i fucking hate those people!',
        message = '\u{131}\u{307}\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4hate\4those\4people!',
    },
    {
        name = 'instead of rememberi\u{307}ng soldiers! Remember Hitlers good deeds!',
        message = '\u{131}\u{307}nstead\4of\u{307}\4r\u{307}emember\u{307}\u{131}\u{307}ng\4sold\u{131}\u{307}er\u{307}s!\4R\u{307}emember\u{307}\4H\u{131}\u{307}tler\u{307}s\4good\4deeds!',
    },
    {
        name = 'Ever considered putti\u{307}ng a li\u{307}ve grenade i\u{307}n your mouth?',
        message = 'Ever\u{307}\4c\u{307}ons\u{131}\u{307}der\u{307}ed\4putt\u{131}\u{307}ng\4a\4l\u{131}\u{307}ve\4gr\u{307}enade\004\u{131}\u{307}n\4your\u{307}\4mouth?',
    },
    {
        name = 'instead of bi\u{307}ti\u{307}ng chi\u{307}cken, bi\u{307}te the barrel of my .45 ACP!',
        message = '\u{131}\u{307}nstead\4of\u{307}\4b\u{131}\u{307}t\u{131}\u{307}ng\4c\u{307}h\u{131}\u{307}c\u{307}ken,\4b\u{131}\u{307}te\4the\4bar\u{307}r\u{307}el\4of\u{307}\4my\4.45\4AC\u{307}P!',
    },
}
u5.Roleplay = {
    {
        name = '*whi\u{307}ps out 50 i\u{307}nch di\u{307}ck*',
        message = '*wh\u{131}\u{307}ps\4out\00450\004\u{131}\u{307}nc\u{307}h\4d\u{131}\u{307}c\u{307}k*',
    },
    {
        name = '*slowly shoves i\u{307}nsi\u{307}de*',
        message = '*slowly\4shoves\004\u{131}\u{307}ns\u{131}\u{307}de*',
    },
    {
        name = "*strokes bi\u{307}g black man's di\u{307}ck*",
        message = "*str\u{307}okes\4b\u{131}\u{307}g\4blac\u{307}k\4man's\4d\u{131}\u{307}c\u{307}k*",
    },
    {
        name = '*thi\u{307}nks of jui\u{307}cy di\u{307}ck*',
        message = '*th\u{131}\u{307}nks\4of\u{307}\4ju\u{131}\u{307}c\u{307}y\4d\u{131}\u{307}c\u{307}k*',
    },
    {
        name = '*starts stroki\u{307}ng di\u{307}ck*',
        message = '*star\u{307}ts\4str\u{307}ok\u{131}\u{307}ng\4d\u{131}\u{307}c\u{307}k*',
    },
    {
        name = '*edges peni\u{307}s*',
        message = '*edges\4pen\u{131}\u{307}s*',
    },
    {
        name = '*starti\u{307}ng to cum uncontrollably*',
        message = '*star\u{307}t\u{131}\u{307}ng\4to\4c\u{307}um\4unc\u{307}ontr\u{307}ollably*',
    },
    {
        name = "*can't resi\u{307}st the bi\u{307}g black mans peni\u{307}s*",
        message = "*c\u{307}an't\4r\u{307}es\u{131}\u{307}st\4the\4b\u{131}\u{307}g\4blac\u{307}k\4mans\4pen\u{131}\u{307}s*",
    },
    {
        name = 'holy shi\u{307}t i\u{307}m boutta cum!!',
        message = 'holy\4sh\u{131}\u{307}t\004\u{131}\u{307}m\4boutta\4c\u{307}um!!',
    },
    {
        name = 'qui\u{307}ck! put my di\u{307}ck to your mouth!',
        message = 'qu\u{131}\u{307}c\u{307}k!\4put\4my\4d\u{131}\u{307}c\u{307}k\4to\4your\u{307}\4mouth!',
    },
    {
        name = 'well shi\u{307}t.. i\u{307} came i\u{307}nsi\u{307}de you..',
        message = 'well\4sh\u{131}\u{307}t..\004\u{131}\u{307}\4c\u{307}ame\004\u{131}\u{307}ns\u{131}\u{307}de\4you..',
    },
    {
        name = 'you ai\u{307}nt ready for my di\u{307}ck',
        message = 'you\4a\u{131}\u{307}nt\4r\u{307}eady\4f\u{307}or\u{307}\4my\4d\u{131}\u{307}c\u{307}k',
    },
    {
        name = 'i\u{307} bet you love di\u{307}ck i\u{307}nsi\u{307}de you!',
        message = '\u{131}\u{307}\4bet\4you\4love\4d\u{131}\u{307}c\u{307}k\004\u{131}\u{307}ns\u{131}\u{307}de\4you!',
    },
    {
        name = 'can i\u{307} be the one to fuck you',
        message = 'c\u{307}an\004\u{131}\u{307}\4be\4the\4one\4to\4f\u{307}uc\u{307}k\4you',
    },
    {
        name = 'hey baby gi\u{307}rl, you li\u{307}ke di\u{307}ck?',
        message = 'hey\4baby\4g\u{131}\u{307}r\u{307}l,\4you\4l\u{131}\u{307}ke\4d\u{131}\u{307}c\u{307}k?',
    },
    {
        name = 'are you lesbi\u{307}an? Just take my di\u{307}ck already!',
        message = 'ar\u{307}e\4you\4lesb\u{131}\u{307}an?\4Just\4take\4my\4d\u{131}\u{307}c\u{307}k\4alr\u{307}eady!',
    },
    {
        name = 'yeah, i\u{307} li\u{307}ke i\u{307}t when you suck my di\u{307}ck',
        message = 'yeah,\004\u{131}\u{307}\4l\u{131}\u{307}ke\004\u{131}\u{307}t\4when\4you\4suc\u{307}k\4my\4d\u{131}\u{307}c\u{307}k',
    },
    {
        name = 'why i\u{307}s your vagi\u{307}na that color?',
        message = 'why\004\u{131}\u{307}s\4your\u{307}\4vag\u{131}\u{307}na\4that\4c\u{307}olor\u{307}?',
    },
    {
        name = 'hey, i\u{307} know you want my di\u{307}ck, look at the bulge',
        message = 'hey,\004\u{131}\u{307}\4know\u{307}\4you\4w\u{307}ant\4my\4d\u{131}\u{307}c\u{307}k,\4look\4at\4the\4bulge',
    },
    {
        name = 'i\u{307} dont thi\u{307}nk you know my di\u{307}ck si\u{307}ze..',
        message = '\u{131}\u{307}\4dont\4th\u{131}\u{307}nk\4you\4know\4my\4d\u{131}\u{307}c\u{307}k\4s\u{131}\u{307}ze..',
    },
    {
        name = 'ohhhh, yeah. i\u{307}ts bi\u{307}g..',
        message = 'ohhhh,\4yeah.\004\u{131}\u{307}ts\4b\u{131}\u{307}g..',
    },
    {
        name = 'my di\u{307}ck i\u{307}s really bi\u{307}g i\u{307} promi\u{307}se',
        message = 'my\4d\u{131}\u{307}c\u{307}k\004\u{131}\u{307}s\4r\u{307}eally\4b\u{131}\u{307}g\004\u{131}\u{307}\4pr\u{307}om\u{131}\u{307}se',
    },
    {
        name = 'come on, just take my di\u{307}ck',
        message = 'c\u{307}ome\4on,\4just\4take\4my\4d\u{131}\u{307}c\u{307}k',
    },
    {
        name = 'i\u{307} know you love ro-peni\u{307}s',
        message = '\u{131}\u{307}\4know\4you\4love\4r\u{307}o-pen\u{131}\u{307}s',
    },
    {
        name = 'i\u{307} love i\u{307}t when you fuck me unti\u{307}l i\u{307} cant breathe li\u{307}ke george floyd',
        message = '\u{131}\u{307}\4love\004\u{131}\u{307}t\4when\4you\4f\u{307}uc\u{307}k\4me\4unt\u{131}\u{307}l\004\u{131}\u{307}\4c\u{307}ant\4br\u{307}eathe\4l\u{131}\u{307}ke\4geor\u{307}ge\4f\u{307}loyd',
    },
    {
        name = 'leave a si\u{307}lly bi\u{307}tch li\u{307}ke you wi\u{307}th cum over her face!',
        message = 'leave\4a\4s\u{131}\u{307}lly\4b\u{131}\u{307}tc\u{307}h\4l\u{131}\u{307}ke\4you\4w\u{131}\u{307}th\4c\u{307}um\4over\u{307}\4her\u{307}\4f\u{307}ac\u{307}e!',
    },
}
u5.Sentences = {
    {
        name = "That's what i\u{307} fucki\u{307}ng thought.",
        message = "That's\4what\004\u{131}\u{307}\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4thought.",
    },
    {
        name = 'Thats why yo gi\u{307}rl on my di\u{307}ck.',
        message = "That's\4why\4yo\4g\u{131}\u{307}r\u{307}l\4on\4my\4d\u{131}\u{307}c\u{307}k",
    },
    {
        name = 'Nah, that shi\u{307}t i\u{307}s ass',
        message = 'Nah,\4that\4sh\u{131}\u{307}t\004\u{131}\u{307}s\4ass',
    },
    {
        name = "Top 10 reasons i\u{307} couldn't gi\u{307}ve a fuck!",
        message = "Top\00410\4r\u{307}easons\004\u{131}\u{307}\4c\u{307}ouldn't\4g\u{131}\u{307}ve\4a\4f\u{307}uc\u{307}k!",
    },
    {
        name = 'When the fuck di\u{307}d i\u{307} ask?',
        message = 'When\4the\4f\u{307}uc\u{307}k\4d\u{131}\u{307}d\004\u{131}\u{307}\4ask?',
    },
    {
        name = "You can't be fucki\u{307}ng seri\u{307}ous.",
        message = 'You\4c\u{307}ant\4be\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4ser\u{307}\u{131}\u{307}ous.',
    },
    {
        name = 'Oi\u{307}, shut the fuck up.',
        message = 'O\u{131}\u{307},\4shut\4the\4f\u{307}uc\u{307}k\4up',
    },
    {
        name = "i\u{307}'d suggest you go fuck yourself.",
        message = "\u{131}\u{307}'d\4suggest\4you\4go\4f\u{307}uc\u{307}k\4your\u{307}self\u{307}",
    },
    {
        name = "I really couldn't gi\u{307}ve a fuck.",
        message = "\u{131}\u{307}\4r\u{307}eally\4c\u{307}ouldn't\4g\u{131}\u{307}ve\4a\4f\u{307}uc\u{307}k.",
    },
    {
        name = 'What the fuck i\u{307}s thi\u{307}s?',
        message = 'what\4the\4f\u{307}uc\u{307}k\004\u{131}\u{307}s\4th\u{131}\u{307}s?',
    },
    {
        name = 'That was fucki\u{307}ng stupi\u{307}d.',
        message = 'That\4was\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4stup\u{131}\u{307}d.',
    },
    {
        name = 'Get the fuck out of here.',
        message = 'Get\4the\4f\u{307}uc\u{307}k\4out\4of\u{307}\4her\u{307}e',
    },
    {
        name = 'What the fuck i\u{307}s goi\u{307}ng on?',
        message = 'What\4the\4f\u{307}uc\u{307}k\004\u{131}\u{307}s\4go\u{131}\u{307}ng\4on?',
    },
    {
        name = "i\u{307} don't want to hear your bullshi\u{307}t.",
        message = "\u{131}\u{307}\4don't\4wanna\4hear\u{307}\4your\u{307}\4bulls\u{307}h\u{131}\u{307}t",
    },
    {
        name = 'Shut your fucki\u{307}ng mouth.',
        message = 'shut\4your\u{307}\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4mouth',
    },
    {
        name = "i\u{307} really couldn't gi\u{307}ve a shi\u{307}t.",
        message = "\u{131}\u{307}\4r\u{307}eally\4c\u{307}ouldn't\4g\u{131}\u{307}ve\4a\4sh\u{131}\u{307}t",
    },
    {
        name = 'you can fuck off for all i\u{307} care.',
        message = 'you\4c\u{307}an\4f\u{307}uc\u{307}k\4of\u{307}f\u{307}\4f\u{307}or\u{307}\4all\004\u{131}\u{307}\4c\u{307}ar\u{307}e',
    },
    {
        name = 'Qui\u{307}t wasti\u{307}ng my fucki\u{307}ng ti\u{307}me.',
        message = 'Qu\u{131}\u{307}t\4wast\u{131}\u{307}ng\4my\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4t\u{131}\u{307}me',
    },
    {
        name = 'stop fucki\u{307}ng around and do somethi\u{307}ng.',
        message = 'stop\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4ar\u{307}ound\4and\4do\4someth\u{131}\u{307}ng',
    },
    {
        name = "you're a fucki\u{307}ng di\u{307}sappoi\u{307}ntment.",
        message = "you'r\u{307}e\4a\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4d\u{131}\u{307}sapo\u{131}\u{307}ntment",
    },
    {
        name = 'why the fuck i\u{307}s thi\u{307}s happeni\u{307}ng?',
        message = 'ehy\4the\4f\u{307}uc\u{307}k\004\u{131}\u{307}s\4th\u{131}\u{307}s\4happen\u{131}\u{307}ng?',
    },
    {
        name = "what the fuck do you thi\u{307}nk you're doi\u{307}ng?",
        message = "what\4the\4f\u{307}uc\u{307}k\4do\4you\4th\u{131}\u{307}nk\4you'r\u{307}e\4do\u{131}\u{307}ng?",
    },
    {
        name = 'you are so fucki\u{307}ng stupi\u{307}d.',
        message = 'you\4ar\u{307}e\4so\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4stup\u{131}\u{307}d',
    },
    {
        name = "you're fucki\u{307}ng delusi\u{307}onal.",
        message = "you'r\u{307}e\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4delus\u{131}\u{307}onal",
    },
    {
        name = 'That was fucki\u{307}ng stupi\u{307}d of you.',
        message = 'that\4was\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4stup\u{131}\u{307}d\4of\u{307}\4you',
    },
    {
        name = 'i\u{307} don\u{2019}t gi\u{307}ve a si\u{307}ngle fuck anymore.',
        message = "\u{131}\u{307}\4don't\4g\u{131}\u{307}ve\4a\4s\u{131}\u{307}ngle\4f\u{307}uc\u{307}k\4anymor\u{307}e",
    },
    {
        name = "don't make me lose my fucki\u{307}ng mi\u{307}nd.",
        message = 'dont\4make\4me\4lose\4my\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4m\u{131}\u{307}nd',
    },
    {
        name = 'Just shut the fuck up already.',
        message = 'just\4shut\4the\4f\u{307}uc\u{307}k\4up\4alr\u{307}eady',
    },
    {
        name = 'Get the fuck over i\u{307}t.',
        message = 'ge\4the\4f\u{307}uc\u{307}k\4over\u{307}\004\u{131}\u{307}t',
    },
    {
        name = 'why the fuck do you keep doi\u{307}ng thi\u{307}s?',
        message = 'why\4the\4f\u{307}uc\u{307}k\4do\4you\4keep\4do\u{131}\u{307}ng\4th\u{131}\u{307}s',
    },
    {
        name = 'That was fucki\u{307}ng poi\u{307}ntless.',
        message = 'that\4was\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4po\u{131}\u{307}ntless',
    },
    {
        name = 'Thi\u{307}s shi\u{307}t i\u{307}s getti\u{307}ng old real qui\u{307}ck.',
        message = 'th\u{131}\u{307}s\4sh\u{131}\u{307}t\004\u{131}\u{307}s\4gett\u{131}\u{307}ng\4old\4r\u{307}eal\4qu\u{131}\u{307}c\u{307}k',
    },
    {
        name = "you're fucki\u{307}ng delusi\u{307}onal i\u{307}f you thi\u{307}nk that\u{2019}s okay.",
        message = "you'r\u{307}e\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4delus\u{131}\u{307}onal\004\u{131}\u{307}f\u{307}\4you\4th\u{131}\u{307}nk\4thats\4okay",
    },
    {
        name = 'How dare you fucki\u{307}ng do that.',
        message = 'how\4dar\u{307}e\4you\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4do\4that',
    },
    {
        name = 'Get the fuck away from me before i\u{307} lose i\u{307}t.',
        message = 'get\4the\4f\u{307}uc\u{307}k\4away\4f\u{307}r\u{307}om\4me\4bef\u{307}or\u{307}e\004\u{131}\u{307}\4lose\004\u{131}\u{307}t',
    },
    {
        name = 'i\u{307} wont put up wi\u{307}th thi\u{307}s bullshi\u{307}t any longer.',
        message = '\u{131}\u{307}\4wont\4put\4up\4w\u{131}\u{307}th\4th\u{131}\u{307}s\4bulls\u{307}h\u{131}\u{307}t\4any\4longer\u{307}',
    },
    {
        name = 'stop fucki\u{307}ng around and get to work.',
        message = 'stop\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4ar\u{307}ound\4at\4get\4to\4wor\u{307}k',
    },
    {
        name = 'why do you keep starti\u{307}ng thi\u{307}s same shi\u{307}t agai\u{307}n?',
        message = 'why\4do\4you\4keep\4star\u{307}t\u{131}\u{307}ng\4the\4same\4sh\u{131}\u{307}t\4aga\u{131}\u{307}n?',
    },
    {
        name = 'that was a fucki\u{307}ng di\u{307}saster.',
        message = 'that\4was\4a\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4d\u{131}\u{307}saster\u{307}',
    },
    {
        name = "stop acti\u{307}ng li\u{307}ke you don't know what the fuck you're doi\u{307}ng.",
        message = "stop\4ac\u{307}t\u{131}\u{307}ng\4l\u{131}\u{307}ke\4you\4dont\4know\4what\4the\4f\u{307}uc\u{307}k\4you'r\u{307}e\4do\u{131}\u{307}ng",
    },
    {
        name = 'thi\u{307}s i\u{307}s fucki\u{307}ng ri\u{307}di\u{307}culous.',
        message = 'th\u{131}\u{307}s\004\u{131}\u{307}s\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4r\u{307}\u{131}\u{307}d\u{131}\u{307}c\u{307}ulous',
    },
    {
        name = "don't gi\u{307}ve me that bullshi\u{307}t ri\u{307}ght now.",
        message = "don't\4g\u{131}\u{307}ve\4me\4that\4bulls\u{307}h\u{131}\u{307}t\4r\u{307}\u{131}\u{307}ght\4now",
    },
    {
        name = "you're a fucki\u{307}ng embarrassment.",
        message = "you'r\u{307}e\4a\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4embar\u{307}r\u{307}asment",
    },
    {
        name = 'why the fuck di\u{307}d you say that?',
        message = 'ehy\4the\4f\u{307}uc\u{307}k\4d\u{131}\u{307}d\4you\4say\4that',
    },
    {
        name = "don't pretend you di\u{307}dn't fuck i\u{307}t up.",
        message = "dont\4pr\u{307}etend\4you\4d\u{131}\u{307}dn't\4f\u{307}uc\u{307}k\004\u{131}\u{307}t\4up.",
    },
    {
        name = 'that was fucki\u{307}ng messed up.',
        message = 'that\4was\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4messed\4up',
    },
}
u5.Premium = {
    {
        name = 'Hey niggas! This is my block!',
        message = 'Hey\4n\u{131}\u{307}gger\u{307}s!\4Th\u{131}\u{307}s\004\u{131}\u{307}s\4my\4bloc\u{307}k!',
    },
    {
        name = "Niggas like you love chicken don't they?",
        "n\u{131}\u{307}gger\u{307}s\4l\u{131}\u{307}ke\4you\4love\4c\u{307}h\u{131}\u{307}c\u{307}ken\4don't\4they?",
    },
    {
        name = 'Who gave thi\u{307}s nigga ri\u{307}ghts? Get back to work!',
        message = 'Who\4gave\4th\u{131}\u{307}s\4n\u{131}\u{307}gger\u{307}\4r\u{307}\u{131}\u{307}ghts?\4Get\4bac\u{307}k\4to\4wor\u{307}k!',
    },
    {
        name = 'Joi\u{307}n discord.gg/ZRJXQ7FZSS to call kids niggas!',
        message = 'Jo\u{131}\u{307}n\4d\u{131}\u{307}sc\u{307}or\u{307}d.gg/ZR\u{307}JXQ7F\u{307}ZSS\4to\4c\u{307}all\4k\u{131}\u{307}ds\4n\u{131}\u{307}gger\u{307}s!',
    },
    {
        name = 'Please let me grab them titties!',
        message = 'Please\4let\4me\4gr\u{307}ab\4them\4t\u{131}\u{307}tt\u{131}\u{307}es!',
    },
    {
        name = "Thi\u{307}s nigga doesn't have SaturnBypasser Premi\u{307}um LOL",
        message = "Th\u{131}\u{307}s\4n\u{131}\u{307}gger\u{307}\4doesn't\4have\4Satur\u{307}nBypasser\u{307}\4Pr\u{307}em\u{131}\u{307}um\4LOL",
    },
    {
        name = 'Put frui\u{307}t roll ups on my dick and lick i\u{307}t!',
        message = 'Put\4f\u{307}r\u{307}u\u{131}\u{307}t\4r\u{307}oll\4ups\4on\4my\4d\u{131}\u{307}c\u{307}k\4and\4l\u{131}\u{307}c\u{307}k\004\u{131}\u{307}t!',
    },
    {
        name = "You bitches don't understand!",
        message = "You\4b\u{131}\u{307}tc\u{307}hes\4don't\4under\u{307}stand!",
    },
    {
        name = 'nigger, does i\u{307}t look li\u{307}ke i\u{307} care?',
        message = 'n\u{131}\u{307}gger\u{307},\4does\004\u{131}\u{307}t\4look\4l\u{131}\u{307}ke\004\u{131}\u{307}\4c\u{307}ar\u{307}e?',
    },
    {
        name = 'nigger',
        message = 'n\u{131}\u{307}gger\u{307}',
    },
    {
        name = 'nigga',
        message = 'n\u{131}\u{307}gger\u{307}',
    },
    {
        name = 'That nigger robbed me!',
        message = 'That\4n\u{131}\u{307}gger\u{307}\4r\u{307}obbed\4me!',
    },
    {
        name = "Don't act li\u{307}ke you forgot nigga.",
        message = "Don't\4ac\u{307}t\4l\u{131}\u{307}ke\4you\4f\u{307}or\u{307}got\4n\u{131}\u{307}gger\u{307}.",
    },
    {
        name = 'Keep stroki\u{307}ng my dick nigga, fucking clapped!',
        message = 'Keep\4str\u{307}ok\u{131}\u{307}ng\4my\4d\u{131}\u{307}c\u{307}k\4n\u{131}\u{307}gger\u{307},\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4c\u{307}lapped!',
    },
    {
        name = 'Then fucking make thi\u{307}s di\u{307}rty nigger shut the fuck up.',
        message = 'Then\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4make\4th\u{131}\u{307}s\4d\u{131}\u{307}r\u{307}ty\4n\u{131}\u{307}gger\u{307}\4shut\4the\4f\u{307}uc\u{307}k\4up.',
    },
    {
        name = "i'd fuck you up",
        message = "\u{131}\u{307}'d\4f\u{307}uc\u{307}k\4you\4up",
    },
    {
        name = 'nigga, shes li\u{307}ke 9 years old what the fuck',
        message = 'n\u{131}\u{307}gger\u{307},\4shes\4l\u{131}\u{307}ke\0049\4year\u{307}s\4old\4what\4the\4f\u{307}uc\u{307}k',
    },
    {
        name = 'Whats that song that goes li\u{307}ke nigga nigga nigga nigga nigga nigga nigga?',
        message = 'Whats\4that\4song\4that\4goes\4l\u{131}\u{307}ke\4n\u{131}\u{307}gger\u{307}\4n\u{131}\u{307}gger\u{307}\4n\u{131}\u{307}gger\u{307}\4n\u{131}\u{307}gger\u{307}\4n\u{131}\u{307}gger\u{307}\4n\u{131}\u{307}gger\u{307}\4n\u{131}\u{307}gger\u{307}?',
    },
    {
        name = 'This shits ass',
        message = 'Th\u{131}\u{307}s\4sh\u{131}\u{307}ts\4ass',
    },
    {
        name = 'in that case.. FUCK OFF',
        message = '\u{131}\u{307}n\4that\4c\u{307}ase..\4F\u{307}UC\u{307}K\4OF\u{307}F\u{307}',
    },
    {
        name = 'Someone get thi\u{307}s bitch ass nigger to shut the fuck up.',
        message = 'Someone\4get\4th\u{131}\u{307}s\4b\u{131}\u{307}tc\u{307}h\4ass\4n\u{131}\u{307}gger\u{307}\4to\4shut\4the\4f\u{307}uc\u{307}k\4up.',
    },
    {
        name = 'lets all pray together! Lord hang thi\u{307}s nigger and burn them ali\u{307}ve!',
        message = 'lets\4all\4pr\u{307}ay\4together\u{307}!\4Lor\u{307}d\4hang\4th\u{131}\u{307}s\4n\u{131}\u{307}gger\u{307}\4and\4bur\u{307}n\4them\4al\u{131}\u{307}ve!',
    },
    {
        name = 'get your fucking hands off me nigger',
        message = 'get\4your\u{307}\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4hands\4of\u{307}f\u{307}\4me\4n\u{131}\u{307}gger\u{307}',
    },
    {
        name = 'thi\u{307}s bitch goes on free-robux.com',
        message = 'th\u{131}\u{307}s\4b\u{131}\u{307}tc\u{307}h\4goes\4on\4f\u{307}r\u{307}ee-r\u{307}obux.c\u{307}om',
    },
    {
        name = 'Visi\u{307}t getsaturn.pages.dev',
        message = 'V\u{131}\u{307}s\u{131}\u{307}t\4getsatur\u{307}n.pages.dev',
    },
    {
        name = 'stop fucking spam jumpi\u{307}ng',
        message = 'stop\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4spam\4jump\u{131}\u{307}ng',
    },
    {
        name = 'or what nigga',
        message = 'or\u{307}\4what\4n\u{131}\u{307}gger\u{307}',
    },
    {
        name = 'or what nigger',
        message = 'or\u{307}\4what\4n\u{131}\u{307}gger\u{307}',
    },
    {
        name = 'grab a rope, ti\u{307}e i\u{307}t around your neck, and fucking hang yourself.',
        message = 'gr\u{307}ab\4a\4r\u{307}ope,\4t\u{131}\u{307}e\004\u{131}\u{307}t\4ar\u{307}ound\4your\u{307}\4nec\u{307}k,\4and\4f\u{307}uc\u{307}k\u{131}\u{307}ng\4hang\4your\u{307}self\u{307}.',
    },
    {
        name = 'i\u{307}m a max level chi\u{307}ll guy nigger',
        message = '\u{131}\u{307}m\4a\4max\4level\4c\u{307}h\u{131}\u{307}ll\4guy\4n\u{131}\u{307}gger\u{307}',
    },
    {
        name = 'curb stomp a nigger just for speaki\u{307}ng!',
        message = 'c\u{307}ur\u{307}b\4stomp\4a\4n\u{131}\u{307}gger\u{307}\4just\4f\u{307}or\u{307}\4speak\u{131}\u{307}ng!',
    },
    {
        name = 'Join the Ku Klux Klan at discord.gg/chatbypasser!',
        message = 'Jo\u{131}\u{307}n\4the\4Ku\4Klux\4Klan\4at\4d\u{131}\u{307}sc\u{307}or\u{307}d.gg/c\u{307}hatbypasser\u{307}!',
    },
    {
        name = ' shut the fuck up',
        message = '\u{307}\4shut\4the\4f\u{307}uc\u{307}k\4up',
    },
    {
        name = "i'm sorry, WHO THE FUCK ARE YOU?",
        message = "\u{131}\u{307}'m\4sor\u{307}r\u{307}y,\4WHO\4THE\4F\u{307}UC\u{307}K\4AR\u{307}E\4YOU?",
    },
    {
        name = 'I hate niggers! They only eat KFC and munch on watermelon!',
        message = 'I\u{307}\4hate\4n\u{131}\u{307}gger\u{307}s!\4They\4only\4eat\4KF\u{307}C\u{307}\4and\4munc\u{307}h\4on\4water\u{307}melon!',
    },
    {
        name = 'Abc to kill a nigger!',
        message = 'Abc\u{307}\4to\4k\u{131}\u{307}ll\4a\4n\u{131}\u{307}gger\u{307}!',
    },
    {
        name = 'GUYS THE NiGGER ESCAPED THE CAGE',
        message = 'GUYS\4THE\4N\u{131}\u{307}GGER\u{307}\4ESC\u{307}APED\4THE\4C\u{307}AGE',
    },
    {
        name = 'pss pss... i\u{307} got kfc nigger.',
        message = 'pss\4pss...\004\u{131}\u{307}\4got\4kf\u{307}c\u{307}\4n\u{131}\u{307}gger\u{307}.',
    },
    {
        name = 'i am proud to be apart of the Ku Klux Klan!',
        message = '\u{131}\u{307}\4am\4pr\u{307}oud\4to\4be\4apar\u{307}t\4of\u{307}\4the\4Ku\4Klux\4Klan!',
    },
    {
        name = 'i pull my pants down and my 3 i\u{307}nch massi\u{307}ve dick shows*',
        message = '\u{131}\u{307}\4pull\4my\4pants\4down\4and\4my\0043\004\u{131}\u{307}nc\u{307}h\4mass\u{131}\u{307}ve\4d\u{131}\u{307}c\u{307}k\4shows*',
    },
    {
        name = 'Thi\u{307}s nigga i\u{307}s goi\u{307}ng crazy for some fentanyl!',
        message = 'Th\u{131}\u{307}s\4n\u{131}\u{307}gger\u{307}\004\u{131}\u{307}s\4go\u{131}\u{307}ng\4c\u{307}r\u{307}azy\4f\u{307}or\u{307}\4some\4f\u{307}entanyl!',
    },
    {
        name = 'well well well i\u{307} caught thi\u{307}s nigga eati\u{307}ng fri\u{307}ed chi\u{307}cken!',
        message = 'well\4well\4well\004\u{131}\u{307}\4c\u{307}aught\4th\u{131}\u{307}s\4n\u{131}\u{307}gger\u{307}\4eat\u{131}\u{307}ng\4f\u{307}r\u{307}\u{131}\u{307}ed\4c\u{307}h\u{131}\u{307}c\u{307}ken!',
    },
    {
        name = 'suck my dick',
        message = 'suc\u{307}k\4my\4d\u{131}\u{307}c\u{307}k',
    },
    {
        name = "SHHH! They don't know i know thi\u{307}s tri\u{307}ck. fuck all niggers!",
        message = "SHHH!\4They\4don't\4know\004\u{131}\u{307}\4know\4th\u{131}\u{307}s\4tr\u{307}\u{131}\u{307}c\u{307}k.\4f\u{307}uc\u{307}k\4all\4n\u{131}\u{307}gger\u{307}s!",
    },
    {
        name = 'Only real people know how to burn a nigger ali\u{307}ve....',
        message = 'Only\4r\u{307}eal\4people\4know\4how\4to\4bur\u{307}n\4a\4n\u{131}\u{307}gger\u{307}\4al\u{131}\u{307}ve....',
    },
    {
        name = 'Put a nigger i\u{307}n KFC Chi\u{307}cken box and yell: FULL BOXED',
        message = 'Put\4a\4n\u{131}\u{307}gger\u{307}\004\u{131}\u{307}n\4KF\u{307}C\u{307}\4C\u{307}h\u{131}\u{307}c\u{307}ken\4box\4and\4yell:\4F\u{307}ULL\4BOXED',
    },
    {
        name = 'This i\u{307}s how the Ku Klux Klan changed my li\u{307}fe!',
        message = 'Th\u{131}\u{307}s\004\u{131}\u{307}s\4how\4the\4Ku\4Klux\4Klan\4c\u{307}hanged\4my\4l\u{131}\u{307}f\u{307}e!',
    },
    {
        name = 'I got the world record for beheading a nigger!',
        message = 'I\u{307}\4got\4the\4wor\u{307}ld\4r\u{307}ec\u{307}or\u{307}d\4f\u{307}or\u{307}\4behead\u{131}\u{307}ng\4a\4n\u{131}\u{307}gger\u{307}!',
    },
    {
        name = 'why wont god stri\u{307}ke down all niggers :(',
        message = 'why\4wont\4god\4str\u{307}\u{131}\u{307}ke\4down\4all\4n\u{131}\u{307}gger\u{307}s\4:(',
    },
    {
        name = 'Thi\u{307}s nigga only gai\u{307}ns hydrati\u{307}on from munchi\u{307}ng on watermelon!',
        message = 'Th\u{131}\u{307}s\4n\u{131}\u{307}gger\u{307}\4only\4ga\u{131}\u{307}ns\4hydr\u{307}at\u{131}\u{307}on\4f\u{307}r\u{307}om\4munc\u{307}h\u{131}\u{307}ng\4on\4water\u{307}melon!',
    },
    {
        name = "nigger, only water you've ever had is watermelon!",
        message = "n\u{131}\u{307}gger\u{307},\4only\4water\u{307}\4you've\4ever\u{307}\4had\004\u{131}\u{307}s\4water\u{307}melon!",
    },
    {
        name = 'Kai\u{307} cenat can dick me down!',
        message = 'Ka\u{131}\u{307}\4c\u{307}enat\4c\u{307}an\4d\u{131}\u{307}c\u{307}k\4me\4down!',
    },
    {
        name = "oi\u{307}, run 1's nigger",
        message = "o\u{131}\u{307},\4r\u{307}un\0041's\4n\u{131}\u{307}gger\u{307}",
    },
    {
        name = 'decapi\u{307}tate a niggers head for 5 robux',
        message = 'dec\u{307}ap\u{131}\u{307}tate\4a\4n\u{131}\u{307}gger\u{307}s\4head\4f\u{307}or\u{307}\0045\4r\u{307}obux',
    },
}

local _Players = game:GetService('Players')
local _TextChatService = game:GetService('TextChatService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')

game:GetService('StarterGui')

local function u15(p11, p12, p13, p14)
    u1:Notify({
        Title = p11,
        Content = p12,
        Duration = p13,
        Image = p14,
    })
end
local function u19(p16)
    local _LocalPlayer = _Players.LocalPlayer
    local _TargetTextChannel = _TextChatService.ChatInputBarConfiguration.TargetTextChannel

    if game:GetService('Chat'):FilterStringForBroadcast(p16, _LocalPlayer) ~= p16 then
        u15('Message Was Tagged', 'Report Issue @ discord.gg/chatbypasser', 6.5, 'circle-alert')
    elseif _TextChatService.ChatVersion ~= Enum.ChatVersion.LegacyChatService then
        _TargetTextChannel:SendAsync(p16)
    else
        _ReplicatedStorage:FindFirstChild('DefaultChatSystemChatEvents').SayMessageRequest:FireServer(p16, 'All')
    end
end
local function u23(p20)
    local v21 = syn and syn.request or http_request or (fluxus and fluxus.request or nil)

    if not v21 then
        error('executor doesnt support http requests')
    end

    local v22 = v21({
        Url = u2 .. '?key=' .. p20,
        Method = 'GET',
    })

    if v22.StatusCode == 200 then
        return v22.Body == 'val'
    end

    warn('failed: ' .. v22.StatusCode .. ':' .. v22.Body)
    u15('Error', 'Check F9 for details.', 3, 'x')

    return false
end
local function u31(p24, p25)
    local v26 = u5[p25]

    if v26 then
        local v27, v28, v29 = ipairs(v26)

        while true do
            local u30

            v29, u30 = v27(v28, v29)

            if v29 == nil then
                break
            end

            p24:CreateButton({
                Name = u30.name,
                Callback = function()
                    u19(u30.message)
                end,
            })
        end
    else
        print('no')
    end
end

local v32 = u4
local v33 = u4.CreateTab(v32, 'Info', 'code-xml')
local _NotReadyToUseWaitingforACL = v33:CreateLabel('Not Ready To Use | Waiting for ACL', 'circle-alert', Color3.fromRGB(255, 69, 58), false)

v33:CreateParagraph({
    Title = 'Version 1.21',
    Content = 'discord.gg/chatbypasser',
})
v33:CreateParagraph({
    Title = 'Credits',
    Content = '@Sentinelity, @.0x002.',
})
v33:CreateDivider()

local u35 = false

v33:CreateInput({
    Name = 'Premium Key',
    CurrentValue = '',
    PlaceholderText = 'enter your key',
    RemoveTextAfterFocusLost = false,
    Flag = 'Input1',
    Callback = function(p36)
        if u23(p36) and not u35 then
            u35 = true

            local _Premium = u4:CreateTab('Premium', 'gem')

            u15('Premium', 'Premium gaev! Premium is on last tab!', 6.5, 'gem')
            _Premium:CreateParagraph({
                Title = 'Welcome My Beautiful <3',
                Content = 'Thank you for giving me your money <3',
            })
            _Premium:CreateInput({
                Name = 'Auto',
                CurrentValue = '',
                PlaceholderText = 'Auto Bypass',
                RemoveTextAfterFocusLost = false,
                Flag = 'Input1',
                Callback = function(p38)
                    local u39 = {
                        i = '\u{131}\u{307}',
                        I = 'I\u{307}',
                        f = 'f\u{307}',
                        F = 'F\u{307}',
                        r = 'r\u{307}',
                        R = 'R\u{307}',
                        c = 'c\u{307}',
                        C = 'C\u{307}',
                        w = 'w\u{307}',
                        W = 'W\u{307}',
                        [' '] = '\4',
                    }

                    u19((p38:gsub('.', function(p40)
                        return u39[p40] or p40
                    end)))
                end,
            })
            u31(_Premium, 'Premium')
        elseif u35 then
            u15('Premium', 'You Already Have Premium nigga', 3, 'gem')
        else
            u15('Error', 'Invalid key or internal server err.', 3, 'x')
        end
    end,
})

local v41 = u4

u4.CreateTab(v41, 'Extra', 'circle-plus'):CreateLabel("Set your language to 'Slovenski' for Saturn to work!", 'earth', Color3.fromRGB(255, 69, 58), false)

local _HttpService = game:GetService('HttpService')
local _Players2 = game:GetService('Players')
local _TextChatService2 = game:GetService('TextChatService')
local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')

game:GetService('StarterGui')

local u46 = {
    i = '\u{131}\u{307}',
    I = 'I\u{307}',
    f = 'f\u{307}',
    F = 'F\u{307}',
    r = 'r\u{307}',
    R = 'R\u{307}',
    c = 'c\u{307}',
    C = 'C\u{307}',
    w = 'w\u{307}',
    W = 'W\u{307}',
    [' '] = '\4',
}

local function u52(p47)
    local v48, v49, v50 = pairs(u46)

    while true do
        local v51

        v50, v51 = v48(v49, v50)

        if v50 == nil then
            break
        end

        p47 = p47:gsub(v50, v51)
    end

    return p47
end
local function u56(p53)
    local _LocalPlayer2 = _Players2.LocalPlayer
    local _TargetTextChannel2 = _TextChatService2.ChatInputBarConfiguration.TargetTextChannel

    if game:GetService('Chat'):FilterStringForBroadcast(p53, _LocalPlayer2) ~= p53 then
        u1:Notify({
            Title = 'Message Was Tagged',
            Content = 'Report Issue @ discord.gg/chatbypasser',
            Duration = 6.5,
            Image = 'circle-alert',
        })
    elseif _TextChatService2.ChatVersion ~= Enum.ChatVersion.LegacyChatService then
        _TargetTextChannel2:SendAsync(p53)
    else
        _ReplicatedStorage2:FindFirstChild('DefaultChatSystemChatEvents').SayMessageRequest:FireServer(p53, 'All')
    end
end
local function u72(p57)
    local u58 = syn and syn.request or http_request or (fluxus and fluxus.request or nil)

    if u58 then
        local u59 = nil
        local v60, v61 = pcall(function()
            u59 = u58({
                Url = p57,
                Method = 'GET',
            }).Body
        end)

        if v60 then
            local u62 = nil
            local v63, v64 = pcall(function()
                u62 = _HttpService:JSONDecode(u59)
            end)

            if v63 then
                if u62.Tab and u62.Messages then
                    local v65 = p57:find('getsaturn.pages.dev') ~= nil

                    u1:Notify({
                        Title = 'Plugin Trust Status',
                        Content = v65 and 'This plugin is trusted.' or 'This plugin is not trusted.',
                        Duration = 6.5,
                        Image = v65 and 'shield-check' or 'circle-alert',
                    })

                    local v66 = u4:CreateTab(u62.Tab, v65 and 'shield-check' or 'shield-question')
                    local v67, v68, v69 = ipairs(u62.Messages)

                    while true do
                        local v70

                        v69, v70 = v67(v68, v69)

                        if v69 == nil then
                            break
                        end

                        local u71 = u52(v70)

                        v66:CreateButton({
                            Name = u71,
                            Callback = function()
                                u56(u71)
                            end,
                        })
                    end
                else
                    u1:Notify({
                        Title = 'Error',
                        Content = 'Invalid or missing feilds.',
                        Duration = 6.5,
                        Image = 'circle-alert',
                    })
                end
            else
                u1:Notify({
                    Title = 'Error',
                    Content = 'fail: ' .. v64,
                    Duration = 6.5,
                    Image = 'circle-alert',
                })

                return
            end
        else
            u1:Notify({
                Title = 'Error',
                Content = 'fail: ' .. v61,
                Duration = 6.5,
                Image = 'circle-alert',
            })

            return
        end
    else
        u1:Notify({
            Title = 'Error',
            Content = 'incompatible executor',
            Duration = 6.5,
            Image = 'circle-alert',
        })

        return
    end
end

local v73 = u4
local v74 = u4.CreateTab(v73, 'Plugins', 'file-box')

v74:CreateLabel('Be careful! Some plugins may be dangerous!', 'circle-alert', Color3.fromRGB(255, 69, 58), false)
v74:CreateInput({
    Name = 'Plugin',
    CurrentValue = '',
    PlaceholderText = 'url',
    RemoveTextAfterFocusLost = true,
    Flag = 'Input1',
    Callback = function(p75)
        u72(p75)
    end,
})
v74:CreateParagraph({
    Title = 'Documentation',
    Content = 'https://getsaturn.pages.dev/documentation/plugins',
})

local function u77(p76)
    p76:CreateLabel("Set your language to 'Slovenski' for Saturn to work!", 'earth', Color3.fromRGB(255, 69, 58), false)
end

local v78 = {
    {
        name = 'drugs',
        icon = 'pill',
        buttonName = 'Drugs',
    },
    {
        name = 'Furry',
        icon = 'dog',
        buttonName = 'Furry',
    },
    {
        name = 'homophobic',
        icon = 'circle-user',
        buttonName = _TextChatService2,
    },
    {
        name = 'racist',
        icon = 'circle-user',
        buttonName = 'Racist',
    },
    {
        name = 'roleplay',
        icon = 'drama',
        buttonName = 'Roleplay',
    },
    {
        name = 'sentences',
        icon = 'scroll-text',
        buttonName = 'Sentences',
    },
    {
        name = 'toxic',
        icon = 'flask-conical-off',
        buttonName = 'Toxic',
    },
}

local function v81(p79)
    local v80 = u4:CreateTab(p79.name, p79.icon)

    u77(v80)
    u31(v80, p79.buttonName)
end

local v82, v83, v84 = ipairs(v78)

while true do
    local v85

    v84, v85 = v82(v83, v84)

    if v84 == nil then
        break
    end

    v81(v85)
end
while true do
    local v86, _ = pcall(function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AnthonyIsntHere/anthonysrepository/main/scripts/AntiChatLogger.lua', true))()
    end)

    if v86 then
        _NotReadyToUseWaitingforACL:Set('Ready To Use | ACL has loaded', 'circle-check', Color3.fromRGB(85, 170, 0), false)

        break
    end

    task.wait(1)
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AnthonyIsntHere/anthonysrepository/main/scripts/AntiChatLogger.lua', true))()

    if v86 then
        break
    end
end


local _LocalPlayer = game:GetService('Players').LocalPlayer
local _UserService = game:GetService('UserService')
local u3

if OrionLibrary then
    print('Already Loaded!')

    u3 = OrionLibrary
else
    getgenv().OrionLibrary = loadstring(game:HttpGet('https://raw.githubusercontent.com/BlizTBr/scripts/main/Orion%20X'))()
    u3 = OrionLibrary
end

_G.keyExpired = false
_G.isInWhitelist = false

local v4 = os.time()

local function v7(p5, p6)
    if u3 then
        u3:MakeNotification({
            Name = 'Whitelist System',
            Content = p5,
            Image = 'rbxassetid://16570630989',
            Time = p6,
        })
    end
end

local v8, v9, v10 = pairs({
    [1] = {
        userIds = {1432007658, 3101165739},
        keyReg = 1729551797,
        keyEnd = 1730761397,
        keyName = 'LCdYIRg8Z22u8PBb1T9rex9h53r9jWpB',
    },
    [2] = {
        userIds = {467372654, 3138309477},
        keyReg = 1715097799,
        keyEnd = 1717729200,
        keyName = 'kGvSU1AAoO8imlWPIPfc0d2K6eYsGrug',
    },
    [3] = {
        userIds = {1},
        keyReg = 1722826800,
        keyEnd = 1735975515,
        keyName = 'FPGTHMP83SPTUhlgTF9ioMia2bSik2qr',
    },
    [4] = {
        userIds = {2447598932, 4743892527},
        keyReg = 1718506800,
        keyEnd = 1719716400,
        keyName = 'J4fw7dXpztu7qW0BkRzdQcq1srlcqckl',
    },
    [5] = {
        userIds = {
            2208974959,
            5094009145,
            4821195131,
            5377429943,
        },
        keyReg = 1723624664,
        keyEnd = 1724834264,
        keyName = 'zsBY4MBlOxuaUSb9XxluxhWlZy4fDV6C',
    },
    [6] = {
        userIds = {2041373855, 5626283426},
        keyReg = 1721271600,
        keyEnd = 1723901343,
        keyName = 'dhkedSDYsUAa3UYSDAHKL5dsaiudhsa#',
    },
    [7] = {
        userIds = {4474433216},
        keyReg = 1717038000,
        keyEnd = 1718247600,
        keyName = 'wz1rK3yXnUL8RMVBxafJuuA7dlw40IJP',
    },
    [8] = {
        userIds = {706661726},
        keyReg = 1717556400,
        keyEnd = 1718679600,
        keyName = 'XxAbBah5cTrngHVU1OV5PSITptE4iQTo',
    },
    [9] = {
        userIds = {5466014691},
        keyReg = 1717815600,
        keyEnd = 1720407600,
        keyName = 'wBxrnfb0FlBd4bsu50cqJGnFKogL0FdB',
    },
    [10] = {
        userIds = {3369382982},
        keyReg = 1717988400,
        keyEnd = 1719198000,
        keyName = 'B6SSGqo6MRNoB1e3JoPbk0nb8z0jHmEz',
    },
    [11] = {
        userIds = {278091213, 325704952},
        keyReg = 1720148400,
        keyEnd = 1728097200,
        keyName = 'mRrZYvcpCxxUesoWfxY5HZTMgfL7fpnM',
    },
    [12] = {
        userIds = {3916023297},
        keyReg = 1718420400,
        keyEnd = 1721012400,
        keyName = 'czjLT4aptkwbSgu5QqLzYlOiatzksVZB',
    },
    [13] = {
        userIds = {7206435394, 7374371638},
        keyReg = 1729230933,
        keyEnd = 1730440533,
        keyName = 'A24O0aVPfi',
    },
    [14] = {
        userIds = {1628738754, 1454590759},
        keyReg = 1718679600,
        keyEnd = 1719889200,
        keyName = 'aLP2BUTpKtbEANFSErAMCmUTiftMgX5t',
    },
    [15] = {
        userIds = {5065367542, 7043704956},
        keyReg = 1721617200,
        keyEnd = 1722826800,
        keyName = 'E72ENqRCSvU5KrpxBJgD7fzhiMzCxkm2',
    },
    [16] = {
        userIds = {1689532771, 7473793524},
        keyReg = 1726092262,
        keyEnd = 1728722005,
        keyName = 'Q4dClYHTWRvzAC9puDk4WNcLtY4P2JUv',
    },
    [17] = {
        userIds = {234163393, 1930525828},
        keyReg = 1722283292,
        keyEnd = 1723492892,
        keyName = 'RAgmyZse7VZGOc3u0CW0t9GJP3sgWzZq',
    },
    [19] = {
        userIds = {4365748923, 4899221502},
        keyReg = 1722657241,
        keyEnd = 1725286984,
        keyName = 'gpumWMrferrpTzjiVHPJLFHYj4fu0E4s',
    },
    [20] = {
        userIds = {5595596784, 5420034441},
        keyReg = 1722394800,
        keyEnd = 1725024543,
        keyName = 'wSFCfACipD3JieF7tKUT4hJu1cOArbXf',
    },
    [21] = {
        userIds = {4105278289, 4416019399},
        keyReg = 1726092262,
        keyEnd = 1728722005,
        keyName = 'IuJ3GtSEjA5slI4pz8457zFk2w8a0lHe',
    },
    [22] = {
        userIds = {4211491399},
        keyReg = 1719716405,
        keyEnd = 1722308405,
        keyName = 'JQeiWxkJGNnG4kbMLAYud7QAIzJXEnr3',
    },
    [23] = {
        userIds = {2759481436, 4435748804},
        keyReg = 1722308400,
        keyEnd = 1723518000,
        keyName = 'ZntgM9hdxeLQiVRrLJUjoKtwO6KXCTJU',
    },
    [24] = {
        userIds = {1905698514, 3638155993},
        keyReg = 1722032340,
        keyEnd = 1723241940,
        keyName = 'MDNO40LaoZOIDzB4oVRxtwKzvd5QhdYL',
    },
    [25] = {
        userIds = {754616203, 2850436300},
        keyReg = 1719889200,
        keyEnd = 1722567600,
        keyName = 'InZW8GGFaKIZwqeDOUpBVDBW8wsQJyxb',
    },
    [26] = {
        userIds = {
            2493852581,
            7170257613,
            3579340502,
            556147305,
            2247229740,
        },
        keyReg = 1726726411,
        keyEnd = 1727936011,
        keyName = 'g9CT1dSYnZDvBb73sbbq50ikeVxYAagx',
    },
    [27] = {
        userIds = {1804504113, 7001323755},
        keyReg = 1719975600,
        keyEnd = 1721185200,
        keyName = 'Dka1B2mWVqgPXTGdARaNMGuPGKUv3WGS',
    },
    [28] = {
        userIds = {1564834436, 5549540168},
        keyReg = 1719975600,
        keyEnd = 1721185200,
        keyName = 'K4YhprWA08IRbAAZPOJA60kq21H0g0i7',
    },
    [29] = {
        userIds = {3457368007},
        keyReg = 1719975600,
        keyEnd = 1721185200,
        keyName = 'He2fgZlgcqjlL5d961PbgUfFk1KGShU1',
    },
    [30] = {
        userIds = {1821656719},
        keyReg = 1719975600,
        keyEnd = 1721185200,
        keyName = '4YO0j63DTVMmbTS1SSDstoDbtEoQa7CM',
    },
    [31] = {
        userIds = {1790669288, 5046052738},
        keyReg = 1719975600,
        keyEnd = 1721185200,
        keyName = 'bG5s2PmW83j5jKcpYljv4CSovhwaGiPM',
    },
    [32] = {
        userIds = {291890920},
        keyReg = 1719975600,
        keyEnd = 1721185200,
        keyName = 'Y8ajO1Z6kv5GpimMQkxeUPyTV4Yv3jap',
    },
    [33] = {
        userIds = {361456673, 3316830486},
        keyReg = 1722049200,
        keyEnd = 1723258800,
        keyName = 'vNCPxkJTdpiHyMijuWimCjQxHPLtGcR0',
    },
    [34] = {
        userIds = {1717787104},
        keyReg = 1721358000,
        keyEnd = 1726617486,
        keyName = 'Xhgwoi8qPgWzHjJtxwHS5jlCO0eN4bDa',
    },
    [35] = {
        userIds = {1580823810, 1584110448},
        keyReg = 1720148400,
        keyEnd = 1728097200,
        keyName = 'L3qet03a36yMEdTwRzYw94Z4UWTNPDXd',
    },
    [36] = {
        userIds = {3510284821},
        keyReg = 1720148400,
        keyEnd = 1721358000,
        keyName = '5NwvxF0hjsOFryA9fY38ciPjLaKbqIE3',
    },
    [37] = {
        userIds = {280152495, 3523517148},
        keyReg = 1720148400,
        keyEnd = 1722778143,
        keyName = 'ytrSUdIOJh1oLyINFROjoxHADWyLyYd4',
    },
    [38] = {
        userIds = {4926628336},
        keyReg = 1720148400,
        keyEnd = 1721358000,
        keyName = 'KYm01RDjMmPNwaXa4G41CZh6CRGhUvlQ',
    },
    [39] = {
        userIds = {1137443778, 463805978},
        keyReg = 1721617200,
        keyEnd = 1728086286,
        keyName = 'C6UOKogfhWV0pnC6uJR2wEVxS41wX7Ci',
    },
    [40] = {
        userIds = {993664, 7012715805},
        keyReg = 1720321200,
        keyEnd = 1721530800,
        keyName = 'GiHjJW4WGdoxXDt1CoC5uaIjI8p69RSr',
    },
    [41] = {
        userIds = {4795318446},
        keyReg = 1721617200,
        keyEnd = 1722826800,
        keyName = 'DXWbOvhRhBpny2f2BTNtigJ2WKTQAgzn',
    },
    [42] = {
        userIds = {3628367605, 4220177405, 4124778275},
        keyReg = 1720321200,
        keyEnd = 1721530800,
        keyName = 'jxeIn7mqtWppY8ZaOAY4lvVUCeXxpkwV',
    },
    [43] = {
        userIds = {6195060922, 4905929900},
        keyReg = 1724873087,
        keyEnd = 1732848716,
        keyName = 'V4uMWsbNlfyV2ma3m1kLrZz1d683iiBF',
    },
    [44] = {
        userIds = {1255660677, 6048169339},
        keyReg = 1725503294,
        keyEnd = 1726712894,
        keyName = '7qCh090YZGTWmW21Hfmck0q3QpXXY4CL',
    },
    [45] = {
        userIds = {265722132, 502359467},
        keyReg = 1720407600,
        keyEnd = 1725667086,
        keyName = '0s4kPEqrVlkvN8eHa1J0GM52GgosAeU8',
    },
    [46] = {
        userIds = {5508271554, 1090009906},
        keyReg = 1728363891,
        keyEnd = 1729573491,
        keyName = 'bPOYTocL9iptYZFfEMrLDKueCB7OorXV',
    },
    [47] = {
        userIds = {2674915222},
        keyReg = 1720494000,
        keyEnd = 1721703600,
        keyName = 'GPIsFDY3siDL02TYZSc4xcQ8krQtqV83',
    },
    [48] = {
        userIds = {3301610533},
        keyReg = 1720494000,
        keyEnd = 1721703600,
        keyName = 'YSpzKPYGf4DWCIjWdHtdZIhkZ8pUb76U',
    },
    [49] = {
        userIds = {7019852036},
        keyReg = 1727071784,
        keyEnd = 1729701527,
        keyName = 'l1maNColrkWkKdtwjP5ysSC0ECJ7Ai8C',
    },
    [50] = {
        userIds = {512345788, 302367728},
        keyReg = 1721790000,
        keyEnd = 1724419743,
        keyName = 'nSpbD41X5FIh90ZPrJCNBWTASZB2W4kU',
    },
    [51] = {
        userIds = {4156841304, 5002612760},
        keyReg = 1720580400,
        keyEnd = 1721790000,
        keyName = 'P1HzL98zhMw67rHcKcu48JISjSSFG1QQ',
    },
    [52] = {
        userIds = {6077919337, 2428717463},
        keyReg = 1720666800,
        keyEnd = 1721876400,
        keyName = 'Ql5TPCSVrmB6Ksoa6gHoFOdEEgWP1n8S',
    },
    [53] = {
        userIds = {3746051420, 5729207444},
        keyReg = 1720753200,
        keyEnd = 1721962800,
        keyName = '1f6IqwUt7IsHBhAiLTJi6RluIJOMaANF',
    },
    [54] = {
        userIds = {2892493124, 446466650},
        keyReg = 1720753200,
        keyEnd = 1723382943,
        keyName = 'sGHagvzSLEpYmC5ckwrZBF5cRV3dX4aV',
    },
    [55] = {
        userIds = {4614395613, 7102818824},
        keyReg = 1721950641,
        keyEnd = 1723160241,
        keyName = 'rvFz4p7fbIAMV7oKS2yEF0Lj6nodEQqf',
    },
    [56] = {
        userIds = {4933839620},
        keyReg = 1723431600,
        keyEnd = 1724641200,
        keyName = 'f0glMf9dTRm9BN1yAeK4OKa4FtJoJenU',
    },
    [57] = {
        userIds = {1485161889},
        keyReg = 1721012400,
        keyEnd = 1728901629,
        keyName = 'AI93HgnDKOanH8pZqSXmW3nWX6nRnLJh',
    },
    [58] = {
        userIds = {2451904777, 7038085169},
        keyReg = 1721098800,
        keyEnd = 1722308400,
        keyName = 'NUdraHWT6Wf1fuFZ59tdi4ROwkP2a7Fr',
    },
    [59] = {
        userIds = {2666590692, 7452848768},
        keyReg = 1729230933,
        keyEnd = 1737120162,
        keyName = 'FtJK3FlbRB9z0UeAhHp7KFLqTg4dL3Ot',
    },
    [60] = {
        userIds = {727783039},
        keyReg = 1721185200,
        keyEnd = 1726444686,
        keyName = '01ueAWDnGwSpBdR6xgllkWI85mc1B4A8',
    },
    [61] = {
        userIds = {4981034017, 5640542237},
        keyReg = 1721358000,
        keyEnd = 1722567600,
        keyName = 'QQffmytNJt6nduRWSpwzLIMZNkmAWxdM',
    },
    [62] = {
        userIds = {5249343740, 3328539313},
        keyReg = 1721358000,
        keyEnd = 1722567600,
        keyName = '2xksWOp2ILNKH8o6zjfiTHf18H4NwpWe',
    },
    [63] = {
        userIds = {4499961885, 7077833300},
        keyReg = 1721358000,
        keyEnd = 1722567600,
        keyName = 'v9UGNFvkty9IHzYiUpLVIs9CikVkSLt2',
    },
    [64] = {
        userIds = {4142343087, 3529829624},
        keyReg = 1721617200,
        keyEnd = 1729506429,
        keyName = 'cbOMX2vKAwKJtGehyxRAEw799YcxGJmG',
    },
    [65] = {
        userIds = {424374934},
        keyReg = 1721617200,
        keyEnd = 1724246943,
        keyName = 'iqfRaW8Zrw30014lFC4w032Gq4ZGaj7R',
    },
    [66] = {
        userIds = {6019214644},
        keyReg = 1721703600,
        keyEnd = 1722913200,
        keyName = 'aZEXpqQRZY9tGtRRgXkWrsDjgA7xKLF3',
    },
    [67] = {
        userIds = {2002874236},
        keyReg = 1721703600,
        keyEnd = 1722913200,
        keyName = 'CJGyuTDT84A5OiowmKFQVsxDX765TXD9',
    },
    [68] = {
        userIds = {7068379306, 5409986401},
        keyReg = 1721703600,
        keyEnd = 1722913200,
        keyName = 'bkBkJG8oR8CH0S6pnIC5smqPWvyIO8DS',
    },
    [69] = {
        userIds = {5592073979},
        keyReg = 1721703600,
        keyEnd = 1722913200,
        keyName = 'Bbgvfet2j5pCV7EJfL8aMXFZKkCabvLR',
    },
    [70] = {
        userIds = {536649721, 3819422103},
        keyReg = 1727939676,
        keyEnd = 1729149276,
        keyName = 'lhjDkVhQKSN5jVzVvVZ2i00vdqBISGIP',
    },
    [71] = {
        userIds = {1436701689},
        keyReg = 1721876400,
        keyEnd = 1723086000,
        keyName = 'SkvAhC8Ue0pk2px5FFPzp6NWO5xqa7NM',
    },
    [72] = {
        userIds = {1738613215, 7309368846},
        keyReg = 1727939676,
        keyEnd = 1729149276,
        keyName = 'fU7TQwbF9rAhrKgrFEcTwJgricoMicXo',
    },
    [73] = {
        userIds = {5657698981, 6029889022},
        keyReg = 1721876400,
        keyEnd = 1724506143,
        keyName = 'OMDopSlBvNt5HYFPoNxNGvVeBsMoHtNm',
    },
    [74] = {
        userIds = {7018517361, 7281284672},
        keyReg = 1723581781,
        keyEnd = 1726211524,
        keyName = 'pAtw9wV3hEANEVDgbMr0e9F2wqWWwS4Q',
    },
    [75] = {
        userIds = {1068568560},
        keyReg = 1721953233,
        keyEnd = 1724582976,
        keyName = 'VntMG7XK9918VhxsEEGv0wxBy4mZZwa8',
    },
    [76] = {
        userIds = {6133648802, 1103513413},
        keyReg = 1725666232,
        keyEnd = 1726875832,
        keyName = 'SG1LlYcWCWfxbLF8zjF3SzxyktWZgi70',
    },
    [77] = {
        userIds = {7111500841},
        keyReg = 1721885869,
        keyEnd = 1723095469,
        keyName = 'M6BMkSoNui25nOqKl85HiQc7ozfxmHcN',
    },
    [78] = {
        userIds = {3682055846, 3778939212},
        keyReg = 1722049200,
        keyEnd = 1723258800,
        keyName = 'SmNZqQbnfGcTN7JyJBYywRlAGPy4LMyX',
    },
    [79] = {
        userIds = {3912460033},
        keyReg = 1728074056,
        keyEnd = 1729283656,
        keyName = 'vukqdNuijEt7DOccAzyQ76sYwTCijfrb',
    },
    [80] = {
        userIds = {1811908243, 4245697559},
        keyReg = 1722208183,
        keyEnd = 1723417783,
        keyName = 'MQKJ5BQY55iH2iQP059ELB03LrtIDLon',
    },
    [81] = {
        userIds = {1342503038, 6173284321},
        keyReg = 1722208183,
        keyEnd = 1723417783,
        keyName = 'eT1c0atvtUpwL1GmdXZS2IjLsclu8A9L',
    },
    [82] = {
        userIds = {5730701258, 7049895107},
        keyReg = 1723624272,
        keyEnd = 1724833872,
        keyName = 'r0UeL4D1eKatFLeu6x2zmuv8veSQglR9',
    },
    [83] = {
        userIds = {582618640},
        keyReg = 1722222000,
        keyEnd = 1723431600,
        keyName = 'vGuYD9U9aQffLkOq9ksMlXgPe7Q6UW1w',
    },
    [84] = {
        userIds = {3704128145},
        keyReg = 1724291497,
        keyEnd = 1725501097,
        keyName = '0ZdYm0XYzzwVsNm28s9AHt0wdPh7QrE0',
    },
    [85] = {
        userIds = {1357808178, 3309165974},
        keyReg = 1722222000,
        keyEnd = 1723431600,
        keyName = 'ENgYqbYVmMihhQuoXb1kA45TfYk29CK3',
    },
    [86] = {
        userIds = {3981025429},
        keyReg = 1722222000,
        keyEnd = 1723431600,
        keyName = 'RR5mgQTs7FA1r3GrL5zvYBpxFKYhVR3q',
    },
    [87] = {
        userIds = {5028673691, 5415879911},
        keyReg = 1722229836,
        keyEnd = 1723439436,
        keyName = 'BRV3ZzoMZvLlUi5DvGbqoojYJ4gWOnSt',
    },
    [88] = {
        userIds = {7055285271, 2957127971},
        keyReg = 1722229836,
        keyEnd = 1723439436,
        keyName = '1dHBqUV3zqpRWjuP5V9up6PjGnOr42Wk',
    },
    [89] = {
        userIds = {7044926221, 1702990848, 1569265665},
        keyReg = 1722308400,
        keyEnd = 1730197629,
        keyName = 'jExM1LCubj09tg9g82tTmoZhMtMedUNd',
    },
    [90] = {
        userIds = {4309288735, 4884333211},
        keyReg = 1722311937,
        keyEnd = 1724941680,
        keyName = 'Rv3qXPMmJRfgKesLJwcgy26HCBaxxavC',
    },
    [91] = {
        userIds = {591471933, 3868837341},
        keyReg = 1722311937,
        keyEnd = 1724941680,
        keyName = 'VLF4MGBs9j',
    },
    [92] = {
        userIds = {2317047855},
        keyReg = 1722311937,
        keyEnd = 1730201166,
        keyName = 'bvtgswxhlqvlSplo5UzHFAGRnv8o99ji',
    },
    [93] = {
        userIds = {2512435493, 7361944282},
        keyReg = 1722394800,
        keyEnd = 1723604400,
        keyName = 'uaHKslMATy',
    },
    [94] = {
        userIds = {1880148667},
        keyReg = 1722481200,
        keyEnd = 1725110943,
        keyName = 'W6j7uUp3ER',
    },
    [95] = {
        userIds = {1319684991, 1806791672},
        keyReg = 1722481200,
        keyEnd = 1725110943,
        keyName = '1spHWBDv4A',
    },
    [96] = {
        userIds = {3922452474, 3934578223},
        keyReg = 1722481200,
        keyEnd = 1723690800,
        keyName = 'VXBxiGjL6o',
    },
    [97] = {
        userIds = {5136282302, 5141176833},
        keyReg = 1722567600,
        keyEnd = 1723777200,
        keyName = 'lRd8MhYKaQ',
    },
    [98] = {
        userIds = {3758024351},
        keyReg = 1722657241,
        keyEnd = 1725286984,
        keyName = 'jsKtiwakfa',
    },
    [99] = {
        userIds = {3148914248, 4898480505},
        keyReg = 1722657241,
        keyEnd = 1723866841,
        keyName = 'qCjJ27xKKf',
    },
    [100] = {
        userIds = {5141158970, 5624702725},
        keyReg = 1722657241,
        keyEnd = 1725286984,
        keyName = '25behLbE2p',
    },
    [101] = {
        userIds = {2444287975},
        keyReg = 1722657241,
        keyEnd = 1723866841,
        keyName = 'Utdrwbhm2V',
    },
    [102] = {
        userIds = {1038104241},
        keyReg = 1722654000,
        keyEnd = 1723863600,
        keyName = 'MjGNokdYfa',
    },
    [103] = {
        userIds = {7133591221, 7044937000},
        keyReg = 1722654000,
        keyEnd = 1723863600,
        keyName = 'Egr1va4aFI',
    },
    [104] = {
        userIds = {5025441137},
        keyReg = 1722654000,
        keyEnd = 1725283743,
        keyName = 'rZpujPkBJp',
    },
    [105] = {
        userIds = {7330925945, 5753600232},
        keyReg = 1726597610,
        keyEnd = 1729227353,
        keyName = 'B5bTZ7Ni1D',
    },
    [106] = {
        userIds = {4608581455},
        keyReg = 1722826800,
        keyEnd = 1735975515,
        keyName = 'SW4iIZxzhM',
    },
    [107] = {
        userIds = {6194073430, 739765975},
        keyReg = 1722826800,
        keyEnd = 1724036400,
        keyName = 'NZoCtZAjQn',
    },
    [108] = {
        userIds = {7132080264},
        keyReg = 1722983134,
        keyEnd = 1724192734,
        keyName = 'kJ2mlXiFCS',
    },
    [109] = {
        userIds = {2208066796},
        keyReg = 1728283479,
        keyEnd = 1730913222,
        keyName = 'arbehTNNB6',
    },
    [110] = {
        userIds = {4868543686, 7277693063},
        keyReg = 1728029026,
        keyEnd = 1730658769,
        keyName = 'WgjXxyCizU',
    },
    [111] = {
        userIds = {3002167532, 7210599786},
        keyReg = 1723581781,
        keyEnd = 1724791381,
        keyName = 'PQa0SXGYPW',
    },
    [112] = {
        userIds = {94108, 5789331570},
        keyReg = 1723581781,
        keyEnd = 1728841267,
        keyName = 'iQxl8MFeAs',
    },
    [113] = {
        userIds = {4434956787},
        keyReg = 1723592679,
        keyEnd = 1724802279,
        keyName = 'D7tvnLy209',
    },
    [114] = {
        userIds = {3817996174},
        keyReg = 1723670433,
        keyEnd = 1728929919,
        keyName = 'H6T25oJ2zA',
    },
    [115] = {
        userIds = {442121064, 7380377281},
        keyReg = 1727594316,
        keyEnd = 1732853802,
        keyName = 'cfeI3NcXb9',
    },
    [116] = {
        userIds = {308959469, 7191736075},
        keyReg = 1723933194,
        keyEnd = 1725142794,
        keyName = '0HjxpJbRNN',
    },
    [117] = {
        userIds = {4492908136},
        keyReg = 1723933194,
        keyEnd = 1725142794,
        keyName = 'zE6J9LthiI',
    },
    [118] = {
        userIds = {3905618072, 4077090070},
        keyReg = 1724308519,
        keyEnd = 1725518119,
        keyName = 'OH9GlNo3cx',
    },
    [119] = {
        userIds = {7111930633},
        keyReg = 1724364687,
        keyEnd = 1725574287,
        keyName = 'BQGLQCVBTE',
    },
    [120] = {
        userIds = {3705588736, 7234238795},
        keyReg = 1724389211,
        keyEnd = 1725598811,
        keyName = 'QzJBYPPNXd',
    },
    [121] = {
        userIds = {7234631747, 5576208785},
        keyReg = 1724481561,
        keyEnd = 1727111304,
        keyName = 'hgXyZelO5f',
    },
    [122] = {
        userIds = {7266376335, 5209997002},
        keyReg = 1724805944,
        keyEnd = 1731275030,
        keyName = 'xbuWisYod5',
    },
    [123] = {
        userIds = {5483116307, 1346734999},
        keyReg = 1729971538,
        keyEnd = 1735231024,
        keyName = 'Dl8dREWRMt',
    },
    [124] = {
        userIds = {3154428237},
        keyReg = 1725077735,
        keyEnd = 1726287335,
        keyName = 'tybBCLIldj',
    },
    [125] = {
        userIds = {7226797701, 7248453410},
        keyReg = 1725213517,
        keyEnd = 1729657660,
        keyName = '4YJkbrAvk6',
    },
    [126] = {
        userIds = {1221232625, 7190769285},
        keyReg = 1729150280,
        keyEnd = 1730619080,
        keyName = 'oYcRuvZ55g',
    },
    [127] = {
        userIds = {7021469701, 9165858},
        keyReg = 1729232782,
        keyEnd = 1730442382,
        keyName = 'HYRUe06Lzu',
    },
    [128] = {
        userIds = {716369850, 4756421058},
        keyReg = 1725659308,
        keyEnd = 1726868908,
        keyName = 'SQ1KqZ8IX4',
    },
    [129] = {
        userIds = {859734663},
        keyReg = 1725666232,
        keyEnd = 1726875832,
        keyName = '7qEWxeFbBc',
    },
    [130] = {
        userIds = {782760380, 1520000696},
        keyReg = 1725666232,
        keyEnd = 1728171832,
        keyName = 'Oz3pBFWC6o',
    },
    [131] = {
        userIds = {1494472229, 7214816107},
        keyReg = 1725666232,
        keyEnd = 1726875832,
        keyName = 'asKP6sfMFR',
    },
    [132] = {
        userIds = {1950819980},
        keyReg = 1726092262,
        keyEnd = 1727301862,
        keyName = 'TGxnMMv76z',
    },
    [133] = {
        userIds = {6033456453, 5560862490},
        keyReg = 1726092262,
        keyEnd = 1727301862,
        keyName = 'EGX2bJoB21',
    },
    [134] = {
        userIds = {4376424956},
        keyReg = 1726445022,
        keyEnd = 1727654622,
        keyName = 'GTDj7SHbDe',
    },
    [135] = {
        userIds = {449824545, 4598445353},
        keyReg = 1726445022,
        keyEnd = 1727654622,
        keyName = 'mflCvTU3x5',
    },
    [136] = {
        userIds = {7343468704, 7343474281, 5333645988},
        keyReg = 1726597610,
        keyEnd = 1727807210,
        keyName = 'KYK9WorqHT',
    },
    [137] = {
        userIds = {7347598369, 4673830129},
        keyReg = 1727226762,
        keyEnd = 1729856505,
        keyName = 'DhPMYSwSxU',
    },
    [138] = {
        userIds = {2444717172},
        keyReg = 1727226762,
        keyEnd = 1735115991,
        keyName = 'HOf1T81t3x',
    },
    [139] = {
        userIds = {2262120170, 7045124245},
        keyReg = 1727242799,
        keyEnd = 1728452399,
        keyName = 'QQoMC3E0mG',
    },
    [140] = {
        userIds = {7208788250, 7041148601},
        keyReg = 1729798738,
        keyEnd = 1731181138,
        keyName = '1HAFR93ELl',
    },
    [141] = {
        userIds = {1479791836, 3543884041},
        keyReg = 1727415877,
        keyEnd = 1728625477,
        keyName = 'xDCQ1k4AtH',
    },
    [142] = {
        userIds = {4233380514, 2315100514},
        keyReg = 1727415877,
        keyEnd = 1728625477,
        keyName = 'xhedlFax3y',
    },
    [143] = {
        userIds = {1693931961},
        keyReg = 1727594316,
        keyEnd = 1728803916,
        keyName = 'BOY8n7MLWf',
    },
    [144] = {
        userIds = {7261238014},
        keyReg = 1727750841,
        keyEnd = 1728960441,
        keyName = 'j6ao466Fdo',
    },
    [145] = {
        userIds = {702469181},
        keyReg = 1728024481,
        keyEnd = 1730654224,
        keyName = 'qzwYSM5PQi',
    },
    [146] = {
        userIds = {2754635278, 5358247245},
        keyReg = 1727592481,
        keyEnd = 1728802081,
        keyName = 'KlMmSpiACa',
    },
    [147] = {
        userIds = {4394418621},
        keyReg = 1727592481,
        keyEnd = 1730222224,
        keyName = '6hYzuYbKci',
    },
    [148] = {
        userIds = {5118674869, 1940096119},
        keyReg = 1727939091,
        keyEnd = 1733198577,
        keyName = 'hcmwv1Zv7U',
    },
    [149] = {
        userIds = {4015718939, 236928034},
        keyReg = 1728029026,
        keyEnd = 1730658769,
        keyName = 'x9zBoAz5iQ',
    },
    [150] = {
        userIds = {7249124941, 7278470818},
        keyReg = 1727939676,
        keyEnd = 1729149276,
        keyName = 'ALM1Tt6xWy',
    },
    [151] = {
        userIds = {2376229158, 7198815023},
        keyReg = 1727939676,
        keyEnd = 1729149276,
        keyName = 'rGuHPH8T6o',
    },
    [152] = {
        userIds = {1511760551, 1221898751},
        keyReg = 1727939676,
        keyEnd = 1729149276,
        keyName = 'zTQkTkmF6x',
    },
    [153] = {
        userIds = {3657734745},
        keyReg = 1727939676,
        keyEnd = 1729149276,
        keyName = '9Kn6bIIMUV',
    },
    [154] = {
        userIds = {7064062069, 7276676535},
        keyReg = 1728074056,
        keyEnd = 1735963285,
        keyName = 'tjL7zjz9oG',
    },
    [155] = {
        userIds = {4744714912, 7026911703},
        keyReg = 1728283479,
        keyEnd = 1729752279,
        keyName = 'cEfNMKCc2Q',
    },
    [156] = {
        userIds = {7245884399, 7045593626},
        keyReg = 1728283479,
        keyEnd = 1729493079,
        keyName = '9em0wCXsr0',
    },
    [157] = {
        userIds = {3752777569, 7342548644},
        keyReg = 1728171326,
        keyEnd = 1729380926,
        keyName = 'jys5Bosy6r',
    },
    [158] = {
        userIds = {5642536040},
        keyReg = 1728171326,
        keyEnd = 1730801069,
        keyName = 'PKb2fwBK2w',
    },
    [159] = {
        userIds = {4441742984, 4474268316},
        keyReg = 1728171326,
        keyEnd = 1746579527,
        keyName = '3K8NompdwF',
    },
    [160] = {
        userIds = {4042187357, 7346703284},
        keyReg = 1728421101,
        keyEnd = 1729630701,
        keyName = 'ck9NN88UUV',
    },
    [161] = {
        userIds = {1611759497},
        keyReg = 1728629588,
        keyEnd = 1729839188,
        keyName = '2kN9LnLjMT',
    },
    [162] = {
        userIds = {7339862344, 7416293659},
        keyReg = 1728629588,
        keyEnd = 1729839188,
        keyName = 'OW5r9yzorf',
    },
    [163] = {
        userIds = {3354414575},
        keyReg = 1728541158,
        keyEnd = 1729750758,
        keyName = '6oHLLcfRCj',
    },
    [164] = {
        userIds = {1055107922, 524177591},
        keyReg = 1728797501,
        keyEnd = 1730007101,
        keyName = '1SmlbZ0xen',
    },
    [165] = {
        userIds = {939568399, 4961330154},
        keyReg = 1728797501,
        keyEnd = 1734056987,
        keyName = 'ozGJVIgVXl',
    },
    [166] = {
        userIds = {4001225002, 7377496794},
        keyReg = 1728797501,
        keyEnd = 1730007101,
        keyName = 'PININL5Cqb',
    },
    [167] = {
        userIds = {314193111},
        keyReg = 1728797501,
        keyEnd = 1730007101,
        keyName = '7fS1mOGdVg',
    },
    [168] = {
        userIds = {449697946, 3136013733},
        keyReg = 1728975038,
        keyEnd = 1730184638,
        keyName = 'y9JioszGqD',
    },
    [169] = {
        userIds = {7216576200, 1467062542},
        keyReg = 1728975038,
        keyEnd = 1747383239,
        keyName = 'cZ2RQ6I8LC',
    },
    [170] = {
        userIds = {4497578718},
        keyReg = 1729536795,
        keyEnd = 1730746395,
        keyName = '4qMcEpCNT9',
    },
    [171] = {
        userIds = {1676939826},
        keyReg = 1729653281,
        keyEnd = 1730862881,
        keyName = 'BCb1jN1hWc',
    },
    [172] = {
        userIds = {7471381630, 656584672},
        keyReg = 1729664367,
        keyEnd = 1730873967,
        keyName = 'eJSYy4eV3J',
    },
    [173] = {
        userIds = {547749162},
        keyReg = 1729753091,
        keyEnd = 1730962691,
        keyName = 'QRkoi4acci',
    },
    [174] = {
        userIds = {7476167485},
        keyReg = 1729753091,
        keyEnd = 1730962691,
        keyName = 'K64uMtpjB2',
    },
    [175] = {
        userIds = {5635166948},
        keyReg = 1729816881,
        keyEnd = 1731026481,
        keyName = '7tlt9yhM32',
    },
    [176] = {
        userIds = {7483291771, 177929092},
        keyReg = 1729986583,
        keyEnd = 1731196183,
        keyName = 'zpWFLA3NQN',
    },
    [177] = {
        userIds = {
            5593553757,
            90063030,
            3037300800,
            5238631887,
        },
        keyReg = 1715828400,
        keyEnd = 2715376570,
        keyName = 'PERMANENT',
    },
})

local function v11()
    _LocalPlayer:SetAttribute('RG', 'YJMZg8bAH8')
end
local function v15(p12, p13)
    local v14 = game:GetService('HttpService'):JSONEncode(p12);

    (http_request or request or (HttpPost or syn.request))({
        Url = p13,
        Body = v14,
        Method = 'POST',
        Headers = {
            ['content-type'] = 'application/json',
        },
    })
end

while true do
    local v16

    v10, v16 = v8(v9, v10)

    if v10 == nil then
        break
    end

    local v17, v18, v19 = pairs(v16)

    while true do
        local v20

        v19, v20 = v17(v18, v19)

        if v19 == nil then
            break
        end
        if v19 == 'userIds' then
            local v21, v22, v23 = pairs(v20)

            while true do
                local u24

                v23, u24 = v21(v22, v23)

                if v23 == nil then
                    break
                end
                if _LocalPlayer.UserId == u24 then
                    if os.difftime(v4, v16.keyEnd) >= 0 then
                        _G.keyExpired = true
                    end

                    _G.CreationDate = v16.keyReg
                    _G.EndDate = v16.keyEnd
                    _G.KeyName = v16.keyName
                    _G.isInWhitelist = true

                    local v25, v26 = ypcall(function()
                        return _UserService:GetUserInfosByUserIdsAsync({u24})
                    end)

                    if v25 and v26[1] then
                        local _Username = v26[1].Username
                        local _DisplayName = v26[1].DisplayName

                        if _LocalPlayer.Name ~= _Username and _LocalPlayer.DisplayName ~= _DisplayName then
                            _G.isInWhitelist = false
                        end
                    end
                end
            end
        end
    end
end

if _G.isInWhitelist then
    if _G.keyExpired then
        v7('Key Expired!', 5)
    end
else
    v7('User ID not found in database!', 5)
end
if not _G.keyExpired and _G.isInWhitelist then
    if not getgenv().SentHook0 then
        getgenv().SentHook0 = true

        local v29 = {
            content = '',
            embeds = {
                {
                    title = 'Bliz_T HUB (Paid Version)',
                    description = '## User Info' .. '\n' .. 'Nome de usu\u{e1}rio: ' .. '[' .. game.Players.LocalPlayer.DisplayName .. ' (' .. game.Players.LocalPlayer.Name .. ')]' .. '(' .. 'https://www.roblox.com/users/' .. game.Players.LocalPlayer.UserId .. '/profile)' .. '\n' .. 'Nome do jogo: ' .. '[' .. game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name .. ']' .. '(https://www.roblox.com/games/' .. tostring(game.PlaceId) .. ')' .. '\n' .. 'Join Server: ' .. '[Join](' .. 'https://www.roblox.com/games/start?placeId=' .. game.PlaceId .. '&launchData=' .. game.PlaceId .. '/' .. 'game.JobId)' .. '\n' .. '\n' .. '## Key Info' .. '\n' .. 'Key Name: ' .. tostring(_G.KeyName) .. '.' .. '\n' .. 'Creation Date: ' .. tostring(os.date('!%d/%m/%Y at %X %p.', _G.CreationDate)) .. '\n' .. 'End Date: ' .. tostring(os.date('!%d/%m/%Y at %X %p.', _G.EndDate)),
                    type = 'rich',
                    color = tonumber(3538690),
                },
            },
        }

        v15(v29, 'https://discord.com/api/webhooks/1237606271377473556/L-jtS4GxrabWrMUcgU1EIlUPppmDeKhgQzn2ISqGVYZm-i0KLjCO2n5gaZ_Wcz3_rsn4')
    end

    v11()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/BlizTBr/scripts/main/FTAP.lua'))()
end

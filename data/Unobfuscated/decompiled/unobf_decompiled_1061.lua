
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua'))()
local v2 = u1
local v3 = {
    Enabled = true,
    Prefix = 'loc:',
    DefaultLanguage = 'zh',
    Translations = {
        zh = {
            SHOP_TITLE = 'Cuthub',
            MONEY_LABEL = '\u{fffd}\u{fffd}\u{94b1}: $',
            EARN_MONEY = '\u{fffd}\u{fffd}\u{53d6} $1',
            MINI_FEATURES = '\u{fffd}\u{fffd}\u{529f}\u{80fd}',
            ULTIMATE_BATTLE = '\u{fffd}\u{fffd}\u{6781}\u{6218}\u{573a}',
            FEATURE_SHOP = 'Cuthub',
            MOBILE_OPTIMIZED = '\u{fffd}\u{fffd}\u{811a}\u{672c}\u{592a}\u{51b7}\u{4e86}\u{80fd}\u{4e0d}\u{80fd}\u{5e2e}\u{6211}\u{5ba3}\u{4f20}\u{5ba3}\u{4f20}\u{ff1f}',
            DRAGGABLE_UI = '\u{fffd}\u{fffd}\u{62d6}\u{52a8}\u{754c}\u{9762}',
            QQ_CONTACT = 'QQ:3805492480',
            QQ_GROUP = 'QQ\u{7fa4}:985931130',
            FEATURE_LIST = '\u{fffd}\u{fffd}\u{80fd}\u{5217}\u{8868}',
            PURCHASE_SUCCESS = '\u{fffd}\u{fffd}\u{4e70}\u{6210}\u{529f}!',
            NOT_ENOUGH_MONEY = '\u{fffd}\u{fffd}\u{94b1}\u{4e0d}\u{8db3}!',
            ALREADY_PURCHASED = '\u{fffd}\u{fffd}\u{8d2d}\u{4e70}',
            TIP_TITLE = '\u{fffd}\u{fffd}\u{793a}',
            CLOSE_TIP = '\u{fffd}\u{fffd}\u{95ed}',
            CONTACT_INFO = '\u{fffd}\u{fffd}\u{7cfb}\u{65b9}\u{5f0f}',
            THEME_SETTINGS = '\u{fffd}\u{fffd}\u{9898}\u{8bbe}\u{7f6e}',
            SELECT_THEME = '\u{fffd}\u{fffd}\u{62e9}\u{4e3b}\u{9898}',
            WINDOW_TRANSPARENCY = '\u{fffd}\u{fffd}\u{53e3}\u{900f}\u{660e}\u{5ea6}',
            COPY_QQ = '\u{fffd}\u{fffd}\u{5236}QQ',
            COPY_GROUP = '\u{fffd}\u{fffd}\u{5236}\u{7fa4}\u{53f7}',
            SHOW_TIP = '\u{fffd}\u{fffd}\u{793a}\u{63d0}\u{793a}',
            RANDOM_TIP = '\u{fffd}\u{fffd}\u{673a}\u{63d0}\u{793a}',
            FEATURE_NAME = '\u{fffd}\u{fffd}\u{80fd}\u{540d}\u{79f0}',
            PRICE = '\u{fffd}\u{fffd}\u{683c}',
            PLAYER_MONEY = '\u{fffd}\u{fffd}\u{5bb6}\u{91d1}\u{94b1}',
            CONFIGURATION = '\u{fffd}\u{fffd}\u{7f6e}',
            DONATE = '\u{fffd}\u{fffd}\u{8d60}\u{652f}\u{6301}',
            THANKS_DONATE = '\u{fffd}\u{fffd}\u{8c22}\u{6350}\u{8d60}',
            EASTER_EGG = 'cuthub\u{5c0f}\u{5f69}\u{86cb}',
            FEATURE_STITCH = 'cut/enahub\u{7f1d}\u{5408}',
            ABANDONED_GAME = '\u{fffd}\u{fffd}\u{9057}\u{5f03}\u{ff08}\u{6e38}\u{620f}\u{ff09}',
        },
    },
}

u1.Localization(v2, v3)

u1.TransparencyValue = 0.2

local v4 = u1

u1.SetTheme(v4, 'Dark')

local v5 = u1

u1.Popup(v5, {
    Title = (function(p6, p7, p8)
        local v9 = ''

        for v10 = 1, #p6 do
            local v11 = (v10 - 1) / (#p6 - 1)
            local v12 = math.floor((p7.R + (p8.R - p7.R) * v11) * 255)
            local v13 = math.floor((p7.G + (p8.G - p7.G) * v11) * 255)
            local v14 = math.floor((p7.B + (p8.B - p7.B) * v11) * 255)

            v9 = v9 .. string.format('<font color="rgb(%d,%d,%d)">%s</font>', v12, v13, v14, p6:sub(v10, v10))
        end

        return v9
    end)('Cuthub', Color3.fromHex('#6A11CB'), Color3.fromHex('#2575FC')),
    Icon = 'shopping-cart',
    Content = '\u{fffd}\u{fffd}\u{811a}\u{672c}\u{592a}\u{51b7}\u{4e86}\u{80fd}\u{4e0d}\u{80fd}\u{5e2e}\u{6211}\u{5ba3}\u{4f20}\u{5ba3}\u{4f20}\u{ff1f}\n\u{4f7f}\u{7528}\u{540e}\u{8bf7}\u{5206}\u{4eab}\u{7ed9}\u{66f4}\u{591a}\u{670b}\u{53cb}\u{ff01}',
    Buttons = {
        {
            Title = '\u{fffd}\u{fffd}\u{59cb}\u{4f7f}\u{7528}',
            Icon = 'arrow-right',
            Variant = 'Primary',
            Callback = function() end,
        },
    },
})

local v15 = u1
local u16 = u1.CreateWindow(v15, {
    Title = 'loc:FEATURE_SHOP',
    Icon = 'shopping-bag',
    Author = '\u{fffd}\u{fffd}\u{811a}\u{672c}\u{592a}\u{51b7}\u{4e86}\u{80fd}\u{4e0d}\u{80fd}\u{5e2e}\u{6211}\u{5ba3}\u{4f20}\u{5ba3}\u{4f20}\u{ff1f}',
    Folder = 'Cuthub',
    Size = UDim2.fromOffset(350, 250),
    Theme = 'Dark',
    User = {
        Enabled = true,
        Anonymous = true,
        Callback = function()
            u1:Notify({
                Title = '\u{fffd}\u{fffd}\u{6237}\u{8d44}\u{6599}',
                Content = '\u{fffd}\u{fffd}\u{8fce}\u{4f7f}\u{7528}Cuthub\u{ff01}',
                Duration = 3,
            })
        end,
    },
    SideBarWidth = 110,
    ScrollBarEnabled = true,
})

u16:Tag({
    Title = 'v1.0',
    Color = Color3.fromHex('#30ff6a'),
})
u16:Tag({
    Title = '\u{fffd}\u{fffd}\u{5e2e}\u{5fd9}\u{5ba3}\u{4f20}',
    Color = Color3.fromHex('#ffaa30'),
})
u16:CreateTopbarButton('theme-switcher', 'moon', function()
    u1:SetTheme(u1:GetCurrentTheme() == 'Dark' and 'Light' or 'Dark')

    local v17 = u1
    local _Notify = v17.Notify
    local v19 = {
        Title = '\u{fffd}\u{fffd}\u{9898}\u{5df2}\u{66f4}\u{6539}',
        Content = '\u{fffd}\u{fffd}\u{524d}\u{4e3b}\u{9898}: ' .. u1:GetCurrentTheme(),
        Duration = 2,
    }

    _Notify(v17, v19)
end, 990)

local v20 = {
    Main = u16:Section({
        Title = '\u{fffd}\u{fffd}\u{754c}\u{9762}',
        Opened = true,
    }),
    Features = u16:Section({
        Title = 'loc:FEATURE_LIST',
        Opened = true,
    }),
    Settings = u16:Section({
        Title = '\u{fffd}\u{fffd}\u{7f6e}',
        Opened = true,
    }),
}
local u21 = {
    Shop = v20.Main:Tab({
        Title = '\u{fffd}\u{fffd}\u{5e97}',
        Icon = 'shopping-cart',
    }),
    MiniFeatures = v20.Features:Tab({
        Title = 'loc:MINI_FEATURES',
        Icon = 'zap',
    }),
    Config = v20.Settings:Tab({
        Title = 'loc:CONFIGURATION',
        Icon = 'settings',
    }),
}
local u22 = 0

local function u23()
    u21.Shop:Paragraph({
        Title = 'loc:PLAYER_MONEY',
        Desc = 'loc:MONEY_LABEL' .. u22,
        Image = 'dollar-sign',
        ImageSize = 15,
        Color = 'White',
    })
end

u21.Shop:Button({
    Title = 'loc:EARN_MONEY',
    Icon = 'dollar-sign',
    Variant = 'Primary',
    Callback = function()
        u22 = u22 + 1

        u23()
        u1:Notify({
            Title = '\u{fffd}\u{fffd}\u{5f97}\u{91d1}\u{94b1}',
            Content = '\u{fffd}\u{fffd}\u{83b7}\u{5f97}\u{4e86} $1!',
            Icon = 'dollar-sign',
            Duration = 2,
        })
    end,
})
u21.Shop:Button({
    Title = 'loc:DONATE',
    Icon = 'heart',
    Variant = 'Success',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cutwire2/cutwire2/refs/heads/main/omg'))()
        u1:Notify({
            Title = 'loc:THANKS_DONATE',
            Content = '\u{fffd}\u{fffd}\u{8c22}\u{60a8}\u{7684}\u{652f}\u{6301}\u{ff01}',
            Icon = 'heart',
            Duration = 3,
        })
    end,
})
u21.Shop:Button({
    Title = 'loc:EASTER_EGG',
    Icon = 'gift',
    Variant = 'Secondary',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cutwire2/cutwire2/refs/heads/main/music%EF%BC%81'))()
        u1:Notify({
            Title = '\u{fffd}\u{fffd}\u{5f69}\u{86cb}',
            Content = '\u{fffd}\u{fffd}\u{73b0}\u{4e86}\u{4e00}\u{4e2a}\u{5c0f}\u{60ca}\u{559c}\u{ff01}',
            Icon = 'gift',
            Duration = 3,
        })
    end,
})
u21.Shop:Button({
    Title = 'loc:FEATURE_STITCH',
    Icon = 'package',
    Variant = 'Secondary',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cutwire2/enahubbbq/refs/heads/main/enahubbbq'))()
        u1:Notify({
            Title = '\u{fffd}\u{fffd}\u{80fd}\u{7f1d}\u{5408}',
            Content = 'cut/enahub\u{529f}\u{80fd}\u{5df2}\u{7f1d}\u{5408}\u{ff01}',
            Icon = 'package',
            Duration = 3,
        })
    end,
})

local v24, v25, v26 = ipairs({
    {
        name = '\u{fffd}\u{fffd}\u{6211}',
        price = 2,
        script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/dream77239/drwr-me/refs/heads/main/draw%20me"))()',
    },
    {
        name = '\u{fffd}\u{fffd}\u{5b9a}lock',
        price = 10,
        script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/dream77239/cut/refs/heads/main/cut"))()',
    },
    {
        name = 'slap aura',
        price = 3,
        script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/dream77239/yesyes/refs/heads/main/README.md"))()',
    },
    {
        name = '\u{fffd}\u{fffd}\u{6c34}\u{6e38}\u{620f}\u{7ea2}\u{7eff}\u{706f}\u{4e0d}\u{4f1a}\u{88ab}\u{5224}\u{5b9a}',
        price = 1,
        script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/dream77239/idk/refs/heads/main/idk"))()',
    },
    {
        name = 'CHARA AI',
        price = 20,
        script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/cutwire2/cutwire2/refs/heads/main/chara%20ai"))()',
    },
    {
        name = 'chara\u{9501}\u{5b9a}',
        price = 0,
        script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/cutwire2/cutwire2/refs/heads/main/charalock"))()',
    },
    {
        name = '\u{fffd}\u{fffd}\u{503a}\u{5238}',
        price = 0,
        script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/cutwire2/cutwire2/refs/heads/main/cut"))()',
    },
    {
        name = '\u{fffd}\u{fffd}\u{98de}',
        price = 0,
        script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/cutwire2/cutwire2/refs/heads/main/fuyuan"))()',
    },
    {
        name = '\u{fffd}\u{fffd}\u{952e}\u{83b7}\u{53d6}\u{6240}\u{6709}\u{52cb}\u{7ae0}\u{624b}\u{5957}',
        price = 5,
        script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/dream77239/sss/refs/heads/main/README.md"))()',
    },
    {
        name = '\u{fffd}\u{fffd}\u{9057}\u{5f03}\u{ff08}\u{6e38}\u{620f}\u{ff09}',
        price = 10,
        script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/cutwire2/cutwire2/refs/heads/main/froken"))()',
    },
})
local u27 = u1
local u28 = u23
local u29 = u22
local v30 = u21

while true do
    local u31

    v26, u31 = v24(v25, v26)

    if v26 == nil then
        break
    end

    v30.MiniFeatures:Button({
        Title = string.format('%s - $%d', u31.name, u31.price),
        Icon = 'zap',
        Callback = function()
            if u29 < u31.price then
                u27:Notify({
                    Title = 'loc:NOT_ENOUGH_MONEY',
                    Content = string.format('\u{fffd}\u{fffd}\u{9700}\u{8981} $%d', u31.price - u29),
                    Icon = 'x',
                    Duration = 3,
                })
            else
                u29 = u29 - u31.price

                u28()
                loadstring(u31.script)()
                u27:Notify({
                    Title = 'loc:PURCHASE_SUCCESS',
                    Content = string.format('\u{fffd}\u{fffd}\u{8d2d}\u{4e70}: %s', u31.name),
                    Icon = 'check',
                    Duration = 3,
                })
            end
        end,
    })
end

v30.Shop:Button({
    Title = '\u{fffd}\u{fffd}\u{6781}\u{6218}\u{573a}',
    Icon = 'sword',
    Variant = 'Destructive',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/cutwire2/cutwire2/refs/heads/main/zonjzancan'))()
        u27:Notify({
            Title = '\u{fffd}\u{fffd}\u{6781}\u{6218}\u{573a}',
            Content = '\u{fffd}\u{fffd}\u{6fc0}\u{6d3b}\u{7ec8}\u{6781}\u{6218}\u{573a}\u{6a21}\u{5f0f}!',
            Icon = 'sword',
            Duration = 3,
        })
    end,
})

local u32 = {
    '\u{fffd}\u{fffd}\u{77e5}\u{9053}\u{5417}\u{901a}\u{7528}lock\u{5bc6}\u{94a5}\u{662f}cutwire2_cut',
    '\u{fffd}\u{fffd}\u{6211}\u{5bc6}\u{94a5}\u{662f}cutiwre2',
    '\u{fffd}\u{fffd}\u{4e2a}\u{5546}\u{54c1}\u{53ea}\u{80fd}\u{8d2d}\u{4e70}\u{4e00}\u{6b21}',
    '\u{fffd}\u{fffd}\u{6c34}\u{6e38}\u{620f}\u{7ea2}\u{7eff}\u{706f}\u{4e0d}\u{4f1a}\u{88ab}\u{5224}\u{5b9a}\u{6709}bug\u{ff0c}\u{6b7b}\u{4ea1}\u{540e}\u{5c31}\u{4e0d}\u{80fd}\u{7528}\u{4e86}',
    '\u{fffd}\u{fffd}\u{5566}\u{5566}\u{5566}\u{5566}',
    '\u{fffd}\u{fffd}\u{7ba1}\u{6211}\u{559d}\u{9189}\u{4e86}\u{ff0c}\u{4e5f}\u{8981}\u{5f00}\u{5361}\u{8f66}\u{649e}\u{6240}\u{6709}\u{4eba}',
    "\u{fffd}\u{fffd}\u{8c22}'\u{5bfc}\u{81f4}\u{4e86}'\u{5ba3}\u{4f20}\u{6b64}\u{811a}\u{672c}",
    '\u{fffd}\u{fffd}\u{77e5}\u{9053}\u{5417}\u{6700}\u{5e05}\u{7684}furry\u{662f}\u{62fc}\u{63a5}\u{5c38}\u{5757}152',
    '\u{fffd}\u{fffd}\u{5440}\u{ff0c}\u{90fd}\u{662f}\u{81ea}\u{5df1}\u{7684}\u{5546}\u{54c1}\u{ff0c}\u{4e0d}\u{662f}\u{7f1d}\u{5408}\u{7684}',
}

v30.Shop:Button({
    Title = '\u{fffd}\u{fffd}\u{793a}\u{63d0}\u{793a}',
    Icon = 'lightbulb',
    Callback = function()
        u16:Dialog({
            Title = '\u{fffd}\u{fffd}\u{793a}',
            Content = u32[math.random(1, #u32)],
            Buttons = {
                {
                    Title = '\u{fffd}\u{fffd}\u{95ed}',
                    Variant = 'Primary',
                },
            },
        })
    end,
})
v30.Config:Paragraph({
    Title = '\u{fffd}\u{fffd}\u{7cfb}\u{65b9}\u{5f0f}',
    Desc = 'QQ:3805492480\nQQ\u{7fa4}:985931130\n\u{559c}\u{6b22}\u{8fd9}\u{4e2a}\u{811a}\u{672c}\u{5417}\u{ff1f}\u{8bf7}\u{5206}\u{4eab}\u{7ed9}\u{670b}\u{53cb}\u{ff01}',
    Image = 'mail',
    ImageSize = 15,
    Color = 'White',
    Buttons = {
        {
            Title = '\u{fffd}\u{fffd}\u{5236}QQ',
            Icon = 'copy',
            Variant = 'Tertiary',
            Callback = function()
                setclipboard('3805492480')
                u27:Notify({
                    Title = '\u{fffd}\u{fffd}\u{590d}\u{5236}!',
                    Content = 'QQ\u{53f7}\u{5df2}\u{590d}\u{5236}\u{5230}\u{526a}\u{8d34}\u{677f}',
                    Duration = 2,
                })
            end,
        },
        {
            Title = '\u{fffd}\u{fffd}\u{5236}\u{7fa4}\u{53f7}',
            Icon = 'copy',
            Variant = 'Tertiary',
            Callback = function()
                setclipboard('985931130')
                u27:Notify({
                    Title = '\u{fffd}\u{fffd}\u{590d}\u{5236}!',
                    Content = 'QQ\u{7fa4}\u{53f7}\u{5df2}\u{590d}\u{5236}\u{5230}\u{526a}\u{8d34}\u{677f}',
                    Duration = 2,
                })
            end,
        },
    },
})

local v33, v34, v35 = pairs(u27:GetThemes())
local v36 = {}

while true do
    local v37

    v35, v37 = v33(v34, v35)

    if v35 == nil then
        break
    end

    table.insert(v36, v35)
end

table.sort(v36)
v30.Config:Dropdown({
    Title = '\u{fffd}\u{fffd}\u{62e9}\u{4e3b}\u{9898}',
    Values = v36,
    Value = 'Dark',
    Callback = function(p38)
        u27:SetTheme(p38)
        u27:Notify({
            Title = '\u{fffd}\u{fffd}\u{9898}\u{5df2}\u{5e94}\u{7528}',
            Content = p38,
            Icon = 'palette',
            Duration = 2,
        })
    end,
})
v30.Config:Slider({
    Title = '\u{fffd}\u{fffd}\u{53e3}\u{900f}\u{660e}\u{5ea6}',
    Value = {
        Min = 0,
        Max = 1,
        Default = 0.2,
    },
    Step = 0.1,
    Callback = function(p39)
        u16:ToggleTransparency(tonumber(p39) > 0)

        u27.TransparencyValue = tonumber(p39)
    end,
})
u16:Section({
    Title = 'Cuthub v1.0 - \u{8bf7}\u{5e2e}\u{5fd9}\u{5ba3}\u{4f20}\u{ff01}',
})
v30.Config:Paragraph({
    Title = '\u{fffd}\u{fffd}\u{7528} WindUI \u{521b}\u{5efa}',
    Desc = '\u{fffd}\u{fffd}\u{6b22}\u{8fd9}\u{4e2a}\u{811a}\u{672c}\u{5417}\u{ff1f}\u{8bf7}\u{5206}\u{4eab}\u{7ed9}\u{670b}\u{53cb}\u{ff01}\ngithub.com/Footagesus/WindUI',
    Image = 'github',
    ImageSize = 15,
    Color = 'Grey',
    Buttons = {
        {
            Title = '\u{fffd}\u{fffd}\u{5236}\u{94fe}\u{63a5}',
            Icon = 'copy',
            Variant = 'Tertiary',
            Callback = function()
                setclipboard('https://github.com/Footagesus/WindUI')
                u27:Notify({
                    Title = '\u{fffd}\u{fffd}\u{590d}\u{5236}!',
                    Content = 'GitHub\u{94fe}\u{63a5}\u{5df2}\u{590d}\u{5236}\u{5230}\u{526a}\u{8d34}\u{677f}',
                    Duration = 2,
                })
            end,
        },
    },
})
u16:OnClose(function()
    print('Cuthub \u{5df2}\u{5173}\u{95ed}')
end)
u28()

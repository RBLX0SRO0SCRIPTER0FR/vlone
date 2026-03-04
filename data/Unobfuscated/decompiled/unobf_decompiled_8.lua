
local u1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()

u1:AddTheme({
    Name = 'Dark',
    Accent = '#18181b',
    Outline = '#FFFFFF',
    Text = '#179F1C',
    Placeholder = '#179F1C',
    Background = '#0e0e10',
    Button = '#52525b',
    Icon = '#179F1C',
})

local _Players = game:GetService('Players')
local _Name = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name
local _LocalPlayer = _Players.LocalPlayer
local _Name2 = _LocalPlayer.Name
local _DisplayName = _LocalPlayer.DisplayName
local _PlaceId = game.PlaceId
local _UserId = _LocalPlayer.UserId
local _ = _LocalPlayer.Character
local _AccountAge = _LocalPlayer.AccountAge
local u10 = #game.Players:GetPlayers()
local u11 = identifyexecutor()
local _ = game.Players.LocalPlayer
local u12 = u1:CreateWindow({
    Title = 'Tiger X Hub',
    Icon = 'rbxassetid://81963575739589',
    Author = '[Piggy] [V1.1]',
    Folder = 'Tiger X Piggy',
    Size = UDim2.fromOffset(70, 60),
    Transparent = false,
    Theme = 'Dark',
    SideBarWidth = 130,
    HasOutline = true,
})
local v13 = u12

u12.EditOpenButton(v13, {Enabled = false})

local _ScreenGui = Instance.new('ScreenGui')
local _ImageButton = Instance.new('ImageButton')
local _UICorner = Instance.new('UICorner')

_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ImageButton.Parent = _ScreenGui
_ImageButton.BackgroundColor3 = Color3.fromRGB(1, 1, 1)
_ImageButton.BackgroundTransparency = 1
_ImageButton.BorderSizePixel = 0
_ImageButton.Position = UDim2.new(3.3908420959960495e-7, 209, 0, -47)
_ImageButton.Size = UDim2.new(0, 45, 0, 45)
_ImageButton.Draggable = true
_ImageButton.Image = 'http://www.roblox.com/asset/?id=81963575739589'
_UICorner.CornerRadius = UDim.new(1, 0)
_UICorner.Parent = _ImageButton

_ImageButton.MouseButton1Down:Connect(function()
    if u12.Closed then
        u12:Open()
    else
        u12:Close()
    end
end)

local v17 = u12

u12.Open(v17)

local v18 = u12
local v19 = u12.Tab(v18, {
    Title = 'Home',
    Icon = 'house',
})

v19:Button({
    Title = 'Display',
    Desc = '' .. _DisplayName .. '',
    Callback = function() end,
})
v19:Button({
    Title = 'Username',
    Desc = '' .. _Name2 .. '',
    Callback = function() end,
})
v19:Button({
    Title = 'Player ID',
    Desc = '' .. _UserId .. '',
    Callback = function() end,
})
v19:Button({
    Title = 'Account Age',
    Desc = '' .. _AccountAge .. '',
    Callback = function() end,
})
v19:Button({
    Title = 'Game Name',
    Desc = '' .. _Name .. '',
    Callback = function() end,
})
v19:Button({
    Title = 'Game ID',
    Desc = '' .. _PlaceId .. '',
    Callback = function() end,
})
v19:Button({
    Title = 'Players in Server',
    Desc = '' .. u10 .. '',
    Callback = function() end,
})
v19:Button({
    Title = 'Executor',
    Desc = '' .. u11 .. '',
    Callback = function() end,
})

local v20 = u12
local v21 = u12.Tab(v20, {
    Title = 'Items',
    Icon = 'hammer',
})

v21:Button({
    Title = 'Item Gui (Book 1)',
    Desc = '',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/9mFhmKWw/raw'))()
    end,
})
v21:Button({
    Title = 'Item Gui (Book 2) (Laggy)',
    Desc = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LabyCatUser/rawr/refs/heads/main/piggy.lua'))()
    end,
})

local v22 = u12
local v23 = u12.Tab(v22, {
    Title = 'Bot',
    Icon = 'rbxassetid://126971409969022',
})

v23:Paragraph({
    Title = 'Note',
    Desc = 'Turn OFF god mode when round has ended also when escape',
})
v23:Button({
    Title = 'God Mode (ON)',
    Desc = '',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/QkqxeJvz/raw'))()
    end,
})
v23:Button({
    Title = 'God Mode (OFF)',
    Desc = '',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/Pay70AgF/raw'))()
    end,
})
v23:Paragraph({
    Title = 'Note',
    Desc = 'you can control bots and npcs',
})
v23:Button({
    Title = 'Control NPC Panel',
    Desc = '',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/aWQ2B52I/raw'))()
    end,
})

local v24 = u12

u12.Tab(v24, {
    Title = 'Autofarm',
    Icon = 'tractor',
}):Button({
    Title = 'AFK Autofarm gallery map (private server only)',
    Desc = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/mamafoni281/-s/refs/heads/main/Eeee'))()
    end,
})

local v25 = u12
local v26 = u12.Tab(v25, {
    Title = 'Pages',
    Icon = 'notepad-text',
})

v26:Paragraph({
    Title = 'House',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(50.0686149597168, 68.27749633789063, -5.101271629333496)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(7.718849182128906, 52.39998245239258, 16.92732810974121)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(27.872081756591797, 41.97727584838867, -18.168964385986328)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(28.95643424987793, 29.277292251586914, -48.71839141845703)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1.8556880950927734, 54.62750244140625, -51.44709777832031)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(50.10784149169922, 81.62748718261719, -70.92880249023438)
    end,
})
v26:Paragraph({
    Title = 'Station',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-16.021581649780273, 34.2503662109375, 560.373779296875)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(48.336238861083984, 19.97748374938965, 667.6366577148438)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-85.95602416992188, 19.97748374938965, 664.4449462890625)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-36.906578063964844, 33.302520751953125, 677.8200073242188)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(48.75123977661133, 33.452518463134766, 751.8905639648438)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(58.92234420776367, 46.82747268676758, 623.1565551757813)
    end,
})
v26:Paragraph({
    Title = 'Gallery',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-605.8485107421875, 124.95756530761719, -294.9459533691406)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-664.9591064453125, 144.83258056640625, -303.10089111328125)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-627.8372192382813, 159.70755004882813, -273.34716796875)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-573.1242065429688, 144.83255004882813, -274.05938720703125)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-610.3331298828125, 144.83255004882813, -310.43096923828125)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-600.4213256835938, 125.08256530761719, -230.4861602783203)
    end,
})
v26:Paragraph({
    Title = 'Forest',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(69.6634292602539, 54.84998321533203, -443.651611328125)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(111.86697387695313, 54.89999008178711, -332.9985046386719)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-49.718544006347656, 55.13347244262695, -355.51971435546875)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-58.27318572998047, 94.70156860351563, -425.4219055175781)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-69.99327087402344, 54.84998321533203, -503.25628662109375)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-0.10310559719800949, 59.059974670410156, -434.48760986328125)
    end,
})
v26:Paragraph({
    Title = 'School',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(205.43148803710938, 3.15000319480896, -51.662715911865234)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(59.10641098022461, 16.449993133544922, -63.81508255004883)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(109.48204040527344, 3.200003147125244, -145.63966369628906)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(153.00448608398438, 3.1900031566619873, -152.7191162109375)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(106.08723449707031, -10.099996566772461, -142.2285919189453)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(103.3519058227539, 3.15000319480896, -37.142581939697266)
    end,
})
v26:Paragraph({
    Title = 'Hospital',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(36.567100524902344, -10.17500114440918, -388.1648864746094)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(43.49456024169922, 2.2699973583221436, -335.1856689453125)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-5.316376686096191, 2.249997615814209, -365.14288330078125)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(106.7618637084961, 2.249997615814209, -354.7674255371094)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(70.8964614868164, 2.249997615814209, -319.650146484375)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(84.14393615722656, -10.17500114440918, -307.0077819824219)
    end,
})
v26:Paragraph({
    Title = 'Metro',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(205.91732788085938, 18.07999038696289, 48.91533279418945)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(252.3275604248047, 19.54514503479004, 62.09817123413086)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(288.6678466796875, 18.079988479614258, 5.797274589538574)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(345.1821594238281, 18.067523956298828, -18.214834213256836)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(255.81088256835938, 4.367520332336426, -32.364192962646484)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(217.7935333251953, 18.067523956298828, -27.192729949951172)
    end,
})
v26:Paragraph({
    Title = 'Carnival',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-367.68212890625, 78.02996063232422, 356.7568359375)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-461.7449645996094, 77.56453704833984, 294.5313720703125)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-517.8045043945313, 77.56451416015625, 433.251708984375)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-458.77667236328125, 82.74999237060547, 515.8717041015625)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-446.5036926269531, 77.49998474121094, 259.8304443359375)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-475.9818420410156, 90.37500762939453, 389.9135437011719)
    end,
})
v26:Paragraph({
    Title = 'City',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-91.70967102050781, 78.06001281738281, 1065.835693359375)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-81.30358123779297, 93.21005249023438, 1098.0064697265625)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-151.07655334472656, 81.20001220703125, 1066.685546875)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-99.09294128417969, 63.030006408691406, 973.6344604492188)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-98.93632507324219, 62.9100227355957, 1097.166015625)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-197.2909698486328, 63.100032806396484, 1021.197509765625)
    end,
})
v26:Paragraph({
    Title = 'Mall',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-641.459473, 61.8078156, -600.729919)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-559.152588, 64.049942, -606.862122)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-624.258179, 64.5749512, -625.081848)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-560.974548, 53.4999504, -590.699402)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-619.874817, 51.4999504, -680.024841)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-598.130981, 51.4499512, -544.072449)
    end,
})
v26:Paragraph({
    Title = 'Outpost',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1142.40112, 86.8099747, 216.688263)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1262.10718, 88.5099869, 299.457397)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1245.52051, 99.2398453, 274.272461)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1239.53162, 97.4549637, 172.832352)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1276.61462, 118.918594, 319.75589)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1238.69043, 87.2067719, 345.12851)
    end,
})
v26:Paragraph({
    Title = 'Plant',
    Desc = '',
})
v26:Button({
    Title = 'Page 1',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-189.498123, 30.1600113, 918.791016)
    end,
})
v26:Button({
    Title = 'Page 2',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-138.533661, 37.1229515, 575.746704)
    end,
})
v26:Button({
    Title = 'Page 3',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-160.765839, 50.2702217, 956.659241)
    end,
})
v26:Button({
    Title = 'Page 4',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-250.50351, 49.5586052, 762.002502)
    end,
})
v26:Button({
    Title = 'Page 5',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-146.53656, 32.5746346, 817.791992)
    end,
})
v26:Button({
    Title = 'Page 6',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-171.497803, 48.2323303, 1116.95532)
    end,
})

local v27 = u12
local v28 = u12.Tab(v27, {
    Title = 'Event',
    Icon = 'calendar',
})

v28:Button({
    Title = 'Ready 2 Player Event',
    Desc = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ICraftPe/ICraftPe/main/Piggy'))()
    end,
})
v28:Paragraph({
    Title = 'Piggy.exe (Household)',
    Desc = '',
})
v28:Button({
    Title = 'Auto Complete (Piggy HouseHold)',
    Desc = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RedScripter102/Script/refs/heads/main/The%20PIGGY.exe%20Household'))()
    end,
})
v28:Button({
    Title = 'Teleport to end',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(185.2552032470703, 20.999998092651367, -98.74370574951172)
    end,
})
v28:Paragraph({
    Title = 'Decay',
    Desc = '',
})
v28:Button({
    Title = 'Auto Complete (Fixed)',
    Desc = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ocfi/-/refs/heads/main/a'))()
    end,
})
v28:Button({
    Title = 'First Chase',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(352.916199, 42.9613571, 321.469788, 0, 0, -1, 0, 1, 0, 1, 0, 0)
    end,
})
v28:Button({
    Title = 'Final Chase',
    Desc = '',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(721.305725, 51.6155624, 627.510742, 0, 0, -1, 0, 1, 0, 1, 0, 0)
    end,
})

local v29 = u12
local v30 = u12.Tab(v29, {
    Title = 'Teleport',
    Icon = 'settings',
})
local u31 = nil

v30:Dropdown({
    Title = 'Select Player',
    Values = (function()
        local v32, v33, v34 = pairs(game.Players:GetPlayers())
        local v35 = {}

        while true do
            local v36

            v34, v36 = v32(v33, v34)

            if v34 == nil then
                break
            end
            if v36 ~= game.Players.LocalPlayer then
                table.insert(v35, v36.Name)
            end
        end

        return v35
    end)(),
    Default = '',
    Callback = function(p37)
        u31 = p37
    end,
})
v30:Button({
    Title = 'Teleport to Player',
    Desc = 'Teleport to the selected player',
    Callback = function()
        if u31 then
            local v38 = game.Players:FindFirstChild(u31)
            local v39 = v38 and v38.Character and (v38.Character:FindFirstChild('HumanoidRootPart') and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart'))

            if v39 then
                v39.CFrame = v38.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
            end
        else
            warn('No player selected!')
        end
    end,
})

local v40 = u12
local v41 = u12.Tab(v40, {
    Title = 'Build Mode',
    Icon = 'rbxassetid://126971409969022',
})

v41:Paragraph({
    Title = 'Click Save and if you want to name file name it with.json and when you clicked save on a build mode map go to your map and click load with the title of saved map.json and click load and its build map itself',
    Desc = '',
})
v41:Button({
    Title = 'Build Mode Steal Maps',
    Desc = '',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/XKrJFsDY/raw'))()
    end,
})

local v42 = u12
local v43 = u12.Tab(v42, {
    Title = 'Secret Vote',
    Icon = 'vote',
})

v43:Paragraph({
    Title = 'Book 1',
    Desc = '',
})
v43:Button({
    Title = 'Vote Distroted Memory',
    Desc = '',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Remotes', 9000000000):WaitForChild('NewVote', 9000000000):FireServer(unpack({
            'Map',
            'DistortedMemory',
        }))
    end,
})
v43:Paragraph({
    Title = 'Book 2',
    Desc = '',
})
v43:Button({
    Title = 'Vote Heist',
    Desc = '',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Remotes', 9000000000):WaitForChild('NewVote', 9000000000):FireServer(unpack({
            'Map',
            'Heist',
        }))
    end,
})
v43:Button({
    Title = 'Vote Distraction',
    Desc = '',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Remotes', 9000000000):WaitForChild('NewVote', 9000000000):FireServer(unpack({
            'Map',
            'Distraction',
        }))
    end,
})

local v44 = u12
local v45 = u12.Tab(v44, {
    Title = 'Esp',
    Icon = 'binoculars',
})

v45:Toggle({
    Title = 'Esp Players',
    Value = false,
    Callback = function(p46)
        getgenv().esp = p46

        spawn(function()
            while wait() do
                if getgenv().esp then
                    local v47, v48, v49 = pairs(game.Players:GetChildren())

                    while true do
                        local v50

                        v49, v50 = v47(v48, v49)

                        if v49 == nil then
                            break
                        end
                        if getgenv().teamcheck ~= true then
                            if v50.Character and v50 ~= game.Players.LocalPlayer then
                                if v50.Character:FindFirstChild('Highlight') then
                                    local _Highlight = v50.Character:FindFirstChild('Highlight')

                                    _Highlight.Enabled = true
                                    _Highlight.FillColor = getgenv().Color
                                    _Highlight.Adornee = v50.Character
                                else
                                    local _Highlight2 = Instance.new('Highlight', v50.Character)

                                    _Highlight2.Enabled = true
                                    _Highlight2.FillColor = getgenv().Color
                                    _Highlight2.Adornee = v50.Character
                                end
                            end
                        else
                            if v50.Character and (v50 ~= game.Players.LocalPlayer and v50.TeamColor ~= game.Players.LocalPlayer.TeamColor) then
                                if v50.Character:FindFirstChild('Highlight') then
                                    local _Highlight3 = v50.Character:FindFirstChild('Highlight')

                                    _Highlight3.Enabled = true
                                    _Highlight3.FillColor = getgenv().Color
                                    _Highlight3.Adornee = v50.Character
                                else
                                    local _Highlight4 = Instance.new('Highlight', v50.Character)

                                    _Highlight4.Enabled = true
                                    _Highlight4.FillColor = getgenv().Color
                                    _Highlight4.Adornee = v50.Character
                                end
                            end
                            if v50.TeamColor == game.Players.LocalPlayer.TeamColor and v50.Character and v50.Character:FindFirstChild('Highlight') then
                                v50.Character:FindFirstChild('Highlight').Enabled = false
                            end
                        end
                    end
                else
                    local v55, v56, v57 = pairs(game.Players:GetChildren())

                    while true do
                        local v58

                        v57, v58 = v55(v56, v57)

                        if v57 == nil then
                            break
                        end
                        if v58.Character and v58.Character:FindFirstChild('Highlight') then
                            v58.Character:FindFirstChild('Highlight').Enabled = false
                        end
                    end
                end
            end
        end)
    end,
})
v45:Toggle({
    Title = 'Esp Bot',
    Value = false,
    Callback = function(p59)
        getgenv().espPiggy = p59
        getgenv().PiggyColor = Color3.fromRGB(255, 0, 0)

        function CreateEsp(p60, p61)
            local _Highlight5 = Instance.new('Highlight')

            _Highlight5.Parent = p60
            _Highlight5.FillColor = p61
            _Highlight5.FillTransparency = 0.2
            _Highlight5.OutlineColor = Color3.new(1, 1, 1)
            _Highlight5.OutlineTransparency = 0
            _Highlight5.Adornee = p60
            _Highlight5.Enabled = true
        end
        function KeepEsp(p63)
            local _Highlight6 = p63:FindFirstChildOfClass('Highlight')

            if _Highlight6 then
                _Highlight6.FillColor = getgenv().PiggyColor
                _Highlight6.FillTransparency = 0.2
                _Highlight6.Enabled = true
            end
        end

        spawn(function()
            while wait(0.1) do
                if getgenv().espPiggy then
                    local v65, v66, v67 = pairs(workspace.PiggyNPC:GetChildren())

                    while true do
                        local v68

                        v67, v68 = v65(v66, v67)

                        if v67 == nil then
                            break
                        end
                        if v68.PrimaryPart and (v68:IsA('Model') and not v68:FindFirstChildOfClass('Highlight')) then
                            CreateEsp(v68, getgenv().PiggyColor)
                        end
                    end

                    local v69, v70, v71 = pairs(workspace.PiggyNPC:GetChildren())

                    while true do
                        local v72

                        v71, v72 = v69(v70, v71)

                        if v71 == nil then
                            break
                        end
                        if v72.PrimaryPart and (v72:IsA('Model') and v72:FindFirstChildOfClass('Highlight')) then
                            KeepEsp(v72)
                        end
                    end
                else
                    local v73, v74, v75 = pairs(workspace.PiggyNPC:GetChildren())

                    while true do
                        local v76

                        v75, v76 = v73(v74, v75)

                        if v75 == nil then
                            break
                        end

                        local _Highlight7 = v76:FindFirstChildOfClass('Highlight')

                        if _Highlight7 then
                            _Highlight7.Enabled = false
                        end
                    end
                end
            end
        end)
    end,
})
v45:Toggle({
    Title = 'Esp Items',
    Value = false,
    Callback = function(p78)
        getgenv().espItems = p78
        getgenv().ItemColor = Color3.fromRGB(255, 255, 0)

        function CreateEsp(p79, p80)
            local _Highlight8 = Instance.new('Highlight')

            _Highlight8.Parent = p79
            _Highlight8.FillColor = p80
            _Highlight8.FillTransparency = 0.2
            _Highlight8.OutlineColor = Color3.new(1, 1, 1)
            _Highlight8.OutlineTransparency = 0
            _Highlight8.Adornee = p79
            _Highlight8.Enabled = true
        end
        function KeepEsp(p82)
            local _Highlight9 = p82:FindFirstChildOfClass('Highlight')

            if _Highlight9 then
                _Highlight9.FillColor = getgenv().ItemColor
                _Highlight9.FillTransparency = 0.2
                _Highlight9.Enabled = true
            end
        end

        spawn(function()
            while wait(0.1) do
                if getgenv().espItems then
                    local v84, v85, v86 = pairs(workspace:GetChildren())

                    while true do
                        local v87

                        v86, v87 = v84(v85, v86)

                        if v86 == nil then
                            break
                        end
                        if v87:IsA('Folder') and not (v87:FindFirstChild('PeppaSpawn') or (v87:FindFirstChild('PiggySpawn') or v87:FindFirstChild('ResetSpawn'))) then
                            local v88, v89, v90 = pairs(v87:GetChildren())

                            while true do
                                local v91

                                v90, v91 = v88(v89, v90)

                                if v90 == nil then
                                    break
                                end
                                if v91:IsA('BasePart') and not (v91:FindFirstChildOfClass('Highlight') or v91:FindFirstChildOfClass('BillboardGui')) then
                                    CreateEsp(v91, getgenv().ItemColor)
                                end
                            end
                        end
                    end

                    local v92, v93, v94 = pairs(workspace:GetChildren())

                    while true do
                        local v95

                        v94, v95 = v92(v93, v94)

                        if v94 == nil then
                            break
                        end
                        if v95:IsA('Folder') and not (v95:FindFirstChild('PeppaSpawn') or (v95:FindFirstChild('PiggySpawn') or v95:FindFirstChild('ResetSpawn'))) then
                            local v96, v97, v98 = pairs(v95:GetChildren())

                            while true do
                                local v99

                                v98, v99 = v96(v97, v98)

                                if v98 == nil then
                                    break
                                end
                                if v99:IsA('BasePart') and (v99:FindFirstChildOfClass('Highlight') and v99:FindFirstChildOfClass('BillboardGui')) then
                                    KeepEsp(v99)
                                end
                            end
                        end
                    end
                else
                    local v100, v101, v102 = pairs(workspace:GetChildren())

                    while true do
                        local v103

                        v102, v103 = v100(v101, v102)

                        if v102 == nil then
                            break
                        end

                        local v104, v105, v106 = pairs(v103:GetChildren())

                        while true do
                            local v107

                            v106, v107 = v104(v105, v106)

                            if v106 == nil then
                                break
                            end

                            local _Highlight10 = v107:FindFirstChildOfClass('Highlight')

                            if _Highlight10 then
                                _Highlight10.Enabled = false
                            end
                        end
                    end
                end
            end
        end)
    end,
})
v45:Colorpicker({
    Title = 'ESP Color',
    Desc = 'Config Test Colorpicker',
    Default = Color3.fromHex('#315dff'),
    Transparency = 0,
    Callback = function(p109)
        getgenv().Color = p109
    end,
})

local v110 = u12
local v111 = u12.Tab(v110, {
    Title = 'Settings',
    Icon = 'settings',
})

v111:Input({
    Title = 'Speedwalk',
    Value = '16',
    Placeholder = '',
    Callback = function(p112)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p112
    end,
})
v111:Input({
    Title = 'JumpPower',
    Value = '50',
    Placeholder = '',
    Callback = function(p113)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p113
    end,
})

local v114 = u12
local v115 = u12.Tab(v114, {
    Title = 'Update Log',
    Icon = 'message-square-text',
})

v115:Paragraph({
    Title = 'Autofarm',
    Desc = 'Added AFK Autofarm gallery',
})
v115:Paragraph({
    Title = 'Items',
    Desc = 'Added item gui book 2',
})
v115:Paragraph({
    Title = 'Event',
    Desc = 'Added Piggy.exe (Household)',
})
v115:Paragraph({
    Title = 'Event',
    Desc = 'Fixed Auto complete decay',
})
v115:Paragraph({
    Title = 'Pages',
    Desc = 'Added Book 1 Pages (use noclip and Fly on some maps)',
})

local v116 = u12
local v117 = u12.Tab(v116, {
    Title = 'Credits',
    Icon = 'info',
})

v117:Paragraph({
    Title = 'Owner',
    Desc = 'BananaBalintYT',
    Image = 'rbxassetid://18288744160',
    ImageSize = 42,
})
v117:Paragraph({
    Title = 'My Social Media Links',
    Desc = '',
})
v117:Paragraph({
    Title = 'Youtube',
    Desc = 'Mod Menu With Tiger X',
    Image = 'rbxassetid://81963575739589',
    ImageSize = 42,
    Buttons = {
        {
            Title = 'Subscribe',
            Variant = 'Primary',
            Callback = function()
                setclipboard('https://m.youtube.com/@BananaBalintYT')
            end,
        },
    },
})
v117:Button({
    Title = 'Tiger X Website (Universal)',
    Desc = '',
    Callback = function()
        setclipboard('https://tigerxhub.carrd.co/')
    end,
})
v117:Button({
    Title = 'Tiger X Website (Games)',
    Desc = '',
    Callback = function()
        setclipboard('https://tigerxscriptgames.carrd.co/')
    end,
})
v117:Paragraph({
    Title = 'Support us',
    Desc = '',
})

local u118 = 'https://discord.com/api/v10/invites/Wengx2EQHE?with_counts=true&with_expiration=true'
local v119 = game:GetService('HttpService'):JSONDecode(u1.Creator.Request({
    Url = u118,
    Method = 'GET',
    Headers = {
        ['User-Agent'] = 'RobloxBot/1.0',
        Accept = 'application/json',
    },
}).Body)

if v119 and v119.guild then
    local u120 = v117:Paragraph({
        Title = v119.guild.name,
        Desc = ' <font color="#52525b">\u{2022}</font> Member Count : ' .. tostring(v119.approximate_member_count) .. '\n <font color="#16a34a">\u{2022}</font> Online Count : ' .. tostring(v119.approximate_presence_count),
        Image = 'https://cdn.discordapp.com/icons/' .. v119.guild.id .. '/' .. v119.guild.icon .. '.png?size=1024',
        ImageSize = 42,
        Buttons = {
            {
                Title = 'Join Discord',
                Variant = 'Primary',
                Callback = function()
                    setclipboard('https://discord.gg/AGfKty2jsq')
                end,
            },
        },
    })

    v117:Button({
        Title = 'Update Info',
        Callback = function()
            local v121 = {
                Url = u118,
                Method = 'GET',
            }
            local v122 = game:GetService('HttpService'):JSONDecode(u1.Creator.Request(v121).Body)

            if v122 and (v122 and v122.guild) then
                u120:SetDesc(' <font color="#52525b">\u{2022}</font> Member Count : ' .. tostring(v122.approximate_member_count) .. '\n <font color="#16a34a">\u{2022}</font> Online Count : ' .. tostring(v122.approximate_presence_count))
            end
        end,
    })
else
    v117:Paragraph({
        Title = 'Error when receiving information about the Discord server',
        Desc = game:GetService('HttpService'):JSONEncode(v119),
        Image = 'triangle-alert',
        ImageSize = 26,
        Color = 'Red',
    })
end

local u123 = 'https://discord.com/api/v10/invites/6yBBXWMwah?with_counts=true&with_expiration=true'
local v124 = game:GetService('HttpService'):JSONDecode(u1.Creator.Request({
    Url = u123,
    Method = 'GET',
    Headers = {
        ['User-Agent'] = 'RobloxBot/1.0',
        Accept = 'application/json',
    },
}).Body)

if v124 and v124.guild then
    local u125 = v117:Paragraph({
        Title = v124.guild.name,
        Desc = ' <font color="#52525b">\u{2022}</font> Member Count : ' .. tostring(v124.approximate_member_count) .. '\n <font color="#16a34a">\u{2022}</font> Online Count : ' .. tostring(v124.approximate_presence_count),
        Image = 'https://cdn.discordapp.com/icons/' .. v124.guild.id .. '/' .. v124.guild.icon .. '.png?size=1024',
        ImageSize = 42,
        Buttons = {
            {
                Title = 'Join Discord',
                Variant = 'Primary',
                Callback = function()
                    setclipboard('https://discord.gg/6yBBXWMwah')
                end,
            },
        },
    })

    v117:Button({
        Title = 'Update Info',
        Callback = function()
            local v126 = {
                Url = u123,
                Method = 'GET',
            }
            local v127 = game:GetService('HttpService'):JSONDecode(u1.Creator.Request(v126).Body)

            if v127 and (v127 and v127.guild) then
                u125:SetDesc(' <font color="#52525b">\u{2022}</font> Member Count : ' .. tostring(v127.approximate_member_count) .. '\n <font color="#16a34a">\u{2022}</font> Online Count : ' .. tostring(v127.approximate_presence_count))
            end
        end,
    })
else
    v117:Paragraph({
        Title = 'Error when receiving information about the Discord server',
        Desc = game:GetService('HttpService'):JSONEncode(v124),
        Image = 'triangle-alert',
        ImageSize = 26,
        Color = 'Red',
    })
end

v117:Paragraph({
    Title = 'Youtube',
    Desc = 'Mod Menu With Tiger X',
    Image = 'rbxassetid://18288744160',
    ImageSize = 42,
    Buttons = {
        {
            Title = 'Subscribe',
            Variant = 'Primary',
            Callback = function()
                setclipboard('https://m.youtube.com/@BananaBalintYT')
            end,
        },
    },
})
v117:Button({
    Title = 'Tiger X Website (Universal)',
    Desc = '',
    Callback = function()
        setclipboard('https://tigerxhub.carrd.co/')
    end,
})
v117:Button({
    Title = 'Tiger X Website (Games)',
    Desc = '',
    Callback = function()
        setclipboard('https://tigerxscriptgames.carrd.co/')
    end,
})
v117:Paragraph({
    Title = 'Support us',
    Desc = '',
})
v117:Button({
    Title = 'Buy Roblox Gaming Shirt',
    Desc = '',
    Callback = function()
        setclipboard('https://www.roblox.com/catalog/12349077059/Gaming-Shirt')
    end,
})

local v128 = u12
local v129 = u12.Tab(v128, {
    Title = 'Feedback',
    Icon = 'mail-check',
})

v129:Input({
    Title = 'Suggestion',
    Value = '',
    Placeholder = 'Enter Your suggestion',
    Callback = function(p130)
        feedbackText = p130
    end,
})
v129:Button({
    Title = 'Send Suggestion Feedback',
    Desc = 'Click to submit your Suggestion',
    Callback = function()
        if feedbackText ~= '' then
            local v131 = getgenv()
            local v132 = {
                WebhookUrl = 'https://discord.com/api/webhooks/1390694041594630184/Wqox4mnNoylBR4_tJXOx1gJE3AxwuuTULXxf6RHl7KAf5Y2eCXtuL8IZUEQjSULk_70z',
                Content = '',
                Title = 'Suggestion Feedback',
                Description = feedbackText,
                ThumbnailUrl = '',
                Color = 0,
                Footer = 'Footer Content',
                FooterThumbnailUrl = '',
                Timestamp = false,
                Thumbnail = false,
                Footers = true,
                FootersThumbnail = false,
                Fields = {
                    {
                        Field = 'Display Name',
                        Description = tostring(_DisplayName),
                    },
                    {
                        Field = 'Username',
                        Description = tostring(_Name2),
                    },
                    {
                        Field = 'Player ID',
                        Description = tostring(_UserId),
                    },
                    {
                        Field = 'Account Age (Days)',
                        Description = tostring(_AccountAge),
                    },
                    {
                        Field = 'Executor',
                        Description = tostring(u11),
                    },
                    {
                        Field = 'Game ID',
                        Description = tostring(_PlaceId),
                    },
                    {
                        Field = 'Game Name',
                        Description = tostring(_Name),
                    },
                    {
                        Field = 'Players in Server',
                        Description = tostring(u10),
                    },
                },
            }

            v131.Config = v132

            loadstring(game:HttpGet('https://raw.githubusercontent.com/8rk1/8rk.1/main/Main.lua', true))()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/vKhonshu/intro/main/ui'))().prompt('Tiger X', 'Thank You For Sending Feedback', 5)
        else
            loadstring(game:HttpGet('https://raw.githubusercontent.com/vKhonshu/intro/main/ui'))().prompt('Tiger X', 'Please enter your feedback before submitting.', 5)
        end
    end,
})
v129:Input({
    Title = 'Bug Report',
    Value = '',
    Placeholder = 'Describe the bug here...',
    Callback = function(p133)
        feedbackText = p133
    end,
})
v129:Button({
    Title = 'Send Bug Report Feedback',
    Desc = 'Click to submit your bug report',
    Callback = function()
        if feedbackText ~= '' then
            local v134 = getgenv()
            local v135 = {
                WebhookUrl = 'https://discord.com/api/webhooks/1390694194053644439/Tqr3Uq6FK4xYiuropBiNToDoZDUMl-cOLAp04mr83UYIrLmdgoaQYJgZdhar4-eS-RjD',
                Content = '',
                Title = 'Bug Report Feedback',
                Description = feedbackText,
                ThumbnailUrl = '',
                Color = 0,
                Footer = 'Footer Content',
                FooterThumbnailUrl = '',
                Timestamp = false,
                Thumbnail = false,
                Footers = true,
                FootersThumbnail = false,
                Fields = {
                    {
                        Field = 'Display Name',
                        Description = tostring(_DisplayName),
                    },
                    {
                        Field = 'Username',
                        Description = tostring(_Name2),
                    },
                    {
                        Field = 'Player ID',
                        Description = tostring(_UserId),
                    },
                    {
                        Field = 'Account Age (Days)',
                        Description = tostring(_AccountAge),
                    },
                    {
                        Field = 'Executor',
                        Description = tostring(u11),
                    },
                    {
                        Field = 'Game ID',
                        Description = tostring(_PlaceId),
                    },
                    {
                        Field = 'Game Name',
                        Description = tostring(_Name),
                    },
                    {
                        Field = 'Players in Server',
                        Description = tostring(u10),
                    },
                },
            }

            v134.Config = v135

            loadstring(game:HttpGet('https://raw.githubusercontent.com/8rk1/8rk.1/main/Main.lua', true))()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/vKhonshu/intro/main/ui'))().prompt('Tiger X', 'Thank You For Sending Feedback', 5)
        else
            loadstring(game:HttpGet('https://raw.githubusercontent.com/vKhonshu/intro/main/ui'))().prompt('Tiger X', 'Please enter your feedback before submitting.', 5)
        end
    end,
})

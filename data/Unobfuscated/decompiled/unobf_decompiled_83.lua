
local _Players = game:GetService('Players')
local _StarterGui = game:GetService('StarterGui')
local _LocalPlayer = _Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer:WaitForChild('PlayerGui'))

_ScreenGui.ResetOnSpawn = false
_ScreenGui.Name = 'KeySystemUI'

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 600, 0, 400)
_Frame.Position = UDim2.new(0.5, -300, 0.5, -200)
_Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 60)
_TextLabel.Position = UDim2.new(0, 0, 0, 20)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Enter a key.'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextScaled = true
_TextLabel.Font = Enum.Font.Gotham
_TextLabel.Parent = _Frame

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0.8, 0, 0, 50)
_TextBox.Position = UDim2.new(0.1, 0, 0, 100)
_TextBox.PlaceholderText = 'Type key here...'
_TextBox.Text = ''
_TextBox.TextScaled = true
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.BorderSizePixel = 0
_TextBox.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0.35, 0, 0, 50)
_TextButton.Position = UDim2.new(0.1, 0, 0, 180)
_TextButton.Text = 'Enter'
_TextButton.TextScaled = true
_TextButton.Font = Enum.Font.GothamBold
_TextButton.BackgroundColor3 = Color3.fromRGB(70, 170, 255)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BorderSizePixel = 0
_TextButton.Parent = _Frame

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0.35, 0, 0, 50)
_TextButton2.Position = UDim2.new(0.55, 0, 0, 180)
_TextButton2.Text = 'Copy link'
_TextButton2.TextScaled = true
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.BackgroundColor3 = Color3.fromRGB(100, 255, 150)
_TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Parent = _Frame

local v11, v12, v13 = pairs({_TextBox, _TextButton, _TextButton2})

while true do
    local v14

    v13, v14 = v11(v12, v13)

    if v13 == nil then
        break
    end

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 8)
    _UICorner2.Parent = v14
end

local v16, v17, v18 = pairs({_TextButton, _TextButton2})

while true do
    local u19

    v18, u19 = v16(v17, v18)

    if v18 == nil then
        break
    end

    u19.MouseEnter:Connect(function()
        u19.Size = UDim2.new(0.35, 0, 0, 50)
    end)
    u19.MouseLeave:Connect(function()
        u19.Size = UDim2.new(0.35, 0, 0, 50)
    end)
end

_TextButton.MouseButton1Click:Connect(function()
    if _TextBox.Text == 'SAZURN25ONTOP' then
        _Frame:Destroy()
        _StarterGui:SetCore('SendNotification', {
            Title = 'Key System',
            Text = 'Correct key. Welcome to Sazurn hub',
            Duration = 5,
        })
        task.delay(5, function()
            loadstring('\r\n\t\t\t\tlocal Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()\r\n\t\t\t\tlocal SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()\r\n\t\t\t\tlocal InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()\r\n\r\n\t\t\t\tlocal Window = Fluent:CreateWindow({\r\n\t\t\t\t    Title = "BasketBall Zero" .. Fluent.Version,\r\n\t\t\t\t    SubTitle = "Sazurn Hub",\r\n\t\t\t\t    TabWidth = 160,\r\n\t\t\t\t    Size = UDim2.fromOffset(580, 460),\r\n\t\t\t\t    Acrylic = true,\r\n\t\t\t\t    Theme = "Dark",\r\n\t\t\t\t    MinimizeKey = Enum.KeyCode.G\r\n\t\t\t\t})\r\n\r\n\t\t\t\tlocal Tabs = {\r\n\t\t\t\t    Speed = Window:AddTab({ Title = "Speed Boost", Icon = "rewind" }),\r\n\t\t\t\t    Styles = Window:AddTab({ Title = "Styles", Icon = "flame" }),\r\n                    Zones = Window:AddTab({ Title = "Zones", Icon = "waves" }),\r\n\t\t\t\t    Stats = Window:AddTab({ Title = "Stats", Icon = "scroll" }),\r\n\t\t\t\t    InStats = Window:AddTab({ Title = "In Game Stats", Icon = "gamepad-2" }),\r\n\t\t\t\t    Settings = Window:AddTab({ Title = "Settings", Icon = "settings" })\r\n\t\t\t\t}\r\n\r\n\t\t\t\tlocal styles = { "Clutch", "Playmaker", "Phantom", "Flash", "Star", "Sniper", "Giant", "Ace" }\r\n\r\n\t\t\t\tfor _, styleName in ipairs(styles) do\r\n\t\t\t\t    Tabs.Styles:AddButton({\r\n\t\t\t\t        Title = styleName,\r\n\t\t\t\t        Description = "",\r\n\t\t\t\t        Callback = function()\r\n\t\t\t\t            local player = game:GetService("Players").LocalPlayer\r\n\t\t\t\t            local style = player:FindFirstChild("Style")\r\n\t\t\t\t            if style then\r\n\t\t\t\t                style.Value = styleName\r\n\t\t\t\t            else\r\n\t\t\t\t                style = Instance.new("StringValue")\r\n\t\t\t\t                style.Name = "Style"\r\n\t\t\t\t                style.Parent = player\r\n\t\t\t\t                style.Value = styleName\r\n\t\t\t\t            end\r\n\t\t\t\t        end\r\n\t\t\t\t    })\r\n\t\t\t\tend\r\n\r\n                local zones = { "Sprinter", "Hustle", "Lockdown", "Dime", "Limitless", "Quickdraw", "Posterizer", "StreetDribbler", "777" }\r\n\r\n                for _, zoneName in ipairs(zones) do\r\n                    Tabs.Zones:AddButton({\r\n                        Title = zoneName,\r\n                          Description = "",\r\n                          Callback = function()\r\n                              local player = game:GetService("Players").LocalPlayer\r\n                              local zone = player:FindFirstChild("Zone")\r\n                              if zone then\r\n                                zone.Value = zoneName\r\n                              else \r\n                                zone = Instance.new("StringValue")\r\n                                 zone.Name = "Zone"\r\n                                zone.Parent = player\r\n                                 zone.Value = zoneName\r\n                             end\r\n                          end\r\n                     })\r\n                end\r\n\r\n\r\n\r\n\t\t\t\tlocal inMatchFolder = game:GetService("Players").LocalPlayer:FindFirstChild("InMatch")\r\n\t\t\t\tif inMatchFolder then\r\n\t\t\t\t    local stats = { "AnkleBreaks", "Assists", "Blocks", "Dunks", "Matches", "Points", "Points3" }\r\n\t\t\t\t    for _, statName in ipairs(stats) do\r\n\t\t\t\t        local stat = inMatchFolder:FindFirstChild(statName)\r\n\t\t\t\t        local defaultValue = stat and stat.Value or "0"\r\n\t\t\t\t        Tabs.InStats:AddInput(statName, {\r\n\t\t\t\t            Title = statName,\r\n\t\t\t\t            Description = "Input " .. statName,\r\n\t\t\t\t            Default = tostring(defaultValue),\r\n\t\t\t\t            Placeholder = "Enter " .. statName,\r\n\t\t\t\t            Numeric = true,\r\n\t\t\t\t            Finished = false,\r\n\t\t\t\t            Callback = function(Value)\r\n\t\t\t\t                if stat then\r\n\t\t\t\t                    stat.Value = Value\r\n\t\t\t\t                else\r\n\t\t\t\t                    local newStat = Instance.new("StringValue")\r\n\t\t\t\t                    newStat.Name = statName\r\n\t\t\t\t                    newStat.Parent = inMatchFolder\r\n\t\t\t\t                    newStat.Value = Value\r\n\t\t\t\t                end\r\n\t\t\t\t            end\r\n\t\t\t\t        })\r\n\t\t\t\t    end\r\n\t\t\t\tend\r\n\r\n\t\t\t\tlocal statsFrame = game:GetService("Players").LocalPlayer.PlayerGui.Stats.BG.Content\r\n\t\t\t\tlocal stats = { "AnkleBreaks", "Assists", "Blocks", "Dunks", "MVP", "Matches", "Points", "Points3" }\r\n\t\t\t\tfor _, statName in ipairs(stats) do\r\n\t\t\t\t    local statButton = statsFrame:FindFirstChild(statName)\r\n\t\t\t\t    if statButton then\r\n\t\t\t\t        local valueLabel = statButton:FindFirstChild("Value")\r\n\t\t\t\t        local defaultValue = valueLabel and valueLabel.Text or "0"\r\n\t\t\t\t        Tabs.Stats:AddInput(statName, {\r\n\t\t\t\t            Title = statName,\r\n\t\t\t\t            Description = "Input " .. statName,\r\n\t\t\t\t            Default = tostring(defaultValue),\r\n\t\t\t\t            Placeholder = "Enter " .. statName,\r\n\t\t\t\t            Numeric = true,\r\n\t\t\t\t            Finished = false,\r\n\t\t\t\t            Callback = function(Value)\r\n\t\t\t\t                if valueLabel then\r\n\t\t\t\t                    valueLabel.Text = Value\r\n\t\t\t\t                end\r\n\t\t\t\t            end\r\n\t\t\t\t        })\r\n\t\t\t\t    end\r\n\t\t\t\tend\r\n\r\n\t\t\t\tlocal RunService = game:GetService("RunService")\r\n\t\t\t\tlocal Players = game:GetService("Players")\r\n\t\t\t\tlocal LocalPlayer = Players.LocalPlayer\r\n\r\n\t\t\t\tlocal tpWalking = false\r\n\t\t\t\tlocal moveSpeed = 1\r\n\r\n\t\t\t\tTabs.Speed:AddToggle("MyToggle", {\r\n\t\t\t\t    Title = "Toggle", \r\n\t\t\t\t    Description = "Enable",\r\n\t\t\t\t    Default = false,\r\n\t\t\t\t    Callback = function(state)\r\n\t\t\t\t        tpWalking = state\r\n\t\t\t\t    end\r\n\t\t\t\t})\r\n\r\n\t\t\t\tTabs.Speed:AddSlider("Slider", {\r\n\t\t\t\t    Title = "Speed",\r\n\t\t\t\t    Description = "",\r\n\t\t\t\t    Default = 0,\r\n\t\t\t\t    Min = 0,\r\n\t\t\t\t    Max = 20,\r\n\t\t\t\t    Rounding = 1,\r\n\t\t\t\t    Callback = function(Value)\r\n\t\t\t\t        moveSpeed = Value\r\n\t\t\t\t    end\r\n\t\t\t\t})\r\n\r\n\t\t\t\tRunService.Heartbeat:Connect(function(delta)\r\n\t\t\t\t    if not tpWalking then return end\r\n\t\t\t\t    local character = LocalPlayer.Character\r\n\t\t\t\t    if not character then return end\r\n\t\t\t\t    local humanoid = character:FindFirstChildWhichIsA("Humanoid")\r\n\t\t\t\t    if not humanoid or humanoid.MoveDirection.Magnitude == 0 then return end\r\n\t\t\t\t    character:TranslateBy(humanoid.MoveDirection * moveSpeed * delta * 5)\r\n\t\t\t\tend)\r\n\r\n\t\t\t\tSaveManager:SetLibrary(Fluent)\r\n\t\t\t\tInterfaceManager:SetLibrary(Fluent)\r\n\t\t\t\tSaveManager:IgnoreThemeSettings()\r\n\t\t\t\tSaveManager:SetIgnoreIndexes({})\r\n\t\t\t\tInterfaceManager:SetFolder("FluentScriptHub")\r\n\t\t\t\tSaveManager:SetFolder("FluentScriptHub/specific-game")\r\n\t\t\t\tInterfaceManager:BuildInterfaceSection(Tabs.Settings)\r\n\t\t\t\tSaveManager:BuildConfigSection(Tabs.Settings)\r\n\r\n\t\t\t\tWindow:SelectTab(1)\r\n\r\n\t\t\t\tFluent:Notify({\r\n\t\t\t\t    Title = "Sazurn hub",\r\n\t\t\t\t    Content = "https://discord.gg/hF8B9k8aed",\r\n\t\t\t\t    Duration = 20\r\n\t\t\t\t})\r\n\r\n\t\t\t\tSaveManager:LoadAutoloadConfig()\r\n\t\t\t')()
        end)
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    setclipboard('https://discord.gg/hF8B9k8aed')
end)

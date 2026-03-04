
local _CoreGui = game:GetService('CoreGui')
local _ScreenGui = Instance.new('ScreenGui', _CoreGui)

_ScreenGui.Name = 'KamScriptsKeyMenu'

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 400, 0, 250)
_Frame.Position = UDim2.new(0.5, -200, 0.5, -125)
_Frame.BackgroundColor3 = Color3.fromRGB(28, 28, 30)
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 15)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'KamScripts Premium FPS Booster'
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 18
_TextLabel.TextColor3 = Color3.fromRGB(255, 215, 0)

local _TextBox = Instance.new('TextBox', _Frame)

_TextBox.Size = UDim2.new(0, 300, 0, 35)
_TextBox.Position = UDim2.new(0.5, -150, 0.4, 0)
_TextBox.PlaceholderText = 'Enter Key...'
_TextBox.Text = ''
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 16
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.BackgroundColor3 = Color3.fromRGB(44, 44, 46)
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 8)

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0, 120, 0, 35)
_TextButton.Position = UDim2.new(0.2, -60, 0.75, 0)
_TextButton.Text = 'Get Key'
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 14
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BackgroundColor3 = Color3.fromRGB(52, 199, 89)
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)

local _TextButton2 = Instance.new('TextButton', _Frame)

_TextButton2.Size = UDim2.new(0, 120, 0, 35)
_TextButton2.Position = UDim2.new(0.8, -60, 0.75, 0)
_TextButton2.Text = 'Verify Key'
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 14
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 149, 0)
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Size = UDim2.new(1, 0, 0, 20)
_TextLabel2.Position = UDim2.new(0, 0, 0.9, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = ''
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextSize = 14
_TextLabel2.TextColor3 = Color3.fromRGB(255, 59, 48)

_TextButton.MouseButton1Click:Connect(function()
    setclipboard('https://link-hub.net/1349121/gR80QtCJWhbJ')
    game.StarterGui:SetCore('SendNotification', {
        Title = 'KamScripts Premium',
        Text = 'Key link copied to clipboard!',
        Duration = 5,
    })
end)

local function u12(p9)
    local v10, v11 = pcall(function()
        return game:HttpGet('https://ky-system-kam-premium.vercel.app/raw')
    end)

    if v10 and v11 then
        return v11:gsub('%s+', '') == p9:gsub('%s+', '')
    else
        return false
    end
end

_TextButton2.MouseButton1Click:Connect(function()
    local _Text = _TextBox.Text

    if _Text == '' then
        _TextLabel2.Text = '\u{26a0} Please enter a key'
    elseif u12(_Text) then
        _TextLabel2.Text = ''

        _ScreenGui:Destroy()
        game.StarterGui:SetCore('SendNotification', {
            Title = 'KamScripts Premium',
            Text = '\u{2705} Key Verified! Booster Loading...',
            Duration = 5,
        })
        wait(1)
        loadBooster()
    else
        _TextLabel2.Text = '\u{274c} Invalid Key!'
    end
end)

function loadBooster()
    local _ScreenGui2 = Instance.new('ScreenGui', _CoreGui)
    local _Frame2 = Instance.new('Frame', _ScreenGui2)

    _Frame2.Size = UDim2.new(1, 0, 1, 0)
    _Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

    local _TextLabel3 = Instance.new('TextLabel', _Frame2)

    _TextLabel3.Size = UDim2.new(1, 0, 0, 100)
    _TextLabel3.Position = UDim2.new(0, 0, 0.4, 0)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Text = '\u{26a1} KamScripts Premium FPS Booster \u{26a1}'
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 215, 0)
    _TextLabel3.Font = Enum.Font.GothamBold
    _TextLabel3.TextSize = 40

    game.TweenService:Create(_Frame2, TweenInfo.new(2), {BackgroundTransparency = 1}):Play()
    game.TweenService:Create(_TextLabel3, TweenInfo.new(2), {TextTransparency = 1}):Play()
    wait(2.5)
    _ScreenGui2:Destroy()
    setfpscap(9999)

    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    game.Lighting.GlobalShadows = false
    game.Lighting.FogEnd = 9000000000

    local v17, v18, v19 = pairs(workspace:GetDescendants())

    while true do
        local v20

        v19, v20 = v17(v18, v19)

        if v19 == nil then
            break
        end
        if v20:IsA('Part') or (v20:IsA('MeshPart') or v20:IsA('UnionOperation')) then
            v20.Material = Enum.Material.Plastic
            v20.Reflectance = 0
            v20.CastShadow = false

            if v20:IsA('MeshPart') then
                v20.TextureID = ''
            end
        elseif v20:IsA('Decal') or v20:IsA('Texture') then
            v20:Destroy()
        end
    end

    task.spawn(function()
        while task.wait(10) do
            local v21, v22, v23 = pairs(workspace:GetDescendants())

            while true do
                local v24

                v23, v24 = v21(v22, v23)

                if v23 == nil then
                    break
                end
                if v24:IsA('ParticleEmitter') or (v24:IsA('Trail') or (v24:IsA('Smoke') or v24:IsA('Fire'))) then
                    v24.Enabled = false
                elseif v24:IsA('MeshPart') then
                    v24.RenderFidelity = Enum.RenderFidelity.Performance
                end
            end
        end
    end)
end

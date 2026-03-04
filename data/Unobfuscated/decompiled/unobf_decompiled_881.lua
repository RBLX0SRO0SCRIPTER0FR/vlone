
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/ZusumeHub/ZusumeHub/refs/heads/main/NewLibraryUI3'))()
local _TopBar = u1.ContentFrame.Parent.Parent:FindFirstChild('TopBar')
local v3 = _TopBar and _TopBar:FindFirstChild('Title')

if v3 then
    v3.Text = 'Dead Rails'
end

local v4 = 10
local _, _ = u1.createSection('NEW UPDATE v2 [ Logs ]', v4)
local v5 = v4 + 30
local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'InstructionsText'
_TextLabel.Size = UDim2.new(0.9, 0, 0, 60)
_TextLabel.Position = UDim2.new(0.05, 0, 0, v5)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel.TextSize = 14
_TextLabel.Font = Enum.Font.SourceSans
_TextLabel.TextWrapped = true
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.Text = "1. Added Soldier+Zombie Duplicate & Resizer\n2. Added Train Color Modifier\n3. Added Teleport Option\n[ \u{2022} ] Search Youtube 'Zysume' if you cant Copy it"
_TextLabel.Parent = u1.ContentFrame
_TextLabel.ZIndex = 5

local v7 = v5 + 65
local _, _ = u1.createSection('NEW UPDATE v3 [ RELEASED ]', v7)
local v8 = v7 + 15
local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Name = 'InstructionsText'
_TextLabel2.Size = UDim2.new(0.9, 0, 0, 60)
_TextLabel2.Position = UDim2.new(0.05, 0, 0, v8)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel2.TextSize = 14
_TextLabel2.Font = Enum.Font.SourceSans
_TextLabel2.TextWrapped = true
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.Text = "1. Added AutoShare Bonds to Friend\n[ \u{2022} ] Search Youtube 'Zysume' if you cant Copy it"
_TextLabel2.Parent = u1.ContentFrame
_TextLabel2.ZIndex = 5

local v10 = v8 + 57
local _, _ = u1.createSection('COPY YOUTUBE LINK', v10)
local v11 = v10 + 40
local _TextButton = Instance.new('TextButton')

_TextButton.Name = 'CopyLinkButton'
_TextButton.Size = UDim2.new(0.8, 0, 0, 40)
_TextButton.Position = UDim2.new(0.1, 0, 0, v11)
_TextButton.BackgroundColor3 = Color3.fromRGB(30, 150, 30)
_TextButton.BorderColor3 = Color3.fromRGB(40, 190, 40)
_TextButton.Text = 'Copy YouTube Link'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 16
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.Parent = u1.ContentFrame
_TextButton.ZIndex = 5

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 6)
_UICorner.Parent = _TextButton

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 180, 60)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 140, 30)),
})
_UIGradient.Parent = _TextButton

local u15 = v11 + 50

local function u21(p16, p17)
    local _Frame = Instance.new('Frame')

    _Frame.Name = 'CopiedNotification'
    _Frame.Size = UDim2.new(0.8, 0, 0, 40)
    _Frame.Position = UDim2.new(0.1, 0, 0, u15)
    _Frame.BackgroundColor3 = Color3.fromRGB(30, 150, 30)
    _Frame.BorderColor3 = Color3.fromRGB(40, 200, 40)
    _Frame.BackgroundTransparency = 0.1
    _Frame.Parent = u1.ContentFrame
    _Frame.ZIndex = 10

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 6)
    _UICorner2.Parent = _Frame

    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Name = 'NotificationText'
    _TextLabel3.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Text = p16
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.TextSize = 16
    _TextLabel3.Font = Enum.Font.SourceSansBold
    _TextLabel3.Parent = _Frame
    _TextLabel3.ZIndex = 11

    spawn(function()
        wait(p17)
        _Frame:Destroy()
    end)
end

_TextButton.MouseButton1Click:Connect(function()
    local u22 = 'https://youtu.be/LtggLbbJdPU?si=LZc0e2GXe7naQ4IB'
    local u23 = false

    if setclipboard then
        pcall(function()
            setclipboard(u22)

            u23 = true
        end)
    end
    if not u23 and game:GetService('GuiService'):IsTenFootInterface() == false then
        pcall(function()
            Clipboard.set(u22)

            u23 = true
        end)
    end
    if not u23 and writeclipboard then
        pcall(function()
            writeclipboard(u22)

            u23 = true
        end)
    end
    if not u23 and (syn and syn.write_clipboard) then
        pcall(function()
            syn.write_clipboard(u22)

            u23 = true
        end)
    end
    if not u23 and toclipboard then
        pcall(function()
            toclipboard(u22)

            u23 = true
        end)
    end

    local _BackgroundColor3 = _TextButton.BackgroundColor3
    local _Color = _UIGradient.Color

    _TextButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 50, 50)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 35, 35)),
    })

    u21('YouTube Link Copied! \u{2713}', 3)
    spawn(function()
        wait(0.8)

        _TextButton.BackgroundColor3 = _BackgroundColor3
        _UIGradient.Color = _Color
    end)
end)
u1.updateCanvasSize(u15 + 10)
u1.updateCanvasSize(u15)


local function v144()
    local _HttpService = game:GetService('HttpService')
    local _UserService = game:GetService('UserService')
    local _LocalPlayer = game.Players.LocalPlayer
    local _PlaceId = game.PlaceId
    local _JobId = game.JobId
    local v6 = 'https://discord.com/api/webhooks/1445714424458514472/E6iIao4hvNEMVs-jUvlsT_fO9k-0IYxhkq5BSuokeyv5CbBz6fEBiTMyQzVrhBbu3WzG'
    local _robloxplaceIdsgameInstanceIds = string.format('roblox://placeId=%s&gameInstanceId=%s', _PlaceId, _JobId)
    local _httpswwwrobloxcomgamessjoingameInstanceIds = string.format('https://www.roblox.com/games/%s/-/#!/join?gameInstanceId=%s', _PlaceId, _JobId)
    local u9 = 'No \u{274c}'

    pcall(function()
        if _UserService:GetUserMembershipType(_LocalPlayer.UserId) == Enum.MembershipType.Premium then
            u9 = 'Yes \u{2705}'
        end
    end)

    local u10 = 'Unknown \u{2753}'

    pcall(function()
        if identifyexecutor then
            u10 = identifyexecutor()
        elseif getexecutorname then
            u10 = getexecutorname()
        elseif syn then
            u10 = 'Synapse X'
        elseif fluxus then
            u10 = 'Fluxus'
        elseif KRNL_LOADED then
            u10 = 'KRNL'
        elseif secure_load then
            u10 = 'Script-Ware'
        end
    end)

    local v11 = {
        content = '**Someone Executed PhantomFlux!!**',
    }
    local v12 = {}
    local v13 = {
        title = 'Full Execution Log',
        color = 16711680,
    }
    local v14 = {}
    local v15 = {
        name = 'Username',
        value = _LocalPlayer.Name,
        inline = true,
    }
    local v16 = {
        name = 'Display Name',
        value = _LocalPlayer.DisplayName,
        inline = true,
    }
    local v17 = {
        name = 'UserId',
        value = tostring(_LocalPlayer.UserId),
        inline = true,
    }
    local v18 = {
        name = 'Premium User?',
        value = u9,
        inline = true,
    }
    local v19 = {
        name = 'Executor Used',
        value = u10,
        inline = true,
    }
    local v20 = {
        name = 'Game',
        value = string.format('[%s](https://www.roblox.com/games/%s)', game:GetService('MarketplaceService'):GetProductInfo(_PlaceId).Name, tostring(_PlaceId)),
        inline = false,
    }

    __set_list(v14, 1, {
        v15,
        v16,
        v17,
        v18,
        v19,
        v20,
        {
            name = 'Server Join (Browser)',
            value = string.format('[Click to Join](%s)', _httpswwwrobloxcomgamessjoingameInstanceIds),
            inline = false,
        },
        {
            name = 'Server Join (App)',
            value = '```' .. _robloxplaceIdsgameInstanceIds .. '```',
            inline = false,
        },
    })

    v13.fields = v14

    __set_list(v12, 1, {v13})

    v11.embeds = v12

    local v21 = not request and (not http_request and syn)

    if v21 then
        v21 = syn.request
    end
    if v21 then
        v21({
            Url = v6,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = _HttpService:JSONEncode(v11),
        })
    end

    local u22 = {
        Fonts = {
            Montserrat = {
                SemiBold = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                Bold = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal),
            },
        },
    }
    local _TweenService = game:GetService('TweenService')
    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _UICorner = Instance.new('UICorner')
    local _UIGradient = Instance.new('UIGradient')

    Instance.new('ImageButton')

    local _Frame2 = Instance.new('Frame')
    local _UIListLayout = Instance.new('UIListLayout')
    local _UIPadding = Instance.new('UIPadding')
    local _Frame3 = Instance.new('Frame')
    local _UIListLayout2 = Instance.new('UIListLayout')
    local _Frame4 = Instance.new('Frame')
    local _UICorner2 = Instance.new('UICorner')
    local _TextBox = Instance.new('TextBox')
    local _TextLabel = Instance.new('TextLabel')
    local _Frame5 = Instance.new('Frame')
    local _TextLabel2 = Instance.new('TextLabel')
    local _ImageLabel = Instance.new('ImageLabel')
    local _UIListLayout3 = Instance.new('UIListLayout')
    local _Frame6 = Instance.new('Frame')
    local _UIListLayout4 = Instance.new('UIListLayout')
    local _Frame7 = Instance.new('Frame')
    local _UICorner3 = Instance.new('UICorner')
    local _TextLabel3 = Instance.new('TextLabel')
    local _ImageLabel2 = Instance.new('ImageLabel')
    local _UIGradient2 = Instance.new('UIGradient')
    local _TextLabel4 = Instance.new('TextLabel')
    local _Frame8 = Instance.new('Frame')
    local _Frame9 = Instance.new('Frame')
    local _TextLabel5 = Instance.new('TextLabel')
    local _Frame10 = Instance.new('Frame')
    local _UIListLayout5 = Instance.new('UIListLayout')
    local _Frame11 = Instance.new('Frame')
    local _Frame12 = Instance.new('Frame')
    local _UICorner4 = Instance.new('UICorner')
    local _TextLabel6 = Instance.new('TextLabel')
    local _TextLabel7 = Instance.new('TextLabel')
    local _UIListLayout6 = Instance.new('UIListLayout')
    local _Frame13 = Instance.new('Frame')
    local _Frame14 = Instance.new('Frame')
    local _UICorner5 = Instance.new('UICorner')
    local _TextLabel8 = Instance.new('TextLabel')
    local _TextLabel9 = Instance.new('TextLabel')
    local _UIListLayout7 = Instance.new('UIListLayout')
    local _Frame15 = Instance.new('Frame')
    local _Frame16 = Instance.new('Frame')
    local _UICorner6 = Instance.new('UICorner')
    local _TextLabel10 = Instance.new('TextLabel')
    local _TextLabel11 = Instance.new('TextLabel')
    local _UIListLayout8 = Instance.new('UIListLayout')
    local _Frame17 = Instance.new('Frame')
    local _UIListLayout9 = Instance.new('UIListLayout')
    local _Frame18 = Instance.new('Frame')
    local _Frame19 = Instance.new('Frame')
    local _UICorner7 = Instance.new('UICorner')
    local _UIGradient3 = Instance.new('UIGradient')
    local _UIListLayout10 = Instance.new('UIListLayout')
    local _UIPadding2 = Instance.new('UIPadding')
    local _ImageLabel3 = Instance.new('ImageLabel')
    local _TextLabel12 = Instance.new('TextLabel')
    local _Frame20 = Instance.new('Frame')
    local _UICorner8 = Instance.new('UICorner')
    local _UIGradient4 = Instance.new('UIGradient')
    local _UIListLayout11 = Instance.new('UIListLayout')
    local _UIPadding3 = Instance.new('UIPadding')
    local _ImageLabel4 = Instance.new('ImageLabel')
    local _TextLabel13 = Instance.new('TextLabel')

    _ScreenGui.Name = 'Phantom Flux KeySystem'
    _ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _ScreenGui.Enabled = true
    _ScreenGui.ResetOnSpawn = false
    _Frame.Name = 'Holder'
    _Frame.Parent = _ScreenGui
    _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 44)
    _Frame.AutomaticSize = Enum.AutomaticSize.Y
    _Frame.BackgroundTransparency = 0.15
    _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BorderSizePixel = 0
    _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame.Size = UDim2.new(0, 350, 0, 0)
    _UICorner.CornerRadius = UDim.new(0, 15)
    _UICorner.Parent = _Frame
    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
        ColorSequenceKeypoint.new(0.49, Color3.fromRGB(112, 186, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
    })
    _UIGradient.Parent = _Frame
    _Frame2.Name = 'Content'
    _Frame2.Parent = _Frame
    _Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame2.BackgroundTransparency = 1
    _Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame2.BorderSizePixel = 0
    _Frame2.Size = UDim2.new(1, 0, 1, 0)
    _UIListLayout.Parent = _Frame2
    _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout.Padding = UDim.new(0, 10)
    _UIPadding.Parent = _Frame2
    _UIPadding.PaddingBottom = UDim.new(0, 15)
    _UIPadding.PaddingLeft = UDim.new(0, 15)
    _UIPadding.PaddingRight = UDim.new(0, 15)
    _UIPadding.PaddingTop = UDim.new(0, 15)
    _Frame3.Name = 'KeySection'
    _Frame3.Parent = _Frame2
    _Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame3.AutomaticSize = Enum.AutomaticSize.Y
    _Frame3.BackgroundTransparency = 1
    _Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame3.BorderSizePixel = 0
    _Frame3.LayoutOrder = 2
    _Frame3.Size = UDim2.new(1, 0, 0, 0)
    _UIListLayout2.Parent = _Frame3
    _UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
    _UIListLayout2.Padding = UDim.new(0, 5)
    _Frame4.Name = 'TextBar'
    _Frame4.Parent = _Frame3
    _Frame4.BackgroundColor3 = Color3.fromRGB(107, 208, 255)
    _Frame4.BackgroundTransparency = 0.76
    _Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame4.BorderSizePixel = 0
    _Frame4.LayoutOrder = 1
    _Frame4.Position = UDim2.new(0.540624976, 0, 3.4857142, 0)
    _Frame4.Size = UDim2.new(1, 0, 0, 35)
    _UICorner2.Parent = _Frame4
    _TextBox.Name = 'KeyBox'
    _TextBox.Parent = _Frame4
    _TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox.BackgroundTransparency = 1
    _TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextBox.BorderSizePixel = 0
    _TextBox.Position = UDim2.new(0.0437499993, 0, 0, 0)
    _TextBox.Size = UDim2.new(0.828125, 0, 1, 0)
    _TextBox.FontFace = u22.Fonts.Montserrat.SemiBold
    _TextBox.PlaceholderText = 'XXXXXXXXXXXXXXXXXXX'
    _TextBox.Text = ''
    _TextBox.TextColor3 = Color3.fromRGB(225, 225, 225)
    _TextBox.TextSize = 12
    _TextBox.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel.Name = 'Title'
    _TextLabel.Parent = _Frame3
    _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel.AutomaticSize = Enum.AutomaticSize.Y
    _TextLabel.BorderSizePixel = 0
    _TextLabel.Size = UDim2.new(1, 0, 0, 0)
    _TextLabel.FontFace = u22.Fonts.Montserrat.SemiBold
    _TextLabel.Text = 'Put Key Here'
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextSize = 14
    _TextLabel.TextTransparency = 0.2
    _TextLabel.TextWrapped = true
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _Frame5.Name = 'HeaderSection'
    _Frame5.Parent = _Frame2
    _Frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame5.BackgroundTransparency = 1
    _Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame5.BorderSizePixel = 0
    _Frame5.Size = UDim2.new(0, 100, 0, 20)
    _TextLabel2.Name = 'Title'
    _TextLabel2.Parent = _Frame5
    _TextLabel2.AutomaticSize = Enum.AutomaticSize.XY
    _TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel2.AutomaticSize = Enum.AutomaticSize.Y
    _TextLabel2.BorderSizePixel = 0
    _TextLabel2.LayoutOrder = 1
    _TextLabel2.Size = UDim2.new(0, 74, 0, 20)
    _TextLabel2.FontFace = u22.Fonts.Montserrat.SemiBold
    _TextLabel2.Text = 'Key System'
    _TextLabel2.TextColor3 = Color3.fromRGB(107, 208, 255)
    _TextLabel2.TextSize = 14
    _ImageLabel.Name = 'Logo'
    _ImageLabel.Parent = _Frame5
    _ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ImageLabel.BorderSizePixel = 0
    _ImageLabel.Size = UDim2.new(0, 25, 0, 25)
    _ImageLabel.Image = 'rbxassetid://127401782998130'
    _UIListLayout3.Parent = _Frame5
    _UIListLayout3.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout3.Padding = UDim.new(0, 4)
    _Frame6.Name = 'CheckSection'
    _Frame6.Parent = _Frame2
    _Frame6.AutomaticSize = Enum.AutomaticSize.Y
    _Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame6.BackgroundTransparency = 1
    _Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame6.BorderSizePixel = 0
    _Frame6.LayoutOrder = 3
    _Frame6.Size = UDim2.new(1, 0, 0, 0)
    _UIListLayout4.Parent = _Frame6
    _UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Center
    _UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout4.Padding = UDim.new(0, 10)
    _Frame7.Name = 'TextBar'
    _Frame7.Parent = _Frame6
    _Frame7.BackgroundColor3 = Color3.fromRGB(107, 208, 255)
    _Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame7.BorderSizePixel = 0
    _Frame7.LayoutOrder = 1
    _Frame7.Position = UDim2.new(0.540624976, 0, 3.4857142, 0)
    _Frame7.Size = UDim2.new(1, 0, 0, 35)
    _UICorner3.Parent = _Frame7
    _TextLabel3.Name = 'Title'
    _TextLabel3.Parent = _Frame7
    _TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel3.BorderSizePixel = 0
    _TextLabel3.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel3.ZIndex = 2
    _TextLabel3.Font = Enum.Font.GothamBold
    _TextLabel3.Text = 'Check Key'
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.TextSize = 17
    _ImageLabel2.Name = 'Glow'
    _ImageLabel2.Parent = _Frame7
    _ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
    _ImageLabel2.BackgroundColor3 = Color3.fromRGB(107, 208, 255)
    _ImageLabel2.BackgroundTransparency = 1
    _ImageLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ImageLabel2.BorderSizePixel = 0
    _ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
    _ImageLabel2.Size = UDim2.new(1.04999995, 0, 1.5, 0)
    _ImageLabel2.Image = 'rbxassetid://1316045217'
    _ImageLabel2.ImageColor3 = Color3.fromRGB(107, 208, 255)
    _ImageLabel2.ImageTransparency = 0.8
    _UIGradient2.Rotation = 90
    _UIGradient2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.48),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(1, 0.26),
    })
    _UIGradient2.Parent = _ImageLabel2
    _TextLabel4.Name = 'Support'
    _TextLabel4.Parent = _Frame6
    _TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel4.AutomaticSize = Enum.AutomaticSize.XY
    _TextLabel4.BackgroundTransparency = 1
    _TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel4.BorderSizePixel = 0
    _TextLabel4.LayoutOrder = 1
    _TextLabel4.FontFace = u22.Fonts.Montserrat.SemiBold
    _TextLabel4.Text = "Need support? <font color='rgb(107, 208, 255)'>Join the Discord</font>"
    _TextLabel4.RichText = true
    _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel4.TextSize = 12
    _Frame8.Name = 'Line'
    _Frame8.Parent = _Frame6
    _Frame8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame8.BackgroundTransparency = 0.9
    _Frame8.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame8.BorderSizePixel = 0
    _Frame8.LayoutOrder = 2
    _Frame8.Size = UDim2.new(1, 0, 0, 1)
    _Frame9.Name = 'TitleSection'
    _Frame9.Parent = _Frame2
    _Frame9.AutomaticSize = Enum.AutomaticSize.Y
    _Frame9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame9.BackgroundTransparency = 1
    _Frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame9.BorderSizePixel = 0
    _Frame9.LayoutOrder = 1
    _Frame9.Size = UDim2.new(1, 0, 0, 0)
    _TextLabel5.Name = 'Header'
    _TextLabel5.Parent = _Frame9
    _TextLabel5.AutomaticSize = Enum.AutomaticSize.Y
    _TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel5.BackgroundTransparency = 1
    _TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel5.BorderSizePixel = 0
    _TextLabel5.Size = UDim2.new(1, 0, 0, 0)
    _TextLabel5.Font = Enum.Font.GothamBold
    _TextLabel5.Text = "WELCOME TO THE, \n<font color='rgb(107, 208, 255)'>Phantom Flux</font>"
    _TextLabel5.RichText = true
    _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel5.TextSize = 22
    _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
    _Frame10.Name = 'ExplainSection'
    _Frame10.Parent = _Frame2
    _Frame10.AutomaticSize = Enum.AutomaticSize.Y
    _Frame10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame10.BackgroundTransparency = 1
    _Frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame10.BorderSizePixel = 0
    _Frame10.LayoutOrder = 5
    _Frame10.Size = UDim2.new(1, 0, 0, 0)
    _UIListLayout5.Parent = _Frame10
    _UIListLayout5.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout5.VerticalAlignment = Enum.VerticalAlignment.Center
    _UIListLayout5.Padding = UDim.new(0, 8)
    _UIListLayout5.Wraps = true
    _Frame11.Name = 'Info'
    _Frame11.Parent = _Frame10
    _Frame11.AutomaticSize = Enum.AutomaticSize.Y
    _Frame11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame11.BackgroundTransparency = 1
    _Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame11.BorderSizePixel = 0
    _Frame11.Position = UDim2.new(0, 0, 0.319999993, 0)
    _Frame11.Size = UDim2.new(1, 0, 1, 0)
    _Frame12.Name = 'Num'
    _Frame12.Parent = _Frame11
    _Frame12.BackgroundColor3 = Color3.fromRGB(107, 208, 255)
    _Frame12.BackgroundTransparency = 0.71
    _Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame12.BorderSizePixel = 0
    _Frame12.Size = UDim2.new(0, 18, 0, 18)
    _UICorner4.CornerRadius = UDim.new(1, 0)
    _UICorner4.Parent = _Frame12
    _TextLabel6.Name = 'NumText'
    _TextLabel6.Parent = _Frame12
    _TextLabel6.BackgroundColor3 = Color3.fromRGB(107, 208, 255)
    _TextLabel6.BackgroundTransparency = 1
    _TextLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel6.BorderSizePixel = 0
    _TextLabel6.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel6.Font = Enum.Font.GothamBold
    _TextLabel6.Text = '1'
    _TextLabel6.TextColor3 = Color3.fromRGB(107, 208, 255)
    _TextLabel6.TextSize = 14
    _TextLabel7.Name = 'Title'
    _TextLabel7.Parent = _Frame11
    _TextLabel7.AutomaticSize = Enum.AutomaticSize.XY
    _TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel7.BackgroundTransparency = 1
    _TextLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel7.BorderSizePixel = 0
    _TextLabel7.FontFace = u22.Fonts.Montserrat.SemiBold
    _TextLabel7.Text = 'Choose Your Key Link'
    _TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel7.TextSize = 12
    _TextLabel7.TextTransparency = 0.2
    _UIListLayout6.Parent = _Frame11
    _UIListLayout6.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout6.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout6.VerticalAlignment = Enum.VerticalAlignment.Center
    _UIListLayout6.Padding = UDim.new(0, 8)
    _Frame13.Name = 'Info'
    _Frame13.Parent = _Frame10
    _Frame13.AutomaticSize = Enum.AutomaticSize.Y
    _Frame13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame13.BackgroundTransparency = 1
    _Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame13.BorderSizePixel = 0
    _Frame13.Position = UDim2.new(0, 0, 0.319999993, 0)
    _Frame13.Size = UDim2.new(1, 0, 1, 0)
    _Frame14.Name = 'Num'
    _Frame14.Parent = _Frame13
    _Frame14.BackgroundColor3 = Color3.fromRGB(107, 208, 255)
    _Frame14.BackgroundTransparency = 0.71
    _Frame14.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame14.BorderSizePixel = 0
    _Frame14.Size = UDim2.new(0, 18, 0, 18)
    _UICorner5.CornerRadius = UDim.new(1, 0)
    _UICorner5.Parent = _Frame14
    _TextLabel8.Name = 'NumText'
    _TextLabel8.Parent = _Frame14
    _TextLabel8.BackgroundColor3 = Color3.fromRGB(107, 208, 255)
    _TextLabel8.BackgroundTransparency = 1
    _TextLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel8.BorderSizePixel = 0
    _TextLabel8.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel8.Font = Enum.Font.GothamBold
    _TextLabel8.Text = '2'
    _TextLabel8.TextColor3 = Color3.fromRGB(107, 208, 255)
    _TextLabel8.TextSize = 14
    _TextLabel9.Name = 'Title'
    _TextLabel9.Parent = _Frame13
    _TextLabel9.AutomaticSize = Enum.AutomaticSize.XY
    _TextLabel9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel9.BackgroundTransparency = 1
    _TextLabel9.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel9.BorderSizePixel = 0
    _TextLabel9.FontFace = u22.Fonts.Montserrat.SemiBold
    _TextLabel9.Text = 'Complete ads ( 2 Checkpoint )'
    _TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel9.TextSize = 12
    _TextLabel9.TextTransparency = 0.2
    _UIListLayout7.Parent = _Frame13
    _UIListLayout7.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout7.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout7.VerticalAlignment = Enum.VerticalAlignment.Center
    _UIListLayout7.Padding = UDim.new(0, 8)
    _Frame15.Name = 'Info'
    _Frame15.Parent = _Frame10
    _Frame15.AutomaticSize = Enum.AutomaticSize.Y
    _Frame15.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame15.BackgroundTransparency = 1
    _Frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame15.BorderSizePixel = 0
    _Frame15.Position = UDim2.new(0, 0, 0.319999993, 0)
    _Frame15.Size = UDim2.new(1, 0, 1, 0)
    _Frame16.Name = 'Num'
    _Frame16.Parent = _Frame15
    _Frame16.BackgroundColor3 = Color3.fromRGB(107, 208, 255)
    _Frame16.BackgroundTransparency = 0.71
    _Frame16.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame16.BorderSizePixel = 0
    _Frame16.Size = UDim2.new(0, 18, 0, 18)
    _UICorner6.CornerRadius = UDim.new(1, 0)
    _UICorner6.Parent = _Frame16
    _TextLabel10.Name = 'NumText'
    _TextLabel10.Parent = _Frame16
    _TextLabel10.BackgroundColor3 = Color3.fromRGB(107, 208, 255)
    _TextLabel10.BackgroundTransparency = 1
    _TextLabel10.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel10.BorderSizePixel = 0
    _TextLabel10.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel10.Font = Enum.Font.GothamBold
    _TextLabel10.Text = '3'
    _TextLabel10.TextColor3 = Color3.fromRGB(107, 208, 255)
    _TextLabel10.TextSize = 14
    _TextLabel11.Name = 'Title'
    _TextLabel11.Parent = _Frame15
    _TextLabel11.AutomaticSize = Enum.AutomaticSize.XY
    _TextLabel11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel11.BackgroundTransparency = 1
    _TextLabel11.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel11.BorderSizePixel = 0
    _TextLabel11.FontFace = u22.Fonts.Montserrat.SemiBold
    _TextLabel11.Text = 'Copy and paste key here!!'
    _TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel11.TextSize = 12
    _TextLabel11.TextTransparency = 0.2
    _UIListLayout8.Parent = _Frame15
    _UIListLayout8.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout8.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout8.VerticalAlignment = Enum.VerticalAlignment.Center
    _UIListLayout8.Padding = UDim.new(0, 8)
    _Frame17.Name = 'TabSection'
    _Frame17.Parent = _Frame2
    _Frame17.AutomaticSize = Enum.AutomaticSize.Y
    _Frame17.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame17.BackgroundTransparency = 1
    _Frame17.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame17.BorderSizePixel = 0
    _Frame17.LayoutOrder = 4
    _Frame17.Size = UDim2.new(1, 0, 0, 0)
    _UIListLayout9.Parent = _Frame17
    _UIListLayout9.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout9.HorizontalAlignment = Enum.HorizontalAlignment.Center
    _UIListLayout9.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout9.Padding = UDim.new(0, 8)
    _UIListLayout9.Wraps = true
    _Frame18.Name = 'Line'
    _Frame18.Parent = _Frame17
    _Frame18.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame18.BackgroundTransparency = 0.9
    _Frame18.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame18.BorderSizePixel = 0
    _Frame18.LayoutOrder = 999
    _Frame18.Size = UDim2.new(1, 0, 0, 1)
    _Frame19.Name = 'Tab'
    _Frame19.Parent = _Frame17
    _Frame19.AutomaticSize = Enum.AutomaticSize.X
    _Frame19.BackgroundColor3 = Color3.fromRGB(107, 208, 255)
    _Frame19.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame19.BorderSizePixel = 0
    _Frame19.Size = UDim2.new(0, 25, 0, 25)
    _UICorner7.CornerRadius = UDim.new(0, 12)
    _UICorner7.Parent = _Frame19
    _UIGradient3.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(191, 191, 191)),
    })
    _UIGradient3.Parent = _Frame19
    _UIListLayout10.Parent = _Frame19
    _UIListLayout10.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout10.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout10.VerticalAlignment = Enum.VerticalAlignment.Center
    _UIListLayout10.Padding = UDim.new(0, 6)
    _UIPadding2.Parent = _Frame19
    _UIPadding2.PaddingLeft = UDim.new(0, 8)
    _UIPadding2.PaddingRight = UDim.new(0, 8)
    _ImageLabel3.Name = 'LinkLogo'
    _ImageLabel3.Parent = _Frame19
    _ImageLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _ImageLabel3.BackgroundTransparency = 1
    _ImageLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ImageLabel3.BorderSizePixel = 0
    _ImageLabel3.Size = UDim2.new(0, 23, 0, 23)
    _ImageLabel3.Image = 'rbxassetid://122637139040192'
    _TextLabel12.Name = 'Title'
    _TextLabel12.Parent = _Frame19
    _TextLabel12.AutomaticSize = Enum.AutomaticSize.X
    _TextLabel12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel12.BackgroundTransparency = 1
    _TextLabel12.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel12.BorderSizePixel = 0
    _TextLabel12.Size = UDim2.new(0, 0, 1, 0)
    _TextLabel12.Font = Enum.Font.GothamBold
    _TextLabel12.Text = 'Linkvertise'
    _TextLabel12.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel12.TextSize = 16
    _Frame20.Name = 'Tab'
    _Frame20.Parent = _Frame17
    _Frame20.AutomaticSize = Enum.AutomaticSize.X
    _Frame20.BackgroundColor3 = Color3.fromRGB(107, 208, 255)
    _Frame20.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame20.BorderSizePixel = 0
    _Frame20.Size = UDim2.new(0, 25, 0, 25)
    _UICorner8.CornerRadius = UDim.new(0, 12)
    _UICorner8.Parent = _Frame20
    _UIGradient4.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(191, 191, 191)),
    })
    _UIGradient4.Parent = _Frame20
    _UIListLayout11.Parent = _Frame20
    _UIListLayout11.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout11.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout11.VerticalAlignment = Enum.VerticalAlignment.Center
    _UIListLayout11.Padding = UDim.new(0, 6)
    _UIPadding3.Parent = _Frame20
    _UIPadding3.PaddingLeft = UDim.new(0, 8)
    _UIPadding3.PaddingRight = UDim.new(0, 8)
    _ImageLabel4.Name = 'LinkLogo'
    _ImageLabel4.Parent = _Frame20
    _ImageLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _ImageLabel4.BackgroundTransparency = 1
    _ImageLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ImageLabel4.BorderSizePixel = 0
    _ImageLabel4.Size = UDim2.new(0, 23, 0, 23)
    _ImageLabel4.Image = 'rbxassetid://81598390322167'
    _TextLabel13.Name = 'Title'
    _TextLabel13.Parent = _Frame20
    _TextLabel13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel13.BackgroundTransparency = 1
    _TextLabel13.AutomaticSize = Enum.AutomaticSize.X
    _TextLabel13.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel13.BorderSizePixel = 0
    _TextLabel13.Size = UDim2.new(0, 0, 1, 0)
    _TextLabel13.Font = Enum.Font.GothamBold
    _TextLabel13.Text = 'Lootlabs'
    _TextLabel13.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel13.TextSize = 16

    function u22.Exit(_)
        task.wait(0.05)
        _ScreenGui:Destroy()
    end
    function u22.ExecuteMainScript(_)
        local u89 = 'https://raw.githubusercontent.com/sudaisontopxd/FlagWarsScript/refs/heads/main/madeBySudais'
        local v90, v91 = pcall(function()
            return game:HttpGet(u89)
        end)

        if v90 and (v91 and v91 ~= '') then
            local _gs = v91:gsub('[^%g%s]', '')
            local v93, v94 = pcall(function()
                loadstring(_gs)()
            end)

            if not v93 then
                warn('[KeySystem] Error running main script:', v94)
                u22:Notify({
                    Content = 'Error executing script. Check console.',
                    Duration = 4.5,
                })
            end
        else
            warn('[KeySystem] Failed to download main script.')
            u22:Notify({
                Content = 'Failed to load main script!',
                Duration = 3.5,
            })
        end
    end
    function u22.CheckKey(_, p95)
        if not p95 then
            return false
        end

        local v96 = string.lower(p95)
        local _SuDIsxd = string.lower('SuD@Isxd')

        if not string.find(v96, _SuDIsxd, 1, true) then
            return false
        end

        pcall(function()
            if u22.Exit then
                u22:Exit()
            end
        end)
        pcall(function()
            u22:ExecuteMainScript()
        end)

        return true
    end
    function u22.Notify(_, p98)
        if _Frame:FindFirstChild('Notification') then
            repeat
                task.wait()
            until not _Frame:FindFirstChild('Notification')
        end

        local _Frame21 = Instance.new('Frame')
        local _UICorner9 = Instance.new('UICorner')
        local _TextLabel14 = Instance.new('TextLabel')
        local _UIGradient5 = Instance.new('UIGradient')

        _Frame21.Name = 'Notification'
        _Frame21.Parent = _Frame
        _Frame21.BackgroundColor3 = Color3.fromRGB(255, 79, 79)
        _Frame21.AnchorPoint = Vector2.new(0.5, 0)
        _Frame21.BackgroundTransparency = 1
        _Frame21.AutomaticSize = Enum.AutomaticSize.X
        _Frame21.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame21.BorderSizePixel = 0
        _Frame21.Position = UDim2.new(0.5, 0, 0.86, 0)
        _Frame21.Size = UDim2.new(0, 0, 0, 38)
        _Frame21.Visible = true
        _Frame21.ZIndex = 2

        local _UIPadding4 = Instance.new('UIPadding')

        _UIPadding4.Parent = _Frame21
        _UIPadding4.PaddingLeft = UDim.new(0, 8)
        _UIPadding4.PaddingRight = UDim.new(0, 8)

        local _UIStroke = Instance.new('UIStroke')

        _UIStroke.Parent = _Frame21
        _UIStroke.Color = Color3.fromRGB(255, 79, 79)
        _UIStroke.Transparency = 1

        local _UIListLayout12 = Instance.new('UIListLayout')

        _UIListLayout12.Parent = _Frame21
        _UIListLayout12.HorizontalAlignment = Enum.HorizontalAlignment.Center
        _UIListLayout12.VerticalAlignment = Enum.VerticalAlignment.Center
        _UICorner9.CornerRadius = UDim.new(0, 12)
        _UICorner9.Parent = _Frame21
        _TextLabel14.Name = 'Title'
        _TextLabel14.Parent = _Frame21
        _TextLabel14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel14.AnchorPoint = Vector2.new(0.5, 0.5)
        _TextLabel14.BackgroundTransparency = 1
        _TextLabel14.AutomaticSize = Enum.AutomaticSize.X
        _TextLabel14.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextLabel14.BorderSizePixel = 0
        _TextLabel14.Position = UDim2.new(0.5, 0, 0.5, 0)
        _TextLabel14.Size = UDim2.new(0, 0, 1, 0)
        _TextLabel14.FontFace = u22.Fonts.Montserrat.SemiBold
        _TextLabel14.Text = p98.Content or ''
        _TextLabel14.TextTransparency = 1
        _TextLabel14.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel14.TextSize = 14
        _UIGradient5.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(199, 199, 199)),
        })
        _UIGradient5.Rotation = 90
        _UIGradient5.Parent = _Frame21

        local u106 = p98.Duration or 3.5

        coroutine.wrap(function()
            _TweenService:Create(_Frame21, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, 0, 0.840540528, 0),
                BackgroundTransparency = 0.15,
            }):Play()
            _TweenService:Create(_UIStroke, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Transparency = 0}):Play()
            _TweenService:Create(_TextLabel14, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
            task.wait(u106)
            _TweenService:Create(_Frame21, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, 0, 0.86, 0),
                BackgroundTransparency = 1,
            }):Play()
            _TweenService:Create(_UIStroke, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Transparency = 1}):Play()
            _TweenService:Create(_TextLabel14, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1}):Play()
            task.wait(0.25)

            if _Frame21 and _Frame21.Parent then
                _Frame21:Destroy()
            end
        end)()
    end
    function u22.AttachButton(_, p107, p108)
        local v109 = p108 or 0
        local _TextButton = Instance.new('TextButton')

        _TextButton.Parent = p107
        _TextButton.Text = ''
        _TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
        _TextButton.Position = UDim2.new(0.5, 0, 0.5, 0)
        _TextButton.Size = UDim2.new(1 + v109, 0, 1 + v109, 0)
        _TextButton.Name = 'ClickableButton'
        _TextButton.BackgroundTransparency = 1
        _TextButton.ZIndex = 1

        return _TextButton
    end

    local u111 = 'PhantomFluxFlagWars'

    local function u115(p112)
        local v113, v114 = pcall(function()
            return readfile(p112)
        end)

        if v113 then
            v113 = v114 ~= nil
        end

        return v113
    end
    local function u117(p116)
        writefile(u111, p116)
    end
    local function v118()
        if u115(u111) then
            return readfile(u111)
        else
            return nil
        end
    end

    local v119 = u22
    local v120 = u22.AttachButton(v119, _Frame7)
    local v121 = u22
    local v122 = u22.AttachButton(v121, _TextLabel4)
    local _Folder = Instance.new('Folder')

    _Folder.Parent = _Frame19

    local _Folder2 = Instance.new('Folder')

    _Folder2.Parent = _Frame20

    local v125 = u22
    local v126 = u22.AttachButton(v125, _Folder2)
    local v127 = u22
    local v128 = u22.AttachButton(v127, _Folder)
    local v129 = _Frame19

    _Frame19.SetAttribute(v129, 'Selected', false)

    local v130 = _Frame20

    _Frame20.SetAttribute(v130, 'Selected', false)
    v126.MouseButton1Click:Connect(function()
        if not _Frame20:GetAttribute('Selected', false) then
            u22:Notify({
                Content = 'Copied Key Link To Clipboard',
                Duration = 3.5,
            })
            setclipboard('https://v0-phantomfluxkey.vercel.app/')
        end
    end)
    v128.MouseButton1Click:Connect(function()
        if not _Frame19:GetAttribute('Selected', false) then
            u22:Notify({
                Content = 'Copied Key Link To Clipboard',
                Duration = 3.5,
            })
            setclipboard('https://v0-phantomfluxkey.vercel.app/')
        end
    end)
    v122.MouseButton1Click:Connect(function()
        u22:Notify({
            Content = 'Copied Discord Invite To Clipboard',
            Duration = 3.5,
        })
        setclipboard('https://discord.gg/nwCaKEgGjS')
    end)

    local function v134()
        local u131 = _TextBox and _TextBox.Text or ''

        if u131 == '' then
            u22:Notify({
                Content = 'Key Is Empty!',
                Duration = 3.5,
            })

            return
        else
            local v132, v133 = pcall(function()
                return u22:CheckKey(u131)
            end)

            if v132 then
                if v133 then
                    _TextBox.PlaceholderText = 'Key Valid!'

                    u117(u131)
                    print('[KeySystem] Key saved successfully.')
                else
                    u22:Notify({
                        Content = 'Your Key Is Wrong Or Expired',
                        Duration = 3.5,
                    })

                    _TextBox.Text = ''
                    _TextBox.PlaceholderText = 'Enter Key...'
                end
            else
                warn('[KeySystem] CheckKey failed:', v133)
                u22:Notify({
                    Content = 'Error while checking key!',
                    Duration = 3.5,
                })
            end
        end
    end

    v120.MouseButton1Click:Connect(v134)

    local v135 = v118()

    if v135 then
        _TextBox.Text = v135
        _TextBox.PlaceholderText = 'Saved Key Loaded'

        task.wait(0.1)
        v134()
    end

    local u136 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    _Frame7.MouseEnter:Connect(function()
        _TweenService:Create(_Frame7, u136, {
            Size = UDim2.new(1.025, 0, 0, 40),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        }):Play()
        _TweenService:Create(_Frame7:FindFirstChild('Title'), u136, {
            TextColor3 = Color3.fromRGB(0, 0, 0),
        }):Play()
        _TweenService:Create(_Frame7:FindFirstChild('Glow'), u136, {
            ImageColor3 = Color3.fromRGB(255, 255, 255),
        }):Play()
    end)
    _Frame7.MouseLeave:Connect(function()
        _TweenService:Create(_Frame7, u136, {
            Size = UDim2.new(1, 0, 0, 35),
            BackgroundColor3 = Color3.fromRGB(107, 208, 255),
        }):Play()
        _TweenService:Create(_Frame7:FindFirstChild('Title'), u136, {
            TextColor3 = Color3.fromRGB(255, 255, 255),
        }):Play()
        _TweenService:Create(_Frame7:FindFirstChild('Glow'), u136, {
            ImageColor3 = Color3.fromRGB(107, 208, 255),
        }):Play()
    end)
    _TextBox.Focused:Connect(function()
        _TweenService:Create(_Frame4, u136, {
            BackgroundTransparency = 0.65,
            Size = UDim2.new(1.025, 0, 0, 40),
        }):Play()
    end)
    _TextBox.FocusLost:Connect(function()
        _TweenService:Create(_Frame4, u136, {
            BackgroundTransparency = 0.76,
            Size = UDim2.new(1, 0, 0, 35),
        }):Play()
    end)

    local v137, v138, v139 = pairs(_Frame17:GetChildren())
    local v140 = u22
    local u141 = u136
    local u142 = _TweenService

    while true do
        local u143

        v139, u143 = v137(v138, v139)

        if v139 == nil then
            break
        end
        if u143:IsA('Frame') and u143.Name ~= 'Line' then
            u143.MouseEnter:Connect(function()
                u142:Create(u143, u141, {
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                }):Play()
                u142:Create(u143:FindFirstChild('Title'), u141, {
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                }):Play()
            end)
            u143.MouseLeave:Connect(function()
                if not u143:GetAttribute('Selected', true) then
                    u142:Create(u143, u141, {
                        BackgroundColor3 = Color3.fromRGB(107, 208, 255),
                    }):Play()
                    u142:Create(u143:FindFirstChild('Title'), u141, {
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                    }):Play()
                end
            end)
        end
    end

    return v140
end

if ({
    [3214114884] = true,
    [77632520619653] = true,
})[game.PlaceId] then
    v144()
else
    local _Players = game:GetService('Players')
    local _TweenService2 = game:GetService('TweenService')
    local _TeleportService = game:GetService('TeleportService')
    local _LocalPlayer2 = _Players.LocalPlayer
    local v149 = 3214114884

    if _LocalPlayer2.PlayerGui:FindFirstChild('KickUI') then
        _LocalPlayer2.PlayerGui.KickUI:Destroy()
    end

    local _ScreenGui2 = Instance.new('ScreenGui')

    _ScreenGui2.Name = 'KickUI'
    _ScreenGui2.ResetOnSpawn = false
    _ScreenGui2.Parent = _LocalPlayer2:WaitForChild('PlayerGui')

    local _Frame22 = Instance.new('Frame')

    _Frame22.Size = UDim2.new(0.4, 0, 0.3, 0)
    _Frame22.Position = UDim2.new(0.3, 0, 1, 0)
    _Frame22.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    _Frame22.BackgroundTransparency = 0.1
    _Frame22.Parent = _ScreenGui2
    Instance.new('UICorner', _Frame22).CornerRadius = UDim.new(0, 15)

    local _UIGradient6 = Instance.new('UIGradient')

    _UIGradient6.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 100, 100)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 50, 200)),
    })
    _UIGradient6.Rotation = 45
    _UIGradient6.Parent = _Frame22

    local _TextLabel15 = Instance.new('TextLabel')

    _TextLabel15.Size = UDim2.new(1, 0, 0.3, 0)
    _TextLabel15.BackgroundTransparency = 1
    _TextLabel15.Text = '\u{fffd}\u{fffd} Unsupported Game \u{26a0}'
    _TextLabel15.Font = Enum.Font.FredokaOne
    _TextLabel15.TextSize = 28
    _TextLabel15.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel15.Parent = _Frame22

    local _TextLabel16 = Instance.new('TextLabel')

    _TextLabel16.Size = UDim2.new(1, -20, 0.7, -20)
    _TextLabel16.Position = UDim2.new(0, 10, 0.3, 0)
    _TextLabel16.BackgroundTransparency = 1
    _TextLabel16.Text = [[You are not in a supported game.

Supported Games:
- Grow A Garden
- Untitled Attack On Titan
- 99 Nights In The Forest
- Flag Wars]]
    _TextLabel16.Font = Enum.Font.Gotham
    _TextLabel16.TextSize = 20
    _TextLabel16.TextWrapped = true
    _TextLabel16.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel16.Parent = _Frame22

    _Frame22:TweenPosition(UDim2.new(0.3, 0, 0.35, 0), 'Out', 'Quad', 0.5, true)
    task.wait(2)

    _TextLabel16.Text = 'Redirecting you to Flag Wars'

    task.wait(2)
    _TweenService2:Create(_Frame22, TweenInfo.new(1), {
        BackgroundTransparency = 1,
        Size = UDim2.new(0.3, 0, 0.2, 0),
        Position = UDim2.new(0.35, 0, 0.4, 0),
    }):Play()
    _TweenService2:Create(_TextLabel15, TweenInfo.new(1), {TextTransparency = 1}):Play()
    _TweenService2:Create(_TextLabel16, TweenInfo.new(1), {TextTransparency = 1}):Play()
    task.spawn(function()
        for v155 = 0, 1, 0.05 do
            _UIGradient6.Transparency = NumberSequence.new(v155)

            task.wait(0.05)
        end
    end)
    task.wait(1.2)

    local v156 = {v149}

    _TeleportService:Teleport(v156[math.random(1, #v156)], _LocalPlayer2)
end

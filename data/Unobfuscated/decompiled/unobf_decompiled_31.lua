
local u1 = {}
local u2 = gethui() or game:GetService('CoreGui')
local u3, _ = identifyexecutor()
local v4 = loadstring(game:HttpGet('https://raw.githubusercontent.com/raelhubfunctions/Rael-Hub-functions/refs/heads/main/Rael%20Translation%20API/script.lua'))()
local u5 = loadstring(game:HttpGet('https://raw.githubusercontent.com/raelhubfunctions/Rael-Hub-functions/refs/heads/main/Rael%20notification%20system/script.lua'))().new()
local _Thankyouforusingraelhub = v4.Tradutor('Thank you for using rael hub')
local _Thisscriptdoesnothaveexecutorsupport = v4.Tradutor('This script does not have executor support')

function u1.RunInterface(p8)
    local v9, u10, u11

    if p8 then
        if type(p8) ~= 'table' then
            return warn('[Erro] Coloque uma tabela')
        end

        v9 = p8.TextThanks or _Thankyouforusingraelhub
        u10 = p8.SoundID and ('rbxassetid://' .. p8.SoundID or 'rbxassetid://6114974207') or 'rbxassetid://6114974207'
        u11 = p8.Executors or {}
    else
        v9 = _Thankyouforusingraelhub
        u10 = 'rbxassetid://6114974207'
        u11 = {}
    end

    local function u15(p12, p13)
        local _Sound = Instance.new('Sound')

        _Sound.SoundId = p12
        _Sound.Volume = 1
        _Sound.Parent = p13

        _Sound:Play()
    end

    local u16 = {}

    if u2:FindFirstChild('rael hub load') then
        u2:FindFirstChild('rael hub load'):Destroy()
    end

    u16['1'] = Instance.new('ScreenGui', u2)
    u16['1'].Name = 'rael hub load'
    u16['1'].ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    u16['2'] = Instance.new('ImageLabel', u16['1'])
    u16['2'].BorderSizePixel = 0
    u16['2'].BackgroundColor3 = Color3.fromRGB(91, 91, 91)
    u16['2'].AnchorPoint = Vector2.new(0.5, 0.5)
    u16['2'].Image = 'rbxassetid://18665679839'
    u16['2'].Size = UDim2.new(0, 526, 0, 208)
    u16['2'].BorderColor3 = Color3.fromRGB(0, 0, 0)
    u16['2'].BackgroundTransparency = 1
    u16['2'].Name = 'background image'
    u16['2'].Position = UDim2.new(0.49935, 0, 0.5, 0)
    u16['3'] = Instance.new('UIPadding', u16['2'])
    u16['3'].PaddingTop = UDim.new(0, 20)
    u16['3'].PaddingRight = UDim.new(0, 20)
    u16['3'].PaddingLeft = UDim.new(0, 20)
    u16['3'].PaddingBottom = UDim.new(0, 20)
    u16['4'] = Instance.new('Frame', u16['2'])
    u16['4'].Visible = false
    u16['4'].BorderSizePixel = 0
    u16['4'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    u16['4'].AnchorPoint = Vector2.new(0.5, 0.5)
    u16['4'].Size = UDim2.new(1, 0, 1, 0)
    u16['4'].Position = UDim2.new(0.5, 0, 0.5, 0)
    u16['4'].BorderColor3 = Color3.fromRGB(0, 0, 0)
    u16['4'].Name = 'container load'
    u16['4'].BackgroundTransparency = 1
    u16['5'] = Instance.new('Frame', u16['4'])
    u16['5'].BorderSizePixel = 0
    u16['5'].BackgroundColor3 = Color3.fromRGB(59, 59, 59)
    u16['5'].AnchorPoint = Vector2.new(0.5, 0)
    u16['5'].Size = UDim2.new(0.9, 0, 0, 100)
    u16['5'].Position = UDim2.new(0.5, 0, 0.4, 0)
    u16['5'].BorderColor3 = Color3.fromRGB(0, 0, 0)
    u16['5'].Name = 'containerLoad'
    u16['5'].BackgroundTransparency = 1
    u16['6'] = Instance.new('Frame', u16['5'])
    u16['6'].BorderSizePixel = 0
    u16['6'].BackgroundColor3 = Color3.fromRGB(146, 146, 146)
    u16['6'].AnchorPoint = Vector2.new(0.5, 0)
    u16['6'].Size = UDim2.new(0, 324, 0, 10)
    u16['6'].Position = UDim2.new(0.5, 0, 0.54, 0)
    u16['6'].BorderColor3 = Color3.fromRGB(0, 0, 0)
    u16['6'].Name = 'container bar'
    u16['7'] = Instance.new('UICorner', u16['6'])
    u16['7'].Name = 'container coner'
    u16['7'].CornerRadius = UDim.new(0, 10)
    u16['8'] = Instance.new('Frame', u16['6'])
    u16['8'].BorderSizePixel = 0
    u16['8'].BackgroundColor3 = Color3.fromRGB(17, 236, 139)
    u16['8'].Size = UDim2.new(0, 0, 1, 0)
    u16['8'].BorderColor3 = Color3.fromRGB(0, 0, 0)
    u16['8'].Name = 'bar'
    u16['9'] = Instance.new('UICorner', u16['8'])
    u16['9'].Name = 'container coner'
    u16['9'].CornerRadius = UDim.new(0, 10)
    u16.a = Instance.new('TextLabel', u16['5'])
    u16.a.TextWrapped = true
    u16.a.BorderSizePixel = 0
    u16.a.TextSize = 30
    u16.a.TextScaled = false
    u16.a.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    u16.a.FontFace = Font.new('rbxasset://fonts/families/Roboto.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    u16.a.TextColor3 = Color3.fromRGB(17, 236, 139)
    u16.a.BackgroundTransparency = 1
    u16.a.AnchorPoint = Vector2.new(0.5, 0)
    u16.a.Size = UDim2.new(0.6, 0, 0, 40)
    u16.a.BorderColor3 = Color3.fromRGB(0, 0, 0)
    u16.a.Text = 'Checking executor'
    u16.a.Name = 'textinfo'
    u16.a.Position = UDim2.new(0.5, 0, 0, 0)
    u16.b = Instance.new('TextLabel', u16['4'])
    u16.b.TextWrapped = true
    u16.b.BorderSizePixel = 0
    u16.b.TextSize = 14
    u16.b.TextScaled = true
    u16.b.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    u16.b.FontFace = Font.new('rbxasset://fonts/families/Roboto.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    u16.b.TextColor3 = Color3.fromRGB(17, 236, 139)
    u16.b.BackgroundTransparency = 1
    u16.b.AnchorPoint = Vector2.new(0.5, 0)
    u16.b.Size = UDim2.new(0, 200, 0, 43)
    u16.b.BorderColor3 = Color3.fromRGB(0, 0, 0)
    u16.b.Text = 'RAEL HUB'
    u16.b.Name = 'title'
    u16.b.Position = UDim2.new(0.5, 0, 0.08929, 0)
    u16.c = Instance.new('TextLabel', u16['2'])
    u16.c.TextWrapped = true
    u16.c.BorderSizePixel = 0
    u16.c.TextSize = 14
    u16.c.TextScaled = true
    u16.c.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    u16.c.FontFace = Font.new('rbxasset://fonts/families/Roboto.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    u16.c.TextColor3 = Color3.fromRGB(17, 236, 139)
    u16.c.BackgroundTransparency = 1
    u16.c.AnchorPoint = Vector2.new(0.5, 0.5)
    u16.c.Size = UDim2.new(0.8, 0, 0, 43)
    u16.c.BorderColor3 = Color3.fromRGB(0, 0, 0)
    u16.c.Text = v9
    u16.c.Name = 'thank you text'
    u16.c.Position = UDim2.new(0.5, 0, 0.5, 0)
    u16.d = Instance.new('LocalScript', u16['2'])
    u16.d.Name = 'system'

    return (function()
        local _d = u16.d
        local _TweenService = game:GetService('TweenService')
        local _Parent = _d.Parent
        local _thankyoutext = _Parent:WaitForChild('thank you text')
        local _containerload = _Parent:WaitForChild('container load')
        local _title = _containerload:WaitForChild('title')
        local _containerLoad = _containerload:WaitForChild('containerLoad')
        local _textinfo = _containerLoad:WaitForChild('textinfo')
        local _containerbar = _containerLoad:WaitForChild('container bar')
        local _bar = _containerbar:WaitForChild('bar')

        _Parent.ImageTransparency = 1
        _Parent.Size = UDim2.new(0, 300, 0, 150)
        _thankyoutext.TextTransparency = 1

        u15(u10, _Parent)

        local v27 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local v28 = TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        local u29 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local v30 = _TweenService

        _TweenService.Create(v30, _Parent, v27, {ImageTransparency = 0}):Play()

        local v31 = _TweenService

        _TweenService.Create(v31, _Parent, v28, {
            Size = UDim2.new(0, 526, 0, 208),
        }):Play()
        task.wait(0.4)

        local v32 = _TweenService

        _TweenService.Create(v32, _thankyoutext, v27, {TextTransparency = 0}):Play()
        task.wait(2)

        local v33 = _TweenService
        local v34 = _TweenService.Create(v33, _thankyoutext, u29, {TextTransparency = 1})

        v34:Play()
        v34.Completed:Wait()

        _containerload.Visible = true
        _title.TextTransparency = 1
        _textinfo.TextTransparency = 1
        _containerbar.BackgroundTransparency = 1
        _bar.BackgroundTransparency = 1

        local v35 = _TweenService
        local v36 = _TweenService.Create(v35, _title, v27, {TextTransparency = 0})

        v36:Play()
        v36.Completed:Wait()

        local v37 = _TweenService
        local v38 = _TweenService.Create(v37, _textinfo, v27, {TextTransparency = 0})

        v38:Play()
        v38.Completed:Wait()

        local v39 = _TweenService

        _TweenService.Create(v39, _containerbar, v27, {BackgroundTransparency = 0}):Play()

        local v40 = _TweenService

        _TweenService.Create(v40, _bar, v27, {BackgroundTransparency = 0}):Play()

        local v41 = _TweenService

        _TweenService.Create(v41, _bar, u29, {
            Size = UDim2.new(0.2, 0, 1, 0),
        }):Play()
        task.wait(0.5)

        local function u49(p42, p43, p44)
            local _Position = p42.Position
            local v46 = tick()

            while tick() - v46 < p43 do
                local v47 = math.random(-p44, p44)
                local v48 = math.random(-p44, p44)

                p42.Position = _Position + UDim2.new(0, v47, 0, v48)

                wait(0.02)
            end

            p42.Position = _Position
        end

        function u1.setValueBar(p50, p51)
            if p50 and type(p50) == 'table' then
                local v52 = p50.Text or '???'
                local v53 = p50.Color or Color3.fromRGB(17, 236, 139)

                _textinfo.Text = v52
                _textinfo.TextColor3 = v53

                if p51 then
                    local v54 = _TweenService:Create(_bar, u29, {
                        Size = UDim2.new(p51, 0, 0, 10),
                    })

                    v54:Play()
                    v54.Completed:Wait()
                end
            else
                return
            end
        end
        function u1.Destroy()
            u16['1']:Destroy()
        end

        task.wait(1)

        if not table.find(u11, string.lower(u3)) then
            u1.setValueBar({
                Text = u3 .. ' Executor',
            }, 0.5)
            task.wait(0.5)

            getgenv().RaelHubGuiLoad = u16['1']

            return true
        end

        u1.setValueBar({
            Text = u3 .. ' Executor',
            Color = Color3.fromRGB(248, 0, 0),
        }, 0.5)
        task.spawn(function()
            u49(_Parent, 0.5, 5)
        end)
        u5:createNotification(_Thisscriptdoesnothaveexecutorsupport, 5)
        warn('[Rael Hub]' .. _Thisscriptdoesnothaveexecutorsupport)
        task.wait(5)
        u16['1']:Destroy()

        return false
    end)()
end

return u1


function RaelHubLoadScreenGui(p1)
    local _PlayerGui = game.Players.LocalPlayer:WaitForChild('PlayerGui')

    getgenv().RaelHubScreenGuiLoad = Instance.new('ScreenGui')
    getgenv().RaelHubScreenGuiLoad.Parent = _PlayerGui

    local _ImageLabel = Instance.new('ImageLabel')

    _ImageLabel.Size = UDim2.new(0.7, 0, 0.6, 0)
    _ImageLabel.Position = UDim2.new(0.15, 0, 0.2, 0)
    _ImageLabel.Image = 'rbxassetid://18665679839'
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.ScaleType = Enum.ScaleType.Stretch
    _ImageLabel.Parent = getgenv().RaelHubScreenGuiLoad

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(0.6, 0, 0.1, 0)
    _TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    _TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = p1
    _TextLabel.TextColor3 = Color3.fromRGB(210, 10, 46)
    _TextLabel.Font = Enum.Font.ArialBold
    _TextLabel.TextScaled = true
    _TextLabel.TextTransparency = 1
    _TextLabel.Parent = getgenv().RaelHubScreenGuiLoad

    local function v9(p5, p6)
        local v7 = 0.05

        for v8 = 0, 1, v7 / p5 do
            p6.TextTransparency = 1 - v8

            task.wait(v7)
        end
    end
    local function u12(p10)
        local v11 = 0

        while p10.Parent do
            v11 = v11 + 30
            p10.Rotation = v11

            task.wait(0.05)
        end
    end

    local _Sound = Instance.new('Sound')

    _Sound.SoundId = 'rbxassetid://6114974207'
    _Sound.Volume = 1
    _Sound.Parent = getgenv().RaelHubScreenGuiLoad

    _Sound:Play()
    v9(0.5, _TextLabel)
    task.wait(2);
    (function(p14, p15)
        local v16 = 0.05

        for v17 = 0, 1, v16 / p14 do
            p15.TextTransparency = v17

            task.wait(v16)
        end
    end)(0.5, _TextLabel)

    _TextLabel.Text = 'AstroXHub'
    _TextLabel.AnchorPoint = Vector2.new(0, 0)
    _TextLabel.Position = UDim2.new(0.2, 0, 0.35, 0)

    v9(0.5, _TextLabel)

    local _ImageLabel2 = Instance.new('ImageLabel')

    _ImageLabel2.Size = UDim2.new(0.1, 0, 0.1, 0)
    _ImageLabel2.Position = UDim2.new(0.45, 0, 0.5, 0)
    _ImageLabel2.Image = 'rbxassetid://106296997072730'
    _ImageLabel2.BackgroundTransparency = 1
    _ImageLabel2.ScaleType = Enum.ScaleType.Fit
    _ImageLabel2.Parent = getgenv().RaelHubScreenGuiLoad;

    (function(p19, p20)
        local u21 = 0.05
        local u22 = u21 / p19

        task.spawn(function()
            for v23 = 0, 1, u22 do
                p20.ImageTransparency = 1 - v23

                task.wait(u21)
            end
        end)
    end)(0.5, _ImageLabel2)
    spawn(function()
        u12(_ImageLabel2)
    end)
end

RaelHubLoadScreenGui('By, Spdm Team')
task.wait(0.5)
getgenv().RaelHubScreenGuiLoad:Destroy()

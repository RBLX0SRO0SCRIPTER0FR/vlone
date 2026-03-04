
local _ = game.Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui', game.CoreGui)
local _Frame = Instance.new('Frame')

_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
_Frame.Position = UDim2.new(0.4, 0, 0.3, 0)
_Frame.Size = UDim2.new(0, 250, 0, 170)
_Frame.Active = true
_Frame.Draggable = true
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Text = 'Tepek\u{f6}y Farm'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Position = UDim2.new(0.5, 0, 0.1, 0)
_TextLabel.Size = UDim2.new(0, 200, 0, 20)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 14
_TextLabel.AnchorPoint = Vector2.new(0.5, 0)

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Text = 'L\u{fc}tfen bekleyiniz...'
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel2.TextScaled = true
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Position = UDim2.new(0, 0, 0.3, 0)
_TextLabel2.Size = UDim2.new(1, 0, 0.1, 0)
_TextLabel2.Parent = _Frame

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Text = '10:05'
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.TextColor3 = Color3.fromRGB(255, 0, 0)
_TextLabel3.TextScaled = true
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Position = UDim2.new(1, -80, 1, -25)
_TextLabel3.Size = UDim2.new(0, 80, 0, 25)
_TextLabel3.AnchorPoint = Vector2.new(1, 1)
_TextLabel3.Parent = _Frame

local u6 = 605

task.spawn(function()
    while u6 > 0 do
        local v7 = math.floor(u6 / 60)
        local v8 = u6 % 60

        _TextLabel3.Text = string.format('%02d:%02d', v7, v8)
        u6 = u6 - 1

        task.wait(1)
    end

    local _TeleportService = game:GetService('TeleportService')
    local _StarterGui = game:GetService('StarterGui')
    local _LocalPlayer = game.Players.LocalPlayer

    _StarterGui:SetCore('SendNotification', {
        Title = 'I\u{15f}\u{131}nlan\u{131}yorsun',
        Text = 'Farm tamamland\u{131}, oyuna ge\u{e7}iliyor...',
        Duration = 4,
    })
    task.wait(2)

    local v12, v13 = pcall(function()
        _TeleportService:Teleport(3231515867, _LocalPlayer)
    end)

    if not v12 then
        warn('I\u{15f}\u{131}nlama ba\u{15f}ar\u{131}s\u{131}z: ' .. tostring(v13))
        _StarterGui:SetCore('SendNotification', {
            Title = 'Teleport Hatas\u{131}',
            Text = 'I\u{15f}\u{131}nlanma s\u{131}ras\u{131}nda bir hata olu\u{15f}tu.',
            Duration = 5,
        })
    end
end)
task.spawn(function()
    while not game:IsLoaded() do
        task.wait()
    end

    local _LocalPlayer2 = game.Players.LocalPlayer
    local _TeleportService2 = game:GetService('TeleportService')
    local v16 = 16670640252

    if game.PlaceId == v16 then
        task.spawn(function()
            while true do
                local _Botlar = workspace:FindFirstChild('Botlar')

                if _Botlar then
                    local v18, v19, v20 = ipairs(_Botlar:GetChildren())

                    while true do
                        local v21

                        v20, v21 = v18(v19, v20)

                        if v20 == nil then
                            break
                        end
                        if v21:IsA('Model') and v21.Name == 'TestBot1' then
                            local _Silah = v21:FindFirstChild('Silah')

                            if _Silah then
                                _Silah:Destroy()
                            end

                            local _AI = v21:FindFirstChild('AI')

                            if _AI then
                                _AI:Destroy()
                            end
                        end
                    end
                end

                wait(1)
            end
        end)

        local u24 = true

        game:GetService('RunService').Stepped:Connect(function()
            if u24 then
                local v25, v26, v27 = pairs(_LocalPlayer2.Character:GetDescendants())

                while true do
                    local v28

                    v27, v28 = v25(v26, v27)

                    if v27 == nil then
                        break
                    end
                    if v28:IsA('BasePart') and v28.CanCollide then
                        v28.CanCollide = false
                    end
                end
            end
        end)

        local v29 = {
            Vector3.new(1432.81, 3.1, -3251.93),
            Vector3.new(1329.65, 3.1, -2346.6),
            Vector3.new(1254.99, 3.53, -1227.61),
            Vector3.new(1421.82, 3.1, 448.13),
            Vector3.new(1901.32, 34.89, 20.46),
            Vector3.new(1601.17, 34.73, -650.4),
            Vector3.new(1738.58, 34.48, -1169.07),
            Vector3.new(2351.3, 35.86, -1459.7),
        }
        local v30 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
        local _HumanoidRootPart = v30:WaitForChild('HumanoidRootPart')
        local _Humanoid = v30:WaitForChild('Humanoid')

        _Humanoid.Jump = true

        task.wait(3)

        local function u33()
            _Humanoid.PlatformStand = true
        end
        local function u34()
            _Humanoid.PlatformStand = false
            _HumanoidRootPart.Velocity = Vector3.zero
        end
        local function v37(p35)
            u33()

            local v36 = Vector3.new(p35.X, p35.Y + 60, p35.Z)

            while(_HumanoidRootPart.Position - v36).Magnitude >= 8 do
                _HumanoidRootPart.Velocity = (v36 - _HumanoidRootPart.Position).Unit * 400

                task.wait(0.05)
            end

            _HumanoidRootPart.CFrame = CFrame.new(p35)

            u34()
        end

        local v38, v39, v40 = ipairs(v29)

        while true do
            local v41

            v40, v41 = v38(v39, v40)

            if v40 == nil then
                break
            end

            v37(v41)
            task.wait(37)
        end
    else
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Uyar\u{131}',
            Text = 'Do\u{11f}ru oyuna \u{131}\u{15f}\u{131}nlan\u{131}yorsun...',
            Duration = 5,
        })
        _TeleportService2:Teleport(v16, _LocalPlayer2, {returningFarm = true})
    end
end)

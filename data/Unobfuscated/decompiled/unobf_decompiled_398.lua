
if not game:IsLoaded() then
    game.Loaded:Wait()
end
if getgenv().rfkgffgortujgbrgohtyjty then
    return
else
    getgenv().rfkgffgortujgbrgohtyjty = true

    local _LocalPlayer = game:GetService('Players').LocalPlayer

    _LocalPlayer:WaitForChild('PlayerGui')

    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local _CreatorType = game.CreatorType
    local _CreatorId = game.CreatorId
    local _UserInputService = game:GetService('UserInputService')
    local _CoreGui = game:GetService('CoreGui')
    local _HttpService = game:GetService('HttpService')
    local _TextChatService = game:GetService('TextChatService')
    local _TweenService = game:GetService('TweenService')
    local u10 = http_request or request or (HttpPost or syn.request)
    local _MarketplaceService = game:GetService('MarketplaceService')
    local _ViewportSize = Workspace.CurrentCamera.ViewportSize
    local u13 = _ViewportSize.X < 1280 and (_ViewportSize.Y < 720 and UDim2.new(0.7, 0, 0.9, 0)) or UDim2.new(0.4, 0, 0.45, 0)

    loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Module.Lua'))()

    local u14 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Client.Lua'))()

    local function u24()
        local v15, v16, v17 = pairs(game:GetDescendants())

        while true do
            local v18

            v17, v18 = v15(v16, v17)

            if v17 == nil then
                break
            end
            if string.find(v18.Name, 'ADONIS') or v18:IsA('ImageButton') and v18.Image.Name == 'rbxassetid://357249130' then
                return true
            end
        end

        local v19 = _ReplicatedStorage
        local v20, v21, v22 = pairs(v19:GetDescendants())

        while true do
            local v23

            v22, v23 = v20(v21, v22)

            if v22 == nil then
                break
            end
            if v23:IsA('RemoteEvent') and v23:FindFirstChild('__FUNCTION') then
                return true
            end
        end

        return false
    end

    if getgenv().Loaded == nil or (Loaded ~= 'BuyItem' or u24()) then
        getgenv().Configuration = {
            Buttons = {},
            Items = {},
            Mode = '',
        }

        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Name = 'ItemChecker'
        _ScreenGui.Parent = _CoreGui

        function Create(p26, p27, p28)
            local v29 = Instance.new(p26)
            local v30, v31, v32 = pairs(p27 or {})

            while true do
                local v33

                v32, v33 = v30(v31, v32)

                if v32 == nil then
                    break
                end

                v29[v32] = v33

                local v34, v35, v36 = pairs(p28 or {})

                while true do
                    local v37

                    v36, v37 = v34(v35, v36)

                    if v36 == nil then
                        break
                    end

                    v37.Parent = v29
                end
            end

            return v29
        end

        local _Frame = Create('Frame', {
            Size = u13,
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.1,
            Name = 'Main',
            Parent = _ScreenGui,
        }, {
            Create('UIStroke', {
                Color = Color3.fromRGB(0, 0, 0),
                Thickness = 4,
            }),
            Create('UICorner', {
                CornerRadius = UDim.new(0.1, 0),
            }),
        })
        local u39 = nil
        local u40 = nil
        local u41 = nil
        local u42 = nil

        local function u45(p43)
            local v44 = p43.Position - u41

            _Frame.Position = UDim2.new(u42.X.Scale, u42.X.Offset + v44.X, u42.Y.Scale, u42.Y.Offset + v44.Y)
        end

        _Frame.InputBegan:Connect(function(p46)
            if p46.UserInputType == Enum.UserInputType.MouseButton1 or p46.UserInputType == Enum.UserInputType.Touch then
                u39 = true
                u41 = p46.Position
                u42 = _Frame.Position

                p46.Changed:Connect(function()
                    if p46.UserInputState == Enum.UserInputState.End then
                        u39 = false
                    end
                end)
            end
        end)
        _Frame.InputChanged:Connect(function(p47)
            if p47.UserInputType == Enum.UserInputType.MouseMovement or p47.UserInputType == Enum.UserInputType.Touch then
                u40 = p47
            end
        end)
        _UserInputService.InputChanged:Connect(function(p48)
            if p48 == u40 and u39 then
                u45(p48)
            end
        end)

        local _ImageButton = Create('ImageButton', {
            Size = UDim2.new(0, 40, 0, 40),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -20, 0, 10),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 1,
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            Image = 'http://www.roblox.com/asset/?id=110781332123779',
            Name = 'Close',
            Parent = _Frame,
        }, {
            Create('UICorner', {
                CornerRadius = UDim.new(0.2, 0),
            }),
        })
        local _TextButton = Create('TextButton', {
            Text = 'Buy Item',
            Size = UDim2.new(0, 80, 0, 40),
            Position = UDim2.new(0, 30, 0, 5),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            AutoButtonColor = false,
            Name = 'Buy Item',
            Parent = _Frame,
        }, {
            Create('UIStroke', {
                ApplyStrokeMode = 1,
                Color = Color3.fromRGB(0, 0, 0),
            }),
            Create('UICorner', {
                CornerRadius = UDim.new(0.2, 0),
            }),
        })
        local _TextButton2 = Create('TextButton', {
            Text = 'Copy Id',
            Size = UDim2.new(0, 80, 0, 40),
            Position = UDim2.new(0, 120, 0, 5),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            AutoButtonColor = false,
            Name = 'Copy Id',
            Parent = _Frame,
        }, {
            Create('UIStroke', {
                ApplyStrokeMode = 1,
                Color = Color3.fromRGB(0, 0, 0),
            }),
            Create('UICorner', {
                CornerRadius = UDim.new(0.2, 0),
            }),
        })
        local _TextBox = Create('TextBox', {
            Text = '',
            Size = UDim2.new(0, 80, 0, 40),
            Position = UDim2.new(0, 210, 0, 5),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            PlaceholderText = 'Enter Group/User id',
            Font = Enum.Font.SourceSans,
            TextSize = 14,
            TextWrapped = true,
            Name = 'Adding',
            Parent = _Frame,
        }, {
            Create('UIStroke', {
                ApplyStrokeMode = 1,
                Color = Color3.fromRGB(0, 0, 0),
            }),
            Create('UICorner', {
                CornerRadius = UDim.new(0.2, 0),
            }),
        })
        local _TextButton3 = Create('TextButton', {
            Text = 'Refresh',
            Size = UDim2.new(0, 80, 0, 40),
            Position = UDim2.new(0, 300, 0, 5),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            AutoButtonColor = false,
            Name = 'Refresh',
            Parent = _Frame,
        }, {
            Create('UIStroke', {
                ApplyStrokeMode = 1,
                Color = Color3.fromRGB(0, 0, 0),
            }),
            Create('UICorner', {
                CornerRadius = UDim.new(0.2, 0),
            }),
        })
        local _ScrollingFrame = Create('ScrollingFrame', {
            Size = UDim2.new(1, -20, 1, -80),
            Position = UDim2.new(0, 10, 0, 50),
            AnchorPoint = Vector2.new(0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            ScrollBarThickness = 8,
            Parent = _Frame,
        }, {
            Create('UIListLayout', {
                Padding = UDim.new(0, 5),
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }),
        })
        local _Frame2 = Create('Frame', {
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundTransparency = 1,
            Name = 'UGCs',
            Parent = _ScrollingFrame,
        }, {
            Create('UIListLayout', {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, 5),
            }),
        })
        local _ImageButton2 = Create('ImageButton', {
            Size = UDim2.new(0, 40, 0, 40),
            Position = UDim2.new(0.5, 0, 0, 10),
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0,
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            Image = 'http://www.roblox.com/asset/?id=17860774372',
            Name = 'OpenGUI',
            Parent = _ScreenGui,
            Visible = false,
        }, {
            Create('UIStroke', {
                ApplyStrokeMode = 1,
                Color = Color3.fromRGB(0, 0, 255),
            }),
            Create('UICorner', {
                CornerRadius = UDim.new(0.2, 0),
            }),
        })
        local u57 = nil
        local u58 = nil
        local u59 = nil
        local u60 = nil

        local function u63(p61)
            local v62 = p61.Position - u59

            _ImageButton2.Position = UDim2.new(u60.X.Scale, u60.X.Offset + v62.X, u60.Y.Scale, u60.Y.Offset + v62.Y)
        end

        _ImageButton2.InputBegan:Connect(function(p64)
            if p64.UserInputType == Enum.UserInputType.MouseButton1 or p64.UserInputType == Enum.UserInputType.Touch then
                u57 = true
                u59 = p64.Position
                u60 = _ImageButton2.Position

                p64.Changed:Connect(function()
                    if p64.UserInputState == Enum.UserInputState.End then
                        u57 = false
                    end
                end)
            end
        end)
        _ImageButton2.InputChanged:Connect(function(p65)
            if p65.UserInputType == Enum.UserInputType.MouseMovement or p65.UserInputType == Enum.UserInputType.Touch then
                u58 = p65
            end
        end)
        _UserInputService.InputChanged:Connect(function(p66)
            if p66 == u58 and u57 then
                u63(p66)
            end
        end)

        local function u71(p67, _)
            local v68 = _TweenService:Create(p67, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                Rotation = -50,
            })

            v68:Play()
            v68.Completed:Wait()

            local v69 = _TweenService:Create(p67, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Rotation = 360})

            v69:Play()
            v69.Completed:Wait()

            p67.Visible = false
            _TextButton.Visible = false
            _TextButton2.Visible = false
            _TextBox.Visible = false
            _TextButton3.Visible = false

            local v70 = _TweenService:Create(_Frame, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                Size = UDim2.new(0, 20, 0, 20),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0.5),
            })

            v70:Play()
            v70.Completed:Wait()

            _Frame.Visible = false
            _ImageButton2.Visible = true
        end

        _ImageButton.MouseButton1Click:Connect(function()
            u71(_ImageButton, _Frame)
        end)
        _ImageButton2.MouseButton1Click:Connect(function()
            if _ImageButton2.Visible then
                _ImageButton2.Visible = false
                _Frame.Size = u13
                _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
                _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
                _Frame.Visible = true
                _TextButton.Visible = true
                _TextButton2.Visible = true
                _TextBox.Visible = true
                _TextButton3.Visible = true
                _ImageButton.Visible = true
            end
        end)

        local function u75(p72)
            local v73 = _HttpService:JSONDecode(u10({
                Method = 'GET',
                Url = string.format('https://groups.roblox.com/v1/groups/%d', p72),
            }).Body)
            local v74

            if v73 and (v73.owner and v73.owner.userId) then
                v74 = v73.owner.userId
            else
                v74 = nil
            end

            return v74
        end
        local function u84(p76)
            local v77 = {}
            local v78 = _HttpService:JSONDecode(u10({
                Method = 'GET',
                Url = string.format('https://groups.roblox.com/v1/users/%d/groups/roles', p76),
            }).Body)

            if v78 and v78.data then
                local v79, v80, v81 = pairs(v78.data)

                while true do
                    local v82

                    v81, v82 = v79(v80, v81)

                    if v81 == nil then
                        break
                    end

                    local _role = v82.role

                    if _role and (_role.rank and _role.rank >= 254) then
                        table.insert(v77, v82.group.id)
                    end
                end
            end

            return v77
        end
        local function u103(p85, p86, p87)
            local v88 = Configuration.Items[p87]

            if not (v88 and v88.Added) then
                if v88 and not v88.Added then
                    v88.Added = true
                end

                local _Frame3 = Create('Frame', {
                    Size = UDim2.new(1, -20, 0, 40),
                    BackgroundTransparency = 1,
                    Parent = _Frame2,
                })
                local _TextButton4 = Create('TextButton', {
                    Text = '',
                    Size = UDim2.new(1, -40, 1, 0),
                    Position = UDim2.new(0, 1, 0, 3),
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                    BackgroundTransparency = 0.3,
                    BorderSizePixel = 1,
                    AutoButtonColor = false,
                    Parent = _Frame3,
                }, {
                    Create('UIStroke', {
                        ApplyStrokeMode = 1,
                        Color = Color3.fromRGB(0, 0, 0),
                    }),
                    Create('UICorner', {
                        CornerRadius = UDim.new(0.2, 0),
                        Parent = TextButton,
                    }),
                    Create('ImageLabel', {
                        Size = UDim2.new(0, 35, 0, 35),
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 0, 0.5),
                        BackgroundTransparency = 1,
                        Image = p86,
                    }),
                })
                local _TextLabel = Create('TextLabel', {
                    Text = p85,
                    Size = UDim2.new(1, -40, 1, 0),
                    BackgroundTransparency = 1,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = _TextButton4,
                })
                local _UIListLayout = Create('UIListLayout', {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 5),
                    Parent = _TextButton4,
                })

                if p87 then
                    local u93 = 0
                    local u94 = false

                    _TextButton4.MouseButton1Click:Connect(function()
                        if not u94 then
                            u94 = true

                            _TweenService:Create(_TextButton4:FindFirstChildOfClass('UIStroke'), TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, true), {
                                Color = Color3.fromRGB(0, 0, 255),
                            }):Play()
                            task.wait(0.4)

                            u94 = false
                        end
                        if Configuration.Mode ~= 'BuyItem' then
                            if Configuration.Mode == 'CopyId' then
                                if _MarketplaceService:PlayerOwnsAsset(_LocalPlayer, p87) and not string.find(_TextLabel.Text, 'own') then
                                    _TextLabel.Text = string.format('You already own this UGC - %s', p87)
                                end

                                setclipboard(tostring(p87))
                                u14:Notify({
                                    Title = 'Copy id',
                                    Description = 'id Copied - ' .. p87,
                                }, {
                                    OutlineColor = Color3.fromRGB(0, 0, 255),
                                    Time = 5,
                                    Type = 'image',
                                }, {
                                    Image = 'http://www.roblox.com/asset/?id=17860774372',
                                    ImageColor = Color3.fromRGB(255, 255, 255),
                                })
                            end
                        elseif u24() then
                            local v95 = tick()

                            if _MarketplaceService:PlayerOwnsAsset(_LocalPlayer, p87) then
                                if not string.find(_TextLabel.Text, 'own') then
                                    _TextLabel.Text = string.format('You already own this UGC - %s', p87)
                                end
                            elseif v95 - u93 >= 5 then
                                _TextChatService.TextChannels.RBXGeneral:SendAsync(string.format('!buyitem %s', p87))

                                u93 = v95
                            end
                        else
                            u14:Notify({
                                Title = 'Error...',
                                Description = "Adonis didn't found in this game",
                            }, {
                                OutlineColor = Color3.fromRGB(0, 0, 255),
                                Time = 5,
                                Type = 'image',
                            }, {
                                Image = 'http://www.roblox.com/asset/?id=17860774372',
                                ImageColor = Color3.fromRGB(255, 255, 255),
                            })
                        end
                    end)
                end

                local v96 = _Frame2
                local v97, v98, v99 = pairs(v96:GetChildren())
                local v100 = 0

                while true do
                    local v101

                    v99, v101 = v97(v98, v99)

                    if v99 == nil then
                        break
                    end
                    if v101:IsA('GuiObject') then
                        v100 = v100 + v101.Size.Y.Offset + _UIListLayout.Padding.Offset
                    end
                end

                local v102 = v100 - _UIListLayout.Padding.Offset

                _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, v102)

                table.insert(Configuration.Buttons, _Frame3)
            end
        end
        local function u108(p104, p105, p106, p107)
            if not Configuration.Items[p104] then
                Configuration.Items[p104] = {
                    Text = p105,
                    Name = p106,
                    Image = p107,
                    Added = false,
                }
            end
        end

        local u109 = false
        local u110

        if _CreatorType ~= Enum.CreatorType.Group then
            if _CreatorType ~= Enum.CreatorType.User then
                pcall(function()
                    u108(math.random(1, 99999999), 'Failed to get UGCs in this Game.', nil, 'http://www.roblox.com/asset/?id=17860774372')
                    u103('Failed to get UGCs in this Game', 'http://www.roblox.com/asset/?id=17860774372', nil)
                end)

                u110 = true
            else
                pcall(function()
                    local v111 = _HttpService:JSONDecode(u10({
                        Method = 'GET',
                        Url = string.format('https://catalog.roblox.com/v1/search/items?category=All&creatorType=User&creatorTargetId=%d&limit=30&salesTypeFilter=2', _CreatorId),
                    }).Body)

                    if v111 and (v111.data and #v111.data > 0) then
                        local v112, v113, v114 = pairs(v111.data)

                        while true do
                            local v115

                            v114, v115 = v112(v113, v114)

                            if v114 == nil then
                                break
                            end

                            local _id = v115.id
                            local v117 = _MarketplaceService:GetProductInfo(_id)
                            local _Name = v117.Name
                            local _PriceInRobux = v117.PriceInRobux
                            local _rbxthumbtypeAssetidsw420h420 = string.format('rbxthumb://type=Asset&id=%s&w=420&h=420', _id)

                            if _PriceInRobux == 0 and (v117.Remaining > 0 and v117.CanBeSoldInThisGame) then
                                u109 = true

                                if _MarketplaceService:PlayerOwnsAsset(_LocalPlayer, _id) then
                                    u108(_id, string.format('You already own this UGC - %s', _id), _Name, _rbxthumbtypeAssetidsw420h420)
                                    u103(string.format('You already own this UGC - %s', _id), _rbxthumbtypeAssetidsw420h420, _id)
                                else
                                    u108(_id, string.format('%s - (id: %s)', _Name, _id), _Name, _rbxthumbtypeAssetidsw420h420)
                                    u103(string.format('%s - (id: %s)', _Name, _id), _rbxthumbtypeAssetidsw420h420, _id)
                                end
                            end
                        end
                    end

                    local v121, v122, v123 = pairs(u84(_CreatorId))

                    while true do
                        local v124

                        v123, v124 = v121(v122, v123)

                        if v123 == nil then
                            break
                        end

                        local v125 = _HttpService:JSONDecode(u10({
                            Method = 'GET',
                            Url = string.format('https://catalog.roblox.com/v1/search/items?category=All&limit=30&sortType=3&creatorType=Group&creatorTargetId=%d&salesTypeFilter=2', v124),
                        }).Body)

                        if v125 and (v125.data and #v125.data > 0) then
                            local v126, v127, v128 = pairs(v125.data)

                            while true do
                                local v129

                                v128, v129 = v126(v127, v128)

                                if v128 == nil then
                                    break
                                end

                                local _id2 = v129.id
                                local v131 = _MarketplaceService:GetProductInfo(_id2)
                                local _Name2 = v131.Name
                                local _PriceInRobux2 = v131.PriceInRobux
                                local _rbxthumbtypeAssetidsw420h4202 = string.format('rbxthumb://type=Asset&id=%s&w=420&h=420', _id2)

                                if _PriceInRobux2 == 0 and (v131.Remaining > 0 and v131.CanBeSoldInThisGame) then
                                    u109 = true

                                    if _MarketplaceService:PlayerOwnsAsset(_LocalPlayer, _id2) then
                                        u108(_id2, string.format('You already own this UGC - %s', _id2), _Name2, _rbxthumbtypeAssetidsw420h4202)
                                        u103(string.format('You already own this UGC - %s', _id2), _rbxthumbtypeAssetidsw420h4202, _id2)
                                    else
                                        u108(_id2, string.format('%s - (id: %s)', _Name2, _id2), _Name2, _rbxthumbtypeAssetidsw420h4202)
                                        u103(string.format('%s - (id: %s)', _Name2, _id2), _rbxthumbtypeAssetidsw420h4202, _id2)
                                    end
                                end
                            end
                        end
                    end

                    if not u109 then
                        u108(math.random(1, 99999999), 'Not found UGCs in this Game.', nil, 'http://www.roblox.com/asset/?id=17860774372')
                        u103('Not found UGCs in this Game.', 'http://www.roblox.com/asset/?id=17860774372', nil)
                    end
                end)

                u110 = true
            end
        else
            pcall(function()
                local v135 = _HttpService:JSONDecode(u10({
                    Method = 'GET',
                    Url = string.format('https://catalog.roblox.com/v1/search/items?category=All&creatorType=User&creatorTargetId=%d&limit=30&salesTypeFilter=2', u75(_CreatorId)),
                }).Body)
                local v136, v137, v138 = pairs(u84(u75(_CreatorId)))

                while true do
                    local v139

                    v138, v139 = v136(v137, v138)

                    if v138 == nil then
                        break
                    end

                    local v140 = _HttpService:JSONDecode(u10({
                        Method = 'GET',
                        Url = string.format('https://catalog.roblox.com/v1/search/items?category=All&limit=30&sortType=3&creatorType=Group&creatorTargetId=%d&salesTypeFilter=2', v139),
                    }).Body)

                    if v140 and (v140.data and #v140.data > 0) then
                        local v141, v142, v143 = pairs(v140.data)

                        while true do
                            local v144

                            v143, v144 = v141(v142, v143)

                            if v143 == nil then
                                break
                            end

                            local _id3 = v144.id
                            local v146 = _MarketplaceService:GetProductInfo(_id3)
                            local _Name3 = v146.Name
                            local _PriceInRobux3 = v146.PriceInRobux
                            local _rbxthumbtypeAssetidsw420h4203 = string.format('rbxthumb://type=Asset&id=%s&w=420&h=420', _id3)

                            if _PriceInRobux3 == 0 and (v146.Remaining > 0 and v146.CanBeSoldInThisGame) then
                                u109 = true

                                if _MarketplaceService:PlayerOwnsAsset(_LocalPlayer, _id3) then
                                    u108(_id3, string.format('You already own this UGC - %s', _id3), _Name3, _rbxthumbtypeAssetidsw420h4203)
                                    u103(string.format('You already own this UGC - %s', _id3), _rbxthumbtypeAssetidsw420h4203, _id3)
                                else
                                    u108(_id3, string.format('%s - (id: %s)', _Name3, _id3), _Name3, _rbxthumbtypeAssetidsw420h4203)
                                    u103(string.format('%s - (id: %s)', _Name3, _id3), _rbxthumbtypeAssetidsw420h4203, _id3)
                                end
                            end
                        end
                    end
                end

                if v135 and (v135.data and #v135.data > 0) then
                    local v150, v151, v152 = pairs(v135.data)

                    while true do
                        local v153

                        v152, v153 = v150(v151, v152)

                        if v152 == nil then
                            break
                        end

                        local _id4 = v153.id
                        local v155 = _MarketplaceService:GetProductInfo(_id4)
                        local _Name4 = v155.Name
                        local _PriceInRobux4 = v155.PriceInRobux
                        local _rbxthumbtypeAssetidsw420h4204 = string.format('rbxthumb://type=Asset&id=%s&w=420&h=420', _id4)

                        if _PriceInRobux4 == 0 and (v155.Remaining > 0 and v155.CanBeSoldInThisGame) then
                            u109 = true

                            if _MarketplaceService:PlayerOwnsAsset(_LocalPlayer, _id4) then
                                u108(_id4, string.format('You already own this UGC - %s', _id4), _Name4, _rbxthumbtypeAssetidsw420h4204)
                                u103(string.format('You already own this UGC - %s', _id4), _rbxthumbtypeAssetidsw420h4204, _id4)
                            else
                                u108(_id4, string.format('%s - (id: %s)', _Name4, _id4), _Name4, _rbxthumbtypeAssetidsw420h4204)
                                u103(string.format('%s - (id: %s)', _Name4, _id4), _rbxthumbtypeAssetidsw420h4204, _id4)
                            end
                        end
                    end
                end
                if not u109 then
                    u108(math.random(1, 99999999), 'Not found UGCs in this Game.', nil, 'http://www.roblox.com/asset/?id=17860774372')
                    u103('Not found UGCs in this Game.', 'http://www.roblox.com/asset/?id=17860774372', Id)
                end
            end)

            u110 = true
        end

        local function u167()
            u110 = true

            local v159, v160, v161 = ipairs(Configuration.Buttons)

            while true do
                local v162

                v161, v162 = v159(v160, v161)

                if v161 == nil then
                    break
                end
                if v162 and v162.Parent then
                    v162:Destroy()
                end
            end

            Configuration.Buttons = {}

            task.wait(0.5)

            local v163, v164, v165 = pairs(Configuration.Items)

            while true do
                local v166

                v165, v166 = v163(v164, v165)

                if v165 == nil then
                    break
                end

                u103(v166.Text, v166.Image, v166.Name, v165)
            end
        end

        local u168 = false
        local u169 = false

        local function u170()
            if u168 then
                _TextButton.TextColor3 = Color3.fromRGB(0, 255, 0)
                _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
                Configuration.Mode = 'BuyItem'
            elseif u169 then
                _TextButton2.TextColor3 = Color3.fromRGB(0, 255, 0)
                _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
                Configuration.Mode = 'CopyId'
            else
                _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
                Configuration.Mode = ''
            end
        end

        local u171 = false
        local u172 = false
        local u173 = false

        _TextButton.MouseButton1Click:Connect(function()
            if not u171 then
                u171 = true

                _TweenService:Create(_TextButton:FindFirstChildOfClass('UIStroke'), TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, true), {
                    Color = Color3.fromRGB(0, 0, 255),
                }):Play()
                task.wait(0.4)

                u171 = false
            end
            if u168 then
                u168 = false
            else
                u168 = true
                u169 = false
            end

            u170()
        end)
        _TextButton2.MouseButton1Click:Connect(function()
            if not u172 then
                u172 = true

                _TweenService:Create(_TextButton2:FindFirstChildOfClass('UIStroke'), TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, true), {
                    Color = Color3.fromRGB(0, 0, 255),
                }):Play()
                task.wait(0.4)

                u172 = false
            end
            if u169 then
                u169 = false
            else
                u169 = true
                u168 = false
            end

            u170()
        end)

        local u174 = false
        local u175 = false

        local function u178(p176)
            local v177 = _HttpService:JSONDecode(u10({
                Method = 'GET',
                Url = string.format('https://groups.roblox.com/v1/groups/%d', p176),
            }).Body)

            return v177 and not v177.errors and true or false
        end

        _TextBox.FocusLost:Connect(function()
            local _Text = _TextBox.Text
            local v180 = _Text and (_Text ~= '' and tonumber(_Text))

            if v180 then
                local u181 = 0

                if u178(v180) then
                    pcall(function()
                        local v182 = _HttpService:JSONDecode(u10({
                            Method = 'GET',
                            Url = string.format('https://catalog.roblox.com/v1/search/items?category=All&creatorType=User&creatorTargetId=%d&limit=30&salesTypeFilter=2', u75(_Text)),
                        }).Body)
                        local v183, v184, v185 = pairs(u84(u75(_Text)))

                        while true do
                            local v186

                            v185, v186 = v183(v184, v185)

                            if v185 == nil then
                                break
                            end

                            local v187 = _HttpService:JSONDecode(u10({
                                Method = 'GET',
                                Url = string.format('https://catalog.roblox.com/v1/search/items?category=All&limit=30&sortType=3&creatorType=Group&creatorTargetId=%d&salesTypeFilter=2', v186),
                            }).Body)

                            if v187 and (v187.data and #v187.data > 0) then
                                local v188, v189, v190 = pairs(v187.data)

                                while true do
                                    local v191

                                    v190, v191 = v188(v189, v190)

                                    if v190 == nil then
                                        break
                                    end

                                    local _id5 = v191.id
                                    local v193 = _MarketplaceService:GetProductInfo(_id5)
                                    local _Name5 = v193.Name
                                    local _PriceInRobux5 = v193.PriceInRobux
                                    local _rbxthumbtypeAssetidsw420h4205 = string.format('rbxthumb://type=Asset&id=%s&w=420&h=420', _id5)

                                    if _PriceInRobux5 == 0 and (v193.Remaining > 0 and (v193.CanBeSoldInThisGame and not Configuration.Items[_id5])) then
                                        u174 = true
                                        u181 = u181 + 1

                                        if _MarketplaceService:PlayerOwnsAsset(_LocalPlayer, _id5) then
                                            u108(_id5, string.format('You already own this UGC - %s', _id5), _Name5, _rbxthumbtypeAssetidsw420h4205)
                                            u103(string.format('You already own this UGC - %s', _id5), _rbxthumbtypeAssetidsw420h4205, _id5)
                                        else
                                            u108(_id5, string.format('%s - (id: %s)', _Name5, _id5), _Name5, _rbxthumbtypeAssetidsw420h4205)
                                            u103(string.format('%s - (id: %s)', _Name5, _id5), _rbxthumbtypeAssetidsw420h4205, _id5)
                                        end
                                    end
                                end
                            end
                        end

                        if v182 and (v182.data and #v182.data > 0) then
                            local v197, v198, v199 = pairs(v182.data)

                            while true do
                                local v200

                                v199, v200 = v197(v198, v199)

                                if v199 == nil then
                                    break
                                end

                                local _id6 = v200.id
                                local v202 = _MarketplaceService:GetProductInfo(_id6)
                                local _Name6 = v202.Name
                                local _PriceInRobux6 = v202.PriceInRobux
                                local _rbxthumbtypeAssetidsw420h4206 = string.format('rbxthumb://type=Asset&id=%s&w=420&h=420', _id6)

                                if _PriceInRobux6 == 0 and (v202.Remaining > 0 and (v202.CanBeSoldInThisGame and not Configuration.Items[_id6])) then
                                    u174 = true
                                    u181 = u181 + 1

                                    if _MarketplaceService:PlayerOwnsAsset(_LocalPlayer, _id6) then
                                        u108(_id6, string.format('You already own this UGC - %s', _id6), _Name6, _rbxthumbtypeAssetidsw420h4206)
                                        u103(string.format('You already own this UGC - %s', _id6), _rbxthumbtypeAssetidsw420h4206, _id6)
                                    else
                                        u108(_id6, string.format('%s - (id: %s)', _Name6, _id6), _Name6, _rbxthumbtypeAssetidsw420h4206)
                                        u103(string.format('%s - (id: %s)', _Name6, _id6), _rbxthumbtypeAssetidsw420h4206, _id6)
                                    end
                                end
                            end
                        end
                    end)

                    if u174 then
                        u174 = false

                        u14:Notify({
                            Title = 'Success!',
                            Description = 'Added new connected UGCs - ' .. u181,
                        }, {
                            OutlineColor = Color3.fromRGB(0, 0, 255),
                            Time = 5,
                            Type = 'image',
                        }, {
                            Image = 'http://www.roblox.com/asset/?id=17860774372',
                            ImageColor = Color3.fromRGB(255, 255, 255),
                        })
                    else
                        u14:Notify({
                            Title = 'Error...',
                            Description = 'Not found UGCs by this group in game or try again in few minutes',
                        }, {
                            OutlineColor = Color3.fromRGB(0, 0, 255),
                            Time = 10,
                            Type = 'image',
                        }, {
                            Image = 'http://www.roblox.com/asset/?id=17860774372',
                            ImageColor = Color3.fromRGB(255, 255, 255),
                        })
                        u108(math.random(1, 99999999), 'Not found UGCs in this Game.', nil, 'http://www.roblox.com/asset/?id=17860774372')
                    end
                else
                    pcall(function()
                        local v206 = _HttpService:JSONDecode(u10({
                            Method = 'GET',
                            Url = string.format('https://catalog.roblox.com/v1/search/items?category=All&creatorType=User&creatorTargetId=%d&limit=30&salesTypeFilter=2', _Text),
                        }).Body)

                        if v206 and (v206.data and #v206.data > 0) then
                            local v207, v208, v209 = pairs(v206.data)

                            while true do
                                local v210

                                v209, v210 = v207(v208, v209)

                                if v209 == nil then
                                    break
                                end

                                local _id7 = v210.id
                                local v212 = _MarketplaceService:GetProductInfo(_id7)
                                local _Name7 = v212.Name
                                local _PriceInRobux7 = v212.PriceInRobux
                                local _rbxthumbtypeAssetidsw420h4207 = string.format('rbxthumb://type=Asset&id=%s&w=420&h=420', _id7)

                                if _PriceInRobux7 == 0 and (v212.Remaining > 0 and (v212.CanBeSoldInThisGame and not Configuration.Items[_id7])) then
                                    u175 = true
                                    u181 = u181 + 1

                                    if _MarketplaceService:PlayerOwnsAsset(_LocalPlayer, _id7) then
                                        u108(_id7, string.format('You already own this UGC - %s', _id7), _Name7, _rbxthumbtypeAssetidsw420h4207)
                                        u103(string.format('You already own this UGC - %s', _id7), _rbxthumbtypeAssetidsw420h4207, _id7)
                                    else
                                        u108(_id7, string.format('%s - (id: %s)', _Name7, _id7), _Name7, _rbxthumbtypeAssetidsw420h4207)
                                        u103(string.format('%s - (id: %s)', _Name7, _id7), _rbxthumbtypeAssetidsw420h4207, _id7)
                                    end
                                end
                            end
                        end

                        local v216, v217, v218 = pairs(u84(_Text))

                        while true do
                            local v219

                            v218, v219 = v216(v217, v218)

                            if v218 == nil then
                                break
                            end

                            local v220 = _HttpService:JSONDecode(u10({
                                Method = 'GET',
                                Url = string.format('https://catalog.roblox.com/v1/search/items?category=All&limit=30&sortType=3&creatorType=Group&creatorTargetId=%d&salesTypeFilter=2', v219),
                            }).Body)

                            if v220 and (v220.data and #v220.data > 0) then
                                local v221, v222, v223 = pairs(v220.data)

                                while true do
                                    local v224

                                    v223, v224 = v221(v222, v223)

                                    if v223 == nil then
                                        break
                                    end

                                    local _id8 = v224.id
                                    local v226 = _MarketplaceService:GetProductInfo(_id8)
                                    local _Name8 = v226.Name
                                    local _PriceInRobux8 = v226.PriceInRobux
                                    local _rbxthumbtypeAssetidsw420h4208 = string.format('rbxthumb://type=Asset&id=%s&w=420&h=420', _id8)

                                    if _PriceInRobux8 == 0 and (v226.Remaining > 0 and (v226.CanBeSoldInThisGame and not Configuration.Items[_id8])) then
                                        u175 = true
                                        u181 = u181 + 1

                                        if _MarketplaceService:PlayerOwnsAsset(_LocalPlayer, _id8) then
                                            u108(_id8, string.format('You already own this UGC - %s', _id8), _Name8, _rbxthumbtypeAssetidsw420h4208)
                                            u103(string.format('You already own this UGC - %s', _id8), _rbxthumbtypeAssetidsw420h4208, _id8)
                                        else
                                            u108(_id8, string.format('%s - (id: %s)', _Name8, _id8), _Name8, _rbxthumbtypeAssetidsw420h4208)
                                            u103(string.format('%s - (id: %s)', _Name8, _id8), _rbxthumbtypeAssetidsw420h4208, _id8)
                                        end
                                    end
                                end
                            end
                        end

                        if u175 then
                            u175 = false

                            u14:Notify({
                                Title = 'Success!',
                                Description = 'Added new connected UGCs - ' .. u181,
                            }, {
                                OutlineColor = Color3.fromRGB(0, 0, 255),
                                Time = 5,
                                Type = 'image',
                            }, {
                                Image = 'http://www.roblox.com/asset/?id=17860774372',
                                ImageColor = Color3.fromRGB(255, 255, 255),
                            })
                        else
                            u14:Notify({
                                Title = 'Error...',
                                Description = 'Not found UGCs by this creator in game or try again in few minutes',
                            }, {
                                OutlineColor = Color3.fromRGB(0, 0, 255),
                                Time = 10,
                                Type = 'image',
                            }, {
                                Image = 'http://www.roblox.com/asset/?id=17860774372',
                                ImageColor = Color3.fromRGB(255, 255, 255),
                            })
                            u108(math.random(1, 99999999), 'Not found UGCs in this Game.', nil, 'http://www.roblox.com/asset/?id=17860774372')
                        end
                    end)
                end
            end
        end)
        _TextButton3.MouseButton1Click:Connect(function()
            if not u173 then
                u173 = true

                _TweenService:Create(_TextButton3:FindFirstChildOfClass('UIStroke'), TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, true), {
                    Color = Color3.fromRGB(0, 0, 255),
                }):Play()
                task.wait(0.4)

                u173 = false
            end
            if u110 then
                u110 = false

                u167()
            end
        end)
    else
        u14:Notify({
            Title = 'Error...',
            Description = "Adonis wasn't found in this game",
        }, {
            OutlineColor = Color3.fromRGB(0, 0, 255),
            Time = 5,
            Type = 'image',
        }, {
            Image = 'http://www.roblox.com/asset/?id=17860774372',
            ImageColor = Color3.fromRGB(255, 255, 255),
        })
    end
end

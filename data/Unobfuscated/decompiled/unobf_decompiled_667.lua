
local _RunService = game:FindService('RunService')
local _CurrentCamera = game:GetService('Workspace').CurrentCamera

function getfile(p3)
    local v4 = 'Radiant/' .. p3

    if not isfolder('Radiant') then
        makefolder('Radiant')
    end
    if not isfile(v4) then
        local v5 = request({
            Url = 'https://raw.githubusercontent.com/chaddestdog/Radiant/refs/heads/main/' .. v4:gsub('Radiant/', ''),
        })

        if v5.StatusCode == 404 then
            error('bruh: ' .. v4)
        else
            writefile(v4, v5.Body)
        end
    end

    return v4
end
function registerfont(p6, p7, p8, p9)
    if not isfile(p9.Id) then
        writefile(p9.Id, p9.Font)
    end
    if isfile(p6 .. '.font') then
        delfile(p6 .. '.font')
    end

    local v10 = {
        name = p6,
        faces = {
            {
                name = 'Regular',
                weight = p7,
                style = p8,
                assetId = getcustomasset(p9.Id),
            },
        },
    }

    writefile(p6 .. '.font', game:GetService('HttpService'):JSONEncode(v10))

    return getcustomasset(p6 .. '.font')
end

local u11 = Font.new(registerfont('windows-xp-tahoma', 200, 'normal', {
    Id = 'windows-xp-tahoma.ttf',
    Font = readfile(getfile('fonts/windows-xp-tahoma.ttf')),
}))

function GetBoundingBox(p12, p13)
    local v14 = p12:GetDescendants()
    local v15 = next
    local v16 = nil
    local v17 = nil
    local v18 = nil

    while true do
        local v19

        v16, v19 = v15(v14, v16)

        if v16 == nil then
            break
        end
        if v19:IsA('BasePart') and v19.Transparency == 0 then
            local _CFrame = v19.CFrame
            local v21 = v19.Size.X / 2
            local v22 = v19.Size.Y / 2
            local v23 = v19.Size.Z / 2

            for v24 = -1, 1, 2 do
                local v25 = v24

                for v26 = -1, 1, 2 do
                    local v27 = v26

                    for v28 = -1, 1, 2 do
                        local v29 = _CFrame:PointToWorldSpace(Vector3.new(v25 * v21, v27 * v22, v28 * v23))

                        if v17 then
                            v17 = Vector3.new(math.min(v17.X, v29.X), math.min(v17.Y, v29.Y), math.min(v17.Z, v29.Z))
                            v18 = Vector3.new(math.max(v18.X, v29.X), math.max(v18.Y, v29.Y), math.max(v18.Z, v29.Z))
                        else
                            v18 = v29
                            v17 = v18

                            local v30 = v18

                            v18 = v17
                            v30 = v17
                        end
                    end
                end
            end
        end
    end

    if not (v17 and v18) then
        return nil, nil
    end

    local v31 = p13 or workspace.CurrentCamera
    local v32 = (v17 + v18) / 2
    local v33 = v18 - v17
    local _CFrame2 = v31.CFrame
    local _LookVector = _CFrame2.LookVector
    local _RightVector = _CFrame2.RightVector
    local _UpVector = _CFrame2.UpVector
    local _huge = math.huge
    local v39 = -math.huge
    local _huge2 = math.huge
    local v41 = -math.huge
    local _huge3 = math.huge
    local v43 = -math.huge

    for v44 = -1, 1, 2 do
        local v45 = v44

        for v46 = -1, 1, 2 do
            local v47 = v46

            for v48 = -1, 1, 2 do
                local v49 = Vector3.new(v32.X + v45 * v33.X / 2, v32.Y + v47 * v33.Y / 2, v32.Z + v48 * v33.Z / 2) - _CFrame2.Position
                local v50 = v49:Dot(_RightVector)
                local v51 = v49:Dot(_UpVector)
                local v52 = v49:Dot(_LookVector)

                _huge = math.min(_huge, v50)
                v39 = math.max(v39, v50)
                _huge2 = math.min(_huge2, v51)
                v41 = math.max(v41, v51)
                _huge3 = math.min(_huge3, v52)
                v43 = math.max(v43, v52)
            end
        end
    end

    local v53 = v39 - _huge
    local v54 = v41 - _huge2
    local v55 = v43 - _huge3
    local v56 = _RightVector * ((_huge + v39) / 2) + _UpVector * ((_huge2 + v41) / 2) + _LookVector * ((_huge3 + v43) / 2)
    local v57 = _CFrame2.Position + v56

    return CFrame.lookAt(v57, _CFrame2.Position), Vector3.new(math.min(v53, 5), math.min(v54, 6.7), math.min(v55, 5))
end

local u58 = {
    Player = {
        Enabled = false,
        Box_Type = 'Fill',
        Box = false,
        Filled = false,
        Fill_Transparency = 0.75,
        Color = 'Rainbow',
        Name = false,
        Weapon = false,
        Distance = true,
        HealthBar = false,
        Max_Distance = 1000,
    },
    Item = {
        Enabled = false,
        Distance = false,
        Max_Distance = 1000,
    },
}

return {
    function(p59)
        if p59.Character:FindFirstChild('HumanoidRootPart') then
            if not p59.Character:GetAttribute('Hasesp') then
                p59.Character:SetAttribute('Hasesp', true)

                local u60 = nil
                local u61 = nil
                local u62 = math.random(0, 300)
                local u63 = nil

                u60 = _RunService.Stepped:Connect(function()
                    local _, v64 = _CurrentCamera:WorldToViewportPoint(p59.Character:GetPivot().Position)
                    local v65 = math.floor((p59.Character:FindFirstChild('HumanoidRootPart').CFrame.Position - game:GetService('Workspace').CurrentCamera.CFrame.Position).Magnitude)

                    u62 = u62 + 1

                    if u62 > 300 then
                        u62 = 0
                    end

                    local _, v66 = GetBoundingBox(p59.Character)

                    if v64 and u58.Player.Enabled and ((not p59.Character:FindFirstChild('Humanoid') or p59.Character.Humanoid.Health > 0) and v65 <= u58.Player.Max_Distance) then
                        if not u63 then
                            u63 = game:GetObjects('rbxassetid://87471436341715')[1]:Clone()
                            u63.Parent = game:GetService('CoreGui')
                            u63.Adornee = p59.Character:FindFirstChild('HumanoidRootPart')
                            u63.Name_.Position = UDim2.new(0.5, 0, 0.49899, -2)
                            u63.Name_.FontFace = u11
                            u63.Distance.FontFace = u11
                            u63.Weapon.FontFace = u11
                            u63.StudsOffset = Vector3.new(0, -(p59.Character:FindFirstChild('HumanoidRootPart').Size.Y / 3.5), 0)
                        end

                        local v67 = Color3.fromHSV(u62 / 300, 1, 1)

                        u63.Enabled = true
                        u63.Size = UDim2.fromScale((v66.X + 1) * 500, (v66.Y + 1) * 500)

                        if u58.Player.Box_Type ~= 'Fill' or not u58.Player.Box then
                            u63.Fill.Visible = false
                        else
                            u63.Fill.Visible = true

                            local v68 = next
                            local v69, v70 = u63.Fill:GetChildren()

                            while true do
                                local v71

                                v70, v71 = v68(v69, v70)

                                if v70 == nil then
                                    break
                                end
                                if v71:IsA('Frame') then
                                    local v72

                                    if u58.Player.Color ~= 'Rainbow' or not v67 then
                                        v72 = u58.Player.Color or Color3.new(1, 1, 1)
                                    else
                                        v72 = v67
                                    end

                                    v71.BackgroundColor3 = v72
                                end
                            end

                            u63.Fill.BackgroundTransparency = u58.Player.Filled and u58.Player.Fill_Transparency or 1

                            local _Fill = u63.Fill
                            local v74

                            if u58.Player.Color ~= 'Rainbow' or not v67 then
                                v74 = u58.Player.Color or Color3.new(1, 1, 1)
                            else
                                v74 = v67
                            end

                            _Fill.BackgroundColor3 = v74
                            u63.Fill.Size = UDim2.fromScale(0.002, 0.002)
                        end
                        if u58.Player.Box_Type ~= 'Corner' or not u58.Player.Box then
                            u63.Corner.Visible = false
                        else
                            u63.Corner.Visible = true

                            local v75 = next
                            local v76, v77 = u63.Corner:GetChildren()

                            while true do
                                local v78

                                v77, v78 = v75(v76, v77)

                                if v77 == nil then
                                    break
                                end
                                if v78:IsA('Frame') then
                                    local v79

                                    if u58.Player.Color ~= 'Rainbow' or not v67 then
                                        v79 = u58.Player.Color or Color3.new(1, 1, 1)
                                    else
                                        v79 = v67
                                    end

                                    v78.BackgroundColor3 = v79
                                end
                            end

                            u63.Corner.BackgroundTransparency = u58.Player.Filled and u58.Player.Fill_Transparency or 1

                            local _Corner = u63.Corner
                            local v81

                            if u58.Player.Color ~= 'Rainbow' or not v67 then
                                v81 = u58.Player.Color or Color3.new(1, 1, 1)
                            else
                                v81 = v67
                            end

                            _Corner.BackgroundColor3 = v81
                            u63.Corner.Size = UDim2.fromScale(0.002, 0.002)
                        end
                        if u58.Player.Name then
                            u63.Name_.Visible = true
                            u63.Name_.Text = p59.Name

                            local _Name_ = u63.Name_
                            local v83

                            if u58.Player.Color ~= 'Rainbow' or not v67 then
                                v83 = u58.Player.Color or Color3.new(1, 1, 1)
                            else
                                v83 = v67
                            end

                            _Name_.TextColor3 = v83
                        else
                            u63.Name_.Visible = false
                        end
                        if u58.Player.Weapon then
                            local v84 = p59.Character:FindFirstChildOfClass('Tool') and (p59.Character:FindFirstChildOfClass('Tool').Name or 'None') or 'None'
                            local v85 = game.PlaceId == 11729688377 and (p59.Character.Tools:FindFirstChildOfClass('Model') and (p59.Character.Tools:FindFirstChildOfClass('Model').Name or 'None') or 'None') or v84

                            u63.Weapon.Visible = true
                            u63.Weapon.Text = v85

                            local _Weapon = u63.Weapon
                            local v87

                            if u58.Player.Color ~= 'Rainbow' or not v67 then
                                v87 = u58.Player.Color or Color3.new(1, 1, 1)
                            else
                                v87 = v67
                            end

                            _Weapon.TextColor3 = v87
                        else
                            u63.Weapon.Visible = false
                        end
                        if u58.Player.Distance then
                            u63.Distance.Visible = true
                            u63.Distance.Text = '[' .. v65 .. ']'

                            local _Distance = u63.Distance

                            if u58.Player.Color ~= 'Rainbow' or not v67 then
                                v67 = u58.Player.Color or Color3.new(1, 1, 1)
                            end

                            _Distance.TextColor3 = v67
                            u63.Distance.Position = UDim2.new(0.5, 0, 0.500999987, u58.Player.Weapon and u63.Weapon.TextBounds.Y + 2 or 1)
                        else
                            u63.Distance.Visible = false
                        end
                        if u58.Player.HealthBar then
                            local v89 = p59.Character.Humanoid.Health / p59.Character.Humanoid.MaxHealth

                            u63.Health.Visible = true
                            u63.Health.bar.BackgroundColor3 = v89 <= 0 and Color3.fromRGB(255, 0, 0) or v89 <= 0.4 and Color3.fromRGB(255, 0, 0):Lerp(Color3.fromRGB(255, 165, 0), v89 / 0.4) or (v89 <= 0.65 and Color3.fromRGB(255, 165, 0):Lerp(Color3.fromRGB(255, 255, 0), (v89 - 0.4) / 0.25) or Color3.fromRGB(255, 255, 0):Lerp(Color3.fromRGB(0, 255, 0), (v89 - 0.65) / 0.35))
                            u63.Health.bar.Size = UDim2.fromScale(1, v89)
                        else
                            u63.Health.Visible = false
                        end
                    else
                        u60:Disconnect()

                        if u63 then
                            u63:Destroy()
                        end
                        if u61 then
                            u61:Disconnect()
                        end

                        p59.Character:SetAttribute('Hasesp', nil)
                    end
                end)
                u61 = p59.Character.AncestryChanged:Connect(function(_, p90)
                    if p90 == nil then
                        u60:Disconnect()
                        u63:Destroy()
                        u61:Disconnect()
                    end
                end)
            end
        else
            return
        end
    end,
    function(p91, p92, p93)
        if not p91:GetAttribute('Hasesp') then
            p91:SetAttribute('Hasesp', true)

            local u94 = nil
            local u95 = nil
            local u96 = math.random(0, 300)
            local u97 = nil

            u94 = _RunService.Stepped:Connect(function()
                u96 = u96 + 1

                if u96 > 300 then
                    u96 = 0
                end

                local _, v98 = _CurrentCamera:WorldToViewportPoint(p91.Position)
                local v99 = math.floor((p91.Position - _CurrentCamera.CFrame.Position).Magnitude)

                if v98 and (u58.Item.Enabled and v99 <= u58.Item.Max_Distance) then
                    if not u97 then
                        u97 = game:GetObjects('rbxassetid://137721379339793')[1]:Clone()
                        u97.Parent = game:GetService('CoreGui')
                        u97.Adornee = p91
                        u97.Title.FontFace = u11
                    end

                    local v100 = Color3.fromHSV(u96 / 300, 1, 1)

                    u97.Enabled = true
                    u97.Title.Text = u58.Item.Distance and p92 .. ' [' .. v99 .. ']' or p92

                    local _Title = u97.Title

                    if p93 ~= 'Rainbow' or not v100 then
                        v100 = p93 or Color3.new(1, 1, 1)
                    end

                    _Title.TextColor3 = v100
                else
                    u94:Disconnect()

                    if u97 then
                        u97:Destroy()
                    end
                    if u95 then
                        u95:Disconnect()
                    end

                    p91:SetAttribute('Hasesp', nil)
                end
            end)
            u95 = p91.AncestryChanged:Connect(function(_, p102)
                if p102 == nil then
                    u94:Disconnect()
                    u97:Destroy()
                    u95:Disconnect()
                end
            end)
        end
    end,
    u58,
}

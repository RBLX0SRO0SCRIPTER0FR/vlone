
local _Structures = plugin:CreateToolbar('Kron Hub'):CreateButton('Structures', 'Export structures', 'rbxassetid://99550526377485')

local function u24()
    local _Structures2 = workspace:FindFirstChild('Structures')
    local u3 = 190000
    local u4 = {}
    local u5 = 1
    local u6 = 0
    local u7 = {}

    local function v10(p8)
        local _CFrameCFramenewsNames = string.format("    {CFrame = CFrame.new(%s), Name = '%s'},\n", tostring(p8.CFrame), p8.Name)

        if u3 < u6 + #_CFrameCFramenewsNames then
            table.insert(u4, u7)

            u7 = {}
            u6 = 0
            u5 = u5 + 1
        end

        table.insert(u7, _CFrameCFramenewsNames)

        u6 = u6 + #_CFrameCFramenewsNames
    end

    local v11, v12, v13 = ipairs(_Structures2:GetChildren())
    local v14 = u7
    local v15 = u4

    while true do
        local v16

        v13, v16 = v11(v12, v13)

        if v13 == nil then
            break
        end
        if v16:IsA('Model') then
            local _Main = v16:FindFirstChild('Main')

            if _Main then
                v10({
                    CFrame = _Main.CFrame,
                    Name = v16.Name,
                })
            end
        end
    end

    table.insert(v15, v14)

    local v18, v19, v20 = ipairs(v15)

    while true do
        local v21

        v20, v21 = v18(v19, v20)

        if v20 == nil then
            break
        end

        local v22 = ('local partTable = {\n' .. table.concat(v21) .. '}\n\n') .. '\r\nlocal previewFolder = workspace:FindFirstChild("BuildsStructures") or Instance.new("Folder", workspace)\r\npreviewFolder.Name = "BuildsStructures"\r\n\r\nfor _, v in pairs(partTable) do\r\n    local part = game.ReplicatedStorage.ClientItemInfo:FindFirstChild(v.Name):FindFirstChildOfClass(\'Model\'):Clone()\r\n    part.Parent = previewFolder\r\n    part:SetPrimaryPartCFrame(v.CFrame)\r\n    part.Name = v.Name\r\n    local treeValue = Instance.new("StringValue", part)\r\n    treeValue.Name = "PurchasedBoxItemName"\r\n    treeValue.Value = v.Name\r\n\r\n    for _, _Part in pairs(part:GetChildren()) do\r\n        if _Part:IsA(\'BasePart\') and _Part.Transparency == 0 then\r\n            _Part.Transparency = 0.6\r\n        end\r\n    end\r\nend\r\n'
        local _Script = Instance.new('Script')

        _Script.Name = 'StructureExport_' .. v20
        _Script.Source = v22
        _Script.Parent = workspace
    end
end

_Structures.Click:Connect(function()
    u24()
end)

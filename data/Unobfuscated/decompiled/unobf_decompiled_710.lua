
local _Parent = script.Parent
local _ScrollingFrame = _Parent:WaitForChild('ScrollHolder'):WaitForChild('ScrollingFrame')
local _ScrollHolder2 = _Parent:WaitForChild('ScrollHolder2')
local v4 = _ScrollHolder2
local u5 = _ScrollHolder2.WaitForChild(v4, 'ScrollingFrame2')
local v6 = _ScrollingFrame
local u7 = _ScrollingFrame.WaitForChild(v6, 'SavedText')
local _Holder = _Parent.Parent.Parent:WaitForChild('Holder')

_Parent.MouseButton1Click:Connect(function()
    local _Text = _Holder.Text

    if _Text ~= '' then
        local v10

        if (function(p11)
            local v12, v13, v14 = ipairs(p11:GetChildren())
            local v15 = 0

            while true do
                local v16

                v14, v16 = v12(v13, v14)

                if v14 == nil then
                    break
                end
                if v16:IsA('TextButton') then
                    v15 = v15 + 1
                end
            end

            return v15
        end)(_ScrollingFrame) >= 16 then
            _ScrollHolder2.Visible = true
            v10 = u5
        else
            v10 = _ScrollingFrame
        end

        local u17 = u7:Clone()

        u17.Parent = v10
        u17.Visible = true
        u17.Name = _Text
        u17.Text = _Text

        u17.MouseButton1Click:Connect(function()
            _Holder.Text = u17.Name
        end)

        _Holder.Text = ''
    end
end)

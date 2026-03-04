
repeat
    task.wait()
until game:IsLoaded()

local _LocalPlayer = game:GetService('Players').LocalPlayer
local _HttpService = game:GetService('HttpService');

(function()
    _LocalPlayer:SetAttribute('ExtraSlots', true)

    local v3 = _HttpService:JSONDecode(_LocalPlayer:GetAttribute('EmoteLoadout') or '[]')

    if #v3 < 5 then
        table.insert(v3, '')
        _LocalPlayer:SetAttribute('EmoteLoadout', _HttpService:JSONEncode(v3))
    end
end)()

local v4 = _LocalPlayer

_LocalPlayer.GetAttributeChangedSignal(v4, 'ExtraSlots'):Connect(function()
    if not _LocalPlayer:GetAttribute('ExtraSlots') then
        _LocalPlayer:SetAttribute('ExtraSlots', true)
    end
end)

local v5 = _LocalPlayer

_LocalPlayer.GetAttributeChangedSignal(v5, 'EmoteLoadout'):Connect(function()
    local v6 = _HttpService:JSONDecode(_LocalPlayer:GetAttribute('EmoteLoadout') or '[]')

    if #v6 < 5 then
        table.insert(v6, '')
        _LocalPlayer:SetAttribute('EmoteLoadout', _HttpService:JSONEncode(v6))
    end
end)
print('Extra Slot Enabled for The Strongest Battlegrounds!')

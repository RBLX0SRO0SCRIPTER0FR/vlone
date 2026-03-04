
local v1 = 'https://raw.githubusercontent.com/IIIlll1ll1/Assets/main/'

local function v5(p2)
    if getcustomasset then
        if isfile(p2) then
            return getcustomasset(p2, true)
        end
        if p2:lower():sub(1, 4) == 'http' then
            local v3 = 'temp_' .. tick() .. '.txt'

            writefile(v3, game:HttpGet(p2))

            local v4 = getcustomasset(v3, true)

            delfile(v3)

            return v4
        end
    else
        game:GetService('Players').LocalPlayer:Kick('\u{60a8}\u{7684}\u{6ce8}\u{5165}\u{5668}\u{4e0d}\u{652f}\u{6301}\u{4f7f}\u{7528} Advanced Logic \u{7834}\u{89e3}!!!!!!!!!! Missing GetNmslId')
    end
end

local v6 = {}
local v7 = {}
local v8 = v5(v1 .. 'Xiaoying_Weng_Empire.png')
local v9 = v5(v1 .. 'Xiaoying_Weng.png')
local v10 = v5(v1 .. 'XiaoYing_Weng_Manface.png')
local v11 = v5(v1 .. 'XiaoYing_Weng_Womanface.png')
local v12 = v5(v1 .. 'XiaoYing_Weng_Xinnianface.png')
local v13 = v5(v1 .. 'XiaoYing_Weng_PerfectFace.jpg')
local v14 = v5(v1 .. 'XiaoYing_Weng_Thinking.jpg')
local v15 = v5(v1 .. 'XiaoYing_Weng_RIP.jpg')
local v16 = v5(v1 .. 'XiaoYing_Weng_GiantZombie.jpg')

v7.Sound = v5(v1 .. '55daysatpeking.mp3')

__set_list(v7, 1, {
    v8,
    v9,
    v10,
    v11,
    v12,
    v13,
    v14,
    v15,
    v16,
})

local v17 = {}
local v18 = v5(v1 .. 'Adolf_Hitler_Colorized.jpg')
local v19 = v5(v1 .. 'Hitler.jpg')
local v20 = v5(v1 .. 'Hitler_Photo.jpg')
local v21 = v5(v1 .. 'Hitler_Photo_Smile.jpg')
local v22 = v5(v1 .. 'Hitler_Photo_Colorized.jpg')
local v23 = v5(v1 .. 'Hitler_Heil.jpg')
local v24 = v5(v1 .. 'Hitler_Speech.jpg')
local v25 = v5(v1 .. 'Flag_Germany.png')
local v26 = v5(v1 .. 'Flag_Germany_Schutzstaffel.png')

v17.Sound = v5(v1 .. 'Erika_Remix.mp3')

__set_list(v17, 1, {
    v18,
    v19,
    v20,
    v21,
    v22,
    v23,
    v24,
    v25,
    v26,
})
__set_list(v6, 1, {v7, v17})

local v27 = v6[math.random(1, #v6)]
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'NIGGA'
_ScreenGui.Parent = game:GetService('CoreGui')

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Parent = _ScreenGui
_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
_ImageLabel.Size = UDim2.new(1, 0, 1.3, 0)
_ImageLabel.ScaleType = 'Fit'
_ImageLabel.Image = v27[math.random(1, #v27)]
_ImageLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

local _Sound = Instance.new('Sound')

_Sound.Parent = game
_Sound.Volume = 10
_Sound.SoundId = v27.Sound
_Sound.Looped = true

_Sound:Play()
pcall(function()
    game:GetService('Players').LocalPlayer.Name = math.random(100, 29683)
    game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.Anchored = true
end)

local v31, v32, v33 = pairs(game:GetService('CoreGui'):GetChildren())

while true do
    local v34

    v33, v34 = v31(v32, v33)

    if v33 == nil then
        break
    end
    if v34:IsA('ScreenGui') and v34.Name ~= 'NIGGA' then
        v34.Enabled = false
    end
end

local v35, v36, v37 = pairs(game:GetService('Players').LocalPlayer.PlayerGui:GetChildren())

while true do
    local v38

    v37, v38 = v35(v36, v37)

    if v37 == nil then
        break
    end
    if v38:IsA('ScreenGui') then
        v38.Enabled = false
    end
end
while task.wait() do
    UserSettings():GetService('UserGameSettings').MasterVolume = 999
    _ImageLabel.Image = v27[math.random(1, #v27)]

    task.wait(math.random(0.1, 0.4))
end

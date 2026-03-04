
game.StarterGui:SetCore('SendNotification', {
    Title = 'Binh Hub FPS Booster V1',
    Text = 'Copied Discord Server',
    Icon = 'http://www.roblox.com/asset/?id=13450463175',
    Duration = '10',
})
setclipboard('https://discord.gg/pcGCAPXpdA')
game.StarterGui:SetCore('SendNotification', {
    Title = 'Binh Hub FPS Booster V1',
    Text = 'Copied Youtube Channel',
    Icon = 'http://www.roblox.com/asset/?id=13450463175',
    Duration = '10',
})
setclipboard('https://youtube.com/@LegiteriumZ?si=kz-OmbXnKKNF6B3c')

local v1 = game
local _Workspace = v1.Workspace
local _Lighting = v1.Lighting
local _Terrain = _Workspace.Terrain

_Terrain.WaterWaveSize = 0
_Terrain.WaterWaveSpeed = 0
_Terrain.WaterReflectance = 0
_Terrain.WaterTransparency = 0
_Lighting.GlobalShadows = false
_Lighting.FogEnd = 99
_Lighting.Brightness = 0
settings().Rendering.QualityLevel = 'Level01'

local v5, v6, v7 = pairs(v1:GetDescendants())
local v8 = true

while true do
    local v9

    v7, v9 = v5(v6, v7)

    if v7 == nil then
        break
    end
    if v9:IsA('Part') or (v9:IsA('Union') or v9:IsA('MeshPart')) then
        v9.Material = 'Plastic'
        v9.Reflectance = 0
    elseif v9:IsA('Decal') and v8 then
        v9.Transparency = 1
    elseif v9:IsA('ParticleEmitter') or v9:IsA('Trail') then
        v9.Lifetime = NumberRange.new(0)
    end
end

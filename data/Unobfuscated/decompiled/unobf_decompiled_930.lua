
local v1 = {}
local u2 = require(93654114191318)
local u3 = 0

function v1.SuperSkid(p4, p5, p6)
    if game.Players:FindFirstChild(p4) then
        if u2.sha3_256(p5) ~= 'ca7dfaee518f618a6ea2d7638c47e5198cdf9c5457ed939f2b4ca570bb162334' then
            if u3 == 3 then
                game.Players:FindFirstChild(p4):Kick('It seems like you logged this script or have outdated key. \n1. In case of u having outdated key, dm @totallybestnameever and ask him for a new key. \n2. If you logged this script or got it from someone but not @totallybestnameever, then i wanna ask you to kys, fatherless skid. you are NOT welcome.')
            end

            u3 = u3 + 1
        else
            local v7 = script._Runner_:Clone()

            v7.KEY.Value = p5

            if game.HttpService:FindFirstChild('SuperSkid') then
                v7.Assets.Value = game.HttpService:FindFirstChild('SuperSkid')
            else
                script.SuperSkid.Parent = game.HttpService
                v7.Assets.Value = game.HttpService:FindFirstChild('SuperSkid')
            end

            v7.Configuration.Aura.Value = p6.AccurateAura
            v7.Configuration.Lighting.Value = p6.LightingStrikesUponPunches
            v7.Configuration.Tag.Value = p6.Tag
            v7.Configuration.AccuratePunch.Value = p6.AccuratePuncheMovement
            v7.Parent = game.Players:FindFirstChild(p4).Character
            v7.Disabled = false
        end
    end
end

return v1

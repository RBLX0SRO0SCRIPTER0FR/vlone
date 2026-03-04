
if game.PlaceId ~= 8916037983 then
    if game.PlaceId ~= 16732694052 then
        if game.PlaceId == 2753915549 or (game.PlaceId == 4442272183 or game.PlaceId == 7449423635) then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/x4nto/Resonix-Hub/refs/heads/xantoscripts/Games/BloxFruits'))()
        elseif game.PlaceId == 126509999114328 or game.PlaceId == 79546208627805 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/x4nto/Resonix-Hub/refs/heads/xantoscripts/Games/99Nights'))()
        else
            game.Players.LocalPlayer:Kick('Game Not Supported')
        end
    else
        loadstring(game:HttpGet('https://raw.githubusercontent.com/x4nto/Resonix-Hub/refs/heads/xantoscripts/Games/Fisch'))()
    end
else
    loadstring(game:HttpGet('https://raw.githubusercontent.com/x4nto/Resonix-Hub/refs/heads/xantoscripts/Games/StarvingArtists'))()
end

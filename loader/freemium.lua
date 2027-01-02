local games = {
    [16732694052] = "https://raw.githubusercontent.com/lexshubnew/game/refs/heads/main/fisch/fischfree.lua",
    [131716211654599] = "https://raw.githubusercontent.com/lexshubnew/game/refs/heads/main/fisch/fischfree.lua",,
}

local currentID = game.PlaceId
local scriptURL = games[currentID]

if scriptURL then
    loadstring(game:HttpGet(scriptURL))()
else
    game.Players.LocalPlayer:Kick("Join discord to check supported game")
end

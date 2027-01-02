local games = {
    [16732694052] = "https://raw.githubusercontent.com/",
    [131716211654599] = "https://raw.githubusercontent.com/albibot69-lgtm/",,
}

local currentID = game.PlaceId
local scriptURL = games[currentID]

if scriptURL then
    loadstring(game:HttpGet(scriptURL))()
else
    game.Players.LocalPlayer:Kick("Join discord to check supported game")
end

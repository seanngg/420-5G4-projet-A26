-- Défi : compter les ennemis éliminés par chaque joueur
-- Script placé dans ServerScriptService

local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")

-- Événement fourni par le système d'armes du gabarit
local evenementElimine = ServerScriptService.Blaster.Events.Eliminated

local function ajouterStats(joueur)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats" -- ce nom exact affiche le tableau des scores
	leaderstats.Parent = joueur

	local eliminations = Instance.new("IntValue")
	eliminations.Name = "Éliminations"
	eliminations.Parent = leaderstats
end

Players.PlayerAdded:Connect(ajouterStats)
-- Les joueurs déjà présents (utile pendant un test dans Studio)
for _, joueur in Players:GetPlayers() do
	ajouterStats(joueur)
end

evenementElimine.Event:Connect(function(joueur, humanoidTouche)
	-- On ne compte que les ennemis, pas les autres joueurs
	if Players:GetPlayerFromCharacter(humanoidTouche.Parent) == nil then
		local stats = joueur:FindFirstChild("leaderstats")
		if stats then
			stats["Éliminations"].Value += 1
		end
	end
end)

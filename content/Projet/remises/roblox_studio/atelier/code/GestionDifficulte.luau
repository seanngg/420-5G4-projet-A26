-- Script « GestionDifficulte » placé dans ServerScriptService
-- Reçoit les demandes des joueurs et change la difficulté pour tout le monde.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Difficulte = require(ReplicatedStorage:WaitForChild("Difficulte"))
local evenement = ReplicatedStorage:WaitForChild("ChangerDifficulte")

-- La difficulté actuelle est un attribut de ReplicatedStorage :
-- le serveur la modifie, et elle est copiée automatiquement chez tous les clients.
ReplicatedStorage:SetAttribute("Difficulte", "Normal")

evenement.OnServerEvent:Connect(function(joueur, niveau)
	-- Ne jamais faire confiance au client : on vérifie la valeur reçue
	if typeof(niveau) ~= "string" or Difficulte.NIVEAUX[niveau] == nil then
		warn(joueur.Name .. " a envoyé une difficulté invalide :", niveau)
		return
	end

	ReplicatedStorage:SetAttribute("Difficulte", niveau)
	print(joueur.Name .. " a choisi la difficulté " .. niveau)
end)

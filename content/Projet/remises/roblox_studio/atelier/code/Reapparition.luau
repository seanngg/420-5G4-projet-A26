-- Réapparition de l'ennemi
-- Script placé dans ServerScriptService

local ServerStorage = game:GetService("ServerStorage")

local modele = ServerStorage:WaitForChild("Ennemi")
local DELAI_REAPPARITION = 3 -- secondes

local function faireApparaitre()
	local ennemi = modele:Clone()
	ennemi.Parent = workspace

	local humanoid = ennemi:WaitForChild("Humanoid")
	humanoid.Died:Connect(function()
		task.wait(DELAI_REAPPARITION)
		ennemi:Destroy()
		faireApparaitre()
	end)
end

faireApparaitre()

-- ModuleScript « Difficulte » placé dans ReplicatedStorage
-- Il est partagé : le serveur (IA, validation) et le client (interface) l'utilisent.

local Difficulte = {}

-- L'ordre d'affichage des boutons (un dictionnaire n'a pas d'ordre)
Difficulte.ORDRE = { "Facile", "Normal", "Difficile" }

Difficulte.NIVEAUX = {
	Facile = {
		vitesse = 10, -- WalkSpeed de l'ennemi (le joueur marche à 20)
		degats = 5, -- points de vie retirés par coup
		delaiAttaque = 1.5, -- secondes entre deux coups
		porteeVision = 50, -- distance de vision, en studs
		angleVision = 90, -- largeur du champ de vision, en degrés
		couleur = Color3.fromRGB(70, 170, 80),
	},
	Normal = {
		vitesse = 14,
		degats = 10,
		delaiAttaque = 1,
		porteeVision = 80,
		angleVision = 120,
		couleur = Color3.fromRGB(220, 160, 40),
	},
	Difficile = {
		vitesse = 18,
		degats = 20,
		delaiAttaque = 0.7,
		porteeVision = 120,
		angleVision = 180,
		couleur = Color3.fromRGB(200, 55, 55),
	},
}

return Difficulte

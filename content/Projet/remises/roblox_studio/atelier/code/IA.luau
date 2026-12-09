-- IA de l'ennemi
-- Script (serveur) placé directement dans le modèle « Ennemi »

local Players = game:GetService("Players")
local PathfindingService = game:GetService("PathfindingService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Difficulte = require(ReplicatedStorage:WaitForChild("Difficulte"))

local ennemi = script.Parent
local humanoid = ennemi:WaitForChild("Humanoid")
local racine = ennemi:WaitForChild("HumanoidRootPart")
local dossierPatrouille = workspace:WaitForChild("Patrouille")

-- Réglages fixes (les autres dépendent de la difficulté, voir le module Difficulte)
local PORTEE_OUIE = 12 -- l'ennemi entend un joueur à moins de 12 studs, même dans son dos
local PORTEE_ATTAQUE = 5 -- distance à partir de laquelle il peut frapper
local DUREE_RECHERCHE = 8 -- secondes de recherche avant d'abandonner
local INTERVALLE = 0.1 -- secondes entre deux décisions de l'IA

-- Le serveur garde le contrôle de la physique de l'ennemi
racine:SetNetworkOwner(nil)

-- Un objet Path réutilisé à chaque calcul de chemin
local chemin = PathfindingService:CreatePath({
	AgentRadius = 2,
	AgentHeight = 5,
	AgentCanJump = true,
})

-- Les rayons ignorent le corps de l'ennemi lui-même
local parametresRayon = RaycastParams.new()
parametresRayon.FilterType = Enum.RaycastFilterType.Exclude
parametresRayon.FilterDescendantsInstances = { ennemi }

-- La « mémoire » de l'ennemi
local etat = nil -- "Patrouille", "Poursuite", "Attaque" ou "Recherche"
local dernierCoup = 0 -- moment du dernier coup porté
local dernierePosition = nil -- dernier endroit où l'ennemi a perçu un joueur
local finRecherche = nil -- moment où l'ennemi abandonnera la recherche
local prochaineFouille = 0 -- moment où il choisira un nouvel endroit à fouiller
local indexPatrouille = 1 -- point de patrouille visé

-- Un symbole au-dessus de la tête montre l'état de l'ennemi
local indicateur = Instance.new("BillboardGui")
indicateur.Size = UDim2.fromOffset(60, 60)
indicateur.StudsOffset = Vector3.new(0, 2.5, 0)
indicateur.AlwaysOnTop = true
indicateur.Parent = ennemi:WaitForChild("Head")

local symbole = Instance.new("TextLabel")
symbole.Size = UDim2.fromScale(1, 1)
symbole.BackgroundTransparency = 1
symbole.Font = Enum.Font.GothamBlack
symbole.TextScaled = true
symbole.TextStrokeTransparency = 0
symbole.Text = ""
symbole.Parent = indicateur

local SYMBOLES = {
	Patrouille = { texte = "", couleur = Color3.new(1, 1, 1) },
	Recherche = { texte = "?", couleur = Color3.fromRGB(255, 200, 0) },
	Poursuite = { texte = "!", couleur = Color3.fromRGB(255, 60, 60) },
	Attaque = { texte = "!!", couleur = Color3.fromRGB(255, 60, 60) },
}

local function changerEtat(nouvelEtat)
	if nouvelEtat ~= etat then
		etat = nouvelEtat
		ennemi:SetAttribute("Etat", etat)
		symbole.Text = SYMBOLES[etat].texte
		symbole.TextColor3 = SYMBOLES[etat].couleur
		print("Ennemi :", etat)
	end
end

-- Partie 9 : les réglages de la difficulté choisie par les joueurs
local function lireReglages()
	local niveau = ReplicatedStorage:GetAttribute("Difficulte")
	return Difficulte.NIVEAUX[niveau] or Difficulte.NIVEAUX.Normal
end

-- Partie 4 : aucun obstacle entre l'ennemi et le personnage?
local function aLigneDeVue(personnage)
	local origine = racine.Position
	local direction = personnage.HumanoidRootPart.Position - origine
	local resultat = workspace:Raycast(origine, direction, parametresRayon)
	return resultat ~= nil and resultat.Instance:IsDescendantOf(personnage)
end

-- Partie 4 : la position est-elle devant l'ennemi, dans son champ de vision?
local function estDansChampDeVision(position, angle)
	local versCible = (position - racine.Position).Unit
	local produit = racine.CFrame.LookVector:Dot(versCible)
	return produit >= math.cos(math.rad(angle / 2))
end

-- Parties 3 et 4 : le joueur vivant le plus proche que l'ennemi voit ou entend
local function percevoir(reglages)
	local cible = nil
	local distanceMin = math.huge

	for _, joueur in Players:GetPlayers() do
		local personnage = joueur.Character
		if personnage then
			local hum = personnage:FindFirstChildOfClass("Humanoid")
			local hrp = personnage:FindFirstChild("HumanoidRootPart")
			if hum and hrp and hum.Health > 0 then
				local distance = (hrp.Position - racine.Position).Magnitude
				local entend = distance <= PORTEE_OUIE
				local voit = distance <= reglages.porteeVision
					and estDansChampDeVision(hrp.Position, reglages.angleVision)
					and aLigneDeVue(personnage)
				if (voit or entend) and distance < distanceMin then
					distanceMin = distance
					cible = personnage
				end
			end
		end
	end

	return cible, distanceMin
end

-- Partie 5 : avancer d'un point de passage vers la destination
local function suivreChemin(destination)
	local ok = pcall(function()
		chemin:ComputeAsync(racine.Position, destination)
	end)

	if not ok or chemin.Status ~= Enum.PathStatus.Success then
		humanoid:MoveTo(destination) -- plan B : ligne droite
		return
	end

	local points = chemin:GetWaypoints()
	local prochain = points[2] -- points[1] est la position actuelle de l'ennemi
	if prochain then
		if prochain.Action == Enum.PathWaypointAction.Jump then
			humanoid.Jump = true
		end
		humanoid:MoveTo(prochain.Position)
	end
end

-- Distance horizontale (on ignore la hauteur)
local function distanceAuSol(position)
	local ecart = position - racine.Position
	return Vector3.new(ecart.X, 0, ecart.Z).Magnitude
end

-- Partie 6 : frapper, au plus une fois par délai d'attaque
local function attaquer(personnage, reglages)
	local maintenant = time()
	if maintenant - dernierCoup >= reglages.delaiAttaque then
		dernierCoup = maintenant
		personnage.Humanoid:TakeDamage(reglages.degats)
		if personnage.Humanoid.Health <= 0 then
			dernierePosition = nil -- joueur éliminé : inutile de le chercher
		end
	end
end

-- Partie 7 : faire le tour des points de patrouille, dans l'ordre de leur nom
local function patrouiller()
	local points = dossierPatrouille:GetChildren()
	if #points == 0 then
		humanoid:MoveTo(racine.Position)
		return
	end
	table.sort(points, function(a, b)
		return a.Name < b.Name
	end)

	if indexPatrouille > #points then
		indexPatrouille = 1
	end
	local point = points[indexPatrouille]

	if distanceAuSol(point.Position) < 4 then
		indexPatrouille += 1 -- point atteint : on vise le suivant
	else
		suivreChemin(point.Position)
	end
end

-- Partie 7 : aller voir la dernière position connue et fouiller autour
local function rechercher()
	if finRecherche == nil then
		finRecherche = time() + DUREE_RECHERCHE
	end

	if time() > finRecherche then
		-- Rien trouvé : l'ennemi oublie et retourne patrouiller
		dernierePosition = nil
		finRecherche = nil
		return
	end

	if distanceAuSol(dernierePosition) > 4 then
		suivreChemin(dernierePosition)
	elseif time() >= prochaineFouille then
		-- Arrivé : marcher vers un endroit au hasard autour, une fois par seconde
		prochaineFouille = time() + 1
		local hasard = Vector3.new(math.random(-8, 8), 0, math.random(-8, 8))
		humanoid:MoveTo(dernierePosition + hasard)
	end
end

-- Partie 7 : quand un joueur le touche, l'ennemi sait d'où vient le tir
local evenementTouche = ServerScriptService:WaitForChild("Blaster"):WaitForChild("Events"):WaitForChild("Tagged")
evenementTouche.Event:Connect(function(joueur, humanoidTouche)
	if humanoidTouche ~= humanoid then
		return
	end
	local personnage = joueur.Character
	local hrp = personnage and personnage:FindFirstChild("HumanoidRootPart")
	if hrp then
		dernierePosition = hrp.Position
		finRecherche = nil
	end
end)

-- Boucle principale : une machine à états à quatre états
while humanoid.Health > 0 do
	local reglages = lireReglages()
	humanoid.WalkSpeed = reglages.vitesse

	local cible, distance = percevoir(reglages)

	if cible then
		-- L'ennemi perçoit un joueur : il mémorise sa position
		dernierePosition = cible.HumanoidRootPart.Position
		finRecherche = nil

		if distance <= PORTEE_ATTAQUE then
			changerEtat("Attaque")
			humanoid:MoveTo(cible.HumanoidRootPart.Position)
			attaquer(cible, reglages)
		else
			changerEtat("Poursuite")
			if aLigneDeVue(cible) then
				humanoid:MoveTo(cible.HumanoidRootPart.Position)
			else
				suivreChemin(cible.HumanoidRootPart.Position)
			end
		end
	elseif dernierePosition then
		changerEtat("Recherche")
		rechercher()
	else
		changerEtat("Patrouille")
		patrouiller()
	end

	task.wait(INTERVALLE)
end

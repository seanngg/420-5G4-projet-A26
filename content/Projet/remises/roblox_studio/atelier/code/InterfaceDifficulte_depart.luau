-- CODE DE DÉPART de l'exercice 9.3
-- LocalScript « InterfaceDifficulte » placé dans StarterPlayer > StarterPlayerScripts
-- La partie 1 (fournie) construit l'interface. Complétez les parties 2 à 4.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Difficulte = require(ReplicatedStorage:WaitForChild("Difficulte"))
local evenement = ReplicatedStorage:WaitForChild("ChangerDifficulte")
local joueur = Players.LocalPlayer

-------------------------------------------------------------------
-- 1. Construire l'interface (fourni)
-------------------------------------------------------------------
local ecran = Instance.new("ScreenGui")
ecran.Name = "InterfaceDifficulte"
ecran.ResetOnSpawn = false -- l'interface reste affichée quand le joueur meurt
ecran.Parent = joueur:WaitForChild("PlayerGui")

-- Bandeau en haut de l'écran : « Difficulté : Normal [M] »
local etiquette = Instance.new("TextLabel")
etiquette.AnchorPoint = Vector2.new(0.5, 0)
etiquette.Position = UDim2.new(0.5, 0, 0, 8)
etiquette.Size = UDim2.fromOffset(280, 36)
etiquette.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
etiquette.BackgroundTransparency = 0.3
etiquette.TextColor3 = Color3.new(1, 1, 1)
etiquette.Font = Enum.Font.GothamBold
etiquette.TextSize = 18
etiquette.Parent = ecran
Instance.new("UICorner").Parent = etiquette

-- Menu au centre de l'écran
local menu = Instance.new("Frame")
menu.AnchorPoint = Vector2.new(0.5, 0.5)
menu.Position = UDim2.fromScale(0.5, 0.5)
menu.Size = UDim2.fromOffset(300, 220)
menu.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
menu.BackgroundTransparency = 0.1
menu.Visible = true -- le menu s'ouvre au début de la partie
menu.Parent = ecran
Instance.new("UICorner").Parent = menu

local titre = Instance.new("TextLabel")
titre.Position = UDim2.fromOffset(0, 10)
titre.Size = UDim2.new(1, 0, 0, 30)
titre.BackgroundTransparency = 1
titre.TextColor3 = Color3.new(1, 1, 1)
titre.Font = Enum.Font.GothamBold
titre.TextSize = 22
titre.Text = "Choisis la difficulté"
titre.Parent = menu

local boutons = {}
for i, niveau in Difficulte.ORDRE do
	local bouton = Instance.new("TextButton")
	bouton.Name = niveau
	bouton.Position = UDim2.fromOffset(20, 50 + (i - 1) * 55)
	bouton.Size = UDim2.new(1, -40, 0, 45)
	bouton.BackgroundColor3 = Difficulte.NIVEAUX[niveau].couleur
	bouton.TextColor3 = Color3.new(1, 1, 1)
	bouton.Font = Enum.Font.GothamBold
	bouton.TextSize = 20
	bouton.Text = niveau
	bouton.Modal = true -- libère la souris tant que le menu est visible
	bouton.Parent = menu
	Instance.new("UICorner").Parent = bouton

	local contour = Instance.new("UIStroke")
	contour.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	contour.Color = Color3.new(1, 1, 1)
	contour.Thickness = 3
	contour.Enabled = false
	contour.Parent = bouton

	boutons[niveau] = bouton
end

-------------------------------------------------------------------
-- 2. Afficher la difficulté actuelle
-------------------------------------------------------------------
-- À COMPLÉTER : écrivez une fonction afficherDifficulte() qui
--   - lit l'attribut "Difficulte" de ReplicatedStorage ("Normal" s'il n'existe pas encore);
--   - écrit « Difficulté : <niveau>   [M] » dans etiquette.Text;
--   - active le contour (bouton.UIStroke.Enabled) seulement sur le bouton choisi.
-- Appelez-la une fois au départ, puis chaque fois que l'attribut change
-- (ReplicatedStorage:GetAttributeChangedSignal("Difficulte")).

-------------------------------------------------------------------
-- 3. Choisir une difficulté : on DEMANDE au serveur de la changer
-------------------------------------------------------------------
-- À COMPLÉTER : pour chaque bouton, quand il est cliqué (événement Activated),
-- envoyez le niveau au serveur avec evenement:FireServer(niveau) et cachez le menu.

-------------------------------------------------------------------
-- 4. Ouvrir ou fermer le menu avec la touche M
-------------------------------------------------------------------
-- À COMPLÉTER : avec UserInputService.InputBegan, inversez menu.Visible quand
-- la touche Enum.KeyCode.M est appuyée. Ignorez les touches déjà traitées par
-- le jeu (deuxième paramètre), par exemple quand le joueur écrit dans le clavardage.

+++
title = "Atelier"
weight = 3
+++

> [!info]
> Vous créez un petit **jeu de tir à la première personne** (FPS) dans Roblox Studio. L'arme est fournie par Roblox; vous programmez un **ennemi contrôlé par une IA** qui fait sa ronde, vous repère, vous poursuit, vous attaque et vous cherche quand vous vous cachez. Vous ajoutez ensuite un **menu de difficulté**.
>
> **Durée estimée :** de 2 h 30 à 3 h. **Préalable :** les [notes de cours](../notes_de_cours/), surtout Luau, les scripts et le modèle client-serveur.

![L'ennemi a repéré le joueur : un point d'exclamation apparaît au-dessus de sa tête](images/10_ennemi_alerte.jpg)

## Objectifs

- Repérer ce qui s'exécute sur le client et sur le serveur dans un gabarit officiel.
- Programmer une IA sous forme de **machine à états** (patrouille, poursuite, attaque, recherche).
- Donner des « sens » à l'ennemi : **champ de vision** (produit scalaire), **ligne de vue** (raycasting) et ouïe.
- Contourner les obstacles avec le **PathfindingService**.
- Faire communiquer le client et le serveur avec un **RemoteEvent**, en validant ce que le client envoie.

Le gabarit de Roblox fournit les armes, l'arène et la caméra. L'atelier fournit le code de départ de chaque partie; vous complétez les endroits marqués `-- À COMPLÉTER`. Le corrigé de chaque partie est caché dans un bloc dépliable, et le projet terminé se télécharge à la fin de la page.

| Partie | Contenu | Durée |
|---|---|---|
| 0 | Installer Roblox Studio | 10 min |
| 1 | Découvrir le gabarit *FPS System* | 15 min |
| 2 | Préparer la scène | 15 min |
| 3 | Trouver le joueur le plus proche | 15 min |
| 4 | Voir et entendre | 20 min |
| 5 | Poursuivre en contournant les obstacles | 20 min |
| 6 | Attaquer | 10 min |
| 7 | Patrouiller et chercher | 25 min |
| 8 | Réapparaître | 10 min |
| 9 | Menu de difficulté (client-serveur) | 25 min |

---

## Partie 0 – Installation

Roblox Studio fonctionne seulement sous **Windows** et **macOS**, et il a besoin d'Internet pour démarrer. Il n'y a pas de version Linux, donc pas de Dockerfile : vous travaillez directement sur votre poste.

1. Créez un compte gratuit sur [roblox.com](https://www.roblox.com/) si vous n'en avez pas.
2. Installez Studio en suivant la page [Roblox Studio setup](https://create.roblox.com/docs/studio/setup), puis connectez-vous.
3. Ouvrez la fenêtre **Output** (**Window > Output**) : vos `print` et vos erreurs y apparaîtront.

> [!note]
> Les captures viennent de Studio en anglais (décembre 2026). Les noms des boutons peuvent varier selon votre langue ou votre version.

---

## Partie 1 – Le gabarit *FPS System*

### Exercice 1.1 – Créer le projet

1. Sur la page d'accueil de Studio, cliquez sur **Templates**, puis sur **FPS System**.
2. Testez avec **F5** : touches **1** et **2** pour changer d'arme, clic gauche pour tirer sur les cibles. Arrêtez avec **Shift + F5**.

![Le gabarit FPS System dans la liste des gabarits de Studio](images/01_gabarit_fps_system.jpg)

### Exercice 1.2 – Lire le code d'un autre

Dans l'**Explorer**, repérez :

| Emplacement | Contenu |
|---|---|
| `StarterPack` | Les armes `AutoBlaster` et `Blaster`. Leurs réglages (dégâts, chargeur) sont des **attributs**, dans **Properties**. |
| `ReplicatedStorage > Blaster` | Les modules de l'arme, surtout utilisés par le client. |
| `ServerScriptService > Blaster` | Le script serveur qui **valide** chaque tir et applique les dégâts. |
| `Workspace > Targets` | Les cibles : des modèles qui contiennent un `Humanoid`. |

Ouvrez `ServerScriptService > Blaster > Scripts > Blaster` et `ReplicatedStorage > Blaster > Utility > canPlayerDamageHumanoid`, puis répondez :

**a)** Qui applique les dégâts, le client ou le serveur? Pourquoi?
**b)** Que se passe-t-il si on tire sur un `Humanoid` qui n'appartient à aucun joueur?

{{% expand title="Corrigé 1.2" %}}
**a)** Le **serveur**. Le client envoie la liste des `Humanoid` touchés; le serveur refait ses vérifications (`validateTag` : distance, angle, mur) puis appelle `TakeDamage`. Un tricheur contrôle son client : s'il appliquait les dégâts lui-même, il pourrait toucher tout le monde, même à travers les murs.

**b)** `canPlayerDamageHumanoid` retourne `true` : les dégâts sont permis. C'est ce qui permettra à notre ennemi d'être touché **sans modifier le système d'armes**.
{{% /expand %}}

---

## Partie 2 – Préparer la scène

### Exercice 2.1 – L'ennemi

1. Onglet **Home > Character**, gardez **R15** et cliquez sur **Block Avatar (2012)**. Un modèle `Rig` apparaît.
2. Renommez-le **`Ennemi`**. Dans **Origin**, mettez **Position** = `0, 0.1, -35` et **Orientation** = `0, 180, 0`.
3. Dans `Ennemi > Body Colors`, mettez le torse et les bras en rouge.
4. Vérifiez que `HumanoidRootPart` n'est **pas** ancrée (**Anchored** décoché), sinon l'ennemi ne pourra pas bouger.

![La fenêtre Generate Rig, ouverte avec le bouton Character](images/02_generer_rig.jpg)

> [!warning]
> Prenez un avatar **sans accessoires**. L'arme cherche le `Humanoid` dans le parent de la partie touchée : un tir dans un chapeau ne fait aucun dégât.

### Exercice 2.2 – Un mur et des points de patrouille

1. Insérez une **Part** nommée `Mur` : **Size** = `30, 10, 2`, **Position** = `0, 5, -20`, **Anchored** coché.
2. Dans le `Workspace`, insérez un **Folder** nommé **`Patrouille`**. Ajoutez-y une **Part** `Point1` : **Size** = `2, 0.2, 2`, **Anchored** coché, **CanCollide**, **CanQuery** et **CanTouch** décochés, **Material** = `Neon`, couleur jaune. Dupliquez-la (**Ctrl + D**) pour obtenir quatre points :

| Nom | Position |
|---|---|
| `Point1` | `-17, 0.1, -35` |
| `Point2` | `-17, 0.1, -8` |
| `Point3` | `17, 0.1, -8` |
| `Point4` | `17, 0.1, -35` |

**CanQuery** décoché : les rayons de la partie 4 ignoreront les points.

**Vérification :** lancez le jeu et tirez sur l'ennemi (placez-le temporairement devant le mur). Il perd de la vie, puis tombe en morceaux.

![L'ennemi placé dans l'arène, devant le mur](images/03_ennemi_place.jpg)

---

## Partie 3 – Trouver le joueur le plus proche

L'IA est une **boucle** qui recommence toutes les 0,1 s : elle **perçoit**, **décide**, puis **agit**. La décision dépend de son **état** : c'est une **machine à états finis**. Voici celle que vous allez construire :

```mermaid
stateDiagram-v2
    [*] --> Patrouille
    Patrouille --> Poursuite : voit ou entend un joueur
    Patrouille --> Recherche : est touché par un tir
    Poursuite --> Attaque : le joueur est assez proche
    Attaque --> Poursuite : le joueur s'éloigne
    Poursuite --> Recherche : perd le joueur
    Recherche --> Poursuite : retrouve le joueur
    Recherche --> Patrouille : abandonne après 8 s
    Attaque --> Patrouille : le joueur est éliminé
```

### Exercice 3.1 – Le script de l'IA

Insérez un **Script** (pas un `LocalScript`) nommé **`IA`** dans `Ennemi`. Un `Script` placé dans le `Workspace` s'exécute sur le serveur. Collez ce code de départ et complétez `percevoir`. Pour l'instant, l'ennemi perçoit tout joueur vivant à moins de `porteeVision` studs, même à travers les murs.

```lua
local Players = game:GetService("Players")
local PathfindingService = game:GetService("PathfindingService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local ennemi = script.Parent
local humanoid = ennemi:WaitForChild("Humanoid")
local racine = ennemi:WaitForChild("HumanoidRootPart")
local dossierPatrouille = workspace:WaitForChild("Patrouille")

-- Réglages qui dépendront de la difficulté (partie 9)
local REGLAGES = { vitesse = 14, degats = 10, delaiAttaque = 1, porteeVision = 80, angleVision = 120 }

local PORTEE_OUIE = 12 -- entend un joueur à moins de 12 studs, même dans son dos
local PORTEE_ATTAQUE = 5
local DUREE_RECHERCHE = 8 -- secondes avant d'abandonner une recherche
local INTERVALLE = 0.1 -- secondes entre deux décisions

-- Retourne le personnage vivant le plus proche que l'ennemi perçoit (ou nil), et sa distance
local function percevoir(reglages)
	local cible = nil
	local distanceMin = math.huge
	for _, joueur in Players:GetPlayers() do
		-- À COMPLÉTER : récupérez joueur.Character (peut être nil!), son Humanoid et sa
		-- HumanoidRootPart. Ignorez les morts. Gardez le plus proche à moins de porteeVision.
		-- Distance entre deux Vector3 : (a - b).Magnitude
	end
	return cible, distanceMin
end

while humanoid.Health > 0 do
	local reglages = REGLAGES
	humanoid.WalkSpeed = reglages.vitesse
	local cible, distance = percevoir(reglages)
	if cible then
		print("Je te perçois :", cible.Name, math.floor(distance), "studs")
	end
	task.wait(INTERVALLE)
end
```

**Vérification :** Output affiche votre nom et la distance environ 10 fois par seconde.
**Question :** pourquoi vérifier que `joueur.Character` n'est pas `nil`?

{{% expand title="Corrigé 3.1" %}}
```lua
	for _, joueur in Players:GetPlayers() do
		local personnage = joueur.Character
		if personnage then
			local hum = personnage:FindFirstChildOfClass("Humanoid")
			local hrp = personnage:FindFirstChild("HumanoidRootPart")
			if hum and hrp and hum.Health > 0 then
				local distance = (hrp.Position - racine.Position).Magnitude
				if distance <= reglages.porteeVision and distance < distanceMin then
					distanceMin = distance
					cible = personnage
				end
			end
		end
	end
```
Pendant une réapparition, `joueur.Character` vaut `nil`. Sans la vérification, le script plante (*attempt to index nil*).
{{% /expand %}}

---

## Partie 4 – Voir et entendre

L'ennemi **voit** un joueur s'il est assez proche, **devant** lui (champ de vision) et **sans obstacle** entre eux (ligne de vue). Il **entend** un joueur à moins de `PORTEE_OUIE`, même dans son dos. Il le **perçoit** s'il le voit **ou** l'entend.

**La ligne de vue.** `workspace:Raycast(origine, direction, parametres)` lance un rayon et retourne la première partie touchée. La longueur de `direction` est la longueur du rayon.

**Le champ de vision.** Le **produit scalaire** de deux vecteurs de longueur 1 vaut le **cosinus** de l'angle entre eux : 1 droit devant, 0 sur le côté, -1 derrière. Avec un champ de 120°, le joueur est visible si le produit scalaire entre le regard de l'ennemi (`racine.CFrame.LookVector`) et la direction vers le joueur est ≥ cos(60°) = 0,5.

### Exercice 4.1 – Deux nouveaux sens

Ajoutez ce code **au-dessus** de `percevoir` et complétez-le, puis modifiez `percevoir` pour garder un joueur s'il est vu **ou** entendu.

```lua
local parametresRayon = RaycastParams.new()
parametresRayon.FilterType = Enum.RaycastFilterType.Exclude
parametresRayon.FilterDescendantsInstances = { ennemi } -- le rayon ignore l'ennemi

local function aLigneDeVue(personnage)
	-- À COMPLÉTER : rayon de racine.Position vers personnage.HumanoidRootPart.Position.
	-- Retournez true si la partie touchée fait partie du personnage (IsDescendantOf).
end

local function estDansChampDeVision(position, angle)
	-- À COMPLÉTER : direction (.Unit) vers la position, produit scalaire (:Dot) avec
	-- racine.CFrame.LookVector, comparé à math.cos(math.rad(angle / 2)).
end
```

**Vérification** (l'ennemi ne bouge pas encore) : rien au point d'apparition (le mur vous cache); un message devant l'ennemi; rien derrière lui à plus de 12 studs; un message dans son dos à moins de 12 studs.

{{% expand title="Corrigé 4.1" %}}
```lua
local function aLigneDeVue(personnage)
	local origine = racine.Position
	local direction = personnage.HumanoidRootPart.Position - origine
	local resultat = workspace:Raycast(origine, direction, parametresRayon)
	return resultat ~= nil and resultat.Instance:IsDescendantOf(personnage)
end

local function estDansChampDeVision(position, angle)
	local versCible = (position - racine.Position).Unit
	return racine.CFrame.LookVector:Dot(versCible) >= math.cos(math.rad(angle / 2))
end
```
Dans `percevoir` :
```lua
				local entend = distance <= PORTEE_OUIE
				local voit = distance <= reglages.porteeVision
					and estDansChampDeVision(hrp.Position, reglages.angleVision)
					and aLigneDeVue(personnage)
				if (voit or entend) and distance < distanceMin then
```
On divise l'angle par 2 parce que le champ s'ouvre de chaque côté du regard. On teste la distance en premier : Luau arrête d'évaluer un `and` dès qu'une condition est fausse, ce qui évite de lancer un rayon inutile.
{{% /expand %}}

---

## Partie 5 – Poursuivre en contournant les obstacles

### Exercice 5.1 – Les états (code fourni)

Ajoutez au-dessus de la boucle. Ce code affiche l'état au-dessus de la tête de l'ennemi : rien en patrouille, `?` en recherche, `!` en poursuite, `!!` en attaque.

```lua
racine:SetNetworkOwner(nil) -- le serveur garde le contrôle de la physique de l'ennemi

local etat = nil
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
```

`SetNetworkOwner(nil)` : sinon, Roblox peut confier la physique de l'ennemi au client du joueur le plus proche. Le mouvement serait moins fluide, et un tricheur pourrait le déplacer.

### Exercice 5.2 – Le pathfinding

`humanoid:MoveTo(position)` fait marcher l'ennemi en ligne droite, donc dans le mur. Le **PathfindingService** calcule plutôt un chemin qui contourne les obstacles : une liste de **points de passage** (*waypoints*). Comme le joueur bouge sans arrêt, on recalcule le chemin à chaque décision et on avance seulement vers le **deuxième** point (le premier est la position actuelle).

Ajoutez au-dessus de la boucle et complétez :

```lua
local chemin = PathfindingService:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = true })

local function suivreChemin(destination)
	-- À COMPLÉTER :
	-- 1. chemin:ComputeAsync(racine.Position, destination) dans un pcall (elle peut échouer).
	-- 2. En cas d'échec (erreur ou chemin.Status ~= Enum.PathStatus.Success) :
	--    MoveTo en ligne droite (plan B), puis return.
	-- 3. Sinon, prenez le 2e point de chemin:GetWaypoints(). Si son Action est
	--    Enum.PathWaypointAction.Jump, mettez humanoid.Jump = true. Marchez vers lui.
end
```

Dans la boucle, remplacez le `if cible then ... end` : avec une cible, passez à l'état `Poursuite` et marchez **droit** vers elle si `aLigneDeVue` (c'est plus rapide), sinon utilisez `suivreChemin`. Sans cible, passez à `Patrouille` et restez sur place (`MoveTo(racine.Position)`).

**Vérification :** devant l'ennemi, un `!` apparaît et il vous poursuit. Cachez-vous derrière le mur, à moins de 12 studs : il vous entend et contourne le mur.

{{% expand title="Corrigé 5.2" %}}
```lua
local function suivreChemin(destination)
	local ok = pcall(function()
		chemin:ComputeAsync(racine.Position, destination)
	end)
	if not ok or chemin.Status ~= Enum.PathStatus.Success then
		humanoid:MoveTo(destination) -- plan B : ligne droite
		return
	end
	local prochain = chemin:GetWaypoints()[2]
	if prochain then
		if prochain.Action == Enum.PathWaypointAction.Jump then
			humanoid.Jump = true
		end
		humanoid:MoveTo(prochain.Position)
	end
end
```
Dans la boucle :
```lua
	if cible then
		changerEtat("Poursuite")
		if aLigneDeVue(cible) then
			humanoid:MoveTo(cible.HumanoidRootPart.Position)
		else
			suivreChemin(cible.HumanoidRootPart.Position)
		end
	else
		changerEtat("Patrouille")
		humanoid:MoveTo(racine.Position)
	end
```
Recalculer 10 fois par seconde convient pour quelques ennemis. Pour une destination fixe, la documentation de Roblox suit plutôt tous les points et recalcule seulement sur l'événement `Blocked`.
{{% /expand %}}

---

## Partie 6 – Attaquer

L'ennemi frappe s'il est à `PORTEE_ATTAQUE` ou moins, mais pas plus d'une fois par `delaiAttaque`. Pas de `task.wait(1)` : l'IA serait gelée. On mémorise plutôt le moment du dernier coup avec `time()` (secondes depuis le début de la partie).

```lua
local dernierCoup = 0

local function attaquer(personnage, reglages)
	-- À COMPLÉTER : si delaiAttaque secondes sont passées depuis dernierCoup,
	-- mémorisez le moment présent et appelez Humanoid:TakeDamage(reglages.degats).
end
```

Ajoutez l'état `Attaque` dans la boucle, avant la poursuite. **Vérification :** l'ennemi vous rejoint, le symbole devient `!!` et votre vie baisse de 10 par seconde.

{{% expand title="Corrigé 6" %}}
```lua
local function attaquer(personnage, reglages)
	local maintenant = time()
	if maintenant - dernierCoup >= reglages.delaiAttaque then
		dernierCoup = maintenant
		personnage.Humanoid:TakeDamage(reglages.degats)
	end
end
```
```lua
	if cible then
		if distance <= PORTEE_ATTAQUE then
			changerEtat("Attaque")
			humanoid:MoveTo(cible.HumanoidRootPart.Position)
			attaquer(cible, reglages)
		else
			changerEtat("Poursuite")
			-- (poursuite inchangée)
		end
```
C'est le serveur qui retire la vie : un script du joueur pourrait être modifié par un tricheur pour ne jamais en perdre.
{{% /expand %}}

---

## Partie 7 – Patrouiller et chercher

Notre ennemi reste planté sur place quand il ne voit personne, et il oublie le joueur dès qu'il le perd de vue. On lui donne une **ronde** et une **mémoire**.

### Exercice 7.1 – Mémoire, ronde et recherche

Ajoutez les quatre variables **juste sous** `local dernierCoup = 0`, et les trois fonctions **sous** `attaquer`. Complétez ensuite `patrouiller` et `rechercher`.

> [!warning]
> Une variable `local` doit être déclarée **avant** les fonctions qui l'utilisent. Sinon, la fonction modifie une variable **globale** du même nom, sans aucune erreur.

```lua
local dernierePosition = nil -- dernier endroit où l'ennemi a perçu un joueur
local finRecherche = nil -- moment où il abandonnera la recherche
local prochaineFouille = 0
local indexPatrouille = 1

local function distanceAuSol(position) -- distance horizontale
	local ecart = position - racine.Position
	return Vector3.new(ecart.X, 0, ecart.Z).Magnitude
end

local function patrouiller()
	local points = dossierPatrouille:GetChildren()
	if #points == 0 then return end
	table.sort(points, function(a, b) return a.Name < b.Name end)
	if indexPatrouille > #points then indexPatrouille = 1 end
	local point = points[indexPatrouille]
	-- À COMPLÉTER : à moins de 4 studs du point, visez le suivant; sinon, suivreChemin.
end

local function rechercher()
	if finRecherche == nil then
		finRecherche = time() + DUREE_RECHERCHE
	end
	-- À COMPLÉTER :
	-- 1. Temps écoulé : oubliez le joueur (dernierePosition et finRecherche à nil).
	-- 2. Sinon, à plus de 4 studs de dernierePosition : suivreChemin vers elle.
	-- 3. Sinon, une fois par seconde, MoveTo vers un endroit au hasard autour
	--    (math.random(-8, 8) en X et en Z).
end
```

### Exercice 7.2 – La nouvelle boucle

- Si l'ennemi perçoit un joueur : il mémorise sa position (`dernierePosition`) et remet `finRecherche` à `nil`, puis attaque ou poursuit.
- Sinon, s'il a une `dernierePosition` : état `Recherche`, `rechercher()`.
- Sinon : état `Patrouille`, `patrouiller()`.
- Dans `attaquer`, si le coup élimine le joueur, remettez `dernierePosition` à `nil`.

Enfin, ajoutez ce code (fourni) au-dessus de la boucle. L'arme déclenche l'événement `Tagged` à chaque tir réussi : l'ennemi sait alors d'où vient le tir.

```lua
local evenementTouche = ServerScriptService:WaitForChild("Blaster"):WaitForChild("Events"):WaitForChild("Tagged")
evenementTouche.Event:Connect(function(joueur, humanoidTouche)
	local hrp = joueur.Character and joueur.Character:FindFirstChild("HumanoidRootPart")
	if humanoidTouche == humanoid and hrp then
		dernierePosition = hrp.Position
		finRecherche = nil
	end
end)
```

**Vérification :** l'ennemi fait le tour des points jaunes. Montrez-vous (`!`), puis cachez-vous : `?`, il va voir où il vous a vu, fouille autour et retourne patrouiller après 8 s. Tirez-lui dans le dos de loin : il se retourne et vient vers vous.

{{% expand title="Corrigé 7" %}}
```lua
	-- fin de patrouiller()
	if distanceAuSol(point.Position) < 4 then
		indexPatrouille += 1
	else
		suivreChemin(point.Position)
	end

local function rechercher()
	if finRecherche == nil then
		finRecherche = time() + DUREE_RECHERCHE
	end
	if time() > finRecherche then
		dernierePosition = nil
		finRecherche = nil
	elseif distanceAuSol(dernierePosition) > 4 then
		suivreChemin(dernierePosition)
	elseif time() >= prochaineFouille then
		prochaineFouille = time() + 1
		humanoid:MoveTo(dernierePosition + Vector3.new(math.random(-8, 8), 0, math.random(-8, 8)))
	end
end
```
```lua
while humanoid.Health > 0 do
	local reglages = REGLAGES
	humanoid.WalkSpeed = reglages.vitesse
	local cible, distance = percevoir(reglages)

	if cible then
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
```
Dans `attaquer`, après `TakeDamage` : `if personnage.Humanoid.Health <= 0 then dernierePosition = nil end`.

On trie les points parce que `GetChildren()` ne garantit pas l'ordre. Remarquez que chaque état a sa fonction : la boucle ne fait que **choisir** l'état, ce qui rend la machine facile à faire grandir.
{{% /expand %}}

---

## Partie 8 – Réapparaître

1. Glissez `Ennemi` dans **`ServerStorage`** (laissez `Patrouille` dans le `Workspace`).
2. Dans `ServerScriptService`, créez un **Script** `Reapparition` qui clone le modèle dans le `Workspace` et, quand son `Humanoid` meurt (`Died`), attend 3 s, détruit la copie et en fait apparaître une nouvelle.

**Question :** pourquoi le script `IA` ne s'exécute-t-il pas dans `ServerStorage`, mais s'exécute dans la copie?

{{% expand title="Corrigé 8" %}}
```lua
local modele = game:GetService("ServerStorage"):WaitForChild("Ennemi")

local function faireApparaitre()
	local ennemi = modele:Clone()
	ennemi.Parent = workspace
	ennemi:WaitForChild("Humanoid").Died:Connect(function()
		task.wait(3)
		ennemi:Destroy()
		faireApparaitre()
	end)
end

faireApparaitre()
```
Un `Script` s'exécute seulement dans le `Workspace` ou `ServerScriptService`. Chaque copie placée dans le `Workspace` démarre donc sa propre IA, avec sa propre mémoire.
{{% /expand %}}

---

## Partie 9 – Menu de difficulté

Le menu s'affiche sur le **client**, mais l'ennemi vit sur le **serveur**. Le client **demande** donc le changement avec un `RemoteEvent`. Le serveur valide la demande, puis enregistre la difficulté dans un **attribut** de `ReplicatedStorage`, copié automatiquement chez tous les clients.

![Le menu de difficulté, avec la difficulté actuelle affichée en haut de l'écran](images/09_menu_difficulte.jpg)

```mermaid
sequenceDiagram
    participant C as Client (menu)
    participant S as Serveur
    participant IA as Script IA
    C->>S: ChangerDifficulte:FireServer("Difficile")
    S->>S: vérifie la valeur, puis SetAttribute("Difficulte", "Difficile")
    S-->>C: l'attribut est copié : le menu affiche « Difficile »
    IA->>IA: lit l'attribut à chaque décision
```

### Exercice 9.1 – Mise en place

Dans `ReplicatedStorage`, créez :

- un **ModuleScript** `Difficulte` et collez-y le fichier [Difficulte.luau](code/Difficulte.luau). Il contient les réglages des trois niveaux (Facile, Normal, Difficile). Placé dans `ReplicatedStorage`, il est lisible par le client **et** le serveur;
- un **RemoteEvent** `ChangerDifficulte`.

### Exercice 9.2 – Le serveur valide

Créez un **Script** `GestionDifficulte` dans `ServerScriptService` :

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Difficulte = require(ReplicatedStorage:WaitForChild("Difficulte"))
local evenement = ReplicatedStorage:WaitForChild("ChangerDifficulte")

ReplicatedStorage:SetAttribute("Difficulte", "Normal")

evenement.OnServerEvent:Connect(function(joueur, niveau)
	-- À COMPLÉTER : si niveau n'est pas une chaîne (typeof) ou n'existe pas dans
	-- Difficulte.NIVEAUX, faites un warn et arrêtez. Sinon, changez l'attribut.
end)
```

**Question :** `OnServerEvent` reçoit toujours le joueur en premier paramètre. Pourquoi Roblox ne laisse-t-il pas le client dire qui il est?

### Exercice 9.3 – Le menu (client)

Dans `StarterPlayer > StarterPlayerScripts`, créez un **LocalScript** `InterfaceDifficulte` et collez-y le fichier [InterfaceDifficulte_depart.luau](code/InterfaceDifficulte_depart.luau). Sa partie 1 construit le menu; complétez les parties 2 à 4 : afficher la difficulté actuelle, envoyer le choix au serveur (`FireServer`), ouvrir et fermer le menu avec **M**.

> [!note]
> Le jeu est à la première personne : la souris est bloquée au centre. `Modal = true` sur les boutons la libère tant que le menu est visible.

### Exercice 9.4 – L'IA suit la difficulté

Dans le script `IA`, chargez le module (`require`), ajoutez la fonction ci-dessous au-dessus de la boucle, puis remplacez `local reglages = REGLAGES` par `local reglages = lireReglages()`.

```lua
local function lireReglages()
	local niveau = ReplicatedStorage:GetAttribute("Difficulte")
	return Difficulte.NIVEAUX[niveau] or Difficulte.NIVEAUX.Normal
end
```

**Vérification :** le menu s'ouvre au départ. En **Facile**, l'ennemi est lent et voit à 50 studs; en **Difficile**, il est presque aussi rapide que vous et voit sur 180°. Output affiche *« VotreNom a choisi la difficulté Difficile »*.

{{% expand title="Corrigé 9" %}}
Serveur :
```lua
evenement.OnServerEvent:Connect(function(joueur, niveau)
	if typeof(niveau) ~= "string" or Difficulte.NIVEAUX[niveau] == nil then
		warn(joueur.Name .. " a envoyé une difficulté invalide :", niveau)
		return
	end
	ReplicatedStorage:SetAttribute("Difficulte", niveau)
	print(joueur.Name .. " a choisi la difficulté " .. niveau)
end)
```
Client (parties 2 à 4) :
```lua
local function afficherDifficulte()
	local actuel = ReplicatedStorage:GetAttribute("Difficulte") or "Normal"
	etiquette.Text = "Difficulté : " .. actuel .. "   [M]"
	for niveau, bouton in boutons do
		bouton.UIStroke.Enabled = (niveau == actuel)
	end
end
ReplicatedStorage:GetAttributeChangedSignal("Difficulte"):Connect(afficherDifficulte)
afficherDifficulte()

for niveau, bouton in boutons do
	bouton.Activated:Connect(function()
		evenement:FireServer(niveau)
		menu.Visible = false
	end)
end

UserInputService.InputBegan:Connect(function(entree, traiteParLeJeu)
	if not traiteParLeJeu and entree.KeyCode == Enum.KeyCode.M then
		menu.Visible = not menu.Visible
	end
end)
```
Un tricheur peut appeler `FireServer` avec n'importe quoi (`"Impossible"`, un nombre, une table) : le serveur doit vérifier. Et si le client pouvait dire qui il est, il pourrait se faire passer pour un autre joueur; c'est Roblox qui sait d'où vient le message. Remarquez aussi que le client ne change pas l'étiquette lui-même : il attend l'attribut du serveur. `or Difficulte.NIVEAUX.Normal` couvre le tout début de la partie, avant que le serveur ait créé l'attribut.
{{% /expand %}}

À la fin, votre Explorer devrait ressembler à ceci :

![La structure finale dans l'Explorer](images/11_explorateur_complet.png)

---

## Défis (facultatifs)

- **Compter les éliminations :** l'arme déclenche aussi l'événement `Eliminated`. Affichez le nombre d'ennemis éliminés dans le tableau des joueurs (indice : un dossier nommé `leaderstats` dans le joueur). Corrigé : [Score.luau](code/Score.luau).
- **Animer l'ennemi :** il glisse sans bouger les jambes, car son script `Animate` est un `LocalScript`, qui ne s'exécute pas dans le `Workspace`. Collez cette ligne dans la barre de commande (**Window > Script > Command Bar**) pour le convertir en `Script` avec `RunContext = Client` :

```lua
local e = workspace:FindFirstChild("Ennemi") or game.ServerStorage.Ennemi local old = e.Animate local s = Instance.new("Script") s.Name = "Animate" s.RunContext = Enum.RunContext.Client s.Source = old.Source for _, c in old:GetChildren() do c.Parent = s end old:Destroy() s.Parent = e
```

- **Plusieurs ennemis**, un **curseur** de difficulté de 1 à 10, ou une difficulté que seul le premier joueur peut changer (vérifiée sur le serveur).

---

## Problèmes fréquents

| Symptôme | Solution |
|---|---|
| L'ennemi ne bouge pas, ou erreur avec `SetNetworkOwner`. | Décochez **Anchored** sur ses parties. Vérifiez que `IA` est un `Script`, pas un `LocalScript`. |
| *Infinite yield possible on ... WaitForChild("Patrouille")* | Le dossier `Patrouille` doit être dans le `Workspace`, avec ce nom exact. |
| Les tirs ne lui font aucun dégât. | Utilisez un avatar sans accessoires (**Block Avatar**). |
| On ne peut pas cliquer sur les boutons du menu. | `Modal = true` sur les boutons; le `LocalScript` doit être dans `StarterPlayerScripts`. |
| Avertissement orange *ContentId ... failed* dans Output. | Il vient du gabarit, pas de votre code. Ignorez-le. |

---

## Corrigé complet

- **Le projet Studio terminé :** [AtelierFPS_corrige.rbxl](code/AtelierFPS_corrige.rbxl). Double-cliquez pour l'ouvrir dans Studio.
- **Les scripts :** [IA.luau](code/IA.luau) (dans `Ennemi`), [Reapparition.luau](code/Reapparition.luau) et [GestionDifficulte.luau](code/GestionDifficulte.luau) (dans `ServerScriptService`), [Difficulte.luau](code/Difficulte.luau) (dans `ReplicatedStorage`), [InterfaceDifficulte.luau](code/InterfaceDifficulte.luau) (dans `StarterPlayerScripts`) et [Score.luau](code/Score.luau).

Ces fichiers sont aussi dans le dépôt Git, dans `content/Projet/remises/roblox_studio/atelier/code/`.

---

## Références

- [Templates](https://create.roblox.com/docs/resources/templates) – Les gabarits *Laser Tag* et *FPS System*.
- [Rig Generator](https://create.roblox.com/docs/studio/rig-builder) – Insérer un personnage.
- [Raycasting](https://create.roblox.com/docs/workspace/raycasting) – `Raycast` et `RaycastParams`.
- [Character pathfinding](https://create.roblox.com/docs/characters/pathfinding) – `CreatePath`, `ComputeAsync` et points de passage.
- [Remote events and callbacks](https://create.roblox.com/docs/scripting/events/remote) – Communication client-serveur.
- [Humanoid](https://create.roblox.com/docs/reference/engine/classes/Humanoid) et [GuiButton](https://create.roblox.com/docs/reference/engine/classes/GuiButton) – Références de l'API.
- [Roblox Studio setup](https://create.roblox.com/docs/studio/setup) – Installation.

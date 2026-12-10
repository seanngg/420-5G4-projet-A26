+++
title = "Notes de cours"
weight = 2
+++

> [!info]
> Ces notes s'adressent à des étudiants en informatique qui n'ont jamais utilisé Roblox Studio. Elles expliquent les concepts de base de la plateforme et préparent à l'atelier, où vous créerez un petit jeu de tir à la première personne contre un ennemi contrôlé par une IA.

## 1. Introduction à Roblox Studio

### Une partie de Roblox, vue de l'intérieur

Imaginez un joueur qui lance un jeu de tir sur Roblox. Il apparaît dans une arène, ramasse une arme et affronte un ennemi qui le poursuit. Pendant ce temps, beaucoup de choses se passent sans qu'il le voie : un serveur garde le compte des points de vie, des scripts réagissent à chaque tir et l'ennemi calcule le chemin pour rejoindre le joueur.

Tout cela a été construit et programmé dans **Roblox Studio**.

### Qu'est-ce que Roblox Studio ?

Roblox Studio est l'application gratuite qui sert à créer des jeux pour la plateforme Roblox. C'est à la fois :

- **un éditeur 3D**, pour construire le monde du jeu ;
- **un environnement de développement (IDE)**, pour programmer le comportement du jeu ;
- **un outil de test**, pour jouer au jeu directement dans l'éditeur ;
- **un outil de publication**, pour rendre le jeu accessible aux joueurs.

Studio contient le même moteur que celui qui fait tourner les jeux dans l'application Roblox. Ce que vous testez dans l'éditeur se comporte donc comme ce que les joueurs verront sur leurs appareils. 

### Le langage : Luau

Les scripts de Roblox sont écrits en **Luau**, un langage dérivé de Lua 5.1. Si vous connaissez déjà Python ou JavaScript, sa syntaxe vous paraîtra simple. La section 4 présente ce langage en détail.

### Configuration requise

Roblox Studio fonctionne seulement sous **Windows** et **macOS** : 

| | Minimum | Recommandé |
|---|---|---|
| Système d'exploitation | Windows 10 ou macOS 10.14 | Windows 11 ou macOS 14 et plus |
| Mémoire vive | 3 Go | 8 Go |

Il n'existe pas de version officielle pour Linux. C'est pourquoi l'atelier ne peut pas se faire dans un conteneur Docker.

### Un jeu multijoueur par défaut

Un jeu Roblox est **multijoueur dès le départ**. Il fonctionne selon un modèle client-serveur : le jeu tourne sur un serveur de Roblox, et chaque joueur s'y connecte avec son propre appareil. Ce modèle influence la façon de programmer, comme nous le verrons à la section 8.

> 💡 À la partie 0 de l'atelier, vous installerez Roblox Studio; à la partie 1, vous créerez votre premier projet à partir du gabarit *FPS System*.

## 2. L'interface de Studio

Quand vous ouvrez un projet dans Roblox Studio, l'écran est divisé en plusieurs fenêtres. Chacune a un rôle précis, un peu comme les panneaux d'un IDE comme Visual Studio.

![L'interface de Roblox Studio : la Toolbox à gauche, la vue 3D au centre, l'Explorer et Properties à droite, Output en bas](images/01_interface.png)

### Les fenêtres principales

| Fenêtre | Rôle | Comparaison |
|---|---|---|
| **Viewport** (vue 3D) | Affiche le monde du jeu. On y place, déplace et redimensionne les objets. | La zone d'aperçu d'un éditeur visuel |
| **Explorer** | Affiche tous les objets du jeu sous forme d'arborescence. | L'explorateur de fichiers d'un IDE |
| **Properties** | Affiche et modifie les propriétés de l'objet sélectionné (taille, couleur, position, etc.). | L'inspecteur de propriétés |
| **Toolbox** | Donne accès aux modèles, images et sons du Creator Store. | Un gestionnaire de paquets, comme npm |
| **Output** | Affiche les messages des scripts (`print`) et les erreurs. | La console |
| **Éditeur de script** | S'ouvre quand on double-clique sur un script. Offre la coloration syntaxique et l'autocomplétion. | L'éditeur de code |


Si une fenêtre est fermée, vous pouvez la rouvrir à partir des menus de Studio. L'emplacement exact des menus peut varier selon la version.

### L'Explorer et Properties : le duo essentiel

Ces deux fenêtres fonctionnent ensemble. Vous sélectionnez un objet dans l'Explorer, puis vous modifiez ses caractéristiques dans Properties.

Par exemple, pour créer un mur rouge :

1. Ajoutez une **Part** dans le Workspace.
2. Sélectionnez-la dans l'Explorer.
3. Dans Properties, changez sa propriété `Size` pour l'agrandir, sa propriété `Color` pour la rendre rouge, puis cochez `Anchored` pour qu'elle ne tombe pas.

### Tester le jeu

Studio permet de tester le jeu sans le publier : 

- **Play** : lance le jeu avec votre personnage, comme un vrai joueur.
- **Run** : lance la simulation sans personnage, pratique pour observer le comportement des objets.
- **Stop** : arrête le test et revient à l'éditeur.

> [!warning] Attention
> Les modifications faites pendant un test sont perdues quand vous l'arrêtez. Arrêtez toujours le test avant de modifier votre jeu.

> 💡 À la partie 1 de l'atelier, vous testerez le gabarit avec **F5** et parcourrez l'Explorer. À la partie 2, vous utiliserez Properties pour placer l'ennemi, le mur et les points de patrouille (`Position`, `Anchored`, `CanQuery`).

## 3. Le modèle de données

Tout ce qui existe dans un jeu Roblox fait partie d'une seule grande structure : le **modèle de données** (*data model*). C'est une arborescence d'objets qui décrit tout le jeu : le monde 3D, l'éclairage, les scripts, les joueurs, etc. C'est cette arborescence que vous voyez dans l'Explorer.

![L'Explorer affiche le modèle de données : les services de premier niveau et le contenu du Workspace](images/02_modele_donnees.png)

### Les instances

Chaque élément de l'arborescence est une **instance**. Toutes les instances héritent de la classe `Instance`, qui leur donne des éléments communs : 

- des **propriétés** (par exemple `Name` ou `Parent`) ;
- des **méthodes** (par exemple `Destroy()` ou `FindFirstChild()`) ;
- des **événements**, auxquels un script peut réagir (section 6).

Chaque type d'objet ajoute ensuite ses propres caractéristiques. C'est le même principe que l'héritage en programmation orientée objet.

### Les blocs de construction 3D

| Objet | Description |
|---|---|
| `Part` | Une pièce de base : bloc, sphère, cylindre, coin ou coin incliné |
| `MeshPart` | Un modèle 3D importé d'un logiciel comme Blender |
| `Model` | Un groupe d'objets qui forment un tout, comme une chaise ou un personnage |
| `Folder` | Un dossier qui sert seulement à organiser, sans comportement |

### Les services : où placer chaque objet

Les objets de premier niveau de l'arborescence sont des **services**. Roblox s'attend à trouver certains objets dans certains services, car chaque service a un comportement précis.

| Service | Rôle |
|---|---|
| `Workspace` | Contient tout ce qui est affiché dans le monde 3D |
| `ReplicatedStorage` | Contient ce qui doit être partagé entre le serveur et les joueurs |
| `ServerScriptService` | Contient les scripts qui s'exécutent seulement sur le serveur |
| `StarterPack` | Contient les outils donnés à chaque joueur, comme une arme |
| `StarterGui` | Contient l'interface graphique de chaque joueur |
| `Players` | Contient un objet pour chaque joueur connecté |


Pendant une partie, le contenu de `StarterPack` et de `StarterGui` est copié pour chaque joueur qui se connecte.

### Accéder aux objets en code

Dans un script, on parcourt l'arborescence comme des objets imbriqués : 

```lua
local arene = workspace.Arene
local mur = arene:FindFirstChild("Mur")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
```

`game` représente la racine du modèle de données. `GetService()` est la façon recommandée d'accéder à un service.

> 💡 À la partie 1 de l'atelier, vous repérerez les armes dans `StarterPack`, leurs modules dans `ReplicatedStorage` et le script qui valide les tirs dans `ServerScriptService`. À la partie 2, l'ennemi sera un `Model` qui contient un `Humanoid`, et les points de patrouille seront rangés dans un `Folder` du `Workspace`.

## 4. Le langage Luau

**Luau** est le langage de script de Roblox. Il est dérivé de **Lua 5.1**, un langage souvent utilisé dans les jeux vidéo. Roblox l'a enrichi avec de meilleures performances, un système de types optionnel, l'interpolation de chaînes et une syntaxe de boucle simplifiée. Luau est open source.

### Variables et commentaires

```lua
-- Ceci est un commentaire
local nom = "Alex" -- chaîne de caractères
local vie = 100 -- nombre
local enVie = true -- booléen
local arme = nil -- absence de valeur
```

Le mot-clé `local` limite la variable à son bloc. Il est presque toujours préférable de déclarer les variables avec `local`.

### Conditions

```lua
if vie <= 0 then
    print("Le joueur est mort")
elseif vie < 30 then
    print("Vie faible")
else 
    print("Tout va bien")
end
```

Un bloc commence par `then` et se termine par `end`. L'opérateur « différent de » s'écrit `~=`, et non `!=`.

### Fonctions

```lua
local function infligerDegats(vieActuelle, degats)
    return vieActuelle - degats
end

vie = infligerDegats(vie, 25)
print("Vie restante : " .. vie)
```

L'opérateur `..` sert à concaténer des chaînes.

### Les tables

En Luau, la **table** est la seule structure de données. Elle sert à la fois de tableau et de dictionnaire.

```lua
-- Tableau
local armes = {"Pistolet", "Fusil", "Épée"}
print(armes[1])   -- affiche "Pistolet"

-- Dictionnaire
local ennemi = {
    nom = "Zombie",
    vie = 100,
    vitesse = 16,
}
print(ennemi.nom)
```

> [!warning] Attention
> Les tableaux commencent à l'indice **1**, et non à 0 comme en C# ou en JavaScript.

### Boucles

```lua
for i = 1, 3 do
    print("Vague " .. i)
end

for index, arme in armes do
    print(index, arme)
end

```

La deuxième boucle parcourt directement une table. C'est une simplification propre à Luau.

### Typage graduel

Par défaut, Luau est dynamiquement typé. On peut toutefois ajouter des types et activer une vérification plus stricte avec une directive en haut du script : 

```lua
--!strict
local vie: number = 100
local nom: string = "Alex"
```

L'éditeur peut alors détecter certaines erreurs avant l'exécution, comme en TypeScript.

### Comparaison avec C#

| Concept | C# | Luau |
|---|---|---|
| Variable | `int vie = 100;` | `local vie = 100` |
| Condition | `if (vie > 0) { }` | `if vie > 0 then ... end` |
| Différent de | `!=` | `~=` |
| Fonction | `int Calculer() { }` | `local function calculer() ... end` |
| Concaténation | `"a" + "b"` | `"a" .. "b"` |
| Tableau | `string[] armes` | `local armes = {}` |
| Affichage | `Console.WriteLine()` | `print()` |

> 💡 Dans l'atelier, les réglages de l'ennemi sont stockés dans une table (`REGLAGES`), et la partie 3 utilise une boucle `for` sur `Players:GetPlayers()` pour trouver le joueur le plus proche. À la partie 4, l'ordre des conditions dans un `and` évite de lancer un rayon inutile.

## 5. Les scripts

Un **script** est un objet du modèle de données qui contient du code Luau. Contrairement à un projet classique, il n'y a pas de fichiers de code séparés : chaque script est une instance placée quelque part dans l'Explorer. **L'endroit où il est placé** détermine souvent où il s'exécute.

### Les trois types de scripts

| Type | Où il s'exécute | Usage typique |
|---|---|---|
| `Script` | Sur le serveur (ou sur le client, selon sa propriété `RunContext`) | Règles du jeu, dégâts, ennemis |
| `LocalScript` | Seulement sur le client | Interface, caméra, entrées du clavier |
| `ModuleScript` | Là où il est chargé | Code réutilisable, partagé entre plusieurs scripts |

### Script et RunContext

Un `Script` possède une propriété `RunContext` qui indique où il s'exécute :

- **Legacy** : comportement d'origine. Le script s'exécute sur le serveur, mais seulement s'il est placé dans certains conteneurs, comme `ServerScriptService` ou `Workspace`.
- **Server** : le script s'exécute sur le serveur.
- **Client** : le script s'exécute sur le client de chaque joueur.

La documentation récente de Roblox recommande d'utiliser des `Script` avec un `RunContext` explicite plutôt que des `LocalScript`. Vous verrez quand même beaucoup de `LocalScript` dans les tutoriels et les modèles existants.

### Où placer ses scripts

| Conteneur | Ce qu'on y place |
|---|---|
| `ServerScriptService` | Les scripts du serveur, invisibles pour les joueurs |
| `StarterPlayerScripts` | Les scripts du client, copiés pour chaque joueur |
| `ReplicatedStorage` | Les `ModuleScript` partagés entre le serveur et les clients |

> [!warning] Attention
> Un script placé au mauvais endroit peut simplement ne jamais s'exécuter, sans afficher d'erreur. Si rien ne se passe, vérifiez d'abord son emplacement et son `RunContext`.

### Les ModuleScript

Un `ModuleScript` ne s'exécute pas seul. Il retourne une valeur, généralement une table, qu'un autre script charge avec `require()`. C'est l'équivalent d'un module en JavaScript. 

```lua
-- ModuleScript nommé « Config », dans ReplicatedStorage
local Config = {}

Config.DEGATS_ARME = 25
Config.VIE_ENNEMI = 100

return Config
```

```lua
-- Script dans ServerScriptService
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Config)

print("Dégâts de l'arme : " .. Config.DEGATS_ARME)
```

Ainsi, pour changer les dégâts de l'arme, on modifie une seule valeur au lieu de chercher dans tous les scripts.

> 💡 À la partie 3 de l'atelier, l'intelligence de l'ennemi est un `Script` nommé `IA` placé dans le modèle `Ennemi`. Comme son `RunContext` est `Legacy` et qu'il se trouve dans le `Workspace`, il s'exécute sur le serveur. À la partie 9, un `ModuleScript` regroupe les réglages de chaque niveau de difficulté.

## 6. Les événements

Un jeu Roblox ne s'exécute pas de haut en bas comme un programme console. Il **attend que des choses se produisent** : un joueur se connecte, un objet est touché, un personnage meurt. C'est la **programmation événementielle**, comme les événements `click` en JavaScript.

### Se connecter à un événement

Chaque instance possède des événements. Pour réagir à un événement, on lui connecte une fonction avec `:Connect()`. Cette fonction sera appelée chaque fois que l'événement se produit.

```lua
local Players = game:GetService("Players")

local function quandJoueurArrive(joueur)
    print(joueur.Name .. " a rejoint la partie")
end

Players.PlayerAdded:Connect(quandJoueurArrive)
```

Ici, `PlayerAdded` se déclenche chaque fois qu'un joueur se connecte, et Roblox passe le joueur en paramètre à la fonction.

![Le jeu en mode Play : l'ennemi vient d'être vaincu, et Output affiche les messages des événements PlayerAdded et Died](images/06_mode_play_output.png)

### Les événements les plus utilisés

| Événement | Objet | Se déclenche quand… | Paramètre reçu |
|---|---|---|---|
| `Touched` | `Part` | Une autre pièce la touche | La pièce qui touche |
| `PlayerAdded` | `Players` | Un joueur se connecte | Le joueur |
| `PlayerRemoving` | `Players` | Un joueur quitte | Le joueur |
| `Died` | `Humanoid` | Un personnage meurt | Aucun |
| `HealthChanged` | `Humanoid` | La vie d'un personnage change | La nouvelle valeur |

### Exemple : un bloc qui inflige des dégâts

`Touched` reçoit la pièce qui a touché le bloc. Si cette pièce fait partie d'un personnage, son parent contient un `Humanoid`.

```lua
local piege = workspace.Piege

piege.Touched:Connect(function(autrePiece)
    local humanoid = autrePiece.Parent:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.Health = humanoid.Health - 10
    end
end)
```

On peut aussi écrire la fonction directement dans `:Connect()`, comme ici. C'est une fonction anonyme, comme une fonction fléchée en JavaScript.

### Le piège : l'événement qui se répète

`Touched` peut se déclencher **plusieurs fois par seconde** tant que le joueur reste en contact. Le bloc ci-dessus tuerait donc le joueur presque instantanément. La solution est un **délai de récupération** (*debounce*) :

```lua
local enAttente = false

piege.Touched:Connect(function(autrePiece)
    if enAttente then return end

    local humanoid = autrePiece.Parent:FindFirstChild("Humanoid")
    if humanoid then
        enAttente = true
        humanoid.Health = humanoid.Health - 10
        task.wait(1)   -- attend une seconde
        enAttente = false
    end
end)
```

### Arrêter d'écouter

`:Connect()` retourne une connexion. On peut l'arrêter avec `:Disconnect()` quand on n'en a plus besoin, par exemple quand un ennemi meurt.

```lua
local connexion = piege.Touched:Connect(maFonction)
connexion:Disconnect()
```

> 💡 À la partie 6 de l'atelier, l'ennemi attaque au plus une fois par seconde. Comme l'IA tourne dans une seule boucle, un `task.wait(1)` la gèlerait : on mémorise plutôt le moment du dernier coup avec `time()`. À la partie 8, l'événement `Died` déclenche la réapparition de l'ennemi.

## 7. Positions, vecteurs et Humanoid

Pour programmer un ennemi, il faut savoir où il se trouve, où se trouve le joueur et dans quelle direction l'ennemi regarde. Roblox représente tout cela avec des **vecteurs**.

### Vector3 : une position ou une direction

Un `Vector3` contient trois nombres : `X`, `Y` (la hauteur) et `Z`. L'unité de distance de Roblox est le **stud**. La propriété `Position` d'une pièce est un `Vector3`.

```lua
local a = Vector3.new(0, 0, 0)
local b = Vector3.new(3, 0, 4)

local versB = b - a       -- direction de a vers b : (3, 0, 4)
print(versB.Magnitude)    -- 5 : la distance entre a et b
print(versB.Unit)         -- (0.6, 0, 0.8) : même direction, longueur 1
```

| Opération | Résultat | Usage |
|---|---|---|
| `b - a` | Le vecteur qui va de `a` vers `b` | Direction vers le joueur |
| `.Magnitude` | La longueur du vecteur | Distance entre deux objets |
| `.Unit` | Le même vecteur, de longueur 1 | Comparer des directions |

> [!warning] Attention
> L'ordre compte : `b - a` va **de a vers b**. Pour la direction de l'ennemi vers le joueur, on calcule `positionJoueur - positionEnnemi`.

### CFrame : position et orientation

Un `CFrame` (*coordinate frame*) contient une position **et** une orientation. La propriété `CFrame` d'une pièce indique où elle est et comment elle est tournée. `CFrame.LookVector` est un vecteur de longueur 1 qui pointe **devant** la pièce : c'est le regard de l'ennemi.

### Le produit scalaire : devant ou derrière?

Le **produit scalaire** (`:Dot()`) de deux vecteurs de longueur 1 donne le **cosinus** de l'angle entre eux :

| Valeur | Signification |
|---|---|
| `1` | Même direction : le joueur est droit devant |
| `0` | Perpendiculaire : le joueur est sur le côté |
| `-1` | Directions opposées : le joueur est derrière |

```lua
local versJoueur = (positionJoueur - racine.Position).Unit
local alignement = racine.CFrame.LookVector:Dot(versJoueur)

if alignement > 0 then
	print("Le joueur est devant l'ennemi")
end
```

En comparant cette valeur au cosinus d'un angle, on obtient un **champ de vision** en forme de cône.

![Vue de dessus du champ de vision de l'ennemi : un joueur est vu si le produit scalaire entre le regard et la direction vers lui est au moins 0,5](images/05_champ_de_vision.png)

### Le Humanoid

Un personnage Roblox est un `Model` qui contient un objet `Humanoid`. C'est lui qui gère la vie et le déplacement :

| Membre | Rôle |
|---|---|
| `Health` / `MaxHealth` | Points de vie actuels et maximum |
| `WalkSpeed` | Vitesse de marche, en studs par seconde |
| `MoveTo(position)` | Fait marcher le personnage vers une position |
| `TakeDamage(montant)` | Retire des points de vie |
| `Died` | Événement déclenché à la mort (section 6) |

![Le modèle Ennemi dans l'Explorer et les propriétés de son Humanoid : Health, MaxHealth et WalkSpeed](images/03_humanoid.png)

Pour savoir si une pièce touchée appartient à un personnage, on cherche un `Humanoid` dans son parent : `piece.Parent:FindFirstChildOfClass("Humanoid")`.

### Des outils intégrés pour l'IA

Roblox fournit deux services qui évitent de tout programmer soi-même : le **raycasting**, pour savoir ce que l'ennemi peut voir, et le **PathfindingService**, pour savoir par où il peut passer.

#### Le raycasting : y a-t-il un obstacle?

Le produit scalaire dit si le joueur est **devant** l'ennemi, mais pas s'il est **caché** derrière un mur. Pour le savoir, on lance un **rayon** : une ligne invisible qui part d'un point, avance dans une direction et s'arrête sur la première pièce qu'elle rencontre.

`workspace:Raycast(origine, direction, parametres)` reçoit :

- **`origine`** : le point de départ du rayon (un `Vector3`);
- **`direction`** : un `Vector3` dont la **longueur est la longueur du rayon**. Pour viser le joueur, on utilise donc `positionJoueur - origine`;
- **`parametres`** (facultatif) : un objet `RaycastParams` qui indique quoi ignorer.

La méthode retourne un `RaycastResult`, ou `nil` si le rayon n'a rien touché. Le résultat contient entre autres `Instance`, la pièce touchée, et `Position`, le point d'impact.

```lua
local parametres = RaycastParams.new()
parametres.FilterType = Enum.RaycastFilterType.Exclude
parametres.FilterDescendantsInstances = { ennemi } -- le rayon ignore l'ennemi lui-même

local origine = racine.Position
local direction = personnage.HumanoidRootPart.Position - origine
local resultat = workspace:Raycast(origine, direction, parametres)

if resultat and resultat.Instance:IsDescendantOf(personnage) then
	print("Ligne de vue dégagée : l'ennemi voit le joueur")
else
	print("Un obstacle cache le joueur")
end
```

Sans le filtre, le rayon partirait de l'intérieur du corps de l'ennemi et le toucherait en premier. On peut aussi exclure une pièce de tous les rayons en décochant sa propriété `CanQuery`.

> [!tip] Astuce
> Lancer un rayon coûte plus cher qu'un simple calcul de distance. On vérifie donc d'abord la distance et le champ de vision, puis on lance le rayon seulement si c'est nécessaire.

#### Le PathfindingService : par où passer?

`humanoid:MoveTo(position)` fait marcher un personnage **en ligne droite**. Si un mur se trouve entre lui et sa destination, il fonce dans le mur. Le **PathfindingService** calcule plutôt un chemin qui contourne les obstacles, puis le découpe en **points de passage** (*waypoints*) que le personnage suit un à un.

On l'utilise en quatre étapes :

1. **Créer un chemin** avec `PathfindingService:CreatePath()`, en précisant la taille du personnage (`AgentRadius`, `AgentHeight`) et s'il peut sauter (`AgentCanJump`).
2. **Calculer le chemin** avec `chemin:ComputeAsync(depart, arrivee)`. Ce calcul peut échouer, donc on l'appelle dans un `pcall`.
3. **Vérifier le résultat** : `chemin.Status` doit valoir `Enum.PathStatus.Success`. Sinon, il n'existe pas de chemin.
4. **Suivre les points** retournés par `chemin:GetWaypoints()`, dans l'ordre. Chaque point a une `Position` et une `Action`; si l'action est `Enum.PathWaypointAction.Jump`, le personnage doit sauter.

```lua
local PathfindingService = game:GetService("PathfindingService")
local chemin = PathfindingService:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = true })

local ok = pcall(function()
	chemin:ComputeAsync(racine.Position, destination)
end)

if ok and chemin.Status == Enum.PathStatus.Success then
	for _, point in chemin:GetWaypoints() do
		if point.Action == Enum.PathWaypointAction.Jump then
			humanoid.Jump = true
		end
		humanoid:MoveTo(point.Position)
		humanoid.MoveToFinished:Wait() -- attend d'arriver au point
	end
end
```

Cet exemple suit tout le chemin d'un coup, ce qui convient à une cible immobile. Pour poursuivre un joueur qui bouge sans arrêt, on recalcule plutôt le chemin à chaque décision de l'IA et on avance seulement vers le **prochain** point.

> 💡 L'atelier utilise tous ces outils : `.Magnitude` pour trouver le joueur le plus proche (partie 3), `workspace:Raycast` et `LookVector:Dot()` pour la ligne de vue et le champ de vision (partie 4), le PathfindingService pour contourner le mur (partie 5) et `TakeDamage` pour l'attaque (partie 6).

## 8. Le modèle client-serveur

Un jeu Roblox est multijoueur par défaut. Le jeu tourne sur un **serveur** de Roblox, et chaque joueur s'y connecte avec un **client** : son ordinateur, sa console ou son téléphone. Le serveur joue le rôle d'**arbitre** : c'est lui qui détient l'état officiel du jeu.

### Qui fait quoi?

| Côté | Responsabilités | Exemple dans un jeu de tir |
|---|---|---|
| **Serveur** | Règles du jeu, points de vie, IA, sauvegardes | L'IA de l'ennemi, les dégâts, la réapparition |
| **Client** | Affichage, caméra, interface, clavier et souris | La détection du tir, un menu |

```mermaid
flowchart LR
    subgraph S["Serveur (arbitre)"]
        IA["IA de l'ennemi"]
        V["Validation des tirs"]
        D["Dégâts et vie"]
    end
    C1["Client du joueur 1<br/>caméra, interface, tir"]
    C2["Client du joueur 2<br/>caméra, interface, tir"]
    C1 -- "RemoteEvent : demande" --> V
    C2 -- "RemoteEvent : demande" --> V
    V --> D
    S -- "Réplication de l'état" --> C1
    S -- "Réplication de l'état" --> C2
```

### La réplication

La **réplication** garde les clients synchronisés avec le serveur. Quand le serveur modifie une instance (une position, une propriété, un attribut), le changement est copié automatiquement vers tous les clients. L'inverse n'est **pas** vrai : si un client modifie la vie de l'ennemi dans son propre jeu, le serveur et les autres joueurs ne voient rien.

Il existe une exception importante : la **propriété réseau** (*network ownership*). Pour alléger le serveur, Roblox peut confier la simulation physique de certaines pièces non ancrées à un client, par exemple le personnage d'un joueur. Roblox ne peut pas vérifier ces calculs : un tricheur peut donc déplacer les pièces qu'il contrôle. Le serveur peut reprendre le contrôle d'un objet important avec `piece:SetNetworkOwner(nil)`.

### Ne jamais faire confiance au client

Un joueur contrôle entièrement son appareil. Il peut modifier le code de son client et envoyer n'importe quoi au serveur.

> [!warning] Règle d'or
> **Le client demande, le serveur vérifie et décide.** Tout ce qui compte (dégâts, points, achats) se décide sur le serveur.

### Communiquer avec un RemoteEvent

Pour envoyer un message entre le client et le serveur, on utilise un `RemoteEvent`, placé dans `ReplicatedStorage` pour que les deux côtés y aient accès.

| Direction | Envoi | Réception |
|---|---|---|
| Client → serveur | `evenement:FireServer(donnees)` | `evenement.OnServerEvent:Connect(function(joueur, donnees) ... end)` |
| Serveur → un client | `evenement:FireClient(joueur, donnees)` | `evenement.OnClientEvent:Connect(function(donnees) ... end)` |
| Serveur → tous | `evenement:FireAllClients(donnees)` | `evenement.OnClientEvent:Connect(function(donnees) ... end)` |

![Dans l'Explorer : le RemoteEvent et le module partagé dans ReplicatedStorage, le script serveur dans ServerScriptService et le menu dans StarterPlayerScripts](images/04_remoteevent.png)

Côté serveur, **le premier paramètre est toujours le joueur qui a envoyé le message**. Roblox l'ajoute lui-même : le client ne peut pas le falsifier. Les autres paramètres, eux, viennent du client et doivent être vérifiés.

Exemple : un joueur choisit un niveau de difficulté.

```lua
-- Client (LocalScript) : envoie le choix du joueur
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local changerDifficulte = ReplicatedStorage:WaitForChild("ChangerDifficulte")

changerDifficulte:FireServer("Difficile")
```

```lua
-- Serveur (Script dans ServerScriptService) : vérifie avant d'agir
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local changerDifficulte = ReplicatedStorage.ChangerDifficulte

local NIVEAUX_VALIDES = { Facile = true, Normal = true, Difficile = true }

changerDifficulte.OnServerEvent:Connect(function(joueur, niveau)
	if typeof(niveau) ~= "string" or not NIVEAUX_VALIDES[niveau] then
		warn(joueur.Name .. " a envoyé une valeur invalide")
		return
	end
	ReplicatedStorage:SetAttribute("Difficulte", niveau)
end)
```

### Les attributs

Un **attribut** est une valeur personnalisée qu'on ajoute à n'importe quelle instance, comme une propriété maison. Quand le serveur le modifie, le changement est répliqué vers les clients.

```lua
workspace:SetAttribute("Difficulte", "Difficile")   -- écrire
print(workspace:GetAttribute("Difficulte"))         -- lire

-- Réagir à un changement, par exemple pour mettre à jour l'interface
workspace:GetAttributeChangedSignal("Difficulte"):Connect(function()
	print("Nouvelle difficulté :", workspace:GetAttribute("Difficulte"))
end)
```

### Exemple complet : un tir

```mermaid
sequenceDiagram
    participant C as Client du joueur
    participant S as Serveur
    participant A as Autres clients
    C->>C: Le joueur clique (Activated)
    C->>S: FireServer : « j'ai touché l'ennemi »
    S->>S: Vérifie la distance, l'angle et les murs
    S->>S: humanoid:TakeDamage(...)
    S-->>C: Réplication : nouvelle vie de l'ennemi
    S-->>A: Réplication : nouvelle vie de l'ennemi
```

> 💡 À la partie 1 de l'atelier, vous lirez le script serveur du gabarit qui valide chaque tir avant d'appliquer les dégâts. À la partie 5, `racine:SetNetworkOwner(nil)` empêche un client de contrôler la physique de l'ennemi, et l'attribut `Etat` rend son état visible aux clients. À la partie 9, vous créerez un menu de difficulté avec un `RemoteEvent` validé sur le serveur.

## 9. Cas d'utilisation et limites

### À quoi sert Roblox Studio?

- **Jeux multijoueurs** : le serveur, la réplication et l'hébergement sont fournis, sans infrastructure à gérer.
- **Prototypage rapide** : on teste une idée de jeu en quelques heures grâce aux gabarits et aux modèles prêts à l'emploi.
- **Apprentissage de la programmation** : on voit immédiatement le résultat de son code dans un monde 3D.
- **Expériences variées** : simulations, jeux de rôle, mondes éducatifs.

### Les limites

| Limite | Explication |
|---|---|
| Systèmes d'exploitation | Studio fonctionne seulement sous Windows et macOS. |
| Langage | Les jeux se programment en Luau, un langage propre à l'écosystème Roblox. |
| Plateforme | Les jeux tournent sur les serveurs de Roblox et dépendent de ses règles et de ses services. |
| Publication | Un nouveau jeu est privé par défaut, et sa publication publique doit respecter les exigences de Roblox. |
| Sécurité | Le client n'est jamais fiable : chaque action importante doit être validée sur le serveur. |

> 💡 L'atelier illustre le prototypage rapide : grâce au gabarit *FPS System*, les armes, l'arène et la caméra sont déjà prêtes, et vous vous concentrez sur l'IA de l'ennemi.

## Sources

Documentation officielle de Roblox (Creator Hub) :

- [Roblox Studio setup](https://create.roblox.com/docs/studio/setup)
- [Install Roblox Studio](https://create.roblox.com/docs/tutorials/curriculums/studio/install-studio)
- [Roblox Studio](https://create.roblox.com/docs/studio)
- [Onboarding for developers](https://create.roblox.com/docs/onboarding/developers) (source pivot de la veille)
- [Data model](https://create.roblox.com/docs/projects/data-model)
- [Scripting](https://create.roblox.com/docs/scripting)
- [Script types and locations](https://create.roblox.com/docs/scripting/locations)
- [Luau](https://create.roblox.com/docs/luau)
- [Events](https://create.roblox.com/docs/scripting/events)
- [Humanoid (référence de l'API)](https://create.roblox.com/docs/reference/engine/classes/Humanoid)
- [Raycasting](https://create.roblox.com/docs/workspace/raycasting)
- [Character pathfinding](https://create.roblox.com/docs/characters/pathfinding)
- [Client-server runtime](https://create.roblox.com/docs/projects/client-server)
- [Remote events and callbacks](https://create.roblox.com/docs/scripting/events/remote)
- [Attributes](https://create.roblox.com/docs/scripting/attributes)
- [Network ownership](https://create.roblox.com/docs/physics/network-ownership)
- [Publish games and places](https://create.roblox.com/docs/production/publishing/publish-games-and-places)

Langage Luau :

- [luau.org](https://luau.org/)
- [Dépôt luau-lang/luau sur GitHub](https://github.com/luau-lang/luau)
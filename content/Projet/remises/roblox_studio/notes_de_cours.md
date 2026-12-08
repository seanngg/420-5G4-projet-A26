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

Roblox Studio est l'application gratuite qui sert à créer des jeux pour la plateforme Roblox. C'est à la fois:

- **un éditeur 3D**, pour construire le monde du jeu ;
- **un environnement de développement IDE**, pour programmer le comportement du jeu ;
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

> 💡 Vous installerez Roblox Studio et créerez votre premier projet au début de l'atelier.

## 2. L'interface de Studio

Quand vous ouvrez un projet dans Roblox Studio, l'écran est divisé en plusieurs fenêtres. Chacune a un rôle précis, un peu comme les panneaux d'un IDE comme Visual Studio.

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

Ces deux fenêtres fonctionne ensemble. Vous sélectionnez un objet dans l'Explorer, puis vous modifiez ses caractéristiques dans Properties.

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

> 💡 Dans l'exercice 1 de l'atelier, vous utiliserez l'Explorer et Properties pour construire l'arène.

## 3. Le modèle de données

Tout ce qui existe dans un jeu Roblox fait partie d'une seule grande structure : le **modèle de données** (*data model*).

### Les instances

Chque élément de l'aboresence est une **intance**. Toutes les instances héritent de la classe `Instance`, qui leur donne des éléments communs : 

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

> 💡 Dans l'atelier, vous placerez l'arène dans un `Folder` du `Workspace` (exercice 1), l'arme dans `StarterPack` (exercice 2) et l'ennemi sous forme de `Model` (exercice 3).
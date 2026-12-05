+++
title = "Veille technologique"
weight = 1
+++

## Introduction

Roblox Studio est une application gratuite qui permet de créer des jeux en 3D pour la plateforme Roblox. Elle fonctionne sous Windows et macOS, et ses scripts sont écrits en Luau, un langage dérivé de Lua 5.1.

Cette page présente notre veille technologique : notre plan de recherche, nos premiers échanges avec deux LLM, la vérification de leurs sources, une comparaison avec une recherche manuelle, puis les sources retenues pour les notes de cours et pour suivre l'évolution de la plateforme.


## Plan de recherche

**Sujet :** introduction au développement de jeux avec Roblox Studio.

| Dans l'étendue | Hors de l'étendue |
|---|---|
| Interface et objets de Studio | Modélisation 3D avancée |
| Bases du langage Luau | Monétisation |
| Scripts et événements | Optimisation avancée |
| Modèle client-serveur (survol) | Autorité serveur et prédiction côté client |
| Publication d'un jeu | Publicité et analytique |

**Profondeur :** suffisante pour qu'un étudiant de cinquième session puisse créer un petit parcours d'obstacles.

**Questions de recherche :**

1. Qu'est-ce que Roblox Studio et sur quels systèmes fonctionne-t-il ?
2. En quoi Luau diffère-t-il de Lua ?
3. Comment les scripts réagissent-ils aux événements du jeu ?
4. Comment le client et le serveur communiquent-ils ?
5. Quelles sont les limites de la plateforme ?

## Premiers prompts et réponses d'un LLM

### LLM 1

- **Modèle et version :** GPT-6
- **Date :** 12/1/26
- **Recherche web activée :** oui

**Prompt 1 :**

> Je suis étudiant en 5e session en informatique et je ne connais pas Roblox Studio. Explique-moi ses concepts de base, le langage Luau, les scripts, le modèle client-serveur et ses limites. Cite tes sources avec des liens.

**Réponse :**

Résumé – Introduction à Roblox Studio
1. Roblox Studio
- Environnement de développement (IDE) permettant de créer des jeux 3D.
- Permet de construire des environnements, programmer des interactions et créer des interfaces.
- Explorer : affiche les objets du jeu.
- Properties : permet de modifier les propriétés des objets.
- Viewport : affiche le monde 3D.
2. Luau
- Langage de programmation utilisé par Roblox.
- Basé sur Lua 5.1.
- Permet d'utiliser des variables, fonctions, conditions, boucles et tableaux.
- Supporte le typage progressif.
3. Les trois types de scripts
Type	Utilité
Script	Exécute le code côté serveur.
LocalScript	Exécute le code côté client (joueur).
ModuleScript	Permet de réutiliser et partager du code.

4. Architecture client-serveur
- Serveur : gère les règles, les points, les achats et les données.
- Client : gère l'interface, la caméra et les interactions du joueur.
- RemoteEvent : permet une communication sans réponse attendue.
- RemoteFunction : permet une communication avec une réponse attendue.
- Le serveur doit toujours vérifier les actions importantes pour éviter la triche.
5. Les limites de Roblox
- Dépendance à la plateforme Roblox.
- Performance variable selon les appareils.
- Risques de triche et problèmes de sécurité.
- Luau possède des différences avec C# et Java.
- Dépendance aux services et infrastructures de Roblox.
6. Comparaison avec les connaissances en informatique
Informatique traditionnelle	Roblox
Visual Studio	Roblox Studio
C# / JavaScript	Luau
Objets et classes	Instances
Backend Express	Scripts serveur
Frontend React	Scripts client et GUI
Modules	ModuleScripts
Communication API	RemoteEvents


Liens et documentation officielle
1. Roblox Studio – https://create.roblox.com/docs/studio
2. Luau – https://create.roblox.com/docs/luau
3. Scripting – https://create.roblox.com/docs/scripting
4. Client-Server – https://create.roblox.com/docs/projects/client-server
5. RemoteEvents et RemoteFunctions - https://create.roblox.com/docs/scripting/events/remote
6. Data Model – https://create.roblox.com/docs/projects/data-model 
À retenir : Roblox Studio est l'environnement de développement, Luau est le langage de programmation et l'architecture client-serveur permet de gérer les interactions entre les joueurs et le jeu.

{{% expand title="Réponse complète de ChatGPT (prompt 1)" %}}

Introduction à Roblox Studio, Luau et à la programmation de jeux
Puisque tu es étudiant en 5e session en Techniques de l'informatique, je vais faire des liens avec des concepts que tu connais probablement déjà en Java, C#, JavaScript et en développement d'applications.

L'objectif est de comprendre comment Roblox fonctionne du point de vue d'un programmeur, et pas seulement comment construire un jeu.
1. Qu'est-ce que Roblox Studio?






















10














Roblox Studio est un environnement de développement (IDE) qui permet de créer des jeux et des expériences 3D sur la plateforme Roblox.

Tu peux le comparer à Visual Studio, mais conçu pour développer des jeux.

Avec Roblox Studio, tu peux :
- Construire des environnements 3D.
- Ajouter des personnages, des objets et des animations.
- Programmer les interactions avec Luau.
- Créer des interfaces utilisateur.
- Gérer les joueurs et leurs données.
- Tester et publier des jeux multijoueurs.
Les éléments importants de l'interface








create.roblox.com


Élément	Description
Viewport	Espace où tu construis et visualises ton monde 3D.
Explorer	Arborescence de tous les objets du jeu.
Properties	Permet de modifier les propriétés d'un objet.
Toolbox	Permet d'importer des modèles, objets et ressources.
Script Editor	Éditeur où tu écris ton code Luau.

Le concept de Data Model
Un concept très important dans Roblox est le Data Model.

Pense à une structure d'objets comme dans la programmation orientée objet.

Chaque élément de ton jeu est représenté par un objet appelé Instance.

Par exemple :
- Part : un bloc 3D.
- Model : un regroupement d'objets.
- Script : un script.
- Sound : un son.
- Player : un joueur.
Chaque objet possède des propriétés, des méthodes et parfois des événements.

C'est comparable à la façon dont tu manipules des objets en C#.

Documentation - Roblox Creator Hub
2. Le langage Luau
Luau est le langage de programmation utilisé dans Roblox Studio.

Il est dérivé de Lua 5.1, mais Roblox y a ajouté des fonctionnalités, notamment des améliorations de performance et un système de typage progressif.

Si tu connais JavaScript ou Python, tu trouveras probablement Luau assez facile à apprendre.

Documentation - Roblox Creator Hub+1
Comparaison avec les langages que tu connais
Voici quelques exemples :
Concept	C#	Luau
Variable	int age = 20;	local age = 20
Texte	string name	local name = "Sean"
Condition	if (age > 18)	if age > 18 then
Fonction	void Start()	local function start()
Tableau	int[] numbers	local numbers = {1, 2, 3}
Affichage	Console.WriteLine()	print()

Exemple de code Luau
-- Déclarer une variable
local playerName = "Sean"
local playerLevel = 10

-- Créer une fonction
local function greetPlayer()
    print("Bienvenue " .. playerName)
end

-- Condition
if playerLevel >= 10 then
    greetPlayer()
else
    print("Tu dois atteindre le niveau 10.")
end


Quelques différences importantes :
- local déclare une variable locale.
- .. permet de concaténer des chaînes de caractères.
- then commence le bloc d'une condition.
- end termine une condition ou une fonction.
- nil représente l'absence de valeur.
Le typage progressif
Luau est dynamiquement typé par défaut, mais permet aussi de déclarer des types.

Exemple :
local age: number = 20
local name: string = "Sean"
local isPlaying: boolean = true


Tu peux même activer le mode strict :
--!strict

local age: number = 20


Cela permet à l'éditeur de détecter certaines erreurs de types avant l'exécution.

Documentation - Roblox Creator Hub+1
3. Les scripts dans Roblox Studio
Un script est simplement un fichier contenant du code Luau qui permet de donner un comportement à ton jeu.

Par exemple, tu peux programmer :
- Un bouton qui ouvre une porte.
- Un système de points.
- Un inventaire.
- Des ennemis contrôlés par l'intelligence artificielle.
- Un système de sauvegarde.
- Des interactions entre joueurs.
Roblox possède trois types principaux de scripts.
A. Script
Serveur
Un Script exécute du code du côté serveur.

Il est généralement utilisé pour :
- Gérer les points des joueurs.
- Contrôler les règles du jeu.
- Gérer les récompenses.
- Vérifier les actions des joueurs.
Exemple :
-- Ce code s'exécute sur le serveur

local part = workspace.Part

part.BrickColor = BrickColor.new("Really red")


Ce script change la couleur d'un bloc dans le monde du jeu.
B. LocalScript
Client
Un LocalScript exécute du code directement sur l'appareil du joueur.

Il est principalement utilisé pour :
- Gérer les interfaces graphiques.
- Détecter les entrées du clavier.
- Gérer la caméra.
- Jouer des effets visuels locaux.
Exemple :
local player = game.Players.LocalPlayer

print("Bienvenue " .. player.Name)


Ici, LocalPlayer représente le joueur qui utilise actuellement ce client.
C. ModuleScript
Code réutilisable
Un ModuleScript permet de partager du code entre plusieurs scripts.

C'est comparable à une classe utilitaire ou un module en JavaScript.

Exemple :
-- ModuleScript nommé PlayerData

local PlayerData = {}

function PlayerData.GetLevel()
    return 10
end

return PlayerData


Tu peux ensuite utiliser ce module dans un autre script :
local PlayerData = require(game.ServerScriptService.PlayerData)

local level = PlayerData.GetLevel()

print(level)


L'avantage est que tu peux organiser ton code et éviter de répéter les mêmes fonctions partout.

Documentation - Roblox Creator Hub+2
4. Le modèle client-serveur
Concept essentiel
C'est probablement le concept le plus important à comprendre lorsqu'on développe un jeu Roblox multijoueur.

Roblox utilise une architecture client-serveur.

Si tu as déjà développé une application React avec un backend Express, tu connais déjà une architecture assez similaire.








create.roblox.com


A. Le serveur
Le serveur est responsable de gérer l'état officiel du jeu.

Il s'occupe notamment de :
- Les points des joueurs.
- Les règles du jeu.
- Les récompenses.
- Les sauvegardes.
- La validation des actions.
Imagine un jeu dans lequel un joueur ramasse une pièce qui vaut 10 points.

Le serveur doit vérifier que le joueur a réellement ramassé la pièce avant de lui attribuer les points.
B. Le client
Le client représente le jeu exécuté sur l'appareil de chaque joueur.

Chaque joueur possède son propre client.

Il s'occupe notamment de :
- Afficher les graphiques.
- Détecter les mouvements du joueur.
- Gérer les interactions avec l'interface.
- Contrôler la caméra.
- Envoyer des demandes au serveur.
C. Comment communiquent-ils?
Roblox utilise principalement deux mécanismes pour communiquer entre le client et le serveur :
Mécanisme	Fonction
RemoteEvent	Communication sans attendre une réponse.
RemoteFunction	Communication avec une réponse attendue.

Ces objets permettent de transmettre des informations entre les deux environnements.
Exemple concret : acheter un objet
Imagine que tu développes une boutique dans Roblox.

Un joueur clique sur un bouton pour acheter une épée qui coûte 100 pièces.

Voici comment le processus fonctionne :
1. CLIENT

Le joueur clique sur « Acheter ».

LocalScript

RemoteEvent : demande d'achat

2. SERVEUR

Vérifie si le joueur possède 100 pièces.

Script

Si le solde est suffisant

3. SERVEUR

Retire 100 pièces et attribue l'épée.

Mise à jour de l'état répliqué

4. CLIENT

Affiche la nouvelle quantité de pièces et l'épée dans l'inventaire.


Pourquoi ne pas laisser le client gérer les achats?
Parce que le client n'est pas considéré comme fiable.

Un joueur pourrait modifier son propre code local pour essayer de s'attribuer 1 000 000 de pièces.

Le serveur doit donc toujours vérifier les actions importantes.

Règle à retenir : le client demande, le serveur vérifie et décide.

Il faut également valider les données reçues par les RemoteEvents. Roblox ne sécurise pas automatiquement ces communications.

Documentation - Roblox Creator Hub+2
5. Les limites de Roblox Studio
Roblox Studio est un environnement très complet, mais il comporte certaines limitations.
1. Dépendance à la plateforme Roblox
Contrairement à un jeu développé avec Unity ou Unreal Engine, ton jeu est conçu pour fonctionner dans l'écosystème Roblox.

Tu dépends donc de :
- L'infrastructure Roblox.
- Ses règles et politiques.
- Son système de publication.
- Ses fonctionnalités disponibles.
Tu ne contrôles pas entièrement la distribution de ton jeu.
2. Performance
Roblox doit fonctionner sur plusieurs types d'appareils :
- Ordinateurs.
- Téléphones.
- Tablettes.
- Consoles compatibles.
Un jeu trop complexe peut provoquer des ralentissements.

Tu dois donc optimiser les modèles 3D, les scripts, les textures et la physique.
3. Sécurité
Comme les joueurs peuvent modifier leur environnement local, tu dois te protéger contre les exploitations et les tricheries.

Par exemple :
- Ne jamais faire confiance aux valeurs envoyées par le client.
- Vérifier les achats sur le serveur.
- Limiter la fréquence des requêtes.
- Protéger les données importantes.
4. Luau n'est pas C# ou Java
Même si Luau possède plusieurs concepts similaires aux langages que tu connais, il ne possède pas exactement les mêmes fonctionnalités.

Tu dois apprendre :
- Sa syntaxe.
- Son système de types.
- Son fonctionnement avec les objets Roblox.
- Ses événements.
- Son architecture client-serveur.
5. Dépendance aux services Roblox
Les fonctionnalités comme les sauvegardes, les achats et le multijoueur utilisent des services Roblox.

Tu dois respecter leurs limites techniques et leurs conditions d'utilisation.

6. Comparaison avec tes connaissances en informatique
Voici comment tu peux faire des liens avec ce que tu connais déjà :
Ce que tu connais	Équivalent Roblox
Visual Studio	Roblox Studio
C# / JavaScript	Luau
Classe / Objet	Instance
Backend Express	Scripts serveur
Frontend React	Scripts client et GUI
API HTTP	RemoteEvents / RemoteFunctions
Fonctions réutilisables	ModuleScripts
Base de données	DataStoreService

Attention : les RemoteEvents ne sont pas exactement des API HTTP. Ils permettent une communication interne entre les clients et le serveur Roblox.
7. Par où commencer?
Je te recommande cet ordre d'apprentissage :
1. Découvrir Roblox Studio
   
   Apprendre à utiliser Explorer, Properties, Workspace et les objets 3D.
2. Apprendre Luau
   
   Variables, fonctions, conditions, boucles, tableaux et tables.
3. Créer tes premiers scripts
   
   Modifier des objets, détecter des collisions et créer des interactions.
4. Comprendre le client-serveur
   
   Apprendre les Scripts, LocalScripts, ModuleScripts et RemoteEvents.
5. Créer un petit jeu
   
   Par exemple, un jeu dans lequel les joueurs ramassent des pièces et achètent des améliorations.

8. Sources et documentation officielle
Voici les ressources que je te recommande de consulter :
1. Roblox Creator Hub — Documentation générale de Roblox Studio.
2. Luau Documentation — Syntaxe, types et fonctionnalités du langage.
3. Scripting in Roblox — Fonctionnement des scripts.
4. Client-Server Runtime — Architecture client-serveur.
5. Remote Events and Callbacks — Communication entre client et serveur.
6. Data Model — Organisation des objets dans Roblox.

Mon conseil
Avec ton expérience en C#, JavaScript, React et Express, tu as déjà une bonne base pour apprendre Roblox Studio.

La principale difficulté ne sera probablement pas la programmation elle-même, mais plutôt de comprendre comment Roblox organise les objets, les événements et la communication entre les joueurs et le serveur.

Je commencerais par un mini-projet : un jeu où le joueur touche une pièce, gagne 10 points et voit son score augmenter. Tu apprendras les objets, les événements, Luau et le fonctionnement du serveur avec un seul exercice.

{{% /expand %}}

**Prompt 2 :**

> Quelles sont les principales limites de Roblox Studio pour un développeur (systèmes d'exploitation, langage, plateforme, publication) ? Cite tes sources avec des liens.

**Réponse :**

Résumé – Les principales limites de Roblox Studio
1. Systèmes d'exploitation : Roblox Studio fonctionne officiellement sur Windows et macOS, mais ne possède pas de version native officielle pour Linux.

2. Langage : Roblox utilise Luau. Il n'est pas possible d'utiliser directement C#, Java ou JavaScript pour programmer les mécaniques du jeu.

3. Plateforme : Les jeux dépendent de l'écosystème Roblox. Il n'est pas possible d'exporter directement un jeu comme un fichier .exe indépendant.

4. Publication : Roblox impose des règles de contenu, des vérifications et certaines conditions avant de rendre un jeu public.
Sources
- Roblox Studio – https://create.roblox.com/docs/studio/setup
- Luau – https://create.roblox.com/docs/luau
- Roblox – https://create.roblox.com/docs/studio
- Publication des jeux - https://create.roblox.com/docs/production/publishing/publish-games-and-places
Conclusion : Roblox Studio facilite la création de jeux, mais limite la liberté du développeur concernant le langage, les systèmes d'exploitation, la plateforme et la distribution.


{{% expand title="Réponse complète de ChatGPT (prompt 2)" %}}

Les principales limites de Roblox Studio pour un développeur
Roblox Studio est un environnement assez complet pour développer des jeux, mais il impose certaines restrictions concernant les systèmes d'exploitation, le langage de programmation, la plateforme et la publication.

Voici les principales limites à connaître.
1. Systèmes d'exploitation (Windows, macOS, Linux)
- Roblox Studio est officiellement disponible sur Windows et macOS.
- Il n'existe pas de version officielle native de Roblox Studio pour Linux.
- Un développeur utilisant Linux doit donc envisager une solution alternative, comme une machine virtuelle Windows.
- Les jeux Roblox peuvent être joués sur plusieurs types d'appareils, même si Studio ne fonctionne pas sur tous ces systèmes.
Limite principale : le développeur ne peut pas utiliser officiellement Roblox Studio sur tous les systèmes d'exploitation.
2. Langage de programmation (Luau)
- Roblox utilise principalement Luau, un langage dérivé de Lua 5.1.
- Tu ne peux pas programmer directement les scripts du jeu en C#, Java, Python ou JavaScript.
- Luau est principalement conçu pour fonctionner avec le moteur Roblox.
- Il possède son propre système de types et ses propres API.
- Il est possible d'utiliser des éditeurs externes comme Visual Studio Code, mais le code doit toujours être compatible avec Luau.
Limite principale : tu dois apprendre un langage spécifique à Roblox et tu ne peux pas simplement réutiliser tes connaissances en C# ou JavaScript pour programmer directement les mécaniques du jeu. Documentation - Roblox Creator Hub+2


Documentation : Luau
3. Dépendance à la plateforme Roblox
- Les jeux développés avec Roblox Studio fonctionnent dans l'écosystème Roblox.
- Tu dois utiliser le moteur Roblox et ses fonctionnalités.
- Tu ne peux pas exporter ton jeu comme un fichier .exe indépendant pour le distribuer comme un jeu PC traditionnel.
- Tu dépends des serveurs, des services et de l'infrastructure de Roblox.
- Certaines fonctionnalités graphiques sont limitées : par exemple, Roblox ne permet pas de créer des shaders personnalisés.
Limite principale : tu as moins de liberté qu'avec un moteur indépendant comme Unity ou Unreal Engine pour contrôler entièrement ton jeu et sa distribution. Documentation - Roblox Creator Hub+1


Documentation : Roblox – Pour les développeurs expérimentés
4. Publication et distribution
- Tu dois publier ton jeu sur la plateforme Roblox.
- Les jeux sont initialement privés et nécessitent des étapes supplémentaires pour être accessibles au public.
- Roblox impose des règles de contenu et des classifications selon l'âge des joueurs.
- Certaines publications nécessitent une vérification d'âge, une authentification à deux facteurs ou un abonnement/frais selon le public visé.
- Roblox peut modérer ou restreindre un jeu qui ne respecte pas ses règles.
Limite principale : tu ne contrôles pas entièrement la publication et la distribution de ton jeu. Tu dois respecter les exigences et les politiques de Roblox. Documentation - Hub Création Roblox+2


Documentation : Publier des jeux et des expériences
Tableau récapitulatif
Catégorie	Principale limitation
Systèmes d'exploitation	Studio fonctionne officiellement sur Windows et macOS, pas Linux.
Langage	Utilisation de Luau plutôt que C#, Java ou JavaScript pour les scripts du jeu.
Plateforme	Dépendance à Roblox et à son moteur.
Publication	Restrictions, vérifications et règles imposées par Roblox.
Sources officielles
1. Configuration et exigences de Roblox Studio
2. Documentation du langage Luau
3. Architecture et fonctionnement de Roblox
4. Documentation sur la publication
5. Exigences Roblox Kids et Select
Conclusion : Roblox Studio est accessible et puissant pour développer rapidement des jeux multijoueurs, mais ses principales limites sont sa dépendance à Roblox, son langage spécialisé, sa compatibilité limitée pour le développement et son contrôle restreint sur la distribution des jeux.

donne un resume
Résumé – Les principales limites de Roblox Studio
1. Systèmes d'exploitation : Roblox Studio fonctionne officiellement sur Windows et macOS, mais ne possède pas de version native officielle pour Linux.

2. Langage : Roblox utilise Luau. Il n'est pas possible d'utiliser directement C#, Java ou JavaScript pour programmer les mécaniques du jeu.

3. Plateforme : Les jeux dépendent de l'écosystème Roblox. Il n'est pas possible d'exporter directement un jeu comme un fichier .exe indépendant.

4. Publication : Roblox impose des règles de contenu, des vérifications et certaines conditions avant de rendre un jeu public.
Sources
- Roblox Studio – Configuration
- Luau – Documentation
- Roblox – Documentation générale
- Publication des jeux
Conclusion : Roblox Studio facilite la création de jeux, mais limite la liberté du développeur concernant le langage, les systèmes d'exploitation, la plateforme et la distribution.

{{% /expand %}}

**Prompt 3 :**

> Pour chaque source que tu as citée, donne-moi le passage précis de la page qui appuie ton affirmation.

**Réponse :**

Résumé – Limites de Roblox Studio et sources justificatives
1. Systèmes d'exploitation : Roblox Studio est officiellement disponible sur Windows et macOS, mais pas sur Linux.
- Source : Roblox Studio – Configuration
- Passage : « a free application available on Windows and Mac. »
2. Langage : Roblox utilise Luau, un langage dérivé de Lua 5.1, plutôt que C#, Java ou JavaScript pour ses scripts.
- Source : Luau – Documentation
- Passage : « Luau is the scripting language creators use in Roblox Studio. »
3. Plateforme : Les jeux utilisent le moteur Roblox et dépendent de son écosystème.
- Source : Installer Roblox Studio
- Passage : « Studio comes bundled with the Roblox engine. »
4. Publication : Les jeux sont privés par défaut et doivent respecter certaines exigences pour être accessibles au public.
- Source : Publication des jeux
- Passage : « By default, new games are only accessible to you as the creator. »
Conclusion : Roblox Studio limite la liberté du développeur concernant les systèmes d'exploitation, le langage de programmation, la plateforme et les conditions de publication.


{{% expand title="Réponse complète de ChatGPT (prompt 3)" %}}

Passages précis des sources – Limites de Roblox Studio
Voici les passages des pages officielles de Roblox qui permettent de vérifier les affirmations du résumé précédent. Je distingue les passages qui confirment directement une limite de ceux qui nécessitent une interprétation.
1. Systèmes d'exploitation
Source : Roblox Studio – Configuration

Passage exact :
"Create immersive 3D games on Roblox with Roblox Studio, a free application available on Windows and Mac."

La page précise également les systèmes minimums :
"OS Version | Windows 10 | macOS 10.14"

Ce que cela confirme : Roblox Studio est officiellement disponible sur Windows et macOS. Linux n'est pas mentionné parmi les systèmes pris en charge.
2. Langage de programmation
Source : Luau – Documentation officielle

Passage exact :
"Luau is the scripting language creators use in Roblox Studio."

La documentation précise aussi :
"derived from Lua 5.1"

Ce que cela confirme : Roblox utilise Luau, un langage dérivé de Lua 5.1. La documentation officielle des scripts confirme également que les scripts Roblox utilisent Luau.

Source complémentaire : Scripting.
3. Dépendance à la plateforme Roblox
Source : Installer Roblox Studio

Passage exact :
"Studio comes bundled with the Roblox engine that also powers games on the Roblox app."

La documentation continue :
"players interact with the same engine from your development on their personal devices."

Ce que cela confirme : les jeux créés avec Studio utilisent le moteur Roblox et sont exécutés dans son écosystème.

Attention : cette source ne prouve pas directement qu'il est impossible d'exporter un fichier .exe indépendant. Cette affirmation était trop catégorique dans mon précédent résumé.
4. Publication et distribution
Source : Créer et publier des jeux et des lieux

Passage exact :
"By default, new games are only accessible to you as the creator, users with Edit access, and group members with the appropriate roles and permissions."

Un autre passage indique :
"When you are ready to go live to everyone, you can release your game to the public and specify your target audience."

La documentation précise également :
"To release a game to all ages, including Roblox Kids and Select, you must meet all of the previous requirements plus:"

Elle énumère ensuite plusieurs conditions, notamment la vérification d'âge, l'activation de l'authentification à deux facteurs et certaines conditions d'abonnement ou de paiement.

Ce que cela confirme : la publication publique est soumise à des conditions et à des règles définies par Roblox.

Tableau final : affirmation et preuve
Limite	Passage justificatif
Systèmes d'exploitation	Disponible sur Windows et Mac.
Langage	Luau est le langage de script de Roblox Studio.
Plateforme	Studio utilise le moteur Roblox.
Publication	L'accès public nécessite de respecter les exigences de lancement.

Remarque importante : les citations ci-dessus sont des extraits des documentations officielles en anglais. Je les ai conservés dans leur langue originale pour que tu puisses les retrouver facilement dans les pages.

Ce sont les quatre sources les plus pertinentes à utiliser pour justifier ton travail.

{{% /expand %}}

### LLM 2

- **Modèle et version :** Claude Opus 5.5 (Anthropic), dans claude.ai
- **Date :** 1er décembre 2026
- **Recherche web activée :** oui

**Prompt 1 :** identique à celui du LLM 1.

**Réponse :**

Résumé – Roblox Studio pour un étudiant en informatique

**1. Roblox Studio**

- Application gratuite pour créer et publier des jeux 3D sur Roblox.
- Fonctionne sur Windows 10 et plus et sur macOS 10.14 et plus, avec au moins 3 Go de mémoire vive.
- Fenêtres principales : la vue 3D, l'Explorer (hiérarchie des objets), Properties (propriétés de l'objet sélectionné), Output (erreurs et `print`) et la Toolbox (ressources de la communauté).
- Tout le jeu est un arbre d'objets appelé le *data model* : Workspace (monde 3D), ReplicatedStorage (partagé entre le serveur et les clients), ServerScriptService (serveur seulement) et StarterGui (interface du joueur).

**2. Luau**

- Langage de script de Roblox, dérivé de Lua 5.1.
- Typage graduel : on choisit `--!nocheck`, `--!nonstrict` ou `--!strict` sur la première ligne du script.
- Open source, sous licence MIT.
- S'exécute dans un bac à sable : pas d'accès aux fichiers ni aux modules natifs.

**3. Les scripts**

| Type | Utilité |
|---|---|
| Script | S'exécute sur le serveur ou sur le client, selon son emplacement et sa propriété RunContext |
| LocalScript | S'exécute seulement sur le client |
| ModuleScript | Code réutilisable, chargé par d'autres scripts avec `require()` |

- La documentation récente recommande d'utiliser des Scripts avec un RunContext et déconseille les LocalScripts.
- La programmation est événementielle : on réagit aux événements (Touched, PlayerAdded, etc.) avec `Connect()`.

**4. Modèle client-serveur**

- Le serveur est l'autorité finale et synchronise les clients grâce à la réplication.
- Les changements faits par un client ne remontent pas au serveur, sauf la physique des pièces qu'il contrôle.
- RemoteEvent : message à sens unique. RemoteFunction : appel qui attend une réponse (éviter `InvokeClient`).
- Les remotes ne sont pas sécurisés par défaut : le serveur doit valider tout ce que le client envoie.

**5. Limites**

- Pas de version officielle pour Linux.
- Un seul langage possible (Luau), dans un bac à sable.
- Les jeux tournent sur les serveurs de Roblox, toujours avec la dernière version du moteur.
- Requêtes HTTP désactivées par défaut et limitées à 500 par minute par serveur.
- Publication : un jeu est privé par défaut, il faut une vérification de l'âge pour le rendre public aux 16 ans et plus, et une place ne peut pas dépasser 100 Mo.

**Sources**

1. Roblox Studio setup – https://create.roblox.com/docs/studio/setup
2. Luau – https://create.roblox.com/docs/luau
3. Luau sandbox – https://luau.org/sandbox
4. Script types and locations – https://create.roblox.com/docs/scripting/locations
5. Onboarding for developers – https://create.roblox.com/docs/onboarding/developers
6. Client-server runtime – https://create.roblox.com/docs/projects/client-server
7. Remote events and callbacks – https://create.roblox.com/docs/scripting/events/remote
8. In-game HTTP requests – https://create.roblox.com/docs/cloud-services/http-service
9. Publish games and places – https://create.roblox.com/docs/production/publishing/publish-games-and-places

À retenir : Roblox Studio est facile à prendre en main, mais l'emplacement des scripts et la validation côté serveur sont les deux concepts les plus importants à maîtriser.

### Discussion

La réponse du LLM 1 était claire et bien organisée : elle présente les fenêtres de base de Studio, les trois types de scripts et la différence entre RemoteEvent et RemoteFunction, et son tableau de comparaison avec des outils connus (Visual Studio, Express, React) aide à faire des liens rapidement. Par contre, la section sur les limites restait vague (« performance variable selon les appareils », « Luau possède des différences avec C# et Java ») et ne donnait aucun exemple concret, comme l'absence de version Linux ou les conditions de publication. Elle présente aussi les LocalScripts comme un type de script de base, alors que la documentation actuelle recommande plutôt des Scripts avec un RunContext, ce que le LLM 2 a mentionné. Nous avons donc posé le prompt 2 pour obtenir des limites précises par catégorie (systèmes d'exploitation, langage, plateforme, publication), puis le prompt 3 pour vérifier si l'IA pouvait appuyer chaque affirmation avec un passage exact de ses sources, ce qui a préparé l'audit des citations.

## Audit des citations

Pour chaque source citée par le LLM 1, nous avons ouvert le lien et comparé l'affirmation au contenu réel de la page.

| Affirmation de l'IA | Source citée | Le lien fonctionne ? | Verdict | Preuve ou commentaire |
|---|---|---|---|---|
| Roblox Studio fonctionne sur Windows et macOS, mais pas sur Linux. | [Roblox Studio – Configuration](https://create.roblox.com/docs/studio/setup) | Oui | Fidèle | Le passage cité existe : « a free application available on Windows and Mac ». La page ne mentionne pas Linux, mais le centre d'aide de Roblox confirme que Linux n'est pas pris en charge. |
| Roblox utilise Luau plutôt que C#, Java ou JavaScript. | [Luau – Documentation](https://create.roblox.com/docs/luau) | Oui | Extrapolé | Le passage cité existe mot pour mot. Par contre, la page ne parle ni de C#, ni de Java, ni de JavaScript : cette comparaison vient de l'IA. |
| Les jeux dépendent de l'écosystème Roblox et ne peuvent pas être exportés en fichier .exe. | [Installer Roblox Studio](https://create.roblox.com/docs/tutorials/curriculums/studio/install-studio) | Oui | Extrapolé | La phrase « Studio comes bundled with the Roblox engine » existe, mais la page ne dit rien sur l'exportation d'un jeu en .exe. |
| Les jeux sont privés par défaut et doivent respecter certaines exigences pour devenir publics. | [Publication des jeux](https://create.roblox.com/docs/production/publishing/publish-games-and-places) | Oui | Extrapolé | La citation a été raccourcie : la phrase réelle précise que le jeu est aussi accessible aux utilisateurs avec un accès Edit ou Playtest et aux membres du groupe. Les « exigences » ne figurent pas dans ce passage. |
| Un Script s'exécute sur le serveur, un LocalScript sur le client et un ModuleScript sert à réutiliser du code. | [Data Model](https://create.roblox.com/docs/projects/data-model) | Oui | Fidèle | La page décrit ces trois types de scripts et l'endroit où ils s'exécutent. |
| Un RemoteEvent communique sans attendre de réponse, une RemoteFunction attend une réponse, et le serveur doit vérifier les actions importantes. | [RemoteEvents et RemoteFunctions](https://create.roblox.com/docs/scripting/events/remote) | Oui | Fidèle | La page explique ces deux types de communication et recommande de traiter le serveur comme la source de vérité. |

**Conclusion de l'audit :** sur les six affirmations vérifiées, trois sont fidèles, trois sont extrapolées et aucune n'est fausse. Les faits principaux sont exacts, mais l'IA ajoute souvent des conclusions qui ne se trouvent pas dans la source citée, par exemple sur les langages C# et Java ou sur l'exportation en .exe, alors que les pages citées n'en parlent pas. Ces affirmations sont probablement vraies, mais elles ne sont pas prouvées par les sources. Au prompt 3, trois passages sur quatre se trouvent bien dans les pages, mais le quatrième a été raccourci, ce qui en change un peu le sens. Il faut donc toujours ouvrir la source avant de réutiliser une affirmation d'un LLM.


## Comparaison méthodologique

| Critère | LLM 1 | LLM 2 | Recherche manuelle |
|---|---|---|---|
| Temps nécessaire | Environ 60 s | Environ 2 min 30 s, recherche incluse | Environ 30 min |
| Exactitude | Faits principaux exacts, mais 3 affirmations sur 6 extrapolées (voir l'audit) | Affirmations retrouvées dans les pages citées, sauf l'absence de Linux, qui n'est pas dans la page citée | La plus fiable, puisqu'on lit directement les pages officielles |
| Actualité des informations | Aucune date dans la réponse; présente encore les LocalScripts comme un type de base | Plus à jour : RunContext, vérification de l'âge pour publier | Dates visibles sur le forum et le dépôt GitHub |
| Qualité et diversité des sources | 6 liens, tous vers la documentation de Roblox | 9 liens : documentation de Roblox et site de Luau | Documentation officielle, site du langage, dépôt GitHub |
| Éléments manquants | Événements, bac à sable de Luau, conditions précises de publication | Aucune comparaison avec des outils connus, aucune source indépendante de Roblox | Aucune synthèse : l'information est répartie sur plusieurs pages en anglais |

**Notre constat :** les deux LLM ont été beaucoup plus rapides que la recherche manuelle et donnaient une bonne vue d'ensemble, mais il fallait vérifier chaque affirmation, puisque le LLM 1 a extrapolé trois affirmations sur six. Le LLM 2 était plus précis et plus à jour, tandis que le LLM 1 était plus facile à lire grâce à ses comparaisons avec des outils connus. La recherche manuelle était la plus lente, mais c'est la seule qui confirme vraiment l'information; c'est donc elle qui servira à bâtir les notes de cours.

## Source pivot

**Source retenue :** [Onboarding for developers, documentation officielle de Roblox](https://create.roblox.com/docs/onboarding/developers).

Nous avions d'abord pensé à la page [Scripting](https://create.roblox.com/docs/scripting). En la comparant avec la réponse du LLM 1, nous avons constaté qu'elle explique bien Luau et son lien avec Lua 5.1, mais qu'elle ne présente ni les trois types de scripts, ni le modèle client-serveur, ni les RemoteEvents.

La page « Onboarding for developers » couvre beaucoup mieux la synthèse du LLM. Elle s'adresse aux programmeurs qui découvrent Roblox et explique en détail le modèle de données et l'Explorer, les types de scripts, le modèle client-serveur, la réplication et la validation des données reçues du client.

Elle ne traite pas des systèmes d'exploitation ni de la publication. Pour ces deux thèmes, nous utilisons les pages [Roblox Studio setup](https://create.roblox.com/docs/studio/setup) et [Publication des jeux](https://create.roblox.com/docs/production/publishing/publish-games-and-places).

Cette page nuance aussi la réponse du LLM : elle recommande d'éviter les LocalScripts, alors que le LLM les présente comme un des trois types de scripts de base.

## Corpus pour les notes de cours

| Source primaire | Type | Raison du choix |
|---|---|---|
| [Roblox Studio setup](https://create.roblox.com/docs/studio/setup) | Documentation officielle | Installation et configuration requise |
| [Scripting](https://create.roblox.com/docs/scripting) | Documentation officielle | Introduction aux scripts et à Luau |
| [Luau](https://create.roblox.com/docs/luau) | Documentation officielle | Types et syntaxe du langage dans Studio |
| [Client-server runtime](https://create.roblox.com/docs/projects/client-server) | Documentation officielle | Rôles du client et du serveur, réplication |
| [Remote events](https://create.roblox.com/docs/scripting/events/remote) | Documentation officielle | Communication client-serveur et validation |
| [luau.org](https://luau.org/) | Site officiel du langage | Origine de Luau et lien avec Lua |
| [luau-lang/luau](https://github.com/luau-lang/luau) | Dépôt GitHub (licence MIT) | Code source et activité du projet |

**Limite du corpus :** presque toutes ces sources viennent de Roblox ou du projet Luau, créé par Roblox. Elles sont fiables sur le fonctionnement technique, mais pas neutres sur la plateforme elle-même.

## Sources communautaires et YouTube

| Source | Type | Dernière publication | Utilité | Biais ou limite |
|---|---|---|---|---|
| [Developer Forum, annonces](https://devforum.roblox.com/c/updates/45) | Forum officiel | 2 déc. 2026 | Nouveautés et réactions des créateurs | Hébergé par Roblox |
| [AlvinBlox](https://www.youtube.com/c/alvinblox) | Chaîne YouTube | 26 nov. 2026 | Tutoriels pour débuter | Vidéos parfois anciennes |
| [GnomeCode](https://www.youtube.com/channel/UCqtTgteHiP9WkbvYA_ApjZg) | Chaîne YouTube | 8 juil. 2026 | Tutoriels sur des systèmes de jeu précis | Vidéos parfois anciennes |
| [Gnomeland](https://discord.com/servers/gnomeland-189017950496227328) | Serveur Discord | 23 oct. 2026 | Entraide en programmation Luau | Réponses non vérifiées |

### État de la communauté

Le dépôt GitHub de Luau comptait environ 6 000 étoiles et 690 forks à la fin novembre 2026. Roblox publie chaque semaine un récapitulatif de ses nouveautés sur le Developer Forum. Celui du 16 au 20 novembre 2026 annonce notamment l'utilisation de WebGPU pour le jeu sur le Web.

Le Developer Forum est la source la plus active : Roblox y publie des annonces presque chaque semaine, avec des notes de version numérotées (la version 749 le 1er décembre 2026). Les chaînes YouTube publient beaucoup moins souvent : AlvinBlox a publié une vidéo le 26 novembre 2026 après une pause depuis janvier, et GnomeCode n'a rien publié depuis juillet. Le ton des annonces du forum est informatif, et toutes les sources communautaires que nous avons choisies sont en anglais.

## Conclusion

Les LLM sont utiles pour avoir rapidement une vue d'ensemble d'un sujet, mais ils ne remplacent pas la recherche, car plusieurs affirmations étaient extrapolées ou absentes de la page citée. Il faut donc toujours aller lire les sources pour vérifier. Pour les notes de cours, nous allons utiliser surtout la documentation officielle de Roblox et le site de Luau, qui sont les sources les plus fiables sur le fonctionnement de Studio. Nous garderons le Developer Forum pour suivre les nouveautés et les vidéos YouTube pour des exemples, en gardant en tête que leurs dates varient.
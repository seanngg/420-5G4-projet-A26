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

[À REMPLIR : 3 à 5 phrases. Qu'est-ce qui était clair et utile ? Qu'est-ce qui était vague, faux ou absent ? Pourquoi avons-nous posé les prompts 2 et 3 ?]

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
| Temps nécessaire | [À REMPLIR] | [À REMPLIR] | [À REMPLIR] |
| Exactitude | [À REMPLIR] | [À REMPLIR] | [À REMPLIR] |
| Actualité des informations | [À REMPLIR] | [À REMPLIR] | Dates visibles sur le forum et le dépôt GitHub |
| Qualité et diversité des sources | [À REMPLIR] | [À REMPLIR] | Documentation officielle, site du langage, dépôt GitHub |
| Éléments manquants | [À REMPLIR] | [À REMPLIR] | [À REMPLIR] |

**Notre constat :** [À REMPLIR : 2 à 3 phrases. Lequel était le plus rapide ? Le plus exact ? Qu'est-ce que chacun a manqué ?]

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
| [Developer Forum, annonces](https://devforum.roblox.com/c/updates/45) | Forum officiel | [À REMPLIR] | Nouveautés et réactions des créateurs | Hébergé par Roblox |
| [AlvinBlox](https://www.youtube.com/c/alvinblox) | Chaîne YouTube | [À REMPLIR] | Tutoriels pour débuter | Vidéos parfois anciennes |
| [GnomeCode](https://www.youtube.com/channel/UCqtTgteHiP9WkbvYA_ApjZg) | Chaîne YouTube | [À REMPLIR] | Tutoriels sur des systèmes de jeu précis | Vidéos parfois anciennes |
| [Gnomeland](https://discord.com/servers/gnomeland-189017950496227328) | Serveur Discord | [À REMPLIR] | Entraide en programmation Luau | Réponses non vérifiées |

### État de la communauté

Le dépôt GitHub de Luau comptait environ 6 000 étoiles et 690 forks à la fin novembre 2026. Roblox publie chaque semaine un récapitulatif de ses nouveautés sur le Developer Forum. Celui du 16 au 20 novembre 2026 annonce notamment l'utilisation de WebGPU pour le jeu sur le Web.

[À REMPLIR : 2 à 3 phrases sur la fréquence des publications, le ton des discussions et la présence de contenu en français.]

## Conclusion

[À REMPLIR : 3 à 4 phrases. Qu'avons-nous appris sur l'utilisation des LLM pour la recherche ? Quelles sources utiliserons-nous pour les notes de cours ?]
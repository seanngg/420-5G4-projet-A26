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
+++
title = "Veille technologique"
weight = 1
+++

## Introduction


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

- **Modèle et version :** [À REMPLIR : nom exact affiché dans ChatGPT]
- **Date :** [À REMPLIR]
- **Recherche web activée :** oui

**Prompt 1 :**

> Je suis étudiant en 5e session en informatique et je ne connais pas Roblox Studio. Explique-moi ses concepts de base, le langage Luau, les scripts, le modèle client-serveur et ses limites. Cite tes sources avec des liens.

**Réponse :**

[À REMPLIR : coller la réponse complète, avec les liens]

**Prompt 2 :**

> Quelles sont les principales limites de Roblox Studio pour un développeur (systèmes d'exploitation, langage, plateforme, publication) ? Cite tes sources avec des liens.

**Réponse :**

[À REMPLIR : coller la réponse complète]

**Prompt 3 :**

> Pour chaque source que tu as citée, donne-moi le passage précis de la page qui appuie ton affirmation.

**Réponse :**

[À REMPLIR : coller la réponse complète]

### LLM 2

- **Modèle et version :** [À REMPLIR : Gemini ou Claude, nom exact]
- **Date :** [À REMPLIR]
- **Recherche web activée :** oui

**Prompt 1 :** identique à celui du LLM 1.

**Réponse :**

[À REMPLIR : coller la réponse complète d'Arjun]

### Discussion

[À REMPLIR : 3 à 5 phrases. Qu'est-ce qui était clair et utile ? Qu'est-ce qui était vague, faux ou absent ? Pourquoi avons-nous posé les prompts 2 et 3 ?]

## Audit des citations

Pour chaque source citée par le LLM 1, nous avons ouvert le lien et comparé l'affirmation au contenu réel de la page.

| Affirmation de l'IA | Source citée | Le lien fonctionne ? | Verdict | Preuve ou commentaire |
|---|---|---|---|---|
| [À REMPLIR] | [lien] | Oui / Non | Fidèle / Extrapolé / Faux | [section de la page qui le confirme ou le contredit] |
| [À REMPLIR] | [lien] | | | |
| [À REMPLIR] | [lien] | | | |
| [À REMPLIR] | [lien] | | | |

Pour vérifier, nous nous sommes appuyés sur ces faits de la documentation officielle :

- Roblox Studio est offert sur Windows et macOS seulement ([Roblox Studio setup](https://create.roblox.com/docs/studio/setup)).
- Luau est dérivé de Lua 5.1 et possède un système de types graduel ([Luau](https://create.roblox.com/docs/luau)).
- Le serveur Roblox est l'autorité finale sur l'état du jeu ([Client-server runtime](https://create.roblox.com/docs/projects/client-server)).
- Les données reçues du client doivent être validées par le serveur ([Remote events](https://create.roblox.com/docs/scripting/events/remote)).

**Conclusion de l'audit :** [À REMPLIR : combien d'affirmations étaient fidèles, extrapolées ou fausses ? Les passages cités au prompt 3 existaient-ils vraiment ?]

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

**Source retenue :** [Scripting, documentation officielle de Roblox](https://create.roblox.com/docs/scripting).

Cette page présente les scripts, le langage Luau, leurs types et leur emplacement dans le jeu. Elle renvoie aussi vers les pages sur le modèle client-serveur et les événements. Elle reprend donc en détail la plupart des thèmes résumés par les LLM.

[À CONFIRMER : comparer cette page avec la réponse du LLM 1. Si elle ne couvre pas un thème important, le préciser ici.]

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
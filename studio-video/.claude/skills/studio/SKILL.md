---
name: studio
description: Routeur central de STUDIO VIDEO AI - le point d'entrée de toute demande vidéo dans ce dossier. Lit l'état du projet (video-agent/, videos/, BRIEF.md), choisit la bonne compétence (montage de short, vidéo YouTube, clips, B-roll, motion design HyperFrames, médias, scripts, traduction, images, publication) et lui passe la main, en appliquant les règles du studio (aucun script non vérifié, aucun service payant ni publication sans accord). Use when the user says /studio, studio, montage, monte, edit, vidéo, video, short, reel, TikTok, YouTube, motion design, animation, script, publier, or is not sure which video skill to use.
argument-hint: "[ce que vous voulez] [fichier | lien | slug]"
---

# STUDIO VIDEO AI : routeur central

Tu coordonnes les compétences du studio. Tu ne fais pas le travail toi-même : tu choisis **une** compétence propriétaire, tu la charges et tu la suis. Parle à l'utilisateur en français, en messages courts, sans jargon.

Tout se passe dans le dossier `studio-video/` (celui qui contient ce `.claude/`). Lance chaque commande depuis ce dossier.

## 0. Règles du studio (avant toute action)

1. **Aucun script des dépôts sans vérification.** Avant le premier lancement d'un script venant des skills (`setup.mjs`, `engine/*.mjs`, `scripts/*`, `npx hyperframes ...`), lis-le, dis en une ligne ce qu'il fait et ce qu'il télécharge, puis demande l'accord.
2. **Aucune installation sans accord** (brew, apt, winget, pip, npm, npx).
3. **Aucun service payant sans accord explicite**, avec une estimation de coût : Treg, ElevenLabs, HeyGen, HyperFrames cloud, Arcads, OpenAI, Gemini.
4. **Aucune publication** (YouTube, Instagram, TikTok) sans un « oui » donné pour cette vidéo précise.
5. **Ne jamais modifier** `archives/` ni `skills-reference/` : ce sont des références.
6. Les clés vont dans `video-agent/.env` (ignoré par git). Ne jamais les demander dans le chat ni les afficher.

## 1. Reprendre le projet en cours

Applique la première ligne qui correspond :

| État | Action |
|---|---|
| L'utilisateur cite un fichier, un slug ou un projet existant | Continue ce projet avec la compétence qui l'a créé (`video-agent/edits/short-*` → short-editing, `video-agent/edits/youtube-*` → youtube-editing, `videos/<projet>/` ou `hyperframes.json` → hyperframes) |
| `BRIEF.md` existe dans un projet HyperFrames | hyperframes (il lit le brief et reprend le workflow) |
| `video-agent/` absent ou outils jamais vérifiés, et la demande est un montage | studio-setup `tools` d'abord (vérification seule, sans installer), puis la compétence demandée |
| Nouvelle demande | Section 2 |

## 2. Choisir la compétence

Choisis selon le **livrable demandé**, pas un mot isolé.

### Production (moteur short-editing : Node + Chrome + ffmpeg + whisper.cpp)
| Demande | Compétence |
|---|---|
| Une prise face caméra → un short monté (9:16, 1:1, 16:9), sous-titres, coupes, musique | `short-editing` |
| Écran + caméra (deux fichiers) → vidéo YouTube 1080p | `youtube-editing` |
| Une vidéo longue / podcast / lien YouTube → plusieurs shorts | `clips` |
| Mes plans de coupe : indexer, chercher, placer sur un short | `broll` |
| Copier le style de montage d'un reel | `steal` |
| Doubler une prise dans une autre langue avec ma voix | `short-translate` (ElevenLabs, payant) |

### Motion design (HyperFrames : vidéo rendue depuis du HTML)
| Demande | Compétence |
|---|---|
| Toute création motion : promo, explainer, titre animé, montage, slideshow | `hyperframes` (routeur HyperFrames, il choisit le workflow) |
| Vidéo de lancement / promo depuis une URL produit | `product-launch-video` |
| Habiller une interview ou un podcast avec des cartes graphiques (vidéo intacte dessous) | `talking-head-recut` |
| Composition sur mesure, multi-scènes, montage libre | `general-video` |
| Spécialités chargées par les workflows ci-dessus | `hyperframes-core`, `-animation`, `-keyframes`, `-audio`, `-creative`, `-registry`, `-cli` |

### Médias, écriture, images
| Demande | Compétence |
|---|---|
| Musique, bruitages, logos, icônes, voix off, LUT, étalonnage pour un projet HyperFrames | `media-use` |
| Scripts, hooks, idées de la semaine, « humanize » un texte, veille virale | `studio-script` |
| Miniature, couverture, image générée | `codex-images` (CLI Codex + abonnement ChatGPT) |
| Animer une photo en collage papier style Vox | `vox` (CLI Codex) |

### Analyse et diffusion (services externes, souvent payants)
| Demande | Compétence |
|---|---|
| Audit de mon Instagram / d'un concurrent | `insta-audit` (Treg) |
| Ce qui a explosé chez mes concurrents, idées à refaire | `outliers` (Treg) |
| Publier / programmer sur YouTube, Instagram, TikTok | `publish` (Treg, accord obligatoire) |

### Installation et configuration
| Demande | Compétence |
|---|---|
| Installer, configurer, voix, style, logos, clés, comptes | `studio-setup` (applique les règles 1 à 3 à chaque étape) |

## 3. Arbitrages entre compétences qui se recoupent

| Cas | Priorité |
|---|---|
| « Monte cette vidéo » face caméra | `short-editing` d'abord. `talking-head-recut` seulement si l'utilisateur veut garder la vidéo intacte avec des cartes par-dessus |
| Sous-titres simples sur une vidéo | `short-editing`. Le workflow HyperFrames `embedded-captions` n'est pas dans les archives |
| Musique et bruitages | `short-editing` gère les siens dans un short ; `media-use` pour les projets HyperFrames |
| Transcription | whisper.cpp local via `short-editing` (gratuit, hors ligne) par défaut |
| Génération d'image ou de vidéo IA | `codex-images` ou `media-use`. `media-router` (Arcads) est en `skills-reference/` |
| Skills homonymes `anthropic-skills:short-editing` et `anthropic-skills:clips` de l'application | Utilise toujours les versions **du projet** (`short-editing`, `clips`) |
| Le routeur `hyperframes` se déclare « point d'entrée obligatoire » | Dans ce studio, c'est `studio` qui décide. `hyperframes` ne route qu'à l'intérieur du motion design |

## 4. Ce qui n'est pas installé

- Workflows HyperFrames absents des archives : `slideshow`, `embedded-captions`, `motion-graphics`, `music-to-video`, `pr-to-video`, `faceless-explainer`, `remotion-to-hyperframes`, `figma`. `hyperframes` les télécharge avec `npx hyperframes skills update <nom>` : c'est une installation (règle 2). Sans accord, utilise `general-video`.
- Rangés dans `skills-reference/` (voir son README) : `editing` (remplacé par ce routeur), `free247editor` (doublon de short-editing, prévu pour être son propre dossier racine), `media-router` (exige le MCP Arcads), `pourquoi-acheter-editing-ia-pro` (page de vente, aucune fonction de montage). Si l'utilisateur demande l'un d'eux, explique où il est et comment l'activer (copier son dossier dans `.claude/skills/`) ; ne l'active pas sans accord.

## 5. Passer la main

Dis en une ligne quelle compétence tu utilises et pourquoi (par exemple « Je passe par short-editing : une prise face caméra vers un short 9:16 »), puis charge-la et suis ses instructions. Ses propres règles s'appliquent, sous réserve des règles du studio (section 0), qui priment.

# STUDIO VIDEO AI

Studio de montage vidéo piloté par Claude Code. Ouvre Claude Code **dans ce dossier** (`studio-video/`) : c'est ici qu'il trouve `.claude/skills/`, et c'est la racine de tous les projets.

Point d'entrée unique : **`/studio`**. Le routeur choisit la bonne compétence. Pour toute demande vidéo dont la compétence n'est pas évidente, passe par lui.

## Règles du studio (elles priment sur celles des skills)

1. **Aucun script provenant des dépôts sans vérification.** Avant le premier lancement d'un script (`setup.mjs`, `engine/*.mjs`, `scripts/*`, `npx hyperframes ...`), lis-le, résume ce qu'il fait et ce qu'il télécharge, puis attends l'accord.
2. **Aucune installation de dépendance sans accord** : brew, apt, winget, pip, npm, npx, téléchargement de modèles.
3. **Aucun service payant sans accord explicite** et sans estimation du coût : Treg, ElevenLabs, HeyGen, HyperFrames cloud, Arcads, OpenAI, Gemini.
4. **Aucune publication** sur YouTube, Instagram ou TikTok sans un « oui » pour cette vidéo précise.
5. **Ne jamais modifier** `archives/` (les ZIP d'origine) ni `skills-reference/`.
6. **Pas de télémétrie** : désactiver celle de la CLI HyperFrames avant le premier usage.
7. **Pas de secrets dans git ni dans le chat.** Les clés vont dans `video-agent/.env`, qui est ignoré par git.
8. Les rushes et les rendus (`*.mp4`, `*.mov`, …) ne sont pas versionnés.
9. Réponds à l'utilisateur en français, en phrases courtes et sans jargon.

## Structure

```
studio-video/
├── CLAUDE.md               ce fichier
├── README.md               présentation et liste des skills
├── .claude/skills/         26 skills actifs (25 d'origine + le routeur studio)
├── skills-reference/       4 skills conservés mais inactifs
├── archives/               les 3 ZIP d'origine + SHA256SUMS (ne pas toucher)
├── docs/sources/           README d'origine, images et script mainteneur
├── licenses/               licences des sources
├── video-agent/            espace de travail des skills video-agent (takes/, edits/, styles/, voice.md…)
└── videos/                 projets HyperFrames (videos/<projet>/)
```

## Rôle et priorité de chaque skill

La priorité indique qui gagne quand plusieurs skills peuvent répondre : **1** = choix par défaut du domaine, **2** = spécialiste ou alternative, **3** = sous-module chargé par un autre skill, rarement appelé directement.

### Coordination
| Skill | Rôle | Priorité |
|---|---|---|
| `studio` | Routeur central : lit l'état du projet, applique les règles, passe la main | 1 (entrée unique) |
| `studio-setup` | Vérifie les outils, crée `video-agent/`, voix, style, logos, clés, comptes | 1 (configuration) |

### Production (moteur short-editing : Node 20+, Chrome, ffmpeg, whisper.cpp)
| Skill | Rôle | Priorité | Dépendances / coûts |
|---|---|---|---|
| `short-editing` | Prise face caméra vers un short monté (9:16, 1:1 ou 16:9) : coupes, sous-titres, boards, musique, -14 LUFS, .srt | **1 pour tout montage face caméra** | gratuit, local |
| `youtube-editing` | Écran + caméra vers une vidéo YouTube 1080p | 1 (YouTube long) | gratuit, local |
| `clips` | Vidéo longue vers plusieurs shorts (s'appuie sur short-editing) | 1 (long vers court) | yt-dlp |
| `broll` | Bibliothèque de plans de coupe, puis placement sur un short | 2 | sous-agents Haiku |
| `steal` | Mesure le style d'un reel et le transforme en style pour short-editing | 2 | yt-dlp ; Treg (payant) pour Instagram et TikTok |
| `short-translate` | Doublage avec voix clonée, puis sous-titres via short-editing | 2 | **ElevenLabs (payant)** |

### Motion design (HyperFrames : Node 22+, FFmpeg, Chrome, `npx hyperframes`)
| Skill | Rôle | Priorité |
|---|---|---|
| `hyperframes` | Routeur interne du motion design : entretien d'intention, `BRIEF.md`, choix du workflow | 1 dans le motion design (sous `studio`) |
| `product-launch-video` | Promo ou lancement à partir d'une URL produit ou d'un brief | 1 (promo produit) |
| `talking-head-recut` | Cartes graphiques par-dessus une interview, vidéo intacte en dessous | 2 (habillage, pas de coupe) |
| `general-video` | Compositions sur mesure, multi-scènes, montages libres | 2 (repli par défaut des workflows manquants) |
| `hyperframes-core` | Format des compositions : timing `data-*`, pistes, déterminisme | 3 |
| `hyperframes-cli` | init, lint, check, preview, render (local, cloud, Lambda) | 3 |
| `hyperframes-animation` | Règles de mouvement, blueprints, transitions, GSAP/Lottie/Three.js | 3 |
| `hyperframes-keyframes` | Zooms, punch-in, Ken Burns, mouvements de caméra | 3 |
| `hyperframes-audio` | Mixage : fondus, ducking, EQ, compresseur | 3 |
| `hyperframes-creative` | Direction artistique, palettes, typographie, presets | 3 |
| `hyperframes-registry` | Blocs et composants réutilisables | 3 |

### Médias, écriture, images
| Skill | Rôle | Priorité | Dépendances / coûts |
|---|---|---|---|
| `media-use` | Musique, bruitages, logos, voix off, sous-titres, LUT pour les projets HyperFrames | 1 (médias HyperFrames) | clés optionnelles HeyGen, ElevenLabs, Gemini, OpenAI, Groq |
| `studio-script` | Scripts, hooks, veille virale, « humanize » | 1 (écriture) | yt-dlp ; Treg optionnel |
| `codex-images` | Miniatures, couvertures, images générées | 2 | CLI Codex + abonnement ChatGPT |
| `vox` | Photo animée en collage papier style Vox | 2 | CLI Codex |

### Analyse et diffusion (services externes)
| Skill | Rôle | Priorité | Coûts |
|---|---|---|---|
| `insta-audit` | Audit Instagram (le vôtre gratuit, concurrents payants) | 2 | Treg |
| `outliers` | Contenus qui surperforment chez les concurrents, puis scripts à refaire | 2 | Treg (payant) |
| `publish` | Publication ou programmation YouTube, Instagram, TikTok, ou kit prêt à poster | 2, **toujours en dernier, accord obligatoire** | Treg |

### Conservés dans `skills-reference/` (inactifs)
| Skill | Raison | Pour l'activer |
|---|---|---|
| `editing` | Redondant : routeur d'origine de video-agent-skills, remplacé par `studio` | copier dans `.claude/skills/` |
| `free247editor` | Redondant avec short-editing ; prévu pour être son propre dossier racine ; moteur (Herk Edit Kit) téléchargé au setup | ouvrir Claude Code dans `skills-reference/free247editor/` après avoir renommé `.claude.disabled` en `.claude` |
| `media-router` | Incompatible en l'état : exige le MCP Arcads, non connecté | connecter le MCP Arcads, puis copier dans `.claude/skills/` |
| `pourquoi-acheter-editing-ia-pro` | Page de vente de la formation payante, sans fonction de montage | copier dans `.claude/skills/` |

## Arbitrages

- Montage d'une prise face caméra : **short-editing**. talking-head-recut seulement pour garder la vidéo intacte avec des cartes par-dessus.
- Transcription : whisper.cpp local (short-editing) par défaut ; Groq ou ElevenLabs seulement sur demande.
- Musique et bruitages : ceux de short-editing pour les shorts ; media-use pour HyperFrames.
- Les skills de l'application `anthropic-skills:short-editing` et `anthropic-skills:clips` ont le même nom que ceux du projet : utilise toujours les versions du projet.
- `hyperframes` se dit « point d'entrée obligatoire » : dans ce studio, c'est `studio` qui décide, puis `hyperframes` route à l'intérieur du motion design.
- Les renvois vers `/editing` (dans short-editing) ou `/pourquoi-acheter-editing-ia-pro` (dans youtube-editing) pointent vers des skills de `skills-reference/` : réponds via `studio`.

## Manques connus

- 8 workflows HyperFrames ne sont pas dans les archives : `slideshow`, `embedded-captions`, `motion-graphics`, `music-to-video`, `pr-to-video`, `faceless-explainer`, `remotion-to-hyperframes`, `figma`. Ils se téléchargent avec `npx hyperframes skills update <nom>`, ce qui est une installation (règle 2).
- Binaires macOS précompilés `short-editing/engine/bin/darwin/` (`faces`, `matte`) : non vérifiables, utiles sur Mac seulement ; sous Linux et Windows, le moteur utilise MediaPipe.
- Ces sources n'ont été testées ni sous Linux ni dans un conteneur cloud.
- video-production-skills n'a pas de licence à la racine (voir `licenses/README.md`).

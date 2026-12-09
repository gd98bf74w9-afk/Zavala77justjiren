# STUDIO VIDEO AI

Studio de montage vidéo par IA pour Claude Code, construit à partir de 3 archives :
video-agent-skills, video-production-skills et free247editor.
**Les 29 compétences des archives sont conservées** : 25 actives et 4 en référence, plus le routeur `studio`.

## Démarrer
Ouvrir Claude Code dans ce dossier (`studio-video/`), puis taper `/studio <ce que vous voulez>`.
Les rôles, les priorités et les règles sont dans [CLAUDE.md](CLAUDE.md).

## Skills actifs : `studio-video/.claude/skills/` (26)

| # | Skill | Pôle | Source |
|---|---|---|---|
| 1 | studio | Coordination (routeur central) | créé pour le studio |
| 2 | studio-setup | Coordination (installation) | video-agent-skills |
| 3 | short-editing | Production | video-agent-skills |
| 4 | youtube-editing | Production | video-agent-skills |
| 5 | clips | Production | video-agent-skills |
| 6 | broll | Production | video-agent-skills |
| 7 | steal | Production | video-agent-skills |
| 8 | short-translate | Production | video-agent-skills |
| 9 | hyperframes | Motion design | video-production-skills |
| 10 | hyperframes-core | Motion design | video-production-skills |
| 11 | hyperframes-cli | Motion design | video-production-skills |
| 12 | hyperframes-animation | Motion design | video-production-skills |
| 13 | hyperframes-keyframes | Motion design | video-production-skills |
| 14 | hyperframes-audio | Motion design | video-production-skills |
| 15 | hyperframes-creative | Motion design | video-production-skills |
| 16 | hyperframes-registry | Motion design | video-production-skills |
| 17 | general-video | Motion design | video-production-skills |
| 18 | talking-head-recut | Motion design | video-production-skills |
| 19 | product-launch-video | Motion design | video-production-skills |
| 20 | media-use | Médias | video-production-skills |
| 21 | studio-script | Écriture | video-agent-skills |
| 22 | codex-images | Images | video-agent-skills |
| 23 | vox | Images | video-agent-skills |
| 24 | insta-audit | Analyse | video-agent-skills |
| 25 | outliers | Analyse | video-agent-skills |
| 26 | publish | Diffusion | video-agent-skills |

## Skills en référence : `studio-video/skills-reference/` (4)

| Skill | Raison |
|---|---|
| editing | Redondant (remplacé par studio) |
| free247editor | Redondant avec short-editing, projet autonome |
| media-router | Incompatible sans le MCP Arcads |
| pourquoi-acheter-editing-ia-pro | Page de vente, sans fonction de montage |

## Autres dossiers
- `archives/` : les 3 ZIP d'origine, intacts, avec leurs empreintes dans `SHA256SUMS`.
- `docs/sources/` : README d'origine, images d'exemple, script mainteneur `sync-engine.mjs` (à ne pas lancer).
- `licenses/` : licences.
- `video-agent/`, `videos/` : espaces de travail (rushes et rendus non versionnés).

## État
Structure prête. Aucune dépendance installée, aucun script lancé, aucun rendu.

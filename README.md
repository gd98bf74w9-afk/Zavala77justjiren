# STUDIO VIDEO AI

Environnement de montage vidéo par IA pour Claude Code.

## Skills actifs (`.claude/skills/`)

| Pôle | Skills |
|---|---|
| Production | short-editing, youtube-editing, clips, broll |
| Motion design | hyperframes, hyperframes-core, hyperframes-cli, hyperframes-animation, hyperframes-keyframes, hyperframes-audio, hyperframes-creative, hyperframes-registry, general-video, talking-head-recut, product-launch-video |
| Médias | media-use |
| Écriture | studio-script |
| Diffusion (optionnel, services payants) | publish, insta-audit, outliers |

## Exclus
editing (sera remplacé par un routeur unique), studio-setup, steal, short-translate,
codex-images, vox, pourquoi-acheter-editing-ia-pro, media-router.

## Autres dossiers
- `vendor/free247editor` : référence, inactif (voir `vendor/README.md`).
- `licenses/` : licences des sources.

## État
Étape 1 terminée : fichiers copiés tels quels. Rien n'est installé et aucun script n'a été exécuté.
Les binaires macOS précompilés `short-editing/engine/bin/` (faces, matte) ne sont pas versionnés :
le `.gitignore` exclut `bin/`, et ils sont reconstructibles depuis les sources `.swift`.

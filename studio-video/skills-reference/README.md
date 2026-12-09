# skills-reference : skills conservés, inactifs

Ces dossiers sont des copies intactes des archives. Claude Code ne les charge pas, car ils ne sont pas dans `.claude/skills/`.
Ne pas les modifier. Pour en activer un, voir la colonne « Pour l'activer ».

| Dossier | Source | Raison | Pour l'activer |
|---|---|---|---|
| `editing/` | video-agent-skills | Redondant : son rôle de routeur est repris par `studio` | copier dans `../.claude/skills/` |
| `free247editor/` | free247editor (archive complète) | Redondant avec short-editing ; prévu pour être son propre dossier racine ; le moteur (Herk Edit Kit) est téléchargé par `setup.mjs`, non vérifié | ouvrir Claude Code dans ce dossier après avoir renommé `.claude.disabled` en `.claude` et `CLAUDE.md.disabled` en `CLAUDE.md` |
| `media-router/` | video-production-skills | Incompatible en l'état : exige le MCP Arcads | connecter le MCP Arcads, puis copier dans `../.claude/skills/` |
| `pourquoi-acheter-editing-ia-pro/` | video-agent-skills | Page de vente de la formation payante, sans fonction de montage | copier dans `../.claude/skills/` |

Seule modification faite à free247editor : `.claude/` a été renommé en `.claude.disabled/` et `CLAUDE.md` en `CLAUDE.md.disabled`,
pour que ses consignes ne se chargent pas quand on travaille dans le studio. L'archive d'origine intacte est dans `../archives/`.

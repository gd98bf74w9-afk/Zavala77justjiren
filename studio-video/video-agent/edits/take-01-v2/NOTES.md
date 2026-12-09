# Montage v2 : take-01, vertical 9:16 pour TikTok

- `build-master.sh` : même recette que la v1 (étalonnage, flou de la lettre, flashs, tremblement, son), avec des titres plus petits pour qu'ils tiennent dans le cadre vertical. Sortie : `work/master.mp4`.
- `build.sh` : version 1080x1920 :
  - accroche : 1,9 s de la lettre avec « LICENCIÉ » avant le début de la vidéo ;
  - vidéo 16:9 agrandie au centre, fond flouté et assombri tiré de la même image ;
  - en-tête « LE DÉCLIC / ÉPISODE 1 · J'AI TOUT LÂCHÉ » et appel « Abonne-toi pour la suite 🔥 » (`header.mjs`) ;
  - son à -14 LUFS.
- Ordre : `cd titles && node render.mjs`, `node header.mjs`, `./build-master.sh`, `./build.sh`.

# Montage v1 : take-01 (« Le déclic »)

- Source : `video-agent/takes/take-01.mov` (Google Drive, 1 min 14, iPhone HEVC 1920x1080, déjà monté sous CapCut, sous-titres incrustés).
- Inspirations : 3 TikToks de voyage (@luvvisuals_, @pauljqc__, @xoello), horizontaux. Mesures : 0,57 s par plan (insp-1 et insp-2), 1,85 s par plan (insp-3), -12 à -15 LUFS. Gros titres rouges très gras avec une apparition lettre par lettre, flashs rouges monochromes, rafales de coupes calées sur le rythme, étalonnage contrasté sarcelle et orange.

## Ce que fait la v1
- Coupe l'écran de fin CapCut (fin à 71,4 s).
- Étalonnage : contraste +8 %, saturation +12 %, courbes sarcelle et orange, vignettage, grain de pellicule.
- 4 titres rouges animés, rendus dans Chrome (`titles/render.mjs`) : CHANGER MA VIE (2,2 s), 3H DU MATIN (19,8 s), LICENCIÉ (44,6 s), NOUVELLE VIE (61,3 s).
- Flash rouge et impact sonore grave à 44,63 s (la lettre) et à 54,2 s (« le charbon »).
- Flashs blancs sur les coupes de 54,2 à 59,7 s, tremblement de caméra de 56,8 à 58,6 s (« charbon, charbon »).
- **Flou du nom et de l'adresse** sur la lettre (zone haut droite, de 44,5 à 45,9 s).
- Son normalisé à -14 LUFS, fondu de fin.

## Reproduire
1. `cd titles && node render.mjs` (avec le Playwright installé globalement)
2. `./build.sh`

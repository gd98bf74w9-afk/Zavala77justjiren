# Usage : python3 outils/transcrire.py fichier.wav  (si le téléchargement du modèle échoue : HF_HUB_DISABLE_XET=1)
from faster_whisper import WhisperModel
m=WhisperModel("small",device="cpu",compute_type="int8")
_a=__import__("librosa").load(__import__("sys").argv[1],sr=16000)[0]; segs,info=m.transcribe(_a,language="fr",vad_filter=False,word_timestamps=False)
print(info.language, info.language_probability)
for s in segs: print(f"[{s.start:6.1f}-{s.end:6.1f}] {s.text}  (p={s.avg_logprob:.2f})")

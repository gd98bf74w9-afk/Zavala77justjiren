# Usage : python3 outils/analyse_mix.py fichier.wav  (mesures : écrêtage, dynamique, spectre, tempo)
import numpy as np, librosa, sys
y, sr = librosa.load(sys.argv[1], sr=None, mono=True)
print("sr",sr,"dur",len(y)/sr)
print("samples >= -0.1dBFS:", int(np.sum(np.abs(y)>=0.988)))
# frame RMS
hop=int(sr*0.05); rms=librosa.feature.rms(y=y,frame_length=hop*2,hop_length=hop)[0]
db=20*np.log10(rms+1e-9)
print("RMS pct 5/10/50/90/99 dB:", np.percentile(db,[5,10,50,90,99]).round(1))
# per 10s loudness
for i in range(0,int(len(y)/sr),10):
    seg=y[i*sr:(i+10)*sr]; r=20*np.log10(np.sqrt(np.mean(seg**2))+1e-9); print(f"{i:3d}s {r:6.1f} dB")
S=np.abs(librosa.stft(y,n_fft=4096))**2; f=librosa.fft_frequencies(sr=sr,n_fft=4096); P=S.mean(1)
bands=[(20,60),(60,120),(120,250),(250,500),(500,800),(800,1500),(1500,2000),(2000,5000),(5000,9000),(9000,12000),(12000,16000),(16000,22050)]
tot=P.sum()
for a,b in bands:
    m=(f>=a)&(f<b); print(f"{a:5d}-{b:5d} Hz {10*np.log10(P[m].sum()/tot):6.1f} dB")
# highest freq with energy within 60 dB of max (cutoff)
spec=10*np.log10(P+1e-20); mx=spec.max()
idx=np.where(spec>mx-70)[0]; print("cutoff approx", f[idx.max()].round())
tempo,_=librosa.beat.beat_track(y=y,sr=sr); print("tempo",tempo)

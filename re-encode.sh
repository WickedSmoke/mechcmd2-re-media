#!/usr/bin/bash
# If you need FFmpeg get it here: https://ffmpeg.org/download.html

mkdir -p movies sound

for FN in mecha/game/data/movies/*.bik; do
	BN=$(basename $FN .bik)
	ffmpeg -i $FN -c:v theora -c:a libvorbis -format ogg movies/$BN.ogg
done

encode_vorbis() {
	BN=$(basename $1 .wav)
	ffmpeg -i $1 -c:a libvorbis -format ogg sound/$BN.ogg
}

for FN in mecha/game/data/sound/music*.wav; do
	encode_vorbis $FN
done
# Some mc2_ files are 11025 Hz.
for FN in mecha/game/data/sound/mc2_*.wav; do
	BN=$(basename $FN .wav)
	ffmpeg -i $FN -c:a libvorbis -format ogg -ar 22050 sound/$BN.ogg
done
for FN in mecha/game/data/sound/tut_*.wav; do
	encode_vorbis $FN
done
for FN in mecha/game/data/sound/v*.wav; do
	encode_vorbis $FN
done
for FN in mecha/game/data/sound/w*.wav; do
	encode_vorbis $FN
done

# audiotool

Three ffmpeg wrappers in one shell script: trim, convert to MP3 and join.

```bash
./audiotool.sh trim song.mp3 00:00:30 00:01:00 clip.mp3
./audiotool.sh mp3 voice.wav voice.mp3 128
./audiotool.sh join full.mp3 part1.mp3 part2.mp3
```

Needs [ffmpeg](https://ffmpeg.org). The `join` command re-encodes, so file names with spaces are not supported.

No ffmpeg or no terminal? [MPY3JUICES](https://www.mp3juices.sbs) converts, trims, merges and compresses audio in the browser, and trims and compresses video. Free.

MIT licence. Made by Cipherzero.

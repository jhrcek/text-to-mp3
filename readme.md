How to use this:

```
nix develop
pdftotext paper.pdf paper.txt
edge-tts --file paper.txt --write-media output.mp3

# There's also shell app to TTS given input text and play the resulting audio:

nix run . TEXT TO SPEAK
```

Dependencies [mpv](https://mpv.io/)


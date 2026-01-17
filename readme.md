Nix flake with tools for converting pdfs / text to mp3

How to use it:

```bash
nix develop
pdftotext paper.pdf paper.txt
edge-tts --file paper.txt --write-media output.mp3
mpv output.mp3

# there's also flake app to convert input text to mp3 and play the resulting audio with subtitles
nix run . TEXT TO SPEAK
```

Tools included:
- [poppler-utils](https://pypi.org/project/poppler-utils/) (pdftotext)
- [edge-tts](https://pypi.org/project/edge-tts/)
- [mpv](https://mpv.io/)

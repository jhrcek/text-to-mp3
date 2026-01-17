{
  description = "PDF to audio converter";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      packages = with pkgs; [
        python3Packages.edge-tts
        poppler-utils
        mpv
      ];

      speak = pkgs.writeShellApplication {
        name = "speak";
        runtimeInputs = packages;
        text = ''
          if [ $# -eq 0 ]; then
            echo "Usage: speak TEXT-TO-SPEAK"
            exit 1
          fi

          TEXT="$*"
          MP3FILE=$(mktemp --suffix=.mp3)
          SUBFILE=$(mktemp --suffix=.vtt)

          # See `edge-tts --list-voices` for other voices
          edge-tts \
            --voice pt-BR-FranciscaNeural \
            --text "$TEXT" \
            --write-media "$MP3FILE" \
            --write-subtitles "$SUBFILE"

          # --msg-level to suppress non-error messages like these:
          # [ffmpeg/demuxer] mp3: Estimating duration from bitrate, this may be inaccurate
          # ● Audio  --aid=1  (mp3 1ch 24000 Hz 48 kbps)
          # ● Subs   --sid=1  'tmp.eLXcfmHPUS.vtt' (subrip) [external]
          mpv --no-video --msg-level=cplayer=error,ffmpeg=error --sub-file="$SUBFILE" "$MP3FILE"
          rm "$MP3FILE" "$SUBFILE"
        '';
      };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = packages;
      };

      packages.${system}.default = speak;

      apps.${system}.default = {
        type = "app";
        program = "${speak}/bin/speak";
      };
    };
}
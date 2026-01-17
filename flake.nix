{
  description = "PDF to audio converter";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      speak = pkgs.writeShellApplication {
        name = "speak";
        runtimeInputs = with pkgs; [
          python3Packages.edge-tts
          mpv
          coreutils
        ];
        text = ''
          if [ $# -eq 0 ]; then
            echo "Usage: speak TEXT-TO-SPEAK"
            exit 1
          fi

          TEXT="$*"
          TMPFILE=$(mktemp --suffix=.mp3)

          edge-tts \
            -v pt-BR-FranciscaNeural \
            -t "$TEXT" \
            --write-media "$TMPFILE"

          mpv --no-video "$TMPFILE"
          rm "$TMPFILE"
        '';
      };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          python3Packages.edge-tts
          poppler-utils
          mpv
        ];
      };

      packages.${system}.default = speak;

      apps.${system}.default = {
        type = "app";
        program = "${speak}/bin/speak";
      };
    };
}
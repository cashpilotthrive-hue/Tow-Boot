{ pkgs ? import ./nixpkgs.nix { } }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    nix
    git
    cmark-gfm
    ruby
  ];

  shellHook = ''
    echo ""
    echo "Welcome to the Tow-Boot development shell!"
    echo ""
    echo "Useful commands:"
    echo "  nix-build -A uBoot-sandbox      Build sandbox board for testing"
    echo "  nix-build doc/                   Build documentation"
    echo "  nix-build -A <board>             Build for a specific board"
    echo ""
  '';
}

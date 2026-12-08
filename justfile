[group('Testing')]
dry-run host:
  @echo "Running dry run {{host}}"
  nixos-rebuild dry-run --flake  .#{{host}} --impure
  @echo "Done."

[group('Building')]
build host mode="boot":
  @echo "Building {{host}} with mode: {{mode}}."
  sudo nixos-rebuild {{mode}} --flake  .#{{host}} --impure
  @echo "Done."

[group('Utils')]
format:
  @nix fmt .

[group('Utils')]
clear-old-generations:
  @sudo nix-collect-garbage -d
  @nix-store --optimise


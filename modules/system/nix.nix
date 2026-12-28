{ ... }:
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Spotify, Obsidian, the NVIDIA driver, ...
  nixpkgs.config.allowUnfree = true;
}

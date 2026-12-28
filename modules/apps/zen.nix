{ pkgs, zen-browser, ... }:
{
  # Zen isn't in nixpkgs: it comes from its own flake (see flake.nix)
  environment.systemPackages = [
    zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.beta
  ];
}

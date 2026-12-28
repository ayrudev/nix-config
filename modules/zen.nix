{ pkgs, zen-browser, ... }:
{
  environment.systemPackages = [
    zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.beta
  ];
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}

{ pkgs, nixpkgs-unstable, ... }:
let
  luciole = nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.luciole;
in
{
  environment.systemPackages = [ luciole ];
  xdg.portal.extraPortals = [ luciole ];  # file picker in other apps
  services.gvfs.enable = true;            # Trash and network folders
}

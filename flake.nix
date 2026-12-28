{
  description = "shimo";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, nixpkgs-unstable, zen-browser, ... }: {
    nixosConfigurations.shimo = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit nixpkgs-unstable zen-browser; };
      modules = [ ./configuration.nix ];
    };
  };
}

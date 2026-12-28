{
  description = "shimo";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, zen-browser, ... }: {
    nixosConfigurations.shimo = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit zen-browser; };
      modules = [ ./configuration.nix ];
    };
  };
}

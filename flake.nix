{
  description = "ShofukuOS Flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    envycontrol.url = "github:bayasdev/envycontrol";
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-cachyos-kernel,
      home-manager,
      envycontrol,
      ...
    }@inputs:
    let
      settings = import ./settings.nix;
      lib = nixpkgs.lib;
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      modules = [
        /etc/nixos/hardware-configuration.nix
        ./configuration.nix
        ./hardware.nix
        ./network.nix
        ./de.nix
        ./environment.nix
        ./packages.nix
        ./services.nix
        ./custom-settings.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = {
            inherit inputs settings;
            general = settings.general;
          };
          home-manager.users.${settings.general.username} = import ./home.nix;
        }
        { nixpkgs.overlays = [ nix-cachyos-kernel.overlays.pinned ]; }
      ];

    in
    {
      nixosConfigurations."ShofukuOS-${settings.general.hostnameSuffix}" = lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs settings envycontrol; };
        modules = modules;
      };

      formatter.${system} = pkgs.nixfmt-rfc-style;
    };
}

{
  description = "Configuration for some NixOS computers";

  inputs = {
    # Add nixpkgs unstable as the default source for packages
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    copyparty = {
      url = "github:9001/copyparty";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lumine-capture = {
      url = "github:Netflate/LumineCapture";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nix-index-database,
      copyparty,
      lumine-capture,
      ...
    }@inputs:
    {
      nixosModules = {
        failedUnitsDiscord = ./general/failed-units-discord.nix;
        default = ./general/failed-units-discord.nix;
      };

      nixosConfigurations = {
        gnomebook = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hardware/gnomebook.nix
            ./desktops/gnome.nix
            ./general/common.nix
          ];
        };

        F09N0F3 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hardware/F09N0F3/configuration.nix
            ./desktops/gnome.nix
            home-manager.nixosModules.home-manager
            ./users/aidan-full.nix
            ./users/aidan-gnome.nix
            ./general/common.nix
          ];
        };

        BHZ8VC3 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hardware/BHZ8VC3.nix
            ./desktops/gnome.nix
            ./users/reuben.nix
            home-manager.nixosModules.home-manager
            # reuben.BHZ8VC3
            ./general/common.nix
          ];
        };

        J8YPRL3 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hardware/J8YPRL3.nix
            ./desktops/gnome.nix
            home-manager.nixosModules.home-manager
            ./users/aidan-hyprland.nix
            ./users/aidan-gnome.nix
            ./users/aidan.nix
            ./general/common.nix
          ];
        };

        ABF-4H5XKX3 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hardware/ABF-4H5XKX3.nix
            ./desktops/gnome.nix
            home-manager.nixosModules.home-manager
            ./users/aidan-gui.nix
            ./users/aidan-gnome.nix
            ./general/common.nix
          ];
        };

        blackbox = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            inherit inputs;
          };
          modules = [
            ./hardware/blackbox.nix
            ./desktops/gnome.nix
            home-manager.nixosModules.home-manager
            nix-index-database.nixosModules.default
            {
              home-manager.users.aidan = {
                imports = [
                  nix-index-database.homeModules.default
                ];
                programs.nix-index.enable = true;
              };
            }
            ./users/aidan-full.nix
            ./users/aidan-hyprland.nix
            ./general/common.nix
          ];
        };

        gelato = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hardware/gelato.nix
            ./desktops/gnome.nix
            home-manager.nixosModules.home-manager
            ./users/anna.nix
            ./general/common.nix
          ];
        };

        fractured = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hardware/fractured.nix
            ./desktops/gnome.nix
            home-manager.nixosModules.home-manager
            ./users/reuben-full.nix
            ./users/nicole.nix
            ./users/liza.nix
            ./general/common.nix
          ];
        };

        greenkeys = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hardware/greenkeys.nix
            ./desktops/gnome.nix
            home-manager.nixosModules.home-manager
            ./users/aidan-full.nix
            ./users/aidan-gnome.nix
            ./users/reuben.nix
            ./general/common.nix
          ];
        };

        hpbook = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hardware/hpbook.nix
            ./desktops/gnome.nix
            home-manager.nixosModules.home-manager
            ./users/aidan-gui.nix
            ./users/aidan-gnome.nix
            ./users/reuben-full.nix
            ./users/nicole.nix
            ./users/jonathan.nix
            ./users/liza.nix
            ./general/common.nix
          ];
        };

        base = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            inherit copyparty; # this feels like it shouldn't be necessary but here we are
          };
          modules = [
            copyparty.nixosModules.default
            self.nixosModules.failedUnitsDiscord
            ./hardware/base/base.nix
            ./hardware/base/home-assistant.nix
            ./general/kvm.nix
            ./desktops/gnome.nix
            home-manager.nixosModules.home-manager
            ./users/aidan.nix
            ./users/jonathan.nix
            ./general/common.nix
          ];
        };

        ABF-GVGQMC2 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hardware/ABF-GVGQMC2.nix
            ./desktops/gnome.nix
            ./users/elena.nix
            ./general/common.nix
          ];
        };
      };
    };
}

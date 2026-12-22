{
  description = "Nix-powered system configuration & dotfiles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    nur.url = github:nix-community/NUR;
    nixpkgs-fmt = {
      url = "github:nix-community/nixpkgs-fmt";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-utils.follows = "flake-utils";
    };

    flake-utils = {
      url = "github:numtide/flake-utils";
    };
    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    nixpkgs-firefox-darwin = {
      url = "github:bandithedoge/nixpkgs-firefox-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self
    , nixpkgs
    , nix-darwin
    , home-manager
    , flake-utils
    , ...
    } @inputs:

    let
      mkHomeConfig = system: userModule: home-manager.lib.homeManagerConfiguration rec {
        pkgs = nixpkgs.legacyPackages.${system};

        modules = [
          {
            nixpkgs.overlays =
              nixpkgs.lib.optional
                pkgs.stdenv.hostPlatform.isDarwin
                inputs.nixpkgs-firefox-darwin.overlay ++
              [
                inputs.nur.overlays.default
                inputs.nix-vscode-extensions.overlays.default
              ];
          }
          ./home
          ./home/shell
          ./home/desktop
          userModule
        ];
      };
    in
    rec {
      darwinConfigurations = {
        "jabuk" = nix-darwin.lib.darwinSystem {
          specialArgs = { inherit nixpkgs inputs; };
          system = "aarch64-darwin";
          modules = [
            ./hosts/macbook-aarch64
            ./users/shared
            ./users/shared/darwin
            ./users/shared/darwin/zsh.nix
          ];
        };
      };

      homeConfigurations = {
        "davidm" = mkHomeConfig "aarch64-darwin" ./users/davidm;
      };

      checks.aarch64-darwin = {
        darwin-jabuk = darwinConfigurations.jabuk.system;
        home-davidm = homeConfigurations.davidm.activationPackage;
      };
    } // flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = import inputs.nixpkgs { inherit system; };
    in
    {
      devShells = {
        default = pkgs.mkShell {
          NIX_CONFIG = "experimental-features = nix-command flakes";
          buildInputs = [
            pkgs.nix
            pkgs.git
            pkgs.home-manager
          ];
        };
      };

      formatter = inputs.nixpkgs-fmt.defaultPackage.${system};
    });

  nixConfig = {
    commit-lockfile-summary = "chore: bump inputs";
    extra-substituters = [
      "https://cache.nixos.org"
      "https://nix-community.cachix.org"
      "https://shekaj.cachix.org"
    ];
    extra-trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "shekaj.cachix.org-1:W2LTEZwiQ09lX6AFPgI4fhErD6Wm+pl1lnhIdWfHiSw="
    ];
  };
}

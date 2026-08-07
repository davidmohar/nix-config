{ pkgs
, lib
, inputs
, config
, ...
}: {
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnfreePredicate = (_: true);
  nixpkgs.config.permittedInsecurePackages = [
    "electron-39.8.10"
  ];

  imports = [
    ./develop.nix
  ];
}

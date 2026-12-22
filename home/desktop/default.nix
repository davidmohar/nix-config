{ pkgs
, lib
, ...
}: {
  imports = [
    ./firefox.nix
    ./alacritty.nix
    ./vscode.nix
    ./cursor.nix
  ];

  home.packages = lib.optionals pkgs.stdenv.hostPlatform.isDarwin (with pkgs; [
    audacity
    rectangle
    stats
    #logseq
    protonmail-desktop
    proton-vpn
    proton-pass
  ]);

  programs.discord.enable = true;
}

{ pkgs
, lib
, inputs
, config
, ...
}: {
  imports = [
    ./bat.nix
    ./direnv.nix
    ./fzf.nix
    ./git.nix
    ./neovim.nix
    ./ssh.nix
    ./starship.nix
    ./zsh.nix
  ];

  home.packages = with pkgs; [
    # AI
    cursor-cli
    # Misc
    yq
    jq
    pssh
    tcptraceroute
    httpie
  ];

  programs.autojump.enable = true;
  programs.tmux.enable = true;
}

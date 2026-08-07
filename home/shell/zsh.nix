{ pkgs
, lib
, inputs
, config
, ...
}:
let
  shellAliases = {
    grep = "grep --color=auto";

    ls = "ls -hF --color=tty";
    ll = "ls -l";
    la = "ls -la";
    cat = "bat";

    # zsh reload
    szsh = "source ~/.zshrc";

    # Nix garbage collection
    garbage = "nix-collect-garbage -d";
  };
in
{
  programs.zsh = {
    inherit shellAliases;

    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    enableCompletion = true;

    history.extended = true;

    initContent = ''
      export TERM="xterm-256color"
      bindkey -e
    '';
  };
}

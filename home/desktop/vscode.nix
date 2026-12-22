{ pkgs
, lib
, inputs
, config
, ...
}: {
  programs.vscode = {
    enable = true;

    profiles.default = {
      enableExtensionUpdateCheck = false;
      enableUpdateCheck = false;

      extensions = with pkgs; [
        vscode-extensions.eamodio.gitlens
        vscode-extensions.editorconfig.editorconfig
        vscode-extensions.golang.go
        vscode-extensions.hashicorp.terraform
        vscode-extensions.bbenoist.nix
        vscode-extensions.rust-lang.rust-analyzer
        vscode-extensions.mhutchie.git-graph
      ];

      userSettings = {
        "editor.formatOnSave" = true;
      };
    };
  };
}

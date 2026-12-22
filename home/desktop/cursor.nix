{ pkgs
, lib
, inputs
, config
, ...
}: {
  programs.cursor = {
    enable = true;

    profiles.default = {
      enableExtensionUpdateCheck = false;
      enableUpdateCheck = false;
      enableMcpIntegration = true;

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
        "extensions.autoCheckUpdates" = false;
        "update.mode" = "none";
        "window.autoDetectColorScheme" = true;
        "rust-analyzer.inlayHints.typeHints.enable" = false;
        "rust-analyzer.inlayHints.parameterHints.enable" = false;
      };
    };
  };
}

{ pkgs
, lib
, inputs
, config
, ...
}: {
  programs.go.enable = true;
  programs.npm.enable = true;

  home.packages = with pkgs; [
    # Terraform
    terraform
    terraform-docs
    tflint
    # Tools
    pre-commit
    gopls
    devenv
    delve
    sqlx-cli
    # Rust
    cargo
    rustc
    rustfmt
    rust-analyzer
    lld
    # Node
    yarn
  ];
}

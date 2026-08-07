{ pkgs
, lib
, inputs
, config
, ...
}: {
  programs.git = {
    enable = true;

    ignores = [
      ".DS_Store"
      ".vscode"
    ];

    settings = {
      aliases = {
        co = "checkout";
        cob = "checkout -b";
        cm = "commit -m";
        ca = "commit --amend";
        pr = "pull --rebase";
      };

      branch.sort = "-committerdate";
      column.ui = "auto";
      commit.verbose = true;

      core = {
        editor = "vim";
        whitespace = "trailing-space";
      };

      diff = {
        algorithm = "histogram";
        colorMoved = "plain";
        mnemonicPrefix = true;
        renames = true;
      };

      fetch = {
        prune = true;
        pruneTags = true;
        all = true;
      };

      help.autocorrect = "prompt";
      init.defaultBranch = "main";

      pull = {
        ff = "only";
        rebase = true;
      };

      push = {
        default = "simple";
        autoSetupRemote = true;
        followTags = true;
      };

      rerere = {
        enabled = true;
        autoupdate = true;
      };

      tag.sort = "version:refname";

      user = {
        email = config.accounts.email.accounts.primary.address;
        name = config.accounts.email.accounts.primary.realName;
      };
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      line-numbers = true;
    };
  };
}

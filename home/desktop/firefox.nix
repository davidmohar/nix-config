{ pkgs
, lib
, inputs
, config
, ...
}: {
  programs.firefox = {
    enable = true;
    package = pkgs.firefox-bin;

    profiles.default = {
      id = 0;
      extensions = {
        packages = with pkgs.nur.repos.rycee.firefox-addons; [
          vimium
          proton-pass
          ublock-origin
        ];
      };
      search = {
        default = "duckduckgo";
        force = true;
        engines = {
          google.metaData.hidden = true;
          bing.metaData.hidden = true;
          ecosia.metaData.hidden = true;
          perplexity.metaData.hidden = true;
          qwant.metaData.hidden = true;
        };
      };
      settings = {
        "extensions.autoDisableScopes" = 0;
      };
    };
  };
}

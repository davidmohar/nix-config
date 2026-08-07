{ pkgs
, lib
, inputs
, config
, ...
}: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*".controlPath = "none";
  };
}

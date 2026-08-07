{ pkgs
, lib
, inputs
, ...
}: {
  security.pam.services.sudo_local.touchIdAuth = true;
  system.stateVersion = 4;
  system.primaryUser = "davidm";
}

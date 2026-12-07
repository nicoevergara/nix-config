{
  lib,
  isDarwin ? false,
  isWork ? false,
  ...
}:
let
  modulesRootPath = ../../..;
in
{
  imports = [
    "${modulesRootPath}/modules/home-manager/base.nix"
    "${modulesRootPath}/modules/home-manager/devenv.nix"
    "${modulesRootPath}/modules/home-manager/linguistics.nix"
  ]
  ++ lib.optionals isDarwin [ ./darwin.nix ]
  ++ lib.optionals (!isDarwin) [ ./linux.nix ];

  home.stateVersion = "26.05";
}

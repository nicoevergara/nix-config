{
  lib,
  username,
  isWork ? false,
  ...
}:
let
  general-pkgs = [
    "filen"
    "whatsapp"
    "betterdisplay"
    "rectangle-pro"
    "reverso"
  ];

  proton-pkgs = [
    "proton-meet"
    "proton-mail"
    "protonvpn"
    "proton-pass"
    "proton-drive"
  ];

  audio-pkgs = [
    "brainfm"
    "spotify"
  ];

  work-pkgs = [ "clickup" ];

  browser-pkgs = [
    "zen"
  ];

  dev-pkgs = [
    "claude"
    "kimi"
    "docker-desktop"
  ]
  ++ lib.optionals isWork [ "tableplus" ];

in
{
  nix-homebrew = {
    enable = true;
    enableRosetta = true;
    autoMigrate = true;
    user = username;
  };

  homebrew = {
    enable = true;
    onActivation = {
      cleanup = "zap";
    };
    casks =
      general-pkgs
      ++ audio-pkgs
      ++ browser-pkgs
      ++ dev-pkgs
      ++ lib.optionals (!isWork) proton-pkgs
      ++ lib.optionals isWork work-pkgs;
  };
}

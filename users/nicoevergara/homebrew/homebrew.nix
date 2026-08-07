{
  username,
  ...
}:
let
  general-pkgs = [
    "brainfm"
    "whatsapp"
    "betterdisplay"
    "proton-meet"
    "proton-mail"
    "protonvpn"
    "filen"
    "whatsapp"
    "betterdisplay"
    "rectangle-pro"
    "proton-pass"
    "reverso"
    "proton-drive"
  ];

  browser-pkgs = [
    "zen"
  ];

  dev-pkgs = [
    "google-gemini"
    "claude"
    "tableplus"
    "docker-desktop"
  ];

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
    casks = general-pkgs ++ browser-pkgs ++ dev-pkgs;
  };
}

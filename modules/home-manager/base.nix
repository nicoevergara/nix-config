{
  unstable-pkgs,
  ...
}:
{
  home.packages = with unstable-pkgs; [
    spotify
    zoom-us
    android-tools
    scrcpy
  ];

  programs = {
    #    anki.enable = true;
  };
}

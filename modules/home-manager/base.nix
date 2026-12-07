{
  unstable-pkgs,
  ...
}:
{
  home.packages = with unstable-pkgs; [
    android-tools
    scrcpy
  ];
}

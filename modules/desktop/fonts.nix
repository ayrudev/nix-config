{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    fira-code
    nerd-fonts.fira-code

    # Droid Sans Fallback, for the text faces in miseShell's emoji panel
    (runCommand "droid-sans-fallback" { } ''
      install -Dm644 ${fetchurl {
        url = "https://raw.githubusercontent.com/aosp-mirror/platform_frameworks_base/2d8961d99f3aa559dbd4b78b716ab36c456b43e1/data/fonts/DroidSansFallbackFull.ttf";
        hash = "sha256-I5IBVTBDi6/Ejt/ErubZ3iOH9iemE02Ks9/MmdIcgkA=";
      }} $out/share/fonts/truetype/DroidSansFallbackFull.ttf
    '')
  ];
}

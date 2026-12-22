{pkgs, ...}: {
  home.packages = with pkgs; [
    spotifast

    brightnessctl
    playerctl

    libreoffice-qt
    hunspell
    hunspellDicts.en-us-large
    hunspellDicts.ru-ru

    nautilus
    loupe
    imv
    swaybg
    telegram-desktop
    vesktop
    moonlight-qt
    obsidian
    readest
    prismlauncher
    qbittorrent
    gnome-calculator
    gnome-calendar
    opencode

    nmgui
    overskride
  ];
}

{...}: {
  imports = [
    ./alacritty.nix
    ./dae.nix
    ./firefox.nix
    ./gaming.nix
    ./gui.nix
    ./keepassxc.nix
    ./mpv.nix
    ./ollama.nix
    ./packages.nix
    ./polkit.nix
    ./throne.nix
    ./thunderbird.nix
    ./trackma
    ./wm
    ./zed.nix
  ];

  xdg.mimeApps.defaultApplications = {
    "inode/directory" = ["org.gnome.Nautilus.desktop"];
  };
}

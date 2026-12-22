{...}: {
  imports = [
    # works without Unfree = true?
    # ./ffmpeg.nix
    ./obs.nix
    ./ollama.nix
  ];

  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  nixpkgs.config.cudaSupport = true;
}

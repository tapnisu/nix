{pkgs, ...}: {
  services.ollama.package = pkgs.ollama-cuda;
}

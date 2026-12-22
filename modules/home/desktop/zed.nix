{
  lib,
  pkgs,
  ...
}: {
  programs.zed-editor = {
    enable = true;
    extensions = ["nix" "toml" "rust"];
    userSettings = {
      autosave = "on_focus_change";
      auto_update = false;
      base_keymap = "VSCode";
      disable_ai = true;
      terminal = {
        font_family = "IosevkaTerm Nerd Font";
      };
      ui_font_family = ".ZedSans";
      telemetry = {
        diagnostics = false;
        metrics = false;
      };
      ui_font_size = 16;
      buffer_font_size = 16;
      theme = {
        mode = "dark";
        light = "Gruvbox Light Soft";
        dark = "Gruvbox Dark Hard";
      };
      buffer_font_family = "Iosevka Nerd Font";
      load_direnv = "shell_hook";
      languages = {
        Nix = {
          formatter = {
            external = {
              command = "nix";
              arguments = ["fmt" "--" "-"];
            };
          };
        };
      };
      lsp.basedpyright.binary = {
        path = "${pkgs.basedpyright}/bin/basedpyright-langserver";
        arguments = ["--stdio"];
      };
    };
    userKeymaps = [
      {
        context = "Workspace";
        bindings = {
          "ctrl-@" = "terminal_panel::Toggle";
          "ctrl-shift-@" = "workspace::NewTerminal";
        };
      }
      {
        context = "Terminal";
        bindings = {
          "ctrl-@" = "terminal_panel::Toggle";
        };
      }
    ];
  };

  home.sessionVariables.EDITOR = lib.mkDefault "zed";
}

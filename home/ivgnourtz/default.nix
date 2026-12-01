{ pkgs, inputs, ... }:

{
  imports = [
    ./niri.nix
    inputs.noctalia.homeModules.default
  ];
  home.username = "ivgnourtz";
  home.homeDirectory = "/home/ivgnourtz";
  home.stateVersion = "26.05";

  # Noctalia
  programs.noctalia = {
    enable = true;
    systemd.enable = false;

    settings = builtins.fromTOML (
      builtins.readFile ./noctalia/config.toml
    );
  };

  # Fish
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      source "$HOME/.config/vite-plus/env.fish"
    '';
  };

  # Kitty
  programs.kitty = {
    enable = true;

    settings = {
      font_size = 12;
      font_family = "SauceCodePro Nerd Font";

      confirm_os_window_close = 0;
      hide_window_decorations = "yes";
      scrollback_lines = 10000;

      cursor_shape = "beam";
      cursor_blink_interval = 0.5;
      enable_audio_bell = "no";

      window_padding_width = 0;
      dynamic_background_opacity = false;

      foreground = "#c9d1d9";
      background = "#0d1117";

      selection_foreground = "#c9d1d9";
      selection_background = "#264f78";

      cursor = "#c9d1d9";
      cursor_text_color = "#0d1117";

      url_color = "#58a6ff";

      active_border_color = "#58a6ff";
      inactive_border_color = "#30363d";

      color0  = "#484f58";
      color1  = "#ff7b72";
      color2  = "#3fb950";
      color3  = "#d29922";
      color4  = "#58a6ff";
      color5  = "#bc8cff";
      color6  = "#39c5cf";
      color7  = "#b1bac4";

      color8  = "#6e7681";
      color9  = "#ffa198";
      color10 = "#56d364";
      color11 = "#e3b341";
      color12 = "#79c0ff";
      color13 = "#d2a8ff";
      color14 = "#56d4dd";
      color15 = "#f0f6fc";
    };
  };

  # Neovim
  programs.neovim = {
    enable = true;
    # package = pkgs.neovim;
    package = pkgs.neovim-unwrapped;
  };

  # Starship
  programs.starship = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      add_newline = false;
      command_timeout = 1000;

      format = "$os$directory$git_branch$git_status $cmd_duration$fill$line_break$character";
      right_format = "$nix_shell$nodejs$rust$golang$python$package";

      fill.symbol = " ";

      os = {
        disabled = false;

        symbols = {
          NixOS = " ";
          Ubuntu = " ";
          Arch = " ";
          Debian = " ";
          Fedora = " ";
          Macos = " ";
          Windows = "󰍲 ";
        };
      };

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
        vimcmd_symbol = "[❮](bold blue)";
      };

      directory = {
        style = "bold blue";
        truncation_length = 3;
        truncate_to_repo = true;
        home_symbol = "/ivgnourtz";
        read_only = "󰌾";
        read_only_style = "bold red";
      };

      git_branch = {
        symbol = "󰊢 ";
        style = "bold mauve";
        format = "[$symbol$branch]($style) ";
      };

      git_status = {
        style = "bold red";
        format = "([$all_status$ahead_behind]($style))";
      };

      git_state = {
        style = "bold yellow";
      };

      cmd_duration = {
        min_time = 500;
        format = "[󰔟 $duration](yellow)";
      };

      nix_shell = {
        symbol = " ";
        format = "[$symbol$name](bold blue) ";
      };

      nodejs = {
        symbol = " ";
        format = "[$symbol($version )](bold green)";
      };

      rust = {
        symbol = " ";
        format = "[$symbol($version )](bold red)";
      };

      golang = {
        symbol = " ";
        format = "[$symbol($version )](bold cyan)";
      };

      python = {
        symbol = " ";
        format = "[$symbol($version )](bold yellow)";
      };

      package = {
        symbol = "󰏗 ";
        format = "[$symbol$version](bold lavender)";
      };

      username.disabled = true;
      hostname.disabled = true;
      shell.disabled = true;
      battery.disabled = true;
      memory_usage.disabled = true;
      docker_context.disabled = true;
      kubernetes.disabled = true;
      aws.disabled = true;
      gcloud.disabled = true;
      azure.disabled = true;
      terraform.disabled = true;
      time.disabled = true;
    };
  };
}
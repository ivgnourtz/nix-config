{ self, inputs, ... }: {

    flake.nixosModules.kitty = { pkgs, ... }: {
        environment.systemPackages = [
            self.packages.${pkgs.stdenv.hostPlatform.system}.myKitty
        ];
    };

  perSystem = { pkgs, ... }: {
    packages.myKitty = inputs.wrapper-modules.wrappers.kitty.wrap {
      inherit pkgs;
    
      settings = {
            font_size = 12;
            font_family = "SauceCodePro Nerd Font";
            confirm_os_window_close = 0;
            hide_window_decorations = "yes";
            scrollback_lines = 10000;

            cursor_shape = "beam";
            cursor_blink_interval = 0.5;
            enable_audio_bell = "no";

            window_padding_width = 8;

            # background_opacity = "0.7";
            dynamic_background_opacity = "no";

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
  };


}
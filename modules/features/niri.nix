{ self, inputs, ... }: {
    
    flake.nixosModules.niri = { pkgs, lib, ... }: {
        programs.niri = {
            enable = true;
            package = self.packages.${pkgs.stdenv.hostPlatform.system}.myNiri;
        };
    };

    perSystem = { pkgs, lib, self', ... }: {
        packages.myNiri = inputs.wrapper-modules.wrappers.niri.wrap {
            inherit pkgs;
            
            
            
            settings = {
                spawn-at-startup = [
                    (lib.getExe self'.packages.myNoctalia)
                ];

                xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;

                # input.keyboard.xkb.layout = "us";
             
                input = {

                    keyboard = {
                        xkb = {
                        layout = "us";
                        options = "grp:alt_shift_toggle,caps:escape";
                        };
                        repeat-rate = 40;
                        repeat-delay = 250;
                    };

                    mouse = {
                        accel-profile = "flat";
                    };
                };


                # layout = {
                #     gaps = 5;

                #     focus-ring = {
                #         enable = false;
                #     };

                #     border = {
                #         enable = false;
                #     };

                    
                # };


                # window-rules = [
                #     {
                #     matches = [
                #         { app-id = "kitty"; }
                #     ];

                #     opacity = 0.90;
                #     }
                # ];


                layout = {
                    gaps = 1;

                    focus-ring.off = _: { };
                    # border.off = _: { };

                    border = {
                        width = 2;
                        active-color = "#f0f0f0";
                        inactive-color = "#464646";
                    };


                    # border.off = _: { };
                    # preset-column-widths = [
                    #     { proportion = 0.5; }
                    #     { proportion = 0.666667; }
                    # ];



                    # Tắt shadow
                    shadow.off = _: { };


                    # Tắt các preset width nếu không dùng
                    # preset-column-widths = [
                    #   { proportion = 0.5; }
                    #   { proportion = 0.666667; }
                    # ];
                };




                outputs = {

                    "eDP-1" = {
                        # position = _: {
                        #     props = {
                        #         x = 0;
                        #         y = 0;
                        #     };
                        # };
                        hot-corners = {
                            off = _: { };
                        };
                    };

                    "HDMI-A-1" = {
                        # position = _: {
                        #     props = {
                        #         x = 1645;
                        #         y = 0;
                        #     };
                        # };
                        hot-corners = {
                            off = _: { };
                        };
                    };

                };

                binds = {
                    
                    "Mod+Space".spawn-sh = "${lib.getExe self'.packages.myNoctalia} ipc call launcher toggle";
                    "Mod+C".spawn-sh = "${lib.getExe pkgs.hyprpicker} -a";

                    # =========================
                    # Applications
                    # =========================
                    "Mod+Return".spawn = "kitty";

                    # =========================
                    # Window management
                    # =========================
                    "Mod+Q".close-window = { };
                    "Mod+F".maximize-column = { };
                    "Mod+Shift+F".fullscreen-window = { };  
  
                    # =========================
                    # Focus (Vim)
                    # =========================
                    "Mod+H".focus-column-left = { };
                    "Mod+L".focus-column-right = { };
                    "Mod+J".focus-window-down = { };
                    "Mod+K".focus-window-up = { };

                    # Arrow keys
                    "Mod+Left".focus-column-left = { };
                    "Mod+Right".focus-column-right = { };
                    "Mod+Down".focus-window-down = { };
                    "Mod+Up".focus-window-up = { };

                    # =========================
                    # Move windows
                    # =========================
                    "Mod+Shift+H".move-column-left = { };
                    "Mod+Shift+L".move-column-right = { };
                    "Mod+Shift+J".move-window-down = { };
                    "Mod+Shift+K".move-window-up = { };


                    # =========================
                    # Move window to monitor
                    # =========================
                    # "Mod+Shift+Left".move-window-to-monitor-left = { };
                    # "Mod+Shift+Right".move-window-to-monitor-right = { };
                    # "Mod+Shift+Up".move-window-to-monitor-up = { };
                    # "Mod+Shift+Down".move-window-to-monitor-down = { };


                    # Focus monitor
                    "Mod+Ctrl+H".focus-monitor-left = { };
                    "Mod+Ctrl+L".focus-monitor-right = { };

                    # Move window
                    "Mod+Ctrl+J".move-window-to-monitor-left = { };
                    "Mod+Ctrl+K".move-window-to-monitor-right = { };


                    # =========================
                    # Resize
                    # =========================
                    "Mod+comma".set-column-width = "-10%";
                    "Mod+period".set-column-width = "+10%";

                    # =========================
                    # Workspaces
                    # =========================
                    "Mod+1".focus-workspace = 1;
                    "Mod+2".focus-workspace = 2;
                    "Mod+3".focus-workspace = 3;
                    "Mod+4".focus-workspace = 4;
                    "Mod+5".focus-workspace = 5;
                    "Mod+6".focus-workspace = 6;
                    "Mod+7".focus-workspace = 7;
                    "Mod+8".focus-workspace = 8;
                    "Mod+9".focus-workspace = 9;

                    # Move window to workspace
                    "Mod+Shift+1".move-window-to-workspace = 1;
                    "Mod+Shift+2".move-window-to-workspace = 2;
                    "Mod+Shift+3".move-window-to-workspace = 3;
                    "Mod+Shift+4".move-window-to-workspace = 4;
                    "Mod+Shift+5".move-window-to-workspace = 5;
                    "Mod+Shift+6".move-window-to-workspace = 6;
                    "Mod+Shift+7".move-window-to-workspace = 7;
                    "Mod+Shift+8".move-window-to-workspace = 8;
                    "Mod+Shift+9".move-window-to-workspace = 9;


                    # =========================
                    # Screenshots
                    # =========================

                    "Mod+P".screenshot = { };

                    # "Ctrl+Print".screenshot-screen = { };

                    # "Alt+Print".screenshot-window = { };

                
                };
            };
        };
    };
}
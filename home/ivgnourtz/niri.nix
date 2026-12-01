 
{ pkgs, lib, flakeSelf, ... }:

let
  noctalia = lib.getExe flakeSelf.packages.${pkgs.stdenv.hostPlatform.system}.myNoctalia;
in
{
  wayland.windowManager.niri = {
    enable = true;
    package = pkgs.niri;
    checkConfig = true;

    xwaylandSatellitePackage = pkgs.xwayland-satellite;

    settings = {
      input = {
        keyboard = {
          xkb = {
            layout = "us";
            options = "caps:escape";
          };
          repeat-rate = 40;
          repeat-delay = 250;
        };

        mouse = {
          accel-speed = 1;
          accel-profile = "flat";
        };

        touchpad = {
          accel-speed = 1;
          accel-profile = "flat";
        };

        focus-follows-mouse = {};
      };

      layout = {
        gaps = 0;

        shadow.off = {};
        focus-ring.off = {};

        border = {
          width = 2;
          active-color = "#e4e4e4";
          inactive-color = "#000000";
        };
      };

      binds = {
        "Mod+Space".spawn-sh = noctalia + " ipc call launcher toggle";
        "Mod+C".spawn-sh = "${lib.getExe pkgs.hyprpicker} -a";

        "Mod+Return".spawn = ["kitty"];

        "Mod+Q".close-window = {};
        "Mod+F".maximize-column = {};
        "Mod+Shift+F".fullscreen-window = {};

        "Mod+MouseBack".focus-column-left = {};
        "Mod+MouseForward".focus-column-right = {};
        "Mod+H".focus-column-left = {};
        "Mod+L".focus-column-right = {};
        "Mod+J".focus-window-down = {};
        "Mod+K".focus-window-up = {};

        "Mod+Left".focus-column-left = {};
        "Mod+Right".focus-column-right = {};
        "Mod+Down".focus-window-down = {};
        "Mod+Up".focus-window-up = {};

        "Mod+Shift+MouseBack".move-column-left = {};
        "Mod+Shift+MouseForward".move-column-right = {};
        "Mod+Shift+H".move-column-left = {};
        "Mod+Shift+L".move-column-right = {};
        "Mod+Shift+J".move-window-down = {};
        "Mod+Shift+K".move-window-up = {};

        "Mod+Ctrl+H".focus-monitor-left = {};
        "Mod+Ctrl+L".focus-monitor-right = {};
        "Mod+Ctrl+J".move-window-to-monitor-left = {};
        "Mod+Ctrl+K".move-window-to-monitor-right = {};

        "Mod+comma".set-column-width = "-10%";
        "Mod+period".set-column-width = "+10%";

        "Mod+1".focus-workspace = 1;
        "Mod+2".focus-workspace = 2;
        "Mod+3".focus-workspace = 3;
        "Mod+4".focus-workspace = 4;
        "Mod+5".focus-workspace = 5;
        "Mod+6".focus-workspace = 6;
        "Mod+7".focus-workspace = 7;
        "Mod+8".focus-workspace = 8;
        "Mod+9".focus-workspace = 9;

        "Mod+Shift+1".move-window-to-workspace = 1;
        "Mod+Shift+2".move-window-to-workspace = 2;
        "Mod+Shift+3".move-window-to-workspace = 3;
        "Mod+Shift+4".move-window-to-workspace = 4;
        "Mod+Shift+5".move-window-to-workspace = 5;
        "Mod+Shift+6".move-window-to-workspace = 6;
        "Mod+Shift+7".move-window-to-workspace = 7;
        "Mod+Shift+8".move-window-to-workspace = 8;
        "Mod+Shift+9".move-window-to-workspace = 9;

        "Mod+P".screenshot = {};
      };

      _children = [
        {
          spawn-at-startup._args = [ noctalia ];
        }

        {
          output = {
            _args = ["eDP-1"];
            position._props = {
              x = 0;
              y = 0;
            };
            mode = "2880x1800@120";
            scale = 1.75;
            hot-corners.off = {};
          };
        }

        {
          window-rule._children = [
            {
              match._props.app-id = "^obsidian$";
            }
            {
              open-focused = true;
            }
          ];
        }
      ];
    };
  };
}
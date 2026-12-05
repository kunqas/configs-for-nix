{
  config,
  pkgs,
  lib,
  colors,
  ...
}:

{
  programs.waybar = {
    enable = true;

    settings = lib.mkForce {
      mainBar = {
        layer = "top";
        position = "left";
        width = 12;
        exclusive = true;

        margin-top = 0;
        margin-left = 0;
        margin-right = 0;
        margin-bottom = 0;

        modules-left = [
          "hyprland/workspaces"
          "hyprland/window"
        ];
        modules-center = [ ];
        modules-right = [
          "network"
          "pulseaudio"
          "memory"
          "battery"
          "hyprland/language"
          "clock"
          "tray"
        ];

        "hyprland/workspaces" = {
          format = "{name}";
          on-click = "activate";
          all-outputs = true;
          persistent-workspaces = {
            "1" = [ ];
          };
        };

        "hyprland/language" = {
          format = "{}";
          format-en = "EN";
          format-ru = "RU";
          rotate = 90;
        };

        "hyprland/window" = {
          format = "{}";
          max-length = 20;
          rotate = 90;
        };

        "clock" = {
          format = "{:%H:%M:%S}";
          interval = 1;
          rotate = 90;
        };

        "memory" = {
          format = " {used:0.1f}G";
          interval = 10;
          rotate = 90;
        };

        "network" = {
          format-wifi = " {bandwidthDownBits}";
          format-ethernet = "󰈀 {bandwidthDownBits}";
          format-disconnected = "󰖪 OFF";
          interval = 2;
          on-click = "nm-connection-editor";
          rotate = 90;
        };

        "battery" = {
          states = {
            warning = 30;
            critical = 15;
          };
          format = "{icon} {capacity}%";
          format-charging = "󱐋 {capacity}%";
          format-plugged = " {capacity}%";
          format-icons = [
            "󰂎"
            "󰁺"
            "󰁻"
            "󰁼"
            "󰁽"
            "󰁾"
            "󰁿"
            "󰂀"
            "󰂁"
            "󰂂"
            "󰁹"
          ];
          rotate = 90;
        };

        "pulseaudio" = {
          format = "{icon} {volume}%";
          format-muted = "MUT";
          format-icons = {
            headphone = "";
            hands-free = "";
            headset = "";
            default = [
              ""
              ""
              ""
            ];
          };
          on-click = "pavucontrol";
          rotate = 90;
        };

        "tray" = {
          icon-size = 15;
          spacing = 5;
        };
      };
    };

    style = lib.mkForce ''
      @define-color base      ${colors.palette.bg};
      @define-color text      ${colors.palette.fg};
      @define-color mauve     ${colors.palette.magenta};
      @define-color lavender  ${colors.palette.lavender};
      @define-color blue      ${colors.palette.blue};
      @define-color green     ${colors.palette.green};
      @define-color yellow    ${colors.palette.yellow};
      @define-color orange    #fab387;

      * {
        border: none;
        border-radius: 0;
        font-family: "JetBrainsMono Nerd Font", sans-serif;
        font-size: 11px;
        font-weight: bold;
      }

      window#waybar {
        background-color: @base;
        color: @text;
      }

      #workspaces {
        margin-top: 2px;
      }

      #workspaces button {
        padding: 0px 0;
        margin: 0px 0;
        color: @text;
        opacity: 0.4;
      }

      #workspaces button.active {
        color: @mauve;
        opacity: 1.0;
      }

      #window, #clock, #memory, #pulseaudio, #language, #network, #battery {
        color: @text;
        margin: 15px 0;
      }

      #language { color: @blue; }
      #window { color: @lavender; }
      #clock { color: @mauve; }
      #memory { color: @green; }
      #pulseaudio { color: @yellow; }
      #network { color: @lavender; }
      #battery { color: @orange; }
      #tray { margin-bottom: 8px; }
    '';
  };
}

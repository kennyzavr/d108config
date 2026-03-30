{ self, withSystem, ... }:
{
  perSystem = {
    wrappers.control_type = "exclude";
    wrappers.packages.waybar = true;
  };

  flake.wrappers.waybar =
    {
      wlib,
      pkgs,
      lib,
      config,
      ...
    }:
    let
      colors = config.features.style.colors.withHashtag;
      font = config.features.style.fonts.monospace;
      fontsConf = pkgs.makeFontsConf {
        fontDirectories = [
          font.package
          pkgs.nerd-fonts.symbols-only
        ];
      };
    in
    {
      imports = [
        self.modules.generic.style
        wlib.wrapperModules.waybar
      ];

      options = {
        menuPackage = lib.mkOption {
          type = lib.types.package;
        };
      };

      config = {
        env."FONTCONFIG_FILE" = fontsConf;

        settings = {
          layer = "top";
          position = "top";
          fixed-center = false;

          modules-left = lib.mkOrder 100 [
            "custom/menu"
          ];

          modules-right = lib.mkMerge [
            (lib.mkOrder 100 [ "mpris" ])
            (lib.mkOrder 200 [ "pulseaudio" ])
            (lib.mkOrder 300 [ "cpu" ])
            (lib.mkOrder 400 [ "memory" ])
            (lib.mkOrder 500 [ "clock" ])
            (lib.mkOrder 600 [ "idle_inhibitor" ])
            (lib.mkOrder 700 [ "tray" ])
            (lib.mkOrder 800 [ "privacy" ])
          ];

          "custom/menu" = {
            format = "";
            on-click = lib.getExe config.menuPackage;
          };

          mpris = {
            format = "{player} ({status}): {title}";
            title-len = 14;
          };

          pulseaudio = {
            format = "{icon} {volume}%";
            format-muted = "󰝟";
            format-icons = {
              default = [
                "󰕿"
                "󰖀"
                "󰕾"
              ];
            };
            on-click = lib.getExe pkgs.pavucontrol;
          };

          cpu = {
            format = "󰍛 {usage}%";
          };

          memory = {
            format = "󰚗 {used:0.1f}G";
          };

          "clock" = {
            format = "{:%d.%m.%Y %H:%M:%S}";
            interval = 1;

            tooltip-format = "<tt><small>{calendar}</small></tt>";
            on-click = "${pkgs.gsimplecal}/bin/gsimplecal";
            calendar = {
              mode = "month";
              format = {
                months = "<span color='${colors.base0D}'><b>{}</b></span>";
                days = "<span color='${colors.base04}'><b>{}</b></span>";
                weeks = "<span color='${colors.base0A}'><b>W{}</b></span>";
                weekdays = "<span color='${colors.base0C}'><b>{}</b></span>";
                today = "<span color='${colors.base08}'><b><u>{}</u></b></span>";
              };
            };
          };

          idle_inhibitor = {
            format = "{icon}";
            format-icons = {
              activated = "";
              deactivated = "";
            };
          };

          tray = {
            icon-size = 14;
            spacing = 8;
          };

          privacy = {
            icon-size = 14;
            icon-spacing = 8;
          };
        };

        "style.css".content = ''
          * {
            font-family: "${font.name}", "Symbols Nerd Font";
            font-size: 11pt;
          }

          window#waybar {
            min-height: 20px;
          }
          window#waybar, tooltip {
            color: ${colors.base05};
            border-radius: 0;
            background: ${colors.base00};
          }

          tooltip {
            border: 1px solid ${colors.base0D};
          }

          tooltip label {
            color: ${colors.base05};
          }

          .module {
            padding: 0px 8px;
          }

          .modules-right .module {
            border-bottom: 2px solid ${colors.base05};
            padding: 2px 10px;
          }

          #workspaces {
            padding-left: 0;
          }

          #workspaces button {
            color: ${colors.base05};
            padding: 0 8px;
            margin: 0;
            font-weight: bold;
            border-radius: 0;
            transition: none;
            background-color: transparent;
            border: none;
          }

          #workspaces button.empty {
            color: ${colors.base03};
          }

          #workspaces button.visible {
            color: ${colors.base00};
            background-color: ${colors.base06};
          }

          #workspaces button.active {
            color: ${colors.base00};
            background-color: ${colors.base09};
          }

          #workspaces button:hover:not(.active) {
            background-color: ${colors.base02};
            color: ${colors.base05};
          }

          #workspaces button.urgent {
            color: ${colors.base08};
          }

          #custom-menu {
            padding: 0px 12px;
          }

          #window {
            padding: 0px 8px;
          }

          #mpris {
            color: ${colors.base08};
            border-color: ${colors.base08};
            padding-right: 2px;
          }

          #pulseaudio {
            color: ${colors.base08};
            border-color: ${colors.base08};
          }

          #cpu {
            color: ${colors.base0A};
            border-color: ${colors.base0A};
            padding-right: 2px;
          }

          #memory {
            color: ${colors.base0A};
            border-color: ${colors.base0A};
          }

          #language {
            color: ${colors.base0B};
            border-color: ${colors.base0B};
          }

          #clock {
            color: ${colors.base0E};
            border-color: ${colors.base0E};
            padding-right: 2px;
          }

          #idle_inhibitor {
            color: ${colors.base0E};
            border-color: ${colors.base0E};
          }

          #tray {
            color: ${colors.base0F};
            border-color: ${colors.base0F};
            padding-right: 4px;
          }

          #privacy {
            color: ${colors.base0F};
            border-color: ${colors.base0F};
            padding-left: 4px;
          }
        '';

        meta.platforms = "x86_64-linux";
      };
    };
}

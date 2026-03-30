{ self, withSystem, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      packages.niri-unwrapped = pkgs.niri;

      wrappers = {
        control_type = "exclude";
        packages.niri-swayidle = true;
        packages.niri-waybar = true;
      };
    };

  flake.modules.nixos.niri =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      cfg = config.features.niri;
      niriPkg = withSystem pkgs.stdenv.hostPlatform.system ({ self', ... }: self'.packages.niri);
    in
    {
      options.features.niri = {
        package = lib.mkOption {
          type = lib.types.package;
          default = niriPkg;
        };
      };

      config = {
        environment.systemPackages = [
          cfg.package
          pkgs.wl-clipboard
          pkgs.libnotify
          pkgs.brightnessctl
        ];

        xdg = {
          autostart.enable = true;
          menus.enable = true;
          mime.enable = true;
          icons.enable = true;
          portal = {
            enable = true;
            extraPortals = [
              pkgs.xdg-desktop-portal-gnome
            ];
            configPackages = [ cfg.package ];
          };
        };

        services.displayManager.sessionPackages = [ cfg.package ];
        services.playerctld.enable = true;

        security.pam.services.swaylock = { };
        security.polkit.enable = true;
        systemd.user.services.niri-polkit = {
          description = "Niri PolicyKit Authentication Agent";
          wantedBy = [ "niri.service" ];
          after = [ "graphical-session.target" ];
          partOf = [ "graphical-session.target" ];
          serviceConfig = {
            Type = "simple";
            ExecStart = "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1";
            Restart = "on-failure";
            RestartSec = 1;
            TimeoutStopSec = 10;
          };
        };

        programs.dconf.enable = true;
        hardware.graphics.enable = true;
      };
    };

  flake.wrappers.niri =
    {
      wlib,
      lib,
      pkgs,
      config,
      ...
    }:
    let
      inherit (config.features) style;
    in
    {
      imports = [
        wlib.wrapperModules.niri
        self.modules.generic.style
      ];

      options = {
        alacrittyPackage = lib.mkOption {
          type = lib.types.package;
        };
        fuzzelPackage = lib.mkOption {
          type = lib.types.package;
        };
        waybarPackage = lib.mkOption {
          type = lib.types.package;
        };
        swayidlePackage = lib.mkOption {
          type = lib.types.package;
        };
      };

      config = {
        alacrittyPackage = lib.mkDefault (
          self.wrappers.alacritty.wrap {
            inherit pkgs;
          }
        );

        fuzzelPackage = lib.mkDefault (
          self.wrappers.fuzzel.wrap {
            inherit pkgs;
          }
        );

        waybarPackage = lib.mkDefault (
          self.wrappers.niri-waybar.wrap {
            inherit pkgs;
            menuPackage = config.fuzzelPackage;
          }
        );

        swayidlePackage = lib.mkDefault (
          self.wrappers.niri-swayidle.wrap {
            inherit pkgs;
          }
        );

        package = withSystem pkgs.stdenv.hostPlatform.system (
          { self', ... }: self'.packages.niri-unwrapped
        );

        env.XCURSOR_PATH = "${style.cursor.package}/share/icons";

        v2-settings = true;

        settings = {
          spawn-at-startup = [
            [
              (lib.getExe config.waybarPackage)
            ]
            [
              (lib.getExe config.swayidlePackage)
            ]
          ];

          prefer-no-csd = _: { };

          hotkey-overlay = {
            skip-at-startup = _: { };
            hide-not-bound = _: { };
          };

          screenshot-path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";

          input.keyboard.xkb = {
            layout = "us,ru";
            options = "grp:win_space_toggle,caps:ctrl_modifier";
          };

          window-rules = [
            {
              matches = [
                {
                  app-id = "firefox$";
                  title = "^Picture-in-Picture$";
                }
              ];
              open-floating = true;
            }
            {
              matches = [
                {
                  title = "Authentication Required";
                }
                {
                  app-id = "polkit-gnome-authentication-agent-.*";
                }
              ];
              open-floating = true;
            }
          ];

          layer-rules = [
            {
              matches = [
                {
                  namespace = "^notifications$";
                }
              ];
              block-out-from = "screen-capture";
            }
          ];

          environment = {
            NIXOS_OZONE_WL = "1";
            # GBM_BACKEND = "nvidia-drm";
            # __GLX_VENDOR_LIBRARY_NAME = "nvidia";
            # LIBVA_DRIVER_NAME = "nvidia";
          };

          binds = {
            "Mod+T".spawn-sh = lib.getExe config.alacrittyPackage;
            "Mod+D".spawn-sh = lib.getExe config.fuzzelPackage;

            "XF86AudioRaiseVolume" = _: {
              props.allow-when-locked = true;
              content.spawn = [
                "wpctl"
                "set-volume"
                "@DEFAULT_AUDIO_SINK@"
                "10%+"
              ];
            };
            "XF86AudioLowerVolume" = _: {
              props.allow-when-locked = true;
              content.spawn = [
                "wpctl"
                "set-volume"
                "@DEFAULT_AUDIO_SINK@"
                "10%-"
              ];
            };
            "XF86AudioMute" = _: {
              props.allow-when-locked = true;
              content.spawn = [
                "wpctl"
                "set-mute"
                "@DEFAULT_AUDIO_SINK@"
                "toggle"
              ];
            };
            "XF86AudioMicMute" = _: {
              props.allow-when-locked = true;
              content.spawn = [
                "wpctl"
                "set-mute"
                "@DEFAULT_AUDIO_SOURCE@"
                "toggle"
              ];
            };
            "XF86AudioPlay" = _: {
              props.allow-when-locked = true;
              content.spawn = [
                "playerctl"
                "play-pause"
              ];
            };
            "XF86AudioStop" = _: {
              props.allow-when-locked = true;
              content.spawn = [
                "playerctl"
                "stop"
              ];
            };
            "XF86AudioPrev" = _: {
              props.allow-when-locked = true;
              content.spawn = [
                "playerctl"
                "previous"
              ];
            };
            "XF86AudioNext" = _: {
              props.allow-when-locked = true;
              content.spawn = [
                "playerctl"
                "next"
              ];
            };
            "XF86MonBrightnessUp" = _: {
              props.allow-when-locked = true;
              content.spawn = [
                "brightnessctl"
                "--class=backlight"
                "set"
                "+10%"
              ];
            };
            "XF86MonBrightnessDown" = _: {
              props.allow-when-locked = true;
              content.spawn = [
                "brightnessctl"
                "--class=backlight"
                "set"
                "10%-"
              ];
            };

            "Mod+Alt+L".spawn-sh = "loginctl lock-session";

            "Mod+Shift+E".quit = _: {
              props.skip-confirmation = true;
            };

            "Ctrl+Alt+Delete".quit = _: {
              props.skip-confirmation = true;
            };

            "Mod+Escape" = _: {
              props.allow-inhibiting = false;
              content.toggle-keyboard-shortcuts-inhibit = _: { };
            };

            "Mod+Shift+Slash".show-hotkey-overlay = _: { };

            "Mod+Shift+P".power-off-monitors = _: { };

            "Mod+O" = _: {
              props.repeat = false;
              content.toggle-overview = _: { };
            };

            # "Mod+U".toggle-window-urgent = {};

            "Mod+Q" = _: {
              props.repeat = false;
              content.close-window = _: { };
            };

            "Mod+S".screenshot = _: { };
            "Mod+Shift+S".screenshot-screen = _: { };
            "Mod+Alt+S".screenshot-window = _: { };

            "Mod+Equal".set-column-width = "+5%";
            "Mod+Minus".set-column-width = "-5%";
            "Mod+Shift+Equal".set-window-height = "+5%";
            "Mod+Shift+Minus".set-window-height = "-5%";

            "Mod+R".switch-preset-column-width = _: { };
            "Mod+Shift+R".switch-preset-window-height = _: { };
            "Mod+Ctrl+R".reset-window-height = _: { };
            "Mod+F".maximize-column = _: { };
            "Mod+Shift+F".fullscreen-window = _: { };
            "Mod+Ctrl+F".expand-column-to-available-width = _: { };
            "Mod+M".maximize-window-to-edges = _: { };
            "Mod+C".center-column = _: { };
            "Mod+Ctrl+C".center-visible-columns = _: { };

            "Mod+V".switch-focus-between-floating-and-tiling = _: { };
            "Mod+Shift+V".toggle-window-floating = _: { };

            "Mod+H".focus-column-left = _: { };
            "Mod+J".focus-window-or-workspace-down = _: { };
            "Mod+K".focus-window-or-workspace-up = _: { };
            "Mod+L".focus-column-right = _: { };
            "Mod+Ctrl+H".move-column-left = _: { };
            "Mod+Ctrl+J".move-window-down-or-to-workspace-down = _: { };
            "Mod+Ctrl+K".move-window-up-or-to-workspace-up = _: { };
            "Mod+Ctrl+L".move-column-right = _: { };
            "Mod+Shift+H".focus-monitor-left = _: { };
            "Mod+Shift+J".focus-monitor-down = _: { };
            "Mod+Shift+K".focus-monitor-up = _: { };
            "Mod+Shift+L".focus-monitor-right = _: { };
            "Mod+Shift+Ctrl+H".move-column-to-monitor-left = _: { };
            "Mod+Shift+Ctrl+J".move-column-to-monitor-down = _: { };
            "Mod+Shift+Ctrl+K".move-column-to-monitor-up = _: { };
            "Mod+Shift+Ctrl+L".move-column-to-monitor-right = _: { };

            "Mod+Left".focus-column-left = _: { };
            "Mod+Down".focus-window-or-workspace-down = _: { };
            "Mod+Up".focus-window-or-workspace-up = _: { };
            "Mod+Right".focus-column-right = _: { };
            "Mod+Ctrl+Left".move-column-left = _: { };
            "Mod+Ctrl+Down".move-window-down-or-to-workspace-down = _: { };
            "Mod+Ctrl+Up".move-window-up-or-to-workspace-up = _: { };
            "Mod+Ctrl+Right".move-column-right = _: { };
            "Mod+Shift+Left".focus-monitor-left = _: { };
            "Mod+Shift+Down".focus-monitor-down = _: { };
            "Mod+Shift+Up".focus-monitor-up = _: { };
            "Mod+Shift+Right".focus-monitor-right = _: { };
            "Mod+Shift+Ctrl+Left".move-column-to-monitor-left = _: { };
            "Mod+Shift+Ctrl+Down".move-column-to-monitor-down = _: { };
            "Mod+Shift+Ctrl+Up".move-column-to-monitor-up = _: { };
            "Mod+Shift+Ctrl+Right".move-column-to-monitor-right = _: { };

            "Mod+U".focus-workspace-down = _: { };
            "Mod+I".focus-workspace-up = _: { };
            "Mod+Page_Down".focus-workspace-down = _: { };
            "Mod+Page_Up".focus-workspace-up = _: { };
            "Mod+Ctrl+U".move-workspace-down = _: { };
            "Mod+Ctrl+I".move-workspace-up = _: { };
            "Mod+Ctrl+Page_Down".move-workspace-down = _: { };
            "Mod+Ctrl+Page_Up".move-workspace-up = _: { };

            "Mod+Home".focus-column-first = _: { };
            "Mod+End".focus-column-last = _: { };
            "Mod+Ctrl+Home".move-column-to-first = _: { };
            "Mod+Ctrl+End".move-column-to-last = _: { };

            "Mod+WheelScrollDown" = _: {
              props.cooldown-ms = 150;
              content.focus-workspace-down = _: { };
            };
            "Mod+WheelScrollUp" = _: {
              props.cooldown-ms = 150;
              content.focus-workspace-up = _: { };
            };
            "Mod+Shift+WheelScrollDown" = _: {
              # _attrs.cooldown-ms = 50;
              content.focus-column-right = _: { };
            };
            "Mod+Shift+WheelScrollUp" = _: {
              # _attrs.cooldown-ms = 50;
              content.focus-column-left = _: { };
            };
            "Mod+WheelScrollLeft" = _: {
              # _attrs.cooldown-ms = 50;
              content.focus-column-left = _: { };
            };
            "Mod+WheelScrollRight" = _: {
              # _attrs.cooldown-ms = 50;
              content.focus-column-right = _: { };
            };

            "Mod+1".focus-workspace = 1;
            "Mod+2".focus-workspace = 2;
            "Mod+3".focus-workspace = 3;
            "Mod+4".focus-workspace = 4;
            "Mod+5".focus-workspace = 5;
            "Mod+6".focus-workspace = 6;
            "Mod+7".focus-workspace = 7;
            "Mod+8".focus-workspace = 8;
            "Mod+9".focus-workspace = 9;
            "Mod+Ctrl+1".move-column-to-workspace = 1;
            "Mod+Ctrl+2".move-column-to-workspace = 2;
            "Mod+Ctrl+3".move-column-to-workspace = 3;
            "Mod+Ctrl+4".move-column-to-workspace = 4;
            "Mod+Ctrl+5".move-column-to-workspace = 5;
            "Mod+Ctrl+6".move-column-to-workspace = 6;
            "Mod+Ctrl+7".move-column-to-workspace = 7;
            "Mod+Ctrl+8".move-column-to-workspace = 8;
            "Mod+Ctrl+9".move-column-to-workspace = 9;

            "Mod+BracketLeft".consume-or-expel-window-left = _: { };
            "Mod+BracketRight".consume-or-expel-window-right = _: { };

            "Mod+Comma".consume-window-into-column = _: { };
            "Mod+Period".expel-window-from-column = _: { };
          };
          gestures = {
            dnd-edge-view-scroll = {
              trigger-width = 30;
              delay-ms = 100;
              max-speed = 1500;
            };
            dnd-edge-workspace-switch = {
              trigger-height = 50;
              delay-ms = 100;
              max-speed = 1500;
            };
            hot-corners = {
              bottom-left = _: { };
              bottom-right = _: { };
            };
          };

          layout = {
            gaps = 8;

            struts = {
              left = 8;
              top = 8;
              bottom = 8;
              right = 8;
            };

            always-center-single-column = _: { };

            preset-column-widths = [
              {
                proportion = 0.33333;
              }
              {
                proportion = 0.5;
              }
              {
                proportion = 0.66667;
              }
            ];

            default-column-width = {
              proportion = 0.5;
            };

            preset-window-heights = [
              {
                proportion = 0.33333;
              }
              {
                proportion = 0.5;
              }
              {
                proportion = 0.66667;
              }
            ];

            focus-ring = {
              off = _: { };
            };

            border = {
              inherit (style.border) width;

              active-color = style.colors.withHashtag.base0D;
              inactive-color = style.colors.withHashtag.base03;
              urgent-color = style.colors.withHashtag.base08;
            };

            insert-hint = {
              color = style.colors.withHashtag.base0B;
            };
          };

          overview = {
            zoom = 0.5;
            backdrop-color = "#262626";
            workspace-shadow = {
              softness = 40;
              spread = 10;
              offset = _: {
                props = {
                  x = 0;
                  y = 0;
                };
              };
              color = "#00000050";
            };
          };

          clipboard = {
            disable-primary = _: { };
          };

          cursor = {
            xcursor-theme = style.cursor.name;
            xcursor-size = style.cursor.size;
            hide-when-typing = _: { };
          };

          recent-windows = {
            highlight = {
              active-color = style.colors.withHashtag.base0D;
              urgent-color = style.colors.withHashtag.base08;
              padding = 30;
            };

            previews = {
              # max-height = 320;

              max-height = 1080;
              max-scale = 0.75;
            };

            binds = {
              "Alt+Tab".next-window = _: { };
              "Alt+Shift+Tab".previous-window = _: { };
              "Alt+grave".next-window = _: {
                props = {
                  filter = "app-id";
                };
              };
              "Alt+Shift+grave".next-window = _: {
                props = {
                  filter = "app-id";
                };
              };

              "Mod+Tab".next-window = _: { };
              "Mod+Shift+Tab".previous-window = _: { };
              "Mod+grave".next-window = _: {
                props = {
                  filter = "app-id";
                };
              };
              "Mod+Shift+grave".next-window = _: {
                props = {
                  filter = "app-id";
                };
              };
            };
          };
        };

        meta.platforms = [ "x86_64-linux" ];
      };
    };

  flake.wrappers.niri-waybar =
    { lib, ... }:
    {
      imports = [
        self.wrapperModules.waybar
      ];

      config = {
        settings = {
          modules-left = lib.mkOrder 150 [
            "niri/workspaces"
            "niri/window"
          ];

          modules-right = lib.mkOrder 450 [ "niri/language" ];

          "niri/language" = {
            format = " {short}";
          };
        };
      };
    };

  flake.wrappers.niri-swayidle =
    {
      pkgs,
      lib,
      ...
    }:
    let
      getPkg = name: withSystem pkgs.stdenv.hostPlatform.system ({ self', ... }: self'.packages.${name});
      niri = getPkg "niri-unwrapped";
    in
    {
      imports = [
        self.wrapperModules.swayidle
      ];

      config = {
        monitors.powerOffCmd = ''
          ${lib.getExe niri} msg action power-off-monitors
        '';
        monitors.powerOnCmd = ''
          ${lib.getExe niri} msg action power-on-monitors
        '';
      };
    };
}

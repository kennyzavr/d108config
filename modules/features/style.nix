{
  flake.modules.generic.style =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      cfg = config.features.style;
      fontType = lib.types.submodule {
        options.package = lib.mkOption {
          type = lib.types.package;
        };
        options.name = lib.mkOption {
          type = lib.types.str;
        };
      };
      colorsType =
        let
          colorOpt = lib.mkOption {
            type = lib.types.str;
          };
          autoColorOpt = lib.mkOption {
            type = lib.types.str;
            readOnly = true;
          };
        in
        lib.types.submodule (
          { config, ... }:
          {

            options = {
              base00 = colorOpt;
              base01 = colorOpt;
              base02 = colorOpt;
              base03 = colorOpt;
              base04 = colorOpt;
              base05 = colorOpt;
              base06 = colorOpt;
              base07 = colorOpt;
              base08 = colorOpt;
              base09 = colorOpt;
              base0A = colorOpt;
              base0B = colorOpt;
              base0C = colorOpt;
              base0D = colorOpt;
              base0E = colorOpt;
              base0F = colorOpt;
              red = autoColorOpt;
              orange = autoColorOpt;
              yellow = autoColorOpt;
              green = autoColorOpt;
              cyan = autoColorOpt;
              blue = autoColorOpt;
              magenta = autoColorOpt;
              brown = autoColorOpt;
              bright-red = autoColorOpt;
              bright-orange = autoColorOpt;
              bright-yellow = autoColorOpt;
              bright-green = autoColorOpt;
              bright-cyan = autoColorOpt;
              bright-blue = autoColorOpt;
              bright-magenta = autoColorOpt;
              bright-brown = autoColorOpt;
              withHashtag = {
                base00 = autoColorOpt;
                base01 = autoColorOpt;
                base02 = autoColorOpt;
                base03 = autoColorOpt;
                base04 = autoColorOpt;
                base05 = autoColorOpt;
                base06 = autoColorOpt;
                base07 = autoColorOpt;
                base08 = autoColorOpt;
                base09 = autoColorOpt;
                base0A = autoColorOpt;
                base0B = autoColorOpt;
                base0C = autoColorOpt;
                base0D = autoColorOpt;
                base0E = autoColorOpt;
                base0F = autoColorOpt;
                red = autoColorOpt;
                orange = autoColorOpt;
                yellow = autoColorOpt;
                green = autoColorOpt;
                cyan = autoColorOpt;
                blue = autoColorOpt;
                magenta = autoColorOpt;
                brown = autoColorOpt;
                bright-red = autoColorOpt;
                bright-orange = autoColorOpt;
                bright-yellow = autoColorOpt;
                bright-green = autoColorOpt;
                bright-cyan = autoColorOpt;
                bright-blue = autoColorOpt;
                bright-magenta = autoColorOpt;
                bright-brown = autoColorOpt;
              };
            };

            config = {
              red = config.base08;
              orange = config.base09;
              yellow = config.base0A;
              green = config.base0B;
              cyan = config.base0C;
              blue = config.base0D;
              magenta = config.base0E;
              brown = config.base0F;
              bright-red = config.base08;
              bright-orange = config.base09;
              bright-yellow = config.base0A;
              bright-green = config.base0B;
              bright-cyan = config.base0C;
              bright-blue = config.base0D;
              bright-magenta = config.base0E;
              bright-brown = config.base0F;
              withHashtag = {
                base00 = "#${config.base00}";
                base01 = "#${config.base01}";
                base02 = "#${config.base02}";
                base03 = "#${config.base03}";
                base04 = "#${config.base04}";
                base05 = "#${config.base05}";
                base06 = "#${config.base06}";
                base07 = "#${config.base07}";
                base08 = "#${config.base08}";
                base09 = "#${config.base09}";
                base0A = "#${config.base0A}";
                base0B = "#${config.base0B}";
                base0C = "#${config.base0C}";
                base0D = "#${config.base0D}";
                base0E = "#${config.base0E}";
                base0F = "#${config.base0F}";
                red = "#${config.red}";
                orange = "#${config.red}";
                yellow = "#${config.yellow}";
                green = "#${config.green}";
                cyan = "#${config.cyan}";
                blue = "#${config.blue}";
                magenta = "#${config.magenta}";
                brown = "#${config.brown}";
                bright-red = "#${config.bright-red}";
                bright-orange = "#${config.bright-red}";
                bright-yellow = "#${config.bright-yellow}";
                bright-green = "#${config.bright-green}";
                bright-cyan = "#${config.bright-cyan}";
                bright-blue = "#${config.bright-blue}";
                bright-magenta = "#${config.bright-magenta}";
                bright-brown = "#${config.bright-brown}";
              };

            };
          }
        );
      cursorType = lib.types.submodule {
        options = {
          package = lib.mkOption {
            type = lib.types.package;
          };
          name = lib.mkOption {
            type = lib.types.str;
          };
          size = lib.mkOption {
            type = lib.types.int;
          };
        };
      };
      iconsType = lib.types.submodule {
        options = {
          package = lib.mkOption {
            type = lib.types.package;
          };
          light = lib.mkOption {
            type = lib.types.str;
          };
          dark = lib.mkOption {
            type = lib.types.str;
          };
        };
      };
    in
    {
      options.features.style = {
        polarity = lib.mkOption {
          type = lib.types.enum [
            "dark"
            "light"
          ];
        };
        currentIconsTheme = lib.mkOption {
          readOnly = true;
          type = lib.types.str;
        };
        icons = lib.mkOption {
          type = iconsType;
        };
        fonts = {
          monospace = lib.mkOption {
            type = fontType;
          };
          sansSerif = lib.mkOption {
            type = fontType;
          };
          nerd.monospace = lib.mkOption {
            type = fontType;
          };
        };
        border.width = lib.mkOption {
          type = lib.types.int;
        };
        sizes = {
          terminal = lib.mkOption {
            type = lib.types.int;
          };
          popups = lib.mkOption {
            type = lib.types.int;
          };
        };
        cursor = lib.mkOption {
          type = cursorType;
        };
        colors = lib.mkOption {
          type = colorsType;
        };
      };

      config.features.style = {
        polarity = lib.mkDefault "dark";

        currentIconsTheme = cfg.icons.${cfg.polarity};
        icons = lib.mkDefault {
          package = pkgs.papirus-icon-theme;
          light = "Papirus-Light";
          dark = "Papirus-Dark";
        };

        fonts = {
          monospace = lib.mkDefault {
            package = pkgs.jetbrains-mono;
            name = "JetBrainsMono";
          };
          sansSerif = lib.mkDefault {
            package = pkgs.inter;
            name = "Inter";
          };
          nerd.monospace = lib.mkDefault {
            package = pkgs.nerd-fonts.jetbrains-mono;
            name = "JetBrainsMono Nerd Font";
          };
        };

        border = {
          width = lib.mkDefault 4;
        };

        sizes = {
          terminal = lib.mkDefault 12;
          popups = lib.mkDefault 12;
        };

        cursor = lib.mkDefault {
          package = pkgs.bibata-cursors;
          name = "Bibata-Original-Classic";
          size = 24;
        };

        # gruvbox-material-dark-medium
        colors = lib.mkDefault {
          base00 = "292828";
          base01 = "32302f";
          base02 = "504945";
          base03 = "665c54";
          base04 = "bdae93";
          base05 = "ddc7a1";
          base06 = "ebdbb2";
          base07 = "fbf1c7";
          base08 = "ea6962";
          base09 = "e78a4e";
          base0A = "d8a657";
          base0B = "a9b665";
          base0C = "89b482";
          base0D = "7daea3";
          base0E = "d3869b";
          base0F = "bd6f3e";
        };
      };
    };
}

global@{ inputs, config, ... }:
{
  flake.modules.nixos.stylix =
    {
      lib,
      pkgs,
      config,
      ...
    }:
    {
      imports = [ inputs.stylix.nixosModules.default ];

      home-manager.sharedModules = [
        global.config.flake.modules.homeManager.stylix
      ];

      stylix = {
        enable = true;
        autoEnable = false;
        homeManagerIntegration.autoImport = true;

        opacity.applications = 1.0;
        opacity.terminal = 1.0;

        cursor = {
          package = pkgs.bibata-cursors;
          name = "Bibata-Original-Classic";
          size = 24;
        };

        icons = {
          enable = true;
          package = pkgs.papirus-icon-theme;
          light = "Papirus-Light";
          dark = "Papirus-Dark";
        };
        fonts = {
          monospace = {
            package = pkgs.nerd-fonts.jetbrains-mono;
            name = "JetBrainsMono Nerd Font";
          };
          sansSerif = {
            package = pkgs.inter;
            name = "Inter";
          };
          serif = {
            package = pkgs.inter;
            name = "Inter";
          };
          emoji = {
            package = pkgs.noto-fonts-color-emoji;
            name = "Noto Color Emoji";
          };
          sizes = {
            desktop = 12;
            applications = 12;
            terminal = 12;
            popups = 12;
          };
        };

        targets = {
          qt.enable = true;
          gtk.enable = true;
          gnome.enable = true;
          font-packages.enable = true;
          fontconfig.enable = true;
          nixos-icons.enable = true;
          console.enable = true;
          grub.enable = config.boot.loader.grub.enable;
          limine.enable = config.boot.loader.limine.enable;
        };

        base16Scheme = lib.mkDefault "${pkgs.base16-schemes}/share/themes/gruvbox-material-dark-medium.yaml";
        polarity = lib.mkDefault "dark";
        image = lib.mkDefault (inputs.self + "/shared/wallpapers/wallpaper_1.png");
      };

      fonts.fontconfig.enable = true;
    };

  flake.modules.homeManager.stylix = {
    imports = [
    ];

    stylix.targets = {
      qt.enable = true;
      gtk.enable = true;
      gnome.enable = true;
      kde.enable = true;
    };
  };
}

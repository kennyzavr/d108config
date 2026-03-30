{ self, ... }:
{
  flake.wrappers.alacritty =
    {
      pkgs,
      wlib,
      config,
      ...
    }:
    let
      inherit (config.features.style) colors;
      inherit (config.features.style) sizes;
      font = config.features.style.fonts.nerd.monospace;
      fontsConf = pkgs.makeFontsConf {
        fontDirectories = [
          font.package
        ];
      };
    in
    {
      imports = [
        self.modules.generic.style
        wlib.wrapperModules.alacritty
      ];

      env."FONTCONFIG_FILE" = fontsConf;

      settings = {
        font = {
          normal = {
            family = font.name;
            style = "Regular";
          };
          size = sizes.terminal;
        };
        colors = with colors.withHashtag; {
          primary = {
            foreground = base05;
            background = base00;
            bright_foreground = base07;
          };
          selection = {
            text = base05;
            background = base02;
          };
          cursor = {
            text = base00;
            cursor = base05;
          };
          normal = {
            black = base00;
            white = base05;
            inherit
              red
              green
              yellow
              blue
              magenta
              cyan
              ;
          };
          bright = {
            black = base03;
            white = base07;
            red = bright-red;
            green = bright-green;
            yellow = bright-yellow;
            blue = bright-blue;
            magenta = bright-magenta;
            cyan = bright-cyan;
          };
        };
      };

      meta.platforms = [ "x86_64-linux" ];
    };

}

{ self, ... }:
{
  flake.wrappers.fuzzel =
    {
      wlib,
      config,
      pkgs,
      ...
    }:
    let
      inherit (config.features.style) colors;
      inherit (config.features.style) sizes;
      inherit (config.features.style) border;
      inherit (config.features.style) icons;
      inherit (config.features.style) currentIconsTheme;
      font = config.features.style.fonts.sansSerif;
      fontsConf = pkgs.makeFontsConf {
        fontDirectories = [
          font.package
        ];
      };
    in
    {
      imports = [
        wlib.wrapperModules.fuzzel
        self.modules.generic.style
      ];

      env."FONTCONFIG_FILE" = fontsConf;

      prefixVar = [
        [
          "XDG_DATA_DIRS"
          ":"
          "${icons.package}/share"
        ]
      ];

      settings = {
        border = {
          inherit (border) width;
          radius = 0;
        };
        colors = with colors.withHashtag; {
          background = "${base00}ff";
          text = "${base05}ff";
          placeholder = "${base03}ff";
          prompt = "${base05}ff";
          input = "${base05}ff";
          match = "${base0A}ff";
          selection = "${base02}ff";
          selection-text = "${base05}ff";
          selection-match = "${base0A}ff";
          counter = "${base06}ff";
          border = "${base0D}ff";
        };
        main = {
          icon-theme = currentIconsTheme;
          font = "${font.name}:size=${toString sizes.popups}";
          horizontal-pad = 24;
        };
      };

      meta.platforms = [ "x86_64-linux" ];
    };
}

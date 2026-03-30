{ self, ... }:
{
  flake.wrappers.swaylock =
    { config, wlib, ... }:
    let
      inherit (config.features) style;
    in
    {
      imports = [
        wlib.wrapperModules.swaylock
        self.modules.generic.style
      ];

      settings =
        with style.colors.withHashtag;
        let
          inside = base00;
          outside = base00;
          ring = base01;
          text = base05;
          positive = base0B;
          negative = base08;
        in
        {
          color = outside;
          inside-color = inside;
          inside-clear-color = inside;
          inside-caps-lock-color = inside;
          inside-ver-color = inside;
          inside-wrong-color = inside;
          key-hl-color = positive;
          layout-bg-color = inside;
          layout-border-color = ring;
          layout-text-color = text;
          line-uses-inside = true;
          ring-color = ring;
          ring-clear-color = negative;
          ring-caps-lock-color = ring;
          ring-ver-color = positive;
          ring-wrong-color = negative;
          separator-color = "00000000";
          text-color = text;
          text-clear-color = text;
          text-caps-lock-color = text;
          text-ver-color = text;
          text-wrong-color = text;
        };
    };
}

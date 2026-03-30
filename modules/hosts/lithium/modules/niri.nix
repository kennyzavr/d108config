{ self, ... }:
{
  flake.modules.nixos.lithium =
    { pkgs, ... }:
    {
      imports = [
        self.modules.nixos.niri
      ];

      features.niri.package = self.wrappers.niri.wrap {
        inherit pkgs;

        # settings.outputs."HDMI-A-1" = {
        #   position = _: {
        #     props = {
        #       x = 0;
        #       y = 0;
        #     };
        #   };
        #   mode = "1920x1080@143.98";
        #   scale = 1.0;
        # };
      };
    };
}

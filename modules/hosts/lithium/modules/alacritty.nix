{ self, ... }:
{
  flake.modules.nixos.lithium =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        (self.wrappers.alacritty.wrap {
          inherit pkgs;
        })
      ];
    };
}

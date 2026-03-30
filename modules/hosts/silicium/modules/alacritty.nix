{ self, ... }:
{
  flake.modules.nixos.silicium =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        (self.wrappers.alacritty.wrap {
          inherit pkgs;
        })
      ];
    };
}

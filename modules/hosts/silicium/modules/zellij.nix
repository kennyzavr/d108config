{ self, ... }:
{
  flake.modules.nixos.silicium =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        (self.wrappers.zellij.wrap {
          inherit pkgs;
        })
      ];
    };
}

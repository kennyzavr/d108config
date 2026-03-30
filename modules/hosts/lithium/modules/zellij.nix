{ self, ... }:
{
  flake.modules.nixos.lithium =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        (self.wrappers.zellij.wrap {
          inherit pkgs;
        })
      ];
    };
}

{ inputs, ... }:
{
  flake.modules.nixos.silicium =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        pkgs.spotify
      ];
    };
}

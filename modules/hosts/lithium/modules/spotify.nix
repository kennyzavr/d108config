{ inputs, ... }:
{
  flake.modules.nixos.lithium =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        pkgs.spotify
      ];
    };
}

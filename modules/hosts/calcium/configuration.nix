{
  self,
  lib,
  ...
}:
{
  # flake.nixosConfigurations.calcium = lib.nixosSystem {
  #   modules = [
  #     self.modules.nixos.calcium-hardware
  #     self.modules.nixos.calcium-system
  #     {
  #       features.system = {
  #         isBootstrap = false;
  #         users.kennyzavr.hashedPasswordFile = "";
  #       };
  #     }
  #   ];
  # };
}

{
  self,
  lib,
  ...
}:
{
  # flake.nixosConfigurations.calcium-bootstrap = lib.nixosSystem {
  #   modules = [
  #     self.modules.nixos.calcium-hardware
  #     self.modules.nixos.calcium-system
  #     {
  #       features.system = {
  #         isBootstrap = true;
  #         users.kennyzavr.bootstrap.hashedPassword = "";
  #       };
  #     }
  #   ];
  # };
}

{ self, ... }:
{
  flake.modules.nixos.lithium = {
    imports = [
      self.modules.nixos.zsh
    ];
  };
}

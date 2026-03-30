{ self, ... }:
{
  easy-hosts.perTag."desktop".modules = [
    self.modules.nixos.nixos-desktop-system
  ];

  flake.modules.nixos.nixos-desktop-system = {
    imports = [ self.modules.nixos.nixos-base-system ];
  };
}

{ self, ... }:
{
  easy-hosts.perTag."server".modules = [
    self.modules.nixos.nixos-server-system
  ];

  flake.modules.nixos.nixos-server-system = {
    imports = [ self.modules.nixos.nixos-base-system ];
  };
}

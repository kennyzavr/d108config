{ self, ... }:
{
  flake.modules.nixos.email =
    { lib, ... }:
    {
      imports = [
        self.modules.nixos.postfix
      ];
    };
}

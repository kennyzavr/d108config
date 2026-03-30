{self, ...}:{
  flake.modules.nixos.silicium = {
    imports = [
      self.modules.nixos.stylix
    ];
  };
}

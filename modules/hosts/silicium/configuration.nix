{ self, lib, ... }:
{
  flake.nixosConfigurations.silicium = lib.nixosSystem {
    modules = [
      self.modules.nixos.silicium-hardware
      self.modules.nixos.silicium-system
      self.modules.nixos.silicium
    ];
  };

  flake.modules.nixos.silicium =
    { config, pkgs, ... }:
    {
      imports = [
        self.modules.nixos.pipewire
        self.modules.nixos.yubikey
        # self.modules.nixos.terminal
        self.modules.nixos.thunderbird
        self.modules.nixos.neovim
      ];

      sops.secrets."users/kennyzavr/hashed-password".neededForUsers = true;
      features.system = {
        isBootstrap = false;
        users.kennyzavr.hashedPasswordFile = config.sops.secrets."users/kennyzavr/hashed-password".path;
      };

      home-manager.sharedModules = [
        self.modules.homeManager.silicium
      ];
    };

  flake.modules.homeManager.silicium = {
    imports = [
      self.modules.homeManager.keepassxc
      self.modules.homeManager.librewolf
      self.modules.homeManager.yubikey
      # self.modules.homeManager.terminal
      # self.modules.homeManager.neovim
    ];
  };
}

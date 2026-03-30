{ self, lib, ... }:
{
  flake.nixosConfigurations.lithium = lib.nixosSystem {
    modules = [
      self.modules.nixos.lithium-hardware
      self.modules.nixos.lithium-system
      self.modules.nixos.lithium
    ];
  };

  flake.modules.nixos.lithium =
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
        self.modules.homeManager.lithium
      ];
    };

  flake.modules.homeManager.lithium = {
    imports = [
      self.modules.homeManager.keepassxc
      self.modules.homeManager.librewolf
      self.modules.homeManager.yubikey
      # self.modules.homeManager.terminal
      # self.modules.homeManager.neovim
    ];
  };
}

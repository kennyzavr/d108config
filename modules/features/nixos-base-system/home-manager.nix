{ inputs, ... }:
{
  flake.modules.nixos.nixos-base-system =
    {
      imports = [
        inputs.home-manager.nixosModules.default
      ];

      home-manager = {
        verbose = true;
        useGlobalPkgs = true;
        useUserPackages = true;
        sharedModules = [
          inputs.self.modules.homeManager.nixos-base-system
        ];
      };
    };

  flake.modules.homeManager.nixos-base-system =
    { config, ... }:
    {
      home.homeDirectory = "/home/${config.home.username}";
      home.stateVersion = "25.11";
    };
}

{
  flake.modules.nixos.nixos-base-system = {
    nix = {
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 7d";
      };

      settings.auto-optimise-store = true;
    };
  };

  flake.modules.homeManager.nixos-base-system = {
    nix = {
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 7d";
      };
    };
  };
}

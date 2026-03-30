{
  flake.modules.nixos.thunderbird = {
    programs.thunderbird = {
      enable = true;
      policies = {
        ImportEnterpriseRoots = true;
      };
    };
  };
}

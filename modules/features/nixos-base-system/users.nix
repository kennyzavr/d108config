{
  flake.modules.nixos.nixos-base-system =
    { lib, config, ... }:
    let
      cfg = config.features.system;
      user =
        isBootstrap: name: cfg:
        lib.nameValuePair name {

          isNormalUser = true;
          home = "/home/${name}";
          hashedPassword = if isBootstrap then cfg.bootstrap.hashedPassword else null;
          hashedPasswordFile = if (!isBootstrap) then cfg.hashedPasswordFile else null;
          group = name;
          extraGroups = lib.optionals cfg.isAdmin [
            "wheel"
          ];
        };
    in
    {
      config = {
        users = {
          mutableUsers = false;
          users = lib.mapAttrs' (user cfg.isBootstrap) cfg.users;
          groups = lib.mapAttrs' (name: _: lib.nameValuePair name { }) cfg.users;
        };
        home-manager.users = lib.mapAttrs' (
          name: cfg:
          lib.nameValuePair name {
            imports = [
              cfg.home
            ];
            home.username = name;
          }
        ) cfg.users;
      };
    };

}

{
  flake.modules.nixos.nixos-base-system =
    { lib, ... }:
    let
      userType = lib.types.submodule {
        options = {
          hashedPasswordFile = lib.mkOption {
            type = lib.types.nullOr lib.types.str;
            default = null;
          };
          bootstrap.hashedPassword = lib.mkOption {
            type = lib.types.nullOr lib.types.str;
            default = null;
          };
          home = lib.mkOption {
            type = lib.types.deferredModule;
            default = { };
          };
          isAdmin = lib.mkOption {
            type = lib.types.bool;
          };
        };
      };
    in
    {
      options.features.system = {
        isBootstrap = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
        hostname = lib.mkOption {
          type = lib.types.str;
        };
        users = lib.mkOption {
          type = lib.types.attrsOf userType;
        };
      };
    };
}

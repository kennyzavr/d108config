{ withSystem, ... }:
{
  perSystem = {
    wrappers.control_type = "exclude";
    wrappers.packages.swayidle = true;
  };

  flake.wrappers.swayidle =
    {
      wlib,
      pkgs,
      lib,
      config,
      ...
    }:
    let
      getPkg = name: withSystem pkgs.stdenv.hostPlatform.system ({ self', ... }: self'.packages.${name});
      mkCmd =
        name: text:
        lib.getExe (
          pkgs.writeShellApplication {
            name = "swayidle-${name}.sh";
            excludeShellChecks = [
              "SC2086"
            ];
            runtimeInputs = [
              (withSystem pkgs.stdenv.hostPlatform.system ({ self', ... }: self'.packages.niri-unwrapped))
              config.swaylockPackage
              pkgs.libnotify
            ];
            inherit text;
          }
        );
    in
    {
      imports = [
        wlib.wrapperModules.swayidle
      ];

      options = {
        monitors = {
          powerOffCmd = lib.mkOption {
            type = lib.types.str;
          };
          powerOnCmd = lib.mkOption {
            type = lib.types.str;
          };
        };
        swaylockPackage = lib.mkOption {
          type = lib.types.package;
        };
      };

      config = {
        swaylockPackage = lib.mkDefault (getPkg "swaylock");

        events = {
          before-sleep = mkCmd "on-before-sleep" ''
            swaylock -fF
            ${config.monitors.powerOffCmd}
          '';
          after-resume = mkCmd "on-after-resume" ''
            ${config.monitors.powerOnCmd}
          '';
          lock = mkCmd "on-lock" ''
            swaylock -fF
          '';
          unlock = mkCmd "on-unlock" ''
            ${config.monitors.powerOnCmd}
          '';
        };

        timeouts = [
          {
            timeout = 170;
            command = mkCmd "notify-before-lock" ''
              notify-send -u normal 'Locking soon' 'Screen will be locked in 10 seconds'
            '';
          }
          {
            timeout = 180;
            command = mkCmd "lock" ''
              loginctl lock-session
            '';
          }
          {
            timeout = 240;
            command = mkCmd "power-off-monitors" ''
              ${config.monitors.powerOffCmd}
            '';
            resumeCommand = mkCmd "power-on-monitors" ''
              ${config.monitors.powerOnCmd}
            '';
          }
          {
            timeout = 840;
            command = mkCmd "suspend" ''
              systemctl suspend
            '';
          }
        ];

        meta.platforms = "x86_64-linux";
      };
    };
}

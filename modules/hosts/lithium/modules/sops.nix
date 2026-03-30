{ inputs, ... }:
{
  flake.modules.nixos.lithium =
    { pkgs, ... }:
    {
      imports = [
        inputs.sops-nix.nixosModules.sops
      ];

      sops.age.keyFile = "/root/.config/sops/age/keys.txt";
      sops.defaultSopsFile = ./../../../../secrets/lithium/root.yaml;

      environment.systemPackages = [
        pkgs.age
        pkgs.age-plugin-yubikey
        pkgs.sops
      ];
    };

  flake.modules.homeManager.lithium = {config, ...}: {
      imports = [
        inputs.sops-nix.homeManagerModules.sops
      ];

      sops.age.keyFile = "/${config.home.homeDirectory}/.config/sops/age/keys.txt";
      # sops.age.keyFile = "/root/.config/sops/age/keys.txt";
      sops.defaultSopsFile = ./../../../../secrets/lithium + "/${config.home.username}.yaml";

      systemd.user.startServices = "sd-switch";
  };
}

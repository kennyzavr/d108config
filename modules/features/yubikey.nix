{
  flake.modules.nixos.yubikey =
    { pkgs, ... }:
    {
      services.udev.packages = [ pkgs.yubikey-personalization ];
      services.pcscd.enable = true;

      environment.systemPackages = [
        pkgs.sbctl
      ];
    };

  flake.modules.homeManager.yubikey =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.yubioath-flutter
      ];
    };
}

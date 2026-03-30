{
  flake.modules.homeManager.keepassxc =
    { lib, ... }:
    {
      programs.keepassxc = {
        autostart = true;
        enable = true;
        settings = {
          Browser.Enabled = true;
          GUI = {
            AdvencedSettings = true;
            ApplicationTheme = "Classic";
            CompactMode = true;
            HidePasswords = true;
          };
          FdoSecrets = {
            Enabled = true;
          };
        };
      };

      xdg.autostart.enable = lib.mkDefault true;
    };
}

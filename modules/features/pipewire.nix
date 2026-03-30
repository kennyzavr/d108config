{
  flake.modules.nixos.pipewire = {
    security.rtkit.enable = true;

    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
      wireplumber.enable = true;
      extraConfig.pipewire-pulse."10-limit-volume" = {
        "context.properties" = {
          "default.limit-volume" = 1.0;
        };
      };
    };
  };
}

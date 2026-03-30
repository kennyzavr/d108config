{ inputs, ... }:
{
  flake.modules.homeManager.lithium-kennyzavr =
    { config, ... }:
    {
      # sops.defaultSopsFile = ./../../../../secrets/silicium/kennyzavr.yaml;
      programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
      };

      sops.secrets."calcium/kennyzavr/ssh/private-key" = { };
      programs.ssh.matchBlocks.calcium = {
        addKeysToAgent = "5m";
        hostname = "10.0.128.1";
        user = "kennyzavr";
        identityFile = config.sops.secrets."calcium/kennyzavr/ssh/private-key".path;
      };
      # sops.secrets."calcium/boot/ssh/private-key" = { };
      # programs.ssh.matchBlocks.calcium_boot = {
      #   addKeysToAgent = "5m";
      #   hostname = "194.87.213.161";
      #   user = "root";
      #   port = 42813;
      #   identityFile = config.sops.secrets."calcium/boot/ssh/private-key".path;
      # };
      #
      sops.secrets."thorium/kennyzavr/ssh/private-key" = { };
      programs.ssh.matchBlocks.thorium = {
        addKeysToAgent = "5m";
        hostname = "10.0.128.2";
        user = "kennyzavr";
        identityFile = config.sops.secrets."thorium/kennyzavr/ssh/private-key".path;
      };
      # sops.secrets."thorium/boot/ssh/private-key" = { };
      # programs.ssh.matchBlocks.thorium_boot = {
      #   addKeysToAgent = "5m";
      #   hostname = "138.249.8.156";
      #   user = "root";
      #   port = 42813;
      #   identityFile = config.sops.secrets."thorium/boot/ssh/private-key".path;
      # };
      #
      # sops.secrets."github/kennyzavr/ssh/private-key" = {
      #   mode = "0600";
      # };
      # programs.ssh.matchBlocks.kennyzavr_github = {
      #   addKeysToAgent = "5m";
      #   hostname = "github.com";
      #   identityFile = config.sops.secrets."github/kennyzavr/ssh/private-key".path;
      # };
      #
      # sops.secrets."shadow-shift-studio/gitlab/kennyzavr/ssh/private-key" = {
      #   mode = "0600";
      # };
      # programs.ssh.matchBlocks.gitlab-sss = {
      #   addKeysToAgent = "5m";
      #   hostname = "gitlab.shadow-shift-studio.ru";
      #   port = 2222;
      #   user = "git";
      #   identityFile = config.sops.secrets."shadow-shift-studio/gitlab/kennyzavr/ssh/private-key".path;
      # };
      #
      # programs.git = {
      #   settings = {
      #     user = {
      #       name = "kennyzavr";
      #       email = "me@d108.dev";
      #     };
      #   };
      # };
    };
}

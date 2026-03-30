{
  # flake.modules.nixos.terminal =
  #   { pkgs, ... }:
  #   {
  #     environment.systemPackages = [ pkgs.zsh ];
  #     programs = {
  #       zsh = {
  #         enable = true;
  #         enableCompletion = true;
  #         enableBashCompletion = true;
  #         autosuggestions.enable = true;
  #         syntaxHighlighting.enable = true;
  #         histSize = 10000;
  #         ohMyZsh = {
  #           enable = true;
  #           theme = "robbyrussell";
  #           plugins = [
  #             "git"
  #             "sudo"
  #             "docker"
  #           ];
  #         };
  #       };
  #     };
  #
  #     users.defaultUserShell = pkgs.zsh;
  #     system.userActivationScripts.zshrc = "touch .zshrc";
  #     environment.shells = [ pkgs.zsh ];
  #   };
}

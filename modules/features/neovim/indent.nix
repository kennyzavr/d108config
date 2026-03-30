{
  flake.modules.nvf.neovim =
    { lib, ... }:
    {
      config.vim = {
        treesitter = {
          enable = lib.mkDefault true;
          indent.enable = true;
        };

        options = {
          shiftwidth = 4;
          tabstop = 4;
          softtabstop = 4;
          expandtab = true;
        };

        utility.sleuth.enable = true;

        autocmds = [
          {
            event = [ "FileType" ];
            pattern = [ "*.nix" ];
            desc = "adjust tab size for a nix files";
            callback = lib.generators.mkLuaInline ''
              function()
                vim.opt_local.shiftwidth = 2
                vim.opt_local.tabstop = 2
                vim.opt_local.softtabstop = 2
                vim.opt_local.expandtab = true
              end
            '';
          }
        ];

        mini.indentscope = {
          enable = true;
          setupOpts = {
            symbol = "┃";
            draw = {
              animation = lib.generators.mkLuaInline "require('mini.indentscope').gen_animation.none()";
            };
          };
        };

        visuals.indent-blankline = {
          enable = true;
          setupOpts.scope.enabled = true;
        };
      };
    };
}

{
  flake.modules.nvf.neovim =
    { lib, ... }:
    {
      config.vim = {
        options.autoread = true;

        augroups = [
          {
            name = "AutoCheckTime";
            clear = true;
          }
        ];

        autocmds = [
          {
            event = [
              "FocusGained"
              "BufEnter"
              "CursorHold"
              "CursorHoldI"
            ];
            group = "AutoCheckTime";
            callback = lib.generators.mkLuaInline ''
              function ()
                if vim.fn.getcmdwintype() == "" then
                  vim.cmd("checktime")
                end
              end
            '';
          }
          {
            event = [ "FileChangedShellPost" ];
            callback = lib.generators.mkLuaInline ''
              function ()
                vim.notify("File changed on the disk, buffer updated", vim.log.levels.INFO)
              end
            '';
          }
        ];
      };
    };
}

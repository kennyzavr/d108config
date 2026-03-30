{
  flake.modules.nvf.neovim = {
    config.vim = {
      autopairs.nvim-autopairs.enable = true;

      comments.comment-nvim.enable = true;

      notes.todo-comments.enable = true;

      binds.whichKey.enable = true;

      utility.motion.hop.enable = true;

      utility.motion.leap.enable = true;

      utility.surround.enable = false;

      utility.nvim-biscuits.enable = false;
    };
  };
}

{pkgs, ...}: {
  vim.options = {
    cmdheight = 0;
  };
  vim.extraPlugins = with pkgs.vimPlugins; {
    tiny-cmdline = {
      package = tiny-cmdline-nvim;
      setup = ''
        require('tiny-cmdline').setup({
          border = "single",
        })
      '';
    };
  };
}

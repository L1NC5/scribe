{
  pkgs,
  lib,
  ...
}: {
  vim.options = {
    cmdheight = 0;
  };

  vim.ui.ui2 = {
    enable = true;
    setupOpts = lib.generators.mkLuaInline "{}";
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

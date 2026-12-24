{pkgs, ...}: {
  vim.extraPlugins = with pkgs.vimPlugins; {
    lush = {
      package = lush-nvim;
    };

    zenbones = {
      package = zenbones-nvim;
      after = ["lush"];
      setup = ''
        vim.g.zenbones_darken_comments = 45
        vim.cmd.colorscheme("kanagawabones")
      '';
    };
  };
}

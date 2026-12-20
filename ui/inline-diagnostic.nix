{pkgs, ...}: {
  vim.diagnostics.config = {
    enable = true;
    virtual_text = false;
    virtual_lines = true;
  };
  vim.extraPlugins = with pkgs.vimPlugins; {
    tiny-diagnostic = {
      package = tiny-inline-diagnostic-nvim;
      setup = ''
        require('tiny-inline-diagnostic').setup({
          preset = "classic",
          transparent_bg = true,
          options = {
            multilines = {
              enabled = true,
              always_show = true
            };
          };
        })
      '';
    };
  };
}

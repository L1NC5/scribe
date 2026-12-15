{lib, ...}: {
  vim.formatter.conform-nvim = {
    enable = true;
    setupOpts = {
      format_on_save = lib.generators.mkLuaInline ''
        function(bufnr)
          if vim.g.autoformat == false then
            return
          end
          return {
            timeout_ms = 500,
            lsp_format = "fallback",
          }
        end
      '';
    };
  };
}

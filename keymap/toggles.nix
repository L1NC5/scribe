_: let
  mkBinding = key: "<leader>t${key}";
in {
  vim = {
    binds.whichKey.register."<leader>t" = "Toggles";

    autocomplete.blink-cmp.mappings = {
      complete = "<C-space>";
      confirm = "<CR>";
      next = "<C-n>";
      previous = "<C-p>";
    };

    keymaps = [
      {
        key = mkBinding "d";
        mode = ["n"];
        desc = "Toggle Dim";
        lua = true;
        action = ''
          function()
            if Snacks.dim.enabled then
              Snacks.dim.disable()
            else
              Snacks.dim.enable()
            end
            vim.notify("Dim " .. (Snacks.dim.enabled and "enabled" or "disabled"), vim.log.levels.INFO)
          end
        '';
      }
      {
        key = mkBinding "f";
        mode = ["n"];
        desc = "Toggle Autoformat";
        lua = true;
        action = ''
          function()
            if vim.g.autoformat == nil then
              vim.g.autoformat = true
            end
            vim.g.autoformat = not vim.g.autoformat
            vim.notify(
              "Autoformat " .. (vim.g.autoformat and "enabled" or "disabled"),
              vim.log.levels.INFO
            )
          end
        '';
      }
    ];
  };
}

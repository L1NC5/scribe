_: let
  mkBinding = key: "<leader>c${key}";
in {
  vim = {
    binds.whichKey.register."<leader>c" = "Code";

    autocomplete.blink-cmp.mappings = {
      complete = "<C-space>";
      confirm = "<CR>";
      next = "<C-n>";
      previous = "<C-p>";
    };

    keymaps = [
      {
        key = mkBinding "f";
        mode = ["n"];
        desc = "Format Code";
        action = ":lua require('conform').format()<CR>";
      }
    ];
  };
}

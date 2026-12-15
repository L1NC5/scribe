_: let
  mkBinding = key: "<leader>c${key}";
in {
  vim = {
    binds.whichKey.register."<leader>c" = "Code";

    mini = {
      comment.setupOpts.mappings = {
        comment = "gc";
        comment_line = "gC";
        comment_visual = "gc";
        textobject = "gc";
      };
    };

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

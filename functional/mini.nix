{
  vim.mini = {
    ai.enable = true;
    comment = {
      enable = true;
      setupOpts = {
        mappings = {
          comment = "gc";
          comment_line = "gC";
          comment_visual = "gc";
          textobject = "gc";
        };
      };
    };
    diff.enable = true;
    files = {
      enable = true;
      setupOpts = {
        mappings = {
          close = "<Esc>";
          go_in_plus = "<CR>";
        };
      };
    };
    move.enable = true;
    pairs.enable = true;
  };

  vim.keymaps = [
    {
      key = "<leader>ft";
      mode = ["n"];
      desc = "Toggle File Tree";
      action = ":lua MiniFiles.open(vim.api.nvim_buf_get_name(0), false) <CR>";
    }
  ];
}

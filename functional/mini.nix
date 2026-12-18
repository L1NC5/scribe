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
}

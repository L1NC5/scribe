{
  vim.keymaps = [
    {
      key = "<Tab>";
      mode = ["n"];
      action = ">>";
    }
    {
      key = "<S-Tab>";
      mode = ["n"];
      action = "<<";
    }
    {
      key = "<Tab>";
      mode = ["v"];
      action = ">gv";
    }
    {
      key = "<S-Tab>";
      mode = ["v"];
      action = "<gv";
    }
  ];
}

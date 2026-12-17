_: let
  mkBinding = key: "<leader>c${key}";
in {
  vim = {
    options = {
      tabstop = 2;
      shiftwidth = 2;
      wrap = false;
      expandtab = true;
      list = false;
    };
    utility.guess-indent-nvim.enable = true;
    keymaps = [
      {
        key = mkBinding "i";
        mode = ["n"];
        desc = "Guess Indentation";
        action = ":GuessIndent<CR>";
      }
    ];
  };
}

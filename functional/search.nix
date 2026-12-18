{pkgs, ...}: {
  vim = {
    searchCase = "smart";
    fzf-lua = {
      enable = true;
      profile = "default";
    };

    extraPackages = with pkgs; [
      fzf
    ];

    keymaps = [
      {
        key = "<leader>fo";
        mode = ["n"];
        desc = "Show Open Files";
        action = ":FzfLua buffers<CR>";
      }
      {
        key = "<leader>fr";
        mode = ["n"];
        desc = "Show Recent Files";
        action = ":FzfLua oldfiles<CR>";
      }
      {
        key = "<leader>ff";
        mode = ["n"];
        desc = "Find File";
        action = ":FzfLua files<CR>";
      }
      {
        key = "<leader>fg";
        mode = ["n"];
        desc = "Fuzzy in Files";
        action = ":FzfLua live_grep<CR>";
      }
    ];
  };
}

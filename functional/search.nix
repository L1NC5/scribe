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
  };
}

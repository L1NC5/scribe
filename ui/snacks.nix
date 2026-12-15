{pkgs, ...}: {
  vim = {
    extraPackages = [pkgs.lazygit];

    utility.snacks-nvim = {
      enable = true;
      setupOpts = {
        animate = {
          duration = 40;
          easing = "outQuad";
          fps = 144;
        };
        lazygit = {
          enabled = true;
          configure = true;
        };
        indent = {
          enabled = true;
          animate.enabled = true;
        };
        scroll.enabled = true;
      };
    };

    keymaps = [
      {
        key = "<leader>td";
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
          end
        '';
      }
      {
        key = "<leader>gg";
        mode = ["n"];
        desc = "LazyGit";
        lua = true;
        action = "function() Snacks.lazygit() end";
      }
    ];
  };
}

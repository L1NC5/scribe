{lib, ...}: let
  inherit (lib.generators) mkLuaInline;
in {
  vim = {
    statusline.lualine = {
      enable = true;
      setupOpts = {
        sections = {
          lualine_a = [
            "mode"
            (
              mkLuaInline ''
                {
                  function()
                    local reg = vim.fn.reg_recording()
                    return reg ~= "" and ("● @" .. reg) or ""
                  end,
                  color = { fg = "#ff5f5f", gui = "bold" },
                }
              ''
            )
          ];
          lualine_b = [
            (
              mkLuaInline ''
                {
                  "filetype",
                  icon_only = true,
                }
              ''
            )
            "filename"
          ];
          # lualine_c = []; Breadcrumbs
          # lualine_x = []; LSP info
          lualine_y = [];
          lualine_z = ["location"];
        };
      };
      integrations.breadcrumbs.vanilla.enable = true;
    };

    augroups = [
      {
        name = "MacroLualineRedraw";
        clear = true;
      }
    ];
    autocmds = [
      {
        event = ["RecordingEnter" "RecordingLeave"];
        group = "MacroLualineRedraw";
        callback = mkLuaInline ''
          function()
            vim.schedule(function()
              pcall(require("lualine").refresh)
            end)
          end
        '';
      }
    ];
  };
}

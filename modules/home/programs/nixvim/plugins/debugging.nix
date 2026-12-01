{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkIf;
in
{
  options = {
    snow.debugging = mkEnableOption "neovim debugging";
  };
  config = mkIf config.snow.debugging {
    plugins = {
      dap = {
        enable = true;
        signs = {
          dapBreakpoint = {
            text = "";
            texthl = "DapBreakpoint";
          };
          dapBreakpointCondition = {
            text = "";
            texthl = "DapBreakpointCondition";
          };
          dapLogPoint = {
            text = "";
            texthl = "DapLogPoint";
          };
        };
      };
      dap-view = {
        enable = true;
        settings = {
          winbar = {
            sections = [
              "watches"
              "scopes"
              "exceptions"
              "breakpoints"
              "threads"
              "repl"
              "console"
              "sessions"
            ];
          };
          windows = {
            size = 0.20;
          };
          icons = {
            collapsed = " ";
            disabled = "";
            disconnect = "";
            enabled = "";
            expanded = " ";
            filter = "";
            negate = " ";
            pause = "";
            play = "";
            run_last = "";
            step_back = "";
            step_into = "";
            step_out = "";
            step_over = "";
            terminate = "";
          };
          help = {
            border = "rounded";
          };
          hover = {
            border = "rounded";
          };
          auto_toggle = true;
        };
      };
    };
    keymaps = [
      {
        mode = [ "n" ];
        key = "<leader>dv";
        action = "<Cmd>DapViewToggle<CR>";
        options.desc = "Debug view";
      }
      {
        mode = [ "n" ];
        key = "<leader>dn";
        action = "<Cmd>DapNew<CR>";
        options.desc = "New debug session";
      }
      {
        mode = [ "n" ];
        key = "<leader>dk";
        action = "<Cmd>DapViewHover<CR>";
        options.desc = "Debugging hover";
      }
      {
        mode = [ "n" ];
        key = "<leader>dh";
        action = "<Cmd>DapVeiwVirtualTextToggle<CR>";
        options.desc = "Toggle debug hints";
      }
      {
        mode = [ "n" ];
        key = "<leader>db";
        action = "<Cmd>DapToggleBreakpoint<CR>";
        options.desc = "Debug breakpoint";
      }
      {
        mode = [ "n" ];
        key = "<leader>dc";
        action = "<Cmd>DapContinue<CR>";
        options.desc = "Debug continue";
      }
      {
        mode = [ "n" ];
        key = "<leader>dt";
        action = "<Cmd>DapTerminate<CR>";
        options.desc = "Terminate debug session";
      }
      {
        mode = [ "n" ];
        key = "<leader>do";
        action = "<Cmd>DapStepOver<CR>";
        options.desc = "Debug step over";
      }
    ];
  };
}

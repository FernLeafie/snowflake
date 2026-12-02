{
  config,
  lib,
  pkgs,
  ...
}:
{
  plugins = {
    web-devicons = {
      enable = true;
      defaultIcon.icon = "";
      settings = {
        override =
          let
            binary = {
              icon = "";
              color = "#9F0500";
              cterm_color = "124";
            };
            makefile = {
              icon = "";
              color = "#F9E2AF";
              cterm_color = "93";
              name = "Makefile";
            };
          in
          {
            fish = {
              icon = "";
              color = "#7EBAE4"; # [FIXME] doesnt listen to colour, might be due to auto-colors
              cterm_color = "33";
              name = "Fish";
            };
            # nicer make files
            gnumakefile = makefile;
            makefile = makefile;
            # nicer binary files
            app = binary // {
              name = "App";
            };
            bin = binary // {
              name = "Bin";
            };
            exe = binary // {
              name = "Exe";
            };
            o = binary // {
              name = "ObjectFile";
            };
            out = binary // {
              name = "Out";
            };
          };
        override_by_extension = {
          typ = {
            icon = "";
            color = "#74c7ec";
            name = "Typst";
          };
        };
      };
    };
    tiny-devicons-auto-colors = {
      enable = true;
      settings = {
        colors.__raw = ''require("catppuccin.palettes").get_palette("mocha")'';
        ignore = [
          "makefile"
          "gnumakefile"
        ];
      };
    };
  };
}

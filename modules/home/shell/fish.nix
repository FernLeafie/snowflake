{ config, pkgs, ... }:
{
  imports = [
    ./fish-functions.nix
  ];
  home.sessionVariables = {
    EDITOR = "nvim";
  };
  programs.fish = {
    enable = true;
    generateCompletions = true;
    shellAliases = rec {
      bat = "${pkgs.bat}/bin/bat";
      cat = "${bat}";
      less = ''${bat} --paging=always --pager "${pkgs.less}/bin/less -RF"'';
      man = "batman";
    };
    shellAbbrs = {
      # git abbreviations
      gs = "git status";
      gd = "git diff";
      gaa = "git add -A";
      gc = "git commit";
      gp = "git push";

      # nixies
      nfc = "nix flake check";
      nfu = "nix flake update";
      nd = "nix develop";
      # nr = "nix run"; # replaced by functions
      # ns = "nix shell";
      nhs = "nh os switch --diff full ~/snowflake";
      nhsu = "nh os switch --diff full ~/snowflake --update";
      nhb = "nh os build-vm --run ~/snowflake";
      nrs = "sudo nixos-rebuild switch --flake ~/snowflake";
      nrsu = "sudo nixos-rebuild switch --flake ~/snowflake --upgrade";

      # nvimies
      nv = "nvim";
      nvd = "nvim -d";

      # fetchies
      ff = "fastfetch";
      hf = "hyfetch";
      
      # lsies
      ltd = "lt --level";

      "-h" = {
        expansion = "-h | bat -Pplhelp";
        position = "anywhere";
        regex = "-h$";
      };
      "--help" = {
        expansion = "--help | bat -Pplhelp";
        position = "anywhere";
        regex = "--help$";
      };

      # Epic Jujutsu Moves frfr 
      jl = "jj log";
      jst = "jj status";

      jn = "jj new";
      jd = "jj describe";
      je = "jj edit";

      jr = "jj rebase";
      jro = "jj rebase --onto";
      jsq = "jj squash --interactive";

      jba = "jj bookmark advance";
      jf = "jj git fetch";
      jp = "jj git push";

      # The NeoVim autisms
      ":q" = "exit";

    };
    interactiveShellInit = ''
      set -g fish_greeting
      set -g fish_transient_prompt 1
    '';
    shellInitLast = ''
      status is-interactive; and begin
        fastfetch
      end
    '';
  };
}

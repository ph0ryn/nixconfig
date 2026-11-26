{ pkgs, ... }:
{
  home.packages = with pkgs; [
    eza
    fd
    filetree
    tree
  ];

  programs = {
    bat = {
      enable = true;
      config = {
        theme = "TwoDark";
      };
    };
    fzf.enable = true;
    ripgrep.enable = true;
    zoxide.enable = true;
  };

  imports = [
    ./functions
    ./zrs.nix
  ];
}

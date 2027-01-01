{ pkgs, ... }:

{
  programs.steam.enable = true;

  home-manager.users.michael.home.packages = with pkgs; [
    prismlauncher
  ];
}

{ pkgs, ... }:

{
  home = {
    username = "fr";
    homeDirectory = "/home/fr";
    stateVersion = "26.11";

    packages = with pkgs; [
      yadm
      colmena
      nixos-anywhere
      gopls
      nil
      devbox
      opencode
      fastfetch
      helix
    ];
  };

  programs.home-manager.enable = true;
}

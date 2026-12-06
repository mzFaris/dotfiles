{ pkgs, lib, ... }:

{
  system.stateVersion = "26.11"; # Did you read the comment?
  virtualisation.libvirtd.enable = true;

  i18n.inputMethod = {
    enable = true;
    type = "ibus";
    ibus.engines = with pkgs.ibus-engines; [
      mozc
    ];
  };

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "winbox"
      "spotify"
    ];

  programs = {
    direnv.enable = true;
    git.enable = true;
    fish.enable = true;
    zoxide.enable = true;
    winbox.enable = true;

    nh = {
      enable = true;
      clean.enable = true;
    };
  };

  nix.settings = {
    auto-optimise-store = true;
    experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
    gnome.core-apps.enable = false;
    flatpak.enable = true;
  };

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    initrd.luks.devices."luks-885fd343-8d3b-4a3f-a2dc-a7ae77fb7af4".device =
      "/dev/disk/by-uuid/885fd343-8d3b-4a3f-a2dc-a7ae77fb7af4";

  };

  networking = {
    hostName = "tovah"; # Define your hostname.
    networkmanager.enable = true;
    firewall.trustedInterfaces = [ "virbr0" ];
  };

  # Set your time zone.
  time.timeZone = "Asia/Jakarta";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."fr" = {
    isNormalUser = true;
    description = "fr";

    extraGroups = [
      "libvirtd"
      "networkmanager"
      "wheel"
    ];
  };

  environment = {
    systemPackages = with pkgs; [
      yadm
      colmena
      nixos-anywhere
      gopls
      nil
      devbox
      opencode
      fastfetch
      helix
      ghostty
      nautilus
      gnome-system-monitor
      planify
      gnome-solanum
      spotify
    ];

    gnome.excludePackages = with pkgs; [
      gnome-tour
      gnome-user-docs
      gnome-extensions-app
    ];
  };
}

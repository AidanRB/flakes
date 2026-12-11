{
  pkgs,
  inputs,
  lib,
  ...
}:

{
  system.activationScripts.copyConfig = {
    text = ''
      ${pkgs.rsync}/bin/rsync -r --chmod=Du=rwx,Dgo=rx,Fu=rw,Fgo=r --chown=aidan:users ${./aidan.config}/ /home/aidan/.config/
    '';
  };

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  users.users.aidan.packages = with pkgs; [
    playerctl
    hyprsunset
    hyprpaper
    hyprshutdown
    walker
    elephant
    wiremix
    waybar
    swaynotificationcenter
    file-roller
  ];

  programs = {
    hyprlock.enable = true;
  };

  programs.gpu-screen-recorder.enable = true;

  services = {
    playerctld.enable = true;
    hypridle.enable = true;
    # elephant.enable = true; # seems to have $PATH issues, missing commands
  };

  fonts.packages = with pkgs; [
    font-awesome
    nerd-fonts.symbols-only
  ];

  xdg.portal = {
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk
    ];
    config.common.default = [
      "hyprland"
      "gtk"
    ];
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  home-manager.users.aidan = {
    gtk.enable = lib.mkForce false;
    wayland.windowManager.hyprland.systemd.enable = false;
  };
}

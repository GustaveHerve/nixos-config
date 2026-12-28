{ pkgs, ... }:

{
  # Enable Hyprland compositor
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  # Packages needed
  environment.systemPackages = with pkgs; [
    hyprpaper
    hyprpolkitagent
    hyprscreenshot
    xdg-desktop-portal-hyprland
    wl-clipboard
    mako
  ];

  # Enable PAM for lock screen
  security.pam.services.hyprlock = {};
}

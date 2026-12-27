{ pkgs, hostname, ... }:

{
  xdg.configFile."hypr/hyprland.lua" = {
    source = ../../dotfiles/hypr/hyprland.lua;
  };

  xdg.configFile."hypr/host.lua" = {
    source = ../../dotfiles/hypr/hosts/${hostname}.lua;
  };

  # Status bar
  programs.ashell = {
    enable = true;
    settings = {
      modules = {
        left = [
          "Workspaces" 
        ];
        center = [
          "Window Title"
        ];
        right = [
          "SystemInfo"
          "MediaPlayer"
          [
            "Tray"
            "Clock"
            "Tempo"
            "Privacy"
            "Settings"
          ]
        ];
      };
    };
  };

  # Hyprland cursor
  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;

    gtk.enable = true;
    x11.enable = true;
    hyprcursor.enable = true;
  };
}

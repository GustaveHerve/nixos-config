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
        center = [
          "Clock"
          "Tempo"
        ];
        left = [
          "Workspaces" 
        ];
        right = [
          "SystemInfo"
          "MediaPlayer"
          [
            "Tray"
            "Privacy"
            "Settings"
          ]
        ];
      };

      window_title = {
        mode = "Title";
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

  # Application launcher
  programs.rofi = {
    enable = true;
    theme = "gruvbox-dark";
  };

  # Lock screen
  programs.hyprlock = {
    enable = true;
    settings = {
        general = {
          hide_cursor = true;
          ignore_empty_input = true;
        };

        animations = {
          enabled = true;
          fade_in = {
            duration = 300;
            bezier = "easeOutQuint";
          };
          fade_out = {
            duration = 300;
            bezier = "easeOutQuint";
          };
        };

        background = [
          {
            path = "screenshot";
            blur_passes = 3;
            blur_size = 8;
          }
        ];

        input-field = [
          {
            size = "400, 80";
            position = "0, -300";
            monitor = "";
            dots_center = true;
            fade_on_empty = false;
            font_color = "rgb(202, 211, 245)";
            inner_color = "rgb(91, 96, 120)";
            outer_color = "rgba(33ccffee) rgba(00ff99ee) 45deg";
            check_color = "rgb(3366CC) rgb(6699FF) 45deg";
            fail_color = "rgb(FF7777) rgb(C00030) 45deg";
            outline_thickness = 5;
            placeholder_text = "Password...";
            shadow_passes = 2;
          }
        ];

        label = [
          {
            monitor = "";
            text = "$TIME";
            font_size = 120;
            font_family = "$font";
            position = "0, -200";
            halign = "center";
            valign = "top";
            shadow_passes = 2;
          }
        ];
    };
  };
}

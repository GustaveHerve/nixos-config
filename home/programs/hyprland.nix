{ hostname, ... }:

{
  xdg.configFile."hypr/hyprland.lua" = {
    source = ../../dotfiles/hypr/hyprland.lua;
  };

  xdg.configFile."hypr/host.lua" = {
    source = ../../dotfiles/hypr/hosts/${hostname}.lua;
  };

  # Status bar
  programs.ashell.enable = true;
}
